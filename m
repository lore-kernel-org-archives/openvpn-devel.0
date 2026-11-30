Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FFFF606A690
	for <openvpn-devel@archiver.kernel.org>; Mon, 30 Nov 2026 04:34:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Ytezxa6M;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=OztLszSQ;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=mrk9sKh7;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=OJurqI4B
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=PoRn2ckhbbzO2k8WU9gfRwld6FlieQeQJsUEBu8kNJk=; b=Ytezxa6MkQ6NhXEtWXSQwPwPZW
	+Xbq7thtND7FWrjdIHV54Y4CbCIdBns2NGEioeDklk1u5Xtgr6QCDTx3GGp5bqBy4uq5S9iUb+uAJ
	WxeTScp2T+dJ+cw1k0h7tIUPBYifOYJOdoUR0RVck4bHPF3xIXEXYXi0Aw3MtMIfIguo=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xXt5g-000000006xy-3RBB;
	Mon, 30 Nov 2026 04:34:12 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xXt5g-000000006xs-0wMT
 for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 04:34:12 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=99CJsK7IQoYJkCjhtYF4NrpdyfT57phwqbAYjiqPgmU=; b=OztLszSQHVy6XckDBbHN8tK5kp
 +LvObF02KmOTmES2wPsbKTMdUB+lU2zU/zOoEHA3xFLAYD1EBuMQcH0V2HVWQwaUN7bbnD2RlM+aV
 8z55GCG5fN/rs9z8pLGzuNd9euOKZt03ZSaaSsqx8TTyUyEKyxdPvAHg/c6KZpB3sYvE=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=99CJsK7IQoYJkCjhtYF4NrpdyfT57phwqbAYjiqPgmU=; b=mrk9sKh7397CPkljDW35DouB9r
 h+BlIq1ZVLuqWPxqc33baWttWEt1RISboRdOc6n55nA7zft/ZiBFlZh4VrbQK2+iX0h+LjbkGDB9a
 E4D/njGlWG2g7ladqRv33nRQ6LFLlp27+umvaRj978UYSHZPCgF/4L4CAJHfx1ZLlgO4=;
Received: from mail-wr1-f45.google.com ([209.85.221.45])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xXt5f-000000007F6-10ZG for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 04:34:11 +0000
Received: by mail-wr1-f45.google.com with SMTP id
 ffacd0b85a97d-4ac08f4a0b2so6994646f8f.3
 for <openvpn-devel@lists.sourceforge.net>;
 Sun, 29 Nov 2026 20:34:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796013245; x=1796618045; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=99CJsK7IQoYJkCjhtYF4NrpdyfT57phwqbAYjiqPgmU=;
 b=OJurqI4BQUFmP12MJU7oyoFN/lPnZVjUP23HhOhp4L0dw/e518GgFNz7VB6N9WMgHl
 01aAtpVB4noQEX8BByR+h8u44JfvGvJ0FqkDz1v0uJ3T2aGdMubi5MH3r1mRmm93hBzM
 +ZWaWBggmvkhpfGg/0akVWpKgcpp22hKUmlpiaxpz0a94ibkie641rpof/sa427o2zZO
 8wfqArGxAWTBTwYqHGmWU0NRRZyJAtGVsIXl+29jIviqcfQr0/iYYxJ8tUpM+HniBF+e
 ySzB/tTeBoCSiCq0jWyNJZcVFkhj3wW4PFXmTeQZufXGzYYfv3a2jogH4mOsGZqug+lv
 cmIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796013245; x=1796618045;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=99CJsK7IQoYJkCjhtYF4NrpdyfT57phwqbAYjiqPgmU=;
 b=gkfD3wfu2etIOUyZKKxeLutwtCXrOh7yV6YHaH0JAgsqRMTivV1avhasUepBEQyMSO
 5Hy0IfU2u2y9MPPjJONfcHIegbzVSP0/QpbKiOgxDXd6tP3qGmBH2hROxMvgnh/9Wbkl
 Dhjj0vzoIhq7Y/hnoEhCz0PwipddSGv3eBjhhUp50zBhs0OGsT2s1ZDQGSRpuOVtI2YV
 pVac7q0FSLMkziNbHX9NscbS8EcE3XtgzMQUi2SpLC4ZkQ5WTxRjlaA0SAwr2OZifhNY
 WmtwmFvn/4DvAuZ3lHRwFZoey3lNtm+Keyy6z7DCKZcA8mQw3S/L//rz7+v/XKVsfrIG
 hK8A==
X-Forwarded-Encrypted: i=1;
 AL+hErG8iPGE9YzHHlQJMpo5pNXjNFbZFAjXCRMNO9QKlkig4/PnTTDcBIJGyAK/Z1QKohhSpgXoNnRGe6oZGLXd@lists.sourceforge.net
X-Gm-Message-State: APuU4Z/aAVt2yS8AukiuFdLlEDaAb45oY/a2dP8Ay2swhIMy69+oxRkM
 XpD+5YCA6QFgGWAJV7E40crJnI4E5OSm+Yn7cXVoPoKCw8Q9f260Lt0am7oVBWK1IgBFPCZueHd
 HYlzo5ZtRW0vkUj7KK4Z5S5ah7X6k5DNiiLVugMyCmgoTcGfCn9C0Zk7t6m6PSp90LKdz6LvicY
 xg6okKEw==
X-Gm-Gg: AZFdTZcGaCx1oFL7Pv4YjjRdv9FmZZa+ZmmEro3CHtxNM1OUgFMVZp07Q5JpFLyn37P
 2W90iROhR8YV77F9LpsO3pOUPRQb+I3xQFKocVVnfmZQqRHOnyV8RxVhwnUll8Thh9sf7zkVWSm
 jiHu1jSqvLpwoNnVocZOX9vlp7b+I1MJ2RNuyxx9mJ/V1Mdww/WmDeSPmGAY6j3bjIEur85teL0
 mnSNKCXqCT2NYkFNUOu+CT3JzRNpW5pNBRB0jzPZFgjeB9y5SjwJjxYcWtXjftPA0oC5yyoL80j
 SSDq8Eqwqc1WdcTsKyb0SMKo95V+c+qlVkSHvuV0Rk9ojX5cu6qyJPzSf1hEyyXGVxPB/htwNse
 cCp6ngdyjnGjxp2M3tsN6FKSjMtJ6OS75tA/eNvWDJBS4gBG5dpxH8257tEWc8Vky/LWYZ/3uy7
 qxIEWrfWQOiShp7GChMz+HMj2yH12fYmxWzDUV6qibmFUf1XXPwEPKj0OPtv3IOzuF2DU0dBruK
 Ve8expDSFn5/GHo6AWShUkx8AqoVD8qcotqHNpzBIpXemrVb/Jj4B8beRJNrBYpUrIbfxMAk51I
 O4WExkQliBtVWRa5ZYJBPyJ2xDHtnWK5KJU0H1YZVBCvJOsn8dYatv7QhblFo8M4i9durPCeT9a
 qMbFiiKqcIdeBDnW5/ztKhbnoVSEHxadp2bmrSyn12gqPuFAAvUcOtPDrYCHwg9r9n2GGkPcK46
 qIKeOaN1o3x2mCWJ8=
X-Received: by 2002:a05:6000:41d2:b0:48b:1296:52ec with SMTP id
 ffacd0b85a97d-4abb0c5d65amr59763620f8f.18.1796013244556; 
 Sun, 29 Nov 2026 20:34:04 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6b205443sm65378779f8f.39.2026.11.29.20.34.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 20:34:04 -0800 (PST)
X-Google-Original-From: "Gianmarco De Gregori (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 30 Nov 2026 04:34:02 +0000
To: Ralf Lici <ralf@mandelbit.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 5
X-Gerrit-Change-Id: Ic5c421ec2e9627340924a05509bb8aff0bbf17da
X-Gerrit-Change-Number: 1983
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/1983?usp=email>
X-Gerrit-Commit: 6e78d2640936b2c8438bde0dcd587750f907a8b2
X-Gerrit-Comment-Date: Mon, 30 Nov 2026 04:34:02 +0000
In-Reply-To: <gerrit.1791286452000.Ic5c421ec2e9627340924a05509bb8aff0bbf17da@gerrit.openvpn.net>
References: <gerrit.1791286452000.Ic5c421ec2e9627340924a05509bb8aff0bbf17da@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzkxMjg2NDUyMDAwLkljNWM0MjFlYzJlOTYyNzM0MDkyNGEwNTUwOWJiOGFmZjBiYmYxN2RhQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <b54c750f7092570228406b4d0b19b8b945b78c2c-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xXt5f-000000007F6-10ZG
Subject: [Openvpn-devel] [M] Change in openvpn[master]: dco_linux: enable
 asymmetric peer IDs when supported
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
Reply-To: gianmarco@mandelbit.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, ralf@mandelbit.com, antonio@mandelbit.com
Cc: "Gianmarco De Gregori \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============3757620413843159362=="
X-Spam-Status: No, score=-2.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3757620413843159362==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="EgvQAQ9/88g="; charset=UTF-8

--EgvQAQ9/88g=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Antonio Quartulli, Arne Schwabe=2E

G=
ianmarco De Gregori has posted comments on this change by Gianmarco De Greg=
ori=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1983?usp=3Demail )

Cha=
nge subject: dco_linux: enable asymmetric peer IDs when supported
=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 5:

(1 comm=
ent)

File src/openvpn/dco_linux=2Ec:

https://gerrit=2Eopenvpn=2Enet/c/ope=
nvpn/+/1983/comment/83d252f6_73c1e4ad?usp=3Demail :
PS5, Line 450:         =
        /* no CTRL_CMD_GETPOLICY before 5=2E7, no command map before 5=2E10=
:
> 5=2E7 should be 5=2E [=E2=80=A6]
Done



-- 
To view, visit https://ger=
rit=2Eopenvpn=2Enet/c/openvpn/+/1983?usp=3Demail
To unsubscribe, or for hel=
p writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=
=3Demail

Gerrit-MessageType: comment
Gerrit-Project: openvpn
Gerrit-Branch=
: master
Gerrit-Change-Id: Ic5c421ec2e9627340924a05509bb8aff0bbf17da
Gerrit=
-Change-Number: 1983
Gerrit-PatchSet: 5
Gerrit-Owner: Gianmarco De Gregori =
<gianmarco@mandelbit=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc=
2549=2Eorg>
Gerrit-CC: Antonio Quartulli <antonio@mandelbit=2Ecom>
Gerrit-C=
C: Ralf Lici <ralf@mandelbit=2Ecom>
Gerrit-CC: openvpn-devel <openvpn-devel=
@lists=2Esourceforge=2Enet>
Gerrit-Attention: Antonio Quartulli <antonio@ma=
ndelbit=2Ecom>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
=
Gerrit-Comment-Date: Mon, 30 Nov 2026 04:34:02 +0000
Gerrit-HasComments: Ye=
s
Gerrit-Has-Labels: No
Comment-In-Reply-To: Antonio Quartulli <antonio@man=
delbit=2Ecom>

--EgvQAQ9/88g=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Antonio Quartulli, Arne Schwabe=2E </p>
<p>Gianmarco =
De Gregori has posted comments on this change by Gianmarco De Gregori=2E</p=
><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1983?usp=3Demail"=
>View Change</a></p><p>1 comment:</p><ul style=3D"list-style: none; padding=
: 0;"><li style=3D"margin: 0; padding: 0;"><p>File src/openvpn/dco_linux=2E=
c:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; p=
adding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://ge=
rrit=2Eopenvpn=2Enet/c/openvpn/+/1983/comment/83d252f6_73c1e4ad?usp=3Demail=
">Patch Set #5, Line 450:</a> <code style=3D"font-family:monospace,monospac=
e">                /* no CTRL_CMD_GETPOLICY before 5=2E7, no command map be=
fore 5=2E10:</code></p><p><blockquote style=3D"border-left: 1px solid #aaa;=
 margin: 10px 0; padding: 0 10px;">5=2E7 should be 5=2E [=E2=80=A6]</blockq=
uote></p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: bre=
ak-word;">Done</p></li></ul></li></ul><p>To view, visit <a href=3D"https://=
gerrit=2Eopenvpn=2Enet/c/openvpn/+/1983?usp=3Demail">change 1983</a>=2E To =
unsubscribe, or for help writing mail filters, visit <a href=3D"https://ger=
rit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope=
 itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"a=
ction" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" h=
ref=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1983?usp=3Demail"/><meta =
itemprop=3D"name" content=3D"View Change"/></div></div>

<div style=3D"disp=
lay:none"> Gerrit-MessageType: comment </div>
<div style=3D"display:none"> =
Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: =
master </div>
<div style=3D"display:none"> Gerrit-Change-Id: Ic5c421ec2e962=
7340924a05509bb8aff0bbf17da </div>
<div style=3D"display:none"> Gerrit-Chan=
ge-Number: 1983 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 5 </di=
v>
<div style=3D"display:none"> Gerrit-Owner: Gianmarco De Gregori &lt;gian=
marco@mandelbit=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Review=
er: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"di=
splay:none"> Gerrit-CC: Antonio Quartulli &lt;antonio@mandelbit=2Ecom&gt; <=
/div>
<div style=3D"display:none"> Gerrit-CC: Ralf Lici &lt;ralf@mandelbit=
=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt=
;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:n=
one"> Gerrit-Attention: Antonio Quartulli &lt;antonio@mandelbit=2Ecom&gt; <=
/div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-=
openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Commen=
t-Date: Mon, 30 Nov 2026 04:34:02 +0000 </div>
<div style=3D"display:none">=
 Gerrit-HasComments: Yes </div>
<div style=3D"display:none"> Gerrit-Has-Lab=
els: No </div>
<div style=3D"display:none"> Comment-In-Reply-To: Antonio Qu=
artulli &lt;antonio@mandelbit=2Ecom&gt; </div>

</body></html>
--EgvQAQ9/88g=--


--===============3757620413843159362==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============3757620413843159362==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============3757620413843159362==--

