#!/bin/bash
########################################################################
# Converted README.as to README.doc using downdoc
# Add TOC using https://github.com/muquit/markdown-toc-go
########################################################################
markdown-toc-go -i doc/main.md  \
    -pre-toc-file doc/badges.md \
    -o README.md -f

# ChangeLog.md is generated from doc/ChangeLog.md, same as mailsend-go
markdown-toc-go -i doc/ChangeLog.md \
    -o ChangeLog.md -f -no-credit
