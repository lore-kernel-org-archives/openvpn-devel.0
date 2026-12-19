Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC4A5606A32D
	for <openvpn-devel@archiver.kernel.org>; Sat, 19 Dec 2026 03:46:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=ES+j9bCy;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=XHjAoiqu;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=YPj62D1K;
	dkim=neutral header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cjrkyPhU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:To:Message-ID:Date:From:MIME-Version:Sender:Reply-To:Cc:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References:List-Unsubscribe-Post:List-Owner;
	bh=w1FWKgcFVuoPCa3Fw4Icbnllz34ogVLRHuLG4hXwbQs=; b=ES+j9bCyt6A0wamRLZ81OivJfv
	k40uZTVuSgANG53Hp1O2/EIN5I/uBrjKPa39Kv1Fjh398gpIUd8sB4ez48lTmcXkVuwNHWRtVaji6
	39oOwc1ZL3eURPUwXzu9GmlvZ0Snv8XZtA12n/8ZlXPBUPJ9kgtHOEuYkN5IKeRm545M=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xelOg-000000007BE-1bsn;
	Sat, 19 Dec 2026 03:46:14 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chenwei791129@gmail.com>) id 1xelOe-000000007B7-2soR
 for openvpn-devel@lists.sourceforge.net;
 Sat, 19 Dec 2026 03:46:12 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:To:Subject:Message-ID:Date:From:
 MIME-Version:Sender:Reply-To:Cc:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Oef9WmTk3vqJDt1f7TNCBQ7XG8WUU0B0T5ItbWsRDSs=; b=XHjAoiquFrcxwwaCiiaIp6RTvl
 IcupEX++EwiqgFsWGo0PhPj7g2pODY6k5NXixmeX6sdd5+7thiTLZkI/IJVXh0QDgwS30eNUC7loi
 Qyp6Bf6uTO2sgTnmqBnC3p1TF8aJxLsdEzZwC6rgnRSytILudL6UlrGK0w8Xr21Iwzww=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:To:Subject:Message-ID:Date:From:MIME-Version:Sender:Reply-To
 :Cc:Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Oef9WmTk3vqJDt1f7TNCBQ7XG8WUU0B0T5ItbWsRDSs=; b=YPj62D1K1zsxZ4b0uj74sJn6Uc
 tqJF89GXAs4r5V7QCNkTFWsPi7KSyuJEOvz862nUDGJtWndE/DEC0MDuUmTEJZ5Q0R/oXz6YwneYe
 VcFmPXcCnWcPWJn5aaVBPHoblhfIDVSvMteskz3ZfYPXRbfsWvg5D3dpcF8e52SeEtAk=;
Received: from mail-qk1-f180.google.com ([209.85.222.180])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xelOd-000000001Z3-3sd5 for openvpn-devel@lists.sourceforge.net;
 Sat, 19 Dec 2026 03:46:12 +0000
Received: by mail-qk1-f180.google.com with SMTP id
 af79cd13be357-94958650b09so243032485a.1
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 18 Dec 2026 19:46:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797651966; cv=none;
 d=google.com; s=arc-20260327;
 b=On7UsNfe2iXQ60Olc7vP3htb/9yEcmw/nCF0YA2Q9tQZG0DgEJWxisebZ+YkSdEeX8
 pbD8QxNsF3Dd7tXRvPBK5RFFbm+nS+MoAQWrAcZjib6bDX52bHCbZEAneDe9GE6NPZ8i
 qKPt/yZsWoQIzLu1ZfLLlwzRgzP8J03kB0VK4ZLV1XD8FLneLiYNJu9di55w4nca6s26
 zUYQE48NtyZZiEXWe+PaGS7zVCTKrtHuoRWSxvb2kpRB74b+l6hCJOOJ88V5+FVlzQMF
 D7PXVsSeZ+3DGWOiFC74c1rweG4pyQvK8sYow5XMFo32+gmKuCuZsArPwUwyyFlb5S8D
 U3qg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=to:subject:message-id:date:from:mime-version:dkim-signature;
 bh=Oef9WmTk3vqJDt1f7TNCBQ7XG8WUU0B0T5ItbWsRDSs=;
 fh=4NbAC/LsuMLI0S0hprUlLSLCiHwg6SCAifhH718Jh0Q=;
 b=QKOceVs0s5QNXXC3sBWvr4OVtelNzZKEuToNN3aZvPMcbB/jUAyHiVioJxkmHnGxNO
 lVOdCYtI6xAFsHV2svXtvMa92fnwS7nGvTXePxbqUkjMt9WoVP0AcszMyAjxG9xk5MVO
 61j2V1eeAco2grFHplieTIfjqlPN7/BJTfxmcaaelP2q+gTSVbOmX8Q7Q2jpCXlDmf6V
 JpfAYkeLUBa8i0SgbmWxh+zyh7l/vGfAcCVDdzXmzYh1b3wcPbgljQO6FGGFVMvALI5i
 2tjCPAFDl7ApzkPOyMH+f4Ys52LKXC0qAteL0XX+MsQThDSr8ylBqCT+DjDih/rBdghl
 R0Uw==; darn=lists.sourceforge.net
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797651966; x=1798256766; darn=lists.sourceforge.net;
 h=content-type:to:subject:message-id:date:from:mime-version:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=Oef9WmTk3vqJDt1f7TNCBQ7XG8WUU0B0T5ItbWsRDSs=;
 b=cjrkyPhUHh6KMsGgxs3SeYuLBzpHe5K2IzPV1FkJGgK73IkYZ4cOJHAEg9VOEzahjN
 RPdh5ONNfp2jtIRGeOuiv4nhorqmn1+ppWbgVDURqPPN8pFZdKSfWQsh1dpnlsrtao2t
 /wpe8nf2wAul0mRsXyJq7Ycw3Jwguqg2iKTxZa1I1TuaQvXoFEAd8JBp9BaHiclqwQDL
 oWC5P8c+4EPLIKUuYLZ9gdh4atxPr1mrm1kwyuEXfKiwvk0m9Z3xooqr6GFlkD2P6khp
 xKdAAYZP68lsnfPNLBUjEF9j3CwiS0fpDzpSmlytcKANVQSAPQ6LMpYq2emrSnfs2NKs
 yt2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797651966; x=1798256766;
 h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Oef9WmTk3vqJDt1f7TNCBQ7XG8WUU0B0T5ItbWsRDSs=;
 b=qfVfOEjQOjOR8t45mkVcba2e1Tpsq66pAiKIUP8jZRjD7fzxQh02BZ1bvNv7NoGqrF
 Q5HVAbGPfIITmxDiMu0E90r3G8AuHyn6u0Ust/oQrFJzwnfM1/NbwrnbeffdM/rXj5+G
 okh/+7rdZgskFCmkRM0MHMWtG6JWa+dRjbQNLgQhcAJOhI62NuPK+u9bQSkgMw4kF05m
 RU6iuAY8MDwoYJweQGYE84HqAH22iH047jz00hLvqUPh6real873B9Jv1AC1i8C8FSRy
 RNy5shuZNJAot+948toGYyh/g6C7560enoAaJn6HMlLFjJicBBtCJOlqtfdl1ZTOnYu9
 WJjA==
X-Gm-Message-State: AB4q+uHkHIOienYCqx5/LRlRPtmf+yPonnVIRUTUZ+syLUOD512ykFha
 Lzq1Kq6YLQUDvilh/yhvogQOPphEitQltAIFSychbS1KcEdOTUrrs9XcDFCirBmRsEmsKQBFJMp
 1CrWEeM7oWl7tfMqWHUM26agp5jy4QIrF2Lmf
X-Gm-Gg: AZFdTZei1xsOyDNZckA1i1sYK5vWaFpO6iAKTinAvXBouJj62znMI+Z1UhAdWVe3bG9
 B0AK++GPlEsrPC/KInlOeg707OM2gfWQ65zOqce9JKmehl+pVQZVhVFH+DOy1uGl0PPFZszej1X
 /8darQRgcVgXBbmTSNfOO+IzYnoYgYP8HE0RQV+nlV+KQLbvs9tmICJx5NYxBQxz1TiBmGxAUrw
 jCdfRfeAJcbeZ6UkTsXjrnZ/1Tw2TZ0UYtrqfNuafPEH7UJ4NBX+Hj4K3BTefIfVgcUnWU3uZCP
 +fzIrvAvMcttCNWRuyxROHoiyTUmR986ZexJt0LgQx53Ky4YB757CzxFcYgjbxPT96RzDp373Uq
 ZRDCGO2YH+AXRPtDttion6maC5BX0kUjNNJ9xiWFOTiO1utxGYe26/LN1OaU=
X-Received: by 2002:a05:620a:408c:b0:94a:9a6f:a9d2 with SMTP id
 af79cd13be357-951dd4bec76mr118098585a.46.1797651965738; Fri, 18 Dec 2026
 19:46:05 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: =?UTF-8?B?5a2r6L6w5aiB?= <chenwei791129@gmail.com>
Date: Sat, 19 Dec 2026 11:45:54 +0800
X-Gm-Features: Aa3M54qPHymrKM8WX3PWz11hEraqMZkb3xaMiUTBU25jp7Ih3KX21NHjrQmaZek
Message-ID: <CAHjAkRQ-fgj0nTzK+87thM_copPFzSqyun6PdTpjvf3SqfV8ZA@mail.gmail.com>
To: openvpn-devel@lists.sourceforge.net
X-Spam-Score: 0.1 (/)
X-Headers-End: 1xelOd-000000001Z3-3sd5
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
