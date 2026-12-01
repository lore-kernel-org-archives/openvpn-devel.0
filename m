Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA132606A31A
	for <openvpn-devel@archiver.kernel.org>; Tue,  1 Dec 2026 21:01:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=lut35Klu;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=VGnG6wMM;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=U/PKlAjM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Cc:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:References:In-Reply-To:To:From:Message-Id:
	Date:Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=2WH7gZJoB5TsZAKoukaH/uvur2q1EtLAOMNXsBMfsz0=; b=lut35KluKgmRiG
	zey+3jrXPnNfLYpgGBsqgidlFxXmsIu+e1dnKUd5gMfAa7yvYbkzsU87oKdG8XZSivkA2X32Osi01
	q0IKTSIBtqq0I3RBLFHhmHoN9P4ugFGvoCwzgbUSnu5wY09pSIihRvY0EDA65URQkRfpV5k+srvOR
	vVw=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xYUyO-000000001Jt-3gCd;
	Tue, 01 Dec 2026 21:01:12 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@chekov.greenie.muc.de>)
 id 1xYUyN-000000001Jf-1YXl for openvpn-devel@lists.sourceforge.net;
 Tue, 01 Dec 2026 21:01:11 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=References:In-Reply-To:Subject:Cc:To:From:
 Message-Id:Date:Sender:Reply-To:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=9gSI18SyMKyKH+VO+NFkM3AtXR4uRRcjiXlXc2e9djw=; b=V
 GnG6wMMU8JTbL2AyPR7OkVU7kPUmjGIrn17l5oe6eVkPoebmXn8KcwEuWvYM5DT5iWj8RsPHqpim0
 +MZxqy3ZIFFPzFJDD3V50RCtkCgZZ4MD4Rss4qVKNJedOV7oTyEQE90ZMTXGx+VVw6KUp71pE774d
 AJ0T7TH7IDTbKHYs=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=References:In-Reply-To:Subject:Cc:To:From:Message-Id:Date:Sender:Reply-To
 :MIME-Version:Content-Type:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=9gSI18SyMKyKH+VO+NFkM3AtXR4uRRcjiXlXc2e9djw=; b=U/PKlAjMzYdNYcA6JI5WFqJAzs
 4QUxjgU4Zx1nJHoOFsYtF6oLwjts2VLWp7Ez/3R3LxR8RNgPEO/uzBn7twXVQK6TXuymB6iGhJlXv
 KV5Kp4sOoiFHx9wVK1a+IosfihKTf4XCSZnQ8JuHqG/WVyeuzI/A/uR2EuB0ug4I4n00=;
Received: from chekov.greenie.muc.de ([193.149.48.178])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xYUyL-000000003kR-3fCN for openvpn-devel@lists.sourceforge.net;
 Tue, 01 Dec 2026 21:01:11 +0000
Received: from chekov.greenie.muc.de (localhost [IPv6:0:0:0:0:0:0:0:1])
 by chekov.greenie.muc.de (8.18.2/8.18.1) with ESMTP id 6B1L12R7078040;
 Tue, 1 Dec 2026 22:01:02 +0100 (CET)
 (envelope-from gert@chekov.greenie.muc.de)
Received: (from gert@localhost)
 by chekov.greenie.muc.de (8.18.2/8.18.1/Submit) id 6B1L12Fg078039;
 Tue, 1 Dec 2026 22:01:02 +0100 (CET) (envelope-from gert)
Date: Tue, 1 Dec 2026 22:01:02 +0100 (CET)
Message-Id: <202612012101.6B1L12Fg078039@chekov.greenie.muc.de>
From: Gert Doering <gert@greenie.muc.de>
To: Max Fillinger <max@max-fillinger.net>
X-Patchwork-State: Accepted
In-Reply-To: <20261201161712.9829-1-gert@greenie.muc.de>
References: <20261201161712.9829-1-gert@greenie.muc.de>
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xYUyL-000000003kR-3fCN
Subject: [Openvpn-devel] [PATCH applied] Re: Reject certificates with too
 large serial numbers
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

For the sake of the list archives: this was reported as a security issue
by Arturs Parker and Jim Biniyaz, ResilientX Security, and worked-on
in the private gerrit instance ("embargo").  We've changed our workflow
to pre-publish "not super critical" security issues, to get the full
benefits of "buildbot tests all this", "proper review platform" and
"transparent process with future commit on the list before merge".

.. this said, if you run mbedtls-compiled OpenVPN installations, please
patch, or upgrade to 2.7.10 tomorrow...

Test compiled 2.7 and 2.6 backport via GHA.

Your patch has been applied to the master, release/2.7 and release/2.6
branches.

commit e7e066d90037672a795792aa62ab0684d4f1e917 (master)
commit a69691ff755747361b15fed60b0c7ddc10ddcfe2 (release/2.7)
commit a384115456c190ec7c7ec5cdfae1624d6d196f31 (release/2.6)
Author: Max Fillinger
Date:   Tue Dec 1 17:17:07 2026 +0100

     Reject certificates with too large serial numbers

     Signed-off-by: Max Fillinger <max@max-fillinger.net>
     Acked-by: Steffan Karger <steffan@karger.me>
     Gerrit URL: https://gerrit.openvpn.net/c/openvpn-private/+/2325
     Message-Id: <20261201161712.9829-1-gert@greenie.muc.de>
     URL: https://www.mail-archive.com/openvpn-devel@lists.sourceforge.net/msg42304.html
     Signed-off-by: Gert Doering <gert@greenie.muc.de>


--
kind regards,

Gert Doering



_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
