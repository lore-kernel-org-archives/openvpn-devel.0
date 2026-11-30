Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3ACE606A331
	for <openvpn-devel@archiver.kernel.org>; Mon, 30 Nov 2026 08:20:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=YBJvVp9h;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=QFu3VOM1;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=EfqKnFlK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Cc:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:References:In-Reply-To:To:From:Message-Id:
	Date:Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Q5sMCAxGhfBmFNB9bkWv5LQRnbJUGoknRXhC0xELdsc=; b=YBJvVp9huk9kqi
	XzG2bKB74WsMkhWVdeEViGZKxV5hZWdGqQJKIudt2zGLee1XnqSczSFxXLaNmSokm9vEJVk9opiGc
	KW7rAkO38OG9dGOAiP+sLHK/QOQR0MXmlXdlwH1XvivukUKhkxl9+PzH/tPmoDg09lTK3kg9kW2SB
	/Uc=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xXwcZ-000000007Tw-2G9L;
	Mon, 30 Nov 2026 08:20:23 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@chekov.greenie.muc.de>)
 id 1xXwcP-000000007Tk-3wZC for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 08:20:13 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=References:In-Reply-To:Subject:Cc:To:From:
 Message-Id:Date:Sender:Reply-To:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=7CKsmhH+Yp3GmHvyntv/T0kb1a+gH6/rV0ll16LZ/zk=; b=Q
 Fu3VOM1M1wJ9scGDtAZmvcKd3clHAHIW16zM25v6XhAE8PWyPDQ1RmWYtGV3wozezmmDEvgQHNE6b
 zov7GNEnL1odoQaXvLHeZ9Yc89HR/XTkxsfH7ck3u7XXl1GI3o1XnHcd152RtN6L7zK3VGJeYOZ+R
 HxlN+gmj+0vNfhFk=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=References:In-Reply-To:Subject:Cc:To:From:Message-Id:Date:Sender:Reply-To
 :MIME-Version:Content-Type:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=7CKsmhH+Yp3GmHvyntv/T0kb1a+gH6/rV0ll16LZ/zk=; b=EfqKnFlKOwsrqT5a6F/jYi0KUB
 Ve0PGwvvF3oPD+3NM7Uakf7PQ9XMFUtfRDfwAZgahaTmtkdDPgNZePT5Nk1EusEjpA4YaiHJqX8FW
 6uTxtJ7kK/FmDA+yaH0XRwxu3biGIXYLFzvDLflxFdJLA6hrUsxbtB44/UeDYJAjtjNY=;
Received: from chekov.greenie.muc.de ([193.149.48.178])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xXwcM-000000002yx-1hmr for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 08:20:13 +0000
Received: from chekov.greenie.muc.de (localhost [IPv6:0:0:0:0:0:0:0:1])
 by chekov.greenie.muc.de (8.18.2/8.18.1) with ESMTP id 6AU8JxKm005836;
 Mon, 30 Nov 2026 09:19:59 +0100 (CET)
 (envelope-from gert@chekov.greenie.muc.de)
Received: (from gert@localhost)
 by chekov.greenie.muc.de (8.18.2/8.18.1/Submit) id 6AU8JwM3005835;
 Mon, 30 Nov 2026 09:19:58 +0100 (CET) (envelope-from gert)
Date: Mon, 30 Nov 2026 09:19:58 +0100 (CET)
Message-Id: <202611300819.6AU8JwM3005835@chekov.greenie.muc.de>
From: Gert Doering <gert@greenie.muc.de>
To: Heiko Hund <heiko@ist.eigentlich.net>
X-Patchwork-State: Accepted
In-Reply-To: <20261129185742.26723-1-gert@greenie.muc.de>
References: <20261129185742.26723-1-gert@greenie.muc.de>
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xXwcM-000000002yx-1hmr
Subject: [Openvpn-devel] [PATCH applied] Re: openvpnserv: don't stop if the
 next pipe instance cannot be created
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

This sounds like a reasonable improvement in error handling - I think
this will only happen infrequently (like "resource starvation" on 
file handles, or memory, or whatever) - otherwise we'd have heard more
about it.  But still, in a service context, "not die in case of a 
recoverable error" is a plus ;-)

Have not tested beyond "does it compile".

We discussed whether this should go to 2.7, and since this only happens
very rarely (if at all), Heiko said "master is good enough".

Your patch has been applied to the master branch.

commit 2a56543c2044db9d604ba289a1a528f8ced24c55
Author: Heiko Hund
Date:   Sun Nov 29 19:57:37 2026 +0100

     openvpnserv: don't stop if the next pipe instance cannot be created

     Signed-off-by: Heiko Hund <heiko@ist.eigentlich.net>
     Acked-by: Frank Lichtenheld <frank@lichtenheld.com>
     Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2114
     Message-Id: <20261129185742.26723-1-gert@greenie.muc.de>
     URL: https://www.mail-archive.com/openvpn-devel@lists.sourceforge.net/msg42164.html
     Signed-off-by: Gert Doering <gert@greenie.muc.de>


--
kind regards,

Gert Doering



_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
