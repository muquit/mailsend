Tests for the TLS, STARTTLS, dot-stuffing, stdin and CR/LF fixes.

  OPENSSL=/usr/local/opt/openssl@4/bin/openssl \
      scripts/tls-test/run_tests.sh /path/to/mailsend

Needs python3, an openssl command (>= 1.1.1, set with OPENSSL=) and a mailsend
built with OpenSSL. Everything runs against a local stub SMTP server
(smtpstub.py) on ports 2600 and up (BASEPORT=nnnn to change). Nothing is sent to
a real server. Test certificates are created in a temp directory that is removed
at the end (KEEP=1 keeps it).

Not covered: the Windows certificate store, Visual Studio builds, real servers.
