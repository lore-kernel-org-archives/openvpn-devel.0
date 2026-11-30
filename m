Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8714606A6A6
	for <openvpn-devel@archiver.kernel.org>; Mon, 30 Nov 2026 09:30:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=RxPu8bwI;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=AzJRbxhz;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=fxW3deqt;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=Kv3ExUaq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=z0BF5BC8Gd96f3a9KF5J2MAbqwiKhCLe/4TB+sZRoJo=; b=RxPu8bwIVhIZHgf1dJw9EavrKn
	u9lTQmIXjEJWy7jnQ2zrjpzWptujyufaQb9GavBokfm+Jpf1iDR2N2XoUPzo9b8DCWqDc0lUjDlSz
	sTozozbDLjtR6WopsvO66DnLl7UTtRNSg1YgojQbigGqKCu05u/hIIoB75FX38FvLFdY=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xXxia-0000000053f-1G15;
	Mon, 30 Nov 2026 09:30:40 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xXxiZ-0000000053Z-3ksM
 for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 09:30:39 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=uxgFEUcHeUiKG586pi2JYOTkINl67OwsxzlXlB5xtB4=; b=AzJRbxhzmDh9c87ks7tCud+/4d
 kwxFEHO1utgH4eR73QVwIcIGSjVMnkT+851GQgZQ8A5cPcQrSAjG0i2kPZsyJcDIKiEPkVQJsLC+5
 SyfikfxDntEmRbmK9a0AQNWdvWrMaoL7Ty98F3QjN1DWcCw25+kL1GyZWldLaoGzSzVY=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=uxgFEUcHeUiKG586pi2JYOTkINl67OwsxzlXlB5xtB4=; b=fxW3deqtfBdFx3/4/RDk6kk2+3
 WjiDn6Et0vZiUexYcnFwrf2X69Ssz37KoyLrX3q+uIictf+iSafGx/KlCuTa4mmNKNTVDy0DVgXpO
 k/RBqwCP5XJL18KexOSI/VnltlvdfNTUjg54kNYirjrQbcQEvdt2zuxgOeoNvPkYNQzo=;
Received: from mail-ej1-f48.google.com ([209.85.218.48])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xXxiV-000000000se-49UU for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 09:30:39 +0000
Received: by mail-ej1-f48.google.com with SMTP id
 a640c23a62f3a-c505b2e1cb9so1810650066b.2
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 30 Nov 2026 01:30:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796031029; x=1796635829; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=uxgFEUcHeUiKG586pi2JYOTkINl67OwsxzlXlB5xtB4=;
 b=Kv3ExUaq4vwtEgueDPg5Hm5s23QjKO1T9NLdrl7ffdKtUB/QC7yL1Qx1NCGdNkXVDc
 pKrKzqeiUHj1o629cAvt3XVGSvozL+6tsFoantmjJPRbXaV1w5F69R5YsqcLOEHoP3uk
 CNMj1hWjq98puosm6IfYw0yLgRuAe1K/HYNvTx+XLJefs6uAh4OSVKJzKy9Rp7CbcPjf
 Ll/zGEVNFj/D8MOMMr8Ih5c3wpnYaeSycrVZgDvK9o9LLkFOOWYs4TfnpXEVd5VTpJRK
 CVn7bz6K8+leyS4Zp6LOdsLYm/If9Vq5n4HMd0/dhI/nNcPrq8kuvJXBmpkAVEL78YCa
 ZHEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796031029; x=1796635829;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=uxgFEUcHeUiKG586pi2JYOTkINl67OwsxzlXlB5xtB4=;
 b=cLcYgBqaJL/4cYUtSZHwVKJmBSbsknUr0bOCPq830rR4jyg5QhUYQ5KrxumzSXS6bW
 MZ2BfJuDm2Rdd0w7/BGEB8l7C4QuAr5zQ68RC6JaCLzFFlLAQ7g8qWmSk0I+cbb71jy1
 mepbIfiU9/8C53sTjyZgR/WxPkG2j/wFkCCy75WoeH4GGn5OnYe6v8IAkX3FJ4nlcwAM
 UPKkVB5rNc6wzoF1EIy0CKKqNRDyhNE1EhMM9CXRmsuNKAVWcyONdGCqF1DC5G9Az23D
 lbWYKbgw+9xBLk616knLNy33kt7zOyQ1IOxsIUNBA3qwh6YCKZ2cG60p5fSsOqSBL68D
 sQjg==
X-Forwarded-Encrypted: i=1;
 AL+hErEzUgLlBOJTNDCSZr3kGQ5JWFYcETRtaLupZ2+rLOC4FUtaj4zxPGJCWKm2ZbF5mZFwSJ/JpludjTrVPMRc@lists.sourceforge.net
X-Gm-Message-State: APuU4Z9I54umQZZbpNlus+7+VNk9O+u2A8lS55kX7goff7+Xt5L7NiHh
 CYrwJgzkyiSqKXxZcNKl4tSqx/q9lrheJ0ageilT8ch/KkynrRs+vu7qI3ogwlffCsD2R68UgyY
 Pa5Rdi3qy/SwA1YjVWA9Yj3QubdhuQwt/MOgdBFaTJ01LAoWJN2KzwLDvkz+SrFB5WGsNfRbo23
 oSg5YaYQ==
X-Gm-Gg: AZFdTZcdT0g/+ig5n/je506kGAjeDtXPwKBw473BPUBjrs2MHoSHUMfyDuZDk60r8AF
 6VRFsDBCfNbm9vEQbzEpYo4Gw0b2xzwolfycbB3vO7nnb5kgEzNxUD0W1eyPVTmc5PIwV1ebrKh
 KoelVjAzn1xiLonpalpEKXLpFTPeGflUvYPqSojG3Im/N6oeNjTmvBiMekxEFheWffb9yIqGpvu
 fE6K8nzSOAepVpqLbTTG+3u1c9CKRj3WsDQjjWxdqMosOKdynM33rRjFOACPd/W8efP4KSUdQte
 BFzG+uZcEmdhO89rsU/NEJUwkij3qkgu4Ag1+w3lXYFUhQ4nX5st8xS1p3E/DDWhdGjyKNiwB6g
 qyA9oOtZeeLxj7UGdis7BiEzc7KNw3mtX5HxVXSMVT/fVkoovLdrjnGBPijYjyHiprFeC1FRNty
 /uuCdT8tSg6zTNN1MpamysFCoTbmQF3eLjVIAUTsqs1cZgkyDmsxZh6m+HIV/b9pTwQ5D3Mq7xh
 XUeBRTLD/JbLHpNBaBPCvnoAfiniByDPB9vHsFwC6eOVeJMZvrVOugsJ41yQQDjTl+sJhMgdBb4
 BV5j3C2bU/Jhf1R32r0Y+dRwRvG/bU91cJqq1knb8GIUCn369n3TYS39Ab+7B/1fLHlnBRlwwNM
 aWGihg6eFuyiZ0c4H1pw2NbGTde4gWZBstFt66iWksO6m8+ySwYTJAH9duDTEOto+nhW0zfuux3
 QIeOUWdhtv37LJ2lY=
X-Received: by 2002:a05:600c:4e0b:b0:49f:e772:6ddf with SMTP id
 5b1f17b1804b1-4bb8881ae90mr673273025e9.32.1796031018502; 
 Mon, 30 Nov 2026 01:30:18 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbc9f80c59sm2927555e9.1.2026.11.30.01.30.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 01:30:18 -0800 (PST)
X-Google-Original-From: "Antonio Quartulli (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 30 Nov 2026 09:30:16 +0000
To: Gianmarco De Gregori <gianmarco@mandelbit.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 6
X-Gerrit-Change-Id: I0051effe7f0636e30557d9ce92c50c458002f9e6
X-Gerrit-Change-Number: 1981
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/1981?usp=email>
X-Gerrit-Commit: 3903a3627c5e0f3a929ffc83b4cff414c093973e
X-Gerrit-Comment-Date: Mon, 30 Nov 2026 09:30:16 +0000
In-Reply-To: <gerrit.1791286452000.I0051effe7f0636e30557d9ce92c50c458002f9e6@gerrit.openvpn.net>
References: <gerrit.1791286452000.I0051effe7f0636e30557d9ce92c50c458002f9e6@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzkxMjg2NDUyMDAwLkkwMDUxZWZmZTdmMDYzNmUzMDU1N2Q5Y2U5MmM1MGM0NTgwMDJmOWU2QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <bb6d37b59da81e6407a1a882f9997706feef0ed1-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xXxiV-000000000se-49UU
Subject: [Openvpn-devel] [XL] Change in openvpn[master]: dco: detect local
 kernel capabilities through netlink policies
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Antonio Quartulli \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: antonio@mandelbit.com, arne-openvpn@rfc2549.org,
 gianmarco@mandelbit.com, openvpn-devel@lists.sourceforge.net,
 ralf@mandelbit.com
Cc: "Antonio Quartulli \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============5449108389317075004=="
X-Spam-Status: No, score=-2.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============5449108389317075004==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="O5f9WqYOSEY="; charset=UTF-8

--O5f9WqYOSEY=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Gianmarco De Gregori=2E=


Antonio Quartulli has posted comments on this change by Gianmarco De Greg=
ori=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1981?usp=3Demail )

Cha=
nge subject: dco: detect local kernel capabilities through netlink policies=

=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set=
 6: Code-Review+2


-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/ope=
nvpn/+/1981?usp=3Demail
To unsubscribe, or for help writing mail filters, v=
isit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageTyp=
e: comment
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: =
I0051effe7f0636e30557d9ce92c50c458002f9e6
Gerrit-Change-Number: 1981
Gerrit=
-PatchSet: 6
Gerrit-Owner: Gianmarco De Gregori <gianmarco@mandelbit=2Ecom>=

Gerrit-Reviewer: Antonio Quartulli <antonio@mandelbit=2Ecom>
Gerrit-Review=
er: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Ralf Lici <r=
alf@mandelbit=2Ecom>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esource=
forge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Ge=
rrit-Attention: Gianmarco De Gregori <gianmarco@mandelbit=2Ecom>
Gerrit-Com=
ment-Date: Mon, 30 Nov 2026 09:30:16 +0000
Gerrit-HasComments: No
Gerrit-Ha=
s-Labels: Yes

--O5f9WqYOSEY=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Gianmarco De Gregori=2E </p>
<p>Antonio=
 Quartulli has posted comments on this change by Gianmarco De Gregori=2E</p=
><p>Patch set 6:<span style=3D"border-radius: 3px; display: inline-block; m=
argin: 0 2px; padding: 4px;background-color: #d4ffd4;">Code-Review +2</span=
></p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1981?usp=3Dem=
ail">View Change</a></p><ul style=3D"list-style: none; padding: 0;"></ul><p=
>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1981?=
usp=3Demail">change 1981</a>=2E To unsubscribe, or for help writing mail fi=
lters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail=
">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMe=
ssage"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/V=
iewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/=
openvpn/+/1981?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change=
"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: comment <=
/div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div styl=
e=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:none=
"> Gerrit-Change-Id: I0051effe7f0636e30557d9ce92c50c458002f9e6 </div>
<div =
style=3D"display:none"> Gerrit-Change-Number: 1981 </div>
<div style=3D"dis=
play:none"> Gerrit-PatchSet: 6 </div>
<div style=3D"display:none"> Gerrit-O=
wner: Gianmarco De Gregori &lt;gianmarco@mandelbit=2Ecom&gt; </div>
<div st=
yle=3D"display:none"> Gerrit-Reviewer: Antonio Quartulli &lt;antonio@mandel=
bit=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Sch=
wabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none">=
 Gerrit-Reviewer: Ralf Lici &lt;ralf@mandelbit=2Ecom&gt; </div>
<div style=
=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourc=
eforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne=
 Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:no=
ne"> Gerrit-Attention: Gianmarco De Gregori &lt;gianmarco@mandelbit=2Ecom&g=
t; </div>
<div style=3D"display:none"> Gerrit-Comment-Date: Mon, 30 Nov 202=
6 09:30:16 +0000 </div>
<div style=3D"display:none"> Gerrit-HasComments: No=
 </div>
<div style=3D"display:none"> Gerrit-Has-Labels: Yes </div>

</body>=
</html>
--O5f9WqYOSEY=--


--===============5449108389317075004==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============5449108389317075004==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============5449108389317075004==--

