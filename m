Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E146606A31D
	for <openvpn-devel@archiver.kernel.org>; Tue,  8 Dec 2026 10:18:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Z4u8J9jM;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=A2zaOrfQ;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=eKVIhhhJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Cc:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:References:In-Reply-To:To:From:Message-Id:
	Date:Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=sz59sSMS6l9nJ9IxBGeAxXhsv+oRQ8AYMUa9YZlaE+o=; b=Z4u8J9jMocvgd/
	vxOCLx7f7mz5pBtWXfmnymLiImmc4cGkOxWpZLKPu0I3q4twBtHzrn2HAedMBEGRJmAUIQxcBZ6Il
	PGncmjRBqSHMwtlkH1kFDzHvDCRw8zMaljDo8C3AN70YhAz27EM93d8bIc2YcZH4rbk9DiPHUdcpR
	9S0=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xasH6-000000001o9-2GsR;
	Tue, 08 Dec 2026 10:18:20 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@chekov.greenie.muc.de>)
 id 1xasH1-000000001o0-19kQ for openvpn-devel@lists.sourceforge.net;
 Tue, 08 Dec 2026 10:18:15 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=References:In-Reply-To:Subject:Cc:To:From:
 Message-Id:Date:Sender:Reply-To:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=iga26g8sIFd4zLG4cJ/QOkwNywX4a1BhTCR/XygiIJ8=; b=A
 2zaOrfQmxVsLdzVKAFeqsX/NLoafCZt5EuqK0tsBl/KgM5FnkW5UuAJFDIz7Ryx4JGq6nQnHnrPMV
 332a0lUCUFB9khUtYr8WjTdePAH2lXzfkCWvBAefdsPPIgJncOis4BZUyjjTnrf+aw04BOw9VJYe3
 BTTJE1xiwuPBoOfA=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=References:In-Reply-To:Subject:Cc:To:From:Message-Id:Date:Sender:Reply-To
 :MIME-Version:Content-Type:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=iga26g8sIFd4zLG4cJ/QOkwNywX4a1BhTCR/XygiIJ8=; b=eKVIhhhJAimZq/dIoEONvDN6In
 22HG/lrTUVm1YpYu9iVdstPEC7oIIXwxf5ad0FGOS7bQliKyezlA2FkJgDgpfCZB8ucRGIESJFkBa
 TlsMyvUMHEpBK+IgVe9dhZhTIkJ5MerJHXU5Q0+j+jrWpIjX2LHXYStp8jFcKasiRqLg=;
Received: from chekov.greenie.muc.de ([193.149.48.178])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xasGz-000000003oF-26wj for openvpn-devel@lists.sourceforge.net;
 Tue, 08 Dec 2026 10:18:15 +0000
Received: from chekov.greenie.muc.de (localhost [IPv6:0:0:0:0:0:0:0:1])
 by chekov.greenie.muc.de (8.18.2/8.18.1) with ESMTP id 6B8AI1GH030842;
 Tue, 8 Dec 2026 11:18:01 +0100 (CET)
 (envelope-from gert@chekov.greenie.muc.de)
Received: (from gert@localhost)
 by chekov.greenie.muc.de (8.18.2/8.18.1/Submit) id 6B8AI144030841;
 Tue, 8 Dec 2026 11:18:01 +0100 (CET) (envelope-from gert)
Date: Tue, 8 Dec 2026 11:18:01 +0100 (CET)
Message-Id: <202612081018.6B8AI144030841@chekov.greenie.muc.de>
From: Gert Doering <gert@greenie.muc.de>
To: Heiko Hund <heiko@ist.eigentlich.net>
X-Patchwork-State: Accepted
In-Reply-To: <20261207212909.20927-1-gert@greenie.muc.de>
References: <20261207212909.20927-1-gert@greenie.muc.de>
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xasGz-000000003oF-26wj
Subject: [Openvpn-devel] [PATCH applied] Re: domain_helper: add doxygen
 comments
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

Documentation enhancements are alway good :-) 

Mail-archive.org is still claiming "none of the patches sent yesterday
evening ever existed", or so.  But lore does...

Your patch has been applied to the master and release/2.7 branch (docs).

commit 85e0771fbf75667609596d26974ff5e6709ea8b1 (master)
commit 9c308ead9c3258e2ba45f239a936cc6bdf6e232e (release/2.7)
Author: Heiko Hund
Date:   Mon Dec 7 22:29:04 2026 +0100

     domain_helper: add doxygen comments

     Signed-off-by: Heiko Hund <heiko@ist.eigentlich.net>
     Acked-by: Razvan Cojocaru <razvanc@mailbox.org>
     Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2383
     Message-Id: <20261207212909.20927-1-gert@greenie.muc.de>
     URL: https://lore.kernel.org/openvpn-devel/20261207212909.20927-1-gert@greenie.muc.de
     Signed-off-by: Gert Doering <gert@greenie.muc.de>


--
kind regards,

Gert Doering



_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
