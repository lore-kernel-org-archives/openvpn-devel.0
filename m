Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7D78606A31D
	for <openvpn-devel@archiver.kernel.org>; Tue,  8 Dec 2026 22:03:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=CY+udf7G;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=S7YNkh6u;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=knA3FCI1;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=a8wsT/3o
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=0srms6DB2HnbmYQDpD8Fz7ehilH4UsAYuRYan03kFP4=; b=CY+udf7GDADavDfeHpSrpNNN4Z
	MOVsuA9aqzSk1AyrscdddOCRbhPCPc+oTWhsaz8GJ9zsX4N7BnE3DrcRCmDRuEjHIDr895isLxCzD
	6Ehjyj1u4/OsnsLHHlpLQ7nAZpbIPsayxHFvxaqZxo/irYpyU84agvjf87IFrIQIM1Jo=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xb3HY-000000004Q2-2pqH;
	Tue, 08 Dec 2026 22:03:32 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xb3HW-000000004Pm-3TIP
 for openvpn-devel@lists.sourceforge.net;
 Tue, 08 Dec 2026 22:03:30 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=xeo/G2pdHSPurDc9vonqZpZji+W87Z331Mt8Zy5mjfE=; b=S7YNkh6urefD0W3t6XDHXRpgY+
 EigaQmQkuPtZpMwnBBLLcmMB/fQoL/lUyuvrXUzQkhB7iZ/Ltz6pLwJO6ltu34DeuzyVPGpeIkZwr
 XAH4BUs7HmES6sjUsMnNGoBmiKAqoAerAsY6ad5i2eqI21ZcUMSvpm6pfoxCRppI+cwY=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=xeo/G2pdHSPurDc9vonqZpZji+W87Z331Mt8Zy5mjfE=; b=knA3FCI1Rz24aAnyV3BmWdHPla
 TiUCqHpTIyuTYuhXBwu2OgVNGpry5fiL3/ceXqxZrqoYJa+crv7VmPV3tvpFyQA+KxZGJjnGkHs+2
 1iYVh99NZkE7mUB92+Vd4vJW4og2AU+mRb0QS3SRugSOPxcam2aLkRclMgBqcbdPlRCM=;
Received: from mail-wm1-f49.google.com ([209.85.128.49])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xb3HT-000000005Sl-2lQ0 for openvpn-devel@lists.sourceforge.net;
 Tue, 08 Dec 2026 22:03:30 +0000
Received: by mail-wm1-f49.google.com with SMTP id
 5b1f17b1804b1-4bb72b44a97so1647305e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 08 Dec 2026 14:03:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796767401; x=1797372201; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=xeo/G2pdHSPurDc9vonqZpZji+W87Z331Mt8Zy5mjfE=;
 b=a8wsT/3oYYMlp9H/lwE5Dc9wyuqdiasXbHYf7jmeI59NUf6EStUVt119LVOD+KvKOf
 gxC4XJWz22VTdB9r/KMcctYLMKMkdJgrk4CQYAhe1TCGX+LMQt0B9yYcXY1wU9KgI08W
 FTNqohTbfviTtuVbHVSiU01taQvZBJVCQ1soEgtAl/OOwHTM6rwnXQpW5SIIBmSt07yV
 blKW1vl0uvrKAIGKpLHyr7z3ydUqB+sff3unILWHPGDUuY7SoSGUuxkK6tr4TE/ysTbL
 sk6u0Vbj5Z1GMhAftr6uCbkkUpRAdv466/0Xcy2yIj3660ngRgSAv7GUdEVUTgMGFX3I
 haQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796767401; x=1797372201;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=xeo/G2pdHSPurDc9vonqZpZji+W87Z331Mt8Zy5mjfE=;
 b=K5X7vvxJxjvwuZgZKnHnwH3p/Gb+kzTZY5xyBASn7b0+4sp2sz3W+CWKVVvd6cw6B8
 V2+dDGW0UsgvQ12B0awGepQERlAwbrng1iUrpgtfNo8xqVO5kxsFEanXdKWSBgu8c0cQ
 iS0HqZmz4cxZFagfDACEppOvnr/FhMqj6gODrGfC54KfqPQpCEnSbwedzTR+gRbVkBYY
 OD+MTYDRYNqkCrOxhR0shNvOhB4SV3411MLfDX1bEkqJVQIWY6fHN06gUMmdbXPCnIMD
 MLTSYOOvLaLSCr6OvMfriDR1MmEwIxhCcvT2WBcTMwwF6wUEJLI6k6HODBNaSQCyr/jY
 sjpQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHoLIO90Bml2QzVHY7aUruBDog+EkAxlNRGI4UE+bu6en9GghxU0jOBQennGDzqE6FnP6FDZmyZvlKMCGX2@lists.sourceforge.net
X-Gm-Message-State: APuU4Z/lmMxg8Ikj7jaUYq835TlVAL08ePlW2bL5O3oNqqVRrRlsL3iw
 gmNpb4rtJUPh71lvwaPPYlkIbilZIziuQiO2kQPqlGp8IIU+zRJWiRMbYfGkwoRoJUNxrznN/2d
 bAr4/Sd7dYfIdq0bzCHWH0DLNpLA0LMj2n3eUhoYyiiPE3n092N+e4C9I4DVjOsCctG30nsX72z
 rX1pkxIQ==
X-Gm-Gg: AZFdTZdYJ8rNnvWfvI/BWj3YROv5LZ3lTX2rWMl4YYAVNhCHxs2sit8HQnyJLa6soRu
 j6ucRzrH6MAAaCcc+QQ/gQkGPmW/+WYhtz8NMxjyMUYRknP8w2YOGzkCqxsTyLyHizyGWRWbK/k
 SINvMXmX44lqNjCBQdrYof2stcDTdsidXa8mMuQIA00s8t6AwbV3gv9CkNxIaFzWM9MZGJcBcCd
 pcdlrOAe2J4v6G6jN7ESMHpL56m2jPtMr3EtkS6GtyPE87P0Dq3PnStbBIZo7+BRJAu1HNs6WFN
 sAR4ar6igSiW8mD853Hs5V27TAWH4G6ykPXCY7uYJyxANiYA2t82KXVHJzgeZKhoZTuJQf+UeSR
 pxPJg4EgCLIzoDW8/erAe2UgSave5I9ASsnfRf1XGRHi8xfRFUJCWnn2G1vqmLpcrJzmhPbNsd+
 OF6czmUormPDpvdEz/YEeVxXcTzc4Cyxq8WbpYajizCWlNayugqOgkhFi0AGAQ75UvwvH3nT33l
 eoW5eE8Ri10aqJomN19zH0Q1In9z0L6JepMnjyvromI5X6B+A+e3sooL1l9a4ISptNM39U7cwPW
 ddOfLg7KLyWmNKwle67tAQzaslvl4K5t/ovuIoweYeQs5vefZ1kXsY0Ywm1V950l5Z1BlLHA+xR
 zLc9thbJFV+TgKuSA6BUKARo+qa4U0IKWW0Q4LssSLxuNWclYvzBTBsIKb2WnBODDEthO/gWKuE
 vsa3PIaOZsnX/gcw==
X-Received: by 2002:a05:600c:6385:b0:4bb:8711:fee8 with SMTP id
 5b1f17b1804b1-4bc0ed1cd85mr13491825e9.20.1796767400852; 
 Tue, 08 Dec 2026 14:03:20 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e027be5b8bsm1681693f8f.9.2026.12.08.14.03.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 14:03:18 -0800 (PST)
X-Google-Original-From: "Antonio Quartulli (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 8 Dec 2026 22:03:16 +0000
To: Ralf Lici <ralf@mandelbit.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 7
X-Gerrit-Change-Id: I72302403bddee4b0b0ee2441ae9e246f48d0bc81
X-Gerrit-Change-Number: 1734
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/1734?usp=email>
X-Gerrit-Commit: baa990b34d493465d580dcacd69e8de90bd4034c
X-Gerrit-Comment-Date: Tue, 8 Dec 2026 22:03:16 +0000
In-Reply-To: <gerrit.1782545314000.I72302403bddee4b0b0ee2441ae9e246f48d0bc81@gerrit.openvpn.net>
References: <gerrit.1782545314000.I72302403bddee4b0b0ee2441ae9e246f48d0bc81@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzgyNTQ1MzE0MDAwLkk3MjMwMjQwM2JkZGVlNGIwYjBlZTI0NDFhZTllMjQ2ZjQ4ZDBiYzgxQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <4fe72bcc727744066377efc9874fc2515202d620-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xb3HT-000000005Sl-2lQ0
Subject: [Openvpn-devel] [M] Change in openvpn[master]: Support pre-existing
 Linux DCO interfaces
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
 openvpn-devel@lists.sourceforge.net, ralf@mandelbit.com
Cc: "Antonio Quartulli \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============4327138281551559201=="
X-Spam-Status: No, score=-2.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============4327138281551559201==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="DOOmNbhd/n0="; charset=UTF-8

--DOOmNbhd/n0=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Ralf Lici=2E

Antonio Q=
uartulli has posted comments on this change by Ralf Lici=2E ( https://gerri=
t=2Eopenvpn=2Enet/c/openvpn/+/1734?usp=3Demail )

Change subject: Support p=
re-existing Linux DCO interfaces
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E


Patch Set 7: Code-Review+2


-- 
To view, visit https:=
//gerrit=2Eopenvpn=2Enet/c/openvpn/+/1734?usp=3Demail
To unsubscribe, or fo=
r help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?=
usp=3Demail

Gerrit-MessageType: comment
Gerrit-Project: openvpn
Gerrit-Bra=
nch: master
Gerrit-Change-Id: I72302403bddee4b0b0ee2441ae9e246f48d0bc81
Ger=
rit-Change-Number: 1734
Gerrit-PatchSet: 7
Gerrit-Owner: Ralf Lici <ralf@ma=
ndelbit=2Ecom>
Gerrit-Reviewer: Antonio Quartulli <antonio@mandelbit=2Ecom>=

Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: open=
vpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Ralf =
Lici <ralf@mandelbit=2Ecom>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rf=
c2549=2Eorg>
Gerrit-Comment-Date: Tue, 08 Dec 2026 22:03:16 +0000
Gerrit-Ha=
sComments: No
Gerrit-Has-Labels: Yes

--DOOmNbhd/n0=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Ralf Lici=2E </p>
<p>Antonio Quartulli =
has posted comments on this change by Ralf Lici=2E</p><p>Patch set 7:<span =
style=3D"border-radius: 3px; display: inline-block; margin: 0 2px; padding:=
 4px;background-color: #d4ffd4;">Code-Review +2</span></p><p><a href=3D"htt=
ps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1734?usp=3Demail">View Change</a></=
p><ul style=3D"list-style: none; padding: 0;"></ul><p>To view, visit <a hre=
f=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1734?usp=3Demail">change 17=
34</a>=2E To unsubscribe, or for help writing mail filters, visit <a href=
=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p=
><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscop=
e itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link ite=
mprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1734?usp=
=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<=
div style=3D"display:none"> Gerrit-MessageType: comment </div>
<div style=
=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:non=
e"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change=
-Id: I72302403bddee4b0b0ee2441ae9e246f48d0bc81 </div>
<div style=3D"display=
:none"> Gerrit-Change-Number: 1734 </div>
<div style=3D"display:none"> Gerr=
it-PatchSet: 7 </div>
<div style=3D"display:none"> Gerrit-Owner: Ralf Lici =
&lt;ralf@mandelbit=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Rev=
iewer: Antonio Quartulli &lt;antonio@mandelbit=2Ecom&gt; </div>
<div style=
=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=
=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt=
;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:n=
one"> Gerrit-Attention: Ralf Lici &lt;ralf@mandelbit=2Ecom&gt; </div>
<div =
style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc=
2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Comment-Date: Tue=
, 08 Dec 2026 22:03:16 +0000 </div>
<div style=3D"display:none"> Gerrit-Has=
Comments: No </div>
<div style=3D"display:none"> Gerrit-Has-Labels: Yes </d=
iv>

</body></html>
--DOOmNbhd/n0=--


--===============4327138281551559201==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============4327138281551559201==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============4327138281551559201==--

