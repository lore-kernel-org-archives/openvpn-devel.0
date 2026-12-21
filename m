Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1382606A334
	for <openvpn-devel@archiver.kernel.org>; Mon, 21 Dec 2026 12:39:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=im8C2tjA;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=TbcPA+pp;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=UIaRZGuO;
	dkim=neutral header.d=lichtenheld.com header.i=@lichtenheld.com header.a=rsa-sha256 header.s=MBO0001 header.b=Uu3JWEAh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:In-Reply-To:MIME-Version:References:Message-ID:To:From:Date:Sender:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=KC9VIaO6+7womb4+aywCfhdQGKQa/pMifbiA7lyxhJU=; b=im8C2tjAiGfo7Gm3XMZwnuuv8v
	Cdye77qzV7BfKBRUKP7n+oMO6KHCUEkjYd09wWiZRDiukIdYezOMbd8GAdSNxXPx5H2ZCFI/d712O
	K4jRKNaXIfIoc4h+TMxLiz0fXOKYUs7HTKilniYOWbxVMWN2EtRQJzpzXez+JIfuTgyM=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xfcfv-000000006N9-08uL;
	Mon, 21 Dec 2026 12:39:35 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <frank@lichtenheld.com>) id 1xfcft-000000006Mu-36v4
 for openvpn-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 12:39:33 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=In-Reply-To:Content-Type:MIME-Version:References:
 Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=3MFzN4USYfCO0mT3Vhmf/D5+Q+0hzb0lg7NGDv6X/cU=; b=TbcPA+ppEcqJcCGj7S1CrF9qcD
 yuXko4MF9LGb7u8vKaxLnursfoKPiiG7zAk2C2dsNAmN3SVYLbRYuEEtvm99wRry+YKFSRYju9ESD
 M8kvzS+WznHTmdcu95Tf1AoSnV6pXberLCDQiP5vRIG/tLolQ+12/ldy3hxKL0hEiOls=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=In-Reply-To:Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To
 :From:Date:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=3MFzN4USYfCO0mT3Vhmf/D5+Q+0hzb0lg7NGDv6X/cU=; b=UIaRZGuOiBz2nbjZx2WK+hFaQ6
 y7bRdDPzlL28T851Z+Z2fsOR+yZuhl/Mi853oo+P/JQqeF02rRIpbIbPYjCmgfJnbFEjAvG1nTpzP
 hRl2mV07jH32TzDfbzgkygCfYTk7ae0kXWue5nelo13sYlV3WLzFgSap5myXCLppbI5A=;
Received: from mout-p-103.mailbox.org ([80.241.56.161])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xfcfs-000000001YP-0MEI for openvpn-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 12:39:33 +0000
Received: from smtp102.mailbox.org (smtp102.mailbox.org
 [IPv6:2001:67c:2050:b231:465::102])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-103.mailbox.org (Postfix) with ESMTPS id 4jtHrW3LnxzKmHC;
 Mon, 21 Dec 2026 13:39:23 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lichtenheld.com;
 s=MBO0001; t=1797856763;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=3MFzN4USYfCO0mT3Vhmf/D5+Q+0hzb0lg7NGDv6X/cU=;
 b=Uu3JWEAh9PcyQseQJobQ9EVpektoM7lRuqhGMCCj/oSuiJOWKAEf5FyTlfhbnib77R/SaD
 3xdX3xdOfEiXkRCbWPZMo05PhUr12O5nK4mz5LtrVeSvU22uoj/3DsVmEdpL0Yitzjn8OJ
 ThySmMr2iHCdXO0kWz75kkJ7YbbkOtuzpWs44lmgihH0jQ3JQ1Fe3aETC3448EQAx2zs49
 gYWWKv/RM+EcTktMH57xY/Uhe4SP9xgJDWuy5Gm5nppCGUxzafH+CgByipoJfq3/+Fy+jw
 JTUGGSHKRpLlFg4ngjIqrs/ymOJ/ROdWTZOHL8JnK3m6epqljge2AVt126NhBA==
Authentication-Results: outgoing_mbo_mout; dkim=none;
 spf=pass (outgoing_mbo_mout: domain of frank@lichtenheld.com designates
 2001:67c:2050:b231:465::102 as permitted sender)
 smtp.mailfrom=frank@lichtenheld.com
Date: Mon, 21 Dec 2026 13:39:21 +0100
From: Frank Lichtenheld <frank@lichtenheld.com>
To: Robson Pereira <robsonapwork@gmail.com>
Message-ID: <aykd-ZH7_3fMh9Ro@flichtenheld-TUXEDO-InfinityBook-S-15-17-Gen7>
References: <CAKcchat-GOCROKFHMiqYd=MKJDxpkaMR13H4wpkb7yLP=cfy0Q@mail.gmail.com>
 <CAKcchauiHTgyWDSLZvr=aaFE4k3eENEXeSE1+EnUdNxGqOoSTQ@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CAKcchauiHTgyWDSLZvr=aaFE4k3eENEXeSE1+EnUdNxGqOoSTQ@mail.gmail.com>
X-Rspamd-Queue-Id: 4jtHrW3LnxzKmHC
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xfcfs-000000001YP-0MEI
Subject: Re: [Openvpn-devel] [PATCH] Add optional Landlock filesystem
 sandbox (--sandbox landlock)
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
Cc: gert@greenie.muc.de, openvpn-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-5.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 19, 2026 at 08:12:27AM -0800, Robson Pereira wrote:
> Hi Gert, Frank,
> 
> A gentle ping on this one. It still applies cleanly to current master
> (1564f92). Frank, if it helps, could you put it into Gerrit like the
> crl-verify and dhcp-option patches, so it gets the CI builds? I'll
> follow the review there.
> 
> I know it's a much bigger patch than those two, so no rush. If you'd
> rather I split it differently or send a rebased v2, just say.

https://gerrit.openvpn.net/c/openvpn/+/2452

Also added some comments.

Regards,
-- 
  Frank Lichtenheld


_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
