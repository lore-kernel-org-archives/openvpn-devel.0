Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE3B6606A31C
	for <openvpn-devel@archiver.kernel.org>; Sun, 29 Nov 2026 21:47:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=gDfScSeF;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=AEBgGlGB;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=PjMqCpe4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Cc:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:References:In-Reply-To:To:From:Message-Id:
	Date:Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=SKuWBdZ6w5pFIjccPLehdTQi+gIRupDLj1pLx0fl8h4=; b=gDfScSeF0l7x/d
	kN05OK4GmkzQ8FPh1Ynvxoq65N3cEjKwAHETsPKrCxFFI0wxXS3EtuFTW9LIuAO92SQAqzuGunEvN
	U+9Ug2hKvQUjCtB8+xCzVRjpwdBXzDaGLjV3WaL45UQblRibbRqcAXW3SM2Cswm5LKegtwUNKWPXT
	ZyQ=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xXmk0-000000003Iq-2nwR;
	Sun, 29 Nov 2026 21:47:24 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@chekov.greenie.muc.de>)
 id 1xXmjy-000000003Ij-49B5 for openvpn-devel@lists.sourceforge.net;
 Sun, 29 Nov 2026 21:47:22 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=References:In-Reply-To:Subject:Cc:To:From:
 Message-Id:Date:Sender:Reply-To:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=+FSfENurasxwXvFSo6AHgcK+CWzbxg7s6P7S1E2upgQ=; b=A
 EBgGlGBLrdrQtkFTrGYisUKSgF7SJwjjw008HGDyEQA7gAWITG/CfauI7h1lYwmHshmMVzwBvra84
 7z8BfEX2iuzT3dXa+MTkqFyjNgYGPfsVEdfeNLKSHR/BADAtdqe2ZZ56/s8Y+xmeihCLzQ7FvzWg8
 0l2a1BXauG9p2TMk=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=References:In-Reply-To:Subject:Cc:To:From:Message-Id:Date:Sender:Reply-To
 :MIME-Version:Content-Type:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=+FSfENurasxwXvFSo6AHgcK+CWzbxg7s6P7S1E2upgQ=; b=PjMqCpe4kXz6XY7dQaci8IHOUe
 dNoO7wWl4KuBRYBk0HvqjT4znyx6XECzlGn0LD2X2nlabPhf1LI5Y4Ovm/lj6BLpyyLsYYdthMoON
 Q6ASRMr8xcw52Y5/RuaWi3yAbPSRNIif5UGc8tUL8uRqLu9dMAWVnu26sTGwwiLdBTZ0=;
Received: from chekov.greenie.muc.de ([193.149.48.178])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xXmjx-000000000op-1Zpt for openvpn-devel@lists.sourceforge.net;
 Sun, 29 Nov 2026 21:47:22 +0000
Received: from chekov.greenie.muc.de (localhost [IPv6:0:0:0:0:0:0:0:1])
 by chekov.greenie.muc.de (8.18.2/8.18.1) with ESMTP id 6ATLlEJ2002087;
 Sun, 29 Nov 2026 22:47:14 +0100 (CET)
 (envelope-from gert@chekov.greenie.muc.de)
Received: (from gert@localhost)
 by chekov.greenie.muc.de (8.18.2/8.18.1/Submit) id 6ATLlEhq002086;
 Sun, 29 Nov 2026 22:47:14 +0100 (CET) (envelope-from gert)
Date: Sun, 29 Nov 2026 22:47:14 +0100 (CET)
Message-Id: <202611292147.6ATLlEhq002086@chekov.greenie.muc.de>
From: Gert Doering <gert@greenie.muc.de>
To: Razvan Cojocaru <razvanc@mailbox.org>
X-Patchwork-State: Accepted
In-Reply-To: <20261129164306.12327-1-gert@greenie.muc.de>
References: <20261129164306.12327-1-gert@greenie.muc.de>
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xXmjx-000000000op-1Zpt
Subject: [Openvpn-devel] [PATCH applied] Re: Remove the no-op
 VALGRIND_MAKE_READABLE() macro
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

Thanks for the pointer to the valgrind docs - so whatever this used to
do, it does not anymore, and out it goes... cleanup, so no 2.7 needed.

Supposedly people still run OpenVPN with valgrind... so I wonder if
changes are need, or it just works nowadays?

Your patch has been applied to the master branch.

commit bdec6144f9aebb745d02951a156d034b981b8c37
Author: Razvan Cojocaru
Date:   Sun Nov 29 17:43:00 2026 +0100

     Remove the no-op VALGRIND_MAKE_READABLE() macro

     Signed-off-by: Razvan Cojocaru <razvanc@mailbox.org>
     Acked-by: Gert Doering <gert@greenie.muc.de>
     Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2366
     Message-Id: <20261129164306.12327-1-gert@greenie.muc.de>
     URL: https://www.mail-archive.com/openvpn-devel@lists.sourceforge.net/msg42152.html
     Signed-off-by: Gert Doering <gert@greenie.muc.de>


--
kind regards,

Gert Doering



_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
