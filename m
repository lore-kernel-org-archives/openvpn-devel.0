Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9D24606A31F
	for <openvpn-devel@archiver.kernel.org>; Mon, 28 Dec 2026 18:11:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Za3eq0oL;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=lUhV+uyZ;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=XTHG1I7j
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:MIME-Version:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:References:In-Reply-To:To:From:Message-Id:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=pcbOjya05asBheWhx51fy+zasI669Uv0UPlvqsj7DrQ=; b=Za3eq0oL7T6KntFJnN/MG0WtX6
	hB99dl4TRruBxhjKWQ6CPU25hpbEDt2xwp2Ww6Qki39/1au2N1OohHMZNP8fpAh8c/PNOyeyw6vjQ
	LxIh7ST+wX29j573922edDQhDi6UQDWEViiQsNVGwiH226HCTM460pAcixyYfpu/1N8s=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xiFBz-000000004Yc-3stc;
	Mon, 28 Dec 2026 18:11:31 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@chekov.greenie.muc.de>)
 id 1xiFBo-000000004YO-1v9H for openvpn-devel@lists.sourceforge.net;
 Mon, 28 Dec 2026 18:11:20 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=References:In-Reply-To:Subject:Cc:To:From:
 Message-Id:Date:Sender:Reply-To:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=oCj+2bHoAZUnovQzQt1NHBOxlD+rQGmGOFyWeZ0Ca8E=; b=l
 UhV+uyZIttSRnn8VZWL/jErxglJA8vHoyZ4cI42rJd7gN6XWV2qUju9gq+HQja59klM48LE5sLipl
 FQmyKbKbYaVha5/MzkrdVhxubMu2bFUxKJR6luLMmUNAJekKJHNyU+7L2EIIpqKs7fsqDND93BTRY
 v5BAX6xAVpsazoEU=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=References:In-Reply-To:Subject:Cc:To:From:Message-Id:Date:Sender:Reply-To
 :MIME-Version:Content-Type:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=oCj+2bHoAZUnovQzQt1NHBOxlD+rQGmGOFyWeZ0Ca8E=; b=XTHG1I7js1iOwoINBK/STerWI2
 dbFvA+7lh7RregK7KXOVWPGMETz2RoRBFEL9dtS4SWe8m/hx0jY7q3G02/+CpbVjITJVwHc7mXKeG
 8irXaRGQ6mYUWIFVupHdnPRBqrawILFgQlrOlzq6Ri89ml62arQ5wAm01xRJlEqSWGiM=;
Received: from chekov.greenie.muc.de ([193.149.48.178])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xiFBl-000000008Gb-09MD for openvpn-devel@lists.sourceforge.net;
 Mon, 28 Dec 2026 18:11:20 +0000
Received: from chekov.greenie.muc.de (localhost [IPv6:0:0:0:0:0:0:0:1])
 by chekov.greenie.muc.de (8.18.2/8.18.1) with ESMTP id 6BSIB9xJ045272;
 Mon, 28 Dec 2026 19:11:09 +0100 (CET)
 (envelope-from gert@chekov.greenie.muc.de)
Received: (from gert@localhost)
 by chekov.greenie.muc.de (8.18.2/8.18.1/Submit) id 6BSIB90q045271;
 Mon, 28 Dec 2026 19:11:09 +0100 (CET) (envelope-from gert)
Date: Mon, 28 Dec 2026 19:11:09 +0100 (CET)
Message-Id: <202612281811.6BSIB90q045271@chekov.greenie.muc.de>
From: Gert Doering <gert@greenie.muc.de>
To: Camilo Andrés Mendoza Pava <camilomendoza.dev@outlook.com>
X-Patchwork-State: Accepted
In-Reply-To: <20261227154943.30873-1-gert@greenie.muc.de>
References: <20261227154943.30873-1-gert@greenie.muc.de>
X-Spam-Score: 0.1 (/)
X-Headers-End: 1xiFBl-000000008Gb-09MD
Subject: [Openvpn-devel] [PATCH applied] Re: init: do not overflow the
 remote index with 'remote SKIP n'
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
Content-Type: multipart/mixed; boundary="===============4494775787713317208=="
X-Spam-Status: No, score=-9.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,PP_MIME_FAKE_ASCII_TEXT,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============4494775787713317208==
Content-Type: text/plain

Thanks for finding this & working with Selva to form a good patch out
of it.  I haven't tested this, just stared a bit at the code - and if
Selva says "this works" and BB does not complain, good enough for me.

(I did wonder why this was a problem in the first place - an unsigned
32bit overflow would not really do harm, as it's capped either way.  Alas,
l->current is a signed int, so the overflow jumps "sign bit set" land,
the (signed) comparison is not true, and... kab00m).

Your patch has been applied to the master and release/2.7 branch (bugfix).

commit 2575ba2c3329780f774f280871f60664af8e3a24 (master)
commit 3afbfa724795f7a8d1c3d9f8d32c2734297d27a5 (release/2.7)
Author: Camilo Andrés Mendoza Pava
Date:   Sun Dec 27 16:49:30 2026 +0100

     init: do not overflow the remote index with 'remote SKIP n'

     Signed-off-by: Camilo Andrés Mendoza Pava <camilomendoza.dev@outlook.com>
     Acked-by: Selva Nair <selva.nair@gmail.com>
     Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2493
     Message-Id: <20261227154943.30873-1-gert@greenie.muc.de>
     URL: https://lore.kernel.org/openvpn-devel/20261227154943.30873-1-gert@greenie.muc.de
     Signed-off-by: Gert Doering <gert@greenie.muc.de>


--
kind regards,

Gert Doering



--===============4494775787713317208==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============4494775787713317208==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============4494775787713317208==--
