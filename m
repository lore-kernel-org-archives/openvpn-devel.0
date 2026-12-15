Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D009F606A69B
	for <openvpn-devel@archiver.kernel.org>; Tue, 15 Dec 2026 14:20:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=jYdlu3vj;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=kAaBIwa0;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=nOz94ocb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=5YsruKbM+nNN0vEMCZjXycz4I4NcgIECPWaxrQLfEt4=; b=jYdlu3vjfmx/XU
	Yc0K9U2/jHVJCPrZ+4q6Su6z4TsELYgjOTNh6qhEzzjOazxEIGjzvS6AirtAmRdpWVpzylRLxuTsp
	I+AdIzXJFaN8mLpoNk9XTLHCfHqIZPvdqvxYh9+ILHR4OWX6Qce890fpxglWkI7meyFzky9zKaEwT
	gdk=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xdTOB-000000005GU-0cSm;
	Tue, 15 Dec 2026 14:20:23 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@blue4.greenie.muc.de>)
 id 1xdTNt-000000005FB-2i8l for openvpn-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 14:20:05 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=23uZeo3QtIQTupzSa9GcFuNjMGkFOQetafyk77y4Cus=; b=kAaBIwa0qui+HG5XW2JJdgxofO
 oopQm/tDsA7Tdfro1AhcXiPiZN2ggbtFXNkDe57mtPjEKTP8wcV6Y7NYntGVOr0MqDpYkyfFkSED2
 gqeUj8bwSIAzEz+CvtODRvNxvcg1wNPRz2S3PhIzF/fy+AfFlE6RaD/WKw2FECQYCABw=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=23uZeo3QtIQTupzSa9GcFuNjMGkFOQetafyk77y4Cus=; b=nOz94ocbXl4RT+5uD5N4DkQXys
 1mQGr8zhUwWlzqXp3YiiCnRpYhwnZVT1aiUgayfcynaEbMKzzMr4c1Cf3JfKzZAr4C53yDyy+sWBt
 WguU3J9W1rCdhJK+iQTXP+oaPmmBoxByuCoFvGzVi0srF7BiEr+fS2b0mBH7dzxWOyiE=;
Received: from [193.149.48.129] (helo=blue.greenie.muc.de)
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xdTNg-000000001BG-3PSz for openvpn-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 14:19:54 +0000
Received: from blue.greenie.muc.de (localhost [127.0.0.1])
 by blue.greenie.muc.de (8.18.1/8.18.1) with ESMTP id 6BFEJkP6005731
 for <openvpn-devel@lists.sourceforge.net>; Tue, 15 Dec 2026 15:19:46 +0100
Received: (from gert@localhost)
 by blue.greenie.muc.de (8.18.2/8.18.1/Submit) id 6BFEJjlV005730
 for openvpn-devel@lists.sourceforge.net; Tue, 15 Dec 2026 15:19:45 +0100
From: Gert Doering <gert@greenie.muc.de>
To: openvpn-devel@lists.sourceforge.net
Date: Tue, 15 Dec 2026 15:19:40 +0100
Message-ID: <20261215141945.5719-1-gert@greenie.muc.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <gerrit.1796340891000.Ie0f44579359d735c9a903185024f1cfb1e976dcf@gerrit.openvpn.net>
References: <gerrit.1796340891000.Ie0f44579359d735c9a903185024f1cfb1e976dcf@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 1.3 (+)
X-Headers-End: 1xdTNg-000000001BG-3PSz
Subject: [Openvpn-devel] [PATCH v2] ssl_ncp: match IV_CIPHERS and
 IV_COMP_STUBv2 only at the start of a line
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
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Nexory <St4yl3r30@hotmail.de>

Commit 06ced3fd made the peer info helpers look for a variable only at
the start of a line, so that UV_IV_NCP is no longer taken for IV_NCP.
Three checks still run strstr() over the whole peer info:
tls_peer_supports_ncp() and ncp_get_best_cipher() for "IV_CIPHERS="
and multi_client_connect_compress_migrate() for "IV_COMP_STUBv2=1".
They also match UV_IV_CIPHERS=... and the value of any other variable
that contains the string.

In ncp_get_best_cipher() the check disagrees with tls_peer_ncp_list()
a few lines above it. For a client that sends UV_IV_CIPHERS without
IV_CIPHERS or IV_NCP=2 the cipher list is empty, but the OCC cipher is
ignored as well, so the function returns NULL even if that cipher is
in --data-ciphers.

Add peer_info_has_var() for the two IV_CIPHERS checks and read
IV_COMP_STUBv2 with peer_info_extract_uint().

Change-Id: Ie0f44579359d735c9a903185024f1cfb1e976dcf
Signed-off-by: Nexory <St4yl3r30@hotmail.de>
Acked-by: Frank Lichtenheld <frank@lichtenheld.com>
Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2408
---

This change was reviewed on Gerrit and approved by at least one
developer. I request to merge it to master.

Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2408
This mail reflects revision 2 of this Change.

Acked-by according to Gerrit (reflected above):
Frank Lichtenheld <frank@lichtenheld.com>

        
diff --git a/src/openvpn/multi.c b/src/openvpn/multi.c
index e083f639..e417226 100644
--- a/src/openvpn/multi.c
+++ b/src/openvpn/multi.c
@@ -2575,7 +2575,7 @@
 
     if (o->comp.flags & COMP_F_MIGRATE && mi->context.c2.tls_multi->remote_usescomp)
     {
-        if (peer_info && strstr(peer_info, "IV_COMP_STUBv2=1"))
+        if (peer_info_extract_uint(peer_info, "IV_COMP_STUBv2=") == 1)
         {
             push_option(o, "compress stub-v2", M_USAGE);
         }
diff --git a/src/openvpn/ssl_ncp.c b/src/openvpn/ssl_ncp.c
index 7b15f5f..ec1332a 100644
--- a/src/openvpn/ssl_ncp.c
+++ b/src/openvpn/ssl_ncp.c
@@ -72,7 +72,7 @@
     {
         return false;
     }
-    else if (tls_peer_info_ncp_ver(peer_info) >= 2 || strstr(peer_info, "IV_CIPHERS="))
+    else if (tls_peer_info_ncp_ver(peer_info) >= 2 || peer_info_has_var(peer_info, "IV_CIPHERS="))
     {
         return true;
     }
@@ -251,7 +251,7 @@
     /* non-NCP clients without OCC?  "assume nothing" */
     /* For client doing the newer version of NCP (that send IV_CIPHERS)
      * we cannot assume that they will accept remote_cipher */
-    if (remote_cipher == NULL || (peer_info && strstr(peer_info, "IV_CIPHERS=")))
+    if (remote_cipher == NULL || peer_info_has_var(peer_info, "IV_CIPHERS="))
     {
         remote_cipher = "";
     }
diff --git a/src/openvpn/ssl_util.c b/src/openvpn/ssl_util.c
index 6c17fe5..58b2b8d 100644
--- a/src/openvpn/ssl_util.c
+++ b/src/openvpn/ssl_util.c
@@ -86,6 +86,12 @@
     return var_value;
 }
 
+bool
+peer_info_has_var(const char *peer_info, const char *var)
+{
+    return peer_info_extract_varstr(peer_info, var) != NULL;
+}
+
 #if defined(__GNUC__) || defined(__clang__)
 #pragma GCC diagnostic push
 #pragma GCC diagnostic ignored "-Wsign-conversion"
diff --git a/src/openvpn/ssl_util.h b/src/openvpn/ssl_util.h
index db5e17c..d9e8359 100644
--- a/src/openvpn/ssl_util.h
+++ b/src/openvpn/ssl_util.h
@@ -68,6 +68,16 @@
 char *extract_var_peer_info(const char *peer_info, const char *var, struct gc_arena *gc);
 
 /**
+ * Checks whether a variable is present in peer info
+ *
+ * @param peer_info     The peer's peer_info
+ * @param var           The variable including =, e.g. IV_CIPHERS=
+ *
+ * @return  true if a line of peer_info starts with var, false otherwise
+ */
+bool peer_info_has_var(const char *peer_info, const char *var);
+
+/**
  * Extracts the IV_PROTO variable and returns its value or 0
  * if it cannot be extracted.
  *
diff --git a/tests/unit_tests/openvpn/test_ncp.c b/tests/unit_tests/openvpn/test_ncp.c
index 99e1aac..4ca4f3a 100644
--- a/tests/unit_tests/openvpn/test_ncp.c
+++ b/tests/unit_tests/openvpn/test_ncp.c
@@ -181,6 +181,17 @@
     assert_string_equal("BF-CBC:FOO-BAR", peer_list);
     assert_true(tls_peer_supports_ncp(client_peer_info));
 
+    /* IV_CIPHERS in the name or the value of another variable is not IV_CIPHERS */
+    client_peer_info = "UV_IV_CIPHERS=BF-CBC:FOO-BAR\nIV_BAR=7";
+    peer_list = tls_peer_ncp_list(client_peer_info, &gc);
+    assert_string_equal("", peer_list);
+    assert_false(tls_peer_supports_ncp(client_peer_info));
+
+    client_peer_info = "IV_GUI_VER=IV_CIPHERS=BF-CBC\nIV_BAR=7";
+    peer_list = tls_peer_ncp_list(client_peer_info, &gc);
+    assert_string_equal("", peer_list);
+    assert_false(tls_peer_supports_ncp(client_peer_info));
+
     client_peer_info = "IV_YOLO=NO\nIV_BAR=7";
     peer_list = tls_peer_ncp_list(client_peer_info, &gc);
     assert_string_equal("", peer_list);
@@ -211,6 +222,13 @@
 
     assert_string_equal(best_cipher, "BF-CBC");
 
+    /* UV_IV_CIPHERS does not make the client a NCP client, its OCC cipher is still used */
+    best_cipher = ncp_get_best_cipher(serverlistbfcbc, "UV_IV_CIPHERS=AES-128-GCM\nIV_BAR=7",
+                                      "BF-CBC", &gc);
+
+    assert_non_null(best_cipher);
+    assert_string_equal(best_cipher, "BF-CBC");
+
 
     best_cipher = ncp_get_best_cipher(serverlist, "IV_NCP=1\nIV_BAR=7", "AES-128-GCM", &gc);
 


_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
