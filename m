Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF53D606A31A
	for <openvpn-devel@archiver.kernel.org>; Thu, 10 Dec 2026 17:57:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=cIhDHt+U;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=H5WzGsAy;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=e3k7TAEw;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=KwWUIA9c
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ThTcuy/CVJHtyBtLB8gzOMyo6vpdQWnqSbLpWbik7IM=; b=cIhDHt+U5ATM8HRPY20DXS3z/M
	anolIH2+ch4kXjIvtVdaKt73Ce+ayj7UhxsRDPRpNDzh77vQ5aFTKAl0e0m2eUo/1QtHaHrIsMGJ4
	XvTZqxoCRe2xLp89KJECJm82Gf6ItHerVJEA37AQikWCc4OqorXps7FXKMRBGTxNIwec=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xbiON-000000007y8-0U7G;
	Thu, 10 Dec 2026 17:57:19 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xbiO0-000000007xc-0dwZ
 for openvpn-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 17:56:56 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=2XFJHl1lmsDcI8lR/C+kd7nSM843QS6r/X5LAkKGA+Q=; b=H5WzGsAy9PCecYkaf0UrTcvO/8
 4HfAttZECu9+6n6ZZP4fvJj1sCH26PcBteSWlB+nzZfeTlFlquoz4EIxD3tjs70bIX+hFHK0Spz/h
 bjSiEnmHx7CXsqksuLuF6tAeV5wtp/8gUn2uy3J7m/44oc0MBz31GxB9ehIEE5wRsMTs=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=2XFJHl1lmsDcI8lR/C+kd7nSM843QS6r/X5LAkKGA+Q=; b=e3k7TAEwk4LHVEtETwq3Gk+y1o
 hDRVxvZ1blRML/UaYbZoFjCu2rNzReuYAvb2RAlv/WbE3NTNArh+7/45AHVZNrSKvmInCWgbmdL+C
 ptsElaqIVpKjBT6uzd3pyrlcEkhcvQ5xsD4t6VFbUrUV/AfsBYthEWqWVSIki1ZQx+gg=;
Received: from mail-wr1-f46.google.com ([209.85.221.46])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xbiNy-000000000fT-3X5q for openvpn-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 17:56:55 +0000
Received: by mail-wr1-f46.google.com with SMTP id
 ffacd0b85a97d-4a7b8abe209so31044f8f.0
 for <openvpn-devel@lists.sourceforge.net>;
 Thu, 10 Dec 2026 09:56:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796925408; x=1797530208; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=2XFJHl1lmsDcI8lR/C+kd7nSM843QS6r/X5LAkKGA+Q=;
 b=KwWUIA9crYu0A6NnMmFeqQzNjgojCyfaavq3/8I5lSxzCj+bsOgr/K2MRO5uBtBmmN
 e+njZ9R22Lb8yV2fAQ9fauhhx+qsc6Q2kdgolLSFYr+kH6xCs/pXdbotNH4yOqj7dfrn
 +FrL/gBaPVSmJ9JUdrKEWo7BbAyRsPZ8THbBXLGEPKTpCplaI3hEL3yFweSExTkIDjxb
 GewOBaAchrPZTCpwS4qIaxiLZQD79+GqxH0wyOkYJ3/S7wQbgxU156lc6OFTcY5y5yez
 aMwFvfXxkVAmMaNkxawjEvLnRop2uofUnsak+l43M8d9PxX+fQteLaczqU2EQkF6fCRs
 zy8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796925408; x=1797530208;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=2XFJHl1lmsDcI8lR/C+kd7nSM843QS6r/X5LAkKGA+Q=;
 b=Ui0e9sWRri0cMxxzd/xqx9IYoLwWR+2ynSO0RCNu4L985A50HleQxxCEIWXKQ6HqSE
 wyo8SnXfHXhSLM7trgERbycwSbSr6TM1AGd++Cbj5wEqr6SZFmdTAaeXUp8QLk0m2NFA
 neT4ks/1HfjxNU1yqpk+ejxVk3APgX/A69gLRHJSAymPJ3x0Y1xw0rW05AHVwbJqd6w3
 HLdQrjzJjZcFjjzLnyyv1SRo65jhsONy/Mhh5MZxaK3hhyWqMdDzrvHiSUF00NfFL57H
 opGsQs7qEpRtSyZDkccP0IlvCl/aJ470PfBgHUy2wwZ6X1Dqvx0EJmPdWK/gQ0lrv0Ie
 J/Tg==
X-Forwarded-Encrypted: i=1;
 AL+hErGB9kprQ6k/ouNFUKNUgWDX/hvLykJsvc7PNN6l9kUJfIWfYDwntr2OtewoJcIRWPGIan8sR+xTIs5EzrN2@lists.sourceforge.net
X-Gm-Message-State: APuU4Z8OYLJrJm2Ve4lb5dR4LbcdkjsX3sW0ptnlsBOgacJx9zTtbHik
 5+BfOo9Asz0KoeXplVN6VLkrSxcJiVRGza0iPhcZyWDy2S7gEqgrLMin3wwoPvvLUHNFTxrmO+M
 WJlQNWZQChamvfUPjUpbNwdimDc9zXCbc9f8nebAVJwUAGCCzZ4Lv/owgkCD/4JDo6DJ7
X-Gm-Gg: AZFdTZcUgBS6nLcstb6kA/MtvF4FvUu95vwOWTfmdEQFRLrRHhbiZqcBc2KHTvbf1bP
 EGcdBfBBUlWNmmUVLopgX5rIjlCyldhFFOpU1SkATMwyK95FFXePp810COox04oymJTxZIY1qHO
 VgYNUPWo4CNB7Gw4GFhwXsXrUCGh/zWjwyADFSOaywUbpXPxNxisk0S7Ng3GYEH8p8L5UmTsAjL
 jPTGbsi31wX31dD79wG6bC7nUFWziZclc2/ie+yg2PPgAsjjrCEn9AEkbVklLpUNQoEsMhKWzqU
 Sn4J4rGc7cfmu/1j2gEsqcBZGzk92CK4JoM55kwub6YLXWbt4a0+zQRxkGPt4EFfvRyO0601w9j
 2IrcaD/Mdw2L5QmZ/1hIs6VWc/BidOoMJeudrCLr/w7s4Hq/oi0WR9Lqufy5mBFtgyGmYQjaWYP
 FXDDKgUHHhiW839koiZjF6YpbH0Z4B5yYN6a2aawvCF9tpvOAZPVIoAttSsCXFcPIZ3RwyC6ZxW
 MGqNQH1JMHJoHXTRWHCCzE4ETP2QhC+3ism2DN+VZwJT2Pluv3kb+PdpeyLTmVpiilkJQZpUMBj
 pzizbeXMMm5kyO0WL2O6L/xiEpEALEKniDzzyCHB7qjQ7WoywuMQFoIBpN6VZ5Lp91YNeC3mOyl
 xXEZib6k1sAwK5Iz9Hh31Lfo4mn1NMEUTZj+ceZLFE5uutRBSsNy6Z2slnCdFN5g49eQcaIbDxw
 fF/I97KRoIiIptW+c=
X-Received: by 2002:a05:600c:3e16:b0:4bb:76d9:f81a with SMTP id
 5b1f17b1804b1-4bc27a543dbmr1789255e9.34.1796925408057; 
 Thu, 10 Dec 2026 09:56:48 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e029006aa2sm14748025f8f.37.2026.12.10.09.56.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 09:56:47 -0800 (PST)
X-Google-Original-From: "Lev Stipakov (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Thu, 10 Dec 2026 17:56:46 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 31
X-Gerrit-Change-Id: I55da68cc341bcfc707fd34ca2f84ff9b6a55501f
X-Gerrit-Change-Number: 1746
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/1746?usp=email>
X-Gerrit-Commit: 21ecf98d5a719ae7f8ffc0f926b08af854c95096
X-Gerrit-Comment-Date: Thu, 10 Dec 2026 17:56:46 +0000
In-Reply-To: <gerrit.1782719911000.I55da68cc341bcfc707fd34ca2f84ff9b6a55501f@gerrit.openvpn.net>
References: <gerrit.1782719911000.I55da68cc341bcfc707fd34ca2f84ff9b6a55501f@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzgyNzE5OTExMDAwLkk1NWRhNjhjYzM0MWJjZmM3MDdmZDM0Y2EyZjg0ZmY5YjZhNTU1MDFmQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <bf198582ccdbbabab8bb9d59c5599f265f4d3a7b-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 2.0 (++)
X-Headers-End: 1xbiNy-000000000fT-3X5q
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
From: "Lev Stipakov \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: lstipakov@gmail.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, ralf@mandelbit.com, steffan@karger.me
Cc: "Lev Stipakov \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============2856871320952407081=="
X-Spam-Status: No, score=-1.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2856871320952407081==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="6oi0FCwsq80="; charset=UTF-8

--6oi0FCwsq80=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Ralf Lici, Steffan Karg=
er=2E

Lev Stipakov has posted comments on this change by Lev Stipakov=2E (=
 https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1746?usp=3Demail )

Change subj=
ect: probe: Add probe-result ranking for server selection
=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 31:

(3 comments)=


File src/openvpn/probe=2Eh:

https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1=
746/comment/5027e2a6_21c3f896?usp=3Demail :
PS30, Line 237:  *     absolute=
 ordering, never overridden by latency or weight);
> Nit: the part between =
braces does not really add information, consider removing=2E
removed


File=
 src/openvpn/probe=2Ec:

https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1746/co=
mment/c48cef1d_1777e2d9?usp=3Demail :
PS30, Line 205:             int64_t r=
 =3D rng() % sum; /* uniform in [0, sum) */
> Hmm, read over this one the f=
irst time=2E [=E2=80=A6]
removed


https://gerrit=2Eopenvpn=2Enet/c/openvpn=
/+/1746/comment/34c7d231_2f2a5276?usp=3Demail :
PS30, Line 238:     /* The =
fastest target's margin sets the band=2E run is RTT-sorted, so the
> So now=
 the fastest target no longer sets the band, right? Maybe just keep this bi=
t "Run is RTT-sorte [=E2=80=A6]
Right, it's no longer just the fastest=2E I=
 kept the part you quoted=2E



-- 
To view, visit https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/1746?usp=3Demail
To unsubscribe, or for help writing mai=
l filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerri=
t-MessageType: comment
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit=
-Change-Id: I55da68cc341bcfc707fd34ca2f84ff9b6a55501f
Gerrit-Change-Number:=
 1746
Gerrit-PatchSet: 31
Gerrit-Owner: Lev Stipakov <lstipakov@gmail=2Ecom=
>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewe=
r: Ralf Lici <ralf@mandelbit=2Ecom>
Gerrit-Reviewer: Steffan Karger <steffa=
n@karger=2Eme>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=
=2Enet>
Gerrit-Attention: Ralf Lici <ralf@mandelbit=2Ecom>
Gerrit-Attention=
: Steffan Karger <steffan@karger=2Eme>
Gerrit-Attention: Arne Schwabe <arne=
-openvpn@rfc2549=2Eorg>
Gerrit-Comment-Date: Thu, 10 Dec 2026 17:56:46 +000=
0
Gerrit-HasComments: Yes
Gerrit-Has-Labels: No
Comment-In-Reply-To: Steffa=
n Karger <steffan@karger=2Eme>

--6oi0FCwsq80=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Ralf Lici, Steffan Karger=2E </p>
<p>Le=
v Stipakov has posted comments on this change by Lev Stipakov=2E</p><p><a h=
ref=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1746?usp=3Demail">View Ch=
ange</a></p><p>3 comments:</p><ul style=3D"list-style: none; padding: 0;"><=
li style=3D"margin: 0; padding: 0;"><p>File src/openvpn/probe=2Eh:</p><ul s=
tyle=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; padding: 0 0=
 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopen=
vpn=2Enet/c/openvpn/+/1746/comment/5027e2a6_21c3f896?usp=3Demail">Patch Set=
 #30, Line 237:</a> <code style=3D"font-family:monospace,monospace"> *     =
absolute ordering, never overridden by latency or weight);</code></p><p><bl=
ockquote style=3D"border-left: 1px solid #aaa; margin: 10px 0; padding: 0 1=
0px;">Nit: the part between braces does not really add information, conside=
r removing=2E</blockquote></p><p class=3D"blocks" style=3D"white-space: pre=
-wrap; word-wrap: break-word;">removed</p></li></ul></li><li style=3D"margi=
n: 0; padding: 0;"><p>File src/openvpn/probe=2Ec:</p><ul style=3D"list-styl=
e: none; padding: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p styl=
e=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openv=
pn/+/1746/comment/c48cef1d_1777e2d9?usp=3Demail">Patch Set #30, Line 205:</=
a> <code style=3D"font-family:monospace,monospace">            int64_t r =
=3D rng() % sum; /* uniform in [0, sum) */</code></p><p><blockquote style=
=3D"border-left: 1px solid #aaa; margin: 10px 0; padding: 0 10px;">Hmm, rea=
d over this one the first time=2E [=E2=80=A6]</blockquote></p><p class=3D"b=
locks" style=3D"white-space: pre-wrap; word-wrap: break-word;">removed</p><=
/li><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom=
: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1746/comment/=
34c7d231_2f2a5276?usp=3Demail">Patch Set #30, Line 238:</a> <code style=3D"=
font-family:monospace,monospace">    /* The fastest target&#39;s margin set=
s the band=2E run is RTT-sorted, so the</code></p><p><blockquote style=3D"b=
order-left: 1px solid #aaa; margin: 10px 0; padding: 0 10px;">So now the fa=
stest target no longer sets the band, right? Maybe just keep this bit &quot=
;Run is RTT-sorte [=E2=80=A6]</blockquote></p><p class=3D"blocks" style=3D"=
white-space: pre-wrap; word-wrap: break-word;">Right, it&#39;s no longer ju=
st the fastest=2E I kept the part you quoted=2E</p></li></ul></li></ul><p>T=
o view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1746?us=
p=3Demail">change 1746</a>=2E To unsubscribe, or for help writing mail filt=
ers, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">=
settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMess=
age"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/Vie=
wAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/op=
envpn/+/1746?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/=
></div></div>

<div style=3D"display:none"> Gerrit-MessageType: comment </d=
iv>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=
=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"=
> Gerrit-Change-Id: I55da68cc341bcfc707fd34ca2f84ff9b6a55501f </div>
<div s=
tyle=3D"display:none"> Gerrit-Change-Number: 1746 </div>
<div style=3D"disp=
lay:none"> Gerrit-PatchSet: 31 </div>
<div style=3D"display:none"> Gerrit-O=
wner: Lev Stipakov &lt;lstipakov@gmail=2Ecom&gt; </div>
<div style=3D"displ=
ay:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; =
</div>
<div style=3D"display:none"> Gerrit-Reviewer: Ralf Lici &lt;ralf@man=
delbit=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Steff=
an Karger &lt;steffan@karger=2Eme&gt; </div>
<div style=3D"display:none"> G=
errit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </d=
iv>
<div style=3D"display:none"> Gerrit-Attention: Ralf Lici &lt;ralf@mande=
lbit=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Steffa=
n Karger &lt;steffan@karger=2Eme&gt; </div>
<div style=3D"display:none"> Ge=
rrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div=
 style=3D"display:none"> Gerrit-Comment-Date: Thu, 10 Dec 2026 17:56:46 +00=
00 </div>
<div style=3D"display:none"> Gerrit-HasComments: Yes </div>
<div =
style=3D"display:none"> Gerrit-Has-Labels: No </div>
<div style=3D"display:=
none"> Comment-In-Reply-To: Steffan Karger &lt;steffan@karger=2Eme&gt; </di=
v>

</body></html>
--6oi0FCwsq80=--


--===============2856871320952407081==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============2856871320952407081==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============2856871320952407081==--

