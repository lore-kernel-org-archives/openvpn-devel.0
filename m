Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C74D606A337
	for <openvpn-devel@archiver.kernel.org>; Mon, 30 Nov 2026 15:46:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=M6hWvLVU;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=b0DcTJnV;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=aQ8itfDz;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=GD97Rh6u
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=UZpPUadJm+nrKn8G84WBBmx0M+iL2mt7SgBh2kyXEJE=; b=M6hWvLVUzw1xDxRiZ/XSd/qBZj
	PPGO8wIblyPFWk1dcEkkrT26Y1aLYVYqgsLY8SMmHRBiO2MENQaJqp/jrByzbCyDOR7ANZ+fjtLrl
	cU2DO0bD+jhioqT85preBGP++Q4rHmVENTzMa01YRzFRy4JF2H6qC0xna9vaSYuIrrFc=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xY3aQ-0000000012b-1p8I;
	Mon, 30 Nov 2026 15:46:38 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xY3aF-0000000011W-3nsd
 for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 15:46:27 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=lZiZUGqL//MOiohZcbsNAbpK6G+KzCO1t8eMYzDKAko=; b=b0DcTJnVUgiRsuyhcxouOsnI4I
 t+pTtEjGd4jRs2EJk2uU6r58tVFIooyisP0ThNmJhFarIuSi4r98w8U5USV2hhlZawulfR5xNV3kP
 LkkVsaOLIQN3dvMczdfxCABg/K0eFTapXt9Y7B8guSlllSh/W3aAWnHvNb/tZ6nAkIjo=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=lZiZUGqL//MOiohZcbsNAbpK6G+KzCO1t8eMYzDKAko=; b=aQ8itfDz5hNz4W8FM9MNLrSlNm
 /dztKHiI08mzxoNejYxVxGD9MAYRbE6fD0G4cdfLZ6W0WL4qclRGkYhdhoql/nD6ZPiiv6FKwaJcs
 10zylAhg6qi0LNLMbJq5ZzHJsjOUB0iC5b6Tf0iPYdzzsI61UjYMw+svc+B7Xf25DyFM=;
Received: from mail-wm1-f51.google.com ([209.85.128.51])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xY3aA-000000002P5-1WiT for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 15:46:22 +0000
Received: by mail-wm1-f51.google.com with SMTP id
 5b1f17b1804b1-4bb6057b333so53069155e9.3
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 30 Nov 2026 07:46:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796053576; x=1796658376; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=lZiZUGqL//MOiohZcbsNAbpK6G+KzCO1t8eMYzDKAko=;
 b=GD97Rh6ugZ5vQCD7SQhVHGpzGulmpITvjaC7FRssW+1EzVJBtkwVhMdTi6ef1d9lPt
 7e6rKd59T6U561U/ataN2tsKjuJ9c6TyejDPhl8Wn0ltESgS6RmsWRbDlPiiUynEIy/R
 neSFwFrtabrtQfYvzPaoUtFqpnatNSaZZlm/x/nSdDiwUPp+h9s1OBbM4lz//RtQm/vU
 9xQewnXZTAVEBF2bbmYUWWWbrRBJtmJ8O9gl3irrBqJ/xkjVkd/tPdlZhG+11LAdh4vz
 XOckBw/TMmwFo6KmskiLS726Givqa/eEDdQkv48JH8RWYBSOC/AnHXDBwgit+ia3nbqI
 FtLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796053576; x=1796658376;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=lZiZUGqL//MOiohZcbsNAbpK6G+KzCO1t8eMYzDKAko=;
 b=LyilDuaaYpTVkyunewlLV24r8HLfIqqRU/kJS4Mii5NNtWo5X0rA1StatCNiD8TTOy
 ZrWKqhKA1uQ0C1SzZel3tZClyAagP5GNBLvbRAJ2aHRhyOXHMQCx0P22c57DDVbbDnhH
 v86DLvZK8mDkWEv+jcc4Bd2QuJW3sOZsDzeJ6Vk74/oUOwk9Yum0oY2O7BTz5xb2UfLX
 TklfXYfQHeSgxgKgP+S341cTQqKoV0QHoazngpyyGlogJxCies/TrfK3/N0Q0hjvNvWO
 i2DIunlA57fTcUr0U+M6WPc+vz8ci1pPcHmQts/6KPHTSkikkHSHgGfA+GJaVrBSOOxr
 JsQQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEdtIpX8JGDVZFiPSGAVEExXja2McdGaq3dGLwTP9TYH48WXxxi+6m807MJY7finbIlhii5vM6ofWcu+urM@lists.sourceforge.net
X-Gm-Message-State: APuU4Z8Fw42ERDC3jQ9nydeAu2DU/aRzJexHeez9rtnKFQIVCxEAi6Nj
 Ye8WA/idMKE8zTtWNWEktJJmc4ODpNWwWrT9VnPS2pde6ZOoEmsTc7EsrkiKHiMQYiLFnoxdqx3
 ihH1lBPFFP5UCWajANbhzZHn2q24mUkgTkvPzT5BK6knbh+vnpB79Td8qjVUCmm+rLiLW
X-Gm-Gg: AZFdTZfEOrryNu4xP/X8IIjPntcqZB/IGxoM0sCHWgQnGs2KZZvFhIPiggyQwvjrFsh
 dryl8PZnd2xbHyV8vIDmP1qOhS0RrqlVjZrau5yeijqXvppVA/uFPmETHif6eC5s8Z7HO6Q9v9H
 WTyMo1WrYcO+FEJGfKieK8cum/JVvUM0ENz0v8I5cY/YIg9OucwHnXJMIJ3gET/dq8Z4n0RXyWu
 NTVvEUsuDPggUVVLIgh4gqZdvfBvfzy2S5iILnarkciB18/br/UUlOHoLO8T4jxDo/hs2PSzWIU
 z4SW0oHMO8Xcxhva0qlzaYdWMVIuyJVsl5Or4dLavwBz2XSbLFzRooQHBO0vh3P+0BYSV6xk354
 4Z12Eq9R8NROkXGDDGw1dilYmUef3AKbPMLbl0GygkuhwPASkZ45fzhx085DBykUqkTRnvbGWpN
 xSdaQ7Z1XeoycdXlmzzDF1IPbZ81VD2EJ+LtR1vhAM42wGUqqQUMTxV73Ht0lAYdCYf1Uncp965
 UaQTfotYiQPfhTofzBYRFmqD/BKy9d45hygleGED7vWoXng7603ID9gCozaMNp4VziHqPC2f8el
 hEVNlJQ1qw60aRDoBQ32KuHm7SXDJVUZlIv/Y8mrFWtm2NjDvk42jMazPBqTG4ckAQ5yjX6+o8v
 VfMK39GfteHfgj7Be2X+5ppzPIU9PsYthl2w+Cv+W1C96gq4YcFNBpWySZYJMkG+jryeETyk7Yt
 z/4flJEbC8J/ab76E=
X-Received: by 2002:a05:600c:1911:b0:4ba:38a9:85e3 with SMTP id
 5b1f17b1804b1-4bb8880eecbmr715139515e9.12.1796053575453; 
 Mon, 30 Nov 2026 07:46:15 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb884b8429sm1473868405e9.14.2026.11.30.07.46.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 07:46:15 -0800 (PST)
X-Google-Original-From: "Frank Lichtenheld (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 30 Nov 2026 15:46:13 +0000
To: Aravind O R <aravindor@gmail.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: I8fe2cbeadde3bad2185c4cee824ed2fe307e29e2
X-Gerrit-Change-Number: 2213
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2213?usp=email>
X-Gerrit-Commit: 9cbbf819dcc352e59843110c3bb0ceae5378245d
X-Gerrit-Comment-Date: Mon, 30 Nov 2026 15:46:13 +0000
In-Reply-To: <gerrit.1794933726000.I8fe2cbeadde3bad2185c4cee824ed2fe307e29e2@gerrit.openvpn.net>
References: <gerrit.1794933726000.I8fe2cbeadde3bad2185c4cee824ed2fe307e29e2@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk0OTMzNzI2MDAwLkk4ZmUyY2JlYWRkZTNiYWQyMTg1YzRjZWU4MjRlZDJmZTMwN2UyOWUyQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <b85226e4d5b21a03c38d6fa2ff0d8fe361cb4ef0-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xY3aA-000000002P5-1WiT
Subject: [Openvpn-devel] [M] Change in openvpn[master]: configure: add
 compiler and linker hardening flags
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
Reply-To: frank@lichtenheld.com, aravindor@gmail.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Frank Lichtenheld \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============2405190641145058111=="
X-Spam-Status: No, score=-2.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2405190641145058111==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="J5VEC0/TFp4="; charset=UTF-8

--J5VEC0/TFp4=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Aravind O R, Arne Schwabe=2E

Frank L=
ichtenheld has posted comments on this change by Aravind O R=2E ( https://g=
errit=2Eopenvpn=2Enet/c/openvpn/+/2213?usp=3Demail )

Change subject: confi=
gure: add compiler and linker hardening flags
=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 3:

(1 comment)

File configu=
re=2Eac:

https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2213/comment/8c5c296f_=
9576f897?usp=3Demail :
PS3, Line 1300:     ac_c_werror_flag=3D"yes"
> This =
does not seem to do what you imply it to do (at least not always?) I have e=
nabled logging confi [=E2=80=A6]
Full config log on the mailing list: https=
://sourceforge=2Enet/p/openvpn/mailman/openvpn-builds/thread/mailman=2E6368=
5=2E1796052430=2E1621=2Eopenvpn-builds%40lists=2Esourceforge=2Enet/#msg5944=
1343



-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2213?=
usp=3Demail
To unsubscribe, or for help writing mail filters, visit https:/=
/gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
G=
errit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I8fe2cbeadde=
3bad2185c4cee824ed2fe307e29e2
Gerrit-Change-Number: 2213
Gerrit-PatchSet: 3=

Gerrit-Owner: Aravind O R <aravindor@gmail=2Ecom>
Gerrit-Reviewer: Arne Sc=
hwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Frank Lichtenheld <fran=
k@lichtenheld=2Ecom>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esource=
forge=2Enet>
Gerrit-Attention: Aravind O R <aravindor@gmail=2Ecom>
Gerrit-A=
ttention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Comment-Date: Mo=
n, 30 Nov 2026 15:46:13 +0000
Gerrit-HasComments: Yes
Gerrit-Has-Labels: No=

Comment-In-Reply-To: Frank Lichtenheld <frank@lichtenheld=2Ecom>

--J5VEC0/TFp4=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Aravind O R, Arne Schwabe=2E </p>
<p>Frank Lichtenhel=
d has posted comments on this change by Aravind O R=2E</p><p><a href=3D"htt=
ps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2213?usp=3Demail">View Change</a></=
p><p>1 comment:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D=
"margin: 0; padding: 0;"><p>File configure=2Eac:</p><ul style=3D"list-style=
: none; padding: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=
=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvp=
n/+/2213/comment/8c5c296f_9576f897?usp=3Demail">Patch Set #3, Line 1300:</a=
> <code style=3D"font-family:monospace,monospace">    ac_c_werror_flag=3D&q=
uot;yes&quot;</code></p><p><blockquote style=3D"border-left: 1px solid #aaa=
; margin: 10px 0; padding: 0 10px;">This does not seem to do what you imply=
 it to do (at least not always?) I have enabled logging confi [=E2=80=A6]</=
blockquote></p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wra=
p: break-word;">Full config log on the mailing list: https://sourceforge=2E=
net/p/openvpn/mailman/openvpn-builds/thread/mailman=2E63685=2E1796052430=2E=
1621=2Eopenvpn-builds%40lists=2Esourceforge=2Enet/#msg59441343</p></li></ul=
></li></ul><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/op=
envpn/+/2213?usp=3Demail">change 2213</a>=2E To unsubscribe, or for help wr=
iting mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/setting=
s?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=
=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://=
schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eop=
envpn=2Enet/c/openvpn/+/2213?usp=3Demail"/><meta itemprop=3D"name" content=
=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-Message=
Type: comment </div>
<div style=3D"display:none"> Gerrit-Project: openvpn <=
/div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div style=
=3D"display:none"> Gerrit-Change-Id: I8fe2cbeadde3bad2185c4cee824ed2fe307e2=
9e2 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2213 </div>
<=
div style=3D"display:none"> Gerrit-PatchSet: 3 </div>
<div style=3D"display=
:none"> Gerrit-Owner: Aravind O R &lt;aravindor@gmail=2Ecom&gt; </div>
<div=
 style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc=
2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Frank L=
ichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:non=
e"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt=
; </div>
<div style=3D"display:none"> Gerrit-Attention: Aravind O R &lt;ara=
vindor@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Attention=
: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"disp=
lay:none"> Gerrit-Comment-Date: Mon, 30 Nov 2026 15:46:13 +0000 </div>
<div=
 style=3D"display:none"> Gerrit-HasComments: Yes </div>
<div style=3D"displ=
ay:none"> Gerrit-Has-Labels: No </div>
<div style=3D"display:none"> Comment=
-In-Reply-To: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>

</b=
ody></html>
--J5VEC0/TFp4=--


--===============2405190641145058111==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============2405190641145058111==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============2405190641145058111==--

