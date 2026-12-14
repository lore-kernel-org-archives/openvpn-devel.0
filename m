Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BD90606A31D
	for <openvpn-devel@archiver.kernel.org>; Mon, 14 Dec 2026 10:24:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=AbDljjKj;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=NL4wMEGZ;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=P68jRxFT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=gYhIpsXiMTdu4cv0PcSO1BBGAyvj7rXYTos3E58QiQ8=; b=AbDljjKjkJrVwb
	Yewbzbj3PCv9kQ7huvexbInGH86/HwXLmRN76cBwFzbcZyqFjXZoJ1Uj4aujxczBadipeK5QHVZbq
	w0cPb4Qlijjgx2PoNsEMF0oIyN8bzJhHsIEZcnr4rMcSey4ZyM5wlWknuLv9JRM7YYtTQ6MdVPn9H
	efw=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xd3Ec-000000003aS-3ePq;
	Mon, 14 Dec 2026 10:24:46 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@blue4.greenie.muc.de>)
 id 1xd3EZ-000000003aC-2SQm for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 10:24:43 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=RCxpp3ZXQ2TE3h5ghOihDfGINQn4wzdNB+5lBJclE38=; b=NL4wMEGZ0fnfI8nLVdqXTuCjwL
 fMUj3BB03BRANyV/C3uwCBX9GA0KYIx7MpNCM313Yc3U22MVun0GsFKrxei9COntfixFyyRngcxm6
 4yv1i2g+pjFnwRoeoSnvU7eVguDzjedFHYeYIM1H0xZS+YelDZuJrKEMLUh99OPxkSS4=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=RCxpp3ZXQ2TE3h5ghOihDfGINQn4wzdNB+5lBJclE38=; b=P68jRxFT5RnESoaLYC7y8pBv2m
 Ae9WM7lvk0y/Cv0nzoUBJMoDiwPiEXFsUpDFQUGFqzuc4jgsznp4Z26qTSYSnagWTmN2hW+segkeR
 ewDJ29aZLWfginKPUohM6DHkdPOaLowjRaBTNmmJMbGHKWVr69h7EaeU08FRxstb643M=;
Received: from [193.149.48.129] (helo=blue.greenie.muc.de)
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xd3EX-000000006Om-39EY for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 10:24:43 +0000
Received: from blue.greenie.muc.de (localhost [127.0.0.1])
 by blue.greenie.muc.de (8.18.1/8.18.1) with ESMTP id 6BEAOZ6x029351
 for <openvpn-devel@lists.sourceforge.net>; Mon, 14 Dec 2026 11:24:35 +0100
Received: (from gert@localhost)
 by blue.greenie.muc.de (8.18.2/8.18.1/Submit) id 6BEAOZxu029350
 for openvpn-devel@lists.sourceforge.net; Mon, 14 Dec 2026 11:24:35 +0100
From: Gert Doering <gert@greenie.muc.de>
To: openvpn-devel@lists.sourceforge.net
Date: Mon, 14 Dec 2026 11:24:29 +0100
Message-ID: <20261214102434.29336-1-gert@greenie.muc.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <gerrit.1796285169000.I3d75dd5bb79eb2b76c9a14520be6deffe311e1f5@gerrit.openvpn.net>
References: <gerrit.1796285169000.I3d75dd5bb79eb2b76c9a14520be6deffe311e1f5@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 1.3 (+)
X-Headers-End: 1xd3EX-000000006Om-39EY
Subject: [Openvpn-devel] [PATCH v1] crypto_mbedtls: don't crash in the TLS
 1.0 PRF without MD5 or SHA1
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

md_info_table only has the MD5 and SHA1 entries if the crypto library
was built with them. Without them md_get() returns NULL, and the PRF
check that options_process_mutate_prf() runs at startup crashed in
tls1_P_hash().

Return false instead, so OpenVPN falls back to the existing "PRF not
supported" handling.

Change-Id: I3d75dd5bb79eb2b76c9a14520be6deffe311e1f5
Signed-off-by: Razvan Cojocaru <razvanc@mailbox.org>
Acked-by: Gert Doering <gert@greenie.muc.de>
Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2400
---

This change was reviewed on Gerrit and approved by at least one
developer. I request to merge it to master.

Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2400
This mail reflects revision 1 of this Change.

Acked-by according to Gerrit (reflected above):
Gert Doering <gert@greenie.muc.de>

        
diff --git a/src/openvpn/crypto_mbedtls.c b/src/openvpn/crypto_mbedtls.c
index 58c1fd2..0a645d6 100644
--- a/src/openvpn/crypto_mbedtls.c
+++ b/src/openvpn/crypto_mbedtls.c
@@ -926,7 +926,8 @@
     const md_info_t *md5 = md_get("MD5");
     const md_info_t *sha1 = md_get("SHA1");
 
-    if (label_len > (size_t)INT_MAX)
+    /* NULL if the crypto library was built without MD5 or SHA1 */
+    if (!md5 || !sha1 || label_len > (size_t)INT_MAX)
     {
         return false;
     }


_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
