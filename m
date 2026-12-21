Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA170606A336
	for <openvpn-devel@archiver.kernel.org>; Mon, 21 Dec 2026 14:16:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=loEG2vF+;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=QGio3i2f;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=DNOMwDcY;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=Bo2/9WE0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=0kgy8AiB+m0FCnLU3KIY2ui4s0n15XLxiwOfXX55S6w=; b=loEG2vF+dU9NkLMpl2c+gCOjK7
	w5quQSpVlKRtMmb2uOoh1jGTgsjDKox2yvaiYg91A7DX3b4icgM//ynslzukibABiZAgzFahVo4S+
	mAd/uW6xjGWxuRzC/E9jMnIOGvgNkYPrg4YGAGCUHpy6Ft9S6zdg4zwKb5R6Mx2HBTNk=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xfeC7-000000006CL-18ef;
	Mon, 21 Dec 2026 14:16:55 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xfeC6-000000006CA-1wco
 for openvpn-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 14:16:54 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=NKt9yogp9n+/h/Ox0ZEZxFY4mgYEjl9E1vHeu81JJng=; b=QGio3i2fzKnWG7OB01m9Z0NcHN
 9FTTR1hBEooUJI5LNHHwsPDIJVtUHQB2Rj2cQrCWUUPiGzPLO0Ffy5PLK24NECgHhAkIQmdHkkB9K
 tl7KaxIMUeE/EQD6ye1z2ymPiBbEtBxsjr2PG4h+rmYT4/+rC81HGSm87MHgYuMQJN20=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=NKt9yogp9n+/h/Ox0ZEZxFY4mgYEjl9E1vHeu81JJng=; b=DNOMwDcYgYUfizKGbNByEeBfys
 O2tXGAE94h7I+JGLcIesktNoblNI7s+lURfe+ReqcjrcFF1zl9qryjiJe88iOqIxV/1EVRHdw6Oek
 ufMAlAWOHIoNmsm7aGoxT3nJhQSWJbA08DcjB3kRj0bDa13Teo4y4/GGfHHAmQMzMguQ=;
Received: from mail-wm1-f41.google.com ([209.85.128.41])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xfeC4-000000004CO-3l5S for openvpn-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 14:16:54 +0000
Received: by mail-wm1-f41.google.com with SMTP id
 5b1f17b1804b1-4bd88ecdb6cso37137735e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 21 Dec 2026 06:16:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797862606; x=1798467406; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=NKt9yogp9n+/h/Ox0ZEZxFY4mgYEjl9E1vHeu81JJng=;
 b=Bo2/9WE02yG99bAq/YvKAQWZmdXS6CNcTueQZGMMv8BXDWyMyi4aEZdl0JY249VJoQ
 gMut7bnUaiyaDNYMjVz85/W2VutozddCeGG/7x0JkcGXiM0riVcZWxSmtCrC4+Otx7c0
 Cm7TGFR3+vHav9GtxHiz+oB79gyyLiwt1q9gRJDWNpVGB3pjDmolN1BOb+K8e5s2NoqG
 wgYEAzHuj/Qmd78vuoLd3XFNsQU3WRp+yWQHlJpiEpeT7mNBh2E3sxydvXX/cqxT7zWH
 0djzMBKRrkHRCRq4d/0bcTCHyeyBXkzk5HUbIL89msYe0S4eELFFfX0rGaxqpwY5pxSM
 WdSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797862606; x=1798467406;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=NKt9yogp9n+/h/Ox0ZEZxFY4mgYEjl9E1vHeu81JJng=;
 b=vqhSHI/5nxAI0WueRFLR3EimbPo12mwGsHNUFH4/i5+VWtLq36pV1m6vK5P3jIWua1
 eqztCOIL2JTWiHG5qHCTi/cDiIP0Safo3K5jxNXJ9GUTYFLbB85gegRpEHcpb55Yx+mU
 4ZSDr3Hs0eBuc1ptYPmuM/aqVFc59KLBwWJjm6Bv+7Frz+SMM+d6qw4HJnj3dH53HEW+
 jvyi5bXYKV6or+39eQQ7zE/u/e61XjJK8e/MfYFdlpji98X2Cs/P8JXCXK2YnPlInElS
 OwOxYF69sxhV6jV1BvJirnHfC6TJ0qdqZdIm+tGm+uTdYQv0RL0atBR/imMhZPMvhO4R
 h6qg==
X-Forwarded-Encrypted: i=1;
 AL+hErH7gUZFYxeSiEKJDFJ/IqPvk8lRJ4jEJ0BC8xpZphiJ7+gtd3fMUO0h7YIBISJ1zYh7JhYA96O1ymU8JNWi@lists.sourceforge.net
X-Gm-Message-State: AB4q+uHZSrpZi2OYh++RJN3F1UdO8NzZf6sTorEYLLxiIiOdAVfAg2dE
 OBK1X9q4Bu2q+frbd0zt3ZV2SXXm2DUe1PbmtjgB4c4u5TjUh+ts7/eiAtpD/nKlgU28/y3dOQE
 hi2ANBm+Un9VB791L4+F6KMY+TyqVOd2Ctb8aZlwkQ3mPM3lc6jL3wqf8RHMspHdnaMLh
X-Gm-Gg: AZFdTZeWwWaF2k8u5+kM7X2bm0rIwhM16Dnedeq23wGW9pR2jACljoPV47OAhFymfaq
 9qWl34sV6cSf6F+NU6RJyv7KkvNJCLP+RwxJndNYFUQwwE2fWcpDplo3j+oAvCybJxKhIVvIiVj
 24J33mX3oFlSiBUm9vzx7tPYhW74YIWZpHfi7J+OnCXBbtyG6JaTIzvgdo/9GX61SOdGiwFQnho
 +JNGRAdlP3Sm+k4hcFL74EXCZlddCMbVMHU4pTLxXX4HbPUK84Hto6ebl21xJATa4vwIjde3HJp
 vKXLaifzdSvrSUlk7t4Y5yN+ofVCFpAjVj4Gq8r2PTOQ9mBcnwjq8jNaskXSSmhr1gzWIHJ0Ep8
 aqbk5YZ+Ina6yIjk8oyVzDHjp0FFsWi2yY9I0L0UL+sjRa9viHzIlcx1PV/mJUikJ3FqtNTQ4FT
 MdlkYHIPYToj/SX1RKl8GYCjJHBdKLQ9weH7gbWBnvYslD/KuiqBRZ6VOrCL9uX3F2kBb0PTMPC
 ZDX4Zd9yqLr1UKd7gT3YgQtf4Rbo84TtMJyZvLDutn5zcEyE6xljvBIa1xVO7xa9CMZM/mTuwXy
 +25jaSsLllFFhGicgJBDQ4UNtHA9yGxHpNhYMdTp8GA7d5Mn1scf6+kvx+3YdYTIuy/6nXyGFm+
 G6VPZZOXZI64REZw8sJ61gJdOKkzpTCWCQGogjtPgzzRlHJWcf9lizosm9ZlE9ImSTVNs+8QnpV
 KH4kuxiNfhp3Co3tLnKGAmKLY=
X-Received: by 2002:a05:600c:4f47:b0:4bd:c852:6e2e with SMTP id
 5b1f17b1804b1-4bdc8526f88mr29201075e9.21.1797862605700; 
 Mon, 21 Dec 2026 06:16:45 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae4f74adsm218096385e9.14.2026.12.21.06.16.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 06:16:45 -0800 (PST)
X-Google-Original-From: "Yuriy Darnobyt (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 21 Dec 2026 14:16:44 +0000
To: Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: Ic9d0c23cdc4a7c3986a159beb584d6596d4b26fb
X-Gerrit-Change-Number: 2453
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2453?usp=email>
X-Gerrit-Commit: 3503a5ecd47d7dfb30bd23bb8e709b6c4000dd4a
X-Gerrit-Comment-Date: Mon, 21 Dec 2026 14:16:44 +0000
In-Reply-To: <gerrit.1797855271000.Ic9d0c23cdc4a7c3986a159beb584d6596d4b26fb@gerrit.openvpn.net>
References: <gerrit.1797855271000.Ic9d0c23cdc4a7c3986a159beb584d6596d4b26fb@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3ODU1MjcxMDAwLkljOWQwYzIzY2RjNGE3YzM5ODZhMTU5YmViNTg0ZDY1OTZkNGIyNmZiQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <f760f3358158577efd7e6e7170ec6291eb6914cd-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xfeC4-000000004CO-3l5S
Subject: [Openvpn-devel] [S] Change in openvpn[master]:
 gerrit-submit-from-mail.sh: Ensure that Change-Id is generated
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Yuriy Darnobyt \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: yura.uddr@gmail.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, frank@lichtenheld.com
Cc: "Yuriy Darnobyt \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============7966828765423555395=="
X-Spam-Status: No, score=-4.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7966828765423555395==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="Og89f33/+4o="; charset=UTF-8

--Og89f33/+4o=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Frank Lichtenheld=2E

Y=
uriy Darnobyt has posted comments on this change by Frank Lichtenheld=2E ( =
https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2453?usp=3Demail )

Change subje=
ct: gerrit-submit-from-mail=2Esh: Ensure that Change-Id is generated
=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 1: Code-=
Review+2


-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/24=
53?usp=3Demail
To unsubscribe, or for help writing mail filters, visit http=
s://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: commen=
t
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Ic9d0c23c=
dc4a7c3986a159beb584d6596d4b26fb
Gerrit-Change-Number: 2453
Gerrit-PatchSet=
: 1
Gerrit-Owner: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Review=
er: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Yuriy Darnob=
yt <yura=2Euddr@gmail=2Ecom>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=
=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=
=2Eorg>
Gerrit-Attention: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerri=
t-Comment-Date: Mon, 21 Dec 2026 14:16:44 +0000
Gerrit-HasComments: No
Gerr=
it-Has-Labels: Yes

--Og89f33/+4o=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Frank Lichtenheld=2E </p>
<p>Yuriy Darn=
obyt has posted comments on this change by Frank Lichtenheld=2E</p><p>Patch=
 set 1:<span style=3D"border-radius: 3px; display: inline-block; margin: 0 =
2px; padding: 4px;background-color: #d4ffd4;">Code-Review +2</span></p><p><=
a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2453?usp=3Demail">View=
 Change</a></p><ul style=3D"list-style: none; padding: 0;"></ul><p>To view,=
 visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2453?usp=3Dema=
il">change 2453</a>=2E To unsubscribe, or for help writing mail filters, vi=
sit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">setting=
s</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><d=
iv itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction=
"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+=
/2453?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div>=
</div>

<div style=3D"display:none"> Gerrit-MessageType: comment </div>
<di=
v style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"disp=
lay:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit=
-Change-Id: Ic9d0c23cdc4a7c3986a159beb584d6596d4b26fb </div>
<div style=3D"=
display:none"> Gerrit-Change-Number: 2453 </div>
<div style=3D"display:none=
"> Gerrit-PatchSet: 1 </div>
<div style=3D"display:none"> Gerrit-Owner: Fra=
nk Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display=
:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </=
div>
<div style=3D"display:none"> Gerrit-Reviewer: Yuriy Darnobyt &lt;yura=
=2Euddr@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-CC: open=
vpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=
=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=
=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Frank Lich=
tenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none">=
 Gerrit-Comment-Date: Mon, 21 Dec 2026 14:16:44 +0000 </div>
<div style=3D"=
display:none"> Gerrit-HasComments: No </div>
<div style=3D"display:none"> G=
errit-Has-Labels: Yes </div>

</body></html>
--Og89f33/+4o=--


--===============7966828765423555395==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============7966828765423555395==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============7966828765423555395==--

