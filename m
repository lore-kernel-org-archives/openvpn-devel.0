Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B65B3606A31A
	for <openvpn-devel@archiver.kernel.org>; Tue, 22 Dec 2026 17:07:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=XrV0usUK;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=RnMCSGU7;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=HgNuB2Wv;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=G+cqssAp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=qBk3FojZu9gsXuRKOh1w0DTHlEG2kD3fwBZFTZeYVJ8=; b=XrV0usUKRCAeLKFTALNNJOJ/+U
	uyD8IPfyYcT71KcbZlN1wrpfh7HOLx5OYivAvzoMYtuUjYYcWiq7Ylyj6lIs4GBjO0zoNQgSPkXXi
	s/MF897RyvU3GZO6rFvE2eo999SHkQX/DsjKYTGR2ZnV4HTUdCl/OM5RuS5Lo1Heegyo=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xg3LC-0000000086t-0m5k;
	Tue, 22 Dec 2026 17:07:58 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xg3Kw-0000000085q-3hhW
 for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 17:07:42 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=FZjhTQsWv1f6D/hQs5MAmGP4kG8+kdo48oUauidWfMI=; b=RnMCSGU7u1tEI9sbsIBuWxjm1m
 xG/aVFEY7gNmeHJCWPJL5fQQWl+6GgQSXSCb/E2hPVKaKBy6t4Cikm/qozv5q7dgZUvKk1w7nAInr
 bPKmCuOhSskoBxeBdh93ywld1wEWIAGc3SlJLgY2F2PjP7roAT0peJxysYAnwmpe3GGU=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=FZjhTQsWv1f6D/hQs5MAmGP4kG8+kdo48oUauidWfMI=; b=HgNuB2Wvqwo+r1y5MNOQDg8pjm
 +O31xGCChiRrtSttVJG/CuWeYjYfI8u4OMbxeq0hTZdU4s/MK3ol6iupPCxER8nNRMjQrYV7ecDG7
 b+QQK5WEGxwqJUdcWceduxvUC6ZRIvYxbuxGbxasQD01Olrw1O9p5pcN0uId2vnZRAoQ=;
Received: from mail-wm1-f52.google.com ([209.85.128.52])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xg3Kw-0000000007f-0zW4 for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 17:07:42 +0000
Received: by mail-wm1-f52.google.com with SMTP id
 5b1f17b1804b1-49d05d51553so7785995e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 22 Dec 2026 09:07:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797959256; x=1798564056; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=FZjhTQsWv1f6D/hQs5MAmGP4kG8+kdo48oUauidWfMI=;
 b=G+cqssAp9QMD0WAjWtTW00QQ4U9WL7SqfAs4y1S0PeI4UzWeUNv+lEIWpGX1ng0cWu
 QbfD79dCGv0QtaEmkFgQWZC3CwH1wE7dd13GwS29LJ91PKT8X2ZSWJvF/I6SEU6cNwvn
 HccX5IrlH4j/D1X7joncHfoITrCA//WMsjwre0BlhiXQ1rQwVFNFGY99pWreYauTsqRy
 dT2tmflzJ1Z+u3ArhaXczFaCr4SmMdS5Xvm7mcw+mPzqHFDA0MSe1DIB0EU2S3EOon1u
 GBYk7ifZcFo5ivuV+AKACqiqCkGhT8sm4PpOUfPoyE/S0nbiSgyJCd8OeFSZ2YsXxRDf
 4dFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797959256; x=1798564056;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=FZjhTQsWv1f6D/hQs5MAmGP4kG8+kdo48oUauidWfMI=;
 b=CkFxBoJ2LMNxghJckHZpZb4hCz916eZndIQkaf4YhpSmqa7hCM35wlE9ElhrtPG1kV
 8Bj/HCYdAkqV7glr4HKDMU2mq4gnUk1A9HTHRu1XGLuypMMG+6imIiymRHfzoTGT9Gmz
 C6tCZDirFGr4vWFMEpvnDZzspIVX1KNzxQzpwLiTtqPRctzwHzN8WsST+midn/3nQlS8
 iIaGgrTgvi5ElLq5KoXhyW5XLJnUTXpLBUx58nrtNeE+j4GqWv/TFS2oFgifsSdQ+Ppb
 nDSTdb65HeXOqN8sd0d0BoOj17BjV5UsxL+lDbuhnF7mp8JyhDTKAjx3hbHcUiimo6XK
 83nQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEO183d3C9cNM4yxB5lIO7i6+HUJMCOj7d52Wck9bWJYh3CmH++n4Wdt//KY205in3326lfLRDoRusptpzL@lists.sourceforge.net
X-Gm-Message-State: AB4q+uE4roF5AeIswluIFH7TSXxe8cjl2903KjAPHRdAfuzp+KK2xhmR
 hIvsJrDW1gzFcvrtmzxhpYT6vHlNmrjJQeEOOvUFWMWFNvWYCX8UCCxe95rslP30Yv89dIbnNA9
 dpaVPDoDmJJRTnzFRpf6dTrvo679cP31/acYeQWIlOt12QqsMQ5DugHpX4iAXpbaT2INW
X-Gm-Gg: AZFdTZcN+zjM1x8tfYnCFTKeozIMPjfYVmo4oui9KKQHys9YCy5hMOehvbQgO5tG5NH
 vIv3FLHDSPZtdEK2E7qdI/qm6TYYPonzxGKo4C4LfoqUlOgWWY57wkmVY5pCh/Od9LrMdMwEtEy
 uvk4ZajTMOkkKX/Up0h6p52iseI6ez3sqnJiIkvRHRy+OuSjcJMwjlt57/onoInTG7AzwjSG4wi
 iiEw7X0Mf3koVGKmkdLqukB0SQCY1XHKwYuYqTOplmEXojmTLbkJS4lfWoQlj+wbGm1Xum6tDim
 kuaoBhWX3OZQea0Z9Q9Jo7vhihL6H4ey/SZVFhs3xlt/bWRjxxmMb4/Ssen0pzT3sQDV0+afvrq
 xhKojDPO0og8wge2ZxL+xqi+Q6nWSLuKJLa3UFWqSq/1yvKtAGoYFkWy+TExFBvm6vYT6+kmqfT
 yTccRFbVTdYYkXY9dsQA9YGzJZ6DqSQmKfaVVgBnCv5JGcWddJpHJ+a8nuj3/Lk8hz/7vTl2mKq
 KWxfCZvX4yR56ptwdGSMQ1NsOeswnholfpqnv6jyCkdsIRNNxdybG6ncVZ8DEgUeSfFG5QTfrgo
 QgR83b/S3BHcYX2U4FXJjfDaLSeHBqRC0GRYvN2Ub+9Imr0Wdb6iik6Nv3toWlLR7DUm818oJa4
 wIcBI3X2y5wx1oA/ZwQEgp90+YRHPgE9/cZyCIDxKqCLL0ud0KguO7L7W/lRB5UGXI2IR7UnsON
 66sz76CICgvvaIfR+7fHRrPwmtptAEiGezu4w8aA==
X-Received: by 2002:a05:600c:3b8c:b0:4bd:90cb:d5b6 with SMTP id
 5b1f17b1804b1-4bdcf8dd21dmr49915465e9.26.1797959255555; 
 Tue, 22 Dec 2026 09:07:35 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb101d0a1sm297542995e9.5.2026.12.22.09.07.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 09:07:35 -0800 (PST)
X-Google-Original-From: "Lev Stipakov (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 22 Dec 2026 17:07:34 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: abandon
X-Gerrit-PatchSet: 28
X-Gerrit-Change-Id: Ib2b6c2246f9d9c0a505292ee8d879f714901ffae
X-Gerrit-Change-Number: 1768
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/1768?usp=email>
X-Gerrit-Commit: f22c0f63d092fa3236993d3f21ede72f8f063d7d
In-Reply-To: <gerrit.1783320647000.Ib2b6c2246f9d9c0a505292ee8d879f714901ffae@gerrit.openvpn.net>
References: <gerrit.1783320647000.Ib2b6c2246f9d9c0a505292ee8d879f714901ffae@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzgzMzIwNjQ3MDAwLkliMmI2YzIyNDZmOWQ5YzBhNTA1MjkyZWU4ZDg3OWY3MTQ5MDFmZmFlQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <2125fa2c181feffdbf5fe16fea05f30289faf43e-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.0 (+)
X-Headers-End: 1xg3Kw-0000000007f-0zW4
Subject: [Openvpn-devel] [S] Change in openvpn[master]: oob: Advertise a
 connect_lifetime in the probe reply
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Lev Stipakov \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: lstipakov@gmail.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, ralf@mandelbit.com
Cc: "Lev Stipakov \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============1043386457800237866=="
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1043386457800237866==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="r7ctrGVpkcs="; charset=UTF-8

--r7ctrGVpkcs=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Lev Stipakov has abandoned this change=2E ( https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/1768?usp=3Demail )

Change subject: oob: Advertise a connect_li=
fetime in the probe reply
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E


Abandoned

Folded into 1752
-- 
To view, visit https://gerri=
t=2Eopenvpn=2Enet/c/openvpn/+/1768?usp=3Demail
To unsubscribe, or for help =
writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3De=
mail

Gerrit-MessageType: abandon
Gerrit-Project: openvpn
Gerrit-Branch: ma=
ster
Gerrit-Change-Id: Ib2b6c2246f9d9c0a505292ee8d879f714901ffae
Gerrit-Cha=
nge-Number: 1768
Gerrit-PatchSet: 28
Gerrit-Owner: Lev Stipakov <lstipakov@=
gmail=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Ger=
rit-Reviewer: Ralf Lici <ralf@mandelbit=2Ecom>
Gerrit-CC: openvpn-devel <op=
envpn-devel@lists=2Esourceforge=2Enet>

--r7ctrGVpkcs=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Lev Stipakov <str=
ong>abandoned</strong> this change=2E</p><p><a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/1768?usp=3Demail">View Change</a></p><div style=3D"w=
hite-space:pre-wrap">Abandoned

Folded into 1752</div><p>To view, visit <a =
href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1768?usp=3Demail">change=
 1768</a>=2E To unsubscribe, or for help writing mail filters, visit <a hre=
f=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</=
p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemsco=
pe itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link it=
emprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1768?usp=
=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<=
div style=3D"display:none"> Gerrit-MessageType: abandon </div>
<div style=
=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:non=
e"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change=
-Id: Ib2b6c2246f9d9c0a505292ee8d879f714901ffae </div>
<div style=3D"display=
:none"> Gerrit-Change-Number: 1768 </div>
<div style=3D"display:none"> Gerr=
it-PatchSet: 28 </div>
<div style=3D"display:none"> Gerrit-Owner: Lev Stipa=
kov &lt;lstipakov@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Gerri=
t-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div sty=
le=3D"display:none"> Gerrit-Reviewer: Ralf Lici &lt;ralf@mandelbit=2Ecom&gt=
; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-=
devel@lists=2Esourceforge=2Enet&gt; </div>

</body></html>
--r7ctrGVpkcs=--


--===============1043386457800237866==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============1043386457800237866==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============1043386457800237866==--

