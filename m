Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA111606A31D
	for <openvpn-devel@archiver.kernel.org>; Tue,  8 Dec 2026 10:53:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=en/3Y+Qh;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=StggBODM;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=MdECfMhZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Cc:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:References:In-Reply-To:To:From:Message-Id:
	Date:Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Hk//txNfeWn6upfPZGSyWL6xklExV/r+3Kn7Hp4BXbk=; b=en/3Y+QhWHrEl1
	YkU2Ur4v/mYS7BCofE1ZQMTQb7/jYzB238w1PmoSCJjcAgD7zaqdQE6/fm5lfX4dnw1qN5LJ7rqUt
	7v/EzOpQLtoSBYLcAS3mo1TyZx/RzabQFfFpBRni5XNbaeUMHvPyWOQQRf0139l8/iBjKYSmQz1cf
	Pbk=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xasot-000000002Tu-1c1z;
	Tue, 08 Dec 2026 10:53:15 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@chekov.greenie.muc.de>)
 id 1xasos-000000002To-1gMW for openvpn-devel@lists.sourceforge.net;
 Tue, 08 Dec 2026 10:53:14 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=References:In-Reply-To:Subject:Cc:To:From:
 Message-Id:Date:Sender:Reply-To:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=YUvT6piLp5mdL+JEphcLCZr0WCFiecQDGwK0H0Iu3O8=; b=S
 tggBODMZJe0XxvFFua8v3Antyzsae6BkawotfM2ERt3KjQpohncV/qA9aaIrGupVHpV/P1P0X3j50
 7x3eHEovVqYIsfoI7tpOtFeaqSz+bSm/ComGcXjo3kjQKLvLuMWmQUaA3+3BAT0wzYOSf99Kp7Vsm
 ohjkNUkzOr6jg4IM=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=References:In-Reply-To:Subject:Cc:To:From:Message-Id:Date:Sender:Reply-To
 :MIME-Version:Content-Type:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=YUvT6piLp5mdL+JEphcLCZr0WCFiecQDGwK0H0Iu3O8=; b=MdECfMhZ+S4pTAGJ4anqqS3nMA
 R2uKn+Gj9Spjdgd3kKHNCCno0lo8jWVV9e8DfyJSUhq296wnluSJMLxOLoPPRXilUZBP35e3hp5K1
 MT3bqlJMLNAymUFCG5tE4ODcmBKcfNAnc/vOdbm1WauR/8IvtC5KV+P94rJPRrM0aAX0=;
Received: from chekov.greenie.muc.de ([193.149.48.178])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xasoq-000000004ki-3xCo for openvpn-devel@lists.sourceforge.net;
 Tue, 08 Dec 2026 10:53:14 +0000
Received: from chekov.greenie.muc.de (localhost [IPv6:0:0:0:0:0:0:0:1])
 by chekov.greenie.muc.de (8.18.2/8.18.1) with ESMTP id 6B8Ar1L6032194;
 Tue, 8 Dec 2026 11:53:01 +0100 (CET)
 (envelope-from gert@chekov.greenie.muc.de)
Received: (from gert@localhost)
 by chekov.greenie.muc.de (8.18.2/8.18.1/Submit) id 6B8Ar1Xh032193;
 Tue, 8 Dec 2026 11:53:01 +0100 (CET) (envelope-from gert)
Date: Tue, 8 Dec 2026 11:53:01 +0100 (CET)
Message-Id: <202612081053.6B8Ar1Xh032193@chekov.greenie.muc.de>
From: Gert Doering <gert@greenie.muc.de>
To: Heiko Hund <heiko@ist.eigentlich.net>
X-Patchwork-State: Accepted
In-Reply-To: <20261207212800.20858-1-gert@greenie.muc.de>
References: <20261207212800.20858-1-gert@greenie.muc.de>
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xasoq-000000004ki-3xCo
Subject: [Openvpn-devel] [PATCH applied] Re: crypto.h: fix doxygen warnings
 for struct key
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

Your patch has been applied to the master and release/2.7 branch (doc bugfix).

commit 1a8be7ed701897b9800893b6515a7b4e0d15d387 (master)
commit 2167e974002def817a12c4840d86e51e0421af0d (release/2.7)
Author: Heiko Hund
Date:   Mon Dec 7 22:27:55 2026 +0100

     crypto.h: fix doxygen warnings for struct key

     Signed-off-by: Heiko Hund <heiko@ist.eigentlich.net>
     Acked-by: Razvan Cojocaru <razvanc@mailbox.org>
     Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2384
     Message-Id: <20261207212800.20858-1-gert@greenie.muc.de>
     URL: https://lore.kernel.org/openvpn-devel/20261207212800.20858-1-gert@greenie.muc.de
     Signed-off-by: Gert Doering <gert@greenie.muc.de>


--
kind regards,

Gert Doering



_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
