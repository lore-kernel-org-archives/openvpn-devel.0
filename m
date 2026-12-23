Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63170606A31A
	for <openvpn-devel@archiver.kernel.org>; Wed, 23 Dec 2026 11:53:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=DMpx+eEo;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=kCZf59zD;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=WEPULEG1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Cc:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:References:In-Reply-To:To:From:Message-Id:
	Date:Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=YlEnpMNG334iylwEFlt03qKckX+ZUb4swcC/wKujowA=; b=DMpx+eEolOZMhJ
	D8YS4Wscwg0r2T9kaJ8q7X/mxA/vO99VwWhK7nAX4iHJKvlVKyvKTiib67dl5nKeCo+OdZNjJ4QHZ
	0YEPnrUbuKtYi7ntmdYyPnxFuiALQoN1V8t7YFxYBuU5FyFdDOR2f/noscu6ZKFCVtxi3g4G9wXSs
	JAE=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xgKuB-000000007J0-0F9R;
	Wed, 23 Dec 2026 11:53:15 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@chekov.greenie.muc.de>)
 id 1xgKu9-000000007It-2Q1L for openvpn-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 11:53:13 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=References:In-Reply-To:Subject:Cc:To:From:
 Message-Id:Date:Sender:Reply-To:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=BJQHGjxrZpyc07B52bRX+7J/H6eW4Iy2N4x573JM5so=; b=k
 CZf59zD44On8vbIP+e3v5t31sfxv+kA1lI4W7SgS+zJtQip0qtC06DHd/3KIVkYXDaSrdG6Azo6O6
 HhE8yK4Smu0wzAPq+vQJvtwE7/0H1yffhvhFZs8GYrU8Mrde+XU/rButedkbTHvBYaMulXzfLzXdp
 WKZVqU9I6sphY2Bw=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=References:In-Reply-To:Subject:Cc:To:From:Message-Id:Date:Sender:Reply-To
 :MIME-Version:Content-Type:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=BJQHGjxrZpyc07B52bRX+7J/H6eW4Iy2N4x573JM5so=; b=WEPULEG1MS2a62Zv++IhQ3qOIA
 YDT3+mj5jmLf1wnL/FZ3lgzXb5iiZMSbMV5Jzgv2LkvxhKPMkXqGI9GlsW9U+24eeDYP2JT8nXcyS
 bO//u5cbH+PEfDW2OWnedMVV1k5sPtp+oc9jiTDDDl0yFLrBAQZY8KC401MgdGiuyCjo=;
Received: from chekov.greenie.muc.de ([193.149.48.178])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xgKu8-000000004j0-38SH for openvpn-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 11:53:13 +0000
Received: from chekov.greenie.muc.de (localhost [IPv6:0:0:0:0:0:0:0:1])
 by chekov.greenie.muc.de (8.18.2/8.18.1) with ESMTP id 6BNBqu9C033119;
 Wed, 23 Dec 2026 12:52:56 +0100 (CET)
 (envelope-from gert@chekov.greenie.muc.de)
Received: (from gert@localhost)
 by chekov.greenie.muc.de (8.18.2/8.18.1/Submit) id 6BNBquF3033118;
 Wed, 23 Dec 2026 12:52:56 +0100 (CET) (envelope-from gert)
Date: Wed, 23 Dec 2026 12:52:56 +0100 (CET)
Message-Id: <202612231152.6BNBquF3033118@chekov.greenie.muc.de>
From: Gert Doering <gert@greenie.muc.de>
To: Frank Lichtenheld <frank@lichtenheld.com>
X-Patchwork-State: Accepted
In-Reply-To: <20261222220552.26146-1-gert@greenie.muc.de>
References: <20261222220552.26146-1-gert@greenie.muc.de>
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xgKu8-000000004j0-38SH
Subject: [Openvpn-devel] [PATCH applied] Re: socks: Fix sign-conversion
 warning in recv_socks_reply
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
X-Spam-Status: No, score=-10.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

If we assign an uint8_t to it and treat it as "binary values", this
sounds like a good data type to use ;-) - also Razvan and BB like it
(technically there are failures in BB, but these are from the pool.c
unit test which is the first in the series, so affects all later
test runs).

Your patch has been applied to the master branch.

commit fc6fbcb0f6cdd4e3f50d0a2f1d563378e0f30f22
Author: Frank Lichtenheld
Date:   Tue Dec 22 23:05:47 2026 +0100

     socks: Fix sign-conversion warning in recv_socks_reply

     Signed-off-by: Frank Lichtenheld <frank@lichtenheld.com>
     Acked-by: Razvan Cojocaru <razvanc@mailbox.org>
     Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2456
     Message-Id: <20261222220552.26146-1-gert@greenie.muc.de>
     URL: https://lore.kernel.org/openvpn-devel/20261222220552.26146-1-gert@greenie.muc.de
     Signed-off-by: Gert Doering <gert@greenie.muc.de>


--
kind regards,

Gert Doering



_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
