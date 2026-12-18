(define-module (lotus-rde lib utils)
  #:use-module (ice-9 match)
  #:use-module (ice-9 hash-table)
  #:use-module (ice-9 format)
  #:use-module (ice-9 popen)
  #:use-module (ice-9 ftw)
  #:use-module (ice-9 pretty-print)
  #:use-module (ice-9 threads)
  #:use-module (ice-9 textual-ports)
  #:use-module (ice-9 rdelim)
  #:use-module (srfi srfi-1)
  #:use-module (srfi srfi-11)
  #:use-module (srfi srfi-13)
  #:use-module (system foreign)
  #:use-module (guix gexp)
  #:use-module (guix modules)
  #:use-module (guix packages)
  #:use-module (guix build-system trivial)
  ;; #:use-module (gnu packages)
  ;; #:use-module (gnu packages base)
  #:use-module (guix build utils)
  #:use-module (gnu system mapped-devices)
  #:use-module (gnu system file-systems)
  #:use-module (gnu system uuid)
  #:use-module (gnu packages linux)
  #:use-module (gnu packages gnome)
  #:use-module (rde features)
  #:export (lotus-rde-config-values-hash
            lotus-rde-config-values-alist
            lotus-rde-config-values-hash-print
            lotus-rde-config-values-alist-print
            log-file
            log-file-gexp
            make-cmd-destructor
            make-cmd-destructor-gexp
            get-secret-gexp
            get-active-requirements
            find-dependent-services
            file->package
            ;; lotus-assert
            ensure-rw-mount
            ensure-umount))


(define (lotus-assert condition . msg)
  (throw-message
   condition
   (if (null? msg)
       (list "Assertion failed")
       msg)))


(define (lotus-rde-config-values-hash config)
  ((@@ (rde features) rde-config-values) config))

(define (lotus-rde-config-values-alist config)
  ((@@ (rde features) rde-config-values-alist) config))

(define (lotus-rde-config-values-hash-print config)
  (hash-for-each-handle pretty-print
                        (lotus-rde-config-values-hash config)))

(define (lotus-rde-config-values-alist-print config)
  (pretty-print (lotus-rde-config-values-alist config)))


(define (log-file name)
  #~(string-append
     (or (getenv "XDG_STATE_HOME")
         (string-append (getenv "HOME")
                        "/.local/state"))
     "/log/"
     #$name
     ".log"))

(define log-file-gexp
  #~(lambda (name)
      (string-append
       (or (getenv "XDG_STATE_HOME")
           (string-append (getenv "HOME")
                          "/.local/state"))
       "/log/"
       name
       ".log")))

(define (make-cmd-destructor . command)
  (let ((system-destructor (apply make-system-destructor command))
        (kill-destructor   (make-kill-destructor)))
    (lambda (running . args)
      (apply kill-destructor running args)
      (apply system-destructor running args))))


(define make-cmd-destructor-gexp
  #~(lambda command
      (let ((system-destructor
             (apply make-system-destructor
                    command))
            (kill-destructor
             (make-kill-destructor)))
        (lambda (running . args)
          (apply kill-destructor
                 running
                 args)
          (apply system-destructor
                 running
                 args)))))


;; #~(begin
;;     (use-modules (ice-9 popen)
;;                  (ice-9 textual-ports)
;;                  (ice-9 ftw)
;;                  (srfi srfi-13))
;;     (lambda ( . args)
;;          (define (get-secret key value)
;;            (let loop ((attempt 0))
;;              (let* ((port
;;                      (open-pipe* OPEN_READ
;;                                  #$(file-append libsecret
;;                                                 "/bin/secret-tool")
;;                                  "lookup"
;;                                  key value))
;;                     (password (get-line port))
;;                     (status (close-pipe port)))

;;                (if (and (zero? (status:exit-val status))
;;                         (not (eof-object? password))
;;                         (not (string-null? password)))

;;                    password

;;                    (if (< attempt 10)
;;                        (begin
;;                          (sleep 2)
;;                          (loop (+ attempt 1)))
;;                        (error "Unable to retrieve rclone password"))))))))


(define get-secret-gexp
  ;; (use-modules (ice-9 popen)
  ;;              (ice-9 textual-ports)
  ;;              (ice-9 ftw)
  ;;              (srfi srfi-13))
  #~(lambda (key value)
      (let* ((popen-module
              (resolve-interface '(ice-9 popen)))
             (textual-module
              (resolve-interface '(ice-9 textual-ports)))
             (open-pipe*
              (module-ref popen-module 'open-pipe*))
             (close-pipe
              (module-ref popen-module 'close-pipe))
             (get-string-all
              (module-ref textual-module 'get-string-all)))

        (let loop ((attempt 0))
          (let* ((port
                  (open-pipe* "r"
                              #$(file-append libsecret
                                             "/bin/secret-tool")
                              "lookup"
                              key value))
                 (password (get-string-all port))
                 (status (close-pipe port))
                 (password
                  (if (and (> (string-length password) 0)
                           (char=? (string-ref password
                                               (- (string-length password) 1))
                                   #\newline))
                      (substring password 0 (- (string-length password) 1))
                      password)))

            (if (and (zero? (status:exit-val status))
                     (not (string=? password "")))
                password
                (if (< attempt 10)
                    (begin
                      (sleep 2)
                      (loop (+ attempt 1)))
                    (error "Unable to retrieve rclone password"))))))))



(define (get-active-requirements config requirements)
  (filter (lambda (req)
            (let ((shepherd-req (string->symbol (string-append "shepherd-" (symbol->string req)))))
              (get-value shepherd-req config #f)))
          requirements))

(define (find-dependent-services config service)
  (define (find-symbols ht prefix sym)
    (hash-fold
     (lambda (k v result)
       (if (and (string? k)
                (string-prefix? prefix k)
                (list? v)
                (member sym v))
           (cons
            (string->symbol
             (substring k (string-length prefix)))
            result)
           result))
     '()
     ht))
  (find-symbols (lotus-rde-config-values-hash config)
                "shepherd-"
                service))


(define (file->package name prog)
  (package
    (name name)
    (version "0")
    (source #f)

    (build-system trivial-build-system)

    (arguments
     (list
      #:modules
      '((guix build utils))
      ;; #:imported-modules
      ;; %gnu-build-system-modules
      #:builder
      #~(begin
          (use-modules
           (guix build utils))
          (let ((out
                 (assoc-ref %outputs "out")))

            ;; mkdir -p equivalent
            (mkdir-p
             (string-append out "/bin"))

            ;; install wrapper
            (symlink
             #$prog
             (string-append
              out
              "/bin/"
              #$name))))))

    (synopsis name)
    (description name)
    (home-page "")

    ;; choose real license later
    (license #f)))


;; Check if mounted
(define (mounted? mount-point)
  (call-with-input-file "/proc/mounts"
    (lambda (port)
      (let loop ()
        (let ((line (read-line port 'concat)))
          (if (eof-object? line)
              #f
              (let* ((fields (string-split line #\space))
                     (target (list-ref fields 1)))
                (if (string=? target mount-point)
                    #t
                    (loop)))))))))


;; Ensure mount is rw
(define (ensure-rw-mount mount-point)

  (define MS_REMOUNT 32)

  ;; Find device from /etc/fstab
  (define (find-device-for mount-point)
    (call-with-input-file "/etc/fstab"
      (lambda (port)
        (let loop ()
          (let ((line (read-line port 'concat)))
            (cond
             ((eof-object? line)
              #f)

             ;; skip comments/empty
             ((or (string-prefix? "#" line)
                  (string-null? (string-trim line)))
              (loop))

             (else
              (let ((fields
                     (filter
                      (lambda (x)
                        (not (string-null? x)))
                      (string-split line #\space))))

                (if (and (>= (length fields) 2)
                         (string=? (list-ref fields 1)
                                   mount-point))
                    (list-ref fields 0)
                    (loop))))))))))

  ;; Check if mounted read-only
  (define (mount-read-only? mount-point)
    (call-with-input-file "/proc/mounts"
      (lambda (port)
        (let loop ()
          (let ((line (read-line port 'concat)))
            (if (eof-object? line)
                #f
                (let* ((fields (string-split line #\space))
                       (target (list-ref fields 1))
                       (opts   (list-ref fields 3)))
                  (if (string=? target mount-point)
                      (member "ro"
                              (string-split opts #\,))
                      (loop)))))))))

  ;; Find filesystem type using blkid
  (define (filesystem-type device)
    (let* ((pipe (open-pipe* OPEN_READ
                             "blkid"
                             "-o"
                             "value"
                             "-s"
                             "TYPE"
                             device))
           (result (string-trim-right (read-string pipe))))
      (close-pipe pipe)
      result))




  (let ((device (find-device-for mount-point)))
    (if (not device)
        (error "No device found for mount-point"
               mount-point)

        (let ((fs-type (filesystem-type device)))
          (cond

           ;; not mounted
           ((not (mounted? mount-point))
            (format #t "Mounting ~a on ~a\n"
                    device mount-point)
            (mount device mount-point fs-type 0 "rw"))

           ;; mounted ro
           ((mount-read-only? mount-point)
            (format #t "Remounting ~a rw\n"
                    mount-point)
            (mount device
                   mount-point
                   fs-type
                   MS_REMOUNT
                   "rw"))

           ;; already rw
           (else
            (format #t "~a already rw\n"
                   mount-point)))))))


;; Ensure unmounted
(define (ensure-umount mount-point)
  (if (mounted? mount-point)

      (begin
        (format #t
                "Unmounting ~a\n"
                mount-point)

        (umount mount-point))

      (format #t
              "~a already unmounted\n"
              mount-point)))

;; Example:
;; (ensure-rw "/boot/efi")


