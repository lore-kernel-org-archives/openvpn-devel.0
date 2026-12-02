Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71365606A6A6
	for <openvpn-devel@archiver.kernel.org>; Wed,  2 Dec 2026 18:46:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=OGWUyGZ1;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=cDmwhMbC;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=D/UygvWe;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=bh5bRizm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=6UIqHK3rzkfrgtzMaadH2INUqK8Em2dGVnX7EoYHuGQ=; b=OGWUyGZ1podd5blGXWnqK3C+7d
	gYBCVoDq0AQkgSsZZ8L1R1hB3oueet7JNC7mPG0N2kFyrrGRMKu0TjbBe0KrNUXoMeSydCwjaA7NR
	jPU8iCdsrqEJ/HEuLu6+/87kzo9wSppAsoz1wvhdZ7NeKUfRZixNxQS7WodjocQr3N0I=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xYpLl-000000004PQ-2M7H;
	Wed, 02 Dec 2026 18:46:41 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xYpLj-000000004PJ-2pQT
 for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 18:46:39 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=nryRHgK+N+DaaHELChbGlRrlXXy+ehZG8Pt3ERX7TxI=; b=cDmwhMbCjAypvz46EX+qmVc7j2
 FqP8pXXqdEjg3xoiyPGvOAqsdsyPsWSlq+kX/E+nxGrBU5cbHsiL58ak1Rh9d6m+IQq8rb30GBzNW
 Q3PjVB7Qc7zqq/4PK5KTV2WiaxIaLLw41XCPmhMsHcAYtSvdeCGYWH5OCbz1YYBUoKFM=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=nryRHgK+N+DaaHELChbGlRrlXXy+ehZG8Pt3ERX7TxI=; b=D/UygvWeIuZdxgYiVAgi6tVLkd
 LCMRaeGC7407rg+MFtnzmM80EcIqQE+o9JWu6RbVzHPYpV16J+GhPXoNnxwg39WYLvNcycyJIJAFk
 BvEqV46VyBmb4Z+g5EkyYiP4uAFL4lnUkC0VuVRE5xnzY7fYkh0660QP8L9zGxkAkq4A=;
Received: from mail-ej1-f46.google.com ([209.85.218.46])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xYpLh-000000007cn-0RaZ for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 18:46:39 +0000
Received: by mail-ej1-f46.google.com with SMTP id
 a640c23a62f3a-c516a192844so1639977766b.1
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 02 Dec 2026 10:46:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796237190; x=1796841990; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=nryRHgK+N+DaaHELChbGlRrlXXy+ehZG8Pt3ERX7TxI=;
 b=bh5bRizmE3NMIzTy/5EFOnhyPyVDoxDWJnE2a5TtN/HYppg486EySCC0u3T7wTAMrc
 DAO6gf3amOvf4EU/23eGe2JudBZ2iYh0nYHGZpRu3e28aa4OXr6NxFwP7rteNQVBDG9D
 ZXcoucRKpoSrs7oIJVBxqTV1gtzkDM4UV21PHxyF6JAclC2g7PXsumjqt9wGspuEFUXZ
 nleb0ABU9hyz3SxMFeFNsyfG4x4+FmlBjJvFL43EV3lOB4jTfW6d10Mb4ijkxeipPfKn
 NlGRzlHmtjHFeb9WBTVI3cBPeyEh8iNyJ1GkTZ2Yi+sHgryFoWOgx/YHIGJVSDP9q6FD
 s50Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796237190; x=1796841990;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=nryRHgK+N+DaaHELChbGlRrlXXy+ehZG8Pt3ERX7TxI=;
 b=ROTOeCw0JBlbcs/4FYE/UHFSxA3uwgnqXEvwfEnjiEyjFuXFBxmgto7k3JyGKRdyUf
 WWKFpeQhZYkZfqQxGR7O62xzhYOytD7KZduLTaPzbh5pC1Jrh9Kux14OZpipKOnUvhXs
 dMEcnnS6+Bb3VZLckvTgXL7ypvMWfKLFFAHg2GeGR1T+ym5g/tPOL17BFEo6dlnAXShj
 A2mI2LARMuUArBoAVf8vZLadbJn36HHOQa4ao+9/OiAGnAgLDFZnhNxFPH7aqPFzHheH
 LVAsGZ7BgP+2khSAnATrAWLNPwTw9oBvna9zEdm4knqPh8w3ULRu/bFRfw1hzJAnE+V+
 VBcw==
X-Forwarded-Encrypted: i=1;
 AL+hErFizjzpUo+2Vg7ZEHhHwJ+K9+sEihtk8HEkTboa1cunEk/CYeoXssrxTBmk25L6VGPni5talyS3tPwkPAlq@lists.sourceforge.net
X-Gm-Message-State: APuU4Z9h4SzRI39202yq2SX7ucVnkYJrvAaxIzSPhG7XzNjHM++Xr247
 tnjDFoWGzMb9lrEhqbO58XSKE1QGRj39dOBIvVD8i8SOTZo/sEAhUWE/SLLiGhdM2OIAsznDHhY
 CjajOjQqoGAipwrshiCKNXlFf649GgEKMcLxRPrFISdj9RzY8W8oZMwzoBuKzCasSiWXkznPtl8
 5joGX84g==
X-Gm-Gg: AZFdTZcwPvffNogd/r0DvQ4MkxAevE5+G1+S3msD6lAK7G/OKnlhXubnLdn0p3pibNI
 EofnVDQcg2Y1RcX5Hkx4J79zI5F00oaYda2yQ8NUX6Bs0e504wmIdKzyjduy4DKrfIytELCCgdJ
 lvtCf/MhqLc6DhCHvU56eRhHhmrOSd50i/ae8hLX2h7jU1rCCYNA2Lm0QdMN4Xqm14JBMyfmYEy
 3JwN6XpGeltMy8o6wrTc8KLqgCkLHbXAuHTc/pUDr487QjyoX/AJJujwRyJP9i8MeSHt5eQgtbD
 LrPKkbUH121v5oMEKkIBYN1Ecx6QIfrNeGkJzsXIg1ShCDB/qxH56E18hhDemG1rz01XS/xgX/Y
 48VZ2rEOTMds7qbGw3tkgJvQOvD5+aSWCq09iNHWMK22QuiDB9Ye3Tq1AnXXd6q4g0v/4gSXNUO
 P4Nk72UmpBSJSHhvLgldDQcEWjbS5m5GyCXXHhbJ39XNJpN67/dr8etD6KpXHZTCMvQNLGITmv4
 gWZD3Al9xUbIoonUiBH519Hv5crwZ/OCBPvhgpf3/CsvIXlOuUshKilpuJBaYMYleSpRghLBHyY
 RaSrP7rgpdO4GXZyLw79eO+48+cRRA/OTGexRdPws157zf2VeMurCMrFqxBxtViAzrJFws6qFYE
 S2owJg3c6d429tI2IZ5ztOHqNqwdA0yYlpoleeeYELkD+jSFDJ51y2afSmvrEPiEJj2eNPGGpYd
 XeERux9LG+c3iT+g==
X-Received: by 2002:a05:600c:46d3:b0:4a3:12fb:1ee7 with SMTP id
 5b1f17b1804b1-4bb88812c9dmr851499305e9.25.1796235332498; 
 Wed, 02 Dec 2026 10:15:32 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbdff50723sm9679375e9.0.2026.12.02.10.15.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 10:15:32 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 2 Dec 2026 18:15:30 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I565d5c69e4082c8fb678597313708349a0abb7f6
X-Gerrit-Change-Number: 2396
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2396?usp=email>
X-Gerrit-Commit: a1a49e1363278b65d94701cf097423cbd8965b8d
X-Gerrit-Comment-Date: Wed, 2 Dec 2026 18:15:30 +0000
In-Reply-To: <gerrit.1796235286000.I565d5c69e4082c8fb678597313708349a0abb7f6@gerrit.openvpn.net>
References: <gerrit.1796235286000.I565d5c69e4082c8fb678597313708349a0abb7f6@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MjM1Mjg2MDAwLkk1NjVkNWM2OWU0MDgyYzhmYjY3ODU5NzMxMzcwODM0OWEwYWJiN2Y2QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <a69f3d4bf6fc2c26032661d3cb099e68b466c0b4-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.0 (+)
X-Headers-End: 1xYpLh-000000007cn-0RaZ
Subject: [Openvpn-devel] [XS] Change in openvpn[release/2.6]: Backport
 extra_certs_file bugfix + MS bool workaround to 2.6
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Gert Doering \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: gert@greenie.muc.de, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============8821950384443971097=="
X-Spam-Status: No, score=-1.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============8821950384443971097==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="5RDbcy+jUUw="; charset=UTF-8

--5RDbcy+jUUw=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: R=C4=83zvan Cojocaru=2E

Gert Doering=
 has posted comments on this change by Gert Doering=2E ( https://gerrit=2Eo=
penvpn=2Enet/c/openvpn/+/2396?usp=3Demail )

Change subject: Backport extra=
_certs_file bugfix + MS bool workaround to 2=2E6
=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 1:

(1 comment)

Patchset:=


PS1: 
backported your nice 2=2E7/master fixes to 2=2E6, so GHA can be all=
 green again=2E  GHA tested, not BB tested yet=2E



-- 
To view, visit htt=
ps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2396?usp=3Demail
To unsubscribe, or=
 for help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/settin=
gs?usp=3Demail

Gerrit-MessageType: comment
Gerrit-Project: openvpn
Gerrit-=
Branch: release/2=2E6
Gerrit-Change-Id: I565d5c69e4082c8fb678597313708349a0=
abb7f6
Gerrit-Change-Number: 2396
Gerrit-PatchSet: 1
Gerrit-Owner: Gert Doe=
ring <gert@greenie=2Emuc=2Ede>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razva=
nc@mailbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourcefor=
ge=2Enet>
Gerrit-Attention: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Ge=
rrit-Comment-Date: Wed, 02 Dec 2026 18:15:30 +0000
Gerrit-HasComments: Yes
=
Gerrit-Has-Labels: No

--5RDbcy+jUUw=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: R=C4=83zvan Cojocaru=2E </p>
<p>Gert Doering has post=
ed comments on this change by Gert Doering=2E</p><p><a href=3D"https://gerr=
it=2Eopenvpn=2Enet/c/openvpn/+/2396?usp=3Demail">View Change</a></p><p>1 co=
mment:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D"margin: =
0; padding: 0;"><p>Patchset:</p><ul style=3D"list-style: none; padding: 0;"=
><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4=
px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2396?tab=3Dcomme=
nts&amp;usp=3Demail">Patch Set #1:</a> </p><p class=3D"blocks" style=3D"whi=
te-space: pre-wrap; word-wrap: break-word;">backported your nice 2=2E7/mast=
er fixes to 2=2E6, so GHA can be all green again=2E  GHA tested, not BB tes=
ted yet=2E</p></li></ul></li></ul><p>To view, visit <a href=3D"https://gerr=
it=2Eopenvpn=2Enet/c/openvpn/+/2396?usp=3Demail">change 2396</a>=2E To unsu=
bscribe, or for help writing mail filters, visit <a href=3D"https://gerrit=
=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope it=
emtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"acti=
on" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=
=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2396?usp=3Demail"/><meta ite=
mprop=3D"name" content=3D"View Change"/></div></div>

<div style=3D"display=
:none"> Gerrit-MessageType: comment </div>
<div style=3D"display:none"> Ger=
rit-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: rel=
ease/2=2E6 </div>
<div style=3D"display:none"> Gerrit-Change-Id: I565d5c69e=
4082c8fb678597313708349a0abb7f6 </div>
<div style=3D"display:none"> Gerrit-=
Change-Number: 2396 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 1 =
</div>
<div style=3D"display:none"> Gerrit-Owner: Gert Doering &lt;gert@gre=
enie=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: R=
=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"disp=
lay:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=
=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: R=C4=83zva=
n Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"=
> Gerrit-Comment-Date: Wed, 02 Dec 2026 18:15:30 +0000 </div>
<div style=3D=
"display:none"> Gerrit-HasComments: Yes </div>
<div style=3D"display:none">=
 Gerrit-Has-Labels: No </div>

</body></html>
--5RDbcy+jUUw=--


--===============8821950384443971097==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============8821950384443971097==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============8821950384443971097==--

