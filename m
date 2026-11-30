Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C9BC606A320
	for <openvpn-devel@archiver.kernel.org>; Mon, 30 Nov 2026 15:26:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=AR6LdfTb;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=YNavHatz;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=I8sTE6mL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=2jZH2u6rsD7O6QK41pGtvpX266t0KKPN8CkoEQwjTuI=; b=AR6LdfTbtkp00U
	YQUwqx/PQZP8j1PgQvRxf2vvykveda0d+4I2sz/IB28VD7sxVAExGHQFMmacgj2ihY/N3Tiag/VYc
	0Uxdorb+vmOFovKDS9/gqo6renFVboqGQFTRDkMYE1sqJhLm0IIHO7NA6M1gxWnMNPZah/JwTonwH
	zqY=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xY3Gu-0000000065n-1qzo;
	Mon, 30 Nov 2026 15:26:28 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@blue4.greenie.muc.de>)
 id 1xY3Gt-0000000065g-1rtV for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 15:26:27 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=xFDWZtdpBbaDB6vRkX1S+QO081IHJVXQkxFckomjKZI=; b=YNavHatzntSqDpw+g7GBwaE0Lf
 EYnhwm3YrSlrUnCuOgPtW+6umg5tooPmzXXXggha4OMMwuizEnn//ZdVW3C9KEKSIEopEhgzc/H1j
 5Z/Eyynjcb01LAwpUga+sYMQh25scQ3FTY/Pj8Q2DxDdleQmmegp9OsiD4FZ4h1knByc=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=xFDWZtdpBbaDB6vRkX1S+QO081IHJVXQkxFckomjKZI=; b=I8sTE6mLQ1zIZpOt8mgDvTOd2w
 FoaLw11rAKuLqsa4Bpe4mbd75KSxNoUqQ6jnCtapeuNPwqNxPmxs4brOUDwdKaJ8fulRs3FvG1zt4
 oLYkcAfaUmeJsjqg/4H0MD73Ck252iH/rz1hBrDfWXDZiKymixyWwLMjv8K762+8hs5Y=;
Received: from [193.149.48.129] (helo=blue.greenie.muc.de)
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xY3Gr-000000007Sq-2M8C for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 15:26:27 +0000
Received: from blue.greenie.muc.de (localhost [127.0.0.1])
 by blue.greenie.muc.de (8.18.1/8.18.1) with ESMTP id 6AUFQIWW017541
 for <openvpn-devel@lists.sourceforge.net>; Mon, 30 Nov 2026 16:26:18 +0100
Received: (from gert@localhost)
 by blue.greenie.muc.de (8.18.2/8.18.1/Submit) id 6AUFQIxT017540
 for openvpn-devel@lists.sourceforge.net; Mon, 30 Nov 2026 16:26:18 +0100
From: Gert Doering <gert@greenie.muc.de>
To: openvpn-devel@lists.sourceforge.net
Date: Mon, 30 Nov 2026 16:26:10 +0100
Message-ID: <20261130152618.17524-1-gert@greenie.muc.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <gerrit.1795964195000.I459bcd0193347698b274b0d79b8f187289d4589b@gerrit.openvpn.net>
References: <gerrit.1795964195000.I459bcd0193347698b274b0d79b8f187289d4589b@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 1.3 (+)
X-Headers-End: 1xY3Gr-000000007Sq-2M8C
Subject: [Openvpn-devel] [PATCH v2] mroute: remove leftovers of the PF
 removal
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Razvan Cojocaru <razvanc@mailbox.org>

Commit 1308ccec ("Remove support for PF (Packet Filter)") removed the
last users of the MROUTE_SEC_* flags, the code setting MR_ARP and all
callers passing MAPF_SHOW_ARP. Drop them and the "ARP/" branch in
mroute_addr_print_ex() that could no longer be reached, and renumber
the remaining flags to close the gaps.

Change-Id: I459bcd0193347698b274b0d79b8f187289d4589b
Signed-off-by: Razvan Cojocaru <razvanc@mailbox.org>
Acked-by: Frank Lichtenheld <frank@lichtenheld.com>
Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2369
---

This change was reviewed on Gerrit and approved by at least one
developer. I request to merge it to master.

Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2369
This mail reflects revision 2 of this Change.

Acked-by according to Gerrit (reflected above):
Frank Lichtenheld <frank@lichtenheld.com>

        
diff --git a/src/openvpn/mroute.c b/src/openvpn/mroute.c
index 261d25a..f102071 100644
--- a/src/openvpn/mroute.c
+++ b/src/openvpn/mroute.c
@@ -392,10 +392,6 @@
 
             case MR_ADDR_IPV4:
             {
-                if ((flags & MAPF_SHOW_ARP) && (maddr.type & MR_ARP))
-                {
-                    buf_printf(&out, "ARP/");
-                }
                 if (maddr.type & MR_WITH_PROTO)
                 {
                     buf_printf(&out, "%s:", proto2ascii(maddr.proto, AF_INET, false));
diff --git a/src/openvpn/mroute.h b/src/openvpn/mroute.h
index 9d61b22..bccfed5 100644
--- a/src/openvpn/mroute.h
+++ b/src/openvpn/mroute.h
@@ -40,13 +40,6 @@
 #define MROUTE_EXTRACT_MCAST     (1 << 2)
 #define MROUTE_EXTRACT_IGMP      (1 << 3)
 
-#define MROUTE_SEC_EXTRACT_SUCCEEDED (1 << (0 + MROUTE_SEC_SHIFT))
-#define MROUTE_SEC_EXTRACT_BCAST     (1 << (1 + MROUTE_SEC_SHIFT))
-#define MROUTE_SEC_EXTRACT_MCAST     (1 << (2 + MROUTE_SEC_SHIFT))
-#define MROUTE_SEC_EXTRACT_IGMP      (1 << (3 + MROUTE_SEC_SHIFT))
-
-#define MROUTE_SEC_SHIFT 4
-
 /*
  * Choose the largest address possible with
  * any of our supported types, which is IPv6
@@ -69,14 +62,11 @@
 /* Address type mask indicating that netbits is part of address */
 #define MR_WITH_NETBITS 8
 
-/* Indicates than IPv4 addr was extracted from ARP packet */
-#define MR_ARP 16
-
 /* Address type mask indicating that proto # is part of address */
-#define MR_WITH_PROTO 32
+#define MR_WITH_PROTO 16
 
 /* MRoute is an on link/scope address needed for DCO on Unix platforms */
-#define MR_ONLINK_DCO_ADDR 64
+#define MR_ONLINK_DCO_ADDR 32
 
 struct mroute_addr
 {
@@ -154,8 +144,7 @@
 
 #define MAPF_SUBNET            (1 << 0)
 #define MAPF_IA_EMPTY_IF_UNDEF (1 << 1)
-#define MAPF_SHOW_ARP          (1 << 2)
-#define MAPF_SHOW_FAMILY       (1 << 3)
+#define MAPF_SHOW_FAMILY       (1 << 2)
 const char *mroute_addr_print_ex(const struct mroute_addr *ma, const unsigned int flags,
                                  struct gc_arena *gc);
 


_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
