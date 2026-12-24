Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E25B606A31F
	for <openvpn-devel@archiver.kernel.org>; Thu, 24 Dec 2026 18:11:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=jcUyFAd4;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=PY0BpKro;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=lXYJKu7g;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=RuuBMIAA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=rO/tM9J4hNjP33PLHKnFbdDQwpJiI14iU01lUtQuKt8=; b=jcUyFAd4K8kYHvYQtBpw/rdstU
	zj9Hgey0oFGB4x/z01AsDLAdGktPD6fV3s5L1h/Aqou2LYd09Mq/fwYL5P3geku9xwBYwBG8J1G3h
	I+NLv7dpNHPXEqRk4OgbEi9xV9YSBW9A6kNcoqSDalDYJCmFJTusTqhOqAlgqiqPLX+Q=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xgnI9-0000000044p-3Vzr;
	Thu, 24 Dec 2026 18:11:53 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xgnI8-0000000044j-1RRU
 for openvpn-devel@lists.sourceforge.net;
 Thu, 24 Dec 2026 18:11:52 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=8QhAT2tkFkQYDkQuXaPjyLsV9idhAz9pScfDvozrpFU=; b=PY0BpKroBbpnLoxTgL9q9sBTpd
 hgUM8c6LilNcdAu+hqYLACDEEIO1NI4UB5Mc2DjQ9adEPx3LvHDtMOODlRVX+kUm0mWEPCfBbsyxF
 JcM5kUm2WN6Kxfu88vpr3AjnuUPopHZjdMyuJAPfa8IPDEVR+ZXu90kJzTPSM+nH/ucU=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=8QhAT2tkFkQYDkQuXaPjyLsV9idhAz9pScfDvozrpFU=; b=lXYJKu7gLkaSeFue4LekU/xQvc
 nUidkNXTxe/b0+p5dFrFOUf4pRmOgvcypvEh2yK2gv98ClpxYabrWQ5OMO7h2aNsNPkh9gmT1nNll
 PkI8bl9eVQAotAxc1SQ0j2OgcqTRJxM+ooDGvV1a43LHSvWVQFJoYxOo0ZLKjFZhiIq0=;
Received: from mail-wm1-f54.google.com ([209.85.128.54])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xgnI7-0000000009t-2uH4 for openvpn-devel@lists.sourceforge.net;
 Thu, 24 Dec 2026 18:11:52 +0000
Received: by mail-wm1-f54.google.com with SMTP id
 5b1f17b1804b1-4bd8494ac86so27798295e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Thu, 24 Dec 2026 10:11:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798135905; x=1798740705; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=8QhAT2tkFkQYDkQuXaPjyLsV9idhAz9pScfDvozrpFU=;
 b=RuuBMIAAyS4e85V2740EjtW/CGGSPD4CD11HvdLL9aTGU4q7Y08RILjNQxCjTmE8DC
 jkKLgFRkZhg+uTuOzZbLoCl5smj5eks/84jE1yymsHgXGlVGWIWO1xzK62vyx4K7rfJ1
 XNIIIPavZgh+IoA6RJ53KmKueur29hTVSo8JMycdzEP6w68UydT8sqNHUnsZuOI5d+XY
 7PrOynW08T6k6dUpf48woCEGq/ENRzQPt7jQD9l/N/nzKCYbRhLogSWbd7sXci3DSz4f
 fo/X6x1KVVGwAdpBvT8bAA+wplX0KF1WDiE3W/ODmf5GKvzSj5FaX1cGxaYBeQMc7nHm
 lwAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798135905; x=1798740705;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=8QhAT2tkFkQYDkQuXaPjyLsV9idhAz9pScfDvozrpFU=;
 b=aNLzLiNsDbMI2A1ujP7HMN8UGd9/Ao2dZ3bxnx6zN9Xe9WQu6MDGSxRozdgaQRphBO
 JzjJOV89fxawlBVyn3JbURqTUVdV1bZpblDDrYO0XdGMOzuGGyjavugdSE/wcOLxwIBE
 WS/7GI82gwfx0z4TxE99Tv7MnFziGvKPY2SrYP739tD8qRopzQTmp7i+p8lXZdWoYBqu
 jlu28w9aJbfaG96iePU/x+doSHOUJAyG+Bx3CUFxlMRA0o0BinME2EcUSDjo2XVw4SHG
 bWrD5YlHX46XFhkTIYRA5CwigExIn7maii26GMMU2DGh8OJK5r9G1LkapYzx5J22zGbe
 1WMA==
X-Forwarded-Encrypted: i=1;
 AL+hErHidDwzK/Sl+cfXVbaDvHYjirSWJp3QeSyStRqlWtsKeheQWTvKbx8NVLze54mi/u5ESx63CszPYZ5mYvSJ@lists.sourceforge.net
X-Gm-Message-State: AB4q+uE+0WASevB872QTr8FEJGWhB/Kg/Yz6wLDSpsWxKav/Ix3kLuYL
 y6U80sHlEgOsqBJeORvJETpiOqht38kZb3ctBm2smI6GvP+mSXMdgsWuRnVyStco/wpoubWfUKu
 8GgZmGYrOZxPPbpZ/k0wk0Ft4OaM8RjuojUC35+U57N6fiTGbnfLVGJga2VMR6Oao61u8DJIRxu
 ma6+6sGw==
X-Gm-Gg: AZFdTZfyZi9HODgqgm7+6TYBmrQs0OQkDrRXsomHzvWEanSdyFraWFGTicP8S6SM3uz
 vQ02wam5sKJ8LPqWOCGaawNk7hftcdzb0Mw7uiFmQKcJAT8nkdw02vWRaMd9QI97MqqK7E786xm
 Q1UfpHJfbuqugRQAkM9ub1Nxrie6gpxon+TrZGitG2o1vz1Ke1FKfFQTn72NDMA9fBIhrKmXkRc
 AAE7JWQwy3VJcigPmu6MIbXxw8FaiUju2fzbubmpH/4mOInvNRNH2uwMWMPqHEbNSVRJ9JfTbNc
 ugnjTb8u5RKaSX+5Bi09tura1AmVIw6cu0bvz3D/7FMG+eDa0Gt7Kp/R1GKUTz4FWqaXPtIiy5Q
 TpLyM4MDJuY/HPZnrC8IsQEgHvCJ36/LzO2uWx6SxBZN/i2lPuYoES+gqvi5RcnCWWFl/X1OxFz
 D956dG9rQk3l0OcR7H2bO9UaRjqU03Uy/Ehcy/FT4nRuViZxvcfxHt0tfTfySFz9LB6QZzy36BK
 0TUH9RS1DCg4LJcqCNpBcYDX/nI7IdjwHhix8lUlaYPDEXP47G42Rjen7KfUaa/7ShJRnDF64FA
 UKxvur/Jy8grJJLcZMMhvJHeZ0ghZ5sBuY3vAw7c8TmzHPzVuuZxjfq0sA76SpZoj+Q7CAaqlKk
 68rHpj7VQH9/CpTiwG5Z+c2jebSUjz9o8PtVSsz459cfv2nCX82J/YQsQ24S5Ybl97bhJTkNiIb
 hYktue+u2lfPOyuork+0Tfl8Ge0OeA9HPDrwyCGw==
X-Received: by 2002:a05:600c:4e90:b0:4bd:84ee:f6d4 with SMTP id
 5b1f17b1804b1-4bdcf8b5cbemr167421975e9.16.1798135904875; 
 Thu, 24 Dec 2026 10:11:44 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae4f74adsm441855075e9.14.2026.12.24.10.11.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 10:11:44 -0800 (PST)
X-Google-Original-From: "Marek Zarychta (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Thu, 24 Dec 2026 18:11:44 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: deleteVote
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I28d8c43c6c343df6778236e7285826f033f103c2
X-Gerrit-Change-Number: 2474
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2474?usp=email>
X-Gerrit-Commit: 894808282cc802c0ee81b23b0e05be7d5f662ec8
In-Reply-To: <gerrit.1798135342000.I28d8c43c6c343df6778236e7285826f033f103c2@gerrit.openvpn.net>
References: <gerrit.1798135342000.I28d8c43c6c343df6778236e7285826f033f103c2@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4MTM1MzQyMDAwLkkyOGQ4YzQzYzZjMzQzZGY2Nzc4MjM2ZTcyODU4MjZmMDMzZjEwM2MyQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <89a0bf380e6d1aa70e6c54cf489e82783b432c5c-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.0 (+)
X-Headers-End: 1xgnI7-0000000009t-2uH4
Subject: [Openvpn-devel] [S] Change in openvpn[master]: Add --ifconfig-table
 option
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Marek Zarychta \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: arne-openvpn@rfc2549.org, openvpn-devel@lists.sourceforge.net,
 gert@greenie.muc.de
Cc: "Marek Zarychta \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============2142435936065801678=="
X-Spam-Status: No, score=-3.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2142435936065801678==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="f/StNKRGtaA="; charset=UTF-8

--f/StNKRGtaA=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Gert Doering=2E

Marek =
Zarychta has removed a vote from this change=2E ( https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2474?usp=3Demail )


Change subject: Add --ifconfig-tabl=
e option
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Rem=
oved Code-Review+2 by Marek Zarychta (1000081)
-- 
To view, visit https://g=
errit=2Eopenvpn=2Enet/c/openvpn/+/2474?usp=3Demail
To unsubscribe, or for h=
elp writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=
=3Demail

Gerrit-MessageType: deleteVote
Gerrit-Project: openvpn
Gerrit-Bra=
nch: master
Gerrit-Change-Id: I28d8c43c6c343df6778236e7285826f033f103c2
Ger=
rit-Change-Number: 2474
Gerrit-PatchSet: 2
Gerrit-Owner: Marek Zarychta
Ger=
rit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Ge=
rt Doering <gert@greenie=2Emuc=2Ede>
Gerrit-Reviewer: Marek Zarychta
Gerrit=
-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attenti=
on: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Attention: Gert Doerin=
g <gert@greenie=2Emuc=2Ede>

--f/StNKRGtaA=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Gert Doering=2E </p>
<p>Marek Zarychta =
<strong>removed a vote</strong> from this change=2E</p><p><a href=3D"https:=
//gerrit=2Eopenvpn=2Enet/c/openvpn/+/2474?usp=3Demail">View Change</a></p><=
div style=3D"white-space:pre-wrap">Removed Code-Review+2 by Marek Zarychta =
(1000081)</div><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2474?usp=3Demail">change 2474</a>=2E To unsubscribe, or for hel=
p writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/set=
tings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://sch=
ema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http=
://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2474?usp=3Demail"/><meta itemprop=3D"name" con=
tent=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-Mes=
sageType: deleteVote </div>
<div style=3D"display:none"> Gerrit-Project: op=
envpn </div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div=
 style=3D"display:none"> Gerrit-Change-Id: I28d8c43c6c343df6778236e7285826f=
033f103c2 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2474 </=
div>
<div style=3D"display:none"> Gerrit-PatchSet: 2 </div>
<div style=3D"d=
isplay:none"> Gerrit-Owner: Marek Zarychta </div>
<div style=3D"display:non=
e"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>=

<div style=3D"display:none"> Gerrit-Reviewer: Gert Doering &lt;gert@greeni=
e=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Marek=
 Zarychta </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;=
openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:no=
ne"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </di=
v>
<div style=3D"display:none"> Gerrit-Attention: Gert Doering &lt;gert@gre=
enie=2Emuc=2Ede&gt; </div>

</body></html>
--f/StNKRGtaA=--


--===============2142435936065801678==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============2142435936065801678==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============2142435936065801678==--

