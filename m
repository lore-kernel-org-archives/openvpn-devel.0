Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9616606A31A
	for <openvpn-devel@archiver.kernel.org>; Wed,  2 Dec 2026 11:55:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=F+6mEEei;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=d0mj5v9W;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=SVuRnAhX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Cc:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:References:In-Reply-To:To:From:Message-Id:
	Date:Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=cdWcLciV3CjqnZRycDmclRneVZDLA8JsT/Lr3uKuijQ=; b=F+6mEEei7F4W16
	pqypoL/d7SFN+5BhP0y6JaGkW+84/rSlzvUvEzAxLdu6YCZjFJQgvy5XN0Z/y+vIq5oYXyPpYT8Ep
	1eQk46OABl/rdHljOqtkGbRnKEghLCMFxnPXfheYeuzBQ5NMeQvaF2wnt+n2rCFIePFyojH4kng+P
	0w8=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xYivz-000000005rq-1A7N;
	Wed, 02 Dec 2026 11:55:39 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@chekov.greenie.muc.de>)
 id 1xYivy-000000005rj-0GTe for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 11:55:38 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=References:In-Reply-To:Subject:Cc:To:From:
 Message-Id:Date:Sender:Reply-To:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=mp6x7Sn0uw2iLpobadzblUXj1JYwivUyDNfrZzSZp3w=; b=d
 0mj5v9WRBgKjP+/EolOq8i+ZImcKoA871FkWFDrzlZFsrO+0zgo5rbm1DBXgWN65C8Bj/wblwuhDW
 vdAeAvQXkGaU0MnoOFAcbLa2uZfA2EMvbeYXsZXDHkwwvXPgisM4h6BMEN1KRRMRjl9tB97vRD2zg
 yMOmzmGzdqj93ZXU=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=References:In-Reply-To:Subject:Cc:To:From:Message-Id:Date:Sender:Reply-To
 :MIME-Version:Content-Type:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=mp6x7Sn0uw2iLpobadzblUXj1JYwivUyDNfrZzSZp3w=; b=SVuRnAhXe0DbSsCmGjrk1oyjzp
 pJghEILLYzXdEuNRvhwaHS14ilBJyTltVpqDin3OR9Z+ryiBkM7S9W2Ol6JbRt0sMBtZRyAOouDK8
 DTSKXSWzwH5S1Y3p3HFZ1IZxUUnpRSadI2bdMrEOCxJWQYJTJraB7JfwW35ziKKP58TY=;
Received: from chekov.greenie.muc.de ([193.149.48.178])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xYivx-000000002N4-0ixu for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 11:55:37 +0000
Received: from chekov.greenie.muc.de (localhost [IPv6:0:0:0:0:0:0:0:1])
 by chekov.greenie.muc.de (8.18.2/8.18.1) with ESMTP id 6B2BtU0g016818;
 Wed, 2 Dec 2026 12:55:30 +0100 (CET)
 (envelope-from gert@chekov.greenie.muc.de)
Received: (from gert@localhost)
 by chekov.greenie.muc.de (8.18.2/8.18.1/Submit) id 6B2BtU4K016817;
 Wed, 2 Dec 2026 12:55:30 +0100 (CET) (envelope-from gert)
Date: Wed, 2 Dec 2026 12:55:30 +0100 (CET)
Message-Id: <202612021155.6B2BtU4K016817@chekov.greenie.muc.de>
From: Gert Doering <gert@greenie.muc.de>
To: Gianmarco De Gregori <gianmarco@mandelbit.com>
X-Patchwork-State: Accepted
In-Reply-To: <20261118175328.32744-1-gert@greenie.muc.de>
References: <20261118175328.32744-1-gert@greenie.muc.de>
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xYivx-000000002N4-0ixu
Subject: [Openvpn-devel] [PATCH applied] Re: socket: pause the listeners
 when accept() runs out of resources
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

Reproducing this is not easy ("TCP server with seriously-limited file
descriptors and many client instances"), so I have only stared at code
and ran the normal test sets - which came back fine.

I would like to see this in 2.7 (because it makes OpenVPN more robust
in low-resource situations), but the code is different enough that
I don't trust myself to handle the conflicts correctly.  So master for
now, 2.7 later.

Your patch has been applied to the master branch.

commit eea8240de4612635df7705bf62d42a49e82e91ef
Author: Gianmarco De Gregori
Date:   Wed Nov 18 18:53:23 2026 +0100

     socket: pause the listeners when accept() runs out of resources

     Signed-off-by: Gianmarco De Gregori <gianmarco@mandelbit.com>
     Acked-by: Razvan Cojocaru <razvanc@mailbox.org>
     Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2210
     Message-Id: <20261118175328.32744-1-gert@greenie.muc.de>
     URL: https://www.mail-archive.com/openvpn-devel@lists.sourceforge.net/msg41645.html
     Signed-off-by: Gert Doering <gert@greenie.muc.de>


--
kind regards,

Gert Doering



_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
