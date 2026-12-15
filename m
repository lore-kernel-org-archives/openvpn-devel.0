Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A466C606A31D
	for <openvpn-devel@archiver.kernel.org>; Tue, 15 Dec 2026 16:05:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=nDJblFFk;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=ASHBunmX;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=OJeayfxb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Cc:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:References:In-Reply-To:To:From:Message-Id:
	Date:Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/UfSgK0eO91GirgEhDt7ZqREjancEMZvsB3lHJIYwoI=; b=nDJblFFkg1PVyH
	akzQO4C/DJuHjzci2DxlG0s4tmz+YLnN7EHrnD78AdHlftdpm98LoUWh4zHhqAqnGKxaOY4mHcAhw
	x1s920ApX8FSF5J0e3Rl7fzPlceykVKyftw8/uyyAO6RnrWjNdV9CgZrKHnllH1PB/ELn3641ncfp
	RQk=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xdV1e-000000001tG-0jur;
	Tue, 15 Dec 2026 16:05:14 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@chekov.greenie.muc.de>)
 id 1xdV1c-000000001t9-0cuf for openvpn-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 16:05:12 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=References:In-Reply-To:Subject:Cc:To:From:
 Message-Id:Date:Sender:Reply-To:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=52DUJ8dCLLamZp6FO6Q1vQvmFh8+VQ71J5b/9iaQJ2A=; b=A
 SHBunmXsxflGVTn/7y2s6M09+YbJXPEPrA2r6v3rjnMqfjVD25TlrNwfhIcTJ5ipLeO2SZ25ay0IF
 TFXcopdahQXoP/jv9h4NXJzBf13t06N/vu4UiKS6JuV8MfmUNcDGDKTxEZaqgqYybulcFgT3VKTwy
 VO2G8XneoZBXM3rg=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=References:In-Reply-To:Subject:Cc:To:From:Message-Id:Date:Sender:Reply-To
 :MIME-Version:Content-Type:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=52DUJ8dCLLamZp6FO6Q1vQvmFh8+VQ71J5b/9iaQJ2A=; b=OJeayfxbJbN98ZyA1sZ5C64u0b
 4LRf0Pt9TvD82DaSczM6Nxy8QbqOlnymP9/PAbd7R8tUYvbX3VCGucnLbbfWFpcAG4faPd6j5lnmv
 +BGXFB/50CTQ3rGG3VVCKYAVcvv37nLYCQZaHDClsJMlgv7wH5wuhnHgqhFQRdeSKoug=;
Received: from chekov.greenie.muc.de ([193.149.48.178])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xdV1X-000000004XA-3VvY for openvpn-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 16:05:12 +0000
Received: from chekov.greenie.muc.de (localhost [IPv6:0:0:0:0:0:0:0:1])
 by chekov.greenie.muc.de (8.18.2/8.18.1) with ESMTP id 6BFG51vw072163;
 Tue, 15 Dec 2026 17:05:01 +0100 (CET)
 (envelope-from gert@chekov.greenie.muc.de)
Received: (from gert@localhost)
 by chekov.greenie.muc.de (8.18.2/8.18.1/Submit) id 6BFG4xZW072089;
 Tue, 15 Dec 2026 17:04:59 +0100 (CET) (envelope-from gert)
Date: Tue, 15 Dec 2026 17:04:59 +0100 (CET)
Message-Id: <202612151604.6BFG4xZW072089@chekov.greenie.muc.de>
From: Gert Doering <gert@greenie.muc.de>
To: Razvan Cojocaru <razvanc@mailbox.org>
X-Patchwork-State: Accepted
In-Reply-To: <20261214105525.395-1-gert@greenie.muc.de>
References: <20261214105525.395-1-gert@greenie.muc.de>
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xdV1X-000000004XA-3VvY
Subject: [Openvpn-devel] [PATCH applied] Re: options: reject --hand-window 0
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
X-Spam-Status: No, score=-10.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

We shouldn't be accepting configs that make us crash later...

2.7 backport verified via local compile (options.c infrastructure changed
quite a bit, but that one is in both branches :-) ).

Your patch has been applied to the master and release/2.7 branch (bugfix).

commit 4f2f0b7c5c4c149fad35b9639c91185c5b91d7d2 (master)
commit 82718af77430fa7aa77f3bbd8f27b749840b95e1 (release/2.7)
Author: Razvan Cojocaru
Date:   Mon Dec 14 11:55:20 2026 +0100

     options: reject --hand-window 0

     Signed-off-by: Razvan Cojocaru <razvanc@mailbox.org>
     Acked-by: Gert Doering <gert@greenie.muc.de>
     Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2401
     Message-Id: <20261214105525.395-1-gert@greenie.muc.de>
     URL: https://www.mail-archive.com/openvpn-devel@lists.sourceforge.net/msg42690.html
     Signed-off-by: Gert Doering <gert@greenie.muc.de>


--
kind regards,

Gert Doering



_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
