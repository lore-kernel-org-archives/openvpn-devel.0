Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CF5F606A32D
	for <openvpn-devel@archiver.kernel.org>; Fri, 18 Dec 2026 13:47:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=GK7sn92r;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Zb8YGW51;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=fGOnYJQG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Cc:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:References:In-Reply-To:To:From:Message-Id:
	Date:Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=4zPkzSuqfkswuoysEFzdtRalTfhIuM94O6RCFEqjRvo=; b=GK7sn92rKPxehC
	mKwfd22+a/xh2QuNMUahacNnQQIN+sVzVCmcq1Zh0QzE5Fj4T3WDCv1VHknKo/lK6Qs2BXXuCBnOS
	kEV4fmUTNGRmZO1E98QzfEXxfhljh6uwSfl1qSBm5HisRxXBBi8zQfT03DMDCKce4qKoItkYGnP5c
	W3Y=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xeYJP-000000006h4-1RUO;
	Fri, 18 Dec 2026 13:47:55 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@chekov.greenie.muc.de>)
 id 1xeYJO-000000006gu-1AP3 for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 13:47:54 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=References:In-Reply-To:Subject:Cc:To:From:
 Message-Id:Date:Sender:Reply-To:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=k0T4eP7jz/ahkf89qkZRpwoVwUCpR2JFPqbYQ+nKXGA=; b=Z
 b8YGW51Vx1ZRB7H+yr7Isxvq4j86V09PHk5mnOf/GVSxh6ROfLt9EcBe0w748PDm7V/A0KG22RjT1
 w6PWbHK+i49bhKH51eaQLZ9xsyb3Bq9GG9rQ9jolHYFtRXE5RWwPzCpQb3PkdrfSh0wNR3/oGnlOI
 wKr5mHzRQuWE4m5Y=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=References:In-Reply-To:Subject:Cc:To:From:Message-Id:Date:Sender:Reply-To
 :MIME-Version:Content-Type:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=k0T4eP7jz/ahkf89qkZRpwoVwUCpR2JFPqbYQ+nKXGA=; b=fGOnYJQG2BVw2buYGzZa1gCrjo
 dvw+jWYH7FLy1jIa0WBNFMYNly5V+XdIQah3FeO+uZgieKmdFXtfw7Iywkbs8mL2+slkCS67+Pw8f
 9HPEario9ICnET5iVQ34zt+7qtQAAb2HVFnrVeEHtwq3FAOTV1Ackcr/0kE1VZhWpe2M=;
Received: from chekov.greenie.muc.de ([193.149.48.178])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xeYJM-000000007H7-3hbX for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 13:47:54 +0000
Received: from chekov.greenie.muc.de (localhost [IPv6:0:0:0:0:0:0:0:1])
 by chekov.greenie.muc.de (8.18.2/8.18.1) with ESMTP id 6BIDlkTJ007371;
 Fri, 18 Dec 2026 14:47:46 +0100 (CET)
 (envelope-from gert@chekov.greenie.muc.de)
Received: (from gert@localhost)
 by chekov.greenie.muc.de (8.18.2/8.18.1/Submit) id 6BIDlkkM007370;
 Fri, 18 Dec 2026 14:47:46 +0100 (CET) (envelope-from gert)
Date: Fri, 18 Dec 2026 14:47:46 +0100 (CET)
Message-Id: <202612181347.6BIDlkkM007370@chekov.greenie.muc.de>
From: Gert Doering <gert@greenie.muc.de>
To: Razvan Cojocaru <razvanc@mailbox.org>
X-Patchwork-State: Accepted
In-Reply-To: <20261217070412.31211-1-gert@greenie.muc.de>
References: <20261217070412.31211-1-gert@greenie.muc.de>
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xeYJM-000000007H7-3hbX
Subject: [Openvpn-devel] [PATCH applied] Re: forward: don't read the opcode
 of a dropped packet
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

This change is arguably correct.  The resulting code is arguably correct,
but ugly (the former opcode-assignment being part of the condition now)
- and the whole "we just set c2.buf_len = 0 and proceed as if nothing
happens" should be rewritten one day...

Bugfix, so 2.7.  Lightly tested on a local build.

Your patch has been applied to the master and release/2.7 branch.

commit 3d79e3966da57f396b0196213c6353e6524157d1 (master)
commit 4baba0c27d80f19311a62a6da8cef4e6cb38018c (release/2.7)
Author: Razvan Cojocaru
Date:   Thu Dec 17 08:04:06 2026 +0100

     forward: don't read the opcode of a dropped packet

     Signed-off-by: Razvan Cojocaru <razvanc@mailbox.org>
     Acked-by: Max Fillinger <max@max-fillinger.net>
     Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2437
     Message-Id: <20261217070412.31211-1-gert@greenie.muc.de>
     URL: https://www.mail-archive.com/openvpn-devel@lists.sourceforge.net/msg42751.html
     Signed-off-by: Gert Doering <gert@greenie.muc.de>


--
kind regards,

Gert Doering



_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
