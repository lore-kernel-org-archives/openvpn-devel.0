Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD2B8606A31D
	for <openvpn-devel@archiver.kernel.org>; Tue,  8 Dec 2026 10:14:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=UxmwZYKQ;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=PIdvlt2f;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=bclnIzE6;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=GLoV8ax7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=SvK40DjJb6XXAUtmTXZv1DNjmYP/p8tbTLfOoSn6IEI=; b=UxmwZYKQSv6hY/T6ltW9hfkeav
	bd1xviBEYUJldpC6nx6N8AYV8Nqs8KoikmP87vaYixapVBXsH/J3ZT9f/pA5E80/4LKcLL/l6LcrD
	diLp1ePv+hQmqqCgQgJvZtuTWhaGkuYCHpKQ0DVuMST7rd13dpf3ygO6wArNA/FovFCw=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xasDO-000000001sr-2G3k;
	Tue, 08 Dec 2026 10:14:30 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xasDL-000000001sY-3vKx
 for openvpn-devel@lists.sourceforge.net;
 Tue, 08 Dec 2026 10:14:27 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=bq8NeMXK56x5iwNswhGlgAyfzJSBmEwdQZgPnBbooBk=; b=PIdvlt2f9H9obSd9zQH/AZcgrV
 XoLJhz6VOWYNj1BXlzHGoINfhsb+EufKLJUs0RYVmU7+JcktuP1s1QyReTFKoKuMtdZrOIDCWd42p
 6NwhZ/AwhKQghApPsM07SvSi7qJhkPRMrJQ0jeGzzs3n7LjqBVT1BC8M0UoQpGEId92Y=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=bq8NeMXK56x5iwNswhGlgAyfzJSBmEwdQZgPnBbooBk=; b=bclnIzE6QZ8/S0K7z8ZQFiZUkm
 NNEPDMEV9XFSLcQ82YMPC+X4LQQSUV51DJxdWRLFan6kBxeXlfcvM5I1WfyRKLD8i4QCyNaOOyZuw
 foHa/tQEdqrLtqTfm7Mfo6upRjs9clmqREnz8Db93J/Gr/KQT2a7t+nNVWM08y1yDMfc=;
Received: from mail-wm1-f54.google.com ([209.85.128.54])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xasDK-000000007fV-279f for openvpn-devel@lists.sourceforge.net;
 Tue, 08 Dec 2026 10:14:27 +0000
Received: by mail-wm1-f54.google.com with SMTP id
 5b1f17b1804b1-4b467581b98so33237045e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 08 Dec 2026 02:14:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796724860; x=1797329660; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=bq8NeMXK56x5iwNswhGlgAyfzJSBmEwdQZgPnBbooBk=;
 b=GLoV8ax7qGroV9uoG+bKTxhds9WC37Evuq4h4/OoeqfYyRUjDdypowRgUyDXUk7tCX
 KPCyBrUVA/w93/f9EJV3iJ6zwidLCTYd6IomjNi4frw/5vR0pjU/zV7TehZU9sl5xWdq
 qJRStp1fudnz9ewhyHk1ZVw+dh+Op9ASRlRuwi6auwVJVMbNyaVTuwmP4gApAKL7ATBe
 O0Qqczmnbt+c8Y1PUhFEukf/me5lSElqTZivTJTZNyDQJmTKhK8Q+n8OLWaT/Dx1Nu4J
 qXhMbEYKgGA0oY1NTtzAZEQt2Fz8cnn0SLRRzqMIFjf7JnRkXumDBkzesEJF+qZz9PA3
 c9AQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796724860; x=1797329660;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=bq8NeMXK56x5iwNswhGlgAyfzJSBmEwdQZgPnBbooBk=;
 b=pg2B2a7uRCMfHOF/9GbGGsQ/8MXc66Kfa2/ewozxtP6XcGp5YiuexSOVfznAJljO36
 sgH+lNzUAXGew5MuFpwA/cZt9yWqfcm4+apq8yayZs8z9x2vko5G+C4tNaxkx7N4bPol
 EX0oiiIyXRF/Yp8IlcEltEKkV142WWFsFDeF5Nya0W20ZAREtcsmQ2ucrU4Hy46mGYAE
 ra0BlhueQFtfyRJ2dPjZ2KQZT864JWwuYxJwq55fRkfImjwasi9v6HJuAD/VLw0IDn/+
 6N1nCr4KZSQF0mtuuFsn9xVoARrfwWrDdS4hyOGsmyE2HDC61fIo5WZzQGUDU1y8GGu0
 XLbA==
X-Forwarded-Encrypted: i=1;
 AL+hErH+FgVpqXiYVNGZOtV8J/C7YT+Ns/3GIC7RGlwGIDattMDP4f9sZQNw06KzQ9Socl/SRy2pu6hYdkCWm5UO@lists.sourceforge.net
X-Gm-Message-State: APuU4Z9NMKgOnbUV7C5U012SkRFIpribIQ4xur5H2ciVN7/lrbJHqR+U
 vuskE1+hITDui+ySS98bWxOhDvKqsEmalmw8eBTChBXh6kPTU9RxNkH34C3TkzZB9xKC2zP9UnQ
 0WHrlxj4xEW9JxYNWNGyaE2pXA9j2lh1ZMSxlOVC+8RI9ApujgFxwABEwnZhbJbxYNOxF
X-Gm-Gg: AZFdTZdBOgtnUifB6Tm0qZ/8TguO0EsfQ+/tuoz+jz9XZAObo1jQTz0hFEznt3FUl/c
 Y4WSvY4dkWoXqepXBUMYvGjx0lMY2xBx84e9YtjBpOiAdF43zDiOAMgj2dfnReDeaKKSLnTKqs+
 CcAEspi6xP+poLDEbaQPXwUgWQHIohBvHPjKegx2qEII488Dh6cm39TVbA5U+vwF3m+HF//a1+m
 4NCVA+HYGzt8gXMD+jp6ZQAFKudpor+dEvRv3ZJ/wdWcvXy9SZcyWaNf9Wi0OxF4G/L49aWRDHc
 FsV2nc6w7T8AK9M3Ohdi52wbQ4NTNT4//pyC8JnKnWS7oOLZL8uT+rJwkApVxfbKSPi3SkdpMqx
 8xMbt5d6gQnElWoZf4etD+yejvIIkMwOvIvzMoWdPQLVW/52K4bpgl61kSJAQ5eWQzUecoFgSy9
 4nlycJ0mQ6oXkhIV15Tr3rQvo1SaRZqCxOFpF/7dsn8fdDLuIrZk73VdUnOXHYTFOl0EQG/xrmW
 CAU6Ud2oaELOt6EwU6QMfNpRBCQgJkyehlKahbzspyc7QZ+x751W5d2LD49MCjhVp8BElUz7MnF
 xW4Umo74cfePCcUEiY27T6eltEwgSXRHRqfznn9EPmswsfxfoyF+uSxvNP2nX9pV1PxQU7BdeYl
 E1dlgYRSLFhBoaA717BoXwhi3h+rLN3CrpsH1LKCsuISmIHSKg2I+cW8NrDXodlKnscSaf0VkLD
 dDoAB6scl7WdmO0A==
X-Received: by 2002:a05:600c:4f81:b0:4bc:d9d:530b with SMTP id
 5b1f17b1804b1-4bc0d9d5409mr1074775e9.23.1796724859758; 
 Tue, 08 Dec 2026 02:14:19 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc07e45e03sm38645255e9.3.2026.12.08.02.14.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 02:14:19 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 8 Dec 2026 10:14:19 +0000
To: Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: merged
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: Id7bb50f7cdced3a73b930b124381405e59dbfbad
X-Gerrit-Change-Number: 2391
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2391?usp=email>
X-Gerrit-Commit: 39dab0f3c75b705788e1d909ce43c19fdf9cf8ac
In-Reply-To: <gerrit.1796223614000.Id7bb50f7cdced3a73b930b124381405e59dbfbad@gerrit.openvpn.net>
References: <gerrit.1796223614000.Id7bb50f7cdced3a73b930b124381405e59dbfbad@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MjIzNjE0MDAwLklkN2JiNTBmN2NkY2VkM2E3M2I5MzBiMTI0MzgxNDA1ZTU5ZGJmYmFkQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <425f160c79541d271244cd5e347028c69846b70a-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xasDK-000000007fV-279f
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: test_pkcs11: Avoid
 sign conversion warnings with OpenSSL forks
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
 openvpn-devel@lists.sourceforge.net, frank@lichtenheld.com
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============5669360532878388258=="
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============5669360532878388258==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="yspc51Q+OMI="; charset=UTF-8

--yspc51Q+OMI=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has submitted this change=2E ( https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2391?usp=3Demail )

Change subject: test_pkcs11: Avoid sign con=
version warnings with OpenSSL forks
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E

test_pkcs11: Avoid sign conversion warnings with Ope=
nSSL forks

- Use openssl_err_t=2E For printf just use a big type that shou=
ld
  cover all the variants instead of adding a dedicated format
  define=
=2E
- Cast return value of EVP_MD_size like we do everwhere else
  already=
=2E

Change-Id: Id7bb50f7cdced3a73b930b124381405e59dbfbad
Signed-off-by: Fr=
ank Lichtenheld <frank@lichtenheld=2Ecom>
Acked-by: Razvan Cojocaru <razvan=
c@mailbox=2Eorg>
Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/239=
1
Message-Id: <20261207215204=2E23249-1-gert@greenie=2Emuc=2Ede>
URL: https=
://www=2Email-archive=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/msg4253=
1=2Ehtml
Signed-off-by: Gert Doering <gert@greenie=2Emuc=2Ede>
---
M tests/=
unit_tests/openvpn/test_pkcs11=2Ec
1 file changed, 4 insertions(+), 3 delet=
ions(-)




diff --git a/tests/unit_tests/openvpn/test_pkcs11=2Ec b/tests/u=
nit_tests/openvpn/test_pkcs11=2Ec
index 3351eac=2E=2Ec6b02807 100644
--- a/=
tests/unit_tests/openvpn/test_pkcs11=2Ec
+++ b/tests/unit_tests/openvpn/tes=
t_pkcs11=2Ec
@@ -33,6 +33,7 @@
 #include "cert_data=2Eh"
 #include "pkcs11=
=2Eh"
 #include "ssl=2Eh"
+#include "openssl_compat=2Eh"
 
 #include <setjm=
p=2Eh>
 #include <cmocka=2Eh>
@@ -50,10 +51,10 @@
 void
 crypto_print_opens=
sl_errors(const unsigned int flags)
 {
-    unsigned long e;
+    openssl_e=
rr_t e;
     while ((e =3D ERR_get_error()))
     {
-        msg(flags, "Op=
enSSL error %lu: %s", e, ERR_error_string(e, NULL));
+        msg(flags, "O=
penSSL error %zu: %s", (size_t)e, ERR_error_string(e, NULL));
     }
 }
 #e=
ndif
@@ -183,7 +184,7 @@
 static void
 sha1_fingerprint(X509 *x509, uint8_t=
 *hash, int capacity)
 {
-    assert_true(capacity >=3D EVP_MD_size(EVP_sha=
1()));
+    assert_true(capacity >=3D (int)EVP_MD_size(EVP_sha1()));
     a=
ssert_int_equal(X509_digest(x509, EVP_sha1(), hash, NULL), 1);
 }
 

-- 
To=
 view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2391?usp=3Demail
To=
 unsubscribe, or for help writing mail filters, visit https://gerrit=2Eopen=
vpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: merged
Gerrit-Project: =
openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Id7bb50f7cdced3a73b930b1243=
81405e59dbfbad
Gerrit-Change-Number: 2391
Gerrit-PatchSet: 2
Gerrit-Owner: =
Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: Arne Schwabe <=
arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@=
mailbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=
=2Enet>

--yspc51Q+OMI=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>submitted</strong> this change=2E</p><p><a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2391?usp=3Demail">View Change</a></p><div style=3D"w=
hite-space:pre-wrap"></div><pre class=3D"blocks" style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;">test_pkcs11: Avoid sign conversion=
 warnings with OpenSSL forks<br><br>- Use openssl_err_t=2E For printf just =
use a big type that should<br>  cover all the variants instead of adding a =
dedicated format<br>  define=2E<br>- Cast return value of EVP_MD_size like =
we do everwhere else<br>  already=2E<br><br>Change-Id: Id7bb50f7cdced3a73b9=
30b124381405e59dbfbad<br>Signed-off-by: Frank Lichtenheld &lt;frank@lichten=
held=2Ecom&gt;<br>Acked-by: Razvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt;<b=
r>Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2391<br>Message-Id=
: &lt;20261207215204=2E23249-1-gert@greenie=2Emuc=2Ede&gt;<br>URL: https://=
www=2Email-archive=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/msg42531=
=2Ehtml<br>Signed-off-by: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>-=
--<br>M tests/unit_tests/openvpn/test_pkcs11=2Ec<br>1 file changed, 4 inser=
tions(+), 3 deletions(-)<br><br></pre>
<pre style=3D"font-family: monospace=
,monospace; white-space: pre-wrap;"><span>diff --git a/tests/unit_tests/ope=
nvpn/test_pkcs11=2Ec b/tests/unit_tests/openvpn/test_pkcs11=2Ec</span><br><=
span>index 3351eac=2E=2Ec6b02807 100644</span><br><span>--- a/tests/unit_te=
sts/openvpn/test_pkcs11=2Ec</span><br><span>+++ b/tests/unit_tests/openvpn/=
test_pkcs11=2Ec</span><br><span>@@ -33,6 +33,7 @@</span><br><span> #include=
 &quot;cert_data=2Eh&quot;</span><br><span> #include &quot;pkcs11=2Eh&quot;=
</span><br><span> #include &quot;ssl=2Eh&quot;</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+#include &quot;openssl_compat=2Eh&quot;</span><b=
r><span> </span><br><span> #include &lt;setjmp=2Eh&gt;</span><br><span> #in=
clude &lt;cmocka=2Eh&gt;</span><br><span>@@ -50,10 +51,10 @@</span><br><spa=
n> void</span><br><span> crypto_print_openssl_errors(const unsigned int fla=
gs)</span><br><span> {</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-    unsigned long e;</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    openssl_err_t e;</span><br><span>     while ((e =3D ERR_get_error()))=
</span><br><span>     {</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-        msg(flags, &quot;OpenSSL error %lu: %s&quot;, e, ERR_error_string=
(e, NULL));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
msg(flags, &quot;OpenSSL error %zu: %s&quot;, (size_t)e, ERR_error_string(e=
, NULL));</span><br><span>     }</span><br><span> }</span><br><span> #endif=
</span><br><span>@@ -183,7 +184,7 @@</span><br><span> static void</span><br=
><span> sha1_fingerprint(X509 *x509, uint8_t *hash, int capacity)</span><br=
><span> {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    assert_t=
rue(capacity &gt;=3D EVP_MD_size(EVP_sha1()));</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    assert_true(capacity &gt;=3D (int)EVP_MD_siz=
e(EVP_sha1()));</span><br><span>     assert_int_equal(X509_digest(x509, EVP=
_sha1(), hash, NULL), 1);</span><br><span> }</span><br></pre><p>To view, vi=
sit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2391?usp=3Demail"=
>change 2391</a>=2E To unsubscribe, or for help writing mail filters, visit=
 <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</=
a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div =
itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><=
link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/23=
91?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></d=
iv>

<div style=3D"display:none"> Gerrit-MessageType: merged </div>
<div st=
yle=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:=
none"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Cha=
nge-Id: Id7bb50f7cdced3a73b930b124381405e59dbfbad </div>
<div style=3D"disp=
lay:none"> Gerrit-Change-Number: 2391 </div>
<div style=3D"display:none"> G=
errit-PatchSet: 2 </div>
<div style=3D"display:none"> Gerrit-Owner: Frank L=
ichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:non=
e"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>=

<div style=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt;raz=
vanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openv=
pn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>

</body></h=
tml>
--yspc51Q+OMI=--


--===============5669360532878388258==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============5669360532878388258==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============5669360532878388258==--

