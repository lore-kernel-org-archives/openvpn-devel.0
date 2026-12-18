Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDC45606A32D
	for <openvpn-devel@archiver.kernel.org>; Fri, 18 Dec 2026 14:12:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=dH4NNCwV;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=e9nYdUwM;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=LVdYkwJs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Cc:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:References:In-Reply-To:To:From:Message-Id:
	Date:Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=qGCET66vxziDo1wQKHBMa5XZkNu0ZNSu4EIsOMzDVIk=; b=dH4NNCwV3QbvA7
	BInGdUsGydfuLeT6PrZ77l9CdUZzwogqYyAwG682Gu7XHzwyf5oinFUOweYf7Vm+mENLJ6+SA2+kE
	iOIRAEhKHwone+HEAcTxlP9UtrbDzC2z/BTP9aWCta8vd99E9vFz9QKr/fdvXsBR5Rc8szBzTfN77
	n3U=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xeYgp-000000000T2-0AHR;
	Fri, 18 Dec 2026 14:12:07 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@chekov.greenie.muc.de>)
 id 1xeYgn-000000000So-1X0A for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 14:12:05 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=References:In-Reply-To:Subject:Cc:To:From:
 Message-Id:Date:Sender:Reply-To:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=Fu+ZOZ07pJUw3eifAwCDZuGDPG3Gex+x0Xz1Af3G7Hk=; b=e
 9nYdUwMpvqap8/oe9t+JjXxsyX8zMGD8GkCzT7NHqZG5hcHm+W72RGg12gJ6aV+/eJyS6M2AvEU60
 OkIsP0d2jLeErUZlND4R7fe9MmO3mqEzM/Up8L7RvSf7gzgChpO61LgI5o0O5jlkgr3H96GjuQvaK
 bBrD8RUlnfFEb+/4=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=References:In-Reply-To:Subject:Cc:To:From:Message-Id:Date:Sender:Reply-To
 :MIME-Version:Content-Type:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Fu+ZOZ07pJUw3eifAwCDZuGDPG3Gex+x0Xz1Af3G7Hk=; b=LVdYkwJsCFbcQr0JqvyJ6lyWvB
 UkuIU8d19PpcBnEVYZMwJD0nvLmGChYXDkVWdHHeuku/DxvJG84ZIi2mpudzyI2iiN2aGf0zKjFfe
 ONIL2gkRRG/rY9c8X4dTG9AFRFiTPlhtkja9SlRZrid3cLJG3eSnZ3Wius5MicRoo/YM=;
Received: from chekov.greenie.muc.de ([193.149.48.178])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xeYgl-000000005oj-00fT for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 14:12:05 +0000
Received: from chekov.greenie.muc.de (localhost [IPv6:0:0:0:0:0:0:0:1])
 by chekov.greenie.muc.de (8.18.2/8.18.1) with ESMTP id 6BIEBuAU021678;
 Fri, 18 Dec 2026 15:11:56 +0100 (CET)
 (envelope-from gert@chekov.greenie.muc.de)
Received: (from gert@localhost)
 by chekov.greenie.muc.de (8.18.2/8.18.1/Submit) id 6BIEBuBX021677;
 Fri, 18 Dec 2026 15:11:56 +0100 (CET) (envelope-from gert)
Date: Fri, 18 Dec 2026 15:11:56 +0100 (CET)
Message-Id: <202612181411.6BIEBuBX021677@chekov.greenie.muc.de>
From: Gert Doering <gert@greenie.muc.de>
To: Max Fillinger <maximilian.fillinger@sentyron.com>
X-Patchwork-State: Accepted
In-Reply-To: <20261218135502.23356-1-gert@greenie.muc.de>
References: <20261218135502.23356-1-gert@greenie.muc.de>
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xeYgl-000000005oj-00fT
Subject: [Openvpn-devel] [PATCH applied] Re: Fix --show-tls output with Mbed
 TLS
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

Confirm... 

Without the patch

	For TLS 1.3 and newer (--tls-ciphersuites):


	For TLS 1.2 and older (--tls-cipher):

	TLS1-3-CHACHA20-POLY1305-SHA256
	TLS1-3-AES-256-GCM-SHA384
	TLS1-3-AES-128-GCM-SHA256
	TLS1-3-AES-128-CCM-SHA256
	TLS1-3-AES-128-CCM-8-SHA256
	TLS-ECDHE-RSA-WITH-CHACHA20-POLY1305-SHA256
	...

With the patch

	For TLS 1.3 and newer (--tls-ciphersuites):

	TLS1-3-CHACHA20-POLY1305-SHA256
	TLS1-3-AES-256-GCM-SHA384
	TLS1-3-AES-128-GCM-SHA256
	TLS1-3-AES-128-CCM-SHA256
	TLS1-3-AES-128-CCM-8-SHA256

	For TLS 1.2 and older (--tls-cipher):

	TLS-ECDHE-RSA-WITH-CHACHA20-POLY1305-SHA256
	...

"much better" (but see Arne's comment about setting them).


Your patch has been applied to the master and release/2.7 branch
(bugfix / long-term compat)

commit 16111c423adba386a550d3f791d784c8da8fb8ef (master)
commit 02067b0bc4a1a9c54c6357449108983c90e5e8b9 (release/2.7)
Author: Max Fillinger
Date:   Fri Dec 18 14:54:57 2026 +0100

     Fix --show-tls output with Mbed TLS

     Signed-off-by: Max Fillinger <maximilian.fillinger@sentyron.com>
     Acked-by: Arne Schwabe <arne-openvpn@rfc2549.org>
     Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2442
     Message-Id: <20261218135502.23356-1-gert@greenie.muc.de>
     URL: https://lore.kernel.org/openvpn-devel/20261218135502.23356-1-gert@greenie.muc.de
     Signed-off-by: Gert Doering <gert@greenie.muc.de>


--
kind regards,

Gert Doering



_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
