Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E96FF606A32D
	for <openvpn-devel@archiver.kernel.org>; Fri, 18 Dec 2026 11:10:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=nEcLMSHY;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=m+3YgusW;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=GoCMWs0J
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Cc:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:References:In-Reply-To:To:From:Message-Id:
	Date:Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=5ntK9AkvNYj/E7YzjIhl7cX+JXA61+H96SXziS6E1KA=; b=nEcLMSHYgvtKQ2
	eQK/yB9xfivLpel//Xf57JCpIxVlzq6vs3Vi7rCTQ5564nA5W72Bioj6rD1DlxWrlbsXH7ms5igTM
	h9G8blKiWsS9rzELCHU0s3nAyVCs6IUvaR9JmkucrXGFDHuMLrgM0u+Op1NaR+xVHLEIbFTDTpt1n
	YHw=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xeVqs-00000000659-2YVu;
	Fri, 18 Dec 2026 11:10:18 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@chekov.greenie.muc.de>)
 id 1xeVqr-00000000653-2Jyl for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 11:10:17 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=References:In-Reply-To:Subject:Cc:To:From:
 Message-Id:Date:Sender:Reply-To:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=PyQMtzF0khCNSs9zVC+MnRbYdaQfF9LAbmYscBNkbmM=; b=m
 +3YgusWA6/PFuE9+9ZCSTz1lkK6qWia9qURpUiUeqgmROZDeTGIMDg8mu6fGb4XS5ksnahA43GAwR
 +qug5oedsklKG+n/XOt9+KxZsyK18hFACkEAJ0IU+wm1vyULuRbBceTftniWMKF1l6hx1o/4oH9OJ
 v7hfH4FAg57HFCW8=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=References:In-Reply-To:Subject:Cc:To:From:Message-Id:Date:Sender:Reply-To
 :MIME-Version:Content-Type:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=PyQMtzF0khCNSs9zVC+MnRbYdaQfF9LAbmYscBNkbmM=; b=GoCMWs0JO3KsCBiq6JwF4otJf7
 MI3ds1th7opz62eopbPff75IVnoNoqGua9UfBqCLc6Yu7zj/jJJSbjJxEDaheg3chZ8kRoqjsBexU
 vbkjcxqK9NqAUvAUQJTXsBQjxcAMM69cakNB41xgrwtxPyaTba2kDT26/sjyHTlayBAE=;
Received: from chekov.greenie.muc.de ([193.149.48.178])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xeVqn-0000000025W-0jRd for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 11:10:17 +0000
Received: from chekov.greenie.muc.de (localhost [IPv6:0:0:0:0:0:0:0:1])
 by chekov.greenie.muc.de (8.18.2/8.18.1) with ESMTP id 6BIBA6RP098049;
 Fri, 18 Dec 2026 12:10:06 +0100 (CET)
 (envelope-from gert@chekov.greenie.muc.de)
Received: (from gert@localhost)
 by chekov.greenie.muc.de (8.18.2/8.18.1/Submit) id 6BIBA6Lj098046;
 Fri, 18 Dec 2026 12:10:06 +0100 (CET) (envelope-from gert)
Date: Fri, 18 Dec 2026 12:10:06 +0100 (CET)
Message-Id: <202612181110.6BIBA6Lj098046@chekov.greenie.muc.de>
From: Gert Doering <gert@greenie.muc.de>
To: Razvan Cojocaru <razvanc@mailbox.org>
X-Patchwork-State: Accepted
In-Reply-To: <20261215123906.28129-1-gert@greenie.muc.de>
References: <20261215123906.28129-1-gert@greenie.muc.de>
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xeVqn-0000000025W-0jRd
Subject: [Openvpn-devel] [PATCH applied] Re: ssl: don't report a missing
 string length as success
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
X-Spam-Status: No, score=-10.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thanks.  Another well-spotted old-code weirdness... 

Bugfix (though this needs ill intent to trigger, I think, and I'm fairly
sure that with "1 byte username, 1 byte password" nothing bad will happen),
so "master and 2.7".  Tested 2.7 on a local t_client test run, which does
excercise this code.

Your patch has been applied to the master and release/2.7 branch.

commit a1f7c31978bf0e7676c8d4f0d8b5506b49ec91b7 (master)
commit 252710d5e92f2cdf6c5a38ad0f0e1c2cb0016240 (release/2.7)
Author: Razvan Cojocaru
Date:   Tue Dec 15 13:39:01 2026 +0100

     ssl: don't report a missing string length as success

     Signed-off-by: Razvan Cojocaru <razvanc@mailbox.org>
     Acked-by: Frank Lichtenheld <frank@lichtenheld.com>
     Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2397
     Message-Id: <20261215123906.28129-1-gert@greenie.muc.de>
     URL: https://lore.kernel.org/openvpn-devel/20261215123906.28129-1-gert@greenie.muc.de
     Signed-off-by: Gert Doering <gert@greenie.muc.de>


--
kind regards,

Gert Doering



_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
