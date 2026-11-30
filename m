Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E4F8606A337
	for <openvpn-devel@archiver.kernel.org>; Mon, 30 Nov 2026 09:28:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=D325shSS;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=G/pCHC1J;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=h2CnQUvZ;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=PGqcKWG4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ldrqhuNqVXJVM3bLAJWFVOPmQhdyvj9T6FUI2iRZU+w=; b=D325shSSDAqecDpfEvWt1LUi0p
	TDidT90o0hUOtzq5FGMh683uiduhdGk7Byoh8uaQS3Lk7bdr/TvfcxBGEDG7wuj+nQ2vDF6Dc3DDY
	Qv8bxh4JDN3CirMaXfGQZNAmjWBWLHxsB7FgE0llzAgEII7Hww7/swPxpF6sKaa0hr5s=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xXxgi-000000004wG-40Gw;
	Mon, 30 Nov 2026 09:28:44 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xXxgh-000000004vz-1z1m
 for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 09:28:43 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=4YmNj7sxPtjb0lnzbRfDAoqklwJOa2Scsag/IhG3DQw=; b=G/pCHC1JKDLCY8YAPLF/P7MgGn
 avn4oxUtC//wAQsbr8LkfnHhlUCneO48nZ/e5p1J9JFDFmySb8AYMIhLWs6q7jYv54OgUjFMWWrTF
 VlksDDJKiT0haNPqlp/setSZDs61wfbxkGvG4vRPAoGngWxbm8qIWbcXyEUqjqp02Uag=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=4YmNj7sxPtjb0lnzbRfDAoqklwJOa2Scsag/IhG3DQw=; b=h2CnQUvZuY/dkbEzqo5iz1pUeo
 ZKZOi8y0iBaiIfFNuyyyvnkDdr8/07XUZIhIB+zYZ9hCPxqeCiz2klsz4hrSPHmzw0lwe+ijuIupd
 ApG9MjTfhqQcnb2YKMvUCBs7AbaBJo0m2MDO/BEvmvwekZx6ukhIGkmbAHfrpHgVAx7I=;
Received: from mail-wm1-f52.google.com ([209.85.128.52])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xXxgg-0000000072o-0H0U for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 09:28:43 +0000
Received: by mail-wm1-f52.google.com with SMTP id
 5b1f17b1804b1-4bb702a7548so92695345e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 30 Nov 2026 01:28:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796030915; x=1796635715; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=4YmNj7sxPtjb0lnzbRfDAoqklwJOa2Scsag/IhG3DQw=;
 b=PGqcKWG4QIGsfTlcg5mkicALYHbsaL/dpgu81eH/MlKvy3xNgGm/FSUVqD9FvPWVWa
 uAr1kHMuetPLW7/9AJVVbJXHPVYazjgPUVbO0dVZw3gSnPiC1LSPmfCYurbIr3v+GNpO
 DCqa1JjoxZ0yLWgT2rDpJlmYr/2vRlkcGrX4h8zBV3ipeIemshTp36Gi9M7tdBQuqN2/
 BVqW9dKpOM5UXgVfQRzBkiHb2viTj+YccKDaq9zZwxhBtGynbCzEbJmUxN81zD7l128q
 uTroa1ij5FhqLkqn5t4lRPKJyuPWNcAopiajqcTLz9jGC9kQdjxMkGAxPsBeaaOBtPvE
 7H5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796030915; x=1796635715;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=4YmNj7sxPtjb0lnzbRfDAoqklwJOa2Scsag/IhG3DQw=;
 b=DOcW9Q2Q6XK3iaG0i7drUsW8EbPdo4OFGO8uWoYGmlSdqM8PMQ2B15M89dOFDrCAb6
 A4MuBLNgcTCknSr2M91b3tqlIz+JTdd9+x7qM5QU0xLYXV4XIYpwmbSPe8QBQRj8ajdg
 Sok6tu8nqCkE7TYvlHBuOytTXFEMHXAmQ9kh0kluh3+bfe+mRct3ox8T74TW51k19iy8
 2XhdPZebUKdVGnXalPQFo21ncx/aqxfAyCNqZFvbLA1cVkgPQq0qPUMTFBlrhEmZSqyy
 rJLNeD4iWSFitLH+tnlh+MKh8LRiZNUQ/CkbAog6A8k7Bbt8d8fwsF/ew3KjUK0WKLjC
 xl8w==
X-Forwarded-Encrypted: i=1;
 AL+hErHgjE3GMR4WNV6DMLRmZY7pyEJyEi80ayqAO7GWF8p1suiCwU08lCVoVEdcKQsp/z3SRNO9ZjRLTmMZBdE9@lists.sourceforge.net
X-Gm-Message-State: APuU4Z+5zS3VEvzwkxBoUJB5n4ZV4V/2B6j32vA77oLjI2vrCnL/bdnn
 OuXUfYBuQc7S5uq5W/fYBNKM4yDbNZeqIX2DZcHE2Ix0x+zJ3DRpJ1xQDCSkp1MWruy4LGLY3qR
 UKrhwEGbZSN/IFYQBLz0YS9gDdgwpNWZb1GRkkKBi5q536JsRAsBdgty+bTOs1v2f0O3Y
X-Gm-Gg: AZFdTZcf32WlRfwF+Zpay4kv0C+XYM1NREb4yxYv6cTXkGW+WHlp7lp3SbKRkGZHjgx
 QYfRdwtmSLoUJ5JTd2Qy9hTNiSpLRTjImSMRiJeTfwPHgtBQ7uzll+JAFF80m6zY+tw3s/mBSbs
 27Wp6ZZjwqwNe3Ebu91AM1MQ5jFYpZ0j6jasIZy5vtnKCPRmcDoHQ4Vu2tL/HT5WZGUjBLefUKr
 6wNKMhpKWWmA+7jxHH7A16viLR2lIY/sdGrV8sE3uYL/3THH3IBG/Xe1/J+KGFlWz4HDRN1RJ7F
 z9xp3+IgfR5sRFEhylOxB6z37V/o0Ion/NI1rIKrdzdlYbA7nIcQHDc+tWNuba06j3OAJ9BZTd0
 kncuZFQ9ECCQD5Sk750miv+bbmnsbkvNb/AoqOG8Jt6MbUcEvxwGsoWTyCvBw+5IpwYy/zsoTvF
 dEULPDqss4rQYNx/DScnPpfawSGsXVrBM7MieHMPU+fuolS+2qCnuJGNf4AAVZj9e8teS9Nx8um
 G6NJHDHVd309jVXjUZYcKoVHpsa+njBOF99MSuZr2ZiHpcmL6+6GRdvDhlM7so3cwEM9BUkbYNR
 kRkOHuIbBtB9sZA10Ctf+I3KpTwa4or2NZkCU11wg/sOohbKBRIsEOCu60HVeiJEVjekuhwh/Js
 zPy5P8b6pOoJUszFhtY0tkRzgZYJ6GVv9Vnl4nBAYSo09dCyXBrcIQOcaLAX7pyiGQldL+1MVgR
 nUK5a1NlBZofNCeJk=
X-Received: by 2002:a05:600c:840d:b0:4bb:6814:738c with SMTP id
 5b1f17b1804b1-4bb88820cedmr683816285e9.22.1796030915303; 
 Mon, 30 Nov 2026 01:28:35 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb853a9846sm1059951895e9.11.2026.11.30.01.28.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 01:28:35 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 30 Nov 2026 09:28:34 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: merged
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: Ia3af4a38709c47bf2d4e96ad545f14902c252ea5
X-Gerrit-Change-Number: 2367
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2367?usp=email>
X-Gerrit-Commit: c56cdb0acac7487ab4a03a4223b6169fa6b6a4bd
In-Reply-To: <gerrit.1795961635000.Ia3af4a38709c47bf2d4e96ad545f14902c252ea5@gerrit.openvpn.net>
References: <gerrit.1795961635000.Ia3af4a38709c47bf2d4e96ad545f14902c252ea5@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk1OTYxNjM1MDAwLklhM2FmNGEzODcwOWM0N2JmMmQ0ZTk2YWQ1NDVmMTQ5MDJjMjUyZWE1QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <bb1951d2f1cde85708c89157ff5935bdc3197566-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xXxgg-0000000072o-0H0U
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: dco_linux: drop
 unused declarations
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
 openvpn-devel@lists.sourceforge.net, antonio@mandelbit.com
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============3242566936024295465=="
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3242566936024295465==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="QKZ2qo4HtX0="; charset=UTF-8

--QKZ2qo4HtX0=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has submitted this change=2E ( https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2367?usp=3Demail )

Change subject: dco_linux: drop unused decl=
arations
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

dco_=
linux: drop unused declarations

dco_check_key_ctx() was declared in commit=
 e34437c2 ("dco: introduce
low-level code for handling ovpn-dco in the Linu=
x kernel") but never
defined=2E The ovpn_nl_cb typedef lost its last user i=
n commit f353b710
("dco_linux: fix async message reception")=2E

Change-Id:=
 Ia3af4a38709c47bf2d4e96ad545f14902c252ea5
Signed-off-by: Razvan Cojocaru <=
razvanc@mailbox=2Eorg>
Acked-by: Antonio Quartulli <antonio@mandelbit=2Ecom=
>
Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2367
Message-Id: <=
20261129212437=2E8418-1-gert@greenie=2Emuc=2Ede>
URL: https://www=2Email-ar=
chive=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/msg42176=2Ehtml
Signed-=
off-by: Gert Doering <gert@greenie=2Emuc=2Ede>
---
M src/openvpn/dco_linux=
=2Ec
1 file changed, 0 insertions(+), 4 deletions(-)




diff --git a/src/o=
penvpn/dco_linux=2Ec b/src/openvpn/dco_linux=2Ec
index 3a55b6e=2E=2Ee62308d=
 100644
--- a/src/openvpn/dco_linux=2Ec
+++ b/src/openvpn/dco_linux=2Ec
@@ =
-57,10 +57,6 @@
 
 static int ovpn_get_mcast_id(dco_context_t *dco);
 
-voi=
d dco_check_key_ctx(const struct key_ctx_bi *key);
-
-typedef int (*ovpn_nl=
_cb)(struct nl_msg *msg, void *arg);
-
 /**
  * @brief resolves the netlink=
 ID for ovpn-dco
  *

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/o=
penvpn/+/2367?usp=3Demail
To unsubscribe, or for help writing mail filters,=
 visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageT=
ype: merged
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id:=
 Ia3af4a38709c47bf2d4e96ad545f14902c252ea5
Gerrit-Change-Number: 2367
Gerri=
t-PatchSet: 2
Gerrit-Owner: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Ge=
rrit-Reviewer: Antonio Quartulli <antonio@mandelbit=2Ecom>
Gerrit-Reviewer:=
 Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <openvp=
n-devel@lists=2Esourceforge=2Enet>

--QKZ2qo4HtX0=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>submitted</strong> this change=2E</p><p><a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2367?usp=3Demail">View Change</a></p><div style=3D"w=
hite-space:pre-wrap"></div><pre class=3D"blocks" style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;">dco_linux: drop unused declaration=
s<br><br>dco_check_key_ctx() was declared in commit e34437c2 (&quot;dco: in=
troduce<br>low-level code for handling ovpn-dco in the Linux kernel&quot;) =
but never<br>defined=2E The ovpn_nl_cb typedef lost its last user in commit=
 f353b710<br>(&quot;dco_linux: fix async message reception&quot;)=2E<br><br=
>Change-Id: Ia3af4a38709c47bf2d4e96ad545f14902c252ea5<br>Signed-off-by: Raz=
van Cojocaru &lt;razvanc@mailbox=2Eorg&gt;<br>Acked-by: Antonio Quartulli &=
lt;antonio@mandelbit=2Ecom&gt;<br>Gerrit URL: https://gerrit=2Eopenvpn=2Ene=
t/c/openvpn/+/2367<br>Message-Id: &lt;20261129212437=2E8418-1-gert@greenie=
=2Emuc=2Ede&gt;<br>URL: https://www=2Email-archive=2Ecom/openvpn-devel@list=
s=2Esourceforge=2Enet/msg42176=2Ehtml<br>Signed-off-by: Gert Doering &lt;ge=
rt@greenie=2Emuc=2Ede&gt;<br>---<br>M src/openvpn/dco_linux=2Ec<br>1 file c=
hanged, 0 insertions(+), 4 deletions(-)<br><br></pre>
<pre style=3D"font-fa=
mily: monospace,monospace; white-space: pre-wrap;"><span>diff --git a/src/o=
penvpn/dco_linux=2Ec b/src/openvpn/dco_linux=2Ec</span><br><span>index 3a55=
b6e=2E=2Ee62308d 100644</span><br><span>--- a/src/openvpn/dco_linux=2Ec</sp=
an><br><span>+++ b/src/openvpn/dco_linux=2Ec</span><br><span>@@ -57,10 +57,=
6 @@</span><br><span> </span><br><span> static int ovpn_get_mcast_id(dco_co=
ntext_t *dco);</span><br><span> </span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-void dco_check_key_ctx(const struct key_ctx_bi *key);</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-typedef int (*ovpn_nl_cb)(struct nl_msg *msg, void *a=
rg);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span>=
 /**</span><br><span>  * @brief resolves the netlink ID for ovpn-dco</span>=
<br><span>  *</span><br></pre><p>To view, visit <a href=3D"https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2367?usp=3Demail">change 2367</a>=2E To unsubs=
cribe, or for help writing mail filters, visit <a href=3D"https://gerrit=2E=
openvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemt=
ype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action"=
 itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D=
"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2367?usp=3Demail"/><meta itempr=
op=3D"name" content=3D"View Change"/></div></div>

<div style=3D"display:no=
ne"> Gerrit-MessageType: merged </div>
<div style=3D"display:none"> Gerrit-=
Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master =
</div>
<div style=3D"display:none"> Gerrit-Change-Id: Ia3af4a38709c47bf2d4e=
96ad545f14902c252ea5 </div>
<div style=3D"display:none"> Gerrit-Change-Numb=
er: 2367 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 2 </div>
<div=
 style=3D"display:none"> Gerrit-Owner: R=C4=83zvan Cojocaru &lt;razvanc@mai=
lbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Antonio=
 Quartulli &lt;antonio@mandelbit=2Ecom&gt; </div>
<div style=3D"display:non=
e"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>=

<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@li=
sts=2Esourceforge=2Enet&gt; </div>

</body></html>
--QKZ2qo4HtX0=--


--===============3242566936024295465==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============3242566936024295465==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============3242566936024295465==--

