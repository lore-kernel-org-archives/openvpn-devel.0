Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA312606A32D
	for <openvpn-devel@archiver.kernel.org>; Fri, 18 Dec 2026 10:07:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=h/0CN8Iv;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=CgmqhX3d;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=STsAhNPR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Cc:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:References:In-Reply-To:To:From:Message-Id:
	Date:Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=+7ogqYd2cFK4ryv6GS9Fnii9oW3RMPj7Gc0Qj0tWtsM=; b=h/0CN8IvCATeR0
	xj4e4Y4DP07GtTg1sHvNDQm6VEIRQU29Xr9TO4sNgPLs8QtX6dWyreRzxPr5KowsLMFBvyYrC1EeD
	SBlZzxYrrY15ZFptAmzs3A9irHH0Y5NdVn0oxR5AHvgtU+IMrbP8p02ha5UaYjx9PM1kBgVUpap23
	tSk=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xeUsJ-000000001gp-3ish;
	Fri, 18 Dec 2026 10:07:43 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@chekov.greenie.muc.de>)
 id 1xeUsH-000000001gi-3kru for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 10:07:41 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=References:In-Reply-To:Subject:Cc:To:From:
 Message-Id:Date:Sender:Reply-To:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=8r/ih5cseDmTxeuX2cAOGHLKohtQx89vUzG+RSUY8/g=; b=C
 gmqhX3dA8ogCQxOISUm38XLyygtDc8VmYIWxQBHdbNtHbPyhloztXfTW3N4NZ/1DKwWevSeUU4iLv
 GA4WrSLoCAcxGsBOaIEqoEc6tqQ4O0+hyzkUcU2OnvFo3D5Yt5YQHDs9xILTpUi6pK4KJWQa8xmcb
 9G8cz006sS01HiyU=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=References:In-Reply-To:Subject:Cc:To:From:Message-Id:Date:Sender:Reply-To
 :MIME-Version:Content-Type:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=8r/ih5cseDmTxeuX2cAOGHLKohtQx89vUzG+RSUY8/g=; b=STsAhNPRTPVOtHfjTeGYNF+OIV
 sPWxEEf1J+DfKYF2PJmXJj73BBUTzvLxL2msLpJMxAlL5sAWRDzML0+HHdwbiYlb0NxJhVWzdIuvn
 xEOPDj4Ue3UZwDw5rifXCQrAeTbQAeCOp6X5fK/z8VvXJpGZ9olyq/PhYEvSuOYCGC1o=;
Received: from chekov.greenie.muc.de ([193.149.48.178])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xeUsF-0000000010q-27td for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 10:07:41 +0000
Received: from chekov.greenie.muc.de (localhost [IPv6:0:0:0:0:0:0:0:1])
 by chekov.greenie.muc.de (8.18.2/8.18.1) with ESMTP id 6BIA7WC9095714;
 Fri, 18 Dec 2026 11:07:32 +0100 (CET)
 (envelope-from gert@chekov.greenie.muc.de)
Received: (from gert@localhost)
 by chekov.greenie.muc.de (8.18.2/8.18.1/Submit) id 6BIA7W1s095713;
 Fri, 18 Dec 2026 11:07:32 +0100 (CET) (envelope-from gert)
Date: Fri, 18 Dec 2026 11:07:32 +0100 (CET)
Message-Id: <202612181007.6BIA7W1s095713@chekov.greenie.muc.de>
From: Gert Doering <gert@greenie.muc.de>
To: Max Fillinger <max@max-fillinger.net>
X-Patchwork-State: Accepted
In-Reply-To: <20261216065746.12487-1-gert@greenie.muc.de>
References: <20261216065746.12487-1-gert@greenie.muc.de>
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xeUsF-0000000010q-27td
Subject: [Openvpn-devel] [PATCH applied] Re: Check that remote-cert-ku is
 parsed correctly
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

Thanks for taking this on & fixing it, and patiently enduring Razvan's
scrutiny ;-)

Since this is a bugfix with possibly sensitive consequences ("someone's
config being syntactically wrong, and we silently ignore it, thus not
doing the protection being asked for") it definitely needs a backport
to 2.7, arguably ("security") also 2.6.

There is a risk that we will break someone's config "this used to work!",
but in this case I feel we should rather err on the side of correctness.

Tested 2.7 and 2.6 versions by staring at the change (2.6 backport had
a conflict due to different whitespace conversions), and verified via
GHA builds.

Your patch has been applied to the master, release/2.7 and release/2.6
branch (security relevant bugfix).

commit cdc1b5b24ee691b9a78f45d288fd62a383d6dd47 (master)
commit 4b03ad4edfed02be89843eec1ae47cdaac5391b5 (release/2.7)
commit 4fa8cd5072b3fff8c9baba4642e9707994f2e22e (release/2.6)
Author: Max Fillinger
Date:   Wed Dec 16 07:57:39 2026 +0100

     Check that remote-cert-ku is parsed correctly

     Signed-off-by: Max Fillinger <max@max-fillinger.net>
     Acked-by: Razvan Cojocaru <razvanc@mailbox.org>
     Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2416
     Message-Id: <20261216065746.12487-1-gert@greenie.muc.de>
     URL: https://lore.kernel.org/openvpn-devel/20261216065746.12487-1-gert@greenie.muc.de
     Signed-off-by: Gert Doering <gert@greenie.muc.de>


--
kind regards,

Gert Doering



_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
