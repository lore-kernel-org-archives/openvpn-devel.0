Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2998C606A31F
	for <openvpn-devel@archiver.kernel.org>; Sun,  6 Dec 2026 15:42:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=HpJHqGjS;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=ZGNAKRh3;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=k9U/n8W+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Cc:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:References:In-Reply-To:To:From:Message-Id:
	Date:Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=0bkCuspBbjzyWG8GA0qcRz1REy7f/0Ag/rfua/kV0Tk=; b=HpJHqGjSknO8NS
	WqGY9nYVLeIoKP3Ocih5YQD6GbRdasalOvvHXbt2ZaLH1UU5wbvG+ojo87ug0Jsh8FVVzpR5flkIP
	+xZ8m+E0tFIVp+9Hox/vSqpXAbJ9PCkpO6vVMDg0i+vlkvfOl3vdP7oXg7GohNIyqVhVZsLqACv/0
	1i8=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xaENn-000000004MR-0uAC;
	Sun, 06 Dec 2026 15:42:35 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@chekov.greenie.muc.de>)
 id 1xaENl-000000004ML-29o0 for openvpn-devel@lists.sourceforge.net;
 Sun, 06 Dec 2026 15:42:33 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=References:In-Reply-To:Subject:Cc:To:From:
 Message-Id:Date:Sender:Reply-To:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=gScsvGINRFlB1gLGX2nWWpqa7ynoF90hxpbva7v0mZU=; b=Z
 GNAKRh3H5GUTvoFfWpjMbWhvK60nZehCswRbFoatMbkmt06YXVmWe+URykfj56t1ENniAQBrHwS1x
 /NZ+kHW5tpoqhaCYbm5b2cTx1thOe/TYfTLBsLYHmL5LshSoTQEoTfmYjGJOPjEtWUXvNGlGKfNVU
 yq6vJ0TC+jaSb/6s=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=References:In-Reply-To:Subject:Cc:To:From:Message-Id:Date:Sender:Reply-To
 :MIME-Version:Content-Type:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=gScsvGINRFlB1gLGX2nWWpqa7ynoF90hxpbva7v0mZU=; b=k9U/n8W+a3l9dMWvIhbknYlsAk
 f1trp1VDsZxQIbB5dQW2qUhNzz8JRWM9E5oL/6c43bV3z5rMv75sRaY2mXie9PvEmY0IYjNcQeK7Q
 Jhu9blximit9RS/x9jhWx31iWkvBVCDhzIoEfoviTaffC74AEIaFV2/V60fYpE3AR2j0=;
Received: from chekov.greenie.muc.de ([193.149.48.178])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xaENk-000000008OE-0Zjr for openvpn-devel@lists.sourceforge.net;
 Sun, 06 Dec 2026 15:42:33 +0000
Received: from chekov.greenie.muc.de (localhost [IPv6:0:0:0:0:0:0:0:1])
 by chekov.greenie.muc.de (8.18.2/8.18.1) with ESMTP id 6B6FgPVp019273;
 Sun, 6 Dec 2026 16:42:25 +0100 (CET)
 (envelope-from gert@chekov.greenie.muc.de)
Received: (from gert@localhost)
 by chekov.greenie.muc.de (8.18.2/8.18.1/Submit) id 6B6FgPQL019272;
 Sun, 6 Dec 2026 16:42:25 +0100 (CET) (envelope-from gert)
Date: Sun, 6 Dec 2026 16:42:25 +0100 (CET)
Message-Id: <202612061542.6B6FgPQL019272@chekov.greenie.muc.de>
From: Gert Doering <gert@greenie.muc.de>
To: Antonio Quartulli <antonio@mandelbit.com>
X-Patchwork-State: Accepted
In-Reply-To: <20261203142630.1244-1-gert@greenie.muc.de>
References: <20261203142630.1244-1-gert@greenie.muc.de>
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xaENk-000000008OE-0Zjr
Subject: [Openvpn-devel] [PATCH applied] Re: dco_freebsd: close DCO fds when
 closing the tun device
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

Well spotted.  Finding my way around those 100s of `close_tun()`, all
alike, some shared across platforms, and some special snowflakes can
be really confusing (and looking at FreeBSD's, makes me itch to start
rewriting it immediately, because the way close_tun_generic(tt) shows
up twice is just... "why?").

But anyway, this is obviously more correct than what we had before,
avoiding a file descriptor leak on reconnects -> bug -> 2.7.  Tested
the backport on FreeBSD 14 with DCO, t_client is happy (= so clearing
out the interfaces works).

(side note: I might bring back the remove_interface(), as it's much
nicer than "call 'ifconfig destroy'"... but then I'll call it for 
all of FreeBSD's interfaces, from within tun.c :-) - and possibly for
other BSDs too)

((side note2: the new code does not clear tt->dco.ifname[0] anymore,
which *should* not make a difference...))

Your patch has been applied to the master and release/2.7 branch.

commit c601e77fd696b97b9d6c13d85ae739409ca6bdf9
Author: Antonio Quartulli
Date:   Thu Dec 3 15:26:24 2026 +0100

     dco_freebsd: close DCO fds when closing the tun device

     Signed-off-by: Antonio Quartulli <antonio@mandelbit.com>
     Acked-by: Razvan Cojocaru <razvanc@mailbox.org>
     Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/1897
     Message-Id: <20261203142630.1244-1-gert@greenie.muc.de>
     URL: https://www.mail-archive.com/openvpn-devel@lists.sourceforge.net/msg42417.html
     Signed-off-by: Gert Doering <gert@greenie.muc.de>


--
kind regards,

Gert Doering



_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
