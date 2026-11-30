#!/bin/bash
# Tests for the TLS / STARTTLS / dot-stuffing / stdin fixes.
#
#   scripts/tls-test/run_tests.sh /path/to/mailsend
#
# Needs: python3, openssl (set OPENSSL=... to use a different one) and a
# mailsend built with OpenSSL. Everything runs against a local stub server
# (smtpstub.py) on 127.0.0.1/::1, ports BASEPORT.. (default 2600).
# Nothing is sent to a real mail server. Certificates and logs go to a temp
# directory that is removed at the end (KEEP=1 keeps it).
#
# Exit status: 0 if all checks passed, 1 otherwise.

HERE=$(cd "$(dirname "$0")" && pwd)
MS=$1
[ -x "$MS" ] || { echo "usage: $0 /path/to/mailsend"; exit 2; }
BASEPORT=${BASEPORT:-2600}
W=$(mktemp -d "${TMPDIR:-/tmp}/mailsend-tls-test.XXXXXX")
trap '[ -n "$KEEP" ] || rm -rf "$W"' EXIT

bash "$HERE/mkcerts.sh" "$W" || { echo "could not create certificates"; exit 2; }

n=0
pass=0
fail=0
HOST=localhost

check() {  # description, ok(0/1)
  if [ "$2" = 0 ]; then pass=$((pass+1)); printf "PASS  %s\n" "$1"
  else fail=$((fail+1)); printf "FAIL  %s\n" "$1"; fi
}

# t "description" expect(DELIVERED|not-delivered) MODE CERT KEY -- mailsend args...
t() {
  desc=$1; expect=$2; mode=$3; cert=$4; key=$5; shift 6
  n=$((n+1)); port=$((BASEPORT+n))
  OUT=$W/out_$n.txt
  python3 -I "$HERE/smtpstub.py" $port $mode "$W/$cert.pem" "$W/$key.key" "$OUT" &
  sleep 0.7
  err=$("$MS" -smtp "$HOST" -port $port -f a@b.c -t d@e.f -sub test -M hello "$@" \
        2>&1 </dev/null | head -2 | tr '\n' ' ' | cut -c1-110)
  wait
  if grep -aq "D| \.$" "$OUT"; then got=DELIVERED; else got=not-delivered; fi
  if [ "$got" = "$expect" ]; then check "$desc" 0; else
    check "$desc (expected $expect, got $got)" 1; fi
  [ "$got" = "$expect" ] || [ -z "$err" ] || printf "      output: %s\n" "$err"
}

echo "== TLS certificate verification, STARTTLS"
HOST=localhost
t "-ssl, cert from unknown CA (no -cafile)"       not-delivered implicit good good -- -ssl
t "-ssl, -cafile ca.pem"                          DELIVERED     implicit good good -- -ssl -cafile $W/ca.pem
t "-ssl, self-signed cert, no -cafile"            not-delivered implicit selfsigned selfsigned -- -ssl
t "-ssl, self-signed cert, -cafile = that cert"   DELIVERED     implicit selfsigned selfsigned -- -ssl -cafile $W/selfsigned.pem
t "-ssl, cert for other name (host mismatch)"     not-delivered implicit other other -- -ssl -cafile $W/ca.pem
t "-ssl, cert for other name, -no-verify"         DELIVERED     implicit other other -- -ssl -no-verify
t "-ssl, unknown CA, -no-verify"                  DELIVERED     implicit good good -- -ssl -no-verify
HOST=127.0.0.1
t "-ssl, connect by IP, cert has IP SAN"          DELIVERED     implicit good good -- -ssl -cafile $W/ca.pem
t "-ssl, connect by IP, cert without IP SAN"      not-delivered implicit other other -- -ssl -cafile $W/ca.pem
HOST=localhost
t "-starttls, -cafile ca.pem"                     DELIVERED     starttls good good -- -starttls -cafile $W/ca.pem
t "-starttls, unknown CA (no -cafile)"            not-delivered starttls good good -- -starttls
t "-starttls, server without STARTTLS (downgrade)" not-delivered nostarttls good good -- -starttls -cafile $W/ca.pem
t "-starttls + AUTH PLAIN"                        DELIVERED     starttls good good -- -starttls -cafile $W/ca.pem -auth-plain -user u -pass secret
AUTHOUT=$OUT
t "plain connection, no TLS options"              DELIVERED     plain good good --

echo
echo "== credentials only over TLS"
grep -aq '^T:C| AUTH PLAIN' "$AUTHOUT"; check "AUTH PLAIN was sent after the TLS handshake" $?
grep -aq '^C| AUTH' "$AUTHOUT"; [ $? -ne 0 ]; check "no AUTH command in clear text" $?

echo
echo "== dot-stuffing (-msg-body with a '.' line and an SMTP command line)"
printf 'line1\n.\nMAIL FROM:<evil@x.y>\n.dot\n..two\nend\n' > "$W/body.txt"
n=$((n+1)); port=$((BASEPORT+n)); OUT=$W/out_$n.txt
python3 -I "$HERE/smtpstub.py" $port plain "$W/good.pem" "$W/good.key" "$OUT" &
sleep 0.7
"$MS" -smtp 127.0.0.1 -port $port -f a@b.c -t d@e.f -sub test -msg-body "$W/body.txt" </dev/null >/dev/null 2>&1
wait
grep -aq '^D| \.\.$' "$OUT";            check "line '.' sent as '..'" $?
grep -aq '^D| \.\.\.two$' "$OUT";       check "line '..two' sent as '...two'" $?
grep -aq '^D| MAIL FROM:<evil' "$OUT";  check "'MAIL FROM' body line arrived as data" $?
grep -aq '^C| MAIL FROM:.*evil' "$OUT"; [ $? -ne 0 ]; check "'MAIL FROM' body line was not run as a command" $?
grep -aq '^D| \.$' "$OUT";              check "mail terminated and delivered" $?

echo
echo "== stdin: 3000 char line, '.foo' line, lone '.' ends the input"
python3 -c "print('a'*3000); print('.foo'); print('.'); print('AFTER-TERMINATOR')" > "$W/stdin.txt"
n=$((n+1)); port=$((BASEPORT+n)); OUT=$W/out_$n.txt
python3 -I "$HERE/smtpstub.py" $port plain "$W/good.pem" "$W/good.key" "$OUT" &
sleep 0.7
"$MS" -smtp 127.0.0.1 -port $port -f a@b.c -t d@e.f -sub test < "$W/stdin.txt" >/dev/null 2>&1
wait
grep -aq '^D| \.$' "$OUT";            check "long line: mail delivered" $?
grep -aq '^D| \.\.foo$' "$OUT";       check "line '.foo' sent as '..foo'" $?
grep -aq 'AFTER-TERMINATOR' "$OUT";   [ $? -ne 0 ]; check "nothing after the lone '.' was sent" $?

echo
echo "== CR/LF in command line values must be rejected"
for opt in -t -cc -bc -rt -rrr -H -name; do
  if [ "$opt" = "-t" ]; then
    "$MS" -smtp 127.0.0.1 -port 1 -f a@b.c -sub t -M hi -t $'d@e.f\r\nX-Inj: 1' 2>&1 | head -1 | grep -q "Line breaks"
  else
    "$MS" -smtp 127.0.0.1 -port 1 -f a@b.c -sub t -M hi -t d@e.f $opt $'q@r.s\r\nX-Inj: 1' 2>&1 | head -1 | grep -q "Line breaks"
  fi
  check "$opt with CR/LF rejected" $?
done
"$MS" -smtp 127.0.0.1 -port 1 -f $'a@b.c\r\nRCPT TO:<x@y.z>' -sub t -M hi -t d@e.f 2>&1 | head -1 | grep -q "Line breaks"
check "-f with CR/LF rejected" $?
"$MS" -smtp 127.0.0.1 -port 1 -f a@b.c -sub $'x\r\nBcc: z@z.z' -M hi -t d@e.f 2>&1 | head -1 | grep -q "Line breaks"
check "-sub with CR/LF rejected" $?

echo
echo "$pass passed, $fail failed"
[ "$fail" = 0 ]
