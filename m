Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 717B7606A31D
	for <openvpn-devel@archiver.kernel.org>; Sun, 13 Dec 2026 16:41:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=SyHpMMeL;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=RvPbQsQJ;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=OtY831Bm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Cc:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:References:In-Reply-To:To:From:Message-Id:
	Date:Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=biKt2X8XDN5CiNJfANZLnCCTW/ITGvBkifBgOcrU3KE=; b=SyHpMMeLn6pvvI
	gto1a8k15QAhbtHKRyCoJ0x78tVbTRqANa9RbPRM7ZcE4JCUGhOgVQbXsILX0V2N5fsMwbjP3gn/Q
	gGb/6RhsSI9EAQhpdSJUjQyk9UHJHttfB40xgutwgwtSmp69+ual7J/JtCwKvjSwG2yC/dzWuqdsm
	HW0=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xcmdn-000000001z0-0gWN;
	Sun, 13 Dec 2026 16:41:39 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@chekov.greenie.muc.de>)
 id 1xcmdl-000000001yt-4BeK for openvpn-devel@lists.sourceforge.net;
 Sun, 13 Dec 2026 16:41:38 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=References:In-Reply-To:Subject:Cc:To:From:
 Message-Id:Date:Sender:Reply-To:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=6FYTdBlkJ5lQj9L9DK2QEUxFvyF/sdbfmiDy8QwJrBA=; b=R
 vPbQsQJDQk5gD8pi61XVgMTaYJb3EelBF2DoLCV/ufO75k+mh7SK8DkdQYxMRWUJYCpmYZDivo9H4
 X6X/9CS9KOlQKu+t17ZGaJfhOsdLHekT8hzWGcpi2NVfcMvZpu+njYli2AUi+DXR8LCRxm4trAbWS
 XgAwpi4RpZX/89SU=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=References:In-Reply-To:Subject:Cc:To:From:Message-Id:Date:Sender:Reply-To
 :MIME-Version:Content-Type:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=6FYTdBlkJ5lQj9L9DK2QEUxFvyF/sdbfmiDy8QwJrBA=; b=OtY831BmGooNFsHU1Rt3hV0wt8
 acUVJVS1xgO6w1CiWP+M2WoXjMz9dNmKt146kHLcxPhhQGeJZ+nYi+2cKUkix/jFR5Gt64GE/Sfws
 DowUjXfFhCUCEAJ+TS2lBgJjWFJwOdmuIeTQBj7lkoN6ti62PH90fbwpiZHVPq+iY1jk=;
Received: from chekov.greenie.muc.de ([193.149.48.178])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xcmdl-000000004gK-0IKc for openvpn-devel@lists.sourceforge.net;
 Sun, 13 Dec 2026 16:41:37 +0000
Received: from chekov.greenie.muc.de (localhost [IPv6:0:0:0:0:0:0:0:1])
 by chekov.greenie.muc.de (8.18.2/8.18.1) with ESMTP id 6BDGfLD2084905;
 Sun, 13 Dec 2026 17:41:21 +0100 (CET)
 (envelope-from gert@chekov.greenie.muc.de)
Received: (from gert@localhost)
 by chekov.greenie.muc.de (8.18.2/8.18.1/Submit) id 6BDGfK0X084904;
 Sun, 13 Dec 2026 17:41:20 +0100 (CET) (envelope-from gert)
Date: Sun, 13 Dec 2026 17:41:20 +0100 (CET)
Message-Id: <202612131641.6BDGfK0X084904@chekov.greenie.muc.de>
From: Gert Doering <gert@greenie.muc.de>
To: Frank Lichtenheld <frank@lichtenheld.com>
X-Patchwork-State: Accepted
In-Reply-To: <20261211152600.20484-1-gert@greenie.muc.de>
References: <20261211152600.20484-1-gert@greenie.muc.de>
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xcmdl-000000004gK-0IKc
Subject: [Openvpn-devel] [PATCH applied] Re: mtu: Make BUF_SIZE a size_t to
 avoid conversion warnings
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

So many braces... :-) - but so it's really unambigously clear to reader
and compiler what the cast applies to...  BB all green, Razvan happy,
ship it.

This one actually has an entry at mail-archive.org...

Your patch has been applied to the master branch.

commit 44c05a23717ce6e9d2dc63c6de4f6cb52335806f
Author: Frank Lichtenheld
Date:   Fri Dec 11 16:25:55 2026 +0100

     mtu: Make BUF_SIZE a size_t to avoid conversion warnings

     Signed-off-by: Frank Lichtenheld <frank@lichtenheld.com>
     Acked-by: Razvan Cojocaru <razvanc@mailbox.org>
     Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2418
     Message-Id: <20261211152600.20484-1-gert@greenie.muc.de>
     URL: https://www.mail-archive.com/openvpn-devel@lists.sourceforge.net/msg42638.html
     Signed-off-by: Gert Doering <gert@greenie.muc.de>


--
kind regards,

Gert Doering



_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
