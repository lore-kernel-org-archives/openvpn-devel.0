Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5DED606A31D
	for <openvpn-devel@archiver.kernel.org>; Sun, 13 Dec 2026 16:39:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=TbIq9+uK;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Fat/OR3v;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=kDMuK03T
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Cc:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:References:In-Reply-To:To:From:Message-Id:
	Date:Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=4TSzQKhOYqRpAXCwV1s8m+SJpz7bVc2eiqrTtPH6fyc=; b=TbIq9+uKwGchKz
	cNWmTaylZwaDH/DI0kL2J3Ah10i5zfeEsGvKn11pmHRWgdF8sBRiVss2Nej19+91T5IzqYM4Ff6KD
	gkALAU3QJVCHyOoh8+75gui1R1JQ7V2dxwvGBa6BV79KU3s+KD68B/pLB0HaeNKfoHWr6odk1VVbi
	lmI=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xcmbd-000000001uK-3jfd;
	Sun, 13 Dec 2026 16:39:25 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@chekov.greenie.muc.de>)
 id 1xcmbc-000000001uD-26oo for openvpn-devel@lists.sourceforge.net;
 Sun, 13 Dec 2026 16:39:24 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=References:In-Reply-To:Subject:Cc:To:From:
 Message-Id:Date:Sender:Reply-To:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=06jkHt2Wxq73rQQlAoEUlVd0tcDC+ad7yl1/0gvi4Yg=; b=F
 at/OR3v+V4wTBCv0FlWtbae3GEXnHwcmhCbL1EXHRajqaY1kxLespgzGz/RL1YVyRepvAOhPC0ASI
 yBSn6bA5s/nDr6xnAt3b2RN9uuiW7kH3e/2QaPGzaCXgY6M0PG1nzgEXdhmL4eeypHDPMA6PNt4Tu
 onSBw+q998pmMj/4=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=References:In-Reply-To:Subject:Cc:To:From:Message-Id:Date:Sender:Reply-To
 :MIME-Version:Content-Type:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=06jkHt2Wxq73rQQlAoEUlVd0tcDC+ad7yl1/0gvi4Yg=; b=kDMuK03TIu61BiSjaRSKjHsZc2
 SQMunKHspmxBpPZ1g2kGclgptgGMz4cHZccJu3LxTywmIu0dpqU53XWi0v39PNWqS8cHrVPu6I27I
 b6yjgHFWefv3Xm1jPDrB/YibOWWMvBN32AFHAOMG/eV/fy5G0R4loruEBgGzNPkgmzMQ=;
Received: from chekov.greenie.muc.de ([193.149.48.178])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xcmba-000000007s3-3SA6 for openvpn-devel@lists.sourceforge.net;
 Sun, 13 Dec 2026 16:39:24 +0000
Received: from chekov.greenie.muc.de (localhost [IPv6:0:0:0:0:0:0:0:1])
 by chekov.greenie.muc.de (8.18.2/8.18.1) with ESMTP id 6BDGd7I7084619;
 Sun, 13 Dec 2026 17:39:07 +0100 (CET)
 (envelope-from gert@chekov.greenie.muc.de)
Received: (from gert@localhost)
 by chekov.greenie.muc.de (8.18.2/8.18.1/Submit) id 6BDGd7lT084618;
 Sun, 13 Dec 2026 17:39:07 +0100 (CET) (envelope-from gert)
Date: Sun, 13 Dec 2026 17:39:07 +0100 (CET)
Message-Id: <202612131639.6BDGd7lT084618@chekov.greenie.muc.de>
From: Gert Doering <gert@greenie.muc.de>
To: Frank Lichtenheld <frank@lichtenheld.com>
X-Patchwork-State: Accepted
In-Reply-To: <20261211085834.13580-1-gert@greenie.muc.de>
References: <20261211085834.13580-1-gert@greenie.muc.de>
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xcmba-000000007s3-3SA6
Subject: [Openvpn-devel] [PATCH applied] Re: tun_afunix: Use size_t for
 read/write to avoid warnings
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

Looks very reasonable, and both BB and Razvan agree :-)

mail-archive.org is still hit and miss, so linking to Lore again.

Your patch has been applied to the master branch.

commit b2e286bae62a1f3dc478ec80927dd394e19ac609
Author: Frank Lichtenheld
Date:   Fri Dec 11 09:58:29 2026 +0100

     tun_afunix: Use size_t for read/write to avoid warnings

     Signed-off-by: Frank Lichtenheld <frank@lichtenheld.com>
     Acked-by: Razvan Cojocaru <razvanc@mailbox.org>
     Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2417
     Message-Id: <20261211085834.13580-1-gert@greenie.muc.de>
     URL: https://lore.kernel.org/openvpn-devel/20261211085834.13580-1-gert@greenie.muc.de
     Signed-off-by: Gert Doering <gert@greenie.muc.de>


--
kind regards,

Gert Doering



_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
