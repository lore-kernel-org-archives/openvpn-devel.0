Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64357606A322
	for <openvpn-devel@archiver.kernel.org>; Fri,  4 Dec 2026 18:13:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=KVaZpOo2;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=MKOFK4ul;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=N0VAN8ns
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Cc:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:References:In-Reply-To:To:From:Message-Id:
	Date:Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=LzMCuRH6T2vN7u7WRgO6VnviIQViGbh0z/dQHtatnAY=; b=KVaZpOo21Sh0wA
	ipHo0NXWlO9/TTaVZdAuFGlZ7hpVsq1olGFjWJwq4qZdnhBfig1pLmdHuDFGSxry5B6t/sg5/PZK6
	+KNXA1rbnk/GLO23FRGZVmOOX7jfwq74BP19RrzdXyldt9MpM/eRrQJL557Kgxsuwych8+GYNaJzY
	x8w=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xZXmR-000000003Fr-1KsB;
	Fri, 04 Dec 2026 18:13:11 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@chekov.greenie.muc.de>)
 id 1xZXmP-000000003DX-1RYc for openvpn-devel@lists.sourceforge.net;
 Fri, 04 Dec 2026 18:13:09 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=References:In-Reply-To:Subject:Cc:To:From:
 Message-Id:Date:Sender:Reply-To:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=tr7QL25T/jbNFVffVvn4KL6nN6oX41nl+TlWyQl7h5o=; b=M
 KOFK4ulKyquCO4krpC11UVrOnZrwabUoGZr1aQTZ2ZR3XFwLvv42Txy0/EqXc7hsjV9nAcjtXr2pt
 2N3zRlfoRSMv/vDf2gNp469obgiCxdwWZeVNVdkjzb3UkDZ1QDdJs2Cphc0+UxcZ7ltPZJMHmC1H+
 Z+TwOGDv/689mJEc=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=References:In-Reply-To:Subject:Cc:To:From:Message-Id:Date:Sender:Reply-To
 :MIME-Version:Content-Type:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=tr7QL25T/jbNFVffVvn4KL6nN6oX41nl+TlWyQl7h5o=; b=N0VAN8nsTTEQhZDB4MRBhlkp+3
 4B1wHuHqfv5BSH1clbAbJIFxtoGjony6l+kr1yerIHrRnvdL+zJ/y40EGI7uxJ7ve1tet5FU+S87+
 rXQc038gyyjh5aEYCgG4iXJ7dGCC/zKtrloJbbVF574JVBUd5h9mRt32QKUbVz61Zzlo=;
Received: from chekov.greenie.muc.de ([193.149.48.178])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xZXmN-000000008PP-41TD for openvpn-devel@lists.sourceforge.net;
 Fri, 04 Dec 2026 18:13:09 +0000
Received: from chekov.greenie.muc.de (localhost [IPv6:0:0:0:0:0:0:0:1])
 by chekov.greenie.muc.de (8.18.2/8.18.1) with ESMTP id 6B4ID1kS028105;
 Fri, 4 Dec 2026 19:13:01 +0100 (CET)
 (envelope-from gert@chekov.greenie.muc.de)
Received: (from gert@localhost)
 by chekov.greenie.muc.de (8.18.2/8.18.1/Submit) id 6B4ID1ch028104;
 Fri, 4 Dec 2026 19:13:01 +0100 (CET) (envelope-from gert)
Date: Fri, 4 Dec 2026 19:13:01 +0100 (CET)
Message-Id: <202612041813.6B4ID1ch028104@chekov.greenie.muc.de>
From: Gert Doering <gert@greenie.muc.de>
To: Gert Doering <gert@greenie.muc.de>
X-Patchwork-State: Accepted
In-Reply-To: <20261204142711.10920-1-gert@greenie.muc.de>
References: <20261204142711.10920-1-gert@greenie.muc.de>
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xZXmN-000000008PP-41TD
Subject: [Openvpn-devel] [PATCH applied] Re: Backport extra_certs_file
 bugfix + MS bool workaround to 2.6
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

As it says on the lid - now both buildbot and GHA should be back to
"build the tree with no warnings, on all platforms"...

Your patch has been applied to the release/2.6 branch.

commit d242e41a1b07c06deba734785453db45fa261df9
Author: Gert Doering
Date:   Fri Dec 4 15:27:06 2026 +0100

     Backport extra_certs_file bugfix + MS bool workaround to 2.6

     Signed-off-by: Gert Doering <gert@greenie.muc.de>
     Acked-by: Frank Lichtenheld <frank@lichtenheld.com>
     Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2396
     Message-Id: <20261204142711.10920-1-gert@greenie.muc.de>
     URL: https://www.mail-archive.com/openvpn-devel@lists.sourceforge.net/msg42468.html
     Signed-off-by: Gert Doering <gert@greenie.muc.de>


--
kind regards,

Gert Doering



_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
