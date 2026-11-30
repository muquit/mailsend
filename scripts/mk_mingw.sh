#!/bin/bash
#
# Cross-compile a static Windows mailsend.exe with MinGW-w64.
#
#   scripts/mk_mingw.sh [-32] <work dir>
#
# Without -32, a 64 bit mailsend.exe is built. With -32, a 32 bit
# mailsend32.exe is built.
#
# <work dir> is where OpenSSL is downloaded, built and installed
# (<work dir>/openssl-win64, or openssl-win32 with -32). If that directory
# already exists, the OpenSSL step is skipped. The result is in the top
# directory. The 64 bit and 32 bit builds can share the same <work dir>.
#
# Works on macOS and on Linux (Debian/Ubuntu).
# Needs: a MinGW-w64 cross compiler, curl, make, perl, tar
#   macOS:         brew install mingw-w64
#   Debian/Ubuntu: sudo apt install gcc-mingw-w64-x86-64 make perl curl
#   For -32 on Debian/Ubuntu: sudo apt install gcc-mingw-w64-i686
#   (the macOS package mingw-w64 has both)
#
# Optional environment variables:
#   OPENSSL_VERSION  default 3.5.9 (use >= 3.2, for the Windows certificate store)
#   OPENSSL_SHA256   checksum of the tarball, must match the version
#   CROSS            default x86_64-w64-mingw32- (i686-w64-mingw32- with -32)
#   KEEP_BUILD=1     keep the OpenSSL build directory
#
set -e

BITS=64
if [ "$1" = "-32" ]; then
    BITS=32
    shift
fi

DIR=$1
if [ -z "$DIR" ]; then
    echo "usage: $0 [-32] <work dir>"
    exit 1
fi

if [ $BITS = 32 ]; then
    DEFAULT_CROSS=i686-w64-mingw32-
    OSSL_TARGET=mingw
    PROGNAME=mailsend32.exe
    APT_PKG=gcc-mingw-w64-i686
else
    DEFAULT_CROSS=x86_64-w64-mingw32-
    OSSL_TARGET=mingw64
    PROGNAME=mailsend.exe
    APT_PKG=gcc-mingw-w64-x86-64
fi

OPENSSL_VERSION=${OPENSSL_VERSION:-3.5.9}
OPENSSL_SHA256=${OPENSSL_SHA256:-603f5602e2eef00d77fbd429d34dcd5822bb301757a1bc9cdb24c670f1eb859a}
CROSS=${CROSS:-$DEFAULT_CROSS}

if ! command -v ${CROSS}gcc >/dev/null 2>&1; then
    echo "Error: ${CROSS}gcc not found. Install MinGW-w64:"
    if [ "$(uname -s)" = "Darwin" ]; then
        echo "  brew install mingw-w64"
    elif [ -f /etc/debian_version ]; then
        echo "  sudo apt install $APT_PKG make perl curl"
    else
        echo "  install the $BITS bit MinGW-w64 GCC cross compiler of your distribution"
    fi
    exit 1
fi

for tool in curl make perl tar; do
    if ! command -v $tool >/dev/null 2>&1; then
        echo "Error: '$tool' not found. Please install it"
        [ -f /etc/debian_version ] && echo "  sudo apt install $tool"
        exit 1
    fi
done

REPO=$(cd "$(dirname "$0")/.." && pwd)
mkdir -p "$DIR"
DIR=$(cd "$DIR" && pwd)
PREFIX=$DIR/openssl-win$BITS

sha256() {
    if command -v sha256sum >/dev/null 2>&1; then sha256sum "$1" | cut -d' ' -f1
    else shasum -a 256 "$1" | cut -d' ' -f1; fi
}

if [ -f "$PREFIX/lib/libssl.a" ] && [ -f "$PREFIX/lib/libcrypto.a" ]; then
    echo "== OpenSSL already built in $PREFIX, skipping"
else
    TARBALL=openssl-$OPENSSL_VERSION.tar.gz
    BUILD=$DIR/openssl-build
    mkdir -p "$BUILD"
    cd "$BUILD"

    if [ ! -f "$TARBALL" ]; then
        echo "== downloading $TARBALL"
        curl -fL -o "$TARBALL" \
            "https://github.com/openssl/openssl/releases/download/openssl-$OPENSSL_VERSION/$TARBALL"
    fi
    if [ "$(sha256 "$TARBALL")" != "$OPENSSL_SHA256" ]; then
        echo "Error: checksum of $TARBALL does not match, delete it and try again"
        exit 1
    fi
    echo "== checksum ok"

    rm -rf "openssl-$OPENSSL_VERSION"
    tar xzf "$TARBALL"
    cd "openssl-$OPENSSL_VERSION"

    echo "== configuring and building OpenSSL (a few minutes)"
    ./Configure $OSSL_TARGET no-shared no-tests \
        --cross-compile-prefix=$CROSS \
        --prefix="$PREFIX" --openssldir="$PREFIX/ssl" --libdir=lib
    make -j"$(getconf _NPROCESSORS_ONLN 2>/dev/null || echo 2)" build_libs
    make install_dev

    cd "$DIR"
    [ -n "$KEEP_BUILD" ] || rm -rf "$BUILD"
fi

echo "== building $PROGNAME"
cd "$REPO"
# the native build uses the same object file names, remove its objects first
make -f Makefile.mingw PROGNAME=$PROGNAME clean
make -f Makefile.mingw CROSS=$CROSS OPENSSL_DIR="$PREFIX" PROGNAME=$PROGNAME
echo
ls -l "$REPO/$PROGNAME"
