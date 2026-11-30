# How to compile/install from source

## Linux/Unix/Mac OS X

Required packages:

```
# Ubuntu/Debian
sudo apt update
sudo apt install build-essential libssl-dev

# macOS
xcode-select --install
brew install openssl
```

`libssl-dev` (the OpenSSL headers) is needed for STARTTLS and SMTP over SSL. Without it, mailsend is built without them.

Specify the path of OpenSSL with `--with-openssl`. In most Linux systems, it is installed in `/usr`. On macOS with Homebrew, use the path of the OpenSSL package, for example `/usr/local/opt/openssl@3` (`/opt/homebrew/opt/openssl@3` on Apple Silicon). To let a script find OpenSSL and run configure for you, type `scripts/configure.sh` (extra options are passed to configure, set `OPENSSL_DIR` to use a specific OpenSSL). If OpenSSL is installed in non-standard places, type `./configure --help` for options.

```
/bin/sh ./configure --with-openssl=/usr
make
```

Default installation location is `/usr/local`. If you want to change that:

```
/bin/sh ./configure --with-openssl=/usr --prefix=/usr/local/mailsend
make clean
make
# make install
# Or
sudo make install
# Or
make install DESTDIR=/foo
```

Type `make help` to see all the targets. The name of the binary will be `mailsend`. If compiled with OpenSSL, the
support for STARTTLS and SMTP over SSL will be available.

## Linux Debian package

Starting from mailsend v1.18, Debian package is no longer supplied. If you want to build the Debian package yourself, after compiling mailsend, type:

```
ruby scripts/mk_debian_package.rb
```

To install the package, type:

```java
sudo dpkg -i mailsend_1.19-ubuntu_i386.deb
```

To uninstall, type:

```java
sudo dpkg -r mailsend
```

## Microsoft Windows

A compiled binary for MS Windows is supplied on the [releases](https://github.com/muquit/mailsend/releases/) page. **From version 1.20, the Windows binaries (64 bit and 32 bit) are cross compiled on Linux/macOS with [MinGW-w64](https://www.mingw-w64.org/) instead of Microsoft Visual Studio (`Makefile.nmake` is not used anymore).** They are linked statically with [OpenSSL](https://www.openssl.org/) (3.2 or later is recommended, so that the Windows certificate store can be used to verify server certificates) and do not need any DLL other than the ones that come with Windows.

Required packages:

```
# Ubuntu/Debian
sudo apt update
sudo apt install build-essential gcc-mingw-w64-x86-64 \
      gcc-mingw-w64-i686 make perl curl zip

# macOS
brew install mingw-w64
```

`gcc-mingw-w64-i686` is only needed for the 32 bit version. `curl` and `perl` are used to download and build OpenSSL, `zip` is used by `make mingw`.

After `./configure` (see above), type:

```
make win64_mingw       # mailsend.exe, 64 bit
make win32_mingw       # mailsend32.exe, 32 bit
make mingw             # both, and zip them into ./bin
```

The results are in the top directory. `make mingw` also creates in `./bin` the zip files, a checksums file, and `VERSION` and `release_notes.md` in the top directory, for a release with [go-xbuild-go](https://github.com/muquit/go-xbuild-go) (`make release`).

OpenSSL is downloaded (and the checksum is verified) and built only the first time, in `~/.mailsend-mingw-build64` and `~/.mailsend-mingw-build32`, later builds take seconds. To use other directories, type `make win64_mingw MINGW_WORKDIR64=/some/dir` or `make win32_mingw MINGW_WORKDIR32=/some/dir`. Do not use `make -j` with `make mingw`, the builds share the object files.

The targets call `scripts/mk_mingw.sh`, which can also be used without running `./configure`:

```
scripts/mk_mingw.sh ~/.mailsend-mingw-build64         # 64 bit
scripts/mk_mingw.sh -32 ~/.mailsend-mingw-build32     # 32 bit
```

**NOTE:** The native build and the MinGW build use the same object file names (`main.o` etc.). The MinGW targets and `scripts/mk_mingw.sh` remove the old object files before they build. If you build natively afterwards in the same directory, run `make clean` first, otherwise the linker fails with `main.o: file not recognized: file format not recognized`. If you use `Makefile.mingw` directly after a native build, type `make -f Makefile.mingw clean` first.

If OpenSSL is already built for MinGW, `Makefile.mingw` can be used directly:

```
make -f Makefile.mingw OPENSSL_DIR=/opt/openssl-win64
make -f Makefile.mingw clean
```

For 32 bit, configure OpenSSL with the target `mingw` instead of `mingw64` and type:

```
make -f Makefile.mingw CROSS=i686-w64-mingw32- OPENSSL_DIR=/opt/openssl-win32 PROGNAME=mailsend32.exe
```

It can also be built natively on Windows with [MSYS2](https://www.msys2.org/) using the same Makefile. Look at the comments at the top of `Makefile.mingw` for details.
