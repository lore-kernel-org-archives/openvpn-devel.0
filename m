Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53C7C606A31A
	for <openvpn-devel@archiver.kernel.org>; Thu, 24 Dec 2026 09:47:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=l8R6+0UO;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=FSZIIqV2;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=d19ysBY/;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=KtFo+9Z8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=CbCsCXZq2cIB54N21v2sBSKodAHu8PPf4hYpzFma1+U=; b=l8R6+0UOD0F0BBUymf1fGnbydQ
	1yTq8JVyo2Lx/5ycuyeUPt+WJkgBUN+qitpkTj3zvIyO9UQavnuidPaeDIcegg79345M3pFV1EbLD
	pJ4ja3ohJjtgEgb5WmxkruuoTvjUPNToGIdMjFaCTWGh1s+WrKJscuWZ5jCxXkzePZR0=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xgfPU-000000006TH-1uGL;
	Thu, 24 Dec 2026 09:46:56 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xgfPM-000000006Sw-3HQN
 for openvpn-devel@lists.sourceforge.net;
 Thu, 24 Dec 2026 09:46:48 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=SvwIWQO0MWqeqFg9ERFdif+aCRx8n+80jr3OTfM1QQQ=; b=FSZIIqV2PU5YrJJevR9wGsEmk+
 raGkrecGrPUoMYu+ZaubFjycEhDYwx0zfS0Enca4uCEDvq31TPbPrM7ZwPvJjwsLhTI0t3A6WJNyZ
 FfcOJ/sT2P8Ck7MOw+wrsx2awG0tWGzp0schnO5xDt1LUQOfNhd8bOpbXTMKU5UXUVEQ=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=SvwIWQO0MWqeqFg9ERFdif+aCRx8n+80jr3OTfM1QQQ=; b=d19ysBY/s8nANajV+KsUDqM7Qv
 mdgcNMP9gAYdwc+ORJEIAGFn3gq77DrI4Z2CY0r6vk7nrJPmaUEaLlMbZGqNXHRabsMUuK2CLA4dZ
 VwJT/QewA4ZY+Rsbg/y4dR1PS23bpGyuKcysjUml8EOV3KFgDduUiY08XOeYkimLw9ys=;
Received: from mail-wm1-f46.google.com ([209.85.128.46])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xgfPL-0000000056i-1kAs for openvpn-devel@lists.sourceforge.net;
 Thu, 24 Dec 2026 09:46:48 +0000
Received: by mail-wm1-f46.google.com with SMTP id
 5b1f17b1804b1-4bd46dde6e3so16169425e9.3
 for <openvpn-devel@lists.sourceforge.net>;
 Thu, 24 Dec 2026 01:46:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798105601; x=1798710401; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=SvwIWQO0MWqeqFg9ERFdif+aCRx8n+80jr3OTfM1QQQ=;
 b=KtFo+9Z8jN66THMFCZQg2kI0LzX0fDkgStA538iZjy3LIq90vHgg2GSWG/QDceFS09
 4Wz853bO4HQ4k15s3fM85RWt75YmKDn0XJkE7Cvwfd9vTP5sUi491vq/y413v8GvpVpu
 n+rskoPWYIfX5sOv5cCk6G/P8Gd8FKqy40mTXVbA19spAN9yRpVodmFPwALgfzIaU3/r
 TOraOxGYv6pRtgjh4vT7wwbCyaE/3LhdsqRNZGaFX/fa87//VxEZ8lYCeEqiIV+lpnIs
 W4K21l2ZLIzq1O4bkCtn2KMaxf0U5tT5vav279NLTP2rP5prcFzLa4zTRpcZoHunuKh2
 kJZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798105601; x=1798710401;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=SvwIWQO0MWqeqFg9ERFdif+aCRx8n+80jr3OTfM1QQQ=;
 b=FZ9moK647436e6M4BmG9m+4mP1b9zW02O8W1UyVsiMI+BzjsnhaJ7QicG3kxCAUKQN
 gKoauakDM8NVin0VWVHKv3cSaqrEUSYGBkCBTkqOT123IDRjSy70GjduW2i+aLJVvoht
 +zfSkztWs46paEVwYK+CCDvSjHKbkCtlIlNi1gYeMFLuYNX9HirlfPqGKdAUG2jBuhcn
 Qm+HaOKN9L3tUjGX7HoohV781GuTfv07jE6dSyzHY+dNPEXbYglbFlLlgrxUnIjqWBfP
 mY5lpbIMEmGFcGi5/aekmPBdXHaMBKM1gXS5FIXcz6F700T4BXggQl2KilLsW9wvKvB1
 Szng==
X-Forwarded-Encrypted: i=1;
 AL+hErFx7IFvXI89j9mrsjwqCFgVZNRCja445oeEml8AsLJSjlE0JQ8VNbmsclbG6If84BswHKLV9tTAkv58BqaE@lists.sourceforge.net
X-Gm-Message-State: AB4q+uE5WVOcAp/5ct3YjbdFKp+miifp/eBn50F+Sn8Q7mrMfnnpBaVK
 F7QcKQRQAzjOuLJHpfb/A9BbZ9HCo/cop873rY5BDueOU6nIERX5HHaNAwatuNi3IY9GKS6+lj4
 zRl44QnHpwXkKEtYaymj3hzQ1V9I8l36JtEYW0YVvrAIGd5asWMeTKKXaJi2d+q6ObgiR1XSMDD
 BD3aW/zw==
X-Gm-Gg: AZFdTZey6Mlq5WyopcvY+0Pq74425RU4jCT0QO2kPoC6JuDCl27x0d+H/tuCcsTZ4Bh
 YTAUlGGJymXfeHnc5oRx33gIzxSpST6B+k4TUAH9gpxaKkeHo6ptZ/PObtiZt7y28oMBcX2egl7
 1fGYtoBt8h0unqP3X9A7I+qGTBPRkQJmRATOYpFzyKOdd5VrDuRfSLLF0wJlamsYNTEae2gkUnN
 V5wLL5K2F+s5mpsyVO+PtZE4MzveMugOnPcUmtvFo4y2yeTzosGYSbvDmaJskcbVbshxV8trZXN
 JZz5VHNF/8kq4bi2SfWrW0Z50T2PE77pzjjzy3LxK11D/PyeXto0SxUA6/kiryZ0Ed7PpYkO30p
 9qV3g5mriuj96YXkIbfkFXhiDys3lmJnmH0hcuWHKcjv5KBvWn3/799nXGPmzX7I0uwNKw2H+bR
 bi3c4++YNLp7+LC0+m6g+OqiHBkzyEnasAvrRSb70NSxfHB3FJN67tVwxPzVNTqSbRV286YOBmz
 pdx1fzZhPEJR8Fx3pEGVOto2Y856Pb2ZdMg7GwEs0xTPc0B52otHFJbXUjcA5oblhfQ3iIHekV4
 nWVbnOn5kisxKjcOSG8lGcwWN0Q78oEjL9hqCS2D41qjZMVG9KUpaCYy8Wm7kSpvg4QOVSNV8qo
 H/PLyZngJJgaXXHKJ6FA65ySDy9BuUgIOQcLPcwdTLvNdTU9S3oF2Jx4MqnvPhiC97xPzfO4ywB
 5mFo0DYyfpu2w0Sr/LxtI6nP85EG7apkVzJedP3Q==
X-Received: by 2002:a05:600c:470d:b0:4bd:96bb:ce59 with SMTP id
 5b1f17b1804b1-4bdcf8e3af8mr146681845e9.26.1798105600637; 
 Thu, 24 Dec 2026 01:46:40 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4efae474099sm29801767f8f.1.2026.12.24.01.46.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 01:46:40 -0800 (PST)
X-Google-Original-From: "Steffan Karger (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Thu, 24 Dec 2026 09:46:39 +0000
To: Lev Stipakov <lstipakov@gmail.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 44
X-Gerrit-Change-Id: I5a7e9e13b9f9548b7ff717daae2b4a9cde3c06f2
X-Gerrit-Change-Number: 1747
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/1747?usp=email>
X-Gerrit-Commit: 23b3dff481b6a67eb2a11451c66e9982742bf9d8
X-Gerrit-Comment-Date: Thu, 24 Dec 2026 09:46:39 +0000
In-Reply-To: <gerrit.1782719911000.I5a7e9e13b9f9548b7ff717daae2b4a9cde3c06f2@gerrit.openvpn.net>
References: <gerrit.1782719911000.I5a7e9e13b9f9548b7ff717daae2b4a9cde3c06f2@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzgyNzE5OTExMDAwLkk1YTdlOWUxM2I5Zjk1NDhiN2ZmNzE3ZGFhZTJiNGE5Y2RlM2MwNmYyQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <a84d3effa62c5e6a08ba164a9ef96f6a41d691a0-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xgfPL-0000000056i-1kAs
Subject: [Openvpn-devel] [L] Change in openvpn[master]: probe: Add
 --server-probe to order client remotes by probe
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Steffan Karger \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: steffan@karger.me, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, ralf@mandelbit.com, lstipakov@gmail.com
Cc: "Steffan Karger \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============0707222225280139431=="
X-Spam-Status: No, score=-4.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============0707222225280139431==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="qq8bhpk75Fo="; charset=UTF-8

--qq8bhpk75Fo=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Lev Stipakov, Ralf Lici=
=2E

Steffan Karger has posted comments on this change by Lev Stipakov=2E (=
 https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747?usp=3Demail )

Change subj=
ect: probe: Add --server-probe to order client remotes by probe
=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 44: Code-Re=
view+2


-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747=
?usp=3Demail
To unsubscribe, or for help writing mail filters, visit https:=
//gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
=
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I5a7e9e13b9=
f9548b7ff717daae2b4a9cde3c06f2
Gerrit-Change-Number: 1747
Gerrit-PatchSet: =
44
Gerrit-Owner: Lev Stipakov <lstipakov@gmail=2Ecom>
Gerrit-Reviewer: Arne=
 Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Ralf Lici <ralf@mand=
elbit=2Ecom>
Gerrit-Reviewer: Steffan Karger <steffan@karger=2Eme>
Gerrit-C=
C: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention=
: Ralf Lici <ralf@mandelbit=2Ecom>
Gerrit-Attention: Lev Stipakov <lstipako=
v@gmail=2Ecom>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
=
Gerrit-Comment-Date: Thu, 24 Dec 2026 09:46:39 +0000
Gerrit-HasComments: No=

Gerrit-Has-Labels: Yes

--qq8bhpk75Fo=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Lev Stipakov, Ralf Lici=2E </p>
<p>Stef=
fan Karger has posted comments on this change by Lev Stipakov=2E</p><p>Patc=
h set 44:<span style=3D"border-radius: 3px; display: inline-block; margin: =
0 2px; padding: 4px;background-color: #d4ffd4;">Code-Review +2</span></p><p=
><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747?usp=3Demail">Vi=
ew Change</a></p><ul style=3D"list-style: none; padding: 0;"></ul><p>To vie=
w, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747?usp=3De=
mail">change 1747</a>=2E To unsubscribe, or for help writing mail filters, =
visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">setti=
ngs</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage">=
<div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewActi=
on"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn=
/+/1747?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></di=
v></div>

<div style=3D"display:none"> Gerrit-MessageType: comment </div>
<=
div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"di=
splay:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerr=
it-Change-Id: I5a7e9e13b9f9548b7ff717daae2b4a9cde3c06f2 </div>
<div style=
=3D"display:none"> Gerrit-Change-Number: 1747 </div>
<div style=3D"display:=
none"> Gerrit-PatchSet: 44 </div>
<div style=3D"display:none"> Gerrit-Owner=
: Lev Stipakov &lt;lstipakov@gmail=2Ecom&gt; </div>
<div style=3D"display:n=
one"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </di=
v>
<div style=3D"display:none"> Gerrit-Reviewer: Ralf Lici &lt;ralf@mandelb=
it=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Steffan K=
arger &lt;steffan@karger=2Eme&gt; </div>
<div style=3D"display:none"> Gerri=
t-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
=
<div style=3D"display:none"> Gerrit-Attention: Ralf Lici &lt;ralf@mandelbit=
=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Lev Stipak=
ov &lt;lstipakov@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit=
-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div sty=
le=3D"display:none"> Gerrit-Comment-Date: Thu, 24 Dec 2026 09:46:39 +0000 <=
/div>
<div style=3D"display:none"> Gerrit-HasComments: No </div>
<div style=
=3D"display:none"> Gerrit-Has-Labels: Yes </div>

</body></html>
--qq8bhpk75Fo=--


--===============0707222225280139431==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============0707222225280139431==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============0707222225280139431==--

