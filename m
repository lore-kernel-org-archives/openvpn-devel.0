Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B4A7606A69F
	for <openvpn-devel@archiver.kernel.org>; Wed, 23 Dec 2026 19:49:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=PAjoaxpk;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=cqx41Ez2;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=GVzkSL9a
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Cc:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:References:In-Reply-To:To:From:Message-Id:
	Date:Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=41QKRVLgkLrv3R/gCiBDRwcKaaZ/GgS0olYspAes5ig=; b=PAjoaxpkOGiKGk
	ySH6FJFFLVTV886juyloydXjWFc+VMCJGgOfVs6EYWqTkZExMRdSq3vRK6kigfVQd7Zcz4i2HGh9d
	34go6i8EizFC/dTKwjj4KbfGYqJQPO1JLIMqf85wH8Vao3MGO4V6OH0yW477HMyWjs6jxIvG/sO2A
	8YQ=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xgSLL-000000001Xf-0DtM;
	Wed, 23 Dec 2026 19:49:47 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@chekov.greenie.muc.de>)
 id 1xgSLI-000000001XY-10pZ for openvpn-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 19:49:44 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=References:In-Reply-To:Subject:Cc:To:From:
 Message-Id:Date:Sender:Reply-To:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=WyyI1mhz9sigQVz5daUMNEOJbrOIR1XP7+mNQs2ds9c=; b=c
 qx41Ez26nsBnBPs62m7SHuIZMb74AMzcAtFnDWuy0vbAXF+Wky7/xr77Mzj50+a8eSYto2GKZufK+
 Uj7qMn1HOuqHv+VqkV/kXN6OAehbXYNvkZRjccG0aMx0Cy+pYDeeds0A3WMzNRwvaAjaAUwaQYLf7
 3wYdOBUvKnIX54HI=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=References:In-Reply-To:Subject:Cc:To:From:Message-Id:Date:Sender:Reply-To
 :MIME-Version:Content-Type:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=WyyI1mhz9sigQVz5daUMNEOJbrOIR1XP7+mNQs2ds9c=; b=GVzkSL9aCbJEDtIBQxasSKvx4s
 MPNQNjXE2FTFXOGZ7uNY71lAJxo0mRZMLyTE2c0T23dUM8aa5drCX+DPpHBcllsiM9z1yl9gSCb9L
 YV90Ek2orHCyIwG83jQ8r8dYVJqmHZLTITf5WAiJHiq3ullxggeEdM+X7KMT+1OneApg=;
Received: from chekov.greenie.muc.de ([193.149.48.178])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xgSLG-000000006PM-2lwJ for openvpn-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 19:49:44 +0000
Received: from chekov.greenie.muc.de (localhost [IPv6:0:0:0:0:0:0:0:1])
 by chekov.greenie.muc.de (8.18.2/8.18.1) with ESMTP id 6BNJnaMj047742;
 Wed, 23 Dec 2026 20:49:36 +0100 (CET)
 (envelope-from gert@chekov.greenie.muc.de)
Received: (from gert@localhost)
 by chekov.greenie.muc.de (8.18.2/8.18.1/Submit) id 6BNJnZCJ047741;
 Wed, 23 Dec 2026 20:49:35 +0100 (CET) (envelope-from gert)
Date: Wed, 23 Dec 2026 20:49:35 +0100 (CET)
Message-Id: <202612231949.6BNJnZCJ047741@chekov.greenie.muc.de>
From: Gert Doering <gert@greenie.muc.de>
To: Arne Schwabe <arne@rfc2549.org>
X-Patchwork-State: Accepted
In-Reply-To: <20261223163907.31966-1-gert@greenie.muc.de>
References: <20261223163907.31966-1-gert@greenie.muc.de>
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xgSLG-000000006PM-2lwJ
Subject: [Openvpn-devel] [PATCH applied] Re: Fix argv_printf parameters to
 correctly use unsigned for netbits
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

A nicely trivial one... netbits are unsigned, so "print with %u" makes
sense :-)

(One day I'll go out and rip out all those "-prefixlen %u", as I'm fairly
sure "%s/%u" will correctly work everywhere, and has worked for 10+ years)

Your patch has been applied to the master branch.

commit f363d0c0cf840e19ed32cd57d69ec47305d1e740
Author: Arne Schwabe
Date:   Wed Dec 23 17:39:02 2026 +0100

     Fix argv_printf parameters to correctly use unsigned for netbits

     Signed-off-by: Arne Schwabe <arne@rfc2549.org>
     Acked-by: Razvan Cojocaru <razvanc@mailbox.org>
     Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2472
     Message-Id: <20261223163907.31966-1-gert@greenie.muc.de>
     URL: https://www.mail-archive.com/openvpn-devel@lists.sourceforge.net/msg42907.html
     Signed-off-by: Gert Doering <gert@greenie.muc.de>


--
kind regards,

Gert Doering



_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
