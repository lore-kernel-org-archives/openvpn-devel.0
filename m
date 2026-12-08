Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3902E606A681
	for <openvpn-devel@archiver.kernel.org>; Tue,  8 Dec 2026 11:25:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=BDefVRMu;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=MNNJYA0O;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=KslQivD9;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=K/8X4bea
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=7T+v7MoqpMn2Kt1ci5ZtVkIgStB2lYpu4Oe0FU2p/Tc=; b=BDefVRMuyMmSJX/AD2o3skmvf5
	KvW80oFpoX0BZxAr3Cbelfh9Rm0lquwz1jp/XPVAjvXs7+rUPrGI4dHW6veXUYigwEWEI2HIzNS0B
	2ZpG5eveL00OSyju4nGSgZdPKpAMszD7NXLiKbW9rwhp9BHkvqVehnK91+fs2zOKOM1A=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xatK3-000000003NS-3tju;
	Tue, 08 Dec 2026 11:25:27 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xatK2-000000003NL-2pXq
 for openvpn-devel@lists.sourceforge.net;
 Tue, 08 Dec 2026 11:25:26 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=/JLGhtXCUss8r0l9kAuLSktJtQAteVlWy9tAi2+cTcI=; b=MNNJYA0OuyezOT1S+qD1AMnb7+
 xaEoBQmNVfhuyDgJEJikb03/fXvYlLOY46RzSgyDRpn3CJDMDft7qrM9TdQkQJrwp+8fMzkDkjSaN
 sE0lDTJGmqfCyMpimfNuPvfvINxXKoLrkjTEkihNqvOjA8DYfgR2l3dcFDf1s6DzXAiU=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=/JLGhtXCUss8r0l9kAuLSktJtQAteVlWy9tAi2+cTcI=; b=KslQivD98h8mO3cM7vm+7TS6Jj
 u6K4j7HAW/TUcz5882VtWH3dTlMgGISNg5HLMniR0E7EwS8OaR+hDXpeCZNJmENu3xc0aUbXJwHnY
 9jLdTaAnq4QYj4ACSMj94vZ4yFgvKs69DbhR3qpvYbMKbJ+DmDtDiILrFFHs2g69NPHE=;
Received: from mail-wr1-f43.google.com ([209.85.221.43])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xatK0-0000000016w-2n9d for openvpn-devel@lists.sourceforge.net;
 Tue, 08 Dec 2026 11:25:26 +0000
Received: by mail-wr1-f43.google.com with SMTP id
 ffacd0b85a97d-4deb7e5518aso340735f8f.2
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 08 Dec 2026 03:25:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796729118; x=1797333918; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=/JLGhtXCUss8r0l9kAuLSktJtQAteVlWy9tAi2+cTcI=;
 b=K/8X4bearGJvJnT/lrWb2KuFvh4ykYuJxdbpplpZtnLtvTBa8fRQObjBtPsbUeYFhl
 mcr5yr7AHb35Soo3O0SkFYA0HCt9pLmNAOFBxrUo8GzeUjBOnmgSFJljq0FUlWec2Ure
 XJVJlzw3VtWHnk/EEtCeEd7YSGxOnUGiVCjCqwdt+NhX+RAk8WQhqirOwZDITcM9dTEg
 ehCaxH0oYVyyqeTh+7vcti7EkiVZP9iq6+1fU7d3t7N9AiB/OZNhG4SGXKdSWNzZF+9p
 IXpALJ5fpClQ/4wlrZK5zx7SUILVP5kCHL8NKPZh/Q7Ib842odzUGI2o7hgej06pbpvG
 00kQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796729118; x=1797333918;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=/JLGhtXCUss8r0l9kAuLSktJtQAteVlWy9tAi2+cTcI=;
 b=c8ApxMTGMk5lv5FtyymtNDkXu8ByhPbJmUjkKJ7bg/Seho+liW7Hk/LATQ3AnR03Rr
 phz8kUAByx8GNdM7JP/ykl27NygFUBJSAvAA2f4Ia2Hb3bT+PQ2tsQW+oNoVJNDz63wD
 ANvI46p23rQG+XBnoGgW1ZbGhlNBh1b5owRBLiwdvex0S5AjF2HZquRxbV6gJirApWMe
 QZxFbVyL+yfIIkszeoGlj3fXC0TCuo2+S/tsdHFUNJjKobfOXL3aRzxLXCYYJyLS0+R7
 zGAPv6t/0Sx2DaaveL7ahSXHrEOCXz+SvjgyT0eF8CRiPAAZNlUREqps13e6QDcXLmee
 RwTw==
X-Gm-Message-State: AB4q+uEMTPPoQN29bTt3E4naLWK+QgQLb4SGud+jj5/91EgglNxSGHi9
 i5RI551+VOekIRHlDNSAtEuOB21LkG26M/OMX+v9cLSfJ1fUOtJH6BrzVrWTFcgDxVH0Qy3oYH1
 LMBVuiflnIfusiJCAE+dHD0HM6iMe/W8giCCip7s4/QLB9KwoLGPxOxjEnNFwEswDlIAu
X-Gm-Gg: AZFdTZe7pdlOnckXpx7sxF7NDPs9o1Ne4aFQBmLIf3MiIp2b9ouIPmWDgqH1gojijMd
 kZHka3SeIl25k/PyVUexNu0fmXsX/VsM21QvmzREYzhnEmCZ9L7ogEPUz6EYQpsZ9qcn+jveGqa
 dK3m59ieUNXQiHCAsGBWTIm/19k7NWGw3Cm3MSYuHkPPK3lL4Rw+YMBQDhrgj+KgZPktJ0MBhbm
 exQEL6cbkgEaEw6iqpnTUQZBVcSdd9XaPpbyu5P9wKEy2ANCK3wXWg7xSgNOF7GE5PYi4/Gm0Pu
 wohmUsD9mv+NwZqSyPBBFTRL1xRRcZ2ON8tqOVDy42iGkhDq16KmH1ehmh677i1goxrgsQmHp8r
 RSSoLrACmGBE0TpdJkYnenC3ABZ62hTXmIlQPXjV6nPsDHuhq4QwOEIku6qkGer3Vg0JpghihUY
 bg8QyYb4jKYmbb3sP2OvCMBjFLV/NfzDE5sRXOi5uu8s3dUjHRqvUnuExBpzg8KNUr70wycNhDV
 PqCtdWXVAUp5kTZdQzyM4Y8I9G/+m5pwXAr78Ag9vNsWDwy6RCcmpp5qIES56oJTkAIcv4jLtc3
 4FyUk0FTOhsMU2KLEWg3AcVhHeFF6Iy+H2xWZ4H8d3Wsby4fxIuikGGlQHUr6D/pHHzHikBPePA
 pZfbWWJiJty81cGUGdal1HwrhC0giguOznhkBCRmCsSmIe0EPJujqM2mORcrKO53xQr2HRTt2Q4
 3VGSujSPyDYIuERBEnd+hHfDwZh83siqreM9Q=
X-Received: by 2002:a05:6000:2008:b0:4ab:7c3:101 with SMTP id
 ffacd0b85a97d-4d1e974df09mr26654295f8f.22.1796729117834; 
 Tue, 08 Dec 2026 03:25:17 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d17435e113sm31114316f8f.52.2026.12.08.03.25.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 03:25:17 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 8 Dec 2026 11:25:16 +0000
To: Frank Lichtenheld <frank@lichtenheld.com>,
 =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: Ifaebb8f5e7245c505a29c87f917f92bf16fa8027
X-Gerrit-Change-Number: 2405
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2405?usp=email>
X-Gerrit-Commit: c2306c70d08ddee99dc3e9bb5ed8fad384d7d890
In-Reply-To: <gerrit.1796306907000.Ifaebb8f5e7245c505a29c87f917f92bf16fa8027@gerrit.openvpn.net>
References: <gerrit.1796306907000.Ifaebb8f5e7245c505a29c87f917f92bf16fa8027@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MzA2OTA3MDAwLklmYWViYjhmNWU3MjQ1YzUwNWEyOWM4N2Y5MTdmOTJiZjE2ZmE4MDI3QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <b6193ce20425ea560a389338c7d73603f1128e8b-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xatK0-0000000016w-2n9d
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
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============2207981998093133644=="
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2207981998093133644==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="k3VzquMFsCI="; charset=UTF-8

--k3VzquMFsCI=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has uploaded a new patch set (#2) to the change originally cre=
ated by Frank Lichtenheld=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2=
405?usp=3Demail )

The following approvals got outdated and were removed:
C=
ode-Review+2 by R=C4=83zvan Cojocaru


Change subject: unit_tests: Fix buil=
d with CMocka 2=2E0=2E3 (2=2E7)
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E

unit_tests: Fix build with CMocka 2=2E0=2E3 (2=2E7)

As=
 seen in Fedora Rawhide builds=2E

- mock_assert type for line argument cha=
nged, make sure
  we avoid sign conversion errors=2E
- fail_msg doesn't see=
m to work without and VA_ARGS anymore=2E
  This might or might not be a bug=
 (the documentation hasn't
  changed, but work around it either way)=2E

Ch=
ange-Id: Ifaebb8f5e7245c505a29c87f917f92bf16fa8027
Signed-off-by: Frank Lic=
htenheld <frank@lichtenheld=2Ecom>
Acked-by: Razvan Cojocaru <razvanc@mailb=
ox=2Eorg>
Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2405
(cher=
ry picked from commit 0ef03ce6abcdc821fd3e281505cffa2fa7cd1d73)
Message-Id:=
 <20261207212739=2E20826-1-gert@greenie=2Emuc=2Ede>
URL: https://www=2Email=
-archive=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/msg42529=2Ehtml
Sign=
ed-off-by: Gert Doering <gert@greenie=2Emuc=2Ede>
---
M tests/unit_tests/op=
envpn/mock_msg=2Ec
M tests/unit_tests/openvpn/test_common=2Eh
M tests/unit_=
tests/openvpn/test_provider=2Ec
3 files changed, 33 insertions(+), 10 delet=
ions(-)


  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/change=
s/05/2405/2

diff --git a/tests/unit_tests/openvpn/mock_msg=2Ec b/tests/uni=
t_tests/openvpn/mock_msg=2Ec
index 8176d2a=2E=2E926c906 100644
--- a/tests/=
unit_tests/openvpn/mock_msg=2Ec
+++ b/tests/unit_tests/openvpn/mock_msg=2Ec=

@@ -25,19 +25,22 @@
 #endif
 
 #include <stdarg=2Eh>
-#include <stddef=2Eh=
>
 #include <stdio=2Eh>
 #include <stdlib=2Eh>
-#include <setjmp=2Eh>
-#inc=
lude <stdint=2Eh>
-#ifndef NO_CMOCKA
-#include <cmocka=2Eh>
-#endif
 
 #inc=
lude "errlevel=2Eh"
 #include "error=2Eh"
 #include "mock_msg=2Eh"
 
+#ifnd=
ef NO_CMOCKA
+#include <stddef=2Eh>
+#include <setjmp=2Eh>
+#include <stdin=
t=2Eh>
+#include <cmocka=2Eh>
+
+#include "test_common=2Eh"
+#endif
+
 msgl=
vl_t x_debug_level =3D 0; /* Default to (almost) no debugging output */
 ms=
glvl_t print_x_debug_level =3D 0;
 
@@ -106,7 +109,7 @@
 void
 assert_faile=
d(const char *filename, int line, const char *condition)
 {
-    mock_asser=
t(false, condition ? condition : "", filename, line);
+    mock_assert(fals=
e, condition ? condition : "", filename, (ovpn_cmocka_line_t)line);
     /*=
 Keep compiler happy=2E  Should not happen, mock_assert() does not return *=
/
     exit(1);
 }
diff --git a/tests/unit_tests/openvpn/test_common=2Eh b/=
tests/unit_tests/openvpn/test_common=2Eh
index fb070aa=2E=2Ecbead68 100644
=
--- a/tests/unit_tests/openvpn/test_common=2Eh
+++ b/tests/unit_tests/openv=
pn/test_common=2Eh
@@ -20,6 +20,9 @@
  *  with this program; if not, see <h=
ttps://www=2Egnu=2Eorg/licenses/>=2E
  */
 
+#ifndef TEST_COMMON_H
+#define=
 TEST_COMMON_H
+
 #include <setjmp=2Eh>
 #include <stdio=2Eh>
 #include <st=
dlib=2Eh>
@@ -31,6 +34,7 @@
 
 /* Do we use cmocka < 2=2E0=2E0? */
 #ifndef=
 HAVE_CMOCKA_VERSION_H
+
 #define HAVE_OLD_CMOCKA_API 1
 /* compat with var=
ious versions of cmocka=2Eh
  * Older versions have LargestIntegralType=2E =
Newer
@@ -48,6 +52,20 @@
 #define expect_uint_value           expect_value
=
 #define expect_check_data           expect_check
 #define cast_ptr_to_cmoc=
ka_value(x) (x)
+
+typedef int ovpn_cmocka_line_t;
+
+#else
+
+#include <cm=
ocka_version=2Eh>
+
+/* handle differences in different 2=2Ex versions */
+=
#if CMOCKA_VERSION_INT >=3D CM_VERSION_INT(2, 0, 3)
+typedef size_t ovpn_cm=
ocka_line_t;
+#else
+typedef int ovpn_cmocka_line_t;
+#endif
+
 #endif
 
 /=
**
@@ -78,7 +96,7 @@
  * @param filename      name of the filename to retri=
eve relative to the
  *                      unit test source directory
  *=
/
-void
+static inline void
 openvpn_test_get_srcdir_dir(char *buf, size_t =
bufsize, const char *filename)
 {
     const char *srcdir =3D getenv("srcdi=
r");
@@ -93,3 +111,5 @@
 
     snprintf(buf, bufsize, "%s/%s", srcdir, file=
name);
 }
+
+#endif
diff --git a/tests/unit_tests/openvpn/test_provider=2Ec=
 b/tests/unit_tests/openvpn/test_provider=2Ec
index 038b3cf=2E=2E9573f8c 10=
0644
--- a/tests/unit_tests/openvpn/test_provider=2Ec
+++ b/tests/unit_test=
s/openvpn/test_provider=2Ec
@@ -256,7 +256,7 @@
 
     if (!mctx || EVP_Dig=
estSignInit_ex(mctx, &pctx, mdname, NULL, NULL, pkey, params) <=3D 0)
     =
{
-        fail_msg("Failed to initialize EVP_DigestSignInit_ex()");
+     =
   fail_msg("%s", "Failed to initialize EVP_DigestSignInit_ex()");
        =
 goto done;
     }
 
@@ -266,7 +266,7 @@
 
     if ((sig =3D test_calloc(1,=
 siglen)) =3D=3D NULL)
     {
-        fail_msg("Out of memory");
+        =
fail_msg("%s", "Out of memory");
     }
     assert_int_equal(EVP_DigestSig=
n(mctx, sig, &siglen, (uint8_t *)test_msg, strlen(test_msg)), 1);
 

-- 
To=
 view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2405?usp=3Demail
To=
 unsubscribe, or for help writing mail filters, visit https://gerrit=2Eopen=
vpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: newpatchset
Gerrit-Proj=
ect: openvpn
Gerrit-Branch: release/2=2E7
Gerrit-Change-Id: Ifaebb8f5e7245c=
505a29c87f917f92bf16fa8027
Gerrit-Change-Number: 2405
Gerrit-PatchSet: 2
Ge=
rrit-Owner: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: Ar=
ne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: R=C4=83zvan Cojoca=
ru <razvanc@mailbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2E=
sourceforge=2Enet>

--k3VzquMFsCI=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>uploaded patch set #2</strong> to the change originally created by Fran=
k Lichtenheld=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/=
+/2405?usp=3Demail">View Change</a></p><p>The following approvals got outda=
ted and were removed:
Code-Review+2 by R=C4=83zvan Cojocaru</p><pre class=
=3D"blocks" style=3D"font-family: monospace,monospace; white-space: pre-wra=
p;">unit_tests: Fix build with CMocka 2=2E0=2E3 (2=2E7)<br><br>As seen in F=
edora Rawhide builds=2E<br><br>- mock_assert type for line argument changed=
, make sure<br>  we avoid sign conversion errors=2E<br>- fail_msg doesn&#39=
;t seem to work without and VA_ARGS anymore=2E<br>  This might or might not=
 be a bug (the documentation hasn&#39;t<br>  changed, but work around it ei=
ther way)=2E<br><br>Change-Id: Ifaebb8f5e7245c505a29c87f917f92bf16fa8027<br=
>Signed-off-by: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt;<br>Acked-=
by: Razvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt;<br>Gerrit URL: https://ge=
rrit=2Eopenvpn=2Enet/c/openvpn/+/2405<br>(cherry picked from commit 0ef03ce=
6abcdc821fd3e281505cffa2fa7cd1d73)<br>Message-Id: &lt;20261207212739=2E2082=
6-1-gert@greenie=2Emuc=2Ede&gt;<br>URL: https://www=2Email-archive=2Ecom/op=
envpn-devel@lists=2Esourceforge=2Enet/msg42529=2Ehtml<br>Signed-off-by: Ger=
t Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>---<br>M tests/unit_tests/open=
vpn/mock_msg=2Ec<br>M tests/unit_tests/openvpn/test_common=2Eh<br>M tests/u=
nit_tests/openvpn/test_provider=2Ec<br>3 files changed, 33 insertions(+), 1=
0 deletions(-)<br><br></pre><pre class=3D"blocks" style=3D"font-family: mon=
ospace,monospace; white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=
=2Enet:29418/openvpn refs/changes/05/2405/2</pre><pre style=3D"font-family:=
 monospace,monospace; white-space: pre-wrap;"><span>diff --git a/tests/unit=
_tests/openvpn/mock_msg=2Ec b/tests/unit_tests/openvpn/mock_msg=2Ec</span><=
br><span>index 8176d2a=2E=2E926c906 100644</span><br><span>--- a/tests/unit=
_tests/openvpn/mock_msg=2Ec</span><br><span>+++ b/tests/unit_tests/openvpn/=
mock_msg=2Ec</span><br><span>@@ -25,19 +25,22 @@</span><br><span> #endif</s=
pan><br><span> </span><br><span> #include &lt;stdarg=2Eh&gt;</span><br><spa=
n style=3D"color: hsl(0, 100%, 40%);">-#include &lt;stddef=2Eh&gt;</span><b=
r><span> #include &lt;stdio=2Eh&gt;</span><br><span> #include &lt;stdlib=2E=
h&gt;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#include &lt;set=
jmp=2Eh&gt;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#include &=
lt;stdint=2Eh&gt;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#ifn=
def NO_CMOCKA</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#include=
 &lt;cmocka=2Eh&gt;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#e=
ndif</span><br><span> </span><br><span> #include &quot;errlevel=2Eh&quot;</=
span><br><span> #include &quot;error=2Eh&quot;</span><br><span> #include &q=
uot;mock_msg=2Eh&quot;</span><br><span> </span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+#ifndef NO_CMOCKA</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+#include &lt;stddef=2Eh&gt;</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+#include &lt;setjmp=2Eh&gt;</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+#include &lt;stdint=2Eh&gt;</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+#include &lt;cmocka=2Eh&gt;</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+#include &quot;test_common=2Eh&quot;</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+</span><br><span> msglvl_t x_debug_le=
vel =3D 0; /* Default to (almost) no debugging output */</span><br><span> m=
sglvl_t print_x_debug_level =3D 0;</span><br><span> </span><br><span>@@ -10=
6,7 +109,7 @@</span><br><span> void</span><br><span> assert_failed(const ch=
ar *filename, int line, const char *condition)</span><br><span> {</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-    mock_assert(false, conditio=
n ? condition : &quot;&quot;, filename, line);</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    mock_assert(false, condition ? condition : &=
quot;&quot;, filename, (ovpn_cmocka_line_t)line);</span><br><span>     /* K=
eep compiler happy=2E  Should not happen, mock_assert() does not return */<=
/span><br><span>     exit(1);</span><br><span> }</span><br><span>diff --git=
 a/tests/unit_tests/openvpn/test_common=2Eh b/tests/unit_tests/openvpn/test=
_common=2Eh</span><br><span>index fb070aa=2E=2Ecbead68 100644</span><br><sp=
an>--- a/tests/unit_tests/openvpn/test_common=2Eh</span><br><span>+++ b/tes=
ts/unit_tests/openvpn/test_common=2Eh</span><br><span>@@ -20,6 +20,9 @@</sp=
an><br><span>  *  with this program; if not, see &lt;https://www=2Egnu=2Eor=
g/licenses/&gt;=2E</span><br><span>  */</span><br><span> </span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+#ifndef TEST_COMMON_H</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+#define TEST_COMMON_H</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+</span><br><span> #include &lt;se=
tjmp=2Eh&gt;</span><br><span> #include &lt;stdio=2Eh&gt;</span><br><span> #=
include &lt;stdlib=2Eh&gt;</span><br><span>@@ -31,6 +34,7 @@</span><br><spa=
n> </span><br><span> /* Do we use cmocka &lt; 2=2E0=2E0? */</span><br><span=
> #ifndef HAVE_CMOCKA_VERSION_H</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+</span><br><span> #define HAVE_OLD_CMOCKA_API 1</span><br><span=
> /* compat with various versions of cmocka=2Eh</span><br><span>  * Older v=
ersions have LargestIntegralType=2E Newer</span><br><span>@@ -48,6 +52,20 @=
@</span><br><span> #define expect_uint_value           expect_value</span><=
br><span> #define expect_check_data           expect_check</span><br><span>=
 #define cast_ptr_to_cmocka_value(x) (x)</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+typedef int ovpn_cmocka_line_t;</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#else=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+#include &lt;cmocka_version=2Eh&gt;</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+/* handle differences in different 2=2Ex =
versions */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#if CMOC=
KA_VERSION_INT &gt;=3D CM_VERSION_INT(2, 0, 3)</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+typedef size_t ovpn_cmocka_line_t;</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+#else</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+typedef int ovpn_cmocka_line_t;</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+</span><br><span> #endif</span><br><span> </span=
><br><span> /**</span><br><span>@@ -78,7 +96,7 @@</span><br><span>  * @para=
m filename      name of the filename to retrieve relative to the</span><br>=
<span>  *                      unit test source directory</span><br><span> =
 */</span><br><span style=3D"color: hsl(0, 100%, 40%);">-void</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+static inline void</span><br><spa=
n> openvpn_test_get_srcdir_dir(char *buf, size_t bufsize, const char *filen=
ame)</span><br><span> {</span><br><span>     const char *srcdir =3D getenv(=
&quot;srcdir&quot;);</span><br><span>@@ -93,3 +111,5 @@</span><br><span> </=
span><br><span>     snprintf(buf, bufsize, &quot;%s/%s&quot;, srcdir, filen=
ame);</span><br><span> }</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#endif</span><=
br><span>diff --git a/tests/unit_tests/openvpn/test_provider=2Ec b/tests/un=
it_tests/openvpn/test_provider=2Ec</span><br><span>index 038b3cf=2E=2E9573f=
8c 100644</span><br><span>--- a/tests/unit_tests/openvpn/test_provider=2Ec<=
/span><br><span>+++ b/tests/unit_tests/openvpn/test_provider=2Ec</span><br>=
<span>@@ -256,7 +256,7 @@</span><br><span> </span><br><span>     if (!mctx =
|| EVP_DigestSignInit_ex(mctx, &amp;pctx, mdname, NULL, NULL, pkey, params)=
 &lt;=3D 0)</span><br><span>     {</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-        fail_msg(&quot;Failed to initialize EVP_DigestSignInit=
_ex()&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
  fail_msg(&quot;%s&quot;, &quot;Failed to initialize EVP_DigestSignInit_ex=
()&quot;);</span><br><span>         goto done;</span><br><span>     }</span=
><br><span> </span><br><span>@@ -266,7 +266,7 @@</span><br><span> </span><b=
r><span>     if ((sig =3D test_calloc(1, siglen)) =3D=3D NULL)</span><br><s=
pan>     {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        fai=
l_msg(&quot;Out of memory&quot;);</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+        fail_msg(&quot;%s&quot;, &quot;Out of memory&quot;);<=
/span><br><span>     }</span><br><span>     assert_int_equal(EVP_DigestSign=
(mctx, sig, &amp;siglen, (uint8_t *)test_msg, strlen(test_msg)), 1);</span>=
<br></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/ope=
nvpn/+/2405?usp=3Demail">change 2405</a>=2E To unsubscribe, or for help wri=
ting mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings=
?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=
=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://=
schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eop=
envpn=2Enet/c/openvpn/+/2405?usp=3Demail"/><meta itemprop=3D"name" content=
=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-Message=
Type: newpatchset </div>
<div style=3D"display:none"> Gerrit-Project: openv=
pn </div>
<div style=3D"display:none"> Gerrit-Branch: release/2=2E7 </div>
=
<div style=3D"display:none"> Gerrit-Change-Id: Ifaebb8f5e7245c505a29c87f917=
f92bf16fa8027 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 240=
5 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 2 </div>
<div style=
=3D"display:none"> Gerrit-Owner: Frank Lichtenheld &lt;frank@lichtenheld=2E=
com&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &=
lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerri=
t-Reviewer: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div =
style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2E=
sourceforge=2Enet&gt; </div>

</body></html>
--k3VzquMFsCI=--


--===============2207981998093133644==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============2207981998093133644==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============2207981998093133644==--

