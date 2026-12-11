Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C05EA606A31D
	for <openvpn-devel@archiver.kernel.org>; Fri, 11 Dec 2026 16:08:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=VEh7K3f6;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=NkXQEsxX;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=eQHOL9JB;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=FQ2DbSC7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=CdC6MbJqEorG/v6/56/PXFxMIp4GhcRVuF503g8fbp8=; b=VEh7K3f6yBoH76qno5ay0GaEoI
	y2QqogU7oSusdTRRw5Rv2d262oum9kEtYvuFAL5VEi+XQHGHyoMrDq51geTp7zNCn9m5OU0nE6nVM
	Ewp/WauIOINzF60OZzBOqGoOSxTJ/Up9ypkn5NIrjBKELuY2FF0b/RNrA3D6ov0nyN9s=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xc3B4-00000000857-3dsd;
	Fri, 11 Dec 2026 16:08:58 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xc3B3-0000000084z-0b2I
 for openvpn-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 16:08:57 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=5Dzy5p2aTfuBd+cVBYTjy2Ra6QJftI8l9MN2h4LxSLw=; b=NkXQEsxXza9425Fa4YzRR2hacK
 EfuVY4xWaC4DH7cxDbDfJXSeUr0iKTdG3TA82xtP1lTxWthiwhgHbJc9CAODdW5U0/o6tBlQwsjK5
 1i3v85P67rb/zl7yO4h6kpjunp7io+E2tvxsPduiQwkHIXsXIbQ3gbH4Sizwow6HoCtg=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=5Dzy5p2aTfuBd+cVBYTjy2Ra6QJftI8l9MN2h4LxSLw=; b=eQHOL9JBn5a2dCT+k/bquYdFkZ
 8M4tnXkzVCzzyzXOXxu8Ccpt+BitiYGN/uiffgiuONuLXIxCz/iDnpU3O8KWGZO5dTgxH6dOKrUWA
 kWw0tBTVLT5tpgG2/vKSc8VVqdcimX5Ysjj7Pewbz9RXM2WvwY13mbIAzPChaqoKzqbw=;
Received: from mail-wm1-f52.google.com ([209.85.128.52])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xc3B1-0000000049o-365A for openvpn-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 16:08:57 +0000
Received: by mail-wm1-f52.google.com with SMTP id
 5b1f17b1804b1-4bc1c8e8e73so6292375e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 11 Dec 2026 08:08:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797005329; x=1797610129; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=5Dzy5p2aTfuBd+cVBYTjy2Ra6QJftI8l9MN2h4LxSLw=;
 b=FQ2DbSC7JZo18Es6C6ReWsssiEgwJoYrVhbfiWJ6QzBVM5romAODx03sEF50Hn0Cvl
 TXWxyhbv0ye0S1IT9LHRL3iEGzqHVSo00UddwYBSWdSpDdu7Ah5p1zr0MGcbwXaZHsLQ
 gPPCu7TSQOlOgQ4mRWGDZspxuhLzmIgVaNVinmjfULjc6yR4cNCQZ20h98vFohssHP/5
 SEKjOKjunEBBXldyC9L+Jp/XzfSaorYBjJRE/koH9R/b4XKdcnYEK8j7FXuczF8Ba0Mv
 FHWh0z8jI0tUB22al85YdJ1ALl0jd637VSByuGQT3YvPz4p6TB37N/C99/emYB1dqEON
 8pEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797005329; x=1797610129;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=5Dzy5p2aTfuBd+cVBYTjy2Ra6QJftI8l9MN2h4LxSLw=;
 b=axMg8pThIqpEs1fD/cEozpFLK5TJbv+zJUDD0htwNX+UG0QXDhbAWEB/yd0qzIK8xM
 sBfNAxbFP5CNPoAlyBSE5/uNqqGgt+lf4J7fR5hqSVXXxjc114qRVLoEP9udc5yJ/vb1
 VG+dIjc0pJLF5Sg64CP6e1Zj6gzkpRVp8GmkgHr/IDVrBqFwsaXY5RbF/L1hLTSzS/JB
 e+4vieZhVLUdTyNtSa+UgEmdbbgVwHSEDvAQbOvigF810vseThqvd45DWxjTuR0R+bXi
 845whEdRZfU36e/TeOzMDNDVoyWHUzbbGDnVghtHWS1OwrCKzvoI1KQpZyeNKbwarJ84
 PMHg==
X-Forwarded-Encrypted: i=1;
 AL+hErGLWBrNM+rDflLfY+yTjfUsT9jmLsSGNK5n5zQ6SLF5UJzC34kZaRc5nh5Ag5fa+MIRFVxc5ZIc33xtKdyi@lists.sourceforge.net
X-Gm-Message-State: APuU4Z8bJATYWZgNORL245Ecxdzvwp2pdqyGNl1Z+6g2GPZ6skjdQi1x
 yc8ethu1x3Hln0KWDkFyTZoI4YvcAiLH/867W7YcVwc6mtv4ih7I2lD5ZYxnCO7ZK9mlrw/4foK
 6jfl0auWlcuSPuNNhlHrB7fuYYBRJ0SegqfYKsF18YzRSEZsS4Ke89yODl9hZ06Hk/kQPQml9OL
 N1UYw34Q==
X-Gm-Gg: AZFdTZehIBCaLSnFW7ysf0n16mMrhEgQJHlbaXnYVaUwv1DZL1R1P51SNFjepHrslLJ
 rot8FZE75V3ZZzWZ72OS5sT31g3GIj7/59aJOL7Qj+LaTRpc2uROF63tJZBHnpxRkMdxK9cK9S6
 dCDN8JmpZlxRn1HSSZSdqpBqLOU/DD1Z0xm7h7FG1KGiByb1O+HpiS4x5MVrbfS01zbp6pF0q/f
 6UrUdSBty6F2JRw1qjiBMwruPk41TyrrN3R34jOZVMzJ/mrT+T82KKNbX3t3+qQ0aM+y2daRqvo
 IY7rQRjIT6s7iFMHufculqZ71kZzyFpD3KlhV6k6esZa8jU+vdBpuklqUG/E6cbyuoHyZhcxbMc
 137IsrneqouI2d2bJwPS2wag6Koqp3+KkOkokLlugLL59XMx5qtFUMIo50PW+UTxlvQQs+mgum0
 vmMz03uV9IQjdqxLTZRsBupV1JYI3EwQ/tFSwZudVioy3TwQuKmxa+1jQu0kmT2h093/NzlBPu6
 L1sUWuYkFtTeHOWPb/xfJxWOesOB1JdtKYXJSuk1kh+LUvQxvAIfJyAUYiPjca6gJfYlWzIDC2g
 TSE0S2PIW6aTz8lTwNHvPeu0ziUbe68tb0uU9TJUkrg6Grvp7C5+sK7MDCE6Xy0d1HD2Z8/o7ro
 OzXmLrH97r+L/nNLRFZQmXkFh12UN6Snn8cigWGEdmOmjiivmrmwo6eete1uky1srqIZnnSasNI
 qP6LJwk1AJmCmJDyWho6TQ/b/mEdFHWw42MQSl
X-Received: by 2002:a05:600c:8519:b0:4bc:1a45:73ed with SMTP id
 5b1f17b1804b1-4bc27a543f3mr64336685e9.35.1797005328865; 
 Fri, 11 Dec 2026 08:08:48 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc2a79d559sm54221555e9.9.2026.12.11.08.08.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 08:08:48 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 11 Dec 2026 16:08:46 +0000
To: Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I4f8dda31e3e4cfd7ca8895e0771e6c3d0af4e7fe
X-Gerrit-Change-Number: 2421
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2421?usp=email>
X-Gerrit-Commit: d2855a6e13bb7a0b7a50d6be20a9472616bb2444
X-Gerrit-Comment-Date: Fri, 11 Dec 2026 16:08:46 +0000
In-Reply-To: <gerrit.1797004363000.I4f8dda31e3e4cfd7ca8895e0771e6c3d0af4e7fe@gerrit.openvpn.net>
References: <gerrit.1797004363000.I4f8dda31e3e4cfd7ca8895e0771e6c3d0af4e7fe@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3MDA0MzYzMDAwLkk0ZjhkZGEzMWUzZTRjZmQ3Y2E4ODk1ZTA3NzFlNmMzZDBhZjRlN2ZlQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <0021964786d5aff06b10959c19e37764b3783553-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xc3B1-0000000049o-365A
Subject: [Openvpn-devel] [S] Change in openvpn[master]: buffer: Switch
 buf_parse param size to size_t
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= via Openvpn-devel
 <openvpn-devel@lists.sourceforge.net>
Reply-To: razvanc@mailbox.org, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, frank@lichtenheld.com
Cc: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============0824286762723291178=="
X-Spam-Status: No, score=-2.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============0824286762723291178==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="MwxiKINnzRA="; charset=UTF-8

--MwxiKINnzRA=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Frank Lichtenheld=2E

R=
=C4=83zvan Cojocaru has posted comments on this change by Frank Lichtenheld=
=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2421?usp=3Demail )

Change=
 subject: buffer: Switch buf_parse param size to size_t
=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 1: Code-Review-1

(1=
 comment)

File src/openvpn/options_parse=2Ec:

https://gerrit=2Eopenvpn=2E=
net/c/openvpn/+/2421/comment/0997bba0_1347e9bf?usp=3Demail :
PS1, Line 283:=
             struct buffer buf2 =3D alloc_buf(BCAP(&buf) * 2);
`BCAP()` see=
ms to be `buf_forward_capacity()`, i=2Ee=2E the free space, not the capacit=
y=2E

`buf_forward_capacity_total(&buf)` looks better suited=2E I couldn't =
find a macro for it=2E



-- 
To view, visit https://gerrit=2Eopenvpn=2Enet=
/c/openvpn/+/2421?usp=3Demail
To unsubscribe, or for help writing mail filt=
ers, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-Mess=
ageType: comment
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Chang=
e-Id: I4f8dda31e3e4cfd7ca8895e0771e6c3d0af4e7fe
Gerrit-Change-Number: 2421
=
Gerrit-PatchSet: 1
Gerrit-Owner: Frank Lichtenheld <frank@lichtenheld=2Ecom=
>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewe=
r: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-CC: openvpn-devel <o=
penvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arn=
e-openvpn@rfc2549=2Eorg>
Gerrit-Attention: Frank Lichtenheld <frank@lichten=
held=2Ecom>
Gerrit-Comment-Date: Fri, 11 Dec 2026 16:08:46 +0000
Gerrit-Has=
Comments: Yes
Gerrit-Has-Labels: Yes

--MwxiKINnzRA=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Frank Lichtenheld=2E </p>
<p>R=C4=83zva=
n Cojocaru has posted comments on this change by Frank Lichtenheld=2E</p><p=
>Patch set 1:<span style=3D"border-radius: 3px; display: inline-block; marg=
in: 0 2px; padding: 4px;background-color: #ffd4d4;">Code-Review -1</span></=
p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2421?usp=3Demail=
">View Change</a></p><p>1 comment:</p><ul style=3D"list-style: none; paddin=
g: 0;"><li style=3D"margin: 0; padding: 0;"><p>File src/openvpn/options_par=
se=2Ec:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D"margin:=
 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https=
://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2421/comment/0997bba0_1347e9bf?usp=3D=
email">Patch Set #1, Line 283:</a> <code style=3D"font-family:monospace,mon=
ospace">            struct buffer buf2 =3D alloc_buf(BCAP(&amp;buf) * 2);</=
code></p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: bre=
ak-word;">`BCAP()` seems to be `buf_forward_capacity()`, i=2Ee=2E the free =
space, not the capacity=2E</p><p class=3D"blocks" style=3D"white-space: pre=
-wrap; word-wrap: break-word;">`buf_forward_capacity_total(&amp;buf)` looks=
 better suited=2E I couldn&#39;t find a macro for it=2E</p></li></ul></li><=
/ul><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+=
/2421?usp=3Demail">change 2421</a>=2E To unsubscribe, or for help writing m=
ail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=
=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg=
/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=
=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2421?usp=3Demail"/><meta itemprop=3D"name" content=3D"Vi=
ew Change"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: =
comment </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
=
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"dis=
play:none"> Gerrit-Change-Id: I4f8dda31e3e4cfd7ca8895e0771e6c3d0af4e7fe </d=
iv>
<div style=3D"display:none"> Gerrit-Change-Number: 2421 </div>
<div sty=
le=3D"display:none"> Gerrit-PatchSet: 1 </div>
<div style=3D"display:none">=
 Gerrit-Owner: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<di=
v style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rf=
c2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: R=C4=
=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display=
:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Ene=
t&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &l=
t;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit=
-Attention: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div s=
tyle=3D"display:none"> Gerrit-Comment-Date: Fri, 11 Dec 2026 16:08:46 +0000=
 </div>
<div style=3D"display:none"> Gerrit-HasComments: Yes </div>
<div st=
yle=3D"display:none"> Gerrit-Has-Labels: Yes </div>

</body></html>
--MwxiKINnzRA=--


--===============0824286762723291178==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============0824286762723291178==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============0824286762723291178==--

