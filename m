Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26227606A327
	for <openvpn-devel@archiver.kernel.org>; Mon, 14 Dec 2026 10:02:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Gr5vsmwU;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=fokMKJ9P;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=NX2RegGt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Cc:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:References:In-Reply-To:To:From:Message-Id:
	Date:Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=rPdxpDHRtlZfvK0qeZ1tDtl/aJi2LKi0EWn9jhpNABg=; b=Gr5vsmwUhve9uD
	2Cw0Cn0N3Q7qUClUctKwCdm2WfbnRCItdb27sepNTGpYTpMFGOPbcnYkLMguP2BsKXz2UYOqPswi8
	LQELDcoGqfGdpAaBJD+jR5GqaGIE76TkVECjBRmn6l2ncmt5oUGkjhHEfMc7JxxSpDil8DOJwfiCe
	VEQ=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xd2sb-0000000085V-2WgH;
	Mon, 14 Dec 2026 10:02:01 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@chekov.greenie.muc.de>)
 id 1xd2sZ-0000000085J-3hiw for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 10:01:59 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=References:In-Reply-To:Subject:Cc:To:From:
 Message-Id:Date:Sender:Reply-To:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=0bGEjvE0WPu6tsRoMZT1gFYazYjDc8MSvfZ+1ZATZXE=; b=f
 okMKJ9PDPUQnQoBT93T7qup6NCdWNtaBcxtBo2Vt57VKzOYGoB8+nt152JkeiK3fOaVGO/x9LIh4c
 x9nhPG2xPLi9PFXDBHQIK18y1SpoxJOHe+W0m83OYoAe6178GTgYV5B7r06WMD+bOlasgWn7Q7P3V
 Eb04FV90hIeK9pW8=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=References:In-Reply-To:Subject:Cc:To:From:Message-Id:Date:Sender:Reply-To
 :MIME-Version:Content-Type:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=0bGEjvE0WPu6tsRoMZT1gFYazYjDc8MSvfZ+1ZATZXE=; b=NX2RegGtuUWer814S2RkNS8OWs
 Uw18OI2seq4XNwkyBKo0Eqd/UHE1HJYWQgaYSiM7j9qkPBxGeA0qylVqi1NXFr2pxE89ksMttMgP4
 5rlqzaTqWHF3qqcw0RqCbAu716o81ov1grzibbnKKq0aNUv9ScfTBHGTc/LjBh2XdYaU=;
Received: from chekov.greenie.muc.de ([193.149.48.178])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xd2sX-000000004n7-3Zgr for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 10:01:59 +0000
Received: from chekov.greenie.muc.de (localhost [IPv6:0:0:0:0:0:0:0:1])
 by chekov.greenie.muc.de (8.18.2/8.18.1) with ESMTP id 6BEA1poB006381;
 Mon, 14 Dec 2026 11:01:51 +0100 (CET)
 (envelope-from gert@chekov.greenie.muc.de)
Received: (from gert@localhost)
 by chekov.greenie.muc.de (8.18.2/8.18.1/Submit) id 6BEA1pB9006380;
 Mon, 14 Dec 2026 11:01:51 +0100 (CET) (envelope-from gert)
Date: Mon, 14 Dec 2026 11:01:51 +0100 (CET)
Message-Id: <202612141001.6BEA1pB9006380@chekov.greenie.muc.de>
From: Gert Doering <gert@greenie.muc.de>
To: Lev Stipakov <lev@openvpn.net>
X-Patchwork-State: Accepted
In-Reply-To: <20261210075729.21556-1-gert@greenie.muc.de>
References: <20261210075729.21556-1-gert@greenie.muc.de>
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xd2sX-000000004n7-3Zgr
Subject: [Openvpn-devel] [PATCH applied] Re: probe: Move the probe TLV rules
 out of the generic TLV layer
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
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is all still preliminary work, and there is no way to test this beyond
"do the unit tests pass" (they do), "will it upset cppcheck or the integer
dragon" (it doesn't), and "does it touch code it doesn't claim to" (no) -
and BB & Razvan are fine, so here we go...

Your patch has been applied to the master branch.

commit b4796b735c4cd23248648c764fefbe66026e279e
Author: Lev Stipakov
Date:   Thu Dec 10 08:57:23 2026 +0100

     probe: Move the probe TLV rules out of the generic TLV layer

     Signed-off-by: Lev Stipakov <lev@openvpn.net>
     Acked-by: Razvan Cojocaru <razvanc@mailbox.org>
     Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2395
     Message-Id: <20261210075729.21556-1-gert@greenie.muc.de>
     URL: https://www.mail-archive.com/openvpn-devel@lists.sourceforge.net/msg42609.html
     Signed-off-by: Gert Doering <gert@greenie.muc.de>


--
kind regards,

Gert Doering



_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
