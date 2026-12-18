Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 832A0606A32D
	for <openvpn-devel@archiver.kernel.org>; Fri, 18 Dec 2026 10:42:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Vk/JTp6O;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=HEl4miBr;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=lOC1TCzM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Cc:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:References:In-Reply-To:To:From:Message-Id:
	Date:Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=qPOblJwbUjzMeiBAhv65YWjgEDy6FZMS7dauuULFSPc=; b=Vk/JTp6Ohjhw6n
	bLZI4es113/rpUnxwH/fL4B6jhQbNHEp5IFCjEbhLpJY5oGq8SrdP0MdDhB4Rx914/O+MkZsRTQRI
	07eFjVAjwpx2VbRtQldh2j+Pw0niO7nsrCRQdKAsIXG7t0I9+FmTXpdHwfME+UAiM6ZSd8uzuLWyJ
	ens=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xeVQ5-000000003Jq-3sj6;
	Fri, 18 Dec 2026 10:42:37 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@chekov.greenie.muc.de>)
 id 1xeVQ4-000000003Jk-1JP8 for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 10:42:36 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=References:In-Reply-To:Subject:Cc:To:From:
 Message-Id:Date:Sender:Reply-To:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=XHR0HTQ7xcTG4gicuC0wW4JgZw7oIRtmDnzJaxpog5Y=; b=H
 El4miBr35GYN/6ithfK9Uaacx8NynbyCtUhNcwXQJlnleeFuENdsJWSZL1aqObzuIUqzsX90Dvuo6
 jOvGr6Y2NbFyB8AgijOwcsnqSW5k0SRIQHGTG0DMtI4l6nDaE3vR/PzSwlWjGpxIloFhuNrW7X9/6
 Odz4fFkS0CevPQvg=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=References:In-Reply-To:Subject:Cc:To:From:Message-Id:Date:Sender:Reply-To
 :MIME-Version:Content-Type:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=XHR0HTQ7xcTG4gicuC0wW4JgZw7oIRtmDnzJaxpog5Y=; b=lOC1TCzMzQBtkrGDqLbo9fKwuH
 m0TqWFpk28lsYxb4Jfkd3tguZ0ykbQEEVg7hufdSrbK97fhNsM6fxvyanPt/KRYVT+1F9u6Ma1k5e
 VnwHUBngL95GFwY5RNRLAUmvoT/R5wAUU0D0jwW2WKSvFGWqF3PnXjKlix2xu5huQ1NE=;
Received: from chekov.greenie.muc.de ([193.149.48.178])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xeVQ1-000000003OM-1DDE for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 10:42:36 +0000
Received: from chekov.greenie.muc.de (localhost [IPv6:0:0:0:0:0:0:0:1])
 by chekov.greenie.muc.de (8.18.2/8.18.1) with ESMTP id 6BIAgP96096959;
 Fri, 18 Dec 2026 11:42:25 +0100 (CET)
 (envelope-from gert@chekov.greenie.muc.de)
Received: (from gert@localhost)
 by chekov.greenie.muc.de (8.18.2/8.18.1/Submit) id 6BIAgPXj096958;
 Fri, 18 Dec 2026 11:42:25 +0100 (CET) (envelope-from gert)
Date: Fri, 18 Dec 2026 11:42:25 +0100 (CET)
Message-Id: <202612181042.6BIAgPXj096958@chekov.greenie.muc.de>
From: Gert Doering <gert@greenie.muc.de>
To: Robson Pereira <robsonapwork@gmail.com>
X-Patchwork-State: Accepted
In-Reply-To: <20261215221028.20848-1-gert@greenie.muc.de>
References: <20261215221028.20848-1-gert@greenie.muc.de>
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xeVQ1-000000003OM-1DDE
Subject: [Openvpn-devel] [PATCH applied] Re: options: let a later
 --crl-verify reset directory mode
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

Thanks for your patch.  Good find.

This is in the same category as the one from MaxF I just merged - it's
not a "security vulnerability" in the classical sense, but a config with
multiple clr-verify statements could lead to OpenVPN not doing what
the user expects, undermining their security intentions.  So treating
this as relevant enough to do 2.7 + 2.6 backports.

The actual change is way shorter than all the text around ;-)

Tested 2.6/2.7 via GHA builds.

Your patch has been applied to the master, release/2.7 and release/2.6
branch (security fix).

commit 992462beaa7acd739da6bc0d63b5c1426e56c0e1 (master)
commit 3976920a226bcd27a4d7bc0e6f5b60fc23ef3c60 (release/2.7)
commit a8ec2667547e9f80027c6bc1a15f51f7b8953205 (release/2.6)
Author: Robson Pereira
Date:   Tue Dec 15 23:10:22 2026 +0100

     options: let a later --crl-verify reset directory mode

     Signed-off-by: Robson Pereira <robsonapwork@gmail.com>
     Acked-by: Razvan Cojocaru <razvanc@mailbox.org>
     Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2439
     Message-Id: <20261215221028.20848-1-gert@greenie.muc.de>
     URL: https://www.mail-archive.com/openvpn-devel@lists.sourceforge.net/msg42735.html
     Signed-off-by: Gert Doering <gert@greenie.muc.de>


--
kind regards,

Gert Doering



_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
