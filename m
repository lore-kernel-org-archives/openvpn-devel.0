Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 796A3606A31A
	for <openvpn-devel@archiver.kernel.org>; Tue, 22 Dec 2026 19:06:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=F/CUx5O+;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=gmXBgOtK;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Mnlihbmp;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=Gb8rrxG7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=GWoFG/A1+cDk6mnBW1XjuHOqz1Ux+RttLo0pfDwvt7I=; b=F/CUx5O+Ht2QqIiS+Cber1KtaQ
	hAjyM3LNmuARSvS1DGeKoiW2r9LfaFOhStaZGUQ4DaIoo/KuXRv1Ed3GBmbEvQxReRSM+BB072vDv
	aIlI7F0ClTx/yTyG5wz9DiFI7aQrIECkSSKgIWmrm43n774fQ8ynz+FYXG0vMCXGP3bY=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xg5CA-000000002Ly-1MnD;
	Tue, 22 Dec 2026 19:06:46 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xg5Bs-000000002LU-0Jdj
 for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 19:06:28 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=SPTxfzrKTKghHjGXsg1wZBjgKk6RuFoE434yvT5UBMo=; b=gmXBgOtKmE3AiKwjejOZS/jYrx
 iYwQT2RW7nFEEhoOZzTgatTdBQ741aaRcz3vteOyD90Ra0MKIL0f8mVPBdLrVNVDVwq/8jcoVwQZ+
 23kxGMl5DzndINaADcmznCmUx9h6uFsa9bn2XxxIBFl+lD7sEjUPDumtNNXSM0FITxD0=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=SPTxfzrKTKghHjGXsg1wZBjgKk6RuFoE434yvT5UBMo=; b=Mnlihbmp5WCz6WTAV9oZJWypGt
 VTllN/bo2YjQjW+np60v/NyzJGDzYeVpAcKBpUQqqluw/qVBqSDhaEQOgF98siK3F5QnKsj3d60AI
 x5b3eWHIfwFBC0C1WVlHQMSdATVzl3VD/RB0hyMztSpwTrHND6WkLPv6fTvDmyEC1h4U=;
Received: from mail-wr1-f46.google.com ([209.85.221.46])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xg5Bf-000000003RW-3hDT for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 19:06:16 +0000
Received: by mail-wr1-f46.google.com with SMTP id
 ffacd0b85a97d-4efdb556955so575867f8f.3
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 22 Dec 2026 11:06:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797966369; x=1798571169; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=SPTxfzrKTKghHjGXsg1wZBjgKk6RuFoE434yvT5UBMo=;
 b=Gb8rrxG7BWUx9Xw6MVW0fzhbFqSWuLfSbfLkfq58N0BqwGOttUUS/rYYTIFevz7MhU
 k/nwxCZatQfjSNhuZot9m64pgJSvLD7cSo3cWt7CZO6j5wqpVew7E4DM5kLFs/CrSSQG
 B+8vRBbPLRcIRG9YCZ9059m/gVcChio5S0Hwq/80KgrsNp9f9P+QEq2VHufq0nKVIXAp
 LzqS5z/2hpD4Z4t4JKz8sQFE1lMwrwezq6LdNHsXRnT317KRjqGdO6/j8+Jk26bPmw/0
 EY+nW4HYgTgBVAV7XIUdDDRy4+HsrUeeeWquOGwAzdToqdFPsxLzUSpfT3F/2ociRLUM
 FB9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797966369; x=1798571169;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=SPTxfzrKTKghHjGXsg1wZBjgKk6RuFoE434yvT5UBMo=;
 b=OFNwMCX6j4v+xiZh70O5ceeXWkJtHqwwFN9Zs3Q23fuyRSjvKzXsXzKQUHuVnntqxM
 go1PPWQRrqGohBGXp9UcxL2MViN5EwJeUrUkFP3I4POIaK7llHpYnOo31CmcIYO3IUZO
 fbvnbVdm3DBRdmCh98IdYWDvRg/A1N0+nVSBuElF6ZGmYaiRctrRNvbqFPBV1jGLKdVR
 jxe81R2Z4xDK0E6UHfzuZikkDXr9pOhjEJk21AyhGFWvue75ZZMelnZ8KYil7dpkpLPC
 hQhqY7yRkD104SCw2ppK83ONi8nhl+IJgAKD1fauVHMxNYOUcmE+vRkn2T3vAlzwlfna
 ALVQ==
X-Forwarded-Encrypted: i=1;
 AL+hErErhSCbDbr7obRrf63Cs0lqHURBpgGTKZzg59fYMt0grVMHcI/BTjJ5TrUY3svzMvSqpY6ZYG+ZlvIvpZVJ@lists.sourceforge.net
X-Gm-Message-State: AB4q+uF1wHpb/JtsQ9AecwpPo9LyCtpnGoyIntWRhNekG8BuS6hQ7cK4
 PB2TUi6rB6N/wGsANlb4LLfvyCfbNpbxewzV4eqqdNgNbkKvCdB/nA5+joegL+45T5gtpPU3Yx8
 DiDQMMrtQpnJSOvGtDfzlRlqUeafWomxojOis/dgllefVaUWadofdTvuAYCw11C9XkQ7e
X-Gm-Gg: AZFdTZcu8RclnR/guh3mw28ZyUGj/KMIeqabu5UR8gfym1KZ6tMtt6FOVYRM0IJu1Fj
 XZimUgFQa3v6D362VYPwwJmMUgHLGLFu908eAHFnCLZ1oB44mcHTHherZynBnm4U8ZzIFPM3grG
 HZr7AWn6DNtxtdmPpQMLOVtKg9m802JaBc0WzYwu3VuFAFMIrIpMDdeIRho2eIBQWIZn2kXNaIa
 Z1bGaTaxH5ddBy/vnBsHGd/Mno0lYF5HHK+XkOHNmBd7zbjsj4p25aE8ZhixF956Vw6QPlbX8+C
 931uSDacXu+Oe5USQpJIvOYiVQiSnLY2LI8RbEtr5zXrlpdyZa9hY5i/2knnPvB8Q5bLdE2kbsJ
 oJan0msB3B7eAYlJzeHyepPPsMDSmD0xYIH5iu1NFtJ0J+MQL/8DGijHeE8upEOGMvza2J79SKH
 UIRC54ppedM9HFKcgqY8KZH63SFXASPvuuyZXXOLrgqsj5Ab8DoptSFeG1w571NkM4/2BjUvo1R
 luQyXz4cs4Ax+Lg19r5WytWRpzpMbBfHbPbF/ZhJUTP6djAn4lrEsCfs4qIGEHsp8gtOdPEkBUX
 4meXaxfCxkZZPpfSxGIW5pa/wJcSDvPwZJOmLVNK/hx5yzTFGQQ1UsFioXb6XpUhcVKhEzIF5qt
 u86XLFThgwBFcvErr4/gugeq15HeQfTP/eGT4/UgivXQIWCvSJoytnteRp90gH3b+c5f8044+n4
 cYDUryF6h1+nQ9XFNhxFNGuMh60L7CVgYqa2GOeQ==
X-Received: by 2002:a05:6000:240d:b0:4ee:161d:4435 with SMTP id
 ffacd0b85a97d-4f00e1e4f2bmr5538516f8f.53.1797966369054; 
 Tue, 22 Dec 2026 11:06:09 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef9d2c7288sm20862680f8f.58.2026.12.22.11.06.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 11:06:08 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 22 Dec 2026 19:06:07 +0000
To: Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I305e09ceb8fe4727638b39e20cc738aa23f2f43c
X-Gerrit-Change-Number: 2458
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2458?usp=email>
X-Gerrit-Commit: 2e46fb8ca9f58ce0a09f87d269ceb34f5b65a43f
X-Gerrit-Comment-Date: Tue, 22 Dec 2026 19:06:07 +0000
In-Reply-To: <gerrit.1797874601000.I305e09ceb8fe4727638b39e20cc738aa23f2f43c@gerrit.openvpn.net>
References: <gerrit.1797874601000.I305e09ceb8fe4727638b39e20cc738aa23f2f43c@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3ODc0NjAxMDAwLkkzMDVlMDljZWI4ZmU0NzI3NjM4YjM5ZTIwY2M3MzhhYTIzZjJmNDNjQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <6c2d1d4e41bc03f235bde8819d5d29b709712d72-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xg5Bf-000000003RW-3hDT
Subject: [Openvpn-devel] [S] Change in openvpn[master]: socket: Do not
 pretend getpeername returns a socket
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
Content-Type: multipart/mixed; boundary="===============3365912844852273839=="
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3365912844852273839==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="a8oG4acn3Bo="; charset=UTF-8

--a8oG4acn3Bo=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Frank Lichtenheld=2E

R=
=C4=83zvan Cojocaru has posted comments on this change by Frank Lichtenheld=
=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2458?usp=3Demail )

Change=
 subject: socket: Do not pretend getpeername returns a socket
=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 2: Code-Review=
+2


-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2458?usp=
=3Demail
To unsubscribe, or for help writing mail filters, visit https://ge=
rrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Gerr=
it-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I305e09ceb8fe47=
27638b39e20cc738aa23f2f43c
Gerrit-Change-Number: 2458
Gerrit-PatchSet: 2
Ge=
rrit-Owner: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: Ar=
ne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: R=C4=83zvan Cojoca=
ru <razvanc@mailbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2E=
sourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eo=
rg>
Gerrit-Attention: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Co=
mment-Date: Tue, 22 Dec 2026 19:06:07 +0000
Gerrit-HasComments: No
Gerrit-H=
as-Labels: Yes

--a8oG4acn3Bo=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Frank Lichtenheld=2E </p>
<p>R=C4=83zva=
n Cojocaru has posted comments on this change by Frank Lichtenheld=2E</p><p=
>Patch set 2:<span style=3D"border-radius: 3px; display: inline-block; marg=
in: 0 2px; padding: 4px;background-color: #d4ffd4;">Code-Review +2</span></=
p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2458?usp=3Demail=
">View Change</a></p><ul style=3D"list-style: none; padding: 0;"></ul><p>To=
 view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2458?usp=
=3Demail">change 2458</a>=2E To unsubscribe, or for help writing mail filte=
rs, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">s=
ettings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessa=
ge"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/View=
Action"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/ope=
nvpn/+/2458?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/>=
</div></div>

<div style=3D"display:none"> Gerrit-MessageType: comment </di=
v>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=
=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"=
> Gerrit-Change-Id: I305e09ceb8fe4727638b39e20cc738aa23f2f43c </div>
<div s=
tyle=3D"display:none"> Gerrit-Change-Number: 2458 </div>
<div style=3D"disp=
lay:none"> Gerrit-PatchSet: 2 </div>
<div style=3D"display:none"> Gerrit-Ow=
ner: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D=
"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eor=
g&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan Cojo=
caru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerr=
it-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>=

<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openv=
pn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: =
Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"disp=
lay:none"> Gerrit-Comment-Date: Tue, 22 Dec 2026 19:06:07 +0000 </div>
<div=
 style=3D"display:none"> Gerrit-HasComments: No </div>
<div style=3D"displa=
y:none"> Gerrit-Has-Labels: Yes </div>

</body></html>
--a8oG4acn3Bo=--


--===============3365912844852273839==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============3365912844852273839==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============3365912844852273839==--

