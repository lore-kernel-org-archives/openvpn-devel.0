Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65D5D606A331
	for <openvpn-devel@archiver.kernel.org>; Wed,  2 Dec 2026 15:50:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=aSghzFtK;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=JSsj731R;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=CPIQzaKo;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=Pf/GZaFM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9gunFRA1ZO0W5uZtOzKCrArtzJdQ+2qFTWoUoQbXkrU=; b=aSghzFtKyZlYsSwfu5rXg0NWel
	StgjVIlFF5pR0ozJGaLHFmQ8uWKqkg5TgpBfhzUoA3+aNt1g7AWY0NFn6gA0VB1c9DpF1zjgMLi7m
	FHeuMZ+IEsCNjlR7ry36jSAC/xDTnWR6oZ0y/gD8T5+bOciQawwca2v4WSQH2vh6Z0bk=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xYmbU-000000002a6-2CH7;
	Wed, 02 Dec 2026 15:50:44 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xYmbS-000000002Zy-3D4v
 for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 15:50:42 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=WIcIZIPb2Ck6Vt4H4HboJSFibv4Uqjzf6zWvvPo7EK0=; b=JSsj731Rv5ogkM3LsxTdgVrsJQ
 UD6qIqdgQY1OmRHhlGy8o+rvFipQDoIdmgOFkXqtP0DbfPSaK04oBpqYX6j+CEWoAE4chv5AFVJnn
 JNYWaFUDP9AOBebCKQlSobsqTt1am6pYYdK2mD54iIlpC0hS0huvo/jUpSrTlDeNvLzM=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=WIcIZIPb2Ck6Vt4H4HboJSFibv4Uqjzf6zWvvPo7EK0=; b=CPIQzaKo8KEomc3Sz3mNfh2m/N
 TZSpbiC3KYDPjFKAXxe0M5sYj43vYbo3HUa0yNLXUPLTbZGXYGnOuz+7vQKpqvyGsO3IPsMAbXUJi
 PT5fr0JL0b0eNxO4X7NrS7SJuKC2IFGEyL/Z0+MIzm8mlQ4Tvm7/7lCyqL/hyA7N8b0w=;
Received: from mail-wm1-f54.google.com ([209.85.128.54])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xYmbR-000000005tK-32Sn for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 15:50:42 +0000
Received: by mail-wm1-f54.google.com with SMTP id
 5b1f17b1804b1-4bb72b44a97so115039975e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 02 Dec 2026 07:50:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796226635; x=1796831435; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=WIcIZIPb2Ck6Vt4H4HboJSFibv4Uqjzf6zWvvPo7EK0=;
 b=Pf/GZaFMWU9qWg8MYTNKhK/sq5sRdYSfErKyLAkePh9f5BUXIT1RvmekZ8aGMGK08f
 98UGn+UttvNb2ZjYLmnPQ0Hjw+Hs2aWVE1zgvgJG/YZ0Nea+LPmIyWZaLo/hMyeJekcm
 6gYZv8Vh324W5IupimILM/EgzApkaTn0z2kAB+NyvEEzE7YkC7aKfufYr+6HJ0ehybci
 O4k8woEkhnsvfd/Pwa01a2CFTbIrNI+mEMhDX7kbBGTmOzP8nBfBrV0Qi0RLGiAgurcv
 d73aR/a6hH0ixM1h4oJsaEQQgUD5aAghXRhxXTPEekS1SSEYHke9xQhiiUssp0AqnbZK
 t8vA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796226635; x=1796831435;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=WIcIZIPb2Ck6Vt4H4HboJSFibv4Uqjzf6zWvvPo7EK0=;
 b=bJtB1y+Y30l7yctN+izT2ehmsmnapf+C9AwlzGxQHs2n1Eo5mkBNAoGJjv1WXXvllS
 zExeagsKTZS3ipmViwDPtYjjjKpKjSAO7MnE4kZrbZoSVN8QuqOrrPqL/E6zPjgIpSYC
 B4v79e0rORakGXVVtSgKB65jJqxmsTzLIi+JPtMio+JbEepPRDoKYogh34wXVQAW8/MP
 nxXE5/R2C3SxjYxUKr80Fw+wj901l+1GG2SE1tmAKddETTH+05r9jdqYf8QiE520pIxu
 8T9WHrpVsVgKxsl7M0fMDWcsV3cBE5jw/pp+ftn4Y+zLcV0WwZQvh9EA6hl51FgSDal2
 tEvw==
X-Forwarded-Encrypted: i=1;
 AL+hErH1rtAjYdLCuMxc4/BboBlPrgix+VlIAuIA/0upsIMBVObQzbc5B0mUwQ3bvvn6v2yqcnFUiTBmeulOsS5o@lists.sourceforge.net
X-Gm-Message-State: APuU4Z/ihzAs0+oENDThHcQEF6tR3JQwkTWgbcW7fmuyVSB/IwjByxpw
 STld/c/i3LYpa5+GvQ3z3iUT43y98JhpAJ85J6Egcx2WwJMkMWAp41inVP9wLvlHz1s1M3ZMHdp
 PHvC5GTMkysTQATJ0Chpg+isjStfhhZpiT1BtfQiKofHP7V9c53yXL9Uxa2Np9yCRWtKa
X-Gm-Gg: AZFdTZep27vNoqOVEkgVpnW5guzdP3N7BivCFjqyPcPAzSACb4P/HV8xHYn5XiLE8EJ
 98RTCnhEcO+8NaT4DDBGhFq+/22PNVjN8Xx0bp2xxVVrNxDlb4PU1E4Bhu7djfRmrTY/VUA/Qwq
 4w0h62QsuFagCftUFW0u4TikCl0zGIgV/LeHiNcJWlVuBFHQYS3CotvlGWyAswRKvqHv7vmWhic
 gOJfGSwiKAauYdsFGsMDwHWkvxYdHWfIgaqFBS3XaUUX887Ig2OEHjjgEtD7YFG42TZKSvTy3R/
 OzQbmX8BKZasW15mVhYHwDCm9TWl+v8kjY07UFQW6tPE124E9VK8BymfW3ywZ3X0zEZrskeJozi
 hLBAPj734ZrVb5n6hFU6eQ8eUAKpY0oVwsa7XxOX8QazfsFDRns/j2HCjWDKzcQAHbQaSZlLp2P
 ZUaKJ8qMqdb6DrqPDkSTQH7KRrI7zxsBpSbqfSDgn1ZCQ43yDJMawG7c3Ud6DV7CdTiOQgJ1ROv
 5NhQBsL7Oo+pqimKN5i9jPtBQeOF9rHwzFKG+qXpmFsTV88zBix3IiPOf5EXKyrgtuPApfgb221
 2+Ptx+8Wa858QcvVDI1sS5cCXq4tG0HXWnsDK3EJWsJkw6f2iM5kQwrcMJKsE/BSlR4E9Q/0LyD
 CW+dWjeWVHO8A7SW59LEJxMjXSLLYk+zsiv8Oh4wYMb7J/sZCgl0V46+wRF35MXjRcVpgENWLs/
 gixF7XJFEcMkdThg==
X-Received: by 2002:a05:600c:a55:b0:49f:ce78:356d with SMTP id
 5b1f17b1804b1-4bb88827db0mr863413305e9.30.1796226633911; 
 Wed, 02 Dec 2026 07:50:33 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb884ab091sm1494515515e9.11.2026.12.02.07.50.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 07:50:33 -0800 (PST)
X-Google-Original-From: "Selva Nair (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 2 Dec 2026 15:50:32 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: Ibd33f20108d3ca8ddc17f145502d21d2f6e6d91a
X-Gerrit-Change-Number: 2388
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2388?usp=email>
X-Gerrit-Commit: d17d11684b790584a975e90c0b565b4103b9371b
X-Gerrit-Comment-Date: Wed, 2 Dec 2026 15:50:32 +0000
In-Reply-To: <gerrit.1796183260000.Ibd33f20108d3ca8ddc17f145502d21d2f6e6d91a@gerrit.openvpn.net>
References: <gerrit.1796183260000.Ibd33f20108d3ca8ddc17f145502d21d2f6e6d91a@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MTgzMjYwMDAwLkliZDMzZjIwMTA4ZDNjYThkZGMxN2YxNDU1MDJkMjFkMmY2ZTZkOTFhQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <cbbd5862f1bcd5a28fb4ba8a70ddef04fc201c6c-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.0 (+)
X-Headers-End: 1xYmbR-000000005tK-32Sn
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
From: "Selva Nair \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: selva.nair@gmail.com, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Selva Nair \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============4315862623347731986=="
X-Spam-Status: No, score=-1.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============4315862623347731986==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="OHwOaK3C9jw="; charset=UTF-8

--OHwOaK3C9jw=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, R=C4=83zvan Cojocaru=2E=


Selva Nair has posted comments on this change by Selva Nair=2E ( https://=
gerrit=2Eopenvpn=2Enet/c/openvpn/+/2388?usp=3Demail )

Change subject: pkcs=
11: Initialize pkcs11-helper early
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E


Patch Set 1:

(1 comment)

File src/openvpn/init=2E=
c:

https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2388/comment/f93c75a9_d20959=
6e?usp=3Demail :
PS1, Line 780:         if (!pkcs11_initialize(true, c->opt=
ions=2Epkcs11_pin_cache_period))
> `pkcs11_initialize()` already `M_FATAL`s=
 on each failure path, so this branch is unreachable=2E
Yeah, I was conflic=
ted, but it's returning a bool, so checking it looks natural=2E



-- 
To v=
iew, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2388?usp=3Demail
To u=
nsubscribe, or for help writing mail filters, visit https://gerrit=2Eopenvp=
n=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-Project: o=
penvpn
Gerrit-Branch: master
Gerrit-Change-Id: Ibd33f20108d3ca8ddc17f145502=
d21d2f6e6d91a
Gerrit-Change-Number: 2388
Gerrit-PatchSet: 1
Gerrit-Owner: S=
elva Nair <selva=2Enair@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-op=
envpn@rfc2549=2Eorg>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mailbox=
=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
=
Gerrit-Attention: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Atten=
tion: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Comment-Date: Wed, 0=
2 Dec 2026 15:50:32 +0000
Gerrit-HasComments: Yes
Gerrit-Has-Labels: No
Com=
ment-In-Reply-To: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>

--OHwOaK3C9jw=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, R=C4=83zvan Cojocaru=2E </p>
<p>Selva N=
air has posted comments on this change by Selva Nair=2E</p><p><a href=3D"ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2388?usp=3Demail">View Change</a><=
/p><p>1 comment:</p><ul style=3D"list-style: none; padding: 0;"><li style=
=3D"margin: 0; padding: 0;"><p>File src/openvpn/init=2Ec:</p><ul style=3D"l=
ist-style: none; padding: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"=
><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet=
/c/openvpn/+/2388/comment/f93c75a9_d209596e?usp=3Demail">Patch Set #1, Line=
 780:</a> <code style=3D"font-family:monospace,monospace">        if (!pkcs=
11_initialize(true, c-&gt;options=2Epkcs11_pin_cache_period))</code></p><p>=
<blockquote style=3D"border-left: 1px solid #aaa; margin: 10px 0; padding: =
0 10px;">`pkcs11_initialize()` already `M_FATAL`s on each failure path, so =
this branch is unreachable=2E</blockquote></p><p class=3D"blocks" style=3D"=
white-space: pre-wrap; word-wrap: break-word;">Yeah, I was conflicted, but =
it&#39;s returning a bool, so checking it looks natural=2E</p></li></ul></l=
i></ul><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvp=
n/+/2388?usp=3Demail">change 2388</a>=2E To unsubscribe, or for help writin=
g mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?us=
p=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eor=
g/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://schem=
a=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2388?usp=3Demail"/><meta itemprop=3D"name" content=3D"Vi=
ew Change"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: =
comment </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
=
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"dis=
play:none"> Gerrit-Change-Id: Ibd33f20108d3ca8ddc17f145502d21d2f6e6d91a </d=
iv>
<div style=3D"display:none"> Gerrit-Change-Number: 2388 </div>
<div sty=
le=3D"display:none"> Gerrit-PatchSet: 1 </div>
<div style=3D"display:none">=
 Gerrit-Owner: Selva Nair &lt;selva=2Enair@gmail=2Ecom&gt; </div>
<div styl=
e=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=
=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan=
 Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none">=
 Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; <=
/div>
<div style=3D"display:none"> Gerrit-Attention: R=C4=83zvan Cojocaru &=
lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Att=
ention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=
=3D"display:none"> Gerrit-Comment-Date: Wed, 02 Dec 2026 15:50:32 +0000 </d=
iv>
<div style=3D"display:none"> Gerrit-HasComments: Yes </div>
<div style=
=3D"display:none"> Gerrit-Has-Labels: No </div>
<div style=3D"display:none"=
> Comment-In-Reply-To: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; <=
/div>

</body></html>
--OHwOaK3C9jw=--


--===============4315862623347731986==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============4315862623347731986==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============4315862623347731986==--

