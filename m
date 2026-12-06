Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24E2B606A31F
	for <openvpn-devel@archiver.kernel.org>; Sun,  6 Dec 2026 18:34:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=lZpepUXV;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=DEUjzz4p;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=f8RklwP/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Cc:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:References:In-Reply-To:To:From:Message-Id:
	Date:Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=PUWB6ap6cuk1idAus+6L1w8SZxc73c4LKe5j63xatJM=; b=lZpepUXVUB68kR
	JussoMtaiB7+4BI0NLUwr4poC76VX+m+ogskNRO9tBfuIJgIwzDI5rZMyyQR7P4iEB0lWLSC8lVuL
	IyF/ousnENfjOTlj8z2L2uwHVEVcC/+PmsfwQFsRjxMyj9ZEJGR/nei7FZIXBdGZE9CPcOEoLyfUz
	XRw=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xaH43-000000008Gs-2JHi;
	Sun, 06 Dec 2026 18:34:23 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@chekov.greenie.muc.de>)
 id 1xaH41-000000008Gj-3iOe for openvpn-devel@lists.sourceforge.net;
 Sun, 06 Dec 2026 18:34:21 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=References:In-Reply-To:Subject:Cc:To:From:
 Message-Id:Date:Sender:Reply-To:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=7V3rURp1hYXxvZQoxLayqSdgKVLYQUjenKpN56iQM0Q=; b=D
 EUjzz4pUxgMXZneYV9oLQUPgpz/Rk4FGffsmwqxY/0aO1Xs43h7tr7BKeUicxRyQdFNGUnxd1nPId
 vZB1J5/gzzZKuS9/0pa2koaQmtdoaFDjCCRECYhwXZ1ynFMB0gGhzniSDZTPZiCEx056CkSyPfvZB
 ZZMsONLUQKQB/yks=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=References:In-Reply-To:Subject:Cc:To:From:Message-Id:Date:Sender:Reply-To
 :MIME-Version:Content-Type:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=7V3rURp1hYXxvZQoxLayqSdgKVLYQUjenKpN56iQM0Q=; b=f8RklwP/8S2nfKciWWpJKaADol
 xR6/QXRKMSmN9ASszyVDtqp/Tneznza81e0AzGXXWGDfHzn7nqLq7H2vp958aZbOP8ZnmDPDwqMy8
 8vMPzqlUodoHMuFb7YNg3u7Kav/Yu0KqSZGb+Vwy85wfASpi/yh3tM77VHZpjBQ32l54=;
Received: from chekov.greenie.muc.de ([193.149.48.178])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xaH40-000000003ux-22yH for openvpn-devel@lists.sourceforge.net;
 Sun, 06 Dec 2026 18:34:21 +0000
Received: from chekov.greenie.muc.de (localhost [IPv6:0:0:0:0:0:0:0:1])
 by chekov.greenie.muc.de (8.18.2/8.18.1) with ESMTP id 6B6IYDfN062338;
 Sun, 6 Dec 2026 19:34:13 +0100 (CET)
 (envelope-from gert@chekov.greenie.muc.de)
Received: (from gert@localhost)
 by chekov.greenie.muc.de (8.18.2/8.18.1/Submit) id 6B6IYDCF062337;
 Sun, 6 Dec 2026 19:34:13 +0100 (CET) (envelope-from gert)
Date: Sun, 6 Dec 2026 19:34:13 +0100 (CET)
Message-Id: <202612061834.6B6IYDCF062337@chekov.greenie.muc.de>
From: Gert Doering <gert@greenie.muc.de>
To: Razvan Cojocaru <razvanc@mailbox.org>
X-Patchwork-State: Accepted
In-Reply-To: <20261130172552.29874-1-gert@greenie.muc.de>
References: <20261130172552.29874-1-gert@greenie.muc.de>
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xaH40-000000003ux-22yH
Subject: [Openvpn-devel] [PATCH applied] Re: auth-pam: keep the text after
 the last match in searchandreplace()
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

Interesting.  Someone should have been hit by this...

Have not tested, but the new unit test does, and comes back green :-)

Your patch has been applied to the master and release/2.7 branch (bugfix).

commit f3d1564d17ecab73ed01ed076704915d275f29be (master)
commit a79fd62393066dcb8ead30c573f737c6df80fa45 (release/2.7)
Author: Razvan Cojocaru
Date:   Mon Nov 30 18:25:46 2026 +0100

     auth-pam: keep the text after the last match in searchandreplace()

     Signed-off-by: Razvan Cojocaru <razvanc@mailbox.org>
     Acked-by: Frank Lichtenheld <frank@lichtenheld.com>
     Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2374
     Message-Id: <20261130172552.29874-1-gert@greenie.muc.de>
     URL: https://www.mail-archive.com/openvpn-devel@lists.sourceforge.net/msg42230.html
     Signed-off-by: Gert Doering <gert@greenie.muc.de>


--
kind regards,

Gert Doering



_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
