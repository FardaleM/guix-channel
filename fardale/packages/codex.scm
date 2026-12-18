(define-module (fardale packages codex)
  #:use-module (guix packages)
  #:use-module (guix download)
  #:use-module (guix build-system trivial)
  #:use-module ((guix licenses) #:prefix license:)
  #:use-module (guix gexp)
  #:use-module (gnu packages compression)
  #:use-module (gnu packages base)
  #:export (codex))

(define-public codex
  (package
    (name "codex")
    (version "0.179.0")
    (source
     (origin
       (method url-fetch)
       (uri (string-append
             "https://github.com/openai/codex/releases/download/rust-v"
             version "/codex-x86_64-unknown-linux-musl.tar.gz"))
       (sha256
        (base32 "id35s8f8am3rhgib9iw9yp050xdp8vygyz6nfiavcm41qy697rs0"))))
    (build-system trivial-build-system)
    (arguments
     (list
      #:modules '((guix build utils))
      #:builder
      #~(begin
          (use-modules (guix build utils)
                       (srfi srfi-26))
          (let* ((source (assoc-ref %build-inputs "source"))
                 (tar (assoc-ref %build-inputs "tar"))
                 (gzip (assoc-ref %build-inputs "gzip"))
                 (out (assoc-ref %outputs "out"))
                 (bin (string-append out "/bin")))
            (setenv "PATH" (string-append (dirname tar) ":" (dirname gzip)))
            (mkdir-p bin)
            (invoke "tar" "-xzf" source "-C" bin)
            (let ((extracted (car (find-files bin "^codex-"))))
              (when extracted
                (rename-file extracted (string-append bin "/codex"))
                (chmod (string-append bin "/codex") #o755)))
            #t))))
    (inputs
     (list tar gzip))
    (home-page "https://github.com/openai/codex")
    (synopsis "Lightweight coding agent that runs in your terminal")
    (description
     "Codex CLI is a coding agent from OpenAI that runs locally on your computer.
This package provides the pre-built binary for x86_64 Linux (musl).")
    (license license:asl2.0)))

codex
