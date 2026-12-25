Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D543606A31A
	for <openvpn-devel@archiver.kernel.org>; Fri, 25 Dec 2026 17:57:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=jjsw5qhM;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=eARF7+n4;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=WnPzTZfs;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=We9iw0hu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=lUjKRCKozs8gOl+eUPcpthIlg3BXEu2twrvpoL3+5RE=; b=jjsw5qhM5986YG5fsZ1BvCSnED
	2lSwTXdkCltWEU4oN4bDaAbejCzTJh7prEC+mbjac2jr8XefQi9krOW6VHhcHWuiinvOVB3mr+sZ1
	pJYtvKNvDmyK1uMNfRB6T1PYs53YRsELUUXYUdvoDiTY7DUMGlTZCv5KxeopS5wrIVG8=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xh9Xc-000000000MH-3tD5;
	Fri, 25 Dec 2026 17:57:20 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xh9Xb-000000000M8-3FIW
 for openvpn-devel@lists.sourceforge.net;
 Fri, 25 Dec 2026 17:57:19 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=UXg/vvNVgjlyhWM5LXAZpiHtM+nSOIIqBuHbN0k8w/k=; b=eARF7+n4h/9NRf5Qrhnd0tKnZn
 W5tdJJhcK4phTBW7MQKLQrQLfZ6KgmZSAx2YZWARvvakkDez9GqxRJebtMZbvGNoqtqkDx3p3ntcA
 ZyQtr44OXKJik87Xp5h8oUPhO2kZJ647sSNeO8G4mYOiSomIC2zkHJP/bvxr73QRes7s=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=UXg/vvNVgjlyhWM5LXAZpiHtM+nSOIIqBuHbN0k8w/k=; b=WnPzTZfs3A68ywsfHQsIqaB3Oi
 G96rv4Y560CGodUcpfF7CBsBJXQViEbUAhgCeNyWNfS576roWkPy3DoXiK74JvvA+8AyMG6isvaNZ
 c3Z/ElKkK20DkXGHR/8Jo6n3slAoXKsy2nD3S95UWRkRisuHsysfhKh+vX9j/OihaM9w=;
Received: from mail-wr1-f44.google.com ([209.85.221.44])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xh9Xa-000000002r4-3gHl for openvpn-devel@lists.sourceforge.net;
 Fri, 25 Dec 2026 17:57:19 +0000
Received: by mail-wr1-f44.google.com with SMTP id
 ffacd0b85a97d-4ef905a69b2so2279360f8f.1
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 25 Dec 2026 09:57:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798221432; x=1798826232; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=UXg/vvNVgjlyhWM5LXAZpiHtM+nSOIIqBuHbN0k8w/k=;
 b=We9iw0humeaIHzoAFFhspyVoOmDlYv/vFPvZtOwni3Y3loPhfBS43woa6FhtQBnjfl
 dwHBvHyEZBeeO1CTIO9h+qABrMJZmzVnYDupDVj8gPPfW6344sQGdgRDxDmEkyMdzvx6
 FZSfmjM2i0UN6ZWJope0411DJJOCW9Iy512o1NVpbdBZQVeSDlv7w7FO9wrkLlch1Ukv
 rzUsGUmMVA9MpYatOWmfNfZQPTp9WQQfEUo5Gb75vMbcx5lU+LP5kD0qMQWB3pVDmVba
 xLvUySuJZWUeq4H4ENBM3QmfCgyW1522egZvWg36zabpjtCxpzp3L+J8KmlparGbB99G
 zGuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798221432; x=1798826232;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=UXg/vvNVgjlyhWM5LXAZpiHtM+nSOIIqBuHbN0k8w/k=;
 b=ETVB4nx/mIFIlGa5d7QzsWIhFBtdn45+8IgFniU5HnCFPcFRN0XEMx3OrW7Bi/3sA2
 EZZPMwiCepIIxUOACYxvv3uSXN3PARIONVHOO/i1FpVuuNY1vVO1pnAjQKBL1uGvqPyg
 Bc4KP67tdDQViU+DbgYGpd6KnSp8pxz4GDlMgBOM6mhu2MNapO7hKIaspqJ/dBDdw1/6
 /8zDULYyQxfyzTeDnADJC2qdJvFIYLRhgGe8ceHfC9pf+uCEMTowqfjKy5X7sr/bYAdb
 zl34dPnaox3pQURz3dtvzEVDO4mInvVnhCj6inEuOpj9Snb3ofl0sLKcuRkafkrcFQbH
 zBqg==
X-Forwarded-Encrypted: i=1;
 AL+hErG5uwUzcftDsv8MkPJvcLC2gnCrhwlXn3A8+JADLW+k4/8zE3/JNgmW3nwGyFXtDCVrRkPPlG1y23QsSIVf@lists.sourceforge.net
X-Gm-Message-State: AB4q+uGcdIqX3P9UanJNO1Sj37lXOMTJdfJ2HrFZiPzaOTsZkUOA80fm
 pfOlMxP7QWXFqAqZ8TikO6ix94Bn7ebIE7w7F0S6IqktmI+qieV3XBWoTLTnW+HJVjvFWWYiRX4
 5Ub1NnTR41yoE2yrixpzDjL2KNh0yF7YKm5ysQhfpB6adRc1auy5kn89PnFs5gE7XdmkfEIwj2I
 LNg/FaxQ==
X-Gm-Gg: AZFdTZcsgQzt1tQ3rdzPJ/MI7igKeb+AcMx53cXo3boQWJPBCBHc2PDfVRc/242teCT
 snuV9oSol+fnoBT+dnfaVAG9eVdsJ17d1/3FC3iX0jv1R50PyH8jZJqjTlf8o6D+YKiIzQQZYoT
 s2PlBoIVd/A7VxQccvhsz1YKJUMp9/ro2UHWj0m+4nn8u0QQ0i0FBj8YfdA8ou5uw9C22PlBppR
 vxT/fhpxomEgE6cVFzM20LK2pYDsR3Gugfr0q5oTuMAB81T4AoScYuQRrrKtxJPkodbzQ5BBD8Z
 TpPcRJMNLX0yAoGgSSG2a5HjZcBZ7J9mQ/tuVbT3iQJhKxb+CTY9Uzm0T9eW76Zi+Vjs0XN7Aq1
 Q/z6DL1wMNhfhyZJnLPaXehftmmC1ApxyoEyiMKfh9l4flwlrAfmkcpmWx/8mD20xVzjstKg5jr
 Ce+6ncvVo9YzHrTFmVSdSz4mewejRfQ8ZCpdT6ffR+0ievpDN18GK8pGWFORcMf82GKSjAkJmJE
 fgCNRRy+g089x0R5uOrEI7S29+y/MVq6CJf8JFHPLLcXB3QdhozoYi2dXpD6iKrOTUUiflP4Rw8
 G4EpIBJL51oaAKDbIulI1l9v29ed1T90wPYVkG1CmjXqSTqc6QIwAvHzpB/3I6n8pmh/yvkbdyd
 vKKHcbvlJoseOqSR8Fjhq6OfzGgG5EiaBtNXpK67yhvQUacPcDBlG2DN3BrXPi4pPmPVw54acFT
 8GbfnZhojZl3FUqd9XJeclRIp/ZqJYOvtMOPCSrQ==
X-Received: by 2002:a5d:64c9:0:b0:4f0:42fa:8b5a with SMTP id
 ffacd0b85a97d-4f042fa8e31mr19658315f8f.3.1798221432159; 
 Fri, 25 Dec 2026 09:57:12 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eff4c22bf5sm27926849f8f.54.2026.12.25.09.57.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Dec 2026 09:57:11 -0800 (PST)
X-Google-Original-From: "Nexory (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 25 Dec 2026 17:57:11 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I738088e6f36e8d0aa455a10f44e9957b1cbee527
X-Gerrit-Change-Number: 2477
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2477?usp=email>
X-Gerrit-Commit: 3dbce28a5296eb2411c2e7870c11146e956673c0
X-Gerrit-Comment-Date: Fri, 25 Dec 2026 17:57:11 +0000
In-Reply-To: <gerrit.1798191887000.I738088e6f36e8d0aa455a10f44e9957b1cbee527@gerrit.openvpn.net>
References: <gerrit.1798191887000.I738088e6f36e8d0aa455a10f44e9957b1cbee527@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4MTkxODg3MDAwLkk3MzgwODhlNmYzNmU4ZDBhYTQ1NWExMGY0NGU5OTU3YjFjYmVlNTI3QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <8fe729ad627a107278c04949ad9dc14d9b2b3782-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.0 (+)
X-Headers-End: 1xh9Xa-000000002r4-3gHl
Subject: [Openvpn-devel] [L] Change in openvpn[master]: ssl_mbedtls: support
 --tls-ciphersuites
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Nexory \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: NexoryOSS@gmail.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Nexory \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============3170871045707701075=="
X-Spam-Status: No, score=-3.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3170871045707701075==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="gyClJ48Denw="; charset=UTF-8

--gyClJ48Denw=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Nexory has posted co=
mments on this change by Nexory=2E ( https://gerrit=2Eopenvpn=2Enet/c/openv=
pn/+/2477?usp=3Demail )

Change subject: ssl_mbedtls: support --tls-ciphers=
uites
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch =
Set 1:

(1 comment)

File src/openvpn/ssl_mbedtls=2Ec:

https://gerrit=2Eop=
envpn=2Enet/c/openvpn/+/2477/comment/0bf9c42a_94f67bf8?usp=3Demail :
PS1, L=
ine 222:  * TLS 1=2E3 cipher suites in --tls-cipher replace the TLS 1=2E3 e=
ntries as well=2E
> This comment is hard to understand=2E Cna you rephrase =
it? [=E2=80=A6]
Done=2E The comment now says that the function combines the=
 lists from `--tls-cipher` and `--tls-ciphersuites` into the one list that =
Mbed TLS uses=2E



-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/ope=
nvpn/+/2477?usp=3Demail
To unsubscribe, or for help writing mail filters, v=
isit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageTyp=
e: comment
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: =
I738088e6f36e8d0aa455a10f44e9957b1cbee527
Gerrit-Change-Number: 2477
Gerrit=
-PatchSet: 1
Gerrit-Owner: Nexory <NexoryOSS@gmail=2Ecom>
Gerrit-Reviewer: =
Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <openvpn=
-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-open=
vpn@rfc2549=2Eorg>
Gerrit-Comment-Date: Fri, 25 Dec 2026 17:57:11 +0000
Ger=
rit-HasComments: Yes
Gerrit-Has-Labels: No
Comment-In-Reply-To: Arne Schwab=
e <arne-openvpn@rfc2549=2Eorg>

--gyClJ48Denw=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Nexory has posted comments on=
 this change by Nexory=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c=
/openvpn/+/2477?usp=3Demail">View Change</a></p><p>1 comment:</p><ul style=
=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; padding: 0;"><p>=
File src/openvpn/ssl_mbedtls=2Ec:</p><ul style=3D"list-style: none; padding=
: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bott=
om: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2477/commen=
t/0bf9c42a_94f67bf8?usp=3Demail">Patch Set #1, Line 222:</a> <code style=3D=
"font-family:monospace,monospace"> * TLS 1=2E3 cipher suites in --tls-ciphe=
r replace the TLS 1=2E3 entries as well=2E</code></p><p><blockquote style=
=3D"border-left: 1px solid #aaa; margin: 10px 0; padding: 0 10px;">This com=
ment is hard to understand=2E Cna you rephrase it? [=E2=80=A6]</blockquote>=
</p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-wo=
rd;">Done=2E The comment now says that the function combines the lists from=
 `--tls-cipher` and `--tls-ciphersuites` into the one list that Mbed TLS us=
es=2E<br></p></li></ul></li></ul><p>To view, visit <a href=3D"https://gerri=
t=2Eopenvpn=2Enet/c/openvpn/+/2477?usp=3Demail">change 2477</a>=2E To unsub=
scribe, or for help writing mail filters, visit <a href=3D"https://gerrit=
=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope it=
emtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"acti=
on" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=
=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2477?usp=3Demail"/><meta ite=
mprop=3D"name" content=3D"View Change"/></div></div>

<div style=3D"display=
:none"> Gerrit-MessageType: comment </div>
<div style=3D"display:none"> Ger=
rit-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: mas=
ter </div>
<div style=3D"display:none"> Gerrit-Change-Id: I738088e6f36e8d0a=
a455a10f44e9957b1cbee527 </div>
<div style=3D"display:none"> Gerrit-Change-=
Number: 2477 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 1 </div>
=
<div style=3D"display:none"> Gerrit-Owner: Nexory &lt;NexoryOSS@gmail=2Ecom=
&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;=
arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-C=
C: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<di=
v style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@r=
fc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Comment-Date: F=
ri, 25 Dec 2026 17:57:11 +0000 </div>
<div style=3D"display:none"> Gerrit-H=
asComments: Yes </div>
<div style=3D"display:none"> Gerrit-Has-Labels: No <=
/div>
<div style=3D"display:none"> Comment-In-Reply-To: Arne Schwabe &lt;ar=
ne-openvpn@rfc2549=2Eorg&gt; </div>

</body></html>
--gyClJ48Denw=--


--===============3170871045707701075==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============3170871045707701075==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============3170871045707701075==--

