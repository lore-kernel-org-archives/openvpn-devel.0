Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B82C606A332
	for <openvpn-devel@archiver.kernel.org>; Sun, 20 Dec 2026 00:58:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=hNTTM/3i;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Tqj+YGY1;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=LieCNfqf;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=IMFe704+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2orF1ZCC7gaNpxpqqqtc2hv6xbnuR8V9pmcgM1aDvhA=; b=hNTTM/3iVk8K9IU1uhQ3xY7Jks
	zHVUcq07kC1ijRBTb7vIei+pVhjNDyxNzbmrcHH9svqoTa+Ob2zIRI9adPgjFU4oTIv3zMfNhfUGd
	RYZV1c/iQ1ryHEoBR1INYp9IWgh11oNtofKduY1TPHHR3EvpxYtSU6jb5jy7aMMiz8LM=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xf5G1-000000001Eq-1Czi;
	Sun, 20 Dec 2026 00:58:37 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xf5G0-000000001EM-1xBX
 for openvpn-devel@lists.sourceforge.net;
 Sun, 20 Dec 2026 00:58:36 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=4HIfKaohk3dkXk3QMpIDpnWcu16Qiv9wnoHvIn71+Ec=; b=Tqj+YGY1V6GzdVJfaUfIg3kQTM
 uQZoFlfXaU5nS4IftomS9W/vyMnWwUWFOLqxyL5KkIA+1s+PxqQ8KKKQk6RlhG+B/pe0xOhiWbopu
 Gpqi6+RqlK0YOuG+TIgwIJUruwNKFNitqbteinXjOYtrVjLOSC28vw61qcMLsE1lrLOI=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=4HIfKaohk3dkXk3QMpIDpnWcu16Qiv9wnoHvIn71+Ec=; b=LieCNfqfXFha7p47kaP/eHytx9
 DnqlfoCO0VhqkMftZWiKqAzEfD0fTyOAeMogRnhsuB8mJPciykayw/h3d02qgG92DEgqpGmz/Tbxq
 SDenDE3bya3uyCjqseWUR9YRm1e90Ae8Wtoa/TRVyPCuBJ72sErlVPtlycZbK338434g=;
Received: from mail-wr1-f50.google.com ([209.85.221.50])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xf5Fz-000000002zp-2qvP for openvpn-devel@lists.sourceforge.net;
 Sun, 20 Dec 2026 00:58:36 +0000
Received: by mail-wr1-f50.google.com with SMTP id
 ffacd0b85a97d-4a68190a2a7so2594717f8f.1
 for <openvpn-devel@lists.sourceforge.net>;
 Sat, 19 Dec 2026 16:58:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797728309; x=1798333109; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=4HIfKaohk3dkXk3QMpIDpnWcu16Qiv9wnoHvIn71+Ec=;
 b=IMFe704+laoDDEpQvM6nv4r6dgF6IwxwCCLApoENzmKeFa0EAwFfxzuha5QBl+XBcY
 S4y/G1lXbx55Eie+WdiRuKMwQAcziksfd3IzeZ2d2FQI7FyQtFoq9l5hDswcqFQCObXu
 1DLr829NRfhu9AmQuBbZmwdkGx8YYy67UCTsE5XNUKxeNzjDnjkf3tqO0FVKIY34bt4k
 ZNizznvEe17JdnH0ujByu0Ern+cm4Ja9AP+tmU6q9HfLGs2xpVfx4lPWoGZYmrrp2BJE
 1GgNVGtTr1Viyrf/ULaAZzs/YM7XB9MG39CBA6YlwdENQh/DaRcAODXeVsfBzJtHFVQl
 EexQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797728309; x=1798333109;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=4HIfKaohk3dkXk3QMpIDpnWcu16Qiv9wnoHvIn71+Ec=;
 b=T5ewxMADUqWHhOB+gkpk27y7G7dmxC9xeDZF4yl9wtz5EUX3gLtVn3oxjPLDPP47lI
 xvw+Og7J5i50uhiyk1Mc4MkjaamHgznGBhGcgpwhf7l4V6Nv7/AJkxIL4ckm8gsA0MlD
 NEeGRoeC6bGB/BMMcO8oBBsLwcFiqEkR1kYVoRVCe/KKynbbAXtfnerg7FMlB4kZz/Hp
 PQ1/gaL2wPdAHcXKo3YpD2YDRjJ8ZUkfKqBAMwWvaDWQGwgEfrduZ6YsUlyTS2ISp6Y5
 PxrDjXuRToHK19fWudVZvTPguOie8DcBsSt/jKaC7qJlUPlL7zxM2L93Cy6hJ4Sc00/c
 7OgQ==
X-Gm-Message-State: AB4q+uE0uB1OCFoC+HI092A+wqdtAL44Gw5DDnS6TfgSvKta0J05V8Un
 8nQCVrlQEu9oQNFefleMvc5K2bnTZdqM4NRZprA3jDxhNWiFONZsEt/2woV3/ffLvcv4qe3Uagm
 9eRXO3BnF6geOEQ6Cn/dxoNst/qdB+XXrk2c/KqZ/FCnVmUTfOOPsSkA3/shVj5FjafGqx8D8jv
 8G5P56Hw==
X-Gm-Gg: AZFdTZcUd1I4ONXNUNyRnCZGZsfIHfa8uMM6EHrPdsVhZtn0Ikak47USp/2XE76wqig
 /sJZIPxocHZxgnvs6lab7sXhgaEOVRtyc/72a/aB3Ryr9DF2a0RzlivVB2XTaLAKuHtJik2yqid
 vuC2hVi3/re2FYWUIEXfaOaU39ZZtpkiAunGJYtz+Kpgw0CUKdHpvSVeq7G4Sn3OFf6a4DAoYRv
 bRDjXHTvGEgc0lbl+QxAoQXyj3HFEuBaUh3ca2BBTVI3kD3a1hrZUJ5s02WsSZPv8P4MhX/TY8g
 oQZ8hPbYmDBbgdb9LW3YPuxKErK6xCywJ0KM8E1zdu34XcAGtIv5/4FVSbJBrhI/aO6244KRlkw
 qUaEHnUEUFZpzFJvuB06Zk6iO0dVVbfGQKCTwQpVoWcmpVl7ddAlkaRvmhtbgTEqrbrjJZK+WdP
 mgwfZs0xuzUTj921eyi9DnrfWeVHsmCmYt0WF1Jsu51HuM7G+IAltsoiAffTjPOl+XMduVacQrT
 TIy8kA5mEoRCifeTZY2EUKnke1eQwOxqyJ7LJCtn5xoGCABmBgdUQylMmo62YMPe12x1t8y3rz0
 HHgyyOtt1TuHAWGsfqlEV1qmjj+ixURSKhiO/ArJY+NziRYlnFmIz2gAS8cCg4Yh9wlskvjMXXG
 8QVMS2Y5ZizETBKspaRsTucWxBT4rIdh5O2ZqKlsQL7OOpQN7JwqGiOD0IdF5njXT35WBzETlEL
 WJ+v23pg2VAwN596OTM93eF3qYI5BpTDRellHQTQg=
X-Received: by 2002:a05:6000:4817:b0:4a7:9630:7b5c with SMTP id
 ffacd0b85a97d-4eee1ad6f11mr6014417f8f.29.1797728308915; 
 Sat, 19 Dec 2026 16:58:28 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef09175d3asm7070562f8f.40.2026.12.19.16.58.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 16:58:28 -0800 (PST)
X-Google-Original-From: "Arne Schwabe (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sun, 20 Dec 2026 00:58:27 +0000
To: Max Fillinger <max@max-fillinger.net>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I60bb9673b63a36715ad3cc3d5ec0c3e6e7f2947f
X-Gerrit-Change-Number: 2431
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2431?usp=email>
X-Gerrit-Commit: 8cc0dbd1cf3c14d56886e00586a3518ef93fa317
X-Gerrit-Comment-Date: Sun, 20 Dec 2026 00:58:27 +0000
In-Reply-To: <gerrit.1797349997000.I60bb9673b63a36715ad3cc3d5ec0c3e6e7f2947f@gerrit.openvpn.net>
References: <gerrit.1797349997000.I60bb9673b63a36715ad3cc3d5ec0c3e6e7f2947f@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3MzQ5OTk3MDAwLkk2MGJiOTY3M2I2M2EzNjcxNWFkM2NjM2Q1ZWMwYzNlNmU3ZjI5NDdmQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <aa845e190b92d6a96a84dfb91d48720f2f24b0b6-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xf5Fz-000000002zp-2qvP
Subject: [Openvpn-devel] [S] Change in openvpn[master]: Require TLS-Exporter
 support when using epoch keys
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Arne Schwabe \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: arne-openvpn@rfc2549.org, openvpn-devel@lists.sourceforge.net,
 max@max-fillinger.net
Cc: "Arne Schwabe \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============5936588289982144014=="
X-Spam-Status: No, score=-4.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============5936588289982144014==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="KYgqt1IzuNQ="; charset=UTF-8

--KYgqt1IzuNQ=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Max Fillinger=2E

Arne Schwabe has po=
sted comments on this change by Max Fillinger=2E ( https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2431?usp=3Demail )

Change subject: Require TLS-Exporter=
 support when using epoch keys
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E


Patch Set 1: Code-Review-2

(2 comments)

Commit Messa=
ge:

https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2431/comment/d399448e_5e37e=
878?usp=3Demail :
PS1, Line 16: support TLS-Exporter=2E
crypto_mbedtls disa=
grees=2E There is still a ssl_tls1_PRF function that actually implements th=
e old key-derivation and not just a return false stub like for some other T=
LS libaries=2E


File src/openvpn/multi=2Ec:

https://gerrit=2Eopenvpn=2Ene=
t/c/openvpn/+/2431/comment/b5f87e7e_0dbf95b8?usp=3Demail :
PS1, Line 1851: =
#endif /* ENABLE_CRYPTO_MBEDTLS */
If that was really true then this would =
be dead code:

options_process_mutate_prf should always set force_key_mater=
ial_export =3D true if check_tls_prf_working was returning false=2E

And th=
en the else if (o->force_key_material_export) branch would be always be tak=
en=2E



-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2431=
?usp=3Demail
To unsubscribe, or for help writing mail filters, visit https:=
//gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
=
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I60bb9673b6=
3a36715ad3cc3d5ec0c3e6e7f2947f
Gerrit-Change-Number: 2431
Gerrit-PatchSet: =
1
Gerrit-Owner: Max Fillinger <max@max-fillinger=2Enet>
Gerrit-Reviewer: Ar=
ne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-d=
evel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Max Fillinger <max@max-fi=
llinger=2Enet>
Gerrit-Comment-Date: Sun, 20 Dec 2026 00:58:27 +0000
Gerrit-=
HasComments: Yes
Gerrit-Has-Labels: Yes

--KYgqt1IzuNQ=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Max Fillinger=2E </p>
<p>Arne Schwabe has posted comm=
ents on this change by Max Fillinger=2E</p><p>Patch set 1:<span style=3D"bo=
rder-radius: 3px; display: inline-block; margin: 0 2px; padding: 4px;backgr=
ound-color: #ffd4d4;">Code-Review -2</span></p><p><a href=3D"https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2431?usp=3Demail">View Change</a></p><p>2 comm=
ents:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D"margin: 0=
; padding: 0;"><p>Commit Message:</p><ul style=3D"list-style: none; padding=
: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bott=
om: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2431/commen=
t/d399448e_5e37e878?usp=3Demail">Patch Set #1, Line 16:</a> <code style=3D"=
font-family:monospace,monospace">support TLS-Exporter=2E</code></p><p class=
=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">crypto_=
mbedtls disagrees=2E There is still a ssl_tls1_PRF function that actually i=
mplements the old key-derivation and not just a return false stub like for =
some other TLS libaries=2E</p></li></ul></li><li style=3D"margin: 0; paddin=
g: 0;"><p>File src/openvpn/multi=2Ec:</p><ul style=3D"list-style: none; pad=
ding: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-=
bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2431/co=
mment/b5f87e7e_0dbf95b8?usp=3Demail">Patch Set #1, Line 1851:</a> <code sty=
le=3D"font-family:monospace,monospace">#endif /* ENABLE_CRYPTO_MBEDTLS */</=
code></p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: bre=
ak-word;">If that was really true then this would be dead code:</p><p class=
=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">options=
_process_mutate_prf should always set force_key_material_export =3D true if=
 check_tls_prf_working was returning false=2E</p><p class=3D"blocks" style=
=3D"white-space: pre-wrap; word-wrap: break-word;">And then the else if (o-=
&gt;force_key_material_export) branch would be always be taken=2E</p></li><=
/ul></li></ul><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c=
/openvpn/+/2431?usp=3Demail">change 2431</a>=2E To unsubscribe, or for help=
 writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/sett=
ings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://sche=
ma=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http:=
//schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2E=
openvpn=2Enet/c/openvpn/+/2431?usp=3Demail"/><meta itemprop=3D"name" conten=
t=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-Messag=
eType: comment </div>
<div style=3D"display:none"> Gerrit-Project: openvpn =
</div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div style=
=3D"display:none"> Gerrit-Change-Id: I60bb9673b63a36715ad3cc3d5ec0c3e6e7f29=
47f </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2431 </div>
<=
div style=3D"display:none"> Gerrit-PatchSet: 1 </div>
<div style=3D"display=
:none"> Gerrit-Owner: Max Fillinger &lt;max@max-fillinger=2Enet&gt; </div>
=
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn=
@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-d=
evel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"d=
isplay:none"> Gerrit-Attention: Max Fillinger &lt;max@max-fillinger=2Enet&g=
t; </div>
<div style=3D"display:none"> Gerrit-Comment-Date: Sun, 20 Dec 202=
6 00:58:27 +0000 </div>
<div style=3D"display:none"> Gerrit-HasComments: Ye=
s </div>
<div style=3D"display:none"> Gerrit-Has-Labels: Yes </div>

</body=
></html>
--KYgqt1IzuNQ=--


--===============5936588289982144014==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============5936588289982144014==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============5936588289982144014==--

