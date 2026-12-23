Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 691D8606A31A
	for <openvpn-devel@archiver.kernel.org>; Wed, 23 Dec 2026 01:40:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=MRYmVZcU;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=h9iWLMA/;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=ii2YhqxX;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=S6HuZ+KL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=p1E5lyyn50SsJhH5G6ZnLSbituwLsipLOfGYlfNQzfk=; b=MRYmVZcUTDI/07Wh00Ni9cK3EB
	EKqSXTbPL/gbCH2kaEwqHkVvvrk/kpcKpRbA6oR8vjbpVlGyf5f39Y9JLaR1EVWzXes+ENVGL9FcM
	vhvQFzOfWA5r6jTL1K+EW8iN8gJfggCxuqsUeXyB0YgORv5acDFw3aBsWwFy0cxvY53Y=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xgBLB-000000002OU-2ydF;
	Wed, 23 Dec 2026 01:40:29 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xgBLA-000000002ON-0Zo2
 for openvpn-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 01:40:28 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=afv0K7XjoBUF4jE7cqL26F73yNaWu9R4PtfxsMDAQdw=; b=h9iWLMA/nJN1yjVsLX41QQP0cF
 TnZb1lKSsM7qHWh6RHi5MbVY+wwSXmf/c0C1EGl5A9fkJfWoyNnq8vWDoQ9gxvjNHoejydGzU+R+G
 f4Ul+fOkuF4VurCE3wVJB4CjsMND0mlbASStilKglQ4bSyqBPIt4yn/Rr4IPRnruOi2c=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=afv0K7XjoBUF4jE7cqL26F73yNaWu9R4PtfxsMDAQdw=; b=ii2YhqxXrowKO7LR/i+ip8FSOQ
 NDvIzXJXmkLt8yWkdQJ/yR3+QIQysmNtC1L/RpjKeoPZAJXqgD3qhv1wuUu9yxQfykLpvawpjvFt/
 4lD5k8e99CWGxzJ+hHbhDjKBPPPJ1Sxqu4OjrmqQFXNerMqVJtg7aC0MrnngOkYhJ+dY=;
Received: from mail-wr1-f44.google.com ([209.85.221.44])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xgBL9-000000004BV-1icH for openvpn-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 01:40:28 +0000
Received: by mail-wr1-f44.google.com with SMTP id
 ffacd0b85a97d-4f10ba7c9beso834476f8f.0
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 22 Dec 2026 17:40:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797990021; x=1798594821; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=afv0K7XjoBUF4jE7cqL26F73yNaWu9R4PtfxsMDAQdw=;
 b=S6HuZ+KL8//1DcLMAepsqaYBwwap7aRIgY98PaT7f/+NWvhewRlyhl4aUoJeJwWZb+
 Tz+ErtE+uOUzAZpRnJrTmmMkGJ5wZQBECNY34mD244pSGSqfIvlrBaRMrKjDfSjgxrQt
 7frKrKvJ8N+Yqxixgch2Wi2zmCYe2lM1AVsf74QOpEmVbxcF3LvAg8AcnGEUazoRpOCo
 cs5cdKVa3zX0TF2b8fNDj2Vfw48gf7HpOF0Mx0y0zwoSuPlbc1bqfA4sZOk382WaHeyL
 CdDE203nui5Sr3X36VRhfVEQJfDmgTrokACZ2j6x+wtMvjXlYIX7YhbtYhR8SJBXwdXf
 mFCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797990021; x=1798594821;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=afv0K7XjoBUF4jE7cqL26F73yNaWu9R4PtfxsMDAQdw=;
 b=prO5HxjCut7hQ7l0qbAmJ/PNhfr5sdj70i8FFXGuQYskEqhhZea/2BRRDvDKW7X22s
 SEOSeYT++P4o4zwDblD6FpFxDvP0K4r4hpw7Dqi21quAXg/f27Kd/8nXjCUgByB4kEnQ
 E85XQJkZJTpod4c0Q0u6WyEkAXlhPkyHAkPwWSDHpDXD1sSbTdfxMu7k9wMWlARTg+zo
 VQKwwASnOZxE1nAhQlG2o/LmRh22sAydv3ZdhJXSHZzWMzwR/O1lPMS9/wK3WfFrJOpA
 nZxJo6cZziulNwk4Ni/IJhrSucrzMvXOLcIBdw53skoSwc6WaMQOz3U0l7UR95Sss3do
 IAPg==
X-Forwarded-Encrypted: i=1;
 AL+hErFmkovVDC/xDd55OvpKy2P55QKoWV2cb9IA3rzVleLi6z8AdDmJDvdYZ4PwF9ZTurd8LD+GPrqARVNZGn3K@lists.sourceforge.net
X-Gm-Message-State: AB4q+uEyWoP9LuPsHhVJmDw3WBMlwUoyCrY/gaLzUpAHeLNP6flw5qYw
 xroLmr28fPTcRNFEJVqkb/CGxHZTMG1vJmnAdi6qVJ+khpT6cKIG2jE3K+O9WgmLZilZP4uyk43
 tq/ZPwk7haemovha0g2JAZjEX1EFl3nsrY6nMhXXBR8FKNskJ+yl1F0JbdrtRD7ngO7PQY4NU37
 nx4Sk62g==
X-Gm-Gg: AZFdTZfEcbyk/y2LDLRTRXstGTjDTuU/41V/Y7lCwgRJXI/nMRnp8TwRpf/D3r5v6v3
 58bPJAbyCRbPI1BEPCQG9pakzPfxugTVLjHQSuJX3aus8jvynbNIsUXeSKM3eKVAtie3HbIEfzV
 xT0+qcnerVx9hgh/d0ZUrmZC/Nb4cvNl44fDIWwgeOTFsN5x9njXk/S/f0kUS7lwz1DRr4f+AMy
 iwEHyh4Su0JYN7NN4fT5nBLNxKOCsr/My+taU14QXqc8JOauRV90WVXs6AiPX2apeqdaGZphfbx
 YvhWS0rMjnHJTTZi13WeNPgwMMvf5++rGBSgd18PL0pARP7KvdUZhamyThU37GuYosHEpddhBVJ
 ATUaCFkDSr/hjqMMl9f6djqtp1kt/uxptL1pZp51S5g+pTQrokaXu+Cii85+JWCHn2dgTQWYEiY
 uX6CyVyabDXZ0f2UdT/RqRBNxctc+T8bfcy4WvIIGxyszLT2Zvx38SDWUu96t+DtTcigwrO607c
 rjfgSJg1tOCm7rZ8n7E4Bjnu2OuiygXlqpE8mR7kdSnyS7QjeKQytq9OWyVgmhU9tZWV3rnRiYO
 xNVpMmlMpAmQZvDsjgqQV29i//DGlhiky8fiSZMLD7rhW9+qlRe+3ysJ/RLeGy4NUj+2T0uAFFT
 +fVj+eDl29LBea1vbfpTqLbRKhlngpoyJOUR3VEN1x0omj1Bo4WWjnY69HRgkzwtvOKibmaW8Z6
 /00YNdfpzKvDCFBoQDztVMPmv2abAVCky7SMUS0g==
X-Received: by 2002:a05:600c:83c8:b0:4bd:c650:f6c4 with SMTP id
 5b1f17b1804b1-4bdcf8c6e6bmr67290265e9.14.1797990020777; 
 Tue, 22 Dec 2026 17:40:20 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae2e93f2sm334072145e9.5.2026.12.22.17.40.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 17:40:20 -0800 (PST)
X-Google-Original-From: "Hansaem Wi (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 23 Dec 2026 01:40:19 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: Ief6cb27f745adf127847bc1966732b702ba267e3
X-Gerrit-Change-Number: 2449
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2449?usp=email>
X-Gerrit-Commit: 9484b0b208450f2a793900452b8a020dc123076f
X-Gerrit-Comment-Date: Wed, 23 Dec 2026 01:40:19 +0000
In-Reply-To: <gerrit.1797643613000.Ief6cb27f745adf127847bc1966732b702ba267e3@gerrit.openvpn.net>
References: <gerrit.1797643613000.Ief6cb27f745adf127847bc1966732b702ba267e3@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3NjQzNjEzMDAwLkllZjZjYjI3Zjc0NWFkZjEyNzg0N2JjMTk2NjczMmI3MDJiYTI2N2UzQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <d798cd0c2876a589b074a77572ac9982c25afa58-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.0 (+)
X-Headers-End: 1xgBL9-000000004BV-1icH
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: env_set: Clear the
 temporary copies of an env value
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Hansaem Wi \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: hansaemw@gmail.com, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net, gert@greenie.muc.de
Cc: "Hansaem Wi \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============2677773715851106781=="
X-Spam-Status: No, score=-3.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2677773715851106781==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="xCGSQfVaw+U="; charset=UTF-8

--xCGSQfVaw+U=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Gert Doering, R=C4=83zv=
an Cojocaru=2E

Hansaem Wi has posted comments on this change by Hansaem Wi=
=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2449?usp=3Demail )

Change=
 subject: env_set: Clear the temporary copies of an env value
=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 3:

(1 comment=
)

Patch Set 3: rebased onto 2461 and back to string_mod_const()=2E str and=
 val_tmp stay non-const, so the clearing needs no casts=2E Builds without w=
arnings with gcc and clang (--enable-werror), unit tests pass=2E A server w=
ith --auth-user-pass-verify via-env still leaves no freed block holding the=
 password, as with PS2=2E

File src/openvpn/env_set=2Ec:

https://gerrit=2E=
openvpn=2Enet/c/openvpn/+/2449/comment/0b7cbc49_49661b5f?usp=3Demail :
PS3,=
 Line 382:         secure_memzero(val_tmp, strlen(val_tmp));
Done in PS3=2E=




-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2449?usp=
=3Demail
To unsubscribe, or for help writing mail filters, visit https://ge=
rrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Gerr=
it-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Ief6cb27f745adf=
127847bc1966732b702ba267e3
Gerrit-Change-Number: 2449
Gerrit-PatchSet: 3
Ge=
rrit-Owner: Hansaem Wi <hansaemw@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwabe=
 <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Gert Doering <gert@greenie=
=2Emuc=2Ede>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
=
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-A=
ttention: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Attention: Ar=
ne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Attention: Gert Doering <ger=
t@greenie=2Emuc=2Ede>
Gerrit-Comment-Date: Wed, 23 Dec 2026 01:40:19 +0000
=
Gerrit-HasComments: Yes
Gerrit-Has-Labels: No

--xCGSQfVaw+U=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Gert Doering, R=C4=83zvan Cojocaru=2E <=
/p>
<p>Hansaem Wi has posted comments on this change by Hansaem Wi=2E</p><p=
 class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">P=
atch Set 3: rebased onto 2461 and back to string_mod_const()=2E str and val=
_tmp stay non-const, so the clearing needs no casts=2E Builds without warni=
ngs with gcc and clang (--enable-werror), unit tests pass=2E A server with =
--auth-user-pass-verify via-env still leaves no freed block holding the pas=
sword, as with PS2=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/ope=
nvpn/+/2449?usp=3Demail">View Change</a></p><p>1 comment:</p><ul style=3D"l=
ist-style: none; padding: 0;"><li style=3D"margin: 0; padding: 0;"><p>File =
src/openvpn/env_set=2Ec:</p><ul style=3D"list-style: none; padding: 0;"><li=
 style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"=
><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2449/comment/0b7cbc4=
9_49661b5f?usp=3Demail">Patch Set #3, Line 382:</a> <code style=3D"font-fam=
ily:monospace,monospace">        secure_memzero(val_tmp, strlen(val_tmp));<=
/code></p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: br=
eak-word;">Done in PS3=2E</p></li></ul></li></ul><p>To view, visit <a href=
=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2449?usp=3Demail">change 244=
9</a>=2E To unsubscribe, or for help writing mail filters, visit <a href=3D=
"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><d=
iv itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope i=
temprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itempr=
op=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2449?usp=3Dem=
ail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<div s=
tyle=3D"display:none"> Gerrit-MessageType: comment </div>
<div style=3D"dis=
play:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Ger=
rit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: Ie=
f6cb27f745adf127847bc1966732b702ba267e3 </div>
<div style=3D"display:none">=
 Gerrit-Change-Number: 2449 </div>
<div style=3D"display:none"> Gerrit-Patc=
hSet: 3 </div>
<div style=3D"display:none"> Gerrit-Owner: Hansaem Wi &lt;ha=
nsaemw@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer:=
 Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"displ=
ay:none"> Gerrit-Reviewer: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </d=
iv>
<div style=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt;=
razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: op=
envpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div sty=
le=3D"display:none"> Gerrit-Attention: R=C4=83zvan Cojocaru &lt;razvanc@mai=
lbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne S=
chwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none=
"> Gerrit-Attention: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<d=
iv style=3D"display:none"> Gerrit-Comment-Date: Wed, 23 Dec 2026 01:40:19 +=
0000 </div>
<div style=3D"display:none"> Gerrit-HasComments: Yes </div>
<di=
v style=3D"display:none"> Gerrit-Has-Labels: No </div>

</body></html>
--xCGSQfVaw+U=--


--===============2677773715851106781==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============2677773715851106781==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============2677773715851106781==--

