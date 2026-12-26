Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77778606A32C
	for <openvpn-devel@archiver.kernel.org>; Sat, 26 Dec 2026 13:14:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=lzMrE4Gg;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Q3v4B+5R;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=XTFhgEWf;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=GbGcokLa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=0K1m4jw4w1aRp2IOROrjn1XQTkpJqT4NODF/HStZdMY=; b=lzMrE4Gg5/laxBWwulQHzNRHB1
	8fD7sDIOu3oqN7E54GxhXalWBdCr4AjeESKDRdvwA6QQxMO6FYYIzW8odNUEJummiymylqARwi266
	1EG8gPbOiQt4WBJRdx/OXXOtKXJH/nXzTN1dyPOPrB1AOWKyEk0LKBZp7tPaEPcrLXBg=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xhRbP-000000000cg-3gvz;
	Sat, 26 Dec 2026 13:14:27 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xhRbO-000000000cC-1Cgc
 for openvpn-devel@lists.sourceforge.net;
 Sat, 26 Dec 2026 13:14:26 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=HOtgs5PzjXK/UPoFAVPEMZNGKba9kd8mOS62p1fqEJA=; b=Q3v4B+5RIAa4NOU5N4uDa+++cK
 ou4t4QnkwszZdgzJKpRtEGOzuuhSRswM/L0xX92EcUzJtRdBMTj9Hfvo2b2ps7j4S3OLyQox46GVK
 pkC9NOs4/MFWp7P2Dw6I9PJ5dimURynhDVQB55nGzUWEILXvCPU83pwsMlQ6fwOPBe10=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=HOtgs5PzjXK/UPoFAVPEMZNGKba9kd8mOS62p1fqEJA=; b=XTFhgEWfeqUo98f7W40CzEUdEH
 J5uS0KDiyIjkXh9sn566YNm6WFs+99B44fMP366hoLTZqZyzt4pTVCA8XZtQMbbDK1L0jNaZATPwc
 WxuIISEgNxHgUvaF5JVt0ppmRULiUSdiURreX/J/a4AR6Lapn7x5jcZ49Gzm0HVFXTZc=;
Received: from mail-wm1-f42.google.com ([209.85.128.42])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xhRbJ-0000000057d-1F46 for openvpn-devel@lists.sourceforge.net;
 Sat, 26 Dec 2026 13:14:22 +0000
Received: by mail-wm1-f42.google.com with SMTP id
 5b1f17b1804b1-4bd882d75dcso34888485e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Sat, 26 Dec 2026 05:14:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798290855; x=1798895655; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=HOtgs5PzjXK/UPoFAVPEMZNGKba9kd8mOS62p1fqEJA=;
 b=GbGcokLat9y9GUAoSotQxuTf33tGL/f18MYX1a4dz1WCv/ZEHACNy4KLsFD8nDIlQs
 x0f5jww6Jo8imVJ/cvFsEqTB9TKgkXVhWM1xV7X6gVUO43nos1PlMvM2AEJyobbMF2yb
 IPr0SLmPt1+yhXpibspaBplocLTiTtplVuoVJnG1JwEPbmMqoZ+hZC9RNnDZrfa8dSY0
 0cIU8lg+3A8YFsrkwInpg/y/7DpVXx/+xaS2E0wCDgP4EFcG0wLFWU6wbGavCfenQYOa
 QVgwP9gNxCn/mtPwCvt0DwJiTltxHHFH+Gg/RZdUj/qOh3cSZqEdUe8NqnK68Cf5adkB
 MHig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798290855; x=1798895655;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=HOtgs5PzjXK/UPoFAVPEMZNGKba9kd8mOS62p1fqEJA=;
 b=BFvjcs5GvisLL5t27stfUgLHa+qDzbwWSK6aWotmZlvCAiYnwDv2oBJUnLb77KhPU+
 MEnvIWG34JjEGo0fKNZwMPTqoBAMJATzC2RpUTGivqD5c46S1DAIx8E/i2EjylicIyU9
 qJJVaMRqjd4YhZbc6aBIaG9vEGwEIsPekKWdSXZK/yzjW4AGot3V5WNOm0jcYWtgRXxg
 BBjp/1W5KFfyKYgTIAxKEZwwl+cgdNM44hmIssEW6TtPNzKVJ+zBAM3Q5qUgqukoYIqc
 qVe2X7n1mxbRghayCzrLlp/i5QmOfB2oxp1RBNGifAwPalteLG3bNAEN+vmrG/Ri8VHQ
 eJRA==
X-Forwarded-Encrypted: i=1;
 AL+hErHsAGSdTH3NIxZ7tPpoXEmXuKXXD01TTejPFktU0oLlrqSn564+g2hAURlMWGntuS3E8g5cvkSAtP5jl8sl@lists.sourceforge.net
X-Gm-Message-State: AB4q+uEgWiARUJsEHj8Wj12n1qfk76UQ+GJrv1Z8DnubXoa02436OIQ2
 Ms1Y+IYwXYIW8oEPCPVniOx/FmGfYCBTNnCybkFGnnF2tLFGt8eK5XYr4MOWnX3dZOvKdIh6BNK
 wkD6FMY5XrYH3m5t5kpzT5r6UyUjcPl2cCek84No9Sbq2+jBBPDFhoR4AjKCm8MdrMxmDaYCkJR
 ijFAqzzQ==
X-Gm-Gg: AZFdTZd4DcJI2TkvcTXI3n5gvuG9gEq6SYMY6L/RltjvcJQPyCn4OGln7XyxMN0z6l9
 CfFgT2akmin3P/jcounc0tin2dq1CXZiOi/RQEeMclMcSHlAYzq59JfPMOULuIzGpabN7DRPN/S
 7aDapMSRyGQYJTf6wEkdnBwcLrFCn9EzpLzckQUla9yX7roqIwkjOwwQf1ukCAttM76FCD/kvY/
 NFDtH61h2zqUPOPJIAvoT6kH99x3hTqCJljAF7RT9bn+d0VFQW0+YDgCm1byKQ2/lkA52hyl618
 4RGVon2kwA7X26Rdl/PDx0QWaNTU7Za9jfjsM+JvrVkodNtIsTwPpZq8Cl07NP1c2AUlsm7JeUo
 +PEP1MoloJF2sUJNuRxmIAvBJqgoKwtUfQwbQqK65sXx5i+OPaoQBjU+zmQNZ8hg6ZYOwJ9rCY+
 n7EswHQcJOI1B4NMl34adS31cUviLL56boNRaMGKuqmOWqUpyRIHTcr+3GGClsGVS7/oCkjn9gh
 ZQBo2dg6gJkHBqSk0JHg4kAzo4J4P4bLY9VhAqswYyphBlL2gw+qsBBxlHAu6geGCkHmXuo3fOp
 +NhkbMuSYgfahIxhCtFl/sYXg2tdp/Duy7DdIhVMNsGNkewiHJyAeqLG3W6LiA+Or3pLldkfXaY
 rs40Mqo51LM1C9M5NrpBCrB6RjGHAH3gu7Nwr5zpZOzJOLbHLO05eSzi8+dw+jhfB6dhXCOLQmJ
 EZ+oBxExEMb3WIGYE7ZbiXKJgJsHIxBmaidRIglw==
X-Received: by 2002:a05:600c:a46:b0:4bd:8d60:42e7 with SMTP id
 5b1f17b1804b1-4bdcf895fa8mr230536155e9.10.1798290854600; 
 Sat, 26 Dec 2026 05:14:14 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bda46c0163sm395427515e9.3.2026.12.26.05.14.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 05:14:13 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sat, 26 Dec 2026 13:14:13 +0000
To: =?UTF-8?Q?Camilo_Andr=C3=A9s_Mendoza_Pava?= <camilomendoza.dev@outlook.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I2d514f3078278eb224e3ba7cef1889ddc5b837ab
X-Gerrit-Change-Number: 2485
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2485?usp=email>
X-Gerrit-Commit: 87e75ee870c2d5d07138ce5d1f20c90bb4e9ca0b
X-Gerrit-Comment-Date: Sat, 26 Dec 2026 13:14:13 +0000
In-Reply-To: <gerrit.1798288090000.I2d514f3078278eb224e3ba7cef1889ddc5b837ab@gerrit.openvpn.net>
References: <gerrit.1798288090000.I2d514f3078278eb224e3ba7cef1889ddc5b837ab@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4Mjg4MDkwMDAwLkkyZDUxNGYzMDc4Mjc4ZWIyMjRlM2JhN2NlZjE4ODlkZGM1YjgzN2FiQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <344ca9adec7c1ff48ce22892f6d41c5ea5b6d849-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xhRbJ-0000000057d-1F46
Subject: [Openvpn-devel] [S] Change in openvpn[master]: options_util: do not
 accept an empty string as integer
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Gert Doering \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: gert@greenie.muc.de, arne-openvpn@rfc2549.org,
 camilomendoza.dev@outlook.com, openvpn-devel@lists.sourceforge.net
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============1068826788260383359=="
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1068826788260383359==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="tf2ZlxhqoMA="; charset=UTF-8

--tf2ZlxhqoMA=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Camilo Andr=C3=A9s Mend=
oza Pava=2E

Gert Doering has posted comments on this change by Camilo Andr=
=C3=A9s Mendoza Pava=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2485?u=
sp=3Demail )

Change subject: options_util: do not accept an empty string a=
s integer
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


=
Patch Set 1: Code-Review-2

(1 comment)

Patchset:

PS1: 
Refusing to start=
 on a previously-accepted config needs to be done with great care, preferra=
bly not at all unless there is strong reasons (like "it could make OpenVPN =
crash")=2E  Passing an empty string as an argument to something that expect=
s an integer is not something we need to be strict about *if* "0" is a vali=
d value for the integer in question=2E  Which the callers already have to c=
heck for=2E

So this is not really something beneficial, just "more code th=
at serves no real purpose"=2E  We could document somewhere that "an empty s=
tring is acceptable as an argument where an integer is expected and parsed =
as '0'", but even that is somewhat moot - why would anyone put it there in =
the first place?



-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/ope=
nvpn/+/2485?usp=3Demail
To unsubscribe, or for help writing mail filters, v=
isit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageTyp=
e: comment
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: =
I2d514f3078278eb224e3ba7cef1889ddc5b837ab
Gerrit-Change-Number: 2485
Gerrit=
-PatchSet: 1
Gerrit-Owner: Camilo Andr=C3=A9s Mendoza Pava <camilomendoza=
=2Edev@outlook=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=
=2Eorg>
Gerrit-Reviewer: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit-CC: =
openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: C=
amilo Andr=C3=A9s Mendoza Pava <camilomendoza=2Edev@outlook=2Ecom>
Gerrit-A=
ttention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Comment-Date: Sa=
t, 26 Dec 2026 13:14:13 +0000
Gerrit-HasComments: Yes
Gerrit-Has-Labels: Ye=
s

--tf2ZlxhqoMA=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Camilo Andr=C3=A9s Mendoza Pava=2E </p>=

<p>Gert Doering has posted comments on this change by Camilo Andr=C3=A9s M=
endoza Pava=2E</p><p>Patch set 1:<span style=3D"border-radius: 3px; display=
: inline-block; margin: 0 2px; padding: 4px;background-color: #ffd4d4;">Cod=
e-Review -2</span></p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvp=
n/+/2485?usp=3Demail">View Change</a></p><p>1 comment:</p><ul style=3D"list=
-style: none; padding: 0;"><li style=3D"margin: 0; padding: 0;"><p>Patchset=
:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; pa=
dding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://ger=
rit=2Eopenvpn=2Enet/c/openvpn/+/2485?tab=3Dcomments&amp;usp=3Demail">Patch =
Set #1:</a> </p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wr=
ap: break-word;">Refusing to start on a previously-accepted config needs to=
 be done with great care, preferrably not at all unless there is strong rea=
sons (like &quot;it could make OpenVPN crash&quot;)=2E  Passing an empty st=
ring as an argument to something that expects an integer is not something w=
e need to be strict about *if* &quot;0&quot; is a valid value for the integ=
er in question=2E  Which the callers already have to check for=2E</p><p cla=
ss=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">So th=
is is not really something beneficial, just &quot;more code that serves no =
real purpose&quot;=2E  We could document somewhere that &quot;an empty stri=
ng is acceptable as an argument where an integer is expected and parsed as =
&#39;0&#39;&quot;, but even that is somewhat moot - why would anyone put it=
 there in the first place?</p></li></ul></li></ul><p>To view, visit <a href=
=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2485?usp=3Demail">change 248=
5</a>=2E To unsubscribe, or for help writing mail filters, visit <a href=3D=
"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><d=
iv itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope i=
temprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itempr=
op=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2485?usp=3Dem=
ail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<div s=
tyle=3D"display:none"> Gerrit-MessageType: comment </div>
<div style=3D"dis=
play:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Ger=
rit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: I2=
d514f3078278eb224e3ba7cef1889ddc5b837ab </div>
<div style=3D"display:none">=
 Gerrit-Change-Number: 2485 </div>
<div style=3D"display:none"> Gerrit-Patc=
hSet: 1 </div>
<div style=3D"display:none"> Gerrit-Owner: Camilo Andr=C3=A9=
s Mendoza Pava &lt;camilomendoza=2Edev@outlook=2Ecom&gt; </div>
<div style=
=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=
=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Gert Doerin=
g &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"> Gerri=
t-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
=
<div style=3D"display:none"> Gerrit-Attention: Camilo Andr=C3=A9s Mendoza P=
ava &lt;camilomendoza=2Edev@outlook=2Ecom&gt; </div>
<div style=3D"display:=
none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </=
div>
<div style=3D"display:none"> Gerrit-Comment-Date: Sat, 26 Dec 2026 13:=
14:13 +0000 </div>
<div style=3D"display:none"> Gerrit-HasComments: Yes </d=
iv>
<div style=3D"display:none"> Gerrit-Has-Labels: Yes </div>

</body></ht=
ml>
--tf2ZlxhqoMA=--


--===============1068826788260383359==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============1068826788260383359==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============1068826788260383359==--

