Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C27B606A31A
	for <openvpn-devel@archiver.kernel.org>; Tue, 22 Dec 2026 22:06:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=fvtJjTO4;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=QXy4xiLW;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=bL/qn5ho
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=4zbB0+zjeb8gH/zmcqniL7C+++rrvNu3LmN4kZIC77A=; b=fvtJjTO44QvZhg
	aGmWt31vGC+ZKBlixVB0QAnUcHN9hS1+1BI1qNLta4OH9wVVqgErotPvdBqqxioWYkUcduJ1VbaK3
	MwJEo1Dh/CwOcdx3obJTMvrk2TPTF0LDnn6Qob+x3wPyDK9EurR2odIiYxns56LPAl5jW4VxWwLUv
	D6U=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xg7zk-000000006VH-40xD;
	Tue, 22 Dec 2026 22:06:08 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@blue4.greenie.muc.de>)
 id 1xg7zj-000000006Ux-2GcA for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 22:06:07 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=JTtM0SmaoXDPuHsdURFT355Pnfqp/GT0ba3uLEW/JzA=; b=QXy4xiLWMqS/lgJbTZfWsAev3B
 y0WqFlGkmIL/vkyAqDx2XkZZaBg9+xC+qry0bx+ZeTh/BN4dX+sjIGCZpUndyAZnmdy6L+CG3IhBX
 sXqxpg5KTqdQCRal4x6h+sBak3bTC+4X8ndeNA6t5Bw37Kdo9PmHR2GBKD8qADrT9QQ0=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=JTtM0SmaoXDPuHsdURFT355Pnfqp/GT0ba3uLEW/JzA=; b=bL/qn5hoHqh6md8mD2ESNWL8mC
 soELXupR5ZfxXUWH5CtDQxTpzuQQyZ6LymqRqkgh44A/QTf0OeTS6h7un6smoz92gsxI8QBeFhnxO
 g6UJMlN+sixxf1ONvbpDwtBK3lQNhWTp8V9ET52L/xVTR4Q/iRehPAJXZ3n5mE4xSQdY=;
Received: from [193.149.48.129] (helo=blue.greenie.muc.de)
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xg7zb-0000000080U-2CVR for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 22:06:01 +0000
Received: from blue.greenie.muc.de (localhost [127.0.0.1])
 by blue.greenie.muc.de (8.18.1/8.18.1) with ESMTP id 6BMM5qJ6026162
 for <openvpn-devel@lists.sourceforge.net>; Tue, 22 Dec 2026 23:05:52 +0100
Received: (from gert@localhost)
 by blue.greenie.muc.de (8.18.2/8.18.1/Submit) id 6BMM5qao026161
 for openvpn-devel@lists.sourceforge.net; Tue, 22 Dec 2026 23:05:52 +0100
From: Gert Doering <gert@greenie.muc.de>
To: openvpn-devel@lists.sourceforge.net
Date: Tue, 22 Dec 2026 23:05:47 +0100
Message-ID: <20261222220552.26146-1-gert@greenie.muc.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <gerrit.1797861053000.Ia5c656b8a7dd103252474061be0244483fad8e93@gerrit.openvpn.net>
References: <gerrit.1797861053000.Ia5c656b8a7dd103252474061be0244483fad8e93@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 1.3 (+)
X-Headers-End: 1xg7zb-0000000080U-2CVR
Subject: [Openvpn-devel] [PATCH v3] socks: Fix sign-conversion warning in
 recv_socks_reply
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

Make the buffer the same type as the content we
put in.

Change-Id: Ia5c656b8a7dd103252474061be0244483fad8e93
Signed-off-by: Frank Lichtenheld <frank@lichtenheld.com>
Acked-by: Razvan Cojocaru <razvanc@mailbox.org>
Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2456
---

This change was reviewed on Gerrit and approved by at least one
developer. I request to merge it to master.

Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2456
This mail reflects revision 3 of this Change.

Acked-by according to Gerrit (reflected above):
Razvan Cojocaru <razvanc@mailbox.org>

        
diff --git a/src/openvpn/socks.c b/src/openvpn/socks.c
index 51e3a1e..36d397c 100644
--- a/src/openvpn/socks.c
+++ b/src/openvpn/socks.c
@@ -226,11 +226,6 @@
     return true;
 }
 
-#if defined(__GNUC__) || defined(__clang__)
-#pragma GCC diagnostic push
-#pragma GCC diagnostic ignored "-Wsign-conversion"
-#endif
-
 static bool
 recv_socks_reply(socket_descriptor_t sd, struct openvpn_sockaddr *addr,
                  const struct event_timeout *server_poll_timeout, volatile int *signal_received)
@@ -238,7 +233,7 @@
     uint8_t atyp = 0;
     int alen = 0;
     int len = 0;
-    char buf[270]; /* 4 + alen(max 256) + 2 */
+    uint8_t buf[270]; /* 4 + alen(max 256) + 2 */
 
     if (addr != NULL)
     {
@@ -315,10 +310,6 @@
     return true;
 }
 
-#if defined(__GNUC__) || defined(__clang__)
-#pragma GCC diagnostic pop
-#endif
-
 static int
 port_from_servname(const char *servname)
 {


_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
