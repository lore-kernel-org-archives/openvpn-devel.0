Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB4F3606A327
	for <openvpn-devel@archiver.kernel.org>; Mon, 14 Dec 2026 13:53:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=VDJjl4f5;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=e0SixqK5;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=I9dinMR9;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=E1kYrXNG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=4Bp34DdwX/KdbZ8+aF89ZExAnE0IiiV4dTAG6q4pwDI=; b=VDJjl4f5vtT5Wkcn9nqVjudi3K
	H5a+GCCnze7tozOn9BaUhObVnP7EEhW6ijI3Wd7KyDIsZbG+nLkVTTaAzeKmThVy/opqzLPFGvkNz
	KBNrkNMV6UHsvqvPxXLYfQxedlGtdXO1FEojD9P5bGR0sASC5uFk7MwM4YDWuxpMki4s=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xd6US-0000000010B-3Zo3;
	Mon, 14 Dec 2026 13:53:20 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xd6UR-00000000104-2Eky
 for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 13:53:19 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=+5PhDj4gxVN0371ZvhUUeptkW21dCB+Y4yoPeBtp06s=; b=e0SixqK5j3uSMoQ485/PGUYi3T
 BBzsGaBo5chkodry7BYSSg9kl475L+x99hP7+fHrlHJ0aBVPaEMYrN2bQ7smTgg+3ZvjUuHXPz6vi
 czfpPr8kf4oNwTkERRTf7h2olwqJ4CKJtDvNiNpX/holRiYS3zStnzcZmw/2nQD1kNYs=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=+5PhDj4gxVN0371ZvhUUeptkW21dCB+Y4yoPeBtp06s=; b=I9dinMR9QtzigE7FawVwvPJw0v
 o6qnts8NuMteYnNFdKGvxqL2zb8+SoMQdzUKD5qPMBzraNYHIJaYVl+mhnfGpsW/oxZ9NTbQyRTXI
 Q5Ujrz1mesU8zhueSXuiPR7ScCT5UI1TjdJErNfBkpEK4JFZbhGC78848HrlwOHnXt3w=;
Received: from mail-wr1-f46.google.com ([209.85.221.46])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xd6UQ-000000000Tm-0VHt for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 13:53:19 +0000
Received: by mail-wr1-f46.google.com with SMTP id
 ffacd0b85a97d-498f5fa5103so2013373f8f.2
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 14 Dec 2026 05:53:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797256391; x=1797861191; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=+5PhDj4gxVN0371ZvhUUeptkW21dCB+Y4yoPeBtp06s=;
 b=E1kYrXNGraBA153edcR4PPSmzSpsskbq28Dw9zSpUNXd6cLVdmPFPajKFMLZtpgDk5
 r0kcTT/CLCn7apPGu8jbXqDWyoREiQ/rZSLIPjq/igJLKWwWA0lXfxLu1ueJMF2STtoG
 WFh1+Gzs0Ec01uY23+RRwh81WnZ0qV2991ZtqBj1OiklH63AHV6Q9P7Odln6U93/nzbK
 ruUYiO93+8FE15Pe/KSOikkOh69rkvvhvnaayrz9Csr+Mv2IE3K7EfUDRbSQxvqJYcwb
 cD44PUClj9Vlc+L9hst/jI/H3ddS3PsvY38P/SgAaznS0BRVFIUD5xpHQQ22eoFzJBdf
 VNGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797256391; x=1797861191;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=+5PhDj4gxVN0371ZvhUUeptkW21dCB+Y4yoPeBtp06s=;
 b=1rJTwfbQrgA15IZX6Fo37lh9hugOAxqJOzVZBD2b2Koicj/n7VxbdG/ko9itp4Zt0u
 vtPBCtL3GcA05H2q+Zns3Ydh+tENZk31GHNw1VXL99sXWD0DBmz6ra8PAu5gL/FpUbAf
 TEJOxwn8suvgwF3OBID3/uR+s71Q+8V+GyGJejt0jignLiwAnj4mjB5rOJ8U7ZLn5emG
 0jP5IRmdVYpHgqhfiPUY/LurmFZgS/kiNTXUQfEE4M2OTOTc4dj7GQjZhZLL5czk+13Z
 NvQHHpJnpt5jc6g/4YRXd1qZNBWVINSO7VqEumMqCawbBqgMCZdHwhHZQBsPC73Cj2Gf
 O0og==
X-Forwarded-Encrypted: i=1;
 AL+hErHg52mRoE0ViIPVFHfB572/rN6icKU3VK4cfrGHObwO/w6EoFG8Tb83kH/VdXRZ0nMUUdOog2n7FdkEit9D@lists.sourceforge.net
X-Gm-Message-State: AB4q+uHjOhUPcSe3D+cy0RPtPwbnb55t0H2dQQmA3phPz6KK96Sw4T2f
 D7L5r6iqgkP+HQQ5JPHTANZgDeyh8h7+Zhh4PZF6+VETkbmkX6shxWBEX1VpFfquZfL1ebS2FrZ
 Xhwvfn1dOfaW+yLMiOYif1x1Eo4lrHo1Vc246Vor0WTNrhVchFSkAgGpHjeNWHU8W8SlLDyBMVB
 KmW7JnWw==
X-Gm-Gg: AZFdTZfRCgZywy/WwLHgf0PvROxLksRqSFR9OXypYH0OHs8K6my7pcEzA1foDCTC1iz
 VlyfMJ4nHiNoeVVgteUmOTcut5TxgxIHjhodPDW7Q7anvcJPeTUk7jpgrbW7Q96Yxra6oEXPctS
 erpLrSjZOqGTFiGfIeeEyDh+QiP2r6Qyu8hI/tcuAj8cstYPlI5yxDzLHiaM/El3PovqwwDbS1A
 10Mr8iv0m2L9QtXQGA1ZI2iAFIsASzKrkcEab0hNrTJQF28eD4iEqm1L17eA1hKaWrO853Nv2Ze
 w0aSKgKR+FDkS2hGug/B0FyqnXp95yWRvPFgTpbP961kLhdDDQR2FoK1OkrnoHgqSkzWYvsGqt6
 qJSqInLECM0RwaWFGsUt0Uwv5ZCRWlEn6QuJUfAYoDxW5MeAmY/xrfAErj2wguKvzgNqetBV5MJ
 5vV4Rc4tF9DG/wRiwyY3TIPGhmvC4bmYr7rPQsSq70sRzqF/QuEvFnx/Xv+A7ce6W9gPp0eGp//
 sDjEH48Qnydh9DN2it044Z8kECRXzVCIZyfwYk+D/wT6anLy8PNj+HikyoxHPiyIzOhVUfP3pfT
 znaYGCu2A4BZogkjsvVSNz5UMf361dSUj31nuriEJH2Bsv3wS6TfG1eD29d19NlnnkiVYtWPbMs
 eU8LAz0uEITeCFj2dOFwzU7YkCafmQvoCM2ovdomOOmjjHOAEH1Dm6AvIQ4MQu8cZde/5c5YcTh
 nzzVEEeU58IdaKzpH4UeHL+LzGyu8INosnKz8TylA=
X-Received: by 2002:a05:6000:1869:b0:49c:192f:cf20 with SMTP id
 ffacd0b85a97d-4e557100690mr10931264f8f.6.1797256390338; 
 Mon, 14 Dec 2026 05:53:10 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e64c2093d2sm11888037f8f.14.2026.12.14.05.53.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 05:53:10 -0800 (PST)
X-Google-Original-From: "Frank Lichtenheld (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 14 Dec 2026 13:53:08 +0000
To: Aravind O R <aravindor@gmail.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: Ibd7347fbff1c491a78a4c7c78b57b47095e484f3
X-Gerrit-Change-Number: 2426
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2426?usp=email>
X-Gerrit-Commit: dee505899ce1f7f9e4ccba20b8c32ea530a71602
X-Gerrit-Comment-Date: Mon, 14 Dec 2026 13:53:08 +0000
In-Reply-To: <gerrit.1797242933000.Ibd7347fbff1c491a78a4c7c78b57b47095e484f3@gerrit.openvpn.net>
References: <gerrit.1797242933000.Ibd7347fbff1c491a78a4c7c78b57b47095e484f3@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3MjQyOTMzMDAwLkliZDczNDdmYmZmMWM0OTFhNzhhNGM3Yzc4YjU3YjQ3MDk1ZTQ4NGYzQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <85be6a196e71ceb37922efc727ee5fc009e862b3-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xd6UQ-000000000Tm-0VHt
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
Content-Type: multipart/mixed; boundary="===============8682438215838253348=="
X-Spam-Status: No, score=-4.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============8682438215838253348==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="Wx1/0Lz1lUc="; charset=UTF-8

--Wx1/0Lz1lUc=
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


Patch Set 2: Build-Request+1


-- 
To view, v=
isit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2426?usp=3Demail
To unsubsc=
ribe, or for help writing mail filters, visit https://gerrit=2Eopenvpn=2Ene=
t/settings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-Project: openvpn=

Gerrit-Branch: master
Gerrit-Change-Id: Ibd7347fbff1c491a78a4c7c78b57b4709=
5e484f3
Gerrit-Change-Number: 2426
Gerrit-PatchSet: 2
Gerrit-Owner: Aravind=
 O R <aravindor@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rf=
c2549=2Eorg>
Gerrit-Reviewer: Frank Lichtenheld <frank@lichtenheld=2Ecom>
G=
errit-CC: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit-CC: openvpn-devel <=
openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Aravind O R <ara=
vindor@gmail=2Ecom>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2E=
org>
Gerrit-Comment-Date: Mon, 14 Dec 2026 13:53:08 +0000
Gerrit-HasComment=
s: No
Gerrit-Has-Labels: Yes

--Wx1/0Lz1lUc=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Aravind O R, Arne Schwabe=2E </p>
<p>Frank Lichtenhel=
d has posted comments on this change by Aravind O R=2E</p><p>Patch set 2:<s=
pan style=3D"border-radius: 3px; display: inline-block; margin: 0 2px; padd=
ing: 4px;background-color: #d4ffd4;">Build-Request +1</span></p><p><a href=
=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2426?usp=3Demail">View Chang=
e</a></p><ul style=3D"list-style: none; padding: 0;"></ul><p>To view, visit=
 <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2426?usp=3Demail">ch=
ange 2426</a>=2E To unsubscribe, or for help writing mail filters, visit <a=
 href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=
=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div it=
emscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><li=
nk itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2426=
?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div=
>

<div style=3D"display:none"> Gerrit-MessageType: comment </div>
<div sty=
le=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:n=
one"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Chan=
ge-Id: Ibd7347fbff1c491a78a4c7c78b57b47095e484f3 </div>
<div style=3D"displ=
ay:none"> Gerrit-Change-Number: 2426 </div>
<div style=3D"display:none"> Ge=
rrit-PatchSet: 2 </div>
<div style=3D"display:none"> Gerrit-Owner: Aravind =
O R &lt;aravindor@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Gerri=
t-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div sty=
le=3D"display:none"> Gerrit-Reviewer: Frank Lichtenheld &lt;frank@lichtenhe=
ld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-CC: Gert Doering &l=
t;gert@greenie=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"> Gerrit-CC=
: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div=
 style=3D"display:none"> Gerrit-Attention: Aravind O R &lt;aravindor@gmail=
=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwa=
be &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> G=
errit-Comment-Date: Mon, 14 Dec 2026 13:53:08 +0000 </div>
<div style=3D"di=
splay:none"> Gerrit-HasComments: No </div>
<div style=3D"display:none"> Ger=
rit-Has-Labels: Yes </div>

</body></html>
--Wx1/0Lz1lUc=--


--===============8682438215838253348==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============8682438215838253348==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============8682438215838253348==--

