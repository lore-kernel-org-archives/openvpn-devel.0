Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C43D606A31C
	for <openvpn-devel@archiver.kernel.org>; Sun, 29 Nov 2026 17:16:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Kjni1jQW;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=gpooTplW;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=XNSt6CaZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=bwyrDjqfxLtp5QJOfd67LD1xJJxK0vNddpFnhqR1l3k=; b=Kjni1jQW1wK0Rj
	Ly/lN4F048qD7TTNk2C+FBarPPcRkEDLTrkrWBawT+DVZdQxuJpDapDQm3lxhLp5vx+1Dphdbjeif
	vQI8ETobQknzpCwB5ZfbKxcPU7sxpkq80lUjDYiypwK6JVyvIu6IT3KSGeyUJk1zSaQBpYqrIbpDz
	NDQ=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xXiVu-000000002Yf-35vU;
	Sun, 29 Nov 2026 17:16:34 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@blue4.greenie.muc.de>)
 id 1xXiVt-000000002YP-1tl4 for openvpn-devel@lists.sourceforge.net;
 Sun, 29 Nov 2026 17:16:33 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=iSpRe6IgFzq8puksb3UdiDtAyTgzs6OPMFJTC897qmk=; b=gpooTplWKKSzWITj8rDH/bL9N0
 Vqp3bOIVbiCPqauLrzLE3R7+nW2xLqo+hl2KlBDSEX99LZjqmUfc2YAJZ+YBc0P/z6uoh4kl/l5og
 XvJGk7cupN1X7u20ylCHkccKGvHnMU2+obGIXMyrdWNEfIzQcfVMzFf4QP1LLqW2AKew=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=iSpRe6IgFzq8puksb3UdiDtAyTgzs6OPMFJTC897qmk=; b=XNSt6CaZ/TFO5TV195ESw7BgN8
 czf+tnf5nvDnNqyGze/itTBTzIcLeamcaGlEGJnxp3CAUU6uFCKenZ+69BMU2C8G3SOjYM2i4pk9J
 ziC70L8BR45EHqGkYWOXi3MsP9rBPfBvpZyCQ8UNOzEGv2G/pEO3+MpOfxGZIx5uVjeY=;
Received: from [193.149.48.129] (helo=blue.greenie.muc.de)
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xXiVs-000000003x8-0adS for openvpn-devel@lists.sourceforge.net;
 Sun, 29 Nov 2026 17:16:33 +0000
Received: from blue.greenie.muc.de (localhost [127.0.0.1])
 by blue.greenie.muc.de (8.18.1/8.18.1) with ESMTP id 6ATHGP8N015662
 for <openvpn-devel@lists.sourceforge.net>; Sun, 29 Nov 2026 18:16:25 +0100
Received: (from gert@localhost)
 by blue.greenie.muc.de (8.18.2/8.18.1/Submit) id 6ATHGPfH015661
 for openvpn-devel@lists.sourceforge.net; Sun, 29 Nov 2026 18:16:25 +0100
From: Gert Doering <gert@greenie.muc.de>
To: openvpn-devel@lists.sourceforge.net
Date: Sun, 29 Nov 2026 18:16:19 +0100
Message-ID: <20261129171625.15648-1-gert@greenie.muc.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <gerrit.1794904611000.Ibd316e5c3e6a0fb600ec4817aa079554464fd942@gerrit.openvpn.net>
References: <gerrit.1794904611000.Ibd316e5c3e6a0fb600ec4817aa079554464fd942@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 1.3 (+)
X-Headers-End: 1xXiVs-000000003x8-0adS
Subject: [Openvpn-devel] [PATCH v2] clinat: locate the TCP/UDP header via
 the IP header length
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

client_nat_transform() adjusted the TCP/UDP checksum at a fixed offset
of 20 bytes. With IP options this rewrote the UDP destination port or
the TCP data offset and flags instead, and for non-first fragments it
modified payload bytes. Use the header length from the IP header and
skip the transport checksum for non-first fragments, as mss_fixup_ipv4()
does.

Change-Id: Ibd316e5c3e6a0fb600ec4817aa079554464fd942
Signed-off-by: Razvan Cojocaru <razvanc@mailbox.org>
Acked-by: Antonio Quartulli <antonio@mandelbit.com>
Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2208
---

This change was reviewed on Gerrit and approved by at least one
developer. I request to merge it to master.

Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2208
This mail reflects revision 2 of this Change.

Acked-by according to Gerrit (reflected above):
Antonio Quartulli <antonio@mandelbit.com>

        
diff --git a/src/openvpn/clinat.c b/src/openvpn/clinat.c
index fc4acef..a046324 100644
--- a/src/openvpn/clinat.c
+++ b/src/openvpn/clinat.c
@@ -247,32 +247,45 @@
 
         ADJUST_CHECKSUM(accumulate, h->ip.check);
 
+        /* The TCP/UDP header follows any IP options, and only the first
+         * fragment carries it. */
+        const int hlen = OPENVPN_IPH_GET_LEN(h->ip.version_len);
+        struct buffer l4 = *ipbuf;
+        if ((ntohs(h->ip.frag_off) & OPENVPN_IP_OFFMASK) || hlen < (int)sizeof(struct openvpn_iphdr)
+            || !buf_advance(&l4, hlen))
+        {
+            return;
+        }
+
         if (h->ip.protocol == OPENVPN_IPPROTO_TCP)
         {
-            if (BLENZ(ipbuf) >= sizeof(struct openvpn_iphdr) + sizeof(struct openvpn_tcphdr))
+            if (BLENZ(&l4) >= sizeof(struct openvpn_tcphdr))
             {
-                ADJUST_CHECKSUM(accumulate, h->u.tcp.check);
+                struct openvpn_tcphdr *tcp = (struct openvpn_tcphdr *)BPTR(&l4);
+                ADJUST_CHECKSUM(accumulate, tcp->check);
             }
         }
         else if (h->ip.protocol == OPENVPN_IPPROTO_UDP)
         {
-            if (BLENZ(ipbuf) >= sizeof(struct openvpn_iphdr) + sizeof(struct openvpn_udphdr))
+            if (BLENZ(&l4) >= sizeof(struct openvpn_udphdr))
             {
+                struct openvpn_udphdr *udp = (struct openvpn_udphdr *)BPTR(&l4);
+
                 /* RFC 768: a UDP checksum of 0 means "no checksum computed".
                  * Do not run the incremental adjustment over a non-checksum,
                  * or we will write a bogus non-zero value into the field.
                  */
-                if (h->u.udp.check)
+                if (udp->check)
                 {
-                    ADJUST_CHECKSUM(accumulate, h->u.udp.check);
+                    ADJUST_CHECKSUM(accumulate, udp->check);
 
-                    if (!h->u.udp.check)
+                    if (!udp->check)
                     {
                         /* RFC 768: a computed checksum of 0 must be transmitted
                          * as 0xFFFF (one-complement), because 0 is reserved for
                          * "no checksum computed"
                          */
-                        h->u.udp.check = 0xFFFF;
+                        udp->check = 0xFFFF;
                     }
                 }
             }


_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
