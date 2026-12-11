Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07E71606A31A
	for <openvpn-devel@archiver.kernel.org>; Fri, 11 Dec 2026 16:02:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=kbgWDhc+;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=GLT1tc4P;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=ehdDnbgH;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=LJLzpil7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=G8Nv1eXBkZPIE/nhjYoIfQ0BaJlDzhhnj2vXc9KSQHc=; b=kbgWDhc+UvcKF9tAxFubgGEAJt
	0xL0eFFX/BoUm2pPWSkbd3L95gqfbePYGCa9rmf2ApwXcoy6HyDnaee5kTmooOpW58J9xJqU4ElKV
	a+CGr5860PWpEHwty0KVT/S4RGcxzFshaXRMLT6QOd38mxcjaltYHJeeOd3rF2nCC33s=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xc34f-000000003wN-1twf;
	Fri, 11 Dec 2026 16:02:21 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xc34e-000000003wE-3PTD
 for openvpn-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 16:02:20 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=LfaGHCJY9CJai1xBrqbLli7zGcqqIjCmDLhlMIYnJY0=; b=GLT1tc4PLoMDlYWQHx8K01kKSi
 29csz1B0DMsJwR+JHt1cwoZFIJI2gTgBS03/Nbckv75gjymBmIg3hm9yScTa5GYYYbTyLyABrS1+F
 iGMREcN6eCMllzuQN8RWTwB5kJ9LB1/8Y14FHKNa4RXm4rEVjfK9LB1qCIlJklBSjMS4=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=LfaGHCJY9CJai1xBrqbLli7zGcqqIjCmDLhlMIYnJY0=; b=ehdDnbgHj8rfoUvecxvHsGPY2x
 KAcxsWetaTHSuXcYdetB5pMhsWNUGN0TO/1OmVi6UoVBut8q9axqk2p6rsDMiZBWtl47hVxtZx/HW
 bLVUaq8XyFaAa2bjbzVwAmII3hYhvOa0EFW2CT68L6mTL3CY3RF/vRxfzGaaiOwsGtgg=;
Received: from mail-wr1-f49.google.com ([209.85.221.49])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xc34d-000000005ll-1mMl for openvpn-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 16:02:20 +0000
Received: by mail-wr1-f49.google.com with SMTP id
 ffacd0b85a97d-4c84abcb7bdso656496f8f.1
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 11 Dec 2026 08:02:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797004933; x=1797609733; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=LfaGHCJY9CJai1xBrqbLli7zGcqqIjCmDLhlMIYnJY0=;
 b=LJLzpil7fGvFgVy941kKuTDxrSyoBacvhBIU+E3y5OysJG1xxR48Xy51GCICQGeX0y
 m20eDl6ObPnWFOZEFjPP+wU76VjMiqsl/Qn/AsVTi3RVjkG/HRFn55iCNW8B4CVMl6ln
 VyI/ZD0/vVdo3R6T7gJhjtWeutuEliYjOa6qGj+zOxzAMwP8CzYv9MEqL8fRzFq4Q9cT
 yG7OKyg5h5mv973ijlKIZPH9YQjGTdROpKHOCADsfUgPgBVVwMYNMe8OlMNPNl7piAJw
 pJsTen63FlLkvgJC8/0AAwFpozBOJ0F68G3lxejWH31bUKuEvoNHunUDsWrPNRYDELE0
 VMow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797004933; x=1797609733;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=LfaGHCJY9CJai1xBrqbLli7zGcqqIjCmDLhlMIYnJY0=;
 b=Pmpa2t884nZD3TmtqR+ptqrkTPAyJFnR+yG2na7sk9KWFfafcWH9A64iygQfshL6d6
 /QXDEZo2dbksauWlX1JBXV6YKTbcuP457mFpbnWec3b4/LURN1WjW2yvmtLTKM0DZA1D
 wCEJEWUDJgLDpmzHvDKwbQlsnnXO/5t5Avg0I4cXBHSAM3zuBjTD1GJS+HSfcYZNgfe8
 VBjagI7sSECk49YTE3UZm5ABfYgpvN6oz7pLyh4IR2S3A7hbmhw15GiuVDkGJRgfOfIX
 r4JTSYFJZPn119Ohv0BYHI7WEnPU01ZXXtZeqRfaNlTj0Z0cLPHFbvgPZM+cwyP4sKMd
 maXg==
X-Forwarded-Encrypted: i=1;
 AL+hErGrUXrpTxjpKR5l90zGMV9RQ6l5FpoZDPcMPJ4cDsnOE65curcYqUCFlDTTxZw2ACHeY2zrRARyv+2EwWUv@lists.sourceforge.net
X-Gm-Message-State: AB4q+uH+FXptm3rmHnWis3QTwqvBx31InTBcvl49NXK6Nt/IcswGHZTN
 Xcs150njfLGN32dkEqFBdIh0hIytPczyRRO7vXtOIx+r1t3o5vb7xKG/epFFjCDX3nOrEa4XhdG
 9pv8mK8F7Vqu6wYZagSs2sN43rFjFSYvfpM7fEQ9//kWPgmq46ILaZocewrX5ikglzXHAcgZCm8
 8NXiAayw==
X-Gm-Gg: AZFdTZesaswKkEOjTRAjeq6xzf8OrprN07ut04fWIx2SzYKuODBon//1MWOZt5XO+7L
 3C7p0SCxGGBzoohdVrmYfY9/TGiFhkHbJbxL2rsjd8T+pTZC4wU+lKBx37kPgacD3mEv5YMqonL
 tYU86FiYA78vF5/VmpvZYQQ/bs3bJ9T/tpC3xYkxM9bToW068ZrrtEqMGCZp28FWUgV58cknPuY
 8BMGn9un4iAnyGKsllgQfN+0H9M3Wd9GRl+fNw+mEtjPAFegrxBMxpKltR7iBhligeV2vYu/3wV
 XIA17p7/d129rfB8P1rzbcIugQy8Mzj9GzN80k0/H6evTBaKYp42NQsU4aS0BmgYZwTv4efobgn
 axrWssP2Pln6ztJwqrrkCPiHJcpUrldl8m7hX6yTfIbs9PfWzzJp4SNWN0tKKJyymkgiG3kjlFP
 JvwAnt8GhgSkzQJ/nNmoRrJ/bx0Tdco9NrgdQky8NE/JJbgjqUHR/N5ewXStUEmmwt6pjDq6gXg
 WIbum4b8DWZEpGjoxZhWyO/02NuDIUcvtJ4XVNwnaKeqFlQdHKAej0Ek7d5GPHOp3gxsneE5lF8
 NQvsjyTzhIkX9xPTqukwza1ln32rdcMhgfD1NhlZEE0vMnXE2juyhtth4fVKCNiWtc574e/cKMX
 IzmBGYAGFKaLdu/y9IzxOjJonHaJI5dv68pZs3f5kWQmkNhMSOmznlXEnhmepZ5iZqCyy0SpTm6
 e3ScQ8ruFrI9EgdkxvN0iEAdsRIos3mHUGgRi/Jbl44hLGYZdVffQR5qeJww==
X-Received: by 2002:a05:6000:454f:b0:4a4:6f81:ca15 with SMTP id
 ffacd0b85a97d-4e33cca1122mr4402722f8f.15.1797004932651; 
 Fri, 11 Dec 2026 08:02:12 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e34243cad9sm5919006f8f.38.2026.12.11.08.02.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 08:02:12 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 11 Dec 2026 16:02:10 +0000
To: Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I8fd3536f0d6559131b1c6e9b18a4dba750bcbb1d
X-Gerrit-Change-Number: 2422
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2422?usp=email>
X-Gerrit-Commit: 38d71e7421e8bce31e672b653749455acee4396d
X-Gerrit-Comment-Date: Fri, 11 Dec 2026 16:02:10 +0000
In-Reply-To: <gerrit.1797004363000.I8fd3536f0d6559131b1c6e9b18a4dba750bcbb1d@gerrit.openvpn.net>
References: <gerrit.1797004363000.I8fd3536f0d6559131b1c6e9b18a4dba750bcbb1d@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3MDA0MzYzMDAwLkk4ZmQzNTM2ZjBkNjU1OTEzMWIxYzZlOWIxOGE0ZGJhNzUwYmNiYjFkQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <977ac691cfd2d7cb2c85e66aacc34debf5f34a10-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xc34d-000000005ll-1mMl
Subject: [Openvpn-devel] [S] Change in openvpn[master]: push: Remove
 push_options wrapper function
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
Content-Type: multipart/mixed; boundary="===============8468535413375907500=="
X-Spam-Status: No, score=-2.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============8468535413375907500==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="3zALBtgTolI="; charset=UTF-8

--3zALBtgTolI=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Frank Lichtenheld=2E

R=
=C4=83zvan Cojocaru has posted comments on this change by Frank Lichtenheld=
=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2422?usp=3Demail )

Change=
 subject: push: Remove push_options wrapper function
=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 1: Code-Review+2


-- 
=
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2422?usp=3Demail
=
To unsubscribe, or for help writing mail filters, visit https://gerrit=2Eop=
envpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-Projec=
t: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I8fd3536f0d6559131b1c6e9=
b18a4dba750bcbb1d
Gerrit-Change-Number: 2422
Gerrit-PatchSet: 1
Gerrit-Owne=
r: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: Arne Schwab=
e <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razva=
nc@mailbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourcefor=
ge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerri=
t-Attention: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Comment-Dat=
e: Fri, 11 Dec 2026 16:02:10 +0000
Gerrit-HasComments: No
Gerrit-Has-Labels=
: Yes

--3zALBtgTolI=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Frank Lichtenheld=2E </p>
<p>R=C4=83zva=
n Cojocaru has posted comments on this change by Frank Lichtenheld=2E</p><p=
>Patch set 1:<span style=3D"border-radius: 3px; display: inline-block; marg=
in: 0 2px; padding: 4px;background-color: #d4ffd4;">Code-Review +2</span></=
p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2422?usp=3Demail=
">View Change</a></p><ul style=3D"list-style: none; padding: 0;"></ul><p>To=
 view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2422?usp=
=3Demail">change 2422</a>=2E To unsubscribe, or for help writing mail filte=
rs, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">s=
ettings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessa=
ge"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/View=
Action"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/ope=
nvpn/+/2422?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/>=
</div></div>

<div style=3D"display:none"> Gerrit-MessageType: comment </di=
v>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=
=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"=
> Gerrit-Change-Id: I8fd3536f0d6559131b1c6e9b18a4dba750bcbb1d </div>
<div s=
tyle=3D"display:none"> Gerrit-Change-Number: 2422 </div>
<div style=3D"disp=
lay:none"> Gerrit-PatchSet: 1 </div>
<div style=3D"display:none"> Gerrit-Ow=
ner: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D=
"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eor=
g&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan Cojo=
caru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerr=
it-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>=

<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openv=
pn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: =
Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"disp=
lay:none"> Gerrit-Comment-Date: Fri, 11 Dec 2026 16:02:10 +0000 </div>
<div=
 style=3D"display:none"> Gerrit-HasComments: No </div>
<div style=3D"displa=
y:none"> Gerrit-Has-Labels: Yes </div>

</body></html>
--3zALBtgTolI=--


--===============8468535413375907500==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============8468535413375907500==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============8468535413375907500==--

