Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46A67606A32F
	for <openvpn-devel@archiver.kernel.org>; Thu,  3 Dec 2026 12:49:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Zv48Yw24;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=itqQqd4d;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=fdfsIVmu;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=TuFUzbq7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=6BgkEWwb0Gwmn6csNF+SHx6woX939l8C6TfGW6Lf760=; b=Zv48Yw24A4KB4T9ktubMAUZUZt
	27rdJSKOsVgH3tfLUSnTpX20LyCB2dyZzHBoB1xuNPfL/fIENiF0g/s1GhxxWg53QO/kVv4IVNz6h
	KW3+75r61cheGZiQi3RwVrEL8QOzha9o+9FxH7VWEITkbzHC3nxrSeYt6eDfUCEafZ1A=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xZ6Fy-000000004Xq-1Zns;
	Thu, 03 Dec 2026 12:49:50 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xZ6Fw-000000004Xh-29Lt
 for openvpn-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 12:49:48 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=UPzqWtklebISMgnzR2/EfvcJaU/xkQhOFGgMyDTz7GQ=; b=itqQqd4dHmmMAAnH1snKNJQInO
 xPfDuvrhhvFUj+e2TKuLvxMerIVy5RoYCXRNOJqrep0fHihG7Rfzq2vope5ylqn099tszCTP3CYYt
 Ecyzl1mFqDuvaJalWTZyK5kMugGKPPl9wd69jMmt4H/GuShR+GIsXyGZ9PQYXZRNQI+M=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=UPzqWtklebISMgnzR2/EfvcJaU/xkQhOFGgMyDTz7GQ=; b=fdfsIVmuuMZD1W+J0i3IWqSBQy
 cFBWW0+//VtyW3DrTCVn8RWwFK04lMi+Wx/wJkhKe0R4lBqE0Q35Ai2d27esCnzaH3VyQFJeSE9yh
 u2IGST0uHHwD3U06au0SUrgJZTtnk7jwhWtlellyjkwM3QIn/JPH/UgIin7GfddEahs0=;
Received: from mail-wr1-f48.google.com ([209.85.221.48])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xZ6Ft-000000006fu-2oD8 for openvpn-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 12:49:48 +0000
Received: by mail-wr1-f48.google.com with SMTP id
 ffacd0b85a97d-490d59c3edaso635915f8f.1
 for <openvpn-devel@lists.sourceforge.net>;
 Thu, 03 Dec 2026 04:49:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796302179; x=1796906979; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=UPzqWtklebISMgnzR2/EfvcJaU/xkQhOFGgMyDTz7GQ=;
 b=TuFUzbq79QdmA2nmnpDR8mJQTPtxMsO6afOqHRCtWAiufLtAQQGvVV97ncBP7q0pmO
 wen1GZ3eS2b+SZXBE/b7VGBrN9sB60rNdkXHwQuSzGVfLF05SL40IRxXRjmhbdkiPAOS
 vrXrh4L7esqSq1k0vZV93c7ZsOh+/b9SsrI7SLwwY4x/F6xyVuYocobX26vXlKPqBSdq
 6rR71MNeVL3udvGLYlmRFMR8rUJFXxRW6IKT/2nelZRj+J/rFP5NmKkcNoMOWFKG6bO1
 fQDZLzB8m8lG+Wuw2CSGCRFU9JoeVNu8MHc1vMW1ThoN39IFCanlh3HaVXTnTIVVrjjt
 G7gA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796302179; x=1796906979;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=UPzqWtklebISMgnzR2/EfvcJaU/xkQhOFGgMyDTz7GQ=;
 b=QwGNUgKZ98yBl2ovGi9vFqfjOcZTasT0XKjV04FUsQXrC86gNZcPt/doyg+yxX1uL7
 Kg+2NKddUPC1g7xnBtDWLk1liGsD0rOdfszGlpUZs4cr7vA1DeppQv4MpL/878mYvoYS
 SfZo/pBIbeHPcLr4oei2L4sKm//JsePS4ielRmQcpasGVsquTAS9X8xstsxe0+gtiq/J
 COkYnbxav7FM5m0X5yWcuCUknmd5AQ325LZMMJ0ywMfTZkL63WNpmj/ZxTVfl1LgQFcK
 UxKGhL5XLPfn776oKZAz2yn6shkWbUDdlRYTpd9/G0b2jBb1X7scW6p0yEl9EP3Ct0c4
 K4mA==
X-Gm-Message-State: APuU4Z+ovll7iAr7kgmJekvbRjVteV/HgTsiZMn5H4AwbZN5NkJsyJON
 /JapCf+GHOZXE1CynIkxhJTv+FsqOw70eHYXJlFoObF5QKwWM3XNeWAiOLwi0Uzy8RLyJ60cMBm
 9zgPPtS0uMijl/talVWaxeUnfTq4zoKKpKEj1cXQkzLTjTAFC/eC+RWPJuQgyx5bdiiRrcsXGHf
 jYyPBC0w==
X-Gm-Gg: AZFdTZebny8KeECaXOaQ+P2juGmroKnAbxTbMobTKHDGyo5CbuE9ltgNU+HXD4wSE/j
 tBdSa8ZJSFP+yy3v/ORS3dZqmRVypRq1pPCWkzbSbhl2tbH1YsjL8vKQvhJSGF/55SMKq2yrykS
 d2Cnv40W2EeW2nAbzjT9k2KJmJ0aiEybZIiXpyiqm1qhrSdrd+Vbyoc+Dg59lam9BS5yIzGafUW
 c2KWA9xnD5oALjhYrt6b7X9BWgJlsbnSKRs0UIHdrfgYqIMNVAUSj7jAL7pNZJ8+CmvGimF/Ik3
 w9rNuyukQA+IXmK9MSZnrGe4VgxwTq0QyGSmv2i81Is/vxkF0tu3kPtCgrtyjm2zubklJi4FJ0r
 Kqf5Pk9misYUpSThhyH/4R7hyrPS9mVmGvrcMz2yAko0WtivS/42IxWcEbJEu5CZAhS8LO2J7TO
 yamHZk0aXDojq7NCdZhO4n+FeBORrOYe3Adqy33dTN4XidCePyv/PbI2psnl2Ebfp9oU4IkqcbT
 bOi5FNa/OBMWJnq/boLUt2Xla2q8nCEml5n9B4N1w/r1UgEdB4SIgIPEyX9xyWscrWj/g8Ee0M8
 +98cu8MjcZW1/I6kJ7IG5OehCcGJAb54Yfzw5laV+Sn/YpAXlHEY4XW6W/DgKDzdlcWmXSMG93l
 T0zUtHcZO4jQvX+7rMR8toO8/DcuB95aehff5DerMALVzVo8NrjUynd1cWITYlubbY7YcC1Y9gu
 yit6p4dt+QaLQP2CM=
X-Received: by 2002:a05:6000:29d8:b0:4a7:dcc2:a36f with SMTP id
 ffacd0b85a97d-4cf4c0f7bcbmr2615757f8f.26.1796302178904; 
 Thu, 03 Dec 2026 04:49:38 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6c61f558sm85831218f8f.58.2026.12.03.04.49.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 04:49:38 -0800 (PST)
X-Google-Original-From: "Frank Lichtenheld (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Thu, 3 Dec 2026 12:49:36 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: Ifaebb8f5e7245c505a29c87f917f92bf16fa8027
X-Gerrit-Change-Number: 2394
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2394?usp=email>
X-Gerrit-Commit: 0ef03ce6abcdc821fd3e281505cffa2fa7cd1d73
In-Reply-To: <gerrit.1796230718000.Ifaebb8f5e7245c505a29c87f917f92bf16fa8027@gerrit.openvpn.net>
References: <gerrit.1796230718000.Ifaebb8f5e7245c505a29c87f917f92bf16fa8027@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MjMwNzE4MDAwLklmYWViYjhmNWU3MjQ1YzUwNWEyOWM4N2Y5MTdmOTJiZjE2ZmE4MDI3QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <089ab0cc75e41ac1384f1e3a4a06ec58096742bc-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xZ6Ft-000000006fu-2oD8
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
From: "Frank Lichtenheld \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: frank@lichtenheld.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Frank Lichtenheld \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============9060647096608324965=="
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============9060647096608324965==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="qDrHuRB9W8g="; charset=UTF-8

--qDrHuRB9W8g=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe, =


I'd like you to reexamine a change=2E Please visit

    https://gerrit=2E=
openvpn=2Enet/c/openvpn/+/2394?usp=3Demail

to look at the new patch set (#=
3)=2E


Change subject: unit_tests: Fix build with CMocka 2=2E0=2E3
=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

unit_tests: Fix bui=
ld with CMocka 2=2E0=2E3

As seen in Fedora Rawhide builds=2E

- mock_asser=
t type for line argument changed, make sure
  we avoid sign conversion erro=
rs=2E
- fail_msg doesn't seem to work without and VA_ARGS anymore=2E
  This=
 might or might not be a bug (the documentation hasn't
  changed, but work =
around it either way)=2E

Change-Id: Ifaebb8f5e7245c505a29c87f917f92bf16fa8=
027
Signed-off-by: Frank Lichtenheld <frank@lichtenheld=2Ecom>
---
M dev-to=
ols/openvpn-cppcheck-library=2Ecfg
M tests/unit_tests/openvpn/mock_msg=2Ec
=
M tests/unit_tests/openvpn/test_common=2Eh
M tests/unit_tests/openvpn/test_=
provider=2Ec
4 files changed, 25 insertions(+), 3 deletions(-)


  git pull=
 ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/94/2394/3

diff --=
git a/dev-tools/openvpn-cppcheck-library=2Ecfg b/dev-tools/openvpn-cppcheck=
-library=2Ecfg
index 37195d8=2E=2E9ea9b80 100644
--- a/dev-tools/openvpn-cp=
pcheck-library=2Ecfg
+++ b/dev-tools/openvpn-cppcheck-library=2Ecfg
@@ -32,=
6 +32,7 @@
   <!-- work around macro confusion -->
   <define name=3D"CMSG_=
FIRSTHDR" value=3D"cmsg_firsthdr" />
   <define name=3D"CMSG_NXTHDR" value=
=3D"cmsg_nxthdr" />
+  <define name=3D"CM_VERSION_INT(a, b, c)" value=3D"((=
a) &lt;&lt; 16 | (b) &lt;&lt; 8 | (c))" />
   <!-- otherwise a lot of unuse=
d variables are shown for enable-small builds -->
   <define name=3D"DMSG_A=
LWAYS_AVAILABLE" value=3D"1" />
   <!-- cppcheck understands it directly in=
 format string, but not
diff --git a/tests/unit_tests/openvpn/mock_msg=2Ec =
b/tests/unit_tests/openvpn/mock_msg=2Ec
index 3e73d19=2E=2Eb3b00a0 100644
-=
-- a/tests/unit_tests/openvpn/mock_msg=2Ec
+++ b/tests/unit_tests/openvpn/m=
ock_msg=2Ec
@@ -37,6 +37,7 @@
 #include "errlevel=2Eh"
 #include "error=2Eh=
"
 #include "mock_msg=2Eh"
+#include "test_common=2Eh"
 
 msglvl_t x_debug_=
level =3D 0; /* Default to (almost) no debugging output */
 msglvl_t print_=
x_debug_level =3D 0;
@@ -115,7 +116,7 @@
 void
 assert_failed(const char *f=
ilename, int line, const char *condition)
 {
-    mock_assert(false, condit=
ion ? condition : "", filename, line);
+    mock_assert(false, condition ? =
condition : "", filename, (ovpn_cmocka_line_t)line);
     /* Keep compiler =
happy=2E  Should not happen, mock_assert() does not return */
     exit(1);=

 }
diff --git a/tests/unit_tests/openvpn/test_common=2Eh b/tests/unit_test=
s/openvpn/test_common=2Eh
index 85e099f=2E=2Ee8bdf88 100644
--- a/tests/uni=
t_tests/openvpn/test_common=2Eh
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
Gerrit-PatchSet: 3
Gerrit-Owner: Fran=
k Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne=
-openvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esou=
rceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>=


--qDrHuRB9W8g=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Frank Lichtenheld <strong>upl=
oaded patch set #3</strong> to this change=2E</p><p><a href=3D"https://gerr=
it=2Eopenvpn=2Enet/c/openvpn/+/2394?usp=3Demail">View Change</a></p><pre cl=
ass=3D"blocks" style=3D"font-family: monospace,monospace; white-space: pre-=
wrap;">unit_tests: Fix build with CMocka 2=2E0=2E3<br><br>As seen in Fedora=
 Rawhide builds=2E<br><br>- mock_assert type for line argument changed, mak=
e sure<br>  we avoid sign conversion errors=2E<br>- fail_msg doesn&#39;t se=
em to work without and VA_ARGS anymore=2E<br>  This might or might not be a=
 bug (the documentation hasn&#39;t<br>  changed, but work around it either =
way)=2E<br><br>Change-Id: Ifaebb8f5e7245c505a29c87f917f92bf16fa8027<br>Sign=
ed-off-by: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt;<br>---<br>M de=
v-tools/openvpn-cppcheck-library=2Ecfg<br>M tests/unit_tests/openvpn/mock_m=
sg=2Ec<br>M tests/unit_tests/openvpn/test_common=2Eh<br>M tests/unit_tests/=
openvpn/test_provider=2Ec<br>4 files changed, 25 insertions(+), 3 deletions=
(-)<br><br></pre><pre class=3D"blocks" style=3D"font-family: monospace,mono=
space; white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/=
openvpn refs/changes/94/2394/3</pre><pre style=3D"font-family: monospace,mo=
nospace; white-space: pre-wrap;"><span>diff --git a/dev-tools/openvpn-cppch=
eck-library=2Ecfg b/dev-tools/openvpn-cppcheck-library=2Ecfg</span><br><spa=
n>index 37195d8=2E=2E9ea9b80 100644</span><br><span>--- a/dev-tools/openvpn=
-cppcheck-library=2Ecfg</span><br><span>+++ b/dev-tools/openvpn-cppcheck-li=
brary=2Ecfg</span><br><span>@@ -32,6 +32,7 @@</span><br><span>   &lt;!-- wo=
rk around macro confusion --&gt;</span><br><span>   &lt;define name=3D&quot=
;CMSG_FIRSTHDR&quot; value=3D&quot;cmsg_firsthdr&quot; /&gt;</span><br><spa=
n>   &lt;define name=3D&quot;CMSG_NXTHDR&quot; value=3D&quot;cmsg_nxthdr&qu=
ot; /&gt;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  &lt;defi=
ne name=3D&quot;CM_VERSION_INT(a, b, c)&quot; value=3D&quot;((a) &amp;lt;&a=
mp;lt; 16 | (b) &amp;lt;&amp;lt; 8 | (c))&quot; /&gt;</span><br><span>   &l=
t;!-- otherwise a lot of unused variables are shown for enable-small builds=
 --&gt;</span><br><span>   &lt;define name=3D&quot;DMSG_ALWAYS_AVAILABLE&qu=
ot; value=3D&quot;1&quot; /&gt;</span><br><span>   &lt;!-- cppcheck underst=
ands it directly in format string, but not</span><br><span>diff --git a/tes=
ts/unit_tests/openvpn/mock_msg=2Ec b/tests/unit_tests/openvpn/mock_msg=2Ec<=
/span><br><span>index 3e73d19=2E=2Eb3b00a0 100644</span><br><span>--- a/tes=
ts/unit_tests/openvpn/mock_msg=2Ec</span><br><span>+++ b/tests/unit_tests/o=
penvpn/mock_msg=2Ec</span><br><span>@@ -37,6 +37,7 @@</span><br><span> #inc=
lude &quot;errlevel=2Eh&quot;</span><br><span> #include &quot;error=2Eh&quo=
t;</span><br><span> #include &quot;mock_msg=2Eh&quot;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+#include &quot;test_common=2Eh&quot;</spa=
n><br><span> </span><br><span> msglvl_t x_debug_level =3D 0; /* Default to =
(almost) no debugging output */</span><br><span> msglvl_t print_x_debug_lev=
el =3D 0;</span><br><span>@@ -115,7 +116,7 @@</span><br><span> void</span><=
br><span> assert_failed(const char *filename, int line, const char *conditi=
on)</span><br><span> {</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-    mock_assert(false, condition ? condition : &quot;&quot;, filename, lin=
e);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    mock_assert(=
false, condition ? condition : &quot;&quot;, filename, (ovpn_cmocka_line_t)=
line);</span><br><span>     /* Keep compiler happy=2E  Should not happen, m=
ock_assert() does not return */</span><br><span>     exit(1);</span><br><sp=
an> }</span><br><span>diff --git a/tests/unit_tests/openvpn/test_common=2Eh=
 b/tests/unit_tests/openvpn/test_common=2Eh</span><br><span>index 85e099f=
=2E=2Ee8bdf88 100644</span><br><span>--- a/tests/unit_tests/openvpn/test_co=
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
</span><br><span>@@ -50,6 +54,20 @@</span><br><span> #define cast_ptr_to_cm=
ocka_value(x)           (x)</span><br><span> #define assert_int_in_range(va=
lue, min, max)  assert_in_range((value), (min), (max))</span><br><span> #de=
fine assert_uint_in_range(value, min, max) assert_in_range((value), (min), =
(max))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+typedef int ovpn_cmocka_line_t;<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+#else</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+#include &lt;cmocka_version=2Eh&gt;</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
/* handle differences in different 2=2Ex versions */</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+#if CMOCKA_VERSION_INT &gt;=3D CM_VERSION=
_INT(2, 0, 3)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+typede=
f size_t ovpn_cmocka_line_t;</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+#else</span><br><span style=3D"color: hsl(120, 100%, 40%);">+typed=
ef int ovpn_cmocka_line_t;</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+#endif</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span=
><br><span> #endif</span><br><span> </span><br><span> /**</span><br><span>@=
@ -97,3 +115,5 @@</span><br><span> </span><br><span>     snprintf(buf, bufs=
ize, &quot;%s/%s&quot;, srcdir, filename);</span><br><span> }</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+#endif</span><br><span>diff --git a/tests/unit_tests=
/openvpn/test_provider=2Ec b/tests/unit_tests/openvpn/test_provider=2Ec</sp=
an><br><span>index 5d31da3=2E=2Ec2c0a41 100644</span><br><span>--- a/tests/=
unit_tests/openvpn/test_provider=2Ec</span><br><span>+++ b/tests/unit_tests=
/openvpn/test_provider=2Ec</span><br><span>@@ -256,7 +256,7 @@</span><br><s=
pan> </span><br><span>     if (!mctx || EVP_DigestSignInit_ex(mctx, &amp;pc=
tx, mdname, NULL, NULL, pkey, params) &lt;=3D 0)</span><br><span>     {</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-        fail_msg(&quot;Fa=
iled to initialize EVP_DigestSignInit_ex()&quot;);</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+        fail_msg(&quot;%s&quot;, &quot;Faile=
d to initialize EVP_DigestSignInit_ex()&quot;);</span><br><span>         go=
to done;</span><br><span>     }</span><br><span> </span><br><span>@@ -266,7=
 +266,7 @@</span><br><span> </span><br><span>     if ((sig =3D test_calloc(=
1, siglen)) =3D=3D NULL)</span><br><span>     {</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-        fail_msg(&quot;Out of memory&quot;);</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+        fail_msg(&quot;%=
s&quot;, &quot;Out of memory&quot;);</span><br><span>     }</span><br><span=
>     assert_int_equal(EVP_DigestSign(mctx, sig, &amp;siglen, (uint8_t *)te=
st_msg, strlen(test_msg)), 1);</span><br></pre><p>To view, visit <a href=3D=
"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2394?usp=3Demail">change 2394</=
a>=2E To unsubscribe, or for help writing mail filters, visit <a href=3D"ht=
tps://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div =
itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope item=
prop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=
=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2394?usp=3Demai=
l"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<div sty=
le=3D"display:none"> Gerrit-MessageType: newpatchset </div>
<div style=3D"d=
isplay:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> G=
errit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: =
Ifaebb8f5e7245c505a29c87f917f92bf16fa8027 </div>
<div style=3D"display:none=
"> Gerrit-Change-Number: 2394 </div>
<div style=3D"display:none"> Gerrit-Pa=
tchSet: 3 </div>
<div style=3D"display:none"> Gerrit-Owner: Frank Lichtenhe=
ld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerr=
it-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div st=
yle=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Eso=
urceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: A=
rne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>

</body></html>
--qDrHuRB9W8g=--


--===============9060647096608324965==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============9060647096608324965==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============9060647096608324965==--

