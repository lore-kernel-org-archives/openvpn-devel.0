Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1EFC606A322
	for <openvpn-devel@archiver.kernel.org>; Thu,  3 Dec 2026 14:08:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=A5/wBCOG;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=gDztDYvy;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=PrjreWPb;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=ZYQCQ/h3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=mmRQtAu7dpupHA+06jqXbNZ5EIC1Cjt0YkPJiMDJwSY=; b=A5/wBCOGwxW9qZmjj+BnttJk47
	7MYTXn8XdadweTUtAjCMTgdISCtx09g2mxWPovEcP98Td8C5V+smSk/kGpFN0iUuYJ5KUAKLA1QzG
	Vljucozd7LGOJGKrGWU1dgP/vDSLAiHG/1FE1NvzXaOJTFdN+2q3NaI20VVO7oHqWm7A=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xZ7UH-000000003gw-3qDt;
	Thu, 03 Dec 2026 14:08:41 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xZ7UG-000000003gp-2Mjv
 for openvpn-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 14:08:40 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Sz/g2O0CM62RtCuXHxB80bQUwNIsFHFmBBrLrJQngUk=; b=gDztDYvytzUoqKGST7pSOHTFZ2
 lyl0hTDDYRzk9g52MGHP4p248k6W+rmVPZjBQ39YYdwCHTCwnIRkYV64NENqOcWE2lYi0uN9V1mjp
 vEOj+kXcScUsR8oMvhf8azpu9Q+0OvB8oet71PUqXefYlp8S4ipF9fxfYdZoi7Gdzo+k=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Sz/g2O0CM62RtCuXHxB80bQUwNIsFHFmBBrLrJQngUk=; b=PrjreWPb7LtF27R5DCYl/C6lV4
 tKdFEJL4tuMlrR+NupT8TZA7udgD3EGGnfofA3G8G4YY+0y76K08d4hJKTnFJMq8i36zhL8YXt2Hy
 jGSBELXWD3oFPE/GEKt/8ZjlzOPUITOfOV+EKRB9m4w1SuVFEPQYJ+I0x6qMSniw/ZE8=;
Received: from mail-wr1-f45.google.com ([209.85.221.45])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xZ7UF-000000000KA-1T04 for openvpn-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 14:08:40 +0000
Received: by mail-wr1-f45.google.com with SMTP id
 ffacd0b85a97d-4acb44dcd7bso12605067f8f.0
 for <openvpn-devel@lists.sourceforge.net>;
 Thu, 03 Dec 2026 06:08:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796306913; x=1796911713; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=Sz/g2O0CM62RtCuXHxB80bQUwNIsFHFmBBrLrJQngUk=;
 b=ZYQCQ/h3wuFGbhQlc7G6Aavc0CtJn1FEKLM4QVzz3UA9i2Q9KVIfNceal13I5YAUyf
 KVXJQG7cYo7cDm1feA1r4GuxiEwm8CmFXA+O3VvUqqCnwkQdxR+/AMuzHmEAnLr0HpGN
 J/Y5cgYO3JhqV1TtTbwOTO0a+C5zFDhoViOKSWGhCkEly3AJoY1Rfasw47FoiNbi2rsR
 bmXHBizMu2v9XGkTfqVDfCP3J4eYCzzRSscghR/dkcCBC78B5epPly24TgFzD9Uozp2a
 8Oe2vI58cRdAQMVBK/Nq70ZUNbsIA5n3dESPwuLatb2NkRMzmPQgBRp9C6x9DfM039sd
 BmGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796306913; x=1796911713;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Sz/g2O0CM62RtCuXHxB80bQUwNIsFHFmBBrLrJQngUk=;
 b=k4f8KU3jen47GCeDF7PGgSKi5r8Yyz0ieHtLFzNgOWUvv7yzdhADLjg5+wgYL7WjxZ
 A81hZVhKb/TAtw+38MlelgucEvxT2IzvorY+B0A7wRaorHqVNWXIs4PSDHCrOwOZ+LkZ
 9BD4goLyhHSEjbgWAiUr4VqgiVEUU3qVYAXv95/MKNOXmis5piQZYgtpOUtfS8a9yNdp
 PkZu13BQhLUNiTRpnvZWNyP2pP/1JPeBanEDLQpaq9Ae4N4+UyBg7QPTCIRNwWY3i1Xg
 0udjI+tSV8rfaV1GO0tqEO3F/KFRIDhL0yyddTN0NdPJPqmpTG6MdPqs1nLn69WRVsga
 VQRw==
X-Gm-Message-State: APuU4Z9WmhcqJMUT56Cs8qfcCweiQ7AJLv/QOlz8Ieqi91seXlum3oM2
 CFSq9dzufyLCWxtkdsIOPyl5tRSfo03go8l3fel/hy6d5SimeDmFYMKx8XJTTPVYw2ipHkBXVcD
 DII/F/di/mZYgMaAALfE7aFv+Y8uINC5N611pLv/Fz3jIkXfJ5HNIP3pgaPBmpKTQkW1A+Nu/2L
 ZhW2A2Yw==
X-Gm-Gg: AZFdTZd25DPmny6Rqyr8/szDJ41J9feqJSD0oJj4nI0ENBO0gj+cv7JihBCccYsainu
 P28fovrE7vDLw/ImiFcZDkmwX9uQTIh/v/G0EprPDZDrVoqN4dBja9Kl9f7T5TqB8oQ00dr67zv
 WGlcv6K4Uwn2rb2rWTCKP0bmMRzhRGobkCPzltzBDmLTdEVZx9rtghJYlcbATWaMf6TmXuFAERu
 tKLSRN9Q4Lp1WkSRXQDnBjWYRFrph88mQWJww5C78lm5Nu/WxWAnyMxIKHDfKXPVOOdxRq+2dkr
 hw055vozKSzqjIwvsv9AQPy05WK6c+/sd91IJ/T+1Npz966DIysEwyXOmQxZdFqYtVIDtru5TzI
 jDHk0cwkYsq7ITjl8CqrLOQIqwKREdJGEG/Rs+TbHUh0DtXZ10st1kC1J5x40GU6qBI3oVWt4E2
 q9tPzUS10I5qHTAFAeO0qd1ahBsTC1kvLj1QK+j80u2U+41R0xFy/iDC66YSHl0Xjhcg/xN+CBC
 6YGlqCfC0jlj8ygr3TSb1dUbxxS1vj7NSoREOpRpI+EQwfIopyEny3DzWLUNc2FJn4hgglo0F/A
 o0yABuDC/QL4jXNAJCRohpvyNYxaADAb4YwtUclOg+qb9n9gVXoDUPQfDBFU4YjKgLb5Awi0Tvj
 vT5IMcZWldp5v74Nq2z3qbzPIHaO4pcenX1mWF3GGh8yyIVL5+XxNclh0+Lne2tvmCFgCOoJB0K
 /bWKwC7JyfmSDLQQ==
X-Received: by 2002:a05:6000:299c:10b0:4a7:9630:7b5a with SMTP id
 ffacd0b85a97d-4abb47b2043mr62065856f8f.47.1796306912387; 
 Thu, 03 Dec 2026 06:08:32 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4b70c05b9desm60871227f8f.54.2026.12.03.06.08.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 06:08:32 -0800 (PST)
X-Google-Original-From: "Frank Lichtenheld (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Thu, 3 Dec 2026 14:08:31 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: Ifaebb8f5e7245c505a29c87f917f92bf16fa8027
X-Gerrit-Change-Number: 2405
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2405?usp=email>
X-Gerrit-Commit: b831e5d3cff311d159d47cd7d0987442bafb7fdc
References: <gerrit.1796306907000.Ifaebb8f5e7245c505a29c87f917f92bf16fa8027@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MzA2OTA3MDAwLklmYWViYjhmNWU3MjQ1YzUwNWEyOWM4N2Y5MTdmOTJiZjE2ZmE4MDI3QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <55fe096ab79da2f50785f2e6047eef46401b7132-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xZ7UF-000000000KA-1T04
Subject: [Openvpn-devel] [S] Change in openvpn[release/2.7]: unit_tests: Fix
 build with CMocka 2.0.3 (2.7)
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Frank Lichtenheld \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: frank@lichtenheld.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Frank Lichtenheld \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============4987416601343484335=="
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============4987416601343484335==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="8FRQbv/r8Ek="; charset=UTF-8

--8FRQbv/r8Ek=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2405?usp=3Demail

to review the following change=2E
=


Change subject: unit_tests: Fix build with CMocka 2=2E0=2E3 (2=2E7)
=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

unit_tests: Fix =
build with CMocka 2=2E0=2E3 (2=2E7)

As seen in Fedora Rawhide builds=2E

-=
 mock_assert type for line argument changed, make sure
  we avoid sign conv=
ersion errors=2E
- fail_msg doesn't seem to work without and VA_ARGS anymor=
e=2E
  This might or might not be a bug (the documentation hasn't
  changed=
, but work around it either way)=2E

Change-Id: Ifaebb8f5e7245c505a29c87f91=
7f92bf16fa8027
Signed-off-by: Frank Lichtenheld <frank@lichtenheld=2Ecom>
(=
cherry picked from commit 0ef03ce6abcdc821fd3e281505cffa2fa7cd1d73)
---
M t=
ests/unit_tests/openvpn/mock_msg=2Ec
M tests/unit_tests/openvpn/test_common=
=2Eh
M tests/unit_tests/openvpn/test_provider=2Ec
3 files changed, 33 inser=
tions(+), 10 deletions(-)



  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/=
openvpn refs/changes/05/2405/1

diff --git a/tests/unit_tests/openvpn/mock_=
msg=2Ec b/tests/unit_tests/openvpn/mock_msg=2Ec
index 8176d2a=2E=2E926c906 =
100644
--- a/tests/unit_tests/openvpn/mock_msg=2Ec
+++ b/tests/unit_tests/o=
penvpn/mock_msg=2Ec
@@ -25,19 +25,22 @@
 #endif
 
 #include <stdarg=2Eh>
-#=
include <stddef=2Eh>
 #include <stdio=2Eh>
 #include <stdlib=2Eh>
-#include=
 <setjmp=2Eh>
-#include <stdint=2Eh>
-#ifndef NO_CMOCKA
-#include <cmocka=
=2Eh>
-#endif
 
 #include "errlevel=2Eh"
 #include "error=2Eh"
 #include "m=
ock_msg=2Eh"
 
+#ifndef NO_CMOCKA
+#include <stddef=2Eh>
+#include <setjmp=
=2Eh>
+#include <stdint=2Eh>
+#include <cmocka=2Eh>
+
+#include "test_commo=
n=2Eh"
+#endif
+
 msglvl_t x_debug_level =3D 0; /* Default to (almost) no d=
ebugging output */
 msglvl_t print_x_debug_level =3D 0;
 
@@ -106,7 +109,7 =
@@
 void
 assert_failed(const char *filename, int line, const char *conditi=
on)
 {
-    mock_assert(false, condition ? condition : "", filename, line);=

+    mock_assert(false, condition ? condition : "", filename, (ovpn_cmocka=
_line_t)line);
     /* Keep compiler happy=2E  Should not happen, mock_asse=
rt() does not return */
     exit(1);
 }
diff --git a/tests/unit_tests/open=
vpn/test_common=2Eh b/tests/unit_tests/openvpn/test_common=2Eh
index fb070a=
a=2E=2Ecbead68 100644
--- a/tests/unit_tests/openvpn/test_common=2Eh
+++ b/=
tests/unit_tests/openvpn/test_common=2Eh
@@ -20,6 +20,9 @@
  *  with this p=
rogram; if not, see <https://www=2Egnu=2Eorg/licenses/>=2E
  */
 
+#ifndef =
TEST_COMMON_H
+#define TEST_COMMON_H
+
 #include <setjmp=2Eh>
 #include <st=
dio=2Eh>
 #include <stdlib=2Eh>
@@ -31,6 +34,7 @@
 
 /* Do we use cmocka < =
2=2E0=2E0? */
 #ifndef HAVE_CMOCKA_VERSION_H
+
 #define HAVE_OLD_CMOCKA_API=
 1
 /* compat with various versions of cmocka=2Eh
  * Older versions have L=
argestIntegralType=2E Newer
@@ -48,6 +52,20 @@
 #define expect_uint_value  =
         expect_value
 #define expect_check_data           expect_check
 #d=
efine cast_ptr_to_cmocka_value(x) (x)
+
+typedef int ovpn_cmocka_line_t;
+
=
+#else
+
+#include <cmocka_version=2Eh>
+
+/* handle differences in differe=
nt 2=2Ex versions */
+#if CMOCKA_VERSION_INT >=3D CM_VERSION_INT(2, 0, 3)
+=
typedef size_t ovpn_cmocka_line_t;
+#else
+typedef int ovpn_cmocka_line_t;
=
+#endif
+
 #endif
 
 /**
@@ -78,7 +96,7 @@
  * @param filename      name of=
 the filename to retrieve relative to the
  *                      unit tes=
t source directory
  */
-void
+static inline void
 openvpn_test_get_srcdir_=
dir(char *buf, size_t bufsize, const char *filename)
 {
     const char *sr=
cdir =3D getenv("srcdir");
@@ -93,3 +111,5 @@
 
     snprintf(buf, bufsize,=
 "%s/%s", srcdir, filename);
 }
+
+#endif
diff --git a/tests/unit_tests/ope=
nvpn/test_provider=2Ec b/tests/unit_tests/openvpn/test_provider=2Ec
index 0=
38b3cf=2E=2E9573f8c 100644
--- a/tests/unit_tests/openvpn/test_provider=2Ec=

+++ b/tests/unit_tests/openvpn/test_provider=2Ec
@@ -256,7 +256,7 @@
 
   =
  if (!mctx || EVP_DigestSignInit_ex(mctx, &pctx, mdname, NULL, NULL, pkey,=
 params) <=3D 0)
     {
-        fail_msg("Failed to initialize EVP_DigestS=
ignInit_ex()");
+        fail_msg("%s", "Failed to initialize EVP_DigestSig=
nInit_ex()");
         goto done;
     }
 
@@ -266,7 +266,7 @@
 
     if ((=
sig =3D test_calloc(1, siglen)) =3D=3D NULL)
     {
-        fail_msg("Out =
of memory");
+        fail_msg("%s", "Out of memory");
     }
     assert_i=
nt_equal(EVP_DigestSign(mctx, sig, &siglen, (uint8_t *)test_msg, strlen(tes=
t_msg)), 1);
 

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn=
/+/2405?usp=3Demail
To unsubscribe, or for help writing mail filters, visit=
 https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: n=
ewchange
Gerrit-Project: openvpn
Gerrit-Branch: release/2=2E7
Gerrit-Change=
-Id: Ifaebb8f5e7245c505a29c87f917f92bf16fa8027
Gerrit-Change-Number: 2405
G=
errit-PatchSet: 1
Gerrit-Owner: Frank Lichtenheld <frank@lichtenheld=2Ecom>=

Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: open=
vpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Arne =
Schwabe <arne-openvpn@rfc2549=2Eorg>

--8FRQbv/r8Ek=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Frank Lichtenheld would like =
Arne Schwabe to <strong>review</strong> this change=2E
</p><p><a href=3D"ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2405?usp=3Demail">View Change</a><=
/p><pre class=3D"blocks" style=3D"font-family: monospace,monospace; white-s=
pace: pre-wrap;">unit_tests: Fix build with CMocka 2=2E0=2E3 (2=2E7)<br><br=
>As seen in Fedora Rawhide builds=2E<br><br>- mock_assert type for line arg=
ument changed, make sure<br>  we avoid sign conversion errors=2E<br>- fail_=
msg doesn&#39;t seem to work without and VA_ARGS anymore=2E<br>  This might=
 or might not be a bug (the documentation hasn&#39;t<br>  changed, but work=
 around it either way)=2E<br><br>Change-Id: Ifaebb8f5e7245c505a29c87f917f92=
bf16fa8027<br>Signed-off-by: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&=
gt;<br>(cherry picked from commit 0ef03ce6abcdc821fd3e281505cffa2fa7cd1d73)=
<br>---<br>M tests/unit_tests/openvpn/mock_msg=2Ec<br>M tests/unit_tests/op=
envpn/test_common=2Eh<br>M tests/unit_tests/openvpn/test_provider=2Ec<br>3 =
files changed, 33 insertions(+), 10 deletions(-)<br><br></pre><pre class=3D=
"blocks" style=3D"font-family: monospace,monospace; white-space: pre-wrap;"=
>git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/05/2405/1=
</pre><pre style=3D"font-family: monospace,monospace; white-space: pre-wrap=
;"><span>diff --git a/tests/unit_tests/openvpn/mock_msg=2Ec b/tests/unit_te=
sts/openvpn/mock_msg=2Ec</span><br><span>index 8176d2a=2E=2E926c906 100644<=
/span><br><span>--- a/tests/unit_tests/openvpn/mock_msg=2Ec</span><br><span=
>+++ b/tests/unit_tests/openvpn/mock_msg=2Ec</span><br><span>@@ -25,19 +25,=
22 @@</span><br><span> #endif</span><br><span> </span><br><span> #include &=
lt;stdarg=2Eh&gt;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#inc=
lude &lt;stddef=2Eh&gt;</span><br><span> #include &lt;stdio=2Eh&gt;</span><=
br><span> #include &lt;stdlib=2Eh&gt;</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-#include &lt;setjmp=2Eh&gt;</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-#include &lt;stdint=2Eh&gt;</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-#ifndef NO_CMOCKA</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-#include &lt;cmocka=2Eh&gt;</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-#endif</span><br><span> </span><br><span> #=
include &quot;errlevel=2Eh&quot;</span><br><span> #include &quot;error=2Eh&=
quot;</span><br><span> #include &quot;mock_msg=2Eh&quot;</span><br><span> <=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+#ifndef NO_CMOCKA</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+#include &lt;stddef=2E=
h&gt;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#include &lt;s=
etjmp=2Eh&gt;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#inclu=
de &lt;stdint=2Eh&gt;</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+#include &lt;cmocka=2Eh&gt;</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#include =
&quot;test_common=2Eh&quot;</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+#endif</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</spa=
n><br><span> msglvl_t x_debug_level =3D 0; /* Default to (almost) no debugg=
ing output */</span><br><span> msglvl_t print_x_debug_level =3D 0;</span><b=
r><span> </span><br><span>@@ -106,7 +109,7 @@</span><br><span> void</span><=
br><span> assert_failed(const char *filename, int line, const char *conditi=
on)</span><br><span> {</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-    mock_assert(false, condition ? condition : &quot;&quot;, filename, lin=
e);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    mock_assert(=
false, condition ? condition : &quot;&quot;, filename, (ovpn_cmocka_line_t)=
line);</span><br><span>     /* Keep compiler happy=2E  Should not happen, m=
ock_assert() does not return */</span><br><span>     exit(1);</span><br><sp=
an> }</span><br><span>diff --git a/tests/unit_tests/openvpn/test_common=2Eh=
 b/tests/unit_tests/openvpn/test_common=2Eh</span><br><span>index fb070aa=
=2E=2Ecbead68 100644</span><br><span>--- a/tests/unit_tests/openvpn/test_co=
mmon=2Eh</span><br><span>+++ b/tests/unit_tests/openvpn/test_common=2Eh</sp=
an><br><span>@@ -20,6 +20,9 @@</span><br><span>  *  with this program; if n=
ot, see &lt;https://www=2Egnu=2Eorg/licenses/&gt;=2E</span><br><span>  */</=
span><br><span> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+#if=
ndef TEST_COMMON_H</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#=
define TEST_COMMON_H</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+</span><br><span> #include &lt;setjmp=2Eh&gt;</span><br><span> #include &l=
t;stdio=2Eh&gt;</span><br><span> #include &lt;stdlib=2Eh&gt;</span><br><spa=
n>@@ -31,6 +34,7 @@</span><br><span> </span><br><span> /* Do we use cmocka =
&lt; 2=2E0=2E0? */</span><br><span> #ifndef HAVE_CMOCKA_VERSION_H</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span> #define HAV=
E_OLD_CMOCKA_API 1</span><br><span> /* compat with various versions of cmoc=
ka=2Eh</span><br><span>  * Older versions have LargestIntegralType=2E Newer=
</span><br><span>@@ -48,6 +52,20 @@</span><br><span> #define expect_uint_va=
lue           expect_value</span><br><span> #define expect_check_data      =
     expect_check</span><br><span> #define cast_ptr_to_cmocka_value(x) (x)<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+typedef int ovpn_cmocka_line_t;</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+#else</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#inc=
lude &lt;cmocka_version=2Eh&gt;</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* hand=
le differences in different 2=2Ex versions */</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+#if CMOCKA_VERSION_INT &gt;=3D CM_VERSION_INT(2, =
0, 3)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+typedef size_t=
 ovpn_cmocka_line_t;</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+#else</span><br><span style=3D"color: hsl(120, 100%, 40%);">+typedef int o=
vpn_cmocka_line_t;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#=
endif</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><sp=
an> #endif</span><br><span> </span><br><span> /**</span><br><span>@@ -78,7 =
+96,7 @@</span><br><span>  * @param filename      name of the filename to r=
etrieve relative to the</span><br><span>  *                      unit test =
source directory</span><br><span>  */</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-void</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+static inline void</span><br><span> openvpn_test_get_srcdir_dir(char *buf,=
 size_t bufsize, const char *filename)</span><br><span> {</span><br><span> =
    const char *srcdir =3D getenv(&quot;srcdir&quot;);</span><br><span>@@ -=
93,3 +111,5 @@</span><br><span> </span><br><span>     snprintf(buf, bufsize=
, &quot;%s/%s&quot;, srcdir, filename);</span><br><span> }</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+#endif</span><br><span>diff --git a/tests/unit_tests/op=
envpn/test_provider=2Ec b/tests/unit_tests/openvpn/test_provider=2Ec</span>=
<br><span>index 038b3cf=2E=2E9573f8c 100644</span><br><span>--- a/tests/uni=
t_tests/openvpn/test_provider=2Ec</span><br><span>+++ b/tests/unit_tests/op=
envpn/test_provider=2Ec</span><br><span>@@ -256,7 +256,7 @@</span><br><span=
> </span><br><span>     if (!mctx || EVP_DigestSignInit_ex(mctx, &amp;pctx,=
 mdname, NULL, NULL, pkey, params) &lt;=3D 0)</span><br><span>     {</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-        fail_msg(&quot;Faile=
d to initialize EVP_DigestSignInit_ex()&quot;);</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+        fail_msg(&quot;%s&quot;, &quot;Failed t=
o initialize EVP_DigestSignInit_ex()&quot;);</span><br><span>         goto =
done;</span><br><span>     }</span><br><span> </span><br><span>@@ -266,7 +2=
66,7 @@</span><br><span> </span><br><span>     if ((sig =3D test_calloc(1, =
siglen)) =3D=3D NULL)</span><br><span>     {</span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-        fail_msg(&quot;Out of memory&quot;);</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+        fail_msg(&quot;%s&q=
uot;, &quot;Out of memory&quot;);</span><br><span>     }</span><br><span>  =
   assert_int_equal(EVP_DigestSign(mctx, sig, &amp;siglen, (uint8_t *)test_=
msg, strlen(test_msg)), 1);</span><br></pre><p>To view, visit <a href=3D"ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2405?usp=3Demail">change 2405</a>=
=2E To unsubscribe, or for help writing mail filters, visit <a href=3D"http=
s://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div it=
emscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itempr=
op=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D=
"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2405?usp=3Demail"/=
><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<div style=
=3D"display:none"> Gerrit-MessageType: newchange </div>
<div style=3D"displ=
ay:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Gerri=
t-Branch: release/2=2E7 </div>
<div style=3D"display:none"> Gerrit-Change-I=
d: Ifaebb8f5e7245c505a29c87f917f92bf16fa8027 </div>
<div style=3D"display:n=
one"> Gerrit-Change-Number: 2405 </div>
<div style=3D"display:none"> Gerrit=
-PatchSet: 1 </div>
<div style=3D"display:none"> Gerrit-Owner: Frank Lichte=
nheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> G=
errit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div=
 style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=
=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attenti=
on: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>

</body></html>
--8FRQbv/r8Ek=--


--===============4987416601343484335==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============4987416601343484335==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============4987416601343484335==--

