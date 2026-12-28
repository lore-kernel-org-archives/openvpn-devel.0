Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5EF9606A31F
	for <openvpn-devel@archiver.kernel.org>; Mon, 28 Dec 2026 22:08:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=RsShwt5E;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=UKFOO9yP;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Q9FL5vTj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Cc:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:References:In-Reply-To:To:From:Message-Id:
	Date:Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/wrLvdbrPlKo7Xo4buB6C8FsVatbOnenlj4meGKxf+w=; b=RsShwt5ERhZgxs
	I+azK15s0Rdf6BUAW+alyU3n9+tV0CphnrWkvBZiH/A6Ep48E93X3cS0W+WmAAwIvofNz4zSEr32h
	g2mN/Q01iX0+8JZJG7irHU/HJU+kQJWxSzeZRVdmqdcTco5aWC5B1iq6UUkTrneGhNBmMuffJqtlK
	1PE=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xiItZ-000000002Gb-3lMD;
	Mon, 28 Dec 2026 22:08:45 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@chekov.greenie.muc.de>)
 id 1xiItZ-000000002GT-15LN for openvpn-devel@lists.sourceforge.net;
 Mon, 28 Dec 2026 22:08:45 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=References:In-Reply-To:Subject:Cc:To:From:
 Message-Id:Date:Sender:Reply-To:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=1xcRcWV3hS/pQxjL68SO8xfh3oJglEYSTbF61DJNY9Y=; b=U
 KFOO9yPIzoZJMdz9y1ICX5x1TS8cnA3GTL3RbH854VCqUqkbpyIMuZ4nl1oW/Ap0aNRhDkIWKuNSu
 6EhELQc/5Alj+0MtQgbN1+vzBODxWPZcGegDwfr7GHMlAPVP4NjCQi0Fc739QcZj9xQNxdpDU3zr8
 Q3lu1HFSwpo97sms=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=References:In-Reply-To:Subject:Cc:To:From:Message-Id:Date:Sender:Reply-To
 :MIME-Version:Content-Type:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=1xcRcWV3hS/pQxjL68SO8xfh3oJglEYSTbF61DJNY9Y=; b=Q9FL5vTjerD7dw9p72JSHqMocW
 +H4lu8/R/EDwybkk659gOCDiSiMXMNqVxYWHOhjf7qgl2gDhPeJNsH2sQeovBQvgJyIkyQn3s3DwV
 9/zSvzruy07hIuSP6y4Mc0H3xO1w0mg0z6bYpldwhuRhRmRcpHTla8iYzjRap03P4h8Q=;
Received: from chekov.greenie.muc.de ([193.149.48.178])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xiItT-000000006AW-1Tf7 for openvpn-devel@lists.sourceforge.net;
 Mon, 28 Dec 2026 22:08:40 +0000
Received: from chekov.greenie.muc.de (localhost [IPv6:0:0:0:0:0:0:0:1])
 by chekov.greenie.muc.de (8.18.2/8.18.1) with ESMTP id 6BSM8WGM061335;
 Mon, 28 Dec 2026 23:08:32 +0100 (CET)
 (envelope-from gert@chekov.greenie.muc.de)
Received: (from gert@localhost)
 by chekov.greenie.muc.de (8.18.2/8.18.1/Submit) id 6BSM8Wmu061334;
 Mon, 28 Dec 2026 23:08:32 +0100 (CET) (envelope-from gert)
Date: Mon, 28 Dec 2026 23:08:32 +0100 (CET)
Message-Id: <202612282208.6BSM8Wmu061334@chekov.greenie.muc.de>
From: Gert Doering <gert@greenie.muc.de>
To: Lev Stipakov <lev@openvpn.net>
X-Patchwork-State: Accepted
In-Reply-To: <20261222122337.29263-1-gert@greenie.muc.de>
References: <20261222122337.29263-1-gert@greenie.muc.de>
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xiItT-000000006AW-1Tf7
Subject: [Openvpn-devel] [PATCH applied] Re: probe: Bind probe sockets like
 the connection socket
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
X-Spam-Status: No, score=-9.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is rewriting half the things I didn't like about 1747 (the local
AF_ to PROBE_AF_ mappery)... so, progress :-) - and the binding seems to
work for a totally unsophisticated test with 1 bound v4, one bound v6
<connection> and +2 unbound...  as this affects only client-side code
(plus one hunk in forward.c) just ran a t_client test on it (pass).

Your patch has been applied to the master branch.

commit 6124831c9b482ba7d3f7b5151277d7ea7a6d2644
Author: Lev Stipakov
Date:   Tue Dec 22 13:23:32 2026 +0100

     probe: Bind probe sockets like the connection socket

     Signed-off-by: Lev Stipakov <lev@openvpn.net>
     Acked-by: Steffan Karger <steffan@karger.me>
     Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2420
     Message-Id: <20261222122337.29263-1-gert@greenie.muc.de>
     URL: https://lore.kernel.org/openvpn-devel/20261222122337.29263-1-gert@greenie.muc.de
     Signed-off-by: Gert Doering <gert@greenie.muc.de>


--
kind regards,

Gert Doering



_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
