#!/bin/bash
# Make test certificates in the directory given as $1:
#   ca.pem              test CA
#   good.pem/.key       server cert for localhost + 127.0.0.1, signed by the CA
#   other.pem/.key      server cert for other.example only, signed by the CA
#   selfsigned.pem/.key self-signed cert for localhost + 127.0.0.1
# The openssl command can be set with OPENSSL=/path/to/openssl (needs -addext,
# OpenSSL >= 1.1.1; the LibreSSL in /usr/bin on macOS may be too old).
set -e
O=${OPENSSL:-openssl}
D=$1
[ -n "$D" ] || { echo "usage: $0 <output dir>"; exit 1; }
mkdir -p "$D"
cd "$D"

$O req -x509 -newkey rsa:2048 -nodes -keyout ca.key -out ca.pem -days 30 \
   -subj "/CN=Test CA" 2>/dev/null

mk() {  # name, subjectAltName
  $O req -newkey rsa:2048 -nodes -keyout $1.key -out $1.csr -subj "/CN=$1" 2>/dev/null
  printf "subjectAltName=%s\nbasicConstraints=CA:FALSE\n" "$2" > $1.cnf
  $O x509 -req -in $1.csr -CA ca.pem -CAkey ca.key -CAcreateserial \
     -out $1.pem -days 30 -extfile $1.cnf 2>/dev/null
}
mk good  "DNS:localhost,IP:127.0.0.1"
mk other "DNS:other.example"

$O req -x509 -newkey rsa:2048 -nodes -keyout selfsigned.key -out selfsigned.pem \
   -days 30 -subj "/CN=localhost" \
   -addext "subjectAltName=DNS:localhost,IP:127.0.0.1" 2>/dev/null
