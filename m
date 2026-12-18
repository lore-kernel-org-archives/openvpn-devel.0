Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3FA3606A33A
	for <openvpn-devel@archiver.kernel.org>; Fri, 18 Dec 2026 13:08:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=eouB1c5A;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Ufy8PK+7;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=lq89z2n2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Cc:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:References:In-Reply-To:To:From:Message-Id:
	Date:Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=tmJowy60g/Xd/hCXsveORYrARGCb7gOYeW678kCjUOU=; b=eouB1c5AXUMiJz
	5wdnAUrvliX3psXJ/+sD8IEnKmrlabeN0E64qITAyhjDBwNqEZaLu0xk8KgKLvvQQyu3rUu+qNeTV
	HefW51JW1sPJahJIqfCL4XYf55CKcox6DPPx1aQBIusawLmr6npm5G1xIzbP4Cuj2oLZnViQKv8Nz
	kpM=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xeXhD-000000005pn-1ELo;
	Fri, 18 Dec 2026 13:08:27 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@chekov.greenie.muc.de>)
 id 1xeXhB-000000005ph-2Fca for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 13:08:25 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=References:In-Reply-To:Subject:Cc:To:From:
 Message-Id:Date:Sender:Reply-To:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=7OoCOQ1ltrWyUH1auBCedZn2GDEShfAilExgvxad5Fk=; b=U
 fy8PK+7t+xcxeho5MmEZcGlr4UUxEXvgyx1JJZ7yrPQFB54e+kL3JYHmY86jbk6M3tUT7DHmOT5sY
 yawOdGO/aWHs6YM7iypMVsq77HPzLk+CL0CoK7QrGHrbB0q3eO2X9wkAJq3IBDEhVZt6AE5duk+Iz
 ZmWUoEGSKceBMfpk=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=References:In-Reply-To:Subject:Cc:To:From:Message-Id:Date:Sender:Reply-To
 :MIME-Version:Content-Type:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=7OoCOQ1ltrWyUH1auBCedZn2GDEShfAilExgvxad5Fk=; b=lq89z2n2WaxEeJFxEqbImJM+Go
 7vuC1X+1xaGootOupHbAeAAtVPFZxWCBi08Izqb+J18td9p/URaDJmfuzw1/JutBcsH63fhiPVjoh
 nt7eZBBe5STzBO7RBSW9wwxC0Z4tknpk+UmjbAwXYmdUurjB5wvYmFHlK5LiHwAZYJss=;
Received: from chekov.greenie.muc.de ([193.149.48.178])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xeXhA-000000004Pu-2Cme for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 13:08:25 +0000
Received: from chekov.greenie.muc.de (localhost [IPv6:0:0:0:0:0:0:0:1])
 by chekov.greenie.muc.de (8.18.2/8.18.1) with ESMTP id 6BID8GBc005972;
 Fri, 18 Dec 2026 14:08:16 +0100 (CET)
 (envelope-from gert@chekov.greenie.muc.de)
Received: (from gert@localhost)
 by chekov.greenie.muc.de (8.18.2/8.18.1/Submit) id 6BID8G9Y005971;
 Fri, 18 Dec 2026 14:08:16 +0100 (CET) (envelope-from gert)
Date: Fri, 18 Dec 2026 14:08:16 +0100 (CET)
Message-Id: <202612181308.6BID8G9Y005971@chekov.greenie.muc.de>
From: Gert Doering <gert@greenie.muc.de>
To: Nexory <St4yl3r30@hotmail.de>
X-Patchwork-State: Accepted
In-Reply-To: <20261215141945.5719-1-gert@greenie.muc.de>
References: <20261215141945.5719-1-gert@greenie.muc.de>
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xeXhA-000000004Pu-2Cme
Subject: [Openvpn-devel] [PATCH applied] Re: ssl_ncp: match IV_CIPHERS and
 IV_COMP_STUBv2 only at the start of a line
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

Well spotted, and thanks for your patch.

I have not tested this for real, just stared a bit at the code.  The
tests run by buildbot are all green (except for the spurious android fail,
caused by a libcmocka API change outside this change) - and there's stuff
that excercises the code here.  Plus, unit tests :-)

As the commit this builds on - 06ced3fd - is only in master, backporting
this to 2.7 makes no sense - there we still had the old, less sophisticated
IV_ parsing.

Your patch has been applied to the master branch.

commit 4d11f06717af79439f9216672ffe651c4388cbd2
Author: Nexory
Date:   Tue Dec 15 15:19:40 2026 +0100

     ssl_ncp: match IV_CIPHERS and IV_COMP_STUBv2 only at the start of a line

     Signed-off-by: Nexory <St4yl3r30@hotmail.de>
     Acked-by: Frank Lichtenheld <frank@lichtenheld.com>
     Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2408
     Message-Id: <20261215141945.5719-1-gert@greenie.muc.de>
     URL: https://lore.kernel.org/openvpn-devel/20261215141945.5719-1-gert@greenie.muc.de
     Signed-off-by: Gert Doering <gert@greenie.muc.de>


--
kind regards,

Gert Doering



_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
