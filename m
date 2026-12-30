Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFC78606A31F
	for <openvpn-devel@archiver.kernel.org>; Wed, 30 Dec 2026 11:52:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=NBr4NWDk;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=eK8/kejQ;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=KcS4Ei3G;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=DnV3KrXs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=OZqZFdSX7NjrTi5nH8hwD7ZZq3N6AsuK/IM7txrRHzo=; b=NBr4NWDkf3QuMiKyKOoPzyb1xK
	7e0PwI1jtqwwu4VHrw+K1rMWHpwoq5hWT7Cp24AHzq9R8a4V9Cp1/mEF4UduYvkwBjayySUMmcKO2
	i0C7gezxC903nPacf/cvY6SNYiDRwNBNM+WvWEdL7pu5qAkgDDb5B4PhlhVevJahLbyQ=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xisEg-000000004pm-2EEl;
	Wed, 30 Dec 2026 11:52:54 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xisEf-000000004pa-2xBS
 for openvpn-devel@lists.sourceforge.net;
 Wed, 30 Dec 2026 11:52:53 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=s0HU/KtTP2KBgDAC+oC+QLii3Thxwo5RMG9lXQwdgVU=; b=eK8/kejQ+lzBVYEpI7SWswabmj
 gwc/86S43GJfZoxq5kekk4VIitlESVtZjOjxchAg0eIYUUO+gWR/qCw84uGkzhY0YBAMtJmOLoB/k
 xgvUwqQMKGP4vKEL1nj6haCp1oUg34o8unOxktkvU5+ADQd5MQ/wAzm4+OwrH6egtF9A=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=s0HU/KtTP2KBgDAC+oC+QLii3Thxwo5RMG9lXQwdgVU=; b=KcS4Ei3GG8GN8v2Jku+E/XbEAY
 T29ygjRLvr6u3gz2TCdfD5uMlB2qaRWLVNtzA2pZhzXXVZ3QCw6QU2LrJtjceABVncYKy/MLUDMBu
 agXbTVZGmGlDQleRzBXp+ZfiN3dsgWmJmry70ufzJdJDhgYniO5dW0evZVCJvfxyfmo0=;
Received: from mail-wr1-f50.google.com ([209.85.221.50])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xisEe-000000007Yn-362W for openvpn-devel@lists.sourceforge.net;
 Wed, 30 Dec 2026 11:52:53 +0000
Received: by mail-wr1-f50.google.com with SMTP id
 ffacd0b85a97d-4f16819c856so2234177f8f.1
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 30 Dec 2026 03:52:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798631566; x=1799236366; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=s0HU/KtTP2KBgDAC+oC+QLii3Thxwo5RMG9lXQwdgVU=;
 b=DnV3KrXsgcrWaFb0/WiJCdkd6b3KdTGwvDn40Lsdf6hPQGWMCIoWKof7I3l7EkhZdz
 GFIp1lGd+TpR9bymShGRHRNAdb/nwmavs/xlrDO6C9GYbNqgtOUg9z60X4iK6zktoo6p
 E6zSxfXvsxw5EDGmv2ZYIQG4jIQSL0pFDLAaIJGIKu5KI+jf18RRSmvb3QuV7LTd66VO
 cz/qZdxWHhjqS0Rof3xIUUOC+RlQLHXHeZMOfxvXzfk9x+u7VaUDjsYiiVuKhVucPEnR
 ggDXRJ9sYjPsSYq8wMopGU61vFnTG1w1/AcR314LKSYtG7ivYbivAVTTECam55WtNiKr
 lClQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798631566; x=1799236366;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=s0HU/KtTP2KBgDAC+oC+QLii3Thxwo5RMG9lXQwdgVU=;
 b=nWle5OjciysSykD7C9MlikzN5I/1agcHa6KRqkH0mr9pfGrIj/kVuZYsM6Zkj8ukkk
 TTsBhjaN01C3H6Bvw/u2j+s3/Q35zzU+Ff4p9awUrdcKvGwKfim5ZmQwPGXIQovGyUF1
 ktlnbyMyJ9n+tDIy0h+yEgIOfzltTiIHPNXrO2OYE4RE0ni176egvZkTAseEbV8aOWP6
 bnkjhmV0g/5A5aFLjpiylt9y5EHMnyx42lYjVqWTXm8Xmu6QtkOJBfAK6dh7qQUyZdod
 gJPUs/MLEhqcq6grPUbWz74cz2W8+Re0MZSZv5XNuOuzdrqCqpKcFKGW1N6SgqRXs1/V
 MtMg==
X-Gm-Message-State: AB4q+uHZJCva2oPRdpHGUaLLk1gn1ojivCCi7Bsnbh1xR3hZu6NJymoC
 iM4EKxKX7eQTLuORZUUfgOOupxhQVMEtNrExUjdcD/tUMQRkBa/OWFOqh/Y7XKWMESRlQr6jQW4
 i6eWyQhI1TiJDMI0WUO4WI/POC0tEwTszQ5g6WzaIVJBK6shzCjBW4fhBRSK4yLYeC7Xl/sj5yl
 bthuBy+g==
X-Gm-Gg: AZFdTZf0Jkxm39Dqf1Oue2HTG4B3lB2jUcuviDnoLBt568cKU9S3ZANTDtnHAWA5ZmJ
 3mjBnfHiUtmrfzIs0i3BW3VAK29EX4VRjRHPwPgPOajidg7e2lH6X+fzj7HzSe6ZHL9itHZyjYC
 KmuMtasVm7scZpFyhPcQU0yZZkqGP7FStMKZ8t4JQMUl8ffcaNxScZ3ux9ob9kCvBoxwoUFoFGf
 lUt+1ZBAI2ybX+ep35D/00SsMGSFNVuYc9bbECi0dYt/qb6EWHDMQ3Atun+WAYDzp9LiR3V5GLi
 v2mOw96+2+Qlr8HDm1FDkFETu+r+CZARgaHs6D6/GUb9ka0kfDkY9jrB9R5cIZbRPexNBg7971x
 DN/Li0MbO2CF+y/PfyyFrt4Sa4NY532e4gdR0qZJu4qE7w+4BMjsv2rJ0Burgrtu43TrODr7/yt
 l8WW8wk739sDRqveWfDOHAlmV0OFaC38QVWurTlhyuUglBLNiGnfWci2xJKyAztg7M0tKllXC0D
 W0bZH/vk7JCb9aKSnZGxoKbHZU69xaitzzX5CF0uqKR0LYJ+Tu6kvYmb8M40ItzTeN0L4c8ioFB
 ec1Yg7jNj0QHTOdwWdGyD1PSLV2AA3pUbsMEwCFOYo4xMCrGq2WW5Zb5jl5cgm1Bg7vwbjg0Lqg
 jv4KSor7o2CISp/FycfgIFp0jgM8ENVeEkJH0j21YbMtc0tsjGBpX0WVPKj+dl50u/DTFaKfq69
 kKdPN5RcCzfGIApSukhy0SB93zggzxdUR3dr1F4g==
X-Received: by 2002:a05:6000:18a7:b0:4e3:212b:2031 with SMTP id
 ffacd0b85a97d-4eff7a226demr49443910f8f.10.1798631565899; 
 Wed, 30 Dec 2026 03:52:45 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f1379f6f89sm48196415f8f.52.2026.12.30.03.52.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 03:52:45 -0800 (PST)
X-Google-Original-From: "Arne Schwabe (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 30 Dec 2026 11:52:44 +0000
To: Steffan Karger <steffan@karger.me>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: Iaecddaa5e7a16e3058f77d8d9417c2caae468168
X-Gerrit-Change-Number: 2511
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2511?usp=email>
X-Gerrit-Commit: c36a354595ef838994852dd658c8fac33af128b1
X-Gerrit-Comment-Date: Wed, 30 Dec 2026 11:52:44 +0000
In-Reply-To: <gerrit.1798630336000.Iaecddaa5e7a16e3058f77d8d9417c2caae468168@gerrit.openvpn.net>
References: <gerrit.1798630336000.Iaecddaa5e7a16e3058f77d8d9417c2caae468168@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4NjMwMzM2MDAwLklhZWNkZGFhNWU3YTE2ZTMwNThmNzdkOGQ5NDE3YzJjYWFlNDY4MTY4QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <68c6710790bb1e1fb7d44ce5f81b727d936a681f-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xisEe-000000007Yn-362W
Subject: [Openvpn-devel] [S] Change in openvpn[master]: tls-crypt-v2:
 default to force-cookie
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
Reply-To: arne-openvpn@rfc2549.org, openvpn-devel@lists.sourceforge.net,
 steffan@karger.me
Cc: "Arne Schwabe \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============0422388195862601264=="
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============0422388195862601264==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="qB1J97HwfJo="; charset=UTF-8

--qB1J97HwfJo=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Steffan Karger=2E

Arne Schwabe has p=
osted comments on this change by Steffan Karger=2E ( https://gerrit=2Eopenv=
pn=2Enet/c/openvpn/+/2511?usp=3Demail )

Change subject: tls-crypt-v2: defa=
ult to force-cookie
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E


Patch Set 1: Code-Review+1

(1 comment)

Patchset:

PS1: 
Look goo=
d but I think you should make compat-version 2=2E5=2E0 or lower enable supp=
ort for old clients again=2E



-- 
To view, visit https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2511?usp=3Demail
To unsubscribe, or for help writing mai=
l filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerri=
t-MessageType: comment
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit=
-Change-Id: Iaecddaa5e7a16e3058f77d8d9417c2caae468168
Gerrit-Change-Number:=
 2511
Gerrit-PatchSet: 1
Gerrit-Owner: Steffan Karger <steffan@karger=2Eme>=

Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: open=
vpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Steff=
an Karger <steffan@karger=2Eme>
Gerrit-Comment-Date: Wed, 30 Dec 2026 11:52=
:44 +0000
Gerrit-HasComments: Yes
Gerrit-Has-Labels: Yes

--qB1J97HwfJo=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Steffan Karger=2E </p>
<p>Arne Schwabe has posted com=
ments on this change by Steffan Karger=2E</p><p>Patch set 1:<span style=3D"=
border-radius: 3px; display: inline-block; margin: 0 2px; padding: 4px;back=
ground-color: #d4ffd4;">Code-Review +1</span></p><p><a href=3D"https://gerr=
it=2Eopenvpn=2Enet/c/openvpn/+/2511?usp=3Demail">View Change</a></p><p>1 co=
mment:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D"margin: =
0; padding: 0;"><p>Patchset:</p><ul style=3D"list-style: none; padding: 0;"=
><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4=
px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2511?tab=3Dcomme=
nts&amp;usp=3Demail">Patch Set #1:</a> </p><p class=3D"blocks" style=3D"whi=
te-space: pre-wrap; word-wrap: break-word;">Look good but I think you shoul=
d make compat-version 2=2E5=2E0 or lower enable support for old clients aga=
in=2E</p></li></ul></li></ul><p>To view, visit <a href=3D"https://gerrit=2E=
openvpn=2Enet/c/openvpn/+/2511?usp=3Demail">change 2511</a>=2E To unsubscri=
be, or for help writing mail filters, visit <a href=3D"https://gerrit=2Eope=
nvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=
=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" it=
emtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2511?usp=3Demail"/><meta itemprop=
=3D"name" content=3D"View Change"/></div></div>

<div style=3D"display:none=
"> Gerrit-MessageType: comment </div>
<div style=3D"display:none"> Gerrit-P=
roject: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master <=
/div>
<div style=3D"display:none"> Gerrit-Change-Id: Iaecddaa5e7a16e3058f77=
d8d9417c2caae468168 </div>
<div style=3D"display:none"> Gerrit-Change-Numbe=
r: 2511 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 1 </div>
<div =
style=3D"display:none"> Gerrit-Owner: Steffan Karger &lt;steffan@karger=2Em=
e&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt=
;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-=
CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<d=
iv style=3D"display:none"> Gerrit-Attention: Steffan Karger &lt;steffan@kar=
ger=2Eme&gt; </div>
<div style=3D"display:none"> Gerrit-Comment-Date: Wed, =
30 Dec 2026 11:52:44 +0000 </div>
<div style=3D"display:none"> Gerrit-HasCo=
mments: Yes </div>
<div style=3D"display:none"> Gerrit-Has-Labels: Yes </di=
v>

</body></html>
--qB1J97HwfJo=--


--===============0422388195862601264==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============0422388195862601264==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============0422388195862601264==--

