Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B38B6606A32F
	for <openvpn-devel@archiver.kernel.org>; Sat, 19 Dec 2026 14:22:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=IZUOajkf;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=lyqqaLN2;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=XySaWeHd;
	dkim=neutral header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kh/hSwQR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:To:Message-ID:Date:From:MIME-Version:Sender:Reply-To:Cc:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References:List-Unsubscribe-Post:List-Owner;
	bh=w1FWKgcFVuoPCa3Fw4Icbnllz34ogVLRHuLG4hXwbQs=; b=IZUOajkfATAxHX9ZhaqWegcyLx
	SYw48CRslnDOmWt3jwUzIDsdgzE/rzqKr2ZwrWNAFcyReUMtPXrBD3om4iMCh6hmW4MhE3IlU8MFc
	IGVYPamt8b+DdA0uJK8tey/7z8V/+hm3fhEIdHwhaxHQT4qvHHxVv58TBtAip0vUAMk4=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xevK2-000000004Gl-25wN;
	Sat, 19 Dec 2026 14:22:06 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chenwei791129@gmail.com>) id 1xevK1-000000004Ge-0StJ
 for openvpn-devel@lists.sourceforge.net;
 Sat, 19 Dec 2026 14:22:05 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:To:Subject:Message-ID:Date:From:
 MIME-Version:Sender:Reply-To:Cc:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Oef9WmTk3vqJDt1f7TNCBQ7XG8WUU0B0T5ItbWsRDSs=; b=lyqqaLN2NyKvUciIJsAb//BDsi
 WjVo00tirzQ/UEm2Rouh6ms9jlgj+fwCSmO7DMgz0f7zn2W8d2QJBg0niGRVR7jFB205aLMPUJrml
 gkhK6zcbmnSSTIDpfZp+1zMbu2VZ1a3jqaKinNQh/Ume/eAKo3Yt/owaOVC7GI9VO6mo=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:To:Subject:Message-ID:Date:From:MIME-Version:Sender:Reply-To
 :Cc:Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Oef9WmTk3vqJDt1f7TNCBQ7XG8WUU0B0T5ItbWsRDSs=; b=XySaWeHdFFYCjdE8How+e8jhaP
 3hNBa+Zz7wxJ9tnq6UamZmM130BhVskUR8zhk2R824xQQHGmytJQN0zKm25Rbb2swmDjZHrNd1RaK
 NutgSU5sl6gKlHkAYdqYqOgc1Nut/Wzk27wXLKwUej8JIbKsc1bXlmIRhfPinDMoC3tE=;
Received: from mail-qt1-f178.google.com ([209.85.160.178])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xevK0-000000003Et-2QGf for openvpn-devel@lists.sourceforge.net;
 Sat, 19 Dec 2026 14:22:05 +0000
Received: by mail-qt1-f178.google.com with SMTP id
 d75a77b69052e-560479d5bbfso29716171cf.2
 for <openvpn-devel@lists.sourceforge.net>;
 Sat, 19 Dec 2026 06:22:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797690119; cv=none;
 d=google.com; s=arc-20260327;
 b=XZiXVsNDWIwmnTJp1R93KSzUVfqsXlIKs4+EkqEDwJmSUZtQuRG5Mtsebh/UzqwsTf
 nOW4MzB26WabKD61NOMTir0ML6vfXKYOTgAz53/SUn7vDsOH/uGMdpAPIxAe7vGN5hky
 Ujbd9mHNeLG6uflia5LS2cXKbqa8GSEqKSqJnKLLzBw2QSzVJjZHjubRwAbF7rUwkHqq
 GFDCPCri7Y+wyWoPLZiB8PxAV/xSxbdR5WoTDbf2ZVoSGUB6jG9R19S0PFovrCFGmE69
 3EWqxZLxtAqBLibqkuLIi7BUC53HeC0XlkenTAwe1D79P1MIzTrOOMNobqhAU0nb1XRZ
 Ctaw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=to:subject:message-id:date:from:mime-version:dkim-signature;
 bh=Oef9WmTk3vqJDt1f7TNCBQ7XG8WUU0B0T5ItbWsRDSs=;
 fh=4NbAC/LsuMLI0S0hprUlLSLCiHwg6SCAifhH718Jh0Q=;
 b=SE6l+bzAw0KrT4JRt0iwZk55Ilj8/38Z388KpXKDTeAZ3z5PzB/lGpJopCwto7jk7I
 DEKZs4edOScraqO5rrVykDBF4NLjOc9/FKruCvWoh2nZcmrRjbyJmFV5ZwaK9R9CPmYP
 oM1yQPkxPm+FW6NWfo9cAFSKm1tesloijDp6nN7ZpbH4UXBRddIiufjBslVuiorSiO2j
 8P0xUONHcmSBq+JjQJsll9zgsMjN8TKL4vA54WH0zwmszd33QCPq3B1t3iB+jlbKFe/k
 NC/j9VMq25WmZpB7Q0SUdFK9lgHRvBYYJCNCkazFHP8MAMd1nk58yP5qk1JtVVJ9Jty0
 /Iug==; darn=lists.sourceforge.net
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797690119; x=1798294919; darn=lists.sourceforge.net;
 h=content-type:to:subject:message-id:date:from:mime-version:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=Oef9WmTk3vqJDt1f7TNCBQ7XG8WUU0B0T5ItbWsRDSs=;
 b=kh/hSwQRxpdegNwLZzJwn8kSnjKhFVVw/ND8UFuPL3APmBEipMjSBjpocljov3g0Ni
 dI1KhQVUCJ6rrbQmXdOwZL65iy2fHmwnD7VnxOgAQgcfirKd7f+P9GI+hJAE2FoyWkBb
 K8j9Rz+P++gz7bPrUg6duWJDwEklRMDryzD4Qzw7ry855i4i3g+d1ZhAwo1a8VWYB44i
 8UIfiDM1ZLO6EYOomDD8Pz5gZmdwBOH3Q4bafLvswkm2j6w5RTxYhBc4dkdUrVKNEpTu
 vJhsZa5PZhXqeicEzj0YUXMQ88Y2rDvo35r3GNcLtdsHNx/57niysys0FQrQ9nVeXw6n
 lsfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797690119; x=1798294919;
 h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Oef9WmTk3vqJDt1f7TNCBQ7XG8WUU0B0T5ItbWsRDSs=;
 b=dhvlyARFC6NonFFuH2tVU+6y0gRhkWA17tj3AM1rQon/ZiMKxPojbtkZa6/4s0COKP
 KsTqNYH6TiZvjaoINB8E182eZfcX6bQYKFa1oQflOHT0TKHVgBJhvZU5ModVYXzmz2tB
 M3OALUnNsPsgh/LKGkLrfSca+kINB5fagNku6gitQxDPLN4Lswtwp/tl8BXUNYqiBJK7
 Q3NlHEo9JVgBn37S9nsU0LSb2OxvSl9W5JDp7WSM9SlMwa7JJpl9FJPHbj6YPpYWxjjo
 XJqhR9TiCU4L50oj6WE89fN6lvk3pVPEcXNtxkbGp7eZksQEmcSLG/A65NyxY6vCtEJN
 qnyg==
X-Gm-Message-State: AB4q+uF0E+DNV83Sp7eUY3aRWaRjQH1Bj6yt1A7CtYOm2jbJWJ0Fpch9
 BhDgTr06X7eRxY2L26olm6s21Z4y5nm/L3lFyOxPD6rWzw7yiCPUpPO3QqwUYIOXzAK4rKbmhJF
 uJFY3nbQsdanKI2gThK+x1UdDhepRwDgLpXSY
X-Gm-Gg: AZFdTZdENnu1NcyzWnq8aEOzoKnupoob4RLX5ndsCNL8KlvvFFxzGZq5Aleiult94Zu
 1CVho58MG3+KbfHcS+uqBE/8Rw8rwWKUp4gjNB4Huuzwato6S8Q9n6VY9S/jhNUCHWDHVTHpP1+
 UV09ZuRIdYiXN1u3Pz2ymo2jIlkKjSd5Kzcv/FTtbo7TfiRqm17zYAdaWROXw8AxrGrPK/jhZnM
 i3pinwRRAYJthCrrt8xh4ZHX4mGP/WL1QGJZNbR9B2+P91Avv0Fexz8rJMM8x+yg/15roCTr66F
 TPxgqgLpMer7gY8KUaNjUkKGm3tbQ4/8bHnlLgo+l2mJjvDA1gPLeajKnHCyMRT4xoils+rZu4M
 o8O2UVBXkALAoYRvrBC63286aBp5/alviZKHolpwU6sHZhbDdxLvLvtdmmcA=
X-Received: by 2002:a05:622a:8729:b0:560:513b:4550 with SMTP id
 d75a77b69052e-5606a4d0231mr30269161cf.7.1797690118526; Sat, 19 Dec 2026
 06:21:58 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: =?UTF-8?B?5a2r6L6w5aiB?= <chenwei791129@gmail.com>
Date: Sat, 19 Dec 2026 22:21:47 +0800
X-Gm-Features: Aa3M54qKtJP4G9dX7nHirLkQUApNrKRJc6bZ99c6pxO_fxfD1wGIJwj121Rg_zI
Message-ID: <CAHjAkRREBB=3p4zJW90LBTkfhmQQdwu0bPbSGGPrxHyz5+ayAA@mail.gmail.com>
To: openvpn-devel@lists.sourceforge.net
X-Spam-Score: 0.1 (/)
X-Headers-End: 1xevK0-000000003Et-2QGf
Subject: [Openvpn-devel] [RFC] Support reporting the hardware MAC address in
 IV_HWADDR on macOS with Private Wi-Fi Address enabled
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi all,

I'd like to propose an enhancement to OpenVPN on macOS and get some
feedback before preparing a patch.

Background
----------

I work in corporate IT, and our employees use Tunnelblick as their
OpenVPN client on macOS.

In our environment, we use IV_HWADDR provided by push-peer-info as
an additional device identification mechanism alongside our existing
authentication methods.

We understand that MAC addresses can be spoofed and do not rely on
them as the sole means of authentication.

The problem
-----------

macOS provides a feature called Private Wi-Fi Address, which allows
devices to use a different MAC address for different Wi-Fi networks
to reduce tracking across networks.

When this feature is enabled, OpenVPN currently reports the MAC
address in use by the network interface rather than its hardware MAC
address in IV_HWADDR.

As a result, we currently have to ask employees to disable Private
Wi-Fi Address on each Wi-Fi network from which they need to connect
to our VPN, including public networks such as those at hotels,
airports, and cafes.

Ideally, users should be able to share their hardware MAC address
with a trusted VPN server without exposing it to the local Wi-Fi
network.

Proposed solution
-----------------

I'd like to propose a new, optional client-side option, tentatively
named:

    --use-real-mac-address-as-iv-hwaddr

When enabled, OpenVPN would use the hardware MAC address of the
network interface associated with the default route when populating
IV_HWADDR.

The proposed behavior would be:

- Disabled by default, preserving existing behavior.
- Only effective when push-peer-info is enabled.
- Does not implicitly enable push-peer-info.
- Does not modify the MAC address used by the network interface.
- Does not change the macOS Private Wi-Fi Address setting.
- Does not affect other peer information fields.
- Initially implemented for macOS only.

Proof of concept
----------------

I have developed a working proof of concept using the native macOS
SystemConfiguration framework, specifically:

    SCNetworkInterfaceCopyAll()
    SCNetworkInterfaceGetBSDName()
    SCNetworkInterfaceGetHardwareAddressString()

The implementation uses OpenVPN's existing get_default_gateway()
function to identify the network interface and then retrieves its
hardware MAC address using the APIs above.

This approach does not require invoking external commands or
modifying the system's network settings.

Privacy considerations
----------------------

Since a hardware MAC address is a persistent device identifier,
I believe this functionality should be explicitly opt-in.

I'd also like to discuss whether this option should be restricted
to the command line to prevent third-party configuration files from
enabling it without the user's explicit knowledge or consent.

Related discussion
------------------

This feature was originally proposed and discussed in the
Tunnelblick project:

https://github.com/Tunnelblick/Tunnelblick/issues/967

Based on that discussion, I believe implementing this functionality
natively in OpenVPN and allowing downstream GUI clients such as
Tunnelblick to expose it as a user-selectable option would be a
cleaner and more maintainable approach.

Questions
---------

Before preparing a patch, I'd appreciate feedback on the following:

1. Would the OpenVPN project be open to accepting such a feature?

2. Is there a preferred option name or an alternative design that
   would better fit OpenVPN?

3. Would introducing a dependency on the native macOS
   SystemConfiguration framework be acceptable?

4. Should this option be restricted to the command line, or should
   it also be allowed in configuration files?

5. If the hardware MAC address cannot be retrieved, should OpenVPN
   fall back to its existing behavior or omit IV_HWADDR entirely?

I'd be happy to prepare a patch against the master branch, including
documentation and relevant tests, based on your feedback.

This would be my first contribution to OpenVPN, so any guidance
would be greatly appreciated.

Thanks for your time, and I look forward to your feedback.

Best regards,
Chen-Wei Sun


_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
