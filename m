Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 920DB606A31F
	for <openvpn-devel@archiver.kernel.org>; Mon, 28 Dec 2026 19:51:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=lUNmgr6Z;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=MiTLEkFv;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=J3NgBhb7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Cc:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:References:In-Reply-To:To:From:Message-Id:
	Date:Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=TvQ8aHaNIjwukqezfgWghQzfnDnXx1ClJ+7iXXxiDh4=; b=lUNmgr6Zu5XPQc
	iJsFqIjrEd6FV7ed+HMhDoh83PIkcOp2COaRbWm9KCsm9pHomgCWpDOQmJxFuyALE/V8ItownKzCk
	zKQvvAcB1H8iG+zWiRvsNZcujgMAfQ8iThgfnW0E1P4BCOR8V8yCzph+K7XHs9NUx4NwsHtL2B52y
	/Ag=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xiGl4-000000007pP-1Bsa;
	Mon, 28 Dec 2026 19:51:50 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@chekov.greenie.muc.de>)
 id 1xiGl2-000000007pJ-1tRs for openvpn-devel@lists.sourceforge.net;
 Mon, 28 Dec 2026 19:51:48 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=References:In-Reply-To:Subject:Cc:To:From:
 Message-Id:Date:Sender:Reply-To:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=diWE0xjvHgWIa4H9N0glPAWVhrcfCGJnUOKex+1VS5M=; b=M
 iTLEkFv7S3FD397UNk7sV8r/JUEDnNAXMNRdVoA5ZEqFW6N6m2d80TrZZ4jUOU6Yq1oe/RUARZWoh
 udPGZF3Buexn46iuK9Gz+cWKPkwBO/8U/cjqha7oUUtL4bPmfykOmH5cDTy9HBZzMmxyXVn8CUxc9
 6f0M4dAoS3V7VPZg=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=References:In-Reply-To:Subject:Cc:To:From:Message-Id:Date:Sender:Reply-To
 :MIME-Version:Content-Type:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=diWE0xjvHgWIa4H9N0glPAWVhrcfCGJnUOKex+1VS5M=; b=J3NgBhb7fPW5FqVdlwkJDPdOfW
 lwLxBtN034/sKojLdvJ2Rsx+ygTPzThu+s4Y77qEi2+Lu0rpUMSvQEaxj+vMy5JShd/NKEC6mQa98
 t6N2JY/16aNnTu2UFBrib/whUrgdspC3HSqRK6rlXhhn3rH4KF6yZbBLRQ2MIc8cahx4=;
Received: from chekov.greenie.muc.de ([193.149.48.178])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xiGl0-000000002oP-1o6m for openvpn-devel@lists.sourceforge.net;
 Mon, 28 Dec 2026 19:51:48 +0000
Received: from chekov.greenie.muc.de (localhost [IPv6:0:0:0:0:0:0:0:1])
 by chekov.greenie.muc.de (8.18.2/8.18.1) with ESMTP id 6BSJpd7K048454;
 Mon, 28 Dec 2026 20:51:39 +0100 (CET)
 (envelope-from gert@chekov.greenie.muc.de)
Received: (from gert@localhost)
 by chekov.greenie.muc.de (8.18.2/8.18.1/Submit) id 6BSJpdgS048453;
 Mon, 28 Dec 2026 20:51:39 +0100 (CET) (envelope-from gert)
Date: Mon, 28 Dec 2026 20:51:39 +0100 (CET)
Message-Id: <202612281951.6BSJpdgS048453@chekov.greenie.muc.de>
From: Gert Doering <gert@greenie.muc.de>
To: Lev Stipakov <lev@openvpn.net>
X-Patchwork-State: Accepted
In-Reply-To: <20261223122941.6316-1-gert@greenie.muc.de>
References: <20261223122941.6316-1-gert@greenie.muc.de>
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xiGl0-000000002oP-1o6m
Subject: [Openvpn-devel] [PATCH applied] Re: probe: Add --server-probe to
 order client remotes by probe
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
X-Spam-Status: No, score=-9.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Up to v44, that might be a new record ;-)

I tried to test this, by giving the openvpn client a config with 4 remotes
+ --server-probe - but of course none of my servers know how to handle this,
so I got

2026-12-28 20:35:31 us=228858 server-probe: conn-test-server.openvpn.org:51194 did not answer
2026-12-28 20:35:31 us=228888 server-probe: conn-test-server.openvpn.org:51194 did not answer
2026-12-28 20:35:31 us=228897 server-probe: ubuntu2004.ov.greenie.net:51194 did not answer
2026-12-28 20:35:31 us=228906 server-probe: ubuntu2004.ov.greenie.net:51194 did not answer
2026-12-28 20:35:31 us=228916 server-probe: 0 of 4 probed remote(s) answered; keeping the configured order

which is "almost" good (it forgot to tell me whether it tried v4 or v6
for the "no answer" part) - and the expected result.  @Lev, can you please
add IP protocol version used there (and/or the actual IPv4/IPv6 address,
which might or might not be what you expect to see, if DNS loadbalancing,
DNS64, or just DNS malfunction comes into play)?

Also, dual-stack servers with "proto udp" seem to be probed on "just
one address", not "all of them".  I guess this comes in a later patch?

The code currenly says

+        /* the first address, as getaddrinfo() ordered them */

so, let's see...

tcpdump -tt also confirms the packet spacing (~5.1ms).  Nice.

Your patch has been applied to the master branch.

commit 0271d43bac8ddcac9a3fdf0c58350122250bdbcb
Author: Lev Stipakov
Date:   Wed Dec 23 13:29:35 2026 +0100

     probe: Add --server-probe to order client remotes by probe

     Signed-off-by: Lev Stipakov <lev@openvpn.net>
     Acked-by: Steffan Karger <steffan@karger.me>
     Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/1747
     Message-Id: <20261223122941.6316-1-gert@greenie.muc.de>
     URL: https://www.mail-archive.com/openvpn-devel@lists.sourceforge.net/msg42900.html
     Signed-off-by: Gert Doering <gert@greenie.muc.de>


--
kind regards,

Gert Doering



_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
