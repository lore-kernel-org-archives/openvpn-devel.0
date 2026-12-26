Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B47A606A31A
	for <openvpn-devel@archiver.kernel.org>; Sat, 26 Dec 2026 22:59:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=KdNzTzvK;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=KIMtED/H;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=LawX0myz;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=a0Fla2ez
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Oki6CuzSvbEA90zJnHcV2gFRTxKXTNZuwhmT/qsWvqs=; b=KdNzTzvKbcD/lvMFyE09mtncV0
	BPOWU7XSfonb9rzAOYO6s1QD2svj6oqxvSZkCnrxjvThflov7DacYJSio6xkrAu5G/vhHmBpK0hwM
	wFmZsGbxHyoZvG2QjLnzhZH1Skz4W1EZ+7zdDCt5VUkuEFubfsvW3zBK4nVfgBgePMYU=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xhajH-0000000035V-3bCU;
	Sat, 26 Dec 2026 22:59:11 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xhajG-0000000035H-2ngI
 for openvpn-devel@lists.sourceforge.net;
 Sat, 26 Dec 2026 22:59:10 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=bK30teGAeKTrQAs9DEqp4SMnKUaHA39xKWRErkfbMls=; b=KIMtED/HBdcrXJkPnmAtSvU8v6
 RbnAk4pH7bHK/8VLiVU8+AKbTOVlEu/HZAioGlsP6XZVGPCgfMTc1QuGzcjLb6WrRflRNkS94+qXP
 eKCcjkqEwuLeckMtW8uCAoDd1rsLofRb5WQrihKXKCBpUdxqqcANukHGyqKVCrz8sU8I=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=bK30teGAeKTrQAs9DEqp4SMnKUaHA39xKWRErkfbMls=; b=LawX0myzjm9NK0oM2PzMdVGOuY
 +vmtko+Z9x88LU62XWutWED7myptElhxGbXGnKx2vElowP6X9YL75stQUVyDxlOnQcWZfe/BnckXN
 6RQQv8mfnpzw0vL3j5XAwG57fOiIAzFTqU3Oq0o+PFsZJeaDWgRE+V0Asa3P2FRfg4cU=;
Received: from mail-wm1-f43.google.com ([209.85.128.43])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xhajF-000000000wF-2WjI for openvpn-devel@lists.sourceforge.net;
 Sat, 26 Dec 2026 22:59:10 +0000
Received: by mail-wm1-f43.google.com with SMTP id
 5b1f17b1804b1-4bba5e17cbeso34063415e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Sat, 26 Dec 2026 14:59:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798325943; x=1798930743; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=bK30teGAeKTrQAs9DEqp4SMnKUaHA39xKWRErkfbMls=;
 b=a0Fla2ezsGjEH7wWdjQCd1R/n0mAhTMidn+DYJNlXTXJ7M6dzcNy640PImhYVicIHN
 xFx/Fw7VKJ3k2g6daND3wLkANE0ZVyfLrP5BeMS/d1r3G1V6mxCzzXObpPW9w9RjIm2l
 TVJj6dnmius1aOpN574bvScy1IgAYxSGJn0jJqFmoZsLPPwxl4WfJQY81Kf/L9aMx4Kq
 VZXRmLzcqsRL3xu7l81IL6VwHhBBYrhBc9VTvxCTlOMEr6hARLX3AilQPfbY6FODZcvb
 fbUucLGc5lyYfaOLmkhXBWDnpOn4rZRWeyeAw3nOj7QmcZq+OGyrqlBhvXpddxRb2Zs6
 akgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798325943; x=1798930743;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=bK30teGAeKTrQAs9DEqp4SMnKUaHA39xKWRErkfbMls=;
 b=i/JFfsVMtgpsOGfB+kB8X8z3ts7wGou4lEj6oTlAzj9GDesy2O03BLQi/BlyH/JI3C
 8wP/7cogM0l6BN3dOw3FrTvbPlGCuxciPp7ch673M7t7uXNDByGNcqnh9RXaGvZ9T9HB
 r2Wj2esnOY5xMgEqKYQNmvnFzHbe3Dvy/kMNhgDuI/5YreK5dO4X3WNLst3d1CkG73wG
 QAmpoaYCECZyu157RgQoi+ojZi+4grRKnU4fpDfOjwX9/g/KGymdv1sTWcM8vA5BCCBR
 uuQ3GV6PGikqRkyj3D3x9DeDy/2VT87d0IkAYnNU7oGZAFEgWesxkSRHhUtdgqyHhDk1
 /AvQ==
X-Gm-Message-State: AB4q+uHmTYc92Eidds1C3v+YfwjXvnRUEpoTcFtLHisqK6VXITDttDOY
 Rb4rYVTMBpmxcjHm+ZJzLonwQAN5tdMTxEY0xtP0CiaJX7LKkq6WVaHUYiU97WsuonpKM4ak5Hg
 BlctqU6cx2aJPbkr/ypbnY3/FZNgAzX9xUZkvhtVc0iB7PcV/+MdgJfWpkU24lImA5JPjcfqldn
 KOicS30A==
X-Gm-Gg: AZFdTZdNZjnQvjxWXo6TCLRwNd4C0umMjAjclTv8EBoqCx0Syoh6aIoHm0hXW0Mlmcy
 xpi9uVXuRWyBfoh/8hoHdymBmvd9tR0buKZ/jNTOkQMPXcVjnZrzj0XRqHgImq21ehpm+IAdJZO
 TP4XuvLQQaVPQ+bG6qqWFRTqXd8qvjMRmxc4k7bTxbN1RdSirJGSveRxrkS8BMaJtuGdKA+0dyY
 Yjl5et9mI37uDycwQeg8SLdhghxdyfCUYxh2mIAC5wT3r4SVqAf1zHx5mj5zAU437DYExLjNeyN
 Ez8+N2GS1x+lC47Jq1gI8C20wxI5x4tk4XTvp+9DioRnu1vV7ksy2QtLNiSO6+4BVzfXV7Q3Q6X
 ULhQs63HX8VVrO0/UCuJPpD2R99LoKOiDitVRZOeDsu1sUmoam1WG7akqrMG/fLUg7/DAxG2JLZ
 1UZYDlCYjb4ocI4sKswCgQJ32YVwKBMKscoVJ1k6oC8YFmWqirPVh2i+qfZUuzOVcDLcwXFRDsI
 ahxELFZXRjtBPMCPnByzQLONaE9xIxrvrI3NEoeYpLChUTiopPpv2Iq+NYLl4SYdflJ9c0F6MNR
 F+zFmBTQ5BO7nP+KmKAVVHk+0iaLT4K2EPZOvD11NR3YSNWoiJM22EVxrxyWP3+rDE9G0BHZPZf
 eNgD2BXKy9AG+/VZUQaWQxBW1VPhkh2E/yC2T6/GGsamv+4gnDfc/QQJCMs5FqQWfUjxD2aHDR/
 l+nnjkVJS2YAe4n4sE9pljFm89zTe0+YLbHe7SFw==
X-Received: by 2002:a05:600c:8b85:b0:4bf:320e:f87 with SMTP id
 5b1f17b1804b1-4bf320e1018mr30916365e9.11.1798325942891; 
 Sat, 26 Dec 2026 14:59:02 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef02241455sm49763503f8f.23.2026.12.26.14.59.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 14:59:02 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sat, 26 Dec 2026 22:59:01 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I1c2e2a9cfe13ae7b32d1ed27a5faad00e60345fd
X-Gerrit-Change-Number: 2497
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2497?usp=email>
X-Gerrit-Commit: a2b4b21c210e0b62858d334a95d25774f55e0f06
X-Gerrit-Comment-Date: Sat, 26 Dec 2026 22:59:01 +0000
In-Reply-To: <gerrit.1798324426000.I1c2e2a9cfe13ae7b32d1ed27a5faad00e60345fd@gerrit.openvpn.net>
References: <gerrit.1798324426000.I1c2e2a9cfe13ae7b32d1ed27a5faad00e60345fd@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4MzI0NDI2MDAwLkkxYzJlMmE5Y2ZlMTNhZTdiMzJkMWVkMjdhNWZhYWQwMGU2MDM0NWZkQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <918cdabf5ebf7c651e1a578f5a519efa723781bb-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xhajF-000000000wF-2WjI
Subject: [Openvpn-devel] [S] Change in openvpn[master]: ACC: ensure that
 base64 encoded ACC do not contain special characeters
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
 openvpn-devel@lists.sourceforge.net
Cc: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============1575769847069844528=="
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1575769847069844528==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="UVRo/SaLnoI="; charset=UTF-8

--UVRo/SaLnoI=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

R=C4=83zvan Cojocaru=
 has posted comments on this change by Arne Schwabe=2E ( https://gerrit=2Eo=
penvpn=2Enet/c/openvpn/+/2497?usp=3Demail )

Change subject: ACC: ensure th=
at base64 encoded ACC do not contain special characeters
=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 2: Code-Review-1

(1=
 comment)

Patchset:

PS2: 
The code looks correct in relation to the commi=
t message, but a couple of things stand out:

1=2E doc/management-notes=2Et=
xt still documents the old behavior (so was it really a bug then?)=2E It sa=
ys: "OpenVPN does not verify that the message is valid base64=2E A peer tha=
t sends invalid base64 payload will be passed to the management interface=
=2E"

2=2E the patch only verifies that the message consists of characters =
valid in base64 and drops it otherwise=2E It does not verify that the messa=
ge is valid base64, e=2Eg=2E that the padding is correct (e=2Eg=2E `A=3D=3D=
=3D` or `=3DAAA` still gets through)=2E



-- 
To view, visit https://gerri=
t=2Eopenvpn=2Enet/c/openvpn/+/2497?usp=3Demail
To unsubscribe, or for help =
writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3De=
mail

Gerrit-MessageType: comment
Gerrit-Project: openvpn
Gerrit-Branch: ma=
ster
Gerrit-Change-Id: I1c2e2a9cfe13ae7b32d1ed27a5faad00e60345fd
Gerrit-Cha=
nge-Number: 2497
Gerrit-PatchSet: 2
Gerrit-Owner: Arne Schwabe <arne-openvp=
n@rfc2549=2Eorg>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eo=
rg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerr=
it-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Comment-Date=
: Sat, 26 Dec 2026 22:59:01 +0000
Gerrit-HasComments: Yes
Gerrit-Has-Labels=
: Yes

--UVRo/SaLnoI=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>R=C4=83zvan Cojocaru has post=
ed comments on this change by Arne Schwabe=2E</p><p>Patch set 2:<span style=
=3D"border-radius: 3px; display: inline-block; margin: 0 2px; padding: 4px;=
background-color: #ffd4d4;">Code-Review -1</span></p><p><a href=3D"https://=
gerrit=2Eopenvpn=2Enet/c/openvpn/+/2497?usp=3Demail">View Change</a></p><p>=
1 comment:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D"marg=
in: 0; padding: 0;"><p>Patchset:</p><ul style=3D"list-style: none; padding:=
 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-botto=
m: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2497?tab=3Dc=
omments&amp;usp=3Demail">Patch Set #2:</a> </p><p class=3D"blocks" style=3D=
"white-space: pre-wrap; word-wrap: break-word;">The code looks correct in r=
elation to the commit message, but a couple of things stand out:</p><p clas=
s=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">1=2E d=
oc/management-notes=2Etxt still documents the old behavior (so was it reall=
y a bug then?)=2E It says: &quot;OpenVPN does not verify that the message i=
s valid base64=2E A peer that sends invalid base64 payload will be passed t=
o the management interface=2E&quot;</p><p class=3D"blocks" style=3D"white-s=
pace: pre-wrap; word-wrap: break-word;">2=2E the patch only verifies that t=
he message consists of characters valid in base64 and drops it otherwise=2E=
 It does not verify that the message is valid base64, e=2Eg=2E that the pad=
ding is correct (e=2Eg=2E `A=3D=3D=3D` or `=3DAAA` still gets through)=2E</=
p></li></ul></li></ul><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2497?usp=3Demail">change 2497</a>=2E To unsubscribe, or =
for help writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2E=
net/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"htt=
p://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=
=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://=
gerrit=2Eopenvpn=2Enet/c/openvpn/+/2497?usp=3Demail"/><meta itemprop=3D"nam=
e" content=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerr=
it-MessageType: comment </div>
<div style=3D"display:none"> Gerrit-Project:=
 openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<=
div style=3D"display:none"> Gerrit-Change-Id: I1c2e2a9cfe13ae7b32d1ed27a5fa=
ad00e60345fd </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2497=
 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 2 </div>
<div style=
=3D"display:none"> Gerrit-Owner: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eor=
g&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan Cojo=
caru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerr=
it-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>=

<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openv=
pn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Comment-Dat=
e: Sat, 26 Dec 2026 22:59:01 +0000 </div>
<div style=3D"display:none"> Gerr=
it-HasComments: Yes </div>
<div style=3D"display:none"> Gerrit-Has-Labels: =
Yes </div>

</body></html>
--UVRo/SaLnoI=--


--===============1575769847069844528==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============1575769847069844528==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============1575769847069844528==--

