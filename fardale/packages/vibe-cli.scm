(define-module (fardale packages vibe-cli)
  #:use-module (guix packages)
  #:use-module (guix build-system trivial)
  #:use-module ((guix licenses) #:prefix license:)
  #:use-module (guix gexp)
  #:use-module (gnu packages python)
  #:use-module (gnu packages package-management)
  #:export (vibe-cli))

(define-public vibe-cli
  (package
    (name "vibe-cli")
    (version "2.25.4")
    (source #f)
    (build-system trivial-build-system)
    (arguments
     (list
      #:modules '((guix build utils))
      #:builder
      #~(begin
          (use-modules (guix build utils))
          (let* ((out (assoc-ref %outputs "out"))
                 (bin (string-append out "/bin"))
                 (uv (assoc-ref %build-inputs "uv"))
                 (python (assoc-ref %build-inputs "python")))
            (mkdir-p bin)
            (call-with-output-file (string-append bin "/vibe")
              (lambda (port)
                (format port "#!/bin/sh\n")
                (format port "export PATH=~a/bin:~a/bin:$PATH\n"
                        uv python)
                (format port "exec ~a/bin/uv tool run --from mistral-vibe==~a vibe \"$@\"\n"
                        uv #$version)))
            (chmod (string-append bin "/vibe") #o755)
            #t))))
    (inputs
     (list python
           (specification->package "uv")))
    (home-page "https://github.com/mistralai/mistral-vibe")
    (synopsis "Minimal CLI coding agent by Mistral")
    (description
     "Mistral Vibe is an open-source coding agent for your terminal.
It provides an interactive chat interface with tools for file manipulation,
code searching, version control, and command execution.

This package is a wrapper that uses uv to run mistral-vibe, which
automatically manages Python dependencies. The first run will download
and cache the package and its dependencies.")
    (license license:asl2.0)))

vibe-cli
