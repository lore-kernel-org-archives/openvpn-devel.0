Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA92A606A32F
	for <openvpn-devel@archiver.kernel.org>; Fri,  4 Dec 2026 14:27:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=SG7hqBOn;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=WmzP2Brb;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Ton4xHJA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=7c8XfGz371RL31h0dTPmUULwVIudHMPYWQYONu5AwJM=; b=SG7hqBOn95Wyoj
	j5YnmCBerlSZ8nJsjoPrUTQPFjZxegAxGWSKQ60SghVfd1GgEsaDXKi/Tivl6miULG9d26dIzJPKg
	DwKXJ/hsmjit9M4YjoLGcswSsM6ZKzAxZOHWT/xWefcRLkYMC009IDpc0pqEKyAqB03uNhiRWVcoG
	WVM=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xZUG9-000000008AR-1GIm;
	Fri, 04 Dec 2026 14:27:37 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@blue4.greenie.muc.de>)
 id 1xZUG8-000000008AD-0AcK for openvpn-devel@lists.sourceforge.net;
 Fri, 04 Dec 2026 14:27:36 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=jFAl4Dnc38jyFMb1A2+7HdOvyKyAo+6BMddVL5Jt9Uw=; b=WmzP2Brbh9ZKidN7NrydEywqhW
 hDW+gbPqitkSGb6SqrSzrKSChI7dHaw+5FpiUFD/eFM70sxeZDIt5tG6OiOdgM8O1dyHJGGST6vk+
 tFPHSprjFmb5BsL1+IF7Ie7OtSFdXGf+XrSboCepT1vPrX6diX1M3ugbnwBnDx62Xue8=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=jFAl4Dnc38jyFMb1A2+7HdOvyKyAo+6BMddVL5Jt9Uw=; b=Ton4xHJAPhrXeKQ6kG/zI/JIyU
 6VIrIo73JOR1wKq6znASImpkIV/KF83zqGf3wGptChXcPK5PH3KfKEzWVAt00bcj2ZOu1bjQxgRUy
 QMgh50X9js772k9SuTOVo3qtr0yNXP6UdjcrFuMzKlIw5iPbd+xp4/QSBVQPDrsbnjoY=;
Received: from [193.149.48.129] (helo=blue.greenie.muc.de)
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xZUFr-000000003bG-2LVX for openvpn-devel@lists.sourceforge.net;
 Fri, 04 Dec 2026 14:27:22 +0000
Received: from blue.greenie.muc.de (localhost [127.0.0.1])
 by blue.greenie.muc.de (8.18.1/8.18.1) with ESMTP id 6B4ERCAY010932
 for <openvpn-devel@lists.sourceforge.net>; Fri, 4 Dec 2026 15:27:12 +0100
Received: (from gert@localhost)
 by blue.greenie.muc.de (8.18.2/8.18.1/Submit) id 6B4ERCWE010931
 for openvpn-devel@lists.sourceforge.net; Fri, 4 Dec 2026 15:27:12 +0100
From: Gert Doering <gert@greenie.muc.de>
To: openvpn-devel@lists.sourceforge.net
Date: Fri,  4 Dec 2026 15:27:06 +0100
Message-ID: <20261204142711.10920-1-gert@greenie.muc.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <gerrit.1796235286000.I565d5c69e4082c8fb678597313708349a0abb7f6@gerrit.openvpn.net>
References: <gerrit.1796235286000.I565d5c69e4082c8fb678597313708349a0abb7f6@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 1.3 (+)
X-Headers-End: 1xZUFr-000000003bG-2LVX
Subject: [Openvpn-devel] [PATCH v2] Backport extra_certs_file bugfix + MS
 bool workaround to 2.6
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

2.6 currently does not build in GHA anymore because (newly added)
microsoft warnings break -Werror builds.

Backport commit a1cd0cf8a97b (which is a real bugfix for
check_file_access_inline(options->extra_certs_file_inline...)
and commit d8e22c519190 (which is correct code that triggers new
boolean related warnings).

Both fixes originally written by Razvan Cojocaru.

Change-Id: I565d5c69e4082c8fb678597313708349a0abb7f6
Signed-off-by: Gert Doering <gert@greenie.muc.de>
Acked-by: Frank Lichtenheld <frank@lichtenheld.com>
Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2396
---

This change was reviewed on Gerrit and approved by at least one
developer. I request to merge it to release/2.6.

Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2396
This mail reflects revision 2 of this Change.

Acked-by according to Gerrit (reflected above):
Frank Lichtenheld <frank@lichtenheld.com>

        
diff --git a/src/openvpn/options.c b/src/openvpn/options.c
index 56041bb..18efe41 100644
--- a/src/openvpn/options.c
+++ b/src/openvpn/options.c
@@ -4087,7 +4087,7 @@
     errs |= check_file_access_inline(options->cert_file_inline, CHKACC_FILE,
                                      options->cert_file, R_OK, "--cert");
 
-    errs |= check_file_access_inline(options->extra_certs_file, CHKACC_FILE,
+    errs |= check_file_access_inline(options->extra_certs_file_inline, CHKACC_FILE,
                                      options->extra_certs_file, R_OK,
                                      "--extra-certs");
 
diff --git a/src/openvpn/ssl.c b/src/openvpn/ssl.c
index 2f48af4..5402463 100644
--- a/src/openvpn/ssl.c
+++ b/src/openvpn/ssl.c
@@ -2455,7 +2455,7 @@
     free(multi->remote_ciphername);
     multi->remote_ciphername =
         options_string_extract_option(options, "cipher", NULL);
-    multi->remote_usescomp = strstr(options, ",comp-lzo,");
+    multi->remote_usescomp = (strstr(options, ",comp-lzo,") != NULL);
 
     /* In OCC we send '[null-cipher]' instead 'none' */
     if (multi->remote_ciphername


_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
