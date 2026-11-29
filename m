Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70642606A31C
	for <openvpn-devel@archiver.kernel.org>; Sun, 29 Nov 2026 04:16:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=NMT/rpvx;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Ek7l/8C/;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Ljzrl2Cf;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=RBVKhQdE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=NGk79INVui1OFqmzAtq3CJ1bkxVdHU00oE7ApKZweOs=; b=NMT/rpvx/8KjG5KmFLilUlwTKw
	yHFeivGOqieU6tBJfDi5NUkPVZIG5e0d4HEuzTR8d0WaeVIGaol0bLPa2o4qyCmqTMRD7TfiY+qPU
	NAPLd4yUoXiV3DfJeQc7pSXPWOLF2BxYQF2ORlbe2SR62+ttVxQV/9oStBd/udNTcVXA=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xXWLI-000000001EI-0f7T;
	Sun, 29 Nov 2026 04:16:48 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xXWLG-000000001E8-2A7i
 for openvpn-devel@lists.sourceforge.net;
 Sun, 29 Nov 2026 04:16:46 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=W1oVKH8WAcpeUur13J2qOBB2keIdvRJhKcUHB9DBx/M=; b=Ek7l/8C/Dx39+qvEsXHnnhiWn8
 Xdm4bWgA+IqIc2DKAw8gphZMI1y1bR8dehr8HkeWGY5mJ8VtVervdQmSfutOMif3nERfFe/eiDejE
 y/i9A9+Gm/3qJn9D2IlryLW4NXVDGQII5BUb328WzQYOiQ2W4zLTfH9F0U8Kj1ujp2kU=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=W1oVKH8WAcpeUur13J2qOBB2keIdvRJhKcUHB9DBx/M=; b=Ljzrl2CfNmswcuWYMeRO3Ugn6n
 RyUFLQb3ceXvt9hIFdGJTGh1rHaGaa95miyy6FwNCVv16gHybdA/RhQGFV6nwelMaZ2dHOpliIO7E
 88W8BI0Mlkeymy4Q2Nf5A8UNWNXbDupuGAwWU+lySawi89UbCOqmcmeByVNSGua4FNic=;
Received: from mail-wr1-f47.google.com ([209.85.221.47])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xXWLF-000000002sQ-3cZY for openvpn-devel@lists.sourceforge.net;
 Sun, 29 Nov 2026 04:16:46 +0000
Received: by mail-wr1-f47.google.com with SMTP id
 ffacd0b85a97d-49465892f7bso6849120f8f.1
 for <openvpn-devel@lists.sourceforge.net>;
 Sat, 28 Nov 2026 20:16:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1795925799; x=1796530599; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=W1oVKH8WAcpeUur13J2qOBB2keIdvRJhKcUHB9DBx/M=;
 b=RBVKhQdEhUZBsbZJqyJHYGwS+O0xFdYjiek7Pb63576CtiT1KIMK+VTmlZflPEyis9
 3F3cpzUAnlGPZPhEPz2O7zY/aJLchsYIamWmr7Y7ZrtRcuHPDRheQmiDYSeqRaGPDHr+
 /eYUiCEP9lX//mGEP60/JPJ3PEvyTul0M6KyfzDjX+V+J3qsfaDNnq8G7Hd/1J3kM8N0
 HQVGkCO60XFYUVbUNwIwN4ak6DTgI5wWEv5lTRMCCSNYHncZpy/BnXAgfOJ8VOKStpjC
 iYAiROf0UVkbgEIv9lNGbC2V9khpgW4TXwOc63uTSrmUGQoanEWCBo0ZZhzz8kzdJZQg
 Pe5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795925799; x=1796530599;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=W1oVKH8WAcpeUur13J2qOBB2keIdvRJhKcUHB9DBx/M=;
 b=Lto5tm9pQs25Y3Wh6p/myZRGEIfH6VJwSHC4T8re6R0KiCiHL8twmbSgRUgRMm3Fjn
 UkZHGyKRPCRsAQlrPKgI3X+O6H1JxFbsy9nq0aSKr8yxPCAQfWGbW1sSrTMXz4YajXwG
 OrW5iDTSNnzTxCTWSLHuzA06LsxmU3y0XYx8Ie82KuhezIHWrRIOgAcJKisx6kwVhEda
 dQZTGO8kT+pf9ohI/ReJ97R95/Uf7KpWCochSx55/De0EoEefiETWaJTJGo7bnrjhBaG
 0q5NLRahF7ox0e2OJSfo/hodGTD05wU/LExIHE4vxTFRGWnN/57mOAeniSCuJgIS2Tkd
 mtPg==
X-Forwarded-Encrypted: i=1;
 AL+hErGLEpB6XzEqtzfx8OIfz44/miXKPFV9ED71XU9TS6NzdS18u0LhWGgIM1ivAfIAJ6ZOx2UPczN2rntJgo8I@lists.sourceforge.net
X-Gm-Message-State: APuU4Z+dvP42Dmj2fKHa78prgPIrAp2Q84xo5Fk86tYhY9AG2OZF5klc
 Rc9yEe9uw1rRF5wZkorpURuqZjBOmu6Km9aCUsgnOQr86spr2cY6Qn0Fio1DqEZKjVCuU+I0MZe
 gfsOre3fBg5LK+FR6xtHz77sW/4WjwTmEW+Lp8k9YGSNCVElK6hJi+KngYki1wkNDzrDvlJ4h6f
 dF2IxzbA==
X-Gm-Gg: AZFdTZe7GtgTiOfU9yz2O7ZGgNSNXeh0GfO/e2xVLxAhrikqW7crrhRKhBQq9XUXAny
 FTv2nyr0LAMdRUGu+VWNQdEhMYFOYZPBLEAZK3OmwPtS1kvNf377DkuCP8BGnn29nO7MRE9HneD
 uRMqaJWkwhOGtv12bhJKN6LB3+YUpzt8JU6j9ZDhUsY31JS5M3cPTGnmzJAbGQjWeWkXMBysvY6
 0vIwvTbokpo44+UK1BGcDQKGT46UAbqSRhUP9BepHDKXNyiVgIpozABsnfyv3XQqiNbW+6usfYS
 YlPVYEyPIrrPZPBpUoIJlS3RxuLkfp994S6uoS4udwVX6sNuRR64R/f+g8UR/7uQqNlRZm38aQv
 KfWew9dMln5QhUDnv39Cc1SB1yl+8Rf1/VOXNZ9lUY1YfYd6bdIK58JpVppUYqxy7U22ahw3cgH
 ZBghxWbZWaa4/u53avCR4qIX8xpQnBEpcGu8oCg57DUlhfpWeBbko9XIDjumM5BznT7ABHh7Fim
 rUWdikxvvqvy8mZwGLQ9EDDawv4IKGP71CB+EsqYKLRYUdq1kokGeYcymmccXUpec0cfTyuWm+/
 hqLWEYm6P8XvKGLrfCHeABHmIbML52uWjUyF+6e4YFKox0HEMETRbEF/6gCvaxYgai0ovAHtoSZ
 puGCb4nmZhTBM1/n/rX3/dyjQVU9FFXM7x0ulWb7qvkAr1S9nj5qcINZiPS1wUiAgD2HryCzpIr
 fZuxS45vDuCyMUoe888UzRn1+NhO5JFdcRJe63
X-Received: by 2002:a05:6000:4304:b0:4a3:1e75:16c9 with SMTP id
 ffacd0b85a97d-4abb4c7bb49mr53740788f8f.40.1795925799008; 
 Sat, 28 Nov 2026 20:16:39 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6baa397asm57239056f8f.48.2026.11.28.20.16.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 28 Nov 2026 20:16:38 -0800 (PST)
X-Google-Original-From: "Aravind O R (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sun, 29 Nov 2026 04:16:37 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I8fe2cbeadde3bad2185c4cee824ed2fe307e29e2
X-Gerrit-Change-Number: 2213
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2213?usp=email>
X-Gerrit-Commit: 28db47113dd19df5188c5f995d49c648e2c54c0a
X-Gerrit-Comment-Date: Sun, 29 Nov 2026 04:16:37 +0000
In-Reply-To: <gerrit.1794933726000.I8fe2cbeadde3bad2185c4cee824ed2fe307e29e2@gerrit.openvpn.net>
References: <gerrit.1794933726000.I8fe2cbeadde3bad2185c4cee824ed2fe307e29e2@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk0OTMzNzI2MDAwLkk4ZmUyY2JlYWRkZTNiYWQyMTg1YzRjZWU4MjRlZDJmZTMwN2UyOWUyQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <e75f87bfbf3ddab4c3cf9a12e4f1f6fb6f119dc7-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 2.0 (++)
X-Headers-End: 1xXWLF-000000002sQ-3cZY
Subject: [Openvpn-devel] [M] Change in openvpn[master]: configure: add
 compiler and linker hardening flags
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Aravind O R \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: aravindor@gmail.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, frank@lichtenheld.com
Cc: "Aravind O R \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============6968100919123163459=="
X-Spam-Status: No, score=-1.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============6968100919123163459==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="svJExaVbHzM="; charset=UTF-8

--svJExaVbHzM=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Frank Lichtenheld=2E

A=
ravind O R has posted comments on this change by Aravind O R=2E ( https://g=
errit=2Eopenvpn=2Enet/c/openvpn/+/2213?usp=3Demail )

Change subject: confi=
gure: add compiler and linker hardening flags
=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 2:

(1 comment)

File configu=
re=2Eac:

https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2213/comment/eb4c6c0f_=
022f7be3?usp=3Demail :
PS2, Line 1364: 			ACL_CHECK_ADD_HARDENING_FLAG([cfl=
ags], [-mbranch-protection=3Dstandard])
> Fails to build on FreeBSD 15 with=
 the following error [=E2=80=A6]
Done in patch set 3: -mbranch-protection i=
s now only tried for arm64, and -fcf-protection only for x86=2E Details in =
the patch set comment=2E



-- 
To view, visit https://gerrit=2Eopenvpn=2En=
et/c/openvpn/+/2213?usp=3Demail
To unsubscribe, or for help writing mail fi=
lters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-Me=
ssageType: comment
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Cha=
nge-Id: I8fe2cbeadde3bad2185c4cee824ed2fe307e29e2
Gerrit-Change-Number: 221=
3
Gerrit-PatchSet: 2
Gerrit-Owner: Aravind O R <aravindor@gmail=2Ecom>
Gerr=
it-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Fra=
nk Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-CC: openvpn-devel <openvpn-=
devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openv=
pn@rfc2549=2Eorg>
Gerrit-Attention: Frank Lichtenheld <frank@lichtenheld=2E=
com>
Gerrit-Comment-Date: Sun, 29 Nov 2026 04:16:37 +0000
Gerrit-HasComment=
s: Yes
Gerrit-Has-Labels: No
Comment-In-Reply-To: Frank Lichtenheld <frank@=
lichtenheld=2Ecom>

--svJExaVbHzM=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Frank Lichtenheld=2E </p>
<p>Aravind O =
R has posted comments on this change by Aravind O R=2E</p><p><a href=3D"htt=
ps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2213?usp=3Demail">View Change</a></=
p><p>1 comment:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D=
"margin: 0; padding: 0;"><p>File configure=2Eac:</p><ul style=3D"list-style=
: none; padding: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=
=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvp=
n/+/2213/comment/eb4c6c0f_022f7be3?usp=3Demail">Patch Set #2, Line 1364:</a=
> <code style=3D"font-family:monospace,monospace">			ACL_CHECK_ADD_HARDENIN=
G_FLAG([cflags], [-mbranch-protection=3Dstandard])</code></p><p><blockquote=
 style=3D"border-left: 1px solid #aaa; margin: 10px 0; padding: 0 10px;">Fa=
ils to build on FreeBSD 15 with the following error [=E2=80=A6]</blockquote=
></p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-w=
ord;">Done in patch set 3: -mbranch-protection is now only tried for arm64,=
 and -fcf-protection only for x86=2E Details in the patch set comment=2E</p=
></li></ul></li></ul><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2213?usp=3Demail">change 2213</a>=2E To unsubscribe, or =
for help writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2E=
net/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"htt=
p://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=
=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://=
gerrit=2Eopenvpn=2Enet/c/openvpn/+/2213?usp=3Demail"/><meta itemprop=3D"nam=
e" content=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerr=
it-MessageType: comment </div>
<div style=3D"display:none"> Gerrit-Project:=
 openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<=
div style=3D"display:none"> Gerrit-Change-Id: I8fe2cbeadde3bad2185c4cee824e=
d2fe307e29e2 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2213=
 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 2 </div>
<div style=
=3D"display:none"> Gerrit-Owner: Aravind O R &lt;aravindor@gmail=2Ecom&gt; =
</div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-=
openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Review=
er: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"=
display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourcefor=
ge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne Sch=
wabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none">=
 Gerrit-Attention: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>=

<div style=3D"display:none"> Gerrit-Comment-Date: Sun, 29 Nov 2026 04:16:3=
7 +0000 </div>
<div style=3D"display:none"> Gerrit-HasComments: Yes </div>
=
<div style=3D"display:none"> Gerrit-Has-Labels: No </div>
<div style=3D"dis=
play:none"> Comment-In-Reply-To: Frank Lichtenheld &lt;frank@lichtenheld=2E=
com&gt; </div>

</body></html>
--svJExaVbHzM=--


--===============6968100919123163459==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============6968100919123163459==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============6968100919123163459==--

