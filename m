Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C24A606A32D
	for <openvpn-devel@archiver.kernel.org>; Tue,  1 Dec 2026 14:22:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=DO2+r1Uu;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=TF3fmv3V;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=QyPhxh4x
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Cc:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:References:In-Reply-To:To:From:Message-Id:
	Date:Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=55J3GBo6i+rG2ZqF+ASvzSx4dcZZexBZMqMPhHmQSrg=; b=DO2+r1Uuezc+Rg
	ynw5/PALAqyopS0MZzd6/z+peCprQ2D2bjDrVrzOYLBbHtHHdjyiRNun77FOK6wpYUoJ3olmCtHXc
	pnQbiJ8h/12LosB46P8MTDwcH2KZV1+YPFJNy3sq9OD0m2/Y1uCfhc1YRvUqji5d1p9lLzOLyxJn0
	pUg=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xYOk8-000000001Hl-0jdF;
	Tue, 01 Dec 2026 14:22:04 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@chekov.greenie.muc.de>)
 id 1xYOk7-000000001Hf-0TuV for openvpn-devel@lists.sourceforge.net;
 Tue, 01 Dec 2026 14:22:03 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=References:In-Reply-To:Subject:Cc:To:From:
 Message-Id:Date:Sender:Reply-To:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=4F67TmoJAoJTM4gu1pUuzSROHiJuCSMyUCOTmJttLoE=; b=T
 F3fmv3Vf0khJq+SJFVH7VWnpXGv2w2OFZ7lFy281dn7unTtVYvBHfjapHuLnHMpxSPNeff1UZKcj3
 VAicVFY0nF1PaIG7vm76XFfiU3oubVSXsoTdtD/+iBV+srj+/qX5ckMd6cHkBjEFyQhL2ZeEoZcB+
 odG2fluxbgPuUARM=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=References:In-Reply-To:Subject:Cc:To:From:Message-Id:Date:Sender:Reply-To
 :MIME-Version:Content-Type:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=4F67TmoJAoJTM4gu1pUuzSROHiJuCSMyUCOTmJttLoE=; b=QyPhxh4xs8oE2oxNptC/GoWXPE
 aR4rHgzChluikW7eGZgv6x1b3yPE2Sc4Juao6+8UdNCbPTFIfGERPinsa20S9/fu/z75S4YkAjb53
 5hOSr4Odau+7/9RM/gJTkkQJmmVsHgOxJ3jIUg8AYLAoLT4kM2IG096qe3/1Ox3XUr9E=;
Received: from chekov.greenie.muc.de ([193.149.48.178])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xYOk4-0000000051J-3cO3 for openvpn-devel@lists.sourceforge.net;
 Tue, 01 Dec 2026 14:22:03 +0000
Received: from chekov.greenie.muc.de (localhost [IPv6:0:0:0:0:0:0:0:1])
 by chekov.greenie.muc.de (8.18.2/8.18.1) with ESMTP id 6B1ELsUq065168;
 Tue, 1 Dec 2026 15:21:54 +0100 (CET)
 (envelope-from gert@chekov.greenie.muc.de)
Received: (from gert@localhost)
 by chekov.greenie.muc.de (8.18.2/8.18.1/Submit) id 6B1ELsSZ065167;
 Tue, 1 Dec 2026 15:21:54 +0100 (CET) (envelope-from gert)
Date: Tue, 1 Dec 2026 15:21:54 +0100 (CET)
Message-Id: <202612011421.6B1ELsSZ065167@chekov.greenie.muc.de>
From: Gert Doering <gert@greenie.muc.de>
To: Razvan Cojocaru <razvanc@mailbox.org>
X-Patchwork-State: Accepted
In-Reply-To: <20261130221558.27057-1-gert@greenie.muc.de>
References: <20261130221558.27057-1-gert@greenie.muc.de>
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xYOk4-0000000051J-3cO3
Subject: [Openvpn-devel] [PATCH applied] Re: CMake: drop the no-op
 --wrap=parse_line for test_networking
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Seems this is not needed indeed... but not relevant for 2.7, so master only.

Your patch has been applied to the master branch.

commit 7d4351e84b4c3b204448de76ea5b8ce834515a65
Author: Razvan Cojocaru
Date:   Mon Nov 30 23:15:53 2026 +0100

     CMake: drop the no-op --wrap=parse_line for test_networking

     Signed-off-by: Razvan Cojocaru <razvanc@mailbox.org>
     Acked-by: Frank Lichtenheld <frank@lichtenheld.com>
     Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2368
     Message-Id: <20261130221558.27057-1-gert@greenie.muc.de>
     URL: https://www.mail-archive.com/openvpn-devel@lists.sourceforge.net/msg42290.html
     Signed-off-by: Gert Doering <gert@greenie.muc.de>


--
kind regards,

Gert Doering



_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
