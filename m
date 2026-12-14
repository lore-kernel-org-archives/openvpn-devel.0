Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40CBF606A327
	for <openvpn-devel@archiver.kernel.org>; Mon, 14 Dec 2026 16:26:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=ef6Grsp4;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=VV/xtt1+;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=QFtnxY3P;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=aLo1QT7+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=A/Eku0yqK6zfZlHv1FPMRdzotaWHTQlur1nrNqowMrE=; b=ef6Grsp4asFrMrXTaIdbrAaVZe
	kHpWQglm8MmUlRxNK0Yr4+7eqDLylF1TCbGEkChLPn7fuJBi0aIY+xaXLsSqICsH6HHwrRclP4RnL
	+HYEMnVYBt5YbScHNUKI+uc8rufk79IgXO1+vETwQWi0orAmawMxnpvBTpGMILXegmjo=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xd8ss-000000004Bq-3A2B;
	Mon, 14 Dec 2026 16:26:42 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xd8sr-000000004Bd-3JEw
 for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 16:26:41 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Y1+38+MqIeWHO1c76lOnh1gKcaBdTghGiIGjCEO4Kho=; b=VV/xtt1+7y9fByUVLO7/FoeZLA
 b7uvrzuppor1X17QwiWHhlIXWhi3FRbuYTax5ZCuZgVrwUuwSWVFH8eDYZyAvUZoiGe93MfyfmaHT
 rAuFq0HgMRffcsjCFR2iPLSWOY43NF1t9DNIw85+GdGNzqdlO74BVdP7/1ZasuBjgXFU=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Y1+38+MqIeWHO1c76lOnh1gKcaBdTghGiIGjCEO4Kho=; b=QFtnxY3PNS5VtM/fmdxZsUp9Vy
 ee2DhauYZK8hx4v3wdKmaeNa6VyFre11/c5vP6Ma5M5NRgP6KWQk8cYZfn2Uv5uYG8nEw1CP2G/+V
 Koioi9TKmDcxH0ELjZTbIu8Ya9oTKnrodX8j7FPxIg2ADw2sbkWR+h8OwychIAIiyh34=;
Received: from mail-lj1-f175.google.com ([209.85.208.175])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xd8sq-000000002z2-0Gll for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 16:26:41 +0000
Received: by mail-lj1-f175.google.com with SMTP id
 38308e7fff4ca-3ae7d1ce1bfso37853211fa.1
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 14 Dec 2026 08:26:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797265593; x=1797870393; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=Y1+38+MqIeWHO1c76lOnh1gKcaBdTghGiIGjCEO4Kho=;
 b=aLo1QT7+0k1sB2ks/PdM9kt+Z/G6kBHgE5G0h6EGrMsYbGPCQTMfOfMjabdGtaPPrb
 hf3howdkTgqKeiXHccMStVTCE43roWVLL8XZ7DKyDMgtQbaPJjEOpcqvXrNrB+uz3l6t
 mqCUBgt2AgZIlwmeWh/kN+DikgICbRNAgNjk3VeyA4CR+ftcJr00Vd0pRSFgZA56CMkc
 S8e2QsYohxAIEwVKZWwYtBL+cHaIJVYImcHobFrY6zCoHa0JrPo99qW3hQ0Cea1Ws4Tf
 RNi4UfUZ8cN8qKcOio4EgWEGsdS0mAet51byw4MZ0KkmRKy37rfCVSahyWpoGEcT3xpR
 6YHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797265593; x=1797870393;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Y1+38+MqIeWHO1c76lOnh1gKcaBdTghGiIGjCEO4Kho=;
 b=weh/v/BuQoKy9EKhcBKDqn5G5t6eG4wbRyhcpokpmX54Q43e7c1JIsyHXrOR66kMNk
 obLbDMFeAfu5x8m/NtK0lQ57gP8rhqCDrTyjvzl+qhe1tcNOsUytYUoM6C4WMJEWBEVq
 dTpIi9A1cXFLYYDb8gqZB3tpvD3CIDInLYwrp2G13debJ5XWmWnIrlQnL8qer3Au7VsA
 Sv4IBw8Ap+g5h9Ze3FJrYOxpx+hhlfuGin/iWxnSz6almUqNCEIZ7uXczgl9nqO94G25
 JrfDvhkO7MN+6cfUbYUJOesLq62eGMjfWCmeFBJ/XFBpc6ktU88iABP3kTrcgH+OB7e+
 KTUA==
X-Gm-Message-State: AB4q+uEqY8c/n+09cvo9RyCPZo3IydkrTlzEZnG9NSMIV265m3+beay8
 BNkvEPlkajB7n3JkB2KKpuiiAkpL6hcId2rsHNT50TPfrdC7XLd95OIvkCdGhzQggdEm3nFYjMk
 v0g8vtqZBT+Y2tqkr1ksboYT0EeMMGOZiEsM112i+vTgoUfKI05P/TSDr+bWcQgC/jRUiODdHr0
 di42jFLg==
X-Gm-Gg: AZFdTZdaJvrEDYR9BfQVdfzpIjP0rtBQlPCK+ZpxsktN8zaXAtTku3CuxZX1iFy8pPl
 gx4bOsWQwRL4j4hQlLtKm1SBgvO48bHzST1VIs+tefJWxsWGuWNGOegJnv+drX5xXXwZ2284est
 OWj+kEqSpELPHgcC2wK44oFi4uNVVWvQ9vVXRAjLARcJWb2HSUOi6go0bVhuLbpIOW+Tv/NFnBV
 5wXM3fwReupKqJXoJ+zobVv9NQTw394ZsiDvjI8AZmS++isEuW3DccZYJhpbCnZtkVoDoa7zCgZ
 luAwRhpDGSYSKFRjEeA0Cx6eaiikIlaBMTAL+RoCxolQpGAp3XpZeuEGIUqXAjHuYnQjSu1A/np
 x47ax/hlVWvs/1POn3sKkjGw+VIDh30kmnnObwhPWrYOxJYeyCfEhgFi/kd1nU+XBf08RqXuHjF
 3cMgtbyvp2AALfJ7xiujyzJBl2WFPCdgXqPJBpAwWpleSOO/fuvWTGGu1YLfGrpi09Vcxifa/HM
 IqRcYSsm7okEXzd+Gc4ef5HOyOAt9zqtf9bBXefkf/LuYgtq6jTSxwGPJSKZ9r0OOJ0QhMiM/rU
 CDIMzEbJP+0Jyq8uQhf+kB1AkPTcceA02GosdpSSbGVN0tbF539EYmkYf7cqaSwaNTJ/3O8OAqi
 7OsK7M4dFwXZPLPwlygpREQZushu4o2hxDXpfOlDTMXwoP1l2MSO0x1Uc06RVCvk89vpC17tA+J
 hxSDJFhsZp87pASpaIpls1KsEUJ+iYf3ouTwZgSBk6zNSZ9hTD+sxDl8hO69U=
X-Received: by 2002:a05:6512:159c:b0:5c3:a1f9:c444 with SMTP id
 2adb3069b0e04-5c51891f979mr1644979e87.31.1797264176174; 
 Mon, 14 Dec 2026 08:02:56 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e64d261772sm11415045f8f.51.2026.12.14.08.02.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 08:02:55 -0800 (PST)
X-Google-Original-From: "Frank Lichtenheld (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 14 Dec 2026 16:02:55 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: Id6cb6e0d365b3985f6142159b8ebf9bdaafdd408
X-Gerrit-Change-Number: 2429
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2429?usp=email>
X-Gerrit-Commit: 71ca0201f86b649ae9339202da3af568c86b3950
References: <gerrit.1797264174000.Id6cb6e0d365b3985f6142159b8ebf9bdaafdd408@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3MjY0MTc0MDAwLklkNmNiNmUwZDM2NWIzOTg1ZjYxNDIxNTliOGViZjliZGFhZmRkNDA4QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <1c3c369d0a913da6d9dfd95d676e0b9805fd8a87-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xd8sq-000000002z2-0Gll
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: cmake: Document
 that minimum version is at least 3.20
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Frank Lichtenheld \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: frank@lichtenheld.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Frank Lichtenheld \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============0574382807484794729=="
X-Spam-Status: No, score=-14.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============0574382807484794729==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="C5waIs6NsBk="; charset=UTF-8

--C5waIs6NsBk=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2429?usp=3Demail

to review the following change=2E
=


Change subject: cmake: Document that minimum version is at least 3=2E20
=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

cmake: Docume=
nt that minimum version is at least 3=2E20

For cmake_path()

Reported-by: =
Aravind O R <aravindor@gmail=2Ecom>
Change-Id: Id6cb6e0d365b3985f6142159b8e=
bf9bdaafdd408
Signed-off-by: Frank Lichtenheld <frank@lichtenheld=2Ecom>
--=
-
M CMakeLists=2Etxt
1 file changed, 1 insertion(+), 1 deletion(-)



  git=
 pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/29/2429/1

di=
ff --git a/CMakeLists=2Etxt b/CMakeLists=2Etxt
index d9a0369=2E=2E5c0118e 1=
00644
--- a/CMakeLists=2Etxt
+++ b/CMakeLists=2Etxt
@@ -1,4 +1,4 @@
-cmake_=
minimum_required(VERSION 3=2E14)
+cmake_minimum_required(VERSION 3=2E20)
 s=
et(CMAKE_CONFIGURATION_TYPES "Release;Debug;ASAN")
 project(openvpn)
 

-- =

To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2429?usp=3Demail=

To unsubscribe, or for help writing mail filters, visit https://gerrit=2Eo=
penvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: newchange
Gerrit-Pro=
ject: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Id6cb6e0d365b3985f614=
2159b8ebf9bdaafdd408
Gerrit-Change-Number: 2429
Gerrit-PatchSet: 1
Gerrit-O=
wner: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: Arne Sch=
wabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@l=
ists=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2=
549=2Eorg>

--C5waIs6NsBk=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Frank Lichtenheld would like =
Arne Schwabe to <strong>review</strong> this change=2E
</p><p><a href=3D"ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2429?usp=3Demail">View Change</a><=
/p><pre class=3D"blocks" style=3D"font-family: monospace,monospace; white-s=
pace: pre-wrap;">cmake: Document that minimum version is at least 3=2E20<br=
><br>For cmake_path()<br><br>Reported-by: Aravind O R &lt;aravindor@gmail=
=2Ecom&gt;<br>Change-Id: Id6cb6e0d365b3985f6142159b8ebf9bdaafdd408<br>Signe=
d-off-by: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt;<br>---<br>M CMa=
keLists=2Etxt<br>1 file changed, 1 insertion(+), 1 deletion(-)<br><br></pre=
><pre class=3D"blocks" style=3D"font-family: monospace,monospace; white-spa=
ce: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/cha=
nges/29/2429/1</pre><pre style=3D"font-family: monospace,monospace; white-s=
pace: pre-wrap;"><span>diff --git a/CMakeLists=2Etxt b/CMakeLists=2Etxt</sp=
an><br><span>index d9a0369=2E=2E5c0118e 100644</span><br><span>--- a/CMakeL=
ists=2Etxt</span><br><span>+++ b/CMakeLists=2Etxt</span><br><span>@@ -1,4 +=
1,4 @@</span><br><span style=3D"color: hsl(0, 100%, 40%);">-cmake_minimum_r=
equired(VERSION 3=2E14)</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+cmake_minimum_required(VERSION 3=2E20)</span><br><span> set(CMAKE_CONFI=
GURATION_TYPES &quot;Release;Debug;ASAN&quot;)</span><br><span> project(ope=
nvpn)</span><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2429?usp=3Demail">change 2429</a>=2E To unsubscribe, or =
for help writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2E=
net/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"htt=
p://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=
=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://=
gerrit=2Eopenvpn=2Enet/c/openvpn/+/2429?usp=3Demail"/><meta itemprop=3D"nam=
e" content=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerr=
it-MessageType: newchange </div>
<div style=3D"display:none"> Gerrit-Projec=
t: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master </div>=

<div style=3D"display:none"> Gerrit-Change-Id: Id6cb6e0d365b3985f6142159b8=
ebf9bdaafdd408 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 24=
29 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 1 </div>
<div style=
=3D"display:none"> Gerrit-Owner: Frank Lichtenheld &lt;frank@lichtenheld=2E=
com&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &=
lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerri=
t-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
=
<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvp=
n@rfc2549=2Eorg&gt; </div>

</body></html>
--C5waIs6NsBk=--


--===============0574382807484794729==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============0574382807484794729==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============0574382807484794729==--

