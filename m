Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C4A1606A322
	for <openvpn-devel@archiver.kernel.org>; Tue,  1 Dec 2026 14:32:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=WEEVmWH9;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=GEfN93oL;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=WXsJvryx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Cc:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:References:In-Reply-To:To:From:Message-Id:
	Date:Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=9AReBmZhYJbgJ79qAETmHyT3b8KgTfSjHjnwZJfHR80=; b=WEEVmWH9hEn+wG
	FvfluQV8mHjAfo5n4spD+b5oQGRiU43rW211Cz4rRqIWJEDeWWCuUnpNOlQm/uA78NE0lrm/yFgu0
	QBSOmFDIeX2r2mxh5SVMk82+BiCb/m52DqaoVX87qZza5MAXXT2oeFd8FnTc4EhoTEQ/npqUev4tc
	Ngg=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xYOuP-000000004Jv-323L;
	Tue, 01 Dec 2026 14:32:41 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@chekov.greenie.muc.de>)
 id 1xYOu5-000000004Je-2gRY for openvpn-devel@lists.sourceforge.net;
 Tue, 01 Dec 2026 14:32:21 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=References:In-Reply-To:Subject:Cc:To:From:
 Message-Id:Date:Sender:Reply-To:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=t+vTmAdNf5ZXb14mJhymDae2zw2YUI0ogWOH+o/Xo3Q=; b=G
 EfN93oLkP0B9zAH8kr/+JgJTwVyHGUg/fgy6QWZocKAF749THXb0V0SjJazGMYE59rZ93QidxQklW
 WBWYTDOdOlUyDieQuni7XR4O+MwYNLQTeLe9x9AzP6gdq86AY3qp+5cVL4vI1Rmo4i6xuz1FR2qF1
 cQyS6b9BJzHyl7zg=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=References:In-Reply-To:Subject:Cc:To:From:Message-Id:Date:Sender:Reply-To
 :MIME-Version:Content-Type:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=t+vTmAdNf5ZXb14mJhymDae2zw2YUI0ogWOH+o/Xo3Q=; b=WXsJvryxvv5EA4ptCUQlvshrup
 tySdm61VdtLylgu9xhtnwTNGDOCTdyPsNIQptY/MgpWA5Uxf/xF7+qNTey5VghGm9u1oCYd/4QlNO
 Wpu6eDofqy97ch3Vzqp3/i0QqPYlcPEteZF8eEPmzO75r/gGOGVUiS3ZXZFRqYEG5v1Y=;
Received: from chekov.greenie.muc.de ([193.149.48.178])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xYOu1-000000005Ic-2AGc for openvpn-devel@lists.sourceforge.net;
 Tue, 01 Dec 2026 14:32:21 +0000
Received: from chekov.greenie.muc.de (localhost [IPv6:0:0:0:0:0:0:0:1])
 by chekov.greenie.muc.de (8.18.2/8.18.1) with ESMTP id 6B1EWAcP065661;
 Tue, 1 Dec 2026 15:32:10 +0100 (CET)
 (envelope-from gert@chekov.greenie.muc.de)
Received: (from gert@localhost)
 by chekov.greenie.muc.de (8.18.2/8.18.1/Submit) id 6B1EWAp8065660;
 Tue, 1 Dec 2026 15:32:10 +0100 (CET) (envelope-from gert)
Date: Tue, 1 Dec 2026 15:32:10 +0100 (CET)
Message-Id: <202612011432.6B1EWAp8065660@chekov.greenie.muc.de>
From: Gert Doering <gert@greenie.muc.de>
To: Razvan Cojocaru <razvanc@mailbox.org>
X-Patchwork-State: Accepted
In-Reply-To: <20261130221627.27132-1-gert@greenie.muc.de>
References: <20261130221627.27132-1-gert@greenie.muc.de>
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xYOu1-000000005Ic-2AGc
Subject: [Openvpn-devel] [PATCH applied] Re: tapctl: use delete_device() to
 remove a half-created adapter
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This, indeed, makes sense - almost the same code (different nesting
and early returns) but "same calls, same arguments (with nearly the
same name), etc." - since it works in 2.7, not a bug, so "cleanup = master".

Your patch has been applied to the master branch.

commit 0cba796f43a736480276e9b4b2f3a7a2e807a0aa
Author: Razvan Cojocaru
Date:   Mon Nov 30 23:16:21 2026 +0100

     tapctl: use delete_device() to remove a half-created adapter

     Signed-off-by: Razvan Cojocaru <razvanc@mailbox.org>
     Acked-by: Frank Lichtenheld <frank@lichtenheld.com>
     Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2370
     Message-Id: <20261130221627.27132-1-gert@greenie.muc.de>
     URL: https://www.mail-archive.com/openvpn-devel@lists.sourceforge.net/msg42291.html
     Signed-off-by: Gert Doering <gert@greenie.muc.de>


--
kind regards,

Gert Doering



_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
