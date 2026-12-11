Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC611606A325
	for <openvpn-devel@archiver.kernel.org>; Fri, 11 Dec 2026 09:37:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=nDWwIfsU;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=QdGm9e0Z;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=jICeKg8T;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=E1e//uoq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=PAocmlWsHXwXtwt4duyBwoGv8ya/kw3EVjPI7MF1Ues=; b=nDWwIfsUZa3OxkGgJNwDJ9pM5Z
	Jr48kdjH3NMTaUr8M/SBsK/NeDChd16mY40S02Yx6/Q9kvXQei/wOagZHvJDUk9+7QsbH5MyOQ7mV
	tFUMlYuz/n2PKr11+qmd3OmHcLjAu2kDQEO95Gfsz4pO40dFh+AW/5tdnRg+A1S8tcBs=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xbx4B-000000006dr-09y9;
	Fri, 11 Dec 2026 09:37:27 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xbx49-000000006de-0YKg
 for openvpn-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 09:37:25 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=x6HO9vByPLswlzqtWK9djb5jXJGSqmaOs/VgbixcyHs=; b=QdGm9e0ZIWN9z9iWYh+TuVw2Sx
 43hi4TO0hWpQVuxxtK7rYFiDk5Xvl2AQtjfaf1GXFAxI6Q552qGwTD/9aFYWg2rG5PDW0FMQxek/H
 gnyrClcxd3D4uh0pU1UMId6dpA75at4R9Z5hHQacnYfDFEzX+1x4WAzALCtLAWf3oOE8=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=x6HO9vByPLswlzqtWK9djb5jXJGSqmaOs/VgbixcyHs=; b=jICeKg8TDeZMKvmUkKkWDTpyfE
 J3mvZJe8XJ6oNXPHReQojYUrg6QkTzOO9Loo4EHS11IpHt2Fmv3VrGulIoTFOsVzna05ca+zV/U9n
 aBN499R3u01gw0HQRHmxKaTgKmjP/8kWLNyM+K4EiwQckF7yVyE5ffRBOcbQYhHGlPvQ=;
Received: from mail-wr1-f46.google.com ([209.85.221.46])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xbx47-00000000229-0eBW for openvpn-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 09:37:25 +0000
Received: by mail-wr1-f46.google.com with SMTP id
 ffacd0b85a97d-491971ac844so496829f8f.2
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 11 Dec 2026 01:37:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796981836; x=1797586636; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=x6HO9vByPLswlzqtWK9djb5jXJGSqmaOs/VgbixcyHs=;
 b=E1e//uoqa/n1SrZ1ZhzgNTfYJrGPr321Sffcd/9MDu//bckjTY6DA98pTpGLnoUM1l
 McGJFOYwv86qOGUClZ/KDu/YqI0OVpaHZ+xb9CZwS6x63PegZzUnPynro2qreQTzyxD3
 RbjHblUHkH+5SYi6YuFNdwfed7t+oOmLZI7N/mjitL8iS3A9Ey/E037u9Q1QFCop5qpr
 1RzAqQkpfQR52Uk1Ss0JtEFj06FWK0XJd1nGqZul1JcFeBxH3JKQuEmw3xfGptSKXYYy
 u33QyCZ4l7AICfXP2uDStT/B+GttgG/wkWob4OCjvoY9m+YNvd/XUBXoPwzcv2B5pahY
 aShg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796981836; x=1797586636;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=x6HO9vByPLswlzqtWK9djb5jXJGSqmaOs/VgbixcyHs=;
 b=xX+uABtx03ulPiK7H35N9ZnoRrsEpH+93ZR/RN2hslTZu+x7xwoY6rCsRt0viFr9lB
 YSEXKOb7v59aK3hbXsjMIIOrCErpc55vNKWpC38tB6W76M1wJvkduSjbbK6vOsvNYhrN
 CIJDmX4AiWwHnFedQelFWucOmZzDfZY8sbSdC4iZ90TIvuZ8Cc09XEM1V/76E7NjML/s
 KWmhJK1/W3x58Mrgp5QLsX0qwnQ9iYfaFr43dNnM7dRJvJmdMKXwCw1VbhlxiAP+NPYs
 fhqG/K4KNmeUHpC0V2unUoaqXk6Al+I5+GnHEa9AfIdw92un0/iuEpmEJOf58F6OhZKn
 gM2A==
X-Forwarded-Encrypted: i=1;
 AL+hErGgO/euOndj+t9i0RlP5lz48DbOIg/Ahfsw0RXGeapjEa8dYE/ZnRTGqR7726YSJHxutwCudwgzxfrO4vYS@lists.sourceforge.net
X-Gm-Message-State: AB4q+uEkzSpYxGBrg6cH7qlhOkBF8JUYSICp9MS03RtMNax5+SPErY8D
 vx9bA/e+0VpcaBzWZwnvVz7ffCiLyEtLB2NFUfSXaUpHF2uSEJx2UfgfMPextpkQ4dyYJOA8WB+
 I4WG2z4JQGPVQ4OwcJxIJDi3oDLB/75VCDmns+RHXjOcxgt+xjJWTSAQJClvZhuoETWnP
X-Gm-Gg: AZFdTZfBcyR2bktqX1JWcLWxqrP7xErx2Bbdg2duiFhI5W0nPu0icTvPMXGLQTZDPDA
 nCkfcm7ZEC+zyJwrZBK7+CUApkc7RDBnUduWjdDWCfZ6RY1CLWQ8K+QKX4CtI+0VG7Eo5FPBUrp
 zu+yJRlTWDhy3W20QM0If4xWnXaHAK/M3wDsGbQniHpMLADTxoUJVgbvOx6taPexkoZl6mZXKy7
 WjhmqKN2rkMXg58GfwGWchO3R+ZrrlWwXVX5IxT+mfmrqsx3UdPVoiPo9P4lFBCQ7u8sz3sHEcD
 TUT0/tl/Ih6W5GQ3GqLx5KELv9eUpIDendJCeCNQLeKMz4CkCmCZykdbPhfBEz8Dsze4/3hyEWL
 C6+RrvVqCI6mVQSjwMJvfVxRc/gjS6M1s14Eck2UK0RbPmhI6uOjDRazVqfLrKWokY3giz+Pvxv
 jNaRTOPA2CPSGiFIQnOlLCokXCOoBqB5CnL5mTKPHjPqenOi15pqRrtl+uffveBzrO0hHIzriqT
 X4AjDkDQBajvwm+BW+/lTJlbXwcIv13GTIM/tjUKAvCNz6NC5V5i+EvFOp/lOT840aTPkJumuAW
 UVs6nhGns9TfFRuqx/gNZcsngXX0oQnZAmv7OqeAUdUvlrOVbLS0WeaVAF89T0R5cRQD/ZRo3xa
 BQXa3eVubvOOmbxilgK40pdzQv2hZqxCvkQJRPnbeQTQb37PuBQxwY+odfpsVqZ+UzC0YjXzKw+
 vidIgiAt057h7TwYD9LP41dhU1itpACh/ijfR8
X-Received: by 2002:adf:e00c:0:10b0:4ce:f18a:4888 with SMTP id
 ffacd0b85a97d-4e33ef3ab2amr2355588f8f.40.1796981836310; 
 Fri, 11 Dec 2026 01:37:16 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e341e7a178sm4371557f8f.22.2026.12.11.01.37.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 01:37:15 -0800 (PST)
X-Google-Original-From: "Steffan Karger (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 11 Dec 2026 09:37:13 +0000
To: Lev Stipakov <lstipakov@gmail.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 31
X-Gerrit-Change-Id: I55da68cc341bcfc707fd34ca2f84ff9b6a55501f
X-Gerrit-Change-Number: 1746
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/1746?usp=email>
X-Gerrit-Commit: 21ecf98d5a719ae7f8ffc0f926b08af854c95096
X-Gerrit-Comment-Date: Fri, 11 Dec 2026 09:37:13 +0000
In-Reply-To: <gerrit.1782719911000.I55da68cc341bcfc707fd34ca2f84ff9b6a55501f@gerrit.openvpn.net>
References: <gerrit.1782719911000.I55da68cc341bcfc707fd34ca2f84ff9b6a55501f@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzgyNzE5OTExMDAwLkk1NWRhNjhjYzM0MWJjZmM3MDdmZDM0Y2EyZjg0ZmY5YjZhNTU1MDFmQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <5e6c77bf08a341ba4eef77bfaa7a4ade07bcf7d2-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xbx47-00000000229-0eBW
Subject: [Openvpn-devel] [L] Change in openvpn[master]: probe: Add
 probe-result ranking for server selection
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Steffan Karger \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: steffan@karger.me, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, ralf@mandelbit.com, lstipakov@gmail.com
Cc: "Steffan Karger \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============3702026341309115483=="
X-Spam-Status: No, score=-2.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3702026341309115483==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="eGDjWAEp16w="; charset=UTF-8

--eGDjWAEp16w=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Lev Stipakov, Ralf Lici=
=2E

Steffan Karger has posted comments on this change by Lev Stipakov=2E (=
 https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1746?usp=3Demail )

Change subj=
ect: probe: Add probe-result ranking for server selection
=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 31: Code-Review+2=



-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1746?usp=
=3Demail
To unsubscribe, or for help writing mail filters, visit https://ge=
rrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Gerr=
it-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I55da68cc341bcf=
c707fd34ca2f84ff9b6a55501f
Gerrit-Change-Number: 1746
Gerrit-PatchSet: 31
G=
errit-Owner: Lev Stipakov <lstipakov@gmail=2Ecom>
Gerrit-Reviewer: Arne Sch=
wabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Ralf Lici <ralf@mandelbi=
t=2Ecom>
Gerrit-Reviewer: Steffan Karger <steffan@karger=2Eme>
Gerrit-CC: o=
penvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Ra=
lf Lici <ralf@mandelbit=2Ecom>
Gerrit-Attention: Lev Stipakov <lstipakov@gm=
ail=2Ecom>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerr=
it-Comment-Date: Fri, 11 Dec 2026 09:37:13 +0000
Gerrit-HasComments: No
Ger=
rit-Has-Labels: Yes

--eGDjWAEp16w=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Lev Stipakov, Ralf Lici=2E </p>
<p>Stef=
fan Karger has posted comments on this change by Lev Stipakov=2E</p><p>Patc=
h set 31:<span style=3D"border-radius: 3px; display: inline-block; margin: =
0 2px; padding: 4px;background-color: #d4ffd4;">Code-Review +2</span></p><p=
><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1746?usp=3Demail">Vi=
ew Change</a></p><ul style=3D"list-style: none; padding: 0;"></ul><p>To vie=
w, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1746?usp=3De=
mail">change 1746</a>=2E To unsubscribe, or for help writing mail filters, =
visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">setti=
ngs</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage">=
<div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewActi=
on"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn=
/+/1746?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></di=
v></div>

<div style=3D"display:none"> Gerrit-MessageType: comment </div>
<=
div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"di=
splay:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerr=
it-Change-Id: I55da68cc341bcfc707fd34ca2f84ff9b6a55501f </div>
<div style=
=3D"display:none"> Gerrit-Change-Number: 1746 </div>
<div style=3D"display:=
none"> Gerrit-PatchSet: 31 </div>
<div style=3D"display:none"> Gerrit-Owner=
: Lev Stipakov &lt;lstipakov@gmail=2Ecom&gt; </div>
<div style=3D"display:n=
one"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </di=
v>
<div style=3D"display:none"> Gerrit-Reviewer: Ralf Lici &lt;ralf@mandelb=
it=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Steffan K=
arger &lt;steffan@karger=2Eme&gt; </div>
<div style=3D"display:none"> Gerri=
t-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
=
<div style=3D"display:none"> Gerrit-Attention: Ralf Lici &lt;ralf@mandelbit=
=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Lev Stipak=
ov &lt;lstipakov@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit=
-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div sty=
le=3D"display:none"> Gerrit-Comment-Date: Fri, 11 Dec 2026 09:37:13 +0000 <=
/div>
<div style=3D"display:none"> Gerrit-HasComments: No </div>
<div style=
=3D"display:none"> Gerrit-Has-Labels: Yes </div>

</body></html>
--eGDjWAEp16w=--


--===============3702026341309115483==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============3702026341309115483==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============3702026341309115483==--

