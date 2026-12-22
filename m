Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C2D9606A31A
	for <openvpn-devel@archiver.kernel.org>; Tue, 22 Dec 2026 17:50:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=k3HGV5YI;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=N8+nJ1Jc;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=UWht2vVJ;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=DsJIDXB3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=dwkoEcTNc4ejcd8LSx58UpBzk+g7bGYQf/1dhlUZsmA=; b=k3HGV5YIV+NMJf2+Rq042E2KLM
	/3nVuCQdLjVpFXOsWeK5TbwasQs4oso0p/ExAZL1UNhDMo/cQGwfTnIB6S3M8KcGSDANBIXoW6ZKN
	od7DeA8hUGgNUu5tvzQGqhtMFPN+2eofrdImm/O2/toqY7cF2MhH+AeNDmKmSMIDAfk8=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xg3zt-000000000Sc-3yqv;
	Tue, 22 Dec 2026 17:50:02 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xg3zs-000000000SV-2NFo
 for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 17:50:00 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=vC2RY/eF1XqgBGHbQFrAUGN6psQKslXX1JTrwL6qhDM=; b=N8+nJ1Jc8+LlxpCKMrGvMLnDZr
 8ee4jrEM47cxzYvFRB7obLFoHiFSmOCkrCMnD511NcJisLe9t4znaF2PFDhE5art8O2TfTa/EtTjs
 F4yl44giVmH/OUTku9P9geXAWxYDAqMW3BiOoX61OC6N/0EHHNTNL1QZqqU4Jo8eldpI=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=vC2RY/eF1XqgBGHbQFrAUGN6psQKslXX1JTrwL6qhDM=; b=UWht2vVJjQpVRraHfIfKsNlhuU
 ZKhIigYFlo0IuxfPdpmyuQjDGDDo2FHhO+nEuFPgO3PToyNvwShAYGcxJKePs2s/WDg0TGzMP+OoU
 lNVdHZGWfCq/K/NKB9FwU4q4d7nj8GVaH7aDBwOl3Sq/ly3Yk6NsqU7IDFRVFTVIEIHM=;
Received: from mail-wm1-f42.google.com ([209.85.128.42])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xg3zo-0000000017f-26iq for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 17:50:00 +0000
Received: by mail-wm1-f42.google.com with SMTP id
 5b1f17b1804b1-4bd84544573so7996155e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 22 Dec 2026 09:49:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797961790; x=1798566590; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=vC2RY/eF1XqgBGHbQFrAUGN6psQKslXX1JTrwL6qhDM=;
 b=DsJIDXB3DL/rWUXpsdFnTGAuuJPPqTxjQrxOeHfXfj3a7y2Lqf4kw2UKNlLv0W3leX
 O4iyDa/+Wj3+rwwlWXDvmKRZuFqKRvxt4/W4uUHdBQgBrgd9npEFaU57ZaLi+b6WGjj9
 LkZE0LXD0vJzlqsZxI3Jx15x+bGcrslAmTngVR+acO3/+8t9q4+dnG5OjpfuafwHJNc/
 2DnqJ/H4wpTCjIS7kQgQ8z4rqeYjZLwB1MM91jT29UjyZJ8QHzeQtXb7A6DC9jhddP1N
 qb+uluUi4wH8Ihsrlj7L4n/DHoBOfwUp1wE5Ip8dEZ5HishCFZY7LqV0USPTOww0/z8x
 mzFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797961790; x=1798566590;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=vC2RY/eF1XqgBGHbQFrAUGN6psQKslXX1JTrwL6qhDM=;
 b=xJpNVVN2Ns4h+yt6nHvg8gqFkyuOUp4aErdc7fh42YwLf7JVUOYVGs5eh7OIuYeFgN
 5KZG9feJNUtY/V9l0zig7EBXJ5j/jruTtFm4vVIOdIX2XpSoe8xaeR5UepAMSsGleaj9
 7dodVqTZh55BHBGvLq2xq396YirSRsyBH07m4j4Ocr9wM2rzonFfg6qV7XzHqPRH8Yws
 3GlyQbp3f2ioAW3JvkAr8+w4E4aoXnFpgnaKDMgif8fnM5hg689Ck4TxAMSC4Mufjce/
 h1wYID5m92Ja6ezghNKyC1x+H7UihD1SPPOedUKaeVxAlAPBHOrzar0vveH2uZ7SFnCf
 W/hw==
X-Gm-Message-State: AB4q+uEAbl93Y+s5VsTaBl+bpYn9VOchZZT9f1gTUSh9lg4iMPlA7GhV
 zHXVIzUiZeZjqOqhVPU+8FcOxvhSZx6fwOo7gfUvNKlG74XYPpNxuIvS1c4bQ9oq6lq5wr8DrLV
 b9XFvi6NkrXrxkKsnrB5irAl9s4Iz2DnWo3/C5wNQBxIWtqorQeK5o2BW8tNZ2B8OwR9T
X-Gm-Gg: AZFdTZdvxke2iVDjauosIbXRh+3KdRPytryLy8CIcJouotNhfisZeYh7Xtb1VomlwRo
 HCReVHMVRzsrKLAiXH+e520A7ARhnqPx3nsZ5hqm8FKC8L346tLCY5hvHhsHS7Dqwrl1N3EdvDv
 B/B+8/iUOLmVNVcvD2Ag+n2uRYo0xRcil+UJDjvbuYEDYbgf3RYOpz806fx19kqJdyTHVQ6GO7v
 i2wPCNw82XlMnRk4C8Ou3LELD3sN3xAc9Jzjk31JbXcRuK98MDbMqnOhictKQQVI6SxqhLm3xaV
 yTg+6OwpJJ7fejMNIzW9djLsEJUst9fbg2DSHW92mc/c42uRRM21Qco2g4kEF03GRIPFLWoU49F
 IoGabqVNUNyUiCCMNPTKPmZSVoQIYofMslxz3cwZx4d2E3o+W3YoMvTRFEaLbgBsahbsO70OFEk
 1nX4gNxSROKarooolNHyZxKnbz5fkjD1BNjSC8MEb6vHpz5/fU/Otp6cX4NvVwqStDkFNlNjSrP
 CiTTte0aMN4iog4boZEDUIAj3F1EyeA7cAnpawG37un1uaWYjkaka+Qt7nyUKsjdXG1aP5xZtIk
 iNzNVT9WolJUjL0JyOwOP77ZuOcpB4/L9RkksmpmQGcy+VHEIH57mW25BjNjbNtHLdueT1IoeC5
 tMV6Me/EezUrDW7ABtavY7Fb593Z09DhlEFyPFrx1pSjjNJ1rcF7WhN1h7Uc8t5HaoO6H64nkVe
 QO+uJ2igtP4HiM7idtXj8JC4onB61IsMK1tA8XINU=
X-Received: by 2002:a05:600c:a086:b0:4bd:c0fe:1d5d with SMTP id
 5b1f17b1804b1-4bdcf8b06f4mr55251155e9.20.1797961789634; 
 Tue, 22 Dec 2026 09:49:49 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae4fe89esm283809235e9.15.2026.12.22.09.49.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 09:49:49 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 22 Dec 2026 17:49:48 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>,
 Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: Id75e60fd8d6d80df75726a7cd1e419308e6d2664
X-Gerrit-Change-Number: 2451
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2451?usp=email>
X-Gerrit-Commit: 2a60d290ed1f288213c4aa29731b6c179f0a4e99
In-Reply-To: <gerrit.1797750984000.Id75e60fd8d6d80df75726a7cd1e419308e6d2664@gerrit.openvpn.net>
References: <gerrit.1797750984000.Id75e60fd8d6d80df75726a7cd1e419308e6d2664@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3NzUwOTg0MDAwLklkNzVlNjBmZDhkNmQ4MGRmNzU3MjZhN2NkMWU0MTkzMDhlNmQyNjY0QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <0621e8cfbe07979b836c5a097eeed8ad807d87fd-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xg3zo-0000000017f-26iq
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
 openvpn-devel@lists.sourceforge.net, frank@lichtenheld.com
Cc: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============7481484365443873830=="
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7481484365443873830==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="cZEtu3Rn8f0="; charset=UTF-8

--cZEtu3Rn8f0=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Frank Lichtenheld, R=C4=
=83zvan Cojocaru=2E

Hello Arne Schwabe, Frank Lichtenheld, 

I'd like you =
to reexamine a change=2E Please visit

    https://gerrit=2Eopenvpn=2Enet/c=
/openvpn/+/2451?usp=3Demail

to look at the new patch set (#3)=2E

The foll=
owing approvals got outdated and were removed:
Code-Review-1 by Frank Licht=
enheld


Change subject: test_user_pass: Don't rely on symbolization to ign=
ore fatal error leaks
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E

test_user_pass: Don't rely on symbolization to ignore fatal erro=
r leaks

The gc_arena that get_user_pass_cr() leaks when M_FATAL jumps out =
of it
was suppressed with "leak:_assertions$", which only matches symbolize=
d
stacks=2E Without llvm-symbolizer LSan reports it, unless a stale pointer=

on the stack happens to keep it reachable=2E

Wrap these calls in __lsan_d=
isable()/__lsan_enable()=2E Keep the
suppressions file for -fsanitize=3Dlea=
k alone with GCC < 14, which lacks
__has_feature=2E

Change-Id: Id75e60fd8d=
6d80df75726a7cd1e419308e6d2664
Signed-off-by: Razvan Cojocaru <razvanc@mail=
box=2Eorg>
---
M tests/unit_tests/openvpn/input/leak_suppr=2Etxt
M tests/un=
it_tests/openvpn/test_user_pass=2Ec
2 files changed, 32 insertions(+), 7 de=
letions(-)


  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/cha=
nges/51/2451/3

diff --git a/tests/unit_tests/openvpn/input/leak_suppr=2Etx=
t b/tests/unit_tests/openvpn/input/leak_suppr=2Etxt
index 72ebfe0=2E=2E1c14=
171 100644
--- a/tests/unit_tests/openvpn/input/leak_suppr=2Etxt
+++ b/test=
s/unit_tests/openvpn/input/leak_suppr=2Etxt
@@ -1 +1,4 @@
+# Redundant with=
 __lsan_disable() in test_user_pass=2Ec, except for
+# -fsanitize=3Dleak al=
one with GCC < 14: that lacks __has_feature, so the
+# test can't detect LS=
an=2E
 leak:_assertions$
diff --git a/tests/unit_tests/openvpn/test_user_pa=
ss=2Ec b/tests/unit_tests/openvpn/test_user_pass=2Ec
index 54b3617=2E=2Ee8f=
d0e8 100644
--- a/tests/unit_tests/openvpn/test_user_pass=2Ec
+++ b/tests/u=
nit_tests/openvpn/test_user_pass=2Ec
@@ -36,6 +36,31 @@
 
 #include "misc=
=2Ec"
 
+#ifndef __has_feature
+#define __has_feature(x) 0
+#endif
+
+#if d=
efined(__SANITIZE_ADDRESS__) || __has_feature(address_sanitizer) \
+    || =
__has_feature(leak_sanitizer)
+#define HAVE_LSAN
+#endif
+
+/* M_FATAL jump=
s out of get_user_pass_cr() before it frees its gc_arena,
+ * so ignore wha=
t it allocates=2E GCC < 14 lacks __has_feature and can't detect
+ * -fsanit=
ize=3Dleak alone: input/leak_suppr=2Etxt covers that=2E */
+#ifdef HAVE_LSA=
N
+#include <sanitizer/lsan_interface=2Eh>
+#define expect_fatal(call)     =
      \
+    do                               \
+    {                     =
           \
+        __lsan_disable();            \
+        expect_assert=
_failure(call); \
+        __lsan_enable();             \
+    } while (0)
=
+#else
+#define expect_fatal(call) expect_assert_failure(call)
+#endif
+
 s=
truct management *management; /* global */
 
 /* mocking */
@@ -228,7 +253,=
6 @@
 
 /* NOTE: expect_assert_failure does not seem to work with MSVC */
 =
#ifndef _MSC_VER
-/* NOTE: leaks gc memory */
 static void
 test_get_user_p=
ass_inline_creds_assertions(void **state)
 {
@@ -241,7 +265,7 @@
     /*FIX=
ME: query_user_exec() called even though nothing queued */
     /*FIXME? us=
ername error thrown very late in stdin handling */
     will_return(query_u=
ser_exec_builtin, true);
-    expect_assert_failure(get_user_pass_cr(&up, "=
\nipassword\n", "UT", flags, NULL));
+    expect_fatal(get_user_pass_cr(&up=
, "\nipassword\n", "UT", flags, NULL));
 }
 #endif
 
@@ -299,7 +323,6 @@
 
=
 /* NOTE: expect_assert_failure does not seem to work with MSVC */
 #ifndef=
 _MSC_VER
-/* NOTE: leaks gc memory */
 static void
 test_get_user_pass_aut=
hfile_stdin_assertions(void **state)
 {
@@ -312,7 +335,7 @@
     will_retur=
n(query_user_exec_builtin, "");
     will_return(query_user_exec_builtin, "=
cpassword");
     will_return(query_user_exec_builtin, true);
-    expect_a=
ssert_failure(get_user_pass_cr(&up, "stdin", "UT", flags, NULL));
+    expe=
ct_fatal(get_user_pass_cr(&up, "stdin", "UT", flags, NULL));
 }
 #endif
 
@=
@ -501,7 +524,6 @@
 
 /* NOTE: expect_assert_failure does not seem to work =
with MSVC */
 #ifndef _MSC_VER
-/* NOTE: leaks gc memory */
 static void
 t=
est_get_user_pass_authfile_file_assertions(void **state)
 {
@@ -512,13 +534=
,13 @@
     char authfile[PATH_MAX] =3D { 0 };
 
     openvpn_test_get_srcd=
ir_dir(authfile, PATH_MAX, "input/empty=2Etxt");
-    expect_assert_failure=
(get_user_pass_cr(&up, authfile, "UT", flags, NULL));
+    expect_fatal(get=
_user_pass_cr(&up, authfile, "UT", flags, NULL));
 
     reset_user_pass(&u=
p);
 
     flags |=3D GET_USER_PASS_PASSWORD_ONLY;
     openvpn_test_get_sr=
cdir_dir(authfile, PATH_MAX, "input/empty=2Etxt");
-    expect_assert_failu=
re(get_user_pass_cr(&up, authfile, "UT", flags, NULL));
+    expect_fatal(g=
et_user_pass_cr(&up, authfile, "UT", flags, NULL));
 }
 #endif /* ifndef _M=
SC_VER */
 

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/=
2451?usp=3Demail
To unsubscribe, or for help writing mail filters, visit ht=
tps://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: newp=
atchset
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Id7=
5e60fd8d6d80df75726a7cd1e419308e6d2664
Gerrit-Change-Number: 2451
Gerrit-Pa=
tchSet: 3
Gerrit-Owner: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit=
-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Frank=
 Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-CC: openvpn-devel <openvpn-de=
vel@lists=2Esourceforge=2Enet>
Gerrit-Attention: R=C4=83zvan Cojocaru <razv=
anc@mailbox=2Eorg>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eo=
rg>
Gerrit-Attention: Frank Lichtenheld <frank@lichtenheld=2Ecom>

--cZEtu3Rn8f0=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Frank Lichtenheld, R=C4=83zvan Cojocaru=
=2E </p>
<p>R=C4=83zvan Cojocaru <strong>uploaded patch set #3</strong> to =
this change=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/=
2451?usp=3Demail">View Change</a></p><p>The following approvals got outdate=
d and were removed:
Code-Review-1 by Frank Lichtenheld</p><pre class=3D"blo=
cks" style=3D"font-family: monospace,monospace; white-space: pre-wrap;">tes=
t_user_pass: Don&#39;t rely on symbolization to ignore fatal error leaks<br=
><br>The gc_arena that get_user_pass_cr() leaks when M_FATAL jumps out of i=
t<br>was suppressed with &quot;leak:_assertions$&quot;, which only matches =
symbolized<br>stacks=2E Without llvm-symbolizer LSan reports it, unless a s=
tale pointer<br>on the stack happens to keep it reachable=2E<br><br>Wrap th=
ese calls in __lsan_disable()/__lsan_enable()=2E Keep the<br>suppressions f=
ile for -fsanitize=3Dleak alone with GCC &lt; 14, which lacks<br>__has_feat=
ure=2E<br><br>Change-Id: Id75e60fd8d6d80df75726a7cd1e419308e6d2664<br>Signe=
d-off-by: Razvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt;<br>---<br>M tests/u=
nit_tests/openvpn/input/leak_suppr=2Etxt<br>M tests/unit_tests/openvpn/test=
_user_pass=2Ec<br>2 files changed, 32 insertions(+), 7 deletions(-)<br><br>=
</pre><pre class=3D"blocks" style=3D"font-family: monospace,monospace; whit=
e-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn ref=
s/changes/51/2451/3</pre><pre style=3D"font-family: monospace,monospace; wh=
ite-space: pre-wrap;"><span>diff --git a/tests/unit_tests/openvpn/input/lea=
k_suppr=2Etxt b/tests/unit_tests/openvpn/input/leak_suppr=2Etxt</span><br><=
span>index 72ebfe0=2E=2E1c14171 100644</span><br><span>--- a/tests/unit_tes=
ts/openvpn/input/leak_suppr=2Etxt</span><br><span>+++ b/tests/unit_tests/op=
envpn/input/leak_suppr=2Etxt</span><br><span>@@ -1 +1,4 @@</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+# Redundant with __lsan_disable() in=
 test_user_pass=2Ec, except for</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+# -fsanitize=3Dleak alone with GCC &lt; 14: that lacks __has_fe=
ature, so the</span><br><span style=3D"color: hsl(120, 100%, 40%);">+# test=
 can&#39;t detect LSan=2E</span><br><span> leak:_assertions$</span><br><spa=
n>diff --git a/tests/unit_tests/openvpn/test_user_pass=2Ec b/tests/unit_tes=
ts/openvpn/test_user_pass=2Ec</span><br><span>index 54b3617=2E=2Ee8fd0e8 10=
0644</span><br><span>--- a/tests/unit_tests/openvpn/test_user_pass=2Ec</spa=
n><br><span>+++ b/tests/unit_tests/openvpn/test_user_pass=2Ec</span><br><sp=
an>@@ -36,6 +36,31 @@</span><br><span> </span><br><span> #include &quot;mis=
c=2Ec&quot;</span><br><span> </span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+#ifndef __has_feature</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+#define __has_feature(x) 0</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+#endif</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#if defined(_=
_SANITIZE_ADDRESS__) || __has_feature(address_sanitizer) \</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    || __has_feature(leak_sanitizer)=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#define HAVE_LSAN</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+/* M_FATAL jumps out of get_user_pass_cr() before it =
frees its gc_arena,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
 * so ignore what it allocates=2E GCC &lt; 14 lacks __has_feature and can&#=
39;t detect</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * -fsan=
itize=3Dleak alone: input/leak_suppr=2Etxt covers that=2E */</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+#ifdef HAVE_LSAN</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+#include &lt;sanitizer/lsan_interface=
=2Eh&gt;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#define exp=
ect_fatal(call)           \</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    do                               \</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    {                                \</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+        __lsan_disable();    =
        \</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        ex=
pect_assert_failure(call); \</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+        __lsan_enable();             \</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    } while (0)</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+#else</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+#define expect_fatal(call) expect_assert_failure(call)</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span> struct management *mana=
gement; /* global */</span><br><span> </span><br><span> /* mocking */</span=
><br><span>@@ -228,7 +253,6 @@</span><br><span> </span><br><span> /* NOTE: =
expect_assert_failure does not seem to work with MSVC */</span><br><span> #=
ifndef _MSC_VER</span><br><span style=3D"color: hsl(0, 100%, 40%);">-/* NOT=
E: leaks gc memory */</span><br><span> static void</span><br><span> test_ge=
t_user_pass_inline_creds_assertions(void **state)</span><br><span> {</span>=
<br><span>@@ -241,7 +265,7 @@</span><br><span>     /*FIXME: query_user_exec=
() called even though nothing queued */</span><br><span>     /*FIXME? usern=
ame error thrown very late in stdin handling */</span><br><span>     will_r=
eturn(query_user_exec_builtin, true);</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-    expect_assert_failure(get_user_pass_cr(&amp;up, &quot;\=
nipassword\n&quot;, &quot;UT&quot;, flags, NULL));</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    expect_fatal(get_user_pass_cr(&amp;up, &=
quot;\nipassword\n&quot;, &quot;UT&quot;, flags, NULL));</span><br><span> }=
</span><br><span> #endif</span><br><span> </span><br><span>@@ -299,7 +323,6=
 @@</span><br><span> </span><br><span> /* NOTE: expect_assert_failure does =
not seem to work with MSVC */</span><br><span> #ifndef _MSC_VER</span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-/* NOTE: leaks gc memory */</span=
><br><span> static void</span><br><span> test_get_user_pass_authfile_stdin_=
assertions(void **state)</span><br><span> {</span><br><span>@@ -312,7 +335,=
7 @@</span><br><span>     will_return(query_user_exec_builtin, &quot;&quot;=
);</span><br><span>     will_return(query_user_exec_builtin, &quot;cpasswor=
d&quot;);</span><br><span>     will_return(query_user_exec_builtin, true);<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-    expect_assert_fail=
ure(get_user_pass_cr(&amp;up, &quot;stdin&quot;, &quot;UT&quot;, flags, NUL=
L));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    expect_fata=
l(get_user_pass_cr(&amp;up, &quot;stdin&quot;, &quot;UT&quot;, flags, NULL)=
);</span><br><span> }</span><br><span> #endif</span><br><span> </span><br><=
span>@@ -501,7 +524,6 @@</span><br><span> </span><br><span> /* NOTE: expect=
_assert_failure does not seem to work with MSVC */</span><br><span> #ifndef=
 _MSC_VER</span><br><span style=3D"color: hsl(0, 100%, 40%);">-/* NOTE: lea=
ks gc memory */</span><br><span> static void</span><br><span> test_get_user=
_pass_authfile_file_assertions(void **state)</span><br><span> {</span><br><=
span>@@ -512,13 +534,13 @@</span><br><span>     char authfile[PATH_MAX] =3D=
 { 0 };</span><br><span> </span><br><span>     openvpn_test_get_srcdir_dir(=
authfile, PATH_MAX, &quot;input/empty=2Etxt&quot;);</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-    expect_assert_failure(get_user_pass_cr(=
&amp;up, authfile, &quot;UT&quot;, flags, NULL));</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    expect_fatal(get_user_pass_cr(&amp;up, au=
thfile, &quot;UT&quot;, flags, NULL));</span><br><span> </span><br><span>  =
   reset_user_pass(&amp;up);</span><br><span> </span><br><span>     flags |=
=3D GET_USER_PASS_PASSWORD_ONLY;</span><br><span>     openvpn_test_get_srcd=
ir_dir(authfile, PATH_MAX, &quot;input/empty=2Etxt&quot;);</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-    expect_assert_failure(get_user_pas=
s_cr(&amp;up, authfile, &quot;UT&quot;, flags, NULL));</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    expect_fatal(get_user_pass_cr(&amp;u=
p, authfile, &quot;UT&quot;, flags, NULL));</span><br><span> }</span><br><s=
pan> #endif /* ifndef _MSC_VER */</span><br></pre><p>To view, visit <a href=
=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2451?usp=3Demail">change 245=
1</a>=2E To unsubscribe, or for help writing mail filters, visit <a href=3D=
"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><d=
iv itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope i=
temprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itempr=
op=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2451?usp=3Dem=
ail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<div s=
tyle=3D"display:none"> Gerrit-MessageType: newpatchset </div>
<div style=3D=
"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:none">=
 Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id=
: Id75e60fd8d6d80df75726a7cd1e419308e6d2664 </div>
<div style=3D"display:no=
ne"> Gerrit-Change-Number: 2451 </div>
<div style=3D"display:none"> Gerrit-=
PatchSet: 3 </div>
<div style=3D"display:none"> Gerrit-Owner: R=C4=83zvan C=
ojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> G=
errit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div=
 style=3D"display:none"> Gerrit-Reviewer: Frank Lichtenheld &lt;frank@licht=
enheld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-dev=
el &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"dis=
play:none"> Gerrit-Attention: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eor=
g&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &l=
t;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit=
-Attention: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>

</bod=
y></html>
--cZEtu3Rn8f0=--


--===============7481484365443873830==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============7481484365443873830==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============7481484365443873830==--

