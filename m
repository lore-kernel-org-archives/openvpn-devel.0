Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1450E606A325
	for <openvpn-devel@archiver.kernel.org>; Wed,  9 Dec 2026 22:02:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=DkvbPlnA;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=ibf4WQtn;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=V5KQLPKG;
	dkim=neutral header.d=unstable.cc header.i=@unstable.cc header.a=rsa-sha256 header.s=MBO0001 header.b=CxqS2ACv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=VJ4zyBjEJeNIi4nyjCCQ8MRWMwvzSpVGARRPC9s5Xa0=; b=DkvbPlnA0vcDXY
	zHyaHKDSoUMsYuA2Kfe39/OgiPrHFzrAgKpEjZ+U0xq2h/HeWXcvpwhXWrpZZGvZmI2cb9W4fhYjC
	PP7OGvG2+/kvzuyyDMHG4DyXe5fDTRwHL1OEGTC37QIt7PUWelRvkljP+AguVnuXwnKA2SPiuKFxS
	w38=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xbPkL-000000006kt-4AbT;
	Wed, 09 Dec 2026 22:02:46 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <a@unstable.cc>) id 1xbPkK-000000006kk-2Tyu
 for openvpn-devel@lists.sourceforge.net;
 Wed, 09 Dec 2026 22:02:44 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:Content-Type:MIME-Version
 :References:In-Reply-To:Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=sb8WbxOwQ10pcig1G+VoLuHR5EsKPvLzleRsVUjStZM=; b=ibf4WQtne1qz0WVmanfbXEvXob
 yl93GqyIY9DztSkges+jt2LpqEZRn7OrpD4rAqmVYJJt+F1fXe4P+XKn7Hm2XgQ/MyOnMQMCcTLIl
 h9LhD0unmi5CwltsuKKnceF0VJjH4bWrbfSZaVX1KQs03spQtSXLypkWDmgAdZObAyIM=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:Content-Type:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=sb8WbxOwQ10pcig1G+VoLuHR5EsKPvLzleRsVUjStZM=; b=V5KQLPKGHMuxx1CKDVCyOK22F3
 7aks6I8pjUwk6f5V0Mv3Xi0cNSy+GBJQG+IlIo9h8n9ZovTgbKwoCXzAWAHV8LYM0nTXD1TAI+IMP
 JQBEH0iC6F9h4w8Yp8qug1UMgZg0YobyynT6R5Gp6nQyqSQoVBlASgAZXi2asrtORNoQ=;
Received: from mout-p-101.mailbox.org ([80.241.56.151])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xbPkH-000000007Xq-3qev for openvpn-devel@lists.sourceforge.net;
 Wed, 09 Dec 2026 22:02:44 +0000
Received: from smtp102.mailbox.org (smtp102.mailbox.org
 [IPv6:2001:67c:2050:b231:465::102])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-101.mailbox.org (Postfix) with ESMTPS id 4jl8vt0mfTz8twZ;
 Wed, 09 Dec 2026 23:02:34 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=unstable.cc; s=MBO0001;
 t=1796853754;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=sb8WbxOwQ10pcig1G+VoLuHR5EsKPvLzleRsVUjStZM=;
 b=CxqS2ACvdPwf1FuP5zCYef/rPNlgcKzNgyTdBnMkudtPzBWV4mlum3DLeJy19pmCjERybf
 zgc5OMrDt3JOsvyUe4HqMC99VhEjX5J5IiWtpsDInr176fjhDi3dx5RVc7H5HAyi+qOcSd
 EpjWWHYRdZvoC1+2pY2IRvy1Lz1hWs993H+Zny0Y5aQy6Y6jaAMG6aci+6ccYsZJNrUCer
 2nWGZMZGUHVEZntrlYlJgC/NO76Ka4SYzkm81eF3O6/hwZJcDNHW+YqjsB1l19tP/BdIEf
 ymZAVWJPy1zvt9gy/uk84q8c7ZjlS9CpFbPcS23q/JHXI0bxBt9glrnPfh9lRQ==
Authentication-Results: outgoing_mbo_mout; dkim=none;
 spf=pass (outgoing_mbo_mout: domain of a@unstable.cc designates
 2001:67c:2050:b231:465::102 as permitted sender) smtp.mailfrom=a@unstable.cc
From: Antonio Quartulli <a@unstable.cc>
To: openvpn-devel@lists.sourceforge.net,
	Ralf Lici <ralf@mandelbit.com>
Date: Wed,  9 Dec 2026 23:02:33 +0100
Message-ID: <179685371546.3274716.7746688719916899749.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <1cc8904a091e98db3f0b5c62e4e35edef936c3a1.1796308415.git.ralf@mandelbit.com>
References: <1cc8904a091e98db3f0b5c62e4e35edef936c3a1.1796308415.git.ralf@mandelbit.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Rspamd-Queue-Id: 4jl8vt0mfTz8twZ
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xbPkH-000000007Xq-3qev
Subject: Re: [Openvpn-devel] [PATCH ovpn net v4] ovpn: reject UDP remotes
 incompatible with socket family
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


On Thu, 03 Dec 2026 15:35:48 +0100, Ralf Lici wrote:
> ovpn accepts a userspace-provided socket and a peer remote endpoint
> through netlink. For UDP peers, the remote endpoint family selects the
> transmit path used later by ovpn_udp_output.
> 
> Accepting an IPv6 remote on an AF_INET socket is unsafe. On TX,
> ovpn_udp6_output() hands the socket to ip6_dst_lookup_flow(), which
> dereferences inet6_sk(sk), e.g. to read srcprefs in
> ip6_route_output_flags() when no local address is set. inet6_sk() is
> NULL for AF_INET sockets, therefore the first packet sent to such a
> peer triggers a NULL pointer dereference.
> 
> [...]

Applied, thanks!

[1/1] ovpn: reject UDP remotes incompatible with socket family
      commit: 02df7e05431a3578f924d76c440442d6734f9183

Best regards,
-- 
Antonio Quartulli <a@unstable.cc>


_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
