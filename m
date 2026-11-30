Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 583FF606A31C
	for <openvpn-devel@archiver.kernel.org>; Mon, 30 Nov 2026 11:17:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=MM6phpHH;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=O7xkqBye;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=gEO31Qxm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Cc:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:References:In-Reply-To:To:From:Message-Id:
	Date:Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=nCDd+W2lHnbTfavv57jVFpzXsl0xcn7Nph2HFHFakXQ=; b=MM6phpHHji0s/W
	azvHh4EXR0XAYgZ3XmC3A2N8UwsknZWUCwhljpuICB4AYHAFJLmY+Th6HXM5z8Fme55TJXoRhH7V7
	k83BRgYr6zWQffcmE+MGrgbuVTQNOKnjECXSSXbRwXpdNf367aZF5gs5gy1ob5XNqrDo88qzAqSUo
	8pE=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xXzNa-000000006Yz-0eav;
	Mon, 30 Nov 2026 11:17:06 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@chekov.greenie.muc.de>)
 id 1xXzNY-000000006Ys-2ufX for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 11:17:04 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=References:In-Reply-To:Subject:Cc:To:From:
 Message-Id:Date:Sender:Reply-To:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=5RyOoKPUQkTkTNsHuKr6QbnUL3kveRCehgeUvWbK8iY=; b=O
 7xkqByeOIR9AdPhYeuoU/82L+MsH3RA81bCnwQUaNAx8QrwTRrZlmDHdIoLFFlmkXVvkRSuSa06Fg
 FVfxw/Wc0RGYPS0uoxrdMB3LjFnm43RMdMCmGGnmx4V/lydXaYU6m9FwT8Wy+EsheL/LHXt9d8Jpf
 0/jvJbT+ZgCJapx4=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=References:In-Reply-To:Subject:Cc:To:From:Message-Id:Date:Sender:Reply-To
 :MIME-Version:Content-Type:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=5RyOoKPUQkTkTNsHuKr6QbnUL3kveRCehgeUvWbK8iY=; b=gEO31QxmciV1ct0Y+Ib90zwEQN
 MjFeP9cyhl6ayTjic1DPBLJkeThZT4ifadP5F4eqHZXiSYAoOfc8TTHEGsaZKApSFzbTWyI7Vdi+9
 iSrSnppsX9P0khjN9TNzFf6YNX4nm1LKDYgG5yM7jiT6oorMby2ww3nIj4Vv3FK3o+ug=;
Received: from chekov.greenie.muc.de ([193.149.48.178])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xXzNW-000000003Tl-1Avr for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 11:17:04 +0000
Received: from chekov.greenie.muc.de (localhost [IPv6:0:0:0:0:0:0:0:1])
 by chekov.greenie.muc.de (8.18.2/8.18.1) with ESMTP id 6AUBGtUE012605;
 Mon, 30 Nov 2026 12:16:55 +0100 (CET)
 (envelope-from gert@chekov.greenie.muc.de)
Received: (from gert@localhost)
 by chekov.greenie.muc.de (8.18.2/8.18.1/Submit) id 6AUBGtDI012604;
 Mon, 30 Nov 2026 12:16:55 +0100 (CET) (envelope-from gert)
Date: Mon, 30 Nov 2026 12:16:55 +0100 (CET)
Message-Id: <202611301116.6AUBGtDI012604@chekov.greenie.muc.de>
From: Gert Doering <gert@greenie.muc.de>
To: Antonio Quartulli <antonio@mandelbit.com>
X-Patchwork-State: Accepted
In-Reply-To: <20261119130832.20797-1-gert@greenie.muc.de>
References: <20261119130832.20797-1-gert@greenie.muc.de>
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xXzNW-000000003Tl-1Avr
Subject: [Openvpn-devel] [PATCH applied] Re: dco: don't access tls_multi in
 dco_get_peer_stats() during a restart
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

Yeah, interesting find, and clear bug at that.  I tried to reproduce
the issue fixed by gerrit#2201, and all I got was

  2026-11-30 12:04:34 Assertion failed at dco_freebsd.c:910 (c->c2.tls_multi)

.. which this one fixes, so 2201 next... :-)

I have tested master + release/2.7 on FreeBSD, which reproduces even 
without --persist-tun.  I have not actually tested this on Linux or
Windows, but the cause & fix are the same.

Your patch has been applied to the master and release/2.7 branch (bugfix).

commit 0285bec5a0956f41559ba5434d0baf91d6975db9 (master)
commit ed3e9df9f5b31be28bf2f50d3ee6c12996629d1b (release/2.7)
Author: Antonio Quartulli
Date:   Thu Nov 19 14:08:26 2026 +0100

     dco: don't access tls_multi in dco_get_peer_stats() during a restart

     Signed-off-by: Antonio Quartulli <antonio@mandelbit.com>
     Acked-by: Lev Stipakov <lstipakov@gmail.com>
     Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2204
     Message-Id: <20261119130832.20797-1-gert@greenie.muc.de>
     URL: https://www.mail-archive.com/openvpn-devel@lists.sourceforge.net/msg41681.html
     Signed-off-by: Gert Doering <gert@greenie.muc.de>


--
kind regards,

Gert Doering



_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
