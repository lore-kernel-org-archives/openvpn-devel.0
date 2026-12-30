Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8057C606A31F
	for <openvpn-devel@archiver.kernel.org>; Wed, 30 Dec 2026 19:10:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=OLPcuIWP;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=ZgdYRPe/;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=WwiEmROp;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=RIhtgymK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=c8YoiMFmq4bTqy2CG0QmAGC0oBhkEsEAb4b/C5Zv+b4=; b=OLPcuIWPweYDQfhN+C7GE9noTy
	mxXrjECZnimoniAcB3tqC23WML4Xkjl3UA7Bm+wggE/Mzkr3EMnqtDS45goqa1ToruyRGPdE6QtSM
	WY66hD4Zt1cLAglcrD7J5Qigc+Ro/SquyaUrgXqj7FKP7BiLfkFhVFxmhjuBgvPHeXHE=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xiz4O-000000002lD-3U0u;
	Wed, 30 Dec 2026 19:10:44 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xiz4N-000000002l6-2EUS
 for openvpn-devel@lists.sourceforge.net;
 Wed, 30 Dec 2026 19:10:43 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=0k9MX9mvGRAxMbUSe3sNVnYt4mmeCEqgK8LAJpNr12k=; b=ZgdYRPe/gNv9j5PosXtVnhjPIR
 9i9EzbpkV6SExyJhilp62gNVjRWv7A1Vrlvz6JxOuxhbP9g7SjVOsIifcp8VInmlOmWOrYWmmZ5x0
 8u5FDFIYitUiPhORKQP2hvLIVVZ45fQPGRT9EiwSZ8m7kd7p6XDi0uXV1mIgIOuooYDs=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=0k9MX9mvGRAxMbUSe3sNVnYt4mmeCEqgK8LAJpNr12k=; b=WwiEmROpVezTdfVzyOLxGRUROF
 GcquMqCZOQQFMsJXkzKt+8W1XhfuszThcnMTLL3KOUnkPG/+eAah8VbMiy1uOu+jC6E3QanL1gyj/
 BMhxR7Dy/iQ8HqsvnV4gc+2uNKc6kZGjsiQ5Ny/AHoZqnfGwiw1aX9cDDOHg2s4QM+qw=;
Received: from mail-wm1-f45.google.com ([209.85.128.45])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xiz4L-000000002MA-1jTG for openvpn-devel@lists.sourceforge.net;
 Wed, 30 Dec 2026 19:10:43 +0000
Received: by mail-wm1-f45.google.com with SMTP id
 5b1f17b1804b1-4bd85564de9so51801315e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 30 Dec 2026 11:10:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798657835; x=1799262635; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=0k9MX9mvGRAxMbUSe3sNVnYt4mmeCEqgK8LAJpNr12k=;
 b=RIhtgymKavvNW8yvtR9bkBkJiC9j6ez6+mJNZ2M1KYXr2zImRBTPucIZH0d/jeRbl3
 n+Ld/5gIOWKK9PiznO4w0A4rFkAHvd9kt41qkxZIeGBLuSkE/kfJKvurz/dssOemLKE1
 xaBXZLphaqk2KM0+vBnY75meN9hUV4yst0cC9tTwnpZeyY3giIRyU8Yl5ljUQsGCa3nH
 dvwqYvWjpOKbrURT1q0aoeSvJmxybpxfyxJYSwgGLzuP7bNZnbmHWZVn9BTrxBzhKrmw
 8QYeVwENPf4+l0sogFQ0Rnak+dKXKpYgHJc3iF4KWq6JjxrURy0iOW1slqWokD/YS0vw
 NS6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798657835; x=1799262635;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=0k9MX9mvGRAxMbUSe3sNVnYt4mmeCEqgK8LAJpNr12k=;
 b=O9eXFdUjgNqgVbvdiVz91b2BjIQ8FPe4b3xCLedFssZ/BkHyG8SYvN4Dzapk+bZFli
 suTb6Ts+VRYFsSrjOnYTA6xZZbgu68mqgoxDDOIqTqvHvUXMAkWRiYnrF5ZM/vPzESEV
 0BduW1OOaHhWzgyYHOEc50KfOcHbZmBvlSoh46QeIzJpVBAsEg6+mA2NBJMOg2qwn+ZU
 a/rExwLsCPglD+m+hGGhJYGaFNO0WYHZmzityUeJTx8vi/Yzsno9h/VhRlolZRr09JzM
 K2o4v47P8f5luEC20C8GHbj7HPktc9C7hUxQnhCXiWkZ/r6RcXe7xpwQ9a5fx8/squVk
 LvNA==
X-Forwarded-Encrypted: i=1;
 AL+hErEfCuTo2pG8YMdqAvAGb7KHPuaCpoosPGLE18KGZf9vSsTvb7EaN5JX41+2ffCtisKa+dGNBmbctJbeu/BU@lists.sourceforge.net
X-Gm-Message-State: AB4q+uFB7xq2oLZimwpUDC/lsPD9i4xsMk0s/CeaA7GaZLGkxJwECdoI
 qV5lKcvstPdesfpHBBAyyeUuQcRwiQjH2gaiURUnQlzqi8Iy5dRR/50A66uAe58X6xyiurItTxs
 TJBuVtOTna2a7J0uuTG+94YlI4nwk0S4uYMDD+WCSfiVU/2Tt6eUIG7z8sbeWSx9Pc56a7hG9Oq
 iwnNYuJg==
X-Gm-Gg: AZFdTZdSR7AB/nQ4+AxMHxz74XpudRbyDwDIb3eFNbsIGvFdO2DJsS3vYrndLBzmqgu
 OMZaOGaelMqxE9u56oDeDpObA1e43tqbYrYizIUKDHPaq4XN3iI4hWwdtlomCqoFv4ASd9Sdg0e
 sTYDt5VfAAU68Pgu4l4QcVmB5KkQbxtH91z7RcVwLY6Tb8htofAuCJGPe0XdhXNG2Y283tE6sAu
 w30YR8AgM4faXwd9dYrx/sXOlJBQyjW3hicClYwh1PZRPNsGUF3qeNOxgZg0FyDGUrXz5MRshvR
 HzWQp5FgEwEKVaNYUyF97FJ192x1jf+2hcp4V/6pDSae2qsWoBMo4CtszSTvxChekQTszRPL95s
 u4nVHpcGM+WwDTybbZr1pr52cEU5gE4b+q0/8z5mLo3qZ4KXshB5eGxECperAtV01a0YALLYVkp
 TrYLRfbVeZmKl2Hegra0WaZUaJYvTOj70v9DJf+nEYON9PqESBXah4va5vAHbJgfWhKeUQSff3Z
 F6bfIfop9o21SRIs7EOS2a1JkgTzLNxoPwmDyEMxgmER4xtF8R7rmYvGBOVe5QT/F7COyzh2bb/
 cn03YdmkFL5tLlJ+NUUQcLGFeOaSlDIiB6K3feN2P762HOKHO+uyZ8bdAzHIJcFOSlUNAItZuRK
 Qy4EgJGgZCjpB0bUOq+CMeK5L1LnhsKkrLh75SBaQTp3DJ8c9bxzmvb7EXSJWmbcKPfVa3zr7i7
 IlAw15eqsiqHB//f8mihoJ9mJYuj8xv0NQ7V7DTg==
X-Received: by 2002:a05:600d:82c5:b0:4bd:afed:266f with SMTP id
 5b1f17b1804b1-4bdcf896660mr406061305e9.15.1798657834634; 
 Wed, 30 Dec 2026 11:10:34 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb102afe0sm751029235e9.6.2026.12.30.11.10.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 11:10:34 -0800 (PST)
X-Google-Original-From: "Arne Schwabe (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 30 Dec 2026 19:10:33 +0000
To: Lev Stipakov <lstipakov@gmail.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 35
X-Gerrit-Change-Id: Id74cfae7e9d69029d2ddbf635ee85a2a6cedc3d8
X-Gerrit-Change-Number: 1752
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/1752?usp=email>
X-Gerrit-Commit: 7e8f0d75963e5a5c24cea7de070834d97094da16
X-Gerrit-Comment-Date: Wed, 30 Dec 2026 19:10:33 +0000
In-Reply-To: <gerrit.1782719911000.Id74cfae7e9d69029d2ddbf635ee85a2a6cedc3d8@gerrit.openvpn.net>
References: <gerrit.1782719911000.Id74cfae7e9d69029d2ddbf635ee85a2a6cedc3d8@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzgyNzE5OTExMDAwLklkNzRjZmFlN2U5ZDY5MDI5ZDJkZGJmNjM1ZWU4NWEyYTZjZWRjM2Q4QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <642988a7c958befe6d75cfb68ba7043e62bfb3b5-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xiz4L-000000002MA-1jTG
Subject: [Openvpn-devel] [M] Change in openvpn[master]: probe: Add
 --server-probe-reply and advertise a connect_lifetime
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
Reply-To: arne-openvpn@rfc2549.org, openvpn-devel@lists.sourceforge.net,
 ralf@mandelbit.com, steffan@karger.me, lstipakov@gmail.com
Cc: "Arne Schwabe \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============8405103722356805943=="
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============8405103722356805943==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="pRUa2wOBKNI="; charset=UTF-8

--pRUa2wOBKNI=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Lev Stipakov, Ralf Lici=2E

Arne Schw=
abe has posted comments on this change by Lev Stipakov=2E ( https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/1752?usp=3Demail )

Change subject: probe: Add=
 --server-probe-reply and advertise a connect_lifetime
=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 35: -Code-Review

(1=
 comment)

File doc/man-sections/server-options=2Erst:

https://gerrit=2Eop=
envpn=2Enet/c/openvpn/+/1752/comment/a8862504_f5f35550?usp=3Demail :
PS24, =
Line 671:      server-probe-reply off
> Reopening this=2E [=E2=80=A6]
Done
=



-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1752?usp=
=3Demail
To unsubscribe, or for help writing mail filters, visit https://ge=
rrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Gerr=
it-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Id74cfae7e9d690=
29d2ddbf635ee85a2a6cedc3d8
Gerrit-Change-Number: 1752
Gerrit-PatchSet: 35
G=
errit-Owner: Lev Stipakov <lstipakov@gmail=2Ecom>
Gerrit-Reviewer: Arne Sch=
wabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Ralf Lici <ralf@mandelbi=
t=2Ecom>
Gerrit-Reviewer: Steffan Karger <steffan@karger=2Eme>
Gerrit-CC: o=
penvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Ra=
lf Lici <ralf@mandelbit=2Ecom>
Gerrit-Attention: Lev Stipakov <lstipakov@gm=
ail=2Ecom>
Gerrit-Comment-Date: Wed, 30 Dec 2026 19:10:33 +0000
Gerrit-HasC=
omments: Yes
Gerrit-Has-Labels: Yes
Comment-In-Reply-To: Lev Stipakov <lsti=
pakov@gmail=2Ecom>
Comment-In-Reply-To: Arne Schwabe <arne-openvpn@rfc2549=
=2Eorg>

--pRUa2wOBKNI=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Lev Stipakov, Ralf Lici=2E </p>
<p>Arne Schwabe has p=
osted comments on this change by Lev Stipakov=2E</p><p>Patch set 35:<span s=
tyle=3D"border-radius: 3px; display: inline-block; margin: 0 2px; padding: =
4px;background-color: #ddd;">-Code-Review</span></p><p><a href=3D"https://g=
errit=2Eopenvpn=2Enet/c/openvpn/+/1752?usp=3Demail">View Change</a></p><p>1=
 comment:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D"margi=
n: 0; padding: 0;"><p>File doc/man-sections/server-options=2Erst:</p><ul st=
yle=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; padding: 0 0 =
0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenv=
pn=2Enet/c/openvpn/+/1752/comment/a8862504_f5f35550?usp=3Demail">Patch Set =
#24, Line 671:</a> <code style=3D"font-family:monospace,monospace">     ser=
ver-probe-reply off</code></p><p><blockquote style=3D"border-left: 1px soli=
d #aaa; margin: 10px 0; padding: 0 10px;">Reopening this=2E [=E2=80=A6]</bl=
ockquote></p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap:=
 break-word;">Done</p></li></ul></li></ul><p>To view, visit <a href=3D"http=
s://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1752?usp=3Demail">change 1752</a>=2E=
 To unsubscribe, or for help writing mail filters, visit <a href=3D"https:/=
/gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div items=
cope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=
=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"u=
rl" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1752?usp=3Demail"/><=
meta itemprop=3D"name" content=3D"View Change"/></div></div>

<div style=3D=
"display:none"> Gerrit-MessageType: comment </div>
<div style=3D"display:no=
ne"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Bra=
nch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: Id74cfae7=
e9d69029d2ddbf635ee85a2a6cedc3d8 </div>
<div style=3D"display:none"> Gerrit=
-Change-Number: 1752 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 3=
5 </div>
<div style=3D"display:none"> Gerrit-Owner: Lev Stipakov &lt;lstipa=
kov@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Ar=
ne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:=
none"> Gerrit-Reviewer: Ralf Lici &lt;ralf@mandelbit=2Ecom&gt; </div>
<div =
style=3D"display:none"> Gerrit-Reviewer: Steffan Karger &lt;steffan@karger=
=2Eme&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;=
openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:no=
ne"> Gerrit-Attention: Ralf Lici &lt;ralf@mandelbit=2Ecom&gt; </div>
<div s=
tyle=3D"display:none"> Gerrit-Attention: Lev Stipakov &lt;lstipakov@gmail=
=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Comment-Date: Wed, 30=
 Dec 2026 19:10:33 +0000 </div>
<div style=3D"display:none"> Gerrit-HasComm=
ents: Yes </div>
<div style=3D"display:none"> Gerrit-Has-Labels: Yes </div>=

<div style=3D"display:none"> Comment-In-Reply-To: Lev Stipakov &lt;lstipak=
ov@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Comment-In-Reply-To:=
 Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>

</body></html>
--pRUa2wOBKNI=--


--===============8405103722356805943==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============8405103722356805943==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============8405103722356805943==--

