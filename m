Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 042AD606A31C
	for <openvpn-devel@archiver.kernel.org>; Mon, 30 Nov 2026 11:22:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=bd0uJbZK;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Q2VnrgdJ;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=LI3KMeGo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Cc:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:References:In-Reply-To:To:From:Message-Id:
	Date:Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=igeFEXrJucRqftdZmcE83TGkM4mmcUufaNeZsdRRR9Y=; b=bd0uJbZKCFGS1d
	aUrN9KJ/6QroLbCDePe87u0WNedvIEh8AprW4QNa6c3A80vAL63hfAjTsy3fPDjq5+q2g6g/1BKah
	NKeTYnqorcoIjsU+vEhM+VaKn483MsBAqLnZIo2Mabvq7MPe2wlDvqVvpq0VSxRWGP2lrTI4bj+Fm
	7Ms=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xXzSx-000000005MN-20BS;
	Mon, 30 Nov 2026 11:22:39 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@chekov.greenie.muc.de>)
 id 1xXzSv-000000005M7-1ZSt for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 11:22:37 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=References:In-Reply-To:Subject:Cc:To:From:
 Message-Id:Date:Sender:Reply-To:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=y7oMhgaoQNAPG443WY3kA3SQSQyVFORnxYkzakiFH3Y=; b=Q
 2VnrgdJh3dsG/ZmEz/D24x9p+r9J0YLBm6GAk0zRSQoKn1AcU/02ShYXY7tpnxkBapYHGyANVyqbx
 h4yxZnfvm8dAg2+mXp89zZsyNrRDrZ5P1dFODY9cazOwsBAW4PTSUx2neVyAH3l1FqjUaUy2RFeJG
 HFwQmstrjC2xjIpY=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=References:In-Reply-To:Subject:Cc:To:From:Message-Id:Date:Sender:Reply-To
 :MIME-Version:Content-Type:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=y7oMhgaoQNAPG443WY3kA3SQSQyVFORnxYkzakiFH3Y=; b=LI3KMeGooloSbIOsAYYpOoe1AN
 m/Dj+4rXUr3GrORZ/6BRtnpem8ZYgPN8s2J1rlzwzQB2RvsEgFAGKOE8c5/AFALMClLR9s1bWa7TA
 l9D05wuC3gFG634JKMPMKLrvPhGqAJjN4oMYLMVaFnqsl2fNrH4WIvKtU6DoFDy0FO2U=;
Received: from chekov.greenie.muc.de ([193.149.48.178])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xXzSs-000000001Ih-12nb for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 11:22:37 +0000
Received: from chekov.greenie.muc.de (localhost [IPv6:0:0:0:0:0:0:0:1])
 by chekov.greenie.muc.de (8.18.2/8.18.1) with ESMTP id 6AUBMRQX012944;
 Mon, 30 Nov 2026 12:22:27 +0100 (CET)
 (envelope-from gert@chekov.greenie.muc.de)
Received: (from gert@localhost)
 by chekov.greenie.muc.de (8.18.2/8.18.1/Submit) id 6AUBMR1s012943;
 Mon, 30 Nov 2026 12:22:27 +0100 (CET) (envelope-from gert)
Date: Mon, 30 Nov 2026 12:22:27 +0100 (CET)
Message-Id: <202611301122.6AUBMR1s012943@chekov.greenie.muc.de>
From: Gert Doering <gert@greenie.muc.de>
To: Tommaso Bailetti <tommaso.bailetti@nethesis.it>
X-Patchwork-State: Accepted
In-Reply-To: <20261117104537.317440-1-tommaso.bailetti@nethesis.it>
References: <20261117104537.317440-1-tommaso.bailetti@nethesis.it>
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xXzSs-000000001Ih-12nb
Subject: [Openvpn-devel] [PATCH applied] Re: dco: always print the status
 block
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

This is quite a nice find - and the obviously-correct way to handle
it, so to not upset GUI clients.  I tested this on FreeBSD, which also
gave me a good way to test 2204 (because FreeBSD ASSERT()s right away,
unlike Linux needing --persist-tun).

Your patch has been applied to the master and release/2.7 branch (bugfix)

commit 6b868cd0854575a352eba77ca12dd008eaceaf18 (master)
commit 44ed1e1225b79e57a4f771bace5e9b5ea11a997e (release/2.7)
Author: Tommaso Bailetti
Date:   Tue Nov 17 11:45:37 2026 +0100

     dco: always print the status block

     Signed-off-by: Tommaso Bailetti <tommaso.bailetti@nethesis.it>
     Acked-by: Antonio Quartulli <antonio@mandelbit.com>
     Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2201
     Message-Id: <20261117104537.317440-1-tommaso.bailetti@nethesis.it>
     URL: https://www.mail-archive.com/openvpn-devel@lists.sourceforge.net/msg41518.html
     Signed-off-by: Gert Doering <gert@greenie.muc.de>


--
kind regards,

Gert Doering



_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
