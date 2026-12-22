Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 985D9606A31A
	for <openvpn-devel@archiver.kernel.org>; Tue, 22 Dec 2026 12:32:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=KzR2Ys6q;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=O5yjrHQg;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Mo8+2pNC;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=XZiig5SW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=L+SLoCm8Y3HFNPF2PBhuMKL2fwH9mIpnAmYq/u7Gq40=; b=KzR2Ys6q15TWiR9pxaxnxmd2iN
	eBYBWDGugsF1Ui0i9TvS3Vcs+OLxQlPPp5WU/oEJvRhKvGzjeTJtlazVKNRqn3T2e/Lh+Gn3/keYC
	HNRaeRMw5hblgxJzZup/BxeKJH+YXjRUt+EbccKdJyrvONvdC+Fzdv3PRirIxeBJyckg=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xfz2L-000000002mY-1GBG;
	Tue, 22 Dec 2026 12:32:13 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xfz21-000000002lx-0Uic
 for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 12:31:53 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=e32IZs2LBz68Dyt+x7uIAJafhXy1l1tEP55BEE0JMBg=; b=O5yjrHQgEJXrmDD9RRDA6ec3by
 IF/9u37qhKo87vOlLIeIcYCmrDWyrySBoQdIVY1M3T0gqn3/clusPLRR9T/a22WbAo0yb3VGVXCRA
 LBO/Sk+5JtGP/p3XIDi6CRdlzJhGBOlklUat93KZxidS18myUbyuCdpDI2N6s5gHSy1M=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=e32IZs2LBz68Dyt+x7uIAJafhXy1l1tEP55BEE0JMBg=; b=Mo8+2pNCCzlidnATstrLJDugc6
 5NnsAXt3OjpuUJlwolW8QqhsTvlzrhbMYOfiXWCKX5e/Kpca1A3Hwko+ZmsjpYQHtKC79YyxC65im
 aKvcVaPDo4aGeRrVDEAW8T6aMYDDW8MyDKlu1xMS9XsgrSYMjOsSFMAZZNU0FqnNfpSE=;
Received: from mail-wm1-f53.google.com ([209.85.128.53])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xfz1z-000000000R8-0NWS for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 12:31:53 +0000
Received: by mail-wm1-f53.google.com with SMTP id
 5b1f17b1804b1-4bb64ef5a14so6658835e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 22 Dec 2026 04:31:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797942704; x=1798547504; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=e32IZs2LBz68Dyt+x7uIAJafhXy1l1tEP55BEE0JMBg=;
 b=XZiig5SWSdfu7F5omglhGVszrHa7zH2P/tJDFOACQh3pbLPQGwcLkzIdjYHEf0zZfW
 E9/3LNbpJA/n3sUWmZlqwLUq4fCBUGIB1bhmnPz/lQ7s1HqTtNiTWEYzWaDVhWwWJdhc
 xOgEakTiAsb301Pa4cXuBo6PKwyNOORrLUvPqaAyAaSEscFHODHnaOmn0CZZOaAcWlCd
 7K/fCr4BbhSXsa5imZd494aOZdBZQacl8RVbxiNFbDksqL2gSsbJixzqAZ1pD2RoQJ3b
 692gZ+0ZXH6yFdtUN46kOP+FpMl6fy+ozcpTTsqFUojL4AqRW3TStP365GshTp8p9jip
 bCyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797942704; x=1798547504;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=e32IZs2LBz68Dyt+x7uIAJafhXy1l1tEP55BEE0JMBg=;
 b=clwVrlay7BNz9hQvWRImTm4bW2Vk7Cbu9Jlx8OEJ2wpG6OYoNxxkR+2rRKAW2Pf8Jv
 lZ/781/4gq0jxoTLYtBw7C3L8BuUXj3Ptj17J+LdWdgKoGWe2CflwqspEug33+rYl8Gm
 C1gRgxm5mGMOW/aTD7my/W34KCM//DMTqLpprAkvF5LZusy7OKdLzyHF/LU9DaxVCXK3
 WnlhiCuJkN3o+s6bnDlYsWjWw8RT7RZ6xiixRShPQz8q4k3vSfvc1whpbfTUVB9gpL8X
 Ol+B8YmIhgn3BPG4Pkx9p5vKwUuFfo4cPKKHPnOTDuAEHpADW0L4FOSJDkNczXK3lwez
 oJIA==
X-Forwarded-Encrypted: i=1;
 AL+hErEJPKRQ+TDtZzLeQdTjupuh2q9O5rVicZNWHWvsaf03L24Yt0FpF6H8ZdVnkQwotuWlexyYrYlgBfkSvmZf@lists.sourceforge.net
X-Gm-Message-State: AB4q+uECdMfDzNxuXteq4GhX07sueTNE+M33va6HsmioS1c3xwWth0jU
 F9xp8qszDVkU1h2CajP4tbGgAit6VXIGKTa7FpurG/2sZXS71yeiPlp/8sTqT7P7zqYFfMfWeWd
 blRl+e2Udnpvrrpk/Cj9PcJ9cSXVTv6IXYtUySsGjUUfO9x+hWr0LJ49zwSLOZvSgZiz8ENIDoY
 nATqeJoQ==
X-Gm-Gg: AZFdTZc8HgGV6gMhHqzzpYGnE6cDZ/bhb+RGvadcIYjAHuRMxlhUvyK+ma04apDj74r
 T5QGwvFHXkzYqizfVPK21HpoxTnfMgRdj4h1Me+2axNmb27hkqYCH/O0PDQ9qXe3I/J1NEp7n9X
 ANlV4zCz19Pl1i4LxW0fMlnuyHW/eTQrC20QxJZPFTbSxR9N/XAm5nQ/yhrWF5lFYJTredeZ3h/
 IWCJDvU/Ws+XJHwB0F27CrW06ay8+3Ysox7q/ANhEFtAM3feZoDJUaSNPlboxSDXvaidAXVagoF
 xs5nEwremWpDoPrD4/E+30wujsgMG970EgSrhT8T+erZ1hMZUcycbuRzuldG9MHkLHrNK8RMbLL
 o54cxyjtQGzoiLhEIpegIYf2W2DtTEXzeNpyHAolwkQTpfLAkVT+yTODSpSu5e3g7djgHnYyJL1
 4NeEAuAb6Jw1ojggJ2aN7tUvbgpBSq/6LbzPyMlzI1jy0iZG90pNb4lGaMW0fvbShkvFXgR/HVQ
 1rlkkdqfjc2sQtfbOYFgSFL/2aMPd3Eij5Njp2RgxHIy0ca4CDM3uLsOEFCJPVBk+sYhfcoInc5
 XrUSMxrK7Iu6H89D89FB+KVkBhx4BJeLsl7qU40xwpBagGAr5bFzJBhZRAZrYxle06CU6TgX/9k
 Eht83BZ9E0/6+GXmew4OGydmZwxuZO3f3sk8sDpU2H0ORFiT+Fzw5aZKsvSBODovsLm3zgjr8Cr
 riKCMhdYd8yaQgCLsbBS65GlRtFKxVU1RhfNLYew==
X-Received: by 2002:a05:600c:4fd6:b0:4bb:7581:2bb9 with SMTP id
 5b1f17b1804b1-4bdcf8b1971mr36323535e9.22.1797942704293; 
 Tue, 22 Dec 2026 04:31:44 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4efbba2373fsm16566024f8f.27.2026.12.22.04.31.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 04:31:43 -0800 (PST)
X-Google-Original-From: "Frank Lichtenheld (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 22 Dec 2026 12:31:42 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: Id75e60fd8d6d80df75726a7cd1e419308e6d2664
X-Gerrit-Change-Number: 2451
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2451?usp=email>
X-Gerrit-Commit: 5fdb9b1ddccb4578e7bdb93066ff966319ef0227
X-Gerrit-Comment-Date: Tue, 22 Dec 2026 12:31:42 +0000
In-Reply-To: <gerrit.1797750984000.Id75e60fd8d6d80df75726a7cd1e419308e6d2664@gerrit.openvpn.net>
References: <gerrit.1797750984000.Id75e60fd8d6d80df75726a7cd1e419308e6d2664@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3NzUwOTg0MDAwLklkNzVlNjBmZDhkNmQ4MGRmNzU3MjZhN2NkMWU0MTkzMDhlNmQyNjY0QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <07c6aa07b9c60503d665b8661b8811b13f810bc5-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xfz1z-000000000R8-0NWS
Subject: [Openvpn-devel] [S] Change in openvpn[master]: test_user_pass:
 Don't rely on symbolization to ignore fatal error leaks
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
Reply-To: frank@lichtenheld.com, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Frank Lichtenheld \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============0246929663931156974=="
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============0246929663931156974==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="tiV3hH+QRSk="; charset=UTF-8

--tiV3hH+QRSk=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, R=C4=83zvan Cojocaru=2E=


Frank Lichtenheld has posted comments on this change by R=C4=83zvan Cojoc=
aru=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2451?usp=3Demail )

Cha=
nge subject: test_user_pass: Don't rely on symbolization to ignore fatal er=
ror leaks
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


=
Patch Set 2: Code-Review-1

(2 comments)

Patchset:

PS2: 
Code looks good
=


Commit Message:

https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2451/comment/=
4046f6e5_1d028f04?usp=3Demail :
PS2, Line 15: for -
Perhaps explicitly ment=
ion that this means GCC < 14=2E Also it would be good to add a comment to t=
he leak suppressions file to mention that it is redundant and for what reas=
on=2E



-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2451=
?usp=3Demail
To unsubscribe, or for help writing mail filters, visit https:=
//gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
=
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Id75e60fd8d=
6d80df75726a7cd1e419308e6d2664
Gerrit-Change-Number: 2451
Gerrit-PatchSet: =
2
Gerrit-Owner: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Reviewe=
r: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Frank Lichten=
held <frank@lichtenheld=2Ecom>
Gerrit-CC: openvpn-devel <openvpn-devel@list=
s=2Esourceforge=2Enet>
Gerrit-Attention: R=C4=83zvan Cojocaru <razvanc@mail=
box=2Eorg>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerr=
it-Comment-Date: Tue, 22 Dec 2026 12:31:42 +0000
Gerrit-HasComments: Yes
Ge=
rrit-Has-Labels: Yes

--tiV3hH+QRSk=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, R=C4=83zvan Cojocaru=2E </p>
<p>Frank L=
ichtenheld has posted comments on this change by R=C4=83zvan Cojocaru=2E</p=
><p>Patch set 2:<span style=3D"border-radius: 3px; display: inline-block; m=
argin: 0 2px; padding: 4px;background-color: #ffd4d4;">Code-Review -1</span=
></p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2451?usp=3Dem=
ail">View Change</a></p><p>2 comments:</p><ul style=3D"list-style: none; pa=
dding: 0;"><li style=3D"margin: 0; padding: 0;"><p>Patchset:</p><ul style=
=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; padding: 0 0 0 1=
6px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2451?tab=3Dcomments&amp;usp=3Demail">Patch Set #2:</a> <=
/p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-wor=
d;">Code looks good</p></li></ul></li><li style=3D"margin: 0; padding: 0;">=
<p>Commit Message:</p><ul style=3D"list-style: none; padding: 0;"><li style=
=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a hr=
ef=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2451/comment/4046f6e5_1d02=
8f04?usp=3Demail">Patch Set #2, Line 15:</a> <code style=3D"font-family:mon=
ospace,monospace">for -</code></p><p class=3D"blocks" style=3D"white-space:=
 pre-wrap; word-wrap: break-word;">Perhaps explicitly mention that this mea=
ns GCC &lt; 14=2E Also it would be good to add a comment to the leak suppre=
ssions file to mention that it is redundant and for what reason=2E</p></li>=
</ul></li></ul><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2451?usp=3Demail">change 2451</a>=2E To unsubscribe, or for hel=
p writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/set=
tings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://sch=
ema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http=
://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2451?usp=3Demail"/><meta itemprop=3D"name" con=
tent=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-Mes=
sageType: comment </div>
<div style=3D"display:none"> Gerrit-Project: openv=
pn </div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div st=
yle=3D"display:none"> Gerrit-Change-Id: Id75e60fd8d6d80df75726a7cd1e419308e=
6d2664 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2451 </div=
>
<div style=3D"display:none"> Gerrit-PatchSet: 2 </div>
<div style=3D"disp=
lay:none"> Gerrit-Owner: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt;=
 </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne=
-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Revie=
wer: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D=
"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourcefo=
rge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: R=C4=83=
zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:no=
ne"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </di=
v>
<div style=3D"display:none"> Gerrit-Comment-Date: Tue, 22 Dec 2026 12:31=
:42 +0000 </div>
<div style=3D"display:none"> Gerrit-HasComments: Yes </div=
>
<div style=3D"display:none"> Gerrit-Has-Labels: Yes </div>

</body></html=
>
--tiV3hH+QRSk=--


--===============0246929663931156974==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============0246929663931156974==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============0246929663931156974==--

