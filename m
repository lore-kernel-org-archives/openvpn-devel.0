Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB140606A330
	for <openvpn-devel@archiver.kernel.org>; Mon, 21 Dec 2026 19:39:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=LjhnutEe;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=SLbvZY0n;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=UndIKhod;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=RFNaZiFJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=m51FIHB5tEdZ3b5GvnQc6zBFE1tfFTYPMj6BkJd++Mk=; b=LjhnutEe4yABgY82vBKIXf/1vd
	p4nsEJKma88D6Ixnc3kuKRL5dbwDRVmFxZe8ER9C+t+ECK5zgyyolzylC5ryagNtUsSXzYdiZyLon
	4AIt32MmDOAnZf389CsYR35DWMToIOwirfofbegEYQ1N1AeQZoJRE6l2EsalzWDfsgp0=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xfjE4-000000005jL-1pwH;
	Mon, 21 Dec 2026 19:39:16 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xfjE2-000000005jF-3oS8
 for openvpn-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 19:39:14 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=aCmemKYa9hJGL9A6dYNS778lcGHwZLmxyenfL5ldaFo=; b=SLbvZY0n/d0JMKap2WDQgUAcni
 qcN461XLWjeYF/4ogINO+7aBHM/cSovzs267ajKKG0YJAkD5MMFfCRVzJYuJJjcXMOe51UVwXkeOu
 M6moOB4lgogCtsevDI03kmHsGME/uNnIRGiSipTqGHNlknkL3zciXRWiT2pr003LU5T8=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=aCmemKYa9hJGL9A6dYNS778lcGHwZLmxyenfL5ldaFo=; b=UndIKhodBCe5gaHcZe4U07JJez
 RFlHxtcB/YpV8CB8jFNN5L+wtE64fHwrd+R6QNfsoSVmGH1EfU6QmPW3NHsCLTJUfTUmZ+Kd9HjhE
 YhgyWzEUdBhci6CydEewn5I382ESVEMXvdNAFMrIo0VGAI3OO68A3FMum+9xjDEW52Ww=;
Received: from mail-wm1-f49.google.com ([209.85.128.49])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xfjE1-0000000056H-2RDx for openvpn-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 19:39:14 +0000
Received: by mail-wm1-f49.google.com with SMTP id
 5b1f17b1804b1-4bd8494ac86so1060805e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 21 Dec 2026 11:39:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797881947; x=1798486747; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=aCmemKYa9hJGL9A6dYNS778lcGHwZLmxyenfL5ldaFo=;
 b=RFNaZiFJL38LIyRM5ME0dGicq9/pKGoObIHK8ArpFu6G0FIqudeZjCo7UA2duxf4J2
 Ygt96mW2Idix94SyHhrEfykvhoTT+lz3+X7Hh52r/kbihQcUcChAEtix1OoyTIJF/4/W
 Y2/g+OgdIXdQHrQBC3Ksz5HJfo6MUeYT3qShX0K8E+4BKG3ZREW88NH9uvycGUH5hD/t
 mcx2aYE1n3WIocOkfZRAZmMbo5XwLuqDerkfZrbyKYPJz31YIZilcsbZveixV7DUczY0
 j4GtkBgkH8+8fHCPF2vzCOhWH8NtK1CSB7gjxMlYc9fG/EqI6UJX78c5mOt205i0aBm7
 jtyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797881947; x=1798486747;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=aCmemKYa9hJGL9A6dYNS778lcGHwZLmxyenfL5ldaFo=;
 b=G1LnaL6WD/zJlUV1D5wVL1PXSatdSVAGhr7CgTeBEaiKnaQ3iBrHlbksSNTeKIypCX
 b40Rn7hAmdjCi7OaO+QFaqyYJd3XsE0ulkbSzmREb2/OrdqGC3nplAipmhjodB9ftyBC
 7delBh9EkzptElq6ZzDe+FIKHS3LkVLrSCK8IPplY9naoUs1BwVe6JOWB1XVWmgMwlJ0
 DDsb97lFr0aeJS+QzOIsoIEGNmVARDJ4e10QrenToN4fmknzEDDhVERkoSdd4/fgIFZv
 +r+ITiTIblptAR2DlMPieawQdzFOLwzmQS94acd95euXeV8AXv6LyAsXVHcAq5oqdRyJ
 21Tw==
X-Forwarded-Encrypted: i=1;
 AL+hErE0QjYzlU3JoqWmEx0a2DjcM3t/++pzBsklfQ88Y1OF0+5l2KkMZdLZIG/CD9iecvdAFf59ka4QunYTm472@lists.sourceforge.net
X-Gm-Message-State: AB4q+uFcph+T4l3M5va1wuKuzyfm6/xdBNq6FaIxFYDnR2u/rlfajtqX
 t8VJGK/2sBMB1+znsYPfW/UgF9T6keVoteo550YJtSwQV9Mj+v/PSLCnHVIAcGzbHZSCZZx1kF7
 FejrSgntroKaZpsJeYLkBkBWqKW0X+skn8wPPwfQ8jQl04n1O5Dm2hT3WFIaME0csbX8DzXKydU
 M78Wn9CQ==
X-Gm-Gg: AZFdTZfVAZpBvCZUSdlDYXPibGgNYF4J1bZ+HKxButx1in+u/TZWqPJRp6VUrrG3uOd
 oU2aezf4oSvj44XBogIl/Y6bj7XCadWB3QzbWuMtt4fH5yXesDls9MNfrBIsK8sPmIYvdsMg/2j
 4CFJR28rMednNiekfQsP0+tJag0xb4G3189G0MhPc9ubM+0GlFnX3Cf+fW6HJgn7146J14QI0WN
 1zOpgpzWkipJdbMZuHeJudi+Q1Tluky5NJOpUjA+rLhMFvDEBtTFYTpBdUTf99rBLdPR3RsmfBa
 aq2qFXWHizga4Nr30HdiPeaDREDC9faY7euGJEHvyY5xWFF2jqVGYweuez1puwH9WJ6vsMEpTDq
 tUZGtQRJmQuEcn59CSkKpgpXlON6/WsuISYLTOv7tAuf0YoSRuvgRm+87TvrNcpfZNwf9GF33bi
 EpHHqdGDB9j88Zj1ka0aLY4bem9Via0CYzDz6MsBynj49FaEHTe3g5eKhgi1rEzdPyC0Q7yaMbD
 bZlGqFq+DUCWuvnKUky4cqO/5wJkvbIMJFHQmFB359omSkVSUDEtlvnoQrzP0mxgvSDBvpwgKaw
 jktiBCaCFEJD8dDbjtqIyyB/sFDacV0E5dk3esp+bmwVBPZ+O//bX2oLqYGPBChaXB6IEMANJFz
 1q5U13R+u8RDivIM11Ixh3VT0T3azmR2WXHqaulyNz2rKsdwGJV44S99clbeRrhkt2xqoQ8+2/m
 QbGgPQTfYhNFCxqbWC87RmPZlk02rkoLuV5y9+6g==
X-Received: by 2002:a05:600c:6214:b0:4bd:84ee:f6d4 with SMTP id
 5b1f17b1804b1-4bdcdf24f14mr11064455e9.16.1797881946768; 
 Mon, 21 Dec 2026 11:39:06 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb95c42e5sm123392485e9.10.2026.12.21.11.39.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 11:39:06 -0800 (PST)
X-Google-Original-From: "Lev Stipakov (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 21 Dec 2026 19:39:05 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 40
X-Gerrit-Change-Id: I5a7e9e13b9f9548b7ff717daae2b4a9cde3c06f2
X-Gerrit-Change-Number: 1747
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/1747?usp=email>
X-Gerrit-Commit: e8f1f1ea1fa382f60ba5e521277e845d5ee921b3
X-Gerrit-Comment-Date: Mon, 21 Dec 2026 19:39:05 +0000
In-Reply-To: <gerrit.1782719911000.I5a7e9e13b9f9548b7ff717daae2b4a9cde3c06f2@gerrit.openvpn.net>
References: <gerrit.1782719911000.I5a7e9e13b9f9548b7ff717daae2b4a9cde3c06f2@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzgyNzE5OTExMDAwLkk1YTdlOWUxM2I5Zjk1NDhiN2ZmNzE3ZGFhZTJiNGE5Y2RlM2MwNmYyQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <aaa7129a5d75b2eb450bb6a073238fc5e617cbb8-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.0 (+)
X-Headers-End: 1xfjE1-0000000056H-2RDx
Subject: [Openvpn-devel] [L] Change in openvpn[master]: probe: Add
 --server-probe to order client remotes by probe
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
Content-Type: multipart/mixed; boundary="===============7923026423291050714=="
X-Spam-Status: No, score=-3.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7923026423291050714==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="8Moa0Zthi8Y="; charset=UTF-8

--8Moa0Zthi8Y=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Ralf Lici, Steffan Karg=
er=2E

Lev Stipakov has posted comments on this change by Lev Stipakov=2E (=
 https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747?usp=3Demail )

Change subj=
ect: probe: Add --server-probe to order client remotes by probe
=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 40:

(7 com=
ments)

File doc/man-sections/client-options=2Erst:

https://gerrit=2Eopenv=
pn=2Enet/c/openvpn/+/1747/comment/7cb0945b_91b06f5e?usp=3Demail :
PS40, Lin=
e 629:   first connection with a configuration: reconnects and SIGUSR1 rest=
arts
> I think "before the first connection with a configuration" is a bit =
cryptic=2E [=E2=80=A6]
Done


File src/openvpn/probe=2Eh:

https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/1747/comment/a8814166_993df1c1?usp=3Demail :
P=
S40, Line 201:  */
> Nit: doxygen missing @return=2E
Done


File src/openvp=
n/probe_client=2Ec:

https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747/commen=
t/14c69763_fcb2272b?usp=3Demail :
PS39, Line 488:             continue;
> S=
orry, commented on the wrong D_LOW (see below)=2E [=E2=80=A6]
Done


File s=
rc/openvpn/probe_client=2Ec:

https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/17=
47/comment/499a8b07_8d10d35d?usp=3Demail :
PS40, Line 105:  * was raised, f=
or probe_timer_resolution_end()=2E */
> Line wrapping
Done


https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/1747/comment/80cf6624_313041e4?usp=3Demail :
P=
S40, Line 213: probe_add(struct probe_run *run, const struct sockaddr *addr=
, socklen_t addrlen)
> Consider having this return a struct probe *, with N=
ULL when the wave is full=2E [=E2=80=A6]
Done, both probe_add() and probe_s=
ocket_for() return pointers now=2E


https://gerrit=2Eopenvpn=2Enet/c/openv=
pn/+/1747/comment/703b7623_c21056e7?usp=3Demail :
PS40, Line 510:         c=
onst unsigned int flags =3D GETADDR_RESOLVE | GETADDR_TRY_ONCE | GETADDR_DA=
TAGRAM;
> You ignore --remote-random-hostname (GETADDR_RANDOMIZE) here, sho=
uld we maybe disable probing when - [=E2=80=A6]
Good catch=2E The connectio=
n resolves a random label prepended to the name, so the probe would go to a=
 different host=2E Probing is now skipped with --remote-random-hostname, as=
 with --ip-remote-hint=2E


https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747=
/comment/e41d1b53_e54c5194?usp=3Demail :
PS40, Line 553:         msg(D_LOW,=
 "server-probe: nothing to probe; using configured order");
> Ah, I'm sorry=
, I meant to comment on this D_LOW, not the one above=2E [=E2=80=A6]
Done

=


-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747?usp=3D=
email
To unsubscribe, or for help writing mail filters, visit https://gerri=
t=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-=
Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I5a7e9e13b9f9548b7=
ff717daae2b4a9cde3c06f2
Gerrit-Change-Number: 1747
Gerrit-PatchSet: 40
Gerr=
it-Owner: Lev Stipakov <lstipakov@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwab=
e <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Ralf Lici <ralf@mandelbit=
=2Ecom>
Gerrit-Reviewer: Steffan Karger <steffan@karger=2Eme>
Gerrit-CC: op=
envpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Ral=
f Lici <ralf@mandelbit=2Ecom>
Gerrit-Attention: Steffan Karger <steffan@kar=
ger=2Eme>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerri=
t-Comment-Date: Mon, 21 Dec 2026 19:39:05 +0000
Gerrit-HasComments: Yes
Ger=
rit-Has-Labels: No
Comment-In-Reply-To: Lev Stipakov <lstipakov@gmail=2Ecom=
>
Comment-In-Reply-To: Steffan Karger <steffan@karger=2Eme>

--8Moa0Zthi8Y=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Ralf Lici, Steffan Karger=2E </p>
<p>Le=
v Stipakov has posted comments on this change by Lev Stipakov=2E</p><p><a h=
ref=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747?usp=3Demail">View Ch=
ange</a></p><p>7 comments:</p><ul style=3D"list-style: none; padding: 0;"><=
li style=3D"margin: 0; padding: 0;"><p>File doc/man-sections/client-options=
=2Erst:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D"margin:=
 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https=
://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747/comment/7cb0945b_91b06f5e?usp=3D=
email">Patch Set #40, Line 629:</a> <code style=3D"font-family:monospace,mo=
nospace">  first connection with a configuration: reconnects and SIGUSR1 re=
starts</code></p><p><blockquote style=3D"border-left: 1px solid #aaa; margi=
n: 10px 0; padding: 0 10px;">I think &quot;before the first connection with=
 a configuration&quot; is a bit cryptic=2E [=E2=80=A6]</blockquote></p><p c=
lass=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">Don=
e</p></li></ul></li><li style=3D"margin: 0; padding: 0;"><p>File src/openvp=
n/probe=2Eh:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D"ma=
rgin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"=
https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747/comment/a8814166_993df1c1?u=
sp=3Demail">Patch Set #40, Line 201:</a> <code style=3D"font-family:monospa=
ce,monospace"> */</code></p><p><blockquote style=3D"border-left: 1px solid =
#aaa; margin: 10px 0; padding: 0 10px;">Nit: doxygen missing @return=2E</bl=
ockquote></p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap:=
 break-word;">Done</p></li></ul></li><li style=3D"margin: 0; padding: 0;"><=
p>File src/openvpn/probe_client=2Ec:</p><ul style=3D"list-style: none; padd=
ing: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-b=
ottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747/com=
ment/14c69763_fcb2272b?usp=3Demail">Patch Set #39, Line 488:</a> <code styl=
e=3D"font-family:monospace,monospace">            continue;</code></p><p><b=
lockquote style=3D"border-left: 1px solid #aaa; margin: 10px 0; padding: 0 =
10px;">Sorry, commented on the wrong D_LOW (see below)=2E [=E2=80=A6]</bloc=
kquote></p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: b=
reak-word;">Done</p></li></ul></li><li style=3D"margin: 0; padding: 0;"><p>=
File src/openvpn/probe_client=2Ec:</p><ul style=3D"list-style: none; paddin=
g: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bot=
tom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747/comme=
nt/499a8b07_8d10d35d?usp=3Demail">Patch Set #40, Line 105:</a> <code style=
=3D"font-family:monospace,monospace"> * was raised, for probe_timer_resolut=
ion_end()=2E */</code></p><p><blockquote style=3D"border-left: 1px solid #a=
aa; margin: 10px 0; padding: 0 10px;">Line wrapping</blockquote></p><p clas=
s=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">Done</=
p></li><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bot=
tom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747/comme=
nt/80cf6624_313041e4?usp=3Demail">Patch Set #40, Line 213:</a> <code style=
=3D"font-family:monospace,monospace">probe_add(struct probe_run *run, const=
 struct sockaddr *addr, socklen_t addrlen)</code></p><p><blockquote style=
=3D"border-left: 1px solid #aaa; margin: 10px 0; padding: 0 10px;">Consider=
 having this return a struct probe *, with NULL when the wave is full=2E [=
=E2=80=A6]</blockquote></p><p class=3D"blocks" style=3D"white-space: pre-wr=
ap; word-wrap: break-word;">Done, both probe_add() and probe_socket_for() r=
eturn pointers now=2E</p></li><li style=3D"margin: 0; padding: 0 0 0 16px;"=
><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet=
/c/openvpn/+/1747/comment/703b7623_c21056e7?usp=3Demail">Patch Set #40, Lin=
e 510:</a> <code style=3D"font-family:monospace,monospace">        const un=
signed int flags =3D GETADDR_RESOLVE | GETADDR_TRY_ONCE | GETADDR_DATAGRAM;=
</code></p><p><blockquote style=3D"border-left: 1px solid #aaa; margin: 10p=
x 0; padding: 0 10px;">You ignore --remote-random-hostname (GETADDR_RANDOMI=
ZE) here, should we maybe disable probing when - [=E2=80=A6]</blockquote></=
p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word=
;">Good catch=2E The connection resolves a random label prepended to the na=
me, so the probe would go to a different host=2E Probing is now skipped wit=
h --remote-random-hostname, as with --ip-remote-hint=2E</p></li><li style=
=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a hr=
ef=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747/comment/e41d1b53_e54c=
5194?usp=3Demail">Patch Set #40, Line 553:</a> <code style=3D"font-family:m=
onospace,monospace">        msg(D_LOW, &quot;server-probe: nothing to probe=
; using configured order&quot;);</code></p><p><blockquote style=3D"border-l=
eft: 1px solid #aaa; margin: 10px 0; padding: 0 10px;">Ah, I&#39;m sorry, I=
 meant to comment on this D_LOW, not the one above=2E [=E2=80=A6]</blockquo=
te></p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break=
-word;">Done</p></li></ul></li></ul><p>To view, visit <a href=3D"https://ge=
rrit=2Eopenvpn=2Enet/c/openvpn/+/1747?usp=3Demail">change 1747</a>=2E To un=
subscribe, or for help writing mail filters, visit <a href=3D"https://gerri=
t=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope i=
temtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"act=
ion" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" hre=
f=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747?usp=3Demail"/><meta it=
emprop=3D"name" content=3D"View Change"/></div></div>

<div style=3D"displa=
y:none"> Gerrit-MessageType: comment </div>
<div style=3D"display:none"> Ge=
rrit-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: ma=
ster </div>
<div style=3D"display:none"> Gerrit-Change-Id: I5a7e9e13b9f9548=
b7ff717daae2b4a9cde3c06f2 </div>
<div style=3D"display:none"> Gerrit-Change=
-Number: 1747 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 40 </div=
>
<div style=3D"display:none"> Gerrit-Owner: Lev Stipakov &lt;lstipakov@gma=
il=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schw=
abe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> =
Gerrit-Reviewer: Ralf Lici &lt;ralf@mandelbit=2Ecom&gt; </div>
<div style=
=3D"display:none"> Gerrit-Reviewer: Steffan Karger &lt;steffan@karger=2Eme&=
gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvp=
n-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> G=
errit-Attention: Ralf Lici &lt;ralf@mandelbit=2Ecom&gt; </div>
<div style=
=3D"display:none"> Gerrit-Attention: Steffan Karger &lt;steffan@karger=2Eme=
&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt=
;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-=
Comment-Date: Mon, 21 Dec 2026 19:39:05 +0000 </div>
<div style=3D"display:=
none"> Gerrit-HasComments: Yes </div>
<div style=3D"display:none"> Gerrit-H=
as-Labels: No </div>
<div style=3D"display:none"> Comment-In-Reply-To: Lev =
Stipakov &lt;lstipakov@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> =
Comment-In-Reply-To: Steffan Karger &lt;steffan@karger=2Eme&gt; </div>

</b=
ody></html>
--8Moa0Zthi8Y=--


--===============7923026423291050714==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============7923026423291050714==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============7923026423291050714==--

