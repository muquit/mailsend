#!/bin/bash
########################################################################
# Generate doc/usage.md from "mailsend -h"
#
#   scripts/mk_usage.sh [path to mailsend binary]   (default ./mailsend)
#
# Build with OpenSSL, otherwise the TLS options will be missing.
# Then run scripts/add_toc.sh to regenerate README.md
########################################################################
MS=${1:-./mailsend}
OUT=doc/usage.md

if [ ! -x "$MS" ]; then
    echo "Error: $MS not found, build mailsend first or give the path"
    exit 1
fi

{
    echo "# Synopsis"
    echo '```'
    "$MS" -h
    echo '```'
} > $OUT
echo "Created $OUT"
