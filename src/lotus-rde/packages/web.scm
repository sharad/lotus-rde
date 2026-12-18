(define-module (lotus-rde packages web)
  #:use-module (guix packages)
  #:use-module (guix git-download)
  #:use-module (guix build-system go)
  #:use-module ((guix licenses) #:prefix license:))




(define-public step-ca
  (package
    (name "step-ca")
    (version "0.30.2")
    (source
     (origin
       (method git-fetch)
       (uri
        (git-reference
          (url "https://github.com/smallstep/certificates")
          (commit (string-append "v" version))))
       (file-name (git-file-name name version))
       (sha256
        (base32 "09gjswrhddm9s3qp66n9j9gnz9lpw2vragqn6vjk2c3g0n6fpjz1"))))
    (build-system go-build-system)
    (arguments
     (list
      ;; #:go-modules '()
      #:import-path "github.com/smallstep/certificates/cmd/step-ca"))
    (home-page "https://smallstep.com/certificates/")
    (synopsis "Private certificate authority")
    (description
     "step-ca is a private certificate authority for automated
X.509 certificate management.")
    (license license:asl2.0)))
