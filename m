Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAB51606A31D
	for <openvpn-devel@archiver.kernel.org>; Sun, 13 Dec 2026 16:54:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=IUwPmpr4;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=lrddE5SJ;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=WhlD+WEy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Cc:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:References:In-Reply-To:To:From:Message-Id:
	Date:Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=tmDQLouEIkZG17M4R+mr+PEn66kjrWThMXYIbRpi/4w=; b=IUwPmpr49BDlDP
	Y9J6uKRJwfOuiEaHkYC1ngNBeGRAccH8CTqcaKdp+ik0+d2kBKAJ9gkdWCRh/Ti1SexSAyyvWifTu
	yWgQ3oZ/mOQ8mpy3+QIf1lVaamf6rJpYoIVon7F+jjPoVUyxB6VHKUam9k0teYSvaGlAwVHA5tQ+q
	ao0=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xcmqU-000000002Es-1wCt;
	Sun, 13 Dec 2026 16:54:46 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@chekov.greenie.muc.de>)
 id 1xcmqT-000000002Ek-1FvE for openvpn-devel@lists.sourceforge.net;
 Sun, 13 Dec 2026 16:54:45 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=References:In-Reply-To:Subject:Cc:To:From:
 Message-Id:Date:Sender:Reply-To:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=9VAVu9fnc5tVc38tKJH1aroOrbmUni85ccztkX/gMGg=; b=l
 rddE5SJHrMW4wkw3AXNnel7NZZPzaaYO7LvDEKyn2UI4iB6iC6+hSxmfmqzs9ovN6BCieHKCHpn8C
 z95e8mK9NpRnClK/CIFpQbgXZckE/s0aDfODfLElhH+meQvPcCR7516TsNapip3KAeW31F7pCzdNa
 fpKnYFpXLlruEPsI=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=References:In-Reply-To:Subject:Cc:To:From:Message-Id:Date:Sender:Reply-To
 :MIME-Version:Content-Type:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=9VAVu9fnc5tVc38tKJH1aroOrbmUni85ccztkX/gMGg=; b=WhlD+WEyNosUDY7uk++VQN/hyB
 NxO2EJSNWmiUqiGy9hVAH0CpAZjbhVemdmw3KsYl0YNZh93mn2HT12RElCv3bggIPQwWsyqi2LSar
 b9UBDBHZuSiI0SF6P8kckEzMmqcelS03EG/umbWzuKLCb8qdPQQp9/1jNGvBqst9webQ=;
Received: from chekov.greenie.muc.de ([193.149.48.178])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xcmqS-000000005VT-0qNQ for openvpn-devel@lists.sourceforge.net;
 Sun, 13 Dec 2026 16:54:45 +0000
Received: from chekov.greenie.muc.de (localhost [IPv6:0:0:0:0:0:0:0:1])
 by chekov.greenie.muc.de (8.18.2/8.18.1) with ESMTP id 6BDGsSTi085589;
 Sun, 13 Dec 2026 17:54:28 +0100 (CET)
 (envelope-from gert@chekov.greenie.muc.de)
Received: (from gert@localhost)
 by chekov.greenie.muc.de (8.18.2/8.18.1/Submit) id 6BDGsSuk085588;
 Sun, 13 Dec 2026 17:54:28 +0100 (CET) (envelope-from gert)
Date: Sun, 13 Dec 2026 17:54:28 +0100 (CET)
Message-Id: <202612131654.6BDGsSuk085588@chekov.greenie.muc.de>
From: Gert Doering <gert@greenie.muc.de>
To: Frank Lichtenheld <frank@lichtenheld.com>
X-Patchwork-State: Accepted
In-Reply-To: <20261212212333.3730-1-gert@greenie.muc.de>
References: <20261212212333.3730-1-gert@greenie.muc.de>
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xcmqS-000000005VT-0qNQ
Subject: [Openvpn-devel] [PATCH applied] Re: buffer: Switch buf_parse param
 size to size_t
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

Having "size" be a "size_t" looks like it makes sense ;-) - and both
BB and Razvan agree (again!)...

Your patch has been applied to the master branch.

commit aa858db8e7c12fab62826d585f3a283acefc38a3
Author: Frank Lichtenheld
Date:   Sat Dec 12 22:23:27 2026 +0100

     buffer: Switch buf_parse param size to size_t

     Signed-off-by: Frank Lichtenheld <frank@lichtenheld.com>
     Acked-by: Razvan Cojocaru <razvanc@mailbox.org>
     Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2421
     Message-Id: <20261212212333.3730-1-gert@greenie.muc.de>
     URL: https://www.mail-archive.com/openvpn-devel@lists.sourceforge.net/msg42648.html
     Signed-off-by: Gert Doering <gert@greenie.muc.de>


--
kind regards,

Gert Doering



_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
