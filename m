Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CADDF606A32F
	for <openvpn-devel@archiver.kernel.org>; Fri, 18 Dec 2026 12:02:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=E9UTbwwF;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=E4u/a2TN;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=HOT7IWug;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=I68w0kYP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jwXqLTwbb2/9p12KG0tV9Kji+CmocOemr9Ztozr6UjM=; b=E9UTbwwFLji4FFuYNrK/V4lce6
	CCDMOS5n1mI9qibLDXZykLt4RgoT48MRkIdkL9N/qFr/4UpmKvLFv1T4r1kbMu/Oa8HkwtlrPYO9l
	awba7NoJUgRj+Q7TxAlrAQMb6s2jjd7FpLiMON49o0RvATIg7qxUgtFY4GXcb+S3Awc4=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xeWfY-0000000038S-3BKk;
	Fri, 18 Dec 2026 12:02:40 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xeWfT-0000000038J-1uQd
 for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 12:02:35 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=YpnlW+CeGWGZXlybX6wwhKJVkOQc+cGnwUyQMGUCgEs=; b=E4u/a2TNoDgMp4x8wa3/9xAPw6
 HsEgKw+b1A9OjzNgfBtYzXzzAtLSYcSYND+xMqNg1iTH6h6v7WTQLTzb3YqKVT1g9V8rLtdNt1Nl3
 gwPU2vEo6zt4BXaKs/ixPbaBr/7G/OIaiwVmLb2f5lwSU0SNV8hz/G3ENtW2/NBhmPvE=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=YpnlW+CeGWGZXlybX6wwhKJVkOQc+cGnwUyQMGUCgEs=; b=HOT7IWugZ3jugPJLBarmBaJLJb
 YL9mC/tzp7kjKYE8ZRXuMbWmzWpKs2DpI7XuqHkDbONx931QO9jUzHuwb6uQnXxMncHmdUrCA2o9g
 JvbnkH1eC40obYFDY/5w+ZVRiKtlswfPWleClXy768uwZ0sNoQdXR6qSTTiicMxtvPo0=;
Received: from mail-wm1-f41.google.com ([209.85.128.41])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xeWfR-0000000032S-3aTm for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 12:02:35 +0000
Received: by mail-wm1-f41.google.com with SMTP id
 5b1f17b1804b1-4bc287e4799so18538005e9.3
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 18 Dec 2026 04:02:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797595347; x=1798200147; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=YpnlW+CeGWGZXlybX6wwhKJVkOQc+cGnwUyQMGUCgEs=;
 b=I68w0kYPrd7N7ot62V8YY8oaEmeH/7YDvptEGHLt1Nu4Si5IVQniAYtcRtXcW2vIHF
 OEHc8F5tgj+RgFFYb4Bam5hJ0W5x+3NTOhiXvi2Y1uR3nAsPQpMNBISaAl5lGrPXQcGr
 1CY0TwiU8G+rkwWXVEfHVdU5PL2dkXnYd9cf01VA5Xe1H0DoorNk3hUTe7ZSZODMbPgS
 6XDq+bRd4r6NKyVuflv3jtFX29LnKOHVI2itvv3FJj0XIZ6XoIc2iqJ0ki0WWfcmCIHi
 BY2kv+59AFvaKOgaopRh5iFfhcxfXWqTk7LUUJXNpmHAtp4ZvbZpTetTtIPo+C7hKSIu
 8aPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797595347; x=1798200147;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=YpnlW+CeGWGZXlybX6wwhKJVkOQc+cGnwUyQMGUCgEs=;
 b=Dzn7b7ckCbeX/q0QS7CQR+25kYpvBsu6hJXWsB53kRGSWuAZo1yri8NI7R0GXQvEKM
 DuqRmRqM9b8AVB0xSN94ZeiLwvScems+iMO6pvICuv7ZmuZDsz6ZSs2krpodjJHJ+6/u
 9uQ6hqzCtbd1Xzl9VHSB89Buy16AFKazbcuYCk8DU6BfaZStPDmXBhyy+xVPHA0kiUnJ
 BEa8gJLo5AkBA64LSwxo630PC/puuauWUJqGIr/pUd9twaREbYIwQWkoFPOaOl9nkIzy
 e2xURoMJb5sNET9+xezQl+p0bZmzvrrRepJSt3MfI4rpvvKDJ7APUfRMhEciSiz4MCvJ
 dSuw==
X-Forwarded-Encrypted: i=1;
 AL+hErFyiU6zN2k/wnRtetq6Fp8nRLhYkk4EFeWuwyVKnFuBLJxtBRd67MX+ZFOxf8n59AnhKbjY+VVwsG++y88j@lists.sourceforge.net
X-Gm-Message-State: AB4q+uEmjDsclcA2tTCTGboyp3sInVCiFB1/lSQHaDtvygr+vv82HDmV
 sGMvcD7bi48SRHNF1S3J3ijKdQr+JtTKDmuFJR/SzEyt+eH0C2yxMqMhF5+c28sBh8gV+LP45L7
 IW/s0zM+ftpHidy9hN3ekpcPEJ+doMrduSyDQKlN2V5kDyclDZZNrr+MMtJpR4vY2gd9i
X-Gm-Gg: AZFdTZcGwYpLJgETxmkqnkbi1yUDIYobYzxjxvKI6wsqRo+/XykLF4xuJhU+R79/n94
 tk5wepydQ1kSruy6SGpqZlO6EeEbjBBfegi9fy4iz8jMt3EyFLsjRc+iZJmygN8fUrD3VCjtRb4
 iQDPKmHjTyK343RJl0n37E9L0Qo52w2KnU7fTCfNYws6y0HYDxyHalxzy8hkKcETwHYmnrwLtUi
 XAFMXkC4PT5Jb6+VLjk6IehoMu2y6lKoIc91t4YFs7cRSXiRsIz2FkMW6JIcFCCzG2UMMgSXoT9
 DcZdUOd6DCufSt3ZMbMsb3FT4J9qK4XTTPIyIpQqbr6oDoAhn6OqX91EoJCNk2VsWhK7Esu5XvL
 EDAZ549uxH56S5lwFcqiHpkb3VoboaPzoYN8FsNWw0KWhR9m9LTTI9ffUGZJ2WGDt5RlOXAVLeZ
 JuFZDPfx9bB38F+Uv+i66O4okSY/OLs7+L17HnwZYq5nVtJFYdNGM64UGDZnDVNt/8YJ77sU0uw
 MlLXSGi+KMg0U83iquPEp7aYHdcUrOBSPfBq/WcmxiAX9U/OfWldOR/54ZFjc+bniOVRqpH8jl3
 BRHSSMc88tbk82HTKiid2x2lNGBGeZDuyq53XXTCXg1qFjvi/toHUY7K6laOjbkxr4wm+Wmgz6O
 CChhuMyvj1vHyDJ0XXhWKecP/jGd5sf/hd/S8ov/53CrzzfFz9bU0qh9xJpxZi3GFAZxNz+3bXH
 DZKN3B3qcK8eJArQZjzsa1C0asGqybJBExfBUOcA==
X-Received: by 2002:a05:600c:468d:b0:4bb:8711:fcb9 with SMTP id
 5b1f17b1804b1-4bd9e0df273mr86200595e9.33.1797595346892; 
 Fri, 18 Dec 2026 04:02:26 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5b89e60bsm18207957f8f.11.2026.12.18.04.02.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 04:02:26 -0800 (PST)
X-Google-Original-From: "Lev Stipakov (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 18 Dec 2026 12:02:25 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: Ie90e37222792eafdaaa9ecc102af2f18a665ae60
X-Gerrit-Change-Number: 2435
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2435?usp=email>
X-Gerrit-Commit: e35124577f7bd6c834adabead8c7f6d45ad39d1d
X-Gerrit-Comment-Date: Fri, 18 Dec 2026 12:02:25 +0000
In-Reply-To: <gerrit.1797361094000.Ie90e37222792eafdaaa9ecc102af2f18a665ae60@gerrit.openvpn.net>
References: <gerrit.1797361094000.Ie90e37222792eafdaaa9ecc102af2f18a665ae60@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3MzYxMDk0MDAwLkllOTBlMzcyMjI3OTJlYWZkYWFhOWVjYzEwMmFmMmYxOGE2NjVhZTYwQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <93862e6b815e24fe3bb3dcf013220af629e6c459-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xeWfR-0000000032S-3aTm
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: openvpnmsica: print
 wide strings with %ls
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
Reply-To: lstipakov@gmail.com, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Lev Stipakov \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============1936213000580004277=="
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1936213000580004277==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="B1IhvA0w+uo="; charset=UTF-8

--B1IhvA0w+uo=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, R=C4=83zvan Cojocaru=2E=


Lev Stipakov has posted comments on this change by R=C4=83zvan Cojocaru=
=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2435?usp=3Demail )

Change=
 subject: openvpnmsica: print wide strings with %ls
=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 1: Code-Review+2


-- 
=
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2435?usp=3Demail
=
To unsubscribe, or for help writing mail filters, visit https://gerrit=2Eop=
envpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-Projec=
t: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Ie90e37222792eafdaaa9ecc=
102af2f18a665ae60
Gerrit-Change-Number: 2435
Gerrit-PatchSet: 1
Gerrit-Owne=
r: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Reviewer: Arne Schwa=
be <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Lev Stipakov <lstipakov@gm=
ail=2Ecom>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Ene=
t>
Gerrit-Attention: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-At=
tention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Comment-Date: Fri=
, 18 Dec 2026 12:02:25 +0000
Gerrit-HasComments: No
Gerrit-Has-Labels: Yes

--B1IhvA0w+uo=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, R=C4=83zvan Cojocaru=2E </p>
<p>Lev Sti=
pakov has posted comments on this change by R=C4=83zvan Cojocaru=2E</p><p>P=
atch set 1:<span style=3D"border-radius: 3px; display: inline-block; margin=
: 0 2px; padding: 4px;background-color: #d4ffd4;">Code-Review +2</span></p>=
<p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2435?usp=3Demail">=
View Change</a></p><ul style=3D"list-style: none; padding: 0;"></ul><p>To v=
iew, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2435?usp=
=3Demail">change 2435</a>=2E To unsubscribe, or for help writing mail filte=
rs, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">s=
ettings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessa=
ge"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/View=
Action"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/ope=
nvpn/+/2435?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/>=
</div></div>

<div style=3D"display:none"> Gerrit-MessageType: comment </di=
v>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=
=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"=
> Gerrit-Change-Id: Ie90e37222792eafdaaa9ecc102af2f18a665ae60 </div>
<div s=
tyle=3D"display:none"> Gerrit-Change-Number: 2435 </div>
<div style=3D"disp=
lay:none"> Gerrit-PatchSet: 1 </div>
<div style=3D"display:none"> Gerrit-Ow=
ner: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=
=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=
=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Lev Stipako=
v &lt;lstipakov@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-=
CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<d=
iv style=3D"display:none"> Gerrit-Attention: R=C4=83zvan Cojocaru &lt;razva=
nc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: =
Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"displa=
y:none"> Gerrit-Comment-Date: Fri, 18 Dec 2026 12:02:25 +0000 </div>
<div s=
tyle=3D"display:none"> Gerrit-HasComments: No </div>
<div style=3D"display:=
none"> Gerrit-Has-Labels: Yes </div>

</body></html>
--B1IhvA0w+uo=--


--===============1936213000580004277==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============1936213000580004277==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============1936213000580004277==--

