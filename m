Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF7A1606A33E
	for <openvpn-devel@archiver.kernel.org>; Tue, 15 Dec 2026 20:53:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Gixp8XmF;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=lnwXv9pa;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=WosbA3iM;
	dkim=neutral header.d=lichtenheld.com header.i=@lichtenheld.com header.a=rsa-sha256 header.s=MBO0001 header.b=biF4ec4Z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:In-Reply-To:MIME-Version:References:Message-ID:To:From:Date:Sender:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=9+IFyaVIzw374c70FDbem2aEvWunaWARW4hvLU1XaNw=; b=Gixp8XmFAq23kiXuW8HcG7amMC
	BVW6LoEgWTvLENPc9OyizjzNKf20N/oUdGMyzymAW07//Y+fMG92HSNyKhMl7T6UgCwSxYEVWTIyI
	DVQFkU58VpJWrLbX3eb4KNW+BpjFsSFQ9ZjJg4RcfDbxXVhOjtR+kxEk54a9y71a9bIk=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xdZWl-000000004Ab-13kK;
	Tue, 15 Dec 2026 20:53:39 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <frank@lichtenheld.com>) id 1xdZWi-000000004AT-3z9z
 for openvpn-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 20:53:37 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=In-Reply-To:Content-Type:MIME-Version:References:
 Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=nZk/Ih5JeJQG/184nWXOS/Djm2S2kCZNHOPNX8wdrvo=; b=lnwXv9pagt4DhRmZ7rRnRULTU3
 vYxdrdOpWrzuSYwORtgYTBteaKa1HYkJZ5zDV9UR6n7GIc+B+S7yJYRTobEL9ojAXT3BpL9AziAWw
 R7zqDMfpmzS0dpNMIA7vYK6igwqyorSzt1kmE/G0Ol+WSTMerV4SM0BxckdcHMvT/ytU=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=In-Reply-To:Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To
 :From:Date:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=nZk/Ih5JeJQG/184nWXOS/Djm2S2kCZNHOPNX8wdrvo=; b=WosbA3iMkPedoplW751CU+MRAy
 /IzZWwq2VjziBWCnX2ibvKm9U0umciwDJ566T1LqWPLV+nmFe2e9/+L+rgTDQkRRy14iUIUXVZAmA
 wvlIhPUZdvHQVwphKQ848TW9CL4lsSMrAiPBftuHA3tv7FjzxngTmD6yjf3PIwbkHCbo=;
Received: from mout-p-103.mailbox.org ([80.241.56.161])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xdZWh-000000007JV-1IS5 for openvpn-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 20:53:36 +0000
Received: from smtp2.mailbox.org (smtp2.mailbox.org
 [IPv6:2001:67c:2050:b231:465::2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-103.mailbox.org (Postfix) with ESMTPS id 4jpq5L1St1zKnS0;
 Tue, 15 Dec 2026 21:53:26 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lichtenheld.com;
 s=MBO0001; t=1797368006;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=nZk/Ih5JeJQG/184nWXOS/Djm2S2kCZNHOPNX8wdrvo=;
 b=biF4ec4Z+kQiZxBePX6xTnYXIQw6FUxyD3p4gC1fXPYrFBmHMwpRZcw7ZXzlVe7l4Lxare
 BnBMHwOCxGXW8g/Lihl4GUu+g/XqzwjqQbHVuTuoNLuJOih9rvvICDmtLBhvjuXD78YdaQ
 qRHHfHjDhmJqdT5hHMCiJKL4WE25d6HpH3liTXYwrsgvLpDP8/Nhhcg0G6u0s0xKTXwTM5
 rDv4BHVByPSMfp7eFyswQMPfangz1OG6VdNY5gzoR/qJFnoAdoIil40c01zdX2ZSf/ECHb
 AAtXoBvVKAe1s8c3pOha+vi78JH0YB4NxFVimiur0mugtKOvkEIpAKi3kUORnQ==
Authentication-Results: outgoing_mbo_mout; dkim=none;
 spf=pass (outgoing_mbo_mout: domain of frank@lichtenheld.com designates
 2001:67c:2050:b231:465::2 as permitted sender)
 smtp.mailfrom=frank@lichtenheld.com
Date: Tue, 15 Dec 2026 21:53:24 +0100
From: Frank Lichtenheld <frank@lichtenheld.com>
To: Robson Pereira <robsonapwork@gmail.com>
Message-ID: <ayGoxLQWpzYi0-Cl@flichtenheld-TUXEDO-InfinityBook-S-15-17-Gen7>
References: <CAKcchau3UkKpj8bqEBuFD_yLbSEky=qZqX_yqx-uGArBXneKNg@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CAKcchau3UkKpj8bqEBuFD_yLbSEky=qZqX_yqx-uGArBXneKNg@mail.gmail.com>
X-Rspamd-Queue-Id: 4jpq5L1St1zKnS0
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xdZWh-000000007JV-1IS5
Subject: Re: [Openvpn-devel] [PATCH] options: remove every pulled
 dhcp-option from the script env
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
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-5.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 10:19:30AM -0600, Robson Pereira wrote:
> Hi,
> 
> This fixes GitHub #1174. When a PUSH_UPDATE replaces or removes
> --dhcp-option, delete_all_dhcp_fo() skips every second foreign_option_*
> in a row. The --up script that runs after the update then still gets
> some of the old values: an old WINS server next to the new one, or
> still there after "-dhcp-option". The removed items were also never
> freed.

Put into Gerrit as https://gerrit.openvpn.net/c/openvpn/+/2438

Regards,
-- 
  Frank Lichtenheld


_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
