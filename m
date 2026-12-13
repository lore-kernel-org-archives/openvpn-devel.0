Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 365DB606A327
	for <openvpn-devel@archiver.kernel.org>; Sun, 13 Dec 2026 17:11:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=eTtY5M3S;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=ZnGCurTH;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=bdH8wz57
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Cc:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:References:In-Reply-To:To:From:Message-Id:
	Date:Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=hYQsUA260n2/zWhboj6h3JWUK4+DpgZZlcpZ+KMYa8A=; b=eTtY5M3SpLITIf
	N1y2kOwJX7HSIbGTqZwz8BvZbHxubnVslhnyxMKHQ7egzHrwvoh6spmji156d+LQMAyU7d/gZ/UOn
	6HIyTAiPZwksT49jvB9RWmldaKmkP4XTWm6qKt5T4X5w+PgmG4NIneFS5K6snSIb0xIdPu+hugd7D
	92M=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xcn6r-000000004Ro-1tn8;
	Sun, 13 Dec 2026 17:11:41 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@chekov.greenie.muc.de>)
 id 1xcn6Z-000000004Pv-1GjI for openvpn-devel@lists.sourceforge.net;
 Sun, 13 Dec 2026 17:11:23 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=References:In-Reply-To:Subject:Cc:To:From:
 Message-Id:Date:Sender:Reply-To:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=mHPT77RtsLqYvfkFxW5NWl5bXjvAlzszpGaaOpIm95Q=; b=Z
 nGCurTHmK00baay43KBC6NZGtqJ89VkCtljQmUiVTd11LZvDIB42DH39SQa7SJjUa5IW/Qw1kVg9A
 nMFXf9o13GXOV2yJv3rM0I4kcdwXlci+IUleeWcRmSvWZDA2hblYYgcz3SxTCh3lXCm4zQFzwp4Bd
 HNfiv9VrmjNPq4VQ=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=References:In-Reply-To:Subject:Cc:To:From:Message-Id:Date:Sender:Reply-To
 :MIME-Version:Content-Type:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=mHPT77RtsLqYvfkFxW5NWl5bXjvAlzszpGaaOpIm95Q=; b=bdH8wz57V1g/7as1j6yqVQc1Wz
 q6uufoCl/xVEdxxtTrTdmKpsMPlX+eVnG6XLUmXj6EC+6iPGwtB2AskggmSRzYyjH3Sq9uu6KJLm3
 S1XLgu8fYoNYK2/TyCIWFnrn+D83YmPOW7xQonLKelFrdSFfb2FJvJq5gGX5gPmenepM=;
Received: from chekov.greenie.muc.de ([193.149.48.178])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xcn6L-000000006SO-0Sst for openvpn-devel@lists.sourceforge.net;
 Sun, 13 Dec 2026 17:11:10 +0000
Received: from chekov.greenie.muc.de (localhost [IPv6:0:0:0:0:0:0:0:1])
 by chekov.greenie.muc.de (8.18.2/8.18.1) with ESMTP id 6BDHB2Ud089545;
 Sun, 13 Dec 2026 18:11:02 +0100 (CET)
 (envelope-from gert@chekov.greenie.muc.de)
Received: (from gert@localhost)
 by chekov.greenie.muc.de (8.18.2/8.18.1/Submit) id 6BDHB1AO089538;
 Sun, 13 Dec 2026 18:11:01 +0100 (CET) (envelope-from gert)
Date: Sun, 13 Dec 2026 18:11:01 +0100 (CET)
Message-Id: <202612131711.6BDHB1AO089538@chekov.greenie.muc.de>
From: Gert Doering <gert@greenie.muc.de>
To: Lev Stipakov <lev@openvpn.net>
X-Patchwork-State: Accepted
In-Reply-To: <20261211152719.20642-1-gert@greenie.muc.de>
References: <20261211152719.20642-1-gert@greenie.muc.de>
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xcn6L-000000006SO-0Sst
Subject: [Openvpn-devel] [PATCH applied] Re: probe: Add probe-result ranking
 for server selection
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is another of these infrastructure patches that don't actually *do*
anything yet... but it has been reviewed very throroughly, and it has
unit tests, and those seem to all agree that "this is the code that we
want" :-) - and according to BB, even the integers and the consts are
now what the machine wants.

Can't wait to see the puzzle pieces fit together ;-)

Your patch has been applied to the master branch.

commit a5c6b468deb3c037a646e4355af0681f52549081
Author: Lev Stipakov
Date:   Fri Dec 11 16:27:13 2026 +0100

     probe: Add probe-result ranking for server selection

     Signed-off-by: Lev Stipakov <lev@openvpn.net>
     Acked-by: Steffan Karger <steffan@karger.me>
     Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/1746
     Message-Id: <20261211152719.20642-1-gert@greenie.muc.de>
     URL: https://lore.kernel.org/openvpn-devel/20261211152719.20642-1-gert@greenie.muc.de
     Signed-off-by: Gert Doering <gert@greenie.muc.de>


--
kind regards,

Gert Doering



_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
