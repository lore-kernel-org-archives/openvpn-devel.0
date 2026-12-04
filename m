Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 752CB606A322
	for <openvpn-devel@archiver.kernel.org>; Fri,  4 Dec 2026 13:37:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=B2SS9Cps;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=EXxHyA1X;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=gScM6I8X;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=FFEMzjQK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=WDy42huY3u8CJWFJROIp03NXPrUHOU4Zmh+AW5uzzVI=; b=B2SS9CpsVeF6mGBqJx5aILmbYZ
	QT0YRE74Sx6p9zJEaOC982ThQf5/F9pDgg7E7EXEs5QeAoADOu9TlEervPEZHQIbsBh22ktz1CmL4
	wvIrKCDgs8w+GJI1EKipV/DiitRLwH6q0RhhIQiGkb98YPtK2D8V/kaxVm4mFKURhHTI=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xZTU3-000000004hN-0MJV;
	Fri, 04 Dec 2026 13:37:55 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xZTU1-000000004hH-1uUM
 for openvpn-devel@lists.sourceforge.net;
 Fri, 04 Dec 2026 13:37:53 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=dSvlNJ8J1FieFMleB05duPaZsTL8TL+a/Sw3N0zyseU=; b=EXxHyA1XKC+Q+j/loWI2yu9Wgo
 ny3+7qJ6Zq5O5MPjZMugoMn411oVTdKlJGGfGcjltJKbquDAE6DehBioO0HcNj34MI/iRpspBvd5t
 s0g2VamIcPu+8UZUG1mhBweBE//TEnruhGQRo1hjJEgdqKUMdbgPJ4SXeEw+ZS1o6r2k=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=dSvlNJ8J1FieFMleB05duPaZsTL8TL+a/Sw3N0zyseU=; b=gScM6I8XfuMkgHp14neVbXxa5K
 sCnKprLNnBXYpZE5yhrjPk675xLKhYgWM9Z++l0J1P54uviy8yNSRNnTUupnEfMKtuH63NXimWk53
 W++1mZQFXUq4RYUHOFQOU5p1z5acWaGVCAnC76+1VHRAPDBIf7scsDa8FEMyKGi8QRSI=;
Received: from mail-wr1-f44.google.com ([209.85.221.44])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xZTTz-000000002W2-3ehV for openvpn-devel@lists.sourceforge.net;
 Fri, 04 Dec 2026 13:37:53 +0000
Received: by mail-wr1-f44.google.com with SMTP id
 ffacd0b85a97d-491f34b4e0fso412186f8f.2
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 04 Dec 2026 05:37:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796391465; x=1796996265; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=dSvlNJ8J1FieFMleB05duPaZsTL8TL+a/Sw3N0zyseU=;
 b=FFEMzjQK/Mr6tTq+Js1JFIv3c8VCzCWMhCcXi8+6xtxDN3rvidqKR53fvIyeyrCiHl
 zTHGFznVoFN9CdJHlW1MshjSiytpk0R+hJIYJHf7bVF3UKMUU9jnh4FoYv9eFbmh9tCm
 nL3taI0dHsmFdQMhUHMRZKC+gF/NWhJEb5VNKpgOkzx12XtyaLfqveDeXVE5+zZPKGuk
 1uWAGDK4DW7LPXUIK14hvgh9FUuJg8cFAnAMlDH0thNqhDfDzIDDpdoJy8KQ3A2ArOzr
 FQM3h6obcjlvuV2ttmgpISTXMz7Q0TkYfx/cMB0MzusFRSQmf//EAkdcduR2kxvcREc+
 Ouzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796391465; x=1796996265;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=dSvlNJ8J1FieFMleB05duPaZsTL8TL+a/Sw3N0zyseU=;
 b=2JDTgXeVuHIHim8lMJjupnYWAkeBrbyb/B4OI/W/WgfG7fqC89s9EUy7tTgAWDVbvU
 Kto69cmnN+XSo0gG5sHErPzWyp5x3BwDPNDxqWCLsXEMoDpDes+LfB8PuMlX7IMZzJGY
 juDBEz0LAavyFrlalaFspMqFTEjFVVTyF7UBCYFPwWHf+BAiPA8jHvLjzOGp57XS3CaB
 q6SaeeParvUe8MZ4xJKjiEodd+DPlhcmzRKtT8GmOMWChtIs0ucNZiJsRIjq8eiQu14G
 ven7UkcdENDkYxQDNvSq2eUaPaZM4FsUl7LDTF7kHkh8uGsc6lfkpjEMzlUtYfxzKPac
 16Cw==
X-Gm-Message-State: AB4q+uHaXWqHCBho16uaGenUt1gLTSbkzvF+A/aPDTf4X6IAR2AGJAG+
 WpU2JPef5PQic5LMQHFU/drqM/vTEVqNEgCA7k/64u1jgPxcS8LPDyItO70f9NbteGneyBB+krS
 3mlRbt64ryW3CphyeG2bTxzzwwdzuqCTJ2nwxzA19PAxrdcU7PUWcou3PQVuT0Tng/Ke7
X-Gm-Gg: AZFdTZehyGS2LopYrjoFKUE+ey+MUKMOtxT2+lNXitEvg/fIc+H4hMYJd3Kfuu2/Wvx
 mGIHRsIljSJgh28y7jbF+pnvvTHkzRKOiI06UnVbydag8MUDueTxVTpw3636JRE3I9QieXCsiJm
 cdR5FPrd2e2lZaeDeWNFJKegh5B1QttpDMggi+gD3HaKdSN3xDCZU3ZT4b/egRc1Ze2fs/v52Cs
 czk4ZSlezEA4/OFsefjPJ/iLSnLZaCDC/hJC7ZXCq69IncnKdXdSuhsD1Hmx7+hwRv52Vql//SC
 mvtQFedR9vKJN3Qb09E5gUyhb0GasuzkTfnwFrJhtm/cWHyWuAbDNqwppJLDB+Kzw5/kIA4eDV6
 c8N2rYyRAFE18j0mIIqqYCLHALfpQYwFjFb8Qz0mLcZwgtNIVsGZb8YWnmhcTMlCVC6AiitXDpJ
 JL6M7mEVhDmpxG1wQInL0hkJTJ+OT6hiwwKV2nhtEHro9Ldduv6mEiziNgMBlL7ehIzldIexkt9
 LA9zRKF4n1vGOY/T4UQ/K+fqXdGPp+Mrm7zehOcn3EfCJBt2EnfCl2n+uedVg+BXIhdWTNC5Juz
 AcW/2LrfPDLDRuOgN8cnbHBvqVx6giiojzOQApqQr/zFHPS24ck2XW0X98ur++pfkzB+KtQ6dLW
 cPYrLOQ+Rkzeo5rKQKL7qPeGbETkJShW/A23p5FWf1m5w2VPfw0SmNI39k0nXAmnyQjPlwB3sLJ
 uZR/BI+tBy8h9lRg==
X-Received: by 2002:a5d:584c:0:b0:4ca:79b7:2a5d with SMTP id
 ffacd0b85a97d-4d1e974e5b4mr4416428f8f.26.1796391464998; 
 Fri, 04 Dec 2026 05:37:44 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d172e41d6asm5262913f8f.25.2026.12.04.05.37.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 05:37:44 -0800 (PST)
X-Google-Original-From: "Mateusz Mazurek (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 4 Dec 2026 13:37:42 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 12
X-Gerrit-Change-Id: Ib09bafabf612e9501ea757647c86a450c73228a5
X-Gerrit-Change-Number: 1859
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/1859?usp=email>
X-Gerrit-Commit: a2e7d2e67945a202880c1ec6ac3403559d4167b0
X-Gerrit-Comment-Date: Fri, 4 Dec 2026 13:37:42 +0000
In-Reply-To: <gerrit.1787327336000.Ib09bafabf612e9501ea757647c86a450c73228a5@gerrit.openvpn.net>
References: <gerrit.1787327336000.Ib09bafabf612e9501ea757647c86a450c73228a5@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzg3MzI3MzM2MDAwLkliMDliYWZhYmY2MTJlOTUwMWVhNzU3NjQ3Yzg2YTQ1MGM3MzIyOGE1QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <4ca6cf58e873b2ac21310dc1f6c52e75fa1e1fe1-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xZTTz-000000002W2-3ehV
Subject: [Openvpn-devel] [XL] Change in openvpn[master]: Add python scripts
 that demonstrate using the mangement interface
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Mateusz Mazurek \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: arne-openvpn@rfc2549.org, openvpn-devel@lists.sourceforge.net
Cc: "Mateusz Mazurek \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============9206351452304475547=="
X-Spam-Status: No, score=-2.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============9206351452304475547==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="+7miVbnHfFg="; charset=UTF-8

--+7miVbnHfFg=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Mateusz Mazurek has =
posted comments on this change by Arne Schwabe=2E ( https://gerrit=2Eopenvp=
n=2Enet/c/openvpn/+/1859?usp=3Demail )

Change subject: Add python scripts =
that demonstrate using the mangement interface
=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 12: Code-Review+2


-- 
To vi=
ew, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1859?usp=3Demail
To un=
subscribe, or for help writing mail filters, visit https://gerrit=2Eopenvpn=
=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-Project: op=
envpn
Gerrit-Branch: master
Gerrit-Change-Id: Ib09bafabf612e9501ea757647c86=
a450c73228a5
Gerrit-Change-Number: 1859
Gerrit-PatchSet: 12
Gerrit-Owner: A=
rne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Mateusz Mazurek
G=
errit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-At=
tention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Comment-Date: Fri=
, 04 Dec 2026 13:37:42 +0000
Gerrit-HasComments: No
Gerrit-Has-Labels: Yes

--+7miVbnHfFg=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Mateusz Mazurek has posted co=
mments on this change by Arne Schwabe=2E</p><p>Patch set 12:<span style=3D"=
border-radius: 3px; display: inline-block; margin: 0 2px; padding: 4px;back=
ground-color: #d4ffd4;">Code-Review +2</span></p><p><a href=3D"https://gerr=
it=2Eopenvpn=2Enet/c/openvpn/+/1859?usp=3Demail">View Change</a></p><ul sty=
le=3D"list-style: none; padding: 0;"></ul><p>To view, visit <a href=3D"http=
s://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1859?usp=3Demail">change 1859</a>=2E=
 To unsubscribe, or for help writing mail filters, visit <a href=3D"https:/=
/gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div items=
cope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=
=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"u=
rl" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1859?usp=3Demail"/><=
meta itemprop=3D"name" content=3D"View Change"/></div></div>

<div style=3D=
"display:none"> Gerrit-MessageType: comment </div>
<div style=3D"display:no=
ne"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Bra=
nch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: Ib09bafab=
f612e9501ea757647c86a450c73228a5 </div>
<div style=3D"display:none"> Gerrit=
-Change-Number: 1859 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 1=
2 </div>
<div style=3D"display:none"> Gerrit-Owner: Arne Schwabe &lt;arne-o=
penvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewe=
r: Mateusz Mazurek </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-d=
evel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"d=
isplay:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg=
&gt; </div>
<div style=3D"display:none"> Gerrit-Comment-Date: Fri, 04 Dec 2=
026 13:37:42 +0000 </div>
<div style=3D"display:none"> Gerrit-HasComments: =
No </div>
<div style=3D"display:none"> Gerrit-Has-Labels: Yes </div>

</bod=
y></html>
--+7miVbnHfFg=--


--===============9206351452304475547==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============9206351452304475547==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============9206351452304475547==--

