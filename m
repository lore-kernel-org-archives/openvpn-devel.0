Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BB0A606A680
	for <openvpn-devel@archiver.kernel.org>; Fri,  4 Dec 2026 10:17:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=kbKp3yZt;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=OO5s8ZmK;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=F/+hx3dU;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=MrAuQjbZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Mmacw9BYncorIlk4zZzitU9w1K+3TZaPdsZDT8ssF+g=; b=kbKp3yZte/LRa12K1X81RdtTNF
	B23kRBVYVGK2MrljJ78VU1Jb0KrIw1L7j/ZitR3ey1Xm9zaumsMfzCKLRCFBSpFefeWjW54ayS/4J
	JQI+CCiL+15AKUR3p40afGAfhePtKBntMEyPzJP7VwIfDRYzgcQslBqxDSO70E2OlWl4=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xZQLw-0000000086Q-38NW;
	Fri, 04 Dec 2026 10:17:20 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xZQLu-0000000086H-0R9J
 for openvpn-devel@lists.sourceforge.net;
 Fri, 04 Dec 2026 10:17:18 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=XhGPwQ7MoiFqcD5NFh/IgwzS44eqPmmIRQabVi+s5Rc=; b=OO5s8ZmK465TVf0GKbNdIGG0RM
 K59HwSUYcX6EjJUKFILqxS0ARDPK50X8rvkG2Rk8mxmUyW4Aele/UKpUCm9Hsct2V5qkbKDZ+mGU5
 kLA0SiFp95sUaoQoEQeCsh+lDA6baqFEqbeDCwxnykltRgpFguIojhuk50FHrnNPK2jo=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=XhGPwQ7MoiFqcD5NFh/IgwzS44eqPmmIRQabVi+s5Rc=; b=F/+hx3dUOVWghRvcioG6mLlBaN
 AeiOPNrgNoNeQyS7vQkpCMPvkc6ZUbOGRerDGXf2bXV7rKc36O6sFeLspwqqvepF8rDjxzz56cQh5
 R9F2VXnAk76HkmClJQ7augc/Sa2ZMP1Cmil9vbDg5l9jyAbtBaExx+Sv2e/Z9eBme0K8=;
Received: from mail-wr1-f45.google.com ([209.85.221.45])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xZQLs-000000005HX-2BLe for openvpn-devel@lists.sourceforge.net;
 Fri, 04 Dec 2026 10:17:18 +0000
Received: by mail-wr1-f45.google.com with SMTP id
 ffacd0b85a97d-4c8fef0a906so433791f8f.1
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 04 Dec 2026 02:17:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796379430; x=1796984230; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=XhGPwQ7MoiFqcD5NFh/IgwzS44eqPmmIRQabVi+s5Rc=;
 b=MrAuQjbZyss/qMaySJB8pjgPMvRL4cdQA3fdtR8oqb6bye7HOOWDoF8h/DZSitG09T
 09G+s7Gzzap56vRr1M3dT33rTmZ7ybpXFSLiUwTmnCY4keM4JITY9/6ysl601KYrqq0o
 RAFkczhFpsXvR4X4dNJKUwN3xigc4aU5tM6pKIeVIsqpP6EGWIMJaPldxjEKpuxDutcD
 UouKMGIRsIt1r+M+Mim9EKbN1snw52kK0pqdqDAcebRInWKLo7KjO99LVsK7H3iAuq1C
 riiauWqieeSHLLEgXWIGeVAdp6zoY7jhS0uKZ+UQz3tzVg9Z4Jo1AEg9wLQLpnGfvD3a
 3VNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796379430; x=1796984230;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=XhGPwQ7MoiFqcD5NFh/IgwzS44eqPmmIRQabVi+s5Rc=;
 b=LgP0DljPKkD1gSQMgzklxuIGdRHVL+6w8hb5+KjuJDarM4nOrkbPBKj8ON+Dbyv19X
 scvnRsSfC5sk0T3L6VII869TM7P09oRvNr3zfnHQHt2LoTod2SoELj4oApem3FFI7EwW
 cTjKmB1qFPEZEYD4b3DsEWkOkIg7rtFIJnYow7Xzwl86bvlYm1ivEVrUhmfEzKa9hy6G
 m4A2TL4+lObkihDwL7K8HYIPApsjjaJ2X9nlunvexMat/fRFCP4akEU9GTTUJE2zDnFG
 xozftkNjUKESgQm1ChGBwsagAeM98+2vVB592eAYCbJ2E+0+lWiQW3UsY/emYA0RNLp1
 x0Mw==
X-Forwarded-Encrypted: i=1;
 AL+hErEZG1GQ9VKUUlpTvB8NEopFtoty3CX7WiZodCeHt0IzMjsP9JkKDRVMMP7ekUwI8NYTl6LISJVTr6iU9sbc@lists.sourceforge.net
X-Gm-Message-State: APuU4Z+SHreT+8xnCQkWncNtKqaQRGYvohsjvvQHHk4zo0NguZodHQ7B
 Vo9m5fQ3HKxSPmysxGfoT34aIYNIzLEXie0BD7tWZ1I7HcqlYU++nrV1BTQtRQ1UcLu86k7i7O8
 XuS6nrOSVXDhDlcL+g4aMW/dRXIAa2MM+637aLEg7CxC9+Dqpv1YG8adc3Yo5VLFZhMAF9BOZGR
 BOPpWKLQ==
X-Gm-Gg: AZFdTZe8Q4gFL2UosDiF0QHxp9fh03FrHLWyW1qAPqnkahw9COneZvAxnPL5G93qeHo
 cIa+TJ8SEPdlqQQSd49GJGODnWGmvl5JsPaHEF7gK9EYA85tncXM0pNryR0g/4F8pwaxKWntPLF
 6/zMoG18vrf4l0Nfd7+vWEC8aXTGThlKnSqxjRKD+vaQFnV/OgNzqUvrvh91uSjCoEELQoIcJjf
 70xa5IRQ48woTqWs9kT9myK2O3brNN79GV+CGhjQbkYyyLONRA+iQTcOlrMpiO/vNjNOvxDBk10
 N6lIn3ux+dJEDtID2qjhHAQla7MuHd0Wr1T6UsFoMXebf3jvDli/Sk/2YwgOrbXeN61Y6rGQKpl
 0TVyRN0A8vQEFAdqvHm5DN/MowCmvhzjHZF4Tqt6Z629hG823aH1ozezs4NdUaa3nvnNtSV4wQb
 rbNsJzUhA9MCmlYOsl0wLcStEDcSZe2A3Xpdt06PoxT3u9Em74N9hd8C9IVp7BZytuh3iUW94Q2
 cDH7ghGyvRjwU+DLquJM4TfbGtLVuXa9cmb+rhzLV8kPjzTKHKAPoeBtzeenND8mMP6Ki/GPxgc
 sZqwqRIntr0Q4VcEWgioucZBzLwtWZKNMl4cIc7b2Sa3LHJc5kPQs7xZogtjbSyNMRDqFeqZxkE
 a1xIU8PKQ8R9ihkuyLrVBUFYKR2RHAC0naYTwVwklMX2cebHCi8Gg2HybzxuXZB1MgZxOE6KvHe
 jEWDfllGaEh8LsgA==
X-Received: by 2002:a5d:6f01:0:b0:4a8:1b63:2165 with SMTP id
 ffacd0b85a97d-4d1e23604b2mr3440578f8f.8.1796379429706; 
 Fri, 04 Dec 2026 02:17:09 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d174fe6fbcsm4388165f8f.58.2026.12.04.02.17.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 02:17:09 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 4 Dec 2026 10:17:09 +0000
To: Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: merged
X-Gerrit-PatchSet: 5
X-Gerrit-Change-Id: Ifaebb8f5e7245c505a29c87f917f92bf16fa8027
X-Gerrit-Change-Number: 2394
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2394?usp=email>
X-Gerrit-Commit: b898ae0567dbcf4b4c9b08e469d7e8d4e2eed46e
In-Reply-To: <gerrit.1796230718000.Ifaebb8f5e7245c505a29c87f917f92bf16fa8027@gerrit.openvpn.net>
References: <gerrit.1796230718000.Ifaebb8f5e7245c505a29c87f917f92bf16fa8027@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MjMwNzE4MDAwLklmYWViYjhmNWU3MjQ1YzUwNWEyOWM4N2Y5MTdmOTJiZjE2ZmE4MDI3QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <e8595a91c3f38788b1b01f4d906323075a84802e-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xZQLs-000000005HX-2BLe
Subject: [Openvpn-devel] [S] Change in openvpn[master]: unit_tests: Fix
 build with CMocka 2.0.3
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
Content-Type: multipart/mixed; boundary="===============4972431396808664028=="
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============4972431396808664028==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="oLHy3sAp+qc="; charset=UTF-8

--oLHy3sAp+qc=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has submitted this change=2E ( https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2394?usp=3Demail )

Change subject: unit_tests: Fix build with =
CMocka 2=2E0=2E3
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E

unit_tests: Fix build with CMocka 2=2E0=2E3

As seen in Fedora Rawhide=
 builds=2E

- mock_assert type for line argument changed, make sure
  we av=
oid sign conversion errors=2E
- fail_msg doesn't seem to work without any V=
A_ARGS anymore=2E
  This might or might not be a bug (the documentation has=
n't
  changed, but work around it either way)=2E

Change-Id: Ifaebb8f5e7245=
c505a29c87f917f92bf16fa8027
Signed-off-by: Frank Lichtenheld <frank@lichten=
held=2Ecom>
Acked-by: Razvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit URL: h=
ttps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2394
Message-Id: <20261203142017=
=2E602-1-gert@greenie=2Emuc=2Ede>
URL: https://www=2Email-archive=2Ecom/ope=
nvpn-devel@lists=2Esourceforge=2Enet/msg42429=2Ehtml
Signed-off-by: Gert Do=
ering <gert@greenie=2Emuc=2Ede>
---
M dev-tools/openvpn-cppcheck-library=2E=
cfg
M tests/unit_tests/openvpn/mock_msg=2Ec
M tests/unit_tests/openvpn/test=
_common=2Eh
M tests/unit_tests/openvpn/test_provider=2Ec
4 files changed, 3=
3 insertions(+), 9 deletions(-)




diff --git a/dev-tools/openvpn-cppcheck=
-library=2Ecfg b/dev-tools/openvpn-cppcheck-library=2Ecfg
index 37195d8=2E=
=2E9ea9b80 100644
--- a/dev-tools/openvpn-cppcheck-library=2Ecfg
+++ b/dev-=
tools/openvpn-cppcheck-library=2Ecfg
@@ -32,6 +32,7 @@
   <!-- work around =
macro confusion -->
   <define name=3D"CMSG_FIRSTHDR" value=3D"cmsg_firsthd=
r" />
   <define name=3D"CMSG_NXTHDR" value=3D"cmsg_nxthdr" />
+  <define n=
ame=3D"CM_VERSION_INT(a, b, c)" value=3D"((a) &lt;&lt; 16 | (b) &lt;&lt; 8 =
| (c))" />
   <!-- otherwise a lot of unused variables are shown for enable=
-small builds -->
   <define name=3D"DMSG_ALWAYS_AVAILABLE" value=3D"1" />
=
   <!-- cppcheck understands it directly in format string, but not
diff --g=
it a/tests/unit_tests/openvpn/mock_msg=2Ec b/tests/unit_tests/openvpn/mock_=
msg=2Ec
index 3e73d19=2E=2E456b859 100644
--- a/tests/unit_tests/openvpn/mo=
ck_msg=2Ec
+++ b/tests/unit_tests/openvpn/mock_msg=2Ec
@@ -25,19 +25,22 @@
=
 #endif
 
 #include <stdarg=2Eh>
-#include <stddef=2Eh>
 #include <stdio=2E=
h>
 #include <stdlib=2Eh>
-#include <setjmp=2Eh>
-#include <stdint=2Eh>
-#i=
fndef NO_CMOCKA
-#include <cmocka=2Eh>
-#endif
 
 #include "errlevel=2Eh"
 =
#include "error=2Eh"
 #include "mock_msg=2Eh"
 
+#ifndef NO_CMOCKA
+#includ=
e <stddef=2Eh>
+#include <setjmp=2Eh>
+#include <stdint=2Eh>
+#include <cmo=
cka=2Eh>
+
+#include "test_common=2Eh"
+#endif
+
 msglvl_t x_debug_level =
=3D 0; /* Default to (almost) no debugging output */
 msglvl_t print_x_debu=
g_level =3D 0;
 
@@ -115,7 +118,7 @@
 void
 assert_failed(const char *filen=
ame, int line, const char *condition)
 {
-    mock_assert(false, condition =
? condition : "", filename, line);
+    mock_assert(false, condition ? cond=
ition : "", filename, (ovpn_cmocka_line_t)line);
     /* Keep compiler happ=
y=2E  Should not happen, mock_assert() does not return */
     exit(1);
 }
=
diff --git a/tests/unit_tests/openvpn/test_common=2Eh b/tests/unit_tests/op=
envpn/test_common=2Eh
index 85e099f=2E=2Ee8bdf88 100644
--- a/tests/unit_te=
sts/openvpn/test_common=2Eh
+++ b/tests/unit_tests/openvpn/test_common=2Eh
=
@@ -20,6 +20,9 @@
  *  with this program; if not, see <https://www=2Egnu=2E=
org/licenses/>=2E
  */
 
+#ifndef TEST_COMMON_H
+#define TEST_COMMON_H
+
 #=
include <setjmp=2Eh>
 #include <stdio=2Eh>
 #include <stdlib=2Eh>
@@ -31,6 =
+34,7 @@
 
 /* Do we use cmocka < 2=2E0=2E0? */
 #ifndef HAVE_CMOCKA_VERSIO=
N_H
+
 #define HAVE_OLD_CMOCKA_API 1
 /* compat with various versions of cm=
ocka=2Eh
  * Older versions have LargestIntegralType=2E Newer
@@ -50,6 +54,=
20 @@
 #define cast_ptr_to_cmocka_value(x)           (x)
 #define assert_in=
t_in_range(value, min, max)  assert_in_range((value), (min), (max))
 #defin=
e assert_uint_in_range(value, min, max) assert_in_range((value), (min), (ma=
x))
+
+typedef int ovpn_cmocka_line_t;
+
+#else
+
+#include <cmocka_version=
=2Eh>
+
+/* handle differences in different 2=2Ex versions */
+#if CMOCKA_V=
ERSION_INT >=3D CM_VERSION_INT(2, 0, 3)
+typedef size_t ovpn_cmocka_line_t;=

+#else
+typedef int ovpn_cmocka_line_t;
+#endif
+
 #endif
 
 /**
@@ -97,3 =
+115,5 @@
 
     snprintf(buf, bufsize, "%s/%s", srcdir, filename);
 }
+
+#=
endif
diff --git a/tests/unit_tests/openvpn/test_provider=2Ec b/tests/unit_=
tests/openvpn/test_provider=2Ec
index 5d31da3=2E=2Ec2c0a41 100644
--- a/tes=
ts/unit_tests/openvpn/test_provider=2Ec
+++ b/tests/unit_tests/openvpn/test=
_provider=2Ec
@@ -256,7 +256,7 @@
 
     if (!mctx || EVP_DigestSignInit_ex=
(mctx, &pctx, mdname, NULL, NULL, pkey, params) <=3D 0)
     {
-        fai=
l_msg("Failed to initialize EVP_DigestSignInit_ex()");
+        fail_msg("%=
s", "Failed to initialize EVP_DigestSignInit_ex()");
         goto done;
  =
   }
 
@@ -266,7 +266,7 @@
 
     if ((sig =3D test_calloc(1, siglen)) =3D=
=3D NULL)
     {
-        fail_msg("Out of memory");
+        fail_msg("%s"=
, "Out of memory");
     }
     assert_int_equal(EVP_DigestSign(mctx, sig, =
&siglen, (uint8_t *)test_msg, strlen(test_msg)), 1);
 

-- 
To view, visit =
https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2394?usp=3Demail
To unsubscribe,=
 or for help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/set=
tings?usp=3Demail

Gerrit-MessageType: merged
Gerrit-Project: openvpn
Gerri=
t-Branch: master
Gerrit-Change-Id: Ifaebb8f5e7245c505a29c87f917f92bf16fa802=
7
Gerrit-Change-Number: 2394
Gerrit-PatchSet: 5
Gerrit-Owner: Frank Lichten=
held <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@=
rfc2549=2Eorg>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg=
>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>

--oLHy3sAp+qc=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>submitted</strong> this change=2E</p><p><a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2394?usp=3Demail">View Change</a></p><div style=3D"w=
hite-space:pre-wrap"></div><pre class=3D"blocks" style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;">unit_tests: Fix build with CMocka =
2=2E0=2E3<br><br>As seen in Fedora Rawhide builds=2E<br><br>- mock_assert t=
ype for line argument changed, make sure<br>  we avoid sign conversion erro=
rs=2E<br>- fail_msg doesn&#39;t seem to work without any VA_ARGS anymore=2E=
<br>  This might or might not be a bug (the documentation hasn&#39;t<br>  c=
hanged, but work around it either way)=2E<br><br>Change-Id: Ifaebb8f5e7245c=
505a29c87f917f92bf16fa8027<br>Signed-off-by: Frank Lichtenheld &lt;frank@li=
chtenheld=2Ecom&gt;<br>Acked-by: Razvan Cojocaru &lt;razvanc@mailbox=2Eorg&=
gt;<br>Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2394<br>Messa=
ge-Id: &lt;20261203142017=2E602-1-gert@greenie=2Emuc=2Ede&gt;<br>URL: https=
://www=2Email-archive=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/msg4242=
9=2Ehtml<br>Signed-off-by: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>=
---<br>M dev-tools/openvpn-cppcheck-library=2Ecfg<br>M tests/unit_tests/ope=
nvpn/mock_msg=2Ec<br>M tests/unit_tests/openvpn/test_common=2Eh<br>M tests/=
unit_tests/openvpn/test_provider=2Ec<br>4 files changed, 33 insertions(+), =
9 deletions(-)<br><br></pre>
<pre style=3D"font-family: monospace,monospace=
; white-space: pre-wrap;"><span>diff --git a/dev-tools/openvpn-cppcheck-lib=
rary=2Ecfg b/dev-tools/openvpn-cppcheck-library=2Ecfg</span><br><span>index=
 37195d8=2E=2E9ea9b80 100644</span><br><span>--- a/dev-tools/openvpn-cppche=
ck-library=2Ecfg</span><br><span>+++ b/dev-tools/openvpn-cppcheck-library=
=2Ecfg</span><br><span>@@ -32,6 +32,7 @@</span><br><span>   &lt;!-- work ar=
ound macro confusion --&gt;</span><br><span>   &lt;define name=3D&quot;CMSG=
_FIRSTHDR&quot; value=3D&quot;cmsg_firsthdr&quot; /&gt;</span><br><span>   =
&lt;define name=3D&quot;CMSG_NXTHDR&quot; value=3D&quot;cmsg_nxthdr&quot; /=
&gt;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  &lt;define na=
me=3D&quot;CM_VERSION_INT(a, b, c)&quot; value=3D&quot;((a) &amp;lt;&amp;lt=
; 16 | (b) &amp;lt;&amp;lt; 8 | (c))&quot; /&gt;</span><br><span>   &lt;!--=
 otherwise a lot of unused variables are shown for enable-small builds --&g=
t;</span><br><span>   &lt;define name=3D&quot;DMSG_ALWAYS_AVAILABLE&quot; v=
alue=3D&quot;1&quot; /&gt;</span><br><span>   &lt;!-- cppcheck understands =
it directly in format string, but not</span><br><span>diff --git a/tests/un=
it_tests/openvpn/mock_msg=2Ec b/tests/unit_tests/openvpn/mock_msg=2Ec</span=
><br><span>index 3e73d19=2E=2E456b859 100644</span><br><span>--- a/tests/un=
it_tests/openvpn/mock_msg=2Ec</span><br><span>+++ b/tests/unit_tests/openvp=
n/mock_msg=2Ec</span><br><span>@@ -25,19 +25,22 @@</span><br><span> #endif<=
/span><br><span> </span><br><span> #include &lt;stdarg=2Eh&gt;</span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">-#include &lt;stddef=2Eh&gt;</span>=
<br><span> #include &lt;stdio=2Eh&gt;</span><br><span> #include &lt;stdlib=
=2Eh&gt;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#include &lt;=
setjmp=2Eh&gt;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#includ=
e &lt;stdint=2Eh&gt;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#=
ifndef NO_CMOCKA</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#incl=
ude &lt;cmocka=2Eh&gt;</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-#endif</span><br><span> </span><br><span> #include &quot;errlevel=2Eh&quot=
;</span><br><span> #include &quot;error=2Eh&quot;</span><br><span> #include=
 &quot;mock_msg=2Eh&quot;</span><br><span> </span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+#ifndef NO_CMOCKA</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+#include &lt;stddef=2Eh&gt;</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+#include &lt;setjmp=2Eh&gt;</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+#include &lt;stdint=2Eh&gt;</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+#include &lt;cmocka=2Eh&gt;</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+#include &quot;test_common=2Eh&quot;</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+</span><br><span> msglvl_t x_debug_l=
evel =3D 0; /* Default to (almost) no debugging output */</span><br><span> =
msglvl_t print_x_debug_level =3D 0;</span><br><span> </span><br><span>@@ -1=
15,7 +118,7 @@</span><br><span> void</span><br><span> assert_failed(const c=
har *filename, int line, const char *condition)</span><br><span> {</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-    mock_assert(false, conditi=
on ? condition : &quot;&quot;, filename, line);</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    mock_assert(false, condition ? condition : =
&quot;&quot;, filename, (ovpn_cmocka_line_t)line);</span><br><span>     /* =
Keep compiler happy=2E  Should not happen, mock_assert() does not return */=
</span><br><span>     exit(1);</span><br><span> }</span><br><span>diff --gi=
t a/tests/unit_tests/openvpn/test_common=2Eh b/tests/unit_tests/openvpn/tes=
t_common=2Eh</span><br><span>index 85e099f=2E=2Ee8bdf88 100644</span><br><s=
pan>--- a/tests/unit_tests/openvpn/test_common=2Eh</span><br><span>+++ b/te=
sts/unit_tests/openvpn/test_common=2Eh</span><br><span>@@ -20,6 +20,9 @@</s=
pan><br><span>  *  with this program; if not, see &lt;https://www=2Egnu=2Eo=
rg/licenses/&gt;=2E</span><br><span>  */</span><br><span> </span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+#ifndef TEST_COMMON_H</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+#define TEST_COMMON_H</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+</span><br><span> #include &lt;s=
etjmp=2Eh&gt;</span><br><span> #include &lt;stdio=2Eh&gt;</span><br><span> =
#include &lt;stdlib=2Eh&gt;</span><br><span>@@ -31,6 +34,7 @@</span><br><sp=
an> </span><br><span> /* Do we use cmocka &lt; 2=2E0=2E0? */</span><br><spa=
n> #ifndef HAVE_CMOCKA_VERSION_H</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+</span><br><span> #define HAVE_OLD_CMOCKA_API 1</span><br><spa=
n> /* compat with various versions of cmocka=2Eh</span><br><span>  * Older =
versions have LargestIntegralType=2E Newer</span><br><span>@@ -50,6 +54,20 =
@@</span><br><span> #define cast_ptr_to_cmocka_value(x)           (x)</span=
><br><span> #define assert_int_in_range(value, min, max)  assert_in_range((=
value), (min), (max))</span><br><span> #define assert_uint_in_range(value, =
min, max) assert_in_range((value), (min), (max))</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+typedef int ovpn_cmocka_line_t;</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+#else</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+#include &lt;cmocka_version=2E=
h&gt;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+/* handle differences in differen=
t 2=2Ex versions */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
#if CMOCKA_VERSION_INT &gt;=3D CM_VERSION_INT(2, 0, 3)</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+typedef size_t ovpn_cmocka_line_t;</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+#else</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+typedef int ovpn_cmocka_line_t;</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+</span><br><span> #endif</span><br><span=
> </span><br><span> /**</span><br><span>@@ -97,3 +115,5 @@</span><br><span>=
 </span><br><span>     snprintf(buf, bufsize, &quot;%s/%s&quot;, srcdir, fi=
lename);</span><br><span> }</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#endif</spa=
n><br><span>diff --git a/tests/unit_tests/openvpn/test_provider=2Ec b/tests=
/unit_tests/openvpn/test_provider=2Ec</span><br><span>index 5d31da3=2E=2Ec2=
c0a41 100644</span><br><span>--- a/tests/unit_tests/openvpn/test_provider=
=2Ec</span><br><span>+++ b/tests/unit_tests/openvpn/test_provider=2Ec</span=
><br><span>@@ -256,7 +256,7 @@</span><br><span> </span><br><span>     if (!=
mctx || EVP_DigestSignInit_ex(mctx, &amp;pctx, mdname, NULL, NULL, pkey, pa=
rams) &lt;=3D 0)</span><br><span>     {</span><br><span style=3D"color: hsl=
(0, 100%, 40%);">-        fail_msg(&quot;Failed to initialize EVP_DigestSig=
nInit_ex()&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
       fail_msg(&quot;%s&quot;, &quot;Failed to initialize EVP_DigestSignIn=
it_ex()&quot;);</span><br><span>         goto done;</span><br><span>     }<=
/span><br><span> </span><br><span>@@ -266,7 +266,7 @@</span><br><span> </sp=
an><br><span>     if ((sig =3D test_calloc(1, siglen)) =3D=3D NULL)</span><=
br><span>     {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-      =
  fail_msg(&quot;Out of memory&quot;);</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+        fail_msg(&quot;%s&quot;, &quot;Out of memory&quo=
t;);</span><br><span>     }</span><br><span>     assert_int_equal(EVP_Diges=
tSign(mctx, sig, &amp;siglen, (uint8_t *)test_msg, strlen(test_msg)), 1);</=
span><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2394?usp=3Demail">change 2394</a>=2E To unsubscribe, or for hel=
p writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/set=
tings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://sch=
ema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http=
://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2394?usp=3Demail"/><meta itemprop=3D"name" con=
tent=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-Mes=
sageType: merged </div>
<div style=3D"display:none"> Gerrit-Project: openvp=
n </div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div sty=
le=3D"display:none"> Gerrit-Change-Id: Ifaebb8f5e7245c505a29c87f917f92bf16f=
a8027 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2394 </div>=

<div style=3D"display:none"> Gerrit-PatchSet: 5 </div>
<div style=3D"displ=
ay:none"> Gerrit-Owner: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; <=
/div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-o=
penvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewe=
r: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"=
display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourcefor=
ge=2Enet&gt; </div>

</body></html>
--oLHy3sAp+qc=--


--===============4972431396808664028==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============4972431396808664028==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============4972431396808664028==--

