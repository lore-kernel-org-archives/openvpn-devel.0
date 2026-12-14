Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4382A606A31D
	for <openvpn-devel@archiver.kernel.org>; Mon, 14 Dec 2026 16:25:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=YuwsG1km;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=R7y2Bn3m;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=gx8AwkhJ;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=NjAkgV74
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=R/KliTODxRzDx3h8pVQfaK6WYJR+t7+370fgdiISa3s=; b=YuwsG1kmStTu5KwtnUl4sKojYq
	BN6b5C4uhfr49OfDLfxpnTD610x25DarEjZuQr00BCbgFKuSlVg7sCzF5ZO/pXsa/Yg7oYtV9Mr3L
	BVWLFY/D/ylfHX+i3r+K4EHwTTByE42aB/3LKUaam/SfoXik7/BVuqUA/C3h84BWQB4s=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xd8s3-000000000fq-43N6;
	Mon, 14 Dec 2026 16:25:51 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xd8s3-000000000fk-01Cy
 for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 16:25:51 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=fLSs19DpWW7MajPGY3kK36UJCMCDfz1QTnVMXapfG8s=; b=R7y2Bn3mZBXhIoDlY1EHZVlHph
 66PlslKSNrF8cQwxlvDEngcFPZwvivfp4y24DJvaZSiwOr6MrxtVYshGJ59jnXEa6tSODA0VCaaKF
 xeIoViyRIYfmq8FSZxagNE/NS474yoWEfE0BviHRDONugkCa3hvsCCbnxukR08RWuA7Y=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=fLSs19DpWW7MajPGY3kK36UJCMCDfz1QTnVMXapfG8s=; b=gx8AwkhJ0fjqVffXkSfed5mNEW
 rDoVPMrx6VeNFQ0lcNeUIr4mORkYbtc86jNzmD+YBn84pMNn4kOcE58UfBowmGdp8pvV2WqwodHuX
 SbHzho6+BQUE5I9Tk+kmZztsR60MNQxYzfv1erbiYHTW8opSWaqjPVC2hjET1X5dcmoQ=;
Received: from mail-wr1-f50.google.com ([209.85.221.50])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xd8s1-000000000nn-2arR for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 16:25:50 +0000
Received: by mail-wr1-f50.google.com with SMTP id
 ffacd0b85a97d-4ac109a8a12so2132550f8f.3
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 14 Dec 2026 08:25:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797265543; x=1797870343; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=fLSs19DpWW7MajPGY3kK36UJCMCDfz1QTnVMXapfG8s=;
 b=NjAkgV74gnVjT+kftA0W/2SxyHcsJzC25POu716xd69yJvA/mstJANKb9MX5QBJh/D
 aOgF1uLMUTiHd8GgRIM3ehEI3cSaRmzoz3rDs3nZCE8jAOTYjAjSPqoaiTw4iat3lUSq
 LaONjSNEj7qtohK/zL3Z71sODUu+/mOp9e2LM6bGPj/Mp/IrFNiGw9RfRzPE0Zp9oCtJ
 E+fUbPol0NafMjNqirD5YGmAx0pNLNFuqviiOXEuXFBNeRUoWg7nKeyPjtVWWmT7Lv+W
 xOYrBDXGDerCnz8g8pcznbvZYtGAn4EdWU5Z5A84dMUTtsUdCFQ/YzoBEMeBexpTuo4s
 W4Lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797265543; x=1797870343;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=fLSs19DpWW7MajPGY3kK36UJCMCDfz1QTnVMXapfG8s=;
 b=neNGpLyVowOdMsmf+1zI9b5JbDrHj0XlkSVBGil5NGp0FgVB2b14jUlxRk5qeVMSL9
 FIbD/4m7wJOBONNvIdpJKgstYtickIz6IGdKkrFQu/eXZAok+LC8g0lheNq+ZhkHyneY
 tnGhPW2EN+OJVazwa8EWNKaJIN2+tVzln9kjTMSq+bAHA7nSzW0Wd+2nNUCdEwdjqOy3
 dFZwWncoupqXE1IN7ZE3c+S2yvWFomd8qdIccAhriz7iK60AytbjJweetkyH0V8+ccEh
 opwK7LWEdwu6A8z7xGXLQC49PYRw/HT9tzfkgInVG29sY1iBgAVLJMV9WDijuCAVaj1v
 m96g==
X-Forwarded-Encrypted: i=1;
 AL+hErEFLAcbAX5pmD3Et6wfycO+Yku3fZq+PMxP4Rxq0/btd8XVIMnXMa2ui07JWV5R5+vJbeCDNZyZW0LD1TkW@lists.sourceforge.net
X-Gm-Message-State: AB4q+uGedun0vf+NGKuxQXn6JDe0unsJ4FLqVpNQcNlrP5JW56OkwY1D
 1qpWZbgp5gEAc63UF9I2oExHnW5orybxuYo68RTWPNqDt1lEBax08zgRjuTVKa99TXvfzEXV+yV
 yTGs/n4NYooOkyXvIiT5pfJbYdEcbtx8+5Tn4D5rWI6yh702DHnA+RyYhHG3ds2/WY/VP
X-Gm-Gg: AZFdTZc0wdmOj3ZutMpWYGmfNnAU4aCXBLFXzMLH27Pwhk7v1pcRO6BQWxM5DQWQE/E
 AOwi749aVTLe3pBcpkyef4qITHHJ4+N3o+7Di3Wm+pJcMPZOsvIAYqFu+yoXLmH1fxdo6Q8xudF
 1+rf7o3+0ACeOUwc70fUGeZwUu/mhEPTiDHo64wTP9++mhbDRMRZx0JZcnKunfmMSBfBWs5+/EQ
 E77GVX46FYMvU+voD/Dib15AwjIk7BNnGucx/55B1+MUI8ns1mAui+YWUvaCoLF4+4S4zFuUOnc
 pyIHpxnC1KWcVxccS7CDzW3o1pUTPRVpKWFu76ZEg58lUSLy5ocCgbR2QMkEK4rNT8c4G+nWkxz
 +am9/n9xqiMB3DA61EBWM+Qew63nq5FIWrWq2nhYxaFTh0DP3hEx+wENMhjCv7FTOagJH7mXmgQ
 H2ksBOQrUaCf7/Uob1YFewC40tjpNMOdom3jqnjpoH3l6Kp2wXp0Kmu3ZoyxgHyOotEZvSzx1P3
 jzEj4XGd+L3nZ6runhvLgdcYKPikv7aehksuQh88u5R68enIg+YxqhdWDJ0SWpEXiScnjwpY0vj
 RCsEhP6RzhNSmxNuDIbEwqsH5Ci2G3Wy85qodoY8PWqk+iQ/Pd8XUEz4529/G99Qa/dHHNqKsmQ
 XuUTNruXKo9elwFAWpMsA8XYDMdfMmUb+18t4s4/SVIFbXKGIpvqBMIrpyKUEqwjdEWc7Ga38M5
 cd95E89M1Ei46MrPxDAZCslVvd+j8ihoLnXc3wNg7y0JA2+4ROryyajxnVhuU=
X-Received: by 2002:a05:6000:4911:b0:493:8c32:94 with SMTP id
 ffacd0b85a97d-4e4e7add347mr13236731f8f.38.1797265542858; 
 Mon, 14 Dec 2026 08:25:42 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e64c6d92a3sm12248944f8f.21.2026.12.14.08.25.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 08:25:42 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 14 Dec 2026 16:25:41 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: I73dc52dcc1196b57d672ff2303380f5ec9215a43
X-Gerrit-Change-Number: 2373
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2373?usp=email>
X-Gerrit-Commit: 1df5e2a50dc1386ec2397e099a5e4ae678cad2fb
X-Gerrit-Comment-Date: Mon, 14 Dec 2026 16:25:41 +0000
In-Reply-To: <gerrit.1796039507000.I73dc52dcc1196b57d672ff2303380f5ec9215a43@gerrit.openvpn.net>
References: <gerrit.1796039507000.I73dc52dcc1196b57d672ff2303380f5ec9215a43@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MDM5NTA3MDAwLkk3M2RjNTJkY2MxMTk2YjU3ZDY3MmZmMjMwMzM4MGY1ZWM5MjE1YTQzQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <c4d2c2333595eb9a3051bf93d80afbe615eeda05-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.0 (+)
X-Headers-End: 1xd8s1-000000000nn-2arR
Subject: [Openvpn-devel] [S] Change in openvpn[master]: openvpnserv: read
 the whole SearchList in HasValidSearchList()
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= via Openvpn-devel
 <openvpn-devel@lists.sourceforge.net>
Reply-To: razvanc@mailbox.org, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, frank@lichtenheld.com,
 heiko@ist.eigentlich.net, gert@greenie.muc.de
Cc: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============0000714240479173454=="
X-Spam-Status: No, score=-3.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============0000714240479173454==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="IC4j3FM9/6M="; charset=UTF-8

--IC4j3FM9/6M=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Frank Lichtenheld, Heik=
o Hund=2E

R=C4=83zvan Cojocaru has posted comments on this change by R=C4=
=83zvan Cojocaru=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2373?usp=
=3Demail )

Change subject: openvpnserv: read the whole SearchList in HasVa=
lidSearchList()
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E


Patch Set 3:

(1 comment)

File src/openvpnserv/interactive=2Ec:

htt=
ps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2373/comment/80e6fd09_d200397c?usp=
=3Demail :
PS3, Line 1306:             if (isalnum((unsigned char)data[i]) =
|| data[i] =3D=3D '-' || data[i] =3D=3D '=2E')
> isalnum argument is "int",=
 isn't it?
Yes, but the value must be `EOF` or representable as `unsigned c=
har`, otherwise behaviour is undefined=2E

`char` is signed here, so a non-=
ASCII byte from `SearchList` would be passed as a negative `int` (`RegGetVa=
lueA()` converts `SearchList` to the ANSI code page)=2E

Windows is weird, =
which is why I usually prefer to avoid it=2E =F0=9F=99=82



-- 
To view, v=
isit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2373?usp=3Demail
To unsubsc=
ribe, or for help writing mail filters, visit https://gerrit=2Eopenvpn=2Ene=
t/settings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-Project: openvpn=

Gerrit-Branch: master
Gerrit-Change-Id: I73dc52dcc1196b57d672ff2303380f5ec=
9215a43
Gerrit-Change-Number: 2373
Gerrit-PatchSet: 3
Gerrit-Owner: R=C4=83=
zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Reviewer: Arne Schwabe <arne-o=
penvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Frank Lichtenheld <frank@lichtenheld=
=2Ecom>
Gerrit-Reviewer: Heiko Hund <heiko@ist=2Eeigentlich=2Enet>
Gerrit-C=
C: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit-CC: openvpn-devel <openvpn=
-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Heiko Hund <heiko@ist=
=2Eeigentlich=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=
=2Eorg>
Gerrit-Attention: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerri=
t-Comment-Date: Mon, 14 Dec 2026 16:25:41 +0000
Gerrit-HasComments: Yes
Ger=
rit-Has-Labels: No
Comment-In-Reply-To: Frank Lichtenheld <frank@lichtenhel=
d=2Ecom>

--IC4j3FM9/6M=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Frank Lichtenheld, Heiko Hund=2E </p>
<=
p>R=C4=83zvan Cojocaru has posted comments on this change by R=C4=83zvan Co=
jocaru=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2373?=
usp=3Demail">View Change</a></p><p>1 comment:</p><ul style=3D"list-style: n=
one; padding: 0;"><li style=3D"margin: 0; padding: 0;"><p>File src/openvpns=
erv/interactive=2Ec:</p><ul style=3D"list-style: none; padding: 0;"><li sty=
le=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a =
href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2373/comment/80e6fd09_d2=
00397c?usp=3Demail">Patch Set #3, Line 1306:</a> <code style=3D"font-family=
:monospace,monospace">            if (isalnum((unsigned char)data[i]) || da=
ta[i] =3D=3D &#39;-&#39; || data[i] =3D=3D &#39;=2E&#39;)</code></p><p><blo=
ckquote style=3D"border-left: 1px solid #aaa; margin: 10px 0; padding: 0 10=
px;">isalnum argument is &quot;int&quot;, isn&#39;t it?</blockquote></p><p =
class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">Ye=
s, but the value must be `EOF` or representable as `unsigned char`, otherwi=
se behaviour is undefined=2E</p><p class=3D"blocks" style=3D"white-space: p=
re-wrap; word-wrap: break-word;">`char` is signed here, so a non-ASCII byte=
 from `SearchList` would be passed as a negative `int` (`RegGetValueA()` co=
nverts `SearchList` to the ANSI code page)=2E</p><p class=3D"blocks" style=
=3D"white-space: pre-wrap; word-wrap: break-word;">Windows is weird, which =
is why I usually prefer to avoid it=2E =F0=9F=99=82</p></li></ul></li></ul>=
<p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/237=
3?usp=3Demail">change 2373</a>=2E To unsubscribe, or for help writing mail =
filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Dema=
il">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/Email=
Message"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg=
/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2373?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Chan=
ge"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: comment=
 </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div st=
yle=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:no=
ne"> Gerrit-Change-Id: I73dc52dcc1196b57d672ff2303380f5ec9215a43 </div>
<di=
v style=3D"display:none"> Gerrit-Change-Number: 2373 </div>
<div style=3D"d=
isplay:none"> Gerrit-PatchSet: 3 </div>
<div style=3D"display:none"> Gerrit=
-Owner: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div styl=
e=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=
=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Frank Licht=
enheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> =
Gerrit-Reviewer: Heiko Hund &lt;heiko@ist=2Eeigentlich=2Enet&gt; </div>
<di=
v style=3D"display:none"> Gerrit-CC: Gert Doering &lt;gert@greenie=2Emuc=2E=
de&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;ope=
nvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"=
> Gerrit-Attention: Heiko Hund &lt;heiko@ist=2Eeigentlich=2Enet&gt; </div>
=
<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvp=
n@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: F=
rank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"displ=
ay:none"> Gerrit-Comment-Date: Mon, 14 Dec 2026 16:25:41 +0000 </div>
<div =
style=3D"display:none"> Gerrit-HasComments: Yes </div>
<div style=3D"displa=
y:none"> Gerrit-Has-Labels: No </div>
<div style=3D"display:none"> Comment-=
In-Reply-To: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>

</bo=
dy></html>
--IC4j3FM9/6M=--


--===============0000714240479173454==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============0000714240479173454==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============0000714240479173454==--

