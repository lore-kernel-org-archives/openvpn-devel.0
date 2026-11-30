Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C88DE606A31C
	for <openvpn-devel@archiver.kernel.org>; Mon, 30 Nov 2026 04:03:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=iUNfSTuW;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=RCkDjn/8;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=S16LllcC;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=DgE0QvD/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=iwhShifVtivD/j8/L3LINxBpQu09VgLpFR9ZXVsGqGE=; b=iUNfSTuWuCDy1bT2WG/S3R/fDm
	wvBVkaK+8muz9Nn74DvtPtn/brfXzixIKYgNw3B50eJMvfwMPChsRC1ah6RO4tBzVJ5Fzvs8+3PaC
	sT7trnOhx3sl/D1VoM+go3cVdr0ohEnfTwe7w8sAahLh56FvWxtNYaBFuxX3f7tRzQi4=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xXsbP-000000002EC-3pyP;
	Mon, 30 Nov 2026 04:02:55 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xXsbO-000000002E6-2rOb
 for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 04:02:54 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=3mEv/VMH37Mm5eXwHK0O2dtHlxaIxLoAeCkKkh60az4=; b=RCkDjn/8htoryZsKtN88FCjdpQ
 a8hyAbHaOsUdApUR3AQwC/BUIumm4arxPJ6KG959S0Bd+t0BZ81fv9HDKt8COJBz4Wyf05Du0XhIk
 aip/EVLOlHAK9stRcBdEFNk3ErZxNBomBIstTh+LMxDBTREvmHpJ2QSx/9SYZ8/9UWjs=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=3mEv/VMH37Mm5eXwHK0O2dtHlxaIxLoAeCkKkh60az4=; b=S16LllcCKIwsrrdJwhkVhYnqB4
 LbS0IdG5lTieoW5t3ETIzOIEH/c2xGuW2/J+5MGVg3BNkBt3soCk7uz+QWSCdxMulIoMqWIfpEsk/
 gC3eNCUuX6DD45Lwhmg78KdGqZyjNBU+iwoUQNWlkiRDKCd1FIt7O6GZ+t4O/oJ6TNAU=;
Received: from mail-wm1-f52.google.com ([209.85.128.52])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xXsbM-000000008WK-2NE2 for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 04:02:54 +0000
Received: by mail-wm1-f52.google.com with SMTP id
 5b1f17b1804b1-4bb64ef5a00so81513135e9.3
 for <openvpn-devel@lists.sourceforge.net>;
 Sun, 29 Nov 2026 20:02:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796011366; x=1796616166; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=3mEv/VMH37Mm5eXwHK0O2dtHlxaIxLoAeCkKkh60az4=;
 b=DgE0QvD/cxxIE6KwqD8smkfxNmqk/MTc5BomGYqtK5MRrOqbn/Kt3fUqJ7XGVHJ0om
 Fkb0HaJ+HqFuCxI3uxpxfEWrX/6Wazj6joje8taK921XUrAzBCYuSxtdSfOcYOpG44vA
 rh4kVUDfdpPOLm5Fg3IdMdUo4Q8tCZq+kzTYjK3SWVvysQMQAQmIZcCFY0o5uqQy59YT
 n+b/T2TgrGWBMOcPW59/e4VT6CPBIo6eyD3WNo8lDSuGlFaSza0o38rxU1rkdFzH40zl
 vur+qT1J7O0c9L8fNeCXaPclpoYC5nm7cxTtDSx76+ik4V/NOJF7KNnHMn8y6SpKxCBC
 sgSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796011366; x=1796616166;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=3mEv/VMH37Mm5eXwHK0O2dtHlxaIxLoAeCkKkh60az4=;
 b=O51qJdTEsDOuFUoj0g1KWtdmJOCSEHlj89RmbYNGN6C76/S6Sfmnvx5wHpvFhiG7ag
 y9eaLtueSdjtG2Ml7oufjI/QNJCGJjg5SJ5IZk6fdZv9wuNzgqn/6PV4wSqKWFXko23U
 TIBDjutUm9KxNonfb5C5Nn9/za7iOTwJaFLpXxW6ZP9a8TG4WO7ZSg65jTqSBZcXqr6m
 QH4ghn2CDNxUVYoSrqUyvsjcrbOEcH7yh5pgODVIPksWrr3l8cGppTTHs/N15QF7VJS3
 Be3XVlu9kBCXIh9RMqsVaBKrRScTN2mih3zHtqEEqbTuYIs4eUpWaBXKJ+ZjKUM+nPgn
 tOnA==
X-Forwarded-Encrypted: i=1;
 AL+hErFFr2uw8sXepKO50R0tgWWLEft0rrmuqmpdwT4nI3ie2kK60r2AQPjKTi2seFCZd4AIO/dF/IKjPjVwldg7@lists.sourceforge.net
X-Gm-Message-State: APuU4Z/sMvuZDhxrG90H7I0Gb0f+cpXmBvNs2xKxvRXdtqdGujrbT6D9
 5nc49nA36jna9OtOECD3SoYKjjf3L+6J3a2F4ukq1QYcTHrAWHEpAagqtIlV9MeDIFeiYzrpkf7
 MI8xU/627+Rwp41YM0m/36+H0Dhdma6n15FcXWt0SH1fD0j33cLxfvOsN98ok0VDvUOVF4q3Kqa
 eMn7aFsQ==
X-Gm-Gg: AZFdTZe6VJe5ngz71EeCYGStFRpv8WdUzKyc8IThevqophAvtGEfYR05FZCtTXp3V3+
 p99Fh0KqdCDXSSgeSv/4S76kOrvNTgncfHjmeB8qi2TSGy8/xlSiB/xg70jwEUcdaPQ96tR+hvX
 Hjoz5II8ZMqRWLybHkLAhuTVq3zAHFsgd+Zdln7Ol7JcK5NNuOWSolglxPeEo0Kvs75n0Sm3DUg
 5zVo2sXso4wN4wk1N9lvWnPL9Z/3NpeVXEA5X62/1LYTG5GbTHRE+PIKX10NhJcLGDKpjIEScLR
 25omybZDYM0HQPTWD3OBypNL1/141zseDDUTC+aaUBrRUbpd8KaEO9Db/TBL+YrLy9fMJA6yGE1
 JtDTEXdjAq6YrL3Nea+H9w3POL24dLldYrttKFeOAGtekcMjQdVEfn938mVlhBn0G4kgd4u0KZb
 Hwu8D74S4MJWuw0o7m8pCiOzJYXwX8S9ChtqYCVthhIEiwGvi9nBgEtapgCDG9KX6CArgxSx5U5
 60et55Xgi9lH74K+OzpsY8LMYOoyPAsZjgMTf99Kv/KwstnQnnTAiILqmS2sxvp85XUMvgDhlhJ
 TFfZ5yKZhTcgt6UEl6rFwAlDkQJe/FvVUXfBlowrmpV0xW7IRRIDrGKH8WhjfamqtaVQRHaYW4A
 ogE+uIdY9P9BoNmdDMhVyi/Iz/k44P7zGNBgBsaBdRI3gQGCyy4egbU33iBf60PzeNdXw3Op/6D
 U7Iv29eKsRxk/KQZ8=
X-Received: by 2002:a05:600c:6708:b0:4ba:7e6:53d6 with SMTP id
 5b1f17b1804b1-4bb88940848mr571815045e9.33.1796011365841; 
 Sun, 29 Nov 2026 20:02:45 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb8538b3a7sm1000899075e9.3.2026.11.29.20.02.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 20:02:45 -0800 (PST)
X-Google-Original-From: "Gianmarco De Gregori (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 30 Nov 2026 04:02:36 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: Iebd0a97029c53e210641adecd754e31444c5b398
X-Gerrit-Change-Number: 2226
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2226?usp=email>
X-Gerrit-Commit: 23cd90383646d4b286bdafbb67979d74fca1a83c
X-Gerrit-Comment-Date: Mon, 30 Nov 2026 04:02:36 +0000
In-Reply-To: <gerrit.1795171307000.Iebd0a97029c53e210641adecd754e31444c5b398@gerrit.openvpn.net>
References: <gerrit.1795171307000.Iebd0a97029c53e210641adecd754e31444c5b398@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk1MTcxMzA3MDAwLkllYmQwYTk3MDI5YzUzZTIxMDY0MWFkZWNkNzU0ZTMxNDQ0YzViMzk4QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <e49f2d983b2d8161de4a87f871688757f580838d-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 2.0 (++)
X-Headers-End: 1xXsbM-000000008WK-2NE2
Subject: [Openvpn-devel] [L] Change in openvpn[master]: Keep MPTCP subflows
 out of the tunnel
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Gianmarco De Gregori \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: gianmarco@mandelbit.com, arne-openvpn@rfc2549.org, matttbe@kernel.org,
 openvpn-devel@lists.sourceforge.net, antonio@mandelbit.com
Cc: "Gianmarco De Gregori \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>, matttbe@kernel.org,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============2831115287090139674=="
X-Spam-Status: No, score=-1.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2831115287090139674==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="/rvaB5ey8Ug="; charset=UTF-8

--/rvaB5ey8Ug=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Antonio Quartulli, Arne Schwabe=2E

G=
ianmarco De Gregori has posted comments on this change by Gianmarco De Greg=
ori=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2226?usp=3Demail )

Cha=
nge subject: Keep MPTCP subflows out of the tunnel
=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 1:

(1 comment)

File src/=
openvpn/init=2Ec:

https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2226/comment/=
489cc669_56b11f20?usp=3Demail :
PS1, Line 1720:     if (getsockopt(sock->sd=
, SOL_MPTCP, MPTCP_SUBFLOW_ADDRS, &hdr, &len) !=3D 0
> why this call? it se=
ems we drop the result and everything?
It's a size query, with only the hea=
der the kernel fills in num_subflow that sizes the buffer for the second ge=
tsockopt call so we know how many subflow we should expect, imho this is th=
e cleanest approach otherwise we can have either a too big buffer or a too =
small



-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2226=
?usp=3Demail
To unsubscribe, or for help writing mail filters, visit https:=
//gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
=
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Iebd0a97029=
c53e210641adecd754e31444c5b398
Gerrit-Change-Number: 2226
Gerrit-PatchSet: =
1
Gerrit-Owner: Gianmarco De Gregori <gianmarco@mandelbit=2Ecom>
Gerrit-Rev=
iewer: Antonio Quartulli <antonio@mandelbit=2Ecom>
Gerrit-Reviewer: Arne Sc=
hwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@=
lists=2Esourceforge=2Enet>
Gerrit-Attention: Antonio Quartulli <antonio@man=
delbit=2Ecom>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
G=
errit-Comment-Date: Mon, 30 Nov 2026 04:02:36 +0000
Gerrit-HasComments: Yes=

Gerrit-Has-Labels: No
Comment-In-Reply-To: Antonio Quartulli <antonio@mand=
elbit=2Ecom>

--/rvaB5ey8Ug=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Antonio Quartulli, Arne Schwabe=2E </p>
<p>Gianmarco =
De Gregori has posted comments on this change by Gianmarco De Gregori=2E</p=
><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2226?usp=3Demail"=
>View Change</a></p><p>1 comment:</p><ul style=3D"list-style: none; padding=
: 0;"><li style=3D"margin: 0; padding: 0;"><p>File src/openvpn/init=2Ec:</p=
><ul style=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; paddin=
g: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2226/comment/489cc669_56b11f20?usp=3Demail">Pa=
tch Set #1, Line 1720:</a> <code style=3D"font-family:monospace,monospace">=
    if (getsockopt(sock-&gt;sd, SOL_MPTCP, MPTCP_SUBFLOW_ADDRS, &amp;hdr, &=
amp;len) !=3D 0</code></p><p><blockquote style=3D"border-left: 1px solid #a=
aa; margin: 10px 0; padding: 0 10px;">why this call? it seems we drop the r=
esult and everything?</blockquote></p><p class=3D"blocks" style=3D"white-sp=
ace: pre-wrap; word-wrap: break-word;">It&#39;s a size query, with only the=
 header the kernel fills in num_subflow that sizes the buffer for the secon=
d getsockopt call so we know how many subflow we should expect, imho this i=
s the cleanest approach otherwise we can have either a too big buffer or a =
too small</p></li></ul></li></ul><p>To view, visit <a href=3D"https://gerri=
t=2Eopenvpn=2Enet/c/openvpn/+/2226?usp=3Demail">change 2226</a>=2E To unsub=
scribe, or for help writing mail filters, visit <a href=3D"https://gerrit=
=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope it=
emtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"acti=
on" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=
=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2226?usp=3Demail"/><meta ite=
mprop=3D"name" content=3D"View Change"/></div></div>

<div style=3D"display=
:none"> Gerrit-MessageType: comment </div>
<div style=3D"display:none"> Ger=
rit-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: mas=
ter </div>
<div style=3D"display:none"> Gerrit-Change-Id: Iebd0a97029c53e21=
0641adecd754e31444c5b398 </div>
<div style=3D"display:none"> Gerrit-Change-=
Number: 2226 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 1 </div>
=
<div style=3D"display:none"> Gerrit-Owner: Gianmarco De Gregori &lt;gianmar=
co@mandelbit=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer:=
 Antonio Quartulli &lt;antonio@mandelbit=2Ecom&gt; </div>
<div style=3D"dis=
play:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt=
; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-=
devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Ger=
rit-Attention: Antonio Quartulli &lt;antonio@mandelbit=2Ecom&gt; </div>
<di=
v style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@r=
fc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Comment-Date: M=
on, 30 Nov 2026 04:02:36 +0000 </div>
<div style=3D"display:none"> Gerrit-H=
asComments: Yes </div>
<div style=3D"display:none"> Gerrit-Has-Labels: No <=
/div>
<div style=3D"display:none"> Comment-In-Reply-To: Antonio Quartulli &=
lt;antonio@mandelbit=2Ecom&gt; </div>

</body></html>
--/rvaB5ey8Ug=--


--===============2831115287090139674==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============2831115287090139674==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============2831115287090139674==--

