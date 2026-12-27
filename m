Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33A54606A31A
	for <openvpn-devel@archiver.kernel.org>; Sun, 27 Dec 2026 20:21:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=T2+u5PG2;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=VXNTzI+o;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=VF2nr8sk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=JyctM6PgwqmrbhBVbMflXqLFph6uFnbo8P3HFiW5GlA=; b=T2+u5PG2+AGtSS
	GB7CA3wKbUkE2Z8twSdqpN0hvPP76JL2XrteoqgP6yR1p8ybXOTWByCxbpvedpnQkbFR2WRuH/bEi
	Qn/xKGM7/ccPmXI26kkjmVmVkpv5WhENRXa03MkQqRrdTBsgnK2efEVlkjis4lAgGCuIJmmjZod9W
	iVg=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xhukA-000000004LO-1w1l;
	Sun, 27 Dec 2026 20:21:26 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@blue4.greenie.muc.de>)
 id 1xhuk9-000000004LI-32Wf for openvpn-devel@lists.sourceforge.net;
 Sun, 27 Dec 2026 20:21:25 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=jfu2KcKhOu5X6JFh10nmMlX1gaI/st46OBFXa6bW33I=; b=VXNTzI+ozmIwIKuiIFSWKoJrOA
 ZNInw3iqorZD/r5KF7ZisL5rd3OSUGRR0AqCVciyVVQ6kJ5k42864NPsvuTdh3BBAv3wRiAt5eWxa
 kB3l5/h667lCXd7yZ8jBZZIcW+oCgTzYiF2Qmt1oxMMik5PiGICWZTc/booPHGkqQwlg=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=jfu2KcKhOu5X6JFh10nmMlX1gaI/st46OBFXa6bW33I=; b=VF2nr8skUALuIi0f20KbMNtlkq
 KFGDE/CR8ABQSNLo6OX3cQfcMeF125HjVxy/GONUc+aXGzywcWrXaWTVkhqSIJogmVqHCdAl+Kt92
 DRYSehQ2XOpR85BpO/yF4alhjXgs79uvheQk7QbATquPym1EA738oqBMKF5Wj/J6e+YE=;
Received: from [193.149.48.129] (helo=blue.greenie.muc.de)
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xhuk8-000000004Ea-2PfK for openvpn-devel@lists.sourceforge.net;
 Sun, 27 Dec 2026 20:21:25 +0000
Received: from blue.greenie.muc.de (localhost [127.0.0.1])
 by blue.greenie.muc.de (8.18.1/8.18.1) with ESMTP id 6BRKLHOx026354
 for <openvpn-devel@lists.sourceforge.net>; Sun, 27 Dec 2026 21:21:17 +0100
Received: (from gert@localhost)
 by blue.greenie.muc.de (8.18.2/8.18.1/Submit) id 6BRKLHvP026352
 for openvpn-devel@lists.sourceforge.net; Sun, 27 Dec 2026 21:21:17 +0100
From: Gert Doering <gert@greenie.muc.de>
To: openvpn-devel@lists.sourceforge.net
Date: Sun, 27 Dec 2026 21:21:11 +0100
Message-ID: <20261227202117.26339-1-gert@greenie.muc.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <gerrit.1798032905000.I4b07dbc6ad1f29021e1be4766500f4d291bbadc6@gerrit.openvpn.net>
References: <gerrit.1798032905000.I4b07dbc6ad1f29021e1be4766500f4d291bbadc6@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 1.3 (+)
X-Headers-End: 1xhuk8-000000004Ea-2PfK
Subject: [Openvpn-devel] [PATCH v1] Free address lists by DNS cache
 ownership, not --preresolve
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
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Razvan Cojocaru <razvanc@mailbox.org>

With --preresolve, remote_list and bind_local were never freed on the
assumption that they came from the DNS cache, which is freed with the
context gc. Lookups that miss the cache leaked a getaddrinfo() list on
every restart. Meanwhile phase2_socks_client() freed remote_list
unconditionally, a double free once the cache hits.

Free a list unless the cache owns it.

Backport: the helpers go to socket.c, 2.7 has no resolve.c.

Change-Id: I4b07dbc6ad1f29021e1be4766500f4d291bbadc6
Signed-off-by: Razvan Cojocaru <razvanc@mailbox.org>
Acked-by: Gert Doering <gert@greenie.muc.de>
Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2471
(cherry picked from commit aabd19da9f98e24a8ca80d27f1b7ed2785a7d9b3)
---

This change was reviewed on Gerrit and approved by at least one
developer. I request to merge it to release/2.7.

Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2471
This mail reflects revision 1 of this Change.

Acked-by according to Gerrit (reflected above):
Gert Doering <gert@greenie.muc.de>

        
diff --git a/src/openvpn/init.c b/src/openvpn/init.c
index e88327f..a0cb773 100644
--- a/src/openvpn/init.c
+++ b/src/openvpn/init.c
@@ -501,13 +501,9 @@
  * Clear the remote address list
  */
 static void
-clear_remote_addrlist(struct link_socket_addr *lsa, bool free)
+clear_remote_addrlist(struct link_socket_addr *lsa, const struct cached_dns_entry *dns_cache)
 {
-    if (lsa->remote_list && free)
-    {
-        freeaddrinfo(lsa->remote_list);
-    }
-    lsa->remote_list = NULL;
+    free_addrinfo_unless_cached(dns_cache, &lsa->remote_list);
     lsa->current_remote = NULL;
 }
 
@@ -556,8 +552,7 @@
                      */
                     if (c->c1.link_socket_addrs[0].remote_list)
                     {
-                        clear_remote_addrlist(&c->c1.link_socket_addrs[0],
-                                              !c->options.resolve_in_advance);
+                        clear_remote_addrlist(&c->c1.link_socket_addrs[0], c->c1.dns_cache);
                     }
 
                     /* close_instance should have cleared the addrinfo objects */
@@ -4003,7 +3998,7 @@
                        && c->c1.link_socket_addrs[0].current_remote->ai_next)
                       || c->options.no_advance)))))
     {
-        clear_remote_addrlist(&c->c1.link_socket_addrs[0], !c->options.resolve_in_advance);
+        clear_remote_addrlist(&c->c1.link_socket_addrs[0], c->c1.dns_cache);
     }
 
     /* Clear the remote actual address when persist_remote_ip is not in use */
@@ -4019,12 +4014,7 @@
     {
         for (int i = 0; i < c->c1.link_sockets_num; i++)
         {
-            if (c->c1.link_socket_addrs[i].bind_local && !c->options.resolve_in_advance)
-            {
-                freeaddrinfo(c->c1.link_socket_addrs[i].bind_local);
-            }
-
-            c->c1.link_socket_addrs[i].bind_local = NULL;
+            free_addrinfo_unless_cached(c->c1.dns_cache, &c->c1.link_socket_addrs[i].bind_local);
         }
     }
 }
diff --git a/src/openvpn/socket.c b/src/openvpn/socket.c
index 6b93622..bd2d95e 100644
--- a/src/openvpn/socket.c
+++ b/src/openvpn/socket.c
@@ -274,6 +274,28 @@
     return -1;
 }
 
+static bool
+dns_cache_owns(const struct cached_dns_entry *dns_cache, const struct addrinfo *ai)
+{
+    for (const struct cached_dns_entry *ph = dns_cache; ph; ph = ph->next)
+    {
+        if (ph->ai == ai)
+        {
+            return true;
+        }
+    }
+    return false;
+}
+
+void
+free_addrinfo_unless_cached(const struct cached_dns_entry *dns_cache, struct addrinfo **ai)
+{
+    if (*ai && !dns_cache_owns(dns_cache, *ai))
+    {
+        freeaddrinfo(*ai);
+    }
+    *ai = NULL;
+}
 
 static int
 do_preresolve_host(struct context *c, const char *hostname, const char *servname, const int af,
@@ -1607,12 +1629,8 @@
     sock->remote_port = sock->proxy_dest_port;
 
     addr_zero_host(&sock->info.lsa->actual.dest);
-    if (sock->info.lsa->remote_list)
-    {
-        freeaddrinfo(sock->info.lsa->remote_list);
-        sock->info.lsa->current_remote = NULL;
-        sock->info.lsa->remote_list = NULL;
-    }
+    free_addrinfo_unless_cached(sock->dns_cache, &sock->info.lsa->remote_list);
+    sock->info.lsa->current_remote = NULL;
 
     resolve_remote(sock, 1, sig_info);
 }
diff --git a/src/openvpn/socket.h b/src/openvpn/socket.h
index ea0e6e712..d07abf4 100644
--- a/src/openvpn/socket.h
+++ b/src/openvpn/socket.h
@@ -363,6 +363,12 @@
 
 void do_preresolve(struct context *c);
 
+/**
+ * Free \c *ai unless it is a cached entry, and set it to NULL. Cached
+ * entries are freed with the context gc, never with freeaddrinfo().
+ */
+void free_addrinfo_unless_cached(const struct cached_dns_entry *dns_cache, struct addrinfo **ai);
+
 void link_socket_close(struct link_socket *sock);
 
 void sd_close(socket_descriptor_t *sd);


_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
