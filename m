Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87E48606A31D
	for <openvpn-devel@archiver.kernel.org>; Tue, 15 Dec 2026 12:38:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Nfs549Qa;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=a1UM60UL;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=ZaRsoh3k
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=1ZJdA7ZyuHUSh3h202Cuw0hJg9rB62NERwOfnxdqH24=; b=Nfs549Qa+CdR3N
	hB1iz2EuMVk0H97L9eVNWKIlcUxIcAp6HyQdtIS0c9Gn9tGkXfrpztXhsz3oLjRCA6WRZTa8Bwk9t
	xoq6PY4Jkyccur76DqmSSV/9H+0Tni5t7QpZusNhzckM9afNDh3YhxqcWfzfFBRMO23EGz8eJLoPX
	yoM=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xdRns-000000007yj-3enu;
	Tue, 15 Dec 2026 12:38:48 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@blue4.greenie.muc.de>)
 id 1xdRnq-000000007yb-2CNl for openvpn-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 12:38:46 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=TV4Cmcj/EkLw3bUCzEjI5uRy0DmQGX4GCf3QYQQlTA4=; b=a1UM60UL1uEavWJSuc63ntBZa0
 S3DVhQbvwf5iOFu2OU4KiydjiFuY03ip1VpMHm4D4+w4mA0tBZRdPNE56LFrguuCIn+I6auvsxk6w
 TfZGqm9mXjGatL0qUM2Zd6yplwDo9+44QrM7qHprUg7h/hHeuE0B2BuJa0OdbjyCnsgk=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=TV4Cmcj/EkLw3bUCzEjI5uRy0DmQGX4GCf3QYQQlTA4=; b=ZaRsoh3k4+i+Erx5TmavfjX2tW
 SsLh3yQ2qLsZe41ptUxwUeuYgoV38uzHvRRK2edS6AGdUbMfSGAbe7jSn2Qo2lqppElyojnyfVp1w
 47Y/E9taMy7z/DSABQxR/M80HS0rIIFcU4rFZmdf1oemV6aItQ3IN011VHHYsT1z6UpY=;
Received: from [193.149.48.129] (helo=blue.greenie.muc.de)
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xdRno-000000008U4-2q1v for openvpn-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 12:38:46 +0000
Received: from blue.greenie.muc.de (localhost [127.0.0.1])
 by blue.greenie.muc.de (8.18.1/8.18.1) with ESMTP id 6BFCcbdI028104
 for <openvpn-devel@lists.sourceforge.net>; Tue, 15 Dec 2026 13:38:37 +0100
Received: (from gert@localhost)
 by blue.greenie.muc.de (8.18.2/8.18.1/Submit) id 6BFCcbiu028103
 for openvpn-devel@lists.sourceforge.net; Tue, 15 Dec 2026 13:38:37 +0100
From: Gert Doering <gert@greenie.muc.de>
To: openvpn-devel@lists.sourceforge.net
Date: Tue, 15 Dec 2026 13:38:31 +0100
Message-ID: <20261215123837.28085-1-gert@greenie.muc.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <gerrit.1797269930000.I0af2c02204e46d48fbd06c479efdd0f397206e27@gerrit.openvpn.net>
References: <gerrit.1797269930000.I0af2c02204e46d48fbd06c479efdd0f397206e27@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 1.3 (+)
X-Headers-End: 1xdRno-000000008U4-2q1v
Subject: [Openvpn-devel] [PATCH v1] unit_tests: Fix build with CMocka 2.0.5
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
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Razvan Cojocaru <razvanc@mailbox.org>

CMocka 2.0.5 reverted the line argument of mock_assert() to int,
so use size_t only for 2.0.3 and 2.0.4.

Change-Id: I0af2c02204e46d48fbd06c479efdd0f397206e27
Signed-off-by: Razvan Cojocaru <razvanc@mailbox.org>
Acked-by: Frank Lichtenheld <frank@lichtenheld.com>
Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2430
---

This change was reviewed on Gerrit and approved by at least one
developer. I request to merge it to master.

Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2430
This mail reflects revision 1 of this Change.

Acked-by according to Gerrit (reflected above):
Frank Lichtenheld <frank@lichtenheld.com>

        
diff --git a/tests/unit_tests/openvpn/test_common.h b/tests/unit_tests/openvpn/test_common.h
index e8bdf88..970aea1 100644
--- a/tests/unit_tests/openvpn/test_common.h
+++ b/tests/unit_tests/openvpn/test_common.h
@@ -61,8 +61,9 @@
 
 #include <cmocka_version.h>
 
-/* handle differences in different 2.x versions */
-#if CMOCKA_VERSION_INT >= CM_VERSION_INT(2, 0, 3)
+/* mock_assert() takes a size_t line only in 2.0.3 and 2.0.4 */
+#if CMOCKA_VERSION_INT >= CM_VERSION_INT(2, 0, 3) \
+    && CMOCKA_VERSION_INT < CM_VERSION_INT(2, 0, 5)
 typedef size_t ovpn_cmocka_line_t;
 #else
 typedef int ovpn_cmocka_line_t;


_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
