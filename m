Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A2DB606A31C
	for <openvpn-devel@archiver.kernel.org>; Sun, 29 Nov 2026 19:30:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=ILBmXdS6;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=HTk9F+O0;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=XphVcTiW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Cc:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:References:In-Reply-To:To:From:Message-Id:
	Date:Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=OS8r9SsPyVOTBhZLmlAPZipkkxqPstc1OqcNo4JhVWk=; b=ILBmXdS67uYGns
	R+03zxEAJqVRVOT2IoyhhLO8Y+DqYnCZepcWxKYnU5++V+40kNmjPrLegVJyfYRbM3p+OCzVvSEpj
	5QpXBukUE2KI1ebZ4OI4yfat2Ijiclaomk6zGn1FhV4q0BSxka3w7hApVqmrZ5mMLGfbMmJA895Yr
	jec=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xXkba-0000000077L-1GX3;
	Sun, 29 Nov 2026 19:30:34 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@chekov.greenie.muc.de>)
 id 1xXkbZ-0000000077A-2HSH for openvpn-devel@lists.sourceforge.net;
 Sun, 29 Nov 2026 19:30:33 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=References:In-Reply-To:Subject:Cc:To:From:
 Message-Id:Date:Sender:Reply-To:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=ukjm8kj/nCePT3xA0SC1TQWuRD9GXb7dqepK9m2+wi0=; b=H
 Tk9F+O0ojxYf5sw6DAI8mXAYsHZ+/DEUmukwzlQ8e1JQiowVxcFO2z/FIE0bqJd7Q0o0r5beUVCN8
 71ijapxyRNkSCdb9szd1HHyQ15gY9cS1+SZYNrWP6IrysD4tcvNVmtsdfcgFLAB5k6ZHfZ/ab649Z
 dWKGMZLvJpc4Xf2Y=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=References:In-Reply-To:Subject:Cc:To:From:Message-Id:Date:Sender:Reply-To
 :MIME-Version:Content-Type:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=ukjm8kj/nCePT3xA0SC1TQWuRD9GXb7dqepK9m2+wi0=; b=XphVcTiWW7afr+JQg97kV57np1
 GDvBco+MUlmmIQIC7flQ3Q1VgmrU5/S2fcD0lVa7GYq6Ugn0icQFkSE8yjhTpYzpT3VrTAMTXHIPs
 0ykF/oXFVJUsHjtfs+ZtwKAVuW7AM6vxIfkRzVFJEx5HAQuKFx+AcQf/h5SMafJBMdqc=;
Received: from chekov.greenie.muc.de ([193.149.48.178])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xXkbX-000000007Zz-3Ojv for openvpn-devel@lists.sourceforge.net;
 Sun, 29 Nov 2026 19:30:33 +0000
Received: from chekov.greenie.muc.de (localhost [IPv6:0:0:0:0:0:0:0:1])
 by chekov.greenie.muc.de (8.18.2/8.18.1) with ESMTP id 6ATJUPEJ097930;
 Sun, 29 Nov 2026 20:30:25 +0100 (CET)
 (envelope-from gert@chekov.greenie.muc.de)
Received: (from gert@localhost)
 by chekov.greenie.muc.de (8.18.2/8.18.1/Submit) id 6ATJUPT2097929;
 Sun, 29 Nov 2026 20:30:25 +0100 (CET) (envelope-from gert)
Date: Sun, 29 Nov 2026 20:30:25 +0100 (CET)
Message-Id: <202611291930.6ATJUPT2097929@chekov.greenie.muc.de>
From: Gert Doering <gert@greenie.muc.de>
To: Razvan Cojocaru <razvanc@mailbox.org>
X-Patchwork-State: Accepted
In-Reply-To: <20261121174810.12250-1-gert@greenie.muc.de>
References: <20261121174810.12250-1-gert@greenie.muc.de>
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xXkbX-000000007Zz-3Ojv
Subject: [Openvpn-devel] [PATCH applied] Re: networking_freebsd: fix route
 command and return value details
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

Tested on a FreeBSD 14 + DCO system, pinging client B's iroutes (= that
need to go to the system table to make this work).  Things still work,
within the limitations of FreeBSD's routing table handling - that is,
nothing changed.

While this is fixing bugs, it's really preparing groundwork for the
next FreeBSD/route patch (and also fixing DragonFly compatibility, which
doesn't work in 2.7 at all) - so "master" is good enough.

Your patch has been applied to the master branch.

commit 51239ebf6948bf16fb9cfef0d6e0ec41218d9c84
Author: Razvan Cojocaru
Date:   Sat Nov 21 18:48:03 2026 +0100

     networking_freebsd: fix route command and return value details

     Signed-off-by: Razvan Cojocaru <razvanc@mailbox.org>
     Acked-by: Gert Doering <gert@greenie.muc.de>
     Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2153
     Message-Id: <20261121174810.12250-1-gert@greenie.muc.de>
     URL: https://www.mail-archive.com/openvpn-devel@lists.sourceforge.net/msg41771.html
     Signed-off-by: Gert Doering <gert@greenie.muc.de>


--
kind regards,

Gert Doering



_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
