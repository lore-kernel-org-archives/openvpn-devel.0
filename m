Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E277B606A327
	for <openvpn-devel@archiver.kernel.org>; Mon, 30 Nov 2026 10:46:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=kPpWJ1RE;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=kj+koMK/;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=B7xrV9rk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Cc:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:References:In-Reply-To:To:From:Message-Id:
	Date:Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=4sC7yqrXLt+fr+e78P8Di25aKeExiJ7V3LZ0EIoXd9g=; b=kPpWJ1REscrkhv
	6RorkSJ9tcbNsd6Bb7ZCZoyZ3i+wog+0bn9QulXQ9dvRxRIy1sQsfj4fiB8QbQr+zkMvzN0ehnp/V
	WXdDyrhN1skgPOhHtAjJfKbUgghhpQDM+Yi2gHaBKn0ncekx5Zi+y2s2ok2/UmUngNWrgdwXQc7hf
	1B0=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xXytc-000000008Cl-1LaQ;
	Mon, 30 Nov 2026 10:46:08 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@chekov.greenie.muc.de>)
 id 1xXyta-000000008Cf-2DkM for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 10:46:06 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=References:In-Reply-To:Subject:Cc:To:From:
 Message-Id:Date:Sender:Reply-To:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=8r6ocbHYXt+KdHPZdoQnDOJ1uK9XCO8vo8mgFBUPsvg=; b=k
 j+koMK/TzKElauP+24YoanDrBwLfXLAGJnX245jToXBKfDC6p3EHy3lwDtph5jzhI3kS5o4IRqGsT
 DskBOTKbok8dQcI2uWgnF5NckdZNk0N/LwXrTz4buv4dUPbuRz52Q1zG/RzqfyS0TtqS2ukH0zB1N
 EBxWJXvw08NZBYNE=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=References:In-Reply-To:Subject:Cc:To:From:Message-Id:Date:Sender:Reply-To
 :MIME-Version:Content-Type:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=8r6ocbHYXt+KdHPZdoQnDOJ1uK9XCO8vo8mgFBUPsvg=; b=B7xrV9rkoybhvBX/ym6Wnxiq66
 ZHmIeedDVxbM1O2HdMLXb3PSaVcE0c16jp99Sx5W9VFx1i6Wes89Qczzbrz5RRln65Ofvs/IW/WzB
 DuOg8p49zupKjcHRXwGviIpyeYnod7LGfVSeL2Nc7XHKIT+V6aCohr/rxs0VscWN2C2A=;
Received: from chekov.greenie.muc.de ([193.149.48.178])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xXytY-000000002Xc-27JC for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 10:46:06 +0000
Received: from chekov.greenie.muc.de (localhost [IPv6:0:0:0:0:0:0:0:1])
 by chekov.greenie.muc.de (8.18.2/8.18.1) with ESMTP id 6AUAjv4E011457;
 Mon, 30 Nov 2026 11:45:57 +0100 (CET)
 (envelope-from gert@chekov.greenie.muc.de)
Received: (from gert@localhost)
 by chekov.greenie.muc.de (8.18.2/8.18.1/Submit) id 6AUAjv2A011456;
 Mon, 30 Nov 2026 11:45:57 +0100 (CET) (envelope-from gert)
Date: Mon, 30 Nov 2026 11:45:57 +0100 (CET)
Message-Id: <202611301045.6AUAjv2A011456@chekov.greenie.muc.de>
From: Gert Doering <gert@greenie.muc.de>
To: Razvan Cojocaru <razvanc@mailbox.org>
X-Patchwork-State: Accepted
In-Reply-To: <20261129171625.15648-1-gert@greenie.muc.de>
References: <20261129171625.15648-1-gert@greenie.muc.de>
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xXytY-000000002Xc-27JC
Subject: [Openvpn-devel] [PATCH applied] Re: clinat: locate the TCP/UDP
 header via the IP header length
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

I'm not sure how relevant this bug is in practice ("nobody uses IP options")
but nevertheless it improves code readability by using proper tcp/udp 
structure pointers - and it's undoubtedly more correct this way.

I've been told that users actually use client NAT in OpenVPN, so maybe
someone has been really hit by this and application to 2.7 makes sense
- it's very localized, so for anyone not using this, it makes no
difference.  Won't harm.

Tested master on FreeBSD and 2.7 on a linux t_client, with a new 
test case built for client-nat snat+dnat.

Your patch has been applied to the master and release/2.7 branch.

commit d3eadb7af670e3f200bae3ba9c3befc35b643b2e
commit c4e41eac49906fef85b17ad832a77babfebb4f2d (release/2.7)
Author: Razvan Cojocaru
Date:   Sun Nov 29 18:16:19 2026 +0100

     clinat: locate the TCP/UDP header via the IP header length

     Signed-off-by: Razvan Cojocaru <razvanc@mailbox.org>
     Acked-by: Antonio Quartulli <antonio@mandelbit.com>
     Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2208
     Message-Id: <20261129171625.15648-1-gert@greenie.muc.de>
     URL: https://www.mail-archive.com/openvpn-devel@lists.sourceforge.net/msg42161.html
     Signed-off-by: Gert Doering <gert@greenie.muc.de>


--
kind regards,

Gert Doering



_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
