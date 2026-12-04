Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04825606A33F
	for <openvpn-devel@archiver.kernel.org>; Fri,  4 Dec 2026 10:17:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=fsyhzl4Q;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=HlcXuzWy;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=hnre1NT8;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=SJD/3BnS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=uqXdYryk6Csbtav29xc7QcsqhvX9z8WB2IIozBwPXAQ=; b=fsyhzl4Q8+fL4kDWsxRQZJx9mI
	75W6rPb+CDB1/s2O4GnOtoLbLVnJIxx+K2nX/YTlIvs7YmyPDuw/nkvOIzERnZxanvuT7IZ2zULSF
	C7qbAFZPk92aB2gSrGH561yQetB9U4wJOUqdKsZyGERUdPpmhWkJaKz2epfTO42dI8mA=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xZQLw-000000002wm-317e;
	Fri, 04 Dec 2026 10:17:20 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xZQLt-000000002wS-2qzb
 for openvpn-devel@lists.sourceforge.net;
 Fri, 04 Dec 2026 10:17:17 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=SMssYa2MxtrSR70JHT7dxRfY3eH1NPu5kjg0mF/uCn0=; b=HlcXuzWytb6xh+VQSfqIhU1kCW
 nUEoCjNj0qivo3v0DgM3JKMW2D1vG+NUTIy8c1EWIVgemseL5xnOEvuYsfU9x2gi44eIjSUa0oXIV
 4YHPIORr21wu1OEGHzoswexn9CLgZAUaBanY5DVuGV1a8xk7JOTgnM1e+Ys8mPm9CnZ8=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=SMssYa2MxtrSR70JHT7dxRfY3eH1NPu5kjg0mF/uCn0=; b=hnre1NT8wZ5Sp1/pdmWS734U4L
 vZ4r945xcuuMzyakgAqiFtz+K4N6SKeXqElvJerDoiAL1nb1/cyFSyyKLlIzbLxcqGhZ4/+kl6Q16
 TsAxcm2lQjgBOvXoRvsGA9pURB0l58eNJ3o2kOlIM5/rtW6n+Doiknqf4ikllnr2BftY=;
Received: from mail-wr1-f52.google.com ([209.85.221.52])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xZQLr-000000003ss-3Aqc for openvpn-devel@lists.sourceforge.net;
 Fri, 04 Dec 2026 10:17:17 +0000
Received: by mail-wr1-f52.google.com with SMTP id
 ffacd0b85a97d-48e20ed3b9dso722892f8f.2
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 04 Dec 2026 02:17:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796379429; x=1796984229; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=SMssYa2MxtrSR70JHT7dxRfY3eH1NPu5kjg0mF/uCn0=;
 b=SJD/3BnSieH7x5bClIcAF1h2PQpX2Fju3+cES+xo17F2e2hgoHrwMGFRPdOe0gVZrB
 vM8dNLo5qJTQDhAFrmCgUUDFwmmsXs1wR7drZ4KX+1AkwAQ5m5CUbzXsfwZN65ZgYSj/
 59yXzvbNoqLKbjQFVXMBAMSYaZ2AtYZMk4ka2BsoaHdAwLTUR98hBqMM2MkVVFHik5V1
 0exXopJMo0Uy9s1PKCTivlJYbZBp+ejKlAFpIDtFHhge0EWLTyLBVwGtA4buioeUZ4wn
 HWRpO76Xdm1qNKAIvZE5spwXxX1vd568AKpXcPSPQSqRHrlO1DPm8Zdll/Su+4XkTa7Z
 +HQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796379429; x=1796984229;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=SMssYa2MxtrSR70JHT7dxRfY3eH1NPu5kjg0mF/uCn0=;
 b=petaS46mfjPefSUMm38NPSLNsNACv+rkbu/qbcGIxKi0CaTA8covhnt1wBVf5BLTWe
 hrVO5cw3Z3F7bPqk5ttsxDVo0tmb53eLhmYAvdabpidWQlTnWffIxUObGWGHbp5CUwwq
 uEYBa9Dq2NOw0Oqv15pvoHHV3DPpj3EhzsiQ77xZpPLAM65OgV/Q+3JCkGHqpra2Bzgx
 B4ccRbmp/9b4jnGPhh4vz1Jf9wlg+JHRWR9dVxidFVymnQ6iYMtMEL+mfZsLbtc1Rbvu
 vARPwvCdWm05I0EhHYxBsXwQloRqaZz4iFUQixpfX/7X7UH2868zEyoanFRlA8023agj
 qxAQ==
X-Gm-Message-State: APuU4Z8LtgTh9YGLf4XhswDrmLwe4sMsBaBaufuSPtNaL+6v5IE5ozB2
 zFkB7ZTKR0jQFt9M24IM8Ycux3psHeWA2XHXqzrvCHVqrSXiz7ixIuN9BHXrophddqNsxomC7ek
 m0386FzeZ5Z61q1lb7yk7zjl3YIzB395acLyE0qeIx6j++3xvdsvr8OpzB+61ARjNkyDh
X-Gm-Gg: AZFdTZclKeU0FmDqmkWmVGf2r3zMO9w8kZ1nagQS9IKsciWrnH3fGnRMjolYvGjNhrO
 pd7WPYar1Vbl/kTwVtkMdMvTAmR15v27+j6kWJdAYegt2Ph2NOqTJEin3vdMu/cTKwegJ1VO8Aa
 OfYBy8zFuNrPtWBmwOncr5d2LOAnnL+QykZadTYS7iJZ5ZpUVeWc4ID1vdR/QNRkpgS4jt3Rj7H
 ZqWc+7fvLithU4eePtPs+uhN5AZP8+sDbBmVO2k7pWNIkAQsfsubTFij16XZLmlEW9ISOix57/D
 uqYBHO5/VO+AXbL5bB0CE9n7FviFnf4D9tTqrkanGB6pcvgUNeelCGRkQe/ChIlg1ojCfrvwfxM
 kHMr01ARR/VsCkeT4SkIWbeUlEP45UIECTed5KhKHGTZTFaE4BtV56nNj5CSEd8R0HWQHg82JZh
 RvCPM8Ek1+Hbromjs+EEbt95CPuz1lvETxmLdgKkjl6qCgjGw03jIt55NxZTDDZTTxxpni1LoXQ
 gppQqxebfn5iePTEGtSrKse5sOeqTmincd72Q+Kl3P6TJXqiojZLj8CUfamzn/gpl9W5pkbF7jy
 UZeEvGZBs+ligHs7j7FR5cRm40oOKxclvQHW0Tfh4CUXQNTpuWi9alo4xP15KqO7ZhtHnS3RbCk
 OhJtCI3jL5/AwznXgX0VpG5LsoRF+aWrgoGO2G8A+JMrXQ+11bk0zE+gPDhEd+vY1hNhhvARqME
 U7/u/wXSgrjmX3jxFaDazNoaSiGo1BmkyL0yQ=
X-Received: by 2002:a05:6000:24c3:b0:4aa:d196:f325 with SMTP id
 ffacd0b85a97d-4d1eae454b4mr2732594f8f.40.1796379428956; 
 Fri, 04 Dec 2026 02:17:08 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d16e0b0c00sm3566107f8f.5.2026.12.04.02.17.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 02:17:08 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 4 Dec 2026 10:17:06 +0000
To: Frank Lichtenheld <frank@lichtenheld.com>,
 =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 5
X-Gerrit-Change-Id: Ifaebb8f5e7245c505a29c87f917f92bf16fa8027
X-Gerrit-Change-Number: 2394
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2394?usp=email>
X-Gerrit-Commit: b898ae0567dbcf4b4c9b08e469d7e8d4e2eed46e
In-Reply-To: <gerrit.1796230718000.Ifaebb8f5e7245c505a29c87f917f92bf16fa8027@gerrit.openvpn.net>
References: <gerrit.1796230718000.Ifaebb8f5e7245c505a29c87f917f92bf16fa8027@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MjMwNzE4MDAwLklmYWViYjhmNWU3MjQ1YzUwNWEyOWM4N2Y5MTdmOTJiZjE2ZmE4MDI3QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <e8595a91c3f38788b1b01f4d906323075a84802e-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xZQLr-000000003ss-3Aqc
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
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============2923973139993396160=="
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2923973139993396160==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="dLlXD6vKaTI="; charset=UTF-8

--dLlXD6vKaTI=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has uploaded a new patch set (#5) to the change originally cre=
ated by Frank Lichtenheld=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2=
394?usp=3Demail )

The following approvals got outdated and were removed:
C=
ode-Review+2 by R=C4=83zvan Cojocaru


Change subject: unit_tests: Fix buil=
d with CMocka 2=2E0=2E3
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E

unit_tests: Fix build with CMocka 2=2E0=2E3

As seen in Fedora R=
awhide builds=2E

- mock_assert type for line argument changed, make sure
 =
 we avoid sign conversion errors=2E
- fail_msg doesn't seem to work without=
 any VA_ARGS anymore=2E
  This might or might not be a bug (the documentati=
on hasn't
  changed, but work around it either way)=2E

Change-Id: Ifaebb8f=
5e7245c505a29c87f917f92bf16fa8027
Signed-off-by: Frank Lichtenheld <frank@l=
ichtenheld=2Ecom>
Acked-by: Razvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit =
URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2394
Message-Id: <202612031=
42017=2E602-1-gert@greenie=2Emuc=2Ede>
URL: https://www=2Email-archive=2Eco=
m/openvpn-devel@lists=2Esourceforge=2Enet/msg42429=2Ehtml
Signed-off-by: Ge=
rt Doering <gert@greenie=2Emuc=2Ede>
---
M dev-tools/openvpn-cppcheck-libra=
ry=2Ecfg
M tests/unit_tests/openvpn/mock_msg=2Ec
M tests/unit_tests/openvpn=
/test_common=2Eh
M tests/unit_tests/openvpn/test_provider=2Ec
4 files chang=
ed, 33 insertions(+), 9 deletions(-)


  git pull ssh://gerrit=2Eopenvpn=2E=
net:29418/openvpn refs/changes/94/2394/5

diff --git a/dev-tools/openvpn-cp=
pcheck-library=2Ecfg b/dev-tools/openvpn-cppcheck-library=2Ecfg
index 37195=
d8=2E=2E9ea9b80 100644
--- a/dev-tools/openvpn-cppcheck-library=2Ecfg
+++ b=
/dev-tools/openvpn-cppcheck-library=2Ecfg
@@ -32,6 +32,7 @@
   <!-- work ar=
ound macro confusion -->
   <define name=3D"CMSG_FIRSTHDR" value=3D"cmsg_fi=
rsthdr" />
   <define name=3D"CMSG_NXTHDR" value=3D"cmsg_nxthdr" />
+  <def=
ine name=3D"CM_VERSION_INT(a, b, c)" value=3D"((a) &lt;&lt; 16 | (b) &lt;&l=
t; 8 | (c))" />
   <!-- otherwise a lot of unused variables are shown for e=
nable-small builds -->
   <define name=3D"DMSG_ALWAYS_AVAILABLE" value=3D"1=
" />
   <!-- cppcheck understands it directly in format string, but not
dif=
f --git a/tests/unit_tests/openvpn/mock_msg=2Ec b/tests/unit_tests/openvpn/=
mock_msg=2Ec
index 3e73d19=2E=2E456b859 100644
--- a/tests/unit_tests/openv=
pn/mock_msg=2Ec
+++ b/tests/unit_tests/openvpn/mock_msg=2Ec
@@ -25,19 +25,2=
2 @@
 #endif
 
 #include <stdarg=2Eh>
-#include <stddef=2Eh>
 #include <std=
io=2Eh>
 #include <stdlib=2Eh>
-#include <setjmp=2Eh>
-#include <stdint=2Eh=
>
-#ifndef NO_CMOCKA
-#include <cmocka=2Eh>
-#endif
 
 #include "errlevel=
=2Eh"
 #include "error=2Eh"
 #include "mock_msg=2Eh"
 
+#ifndef NO_CMOCKA
+=
#include <stddef=2Eh>
+#include <setjmp=2Eh>
+#include <stdint=2Eh>
+#inclu=
de <cmocka=2Eh>
+
+#include "test_common=2Eh"
+#endif
+
 msglvl_t x_debug_l=
evel =3D 0; /* Default to (almost) no debugging output */
 msglvl_t print_x=
_debug_level =3D 0;
 
@@ -115,7 +118,7 @@
 void
 assert_failed(const char *=
filename, int line, const char *condition)
 {
-    mock_assert(false, condi=
tion ? condition : "", filename, line);
+    mock_assert(false, condition ?=
 condition : "", filename, (ovpn_cmocka_line_t)line);
     /* Keep compiler=
 happy=2E  Should not happen, mock_assert() does not return */
     exit(1)=
;
 }
diff --git a/tests/unit_tests/openvpn/test_common=2Eh b/tests/unit_tes=
ts/openvpn/test_common=2Eh
index 85e099f=2E=2Ee8bdf88 100644
--- a/tests/un=
it_tests/openvpn/test_common=2Eh
+++ b/tests/unit_tests/openvpn/test_common=
=2Eh
@@ -20,6 +20,9 @@
  *  with this program; if not, see <https://www=2Eg=
nu=2Eorg/licenses/>=2E
  */
 
+#ifndef TEST_COMMON_H
+#define TEST_COMMON_H=

+
 #include <setjmp=2Eh>
 #include <stdio=2Eh>
 #include <stdlib=2Eh>
@@ -=
31,6 +34,7 @@
 
 /* Do we use cmocka < 2=2E0=2E0? */
 #ifndef HAVE_CMOCKA_V=
ERSION_H
+
 #define HAVE_OLD_CMOCKA_API 1
 /* compat with various versions =
of cmocka=2Eh
  * Older versions have LargestIntegralType=2E Newer
@@ -50,6=
 +54,20 @@
 #define cast_ptr_to_cmocka_value(x)           (x)
 #define asse=
rt_int_in_range(value, min, max)  assert_in_range((value), (min), (max))
 #=
define assert_uint_in_range(value, min, max) assert_in_range((value), (min)=
, (max))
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
97,3 +115,5 @@
 
     snprintf(buf, bufsize, "%s/%s", srcdir, filename);
 }=

+
+#endif
diff --git a/tests/unit_tests/openvpn/test_provider=2Ec b/tests/=
unit_tests/openvpn/test_provider=2Ec
index 5d31da3=2E=2Ec2c0a41 100644
--- =
a/tests/unit_tests/openvpn/test_provider=2Ec
+++ b/tests/unit_tests/openvpn=
/test_provider=2Ec
@@ -256,7 +256,7 @@
 
     if (!mctx || EVP_DigestSignIn=
it_ex(mctx, &pctx, mdname, NULL, NULL, pkey, params) <=3D 0)
     {
-      =
  fail_msg("Failed to initialize EVP_DigestSignInit_ex()");
+        fail_m=
sg("%s", "Failed to initialize EVP_DigestSignInit_ex()");
         goto don=
e;
     }
 
@@ -266,7 +266,7 @@
 
     if ((sig =3D test_calloc(1, siglen))=
 =3D=3D NULL)
     {
-        fail_msg("Out of memory");
+        fail_msg(=
"%s", "Out of memory");
     }
     assert_int_equal(EVP_DigestSign(mctx, s=
ig, &siglen, (uint8_t *)test_msg, strlen(test_msg)), 1);
 

-- 
To view, vi=
sit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2394?usp=3Demail
To unsubscr=
ibe, or for help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet=
/settings?usp=3Demail

Gerrit-MessageType: newpatchset
Gerrit-Project: open=
vpn
Gerrit-Branch: master
Gerrit-Change-Id: Ifaebb8f5e7245c505a29c87f917f92=
bf16fa8027
Gerrit-Change-Number: 2394
Gerrit-PatchSet: 5
Gerrit-Owner: Fran=
k Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne=
-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mail=
box=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Ene=
t>

--dLlXD6vKaTI=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>uploaded patch set #5</strong> to the change originally created by Fran=
k Lichtenheld=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/=
+/2394?usp=3Demail">View Change</a></p><p>The following approvals got outda=
ted and were removed:
Code-Review+2 by R=C4=83zvan Cojocaru</p><pre class=
=3D"blocks" style=3D"font-family: monospace,monospace; white-space: pre-wra=
p;">unit_tests: Fix build with CMocka 2=2E0=2E3<br><br>As seen in Fedora Ra=
whide builds=2E<br><br>- mock_assert type for line argument changed, make s=
ure<br>  we avoid sign conversion errors=2E<br>- fail_msg doesn&#39;t seem =
to work without any VA_ARGS anymore=2E<br>  This might or might not be a bu=
g (the documentation hasn&#39;t<br>  changed, but work around it either way=
)=2E<br><br>Change-Id: Ifaebb8f5e7245c505a29c87f917f92bf16fa8027<br>Signed-=
off-by: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt;<br>Acked-by: Razv=
an Cojocaru &lt;razvanc@mailbox=2Eorg&gt;<br>Gerrit URL: https://gerrit=2Eo=
penvpn=2Enet/c/openvpn/+/2394<br>Message-Id: &lt;20261203142017=2E602-1-ger=
t@greenie=2Emuc=2Ede&gt;<br>URL: https://www=2Email-archive=2Ecom/openvpn-d=
evel@lists=2Esourceforge=2Enet/msg42429=2Ehtml<br>Signed-off-by: Gert Doeri=
ng &lt;gert@greenie=2Emuc=2Ede&gt;<br>---<br>M dev-tools/openvpn-cppcheck-l=
ibrary=2Ecfg<br>M tests/unit_tests/openvpn/mock_msg=2Ec<br>M tests/unit_tes=
ts/openvpn/test_common=2Eh<br>M tests/unit_tests/openvpn/test_provider=2Ec<=
br>4 files changed, 33 insertions(+), 9 deletions(-)<br><br></pre><pre clas=
s=3D"blocks" style=3D"font-family: monospace,monospace; white-space: pre-wr=
ap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/94/23=
94/5</pre><pre style=3D"font-family: monospace,monospace; white-space: pre-=
wrap;"><span>diff --git a/dev-tools/openvpn-cppcheck-library=2Ecfg b/dev-to=
ols/openvpn-cppcheck-library=2Ecfg</span><br><span>index 37195d8=2E=2E9ea9b=
80 100644</span><br><span>--- a/dev-tools/openvpn-cppcheck-library=2Ecfg</s=
pan><br><span>+++ b/dev-tools/openvpn-cppcheck-library=2Ecfg</span><br><spa=
n>@@ -32,6 +32,7 @@</span><br><span>   &lt;!-- work around macro confusion =
--&gt;</span><br><span>   &lt;define name=3D&quot;CMSG_FIRSTHDR&quot; value=
=3D&quot;cmsg_firsthdr&quot; /&gt;</span><br><span>   &lt;define name=3D&qu=
ot;CMSG_NXTHDR&quot; value=3D&quot;cmsg_nxthdr&quot; /&gt;</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+  &lt;define name=3D&quot;CM_VERSION=
_INT(a, b, c)&quot; value=3D&quot;((a) &amp;lt;&amp;lt; 16 | (b) &amp;lt;&a=
mp;lt; 8 | (c))&quot; /&gt;</span><br><span>   &lt;!-- otherwise a lot of u=
nused variables are shown for enable-small builds --&gt;</span><br><span>  =
 &lt;define name=3D&quot;DMSG_ALWAYS_AVAILABLE&quot; value=3D&quot;1&quot; =
/&gt;</span><br><span>   &lt;!-- cppcheck understands it directly in format=
 string, but not</span><br><span>diff --git a/tests/unit_tests/openvpn/mock=
_msg=2Ec b/tests/unit_tests/openvpn/mock_msg=2Ec</span><br><span>index 3e73=
d19=2E=2E456b859 100644</span><br><span>--- a/tests/unit_tests/openvpn/mock=
_msg=2Ec</span><br><span>+++ b/tests/unit_tests/openvpn/mock_msg=2Ec</span>=
<br><span>@@ -25,19 +25,22 @@</span><br><span> #endif</span><br><span> </sp=
an><br><span> #include &lt;stdarg=2Eh&gt;</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-#include &lt;stddef=2Eh&gt;</span><br><span> #include &=
lt;stdio=2Eh&gt;</span><br><span> #include &lt;stdlib=2Eh&gt;</span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-#include &lt;setjmp=2Eh&gt;</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-#include &lt;stdint=2Eh&gt;</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-#ifndef NO_CMOCKA</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-#include &lt;cmocka=2Eh&gt;=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#endif</span><br><spa=
n> </span><br><span> #include &quot;errlevel=2Eh&quot;</span><br><span> #in=
clude &quot;error=2Eh&quot;</span><br><span> #include &quot;mock_msg=2Eh&qu=
ot;</span><br><span> </span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+#ifndef NO_CMOCKA</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
#include &lt;stddef=2Eh&gt;</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+#include &lt;setjmp=2Eh&gt;</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+#include &lt;stdint=2Eh&gt;</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+#include &lt;cmocka=2Eh&gt;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+#include &quot;test_common=2Eh&quot;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+</span><br><span> msglvl_t x_debug_level =3D 0; /* Def=
ault to (almost) no debugging output */</span><br><span> msglvl_t print_x_d=
ebug_level =3D 0;</span><br><span> </span><br><span>@@ -115,7 +118,7 @@</sp=
an><br><span> void</span><br><span> assert_failed(const char *filename, int=
 line, const char *condition)</span><br><span> {</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-    mock_assert(false, condition ? condition : &=
quot;&quot;, filename, line);</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    mock_assert(false, condition ? condition : &quot;&quot;, file=
name, (ovpn_cmocka_line_t)line);</span><br><span>     /* Keep compiler happ=
y=2E  Should not happen, mock_assert() does not return */</span><br><span> =
    exit(1);</span><br><span> }</span><br><span>diff --git a/tests/unit_tes=
ts/openvpn/test_common=2Eh b/tests/unit_tests/openvpn/test_common=2Eh</span=
><br><span>index 85e099f=2E=2Ee8bdf88 100644</span><br><span>--- a/tests/un=
it_tests/openvpn/test_common=2Eh</span><br><span>+++ b/tests/unit_tests/ope=
nvpn/test_common=2Eh</span><br><span>@@ -20,6 +20,9 @@</span><br><span>  * =
 with this program; if not, see &lt;https://www=2Egnu=2Eorg/licenses/&gt;=
=2E</span><br><span>  */</span><br><span> </span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+#ifndef TEST_COMMON_H</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+#define TEST_COMMON_H</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+</span><br><span> #include &lt;setjmp=2Eh&gt;</s=
pan><br><span> #include &lt;stdio=2Eh&gt;</span><br><span> #include &lt;std=
lib=2Eh&gt;</span><br><span>@@ -31,6 +34,7 @@</span><br><span> </span><br><=
span> /* Do we use cmocka &lt; 2=2E0=2E0? */</span><br><span> #ifndef HAVE_=
CMOCKA_VERSION_H</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</s=
pan><br><span> #define HAVE_OLD_CMOCKA_API 1</span><br><span> /* compat wit=
h various versions of cmocka=2Eh</span><br><span>  * Older versions have La=
rgestIntegralType=2E Newer</span><br><span>@@ -50,6 +54,20 @@</span><br><sp=
an> #define cast_ptr_to_cmocka_value(x)           (x)</span><br><span> #def=
ine assert_int_in_range(value, min, max)  assert_in_range((value), (min), (=
max))</span><br><span> #define assert_uint_in_range(value, min, max) assert=
_in_range((value), (min), (max))</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+typede=
f int ovpn_cmocka_line_t;</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#else</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+#include &lt;cmocka_version=2Eh&gt;</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+/* handle differences in different 2=2Ex versions=
 */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#if CMOCKA_VERSI=
ON_INT &gt;=3D CM_VERSION_INT(2, 0, 3)</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+typedef size_t ovpn_cmocka_line_t;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+#else</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+typedef int ovpn_cmocka_line_t;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+</span><br><span> #endif</span><br><span> </span><br><=
span> /**</span><br><span>@@ -97,3 +115,5 @@</span><br><span> </span><br><s=
pan>     snprintf(buf, bufsize, &quot;%s/%s&quot;, srcdir, filename);</span=
><br><span> }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><span>di=
ff --git a/tests/unit_tests/openvpn/test_provider=2Ec b/tests/unit_tests/op=
envpn/test_provider=2Ec</span><br><span>index 5d31da3=2E=2Ec2c0a41 100644</=
span><br><span>--- a/tests/unit_tests/openvpn/test_provider=2Ec</span><br><=
span>+++ b/tests/unit_tests/openvpn/test_provider=2Ec</span><br><span>@@ -2=
56,7 +256,7 @@</span><br><span> </span><br><span>     if (!mctx || EVP_Dige=
stSignInit_ex(mctx, &amp;pctx, mdname, NULL, NULL, pkey, params) &lt;=3D 0)=
</span><br><span>     {</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-        fail_msg(&quot;Failed to initialize EVP_DigestSignInit_ex()&quot;=
);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        fail_msg(=
&quot;%s&quot;, &quot;Failed to initialize EVP_DigestSignInit_ex()&quot;);<=
/span><br><span>         goto done;</span><br><span>     }</span><br><span>=
 </span><br><span>@@ -266,7 +266,7 @@</span><br><span> </span><br><span>   =
  if ((sig =3D test_calloc(1, siglen)) =3D=3D NULL)</span><br><span>     {<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-        fail_msg(&quot=
;Out of memory&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+        fail_msg(&quot;%s&quot;, &quot;Out of memory&quot;);</span><br><=
span>     }</span><br><span>     assert_int_equal(EVP_DigestSign(mctx, sig,=
 &amp;siglen, (uint8_t *)test_msg, strlen(test_msg)), 1);</span><br></pre><=
p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2394=
?usp=3Demail">change 2394</a>=2E To unsubscribe, or for help writing mail f=
ilters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demai=
l">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailM=
essage"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/=
ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c=
/openvpn/+/2394?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Chang=
e"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: newpatch=
set </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div=
 style=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display=
:none"> Gerrit-Change-Id: Ifaebb8f5e7245c505a29c87f917f92bf16fa8027 </div>
=
<div style=3D"display:none"> Gerrit-Change-Number: 2394 </div>
<div style=
=3D"display:none"> Gerrit-PatchSet: 5 </div>
<div style=3D"display:none"> G=
errit-Owner: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div =
style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2=
549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: R=C4=83z=
van Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:non=
e"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt=
; </div>

</body></html>
--dLlXD6vKaTI=--


--===============2923973139993396160==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============2923973139993396160==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============2923973139993396160==--

