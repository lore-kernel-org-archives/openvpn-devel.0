Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3157E606A31D
	for <openvpn-devel@archiver.kernel.org>; Tue,  8 Dec 2026 10:14:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=ITUje930;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=YL1gaSgc;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=gy0m+o0M;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=HRzHeYE/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=WqESsd5ynXkt5SoXKv0KvtCJO42ZnZHQYRYLyajHEX0=; b=ITUje930XPauaqsCcKiURKV1hz
	bz3Eh10FSwDit9zwxU80OHhyCJQzdXdKj4N3J8HBF6pi3hzM2YlsFPVWRoXKMSj1hi4vjl1PhFT6G
	WdTdaynwOoMSuyoUBDylYw8+5KalUXVuea4/WN/k4PbTzEdymKY/UT9HA7vSVF9aHfO4=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xasDN-000000008VE-2tue;
	Tue, 08 Dec 2026 10:14:29 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xasDL-000000008V6-2ljA
 for openvpn-devel@lists.sourceforge.net;
 Tue, 08 Dec 2026 10:14:27 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=4yqT+Uujc0/UmeEe895pTGQUwoBjPWveV3zIXmuh3G4=; b=YL1gaSgcX6ddnkEgG1QzfiRKtA
 mqjQnWYTgaIKIDfftwNJDITajsGl8FgIyP9Tgg5zx9l2eWb29UY4Fpo+SwrzvUjk3eN8tsEjmuYkP
 ty21hIzTtcjpqrH6VJjbLsmJzI+C1YI3fiWCEYa1oqHcZxmQ1kkgD28ZNJbB0GRaRWLs=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=4yqT+Uujc0/UmeEe895pTGQUwoBjPWveV3zIXmuh3G4=; b=gy0m+o0Mju8yQnUO1glrJtihf/
 Nxdf8UWDuHVWgVuMHpmMG32vqZfpaosC3kPvWP/TN2srGyXGTmtZoB1LstlP7O8gYXIYKIduGrGYP
 UJkwp673oKguDrLVNXOvNfjaAGYo0lL0vT4xZBGkc5YD6jgNafiAOfvizYrReDawNMqQ=;
Received: from mail-wm1-f54.google.com ([209.85.128.54])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xasDJ-000000003in-32RK for openvpn-devel@lists.sourceforge.net;
 Tue, 08 Dec 2026 10:14:27 +0000
Received: by mail-wm1-f54.google.com with SMTP id
 5b1f17b1804b1-4bb85e07aadso50030715e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 08 Dec 2026 02:14:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796724859; x=1797329659; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=4yqT+Uujc0/UmeEe895pTGQUwoBjPWveV3zIXmuh3G4=;
 b=HRzHeYE/sYITlQXFl8KguShyCDIgFW+FczO7DmQrNBrysZpQ2vl19rpKecQfkc2/2o
 Nyfs1wJigI/uvkrWW93TwdiZDkCUjc48y8Puch9xtIktMakat672iGIDjc3x1zJNAYpD
 ZCH6K0W+FYWHnni5z4ZFBPNna2TyY1FPA90Y++7pZLf4TtMd1U+bJ14LHONZbBnJpvNR
 yeP1kgh1mMNxtajLl1Ft+RhlmqJZZ6g+ET3yHvvOyZOfzExelbDU4zXTp59fC0yd98Dr
 yHZAG01yEekUpAPhsWmuNqWQfV2lCQ4xR5CA2vjA+JGeemHu5Np+h4XItOvhr2t06oET
 imxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796724859; x=1797329659;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=4yqT+Uujc0/UmeEe895pTGQUwoBjPWveV3zIXmuh3G4=;
 b=kN5PRhZye4CB1ShE9AKJzJRMDfjQmHuz6xeA6vXVOrAFrQ2B8fCPK0zYlPM69sOwxo
 /xGEGtTlVY8EC2Rcbt1Hki3z4ww8FIxJ6QUGHGV2opyVZcEOEjM/ydOiZjcMIBl8SNs/
 vu3IV5CoU+Fgxh/khP9Crbs0EjfgBPg/Kll4LueRT4SdowsTkg3llGRKQdn7dZpp0MuM
 3yx1Nm6+GS9cSsEIbHioaLMpesZELl8jEgUooNHvC/gYlJBOlKi3QQnd7UZpv/hTBN64
 LQR5825La7L3prKEEOdfp4zCaFVEbubBxEZT1VyBm5cPJl3NXCYlVyqFgTiWM355CExZ
 U0ug==
X-Gm-Message-State: APuU4Z/N38iPexM3vz0V+cOUDqLY2du2JwPbTulKGAI1x7QLbceEDzxl
 pikuRDbapT8bYMWH87SULOJYbUu/mgtaosANpvaMNQpTOztCqUbPkmhP7QZVm7/JbpSUZKYJOeB
 gmLgPThJuwTPjjbyXLqSSPLPkBHNGQIdU5sGfR+9M8eS1D5m2F4VgINm/TlsiHzKcVUVf
X-Gm-Gg: AZFdTZfcWNoPxO7PI+t3ZNectnOue/CFqkVcGIxkrX6TcZCwbz2mMFm+eYsOCEHGtO6
 wjaochl0wEs3DfRriVmliffjeN00qyit5uAjnCsuv9FwC1kuoTxXp3haXql9JPXdrQE61zfSWcG
 4cqJPuhU+cu2XrR3vDoNkqTDgiwOB5PgFyqv6x4j3wS8glKkzM8NmaL6sjMF0rXwXDEj0cWP+6P
 Tt9kUsy2Ksofz0mxxJHlLveZMwtPOzK41uUbIAhLaAfyKa7vvVVDUCNP6NCEjPTrQ6DJBA6RuhC
 5QpTmSXv1+39SsIuBgeAEKS43tS5RBYJjBUxHCGb5IhnbvhbpYdCUU1tTZiSlOmnCeMwsVKKWkU
 cQy6YfGe/bqE7pJzTL1ZhsJGssawiqlKCD4GC219gk715TUDgyEhRhk8CpegOywX9DbbkEHU7bE
 +5p9+TG71W8o+nDxDp31ChsRCj6dEoy1KZ1ukWbaIRxa6Y0GIM8Ac8PBsGvUs9vj5edb7YqJvcy
 Krxwy99Z7YtuoExRTtbl/sSTet/1PINlLGomJ9MNPEKe7t5n/2AX9s34YWwnR08/WPDTF3JQsJ7
 CR62Dk/jvLhGGIlkGbAqa1FMCyt0QGKJ2tcjDUarGm1CxtkbvB452aJ5eihKf1qB/H2r7w4g06B
 hkcvdcYqR8oooTV26vnTmJunBH7ABNOMDLNEaAUFWp+Pg6ISex7I9p1WSUedDK88xS+07z65zLz
 RlKNOBO6LLg7Gw/w==
X-Received: by 2002:a05:600c:1d15:b0:4bb:5de1:e90f with SMTP id
 5b1f17b1804b1-4bbeb8cf94cmr285467815e9.31.1796724858966; 
 Tue, 08 Dec 2026 02:14:18 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc06c51f77sm106647615e9.12.2026.12.08.02.14.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 02:14:18 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 8 Dec 2026 10:14:17 +0000
To: Frank Lichtenheld <frank@lichtenheld.com>,
 =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: Id7bb50f7cdced3a73b930b124381405e59dbfbad
X-Gerrit-Change-Number: 2391
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2391?usp=email>
X-Gerrit-Commit: 39dab0f3c75b705788e1d909ce43c19fdf9cf8ac
In-Reply-To: <gerrit.1796223614000.Id7bb50f7cdced3a73b930b124381405e59dbfbad@gerrit.openvpn.net>
References: <gerrit.1796223614000.Id7bb50f7cdced3a73b930b124381405e59dbfbad@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MjIzNjE0MDAwLklkN2JiNTBmN2NkY2VkM2E3M2I5MzBiMTI0MzgxNDA1ZTU5ZGJmYmFkQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <425f160c79541d271244cd5e347028c69846b70a-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xasDJ-000000003in-32RK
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
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============8143011241560274058=="
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============8143011241560274058==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="s8I5bJw3RtI="; charset=UTF-8

--s8I5bJw3RtI=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has uploaded a new patch set (#2) to the change originally cre=
ated by Frank Lichtenheld=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2=
391?usp=3Demail )

The following approvals got outdated and were removed:
C=
ode-Review+2 by R=C4=83zvan Cojocaru


Change subject: test_pkcs11: Avoid s=
ign conversion warnings with OpenSSL forks
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

test_pkcs11: Avoid sign conversion warnings=
 with OpenSSL forks

- Use openssl_err_t=2E For printf just use a big type =
that should
  cover all the variants instead of adding a dedicated format
 =
 define=2E
- Cast return value of EVP_MD_size like we do everwhere else
  a=
lready=2E

Change-Id: Id7bb50f7cdced3a73b930b124381405e59dbfbad
Signed-off-=
by: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Acked-by: Razvan Cojocaru <=
razvanc@mailbox=2Eorg>
Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn=
/+/2391
Message-Id: <20261207215204=2E23249-1-gert@greenie=2Emuc=2Ede>
URL:=
 https://www=2Email-archive=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/m=
sg42531=2Ehtml
Signed-off-by: Gert Doering <gert@greenie=2Emuc=2Ede>
---
M =
tests/unit_tests/openvpn/test_pkcs11=2Ec
1 file changed, 4 insertions(+), 3=
 deletions(-)


  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/=
changes/91/2391/2

diff --git a/tests/unit_tests/openvpn/test_pkcs11=2Ec b/=
tests/unit_tests/openvpn/test_pkcs11=2Ec
index 3351eac=2E=2Ec6b02807 100644=

--- a/tests/unit_tests/openvpn/test_pkcs11=2Ec
+++ b/tests/unit_tests/open=
vpn/test_pkcs11=2Ec
@@ -33,6 +33,7 @@
 #include "cert_data=2Eh"
 #include "=
pkcs11=2Eh"
 #include "ssl=2Eh"
+#include "openssl_compat=2Eh"
 
 #include =
<setjmp=2Eh>
 #include <cmocka=2Eh>
@@ -50,10 +51,10 @@
 void
 crypto_print=
_openssl_errors(const unsigned int flags)
 {
-    unsigned long e;
+    ope=
nssl_err_t e;
     while ((e =3D ERR_get_error()))
     {
-        msg(flag=
s, "OpenSSL error %lu: %s", e, ERR_error_string(e, NULL));
+        msg(fla=
gs, "OpenSSL error %zu: %s", (size_t)e, ERR_error_string(e, NULL));
     }
=
 }
 #endif
@@ -183,7 +184,7 @@
 static void
 sha1_fingerprint(X509 *x509, u=
int8_t *hash, int capacity)
 {
-    assert_true(capacity >=3D EVP_MD_size(E=
VP_sha1()));
+    assert_true(capacity >=3D (int)EVP_MD_size(EVP_sha1()));
=
     assert_int_equal(X509_digest(x509, EVP_sha1(), hash, NULL), 1);
 }
 

=
-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2391?usp=3Dem=
ail
To unsubscribe, or for help writing mail filters, visit https://gerrit=
=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: newpatchset
Gerr=
it-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Id7bb50f7cdced3=
a73b930b124381405e59dbfbad
Gerrit-Change-Number: 2391
Gerrit-PatchSet: 2
Ge=
rrit-Owner: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: Ar=
ne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: R=C4=83zvan Cojoca=
ru <razvanc@mailbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2E=
sourceforge=2Enet>

--s8I5bJw3RtI=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>uploaded patch set #2</strong> to the change originally created by Fran=
k Lichtenheld=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/=
+/2391?usp=3Demail">View Change</a></p><p>The following approvals got outda=
ted and were removed:
Code-Review+2 by R=C4=83zvan Cojocaru</p><pre class=
=3D"blocks" style=3D"font-family: monospace,monospace; white-space: pre-wra=
p;">test_pkcs11: Avoid sign conversion warnings with OpenSSL forks<br><br>-=
 Use openssl_err_t=2E For printf just use a big type that should<br>  cover=
 all the variants instead of adding a dedicated format<br>  define=2E<br>- =
Cast return value of EVP_MD_size like we do everwhere else<br>  already=2E<=
br><br>Change-Id: Id7bb50f7cdced3a73b930b124381405e59dbfbad<br>Signed-off-b=
y: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt;<br>Acked-by: Razvan Co=
jocaru &lt;razvanc@mailbox=2Eorg&gt;<br>Gerrit URL: https://gerrit=2Eopenvp=
n=2Enet/c/openvpn/+/2391<br>Message-Id: &lt;20261207215204=2E23249-1-gert@g=
reenie=2Emuc=2Ede&gt;<br>URL: https://www=2Email-archive=2Ecom/openvpn-deve=
l@lists=2Esourceforge=2Enet/msg42531=2Ehtml<br>Signed-off-by: Gert Doering =
&lt;gert@greenie=2Emuc=2Ede&gt;<br>---<br>M tests/unit_tests/openvpn/test_p=
kcs11=2Ec<br>1 file changed, 4 insertions(+), 3 deletions(-)<br><br></pre><=
pre class=3D"blocks" style=3D"font-family: monospace,monospace; white-space=
: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/chang=
es/91/2391/2</pre><pre style=3D"font-family: monospace,monospace; white-spa=
ce: pre-wrap;"><span>diff --git a/tests/unit_tests/openvpn/test_pkcs11=2Ec =
b/tests/unit_tests/openvpn/test_pkcs11=2Ec</span><br><span>index 3351eac=2E=
=2Ec6b02807 100644</span><br><span>--- a/tests/unit_tests/openvpn/test_pkcs=
11=2Ec</span><br><span>+++ b/tests/unit_tests/openvpn/test_pkcs11=2Ec</span=
><br><span>@@ -33,6 +33,7 @@</span><br><span> #include &quot;cert_data=2Eh&=
quot;</span><br><span> #include &quot;pkcs11=2Eh&quot;</span><br><span> #in=
clude &quot;ssl=2Eh&quot;</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+#include &quot;openssl_compat=2Eh&quot;</span><br><span> </span><br><=
span> #include &lt;setjmp=2Eh&gt;</span><br><span> #include &lt;cmocka=2Eh&=
gt;</span><br><span>@@ -50,10 +51,10 @@</span><br><span> void</span><br><sp=
an> crypto_print_openssl_errors(const unsigned int flags)</span><br><span> =
{</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    unsigned long e;=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    openssl_err_t e=
;</span><br><span>     while ((e =3D ERR_get_error()))</span><br><span>    =
 {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        msg(flags, =
&quot;OpenSSL error %lu: %s&quot;, e, ERR_error_string(e, NULL));</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+        msg(flags, &quot;Open=
SSL error %zu: %s&quot;, (size_t)e, ERR_error_string(e, NULL));</span><br><=
span>     }</span><br><span> }</span><br><span> #endif</span><br><span>@@ -=
183,7 +184,7 @@</span><br><span> static void</span><br><span> sha1_fingerpr=
int(X509 *x509, uint8_t *hash, int capacity)</span><br><span> {</span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-    assert_true(capacity &gt;=3D =
EVP_MD_size(EVP_sha1()));</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    assert_true(capacity &gt;=3D (int)EVP_MD_size(EVP_sha1()));</span=
><br><span>     assert_int_equal(X509_digest(x509, EVP_sha1(), hash, NULL),=
 1);</span><br><span> }</span><br></pre><p>To view, visit <a href=3D"https:=
//gerrit=2Eopenvpn=2Enet/c/openvpn/+/2391?usp=3Demail">change 2391</a>=2E T=
o unsubscribe, or for help writing mail filters, visit <a href=3D"https://g=
errit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemsco=
pe itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D=
"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url"=
 href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2391?usp=3Demail"/><met=
a itemprop=3D"name" content=3D"View Change"/></div></div>

<div style=3D"di=
splay:none"> Gerrit-MessageType: newpatchset </div>
<div style=3D"display:n=
one"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Br=
anch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: Id7bb50f=
7cdced3a73b930b124381405e59dbfbad </div>
<div style=3D"display:none"> Gerri=
t-Change-Number: 2391 </div>
<div style=3D"display:none"> Gerrit-PatchSet: =
2 </div>
<div style=3D"display:none"> Gerrit-Owner: Frank Lichtenheld &lt;f=
rank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Revie=
wer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"d=
isplay:none"> Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eo=
rg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;ope=
nvpn-devel@lists=2Esourceforge=2Enet&gt; </div>

</body></html>
--s8I5bJw3RtI=--


--===============8143011241560274058==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============8143011241560274058==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============8143011241560274058==--

