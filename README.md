[![Downloads](https://img.shields.io/github/downloads/muquit/mailsend/total.svg)](https://github.com/muquit/mailsend/releases)
# Table Of Contents
- [Announcement (Feb-11-2019)](#announcement-feb-11-2019)
- [Introduction](#introduction)
- [Download source/binary](#download-sourcebinary)
- [Supported Platforms](#supported-platforms)
- [Features](#features)
- [Version 1.20 (Nov-29-2026)](#version-120-nov-29-2026)
- [Synopsis](#synopsis)
- [How to compile/install from source](#how-to-compileinstall-from-source)
  - [Linux/Unix/Mac OS X](#linuxunixmac-os-x)
  - [Linux Debian package](#linux-debian-package)
  - [Microsoft Windows](#microsoft-windows)
- [Known Issues](#known-issues)
- [FAQ](#faq)
  - [Can an attachment be part of the mail body?](#can-an-attachment-be-part-of-the-mail-body)
  - [How to find out the capabilities of a SMTP server?](#how-to-find-out-the-capabilities-of-a-smtp-server)
  - [How to embed images in HTML?](#how-to-embed-images-in-html)
  - [Does mailsend support IPv6?](#does-mailsend-support-ipv6)
  - [How to send mail via gmail?](#how-to-send-mail-via-gmail)
  - [Does mailsend support multibyte non-ascii input?](#does-mailsend-support-multibyte-non-ascii-input)
  - [Can this program be used as a mail sender from web browsers?](#can-this-program-be-used-as-a-mail-sender-from-web-browsers)
  - [Does the program support ESMTP authentication?](#does-the-program-support-esmtp-authentication)
  - [What's the difference between -ssl and -starttls?](#whats-the-difference-between-ssl-and-starttls)
  - [How to send mail to multiple people?](#how-to-send-mail-to-multiple-people)
  - [Does mailsend verify certificates while making SSL connections?](#does-mailsend-verify-certificates-while-making-ssl-connections)
  - [I send mail but the mail never reaches the destination. What's wrong?](#i-send-mail-but-the-mail-never-reaches-the-destination-whats-wrong)
  - [What are the valid MIME types?](#what-are-the-valid-mime-types)
  - [Windows says mailsend.exe was blocked by Device Guard policy](#windows-says-mailsendexe-was-blocked-by-device-guard-policy)
- [Examples](#examples)
  - [Show server info](#show-server-info)
  - [STARTTLS + AUTHENTICATION](#starttls-authentication)
  - [SSL + AUTHENTICATION](#ssl-authentication)
  - [One line messages](#one-line-messages)
  - [Attachments](#attachments)
  - [Including a body](#including-a-body)
- [License (is MIT)](#license-is-mit)

# Announcement (Feb-11-2019)

If you use mailsend, please try [mailsend-go](https://github.com/muquit/mailsend-go). Your feedback will be appreciated.

mailsend will still be maintained (critical security fixes) but no new features will be added.

Thanks!

# Introduction

**mailsend** is a simple command line program to send mail via [SMTP](http://www.ietf.org/rfc/rfc0821.txt?number=821) protocol. Long time ago, I needed to send a piece of alert mail from a program in a networked Windows machine, but could not find a simple program like this installed. So I wrote one. You might find it useful as well. The program does not use any config file and I plan to keep it that way. **From version 1.17b1+, IPv6 is supported in all platforms.** Suggestions, bug reports are always welcome. If you have any question, request or suggestion, please enter it in the [Issues](https://github.com/muquit/mailsend/issues/) with appropriate label.

# Download source/binary

To download source/binaries, please go to the [releases](https://github.com/muquit/mailsend/releases/) page.

Bug fixes and stable features are merged from dev branch to master branch every now and then. Clone the repo if you want the latest code.

Only Windows binaries (64 bit and 32 bit) are released, as zip files. On Windows 10 (version 1803) and later, `tar` is included and can extract them, no extra tool is needed.

To see what is in the zip:

```
C:\Users\admin>tar -tvf mailsend-v1.20-windows-amd64.d.zip
drwxr-xr-x  0 501    20          0 Nov 25 19:59 mailsend-v1.20-windows-amd64.d/
-rwxr-xr-x  0 501    20    6153216 Nov 25 19:59 mailsend-v1.20-windows-amd64.d/mailsend.exe
-rw-r--r--  0 501    20      12044 Nov 25 19:59 mailsend-v1.20-windows-amd64.d/README.md
-rw-r--r--  0 501    20       1105 Nov 25 19:59 mailsend-v1.20-windows-amd64.d/LICENSE.txt
```

To extract it:

```
C:\Users\admin>tar -xf mailsend-v1.20-windows-amd64.d.zip
```

The zip creates a directory with `mailsend.exe`, `LICENSE.txt` and `README.md` inside. Copy `mailsend.exe` to a directory in your PATH.

# Supported Platforms

* Microsoft Windows
* Linux/Unix
* Mac OS X

It should compile on any POSIX compliant system. Works on 64 bit systems.

# Features
Few main features:

* ESMTP Authentication
* IPv6 transport
* Attachments
* Embed images in HTML
* Send mail to a list of users

# Version 1.20 (Nov-29-2026)
The current stable version of mailsend is 1.20, released on Nov-29-2026

Please look at [ChangeLog](ChangeLog.md) for what has changed in the current version.

# Synopsis
```

 Version: @(#) mailsend v1.20

 Copyright: MIT. It is illegal to use this software for Spamming

 (Compiled with OpenSSL version: OpenSSL 3.6.5 29 Sep 2026)
 usage: mailsend [options]
 Where the options are:
  -copyright            - show copyright information
  -4                    - Force to use IPv4 address of SMTP server
  -6                    - Force to use IPv6 address of SMTP server
  -smtp hostname/IP*    - Hostname/IP address of the SMTP server
  -port SMTP port       - SMTP port
  -domain    domain     - domain name for SMTP HELO/EHLO
  -t    to,to..*        - email address/es of the recipient/s
  -cc   cc,cc..         - carbon copy address/es
  +cc                   - do not ask for Carbon Copy
  -ct   seconds         - Connect timeout. Default is 5 seconds
  -read-timeout seconds - Read timeout. Default is 5 seconds
  -bc   bcc,bcc..       - blind carbon copy address/es
  +bc                   - do not ask for Blind carbon copy
  +D                    - do not add Date header
  -f    address*        - email address of the sender
  -sub  subject         - subject
  -list_address file    - a file containing a list of email addresses
  -log file             - write log messages to this file
  -cs   character set   - for text/plain attachments (default is us-ascii)
  -separator character  - separator used with -attach. Default is comma (,)
                          If used must be specified before -attach
  -enc-type type        - encoding type. base64, 8bit, 7bit etc.
                          Default is base64. Special type is "none"
  -aname name           - name of the attachment. Default is filename
  -content-id id        - content-id in the attachment
  -mime-type type       - MIME type
  -dispostion val       - "attachment" or "inline". Default is "attachment"
  -attach file,mime_type,[i/a] (i=inline,a=attachment)
                        - attach this file as attachment or inline
  -show-attach          - show attachment in verbose mode, default is no
  -show-mime-types      - show the compiled in MIME types
  -M    "one line msg"  - attach this one line text message
  -content-type type    - Content type. Default: multipart/mixed
  -msg-body path        - Path of the file to include as body of mail
  -embed-image image    - Path of image to embed in HTML
  -H    "header"        - Add custom Header
  -name "Full Name"     - add name in the From header
  -v                    - verbose mode
  -V                    - show version info
  -w                    - wait for a CR after sending the mail
  -rt  email_address    - add Reply-To header
  -rrr email_address    - request read receipts to this address
  -rp                   - return-path address
  -ssl                  - SMTP over SSL
  -starttls             - use STARTTLS (abort if not possible)
  -cafile file.pem      - verify the server certificate with these CAs
  -no-verify            - do not verify the server certificate (insecure)
  -auth                 - try CRAM-MD5,LOGIN,PLAIN in that order
  -auth-cram-md5        - use AUTH CRAM-MD5 authentication
  -auth-plain           - use AUTH PLAIN authentication
  -auth-login           - use AUTH LOGIN authentication
  -user username        - username for ESMTP authentication
  -pass password        - password for ESMTP authentication
  -example              - show examples
  -ehlo                 - force EHLO
  -info                 - show SMTP server information
  -help                 - shows this help
  -q                    - quiet

 The options with * must be specified
 Environment variables:
  SMTP_USER_PASS for plain text password (-pass)
```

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

# Known Issues

* For non ascii characters, MIME headers are not converted as per RFC2047
* In Windows, non ascii characters can not be entered in subject or with +-M+ from
command line (Works fine in Linux and Mac). **mailsend** uses standard C
string functions and Windows versions do not know about multibyte input
from command line ([Issue# 14](https://github.com/muquit/mailsend/issues/14)). If anyone is familiar with it, you are welcome to implement the support, unfortunately I do not have time at this time.

# FAQ

This FAQ was written for mailsend v1.17b15+. Some outputs below are from older versions.

## Can an attachment be part of the mail body?

Yes. mailsend supports attachments as inline with the option `-attach "file,MIME type,i"`. Any decent mail reader (gmail does, ThunderBird does) will display the attachment as a body of the mail but it is up to the mail reader to do so. mailsend can not do anything about it.

Microsoft Outlook does not support inline content-disposition MIME header by design. Please look at the Microsoft Knowledge base article <http://support.microsoft.com/kb/814111> for detail.

My observation about Outlook 2010 is, if the very first attachment is attached as inline, it shows up as embedded in the body. The rest of the attachments show up as regular attachments, no matter what kind of content-disposition is used. I have no idea what kind of logic they are using!

**However** mailsend v1.17b15+ has a feature to include **one** text or HTML file has as message body with flag `-msg-body file`. It also has a feature to embed images inside HTML which is supported by most mail readers including Outlook. There are some scripts for testing embedding images in HTML in the [test/](test) directory.

## How to find out the capabilities of a SMTP server?

Type any of:

**c:\> mailsend.exe -info -smtp localhost**

```
[S] 220 t105 ESMTP Exim 4.76 Sun, 04 Mar 2012 14:13:24 -0500
[C] EHLO localhost
[S] 250-t105 Hello localhost [127.0.0.1]
[S] 250-SIZE 52428800
[S] 250-PIPELINING
[S] 250 HELP
[C] QUIT
[S] 221 t105 closing connection
```

**c:\> mailsend.exe -info -port 587 -smtp smtp.gmail.com**

```
smtp.gmail.com
SMTP server: smtp.gmail.com, Port: 587
[S] 220 mx.google.com ESMTP xxxxxxxxxxxxxxxx.8
[C] EHLO localhost
[S] 250-mx.google.com at your service, [x.x.x.x]
[S] 250-SIZE 35882577
[S] 250-8BITMIME
[S] 250-STARTTLS
[S] 250 ENHANCEDSTATUSCODES
[C] STARTTLS
[S] 220 2.0.0 Ready to start TLS
Cipher: ECDHE-RSA-RC4-SHA
Certificate information:
Subject: /C==US/ST==California/L==Mountain View/O==Google Inc/CN==smtp.gmail.com
Issuer: /C==US/O==Google Inc/CN==Google Internet Authority
[C] EHLO localhost
[S] 250-mx.google.com at your service, [x.x.x.x]
[S] 250-SIZE 35882577
[S] 250-8BITMIME
[S] 250-AUTH LOGIN PLAIN XOAUTH
[S] 250 ENHANCEDSTATUSCODES
[C] QUIT
[S] 221 2.0.0 closing connection xxxxxxxxxxxxxxxx.8
```

**c:\> mailsend.exe -info -port 465 -ssl -smtp smtp.gmail.com**

```
smtp smtp.gmail.com
SMTP server: smtp.gmail.com, Port: 465
Cipher: ECDHE-RSA-RC4-SHA
Certificate information:
Subject: /C==US/ST==California/L==Mountain View/O==Google Inc/CN==smtp.gmail.com
Issuer: /C==US/O==Google Inc/CN==Google Internet Authority
[S] 220 mx.google.com ESMTP xxxxxxxxxxxxxxxx.19
[C] EHLO localhost
[S] 250-mx.google.com at your service, [xxx.xxx.xxx.xxx]
[S] 250-SIZE 35882577
[S] 250-8BITMIME
[S] 250-AUTH LOGIN PLAIN XOAUTH
[S] 250 ENHANCEDSTATUSCODES
[C] QUIT
[S] 221 2.0.0 closing connection xxxxxxxxxxxxxxxx.19
```

## How to embed images in HTML?

mailsend v1.17b15+ has has a feature to embed images inside HTML which is supported by most mail readers including Outlook. This feature can be used to embed one complicated messsage body of the mail. Note: `-msg-body file.txt` can embed only one text file as message body.

Two screenshots of embedded image in HTML file are shown below:

The HTML file [test/embed_image1.html](test/embed_image1.html) is used to send this mail.

![embed1.png](images/embed1.png)

The HTML file [test/embed_image2.html](test/embed_image2.html) is used to send this mail.

![embed2.png](images/embed2.png)

To embed images in HTML one below another (without HTML file), mailsend can be run as below:

```
mailsend -sub "Embed 2 images in HTML, one below the other" \
      -from mailsend@gmail.com -to mailsend@gmail.com \
      -smtp smtp.gmail.com -port 587 -starttls -auth \
      -user mailsend.test@gmail.com -cs ISO-8859-1 \
      -embed-image "test/blue.png" \
      -embed-image "test/green.png"
```

Note: No content ids are specified, they will be generated. The mail will like:

![embed3.png](images/embed3.png)

If you look at the mail at gmail (select Show original), it will look like:

```
Subject: Embed 2 images in HTML, one below the other
From: mailsend.test@gmail.com
Date: Sun, 05 Oct 2014 15:18:10 -0400
To: mailsend@gmail.com
X-Mailer: @(#) mailsend v1.17b15 (Unix)
X-Copyright: BSD. It is illegal to use this software for Spamming
Mime-version: 1.0
Content-type: multipart/related; boundary="NxSfacGEuTT0nqf7"

--NxSfacGEuTT0nqf7
Content-Type: multipart/alternative; boundary=Stw5amS+Ppc1NmFl

--Stw5amS+Ppc1NmFl
Content-Type: text/html; charset=ISO-8859-1

<img src="cid:ii1_FsOAfO89d/e04/32" alt="inline image 1"><br>
<img src="cid:ii2_Z5T3o06Y3iw8DIFf" alt="inline image 2"><br>

--Stw5amS+Ppc1NmFl--
--NxSfacGEuTT0nqf7
Content-Type: image/png
Content-ID: <ii1_FsOAfO89d/e04/32>
X-Attachment-Id: ii1_FsOAfO89d/e04/32
Content-Transfer-Encoding: base64

<base64 content here>
--NxSfacGEuTT0nqf7
Content-Type: image/png
Content-ID: <ii2_Z5T3o06Y3iw8DIFf>
X-Attachment-Id: ii2_Z5T3o06Y3iw8DIFf
Content-Transfer-Encoding: base64

<base64 content here>
--NxSfacGEuTT0nqf7--
--NxSfacGEuTT0nqf7--
```

## Does mailsend support IPv6?

From v1.17b1, IPv6 is supported in all platforms. If you have IPv6 (native or through tunnel), mailsend will use IPv6 automatically if the fqdn of the SMP server resolves to an IPv6 address. Or you can just specify the IPv6 address of the SMTP server.
Example:

**c:\> mailsend.exe -v -info -smtp smtp.gmail.com**

```
Connecting to SMTP server: smtp.gmail.com at Port: 25
Connection timeout: 5 secs
libmsock: using getaddrinfo
 AF_INET6
 IPv6 address: [2607:f8b0:400c:c03::6c]:25 <-------
 EINPROGRESS==10036,EWOULDBLOCK==10035
 conenct(): socket==312,rc==-1, errno==10035
 Try socket 312
[S] 220 mx.google.com ESMTP q19sm8376288vdf.21
[C] EHLO localhost
[S] 250-mx.google.com at your service, [2001:xxx:xxxx:xxx::x]
[S] 250-SIZE 35882577
[S] 250-8BITMIME
[S] 250-STARTTLS
[S] 250 ENHANCEDSTATUSCODES
[C] STARTTLS
[S] 220 2.0.0 Ready to start TLS
Cipher: ECDHE-RSA-RC4-SHA
Certificate information:
Subject: /C==US/ST==California/L==Mountain View/O==Google Inc/CN==smtp.gmail.com
Issuer: /C==US/O==Google Inc/CN==Google Internet Authority
[C] EHLO localhost
[S] 250-mx.google.com at your service, [2001:xxx:xxxx:xxx::x]
[S] 250-SIZE 35882577
[S] 250-8BITMIME
[S] 250-AUTH LOGIN PLAIN XOAUTH
[S] 250 ENHANCEDSTATUSCODES
[C] QUIT
```

## How to send mail via gmail?

Please look at the [Examples](doc/examples.md) section. Look for -ssl and -starttls and -port.

## Does mailsend support multibyte non-ascii input?

At this time it only works in linux and mac. In windows it will be needed to change code to support reading multibyte characters input from command line. Here is an example of non-ascii input in mac, mailsend 1.17b14 was running in linux (the screenshots are no longer available).

The verbose output looks something like:

```
Date: Sun, 20 Oct 2013 20:42:44 -0400
To: muquit@gmail.com
X-Mailer: @(#) mailsend v1.17b15 (Unix)
X-Copyright: BSD. It is illegal to use this software for Spamming
Content-type: multipart/mixed; boundary=="aWGL4q7mlq0dFml7"
Mime-version: 1.0

--aWGL4q7mlq0dFml7
Content-Type: text/plain; charset==utf-8
Content-Disposition: inline

[C] running on linux, input from mac keyboard
[C] Nicht möglich!
[C] Das macht Spaß!
[C] 中文測試
[C] গগনে গরজে মেঘ, ঘন বরষা

--aWGL4q7mlq0dFml7--

[C] .
[S] 250 2.0.0 OK 1382316162 b10sm27076637qeg.7 - gsmtp
[C] QUIT
[S] 221 2.0.0 closing connection b10sm27076637qeg.7 - gsmtp
Mail sent successfully
```

The mail in gmail looks like:

Notice smtp.gmail.com accepts raw multibyte characters. However some SMTP servers only accepts US-ASCII as data. So it is a good idea to use the option -enc base64. The verbose output will look like:

```
Date: Sun, 20 Oct 2013 20:48:05 -0400
To: muquit@gmail.com
X-Mailer: @(#) mailsend v1.17b15 (Unix)
X-Copyright: BSD. It is illegal to use this software for Spamming
Content-type: multipart/mixed; boundary=="NflDZxwWowVAFTP3"
Mime-version: 1.0

--NflDZxwWowVAFTP3
Content-Type: text/plain; charset==utf-8
Content-Disposition: inline
Content-Transfer-Encoding: base64

Oneline temp file1: * /tmp/mailsend05qsry
Oneline temp file2: * /tmp/mailsendtGT9GB
[C] cnVubmluZyBvbiBsaW51eCwgaW5wdXQgZnJvbSBtYWMga2V5Ym9hcmQKTmljaHQgbcO2Z2xp
[C] Y2ghCkRhcyBtYWNodCBTcGHDnyEK5Lit5paH5ris6KmmCuCml+Cml+CmqOCnhyDgppfgprDg
[C] ppzgp4cg4Kau4KeH4KaYLCDgppjgpqgg4Kas4Kaw4Ka34Ka+Cg

--NflDZxwWowVAFTP3--

[C] .
[S] 250 2.0.0 OK 1382316483 u3sm27124567qej.8 - gsmtp
[C] QUIT
[S] 221 2.0.0 closing connection u3sm27124567qej.8 - gsmtp
Mail sent successfully
```

The mail will look the same in gmail.

## Can this program be used as a mail sender from web browsers?

I'll use the Firefox as an example in Windows. By default in MS Windows, Firefox will start outlook express (or nothing) to send mail when you click on a mailto: link. This behavior can be changed as follows:

**Warning:** the following instructions might be different for different version of Windows.

1. Go to Control Panel
2. Click on Folder Options
3. Click on File Types tab
4. Click on [NONE] URL:MailTo Protocol
5. Click on Advanced button
6. Click on open then Click on Edit... button
7. Uncheck Use DDE
8. In the Application used to perform action field, add the line (without line breaks):

```
"C:\path\of\mailsend.exe" -smtp IP_address_of_your_smtp_server
  -v -d your_domain.com
  -f you@your_domain.com +cc +bc -v -w -t "%1"
```

Note: there's no need to clean mailto: tag from another program before calling mailsend.

On Unix, search on the web on how to setup external mail sender for Firefox. Again there's no need to remove mailto: tag from another script.

## Does the program support ESMTP authentication?

From v1.15a+, STARTTLS, CRAM-MD5, LOGIN and PLAIN authentication is supported. SMTP over SSL is also supported in v 1.16+. Type mailsend -ex for examples on how to use authentication.

## What's the difference between -ssl and -starttls?

With the option -ssl, an encrypted connection is made first and then SMTP protocol continues over the encrypted connection. For example, smtp.gmail.com supports it at port 465. With -starttls, a regular unencrypted connection is made first, then if the server supports STRTTLS, the command is issued to make the connection encrypted. For example smtp. gmail.com supports STARTTLS at port 587.

## How to send mail to multiple people?

Create a text file containing the addresses and then specify the file with -list-address. The syntax of the file is as follows:

```
#####################################################
# File can contain addresses to send mail to.
# A line can start with To: email_address,
# Cc: email_address, BCc: email_address or
# just a valid email address.
# Any line that starts with a # or ; is considered a comment
# and is ignored.

#user@example.com
To: blah@example.com
Cc: foo@example.com
jdoe@example.com
mjane@example.com
bar@example.com
#####################################################
```

Make sure there is a new line at the end of the last line or the last address will be ignored. Run mailsend with -v to verify that all the addresses are used.

## Does mailsend verify certificates while making SSL connections?

Yes, since v1.20. The host name (or IP address) in the server certificate is checked, and SNI is sent. Verification is on by default for `-ssl` and `-starttls`. On Windows, the Windows certificate store is used, elsewhere the OpenSSL default CA paths. Use `-cafile file.pem` to specify your own CA certificates. `-no-verify` skips the check (insecure). Before v1.20, certificates were not verified.

## I send mail but the mail never reaches the destination. What's wrong?

* First of all make sure you can talk to the SMTP server ([see above](#how-to-find-out-the-capabilities-of-a-smtp-server))
* Make sure the mail is accepted by the server (run mailsend with -v).
* Make sure that the SMTP server relays message to outside domain or only accepts mail from certain IP addresses (Talk to the admin).
* It is also possible the server requires authentication. Type mailsend -ex for examples on how to use authentication. 

## What are the valid MIME types?

In mailsend v1.17b15+, type `mailsend -show-mime-types`. In older versions, look at the file [mime.types](mime.types)

## Windows says mailsend.exe was blocked by Device Guard policy

On Windows 11, the first run of a new, unsigned executable may fail with:

```
'...\mailsend.exe' was blocked by your organization's Device Guard policy.
```

This is Windows (Smart App Control, Defender cloud reputation or an App Control policy) checking a file it has not seen before. Wait for a while and run it again. It can take a few seconds or much longer. The file is allowed after the check. mailsend.exe is not code signed. On a locked down machine, ask your administrator to allow it.

# Examples

You can also type `mailsend -example`.

## Show server info

```
mailsend -v -info -port 587 -smtp smtp.gmail.com
mailsend -v -info -ssl -port 465 -smtp smtp.gmail.com
```

## STARTTLS + AUTHENTICATION

```
mailsend -to user@gmail.com -from user@gmail.com
-starttls -port 587 -auth
-smtp smtp.gmail.com
-sub test +cc +bc -v
-user you -pass "your_password"
Note: Password can be set by env var SMTP_USER_PASS instead of -pass
```

## SSL + AUTHENTICATION

```
mailsend -to user@gmail.com -from user@gmail.com
-ssl -port 465 -auth
-smtp smtp.gmail.com
-sub test +cc +bc -v
-user you -pass "your_password"
```

As -auth is specified, CRAM-MD5, LOGIN, PLAIN will be tried in that order.  Use -auth-cram-md5, -auth-plain, -auth-login for specific auth mechanism.

Note: Password can be set by env var SMTP_USER_PASS instead of -pass

## One line messages

One line messages are specified with -M. Each message can have its own MIME type, character set and encoding type (**requires mailsend v1.17b15+**):
```
mailsend -f user@example.com -smtp 10.100.30.1
-t user@example.com -sub "testing oneline messages"
-cs "us-ascii"
-enc-type "7bit"
-M "This is a test"

-cs "iso-8859-1"
-enc-type "8bit"
-M "Das Wetter ist schön!"

-cs "Big5"
-enc-type "base64"
-M "中文測試"
```

## Attachments

Only requirement of -attach is the path of the file. All other attributes can be specified before -attach with appropriate flags. Note: The flags must be specified correctly for each attachment, otherwise the one specified in previous attachment will be used.

By default, MIME type is guessed from filename extension, default encoding type base64 is used:

```
mailsend -f user@example.com -smtp 10.100.30.1
-t user@example.com -sub "this is a test"
-attach "file.pdf" -attach "file.jpg"
```

But all aspects of attachments can be controlled (**requires mailsend v1.17b15+**)

```
mailsend -f user@example.com -smtp 10.100.30.1
-t user@example.com -sub test
 -mime-type "text/plain"
 -enc-type "7bit"
 -cs "us-ascii"
 -attach "file.txt"

 -enc-type "8bit"
 -cs "iso-8859-1"
 -attach "deutsch.txt"

-mime-type "image/gif"
-enc-type "base64"
-aname "flower.gif"
-attach "/usr/file.gif"

-mime-type "image/jpeg"
-enc-type "base64"
-attach "file.jpeg"
```

By default, content disposition of all attachments are attachment, use -disposition "inline" to give hint to the mail reader to display it as mail body. Look at the [FAQ](#can-an-attachment-be-part-of-the-mail-body) for details.

## Including a body

Only one file can be included as a body of the mail. If the file is not us-ascii, the SMTP server has to support it. If you include a binary file, result is undefined. **Requires mailsend v1.17b15+**

```
mailsend -f user@gmail -t user@example.com -smtp smtp.gmail.com
 -port 587 -starttls -auth -user user@gmail.com -pass secret
 -cs "utf-8"
 -mime-type "text/plain"
 -msg-body "file.txt"
```

If you want to include attachments and a body, you must provide the body as inline attachment:

```
mailsend -f user@gmail -t user@example.com -smtp smtp.gmail.com
 -port 587 -starttls -auth -user user@gmail.com -pass secret
 -cs "utf-8"

 -mime-type "image/gif"
 -enc-type "base64"
 -aname "flower.gif"
 -attach "/usr/file.gif"

 -mime-type "text/plain"
 -disposition "inline"
 -attach "file.txt"
```

# License (is MIT)

MIT

To display license, please type: `mailsend -copyright`

```
Copyright (C) 2001-2026 Muhammad Muquit (http://www.muquit.com/)

Permission is hereby granted, free of charge, to any person obtaining
a copy of this software and associated documentation files (the "Software"),
to deal in the Software without restriction, including without limitation
the rights to use, copy, modify, merge, publish, distribute, sublicense,
and/or sell copies of the Software, and to permit persons to whom the
Software is furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included
in all copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND,
EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES
OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT.
IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY
CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT,
TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE
SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.
```


---
<sub>TOC/glossary expansion by https://github.com/muquit/markdown-toc-go v1.0.6 on Nov-29-2026</sub>
