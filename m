Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 091DB606A31C
	for <openvpn-devel@archiver.kernel.org>; Mon, 30 Nov 2026 18:00:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=ETdO3vLs;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Jr5/9mAe;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=aIxnnOQd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Cc:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:References:In-Reply-To:To:From:Message-Id:
	Date:Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=uq42lUrGfHHdpkblKcM+tj8ZLhtz61JJj+tw5PcbWsQ=; b=ETdO3vLsvCHtQc
	rQErhSn3+rf6uW9URj64fe80Ab5kdP2syrARAG9DhWw7J3Q79mZSEi/yaNUP2KjxLoJnTIi2BbvXw
	HsWptrNHpHP9U/jZev5KFHy8bR9QJTS3KzfvFLrMTj1zYeEkWuYhWSDDMuB3dLCJWjLGQoaeHZ1oh
	bZY=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xY5g1-000000001B5-0WeU;
	Mon, 30 Nov 2026 18:00:33 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@chekov.greenie.muc.de>)
 id 1xY5fz-000000001Az-1oZm for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 18:00:31 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=References:In-Reply-To:Subject:Cc:To:From:
 Message-Id:Date:Sender:Reply-To:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=khBoTea2un+Ar4MoscSPmMX66g3emb8U71WkzYmDDn4=; b=J
 r5/9mAeE0+Sy5EP7g3GBAfQmAUr6towIRa4ShRp4AMjVQPmFC0Pc/LtmArfze2CjhVH2dxKGNhNoz
 4OC5XGx5i2GdIZBULioykM8mqM74AVckQn3fU+XBPTa/9lp/phzapJgRVOI21D81lL9MRvp3SZHNr
 oaxWOn66n87AfFxI=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=References:In-Reply-To:Subject:Cc:To:From:Message-Id:Date:Sender:Reply-To
 :MIME-Version:Content-Type:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=khBoTea2un+Ar4MoscSPmMX66g3emb8U71WkzYmDDn4=; b=aIxnnOQd5tXNUJ1bMKUALoDwNY
 FRCawjy5YYUa0lXpfbAK4g/1P64TEzS8Vahez9XG4clCURCjrAxciAorK4gBaeDZaDn0ZJ9hVj+6n
 22a7RmSHV3HauZCKHPgizr5O/a8lxD8/e8ifENLjkuacIphworLNEj4J1fmWeRjElYv8=;
Received: from chekov.greenie.muc.de ([193.149.48.178])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xY5fx-000000003gG-1ZmB for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 18:00:31 +0000
Received: from chekov.greenie.muc.de (localhost [IPv6:0:0:0:0:0:0:0:1])
 by chekov.greenie.muc.de (8.18.2/8.18.1) with ESMTP id 6AUI0DDH026290;
 Mon, 30 Nov 2026 19:00:13 +0100 (CET)
 (envelope-from gert@chekov.greenie.muc.de)
Received: (from gert@localhost)
 by chekov.greenie.muc.de (8.18.2/8.18.1/Submit) id 6AUI0DeS026287;
 Mon, 30 Nov 2026 19:00:13 +0100 (CET) (envelope-from gert)
Date: Mon, 30 Nov 2026 19:00:13 +0100 (CET)
Message-Id: <202611301800.6AUI0DeS026287@chekov.greenie.muc.de>
From: Gert Doering <gert@greenie.muc.de>
To: Frank Lichtenheld <frank@lichtenheld.com>
X-Patchwork-State: Accepted
In-Reply-To: <20261130152813.17724-1-gert@greenie.muc.de>
References: <20261130152813.17724-1-gert@greenie.muc.de>
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xY5fx-000000003gG-1ZmB
Subject: [Openvpn-devel] [PATCH applied] Re: Cleaning up Windows error
 handling for sign conversion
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

Three times is a charm, or so :-) - BB likes it, cppcheck likes it, and
GHA likes it too.  And it didn't even conflict with all the other pending
changes to openvpnserv...

As with all the integer de-warning patches, it goes to master and not
to 2.7 (unless an actual bug shows up).

Your patch has been applied to the master branch.

commit 3f5d230af07f04f5a85b5c0dc0a8eb33ec87d1ae
Author: Frank Lichtenheld
Date:   Mon Nov 30 16:28:07 2026 +0100

     Cleaning up Windows error handling for sign conversion

     Signed-off-by: Frank Lichtenheld <frank@lichtenheld.com>
     Acked-by: Razvan Cojocaru <razvanc@mailbox.org>
     Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2355
     Message-Id: <20261130152813.17724-1-gert@greenie.muc.de>
     URL: https://lore.kernel.org/openvpn-devel/20261130152813.17724-1-gert@greenie.muc.de
     Signed-off-by: Gert Doering <gert@greenie.muc.de>


--
kind regards,

Gert Doering



_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
