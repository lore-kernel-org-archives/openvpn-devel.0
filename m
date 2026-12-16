Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9209606A326
	for <openvpn-devel@archiver.kernel.org>; Wed, 16 Dec 2026 00:05:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Is7Owe2U;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=FodloST9;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=BexA0vAb;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=c3m1iFM3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jtNtK18Ms6sPoVoE8KMeVmEEnOA4540DE2iHJOLZ8cI=; b=Is7Owe2UkslSkI+nsaYtYf8J5Y
	8g1jiz0xlYyD4zYRHKpNDnoZlSFLPKbFoO33AN0TKGkMeXUNaMwA+heZOQVEaTw81XxmWUUpSrStz
	ajpDaYGF4rhUOhdwmzLpsN9ulIOLgDjL3/CQF53yKJKd6RrkiZLSwkVmn7aOECOwz4lo=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xdcWX-000000007UO-2wTk;
	Wed, 16 Dec 2026 00:05:37 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xdcWV-000000007T8-3CcB
 for openvpn-devel@lists.sourceforge.net;
 Wed, 16 Dec 2026 00:05:35 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=FJEJcSEN/u6tq8AWmfcBYOhrCsVXFI8hvfmlNMGlQdk=; b=FodloST9KRE+ljbvFIGQC4Tm3G
 GUsKRutwxMGux9ypCjW+N8VO2t0nMl/tqpCMJNxTS1frodmhxrA67GePhhQKeWv44JSO7xenY5kcS
 3OXVb2Fkb+cp8AXKYkr0G63DJO0KrwiIWw2hTgK7l9FxXZ42rFfOPBF/k5Htgixd0q2s=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=FJEJcSEN/u6tq8AWmfcBYOhrCsVXFI8hvfmlNMGlQdk=; b=BexA0vAbBtp9TpQU0Mm8N0h6FM
 zFST47dYwaMLBsuJ2y8UR5htraVgeBSSQpR6InyQKhAhxE4KwsgWVyEeRMb2F3euR0myWTPLLZG2c
 yTo00P2q0ZqgDCNule4cBRwr69yqzpgPboWXDMHfGjvrJTrv1+h16jgBs4vEnJx8xNB4=;
Received: from mail-wm1-f53.google.com ([209.85.128.53])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xdcWU-000000003v3-3Hom for openvpn-devel@lists.sourceforge.net;
 Wed, 16 Dec 2026 00:05:35 +0000
Received: by mail-wm1-f53.google.com with SMTP id
 5b1f17b1804b1-4bc37c1b6deso13103005e9.3
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 15 Dec 2026 16:05:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797379528; x=1797984328; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=FJEJcSEN/u6tq8AWmfcBYOhrCsVXFI8hvfmlNMGlQdk=;
 b=c3m1iFM3H0Nk5+xEcTYZIqxYTOhJCzGewCIwhOnK3e/6T1Rp2I1pzwgP2Fw876k5L0
 QkOTk/lJLK4Xp1OqKKpnjC1tWxLA7hzy9aIj9ZFtpBQN8zicZERr9SdeeYBPvXaAfzzX
 gAdbsSooMt5VXhi7/1McG3TJh/2OgI3kdcSapgvCscRhAACU1i6h8WK30GrcOf2uCHvO
 AtSSA/zDnzmnWiVsnZXG4+kWGs6yk+CJXfbpOOhdyo2ajkcqmTraKzQo27sGiFE02NdY
 Cdb3bx3iaOF3rA8uO24VJ/+l5Fnt0twhlkTRDs7v/dBdbF+xeq2a0h9eG9KxQtfvi8pu
 dT2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797379528; x=1797984328;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=FJEJcSEN/u6tq8AWmfcBYOhrCsVXFI8hvfmlNMGlQdk=;
 b=fOGC4f4sEsCyT6YA1UC9i0sWiajoLi8zi9kKaVZCAhfM5D81IqO18YQ2bsjsz4l0s9
 ZcSsTY0weKauDLVMpg5SxwyGaMOmIOYmdwNdSho1ZeVY6MvPDoz3zH7FhVo2+nkBdwga
 iwz/YFqNhVVoSCTKyM/BGrr1VaocEF/FTpL+BGgMM2UJwvASt+UU/pS0R0+00EM6vfmB
 s2Up8JcmJ8UGtxWGc03LSU/zJT2gKA3dnFRXj95k0sEjA64oHz1mF8Vdyn1O028RUD1Z
 35XATUaY53M2wbGtUH5vx3cglqvUCVek3HCgA2vuF+kF5wv1MxqrLkPb/gA0ZMp54Z3l
 nvUg==
X-Forwarded-Encrypted: i=1;
 AL+hErFb3mrh2ekTxyRPR+boHpN8yf2MAHujFQsujEdzoeIYlVttJIjL3N+WqtFgg4puWtiHZH+mo1NQIxbRrhdl@lists.sourceforge.net
X-Gm-Message-State: AB4q+uE3kHT/J9EiR7J9CcU49sXEuZs3CZC7CxgaFO2ui4YAqyHXWHMp
 KyDK4CGU3dbYJvQqKkS+FxcZZzJJFWjWDYZOSNZ2kiZLfP1OzAZOHcxxG+anbuZ3j4ZsVaQY4MH
 EuUUbPY+hVCA2ERoyFTvwjPJiK7kIyGew5bVoEIh0Z3ucb2qL0iYmMLlWrXGSPgnuqgp4
X-Gm-Gg: AZFdTZftSbrOF8WUh+Bcl5dCCc3T1Zc1vhgR0uVrgxWq09FV3b7XCPPQkt9cs9LDRiK
 tlP0tWG1q41QoLpwiHfBP8eeB5NuM72O1Vui3kvWf4hlFJox+N496Sp6u3VNxsWcseVSodjQlxo
 b6i/etmFAQNsZA6c7wWk2Npyc5yfkhJ0hvVQJkH8f/8YAMsc+tL/jdi/IXN3EMOp42gwXSNFeVh
 io5Z+IA2gosg0Ftoorb42d8bUSJr0Crt7oHN9trcbrF6H/n/gc6quYfkDCpIpUNNyg60v7j/7ey
 hqcIHAbYKkxcmbu6oXV8YDL0V0+EL767KWTOESDaGxNgocPjrEuRbm4nGfNEkUE6OkzY1wnwWCk
 +zatWlInXQSShfOOS3FhA7P/J1OXj6Dhri8XZGji/wmUgTQf2TMVDh5JIrU2+qwaSjGhftzvtHG
 uCBSahKnKEZTxO8n+tTzAk/gP7reg1Rz/23ZgI3lvmDIDqFANRhEuJOb3Gd+LafX+cdioPK3Ugr
 DgsmAH/yJUE4hZKx/nidbDQdKmyKw2fODLAJQAC59vSR8Ax5VP9dhvGX33wVseAllP2l+ST4lBq
 NiniTmFGUAUnXQV2PWFPJSE0a+WVO5O1/ICquUZ/08ZHNSnyMbGBmp/Oa01aaKYLxYJ5hJ04Xjh
 G/dDIR3AvsjecJE9Z64jidxbnJA01R6B+2QtVeT9GE1V+c/FqWRT20V7LUuHpfai7y0FnUXdxNX
 Zi0/f59O3DumKMC6H4aGclTtCGKfkP620IPeewq+xgg9EVxXSHQG+hf5DXk1A=
X-Received: by 2002:a05:600c:4f0e:b0:4bd:8835:d13e with SMTP id
 5b1f17b1804b1-4bd92d19196mr17541705e9.15.1797379527920; 
 Tue, 15 Dec 2026 16:05:27 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5c7f26a9sm1790440f8f.47.2026.12.15.16.05.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 16:05:27 -0800 (PST)
X-Google-Original-From: "Max Fillinger (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 16 Dec 2026 00:05:26 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: Id3ad7f6ca907cbeba30e9f37236f75952c179b2d
X-Gerrit-Change-Number: 2436
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2436?usp=email>
X-Gerrit-Commit: f0162c7570de0294382afc71666f900c74284acf
X-Gerrit-Comment-Date: Wed, 16 Dec 2026 00:05:26 +0000
In-Reply-To: <gerrit.1797361513000.Id3ad7f6ca907cbeba30e9f37236f75952c179b2d@gerrit.openvpn.net>
References: <gerrit.1797361513000.Id3ad7f6ca907cbeba30e9f37236f75952c179b2d@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3MzYxNTEzMDAwLklkM2FkN2Y2Y2E5MDdjYmViYTMwZTlmMzcyMzZmNzU5NTJjMTc5YjJkQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <99dfb7797848fb4b905d56655fade471bd6c3c17-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xdcWU-000000003v3-3Hom
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: ssl_verify: don't
 leave the password in the env on early plugin return
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Max Fillinger \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: max@max-fillinger.net, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Max Fillinger \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============8866338612014372722=="
X-Spam-Status: No, score=-4.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============8866338612014372722==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="uvgZsBMMWHo="; charset=UTF-8

--uvgZsBMMWHo=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, R=C4=83zvan Cojocaru=2E=


Max Fillinger has posted comments on this change by R=C4=83zvan Cojocaru=
=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2436?usp=3Demail )

Change=
 subject: ssl_verify: don't leave the password in the env on early plugin r=
eturn
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch =
Set 1: Code-Review+2

(1 comment)

Patchset:

PS1: 
Looks good to me!



--=
 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2436?usp=3Demai=
l
To unsubscribe, or for help writing mail filters, visit https://gerrit=2E=
openvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-Proj=
ect: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Id3ad7f6ca907cbeba30e9=
f37236f75952c179b2d
Gerrit-Change-Number: 2436
Gerrit-PatchSet: 1
Gerrit-Ow=
ner: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Reviewer: Arne Sch=
wabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Max Fillinger <max@max-f=
illinger=2Enet>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=
=2Enet>
Gerrit-Attention: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerr=
it-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Comment-Date=
: Wed, 16 Dec 2026 00:05:26 +0000
Gerrit-HasComments: Yes
Gerrit-Has-Labels=
: Yes

--uvgZsBMMWHo=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, R=C4=83zvan Cojocaru=2E </p>
<p>Max Fil=
linger has posted comments on this change by R=C4=83zvan Cojocaru=2E</p><p>=
Patch set 1:<span style=3D"border-radius: 3px; display: inline-block; margi=
n: 0 2px; padding: 4px;background-color: #d4ffd4;">Code-Review +2</span></p=
><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2436?usp=3Demail"=
>View Change</a></p><p>1 comment:</p><ul style=3D"list-style: none; padding=
: 0;"><li style=3D"margin: 0; padding: 0;"><p>Patchset:</p><ul style=3D"lis=
t-style: none; padding: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><=
p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c=
/openvpn/+/2436?tab=3Dcomments&amp;usp=3Demail">Patch Set #1:</a> </p><p cl=
ass=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">Look=
s good to me!</p></li></ul></li></ul><p>To view, visit <a href=3D"https://g=
errit=2Eopenvpn=2Enet/c/openvpn/+/2436?usp=3Demail">change 2436</a>=2E To u=
nsubscribe, or for help writing mail filters, visit <a href=3D"https://gerr=
it=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope =
itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"ac=
tion" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" hr=
ef=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2436?usp=3Demail"/><meta i=
temprop=3D"name" content=3D"View Change"/></div></div>

<div style=3D"displ=
ay:none"> Gerrit-MessageType: comment </div>
<div style=3D"display:none"> G=
errit-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: m=
aster </div>
<div style=3D"display:none"> Gerrit-Change-Id: Id3ad7f6ca907cb=
eba30e9f37236f75952c179b2d </div>
<div style=3D"display:none"> Gerrit-Chang=
e-Number: 2436 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 1 </div=
>
<div style=3D"display:none"> Gerrit-Owner: R=C4=83zvan Cojocaru &lt;razva=
nc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: A=
rne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display=
:none"> Gerrit-Reviewer: Max Fillinger &lt;max@max-fillinger=2Enet&gt; </di=
v>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@=
lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-At=
tention: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div sty=
le=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc254=
9=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Comment-Date: Wed, 1=
6 Dec 2026 00:05:26 +0000 </div>
<div style=3D"display:none"> Gerrit-HasCom=
ments: Yes </div>
<div style=3D"display:none"> Gerrit-Has-Labels: Yes </div=
>

</body></html>
--uvgZsBMMWHo=--


--===============8866338612014372722==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============8866338612014372722==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============8866338612014372722==--

