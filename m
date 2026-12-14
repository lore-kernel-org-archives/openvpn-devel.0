Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA3BA606A31D
	for <openvpn-devel@archiver.kernel.org>; Mon, 14 Dec 2026 08:57:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=IyPDctNx;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=VBs1wBxg;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=WgJ9P83G
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=O5BRIHz4dbI5GGZVeSUA2B1obMXZ+YYfH8FCcbo2L4A=; b=IyPDctNx1K9nzb
	EYfJMZB9q3CO2cgMBZdR88uX6unMIBKKCGtrDlXfQzQycANYaHwoxzZVd6+98+nSd1xd1qaeek7zq
	ayEXmJDigftO4cIO2L1KazxBtTIeYkzzSyljMsIH0mqddI2GmZtAL+B7qeobO2rWpmIvTXulQu/1b
	FP8=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xd1rp-000000004tl-0YEP;
	Mon, 14 Dec 2026 08:57:09 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@blue4.greenie.muc.de>)
 id 1xd1rm-000000004tW-3ghz for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 08:57:06 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=fVQ69qXxlGKIBmM+TBDbW1GOMK7F4mnyJ9hjHPPCE9A=; b=VBs1wBxg91ZEG2vfmpoXc9pQvy
 tIsf1e8ziJl98h/f5mnIS04DT1Rj9KoKldqBO4Vf5jREWZKh1Upjom7fHPVDg5saS0KfxYwISc5B6
 edsd/1tjNFldmWSM4Fkd9SRhrKaLJOpB7dLdbT6ONo82/LI6hn0kXXikIxdkGC5DNRxs=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=fVQ69qXxlGKIBmM+TBDbW1GOMK7F4mnyJ9hjHPPCE9A=; b=WgJ9P83GIZXwxC880ibbG8HzSG
 +daeKyu+0coaEbUe3IU/yPFpNWnUJvdw8xeWmuy2l79tfTlWghUvhNS6vFei4hQa/nrNFpttNRXyW
 U4tlZOczJwqf9y8iRX2ptsyGVaMGbIeMi9n4yUhOi6DhKP0wpbjmA9FsoAQMXlb/hI/E=;
Received: from [193.149.48.129] (helo=blue.greenie.muc.de)
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xd1rj-000000007bt-2UvM for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 08:57:05 +0000
Received: from blue.greenie.muc.de (localhost [127.0.0.1])
 by blue.greenie.muc.de (8.18.1/8.18.1) with ESMTP id 6BE8uuFr020397
 for <openvpn-devel@lists.sourceforge.net>; Mon, 14 Dec 2026 09:56:56 +0100
Received: (from gert@localhost)
 by blue.greenie.muc.de (8.18.2/8.18.1/Submit) id 6BE8uu98020396
 for openvpn-devel@lists.sourceforge.net; Mon, 14 Dec 2026 09:56:56 +0100
From: Gert Doering <gert@greenie.muc.de>
To: openvpn-devel@lists.sourceforge.net
Date: Mon, 14 Dec 2026 09:56:50 +0100
Message-ID: <20261214085656.20357-1-gert@greenie.muc.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <gerrit.1796565475000.I7edb26292cd9c48c25ad60a3549f1d8f49e5f7d9@gerrit.openvpn.net>
References: <gerrit.1796565475000.I7edb26292cd9c48c25ad60a3549f1d8f49e5f7d9@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 1.3 (+)
X-Headers-End: 1xd1rj-000000007bt-2UvM
Subject: [Openvpn-devel] [PATCH v1] options: don't accept disable-dco from a
 server or ccd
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

--disable-dco was parsed without a permission check, so a server could
push it and a ccd file or client-connect script could set it for one
client. On a client using DCO, a pushed disable-dco opened a regular tun
device while the TLS session was already set up for DCO. Installing the
data channel keys then went down the DCO path without a netlink socket,
and the client crashed.

Only accept the option in the configuration, like the other options for
the tun device. In a <connection> block, where it was silently ignored,
it is now an error, as dev and dev-type are.

Broken since 7a4c7592 ("dco: allow user to disable it at runtime").

Change-Id: I7edb26292cd9c48c25ad60a3549f1d8f49e5f7d9
Signed-off-by: Razvan Cojocaru <razvanc@mailbox.org>
Acked-by: Antonio Quartulli <antonio@mandelbit.com>
Gerrit URL: https://gerrit.openvpn.net/c/openvpn-private/+/2409
---

This change was reviewed on Gerrit and approved by at least one
developer. I request to merge it to master.

Gerrit URL: https://gerrit.openvpn.net/c/openvpn-private/+/2409
This mail reflects revision 1 of this Change.

Acked-by according to Gerrit (reflected above):
Antonio Quartulli <antonio@mandelbit.com>

        
diff --git a/src/openvpn/options.c b/src/openvpn/options.c
index 3491269..018ea66 100644
--- a/src/openvpn/options.c
+++ b/src/openvpn/options.c
@@ -4349,6 +4349,7 @@
 #endif
     else if (streq(p[0], "disable-dco"))
     {
+        VERIFY_PERMISSION(OPT_P_GENERAL);
         options->disable_dco = true;
     }
     else if (streq(p[0], "dev-node") && p[1] && !p[2])


_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
