Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 651D3606A326
	for <openvpn-devel@archiver.kernel.org>; Thu, 24 Dec 2026 16:15:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=hhGRjn9p;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=TZlSsiLX;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=G2RIIFPv;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=INZoqqmN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=M7EFMWfzaBO9NN4+MonM3AB/LuYzlNBssSavGRTpodY=; b=hhGRjn9pI/DXnQfPBpKE9wTqSB
	4DgMDpC6P6jN07FpTeqq7FoYBbZ8XDTwxXHxD20d2Q3SItLC69Lm5wHOzinZNDIiA5GyUi20MVgRs
	03HSXAVS8WSFnepHS8U0BM6FUd/QHzR746gb1VhQUMPHw/2uYaHtJS3ibz15OqDiveAU=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xglT6-00000000274-0E06;
	Thu, 24 Dec 2026 16:15:04 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xglT4-0000000026y-2Iix
 for openvpn-devel@lists.sourceforge.net;
 Thu, 24 Dec 2026 16:15:02 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=HitdUQbc5k2Kd78Tu6h9MgrwPhj2pv6+ieHRzobipic=; b=TZlSsiLX0FJ8YUDnwv8pVBrh8u
 vt8E7ZUx8lGD5AtKFEFa2MkVzFW1oCX1sFIOUWGoxUACi9keJgmlrxfail5+YL8dD6MQn08O6DtxM
 HtqTXMqBVsQi0fbX05V5iCHnEDgM8icwD6iShkNr0XJ98RfW7PmWsxt4wi5zGOBvr8jM=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=HitdUQbc5k2Kd78Tu6h9MgrwPhj2pv6+ieHRzobipic=; b=G2RIIFPvnjJrbRyqNqyLoVsAjK
 pTGjbLF3W5pVj9fpHIJFmXb159x2iBP3R9GVGbHpQCftIaICX7ccFp37XNUMAAI0hezZvjlTTF49+
 svZ/Q+g30n/86M9n7wJ9KaB7nL0NSdv9w1d4fyhO0uPhXgxWwGRYPNmtK7HWIvMQnMbE=;
Received: from mail-wr1-f42.google.com ([209.85.221.42])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xglT2-0000000061C-2WGn for openvpn-devel@lists.sourceforge.net;
 Thu, 24 Dec 2026 16:15:02 +0000
Received: by mail-wr1-f42.google.com with SMTP id
 ffacd0b85a97d-4eff2ca98bdso1736914f8f.2
 for <openvpn-devel@lists.sourceforge.net>;
 Thu, 24 Dec 2026 08:15:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798128894; x=1798733694; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=HitdUQbc5k2Kd78Tu6h9MgrwPhj2pv6+ieHRzobipic=;
 b=INZoqqmN+DPFbTX6uvwicSD46XptL4oT3hDC9+Pmx7gXs6WckZCpcxmu2JzkvXBJ0f
 SUzg5seETQBl/nKnwUNFEJMkggckOiIbDvl3XW6gk8IbSxJtJYhVxaPOsqsO/eBDn8nf
 UJQAq7HDJ0HwcT5b073DA90Nza9Ok2q+VlUZ4bAkqSGTklkrqxBoJsX+mtxgoQtiH1oh
 cr2E32dIVignEt/dgb6mPcrkffVAxMb11zZvMfGosSabSRzRDO2APbplnc8lK0Z15cxp
 loujsr/61x4x/xjh7xN7QREIF9OkDjDZKJ6fv/kdkG7wj4fvNtvjyxG2VLs0yQKQyCod
 3wdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798128894; x=1798733694;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=HitdUQbc5k2Kd78Tu6h9MgrwPhj2pv6+ieHRzobipic=;
 b=HbbTK/Cgjrpa6UGUR4qRZhFilMKC0+v8NzfQj2TiR3AgjJtxhIM0TmpZccpzSBGJ7b
 31HLnP7iXgtOu5cAed+Dhhsf6h9zk0LApMWkXsJLI06IGhwdl6oPyQ8DQtl+XSxue+jK
 KbazGSrwmi54hEVitmkN7+aTsPo7gk//crzgSuThRqrIs5mkgAbIzRs8m1Hq7ZWmMY6c
 37x6dK9r7GZY8VG7X6YGBWj2oXOMeYzzQ8LmhLDWff9MsbLpQsupRY323ETJ/+Ey4zCc
 w+/O8l7aj63SaAA7jcoG7TDKtKFpptLsg9Kx92we7Ql6xq5x7Nj3hQJU09+z0fQX7HLi
 sstA==
X-Gm-Message-State: AB4q+uEbt2cXry5qlUxg9SNmXuUkBtS1JWOCivDmb/fKS3P4h7AvZ0fF
 ssvnbJaQuWZu0BvkHS1LUKV/MZB9jKUh4n8zLCOSBoW6mVuOVsupbjhHPNGJMIR7fVhV+642fn0
 ZYH9NTuuStGwD5r5hEAN+3oujTKKliUpSq5fz53TiPKAZ6CndQEG3qKPZ/o9nZKBbjaVP
X-Gm-Gg: AZFdTZclAzG509kmtgYVcmNGvLbBYX67N/dYGlkrsaVFu8i1sD1JhKK4R4Z/tyTnUb5
 l3GqctP77rMcgyarad3gH4/2iuAY5IVFgV2BPb/JFcfbUtU8sa1yzxMYIAvFD6ou2JcsJ2q1/KR
 g3QTdM30VzQ7vgK849+kRG2VcIdDouI/G7xGG8Nfif98BRngx4wS5vM7Ki0MMtyIYq3pHwp4r0B
 lLacpICVs9oVLsEnfRzGxccGuUENlJDAyNdi5QIWz0Z4U0Iguvi5rzlC6zx08Mt9GUtX3vzpQtx
 RleAyHO4KzZzvOAoyFFAjmu0H+czslwdztdARJuaIo88TrueonAxiMZb06fX5Ib933dH+/oEnJS
 6mAVvnDv29pX/ASO8V4XeVA653eJsJlQoSL9F1DuiBtlm29zC+KVW0JNneVsMLnkSig/GZRdFiB
 Aj3YydP/DVa080by1flQ7UX4I+neE/P4ExsFA76fn8awdttV94Nfjfl7Pxn2OTAB9snccuzCIk4
 7XBSRvLc9Lyylmhy04OluP0/mEaZ9BTa0RMzlXcC08DNd0pC68MtyKzKuV2Rb/A04sCYmys1i/2
 sycwY4GBQKOfXhoNUvxiaNnxhYtuSelHPD3vo3FhcjdLegMY2g1LzD1UJYZAiyte1Se10Qq+dj4
 x0BuP5Mg/WZNubzoThB/uWgEjDPLN3vUj3L3ZHYtPAIjBH+/YCl2JnVDpXrSH85BjYPnk3utI/U
 rwYA4eAbbA7gHUdRgSwY+HvKL5ZkMJJorwkpCJmA==
X-Received: by 2002:a05:6000:2512:b0:4f1:412e:ccc1 with SMTP id
 ffacd0b85a97d-4f1412ece73mr11091229f8f.14.1798128893733; 
 Thu, 24 Dec 2026 08:14:53 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f13ea99db3sm13377753f8f.45.2026.12.24.08.14.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 08:14:53 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Thu, 24 Dec 2026 16:14:52 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>,
 Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 5
X-Gerrit-Change-Id: Id75e60fd8d6d80df75726a7cd1e419308e6d2664
X-Gerrit-Change-Number: 2451
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2451?usp=email>
X-Gerrit-Commit: 54fa467cc4f96834b5cb7e3cc55791e68327fc84
In-Reply-To: <gerrit.1797750984000.Id75e60fd8d6d80df75726a7cd1e419308e6d2664@gerrit.openvpn.net>
References: <gerrit.1797750984000.Id75e60fd8d6d80df75726a7cd1e419308e6d2664@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3NzUwOTg0MDAwLklkNzVlNjBmZDhkNmQ4MGRmNzU3MjZhN2NkMWU0MTkzMDhlNmQyNjY0QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <cee909d6ecdfb51eb8b1fc73ee824fb1af5b54eb-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xglT2-0000000061C-2WGn
Subject: [Openvpn-devel] [S] Change in openvpn[master]: test_user_pass:
 Don't rely on symbolization to ignore fatal error leaks
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= via Openvpn-devel
 <openvpn-devel@lists.sourceforge.net>
Reply-To: razvanc@mailbox.org, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, frank@lichtenheld.com,
 gert@greenie.muc.de
Cc: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============3293001719874052551=="
X-Spam-Status: No, score=-14.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3293001719874052551==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="U+s55otZqDE="; charset=UTF-8

--U+s55otZqDE=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Frank Lichtenheld, R=C4=
=83zvan Cojocaru=2E

Hello Arne Schwabe, Frank Lichtenheld, 

I'd like you =
to reexamine a change=2E Please visit

    https://gerrit=2Eopenvpn=2Enet/c=
/openvpn/+/2451?usp=3Demail

to look at the new patch set (#5)=2E


Change =
subject: test_user_pass: Don't rely on symbolization to ignore fatal error =
leaks
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

test_us=
er_pass: Don't rely on symbolization to ignore fatal error leaks

The gc_ar=
ena that get_user_pass_cr() leaks when M_FATAL jumps out of it
was suppress=
ed with "leak:_assertions$", which only matches symbolized
stacks=2E Withou=
t llvm-symbolizer LSan reports it, unless a stale pointer
on the stack happ=
ens to keep it reachable=2E

Wrap these calls in __lsan_disable()/__lsan_en=
able()=2E Keep the
suppressions file for -fsanitize=3Dleak alone with GCC <=
 14, which lacks
__has_feature=2E

Change-Id: Id75e60fd8d6d80df75726a7cd1e4=
19308e6d2664
Signed-off-by: Razvan Cojocaru <razvanc@mailbox=2Eorg>
---
M t=
ests/unit_tests/openvpn/input/leak_suppr=2Etxt
M tests/unit_tests/openvpn/t=
est_user_pass=2Ec
2 files changed, 35 insertions(+), 7 deletions(-)


  git=
 pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/51/2451/5

di=
ff --git a/tests/unit_tests/openvpn/input/leak_suppr=2Etxt b/tests/unit_tes=
ts/openvpn/input/leak_suppr=2Etxt
index 72ebfe0=2E=2E1c14171 100644
--- a/t=
ests/unit_tests/openvpn/input/leak_suppr=2Etxt
+++ b/tests/unit_tests/openv=
pn/input/leak_suppr=2Etxt
@@ -1 +1,4 @@
+# Redundant with __lsan_disable() =
in test_user_pass=2Ec, except for
+# -fsanitize=3Dleak alone with GCC < 14:=
 that lacks __has_feature, so the
+# test can't detect LSan=2E
 leak:_asser=
tions$
diff --git a/tests/unit_tests/openvpn/test_user_pass=2Ec b/tests/uni=
t_tests/openvpn/test_user_pass=2Ec
index 54b3617=2E=2E5562d04 100644
--- a/=
tests/unit_tests/openvpn/test_user_pass=2Ec
+++ b/tests/unit_tests/openvpn/=
test_user_pass=2Ec
@@ -36,6 +36,31 @@
 
 #include "misc=2Ec"
 
+#ifndef __h=
as_feature
+#define __has_feature(x) 0
+#endif
+
+#if defined(__SANITIZE_AD=
DRESS__) || __has_feature(address_sanitizer) \
+    || __has_feature(leak_s=
anitizer)
+#define HAVE_LSAN
+#endif
+
+/* M_FATAL jumps out of get_user_pa=
ss_cr() before it frees its gc_arena,
+ * so ignore what it allocates=2E GC=
C < 14 lacks __has_feature and can't detect
+ * -fsanitize=3Dleak alone: in=
put/leak_suppr=2Etxt covers that=2E */
+#ifdef HAVE_LSAN
+#include <sanitiz=
er/lsan_interface=2Eh>
+#define expect_fatal(call)           \
+    do     =
                          \
+    {                                \
+      =
  __lsan_disable();            \
+        expect_assert_failure(call); \
+ =
       __lsan_enable();             \
+    } while (0)
+#else
+#define expe=
ct_fatal(call) expect_assert_failure(call)
+#endif
+
 struct management *ma=
nagement; /* global */
 
 /* mocking */
@@ -226,7 +251,7 @@
     assert_str=
ing_equal(up=2Epassword, "cpassword");
 }
 
-/* NOTE: expect_assert_failure=
 does not seem to work with MSVC */
+/* NOTE: expect_fatal does not seem to=
 work with MSVC */
 #ifndef _MSC_VER
 /* NOTE: leaks gc memory */
 static v=
oid
@@ -241,7 +266,7 @@
     /*FIXME: query_user_exec() called even though =
nothing queued */
     /*FIXME? username error thrown very late in stdin ha=
ndling */
     will_return(query_user_exec_builtin, true);
-    expect_asse=
rt_failure(get_user_pass_cr(&up, "\nipassword\n", "UT", flags, NULL));
+   =
 expect_fatal(get_user_pass_cr(&up, "\nipassword\n", "UT", flags, NULL));
 =
}
 #endif
 
@@ -297,7 +322,7 @@
     assert_string_equal(up=2Epassword, "[[=
BLANK]]");
 }
 
-/* NOTE: expect_assert_failure does not seem to work with =
MSVC */
+/* NOTE: expect_fatal does not seem to work with MSVC */
 #ifndef =
_MSC_VER
 /* NOTE: leaks gc memory */
 static void
@@ -312,7 +337,7 @@
    =
 will_return(query_user_exec_builtin, "");
     will_return(query_user_exec=
_builtin, "cpassword");
     will_return(query_user_exec_builtin, true);
- =
   expect_assert_failure(get_user_pass_cr(&up, "stdin", "UT", flags, NULL))=
;
+    expect_fatal(get_user_pass_cr(&up, "stdin", "UT", flags, NULL));
 }
=
 #endif
 
@@ -499,7 +524,7 @@
 }
 #endif /* ENABLE_MANAGEMENT */
 
-/* NOTE=
: expect_assert_failure does not seem to work with MSVC */
+/* NOTE: expect=
_fatal does not seem to work with MSVC */
 #ifndef _MSC_VER
 /* NOTE: leaks=
 gc memory */
 static void
@@ -512,13 +537,13 @@
     char authfile[PATH_MA=
X] =3D { 0 };
 
     openvpn_test_get_srcdir_dir(authfile, PATH_MAX, "input=
/empty=2Etxt");
-    expect_assert_failure(get_user_pass_cr(&up, authfile, =
"UT", flags, NULL));
+    expect_fatal(get_user_pass_cr(&up, authfile, "UT"=
, flags, NULL));
 
     reset_user_pass(&up);
 
     flags |=3D GET_USER_PA=
SS_PASSWORD_ONLY;
     openvpn_test_get_srcdir_dir(authfile, PATH_MAX, "inp=
ut/empty=2Etxt");
-    expect_assert_failure(get_user_pass_cr(&up, authfile=
, "UT", flags, NULL));
+    expect_fatal(get_user_pass_cr(&up, authfile, "U=
T", flags, NULL));
 }
 #endif /* ifndef _MSC_VER */
 

-- 
To view, visit h=
ttps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2451?usp=3Demail
To unsubscribe, =
or for help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/sett=
ings?usp=3Demail

Gerrit-MessageType: newpatchset
Gerrit-Project: openvpn
G=
errit-Branch: master
Gerrit-Change-Id: Id75e60fd8d6d80df75726a7cd1e419308e6=
d2664
Gerrit-Change-Number: 2451
Gerrit-PatchSet: 5
Gerrit-Owner: R=C4=83zv=
an Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Reviewer: Arne Schwabe <arne-ope=
nvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Frank Lichtenheld <frank@lichtenheld=
=2Ecom>
Gerrit-CC: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit-CC: openvp=
n-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: R=C4=83=
zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Attention: Arne Schwabe <arne-=
openvpn@rfc2549=2Eorg>
Gerrit-Attention: Frank Lichtenheld <frank@lichtenhe=
ld=2Ecom>

--U+s55otZqDE=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Frank Lichtenheld, R=C4=83zvan Cojocaru=
=2E </p>
<p>R=C4=83zvan Cojocaru <strong>uploaded patch set #5</strong> to =
this change=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/=
2451?usp=3Demail">View Change</a></p><pre class=3D"blocks" style=3D"font-fa=
mily: monospace,monospace; white-space: pre-wrap;">test_user_pass: Don&#39;=
t rely on symbolization to ignore fatal error leaks<br><br>The gc_arena tha=
t get_user_pass_cr() leaks when M_FATAL jumps out of it<br>was suppressed w=
ith &quot;leak:_assertions$&quot;, which only matches symbolized<br>stacks=
=2E Without llvm-symbolizer LSan reports it, unless a stale pointer<br>on t=
he stack happens to keep it reachable=2E<br><br>Wrap these calls in __lsan_=
disable()/__lsan_enable()=2E Keep the<br>suppressions file for -fsanitize=
=3Dleak alone with GCC &lt; 14, which lacks<br>__has_feature=2E<br><br>Chan=
ge-Id: Id75e60fd8d6d80df75726a7cd1e419308e6d2664<br>Signed-off-by: Razvan C=
ojocaru &lt;razvanc@mailbox=2Eorg&gt;<br>---<br>M tests/unit_tests/openvpn/=
input/leak_suppr=2Etxt<br>M tests/unit_tests/openvpn/test_user_pass=2Ec<br>=
2 files changed, 35 insertions(+), 7 deletions(-)<br><br></pre><pre class=
=3D"blocks" style=3D"font-family: monospace,monospace; white-space: pre-wra=
p;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/51/245=
1/5</pre><pre style=3D"font-family: monospace,monospace; white-space: pre-w=
rap;"><span>diff --git a/tests/unit_tests/openvpn/input/leak_suppr=2Etxt b/=
tests/unit_tests/openvpn/input/leak_suppr=2Etxt</span><br><span>index 72ebf=
e0=2E=2E1c14171 100644</span><br><span>--- a/tests/unit_tests/openvpn/input=
/leak_suppr=2Etxt</span><br><span>+++ b/tests/unit_tests/openvpn/input/leak=
_suppr=2Etxt</span><br><span>@@ -1 +1,4 @@</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+# Redundant with __lsan_disable() in test_user_pass=
=2Ec, except for</span><br><span style=3D"color: hsl(120, 100%, 40%);">+# -=
fsanitize=3Dleak alone with GCC &lt; 14: that lacks __has_feature, so the</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+# test can&#39;t dete=
ct LSan=2E</span><br><span> leak:_assertions$</span><br><span>diff --git a/=
tests/unit_tests/openvpn/test_user_pass=2Ec b/tests/unit_tests/openvpn/test=
_user_pass=2Ec</span><br><span>index 54b3617=2E=2E5562d04 100644</span><br>=
<span>--- a/tests/unit_tests/openvpn/test_user_pass=2Ec</span><br><span>+++=
 b/tests/unit_tests/openvpn/test_user_pass=2Ec</span><br><span>@@ -36,6 +36=
,31 @@</span><br><span> </span><br><span> #include &quot;misc=2Ec&quot;</sp=
an><br><span> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+#ifnd=
ef __has_feature</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#de=
fine __has_feature(x) 0</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+#endif</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+#if defined(__SANITIZE_ADDRE=
SS__) || __has_feature(address_sanitizer) \</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    || __has_feature(leak_sanitizer)</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+#define HAVE_LSAN</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+/* M_FATAL jumps out of get_user_pass_cr() before it frees its gc_ar=
ena,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * so ignore wh=
at it allocates=2E GCC &lt; 14 lacks __has_feature and can&#39;t detect</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+ * -fsanitize=3Dleak al=
one: input/leak_suppr=2Etxt covers that=2E */</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+#ifdef HAVE_LSAN</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+#include &lt;sanitizer/lsan_interface=2Eh&gt;</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+#define expect_fatal(call)=
           \</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    do =
                              \</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    {                                \</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+        __lsan_disable();            \</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+        expect_assert_fai=
lure(call); \</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
  __lsan_enable();             \</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    } while (0)</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+#else</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#defi=
ne expect_fatal(call) expect_assert_failure(call)</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+#endif</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+</span><br><span> struct management *management; /* global=
 */</span><br><span> </span><br><span> /* mocking */</span><br><span>@@ -22=
6,7 +251,7 @@</span><br><span>     assert_string_equal(up=2Epassword, &quot=
;cpassword&quot;);</span><br><span> }</span><br><span> </span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-/* NOTE: expect_assert_failure does not s=
eem to work with MSVC */</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+/* NOTE: expect_fatal does not seem to work with MSVC */</span><br><sp=
an> #ifndef _MSC_VER</span><br><span> /* NOTE: leaks gc memory */</span><br=
><span> static void</span><br><span>@@ -241,7 +266,7 @@</span><br><span>   =
  /*FIXME: query_user_exec() called even though nothing queued */</span><br=
><span>     /*FIXME? username error thrown very late in stdin handling */</=
span><br><span>     will_return(query_user_exec_builtin, true);</span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-    expect_assert_failure(get_use=
r_pass_cr(&amp;up, &quot;\nipassword\n&quot;, &quot;UT&quot;, flags, NULL))=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    expect_fatal(g=
et_user_pass_cr(&amp;up, &quot;\nipassword\n&quot;, &quot;UT&quot;, flags, =
NULL));</span><br><span> }</span><br><span> #endif</span><br><span> </span>=
<br><span>@@ -297,7 +322,7 @@</span><br><span>     assert_string_equal(up=
=2Epassword, &quot;[[BLANK]]&quot;);</span><br><span> }</span><br><span> </=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-/* NOTE: expect_assert_=
failure does not seem to work with MSVC */</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+/* NOTE: expect_fatal does not seem to work with MSV=
C */</span><br><span> #ifndef _MSC_VER</span><br><span> /* NOTE: leaks gc m=
emory */</span><br><span> static void</span><br><span>@@ -312,7 +337,7 @@</=
span><br><span>     will_return(query_user_exec_builtin, &quot;&quot;);</sp=
an><br><span>     will_return(query_user_exec_builtin, &quot;cpassword&quot=
;);</span><br><span>     will_return(query_user_exec_builtin, true);</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-    expect_assert_failure(ge=
t_user_pass_cr(&amp;up, &quot;stdin&quot;, &quot;UT&quot;, flags, NULL));</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    expect_fatal(get_=
user_pass_cr(&amp;up, &quot;stdin&quot;, &quot;UT&quot;, flags, NULL));</sp=
an><br><span> }</span><br><span> #endif</span><br><span> </span><br><span>@=
@ -499,7 +524,7 @@</span><br><span> }</span><br><span> #endif /* ENABLE_MAN=
AGEMENT */</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-/* NOTE: expect_assert_failure does not seem to work with MSVC */</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+/* NOTE: expect_fatal =
does not seem to work with MSVC */</span><br><span> #ifndef _MSC_VER</span>=
<br><span> /* NOTE: leaks gc memory */</span><br><span> static void</span><=
br><span>@@ -512,13 +537,13 @@</span><br><span>     char authfile[PATH_MAX]=
 =3D { 0 };</span><br><span> </span><br><span>     openvpn_test_get_srcdir_=
dir(authfile, PATH_MAX, &quot;input/empty=2Etxt&quot;);</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-    expect_assert_failure(get_user_pass_c=
r(&amp;up, authfile, &quot;UT&quot;, flags, NULL));</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    expect_fatal(get_user_pass_cr(&amp;up=
, authfile, &quot;UT&quot;, flags, NULL));</span><br><span> </span><br><spa=
n>     reset_user_pass(&amp;up);</span><br><span> </span><br><span>     fla=
gs |=3D GET_USER_PASS_PASSWORD_ONLY;</span><br><span>     openvpn_test_get_=
srcdir_dir(authfile, PATH_MAX, &quot;input/empty=2Etxt&quot;);</span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">-    expect_assert_failure(get_user=
_pass_cr(&amp;up, authfile, &quot;UT&quot;, flags, NULL));</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    expect_fatal(get_user_pass_cr(&a=
mp;up, authfile, &quot;UT&quot;, flags, NULL));</span><br><span> }</span><b=
r><span> #endif /* ifndef _MSC_VER */</span><br></pre><p>To view, visit <a =
href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2451?usp=3Demail">change=
 2451</a>=2E To unsubscribe, or for help writing mail filters, visit <a hre=
f=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</=
p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemsco=
pe itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link it=
emprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2451?usp=
=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<=
div style=3D"display:none"> Gerrit-MessageType: newpatchset </div>
<div sty=
le=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:n=
one"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Chan=
ge-Id: Id75e60fd8d6d80df75726a7cd1e419308e6d2664 </div>
<div style=3D"displ=
ay:none"> Gerrit-Change-Number: 2451 </div>
<div style=3D"display:none"> Ge=
rrit-PatchSet: 5 </div>
<div style=3D"display:none"> Gerrit-Owner: R=C4=83z=
van Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:non=
e"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>=

<div style=3D"display:none"> Gerrit-Reviewer: Frank Lichtenheld &lt;frank@=
lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-CC: Gert D=
oering &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"> =
Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </=
div>
<div style=3D"display:none"> Gerrit-Attention: R=C4=83zvan Cojocaru &l=
t;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Atte=
ntion: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D=
"display:none"> Gerrit-Attention: Frank Lichtenheld &lt;frank@lichtenheld=
=2Ecom&gt; </div>

</body></html>
--U+s55otZqDE=--


--===============3293001719874052551==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============3293001719874052551==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============3293001719874052551==--

