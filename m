Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4C41606A339
	for <openvpn-devel@archiver.kernel.org>; Tue,  8 Dec 2026 11:25:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=HNIStdbz;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=RoeunDja;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=aJpzhJt8;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=YnODzcBI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=dviOHcsL5Gmq3IDASEehn5gYLQE5TNyLn7lefIrVBb8=; b=HNIStdbz0PUswl/pqsIvng7sXZ
	dQPjALhiz/Fdty/6CpU3C4DhUNTF3j5osmHxUa/zQpACMaC/EPhOL3iZ81MDNGEJ7orj6TXlYXR3z
	bIwHfB2boVAUgQT9sb3KsTWy16Upk+jtaSjRe209JCA46oV7p9ieOaJE607UD1gMWtkw=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xatK4-000000000Ps-26wO;
	Tue, 08 Dec 2026 11:25:28 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xatK3-000000000Pl-10vE
 for openvpn-devel@lists.sourceforge.net;
 Tue, 08 Dec 2026 11:25:27 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=WV+nLwwY3RafxvbAZku3GqZZFCjT0PTxEaBZkU02e64=; b=RoeunDjaUL8gzTOrxIPDhDFtJT
 yPax3ctgOFYg99ZrjmsYINdPu6PeDTQ0MA9+k+xgqQw35mkng1b8V9XauQptrW0ycDzPaRN8MN2bI
 RRwMCVKIqepR+C0cbYzyQoIyR1s76tnZ1fLpPs0M8pss/foqVlMiH1Lswqn89GJ/BTnI=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=WV+nLwwY3RafxvbAZku3GqZZFCjT0PTxEaBZkU02e64=; b=aJpzhJt8E9AY/2GaAqJBQ5OhDp
 gkUUPkO+oug8dMoQLDr9onvtKNl0dzDLqfml+Z//ecR8NCCKnbOF0EYgvjOZScw62nQVtuvun8qs6
 wvjsy9MAyTs6o3+0p+S0oWYazViJeJ+wMW43h0vuRnmQZnjc8LwvgG61f5nA7ICLx9cU=;
Received: from mail-wr1-f50.google.com ([209.85.221.50])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xatK1-0000000016x-21XJ for openvpn-devel@lists.sourceforge.net;
 Tue, 08 Dec 2026 11:25:27 +0000
Received: by mail-wr1-f50.google.com with SMTP id
 ffacd0b85a97d-4deb7e5518aso340750f8f.2
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 08 Dec 2026 03:25:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796729119; x=1797333919; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=WV+nLwwY3RafxvbAZku3GqZZFCjT0PTxEaBZkU02e64=;
 b=YnODzcBI1t8msF0qmJ0fPiaucm24q1eHMUf7kMD67K5H7bLGrtRQ2lHnqv5Okpm6Jn
 ZHMybsKXp0ysJayUBAPDHKGsE6PwpTK45VIbIcPlB/giw29QhVrF0NkXUzHQTRpX7noO
 UwlrXPwzCfCU0cJtpRSkhMAqtbznvrIdw+/WWWEMba3R150pG6Emb6yX+j9w3QuLkQbp
 SCV+1xT+y+gbTRs6Goevswj+iYOnAMEsi2fnwDP5fj7PXBkPhf0GUYHP/c6J7bWea5GQ
 OTqbkqZfCqtZOtEuH7t0k62Qt+sflX5OlVe+pK6RvkzwtTveMZLi9jpLxAwPDIimLHMx
 L4Wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796729119; x=1797333919;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=WV+nLwwY3RafxvbAZku3GqZZFCjT0PTxEaBZkU02e64=;
 b=VO0Fk4eRbhmMi227SOTL3x611O1SKHsItp2e4bGscl53FcjAcKHs++BFAnS+HhNc+I
 VfR0uyR+Hnxo2xVyNg6k2CDTOkn+ANBFLdX7ukJy1Y6EFX8gobfGZYf/XXZHyt/+bw/J
 pJ8EQN094imb0ogq0Og2YsP0iaKQgHTL+BnvcS3GOgXwvRd/lcQ6B71h5uznhaM9nawF
 ieSaivCRYF1b6n08ervx5/PUVna1YwNVx0X632BFwm5UGSV9VApYt//dvubT6+iKsgYF
 oaj/fzF6+mIU6NPAEG3BdqxOU6D/pSo365TMgJVcI8+G+vWQ3JjOnAAimYooazsfYWl1
 bT5w==
X-Forwarded-Encrypted: i=1;
 AL+hErHfGWyjG3fXx1qMu1hCqeuN6YMiSztJWbr0d5nvmoPy2A9x/bAmUjtkMMrTfc0XUg+NLtILSNbsjHBiu/7C@lists.sourceforge.net
X-Gm-Message-State: AB4q+uHp6xWUa+dj/hHRPO80Vp2dooagpzW8naD+rHMp/GRvEIMDq3OB
 zwmYXBbDRxCqCp1+kbekO/K6i8081QZ3M1pNv7qqgr3icHy4IjV7QJKRBTCkM2sspvxy4yyFdSt
 IdVhjGes01UgcmdoteBUr0URZNquSYCCdYocjDMLlPGmMLV7Heie8v2saN9csyvsR1uJk
X-Gm-Gg: AZFdTZcfTmX15iAqT5/8UGUCrqyqkfecI9MO9LDUL8AQO+1goKe+PIthLUOHGoee0gj
 f2WIhbYCEE9AgQoNzBuJinAYbEK7yyvdZ/3dXSGPwDOvk6vsaP80PzLrIhSK3l9J2nEDm8bi1WQ
 3AjiOSDWfjb5I2GFshUoq482tLaR9+pfdA3i0zViQf/M16ZAqM0pGJcaKSWbTwWurEw+uv7tqKF
 ZoSrlBijZ/WajB1z+JSopjy/+HtTtcEu1sRpCN5Xo9/TDicJ10yTvzFi2gFwF10VVHSUcjd9Yw4
 NZbD4qMwbZKUIikwEwxBwu8tSljHY/2cjLJQ4HgKyG2lcMjqyEJsdZdSagMZ8dJS0zDNBWtjv18
 HdjxdSO09DB2xzRHmBK9cToZnZCJUXD5kuTjhcgDxuUBEj3SRoDbb17kLa6KkVKyTEenNpogmxB
 oH83SohnsIy2nDj05Ql24QWxLmULhdDKkNSi5m9FyeZY2qT1Zi6gtN8lcHnjF+htxnbKx7IfYLe
 PlQJOEbBtWXO0A3EPHwTJC40lH5PJTgQkA0KhEx5FzUvlH98Iat8qjZE7whY3U9oABRYmknKjos
 i5XarZeCzlPn14B0ajGl88L1n2HsgDrC+FpkLfMQq+T6fobhGk7u5XUiVw/oE9ndwxyoLmad2qu
 v89mRY/rb3H2kqkecO/yI1+uuFHWO/LXRigAKYmTRFS5xY/NcLDcIgSEiIi9r3UGdneO7rK4wbu
 SmjLg9YBCO9ihdNQ==
X-Received: by 2002:a05:6000:29ca:b0:4cd:b144:5cfc with SMTP id
 ffacd0b85a97d-4d1ea1d5f47mr20150878f8f.33.1796729118560; 
 Tue, 08 Dec 2026 03:25:18 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d16e1a59a3sm31277382f8f.7.2026.12.08.03.25.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 03:25:18 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 8 Dec 2026 11:25:17 +0000
To: Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: merged
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: Ifaebb8f5e7245c505a29c87f917f92bf16fa8027
X-Gerrit-Change-Number: 2405
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2405?usp=email>
X-Gerrit-Commit: c2306c70d08ddee99dc3e9bb5ed8fad384d7d890
In-Reply-To: <gerrit.1796306907000.Ifaebb8f5e7245c505a29c87f917f92bf16fa8027@gerrit.openvpn.net>
References: <gerrit.1796306907000.Ifaebb8f5e7245c505a29c87f917f92bf16fa8027@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MzA2OTA3MDAwLklmYWViYjhmNWU3MjQ1YzUwNWEyOWM4N2Y5MTdmOTJiZjE2ZmE4MDI3QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <b6193ce20425ea560a389338c7d73603f1128e8b-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xatK1-0000000016x-21XJ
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
From: "Gert Doering \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: gert@greenie.muc.de, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net, frank@lichtenheld.com
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============8369732585886755995=="
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============8369732585886755995==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="9XsBqIsE1+c="; charset=UTF-8

--9XsBqIsE1+c=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has submitted this change=2E ( https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2405?usp=3Demail )

Change subject: unit_tests: Fix build with =
CMocka 2=2E0=2E3 (2=2E7)
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E

unit_tests: Fix build with CMocka 2=2E0=2E3 (2=2E7)

As seen =
in Fedora Rawhide builds=2E

- mock_assert type for line argument changed, =
make sure
  we avoid sign conversion errors=2E
- fail_msg doesn't seem to w=
ork without and VA_ARGS anymore=2E
  This might or might not be a bug (the =
documentation hasn't
  changed, but work around it either way)=2E

Change-I=
d: Ifaebb8f5e7245c505a29c87f917f92bf16fa8027
Signed-off-by: Frank Lichtenhe=
ld <frank@lichtenheld=2Ecom>
Acked-by: Razvan Cojocaru <razvanc@mailbox=2Eo=
rg>
Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2405
(cherry pic=
ked from commit 0ef03ce6abcdc821fd3e281505cffa2fa7cd1d73)
Message-Id: <2026=
1207212739=2E20826-1-gert@greenie=2Emuc=2Ede>
URL: https://www=2Email-archi=
ve=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/msg42529=2Ehtml
Signed-off=
-by: Gert Doering <gert@greenie=2Emuc=2Ede>
---
M tests/unit_tests/openvpn/=
mock_msg=2Ec
M tests/unit_tests/openvpn/test_common=2Eh
M tests/unit_tests/=
openvpn/test_provider=2Ec
3 files changed, 33 insertions(+), 10 deletions(-=
)




diff --git a/tests/unit_tests/openvpn/mock_msg=2Ec b/tests/unit_tests=
/openvpn/mock_msg=2Ec
index 8176d2a=2E=2E926c906 100644
--- a/tests/unit_te=
sts/openvpn/mock_msg=2Ec
+++ b/tests/unit_tests/openvpn/mock_msg=2Ec
@@ -25=
,19 +25,22 @@
 #endif
 
 #include <stdarg=2Eh>
-#include <stddef=2Eh>
 #inc=
lude <stdio=2Eh>
 #include <stdlib=2Eh>
-#include <setjmp=2Eh>
-#include <s=
tdint=2Eh>
-#ifndef NO_CMOCKA
-#include <cmocka=2Eh>
-#endif
 
 #include "e=
rrlevel=2Eh"
 #include "error=2Eh"
 #include "mock_msg=2Eh"
 
+#ifndef NO_C=
MOCKA
+#include <stddef=2Eh>
+#include <setjmp=2Eh>
+#include <stdint=2Eh>
=
+#include <cmocka=2Eh>
+
+#include "test_common=2Eh"
+#endif
+
 msglvl_t x_=
debug_level =3D 0; /* Default to (almost) no debugging output */
 msglvl_t =
print_x_debug_level =3D 0;
 
@@ -106,7 +109,7 @@
 void
 assert_failed(const=
 char *filename, int line, const char *condition)
 {
-    mock_assert(false=
, condition ? condition : "", filename, line);
+    mock_assert(false, cond=
ition ? condition : "", filename, (ovpn_cmocka_line_t)line);
     /* Keep c=
ompiler happy=2E  Should not happen, mock_assert() does not return */
     =
exit(1);
 }
diff --git a/tests/unit_tests/openvpn/test_common=2Eh b/tests/u=
nit_tests/openvpn/test_common=2Eh
index fb070aa=2E=2Ecbead68 100644
--- a/t=
ests/unit_tests/openvpn/test_common=2Eh
+++ b/tests/unit_tests/openvpn/test=
_common=2Eh
@@ -20,6 +20,9 @@
  *  with this program; if not, see <https://=
www=2Egnu=2Eorg/licenses/>=2E
  */
 
+#ifndef TEST_COMMON_H
+#define TEST_C=
OMMON_H
+
 #include <setjmp=2Eh>
 #include <stdio=2Eh>
 #include <stdlib=2E=
h>
@@ -31,6 +34,7 @@
 
 /* Do we use cmocka < 2=2E0=2E0? */
 #ifndef HAVE_C=
MOCKA_VERSION_H
+
 #define HAVE_OLD_CMOCKA_API 1
 /* compat with various ve=
rsions of cmocka=2Eh
  * Older versions have LargestIntegralType=2E Newer
@=
@ -48,6 +52,20 @@
 #define expect_uint_value           expect_value
 #defin=
e expect_check_data           expect_check
 #define cast_ptr_to_cmocka_valu=
e(x) (x)
+
+typedef int ovpn_cmocka_line_t;
+
+#else
+
+#include <cmocka_ve=
rsion=2Eh>
+
+/* handle differences in different 2=2Ex versions */
+#if CMO=
CKA_VERSION_INT >=3D CM_VERSION_INT(2, 0, 3)
+typedef size_t ovpn_cmocka_li=
ne_t;
+#else
+typedef int ovpn_cmocka_line_t;
+#endif
+
 #endif
 
 /**
@@ -=
78,7 +96,7 @@
  * @param filename      name of the filename to retrieve rel=
ative to the
  *                      unit test source directory
  */
-void=

+static inline void
 openvpn_test_get_srcdir_dir(char *buf, size_t bufsize=
, const char *filename)
 {
     const char *srcdir =3D getenv("srcdir");
@@=
 -93,3 +111,5 @@
 
     snprintf(buf, bufsize, "%s/%s", srcdir, filename);
=
 }
+
+#endif
diff --git a/tests/unit_tests/openvpn/test_provider=2Ec b/test=
s/unit_tests/openvpn/test_provider=2Ec
index 038b3cf=2E=2E9573f8c 100644
--=
- a/tests/unit_tests/openvpn/test_provider=2Ec
+++ b/tests/unit_tests/openv=
pn/test_provider=2Ec
@@ -256,7 +256,7 @@
 
     if (!mctx || EVP_DigestSign=
Init_ex(mctx, &pctx, mdname, NULL, NULL, pkey, params) <=3D 0)
     {
-    =
    fail_msg("Failed to initialize EVP_DigestSignInit_ex()");
+        fail=
_msg("%s", "Failed to initialize EVP_DigestSignInit_ex()");
         goto d=
one;
     }
 
@@ -266,7 +266,7 @@
 
     if ((sig =3D test_calloc(1, siglen=
)) =3D=3D NULL)
     {
-        fail_msg("Out of memory");
+        fail_ms=
g("%s", "Out of memory");
     }
     assert_int_equal(EVP_DigestSign(mctx,=
 sig, &siglen, (uint8_t *)test_msg, strlen(test_msg)), 1);
 

-- 
To view, =
visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2405?usp=3Demail
To unsubs=
cribe, or for help writing mail filters, visit https://gerrit=2Eopenvpn=2En=
et/settings?usp=3Demail

Gerrit-MessageType: merged
Gerrit-Project: openvpn=

Gerrit-Branch: release/2=2E7
Gerrit-Change-Id: Ifaebb8f5e7245c505a29c87f91=
7f92bf16fa8027
Gerrit-Change-Number: 2405
Gerrit-PatchSet: 2
Gerrit-Owner: =
Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: Arne Schwabe <=
arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@=
mailbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=
=2Enet>

--9XsBqIsE1+c=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>submitted</strong> this change=2E</p><p><a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2405?usp=3Demail">View Change</a></p><div style=3D"w=
hite-space:pre-wrap"></div><pre class=3D"blocks" style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;">unit_tests: Fix build with CMocka =
2=2E0=2E3 (2=2E7)<br><br>As seen in Fedora Rawhide builds=2E<br><br>- mock_=
assert type for line argument changed, make sure<br>  we avoid sign convers=
ion errors=2E<br>- fail_msg doesn&#39;t seem to work without and VA_ARGS an=
ymore=2E<br>  This might or might not be a bug (the documentation hasn&#39;=
t<br>  changed, but work around it either way)=2E<br><br>Change-Id: Ifaebb8=
f5e7245c505a29c87f917f92bf16fa8027<br>Signed-off-by: Frank Lichtenheld &lt;=
frank@lichtenheld=2Ecom&gt;<br>Acked-by: Razvan Cojocaru &lt;razvanc@mailbo=
x=2Eorg&gt;<br>Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2405<=
br>(cherry picked from commit 0ef03ce6abcdc821fd3e281505cffa2fa7cd1d73)<br>=
Message-Id: &lt;20261207212739=2E20826-1-gert@greenie=2Emuc=2Ede&gt;<br>URL=
: https://www=2Email-archive=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/=
msg42529=2Ehtml<br>Signed-off-by: Gert Doering &lt;gert@greenie=2Emuc=2Ede&=
gt;<br>---<br>M tests/unit_tests/openvpn/mock_msg=2Ec<br>M tests/unit_tests=
/openvpn/test_common=2Eh<br>M tests/unit_tests/openvpn/test_provider=2Ec<br=
>3 files changed, 33 insertions(+), 10 deletions(-)<br><br></pre>
<pre styl=
e=3D"font-family: monospace,monospace; white-space: pre-wrap;"><span>diff -=
-git a/tests/unit_tests/openvpn/mock_msg=2Ec b/tests/unit_tests/openvpn/moc=
k_msg=2Ec</span><br><span>index 8176d2a=2E=2E926c906 100644</span><br><span=
>--- a/tests/unit_tests/openvpn/mock_msg=2Ec</span><br><span>+++ b/tests/un=
it_tests/openvpn/mock_msg=2Ec</span><br><span>@@ -25,19 +25,22 @@</span><br=
><span> #endif</span><br><span> </span><br><span> #include &lt;stdarg=2Eh&g=
t;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#include &lt;stddef=
=2Eh&gt;</span><br><span> #include &lt;stdio=2Eh&gt;</span><br><span> #incl=
ude &lt;stdlib=2Eh&gt;</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-#include &lt;setjmp=2Eh&gt;</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-#include &lt;stdint=2Eh&gt;</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-#ifndef NO_CMOCKA</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-#include &lt;cmocka=2Eh&gt;</span><br><span style=3D"color: hsl(0,=
 100%, 40%);">-#endif</span><br><span> </span><br><span> #include &quot;err=
level=2Eh&quot;</span><br><span> #include &quot;error=2Eh&quot;</span><br><=
span> #include &quot;mock_msg=2Eh&quot;</span><br><span> </span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+#ifndef NO_CMOCKA</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+#include &lt;stddef=2Eh&gt;</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+#include &lt;setjmp=2Eh&gt;</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+#include &lt;stdint=2Eh=
&gt;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#include &lt;cm=
ocka=2Eh&gt;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+#include &quot;test_common=
=2Eh&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#endif</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span> msgl=
vl_t x_debug_level =3D 0; /* Default to (almost) no debugging output */</sp=
an><br><span> msglvl_t print_x_debug_level =3D 0;</span><br><span> </span><=
br><span>@@ -106,7 +109,7 @@</span><br><span> void</span><br><span> assert_=
failed(const char *filename, int line, const char *condition)</span><br><sp=
an> {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    mock_assert(=
false, condition ? condition : &quot;&quot;, filename, line);</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    mock_assert(false, condition =
? condition : &quot;&quot;, filename, (ovpn_cmocka_line_t)line);</span><br>=
<span>     /* Keep compiler happy=2E  Should not happen, mock_assert() does=
 not return */</span><br><span>     exit(1);</span><br><span> }</span><br><=
span>diff --git a/tests/unit_tests/openvpn/test_common=2Eh b/tests/unit_tes=
ts/openvpn/test_common=2Eh</span><br><span>index fb070aa=2E=2Ecbead68 10064=
4</span><br><span>--- a/tests/unit_tests/openvpn/test_common=2Eh</span><br>=
<span>+++ b/tests/unit_tests/openvpn/test_common=2Eh</span><br><span>@@ -20=
,6 +20,9 @@</span><br><span>  *  with this program; if not, see &lt;https:/=
/www=2Egnu=2Eorg/licenses/&gt;=2E</span><br><span>  */</span><br><span> </s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+#ifndef TEST_COMMON_H<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+#define TEST_COMMON_=
H</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span> =
#include &lt;setjmp=2Eh&gt;</span><br><span> #include &lt;stdio=2Eh&gt;</sp=
an><br><span> #include &lt;stdlib=2Eh&gt;</span><br><span>@@ -31,6 +34,7 @@=
</span><br><span> </span><br><span> /* Do we use cmocka &lt; 2=2E0=2E0? */<=
/span><br><span> #ifndef HAVE_CMOCKA_VERSION_H</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+</span><br><span> #define HAVE_OLD_CMOCKA_API 1<=
/span><br><span> /* compat with various versions of cmocka=2Eh</span><br><s=
pan>  * Older versions have LargestIntegralType=2E Newer</span><br><span>@@=
 -48,6 +52,20 @@</span><br><span> #define expect_uint_value           expec=
t_value</span><br><span> #define expect_check_data           expect_check</=
span><br><span> #define cast_ptr_to_cmocka_value(x) (x)</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+typedef int ovpn_cmocka_line_t;</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+#else</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+#include &lt;cmocka_ver=
sion=2Eh&gt;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+/* handle differences in d=
ifferent 2=2Ex versions */</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+#if CMOCKA_VERSION_INT &gt;=3D CM_VERSION_INT(2, 0, 3)</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+typedef size_t ovpn_cmocka_line_t=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#else</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+typedef int ovpn_cmocka_line_t;<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+</span><br><span> #endif</span><b=
r><span> </span><br><span> /**</span><br><span>@@ -78,7 +96,7 @@</span><br>=
<span>  * @param filename      name of the filename to retrieve relative to=
 the</span><br><span>  *                      unit test source directory</s=
pan><br><span>  */</span><br><span style=3D"color: hsl(0, 100%, 40%);">-voi=
d</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static inline void=
</span><br><span> openvpn_test_get_srcdir_dir(char *buf, size_t bufsize, co=
nst char *filename)</span><br><span> {</span><br><span>     const char *src=
dir =3D getenv(&quot;srcdir&quot;);</span><br><span>@@ -93,3 +111,5 @@</spa=
n><br><span> </span><br><span>     snprintf(buf, bufsize, &quot;%s/%s&quot;=
, srcdir, filename);</span><br><span> }</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+#endif</span><br><span>diff --git a/tests/unit_tests/openvpn/test_provider=
=2Ec b/tests/unit_tests/openvpn/test_provider=2Ec</span><br><span>index 038=
b3cf=2E=2E9573f8c 100644</span><br><span>--- a/tests/unit_tests/openvpn/tes=
t_provider=2Ec</span><br><span>+++ b/tests/unit_tests/openvpn/test_provider=
=2Ec</span><br><span>@@ -256,7 +256,7 @@</span><br><span> </span><br><span>=
     if (!mctx || EVP_DigestSignInit_ex(mctx, &amp;pctx, mdname, NULL, NULL=
, pkey, params) &lt;=3D 0)</span><br><span>     {</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-        fail_msg(&quot;Failed to initialize EVP=
_DigestSignInit_ex()&quot;);</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+        fail_msg(&quot;%s&quot;, &quot;Failed to initialize EVP_Di=
gestSignInit_ex()&quot;);</span><br><span>         goto done;</span><br><sp=
an>     }</span><br><span> </span><br><span>@@ -266,7 +266,7 @@</span><br><=
span> </span><br><span>     if ((sig =3D test_calloc(1, siglen)) =3D=3D NUL=
L)</span><br><span>     {</span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-        fail_msg(&quot;Out of memory&quot;);</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+        fail_msg(&quot;%s&quot;, &quot;Out of =
memory&quot;);</span><br><span>     }</span><br><span>     assert_int_equal=
(EVP_DigestSign(mctx, sig, &amp;siglen, (uint8_t *)test_msg, strlen(test_ms=
g)), 1);</span><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eopen=
vpn=2Enet/c/openvpn/+/2405?usp=3Demail">change 2405</a>=2E To unsubscribe, =
or for help writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=
=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"=
http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemty=
pe=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https:=
//gerrit=2Eopenvpn=2Enet/c/openvpn/+/2405?usp=3Demail"/><meta itemprop=3D"n=
ame" content=3D"View Change"/></div></div>

<div style=3D"display:none"> Ge=
rrit-MessageType: merged </div>
<div style=3D"display:none"> Gerrit-Project=
: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: release/2=2E7 =
</div>
<div style=3D"display:none"> Gerrit-Change-Id: Ifaebb8f5e7245c505a29=
c87f917f92bf16fa8027 </div>
<div style=3D"display:none"> Gerrit-Change-Numb=
er: 2405 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 2 </div>
<div=
 style=3D"display:none"> Gerrit-Owner: Frank Lichtenheld &lt;frank@lichtenh=
eld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Sch=
wabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none">=
 Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>=

<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@li=
sts=2Esourceforge=2Enet&gt; </div>

</body></html>
--9XsBqIsE1+c=--


--===============8369732585886755995==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============8369732585886755995==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============8369732585886755995==--

