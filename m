Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1D0A606A31A
	for <openvpn-devel@archiver.kernel.org>; Sat, 26 Dec 2026 14:00:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=fOvwwsDO;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=N6g9flBV;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=GjbaPZw3;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=aVPSjBVr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=WD+dH6jolT07gEu6FsDfTKnTT2icK490CXNuu8lVPxA=; b=fOvwwsDOKUVHy8HuTg4x4tVlYm
	hTzbTpuK7kxnbsiJnHYqRbolygoMH93WG2CMBugy4jV45CXhou51hq3C//AekPtoS59Gjot2zXvCT
	2JUB4R4I0WgUOs8/KgjODT06VI7lPzBaKCAm0EifzImNe5Mlz7IP7BMgGxCLh6SrrvvU=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xhSJq-000000004Pp-1j9t;
	Sat, 26 Dec 2026 14:00:22 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xhSJp-000000004Oa-2ghc
 for openvpn-devel@lists.sourceforge.net;
 Sat, 26 Dec 2026 14:00:21 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=aEuKaI84BbIymCeWur66xqn/5/y532iHAdGDgTuxRFw=; b=N6g9flBV/9OKWtX+IkXvnIUh7N
 90N/SnzPq50BkHhxgSRBXU5oNVTq2ZAFa5IwLbmPCZtMi/hNRY92H7hDkpyD/TS70Wpr0pisxY6v3
 Ghzhc6FxqD4v+mZkcFv+wY/KU37CRHgEbzspHvmHB7rN/gsZ+2QXjECmnh7C7MKwTHEk=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=aEuKaI84BbIymCeWur66xqn/5/y532iHAdGDgTuxRFw=; b=GjbaPZw3AvvHBNzRrX75cDhNnP
 zJzcvXF4KicEBlEjzDqUPghgDl+wmvG6lJe50NKxpzYZfhCTnw6fBsObvBaHfMGG3aa0oGOZ2/fcj
 yLPjfph7qsm5n7bsN5OPYjRTnn86j4HImsT8eB1STtPZrES8HESc+QqdjSpFNmj5qaV0=;
Received: from mail-wm1-f43.google.com ([209.85.128.43])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xhSJo-000000006DL-0zzv for openvpn-devel@lists.sourceforge.net;
 Sat, 26 Dec 2026 14:00:21 +0000
Received: by mail-wm1-f43.google.com with SMTP id
 5b1f17b1804b1-4bb64ef5a14so37871355e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Sat, 26 Dec 2026 06:00:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798293614; x=1798898414; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=aEuKaI84BbIymCeWur66xqn/5/y532iHAdGDgTuxRFw=;
 b=aVPSjBVrWBEd+U2gvwZa5BeaVeC4glAOjPxUxijxFWBtpOMLjy1yUYU3zxJ6Ebu40E
 OYzBQGhMYOF2JoSBKURKtson22YC2+xUIAy83Cd2Xpy0uXtZ68lPEE44Auxhw+yDED9V
 XpY/gOQ/pLs/BBO/veazuwRnyzD8zQnJOavWeevBk0xzkRkofOBQ4YiLE9cP+g/d5oFC
 pDAfPPdA9SaLq+pK3KgEwE0XGKlEahPVRZxJ96szrW/x6AAJVCxzSkexyIs2ZPgkPgbi
 3ZpRlEaytrpU8QBJuv+iwsL1Hz/kargZGnitUBIjMxXV5Qm1zRNUngfR7s+GeJluXNje
 XEtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798293614; x=1798898414;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=aEuKaI84BbIymCeWur66xqn/5/y532iHAdGDgTuxRFw=;
 b=o/knfq3vZ2yUG6RKOrKq931ItP+neseeALTamquRlw36xeV0AamsZ0inZVONFjqvoA
 rPoU5AhTFDPFaafKqehQwyeupb4HeO2W2ep+kWE2bkA5LU4k56bPxon8O9dBNbQbfN8L
 sSLK44HVN5JLsfne+OL4xOHVLGRZZDqG16ufKM6r/FB3ePdvoUgMxsyRw5zh9KbStj1l
 8TJTbv/kdtBHPYXqxEKYsXbmAfTAdchlEpbjYxlQ3/fnuRO8UGBJ77TxLlD/8baE5zOc
 rehQ6OOUrro2eM83xnYp7rujrIocPG0dCv/UTZbArpb5uykcIu1tvssWO/7iGDsTvpVm
 N0EA==
X-Forwarded-Encrypted: i=1;
 AL+hErHymuMOFMscbMiEGigxnIhrGUKvQyaAzGRhqTMJx0wb1dEAOyJU5yh5yFXQKp55ptvnp+FoxEINePqeWPgO@lists.sourceforge.net
X-Gm-Message-State: AB4q+uG0tnBeCKEg1zm+u2vs7GKKXfUx87PyJ+hqzXM6H6s68ScdWJlH
 P870eq9P/lreQ8m1SSnQesqVe9Y7EcnOt8NxsfDcAbnI1UYeT+Kpr/EwKWIbdy+Usrh0TLvb8l2
 3eYGhOr6mOebKA8YS/L4tvQuTyKkfu7wYvY4rkXpnCurw9unWgnPi6WmZPsUqW0aPrizSkNbc9w
 qsKrNp0w==
X-Gm-Gg: AZFdTZdz5m+LqT+MQ+wck6m8egfRlL1pkGPuGCtnG0On4fvzm/83b1me2VaP9u0Dqfy
 /SertN9Rb/7sztimYwZMWjZ6PJsak8+IhkK6drdOeqbPkBVfTFtoyncqog0G+eLIpsNrHJESzyl
 KG++wxAZTpSF0VicMoBbTRku+zQkQSm6srTwfyhmAei3G0z3euEFLraP1hJ/rg3lmYQjdAobj5m
 AdFwfyf69Dces3d40ad6Il2t9dTGpEODUFoJUoSkAG+WQHWT0djJFQc6BaJriKCGgPFopZx1eiY
 QCo46i07K/i9TP/4fEokNA1HcuyEU9WZBKGUjilktdZ5cjJKVdMHFcWrHQd5FcWaI05Iw97xcMW
 zFVFe4yGKJTjHwenyvZDdIZJD3xeNx62exf0AbinI9g2lqChQbp0LMO99FP/OggXvwgC7hOnbQN
 VNnJ4Kiphe3+BVLiKK68euWGSpbenxE/K+bN3Fkr1ggrw/fh2iNUcZe/ESlgIi5ARud0eMTMOv9
 DWmRQ1uVi+/HB+yJ5A2MREyep6r0PAiuB6PzKuBgQtItesUPq6g2HJBNe8cqyazKc3iaSYjlArn
 ieLysjWlHgZfoFnIRGluZGB8NSU8cYWJTlTo5+Yc1ZfEXWXSSWBS1lYl63smzvovhImQgegKBBQ
 nFSMsA4gbwfPZcKnfVMACm4d+3tejGmsiXFhkFzHbFO5akjg80Gw8czp2E4IdW5SgRWWhZUxnwF
 RCm1eL/Ih9G5YBV4G92bSc57BYmQ9dR7JdP+Wngg==
X-Received: by 2002:a05:600c:8b74:b0:4bd:b730:83ab with SMTP id
 5b1f17b1804b1-4bdcf8916bfmr237659565e9.5.1798293613498; 
 Sat, 26 Dec 2026 06:00:13 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb102b098sm449651295e9.7.2026.12.26.06.00.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 06:00:13 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?Camilo_Andr=C3=A9s_Mendoza_Pava_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sat, 26 Dec 2026 14:00:12 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: abandon
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: Ifd40466313e318a06fa711aa4f7fd1b90515f743
X-Gerrit-Change-Number: 2489
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2489?usp=email>
X-Gerrit-Commit: c2cee4a8626dc43eeadb12f31b16744b09871ce5
In-Reply-To: <gerrit.1798288123000.Ifd40466313e318a06fa711aa4f7fd1b90515f743@gerrit.openvpn.net>
References: <gerrit.1798288123000.Ifd40466313e318a06fa711aa4f7fd1b90515f743@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4Mjg4MTIzMDAwLklmZDQwNDY2MzEzZTMxOGEwNmZhNzExYWE0ZjdmZDFiOTA1MTVmNzQzQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <3b89fa995bfb7139a7b96ad7b71ffe1e28c92ead-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.0 (+)
X-Headers-End: 1xhSJo-000000006DL-0zzv
Subject: [Openvpn-devel] [M] Change in openvpn[master]: ssl_util: only
 accept complete numbers in the peer info
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: =?UTF-8?Q?Camilo_Andr=C3=A9s_Mendoza_Pava_=28Code_Review=29?= via
 Openvpn-devel <openvpn-devel@lists.sourceforge.net>
Reply-To: camilomendoza.dev@outlook.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net
Cc: =?UTF-8?Q?Camilo_Andr=C3=A9s_Mendoza_Pava_=28Code_Review=29?=
 <gerrit@openvpn.net>, openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============5764367667031173062=="
X-Spam-Status: No, score=-2.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============5764367667031173062==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="T9rRzLQpNyo="; charset=UTF-8

--T9rRzLQpNyo=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Camilo Andr=C3=A9s Mendoza Pava has abandoned this change=2E ( https://gerr=
it=2Eopenvpn=2Enet/c/openvpn/+/2489?usp=3Demail )

Change subject: ssl_util=
: only accept complete numbers in the peer info
=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Abandoned

Thanks for the review=2E Agr=
eed: it is a lot of code for something that is not a problem in practice=2E=
 Abandoned, together with the rest of the topic (see 2485)=2E
-- 
To view, =
visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2489?usp=3Demail
To unsubs=
cribe, or for help writing mail filters, visit https://gerrit=2Eopenvpn=2En=
et/settings?usp=3Demail

Gerrit-MessageType: abandon
Gerrit-Project: openvp=
n
Gerrit-Branch: master
Gerrit-Change-Id: Ifd40466313e318a06fa711aa4f7fd1b9=
0515f743
Gerrit-Change-Number: 2489
Gerrit-PatchSet: 1
Gerrit-Owner: Camilo=
 Andr=C3=A9s Mendoza Pava <camilomendoza=2Edev@outlook=2Ecom>
Gerrit-Review=
er: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <ope=
nvpn-devel@lists=2Esourceforge=2Enet>

--T9rRzLQpNyo=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Camilo Andr=C3=A9=
s Mendoza Pava <strong>abandoned</strong> this change=2E</p><p><a href=3D"h=
ttps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2489?usp=3Demail">View Change</a>=
</p><div style=3D"white-space:pre-wrap">Abandoned

Thanks for the review=2E=
 Agreed: it is a lot of code for something that is not a problem in practic=
e=2E Abandoned, together with the rest of the topic (see 2485)=2E</div><p>T=
o view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2489?us=
p=3Demail">change 2489</a>=2E To unsubscribe, or for help writing mail filt=
ers, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">=
settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMess=
age"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/Vie=
wAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/op=
envpn/+/2489?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/=
></div></div>

<div style=3D"display:none"> Gerrit-MessageType: abandon </d=
iv>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=
=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"=
> Gerrit-Change-Id: Ifd40466313e318a06fa711aa4f7fd1b90515f743 </div>
<div s=
tyle=3D"display:none"> Gerrit-Change-Number: 2489 </div>
<div style=3D"disp=
lay:none"> Gerrit-PatchSet: 1 </div>
<div style=3D"display:none"> Gerrit-Ow=
ner: Camilo Andr=C3=A9s Mendoza Pava &lt;camilomendoza=2Edev@outlook=2Ecom&=
gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;a=
rne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC=
: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>

</b=
ody></html>
--T9rRzLQpNyo=--


--===============5764367667031173062==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============5764367667031173062==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============5764367667031173062==--

