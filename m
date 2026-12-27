Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B887606A31A
	for <openvpn-devel@archiver.kernel.org>; Sun, 27 Dec 2026 11:04:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=CfBO8PTL;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Em10KQkC;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=KvCD7elG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Cc:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:References:In-Reply-To:To:From:Message-Id:
	Date:Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=MQiK49An69BKl6m4KGtg37prK2Yb2N/leVRQaDIKmAk=; b=CfBO8PTLgH573f
	X9Abqggia51X2/cKoYZiZG6vIe+rcoXXP8RStS7k1ELojaUbpv3e7C2YZTlcgRhSb59lqCCrKErNj
	xdgGjm3U1dldpZ8BoYqwCgmrrNo9Fz536l0e5RvGG5eN4EUsjqLHiA+gmiG8rNObBSSb9GGI6Cyj7
	Z5o=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xhm3F-000000000yG-21UJ;
	Sun, 27 Dec 2026 11:04:33 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@chekov.greenie.muc.de>)
 id 1xhm3D-000000000yA-2TP9 for openvpn-devel@lists.sourceforge.net;
 Sun, 27 Dec 2026 11:04:31 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=References:In-Reply-To:Subject:Cc:To:From:
 Message-Id:Date:Sender:Reply-To:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=UPsQb/7ydiAHc7pefdL3NoBwhcolv1PIFDm0a32Oqfc=; b=E
 m10KQkCayciqtL6LHTmTgjUWOXy6iTYSCoBnQrdRZD5Z0LnpR8WMvzuHhNusZ+7Xao3PsI49RDb+q
 Z4Dn61GO/w8BGKe0ejuI2zCA8GhXWAnlh4gysbqbKT7hAMKv6E/7U/gDDFdKxjwvIh4N0Uprz5i4I
 pdRQXWpZXIApfMns=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=References:In-Reply-To:Subject:Cc:To:From:Message-Id:Date:Sender:Reply-To
 :MIME-Version:Content-Type:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=UPsQb/7ydiAHc7pefdL3NoBwhcolv1PIFDm0a32Oqfc=; b=KvCD7elGUu6+c5lAgSdIF+8eHO
 RgxO9Cq5E+fJraCPUnVaXQ16x1sJWn0a8LDmALB47bnjBCPNjYNZZGVSZwkhEBe0VgI0lFnUe2WWG
 6CO0kZA/v5KsKsRImkraMNDE5RXH6BG8lKlaySxbUKzail/fbwgghNvUcJrnqjC+8Nx0=;
Received: from chekov.greenie.muc.de ([193.149.48.178])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xhm3B-0000000023P-3wYc for openvpn-devel@lists.sourceforge.net;
 Sun, 27 Dec 2026 11:04:31 +0000
Received: from chekov.greenie.muc.de (localhost [IPv6:0:0:0:0:0:0:0:1])
 by chekov.greenie.muc.de (8.18.2/8.18.1) with ESMTP id 6BRB4M5T006655;
 Sun, 27 Dec 2026 12:04:22 +0100 (CET)
 (envelope-from gert@chekov.greenie.muc.de)
Received: (from gert@localhost)
 by chekov.greenie.muc.de (8.18.2/8.18.1/Submit) id 6BRB4L6k006654;
 Sun, 27 Dec 2026 12:04:21 +0100 (CET) (envelope-from gert)
Date: Sun, 27 Dec 2026 12:04:21 +0100 (CET)
Message-Id: <202612271104.6BRB4L6k006654@chekov.greenie.muc.de>
From: Gert Doering <gert@greenie.muc.de>
To: Razvan Cojocaru <razvanc@mailbox.org>
X-Patchwork-State: Accepted
In-Reply-To: <20261226141432.3092-1-gert@greenie.muc.de>
References: <20261226141432.3092-1-gert@greenie.muc.de>
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xhm3B-0000000023P-3wYc
Subject: [Openvpn-devel] [PATCH applied] Re: plugins: don't hang when fork()
 fails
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
X-Spam-Status: No, score=-10.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Good find.  Stared at code change, which really doesn't change anything
beyond "add a (pid < 0) clause".  Not bothered to build a fork()-fails-
preload-library ;-)

Smoke-tested 2.7 with a local freebsd build.

Your patch has been applied to the master and release/2.7 branch (bugfix).

commit 93dfb24811b2bdf0e25958e7991c0a1d079fbcdb (master)
commit 20a5410f5853292f9e2fb1a2f59d80b73ac5551f (release/2.7)
Author: Razvan Cojocaru
Date:   Sat Dec 26 15:14:26 2026 +0100

     plugins: don't hang when fork() fails

     Signed-off-by: Razvan Cojocaru <razvanc@mailbox.org>
     Acked-by: Gert Doering <gert@greenie.muc.de>
     Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2480
     Message-Id: <20261226141432.3092-1-gert@greenie.muc.de>
     URL: https://www.mail-archive.com/openvpn-devel@lists.sourceforge.net/msg42961.html
     Signed-off-by: Gert Doering <gert@greenie.muc.de>


--
kind regards,

Gert Doering



_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
