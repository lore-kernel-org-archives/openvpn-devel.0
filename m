Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB11A606A33B
	for <openvpn-devel@archiver.kernel.org>; Mon, 14 Dec 2026 16:58:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=LlOqw0B/;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=CLg0rvgJ;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=jOHUkYmz;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=VriOkseK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=NVjuPCL0+UAZdfXZklKop2sviuwOVKIZuVO+2t7aZ8k=; b=LlOqw0B/idNiXUbZA7vR95lZtZ
	EvLDWUH8tykbNaB3wiDkZmbvlqZ6MMIowAl5xIbEAa2b/YJqPJOEW6gm5GLhawmd7Zvmxt/Hw72c0
	CSb669xY83E525VmgXiPhYo2fTfUazhqUOTXGAmXyet8yK1/KlAsSV17NcKGadaiMssM=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xd9NC-000000006hO-1G4t;
	Mon, 14 Dec 2026 16:58:02 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xd9NB-000000006hB-3QOx
 for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 16:58:01 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=9kCbw4kAAuZNjN6PzA1h18Ud9bIohlQaCaF/95ofMsA=; b=CLg0rvgJ88zTfkwLgE/PbXZ1OQ
 mbPoeSyisX6H0RDkHuf/+U5VbNtxeHfr5YyKjhOeisF1m/g/TecP834b4YkQrNdl0aZ5UZNmAolQE
 djF8pSp839wPHgChu+wKbodGDs67YVfDfJ4nxG78Qna6Cr73+RCTdsON8ODDfQ0WIUko=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=9kCbw4kAAuZNjN6PzA1h18Ud9bIohlQaCaF/95ofMsA=; b=jOHUkYmz3zZ9RXzao5/pIQCrML
 7bRDbDJE/1SbS3aoRKT5mnAdLyZU2nv6VMfMerWbm5tyYB1stICC26WoJwIU2FVAUpai8oDLyB9k7
 o0uI0+xXr1hhNTDk2U4SZHQCI1m4cdmrH7a6CQIOw47hAIx77wgWcO9gsSOxuSES7k/A=;
Received: from mail-wm1-f42.google.com ([209.85.128.42])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xd9N9-000000006Ts-3ce8 for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 16:58:01 +0000
Received: by mail-wm1-f42.google.com with SMTP id
 5b1f17b1804b1-4bc254f61cdso32941975e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 14 Dec 2026 08:57:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797267473; x=1797872273; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=9kCbw4kAAuZNjN6PzA1h18Ud9bIohlQaCaF/95ofMsA=;
 b=VriOkseKCquY1XxzjBUi/O6CQXGfPYkIxyNMc67tfGvcolc+KgsWGSinFpw+adGeg7
 RjkYh9hVS+dzw12GON2jO36ybA9i4W9nF5zp8T6QTJ71o8a1i+Kt8BgjZeP2ZkXWoPar
 DAgbbS2ByTANd7SOlpVO2mJW+cLxtHENbdvnfxq38kI+eFo9TWyfPvmr40KgIies/+AT
 PrzGnmNKiOtpJz26lCWcJrASdnnjR8WwS5qJOwp6tPZfZA04/mGQLdxV0tIpl/1wG1/Q
 /RPZ9d2+alaB1UEAh+rGCTOTBDG7eWCSJo/sfX5/3vN4HYwqLu1EQbPhpQ8eMK7RIFSQ
 BoAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797267473; x=1797872273;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=9kCbw4kAAuZNjN6PzA1h18Ud9bIohlQaCaF/95ofMsA=;
 b=kAQli8KKNt/VP+D6g1Cd5fRiz2GOoK+UAEu9sSFQJTpPlWKOfLQYT8lpgaoViH21yu
 JULfO8croEgmkEDSrQdphw4LpLH3M5tueAXYaIp8TLwIaksGpF/AupsqJGyNWXmYKByb
 3cov5KmflLPe1qc+EWYsB4SeXE50EFhUehdw+xKCIEdUj5bLvPYjFAiyGX2XPcL3WykH
 uDg/ypwnquAU7j4iklP6SUYK2r2wHd68WZhQZfIAWqCwtDQ3nPNZga9cRyspZUlk53fC
 KNa//sLcAbU9doVaEb5FqtmLeogFisycjsB50dDoP26e4dI9esfAhYnfAYXkMqpl3zMH
 BO0A==
X-Forwarded-Encrypted: i=1;
 AL+hErGzgKfOFjYC/z+zBtTZ0F0ENNNctebDqsCYE6jyYUWDk7Th3zdkWh3Y8Jnm6apx7sxCpWxvfIQ1Lff3uPFJ@lists.sourceforge.net
X-Gm-Message-State: APuU4Z9/OG1HSC8VI9BihDH/wba/K3eyjvlNgqRd2D44v1aOBWhVdpaK
 xAj9S9iwKH+2Aruzp0SP+dM1Py9FAgjgZcYyDUBpKGHK/2krGt20a/MOorDo+Ab/AcxmISrw5rs
 vUPEdnjTLz+eXXN8wVrhm6FL3r63KPGid6FkENzdNxTKv/hZGbGgVXnupYTGPTsQvwMUL
X-Gm-Gg: AZFdTZex+XoK9GVn3xcjl5MzjllpwXiR0P/enLhGO9U6ivapqy/BZI5NZXW6YFaL0Mz
 nCPsFxLiIYqOqrqoq59xkOXD7g8WJvpY9prffc/hEha4ElWNeyRakfRMunToXiR4Xpgy9uHZ/Aq
 M6psQY+iUIsoQnD8Z/3ImQ/+Zd+2LKIKyeE0vObZfpytFXon/NfqA51EuFiQjtnopFd1Oi7gbp1
 m6dTmPz3T2RtzyR9CLGjGlMxksnZSPS3wc9FfRHq62xScKwOdcmuHZxcY4CR+uknQ7BEhUAH0Q9
 4AdNiqE2XHKCocaxqX9Dd6i0HS34u3v4XwXz86/011pY6kATpXXl6ejD0+NlyxEhYXcyyxQ7CCj
 c4R/gY3XQ1/6SSd41+xwnalKbc7Ju5iU3n5Jt7Rkw3xG1+tUE35b2P0NPbNL7DupOXEKcASuD6l
 /s/7V8x+7DOisOWTh5ggEM9ogC6Ex1G1zQBvNfWrd6knU/Snv2qd60wPT8XhJhBHA5CkXZTgM/b
 dTGxbyR1BKdK2V8LEDvti48KvRk3fs97AVWPE3trhA1b2OnUfs9d4j/dCHfZkHXdY4Exk9//vOc
 wSIYp1mwKSeEMJAzs9QxxWotmT0nnd5LXKXV5VGe7j2L9aGZqvVAurL9eFNfmxt6/SQ0XZ2JbOg
 q0nzXcxmBYfGOEZIh46NzGwqWrT7z2jn2/drFK0HmRvqlND6PefnifZCKTKxTuxnJKnGmnCyq1p
 DAgh06+nipR/jjvTUJWTDOcW95qYAzNZd/RlewTw==
X-Received: by 2002:a05:600c:524c:b0:4bc:2f11:a0a1 with SMTP id
 5b1f17b1804b1-4bc34d44d31mr143611965e9.10.1797267473112; 
 Mon, 14 Dec 2026 08:57:53 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc28aef2adsm175714255e9.4.2026.12.14.08.57.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 08:57:52 -0800 (PST)
X-Google-Original-From: "Frank Lichtenheld (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 14 Dec 2026 16:57:51 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I5b552e6bd00db911163f7a82a798271ff4bb94ee
X-Gerrit-Change-Number: 2402
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2402?usp=email>
X-Gerrit-Commit: 9115d05d13b5df86b006adf329ff09f62202bd2a
X-Gerrit-Comment-Date: Mon, 14 Dec 2026 16:57:51 +0000
In-Reply-To: <gerrit.1796289145000.I5b552e6bd00db911163f7a82a798271ff4bb94ee@gerrit.openvpn.net>
References: <gerrit.1796289145000.I5b552e6bd00db911163f7a82a798271ff4bb94ee@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2Mjg5MTQ1MDAwLkk1YjU1MmU2YmQwMGRiOTExMTYzZjdhODJhNzk4MjcxZmY0YmI5NGVlQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <a83ae9919a3dd36bc086f5a69474c5e002228593-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xd9N9-000000006Ts-3ce8
Subject: [Openvpn-devel] [S] Change in openvpn[master]: socket: use an IPv4
 data socket for SOCKS over UDP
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
Reply-To: frank@lichtenheld.com, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Frank Lichtenheld \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============1280149095010389609=="
X-Spam-Status: No, score=-4.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1280149095010389609==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="/p/vFw5qkXA="; charset=UTF-8

--/p/vFw5qkXA=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, R=C4=83zvan Cojocaru=2E=


Frank Lichtenheld has posted comments on this change by R=C4=83zvan Cojoc=
aru=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2402?usp=3Demail )

Cha=
nge subject: socket: use an IPv4 data socket for SOCKS over UDP
=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 1: Code-Rev=
iew-1

(2 comments)

Patchset:

PS1: 
Can you explain a bit more in detail =
what case exactly is broken? In the t_client tests we already have an socks=
 proxy reachable over IPv6, what combination of config options would be req=
uired to test the failure?


Commit Message:

https://gerrit=2Eopenvpn=2Ene=
t/c/openvpn/+/2402/comment/0541eeb9_f027b07e?usp=3Demail :
PS1, Line 9: SOC=
KS over UDP only handles IPv4: the relay address and the server
"UDP over S=
OCKS"?



-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/240=
2?usp=3Demail
To unsubscribe, or for help writing mail filters, visit https=
://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment=

Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I5b552e6bd=
00db911163f7a82a798271ff4bb94ee
Gerrit-Change-Number: 2402
Gerrit-PatchSet:=
 1
Gerrit-Owner: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Review=
er: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Frank Lichte=
nheld <frank@lichtenheld=2Ecom>
Gerrit-CC: openvpn-devel <openvpn-devel@lis=
ts=2Esourceforge=2Enet>
Gerrit-Attention: R=C4=83zvan Cojocaru <razvanc@mai=
lbox=2Eorg>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Ger=
rit-Comment-Date: Mon, 14 Dec 2026 16:57:51 +0000
Gerrit-HasComments: Yes
G=
errit-Has-Labels: Yes

--/p/vFw5qkXA=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, R=C4=83zvan Cojocaru=2E </p>
<p>Frank L=
ichtenheld has posted comments on this change by R=C4=83zvan Cojocaru=2E</p=
><p>Patch set 1:<span style=3D"border-radius: 3px; display: inline-block; m=
argin: 0 2px; padding: 4px;background-color: #ffd4d4;">Code-Review -1</span=
></p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2402?usp=3Dem=
ail">View Change</a></p><p>2 comments:</p><ul style=3D"list-style: none; pa=
dding: 0;"><li style=3D"margin: 0; padding: 0;"><p>Patchset:</p><ul style=
=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; padding: 0 0 0 1=
6px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2402?tab=3Dcomments&amp;usp=3Demail">Patch Set #1:</a> <=
/p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-wor=
d;">Can you explain a bit more in detail what case exactly is broken? In th=
e t_client tests we already have an socks proxy reachable over IPv6, what c=
ombination of config options would be required to test the failure?</p></li=
></ul></li><li style=3D"margin: 0; padding: 0;"><p>Commit Message:</p><ul s=
tyle=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; padding: 0 0=
 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopen=
vpn=2Enet/c/openvpn/+/2402/comment/0541eeb9_f027b07e?usp=3Demail">Patch Set=
 #1, Line 9:</a> <code style=3D"font-family:monospace,monospace">SOCKS over=
 UDP only handles IPv4: the relay address and the server</code></p><p class=
=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">&quot;U=
DP over SOCKS&quot;?</p></li></ul></li></ul><p>To view, visit <a href=3D"ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2402?usp=3Demail">change 2402</a>=
=2E To unsubscribe, or for help writing mail filters, visit <a href=3D"http=
s://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div it=
emscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itempr=
op=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D=
"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2402?usp=3Demail"/=
><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<div style=
=3D"display:none"> Gerrit-MessageType: comment </div>
<div style=3D"display=
:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-=
Branch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: I5b552=
e6bd00db911163f7a82a798271ff4bb94ee </div>
<div style=3D"display:none"> Ger=
rit-Change-Number: 2402 </div>
<div style=3D"display:none"> Gerrit-PatchSet=
: 1 </div>
<div style=3D"display:none"> Gerrit-Owner: R=C4=83zvan Cojocaru =
&lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Re=
viewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=
=3D"display:none"> Gerrit-Reviewer: Frank Lichtenheld &lt;frank@lichtenheld=
=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt=
;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:n=
one"> Gerrit-Attention: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; =
</div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne=
-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Comme=
nt-Date: Mon, 14 Dec 2026 16:57:51 +0000 </div>
<div style=3D"display:none"=
> Gerrit-HasComments: Yes </div>
<div style=3D"display:none"> Gerrit-Has-La=
bels: Yes </div>

</body></html>
--/p/vFw5qkXA=--


--===============1280149095010389609==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============1280149095010389609==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============1280149095010389609==--

