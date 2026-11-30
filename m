Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B310C606A31C
	for <openvpn-devel@archiver.kernel.org>; Mon, 30 Nov 2026 13:45:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=UXv6g+KZ;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=mNVyKgqH;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=bYc/yLqr;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=BrEY7a7h
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=VXiAP9U7WtY0GTxBocXhl1PQUtN0z+H/yT9OnWl/xpQ=; b=UXv6g+KZDQmpYUSGS7ewpMVLMG
	tUhPXOExNQepiDEK3vVrapBRvhU3/8iXScO/DQBiNhYAydRr2eQo7sz+vdb3ywUhZFhI8vwgvJXRq
	ELbDTZ04uIIkAaoPdNgtVNES1ipHq5/tp/NMD1hiGgP0IcNpLTkK3vJSkc3lV/isIBSk=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xY1hd-000000006mZ-3JEK;
	Mon, 30 Nov 2026 13:45:57 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xY1hd-000000006mQ-0EZA
 for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 13:45:57 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=DpETKNbX5lkydGM2zQ+kN+wXaKhGHTslZrFiiWkH5zw=; b=mNVyKgqHaTFyh57I5UsoGpHB/R
 1P1KH8BZLS9HuIQp4ZFAKFgM1RFBB5U5Nc9+64F2d35WuW+0bWzYHxHbyQA67bbI2o/dmJ9GcPgOV
 /Yg/ptnN8t22rFdkKc6ouGdGZaCE2zgXq1V7uWiV/q3QPsfYquG6WScC57FXjUUqDuzc=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=DpETKNbX5lkydGM2zQ+kN+wXaKhGHTslZrFiiWkH5zw=; b=bYc/yLqr5mn4pvMpK6FHGwuyeN
 IM6uxkazcJpPFcgPsTWLwQG5+0FWyx4aXxf2S5r19bK0j4dHiSxDTUf84hrd782I3rki3oaUHaqHm
 TP7lCRknxy/mqQ6/Oc9o5UPwRoWXc29FEwD7KU6NCQlSRuuFPa3cOUBPtRVngEQpacDQ=;
Received: from mail-wm1-f45.google.com ([209.85.128.45])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xY1hb-0000000077h-0OIf for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 13:45:56 +0000
Received: by mail-wm1-f45.google.com with SMTP id
 5b1f17b1804b1-4a5177d78c7so108122305e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 30 Nov 2026 05:45:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796046348; x=1796651148; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=DpETKNbX5lkydGM2zQ+kN+wXaKhGHTslZrFiiWkH5zw=;
 b=BrEY7a7h0CziMiwCeSPGJgZQBZ0JzpCzbtLeGKPrHhcKPIETabEFAYXYdnOQHClNrb
 kIRuYw62s/A7/gM99EYI36Q+a3EVEPXEEJGaCCBp5R3Mbts0n3keSjTdBT5TddD19eQv
 YWS3AaLv+znlxvg9C2Ozr+bjV8rP1wELl9iYFhoniz/juQlhrB271VTbDYHiPmOYXngK
 1OqE7pin3xvBxSsbb5vpgUmIQ/cgTE4jqml8qiT0zz8WMb9JvTzBrB5kOvU/l8/VK09m
 JCFAtcPweq97YLvMMVNnaXC8W3M3mHPleL+P6vRVeX84r5v7u48Ek2R23QdKRCljha/f
 7LrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796046348; x=1796651148;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=DpETKNbX5lkydGM2zQ+kN+wXaKhGHTslZrFiiWkH5zw=;
 b=RJxf2yne8J7350WhEzzi4tqmQGPQDjhHRaAgyer0vR6TPwWmhnAUCJXa8BpkxeDzpn
 Roxm4nQ9k/JdSNIf6IskrtZL/0pjqtsbSlJxU2nrYgKdqcPdZQtEQP5Hiro1kgLwBfeR
 Wx0brmEK/kgFhlHF72EAWWsQQvdgx0QI78Adsqhgb/dx8my14KEjKBHIhtqfotSPFtVt
 iWFx2zVnv7pmP4OX2vpvRPOHAlWCsNIwfVgPKRfSVDm6FZZ5v86yu331bJkB5ADJsQyU
 dH2H0sXaMILZhlTUY2wdJoIUItz5AGwD3Dz3yGIWk7Un+16gNEFXvMh7nbWk1Gn43tmH
 1nUg==
X-Forwarded-Encrypted: i=1;
 AL+hErFzSbdlKfdr6ogVIbS2QRXbIWMA7sRr9co3Q+zNhA8Cl5K9VBplNVE3TyGtpoSJcSFXJVCD5BSQwcPIyWgl@lists.sourceforge.net
X-Gm-Message-State: APuU4Z/9nLUA/CtUle0adjElVrlmIjBi4BkqkbQpuT6YU8S8gMChDXAX
 SCtCu8A44inxuvUKjY+V/2xjClVYjOqIwYlLamAEQzZBbzs55e12eucKci0P6Cen2Yn/4MCSXOL
 r7B1C3I822kYkvOzawTigUkMR+PeRmfhqf0Xp6SZtP8jaEkNb68uvOVgjnWDwMstlFHSK
X-Gm-Gg: AZFdTZdft7UlHQvZPCDprGDrtKy2yj9FubGKCzzTw3/J4ajduHZY48kuPgVX6Aw4DGp
 rtzFWv+Rdj99s1pYJvmZWDF2eSXpqu8yKQnMJUnkJmetmdmCwLusuhL8eujqGLMyP9utJfwj4UE
 BHD2bdF1Y3SvQW/YylBaSP11FOrsYvHIC42n3O1tUTXJiTELlfZPrzz+ItVpHYBpb7dz6agQLyk
 FmX3tXDx6Yc/wsu/poVhP1E4lITMegWrhpPR3L75GBnBO3U8SOwh7WymdrWEp7R3A8F7gIP7VJ/
 FtMq2FtYIEZ2RftKMtP9ceetST6N40CO1hhSt4H9/na43I0h/uKE7tmosV7iEojJx76URRbZDWt
 vqOSulLlsYmaoTf1LXiCBRoWA56Bb3B/qSedp45gkjCaHnebPbDcwawQsM1+4kkWi9iw2a0b9Zc
 W3eTnGF5TagYXsk6ivmTEBnqlxP+yT0TMDQMvphc+gQtTIah4HuGE9rLiuwrTBGhPkKnJrNMVmW
 WvveAYceTrxLoCK9SC0s8j+W64PkTooYwlTEWhtzNwFse0suwJkDVo4A7AEto1d8c2S9RJ1JNKS
 rXf14TALb87sH+lQF8Z4B0zI62sl9nCiZoF7c6zcLZPp0Nqf+/1ZJ609yBex2axTIAXvKrx51cZ
 3Y/JYQ0jXl5XCJYIbBW1uh5xols4HI7WmuWfd79lQ9wZtp0YFez3CQAkun+CPkfnjMx/Mno1udi
 R8BUpRXXEsS/8wWx4W
X-Received: by 2002:a05:600c:a088:b0:4a8:cb23:f71b with SMTP id
 5b1f17b1804b1-4bb8880b7bamr610544435e9.18.1796046348355; 
 Mon, 30 Nov 2026 05:45:48 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb88442693sm855290375e9.1.2026.11.30.05.45.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 05:45:48 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 30 Nov 2026 13:45:46 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I459bcd0193347698b274b0d79b8f187289d4589b
X-Gerrit-Change-Number: 2369
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2369?usp=email>
X-Gerrit-Commit: bae72170a757a58ca7e352a869732a2ff525a06a
X-Gerrit-Comment-Date: Mon, 30 Nov 2026 13:45:46 +0000
In-Reply-To: <gerrit.1795964195000.I459bcd0193347698b274b0d79b8f187289d4589b@gerrit.openvpn.net>
References: <gerrit.1795964195000.I459bcd0193347698b274b0d79b8f187289d4589b@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk1OTY0MTk1MDAwLkk0NTliY2QwMTkzMzQ3Njk4YjI3NGIwZDc5YjhmMTg3Mjg5ZDQ1ODliQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <3c88a7dd5f46c2829ac8c7a894b9009df1a928af-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 2.0 (++)
X-Headers-End: 1xY1hb-0000000077h-0OIf
Subject: [Openvpn-devel] [S] Change in openvpn[master]: mroute: remove
 leftovers of the PF removal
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
Content-Type: multipart/mixed; boundary="===============4146662187014825836=="
X-Spam-Status: No, score=-1.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============4146662187014825836==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="QiMSlLDzF/Q="; charset=UTF-8

--QiMSlLDzF/Q=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Frank Lichtenheld=2E

R=
=C4=83zvan Cojocaru has posted comments on this change by R=C4=83zvan Cojoc=
aru=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2369?usp=3Demail )

Cha=
nge subject: mroute: remove leftovers of the PF removal
=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 2: Code-Review+2


-=
- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2369?usp=3Dema=
il
To unsubscribe, or for help writing mail filters, visit https://gerrit=
=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-P=
roject: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I459bcd0193347698b2=
74b0d79b8f187289d4589b
Gerrit-Change-Number: 2369
Gerrit-PatchSet: 2
Gerrit=
-Owner: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Reviewer: Arne =
Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Frank Lichtenheld <fr=
ank@lichtenheld=2Ecom>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mailb=
ox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet=
>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Attent=
ion: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Comment-Date: Mon, =
30 Nov 2026 13:45:46 +0000
Gerrit-HasComments: No
Gerrit-Has-Labels: Yes

--QiMSlLDzF/Q=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Frank Lichtenheld=2E </p>
<p>R=C4=83zva=
n Cojocaru has posted comments on this change by R=C4=83zvan Cojocaru=2E</p=
><p>Patch set 2:<span style=3D"border-radius: 3px; display: inline-block; m=
argin: 0 2px; padding: 4px;background-color: #d4ffd4;">Code-Review +2</span=
></p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2369?usp=3Dem=
ail">View Change</a></p><ul style=3D"list-style: none; padding: 0;"></ul><p=
>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2369?=
usp=3Demail">change 2369</a>=2E To unsubscribe, or for help writing mail fi=
lters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail=
">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMe=
ssage"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/V=
iewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/=
openvpn/+/2369?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change=
"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: comment <=
/div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div styl=
e=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:none=
"> Gerrit-Change-Id: I459bcd0193347698b274b0d79b8f187289d4589b </div>
<div =
style=3D"display:none"> Gerrit-Change-Number: 2369 </div>
<div style=3D"dis=
play:none"> Gerrit-PatchSet: 2 </div>
<div style=3D"display:none"> Gerrit-O=
wner: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=
=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=
=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Frank Licht=
enheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> =
Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
=
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lis=
ts=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Atten=
tion: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"=
display:none"> Gerrit-Attention: Frank Lichtenheld &lt;frank@lichtenheld=2E=
com&gt; </div>
<div style=3D"display:none"> Gerrit-Comment-Date: Mon, 30 No=
v 2026 13:45:46 +0000 </div>
<div style=3D"display:none"> Gerrit-HasComment=
s: No </div>
<div style=3D"display:none"> Gerrit-Has-Labels: Yes </div>

</=
body></html>
--QiMSlLDzF/Q=--


--===============4146662187014825836==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============4146662187014825836==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============4146662187014825836==--

