Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08AE3606A31A
	for <openvpn-devel@archiver.kernel.org>; Sun, 20 Dec 2026 12:45:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=CNTIS10r;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=gM32kcaG;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=XXOaZF87
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Cc:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:References:In-Reply-To:To:From:Message-Id:
	Date:Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=4ml3j+5Djs9Hz+MjMcxr975SklBNd+gIZjGMoyuK+P0=; b=CNTIS10rZqZxWC
	suWB78kobO60zyw61nQ4oNzrCNnAdpPigK+xlPkVf+FFPPQDiLD4GQLLzqxlbHAl/IKTwKNMHA9gn
	cZZBRE5LVC8a16vkN2pGCWQ5XGQ1VzvfgmzjKREIRTTJuMbrPQ03a/dCOHHGL4/7/x9aMxS7xMhnL
	3iM=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xfGHx-0000000034R-0z97;
	Sun, 20 Dec 2026 12:45:21 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@chekov.greenie.muc.de>)
 id 1xfGHw-0000000034K-0612 for openvpn-devel@lists.sourceforge.net;
 Sun, 20 Dec 2026 12:45:20 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=References:In-Reply-To:Subject:Cc:To:From:
 Message-Id:Date:Sender:Reply-To:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=DPPzhJ2nq8nwxJUGJD41d/d3Zzf3fRTykoOXlkInv+M=; b=g
 M32kcaGdeSQkChcz2ihVFSdvZJZN5I6nxPaPUW7lUvMthBG8sqz8HSE/s+OiesDu1q9fzHO3dykmX
 VAqIaTNpeRWygtipsXEUX64YYdKDOq6nngWMSDlvdJSW5mfPLoV6GkiB8QyfggW4VeGX9aPtRzoG2
 bWmGIOMddQ4CLRoM=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=References:In-Reply-To:Subject:Cc:To:From:Message-Id:Date:Sender:Reply-To
 :MIME-Version:Content-Type:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=DPPzhJ2nq8nwxJUGJD41d/d3Zzf3fRTykoOXlkInv+M=; b=XXOaZF87YkIUao99SdfvN/Q6Qu
 fo8NqaZepvdQ3GNJgcyRmvuxCwaZvuzjhQ961SPzPlppPq+NEEaXPF89+q9mNbuOtGA0aIWpkkbR9
 DsEXtkZVto+x+YCu0gZmyctg+eyw3+9RAW0bmeyAAin2g5CmEeR1gCWdrZo7fq0j6NLg=;
Received: from chekov.greenie.muc.de ([193.149.48.178])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xfGHu-000000003j8-2jmE for openvpn-devel@lists.sourceforge.net;
 Sun, 20 Dec 2026 12:45:19 +0000
Received: from chekov.greenie.muc.de (localhost [IPv6:0:0:0:0:0:0:0:1])
 by chekov.greenie.muc.de (8.18.2/8.18.1) with ESMTP id 6BKCjB21007087;
 Sun, 20 Dec 2026 13:45:11 +0100 (CET)
 (envelope-from gert@chekov.greenie.muc.de)
Received: (from gert@localhost)
 by chekov.greenie.muc.de (8.18.2/8.18.1/Submit) id 6BKCjBGK007086
 for ../hansaem-2450-clear-mgmt-args.reply;
 Sun, 20 Dec 2026 13:45:11 +0100 (CET) (envelope-from gert)
Date: Sun, 20 Dec 2026 13:45:11 +0100 (CET)
Message-Id: <202612201245.6BKCjBGK007086@chekov.greenie.muc.de>
From: Gert Doering <gert@greenie.muc.de>
To: Hansaem Wi <hansaemw@gmail.com>
X-Patchwork-State: Accepted
In-Reply-To: <20261219092605.17324-1-gert@greenie.muc.de>
References: <20261219092605.17324-1-gert@greenie.muc.de>
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xfGHu-000000003j8-2jmE
Subject: [Openvpn-devel] [PATCH applied] Re: env_set: Clear the temporary
 copies of an env value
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

Thanks for your patch.  This is welcome hardening.

I have thought a while about where your patch series should go - master,
or release/2.7, or maybe even earlier - and decided to go for "master
only, 2.8-to-be soon".  Yes, we should scrub our buffers, but to actually
form this into an expoitable data leak, you need access to the process'
memory, which will give you access to all the other secrets that need
to stay in memory.  Or you can catch the transaction, before the buffer
is cleared.  So this is not "a security bug", and as such does not need
to go to all the older releases.

(Also it's a tradeoff of "what can I achieve in the available time?" and
every backport eats quite a bit of extra time due to the test runs)

This one was stared-at me, +2'ed by Razvan, and the buildbot run confirms
that it does not break anything (unlike 2448 which upset ASAN in the 
unit tests).

Your patch has been applied to the master branch.

commit d357cf6f4d2bd6ab0cebfccc7e7f4a099834fdf4
Author: Hansaem Wi
Date:   Sat Dec 19 10:26:00 2026 +0100

     env_set: Clear the temporary copies of an env value

     Signed-off-by: Hansaem Wi <hansaemw@gmail.com>
     Acked-by: Razvan Cojocaru <razvanc@mailbox.org>
     Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2449
     Message-Id: <20261219092605.17324-1-gert@greenie.muc.de>
     URL: https://lore.kernel.org/openvpn-devel/20261219092605.17324-1-gert@greenie.muc.de
     Signed-off-by: Gert Doering <gert@greenie.muc.de>


--
kind regards,

Gert Doering



_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
