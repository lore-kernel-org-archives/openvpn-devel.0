Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24A63606A320
	for <openvpn-devel@archiver.kernel.org>; Mon, 30 Nov 2026 22:13:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=TXUQeMMG;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=NZ79mpke;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=d0TXfpWk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Cc:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:References:In-Reply-To:To:From:Message-Id:
	Date:Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=voZo1u6BltsmzB4ayzCs9HbnAbI4R7g9kS01KT7d+8o=; b=TXUQeMMGzNFhTB
	+3+A0vH2apwZL5eqfl6bTM8ZYZgTK6fTZWk2nnQe+z8BXsqycQFCt6wDZAwGExd/EjbKKBbxklCJr
	BuarEGi7vZxQy6BGmeZ4gMV6dfaop3HcIHzwdxOTcvx02zCNMDup0Y4Xm8C84nqf+Gp2BXT9/DGxX
	Y04=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xY9d0-000000000y5-25zS;
	Mon, 30 Nov 2026 22:13:42 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@chekov.greenie.muc.de>)
 id 1xY9cy-000000000xy-2Bhe for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 22:13:40 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=References:In-Reply-To:Subject:Cc:To:From:
 Message-Id:Date:Sender:Reply-To:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=PutPWysaJDJfqgEPqze0M56dakdeB9aDLMZloTDvsiM=; b=N
 Z79mpkeB/YtOKxBIcbs4KPrU7kHRfU5DQmoqZueWK8JIrYArBCizxE8BbT25Dt6s7mIDIj6aaE111
 7Ska/r9+7ra28XZzgNpQwp0sHIH2UpyVH9MtsyF0Tpx+mjwQQq1wwN5Uu0ZK/duA5/oGxPyx1JU6r
 jneIXTTDdFqoAgdY=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=References:In-Reply-To:Subject:Cc:To:From:Message-Id:Date:Sender:Reply-To
 :MIME-Version:Content-Type:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=PutPWysaJDJfqgEPqze0M56dakdeB9aDLMZloTDvsiM=; b=d0TXfpWke+qrkMIwl1KO9Vgg06
 sUi5IenikJaBKD/Cu53bBEvzwuFrnlx2w4IIwma2/gOvlLEJhS+IpaDovrfAobtVIFnEDOnW/izsn
 xm+gORT/ShjiLLkXCTFKS3G/O0fUQATMFgYLm+60o3YcebxZpN8O1IrTfT8o1g9gcA44=;
Received: from chekov.greenie.muc.de ([193.149.48.178])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xY9cw-000000001Oy-1NHN for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 22:13:39 +0000
Received: from chekov.greenie.muc.de (localhost [IPv6:0:0:0:0:0:0:0:1])
 by chekov.greenie.muc.de (8.18.2/8.18.1) with ESMTP id 6AUMDV0H034350;
 Mon, 30 Nov 2026 23:13:31 +0100 (CET)
 (envelope-from gert@chekov.greenie.muc.de)
Received: (from gert@localhost)
 by chekov.greenie.muc.de (8.18.2/8.18.1/Submit) id 6AUMDVa0034349;
 Mon, 30 Nov 2026 23:13:31 +0100 (CET) (envelope-from gert)
Date: Mon, 30 Nov 2026 23:13:31 +0100 (CET)
Message-Id: <202611302213.6AUMDVa0034349@chekov.greenie.muc.de>
From: Gert Doering <gert@greenie.muc.de>
To: Razvan Cojocaru <razvanc@mailbox.org>
X-Patchwork-State: Accepted
In-Reply-To: <20261130152742.17661-1-gert@greenie.muc.de>
References: <20261130152742.17661-1-gert@greenie.muc.de>
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xY9cw-000000001Oy-1NHN
Subject: [Openvpn-devel] [PATCH applied] Re: tapctl: don't crash on a
 missing list --hwid value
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

.. and while we're busy on tapctl, right the next one... :-)

This is actually a bugfix (though harmless, basically - "garbage in,
garbage out"), but still.  Test compiled 2.7 via GHA.

Your patch has been applied to the master and release/2.7 branch.

commit 14a6d88531a69da49b5fd6dcb4027d4ab5aed880 (master)
commit 8c0adb41a412fc40093828c974e25b34e0b60033 (release/2.7)
Author: Razvan Cojocaru
Date:   Mon Nov 30 16:27:36 2026 +0100

     tapctl: don't crash on a missing list --hwid value

     Signed-off-by: Razvan Cojocaru <razvanc@mailbox.org>
     Acked-by: Frank Lichtenheld <frank@lichtenheld.com>
     Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2376
     Message-Id: <20261130152742.17661-1-gert@greenie.muc.de>
     URL: https://www.mail-archive.com/openvpn-devel@lists.sourceforge.net/msg42244.html
     Signed-off-by: Gert Doering <gert@greenie.muc.de>


--
kind regards,

Gert Doering



_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
