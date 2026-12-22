Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BB63606A31A
	for <openvpn-devel@archiver.kernel.org>; Tue, 22 Dec 2026 22:10:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=AGhFlOC7;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=lWg3VPco;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=B3UA6vD1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Cc:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:References:In-Reply-To:To:From:Message-Id:
	Date:Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Oz1dP7IRivj9IrHhMyiNElToOKnsKCB/LcZLax4JsQk=; b=AGhFlOC7EzNPLv
	/+fAUMNhkWVAIRSDty4dT73dqjdgeqZGCRLGm1Hbe+H1lQWbjACvGtJr1S1iiunQ42H+nzo3ZC+c4
	tmHBnMRcNgFSBmL8DG7QEh0jn/Kh4XRapQ2nShLJxklbXk9/SNhI5wimKsYq8XBGuGMiNuF9yFLOC
	/ps=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xg845-000000006bn-23VV;
	Tue, 22 Dec 2026 22:10:37 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@chekov.greenie.muc.de>)
 id 1xg844-000000006bf-0rMl for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 22:10:36 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=References:In-Reply-To:Subject:Cc:To:From:
 Message-Id:Date:Sender:Reply-To:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=RFbVsBMgJmOdYSMe7LLe9Qagrl2s3na4I11xWBiXMg8=; b=l
 Wg3VPcoLaxKpQ/ObIe1R/jhHayn5lMg+hS6Qf14oB7wcvG4XFv8LVqZnOmWHdDdclfESBLJ9ybQhM
 lLO/ETLjGfgyKvqJQkICHU3gNHsHKpUDvm5VJbhY02dYtvGjDXakPhYZ9L6szBGZtliMuEk+IKQTQ
 4qQlTSGsJxMJm8sc=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=References:In-Reply-To:Subject:Cc:To:From:Message-Id:Date:Sender:Reply-To
 :MIME-Version:Content-Type:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=RFbVsBMgJmOdYSMe7LLe9Qagrl2s3na4I11xWBiXMg8=; b=B3UA6vD1syAp5JIYgm+UcRdgUm
 NQw7CZz4WGybHkutHnDYCjxBhBCEwBHPdn+8QCxZy1+JBu16Un5EI9AtuCXU5sIosOnEmmZTf4OsW
 Q03npir4ma/DhMdzqSdb9rnVcokgw9yo0TGNwfkc+OoaQXPHsGxpCpTVd7BNFQLKDLmw=;
Received: from chekov.greenie.muc.de ([193.149.48.178])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xg842-000000001Mt-2Dv6 for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 22:10:36 +0000
Received: from chekov.greenie.muc.de (localhost [IPv6:0:0:0:0:0:0:0:1])
 by chekov.greenie.muc.de (8.18.2/8.18.1) with ESMTP id 6BMMAJ1k006498;
 Tue, 22 Dec 2026 23:10:19 +0100 (CET)
 (envelope-from gert@chekov.greenie.muc.de)
Received: (from gert@localhost)
 by chekov.greenie.muc.de (8.18.2/8.18.1/Submit) id 6BMMAJje006497;
 Tue, 22 Dec 2026 23:10:19 +0100 (CET) (envelope-from gert)
Date: Tue, 22 Dec 2026 23:10:19 +0100 (CET)
Message-Id: <202612222210.6BMMAJje006497@chekov.greenie.muc.de>
From: Gert Doering <gert@greenie.muc.de>
To: Frank Lichtenheld <frank@lichtenheld.com>
X-Patchwork-State: Accepted
In-Reply-To: <20261222170403.28277-1-gert@greenie.muc.de>
References: <20261222170403.28277-1-gert@greenie.muc.de>
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xg842-000000001Mt-2Dv6
Subject: [Openvpn-devel] [PATCH applied] Re: pool: Fix sign conversion
 warnings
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
X-Spam-Status: No, score=-10.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thanks for that.  It is (now ;-) ) functionally identical to the code
before, but appeases the gods of Integer and cppcheck.  Unit tests are
in that other patch to come (2465) which does not yet work nicely
on all platforms.  But I want this in, so "debian-unstable" can stop
complaining about pool.c when testing unrelated patches...

Your patch has been applied to the master branch.

commit 8a0a6a1561040b96868d00d04ae927fc7388bab8
Author: Frank Lichtenheld
Date:   Tue Dec 22 18:02:46 2026 +0100

     pool: Fix sign conversion warnings

     Signed-off-by: Frank Lichtenheld <frank@lichtenheld.com>
     Acked-by: Gert Doering <gert@greenie.muc.de>
     Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2457
     Message-Id: <20261222170403.28277-1-gert@greenie.muc.de>
     URL: https://lore.kernel.org/openvpn-devel/20261222170403.28277-1-gert@greenie.muc.de
     Signed-off-by: Gert Doering <gert@greenie.muc.de>


--
kind regards,

Gert Doering



_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
