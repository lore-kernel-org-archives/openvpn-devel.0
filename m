Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7602606A32E
	for <openvpn-devel@archiver.kernel.org>; Mon, 14 Dec 2026 13:16:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=M1UpHdlr;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=KJO0s+KS;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=e7VpUYUL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Cc:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:References:In-Reply-To:To:From:Message-Id:
	Date:Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=TYviAAHXGzFltuK9KIswE6hXktO1hOt63d1t5HgwDx8=; b=M1UpHdlrPvig+E
	O5vqThMk7YylyC3MwiyYx21is1nRSTqYOIzrwYM1FhRW59/EkLRfEBjW752gO622140na0MPcuOup
	PElD0s4yWO6eEh3PBhDGl6S1N5gcvh6mEDQDJrXCbLkq+eK0xYQTDJWlgF8wsGO9k1Kaupys+lYC7
	+Ms=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xd5uK-0000000077a-23Io;
	Mon, 14 Dec 2026 13:16:00 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@chekov.greenie.muc.de>)
 id 1xd5uI-0000000077L-1naj for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 13:15:58 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=References:In-Reply-To:Subject:Cc:To:From:
 Message-Id:Date:Sender:Reply-To:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=FX+OOWbfumnZmhrsPUDpdKehu0AJz/XQ/KUZypJIwHE=; b=K
 JO0s+KSM2TAo6E3CUwqhXFMaEFvwIrxk5c1B0DQe38vNOWj4Un93kbgyQQRD5VxbJFbyTZqZM6rXB
 b1LpkwpHDK11pM/R5dy8OP/ApsFlu7Fqt3A8voU7tcCXkYYlZvd0/4Vc5/z6wts3ly3VVmHS0Pq8J
 C06CyljpYqhqljO8=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=References:In-Reply-To:Subject:Cc:To:From:Message-Id:Date:Sender:Reply-To
 :MIME-Version:Content-Type:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=FX+OOWbfumnZmhrsPUDpdKehu0AJz/XQ/KUZypJIwHE=; b=e7VpUYUL4Tdd4ANERS89XwXF+V
 IkQTAjBR5pgHffWekwlIOjwSbGATUT7DdZ3Sb1P3TkiX4k3eiugBb6PBjpsokEr20WETOsWIDs9W9
 adC73F0MTIe6ogF3aoGdsBDn2DwoghZzIH6NjZXwIZ7opQuUyYYHOs+6NhQPZ3EhEh/8=;
Received: from chekov.greenie.muc.de ([193.149.48.178])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xd5u9-000000004hg-2I9g for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 13:15:51 +0000
Received: from chekov.greenie.muc.de (localhost [IPv6:0:0:0:0:0:0:0:1])
 by chekov.greenie.muc.de (8.18.2/8.18.1) with ESMTP id 6BEDFhoL013226;
 Mon, 14 Dec 2026 14:15:43 +0100 (CET)
 (envelope-from gert@chekov.greenie.muc.de)
Received: (from gert@localhost)
 by chekov.greenie.muc.de (8.18.2/8.18.1/Submit) id 6BEDFg93013225;
 Mon, 14 Dec 2026 14:15:42 +0100 (CET) (envelope-from gert)
Date: Mon, 14 Dec 2026 14:15:42 +0100 (CET)
Message-Id: <202612141315.6BEDFg93013225@chekov.greenie.muc.de>
From: Gert Doering <gert@greenie.muc.de>
To: Razvan Cojocaru <razvanc@mailbox.org>
X-Patchwork-State: Accepted
In-Reply-To: <20261214101050.27536-1-gert@greenie.muc.de>
References: <20261214101050.27536-1-gert@greenie.muc.de>
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xd5u9-000000004hg-2I9g
Subject: [Openvpn-devel] [PATCH applied] Re: route: add route_exec() for the
 per-OS route commands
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

Makes sense.  Did make sense in v1 already but interfered with the
plans for FreeBSD + Dragonfly ;-) - coming back after those two platforms
are out, streamlining the rest.  Stared-at-code, smoke tested on
FreeBSD 16 (prerelease), and verified BB-all-green.

As this is "code cleanup" and not fixing an actual bug, master only.

Mail-archive is claiming this mail was never seen, so linking to Lore.

Your patch has been applied to the master branch.

commit b0d6694e90d89fb5fafd6c90ce2b0361711578cb
Author: Razvan Cojocaru
Date:   Mon Dec 14 11:10:41 2026 +0100

     route: add route_exec() for the per-OS route commands

     Signed-off-by: Razvan Cojocaru <razvanc@mailbox.org>
     Acked-by: Gert Doering <gert@greenie.muc.de>
     Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2150
     Message-Id: <20261214101050.27536-1-gert@greenie.muc.de>
     URL: https://lore.kernel.org/openvpn-devel/20261214101050.27536-1-gert@greenie.muc.de
     Signed-off-by: Gert Doering <gert@greenie.muc.de>


--
kind regards,

Gert Doering



_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
