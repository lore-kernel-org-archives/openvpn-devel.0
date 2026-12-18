Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9398606A32D
	for <openvpn-devel@archiver.kernel.org>; Fri, 18 Dec 2026 09:10:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=YnKzd333;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=ZRl2l35b;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=ia0tmvZs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Cc:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:References:In-Reply-To:To:From:Message-Id:
	Date:Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=pGYUFFQlvm22gq3hWvKrGR8X+BbH/Sm21WwTHme93r4=; b=YnKzd333v8BTqh
	B9qeP7tHr0j4cOpzNWx/fKkOdeaDlkJ7SCZCmjqeSg85t9ql7R9gCGWj9iAHI/78mKJQH5soqf05L
	REUbuN8bs811ds11x22xkgjOM3Rd2twc230yrO+2Y+3G49YTI+p6NAHxWnI+Y7DPL14CbZOW6cKyA
	WfY=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xeTzB-000000000V7-03Re;
	Fri, 18 Dec 2026 09:10:45 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@chekov.greenie.muc.de>)
 id 1xeTz8-000000000TP-055K for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 09:10:42 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=References:In-Reply-To:Subject:Cc:To:From:
 Message-Id:Date:Sender:Reply-To:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=k61gF/bXkrjruQzAZGK96NvJTsLHgrtS5wJAl2e41Mo=; b=Z
 Rl2l35bJwfUIJ8eQe1gpCaZlcgwsFCe/55au22L49kTuc89E55sq2lmyP2mKFiwiFpqMoGaH8yOeD
 wZTc4wekANwIUUY/cSzG0bX/kWr7RGxy22sGu3t36CTefywoNVuyng1f8drJ3crBotaO1QGgiGJMi
 Y1ZwkxpoNjxCj1uY=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=References:In-Reply-To:Subject:Cc:To:From:Message-Id:Date:Sender:Reply-To
 :MIME-Version:Content-Type:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=k61gF/bXkrjruQzAZGK96NvJTsLHgrtS5wJAl2e41Mo=; b=ia0tmvZsyaKQp9lwlx7/dlO3xy
 uu2E53yCDiaOP+BiH3ZPM35NPMTGXcx8qs7rM0034eIACfi862StWt4bDdnR8J7HWs5E7ulNDmBWW
 BM8rfveKcndJ5jT9AIXqKUmbVRK4vWYNxoitL0Bq/b0ji/EbIqgldwFkO8tuTaUcIrWI=;
Received: from chekov.greenie.muc.de ([193.149.48.178])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xeTz6-000000007gI-1cuu for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 09:10:41 +0000
Received: from chekov.greenie.muc.de (localhost [IPv6:0:0:0:0:0:0:0:1])
 by chekov.greenie.muc.de (8.18.2/8.18.1) with ESMTP id 6BI9AIE9093657;
 Fri, 18 Dec 2026 10:10:18 +0100 (CET)
 (envelope-from gert@chekov.greenie.muc.de)
Received: (from gert@localhost)
 by chekov.greenie.muc.de (8.18.2/8.18.1/Submit) id 6BI9AI9A093656;
 Fri, 18 Dec 2026 10:10:18 +0100 (CET) (envelope-from gert)
Date: Fri, 18 Dec 2026 10:10:18 +0100 (CET)
Message-Id: <202612180910.6BI9AI9A093656@chekov.greenie.muc.de>
From: Gert Doering <gert@greenie.muc.de>
To: Frank Lichtenheld <frank@lichtenheld.com>
X-Patchwork-State: Accepted
In-Reply-To: <20261216211107.610-1-gert@greenie.muc.de>
References: <20261216211107.610-1-gert@greenie.muc.de>
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xeTz6-000000007gI-1cuu
Subject: [Openvpn-devel] [PATCH applied] Re: dns: Avoid sign conversion
 warning in dns_server_addr_parse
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

The "first_colon == last_colon" claim needed a bit of thinking to 
be really sure of ("what if (!first_colon)?" - but then last_colon would
also be NULL, and the branch wouldn't be taken anyway).

BB says "all green on all builds", some t_client tests with DNS among them,
so I guess it still works :-)

Your patch has been applied to the master branch.

commit 3234cf6fdae0eae55b35cd300ff692f16266fb9c
Author: Frank Lichtenheld
Date:   Wed Dec 16 22:11:02 2026 +0100

     dns: Avoid sign conversion warning in dns_server_addr_parse

     Signed-off-by: Frank Lichtenheld <frank@lichtenheld.com>
     Acked-by: Razvan Cojocaru <razvanc@mailbox.org>
     Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2444
     Message-Id: <20261216211107.610-1-gert@greenie.muc.de>
     URL: https://www.mail-archive.com/openvpn-devel@lists.sourceforge.net/msg42749.html
     Signed-off-by: Gert Doering <gert@greenie.muc.de>


--
kind regards,

Gert Doering



_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
