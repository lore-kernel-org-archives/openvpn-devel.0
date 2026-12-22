Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 102E6606A31A
	for <openvpn-devel@archiver.kernel.org>; Tue, 22 Dec 2026 12:23:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Nf7Dx5vI;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=lIEbuGi0;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=YRSWiEGe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=h9Sz2iLGYbKL5q0qf0/O5mZzwHQ4JQft05MtKRTRJbo=; b=Nf7Dx5vIe6PjXH
	10BTyjILGD5jun4v15ChKXHpKOpRRIEGtYKbhUvfkddjzk0JW0mlFiGaS83g4lYFJgG4cl1Gk6kPK
	CgYvOl/4XLbP8Dglp50FQTm9emY+3sVQLy6zpio+I28P5GPTZMsUYt2zybZpEHr97u+QDoMEeDVwk
	MJE=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xfyuF-000000001kn-4Bx0;
	Tue, 22 Dec 2026 12:23:52 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@blue4.greenie.muc.de>)
 id 1xfyuE-000000001kg-0k48 for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 12:23:50 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=s984okXKCzfYQbHUEb+dzvgIKTMV7zMc16oEDodJ+vc=; b=lIEbuGi0vJaLeMTpeqa7gWObnf
 iQLA78sAeYnZbPYZb7ljNYAD5HNouB7fVEG2c1WNr38NcCnUaJ5DISRl3NOssLEONzUXFb1sk9cBQ
 kUX4ybKCQ4nx8b0IiIeHaVMzj9U2I110FGEftNSKT1/7g3fDHadXnD5M9DMMVti5S79A=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=s984okXKCzfYQbHUEb+dzvgIKTMV7zMc16oEDodJ+vc=; b=YRSWiEGemiwBmiW+flvTTX/6KE
 lgjJdFihYrfIsUB/j/0Ea8Lz/WO9oTDujoP0cmHdWm1gA2LCHpqjA8LOLKcL0BIe4fgKtJrG04V32
 3QclorZGHQ8NUqxQGRaIBPvo7Er9iy8HXlAgMNPXE1A4WP7hbPmO3+xBxiYqToU3ACPA=;
Received: from [193.149.48.129] (helo=blue.greenie.muc.de)
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xfyuB-000000000KS-3SCR for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 12:23:50 +0000
Received: from blue.greenie.muc.de (localhost [127.0.0.1])
 by blue.greenie.muc.de (8.18.1/8.18.1) with ESMTP id 6BMCNb0Z029287
 for <openvpn-devel@lists.sourceforge.net>; Tue, 22 Dec 2026 13:23:37 +0100
Received: (from gert@localhost)
 by blue.greenie.muc.de (8.18.2/8.18.1/Submit) id 6BMCNbxa029286
 for openvpn-devel@lists.sourceforge.net; Tue, 22 Dec 2026 13:23:37 +0100
From: Gert Doering <gert@greenie.muc.de>
To: openvpn-devel@lists.sourceforge.net
Date: Tue, 22 Dec 2026 13:23:32 +0100
Message-ID: <20261222122337.29263-1-gert@greenie.muc.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <gerrit.1796998439000.I4dded6a840882d7753d71abb399e7ee4b69a959c@gerrit.openvpn.net>
References: <gerrit.1796998439000.I4dded6a840882d7753d71abb399e7ee4b69a959c@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 1.3 (+)
X-Headers-End: 1xfyuB-000000000KS-3SCR
Subject: [Openvpn-devel] [PATCH v6] probe: Bind probe sockets like the
 connection socket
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
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Lev Stipakov <lev@openvpn.net>

A remote whose connection binds locally (--local, --lport, --bind, or
the default without --client/--pull/--nobind) disabled probing for the
whole list, since the probe would leave from a different source.

Bind each probe socket to the address and port the connection socket
will use, so the probe passes the same firewall and NAT. There is one
probe socket per address family and local binding, and a reply only
counts on the socket its probe left from. IPv6 ones are IPv6-only, so
they can share a port with an IPv4 one. If a bind fails, those remotes
are not probed; the rest are. All are closed before the connection
socket binds.

link_socket_local_endpoint() takes the local address and port, with
--lport in a connection block taking precedence over the global one,
out of link_socket_init_phase1(), so the probes use the same rule.

A reply that arrives after the probe socket closed reaches the
connection socket bound to the same port, usually from another server
than the one being connected to. With --server-probe it is dropped
quietly before the source address check, until replies are used to
continue the handshake.

Change-Id: I4dded6a840882d7753d71abb399e7ee4b69a959c
Signed-off-by: Lev Stipakov <lev@openvpn.net>
Acked-by: Steffan Karger <steffan@karger.me>
Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2420
---

This change was reviewed on Gerrit and approved by at least one
developer. I request to merge it to master.

Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2420
This mail reflects revision 6 of this Change.

Acked-by according to Gerrit (reflected above):
Steffan Karger <steffan@karger.me>

        
diff --git a/doc/man-sections/client-options.rst b/doc/man-sections/client-options.rst
index 4960308..dd4b283 100644
--- a/doc/man-sections/client-options.rst
+++ b/doc/man-sections/client-options.rst
@@ -614,14 +614,16 @@
   their configured order. A reply counts only if it comes from the address
   and port the probe went to.
 
+  If the connection to a remote binds locally (``--local``, ``--lport``,
+  ``--bind``, or the default without ``--client``, ``--pull`` or
+  ``--nobind``), its probe is sent from the same address and port.
+
   No remote is probed if any UDP remote uses control-channel wrapping
   (``--tls-auth``, ``--tls-crypt`` or ``--tls-crypt-v2``), which the probe
-  does not support yet, or binds a local address (``--local``,
-  ``--lport``, ``--bind``, or by default without ``--client``, ``--pull``
-  or ``--nobind``), nor with ``--ip-remote-hint`` or
+  does not support yet, nor with ``--ip-remote-hint`` or
   ``--remote-random-hostname``.
 
-  At most 32 addresses are probed; further remotes are not. The probes go
+  At most 32 probes are sent; further remotes are not probed. The probes go
   out 5 ms apart. Replies are collected until 50 ms after the first reply,
   or after the final probe if that was sent later, so probing usually
   delays the first connection attempt by the time needed to resolve each
diff --git a/src/openvpn/forward.c b/src/openvpn/forward.c
index fb2402b..4b8f2c9 100644
--- a/src/openvpn/forward.c
+++ b/src/openvpn/forward.c
@@ -1054,6 +1054,18 @@
     msg(D_LINK_RW, "%s READ [%d] from %s: %s", proto2ascii(lsi->proto, lsi->af, true),
         BLEN(&c->c2.buf), print_link_socket_actual(&c->c2.from, &gc), PROTO_DUMP(&c->c2.buf, &gc));
 
+    /* With --server-probe, a probe reply can come in after the probe socket
+     * closed, on a connection socket bound to the same port. Drop it before
+     * the source address check, as it usually comes from another server than
+     * the one we connect to. */
+    if (c->c2.buf.len > 0 && c->options.server_probe && proto_is_udp(lsi->proto)
+        && (*BPTR(&c->c2.buf) >> P_OPCODE_SHIFT) == P_CONTROL_V2)
+    {
+        msg(D_LOW, "server-probe: dropping a late probe reply from %s",
+            print_link_socket_actual(&c->c2.from, &gc));
+        c->c2.buf.len = 0;
+    }
+
     /*
      * Good, non-zero length packet received.
      * Commence multi-stage processing of packet,
diff --git a/src/openvpn/probe_client.c b/src/openvpn/probe_client.c
index f65a9f7..c5c9ce7 100644
--- a/src/openvpn/probe_client.c
+++ b/src/openvpn/probe_client.c
@@ -63,20 +63,30 @@
  * their configured order behind the ones that answered. */
 #define PROBE_WAVE_MAX 32
 
-/* One probe socket per address family in use. */
-#define PROBE_AF_V4    0
-#define PROBE_AF_V6    1
-#define PROBE_AF_COUNT 2
-
 /* [opcode | key_id] [client session id] [probe request TLV] */
 #define PROBE_PACKET_LEN (1 + SID_SIZE + CTRL_MSG_TLV_HEADER_LEN + PROBE_REQUEST_LEN)
 
-/* One probe, to an address and port. Connection entries that resolve to the
- * same address and port share it. */
+/* A probe socket, bound like the connection socket of its remotes. One per
+ * address family and local binding in use. */
+struct probe_socket
+{
+    socket_descriptor_t sd; /* SOCKET_UNDEFINED until opened, or if that failed */
+    int af;
+    bool bind_local;        /* the connection socket binds locally */
+    const char *local_host; /* --local, or NULL for any address */
+    const char *local_port;
+    struct addrinfo *bind_addr;
+    bool bind_addr_cached; /* owned by the DNS cache, not to be freed */
+    bool used;             /* has a probe; else all its remotes are beyond the wave */
+};
+
+/* One probe, to an address and port from one probe socket. Connection entries
+ * that resolve to the same address and port, bound alike, share it. */
 struct probe
 {
     struct openvpn_sockaddr dest;
     socklen_t destlen;
+    struct probe_socket *sock; /* the socket it leaves from */
     bool sent;
     bool answered;
     uint64_t request_id; /* random, so a reply cannot be forged without having
@@ -86,10 +96,12 @@
 
 struct probe_run
 {
-    socket_descriptor_t sd[PROBE_AF_COUNT]; /* SOCKET_UNDEFINED if that AF is unavailable */
+    struct probe_socket *socks;
+    int n_socks;
     struct probe *probes;
     int n_probes;
     int pending; /* probes sent and not answered yet */
+    int beyond;  /* entries not probed, as the wave was full */
     struct session_id client_sid;
     struct probe_request req;
     uint8_t packet[PROBE_PACKET_LEN];
@@ -146,14 +158,6 @@
     return (a->tv_sec != b->tv_sec) ? (a->tv_sec < b->tv_sec) : (a->tv_usec < b->tv_usec);
 }
 
-/* af is an int so callers can pass addrinfo::ai_family without a narrowing
- * conversion. */
-static int
-probe_af_index(int af)
-{
-    return (af == AF_INET6) ? PROBE_AF_V6 : PROBE_AF_V4;
-}
-
 /* Can this entry be probed? Only a direct UDP remote can answer. CE_DISABLED
  * entries are skipped by next_connection_entry(), so probing them would rank a
  * remote we are never going to use. */
@@ -172,10 +176,10 @@
 static bool
 probe_send(struct probe_run *run, struct probe *p)
 {
-    const socket_descriptor_t sd = run->sd[probe_af_index(p->dest.addr.sa.sa_family)];
+    const socket_descriptor_t sd = p->sock->sd;
     if (sd == SOCKET_UNDEFINED)
     {
-        return false; /* family not probed, see probe_sockets_open() */
+        return false; /* see probe_sockets_open() */
     }
 
     struct buffer probe;
@@ -207,56 +211,99 @@
     return true;
 }
 
-/* Return the probe to addr, adding one if there is none yet, or NULL if the
- * wave is full. */
+/* Return the probe to addr from socket sock, adding one if there is none yet,
+ * or NULL if the wave is full. */
 static struct probe *
-probe_add(struct probe_run *run, const struct sockaddr *addr, socklen_t addrlen)
+probe_add(struct probe_run *run, const struct sockaddr *addr, socklen_t addrlen,
+          struct probe_socket *sock)
 {
     struct openvpn_sockaddr dest;
     CLEAR(dest);
     memcpy(&dest, addr, (size_t)addrlen);
     for (int k = 0; k < run->n_probes; k++)
     {
-        if (addr_port_match(&run->probes[k].dest, &dest))
+        if (run->probes[k].sock == sock && addr_port_match(&run->probes[k].dest, &dest))
         {
             return &run->probes[k];
         }
     }
     if (run->n_probes == PROBE_WAVE_MAX)
     {
+        run->beyond++;
         return NULL;
     }
     struct probe *p = &run->probes[run->n_probes++];
-    *p = (struct probe){ .dest = dest, .destlen = addrlen };
+    *p = (struct probe){ .dest = dest, .destlen = addrlen, .sock = sock };
+    sock->used = true;
     return p;
 }
 
-/* Open a probe socket for each address family in use, with the socket options
- * of the connection socket. Returns the number of sockets opened. */
-static int
-probe_sockets_open(struct probe_run *run, const bool need[PROBE_AF_COUNT], const struct options *o)
+/* Return the probe socket for family af, bound to local_host and local_port if
+ * bind_local, adding one if there is none yet. Takes over bind_addr. */
+static struct probe_socket *
+probe_socket_for(struct probe_run *run, int af, bool bind_local, const char *local_host,
+                 const char *local_port, struct addrinfo *bind_addr, bool bind_addr_cached)
 {
-    static const int families[PROBE_AF_COUNT] = { AF_INET, AF_INET6 };
+    for (int i = 0; i < run->n_socks; i++)
+    {
+        struct probe_socket *ps = &run->socks[i];
+        if (ps->af == af && ps->bind_local == bind_local && streqnull(ps->local_host, local_host)
+            && streqnull(ps->local_port, local_port))
+        {
+            if (bind_addr && !bind_addr_cached)
+            {
+                freeaddrinfo(bind_addr);
+            }
+            return ps;
+        }
+    }
+    struct probe_socket *ps = &run->socks[run->n_socks++];
+    *ps = (struct probe_socket){ .sd = SOCKET_UNDEFINED,
+                                 .af = af,
+                                 .bind_local = bind_local,
+                                 .local_host = local_host,
+                                 .local_port = local_port,
+                                 .bind_addr = bind_addr,
+                                 .bind_addr_cached = bind_addr_cached };
+    return ps;
+}
+
+/* Open the probe sockets that have a probe, with the connection socket's
+ * options. IPv6 ones are IPv6-only, so they can share a port with an IPv4 one.
+ * Returns the number opened. */
+static int
+probe_sockets_open(struct probe_run *run, const struct options *o)
+{
     const struct socket_buffer_size sbs = { .rcvbuf = o->rcvbuf, .sndbuf = o->sndbuf };
     int opened = 0;
 
-    for (int i = 0; i < PROBE_AF_COUNT; i++)
+    for (int i = 0; i < run->n_socks; i++)
     {
-        if (!need[i])
+        struct probe_socket *ps = &run->socks[i];
+        if (!ps->used)
         {
             continue;
         }
-        run->sd[i] = create_socket_udp_configured((sa_family_t)families[i], o->sockflags, &sbs,
-                                                  o->mark, o->bind_dev, NULL, false, true);
-        if (run->sd[i] == SOCKET_UNDEFINED)
+
+        ps->sd = create_socket_udp_configured((sa_family_t)ps->af, o->sockflags, &sbs, o->mark,
+                                              o->bind_dev, ps->bind_addr, ps->af == AF_INET6, true);
+        if (ps->sd == SOCKET_UNDEFINED)
         {
-            msg(D_LOW, "server-probe: no usable %s socket, not probing %s remotes",
-                addr_family_name(families[i]), addr_family_name(families[i]));
+            if (ps->bind_local)
+            {
+                msg(D_LOW, "server-probe: no usable %s socket bound to %s:%s, not probing its remotes",
+                    addr_family_name(ps->af), np(ps->local_host), np(ps->local_port));
+            }
+            else
+            {
+                msg(D_LOW, "server-probe: no usable %s socket, not probing its remotes",
+                    addr_family_name(ps->af));
+            }
             continue;
         }
         /* select() can report a datagram that is then dropped, e.g. for a bad
          * checksum, so a blocking recvfrom() could wait past the deadline. */
-        set_nonblock(run->sd[i]);
+        set_nonblock(ps->sd);
 #ifdef TARGET_ANDROID
         /* Keep the probes out of the tunnel. Done before the wave is timed,
          * as the call waits for the GUI. A local peer is not protected, so
@@ -264,9 +311,9 @@
         for (int k = 0; k < run->n_probes; k++)
         {
             const struct sockaddr *sa = &run->probes[k].dest.addr.sa;
-            if (probe_af_index(sa->sa_family) == i && !addr_local(sa))
+            if (run->probes[k].sock == ps && !addr_local(sa))
             {
-                protect_fd_nonlocal(run->sd[i], sa);
+                protect_fd_nonlocal(ps->sd, sa);
                 break;
             }
         }
@@ -279,20 +326,26 @@
 static void
 probe_sockets_close(struct probe_run *run)
 {
-    for (int i = 0; i < PROBE_AF_COUNT; i++)
+    for (int i = 0; i < run->n_socks; i++)
     {
-        if (run->sd[i] != SOCKET_UNDEFINED)
+        struct probe_socket *ps = &run->socks[i];
+        if (ps->sd != SOCKET_UNDEFINED)
         {
-            openvpn_close_socket(run->sd[i]);
-            run->sd[i] = SOCKET_UNDEFINED;
+            openvpn_close_socket(ps->sd);
+            ps->sd = SOCKET_UNDEFINED;
         }
+        if (ps->bind_addr && !ps->bind_addr_cached)
+        {
+            freeaddrinfo(ps->bind_addr);
+        }
+        ps->bind_addr = NULL;
     }
 }
 
-/* Record a received datagram if it answers one of our probes, from the address
- * and port that probe went to. */
+/* Record a datagram received on socket ps if it answers one of our probes
+ * from that socket, from the address and port that probe went to. */
 static void
-probe_handle_reply(struct probe_run *run, const uint8_t *data, int len,
+probe_handle_reply(struct probe_run *run, const struct probe_socket *ps, const uint8_t *data, int len,
                    const struct openvpn_sockaddr *from)
 {
     struct buffer buf;
@@ -306,7 +359,8 @@
     for (int k = 0; k < run->n_probes; k++)
     {
         struct probe *p = &run->probes[k];
-        if (p->sent && !p->answered && probe_reply_answers(&reply, from, p->request_id, &p->dest))
+        if (p->sent && !p->answered && p->sock == ps
+            && probe_reply_answers(&reply, from, p->request_id, &p->dest))
         {
             p->answered = true;
             p->reply = reply;
@@ -340,14 +394,15 @@
         fd_set readfds;
         FD_ZERO(&readfds);
         socket_descriptor_t maxsd = 0;
-        for (int i = 0; i < PROBE_AF_COUNT; i++)
+        for (int i = 0; i < run->n_socks; i++)
         {
-            if (run->sd[i] != SOCKET_UNDEFINED)
+            const socket_descriptor_t sd = run->socks[i].sd;
+            if (sd != SOCKET_UNDEFINED)
             {
-                openvpn_fd_set(run->sd[i], &readfds);
-                if (run->sd[i] > maxsd)
+                openvpn_fd_set(sd, &readfds);
+                if (sd > maxsd)
                 {
-                    maxsd = run->sd[i];
+                    maxsd = sd;
                 }
             }
         }
@@ -361,9 +416,10 @@
             return; /* deadline reached, or error */
         }
 
-        for (int i = 0; i < PROBE_AF_COUNT; i++)
+        for (int i = 0; i < run->n_socks; i++)
         {
-            if (run->sd[i] == SOCKET_UNDEFINED || !openvpn_fd_isset(run->sd[i], &readfds))
+            const socket_descriptor_t sd = run->socks[i].sd;
+            if (sd == SOCKET_UNDEFINED || !openvpn_fd_isset(sd, &readfds))
             {
                 continue;
             }
@@ -374,11 +430,11 @@
             struct openvpn_sockaddr from;
             CLEAR(from);
             socklen_t fromlen = sizeof(from);
-            int len = (int)recvfrom(run->sd[i], (char *)data, (int)sizeof(data), 0,
+            int len = (int)recvfrom(sd, (char *)data, (int)sizeof(data), 0,
                                     (struct sockaddr *)&from, &fromlen);
             if (len > 0 && len <= TLS_CHANNEL_BUF_SIZE)
             {
-                probe_handle_reply(run, data, len, &from);
+                probe_handle_reply(run, &run->socks[i], data, len, &from);
             }
         }
     }
@@ -446,6 +502,136 @@
     memcpy(l->array, reordered, sizeof(*l->array) * (size_t)l->len);
 }
 
+/* Is any probed remote wrapped? The probes are not wrapped yet, and must not
+ * go out in plaintext where the connection is wrapped. */
+static bool
+probe_any_wrapped(const struct connection_list *l)
+{
+    for (int i = 0; i < l->len; i++)
+    {
+        const struct connection_entry *ce = l->array[i];
+        if (probe_eligible(ce) && (ce->tls_auth_file || ce->tls_crypt_file || ce->tls_crypt_v2_file))
+        {
+            msg(M_INFO, "server-probe: %s:%s uses --tls-auth, --tls-crypt or --tls-crypt-v2;"
+                        " not probing, using configured order",
+                ce->remote, ce->remote_port);
+            return true;
+        }
+    }
+    return false;
+}
+
+/* Resolve ce, and where it binds locally its local address, and add its probe.
+ * Returns the probe, or NULL if ce is not probed. ce->af honours a
+ * udp4/udp6 remote, as the connection does. With --preresolve the addresses
+ * are already in the cache. */
+static struct probe *
+probe_resolve_remote(struct context *c, const struct connection_entry *ce, struct probe_run *run)
+{
+    const unsigned int flags = GETADDR_RESOLVE | GETADDR_TRY_ONCE | GETADDR_DATAGRAM;
+    int af = ce->af;
+
+    /* Bind as the connection socket will, so the probe passes the same
+     * firewall and NAT. A --local address also sets the remote's family. */
+    const char *local_host = NULL, *local_port = NULL;
+    struct addrinfo *bind_addr = NULL;
+    bool bind_cached = false;
+    if (ce->bind_local)
+    {
+        link_socket_local_endpoint(&c->options, ce, 0, &local_host, &local_port);
+        const unsigned int bflags = flags | GETADDR_PASSIVE;
+        bind_cached =
+            get_cached_dns_entry(c->c1.dns_cache, local_host, local_port, af, bflags, &bind_addr) == 0;
+        if (!bind_cached
+            && openvpn_getaddrinfo(bflags, local_host, local_port, 0, c->sig, af, &bind_addr) != 0)
+        {
+            msg(D_LOW, "server-probe: %s:%s: could not resolve local address %s:%s", ce->remote,
+                ce->remote_port, np(local_host), np(local_port));
+            return NULL;
+        }
+        if (local_host)
+        {
+            af = bind_addr->ai_family;
+        }
+    }
+
+    struct addrinfo *ai = NULL;
+    const bool cached =
+        get_cached_dns_entry(c->c1.dns_cache, ce->remote, ce->remote_port, af, flags, &ai) == 0;
+    if (!cached
+        && (openvpn_getaddrinfo(flags, ce->remote, ce->remote_port, 0, c->sig, af, &ai) != 0 || !ai))
+    {
+        msg(D_LOW, "server-probe: %s:%s: could not resolve", ce->remote, ce->remote_port);
+        if (bind_addr && !bind_cached)
+        {
+            freeaddrinfo(bind_addr);
+        }
+        return NULL;
+    }
+
+    /* the first address, as getaddrinfo() ordered them */
+    struct probe *probe = NULL;
+    if (ai->ai_family == AF_INET || ai->ai_family == AF_INET6)
+    {
+        struct probe_socket *sock = probe_socket_for(run, ai->ai_family, ce->bind_local, local_host,
+                                                     local_port, bind_addr, bind_cached);
+        probe = probe_add(run, ai->ai_addr, (socklen_t)ai->ai_addrlen, sock);
+    }
+    else if (bind_addr && !bind_cached)
+    {
+        freeaddrinfo(bind_addr);
+    }
+    if (!cached)
+    {
+        freeaddrinfo(ai);
+    }
+    return probe;
+}
+
+/* Credit each entry with the outcome of its probe, probe_of[i] for entry i,
+ * and log it. Returns how many entries answered; *probed is set to how many
+ * were probed. */
+static int
+probe_collect_results(const struct connection_list *l, const struct probe_run *run,
+                      struct probe *const *probe_of, struct probe_result *results, int *probed)
+{
+    int responded = 0, unprobed = 0;
+    *probed = 0;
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
+        (*probed)++;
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
+    if (unprobed || run->beyond)
+    {
+        msg(D_LOW, "server-probe: %d remote(s) not probed (no usable socket, or beyond %d probes)",
+            unprobed + run->beyond, PROBE_WAVE_MAX);
+    }
+    return responded;
+}
+
 void
 client_probe_and_order_remotes(struct context *c)
 {
@@ -459,78 +645,25 @@
     {
         return;
     }
-
-    /* The probe sockets are not bound to a local address yet, so a remote whose
-     * connection socket is would be probed from a different source. The probes
-     * are not wrapped yet either, and must not go out in plaintext where the
-     * connection is wrapped. */
-    for (int i = 0; i < l->len; i++)
+    if (probe_any_wrapped(l))
     {
-        const struct connection_entry *ce = l->array[i];
-        if (!probe_eligible(ce))
-        {
-            continue;
-        }
-        if (ce->bind_local)
-        {
-            l->probed = true;
-            msg(M_INFO, "server-probe: %s:%s binds a local address (--local, --lport, --bind,"
-                        " or no --client/--pull/--nobind); not probing, using configured order",
-                ce->remote, ce->remote_port);
-            return;
-        }
-        if (ce->tls_auth_file || ce->tls_crypt_file || ce->tls_crypt_v2_file)
-        {
-            l->probed = true;
-            msg(M_INFO, "server-probe: %s:%s uses --tls-auth, --tls-crypt or --tls-crypt-v2;"
-                        " not probing, using configured order",
-                ce->remote, ce->remote_port);
-            return;
-        }
+        l->probed = true;
+        return;
     }
 
     struct gc_arena gc = gc_new();
-    struct probe_run run = { .sd = { SOCKET_UNDEFINED, SOCKET_UNDEFINED } };
+    struct probe_run run = { .socks = gc_malloc(sizeof(*run.socks) * (size_t)l->len, true, &gc) };
     run.probes = gc_malloc(sizeof(*run.probes) * (size_t)l->len, true, &gc);
     struct probe **probe_of = gc_malloc(sizeof(*probe_of) * (size_t)l->len, true, &gc);
     struct probe_result *results = gc_malloc(sizeof(*results) * (size_t)l->len, true, &gc);
 
-    /* Resolve every remote first, so only the address families in use get a
-     * probe socket. ce->af honours a udp4/udp6 remote, as the connection does. */
-    bool need_af[PROBE_AF_COUNT] = { false, false };
-    int beyond = 0; /* entries not probed, as the wave is full */
+    /* Resolve every remote first, so only the probe sockets in use get opened. */
     for (int i = 0; i < l->len; i++)
     {
         results[i].index = i;
-
-        const struct connection_entry *ce = l->array[i];
-        if (!probe_eligible(ce) || c->sig->signal_received)
+        if (probe_eligible(l->array[i]) && !c->sig->signal_received)
         {
-            continue;
-        }
-        /* with --preresolve the address is already in the cache */
-        const unsigned int flags = GETADDR_RESOLVE | GETADDR_TRY_ONCE | GETADDR_DATAGRAM;
-        struct addrinfo *ai = NULL;
-        const bool cached = get_cached_dns_entry(c->c1.dns_cache, ce->remote, ce->remote_port,
-                                                 ce->af, flags, &ai)
-                            == 0;
-        if (!cached
-            && (openvpn_getaddrinfo(flags, ce->remote, ce->remote_port, 0, c->sig, ce->af, &ai) != 0
-                || !ai))
-        {
-            msg(D_LOW, "server-probe: %s:%s: could not resolve", ce->remote, ce->remote_port);
-            continue;
-        }
-        /* the first address, as getaddrinfo() ordered them */
-        if (ai->ai_family == AF_INET || ai->ai_family == AF_INET6)
-        {
-            probe_of[i] = probe_add(&run, ai->ai_addr, (socklen_t)ai->ai_addrlen);
-            need_af[probe_af_index(ai->ai_family)] |= probe_of[i] != NULL;
-            beyond += probe_of[i] == NULL;
-        }
-        if (!cached)
-        {
-            freeaddrinfo(ai);
+            probe_of[i] = probe_resolve_remote(c, l->array[i], &run);
         }
     }
 
@@ -546,13 +679,15 @@
 
     if (c->sig->signal_received)
     {
+        probe_sockets_close(&run);
         gc_free(&gc);
         return; /* probe again after the restart */
     }
-    if (probe_sockets_open(&run, need_af, &c->options) == 0)
+    if (probe_sockets_open(&run, &c->options) == 0)
     {
         l->probed = true;
         msg(M_INFO, "server-probe: nothing to probe; using configured order");
+        probe_sockets_close(&run);
         gc_free(&gc);
         return;
     }
@@ -572,44 +707,10 @@
     }
     l->probed = true;
 
-    /* Credit each entry with its probe's outcome and log it, while results[i]
-     * still maps to array[i]. */
-    int probed = 0, responded = 0, unprobed = 0;
-    for (int i = 0; i < l->len; i++)
-    {
-        const struct connection_entry *ce = l->array[i];
-        const struct probe *p = probe_of[i];
-        if (!p)
-        {
-            continue;
-        }
-        if (!p->sent)
-        {
-            unprobed++;
-            continue;
-        }
-        probed++;
-        if (p->answered)
-        {
-            results[i].responded = true;
-            results[i].reply = p->reply;
-            responded++;
-            msg(D_LOW, "server-probe: %s:%s answered (priority %d, weight %d)", ce->remote,
-                ce->remote_port, p->reply.priority, p->reply.weight);
-        }
-        else
-        {
-            msg(D_LOW, "server-probe: %s:%s did not answer", ce->remote, ce->remote_port);
-        }
-    }
-    if (unprobed || beyond)
-    {
-        msg(D_LOW, "server-probe: %d remote(s) not probed (no usable socket, or beyond %d probes)",
-            unprobed + beyond, PROBE_WAVE_MAX);
-    }
-
     /* Rank best-first and reorder the connection list accordingly. Without a
      * round-trip time every responder is a candidate, so the margin is moot. */
+    int probed;
+    const int responded = probe_collect_results(l, &run, probe_of, results, &probed);
     probe_rank_results(results, l->len, -1, get_random);
     probe_apply_order(l, results, &gc);
 
diff --git a/src/openvpn/socket.c b/src/openvpn/socket.c
index e9f129f..83bb9bc 100644
--- a/src/openvpn/socket.c
+++ b/src/openvpn/socket.c
@@ -1015,14 +1015,29 @@
 }
 
 void
+link_socket_local_endpoint(const struct options *o, const struct connection_entry *ce,
+                           int sock_index, const char **host, const char **port)
+{
+    *host = ce->local_list->array[sock_index]->local;
+    *port = ce->local_list->array[sock_index]->port;
+
+    /* If --lport is specified in a client connection block,
+     * it takes precedence over the global setting. */
+    if (o->mode == MODE_POINT_TO_POINT && ce->local_port_defined)
+    {
+        *port = ce->local_port;
+    }
+}
+
+void
 link_socket_init_phase1(struct context *c, int sock_index, int mode)
 {
     struct link_socket *sock = c->c2.link_sockets[sock_index];
     struct options *o = &c->options;
     ASSERT(sock);
 
-    const char *host = o->ce.local_list->array[sock_index]->local;
-    const char *port = o->ce.local_list->array[sock_index]->port;
+    const char *host, *port;
+    link_socket_local_endpoint(o, &o->ce, sock_index, &host, &port);
     int proto = o->ce.local_list->array[sock_index]->proto;
     const char *remote_host = o->ce.remote;
     const char *remote_port = o->ce.remote_port;
@@ -1032,13 +1047,6 @@
         proto = o->ce.proto;
     }
 
-    /* If --lport is specified in a client connection block,
-     * it takes precedence over the global setting. */
-    if (o->mode == MODE_POINT_TO_POINT && o->ce.local_port_defined)
-    {
-        port = o->ce.local_port;
-    }
-
     if (c->mode == CM_CHILD_TCP || c->mode == CM_CHILD_UDP)
     {
         struct link_socket *tmp_sock = NULL;
diff --git a/src/openvpn/socket.h b/src/openvpn/socket.h
index 75f8191..678af79 100644
--- a/src/openvpn/socket.h
+++ b/src/openvpn/socket.h
@@ -360,6 +360,16 @@
                     volatile int *signal_received);
 
 
+struct options;
+struct connection_entry;
+
+/**
+ * The local address and port that socket sock_index of a connection to ce
+ * binds to, if ce->bind_local is set.
+ */
+void link_socket_local_endpoint(const struct options *o, const struct connection_entry *ce,
+                                int sock_index, const char **host, const char **port);
+
 /*
  * Initialize link_socket object.
  */


_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
