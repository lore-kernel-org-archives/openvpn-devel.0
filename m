Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6D85606A332
	for <openvpn-devel@archiver.kernel.org>; Fri, 18 Dec 2026 09:00:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=W5L7V8Oj;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=C0606uEo;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=VL6VRDtn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Cc:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:References:In-Reply-To:To:From:Message-Id:
	Date:Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=G6g/ZafHH9lRl6j5hFG+zQUw8HUdMm/UUs+cjyQNR68=; b=W5L7V8OjReS1KP
	tAH9oZiUskx5B6fKNGBMTVMXsFN/QR9LEbPZQ3MmPzFmtdA4lNqvcAv2xB5GmrOyA34rEH18TOjNx
	v3KJmLCESDgRSsaHZ+pQD0JKiuf/2B+Ru1wJAKs06p613aJyAzXqBKVmDC/gircMSnwW8SotfqxH4
	/fw=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xeTp9-000000007OX-1aR2;
	Fri, 18 Dec 2026 09:00:23 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@chekov.greenie.muc.de>)
 id 1xeTp6-000000007OR-39CA for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 09:00:20 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=References:In-Reply-To:Subject:Cc:To:From:
 Message-Id:Date:Sender:Reply-To:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=bSeQ9XhcZAnkc5tQ8vJ12PqjKAafg5mecis9lLHypzI=; b=C
 0606uEoZT3Z4gnlJX5r6comTiCQbLJU7d4YjwWJdr8sdx30FWR/YdzVtPpT1aTu019Bg/OqnkkOHM
 e7D+VGUdORJXNKa5TUkmcbbMiKJdPNU+9KMezVvqPfY8q/9f6ceQygGnHVuf4i5EZEE2LmR5AcK5i
 tS6T6HYUNR9N7zjk=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=References:In-Reply-To:Subject:Cc:To:From:Message-Id:Date:Sender:Reply-To
 :MIME-Version:Content-Type:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=bSeQ9XhcZAnkc5tQ8vJ12PqjKAafg5mecis9lLHypzI=; b=VL6VRDtnGPrL4erwltyu2LQeb5
 UWGgsaD3yTKUe+hujqpFm6/4m7lsUMcZ76B5T2EKDY13A2KzWzNttXSeZ8I2iLCxzlmAyrZ+6Q4GG
 TfrsneuuJzL4e8+T2Famdme7osNFH0e3Syy2AgFtXMrhaZ8/8KTnzLWeajfMxqYKOGMI=;
Received: from chekov.greenie.muc.de ([193.149.48.178])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xeTp2-000000006ya-0ib0 for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 09:00:20 +0000
Received: from chekov.greenie.muc.de (localhost [IPv6:0:0:0:0:0:0:0:1])
 by chekov.greenie.muc.de (8.18.2/8.18.1) with ESMTP id 6BI8xxaA092612;
 Fri, 18 Dec 2026 09:59:59 +0100 (CET)
 (envelope-from gert@chekov.greenie.muc.de)
Received: (from gert@localhost)
 by chekov.greenie.muc.de (8.18.2/8.18.1/Submit) id 6BI8xxut092611;
 Fri, 18 Dec 2026 09:59:59 +0100 (CET) (envelope-from gert)
Date: Fri, 18 Dec 2026 09:59:59 +0100 (CET)
Message-Id: <202612180859.6BI8xxut092611@chekov.greenie.muc.de>
From: Gert Doering <gert@greenie.muc.de>
To: Frank Lichtenheld <frank@lichtenheld.com>
X-Patchwork-State: Accepted
In-Reply-To: <20261215201144.9245-1-gert@greenie.muc.de>
References: <20261215201144.9245-1-gert@greenie.muc.de>
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xeTp2-000000006ya-0ib0
Subject: [Openvpn-devel] [PATCH applied] Re: Fix sign conversion warnings in
 GCC 16 ASAN build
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
X-Spam-Status: No, score=-10.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Yeah, nice simplification.  The " & 0xff00" / "0xff" really are silly
when you look at "this is all 8 bit types, how should anything else
appear in there?" - and easier on the eyes as well now.

BB (mostly) all green - except for the cmocka issue already fixed in tree,
and Razvan's +2 :-)

Since this is just appeasing compilers, and no actual bugfix, it does
not need to go to 2.7.

Your patch has been applied to the master branch.

commit a83300a0bab444045192f69e5e5555ade2cb775e
Author: Frank Lichtenheld
Date:   Tue Dec 15 21:11:38 2026 +0100

     Fix sign conversion warnings in GCC 16 ASAN build

     Signed-off-by: Frank Lichtenheld <frank@lichtenheld.com>
     Acked-by: Razvan Cojocaru <razvanc@mailbox.org>
     Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2428
     Message-Id: <20261215201144.9245-1-gert@greenie.muc.de>
     URL: https://www.mail-archive.com/openvpn-devel@lists.sourceforge.net/msg42727.html
     Signed-off-by: Gert Doering <gert@greenie.muc.de>


--
kind regards,

Gert Doering



_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
