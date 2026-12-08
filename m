Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40DFD606A31D
	for <openvpn-devel@archiver.kernel.org>; Tue,  8 Dec 2026 11:25:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=MgTHTg8a;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=kB7kPNBy;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=WtD4fPWL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Cc:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:References:In-Reply-To:To:From:Message-Id:
	Date:Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=UUAv449AzeZoM/oJ4ClVwcNw3YVA8rjTPVEBfJ9N37A=; b=MgTHTg8aJs14GJ
	3w475SJA2Pwi9JXHAemn1PCN9vRzf8+kv0jGiIpvFMMaNvfaOS2G0tUoSId226mEsl16b+FFMm2HT
	gjhJmNTugRUAD/lRHaEA6eTDd4d74rwjh3GFgBvcaskOZrrbBDb3XMjkFxv0Tr4myWqa7PaNJ61aI
	t9w=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xatJs-000000006S7-23Ex;
	Tue, 08 Dec 2026 11:25:16 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@chekov.greenie.muc.de>)
 id 1xatJq-000000006Rz-32sr for openvpn-devel@lists.sourceforge.net;
 Tue, 08 Dec 2026 11:25:14 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=References:In-Reply-To:Subject:Cc:To:From:
 Message-Id:Date:Sender:Reply-To:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=FpjzWpsDIAsArBZbSgtJLtfoJhAcsqskQTAH1MJ8+JQ=; b=k
 B7kPNByXTNa2yLhFI3ZRDz8EhHmhe/DpY6myH7sl+AdiHls7v4EtBrLKPNQO1SLWOM6wak54JXVH+
 x7ERklcWecWuJf2oElrKacPWIgOaaYdbIhdGJ7A3S6sN4Y2OLR50BYUootm28QGiiSYeoz4AF1BB9
 9/Gi2eBsJPKu3AI0=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=References:In-Reply-To:Subject:Cc:To:From:Message-Id:Date:Sender:Reply-To
 :MIME-Version:Content-Type:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=FpjzWpsDIAsArBZbSgtJLtfoJhAcsqskQTAH1MJ8+JQ=; b=WtD4fPWLXKCpbF8BQSDxfBmrnA
 gUqEgV+dZGHB/qhXn2IF7xnRQN4fpQrxEkQQDj7lPzWSRPSieM3s1QtX5HNP5BnIW5oAXrYyoBloK
 UEDs6RMNhncNfbE8+mOZbp0vZAu31EKU5eQQDyZjPxh3eMrVB74hvb5wN/IYKMnN7Zf4=;
Received: from chekov.greenie.muc.de ([193.149.48.178])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xatJp-0000000016Z-0aaV for openvpn-devel@lists.sourceforge.net;
 Tue, 08 Dec 2026 11:25:14 +0000
Received: from chekov.greenie.muc.de (localhost [IPv6:0:0:0:0:0:0:0:1])
 by chekov.greenie.muc.de (8.18.2/8.18.1) with ESMTP id 6B8BOv0k036997;
 Tue, 8 Dec 2026 12:24:57 +0100 (CET)
 (envelope-from gert@chekov.greenie.muc.de)
Received: (from gert@localhost)
 by chekov.greenie.muc.de (8.18.2/8.18.1/Submit) id 6B8BOvbV036996;
 Tue, 8 Dec 2026 12:24:57 +0100 (CET) (envelope-from gert)
Date: Tue, 8 Dec 2026 12:24:57 +0100 (CET)
Message-Id: <202612081124.6B8BOvbV036996@chekov.greenie.muc.de>
From: Gert Doering <gert@greenie.muc.de>
To: Frank Lichtenheld <frank@lichtenheld.com>
X-Patchwork-State: Accepted
In-Reply-To: <20261207212739.20826-1-gert@greenie.muc.de>
References: <20261207212739.20826-1-gert@greenie.muc.de>
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xatJp-0000000016Z-0aaV
Subject: [Openvpn-devel] [PATCH applied] Re: unit_tests: Fix build with
 CMocka 2.0.3 (2.7)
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
X-Spam-Status: No, score=-9.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

"It still works for me on FreeBSD with 2.0.2" and BB also likes it :-)
(that is, if you don't look at the awslc fails)

Your patch has been applied to the release/2.7 branch.

commit c2306c70d08ddee99dc3e9bb5ed8fad384d7d890
Author: Frank Lichtenheld
Date:   Mon Dec 7 22:27:34 2026 +0100

     unit_tests: Fix build with CMocka 2.0.3 (2.7)

     Signed-off-by: Frank Lichtenheld <frank@lichtenheld.com>
     Acked-by: Razvan Cojocaru <razvanc@mailbox.org>
     Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2405
     Message-Id: <20261207212739.20826-1-gert@greenie.muc.de>
     URL: https://www.mail-archive.com/openvpn-devel@lists.sourceforge.net/msg42529.html
     Signed-off-by: Gert Doering <gert@greenie.muc.de>


--
kind regards,

Gert Doering



_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
