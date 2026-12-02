Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A54AB606A31A
	for <openvpn-devel@archiver.kernel.org>; Wed,  2 Dec 2026 11:38:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=kP+JTrzX;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=jgdxX6k0;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=PfQZAtAd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Cc:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:References:In-Reply-To:To:From:Message-Id:
	Date:Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=58rn3wA0DW7Y/1GrdSxilKaKgUeAOrUgix6ZSmZx7pI=; b=kP+JTrzXBfIGLY
	ND1w2DV8m1g7kjtRkHBWbttyZATO84oqvCpVOv9RWv3V2k8qo2IDmbReC/yZX9L1K5N68/1XxUSyH
	NHCAfsntwvAC9q67zc6dfTFze/7Oq/5nfLvkXC+b4y9MR+b3wfMc9tynjogEVunohCFRos/KZ/0aM
	sw8=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xYif3-000000002tO-3NSN;
	Wed, 02 Dec 2026 11:38:09 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@chekov.greenie.muc.de>)
 id 1xYif2-000000002t6-01LZ for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 11:38:08 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=References:In-Reply-To:Subject:Cc:To:From:
 Message-Id:Date:Sender:Reply-To:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=V9QxqgVdukDeUFmJREFAUDxwQx4jlNDdkwk1Jc0CGZ8=; b=j
 gdxX6k0GuL4N+bFaP0qNW4Mff3ZfJrM+l0wXxsLi1tFubcItl487a557uOEoUE+ygeSBnI/sosws5
 6OWuw+8Hkub5A6h3oSWUE8nJLBYr4hXaNdfFoK26xI6v2XCq9ND3f+IvPqGc/XjNqblFoaTWwueCU
 /7cI25t/jm/SnSAk=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=References:In-Reply-To:Subject:Cc:To:From:Message-Id:Date:Sender:Reply-To
 :MIME-Version:Content-Type:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=V9QxqgVdukDeUFmJREFAUDxwQx4jlNDdkwk1Jc0CGZ8=; b=PfQZAtAd2L8dqyaZPnC8Ve3FVW
 EZbcq/DplRixGvxv7iIGeT43WNzX46Kt6OB8DUhqGb353m/PEUTELKd9HqyGfD5YjQZUSXF8K5nfG
 OfjKJq+PqFPDy3jNSKjCBJqsuGnuG67bEg2LQ7jG2rpCcJWqmPGF5NxOY56L+/phVSSw=;
Received: from chekov.greenie.muc.de ([193.149.48.178])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xYiez-000000008Lq-0F2H for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 11:38:07 +0000
Received: from chekov.greenie.muc.de (localhost [IPv6:0:0:0:0:0:0:0:1])
 by chekov.greenie.muc.de (8.18.2/8.18.1) with ESMTP id 6B2Bbw0N016069;
 Wed, 2 Dec 2026 12:37:58 +0100 (CET)
 (envelope-from gert@chekov.greenie.muc.de)
Received: (from gert@localhost)
 by chekov.greenie.muc.de (8.18.2/8.18.1/Submit) id 6B2Bbw91016068;
 Wed, 2 Dec 2026 12:37:58 +0100 (CET) (envelope-from gert)
Date: Wed, 2 Dec 2026 12:37:58 +0100 (CET)
Message-Id: <202612021137.6B2Bbw91016068@chekov.greenie.muc.de>
From: Gert Doering <gert@greenie.muc.de>
To: Razvan Cojocaru <razvanc@mailbox.org>
X-Patchwork-State: Accepted
In-Reply-To: <20261201142809.30808-1-gert@greenie.muc.de>
References: <20261201142809.30808-1-gert@greenie.muc.de>
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xYiez-000000008Lq-0F2H
Subject: [Openvpn-devel] [PATCH applied] Re: multi: don't let compression
 corrupt queued broadcast packets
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

As discussed on IRC and Gerrit, this isn't so easy to trigger - you need
a setup that is using compression, *and* it can not be "comp-lzo", but
one of the other variants (lz4, stub[-v1]), *and* then you need 2+ clients,
sending multicast pings from the server ("ping -I tun2 224.0.0.1") because
tun mode does not have broadcast handling at all...  but if you have all
that, packets indeed arrive damaged on the client, and tcpdump shows:

   11:57:46.681645 IP15 (invalid)

- with the patch, nice and shiny.  The BSDs even reply, so you can
see the success right away

$ ping -I tun2 224.0.0.1
PING 224.0.0.1 (224.0.0.1) from 10.204.3.1 tun2: 56(84) bytes of data.
64 bytes from 10.204.3.2: icmp_seq=1 ttl=64 time=0.596 ms
64 bytes from 10.204.3.10: icmp_seq=1 ttl=64 time=6.32 ms

I have not tested TAP, but stare-at-code confirms that TAP mode does
multicast *and* broadcast, and since the subsequent packet handling
all goes via multi_bcast() (for both types), I'm reasonably sure that
the problem & fix apply to both.

I have not dug into the intricacies of mbuf_alloc_buf() and so forth,
but it looks like properly refcounted and such...

Your patch has been applied to the master and release/2.7 branch
(bugfix!).  I'm not backporting to 2.6, 2.5, and earlier...

commit 83fb30bb7cb1bb10292695877485a9be679e7870 (master)
commit 7ff88ba735d4777feef1915af2c4d52597feaffb (release/2.7)
Author: Razvan Cojocaru
Date:   Tue Dec 1 15:28:04 2026 +0100

     multi: don't let compression corrupt queued broadcast packets

     Signed-off-by: Razvan Cojocaru <razvanc@mailbox.org>
     Acked-by: Antonio Quartulli <antonio@mandelbit.com>
     Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2377
     Message-Id: <20261201142809.30808-1-gert@greenie.muc.de>
     URL: https://www.mail-archive.com/openvpn-devel@lists.sourceforge.net/msg42300.html
     Signed-off-by: Gert Doering <gert@greenie.muc.de>


--
kind regards,

Gert Doering



_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
