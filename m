Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 076D0606A322
	for <openvpn-devel@archiver.kernel.org>; Thu,  3 Dec 2026 14:13:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Cm4rjxQM;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=B68fXZhT;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=aCrTN26A;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=AeJY4GOO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=PLkWY9w/PfwHYdL99V9t0alXkKp9eEiAOS+QKiV9Ano=; b=Cm4rjxQMspCNycgTqgaOOOcpyZ
	N2TOQ14cbOdLU7EjWsmWQb23U8zD1tGIQhZskHVTtzDqOALXBIFgbr3zQkR5DLjplaRJIB+7rAsy6
	Ic+eFRJXeSj9aquD7Hl//bydPOmgamz1Ul7ZNIWNsS7+On9ujHQ3+Eoqi+KEBdobtAcg=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xZ7ZI-000000001xj-3U5b;
	Thu, 03 Dec 2026 14:13:52 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xZ7ZD-000000001x5-1bis
 for openvpn-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 14:13:47 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=DlbTgenvMWaFqWpTDPbBafB5N6Wnkkh2TdMdLidB43g=; b=B68fXZhTLUV1nH9OfjWLWWU9ke
 2ubOsYhif360Zm2eGVf2Gs1QoyncRRtM7Eldfm3W6NYElv6r6iZyY5ovPQt2mmDmgVMaISEskjSxi
 qjr4x3HQ6xxphEJLjA2Yx+QRvEG2wlf1rAPNPBrmZogFj+wxOwnoF8a79N6YNGuPuGhI=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=DlbTgenvMWaFqWpTDPbBafB5N6Wnkkh2TdMdLidB43g=; b=aCrTN26AGVU54ZmA24ph2Q4NDs
 0/VALjiYPz+1/E3r3rAN6cn7yBUFpXXwe+M2fWOtzb568L2DjsQDEUfs1fFTP1Du8wZ/YKepXVYDT
 pouFQvDtDGLX5JZb0+uT8WEuccGiMfWHtnhjEkluacSXor2oJbtjTry2LEvJI2PW6ja8=;
Received: from mail-wr1-f49.google.com ([209.85.221.49])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xZ7ZC-000000003Ba-1fmS for openvpn-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 14:13:47 +0000
Received: by mail-wr1-f49.google.com with SMTP id
 ffacd0b85a97d-48e09aa5264so8313665f8f.2
 for <openvpn-devel@lists.sourceforge.net>;
 Thu, 03 Dec 2026 06:13:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796307220; x=1796912020; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=DlbTgenvMWaFqWpTDPbBafB5N6Wnkkh2TdMdLidB43g=;
 b=AeJY4GOOQTjT3aptyunxbH04IP0TpdFgk762skruytjRy10H1PMChdC1GqZj1MxgKP
 7EKhuOIDM/170dog5r55w0sanTq5wcSdMQp7kNKH4BkdiDGNXPTVXXp+L3VxTvuN/A9H
 s1l6Fvo0xVK6Q6DlcQ/TBT+iCLG5ZkuCZU+9/ZXMN7QGYx8755O9DhQWGdQQDIJiTZ9V
 vLOUV4NgZk/nCkiHYXv4nTbJJdJOW8bROxNB4UjLqni2/quHYQ1MnyQb8suRLo04TO7w
 PhuUnE+OlOCbR7IlQEL8gNRy2BIUmsIuDnk1rvYHuX9ESl4WAObz/N6BCxWmOqw75kE/
 h6Nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796307220; x=1796912020;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=DlbTgenvMWaFqWpTDPbBafB5N6Wnkkh2TdMdLidB43g=;
 b=kQuleQ3F0OFJwvUqS2tbKCjJHhAG27NM/4JLEQeyIE7dUM7RVhj1bbk0sZfms/VKaR
 KVe7BJobm6dXvt543b7rjBCT3KLyq7K6Ld4girP2B5D7G5HgHz5XA6ELmc7F1dph+bI2
 z1+3A3xsyFTgwFsJTQL2ZacBeJbtIMMMQtEhT/rBqwprW/26D3rckO/kqsnuxcax5f7t
 fl2GR2kaojxbBrLXIvVGrGAIByclLrcoUCuHlIzeRTMDvQ0L/fnYtmwZAdD6VbRjhWZy
 qoj+XfIHUFTqpt7QQKXB8QXuyiHepdAyylYdUY+yBq1rxE1G0/yu/mEAcCK17/K99+f5
 TDBw==
X-Forwarded-Encrypted: i=1;
 AL+hErGLMqC96u/yL0mEeM9u5A5cVoK88vndL5rH5jYjNrqk4yyfWHhWX6/jtu6pq85XyF2AgZIroWGu7EpPeuXW@lists.sourceforge.net
X-Gm-Message-State: APuU4Z/VHb38qG93sA6Ga12vNd0XHggBztXpvdj3ed5tq8HCGmUNdWQT
 8t+ZyN7Rayy242Qikcsq7EvAPln5HcWE/nUTKvOx3ssyCzi3vnYIs5U3YagS4teQH8wL9MhhdjU
 sXc9ocrbSD/+2S3TjA9wmbCyQiC/hoFFkEB3Am6yFEJF0+kbZrUGIBpA6muucbr5kyiPnUGmLKt
 YZs/WVBw==
X-Gm-Gg: AZFdTZcn/yjtmaTO9COqFefniouTWbg8CurXMbFdyHz+FlSmVSgwMWoNCitZPL8Zow7
 DoKk3ZTB72Z+Xw1+NAObwzTBVF1x0xyZWbgLsACyBEvEngdHI0bupiVgk1Pcti+gPaVjjiV0SYz
 Aq4OZJGMLwlsRAsiWqeOgG0WyQ4bsvomT8apck+rYPeUZIKRSRJf5g99RzT7JdGlKq88msWuZaA
 9evbAMfEyoCuyOXgRKSyOSXMuzm1F9h5WvYMTPJqKJlSjuYUsxOBYmAdvY7HPHY8rquInSP0tDV
 SnYPv8aCTYtaw6ELn2U/s0Xo/Px8PSEboQloyLjFtt0/vFSb+1MeGK0imr4fQK0INYvX6lvpDii
 rfbnjCAQxHjC3XeXfFRgG8GvDcDP0y2eEeLbr0cSQ975cWb+YqkkdhdHpL7Bh9f2/kLZNVZJUt2
 fq0qrZbcdRCI7C3oUgBbtCYLNhH/sHQej76c273ADfgBC9IrW1b4kP61ye9fQglciww/e5pcFbh
 P0DwyxOJbHlbWawA5zgZmQKsm9QjnKzo766Ql/RcQMHI5KLuJAkZwj40gyNDCBPRmc8d5liHUjm
 Gt0pr8yCrXf61sImeqzB3MHxMj0JpmZjRJ5xxfKt3Cgf660PHRPd1c8ilyCqd+FBFpcrV3V9Jv8
 faETgnnOM8Z49sDRgYbgA7ddyMx/+NoRn8CcHutSXSGZBzUD0H82tUBTu0ryeUdWil3MoZi0hW5
 TgD3K69vghr+MhGGs=
X-Received: by 2002:a05:6000:2903:b0:4b7:70aa:4553 with SMTP id
 ffacd0b85a97d-4b770aa4574mr65097100f8f.38.1796307219552; 
 Thu, 03 Dec 2026 06:13:39 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab658e2d60sm85068483f8f.3.2026.12.03.06.13.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 06:13:39 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Thu, 3 Dec 2026 14:13:37 +0000
To: Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: Idadbfdfc4c1190aa8e6133fc81a7c97e8aee9768
X-Gerrit-Change-Number: 2404
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2404?usp=email>
X-Gerrit-Commit: 84f9a4feb9d83f55a364df99dc1c72295b69bee7
X-Gerrit-Comment-Date: Thu, 3 Dec 2026 14:13:37 +0000
In-Reply-To: <gerrit.1796306907000.Idadbfdfc4c1190aa8e6133fc81a7c97e8aee9768@gerrit.openvpn.net>
References: <gerrit.1796306907000.Idadbfdfc4c1190aa8e6133fc81a7c97e8aee9768@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MzA2OTA3MDAwLklkYWRiZmRmYzRjMTE5MGFhOGU2MTMzZmM4MWE3Yzk3ZThhZWU5NzY4QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <137a2b13c95a31112632fa5edf6a7b5e164a9cc8-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xZ7ZC-000000003Ba-1fmS
Subject: [Openvpn-devel] [S] Change in openvpn[release/2.7]: Changes: Fix
 some typos and syntax issues in 2.7.10 description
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
Reply-To: gert@greenie.muc.de, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, frank@lichtenheld.com
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============5799713434970053537=="
X-Spam-Status: No, score=-2.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============5799713434970053537==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="27g5ngWYV/0="; charset=UTF-8

--27g5ngWYV/0=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Frank Lichtenheld=2E

G=
ert Doering has posted comments on this change by Frank Lichtenheld=2E ( ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2404?usp=3Demail )

Change subject=
: Changes: Fix some typos and syntax issues in 2=2E7=2E10 description
=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 1: Co=
de-Review+2


-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+=
/2404?usp=3Demail
To unsubscribe, or for help writing mail filters, visit h=
ttps://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: com=
ment
Gerrit-Project: openvpn
Gerrit-Branch: release/2=2E7
Gerrit-Change-Id:=
 Idadbfdfc4c1190aa8e6133fc81a7c97e8aee9768
Gerrit-Change-Number: 2404
Gerri=
t-PatchSet: 1
Gerrit-Owner: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Ger=
rit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Ge=
rt Doering <gert@greenie=2Emuc=2Ede>
Gerrit-CC: openvpn-devel <openvpn-deve=
l@lists=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@r=
fc2549=2Eorg>
Gerrit-Attention: Frank Lichtenheld <frank@lichtenheld=2Ecom>=

Gerrit-Comment-Date: Thu, 03 Dec 2026 14:13:37 +0000
Gerrit-HasComments: N=
o
Gerrit-Has-Labels: Yes

--27g5ngWYV/0=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Frank Lichtenheld=2E </p>
<p>Gert Doeri=
ng has posted comments on this change by Frank Lichtenheld=2E</p><p>Patch s=
et 1:<span style=3D"border-radius: 3px; display: inline-block; margin: 0 2p=
x; padding: 4px;background-color: #d4ffd4;">Code-Review +2</span></p><p><a =
href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2404?usp=3Demail">View C=
hange</a></p><ul style=3D"list-style: none; padding: 0;"></ul><p>To view, v=
isit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2404?usp=3Demail=
">change 2404</a>=2E To unsubscribe, or for help writing mail filters, visi=
t <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings<=
/a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div=
 itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction">=
<link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2=
404?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></=
div>

<div style=3D"display:none"> Gerrit-MessageType: comment </div>
<div =
style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"displa=
y:none"> Gerrit-Branch: release/2=2E7 </div>
<div style=3D"display:none"> G=
errit-Change-Id: Idadbfdfc4c1190aa8e6133fc81a7c97e8aee9768 </div>
<div styl=
e=3D"display:none"> Gerrit-Change-Number: 2404 </div>
<div style=3D"display=
:none"> Gerrit-PatchSet: 1 </div>
<div style=3D"display:none"> Gerrit-Owner=
: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"di=
splay:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&g=
t; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Gert Doering &lt;ge=
rt@greenie=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"> Gerrit-CC: op=
envpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div sty=
le=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc254=
9=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Frank Lic=
htenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"=
> Gerrit-Comment-Date: Thu, 03 Dec 2026 14:13:37 +0000 </div>
<div style=3D=
"display:none"> Gerrit-HasComments: No </div>
<div style=3D"display:none"> =
Gerrit-Has-Labels: Yes </div>

</body></html>
--27g5ngWYV/0=--


--===============5799713434970053537==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============5799713434970053537==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============5799713434970053537==--

