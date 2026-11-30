Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74B6D606A336
	for <openvpn-devel@archiver.kernel.org>; Mon, 30 Nov 2026 17:40:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=lShxyDIN;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=ah2V54TY;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=BzKjWVYY;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=LuhyRsVe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=enGCMmhUI5FnR52oWGkmr0aGZYikcZOnwWZgQHDhiFw=; b=lShxyDIN00DhYzPMg+fybORahn
	2HPq3VDkOSL00GaeqnwiZzfknZIeE+BGTH4S6SBfHrhMYbtaNs4jOlEfsFUvoCkvSPGOx0Q6DwS/u
	JOTp+vK8/o4g5+xlgp1Muq2PCGIZ6ICxO1+B46LOrCQprzj8zde+1G2fgVPsDMDWVONw=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xY5M7-000000003c7-3PFm;
	Mon, 30 Nov 2026 17:39:59 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xY5M6-000000003c1-3qMa
 for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 17:39:58 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=elYJ6KYi9g4KsfZjdGVIZsQn0GAeh2CfoCb95xcbgEs=; b=ah2V54TYIV8lU++ehhHqzHD6lT
 PyXjZSSxi/3+T6Nx9avHYw9fLRypH1fpfPGsD1ECk0paH+ZlKKBTHCQu5BPB/hAL6yxQEOOTsmmCm
 Ow+JbYtCnI8dIcZwwZ+KlEMY/MmIlSgH8x8+D6buDbKtiMQAh3i63rZJMp5u9lfUbqoI=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=elYJ6KYi9g4KsfZjdGVIZsQn0GAeh2CfoCb95xcbgEs=; b=BzKjWVYYBHBMnNCNY9Iv/V5gE6
 sdeKbhhYHCcKkZ5+4B3e4jxTI7S1GZ++FYegybn2dAXoQZ51edIT1EPT4d4Cu7KwxzH56hfxTedTj
 eDMAkZE7ghT59C6kVckvYa/Esp6nhHv5p/42Fd5PhUe5f/TOfKGeld6NjUQAV/Yv8cRM=;
Received: from mail-wr1-f43.google.com ([209.85.221.43])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xY5M5-000000005vh-1F3O for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 17:39:58 +0000
Received: by mail-wr1-f43.google.com with SMTP id
 ffacd0b85a97d-4ac109a8a12so6442719f8f.3
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 30 Nov 2026 09:39:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796060391; x=1796665191; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=elYJ6KYi9g4KsfZjdGVIZsQn0GAeh2CfoCb95xcbgEs=;
 b=LuhyRsVetfnlxAAiz32Q6rtuYQOiKK2NfWouC8FKM71LDB1PIeBKSIa+o5aQBiqeca
 Hhw2hzzlrIVBxC73Qr2d5HkQAn7QVsJzo+qfbSr5LcLT/xFBqFaIiyA34Tn7ats+U0wE
 z/wEuXbZ9SthLnJ0Zzz4KdeOUwbHOyADECNnLgvpZeOiTyXUkhMI6UyELjwKHePgb36j
 SHsM69Ng/8HUjgZi/rDNef7gNo3azd1yprBpY+2Z8CCLwwYjIpcyylYTw0Un93mP3NV1
 j6qQ/E71it2Vwa4jQxgRJYcibcWADFyOtH0oiuy5LOM+BLvh+I/PufU7v+zBbzQzHRwL
 cQJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796060391; x=1796665191;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=elYJ6KYi9g4KsfZjdGVIZsQn0GAeh2CfoCb95xcbgEs=;
 b=cbpmXxcfd28OsRDtQD7fqzl8G4Lp08o4UoQJTKB/tWCUKaerbBxh7T4S0IC689jL25
 GKVTO6T9MWxAa++Yz/xdPuDH2ldlqAO7Boa6jlj0/e5qdlAE9L+jP5FkY8KPxpFyeAh+
 a8uLPZwJZpBnevo5yLWm1XRRRCLdm9H26jpqQmv/pKzot9wPdq5MzI3YO8PMkOQelWY1
 x78FL/jf+cNYLi1cfvFHfgAg1jRLYzY7csEzWqIUvqAP1iZUPO82ydDXfu9y+jqVTlx1
 3CREQj0iRwh6W+ZHGtALFHWLX9mGc/+6IgGhuJkQEsk6qAJANbVh6BxN/LTG6mHJbJPJ
 rZYA==
X-Forwarded-Encrypted: i=1;
 AL+hErE2uezogigZhAe07T06ZjrZM6vWyNSb0H8yp9AkInb+rGbVWEfjDvBfqD64h9EkWyvMKM5yv8V0I7DxTbYX@lists.sourceforge.net
X-Gm-Message-State: APuU4Z9DO0FwFqVcCoM94Ka2G3fOn4utGy11/ENBkykbzTVsQwohHaic
 Vc5YZrqO6RuzkRIRz0CkwWJ/LFPiFXPUc4c5mZTkZhHIBGHQQmJhS6FMzMxTTZyDhfRg598Zhs8
 4nS3AQSeJTl2EPpad6xHfzrROb4oa9cDdHsaqD0Xz+EzLHyEFFV8UphworRdN2U9m343K
X-Gm-Gg: AZFdTZcCg8U4RZWrZf4FrtPH36SyIm9JUuy5XBCevC2d0iMDbS3J1EmBebHDvMaIb0d
 DqG+hd+LFksQsLiJds3Rs1s7ssUEk1N9S1QGocqm2Qxbz2m5cg3qIfUaGTJ3VPf5uYiEI/aCwH/
 5LQ3bnxKrOGKaYfQjRQ3DpDEFkhoBaEjK6bPdf41Y13WyUPq7Tcf8Zto6nG/5k6LRC7N2l6HFfg
 edQDCNMlc7YcGn+Rh0EVQQXOQQROAsOBJ5KeG9xrG2mLd2daSIvMecBW+C23JQR6AMtFgx47Tc0
 kj0rQh5BcwfLO4ST+rr1Cohwt9WFHRHuYZfEKGE3tovga/RoHVnPTqK/iaEvjTDE93yo4Cf58pX
 VdxMJvBOEcb7fjdCxWtWJrS/jydhSVZgMCD2kDWf71o62OLuNgEH0svKo/ed8ZC9n/xbsxg8/Bd
 C0yzlxptDSaA9OVC4yZEeObPSizrBYe9Ffd5Ju1e3Gjf1FnBiqFMx2orDLUvD37ejBYAm04/Zma
 UOEUjDL+xiJJrVM9LPJuJMfe6AYCO4QNWG+uQRXP247pUykov0ZOGbwxn23DQ7GloLAEPXK6yZ2
 OXu1dGSK7mXoCkIk2SwlSuSapURINtKtQgI9wB/vVNoF0Icojh2da8Vssek3V2+vhVJ1upkn2u4
 Vp/GDg8F6ygE72KjLl8Noi1kFgvpAsDj379sn7DbwtMtVH4VSEAYNlDsyJOMEsnqf9JiVR+ndlf
 pl8HhQ5aK5tr1uYk4=
X-Received: by 2002:a05:6000:4807:b0:490:39ba:4359 with SMTP id
 ffacd0b85a97d-4abb19c16f4mr57985517f8f.23.1796060390478; 
 Mon, 30 Nov 2026 09:39:50 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6b110ba3sm54697128f8f.35.2026.11.30.09.39.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 09:39:50 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 30 Nov 2026 17:39:48 +0000
To: Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I473c876cecffb4d057f6ffb23e50c3274de95989
X-Gerrit-Change-Number: 2381
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2381?usp=email>
X-Gerrit-Commit: 5c3555caf99e58392d290c8e51f98629e927f59f
X-Gerrit-Comment-Date: Mon, 30 Nov 2026 17:39:48 +0000
In-Reply-To: <gerrit.1796058651000.I473c876cecffb4d057f6ffb23e50c3274de95989@gerrit.openvpn.net>
References: <gerrit.1796058651000.I473c876cecffb4d057f6ffb23e50c3274de95989@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MDU4NjUxMDAwLkk0NzNjODc2Y2VjZmZiNGQwNTdmNmZmYjIzZTUwYzMyNzRkZTk1OTg5QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <bc201c4b3d0c94fc6168f77c6d8aa90cd7b399ff-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xY5M5-000000005vh-1F3O
Subject: [Openvpn-devel] [M] Change in openvpn[master]: tapctl: Fix sign
 conversion warnings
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
Content-Type: multipart/mixed; boundary="===============6753885950346382627=="
X-Spam-Status: No, score=-2.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============6753885950346382627==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="5tY9ftXGDG4="; charset=UTF-8

--5tY9ftXGDG4=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Frank Lichtenheld=2E

R=
=C4=83zvan Cojocaru has posted comments on this change by Frank Lichtenheld=
=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2381?usp=3Demail )

Change=
 subject: tapctl: Fix sign conversion warnings
=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 1:

(1 comment)

File src/tap=
ctl/tap=2Ec:

https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2381/comment/b91f3=
98b_60d5b6b1?usp=3Demail :
PS1, Line 381: get_reg_string(_In_ HKEY hKey, _I=
n_ LPCWSTR szName, _Out_ LPWSTR *pszValue)
This returns Win32 error codes (=
`ERROR_OUTOFMEMORY`, `GetLastError()`, =2E=2E=2E), not registry status=2E K=
eeping `DWORD` and casting the two `RegQueryValueEx()` results, like the `(=
DWORD)RegOpenKeyEx()` calls below avoids the casts back to `DWORD` in calle=
rs and the `dwResult/lResult` split in `get_net_adapter_guid()`=2E



-- 
T=
o view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2381?usp=3Demail
T=
o unsubscribe, or for help writing mail filters, visit https://gerrit=2Eope=
nvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-Project=
: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I473c876cecffb4d057f6ffb2=
3e50c3274de95989
Gerrit-Change-Number: 2381
Gerrit-PatchSet: 1
Gerrit-Owner=
: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: Arne Schwabe=
 <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: R=C4=83zvan Cojocaru <razvanc@mail=
box=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Ene=
t>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Atten=
tion: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Comment-Date: Mon,=
 30 Nov 2026 17:39:48 +0000
Gerrit-HasComments: Yes
Gerrit-Has-Labels: No

--5tY9ftXGDG4=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Frank Lichtenheld=2E </p>
<p>R=C4=83zva=
n Cojocaru has posted comments on this change by Frank Lichtenheld=2E</p><p=
><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2381?usp=3Demail">Vi=
ew Change</a></p><p>1 comment:</p><ul style=3D"list-style: none; padding: 0=
;"><li style=3D"margin: 0; padding: 0;"><p>File src/tapctl/tap=2Ec:</p><ul =
style=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; padding: 0 =
0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2381/comment/b91f398b_60d5b6b1?usp=3Demail">Patch Se=
t #1, Line 381:</a> <code style=3D"font-family:monospace,monospace">get_reg=
_string(_In_ HKEY hKey, _In_ LPCWSTR szName, _Out_ LPWSTR *pszValue)</code>=
</p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-wo=
rd;">This returns Win32 error codes (`ERROR_OUTOFMEMORY`, `GetLastError()`,=
 =2E=2E=2E), not registry status=2E Keeping `DWORD` and casting the two `Re=
gQueryValueEx()` results, like the `(DWORD)RegOpenKeyEx()` calls below avoi=
ds the casts back to `DWORD` in callers and the `dwResult/lResult` split in=
 `get_net_adapter_guid()`=2E</p></li></ul></li></ul><p>To view, visit <a hr=
ef=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2381?usp=3Demail">change 2=
381</a>=2E To unsubscribe, or for help writing mail filters, visit <a href=
=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p=
><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscop=
e itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link ite=
mprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2381?usp=
=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<=
div style=3D"display:none"> Gerrit-MessageType: comment </div>
<div style=
=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:non=
e"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change=
-Id: I473c876cecffb4d057f6ffb23e50c3274de95989 </div>
<div style=3D"display=
:none"> Gerrit-Change-Number: 2381 </div>
<div style=3D"display:none"> Gerr=
it-PatchSet: 1 </div>
<div style=3D"display:none"> Gerrit-Owner: Frank Lich=
tenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none">=
 Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<d=
iv style=3D"display:none"> Gerrit-CC: R=C4=83zvan Cojocaru &lt;razvanc@mail=
box=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel =
&lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"displa=
y:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; =
</div>
<div style=3D"display:none"> Gerrit-Attention: Frank Lichtenheld &lt=
;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Com=
ment-Date: Mon, 30 Nov 2026 17:39:48 +0000 </div>
<div style=3D"display:non=
e"> Gerrit-HasComments: Yes </div>
<div style=3D"display:none"> Gerrit-Has-=
Labels: No </div>

</body></html>
--5tY9ftXGDG4=--


--===============6753885950346382627==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============6753885950346382627==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============6753885950346382627==--

