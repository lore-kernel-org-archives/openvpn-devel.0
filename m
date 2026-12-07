Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3998C606A6AC
	for <openvpn-devel@archiver.kernel.org>; Mon,  7 Dec 2026 13:39:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=REtLtge0;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=RItqnkok;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=XPYbYlMZ;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=Gt7JN+t+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=4arrjMsQMPPUZNuPmCCPbzplOJtInrNmRuGCJbOnCvI=; b=REtLtge0uRc3Ga2PdVd4EqC8Ad
	1BSz+GN+HjoGqC9nCaqqPj3BFiDTHK2hlsB+8mvWxUJHtZobSGynf9y33M/YDPkCQBbURWTgNJdso
	FYxt9wy+V6mVhNUxFa68Pu2X0/tkKBKKecc3l89GRwJNpzxY1l3VIHWrf2QcBPbkYfaQ=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xaYwd-0000000049s-3xP8;
	Mon, 07 Dec 2026 13:39:55 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xaYwc-0000000049l-3wcm
 for openvpn-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 13:39:54 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=o5qCjXxcELyu1nl5LMtG7XXLWhE+LwsmW1OvEnE8/Us=; b=RItqnkoku/rCp/dlj8lVCya3WV
 ej/O16VD99xrd0O0IvCW7DwMcDr4FVCBx9zDZ4rBk+z7QSKhfUP0BxrMQUpb4vTt6l5ZiU/pkX6As
 THYM9lqAJVlkorSQnqbDocJPfJw3ohT2fzy2kp9ZKdx1f6V5M+8viK5Y5nW+qzKOgXBg=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=o5qCjXxcELyu1nl5LMtG7XXLWhE+LwsmW1OvEnE8/Us=; b=XPYbYlMZfCmpoJM6ouqN/dH4j+
 aUPMBsv6qYwHGRHUd9FgBo+hHhaRQdgdyZAXQgf2fsqslr9mLczEX+N83NxWZBgNq+TROAb8whvDc
 bQyLszlFeR3yglrnfqCPIvu6uGAB3VivndTd56UT1VWAOaBUYnDet6KlFsqy6vQPkBQg=;
Received: from mail-wr1-f47.google.com ([209.85.221.47])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xaYwb-000000004RX-1V73 for openvpn-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 13:39:54 +0000
Received: by mail-wr1-f47.google.com with SMTP id
 ffacd0b85a97d-4a9be758734so2733474f8f.1
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 07 Dec 2026 05:39:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796650787; x=1797255587; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=o5qCjXxcELyu1nl5LMtG7XXLWhE+LwsmW1OvEnE8/Us=;
 b=Gt7JN+t+OCiElQ12TD3a1Fs7XSwSCrbP5fI9fEYrNJTozh9rlu8BVBSWSot8AfOudQ
 qD7PkRIKvAeYY4ITtlOC6agENo6KfvyrMwio1EFfADr3ZRYVuCB/tTAF2X2u21NpQZ5V
 msLk7yxw3mbKQz00/QQ8F+6QyzaOtyAl5UrQ89IAW0yYGay1nQVv3Gr71dnCThDxnXRV
 H3btsNW4tt8C7n8Cpv20MK3v40xVvyh8Moist+jD7GEU7JZLiNrwBogFKRRtK2zvQJug
 Rsvzy/hmg3ygh/76SxVb1jA+LGhw+PhFwCK7Kr+XztdOglv7AD9+Va1NgNl0zFBYnLwW
 lV8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796650787; x=1797255587;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=o5qCjXxcELyu1nl5LMtG7XXLWhE+LwsmW1OvEnE8/Us=;
 b=vDMNpiMrQyYQmtgONhggNvfrcRYRDDsOuDkGQm9JlslgHQdJF02q9E5pCGgvWp87L0
 wrA5faFVwLN3L2/q20NBBwxR5zIA9DNTiQsRC8d2vUpiqvygYMTRuOP58FIjbeJ82OAI
 XnEwasmJoP4hXnqKfOA4RN/O8rkY/rKQrSr2gOgSsb6+XGjZ13yR88ayo4BemLCJCFZZ
 7zkJLSSBSQ3nvGoOHbJHcT5DkwLCUVziaBewl02UknaO7pFy6lEd+2u7gW7kBxha3ZVm
 rayRw/xP+X2kEuPqGoUhUpYmTuU4F1Dkn3qkGBuShSd33kl80Yh29cpGNpFYq3gX7nBW
 xk2g==
X-Forwarded-Encrypted: i=1;
 AL+hErE4UB3Pal5O9OIjmg1cv49Y5erBK/yG4vEaIC0dyda94fGB2VnGRTncAVML2Orj7eq982LnQ+gEsCcOb4Jx@lists.sourceforge.net
X-Gm-Message-State: AB4q+uHnlU3BtRNqaZR2mENlv+hGp5m+j7pgKFu97RSCx8tdW0C5gFct
 f5oqR0mUcILhw/14TRv3EbK8BqthCWwRUfYjOsgcv65IAGv16rzuM+CIf0lBbB6vfQknhYxleg3
 +GYroci4pUE75HhaStQcXrEtkyTEwraonZ+eYVs/VlPFiY/N2IqM/nnwT/U9e8rPxy+N4
X-Gm-Gg: AZFdTZcCbxyf0vYJlAD6AAzUvTU2/ZmNt3s/LpXP6JAQn9k5flOrNEsd+uzV7aAykcz
 3JEBniQ3GeG/LzZyOikvm5vH6goFgpk5QSuHpftx/8Yurf/fQQ/LaatgziKHACGzIKbIWcba/Mi
 H7hBQbzAUpUWKbYjtlosQqtfwYNzSjT+yObIc4UYUKALUDdRmlKYdD2OoxD0bz9KhtQtKbhAK2f
 KcNLTwWG8TZuK8eTB3sAtzFVA7FO3oB+T58RZnTQf4nNf/Eh3FJ3j5DETmf7agOQ69P0aftObLN
 Upd+YsM6itvYIdVQ0DTpdGI3qp89jmazP0CS3G+Dc9AGTTrNLyg773dfo804lUSdmQE84I1DDio
 83a5x4+HGZUjkU8HYQZqgtUOD6meev98yr2OdzsDFQSSd7aGeBV2llD47QhcNH3rcqfL2SfESDC
 gwMEryuHjbd+kDW/uQUmYZZfKVU8PBIDahw2o1X7+jae932iQUDwDDT+oYsMVXNjdOOIo4KgA+w
 ZHqVSxA9/0FR5MUKO5zUHGxJGWCe2ykvx/kpZO96U1RAZs3TmsKuy9Gz0x8TS9Ts1w8e/fwSYJU
 DcyNGw0XbO1k6FAlqYeSwzdH+JX/hQi5tbJkQLonePYY8yG9pyGQG30isZGNCt2UnBR6mVJ5tEJ
 SAgWCI5D5UHH0zwfzmkV0iFNlhochk2qYlrwev1MnG+nDVVi0nhr0DPoTvO373WWIlUcEF2yWqP
 cnc5dy4ZSApexc3f2zJgOY4S3fuDNrxP+p/2Y=
X-Received: by 2002:a05:6000:310f:b0:4a4:14db:2348 with SMTP id
 ffacd0b85a97d-4d1ea1d611fmr19213024f8f.35.1796650786633; 
 Mon, 07 Dec 2026 05:39:46 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d1723b8ac3sm22987056f8f.13.2026.12.07.05.39.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 05:39:46 -0800 (PST)
X-Google-Original-From: "Frank Lichtenheld (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 7 Dec 2026 13:39:44 +0000
To: Aravind O R <aravindor@gmail.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I5c2b3d0ff3b9a8bbbfe605b2805b9af178c84d9a
X-Gerrit-Change-Number: 2410
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2410?usp=email>
X-Gerrit-Commit: 2eafa9242c7f0b4b90b4e7e038098f2fd7489668
X-Gerrit-Comment-Date: Mon, 7 Dec 2026 13:39:44 +0000
In-Reply-To: <gerrit.1796571151000.I5c2b3d0ff3b9a8bbbfe605b2805b9af178c84d9a@gerrit.openvpn.net>
References: <gerrit.1796571151000.I5c2b3d0ff3b9a8bbbfe605b2805b9af178c84d9a@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2NTcxMTUxMDAwLkk1YzJiM2QwZmYzYjlhOGJiYmZlNjA1YjI4MDViOWFmMTc4Yzg0ZDlhQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <1da7ea483db5c3d91bee88d845e619949b31a83e-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xaYwb-000000004RX-1V73
Subject: [Openvpn-devel] [S] Change in openvpn[master]: configure: compile
 the hardening flag test with -c first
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
 razvanc@mailbox.org, openvpn-devel@lists.sourceforge.net, gert@greenie.muc.de
Cc: "Frank Lichtenheld \(Code Review\)" <gerrit@openvpn.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============3851928253659364181=="
X-Spam-Status: No, score=-2.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3851928253659364181==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="wAE3HhfdAJs="; charset=UTF-8

--wAE3HhfdAJs=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Aravind O R, Arne Schwabe, Gert Doeri=
ng, openvpn-devel=2E

Frank Lichtenheld has posted comments on this change =
by Aravind O R=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2410?usp=3De=
mail )

Change subject: configure: compile the hardening flag test with -c =
first
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch =
Set 2: Build-Request+1


-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2410?usp=3Demail
To unsubscribe, or for help writing mail filte=
rs, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-Messa=
geType: comment
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change=
-Id: I5c2b3d0ff3b9a8bbbfe605b2805b9af178c84d9a
Gerrit-Change-Number: 2410
G=
errit-PatchSet: 2
Gerrit-Owner: Aravind O R <aravindor@gmail=2Ecom>
Gerrit-=
Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Frank =
Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: Gert Doering <gert@g=
reenie=2Emuc=2Ede>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mailbox=
=2Eorg>
Gerrit-Reviewer: openvpn-devel <openvpn-devel@lists=2Esourceforge=
=2Enet>
Gerrit-Attention: openvpn-devel <openvpn-devel@lists=2Esourceforge=
=2Enet>
Gerrit-Attention: Aravind O R <aravindor@gmail=2Ecom>
Gerrit-Attent=
ion: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Attention: Gert Doeri=
ng <gert@greenie=2Emuc=2Ede>
Gerrit-Comment-Date: Mon, 07 Dec 2026 13:39:44=
 +0000
Gerrit-HasComments: No
Gerrit-Has-Labels: Yes

--wAE3HhfdAJs=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Aravind O R, Arne Schwabe, Gert Doering, openvpn-deve=
l=2E </p>
<p>Frank Lichtenheld has posted comments on this change by Aravin=
d O R=2E</p><p>Patch set 2:<span style=3D"border-radius: 3px; display: inli=
ne-block; margin: 0 2px; padding: 4px;background-color: #d4ffd4;">Build-Req=
uest +1</span></p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/=
2410?usp=3Demail">View Change</a></p><ul style=3D"list-style: none; padding=
: 0;"></ul><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/op=
envpn/+/2410?usp=3Demail">change 2410</a>=2E To unsubscribe, or for help wr=
iting mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/setting=
s?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=
=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://=
schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eop=
envpn=2Enet/c/openvpn/+/2410?usp=3Demail"/><meta itemprop=3D"name" content=
=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-Message=
Type: comment </div>
<div style=3D"display:none"> Gerrit-Project: openvpn <=
/div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div style=
=3D"display:none"> Gerrit-Change-Id: I5c2b3d0ff3b9a8bbbfe605b2805b9af178c84=
d9a </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2410 </div>
<=
div style=3D"display:none"> Gerrit-PatchSet: 2 </div>
<div style=3D"display=
:none"> Gerrit-Owner: Aravind O R &lt;aravindor@gmail=2Ecom&gt; </div>
<div=
 style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc=
2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Frank L=
ichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:non=
e"> Gerrit-Reviewer: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<d=
iv style=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt;razvan=
c@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: op=
envpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div sty=
le=3D"display:none"> Gerrit-Attention: openvpn-devel &lt;openvpn-devel@list=
s=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attent=
ion: Aravind O R &lt;aravindor@gmail=2Ecom&gt; </div>
<div style=3D"display=
:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; <=
/div>
<div style=3D"display:none"> Gerrit-Attention: Gert Doering &lt;gert@=
greenie=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"> Gerrit-Comment-D=
ate: Mon, 07 Dec 2026 13:39:44 +0000 </div>
<div style=3D"display:none"> Ge=
rrit-HasComments: No </div>
<div style=3D"display:none"> Gerrit-Has-Labels:=
 Yes </div>

</body></html>
--wAE3HhfdAJs=--


--===============3851928253659364181==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============3851928253659364181==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============3851928253659364181==--

