Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF645606A322
	for <openvpn-devel@archiver.kernel.org>; Thu,  3 Dec 2026 14:02:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=ayhhdTB1;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Y2XFtsAx;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=JrOSg3+u;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=b7EA/Em3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=N83vBl/TW6RWhqBK+rTKI6mnkBI7boBMGKsJRCwV9aE=; b=ayhhdTB1EdxBHpum5IEN2CwsUK
	//ItybDTVijI2XOasqGtba+GS2HbdkL3cs8d5V6o/+qis2Z8dilKvTfJxzNwvcfSCw41v+nE0gMQq
	/WR82+QyR/EbMUs6N3CCfywyB+qrvJmAmdG+vnvFYqwbF+tTvdmrcFj6bGVjRF+5M6XU=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xZ7OV-0000000008A-13rU;
	Thu, 03 Dec 2026 14:02:43 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xZ7OU-00000000082-0oz6
 for openvpn-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 14:02:42 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=BiquXyBjkY2P9pVj1uLiV8SnO9qmmxHrRfGVecsvZY8=; b=Y2XFtsAxndOFfaVnpUFMA+vLee
 gkX+i+Mgkuh5AlVLch0RO10RwgDn2DpLmp0tBokSG9uAoGe6lipw8Pi+pFFWrC3K4hIhng+bNkx3+
 Euyvn7/jRrU13O0TM+FCzCtnJePAE5aIXFmumNVlmxXkMiZM4J9q7PL41EzstC7RryIw=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=BiquXyBjkY2P9pVj1uLiV8SnO9qmmxHrRfGVecsvZY8=; b=JrOSg3+uykjGUL3DYexCFr4n9a
 x2gzeTqp20Tfz5wxE4EfZFglnF5ohBk5IF4cuh8LqPNcKkAYwgnvSI4g5LNCgyRvEgQWbJR+S/lVG
 GPIF+f1qRCGSBNGq6a7IVKPw3GI+Vft0f1581hT6kloneBme1NwHmaGq187+sAA+epoQ=;
Received: from mail-wr1-f42.google.com ([209.85.221.42])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xZ7OS-000000000Br-03J4 for openvpn-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 14:02:42 +0000
Received: by mail-wr1-f42.google.com with SMTP id
 ffacd0b85a97d-490d59c3edaso694373f8f.1
 for <openvpn-devel@lists.sourceforge.net>;
 Thu, 03 Dec 2026 06:02:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796306553; x=1796911353; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=BiquXyBjkY2P9pVj1uLiV8SnO9qmmxHrRfGVecsvZY8=;
 b=b7EA/Em3ppGjMLH9Gb6vwHKQ96Z/Ts84N9tx9Kee63k99z/ZSUeeQw+fh+/SXE1Jm4
 xqq0ENjhgMn8t3cJO9/1UCx0cF1JeBHt15lVMDNSP39MFYb82Z5LHEZowA7Df5zxsFo8
 RkvWGqhp5hXG/NIoWxbs72fAvwiXAYM2xYfMFWkv6X6KMOxqyMbA3iriuzxh/yxRGTzI
 OHlDd8Eb9wlxjA/mWoZCljuJoIlg1XSCYg1T7M8wwAGPNt1KxtKbpmXIZTWTg3KK9m9t
 DiHE/iewTYDJmRnW0fI9dC9sMk4nMNCZmQH0V1WsV4WyS7LnCPQ8/J6c5F+JebphFSLN
 J9ZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796306553; x=1796911353;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=BiquXyBjkY2P9pVj1uLiV8SnO9qmmxHrRfGVecsvZY8=;
 b=tQNvdKNK3jzIVCZPuuZyFEVfnzL/Ec9xJF4eQuhmCHo/lG6/TjNhjCj7jmGuqMQO48
 26l+QmYAYcFA2gwaGiFbEnIz3nTUL4PTJ2vUTE6onpzwb5eJitpOuaEqKuF6jE8Kahwk
 KE/6N1qBzmwoncg8bVXN17O8nQVlLFLxoff6QheHUBTUhF99xyo43QAF7BevLRrTOqc6
 FLnU5getJuh/iVpXVQUmEFtp/MoL7pTui77Tzj1AkAlPJIJ1GYLULsSKV2Qa3YtriD8k
 7Q9qKx8qNF8M/jeku24U/piFpcGZKysUHdFjX1yZRyjztRZTjEhKziLX/hQw1Tzuw+ky
 X9vQ==
X-Gm-Message-State: APuU4Z8SXJLkVarvgGyKax+UoOd6Z00EdT9ucEkSdweYmiguqngSj9Vj
 M2NBFU5iSH04bmTDeyGeAoyJwX0ttQAEEqYmZdz5270L2O/xNlJZVmQC8r1y5nv9fy8IkpoqPNa
 aAi1MeHXz4wuyEiaKL0SRsxCsKwpzYODkhCl41/18WNY/ZkePb9Jnpuq9C1LxKcSDIrvk
X-Gm-Gg: AZFdTZevLDIWSwq75LoetMAjMUrYYPcYsENCR+4ftGVxuM4VNBbZQBm+/It/zbzSZWM
 gPze/pPltyrw1mQIaosWpS3uBsky53Ye2luxF5oJfg+gL5kr7s0YmnqUvrZgqc696WTF8V14iGo
 I4FpqnXPWiNKQS2J0LysELYFfbwLK548btXTBllDgZYaS9etaWjy2duRBggWBeGaWY3uf7cBu7u
 c3Toju0GZJxhXydJ7YCUPwVOiw5Ekm6lyRfOoeoofO05Um+dHKUBX8WaY312TNMwK8euusS3hmL
 Tunrvp4TX8HnNRa1Q04JQhX9c447/U20wMbOMNCmvVYWxNZVmgb1K5aIuts8/rkjAr8FNZjGjK2
 k2IUzH3hw8ix4kS3yLl5ZHeDgugkafjASAC+OYmLMi2+rFu+xjnK8j09uB0U0ga1PVaYvQ7/FqS
 QYesi9PP6GVFbS/8nKAKb7pv0N8vQwxbSQHcjDm73YEqTqAP85xrdqWUhFDOHVKT64uC2XYnaOo
 mHQx43G6jape95UwA2p6EOwzDX+rbDwpMF6Ia3T2G/g1yjdxaCYAa8W+hqWDZegQjtmYs0h/nqm
 bXkd0I6dkRzyFpOkmuAKtnPVpWg5sD+oZvtcjWeCicm0PWAem5NQGoB+Z7od1U8KpYdlDX5fDQ6
 ScWEkeA96Vyb7ZUr8BLwMkrJtIbwQ65WIeGlr/mtodE6ReVe8CU0Vc6FTA0mWkTJDmeEqGgnRkj
 9ZAmisjO0e13+GEeo=
X-Received: by 2002:adf:f205:0:b0:4a9:6c58:1794 with SMTP id
 ffacd0b85a97d-4cf455700c6mr4056390f8f.10.1796306553048; 
 Thu, 03 Dec 2026 06:02:33 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4cfde2c7426sm4105179f8f.31.2026.12.03.06.02.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 06:02:32 -0800 (PST)
X-Google-Original-From: "Frank Lichtenheld (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Thu, 3 Dec 2026 14:02:30 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 4
X-Gerrit-Change-Id: Ifaebb8f5e7245c505a29c87f917f92bf16fa8027
X-Gerrit-Change-Number: 2394
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2394?usp=email>
X-Gerrit-Commit: 1d8cd081a040e9c0b0b2299d402df1e304a59bca
In-Reply-To: <gerrit.1796230718000.Ifaebb8f5e7245c505a29c87f917f92bf16fa8027@gerrit.openvpn.net>
References: <gerrit.1796230718000.Ifaebb8f5e7245c505a29c87f917f92bf16fa8027@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MjMwNzE4MDAwLklmYWViYjhmNWU3MjQ1YzUwNWEyOWM4N2Y5MTdmOTJiZjE2ZmE4MDI3QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <b8ab87d01abae85b56c6e8ab8d9aecd4e84804e3-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xZ7OS-000000000Br-03J4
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
Reply-To: frank@lichtenheld.com, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Frank Lichtenheld \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============0294514502034419803=="
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============0294514502034419803==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="prZW8mkjYE4="; charset=UTF-8

--prZW8mkjYE4=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Frank Lichtenheld, R=C4=
=83zvan Cojocaru=2E

Hello Arne Schwabe, R=C4=83zvan Cojocaru, 

I'd like y=
ou to reexamine a change=2E Please visit

    https://gerrit=2Eopenvpn=2Ene=
t/c/openvpn/+/2394?usp=3Demail

to look at the new patch set (#4)=2E

The f=
ollowing approvals got outdated and were removed:
Code-Review-1 by R=C4=83z=
van Cojocaru


Change subject: unit_tests: Fix build with CMocka 2=2E0=2E3
=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

unit_tests: F=
ix build with CMocka 2=2E0=2E3

As seen in Fedora Rawhide builds=2E

- mock=
_assert type for line argument changed, make sure
  we avoid sign conversio=
n errors=2E
- fail_msg doesn't seem to work without and VA_ARGS anymore=2E
=
  This might or might not be a bug (the documentation hasn't
  changed, but=
 work around it either way)=2E

Change-Id: Ifaebb8f5e7245c505a29c87f917f92b=
f16fa8027
Signed-off-by: Frank Lichtenheld <frank@lichtenheld=2Ecom>
---
M =
dev-tools/openvpn-cppcheck-library=2Ecfg
M tests/unit_tests/openvpn/mock_ms=
g=2Ec
M tests/unit_tests/openvpn/test_common=2Eh
M tests/unit_tests/openvpn=
/test_provider=2Ec
4 files changed, 33 insertions(+), 9 deletions(-)


  gi=
t pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/94/2394/4

d=
iff --git a/dev-tools/openvpn-cppcheck-library=2Ecfg b/dev-tools/openvpn-cp=
pcheck-library=2Ecfg
index 37195d8=2E=2E9ea9b80 100644
--- a/dev-tools/open=
vpn-cppcheck-library=2Ecfg
+++ b/dev-tools/openvpn-cppcheck-library=2Ecfg
@=
@ -32,6 +32,7 @@
   <!-- work around macro confusion -->
   <define name=3D=
"CMSG_FIRSTHDR" value=3D"cmsg_firsthdr" />
   <define name=3D"CMSG_NXTHDR" =
value=3D"cmsg_nxthdr" />
+  <define name=3D"CM_VERSION_INT(a, b, c)" value=
=3D"((a) &lt;&lt; 16 | (b) &lt;&lt; 8 | (c))" />
   <!-- otherwise a lot of=
 unused variables are shown for enable-small builds -->
   <define name=3D"=
DMSG_ALWAYS_AVAILABLE" value=3D"1" />
   <!-- cppcheck understands it direc=
tly in format string, but not
diff --git a/tests/unit_tests/openvpn/mock_ms=
g=2Ec b/tests/unit_tests/openvpn/mock_msg=2Ec
index 3e73d19=2E=2E456b859 10=
0644
--- a/tests/unit_tests/openvpn/mock_msg=2Ec
+++ b/tests/unit_tests/ope=
nvpn/mock_msg=2Ec
@@ -25,19 +25,22 @@
 #endif
 
 #include <stdarg=2Eh>
-#in=
clude <stddef=2Eh>
 #include <stdio=2Eh>
 #include <stdlib=2Eh>
-#include <=
setjmp=2Eh>
-#include <stdint=2Eh>
-#ifndef NO_CMOCKA
-#include <cmocka=2Eh=
>
-#endif
 
 #include "errlevel=2Eh"
 #include "error=2Eh"
 #include "mock_=
msg=2Eh"
 
+#ifndef NO_CMOCKA
+#include <stddef=2Eh>
+#include <setjmp=2Eh>=

+#include <stdint=2Eh>
+#include <cmocka=2Eh>
+
+#include "test_common=2Eh=
"
+#endif
+
 msglvl_t x_debug_level =3D 0; /* Default to (almost) no debugg=
ing output */
 msglvl_t print_x_debug_level =3D 0;
 
@@ -115,7 +118,7 @@
 v=
oid
 assert_failed(const char *filename, int line, const char *condition)
 =
{
-    mock_assert(false, condition ? condition : "", filename, line);
+   =
 mock_assert(false, condition ? condition : "", filename, (ovpn_cmocka_line=
_t)line);
     /* Keep compiler happy=2E  Should not happen, mock_assert() =
does not return */
     exit(1);
 }
diff --git a/tests/unit_tests/openvpn/t=
est_common=2Eh b/tests/unit_tests/openvpn/test_common=2Eh
index 85e099f=2E=
=2Ee8bdf88 100644
--- a/tests/unit_tests/openvpn/test_common=2Eh
+++ b/test=
s/unit_tests/openvpn/test_common=2Eh
@@ -20,6 +20,9 @@
  *  with this progr=
am; if not, see <https://www=2Egnu=2Eorg/licenses/>=2E
  */
 
+#ifndef TEST=
_COMMON_H
+#define TEST_COMMON_H
+
 #include <setjmp=2Eh>
 #include <stdio=
=2Eh>
 #include <stdlib=2Eh>
@@ -31,6 +34,7 @@
 
 /* Do we use cmocka < 2=
=2E0=2E0? */
 #ifndef HAVE_CMOCKA_VERSION_H
+
 #define HAVE_OLD_CMOCKA_API =
1
 /* compat with various versions of cmocka=2Eh
  * Older versions have La=
rgestIntegralType=2E Newer
@@ -50,6 +54,20 @@
 #define cast_ptr_to_cmocka_v=
alue(x)           (x)
 #define assert_int_in_range(value, min, max)  assert=
_in_range((value), (min), (max))
 #define assert_uint_in_range(value, min, =
max) assert_in_range((value), (min), (max))
+
+typedef int ovpn_cmocka_line=
_t;
+
+#else
+
+#include <cmocka_version=2Eh>
+
+/* handle differences in d=
ifferent 2=2Ex versions */
+#if CMOCKA_VERSION_INT >=3D CM_VERSION_INT(2, 0=
, 3)
+typedef size_t ovpn_cmocka_line_t;
+#else
+typedef int ovpn_cmocka_li=
ne_t;
+#endif
+
 #endif
 
 /**
@@ -97,3 +115,5 @@
 
     snprintf(buf, bufs=
ize, "%s/%s", srcdir, filename);
 }
+
+#endif
diff --git a/tests/unit_tests=
/openvpn/test_provider=2Ec b/tests/unit_tests/openvpn/test_provider=2Ec
ind=
ex 5d31da3=2E=2Ec2c0a41 100644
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
e: newpatchset
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-=
Id: Ifaebb8f5e7245c505a29c87f917f92bf16fa8027
Gerrit-Change-Number: 2394
Ge=
rrit-PatchSet: 4
Gerrit-Owner: Frank Lichtenheld <frank@lichtenheld=2Ecom>
=
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer:=
 R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-CC: openvpn-devel <ope=
nvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: R=C4=83zvan Cojocar=
u <razvanc@mailbox=2Eorg>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2=
549=2Eorg>
Gerrit-Attention: Frank Lichtenheld <frank@lichtenheld=2Ecom>

--prZW8mkjYE4=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Frank Lichtenheld, R=C4=83zvan Cojocaru=
=2E </p>
<p>Frank Lichtenheld <strong>uploaded patch set #4</strong> to thi=
s change=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/239=
4?usp=3Demail">View Change</a></p><p>The following approvals got outdated a=
nd were removed:
Code-Review-1 by R=C4=83zvan Cojocaru</p><pre class=3D"blo=
cks" style=3D"font-family: monospace,monospace; white-space: pre-wrap;">uni=
t_tests: Fix build with CMocka 2=2E0=2E3<br><br>As seen in Fedora Rawhide b=
uilds=2E<br><br>- mock_assert type for line argument changed, make sure<br>=
  we avoid sign conversion errors=2E<br>- fail_msg doesn&#39;t seem to work=
 without and VA_ARGS anymore=2E<br>  This might or might not be a bug (the =
documentation hasn&#39;t<br>  changed, but work around it either way)=2E<br=
><br>Change-Id: Ifaebb8f5e7245c505a29c87f917f92bf16fa8027<br>Signed-off-by:=
 Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt;<br>---<br>M dev-tools/op=
envpn-cppcheck-library=2Ecfg<br>M tests/unit_tests/openvpn/mock_msg=2Ec<br>=
M tests/unit_tests/openvpn/test_common=2Eh<br>M tests/unit_tests/openvpn/te=
st_provider=2Ec<br>4 files changed, 33 insertions(+), 9 deletions(-)<br><br=
></pre><pre class=3D"blocks" style=3D"font-family: monospace,monospace; whi=
te-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn re=
fs/changes/94/2394/4</pre><pre style=3D"font-family: monospace,monospace; w=
hite-space: pre-wrap;"><span>diff --git a/dev-tools/openvpn-cppcheck-librar=
y=2Ecfg b/dev-tools/openvpn-cppcheck-library=2Ecfg</span><br><span>index 37=
195d8=2E=2E9ea9b80 100644</span><br><span>--- a/dev-tools/openvpn-cppcheck-=
library=2Ecfg</span><br><span>+++ b/dev-tools/openvpn-cppcheck-library=2Ecf=
g</span><br><span>@@ -32,6 +32,7 @@</span><br><span>   &lt;!-- work around =
macro confusion --&gt;</span><br><span>   &lt;define name=3D&quot;CMSG_FIRS=
THDR&quot; value=3D&quot;cmsg_firsthdr&quot; /&gt;</span><br><span>   &lt;d=
efine name=3D&quot;CMSG_NXTHDR&quot; value=3D&quot;cmsg_nxthdr&quot; /&gt;<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+  &lt;define name=3D=
&quot;CM_VERSION_INT(a, b, c)&quot; value=3D&quot;((a) &amp;lt;&amp;lt; 16 =
| (b) &amp;lt;&amp;lt; 8 | (c))&quot; /&gt;</span><br><span>   &lt;!-- othe=
rwise a lot of unused variables are shown for enable-small builds --&gt;</s=
pan><br><span>   &lt;define name=3D&quot;DMSG_ALWAYS_AVAILABLE&quot; value=
=3D&quot;1&quot; /&gt;</span><br><span>   &lt;!-- cppcheck understands it d=
irectly in format string, but not</span><br><span>diff --git a/tests/unit_t=
ests/openvpn/mock_msg=2Ec b/tests/unit_tests/openvpn/mock_msg=2Ec</span><br=
><span>index 3e73d19=2E=2E456b859 100644</span><br><span>--- a/tests/unit_t=
ests/openvpn/mock_msg=2Ec</span><br><span>+++ b/tests/unit_tests/openvpn/mo=
ck_msg=2Ec</span><br><span>@@ -25,19 +25,22 @@</span><br><span> #endif</spa=
n><br><span> </span><br><span> #include &lt;stdarg=2Eh&gt;</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-#include &lt;stddef=2Eh&gt;</span><br>=
<span> #include &lt;stdio=2Eh&gt;</span><br><span> #include &lt;stdlib=2Eh&=
gt;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#include &lt;setjm=
p=2Eh&gt;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#include &lt=
;stdint=2Eh&gt;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#ifnde=
f NO_CMOCKA</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#include &=
lt;cmocka=2Eh&gt;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#end=
if</span><br><span> </span><br><span> #include &quot;errlevel=2Eh&quot;</sp=
an><br><span> #include &quot;error=2Eh&quot;</span><br><span> #include &quo=
t;mock_msg=2Eh&quot;</span><br><span> </span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+#ifndef NO_CMOCKA</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+#include &lt;stddef=2Eh&gt;</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+#include &lt;setjmp=2Eh&gt;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+#include &lt;stdint=2Eh&gt;</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+#include &lt;cmocka=2Eh&gt;</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+#include &quot;test_common=2Eh&quot;</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+</span><br><span> msglvl_t x_debug_level=
 =3D 0; /* Default to (almost) no debugging output */</span><br><span> msgl=
vl_t print_x_debug_level =3D 0;</span><br><span> </span><br><span>@@ -115,7=
 +118,7 @@</span><br><span> void</span><br><span> assert_failed(const char =
*filename, int line, const char *condition)</span><br><span> {</span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">-    mock_assert(false, condition ?=
 condition : &quot;&quot;, filename, line);</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    mock_assert(false, condition ? condition : &quo=
t;&quot;, filename, (ovpn_cmocka_line_t)line);</span><br><span>     /* Keep=
 compiler happy=2E  Should not happen, mock_assert() does not return */</sp=
an><br><span>     exit(1);</span><br><span> }</span><br><span>diff --git a/=
tests/unit_tests/openvpn/test_common=2Eh b/tests/unit_tests/openvpn/test_co=
mmon=2Eh</span><br><span>index 85e099f=2E=2Ee8bdf88 100644</span><br><span>=
--- a/tests/unit_tests/openvpn/test_common=2Eh</span><br><span>+++ b/tests/=
unit_tests/openvpn/test_common=2Eh</span><br><span>@@ -20,6 +20,9 @@</span>=
<br><span>  *  with this program; if not, see &lt;https://www=2Egnu=2Eorg/l=
icenses/&gt;=2E</span><br><span>  */</span><br><span> </span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+#ifndef TEST_COMMON_H</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+#define TEST_COMMON_H</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+</span><br><span> #include &lt;setjm=
p=2Eh&gt;</span><br><span> #include &lt;stdio=2Eh&gt;</span><br><span> #inc=
lude &lt;stdlib=2Eh&gt;</span><br><span>@@ -31,6 +34,7 @@</span><br><span> =
</span><br><span> /* Do we use cmocka &lt; 2=2E0=2E0? */</span><br><span> #=
ifndef HAVE_CMOCKA_VERSION_H</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+</span><br><span> #define HAVE_OLD_CMOCKA_API 1</span><br><span> /=
* compat with various versions of cmocka=2Eh</span><br><span>  * Older vers=
ions have LargestIntegralType=2E Newer</span><br><span>@@ -50,6 +54,20 @@</=
span><br><span> #define cast_ptr_to_cmocka_value(x)           (x)</span><br=
><span> #define assert_int_in_range(value, min, max)  assert_in_range((valu=
e), (min), (max))</span><br><span> #define assert_uint_in_range(value, min,=
 max) assert_in_range((value), (min), (max))</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+typedef int ovpn_cmocka_line_t;</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#=
else</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+#include &lt;cmocka_version=2Eh&gt=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+/* handle differences in different 2=
=2Ex versions */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#if=
 CMOCKA_VERSION_INT &gt;=3D CM_VERSION_INT(2, 0, 3)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+typedef size_t ovpn_cmocka_line_t;</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+#else</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+typedef int ovpn_cmocka_line_t;</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span> #endif</span><br><span>=
 </span><br><span> /**</span><br><span>@@ -97,3 +115,5 @@</span><br><span> =
</span><br><span>     snprintf(buf, bufsize, &quot;%s/%s&quot;, srcdir, fil=
ename);</span><br><span> }</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#endif</span=
><br><span>diff --git a/tests/unit_tests/openvpn/test_provider=2Ec b/tests/=
unit_tests/openvpn/test_provider=2Ec</span><br><span>index 5d31da3=2E=2Ec2c=
0a41 100644</span><br><span>--- a/tests/unit_tests/openvpn/test_provider=2E=
c</span><br><span>+++ b/tests/unit_tests/openvpn/test_provider=2Ec</span><b=
r><span>@@ -256,7 +256,7 @@</span><br><span> </span><br><span>     if (!mct=
x || EVP_DigestSignInit_ex(mctx, &amp;pctx, mdname, NULL, NULL, pkey, param=
s) &lt;=3D 0)</span><br><span>     {</span><br><span style=3D"color: hsl(0,=
 100%, 40%);">-        fail_msg(&quot;Failed to initialize EVP_DigestSignIn=
it_ex()&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
    fail_msg(&quot;%s&quot;, &quot;Failed to initialize EVP_DigestSignInit_=
ex()&quot;);</span><br><span>         goto done;</span><br><span>     }</sp=
an><br><span> </span><br><span>@@ -266,7 +266,7 @@</span><br><span> </span>=
<br><span>     if ((sig =3D test_calloc(1, siglen)) =3D=3D NULL)</span><br>=
<span>     {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        f=
ail_msg(&quot;Out of memory&quot;);</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+        fail_msg(&quot;%s&quot;, &quot;Out of memory&quot;)=
;</span><br><span>     }</span><br><span>     assert_int_equal(EVP_DigestSi=
gn(mctx, sig, &amp;siglen, (uint8_t *)test_msg, strlen(test_msg)), 1);</spa=
n><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/o=
penvpn/+/2394?usp=3Demail">change 2394</a>=2E To unsubscribe, or for help w=
riting mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settin=
gs?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=
=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://=
schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eop=
envpn=2Enet/c/openvpn/+/2394?usp=3Demail"/><meta itemprop=3D"name" content=
=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-Message=
Type: newpatchset </div>
<div style=3D"display:none"> Gerrit-Project: openv=
pn </div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div st=
yle=3D"display:none"> Gerrit-Change-Id: Ifaebb8f5e7245c505a29c87f917f92bf16=
fa8027 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2394 </div=
>
<div style=3D"display:none"> Gerrit-PatchSet: 4 </div>
<div style=3D"disp=
lay:none"> Gerrit-Owner: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; =
</div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-=
openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Review=
er: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D=
"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourcefo=
rge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: R=C4=83=
zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:no=
ne"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </di=
v>
<div style=3D"display:none"> Gerrit-Attention: Frank Lichtenheld &lt;fra=
nk@lichtenheld=2Ecom&gt; </div>

</body></html>
--prZW8mkjYE4=--


--===============0294514502034419803==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============0294514502034419803==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============0294514502034419803==--

