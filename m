Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47D1F606A698
	for <openvpn-devel@archiver.kernel.org>; Wed, 23 Dec 2026 07:05:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=nCf0FMCO;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=AwqQ5p7o;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=E0vjZCC0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=qC9GGeAZKMTWrqr+d3F/SgMK0hOTarSEJ86z2aRZuOo=; b=nCf0FMCO7agz9E
	DXCZ0ZUIx13JHzazg1XY0gwEkd8PNJtGCq13fm5fOQyRPVWLlcB/1VDIHlxHb5EgEGSBRk+yYzLYU
	bhqftTCfs9iYAHr4ddlGq9+8RPxo672XWpmLF6hGtjabxnyXYGGa/K9MlrPEUJ4utKY0avet6HNIu
	seY=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xgGPS-000000002Ar-1Wv2;
	Wed, 23 Dec 2026 07:05:14 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@blue4.greenie.muc.de>)
 id 1xgGPQ-000000002Ak-3Seb for openvpn-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 07:05:12 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=+KNp7pGR/CcTV8Cout15YE+YytslkL8D67nFteRPFx0=; b=AwqQ5p7o6CAYqqIRoRwLau++g3
 6rowzhxsCcASiYBYYfQaw1QtgBIHF3eIk0r5RDksdDMC7juj6KBZa711gKywTfvce6ISX8ua3QakK
 usmVoOCvxwyi8z4xyCKRcbFWejj9C6jNwt2T0bE6YnNVYDawQ2vtr1Bohzbd2aoJPy8A=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=+KNp7pGR/CcTV8Cout15YE+YytslkL8D67nFteRPFx0=; b=E0vjZCC0MaHMauwszvcHGftWnT
 hcKEnvIRHxaIj/aXWQb/SoEVaQCuSBnf6rjpsd424y//2sDaKJav2Zv4ilgOln8J79gvK5WM8lof4
 Ij3Q02i2g2MIaG45i/LaoaGm7zVXsXeG7k5h0VNaOgCt8gTpm8vW4gFuI+/ubpsUIR88=;
Received: from [193.149.48.129] (helo=blue.greenie.muc.de)
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xgGPO-000000003D1-3AjM for openvpn-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 07:05:12 +0000
Received: from blue.greenie.muc.de (localhost [127.0.0.1])
 by blue.greenie.muc.de (8.18.1/8.18.1) with ESMTP id 6BN753Ca008986
 for <openvpn-devel@lists.sourceforge.net>; Wed, 23 Dec 2026 08:05:03 +0100
Received: (from gert@localhost)
 by blue.greenie.muc.de (8.18.2/8.18.1/Submit) id 6BN753sD008985
 for openvpn-devel@lists.sourceforge.net; Wed, 23 Dec 2026 08:05:03 +0100
From: Gert Doering <gert@greenie.muc.de>
To: openvpn-devel@lists.sourceforge.net
Date: Wed, 23 Dec 2026 08:04:57 +0100
Message-ID: <20261223070503.8973-1-gert@greenie.muc.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <gerrit.1794489219000.I4b07dbc6ad1f29021e1be4766500f4d291bbadc6@gerrit.openvpn.net>
References: <gerrit.1794489219000.I4b07dbc6ad1f29021e1be4766500f4d291bbadc6@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 1.3 (+)
X-Headers-End: 1xgGPO-000000003D1-3AjM
Subject: [Openvpn-devel] [PATCH v4] Free address lists by DNS cache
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
X-Spam-Status: No, score=-18.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

Change-Id: I4b07dbc6ad1f29021e1be4766500f4d291bbadc6
Signed-off-by: Razvan Cojocaru <razvanc@mailbox.org>
Acked-by: Steffan Karger <steffan@karger.me>
Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2180
---

This change was reviewed on Gerrit and approved by at least one
developer. I request to merge it to master.

Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2180
This mail reflects revision 4 of this Change.

Acked-by according to Gerrit (reflected above):
Steffan Karger <steffan@karger.me>

        
diff --git a/src/openvpn/init.c b/src/openvpn/init.c
index fdb26ab..a393ccb 100644
--- a/src/openvpn/init.c
+++ b/src/openvpn/init.c
@@ -485,13 +485,9 @@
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
 
@@ -540,8 +536,7 @@
                      */
                     if (c->c1.link_socket_addrs[0].remote_list)
                     {
-                        clear_remote_addrlist(&c->c1.link_socket_addrs[0],
-                                              !c->options.resolve_in_advance);
+                        clear_remote_addrlist(&c->c1.link_socket_addrs[0], c->c1.dns_cache);
                     }
 
                     /* close_instance should have cleared the addrinfo objects */
@@ -3890,7 +3885,7 @@
                        && c->c1.link_socket_addrs[0].current_remote->ai_next)
                       || c->options.no_advance)))))
     {
-        clear_remote_addrlist(&c->c1.link_socket_addrs[0], !c->options.resolve_in_advance);
+        clear_remote_addrlist(&c->c1.link_socket_addrs[0], c->c1.dns_cache);
     }
 
     /* Clear the remote actual address when persist_remote_ip is not in use */
@@ -3906,12 +3901,7 @@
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
diff --git a/src/openvpn/resolve.c b/src/openvpn/resolve.c
index 77918e3..2cac703 100644
--- a/src/openvpn/resolve.c
+++ b/src/openvpn/resolve.c
@@ -524,6 +524,28 @@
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
diff --git a/src/openvpn/resolve.h b/src/openvpn/resolve.h
index 9069af7..bb308ff 100644
--- a/src/openvpn/resolve.h
+++ b/src/openvpn/resolve.h
@@ -103,4 +103,10 @@
                          const char *servname, int ai_family,
                          unsigned int resolve_flags, struct addrinfo **ai);
 
+/**
+ * Free \c *ai unless it is a cached entry, and set it to NULL. Cached
+ * entries are freed with the context gc, never with freeaddrinfo().
+ */
+void free_addrinfo_unless_cached(const struct cached_dns_entry *dns_cache, struct addrinfo **ai);
+
 #endif /* RESOLVE_H */
diff --git a/src/openvpn/socket.c b/src/openvpn/socket.c
index 27b4236..e249bae 100644
--- a/src/openvpn/socket.c
+++ b/src/openvpn/socket.c
@@ -1310,12 +1310,8 @@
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


_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
