Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFF25606A321
	for <openvpn-devel@archiver.kernel.org>; Mon,  7 Dec 2026 00:24:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=XDKhdDRx;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=D+4a0anP;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=cPJNW0wh;
	dkim=neutral header.d=unstable.cc header.i=@unstable.cc header.a=rsa-sha256 header.s=MBO0001 header.b=MpbhTk+w
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Content-Transfer-Encoding:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:From:To:MIME-Version:Date:Message-ID:Sender:Reply-To:Cc:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References:List-Unsubscribe-Post:List-Owner;
	bh=KUT26lplsovJy3HZIItYUFwTMk8uCTZqpJF++fJSHMM=; b=XDKhdDRx1CtFtrL/6sm2GoKmFs
	5B8hj3veViCR3fSlqfA3NinGj4u8Kye54/jUC+3jDexIdnin9L3tz1uqTyOTrpWHsVyGnY/Fwte1n
	IfUzJQbdgL2YHajQjAIEo7antWcGajl44iwxnOvFJwvOBjJGNLTR4bRc1o6x/s1fA8bI=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xaMWR-000000007x1-0RAL;
	Mon, 07 Dec 2026 00:24:03 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <a@unstable.cc>) id 1xaMW3-000000007wN-1tYl;
 Mon, 07 Dec 2026 00:23:40 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:Content-Type:Subject:From
 :To:MIME-Version:Date:Message-ID:Sender:Reply-To:Cc:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=9YsX8KZlIucrdDX3ljMiyNeSbfKWw2gyFXK/PYs38tA=; b=D+4a0anPJMf3c2AW+Tx8rqQAz/
 TLh0rG/vRhK2SXduMb0xqPPWq6wvmqziKClaFljwcBowtnqqj5fDQcB2R36LKrU12+xsJCFSEmuZ4
 Lvi8gbuV5d//bbacKhWka1N3K6JY4LKnSb5lw0QOO2kM+hbs1mJeL+h2dYpIJA+anOD0=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:Content-Type:Subject:From:To:MIME-Version:Date:
 Message-ID:Sender:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=9YsX8KZlIucrdDX3ljMiyNeSbfKWw2gyFXK/PYs38tA=; b=cPJNW0whCjUL6ZuOqbRWvb4UPF
 6EM5ClDZRBFSl4+NTX1jYInnl03CW0hqc9y1NOkaEoJ6WPX9R/p3DcJ1UzWLWqZw2pYwxKrVeAJQH
 dnrPOFi1L/awOLv/QH4HiD3bsa92Lqiy4iIH/Xl7aohDzOT4zHWRQYEwulEqA3IkTFyQ=;
Received: from mout-p-102.mailbox.org ([80.241.56.152])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xaMW1-000000008RI-1g2Q; Mon, 07 Dec 2026 00:23:39 +0000
Received: from smtp202.mailbox.org (smtp202.mailbox.org
 [IPv6:2001:67c:2050:b231:465::202])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-102.mailbox.org (Postfix) with ESMTPS id 4jjN9q2pbFzKmGZ;
 Mon, 07 Dec 2026 01:23:27 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=unstable.cc; s=MBO0001;
 t=1796603007;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=9YsX8KZlIucrdDX3ljMiyNeSbfKWw2gyFXK/PYs38tA=;
 b=MpbhTk+w1bQzEf0EAFWJojnIosPdymCXuxunbW4Jn3b8oNznQMvqmH6rhCKXJAZlidElBy
 sJWRyGCOwZWhiHWq1PSHAuYEEhWbHkGNigTrvGNjfy3y54j1K+rtdbTvRpYinn6HC/hz3X
 0z8Y1zc1qVuqXutOcEK8xyU2tQAYRLT7a1UW4MwOzMF5mTr3AGadY3DVUi7TwtaDdRqxBs
 sORFLcIa3mKgbEslMnCYoOI0rUBlW4SJjT0bjXXq1OY+FvreLkbpqitfwNHDBkGHXV6kkt
 wjh0AOOT9ILisHc6ZLqSm5SMC1N2HQr/H3IzcFFQjMrh+kSjbnm9JXBsys4ivA==
Authentication-Results: outgoing_mbo_mout; dkim=none;
 spf=pass (outgoing_mbo_mout: domain of a@unstable.cc designates
 2001:67c:2050:b231:465::202 as permitted sender) smtp.mailfrom=a@unstable.cc
Message-ID: <cf67ba55-8980-4253-90d5-16dc3b5eb58a@unstable.cc>
Date: Mon, 7 Dec 2026 01:23:25 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 openvpn-users <openvpn-users@lists.sourceforge.net>
From: Antonio Quartulli <a@unstable.cc>
X-Rspamd-Queue-Id: 4jjN9q2pbFzKmGZ
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xaMW1-000000008RI-1g2Q
Subject: [Openvpn-devel] [ANNOUNCE] Introducing uvpn and libdco: a
 post-quantum only, OpenVPN-compatible,
 mesh daemon and DCO library - testers wanted
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
X-Spam-Status: No, score=-10.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi all,

I'd like to introduce two new open-source projects built around the ovpn
kernel module and the OpenVPN[tm] protocol, that I have been working on 
in the past few months:

* libdco: a small C library for OpenVPN[tm] data channel offload.
   One API drives the data plane either in the Linux ovpn module (in-tree
   since 6.16) or, where the module is not available, in a userspace
   engine that is wire-compatible with it. libdco handles interfaces,
   peers, keys and traffic; the control channel stays in the application.
   Technically, OpenVPN2 could be ported to use libdco instead of having
   its private data channel implementation.
   Also beware that libdco relies on some `ovpn` changes that are not yet
   upstream, but are in the queue for being sent to the kernel.

     https://github.com/clavenza/libdco

* uvpn: a minimal, mesh-capable OpenVPN-compatible VPN daemon built on
   libdco. Every node listens and dials its peers, and VPN addresses are
   announced in-band, so a mesh needs no shared routing configuration.
   The same daemon can also pull from several OpenVPN[tm] servers at
   once over a single interface. It supports UDP and TCP, IPv4 and IPv6,
   X.509 or raw Ed25519 keys, tls-crypt, auth-token and deferred auth.
   It was tested on Linux only, but should be easily portable to other
   platforms as long as libdco is ported too.

     https://github.com/clavenza/uvpn

uvpn's key exchange is post-quantum only. Every session runs TLS 1.3
with one of the hybrid ML-KEM groups X25519MLKEM768 or
SecP384r1MLKEM1024; classical groups and TLS 1.2 are refused, and there
is no option to fall back. uvpn therefore cannot connect to peers or
servers that do not offer one of these groups. Data-channel keys always
come from the TLS keying-material exporter (EKM), so peers without EKM
are refused too.
uvpn needs OpenSSL 3.5 or later (or wolfSSL 5.9.4 or later), and it is
interop-tested against release 2.7.0 and later of the reference
OpenVPN[tm] implementation built with OpenSSL 3.5.

The control channel has also been hardened: tls-crypt replay protection,
resets and simultaneous-open triggers authenticated before they change
any state, VPN addresses claimed by mesh peers vetted, inbound sessions
rationed, credentials scoped to the server they belong to, and
remote-cert-tls server for pulled servers.

Both projects are licensed under the MPL-2.0, which is GPL-compatible,
and are developed by Clavenza Srl.

A basic Android native client built around uvpn will be released under
the same license in the coming days.

A word of warning: NEITHER PROJECT IS READY FOR PRODUCTION YET. APIs,
configuration and behaviour may still change, and that is exactly why
I'm writing: I'd love for you to:

   - hack on them: read the code (docs/ARCHITECTURE.md in uvpn is a good
     entry point) and tell me what you would do differently;
   - break them: odd configs, malformed or replayed packets, fuzzing,
     interop corner cases, both on the kernel module and on the userspace
     data plane (LIBDCO_BACKEND=userspace);
   - code: patches and pull requests are welcome on GitHub (contributions
     go under the CLA in each repo, with a Signed-off-by);
   - test them: build both, try a small mesh, point uvpn at your existing
     servers (they need a post-quantum TLS 1.3 setup), and run the
     suite - 24 end-to-end tests that run unprivileged in network
     namespaces (bash test/run-all.sh).

Bug reports, ideas and criticism are all welcome, here or as GitHub
issues.

Thanks,

-- 
Antonio Quartulli



_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
