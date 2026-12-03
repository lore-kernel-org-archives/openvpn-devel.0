Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1651606A32F
	for <openvpn-devel@archiver.kernel.org>; Thu,  3 Dec 2026 14:16:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=DxJivVkS;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=ZmRObIKf;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=jN/3+CSt;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=atyZUjQq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=kMw1uCHek6vKKMlwklhkZY16mb2A7IYCWlL3MXL8nYI=; b=DxJivVkS7+LcOIc6lRmoU6gp0P
	I+/mYnxoW91WLI3uaobKfgJuy/Ts2USfiWoLUff/TVOZQ+rVfX3gwwRWlXx/QToIhKWla4xgNm3vT
	j0Qvso/I1dtM9hk0PYyjBG9hEueQKcbCKv3TGi80rp4t7zW91x5TH+mx+eCdFsmHMbdk=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xZ7bO-000000001Mh-1aJq;
	Thu, 03 Dec 2026 14:16:02 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xZ7bA-000000001M8-2Q1G
 for openvpn-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 14:15:48 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=t3KECeqsIXey9BUILDe+/A/A0+lVvLMtaG/VzjL/NSc=; b=ZmRObIKfmfSuyqYAqrI/cwTK0m
 FRSNpcNiHryGHuOqAsM98lICCu7Z/kXp02Tu5HrVXcOEDD5PNGkP9kKV0TPe0L/4K2AaIEDpwDjq/
 sG62yujSKExUASbqR6r7d+et/uGDGQs59LPDwZPOGmXN0dxULyjxWPBjEl2jHPc/9Vb8=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=t3KECeqsIXey9BUILDe+/A/A0+lVvLMtaG/VzjL/NSc=; b=jN/3+CStyPGxviSqT+SzjBdp7G
 ef24qcrF9GjiNz818/VwL3JGuF5vgVV28wW8vRWVzZTXw7WCmsreK+E+OgTw30syOp7/JBZoNUAzz
 FRWNWkAUiQqiMBs7cs0VKQoDidwTYo9cm5FqMDSTqZkRbabb6rNwVt5OGvZ8PLNc2Jvc=;
Received: from mail-wm1-f42.google.com ([209.85.128.42])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xZ7b8-000000003Dr-1lEl for openvpn-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 14:15:46 +0000
Received: by mail-wm1-f42.google.com with SMTP id
 5b1f17b1804b1-4a5177d78c7so149351505e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Thu, 03 Dec 2026 06:15:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796307340; x=1796912140; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=t3KECeqsIXey9BUILDe+/A/A0+lVvLMtaG/VzjL/NSc=;
 b=atyZUjQqIFb+mqp0TovBj4RAjHTqgzMJejJ4vH5m5oSZ+nW1vvoJebkRGhI+GL5kcj
 JzOqsKr68FDLBFW1QAELoenCdT/jZWrIpeVXf9L4aXjYg4d7fDYLC1B339Aem+mDKZ4l
 h6I+rSCvJ+PNEsipE7xQm+hlJgRCxSVTJQyjRXaS4oDnG6dt2otZzMY70DWph7BP9Lhr
 vfsqdNq/Pv938ld8+mtepv3hMa/hobqHde9ZKbJISdXHKPr23zrH7erGOvkfKtBjGonM
 oVEloluWOkyRIZ6ZV0NUVWJ3Ja/4erbS2R5okj8KhRvv8cQWDZi31PUylnkK+yLZJe8q
 sCLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796307340; x=1796912140;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=t3KECeqsIXey9BUILDe+/A/A0+lVvLMtaG/VzjL/NSc=;
 b=STp1eInF3Q0al/BUDMUZoz5eRedAbogfToN4QT88LjV3SkLkkRqvbD8lXh5WuVApTN
 khfru7ZG8BFGVR5+ORmqPLIX/IJ9jmAK32LVWGxQg6J/XdPPb59QXvUMYPosZV60TkBQ
 tvsicyjKXLQ0AglemQJ3gYNSXcrFcdDWzYaCE/Ue+6lvQVZN83Lg+kuTAAHHurUw3Ay9
 3cAnf/qBX7+wbYc5yRn3k468yopxgB25pLy7C9zz5dGfpWqWF6NT7lUqdaEvWTRYH0Hn
 TEIE4OuX67pC3ZoPd+bFwzDKP3xKPSnVuzyCenw9cSVpHxuGgOmMlvGBc2rEUf8pgge6
 Wx4A==
X-Forwarded-Encrypted: i=1;
 AL+hErH2s8SPbmn7iUdMkdegH0yh1c6+WBT1fHfLmnHT7E/8b0h4xNb4ZXkE3smb+Qy9vbMtNZx7ayusR8vAcFUA@lists.sourceforge.net
X-Gm-Message-State: APuU4Z/FH+xQC2EIfkwapo74e3E6//7/FCo85llolJOwDaVNlq+p0Gam
 cFDXLEP2h5GmYcpVKezZiS84Ge458I3QwgQwgyMrVQrMG1Ni9jwSqQxAoRq3TWYh2uHo7KjRJX1
 xFPcU9BM6ZFTouI29At2gAuYMbVfi9/By6Sio/cerZEnJ1zIefXXTCBKrVrZZ2utF0gWAn7/8ar
 hAN2qOAA==
X-Gm-Gg: AZFdTZfuDXmDMHAofS8DEdns1UDOHDCR/qcVaYqLF22U9xy4a/rrYgbyQZUuwzFV1Mh
 8xM6HmhNXxhcjy2ykueQLZgGJR8yj4sa5gaeGpioyVQKyHAXnaUJb6MOhK6XE1IighEE671/L95
 NAgWeuQAQzH9fC++TvnaEya8lPUo0WtwI1yk4cRIsfJXTiD4pp0hOl6hBWSc8xxWqd53VYYAzAJ
 YSVhYNi9OeL78Yy9rGCINNt+zbyDWqURLi5aKSjq2fFkF8bLez3pMLgRFap7O0s2y9YRBk4ccZP
 cJYiPPGLuF5bm6M8gdJookRzyfgWyw2POGj5C3FsHsUv6UU54FBLh/VOUYR+jAHXn3aMGECFH5h
 SmTAOm51pfQwvyAPBqUjOXQpLoojVCcqRog6Q4FkzZ2axOT5jV7+rGUQUV0VeEskmPkNF0Spw9I
 tcnB310Y6lXN1hkEfPqAEbvup1E+0uR/8QHt/yo2nMiZLKhEoqpiLND/iLFdRyQxP71FCfp4B7A
 2MANZ3w4rUEGZu+SL5ZoEJvqJjFng9I19fsD+BzqaePEgbOK5r31fxddBmfhyt3I2haaCSgwceg
 dheRo8V+oKGWoloTVZM1N4tbI+QFRur8Zd5JJFVIRLudRA942b8z32dMqYu8HzgFq6VtSpGjyyx
 GIbrfS+YuRLaCKUh5DfdmzhCVZgJXKnbcHXM2l+WyX36TBgm53NuO5J0fZAqTlkKVRnc3M3p0+7
 ClnatMcWQsJNgSbg==
X-Received: by 2002:a05:600c:c094:b0:4bb:e5d9:d50 with SMTP id
 5b1f17b1804b1-4bbe5d90e62mr21601935e9.27.1796307339501; 
 Thu, 03 Dec 2026 06:15:39 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe0032c82sm86206975e9.1.2026.12.03.06.15.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 06:15:39 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Thu, 3 Dec 2026 14:15:36 +0000
To: Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 4
X-Gerrit-Change-Id: Ifaebb8f5e7245c505a29c87f917f92bf16fa8027
X-Gerrit-Change-Number: 2394
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2394?usp=email>
X-Gerrit-Commit: 1d8cd081a040e9c0b0b2299d402df1e304a59bca
X-Gerrit-Comment-Date: Thu, 3 Dec 2026 14:15:36 +0000
In-Reply-To: <gerrit.1796230718000.Ifaebb8f5e7245c505a29c87f917f92bf16fa8027@gerrit.openvpn.net>
References: <gerrit.1796230718000.Ifaebb8f5e7245c505a29c87f917f92bf16fa8027@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MjMwNzE4MDAwLklmYWViYjhmNWU3MjQ1YzUwNWEyOWM4N2Y5MTdmOTJiZjE2ZmE4MDI3QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <c460308fbcae7fe02d7aa5d0085929d990d4cdb6-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xZ7b8-000000003Dr-1lEl
Subject: [Openvpn-devel] [S] Change in openvpn[master]: unit_tests: Fix
 build with CMocka 2.0.3
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= via Openvpn-devel
 <openvpn-devel@lists.sourceforge.net>
Reply-To: razvanc@mailbox.org, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, frank@lichtenheld.com
Cc: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============3355401846089362760=="
X-Spam-Status: No, score=-2.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3355401846089362760==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="k9nOBo3mhas="; charset=UTF-8

--k9nOBo3mhas=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Frank Lichtenheld=2E

R=
=C4=83zvan Cojocaru has posted comments on this change by Frank Lichtenheld=
=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2394?usp=3Demail )

Change=
 subject: unit_tests: Fix build with CMocka 2=2E0=2E3
=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 4: Code-Review+2

(1 co=
mment)

Commit Message:

https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2394/co=
mment/aa4925c0_81b8a084?usp=3Demail :
PS4, Line 13: - fail_msg doesn't seem=
 to work without and VA_ARGS anymore=2E
Typo: "without any"=2E



-- 
To vi=
ew, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2394?usp=3Demail
To un=
subscribe, or for help writing mail filters, visit https://gerrit=2Eopenvpn=
=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-Project: op=
envpn
Gerrit-Branch: master
Gerrit-Change-Id: Ifaebb8f5e7245c505a29c87f917f=
92bf16fa8027
Gerrit-Change-Number: 2394
Gerrit-PatchSet: 4
Gerrit-Owner: Fr=
ank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: Arne Schwabe <ar=
ne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@ma=
ilbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2E=
net>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Att=
ention: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Comment-Date: Th=
u, 03 Dec 2026 14:15:36 +0000
Gerrit-HasComments: Yes
Gerrit-Has-Labels: Ye=
s

--k9nOBo3mhas=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Frank Lichtenheld=2E </p>
<p>R=C4=83zva=
n Cojocaru has posted comments on this change by Frank Lichtenheld=2E</p><p=
>Patch set 4:<span style=3D"border-radius: 3px; display: inline-block; marg=
in: 0 2px; padding: 4px;background-color: #d4ffd4;">Code-Review +2</span></=
p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2394?usp=3Demail=
">View Change</a></p><p>1 comment:</p><ul style=3D"list-style: none; paddin=
g: 0;"><li style=3D"margin: 0; padding: 0;"><p>Commit Message:</p><ul style=
=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; padding: 0 0 0 1=
6px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2394/comment/aa4925c0_81b8a084?usp=3Demail">Patch Set #4=
, Line 13:</a> <code style=3D"font-family:monospace,monospace">- fail_msg d=
oesn&#39;t seem to work without and VA_ARGS anymore=2E</code></p><p class=
=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">Typo: &=
quot;without any&quot;=2E</p></li></ul></li></ul><p>To view, visit <a href=
=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2394?usp=3Demail">change 239=
4</a>=2E To unsubscribe, or for help writing mail filters, visit <a href=3D=
"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><d=
iv itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope i=
temprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itempr=
op=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2394?usp=3Dem=
ail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<div s=
tyle=3D"display:none"> Gerrit-MessageType: comment </div>
<div style=3D"dis=
play:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Ger=
rit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: If=
aebb8f5e7245c505a29c87f917f92bf16fa8027 </div>
<div style=3D"display:none">=
 Gerrit-Change-Number: 2394 </div>
<div style=3D"display:none"> Gerrit-Patc=
hSet: 4 </div>
<div style=3D"display:none"> Gerrit-Owner: Frank Lichtenheld=
 &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit=
-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div styl=
e=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt;razvanc@mailb=
ox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &=
lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display=
:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; <=
/div>
<div style=3D"display:none"> Gerrit-Attention: Frank Lichtenheld &lt;=
frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Comm=
ent-Date: Thu, 03 Dec 2026 14:15:36 +0000 </div>
<div style=3D"display:none=
"> Gerrit-HasComments: Yes </div>
<div style=3D"display:none"> Gerrit-Has-L=
abels: Yes </div>

</body></html>
--k9nOBo3mhas=--


--===============3355401846089362760==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============3355401846089362760==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============3355401846089362760==--

