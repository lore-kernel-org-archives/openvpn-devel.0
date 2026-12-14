Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EC5A606A329
	for <openvpn-devel@archiver.kernel.org>; Mon, 14 Dec 2026 10:55:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=hfspgKOM;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=m8FOaPMp;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=H5dIqhSB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=QUezi7s/C+ZdKHns8zzgDJtoAr1sWwjf8x+8jYeDkTc=; b=hfspgKOMKFFHr+
	0nRXERgLKbyyR/M0UMobwija5MzupWx8vf3mDcIaGxkMgyffw6g8uYROD9ZU2EREghwNVwWXzCYMT
	OkeX/KJxH4Fc1Upv0aOUbkQoE+QraveSBwUSRevum51lKbSf3nguFjcf2mJSh7CN4cJn8Z8RmRhz0
	cwg=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xd3if-0000000017r-19fX;
	Mon, 14 Dec 2026 10:55:49 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@blue4.greenie.muc.de>)
 id 1xd3iQ-0000000017d-2EZU for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 10:55:34 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=f01upoB/pJgOOrRDh+yOkfVYlrVcRw7S7KWiIOo0xDg=; b=m8FOaPMpfoay6ckuEbDanTLfnK
 eUhA9bG1efnBm3NKlT9rqd/hXa+QZblGoAsxjqP/PYDSGWKz+UP3EfZfQ4IXLXLjo2v8q7ZCqhXo8
 wT8pjM9vPqN+7og8iK+UZKgbhIk8bKEBD63hvUT9o49OVvWFtltHCn28fOfxsdHy7shc=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=f01upoB/pJgOOrRDh+yOkfVYlrVcRw7S7KWiIOo0xDg=; b=H5dIqhSBDqmcwvaHS+UGT2OqDS
 OWLJ8VKkeRxB5gdfM6r7+pU8tpndd4GTA5I1wSs8S+MCVtAZLhuwKVo11qMUwUuBYaLkF06DvWs+F
 75hJTNQKXYpvp2oNx4Uak4iAvrqGkaKQlSyDbNamdi6Sh/Wy8SXmXT/yFBvu+uFcBX6Q=;
Received: from [193.149.48.129] (helo=blue.greenie.muc.de)
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xd3iO-000000000RJ-3okR for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 10:55:34 +0000
Received: from blue.greenie.muc.de (localhost [127.0.0.1])
 by blue.greenie.muc.de (8.18.1/8.18.1) with ESMTP id 6BEAtQ5V000413
 for <openvpn-devel@lists.sourceforge.net>; Mon, 14 Dec 2026 11:55:26 +0100
Received: (from gert@localhost)
 by blue.greenie.muc.de (8.18.2/8.18.1/Submit) id 6BEAtQB3000412
 for openvpn-devel@lists.sourceforge.net; Mon, 14 Dec 2026 11:55:26 +0100
From: Gert Doering <gert@greenie.muc.de>
To: openvpn-devel@lists.sourceforge.net
Date: Mon, 14 Dec 2026 11:55:20 +0100
Message-ID: <20261214105525.395-1-gert@greenie.muc.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <gerrit.1796286338000.I47e133147b8ad74188fb226a8f200e05c0cedbe0@gerrit.openvpn.net>
References: <gerrit.1796286338000.I47e133147b8ad74188fb226a8f200e05c0cedbe0@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 1.3 (+)
X-Headers-End: 1xd3iO-000000000RJ-3okR
Subject: [Openvpn-devel] [PATCH v1] options: reject --hand-window 0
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

--hand-window was parsed with positive_atoi(), which accepts 0. A UDP
server then divided by zero in calculate_session_id_hmac() when the
first client reset arrived, and no handshake could complete within 0
seconds anyway.

Require a value of at least 1, like --tls-timeout.

Change-Id: I47e133147b8ad74188fb226a8f200e05c0cedbe0
Signed-off-by: Razvan Cojocaru <razvanc@mailbox.org>
Acked-by: Gert Doering <gert@greenie.muc.de>
Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2401
---

This change was reviewed on Gerrit and approved by at least one
developer. I request to merge it to master.

Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2401
This mail reflects revision 1 of this Change.

Acked-by according to Gerrit (reflected above):
Gert Doering <gert@greenie.muc.de>

        
diff --git a/src/openvpn/options.c b/src/openvpn/options.c
index 1e0b4d8..5997247 100644
--- a/src/openvpn/options.c
+++ b/src/openvpn/options.c
@@ -7494,7 +7494,10 @@
     else if (streq(p[0], "hand-window") && p[1] && !p[2])
     {
         VERIFY_PERMISSION(OPT_P_TLS_PARMS);
-        options->handshake_window = positive_atoi(p[1], msglevel);
+        if (!atoi_constrained(p[1], &options->handshake_window, p[0], 1, INT_MAX, msglevel))
+        {
+            goto err;
+        }
     }
     else if (streq(p[0], "tran-window") && p[1] && !p[2])
     {


_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
