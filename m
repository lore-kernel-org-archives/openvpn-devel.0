Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12FB4606A323
	for <openvpn-devel@archiver.kernel.org>; Wed,  9 Dec 2026 22:02:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=DWGpYSWM;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=XsI8zamT;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=F3OwWKUA;
	dkim=neutral header.d=unstable.cc header.i=@unstable.cc header.a=rsa-sha256 header.s=MBO0001 header.b=jn2JwpGC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=IBgXGYLbQVxRCc3dZWVv1E5sTXOPqefdWN29EX0XuHw=; b=DWGpYSWMv1l4TL
	xLuVT3YhfbWAyTLeYaUc8GkfFiFSXCjwMYm0auLnRc/7b3c6920lnDFApUYfehKSXHqGiRHLy0py4
	QLgxysoWSyjCy/4G5elBCgohpzCCFN6KWWgFTli96i1dHYPmWRyAZ7kUiw1iEMR1k0L4ffG4sOrjR
	Tjs=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xbPkN-000000001JP-037o;
	Wed, 09 Dec 2026 22:02:47 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <a@unstable.cc>) id 1xbPkJ-000000001JG-1Cns
 for openvpn-devel@lists.sourceforge.net;
 Wed, 09 Dec 2026 22:02:44 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:Content-Type:MIME-Version
 :References:In-Reply-To:Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=/L7wRy+LEODKijwnsleWvDBvjtwlF4oT+cCAOKOLtUU=; b=XsI8zamTSiaUN4TX7S1n8Vdcc6
 BySozNfcgZ8Jey31bo3lgurztOkfPRsTOLSL24hwH+ySM4uj/BXZVpRSFVvLGPsmgoki1Z3EM8YZv
 Aw5SndTy3g94C0uYcKfaluZfAroeN1JOkPjT/ZkANjSMhAEZx0VO+kjJ5DzfhsegHkeg=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:Content-Type:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=/L7wRy+LEODKijwnsleWvDBvjtwlF4oT+cCAOKOLtUU=; b=F3OwWKUA5DAIJJZ/p+0Zw0zX5G
 +jS7EFMbURLzSh5YiXph/aTH9NSX8MoXAqPTtugh9m/e8s+k+kat0DZSYGpIQ/ikSF1C1itW0nMw1
 SUlg+Fk3H3zJVttuLbYmbfomm5e0uoiuh6lJCSlNrU99xlq6kLPk93lOL20kYMdrazV8=;
Received: from mout-p-103.mailbox.org ([80.241.56.161])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xbPkI-000000007Xr-1t5J for openvpn-devel@lists.sourceforge.net;
 Wed, 09 Dec 2026 22:02:43 +0000
Received: from smtp2.mailbox.org (smtp2.mailbox.org
 [IPv6:2001:67c:2050:b231:465::2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-103.mailbox.org (Postfix) with ESMTPS id 4jl8vt5pdGzKn4x;
 Wed, 09 Dec 2026 23:02:34 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=unstable.cc; s=MBO0001;
 t=1796853754;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=/L7wRy+LEODKijwnsleWvDBvjtwlF4oT+cCAOKOLtUU=;
 b=jn2JwpGCFU9CNMTD99HAT4zdVnq16RI9uDwaDSg35huiPViyFekf3ewxKofy0lHabBfAuW
 4OrLEQKubnqVpuoiAek71c5XrEb9/U98iZ4PeiCVKRz5t5abDK94rxY1eT+Ge8WCoQ7g1l
 cfogEEK6+MwX+C0i/7JsYJMwN7Ftl+kVgFsCuA60GYyecQoaE0vnFgTNG25FuHoMbPu4h3
 qloiMPx0k+E6BZKcfCrO5KYt97C7L3hUbAfyAnj8POY6bZTCllfIfcfFl60s2zB+LMJmcD
 avX1ioiO52PV6sUWBrzZcjpfKizo/SZNr+5UCQkuceIUxC9DZ9hKHy5dDxYLpA==
Authentication-Results: outgoing_mbo_mout; dkim=none;
 spf=pass (outgoing_mbo_mout: domain of a@unstable.cc designates
 2001:67c:2050:b231:465::2 as permitted sender) smtp.mailfrom=a@unstable.cc
From: Antonio Quartulli <a@unstable.cc>
To: openvpn-devel@lists.sourceforge.net,
	Ralf Lici <ralf@mandelbit.com>
Date: Wed,  9 Dec 2026 23:02:34 +0100
Message-ID: <179685371550.3274716.7741341644710235141.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <e0e36d8959f52022ecb181d7e41e769ec3eead14.1796308437.git.ralf@mandelbit.com>
References: <e0e36d8959f52022ecb181d7e41e769ec3eead14.1796308437.git.ralf@mandelbit.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Rspamd-Queue-Id: 4jl8vt5pdGzKn4x
X-Spam-Score: -0.9 (/)
X-Headers-End: 1xbPkI-000000007Xr-1t5J
Subject: Re: [Openvpn-devel] [PATCH ovpn net v4] ovpn: recheck UDP socket
 family before transmit
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-7.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Thu, 03 Dec 2026 15:35:27 +0100, Ralf Lici wrote:
> ovpn validates UDP peer remotes against the socket family when the
> remote endpoint is configured through netlink. That is not enough, as
> both the remote of a peer and the state of its socket can change after
> the peer was configured.
> 
> The remote changes on RX when a peer floats. ovpn looks up the peer by
> its peer ID without checking that the packet was received on the peer's
> own socket, and takes the new remote family from the outer packet. If
> the instance has UDP sockets of different families attached, a peer
> using an AF_INET socket can therefore float to an IPv6 remote when a
> valid packet for it arrives over IPv6 on another socket. Likewise, a
> peer using an IPv6-only socket can float to an IPv4 remote.
> 
> [...]

Applied, thanks!

[1/1] ovpn: recheck UDP socket family before transmit
      commit: 881f5456bac229de262a4bb4e3fec6b92bac4b5b

Best regards,
-- 
Antonio Quartulli <a@unstable.cc>


_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
