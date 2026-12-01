Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFFB8606A320
	for <openvpn-devel@archiver.kernel.org>; Tue,  1 Dec 2026 14:28:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=NMdHFMHj;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=OFnus7m5;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=ftLmlvi6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=59eZkGp1g/GEVsTuDtAbY3l69c5Itc+lL3E/HZPcl14=; b=NMdHFMHjVZbdEI
	2imFJrgIylXSXVqaxI7OrHvP7sqT5OMbTHMSyzyjpvBUlzkMskniqownjgDNZWYd50j67unyYYHEY
	9JJ4zuJdlsh4wrXB4057/TEi35EMNV+ltRYSLsKdL5SmidEBHi9KO22B+jzUdcNfgJoXTsCv/fd6I
	XEE=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xYOqC-000000004Dg-3fBd;
	Tue, 01 Dec 2026 14:28:20 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@blue4.greenie.muc.de>)
 id 1xYOqB-000000004DY-252s for openvpn-devel@lists.sourceforge.net;
 Tue, 01 Dec 2026 14:28:19 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=es/71Sn/HQwsyq3s0okFGcxiQDcjHqRVmoUTq9HZMoM=; b=OFnus7m5ceq6m0gMcC+VwLYK01
 QlXzze+EDxSHpucdJ3XCY51aflgZg0nCzNWDGjEbGPVtmgCd38c0oVBpF2Q/eOJ3TewJfwZb5KdQB
 PqlccEDry0JAoKTMzwuMspuvhUX3Qfk23fIeZNMm4tqxutOe9Rc4p8L+8hq/7AAHTjcs=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=es/71Sn/HQwsyq3s0okFGcxiQDcjHqRVmoUTq9HZMoM=; b=ftLmlvi6Q0t1fgEYIT5FFmUcsH
 9s8gJethmPZtYQ7ARQbbW9AIOU6F2msIR6IARbeLk4jYdJtsnP+g+CBBfL/GdngM6rZo2XzLKg/zS
 lasAmfbUCsvsbJiAvi6zEzvvahfZ4YF/VF3z0EJzv7Z/LG+m4Lb1PZEemtI8FkmQO+v0=;
Received: from [193.149.48.129] (helo=blue.greenie.muc.de)
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xYOq8-000000001P3-1g5z for openvpn-devel@lists.sourceforge.net;
 Tue, 01 Dec 2026 14:28:19 +0000
Received: from blue.greenie.muc.de (localhost [127.0.0.1])
 by blue.greenie.muc.de (8.18.1/8.18.1) with ESMTP id 6B1ES9rq030826
 for <openvpn-devel@lists.sourceforge.net>; Tue, 1 Dec 2026 15:28:09 +0100
Received: (from gert@localhost)
 by blue.greenie.muc.de (8.18.2/8.18.1/Submit) id 6B1ES9ED030825
 for openvpn-devel@lists.sourceforge.net; Tue, 1 Dec 2026 15:28:09 +0100
From: Gert Doering <gert@greenie.muc.de>
To: openvpn-devel@lists.sourceforge.net
Date: Tue,  1 Dec 2026 15:28:04 +0100
Message-ID: <20261201142809.30808-1-gert@greenie.muc.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <gerrit.1796044369000.I8d424804372707a23fdc6fe77163cffabf72ea00@gerrit.openvpn.net>
References: <gerrit.1796044369000.I8d424804372707a23fdc6fe77163cffabf72ea00@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 1.3 (+)
X-Headers-End: 1xYOq8-000000001P3-1g5z
Subject: [Openvpn-devel] [PATCH v2] multi: don't let compression corrupt
 queued broadcast packets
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

A broadcast or multicast packet is queued once and shared by all
recipients. With compress, compress stub or compress lz4 the byte swap
framing rewrites the packet in place, so every recipient after the
first got it with its first byte replaced by 0xFB. In TAP mode this
broke ARP and DHCP broadcasts for all clients but one. In TUN mode the
client's kernel rejected the packet, logged as "write to TUN/TAP:
Invalid argument".

When the recipient uses the byte swap, copy a buffer that is still
queued for other recipients before handing it to encrypt_sign().

GitHub: closes OpenVPN/openvpn#461
Change-Id: I8d424804372707a23fdc6fe77163cffabf72ea00
Signed-off-by: Razvan Cojocaru <razvanc@mailbox.org>
Acked-by: Antonio Quartulli <antonio@mandelbit.com>
Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2377
---

This change was reviewed on Gerrit and approved by at least one
developer. I request to merge it to master.

Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2377
This mail reflects revision 2 of this Change.

Acked-by according to Gerrit (reflected above):
Antonio Quartulli <antonio@mandelbit.com>

        
diff --git a/src/openvpn/multi.c b/src/openvpn/multi.c
index 900b5a3..a71a484 100644
--- a/src/openvpn/multi.c
+++ b/src/openvpn/multi.c
@@ -3757,6 +3757,20 @@
     {
         unsigned int pip_flags = PIPV4_PASSTOS | PIPV6_ICMP_NOHOST_SERVER;
 
+#ifdef USE_COMP
+        /* the compression byte swap changes the packet in place, so
+         * don't let it touch a buffer that other recipients still have
+         * queued */
+        const struct compress_context *comp = item.instance->context.c2.comp_context;
+        if (item.buffer->refcount > 1 && comp && (comp->flags & COMP_F_SWAP))
+        {
+            struct mbuf_buffer *mb = mbuf_alloc_buf(&item.buffer->buf);
+            mb->flags = item.buffer->flags;
+            mbuf_free_buf(item.buffer);
+            item.buffer = mb;
+        }
+#endif
+
         set_prefix(item.instance);
         item.instance->context.c2.buf = item.buffer->buf;
         if (item.buffer->flags


_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
