Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DA56606A329
	for <openvpn-devel@archiver.kernel.org>; Thu, 17 Dec 2026 07:04:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=bJHkKY3X;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=XsVSJGWM;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=jNylUrcL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=SkblPA5sOvtebofsVVLwn9oEPj1z69yr6tmMFjplR5Y=; b=bJHkKY3XrksDyb
	ozGjMwybI0+q1gZhS1Q2tCXUCuhJzsYhPcrCVQ6pYf5t+8Lj4ddG+lvw4iqbkteHmpBbcFonFCy3A
	a+8RdIHviqYkAi4Xz2BnJpNL7fPgIn6DCrnSn8k2ApAikBp1KF9m0klgJaq8BCgD8Nev7/Wgohtq6
	tgg=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xe5XS-000000006Kq-3RPh;
	Thu, 17 Dec 2026 07:04:30 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@blue4.greenie.muc.de>)
 id 1xe5XK-000000006Kh-1R7F for openvpn-devel@lists.sourceforge.net;
 Thu, 17 Dec 2026 07:04:22 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=A4loMuyd1sLneYj4cpUmsdYoZ/a3tj5YQwnuqX1BrSQ=; b=XsVSJGWMLFp19JHpHH0Z16d9NR
 sGC4R6wDA/WNRuhsCNmwPYB57xHFeUcHDLl2jPS2Xz6FlAr7Po4a56fPRIgEGXSewpQ45+14YUu1u
 3/3r2fCtNR4hoZgDdyj58+8L7pcp5plBqV228CLfq/s+hSHuOXLu0tj/CtU41hWNceps=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=A4loMuyd1sLneYj4cpUmsdYoZ/a3tj5YQwnuqX1BrSQ=; b=jNylUrcLxPz6RuJoVQciNWx0A5
 Nq6wiZxKiQbnIMNhM12ci5SaIl5kKn1Hngg4kD2jgmFNMY/REx4vJMLmHvtrFQe7h3vEjZyWm+R/H
 OMQM8BNG5wAaSble41vLaBRsOe5RO2//H28/sXUmlnI6BpVKl1JYTaeCWMDMEvImti7Q=;
Received: from [193.149.48.129] (helo=blue.greenie.muc.de)
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xe5XI-0000000069E-2z4H for openvpn-devel@lists.sourceforge.net;
 Thu, 17 Dec 2026 07:04:22 +0000
Received: from blue.greenie.muc.de (localhost [127.0.0.1])
 by blue.greenie.muc.de (8.18.1/8.18.1) with ESMTP id 6BH74DD2031239
 for <openvpn-devel@lists.sourceforge.net>; Thu, 17 Dec 2026 08:04:13 +0100
Received: (from gert@localhost)
 by blue.greenie.muc.de (8.18.2/8.18.1/Submit) id 6BH74Du7031238
 for openvpn-devel@lists.sourceforge.net; Thu, 17 Dec 2026 08:04:13 +0100
From: Gert Doering <gert@greenie.muc.de>
To: openvpn-devel@lists.sourceforge.net
Date: Thu, 17 Dec 2026 08:04:06 +0100
Message-ID: <20261217070412.31211-1-gert@greenie.muc.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <gerrit.1797362048000.I0d722f3673e017645e6db887d829b8976cb7f59f@gerrit.openvpn.net>
References: <gerrit.1797362048000.I0d722f3673e017645e6db887d829b8976cb7f59f@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 1.3 (+)
X-Headers-End: 1xe5XI-0000000069E-2z4H
Subject: [Openvpn-devel] [PATCH v2] forward: don't read the opcode of a
 dropped packet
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Razvan Cojocaru <razvanc@mailbox.org>

When link_socket_bad_incoming_addr() rejects a packet, it sets the
buffer length to 0, but process_incoming_link_part1() still read the
opcode from the stale first byte. With DCO, a packet from an unknown
address starting with a P_DATA_V1 opcode logged that the server must
be upgraded. This only happens during the TLS handshake: once the peer
is handed to the kernel, it drops such packets itself.

Only read the opcode while the buffer holds data.

Change-Id: I0d722f3673e017645e6db887d829b8976cb7f59f
Signed-off-by: Razvan Cojocaru <razvanc@mailbox.org>
Acked-by: Max Fillinger <max@max-fillinger.net>
Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2437
---

This change was reviewed on Gerrit and approved by at least one
developer. I request to merge it to master.

Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2437
This mail reflects revision 2 of this Change.

Acked-by according to Gerrit (reflected above):
Max Fillinger <max@max-fillinger.net>

        
diff --git a/src/openvpn/forward.c b/src/openvpn/forward.c
index fb2402b..e952663 100644
--- a/src/openvpn/forward.c
+++ b/src/openvpn/forward.c
@@ -1072,8 +1072,6 @@
 
         if (c->c2.tls_multi)
         {
-            uint8_t opcode = *BPTR(&c->c2.buf) >> P_OPCODE_SHIFT;
-
             /*
              * If DCO is enabled, the kernel drivers require that the
              * other end only sends P_DATA_V2 packets. V1 are unknown
@@ -1082,7 +1080,8 @@
              *
              * This can only happen with particular old (2.4.0-2.4.4) servers.
              */
-            if ((opcode == P_DATA_V1) && dco_enabled(&c->options))
+            if (c->c2.buf.len > 0 && (*BPTR(&c->c2.buf) >> P_OPCODE_SHIFT) == P_DATA_V1
+                && dco_enabled(&c->options))
             {
                 msg(D_LINK_ERRORS, "Data Channel Offload doesn't support DATA_V1 packets. "
                                    "Upgrade your server to 2.4.5 or newer.");


_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
