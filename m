Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FDAB606A687
	for <openvpn-devel@archiver.kernel.org>; Fri, 18 Dec 2026 18:57:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=aM/zlDn9;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=YKZbP4gD;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=QzbhS5e4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Cc:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:References:In-Reply-To:To:From:Message-Id:
	Date:Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=gxHR0WnxgyKbxZbfsMqBGVPyq+6U44FQLlyZY+nN/cs=; b=aM/zlDn9S3ITKN
	BWPuudlUY8n2nVF+sDHap1GL3Vv6+Widygz0ZVFAdZmGws+U+TXwTcJo+9+tC6CXkqfSync4qqKsN
	XZgvNqLJaLdGgjxrWbGUhBqysgzoNXFP8hCOOrz3BaIDegBdd58wo0HSgQi62fEc0ZC4OtWPUHXW2
	PwY=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xed8j-000000001sT-1E3z;
	Fri, 18 Dec 2026 18:57:13 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@chekov.greenie.muc.de>)
 id 1xed8g-000000001sM-44qX for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 18:57:10 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=References:In-Reply-To:Subject:Cc:To:From:
 Message-Id:Date:Sender:Reply-To:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=CzoTDaBMs39nCgrxq2u+p9lnRY4cqlBo+XYqNGTj4U8=; b=Y
 KZbP4gDK0H1/gi1I30J1hOOiEi+F6/VbQ15vOmLRooROdd+4P8MPW0x14ZVyojgJ4McOA7md1NhJH
 MaYCcPvAZZ0ezM2iZ8UGiW0vnki0NWkfpJGaeRsqQGNCz34DlN9yB9jj1VOhQmqSyTjdQq8Yk4ILp
 fy6ialapq+SN45EU=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=References:In-Reply-To:Subject:Cc:To:From:Message-Id:Date:Sender:Reply-To
 :MIME-Version:Content-Type:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=CzoTDaBMs39nCgrxq2u+p9lnRY4cqlBo+XYqNGTj4U8=; b=QzbhS5e44QoeJTyjwYV3nAMZ9b
 /hbDasakhLGyvoVHGKSVTecOwDYcmmSyD+cPAYjATchscAOhSCDUJOTQQV5CIBS5Lm+eteJdgi+nL
 kQThn6oNWb0OZyI9c/3aA+OIz2xcb3KOdyOr7UCpuKEfT8UJa7xGNnxYW7yucqmRf6Rc=;
Received: from chekov.greenie.muc.de ([193.149.48.178])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xed8f-00000000439-3JAS for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 18:57:10 +0000
Received: from chekov.greenie.muc.de (localhost [IPv6:0:0:0:0:0:0:0:1])
 by chekov.greenie.muc.de (8.18.2/8.18.1) with ESMTP id 6BIIur6G030789;
 Fri, 18 Dec 2026 19:56:53 +0100 (CET)
 (envelope-from gert@chekov.greenie.muc.de)
Received: (from gert@localhost)
 by chekov.greenie.muc.de (8.18.2/8.18.1/Submit) id 6BIIurOr030788;
 Fri, 18 Dec 2026 19:56:53 +0100 (CET) (envelope-from gert)
Date: Fri, 18 Dec 2026 19:56:53 +0100 (CET)
Message-Id: <202612181856.6BIIurOr030788@chekov.greenie.muc.de>
From: Gert Doering <gert@greenie.muc.de>
To: Frank Lichtenheld <frank@lichtenheld.com>
X-Patchwork-State: Accepted
In-Reply-To: <20261218163221.7727-1-gert@greenie.muc.de>
References: <20261218163221.7727-1-gert@greenie.muc.de>
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xed8f-00000000439-3JAS
Subject: [Openvpn-devel] [PATCH applied] Re: cmake: Document that minimum
 version is at least 3.20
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
X-Spam-Status: No, score=-10.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Your patch has been applied to the master and release/2.7 branch
("keep build environment similar").  Since cmake is primarily used
by our own infra, we control what we need and if it simplifies things...

Tested via GHA build.

commit 1564f9241e959bbe859b51a9c2e572ccd527d57d (master)
commit 2c480b1bf4dc320a17ed5ffde07a0f1e83001802 (release/2.7)
Author: Frank Lichtenheld
Date:   Fri Dec 18 17:32:16 2026 +0100

     cmake: Document that minimum version is at least 3.20

     Signed-off-by: Frank Lichtenheld <frank@lichtenheld.com>
     Acked-by: Razvan Cojocaru <razvanc@mailbox.org>
     Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2429
     Message-Id: <20261218163221.7727-1-gert@greenie.muc.de>
     URL: https://lore.kernel.org/openvpn-devel/20261218163221.7727-1-gert@greenie.muc.de
     Signed-off-by: Gert Doering <gert@greenie.muc.de>


--
kind regards,

Gert Doering



_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
