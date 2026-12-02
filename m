Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB2BE606A31A
	for <openvpn-devel@archiver.kernel.org>; Wed,  2 Dec 2026 08:12:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=dQsgnGjo;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=S7X2BELU;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=JqLyTp5w
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Cc:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:References:In-Reply-To:To:From:Message-Id:
	Date:Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=cB516jbtUYX6fkRZ+rtv6eW048o1ZqzQX4n4FbrOW0A=; b=dQsgnGjogQczpz
	yuqGOMlzcTYU69vq9mJsg6Mtz3iu7EyPDJqTDrV60Q/sCyP32GBpNGJaM8XAhFztruNT5UMzGob+C
	GMFzHAAcnKCYs722PvIwum7FnStnwbilD3JoRywuqrnHVzCewuGFV0z4t7oMmOVkATgYTtC1IfS5+
	47A=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xYfS7-000000000ap-1w4y;
	Wed, 02 Dec 2026 08:12:35 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@chekov.greenie.muc.de>)
 id 1xYfRq-000000000aZ-3vNP for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 08:12:18 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=References:In-Reply-To:Subject:Cc:To:From:
 Message-Id:Date:Sender:Reply-To:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=Sz1oRVOFumAmqDf6pXlFIPqMG6E/DWeerCETnLMXB58=; b=S
 7X2BELUf+J/HNY7a1tLNqKAfhTIuDt/Bw6VCLBfH9yS3QOHzPHpfhY0/wbehdGCJL0RnYUUFP5Dl6
 fr5uWIXZ8Yy+VJysed+sMxeNo+25Cm1wWMZTayO4sp182esofqs6I0T/+Yd8k2WkQOPiey/NeU4ko
 ziXbTHx+XOB9edt8=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=References:In-Reply-To:Subject:Cc:To:From:Message-Id:Date:Sender:Reply-To
 :MIME-Version:Content-Type:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Sz1oRVOFumAmqDf6pXlFIPqMG6E/DWeerCETnLMXB58=; b=JqLyTp5wcXFZ+ZQGHyHlzzm2FP
 aF1EIdp1oMJNrgJIRt0kbg8pNaCouBQ4nK4Bg4mk5OIeEEupfOO6Ga4A5jZlX360I5OJijoRB+fdD
 BuycHyn7jXtVSGaYZvX+vZUAwqUsZb33acTLUwAzSWWU469VTBu50Pl+dY6Qub9v1cBE=;
Received: from chekov.greenie.muc.de ([193.149.48.178])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xYfRn-000000004lv-0C8m for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 08:12:17 +0000
Received: from chekov.greenie.muc.de (localhost [IPv6:0:0:0:0:0:0:0:1])
 by chekov.greenie.muc.de (8.18.2/8.18.1) with ESMTP id 6B28C2Y9099942;
 Wed, 2 Dec 2026 09:12:02 +0100 (CET)
 (envelope-from gert@chekov.greenie.muc.de)
Received: (from gert@localhost)
 by chekov.greenie.muc.de (8.18.2/8.18.1/Submit) id 6B28C1LF099941;
 Wed, 2 Dec 2026 09:12:01 +0100 (CET) (envelope-from gert)
Date: Wed, 2 Dec 2026 09:12:01 +0100 (CET)
Message-Id: <202612020812.6B28C1LF099941@chekov.greenie.muc.de>
From: Gert Doering <gert@greenie.muc.de>
To: Frank Lichtenheld <frank@lichtenheld.com>
X-Patchwork-State: Accepted
In-Reply-To: <20261201203831.4783-1-gert@greenie.muc.de>
References: <20261201203831.4783-1-gert@greenie.muc.de>
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xYfRn-000000004lv-0C8m
Subject: [Openvpn-devel] [PATCH applied] Re: fdmisc: Avoid sign conversion
 warning on Windows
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

An easy one to warm up the fingers before starting serious work...
(muttering something about stupid compilers and "constants shouldn't be
so hard to evaluate whether they would cause sign issues on a function
call").

Your patch has been applied to the master branch.

commit 00976361424c91638c94b4f81f8e952f887b4b16
Author: Frank Lichtenheld
Date:   Tue Dec 1 21:38:26 2026 +0100

     fdmisc: Avoid sign conversion warning on Windows

     Signed-off-by: Frank Lichtenheld <frank@lichtenheld.com>
     Acked-by: Razvan Cojocaru <razvanc@mailbox.org>
     Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2379
     Message-Id: <20261201203831.4783-1-gert@greenie.muc.de>
     URL: https://www.mail-archive.com/openvpn-devel@lists.sourceforge.net/msg42325.html
     Signed-off-by: Gert Doering <gert@greenie.muc.de>


--
kind regards,

Gert Doering



_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
