Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0A3C606A31A
	for <openvpn-devel@archiver.kernel.org>; Sun, 27 Dec 2026 20:21:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=GJZC6Ws2;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=HVOhScoN;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=TUF8TG6i;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=XPxt+KDg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=wBGCgCS1+ceJt/GQILmvPkoI3gyrGHmx+b/QipBZ/3Q=; b=GJZC6Ws2/oWTEkrL4SdtVodnyM
	eSka0HIvF2j5GKfUiQ/uEkF8+jXhjA6lvAvDzkJ36aom4F3zJoKwOnTvx5NRsBRRCFb71f8XgkKfQ
	DRYnfCF2FwCImXQ5FZb+w3lYoMriAzSXMZ+XF/+LXTg4feySmcsbOfYS0JzSLZdU2A8w=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xhujs-000000003Pi-47Fn;
	Sun, 27 Dec 2026 20:21:08 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xhujr-000000003Pc-1VnO
 for openvpn-devel@lists.sourceforge.net;
 Sun, 27 Dec 2026 20:21:07 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=R3VxZC6Oc0h8H86y29OMhgBPKqSwrejpxNPaaRKFB6A=; b=HVOhScoNXa18ToVIfZtVyFqOFA
 jInnGARRG+eqIutRlCLjWATFwcCbii81nJIlxsQNF46WjC1zCnr6qBhJ6uUwSqu1qYXCd++Clu9Lo
 YhZWnXB7sS8K7IcVZLijylHoOV1QdbDuFl5tTWZXXRiDI9hLUQiIkORuuyD3Y1Aqalz8=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=R3VxZC6Oc0h8H86y29OMhgBPKqSwrejpxNPaaRKFB6A=; b=TUF8TG6ikbCCOSlKA+YJJQjU5q
 P9uKZQXyFE0zJa0XHF9yGjmpIlxVIzv+pFv76OdylIqBE1rpWhuf45q7vcGchhHh+Jlfx0wCRTcCx
 1xFz+2U53TFiVqIvawoh+ag9l44mxbEK4qcQDuSUnT0Qg8tebZbvl8BeLFfPCnJphvQ8=;
Received: from mail-wm1-f42.google.com ([209.85.128.42])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xhujq-000000004DV-36yU for openvpn-devel@lists.sourceforge.net;
 Sun, 27 Dec 2026 20:21:07 +0000
Received: by mail-wm1-f42.google.com with SMTP id
 5b1f17b1804b1-4bdb38d83adso33810645e9.3
 for <openvpn-devel@lists.sourceforge.net>;
 Sun, 27 Dec 2026 12:21:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798402860; x=1799007660; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=R3VxZC6Oc0h8H86y29OMhgBPKqSwrejpxNPaaRKFB6A=;
 b=XPxt+KDgioYhFIqoFYsbKeFJBCpkZttJX3QCfUIRgIz+SqvawkD/YxWPPitwCBoOZD
 rw/6ZmK0oHC0k7U6aRvA3EPPwbmSOv2/RheBFbigIMtzw9yDFK5VABlXB7BnXiYdJ87R
 LH7Kj1oBUesCUijxmi2NKnXQZeNpCINDekGBuXaBK1hHp3m95WZruU6V8COA1HwQL58O
 GNDOxv9wKmBVHnI0ROb4/eb7/KXX/XGQSDZnrb9wQRhUty4er2dfQNtrm0CRAX89qdzE
 UTqS7bB4rYFzDrspcV/K5IS1MEbfvSN9bbMhCNbmPJuyK/uodcOKVMUmMiBxsTstD4lT
 KH4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798402860; x=1799007660;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=R3VxZC6Oc0h8H86y29OMhgBPKqSwrejpxNPaaRKFB6A=;
 b=b4WykFHYZVYTS0XognzU4wVtE2VUuB83nV7eEAvJpknSKW95xqne9bOpV+TXtla0pb
 tvt5defvuxbgoO/UpR0CjMMmSgb3Frb8Bpdon04BZEvewmSaMudfqvyD5dYkDXQE8zu+
 9U7/lRs0mOWamFPkbE8WP/Zq24y2cuc9J3xbPDQXPVWiUiJZVD4esJfZF8qR6HXT+KtN
 DbJb041iBlypwzOgrKJwSrBjJA39i9Y5L4eN9F3cxbZQV+z6uFRkDm2YrKgSBUndxFhC
 hb5a0s298KZ63UGuahU57jzX2BKZclT2UT3T6g0SLa0rw3J7xJfMmv1AcRPufJmkW5c3
 wMcw==
X-Forwarded-Encrypted: i=1;
 AL+hErHZvQL61P0XpHoEtyHgP1F5xJ+etsUcpt+ppT6orbvBeN+nw3UmF9FLXAGKu+5RWUfCv67RKuWxXRBV18bV@lists.sourceforge.net
X-Gm-Message-State: AB4q+uExM0v22Ori2q66j1ZbLqWrHtK+prUu3C5GmFTuTSk9F+64/hu5
 OaQP+i20RW01WMwQkCWuHgBtxTvpT9bz0upgOlGfsKz/YN5MGkJ5z83oTonxYdbTcd/SsKWIHK6
 tLkPzT8KzWw8S8/VtC6xdNbAb55Vx2dV2EhluXtNmYhhfoxzs5yfhZ0xbqVZ78t4fMDSH
X-Gm-Gg: AZFdTZcKaP8rbALx5QNpsvT2epbanj44W3ZG8lQbYbqwJJhtf7Bc2AWRPQTb0mgAc52
 RX+Hjh4g+t3CbO+Nzgy8Ozr7EP+PWV6+8O2jgpUigtbRUz12NfhlJ7GRdrow02Ed0DiiWqpqJAA
 wGch/ukxHIJG+X169Q0XrgSB8ezoUhbBLUQr2fyzbIs/JwTalHjfG7HSrYoslAnJY41BfvfiJ+M
 7KUEoTH05HLrx9wJPZl7RsR0sgj4/7Y5dAyeStobmpBD+C33Y5P1JtMLXNNWmFcWqHfcw4BGhBM
 hZKG7ujnGOsiweYNj0QDIqtYyQ6+K+RbAlARo+DB8mWVwlBtZZJYg9oq+CHTwD4JWDST9ZMaDJi
 AUu3bVujkL9PbMG6IOgd5seR47SQJUYWSU+sBi5j6GCG/V7imR5hjOlrn/4AVtwaodtwHhKC6Pj
 RFe0eD2a+JzpNcl/1Phcd1vilJW4XFA81FX1IhXg3XHxuPLPpT5oZvAQvo58CJrdfog9rXuQy53
 uCqEivEvx7nEup62mZwIDVim6ucjVMdYXTZPQ3MjbBlSVDd08pjHFAOwVmjUXd5LTvVHfKnnkg8
 ypGg4kgxfLGtAkZtYmHLtbPUq4Q2BXRPjaB46R46VZ2demichaZGOb/sK7qCs6gqGyo/oK7n6BT
 f1+NsG3kFWwjxoqSCrSJEi5jpqOgOQjL/LvkfUSZY7zRIomoH9oHi2JtFiJrlVSwurWyFCnROz/
 E/qMUZsB5iDo24lRbn/O64d/uICXR7lxgsJZEz9w==
X-Received: by 2002:a05:600c:3492:b0:4a2:677:ad8e with SMTP id
 5b1f17b1804b1-4bdcf8e56famr298596595e9.34.1798402860028; 
 Sun, 27 Dec 2026 12:21:00 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f135d086desm33930008f8f.32.2026.12.27.12.20.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 27 Dec 2026 12:20:59 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sun, 27 Dec 2026 20:20:59 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I4b07dbc6ad1f29021e1be4766500f4d291bbadc6
X-Gerrit-Change-Number: 2471
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2471?usp=email>
X-Gerrit-Commit: a0d677dbcb51e838fc538f3a50cd5cd449de2be7
X-Gerrit-Comment-Date: Sun, 27 Dec 2026 20:20:59 +0000
In-Reply-To: <gerrit.1798032905000.I4b07dbc6ad1f29021e1be4766500f4d291bbadc6@gerrit.openvpn.net>
References: <gerrit.1798032905000.I4b07dbc6ad1f29021e1be4766500f4d291bbadc6@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4MDMyOTA1MDAwLkk0YjA3ZGJjNmFkMWYyOTAyMWUxYmU0NzY2NTAwZjRkMjkxYmJhZGM2QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <4d5ecb334af157cd359c8072a58ce40074ecc5af-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xhujq-000000004DV-36yU
Subject: [Openvpn-devel] [M] Change in openvpn[release/2.7]: Free address
 lists by DNS cache ownership, not --preresolve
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
Reply-To: gert@greenie.muc.de, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============7649090468012323089=="
X-Spam-Status: No, score=-4.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7649090468012323089==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="bToB40mRboU="; charset=UTF-8

--bToB40mRboU=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, R=C4=83zvan Cojocaru=2E=


Gert Doering has posted comments on this change by R=C4=83zvan Cojocaru=
=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2471?usp=3Demail )

Change=
 subject: Free address lists by DNS cache ownership, not --preresolve
=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 1: Co=
de-Review+2


-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+=
/2471?usp=3Demail
To unsubscribe, or for help writing mail filters, visit h=
ttps://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: com=
ment
Gerrit-Project: openvpn
Gerrit-Branch: release/2=2E7
Gerrit-Change-Id:=
 I4b07dbc6ad1f29021e1be4766500f4d291bbadc6
Gerrit-Change-Number: 2471
Gerri=
t-PatchSet: 1
Gerrit-Owner: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Ge=
rrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: G=
ert Doering <gert@greenie=2Emuc=2Ede>
Gerrit-CC: openvpn-devel <openvpn-dev=
el@lists=2Esourceforge=2Enet>
Gerrit-Attention: R=C4=83zvan Cojocaru <razva=
nc@mailbox=2Eorg>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eor=
g>
Gerrit-Comment-Date: Sun, 27 Dec 2026 20:20:59 +0000
Gerrit-HasComments:=
 No
Gerrit-Has-Labels: Yes

--bToB40mRboU=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, R=C4=83zvan Cojocaru=2E </p>
<p>Gert Do=
ering has posted comments on this change by R=C4=83zvan Cojocaru=2E</p><p>P=
atch set 1:<span style=3D"border-radius: 3px; display: inline-block; margin=
: 0 2px; padding: 4px;background-color: #d4ffd4;">Code-Review +2</span></p>=
<p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2471?usp=3Demail">=
View Change</a></p><ul style=3D"list-style: none; padding: 0;"></ul><p>To v=
iew, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2471?usp=
=3Demail">change 2471</a>=2E To unsubscribe, or for help writing mail filte=
rs, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">s=
ettings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessa=
ge"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/View=
Action"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/ope=
nvpn/+/2471?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/>=
</div></div>

<div style=3D"display:none"> Gerrit-MessageType: comment </di=
v>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=
=3D"display:none"> Gerrit-Branch: release/2=2E7 </div>
<div style=3D"displa=
y:none"> Gerrit-Change-Id: I4b07dbc6ad1f29021e1be4766500f4d291bbadc6 </div>=

<div style=3D"display:none"> Gerrit-Change-Number: 2471 </div>
<div style=
=3D"display:none"> Gerrit-PatchSet: 1 </div>
<div style=3D"display:none"> G=
errit-Owner: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div=
 style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc=
2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Gert Do=
ering &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"> G=
errit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </d=
iv>
<div style=3D"display:none"> Gerrit-Attention: R=C4=83zvan Cojocaru &lt=
;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Atten=
tion: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"=
display:none"> Gerrit-Comment-Date: Sun, 27 Dec 2026 20:20:59 +0000 </div>
=
<div style=3D"display:none"> Gerrit-HasComments: No </div>
<div style=3D"di=
splay:none"> Gerrit-Has-Labels: Yes </div>

</body></html>
--bToB40mRboU=--


--===============7649090468012323089==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============7649090468012323089==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============7649090468012323089==--

