Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60CB6606A31C
	for <openvpn-devel@archiver.kernel.org>; Mon, 30 Nov 2026 08:26:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=T4VvnXfm;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=FjJKdrYP;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=aBzmMpvf;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=Xsl3GFc4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=oN/NaJ01WvXFqNsKwsc1Nrr2MyNmil6X2iEcx/zZn6A=; b=T4VvnXfmHNa2VnjULPLN839SAq
	S0+Qx0kAf5xXApEH04ajziw/1NapQSMmwf7Uyy+aExxrztJIf64OBCNSTmP/pZ+Dgyh+OTnvD+Yma
	nwY7S9JUQdwC/of0RJh2dMslpdZbNB3whzPGlJmMgLcr8uOgWwPDDju8c8X7IN3+aoLk=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xXwip-000000004qU-1pyc;
	Mon, 30 Nov 2026 08:26:51 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xXwio-000000004qM-1jZx
 for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 08:26:50 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=EoH1YsB5JeUsQxD7D4n53iPhG7FR216Kb4rsxzyW40c=; b=FjJKdrYP1QavuqORiX6XJ7iAw/
 t1/5VSxdyEJPJB2HAZ3VAmjNH9N46Zv90qA7JeRcluyaBXoSWPZeld9m23aNMCVT1QYlekBS5bGUz
 96OQvYk6ENGvNr+AVHG30mh3M4vVY7BUJ2LRVx6Cv0TKIwOt4qpyx19E7Wpq9lXI4vdU=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=EoH1YsB5JeUsQxD7D4n53iPhG7FR216Kb4rsxzyW40c=; b=aBzmMpvfBZumPThLWyArwWr5aX
 f9XMFkGXjKN0/OmarW8Y+/06MGYCpPiJu5voD4AU0vv+shxB/thGfDN5yE8O5mTpVc39q8QZcEZ3K
 aPCfxwIBnW3ZAg+tOAt49UdSPRBO+KsDTiBqV1Vl+/QFMNUSSkfVAPQLxF/4X687E/LM=;
Received: from mail-wr1-f45.google.com ([209.85.221.45])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xXwin-000000003Ns-1En8 for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 08:26:49 +0000
Received: by mail-wr1-f45.google.com with SMTP id
 ffacd0b85a97d-48dee593f18so9706247f8f.3
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 30 Nov 2026 00:26:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796027203; x=1796632003; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=EoH1YsB5JeUsQxD7D4n53iPhG7FR216Kb4rsxzyW40c=;
 b=Xsl3GFc4kuWXO5ybT2IyEcxNzlUOybHKtCzKQUQ4kIE+cXxET24cz0EnBLYL+8mcjB
 4oULq9za309G3KeZy6GdvNlt/iWnyxhJJKZee4wqNhI5qy2PqfE7Q7kNzBms0ZUk3LZs
 oNfO2MVLL/GfHVpZD/cBU20i67GN1I20feId/Wj6ns1DIH2SefQ+CHbNvkcWPaQ5Z3ml
 EoqFBmF3x+DR2g12g9mJsuE6FIcpTU5EMijsBh1idh+e6H49PR+xmUACpCS1qqeTDU2q
 beduo+PCn/23R30votCI46rIwgxYSlnHsXEGWWXPtGTVfTKKNv+rdrB1Xq7sh7d12msK
 LIeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796027203; x=1796632003;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=EoH1YsB5JeUsQxD7D4n53iPhG7FR216Kb4rsxzyW40c=;
 b=TdjRtTyrHIjg5rzVLeSFtjAYv7dUPVgu9uzDgjA0CsloXhkuRJoLakRokvzj3dD0ul
 DvGEEVX4WFHoEqosyu7CUgMTI7T323LdzPgAVSObW69g5Xnp0tRDDkamTA1caOrsgFQh
 cUcSD/dY2yhhJCiClgynXldJCxe3oQAS1erxbK9g4Ea2A9/xcO+dAsrcRbUU8HQTXlff
 6uUPmAS2D2OnLQHoYl9Dj86n8yBLY/Fv7KO28sDPccgCz7Aev32LcPaX9SfeZ5qfHn+P
 /wif0cu0FLl8sPyce2PQLIerOa3qp/IlSe769LV7g3nwlPBJj/HR7VuGYwWfr8wEc0wT
 HOfQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEPqAs+hA9RTdjatHM7isbyICsQm5c+qylYWQZSsy04SP+NUmriH9Q7AE+gl4dj+G2dHA1rkskqdnOS1iI0@lists.sourceforge.net
X-Gm-Message-State: APuU4Z/oqa0Bdh/SwV0exm+7JzS8b0jqV4i0QgtJPGzaAXnYotiBE9nZ
 HC5a1PohQBAtWLUervgG1RhXwOnBx2yRlO+seUobHYeiwIBj2lnEtJgJvOS4g6MrDLUX3tRzh8Q
 GMdUqvjEQTzRslKeZtTJyfa7fe1up9HDr6ZuHB0Qq9BNG16BCuE+rWHiHAiL2gsfGzN5uplHhV7
 mRiEbUlQ==
X-Gm-Gg: AZFdTZc2X+8gZ/5Hy/gEoOGEQFvSn7iMKjJav4xtBGqcRshmm97i6O0IAlUUqM7drmO
 OviBcNYRl2ZBSnBZaVoEyyfSci6sD7aTls8k5dD9/OhBnGDm02ScXxhb3jGJ5n6mZ9i0SSy+rvA
 rU7D81JcEd00tIyuekvw4JwSf4xNRacB1vtiOCV7xIMl3QKkxdtaS/q5Xr59F2GxzDiDM6lel6p
 yWdKrTi8+PG3etJ9tWy2Ty0eaCWpx7UlDaYzskKNoNMVXtsnsjg8eUAds5OfcSUZMHGwmy25pg9
 0Cw78JqzTTgLPUBXmi88yPUymN4qawqmJEi/RJ+JidMsxeeAVRwVR6+YhdPX+3vJ25DXeEG2n7q
 WSDzFcsnaAK5Ch6tWKRVHMLzLyZMDxj3+whRbMOhr33GXdYbS55U7z2yD86MTlwUear9l9q5saL
 DGzYgI0koS3mVF0oAW0zaoVDOdXb+LTW6IAKDSlR7xzB5k4f56DTka3j73seujDZRM6oSW6qEq6
 G2zOjJ1QJZznf2li60T+sWp/v4zKpAB0fVrzO3m/ySzkY46DsdKaFFeoWveTvQkPxsK+a8JiE2Y
 1sLXZvy1NJ0NRL1p/AMpt9H+qYe5QB+hhC/c6632s9msE9jLIZ/SU/7Y6PLJxkVLoPUn9uQ/gMk
 4uAOfHp1Vu+m4R4E1ufVv2QLdqccwnCNM4REGbEavA485vnrKF0ehhiux+xsktC0VZQhFFHLxwp
 DzMNiTZcrQoeP07jo=
X-Received: by 2002:a05:600c:1c08:b0:4bb:7757:fe6d with SMTP id
 5b1f17b1804b1-4bb88804c5fmr813383765e9.11.1796027202562; 
 Mon, 30 Nov 2026 00:26:42 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb853ca452sm870238435e9.15.2026.11.30.00.26.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 00:26:42 -0800 (PST)
X-Google-Original-From: "Ralf Lici (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 30 Nov 2026 08:26:39 +0000
To: Gianmarco De Gregori <gianmarco@mandelbit.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 5
X-Gerrit-Change-Id: I0051effe7f0636e30557d9ce92c50c458002f9e6
X-Gerrit-Change-Number: 1981
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/1981?usp=email>
X-Gerrit-Commit: 68e7204c6473f1d1a93883b9c57fb00a2f21cb87
X-Gerrit-Comment-Date: Mon, 30 Nov 2026 08:26:39 +0000
In-Reply-To: <gerrit.1791286452000.I0051effe7f0636e30557d9ce92c50c458002f9e6@gerrit.openvpn.net>
References: <gerrit.1791286452000.I0051effe7f0636e30557d9ce92c50c458002f9e6@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzkxMjg2NDUyMDAwLkkwMDUxZWZmZTdmMDYzNmUzMDU1N2Q5Y2U5MmM1MGM0NTgwMDJmOWU2QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <a685a4c6c667c8d64878d9a6f0fd8e48bcaee211-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xXwin-000000003Ns-1En8
Subject: [Openvpn-devel] [XL] Change in openvpn[master]: dco: detect local
 kernel capabilities through netlink policies
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Ralf Lici \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: ralf@mandelbit.com, arne-openvpn@rfc2549.org, gianmarco@mandelbit.com,
 openvpn-devel@lists.sourceforge.net, antonio@mandelbit.com
Cc: "Ralf Lici \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============2444477014285294649=="
X-Spam-Status: No, score=-2.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2444477014285294649==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="2Plngwc53HU="; charset=UTF-8

--2Plngwc53HU=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Antonio Quartulli, Arne Schwabe, Gian=
marco De Gregori=2E

Ralf Lici has posted comments on this change by Gianma=
rco De Gregori=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1981?usp=3De=
mail )

Change subject: dco: detect local kernel capabilities through netli=
nk policies
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


=
Patch Set 5: Code-Review+2


-- 
To view, visit https://gerrit=2Eopenvpn=2E=
net/c/openvpn/+/1981?usp=3Demail
To unsubscribe, or for help writing mail f=
ilters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-M=
essageType: comment
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Ch=
ange-Id: I0051effe7f0636e30557d9ce92c50c458002f9e6
Gerrit-Change-Number: 19=
81
Gerrit-PatchSet: 5
Gerrit-Owner: Gianmarco De Gregori <gianmarco@mandelb=
it=2Ecom>
Gerrit-Reviewer: Antonio Quartulli <antonio@mandelbit=2Ecom>
Gerr=
it-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Ral=
f Lici <ralf@mandelbit=2Ecom>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=
=2Esourceforge=2Enet>
Gerrit-Attention: Antonio Quartulli <antonio@mandelbi=
t=2Ecom>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit=
-Attention: Gianmarco De Gregori <gianmarco@mandelbit=2Ecom>
Gerrit-Comment=
-Date: Mon, 30 Nov 2026 08:26:39 +0000
Gerrit-HasComments: No
Gerrit-Has-La=
bels: Yes

--2Plngwc53HU=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Antonio Quartulli, Arne Schwabe, Gianmarco De Gregori=
=2E </p>
<p>Ralf Lici has posted comments on this change by Gianmarco De Gr=
egori=2E</p><p>Patch set 5:<span style=3D"border-radius: 3px; display: inli=
ne-block; margin: 0 2px; padding: 4px;background-color: #d4ffd4;">Code-Revi=
ew +2</span></p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/19=
81?usp=3Demail">View Change</a></p><ul style=3D"list-style: none; padding: =
0;"></ul><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/open=
vpn/+/1981?usp=3Demail">change 1981</a>=2E To unsubscribe, or for help writ=
ing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?=
usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2E=
org/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://sch=
ema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenv=
pn=2Enet/c/openvpn/+/1981?usp=3Demail"/><meta itemprop=3D"name" content=3D"=
View Change"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType=
: comment </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div=
>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"d=
isplay:none"> Gerrit-Change-Id: I0051effe7f0636e30557d9ce92c50c458002f9e6 <=
/div>
<div style=3D"display:none"> Gerrit-Change-Number: 1981 </div>
<div s=
tyle=3D"display:none"> Gerrit-PatchSet: 5 </div>
<div style=3D"display:none=
"> Gerrit-Owner: Gianmarco De Gregori &lt;gianmarco@mandelbit=2Ecom&gt; </d=
iv>
<div style=3D"display:none"> Gerrit-Reviewer: Antonio Quartulli &lt;ant=
onio@mandelbit=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewe=
r: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"dis=
play:none"> Gerrit-Reviewer: Ralf Lici &lt;ralf@mandelbit=2Ecom&gt; </div>
=
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lis=
ts=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Atten=
tion: Antonio Quartulli &lt;antonio@mandelbit=2Ecom&gt; </div>
<div style=
=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=
=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Gianmarco =
De Gregori &lt;gianmarco@mandelbit=2Ecom&gt; </div>
<div style=3D"display:n=
one"> Gerrit-Comment-Date: Mon, 30 Nov 2026 08:26:39 +0000 </div>
<div styl=
e=3D"display:none"> Gerrit-HasComments: No </div>
<div style=3D"display:non=
e"> Gerrit-Has-Labels: Yes </div>

</body></html>
--2Plngwc53HU=--


--===============2444477014285294649==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============2444477014285294649==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============2444477014285294649==--

