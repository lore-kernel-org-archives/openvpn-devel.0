Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 766FB606A31A
	for <openvpn-devel@archiver.kernel.org>; Wed, 23 Dec 2026 02:49:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=ebeudjfC;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=iOKgyuMN;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=DDhGJTqI;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=PvcZYBrQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=UhjnlVp/ydgP3OHIMVbapbRIkZkm3o1Cbmc7L/TyByg=; b=ebeudjfCXwI45Yq25KCmg17VJh
	7SgSispcADFtGiVyeLVLI/DJxFzw3C4Bfy+0ULMxhzqEclxD+IrOb0KbsGVlaFHePf1ejR/Unoedy
	qd0W7pKFrjFSl5Jt+jkOO3uI9bYRpJ/2Jof67iZ6+5HrbTeii7pYKkKSyK8D9MJXrYiU=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xgCQL-000000002n8-3TZo;
	Wed, 23 Dec 2026 02:49:53 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xgCQK-000000002n1-1ylN
 for openvpn-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 02:49:52 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=o8kA3q7pluUKeiq0yu43RD7Im+RRYQeDdRZzrMMmlwE=; b=iOKgyuMNZFZQy6tpUsXPbQjbsk
 sAOH7byIx0dapqrJMNnvDSAR8635gnmc8RV8gDMl1DZB0Ft+979nqpSDEYlWtwL9qaXojoifZJcNz
 8WLHY2m7tzhJiFw2nXNjMdTefytPq2SH7RK5tr/7wpNPYpMtNviIgagaiJRce41qmWps=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=o8kA3q7pluUKeiq0yu43RD7Im+RRYQeDdRZzrMMmlwE=; b=DDhGJTqI6cR1i/MQX9fcEQJRIN
 0/6n7sSx4Sim+I108sN2ku1yVuG51o8i83Ghxgvoy+AKoy3xp96JwfEgVXu0sl0kUsG8pVdRk3BP3
 v7PCLDhS6o0fY28l7EBojuyngtsfCTG6DOdRgxhEu/2LyTaqZ8tw3r5854Et58nbqEH0=;
Received: from mail-wm1-f52.google.com ([209.85.128.52])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xgCQJ-000000007Qx-3oi6 for openvpn-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 02:49:52 +0000
Received: by mail-wm1-f52.google.com with SMTP id
 5b1f17b1804b1-4bdc46187d0so9626295e9.3
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 22 Dec 2026 18:49:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797994185; x=1798598985; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=o8kA3q7pluUKeiq0yu43RD7Im+RRYQeDdRZzrMMmlwE=;
 b=PvcZYBrQe9JlesGCecdI0VsbF0YPQlyVzfCzRBJXbtf5IR424mxbEWk56yMsb1euwA
 32p1DXtZaiKjuQSknLj/9RtP0sXY+7O/YH0+PgUBAx+fEhSSs27TLuDYEugVisFcQTyt
 QRaMmAd53BWizYzXJiyloOt+7yJAQrfQp+prVQMO48Swqq4Y4PQiQ9b6l88IbMscfIlf
 UA82zE6EIdFBeddOb6kEXgg1fCG1MjmYPW1mZNwBLVYgPCZmdhV5ZN1vwLKUuk2ZgFmV
 QGnH29qWmYLuFoExC/UjbI63Xqsadwtq0rxEWJgxkP/umBExNkm988CbWt+KGytkn7Q6
 ZJAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797994185; x=1798598985;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=o8kA3q7pluUKeiq0yu43RD7Im+RRYQeDdRZzrMMmlwE=;
 b=aJB/noXtCgOl6iKoZCTu/vJc/i5tepwnvzj+e9ojzmy4Ss78oV6RVIYwVSCnj9BGLC
 k9OHJc8jbFMzeh2moJyxWmDDZP0F4vUglYrLSb1kLPLJI2j2Uj2H574bOFLhnIPhWYwI
 YIWaEbsXNh8pkVd1cErs0FmgxmWhW1EqZQcbwqPV2tyEAymQPMYIZqwx1k0vcM+Ra7Lf
 bbHaDiHw77vrX3YnegLndTa1B+6UBImVpbWxY+ntRtrO/JBMskAe+teoJkas9BFDmsAm
 MQEQD1naQgHfJt9yxY59H95TeSD0oAoK3IZbta65Jdl2IFUQpyi+vHMwiCt6K7+xNic6
 HU6g==
X-Gm-Message-State: AB4q+uGkjt71kMT0E7rWd7FjJ3Rdq4HESDH/ZokFFcO2iWcAfhiq1zlc
 ukR98irBtvljlrBhQxOqwEYsEqVzMO55/6dpQ2KMMSzcKAhOi2KSpjS7yQszEeR4bIsmc6L5/ww
 WOh9/4l9HvIIm0iSDgf0lTdRwsYmSdnazTu/3uGoZ+HBTI3BaievJzupjAzRDQKnonigFyWKq+f
 ETlhvR4g==
X-Gm-Gg: AZFdTZfS6KUndq96RUtM8BHdX5zAHvTlnBLdEOHVjWV61pgMSKeiPcQgPja/3f76Ods
 fkIchZHqwsZ8BYzO9nH2863t67ZOXlqbtOnNBCL2iLDtayyngGry8MNrSC2B5oul795271btiDf
 ehX3m0MuR0VJDATRwxqY1mh5s7vTBbRXJkaZyFZCFWKN/TulWUJvIegKL9AmxHuRKR+M3s4XHlx
 Cm+a0kU2VHmh6iAJ1l947O1NAz6UA1X+qhzhRF2KsS0ai6E37KE/SBFeEoKGmLCOpyz3Yj/+KZy
 BzWRO4G+FSAFGPnsfWl3JuBL52HTlq7HgIcHvEej17a9HE0YQddGjpDceZHXpEHosD6tkaOxHZF
 hettbWLdg3+54Mz/v7vb2BqGCLS4F48jzz8hbwILpAL8r2t17ILAFq5lOgmE/ebKughfio3gn2X
 TOdMNqP1mng5hG56tccy3j+/d6GGYk857wiRWea8nrGExuTdSuNWJkZg3jZX+pL8FoQV2dzL6CM
 36KSDXrWOwvunox+IBj/X3tkC3UskZYkD9FxsbuzK0ccetQudbTsiG4+lOvLLiCtfKHCWn6RrxG
 YvEzoth66Ov0yDocJ8oIbPEgBJViR4nU3lNfYhj2+yCIguP3iV23hMR7oTxpC5Umnctzj12j6WV
 2ZisPMcqriNrJwddJGS6EEPBxosJ03UmdagweEOcbC6ArU15m73PfuMEuRLvCEq85/trLAtmA27
 n7m/wIpqV5b2GJ+wfZ4Oz3JUtUWDOfmgRaijQN+g==
X-Received: by 2002:a05:600c:1d02:b0:4bd:d20f:7991 with SMTP id
 5b1f17b1804b1-4bdd20f7c8dmr63408705e9.2.1797994185229; 
 Tue, 22 Dec 2026 18:49:45 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdcebd9c2csm80183195e9.2.2026.12.22.18.49.44
 for <openvpn-devel@lists.sourceforge.net>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 18:49:44 -0800 (PST)
X-Google-Original-From: "Arne Schwabe (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 23 Dec 2026 02:49:44 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: Ib37dba4526202605a40122695ef0a652598d9970
X-Gerrit-Change-Number: 2469
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2469?usp=email>
X-Gerrit-Commit: 8bcd9b8694cc17a9e85a6a660a4c6fd04ded411e
X-Gerrit-Comment-Date: Wed, 23 Dec 2026 02:49:44 +0000
In-Reply-To: <gerrit.1797984005000.Ib37dba4526202605a40122695ef0a652598d9970@gerrit.openvpn.net>
References: <gerrit.1797984005000.Ib37dba4526202605a40122695ef0a652598d9970@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3OTg0MDA1MDAwLkliMzdkYmE0NTI2MjAyNjA1YTQwMTIyNjk1ZWYwYTY1MjU5OGQ5OTcwQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <6b600ba54b8ccda2c5de57838053ede2b9446d65-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.0 (+)
X-Headers-End: 1xgCQJ-000000007Qx-3oi6
Subject: [Openvpn-devel] [L] Change in openvpn[master]: Reduce binary and
 Flash size by moving hot-expanded inline helpers ou...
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
Reply-To: arne-openvpn@rfc2549.org, openvpn-devel@lists.sourceforge.net
Cc: "Arne Schwabe \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============0252804910304074353=="
X-Spam-Status: No, score=-3.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============0252804910304074353==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="UmB73ngEFoo="; charset=UTF-8

--UmB73ngEFoo=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Herman Semenoff=2E

Arne Schwabe has =
posted comments on this change by Herman Semenoff=2E ( https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2469?usp=3Demail )

Change subject: Reduce binary an=
d Flash size by moving hot-expanded inline helpers out-of-line
=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 1: Code-Review=
-1

(1 comment)

Patchset:

PS1: 
Should compiler options like -Os be used =
for something like that? Breaking inline of the most commonly used function=
s in our source code sounds like pretty big deoptimisation of the code=2E

=


-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2469?usp=3D=
email
To unsubscribe, or for help writing mail filters, visit https://gerri=
t=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-=
Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Ib37dba4526202605a=
40122695ef0a652598d9970
Gerrit-Change-Number: 2469
Gerrit-PatchSet: 1
Gerri=
t-Owner: Herman Semenoff
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc254=
9=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>=

Gerrit-Attention: Herman Semenoff
Gerrit-Comment-Date: Wed, 23 Dec 2026 02=
:49:44 +0000
Gerrit-HasComments: Yes
Gerrit-Has-Labels: Yes

--UmB73ngEFoo=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Herman Semenoff=2E </p>
<p>Arne Schwabe has posted co=
mments on this change by Herman Semenoff=2E</p><p>Patch set 1:<span style=
=3D"border-radius: 3px; display: inline-block; margin: 0 2px; padding: 4px;=
background-color: #ffd4d4;">Code-Review -1</span></p><p><a href=3D"https://=
gerrit=2Eopenvpn=2Enet/c/openvpn/+/2469?usp=3Demail">View Change</a></p><p>=
1 comment:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D"marg=
in: 0; padding: 0;"><p>Patchset:</p><ul style=3D"list-style: none; padding:=
 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-botto=
m: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2469?tab=3Dc=
omments&amp;usp=3Demail">Patch Set #1:</a> </p><p class=3D"blocks" style=3D=
"white-space: pre-wrap; word-wrap: break-word;">Should compiler options lik=
e -Os be used for something like that? Breaking inline of the most commonly=
 used functions in our source code sounds like pretty big deoptimisation of=
 the code=2E</p></li></ul></li></ul><p>To view, visit <a href=3D"https://ge=
rrit=2Eopenvpn=2Enet/c/openvpn/+/2469?usp=3Demail">change 2469</a>=2E To un=
subscribe, or for help writing mail filters, visit <a href=3D"https://gerri=
t=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope i=
temtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"act=
ion" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" hre=
f=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2469?usp=3Demail"/><meta it=
emprop=3D"name" content=3D"View Change"/></div></div>

<div style=3D"displa=
y:none"> Gerrit-MessageType: comment </div>
<div style=3D"display:none"> Ge=
rrit-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: ma=
ster </div>
<div style=3D"display:none"> Gerrit-Change-Id: Ib37dba452620260=
5a40122695ef0a652598d9970 </div>
<div style=3D"display:none"> Gerrit-Change=
-Number: 2469 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 1 </div>=

<div style=3D"display:none"> Gerrit-Owner: Herman Semenoff </div>
<div sty=
le=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=
=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt=
;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:n=
one"> Gerrit-Attention: Herman Semenoff </div>
<div style=3D"display:none">=
 Gerrit-Comment-Date: Wed, 23 Dec 2026 02:49:44 +0000 </div>
<div style=3D"=
display:none"> Gerrit-HasComments: Yes </div>
<div style=3D"display:none"> =
Gerrit-Has-Labels: Yes </div>

</body></html>
--UmB73ngEFoo=--


--===============0252804910304074353==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============0252804910304074353==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============0252804910304074353==--

