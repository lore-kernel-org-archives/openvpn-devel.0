Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E2B8606A31A
	for <openvpn-devel@archiver.kernel.org>; Tue, 22 Dec 2026 15:40:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=a0nFTqaE;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=gilU+qE2;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=a8ulVYVe;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=OaTkhkQ7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=BqogrRkYr+vKpuExX8DBEYn8qEYI4suKOiWdr6W9vYo=; b=a0nFTqaE43YlK/QxFdpV0UHf6f
	j9BF87xJwv4ipn0jtyZQ3UUs4wJiWM/23dOM6faykffXffvIP4xJx6q9FgKP6T115KM0Bcgb0pMQj
	Gl1nKTTZ9aylXMjNveJObzQpTQ41yTw4v/q3zaNWwwV/LL4Khfl6uvicfYxfrPMsZW4w=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xg1yt-000000001Nq-0vx8;
	Tue, 22 Dec 2026 15:40:51 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xg1yr-000000001Na-2V3Q
 for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 15:40:49 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=9fp6Aq6k5gwTQTETwxaWmvPoPOBhCkhdHok21/BeE44=; b=gilU+qE2RwaBZB6oR449J2WFMT
 SXzWw2LfAdFoa6HHYzy6Yn/gPg2EiTZafEnMWXvG4bzw5toY3CElPuSl1D2PU18foe8U4r0T0UaB/
 dhcK2LAaAIM8xMrQGdG/w97VekqKg1gfgiGE6XXsKcKMZOufYwlA0AifkTf8cuXtJ+Xo=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=9fp6Aq6k5gwTQTETwxaWmvPoPOBhCkhdHok21/BeE44=; b=a8ulVYVe9zp7KKwzQ16KLoj1ET
 7llJCPI4e1VKxtfFqB7qzWmYQz7bmoiGSG2aTdAd+jUOht1UDSnRhzvkObAe2uOdPgE2o8La8k/VB
 EQ7CzYwwhxRrEMTfH3Er0zn7880Tmj2KUPVCX83bey8YeFwd6p6SBtLFjWmmju+LMKas=;
Received: from mail-wm1-f48.google.com ([209.85.128.48])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xg1yq-00000000527-0jXC for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 15:40:49 +0000
Received: by mail-wm1-f48.google.com with SMTP id
 5b1f17b1804b1-4bdd1aca7c7so5019035e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 22 Dec 2026 07:40:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797954042; x=1798558842; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=9fp6Aq6k5gwTQTETwxaWmvPoPOBhCkhdHok21/BeE44=;
 b=OaTkhkQ7IBbFHbtUxOYt4aI15/UDh5lBzWagiNyzVRkAlpY4Mb7kNvDS9GLwcdkQ3C
 CWaZNfBXUYsWdsPNNsn7oBWhxlONkHrzBqyqOiAfp5ym9ve5A7je27GIVBnwUpvJVH2n
 sowPDG1zW59r9TXykVIi9UA8F4POSws4QFEZs55ckMkuMbHvlgfRyL76EG4+elopFHPY
 jSzmuTmuDIO6WloOpl4Gm+NRP0zvWnOtWTJAQMCWk42Kivzb1E3v/+brbATozERM8ewx
 ZWIPgxFNQ5zfOidLZldCKi1y2gFri13wVptzNdeHQ0J6KKoHfshReJn9a9uRQqc0X0OK
 wW2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797954042; x=1798558842;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=9fp6Aq6k5gwTQTETwxaWmvPoPOBhCkhdHok21/BeE44=;
 b=ZgtYGYoq6mULJfWt+pzXBnXXymiJWbMs9GZfjrTUD8PBkHfWZk5P+L04DprxVLddGT
 edzI7DdDAixuRl+xqxHYt8kUZz+5+fF5+k/OC17PpAwbHkrYr4KfcMh/e0PWD7uRyJKO
 XFQD36nxa/lIfAL/tBa9l6lF1vKkYgGjpAZRcZ7hmghpZete9XWRM7O+Uux46/n/bxfb
 9jwAu+wBIY3mTrf0tbxpF/aXWbjron1hO8PT3+s3BjgGoo1tOX4r8lGXKsDEKzmUu+bM
 Xwvx1Hm7oDxZaAy6ipKgqLD2oLkh4MAVKBtoCeAQto/a1P6IQMODlOvY9tuAZ6QkSWDf
 c/Sg==
X-Forwarded-Encrypted: i=1;
 AL+hErGxOLZgyMhoZHZaVyd0/N23YhoxpVaOk9Ey8ITc+76ceCUsv1gjXLHGOR3lw6pdabQ0fQSy6km41tdvfqsq@lists.sourceforge.net
X-Gm-Message-State: AB4q+uHGvOAsqtkbvKnja9O4M3lFoMFAOpRnfIDzEAiuEqmKmwtg2gDU
 AT90SyDKmp5OsBpALJ8V4u0JIf0pun9McQ6pUBBui0+RNPD21ExRzJ6AvqZMnd3vf6N9xQekbAk
 H2tOo+sX8QhvFClTxdNXgKRBUoUT0PgvDzttp1Aocccw7gqBolbBEhxC2vVIY0P9yBPPJZFh3/1
 urm/Zg4w==
X-Gm-Gg: AZFdTZdNbgc/amZXad6RXm0aVOf3c2UsCXRe7Ig3nfthktPqeRj3kwjNvRptS6lfjfQ
 ER5rx+ye2ftv8FPchdGpIfVZKhij6sIwRzVZLn000moYDdRJe5qIftsMuMYbAIatrdeHPLuJ12W
 hTaDwAxMtWwFyuO5dOPdoJxhU0RM/EIu8KdinUSKrn8kaAit+QtkqfFC4aEqNX/QlqrpydrkjnU
 7099vgxm+3fdlaAH7J29vYVEuKb2EtOI1x2MUZgAj0MH7bzjtmh3dsCW7CkcDKy/bmUVGikjIW5
 zIAW2nCWvtFqF4+fMDdFewWiro1JE3bGSYEzfCvlb1q7wzU/+3b7ZfyTEwOQmZrebFlqHLynJnH
 nKZ9CDuF8k6BdrJbdQTHkDqe2eNa33TzAEOMr8K0BHaeJkU9tdXltt8QCEm0YphlzIo9gN7o5wv
 WxvziHGGFoGQM5MWUAwULMAvuJ4KCwQA15/OhTlhager+M9uD39UmfXfpbdXix5Ykj+YGQUSCmE
 V+RJ2OcM6B0HuR8vsufi76cVcKDVqL5IwvNowXCkUr6n7PVFfDKTEBOQPzOARh1aKutFlnjTRQL
 6zB88zzPnXS8PngV6b4OVGRbcr9iZj+Wbu1B0lQwN/OgOrommVtcbdcva9yyIjoYhLp2SvPHg/I
 9TlRShhk5hkv3un8KC38Yg8XLnzl6tsovig48E3phECHzhu2xwC9bZdI13nIpLWpLVsmwxAzIx7
 opaGyllXemOVr/w9dgeX7yQtAyje7mvxx5oNTYh38=
X-Received: by 2002:a05:600c:37ce:b0:4bd:81b8:d7ea with SMTP id
 5b1f17b1804b1-4bdcf8da812mr58555325e9.27.1797954041374; 
 Tue, 22 Dec 2026 07:40:41 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae4f74adsm295415755e9.14.2026.12.22.07.40.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 07:40:41 -0800 (PST)
X-Google-Original-From: "Steffan Karger (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 22 Dec 2026 15:40:40 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: Iefcfd9f29244d9ae6a5a68b6e9b507b55e3bf448
X-Gerrit-Change-Number: 2182
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2182?usp=email>
X-Gerrit-Commit: 0a9a9b27bc1a2477fa608774c78096ac787ffaea
X-Gerrit-Comment-Date: Tue, 22 Dec 2026 15:40:40 +0000
In-Reply-To: <gerrit.1794490356000.Iefcfd9f29244d9ae6a5a68b6e9b507b55e3bf448@gerrit.openvpn.net>
References: <gerrit.1794490356000.Iefcfd9f29244d9ae6a5a68b6e9b507b55e3bf448@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk0NDkwMzU2MDAwLkllZmNmZDlmMjkyNDRkOWFlNmE1YTY4YjZlOWI1MDdiNTVlM2JmNDQ4QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <d2b308b88df50f06b9d9dc3eeeda519b96ddaaec-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.0 (+)
X-Headers-End: 1xg1yq-00000000527-0jXC
Subject: [Openvpn-devel] [M] Change in openvpn[master]: mbedtls: print peer
 certificate details like the OpenSSL backend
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
 openvpn-devel@lists.sourceforge.net
Cc: "Steffan Karger \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============7338887385261944921=="
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7338887385261944921==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="KyXUJaXHVJo="; charset=UTF-8

--KyXUJaXHVJo=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Steffan Karger has p=
osted comments on this change by Steffan Karger=2E ( https://gerrit=2Eopenv=
pn=2Enet/c/openvpn/+/2182?usp=3Demail )

Change subject: mbedtls: print pee=
r certificate details like the OpenSSL backend
=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 2: -Code-Review

Copied votes=
 on follow-up patch sets have been updated:
* Copied Code-Review vote has b=
een removed from patch set 3 (was Code-Review-2) since the new Code-Review=
=3D0 vote is not copyable (copy condition: "changekind:NO_CHANGE OR changek=
ind:TRIVIAL_REBASE OR is:MIN")=2E

(1 comment)

File src/openvpn/ssl_mbedtl=
s=2Ec:

https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2182/comment/db5aa832_0f=
715bc9?usp=3Demail :
PS2, Line 1252:     else if (mbedtls_x509_get_sig_alg(=
&cert->sig_oid, &no_sig_params, &sig_md, &sig_pk) =3D=3D 0)
> Need to revis=
it this=2E Is used to public in 3=2Ex, was removed in 4=2E [=E2=80=A6]
Turn=
s out the function was there, even in 4=2E0 and 4=2E1, but just not public=
=2E So the workaround I propose is to declare it ourselves=2E The developme=
nt branch makes the function declaration public again, exactly like earlier=
 versions did=2E So let's just take the easy, albeit somewhat dirty, route =
here=2E



-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/21=
82?usp=3Demail
To unsubscribe, or for help writing mail filters, visit http=
s://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: commen=
t
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Iefcfd9f2=
9244d9ae6a5a68b6e9b507b55e3bf448
Gerrit-Change-Number: 2182
Gerrit-PatchSet=
: 2
Gerrit-Owner: Steffan Karger <steffan@karger=2Eme>
Gerrit-Reviewer: Arn=
e Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Steffan Karger <ste=
ffan@karger=2Eme>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourcefor=
ge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerri=
t-Comment-Date: Tue, 22 Dec 2026 15:40:40 +0000
Gerrit-HasComments: Yes
Ger=
rit-Has-Labels: Yes
Comment-In-Reply-To: Steffan Karger <steffan@karger=2Em=
e>

--KyXUJaXHVJo=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Steffan Karger has posted com=
ments on this change by Steffan Karger=2E</p><p>Patch set 2:<span style=3D"=
border-radius: 3px; display: inline-block; margin: 0 2px; padding: 4px;back=
ground-color: #ddd;">-Code-Review</span></p><p><a href=3D"https://gerrit=2E=
openvpn=2Enet/c/openvpn/+/2182?usp=3Demail">View Change</a></p><p>1 comment=
:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; pa=
dding: 0;"><p>File src/openvpn/ssl_mbedtls=2Ec:</p><ul style=3D"list-style:=
 none; padding: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=
=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvp=
n/+/2182/comment/db5aa832_0f715bc9?usp=3Demail">Patch Set #2, Line 1252:</a=
> <code style=3D"font-family:monospace,monospace">    else if (mbedtls_x509=
_get_sig_alg(&amp;cert-&gt;sig_oid, &amp;no_sig_params, &amp;sig_md, &amp;s=
ig_pk) =3D=3D 0)</code></p><p><blockquote style=3D"border-left: 1px solid #=
aaa; margin: 10px 0; padding: 0 10px;">Need to revisit this=2E Is used to p=
ublic in 3=2Ex, was removed in 4=2E [=E2=80=A6]</blockquote></p><p class=3D=
"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">Turns out =
the function was there, even in 4=2E0 and 4=2E1, but just not public=2E So =
the workaround I propose is to declare it ourselves=2E The development bran=
ch makes the function declaration public again, exactly like earlier versio=
ns did=2E So let&#39;s just take the easy, albeit somewhat dirty, route her=
e=2E</p></li></ul></li></ul><p>To view, visit <a href=3D"https://gerrit=2Eo=
penvpn=2Enet/c/openvpn/+/2182?usp=3Demail">change 2182</a>=2E To unsubscrib=
e, or for help writing mail filters, visit <a href=3D"https://gerrit=2Eopen=
vpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=
=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" it=
emtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2182?usp=3Demail"/><meta itemprop=
=3D"name" content=3D"View Change"/></div></div>

<div style=3D"display:none=
"> Gerrit-MessageType: comment </div>
<div style=3D"display:none"> Gerrit-P=
roject: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master <=
/div>
<div style=3D"display:none"> Gerrit-Change-Id: Iefcfd9f29244d9ae6a5a6=
8b6e9b507b55e3bf448 </div>
<div style=3D"display:none"> Gerrit-Change-Numbe=
r: 2182 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 2 </div>
<div =
style=3D"display:none"> Gerrit-Owner: Steffan Karger &lt;steffan@karger=2Em=
e&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt=
;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-=
Reviewer: Steffan Karger &lt;steffan@karger=2Eme&gt; </div>
<div style=3D"d=
isplay:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforg=
e=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schw=
abe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> =
Gerrit-Comment-Date: Tue, 22 Dec 2026 15:40:40 +0000 </div>
<div style=3D"d=
isplay:none"> Gerrit-HasComments: Yes </div>
<div style=3D"display:none"> G=
errit-Has-Labels: Yes </div>
<div style=3D"display:none"> Comment-In-Reply-=
To: Steffan Karger &lt;steffan@karger=2Eme&gt; </div>

</body></html>
--KyXUJaXHVJo=--


--===============7338887385261944921==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============7338887385261944921==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============7338887385261944921==--

