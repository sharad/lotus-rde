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




;; (use-modules (gnu system linux-initrd)
;;              (gnu system mapped-devices)
;;              (srfi srfi-1)
;;              (gnu packages linux)        ; eudev, lvm2
;;              (guix gexp))

(define* (my-initrd file-systems #:key (mapped-devices '()) #:allow-other-keys)

  ;; NOTE:  to get repl -> use gnu.repl in grub linux line then run ,bournish

  (define (lvm-used? mapped-devices)
    (any (lambda (md)
           (eq? (mapped-device-type md) lvm-device-mapping))
         mapped-devices))

  (define initrd-udev-rules
  ;; Keep this minimal. Whether you need 80-drivers.rules depends on
  ;; whether you want modprobe-on-uevent, which needs a modules dir.
   (file-union "initrd-udev-rules"
               `(("50-udev-default.rules"
                  ,(file-append eudev "/lib/udev/rules.d/50-udev-default.rules"))
                 ("60-block.rules"
                  ,(file-append eudev "/lib/udev/rules.d/60-block.rules")))))
                 ;; ("69-dm-lvm.rules" ,(file-append lvm2 "/lib/udev/rules.d/69-dm-lvm.rules"))
                 ;; your own rules via plain-file

  (define udev-pre-mount
    #~(let ((udevd   #$(file-append eudev "/sbin/udevd"))
            (udevadm #$(file-append eudev "/bin/udevadm")))
        (mkdir-p "/run/udev")
        ;; Same variable the udev shepherd service sets, as far as I remember.
        ;; Verify in gnu/services/base.scm (udev-shepherd-service).
        (setenv "EUDEV_RULES_DIRECTORY" #$initrd-udev-rules)
        (invoke udevd "--daemon")
        ;; wait-for-udevd: poll for the control socket
        (let loop ((tries 50))
          (cond ((file-exists? "/run/udev/control") #t)
                ((zero? tries) (error "udevd did not start"))
                (else (usleep 100000) (loop (- tries 1)))))
        (invoke udevadm "trigger" "--action=add")
        (system* udevadm "settle" "--timeout=30")   ; non-fatal
        (invoke udevadm "control" "--exit")
        ;; pre-mount must be true
        #t))

  (raw-initrd file-systems
              #:linux-modules '(...)               ; copy from base-initrd
              #:helper-packages (file-system-packages file-systems)
              #:mapped-devices mapped-devices
              #:pre-mount (if (lvm-used? mapped-devices)
                              udev-pre-mount
                              #t)))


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
(define lvm-device-mapping (mapped-device-kind (open open-lvm-device)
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




