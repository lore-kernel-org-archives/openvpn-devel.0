Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53A40606A31D
	for <openvpn-devel@archiver.kernel.org>; Tue, 15 Dec 2026 13:53:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Y3DLM/Fz;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=ICei0y5R;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=QtsCTy6q;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=RhthOnOs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=w748bPCmKiqbZBJAjbEL9AewbQxCM35rIQPyaNwz3bw=; b=Y3DLM/FzEKNi8hEdMcYZOr5iSL
	JqlkhVG4cOd/nOkdyXmwj88uoc8I4ZtLXZkezrjD60JpIJ9Zyg0iO8VaZZUWYC1vRPlnLIyjw7HID
	1tj4l4QynpJ2tvqi+YmX2lYkZkN/gKUhfK3L5pRpGtuah1+FMmz8X3F3BP+PNGXaQMok=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xdSy7-000000002VY-3887;
	Tue, 15 Dec 2026 13:53:27 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xdSy6-000000002VS-2pco
 for openvpn-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 13:53:26 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=v8dyXmytbnwWn3GRvxsBPtL6JM+NJuquv/bkHeolNHE=; b=ICei0y5RYm3iEZBFswRYA+CuS6
 NSev1uQMdvqMm/e5UoNS7KF9QfLI+KYCqcfP8JyuUiw4CxpUAG5f27zGKF0KXjBIN0loMVzAkhAnO
 a3w+6gap7JbLt7Gv+v+VQakRsJ8/CfxRSH4mVW4+gPoiJk6iKjPE78b1JfWEN8Eqq/v4=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=v8dyXmytbnwWn3GRvxsBPtL6JM+NJuquv/bkHeolNHE=; b=QtsCTy6qmIHnKSNd8q28/kZqND
 K14DDax9Rk/vYN3cAG29jakQSBOl5fWOM8HbSZ5VAwin8zgJajOtr9rBaBhtiBk3jK/51cSo+1C9I
 FrEEiUdJhTomJNjxk31XaytdzhYeiywiSn7bcPw0o9ahOI07wbHMTaIGyHC8IVZOLko0=;
Received: from mail-wm1-f52.google.com ([209.85.128.52])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xdSy5-000000006Nr-0EdI for openvpn-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 13:53:26 +0000
Received: by mail-wm1-f52.google.com with SMTP id
 5b1f17b1804b1-4bd8154f27bso6529005e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 15 Dec 2026 05:53:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797342798; x=1797947598; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=v8dyXmytbnwWn3GRvxsBPtL6JM+NJuquv/bkHeolNHE=;
 b=RhthOnOsm4cQCkdy/YHgOTBn0viaOFC40VE0NgruD+MSQiJlBd7t9IhDQ6EVV6Zx83
 CdH5Q5GaOuWsRBaOiBp1ffz1+i7GcEpqWfnaHrm1WAyQtuz2VA5Bn8k9GQr6VPegm3zO
 b7UDq4uKoNCM/F0QWxy5IU53TEw4f0HQMXeKH/nM6ddqVYR2ncucG4SxI64b7oT6Sh6d
 GlS8TjpuANhaVkysqfuP3xsoDD6U2ffeeYaxoFCKYFvXKyxpibifwsxQu4MpZUEJd0LG
 ONEd6ivarg70gh94c3/wkiwN1v67CN2vIidmMi57JKoo4ZLchyTWC3TlzvIlL8cAdejz
 yNYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797342798; x=1797947598;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=v8dyXmytbnwWn3GRvxsBPtL6JM+NJuquv/bkHeolNHE=;
 b=oxr5rtvOFd7crkPLcovIwFuzjohGUwrrd/EU6TqS9JlGlrSQtl7Zj5fYFkUAzCPUZi
 ESuibzfDOQTjcQWxTBrqYbfkoNKLzMmpbV77vexLhaIiFKZngkA5BvxNoIJ7BiZUfD+Q
 OP0K52CVpB1biuAYOW9n0KUJbS+1uLRb8qA6HMFwEM8GOO0/SFvRQT1gB7SGYvr7o1Il
 wUtCGvVbsqJBhPAgjwijOymOyWhAdhJXJ6/gdAGyuy/D2Amb3bxcK4yP6L9S9e/VhXiF
 ImQsvp+pcyeDIGwq+IIJZAjtbUX0ekTUVuCeEkPvNC1XDsDnZcH9h29pV8DliSzyasK/
 +uLw==
X-Forwarded-Encrypted: i=1;
 AL+hErHyltiGpCt25vGnHoNtWjFPaQ1do6UDKsBcCFktDGQ+OsnjHeTA5BAPApYk5lxhHZFaL0IOBxp51ndXVMx9@lists.sourceforge.net
X-Gm-Message-State: AB4q+uEttETYUKtVUB4Vjo9AioXtUF18JOpIAYqGdA4eyYscD3ayMtlo
 Mf9Oc18LVRz1j3qqUmfd83rc5eFIzzudKFEsOHsYasLnJsvHnzlV09fPCmfL45nCMjx/qDSov/L
 aEsY6AVHJa1QYy2HZIW51ZGj74ww+e+PxzI7i+GIkRK9rkd3x4joKWRwIrtob7CccL8eFPKs1r9
 eKKLf11A==
X-Gm-Gg: AZFdTZd/N36FuW54AWht42deVuHS+1hmeh31jJrYP1jlHOksw9T8rtL63sYRxXjbKPm
 YKVHZ4j8EAV5cGwE4Z7MGn5dEFCH8hMnmZHJLGRbyKYlJtzoH9l9QDRLvYgoCCBSfbiteZqW5AF
 Tj2QlpzT5ywXyGkbjrMlPsZ36pErOu6FNuuHTcAqAYQkDDZvR8Djqa/652kFJHxmALa9ynYb2HC
 iKj1jwxZHizWeciksteLQEXlyuExXFxp46R5H08f0k55Z1nnOjOAPUqWyxMaBgvuLVoYzKgfedk
 DcHOTqrKdWHPdKebPccF2HOSK+nXqMt9XF5UmdKqk1d82Mh1H7bL0iYrN7WrdmsV0661aqUZ+CE
 DpxelaOek431GSPKKmV3Xa5HAdPF/XqRYPZdPQZx16Zfpt6dGKcvozDaeY537AFXp4GzRX9Ty33
 xjewt8QOTD+C+Jwq0uo7KrbfJ52NajmRVvBH636srdr5H+kqN9eL1dRsziOnYWVgpoRKHyPbQa7
 7PkgFtpWcJel668rd1ENokX1qE6sZa3HkzCGucwRqKRL4dpDJ7/0fNgtD6SYj+BjkNSGKV3cbba
 S086UR20v8+DFsyZZDKK9a7vYm3gUPn37H0IhJV36js29KwH9HviGp/sJililjTlwAc5MIgBO5W
 E+HCVZwt4zm6/0d8e3PB1l1BJ/k8n77Lfda9HFKyp7stTE4vF8TDkK2Pkhhg2WELQ5YukhkgGVQ
 k4L+iWFmvH54Lqrx6vSfT57DwMrUN0gaB/Vk0UYg==
X-Received: by 2002:a05:600c:468a:b0:4bb:efbd:20fb with SMTP id
 5b1f17b1804b1-4bd8c4fbd4fmr39438325e9.32.1797342797403; 
 Tue, 15 Dec 2026 05:53:17 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8bd7dbb6sm53410735e9.1.2026.12.15.05.53.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 05:53:17 -0800 (PST)
X-Google-Original-From: "Lev Stipakov (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 15 Dec 2026 13:53:15 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 33
X-Gerrit-Change-Id: I375a41749060b7d006647bc27002c55436c8a8bb
X-Gerrit-Change-Number: 1748
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/1748?usp=email>
X-Gerrit-Commit: 8315c07d07eae9ca676f83a0ccdffea1f7100ee7
X-Gerrit-Comment-Date: Tue, 15 Dec 2026 13:53:15 +0000
In-Reply-To: <gerrit.1782719911000.I375a41749060b7d006647bc27002c55436c8a8bb@gerrit.openvpn.net>
References: <gerrit.1782719911000.I375a41749060b7d006647bc27002c55436c8a8bb@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzgyNzE5OTExMDAwLkkzNzVhNDE3NDkwNjBiN2QwMDY2NDdiYzI3MDAyYzU1NDM2YzhhOGJiQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <809951870f6c81dc59a6004242faed8d2e460d47-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.0 (+)
X-Headers-End: 1xdSy5-000000006Nr-0EdI
Subject: [Openvpn-devel] [M] Change in openvpn[master]: probe: Measure probe
 RTT and add max-latency-diff to --server-probe
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Lev Stipakov \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: lstipakov@gmail.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, ralf@mandelbit.com
Cc: "Lev Stipakov \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============4838153076194506586=="
X-Spam-Status: No, score=-3.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============4838153076194506586==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="Q9DisColniE="; charset=UTF-8

--Q9DisColniE=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Ralf Lici=2E

Lev Stipa=
kov has posted comments on this change by Lev Stipakov=2E ( https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/1748?usp=3Demail )

Change subject: probe: Mea=
sure probe RTT and add max-latency-diff to --server-probe
=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 33:

(1 comment)
=

File src/openvpn/oob_client=2Ec:

https://gerrit=2Eopenvpn=2Enet/c/openvpn=
/+/1748/comment/e5b3cca2_4ac50897?usp=3Demail :
PS19, Line 274:         res=
ults[i]=2Ertt_ms =3D (ms > 0) ? (unsigned int)ms : 0;
> RFC update: https:/=
/github=2E [=E2=80=A6]
Moot now: each probe is sent once and its RTT is mea=
sured from that send to the reply that echoes its request_id (a fresh rando=
m id per probe), so there is no resend to be ambiguous about=2E



-- 
To v=
iew, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1748?usp=3Demail
To u=
nsubscribe, or for help writing mail filters, visit https://gerrit=2Eopenvp=
n=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-Project: o=
penvpn
Gerrit-Branch: master
Gerrit-Change-Id: I375a41749060b7d006647bc2700=
2c55436c8a8bb
Gerrit-Change-Number: 1748
Gerrit-PatchSet: 33
Gerrit-Owner: =
Lev Stipakov <lstipakov@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-op=
envpn@rfc2549=2Eorg>
Gerrit-Reviewer: Ralf Lici <ralf@mandelbit=2Ecom>
Gerr=
it-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Atten=
tion: Ralf Lici <ralf@mandelbit=2Ecom>
Gerrit-Attention: Arne Schwabe <arne=
-openvpn@rfc2549=2Eorg>
Gerrit-Comment-Date: Tue, 15 Dec 2026 13:53:15 +000=
0
Gerrit-HasComments: Yes
Gerrit-Has-Labels: No
Comment-In-Reply-To: Ralf L=
ici <ralf@mandelbit=2Ecom>
Comment-In-Reply-To: Lev Stipakov <lstipakov@gma=
il=2Ecom>
Comment-In-Reply-To: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>

--Q9DisColniE=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Ralf Lici=2E </p>
<p>Lev Stipakov has p=
osted comments on this change by Lev Stipakov=2E</p><p><a href=3D"https://g=
errit=2Eopenvpn=2Enet/c/openvpn/+/1748?usp=3Demail">View Change</a></p><p>1=
 comment:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D"margi=
n: 0; padding: 0;"><p>File src/openvpn/oob_client=2Ec:</p><ul style=3D"list=
-style: none; padding: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p=
 style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/=
openvpn/+/1748/comment/e5b3cca2_4ac50897?usp=3Demail">Patch Set #19, Line 2=
74:</a> <code style=3D"font-family:monospace,monospace">        results[i]=
=2Ertt_ms =3D (ms &gt; 0) ? (unsigned int)ms : 0;</code></p><p><blockquote =
style=3D"border-left: 1px solid #aaa; margin: 10px 0; padding: 0 10px;">RFC=
 update: https://github=2E [=E2=80=A6]</blockquote></p><p class=3D"blocks" =
style=3D"white-space: pre-wrap; word-wrap: break-word;">Moot now: each prob=
e is sent once and its RTT is measured from that send to the reply that ech=
oes its request_id (a fresh random id per probe), so there is no resend to =
be ambiguous about=2E</p></li></ul></li></ul><p>To view, visit <a href=3D"h=
ttps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1748?usp=3Demail">change 1748</a>=
=2E To unsubscribe, or for help writing mail filters, visit <a href=3D"http=
s://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div it=
emscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itempr=
op=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D=
"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1748?usp=3Demail"/=
><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<div style=
=3D"display:none"> Gerrit-MessageType: comment </div>
<div style=3D"display=
:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-=
Branch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: I375a4=
1749060b7d006647bc27002c55436c8a8bb </div>
<div style=3D"display:none"> Ger=
rit-Change-Number: 1748 </div>
<div style=3D"display:none"> Gerrit-PatchSet=
: 33 </div>
<div style=3D"display:none"> Gerrit-Owner: Lev Stipakov &lt;lst=
ipakov@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer:=
 Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"displ=
ay:none"> Gerrit-Reviewer: Ralf Lici &lt;ralf@mandelbit=2Ecom&gt; </div>
<d=
iv style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=
=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attenti=
on: Ralf Lici &lt;ralf@mandelbit=2Ecom&gt; </div>
<div style=3D"display:non=
e"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div=
>
<div style=3D"display:none"> Gerrit-Comment-Date: Tue, 15 Dec 2026 13:53:=
15 +0000 </div>
<div style=3D"display:none"> Gerrit-HasComments: Yes </div>=

<div style=3D"display:none"> Gerrit-Has-Labels: No </div>
<div style=3D"di=
splay:none"> Comment-In-Reply-To: Ralf Lici &lt;ralf@mandelbit=2Ecom&gt; </=
div>
<div style=3D"display:none"> Comment-In-Reply-To: Lev Stipakov &lt;lst=
ipakov@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Comment-In-Reply=
-To: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>

</body></html>
--Q9DisColniE=--


--===============4838153076194506586==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============4838153076194506586==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============4838153076194506586==--

