Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0758606A327
	for <openvpn-devel@archiver.kernel.org>; Mon, 30 Nov 2026 22:01:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=nJxkdfzc;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=j1GPDFhe;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=PxA7UP6U
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Cc:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:References:In-Reply-To:To:From:Message-Id:
	Date:Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=dsTqY7LFrCbr9GReETx7n1eEHcRvCSio4nwl62eJ7Ko=; b=nJxkdfzc36qwwG
	qotRH32QD6gZWM8jdfJ3ZlNr2AnRI9Nr1LLGBgD9ppVuP9czooDYz0sEVydal9XLvrtDA0LbAbWTl
	Ge6lk+n8cjvBQkkwmPhdLwFVlV77+cQsd0Y21zI76Do14B2N/fT7wrHzI3mwZD5RIazc+7bDNi2vV
	hPQ=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xY9RL-000000006NB-1rWr;
	Mon, 30 Nov 2026 22:01:39 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@chekov.greenie.muc.de>)
 id 1xY9RJ-000000006N5-3FYI for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 22:01:37 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=References:In-Reply-To:Subject:Cc:To:From:
 Message-Id:Date:Sender:Reply-To:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=7Q18p5Ve5uKSyw1VihlYISFi86bh+v5fQRGBgWeh9JQ=; b=j
 1GPDFherUaOG7WncY6K2YUaNso4WiUE4IaMirZHvay+ZNMU9jwmPWpkTCS4jkGK4lHpIookDEob/f
 CDaR3vPZMMuw9b9XSr1OE6dVqHncvJSWYRoEGq61gF2kNHrcoX9JtK76BrOwFfHRokethQfjrm0tl
 glUAXgZlS2zQ3uv8=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=References:In-Reply-To:Subject:Cc:To:From:Message-Id:Date:Sender:Reply-To
 :MIME-Version:Content-Type:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=7Q18p5Ve5uKSyw1VihlYISFi86bh+v5fQRGBgWeh9JQ=; b=PxA7UP6UR7IJSEU8WDZISIo8v1
 MS4ttBpKS1DRt8PgjOMhY2/zzpMR3LUWnoDLGvp5HnVpjFWM3k0agnd/zL7kO3rZuDCWLO4UgM5aD
 lhqTF2C2IO8G34hWJL/G+QlNf9PVZa58wkWq0m3rXb6zLyLbovYystBVSPqHLuc1qNFI=;
Received: from chekov.greenie.muc.de ([193.149.48.178])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xY9RF-0000000045K-1IBj for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 22:01:37 +0000
Received: from chekov.greenie.muc.de (localhost [IPv6:0:0:0:0:0:0:0:1])
 by chekov.greenie.muc.de (8.18.2/8.18.1) with ESMTP id 6AUM1I8i033866;
 Mon, 30 Nov 2026 23:01:18 +0100 (CET)
 (envelope-from gert@chekov.greenie.muc.de)
Received: (from gert@localhost)
 by chekov.greenie.muc.de (8.18.2/8.18.1/Submit) id 6AUM1Hx2033865;
 Mon, 30 Nov 2026 23:01:17 +0100 (CET) (envelope-from gert)
Date: Mon, 30 Nov 2026 23:01:17 +0100 (CET)
Message-Id: <202611302201.6AUM1Hx2033865@chekov.greenie.muc.de>
From: Gert Doering <gert@greenie.muc.de>
To: Frank Lichtenheld <frank@lichtenheld.com>
X-Patchwork-State: Accepted
In-Reply-To: <20261130174451.31979-1-gert@greenie.muc.de>
References: <20261130174451.31979-1-gert@greenie.muc.de>
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xY9RF-0000000045K-1IBj
Subject: [Openvpn-devel] [PATCH applied] Re: tapctl: Various code cleanups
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

Very reasonable code cleanup - especially the clang-format comment
fallouts...

Haven't tested anything ("BB has compiled this"), just stared at the
code for a bit.  Since this is cleanup, not a bugfix, master only.

Your patch has been applied to the master branch.

commit 7c82173ecba2d3d71c285c55aaa23af7dda822ae
Author: Frank Lichtenheld
Date:   Mon Nov 30 18:44:46 2026 +0100

     tapctl: Various code cleanups

     Signed-off-by: Frank Lichtenheld <frank@lichtenheld.com>
     Acked-by: Razvan Cojocaru <razvanc@mailbox.org>
     Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2380
     Message-Id: <20261130174451.31979-1-gert@greenie.muc.de>
     URL: https://www.mail-archive.com/openvpn-devel@lists.sourceforge.net/msg42234.html
     Signed-off-by: Gert Doering <gert@greenie.muc.de>


--
kind regards,

Gert Doering



_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
