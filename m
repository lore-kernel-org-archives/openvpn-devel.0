Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28CC8606A322
	for <openvpn-devel@archiver.kernel.org>; Fri,  4 Dec 2026 10:02:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=WkLP46wk;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=FTVUFbzc;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=X7lFjKzh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Cc:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:References:In-Reply-To:To:From:Message-Id:
	Date:Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=4E4BaQhWbncTmbMyyVd2zfBgMGOtxdX64wAxnl4QD08=; b=WkLP46wkTrtCYz
	8i8AjJRLfPW5n8NkHs4ast8tr5MrCKZLWSIOA9zbhilQVYYJSa1nSfAAgKdWXJcZEA6TBna6DHfZD
	Co75mpUjjKNxOp6Y1SGlVidwFT7DrlwYz23+8G/Nx2UlrujmjGFYXziL4xtGYpo/54AlJ/F/RgHAD
	I7I=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xZQ72-000000003xE-0jyN;
	Fri, 04 Dec 2026 10:01:56 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@chekov.greenie.muc.de>)
 id 1xZQ70-000000003x6-1HQk for openvpn-devel@lists.sourceforge.net;
 Fri, 04 Dec 2026 10:01:54 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=References:In-Reply-To:Subject:Cc:To:From:
 Message-Id:Date:Sender:Reply-To:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=40q0QTLjWbQ8Qy+bi2XtTsiso53Ds7NPhLgilV00UZI=; b=F
 TVUFbzcef/zL2jeFB6iwVb3AL7iJuj0AzaxXyN1Gc9PoGNg6I5UZ5WzAtVlqCANv0EiY1GhJnStg+
 jiqAq3C18OV7bjj4vlqZxFJ9yTWeRKEU6uVpIH6Bp6RavE8Am4TkBmIKQG/OXlO9ATqFlxWjauVsT
 AGWB1EA5/AA26wro=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=References:In-Reply-To:Subject:Cc:To:From:Message-Id:Date:Sender:Reply-To
 :MIME-Version:Content-Type:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=40q0QTLjWbQ8Qy+bi2XtTsiso53Ds7NPhLgilV00UZI=; b=X7lFjKzh/5xWcISSpzQMiZ8F2+
 LR4A14GOPvhKLVjwid8K30ZozJs21SkxIJeRmRK4r1bx/c8ydpDER9I8bpLTZNW7nUhtMrzQQoz1S
 qHKaIBFxCvn9FmaT7aST2vgI+itv1sM6G2rK/MGfZZcLf94JmdM6db7aWQpoWQnFfYsA=;
Received: from chekov.greenie.muc.de ([193.149.48.178])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xZQ6u-000000004w4-3KDM for openvpn-devel@lists.sourceforge.net;
 Fri, 04 Dec 2026 10:01:50 +0000
Received: from chekov.greenie.muc.de (localhost [IPv6:0:0:0:0:0:0:0:1])
 by chekov.greenie.muc.de (8.18.2/8.18.1) with ESMTP id 6B4A1Ztj004067;
 Fri, 4 Dec 2026 11:01:35 +0100 (CET)
 (envelope-from gert@chekov.greenie.muc.de)
Received: (from gert@localhost)
 by chekov.greenie.muc.de (8.18.2/8.18.1/Submit) id 6B4A1Z2L004066;
 Fri, 4 Dec 2026 11:01:35 +0100 (CET) (envelope-from gert)
Date: Fri, 4 Dec 2026 11:01:35 +0100 (CET)
Message-Id: <202612041001.6B4A1Z2L004066@chekov.greenie.muc.de>
From: Gert Doering <gert@greenie.muc.de>
To: Frank Lichtenheld <frank@lichtenheld.com>
X-Patchwork-State: Accepted
In-Reply-To: <20261203161321.11557-1-gert@greenie.muc.de>
References: <20261203161321.11557-1-gert@greenie.muc.de>
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xZQ6u-000000004w4-3KDM
Subject: [Openvpn-devel] [PATCH applied] Re: openssl_compat: Add
 X509_get0_serialNumber for OpenSSL 1.0.2
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
Cc: openvpn-devel@lists.sourceforge.net
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-9.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thanks for adding the compat to make Max' patch fully compatible with the
environment we want to support in 2.6 ;-)  - BB is partially happy, the
Debian 9 failures are gone  (macos still has complaints, but that seems to 
be ossl4 compat / drepreciation warnings).

Your patch has been applied to the release/2.6 branch.

commit 2817aa9ad9333cfa5ea06623b30008681b79b139
Author: Frank Lichtenheld
Date:   Thu Dec 3 17:13:16 2026 +0100

     openssl_compat: Add X509_get0_serialNumber for OpenSSL 1.0.2

     Signed-off-by: Frank Lichtenheld <frank@lichtenheld.com>
     Acked-by: Razvan Cojocaru <razvanc@mailbox.org>
     Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2406
     Message-Id: <20261203161321.11557-1-gert@greenie.muc.de>
     URL: https://www.mail-archive.com/openvpn-devel@lists.sourceforge.net/msg42409.html
     Signed-off-by: Gert Doering <gert@greenie.muc.de>


--
kind regards,

Gert Doering



_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
