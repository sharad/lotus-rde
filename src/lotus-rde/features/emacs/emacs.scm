

(define-module (lotus-rde features misc)
  #:use-module (rde features)
  #:use-module (rde predicates)
  #:use-module (rde system services admin)

  #:use-module (guix gexp)
  #:use-module (guix modules)

  #:use-module (gnu system)
  #:use-module (gnu system setuid)
  #:use-module (gnu services)
  #:use-module (gnu services admin)
  #:use-module (gnu services shepherd)
  #:use-module (gnu services sysctl)
  #:use-module (gnu services base)
  #:use-module (gnu services desktop)
  #:use-module (gnu services sound)
  #:use-module (gnu services shepherd)
  #:use-module (gnu services xorg)
  #:use-module (gnu services admin)
  #:use-module (gnu services sysctl)
  #:use-module (gnu services networking)
  #:use-module (gnu services avahi)
  #:use-module (gnu services dbus)
  #:use-module (gnu home services)
  #:use-module (gnu home services admin)
  #:use-module (gnu home services desktop)
  #:use-module (gnu home services shepherd)

  #:use-module (gnu packages avahi)
  #:use-module (gnu packages nss)
  #:use-module (gnu packages fonts)
  #:use-module (gnu packages glib)
  ;; #:use-module (gnu packages bash)
  #:use-module (gnu packages base)
  #:use-module (gnu packages linux)
  #:export (feature-emacs-lotus))



(define* (feature-emacs-lotus #:key
                              (provide '(xawaken-session
                                         delayed-login-session))
                              (requirement '()))
  (define (get-home-service config)
    (list
     (simple-service
      'emacs-lotus-shepherd-packages
      home-profile-service-type
      (list emacs))
     (service
      'lotus-emacs-services
      home-shepherd-service-type
      (list
       (service
        (shepherd-service
            (provision '(emacs-lotus))
            (start #~(let* ((make-env (lambda (name value)
                                        (string-append name "=" value)))
                            (server "spacemacs")
                            (env (default-environment-variables))
                            (xdg-runtime-dir (getenv "XDG_RUNTIME_DIR"))
                            (emacs-runtime-dir (if (and xdg-runtime-dir
                                                        (file-exists? xdg-runtime-dir))
                                                   (string-append xdg-runtime-dir
                                                                  "/emacs")
                                                   (string-append (getenv "HOME")
                                                                  "/.emacs.d")))
                            (emacs-runtime-dir-server (string-append emacs-runtime-dir
                                                                     "/server"))
                            (emacs-envs (list (make-env "EMACS_SERVER_HOST" "0.0.0.0")
                                              (make-env "EMACS_RUNTIME_DIR" emacs-runtime-dir)
                                              (make-env "EMACS_SERVER_AUTH_DIR" emacs-runtime-dir-server)
                                              (make-env "EMACS_SERVER_SOCKET_DIR" emacs-runtime-dir-server)
                                              (make-env "EMACS_SERVER_DIR" emacs-runtime-dir-server))))
                       (make-forkexec-constructor (list #$(file-append emacs "/bin/emacs") (format #f "--fg-daemon=~a" server))
                                                  #:log-file
                                                  #$(log-file "emacs")
                                                  #:environment-variables (append emacs-envs
                                                                                  env))))
            (stop #~(let* ((xdg-runtime-dir (getenv "XDG_RUNTIME_DIR"))
                           (server "spacemacs")
                           (emacs-runtime-dir (if (and xdg-runtime-dir
                                                       (file-exists? xdg-runtime-dir))
                                                  (string-append xdg-runtime-dir
                                                                 "/emacs")
                                                  (string-append (getenv "HOME")
                                                                 "/.emacs.d")))
                           (server-dir (string-append emacs-runtime-dir
                                                             "/server"))
                           (make-cmd-destructor #$make-cmd-destructor-gexp))
                      (make-cmd-destructor (format #f "emacsclient -f ~a --eval \"(kill-emacs)\" >> ~a 2>&1"
                                                   (string-append server-dir "/" server)
                                                   #$(log-file "emacs")))))
            (respawn? #f)
            (requirement requirement)))))))
  (feature
   (values `((shepherd-awaken-session ,provide)))
   (name 'lotus-emacs-services)
   (home-services-getter get-home-services)))



