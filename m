Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93ED6606A31D
	for <openvpn-devel@archiver.kernel.org>; Wed, 16 Dec 2026 07:03:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=LdyttTXA;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=CrXKwAlz;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=iV0Dcp7W
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=aUvFHlGKNYYQwZ0FpoNHQftyrrKl4WAZbgPnT/xi11M=; b=LdyttTXAtm/IWI
	F+RFItWH9l2oPQU4h5fVmbhMBnTpYinUWrc8CLbeUXmkdH6PFLxaYsSVhtmZ8/Z68eEZ4jyNbcdG2
	SwfFO54gB6z+OT38TRD4iDN/T6GIe63lilxAHqKqZup4I+VjrtqFCQxp9Vd0T/4WotyOZQbLFctO0
	DR4=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xdj3A-000000007xG-3Rbw;
	Wed, 16 Dec 2026 07:03:44 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@blue4.greenie.muc.de>)
 id 1xdj39-000000007x9-3d7i for openvpn-devel@lists.sourceforge.net;
 Wed, 16 Dec 2026 07:03:43 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=gTiPYJxN2QmiFcYWZd2NJpSt9nEaxBcSA4bZUi6XMlg=; b=CrXKwAlzPGEXu+MxhhI3NiSWuh
 Cvt0Q6n6R+64OtDApQYZ+wuSitiJWFRw/lgG8KVks0CORanRQxFvgsnxxnRnxRe3vJ5lzJEV4Rt/R
 s4n+rQkoOhns20QXJkZVPIxPzi+b3i0V3LRgZlz+JqOlGmnn5DRUh00OocA2tDAGmPSs=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=gTiPYJxN2QmiFcYWZd2NJpSt9nEaxBcSA4bZUi6XMlg=; b=iV0Dcp7W4k+qbv93FsM9mXAZAo
 ncmyEA1SzOchY4ua0p1/18SqR646CfkE1sP9lzaA77CWs5OA2P3AzvqPRsSkgFgiLV2bOTBMkcLE8
 vbusccoEBC1Lk98cwbQA1od7WdtnJzMek4lQnN7TNteZdzxyIeqkG3IvVj25Uprp1Y/E=;
Received: from [193.149.48.129] (helo=blue.greenie.muc.de)
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xdj38-000000002gy-3ypv for openvpn-devel@lists.sourceforge.net;
 Wed, 16 Dec 2026 07:03:43 +0000
Received: from blue.greenie.muc.de (localhost [127.0.0.1])
 by blue.greenie.muc.de (8.18.1/8.18.1) with ESMTP id 6BG73aUO013094
 for <openvpn-devel@lists.sourceforge.net>; Wed, 16 Dec 2026 08:03:36 +0100
Received: (from gert@localhost)
 by blue.greenie.muc.de (8.18.2/8.18.1/Submit) id 6BG73axK013093
 for openvpn-devel@lists.sourceforge.net; Wed, 16 Dec 2026 08:03:36 +0100
From: Gert Doering <gert@greenie.muc.de>
To: openvpn-devel@lists.sourceforge.net
Date: Wed, 16 Dec 2026 08:03:30 +0100
Message-ID: <20261216070335.13068-1-gert@greenie.muc.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <gerrit.1797372395000.I33575c7918c07d717abc152b5b2bab583a31781a@gerrit.openvpn.net>
References: <gerrit.1797372395000.I33575c7918c07d717abc152b5b2bab583a31781a@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 1.3 (+)
X-Headers-End: 1xdj38-000000002gy-3ypv
Subject: [Openvpn-devel] [PATCH v1] options_show: Fix a sign-conversion
 warning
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
X-Spam-Status: No, score=-18.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Frank Lichtenheld <frank@lichtenheld.com>

Trivial one.

Change-Id: I33575c7918c07d717abc152b5b2bab583a31781a
Signed-off-by: Frank Lichtenheld <frank@lichtenheld.com>
Acked-by: Razvan Cojocaru <razvanc@mailbox.org>
Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2440
---

This change was reviewed on Gerrit and approved by at least one
developer. I request to merge it to master.

Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2440
This mail reflects revision 1 of this Change.

Acked-by according to Gerrit (reflected above):
Razvan Cojocaru <razvanc@mailbox.org>

        
diff --git a/src/openvpn/options_show.c b/src/openvpn/options_show.c
index af9321d..0296fc7 100644
--- a/src/openvpn/options_show.c
+++ b/src/openvpn/options_show.c
@@ -341,11 +341,6 @@
     }
 }
 
-#if defined(__GNUC__) || defined(__clang__)
-#pragma GCC diagnostic push
-#pragma GCC diagnostic ignored "-Wsign-conversion"
-#endif
-
 void
 show_settings(const struct options *o)
 {
@@ -560,7 +555,7 @@
         SHOW_INT(verify_hash_depth);
         struct gc_arena gc = gc_new();
         const struct verify_hash_list *hl = o->verify_hash;
-        int digest_len =
+        const size_t digest_len =
             (o->verify_hash_algo == MD_SHA1) ? SHA_DIGEST_LENGTH : SHA256_DIGEST_LENGTH;
         while (hl)
         {
@@ -633,8 +628,4 @@
 #endif
 }
 
-#if defined(__GNUC__) || defined(__clang__)
-#pragma GCC diagnostic pop
-#endif
-
 #endif /* ifndef ENABLE_SMALL */


_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
