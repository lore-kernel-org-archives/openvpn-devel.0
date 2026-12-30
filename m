Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FF85606A31F
	for <openvpn-devel@archiver.kernel.org>; Wed, 30 Dec 2026 12:32:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Wk/O0nj3;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=YE+FH1mZ;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=lQVZVoFD;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=EG/U5gry
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=SFh3EzUAyVbdiV7CVSwpmNY7ADNGFuUPYlTbpUppFXw=; b=Wk/O0nj36aorzT6YflYacVuvbT
	WSPNzuzj1mk44CgA6G1IwGichNfMD6bOGzrf+wEwv7VTcpvSoG+eteG0Njb3akN4QAoub5ehb3QnG
	/0QFgKcK8zTYEMaJJ2wK9jbzKnNEP2sfF6ESbg5XfrS8QT1prL6PlVXmOusGG/23pQIA=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xisr8-000000007jy-1FU0;
	Wed, 30 Dec 2026 12:32:38 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xisr7-000000007j6-1aYo
 for openvpn-devel@lists.sourceforge.net;
 Wed, 30 Dec 2026 12:32:37 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=wbme5312KlDia6o/FIVpk8usKz+fMzOrkTsRdV/f71c=; b=YE+FH1mZYujMPz2bOIweAQM/7K
 m4dTpEoevlY4pzlHezdq+Vf0SB0mwj9I0jlBppFUbAFiuBfE/qmWUn3Gy48sPR+gye5RfPJTdVtea
 /XwcGG3BuugtmRZIPzqBGTDSo9dFKe145GBygmneORRFqOukxWpUJaCsYopn11TKIh30=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=wbme5312KlDia6o/FIVpk8usKz+fMzOrkTsRdV/f71c=; b=lQVZVoFDxvAnqS9IANz47xRf4V
 zcY1QmJaaNCzYXzHea90tx4bvXanMwWs99WnmJDTaV3eylU2BknxxYo+Li/UBhcAoBeR/oryS2eLD
 lqSbutBpx0oYB4t66Kho9QqqwfZmmY1NPYMPyaLVeRYeHxt7frvlnX1qpm5HilqgfMYA=;
Received: from mail-wr1-f53.google.com ([209.85.221.53])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xisqq-000000001VJ-0F7C for openvpn-devel@lists.sourceforge.net;
 Wed, 30 Dec 2026 12:32:22 +0000
Received: by mail-wr1-f53.google.com with SMTP id
 ffacd0b85a97d-4f16f23042fso1460708f8f.0
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 30 Dec 2026 04:32:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798633933; x=1799238733; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=wbme5312KlDia6o/FIVpk8usKz+fMzOrkTsRdV/f71c=;
 b=EG/U5gry2SV6DBy1IlLXQmvnsc0zaWQRCCD4q3CoCvUlJbGwDpmLAhcgps+mR07TSE
 TJO8I+L8I3kc0jtiVvjq/zodPbyTVVr2DEIt8LLkvNMx2aYmVwEindCsxm7HRf6eXwNI
 Y4T1WDz205m0l0++pmPU7NheodZoJ8f6DGIagcOmiLV8Y3L0kD22XpwUI9mvzcWD3xax
 R5hKJHl0vQZwTe72HdLjYOolnoRmPJqxL2/NSpqzZj8tvVn80iokJHlGZIxPg9KNlHjF
 aXGNaLJ25+7khV94um51lDZyEFTp8bGjiFCV60XxWTLOTP3HKnwRvsOgE7Q0pvJQZm/z
 UMQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798633933; x=1799238733;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=wbme5312KlDia6o/FIVpk8usKz+fMzOrkTsRdV/f71c=;
 b=H/c4M2uveESp6v4druU8RFOySViUj5U8sg3WYIk4VsYfoEwfOmDdShWfts01CTHPF7
 sui8GPz9OvG0V0l3v6ag8fsTVaTjr+JG9ehi1EyAWFKIyM+Gw5t2Bus4k4OsTyS8/q75
 uP/sR1PC4WGeFAF/HXEUdrjOIbLsiFQco4WZEXfGJAmxURYIjXC9xCcfRFb3Bn2ttQFl
 6RhXFmofc/i063+Gi7Dtkf3O5Vl1sBdSIvEokVXglLoJjxGc7cDcN+xjLGQ6b+hzhTY9
 UXezOlzQH1poKPf9u3IcEIWIFi3IlaJRf6xsLY+ccVG6ar43vSy7ADblqeZAaCQ/QbHg
 SO0A==
X-Forwarded-Encrypted: i=1;
 AL+hErGVVkQRGEHGaHeW3kEeQ+IpGaiEZ+3vtInTR/ha6JHRBIvNRAGkkTaQ+yvGIdae7SVfsXhTtF109EQbXh75@lists.sourceforge.net
X-Gm-Message-State: AB4q+uHYXRFSTAPCNWnUBze7OoovDkCRqCY0vLNHD0q70+AQlV2wRtGu
 uWd7dpJsDGRqYlr+FRoZFuZL5LabAPVS8W8WQQ68byEnl4vRp3iomB8g61xnLWdMjINtbo+Pbng
 ekyYfWA90lN4LpNgAUFGU1dhu0wd9Yd0VisFpVBFiQe4PTRgRAhV1j4ZUZk6ogYhACrFVR9Mudo
 VwMCL3xA==
X-Gm-Gg: AZFdTZeFABRrczSOxq9TucXR6uaxSvTWYSl68o3FpumFIQVym4qzQhPGCBdt9sBAs8m
 eqv2QNkDl/He+Jar8sqsRdzZPUOj9yh5LNpy+AHv/TKJ34aoNTCRJOgGRwZhP53CVMwdybQrhQX
 J6BL/Zh1MLNmHeE0f+Kd72lM9GViTFRjKArqdMtOnjgZvPGcz9KtSaB0p/5StBhjtZB55krfCiL
 QmwqE6H6qFR7Oz2OdxFWtkz3T38ypHy+4QrgnAXjXoahdGW+YjG4q3iNmGDgMUjhmQNuX1yqPIb
 u6oq8dCZduhzkrmtEz7doo4sK4ivIkMMhRV//7tI8p8TTNv21DSO1idQD91wnnVKyL3LGrmBelf
 ahkD1tz7kShSrcpGEcQPCKSuQrYAmFS4LUMFFGiln5eeC1J3fLf2v/uZDSsZKh8krbKcLtjq4xJ
 qkjLQ+Yx07/HeMxI02aeerBhcdqs2ih5Wu5hoQO7oZ05vrRPGJVCjFg0zjawde3q8VRTUNYEYXg
 SxBik3A+nuehQX1+aC5vpWD4/TCOHIZq9MNpDbGA7dRNprvsRoZGnUaPLNaemSE8VJc3NEg149r
 bcC2BQB/RhJu5JnzfLo+xHD7PQvk+Z3nZPuf8QV80ynQxwWCV1kWdCgQefgWvhOTBdovkMsqWsH
 YKgfxv7nSbv/JlIHGkQ5gpB/jHoiAD+xdSk4Yk/8kJc8wScuFR4TkrP/lKZFQIM+DazpfFkNXnu
 DYBrJbViNGB6ROoJi3vqn7moiUXgYtib4p7Gk7eQ==
X-Received: by 2002:a05:600c:a00e:b0:4bd:98d7:bc3e with SMTP id
 5b1f17b1804b1-4bdcf8b222bmr443227385e9.24.1798633933244; 
 Wed, 30 Dec 2026 04:32:13 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae4edd25sm840858765e9.11.2026.12.30.04.32.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 04:32:12 -0800 (PST)
X-Google-Original-From: "Samuel Tanase (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 30 Dec 2026 12:32:12 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I3d91074a1f6ce03d6081020f441a785ca2fab3c9
X-Gerrit-Change-Number: 2506
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2506?usp=email>
X-Gerrit-Commit: 186d9386fa718c6734177b074a814ee95a9232b1
X-Gerrit-Comment-Date: Wed, 30 Dec 2026 12:32:12 +0000
In-Reply-To: <gerrit.1798583978000.I3d91074a1f6ce03d6081020f441a785ca2fab3c9@gerrit.openvpn.net>
References: <gerrit.1798583978000.I3d91074a1f6ce03d6081020f441a785ca2fab3c9@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4NTgzOTc4MDAwLkkzZDkxMDc0YTFmNmNlMDNkNjA4MTAyMGY0NDFhNzg1Y2EyZmFiM2M5QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <8c2522725deea232158847dd83e262f6e10e866f-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.3 (+)
X-Headers-End: 1xisqq-000000001VJ-0F7C
Subject: [Openvpn-devel] [M] Change in openvpn[master]: ssl_openssl: Accept
 certificate lists of up to 256 KiB
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Samuel Tanase \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: tanase.samuel.00@gmail.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Samuel Tanase \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============8368723548535219029=="
X-Spam-Status: No, score=-1.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HTML_MESSAGE,MAILING_LIST_MULTI,
	MISSING_HEADERS,SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============8368723548535219029==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="sqVSDUpNg1s="; charset=UTF-8

--sqVSDUpNg1s=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Samuel Tanase has po=
sted comments on this change by Samuel Tanase=2E ( https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2506?usp=3Demail )

Change subject: ssl_openssl: Accept =
certificate lists of up to 256 KiB
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E


Patch Set 2:

(1 comment)

Patchset:

PS2: 
Done, t=
his is now based on 2466 and uses init_keystate_ssl() and xfer()=2E The fix=
 in ssl_openssl=2Ec is the same as before, only its comment changed=2E

The=
 limit is set in tls_ctx_set_options(), so init_keystate_ssl() now calls it=
 and has an ssl_flags parameter=2E This also affects test_ssl_handshake(): =
with OpenSSL, both sides now run our verify callback, as with Mbed TLS=2E W=
ith wolfSSL 5=2E9=2E6, that test fails for me in 2466 without this call=2E =
So this part may fit better in 2466=2E If you add it there, I will drop it =
here=2E

I also corrected the cost of the higher limit in the commit messag=
e=2E The first version said too little about what a client with a valid cer=
tificate can do=2E



-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/o=
penvpn/+/2506?usp=3Demail
To unsubscribe, or for help writing mail filters,=
 visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageT=
ype: comment
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id=
: I3d91074a1f6ce03d6081020f441a785ca2fab3c9
Gerrit-Change-Number: 2506
Gerr=
it-PatchSet: 2
Gerrit-Owner: Samuel Tanase <tanase=2Esamuel=2E00@gmail=2Eco=
m>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: op=
envpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Arn=
e Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Comment-Date: Wed, 30 Dec 202=
6 12:32:12 +0000
Gerrit-HasComments: Yes
Gerrit-Has-Labels: No

--sqVSDUpNg1s=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Samuel Tanase has posted comm=
ents on this change by Samuel Tanase=2E</p><p><a href=3D"https://gerrit=2Eo=
penvpn=2Enet/c/openvpn/+/2506?usp=3Demail">View Change</a></p><p>1 comment:=
</p><ul style=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; pad=
ding: 0;"><p>Patchset:</p><ul style=3D"list-style: none; padding: 0;"><li s=
tyle=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><=
a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2506?tab=3Dcomments&am=
p;usp=3Demail">Patch Set #2:</a> </p><p class=3D"blocks" style=3D"white-spa=
ce: pre-wrap; word-wrap: break-word;">Done, this is now based on 2466 and u=
ses init_keystate_ssl() and xfer()=2E The fix in ssl_openssl=2Ec is the sam=
e as before, only its comment changed=2E</p><p class=3D"blocks" style=3D"wh=
ite-space: pre-wrap; word-wrap: break-word;">The limit is set in tls_ctx_se=
t_options(), so init_keystate_ssl() now calls it and has an ssl_flags param=
eter=2E This also affects test_ssl_handshake(): with OpenSSL, both sides no=
w run our verify callback, as with Mbed TLS=2E With wolfSSL 5=2E9=2E6, that=
 test fails for me in 2466 without this call=2E So this part may fit better=
 in 2466=2E If you add it there, I will drop it here=2E</p><p class=3D"bloc=
ks" style=3D"white-space: pre-wrap; word-wrap: break-word;">I also correcte=
d the cost of the higher limit in the commit message=2E The first version s=
aid too little about what a client with a valid certificate can do=2E</p></=
li></ul></li></ul><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2En=
et/c/openvpn/+/2506?usp=3Demail">change 2506</a>=2E To unsubscribe, or for =
help writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/=
settings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://=
schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"h=
ttp://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerri=
t=2Eopenvpn=2Enet/c/openvpn/+/2506?usp=3Demail"/><meta itemprop=3D"name" co=
ntent=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-Me=
ssageType: comment </div>
<div style=3D"display:none"> Gerrit-Project: open=
vpn </div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div s=
tyle=3D"display:none"> Gerrit-Change-Id: I3d91074a1f6ce03d6081020f441a785ca=
2fab3c9 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2506 </di=
v>
<div style=3D"display:none"> Gerrit-PatchSet: 2 </div>
<div style=3D"dis=
play:none"> Gerrit-Owner: Samuel Tanase &lt;tanase=2Esamuel=2E00@gmail=2Eco=
m&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt=
;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-=
CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<d=
iv style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@=
rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Comment-Date: =
Wed, 30 Dec 2026 12:32:12 +0000 </div>
<div style=3D"display:none"> Gerrit-=
HasComments: Yes </div>
<div style=3D"display:none"> Gerrit-Has-Labels: No =
</div>

</body></html>
--sqVSDUpNg1s=--


--===============8368723548535219029==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============8368723548535219029==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============8368723548535219029==--

