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
