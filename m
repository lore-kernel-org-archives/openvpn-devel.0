Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B57E4606A31A
	for <openvpn-devel@archiver.kernel.org>; Fri, 25 Dec 2026 17:58:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=KR2qwFJk;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=kMYS5ILI;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=kYafKtmz;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=JbxIHu/a
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ka5Z+bFkQ7TmeZKzhNSKDDe4Gm4jqFcGqioMCN42OsA=; b=KR2qwFJk5dm70Xv9CrcdJaKIah
	0x5PVWTjtnH0hhgwgvQFis/MgqWP3WvaK1NsD1cCqB/yTRi87yxhLKUm7Xpus8e+oNuXfrLYCwcgV
	hOStGxYRnfHkbuKy6XtREJVLOMbf+x/rpd07VrG4OFSX82VTbL4YJS9LfAAEme6i8ldk=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xh9Yz-000000000RE-18Dz;
	Fri, 25 Dec 2026 17:58:45 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xh9Yx-000000000R6-3Zy9
 for openvpn-devel@lists.sourceforge.net;
 Fri, 25 Dec 2026 17:58:43 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=+wcJm9mVQRjqdGhfrBceQi2a5G/HPEBRCBg7yqzDBK4=; b=kMYS5ILIU11LMtpMwyDJCyrWc1
 XICXzEsNupzru08F2VrLQz9EvkIMT2oVUIW/FfvR4FtoPPA6n0bRbdOVxsKKcLKwbAtybRf+kaZYs
 VxmzKIMN+byfNIC44gcmGXoiTbfvxBZTv/Fsn/K2jcE614anZd/E3Zl9/WwDNxM8FRsE=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=+wcJm9mVQRjqdGhfrBceQi2a5G/HPEBRCBg7yqzDBK4=; b=kYafKtmzSO9SM1egJoM5tVeJad
 1vim6a8HW5HRJMoAFumw2niysnX3lcJXAakOaVSvRkfb+W9hwQYObEIyAKCBm58WAoj5oLNIG0gqD
 /dB6UG30qj6YO0NQlXGPgWcVDGZE6F4UJy0/QMZGbg/e+aMU+7SI9lJibO35OGyCD2Ag=;
Received: from mail-wm1-f48.google.com ([209.85.128.48])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xh9Yx-000000006dt-1AOA for openvpn-devel@lists.sourceforge.net;
 Fri, 25 Dec 2026 17:58:43 +0000
Received: by mail-wm1-f48.google.com with SMTP id
 5b1f17b1804b1-4bd84544573so25465165e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 25 Dec 2026 09:58:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798221517; x=1798826317; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=+wcJm9mVQRjqdGhfrBceQi2a5G/HPEBRCBg7yqzDBK4=;
 b=JbxIHu/aIwwDHxLR+Xe1vY83VT8lGmOGm3oi2YyVUf7goHyUvdP5Ww8w5nUrdeRCP1
 f5JvLeHaPSbm/bCsektxpf7s3Etdk0xKCdwO/WjtFPj+zqsOZCpnxqLqHVxNJbucBoeG
 NAdrksUe8kzOYsQVGavWAzqP2v658STVliWJi8WIiixsKNQf+larqGNxrJO4NMdQHnpg
 x6Q4AyT/Y4V6YIiNC3xVw+M5iKofX0XbEjO8cNaf8k3Dl6HZcJxvA1V+VOX5rQ7WduRF
 Ztdpw5xEPFH+7qBDFiY0X6M48D4611CAXbN2SpblfPlSaXo0pJV9T0skm6Pa91BXg3z9
 2kHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798221517; x=1798826317;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=+wcJm9mVQRjqdGhfrBceQi2a5G/HPEBRCBg7yqzDBK4=;
 b=AuGSeOr9noWY5KCkoslAGE+Wbk6gsxY6FYRlEpQ8fg/s7KSfFIRcuuhf6lUhyy835g
 +VCK/CeXFuP4iT6u5eVD328ygweyWQglpKE2r6c6OLPQGeaCus1tTcfCB5KMIykjvs7U
 lkC+dS5BnDcJApsxpxAda5Uc0hMxFjJmVnPOgzY7oo5e8XMzP7dqSPxq/y6c48pnSgn4
 yOVI1x9/1E2xkKZkOqMaSPPZ9Ao50KasJPL35EYipRFd2LeNM8t8RPtx/H4oRe8qnlim
 sldB64+7L1se4g2/WLZfSy2BLfOfJKydoXFF2js1omDGm/+SsMZc8bfuhX/9jGnu3G0m
 6P3w==
X-Forwarded-Encrypted: i=1;
 AL+hErG2KpVh0YxuVe6qn05G/x2c1VYay8omA+PoRSMWwJjU62gqhf3JqRLILaVrd3C9MTv5KKrRNZrhV0LiJuXC@lists.sourceforge.net
X-Gm-Message-State: AB4q+uEYFUuJAQHq5Gpuul8R5JzAV1Om5g4iGUSwuORDhLgU8AM2JmA4
 +NG2HB8Q4v5PPUra+QcqciPh6q7hlBZ+48/8pPbUlyDauWvFJghDu4PzZNN6T5ByM9o4YI6F3aG
 BZp+RkfarTBiXRlxl+jqE8HnIpflFMbbyNDuZMBfVVZ7kO3mN66iyyTl0rdb+YaUNLyApBwqt09
 kaFmERoQ==
X-Gm-Gg: AZFdTZefHFygMgr7NMa4Myvx3uxAeIPrIiQlq1wGNeliEcRE5muB1eWJhx20VIX4L5i
 Utzy8tKx+HI6QYVXB9LuMYr3EksRVUxSXbCYLZSVYq3xBTLcmM+SCZlMzLfmwsBx1geGEE4SA2V
 JlM9TyAnuvfrLOWdlxEGlS1XplBgihoOKOPs1YjIVO6oXjsPnK1Ot0VIXqLa5CcWQtRxJ1ZAMRs
 /I7b4Iqr8UX9oKc6+yZOG/Vm0XVm0SWvX0VpVf454ZDDG8lJs2SrVlVWfl+8exYk73JK+y8gTCG
 4FAZ9qK1fUkUz1iX0oUzlUF10q+nKeyqgaueaWdlAiLUNFckjeKfT/s7LQ6ffjeMSJdCIZgXV3N
 2VzDcEPQ83hLyX+Eo9UEnfHU0ZIdm4sBOA0UM7pvGZUfr3gUvqIuMMM/Gig+Q1A157sQhQO2l5X
 BT3hqbBJNRq6BsQ0INEY0cNCFP/gHqRmGuDBNDuUbnTRKxYSOQhf8sE4jk+mkRpi48KJXpEI0ic
 4w2G2VKfpgJa9h8EWm+mivmfmtj/Yx/dN++CGO52f/hb1iIua5mtVHp0bm7iJkmZaJDukbLWeBG
 nn/wmEqjwTP8bov7rFQ3EZNvFJVraxPhRI8KTEfDx7pM+O3lc79LejWteoNhDkT4S+hpIxJhAQh
 FF2VbXYDgAzd7usuwIf5H/H6I1qPRNgJBaaT9em4pj671WWfdnxMk/HzhX1EW1OoJ2pwhGN2X38
 JYMZ6BazuwzZ2FGD7qbuQ/RyaXWgRbFy/68rGcUw==
X-Received: by 2002:a05:600c:4e4b:b0:4bd:d4b0:93f2 with SMTP id
 5b1f17b1804b1-4bdd4b0941bmr185421505e9.16.1798221516537; 
 Fri, 25 Dec 2026 09:58:36 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb5f32b42sm314049035e9.1.2026.12.25.09.58.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Dec 2026 09:58:36 -0800 (PST)
X-Google-Original-From: "Nexory (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 25 Dec 2026 17:58:35 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I738088e6f36e8d0aa455a10f44e9957b1cbee527
X-Gerrit-Change-Number: 2477
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2477?usp=email>
X-Gerrit-Commit: 3dbce28a5296eb2411c2e7870c11146e956673c0
X-Gerrit-Comment-Date: Fri, 25 Dec 2026 17:58:35 +0000
In-Reply-To: <gerrit.1798191887000.I738088e6f36e8d0aa455a10f44e9957b1cbee527@gerrit.openvpn.net>
References: <gerrit.1798191887000.I738088e6f36e8d0aa455a10f44e9957b1cbee527@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4MTkxODg3MDAwLkk3MzgwODhlNmYzNmU4ZDBhYTQ1NWExMGY0NGU5OTU3YjFjYmVlNTI3QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <bc05618416da24a17a94267926a440fbd2fe8efd-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.0 (+)
X-Headers-End: 1xh9Yx-000000006dt-1AOA
Subject: [Openvpn-devel] [L] Change in openvpn[master]: ssl_mbedtls: support
 --tls-ciphersuites
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Nexory \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: NexoryOSS@gmail.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Nexory \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============1865854854982595743=="
X-Spam-Status: No, score=-3.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1865854854982595743==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="ooTqQu4R1Gc="; charset=UTF-8

--ooTqQu4R1Gc=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Nexory has posted co=
mments on this change by Nexory=2E ( https://gerrit=2Eopenvpn=2Enet/c/openv=
pn/+/2477?usp=3Demail )

Change subject: ssl_mbedtls: support --tls-ciphers=
uites
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch =
Set 1:

(1 comment)

File tests/unit_tests/openvpn/test_ssl=2Ec:

https://g=
errit=2Eopenvpn=2Enet/c/openvpn/+/2477/comment/77d43856_58f0cf7a?usp=3Demai=
l :
PS1, Line 59: #endif
> That should not be necessary=2E [=E2=80=A6]
It w=
as only there for `openssl_stack_size_t`=2E The loop now uses `uint16_t`, w=
hich works with both OpenSSL and AWS-LC, so I removed the include=2E



-- =

To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2477?usp=3Demail=

To unsubscribe, or for help writing mail filters, visit https://gerrit=2Eo=
penvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-Proje=
ct: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I738088e6f36e8d0aa455a1=
0f44e9957b1cbee527
Gerrit-Change-Number: 2477
Gerrit-PatchSet: 1
Gerrit-Own=
er: Nexory <NexoryOSS@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-open=
vpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourcefo=
rge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerr=
it-Comment-Date: Fri, 25 Dec 2026 17:58:35 +0000
Gerrit-HasComments: Yes
Ge=
rrit-Has-Labels: No
Comment-In-Reply-To: Arne Schwabe <arne-openvpn@rfc2549=
=2Eorg>

--ooTqQu4R1Gc=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Nexory has posted comments on=
 this change by Nexory=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c=
/openvpn/+/2477?usp=3Demail">View Change</a></p><p>1 comment:</p><ul style=
=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; padding: 0;"><p>=
File tests/unit_tests/openvpn/test_ssl=2Ec:</p><ul style=3D"list-style: non=
e; padding: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"m=
argin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2=
477/comment/77d43856_58f0cf7a?usp=3Demail">Patch Set #1, Line 59:</a> <code=
 style=3D"font-family:monospace,monospace">#endif</code></p><p><blockquote =
style=3D"border-left: 1px solid #aaa; margin: 10px 0; padding: 0 10px;">Tha=
t should not be necessary=2E [=E2=80=A6]</blockquote></p><p class=3D"blocks=
" style=3D"white-space: pre-wrap; word-wrap: break-word;">It was only there=
 for `openssl_stack_size_t`=2E The loop now uses `uint16_t`, which works wi=
th both OpenSSL and AWS-LC, so I removed the include=2E<br></p></li></ul></=
li></ul><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openv=
pn/+/2477?usp=3Demail">change 2477</a>=2E To unsubscribe, or for help writi=
ng mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?u=
sp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eo=
rg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://sche=
ma=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvp=
n=2Enet/c/openvpn/+/2477?usp=3Demail"/><meta itemprop=3D"name" content=3D"V=
iew Change"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType:=
 comment </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>=

<div style=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"di=
splay:none"> Gerrit-Change-Id: I738088e6f36e8d0aa455a10f44e9957b1cbee527 </=
div>
<div style=3D"display:none"> Gerrit-Change-Number: 2477 </div>
<div st=
yle=3D"display:none"> Gerrit-PatchSet: 1 </div>
<div style=3D"display:none"=
> Gerrit-Owner: Nexory &lt;NexoryOSS@gmail=2Ecom&gt; </div>
<div style=3D"d=
isplay:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&=
gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvp=
n-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> G=
errit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<di=
v style=3D"display:none"> Gerrit-Comment-Date: Fri, 25 Dec 2026 17:58:35 +0=
000 </div>
<div style=3D"display:none"> Gerrit-HasComments: Yes </div>
<div=
 style=3D"display:none"> Gerrit-Has-Labels: No </div>
<div style=3D"display=
:none"> Comment-In-Reply-To: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt=
; </div>

</body></html>
--ooTqQu4R1Gc=--


--===============1865854854982595743==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============1865854854982595743==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============1865854854982595743==--

