Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C595606A324
	for <openvpn-devel@archiver.kernel.org>; Tue, 15 Dec 2026 13:17:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=C7tzfg9o;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=J6M/OF/K;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=RB1JzaEG;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=djaAHFVZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=wy4Je8bJJPfsiFXlOuAlrAIG1UBAzAHENG6d+RxA5ZQ=; b=C7tzfg9o6osuQUOYRvhhxKrcIf
	RJLtK1g1o4zCisl0yDEytAE5y9FxBlc1zkI90StY2tqppz68IJKe+5R7TLAnTPVxAhPMVl+fjlzEv
	53uA7LMf5Ukiz/kxVLcw9jKY/s/alTSF78twUMQ2e4MjWv+Aka+0K6Y5UDrB93Zke5Bs=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xdSPM-000000004cs-3QzM;
	Tue, 15 Dec 2026 13:17:32 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xdSPL-000000004cm-1Yw8
 for openvpn-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 13:17:31 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=TrJ/kxH+ZfiPfROOcwe1T2f8TUDBj10ifhn0K1FHaII=; b=J6M/OF/K08LIqNEF4nRuZvlnCG
 U1v5PUyIU19rwdidkUY8tACgiu0DeHa4DwxljweTIHeyJ8w+2PnaP5PA1BrBR3rwv1dNsmjDKblFl
 0qnnVqG3faCT79dcMLWyXAJyqSrnhy7XwwmUYwlsIRHiZkllcctyueta4cL76AG+rlmI=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=TrJ/kxH+ZfiPfROOcwe1T2f8TUDBj10ifhn0K1FHaII=; b=RB1JzaEGKtnlG0szvJ/1NrRrJg
 p8bEZIZumTC+SodC6bCfhUVdFF1G875Sm4SQIvuQrUmg9UAhZ3cRtx+D8tBkVIglX+1C7wGAd+PwQ
 A68MkqbhvwgVYevOOnKuyMGujRi6yUeOZRMJUXecLWKRajH1wZ+3YhL29mNe3d1NB3Zw=;
Received: from mail-wm1-f42.google.com ([209.85.128.42])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xdSPJ-000000002Uu-0zsK for openvpn-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 13:17:31 +0000
Received: by mail-wm1-f42.google.com with SMTP id
 5b1f17b1804b1-4bd85564de9so6045625e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 15 Dec 2026 05:17:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797340643; x=1797945443; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=TrJ/kxH+ZfiPfROOcwe1T2f8TUDBj10ifhn0K1FHaII=;
 b=djaAHFVZWPFt6gv8we5t1oO8/nJGdV4ywW/ge503aWPPmdSX+WHnucytGU7Df1AYyH
 wqjRnGI5J4iwld1m76wq9aTsdtjfDmJEKlI1F/Thkq/80FLaAJD09AL8qMou0PgD6BtE
 ysgRWT0XVFEYBEA3kf+0nhIO0W9fFUUHQGCvCp6LKEw9XUkipIvCMBDi26TLHQlAZ7eR
 CJTRh3xgvMYWQqYTm4gSTHXSPxOrgNF5INjs77YEm16DQi2NyRd0wPUc+jdYo47eqsDX
 DeyxYc92hqNVZ56/y9kQGTL53qVT5sXHRnX+JhPhkmDhTIbAh5QumhqMzZukouVyVnKK
 1W7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797340643; x=1797945443;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=TrJ/kxH+ZfiPfROOcwe1T2f8TUDBj10ifhn0K1FHaII=;
 b=C99nzNrj8ICuI2izqVsabkL0/fBgDNjJEJ0Rop3/PUFbTSj9zXDDJP/tyZPNlvSg9+
 hICdJzDrsvrLdrBKaNd88+EUEFguWUmOYkYFvMBiRD1bVDxiM5lM0cgX8r9aUCKbvGg5
 xAvGcVD3XPjSMrFuasmvNcyYuWWdcHsKuUEJk+aRYJswyJX+3ECQ5pZrchwqhK5rE/mp
 HwH1fsvBX7+6aCIn0s370imYSTSjG2HeZ+9ENKfWbamjRclIrjj3rlAn4Fg/5VZWl5UY
 DJkFuqMc97sLaxufygJ0BsldFMSuocNztZwhf6yh4H2tgX/pWvPs0IZi3JeF7lWXsYMw
 fM1g==
X-Forwarded-Encrypted: i=1;
 AL+hErEtRCzA8Qxra36CcF17Zy0dNNUIaVJvKba5pcwm1TeIFzApPySIiKbzYGh9NkP1hXWZDDYJr4WwgqnzWR96@lists.sourceforge.net
X-Gm-Message-State: AB4q+uHkHSqDYCDMGFBOD6ZeKFrkVnqFnEcFnR64MDosCArf5U3bB8cz
 pg8ceEFXMNflunyU0z2w7vwO4LI8X4nK0NFoRB/WzZ2iArl0Vc565YmQnf94hze4NTLDgSErs8S
 FT72OffDkrI2QrhXPScOLvgSwYvl0FWo5k6HMqFB3BasT+AhTSp2qWgOO6a0IxBxn6wNcjs8X7q
 HiH3TejA==
X-Gm-Gg: AZFdTZdmu9+x4GoM5yP81CDJzorDTjlecHTGkDYcJ4syJaV1tFrdi5KnDlRcaWCyuwl
 VpNvkYd+fMLSPZGZrcw1rH5oysWvp1uvR65mSc5qjFov9nsNgbscPdgqmyFO/8d8/1Rba07kJ84
 PPKi3QxaCDTlfC9/vrdrOODvU5gxD7VPvwm4AI43AYU9joIt4/pu1+SoWEOkVH2EV6hHbe0Ufrp
 bMrPkQEaZZjPP7HIzpdE8LOrE6KeP4c2h0frcmcnfo820daNO2iEA1Njm6s8MAnXIb0xKT3obJ3
 g5QebtoZ62DbxGP0pv9HthJIkzJ/gbrF8BlizAWR84Mb6A352m+KKRsslFKVcfluEVV0p6Fnqfz
 1mAGbAywHa0Alyc8oYoJsp4QaNq7cvsf3OY/0fZ8HgszEYtePPbp6whXo/87VIKGhzPCRVjmubI
 Fc317WWYDvgvg92pjZ9BY50Ivd8zKU1j21fYSEEfiKlzb9wdvAkhEnApbzAZEgQoyGGHWCTBPu4
 LpQxRYZWjMk8u0Sv/jESXg6kscBmruqryxiFiooO9+ZqjgLGTkD5A9HMJA74ejSBiS3pliyQiit
 WSg9/gBKY91dDbjReI0nUhj/7eGaYbjymvoOudmU47xnH38LMhJ8qOFCboObhLHKYMka7ilwOXy
 QkFepHqxwGUWzec+xBl/7YdF+mk9fuTHQMRAbs2LZZkAq2JhjfSu15giPHltsqokAtmKcmvtBCY
 nythcCoNTgf0JqYo10G32EqNpLgG058R0jp9Sr1A==
X-Received: by 2002:a05:600c:34c7:b0:4bd:812a:58f with SMTP id
 5b1f17b1804b1-4bd8c100c91mr38123415e9.4.1797340642238; 
 Tue, 15 Dec 2026 05:17:22 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd88439372sm61133285e9.1.2026.12.15.05.17.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 05:17:21 -0800 (PST)
X-Google-Original-From: "Frank Lichtenheld (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 15 Dec 2026 13:17:20 +0000
To: Aravind O R <aravindor@gmail.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: Ibd7347fbff1c491a78a4c7c78b57b47095e484f3
X-Gerrit-Change-Number: 2426
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2426?usp=email>
X-Gerrit-Commit: dee505899ce1f7f9e4ccba20b8c32ea530a71602
X-Gerrit-Comment-Date: Tue, 15 Dec 2026 13:17:20 +0000
In-Reply-To: <gerrit.1797242933000.Ibd7347fbff1c491a78a4c7c78b57b47095e484f3@gerrit.openvpn.net>
References: <gerrit.1797242933000.Ibd7347fbff1c491a78a4c7c78b57b47095e484f3@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3MjQyOTMzMDAwLkliZDczNDdmYmZmMWM0OTFhNzhhNGM3Yzc4YjU3YjQ3MDk1ZTQ4NGYzQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <8fe37273aea2faba0f6f6184711dd3d7bf6f2617-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xdSPJ-000000002Uu-0zsK
Subject: [Openvpn-devel] [M] Change in openvpn[master]: CMake: add compiler
 and linker hardening flags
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
Reply-To: frank@lichtenheld.com, aravindor@gmail.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, gert@greenie.muc.de
Cc: "Frank Lichtenheld \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============4036087099297110728=="
X-Spam-Status: No, score=-4.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============4036087099297110728==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="v6KrWDJ+Xns="; charset=UTF-8

--v6KrWDJ+Xns=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Aravind O R, Arne Schwabe=2E

Frank L=
ichtenheld has posted comments on this change by Aravind O R=2E ( https://g=
errit=2Eopenvpn=2Enet/c/openvpn/+/2426?usp=3Demail )

Change subject: CMake=
: add compiler and linker hardening flags
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 2: Code-Review+2


-- 
To view, vis=
it https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2426?usp=3Demail
To unsubscri=
be, or for help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/=
settings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-Project: openvpn
G=
errit-Branch: master
Gerrit-Change-Id: Ibd7347fbff1c491a78a4c7c78b57b47095e=
484f3
Gerrit-Change-Number: 2426
Gerrit-PatchSet: 2
Gerrit-Owner: Aravind O=
 R <aravindor@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2=
549=2Eorg>
Gerrit-Reviewer: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Ger=
rit-CC: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit-CC: openvpn-devel <op=
envpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Aravind O R <aravi=
ndor@gmail=2Ecom>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eor=
g>
Gerrit-Comment-Date: Tue, 15 Dec 2026 13:17:20 +0000
Gerrit-HasComments:=
 No
Gerrit-Has-Labels: Yes

--v6KrWDJ+Xns=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Aravind O R, Arne Schwabe=2E </p>
<p>Frank Lichtenhel=
d has posted comments on this change by Aravind O R=2E</p><p>Patch set 2:<s=
pan style=3D"border-radius: 3px; display: inline-block; margin: 0 2px; padd=
ing: 4px;background-color: #d4ffd4;">Code-Review +2</span></p><p><a href=3D=
"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2426?usp=3Demail">View Change</=
a></p><ul style=3D"list-style: none; padding: 0;"></ul><p>To view, visit <a=
 href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2426?usp=3Demail">chang=
e 2426</a>=2E To unsubscribe, or for help writing mail filters, visit <a hr=
ef=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E<=
/p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemsc=
ope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link i=
temprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2426?usp=
=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<=
div style=3D"display:none"> Gerrit-MessageType: comment </div>
<div style=
=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:non=
e"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change=
-Id: Ibd7347fbff1c491a78a4c7c78b57b47095e484f3 </div>
<div style=3D"display=
:none"> Gerrit-Change-Number: 2426 </div>
<div style=3D"display:none"> Gerr=
it-PatchSet: 2 </div>
<div style=3D"display:none"> Gerrit-Owner: Aravind O =
R &lt;aravindor@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-=
Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=
=3D"display:none"> Gerrit-Reviewer: Frank Lichtenheld &lt;frank@lichtenheld=
=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-CC: Gert Doering &lt;=
gert@greenie=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"> Gerrit-CC: =
openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div s=
tyle=3D"display:none"> Gerrit-Attention: Aravind O R &lt;aravindor@gmail=2E=
com&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe =
&lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerr=
it-Comment-Date: Tue, 15 Dec 2026 13:17:20 +0000 </div>
<div style=3D"displ=
ay:none"> Gerrit-HasComments: No </div>
<div style=3D"display:none"> Gerrit=
-Has-Labels: Yes </div>

</body></html>
--v6KrWDJ+Xns=--


--===============4036087099297110728==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============4036087099297110728==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============4036087099297110728==--

