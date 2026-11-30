Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B908606A320
	for <openvpn-devel@archiver.kernel.org>; Mon, 30 Nov 2026 09:09:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=lEzgxxuf;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=DdkU6DKl;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=OQHgXDzz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Cc:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:References:In-Reply-To:To:From:Message-Id:
	Date:Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=wXF53xQ+OarRyArtb/4tZC8ZPOfjwaYfZDjOmumtuaA=; b=lEzgxxuf8ozwM5
	P0/PS9cbR0PLVWo2sbS8Z4YqISEntOagRyewACKRVCPFfrA+T7bXQZmLTXHa6kVW63OwsKCMuKn0Z
	/gHeHg1OqlupPMndajkFzWt9YKVq+JPSbYy/sL92JS+7V+JIE0llyUgDzqQIiNMMLVsjrEUApZJs4
	HbI=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xXxNp-0000000067t-17je;
	Mon, 30 Nov 2026 09:09:13 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@chekov.greenie.muc.de>)
 id 1xXxNo-0000000067m-1DZd for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 09:09:12 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=References:In-Reply-To:Subject:Cc:To:From:
 Message-Id:Date:Sender:Reply-To:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=P+GC8fxeBFhQ1YVDU94dtkwVaPFCBlNmBuQzsbJyyGg=; b=D
 dkU6DKlFfOGIGBCWcLzSk0i6jsiPB1loEQByC6xJ89bltEgKuTE5uJkP+a409vRYm+Y0F0uAdNnvk
 r7h1ksBnuT6fmezjMmAWIdajXus7zQxU6Op2+vOJieFUzOtDk0EbgNHWQFrckM/kjliwPp/py8NrN
 44fZ9dF7126i2wuY=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=References:In-Reply-To:Subject:Cc:To:From:Message-Id:Date:Sender:Reply-To
 :MIME-Version:Content-Type:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=P+GC8fxeBFhQ1YVDU94dtkwVaPFCBlNmBuQzsbJyyGg=; b=OQHgXDzzJGvHayKVUv7xHOmJtu
 e5kH3XIweErN3Bwcl0ureyfvgeZvpz6x8T3nEMSWsYBv86Wa8Vw3YHKNG6C+H+WBymwFGJxuHelvU
 uYoi5w6zluZ/rXHJYoVQmMv7vm/fDK/YO5cYAdPLP+9hy7qbun37aMs2SYRUFhIyneUc=;
Received: from chekov.greenie.muc.de ([193.149.48.178])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xXxNl-000000008LG-1JLG for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 09:09:12 +0000
Received: from chekov.greenie.muc.de (localhost [IPv6:0:0:0:0:0:0:0:1])
 by chekov.greenie.muc.de (8.18.2/8.18.1) with ESMTP id 6AU98wg2007847;
 Mon, 30 Nov 2026 10:08:58 +0100 (CET)
 (envelope-from gert@chekov.greenie.muc.de)
Received: (from gert@localhost)
 by chekov.greenie.muc.de (8.18.2/8.18.1/Submit) id 6AU98wxJ007846;
 Mon, 30 Nov 2026 10:08:58 +0100 (CET) (envelope-from gert)
Date: Mon, 30 Nov 2026 10:08:58 +0100 (CET)
Message-Id: <202611300908.6AU98wxJ007846@chekov.greenie.muc.de>
From: Gert Doering <gert@greenie.muc.de>
To: Heiko Hund <heiko@ist.eigentlich.net>
X-Patchwork-State: Accepted
In-Reply-To: <20261121094701.28638-1-gert@greenie.muc.de>
References: <20261121094701.28638-1-gert@greenie.muc.de>
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xXxNl-000000008LG-1JLG
Subject: [Openvpn-devel] [PATCH applied] Re: openvpnserv: keep NRPT exclude
 data if one address family fails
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

Another of those rare edge cases (why would it error?) but still, a bug,
so it's good it's getting fixed :-)

Backport to 2.7 tested via GHA (basically "compile-tested" only - we
really need better CI testing of the iservice DNS magic, but I'm afraid
this will be really really hard...)

Your patch has been applied to the master and release/2.7 branch (bugfix).

commit 1da95a93ca25b1e79fad7c126685ad9263a7bd6f (master)
commit 7c8095a22d242edae524371336c6b2f05243af6f (release/2.7)
Author: Heiko Hund
Date:   Sat Nov 21 10:46:56 2026 +0100

     openvpnserv: keep NRPT exclude data if one address family fails

     Signed-off-by: Heiko Hund <heiko@ist.eigentlich.net>
     Acked-by: Razvan Cojocaru <razvanc@mailbox.org>
     Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2235
     Message-Id: <20261121094701.28638-1-gert@greenie.muc.de>
     URL: https://www.mail-archive.com/openvpn-devel@lists.sourceforge.net/msg41754.html
     Signed-off-by: Gert Doering <gert@greenie.muc.de>


--
kind regards,

Gert Doering



_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
