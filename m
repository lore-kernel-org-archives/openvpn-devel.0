Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 606D8606A31A
	for <openvpn-devel@archiver.kernel.org>; Sat, 26 Dec 2026 16:20:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=NeO1xLA6;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=CvT+zH7G;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=bhEP2I4o;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=FzIkTtHH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=pLBxAjkdPROSu+ETLdEnuddOMDViBcW7afZHHuah4mE=; b=NeO1xLA6GCjCRTT6f+9zpt7XkH
	ED2q+S1X87DfAmekxIFZLOo5lX8WM0LKwuxEP+vM38Wqw4Y6P1HelX+q6h2TNgWc+dI5wbZW34L3U
	bDBm94gkyqZJnZADjbqtZ6yjlez866wMxlpU45GxikWu5ANMtVYBu2IE0Wwb/Pu+lMcc=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xhUVP-000000003KA-3IAL;
	Sat, 26 Dec 2026 16:20:27 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xhUVP-000000003K4-0ERv
 for openvpn-devel@lists.sourceforge.net;
 Sat, 26 Dec 2026 16:20:27 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=NVE5NerAOE63nE1fKOu8+xC1SjnDtVTipnSqpPfZeVY=; b=CvT+zH7G55YBioUOSa6AqV26sq
 D5yF0Ojit2gx6Sp8jtiWdoDTJ0Oy2aB0AbgnoNjZVEwewDbEOPH6GgWMxWJjarGEUwIgT9JruPG7A
 r+F7CJN0YInqjIoCSrBGEYGiJeGbbwogQJY7mK6UJkSqMNmyliPrEtHSVKniwwTpURy4=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=NVE5NerAOE63nE1fKOu8+xC1SjnDtVTipnSqpPfZeVY=; b=bhEP2I4o5FtAwNUo9VRK99si1K
 cLF4+efn3NQDvrkdiYzSruOy3UzSYEHEhE3TO9YEV7Jy2u4gl1wIN2KjD8rQufVcBf6QOrPoIamMv
 r1WXlOG3YTY2wpt1T4h1BrkEdotsyGCflyy5cDcy1wUOvRq72I8Zq0x3yCccHIyrRevU=;
Received: from mail-wr1-f47.google.com ([209.85.221.47])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xhUVO-000000000ou-0w25 for openvpn-devel@lists.sourceforge.net;
 Sat, 26 Dec 2026 16:20:26 +0000
Received: by mail-wr1-f47.google.com with SMTP id
 ffacd0b85a97d-4efdb556955so2158227f8f.3
 for <openvpn-devel@lists.sourceforge.net>;
 Sat, 26 Dec 2026 08:20:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798302020; x=1798906820; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=NVE5NerAOE63nE1fKOu8+xC1SjnDtVTipnSqpPfZeVY=;
 b=FzIkTtHH/laHdaGGb62jO+R5p+FEzw0BoWn8xf7e8rLaonbOLl34KGTrp4qi9LNBrH
 03C/lZGtJvLk4ASCFk3jgRXVXZeLtl6XZkeQqD2dRB/Iw1xSfhB6nKP2iwfIJ3DmQ4pG
 WGRgufeGnm3YY0JjYPryCNFi2VSEFXCcbnNruEvW8F2vnzt1+wzbW3VLQ4GrdU39w8Ma
 phwr4ct6MuAhm1WXb2g21bcWv2u2NObUrUFykIE5TwAUrqSTgRUMBzEpSnJ25z9kEqdf
 RIJCea3G0EBVgnhdxsmZpg6R53DlE6akvwgXp7p/H4EO8bOAQP3y4oWc3EuyG5CQe+Op
 iHXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798302020; x=1798906820;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=NVE5NerAOE63nE1fKOu8+xC1SjnDtVTipnSqpPfZeVY=;
 b=g6AF8Bo4Ver7Osf/9T2VuURdr5eTM2zJe8xq82Ml+YnwcbPat06CXR4tSbVkLlQLtw
 /j8QnOID2KZ9T461iceAawJ1UOMDuH1IQHYjQMaJTst+T5l4aGX+BzJHrVjvHw/2pOuR
 0W2MaSqS4b9VX6tro4m6sNzpmohpdsGnDtb3Aj4GA6sWgHazPz9Ysd0mWfQFZpBnhSI0
 /eBgzzXT9Evr4vPcAwgZIz/EGUqwySEr/Q2JLV/ij8i0+AOlFTLVHOJ4xcGbXUO0nuj+
 2W8S3bbhQ5mn2fBYJNrQlIi/ojpFlCASHcqWZAYQxqI4WYG4ZA9iOneLoopQ8wI1W7Iw
 gm0g==
X-Forwarded-Encrypted: i=1;
 AL+hErEXMgB0fki1fExXZsQ5pv6EHCaYiw/3MEbIopjPpfYtl4U13tE6mt8Nv+PG9Oszsq4qQYspKcXGsIXg6H6O@lists.sourceforge.net
X-Gm-Message-State: AB4q+uGvVix4bE/kiupSYs1yfoEnR32jpF7U8Bvu0ppT0LIGttxwaQuI
 k5Oq7Lx2PD2xIlb38AMfMvLwXCBkWwgDNUuM3ES1yR7YQ73X/ecV4iDgxLJSuK08JsAH5lPU9SV
 tanXL2SUP0FL0C0aSacie/gqPav/4NBE4jApdXlcQ2/Jbk7rTl2iWgimcGGMzKU77BanW
X-Gm-Gg: AZFdTZfW872ItnYUp5B7IVIk+A3Py5RBpvRm6rEFTL3Lj4ztLHk14bteXCKTI6r2i0L
 22TiLxjyED0l4Xy+iyRAEyqi94kxBRFcYtTi21Q7OiysLxHLqgTERD/s78Dv9FoiSD3G9PbyCJZ
 7hwukhx8dRQuub/L8O5kfbldX9q/r7pyVa5nv7kxKWxakzingIOZ8jmg4Dc0H5v+fBCmILX3Bvd
 xziNBdemb2yleRnaxl1k1pyLHUWLcWbEAH0km0Ld5L/oUibI6Z1/nfXWDBJH2RyjCfQ85ENE7+H
 vCsgRuufbfUqFZMQMqhoCPcgU4OJBSUmDc0sIDj0izGhextrzeSCf/UMBzAHIkFkLBbRKpwZccS
 aneKTYcAe0fx2uR5tcCgSQEVaoDNNLZWmP088+d02ZeLQ76CZWJFzLj3z9psa+AEe3D214wtpcI
 oKEAfzv7GnVSDdUVs3WLvk4jcuEdtt+K2ml7AjBGAdiYDym1z4LhdePeDxaAJu/1+uClNPRlu3E
 7wUBECxDT1Sq1tuhRV+8Cc4obMjLxS4Thbkm/taF/VCvVHtfZf8iuxPeGzKhBifnnawJpYPa+R2
 357+JBiI6QCqks3Ptr7cmGcywS+/RDOmCrPFmL05eE60tFVOKWVvQYfyh2jM+c592RWlGnxI/Zu
 Dz9CQWOhsvTkSDYvlEzanCDldwDg6cEprY0LNCxFlIJXREIyGpFpTxIUzfE9ZAxISbU+1q5I0dA
 lOasuiWkgMWVwcoIZMvAXS5wExd8IkrfY5lIbcXw==
X-Received: by 2002:a05:6000:e81:b0:4ef:df90:e877 with SMTP id
 ffacd0b85a97d-4f00dc0429bmr20641637f8f.26.1798302019531; 
 Sat, 26 Dec 2026 08:20:19 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef510accc5sm50345153f8f.59.2026.12.26.08.20.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 08:20:19 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?Camilo_Andr=C3=A9s_Mendoza_Pava_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sat, 26 Dec 2026 16:20:18 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: abandon
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I675d231d91ee66db6292f660424fcb75893d1836
X-Gerrit-Change-Number: 2495
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2495?usp=email>
X-Gerrit-Commit: 6cf45929c8e8e2746a613ae68f5d3affa7f47440
In-Reply-To: <gerrit.1798288735000.I675d231d91ee66db6292f660424fcb75893d1836@gerrit.openvpn.net>
References: <gerrit.1798288735000.I675d231d91ee66db6292f660424fcb75893d1836@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4Mjg4NzM1MDAwLkk2NzVkMjMxZDkxZWU2NmRiNjI5MmY2NjA0MjRmY2I3NTg5M2QxODM2QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <fc849ab80dd4d5069e20acaf91ed0cd9c9a4b855-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.0 (+)
X-Headers-End: 1xhUVO-000000000ou-0w25
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: systemd: Protect
 the kernel log and the host name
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
Content-Type: multipart/mixed; boundary="===============3104053500993991133=="
X-Spam-Status: No, score=-2.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3104053500993991133==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="5PGjfybJ5GE="; charset=UTF-8

--5PGjfybJ5GE=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Camilo Andr=C3=A9s Mendoza Pava has abandoned this change=2E ( https://gerr=
it=2Eopenvpn=2Enet/c/openvpn/+/2495?usp=3Demail )

Change subject: systemd:=
 Protect the kernel log and the host name
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E


Abandoned

I am withdrawing this one=2E Both =
options only help when the process is already compromised, and they take aw=
ay things that work today: dmesg in scripts, and a running tunnel would not=
 see a new host name=2E Thank you for your time=2E
-- 
To view, visit https=
://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2495?usp=3Demail
To unsubscribe, or f=
or help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings=
?usp=3Demail

Gerrit-MessageType: abandon
Gerrit-Project: openvpn
Gerrit-Br=
anch: master
Gerrit-Change-Id: I675d231d91ee66db6292f660424fcb75893d1836
Ge=
rrit-Change-Number: 2495
Gerrit-PatchSet: 2
Gerrit-Owner: Camilo Andr=C3=A9=
s Mendoza Pava <camilomendoza=2Edev@outlook=2Ecom>
Gerrit-Reviewer: Arne Sc=
hwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@=
lists=2Esourceforge=2Enet>

--5PGjfybJ5GE=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Camilo Andr=C3=A9=
s Mendoza Pava <strong>abandoned</strong> this change=2E</p><p><a href=3D"h=
ttps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2495?usp=3Demail">View Change</a>=
</p><div style=3D"white-space:pre-wrap">Abandoned

I am withdrawing this on=
e=2E Both options only help when the process is already compromised, and th=
ey take away things that work today: dmesg in scripts, and a running tunnel=
 would not see a new host name=2E Thank you for your time=2E</div><p>To vie=
w, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2495?usp=3De=
mail">change 2495</a>=2E To unsubscribe, or for help writing mail filters, =
visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">setti=
ngs</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage">=
<div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewActi=
on"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn=
/+/2495?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></di=
v></div>

<div style=3D"display:none"> Gerrit-MessageType: abandon </div>
<=
div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"di=
splay:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerr=
it-Change-Id: I675d231d91ee66db6292f660424fcb75893d1836 </div>
<div style=
=3D"display:none"> Gerrit-Change-Number: 2495 </div>
<div style=3D"display:=
none"> Gerrit-PatchSet: 2 </div>
<div style=3D"display:none"> Gerrit-Owner:=
 Camilo Andr=C3=A9s Mendoza Pava &lt;camilomendoza=2Edev@outlook=2Ecom&gt; =
</div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-=
openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: op=
envpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>

</body>=
</html>
--5PGjfybJ5GE=--


--===============3104053500993991133==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============3104053500993991133==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============3104053500993991133==--

