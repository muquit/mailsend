#!/bin/sh
########################################################################
# Find OpenSSL and run ./configure --with-openssl=<dir>
#
#   scripts/configure.sh [other configure options]
#
# Examples:
#   scripts/configure.sh
#   scripts/configure.sh --prefix=/usr/local/mailsend
#
# Set OPENSSL_DIR to use a specific OpenSSL, for example:
#   OPENSSL_DIR=/opt/homebrew/opt/openssl@3 scripts/configure.sh
########################################################################

cd "$(dirname "$0")/.." || exit 1

has_ssl()
{
    [ -f "$1/include/openssl/ssl.h" ]
}

find_openssl()
{
    if [ -n "$OPENSSL_DIR" ]; then
        echo "$OPENSSL_DIR"
        return 0
    fi

    # Homebrew (macOS): prefer 3.x
    if command -v brew >/dev/null 2>&1; then
        d=$(brew --prefix openssl@3 2>/dev/null)
        if [ -n "$d" ] && has_ssl "$d"; then
            echo "$d"
            return 0
        fi
    fi

    for d in /opt/homebrew/opt/openssl@3 /usr/local/opt/openssl@3 \
             /usr /usr/local /opt/local; do
        if has_ssl "$d"; then
            echo "$d"
            return 0
        fi
    done
    return 1
}

dir=$(find_openssl)
if [ -z "$dir" ] || ! has_ssl "$dir"; then
    echo "Could not find OpenSSL headers (include/openssl/ssl.h)." >&2
    echo "Ubuntu/Debian: sudo apt install libssl-dev" >&2
    echo "macOS:         brew install openssl" >&2
    echo "Or set OPENSSL_DIR=/path/to/openssl and run again." >&2
    exit 1
fi

echo "Using OpenSSL in: $dir"
echo "Running: /bin/sh ./configure --with-openssl=$dir $*"
exec /bin/sh ./configure --with-openssl="$dir" "$@"
