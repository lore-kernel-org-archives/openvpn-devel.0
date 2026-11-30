Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE9C2606A31C
	for <openvpn-devel@archiver.kernel.org>; Mon, 30 Nov 2026 15:06:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=OXvTc0ul;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Jpj5noCC;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=jhQDzu48;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=U1G3u08s
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=oBJ/pcoQZB2ftU0lQctWEHZOeYPuKX29pVc/vN0QlN8=; b=OXvTc0ulJr1w2CawP6r1tZ34Wn
	UdhbEf+raqIB7oMKHS7bIODgSi9Jq/uHY4cVduAbsdiMTNP0/5Z6NVItho+YEOaME4DSrtFwb2ZNt
	OC+3CO9D178z5/y+6pTD7HlzLREuEYmsaCl7UEYXZopFFnZ03/eAUwlh5Ev1YMtxk5fU=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xY2xO-000000002QX-1zUA;
	Mon, 30 Nov 2026 15:06:18 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xY2xN-000000002QQ-2OWr
 for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 15:06:17 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=aAwRfjXiEcqrsqSMcgEGlKJacDdvupnLGMncb4M11GE=; b=Jpj5noCCNLp+w+oOoFPEduLWhk
 aIslG98J/fNdzJWria1QHazmKV271vaMT+M4k0RcESzchc8maEg6YqZLwhWGH97GGWo0ClJtMrhn8
 4I8+1uSLuqh7fX8EM+0UeKamiAidMC+mHCg3Ldxs/pvrey6q47X1SoLgk6iTG7zcCDM8=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=aAwRfjXiEcqrsqSMcgEGlKJacDdvupnLGMncb4M11GE=; b=jhQDzu48brMArGhaM4mgL5aBsN
 kJYpPvU6Odacb0Fdz76kJv/86ra8xhKigBkfowdTdiT8wmuVhZ5aK4q1TfSkw+RjQJoIoPGWQCMAV
 moY0HZNuJcHynJovScRmJIEHbzxbAulg8Py+rlzMiEIhcUPKnLXa+Z3xrJJPhCRVsZT0=;
Received: from mail-wm1-f47.google.com ([209.85.128.47])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xY2xL-000000001Bw-3csH for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 15:06:17 +0000
Received: by mail-wm1-f47.google.com with SMTP id
 5b1f17b1804b1-4a2d6d01ecbso56070525e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 30 Nov 2026 07:06:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796051169; x=1796655969; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=aAwRfjXiEcqrsqSMcgEGlKJacDdvupnLGMncb4M11GE=;
 b=U1G3u08s5zBKup9JR+nfmPgYdnw3+BBKSBIE6hjY7DuFIjMg75qUaTAlwjeTDJcEiS
 WsE7rQQb2WAUGKd8BlxkjmSs3uKaX/DKur/1WihkMrmW30pGddlAXO3+XqqlQhy7KMRH
 yc9ZnOqOX02hRA/GSUtIzmMxGrEuGyAwKoH5ptu1G58o/6Eyq6XUkY1xFNE825xye0aR
 HncNDDUSGwBGsz/2T5VgSy4GIe8wGUh1z9zgYiVGR0Ni5qHcatAalYE4xakyhAFYJNJ7
 WPeXazqMzCfDe7IQ8NlFMJM9Er0IIHNk6mVJDsLie4GJrX3fbF4qMETal6jRTA1vgRC7
 SJlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796051169; x=1796655969;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=aAwRfjXiEcqrsqSMcgEGlKJacDdvupnLGMncb4M11GE=;
 b=F8c1jTZqe84vINmv/NaDUmzC3l3n6vFO5fQK2DznBiHwJqyg8J9q6Qpe7wcmLEUQ4L
 DGhc4Boq34t9+FdRKlu22xq3TyoeBh/LXYyZYrVz/eiyT7eCdCAilYuzz0Xh05ygU36W
 JAiuzTDStuPy76ThZPDuinY9kN6mrcLfQ9GCDZHn9yax+wNj6hLfpLuTkCmtmLxoKKc/
 czhqxpzeKDBke1P927jgOoedsf+5cvQa1soTySp1J8Ct5WyRmA+h0OjYSFfD2wYmuJnU
 ZG3ZVBe2BuU1aWFNyUoJbV/MUr+uhg2H64uIk+/xPieeLUuRy1BmTQ+fEBqyrIoGyxAw
 a0Hg==
X-Forwarded-Encrypted: i=1;
 AL+hErFKucvACAjqDrNQe3PXZk40Q2BUztwPQaBisEoHXpp8NA6aeZGedqIDE++1ggfjk6dMDfD3gw93OYHmpSPp@lists.sourceforge.net
X-Gm-Message-State: APuU4Z8kRu4Rq6sKmTXrB5GtZf14IsIsxHgDwl6oIciMjj40vqi34zTa
 bc1AtMXy6nATfQjE4Ep30LomehHuWSaIv9Icw0ratXFcrFiAzlCrskL8vTDWSRDKwx6wbuyoax9
 WnOJDY3HRGWerda4DOyBtuHiacHn0nXUVu41Zd9X42uLoyh8Vz1QBnArHPfXkPxzEhqjt/p8n+M
 YEaKXl6w==
X-Gm-Gg: AZFdTZda2CuHqXvaeCRaCX3e1IkqLwWCIIm68mTUGjRfm9AqMAWsiVMIYkORZ3Ycmmv
 MeGTPuB3CayJdspXOXjFdrn5+fQUPi8Xio8afnkFag1xUGyZdyB6hB/zNidAGB9sCniOtCquQla
 JvM7gLKmi3dYOtpDDyTomVVNdCgSs+xe6skQlOlmRnii0DjY1T7dnnayouRc78UTGt/oxvGyV0Y
 tFpi98+BKnElweYY6HF578TP98slOqm3JosCT0vgUuLuyHtYZBMJQNz1ZGEmFgPP2PaA2XdRB1i
 NI6J8PMiQLbovAbp7DR4rEj2T0sQ/I0g0rRlM0kerIN+LOuVRKyvvrWnAyxZ6N3HDvw8QPCXB5d
 cBpj6CHV8VxuS+C7KPY41y9c3JYOqaagkIVYZW3FbArGnZ/MFANmXkkIhFcnwjkD4hVCXKd0Xis
 hFQ2iNfhINcd4S2BHNOofZJcIY6qXPfvSE4mpimExppEJB7ojAIMvkcurtpJpTQa4rkHA05nbAa
 MmI3Itfr1P8JDmopVYmekSwWW5dtU+EBo3EhrucQsgGVARQrLjCtlQBipp+6FMCl/G+CCd42caP
 +4/ucAQoMHe9wY3uqFYcXiLLS3AjzWBRTUpcK9nj7T7qOF7fOLWRxL38UylBRWN2Zv+4w4bQNj7
 wp7AJ1tDMiWYf7bMaGzxTBYNMpyvITmHee+X7NI/fYsvIXXutxRf3YduQEC7X/J5MXvbHJtcsEj
 Vv79JGKVmgoILJJ2Lj
X-Received: by 2002:a05:600c:a087:b0:4bb:5c92:ce22 with SMTP id
 5b1f17b1804b1-4bb887fe887mr678955445e9.8.1796051167573; 
 Mon, 30 Nov 2026 07:06:07 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbc184d8dcsm104381415e9.1.2026.11.30.07.06.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 07:06:07 -0800 (PST)
X-Google-Original-From: "Laptops (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 30 Nov 2026 15:06:06 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: Ib57d973a2f8ef48c3710f7d034da1a91c64d4755
X-Gerrit-Change-Number: 2035
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2035?usp=email>
X-Gerrit-Commit: c1a9cd5c51bd4acc7f25e9b20b7ea224581eedfc
X-Gerrit-Comment-Date: Mon, 30 Nov 2026 15:06:06 +0000
In-Reply-To: <gerrit.1793032811000.Ib57d973a2f8ef48c3710f7d034da1a91c64d4755@gerrit.openvpn.net>
References: <gerrit.1793032811000.Ib57d973a2f8ef48c3710f7d034da1a91c64d4755@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzkzMDMyODExMDAwLkliNTdkOTczYTJmOGVmNDhjMzcxMGY3ZDAzNGRhMWE5MWM2NGQ0NzU1QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <9a1b942d3a34130ce7c44ecdb20cb8dfc2023020-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 2.0 (++)
X-Headers-End: 1xY2xL-000000001Bw-3csH
Subject: [Openvpn-devel] [M] Change in openvpn[master]: buffer: add optional
 -fbounds-safety annotations
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Laptops \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: jeff@incrediblybased.co, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, frank@lichtenheld.com
Cc: "Laptops \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============7310422152273000615=="
X-Spam-Status: No, score=-1.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7310422152273000615==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="hTNyOMbiT5c="; charset=UTF-8

--hTNyOMbiT5c=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Frank Lichtenheld=2E

L=
aptops has posted comments on this change by Laptops=2E ( https://gerrit=2E=
openvpn=2Enet/c/openvpn/+/2035?usp=3Demail )

Change subject: buffer: add o=
ptional -fbounds-safety annotations
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E


Patch Set 3:

Hi Frank, PS3 only adds an Assisted-b=
y trailer for disclosure=2E The code is unchanged from PS2 and still applie=
s cleanly on current master=2E I've added you as a reviewer, since you sugg=
ested moving this to Gerrit and adding the macOS CI job on GitHub #1105=2E =
2036 is rebased onto PS3 and gets the same Assisted-by trailer; its content=
 is unchanged=2E Happy to split or rework anything=2E Thanks!


-- 
To view=
, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2035?usp=3Demail
To unsu=
bscribe, or for help writing mail filters, visit https://gerrit=2Eopenvpn=
=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-Project: op=
envpn
Gerrit-Branch: master
Gerrit-Change-Id: Ib57d973a2f8ef48c3710f7d034da=
1a91c64d4755
Gerrit-Change-Number: 2035
Gerrit-PatchSet: 3
Gerrit-Owner: La=
ptops <jeff@incrediblybased=2Eco>
Gerrit-Reviewer: Arne Schwabe <arne-openv=
pn@rfc2549=2Eorg>
Gerrit-Reviewer: Frank Lichtenheld <frank@lichtenheld=2Ec=
om>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerr=
it-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Attention: F=
rank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Comment-Date: Mon, 30 Nov=
 2026 15:06:06 +0000
Gerrit-HasComments: No
Gerrit-Has-Labels: No

--hTNyOMbiT5c=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Frank Lichtenheld=2E </p>
<p>Laptops ha=
s posted comments on this change by Laptops=2E</p><p class=3D"blocks" style=
=3D"white-space: pre-wrap; word-wrap: break-word;">Hi Frank, PS3 only adds =
an Assisted-by trailer for disclosure=2E The code is unchanged from PS2 and=
 still applies cleanly on current master=2E I&#39;ve added you as a reviewe=
r, since you suggested moving this to Gerrit and adding the macOS CI job on=
 GitHub #1105=2E 2036 is rebased onto PS3 and gets the same Assisted-by tra=
iler; its content is unchanged=2E Happy to split or rework anything=2E Than=
ks!</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2035?usp=3D=
email">View Change</a></p><ul style=3D"list-style: none; padding: 0;"></ul>=
<p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/203=
5?usp=3Demail">change 2035</a>=2E To unsubscribe, or for help writing mail =
filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Dema=
il">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/Email=
Message"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg=
/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2035?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Chan=
ge"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: comment=
 </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div st=
yle=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:no=
ne"> Gerrit-Change-Id: Ib57d973a2f8ef48c3710f7d034da1a91c64d4755 </div>
<di=
v style=3D"display:none"> Gerrit-Change-Number: 2035 </div>
<div style=3D"d=
isplay:none"> Gerrit-PatchSet: 3 </div>
<div style=3D"display:none"> Gerrit=
-Owner: Laptops &lt;jeff@incrediblybased=2Eco&gt; </div>
<div style=3D"disp=
lay:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt;=
 </div>
<div style=3D"display:none"> Gerrit-Reviewer: Frank Lichtenheld &lt=
;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-CC:=
 openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div =
style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc=
2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Frank =
Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:no=
ne"> Gerrit-Comment-Date: Mon, 30 Nov 2026 15:06:06 +0000 </div>
<div style=
=3D"display:none"> Gerrit-HasComments: No </div>
<div style=3D"display:none=
"> Gerrit-Has-Labels: No </div>

</body></html>
--hTNyOMbiT5c=--


--===============7310422152273000615==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============7310422152273000615==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============7310422152273000615==--

