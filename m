Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED160606A32A
	for <openvpn-devel@archiver.kernel.org>; Sun, 29 Nov 2026 19:55:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=DNI/8Tgb;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=mbqaIawz;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=U52YerBA;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=V+T//qse
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=iccjoh9SBI2JvH0bagCiiypAbkc/g/E52uqzdwWLN8s=; b=DNI/8TgbgrkCy9nM2tZ3O+84RG
	9+YaUk7q417BwN3mpRLN459mJRq2Qa+yjfAn+tlaGpQPHB4wtfa0VZCs7sK/1fNEaHuJHqMwOm2eA
	IGzhdADrttdDhGR9CFhVrkph11r2V+CQKvS1FB3krEk9Uv+u9QyBOJn20S2ZVFnWvqlY=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xXkzi-000000001E8-1qXH;
	Sun, 29 Nov 2026 19:55:30 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xXkzg-000000001E2-43XJ
 for openvpn-devel@lists.sourceforge.net;
 Sun, 29 Nov 2026 19:55:29 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=bo3XubDkpQZ6Ytu1r6Z4gLTyvOwkYtaXa4SsGIbq1M4=; b=mbqaIawzpYRg+QLW/ZcvSWiv/S
 82tus6jqJ3TPrM8febJIUoJrgJ5URjIc/mPltfBHeV1Fgx8KSSqSWgzsBJyKEaYG+4RngaTQ+PqFq
 rGry79wnaidSMnSFTNfI5umn26F9AcZy9UzzlMMa/gDWogyCn4QRhIVwW8t7w++GPH2E=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=bo3XubDkpQZ6Ytu1r6Z4gLTyvOwkYtaXa4SsGIbq1M4=; b=U52YerBAn95dlBlyDBS5ICyniB
 P6bqY0IZLh3HDEtCfUSdVRFjJGIhNXzk5Yzwy0xn3yLaFUHLfrzFiXMRPS9xmCvWghUX4/tcriwuO
 QiS67cC5RY//QmW0GykfMMw5W/NuhEC7jpHZZEV2Nz1OaY1Nh9D2yPFP+3eW50lFNhXI=;
Received: from mail-wm1-f44.google.com ([209.85.128.44])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xXkzf-000000007A5-3yly for openvpn-devel@lists.sourceforge.net;
 Sun, 29 Nov 2026 19:55:28 +0000
Received: by mail-wm1-f44.google.com with SMTP id
 5b1f17b1804b1-4ba013938d7so92126885e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Sun, 29 Nov 2026 11:55:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1795982121; x=1796586921; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=bo3XubDkpQZ6Ytu1r6Z4gLTyvOwkYtaXa4SsGIbq1M4=;
 b=V+T//qsekxKxOCwzMfl4MOJhOz6ZUT3w3ip8RbuEoE1cpMuVu4KQfCTMq1bL7a8ics
 YeYy7MrKuZgFtU0mvNUfohw9J2yWGACzY4S/HXmvhT7N+KgCmTdnIgcx4yjrPfeX9Ozg
 KfZSAfbBlsRBkMkhmzQIo7q3G0DRR1s9CbhdjYAajZ6f3S28Ohf0i4BCkzMSgC6RBDnz
 A0A/U1GvciMXBXKYqA69Y2QM1dMfDXs183AafdT5I3KOK0bOk0+oC08swkU9glH8x9+8
 LaqLlatItjJYKjMBS22qrgRt9QOaeDriEtn0AxGu/zeuZVu6QsDEtT3BJK99Kl4fU9jA
 NuvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795982121; x=1796586921;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=bo3XubDkpQZ6Ytu1r6Z4gLTyvOwkYtaXa4SsGIbq1M4=;
 b=mI4/FWdKwMiRApBARW6q4LQlExpWUnsWVAYDAYLEyahG1TUnI6108YAg/QF1gdlskC
 UjAqQlraJ/vvg/u7jaKFrpMP7O75wN27b3oSJTko51QZOmFdeMEXgyubGXyZ2bElZr0e
 zLNA48MZgTB4Emk+6AF/gLcsIXlUKC3xKKeVUFVVug1gIy5v4EBAPQy34vk55ec5bSCP
 FXdS+FE1y4S1oyj4ZGO3HTtz40DvyT6OJyvPAFAvbXkX65CdPIqZL+23g5qqWGk1Y6pq
 GiFlWOHNYBgOxdoNdOiVo++E7ydcDdw8C5JIhkt1GAwT+gaSsI0TfmG1CjpVNaIoAzC/
 RlWA==
X-Forwarded-Encrypted: i=1;
 AL+hErG/stUi0bV/8QBmMIo4JsE45BPk3R/cvG8ABE2Ssu3UUUWOTD5HovBEghZyCyCHJau+RRtk64XsJZigS7s9@lists.sourceforge.net
X-Gm-Message-State: APuU4Z/RhI/5PcePk9eNJqX1qOO7+XaYDFBCKYuAtxv9Eqb44m02M4WY
 FsazQx54/ZMdNLC6Hs57n6f7l7DrshKhh/f1XAHl6QEW7PnlIYomZHAUvx8zyf7VyhTiNVS2puK
 v3083h+hOEBvi9ijlfQhYdixNNfbwog3PoP68yhp/GMzedLwUrEt8ThzZvdbdviFhyt3J
X-Gm-Gg: AZFdTZd3q8rx2epYkisb1BZRw1MK0TjAxi1pfRiISsgvtt8qvUVvcjisbaACgGEFdHa
 9mKOKKInivf+hkm+H1li3ZIb3Mol4RTjoriDluZCFbKK304SO/09TQTd1Q9do8qWRrApV/ko9se
 HVfrDwOyMRDKG5g/rvB3GXBANpzOsx90ktmHcaUO+A9eU872aJH2HsMZ2d0DJu0XSIKv86IcyoB
 OgVx9wj9RRYvVf6I7+47SGILI6/KFyJoa6MWDslRH0vxdkkWWnC4FHTT5bBSB5QK+SZ42zSCQ/U
 x6Wud57IvOtLUVMnI7/UBwyhRGdsQGdzGUG3DEFRJnLftrwPk0Pt1hYLXIySZ4CBXIglpfkLHAA
 xj9uJ9u+BnXXcuBnksO011RIAFoA6Vns0Bi/0/TEUmJCDOIEK/vprkF411Ilvtw9OSYYZ42bUdd
 wQG5x7JcOArWdZtJA3BnadQC2EMcZmy+jRh7tc4jE4mg4tzEK+mng3/nbqM4TFO/8ZPB6UXpz9h
 rRnrE2LJVdufaEWxzFv8uLAKV+RftbUO3XmsF/duVDD6oaoU3OkHJVI6pfJskjew9hNj2Ioov4J
 sVdsHo+t0pZAGdu4EnmxMIwb1iEfsxNDyi2zkt3U0/yoxmrqZ3G+X1t9bhzSGkQQCMzJRkZ1btu
 mVrBrYD+XKBWZlExVX50mzJOuGBn9Sz5zwfnP170DzoobGsZ0Me2x63izLnNKlUDK13QkWP78gS
 MFliyJTi02WriPBRg=
X-Received: by 2002:a05:600c:46cc:b0:4bb:69b3:2b42 with SMTP id
 5b1f17b1804b1-4bb888277b3mr667742325e9.16.1795982121182; 
 Sun, 29 Nov 2026 11:55:21 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbbaeb1e4csm161041755e9.13.2026.11.29.11.55.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 11:55:20 -0800 (PST)
X-Google-Original-From: "Antonio Quartulli (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sun, 29 Nov 2026 19:55:19 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: Ia3af4a38709c47bf2d4e96ad545f14902c252ea5
X-Gerrit-Change-Number: 2367
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2367?usp=email>
X-Gerrit-Commit: 73372e42e6f8f90ffb8068dfbf1040568e07c569
X-Gerrit-Comment-Date: Sun, 29 Nov 2026 19:55:19 +0000
In-Reply-To: <gerrit.1795961635000.Ia3af4a38709c47bf2d4e96ad545f14902c252ea5@gerrit.openvpn.net>
References: <gerrit.1795961635000.Ia3af4a38709c47bf2d4e96ad545f14902c252ea5@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk1OTYxNjM1MDAwLklhM2FmNGEzODcwOWM0N2JmMmQ0ZTk2YWQ1NDVmMTQ5MDJjMjUyZWE1QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <cce38eeaabbae64b69a508aa7b8458a7de75a043-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xXkzf-000000007A5-3yly
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: dco_linux: drop
 unused declarations
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Antonio Quartulli \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: antonio@mandelbit.com, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Antonio Quartulli \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============7896223330412917682=="
X-Spam-Status: No, score=-2.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7896223330412917682==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="boddgUxhSV4="; charset=UTF-8

--boddgUxhSV4=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, R=C4=83zvan Cojocaru=2E=


Antonio Quartulli has posted comments on this change by R=C4=83zvan Cojoc=
aru=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2367?usp=3Demail )

Cha=
nge subject: dco_linux: drop unused declarations
=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 1: Code-Review+2


-- 
To =
view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2367?usp=3Demail
To =
unsubscribe, or for help writing mail filters, visit https://gerrit=2Eopenv=
pn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-Project: =
openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Ia3af4a38709c47bf2d4e96ad54=
5f14902c252ea5
Gerrit-Change-Number: 2367
Gerrit-PatchSet: 1
Gerrit-Owner: =
R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Reviewer: Antonio Quart=
ulli <antonio@mandelbit=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@=
rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=
=2Enet>
Gerrit-Attention: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerr=
it-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Comment-Date=
: Sun, 29 Nov 2026 19:55:19 +0000
Gerrit-HasComments: No
Gerrit-Has-Labels:=
 Yes

--boddgUxhSV4=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, R=C4=83zvan Cojocaru=2E </p>
<p>Antonio=
 Quartulli has posted comments on this change by R=C4=83zvan Cojocaru=2E</p=
><p>Patch set 1:<span style=3D"border-radius: 3px; display: inline-block; m=
argin: 0 2px; padding: 4px;background-color: #d4ffd4;">Code-Review +2</span=
></p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2367?usp=3Dem=
ail">View Change</a></p><ul style=3D"list-style: none; padding: 0;"></ul><p=
>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2367?=
usp=3Demail">change 2367</a>=2E To unsubscribe, or for help writing mail fi=
lters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail=
">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMe=
ssage"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/V=
iewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/=
openvpn/+/2367?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change=
"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: comment <=
/div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div styl=
e=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:none=
"> Gerrit-Change-Id: Ia3af4a38709c47bf2d4e96ad545f14902c252ea5 </div>
<div =
style=3D"display:none"> Gerrit-Change-Number: 2367 </div>
<div style=3D"dis=
play:none"> Gerrit-PatchSet: 1 </div>
<div style=3D"display:none"> Gerrit-O=
wner: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=
=3D"display:none"> Gerrit-Reviewer: Antonio Quartulli &lt;antonio@mandelbit=
=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwab=
e &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Ge=
rrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </di=
v>
<div style=3D"display:none"> Gerrit-Attention: R=C4=83zvan Cojocaru &lt;=
razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Attent=
ion: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"d=
isplay:none"> Gerrit-Comment-Date: Sun, 29 Nov 2026 19:55:19 +0000 </div>
<=
div style=3D"display:none"> Gerrit-HasComments: No </div>
<div style=3D"dis=
play:none"> Gerrit-Has-Labels: Yes </div>

</body></html>
--boddgUxhSV4=--


--===============7896223330412917682==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============7896223330412917682==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============7896223330412917682==--

