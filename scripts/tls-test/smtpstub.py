#!/usr/bin/env python3
# usage: smtpstub.py PORT MODE CERT KEY OUT
# MODE: plain | implicit (TLS from first byte) | starttls | nostarttls
# Handles ONE connection and records every client line to OUT:
#   "C| ..." command, "D| ..." DATA line; prefix "T:" when the line came over TLS
import socket, ssl, sys

port, mode, cert, key, out = int(sys.argv[1]), sys.argv[2], sys.argv[3], sys.argv[4], sys.argv[5]
log = open(out, "w")

srv = socket.socket(socket.AF_INET6)
srv.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
srv.setsockopt(socket.IPPROTO_IPV6, socket.IPV6_V6ONLY, 0)   # accept IPv4 and IPv6
srv.bind(("::", port))
srv.listen(1)
srv.settimeout(6)

ctx = None
if mode in ("implicit", "starttls"):
    ctx = ssl.SSLContext(ssl.PROTOCOL_TLS_SERVER)
    ctx.load_cert_chain(cert, key)

try:
    conn, _ = srv.accept()
except Exception:
    log.write("NO_CONNECTION\n"); sys.exit(0)
conn.settimeout(10)

tls = False
try:
    if mode == "implicit":
        conn = ctx.wrap_socket(conn, server_side=True)
        tls = True
except Exception as e:
    log.write("TLS_HANDSHAKE_FAILED: %s\n" % e); log.flush(); sys.exit(0)

f = conn.makefile("rwb")
def w(x):
    f.write(x.encode() + b"\r\n"); f.flush()
def rec(kind, line):
    log.write(("T:" if tls else "") + kind + "| " + line + "\n"); log.flush()

w("220 stub ESMTP")
data = False
try:
    while True:
        raw = f.readline()
        if not raw:
            break
        l = raw.decode(errors="replace").rstrip("\r\n")
        if data:
            rec("D", l)
            if l == ".":
                data = False
                w("250 queued")
            continue
        rec("C", l)
        u = l.upper()
        if u.startswith("EHLO") or u.startswith("HELO"):
            caps = ["250-stub", "250-8BITMIME"]
            if mode == "starttls" and not tls:
                caps.append("250-STARTTLS")
            if mode == "plain" or tls:
                caps.append("250-AUTH PLAIN LOGIN")
            caps.append("250 SIZE 1000000")
            f.write(("\r\n".join(caps) + "\r\n").encode()); f.flush()
        elif u.startswith("STARTTLS") and mode == "starttls" and not tls:
            w("220 go ahead")
            f.flush()
            conn = ctx.wrap_socket(conn, server_side=True)
            tls = True
            f = conn.makefile("rwb")
        elif u.startswith("AUTH PLAIN"):
            w("235 ok")
        elif u.startswith("DATA"):
            data = True
            w("354 go")
        elif u.startswith("QUIT"):
            w("221 bye")
            break
        else:
            w("250 ok")
except Exception as e:
    log.write("ERROR: %s\n" % e)
log.write("END\n")
