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
