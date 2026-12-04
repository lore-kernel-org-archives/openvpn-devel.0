Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 852E5606A322
	for <openvpn-devel@archiver.kernel.org>; Fri,  4 Dec 2026 16:20:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=D19e9APe;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=HqTP3kbm;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=cMwaDfnb;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=ZdCoOqJF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=hFlgDYhMb6+dKtmzCweG+MuhQb5bfPZM0STT67Lmi9k=; b=D19e9APeQCQEKm5l8+LYv4R8u9
	pyC1t88PN9+DtGn7s03+GcBPDIwlwGtRnoMbgmVOH21SjU4WtxAk8/Yqs7IvQYAmcl4Tj/Uvl6vFs
	WZTCmE0zQTj/SEDgWD/OfteVAA1kZ5mk394uIRdT6HFwU+lIlez4renfzvCT5GB/V+9U=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xZW1Q-000000006us-1sIq;
	Fri, 04 Dec 2026 16:20:32 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xZW1O-000000006uk-2enO
 for openvpn-devel@lists.sourceforge.net;
 Fri, 04 Dec 2026 16:20:30 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=XX5QHYjBvxKs7uCAHVR5XjrpcpzcqxJReg+azBMw8Yc=; b=HqTP3kbmhaohuVjH7Or/c9YB4/
 2k361IOK03nNG35BJJ6x8ZSSonXfHd0OTO23dGq4uYJ8QM6jBouYnPvvAhGF81Ba1lpz17rvDCGmp
 QfQIpf4vQCjC2cV2Sys8dfpljpKhtcCB4WJqJHq3TlTE2X0C7eH+9+kKczAIQUeIX4FQ=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=XX5QHYjBvxKs7uCAHVR5XjrpcpzcqxJReg+azBMw8Yc=; b=cMwaDfnbiNBj2ol9I8ghdEojQC
 ljA0nD/rFMPNSL+c/DuHkCX3ZIvbjdXk2Fs3X4ehQqJHPePa9sjlyK/hL3vBqEv40pNDWhkQrqsL0
 hc4ymlIFmkzJRSl6v/OcO/7mGawSbkxjuMws7QyGBVQXGIoWD+Cd6t/r+PMNNetOtex0=;
Received: from mail-wm1-f54.google.com ([209.85.128.54])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xZW1N-000000006Qx-0wNN for openvpn-devel@lists.sourceforge.net;
 Fri, 04 Dec 2026 16:20:30 +0000
Received: by mail-wm1-f54.google.com with SMTP id
 5b1f17b1804b1-4a9a8d6cea8so12431535e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 04 Dec 2026 08:20:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796401223; x=1797006023; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=XX5QHYjBvxKs7uCAHVR5XjrpcpzcqxJReg+azBMw8Yc=;
 b=ZdCoOqJF9s19HIc1L4L4Yt6PBEj6z7d522MFyj5vtJXkmRF43T6AYisJvAKSUtQyFc
 eWiO5Ff/Y5UJQ4sVokudOnhUn9yCNaAqZNjzuteOxeMxDmXTOqQvONkB2c/d6LbsIHur
 i+ny2uvcNvPDkJCF6Aq1dFTucPHXRKuFZmJMKQIodyUSK8y6+fqsk4E2CCaG5I45QZ9S
 egpszdcMD0L0zMb9jjIYhkbdT5HIJIewke3LRMxb2cJetVwFXlpM0yPpKsQ18PA7BR3X
 AoLSPwGY+vC4hJvk9R3I0e1ECQj10Zd9I8tNBiUM8whJHYWqWgzcmflwRYKy53Lc+ul6
 dvnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796401223; x=1797006023;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=XX5QHYjBvxKs7uCAHVR5XjrpcpzcqxJReg+azBMw8Yc=;
 b=d2WXxmsMNgtlzOFY6p+sk/XfNWWzwFa2GhDWUflEPMim5IWuhPnxJWZO4QIT4b1gTP
 ScUYe5eYciU9aOzc1dc5jI80X+SfGxOc7hVgByxaTfbJK3FNn6h7aPUdpZ8pro70YSPQ
 xGLt96rKRx3g82NCVbX7jwfBbKnCPoYvum6xnmliFYBpC2Pjn/cfZfxEWjUAv62RvtE1
 xH+Af4aihGE7oMWIUG8fAQydejk1KaVyddxKUTHunKoUqex0CyDusHBJkpL6SlPjunDv
 Cs2C1n93tNzRgQt9aS0hXTG8MFC/7TQmkp/I9R3Gbdrd4ptV+FNB0EVGeixEGOWzYabf
 /36g==
X-Forwarded-Encrypted: i=1;
 AL+hErHm6ERu/AVawZ6tYuCZTKcv/a7C/3nUkHKl87f7thtQ744Pq8+lWEgygg4cJLZi7I5Q3iY7XfHfQ/tGxZI7@lists.sourceforge.net
X-Gm-Message-State: APuU4Z+mYqWvdMlMjUCtMNBFmqaInerxnqDM1KjHjY8l8S3A6IoJdIkV
 SvtRJJjxMSpY5Y+Lm+wCo5FxrR30rbhR82A8ebbcRTzsy1QXdGJyn7nmVutWmpyYcJKloz/o1tW
 oxrG6x+wibR5msUzdCmobOxepzqggDgMSm3fZFrKFzt+3pml8gk4VbFHaXbopVIf9iCUqMpa+KP
 fGCCGAkw==
X-Gm-Gg: AZFdTZf2s/xrlOzKzSZ9W4RKjPyM/6DzXveD8IzNhoe84aE3J9IIXMPa/K7G+9fqwTx
 8hYc68q88SZLU4Lo9/RkdAPqDib2zmja3MufGgVRT89eUghglEefXiy9PCK9Wv30rQ62hZ7tDnU
 Y03qAO2S+STI+rruuR+MwbHuKeoD61XuBC9gCSV6KwuN0MwcQfDfCNxE42MX6oxNvSRxvTjTOeO
 kav4cHkksFtbnYpMFQP52k+XgKRY9wgE6p+dNlOb2gdaonp53/+dAlmxWEqZxzjLGM/w3mAe9jK
 m1PET592ub1iHOqmSIBx1U64WxAKcrKlw8ohbggyVE3nrVRXOxPoWmcqs+rrzIQ1y+D4iKWbDou
 A/+Sc1+3JZbSybNsD9GiIa/cO0cpIoI87ZJk8GvcCl/mzyE+jWBqxuJv4A0EDRAx8s6PmvSeLNb
 lwM0vxYoq7q09VX0ud/v+hZJ97arU8FtSgrchHnWb+d2pgvuNq6VExOimrB1Mj/coPd7tALA1BP
 Tw/EJsOQNsJTWeNb//b2BDZR7+4im9HRfbGBIecqdTULukXcf4lslUAd3lBlb9154gYeSW348tk
 JaUM/RsWTTWFn/YWpl0Kg1BIPMb+wHfgJLn5cFwatt+3stxr66D10bxr2o8lfqXYtVYeuHieSHF
 cNZsda/NehDpKemXYwXBbiFUtznZwXiphABJmwYsIcVp6osSHUSiz+CObKMyaZI16s+RBGSGsCM
 c4avyP6dVWJTSuBw==
X-Received: by 2002:a05:600c:4e52:b0:4b4:a551:681a with SMTP id
 5b1f17b1804b1-4bbeb8512bemr51197375e9.3.1796401222256; 
 Fri, 04 Dec 2026 08:20:22 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe00df154sm179653375e9.14.2026.12.04.08.20.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 08:20:21 -0800 (PST)
X-Google-Original-From: "Yuriy Darnobyt (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 4 Dec 2026 16:20:19 +0000
To: Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I544c4fe0fe5a903b12332c9d67370c774f35b943
X-Gerrit-Change-Number: 2407
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2407?usp=email>
X-Gerrit-Commit: e902a98154c2f580f4156b515276b53289832b08
X-Gerrit-Comment-Date: Fri, 4 Dec 2026 16:20:19 +0000
In-Reply-To: <gerrit.1796317239000.I544c4fe0fe5a903b12332c9d67370c774f35b943@gerrit.openvpn.net>
References: <gerrit.1796317239000.I544c4fe0fe5a903b12332c9d67370c774f35b943@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MzE3MjM5MDAwLkk1NDRjNGZlMGZlNWE5MDNiMTIzMzJjOWQ2NzM3MGM3NzRmMzViOTQzQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <929d81ea6919fead27275364f288e75827316a1e-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xZW1N-000000006Qx-0wNN
Subject: [Openvpn-devel] [S] Change in openvpn[master]: GHA: Maintenance
 update December 2026
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Yuriy Darnobyt \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: yura.uddr@gmail.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, frank@lichtenheld.com
Cc: "Yuriy Darnobyt \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============6623891891136571694=="
X-Spam-Status: No, score=-2.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============6623891891136571694==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="rNfmiXzHqk0="; charset=UTF-8

--rNfmiXzHqk0=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Frank Lichtenheld=2E

Y=
uriy Darnobyt has posted comments on this change by Frank Lichtenheld=2E ( =
https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2407?usp=3Demail )

Change subje=
ct: GHA: Maintenance update December 2026
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 2: Code-Review+2


-- 
To view, vis=
it https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2407?usp=3Demail
To unsubscri=
be, or for help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/=
settings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-Project: openvpn
G=
errit-Branch: master
Gerrit-Change-Id: I544c4fe0fe5a903b12332c9d67370c774f3=
5b943
Gerrit-Change-Number: 2407
Gerrit-PatchSet: 2
Gerrit-Owner: Frank Lic=
htenheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-open=
vpn@rfc2549=2Eorg>
Gerrit-Reviewer: Yuriy Darnobyt <yura=2Euddr@gmail=2Ecom=
>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit=
-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Attention: Fra=
nk Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Comment-Date: Fri, 04 Dec 2=
026 16:20:19 +0000
Gerrit-HasComments: No
Gerrit-Has-Labels: Yes

--rNfmiXzHqk0=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Frank Lichtenheld=2E </p>
<p>Yuriy Darn=
obyt has posted comments on this change by Frank Lichtenheld=2E</p><p>Patch=
 set 2:<span style=3D"border-radius: 3px; display: inline-block; margin: 0 =
2px; padding: 4px;background-color: #d4ffd4;">Code-Review +2</span></p><p><=
a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2407?usp=3Demail">View=
 Change</a></p><ul style=3D"list-style: none; padding: 0;"></ul><p>To view,=
 visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2407?usp=3Dema=
il">change 2407</a>=2E To unsubscribe, or for help writing mail filters, vi=
sit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">setting=
s</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><d=
iv itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction=
"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+=
/2407?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div>=
</div>

<div style=3D"display:none"> Gerrit-MessageType: comment </div>
<di=
v style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"disp=
lay:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit=
-Change-Id: I544c4fe0fe5a903b12332c9d67370c774f35b943 </div>
<div style=3D"=
display:none"> Gerrit-Change-Number: 2407 </div>
<div style=3D"display:none=
"> Gerrit-PatchSet: 2 </div>
<div style=3D"display:none"> Gerrit-Owner: Fra=
nk Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display=
:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </=
div>
<div style=3D"display:none"> Gerrit-Reviewer: Yuriy Darnobyt &lt;yura=
=2Euddr@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-CC: open=
vpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=
=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=
=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Frank Lich=
tenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none">=
 Gerrit-Comment-Date: Fri, 04 Dec 2026 16:20:19 +0000 </div>
<div style=3D"=
display:none"> Gerrit-HasComments: No </div>
<div style=3D"display:none"> G=
errit-Has-Labels: Yes </div>

</body></html>
--rNfmiXzHqk0=--


--===============6623891891136571694==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============6623891891136571694==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============6623891891136571694==--

