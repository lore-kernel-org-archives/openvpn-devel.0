Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45923606A31F
	for <openvpn-devel@archiver.kernel.org>; Sun,  6 Dec 2026 14:46:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=dOTF9bI8;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=dfuPv9gd;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=j9CmSx9S
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Cc:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:References:In-Reply-To:To:From:Message-Id:
	Date:Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=hyce5FdLoILMFpGEHfo0OvoCm3L2yEQtNwfKuNoz/eM=; b=dOTF9bI8+MYa9C
	v6QplcIFJodHx6JtTQr5lRUggr18WJQW7cXCZ2ZhF/13dusCzkhj/9clPJYGIAIoPV29iyuGfAQO0
	BaWJmqveBAI6h3Xkc73VbBY4A51QxnRQWGFZU9UOeQkKUbKwONpArhRgjjjJsiqhSclgVww2UGInd
	uiI=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xaDVk-000000006rE-3ffQ;
	Sun, 06 Dec 2026 14:46:44 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@chekov.greenie.muc.de>)
 id 1xaDVi-000000006r1-48Hg for openvpn-devel@lists.sourceforge.net;
 Sun, 06 Dec 2026 14:46:42 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=References:In-Reply-To:Subject:Cc:To:From:
 Message-Id:Date:Sender:Reply-To:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=piN15e2LejNQE2Jx7hO7aj7AJGIV1h8/TBTapCOfIrY=; b=d
 fuPv9gd7tffiLQtv8eVOm/RfbB0cvFYMcH8xxHmWYkOZKBbRQ7KZnOZoC5LonG0mxYh4MAhc5YaBl
 km9Se6GsU7k7WYvl90u2OSyxb1QoK3PuvZ4JA5we3kEFnAJxwnydVJ/tNmgOa8KU4d3J8mNNUXieQ
 J+AOBkpT95U25uhc=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=References:In-Reply-To:Subject:Cc:To:From:Message-Id:Date:Sender:Reply-To
 :MIME-Version:Content-Type:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=piN15e2LejNQE2Jx7hO7aj7AJGIV1h8/TBTapCOfIrY=; b=j9CmSx9SFJ+IkIsgYGOkIkCG0x
 MF2nJouxZArbbzUD82/atnQT7XWAc4rN06Yb+LedKl2JR1Aax+s/mwIs0VmV7WS8zpiRZ/Zx5Ta36
 MyojnrZlNvTf63RA4Lo2ef67lk1l3/c3yD1oNccVFY6ZqdDegCHwoO9gp8mPbjhHuJvk=;
Received: from chekov.greenie.muc.de ([193.149.48.178])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xaDVh-000000005Jm-1Szd for openvpn-devel@lists.sourceforge.net;
 Sun, 06 Dec 2026 14:46:42 +0000
Received: from chekov.greenie.muc.de (localhost [IPv6:0:0:0:0:0:0:0:1])
 by chekov.greenie.muc.de (8.18.2/8.18.1) with ESMTP id 6B6EkYqV019565;
 Sun, 6 Dec 2026 15:46:34 +0100 (CET)
 (envelope-from gert@chekov.greenie.muc.de)
Received: (from gert@localhost)
 by chekov.greenie.muc.de (8.18.2/8.18.1/Submit) id 6B6EkYhW019564;
 Sun, 6 Dec 2026 15:46:34 +0100 (CET) (envelope-from gert)
Date: Sun, 6 Dec 2026 15:46:34 +0100 (CET)
Message-Id: <202612061446.6B6EkYhW019564@chekov.greenie.muc.de>
From: Gert Doering <gert@greenie.muc.de>
To: Lev Stipakov <lev@openvpn.net>
X-Patchwork-State: Accepted
In-Reply-To: <20261204175538.690-1-gert@greenie.muc.de>
References: <20261204175538.690-1-gert@greenie.muc.de>
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xaDVh-000000005Jm-1Szd
Subject: [Openvpn-devel] [PATCH applied] Re: probe: Add probe request lookup
 and the probe-reply decision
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
X-Spam-Status: No, score=-9.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

BB says this doesn't break anything ;-) - Steffan likes it, and the
unit tests pass.  There isn't really anything yet that *uses* the new
code paths - but I see more patches in gerrit...

Your patch has been applied to the master branch.

commit dab088d8c93f3dd2b26a768717ed11864d79e409
Author: Lev Stipakov
Date:   Fri Dec 4 18:55:33 2026 +0100

     probe: Add probe request lookup and the probe-reply decision

     Signed-off-by: Lev Stipakov <lev@openvpn.net>
     Acked-by: Steffan Karger <steffan@karger.me>
     Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/1742
     Message-Id: <20261204175538.690-1-gert@greenie.muc.de>
     URL: https://www.mail-archive.com/openvpn-devel@lists.sourceforge.net/msg42480.html
     Signed-off-by: Gert Doering <gert@greenie.muc.de>


--
kind regards,

Gert Doering



_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
