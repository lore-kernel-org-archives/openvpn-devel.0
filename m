Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D4D8606A31C
	for <openvpn-devel@archiver.kernel.org>; Mon, 30 Nov 2026 15:36:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=BgP7ZmTH;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=hQhMsivX;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=gevF0Hqb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Cc:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:References:In-Reply-To:To:From:Message-Id:
	Date:Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=dULfeerWzrqC6KkCtdNKeZ+6GdpBEYJH+yyV3kNH1x4=; b=BgP7ZmTHw3XJtf
	58vPkqws6C44GwErgLyB20AXsgZELY4e/MJZn+gVraLmw3ABeHBtcK2CIUqzvNkAahVP1osFVuyjY
	DXeiMKdn/iZ4MvRxrs58fbxJe1+p7vkaA8ChF+4hT9Uc9DEZ9wfn+qnrIlfYBkGfp2V6p5FJynQss
	J1U=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xY3Qk-000000000i0-2KXN;
	Mon, 30 Nov 2026 15:36:38 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@chekov.greenie.muc.de>)
 id 1xY3Qk-000000000hu-0PG1 for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 15:36:38 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=References:In-Reply-To:Subject:Cc:To:From:
 Message-Id:Date:Sender:Reply-To:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=bB/kB31tfScq9vDqxyeDyEaVdpJIgYi6PJmC7UXfOaw=; b=h
 QhMsivX6hH5iO5jvDp0X/h5Ft/3buhF+gk4WIcA3xNYOVpb/LUY9Ccf1DjJ7guprX386YCczLEWuG
 IEDParaTFpY95qKiteZ1LDXsWY4FNhGkIqq2xjvCHaXIOkbKTECiNnKn3Dw2YBfcq/Sg47ywz0WLv
 uSL66At+KUGgNVg4=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=References:In-Reply-To:Subject:Cc:To:From:Message-Id:Date:Sender:Reply-To
 :MIME-Version:Content-Type:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=bB/kB31tfScq9vDqxyeDyEaVdpJIgYi6PJmC7UXfOaw=; b=gevF0HqbGa9z4KYy21ifcX2YWg
 u/YLoWBuygrAygJfZGQ+GXP8IhOaUBxY5dFS/W7P5yz9gAT4qB3KBQCcxGaG8s7DvGmas0KVuwgv4
 +cTSEOG03IMRZ9MTW2Ewky5kNF7FLST15yUDAZ25pwAoXB1r45o3hCrTNjHxMENEVT38=;
Received: from chekov.greenie.muc.de ([193.149.48.178])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xY3Qi-0000000025r-15aG for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 15:36:38 +0000
Received: from chekov.greenie.muc.de (localhost [IPv6:0:0:0:0:0:0:0:1])
 by chekov.greenie.muc.de (8.18.2/8.18.1) with ESMTP id 6AUFaTns021182;
 Mon, 30 Nov 2026 16:36:29 +0100 (CET)
 (envelope-from gert@chekov.greenie.muc.de)
Received: (from gert@localhost)
 by chekov.greenie.muc.de (8.18.2/8.18.1/Submit) id 6AUFaTS9021181;
 Mon, 30 Nov 2026 16:36:29 +0100 (CET) (envelope-from gert)
Date: Mon, 30 Nov 2026 16:36:29 +0100 (CET)
Message-Id: <202611301536.6AUFaTS9021181@chekov.greenie.muc.de>
From: Gert Doering <gert@greenie.muc.de>
To: Razvan Cojocaru <razvanc@mailbox.org>
X-Patchwork-State: Accepted
In-Reply-To: <20261130104318.21428-1-gert@greenie.muc.de>
References: <20261130104318.21428-1-gert@greenie.muc.de>
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xY3Qi-0000000025r-15aG
Subject: [Openvpn-devel] [PATCH applied] Re: t_client: don't abort the
 script on a stuck tentative state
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

Tested (v1) on FreeBSD, and it fixed that weird issue which I ran
into (an unrelated interface got stuck in "tentative", which made the
whole t_client run end, not "go to the next test").  v2 is "v1 minus
the after-the-run parts" which we agreed on "not really useful".

Since we want to keep test infra in sync, applied to 2.7

Your patch has been applied to the master and release/2.7 branch.

commit 337675cb94154edb39050c63f95214ba4195f74f (master)
commit 4a11cb84aaf8f13565cc8c123ef48f10c2066e8c (release/2.7)
Author: Razvan Cojocaru
Date:   Mon Nov 30 11:43:13 2026 +0100

     t_client: don't abort the script on a stuck tentative state

     Signed-off-by: Razvan Cojocaru <razvanc@mailbox.org>
     Acked-by: Gert Doering <gert@greenie.muc.de>
     Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2372
     Message-Id: <20261130104318.21428-1-gert@greenie.muc.de>
     URL: https://lore.kernel.org/openvpn-devel/20261130104318.21428-1-gert@greenie.muc.de
     Signed-off-by: Gert Doering <gert@greenie.muc.de>


--
kind regards,

Gert Doering



_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
