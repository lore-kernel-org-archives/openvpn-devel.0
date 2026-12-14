Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB5EA606A31D
	for <openvpn-devel@archiver.kernel.org>; Mon, 14 Dec 2026 16:57:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=T5yI9QXo;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=lCMKmBk7;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=JMtILyvv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Cc:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:References:In-Reply-To:To:From:Message-Id:
	Date:Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=YsrSs/fV8A5TV85Uw7+hMArslSUHqAPwq90KOAl9nK4=; b=T5yI9QXotA/BFc
	/rSoKK6hx051lUdJGsy5/j6yrNGWmxZL7FgeFQbVAwyJ/jHgrloEGNLomvWzY35vn7YbRNpMZdOTo
	3DeuqSBfpmDd0/SSt6rk2KGeiUizPDo0Dc+WW+DDEUu7FBjRvB+6oYl1doLstp+8fYu+BMKN0cOq2
	fDc=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xd9MQ-000000003Un-3h9E;
	Mon, 14 Dec 2026 16:57:14 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@chekov.greenie.muc.de>)
 id 1xd9MP-000000003Uh-0Y6D for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 16:57:13 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=References:In-Reply-To:Subject:Cc:To:From:
 Message-Id:Date:Sender:Reply-To:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=g8Qf0/xY0bVVvVI+EGqIvu3A4jcPDRzvBlfqWihiY5U=; b=l
 CMKmBk7pUIu53K/ff4oy2aCrBYioOf1QzhVIM/hE6OhPPYcCRinNBNIsR3mb7OQLSQ6MopIweV74T
 YPYLSBBnTlVR2st/8HBwK3qPDxIX5OyucTjBt3m+PMqA4Um8dqgt3gpllq7gtI8sjP/6p3S71axPN
 6tpOJBvOX/L33hgg=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=References:In-Reply-To:Subject:Cc:To:From:Message-Id:Date:Sender:Reply-To
 :MIME-Version:Content-Type:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=g8Qf0/xY0bVVvVI+EGqIvu3A4jcPDRzvBlfqWihiY5U=; b=JMtILyvv45bUF+lbYNmfELzj2d
 qpss+KXuia/Dhjp48qX+U1uhh8bJJJ4sXxxzE4LqaisUHhuyzFLZaiuO/x9Jp2pDnP4kH+9GcsQpW
 x5Q0RSWVcyHOlUOx+aa0JcEYHqVW7Gml7h2hVjekXC9buT2DW2gCbhP+tZegm835yL5w=;
Received: from chekov.greenie.muc.de ([193.149.48.178])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xd9MN-000000004Oq-3bBA for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 16:57:12 +0000
Received: from chekov.greenie.muc.de (localhost [IPv6:0:0:0:0:0:0:0:1])
 by chekov.greenie.muc.de (8.18.2/8.18.1) with ESMTP id 6BEGv52A020182;
 Mon, 14 Dec 2026 17:57:05 +0100 (CET)
 (envelope-from gert@chekov.greenie.muc.de)
Received: (from gert@localhost)
 by chekov.greenie.muc.de (8.18.2/8.18.1/Submit) id 6BEGv4tX020179;
 Mon, 14 Dec 2026 17:57:04 +0100 (CET) (envelope-from gert)
Date: Mon, 14 Dec 2026 17:57:04 +0100 (CET)
Message-Id: <202612141657.6BEGv4tX020179@chekov.greenie.muc.de>
From: Gert Doering <gert@greenie.muc.de>
To: Razvan Cojocaru <razvanc@mailbox.org>
X-Patchwork-State: Accepted
In-Reply-To: <20261214085656.20357-1-gert@greenie.muc.de>
References: <20261214085656.20357-1-gert@greenie.muc.de>
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xd9MN-000000004Oq-3bBA
Subject: [Openvpn-devel] [PATCH applied] Re: options: don't accept
 disable-dco from a server or ccd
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

Good find.

For the archives: this was reported in private gerrit as "a crashbug" needs
closer scrutiny than "a normal bug or code improvement".  According to
project rules, we do not consider "a server can push something that makes
the client end itself (ASSERT() or a M_FATAL msg()) "a CVE bug" - the
server can always prevent the client from working properly.

A crashbug that could lead to disclosure of secrets or RCE would
be, but this is "just a NULL pointer dereference" - so, bug, annoying,
fix, go on.

2.7 compile-tested on GHA.

Your patch has been applied to the master and release/2.7 branch.

commit cbc2df4cfb1e1cf90e206f85be218e1d9f65bf24 (master)
commit 1a2b2c1c2f12d4b25266bf5a5f967e860b9366b3 (release/2.7)
Author: Razvan Cojocaru
Date:   Mon Dec 14 09:56:50 2026 +0100

     options: don't accept disable-dco from a server or ccd

     Signed-off-by: Razvan Cojocaru <razvanc@mailbox.org>
     Acked-by: Antonio Quartulli <antonio@mandelbit.com>
     Gerrit URL: https://gerrit.openvpn.net/c/openvpn-private/+/2409
     Message-Id: <20261214085656.20357-1-gert@greenie.muc.de>
     URL: https://lore.kernel.org/openvpn-devel/20261214085656.20357-1-gert@greenie.muc.de
     Signed-off-by: Gert Doering <gert@greenie.muc.de>


--
kind regards,

Gert Doering



_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
