Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4A9E606A681
	for <openvpn-devel@archiver.kernel.org>; Mon, 30 Nov 2026 17:32:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=O1dmFhE5;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=FD+WEJMq;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=hLABhBA2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Cc:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:References:In-Reply-To:To:From:Message-Id:
	Date:Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=4db9NGDrZQlFhvMjgIieuuV/e6vGU2g/Hl91XFd4104=; b=O1dmFhE5d4r/Wt
	Sbz+se8+NocscWZHvlDmTfvLeJegUgy0pYNaWb4KRhBj9Bwqr6G7O40JME5gu4hu/dxCCUT8/D7uH
	CIvbUXboqarOuVzIzrAFEGTKQKwge5xlsxM2W1TIv9Xap8M9B6epl8GYK78fOeweaRICR9OAJQ/qZ
	5JI=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xY5EY-000000003Qb-2JlD;
	Mon, 30 Nov 2026 17:32:10 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@chekov.greenie.muc.de>)
 id 1xY5EX-000000003QU-1ePD for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 17:32:09 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=References:In-Reply-To:Subject:Cc:To:From:
 Message-Id:Date:Sender:Reply-To:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=4uChfjcpMHBCbaahHkw08JnnJOg5UZCYyPrASGTpCHo=; b=F
 D+WEJMqgBeTXZNgXyyvkXmFhPSwmymsNpBp9GUg/3M8ErsODYo6eSsQvry6VO30UUbxzB94aqxV0Y
 H9c5Uc/3lU3srAdbjCJOcPrj8KDrZ+cJ0RNWIpS1c1eQIzfIRnXO0Loi9AopbK8Uh9gFpp5gKBaIB
 ZrXw20ezKb1wvRnw=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=References:In-Reply-To:Subject:Cc:To:From:Message-Id:Date:Sender:Reply-To
 :MIME-Version:Content-Type:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=4uChfjcpMHBCbaahHkw08JnnJOg5UZCYyPrASGTpCHo=; b=hLABhBA2g1hZK6GoaqiZef4bzv
 vTXJ4a+9X7+dgCM5ZyMV/WsPgfK7q81UVeaz2RKFw7OEEsy7sQz+XYJqRrC6bbZKJZ56GVBBAgPFa
 MKGsXCrGzh6Cq8mBYMXIH0lkTXEfMzR2cEFJhdChH/ICnQkJd4g8wMIRXAm3zp1HIC2U=;
Received: from chekov.greenie.muc.de ([193.149.48.178])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xY5EV-000000005jw-1MZG for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 17:32:09 +0000
Received: from chekov.greenie.muc.de (localhost [IPv6:0:0:0:0:0:0:0:1])
 by chekov.greenie.muc.de (8.18.2/8.18.1) with ESMTP id 6AUHVuFn024957;
 Mon, 30 Nov 2026 18:31:56 +0100 (CET)
 (envelope-from gert@chekov.greenie.muc.de)
Received: (from gert@localhost)
 by chekov.greenie.muc.de (8.18.2/8.18.1/Submit) id 6AUHVuCT024956;
 Mon, 30 Nov 2026 18:31:56 +0100 (CET) (envelope-from gert)
Date: Mon, 30 Nov 2026 18:31:56 +0100 (CET)
Message-Id: <202611301731.6AUHVuCT024956@chekov.greenie.muc.de>
From: Gert Doering <gert@greenie.muc.de>
To: Heiko Hund <heiko@ist.eigentlich.net>
X-Patchwork-State: Accepted
In-Reply-To: <20261129215123.11267-1-gert@greenie.muc.de>
References: <20261129215123.11267-1-gert@greenie.muc.de>
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xY5EV-000000005jw-1MZG
Subject: [Openvpn-devel] [PATCH applied] Re: dns: pass dns vars to the
 updown runner via pipe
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

BB tested master, I tested release/2.7 on freebsd14 (root and --user)
and Linux (root and --user).

Left off the Changes.md entry in the backport to 2.7 ("because it does
not aply, and all the 2.7.10 framing is not there yet") - will re-add
this for the release.

Thanks for managing the communication with the reporters (multiple :-) )
and having all the Reported-By: already in.  Less work for me.

Your patch has been applied to the master and release/2.7 branch
(security fix).

commit a3e4eca3f9f3913a6335bcfb7c8b23fb909476c4 (master)
commit a227db52c6ea28790b61c8eeaa7b4f083c03c524 (release/2.7)
Author: Heiko Hund
Date:   Sun Nov 29 22:51:18 2026 +0100

     dns: pass dns vars to the updown runner via pipe

     Signed-off-by: Heiko Hund <heiko@ist.eigentlich.net>
     Acked-by: Razvan Cojocaru <razvanc@mailbox.org>
     Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2348
     Message-Id: <20261129215123.11267-1-gert@greenie.muc.de>
     URL: https://www.mail-archive.com/openvpn-devel@lists.sourceforge.net/msg42181.html
     Signed-off-by: Gert Doering <gert@greenie.muc.de>


--
kind regards,

Gert Doering



_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
