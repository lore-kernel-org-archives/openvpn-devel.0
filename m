Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABBC4606A31D
	for <openvpn-devel@archiver.kernel.org>; Wed,  9 Dec 2026 18:25:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Esgs3+WY;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=bD0/T8Xd;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=SWuvvTmn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Cc:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:References:In-Reply-To:To:From:Message-Id:
	Date:Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=I3UD9KPaIiDtHBLLyz7/GDxWlWMlS7ZMR7SzymrInrg=; b=Esgs3+WYg+0hv5
	yjJFl1zIw9pbKdN4L6T98qBiV0ZrIJ3gFVp4pl5FTVJXETFWvEr9pgsvofT81I2sqyTqLn06fXiqx
	/oUf4MByhmL5ohKk4yRXaVk99G0+7wEzwo9dJbZwvydF4Tbb8PkSgFiJIQ2FCzDTdnQePsY7wsvm7
	gQc=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xbMLd-000000001z0-3rsu;
	Wed, 09 Dec 2026 18:25:01 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@chekov.greenie.muc.de>)
 id 1xbMLc-000000001y7-25bG for openvpn-devel@lists.sourceforge.net;
 Wed, 09 Dec 2026 18:25:00 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=References:In-Reply-To:Subject:Cc:To:From:
 Message-Id:Date:Sender:Reply-To:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=2z6NeV1r4pP4cpqZWq27Vh2Yu+b13YKGmEAfYwjvQYY=; b=b
 D0/T8XdcrHmf18TZLAMQxSpVCja+RSYjVxeRyImhCsJ59Ai7lxPZJSafu7E7C21K75a8rwfge5q9k
 SDvftVmrv0fB7CyeiknRHzGsVxnx7VlpKkFTeGIGb9rAJwB4kAIDlGJPbWq5ZyVI6nLWKYDRstoEu
 KpY4rAIkbsnW9jDc=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=References:In-Reply-To:Subject:Cc:To:From:Message-Id:Date:Sender:Reply-To
 :MIME-Version:Content-Type:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=2z6NeV1r4pP4cpqZWq27Vh2Yu+b13YKGmEAfYwjvQYY=; b=SWuvvTmneGRpT3mIbmumFhRIA3
 UMmuNZEDhF/7987JK4+eDQhLNZ/oV7aVKVURra6nvwAxPKEgUU+nzjkj5lD7zSnXi0KwoPEBjsZLd
 596fEUlyd9hYubSjL0dVoa9+SuQm2MjcoGUUgq9h5PNVutdQTjpCKBOVGAnnkoEVjd7Y=;
Received: from chekov.greenie.muc.de ([193.149.48.178])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xbMLb-000000003Ky-0b6S for openvpn-devel@lists.sourceforge.net;
 Wed, 09 Dec 2026 18:25:00 +0000
Received: from chekov.greenie.muc.de (localhost [IPv6:0:0:0:0:0:0:0:1])
 by chekov.greenie.muc.de (8.18.2/8.18.1) with ESMTP id 6B9IOqFG010925;
 Wed, 9 Dec 2026 19:24:52 +0100 (CET)
 (envelope-from gert@chekov.greenie.muc.de)
Received: (from gert@localhost)
 by chekov.greenie.muc.de (8.18.2/8.18.1/Submit) id 6B9IOquD010924;
 Wed, 9 Dec 2026 19:24:52 +0100 (CET) (envelope-from gert)
Date: Wed, 9 Dec 2026 19:24:52 +0100 (CET)
Message-Id: <202612091824.6B9IOquD010924@chekov.greenie.muc.de>
From: Gert Doering <gert@greenie.muc.de>
To: Lev Stipakov <lev@openvpn.net>
X-Patchwork-State: Accepted
In-Reply-To: <20261208104244.5576-1-gert@greenie.muc.de>
References: <20261208104244.5576-1-gert@greenie.muc.de>
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xbMLb-000000003Ky-0b6S
Subject: [Openvpn-devel] [PATCH applied] Re: probe: Add client probe reply
 parser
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

As the commit says, this is only excercised by the unit tests so far
(but those pass, and the code itself found Razvan's agreement).

Your patch has been applied to the master branch.

commit b5318231c27de6ffbf9e85c4d800f06137f0883a
Author: Lev Stipakov
Date:   Tue Dec 8 11:42:39 2026 +0100

     probe: Add client probe reply parser

     Signed-off-by: Lev Stipakov <lev@openvpn.net>
     Acked-by: Razvan Cojocaru <razvanc@mailbox.org>
     Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/1745
     Message-Id: <20261208104244.5576-1-gert@greenie.muc.de>
     URL: https://lore.kernel.org/openvpn-devel/20261208104244.5576-1-gert@greenie.muc.de
     Signed-off-by: Gert Doering <gert@greenie.muc.de>


--
kind regards,

Gert Doering



_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
