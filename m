Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70171606A31A
	for <openvpn-devel@archiver.kernel.org>; Thu, 24 Dec 2026 11:05:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=blnl96lO;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=P/Ecla1A;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=mgwLABli
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=yAsiNttwK/qrBf51IR35UBfxz3Mm0qlWS0YZ3UTYaLo=; b=blnl96lO8H4Q9W
	5N0Yk3ahNPI9KKqLZxBzjEe4aujwckIoHa1sErMlU3VDVnJQnZU/kehotCQQd2NYQgZEyksSyGzZO
	UYsgWY7nWwU7Zvb1Inzdboz1U3g3MBGJdEheCmISEowF1dQD3Zs7I0Je1IiDIDOJOw0WV9IGFKgAL
	oXY=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xggdv-000000007ap-40QD;
	Thu, 24 Dec 2026 11:05:55 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@blue4.greenie.muc.de>)
 id 1xggdu-000000007aa-1lRc for openvpn-devel@lists.sourceforge.net;
 Thu, 24 Dec 2026 11:05:54 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=kjxE7YBx63ne3PqXgOA+jNqKP1YZreUbpRRccvdMp1k=; b=P/Ecla1AQs5OdUQZwZAeldWTXz
 rTTbB0Ow43Pj/lNTbnBy+KwqjR60xwAbzFI1FCE4xmG221RGrFa6zKdZRYu7oKByczfIhUAl6MAzS
 GHZUv1hX1yedltxHKfaqcdqlHgiYyvzZ1jIAt1R9iQVTAI7W3tYY1k28o306YbMLalf0=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=kjxE7YBx63ne3PqXgOA+jNqKP1YZreUbpRRccvdMp1k=; b=mgwLABliO5Rl2Op4hEy+fLj67r
 Ep3ODVxTUEcFHFJkI8UhNil18S7HTiEKU5KLS+gMeHZJZqbKOPXXmrqVFkKr6tNTlhLDXqBT1N6Wd
 eXjnUbmAoiL1C3xcyF1o50/FC/jYz8zMib9FTvYr0E2/bj3IKqdKYrjkbWizPaTc52LQ=;
Received: from [193.149.48.129] (helo=blue.greenie.muc.de)
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xggds-0000000070i-2awN for openvpn-devel@lists.sourceforge.net;
 Thu, 24 Dec 2026 11:05:54 +0000
Received: from blue.greenie.muc.de (localhost [127.0.0.1])
 by blue.greenie.muc.de (8.18.1/8.18.1) with ESMTP id 6BOB5j3a016427
 for <openvpn-devel@lists.sourceforge.net>; Thu, 24 Dec 2026 12:05:45 +0100
Received: (from gert@localhost)
 by blue.greenie.muc.de (8.18.2/8.18.1/Submit) id 6BOB5jea016426
 for openvpn-devel@lists.sourceforge.net; Thu, 24 Dec 2026 12:05:45 +0100
From: Gert Doering <gert@greenie.muc.de>
To: openvpn-devel@lists.sourceforge.net
Date: Thu, 24 Dec 2026 12:05:38 +0100
Message-ID: <20261224110545.16410-1-gert@greenie.muc.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <gerrit.1782719911000.I375a41749060b7d006647bc27002c55436c8a8bb@gerrit.openvpn.net>
References: <gerrit.1782719911000.I375a41749060b7d006647bc27002c55436c8a8bb@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 1.3 (+)
X-Headers-End: 1xggds-0000000070i-2awN
Subject: [Openvpn-devel] [PATCH v37] probe: Measure probe RTT and add
 max-latency-diff to --server-probe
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

Measure each reply's round-trip time from its probe's send and pass it
to the ranking: within a priority group, servers within the latency
margin of the fastest compete on weight, slower ones follow by RTT.

The margin is the new optional --server-probe argument (0 to 65535 ms),
else the one advertised by the fastest server of the group. RTT and the
advertised margin are logged at verb 4.

All probe timing uses a monotonic clock now: the wall clock may jump, and
gettimeofday() in MSVC builds advances in steps of 10 to 16 ms.

Change-Id: I375a41749060b7d006647bc27002c55436c8a8bb
Signed-off-by: Lev Stipakov <lev@openvpn.net>
Acked-by: Steffan Karger <steffan@karger.me>
Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/1748
---

This change was reviewed on Gerrit and approved by at least one
developer. I request to merge it to master.

Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/1748
This mail reflects revision 37 of this Change.

Acked-by according to Gerrit (reflected above):
Steffan Karger <steffan@karger.me>

        
diff --git a/doc/man-sections/client-options.rst b/doc/man-sections/client-options.rst
index dd4b283..44fbb07 100644
--- a/doc/man-sections/client-options.rst
+++ b/doc/man-sections/client-options.rst
@@ -601,15 +601,19 @@
   seconds for a response before trying the next server. The default value
   is :code:`120`. This timeout includes proxy and TCP connect timeouts.
 
---server-probe
+--server-probe [max-latency-diff]
   Before the first connection attempt, probe the configured UDP remotes
   out-of-band and reorder the connection list based on the replies.
 
   A small probe message is sent to the first resolved address of each UDP
-  remote, and each answering server replies with its advertised priority
-  and weight. Servers that answered are tried before those that did not,
-  grouped by priority (lowest first); within a priority group, servers are
-  picked by weighted-random selection, as in DNS SRV records. All other
+  remote, and each answering server replies with its advertised priority,
+  weight and latency margin. Servers that answered are tried before those
+  that did not, grouped by priority (lowest first). Within a priority
+  group, the servers whose round-trip time is within ``max-latency-diff``
+  milliseconds (0 to 65535) of the fastest one are picked by weighted-random
+  selection, as in DNS SRV records, and the slower ones follow in
+  round-trip-time order. Without the argument, the value advertised by the
+  fastest server of a group applies to that group. All other
   remotes, including TCP ones and those behind a SOCKS proxy, follow in
   their configured order. A reply counts only if it comes from the address
   and port the probe went to.
diff --git a/src/openvpn/options.c b/src/openvpn/options.c
index 060288e..1615595 100644
--- a/src/openvpn/options.c
+++ b/src/openvpn/options.c
@@ -159,8 +159,9 @@
     "                      udp6, tcp6-server, tcp6-client\n"
     "--proto-force p : only consider protocol p in list of connection profiles.\n"
     "                  p = udp or tcp\n"
-    "--server-probe  : For client, probe the UDP remotes before connecting and\n"
-    "                  try them best-first.\n"
+    "--server-probe [n] : For client, probe the UDP remotes before connecting and\n"
+    "                  try them best-first. Servers at most n ms slower than the\n"
+    "                  fastest one count as equally good.\n"
     "--connect-retry n [m] : For client, number of seconds to wait between\n"
     "                  connection retries (default=%d). On repeated retries\n"
     "                  the wait time is exponentially increased to a maximum of m\n"
@@ -836,6 +837,7 @@
     o->route_default_table_id = NET_ROUTE_TABLE_DEFAULT;
     o->route_delay_window = 30;
     o->resolve_retry_seconds = RESOLV_RETRY_INFINITE;
+    o->server_probe_max_latency_diff = -1;
     o->resolve_in_advance = false;
     o->proto_force = -1;
     o->occ = true;
@@ -4951,9 +4953,19 @@
         VERIFY_PERMISSION(OPT_P_GENERAL);
         options->mtu_test = true;
     }
-    else if (streq(p[0], "server-probe") && !p[1])
+    else if (streq(p[0], "server-probe") && !p[2])
     {
         VERIFY_PERMISSION(OPT_P_GENERAL);
+        if (p[1])
+        {
+            int diff;
+            if (!atoi_constrained(p[1], &diff, "server-probe max-latency-diff", 0, UINT16_MAX,
+                                  msglevel))
+            {
+                goto err;
+            }
+            options->server_probe_max_latency_diff = diff;
+        }
         options->server_probe = true;
     }
     else if (streq(p[0], "nice") && p[1] && !p[2])
diff --git a/src/openvpn/options.h b/src/openvpn/options.h
index 466b79b..65a02ff 100644
--- a/src/openvpn/options.h
+++ b/src/openvpn/options.h
@@ -342,7 +342,8 @@
 
     bool mtu_test;
 
-    bool server_probe; /* client: probe remotes (--server-probe) and connect best-first */
+    bool server_probe;                 /* client: probe remotes (--server-probe) and connect best-first */
+    int server_probe_max_latency_diff; /* --server-probe max-latency-diff in ms, or -1 */
 
     bool mlock;
 
diff --git a/src/openvpn/probe_client.c b/src/openvpn/probe_client.c
index c5c9ce7..aee2eab 100644
--- a/src/openvpn/probe_client.c
+++ b/src/openvpn/probe_client.c
@@ -87,8 +87,10 @@
     struct openvpn_sockaddr dest;
     socklen_t destlen;
     struct probe_socket *sock; /* the socket it leaves from */
+    int64_t sent_at;           /* when it went out, see probe_now_us() */
     bool sent;
     bool answered;
+    unsigned int rtt_ms; /* once answered */
     uint64_t request_id; /* random, so a reply cannot be forged without having
                           * seen the probe */
     struct probe_reply reply;
@@ -105,10 +107,10 @@
     struct session_id client_sid;
     struct probe_request req;
     uint8_t packet[PROBE_PACKET_LEN];
-    struct timeval last_send;   /* when the most recent probe went out */
-    struct timeval first_reply; /* arrival of the first reply */
-    bool got_reply;             /* first_reply is set */
-    struct timeval window_end;  /* ceiling for the whole run */
+    int64_t last_send;   /* when the most recent probe went out */
+    int64_t first_reply; /* arrival of the first reply */
+    bool got_reply;      /* first_reply is set */
+    int64_t window_end;  /* ceiling for the whole run */
 };
 
 /* Windows waits in ~15.6 ms ticks by default, coarser than the 5 ms spacing
@@ -138,24 +140,22 @@
 #endif
 }
 
-/* dest = base + ms */
-static void
-probe_tv_add_ms(struct timeval *dest, const struct timeval *base, long ms)
+/* Monotonic time in microseconds. The wall clock may jump, and gettimeofday()
+ * in MSVC builds advances in steps of 10 to 16 ms. */
+static int64_t
+probe_now_us(void)
 {
-    dest->tv_sec = base->tv_sec + ms / 1000;
-    dest->tv_usec = base->tv_usec + (ms % 1000) * 1000;
-    if (dest->tv_usec >= 1000000)
-    {
-        dest->tv_sec += 1;
-        dest->tv_usec -= 1000000;
-    }
-}
-
-/* Is a strictly before b? */
-static bool
-probe_tv_before(const struct timeval *a, const struct timeval *b)
-{
-    return (a->tv_sec != b->tv_sec) ? (a->tv_sec < b->tv_sec) : (a->tv_usec < b->tv_usec);
+#ifdef _WIN32
+    LARGE_INTEGER freq, count;
+    QueryPerformanceFrequency(&freq);
+    QueryPerformanceCounter(&count);
+    return count.QuadPart / freq.QuadPart * 1000000
+           + count.QuadPart % freq.QuadPart * 1000000 / freq.QuadPart;
+#else
+    struct timespec ts;
+    clock_gettime(CLOCK_MONOTONIC, &ts);
+    return (int64_t)ts.tv_sec * 1000000 + ts.tv_nsec / 1000;
+#endif
 }
 
 /* Can this entry be probed? Only a direct UDP remote can answer. CE_DISABLED
@@ -205,7 +205,8 @@
         msg(D_LOW | M_ERRNO, "server-probe: probe send failed");
         return false;
     }
-    openvpn_gettimeofday(&run->last_send, NULL);
+    run->last_send = probe_now_us();
+    p->sent_at = run->last_send;
     p->sent = true;
     run->pending++;
     return true;
@@ -362,12 +363,14 @@
         if (p->sent && !p->answered && p->sock == ps
             && probe_reply_answers(&reply, from, p->request_id, &p->dest))
         {
+            const int64_t arrival = probe_now_us();
             p->answered = true;
+            p->rtt_ms = (unsigned int)((arrival - p->sent_at) / 1000);
             p->reply = reply;
             run->pending--;
             if (!run->got_reply)
             {
-                openvpn_gettimeofday(&run->first_reply, NULL);
+                run->first_reply = arrival;
                 run->got_reply = true;
             }
             return;
@@ -375,21 +378,26 @@
     }
 }
 
-/* Receive replies until deadline. With final, also return once no probe is
- * pending, or once the first reply arrives, as it moves the cut-off. */
+/* Receive replies until deadline, or the window's end if that is earlier. With
+ * final, also return once no probe is pending, or once the first reply arrives,
+ * as it moves the cut-off. */
 static void
-probe_receive_until(struct probe_run *run, const struct timeval *deadline, bool final)
+probe_receive_until(struct probe_run *run, int64_t deadline, bool final)
 {
+    if (deadline > run->window_end)
+    {
+        deadline = run->window_end;
+    }
     const bool had_reply = run->got_reply;
     while (!final || (run->pending > 0 && run->got_reply == had_reply))
     {
-        struct timeval tnow, timeout;
-        openvpn_gettimeofday(&tnow, NULL);
-        if (!probe_tv_before(&tnow, deadline))
+        const int64_t left = deadline - probe_now_us();
+        if (left <= 0)
         {
             return;
         }
-        tv_delta(&timeout, &tnow, deadline);
+        struct timeval timeout = { .tv_sec = (tv_sec_t)(left / 1000000),
+                                   .tv_usec = (tv_usec_t)(left % 1000000) };
 
         fd_set readfds;
         FD_ZERO(&readfds);
@@ -453,35 +461,21 @@
             continue;
         }
 
-        struct timeval gap_end;
-        probe_tv_add_ms(&gap_end, &run->last_send, PROBE_SPACING_MS);
-        if (probe_tv_before(&run->window_end, &gap_end))
-        {
-            gap_end = run->window_end;
-        }
-        probe_receive_until(run, &gap_end, false);
+        probe_receive_until(run, run->last_send + PROBE_SPACING_MS * 1000, false);
     }
 
     /* Before a reply the deadline is the window's end; the first reply
      * shortens it, so compute it again then. */
     while (run->pending > 0 && !sig->signal_received)
     {
-        struct timeval deadline = run->window_end;
+        int64_t deadline = run->window_end;
         if (run->got_reply)
         {
-            const struct timeval *anchor = &run->last_send;
-            if (probe_tv_before(anchor, &run->first_reply))
-            {
-                anchor = &run->first_reply;
-            }
-            probe_tv_add_ms(&deadline, anchor, PROBE_CUTOFF_MS);
-            if (probe_tv_before(&run->window_end, &deadline))
-            {
-                deadline = run->window_end;
-            }
+            deadline = (run->first_reply > run->last_send ? run->first_reply : run->last_send)
+                       + PROBE_CUTOFF_MS * 1000;
         }
         const bool had_reply = run->got_reply;
-        probe_receive_until(run, &deadline, true);
+        probe_receive_until(run, deadline, true);
         if (run->got_reply == had_reply)
         {
             break;
@@ -614,10 +608,14 @@
         if (p->answered)
         {
             results[i].responded = true;
+            results[i].rtt_ms = p->rtt_ms;
             results[i].reply = p->reply;
             responded++;
-            msg(D_LOW, "server-probe: %s:%s answered (priority %d, weight %d)", ce->remote,
-                ce->remote_port, p->reply.priority, p->reply.weight);
+            msg(D_LOW,
+                "server-probe: %s:%s answered (priority %d, weight %d, max-latency-diff %d ms,"
+                " rtt %u ms)",
+                ce->remote, ce->remote_port, p->reply.priority, p->reply.weight,
+                p->reply.max_latency_diff, p->rtt_ms);
         }
         else
         {
@@ -692,9 +690,7 @@
         return;
     }
 
-    struct timeval start;
-    openvpn_gettimeofday(&start, NULL);
-    probe_tv_add_ms(&run.window_end, &start, PROBE_WINDOW_MS);
+    run.window_end = probe_now_us() + PROBE_WINDOW_MS * 1000;
 
     const bool timer_raised = probe_timer_resolution_begin();
     probe_wave(&run, c->sig);
@@ -707,11 +703,10 @@
     }
     l->probed = true;
 
-    /* Rank best-first and reorder the connection list accordingly. Without a
-     * round-trip time every responder is a candidate, so the margin is moot. */
+    /* Rank best-first and reorder the connection list accordingly. */
     int probed;
     const int responded = probe_collect_results(l, &run, probe_of, results, &probed);
-    probe_rank_results(results, l->len, -1, get_random);
+    probe_rank_results(results, l->len, c->options.server_probe_max_latency_diff, get_random);
     probe_apply_order(l, results, &gc);
 
     msg(M_INFO, "server-probe: %d of %d probed remote(s) answered; %s", responded, probed,


_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
