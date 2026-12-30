Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBF7D606A31F
	for <openvpn-devel@archiver.kernel.org>; Wed, 30 Dec 2026 16:06:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Gb0EyTQT;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=QQKxVzCM;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=AtJlpg8S;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=DQO02uGb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=k6ouHzIPo8HsWOXZoo62aH3Ypfy6HzMG/QWpPT0mJ4k=; b=Gb0EyTQTd6pssLkPTxl7FAFVAq
	ZRL5q+RvplX6lmKxPbzndz94e/nmWzRnrB/zGzWO64pNNJMnOH6MT0bXbU631aE+j5koadXB5opKT
	UQUyF7zgGskNmFurwK4i3YWPIlThdzoK9PxdHNJGUpA/ZtaL7dT6hK5d+ZsSStUCiWsg=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xiwBv-000000005Kf-2hRo;
	Wed, 30 Dec 2026 16:06:19 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xiwBu-000000005KY-2a9P
 for openvpn-devel@lists.sourceforge.net;
 Wed, 30 Dec 2026 16:06:18 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=OWN1l4lZqxdgc1TWvE47k8QQeOwMmU62wwZt623QXv8=; b=QQKxVzCMG3lg4ieoDv9a03zHF9
 j6aNmh1CmpOpCV86//poyyjIJ1gzgKTeZs/zoaRMpJmZ0lJZXCpxP2yoKBADr6/6nEHpwTwmrIhGX
 n8mJVWxC6Uvw9c/kmN2OOx1AYXPsT9uVWBiIH5mklxWDLMvDgkTOV82tBCHi6m94gLXU=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=OWN1l4lZqxdgc1TWvE47k8QQeOwMmU62wwZt623QXv8=; b=AtJlpg8SRMzfmt4Y6YCgNAieYs
 Zu8AkQrwaNWaZPGpx5zcoU9C2jK4qNvmUw0uXmebKm1d2DTKASthAS+tzc1ADdahIQxBo8MuDwqDC
 vKMzMx2nO/C7HawhEQw4WN1ttAO+YZfg3JI6k9kCZ1iVbPcweTu0IJrOrx7P2oINc2IE=;
Received: from mail-wm1-f50.google.com ([209.85.128.50])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xiwBu-000000004fx-01B1 for openvpn-devel@lists.sourceforge.net;
 Wed, 30 Dec 2026 16:06:18 +0000
Received: by mail-wm1-f50.google.com with SMTP id
 5b1f17b1804b1-4bdb10988eeso56852495e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 30 Dec 2026 08:06:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798646771; x=1799251571; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=OWN1l4lZqxdgc1TWvE47k8QQeOwMmU62wwZt623QXv8=;
 b=DQO02uGbraQIGR92gpS/8P9bcdYkXw3tS6On/+5McZPQ3Wp87NtgwguoiSwJLP46Tk
 I4fblPjSZglkFwXXIz/BNXj9uESJeq1syIVPgq1MA4oidXc099xdXWx2r/IgJZEwJ/Rv
 s6d3S/3CmzjqNpfkjLUyeh5xe4iIXwldVV9smF+nE+0GHAxDV2R7p1tBMb3rWN1n0KCk
 +PeMwSgg3mLicZXkFeqLEAtGIx054pFLE0+Hr5axIsVS3Ohm4lPLeB5AteepcUrMnn5C
 ZtQZ0j5UFvsn64m/WYY0kXwwsCRtacQxaRaUf54f4ov/j/ItboPzHkZi5u6DK03TDUQT
 QY1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798646771; x=1799251571;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=OWN1l4lZqxdgc1TWvE47k8QQeOwMmU62wwZt623QXv8=;
 b=stwTZJtIUrn2ZOvLIzxY1/A1ETWP3CepH1OJggnTNtfxwYrKLg5xuVhP29juVn/2D3
 wLNfhOFs56wxbmrkQ2yKLVnsJzLK8aB0Kc9z/N7LsTB2h1cwC9yPwjvUYzlzFZLQSEqr
 xxp7ufk0yuI0iCitKSaBalDp0VE0nVfHb/JQJnyIWiiD1DMvII2aauD1lX601yUmotUA
 4t6nTpdWTz7PNL0pjYCZsBX4NzTO+MRlPUMRY1DskyTLFFaCX4SsmgutErBllDObJS51
 A0H9OcGjdlbHe1yK/TjjWvEpZJldqx/d6LIcjicrbUQ5goQFGliiqagoksDCf+DrwmOX
 r7NQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGds7wg4oG+5K2L+pQasbuWbZZWmdc44oo0zfamAKEjBNU5/wktxM6DYYa9hMKp1Wq+VjKcUl7twN+YWWrd@lists.sourceforge.net
X-Gm-Message-State: AB4q+uFi6UdYM6ZEu+9g4C2UuXcWaIPmZXXbD01FwdvfelH6UB3xu6cC
 jOiHVzTdFerrWf5/kZwKoRcVI71Q39vni0wOZiJFuweA4AkI7P9ELymRasd4F4bpR69tbc8mnlu
 SgJlecbo0r2vLlKwgjEYrvzUc8vpIIVPX7YgrVNz2smpfAtpNy+rvN68TUfb4EafWn+FUTOsvgZ
 0HmDOgrA==
X-Gm-Gg: AZFdTZcLOKsiYD2RH/Z2sWRTeUs/R0YCnnnzJCa/+iZbuQepFsThhSOt+Gvitpyris0
 isVfGiat3JngfvH9GMZg+Q/zl855Zbwj4f0SXAyS/QqOJaxv+9oWXaSdRxqerPL2JUEXzF0Ib+b
 /2m9/mcNbBSNlf0U8cdLM+dtWqmLLVYDvwd5jEWl69ym0Qgn78ADnVC/CMnUnWisEeQ14/Su3Vy
 r8YigtHqA4Z4B4R2eJ8CX2smaAzUVJXmejPSxug7djjS1nZ11LpZ42tsjXymXng+4QXdz+iDlwA
 yzFXFLqcdge8lmvF9UsSvVuORHd0TCXgWzD63U7l0jWEFZF3Cd0mWsITd9bg+8VsLvBr9edhctA
 ZjgGkFUq7yIzmT5d0PXIFXdh1+vcDKa6WCoNP29BSLGcbBy4Xs4BQdcUFgA1bPjIf4FTluIgAdb
 iBewt8clIYzlbN5lxiLibUw64v0azcFmLz3PLuTjk4J5mJDbLyEzwwNbxPODntkMIBnULenbIn9
 W9vfVKzCS7hUeHVJHO01yUvHcuVLmlU8o+hGhq/WiOldwji1NvdAYHy5RptWqkK3EqEwnWWr42Y
 Q+hSAG5k0BkgKtOskE9rKrQA1vedbZD4HpIYNHw+ol3QSUr6g3jdLsPHuxNxcp8IBtmq1mCefdA
 ZgVpd187L70myYEmVlCCOHLUYFxl4AEXA7jACMmCMVfvUJIWr5enp4QdW3lFHoCVZxeAOzEXnwR
 9GjzgsW0HfKW8RU6cs15Hrt1GrQJg1l34Ltw2x4SqF6KQWRFq8UGq0UxSKYiM=
X-Received: by 2002:a05:600c:620c:b0:4bc:39f8:eae4 with SMTP id
 5b1f17b1804b1-4bdcf8e49ffmr445978335e9.30.1798646771033; 
 Wed, 30 Dec 2026 08:06:11 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdcebd9c2csm543706215e9.2.2026.12.30.08.06.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 08:06:10 -0800 (PST)
X-Google-Original-From: "Arne Schwabe (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 30 Dec 2026 16:06:09 +0000
To: Lev Stipakov <lstipakov@gmail.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 35
X-Gerrit-Change-Id: Id74cfae7e9d69029d2ddbf635ee85a2a6cedc3d8
X-Gerrit-Change-Number: 1752
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/1752?usp=email>
X-Gerrit-Commit: 7e8f0d75963e5a5c24cea7de070834d97094da16
X-Gerrit-Comment-Date: Wed, 30 Dec 2026 16:06:09 +0000
In-Reply-To: <gerrit.1782719911000.Id74cfae7e9d69029d2ddbf635ee85a2a6cedc3d8@gerrit.openvpn.net>
References: <gerrit.1782719911000.Id74cfae7e9d69029d2ddbf635ee85a2a6cedc3d8@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzgyNzE5OTExMDAwLklkNzRjZmFlN2U5ZDY5MDI5ZDJkZGJmNjM1ZWU4NWEyYTZjZWRjM2Q4QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <19d4edfb6d9903f9d78f23dc25d6306789925f73-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xiwBu-000000004fx-01B1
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
Content-Type: multipart/mixed; boundary="===============0877752374989654605=="
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============0877752374989654605==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="+2lM6ELESJk="; charset=UTF-8

--+2lM6ELESJk=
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


Patch Set 35: Code-Review-2

(=
1 comment)

File doc/man-sections/server-options=2Erst:

https://gerrit=2Eo=
penvpn=2Enet/c/openvpn/+/1752/comment/1813d66e_7c4855ba?usp=3Demail :
PS24,=
 Line 671:      server-probe-reply off
> No good reason, I added it just in=
 case=2E [=E2=80=A6]
Reopening this=2E Since I made the comment, we doubled=
-down on the idea that CONTROL_V2 should eventually supersede the CONTROL_V=
1 packets=2E So giving users an option to disable CONTROL_V2 goes against t=
hat idea=2E Unless there is a very good reason to give user the option to i=
dsable it, I would really like to see it always being enabled=2E



-- 
To =
view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1752?usp=3Demail
To =
unsubscribe, or for help writing mail filters, visit https://gerrit=2Eopenv=
pn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-Project: =
openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Id74cfae7e9d69029d2ddbf635e=
e85a2a6cedc3d8
Gerrit-Change-Number: 1752
Gerrit-PatchSet: 35
Gerrit-Owner:=
 Lev Stipakov <lstipakov@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-o=
penvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Ralf Lici <ralf@mandelbit=2Ecom>
Ger=
rit-Reviewer: Steffan Karger <steffan@karger=2Eme>
Gerrit-CC: openvpn-devel=
 <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Ralf Lici <ral=
f@mandelbit=2Ecom>
Gerrit-Attention: Lev Stipakov <lstipakov@gmail=2Ecom>
G=
errit-Comment-Date: Wed, 30 Dec 2026 16:06:09 +0000
Gerrit-HasComments: Yes=

Gerrit-Has-Labels: Yes
Comment-In-Reply-To: Lev Stipakov <lstipakov@gmail=
=2Ecom>
Comment-In-Reply-To: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>

--+2lM6ELESJk=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Lev Stipakov, Ralf Lici=2E </p>
<p>Arne Schwabe has p=
osted comments on this change by Lev Stipakov=2E</p><p>Patch set 35:<span s=
tyle=3D"border-radius: 3px; display: inline-block; margin: 0 2px; padding: =
4px;background-color: #ffd4d4;">Code-Review -2</span></p><p><a href=3D"http=
s://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1752?usp=3Demail">View Change</a></p=
><p>1 comment:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D"=
margin: 0; padding: 0;"><p>File doc/man-sections/server-options=2Erst:</p><=
ul style=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; padding:=
 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2E=
openvpn=2Enet/c/openvpn/+/1752/comment/1813d66e_7c4855ba?usp=3Demail">Patch=
 Set #24, Line 671:</a> <code style=3D"font-family:monospace,monospace">   =
  server-probe-reply off</code></p><p><blockquote style=3D"border-left: 1px=
 solid #aaa; margin: 10px 0; padding: 0 10px;">No good reason, I added it j=
ust in case=2E [=E2=80=A6]</blockquote></p><p class=3D"blocks" style=3D"whi=
te-space: pre-wrap; word-wrap: break-word;">Reopening this=2E Since I made =
the comment, we doubled-down on the idea that CONTROL_V2 should eventually =
supersede the CONTROL_V1 packets=2E So giving users an option to disable CO=
NTROL_V2 goes against that idea=2E Unless there is a very good reason to gi=
ve user the option to idsable it, I would really like to see it always bein=
g enabled=2E</p></li></ul></li></ul><p>To view, visit <a href=3D"https://ge=
rrit=2Eopenvpn=2Enet/c/openvpn/+/1752?usp=3Demail">change 1752</a>=2E To un=
subscribe, or for help writing mail filters, visit <a href=3D"https://gerri=
t=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope i=
temtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"act=
ion" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" hre=
f=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1752?usp=3Demail"/><meta it=
emprop=3D"name" content=3D"View Change"/></div></div>

<div style=3D"displa=
y:none"> Gerrit-MessageType: comment </div>
<div style=3D"display:none"> Ge=
rrit-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: ma=
ster </div>
<div style=3D"display:none"> Gerrit-Change-Id: Id74cfae7e9d6902=
9d2ddbf635ee85a2a6cedc3d8 </div>
<div style=3D"display:none"> Gerrit-Change=
-Number: 1752 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 35 </div=
>
<div style=3D"display:none"> Gerrit-Owner: Lev Stipakov &lt;lstipakov@gma=
il=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schw=
abe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> =
Gerrit-Reviewer: Ralf Lici &lt;ralf@mandelbit=2Ecom&gt; </div>
<div style=
=3D"display:none"> Gerrit-Reviewer: Steffan Karger &lt;steffan@karger=2Eme&=
gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvp=
n-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> G=
errit-Attention: Ralf Lici &lt;ralf@mandelbit=2Ecom&gt; </div>
<div style=
=3D"display:none"> Gerrit-Attention: Lev Stipakov &lt;lstipakov@gmail=2Ecom=
&gt; </div>
<div style=3D"display:none"> Gerrit-Comment-Date: Wed, 30 Dec 2=
026 16:06:09 +0000 </div>
<div style=3D"display:none"> Gerrit-HasComments: =
Yes </div>
<div style=3D"display:none"> Gerrit-Has-Labels: Yes </div>
<div =
style=3D"display:none"> Comment-In-Reply-To: Lev Stipakov &lt;lstipakov@gma=
il=2Ecom&gt; </div>
<div style=3D"display:none"> Comment-In-Reply-To: Arne =
Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>

</body></html>
--+2lM6ELESJk=--


--===============0877752374989654605==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============0877752374989654605==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============0877752374989654605==--

