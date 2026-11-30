Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E43E4606A31C
	for <openvpn-devel@archiver.kernel.org>; Mon, 30 Nov 2026 17:37:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=XQJSfJ1j;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=LFBGILzS;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=bGi96Oh9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=nAbwELrKbn/42wsWc0QilzIlycPoL9kpYLUYYASVRh8=; b=XQJSfJ1jDLV/ig
	0mKJRRyxIuuTcTxfHIz9254YU3X+sCgfN+ggTWQhN+MtJ3ZZSg0zXYFZla38nn2neKt8RvNaP1I7X
	EEk3ponDOylSLDucDbDv44ccAwJYUcAGi/cQUbmwjFgrNWp0sLZPsxGoE6PZX2MLC8h6+GWUwuJ2I
	77A=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xY5JH-0000000081K-0dev;
	Mon, 30 Nov 2026 17:37:03 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@blue4.greenie.muc.de>)
 id 1xY5JF-00000000819-1Vba for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 17:37:01 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=6Pi6PfAF6At4NuOtFZNeMAJ0qJ1sPFaP9aG/daNhYh4=; b=LFBGILzSm3Vk8cfd6QYwBm8Otr
 KcqZTE4fHkfE+rIP1CJQDGH6gZQwjIqUQcqBtN1oRa1zvMqg8lkW68/OQk0zcqIAHr0Mzz9z7ahcz
 8zOnhD87IipAqh4yBJDYTmTlFxN2Q4qpSxWCksXW4rTNsnpB3VxYSsybVm5m+tUQs0cs=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=6Pi6PfAF6At4NuOtFZNeMAJ0qJ1sPFaP9aG/daNhYh4=; b=bGi96Oh9HfCnsECwtiN1u9HFRx
 mKkMPAVidmxL4tcJGsGEPHRTyU3WL5RLwL7S5cCyn+cMv1gLMKDZjiJui/Ddh5LlETIHOfScOEk57
 h1JvbJCez6sBVFOIdysR2uxsQ24he62wiad6QiIjogr82H1A4lEnRHxrlPuoB+YFQcew=;
Received: from [193.149.48.129] (helo=blue.greenie.muc.de)
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xY5JD-0000000032A-2zMp for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 17:37:01 +0000
Received: from blue.greenie.muc.de (localhost [127.0.0.1])
 by blue.greenie.muc.de (8.18.1/8.18.1) with ESMTP id 6AUHaq2M030902
 for <openvpn-devel@lists.sourceforge.net>; Mon, 30 Nov 2026 18:36:52 +0100
Received: (from gert@localhost)
 by blue.greenie.muc.de (8.18.2/8.18.1/Submit) id 6AUHaq87030901
 for openvpn-devel@lists.sourceforge.net; Mon, 30 Nov 2026 18:36:52 +0100
From: Gert Doering <gert@greenie.muc.de>
To: openvpn-devel@lists.sourceforge.net
Date: Mon, 30 Nov 2026 18:36:46 +0100
Message-ID: <20261130173652.30889-1-gert@greenie.muc.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <gerrit.1796058651000.I86381c949009cf6195255509bd3a9130cfe715ba@gerrit.openvpn.net>
References: <gerrit.1796058651000.I86381c949009cf6195255509bd3a9130cfe715ba@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 1.3 (+)
X-Headers-End: 1xY5JD-0000000032A-2zMp
Subject: [Openvpn-devel] [PATCH v1] vlan: Avoid sign conversion warnings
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

From: Frank Lichtenheld <frank@lichtenheld.com>

Since vid is limited by OPENVPN_8021Q_MASK_VID these
casts are always safe. They are required since we
use -1 for error reporting.

Change-Id: I86381c949009cf6195255509bd3a9130cfe715ba
Signed-off-by: Frank Lichtenheld <frank@lichtenheld.com>
Acked-by: Razvan Cojocaru <razvanc@mailbox.org>
Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2378
---

This change was reviewed on Gerrit and approved by at least one
developer. I request to merge it to master.

Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2378
This mail reflects revision 1 of this Change.

Acked-by according to Gerrit (reflected above):
Razvan Cojocaru <razvanc@mailbox.org>

        
diff --git a/src/openvpn/vlan.c b/src/openvpn/vlan.c
index d44dac1..02a9bbe 100644
--- a/src/openvpn/vlan.c
+++ b/src/openvpn/vlan.c
@@ -56,11 +56,6 @@
         (hdr->pcp_cfi_vid & ~OPENVPN_8021Q_MASK_VID) | (htons(vid) & OPENVPN_8021Q_MASK_VID);
 }
 
-#if defined(__GNUC__) || defined(__clang__)
-#pragma GCC diagnostic push
-#pragma GCC diagnostic ignored "-Wsign-conversion"
-#endif
-
 /*
  * vlan_decapsulate - remove 802.1q header and return VID
  *
@@ -110,7 +105,7 @@
         msg(D_VLAN_DEBUG, "assuming pvid for frame without vlan-tag, pvid: %u (proto/len 0x%04x)",
             c->options.vlan_pvid, ntohs(ethhdr->proto));
 
-        return c->options.vlan_pvid;
+        return (int16_t)c->options.vlan_pvid;
     }
 
     /* tagged frame */
@@ -145,7 +140,7 @@
             if (vid == 0)
             {
                 /* return the global VID for priority-tagged frames */
-                return c->options.vlan_pvid;
+                return (int16_t)c->options.vlan_pvid;
             }
 
             /* here we have a proper VLAN tagged frame: perform decapsulation
@@ -167,7 +162,7 @@
             /* restore the inner protocol value */
             ethhdr->proto = proto;
 
-            return vid;
+            return (int16_t)vid;
     }
 
 drop:
@@ -175,10 +170,6 @@
     return -1;
 }
 
-#if defined(__GNUC__) || defined(__clang__)
-#pragma GCC diagnostic pop
-#endif
-
 /*
  * vlan_encapsulate - add 802.1q header and set the context related VID
  *


_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
