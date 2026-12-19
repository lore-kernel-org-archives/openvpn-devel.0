Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EBD9606A32F
	for <openvpn-devel@archiver.kernel.org>; Sat, 19 Dec 2026 21:34:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=SUlZ+1aZ;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Ex5T06iY;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=CandhnHa;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=Yq83Pw7j
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=RwB72EpaHQyCspGjqr470Sru5Hcg/oJrSiFpfswCuMQ=; b=SUlZ+1aZntMmrK/HnPWNODo6Ad
	Oz/2s6xZ2ogrTR02cH/TZ8vKCGRZ9ZSvL8FV8Y+1w1mNxc1/ItAEy9Xy6uBlwHA+8yo3wnHdjyVWP
	D0OvfOJGBcKtYrxXWi8UtEn2Lb5RD2Hdc/VnLyWBR++h7c+JX2zbH/joMxKFwdA285ik=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xf23z-000000005tL-0b9C;
	Sat, 19 Dec 2026 21:33:59 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xf23u-000000005sn-1cOy
 for openvpn-devel@lists.sourceforge.net;
 Sat, 19 Dec 2026 21:33:54 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=tEji6ePvPI77p06zF+6b8ArPZWUP9hnR2bQKXtiPoG8=; b=Ex5T06iYyZu8mh0neUiv/D4Z6Q
 ItcgclosurhidI44nUf/X2SRZIIcpijHxUGu5ezXA5YjVYHkHMI1I84pVCxeiEKGfLKRnsr2r2YNO
 +gRX1j50LQJ3upflWAdsP9fyzzjl8ClPmSo6pnclaTuk/Qniz63of20yX2UZoyQpuiVw=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=tEji6ePvPI77p06zF+6b8ArPZWUP9hnR2bQKXtiPoG8=; b=CandhnHaIJ2lY789xiaXKAN1WX
 nDw5+ltqJdSjWBmGex+uDx/6HFzADU+JAI1w2H80wFr5w/urhszKTYtMoPAGhaMFuXIRMv1BkEjOg
 V+M99uFqpIPJMbwt+/3bnWx3LtgMEQSpAfowz7LE9EtNUsFpn79jueD2Z00PET+Mmibk=;
Received: from mail-wm1-f49.google.com ([209.85.128.49])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xf23t-000000007oM-267u for openvpn-devel@lists.sourceforge.net;
 Sat, 19 Dec 2026 21:33:54 +0000
Received: by mail-wm1-f49.google.com with SMTP id
 5b1f17b1804b1-4bd8d604435so26335425e9.3
 for <openvpn-devel@lists.sourceforge.net>;
 Sat, 19 Dec 2026 13:33:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797716027; x=1798320827; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=tEji6ePvPI77p06zF+6b8ArPZWUP9hnR2bQKXtiPoG8=;
 b=Yq83Pw7jOnkTLphcpKQUFbrebbPeJeUn1mGdMd9fW4qXEKLcaSYr6gGDN6xfk79Zd5
 SLtU245+Dxa3IY7Bg4mmWShenQ4SHM4S5im5p2TK6LtP3EODPRwtV/O0Q4LcWKQ334c8
 0Xunir8rvgedO8eUWfJjuLO+m+shw20Ha5J+wXuxVcjxI5d4P3gsvtxkgugzheVXv/wY
 8YWVndApPEscY15/bpVF9sgjVgK1BnRSO1+MNYjR9GX/TLHfO/RxVccdQvavci9WB8NM
 B7XKoW/xcfAAQrix7URMDQTUuilo44HwaMKOFpQsi8W0/XOCYOhp7zGuNezlo9hnUNKk
 fMuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797716027; x=1798320827;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=tEji6ePvPI77p06zF+6b8ArPZWUP9hnR2bQKXtiPoG8=;
 b=M2s7I4/ZgrDBl3VcficYyCaSIEPzbOxLO+Rln8loaY883Q4/79Hvx0l5k/1/c0tRTB
 i0uXUNGY4wNm+26ZXVrrHw2giOlMLnaRcrD8V8dzGHsO/Q03O18P82dMpn5jGTgsAmZX
 t1BEgdek5npDYpWezQfdfhFWcgzzMLVS+JJtwh4y7B7LMaxbvANB1BBlzeL2YeRsfsFG
 gE88QvJra+WTPczCFWPvmOywP5OTcT5BAuKRGqeFzJs2hd3gNXJiLCLSdMmi+d6BBei5
 9HUhGVkGnoCQoJW4HFDoG3hctCmHJVqOt43WNp1+wTJd8shX9HwZj4RtU26WPx4BwBRX
 31gg==
X-Forwarded-Encrypted: i=1;
 AL+hErHg6OWTYo264boURdY4EX3MBL/rVZZMAkN+Q+S9id1DAvy3Bjewpjy1rODWmG0gg9TOvWxxPfvrQqPQbhvj@lists.sourceforge.net
X-Gm-Message-State: AB4q+uFtRet45odpFZIczxPUZS3cD7sYvQYBvUoHs6RzNBR5JA43Nwmb
 5ovIl3Mw4YL7AVagsP1fvhRDngO+//kClU2CYuqsRchnAgjqQPMYvxv5xtu41v4fwFBqBmiE+5J
 sENnrCDmwa5MaR1MfR47sdCKAT7L+BKpIBbmh7FpgrTPvsNOXKlq9DuHhtlGSHh3ykgHW
X-Gm-Gg: AZFdTZeMEGMyCAKiUEJGC+qtganvQEjV0rQCvfvA8BIKAFNmS7YNC9SFcPZEtTe8RnV
 H5K7IfZUw3wTILeLEr1WniZxdxFN74rljVo0kMCZXgn4vsqN0HcS0sW6fiSyI8AkcFcKnP09/xh
 a0t4ddR4HUIsE8lJH0eAsXvZgwFfotbnafAC7SenXyg/vVQp51y5O8tVTezy4e+JPeMv320p+fu
 z1vqcGD2hNo/h4B7h7LHmjeeTXYlhzfHEu5xZncWagRGZWMBmL0X4qE/P/7rU2VZkW53Et8ygFD
 3XrIt0BQDZU+nfggFa33TzwQVPT4pjj/CTRJpYwAymElO9EBJ4MOs4QK9e8QNc9Aghk+rTIdcN5
 GCvZOMKVTNx+jKXquFsfbughcDTXJt5MSjqzQtyZDKHWzuJmE0L6WVs9TT7dEPldAXQGs4HA95V
 773w9KzAZl7TDHQNZtgTrwVTWDhAGF7BRuQZs8L5DxAf0aJxMGZB5GJ4GS4EHeDans2p0TfsKwI
 /pZkimD8m2hyLuDca8Ef4q6xsl6X2exCpvIsJI+OyeCSkpDNzL+M6S/dJYmSIS/tDUZH4iR/mfN
 JW3O2jLmp+L3b/yybgA7kYmwpKH1rHr11GO75dIVgkARWejV2eecWpV1V6Hj+pIXkLwyQe1hDsX
 6hTVAvOMpGYn3RlYyTqImdbuvcb/enwlF4JBmP7o0Fyg0HHZxkO0zKT+v8H7aOy6oDU/2lraf/s
 TUQagVtwW1j4xhrpU3Zyt9/CcH/ckAzh7AHPW3qA==
X-Received: by 2002:a05:600c:3111:b0:4bd:a39f:2316 with SMTP id
 5b1f17b1804b1-4bdb25528famr50350135e9.12.1797716026742; 
 Sat, 19 Dec 2026 13:33:46 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb7f9889fsm14314655e9.1.2026.12.19.13.33.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 13:33:46 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sat, 19 Dec 2026 21:33:45 +0000
To: Hansaem Wi <hansaemw@gmail.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: I69b33fb29ea91fa010430de3ae357608fc780ac1
X-Gerrit-Change-Number: 2448
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2448?usp=email>
X-Gerrit-Commit: 12c104bae3f3f507b8e647566eb1535db4aa9f3c
X-Gerrit-Comment-Date: Sat, 19 Dec 2026 21:33:45 +0000
In-Reply-To: <gerrit.1797643608000.I69b33fb29ea91fa010430de3ae357608fc780ac1@gerrit.openvpn.net>
References: <gerrit.1797643608000.I69b33fb29ea91fa010430de3ae357608fc780ac1@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3NjQzNjA4MDAwLkk2OWIzM2ZiMjllYTkxZmEwMTA0MzBkZTNhZTM1NzYwOGZjNzgwYWMxQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <ce6eb5dfeac5abe2097886582c04f2257130e155-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xf23t-000000007oM-267u
Subject: [Openvpn-devel] [S] Change in openvpn[master]: Keep credential,
 key and config file contents out of stdio buffers
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Gert Doering \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: gert@greenie.muc.de, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net, hansaemw@gmail.com
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============4950922290696032507=="
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============4950922290696032507==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="3k3GROdbEF4="; charset=UTF-8

--3k3GROdbEF4=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Hansaem Wi=2E

Gert Doe=
ring has posted comments on this change by Hansaem Wi=2E ( https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2448?usp=3Demail )

Change subject: Keep crede=
ntial, key and config file contents out of stdio buffers
=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 3: Build-Request+1

=

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2448?usp=3De=
mail
To unsubscribe, or for help writing mail filters, visit https://gerrit=
=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-P=
roject: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I69b33fb29ea91fa010=
430de3ae357608fc780ac1
Gerrit-Change-Number: 2448
Gerrit-PatchSet: 3
Gerrit=
-Owner: Hansaem Wi <hansaemw@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwabe <ar=
ne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Gert Doering <gert@greenie=2Emuc=
=2Ede>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit=
-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attenti=
on: Hansaem Wi <hansaemw@gmail=2Ecom>
Gerrit-Attention: Arne Schwabe <arne-=
openvpn@rfc2549=2Eorg>
Gerrit-Comment-Date: Sat, 19 Dec 2026 21:33:45 +0000=

Gerrit-HasComments: No
Gerrit-Has-Labels: Yes

--3k3GROdbEF4=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Hansaem Wi=2E </p>
<p>Gert Doering has =
posted comments on this change by Hansaem Wi=2E</p><p>Patch set 3:<span sty=
le=3D"border-radius: 3px; display: inline-block; margin: 0 2px; padding: 4p=
x;background-color: #d4ffd4;">Build-Request +1</span></p><p><a href=3D"http=
s://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2448?usp=3Demail">View Change</a></p=
><ul style=3D"list-style: none; padding: 0;"></ul><p>To view, visit <a href=
=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2448?usp=3Demail">change 244=
8</a>=2E To unsubscribe, or for help writing mail filters, visit <a href=3D=
"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><d=
iv itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope i=
temprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itempr=
op=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2448?usp=3Dem=
ail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<div s=
tyle=3D"display:none"> Gerrit-MessageType: comment </div>
<div style=3D"dis=
play:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Ger=
rit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: I6=
9b33fb29ea91fa010430de3ae357608fc780ac1 </div>
<div style=3D"display:none">=
 Gerrit-Change-Number: 2448 </div>
<div style=3D"display:none"> Gerrit-Patc=
hSet: 3 </div>
<div style=3D"display:none"> Gerrit-Owner: Hansaem Wi &lt;ha=
nsaemw@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer:=
 Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"displ=
ay:none"> Gerrit-Reviewer: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </d=
iv>
<div style=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt;=
razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: op=
envpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div sty=
le=3D"display:none"> Gerrit-Attention: Hansaem Wi &lt;hansaemw@gmail=2Ecom&=
gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;=
arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-C=
omment-Date: Sat, 19 Dec 2026 21:33:45 +0000 </div>
<div style=3D"display:n=
one"> Gerrit-HasComments: No </div>
<div style=3D"display:none"> Gerrit-Has=
-Labels: Yes </div>

</body></html>
--3k3GROdbEF4=--


--===============4950922290696032507==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============4950922290696032507==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============4950922290696032507==--

