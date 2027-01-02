Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 142D4606A31F
	for <openvpn-devel@archiver.kernel.org>; Sat,  2 Jan 2027 00:10:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=bQjne1fb;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=N1L/rc5W;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=mgrU7yJc;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=grlndvJ5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=JPll+2EFZOUrz0QNm6bT0hijndSky4MQpHltVlblcTQ=; b=bQjne1fbnC5urM5E1Qyb4hxtsw
	IzH9OZJxsuilznkz/DlxyxrLjp3AHC6kvxV/Dz13OcWKTx/RJ1SRwSNUZ+9BxLUwaiEjmsxOtXh7Q
	f7O8eAWVvJ90R8R2C30tZioyF+dLWYjeTqUpZ6LZdIss5FZeM9gpLISQa/uDXR7Kx/Zc=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xjmht-000000004HY-44GQ;
	Sat, 02 Jan 2027 00:10:49 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xjmhs-000000004HQ-2R6r
 for openvpn-devel@lists.sourceforge.net;
 Sat, 02 Jan 2027 00:10:48 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=vfcNSFvKhqH6w1sDTTjJu+jx/vUnrdoHTprGUB0Y4GA=; b=N1L/rc5WMRF1OKcjCoh76M7501
 LR1NRWgiIqh2hSKx+nYBkJu2qkKmuj4Gznb0GMCLbRJ4xFgqb+v0ZHJzcRE0/7kwOJPIEQmhLkgGI
 kihICIIlBSetleBh+UvWVDW1EukiSWoYj1qOyDYdj4X8f04cESHWNYAbGbN46VgJk15s=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=vfcNSFvKhqH6w1sDTTjJu+jx/vUnrdoHTprGUB0Y4GA=; b=mgrU7yJc30sOBU+3rvPwhumrK8
 METiAmdfR4P3jOYUQWJvm/xfhgjzf8Zm6jkVqpknODQJTk5kUFLyyFTqQrecFXSHqEgFEVnt150T0
 5nMzaOCgUieCpaZ83cu7T8k1day3Bc6/1pcb1OtblRDKmhQPv2UkQPIqBLmvuyZLcHeQ=;
Received: from mail-wm1-f47.google.com ([209.85.128.47])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xjmhr-000000000Zb-47G3 for openvpn-devel@lists.sourceforge.net;
 Sat, 02 Jan 2027 00:10:48 +0000
Received: by mail-wm1-f47.google.com with SMTP id
 5b1f17b1804b1-4bf48982fa0so10846035e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 01 Jan 2027 16:10:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798848641; x=1799453441; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=vfcNSFvKhqH6w1sDTTjJu+jx/vUnrdoHTprGUB0Y4GA=;
 b=grlndvJ5GoV9jKlNF6AY50XFWorsvTxfIe5U3SP52+JpQXO4O9rXcSWgG6+gDsDaZo
 iEoGJmTikQsCi870869YtmFKsfLH2eDOyLCl6m2ky6YvyrjZ2HsatCzhKelANbN+ZO/b
 IdyCNpE7pa3QHs7mGatGPJygnempytLKj4kxljVcrnGC3kUWa1P1LWeTxbUxJb42egB4
 /snRiFYdxWjsBiIIUDzhnu4iVhyMkvFrTQoIly+/cOBJ756dVQKEL88tBtKs2D+K5lPK
 WsU3yQhX/1jIZ6NfrHpLvRWOEewIFZoRFl9CqeUYdu6qmoVQtOwhdLRsy453fw4N75mE
 AGqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798848641; x=1799453441;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=vfcNSFvKhqH6w1sDTTjJu+jx/vUnrdoHTprGUB0Y4GA=;
 b=Q7AXGVCN5ncHsHZHZOZNDa1mpiZOxQMXb/6ZZ51AkvU48mNVwCfKgbaj+OJxncj9/m
 QrsYXiCvTYZ7zbG6ldNfB/rbF1n/fjOWN2/r9A7gt4VCGyCmo0oBk0bVbTeSbqZv3Ckt
 HqE+vCaHY8PgF4SYzMHqclcs2SU+siugpEBkS/sdL52NpbTcIzduFPi125ddy4fhdoq1
 finZvooARmOEdJ9uRXUXaGhUPthUNOg3FVq4yyWyviXbN9JAobz2Yy6R5S7pBSEZq2EQ
 dx6Sm7Q70437Ke/7f2BnK9Bjf8Ei5337uR2w42omNjH4ayrOHDX8SKSrxpfOr7ZBsWit
 uxyg==
X-Forwarded-Encrypted: i=1;
 AL+hErGkhc8dU1zhPwZoS+WMdkuH7D4xkYCuPHrLx3lT6nxJoxXI745h9eM5gGkZcWxCG+jqbnyGSYosmLp+zt1X@lists.sourceforge.net
X-Gm-Message-State: AB4q+uGB0RIl04eqU3Vl4+TihtoeJIX9CccoTfgv3nr7gmnG37SaWqy0
 5KEzvNy4RKMnVuAN8qciFteCdp7FBVWd0TZEunzUb5v4vlfStETeq5DoeAx8YZbGhpza+vVRqrO
 foFHkK9KcA00/cSMCNoYkXqWgu2HwBpZID4MF/GG6ymxIIv7H1VWfN4H9sBjHKlOlcgEfqlkr9d
 nRhk/8Mg==
X-Gm-Gg: AZFdTZdwYm4q2s5XxXs94w3vzNZ1VjPV+LK5iF2F8Jle+vYD99rBTx4Xe/g4GXWwSEY
 m3RAO4kD0MMnhZ5DSfuFkQ7O5y9g2HOakSkJvhRP1g/beb1DOwPgA3rdNdgkfHQDT7KUtTC8u4E
 IOlIhZmLoNPUphuv54JlIOTfNrk/rFwIw42tYHZZiISzQxvWTa4OYbIMVLMeQGfIGZyYMz84IWh
 erqhftTFi9z7XLMlZ6DS4MA5riAwnIsDqF3hG97eM26rbCl+1ZAXTIwbSYbJLdbK494tmKPCGIp
 Tw41xBj1hQsKto+IGg+JQVl5f1d+xi8jXrLhESCKAhnDduzBnRoVpgPzyw2QRXDApTs5ZjiVaGT
 rGdCAdYolv7Z5PiEug/MYZwnGLHZRozsLTgOC4hu4EYcySil5PKhIladRdqNbM3hdiEWjulFe2t
 3/U90jBwZ74vFzfHZ0BcWBxUdhPYeLEOYPa5WfT/0HZRwRNBsqp3RUZDhAx1/Wa30naKXng45Dz
 11Bq5+/ma6fiBoI5R4qxFnnvX/8oYKRKmZeNsjBY07qrlZEtfzuMVL2YYsuRz25DvFuPfKVib4P
 M3HExDrjn+8CoJPBInV0CdIqQ6pLLYU1+5xLMon5iLZevL9BAhaozzUHn5OpLN2+kHGiEYIsrCz
 fRp8l4IRYxP4eyTXoMorTn49vsQGB/cF8/2v4Zg2sfinLWt99i2+69+xBH+Yjlx9apnjHpYdro9
 vd//5xMsnCR1hY/LbAErj1nZxNIncFUGefE2FmNac493BlGzGah5HnRtnGvLU=
X-Received: by 2002:a05:600c:4ed3:b0:4bd:b775:74eb with SMTP id
 5b1f17b1804b1-4bdcf8b89fdmr544391465e9.29.1798848641255; 
 Fri, 01 Jan 2027 16:10:41 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f18cb9500dsm4748307f8f.8.2027.01.01.16.10.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 01 Jan 2027 16:10:40 -0800 (PST)
X-Google-Original-From: "Hansaem Wi (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sat, 2 Jan 2027 00:10:40 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I4838639ab7883bb4f0abe2d409194e109185380f
X-Gerrit-Change-Number: 2520
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2520?usp=email>
X-Gerrit-Commit: c9be24f1b600851f6a2f39ed49086de235716b6e
X-Gerrit-Comment-Date: Sat, 2 Jan 2027 00:10:40 +0000
In-Reply-To: <gerrit.1798760624000.I4838639ab7883bb4f0abe2d409194e109185380f@gerrit.openvpn.net>
References: <gerrit.1798760624000.I4838639ab7883bb4f0abe2d409194e109185380f@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4NzYwNjI0MDAwLkk0ODM4NjM5YWI3ODgzYmI0ZjBhYmUyZDQwOTE5NGUxMDkxODUzODBmQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <dfaf9e3ab30b87724dfbc96b09c2ab10d2d08ba7-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.0 (+)
X-Headers-End: 1xjmhr-000000000Zb-47G3
Subject: [Openvpn-devel] [S] Change in openvpn[master]: Replace the
 remaining strcpy calls with strlcpy
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Hansaem Wi \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: hansaemw@gmail.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, gert@greenie.muc.de
Cc: "Hansaem Wi \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============4391578206770433286=="
X-Spam-Status: No, score=-2.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============4391578206770433286==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="Ldk/X+fl1EA="; charset=UTF-8

--Ldk/X+fl1EA=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hansaem Wi has poste=
d comments on this change by Hansaem Wi=2E ( https://gerrit=2Eopenvpn=2Enet=
/c/openvpn/+/2520?usp=3Demail )

Change subject: Replace the remaining strc=
py calls with strlcpy
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E


Patch Set 1:

Fair point - the static-string cases are already =
caught by the compiler with -Werror, so this adds little=2E I am fine with =
abandoning it if you prefer=2E


-- 
To view, visit https://gerrit=2Eopenvp=
n=2Enet/c/openvpn/+/2520?usp=3Demail
To unsubscribe, or for help writing ma=
il filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerr=
it-MessageType: comment
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerri=
t-Change-Id: I4838639ab7883bb4f0abe2d409194e109185380f
Gerrit-Change-Number=
: 2520
Gerrit-PatchSet: 1
Gerrit-Owner: Hansaem Wi <hansaemw@gmail=2Ecom>
G=
errit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: =
Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit-CC: openvpn-devel <openvpn-de=
vel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn=
@rfc2549=2Eorg>
Gerrit-Comment-Date: Sat, 02 Jan 2027 00:10:40 +0000
Gerrit=
-HasComments: No
Gerrit-Has-Labels: No

--Ldk/X+fl1EA=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Hansaem Wi has posted comment=
s on this change by Hansaem Wi=2E</p><p class=3D"blocks" style=3D"white-spa=
ce: pre-wrap; word-wrap: break-word;">Fair point - the static-string cases =
are already caught by the compiler with -Werror, so this adds little=2E I a=
m fine with abandoning it if you prefer=2E</p><p><a href=3D"https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2520?usp=3Demail">View Change</a></p><ul style=
=3D"list-style: none; padding: 0;"></ul><p>To view, visit <a href=3D"https:=
//gerrit=2Eopenvpn=2Enet/c/openvpn/+/2520?usp=3Demail">change 2520</a>=2E T=
o unsubscribe, or for help writing mail filters, visit <a href=3D"https://g=
errit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemsco=
pe itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D=
"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url"=
 href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2520?usp=3Demail"/><met=
a itemprop=3D"name" content=3D"View Change"/></div></div>

<div style=3D"di=
splay:none"> Gerrit-MessageType: comment </div>
<div style=3D"display:none"=
> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch=
: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: I4838639ab78=
83bb4f0abe2d409194e109185380f </div>
<div style=3D"display:none"> Gerrit-Ch=
ange-Number: 2520 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 1 </=
div>
<div style=3D"display:none"> Gerrit-Owner: Hansaem Wi &lt;hansaemw@gma=
il=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schw=
abe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> =
Gerrit-Reviewer: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div s=
tyle=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Es=
ourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: =
Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"displa=
y:none"> Gerrit-Comment-Date: Sat, 02 Jan 2027 00:10:40 +0000 </div>
<div s=
tyle=3D"display:none"> Gerrit-HasComments: No </div>
<div style=3D"display:=
none"> Gerrit-Has-Labels: No </div>

</body></html>
--Ldk/X+fl1EA=--


--===============4391578206770433286==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============4391578206770433286==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============4391578206770433286==--

