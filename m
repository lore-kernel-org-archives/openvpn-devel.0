Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93306606A322
	for <openvpn-devel@archiver.kernel.org>; Sun,  6 Dec 2026 19:37:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Td6hvHGB;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Ak6oigFM;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=UETa59/A
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Cc:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:References:In-Reply-To:To:From:Message-Id:
	Date:Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=pBlCma0Y+lTMwMRSdB5/+ltoZfM6xq6ufe1qHbZI9RY=; b=Td6hvHGBLvk0dh
	Uzp3PEqqjiouTap5TQAgzymOLGDPsfCn1LDCm/wO6qpmLrvECBn+pA7EdBneIbNi5O1qJ9XmbgAsx
	tAksG0jAoFCS4wLw5H8kyVM0eURW7V+rIjpLSSh+P8snhyNaLLvc/91ZAd73qbi4eYhfH7qeN7nX0
	tIM=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xaI3H-0000000056W-0glQ;
	Sun, 06 Dec 2026 19:37:39 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@chekov.greenie.muc.de>)
 id 1xaI3D-0000000056N-2lLj for openvpn-devel@lists.sourceforge.net;
 Sun, 06 Dec 2026 19:37:35 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=References:In-Reply-To:Subject:Cc:To:From:
 Message-Id:Date:Sender:Reply-To:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=hGmhw9LHuYDzvqC+BYZ4YFXgwc2w90Pa1eCfFI1enos=; b=A
 k6oigFMRTgn+CoFlWAn3M8T2Ja1uay1tkRpm9ChAA1jnyVHlju6iv3FDKYtN+qbUwu00xIp1DerJA
 kFJa/yGKx/ldt0j40JqLxbSUuEeu/fG53h4gnEZpeS8cRJVCcU0rlUlnCQNWB8d5HfR5F53YEexOc
 o5cdw8LKz8KTk8ds=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=References:In-Reply-To:Subject:Cc:To:From:Message-Id:Date:Sender:Reply-To
 :MIME-Version:Content-Type:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=hGmhw9LHuYDzvqC+BYZ4YFXgwc2w90Pa1eCfFI1enos=; b=UETa59/AbbRv/URzVkWQgo8Xva
 6FdSzeezq18tfGYDtKowJYGKcEuZu1KYb9uOO7v8s0n5mUc5w/acl4L/JOnu4PGb2vq7uMh5Fe6Wd
 KlyfsvE0n7CLrdRmaD0iq+v8OHm6Gd7LVBcGLBYvlKK7ZyzM8/aJ3/eA7BweFOiB1tsk=;
Received: from chekov.greenie.muc.de ([193.149.48.178])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xaI3B-000000003AM-3gYj for openvpn-devel@lists.sourceforge.net;
 Sun, 06 Dec 2026 19:37:35 +0000
Received: from chekov.greenie.muc.de (localhost [IPv6:0:0:0:0:0:0:0:1])
 by chekov.greenie.muc.de (8.18.2/8.18.1) with ESMTP id 6B6JbRHp072190;
 Sun, 6 Dec 2026 20:37:27 +0100 (CET)
 (envelope-from gert@chekov.greenie.muc.de)
Received: (from gert@localhost)
 by chekov.greenie.muc.de (8.18.2/8.18.1/Submit) id 6B6JbQ67072189;
 Sun, 6 Dec 2026 20:37:26 +0100 (CET) (envelope-from gert)
Date: Sun, 6 Dec 2026 20:37:26 +0100 (CET)
Message-Id: <202612061937.6B6JbQ67072189@chekov.greenie.muc.de>
From: Gert Doering <gert@greenie.muc.de>
To: Razvan Cojocaru <razvanc@mailbox.org>
X-Patchwork-State: Accepted
In-Reply-To: <20261206191917.26574-1-gert@greenie.muc.de>
References: <20261206191917.26574-1-gert@greenie.muc.de>
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xaI3B-000000003AM-3gYj
Subject: [Openvpn-devel] [PATCH applied] Re: auth-pam: fix build of
 searchandreplace() trailing text copy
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
X-Spam-Status: No, score=-9.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Silly me, and thanks for quickly sending a fix.

With this one, and the two AWSLC patches, all CI systems should be 
all green again for release/2.7 (tested for GHA, expecting green for BB).

Your patch has been applied to the release/2.7 branch.

commit a43ffa9ad10a26be9a4a66184ca556898408c87b (release/2.7)
Author: Razvan Cojocaru
Date:   Sun Dec 6 20:19:12 2026 +0100

     auth-pam: fix build of searchandreplace() trailing text copy

     Signed-off-by: Razvan Cojocaru <razvanc@mailbox.org>
     Acked-by: Gert Doering <gert@greenie.muc.de>
     Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2412
     Message-Id: <20261206191917.26574-1-gert@greenie.muc.de>
     URL: https://www.mail-archive.com/openvpn-devel@lists.sourceforge.net/msg42514.html
     Signed-off-by: Gert Doering <gert@greenie.muc.de>


--
kind regards,

Gert Doering



_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
