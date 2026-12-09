Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84D3B606A32F
	for <openvpn-devel@archiver.kernel.org>; Wed,  9 Dec 2026 16:07:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=nWHOoOeC;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Os2mmsoL;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=gVkUaK6K
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Cc:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:References:In-Reply-To:To:From:Message-Id:
	Date:Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=0EAsd9yCe1xAZNl/fXnJ3T5/e4oqggeqGbjEmzewZi0=; b=nWHOoOeCEDtYWv
	DzUbm3HWRB9IGQaDIdCf0AAjGhzDGHlHcr6m6R8D4qjGVg0iNE2br61ZgEL9RHO66azqOsdEb21zg
	cPMZ2s5HOsUdw+VZd53K+7GiCIjouXfEzJSc1qTfEAKbbCY2OGHdG5n1UbXyc1I4Ojz5WtP3LuxAP
	qZc=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xbKCo-000000001wu-3tqo;
	Wed, 09 Dec 2026 16:07:46 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@chekov.greenie.muc.de>)
 id 1xbKCm-000000001wm-3LBZ for openvpn-devel@lists.sourceforge.net;
 Wed, 09 Dec 2026 16:07:44 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=References:In-Reply-To:Subject:Cc:To:From:
 Message-Id:Date:Sender:Reply-To:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=xK9/eFm3z2wMQusNuOmdmsUfr2S7f6nZVhk3WKfPPRc=; b=O
 s2mmsoLdiKzhcReBS7lqV63CK9Jex0GWX9mOmBZqRfw5vmVU2Saa8P1CGWHvWRiiUfMrPmYl1HEHo
 JWu+gGLzhAKn5YhZUflt323hL89/4UsSAeTbJp0zTVRGvcuqdRylazPjr7iXauGJCwFTULIy/OMAl
 uBs9sH++SGOEq3EA=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=References:In-Reply-To:Subject:Cc:To:From:Message-Id:Date:Sender:Reply-To
 :MIME-Version:Content-Type:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=xK9/eFm3z2wMQusNuOmdmsUfr2S7f6nZVhk3WKfPPRc=; b=gVkUaK6KYgFletlGXGYvh/qGcn
 dIGoQ0q+iC0ENDjFPSa1Ywg/Gz8egDpnmjvwbO7X1g7hGmlwU0kGll9cBcZ5gIvK8C+RKJPTY/qSe
 irFSGI6bMSVx1b99QQB6BpnB4wxS1v3PCy+rt4JNWYJJgSaa6LUOBNGKHJv85L0OCHxo=;
Received: from chekov.greenie.muc.de ([193.149.48.178])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xbKCk-000000008KB-3LEO for openvpn-devel@lists.sourceforge.net;
 Wed, 09 Dec 2026 16:07:44 +0000
Received: from chekov.greenie.muc.de (localhost [IPv6:0:0:0:0:0:0:0:1])
 by chekov.greenie.muc.de (8.18.2/8.18.1) with ESMTP id 6B9G7aMC000552;
 Wed, 9 Dec 2026 17:07:36 +0100 (CET)
 (envelope-from gert@chekov.greenie.muc.de)
Received: (from gert@localhost)
 by chekov.greenie.muc.de (8.18.2/8.18.1/Submit) id 6B9G7a71000551;
 Wed, 9 Dec 2026 17:07:36 +0100 (CET) (envelope-from gert)
Date: Wed, 9 Dec 2026 17:07:36 +0100 (CET)
Message-Id: <202612091607.6B9G7a71000551@chekov.greenie.muc.de>
From: Gert Doering <gert@greenie.muc.de>
To: Lev Stipakov <lev@openvpn.net>
X-Patchwork-State: Accepted
In-Reply-To: <20261207141640.10786-1-gert@greenie.muc.de>
References: <20261207141640.10786-1-gert@greenie.muc.de>
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xbKCk-000000008KB-3LEO
Subject: [Openvpn-devel] [PATCH applied] Re: probe: Answer probe requests on
 the server (P_CONTROL_V2)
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

Since this is "server side packet handling", I gave it a full t_server
test run (in addition to what BB already tests).  All green, good :-) -
though most of this is, of course, not really excercised yet.

Someone could busy himself and run tests that excercise the rate-limiter(s)
and verify that they do what they are paid for...  but generally it looks
reasonable, properly guarded (min(1,thing/20)) etc.

Your patch has been applied to the master branch.

commit 501744cdd20b45bd51910085484264ed6e113710
Author: Lev Stipakov
Date:   Mon Dec 7 15:16:34 2026 +0100

     probe: Answer probe requests on the server (P_CONTROL_V2)

     Signed-off-by: Lev Stipakov <lev@openvpn.net>
     Acked-by: Steffan Karger <steffan@karger.me>
     Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/1744
     Message-Id: <20261207141640.10786-1-gert@greenie.muc.de>
     URL: https://lore.kernel.org/openvpn-devel/20261207141640.10786-1-gert@greenie.muc.de
     Signed-off-by: Gert Doering <gert@greenie.muc.de>


--
kind regards,

Gert Doering



_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
