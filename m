Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 649D8606A333
	for <openvpn-devel@archiver.kernel.org>; Tue, 22 Dec 2026 16:13:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=DermgRzX;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=JHjXEDxc;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=EfCC7F8P;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=P8Ckh5ur
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=5CJ6hCEfDLitLvUVB1Y8G67+4fbwcQVWb+XFV1FVy7E=; b=DermgRzXSDb6agSvdh5svpsbZS
	ZiUEWXELnM3hRf+0Y+oMDYwbHrW6AY2Ww6gKLVDItG7iPb+m4JcdWptL+3VT6L7h244ebPtyjxNI6
	Opy4eTR1xC46aleBLZWqJDLVArAlwoo3x3zYbLAAe3W892GflYykE4kG+R++gQiXHMmg=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xg2Ue-000000007dG-3Hf8;
	Tue, 22 Dec 2026 16:13:40 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xg2Ud-000000007d8-1h8Y
 for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 16:13:39 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=zovmCb3pwB+fDucEGoizQXyLGzkLWSYjUDXY6W4TUOc=; b=JHjXEDxcwsZfasbycMd/GW+n2w
 nJZ6llIytU6IXD/6VUQXtETEEI/fK8/IkzpJVDLAN7UAYU6ahFgwz1+RWp0cH6F8K4shFqzvd6XcM
 /bTsaH4D/JNHD89tLJnk6L2zu1jowRDKQYarIasZCLYcw7fsrA7MnIdjpp5A0NEJ7Wqc=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=zovmCb3pwB+fDucEGoizQXyLGzkLWSYjUDXY6W4TUOc=; b=EfCC7F8PRZQGDWmBCiKk+WHswp
 zsQXGJfoA/KZTCAtXibeTlPa3nEXdZArzGisqjQTqVBmMTLPkpKuWKCzj3sPUROIdUvVhQEeG/JwU
 KG3K3JVaXd0WXleBd0eodQtyBhAIQwc4lRvE/uSE32UPBQ0OkaaCzr5Tvgrlm0gkCJC8=;
Received: from mail-wm1-f54.google.com ([209.85.128.54])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xg2Ub-000000005uX-3LLg for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 16:13:39 +0000
Received: by mail-wm1-f54.google.com with SMTP id
 5b1f17b1804b1-4bd882d75dcso9207375e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 22 Dec 2026 08:13:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797956011; x=1798560811; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=zovmCb3pwB+fDucEGoizQXyLGzkLWSYjUDXY6W4TUOc=;
 b=P8Ckh5urA5yPfwb5k3qPHmnER2oeq2DF5/i9Dryceiu+wItZMzFlUKBCzkX3wdwzWL
 fgTh07nVIWNObBran24YmdVaEJLa9nur5PMnFKqnGWBGXyd52Wx/TQIsYA54aTCj3wWR
 8Exb8xY5Kndxm3t0V6sYhyNaxn0TmSM8JWytCKF5JFKrloRvxgV0nNZy/D/adWeKIHXE
 Jw0RqQkr20ndaXvudngqmREvH/q9Z4U2PCW96SWIrqK6ZVA2UVK9ibpASYpaBCX/u8j+
 Mh9MoyoCuDrFKMepalfiI8RuvW4corjj5MLT/wlCKzQkKQz1AlIxOrBB9gSj9zaq0yFO
 h72g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797956011; x=1798560811;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=zovmCb3pwB+fDucEGoizQXyLGzkLWSYjUDXY6W4TUOc=;
 b=vARDTfbX1+5X1DH7GusY9Pq8abvsOZcFE5bOyHrBDQ8gtxluWW68n2JEvDkvF8oNQE
 RQ0O2kElBUGRh/0aLWkVj1OhX18+dy7Vf1jpAEyJG7L9BfuLl5rWS6SsC10An4MwJtNG
 PRgn0OqLJ0KIBOy+ExUkJwWUp0n9OZJOO80XVKLmDf8HiPrXkWNBSrSkIH9r1HDo5PWA
 GYhSp6y9JwBz3utcc55wPpg3Z+S1viM2ty1cdMKYCBhFURnfvTvRRrhPOwjuJBgBznyv
 NVCTF04CaWUhWFIStBXRYZGx1ypDhPUxRXs9Ztvlgvm3w5D0vR/LI5swYzl6ZdQbehvP
 NbhA==
X-Forwarded-Encrypted: i=1;
 AL+hErHwNQs4CC2kHybrb/RVcDVTus+GroLOVzzHJqmiF/Wj6SgOtWDR+WJsgx93B07+9h7eC1qexI8gK/eURzM5@lists.sourceforge.net
X-Gm-Message-State: AB4q+uHHmN54y/651eaaqCGPkJL6bI5qJnyJc88nVkMDRlDEV+A5bKqw
 i+cJVRF8PeeJynHIQMf5JdtFbgLEu8FMaQqX5bx5t7drYwSH8jyb3JO1eIrfpE+dmNTu2jXJ4VX
 J6lIHeW+AJkm0QSxvl5owUjV2/QPEpKUqGK50MznjNryPvKxoRQwrdTDX7cJZcJm123+E
X-Gm-Gg: AZFdTZf7P6+NHDxG+x4MwXrhoZ4po6t4rIdh3J9cOV9UriD1st/5STHYHw6a9oC6//M
 zVcr2x8pBo7xwrMYaf6z9s83iE8Kq+/tXoeLBaE1ffH7ckccRKUwA3UuXCrd/dLlYaScEpw8wGs
 0+Qg1QVDlHatbLqZV8i2MZEeyA3PsuBvqkkiv2Pl83VmYNYrqVCQXBbR00nR1PmoXc+SrQXsTmI
 sTFxu6mPlOcLn5J2dfAc+oeUMn4nlSuBD7ZdzBouVPAzYkclF3OVpTL/U6xvnL78m8K733S9zgt
 qrNeyewGt7i5c677k+pL/YDoFTn7fJwepK8Szrqs+WLpH5j/jyEAUYZpMl6b67WrBq3LWruCAOx
 UkFvA8f5ILxWmjAf0C0x6EZkfq3EiPXGP6LEF/+5gaDtglCdAhvE6/5G1BzMnR2CGaDpdWOgIWU
 Fbmb+b7jP29NQx1b6zX/7YawQd6Kc+fB428QN4V1emlKS+SisxM/oCahC0Osa8zRy8Nu0nrIJBd
 jxyvCuoseRO3Q2+DAvEybRcRioHLeM1M80M+mOGZuSsOsQLk7K4gbHyrqfmLeEC0F3XALKa8Adu
 Qpx9Mcssk89hG90i61iBVW7/9ePiS9Ph7U7aK9E5kmVbEZhFNTvdli1lJ7VXonr2g/+r4pI61IE
 Pm4u9LOBkFhKXVxLdHNtesjfsf66Qc+VhFiSs6B1KsC0IBuoxCdnwAe5gSFecKiRQYQp/kxcLNS
 n7OL9qIJNWmsjRG+6cXo3tHCsTRHeq95AseNj9dg==
X-Received: by 2002:a05:600c:8709:b0:4bd:bba8:3ca1 with SMTP id
 5b1f17b1804b1-4bdcf88fc41mr47832065e9.3.1797956011004; 
 Tue, 22 Dec 2026 08:13:31 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb5d3a5f4sm245237335e9.15.2026.12.22.08.13.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 08:13:30 -0800 (PST)
X-Google-Original-From: "Lev Stipakov (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 22 Dec 2026 16:13:29 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 42
X-Gerrit-Change-Id: I5a7e9e13b9f9548b7ff717daae2b4a9cde3c06f2
X-Gerrit-Change-Number: 1747
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/1747?usp=email>
X-Gerrit-Commit: 70fa438a56b3234ab26db003c47d0c9a5ebd02f6
X-Gerrit-Comment-Date: Tue, 22 Dec 2026 16:13:29 +0000
In-Reply-To: <gerrit.1782719911000.I5a7e9e13b9f9548b7ff717daae2b4a9cde3c06f2@gerrit.openvpn.net>
References: <gerrit.1782719911000.I5a7e9e13b9f9548b7ff717daae2b4a9cde3c06f2@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzgyNzE5OTExMDAwLkk1YTdlOWUxM2I5Zjk1NDhiN2ZmNzE3ZGFhZTJiNGE5Y2RlM2MwNmYyQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <c47c888d69da675ca7f6a060f07d1a998c5e8104-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.0 (+)
X-Headers-End: 1xg2Ub-000000005uX-3LLg
Subject: [Openvpn-devel] [L] Change in openvpn[master]: probe: Add
 --server-probe to order client remotes by probe
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Lev Stipakov \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: lstipakov@gmail.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, ralf@mandelbit.com, steffan@karger.me
Cc: "Lev Stipakov \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============1763582096832127452=="
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1763582096832127452==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="Tc4/3l2Feso="; charset=UTF-8

--Tc4/3l2Feso=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Ralf Lici, Steffan Karg=
er=2E

Lev Stipakov has posted comments on this change by Lev Stipakov=2E (=
 https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747?usp=3Demail )

Change subj=
ect: probe: Add --server-probe to order client remotes by probe
=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 42:

(1 com=
ment)

Patchset:

PS42: 
Only a rebase, no code changes=2E The conflict was=
 in test_pkt=2Ec, where master added a test in the same place=2E Could you =
+2 again?



-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/=
1747?usp=3Demail
To unsubscribe, or for help writing mail filters, visit ht=
tps://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comm=
ent
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I5a7e9e=
13b9f9548b7ff717daae2b4a9cde3c06f2
Gerrit-Change-Number: 1747
Gerrit-PatchS=
et: 42
Gerrit-Owner: Lev Stipakov <lstipakov@gmail=2Ecom>
Gerrit-Reviewer: =
Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Ralf Lici <ralf@=
mandelbit=2Ecom>
Gerrit-Reviewer: Steffan Karger <steffan@karger=2Eme>
Gerr=
it-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Atten=
tion: Ralf Lici <ralf@mandelbit=2Ecom>
Gerrit-Attention: Steffan Karger <st=
effan@karger=2Eme>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eo=
rg>
Gerrit-Comment-Date: Tue, 22 Dec 2026 16:13:29 +0000
Gerrit-HasComments=
: Yes
Gerrit-Has-Labels: No

--Tc4/3l2Feso=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Ralf Lici, Steffan Karger=2E </p>
<p>Le=
v Stipakov has posted comments on this change by Lev Stipakov=2E</p><p><a h=
ref=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747?usp=3Demail">View Ch=
ange</a></p><p>1 comment:</p><ul style=3D"list-style: none; padding: 0;"><l=
i style=3D"margin: 0; padding: 0;"><p>Patchset:</p><ul style=3D"list-style:=
 none; padding: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=
=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvp=
n/+/1747?tab=3Dcomments&amp;usp=3Demail">Patch Set #42:</a> </p><p class=3D=
"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">Only a reb=
ase, no code changes=2E The conflict was in test_pkt=2Ec, where master adde=
d a test in the same place=2E Could you +2 again?</p></li></ul></li></ul><p=
>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747?=
usp=3Demail">change 1747</a>=2E To unsubscribe, or for help writing mail fi=
lters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail=
">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMe=
ssage"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/V=
iewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/=
openvpn/+/1747?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change=
"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: comment <=
/div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div styl=
e=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:none=
"> Gerrit-Change-Id: I5a7e9e13b9f9548b7ff717daae2b4a9cde3c06f2 </div>
<div =
style=3D"display:none"> Gerrit-Change-Number: 1747 </div>
<div style=3D"dis=
play:none"> Gerrit-PatchSet: 42 </div>
<div style=3D"display:none"> Gerrit-=
Owner: Lev Stipakov &lt;lstipakov@gmail=2Ecom&gt; </div>
<div style=3D"disp=
lay:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt;=
 </div>
<div style=3D"display:none"> Gerrit-Reviewer: Ralf Lici &lt;ralf@ma=
ndelbit=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Stef=
fan Karger &lt;steffan@karger=2Eme&gt; </div>
<div style=3D"display:none"> =
Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </=
div>
<div style=3D"display:none"> Gerrit-Attention: Ralf Lici &lt;ralf@mand=
elbit=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Steff=
an Karger &lt;steffan@karger=2Eme&gt; </div>
<div style=3D"display:none"> G=
errit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<di=
v style=3D"display:none"> Gerrit-Comment-Date: Tue, 22 Dec 2026 16:13:29 +0=
000 </div>
<div style=3D"display:none"> Gerrit-HasComments: Yes </div>
<div=
 style=3D"display:none"> Gerrit-Has-Labels: No </div>

</body></html>
--Tc4/3l2Feso=--


--===============1763582096832127452==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============1763582096832127452==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============1763582096832127452==--

