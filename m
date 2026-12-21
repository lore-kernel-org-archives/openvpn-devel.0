Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB699606A332
	for <openvpn-devel@archiver.kernel.org>; Mon, 21 Dec 2026 12:02:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=JRp2ykXl;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=cpyA9kM/;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=GyouOu3h
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Cc:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:References:In-Reply-To:To:From:Message-Id:
	Date:Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=lXE6iXFcbrS/DF9MyUmHtRKBi4jwVW3wAEeEubj8aTs=; b=JRp2ykXlJYf/Lr
	mxucMtipWVTztm0mH3q7Bg844bK8J6bKfKCinxLRyLvGJVYQc1pFtnaKcYCDCEaRkSdYD6BGwCBC4
	AM/7sa2Xl0uhpQ+JQVMprl8HCSWP7tOv8+ANkp4YEkFm0GIzdPLgYSRcukOjlhlQWXhuL3TINVPLr
	mjw=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xfc62-000000003II-1BPO;
	Mon, 21 Dec 2026 12:02:30 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@chekov.greenie.muc.de>)
 id 1xfc5z-000000003I6-2QL7 for openvpn-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 12:02:27 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=References:In-Reply-To:Subject:Cc:To:From:
 Message-Id:Date:Sender:Reply-To:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=Kr5d9TQN9oaY8ZanvY4UpwjZkksuSJnQZQeuorix8/4=; b=c
 pyA9kM/BtHS7Aq5N0cLkzWdxi2C6WZlJU+Oj8m8s9wgaIloKItB6LcYe5RUwgz0BGWBR9d+GF6872
 ymc9FF757rrgEcPZYRy0Km/5F5aGlUUNoC3KNpoeDs7Kck3wvYGXSsfChYXHurRXQGvm5tu6Mjeqo
 YMbGgsqmX4xcw95c=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=References:In-Reply-To:Subject:Cc:To:From:Message-Id:Date:Sender:Reply-To
 :MIME-Version:Content-Type:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Kr5d9TQN9oaY8ZanvY4UpwjZkksuSJnQZQeuorix8/4=; b=GyouOu3hOe1wSpovxoitSouhL7
 sGaDwWGc6iXOe9G+83Z09woTFvE2IVOCDyNCJXrD507jQtG/Y/w87LG90z5+nKP5CHAwfPj3fJcsR
 ulpGYsmzSGmm///pgHcIMsNpS2x7Ic+EaBatbhQKyhkFbVuduNxqUW9FWc9uIw/WpcVI=;
Received: from chekov.greenie.muc.de ([193.149.48.178])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xfc5q-000000008QK-330U for openvpn-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 12:02:20 +0000
Received: from chekov.greenie.muc.de (localhost [IPv6:0:0:0:0:0:0:0:1])
 by chekov.greenie.muc.de (8.18.2/8.18.1) with ESMTP id 6BLC1pun044220;
 Mon, 21 Dec 2026 13:01:51 +0100 (CET)
 (envelope-from gert@chekov.greenie.muc.de)
Received: (from gert@localhost)
 by chekov.greenie.muc.de (8.18.2/8.18.1/Submit) id 6BLC1orN044219;
 Mon, 21 Dec 2026 13:01:50 +0100 (CET) (envelope-from gert)
Date: Mon, 21 Dec 2026 13:01:50 +0100 (CET)
Message-Id: <202612211201.6BLC1orN044219@chekov.greenie.muc.de>
From: Gert Doering <gert@greenie.muc.de>
To: Farshid Rezaiyan <farshidrezaiyan@gmail.com>
X-Patchwork-State: Accepted
In-Reply-To: <20261126101550.28784-1-gert@greenie.muc.de>
References: <20261126101550.28784-1-gert@greenie.muc.de>
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xfc5q-000000008QK-330U
Subject: [Openvpn-devel] [PATCH applied] Re: multi: call client-disconnect
 handlers when late client setup fails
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
X-Spam-Status: No, score=-10.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thanks for fixing this, and sorry for the delay in merging - when there's
too many open patches, I tend to go for the easy one-liners first...
lazy me.

I have run both master and release/2.7 through the full t_server parcour,
which does exercise client-connect/disconnect (so we know "nothing new
is broken").  It does not excercise the error path, so I'm happy for
the review from Ralf.

(It should actually be fairly easy to test, as the description says -
install a fairly-slow client-connect handler, connect/disconnect on
TCP while that one runs, and see the difference.  Also it should be
fairly safe wrt side effects - it's not introducing complicated new
states or changing the flow of things, just remembering that CC was run)

Your patch has been applied to the master and release/2.7 branch (bugfix).

commit 730aacbb59552c8e250cae96b8cb503b402f5049 (master)
commit e9eca717775c135e30f69175ef01c97305ff6227 (release/2.7)
Author: Farshid Rezaiyan
Date:   Thu Nov 26 11:15:45 2026 +0100

     multi: call client-disconnect handlers when late client setup fails

     Signed-off-by: Farshid Rezaiyan <farshidrezaiyan@gmail.com>
     Acked-by: Ralf Lici <ralf@mandelbit.com>
     Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2350
     Message-Id: <20261126101550.28784-1-gert@greenie.muc.de>
     URL: https://www.mail-archive.com/openvpn-devel@lists.sourceforge.net/msg42060.html
     Signed-off-by: Gert Doering <gert@greenie.muc.de>


--
kind regards,

Gert Doering



_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
