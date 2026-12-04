Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8F06606A322
	for <openvpn-devel@archiver.kernel.org>; Fri,  4 Dec 2026 10:11:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=TmJQ73ce;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=W2+yEErl;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=XJhRlCcF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Cc:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:References:In-Reply-To:To:From:Message-Id:
	Date:Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=tzA14V6JGBqadKGqvdDYR12ofsf39QklzSpnJ9t5Xs8=; b=TmJQ73ceGhd+DV
	tGUzrTQchok/P1gs1DeQH0y6haTGyH4BC3M2UeB6Bkb3epOAYA3Whs8df01uJ51lU+uk5svElOF6U
	v7qd6mCl7TAnDSmHrnsYhnYrlcCjI4ftmFMu4h6Ep5Ub2T9WZpGk4/ITOZJ8Hr0rt7iq1tMxw4iNP
	TJo=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xZQGX-000000007z2-0ebE;
	Fri, 04 Dec 2026 10:11:45 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@chekov.greenie.muc.de>)
 id 1xZQGW-000000007yv-05Wm for openvpn-devel@lists.sourceforge.net;
 Fri, 04 Dec 2026 10:11:44 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=References:In-Reply-To:Subject:Cc:To:From:
 Message-Id:Date:Sender:Reply-To:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=LeR2rsgNobg8NEJnkKEzg96h4R7BWCINt6hR79mQ/2E=; b=W
 2+yEErlYeEkqKS73KPFYYYiEeLR4ayji3rV18ZonWoTTitHU4+B75UAMQhvyDmehBZxJhWJ3wsu1X
 pv1KcsAkzQYOEKgBCc/SA5Ho0SG1LZU/wvdkIp3mFWM4DEX6/V768Hm9KTJ7ugpMu6CCyPASATWhh
 d+xLfLW1PsWSOHOY=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=References:In-Reply-To:Subject:Cc:To:From:Message-Id:Date:Sender:Reply-To
 :MIME-Version:Content-Type:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=LeR2rsgNobg8NEJnkKEzg96h4R7BWCINt6hR79mQ/2E=; b=XJhRlCcFt+2Co31zEXWaqDZbbd
 24Qm7kbXf5b6xgyPVLn/hfyhtiM6kpBbDOTeNbpnAEyXtcjIHXYlig0Q5c8JeVan2lo4//TQOmPXL
 HLLV2tMfWqHLuIiW6sqIGH5fVhBn4VnEAfFIbTH/bXP2aL9NPtvl7qlTyrHjBrmLuQBU=;
Received: from chekov.greenie.muc.de ([193.149.48.178])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xZQGS-000000003lo-3bbN for openvpn-devel@lists.sourceforge.net;
 Fri, 04 Dec 2026 10:11:43 +0000
Received: from chekov.greenie.muc.de (localhost [IPv6:0:0:0:0:0:0:0:1])
 by chekov.greenie.muc.de (8.18.2/8.18.1) with ESMTP id 6B4ABQ7P004606;
 Fri, 4 Dec 2026 11:11:26 +0100 (CET)
 (envelope-from gert@chekov.greenie.muc.de)
Received: (from gert@localhost)
 by chekov.greenie.muc.de (8.18.2/8.18.1/Submit) id 6B4ABQXC004605;
 Fri, 4 Dec 2026 11:11:26 +0100 (CET) (envelope-from gert)
Date: Fri, 4 Dec 2026 11:11:26 +0100 (CET)
Message-Id: <202612041011.6B4ABQXC004605@chekov.greenie.muc.de>
From: Gert Doering <gert@greenie.muc.de>
To: Frank Lichtenheld <frank@lichtenheld.com>
X-Patchwork-State: Accepted
In-Reply-To: <20261203141401.32384-1-gert@greenie.muc.de>
References: <20261203141401.32384-1-gert@greenie.muc.de>
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xZQGS-000000003lo-3bbN
Subject: [Openvpn-devel] [PATCH applied] Re: Changes: Fix some typos and
 syntax issues in 2.7.10 description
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
X-Spam-Status: No, score=-9.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Seems I was a bit exhausted already when typing this... thanks for the 
fixes ;-) - will try to do better for 2.7.11

Your patch has been applied to the release/2.7 branch.

commit 500ade1f86760c7a83f49889c6b79996c74e5c05
Author: Frank Lichtenheld
Date:   Thu Dec 3 15:13:55 2026 +0100

     Changes: Fix some typos and syntax issues in 2.7.10 description

     Signed-off-by: Frank Lichtenheld <frank@lichtenheld.com>
     Acked-by: Gert Doering <gert@greenie.muc.de>
     Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2404
     Message-Id: <20261203141401.32384-1-gert@greenie.muc.de>
     URL: https://www.mail-archive.com/openvpn-devel@lists.sourceforge.net/msg42414.html
     Signed-off-by: Gert Doering <gert@greenie.muc.de>


--
kind regards,

Gert Doering



_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
