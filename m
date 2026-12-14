Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E81E606A31D
	for <openvpn-devel@archiver.kernel.org>; Mon, 14 Dec 2026 17:16:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=RH5ikJ8i;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=edVuqPh/;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Jf8/YJSE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Cc:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:References:In-Reply-To:To:From:Message-Id:
	Date:Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=FzShHNvsbV3NW5vLspiEAVcorfOt9oUEiioa7nIAFVI=; b=RH5ikJ8iFppUF7
	vIfb5VES3drDKmvE1hlLN93uPnE3hQ1zvV7ABo46t0ecbCjNGaKOHlMsHbZFf8Wqso394aRDOFq2c
	27CzT9mo9jjINSONoZZ6UkyMcvSGmbFIDUH5Nh2RFiiiMM/5cVMM2J83rGO2ji++0/AtPABdK/F+o
	bLg=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xd9eu-000000000uF-24hZ;
	Mon, 14 Dec 2026 17:16:20 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@chekov.greenie.muc.de>)
 id 1xd9et-000000000u9-1c3c for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 17:16:19 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=References:In-Reply-To:Subject:Cc:To:From:
 Message-Id:Date:Sender:Reply-To:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=z+oXMUJRNjGJQziNaKZzyJn/UhZ88yV4SyrAVtQMikE=; b=e
 dVuqPh/ql3OSdz5i+uiR2AIbIKEu0Oy48swbckBWsYZQ6qAj/wUuOv+8eVKjx27tllC5nCQXcm8wm
 hSalG+Duu3h8UNy6wDsrfYXLmQ7Qx33sf1FsuTrj6VJP0dj4yi7IJt/FV7mYzuLOPoUSR66k7Bb2x
 7JQQy980D3PdCCCg=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=References:In-Reply-To:Subject:Cc:To:From:Message-Id:Date:Sender:Reply-To
 :MIME-Version:Content-Type:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=z+oXMUJRNjGJQziNaKZzyJn/UhZ88yV4SyrAVtQMikE=; b=Jf8/YJSE+emzt+uECY3bqNrJ22
 PaFWfLDNH8YWG55T1fcrnAomBQDIAcz/lAbNBEqcquDcbj5Tkt+QYibBnEwXqoM5AiMebVQgmdy75
 7xruaTFd/fWb41WqNytHBk0fyJX/aYb3TSYSSPrikopjKl/7Sqm8K08EpWjHRCNElbZo=;
Received: from chekov.greenie.muc.de ([193.149.48.178])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xd9eq-000000006SU-29eH for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 17:16:19 +0000
Received: from chekov.greenie.muc.de (localhost [IPv6:0:0:0:0:0:0:0:1])
 by chekov.greenie.muc.de (8.18.2/8.18.1) with ESMTP id 6BEHG6VC021041;
 Mon, 14 Dec 2026 18:16:06 +0100 (CET)
 (envelope-from gert@chekov.greenie.muc.de)
Received: (from gert@localhost)
 by chekov.greenie.muc.de (8.18.2/8.18.1/Submit) id 6BEHG6hW021040;
 Mon, 14 Dec 2026 18:16:06 +0100 (CET) (envelope-from gert)
Date: Mon, 14 Dec 2026 18:16:06 +0100 (CET)
Message-Id: <202612141716.6BEHG6hW021040@chekov.greenie.muc.de>
From: Gert Doering <gert@greenie.muc.de>
To: Pouria Mousavizadeh Tehrani <pouria@FreeBSD.org>
X-Patchwork-State: Accepted
In-Reply-To: <20261214142651.23304-1-gert@greenie.muc.de>
References: <20261214142651.23304-1-gert@greenie.muc.de>
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xd9eq-000000006SU-29eH
Subject: [Openvpn-devel] [PATCH applied] Re: metric: Enable support for
 route metric on FreeBSD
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
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thanks for your patch & your persistence, and apologies for being slow
on our end.  We now have a nicely improved FreeBSD (and DragonFly)
routing backend, with fib & metric support :-)

I'm a bit frustrated that this doesn't work for IPv6 - even though
the (FreeBSD 16) manpage's example for -metric is only showing IPv6...
- so this was clearly intended to work, but just doesn't (yet).  Maybe
I can find time to chase this more...

This is "new feature" and "needs infrastructure" so it only goes to
master for the time being.  Since FreeBSD 16 is not even released yet,
and we intend to release 2.8.0 "early 2027", I think this is acceptable.

Your patch has been applied to the master branch.

commit 6bb67953d1e2c60f216bc54778aee6b15e2cd47c
Author: Pouria Mousavizadeh Tehrani
Date:   Mon Dec 14 15:26:45 2026 +0100

     metric: Enable support for route metric on FreeBSD

     Signed-off-by: Pouria Mousavizadeh Tehrani <pouria@freebsd.org>
     Acked-by: Gert Doering <gert@greenie.muc.de>
     Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2411
     Message-Id: <20261214142651.23304-1-gert@greenie.muc.de>
     URL: https://lore.kernel.org/openvpn-devel/20261214142651.23304-1-gert@greenie.muc.de
     Signed-off-by: Gert Doering <gert@greenie.muc.de>


--
kind regards,

Gert Doering



_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
