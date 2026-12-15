Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 775F260A2628
	for <openvpn-devel@archiver.kernel.org>; Tue, 15 Dec 2026 20:54:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=JrNVUqZY;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=aeiAgM7B;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=JMuWQ6bM;
	dkim=neutral header.d=lichtenheld.com header.i=@lichtenheld.com header.a=rsa-sha256 header.s=MBO0001 header.b=SlAp6pED
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:In-Reply-To:MIME-Version:References:Message-ID:To:From:Date:Sender:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=U3YhV3HnTERjSz7wqL6UA5335KzgygACpgc6IPa0t4w=; b=JrNVUqZYrmA7rewD8AWLvsJ6+1
	igRiCEsGLYm16nIlp4to1lbMPBbt1a+uoKH8ZMC6pZMV7MjqNqrdVQZzARXNDC3zR5SW3RSufc6Rr
	7anqElpg/ui/3dIbBB4URFMiqfJqqiEKH/BUxMAEKTUWEKx4Jek0zClpsg6fRjGdJAus=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xdZXX-000000004L9-05Sf;
	Tue, 15 Dec 2026 20:54:27 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <frank@lichtenheld.com>) id 1xdZXV-000000004L2-13bo
 for openvpn-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 20:54:25 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=In-Reply-To:Content-Type:MIME-Version:References:
 Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=tTVv19FmRFJy1QB2NPsAkqmgHXS+gj4vATVjkBcr3wc=; b=aeiAgM7B6D+DcLr1QA2y0RQhJE
 eY+8P4sQnL5LIw3bHjmuknwzXuIfEDch355+JY1K/BAIZEiJiQk29XkzhJ6wBc+M4GG/F9YCPYw5E
 3J9yu7k7P0lxEUiD1NWaXUNTaGhGMKgnxntzTwsTtdQKsu9hoGU8G3RxwQe6xgoM5lj4=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=In-Reply-To:Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To
 :From:Date:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=tTVv19FmRFJy1QB2NPsAkqmgHXS+gj4vATVjkBcr3wc=; b=JMuWQ6bM38mnMC3UpoNrL8FjPZ
 ylirMr+acghdccZLiQ7mbU8eLqnPDQiqkWH2w9F9jv2r35pDOQJw0TcJR5NPiUN1Ra68psLDX1ewu
 7sDgPrlh4FVAkPrAoSrvxZVXrRfrmxTaZXHYpzydF6hrRKggTYKks72znIDbXFPXK7pU=;
Received: from mout-p-102.mailbox.org ([80.241.56.152])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xdZXT-000000005xM-41kH for openvpn-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 20:54:25 +0000
Received: from smtp202.mailbox.org (smtp202.mailbox.org
 [IPv6:2001:67c:2050:b231:465::202])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-102.mailbox.org (Postfix) with ESMTPS id 4jpq6H2sLszKnCL;
 Tue, 15 Dec 2026 21:54:15 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lichtenheld.com;
 s=MBO0001; t=1797368055;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=tTVv19FmRFJy1QB2NPsAkqmgHXS+gj4vATVjkBcr3wc=;
 b=SlAp6pEDlSL7dvtKlsPMSAhNnuFtoDL+qo0++SLSeb6DFTS7jAp99TURd3Mtu+hRhzVRat
 yWQYlqwEx+El2djqXdGz8ZOVJS/hqy+x+G9hNwwtR8BGpSs0LiXu6bz1ZB1QyxFAipazxl
 RIMB2UrPEYB5fRrkKcw1ohqz4Av1yJ9o9sUnJrcuCV95IXElT+HcysA7e9xbm1yh1Ybo1J
 lze6co62tD2Pfn4ZCHdDohvZt4MfUwBiY1dNGvPJsr+RXYjZmpWVwU0LIktVPzqc2FqD0x
 JFBRLfbR6tZ5Vt+tct/bAUaJeXJjqe9OGCrxIAtw/5nF3s+lN4BpX8K3b6lFaQ==
Authentication-Results: outgoing_mbo_mout; dkim=none;
 spf=pass (outgoing_mbo_mout: domain of frank@lichtenheld.com designates
 2001:67c:2050:b231:465::202 as permitted sender)
 smtp.mailfrom=frank@lichtenheld.com
Date: Tue, 15 Dec 2026 21:54:13 +0100
From: Frank Lichtenheld <frank@lichtenheld.com>
To: Robson Pereira <robsonapwork@gmail.com>
Message-ID: <ayGo9cgjuUtK5pKL@flichtenheld-TUXEDO-InfinityBook-S-15-17-Gen7>
References: <CAKcchav=Rc3mKZ5H-ag8Vw18whcNN=FD+tQSMscaSMuEppJMCg@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CAKcchav=Rc3mKZ5H-ag8Vw18whcNN=FD+tQSMscaSMuEppJMCg@mail.gmail.com>
X-Rspamd-Queue-Id: 4jpq6H2sLszKnCL
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xdZXT-000000005xM-41kH
Subject: Re: [Openvpn-devel] [PATCH] options: let a later --crl-verify reset
 directory mode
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

On Fri, Dec 11, 2026 at 02:02:40PM -0800, Robson Pereira wrote:
> Hi,
> 
> Here is a small fix for GitHub #1177. "crl-verify <dir> dir" followed by
> "crl-verify crl.pem" keeps dir mode, so the CRL file is never loaded.
> Usually that only makes OpenVPN refuse to start, but if crl.pem has an
> execute bit, revoked certificates are accepted.

Put into Gerrit as https://gerrit.openvpn.net/c/openvpn/+/2439

Regards,
-- 
  Frank Lichtenheld


_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
