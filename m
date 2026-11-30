Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAF1C606A33A
	for <openvpn-devel@archiver.kernel.org>; Mon, 30 Nov 2026 08:48:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=kU68duGP;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Fuhubdib;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=KWp7T5SR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Cc:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:References:In-Reply-To:To:From:Message-Id:
	Date:Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=cMPZ81s7FxLH46G9pOft+cMtN/KJFTk/AqKguXOG71k=; b=kU68duGPfVpf58
	yjCfbAvq+Wb/Ozf5LlofOqDQqmm9zE/5477s+6l29Le3DqoBULKCCC7c4/xffggpH3cygZjb2Vg/P
	WjuQFgazJmDIrvcIHSc163huupwXqIfAKcU6RdnmgTvuswZQIOBl1wiP4+ECYPcE0WUanpUaUXNvE
	TCw=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xXx3a-000000008Jr-1aTZ;
	Mon, 30 Nov 2026 08:48:18 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@chekov.greenie.muc.de>)
 id 1xXx3Z-000000008J1-0gfg for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 08:48:17 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=References:In-Reply-To:Subject:Cc:To:From:
 Message-Id:Date:Sender:Reply-To:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=0gCe7yufu3gZK4GwaROF6WAZ4iGSn0AV+WLML1BunO0=; b=F
 uhubdibNWezMe+yt3dmf8i6Eodr8TBcMXwvH2VPv7F/R+9DcFvxwbvwoIddzaFe6jhW4wnZ73hfF3
 N0Df6wgSTPuJRY+8PcleyWV4rSDSkOovGKiQAFc0bCxYjPq4Ph5IAGdQr/w4EvUvrhv3DYSBUP8li
 iRj19MFaDQhLFA4k=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=References:In-Reply-To:Subject:Cc:To:From:Message-Id:Date:Sender:Reply-To
 :MIME-Version:Content-Type:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=0gCe7yufu3gZK4GwaROF6WAZ4iGSn0AV+WLML1BunO0=; b=KWp7T5SRDRFIdkSM2WY8+3n2/V
 p9Rcfh0SaiCJaEiMkC9I6ng2DVBwVNh6MO/+MxsJ2bqRblzxjkTAsEogPgVrQ5VGhr832VYyMVHrm
 vOYLdc0UTG0ZfLGccaddTPrCHL0fWRvnGQLdsm0Prq0Kh9tF1pmiSSUzy+CmgWyW2Lw8=;
Received: from chekov.greenie.muc.de ([193.149.48.178])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xXx3X-000000006nY-2FfU for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 08:48:17 +0000
Received: from chekov.greenie.muc.de (localhost [IPv6:0:0:0:0:0:0:0:1])
 by chekov.greenie.muc.de (8.18.2/8.18.1) with ESMTP id 6AU8m4Od006923;
 Mon, 30 Nov 2026 09:48:04 +0100 (CET)
 (envelope-from gert@chekov.greenie.muc.de)
Received: (from gert@localhost)
 by chekov.greenie.muc.de (8.18.2/8.18.1/Submit) id 6AU8m4a6006922;
 Mon, 30 Nov 2026 09:48:04 +0100 (CET) (envelope-from gert)
Date: Mon, 30 Nov 2026 09:48:04 +0100 (CET)
Message-Id: <202611300848.6AU8m4a6006922@chekov.greenie.muc.de>
From: Gert Doering <gert@greenie.muc.de>
To: Heiko Hund <heiko@ist.eigentlich.net>
X-Patchwork-State: Accepted
In-Reply-To: <20261122111940.31671-1-gert@greenie.muc.de>
References: <20261122111940.31671-1-gert@greenie.muc.de>
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xXx3X-000000006nY-2FfU
Subject: [Openvpn-devel] [PATCH applied] Re: openvpnserv: check room for the
 DHCPv6 name server separator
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

Not easily triggered (it needs nameservers of exactly the same total
length), but a bugfix still, so 2.7

Stared at the code a bit, master was BB tested, 2.7 tested via GHA.

Your patch has been applied to the master and release/2.7 branch.

commit 2e1f13a0cd97ca9a3b7aabc578b5600b7fcfd48a (master)
commit c297ad93a240c2add37315e24a61421ee25e8b42 (release/2.7)
Author: Heiko Hund
Date:   Sun Nov 22 12:19:33 2026 +0100

     openvpnserv: check room for the DHCPv6 name server separator

     Signed-off-by: Heiko Hund <heiko@ist.eigentlich.net>
     Acked-by: Razvan Cojocaru <razvanc@mailbox.org>
     Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2234
     Message-Id: <20261122111940.31671-1-gert@greenie.muc.de>
     URL: https://www.mail-archive.com/openvpn-devel@lists.sourceforge.net/msg41781.html
     Signed-off-by: Gert Doering <gert@greenie.muc.de>


--
kind regards,

Gert Doering



_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
