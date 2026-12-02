Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC455606A31A
	for <openvpn-devel@archiver.kernel.org>; Wed,  2 Dec 2026 11:06:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=KP1CGi2L;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=VdDhfSLF;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=m8t7U6Gm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Cc:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:References:In-Reply-To:To:From:Message-Id:
	Date:Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=DMsrIf3DzFQtNMTlDHXmEotZxGSCzlwiibUCCuVNCkE=; b=KP1CGi2L+TUpGM
	2InBMJr8+T9YaasfhXDyfOmXfbrpeUpChN+ytAlPNLRfAYR4A3TjPoYUoKo9HpKU9ct1zaupFrr1J
	4agnQg7G+Qv/oqFYJuWHFNIALB6Ex17qx783fnxBCpTbOxfImZhCj1szrC6qDOtgirQADjfVgioRU
	9aU=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xYiAc-0000000030m-3Bcs;
	Wed, 02 Dec 2026 11:06:42 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@chekov.greenie.muc.de>)
 id 1xYiAa-0000000030g-3ond for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 11:06:40 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=References:In-Reply-To:Subject:Cc:To:From:
 Message-Id:Date:Sender:Reply-To:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=70uUcklXolY2sEd6w2tIPXDqM3JWl9Y4fqr7r04FyXM=; b=V
 dDhfSLFq6NtvOx7sljm+FN1eoqB+5UrfqqIfb1JpI0ksnU+2GzLPisaHzMc1rwZiT2dt0hb3h12hA
 lsSPuL0z+9ryA+PDlYpPSNBqleIKT/mMztOVCUDG4o1opag0d5F5vWikY2/6eJSqGTdqcBTV/72bz
 VPj6zs+XMovhTAeM=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=References:In-Reply-To:Subject:Cc:To:From:Message-Id:Date:Sender:Reply-To
 :MIME-Version:Content-Type:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=70uUcklXolY2sEd6w2tIPXDqM3JWl9Y4fqr7r04FyXM=; b=m8t7U6GmC0z/JgkylE7v7tcv7H
 kTyIm5k2ze8dmILz3959fL89ffpF7olKdn4oQS3V/wlPl1zGoTAykZIujrzzOsRnd6XwuruvHfSqz
 COiTJphi2uFBvC2UaVEaAIB57v+/7JoWxWKgBwjvFFLMNW/nxZghUjBZ/LMHRippu6qU=;
Received: from chekov.greenie.muc.de ([193.149.48.178])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xYiAZ-000000004y3-0YlG for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 11:06:40 +0000
Received: from chekov.greenie.muc.de (localhost [IPv6:0:0:0:0:0:0:0:1])
 by chekov.greenie.muc.de (8.18.2/8.18.1) with ESMTP id 6B2B6Reh014926;
 Wed, 2 Dec 2026 12:06:27 +0100 (CET)
 (envelope-from gert@chekov.greenie.muc.de)
Received: (from gert@localhost)
 by chekov.greenie.muc.de (8.18.2/8.18.1/Submit) id 6B2B6R8I014925;
 Wed, 2 Dec 2026 12:06:27 +0100 (CET) (envelope-from gert)
Date: Wed, 2 Dec 2026 12:06:27 +0100 (CET)
Message-Id: <202612021106.6B2B6R8I014925@chekov.greenie.muc.de>
From: Gert Doering <gert@greenie.muc.de>
To: Heiko Hund <heiko@ist.eigentlich.net>
X-Patchwork-State: Accepted
In-Reply-To: <20261201142316.30318-1-gert@greenie.muc.de>
References: <20261201142316.30318-1-gert@greenie.muc.de>
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xYiAZ-000000004y3-0YlG
Subject: [Openvpn-devel] [PATCH applied] Re: dns: restrict dns var names and
 values in the updown runner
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

Again, thanks for hardening this unpriv/priv boundary further.  We tend
to trust OpenVPN in that scenario, but "it's running unprivileged", so
there's more attack angle here.

BB has tested this across all our platforms.  I have manually tested 2.7 on
Ubuntu and FreeBSD (--dns and --user nobody).

Your patch has been applied to the master and release/2.7 branch.

commit 87262fe749c61d28bbad4e6e65dba8c9bace4ef6 (master)
commit 9267417648ed18e2d17e6e237d71a7568eb08769 (release/2.7)
Author: Heiko Hund
Date:   Tue Dec 1 15:23:11 2026 +0100

     dns: restrict dns var names and values in the updown runner

     Signed-off-by: Heiko Hund <heiko@ist.eigentlich.net>
     Acked-by: Razvan Cojocaru <razvanc@mailbox.org>
     Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2349
     Message-Id: <20261201142316.30318-1-gert@greenie.muc.de>
     URL: https://www.mail-archive.com/openvpn-devel@lists.sourceforge.net/msg42317.html
     Signed-off-by: Gert Doering <gert@greenie.muc.de>


--
kind regards,

Gert Doering



_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
