Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 519B7606A32F
	for <openvpn-devel@archiver.kernel.org>; Sat, 19 Dec 2026 21:16:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=jllvUaJr;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=e85EoKSw;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=SrGEMup3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Cc:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:References:In-Reply-To:To:From:Message-Id:
	Date:Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=p/5fOvmXltlqubeeaKedePL7hqiyahblKjKjod4++JQ=; b=jllvUaJrxxLg8l
	IhaFJVywwQ4ph9818DtYP3l5kzzfZfTnenFTu1Xy+JToq9GmPibipbyvQHKtn1caPEBFNAUUpsClB
	10Z89nP+Axk3Ael8uZeOJKWclTaPIWKUBs9dSsOFbprVCC8cPzL3Xg/YkuBwF69W5LjB/Ze2izsyn
	wBg=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xf1nS-000000004Rr-21BP;
	Sat, 19 Dec 2026 21:16:54 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@chekov.greenie.muc.de>)
 id 1xf1nR-000000004Rg-2U8k for openvpn-devel@lists.sourceforge.net;
 Sat, 19 Dec 2026 21:16:53 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=References:In-Reply-To:Subject:Cc:To:From:
 Message-Id:Date:Sender:Reply-To:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=knhqrMBy8ZyL7qQ70hEEC01tEKLT6NQkYDKCweIddZQ=; b=e
 85EoKSwQYfh2ECE40WrMSpx5xZMe+UZ95V8WbZDZpCCOWic7MhZb0FZEMvql+aJEc4ODaFSlh1iCQ
 5ndr2Z7/6pZw793TkPCQ0D/8cZN1j+PwTagyOQq0iu4Bt96pCeZgHaoJ/ggz9V0/cOcHIkKOfTV3R
 9Es2lB2HRvuikCBk=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=References:In-Reply-To:Subject:Cc:To:From:Message-Id:Date:Sender:Reply-To
 :MIME-Version:Content-Type:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=knhqrMBy8ZyL7qQ70hEEC01tEKLT6NQkYDKCweIddZQ=; b=SrGEMup3hxnY5tnr1X9sFb6fam
 HPFziTimzJduhK2X+X0sx/ulm3FdsFTa1xWlo7N2COoLnVgfcE0gw3X6+4nCMgZjBN3FxsxnwspyS
 lp9OHGAQq++noQCEau83tWnUn5hBzELEOSoNlNWcPWAOjgmCujV38y3Lw2zFFUX5FuoI=;
Received: from chekov.greenie.muc.de ([193.149.48.178])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xf1nP-000000007Xk-3ikV for openvpn-devel@lists.sourceforge.net;
 Sat, 19 Dec 2026 21:16:53 +0000
Received: from chekov.greenie.muc.de (localhost [IPv6:0:0:0:0:0:0:0:1])
 by chekov.greenie.muc.de (8.18.2/8.18.1) with ESMTP id 6BJLGjJ8078424;
 Sat, 19 Dec 2026 22:16:45 +0100 (CET)
 (envelope-from gert@chekov.greenie.muc.de)
Received: (from gert@localhost)
 by chekov.greenie.muc.de (8.18.2/8.18.1/Submit) id 6BJLGiNs078423;
 Sat, 19 Dec 2026 22:16:44 +0100 (CET) (envelope-from gert)
Date: Sat, 19 Dec 2026 22:16:44 +0100 (CET)
Message-Id: <202612192116.6BJLGiNs078423@chekov.greenie.muc.de>
From: Gert Doering <gert@greenie.muc.de>
To: Razvan Cojocaru <razvanc@mailbox.org>
X-Patchwork-State: Accepted
In-Reply-To: <20261219125729.6273-1-gert@greenie.muc.de>
References: <20261219125729.6273-1-gert@greenie.muc.de>
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xf1nP-000000007Xk-3ikV
Subject: [Openvpn-devel] [PATCH applied] Re: options: warn if --hand-window
 is not larger than --tls-timeout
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
X-Spam-Status: No, score=-10.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Useful followup to the "do not crash on hand-window 0" patch :-)

Not sure we need this in 2.7 - should keep some of the improvements to
2.8...

Your patch has been applied to the master branch.

commit 4b8263ea800db7d09953aadc2b84792d2d1d7593
Author: Razvan Cojocaru
Date:   Sat Dec 19 13:57:24 2026 +0100

     options: warn if --hand-window is not larger than --tls-timeout

     Signed-off-by: Razvan Cojocaru <razvanc@mailbox.org>
     Acked-by: Arne Schwabe <arne-openvpn@rfc2549.org>
     Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2433
     Message-Id: <20261219125729.6273-1-gert@greenie.muc.de>
     URL: https://www.mail-archive.com/openvpn-devel@lists.sourceforge.net/msg42805.html
     Signed-off-by: Gert Doering <gert@greenie.muc.de>


--
kind regards,

Gert Doering



_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
