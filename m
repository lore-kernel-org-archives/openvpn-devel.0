Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A6A8606A338
	for <openvpn-devel@archiver.kernel.org>; Sat, 12 Dec 2026 21:24:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=jk47i/0+;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=AZpNi1rq;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=DpKm0+IG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=RTNdl2WU+cVJQpBCIFbC6gyEk+6oUtj0AXoZlzF2r/M=; b=jk47i/0+q6RgkT
	C4od31zy9/3h1TUPmbpo+qL9BgjzqdqV79RpO8TwXKnQrnM9JkBFealChq/GFr7dPE5CpvevvyQh4
	B9fob7Cq30hCBVQl6lJuaAVPEmyXAnyxoP+55Rp8NUekDeJbsysLn/NmFJr9P8YvlnaKYZjycDH2K
	uq0=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xcUZQ-0000000028z-0LrW;
	Sat, 12 Dec 2026 21:23:56 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@blue4.greenie.muc.de>)
 id 1xcUZC-0000000028k-1QPj for openvpn-devel@lists.sourceforge.net;
 Sat, 12 Dec 2026 21:23:42 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=2Cj6QDjeMiJxLeXIs2VDnu2T5sR7WvjrXW1EcOxEkO4=; b=AZpNi1rqIEMfxcDHmVs0EcBnG7
 XHRZb9wVgC/AEtJlbcM4MiwmEg/Y8cjA95qAJK2Qn/9buDoPX+wte3Zoq+q4DQRUSBu0BJt8ObVw8
 Bqn6JUkf3ouIi1P8To30tyZ03vn98y3h/XMgS00dGKeW109QxwGp3rVU4izQpMqG1IRo=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=2Cj6QDjeMiJxLeXIs2VDnu2T5sR7WvjrXW1EcOxEkO4=; b=DpKm0+IGvRR4/6nDtDOkk+yhv6
 W64R/xbBnFPNkhpDt7gaobpIR8zpZjYdyliQDATHtesr8RGaARibefT1MlnJzz8Eexrh5zVmX/lLK
 VUMgHXdbgvU7zcrRnnATebhpNFd2UAZPTR8zFKUyncBp+bNHuEF8LBuThf/gAmBSmbj4=;
Received: from [193.149.48.129] (helo=blue.greenie.muc.de)
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xcUZB-000000002hR-01FJ for openvpn-devel@lists.sourceforge.net;
 Sat, 12 Dec 2026 21:23:42 +0000
Received: from blue.greenie.muc.de (localhost [127.0.0.1])
 by blue.greenie.muc.de (8.18.1/8.18.1) with ESMTP id 6BCLNXJS003747
 for <openvpn-devel@lists.sourceforge.net>; Sat, 12 Dec 2026 22:23:33 +0100
Received: (from gert@localhost)
 by blue.greenie.muc.de (8.18.2/8.18.1/Submit) id 6BCLNXfO003746
 for openvpn-devel@lists.sourceforge.net; Sat, 12 Dec 2026 22:23:33 +0100
From: Gert Doering <gert@greenie.muc.de>
To: openvpn-devel@lists.sourceforge.net
Date: Sat, 12 Dec 2026 22:23:27 +0100
Message-ID: <20261212212333.3730-1-gert@greenie.muc.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <gerrit.1797004363000.I4f8dda31e3e4cfd7ca8895e0771e6c3d0af4e7fe@gerrit.openvpn.net>
References: <gerrit.1797004363000.I4f8dda31e3e4cfd7ca8895e0771e6c3d0af4e7fe@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 1.3 (+)
X-Headers-End: 1xcUZB-000000002hR-01FJ
Subject: [Openvpn-devel] [PATCH v2] buffer: Switch buf_parse param size to
 size_t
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Frank Lichtenheld <frank@lichtenheld.com>

Most callers already used it that way, switch the
few remaining ones over.

Change-Id: I4f8dda31e3e4cfd7ca8895e0771e6c3d0af4e7fe
Signed-off-by: Frank Lichtenheld <frank@lichtenheld.com>
Acked-by: Razvan Cojocaru <razvanc@mailbox.org>
Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2421
---

This change was reviewed on Gerrit and approved by at least one
developer. I request to merge it to master.

Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2421
This mail reflects revision 2 of this Change.

Acked-by according to Gerrit (reflected above):
Razvan Cojocaru <razvanc@mailbox.org>

        
diff --git a/src/openvpn/buffer.c b/src/openvpn/buffer.c
index c33a987..126de0c 100644
--- a/src/openvpn/buffer.c
+++ b/src/openvpn/buffer.c
@@ -780,10 +780,10 @@
  */
 
 bool
-buf_parse(struct buffer *buf, const int delim, char *line, const int size)
+buf_parse(struct buffer *buf, const int delim, char *line, const size_t size)
 {
     bool eol = false;
-    int n = 0;
+    size_t n = 0;
     int c;
 
     ASSERT(size > 0);
diff --git a/src/openvpn/buffer.h b/src/openvpn/buffer.h
index 32b49d3..09ef677 100644
--- a/src/openvpn/buffer.h
+++ b/src/openvpn/buffer.h
@@ -913,7 +913,7 @@
  *         extracted; true otherwise (including when a delimiter was found
  *         or \c line was truncated).
  */
-bool buf_parse(struct buffer *buf, const int delim, char *line, const int size);
+bool buf_parse(struct buffer *buf, const int delim, char *line, const size_t size);
 
 /** @name Hex Dump
  *  @brief Output a binary buffer to a hex string and return it.
diff --git a/src/openvpn/misc.c b/src/openvpn/misc.c
index 9a307a2..3986a31 100644
--- a/src/openvpn/misc.c
+++ b/src/openvpn/misc.c
@@ -133,7 +133,7 @@
         return NULL;
     }
 
-    const int work_len = (int)len + 1;
+    const size_t work_len = len + 1;
     char *work = (char *)gc_malloc(work_len, false, gc);
 
     struct buffer b;
diff --git a/src/openvpn/options_parse.c b/src/openvpn/options_parse.c
index 0a5eae5..404f914 100644
--- a/src/openvpn/options_parse.c
+++ b/src/openvpn/options_parse.c
@@ -234,17 +234,13 @@
     } u;
 };
 
-#if defined(__GNUC__) || defined(__clang__)
-#pragma GCC diagnostic push
-#pragma GCC diagnostic ignored "-Wsign-conversion"
-#endif
-
 static bool
-in_src_get(const struct in_src *is, char *line, const int size)
+in_src_get(const struct in_src *is, char *line, const size_t size)
 {
     if (is->type == IS_TYPE_FP)
     {
-        return BOOL_CAST(fgets(line, size, is->u.fp));
+        ASSERT(size <= INT_MAX);
+        return BOOL_CAST(fgets(line, (int)size, is->u.fp));
     }
     else if (is->type == IS_TYPE_BUF)
     {
@@ -284,7 +280,7 @@
         if (!buf_safe(&buf, strlen(line) + 1))
         {
             /* Increase buffer size */
-            struct buffer buf2 = alloc_buf(buf.capacity * 2);
+            struct buffer buf2 = alloc_buf(buf_forward_capacity_total(&buf) * 2);
             ASSERT(buf_copy(&buf2, &buf));
             buf_clear(&buf);
             free_buf(&buf);
@@ -303,10 +299,6 @@
     return ret;
 }
 
-#if defined(__GNUC__) || defined(__clang__)
-#pragma GCC diagnostic pop
-#endif
-
 static int
 check_inline_file(const struct in_src *is, char *p[], struct gc_arena *gc)
 {
diff --git a/src/openvpn/pool.c b/src/openvpn/pool.c
index eafd553..9ee7601 100644
--- a/src/openvpn/pool.c
+++ b/src/openvpn/pool.c
@@ -589,7 +589,7 @@
 void
 ifconfig_pool_read(struct ifconfig_pool_persist *persist, struct ifconfig_pool *pool)
 {
-    const int buf_size = 128;
+    const size_t buf_size = 128;
 
     update_time();
 


_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
