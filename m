Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE345606A31A
	for <openvpn-devel@archiver.kernel.org>; Wed,  2 Dec 2026 11:53:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=RaiUd+P2;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Kig3vVt5;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=gw4SGUSR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=XOqbtD0DIAKt9mcoRaKCCZROmjwC3Gicj5RWYbHGHxQ=; b=RaiUd+P2xzGsIT
	DPRjpBCdm276N8nARZXF2wqPD9dFS1E6FxNpnWElF/8YEXzxN3w+mWnNZow6Dps4pADmN2jklYXq1
	WT7VsXOvwNYWSGVc5wiZ4/I7kCrnvSDquyUv2ejj7M9ZeYNMb2X9p6L5nOvDR10uiKVBONYVUTsuW
	vIA=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xYitc-000000005jl-3cV8;
	Wed, 02 Dec 2026 11:53:12 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@blue4.greenie.muc.de>)
 id 1xYitb-000000005jf-3DWn for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 11:53:11 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=pZOYYwMKBpTF//MkqS3YRpQkWCRcQrOaU/WUG4ixh0k=; b=Kig3vVt5lk/jGs/9HN2Ep4R4Xl
 fM+vlsoMvC40TNrE7ygx1tr6jBpi08qUotkc5S3ymQRvCT0m25+I6bjRqHljvk8iUVC2dLwRDYNfG
 4J29t2HUep3MCY2q/MVUIzSfKp60bE5aiHKGsNu2Ynr43YQczMigZlGVhw/2Fw8zd8nY=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=pZOYYwMKBpTF//MkqS3YRpQkWCRcQrOaU/WUG4ixh0k=; b=gw4SGUSRB2eD9S490B+ncTsGTm
 NEcBc4nfu0PHxZ7P85I/Y3e2nQfPsjfZzBg8Z2EGEhyPKM/N6Q/KbZT4BmF6LENaz4OHwaFZExen9
 jFpmW/x21C+2kzSYED2XFulSw1hGJqAS18jNEGGj6Nb21zoN+SuJ6utHb9B+/gapV77k=;
Received: from [193.149.48.129] (helo=blue.greenie.muc.de)
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xYita-0000000027Y-01Ps for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 11:53:11 +0000
Received: from blue.greenie.muc.de (localhost [127.0.0.1])
 by blue.greenie.muc.de (8.18.1/8.18.1) with ESMTP id 6B2Br3Fk000896
 for <openvpn-devel@lists.sourceforge.net>; Wed, 2 Dec 2026 12:53:03 +0100
Received: (from gert@localhost)
 by blue.greenie.muc.de (8.18.2/8.18.1/Submit) id 6B2Br358000894
 for openvpn-devel@lists.sourceforge.net; Wed, 2 Dec 2026 12:53:03 +0100
From: Gert Doering <gert@greenie.muc.de>
To: openvpn-devel@lists.sourceforge.net
Date: Wed,  2 Dec 2026 12:52:56 +0100
Message-ID: <20261202115302.879-1-gert@greenie.muc.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <gerrit.1796205990000.I24d3e80182e4121b3d84c3bdc07d3172f872da8f@gerrit.openvpn.net>
References: <gerrit.1796205990000.I24d3e80182e4121b3d84c3bdc07d3172f872da8f@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 1.3 (+)
X-Headers-End: 1xYita-0000000027Y-01Ps
Subject: [Openvpn-devel] [PATCH v1] Add cast to BN_num_bytes return value
 for AWS-LC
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

From: Max Fillinger <maximilian.fillinger@sentyron.com>

The return value of BN_num_bytes is int in OpenSSL but unsigned int in
AWS-LC. This caused a compiler warning, and causes builds with
-Werror=sign-conversion to fail. This commit casts the return value to
unsigned int.

Change-Id: I24d3e80182e4121b3d84c3bdc07d3172f872da8f
Signed-off-by: Max Fillinger <maximilian.fillinger@sentyron.com>
Acked-by: Razvan Cojocaru <razvanc@mailbox.org>
Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2389
---

This change was reviewed on Gerrit and approved by at least one
developer. I request to merge it to master.

Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2389
This mail reflects revision 1 of this Change.

Acked-by according to Gerrit (reflected above):
Razvan Cojocaru <razvanc@mailbox.org>

        
diff --git a/src/openvpn/ssl_verify_openssl.c b/src/openvpn/ssl_verify_openssl.c
index ee29691..ab3c872 100644
--- a/src/openvpn/ssl_verify_openssl.c
+++ b/src/openvpn/ssl_verify_openssl.c
@@ -61,7 +61,11 @@
     BIGNUM *bn_serial = ASN1_INTEGER_to_BN(asn1_i, NULL);
     if (bn_serial != NULL)
     {
-        int size = BN_num_bytes(bn_serial);
+        /* Cast the return value of BN_num_bytes to unsigned int because it is
+         * int in OpenSSL and unsigned int in AWS-LC. The return value of
+         * BN_num_bytes should never be negative, and if it is, the cast will
+         * turn it into an unacceptably large value which will fail this check. */
+        unsigned int size = (unsigned int)BN_num_bytes(bn_serial);
         size_ok = size <= MAX_SERIAL_SIZE;
     }
     BN_free(bn_serial);


_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
