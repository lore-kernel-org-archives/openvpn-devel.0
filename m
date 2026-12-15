Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A75B0606A31D
	for <openvpn-devel@archiver.kernel.org>; Tue, 15 Dec 2026 14:08:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=J56qxPiB;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=eCkXISEw;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=bL18UOBM;
	dkim=neutral header.d=lichtenheld.com header.i=@lichtenheld.com header.a=rsa-sha256 header.s=MBO0001 header.b=Y1E45iku
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:In-Reply-To:MIME-Version:References:Message-ID:To:From:Date:Sender:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=ZDc+090q6K0Nm60mt248RgzDvm9yckN3wwWYIYVFfkM=; b=J56qxPiBhG+H4ER7w7Sz+sgc1a
	NrP7zLBOYGy7xMpWyNgjqongov70McNnojVe89ASVCghWs3LKNyZmmKG5zaMcU2/iMxcjQEyrgG8V
	gweoq15DUpmirQZ57UM0INBUbQbVTcPF9utgAt8QD5JKnN5NdC7HYtpqV9NhlAT68Lyw=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xdTCS-000000003aQ-2fbE;
	Tue, 15 Dec 2026 14:08:16 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <frank@lichtenheld.com>) id 1xdTBy-000000003Zr-16QT
 for openvpn-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 14:07:47 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=In-Reply-To:Content-Type:MIME-Version:References:
 Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=biPtmdHoNxqiLI3NOYxV+ZMGF3nACda90ecVvALOO1Y=; b=eCkXISEwb/GgiTTHXpdqCw/lXB
 +8J7COYJtf0fIYy0BmI5y8UkPajPM1N+RYIBnQevl+6Qc1iWAipbqh0QMxtox9PuQN/UEA6KMz0JY
 bVi1TRU4D2X862TijPoWoeYQCz4Ad7XudGO6ehSvDAEaYezwNUFTOCcTJzF/4O2ULzxo=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=In-Reply-To:Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To
 :From:Date:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=biPtmdHoNxqiLI3NOYxV+ZMGF3nACda90ecVvALOO1Y=; b=bL18UOBMyhqZ6QWMeDw5wfo4WV
 gy3H25Xj5wfPSz9f137EmEATVO1DWg3n4oXmSySdYqMRZcJWpnj6QCItLXMWALdUdYfYeJT01FIVi
 I5DpsEyE6k9TL0DfYayFargwePmzaGA35MOFSEiuSt7KqHkvsU+N5D2AzyPh3n0nHkoM=;
Received: from mout-p-103.mailbox.org ([80.241.56.161])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xdTBw-0000000086n-2aHg for openvpn-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 14:07:46 +0000
Received: from smtp2.mailbox.org (smtp2.mailbox.org
 [IPv6:2001:67c:2050:b231:465::2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-103.mailbox.org (Postfix) with ESMTPS id 4jpf540hwhzKn5n;
 Tue, 15 Dec 2026 15:07:36 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lichtenheld.com;
 s=MBO0001; t=1797343656;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=biPtmdHoNxqiLI3NOYxV+ZMGF3nACda90ecVvALOO1Y=;
 b=Y1E45ikuyT65wOQ/LTjPW4mcPlJRTMcFw4atHQTYMgiPAZopik6XWURXE8U1Swo0ltot/p
 aJ7QKNLp4qdXvRN+kD+RuKAGwO1e+l6jpCCdFBDTteLV+sbbkOUJXOg7Vv6Qp/KoV+sas1
 J8sR6Lfu4DvhB0UrFm0i+aFdbvfahLocAoC1AhScHTENJe/pRuGiDWfrxrjOE0NsZJGkWR
 qIOv6BPFU5ORxKMVdipzGtcppSY8xNKVePC7ICzx9ZCQoEcuTcjr6o8X7Z74Kl6/lEVzEp
 fwOLqy4sQJFe3QSM9eByscsmGuTkJwQ2NDJ52qh80hW7SEpWoYIQN5aY6b/inA==
Authentication-Results: outgoing_mbo_mout; dkim=none;
 spf=pass (outgoing_mbo_mout: domain of frank@lichtenheld.com designates
 2001:67c:2050:b231:465::2 as permitted sender)
 smtp.mailfrom=frank@lichtenheld.com
Date: Tue, 15 Dec 2026 15:07:34 +0100
From: Frank Lichtenheld <frank@lichtenheld.com>
To: Robson Pereira <robsonapwork@gmail.com>
Message-ID: <ayFJph_7zL1fbW2A@flichtenheld-TUXEDO-InfinityBook-S-15-17-Gen7>
References: <CAKcchau3UkKpj8bqEBuFD_yLbSEky=qZqX_yqx-uGArBXneKNg@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CAKcchau3UkKpj8bqEBuFD_yLbSEky=qZqX_yqx-uGArBXneKNg@mail.gmail.com>
X-Rspamd-Queue-Id: 4jpf540hwhzKn5n
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xdTBw-0000000086n-2aHg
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

Could you submit your patches to https://gerrit.openvpn.net/ as well?
This is not strictly required for patch submissions but provides our CI
integration. If you prefer not to then I can also push it there to get
the test builds done. Just let me now.

Regards,
-- 
  Frank Lichtenheld


_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
