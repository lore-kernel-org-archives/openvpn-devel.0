Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36CA5606A31A
	for <openvpn-devel@archiver.kernel.org>; Wed, 23 Dec 2026 12:29:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=W5K+nXeF;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=L/EA3JPU;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=XZhA+NLv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=BSX5JdwtxKN3e9rjepy49EFecuiC6F3j0RsWNzc9WxU=; b=W5K+nXeF1cT0IG
	D+COtn54RGS1O66IEeCeByw5x4z2OrGBEHioWbHVjlI0IkDnZkHaHRjkumjEYOWHaxsdkcInGj6OK
	T8DuGXCpWVdTHTwpthKvjnsvyQbVv9DQFAjZojos6Ijz6qVC8DVE6Ds7zejHnRwWV/oU4MWMbg85X
	nN0=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xgLTe-000000006PZ-2ysI;
	Wed, 23 Dec 2026 12:29:54 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@blue4.greenie.muc.de>)
 id 1xgLTd-000000006PL-1mCC for openvpn-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 12:29:53 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=6hJLD0jKCa5/SyXVhRTwFgXlmq8GgK2/mIXdAlYnMfY=; b=L/EA3JPUMxki98S9INEZgRgbwH
 B8zXl3owc8cMU4Fof2ceJDaVaT1RzC4SQJ5AIT4lhk3CpGSOk6t/GyA210zujGjy49Byj2VsLd/TR
 jxMOTxV1lsygGCU/ERl5k48AtC805hthuKtxCfIb3Zd5CXgrwZsSeYzsUYMySnQLxZjQ=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=6hJLD0jKCa5/SyXVhRTwFgXlmq8GgK2/mIXdAlYnMfY=; b=XZhA+NLvA1DnAQIR7IHt6EQgct
 WZeMVQG3BjbkJvm/R1UPgESMJSGJanmx6CS/PE0qq3pLZ+NwFVXpr7/eVG2u/ag87TZjFnLtff8IL
 OEYhbYkzGxwwyC2eUMgNU8tQGS35lbECji5xTcCirwd+IDGfbBjKMDEqT52pX1dkl/PQ=;
Received: from [193.149.48.129] (helo=blue.greenie.muc.de)
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xgLTa-000000003Lc-1cGI for openvpn-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 12:29:53 +0000
Received: from blue.greenie.muc.de (localhost [127.0.0.1])
 by blue.greenie.muc.de (8.18.1/8.18.1) with ESMTP id 6BNCThQ1006336
 for <openvpn-devel@lists.sourceforge.net>; Wed, 23 Dec 2026 13:29:43 +0100
Received: (from gert@localhost)
 by blue.greenie.muc.de (8.18.2/8.18.1/Submit) id 6BNCTh3U006335
 for openvpn-devel@lists.sourceforge.net; Wed, 23 Dec 2026 13:29:43 +0100
From: Gert Doering <gert@greenie.muc.de>
To: openvpn-devel@lists.sourceforge.net
Date: Wed, 23 Dec 2026 13:29:35 +0100
Message-ID: <20261223122941.6316-1-gert@greenie.muc.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <gerrit.1782719911000.I5a7e9e13b9f9548b7ff717daae2b4a9cde3c06f2@gerrit.openvpn.net>
References: <gerrit.1782719911000.I5a7e9e13b9f9548b7ff717daae2b4a9cde3c06f2@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 1.3 (+)
X-Headers-End: 1xgLTa-000000003Lc-1cGI
Subject: [Openvpn-devel] [PATCH v44] probe: Add --server-probe to order
 client remotes by probe
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-18.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Lev Stipakov <lev@openvpn.net>

With --server-probe, a client sends a probe request to its UDP remotes
before the first connection and reorders the connection list by the
replies, so the best server is tried first. Off by default.

The probe phase lives in probe_client.c behind one call from init.c.
Each remote is probed at its first resolved address, from one UDP socket
per address family with the connection socket's options (--bind-dev,
--mark, socket flags, buffer sizes). Entries that resolve to the same
address and port share one probe and its reply.

A reply is accepted only from the probed address and port, and only if
it echoes that probe's request_id, which is random per probe. The probes
set probe_only, as the client never continues a handshake from a reply.

probe_reply_from_packet() goes into ssl_pkt.c with the other packet
framing, and the reply checks into probe_reply_answers() in probe.c, so
both can be unit tested.

--server-probe is rejected with --tls-server. Probing is skipped while
any UDP remote uses --tls-auth, --tls-crypt or --tls-crypt-v2, until the
probes are wrapped, and with --ip-remote-hint or --remote-random-hostname.

One wave carries at most 32 probes, 5 ms apart. We wait for the first
reply, then listen until 50 ms after it, or after the last probe if that
was sent later. The whole run never takes more than half a second. On
Windows the run asks for a 1 ms timer resolution, as the default ~15.6 ms
tick is coarser than both intervals; CMake now links winmm for that, as
autotools already did.

A connection list is probed once, also when no server answered:
reconnects and SIGUSR1 keep the probed order, a SIGHUP probes the
reloaded list again.

Small helpers: openvpn_fd_isset() in fdmisc.h, the counterpart of
openvpn_fd_set() without a sign conversion, and protect_fd_nonlocal() is
exported so the probe sockets on Android stay out of the tunnel.

probe.c now sees the global now through socket_util.h, so the arguments
of that name become now_secs.

Left for follow-ups: binding the probe sockets like a locally bound
connection socket (until then probing is skipped if any remote binds),
round-trip time and the latency margin, control-channel wrapping, a
second wave for remotes beyond the first, and continuing the handshake
from the CONTROL_V2 replies without HARD_RESETs.

Change-Id: I5a7e9e13b9f9548b7ff717daae2b4a9cde3c06f2
Signed-off-by: Lev Stipakov <lev@openvpn.net>
Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/1747
---

This change was reviewed on Gerrit and approved by at least one
developer. I request to merge it to master.

Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/1747
This mail reflects revision 44 of this Change.

Acked-by according to Gerrit (reflected above):

        
diff --git a/CMakeLists.txt b/CMakeLists.txt
index 97aa81b..81d100c 100644
--- a/CMakeLists.txt
+++ b/CMakeLists.txt
@@ -358,7 +358,8 @@
         if (WIN32)
             target_link_libraries(${target} PUBLIC
                 ws2_32.lib crypt32.lib fwpuclnt.lib iphlpapi.lib
-                wininet.lib setupapi.lib rpcrt4.lib wtsapi32.lib ncrypt.lib bcrypt.lib)
+                wininet.lib setupapi.lib rpcrt4.lib wtsapi32.lib ncrypt.lib bcrypt.lib
+                winmm.lib)
         endif ()
 
     endif ()
@@ -581,6 +582,8 @@
     src/openvpn/pool.h
     src/openvpn/probe.c
     src/openvpn/probe.h
+    src/openvpn/probe_client.c
+    src/openvpn/probe_client.h
     src/openvpn/proto.c
     src/openvpn/proto.h
     src/openvpn/proxy.c
diff --git a/doc/man-sections/client-options.rst b/doc/man-sections/client-options.rst
index 16309f9..4960308 100644
--- a/doc/man-sections/client-options.rst
+++ b/doc/man-sections/client-options.rst
@@ -601,6 +601,37 @@
   seconds for a response before trying the next server. The default value
   is :code:`120`. This timeout includes proxy and TCP connect timeouts.
 
+--server-probe
+  Before the first connection attempt, probe the configured UDP remotes
+  out-of-band and reorder the connection list based on the replies.
+
+  A small probe message is sent to the first resolved address of each UDP
+  remote, and each answering server replies with its advertised priority
+  and weight. Servers that answered are tried before those that did not,
+  grouped by priority (lowest first); within a priority group, servers are
+  picked by weighted-random selection, as in DNS SRV records. All other
+  remotes, including TCP ones and those behind a SOCKS proxy, follow in
+  their configured order. A reply counts only if it comes from the address
+  and port the probe went to.
+
+  No remote is probed if any UDP remote uses control-channel wrapping
+  (``--tls-auth``, ``--tls-crypt`` or ``--tls-crypt-v2``), which the probe
+  does not support yet, or binds a local address (``--local``,
+  ``--lport``, ``--bind``, or by default without ``--client``, ``--pull``
+  or ``--nobind``), nor with ``--ip-remote-hint`` or
+  ``--remote-random-hostname``.
+
+  At most 32 addresses are probed; further remotes are not. The probes go
+  out 5 ms apart. Replies are collected until 50 ms after the first reply,
+  or after the final probe if that was sent later, so probing usually
+  delays the first connection attempt by the time needed to resolve each
+  remote plus a few tens of milliseconds. Without any reply, it waits half
+  a second; the probing itself never takes longer. Probing runs once per
+  configuration, before its first connection: reconnects and SIGUSR1
+  restarts keep the probed order, also when nothing could be probed or no
+  server answered, and a SIGHUP probes again. Ordering by probe replaces
+  any order that ``--remote-random`` produced.
+
 --static-challenge args
   Enable static challenge/response protocol
 
diff --git a/src/openvpn/Makefile.am b/src/openvpn/Makefile.am
index 4c8edea..1477e11 100644
--- a/src/openvpn/Makefile.am
+++ b/src/openvpn/Makefile.am
@@ -122,6 +122,7 @@
 	plugin.c plugin.h \
 	pool.c pool.h \
 	probe.c probe.h \
+	probe_client.c probe_client.h \
 	proto.c proto.h \
 	proxy.c proxy.h \
 	ps.c ps.h \
diff --git a/src/openvpn/fdmisc.h b/src/openvpn/fdmisc.h
index 732427b..b5079bc 100644
--- a/src/openvpn/fdmisc.h
+++ b/src/openvpn/fdmisc.h
@@ -48,6 +48,18 @@
     FD_SET(fd, setp);
 #endif
 }
+
+/* FD_ISSET() for an fd that was added with openvpn_fd_set() */
+static inline bool
+openvpn_fd_isset(socket_descriptor_t fd, const fd_set *setp)
+{
+#ifndef _WIN32
+    return FD_ISSET((unsigned int)fd, setp); /* see openvpn_fd_set() */
+#else
+    return FD_ISSET(fd, setp);
+#endif
+}
+
 #undef FD_SET /* prevent direct use of FD_SET() */
 
 #endif        /* FD_MISC_H */
diff --git a/src/openvpn/init.c b/src/openvpn/init.c
index fdb26ab..82bf105 100644
--- a/src/openvpn/init.c
+++ b/src/openvpn/init.c
@@ -47,6 +47,7 @@
 #include "ssl_ncp.h"
 #include "tls_crypt.h"
 #include "forward.h"
+#include "probe_client.h"
 #include "auth_token.h"
 #include "mss.h"
 #include "mudp.h"
@@ -4379,6 +4380,14 @@
         }
     }
 
+    /* Probe configured remotes and reorder them best-first (--server-probe);
+     * no-op otherwise. Must run before next_connection_entry() picks a remote. */
+    client_probe_and_order_remotes(c);
+    if (IS_SIG(c))
+    {
+        goto sig;
+    }
+
     /* Resets all values to the initial values from the config where needed */
     pre_connect_restore(&c->options, &c->c2.gc);
 
diff --git a/src/openvpn/options.c b/src/openvpn/options.c
index 68d8062..060288e 100644
--- a/src/openvpn/options.c
+++ b/src/openvpn/options.c
@@ -159,6 +159,8 @@
     "                      udp6, tcp6-server, tcp6-client\n"
     "--proto-force p : only consider protocol p in list of connection profiles.\n"
     "                  p = udp or tcp\n"
+    "--server-probe  : For client, probe the UDP remotes before connecting and\n"
+    "                  try them best-first.\n"
     "--connect-retry n [m] : For client, number of seconds to wait between\n"
     "                  connection retries (default=%d). On repeated retries\n"
     "                  the wait time is exponentially increased to a maximum of m\n"
@@ -1994,6 +1996,11 @@
         msg(M_USAGE, "OpenVPN configuration must use either --tls-server or --tls-client");
     }
 
+    if (options->tls_server && options->server_probe)
+    {
+        msg(M_USAGE, "--server-probe can only be used with --tls-client or --client");
+    }
+
     if (options->ssl_flags & (SSLF_CLIENT_CERT_NOT_REQUIRED | SSLF_CLIENT_CERT_OPTIONAL))
     {
         msg(M_WARN, "WARNING: POTENTIALLY DANGEROUS OPTION "
@@ -4944,6 +4951,11 @@
         VERIFY_PERMISSION(OPT_P_GENERAL);
         options->mtu_test = true;
     }
+    else if (streq(p[0], "server-probe") && !p[1])
+    {
+        VERIFY_PERMISSION(OPT_P_GENERAL);
+        options->server_probe = true;
+    }
     else if (streq(p[0], "nice") && p[1] && !p[2])
     {
         VERIFY_PERMISSION(OPT_P_NICE);
diff --git a/src/openvpn/options.h b/src/openvpn/options.h
index 0112c5f..466b79b 100644
--- a/src/openvpn/options.h
+++ b/src/openvpn/options.h
@@ -204,6 +204,7 @@
     int len;
     int current;
     struct connection_entry **array;
+    bool probed; /* --server-probe has seen this list */
 };
 
 struct remote_list
@@ -341,6 +342,8 @@
 
     bool mtu_test;
 
+    bool server_probe; /* client: probe remotes (--server-probe) and connect best-first */
+
     bool mlock;
 
     int keepalive_ping; /* a proxy for ping/ping-restart */
diff --git a/src/openvpn/probe.c b/src/openvpn/probe.c
index 138853d..d4b3002 100644
--- a/src/openvpn/probe.c
+++ b/src/openvpn/probe.c
@@ -29,6 +29,7 @@
 #include "probe.h"
 #include "control_msg.h"
 #include "integer.h"
+#include "socket_util.h"
 
 bool
 probe_request_write(struct buffer *buf, const struct probe_request *r)
@@ -155,23 +156,30 @@
 }
 
 bool
-probe_timestamp_in_window(uint64_t probe_ts, uint64_t now, uint64_t window_secs)
+probe_timestamp_in_window(uint64_t probe_ts, uint64_t now_secs, uint64_t window_secs)
 {
     /* both clocks are unsigned and either may be ahead, so subtract the
      * smaller from the larger rather than letting the difference wrap */
-    uint64_t diff = (now > probe_ts) ? (now - probe_ts) : (probe_ts - now);
+    uint64_t diff = (now_secs > probe_ts) ? (now_secs - probe_ts) : (probe_ts - now_secs);
     return diff <= window_secs;
 }
 
+bool
+probe_reply_answers(const struct probe_reply *reply, const struct openvpn_sockaddr *from,
+                    uint64_t request_id, const struct openvpn_sockaddr *dest)
+{
+    return reply->request_id == request_id && addr_port_match(from, dest);
+}
+
 enum probe_verdict
-probe_request_check(struct buffer *payload, uint64_t now, uint64_t window_secs,
+probe_request_check(struct buffer *payload, uint64_t now_secs, uint64_t window_secs,
                     struct probe_request *req)
 {
     if (!probe_request_find(payload, req))
     {
         return PROBE_INVALID;
     }
-    return probe_timestamp_in_window(req->timestamp, now, window_secs) ? PROBE_OK : PROBE_STALE;
+    return probe_timestamp_in_window(req->timestamp, now_secs, window_secs) ? PROBE_OK : PROBE_STALE;
 }
 
 /* Base ordering: responders before non-responders, then by priority (lower
diff --git a/src/openvpn/probe.h b/src/openvpn/probe.h
index aa3f434..8c065f19 100644
--- a/src/openvpn/probe.h
+++ b/src/openvpn/probe.h
@@ -175,11 +175,11 @@
  * proper clock synchronisation, so it cannot be tight.
  *
  * @param probe_ts     the timestamp from the probe request, UNIX seconds
- * @param now          the current time, UNIX seconds
+ * @param now_secs     the current time, UNIX seconds
  * @param window_secs  the largest difference allowed, in either direction
- * @return true if probe_ts and now are no more than window_secs apart
+ * @return true if probe_ts and now_secs are no more than window_secs apart
  */
-bool probe_timestamp_in_window(uint64_t probe_ts, uint64_t now, uint64_t window_secs);
+bool probe_timestamp_in_window(uint64_t probe_ts, uint64_t now_secs, uint64_t window_secs);
 
 /* How far a probe request's timestamp may be from ours for the request to
  * count as current. The protocol leaves this to the server and gives 10
@@ -188,6 +188,21 @@
  * budget the server keeps for stale requests. */
 #define PROBE_TIMESTAMP_WINDOW 60
 
+struct openvpn_sockaddr;
+
+/**
+ * Does a reply answer a probe? It must echo the probe's request_id and come
+ * from the address and port the probe went to.
+ *
+ * @param reply       the received probe reply
+ * @param from        where the reply came from
+ * @param request_id  the probe's request_id
+ * @param dest        where the probe went
+ * @return true if the reply answers that probe
+ */
+bool probe_reply_answers(const struct probe_reply *reply, const struct openvpn_sockaddr *from,
+                         uint64_t request_id, const struct openvpn_sockaddr *dest);
+
 /** what probe_request_check() made of a received message */
 enum probe_verdict
 {
@@ -207,13 +222,13 @@
  * do instead is left to the caller, which also builds the reply.
  *
  * @param payload      the message payload, consumed as it is read
- * @param now          the current time, UNIX seconds
+ * @param now_secs     the current time, UNIX seconds
  * @param window_secs  the largest difference allowed, in either direction
  * @param req          filled with the probe request unless the verdict is
  *                     PROBE_INVALID, so that a reply can echo its request_id
  * @return what the payload turned out to be
  */
-enum probe_verdict probe_request_check(struct buffer *payload, uint64_t now, uint64_t window_secs,
+enum probe_verdict probe_request_check(struct buffer *payload, uint64_t now_secs, uint64_t window_secs,
                                        struct probe_request *req);
 
 /**
diff --git a/src/openvpn/probe_client.c b/src/openvpn/probe_client.c
new file mode 100644
index 0000000..f65a9f7
--- /dev/null
+++ b/src/openvpn/probe_client.c
@@ -0,0 +1,625 @@
+/*
+ *  OpenVPN -- An application to securely tunnel IP networks
+ *             over a single TCP/UDP port, with support for SSL/TLS-based
+ *             session authentication and key exchange,
+ *             packet encryption, packet authentication, and
+ *             packet compression.
+ *
+ *  Copyright (C) 2002-2026 OpenVPN Inc <sales@openvpn.net>
+ *
+ *  This program is free software; you can redistribute it and/or modify
+ *  it under the terms of the GNU General Public License version 2
+ *  as published by the Free Software Foundation.
+ *
+ *  This program is distributed in the hope that it will be useful,
+ *  but WITHOUT ANY WARRANTY; without even the implied warranty of
+ *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
+ *  GNU General Public License for more details.
+ *
+ *  You should have received a copy of the GNU General Public License along
+ *  with this program; if not, see <https://www.gnu.org/licenses/>.
+ */
+
+#ifdef HAVE_CONFIG_H
+#include "config.h"
+#endif
+
+#include "syshead.h"
+
+#ifdef _WIN32
+#include <timeapi.h> /* timeBeginPeriod() */
+#endif
+
+#include "probe_client.h"
+#include "openvpn.h"
+#include "probe.h"
+#include "ssl_pkt.h"
+#include "session_id.h"
+#include "socket.h"
+#include "socket_util.h"
+#include "resolve.h"
+#include "otime.h"
+#include "fdmisc.h"
+#include "crypto.h"
+#include "error.h"
+
+#include "memdbg.h"
+
+/* Ceiling on the whole probe phase, however the cut-off below falls. It is
+ * also how long we wait when no remote answers. */
+#define PROBE_WINDOW_MS 500
+
+/* Gap between two consecutive probe transmissions. Probes go out spread rather
+ * than back to back, so a long remote list does not arrive at the first hop as
+ * one burst. The gap is not idle: replies are collected during it. */
+#define PROBE_SPACING_MS 5
+
+/* How long we keep listening after the first reply, or after the final probe
+ * sent if that came later. Until the first reply we wait for one, up to the
+ * window; after it the other remotes get this long to be comparable. */
+#define PROBE_CUTOFF_MS 50
+
+/* Most probes sent in one wave. Remotes beyond it are not probed and keep
+ * their configured order behind the ones that answered. */
+#define PROBE_WAVE_MAX 32
+
+/* One probe socket per address family in use. */
+#define PROBE_AF_V4    0
+#define PROBE_AF_V6    1
+#define PROBE_AF_COUNT 2
+
+/* [opcode | key_id] [client session id] [probe request TLV] */
+#define PROBE_PACKET_LEN (1 + SID_SIZE + CTRL_MSG_TLV_HEADER_LEN + PROBE_REQUEST_LEN)
+
+/* One probe, to an address and port. Connection entries that resolve to the
+ * same address and port share it. */
+struct probe
+{
+    struct openvpn_sockaddr dest;
+    socklen_t destlen;
+    bool sent;
+    bool answered;
+    uint64_t request_id; /* random, so a reply cannot be forged without having
+                          * seen the probe */
+    struct probe_reply reply;
+};
+
+struct probe_run
+{
+    socket_descriptor_t sd[PROBE_AF_COUNT]; /* SOCKET_UNDEFINED if that AF is unavailable */
+    struct probe *probes;
+    int n_probes;
+    int pending; /* probes sent and not answered yet */
+    struct session_id client_sid;
+    struct probe_request req;
+    uint8_t packet[PROBE_PACKET_LEN];
+    struct timeval last_send;   /* when the most recent probe went out */
+    struct timeval first_reply; /* arrival of the first reply */
+    bool got_reply;             /* first_reply is set */
+    struct timeval window_end;  /* ceiling for the whole run */
+};
+
+/* Windows waits in ~15.6 ms ticks by default, coarser than the 5 ms spacing
+ * and the 50 ms cut-off (32 gaps would take the whole window), so ask for 1 ms
+ * during the run. Returns whether it was raised, for
+ * probe_timer_resolution_end(). */
+static bool
+probe_timer_resolution_begin(void)
+{
+#ifdef _WIN32
+    return timeBeginPeriod(1) == TIMERR_NOERROR;
+#else
+    return false;
+#endif
+}
+
+static void
+probe_timer_resolution_end(bool raised)
+{
+#ifdef _WIN32
+    if (raised)
+    {
+        timeEndPeriod(1);
+    }
+#else
+    (void)raised;
+#endif
+}
+
+/* dest = base + ms */
+static void
+probe_tv_add_ms(struct timeval *dest, const struct timeval *base, long ms)
+{
+    dest->tv_sec = base->tv_sec + ms / 1000;
+    dest->tv_usec = base->tv_usec + (ms % 1000) * 1000;
+    if (dest->tv_usec >= 1000000)
+    {
+        dest->tv_sec += 1;
+        dest->tv_usec -= 1000000;
+    }
+}
+
+/* Is a strictly before b? */
+static bool
+probe_tv_before(const struct timeval *a, const struct timeval *b)
+{
+    return (a->tv_sec != b->tv_sec) ? (a->tv_sec < b->tv_sec) : (a->tv_usec < b->tv_usec);
+}
+
+/* af is an int so callers can pass addrinfo::ai_family without a narrowing
+ * conversion. */
+static int
+probe_af_index(int af)
+{
+    return (af == AF_INET6) ? PROBE_AF_V6 : PROBE_AF_V4;
+}
+
+/* Can this entry be probed? Only a direct UDP remote can answer. CE_DISABLED
+ * entries are skipped by next_connection_entry(), so probing them would rank a
+ * remote we are never going to use. */
+static bool
+probe_eligible(const struct connection_entry *ce)
+{
+    return ce->remote && proto_is_udp(ce->proto) && !ce->socks_proxy_server
+           && !(ce->flags & CE_DISABLED);
+}
+
+/* Send probe p, under a fresh random request_id. The packet is the
+ * plaintext
+ *   [opcode | key_id=0] [client session id] [probe request TLV]
+ * that tls_wrap_control_v2_standalone() builds on the server, minus the
+ * control-channel wrapping, which is a follow-up. */
+static bool
+probe_send(struct probe_run *run, struct probe *p)
+{
+    const socket_descriptor_t sd = run->sd[probe_af_index(p->dest.addr.sa.sa_family)];
+    if (sd == SOCKET_UNDEFINED)
+    {
+        return false; /* family not probed, see probe_sockets_open() */
+    }
+
+    struct buffer probe;
+    buf_set_write(&probe, run->packet, sizeof(run->packet));
+    if (!rand_bytes((uint8_t *)&p->request_id, sizeof(p->request_id)))
+    {
+        msg(D_LOW, "server-probe: no randomness available for a probe");
+        return false;
+    }
+    run->req.request_id = p->request_id;
+    if (!buf_write_u8(&probe, (uint8_t)(P_CONTROL_V2 << P_OPCODE_SHIFT))
+        || !session_id_write(&run->client_sid, &probe) || !probe_request_write(&probe, &run->req))
+    {
+        msg(D_LOW, "server-probe: could not build a probe");
+        return false;
+    }
+    ASSERT(BLEN(&probe) == (int)PROBE_PACKET_LEN);
+
+    if (sendto(sd, (const char *)BPTR(&probe), PROBE_PACKET_LEN, 0,
+               (const struct sockaddr *)&p->dest, p->destlen)
+        < 0)
+    {
+        msg(D_LOW | M_ERRNO, "server-probe: probe send failed");
+        return false;
+    }
+    openvpn_gettimeofday(&run->last_send, NULL);
+    p->sent = true;
+    run->pending++;
+    return true;
+}
+
+/* Return the probe to addr, adding one if there is none yet, or NULL if the
+ * wave is full. */
+static struct probe *
+probe_add(struct probe_run *run, const struct sockaddr *addr, socklen_t addrlen)
+{
+    struct openvpn_sockaddr dest;
+    CLEAR(dest);
+    memcpy(&dest, addr, (size_t)addrlen);
+    for (int k = 0; k < run->n_probes; k++)
+    {
+        if (addr_port_match(&run->probes[k].dest, &dest))
+        {
+            return &run->probes[k];
+        }
+    }
+    if (run->n_probes == PROBE_WAVE_MAX)
+    {
+        return NULL;
+    }
+    struct probe *p = &run->probes[run->n_probes++];
+    *p = (struct probe){ .dest = dest, .destlen = addrlen };
+    return p;
+}
+
+/* Open a probe socket for each address family in use, with the socket options
+ * of the connection socket. Returns the number of sockets opened. */
+static int
+probe_sockets_open(struct probe_run *run, const bool need[PROBE_AF_COUNT], const struct options *o)
+{
+    static const int families[PROBE_AF_COUNT] = { AF_INET, AF_INET6 };
+    const struct socket_buffer_size sbs = { .rcvbuf = o->rcvbuf, .sndbuf = o->sndbuf };
+    int opened = 0;
+
+    for (int i = 0; i < PROBE_AF_COUNT; i++)
+    {
+        if (!need[i])
+        {
+            continue;
+        }
+        run->sd[i] = create_socket_udp_configured((sa_family_t)families[i], o->sockflags, &sbs,
+                                                  o->mark, o->bind_dev, NULL, false, true);
+        if (run->sd[i] == SOCKET_UNDEFINED)
+        {
+            msg(D_LOW, "server-probe: no usable %s socket, not probing %s remotes",
+                addr_family_name(families[i]), addr_family_name(families[i]));
+            continue;
+        }
+        /* select() can report a datagram that is then dropped, e.g. for a bad
+         * checksum, so a blocking recvfrom() could wait past the deadline. */
+        set_nonblock(run->sd[i]);
+#ifdef TARGET_ANDROID
+        /* Keep the probes out of the tunnel. Done before the wave is timed,
+         * as the call waits for the GUI. A local peer is not protected, so
+         * pass a non-local one. */
+        for (int k = 0; k < run->n_probes; k++)
+        {
+            const struct sockaddr *sa = &run->probes[k].dest.addr.sa;
+            if (probe_af_index(sa->sa_family) == i && !addr_local(sa))
+            {
+                protect_fd_nonlocal(run->sd[i], sa);
+                break;
+            }
+        }
+#endif
+        opened++;
+    }
+    return opened;
+}
+
+static void
+probe_sockets_close(struct probe_run *run)
+{
+    for (int i = 0; i < PROBE_AF_COUNT; i++)
+    {
+        if (run->sd[i] != SOCKET_UNDEFINED)
+        {
+            openvpn_close_socket(run->sd[i]);
+            run->sd[i] = SOCKET_UNDEFINED;
+        }
+    }
+}
+
+/* Record a received datagram if it answers one of our probes, from the address
+ * and port that probe went to. */
+static void
+probe_handle_reply(struct probe_run *run, const uint8_t *data, int len,
+                   const struct openvpn_sockaddr *from)
+{
+    struct buffer buf;
+    buf_set_read(&buf, data, (size_t)len);
+    struct probe_reply reply;
+    if (!probe_reply_from_packet(&buf, &reply))
+    {
+        return;
+    }
+
+    for (int k = 0; k < run->n_probes; k++)
+    {
+        struct probe *p = &run->probes[k];
+        if (p->sent && !p->answered && probe_reply_answers(&reply, from, p->request_id, &p->dest))
+        {
+            p->answered = true;
+            p->reply = reply;
+            run->pending--;
+            if (!run->got_reply)
+            {
+                openvpn_gettimeofday(&run->first_reply, NULL);
+                run->got_reply = true;
+            }
+            return;
+        }
+    }
+}
+
+/* Receive replies until deadline. With final, also return once no probe is
+ * pending, or once the first reply arrives, as it moves the cut-off. */
+static void
+probe_receive_until(struct probe_run *run, const struct timeval *deadline, bool final)
+{
+    const bool had_reply = run->got_reply;
+    while (!final || (run->pending > 0 && run->got_reply == had_reply))
+    {
+        struct timeval tnow, timeout;
+        openvpn_gettimeofday(&tnow, NULL);
+        if (!probe_tv_before(&tnow, deadline))
+        {
+            return;
+        }
+        tv_delta(&timeout, &tnow, deadline);
+
+        fd_set readfds;
+        FD_ZERO(&readfds);
+        socket_descriptor_t maxsd = 0;
+        for (int i = 0; i < PROBE_AF_COUNT; i++)
+        {
+            if (run->sd[i] != SOCKET_UNDEFINED)
+            {
+                openvpn_fd_set(run->sd[i], &readfds);
+                if (run->sd[i] > maxsd)
+                {
+                    maxsd = run->sd[i];
+                }
+            }
+        }
+        const int ready = openvpn_select(maxsd + 1, &readfds, NULL, NULL, &timeout);
+        if (ready < 0 && openvpn_errno() == EINTR)
+        {
+            continue; /* a signal we do not act on, e.g. SIGUSR2 */
+        }
+        if (ready <= 0)
+        {
+            return; /* deadline reached, or error */
+        }
+
+        for (int i = 0; i < PROBE_AF_COUNT; i++)
+        {
+            if (run->sd[i] == SOCKET_UNDEFINED || !openvpn_fd_isset(run->sd[i], &readfds))
+            {
+                continue;
+            }
+            /* A reply may carry TLVs we do not know yet and must skip, so take
+             * up to a control channel packet. One byte more tells a longer,
+             * truncated datagram apart, which we cannot read and drop. */
+            uint8_t data[TLS_CHANNEL_BUF_SIZE + 1];
+            struct openvpn_sockaddr from;
+            CLEAR(from);
+            socklen_t fromlen = sizeof(from);
+            int len = (int)recvfrom(run->sd[i], (char *)data, (int)sizeof(data), 0,
+                                    (struct sockaddr *)&from, &fromlen);
+            if (len > 0 && len <= TLS_CHANNEL_BUF_SIZE)
+            {
+                probe_handle_reply(run, data, len, &from);
+            }
+        }
+    }
+}
+
+/* Send one wave of probes PROBE_SPACING_MS apart, collecting replies in the
+ * gaps. Then wait for the first reply, up to the window, and listen on until
+ * PROBE_CUTOFF_MS after it, or after the final probe if that came later. */
+static void
+probe_wave(struct probe_run *run, const struct signal_info *sig)
+{
+    for (int k = 0; k < run->n_probes && !sig->signal_received; k++)
+    {
+        if (!probe_send(run, &run->probes[k]))
+        {
+            continue;
+        }
+
+        struct timeval gap_end;
+        probe_tv_add_ms(&gap_end, &run->last_send, PROBE_SPACING_MS);
+        if (probe_tv_before(&run->window_end, &gap_end))
+        {
+            gap_end = run->window_end;
+        }
+        probe_receive_until(run, &gap_end, false);
+    }
+
+    /* Before a reply the deadline is the window's end; the first reply
+     * shortens it, so compute it again then. */
+    while (run->pending > 0 && !sig->signal_received)
+    {
+        struct timeval deadline = run->window_end;
+        if (run->got_reply)
+        {
+            const struct timeval *anchor = &run->last_send;
+            if (probe_tv_before(anchor, &run->first_reply))
+            {
+                anchor = &run->first_reply;
+            }
+            probe_tv_add_ms(&deadline, anchor, PROBE_CUTOFF_MS);
+            if (probe_tv_before(&run->window_end, &deadline))
+            {
+                deadline = run->window_end;
+            }
+        }
+        const bool had_reply = run->got_reply;
+        probe_receive_until(run, &deadline, true);
+        if (run->got_reply == had_reply)
+        {
+            break;
+        }
+    }
+}
+
+/* Permute the connection list so entries appear in ranked order. */
+static void
+probe_apply_order(struct connection_list *l, const struct probe_result *ranked,
+                  struct gc_arena *gc)
+{
+    struct connection_entry **reordered = gc_malloc(sizeof(*reordered) * (size_t)l->len, false, gc);
+    for (int i = 0; i < l->len; i++)
+    {
+        reordered[i] = l->array[ranked[i].index];
+    }
+    memcpy(l->array, reordered, sizeof(*l->array) * (size_t)l->len);
+}
+
+void
+client_probe_and_order_remotes(struct context *c)
+{
+    /* Probe once per connection list, before its first connection attempt:
+     * reconnects keep the probed order, a reloaded config is probed again.
+     * With --ip-remote-hint every entry connects to the same address, and with
+     * --remote-random-hostname not to the one we would resolve. */
+    struct connection_list *l = c->options.connection_list;
+    if (!c->options.server_probe || !l || l->probed || l->len <= 1 || c->options.ip_remote_hint
+        || (c->options.sockflags & SF_HOST_RANDOMIZE))
+    {
+        return;
+    }
+
+    /* The probe sockets are not bound to a local address yet, so a remote whose
+     * connection socket is would be probed from a different source. The probes
+     * are not wrapped yet either, and must not go out in plaintext where the
+     * connection is wrapped. */
+    for (int i = 0; i < l->len; i++)
+    {
+        const struct connection_entry *ce = l->array[i];
+        if (!probe_eligible(ce))
+        {
+            continue;
+        }
+        if (ce->bind_local)
+        {
+            l->probed = true;
+            msg(M_INFO, "server-probe: %s:%s binds a local address (--local, --lport, --bind,"
+                        " or no --client/--pull/--nobind); not probing, using configured order",
+                ce->remote, ce->remote_port);
+            return;
+        }
+        if (ce->tls_auth_file || ce->tls_crypt_file || ce->tls_crypt_v2_file)
+        {
+            l->probed = true;
+            msg(M_INFO, "server-probe: %s:%s uses --tls-auth, --tls-crypt or --tls-crypt-v2;"
+                        " not probing, using configured order",
+                ce->remote, ce->remote_port);
+            return;
+        }
+    }
+
+    struct gc_arena gc = gc_new();
+    struct probe_run run = { .sd = { SOCKET_UNDEFINED, SOCKET_UNDEFINED } };
+    run.probes = gc_malloc(sizeof(*run.probes) * (size_t)l->len, true, &gc);
+    struct probe **probe_of = gc_malloc(sizeof(*probe_of) * (size_t)l->len, true, &gc);
+    struct probe_result *results = gc_malloc(sizeof(*results) * (size_t)l->len, true, &gc);
+
+    /* Resolve every remote first, so only the address families in use get a
+     * probe socket. ce->af honours a udp4/udp6 remote, as the connection does. */
+    bool need_af[PROBE_AF_COUNT] = { false, false };
+    int beyond = 0; /* entries not probed, as the wave is full */
+    for (int i = 0; i < l->len; i++)
+    {
+        results[i].index = i;
+
+        const struct connection_entry *ce = l->array[i];
+        if (!probe_eligible(ce) || c->sig->signal_received)
+        {
+            continue;
+        }
+        /* with --preresolve the address is already in the cache */
+        const unsigned int flags = GETADDR_RESOLVE | GETADDR_TRY_ONCE | GETADDR_DATAGRAM;
+        struct addrinfo *ai = NULL;
+        const bool cached = get_cached_dns_entry(c->c1.dns_cache, ce->remote, ce->remote_port,
+                                                 ce->af, flags, &ai)
+                            == 0;
+        if (!cached
+            && (openvpn_getaddrinfo(flags, ce->remote, ce->remote_port, 0, c->sig, ce->af, &ai) != 0
+                || !ai))
+        {
+            msg(D_LOW, "server-probe: %s:%s: could not resolve", ce->remote, ce->remote_port);
+            continue;
+        }
+        /* the first address, as getaddrinfo() ordered them */
+        if (ai->ai_family == AF_INET || ai->ai_family == AF_INET6)
+        {
+            probe_of[i] = probe_add(&run, ai->ai_addr, (socklen_t)ai->ai_addrlen);
+            need_af[probe_af_index(ai->ai_family)] |= probe_of[i] != NULL;
+            beyond += probe_of[i] == NULL;
+        }
+        if (!cached)
+        {
+            freeaddrinfo(ai);
+        }
+    }
+
+    /* All probes carry the same session id and timestamp, taken after
+     * resolution so a slow resolver cannot make it stale; only the request_id
+     * differs. We never continue a handshake from a reply, so ask for a probe
+     * only: the server then answers connect_lifetime 0, and it does not mean
+     * the connection is refused. */
+    update_time();
+    session_id_random(&run.client_sid);
+    run.req = (struct probe_request){ .timestamp = (uint64_t)now,
+                                      .flags = PROBE_REQUEST_FLAG_PROBE_ONLY };
+
+    if (c->sig->signal_received)
+    {
+        gc_free(&gc);
+        return; /* probe again after the restart */
+    }
+    if (probe_sockets_open(&run, need_af, &c->options) == 0)
+    {
+        l->probed = true;
+        msg(M_INFO, "server-probe: nothing to probe; using configured order");
+        gc_free(&gc);
+        return;
+    }
+
+    struct timeval start;
+    openvpn_gettimeofday(&start, NULL);
+    probe_tv_add_ms(&run.window_end, &start, PROBE_WINDOW_MS);
+
+    const bool timer_raised = probe_timer_resolution_begin();
+    probe_wave(&run, c->sig);
+    probe_timer_resolution_end(timer_raised);
+    probe_sockets_close(&run);
+    if (c->sig->signal_received)
+    {
+        gc_free(&gc);
+        return; /* probe again after the restart */
+    }
+    l->probed = true;
+
+    /* Credit each entry with its probe's outcome and log it, while results[i]
+     * still maps to array[i]. */
+    int probed = 0, responded = 0, unprobed = 0;
+    for (int i = 0; i < l->len; i++)
+    {
+        const struct connection_entry *ce = l->array[i];
+        const struct probe *p = probe_of[i];
+        if (!p)
+        {
+            continue;
+        }
+        if (!p->sent)
+        {
+            unprobed++;
+            continue;
+        }
+        probed++;
+        if (p->answered)
+        {
+            results[i].responded = true;
+            results[i].reply = p->reply;
+            responded++;
+            msg(D_LOW, "server-probe: %s:%s answered (priority %d, weight %d)", ce->remote,
+                ce->remote_port, p->reply.priority, p->reply.weight);
+        }
+        else
+        {
+            msg(D_LOW, "server-probe: %s:%s did not answer", ce->remote, ce->remote_port);
+        }
+    }
+    if (unprobed || beyond)
+    {
+        msg(D_LOW, "server-probe: %d remote(s) not probed (no usable socket, or beyond %d probes)",
+            unprobed + beyond, PROBE_WAVE_MAX);
+    }
+
+    /* Rank best-first and reorder the connection list accordingly. Without a
+     * round-trip time every responder is a candidate, so the margin is moot. */
+    probe_rank_results(results, l->len, -1, get_random);
+    probe_apply_order(l, results, &gc);
+
+    msg(M_INFO, "server-probe: %d of %d probed remote(s) answered; %s", responded, probed,
+        responded ? "connecting best-first" : "keeping the configured order");
+    for (int i = 0; i < l->len; i++)
+    {
+        msg(D_LOW, "server-probe:   %d. %s:%s", i + 1, l->array[i]->remote,
+            l->array[i]->remote_port);
+    }
+
+    gc_free(&gc);
+}
diff --git a/src/openvpn/probe_client.h b/src/openvpn/probe_client.h
new file mode 100644
index 0000000..c2c40f6
--- /dev/null
+++ b/src/openvpn/probe_client.h
@@ -0,0 +1,44 @@
+/*
+ *  OpenVPN -- An application to securely tunnel IP networks
+ *             over a single TCP/UDP port, with support for SSL/TLS-based
+ *             session authentication and key exchange,
+ *             packet encryption, packet authentication, and
+ *             packet compression.
+ *
+ *  Copyright (C) 2002-2026 OpenVPN Inc <sales@openvpn.net>
+ *
+ *  This program is free software; you can redistribute it and/or modify
+ *  it under the terms of the GNU General Public License version 2
+ *  as published by the Free Software Foundation.
+ *
+ *  This program is distributed in the hope that it will be useful,
+ *  but WITHOUT ANY WARRANTY; without even the implied warranty of
+ *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
+ *  GNU General Public License for more details.
+ *
+ *  You should have received a copy of the GNU General Public License along
+ *  with this program; if not, see <https://www.gnu.org/licenses/>.
+ */
+
+/**
+ * @file
+ * Client-side server-probe phase: before connecting, optionally probe the
+ * configured UDP remotes with a P_CONTROL_V2 probe request and order them
+ * best-first, so the connection loop tries the most suitable server first.
+ */
+
+#ifndef PROBE_CLIENT_H
+#define PROBE_CLIENT_H
+
+struct context;
+
+/**
+ * Probe the configured UDP remotes and reorder the connection list best-first.
+ *
+ * Does nothing unless --server-probe is enabled. On any failure (or if no
+ * server answers), the configured remote order is left unchanged and the
+ * normal connection sequence proceeds.
+ */
+void client_probe_and_order_remotes(struct context *c);
+
+#endif /* PROBE_CLIENT_H */
diff --git a/src/openvpn/socket.c b/src/openvpn/socket.c
index 27b4236..e9f129f 100644
--- a/src/openvpn/socket.c
+++ b/src/openvpn/socket.c
@@ -374,7 +374,7 @@
 }
 
 #ifdef TARGET_ANDROID
-static void
+void
 protect_fd_nonlocal(int fd, const struct sockaddr *addr)
 {
     if (!management)
diff --git a/src/openvpn/socket.h b/src/openvpn/socket.h
index cc9519b..75f8191 100644
--- a/src/openvpn/socket.h
+++ b/src/openvpn/socket.h
@@ -373,6 +373,12 @@
 void sd_close(socket_descriptor_t *sd);
 #endif
 
+#ifdef TARGET_ANDROID
+/* Hand fd to the VPNService API to keep it out of the tunnel; a no-op for a
+ * local addr. */
+void protect_fd_nonlocal(int fd, const struct sockaddr *addr);
+#endif
+
 void bad_address_length(int actual, int expected);
 
 /* IPV4_INVALID_ADDR: returned by link_socket_current_remote()
diff --git a/src/openvpn/ssl_pkt.c b/src/openvpn/ssl_pkt.c
index 2949b2e..36f03f2 100644
--- a/src/openvpn/ssl_pkt.c
+++ b/src/openvpn/ssl_pkt.c
@@ -34,6 +34,7 @@
 #include "siphash.h"
 #include "tls_crypt.h"
 #include "control_msg.h"
+#include "probe.h"
 
 /*
  * Dependent on hmac size, opcode size, and session_id size.
@@ -488,6 +489,14 @@
     return buf;
 }
 
+bool
+probe_reply_from_packet(struct buffer *packet, struct probe_reply *reply)
+{
+    /* [opcode | key_id] [server session id] [TLVs] */
+    return BLEN(packet) >= 1 + (int)SID_SIZE && (*BPTR(packet) >> P_OPCODE_SHIFT) == P_CONTROL_V2
+           && buf_advance(packet, 1 + SID_SIZE) && probe_reply_find(packet, reply);
+}
+
 struct session_id
 calculate_session_id_hmac(struct session_id client_sid, const struct openvpn_sockaddr *from,
                           const uint8_t *key, int handwindow, int offset)
diff --git a/src/openvpn/ssl_pkt.h b/src/openvpn/ssl_pkt.h
index 4390b3f..fd99325 100644
--- a/src/openvpn/ssl_pkt.h
+++ b/src/openvpn/ssl_pkt.h
@@ -296,6 +296,19 @@
                                              const struct session_id *own_sid,
                                              const struct buffer *payload);
 
+struct probe_reply;
+
+/**
+ * Read the probe reply from a received datagram: a P_CONTROL_V2 packet holding
+ * one. Which probe it answers, by request_id and source address and port, is
+ * for the caller to check.
+ *
+ * @param packet   the datagram; consumed as it is read
+ * @param reply    filled with the probe reply on success
+ * @return true if the datagram is a well-formed probe reply
+ */
+bool probe_reply_from_packet(struct buffer *packet, struct probe_reply *reply);
+
 
 /**
  * Extracts a control channel message from buf and adjusts the size of
diff --git a/tests/unit_tests/openvpn/test_pkt.c b/tests/unit_tests/openvpn/test_pkt.c
index 9b12bdb..23f28b2 100644
--- a/tests/unit_tests/openvpn/test_pkt.c
+++ b/tests/unit_tests/openvpn/test_pkt.c
@@ -1000,6 +1000,51 @@
     free_tas(&tas_server);
 }
 
+/* A reply packet as a server sends it: [opcode | key_id] [session id] [reply TLV]. */
+static struct buffer
+reply_packet(uint8_t opcode, uint64_t request_id, struct gc_arena *gc)
+{
+    struct buffer buf = alloc_buf_gc(128, gc);
+    const struct session_id sid = { { 1, 2, 3, 4, 5, 6, 7, 8 } };
+    const struct probe_reply reply = { .request_id = request_id, .priority = 3 };
+    assert_true(buf_write_u8(&buf, (uint8_t)(opcode << P_OPCODE_SHIFT)));
+    assert_true(session_id_write(&sid, &buf));
+    assert_true(probe_reply_write(&buf, &reply));
+    return buf;
+}
+
+/* A reply packet is read with its request_id and values. */
+static void
+test_probe_reply_from_packet(void **ut_state)
+{
+    struct gc_arena gc = gc_new();
+    struct probe_reply out = { 0 };
+
+    struct buffer buf = reply_packet(P_CONTROL_V2, 1003, &gc);
+    assert_true(probe_reply_from_packet(&buf, &out));
+    assert_true(out.request_id == 1003);
+    assert_int_equal(out.priority, 3);
+
+    gc_free(&gc);
+}
+
+/* Another opcode, or a packet too short for a session id, is no probe reply. */
+static void
+test_probe_reply_from_packet_rejects(void **ut_state)
+{
+    struct gc_arena gc = gc_new();
+    struct probe_reply out = { 0 };
+
+    struct buffer buf = reply_packet(P_CONTROL_V1, 1000, &gc);
+    assert_false(probe_reply_from_packet(&buf, &out));
+
+    buf = reply_packet(P_CONTROL_V2, 1000, &gc);
+    buf.len = (int)SID_SIZE; /* opcode and all but one session id byte */
+    assert_false(probe_reply_from_packet(&buf, &out));
+
+    gc_free(&gc);
+}
+
 static void
 test_extract_control_message(void **ut_state)
 {
@@ -1056,6 +1101,8 @@
         cmocka_unit_test(test_control_v2_standalone_tls_auth),
         cmocka_unit_test(test_control_v2_standalone_tls_crypt),
         cmocka_unit_test(test_write_control_auth_out_buf),
+        cmocka_unit_test(test_probe_reply_from_packet),
+        cmocka_unit_test(test_probe_reply_from_packet_rejects),
         cmocka_unit_test(test_extract_control_message),
         cmocka_unit_test(test_tlv_write_u16_wire_format),
         cmocka_unit_test(test_tlv_header_roundtrip),
@@ -1090,6 +1137,8 @@
         cmocka_unit_test(test_probe_reply_find_rejects_unknown_mandatory),
         cmocka_unit_test(test_probe_reply_find_missing),
         cmocka_unit_test(test_probe_reply_find_request_tlv),
+        cmocka_unit_test(test_probe_reply_answers),
+        cmocka_unit_test(test_probe_reply_answers_v6),
         cmocka_unit_test(test_rank_responder_before_nonresponder),
         cmocka_unit_test(test_rank_by_priority),
         cmocka_unit_test(test_rank_candidate_band),
diff --git a/tests/unit_tests/openvpn/test_probe.c b/tests/unit_tests/openvpn/test_probe.c
index 594132a..adc4cb5 100644
--- a/tests/unit_tests/openvpn/test_probe.c
+++ b/tests/unit_tests/openvpn/test_probe.c
@@ -32,6 +32,7 @@
 #include <cmocka.h>
 
 #include "control_msg.h"
+#include "socket_util.h"
 #include "probe.h"
 #include "test_common.h"
 #include "test_probe.h"
@@ -505,19 +506,19 @@
 void
 test_probe_timestamp_in_window(void **state)
 {
-    const uint64_t now = 1000000;
+    const uint64_t now_secs = 1000000;
     const uint64_t window = 30;
 
-    assert_true(probe_timestamp_in_window(now, now, window));
-    assert_true(probe_timestamp_in_window(now - window, now, window));
-    assert_true(probe_timestamp_in_window(now + window, now, window));
-    assert_false(probe_timestamp_in_window(now - window - 1, now, window));
-    assert_false(probe_timestamp_in_window(now + window + 1, now, window));
+    assert_true(probe_timestamp_in_window(now_secs, now_secs, window));
+    assert_true(probe_timestamp_in_window(now_secs - window, now_secs, window));
+    assert_true(probe_timestamp_in_window(now_secs + window, now_secs, window));
+    assert_false(probe_timestamp_in_window(now_secs - window - 1, now_secs, window));
+    assert_false(probe_timestamp_in_window(now_secs + window + 1, now_secs, window));
 
     /* a timestamp of 0, and one near the end of the range, must not wrap into
      * the window */
-    assert_false(probe_timestamp_in_window(0, now, window));
-    assert_false(probe_timestamp_in_window(UINT64_MAX, now, window));
+    assert_false(probe_timestamp_in_window(0, now_secs, window));
+    assert_false(probe_timestamp_in_window(UINT64_MAX, now_secs, window));
 }
 
 /* A well-formed request with a timestamp inside the window. */
@@ -527,12 +528,12 @@
     struct gc_arena gc = gc_new();
     struct buffer buf = alloc_buf_gc(128, &gc);
 
-    const uint64_t now = 1000000;
-    const struct probe_request in = { .request_id = 1, .timestamp = now };
+    const uint64_t now_secs = 1000000;
+    const struct probe_request in = { .request_id = 1, .timestamp = now_secs };
     assert_true(probe_request_write(&buf, &in));
 
     struct probe_request req = { 0 };
-    assert_int_equal(probe_request_check(&buf, now, 30, &req), PROBE_OK);
+    assert_int_equal(probe_request_check(&buf, now_secs, 30, &req), PROBE_OK);
     assert_true(req.request_id == 1);
 
     gc_free(&gc);
@@ -546,12 +547,12 @@
     struct gc_arena gc = gc_new();
     struct buffer buf = alloc_buf_gc(128, &gc);
 
-    const uint64_t now = 1000000;
-    const struct probe_request in = { .request_id = 7, .timestamp = now - 1000 };
+    const uint64_t now_secs = 1000000;
+    const struct probe_request in = { .request_id = 7, .timestamp = now_secs - 1000 };
     assert_true(probe_request_write(&buf, &in));
 
     struct probe_request req = { 0 };
-    assert_int_equal(probe_request_check(&buf, now, 30, &req), PROBE_STALE);
+    assert_int_equal(probe_request_check(&buf, now_secs, 30, &req), PROBE_STALE);
     assert_true(req.request_id == 7);
 
     gc_free(&gc);
@@ -719,6 +720,66 @@
     assert_int_equal(r[2].index, 1);
 }
 
+static struct openvpn_sockaddr
+sockaddr_v4(const char *ip, uint16_t port)
+{
+    struct openvpn_sockaddr a;
+    CLEAR(a);
+    a.addr.in4.sin_family = AF_INET;
+    a.addr.in4.sin_port = htons(port);
+    assert_int_equal(inet_pton(AF_INET, ip, &a.addr.in4.sin_addr), 1);
+    return a;
+}
+
+static struct openvpn_sockaddr
+sockaddr_v6(const char *ip, uint16_t port)
+{
+    struct openvpn_sockaddr a;
+    CLEAR(a);
+    a.addr.in6.sin6_family = AF_INET6;
+    a.addr.in6.sin6_port = htons(port);
+    assert_int_equal(inet_pton(AF_INET6, ip, &a.addr.in6.sin6_addr), 1);
+    return a;
+}
+
+/* A reply counts only with the probe's request_id, from the address and port
+ * the probe went to. */
+void
+test_probe_reply_answers(void **state)
+{
+    const struct probe_reply reply = { .request_id = 0x1122334455667788 };
+    const struct openvpn_sockaddr dest = sockaddr_v4("192.0.2.1", 1194);
+
+    struct openvpn_sockaddr from = dest;
+    assert_true(probe_reply_answers(&reply, &from, 0x1122334455667788, &dest));
+    assert_false(probe_reply_answers(&reply, &from, 0x1122334455667789, &dest));
+
+    from = sockaddr_v4("192.0.2.1", 1195);
+    assert_false(probe_reply_answers(&reply, &from, 0x1122334455667788, &dest));
+
+    from = sockaddr_v4("192.0.2.2", 1194);
+    assert_false(probe_reply_answers(&reply, &from, 0x1122334455667788, &dest));
+
+    from = sockaddr_v6("::ffff:192.0.2.1", 1194);
+    assert_false(probe_reply_answers(&reply, &from, 0x1122334455667788, &dest));
+}
+
+void
+test_probe_reply_answers_v6(void **state)
+{
+    const struct probe_reply reply = { .request_id = 42 };
+    const struct openvpn_sockaddr dest = sockaddr_v6("2001:db8::1", 1194);
+
+    struct openvpn_sockaddr from = sockaddr_v6("2001:db8::1", 1194);
+    assert_true(probe_reply_answers(&reply, &from, 42, &dest));
+
+    from = sockaddr_v6("2001:db8::2", 1194);
+    assert_false(probe_reply_answers(&reply, &from, 42, &dest));
+
+    from = sockaddr_v6("2001:db8::1", 1195);
+    assert_false(probe_reply_answers(&reply, &from, 42, &dest));
+}
+
 /* Responders rank ahead of non-responders regardless of index order. */
 void
 test_rank_responder_before_nonresponder(void **state)
diff --git a/tests/unit_tests/openvpn/test_probe.h b/tests/unit_tests/openvpn/test_probe.h
index 8859ede..8558dc6 100644
--- a/tests/unit_tests/openvpn/test_probe.h
+++ b/tests/unit_tests/openvpn/test_probe.h
@@ -78,6 +78,10 @@
 
 void test_probe_reply_find_request_tlv(void **state);
 
+void test_probe_reply_answers(void **state);
+
+void test_probe_reply_answers_v6(void **state);
+
 void test_rank_responder_before_nonresponder(void **state);
 
 void test_rank_by_priority(void **state);


_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
