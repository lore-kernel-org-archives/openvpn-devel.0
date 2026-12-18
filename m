Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29FE3606A332
	for <openvpn-devel@archiver.kernel.org>; Fri, 18 Dec 2026 12:46:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Qf8W9Kqv;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Ipi2C+qn;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=TGcfh0fy;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=R5jG920B
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xmiblnqygNDERI/OSII8FZ4YTRzHDoJz4PPBlpdOWkU=; b=Qf8W9KqvLD2mIc7xeNxZ8uuPQg
	PukbeKaJ+SGXR2ElgHGtWM9u+XTbKghH/Yni+oLL0Fmt+Vk4/XZ097v8qfMyy91To0EB62EeXOAPQ
	acMxXuWM3OM9yXqJMKYa6g1NR8sNdWKVqDJHVVkxrFGPDHKJo7fH56LBw1QPufwxFgYI=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xeXMI-0000000045c-2vBm;
	Fri, 18 Dec 2026 12:46:50 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xeXMH-0000000045O-2W0N
 for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 12:46:49 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Ojww9Yt0vgPpjrbaWFO9qcE/Gq9+OtWbKb4j3ugsxE4=; b=Ipi2C+qnv8U1qjXFu44EV5b4hi
 ZBrsz2D3pCQcXXwuVq9bILdN2dHP+qTfZy388hkYaeTyQ9Eb4oFpa8+yoY/jFCFkyjRk2EzA2EZjk
 PUtuqXbmVpgdgWNGM/9C0FGPHi05qz5K+HKYbcy+TWqkF9AY8AlxROqI1izRPAd/9nYg=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Ojww9Yt0vgPpjrbaWFO9qcE/Gq9+OtWbKb4j3ugsxE4=; b=TGcfh0fyJjbVMY9+iPZaCySGCB
 uoGLWx4ZDNTMpAbTp8A3o74igUEm4t2FUE26cZ9f7zmcj3CbSrttSf96A4BPgWT9HoIxj19NH/XLT
 +PWRYAVfPZeWXq5lQ+zSNTIy2GvifVg/K3Cpp1PKqtMo8OoGHMYEKWXchE/VkSWVtcbw=;
Received: from mail-wr1-f44.google.com ([209.85.221.44])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xeXM1-000000005hT-1qHy for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 12:46:36 +0000
Received: by mail-wr1-f44.google.com with SMTP id
 ffacd0b85a97d-4ecbcb9b17fso931254f8f.0
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 18 Dec 2026 04:46:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797597987; x=1798202787; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=Ojww9Yt0vgPpjrbaWFO9qcE/Gq9+OtWbKb4j3ugsxE4=;
 b=R5jG920Bl/ksmuMoz1hFnTkpU3JDlP7tQK9UcOKdYb4wZp2Kffh5MFB8CyRmE7Sl6r
 ydIcy8X7Dz9yVGc0M6bSJlZOVkBAbBA19tJk223Hpb6Y+4eTiff1ys6HLkFFlcHeapO9
 KiQnhKE7lR8lY4jNYD7/rRy2/DQMLKjWQFVb/95jRBrhI8acW6Aypaf32QBhFMxvrkis
 bRIJ6T0or/d4HzyNW/EYr5/34hdW4TFydx/GJ0nJEus53hYSbvMkbdnkUOyPy+co/4Wl
 UYRACo31eZ2s2lKVS1qftEJWaggEpt2Qdn+DG/3O76JaxiFyNo05SymyEYZfnyuSnZZV
 SNKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797597987; x=1798202787;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=Ojww9Yt0vgPpjrbaWFO9qcE/Gq9+OtWbKb4j3ugsxE4=;
 b=sW6kHr+zDv2Wmn+My8irvSHXKIOSSglz6VB7u26V1woMKopZV6fYf9vWeLxIi9CCA/
 oN6DGlv3WHHfxymK0hQ0Wbp0Pro8yxe4bfg9kH7HqrWItfIY7iOJnXfYth8oaHOx+gIl
 SU37bEMBdtYc/4A474DXWNRbg46/4TTsQk0TD733ymMdP4R6h1V63ZKh8tbYR4YP8Kgt
 M2oVq/fMKFavbNjHI1+PHzZUfRFOCQ1+HT4XBrqXz6TfouTgObLT5NOcLxaj0Y4Soaye
 L6mKRGgKq/iWgd4rlE2zU9g44oz/GttHOl1ph8wNVFhvPqfzxL0sN/EiDti42S4PZpf2
 wR+Q==
X-Gm-Message-State: AB4q+uGPa3CButi5PcvLqdtH66iRS7XXDSZAk/AWSS1EZ0fWme/jq0Se
 BEfXeaMLJYud5xgdR9IX+/ayhTmBFkGsl4KfayGIYAvWWrq7KRfqGzJKKiRKT30qeNPz++Phyde
 Bfgb8BnvW0fd/HefsjVQzclSBXemdtlI8uaRuw3eFahrl18gqJIloNKQXkBW9VDvMTtjaDYBmTZ
 pkWVTjLA==
X-Gm-Gg: AZFdTZdiT3UQaCxwYLF5kEAxrgleCucpb/TTitFGrQ5kRVYwqgDaUig88+AZLOxyUlc
 TDH8Cxw8bpqR711VMhDqJinDkAXTBzhFPRtBkKxHhzQP2SqgsdZDuk1Pyf753OLhHiNaoRK3jzv
 VdL3TxYKoN8K3o7nGnwqAZg30NjbJIkA5rsEGnhcPyCcgBm5BiMQsrkaM+hmcqf5bBRTK93L0Ny
 yEOpeusu9NE/h9um2qMoU8GkLidfCEqnLlY578TCoJSbZ85FubM/771EQRuRyUlLmGAthT45X0K
 3oMMt/HoTTT/fZDFgr9RNFqg3lOp1ZFxr4StZ1A9wcccArh9w5KtNd5SoUuDWnN4Yv+S1yq8chZ
 RLdsuSdnRAJMDd8SIor4d5kkotevsEeWmIogx92clzr8bBCr6stgx0/xf2kzKELdfW9ImRUYlZA
 qjPNGtICQsfoMX3ofITMDQjrsBa5+bOcIyTbSmz+udEB7nj4Hd5JXYj7LzB0Le7xOWW2O/rZo3K
 sSQOoiG56dRE9i1Xv1O1Ov1CalT9p76nHmGZIewwcBfOuwnoiBUpRWWZk0149eERv8YdumZ8MZI
 ilCM4cy3YuWMAJk+ReSWEO8+tTTe9qrHzGvN0m2BcWzq44z4LEs5vs7HOGL1ZbXrYm/W4g5OGlh
 0EweK8V9UYV6tdoOiOzX2L4zwgAWpfetQp5bSokRQskRs3G/Rt0JMfgGAhP11IoJkfWDSPP69Vy
 X9GQXyDMha83lgtD+gns76Vn4CaYoDicJbGl1T+A==
X-Received: by 2002:a5d:64c5:0:b0:4e8:f317:f843 with SMTP id
 ffacd0b85a97d-4ed709e9683mr3053428f8f.9.1797597986591; 
 Fri, 18 Dec 2026 04:46:26 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eb38a70583sm15385482f8f.15.2026.12.18.04.46.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 04:46:26 -0800 (PST)
X-Google-Original-From: "Arne Schwabe (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 18 Dec 2026 12:46:25 +0000
To: Max Fillinger <max@max-fillinger.net>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I96aa3a680b3acdf53b28ee379a99570329650e35
X-Gerrit-Change-Number: 2442
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2442?usp=email>
X-Gerrit-Commit: 3f957a7326bfe7248593fe0cb7b0dd1d6e1045af
X-Gerrit-Comment-Date: Fri, 18 Dec 2026 12:46:25 +0000
In-Reply-To: <gerrit.1797424618000.I96aa3a680b3acdf53b28ee379a99570329650e35@gerrit.openvpn.net>
References: <gerrit.1797424618000.I96aa3a680b3acdf53b28ee379a99570329650e35@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3NDI0NjE4MDAwLkk5NmFhM2E2ODBiM2FjZGY1M2IyOGVlMzc5YTk5NTcwMzI5NjUwZTM1QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <e6ae7196c7e7f7b2575b43b117c08d52ddab17a6-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xeXM1-000000005hT-1qHy
Subject: [Openvpn-devel] [S] Change in openvpn[master]: Fix --show-tls
 output with Mbed TLS
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Arne Schwabe \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: arne-openvpn@rfc2549.org, openvpn-devel@lists.sourceforge.net,
 max@max-fillinger.net
Cc: "Arne Schwabe \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============1780607643701474198=="
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1780607643701474198==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="TlSUVDm8VH8="; charset=UTF-8

--TlSUVDm8VH8=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Max Fillinger=2E

Arne Schwabe has po=
sted comments on this change by Max Fillinger=2E ( https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2442?usp=3Demail )

Change subject: Fix --show-tls outpu=
t with Mbed TLS
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E


Patch Set 1:

(1 comment)

Patchset:

PS1: 
This improves the output =
of show-tls but is still not the whole solution as tls_ctx_restrict_ciphers=
_tls13 still refuses to set them=2E

But this can be done in a follow up pa=
tch=2E



-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/244=
2?usp=3Demail
To unsubscribe, or for help writing mail filters, visit https=
://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment=

Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I96aa3a680=
b3acdf53b28ee379a99570329650e35
Gerrit-Change-Number: 2442
Gerrit-PatchSet:=
 1
Gerrit-Owner: Max Fillinger <max@max-fillinger=2Enet>
Gerrit-Reviewer: A=
rne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-=
devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Max Fillinger <max@max-f=
illinger=2Enet>
Gerrit-Comment-Date: Fri, 18 Dec 2026 12:46:25 +0000
Gerrit=
-HasComments: Yes
Gerrit-Has-Labels: No

--TlSUVDm8VH8=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Max Fillinger=2E </p>
<p>Arne Schwabe has posted comm=
ents on this change by Max Fillinger=2E</p><p><a href=3D"https://gerrit=2Eo=
penvpn=2Enet/c/openvpn/+/2442?usp=3Demail">View Change</a></p><p>1 comment:=
</p><ul style=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; pad=
ding: 0;"><p>Patchset:</p><ul style=3D"list-style: none; padding: 0;"><li s=
tyle=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><=
a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2442?tab=3Dcomments&am=
p;usp=3Demail">Patch Set #1:</a> </p><p class=3D"blocks" style=3D"white-spa=
ce: pre-wrap; word-wrap: break-word;">This improves the output of show-tls =
but is still not the whole solution as tls_ctx_restrict_ciphers_tls13 still=
 refuses to set them=2E</p><p class=3D"blocks" style=3D"white-space: pre-wr=
ap; word-wrap: break-word;">But this can be done in a follow up patch=2E</p=
></li></ul></li></ul><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2442?usp=3Demail">change 2442</a>=2E To unsubscribe, or =
for help writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2E=
net/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"htt=
p://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=
=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://=
gerrit=2Eopenvpn=2Enet/c/openvpn/+/2442?usp=3Demail"/><meta itemprop=3D"nam=
e" content=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerr=
it-MessageType: comment </div>
<div style=3D"display:none"> Gerrit-Project:=
 openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<=
div style=3D"display:none"> Gerrit-Change-Id: I96aa3a680b3acdf53b28ee379a99=
570329650e35 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2442=
 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 1 </div>
<div style=
=3D"display:none"> Gerrit-Owner: Max Fillinger &lt;max@max-fillinger=2Enet&=
gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;a=
rne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC=
: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div=
 style=3D"display:none"> Gerrit-Attention: Max Fillinger &lt;max@max-fillin=
ger=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Comment-Date: Fri,=
 18 Dec 2026 12:46:25 +0000 </div>
<div style=3D"display:none"> Gerrit-HasC=
omments: Yes </div>
<div style=3D"display:none"> Gerrit-Has-Labels: No </di=
v>

</body></html>
--TlSUVDm8VH8=--


--===============1780607643701474198==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============1780607643701474198==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============1780607643701474198==--

