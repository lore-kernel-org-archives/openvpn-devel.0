Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72C89606A31F
	for <openvpn-devel@archiver.kernel.org>; Tue, 15 Dec 2026 20:32:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=iqQSxfp/;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=mrmpgtvh;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=HmR9xS6+;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=AKOOutal
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=vx/ONansjdMkHSQMs8K94HouxPMmgX03f7hfjg60wQw=; b=iqQSxfp/PtrMsRU2OCQ6jSnujQ
	yjk3eMz1WS2LXz5MuizoswnfnozQCKyp0SllSd+6JOibCFn2IOAh8JbWe/hs8iCy0Hm/FF6Tz4Vut
	uL+cjEQ7q9WR3z6Vsb8l9Z8tWxDFKA7uLm3bsffSQC5xn/fAnjotI+4B9WX1VbKO5wLg=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xdZCc-000000005uu-2SSS;
	Tue, 15 Dec 2026 20:32:50 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xdZCb-000000005un-1dB6
 for openvpn-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 20:32:49 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=0Nrns+j4s38AXOcRLXEeBgZshbljOpPN9ZAFB3Joj9Y=; b=mrmpgtvh9ggkHPyzQp2gIN23XQ
 5Ni+qHoWLWrDCxn0mMwNpzWoJU6SXwEzEZZ9GyL2L9m85pJoRLAAuR38KhJ8EmbgGlDgG0r9Pz9uu
 0imzppMkKsVxIA4M2DbETz90nMNXzpOWvXUr02PtMFNQOGcpMOlnxDuO2rXBuiyTvpLA=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=0Nrns+j4s38AXOcRLXEeBgZshbljOpPN9ZAFB3Joj9Y=; b=HmR9xS6+MbZA18XvmgabDuaTPB
 znEPicRiREswohOpvKPRp3F3Odp95UtVuW+aRWs5yEHyH3EN4tL0P4BEafbvmt6P8GHgVWTf/EYA4
 LqTBWzYSdN0JNGOYNJtf2kkF0EiSckQc3r98tCTuPTsEAWQe0Ev/t6igJJhGNwSC+dwk=;
Received: from mail-wr1-f42.google.com ([209.85.221.42])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xdZCa-000000006Uy-144H for openvpn-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 20:32:49 +0000
Received: by mail-wr1-f42.google.com with SMTP id
 ffacd0b85a97d-491971ac844so961751f8f.2
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 15 Dec 2026 12:32:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797366762; x=1797971562; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=0Nrns+j4s38AXOcRLXEeBgZshbljOpPN9ZAFB3Joj9Y=;
 b=AKOOutalX4pfV2p6al/0aFjfGDPT60jSTfS6kYuzLaxZwMPOJRDZ+O1OZoQT+Lr09J
 qbTuN20Rpu8zQ18J6HSrJOPXWMKkpDCoYGI0b0GoCNqjvYDLII+08GO8t5/UY1jm3Ufa
 G5vkh0KtFdlvOcgnum0G4Ww1DUWE3uQTQYQV6FHH28wbME+cU3YzE1dKo4EKkVT97723
 efS0R5AZLM4nRR1ZEWUrF+0lGRu1glHObdm0ABuLpKH8wGVNCOTs9Cq1qTBLXDl8zz1F
 g7YNr1WGVQLLgpZEHNnRAxoHt7bmdaQqRhkbZkcJukbMMbhwU/Ojd8Jb+tTTMBayo/tR
 Cn0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797366762; x=1797971562;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=0Nrns+j4s38AXOcRLXEeBgZshbljOpPN9ZAFB3Joj9Y=;
 b=D3IkvVhUAIcrWZs8ECVV6q68XVNvnciGb073GDe+Bt5f2aciy6JL/dhjn+AsRiS1aX
 6FUUdC5mIDe1CM6BkLnNVcXuoji3MSr+WwXfEwos/q2iufO7VNgwIyyGRg60dekZVURg
 wAR028VLaFg3u9c8BYQBlAQ37/5dv/swjs+LlGODlKsKXPsfIoI1WGRznBylWiBAoLnp
 dPOpxYiJuQVw5pnwkN9uc5I7stCVNdEE81oH3VSk0AqL9ZfR2t56/iOYQjw2vuGllAkI
 lloaSDZ+zGYWFQe0WitR311jCxfoqUSWeFc8mIODXeEih//yin1kRhpFy+aKiCxZRKau
 Pd5w==
X-Forwarded-Encrypted: i=1;
 AL+hErEwD3XwdzfKhZYjCa3UQ8ARIMnj2jAABsjeXba4Q3fGoVZ40g2jB54wj17TSY04iYc1cQJgwcQcV7VxUMe7@lists.sourceforge.net
X-Gm-Message-State: AB4q+uEFPW4qXkt6yrJFOq5xyJ4BKnW+9Pvrz8IELPryQIYLnIcQAWSp
 ltYBzdtOQ49vsTHKASTqPqdl1B0jejzlb/rt/QeZU3UFSzYlPk/N+QmnFV6TXI/SC5OlCixO9JH
 9aKmcaenz0YKIhUn5V4UJb17tgXvT/Q9kPZLbutzPI8qvMYhhoyBEnjuq2CxnEzR5T57K
X-Gm-Gg: AZFdTZe/K3Wj2GH9+RCABpDj7GmjWvXCbVUqFC6vE2gXZ57rpJ/jKaOmtbSlemRewZ3
 XUoyLxUq5oXKRMXBBSYsr3LdNnZ6m2J+qCVGnY5+5l3vPSm/8xVQwMYJtQrIL+EArOoyXvMywLP
 t60Swwo62WD8anSg+zv04cWvl323ufA/wjDHIT3Vx0qxAPh8yzAWt+/i+mCxt5TUPzxiFsRwzys
 9Xe2z6aIlvJmVTmo7qZ2nH/yVJlm5GG90UQDa4Bu/AMx8W7OQxOlH4XF8DwrdWuh9fbTn38NbLB
 RpmhAKk4Q4wCw/8noAcKAMzpiKffYaiqeoc3W827+7ymAnHRU4ZJfbb/SLti9ByaiMN5kHiRaYo
 KrBoo/G5/riOj+CZMe5mkpS34kFNAnMbw+NIRRt/K59yuV627bj4C2m5C0DnRuoVTiD4iT/3EaT
 ANC9+mRisabW2FX7uOtHDoc6QmLG7C5Sz1GS9huny0sCC5H7BIMcTyI+N8jc/qcxpRzORgxfK4l
 fd4f5lDfiPc9xxrwV29hUSjxdFuVScM5gl2b9H5alr0PfGeDpuNtPnUet21L80xOHXpoAyrvYfs
 q6n14HUuG63FMxOh6hokZXdzQMbs9l4TaaxchVUjHRnnUO3f64m2oBlMoKfAfTQ38nNav6Yq7HI
 jX4Gm3MROM1ZnaeXbuuOGSIMCb9FfkqJOgUF3qecnfepheHWICq7VbpS8z+bZlGXJNNYEg7h+vo
 Z3AVevVEXSuZ0XT6ug5vB0we2Pff+xeDS4C36qG5k=
X-Received: by 2002:a05:6000:1868:b0:4bc:ae6f:3b64 with SMTP id
 ffacd0b85a97d-4ea7ecd25b4mr39328f8f.13.1797366761381; 
 Tue, 15 Dec 2026 12:32:41 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5b89e530sm719814f8f.10.2026.12.15.12.32.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 12:32:41 -0800 (PST)
X-Google-Original-From: "Max Fillinger (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 15 Dec 2026 20:32:40 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: Ia780b2e1d33d72fe2ff38bca6561198d29c8f53d
X-Gerrit-Change-Number: 2416
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2416?usp=email>
X-Gerrit-Commit: 9c8b3afe3f37cb9f7195218033346dd0c65c1eb5
X-Gerrit-Comment-Date: Tue, 15 Dec 2026 20:32:40 +0000
In-Reply-To: <gerrit.1796856616000.Ia780b2e1d33d72fe2ff38bca6561198d29c8f53d@gerrit.openvpn.net>
References: <gerrit.1796856616000.Ia780b2e1d33d72fe2ff38bca6561198d29c8f53d@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2ODU2NjE2MDAwLklhNzgwYjJlMWQzM2Q3MmZlMmZmMzhiY2E2NTYxMTk4ZDI5YzhmNTNkQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <174011d5e522e8786f9fa0127cb5f353c46bbe58-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.0 (+)
X-Headers-End: 1xdZCa-000000006Uy-144H
Subject: [Openvpn-devel] [S] Change in openvpn[master]: Check that
 remote-cert-ku is parsed correctly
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
 openvpn-devel@lists.sourceforge.net, frank@lichtenheld.com
Cc: "Max Fillinger \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============2228527404857720459=="
X-Spam-Status: No, score=-3.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2228527404857720459==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="b/UKEhTSlSA="; charset=UTF-8

--b/UKEhTSlSA=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Frank Lichtenheld, R=C4=
=83zvan Cojocaru=2E

Max Fillinger has posted comments on this change by Ma=
x Fillinger=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2416?usp=3Demai=
l )

Change subject: Check that remote-cert-ku is parsed correctly
=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 3:

(7 c=
omments)

Patchset:

PS1: 
> Does this address https://github=2E [=E2=80=A6=
]
Done


Commit Message:

https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2416/c=
omment/c97da149_4c82701d?usp=3Demail :
PS1, Line 11: remote certificates wi=
th any (or no) key usage bits=2E Check the sscnaf
> Typo: "sscanf"=2E
I rep=
laced it with strtoul, so I rephrased the commit message=2E Maybe I made ne=
w and exciting typos!


File src/openvpn/options=2Ec:

https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2416/comment/2627ec94_f6413141?usp=3Demail :
PS1, Li=
ne 7401:             int ret =3D sscanf(p[j], "%x", &(options->remote_cert_=
ku[j - 1]));
> Your confusion it completely justified, I've not been suffic=
iently clear, sorry=2E [=E2=80=A6]
Since OpenSSL doesn't support it, it see=
ms best to me to not allow it in remote-cert-ku=2E A "decipher only" flag d=
oesn't seem to make much sense for an authentication certificate=2E


https=
://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2416/comment/d6520f3a_fa899a33?usp=3D=
email :
PS1, Line 7402:             /* ret is the number of succesfully par=
sed values, so it should be
> Typo: "successfully"=2E
I removed the comment=
 because I replaced sscanf=2E


https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/=
2416/comment/4f20b75a_c5a088ea?usp=3Demail :
PS1, Line 7404:             if=
 (ret !=3D 1 || options->remote_cert_ku[j - 1] > 255)
> I thought this was =
OK because the remote-cert-ku is a minimum=2E [=E2=80=A6]
I added an error =
if the remote-cert-ku is 0=2E If the user wants there to be a KU extension =
but doesn't care about the value, they can use "--remote-cert-ku" without s=
pecifying any values=2E


https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2416/c=
omment/aa72fad0_87f1bc2f?usp=3Demail :
PS1, Line 7404:             if (ret =
!=3D 1 || options->remote_cert_ku[j - 1] > 255)
> Would it make sense to re=
place the `> 255` check (which is not documented) with `(options->remote_ce=
 [=E2=80=A6]
Where is OPENVPN_KU_MASK defined? I can't find it=2E


https:/=
/gerrit=2Eopenvpn=2Enet/c/openvpn/+/2416/comment/f1c654c3_c32c1a02?usp=3Dem=
ail :
PS1, Line 7406:                 msg(M_FATAL, "Invalid remote-cert-ku:=
 \"%s\"", p[j]);
> Nit: the rest of the function appears to use the `msg(ms=
glevel, =2E=2E=2E); goto err;` idiom=2E
Done



-- 
To view, visit https://=
gerrit=2Eopenvpn=2Enet/c/openvpn/+/2416?usp=3Demail
To unsubscribe, or for =
help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?us=
p=3Demail

Gerrit-MessageType: comment
Gerrit-Project: openvpn
Gerrit-Branc=
h: master
Gerrit-Change-Id: Ia780b2e1d33d72fe2ff38bca6561198d29c8f53d
Gerri=
t-Change-Number: 2416
Gerrit-PatchSet: 3
Gerrit-Owner: Max Fillinger <max@m=
ax-fillinger=2Enet>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eo=
rg>
Gerrit-Reviewer: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Rev=
iewer: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-CC: openvpn-deve=
l <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: R=C4=83zvan C=
ojocaru <razvanc@mailbox=2Eorg>
Gerrit-Attention: Arne Schwabe <arne-openvp=
n@rfc2549=2Eorg>
Gerrit-Attention: Frank Lichtenheld <frank@lichtenheld=2Ec=
om>
Gerrit-Comment-Date: Tue, 15 Dec 2026 20:32:40 +0000
Gerrit-HasComments=
: Yes
Gerrit-Has-Labels: No
Comment-In-Reply-To: Max Fillinger <max@max-fil=
linger=2Enet>
Comment-In-Reply-To: R=C4=83zvan Cojocaru <razvanc@mailbox=2E=
org>
Comment-In-Reply-To: Frank Lichtenheld <frank@lichtenheld=2Ecom>

--b/UKEhTSlSA=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Frank Lichtenheld, R=C4=83zvan Cojocaru=
=2E </p>
<p>Max Fillinger has posted comments on this change by Max Filling=
er=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2416?usp=
=3Demail">View Change</a></p><p>7 comments:</p><ul style=3D"list-style: non=
e; padding: 0;"><li style=3D"margin: 0; padding: 0;"><p>Patchset:</p><ul st=
yle=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; padding: 0 0 =
0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenv=
pn=2Enet/c/openvpn/+/2416?tab=3Dcomments&amp;usp=3Demail">Patch Set #1:</a>=
 </p><p><blockquote style=3D"border-left: 1px solid #aaa; margin: 10px 0; p=
adding: 0 10px;">Does this address https://github=2E [=E2=80=A6]</blockquot=
e></p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-=
word;">Done</p></li></ul></li><li style=3D"margin: 0; padding: 0;"><p>Commi=
t Message:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D"marg=
in: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2416/comment/c97da149_4c82701d?usp=
=3Demail">Patch Set #1, Line 11:</a> <code style=3D"font-family:monospace,m=
onospace">remote certificates with any (or no) key usage bits=2E Check the =
sscnaf</code></p><p><blockquote style=3D"border-left: 1px solid #aaa; margi=
n: 10px 0; padding: 0 10px;">Typo: &quot;sscanf&quot;=2E</blockquote></p><p=
 class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">I=
 replaced it with strtoul, so I rephrased the commit message=2E Maybe I mad=
e new and exciting typos!</p></li></ul></li><li style=3D"margin: 0; padding=
: 0;"><p>File src/openvpn/options=2Ec:</p><ul style=3D"list-style: none; pa=
dding: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin=
-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2416/c=
omment/2627ec94_f6413141?usp=3Demail">Patch Set #1, Line 7401:</a> <code st=
yle=3D"font-family:monospace,monospace">            int ret =3D sscanf(p[j]=
, &quot;%x&quot;, &amp;(options-&gt;remote_cert_ku[j - 1]));</code></p><p><=
blockquote style=3D"border-left: 1px solid #aaa; margin: 10px 0; padding: 0=
 10px;">Your confusion it completely justified, I&#39;ve not been sufficien=
tly clear, sorry=2E [=E2=80=A6]</blockquote></p><p class=3D"blocks" style=
=3D"white-space: pre-wrap; word-wrap: break-word;">Since OpenSSL doesn&#39;=
t support it, it seems best to me to not allow it in remote-cert-ku=2E A &q=
uot;decipher only&quot; flag doesn&#39;t seem to make much sense for an aut=
hentication certificate=2E</p></li><li style=3D"margin: 0; padding: 0 0 0 1=
6px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2416/comment/d6520f3a_fa899a33?usp=3Demail">Patch Set #1=
, Line 7402:</a> <code style=3D"font-family:monospace,monospace">          =
  /* ret is the number of succesfully parsed values, so it should be</code>=
</p><p><blockquote style=3D"border-left: 1px solid #aaa; margin: 10px 0; pa=
dding: 0 10px;">Typo: &quot;successfully&quot;=2E</blockquote></p><p class=
=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">I remov=
ed the comment because I replaced sscanf=2E</p></li><li style=3D"margin: 0;=
 padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://=
gerrit=2Eopenvpn=2Enet/c/openvpn/+/2416/comment/4f20b75a_c5a088ea?usp=3Dema=
il">Patch Set #1, Line 7404:</a> <code style=3D"font-family:monospace,monos=
pace">            if (ret !=3D 1 || options-&gt;remote_cert_ku[j - 1] &gt; =
255)</code></p><p><blockquote style=3D"border-left: 1px solid #aaa; margin:=
 10px 0; padding: 0 10px;">I thought this was OK because the remote-cert-ku=
 is a minimum=2E [=E2=80=A6]</blockquote></p><p class=3D"blocks" style=3D"w=
hite-space: pre-wrap; word-wrap: break-word;">I added an error if the remot=
e-cert-ku is 0=2E If the user wants there to be a KU extension but doesn&#3=
9;t care about the value, they can use &quot;--remote-cert-ku&quot; without=
 specifying any values=2E</p></li><li style=3D"margin: 0; padding: 0 0 0 16=
px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2416/comment/aa72fad0_87f1bc2f?usp=3Demail">Patch Set #1=
, Line 7404:</a> <code style=3D"font-family:monospace,monospace">          =
  if (ret !=3D 1 || options-&gt;remote_cert_ku[j - 1] &gt; 255)</code></p><=
p><blockquote style=3D"border-left: 1px solid #aaa; margin: 10px 0; padding=
: 0 10px;">Would it make sense to replace the `&gt; 255` check (which is no=
t documented) with `(options-&gt;remote_ce [=E2=80=A6]</blockquote></p><p c=
lass=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">Whe=
re is OPENVPN_KU_MASK defined? I can&#39;t find it=2E</p></li><li style=3D"=
margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=
=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2416/comment/f1c654c3_c32c1a=
02?usp=3Demail">Patch Set #1, Line 7406:</a> <code style=3D"font-family:mon=
ospace,monospace">                msg(M_FATAL, &quot;Invalid remote-cert-ku=
: \&quot;%s\&quot;&quot;, p[j]);</code></p><p><blockquote style=3D"border-l=
eft: 1px solid #aaa; margin: 10px 0; padding: 0 10px;">Nit: the rest of the=
 function appears to use the `msg(msglevel, =2E=2E=2E); goto err;` idiom=2E=
</blockquote></p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-w=
rap: break-word;">Done</p></li></ul></li></ul><p>To view, visit <a href=3D"=
https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2416?usp=3Demail">change 2416</a=
>=2E To unsubscribe, or for help writing mail filters, visit <a href=3D"htt=
ps://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div i=
temscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemp=
rop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=
=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2416?usp=3Demai=
l"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<div sty=
le=3D"display:none"> Gerrit-MessageType: comment </div>
<div style=3D"displ=
ay:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Gerri=
t-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: Ia78=
0b2e1d33d72fe2ff38bca6561198d29c8f53d </div>
<div style=3D"display:none"> G=
errit-Change-Number: 2416 </div>
<div style=3D"display:none"> Gerrit-PatchS=
et: 3 </div>
<div style=3D"display:none"> Gerrit-Owner: Max Fillinger &lt;m=
ax@max-fillinger=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Revie=
wer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"d=
isplay:none"> Gerrit-Reviewer: Frank Lichtenheld &lt;frank@lichtenheld=2Eco=
m&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan Cojo=
caru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerr=
it-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>=

<div style=3D"display:none"> Gerrit-Attention: R=C4=83zvan Cojocaru &lt;ra=
zvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Attentio=
n: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"dis=
play:none"> Gerrit-Attention: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom=
&gt; </div>
<div style=3D"display:none"> Gerrit-Comment-Date: Tue, 15 Dec 2=
026 20:32:40 +0000 </div>
<div style=3D"display:none"> Gerrit-HasComments: =
Yes </div>
<div style=3D"display:none"> Gerrit-Has-Labels: No </div>
<div s=
tyle=3D"display:none"> Comment-In-Reply-To: Max Fillinger &lt;max@max-filli=
nger=2Enet&gt; </div>
<div style=3D"display:none"> Comment-In-Reply-To: R=
=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"disp=
lay:none"> Comment-In-Reply-To: Frank Lichtenheld &lt;frank@lichtenheld=2Ec=
om&gt; </div>

</body></html>
--b/UKEhTSlSA=--


--===============2228527404857720459==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============2228527404857720459==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============2228527404857720459==--

