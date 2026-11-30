# Known Issues

* For non ascii characters, MIME headers are not converted as per RFC2047
* In Windows, non ascii characters can not be entered in subject or with +-M+ from
command line (Works fine in Linux and Mac). **mailsend** uses standard C
string functions and Windows versions do not know about multibyte input
from command line ([Issue# 14](https://github.com/muquit/mailsend/issues/14)). If anyone is familiar with it, you are welcome to implement the support, unfortunately I do not have time at this time.
