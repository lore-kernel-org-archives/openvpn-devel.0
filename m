Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2276606A336
	for <openvpn-devel@archiver.kernel.org>; Wed,  2 Dec 2026 12:10:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=fx5xKJNL;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Ydp1cZJG;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=dzAetvXs;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=azqVHIuH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=QjHwDWl6Y94Z3w7isifnEu1Fya5fVg22c73dCSPgJEo=; b=fx5xKJNL8IWQLVUWXUmSAyHdlO
	BnJMvY8qo+S98FczzZ+ar5vbFFE+ESZKiMTlDRosS2bwPZK9D4Qkm48wkDjJH1J3No6A+qdyofC21
	DzwxzfzyWWYe+pMBGxmknGtjj81VQBLWoTYjiM4GQZXSWXnNvKyKC54n0m868GcYukbQ=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xYjAB-000000005sR-0uqH;
	Wed, 02 Dec 2026 12:10:19 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xYjAA-000000005sK-0TZS
 for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 12:10:18 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=sTVikgkKe/NYiqIbR5uI/e/hGkGrIgu5iaJGYPSPDFw=; b=Ydp1cZJGXn+eipT+kNVyFjXzCh
 pfH03tpzCxyYfN0BaQ+Dt1pjhRrBG4xDXUe4DSRGQq1sQJtVZ7qNPcg8qq5YFf+HbvSCbht7PURtC
 wVv+JBGARd2iDDe4JZ9+ONm8YCtzyXXxFZfjLm7imZSmV+ZliWdxW7ers+FrY7shbVBY=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=sTVikgkKe/NYiqIbR5uI/e/hGkGrIgu5iaJGYPSPDFw=; b=dzAetvXsvRoPcH0vIUUarVPjOh
 d+XwA8xKyc2X1mduq5KfwvCEvlVW2lZDNpVr1lc3EqUMbujiCLnenhP8TvyC7cOYIQIRNwuBfEtzn
 /U+y8PhmBPp/TSmTg/Xm/0Fzj9cMTUoRlfqzCMMOia9sXppHF8XNlBCAy4VuUlBjUC28=;
Received: from mail-wr1-f47.google.com ([209.85.221.47])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xYjA8-000000000Z2-1wWs for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 12:10:18 +0000
Received: by mail-wr1-f47.google.com with SMTP id
 ffacd0b85a97d-490c3ae81d3so8272999f8f.2
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 02 Dec 2026 04:10:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796213410; x=1796818210; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=sTVikgkKe/NYiqIbR5uI/e/hGkGrIgu5iaJGYPSPDFw=;
 b=azqVHIuH50tl3FEndZ7H4p1tKz4oM2ndfcUT6wCcO0UL6gVQXBECkb/yZhlIMFwtgP
 Hsos5AIhKTBgEOdpGKFzKJgy/YfrBWdz3yFhKOddL0UyKM/JJOgVlhofFpK3PyBGxKKo
 f2zUIiPYlNbsIZLv07Zo2//fvAgaMp0vt+KWOXQFvPWTadcgf9qBEuIvwrEaZ6FFazER
 1FR0+dbfE3S/XFc7aBJKGXC8Eyk2KkKQPvUWkdexvxHtlvdpsZxl5u7j9KrBJ0Hb14x0
 P5Xph36tjSmuxa1apAn3VzZKQCof2DOBNdPN/+ydytR6ERRmtSFYWdOkuvXfgpZeJZPT
 yV/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796213410; x=1796818210;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=sTVikgkKe/NYiqIbR5uI/e/hGkGrIgu5iaJGYPSPDFw=;
 b=VnMAgvGXKwLdgIBrzBIt9OgjvunjY8HFiJB9bc9vA2xaRYjalo62ikitDlTNYl0vgv
 CM1koTmP2N9ZITg+kTm9oL+DHdK6eF2HTd4YRmD2vyFOP+C/SmOU9EIdo8nwcNjpqwF9
 2lj2L9OqEmnfYnTUbDJ7+Z5nYDAHAh54qeEhjaROBrU7/RPF0oE6aYSl8OacJ5oAhZzC
 CLJ3p8LbZeVPvKfeQjT0r6kUNYLG+iYljG6wlZAk/lDHjjjEuiB4CiE/0hivz5zVrR1X
 d3MQo1uZ8tjQlY6BXxxkVQG3zj1qaSWlKcyPHXLchriKT/KcjD8K5kUnHpEDT5ctlrS0
 1WNg==
X-Forwarded-Encrypted: i=1;
 AL+hErFrv43ku4E4fgTXpUfs886kOr/tBVDAcofKN/AjumDHLH/chaFH+/nQe/93UsS+KAw3vgQ98JSjCyiRZB4M@lists.sourceforge.net
X-Gm-Message-State: APuU4Z9JhUQt71jB7SGoB0K1YwtgjsQcUtqdy1/gFiuH8lmCXFGyDEGz
 UtHUzJAmSnMcR0zjQNVKLbFAGpqkxF7K1toNz8uO4cG1FsuB5TACz1dgE6APSWvZstx4k27aXcD
 XmmPbSfcHUY34fWUQqaPKmNSGTJC4qUImhKmW85Z6p0KZSR3si8Blu3fG6OKdrD9ONZe7
X-Gm-Gg: AZFdTZdppL6Rf2jHuGigwiZFMAnDsnSgsDpmrIx5oPhFPoRjdd1HxsJZxSjvwNy0IpX
 Lyc437JP9RRszS8m2ugH1HkQI/pxDcgIl9gRvoYCc10ehTg1oXb8qC1TQ8QZ3Yc1cfBAuSHzSsf
 A5u1ro2Tfe1B+na+yOyubi2z+Fb1ap3EuZhl8sSozLh0cg+H1BFVnt1LEe4rWi9xwV36xYmuvTk
 9f1ezrKqHG0Et1h2PCVkAiLHintVo0r0/q11ea0DAgCtuGySp2om/DAXr5fVNzQGK9jGj+FrB3Q
 pGymO+ksTXXfS4rnYkiqQrsfIHAqBmoDE2xgymyQd9X3TM9Ko5lKHQ22T++LpXTcXhDE2o5BGP/
 KdE6DvKopZSSAoEIF/63FOQZ3A7YfcXsXT6Ty3/FkV39+K3dZGiJPcxwA5echt0/t++QB+p110J
 9XEwhFdUgkkPFLt3Ua+yGAavrhY99SuTPJtmO1wzGM8AzmT9cQj+iIZ35FsAX5FeMfWjIUxhich
 8joYbaTbKg2mqjqAyG+yUn6gKZdz+Ko7oPwucZghMmufA5gSPOLV+yet25H7zqi2IUh4dLZLJSJ
 279yP92FWGlTLWtt2eiekCKGFHYCFKp8BAwIJpyDeQ5FVkhUB4YQIr+k2uXddVNjJBzejdPD9X8
 3tWnOaRPeaCtHgTm+YJQyxYtbbHTJFp2TXRzs8QKzQj/19ogysTmAgHhYXxscZb1FIK/R7DDCue
 DQ1Mi4HBxpChFGlg==
X-Received: by 2002:a05:6000:2003:b0:4c7:d3ec:39a2 with SMTP id
 ffacd0b85a97d-4c7d3ec3d4dmr15026476f8f.7.1796213409734; 
 Wed, 02 Dec 2026 04:10:09 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4b33a596f9csm44550532f8f.12.2026.12.02.04.10.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 04:10:09 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 2 Dec 2026 12:10:08 +0000
To: Selva Nair <selva.nair@gmail.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: Ibd33f20108d3ca8ddc17f145502d21d2f6e6d91a
X-Gerrit-Change-Number: 2388
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2388?usp=email>
X-Gerrit-Commit: d17d11684b790584a975e90c0b565b4103b9371b
X-Gerrit-Comment-Date: Wed, 2 Dec 2026 12:10:08 +0000
In-Reply-To: <gerrit.1796183260000.Ibd33f20108d3ca8ddc17f145502d21d2f6e6d91a@gerrit.openvpn.net>
References: <gerrit.1796183260000.Ibd33f20108d3ca8ddc17f145502d21d2f6e6d91a@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MTgzMjYwMDAwLkliZDMzZjIwMTA4ZDNjYThkZGMxN2YxNDU1MDJkMjFkMmY2ZTZkOTFhQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <0cb1b906bf1a539a98fa8fa097a9bbcea50b54b3-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xYjA8-000000000Z2-1wWs
Subject: [Openvpn-devel] [S] Change in openvpn[master]: pkcs11: Initialize
 pkcs11-helper early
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
Reply-To: razvanc@mailbox.org, arne-openvpn@rfc2549.org, selva.nair@gmail.com,
 openvpn-devel@lists.sourceforge.net
Cc: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============0843794828631943674=="
X-Spam-Status: No, score=-2.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============0843794828631943674==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="ctBHTv74XLE="; charset=UTF-8

--ctBHTv74XLE=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Selva Nair=2E

R=C4=83z=
van Cojocaru has posted comments on this change by Selva Nair=2E ( https://=
gerrit=2Eopenvpn=2Enet/c/openvpn/+/2388?usp=3Demail )

Change subject: pkcs=
11: Initialize pkcs11-helper early
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E


Patch Set 1: Code-Review+2

(1 comment)

File src/o=
penvpn/init=2Ec:

https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2388/comment/8=
f2b2560_6b7b5988?usp=3Demail :
PS1, Line 780:         if (!pkcs11_initializ=
e(true, c->options=2Epkcs11_pin_cache_period))
`pkcs11_initialize()` alread=
y `M_FATAL`s on each failure path, so this branch is unreachable=2E



-- 
=
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2388?usp=3Demail
=
To unsubscribe, or for help writing mail filters, visit https://gerrit=2Eop=
envpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-Projec=
t: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Ibd33f20108d3ca8ddc17f14=
5502d21d2f6e6d91a
Gerrit-Change-Number: 2388
Gerrit-PatchSet: 1
Gerrit-Owne=
r: Selva Nair <selva=2Enair@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arn=
e-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mai=
lbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2En=
et>
Gerrit-Attention: Selva Nair <selva=2Enair@gmail=2Ecom>
Gerrit-Attentio=
n: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Comment-Date: Wed, 02 D=
ec 2026 12:10:08 +0000
Gerrit-HasComments: Yes
Gerrit-Has-Labels: Yes

--ctBHTv74XLE=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Selva Nair=2E </p>
<p>R=C4=83zvan Cojoc=
aru has posted comments on this change by Selva Nair=2E</p><p>Patch set 1:<=
span style=3D"border-radius: 3px; display: inline-block; margin: 0 2px; pad=
ding: 4px;background-color: #d4ffd4;">Code-Review +2</span></p><p><a href=
=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2388?usp=3Demail">View Chang=
e</a></p><p>1 comment:</p><ul style=3D"list-style: none; padding: 0;"><li s=
tyle=3D"margin: 0; padding: 0;"><p>File src/openvpn/init=2Ec:</p><ul style=
=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; padding: 0 0 0 1=
6px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2388/comment/8f2b2560_6b7b5988?usp=3Demail">Patch Set #1=
, Line 780:</a> <code style=3D"font-family:monospace,monospace">        if =
(!pkcs11_initialize(true, c-&gt;options=2Epkcs11_pin_cache_period))</code><=
/p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-wor=
d;">`pkcs11_initialize()` already `M_FATAL`s on each failure path, so this =
branch is unreachable=2E</p></li></ul></li></ul><p>To view, visit <a href=
=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2388?usp=3Demail">change 238=
8</a>=2E To unsubscribe, or for help writing mail filters, visit <a href=3D=
"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><d=
iv itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope i=
temprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itempr=
op=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2388?usp=3Dem=
ail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<div s=
tyle=3D"display:none"> Gerrit-MessageType: comment </div>
<div style=3D"dis=
play:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Ger=
rit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: Ib=
d33f20108d3ca8ddc17f145502d21d2f6e6d91a </div>
<div style=3D"display:none">=
 Gerrit-Change-Number: 2388 </div>
<div style=3D"display:none"> Gerrit-Patc=
hSet: 1 </div>
<div style=3D"display:none"> Gerrit-Owner: Selva Nair &lt;se=
lva=2Enair@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Revie=
wer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"d=
isplay:none"> Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eo=
rg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;ope=
nvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"=
> Gerrit-Attention: Selva Nair &lt;selva=2Enair@gmail=2Ecom&gt; </div>
<div=
 style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rf=
c2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Comment-Date: We=
d, 02 Dec 2026 12:10:08 +0000 </div>
<div style=3D"display:none"> Gerrit-Ha=
sComments: Yes </div>
<div style=3D"display:none"> Gerrit-Has-Labels: Yes <=
/div>

</body></html>
--ctBHTv74XLE=--


--===============0843794828631943674==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============0843794828631943674==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============0843794828631943674==--

