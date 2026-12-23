Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C89BB606A31F
	for <openvpn-devel@archiver.kernel.org>; Wed, 23 Dec 2026 13:15:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=LFi00yhV;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=ZODWR0M0;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=SDwm/zm4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Cc:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:References:In-Reply-To:To:From:Message-Id:
	Date:Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/pVT5C+5cFxxYs1iF/+N2b2iTFa/8bkJ/1jOfWPh1Hk=; b=LFi00yhVCwUAGc
	HtAEZmVRZdwWLZoTnMowUVQI8EKUkJ7Io/oKSOzenvPq7KK+rU4aqOLpl7/QElqyI6NSwLjy/2xJy
	HS0NHAjrRimw+XqVdyfZPODs/l9jNYSs26JWZVzCdreHctFRU4Z+vpau5kTXwdKXzKJpUZDH+ElD8
	A50=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xgMC1-000000001OR-0Ulw;
	Wed, 23 Dec 2026 13:15:45 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@chekov.greenie.muc.de>)
 id 1xgMBp-000000001NX-2VkZ for openvpn-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 13:15:33 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=References:In-Reply-To:Subject:Cc:To:From:
 Message-Id:Date:Sender:Reply-To:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=VpbWAIdgbxMq2K1v33PAv2lNeyqIULm4LRxwXccaUyw=; b=Z
 ODWR0M0Jy0Kni1isVFvuAPhMr4myj8HSvt50F5t10NGOBKAf8F4H3H4glrjaondsJeBZI5Ojlf6Xb
 vabGAgh7y59AGu7PQ+rGhbXU2eKJBSNC0hsXQndgChaY+zlSLXgJucO6joBZIhGZYMJUTLm5tsTK6
 aP/eSPqrPvV2Z0gM=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=References:In-Reply-To:Subject:Cc:To:From:Message-Id:Date:Sender:Reply-To
 :MIME-Version:Content-Type:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=VpbWAIdgbxMq2K1v33PAv2lNeyqIULm4LRxwXccaUyw=; b=SDwm/zm4HKADrpTWNAhtSixbjd
 P8Hb2BtaBy1hMXPFNKxCfuAYyxleEfKC2asxIzj0kgLh9SsooAc3HgLSQ2yDovyVX3vtYj2zg8ko1
 oalnX99lCY/x64V607ZuYqyTTzdFSeMt7EsF/l8KTTVw9BJwB/FzgjzMV011ohd3t0Yc=;
Received: from chekov.greenie.muc.de ([193.149.48.178])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xgMBn-000000004ci-25xI for openvpn-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 13:15:33 +0000
Received: from chekov.greenie.muc.de (localhost [IPv6:0:0:0:0:0:0:0:1])
 by chekov.greenie.muc.de (8.18.2/8.18.1) with ESMTP id 6BNDFO3e036443;
 Wed, 23 Dec 2026 14:15:24 +0100 (CET)
 (envelope-from gert@chekov.greenie.muc.de)
Received: (from gert@localhost)
 by chekov.greenie.muc.de (8.18.2/8.18.1/Submit) id 6BNDFO45036442;
 Wed, 23 Dec 2026 14:15:24 +0100 (CET) (envelope-from gert)
Date: Wed, 23 Dec 2026 14:15:24 +0100 (CET)
Message-Id: <202612231315.6BNDFO45036442@chekov.greenie.muc.de>
From: Gert Doering <gert@greenie.muc.de>
To: Razvan Cojocaru <razvanc@mailbox.org>
X-Patchwork-State: Accepted
In-Reply-To: <20261223070503.8973-1-gert@greenie.muc.de>
References: <20261223070503.8973-1-gert@greenie.muc.de>
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xgMBn-000000004ci-25xI
Subject: [Openvpn-devel] [PATCH applied] Re: Free address lists by DNS cache
 ownership, not --preresolve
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
X-Spam-Status: No, score=-10.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

So it's not just the AIs that run into the same code issue at the same
time ;-) 

I have briefly looked at the changes, seem to make sense, but if Razvan
and Steffan already agree, and BB is green as well, everything has been
said anyway.  Lightly tested via GHA build and t_client runs (that do
not really run into this, as we don't test --preresolve and reconnect
-> note to self: test!)

This looks like we should fix it in release/2.7 as well ("memleak and
double free", even though --preresolve is one of the more rarely used
features...) - it does not trivially cherry-pick, because "resolve.c"
does not exist yet.  Can you do a backport, please?

Your patch has been applied to the master branch.

commit aabd19da9f98e24a8ca80d27f1b7ed2785a7d9b3
Author: Razvan Cojocaru
Date:   Wed Dec 23 08:04:57 2026 +0100

     Free address lists by DNS cache ownership, not --preresolve

     Signed-off-by: Razvan Cojocaru <razvanc@mailbox.org>
     Acked-by: Steffan Karger <steffan@karger.me>
     Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2180
     Message-Id: <20261223070503.8973-1-gert@greenie.muc.de>
     URL: https://lore.kernel.org/openvpn-devel/20261223070503.8973-1-gert@greenie.muc.de
     Signed-off-by: Gert Doering <gert@greenie.muc.de>


--
kind regards,

Gert Doering



_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
