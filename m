Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43CFA606A682
	for <openvpn-devel@archiver.kernel.org>; Sat,  5 Dec 2026 18:50:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=leyAC3n/;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=M0y1yKYS;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=HIOTuAEv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Cc:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:References:In-Reply-To:To:From:Message-Id:
	Date:Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=uujN2sWwKgRfCHCSMw/s6yW3guWmTA+b4TKDASs8X8s=; b=leyAC3n/e/aT5K
	xgPtQUSBEUSFurUkeuJwilR7oQAj5mxWTayoYZA3YIePZH49WhAHqGyseT1ZqErunBs88CeM6Lvcj
	/Y+39/CG4ZqG+4kLz/sYTLJnNKQrG67/XKAf72H4/TViwpIfIqPp9V+6SGBN8uJ55LmecBHsMJ4Nq
	0qo=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xZupr-000000001r5-28fa;
	Sat, 05 Dec 2026 18:50:15 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@chekov.greenie.muc.de>)
 id 1xZupp-000000001qn-2L0a for openvpn-devel@lists.sourceforge.net;
 Sat, 05 Dec 2026 18:50:13 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=References:In-Reply-To:Subject:Cc:To:From:
 Message-Id:Date:Sender:Reply-To:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=qynVxJ6yGWzbjJCOm8O5gXvZW5HLBiiPuz5sUdzxw8U=; b=M
 0y1yKYSe+UjInYZZ1GFi0lvnuqfjZxNAW7912E5sStreLP6iqyTpbMprHzpVgLlLYIAQEV917SBjJ
 gbaKChxtgTnGnSYHDSakhgRjIYv0oewVuQJu2VptjzdsJsSWUmaoENyIsnFn6wkB1/p8c7Dvxn8Yc
 lomqF6eTR9d/uWJ4=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=References:In-Reply-To:Subject:Cc:To:From:Message-Id:Date:Sender:Reply-To
 :MIME-Version:Content-Type:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=qynVxJ6yGWzbjJCOm8O5gXvZW5HLBiiPuz5sUdzxw8U=; b=HIOTuAEvd6M2a1UFFDskq9uuUF
 um1GqUGxGl9z8xH/UAGCnGaNRL1kP3ztiESJAhK5Hxz7c5imY1PuxVjSPUyBmMiTlOI/Q+tdUEdlq
 nezDewK01oSXBYKfPFVPUmt6tszYaB4lVj1WO6ICUlNIoluJmoSB+isnBchEnAf1NX0E=;
Received: from chekov.greenie.muc.de ([193.149.48.178])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xZupo-00000000410-01pd for openvpn-devel@lists.sourceforge.net;
 Sat, 05 Dec 2026 18:50:13 +0000
Received: from chekov.greenie.muc.de (localhost [IPv6:0:0:0:0:0:0:0:1])
 by chekov.greenie.muc.de (8.18.2/8.18.1) with ESMTP id 6B5Io4SD073287;
 Sat, 5 Dec 2026 19:50:04 +0100 (CET)
 (envelope-from gert@chekov.greenie.muc.de)
Received: (from gert@localhost)
 by chekov.greenie.muc.de (8.18.2/8.18.1/Submit) id 6B5Io3fV073280;
 Sat, 5 Dec 2026 19:50:03 +0100 (CET) (envelope-from gert)
Date: Sat, 5 Dec 2026 19:50:03 +0100 (CET)
Message-Id: <202612051850.6B5Io3fV073280@chekov.greenie.muc.de>
From: Gert Doering <gert@greenie.muc.de>
To: Razvan Cojocaru <razvanc@mailbox.org>
X-Patchwork-State: Accepted
In-Reply-To: <20261203161057.11303-1-gert@greenie.muc.de>
References: <20261203161057.11303-1-gert@greenie.muc.de>
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xZupo-00000000410-01pd
Subject: [Openvpn-devel] [PATCH applied] Re: route: use the net_ API for
 routes on FreeBSD and DragonFly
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

Thanks for getting this done - I've wanted to do this "for 2.7" and even
had a working code tree somewhere, and then lacked time to cleanup and
finish it...  thanks Antonio for the independent review.  I have tested
this on the FreeBSD t_server testbed (which does excercise normal routes
and iroutes, both client and server side) and on DragonFly / t_client
(still works).  Have not tested multi-FIB mode on FreeBSD yet, but have
verified that DragonFly can indeed not do this.

This is "new infrastructure" (and it needs a few master-only patches)
so "no backport to 2.7".

(route.c is still a mess, and I would suggest to move other platforms
to net_* whenver "something needs fixing or enhancements", but for the
sake of "amount of open patches" not tackle the cleanup "just because
cleanup" before 2.8.0)

Your patch has been applied to the master branch.

commit b0a0b59073c0c2283cb13c422e1603f9602a2341
Author: Razvan Cojocaru
Date:   Thu Dec 3 17:10:52 2026 +0100

     route: use the net_ API for routes on FreeBSD and DragonFly

     Signed-off-by: Razvan Cojocaru <razvanc@mailbox.org>
     Acked-by: Antonio Quartulli <antonio@mandelbit.com>
     Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2154
     Message-Id: <20261203161057.11303-1-gert@greenie.muc.de>
     URL: https://www.mail-archive.com/openvpn-devel@lists.sourceforge.net/msg42408.html
     Signed-off-by: Gert Doering <gert@greenie.muc.de>


--
kind regards,

Gert Doering



_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
