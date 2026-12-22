Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F92A606A685
	for <openvpn-devel@archiver.kernel.org>; Tue, 22 Dec 2026 17:04:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=cnvEbteH;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Oz9e1nPd;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=bdhTYIZK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=0iEMcaabbInbdy57pDGM4BZfj6edo1wpWJB22HEfKdU=; b=cnvEbteH/lSohT
	GAsJYbjMipDs77LrCCIMjAqEcRzLMp+rTNOz9wurjBDpGP9iyvrn0KNVP+yohBu5/S06ubv//12id
	9SNmzjLTSHWb8FdZWwTX/Yr7v/cVhXH0ne8Z5sy6bWzZvWnkGgdY5pBeFU8KH/T/ECdfcuZ0/ejg2
	tIc=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xg3Hc-000000000MQ-1oWh;
	Tue, 22 Dec 2026 17:04:16 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@blue4.greenie.muc.de>)
 id 1xg3Ha-000000000MI-12On for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 17:04:14 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=KqAbm1kGUCIVhmG8WGeM3rq3EE3AlIDQ+v5ITQSkdAQ=; b=Oz9e1nPdMvJOErLy8g1CfiCuRu
 c4gGEEuHQmS3fKDOtnk9Rgbmhl9vHxRz/+1oRQaMdJWYJpRViI33A14gqzNAm1eEmRCqLhapv7dce
 NDhh1dJOLTamyBYDR9SQ/i/bjuIrHapPi56Y0DCpz4zDlrmRSsT1gVDZO/uSa8F0sYnM=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=KqAbm1kGUCIVhmG8WGeM3rq3EE3AlIDQ+v5ITQSkdAQ=; b=bdhTYIZKsKwdIrAVyaY3sAsI3Z
 LQMBwa1PJKw7uyvEq8968U6DKuDRsZeVT7K8J5wR83xwDa+LEhaLx/2om10EgJy/mrtl7ktElggYH
 HO1me7FAhviTYrrWpZ6ID7LTesB50Yqu0u0n9LEOyrYW4cOv2lDGrvUmWexxpgHaKWLc=;
Received: from [193.149.48.129] (helo=blue.greenie.muc.de)
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xg3HY-0000000078e-2PEL for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 17:04:14 +0000
Received: from blue.greenie.muc.de (localhost [127.0.0.1])
 by blue.greenie.muc.de (8.18.1/8.18.1) with ESMTP id 6BMH45Oo028473
 for <openvpn-devel@lists.sourceforge.net>; Tue, 22 Dec 2026 18:04:05 +0100
Received: (from gert@localhost)
 by blue.greenie.muc.de (8.18.2/8.18.1/Submit) id 6BMH45Rp028472
 for openvpn-devel@lists.sourceforge.net; Tue, 22 Dec 2026 18:04:05 +0100
From: Gert Doering <gert@greenie.muc.de>
To: openvpn-devel@lists.sourceforge.net
Date: Tue, 22 Dec 2026 18:02:46 +0100
Message-ID: <20261222170403.28277-1-gert@greenie.muc.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <gerrit.1797874601000.I9fd98200430d5f3ab006a51d38704a4191983d87@gerrit.openvpn.net>
References: <gerrit.1797874601000.I9fd98200430d5f3ab006a51d38704a4191983d87@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 1.3 (+)
X-Headers-End: 1xg3HY-0000000078e-2PEL
Subject: [Openvpn-devel] [PATCH v2] pool: Fix sign conversion warnings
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

From: Frank Lichtenheld <frank@lichtenheld.com>

Mostly requires casting, but try to simplify the
code as well.

Also resolves some cppcheck shiftTooManyBitsSigned
warnings.

Change-Id: I9fd98200430d5f3ab006a51d38704a4191983d87
Signed-off-by: Frank Lichtenheld <frank@lichtenheld.com>
Acked-by: Gert Doering <gert@greenie.muc.de>
Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2457
---

This change was reviewed on Gerrit and approved by at least one
developer. I request to merge it to master.

Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2457
This mail reflects revision 2 of this Change.

Acked-by according to Gerrit (reflected above):
Gert Doering <gert@greenie.muc.de>

        
diff --git a/src/openvpn/pool.c b/src/openvpn/pool.c
index e4fc082..6f7cbb0 100644
--- a/src/openvpn/pool.c
+++ b/src/openvpn/pool.c
@@ -151,11 +151,6 @@
     return ret;
 }
 
-#if defined(__GNUC__) || defined(__clang__)
-#pragma GCC diagnostic push
-#pragma GCC diagnostic ignored "-Wsign-conversion"
-#endif
-
 struct ifconfig_pool *
 ifconfig_pool_init(const bool ipv4_pool, enum pool_type type, in_addr_t start, in_addr_t end,
                    const bool duplicate_cn, const bool ipv6_pool, const struct in6_addr ipv6_base,
@@ -179,12 +174,12 @@
         {
             case IFCONFIG_POOL_30NET:
                 pool->ipv4.base = start & ~3u;
-                pool_ipv4_size = (((end | 3) + 1) - pool->ipv4.base) >> 2;
+                pool_ipv4_size = (int)((((end | 3) + 1) - pool->ipv4.base) >> 2);
                 break;
 
             case IFCONFIG_POOL_INDIV:
                 pool->ipv4.base = start;
-                pool_ipv4_size = end - start + 1;
+                pool_ipv4_size = (int)(end - start + 1);
                 break;
 
             default:
@@ -212,10 +207,11 @@
          * integer form
          */
         uint32_t base = in6_addr_low32(&ipv6_base);
+        int used_bits = 128 - ipv6_netbits;
         /* some bits of the last 4 bytes may still be part of the network
          * portion of the address, therefore we need to set them to 0
          */
-        if ((128 - ipv6_netbits) < 32)
+        if (used_bits < 32)
         {
             /* extract only the bits that are really part of the host portion of
              * the address.
@@ -224,7 +220,7 @@
              * the following operation first computes mask=0x3fffff and then
              * uses mask to extract the wanted bits from base
              */
-            uint32_t mask = (1 << (128 - ipv6_netbits)) - 1;
+            uint32_t mask = (1u << used_bits) - 1;
             base &= mask;
         }
 
@@ -248,7 +244,7 @@
         }
 
         pool_ipv6_size =
-            ipv6_netbits >= 112 ? (1 << (128 - ipv6_netbits)) - base : IFCONFIG_POOL_MAX;
+            used_bits <= 16 ? (int)((1u << used_bits) - base) : IFCONFIG_POOL_MAX;
 
         if (pool_ipv6_size < 2)
         {
@@ -289,8 +285,7 @@
     }
 
     ASSERT(pool->size > 0);
-
-    ALLOC_ARRAY_CLEAR(pool->list, struct ifconfig_pool_entry, pool->size);
+    ALLOC_ARRAY_CLEAR(pool->list, struct ifconfig_pool_entry, (size_t)pool->size);
 
     gc_free(&gc);
     return pool;
@@ -374,38 +369,38 @@
 static ifconfig_pool_handle
 ifconfig_pool_ip_base_to_handle(const struct ifconfig_pool *pool, const in_addr_t addr)
 {
-    ifconfig_pool_handle ret = -1;
+    ifconfig_pool_handle ret;
+
+    if (addr < pool->ipv4.base)
+    {
+        return -1;
+    }
+    ifconfig_pool_handle diff = (ifconfig_pool_handle)(addr - pool->ipv4.base);
 
     switch (pool->ipv4.type)
     {
         case IFCONFIG_POOL_30NET:
-        {
-            ret = (addr - pool->ipv4.base) >> 2;
+            ret = diff >> 2;
             break;
-        }
 
         case IFCONFIG_POOL_INDIV:
-        {
-            ret = (addr - pool->ipv4.base);
+            ret = diff;
             break;
-        }
 
         default:
             ASSERT(0);
     }
 
-    if (ret < 0 || ret >= pool->size)
+    if (ret >= pool->size)
     {
-        ret = -1;
+        return -1;
     }
-
     return ret;
 }
 
 static ifconfig_pool_handle
 ifconfig_pool_ipv6_base_to_handle(const struct ifconfig_pool *pool, const struct in6_addr *in_addr)
 {
-    ifconfig_pool_handle ret;
     uint32_t base, addr;
 
     /* IPv6 pool is always IFCONFIG_POOL_INDIV.
@@ -425,13 +420,17 @@
     base = in6_addr_low32(&pool->ipv6.base);
     addr = in6_addr_low32(in_addr);
 
-    ret = addr - base;
-    if (ret < 0 || ret >= pool->size)
+    if (addr < base)
     {
-        ret = -1;
+        return -1;
+    }
+    ifconfig_pool_handle diff = (ifconfig_pool_handle)(addr - base);
+    if (diff >= pool->size)
+    {
+        return -1;
     }
 
-    return ret;
+    return diff;
 }
 
 static in_addr_t
@@ -445,13 +444,13 @@
         {
             case IFCONFIG_POOL_30NET:
             {
-                ret = pool->ipv4.base + (hand << 2);
+                ret = pool->ipv4.base + ((in_addr_t)hand << 2);
                 break;
             }
 
             case IFCONFIG_POOL_INDIV:
             {
-                ret = pool->ipv4.base + hand;
+                ret = pool->ipv4.base + (in_addr_t)hand;
                 break;
             }
 
@@ -471,7 +470,7 @@
     /* IPv6 pools are always INDIV (--linear) */
     if (pool->ipv6.enabled && hand >= 0 && hand < pool->size)
     {
-        ret = add_in6_addr(pool->ipv6.base, hand);
+        ret = add_in6_addr(pool->ipv6.base, (uint32_t)hand);
     }
     return ret;
 }
@@ -712,10 +711,6 @@
     }
 }
 
-#if defined(__GNUC__) || defined(__clang__)
-#pragma GCC diagnostic pop
-#endif
-
 void
 ifconfig_pool_write(struct ifconfig_pool_persist *persist, const struct ifconfig_pool *pool)
 {


_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
