(define-module (lotus-rde features mfs)
  #:use-module (ice-9 match)
  ;; #:use-module (ice-9 hash-table)
  #:use-module (ice-9 format)
  #:use-module (ice-9 popen)
  #:use-module (ice-9 ftw)
  #:use-module (ice-9 threads)
  #:use-module (srfi srfi-1)
  #:use-module (srfi srfi-11)
  #:use-module (srfi srfi-13)
  #:use-module (guix gexp)
  #:use-module (guix modules)
  #:use-module (guix build utils)
  #:use-module (gnu system mapped-devices)
  #:use-module (gnu system file-systems)
  #:use-module (gnu system uuid)
  #:use-module (gnu packages base)
  #:use-module (gnu packages linux)
  #:use-module (rde features system)
  #:export (feature-mapped-file-systems
            lotus-devfs-volumes))


(define (open-lvm-device-full source targets)
  (with-imported-modules
      (source-module-closure '((gnu build file-systems)
                               (srfi srfi-1)
                               (ice-9 match)
                               (ice-9 regex)
                               (ice-9 rdelim)))
    #~(let ((targets  '#$targets)
            (lvm-bin  #$(file-append lvm2-static "/sbin/lvm")))

        ;; -----------------------------
        ;; Helpers
        ;; -----------------------------

        (define (ensure-dir path)
          (unless (file-exists? path)
            (mkdir-p path)))

        (define (safe-symlink target link)
          (unless (file-exists? link)
            (symlink target link)))

        ;; -----------------------------
        ;; DM discovery via /sys
        ;; -----------------------------

        (define (list-dm-devices)
          (filter (lambda (d) (string-prefix? "dm-" d))
                  (scandir "/sys/block")))

        (define (dm-name dm)
          (let ((path (string-append "/sys/block/" dm "/dm/name")))
            (and (file-exists? path)
                 (call-with-input-file path get-line))))

        (define (find-dm-device name)
          (let loop ((devices (list-dm-devices)))
            (match devices
              (() #f)
              ((d . rest)
               (let ((n (dm-name d)))
                 (if (and n (string=? n name))
                     d
                     (loop rest)))))))

        ;; -----------------------------
        ;; blkid helpers
        ;; -----------------------------

        (define (blkid-info dev)
          (let* ((port (open-pipe* OPEN_READ "blkid" dev))
                 (out (get-string-all port)))
            (close-pipe port)
            out))

        (define (extract-field str field)
          (let ((rx (make-regexp (string-append field "=\"([^\"]+)\""))))
            (let ((m (regexp-exec rx str)))
              (and m (match:substring m 1)))))

        ;; -----------------------------
        ;; Symlink creation
        ;; -----------------------------

        (define (create-mapper-symlink name)
          (let ((mapper (string-append "/dev/mapper/" name)))
            (let retry ((n 10))
              (let ((dm (find-dm-device name)))
                (cond
                 (dm
                  (begin
                    (ensure-dir "/dev/mapper")
                    (safe-symlink (string-append "../" dm) mapper)
                    (format #t "mapper: ~a -> ~a~%" name dm)

                    ;; also create /dev/vg/lv
                    (let* ((parts (string-split name #\-))
                           (vg (car parts))
                           (lv (string-join (cdr parts) "-"))
                           (vg-dir (string-append "/dev/" vg))
                           (vg-path (string-append vg-dir "/" lv)))
                      (ensure-dir vg-dir)
                      (safe-symlink (string-append "../mapper/" name) vg-path)
                      (format #t "vg: ~a/%a -> mapper~%" vg lv))

                    ;; create UUID link
                    (let* ((dev-path (string-append "/dev/" dm))
                           (info (blkid-info dev-path))
                           (uuid (extract-field info "UUID")))
                      (when uuid
                        (let ((dir "/dev/disk/by-uuid"))
                          (ensure-dir dir)
                          (safe-symlink (string-append "../../" dm)
                                        (string-append dir "/" uuid))
                          (format #t "uuid: ~a -> ~a~%" uuid dm))))

                    #t))

                 ((> n 0)
                  (begin (sleep 1) (retry (- n 1))))

                 (else
                  (format #t "ERROR: no dm for ~a~%" name)
                  #f))))))

        ;; -----------------------------
        ;; Activation logic
        ;; -----------------------------

        (define (activate-lvm)
          (format #t "Activating LVM...\n")
          (zero? (system* lvm-bin "vgchange" "-ay")))

        (define (activate-target trg)
          (let ((lv-path (string-join (string-split trg #\-) "/")))
            (zero? (system* lvm-bin
                            "lvchange"
                            "-aay" "-y"
                            "--sysinit"
                            "--ignoreskippedcluster"
                            lv-path))))

        ;; -----------------------------
        ;; MAIN FLOW
        ;; -----------------------------

        (begin
          (format #t "Enabling LVM targets: ~a~%" targets)

          ;; 1. Activate LVM
          (activate-lvm)

          ;; 2. Ensure specific LVs
          (for-each activate-target targets)

          ;; 3. Wait for /sys
          (sleep 1)

          ;; 4. Create all links
          (for-each create-mapper-symlink targets)

          #t))))

(define (open-lvm-device-with-rule source targets)
  (with-imported-modules
      (source-module-closure '((gnu build file-systems)
                               (srfi srfi-1)
                               (ice-9 match)))
    #~(let ((targets  '#$targets)
            (lvm-bin  #$(file-append lvm2-static "/sbin/lvm")))

        ;; -----------------------------
        ;; Helpers
        ;; -----------------------------

        (define (ensure-dir path)
          (unless (file-exists? path)
            (mkdir-p path)))

        (define (safe-symlink target link)
          (unless (file-exists? link)
            (symlink target link)))

        ;; -----------------------------
        ;; DM discovery via /sys
        ;; -----------------------------

        (define (list-dm-devices)
          (filter (lambda (d) (string-prefix? "dm-" d))
                  (scandir "/sys/block")))

        (define (dm-name dm)
          (let ((path (string-append "/sys/block/" dm "/dm/name")))
            (and (file-exists? path)
                 (call-with-input-file path get-line))))

        (define (find-dm-device name)
          (let loop ((devices (list-dm-devices)))
            (match devices
              (() #f)
              ((d . rest)
               (let ((n (dm-name d)))
                 (if (and n (string=? n name))
                     d
                     (loop rest)))))))

        ;; -----------------------------
        ;; Symlink creation logic
        ;; -----------------------------

        (define (create-mapper-symlink name)
          (let ((mapper (string-append "/dev/mapper/" name)))
            (let retry ((n 10))
              (let ((dm (find-dm-device name)))
                (cond
                 (dm
                  (begin
                    (ensure-dir "/dev/mapper")
                    (safe-symlink (string-append "../" dm) mapper)
                    (format #t "Mapped ~a -> ~a~%" name dm)
                    #t))
                 ((> n 0)
                  (begin
                    (sleep 1)
                    (retry (- n 1))))
                 (else
                  (begin
                    (format #t "ERROR: Could not find dm device for ~a~%" name)
                    #f)))))))

        ;; -----------------------------
        ;; Activation logic
        ;; -----------------------------

        (define (activate-lvm)
          (format #t "Activating LVM...\n")
          (zero? (system* lvm-bin "vgchange" "-ay")))

        (define (activate-target trg)
          ;; trg format: vg-lv
          (let ((lv-path (string-join (string-split trg #\-) "/")))
            (zero? (system* lvm-bin
                            "lvchange"
                            "-aay" "-y"
                            "--sysinit"
                            "--ignoreskippedcluster"
                            lv-path))))

        ;; -----------------------------
        ;; MAIN FLOW
        ;; -----------------------------

        (begin
          (format #t "Enabling LVM targets: ~a~%" targets)

          ;; 1. Activate all VGs
          (activate-lvm)

          ;; 2. Ensure specific LVs active
          (for-each activate-target targets)

          ;; 3. Wait a bit for /sys to settle
          (sleep 1)

          ;; 4. Create mapper symlinks
          (for-each create-mapper-symlink targets)

          #t))))



(define (open-lvm-device-use-sys-1 source targets)
  (with-imported-modules
      (source-module-closure
       '((gnu build file-systems)
         (srfi srfi-13)
         (ice-9 textual-ports)))
    #~(begin
        (use-modules (gnu build file-systems)
                     (srfi srfi-13)
                     (ice-9 textual-ports))
        (let ((source  #$source)
              (targets '#$targets)
              (lvm-bin #$(file-append lvm2-static "/sbin/lvm")))

          (define (list-dm-devices)
            (let ((dir (opendir "/sys/block")))
              (let loop ((entry (readdir dir))
                         (result '()))
                 (if (eof-object? entry)
                     (begin
                       (closedir dir)
                       (reverse result))
                     (loop (readdir dir)
                           (if (string-prefix? "dm-" entry)
                               (cons entry result)
                               result))))))

          (define (find-dm-device name)
            (let loop ((devices (list-dm-devices)))
              (if (null? devices)
                  #f
                  (let ((d (car devices))
                        (rest (cdr devices)))
                    (let ((path (string-append "/sys/block/" d "/dm/name")))
                      (if (and (string-prefix? "dm-" d)
                               (file-exists? path))
                          (let ((n (call-with-input-file path get-line)))
                            (if (string=? n name)
                                d
                                (loop rest)))
                          (loop rest)))))))

          (define (ensure-mapper-symlink trg)
            (let* ((mapper-path (string-append "/dev/mapper/" trg))
                   (dm (find-dm-device trg))
                   (ls-bin #$(file-append coreutils "/bin/ls")))
              (format #t "Ensuring symlink for ~a: mapper-path=~a, dm=~a~%" trg mapper-path dm)
              (system* ls-bin "-l" (string-append "/dev/" dm))
              (if (and dm
                       (file-exists? (string-append "/dev/" dm)))
                (unless (file-exists? mapper-path)
                  (mkdir-p "/dev/mapper")
                  (symlink (string-append "../" dm) mapper-path)
                  (format #t "Created symlink ~a -> ~a~%"
                          mapper-path dm)
                  (system* ls-bin "-l" (string-append "/dev/" dm) mapper-path))
                (format #t "ERROR: Could not find dm device ~a for ~a~%"
                        (string-append "/dev/" dm)
                        trg))))

          (begin
            (let ((ls-bin #$(file-append coreutils "/bin/ls")))
              (format #t "Enabling ~a~%" targets)

              ;; (format #t "Listing /dev/ before activation:~%")
              ;; (system* ls-bin "/dev/")
              ;; (format #t "Listing /dev/mapper before activation:~%")
              ;; (system* ls-bin "-l" "/dev/mapper/")
              ;; (sleep 1)

              ;; Activate VGs/LVs
              (zero? (system* lvm-bin "vgchange" "-ay"))


              ;; (format #t "AFTER Listing /dev/ before activation:~%")
              ;; (system* ls-bin "/dev/")
              ;; (format #t "AFTER Listing /dev/mapper before activation:~%")
              ;; (system* ls-bin "-l" "/dev/mapper/")
              ;; (sleep 1)


              ;; Fallback: activate specific LVs
              (for-each
               (lambda (trg)
                 (zero? (system* lvm-bin
                                 "lvchange" "-aay" "-y"
                                 "--sysinit" "--ignoreskippedcluster"
                                 (string-join
                                  (string-split trg #\-)
                                  "/"))))
               targets)


              ;; (format #t "AFTER1 Listing /dev/ before activation:~%")
              ;; (system* ls-bin "/dev/")
              ;; (format #t "AFTER1 Listing /dev/mapper before activation:~%")
              ;; (system* ls-bin "-l" "/dev/mapper/")
              ;; (sleep 10)

              ;; Find devices and create mapper symlinks
              (for-each
               (lambda (trg)
                 (let retry ((n 5))
                   (let ((dm (find-dm-device trg)))
                     (if dm
                         (ensure-mapper-symlink trg)
                         (when (> n 0)
                           (sleep 1)
                           (retry (- n 1)))))))
               targets)

              ;; Fallback: activate specific LVs
              (for-each
               (lambda (trg)
                 (zero? (system* lvm-bin
                                 "lvchange" "-aay" "-y"
                                 "--sysinit" "--ignoreskippedcluster"
                                 (string-join
                                  (string-split trg #\-)
                                  "/"))))
               targets)


              (let ((trg-mapper-path (string-append "/dev/mapper/" trg)))
                (unless (file-exists? trg-mapper-path)
                  (sleep 1)
                  (zero? (system* lvm-bin "vgchange" "-ay" (car (string-split trg #\-))))
                  (unless (file-exists? trg-mapper-path)
                    (sleep 1)
                    (zero? (system* lvm-bin "lvchange" "-aay" "-y" "--sysinit" "--ignoreskippedcluster"
                                    (string-join (string-split trg #\-) "/")))
                    (unless (file-exists? trg-mapper-path)
                      (sleep 1)
                      (zero? (system* lvm-bin "vgmknodes" "--refresh" (car (string-split trg #\-))))))))

              #t))))))



(define (open-lvm-device-use-sys source targets)
  (with-imported-modules
      (source-module-closure
       '((gnu build file-systems)
         (srfi srfi-13)
         (ice-9 textual-ports)))
    #~(begin
        (use-modules (gnu build file-systems)
                     (srfi srfi-13)
                     (ice-9 textual-ports))

        (let ((source  #$source)
              (targets '#$targets)
              (lvm-bin #$(file-append lvm2-static "/sbin/lvm")))

          ;; Return all device-mapper devices found in /sys/block.
          ;; Always close the directory descriptor.
          (define (list-dm-devices)
            (let ((dir (opendir "/sys/block")))
              (dynamic-wind
                (lambda () #t)
                (lambda ()
                  (let loop ((entry (readdir dir))
                             (result '()))
                    (if (eof-object? entry)
                        (reverse result)
                        (loop (readdir dir)
                              (if (string-prefix? "dm-" entry)
                                  (cons entry result)
                                  result)))))
                (lambda ()
                  (closedir dir)))))

          ;; Find the dm-N device corresponding to an LVM mapper name.
          (define (find-dm-device name)
            (let loop ((devices (list-dm-devices)))
              (if (null? devices)
                  #f
                  (let* ((device (car devices))
                         (rest (cdr devices))
                         (path (string-append
                                "/sys/block/" device "/dm/name")))
                    (if (file-exists? path)
                        (let ((device-name
                               (call-with-input-file path get-line)))
                          (if (string=? device-name name)
                              device
                              (loop rest)))
                        (loop rest))))))

          ;; Create /dev/mapper/NAME -> ../dm-N.
          (define (ensure-mapper-symlink name dm)
            (let ((mapper-path
                   (string-append "/dev/mapper/" name))
                  (dm-path
                   (string-append "/dev/" dm)))

              (if (file-exists? dm-path)
                  (begin
                    (mkdir-p "/dev/mapper")

                    (unless (file-exists? mapper-path)
                      (symlink (string-append "../" dm)
                               mapper-path)

                      (format #t "Created symlink ~a -> ../~a~%"
                              mapper-path dm)))

                  (format #t "ERROR: Device node ~a does not exist~%"
                          dm-path))))

          ;; Activate an individual LV.
          (define (activate-target target)
            (format #t "Activating LV: ~a~%" target)

            (zero?
             (system* lvm-bin
                      "lvchange" "-aay" "-y"
                      "--sysinit" "--ignoreskippedcluster"
                      (string-join
                       (string-split target #\-)
                       "/"))))

          ;; Find the device and create its mapper symlink.
          ;; Retry because device-mapper nodes may appear asynchronously.
          (define (setup-target target)
            (let retry ((remaining 5))
              (let ((dm (find-dm-device target)))
                (cond
                 ((and dm
                       (file-exists? (string-append "/dev/" dm)))
                  (ensure-mapper-symlink target dm))

                 ((> remaining 0)
                  (sleep 1)
                  (retry (- remaining 1)))

                 (else
                  (format #t
                          "ERROR: Could not find device-mapper device for ~a~%"
                          target))))))

          ;; Main activation procedure.
          (format #t "Enabling LVM devices: ~a~%" targets)

          ;; Activate all available volume groups.
          (format #t "Activating all volume groups...~%")
          (zero? (system* lvm-bin "vgchange" "-ay"))

          ;; Fallback: activate requested logical volumes individually.
          (for-each activate-target targets)

          ;; Locate the corresponding dm-N devices and create symlinks.
          (for-each setup-target targets)

          #t))))




(define (open-lvm-device source targets)
  ;; BUG: Fix using https://github.com/Webconverger/webc/blob/1164d83512305d49a8c3dc37b5d26e2d4dd84204/usr/share/initramfs-tools/scripts/init-top/udev
  "Return a gexp that maps SOURCES to TARGETSS as a LVM device, using
'lvm'."
  (with-imported-modules (source-module-closure '((gnu build file-systems)))
    #~(let ((source   #$source)
            (targets  '#$targets)
            (lvm-bin  #$(file-append lvm2-static "/sbin/lvm")))
        ;; Use 'lvm2-static', not 'lvm2', to avoid pulling the
        ;; whole world inside the initrd (for when we're in an initrd).
        (begin
          (format #t "Enabling ~a~%" targets)
          (map (lambda (trg)
                 (let ((trg-mapper-path (string-append "/dev/mapper/" trg)))
                   (unless (file-exists? trg-mapper-path)
                     (zero? (system* lvm-bin "vgscan" "--mknodes"))
                     (unless (file-exists? trg-mapper-path)
                       (sleep 1)
                       (zero? (system* lvm-bin "vgchange" "-ay" (car (string-split trg #\-))))
                       (unless (file-exists? trg-mapper-path)
                         (sleep 1)
                         (zero? (system* lvm-bin "lvchange" "-aay" "-y" "--sysinit" "--ignoreskippedcluster"
                                         (string-join (string-split trg #\-) "/")))
                         (unless (file-exists? trg-mapper-path)
                           (sleep 1)
                           (zero? (system* lvm-bin "vgmknodes" "--refresh" (car (string-split trg #\-))))))))))
               targets)
          #t))))

(define (close-lvm-device source targets)
  "Return a gexp that closes TARGETS, a LVM device."
  #~(let ((source   #$source)
          (targets  '#$targets)
          (lvm-bin  #$(file-append lvm2-static "/sbin/lvm")))
      (format #t "Disabling ~a~%" targets)
      (begin
        (map (lambda (trg)
               (let ((trg-mapper-path (string-append "/dev/mapper/" trg)))
                 (when (file-exists? trg-mapper-path)
                   (zero? (system* lvm-bin "lvchange" "-an" "-y" (string-join (string-split trg #\-) "/"))))))
             targets)
        #t)))

;; The type of LVM mapped devices.
(define lvm-device-mapping (mapped-device-kind (open open-lvm-device-use-sys) ;; (open open-lvm-device-full) ;; (open open-lvm-device)
                                               ;; (check check-lvm-device)
                                               (close close-lvm-device)))


(define* (lotus-lvm-dev-fs-builders serial-id #:key (prefix "vds") (suffix-seq 01) (separator "X"))

  ;; (format #t "serial-id ~a~%" serial-id)

  (define (get-string s)
    (cond ((string? s) s)
          ((procedure? s)
           (s))
          (else (error "Wrong value ~a~%" s))))

  (define (get-number n)
    (cond ((number? n) n)
          ((procedure? n)
           (n))
          (else (error "Wrong value ~a~%" n))))

  (define (get-serial-id serial-id prefix)
    (string-append (get-string prefix)
                   (get-string serial-id)))

  (define (get-group group suffix-seq)
    (let ((suffix-seq (get-number suffix-seq)))
      (string-append group
                     (if (> suffix-seq 0)
                         (format #f "~2'0d" suffix-seq)
                         ""))))

  (define* (dev-target-builder group volume #:key (suffix-seq suffix-seq))
    (string-append (get-serial-id serial-id
                                  prefix)
                   "X"
                   (string-join (list (get-group group
                                                 suffix-seq)
                                      volume)
                                "-")))

  (define* (dev-builder group volume #:key (suffix-seq suffix-seq))
    (mapped-device (source (string-append (get-serial-id serial-id
                                                         prefix)
                                          "X"
                                          (get-group group
                                                     suffix-seq)))
                   (targets (list (string-append (get-serial-id serial-id
                                                                prefix)
                                                 "X"
                                                 (string-join (list (get-group group
                                                                               suffix-seq)
                                                                    volume)
                                                              "-"))))
                   (type   lvm-device-mapping)))

  (define* (fs-builder mount-point
                       group
                       volume
                       #:key
                       (suffix-seq suffix-seq)
                       (type "ext4")
                       (check? #t)
                       (mount? #t)
                       (flags  '())
                       (options #f)
                       (create-mount-point? #t)
                       (needed-for-boot?    #t)
                       (dependencies (list)))
    (file-system (mount-point         mount-point)
                 (device              (string-append "/dev/mapper/"
                                                     (get-serial-id serial-id
                                                                    prefix)
                                                     "X" (string-join (list (get-group group
                                                                                       suffix-seq)
                                                                            volume)
                                                                      "-")))
                 (type                type)
                 (check?              check?)
                 (mount?              mount?)
                 (flags               flags)
                 (options             options)
                 (create-mount-point? create-mount-point?)
                 (needed-for-boot?    needed-for-boot?)
                 (dependencies        dependencies)))

  (define (get-disk-name) (get-serial-id serial-id prefix))

  (values dev-builder
          fs-builder
          dev-target-builder
          get-disk-name))


;; from local-default.scm

;; (define (build-mapped-device source disk-id vg lv)
;;   (mapped-device (source source)
;;                  (targets (list (string-append disk-id "X" (string-append vg "-" lv))))
;;                  (type   lvm-device-mapping)))



;; (define-values (lotus-build-mapped-device lotus-build-file-system lotus-get-disk-name)
;;   (lotus-lvm-dev-fs-builders (lambda () %lotus-disk-serial-id)
;;                              #:prefix (lambda () %lotus-disk-prefix)
;;                              #:suffix-seq (lambda () %lotus-disk-suffix-seq)))

;; (define-values (lotus-local-build-mapped-device lotus-local-build-file-system local-lotus-get-disk-name)
;;   (lotus-lvm-dev-fs-builders (lambda () %local-disk-serial-id)
;;                              #:prefix (lambda () %local-disk-prefix)
;;                              #:suffix-seq 0))


;; (define %local-home-build-mapped-device lotus-build-mapped-device)
;; (define %local-home-build-file-system   lotus-build-file-system)


;; (define* (build-parent-dir-file-system-builder parent-dir
;;                                               #:key
;;                                               (dep-mapped-devs (lambda () %local-udev-lvm-mapped-devices))
;;                                               (builder         lotus-local-build-file-system)
;;                                               (disk-name       local-lotus-get-disk-name)
;;                                               (check?          %local-fs-check?)
;;                                               (mount?          #f)
;;                                               (flags           '())
;;                                               (options         #f)
;;                                               (type            "ext4")
;;                                               (create-mount-point? #f)
;;                                               (needed-for-boot? #f))
;;   (define* (fs-builder vg lv
;;                        #:key
;;                        (dep-mapped-devs dep-mapped-devs)
;;                        (builder         builder)
;;                        (disk-name       disk-name)
;;                        (check?          check?)
;;                        (mount?          mount?)
;;                        (flags           flags)
;;                        (options         options)
;;                        (type            type)
;;                        (create-mount-point? create-mount-point?)
;;                        (needed-for-boot? needed-for-boot?))
;;     (define (get-value v)
;;       (cond ((procedure? v)
;;              (v))
;;             (else v)))
;;     (builder (string-append parent-dir "/" (disk-name) "/" vg "/" lv)
;;              vg
;;              lv
;;              #:check?  check?
;;              #:mount?  mount?
;;              #:flags   flags
;;              #:options options
;;              #:type    type
;;              #:create-mount-point? create-mount-point?
;;              #:needed-for-boot?    needed-for-boot?
;;              #:dependencies        (get-value dep-mapped-devs)))

;; fs-builder


(define* (lotus-devfs-system #:key
                             ;; lotus-lvm-dev-fs-builders
                             (disk-serial-id "CHANGEIT")
                             (disk-prefix    "vds")
                             (disk-suffix-seq 01)
                             (guix-boot-mount? #f)
                             (guix-boot-create-mount-point? #f)
                             (guix-boot-needed-for-boot? #f)
                             (guix-bootefi-mount? #t)
                             (guix-bootefi-create-mount-point? #t)
                             (guix-bootefi-needed-for-boot? #t)
                             (fs-boot-efi-partition (uuid "0000-0000" 'fat32)))
  (let-values (((build-md build-fs _x _y) (lotus-lvm-dev-fs-builders (lambda () disk-serial-id)
                                                                     #:prefix (lambda () disk-prefix)
                                                                     #:suffix-seq (lambda () disk-suffix-seq))))
      (let* ((md-guix-root      (build-md "guix" "root"))
             (md-guix-boot      (build-md "guix" "boot"))
             (md-guix-gnu       (build-md "guix" "gnu"))
             ;; (md-guix-swap      (build-md "guix" "swap"))
             (md-guix-var       (build-md "guix" "var"))
             (md-guix-var-cache (build-md "guix" "varScache"))
             (md-guix-var-lib   (build-md "guix" "varSlib"))
             (md-guix-var-log   (build-md "guix" "varSlog"))
             (md-guix-var-guix  (build-md "guix" "varSguix"))
             (md-guix-var-tmp   (build-md "guix" "varStmp"))
             (md-sys-tmp        (build-md "sys" "tmp"))
             ;; (swap-devices      (if #t
             ;;                       (list (swap-space (target (string-append "/dev/mapper/" disk-prefix disk-serial-id "X" "guix"
             ;;                                                                (if (> disk-suffix-seq 0) (format #f "~2'0d" disk-suffix-seq) "")
             ;;                                                                "-"
             ;;                                                                "swap"))
             ;;                              (list)))))
             (fs-guix-root       (build-fs "/" "guix" "root"
                                           #:check? #t ;; fs-guix-root-check?
                                           #:mount? #t
                                           #:create-mount-point? #t
                                           #:needed-for-boot? #t
                                           ;; #:flags               '(read-only)
                                           ;; #:options             "defaults,ro"
                                           #:dependencies (list md-guix-root)))
             (fs-guix-boot       (build-fs "/boot" "guix" "boot"
                                           #:check?              #t ;; fs-guix-boot-check?
                                           #:mount?              guix-boot-mount?
                                           #:create-mount-point? guix-boot-create-mount-point?
                                           #:needed-for-boot?    guix-boot-needed-for-boot?
                                           #:flags               '(read-only)
                                           #:options             "defaults,ro,noauto"
                                           #:dependencies        (list md-guix-root
                                                                       md-guix-boot
                                                                       fs-guix-root)))
             (fs-guix-gnu        (build-fs "/gnu" "guix" "gnu"
                                           #:check?              #t ;; fs-guix-gnu-check?
                                           #:mount?              #t
                                           #:create-mount-point? #t
                                           #:needed-for-boot?    #t
                                           #:flags               '(read-only)
                                           ;; #:options             "defaults,ro,noauto"
                                           #:dependencies        (list md-guix-root
                                                                       md-guix-gnu
                                                                       fs-guix-root)))
             (fs-sys-tmp        (build-fs "/tmp" "sys" "tmp"
                                          #:check?              #t ;; fs-sys-tmp-check?
                                          #:mount?              #t
                                          #:create-mount-point? #t
                                          #:needed-for-boot?    #t
                                          #:dependencies        (list md-guix-root
                                                                      md-sys-tmp
                                                                      fs-guix-root)))
             (fs-guix-var        (build-fs "/var" "guix" "var"
                                           #:check?              #t ;; fs-guix-var-check?
                                           #:mount?              #t
                                           #:create-mount-point? #t
                                           #:needed-for-boot?    #t
                                           #:dependencies        (list md-guix-root
                                                                       md-guix-var
                                                                       fs-guix-root)))
             (fs-guix-var-cache  (build-fs "/var/cache" "guix" "varScache"
                                           #:check?              #t ;; fs-guix-var-check?
                                           #:mount?              #t
                                           #:create-mount-point? #t
                                           #:needed-for-boot?    #t
                                           #:dependencies        (list md-guix-root
                                                                       md-guix-var
                                                                       md-guix-var-cache
                                                                       fs-guix-root
                                                                       fs-guix-var)))
             (fs-guix-var-lib    (build-fs "/var/lib" "guix" "varSlib"
                                           #:check?              #t ;; fs-guix-var-check?
                                           #:mount?              #t
                                           #:create-mount-point? #t
                                           #:needed-for-boot?    #t
                                           #:dependencies        (list md-guix-root
                                                                       md-guix-var
                                                                       md-guix-var-lib
                                                                       fs-guix-root
                                                                       fs-guix-var)))
             (fs-guix-var-log    (build-fs "/var/log" "guix" "varSlog"
                                           #:check?              #t ;; fs-guix-var-check?
                                           #:mount?              #t
                                           #:create-mount-point? #t
                                           #:needed-for-boot?    #t
                                           #:dependencies        (list md-guix-root
                                                                       md-guix-var
                                                                       md-guix-var-log
                                                                       fs-guix-root
                                                                       fs-guix-var)))
             (fs-guix-var-guix   (build-fs "/var/guix" "guix" "varSguix"
                                           #:check?              #t ;; fs-guix-var-check?
                                           #:mount?              #t
                                           #:create-mount-point? #t
                                           #:needed-for-boot?    #t
                                           #:dependencies        (list md-guix-root
                                                                       md-guix-var
                                                                       md-guix-var-guix
                                                                       fs-guix-root
                                                                       fs-guix-var)))
             (fs-guix-var-tmp   (build-fs "/var/tmp" "guix" "varStmp"
                                          ;; https://unix.stackexchange.com/questions/30489/what-is-the-difference-between-tmp-and-var-tmp
                                          #:check?              #t ;; fs-guix-var-check?
                                          #:mount?              #t
                                          #:create-mount-point? #t
                                          #:needed-for-boot?    #t
                                          #:dependencies        (list md-guix-root
                                                                      md-guix-var
                                                                      md-guix-var-tmp
                                                                      fs-guix-root
                                                                      fs-guix-var)))
             (fs-boot-efi        (file-system (mount-point         "/boot/efi")
                                              (device              fs-boot-efi-partition)
                                              (type                "vfat")
                                              (check?              #t) ;
                                              (mount?              guix-bootefi-mount?)
                                              (create-mount-point? guix-bootefi-create-mount-point?)
                                              (needed-for-boot?    guix-bootefi-needed-for-boot?)
                                              (flags               '(read-only))
                                              ;; (options             "defaults,ro,noauto")
                                              (options             "ro")
                                              (dependencies        (list md-guix-root
                                                                         fs-guix-boot
                                                                         fs-guix-root)))))
        (let ((devices (list md-guix-root      ;8M
                             md-guix-boot      ;12M
                             md-guix-gnu       ;35G
                             md-guix-var       ;10M
                             md-guix-var-cache ;8G
                             md-guix-var-lib   ;30M
                             md-guix-var-log   ;300M
                             md-guix-var-guix  ;350M
                             md-guix-var-tmp   ;1G
                             ;; md-guix-swap      ;1G
                             md-sys-tmp))      ;20G
              (fs (list fs-guix-root
                        fs-guix-boot
                        fs-guix-gnu
                        fs-sys-tmp
                        fs-guix-var
                        fs-guix-var-cache
                        fs-guix-var-lib
                        fs-guix-var-log
                        fs-guix-var-guix
                        fs-guix-var-tmp
                        fs-boot-efi)))
          (values fs-guix-root
                  devices
                  fs)))))

(define* (lotus-devfs-home #:key
                           ;; lotus-lvm-dev-fs-builders
                           (fs-root #f)
                           (disk-serial-id "CHANGEIT")
                           (disk-prefix "vds")
                           (disk-suffix-seq 0))
  (let-values (((build-md build-fs _x _y) (lotus-lvm-dev-fs-builders (lambda () disk-serial-id)
                                                                     #:prefix (lambda () disk-prefix)
                                                                     #:suffix-seq (lambda () disk-suffix-seq))))
    ;; (format #t "disk-id: ~a\n" disk-serial-id)
    ;; (format #t "build-md: ~a\n" build-md)
    ;; (format #t "build-fs: ~a\n" build-fs)
    ;; ((home-build-md home-build-fs) (values build-md build-fs))
    (let* ((md-house-home     (build-md "house" "home" #:suffix-seq 0))

           (fs-house-home     (build-fs "/home" "house" "home"
                                        #:suffix-seq          0
                                        #:check?              #t ;; fs-house-home-check?
                                        #:mount?              #t ;; (if system-init #f #t)
                                        #:create-mount-point? #t
                                        #:needed-for-boot?    #f
                                        #:dependencies        (append (list md-house-home)
                                                                      (if #f ;; fs-root
                                                                          (list fs-root)
                                                                          (list))))))
      (let ((devices (list md-house-home))
            (fs      (list fs-house-home)))
        ;; (format #t "Devices: ~a~%" devices)
        ;; (format #t "File systems: ~a~%" fs)
        (values devices
                fs)))))




(define* (lotus-devfs-swap #:key
                           (disk-serial-id "CHANGEIT")
                           (disk-prefix "vds")
                           (disk-suffix-seq 01))
  (let*-values (((build-md _y build-target _z) (lotus-lvm-dev-fs-builders (lambda () disk-serial-id)
                                                                          #:prefix (lambda () disk-prefix)
                                                                          #:suffix-seq (lambda () disk-suffix-seq))))
    (let ((md-guix-swap       (build-md "guix" "swap"))
          (swap-space-devices (swap-space (target (string-append "/dev/mapper/"
                                                                 (build-target "guix" "swap"))))))
      (values (list md-guix-swap)
              (list swap-space-devices)))))


(define* (lotus-devfs-volumes volume-mappings
                              #:key
                              (parent-dir "/srv/volumes/local")
                              (fs-root #f))

  (define (normalize-mapping entry)
    (match entry
      ;; fully explicit
      ((serial
        (((vg lv)
          (vgroup lvol))
         ...)
        rest ...)
       (apply
        (lambda* (#:key
                  (prefix "vds")
                  (seq 0)
                  (parent-dir parent-dir))
          (list serial
                vg
                lv
                vgroup
                lvol
                prefix seq
                parent-dir))
        rest))
      ((serial
        (((vg lv)) ...)
        rest ...)
       (apply
        (lambda* (#:key
                  (prefix "vds")
                  (seq 0)
                  (parent-dir parent-dir))
          (list serial
                vg
                lv
                vg
                lv
                prefix seq
                parent-dir))
        rest))))


  ;; (display volume-mappings)
  ;; (newline)
  ;; (display (map normalize-mapping
  ;;               volume-mappings))
  ;; (newline)

  (let* ((mfs (map
               (match-lambda
                 ((serial vg-list lv-list vgrp-list lvol-list (? string? prefix) (? number? seq) (? string? parent-dir))
                  (let-values (((build-md build-fs _x diskname) (lotus-lvm-dev-fs-builders (lambda () serial)
                                                                                           #:prefix (lambda () prefix)
                                                                                             #:suffix-seq (lambda () seq))))
                      (let ((mflist (map (lambda (vg lv vgroup lvol)
                                           (format #t "Mapping: serial=~a, vg=~a, lv=~a, vgroup=~a, lvol=~a, prefix=~a, seq=~a~%"
                                                   serial vg lv vgroup lvol prefix seq)
                                           (let* ((md     (build-md vg lv))
                                                  (fs     (build-fs (string-append parent-dir "/" (diskname)"/" vgroup "/" lvol) vg lv
                                                                    #:suffix-seq          seq
                                                                    #:check?              #t ;; (lambda () (fs-check? fs))
                                                                    #:mount?              #t ;; (lambda () (fs-mount? fs))
                                                                    #:create-mount-point? #t
                                                                    #:needed-for-boot?    #f
                                                                    #:dependencies        (append (list md)
                                                                                                  (if #f ;; fs-root
                                                                                                      (list fs-root)
                                                                                                      (list))))))
                                             (list md fs)))
                                         vg-list lv-list vgrp-list lvol-list)))
                        (list (map car mflist)
                              (map cadr mflist))))))
               (map normalize-mapping
                    volume-mappings)))
         (devices      (apply append (map car mfs)))
         (file-systems (apply append (map cadr mfs))))
    (values devices file-systems)))



(define* (feature-mapped-file-systems
          #:key
          (disk-serial-id-system "aaaa")
          (disk-serial-id-home "aaaa")
          (fs-boot-efi-partition (uuid "0000-0000" 'fat32))
          (parent-dir "/srv/volumes/local")
          (volume-mappings '()))


  ;; '(((disk-serial-id-system)
  ;;    (((vg1 lv1) (vg2 lv2))
  ;;     ((vgroup1 lvol1) (vgroup2 lvol2))
  ;;     "vds" 0)))


  (let*-values (((rootfs sys-devices sys-fs) (lotus-devfs-system #:disk-serial-id disk-serial-id-system
                                                                 #:fs-boot-efi-partition fs-boot-efi-partition))
                ((home-devices home-fs) (lotus-devfs-home #:fs-root rootfs
                                                          #:disk-serial-id disk-serial-id-home))
                ((swap-devices swap-space-devices) (lotus-devfs-swap #:disk-serial-id disk-serial-id-system))
                ((volume-devices volume-fs) (lotus-devfs-volumes volume-mappings
                                                                 #:parent-dir parent-dir
                                                                 #:fs-root rootfs)))
    ;; (assert (list? sys-devices) "sys-devices not list")
    ;; (assert (list? home-devices) "home-devices not list")
    ;; (assert (list? sys-fs) "sys-fs not list")
    ;; (assert (list? home-fs) "home-fs not list")
    ;; (for-each (lambda (x)
    ;;             (assert x "sys-device contains #f"))
    ;;           sys-devices)
    ;; (for-each (lambda (x)
    ;;             (assert x "home-device contains #f"))
    ;;           home-devices)
    ;; (for-each (lambda (x)
    ;;             (assert x "sys-fs contains #f"))
    ;;           sys-fs)
    ;; (for-each (lambda (x)
    ;;             (assert x "home-fs contains #f"))
    ;;           home-fs)

    ;; (display "Home devices: ")
    ;; (display home-devices)
    ;; (newline)

    (feature-file-systems #:mapped-devices (append sys-devices
                                                   home-devices
                                                   swap-devices
                                                   volume-devices)
                          #:file-systems (append sys-fs
                                                 home-fs
                                                 volume-fs)
                          #:swap-devices swap-space-devices
                          #:user-pam-file-systems '())))




