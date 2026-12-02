Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D772606A6A6
	for <openvpn-devel@archiver.kernel.org>; Wed,  2 Dec 2026 08:47:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=j2YLc9XJ;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=LDy8beRP;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=aCec/rWk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Cc:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:References:In-Reply-To:To:From:Message-Id:
	Date:Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=EHyenvPzgIqugm1irHuUXxzRBqRgq+5KJNk960PTOsc=; b=j2YLc9XJyZc3ok
	P9wbWSDbhM9IUzPyevg4LaY+TTTr6ulITwh18EzE5VAv398mkG2+HFEceT3w30m/56MVcpgHu1vbG
	p/h110+Nsd1pGp8XQZJkRgRgj+RffQOHJdA/ZxkTYSbeG4DEvnBYxEfwd4EBzmvNrTW43ARSs4hyl
	JKU=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xYg0D-000000001Os-4BXM;
	Wed, 02 Dec 2026 08:47:50 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@chekov.greenie.muc.de>)
 id 1xYg0C-000000001Ok-2Grf for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 08:47:48 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=References:In-Reply-To:Subject:Cc:To:From:
 Message-Id:Date:Sender:Reply-To:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=7Q10dn3nH0uqt43Ts7MHh3xlcUhlnUKFjhTfpuf2BlY=; b=L
 Dy8beRPhWQ3AWYxPbztUShz5nQEsCgpklO1vX+PloF1VMGhDdAPtrpzYkYmLe+TCSGJ38AmYvcka7
 RZZ1kBm4Eh7lAAxRCIUbs1U5TSmtIoZjihHT0jxfVqlNhPRRsiJs1O8IyRwz7VhrMwgW9MrsLRIbm
 ezZBoDIsXWK0VzHc=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=References:In-Reply-To:Subject:Cc:To:From:Message-Id:Date:Sender:Reply-To
 :MIME-Version:Content-Type:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=7Q10dn3nH0uqt43Ts7MHh3xlcUhlnUKFjhTfpuf2BlY=; b=aCec/rWk2Wk0wEF7NLdKLDmnup
 Qvrbt2PoOV7ejjzjmUCs6OZP+PST7I6Y3d+ibOV7d96lntrOoYhUUbe5E/3hfaIwrfhRg7d04hKt7
 opWNl8im3vj77nk4vv07NmVftrc6efyKTJlJnCCmQSRXNHUKczGC/7laYcYzHFGPM6nA=;
Received: from chekov.greenie.muc.de ([193.149.48.178])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xYg0A-000000001Qn-1WET for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 08:47:48 +0000
Received: from chekov.greenie.muc.de (localhost [IPv6:0:0:0:0:0:0:0:1])
 by chekov.greenie.muc.de (8.18.2/8.18.1) with ESMTP id 6B28lVQP010249;
 Wed, 2 Dec 2026 09:47:31 +0100 (CET)
 (envelope-from gert@chekov.greenie.muc.de)
Received: (from gert@localhost)
 by chekov.greenie.muc.de (8.18.2/8.18.1/Submit) id 6B28lV2U010248;
 Wed, 2 Dec 2026 09:47:31 +0100 (CET) (envelope-from gert)
Date: Wed, 2 Dec 2026 09:47:31 +0100 (CET)
Message-Id: <202612020847.6B28lV2U010248@chekov.greenie.muc.de>
From: Gert Doering <gert@greenie.muc.de>
To: Frank Lichtenheld <frank@lichtenheld.com>
X-Patchwork-State: Accepted
In-Reply-To: <20261201203811.4743-1-gert@greenie.muc.de>
References: <20261201203811.4743-1-gert@greenie.muc.de>
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xYg0A-000000001Qn-1WET
Subject: [Openvpn-devel] [PATCH applied] Re: tapctl: Fix sign conversion
 warnings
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

Working on the #pragma flood is good, needing all those (DWORD) casts
is slightly annoying indeed.  But I guess if we make dwResult an LSTATUS,
the other half of the code gets the casts...

Since it's unclear whether the bug found can actually happen in practice,
and the patch won't fit 2.7 "as is" (#pragma) I've decided to just apply
it to master, for now.  If you disagree, let me know.

Your patch has been applied to the master branch.

commit 44330a0090423260695fac444b35fc7791a8d210
Author: Frank Lichtenheld
Date:   Tue Dec 1 21:38:06 2026 +0100

     tapctl: Fix sign conversion warnings

     Signed-off-by: Frank Lichtenheld <frank@lichtenheld.com>
     Acked-by: Razvan Cojocaru <razvanc@mailbox.org>
     Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2381
     Message-Id: <20261201203811.4743-1-gert@greenie.muc.de>
     URL: https://www.mail-archive.com/openvpn-devel@lists.sourceforge.net/msg42324.html
     Signed-off-by: Gert Doering <gert@greenie.muc.de>


--
kind regards,

Gert Doering



_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
