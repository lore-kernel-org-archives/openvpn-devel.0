Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93013606A31A
	for <openvpn-devel@archiver.kernel.org>; Sat, 26 Dec 2026 12:58:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=F1rUCPAk;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=MI8zyTXH;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=RgqTyoIj;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=Lvd0E2jh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=DejFWiIB60yIkG+Yiph8UsYGxPybVEqE/dkbXxUr/js=; b=F1rUCPAkCDrj4gcxONFsIhgzUb
	S7V93DK1uzbMPGttPF6H1/O4zR8b4AFFImIycsMnBpTqINBvWJHrKHLsf0MvmPejhx0p+BHctLNVl
	meCR0Qb1Lp0N89BA0RpoYx6rLPKPHDeEMeMKnkRvs6xWnNVKCceOVsswdCUAIyJ96eF0=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xhRLj-000000007iC-1Fli;
	Sat, 26 Dec 2026 12:58:15 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xhRLi-000000007hz-0xgw
 for openvpn-devel@lists.sourceforge.net;
 Sat, 26 Dec 2026 12:58:14 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=jWf2Fh7xFCFwOZCDGD+KEzYtS0Tm/v+VzJIn7mJFM6c=; b=MI8zyTXHjYjZoZa3q3HDjaz3o+
 +U94g/r0B7861pf97JuJQFkxSauylOD7muhyGv3SwPY2dm5u7tbd6gUOnwZV31+4aZDuYGPqX0Msp
 nNIQlAMhVRsaNI8xF+z8ZctLZpUpZ5x70PKwyMSHw6UKyUQSt+TPtEQzoDv2jcPZ6vrI=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=jWf2Fh7xFCFwOZCDGD+KEzYtS0Tm/v+VzJIn7mJFM6c=; b=RgqTyoIjyF+zgjlzpCBd5MTqWl
 BBZIiD/u3calp/SiQTa0J33IZULxjVProrRixIjeM2oxy4eccB7DixqNT3mWBK2CK8GStgXwEKXxW
 1AxYzPyMZ+8wsFcDoL8+EltD0KECdZmOophN/gt669I8a88gLDxzGmoPyyE2icmq0/kY=;
Received: from mail-wr1-f46.google.com ([209.85.221.46])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xhRLh-000000004cg-2Qh9 for openvpn-devel@lists.sourceforge.net;
 Sat, 26 Dec 2026 12:58:14 +0000
Received: by mail-wr1-f46.google.com with SMTP id
 ffacd0b85a97d-4f14dee8137so1243478f8f.0
 for <openvpn-devel@lists.sourceforge.net>;
 Sat, 26 Dec 2026 04:58:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798289887; x=1798894687; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=jWf2Fh7xFCFwOZCDGD+KEzYtS0Tm/v+VzJIn7mJFM6c=;
 b=Lvd0E2jhou3dy6aTEOw5Q2ersEvvS+JSh1VZ19KMKVPw5SseX6ytRYmo+yyxL8skTK
 AMBHYTf9mgfBCk9GADtSTFUMUQYBFvKhLB8XQVnzxtsqwPw/OTtrTAC2YYhnvWUzIUp4
 wfmdvZAt0fOBPAkqlIJOb5Loz9d2Gg/y4jfrK//YM/5kEbr6g/uiW/Kns1rN7JAXkzpR
 qgnc3vbKI/Wqh5UuKSWsNeDXJ1mN3X8hP1GQdb9TU4pVZhhWWWEAKmanjEY+5YrzSyQy
 wFvprH9HgP8aaqbzoPDSLjIpwbsJ+AmpoDJybujS8sESwdIRNAxqyONXlJNFEkLRq/yR
 umIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798289887; x=1798894687;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=jWf2Fh7xFCFwOZCDGD+KEzYtS0Tm/v+VzJIn7mJFM6c=;
 b=tp/MPsDtmr377NbJkcZygMKGKKBDS9NjYnRDi0pT8g4FpzgTFk+FnA7VKO8vH3urDS
 gqLF5WCFW5uVyaws6HeDh21fwIOcyZV7j7+SXvaivr3Bbg+CUBIWpOUw08xyf2pGYJQc
 IFVhAj7pWanD+LfZg4R0bOvTMCalQbsnEfh2Sq1N9cOuPGdLmAritSgsMki6b1eP9+TK
 V+OJTIxwz65DTmSg85zye8cmoJ1xYZc5ysVasYF3FWDAgdur3hsE2SnIVLiv/63QLK0x
 frC7z8kSDDffny0EFxVkCG9/NgoaQhU5aBlPUUxgG+/q91ZCKxK23ru5bqxDBl0N2M/w
 ChaA==
X-Gm-Message-State: AB4q+uGZz3YwiqkpSlikuu/ra5Csgzz5FRDq7gnB6Al2uPOSPxc3vngJ
 ZlxSnaGGojZuYDd0CmJlJMbNw7JHhhdgR3gbNbVovJxXY3UTwieCFXfFe5xKZVmbFJRJKIvhAuM
 6x95HX50tb4x8J3fFiK5+uQRYLyeF34unQMZCSuZz35PsPMwCOiRwy9i+v7meG3UFdLWWWNc2og
 xASbl3zQ==
X-Gm-Gg: AZFdTZcy4Tm+G4BVOQgNkwfcK1FBvds1MhAG6Kcf1fL1zkV6aDwzPRyxSAL8WZcf/nO
 uItZ+Jct6SG+owNQ6CJ3aXfJPztJRW3OeJa5TMLOgstGNVhBkg5TL/Cw90sD7e+NGJZ3Ri7UBnO
 vyq9aorsYKx6jXruOewTs9sIdWhvelo7EjpjxObFInGs31CQycdYdsX+jKm0Jrw5AD5v60A+sQu
 w+nsJS+dpHUbd185OKZD6oTbHgY2T/mOtq/86H3P0cntJe6kI55bn8VP3AAFFMBVYw5ud5v7K0d
 jyvOorSSeBrR8IN2CRBKDoCCfCcZzv6HveK7bIl6Qs9wPuSGo6m3JrGx5Gt5f98hZfvM9T04D3R
 mYAHX7E+AgfbqaV2XvZ/3ZIohL5GVjYjD782zZx3QNASUOV2V7MG1VYQ++WkAob4GXpiggRonwP
 nmLg1LmlOfAxzXj7C9CrbSCoEO1/TLEnMYbde6Er6z9QnrSc3wUMBEWFfcBIRz/IIA5aC5WtdRu
 cjDYMdzBnlVMzSwbVLyln8nzJ1KykFXBrQhuT6QHgrvVYvjNDEvDFuU7TTXljO50IjwyslooiaL
 9Gvscm4A0g8xmC+OfMJLIuFL9x0Djr70Hd2SpxnV8ssXqubgJgNOV3Y9noEZapYujbM5oTb+hIz
 JHOHANffDuGRfHU+UbyxcYO9lHKczfOTVXgMrBKN0eflsTPFDefCSqWilTxylWObH7+9+Uy8icn
 kIV9uG5qVb4C3P2ER1Y7VqWwKnm6kp5ZPL4MueDQ==
X-Received: by 2002:a05:6000:18a5:b0:4f1:5c65:3444 with SMTP id
 ffacd0b85a97d-4f15c653761mr6143871f8f.16.1798289886611; 
 Sat, 26 Dec 2026 04:58:06 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef510accc5sm49530428f8f.59.2026.12.26.04.58.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 04:58:06 -0800 (PST)
X-Google-Original-From: "Arne Schwabe (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sat, 26 Dec 2026 12:58:05 +0000
To: =?UTF-8?Q?Camilo_Andr=C3=A9s_Mendoza_Pava?= <camilomendoza.dev@outlook.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: Ifd40466313e318a06fa711aa4f7fd1b90515f743
X-Gerrit-Change-Number: 2489
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2489?usp=email>
X-Gerrit-Commit: c2cee4a8626dc43eeadb12f31b16744b09871ce5
X-Gerrit-Comment-Date: Sat, 26 Dec 2026 12:58:05 +0000
In-Reply-To: <gerrit.1798288123000.Ifd40466313e318a06fa711aa4f7fd1b90515f743@gerrit.openvpn.net>
References: <gerrit.1798288123000.Ifd40466313e318a06fa711aa4f7fd1b90515f743@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4Mjg4MTIzMDAwLklmZDQwNDY2MzEzZTMxOGEwNmZhNzExYWE0ZjdmZDFiOTA1MTVmNzQzQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <82bf5f71af8400b70667f99e84531be7035f2407-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xhRLh-000000004cg-2Qh9
Subject: [Openvpn-devel] [M] Change in openvpn[master]: ssl_util: only
 accept complete numbers in the peer info
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Arne Schwabe \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: arne-openvpn@rfc2549.org, camilomendoza.dev@outlook.com,
 openvpn-devel@lists.sourceforge.net
Cc: "Arne Schwabe \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============3374622939025730349=="
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3374622939025730349==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="/b0qcDgjc5Y="; charset=UTF-8

--/b0qcDgjc5Y=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Camilo Andr=C3=A9s Mendoza Pava=2E

A=
rne Schwabe has posted comments on this change by Camilo Andr=C3=A9s Mendoz=
a Pava=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2489?usp=3Demail )

=
Change subject: ssl_util: only accept complete numbers in the peer info
=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 1: Co=
de-Review-2

(1 comment)

Patchset:

PS1: 
I am not a fan of this=2E This f=
ixes something that is not really a problem but does it with adding a lot o=
f extra code and making the overall code quality worse=2E



-- 
To view, v=
isit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2489?usp=3Demail
To unsubsc=
ribe, or for help writing mail filters, visit https://gerrit=2Eopenvpn=2Ene=
t/settings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-Project: openvpn=

Gerrit-Branch: master
Gerrit-Change-Id: Ifd40466313e318a06fa711aa4f7fd1b90=
515f743
Gerrit-Change-Number: 2489
Gerrit-PatchSet: 1
Gerrit-Owner: Camilo =
Andr=C3=A9s Mendoza Pava <camilomendoza=2Edev@outlook=2Ecom>
Gerrit-Reviewe=
r: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <open=
vpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Camilo Andr=C3=A9s M=
endoza Pava <camilomendoza=2Edev@outlook=2Ecom>
Gerrit-Comment-Date: Sat, 2=
6 Dec 2026 12:58:05 +0000
Gerrit-HasComments: Yes
Gerrit-Has-Labels: Yes

--/b0qcDgjc5Y=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Camilo Andr=C3=A9s Mendoza Pava=2E </p>
<p>Arne Schwa=
be has posted comments on this change by Camilo Andr=C3=A9s Mendoza Pava=2E=
</p><p>Patch set 1:<span style=3D"border-radius: 3px; display: inline-block=
; margin: 0 2px; padding: 4px;background-color: #ffd4d4;">Code-Review -2</s=
pan></p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2489?usp=
=3Demail">View Change</a></p><p>1 comment:</p><ul style=3D"list-style: none=
; padding: 0;"><li style=3D"margin: 0; padding: 0;"><p>Patchset:</p><ul sty=
le=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; padding: 0 0 0=
 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvp=
n=2Enet/c/openvpn/+/2489?tab=3Dcomments&amp;usp=3Demail">Patch Set #1:</a> =
</p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-wo=
rd;">I am not a fan of this=2E This fixes something that is not really a pr=
oblem but does it with adding a lot of extra code and making the overall co=
de quality worse=2E</p></li></ul></li></ul><p>To view, visit <a href=3D"htt=
ps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2489?usp=3Demail">change 2489</a>=
=2E To unsubscribe, or for help writing mail filters, visit <a href=3D"http=
s://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div it=
emscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itempr=
op=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D=
"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2489?usp=3Demail"/=
><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<div style=
=3D"display:none"> Gerrit-MessageType: comment </div>
<div style=3D"display=
:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-=
Branch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: Ifd404=
66313e318a06fa711aa4f7fd1b90515f743 </div>
<div style=3D"display:none"> Ger=
rit-Change-Number: 2489 </div>
<div style=3D"display:none"> Gerrit-PatchSet=
: 1 </div>
<div style=3D"display:none"> Gerrit-Owner: Camilo Andr=C3=A9s Me=
ndoza Pava &lt;camilomendoza=2Edev@outlook=2Ecom&gt; </div>
<div style=3D"d=
isplay:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&=
gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvp=
n-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> G=
errit-Attention: Camilo Andr=C3=A9s Mendoza Pava &lt;camilomendoza=2Edev@ou=
tlook=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Comment-Date: Sa=
t, 26 Dec 2026 12:58:05 +0000 </div>
<div style=3D"display:none"> Gerrit-Ha=
sComments: Yes </div>
<div style=3D"display:none"> Gerrit-Has-Labels: Yes <=
/div>

</body></html>
--/b0qcDgjc5Y=--


--===============3374622939025730349==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============3374622939025730349==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============3374622939025730349==--

