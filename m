Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE021606A31A
	for <openvpn-devel@archiver.kernel.org>; Thu, 10 Dec 2026 05:35:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=jXsGKuwN;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=N0V+tEgo;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=XmW5m6NX;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=CabHyXdT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=JHqli3Z1hbDUPch5yF2xg0+H57xVOu1oqJ2yc+up7vU=; b=jXsGKuwNLB9HOFgxoESSW0fpuj
	5y2kYaKmNh3ZTgyKR4sDt+K7bEPGP04bzJghpZ4mTWx/o2HU2QAt/5qvNna8A518uQh83uLuc750/
	NO+cabxqUT2UT3UIn4Z3lAXEfOiNPMY5oOJyKsLpMnotp2kopLd9pG39qu2L8PikdMQs=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xbWoi-000000007is-0Dly;
	Thu, 10 Dec 2026 05:35:44 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xbWof-000000007im-3Z2p
 for openvpn-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 05:35:41 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=yUdsGf4cfVFLhmCa4RuaCecWmUkq5qKdRdkK27AnkMY=; b=N0V+tEgoftihrxMdNaInBOrb83
 qEPyAhrHkah4/GLHZoRCToXdc7nYpcloi15cqLOh27d661zQ94pKNkobf35xYyAao/Zy4+RGSpb9H
 xxl3P51rrG0iWY+2nIP3QkH/PPwFFHUX8cKhY64DWsiakRq/UwU16QFEK//Cm0yCuo5A=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=yUdsGf4cfVFLhmCa4RuaCecWmUkq5qKdRdkK27AnkMY=; b=XmW5m6NXfZhiOModoAcd+ojSd5
 hO2g/TgitOq7cXzB8fEChiZ8BegekKFDod3uZ62mN6YbMyTK+bscwQFyFYuq2dc4VF57pp00B4N8o
 DeOWSZ1N8lCATibJkgDhgc/PXz3A/DiVpQqOvDDoGOqAr6SzKLMXgpij4xeWFYVh4ZBE=;
Received: from mail-wm1-f45.google.com ([209.85.128.45])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xbWod-000000000lu-3EHK for openvpn-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 05:35:41 +0000
Received: by mail-wm1-f45.google.com with SMTP id
 5b1f17b1804b1-4bc1c1fd5bfso2111455e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 09 Dec 2026 21:35:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796880933; x=1797485733; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=yUdsGf4cfVFLhmCa4RuaCecWmUkq5qKdRdkK27AnkMY=;
 b=CabHyXdTjhlDyE4otZAvHUg+NSfymvWp5zNNpP9xrWaVz8HKrB8A2PMLDYCFgWb2fz
 ZEtdtb2D6oIcHeCg+SFaaZMY/jhYjsYP0KwyNHGC8zkUX1x9gmk3+Dr7dLVvJ6pAQXfV
 Rhnk01XVNG1Y5Q3scc77nTzDJgtZbVcCDLpRQ3gMIfHaIilhnH5ADah0jpcBfaqHz5cv
 UhieYPCo6gbp9yLI/oHeLJOtjE6ve8Q50MprGoCaksMSHmlZ3LlHmoQqEnFVfhiTS1yU
 qqShFtCf81ua1pJTNbZnlrUqoBnMuQ5Ov+yNGeYJIF9DzYXIR28y2an+n1QmlxwiajV7
 lTgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796880933; x=1797485733;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=yUdsGf4cfVFLhmCa4RuaCecWmUkq5qKdRdkK27AnkMY=;
 b=TmzV7eyq0ruzi8tmcoIRTASszjAWvSSokOTsXS1nj5QKehc30d98VYNX7U/V2NewYF
 BPXw9RQzSNXQdIRVUN56JGQX/NVtpY/TynjvPvg/tyYz4EbWQMAF5Afu7SWvR5JGDa0a
 qgdOe4750W9rL6CeI8Br5a21vWyCSQIeTL66fA64wot+JPwKz4AR0kiHD1K9wH8kPLoS
 HD42gSoRfoe5xlWY14p0GSNYyRthAPmbdQPwI99n73EHp7dhG3Sjz2bM/0DNY5u9fk17
 uPbVl/vW8uh9KaDxXngfGa0jLnAvA5BvQm1PYgff2RVT90o6gwUGR0Yy7tXw1lwM1r05
 7yDQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFF75HtYGnffH004C2gvbzq+ihyUXkFSeexqa9nqWy/hREPFhX7xB3IqfYlHlKKmhgOOXp/Oi0fXqME7AZH@lists.sourceforge.net
X-Gm-Message-State: APuU4Z8fmaia3kljdRA9ngvsUE+K1cjADPDD/BefOGEQVtCK1zzrRol4
 Nq8wvsehOpgwHDSgEYi17jfhsClu/LCUbTu0uoCpMmqyq3x+EGWLdp0hAuQM1kE+4svOgLsBlAQ
 hIBE0gPM8cwobiUgvS+Lg/ukH8TzBNbtaVqVkfuyWTIAwi3ngzMRWuFVjfjV+O5CvqZ/WD33Z6S
 W25Y/ITQ==
X-Gm-Gg: AZFdTZfk8LChlRM9b9EShHUu3TSXXE8FDV9jIm3bjO16x+FtVf5UkQAmbJ0TKhYzTsJ
 dUHcU6oWXPSGPtZU4QaRaE1Fu7UZ4vxdBMM4c2yf3Yx/5r0NWwxVl9EMgzLoLQrBo4BUc2K3/qs
 u6BeZySpRAgbOv3kjPxU6Up9sMAZiYHEnGMhlz5IS5hXmAlncdTIM8lcbDOokJEGrXskaCWe7WG
 unVdS/vesnBpZ5yGu5z3UW4MnAw4QJ7dj6EoDwkcE+YeBAT38jEl/BhayPw1xSBH95VB4ZWZFm7
 co+GozXMSle4eoZSfKi+yafbgUgEooXNUHhwiIUjkWSLVWFpcFJsxUV61BytHKBNXfYpi/NT6ez
 uM72SqK5QWhKq3wKYGFWxxzyU0pUKziVNAB0Dgw61r6DxxoSRY5796WWzOYjE4PYgYsPbDejTCa
 iJ1U7gntVHwXjjxxnpvUzUWvuu3IcAigUuppbU+85ex/Cmt6Tr/ZDY8LzVvpP6twyUl8llZOcvw
 PTz/6vmp9+CElENWizAluWoLg5ir8Tg4brYpOfUz/VM59Smreau0sSB2PVWKKe+9msD5kTLlg+a
 +PwU5xYLFh4jRrSA/EhutCS3PabuHnGi2XKy5Cvd6N4nJ+MGctRLnxN6+Dt8R33aHZVUTbNU0Gj
 OJCHhTL6ZL+Y+pUgIKFCflz/rhwrbTMP4QFmYJ1Gy7hLGXvqnGPrRrJ71c23fiJLLRIx3DcZnUM
 jUPS/ovBoli37p6EQ=
X-Received: by 2002:a05:600d:8:b0:4bc:1bdd:f603 with SMTP id
 5b1f17b1804b1-4bc1bddf790mr9945505e9.11.1796880932976; 
 Wed, 09 Dec 2026 21:35:32 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc1a036d0asm40183775e9.15.2026.12.09.21.35.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 21:35:32 -0800 (PST)
X-Google-Original-From: "Aravind O R (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Thu, 10 Dec 2026 05:35:31 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I5c2b3d0ff3b9a8bbbfe605b2805b9af178c84d9a
X-Gerrit-Change-Number: 2410
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2410?usp=email>
X-Gerrit-Commit: 2eafa9242c7f0b4b90b4e7e038098f2fd7489668
X-Gerrit-Comment-Date: Thu, 10 Dec 2026 05:35:31 +0000
In-Reply-To: <gerrit.1796571151000.I5c2b3d0ff3b9a8bbbfe605b2805b9af178c84d9a@gerrit.openvpn.net>
References: <gerrit.1796571151000.I5c2b3d0ff3b9a8bbbfe605b2805b9af178c84d9a@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2NTcxMTUxMDAwLkk1YzJiM2QwZmYzYjlhOGJiYmZlNjA1YjI4MDViOWFmMTc4Yzg0ZDlhQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <dbdede606353e29a32542c648503811995c769de-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 2.0 (++)
X-Headers-End: 1xbWod-000000000lu-3EHK
Subject: [Openvpn-devel] [S] Change in openvpn[master]: configure: compile
 the hardening flag test with -c first
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Aravind O R \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: aravindor@gmail.com, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net, frank@lichtenheld.com,
 gert@greenie.muc.de
Cc: "Aravind O R \(Code Review\)" <gerrit@openvpn.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============9212815583868672684=="
X-Spam-Status: No, score=-1.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============9212815583868672684==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="3FhwEyCr/gQ="; charset=UTF-8

--3FhwEyCr/gQ=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Aravind O R has posted comments on this change by Aravind O R=2E ( https://=
gerrit=2Eopenvpn=2Enet/c/openvpn/+/2410?usp=3Demail )

Change subject: conf=
igure: compile the hardening flag test with -c first
=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 2:

A question now that=
 this is in: do you want the same hardening flags in the CMake build too? I=
t would only change the MinGW builds and the unsupported Unix CMake builds,=
 since MSVC already has /sdl, /guard:cf and /CETCOMPAT=2E configure leaves =
MinGW alone because -fstack-protector and _FORTIFY_SOURCE can need libssp o=
r a recent mingw-w64 runtime there, so for MinGW I would only add what link=
s cleanly, checked the same way as in configure=2E If you think it is not w=
orth it, I will leave CMake as it is=2E


-- 
To view, visit https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2410?usp=3Demail
To unsubscribe, or for help w=
riting mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Dem=
ail

Gerrit-MessageType: comment
Gerrit-Project: openvpn
Gerrit-Branch: mas=
ter
Gerrit-Change-Id: I5c2b3d0ff3b9a8bbbfe605b2805b9af178c84d9a
Gerrit-Chan=
ge-Number: 2410
Gerrit-PatchSet: 2
Gerrit-Owner: Aravind O R <aravindor@gma=
il=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit=
-Reviewer: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: Ger=
t Doering <gert@greenie=2Emuc=2Ede>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <=
razvanc@mailbox=2Eorg>
Gerrit-Reviewer: openvpn-devel <openvpn-devel@lists=
=2Esourceforge=2Enet>
Gerrit-Comment-Date: Thu, 10 Dec 2026 05:35:31 +0000
=
Gerrit-HasComments: No
Gerrit-Has-Labels: No

--3FhwEyCr/gQ=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Aravind O R has p=
osted comments on this change by Aravind O R=2E</p><p class=3D"blocks" styl=
e=3D"white-space: pre-wrap; word-wrap: break-word;">A question now that thi=
s is in: do you want the same hardening flags in the CMake build too? It wo=
uld only change the MinGW builds and the unsupported Unix CMake builds, sin=
ce MSVC already has /sdl, /guard:cf and /CETCOMPAT=2E configure leaves MinG=
W alone because -fstack-protector and _FORTIFY_SOURCE can need libssp or a =
recent mingw-w64 runtime there, so for MinGW I would only add what links cl=
eanly, checked the same way as in configure=2E If you think it is not worth=
 it, I will leave CMake as it is=2E</p><p><a href=3D"https://gerrit=2Eopenv=
pn=2Enet/c/openvpn/+/2410?usp=3Demail">View Change</a></p><ul style=3D"list=
-style: none; padding: 0;"></ul><p>To view, visit <a href=3D"https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2410?usp=3Demail">change 2410</a>=2E To unsubs=
cribe, or for help writing mail filters, visit <a href=3D"https://gerrit=2E=
openvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemt=
ype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action"=
 itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D=
"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2410?usp=3Demail"/><meta itempr=
op=3D"name" content=3D"View Change"/></div></div>

<div style=3D"display:no=
ne"> Gerrit-MessageType: comment </div>
<div style=3D"display:none"> Gerrit=
-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master=
 </div>
<div style=3D"display:none"> Gerrit-Change-Id: I5c2b3d0ff3b9a8bbbfe=
605b2805b9af178c84d9a </div>
<div style=3D"display:none"> Gerrit-Change-Num=
ber: 2410 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 2 </div>
<di=
v style=3D"display:none"> Gerrit-Owner: Aravind O R &lt;aravindor@gmail=2Ec=
om&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &l=
t;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit=
-Reviewer: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div st=
yle=3D"display:none"> Gerrit-Reviewer: Gert Doering &lt;gert@greenie=2Emuc=
=2Ede&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan =
Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> =
Gerrit-Reviewer: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&=
gt; </div>
<div style=3D"display:none"> Gerrit-Comment-Date: Thu, 10 Dec 20=
26 05:35:31 +0000 </div>
<div style=3D"display:none"> Gerrit-HasComments: N=
o </div>
<div style=3D"display:none"> Gerrit-Has-Labels: No </div>

</body>=
</html>
--3FhwEyCr/gQ=--


--===============9212815583868672684==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============9212815583868672684==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============9212815583868672684==--

