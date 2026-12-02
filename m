Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A986606A31A
	for <openvpn-devel@archiver.kernel.org>; Wed,  2 Dec 2026 16:12:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=JGMbmT0A;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=BSvW3AVn;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=nDH4+Ekp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Cc:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:References:In-Reply-To:To:From:Message-Id:
	Date:Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=5eshEO3nuLF4BJD53Kqexltr0VBPw/WK8ZN4d2WmQ7U=; b=JGMbmT0ARXtksn
	BUQZDvbUbQUYBjb6I1REXexr8ltweqIlry5fTUUcrBFhtMst7qF4mMqiAKioG/AfnV5G/Rp1Sxe98
	GC2vaBERYbI23w0oMsPeNhUnnRKuCwwFop9uwy+xJWBvl175kLbMRHWiDumpdsN9p5BkLrQWgQekn
	r9Y=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xYmwI-000000003Ut-23MO;
	Wed, 02 Dec 2026 16:12:14 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@chekov.greenie.muc.de>)
 id 1xYmwH-000000003Un-39hh for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 16:12:13 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=References:In-Reply-To:Subject:Cc:To:From:
 Message-Id:Date:Sender:Reply-To:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=Iwf8RPyq9HmAT3AtGvjAfZITd+wNGo5LqRXdHv6fWWw=; b=B
 SvW3AVnw2HDluq1hiZ1jQygK1+1pcURasq14dpPhFnD8xvHRisb6DkuUyMcU+TO9v6xBOD8ronlMs
 nQ2udoGCsmSry9auaq6D8tXuyg76qFguNkxZ2bc3Js5ganVLn/Z9OAY1IhQwFD7J7i7AY4jBjAVzy
 m1CpGCu2Q531QadQ=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=References:In-Reply-To:Subject:Cc:To:From:Message-Id:Date:Sender:Reply-To
 :MIME-Version:Content-Type:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Iwf8RPyq9HmAT3AtGvjAfZITd+wNGo5LqRXdHv6fWWw=; b=nDH4+Ekpgz/OroCMw9qipmSgAh
 aVZQRDOJYXpkmQc+kowatY/WkdFZcon97asuKGMGhQsh0V9L/TXh0I32Z1LpUrMvN57bTB8rn71a3
 nh+Wo8Syi713DW7NpRkRWiUDls+SuiwE6QLgeTxRobbx9f5I08F6qPeVlqOYM9ZyzPxI=;
Received: from chekov.greenie.muc.de ([193.149.48.178])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xYmwG-00000000580-0IoD for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 16:12:13 +0000
Received: from chekov.greenie.muc.de (localhost [IPv6:0:0:0:0:0:0:0:1])
 by chekov.greenie.muc.de (8.18.2/8.18.1) with ESMTP id 6B2GC5HP025686;
 Wed, 2 Dec 2026 17:12:05 +0100 (CET)
 (envelope-from gert@chekov.greenie.muc.de)
Received: (from gert@localhost)
 by chekov.greenie.muc.de (8.18.2/8.18.1/Submit) id 6B2GC5dC025685;
 Wed, 2 Dec 2026 17:12:05 +0100 (CET) (envelope-from gert)
Date: Wed, 2 Dec 2026 17:12:05 +0100 (CET)
Message-Id: <202612021612.6B2GC5dC025685@chekov.greenie.muc.de>
From: Gert Doering <gert@greenie.muc.de>
To: Razvan Cojocaru <razvanc@mailbox.org>
X-Patchwork-State: Accepted
In-Reply-To: <20261202151624.21484-1-gert@greenie.muc.de>
References: <20261202151624.21484-1-gert@greenie.muc.de>
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xYmwG-00000000580-0IoD
Subject: [Openvpn-devel] [PATCH applied] Re: forward: drop datagrams from an
 unspecified source address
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

.. and here comes the 2.6 version of that patch... (d8da832e in master).

This looks very different, but this is just because the "multisocket"
patchset in 2.7+ changed all "the socket" to be "one in an array"... 
the gist is the same.

Your patch has been applied to the release/2.6 branch.

commit 8810a9d36cf238788aad11917a2a05ed7a06661e
Author: Razvan Cojocaru
Date:   Wed Dec 2 16:16:18 2026 +0100

     forward: drop datagrams from an unspecified source address

     Signed-off-by: Razvan Cojocaru <razvanc@mailbox.org>
     Acked-by: Ralf Lici <ralf@mandelbit.com>
     Gerrit URL: https://gerrit.openvpn.net/c/openvpn-private/+/2387
     Message-Id: <20261202151624.21484-1-gert@greenie.muc.de>
     URL: https://www.mail-archive.com/openvpn-devel@lists.sourceforge.net/msg42368.html
     Signed-off-by: Gert Doering <gert@greenie.muc.de>


--
kind regards,

Gert Doering



_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
