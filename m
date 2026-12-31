Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E5CA606A683
	for <openvpn-devel@archiver.kernel.org>; Thu, 31 Dec 2026 17:16:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=LX+nhNE2;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=d23faulG;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=c3wppNbb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Cc:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:References:In-Reply-To:To:From:Message-Id:
	Date:Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=VFx/ZDfgR5JRgu/FZK2Vu2HuqMIvcMMHXfNMVddrv0M=; b=LX+nhNE2U7LrQ3
	jHL7XFXUDKlkUuHBFnhf4iT2LfIgI7grBxyJ0UrPRZWpMtJH5ZFJJYamQUSyRqE82RpIe0Fr9PQjC
	DhBXqeIv4x2mrTVKAU72t/vNgNttX0j1Rtm9sA07fSWZUBanyICMy1WqwceRI38lLx53n48HpmN62
	ljg=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xjJlT-000000002FP-3ynn;
	Thu, 31 Dec 2026 17:16:35 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@chekov.greenie.muc.de>)
 id 1xjJlS-000000002FI-1qKJ for openvpn-devel@lists.sourceforge.net;
 Thu, 31 Dec 2026 17:16:34 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=References:In-Reply-To:Subject:Cc:To:From:
 Message-Id:Date:Sender:Reply-To:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=RTGHX/eRgab5vUi+Q2y8pB9cDCaXmbeM7/wf9gmyC7o=; b=d
 23faulGtvV8uIb/Wr/cQwDQw77hzSDmQ76jh6Xp0PD4bgP6XsHIo+R1sn8VUxbclNsgn/sJhq5rn8
 qlGowxBrzD4rkB1DzJy+m5ovvDgjDSvYf+lX0V1XLsH8mypxejs8tU+BVufPZdZ710m6XM+nf7M3B
 QXRtBCeXre8syLYQ=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=References:In-Reply-To:Subject:Cc:To:From:Message-Id:Date:Sender:Reply-To
 :MIME-Version:Content-Type:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=RTGHX/eRgab5vUi+Q2y8pB9cDCaXmbeM7/wf9gmyC7o=; b=c3wppNbbohAiCBHmfab9p/DltB
 2XJDJ5pI1uGA1q69yb8uP9IXlzlJDiXaxIbDcBpPsCiZ9DtkpjqhKWoAk0flRuL1MRoK8hg6IeCr0
 qGS8pQ+hcfZRt+gzSN03/zofoLlP1N/Q6bPhf06/coHiPzMJEk6+Oj/YTd8o8vyJ4hP0=;
Received: from chekov.greenie.muc.de ([193.149.48.178])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xjJlQ-000000001JC-3O1u for openvpn-devel@lists.sourceforge.net;
 Thu, 31 Dec 2026 17:16:34 +0000
Received: from chekov.greenie.muc.de (localhost [IPv6:0:0:0:0:0:0:0:1])
 by chekov.greenie.muc.de (8.18.2/8.18.1) with ESMTP id 6BVHGPXv081414;
 Thu, 31 Dec 2026 18:16:25 +0100 (CET)
 (envelope-from gert@chekov.greenie.muc.de)
Received: (from gert@localhost)
 by chekov.greenie.muc.de (8.18.2/8.18.1/Submit) id 6BVHGOId081413;
 Thu, 31 Dec 2026 18:16:24 +0100 (CET) (envelope-from gert)
Date: Thu, 31 Dec 2026 18:16:24 +0100 (CET)
Message-Id: <202612311716.6BVHGOId081413@chekov.greenie.muc.de>
From: Gert Doering <gert@greenie.muc.de>
To: Steffan Karger <steffan@karger.me>
X-Patchwork-State: Accepted
In-Reply-To: <20261230214133.9597-1-gert@greenie.muc.de>
References: <20261230214133.9597-1-gert@greenie.muc.de>
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xjJlQ-000000001JC-3O1u
Subject: [Openvpn-devel] [PATCH applied] Re: tls-crypt-v2: default to
 force-cookie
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
X-Spam-Status: No, score=-9.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

As expected, my 2.5 client now fails connecting to the "master with this"
server when using --tls-crypt-v2... besides that, all t_client/t_server
tests keep passing.  I have not tested --compat-mode etc. in detail,
just looked a bit at the code - but if Arne is happy with it, so am I.

BB also shows failing t_server tests, so Frank will need to do a bit
of tweaking there.

Your patch has been applied to the master branch.

commit cc46e0121fc9f18d962aac9f6d726146113b303f
Author: Steffan Karger
Date:   Wed Dec 30 22:41:27 2026 +0100

     tls-crypt-v2: default to force-cookie

     Signed-off-by: Steffan Karger <steffan@karger.me>
     Acked-by: Arne Schwabe <arne-openvpn@rfc2549.org>
     Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2511
     Message-Id: <20261230214133.9597-1-gert@greenie.muc.de>
     URL: https://lore.kernel.org/openvpn-devel/20261230214133.9597-1-gert@greenie.muc.de
     Signed-off-by: Gert Doering <gert@greenie.muc.de>


--
kind regards,

Gert Doering



_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
