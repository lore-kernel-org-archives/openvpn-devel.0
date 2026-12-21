Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32566606A31A
	for <openvpn-devel@archiver.kernel.org>; Mon, 21 Dec 2026 16:47:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=lLsfpkp0;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=I4lGYURX;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=CqSKlspr;
	dkim=neutral header.d=lichtenheld.com header.i=@lichtenheld.com header.a=rsa-sha256 header.s=MBO0001 header.b=LkxzRmLc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:In-Reply-To:MIME-Version:References:Message-ID:To:From:Date:Sender:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=YkMqK2ThUem7JwwROLqyjYRvjRTyGx3+kQHukYjSzkM=; b=lLsfpkp0i7ErL/3SMy8041lbRb
	sIzJdpTwutnkrvJMwYWIKny84Z+KfgIjmRTWW+TokZ+Gr3TR9aV6hGIfrJOQS+9Dwn2RssMRwC1TH
	vaPmRmklolHvFYfgC/rTEFmfYnlPYHX/KmYEGFusIh0OIyG7hkjwJ15yHTyu8rIkRAC8=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xfgY7-000000004OO-0HDK;
	Mon, 21 Dec 2026 16:47:47 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <frank@lichtenheld.com>) id 1xfgY5-000000004OF-0XVf
 for openvpn-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 16:47:45 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=In-Reply-To:Content-Type:MIME-Version:References:
 Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=PoHPbOq0mYQlpN8MQEM4vMRQRpqCnnUYaX1RiC5PzBk=; b=I4lGYURXFeet38ietWkfcVvnVJ
 c2IvI8FzC+wmrHk84OWw0MNWPu5AiMel8Eiledigwux/epEI8CefE8QnwDr+MoM6xnxVpbTlrQDxh
 QsRkT6cmo/Z0oiHNkSfi0CTaPuj2SL5R9ErXQgferbvy0m8hTd4kcIk4oPpIzlHMA0rE=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=In-Reply-To:Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To
 :From:Date:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=PoHPbOq0mYQlpN8MQEM4vMRQRpqCnnUYaX1RiC5PzBk=; b=CqSKlsprROu+leuUqdiwXUjM7A
 2X31+o0r2tf0UfbINNO+coCToo/zL5x9Iv8t0+0T31crfAJmxeCgyJtur0sQoHIL5h98KXMPPC30A
 IifpwvSJeLiJ7rEaaaylusNzP/UC8SMHXBpmjImkKl27WUYfrcAwkiyShuSXbCChic+0=;
Received: from mout-p-102.mailbox.org ([80.241.56.152])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xfgY3-000000007X9-1ACZ for openvpn-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 16:47:45 +0000
Received: from smtp102.mailbox.org (smtp102.mailbox.org
 [IPv6:2001:67c:2050:b231:465::102])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-102.mailbox.org (Postfix) with ESMTPS id 4jtPLv2909zKp3s;
 Mon, 21 Dec 2026 17:47:35 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lichtenheld.com;
 s=MBO0001; t=1797871655;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=PoHPbOq0mYQlpN8MQEM4vMRQRpqCnnUYaX1RiC5PzBk=;
 b=LkxzRmLc4TgBqBAr5s9SP/lWA7wkncay5fT2if1bpFyfFRwnrU/5B1XlRRuUeeJ+vWxICE
 gGSSiC5qyioPTjFA8v8rrWw/YquOz3q86m9MWALo8ibQSbzmP1gjzcRlALcHWqrsl406Eh
 Ii9gKif/a9HJQM7zViE1RJ10z2aNZI0kXWtt6rAWJNaYcfW3qxHxstaMkDXnBcsWr1TYXA
 f52Ys/cgOm97tDk6ob18EtJsev+44ArhWlU6ejDFLup8Dr/pDAV54I9RTeA7HcDH6hQyoX
 In68irU+AlxQHqtRMDY6IVU45oWVPtNfXG8oyGO72S/Ezj31XgRMh9jao+HVOw==
Authentication-Results: outgoing_mbo_mout; dkim=none;
 spf=pass (outgoing_mbo_mout: domain of frank@lichtenheld.com designates
 2001:67c:2050:b231:465::102 as permitted sender)
 smtp.mailfrom=frank@lichtenheld.com
Date: Mon, 21 Dec 2026 17:47:33 +0100
From: Frank Lichtenheld <frank@lichtenheld.com>
To: Robson Pereira <robsonapwork@gmail.com>
Message-ID: <aylYJS06aeh2S6ss@flichtenheld-TUXEDO-InfinityBook-S-15-17-Gen7>
References: <aykd-ZH7_3fMh9Ro@flichtenheld-TUXEDO-InfinityBook-S-15-17-Gen7>
 <CAKcchauorvuUa_aE+XbOFCofAUsFPDSShU+0Ts=nXE9rz4tezQ@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CAKcchauorvuUa_aE+XbOFCofAUsFPDSShU+0Ts=nXE9rz4tezQ@mail.gmail.com>
X-Rspamd-Queue-Id: 4jtPLv2909zKp3s
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xfgY3-000000007X9-1ACZ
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

One style-problem I just noticed:

On Mon, Dec 21, 2026 at 06:05:18AM -0800, Robson Pereira wrote:
[...]
> +static int
> +open_rule_path(const char *path, struct stat *st)
> +{
> +    int fd = open(path, O_PATH | O_CLOEXEC);
> +    if (fd < 0)
> +    {
> +        msg(D_LOW, "Sandbox: skipping '%s': %s", path, strerror(errno));

Please use M_ERRNO instead to have msg() include strerror automatically.
Applies to all occurences.

Regards,
-- 
  Frank Lichtenheld


_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
