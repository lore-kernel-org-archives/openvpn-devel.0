Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A468606A31D
	for <openvpn-devel@archiver.kernel.org>; Mon, 14 Dec 2026 14:27:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=lrGw2gmt;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=iYYytHgx;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=e/reVjsu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=7uFOg5WaY7JN4Zdu5om/LjoaucAhNr2uwflP0do1ysM=; b=lrGw2gmtY0S30p
	cUvUm9XTtvSYxXysZsdshCzzSuWpiiSrt9k95L1k7HsK5H33z8vGUc++RYVI1RzuVcuucyZHa58Lh
	RWDXpVa16TGDc2Fqt+IzKNy4iPKZGRxdbsEU8GJ0rsrhtzmV8sVItGHv/VAvlgySg7Mzd0bLhnLHr
	TJM=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xd712-000000008Ho-2OhB;
	Mon, 14 Dec 2026 14:27:00 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@blue4.greenie.muc.de>)
 id 1xd711-000000008Hh-39nQ for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 14:26:59 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=cqND+r3N88GsriDt7XC0fl9xR7rbBudhw1PcVvHuq2s=; b=iYYytHgxcJZ/WsnprezmtNmpWN
 upRMk3Fce5/hcCCv4s/xFeUdef0pbY4qIKwwUUrpym5mNBgw6DIMqsBaDw2wk5+16DKvF4prHgXQX
 CIGQxnBbb/OAqudwJOEbaotuLaM2qXEe+W/TRXd5SB9i0FyIi3ui42D2+bzwGBlVcvVY=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=cqND+r3N88GsriDt7XC0fl9xR7rbBudhw1PcVvHuq2s=; b=e/reVjsuOHHboP02/HNSYd3sgc
 BFKUkOD7FIDMzlkuVDHA1B0bwgLY3eEJPMBZ4Opzt7O18ilOrrK8msmH5Vy+1iwUq7xmJ0Qfdbqh8
 X1zm7C1QEg0p2EYaoJDCzXOyeRJXMTNsoggvVV/XMB0hbc4G7p5WZevb1X9eX0nIxy1U=;
Received: from [193.149.48.129] (helo=blue.greenie.muc.de)
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xd710-000000004s3-0WNR for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 14:26:59 +0000
Received: from blue.greenie.muc.de (localhost [127.0.0.1])
 by blue.greenie.muc.de (8.18.1/8.18.1) with ESMTP id 6BEEQp2P023319
 for <openvpn-devel@lists.sourceforge.net>; Mon, 14 Dec 2026 15:26:51 +0100
Received: (from gert@localhost)
 by blue.greenie.muc.de (8.18.2/8.18.1/Submit) id 6BEEQpNI023318
 for openvpn-devel@lists.sourceforge.net; Mon, 14 Dec 2026 15:26:51 +0100
From: Gert Doering <gert@greenie.muc.de>
To: openvpn-devel@lists.sourceforge.net
Date: Mon, 14 Dec 2026 15:26:45 +0100
Message-ID: <20261214142651.23304-1-gert@greenie.muc.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <gerrit.1796581540000.I6ec47cdccada46e7886632fdd5ae23d0bab0fb34@gerrit.openvpn.net>
References: <gerrit.1796581540000.I6ec47cdccada46e7886632fdd5ae23d0bab0fb34@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 1.3 (+)
X-Headers-End: 1xd710-000000004s3-0WNR
Subject: [Openvpn-devel] [PATCH v1] [PATCH] metric: Enable support for route
 metric on FreeBSD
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

From: Pouria Mousavizadeh Tehrani <pouria@FreeBSD.org>

The route metric has been available since FreeBSD version 1600019.

Change-Id: I6ec47cdccada46e7886632fdd5ae23d0bab0fb34
Signed-off-by: Pouria Mousavizadeh Tehrani <pouria@freebsd.org>
Acked-by: Gert Doering <gert@greenie.muc.de>
Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2411
---

This change was reviewed on Gerrit and approved by at least one
developer. I request to merge it to master.

Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2411
This mail reflects revision 1 of this Change.

Signed-off-by line for the author was added as per our policy.

Acked-by according to Gerrit (reflected above):
Gert Doering <gert@greenie.muc.de>

        
diff --git a/src/openvpn/networking_freebsd.c b/src/openvpn/networking_freebsd.c
index 1727bb5..4224b6e 100644
--- a/src/openvpn/networking_freebsd.c
+++ b/src/openvpn/networking_freebsd.c
@@ -6,6 +6,11 @@
 #include "run_command.h"
 #include "networking.h"
 
+#ifdef TARGET_FREEBSD
+#include <sys/param.h>
+#include <net/route.h>
+#endif
+
 #if defined(TARGET_FREEBSD) || defined(TARGET_DRAGONFLY)
 
 static int
@@ -39,6 +44,10 @@
     {
         argv_printf_cat(&argv, "-fib %d", table);
     }
+#if __FreeBSD_version >= 1600019
+    /* Without a metric, route delete matches with any metric. */
+    argv_printf_cat(&argv, "-metric %d", metric > 0 ? metric : RT_DEFAULT_METRIC);
+#endif
 #endif
 
     argv_msg(D_ROUTE, &argv);
@@ -82,6 +91,9 @@
     {
         argv_printf_cat(&argv, "-fib %d", table);
     }
+#if __FreeBSD_version >= 1600019
+    argv_printf_cat(&argv, "-metric %d", metric > 0 ? metric : RT_DEFAULT_METRIC);
+#endif
 #endif
 
     argv_msg(D_ROUTE, &argv);


_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
