Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17420606A33D
	for <openvpn-devel@archiver.kernel.org>; Thu,  3 Dec 2026 14:03:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=kqwFGGfS;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Rbdlcte/;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Q8BHQFaD;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=J2qwl1WW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=7+W4GkNW2P7b5xRq1CzQ0uBTt5IHJBrMAinsEBlm0Vk=; b=kqwFGGfS5Ss9ArpCmKGh+ZnIUU
	JFXSOqdOMYSBS8DYNhHYzB3M1BUIytiCvdDmJX+V97Rfz2NHl9IW0OfVpmRIQQbPFA3ASOArstyzP
	XXCPwW9u6SiYI2Aewmh+zQSjmdTB9xaE2573wPp4sJoDL2H+uQMuANupSWAd+Mm+66Xg=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xZ7P5-000000000MY-2eKa;
	Thu, 03 Dec 2026 14:03:19 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xZ7Os-000000000Av-071p
 for openvpn-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 14:03:06 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=vizrAhzq73uSL9wRz7yCRapp7fnEzsHp2xjppEihqEI=; b=Rbdlcte/tx5wnf6ok53ko2L+7A
 ghfIa5iyZMnpWWqUlcZ5gXPwEZ8Ii9PlI5r4BNWHFjim1XGFD5Y7yc6CqLGYObm34LDHcWAT3nQvk
 AFUVP5m9PrUoAggJjGTZ+MlUmoj/PHkSGyhNL0QaDMr4IE49hOZZVZ0SPDozue5mM2SU=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=vizrAhzq73uSL9wRz7yCRapp7fnEzsHp2xjppEihqEI=; b=Q8BHQFaDil4ecRraSclB6gS2Og
 0VWmxTmXMdcKrTtToiNLqUlN7jnGqvY4DQN2iBvD5xAnL4UXdTnVhjoTtW/853CyesR1B4v3CjeHF
 vslG1sX2kdI7BEoetXuDQ7vw+dPrwI7Ex6RZm+114jG6+Iq4oQHLhu2Bm9+5klqIiTh8=;
Received: from mail-wm1-f53.google.com ([209.85.128.53])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xZ7Oq-000000000Ck-1ZCw for openvpn-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 14:03:05 +0000
Received: by mail-wm1-f53.google.com with SMTP id
 5b1f17b1804b1-4a2d6d01ecbso76934215e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Thu, 03 Dec 2026 06:03:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796306578; x=1796911378; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=vizrAhzq73uSL9wRz7yCRapp7fnEzsHp2xjppEihqEI=;
 b=J2qwl1WWdZFeSbx8Ku0RpDp5Dr7k4Ft7NC3aZs+6Z6z5BCVX69KxUM13hg+YCsVCgK
 +jJ/I31caaVG6B8eUPgnrSFa0zM1ao68yp+LEg+M2US9vaMLIOHgRzfORd7SXhj2AJAg
 J9dGqWxczDEtLzFS+lj7Ft/xavnrkqaHd71KmWUFrlj1P7p+Gcl/LMveylriH8M18qdk
 12RmH6VXLX9HYYEpANFzXu/cTKZxMSTxK0qurGP619rU/kuEEdGu70lLyf+7klarJpMw
 pj22nEKDaCAXfNZVjWNxufmmURre8Ac2oeD6P6yRgByQW2qXwLXT1At4HjdjJijub8c8
 +sHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796306578; x=1796911378;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=vizrAhzq73uSL9wRz7yCRapp7fnEzsHp2xjppEihqEI=;
 b=A4YdL/smpa9xdvG0lreed3iYUt/4QAuTlEph8RJeNdPY8lluDeVwz7Dvx21sutx6GX
 BPMS/VV09vjvj+jGANVaXZDmCqqSrpCkFDygXY0tdYZ/wHVZ3DfKUu399QhzHDZi8E0n
 nxm+mOgKlvU3m/+xFSmzHyMn+pjJxvtOUEPVfO1dHupLLxxHRVDnWIpCd4b8BfmHr5OZ
 ZBCnu+5/jmOZsqyUZSd8goL1u/oipQzAQBaBhL7G5akgtHhH8epQaI0fDmbTBKiUGWQH
 ZUfvRTtdhEJ61mfzkac0J/esf+lt+ADauurpMe5jMY5sctV3Y2mfEIKTseoJL5RaSqhw
 a4Pg==
X-Forwarded-Encrypted: i=1;
 AL+hErGgjSmo59Mq4nG8g5EBQXOMjlm8lhawjTu/qik/vdOLN+bK5JmRiokxuymMUqffrJPrCeofUyd66CXfwthG@lists.sourceforge.net
X-Gm-Message-State: APuU4Z/3T0DS0CkKKLgZsfHj3tU7AoFuZ1uKBkIgaztapU2ZaAugTQ3y
 46g5Zl82dUze7Lt6en3P6m5FBVX325mMO8eITOVrULFYdH4rJmb0DfL6ILk6aF+FPzr8ywoh2nI
 0/1k0XNoBY/Ebu3gpA7qDJQydlnlav2DBy78Zbb7g/QF8SY+5egl3hdeA1Ez+1rz8qkSk
X-Gm-Gg: AZFdTZdPRae6qDBKghPV61uxHOV1r+Vd9z7n4A0KFc/37CwoNgg7t2rNxWFDEvRwtMF
 aG3ez8cEQfgm/Hbf6gttWx82PTJTWILC07YEysGY5hdlIOmFhi9aEsKyceSlncvoiTVSMvSOQ4m
 RPlIK5ngLXCoPpSr0eS9i0nxHFL233xjqxOkaFwvyF+PSYT+yDR54WGLUKQhuyYqHZ6e4o81+OB
 EbB/if6wX0J88Dr78oecvVkr0ygBHeXlttGkgWI5Lk18T30eajoJXCJyDqV7CF10LQ4cxDig5s4
 worLGVhSX0F5xElHRzt7zFNQtlJr8/pNpwRtHZuyiqaCwiBR1B8p9Q9P+wWbS6YlwHFC3RN/Ts5
 jIXdVc4H80xUT9zu4ucEF9rZQFnxRPfXZdhw7vDjv6jThFZtnOHIFkl6UsFmHgYY6FoWVp2DqLn
 aDfkkrIZY4ZbEVwf7CvMWpjd0AqATDHJWzgscNwBrNBdOpvzW8KpU1UTR9m8OypN/zSHbPTB9Ly
 CZ9f2PZBVWc+MrSzooRECA0J0Xm/XfukAc70v9zE1mjUR3pFUxesyO8oGzx9/MzX0Ndqql7cvOJ
 g7NgYPSVonEvJx6YQTdo6PkA16hX1C1jI0vaie8PYqEwdYVyn6f++9ilQDW3EuaKLRMG5Q6buu0
 LKe85j89XTIrM4Y/hJ6Ho1M1n7nnOvMufmV+CS9XM2uRe0zODK4y3k6KGnHWO8DR48bJrHVb2Ty
 4kJ5YfWAlVHMpS/w==
X-Received: by 2002:a05:600c:46cb:b0:4bb:e7b4:31f5 with SMTP id
 5b1f17b1804b1-4bbe7b433cfmr2300265e9.0.1796306577547; 
 Thu, 03 Dec 2026 06:02:57 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe00dafdfsm76192005e9.12.2026.12.03.06.02.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 06:02:57 -0800 (PST)
X-Google-Original-From: "Frank Lichtenheld (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Thu, 3 Dec 2026 14:02:55 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 4
X-Gerrit-Change-Id: Ifaebb8f5e7245c505a29c87f917f92bf16fa8027
X-Gerrit-Change-Number: 2394
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2394?usp=email>
X-Gerrit-Commit: 1d8cd081a040e9c0b0b2299d402df1e304a59bca
X-Gerrit-Comment-Date: Thu, 3 Dec 2026 14:02:55 +0000
In-Reply-To: <gerrit.1796230718000.Ifaebb8f5e7245c505a29c87f917f92bf16fa8027@gerrit.openvpn.net>
References: <gerrit.1796230718000.Ifaebb8f5e7245c505a29c87f917f92bf16fa8027@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MjMwNzE4MDAwLklmYWViYjhmNWU3MjQ1YzUwNWEyOWM4N2Y5MTdmOTJiZjE2ZmE4MDI3QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <db7f9ac235ddc79fbd8fa79da2703fe775fcdf8e-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 2.0 (++)
X-Headers-End: 1xZ7Oq-000000000Ck-1ZCw
Subject: [Openvpn-devel] [S] Change in openvpn[master]: unit_tests: Fix
 build with CMocka 2.0.3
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
Reply-To: frank@lichtenheld.com, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Frank Lichtenheld \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============0758567613139405654=="
X-Spam-Status: No, score=-1.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============0758567613139405654==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="p7RP3m4GECI="; charset=UTF-8

--p7RP3m4GECI=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, R=C4=83zvan Cojocaru=2E=


Frank Lichtenheld has posted comments on this change by Frank Lichtenheld=
=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2394?usp=3Demail )

Change=
 subject: unit_tests: Fix build with CMocka 2=2E0=2E3
=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 4:

(1 comment)

File t=
ests/unit_tests/openvpn/mock_msg=2Ec:

https://gerrit=2Eopenvpn=2Enet/c/ope=
nvpn/+/2394/comment/6873c4ef_8c5e6bc7?usp=3Demail :
PS3, Line 40: #include =
"test_common=2Eh"
> This file gets built into tests/ntlm_support with `-DNO=
_CMOCKA` (probably why the `#include <cmocka=2E [=E2=80=A6]
Done



-- 
To =
view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2394?usp=3Demail
To =
unsubscribe, or for help writing mail filters, visit https://gerrit=2Eopenv=
pn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-Project: =
openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Ifaebb8f5e7245c505a29c87f91=
7f92bf16fa8027
Gerrit-Change-Number: 2394
Gerrit-PatchSet: 4
Gerrit-Owner: =
Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: Arne Schwabe <=
arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@=
mailbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=
=2Enet>
Gerrit-Attention: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerr=
it-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Comment-Date=
: Thu, 03 Dec 2026 14:02:55 +0000
Gerrit-HasComments: Yes
Gerrit-Has-Labels=
: No
Comment-In-Reply-To: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>

--p7RP3m4GECI=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, R=C4=83zvan Cojocaru=2E </p>
<p>Frank L=
ichtenheld has posted comments on this change by Frank Lichtenheld=2E</p><p=
><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2394?usp=3Demail">Vi=
ew Change</a></p><p>1 comment:</p><ul style=3D"list-style: none; padding: 0=
;"><li style=3D"margin: 0; padding: 0;"><p>File tests/unit_tests/openvpn/mo=
ck_msg=2Ec:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D"mar=
gin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"h=
ttps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2394/comment/6873c4ef_8c5e6bc7?us=
p=3Demail">Patch Set #3, Line 40:</a> <code style=3D"font-family:monospace,=
monospace">#include &quot;test_common=2Eh&quot;</code></p><p><blockquote st=
yle=3D"border-left: 1px solid #aaa; margin: 10px 0; padding: 0 10px;">This =
file gets built into tests/ntlm_support with `-DNO_CMOCKA` (probably why th=
e `#include &lt;cmocka=2E [=E2=80=A6]</blockquote></p><p class=3D"blocks" s=
tyle=3D"white-space: pre-wrap; word-wrap: break-word;">Done</p></li></ul></=
li></ul><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openv=
pn/+/2394?usp=3Demail">change 2394</a>=2E To unsubscribe, or for help writi=
ng mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?u=
sp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eo=
rg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://sche=
ma=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvp=
n=2Enet/c/openvpn/+/2394?usp=3Demail"/><meta itemprop=3D"name" content=3D"V=
iew Change"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType:=
 comment </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>=

<div style=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"di=
splay:none"> Gerrit-Change-Id: Ifaebb8f5e7245c505a29c87f917f92bf16fa8027 </=
div>
<div style=3D"display:none"> Gerrit-Change-Number: 2394 </div>
<div st=
yle=3D"display:none"> Gerrit-PatchSet: 4 </div>
<div style=3D"display:none"=
> Gerrit-Owner: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<d=
iv style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@r=
fc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: R=C4=
=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display=
:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Ene=
t&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: R=C4=83zvan Coj=
ocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Ger=
rit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div =
style=3D"display:none"> Gerrit-Comment-Date: Thu, 03 Dec 2026 14:02:55 +000=
0 </div>
<div style=3D"display:none"> Gerrit-HasComments: Yes </div>
<div s=
tyle=3D"display:none"> Gerrit-Has-Labels: No </div>
<div style=3D"display:n=
one"> Comment-In-Reply-To: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&g=
t; </div>

</body></html>
--p7RP3m4GECI=--


--===============0758567613139405654==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============0758567613139405654==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============0758567613139405654==--

