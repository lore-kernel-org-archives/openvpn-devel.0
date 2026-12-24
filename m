Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88999606A31A
	for <openvpn-devel@archiver.kernel.org>; Thu, 24 Dec 2026 10:02:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=nKgKO7pE;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=bqMv+gww;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Q2NwxvQO;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=Xr/Q1HA9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ZxZproTpQZSL2XFJHh5Tim+PH+wj0+eAgH5NdLiim2I=; b=nKgKO7pEj9JLgPe2yaQbEu3dTe
	3+2P+XAf3lw8FEUwXtrefg5jcoM2PEJvOW/xU+U/MoSYqE5ZbCYv9ooleNFWR+3bUgUOE9U+gQZrp
	SR0eJa/OAgJNUyOZZ/4CBVdOkQ9jwXXtzQrJryEucTDDM/j62rEp4oLP3Ibw7IJQ/k4U=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xgfew-000000002AX-3Jjv;
	Thu, 24 Dec 2026 10:02:54 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xgfev-000000002AP-1jen
 for openvpn-devel@lists.sourceforge.net;
 Thu, 24 Dec 2026 10:02:53 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=ixHcvYnXekVHb0ww+P2qY4kH8N3gHxCclAEeqM24AQs=; b=bqMv+gwwVQ0Icd/Ouj3DY/mNCN
 XMEtnBtAU+4gwvzleU3mu0Tb0Br/ftKH43TAizQaV/WPlhmldKYPmzVy7C3dnwACv8eSB8iYH8wc0
 v2ZhXxnsLx0/G+1TIO4fg3NyEfuEBw9c+Wo8JAvfD1+HpwGg6xSGh8x3qB2sokdjZVko=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=ixHcvYnXekVHb0ww+P2qY4kH8N3gHxCclAEeqM24AQs=; b=Q2NwxvQOWMO2MChOLGDnDbcJar
 58muZqO1TUWkxeWu1ZL+deG8eVI0BRcju32KmYZYiJmmPyf//doq53xgqg40Ir1nWHWqmEY4EbOuW
 va/ZpP/Wx75BFGo75jfrkCmsveuUnkyKHWzLrNTd2vsZr5GfS+912q6dm7sWfVM21khI=;
Received: from mail-wm1-f50.google.com ([209.85.128.50])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xgfes-000000000Vw-3NO8 for openvpn-devel@lists.sourceforge.net;
 Thu, 24 Dec 2026 10:02:52 +0000
Received: by mail-wm1-f50.google.com with SMTP id
 5b1f17b1804b1-4bba5e17cbeso22273695e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Thu, 24 Dec 2026 02:02:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798106564; x=1798711364; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=ixHcvYnXekVHb0ww+P2qY4kH8N3gHxCclAEeqM24AQs=;
 b=Xr/Q1HA9BvkDB/HhIch+7X3YtsdGOPylfDs8Mcio3O35sCnValKW1soyXLubbT5LMa
 jSsBse8t9D104ZBghuEjI5BSAGqELA0Yozwf++x4rgeXEk1plOT4T7VmOhXpXLUrxHkT
 wpN6XYtRfd3Yzs+Gx89b+U8IisQikLRtRxLCukit6Cxh2eMiwHIApHP17Lmf5EGnQipd
 KEuX3D3y6rXaqgjMVw5dIva/KArXVDw3W2esB0e0EzfXjFw1DANa5pBMZTac44zxmDiq
 8wWFMEtC6eYtdoRGJ6kot1l+cSLqdzBIMYtgScWqnHwt/DsHXjLe/Y7M9sNR9O74W1kR
 VXBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798106564; x=1798711364;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=ixHcvYnXekVHb0ww+P2qY4kH8N3gHxCclAEeqM24AQs=;
 b=EFiW5hnmjLkPX3ZgAbfOvCBZG6RoF2cesb21L5+buVjL1+6JOztIc4g+JBCUm2/jx8
 N/0LUu+qOsNZIHF2cSoPo0szM0qUkMBO6b6yOHMtolQH/VheuHfG6qvYXrC8rXeYhCZD
 8pqStQpVd9ZsiwxQAE6egMYeVkRD3R9rq9c2YkBwpNFbazjBzLKka1nxikJnrmAiFBJE
 lyIij2wC14ALbx61a9u+fAYzqUa+469D+sgvW8FQgDKCrbmq75EvacUySxllpvNioa92
 ODChHjdF0rRFvwVBt1ypFVCFsQvPmYoDQ57TFOhYqtOrmBF/vCUzo9PTBTaKy0cdBlcx
 d+Gg==
X-Forwarded-Encrypted: i=1;
 AL+hErFAOfF4yzoFeCgTtZSotR930vTJtEdO1SzJE2BpMPnQyylRFh2Xo5FjjhGUwS5F6CfPSaRHGZ4onSzAYY7U@lists.sourceforge.net
X-Gm-Message-State: AB4q+uHetDnOPfqIFE24sy7HJ8pnupRdt1tIXogshAMtZSATb16BVJKK
 A7hFfxTquF/UQShc8/hC1+3gN/3bOYmu/R02wuR4SXq/FgdZfSP2yi35wSAJXKkom1WFdz/MCFh
 Od5s8QwkbM2M89IdtjAyt9kUChmhidTgPm+dtiYYYEfMU6KbvxY9YtjwoJhGNNPa//gKj
X-Gm-Gg: AZFdTZfFeN83Q0dsRA1Y3RBRkaIS4gX5oQk6uvjwCVrgh5FXIBqpcZvCoWD01uiCFUu
 aGTUKUnquYcTzwS0Q967g62dKBZoSMDULStePzUdmE5Z6HCiscamElrUl2EO5I1cINWht57Ev7k
 IUptlbV65AY9KaDeTI2pfqXtG+c7HtC1eRABX0djjV1qolfBP1AIhtDKw38LSF1qxCiA8bFzQ+6
 RwUlSa10fUrG0w2QWn70dW3+blTiPkBKcq0XiVEy062QNAja4PEaPC0KtGHjvfnT7SA+r5U28+6
 lVIA/dyMxlgSNgqE+OKu4Wk9dyk8kaUS/+GRB8vsNgfJePJREag5PKvtylKjKpr+EtCeUc15CE+
 udqIvjGSIkJuOy6wyA3rBCE1sUsPNuiWDTI/luX+NnnBGMW7jBGtvSW6UinN7zG6ZZO/mbXD5z8
 J0YXBHjDj104UIJyqF4pH4NYZz6JuODe8blZo51FiEX1BbU27Ku4no3RtSDSj7in3rIIQVaFnGZ
 eMmCmOuE0yMfbgcG7rl2kkjfU00qRHp3EOds69jZUcg0SQlJKgVfLi6RPdzrE1AUCqP0UxwIVYW
 jYTWadDDn7b65FUKlYgJj9o+z12BvdQMz2nyH+Qh1NIkPOV9OV52BczC7JsGjGs4n3M2264g/B6
 P3SyLzRpkeSRo7meKXrrAGxo/855mUSRFNCOT8i5gRmKTCu4LhPOQW9sMILbqwncVqrVSu1Jy6k
 cjGJ9+aSYxm8QgdOa76rj2w6/KuR9RY/mOnuoC1ELyZhVNNjuQxJ+kD8+IynY=
X-Received: by 2002:a05:600c:a316:b0:4bd:828c:22fc with SMTP id
 5b1f17b1804b1-4bdcf85c5e6mr106332445e9.3.1798106563950; 
 Thu, 24 Dec 2026 02:02:43 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bda4ad9a82sm301174525e9.3.2026.12.24.02.02.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 02:02:43 -0800 (PST)
X-Google-Original-From: "Steffan Karger (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Thu, 24 Dec 2026 10:02:42 +0000
To: Lev Stipakov <lstipakov@gmail.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 37
X-Gerrit-Change-Id: I375a41749060b7d006647bc27002c55436c8a8bb
X-Gerrit-Change-Number: 1748
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/1748?usp=email>
X-Gerrit-Commit: 8e3ec8529de897c34e53cbda81b40242c47cf8ec
X-Gerrit-Comment-Date: Thu, 24 Dec 2026 10:02:42 +0000
In-Reply-To: <gerrit.1782719911000.I375a41749060b7d006647bc27002c55436c8a8bb@gerrit.openvpn.net>
References: <gerrit.1782719911000.I375a41749060b7d006647bc27002c55436c8a8bb@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzgyNzE5OTExMDAwLkkzNzVhNDE3NDkwNjBiN2QwMDY2NDdiYzI3MDAyYzU1NDM2YzhhOGJiQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <a2b041a40b78403b95536fa48d13feb861fe01e4-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xgfes-000000000Vw-3NO8
Subject: [Openvpn-devel] [M] Change in openvpn[master]: probe: Measure probe
 RTT and add max-latency-diff to --server-probe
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
Content-Type: multipart/mixed; boundary="===============3256698532500349170=="
X-Spam-Status: No, score=-4.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3256698532500349170==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="vC0M/VQNa9g="; charset=UTF-8

--vC0M/VQNa9g=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Lev Stipakov, Ralf Lici=
=2E

Steffan Karger has posted comments on this change by Lev Stipakov=2E (=
 https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1748?usp=3Demail )

Change subj=
ect: probe: Measure probe RTT and add max-latency-diff to --server-probe
=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 37=
: Code-Review+2


-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openv=
pn/+/1748?usp=3Demail
To unsubscribe, or for help writing mail filters, vis=
it https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType:=
 comment
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I3=
75a41749060b7d006647bc27002c55436c8a8bb
Gerrit-Change-Number: 1748
Gerrit-P=
atchSet: 37
Gerrit-Owner: Lev Stipakov <lstipakov@gmail=2Ecom>
Gerrit-Revie=
wer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Ralf Lici <=
ralf@mandelbit=2Ecom>
Gerrit-Reviewer: Steffan Karger <steffan@karger=2Eme>=

Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-=
Attention: Ralf Lici <ralf@mandelbit=2Ecom>
Gerrit-Attention: Lev Stipakov =
<lstipakov@gmail=2Ecom>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc254=
9=2Eorg>
Gerrit-Comment-Date: Thu, 24 Dec 2026 10:02:42 +0000
Gerrit-HasCom=
ments: No
Gerrit-Has-Labels: Yes

--vC0M/VQNa9g=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Lev Stipakov, Ralf Lici=2E </p>
<p>Stef=
fan Karger has posted comments on this change by Lev Stipakov=2E</p><p>Patc=
h set 37:<span style=3D"border-radius: 3px; display: inline-block; margin: =
0 2px; padding: 4px;background-color: #d4ffd4;">Code-Review +2</span></p><p=
><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1748?usp=3Demail">Vi=
ew Change</a></p><ul style=3D"list-style: none; padding: 0;"></ul><p>To vie=
w, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1748?usp=3De=
mail">change 1748</a>=2E To unsubscribe, or for help writing mail filters, =
visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">setti=
ngs</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage">=
<div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewActi=
on"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn=
/+/1748?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></di=
v></div>

<div style=3D"display:none"> Gerrit-MessageType: comment </div>
<=
div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"di=
splay:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerr=
it-Change-Id: I375a41749060b7d006647bc27002c55436c8a8bb </div>
<div style=
=3D"display:none"> Gerrit-Change-Number: 1748 </div>
<div style=3D"display:=
none"> Gerrit-PatchSet: 37 </div>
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
le=3D"display:none"> Gerrit-Comment-Date: Thu, 24 Dec 2026 10:02:42 +0000 <=
/div>
<div style=3D"display:none"> Gerrit-HasComments: No </div>
<div style=
=3D"display:none"> Gerrit-Has-Labels: Yes </div>

</body></html>
--vC0M/VQNa9g=--


--===============3256698532500349170==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============3256698532500349170==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============3256698532500349170==--

