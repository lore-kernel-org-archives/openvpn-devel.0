Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F8B7606A6AE
	for <openvpn-devel@archiver.kernel.org>; Mon, 14 Dec 2026 16:05:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=XWooFQSf;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=FFezYXCa;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=WmYpJVIa;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=g9Unhjhj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=CgZqJMschzCkQX+S+fuNHMWQz5TCycZaUqkqZK0Tx7M=; b=XWooFQSfvIU7poWWMc4fEwkunF
	VH4BH5t1Rj6VgZTVXfnLQGXKqiNWpcMI18JX2GbI265Avx3lo6c/LygCU1Vn6xRZtOZDy5GxVjo/m
	Y3EVLkKhJ7yedHivRKMwDTVr0EMBrjv03kPVg6f49MtoqbnUxZRnMlY76JGmIC8coGu4=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xd8YP-000000004qV-06lW;
	Mon, 14 Dec 2026 16:05:33 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xd8YN-000000004qP-1r2Q
 for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 16:05:31 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=zovwHvcYRs7PrWYfmyBLB+gMF/+48tjFDCLJBbC/wKY=; b=FFezYXCaV22MSZ5cNe4nUw2xjv
 vFVFNUjieOO+IH7n7fE3O57yFo2ywcAIm1vu57o2+LXwKSax9Yg5Iiq8KD9dFLSPFLqYY9WRxcTgn
 SkpmdHtno4Sm0r3SKboni3Aa/4bCHmNzfFjCwPrXZot48YOZFvymMO91eAzaN8jiEyfY=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=zovwHvcYRs7PrWYfmyBLB+gMF/+48tjFDCLJBbC/wKY=; b=WmYpJVIaCMkPXhpXe8FEdaZx2W
 dVQMCHeKAY7DGIhQefxsr+R3uvvLXzMASGSJi1Ou6qU+saWLhMeygvMpWlfdecGu5glDY5vZoauml
 vN/vwaqNoO+Cs5fuVFoNyG/yR00jVlvIlUbP/bBhivNUBQUz5PWFaW1xmnd9F/7G3hBo=;
Received: from mail-wm1-f48.google.com ([209.85.128.48])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xd8YM-000000000g4-1htH for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 16:05:31 +0000
Received: by mail-wm1-f48.google.com with SMTP id
 5b1f17b1804b1-4bc2532ec42so30201905e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 14 Dec 2026 08:05:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797264324; x=1797869124; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=zovwHvcYRs7PrWYfmyBLB+gMF/+48tjFDCLJBbC/wKY=;
 b=g9Unhjhj9yczKWk2FQDwlMx0/zJWcc/kd2uaTR3srRqQHkz/caHHNPDy9+UmmlT1rD
 WRagMILfk8Xme/j0AXuWoGP4JNe4en67RYquu8/yB6GPVnQ3alOr42qGZ25BBaDrw/Xw
 Cvk3vYxl09kckqTe2KXdgRYaF4twduFBd7DFaqm8VBkGymp0E8s2DS2HOhhTRisVki81
 3b9UznyLXCAxhrnB3DhrpqDAcw9jVsLGg3OMlchYE4uCU2ASzR5Pn5gn3FSDwwbdzb28
 /sM/kLJo6CmYfk2KF63ubVGIfXE2v4Uz71h/XbMnYAhE5fmITNU7GVST805Al2uQ+unH
 prbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797264324; x=1797869124;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=zovwHvcYRs7PrWYfmyBLB+gMF/+48tjFDCLJBbC/wKY=;
 b=qwzp3pnlxGWt1BtUndeS5q0CVmVpVd1qfr9ngcw/BitItAASXZ3RwoPMgmJo1DCgoU
 apW2wRDqMu7h8EG/h95PrUznRiO9fxp6iPyGPsFGuqKb8wUdSD2q1OMf5uOhV+Q9woyv
 lUCFNvqr9/4aAWuYsqOC+io9XvRTpmXyOkpWDcZLxuLm1cIwU6+EbKW3oT1jAuo5kiai
 2LvfNhk0uIIOwkiq28CHhCkgVn1Ok8btcSLgKMNqfm4g0vHdfdecR9mhUihcNOeL/8IF
 oOyey4w6cjwtxIwLjEIG4ozMTosM55fnrDdghU0HVRkeenmvk8KX+c7jkgxvTvSpjqYp
 e2Vw==
X-Forwarded-Encrypted: i=1;
 AL+hErFjn9cgW8Q3gSdtHwHO5XS+S0W4fc+CeRJkRbi15fAwnFR3dNRUoXOqa4kIHjGcSeoTyJ8XAtHFgeUBxqDi@lists.sourceforge.net
X-Gm-Message-State: APuU4Z+n5Mvi849r7+BtfRFkLwMPf9/UP6uhhbht/swWlQ9JxU07GcKb
 k3xs2nVSb2rDgSSzbf4LdeGleoD+F/7mSw8ok/cQ/aLn26EXp7yRZ7l1M+jCiZmHZTRKSXhsmq8
 RgS4JB71DXOCXJxHwl+UjCJ0UsDLtKBvjmQDWjOzPDo3QOGurAB9T+BrObTxI0xN2ReKe
X-Gm-Gg: AZFdTZf74TRz/6aiT3ad2DmrzFb3lwWLjddjOUwLYeOdzSmWmaVRgX7brIuWTu36NhL
 3INO2NTNpeaAEiAfPzRnBI4MLIw1Dbo0gShbQsQV1e8mlqO8WpR4PmMcZIY8V68qe8PV6jSxx8I
 kxVQHvPp8v91HyNZX/HXZkOCwxe4tuZbSR8Kd6TsoHJoRrxUdqGgwAFXcqV/bPsHDFAuNfR0bBp
 0/fZi/mQNOwNm+2HoKIb5//y/SvHfZNsXSBL+5L53HeXJcBxKJ39AM2wDhc4Mfu5XX/hixC2Zwk
 09C04cbfZjFpxcahTM0PENjQku3NYaOZ1PwFBTMkVx9WuGLAymx+xZ/mmfy/bFxNh2zKMKR4K8k
 Jq7gEQbYA1ud1jlNeJDzS2m1Rk5Tl7DDdmaZGRYABoBVTXdbPVNo+L4aJiXz9ioyIIzeD6GFHq4
 NyqAVF+gEveJVM/Ta/+Og1mBrHKH0n57BeU71chas0LdbAnDwryqy+BUhpJVECZhV8Pn/hseg7T
 gsgWhpNmseXjXV4OQynAIguCfOzvcDGH/O/jAbKNQYbW8f8e3a+HFljTVQEj2tFr938aazI9mHa
 d0T4VXsU0fc2VqnAbWB1MK96nEDPD7tPTFppIB/R5GXu49tyH3xm0D6upWZ+fksQQa5Yn4bjW7E
 sMz5ACkxtRNiDiAugTFly4QacEkFXwsRwDUH9kBIAxMSR732426toFUU/pPSE8bPZTvn6/CsOgf
 JzC7abPBVw2G+9SDUwULmWJ7zYnQW67zXGdbY9+Q==
X-Received: by 2002:a05:600c:83c9:b0:4bc:8888:bef8 with SMTP id
 5b1f17b1804b1-4bc88d50b55mr87091635e9.35.1797264322666; 
 Mon, 14 Dec 2026 08:05:22 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd897b559fsm7338255e9.13.2026.12.14.08.05.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 08:05:22 -0800 (PST)
X-Google-Original-From: "Frank Lichtenheld (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 14 Dec 2026 16:05:21 +0000
To: Aravind O R <aravindor@gmail.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: Ibd7347fbff1c491a78a4c7c78b57b47095e484f3
X-Gerrit-Change-Number: 2426
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2426?usp=email>
X-Gerrit-Commit: dee505899ce1f7f9e4ccba20b8c32ea530a71602
X-Gerrit-Comment-Date: Mon, 14 Dec 2026 16:05:21 +0000
In-Reply-To: <gerrit.1797242933000.Ibd7347fbff1c491a78a4c7c78b57b47095e484f3@gerrit.openvpn.net>
References: <gerrit.1797242933000.Ibd7347fbff1c491a78a4c7c78b57b47095e484f3@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3MjQyOTMzMDAwLkliZDczNDdmYmZmMWM0OTFhNzhhNGM3Yzc4YjU3YjQ3MDk1ZTQ4NGYzQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <257936ef0eaf8cd18a0e95f763a87c243325e24f-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xd8YM-000000000g4-1htH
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
Content-Type: multipart/mixed; boundary="===============4160380234779390847=="
X-Spam-Status: No, score=-4.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============4160380234779390847==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="TCSGx369c0M="; charset=UTF-8

--TCSGx369c0M=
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


Patch Set 2:

(1 comment)

Patchset:

PS2: 
I=
 created patches for two of the three problems you mentioned (see 2428 and =
2429)



-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2426=
?usp=3Demail
To unsubscribe, or for help writing mail filters, visit https:=
//gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
=
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Ibd7347fbff=
1c491a78a4c7c78b57b47095e484f3
Gerrit-Change-Number: 2426
Gerrit-PatchSet: =
2
Gerrit-Owner: Aravind O R <aravindor@gmail=2Ecom>
Gerrit-Reviewer: Arne S=
chwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Frank Lichtenheld <fra=
nk@lichtenheld=2Ecom>
Gerrit-CC: Gert Doering <gert@greenie=2Emuc=2Ede>
Ger=
rit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Atte=
ntion: Aravind O R <aravindor@gmail=2Ecom>
Gerrit-Attention: Arne Schwabe <=
arne-openvpn@rfc2549=2Eorg>
Gerrit-Comment-Date: Mon, 14 Dec 2026 16:05:21 =
+0000
Gerrit-HasComments: Yes
Gerrit-Has-Labels: No

--TCSGx369c0M=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Aravind O R, Arne Schwabe=2E </p>
<p>Frank Lichtenhel=
d has posted comments on this change by Aravind O R=2E</p><p><a href=3D"htt=
ps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2426?usp=3Demail">View Change</a></=
p><p>1 comment:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D=
"margin: 0; padding: 0;"><p>Patchset:</p><ul style=3D"list-style: none; pad=
ding: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-=
bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2426?ta=
b=3Dcomments&amp;usp=3Demail">Patch Set #2:</a> </p><p class=3D"blocks" sty=
le=3D"white-space: pre-wrap; word-wrap: break-word;">I created patches for =
two of the three problems you mentioned (see 2428 and 2429)</p></li></ul></=
li></ul><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openv=
pn/+/2426?usp=3Demail">change 2426</a>=2E To unsubscribe, or for help writi=
ng mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?u=
sp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eo=
rg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://sche=
ma=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvp=
n=2Enet/c/openvpn/+/2426?usp=3Demail"/><meta itemprop=3D"name" content=3D"V=
iew Change"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType:=
 comment </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>=

<div style=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"di=
splay:none"> Gerrit-Change-Id: Ibd7347fbff1c491a78a4c7c78b57b47095e484f3 </=
div>
<div style=3D"display:none"> Gerrit-Change-Number: 2426 </div>
<div st=
yle=3D"display:none"> Gerrit-PatchSet: 2 </div>
<div style=3D"display:none"=
> Gerrit-Owner: Aravind O R &lt;aravindor@gmail=2Ecom&gt; </div>
<div style=
=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=
=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Frank Licht=
enheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> =
Gerrit-CC: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div style=
=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourc=
eforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arav=
ind O R &lt;aravindor@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> G=
errit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<di=
v style=3D"display:none"> Gerrit-Comment-Date: Mon, 14 Dec 2026 16:05:21 +0=
000 </div>
<div style=3D"display:none"> Gerrit-HasComments: Yes </div>
<div=
 style=3D"display:none"> Gerrit-Has-Labels: No </div>

</body></html>
--TCSGx369c0M=--


--===============4160380234779390847==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============4160380234779390847==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============4160380234779390847==--

