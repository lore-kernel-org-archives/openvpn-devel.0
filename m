Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9D2A606A31D
	for <openvpn-devel@archiver.kernel.org>; Sun, 13 Dec 2026 16:44:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=jwjwkvHP;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=MfHX/WGR;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=GD9ERSom
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Cc:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:References:In-Reply-To:To:From:Message-Id:
	Date:Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=gIdtcLWBEP1xQNVUmhBiIXaoQeXO7hBlVZ0F5V0arFQ=; b=jwjwkvHPXQUNJn
	bLsldXgGRGw5MU2swR1k5q6j/j2TOwjPVAhIlJ4rNNNvcz8DmysUSsgO4EiumF48HSLRbDhTDBXF8
	ecAK+dt+PKugFMgEp7w1I0X4lPeTZbURBSGS6lgReJ6PFwiPDqyus9LSBk9FdYiaE+1RcaTOPNK1P
	u+o=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xcmgS-000000000VH-1U8p;
	Sun, 13 Dec 2026 16:44:24 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@chekov.greenie.muc.de>)
 id 1xcmgR-000000000VA-0qLv for openvpn-devel@lists.sourceforge.net;
 Sun, 13 Dec 2026 16:44:23 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=References:In-Reply-To:Subject:Cc:To:From:
 Message-Id:Date:Sender:Reply-To:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=NrhaFJB1XzQoyHDddPKShqWGCnSL2aHip+lqKspdmYI=; b=M
 fHX/WGRoTJ+MCjLCqnUf9cD2cUD9j+nY232t2220xeT+ykCs1M5Miuc2XLmhZXbGWmzZiteDSlhcP
 z74gf9qzB7cIldkZ6v70I75YbFrVrRKDBVVokthrC2KkgsMSOf/Gv1AK9xAC39miiUsjZHVypVfo4
 0dJSEW9AuuUuvu9U=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=References:In-Reply-To:Subject:Cc:To:From:Message-Id:Date:Sender:Reply-To
 :MIME-Version:Content-Type:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=NrhaFJB1XzQoyHDddPKShqWGCnSL2aHip+lqKspdmYI=; b=GD9ERSom8rK314HYKoYM+UrokY
 JqTk+eybFyVTEoKg1ho2FW8P1uFl4/8Ry7KhfhuixzVFKfuQUeI0O4MgLkNWe1QUPezizat/JgteB
 AR3TVuSi/MTUwGTx83xHAdOoOxOx4He2AXePA2APwyNcyvYTZVkIER9BaiU7CiIJsldI=;
Received: from chekov.greenie.muc.de ([193.149.48.178])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xcmgQ-000000008B4-1RwT for openvpn-devel@lists.sourceforge.net;
 Sun, 13 Dec 2026 16:44:23 +0000
Received: from chekov.greenie.muc.de (localhost [IPv6:0:0:0:0:0:0:0:1])
 by chekov.greenie.muc.de (8.18.2/8.18.1) with ESMTP id 6BDGi8xs085099;
 Sun, 13 Dec 2026 17:44:08 +0100 (CET)
 (envelope-from gert@chekov.greenie.muc.de)
Received: (from gert@localhost)
 by chekov.greenie.muc.de (8.18.2/8.18.1/Submit) id 6BDGi8C4085098;
 Sun, 13 Dec 2026 17:44:08 +0100 (CET) (envelope-from gert)
Date: Sun, 13 Dec 2026 17:44:08 +0100 (CET)
Message-Id: <202612131644.6BDGi8C4085098@chekov.greenie.muc.de>
From: Gert Doering <gert@greenie.muc.de>
To: Frank Lichtenheld <frank@lichtenheld.com>
X-Patchwork-State: Accepted
In-Reply-To: <20261211152636.20576-1-gert@greenie.muc.de>
References: <20261211152636.20576-1-gert@greenie.muc.de>
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xcmgQ-000000008B4-1RwT
Subject: [Openvpn-devel] [PATCH applied] Re: platform: Fix various sign
 conversion warnings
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

Looks reasonable, BB and Razvan agree ;-)  (why is this an "int" on
windows, not an DWORD or SOMETHINGELSEINCAPS?  Whatever...)

Your patch has been applied to the master branch.

commit ee07bb27918ee73ae4c0006cb35965a77948a8a3
Author: Frank Lichtenheld
Date:   Fri Dec 11 16:26:31 2026 +0100

     platform: Fix various sign conversion warnings

     Signed-off-by: Frank Lichtenheld <frank@lichtenheld.com>
     Acked-by: Razvan Cojocaru <razvanc@mailbox.org>
     Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2419
     Message-Id: <20261211152636.20576-1-gert@greenie.muc.de>
     URL: https://www.mail-archive.com/openvpn-devel@lists.sourceforge.net/msg42645.html
     Signed-off-by: Gert Doering <gert@greenie.muc.de>


--
kind regards,

Gert Doering



_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
