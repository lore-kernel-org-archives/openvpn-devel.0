Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B823E606A31F
	for <openvpn-devel@archiver.kernel.org>; Sun,  6 Dec 2026 18:37:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=PXYvpyfC;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=ZClDPGR7;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=aZGSS9bP;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=WJWh796d
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=wYArz95gbhjJvIchvRaVpvS2BlU0AbBlAq1Dv0n7lA0=; b=PXYvpyfC6VGMBtasLcy1gJIiP9
	R1ro+vtaErwfuZAj0FS17q0sHQJ9Ln3qyiEKprfUj/AyK/9rzocqTsg6mWCYirOB+DbKa2LSJ18ae
	7KqNpuIAYWv3LUdo4hOZGihmxGkss2mu1XHiiSaNlSjTxsA+mXRRHUXZNGzrhYOajB9o=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xaH6k-0000000005X-2xZj;
	Sun, 06 Dec 2026 18:37:10 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xaH6W-0000000004t-2TQy
 for openvpn-devel@lists.sourceforge.net;
 Sun, 06 Dec 2026 18:36:56 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=9nn05PLuZufsEWXmopzktpgHZWtrqFxAdf99wtApQ18=; b=ZClDPGR7mL8n4pHFsD5YvEZes4
 xh48BF5KIBETXXMZSxtcMOWTZZb+/Q85vLKKXtJsTmQqbXHFOmZz7mFA+FOqxi/PcOXU6ahKC6yRJ
 hVSZtTQ/BaycwMqZUzm76YXGhg5nBCuaySXUFBG3Dl9m5MxY5QOZNmMpf11KJ+UyKKSw=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=9nn05PLuZufsEWXmopzktpgHZWtrqFxAdf99wtApQ18=; b=aZGSS9bPQvn/qb7AtxdgrzBtmK
 g98AwmGx8Kpi0HdwH1szlfHlNdAysKXhX7q72IqrqwyCs1cD55v/7HJgJPuGJY3NJcTMZanYlKdso
 Qdspu9CatNSlOObMrz2FV7SwYkplEbkRn+l0tsmjaHO/TAYBX8bzadTzn93ZiaaVeDNY=;
Received: from mail-wm1-f48.google.com ([209.85.128.48])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xaH6Q-000000001qM-3WM1 for openvpn-devel@lists.sourceforge.net;
 Sun, 06 Dec 2026 18:36:52 +0000
Received: by mail-wm1-f48.google.com with SMTP id
 5b1f17b1804b1-4bb64ef5a14so23338025e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Sun, 06 Dec 2026 10:36:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796582204; x=1797187004; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=9nn05PLuZufsEWXmopzktpgHZWtrqFxAdf99wtApQ18=;
 b=WJWh796dyFq5u0KbIPUCI9Hhtir0ia53V+YU2F87NxYGeuHU4EvP5aCO26p8ZwrgrE
 w6uqxTMUoiRnvBjMJNasaRmsUYcC1P8JTNmlRPzlZUyn+sG/urf90j0TW59flAd6GDLi
 KRh+Ud7EaAIilCJr7v5Bp9hv1XOhH5SmHi8Du7N4BxGWZst8YtOrSbjKtrxgCS8HG2aN
 T5ttIHrKQjm0WA3clCv57N7Te1hkNOFrK6NYK0W2JJOHrdh5kfGUhnxQCxDiR8rKzBFM
 9tPqJWEbgjAo83RBokg7tzvVHLiaOkKbOfCJEL2+kmNrZLfKl82FxCI2hXmawbrToAQ+
 wNYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796582204; x=1797187004;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=9nn05PLuZufsEWXmopzktpgHZWtrqFxAdf99wtApQ18=;
 b=vOdp8cDgXlM/jK9RnacCOtijNpxFkC8NJ8lesYbn82HWO3aQs5lI8Z9QrjvDhVVOV0
 +cGpZSDkWDzU3/L7Oc+DoiXtRc0W0gErZCOgom1K4m85gLxgjS7HMTaSrmM+7w5qyECC
 w2snnwQUSY7r4IoWsiZmisjqyQpaH2W82v2q67qgalbezC5VR6f4+6vbG2jqs758GzMR
 U7q0gOVX7PO8nu/Z7KGRFNxOQDCaqnc50Ib2a99LhFqJQBjCJNiuU2vF7NvAvT3D8FNM
 V5AsvKILmv4BA0ZzabNNQz8nCa0rgQBEcovsCqfC+Ac9p/vYMxJBhxnsBchNTCnve0aK
 ENWA==
X-Forwarded-Encrypted: i=1;
 AL+hErF6brGS9V+RJ1qTRYdMVMeYhjQ3sF/xWpr4fShyvd4nKrdeto43DKYvdHY56oXuSbWWUUA4cI+rrNPoylRa@lists.sourceforge.net
X-Gm-Message-State: APuU4Z8Vlsvqqi1uM62Kb3d9koYv6SmPMZtSNe06KncEfxyrQ80dNhYN
 x/xb+xSVPNKn5USV5ieppGj48y/Z3szeqNEKP7CaK6TPOrLie56f8xSXU6pDgcFlyrlXE4Xmpbi
 RxED/c/aQRcU5jMV4W1541JYreGrra6ui9UkUSsnmk1CJdCxz8DUdWCKgPFwkKPs+E21y
X-Gm-Gg: AZFdTZd2u4NvNveWxEcmN1RPMh3UOp4OkzL/VKcUTqggnXYg6wqs0isHE/p43JyB9/u
 x9HGU9KSEtiM/oTAL6RRRqJD+CVx1a2sWMW2HDGzTi9T3comE3jM/2z8ksXf7uSJEpuy+l2YXkb
 QmgoIXLH6cTPKDRq0kJPv1QoVFnny7Pq36llhoXhzFob8OQAUmSzU3OiHAZFUMtLwR/CVxp5rHH
 vu1WkSkmB4m8Ng3cr8Wb27HQ0O/nPjwmNqteiDnVlh/qxWA8g6VIKO+SNYlpvuRyXygg0mxd/2W
 NyUcArqP4GAn2Jd8e2chHDAk1A4c/2CJ2NYXgcn1Wv0DP1pl0Np3znnBm46LTqcvZCaZGncsdS4
 QGwS4kTfnZurY1Zt8S1HLOILcX2p+r4HSG2ugslPEA9XdfVDLTztEQeYil+4bpAelMs/k2lYpV7
 7fmsjmZUI/THl/Bew0b0w8sF6VnyBrPHWnFvfinelYgvi2o3rPA4ET6iej9b1Qd0foZiek57Hyp
 uYhPAljA+8CwdHRVFvoi4aY/FEO3qKrO67w/GzO4Cu79Vi+1yCVSdVbSKz1AWG4UXkY1piGioEl
 C7veLL7J6cMp0qnH4L3erLupDroIfqCbOlbMyQr1N5QopTCgcKJBZFkasiHoNGMXQZWI6h+1yK3
 /WOIiZROcOq/v3VhbJm5tCj7w/7/x+7Q9Z2MRwfKeqgCidJg536r0RSX9rH6Rb5UtKkWbgIgHUQ
 Xy4DCqpKsiAER3d8cg6Jr4lBcJ3NKopL91a8w=
X-Received: by 2002:a05:600c:a49:b0:4bb:8508:7fb3 with SMTP id
 5b1f17b1804b1-4bbeb8bf498mr163086495e9.11.1796582204084; 
 Sun, 06 Dec 2026 10:36:44 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbf17c5c11sm128531375e9.3.2026.12.06.10.36.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 10:36:43 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sun, 6 Dec 2026 18:36:42 +0000
To: Pouria Mousavizadeh Tehrani <pouria@freebsd.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I6ec47cdccada46e7886632fdd5ae23d0bab0fb34
X-Gerrit-Change-Number: 2411
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2411?usp=email>
X-Gerrit-Commit: 9510d4e2d7dcb1e0bc90105420f54f77b0229b98
X-Gerrit-Comment-Date: Sun, 6 Dec 2026 18:36:42 +0000
In-Reply-To: <gerrit.1796581540000.I6ec47cdccada46e7886632fdd5ae23d0bab0fb34@gerrit.openvpn.net>
References: <gerrit.1796581540000.I6ec47cdccada46e7886632fdd5ae23d0bab0fb34@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2NTgxNTQwMDAwLkk2ZWM0N2NkY2NhZGE0NmU3ODg2NjMyZmRkNWFlMjNkMGJhYjBmYjM0QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <e529dd004402fa7124879a6ce560f8a4fa98df11-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xaH6Q-000000001qM-3WM1
Subject: [Openvpn-devel] [S] Change in openvpn[master]: [PATCH] metric:
 Enable support for route metric on FreeBSD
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
Reply-To: gert@greenie.muc.de, arne-openvpn@rfc2549.org, pouria@freebsd.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============1222839678958386394=="
X-Spam-Status: No, score=-2.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1222839678958386394==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="1Qb53ZyRrno="; charset=UTF-8

--1Qb53ZyRrno=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Pouria Mousavizadeh Teh=
rani=2E

Gert Doering has posted comments on this change by Pouria Mousaviz=
adeh Tehrani=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2411?usp=3Dema=
il )

Change subject: [PATCH] metric: Enable support for route metric on Fr=
eeBSD
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch =
Set 1: Build-Request+1


-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2411?usp=3Demail
To unsubscribe, or for help writing mail filte=
rs, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-Messa=
geType: comment
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change=
-Id: I6ec47cdccada46e7886632fdd5ae23d0bab0fb34
Gerrit-Change-Number: 2411
G=
errit-PatchSet: 1
Gerrit-Owner: Pouria Mousavizadeh Tehrani <pouria@freebsd=
=2Eorg>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-R=
eviewer: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit-CC: openvpn-devel <o=
penvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Pouria Mousavizad=
eh Tehrani <pouria@freebsd=2Eorg>
Gerrit-Attention: Arne Schwabe <arne-open=
vpn@rfc2549=2Eorg>
Gerrit-Comment-Date: Sun, 06 Dec 2026 18:36:42 +0000
Ger=
rit-HasComments: No
Gerrit-Has-Labels: Yes

--1Qb53ZyRrno=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Pouria Mousavizadeh Tehrani=2E </p>
<p>=
Gert Doering has posted comments on this change by Pouria Mousavizadeh Tehr=
ani=2E</p><p>Patch set 1:<span style=3D"border-radius: 3px; display: inline=
-block; margin: 0 2px; padding: 4px;background-color: #d4ffd4;">Build-Reque=
st +1</span></p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/24=
11?usp=3Demail">View Change</a></p><ul style=3D"list-style: none; padding: =
0;"></ul><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/open=
vpn/+/2411?usp=3Demail">change 2411</a>=2E To unsubscribe, or for help writ=
ing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?=
usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2E=
org/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://sch=
ema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenv=
pn=2Enet/c/openvpn/+/2411?usp=3Demail"/><meta itemprop=3D"name" content=3D"=
View Change"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType=
: comment </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div=
>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"d=
isplay:none"> Gerrit-Change-Id: I6ec47cdccada46e7886632fdd5ae23d0bab0fb34 <=
/div>
<div style=3D"display:none"> Gerrit-Change-Number: 2411 </div>
<div s=
tyle=3D"display:none"> Gerrit-PatchSet: 1 </div>
<div style=3D"display:none=
"> Gerrit-Owner: Pouria Mousavizadeh Tehrani &lt;pouria@freebsd=2Eorg&gt; <=
/div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-o=
penvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewe=
r: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div style=3D"displa=
y:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2En=
et&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Pouria Mousavi=
zadeh Tehrani &lt;pouria@freebsd=2Eorg&gt; </div>
<div style=3D"display:non=
e"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div=
>
<div style=3D"display:none"> Gerrit-Comment-Date: Sun, 06 Dec 2026 18:36:=
42 +0000 </div>
<div style=3D"display:none"> Gerrit-HasComments: No </div>
=
<div style=3D"display:none"> Gerrit-Has-Labels: Yes </div>

</body></html>
--1Qb53ZyRrno=--


--===============1222839678958386394==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============1222839678958386394==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============1222839678958386394==--

