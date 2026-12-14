Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC61B606A31D
	for <openvpn-devel@archiver.kernel.org>; Mon, 14 Dec 2026 13:15:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Ij6ylQm7;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=PlGReqbi;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Omlz95N+;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=I5Czr+hl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=EoHNqRJAJyytPq2pyCScC5a6U5RWKgfej9hl3MPdS24=; b=Ij6ylQm7IKj6XMhBBrYaxHVBCP
	yfwC/cL5rccHmjk6H+5au7QzcWXwmKz/S0RXdWvfcs/q4OuYZEm0jLcNyFNOqyt/SL1crh+wFIZal
	h91obQ/yzDgxAuGz5rwZdJbCC3M37UzTxC/w+wYI+RFup45jfX3kWUYF68a84adWea2k=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xd5tQ-0000000074u-1I0a;
	Mon, 14 Dec 2026 13:15:04 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xd5tO-0000000074m-0RjQ
 for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 13:15:02 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=J5VQufIm8Xa9ttuLLepabTW9j6PuWrHmbibkKmT4d70=; b=PlGReqbiIYMAIe02iTlwqOpezq
 xE588CSC0UO5tvYDjhAkqJXWWw60sYP2XDna5yk/FaGq9YBxAp7sAtGoczADk/UMYkgzbOCMdvb+V
 w+xrIAfBh68HyXK41m7u7s2wwuDuFNoWTqifZtYUBfOU+dBAIWnmnJ8KSqYL6EJLepFo=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=J5VQufIm8Xa9ttuLLepabTW9j6PuWrHmbibkKmT4d70=; b=Omlz95N+GT5ugvItLlsPNXl8CI
 jZwlBpLis9llqQFC8/w2X4DE+81xUBM/ivb3T4nMgr01HijwM1KqtcUzwiBJkUfIenu6ncaYWaa+S
 WEnA/fni+/f/6KxsMArbKhfXRsbFrPMbo721gcmrEBjHEY1vna/9GT5JEPYAVzy9hi5U=;
Received: from mail-wr1-f45.google.com ([209.85.221.45])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xd5tJ-000000004bg-28ts for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 13:15:01 +0000
Received: by mail-wr1-f45.google.com with SMTP id
 ffacd0b85a97d-4c3f0acc1easo2350617f8f.0
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 14 Dec 2026 05:14:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797254091; x=1797858891; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=J5VQufIm8Xa9ttuLLepabTW9j6PuWrHmbibkKmT4d70=;
 b=I5Czr+hlfUw5i4c459c5xYjaSA+2opg3kS3UHW66hAaXMlTcutbvWJFE1tj8bCQZNp
 /BzBjcJTzOhuqWSb3MbKQNRhGRGUL05LOKhvD4yzDP2PI3yebafy/jNrXTsHoOAY2Fmd
 YbXZNJ8iHuzP1ATnTYw96Jbdm5jiU98Taw8mCEzREcSoI/18+/69ZD0wd3yjoDjPv6vX
 asWBCZoEs93x8et0w2zVtGN+81YzJMX0c0/M61dZO7bn5nh/5Q+jPgUJ0i9ZwQaFIo5s
 2ME4xgNvL3JFoK1oSMDgEm5E+c1PtSh9jFLBxkqe2X5fwcj4D6oUwIDVd2nZbdirFdvT
 etGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797254091; x=1797858891;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=J5VQufIm8Xa9ttuLLepabTW9j6PuWrHmbibkKmT4d70=;
 b=AK1Pi0AvoKuPOZcLW7m7L1lG7fsyrP0ZMhr7FUZlt3gdoSnQE7bK0dIYLdxgTMrcQe
 kUkBty/ivbkSwDOkVJBN9IpaSOvpaUAhWaZ4WgiKfwghvGneUTuq7ebdXGCU34nKoH0z
 x64Q0K7FcsiPBzNVRCU/R0nrP5H3ph+bREGbuKI521rekiDt4bZG+0Zt02I3qz/8/Aqh
 0xtxMB4zJkhlI2R7cpGLA+laQDgNMqMY9QcogGi+wAuNAwOksMWtti/Xhgk8mKXXBG3p
 4kmGM1kAec8luJ0GT8aoGcLW9YqU2pnqi0L2V4Yd33C1xy98IZIjs0ocBGdubuKl/CLU
 dgVA==
X-Forwarded-Encrypted: i=1;
 AL+hErGUf55ubCQskflkLbEayFAPH3W56V2+Eys/nzMgwLSLb6RURtoaJ5O/JhAFFr52psIVIFVP8IJfjbGAGo1W@lists.sourceforge.net
X-Gm-Message-State: AB4q+uHT9q9VCSFfFrHhH1syt3RANDJtSsbiXvQnltJssWpFO8x4RDTQ
 JEar0QF2ox95rSNsMI0VN+Lfc4k58eMy3EMe+36qcxatczJ2nDPlyWnEym+sBggUKbkWGN5ejNE
 wlnGjl/izUvakwolZITTfZYI+/ZzBIcZJJ14q5jcVNDSquPMNx5wazKAxqSjs8zUn0kKW
X-Gm-Gg: AZFdTZfb+tUqhEFZOyQRFGLO8vdXXHNWrsCrkXQ5NDxaBSA2EjWLFGosFGA/BeSwmp2
 bBSEGPdYp0zpyEOF8HPF3CGaC8sOszL6Xd3lT2PIZJm+xxue2y49R0MctEXOxmJ1inZAjq8NTgH
 ECYiUYYEDJ4rXUhF89u7sZPvzeXd5gIMU5O2qlTi9ml8jBmsmEE9DnIOj4aEHbW8cSo32j1zYNA
 cp1T6/6IRMVvAEavGqnREWB4EX0V3I8PaEBz5x3BIyO605uKuw8fnv+TuCBrIzICTlpb7DDPCKI
 WP5yYOEgsqw7Wo9X4a/3f2u8qtDGSQgAhIOR/8W/VVIjYDRTbOtX2WKHxbewBS5C+BlcL1cSwsh
 OANmGAgipKK5ZdwngBYvUWQmcTYTM3n4jbG3s67mYY/2AJcTSPXq15lVncN3YcAALZUTHwPkfg1
 xcByx1CnwVfyCHVYjstE++75ta0pliyGPpaI0z0B/7Dt4ltvk1aCrT0ylwHZ2Er4V9Hc6GhxJFm
 ZlGODyY+I/+MTS0ISlKB/phJD5hrL7t9XfT5DY3AiFG+5QhJ92VBkqX2zk65i5MrBWVXoZRGGQd
 B++I06SZc/XH4T4ufYkrsH9iqbN5v9RTjh0OpVcaQ50gkvvqpAXXzxXMWq1ysU/ldurKsnUlwwl
 BGBEKVu/IuUyvcNe/mUVFrPfY2DoU6Eg74cRP0/0WX/4SXWN3bC2g8LcCyVUodb7cYUUFcZo9wT
 wME1xDBs/HLShd8Pfgu4IsEAhQ5aNlT1UENt/8TXAV/N1AKpoffc9T/Fj8jCg=
X-Received: by 2002:a5d:4b85:0:b0:49d:f98f:4666 with SMTP id
 ffacd0b85a97d-4e4b7a97dadmr9460361f8f.11.1797254090678; 
 Mon, 14 Dec 2026 05:14:50 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e64d2615adsm10421458f8f.47.2026.12.14.05.14.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 05:14:50 -0800 (PST)
X-Google-Original-From: "Frank Lichtenheld (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 14 Dec 2026 13:14:49 +0000
To: Aravind O R <aravindor@gmail.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: Ibd7347fbff1c491a78a4c7c78b57b47095e484f3
X-Gerrit-Change-Number: 2426
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2426?usp=email>
X-Gerrit-Commit: 4533437a440ec80b04bc6c695ffa9fdc282e23c8
X-Gerrit-Comment-Date: Mon, 14 Dec 2026 13:14:49 +0000
In-Reply-To: <gerrit.1797242933000.Ibd7347fbff1c491a78a4c7c78b57b47095e484f3@gerrit.openvpn.net>
References: <gerrit.1797242933000.Ibd7347fbff1c491a78a4c7c78b57b47095e484f3@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3MjQyOTMzMDAwLkliZDczNDdmYmZmMWM0OTFhNzhhNGM3Yzc4YjU3YjQ3MDk1ZTQ4NGYzQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <1f2b26e067d17790538cd158a72cb0eb9485690e-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xd5tJ-000000004bg-28ts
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
Content-Type: multipart/mixed; boundary="===============7864875555680090064=="
X-Spam-Status: No, score=-4.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7864875555680090064==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="6z/wsVXN+lQ="; charset=UTF-8

--6z/wsVXN+lQ=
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


Patch Set 1: Code-Review-1

(2 comments)

Fil=
e CMakeLists=2Etxt:

https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2426/commen=
t/48b10cef_2ae79bce?usp=3Demail :
PS1, Line 43: option(ENABLE_HARDENING "Ad=
d compiler and linker hardening flags (not on Windows)" ON)
```suggestion
o=
ption(ENABLE_HARDENING "Add compiler and linker hardening flags (except on =
Windows)" ON)
```

Nit: sounds better to me


https://gerrit=2Eopenvpn=2Ene=
t/c/openvpn/+/2426/comment/88e76f9e_53ad3fb7?usp=3Demail :
PS1, Line 135: #=
 Hardening flags for GCC and Clang: the same flags and checks as in
I think=
 it makes sense to move this code to a separate file that can be included=
=2E CMakeLists=2Etxt is big enough as it is, so we should not make it worse=
 if we don't have to=2E You can put it in existing directory `=2E/contrib/c=
make`=2E



-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2=
426?usp=3Demail
To unsubscribe, or for help writing mail filters, visit htt=
ps://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comme=
nt
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Ibd7347f=
bff1c491a78a4c7c78b57b47095e484f3
Gerrit-Change-Number: 2426
Gerrit-PatchSe=
t: 1
Gerrit-Owner: Aravind O R <aravindor@gmail=2Ecom>
Gerrit-Reviewer: Arn=
e Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Frank Lichtenheld <=
frank@lichtenheld=2Ecom>
Gerrit-CC: Gert Doering <gert@greenie=2Emuc=2Ede>
=
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-A=
ttention: Aravind O R <aravindor@gmail=2Ecom>
Gerrit-Attention: Arne Schwab=
e <arne-openvpn@rfc2549=2Eorg>
Gerrit-Comment-Date: Mon, 14 Dec 2026 13:14:=
49 +0000
Gerrit-HasComments: Yes
Gerrit-Has-Labels: Yes

--6z/wsVXN+lQ=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Aravind O R, Arne Schwabe=2E </p>
<p>Frank Lichtenhel=
d has posted comments on this change by Aravind O R=2E</p><p>Patch set 1:<s=
pan style=3D"border-radius: 3px; display: inline-block; margin: 0 2px; padd=
ing: 4px;background-color: #ffd4d4;">Code-Review -1</span></p><p><a href=3D=
"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2426?usp=3Demail">View Change</=
a></p><p>2 comments:</p><ul style=3D"list-style: none; padding: 0;"><li sty=
le=3D"margin: 0; padding: 0;"><p>File CMakeLists=2Etxt:</p><ul style=3D"lis=
t-style: none; padding: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><=
p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c=
/openvpn/+/2426/comment/48b10cef_2ae79bce?usp=3Demail">Patch Set #1, Line 4=
3:</a> <code style=3D"font-family:monospace,monospace">option(ENABLE_HARDEN=
ING &quot;Add compiler and linker hardening flags (not on Windows)&quot; ON=
)</code></p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: =
break-word;">```suggestion<br>option(ENABLE_HARDENING &quot;Add compiler an=
d linker hardening flags (except on Windows)&quot; ON)<br>```</p><p class=
=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">Nit: so=
unds better to me</p></li><li style=3D"margin: 0; padding: 0 0 0 16px;"><p =
style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/o=
penvpn/+/2426/comment/88e76f9e_53ad3fb7?usp=3Demail">Patch Set #1, Line 135=
:</a> <code style=3D"font-family:monospace,monospace"># Hardening flags for=
 GCC and Clang: the same flags and checks as in</code></p><p class=3D"block=
s" style=3D"white-space: pre-wrap; word-wrap: break-word;">I think it makes=
 sense to move this code to a separate file that can be included=2E CMakeLi=
sts=2Etxt is big enough as it is, so we should not make it worse if we don&=
#39;t have to=2E You can put it in existing directory `=2E/contrib/cmake`=
=2E</p></li></ul></li></ul><p>To view, visit <a href=3D"https://gerrit=2Eop=
envpn=2Enet/c/openvpn/+/2426?usp=3Demail">change 2426</a>=2E To unsubscribe=
, or for help writing mail filters, visit <a href=3D"https://gerrit=2Eopenv=
pn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=
=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" it=
emtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2426?usp=3Demail"/><meta itemprop=
=3D"name" content=3D"View Change"/></div></div>

<div style=3D"display:none=
"> Gerrit-MessageType: comment </div>
<div style=3D"display:none"> Gerrit-P=
roject: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master <=
/div>
<div style=3D"display:none"> Gerrit-Change-Id: Ibd7347fbff1c491a78a4c=
7c78b57b47095e484f3 </div>
<div style=3D"display:none"> Gerrit-Change-Numbe=
r: 2426 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 1 </div>
<div =
style=3D"display:none"> Gerrit-Owner: Aravind O R &lt;aravindor@gmail=2Ecom=
&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;=
arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-R=
eviewer: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div styl=
e=3D"display:none"> Gerrit-CC: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;=
 </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-d=
evel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerr=
it-Attention: Aravind O R &lt;aravindor@gmail=2Ecom&gt; </div>
<div style=
=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=
=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Comment-Date: Mon, 14=
 Dec 2026 13:14:49 +0000 </div>
<div style=3D"display:none"> Gerrit-HasComm=
ents: Yes </div>
<div style=3D"display:none"> Gerrit-Has-Labels: Yes </div>=


</body></html>
--6z/wsVXN+lQ=--


--===============7864875555680090064==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============7864875555680090064==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============7864875555680090064==--

