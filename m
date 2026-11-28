Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94B2C606A31C
	for <openvpn-devel@archiver.kernel.org>; Sat, 28 Nov 2026 21:52:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=iLvXNWpa;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Ty/ss4X9;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=ZSaUIE9Z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Cc:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:References:In-Reply-To:To:From:Message-Id:
	Date:Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=P3UL1Bm5p5P1ZQEhAzJcxGCBzrswjJdPXf0mKdP86nM=; b=iLvXNWpa+7uRJ+
	xmnTdh8GX2pTIVvsjJ7GNEA0hpzfxZqZY25AC5OLpkhl6ddBLVwd8DUWpheYsv/ejrOJRq4rJuAEx
	yUDABETW3D1sTY07E5h8vycIlpXVZDW1brT5y+QZDpcuPXQGwAyqOooJCO/fwWzmRflDMS+QqntEc
	2/U=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xXQL2-000000002jE-3y8g;
	Sat, 28 Nov 2026 21:52:08 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@chekov.greenie.muc.de>)
 id 1xXQL1-000000002iy-1Ay7 for openvpn-devel@lists.sourceforge.net;
 Sat, 28 Nov 2026 21:52:07 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=References:In-Reply-To:Subject:Cc:To:From:
 Message-Id:Date:Sender:Reply-To:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=o5lENT6QVfnIQxFGHRF5FzvZplrKTjWIcL27/W+MNK8=; b=T
 y/ss4X9SrNa9EeA9lVit/8M/Nqxi23vjtiwULVlpkrKmiOOCrHsgnWAE8zf7SsnhBjBCz8aAq6wa8
 RRLEst78kMZHBXCQm/wwoq8JPI9sxKJceZ5Q4zkMdCcepWHhdwhoM3SHO1ve2Q58k3PxTru+rZhlj
 XdTi749viWvqVVv8=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=References:In-Reply-To:Subject:Cc:To:From:Message-Id:Date:Sender:Reply-To
 :MIME-Version:Content-Type:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=o5lENT6QVfnIQxFGHRF5FzvZplrKTjWIcL27/W+MNK8=; b=ZSaUIE9ZOKeZ3sojjDpvH+oATp
 h+diJWuLqAPuQFs0VDnRd8YNQAim9D7ddLRs24f5W0HQuTY8NZkVAN1iLkPR/utxQxU6pEC+macrF
 XC32ZR+yxnT6tOA0zYwUoUgbRCGB0vlaQGbIoGbx3dUmqPxUI0DEQP+YqN5+9t20oC5Y=;
Received: from chekov.greenie.muc.de ([193.149.48.178])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xXQKz-000000003qV-2F0H for openvpn-devel@lists.sourceforge.net;
 Sat, 28 Nov 2026 21:52:07 +0000
Received: from chekov.greenie.muc.de (localhost [IPv6:0:0:0:0:0:0:0:1])
 by chekov.greenie.muc.de (8.18.2/8.18.1) with ESMTP id 6ASLpw8a057857;
 Sat, 28 Nov 2026 22:51:58 +0100 (CET)
 (envelope-from gert@chekov.greenie.muc.de)
Received: (from gert@localhost)
 by chekov.greenie.muc.de (8.18.2/8.18.1/Submit) id 6ASLpveN057856;
 Sat, 28 Nov 2026 22:51:57 +0100 (CET) (envelope-from gert)
Date: Sat, 28 Nov 2026 22:51:57 +0100 (CET)
Message-Id: <202611282151.6ASLpveN057856@chekov.greenie.muc.de>
From: Gert Doering <gert@greenie.muc.de>
To: Razvan Cojocaru <razvanc@mailbox.org>
X-Patchwork-State: Accepted
In-Reply-To: <20261128163241.32170-1-gert@greenie.muc.de>
References: <20261128163241.32170-1-gert@greenie.muc.de>
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xXQKz-000000003qV-2F0H
Subject: [Openvpn-devel] [PATCH applied] Re: Remove the obsolete debug/
 valgrind helpers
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

No actual code change, so easy to review :-) - passed "make distcheck",
and BB is fine as well.

Your patch has been applied to the master branch.

commit 97a1fdca341b2e6ae38cb20a1b2694209fe8b794
Author: Razvan Cojocaru
Date:   Sat Nov 28 17:32:33 2026 +0100

     Remove the obsolete debug/ valgrind helpers

     Signed-off-by: Razvan Cojocaru <razvanc@mailbox.org>
     Acked-by: Gert Doering <gert@greenie.muc.de>
     Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2365
     Message-Id: <20261128163241.32170-1-gert@greenie.muc.de>
     URL: https://lore.kernel.org/openvpn-devel/20261128163241.32170-1-gert@greenie.muc.de
     Signed-off-by: Gert Doering <gert@greenie.muc.de>


--
kind regards,

Gert Doering



_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
