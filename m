Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2062F606A31A
	for <openvpn-devel@archiver.kernel.org>; Fri, 25 Dec 2026 18:09:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=BR1La1uq;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=P9JPXn8R;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=JuxatGwM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Cc:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:References:In-Reply-To:To:From:Message-Id:
	Date:Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=8E00nUVXMY/AyNwqGBT7x7GCznTzVy/XpdvyoXYWuC4=; b=BR1La1uqbtHTcn
	lAFX0OialYFs3idygZ27Cm78e3cfjXNRL+1OipKKOx/g4YiSXjLIzazVZ+jAhUieUjde8Ta82sRuq
	km4ourDTqCGPZ6VIwlfyTj59/irDZ+ZOvfOnEXMpmJpn48zfmcpM4RDXkmh9Fn3DXNNssXyWyUF41
	g0k=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xh9jI-000000000Rp-1qtU;
	Fri, 25 Dec 2026 18:09:24 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@chekov.greenie.muc.de>)
 id 1xh9jH-000000000Ri-3eA1 for openvpn-devel@lists.sourceforge.net;
 Fri, 25 Dec 2026 18:09:23 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=References:In-Reply-To:Subject:Cc:To:From:
 Message-Id:Date:Sender:Reply-To:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=5a7Nm3eYGOLXapOLWe1vI8/OzmiKGF0CorvIeK+FCPU=; b=P
 9JPXn8RLf8pMvRn9yf24p0rjNOKd5v3XjqzKqdA7rRVkM8Rc06DeYNKAKxPqgdjrMVDaPDkzb93Gq
 1J1OPHdvLfMoajg0fxovThxMDJ9BNylwuoY6xjIJrp3UdcelCymtroUVjiuWGwIFIMCnQMNDEC3Us
 cD2l8FpC/hCmsCas=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=References:In-Reply-To:Subject:Cc:To:From:Message-Id:Date:Sender:Reply-To
 :MIME-Version:Content-Type:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=5a7Nm3eYGOLXapOLWe1vI8/OzmiKGF0CorvIeK+FCPU=; b=JuxatGwMZY2G3thdC4YPgfdbAq
 bEEN5Q5W0LE9dETIZVAhl2cWPcn0XPybrxpXkjZ4fuCk8nDNB9lJl/6B/+sLCvrRh9df6OJHU29Q+
 eiTa6JoX1sTkx6PniZWdHTn7EGCMDsHTgHSQoxTSWWxyXk4x142CyG+tJSCoO2XDdvcw=;
Received: from chekov.greenie.muc.de ([193.149.48.178])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xh9jG-00000000397-28BM for openvpn-devel@lists.sourceforge.net;
 Fri, 25 Dec 2026 18:09:23 +0000
Received: from chekov.greenie.muc.de (localhost [IPv6:0:0:0:0:0:0:0:1])
 by chekov.greenie.muc.de (8.18.2/8.18.1) with ESMTP id 6BPI9ECZ031419;
 Fri, 25 Dec 2026 19:09:14 +0100 (CET)
 (envelope-from gert@chekov.greenie.muc.de)
Received: (from gert@localhost)
 by chekov.greenie.muc.de (8.18.2/8.18.1/Submit) id 6BPI9EKV031418;
 Fri, 25 Dec 2026 19:09:14 +0100 (CET) (envelope-from gert)
Date: Fri, 25 Dec 2026 19:09:14 +0100 (CET)
Message-Id: <202612251809.6BPI9EKV031418@chekov.greenie.muc.de>
From: Gert Doering <gert@greenie.muc.de>
To: Robson Pereira <robsonapwork@gmail.com>
X-Patchwork-State: Accepted
In-Reply-To: <CAKcchat6HZ+bhXM_moyBHPPO-xDYe2T46tx0v_BPZrOmJE8W3w@mail.gmail.com>
References: <CAKcchat6HZ+bhXM_moyBHPPO-xDYe2T46tx0v_BPZrOmJE8W3w@mail.gmail.com>
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xh9jG-00000000397-28BM
Subject: [Openvpn-devel] [PATCH applied] Re: dco: refuse --client-nat and
 --block-ipv6, configured or pushed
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
X-Spam-Status: No, score=-10.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thanks for fixing this, and with coordinating with Gofur.

Looked at the change ("makes sense"), ran client/server tests with and
without DCO on an Ubuntu system.  Didn't try actually setting these
options, but from the context around, this is straightforward.

Your patch has been applied to the master and release/2.7 branch (bugfix).

commit bb85d4e67145b80d003ae446bebcfcd67ee8c5cc (master)
commit 95c9cf85a209cbd80eaea21a1ea9cc9deb22eee9 (release/2.7)
Author: Robson Pereira
Date:   Sun Dec 20 19:00:33 2026 +0000

     dco: refuse --client-nat and --block-ipv6, configured or pushed

     Signed-off-by: gofur triad <gofursp@gmail.com>
     Signed-off-by: Robson Pereira <robsonapwork@gmail.com>
     Acked-by: Gert Doering <gert@greenie.muc.de>
     Message-Id: <CAKcchat6HZ+bhXM_moyBHPPO-xDYe2T46tx0v_BPZrOmJE8W3w@mail.gmail.com>
     URL: https://lore.kernel.org/openvpn-devel/CAKcchat6HZ+bhXM_moyBHPPO-xDYe2T46tx0v_BPZrOmJE8W3w@mail.gmail.com
     Signed-off-by: Gert Doering <gert@greenie.muc.de>


--
kind regards,

Gert Doering



_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
