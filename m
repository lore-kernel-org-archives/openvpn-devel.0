Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAAC0606A320
	for <openvpn-devel@archiver.kernel.org>; Sun, 27 Dec 2026 00:10:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=cdNYYS2l;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=RLqeDtZy;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=eqEbgZGZ;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=P2WgFWxA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Q5s/EyLj+UeWyLGobeNJ1BGgQhsqxUOo/Dop1IhODsM=; b=cdNYYS2lGet0mE/E75uN+WXWlC
	URKcEradg+d5h6+6J3OV1OwZAv1jMpPTvT2jVnK3V3+AfPVnfvWIxd3FkXfR+QoknoXhXBvgqRUcz
	I8DXmvIZBhoNzBlRxhN2XsR23erkKUJm24xkALoysBh8RylWd1Mqv8OdQLbcpwfkWeNM=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xhbq0-000000004OO-0ocd;
	Sun, 27 Dec 2026 00:10:12 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xhbpy-000000004OH-454a
 for openvpn-devel@lists.sourceforge.net;
 Sun, 27 Dec 2026 00:10:10 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=ma+Tadv7+shYX5/zsRBKPhk+eQTGEBulX1nhOZ2NU8s=; b=RLqeDtZyUlU6qQGN/+062jNrRO
 w5NrZ3eHPXQpvT3Ai1fdT7cNtuA0QyP/xuWbfQdjsnCQx3+MegAnHKb6cu+RkcCtqqlhkeJvyGMt6
 AjA48sD54nonqKGidpGipH72H3ZN+TM6RQxAJKkVoCmcpIrfxLqLV/+Ni+IIroUT/Lbk=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=ma+Tadv7+shYX5/zsRBKPhk+eQTGEBulX1nhOZ2NU8s=; b=eqEbgZGZpKjJd+STbk+WFtXpDP
 y8aUAPT81OSsZOm8fOueAlQB3IMAUryWdxhenyg4qwzMlQzTsoMQq9zSzYMg45wUQLHuw7GoMOGel
 we/o8fRq/mMhSo9M9vL9XW5DYFSX/94KCiu6DK80UnpgRk+33hinaOe3ZwI8BzjmNvXQ=;
Received: from mail-wr1-f44.google.com ([209.85.221.44])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xhbpx-000000002QJ-41AK for openvpn-devel@lists.sourceforge.net;
 Sun, 27 Dec 2026 00:10:10 +0000
Received: by mail-wr1-f44.google.com with SMTP id
 ffacd0b85a97d-4f151f8c807so1770320f8f.3
 for <openvpn-devel@lists.sourceforge.net>;
 Sat, 26 Dec 2026 16:10:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798330203; x=1798935003; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=ma+Tadv7+shYX5/zsRBKPhk+eQTGEBulX1nhOZ2NU8s=;
 b=P2WgFWxAfFzNFFyop7LMEFcmrWBDaha+tuizVzXfhYkoMPZE95c1ndwUOWq0inevV3
 HKi/o0EwMqbRcC9z0x1LvydItIt3WUhL9NAZH9csnFEblbnQrDyn5wLAfP68OmHKi5Vp
 nVZBAhqiK8tCk/E+VwvOHk+qXsTAfT9zg+5Gw+hLU1hlfCrvc+UM+GlSISvD+QIVRL4A
 In5/vGNLPUch28Gm7UVh196Mzkt/ZV5Ysv0KP6nVcJIPUTOMSEFHe4IUlNbI9aWb6v74
 mA0LXaAt3NEJ3zuvH6WPsX6Do1qbfF+KxGeORxLSdXG7e+2igST6gYrT67mD9pCYxlr2
 mu2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798330203; x=1798935003;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=ma+Tadv7+shYX5/zsRBKPhk+eQTGEBulX1nhOZ2NU8s=;
 b=Ax9z6F+f2vgv4ATcni6Nc8YvU2vUlpMiww0CCr1N94eWEo6ZFBN3wKeCCHoPxwXwBE
 Vrk9/D6o9N6LiGsDTRaewJfTpWBXnTrlSTF6SPDrL+YyIE8QkMz2Ch9QdtSNJ9YHfSmM
 tfi9k4by4BUeh8sQc0EejcaPp4IgYK0ymPvBoudAdqssHVXhshRKVWiTyhvKEYx0Eg3t
 m9e9k6raI84UbuqH0XUzjtmPXBJO9gAmzlmCO+k6Ia0ksWZInwI5M3+jilCPuHFgEdC9
 imUGs7SHSMRPqEOTjkvh4KJqdCPde1qI4NcMeDC/X5LptfKZ6wa+qesBagESTZ7NK2MS
 0ZaQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFMr05J1PCSzPP3injK44Uc36z37hfXUqC8cI0lfIrkmbETFQraKxcqtMvER8oruID2eJdENQK/8QFEwVI6@lists.sourceforge.net
X-Gm-Message-State: AB4q+uGx5GYU8khPJlUxbf/NwyjPKLDtaovALDbTU2X1h3k4+FBI7o09
 OIszT1iTLsGsh/hsv5u/V2+P+27cLcOzzFrVeLXEuIJH7mjUnn1mjEGQQ4TXVhN3DObqMr4M1zT
 KbgFo5LjohuuQ1mfaM/r2je4te7CL7GKIPU+RV7h4NU7+PFdhZktLYeUkbMjLmLqlvtLE
X-Gm-Gg: AZFdTZeqCSAmTxw0Bw6GxGgwpM0hD8sRrQ1OXwY1wM6eagrLxyQO9fc8B4gJiJTba+x
 e+XNl2m0NudiXwSVA6ij8/VvzQzOLSzWov/drXuhgXdAZYPkzlFp/j4XvZ3DQ+8H1M59myOIYQm
 UBVjCK35n5jXg2731hbo5r+NMAotqzB+5rEzDSlkmFYjbEhEo8lC2T7bUzoTDZzvhLvwOTmUlt9
 i7ZpWCcTIHr9/FWs9HiC4Cs3115QMd2mMasD7dNktNib+tVeYLdz/v5YqhP0YfsmPRcgZosr6IL
 56oC3htk8EsoHtyeaGEvRHdvfhvnJCn1UlFW5IdxIu5VIF97Jl3yO0MFeuwQQNZvj7e3OhciKUt
 BmaFZpknYg+X+sEonsdgFJenfCtU9az3YROymV01ANQFqUwhdUsJdN1BY9kZQOD1xyL6v2NJAy7
 vV2s3Zc7EWVOb4qkEkPv+JT9czwg7jW3rDUJFwhAhvtlhy/j0EF1QbHOgG1p4KOQnl6eIppGGUH
 3gFImlINtBy6xS0rNb/K09OBA+iFO3jsl9gJVhWE7/721vebQOuKQv72Us8tEfpKDed7QmYtHbi
 D057qQDVTfB4gZPqHTr+tHvoie60z8b0o8KcPANmGGkn4k4BJkY5R/ILNcuR58ktXZTE0ePedBC
 4E/Y7ToHdHnqml4Osz/vHu0eezZmkBxO3SZhaBlDDJi0t+yW6uybvT9lFP1UV8Z/cQga+eeLpna
 0gD1On70rAa9CVym4vRp6FIPk6t8mJNKw9EX6uqw==
X-Received: by 2002:a05:6000:26d0:b0:4f1:3f54:2d0 with SMTP id
 ffacd0b85a97d-4f13f540363mr17305278f8f.2.1798330203169; 
 Sat, 26 Dec 2026 16:10:03 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef02241455sm50010993f8f.23.2026.12.26.16.10.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 16:10:02 -0800 (PST)
X-Google-Original-From: "Arne Schwabe (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sun, 27 Dec 2026 00:10:02 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I1c2e2a9cfe13ae7b32d1ed27a5faad00e60345fd
X-Gerrit-Change-Number: 2497
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2497?usp=email>
X-Gerrit-Commit: a2b4b21c210e0b62858d334a95d25774f55e0f06
X-Gerrit-Comment-Date: Sun, 27 Dec 2026 00:10:02 +0000
In-Reply-To: <gerrit.1798324426000.I1c2e2a9cfe13ae7b32d1ed27a5faad00e60345fd@gerrit.openvpn.net>
References: <gerrit.1798324426000.I1c2e2a9cfe13ae7b32d1ed27a5faad00e60345fd@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4MzI0NDI2MDAwLkkxYzJlMmE5Y2ZlMTNhZTdiMzJkMWVkMjdhNWZhYWQwMGU2MDM0NWZkQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <f302cdac9385e4724f2f8a73e255e9dbd33af143-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.0 (+)
X-Headers-End: 1xhbpx-000000002QJ-41AK
Subject: [Openvpn-devel] [S] Change in openvpn[master]: ACC: ensure that
 base64 encoded ACC do not contain special characeters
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
Reply-To: arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Arne Schwabe \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============5874434265563079599=="
X-Spam-Status: No, score=-2.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============5874434265563079599==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="voXHDLOvwWk="; charset=UTF-8

--voXHDLOvwWk=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: R=C4=83zvan Cojocaru=2E

Arne Schwabe=
 has posted comments on this change by Arne Schwabe=2E ( https://gerrit=2Eo=
penvpn=2Enet/c/openvpn/+/2497?usp=3Demail )

Change subject: ACC: ensure th=
at base64 encoded ACC do not contain special characeters
=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 2:

(1 comment)

Pat=
chset:

PS2: 
> The code looks correct in relation to the commit message, b=
ut a couple of things stand out: [=E2=80=A6]
Yes=2E You are correct=2E Numb=
er 2 is by design that we only stop exploit but not fully validate if it is=
 actually valid base64=2E Therefore the comment in doc/management-notes=2Et=
xt is still correct that it might not be valid base64=2E



-- 
To view, vi=
sit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2497?usp=3Demail
To unsubscr=
ibe, or for help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet=
/settings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-Project: openvpn
=
Gerrit-Branch: master
Gerrit-Change-Id: I1c2e2a9cfe13ae7b32d1ed27a5faad00e6=
0345fd
Gerrit-Change-Number: 2497
Gerrit-PatchSet: 2
Gerrit-Owner: Arne Sch=
wabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <ra=
zvanc@mailbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esource=
forge=2Enet>
Gerrit-Attention: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>=

Gerrit-Comment-Date: Sun, 27 Dec 2026 00:10:02 +0000
Gerrit-HasComments: Y=
es
Gerrit-Has-Labels: No
Comment-In-Reply-To: R=C4=83zvan Cojocaru <razvanc=
@mailbox=2Eorg>

--voXHDLOvwWk=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: R=C4=83zvan Cojocaru=2E </p>
<p>Arne Schwabe has post=
ed comments on this change by Arne Schwabe=2E</p><p><a href=3D"https://gerr=
it=2Eopenvpn=2Enet/c/openvpn/+/2497?usp=3Demail">View Change</a></p><p>1 co=
mment:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D"margin: =
0; padding: 0;"><p>Patchset:</p><ul style=3D"list-style: none; padding: 0;"=
><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4=
px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2497?tab=3Dcomme=
nts&amp;usp=3Demail">Patch Set #2:</a> </p><p><blockquote style=3D"border-l=
eft: 1px solid #aaa; margin: 10px 0; padding: 0 10px;">The code looks corre=
ct in relation to the commit message, but a couple of things stand out: [=
=E2=80=A6]</blockquote></p><p class=3D"blocks" style=3D"white-space: pre-wr=
ap; word-wrap: break-word;">Yes=2E You are correct=2E Number 2 is by design=
 that we only stop exploit but not fully validate if it is actually valid b=
ase64=2E Therefore the comment in doc/management-notes=2Etxt is still corre=
ct that it might not be valid base64=2E</p></li></ul></li></ul><p>To view, =
visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2497?usp=3Demai=
l">change 2497</a>=2E To unsubscribe, or for help writing mail filters, vis=
it <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings=
</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><di=
v itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"=
><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/=
2497?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div><=
/div>

<div style=3D"display:none"> Gerrit-MessageType: comment </div>
<div=
 style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"displ=
ay:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-=
Change-Id: I1c2e2a9cfe13ae7b32d1ed27a5faad00e60345fd </div>
<div style=3D"d=
isplay:none"> Gerrit-Change-Number: 2497 </div>
<div style=3D"display:none"=
> Gerrit-PatchSet: 2 </div>
<div style=3D"display:none"> Gerrit-Owner: Arne=
 Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:no=
ne"> Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </=
div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-deve=
l@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-=
Attention: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div s=
tyle=3D"display:none"> Gerrit-Comment-Date: Sun, 27 Dec 2026 00:10:02 +0000=
 </div>
<div style=3D"display:none"> Gerrit-HasComments: Yes </div>
<div st=
yle=3D"display:none"> Gerrit-Has-Labels: No </div>
<div style=3D"display:no=
ne"> Comment-In-Reply-To: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt=
; </div>

</body></html>
--voXHDLOvwWk=--


--===============5874434265563079599==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============5874434265563079599==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============5874434265563079599==--

