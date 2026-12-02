Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FFCD606A31A
	for <openvpn-devel@archiver.kernel.org>; Wed,  2 Dec 2026 16:59:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=JN57lx6N;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=h0zxSL0z;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=dluFmBpJ;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=V260XFRr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=aG9GUhJmJth9piR95U1i8rxm8Bd7OlRczQqdhDzHGDw=; b=JN57lx6NGmy0IVWHxsGwSRJeUd
	BPCzkEVIlP8IIgmJf/q+KSD6B+OFnmKD4OTC9BcuTI1j44aGiVTQbrknAZlncpefsUrr8Wj3f4XVc
	U3AqQ9oFU54hfzqp9d3lo1RMKAlSrYDMv+q5wv9110g+z0TNLMcrK4ha/9o7LWdF1P80=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xYnfx-000000001Sh-0ehG;
	Wed, 02 Dec 2026 16:59:25 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xYnff-000000001RZ-3MiR
 for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 16:59:07 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=slICL1QzUruWew83e8Hgi9TocZM5mQaMYEtlq8iwL9I=; b=h0zxSL0zppJbc99yzwzZ5pWNgB
 YhUOFtqy5nFoQPXSeWPB7lidT0UzgBHtjczsHBDRvKFq+5lkcTAA40ZqYHXUWauJqInpl8K9Ery9L
 otyVgiVxs5a6foRc6J60xYqvM/E5pWDrig1AFGPpkuPlXWV43QNJSFJ9I3d2zL0FCc14=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=slICL1QzUruWew83e8Hgi9TocZM5mQaMYEtlq8iwL9I=; b=dluFmBpJj5xDqPomEI+MJNXhNG
 psJKqLW98Dt4HhyPpn7FFBrxZMwLHN9rf7e4hsRRJEdUrTI5CFBdWM+LeyuBIRuWHmuvytU8a1E0y
 Z4wTnnM81QQIFUNHbeQNr8xpIDWW7AgSl2gkKnDt7XYPSjKU71x/euFlU0s2Vgb/fsVE=;
Received: from mail-wm1-f45.google.com ([209.85.128.45])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xYnfL-000000002Sz-3Os1 for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 16:59:04 +0000
Received: by mail-wm1-f45.google.com with SMTP id
 5b1f17b1804b1-4a9a8d6cea8so265105e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 02 Dec 2026 08:58:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796230721; x=1796835521; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=slICL1QzUruWew83e8Hgi9TocZM5mQaMYEtlq8iwL9I=;
 b=V260XFRrTYpwPtrjtSkbAx19EDtlr3A671iaG0fbsYUnE01ovzGVHMjSv38pYuv/e5
 cAibn6C8H3o7U++MOFCS2AVyDm9c1QQnRaSR3GlzgADypU0sgJUxjmP1UHuDxYIYpjxQ
 z2cVsI8lJNmQ332QGYjQvJnwR+Z9ZCgklU9oUR9Rtd4+6EUT8dIJ4OAf+O2nBiqpV6x6
 ngOzN23tp2VbsObb13KXAQh0QHo5ar7Z1g4K9ZZjv/Saa8BsPP7xNMtVQguN29ETOIvr
 VpfWcng3tDIT7wEh2jCxcMuQ54VAAIzfas5bGw+I2C0Bk1uClUMq9d3SsBYt74DjsJn3
 spDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796230721; x=1796835521;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=slICL1QzUruWew83e8Hgi9TocZM5mQaMYEtlq8iwL9I=;
 b=fF15yAIqKIj/kY1cDt6XO1EVHzmnyi3nyDVqonpA3M76BOcbfiyjpSf5aZwyODys6H
 igcbo9Hfi2z/EO2Qqq6mcAAZ0t2d43YxN1VnUlWB71Mc5JkrvEqK3wlJ3o2iXJDkrDsQ
 y+yT4k9ANTyED/Ikug3m1LKOqbcypKR0hCwWIZ9dU7VI15zNa5Fta75GZQUqJTu0pDET
 J8fBbKD4Wpt5Qch5+eiJrB8yg8Odsfy1feDkImBZbJd8TxokZ4rEfPB9a1hdJYv7txXR
 RTn8ZaUFNbI5RMQajzeyyzD87lLhuzV2s0/K0RaGQi6g2uLRBuIMsIreD97I2+NznQaS
 bHhA==
X-Gm-Message-State: APuU4Z/NgF8B8NvfAo1ThWPG1QVzE6dLfabTth4EHKi7krgYUmOcb5PU
 sAd846WwXFz2U1yVR33hxB9zVybn9UgbX0csmXiB0yk5k/2UNCcXndf5dJuoLKfaC7hKW4eygar
 +UlEwZ/HBZ16u5G1cevSwx7MBPFShZsNKXb/Uv/f1MnPb4s1ldLga1hEJIIRiqy19OvrvcCKd2A
 TFcku6cw==
X-Gm-Gg: AZFdTZc4FhyhKVzcp42vrGEllA1k9qTg062GqGLocYdTp2EmLRELphn/HJw5V1PmcFF
 sV4B/8dkWJPh6YlRT5TV2G33879UN9zAfO3Qea35/bt3mAKgBK7gplYLibUG+mImFIcF2e4uD64
 +vjOXq85WMsDaPfAsQwK/9OUyMZh+nEoXRR59t75dSGFmMfcgmwJCNd4DuCXFqb/aaKakoGRW3y
 87CDB9vAH1l47ePT7VdLCZahQWofej/f3xJNz0oX4/fhpx0ngt/zBgvfUE/W94rOJln9POFcRqX
 1JRy3jhN2B2D+f8FWNFqgY9vM0g8DKl3J60njuH8dyEWRBvpsjtmSgHryG+AhgLBs89qgZjlmst
 6JmGazUAmSLME7aV46CB0wC1gw17K6Xmju69PNLFibp4IWqg8js7GKN0OCdsKhUEUbK6MzUTXt2
 EAiXtOkgS1TBCGT6UTjSOOhinHvNHJTmQs2jF6At6EghLMkVys+ia6X7T/68CKdLGo224HZ5dZ2
 XAfosppS2K0e0A76IcXmoaMGrxfobP3iCO5XrPGIcUFQ/FubcbHZEHLFmHruSmsGCdv/pFcMi49
 /bGMjDWPn7zFQSD2mfQ+GUivYynA00BmOAVsReOEcmyFNr9cjnKltgpN+4sYHGey97ll1oIsMj0
 qUS2PZQNeJXWva7K01WAW9CfAwa4+c9n5WQN9nw92qRtv+MyM5q4v7MtSaCCfi8/FyoLtDD4TMD
 jBrXIc99FaAzx58A==
X-Received: by 2002:a05:600c:3b10:b0:4bb:db77:2a59 with SMTP id
 5b1f17b1804b1-4bbdb7730a3mr30758795e9.14.1796230720995; 
 Wed, 02 Dec 2026 08:58:40 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbdff53b41sm1499235e9.0.2026.12.02.08.58.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 08:58:40 -0800 (PST)
X-Google-Original-From: "Frank Lichtenheld (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 2 Dec 2026 16:58:40 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: Ifaebb8f5e7245c505a29c87f917f92bf16fa8027
X-Gerrit-Change-Number: 2394
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2394?usp=email>
X-Gerrit-Commit: cd231c27e78e6e39cf0ce5a4c57046b2d17e24d3
References: <gerrit.1796230718000.Ifaebb8f5e7245c505a29c87f917f92bf16fa8027@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MjMwNzE4MDAwLklmYWViYjhmNWU3MjQ1YzUwNWEyOWM4N2Y5MTdmOTJiZjE2ZmE4MDI3QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <cf56afe0fa13e752529cc69f6e7dbadf947ed926-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xYnfL-000000002Sz-3Os1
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
Content-Type: multipart/mixed; boundary="===============1203936202045777761=="
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1203936202045777761==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="66UAaIVynCw="; charset=UTF-8

--66UAaIVynCw=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2394?usp=3Demail

to review the following change=2E
=


Change subject: unit_tests: Fix build with CMocka 2=2E0=2E3
=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

unit_tests: Fix build wit=
h CMocka 2=2E0=2E3

As seen in Fedora Rawhide builds=2E

- mock_assert type=
 for line argument changed, make sure
  we avoid sign conversion errors=2E
=
- fail_msg doesn't seem to work without and VA_ARGS anymore=2E
  This might=
 or might not be a bug (the documentation hasn't
  changed, but work around=
 it either way)=2E

Change-Id: Ifaebb8f5e7245c505a29c87f917f92bf16fa8027
Si=
gned-off-by: Frank Lichtenheld <frank@lichtenheld=2Ecom>
---
M tests/unit_t=
ests/openvpn/mock_msg=2Ec
M tests/unit_tests/openvpn/test_common=2Eh
M test=
s/unit_tests/openvpn/test_provider=2Ec
3 files changed, 16 insertions(+), 3=
 deletions(-)



  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs=
/changes/94/2394/1

diff --git a/tests/unit_tests/openvpn/mock_msg=2Ec b/te=
sts/unit_tests/openvpn/mock_msg=2Ec
index 3e73d19=2E=2Eb3b00a0 100644
--- a=
/tests/unit_tests/openvpn/mock_msg=2Ec
+++ b/tests/unit_tests/openvpn/mock_=
msg=2Ec
@@ -37,6 +37,7 @@
 #include "errlevel=2Eh"
 #include "error=2Eh"
 #=
include "mock_msg=2Eh"
+#include "test_common=2Eh"
 
 msglvl_t x_debug_leve=
l =3D 0; /* Default to (almost) no debugging output */
 msglvl_t print_x_de=
bug_level =3D 0;
@@ -115,7 +116,7 @@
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
index 85e099f=2E=2E33dbbc0 100644
--- a/tests/unit_te=
sts/openvpn/test_common=2Eh
+++ b/tests/unit_tests/openvpn/test_common=2Eh
=
@@ -50,6 +50,18 @@
 #define cast_ptr_to_cmocka_value(x)           (x)
 #def=
ine assert_int_in_range(value, min, max)  assert_in_range((value), (min), (=
max))
 #define assert_uint_in_range(value, min, max) assert_in_range((value=
), (min), (max))
+
+#else
+
+#include <cmocka_version=2Eh>
+
+/* handle dif=
ferences in different 2=2Ex versions */
+#if CMOCKA_VERSION_INT >=3D CM_VER=
SION_INT(2, 0, 3)
+typedef size_t ovpn_cmocka_line_t;
+#else
+typedef int o=
vpn_cmocka_line_t;
+#endif
+
 #endif
 
 /**
diff --git a/tests/unit_tests/o=
penvpn/test_provider=2Ec b/tests/unit_tests/openvpn/test_provider=2Ec
index=
 5d31da3=2E=2Ec2c0a41 100644
--- a/tests/unit_tests/openvpn/test_provider=
=2Ec
+++ b/tests/unit_tests/openvpn/test_provider=2Ec
@@ -256,7 +256,7 @@
 =

     if (!mctx || EVP_DigestSignInit_ex(mctx, &pctx, mdname, NULL, NULL, p=
key, params) <=3D 0)
     {
-        fail_msg("Failed to initialize EVP_Dig=
estSignInit_ex()");
+        fail_msg("%s", "Failed to initialize EVP_Diges=
tSignInit_ex()");
         goto done;
     }
 
@@ -266,7 +266,7 @@
 
     i=
f ((sig =3D test_calloc(1, siglen)) =3D=3D NULL)
     {
-        fail_msg("=
Out of memory");
+        fail_msg("%s", "Out of memory");
     }
     asse=
rt_int_equal(EVP_DigestSign(mctx, sig, &siglen, (uint8_t *)test_msg, strlen=
(test_msg)), 1);
 

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/ope=
nvpn/+/2394?usp=3Demail
To unsubscribe, or for help writing mail filters, v=
isit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageTyp=
e: newchange
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id=
: Ifaebb8f5e7245c505a29c87f917f92bf16fa8027
Gerrit-Change-Number: 2394
Gerr=
it-PatchSet: 1
Gerrit-Owner: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Ge=
rrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn=
-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Arne Sch=
wabe <arne-openvpn@rfc2549=2Eorg>

--66UAaIVynCw=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Frank Lichtenheld would like =
Arne Schwabe to <strong>review</strong> this change=2E
</p><p><a href=3D"ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2394?usp=3Demail">View Change</a><=
/p><pre class=3D"blocks" style=3D"font-family: monospace,monospace; white-s=
pace: pre-wrap;">unit_tests: Fix build with CMocka 2=2E0=2E3<br><br>As seen=
 in Fedora Rawhide builds=2E<br><br>- mock_assert type for line argument ch=
anged, make sure<br>  we avoid sign conversion errors=2E<br>- fail_msg does=
n&#39;t seem to work without and VA_ARGS anymore=2E<br>  This might or migh=
t not be a bug (the documentation hasn&#39;t<br>  changed, but work around =
it either way)=2E<br><br>Change-Id: Ifaebb8f5e7245c505a29c87f917f92bf16fa80=
27<br>Signed-off-by: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt;<br>-=
--<br>M tests/unit_tests/openvpn/mock_msg=2Ec<br>M tests/unit_tests/openvpn=
/test_common=2Eh<br>M tests/unit_tests/openvpn/test_provider=2Ec<br>3 files=
 changed, 16 insertions(+), 3 deletions(-)<br><br></pre><pre class=3D"block=
s" style=3D"font-family: monospace,monospace; white-space: pre-wrap;">git p=
ull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/94/2394/1</pre>=
<pre style=3D"font-family: monospace,monospace; white-space: pre-wrap;"><sp=
an>diff --git a/tests/unit_tests/openvpn/mock_msg=2Ec b/tests/unit_tests/op=
envpn/mock_msg=2Ec</span><br><span>index 3e73d19=2E=2Eb3b00a0 100644</span>=
<br><span>--- a/tests/unit_tests/openvpn/mock_msg=2Ec</span><br><span>+++ b=
/tests/unit_tests/openvpn/mock_msg=2Ec</span><br><span>@@ -37,6 +37,7 @@</s=
pan><br><span> #include &quot;errlevel=2Eh&quot;</span><br><span> #include =
&quot;error=2Eh&quot;</span><br><span> #include &quot;mock_msg=2Eh&quot;</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+#include &quot;test_co=
mmon=2Eh&quot;</span><br><span> </span><br><span> msglvl_t x_debug_level =
=3D 0; /* Default to (almost) no debugging output */</span><br><span> msglv=
l_t print_x_debug_level =3D 0;</span><br><span>@@ -115,7 +116,7 @@</span><b=
r><span> void</span><br><span> assert_failed(const char *filename, int line=
, const char *condition)</span><br><span> {</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-    mock_assert(false, condition ? condition : &quot;=
&quot;, filename, line);</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    mock_assert(false, condition ? condition : &quot;&quot;, filename,=
 (ovpn_cmocka_line_t)line);</span><br><span>     /* Keep compiler happy=2E =
 Should not happen, mock_assert() does not return */</span><br><span>     e=
xit(1);</span><br><span> }</span><br><span>diff --git a/tests/unit_tests/op=
envpn/test_common=2Eh b/tests/unit_tests/openvpn/test_common=2Eh</span><br>=
<span>index 85e099f=2E=2E33dbbc0 100644</span><br><span>--- a/tests/unit_te=
sts/openvpn/test_common=2Eh</span><br><span>+++ b/tests/unit_tests/openvpn/=
test_common=2Eh</span><br><span>@@ -50,6 +50,18 @@</span><br><span> #define=
 cast_ptr_to_cmocka_value(x)           (x)</span><br><span> #define assert_=
int_in_range(value, min, max)  assert_in_range((value), (min), (max))</span=
><br><span> #define assert_uint_in_range(value, min, max) assert_in_range((=
value), (min), (max))</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#else</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+#include &lt;cmocka_version=2Eh&gt;</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+/* handle differences in different 2=2Ex versions */<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+#if CMOCKA_VERSION_I=
NT &gt;=3D CM_VERSION_INT(2, 0, 3)</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+typedef size_t ovpn_cmocka_line_t;</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+#else</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+typedef int ovpn_cmocka_line_t;</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+#endif</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+</span><br><span> #endif</span><br><span> </span><br><span> =
/**</span><br><span>diff --git a/tests/unit_tests/openvpn/test_provider=2Ec=
 b/tests/unit_tests/openvpn/test_provider=2Ec</span><br><span>index 5d31da3=
=2E=2Ec2c0a41 100644</span><br><span>--- a/tests/unit_tests/openvpn/test_pr=
ovider=2Ec</span><br><span>+++ b/tests/unit_tests/openvpn/test_provider=2Ec=
</span><br><span>@@ -256,7 +256,7 @@</span><br><span> </span><br><span>    =
 if (!mctx || EVP_DigestSignInit_ex(mctx, &amp;pctx, mdname, NULL, NULL, pk=
ey, params) &lt;=3D 0)</span><br><span>     {</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-        fail_msg(&quot;Failed to initialize EVP_Dig=
estSignInit_ex()&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+        fail_msg(&quot;%s&quot;, &quot;Failed to initialize EVP_Digest=
SignInit_ex()&quot;);</span><br><span>         goto done;</span><br><span> =
    }</span><br><span> </span><br><span>@@ -266,7 +266,7 @@</span><br><span=
> </span><br><span>     if ((sig =3D test_calloc(1, siglen)) =3D=3D NULL)</=
span><br><span>     {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
        fail_msg(&quot;Out of memory&quot;);</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+        fail_msg(&quot;%s&quot;, &quot;Out of memo=
ry&quot;);</span><br><span>     }</span><br><span>     assert_int_equal(EVP=
_DigestSign(mctx, sig, &amp;siglen, (uint8_t *)test_msg, strlen(test_msg)),=
 1);</span><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2394?usp=3Demail">change 2394</a>=2E To unsubscribe, or =
for help writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2E=
net/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"htt=
p://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=
=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://=
gerrit=2Eopenvpn=2Enet/c/openvpn/+/2394?usp=3Demail"/><meta itemprop=3D"nam=
e" content=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerr=
it-MessageType: newchange </div>
<div style=3D"display:none"> Gerrit-Projec=
t: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master </div>=

<div style=3D"display:none"> Gerrit-Change-Id: Ifaebb8f5e7245c505a29c87f91=
7f92bf16fa8027 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 23=
94 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 1 </div>
<div style=
=3D"display:none"> Gerrit-Owner: Frank Lichtenheld &lt;frank@lichtenheld=2E=
com&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &=
lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerri=
t-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
=
<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvp=
n@rfc2549=2Eorg&gt; </div>

</body></html>
--66UAaIVynCw=--


--===============1203936202045777761==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============1203936202045777761==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============1203936202045777761==--

