Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 384B3606A31A
	for <openvpn-devel@archiver.kernel.org>; Sun, 20 Dec 2026 07:16:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=GGh7A5Am;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=eqe+cMec;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=ENgAY1nz;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=bTwqnAlM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=ylzaTg9k5g1m9hhkdwz+aZAp+JONLHHwueGe6qKjflg=; b=GGh7A5AmrTxcyvnExCjfT+NpKJ
	mPB3U1drq91bikmd+8TH7rrMU1K3Mdl/Ep8/gow0GcxfuBraFPDuiB+6wDXYrrk9AbQk6uPmTUYIA
	hN30eBxGxRWx8ZqEMjvKxmlbcmSt4dBZiInNItHjeIg6zjo9w0bpsxYKGaiqXrWka4gg=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xfB9o-000000007IZ-2EPS;
	Sun, 20 Dec 2026 07:16:36 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xfB9m-000000007IS-2g5e
 for openvpn-devel@lists.sourceforge.net;
 Sun, 20 Dec 2026 07:16:34 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=hMYQ9VRO+NpmUnb4oC7FxVyPdTUwMTEVrNrtIyVPfoQ=; b=eqe+cMecCPPwTXCqa9l4I97lWG
 TBTTktQ4f3NyEdBey1yeb7T/CO8sGAFOtmcgwjTwM8ZWNv4xoNaO5oSux5gFV75EeVVmsJfDpU0bO
 MdtDRmzZiqg3D088cZGU9H9PZaS7MwQDdcIvOYdeofLjJvleFHvVIQkRQOvNEErJW90M=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=hMYQ9VRO+NpmUnb4oC7FxVyPdTUwMTEVrNrtIyVPfoQ=; b=ENgAY1nzhurLxJqkbhgk3I3/b6
 XT2cmY8Ir4JDOJUVDQHL7slOJBClbkDrLOrA2Kwx6svQP2mIrIpF9Xku+TwMu0V37ebI3ksislVHk
 1bCiYqKY6tedE/f6eUZkWA/qubHqCNC6u2i3ZtxCB6yyb+8ZvcekQVwOLk24w33B4NZ4=;
Received: from mail-wm1-f44.google.com ([209.85.128.44])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xfB9l-000000002RN-0ncs for openvpn-devel@lists.sourceforge.net;
 Sun, 20 Dec 2026 07:16:34 +0000
Received: by mail-wm1-f44.google.com with SMTP id
 5b1f17b1804b1-4bdbf2678a0so1025425e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Sat, 19 Dec 2026 23:16:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797750986; x=1798355786; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=hMYQ9VRO+NpmUnb4oC7FxVyPdTUwMTEVrNrtIyVPfoQ=;
 b=bTwqnAlM/u0ZNJ5iNPlmLHez1ZCgJEraor8dRFfrqt2R4yTFafZZOEr/8eIU0S9WO1
 ughio48CCeNi4nwbrO5S/DkJC3yC9dRko2YYe6hWAfHEH/gbtAh6nQtHx63SUi8MP0/d
 +VNjZaq+knxrIxX8GzZmsmsw6XMO516zqV4FglkGR/Hb9jBdwcVLvIPaO/f5LiBlhGOT
 HCak1Wj/hy46j2DeGOSn2HP54BYwJFUXTfMEqJYeJC13AdcCgK/plVF1VxZMMnq34ho7
 WCySwaoorYmtsxdHK7n7wjYepGysRjP8bP6GcKoPopCVjbf/WNnFRpAtMzOI0K1uCvvC
 WO6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797750986; x=1798355786;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=hMYQ9VRO+NpmUnb4oC7FxVyPdTUwMTEVrNrtIyVPfoQ=;
 b=bl+lR4E/H1bjIumQ8STCsgjBVbX6kWsMYfMxalhRVTsY5JE4kXv2EUDGdjpzx2z1av
 D1nDpFC/m7xycztfzlrOx2rqi4RF4TiPcuNyTMSSFKBipSMDaaK4xYGVHhppCHTV7/if
 L7lanEXxijEvyzd4VSpPyUVM/meRgKiIpwOT4rPwcUqagznFk97JFS04zfepF8slqM1s
 IsKNq5Q61jI8EUFW9ydsuueXgVwry6kD8dltmbxMZ9Wj97bc/LBsX1oqlCbL2YdXJwtU
 LuyG2aWF2UPlk8Aa6+dXwJj36F1fyv8E8qvtkED5zOPszDvKoqJyoomsSACgHZkvbrY+
 qKqg==
X-Gm-Message-State: AB4q+uG+JYS7LaoBFCtfTwxjUgTpji1vInKwad85JsPiwnRYt2NIsnGG
 yZVqDfQXzFhtL/jlSqS66v5uqtl4JiVZc3ldmunWaFkhF9i3UfAGGv083G31ROHIUyq0EdzBMrE
 PHir3KEO300ynFhC/o9RyS90TvcueI5JRV9XU4ovw5c2J3NM8XHufLLrBkGFJhK5q6rRGBqNwtu
 DYntm1ow==
X-Gm-Gg: AZFdTZejUyTth6EVvECNPVNGV8oEHgxo/jPEldPYUXIiTzi+snpc6qvTFJhmt81/A9d
 Pjo6vpu4sABp05cI9o/E1pPUpGTMtOByyZvwl3h3jjnCmTYydpiezzUnWDN6K2Z+2ENu3B0CwSp
 lbIiFtzV1PqjmV99SW3YVW5pTobcMtfsNLwYjjJ06qEERbTlrPlTh19cet+jMmgVFo7C28RlzKL
 EondQnO9A1NarAjUyVCCQO2y5lAi2iX+crwNSMQ4K6SqoI/txTRzz+4AVPvgVJ37466EpiGHDuI
 GV2nG7SyKiD+45fdePtWoXrUIoQds2fh0QD0ONhdbNQPWteDGKP1X/8Qy3EQEyalgjx7I3AoUlN
 zeKGmbsXrMGjZL8lIhjmfWUyWkjiJdykLE0qdO95C/vP6KDOdKPdln/DgjM7RFiqW8vAi2XNzeN
 F3eoF2CBL3eZNavV0GOP8maDeHHd4RsfOzMtckde+FVRDfXook/jzjjMf5O8UEksSVWOjoxmK7b
 rOHkbNbbkHI++niiq+1fnGJCX7UsQ/PO+YTMGkSqKohdewSG5Y+4xB3QXnjfntADw1BMh6ht6fb
 PRbYegCTfh6NCxVSZnFnd3JcHZQum74all2KbOfkLrcwArkgg5DHQ6ShWs8Zpjdks6yVrdX+3yh
 XJsdXGvQ4Xmo2p+cYNZQxMX2MeqZWXRLvSEBOaztt6snlwrtU8Wumx8Oavm0nz50hBjsd+ivvfB
 S4CdN8HH75ggcTibp/RD6xGBofEkzhKXX8zD6PRqBVzJOkeLbV3HkD94oppFQ=
X-Received: by 2002:a05:600c:3e0f:b0:4bb:7571:5743 with SMTP id
 5b1f17b1804b1-4bdb256ee77mr59495015e9.27.1797750986292; 
 Sat, 19 Dec 2026 23:16:26 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb7f9889fsm37186935e9.1.2026.12.19.23.16.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 23:16:26 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sun, 20 Dec 2026 07:16:25 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: Id75e60fd8d6d80df75726a7cd1e419308e6d2664
X-Gerrit-Change-Number: 2451
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2451?usp=email>
X-Gerrit-Commit: c93384f905748eeef147c8aae003466705d512f4
References: <gerrit.1797750984000.Id75e60fd8d6d80df75726a7cd1e419308e6d2664@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3NzUwOTg0MDAwLklkNzVlNjBmZDhkNmQ4MGRmNzU3MjZhN2NkMWU0MTkzMDhlNmQyNjY0QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <5454ea2dc23be12b29812e18cc9bc3ceb9b128a5-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xfB9l-000000002RN-0ncs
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
 openvpn-devel@lists.sourceforge.net
Cc: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============2671377121186735408=="
X-Spam-Status: No, score=-14.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2671377121186735408==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="6nCsH0aX/T8="; charset=UTF-8

--6nCsH0aX/T8=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2451?usp=3Demail

to review the following change=2E
=


Change subject: test_user_pass: Don't rely on symbolization to ignore fat=
al error leaks
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=


test_user_pass: Don't rely on symbolization to ignore fatal error leaks

=
The gc_arena that get_user_pass_cr() leaks when M_FATAL jumps out of it
was=
 suppressed with "leak:_assertions$", which only matches symbolized
stacks=
=2E Without llvm-symbolizer LSan reports it, unless a stale pointer
on the =
stack happens to keep it reachable=2E

Wrap these calls in __lsan_disable()=
/__lsan_enable()=2E Keep the
suppressions file for GCC -fsanitize=3Dleak al=
one, which defines no macro=2E

Change-Id: Id75e60fd8d6d80df75726a7cd1e4193=
08e6d2664
Signed-off-by: Razvan Cojocaru <razvanc@mailbox=2Eorg>
---
M test=
s/unit_tests/openvpn/test_user_pass=2Ec
1 file changed, 28 insertions(+), 7=
 deletions(-)



  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs=
/changes/51/2451/1

diff --git a/tests/unit_tests/openvpn/test_user_pass=2E=
c b/tests/unit_tests/openvpn/test_user_pass=2Ec
index 54b3617=2E=2E62d03cb =
100644
--- a/tests/unit_tests/openvpn/test_user_pass=2Ec
+++ b/tests/unit_t=
ests/openvpn/test_user_pass=2Ec
@@ -36,6 +36,30 @@
 
 #include "misc=2Ec"
 =

+#if defined(__SANITIZE_ADDRESS__)
+#define HAVE_LSAN
+#elif defined(__has=
_feature)
+#if __has_feature(address_sanitizer) || __has_feature(leak_sanit=
izer)
+#define HAVE_LSAN
+#endif
+#endif
+
+/* M_FATAL jumps out of get_use=
r_pass_cr() before it frees its gc_arena,
+ * so ignore what it allocates=
=2E GCC defines no macro for -fsanitize=3Dleak
+ * alone: input/leak_suppr=
=2Etxt covers that=2E */
+#ifdef HAVE_LSAN
+#include <sanitizer/lsan_interf=
ace=2Eh>
+#define expect_fatal(call)           \
+    do                   =
            \
+    {                                \
+        __lsan_disab=
le();            \
+        expect_assert_failure(call); \
+        __lsan_=
enable();             \
+    } while (0)
+#else
+#define expect_fatal(call)=
 expect_assert_failure(call)
+#endif
+
 struct management *management; /* g=
lobal */
 
 /* mocking */
@@ -228,7 +252,6 @@
 
 /* NOTE: expect_assert_fai=
lure does not seem to work with MSVC */
 #ifndef _MSC_VER
-/* NOTE: leaks g=
c memory */
 static void
 test_get_user_pass_inline_creds_assertions(void *=
*state)
 {
@@ -241,7 +264,7 @@
     /*FIXME: query_user_exec() called even =
though nothing queued */
     /*FIXME? username error thrown very late in s=
tdin handling */
     will_return(query_user_exec_builtin, true);
-    expe=
ct_assert_failure(get_user_pass_cr(&up, "\nipassword\n", "UT", flags, NULL)=
);
+    expect_fatal(get_user_pass_cr(&up, "\nipassword\n", "UT", flags, NU=
LL));
 }
 #endif
 
@@ -299,7 +322,6 @@
 
 /* NOTE: expect_assert_failure do=
es not seem to work with MSVC */
 #ifndef _MSC_VER
-/* NOTE: leaks gc memor=
y */
 static void
 test_get_user_pass_authfile_stdin_assertions(void **stat=
e)
 {
@@ -312,7 +334,7 @@
     will_return(query_user_exec_builtin, "");
  =
   will_return(query_user_exec_builtin, "cpassword");
     will_return(quer=
y_user_exec_builtin, true);
-    expect_assert_failure(get_user_pass_cr(&up=
, "stdin", "UT", flags, NULL));
+    expect_fatal(get_user_pass_cr(&up, "st=
din", "UT", flags, NULL));
 }
 #endif
 
@@ -501,7 +523,6 @@
 
 /* NOTE: exp=
ect_assert_failure does not seem to work with MSVC */
 #ifndef _MSC_VER
-/*=
 NOTE: leaks gc memory */
 static void
 test_get_user_pass_authfile_file_as=
sertions(void **state)
 {
@@ -512,13 +533,13 @@
     char authfile[PATH_MAX=
] =3D { 0 };
 
     openvpn_test_get_srcdir_dir(authfile, PATH_MAX, "input/=
empty=2Etxt");
-    expect_assert_failure(get_user_pass_cr(&up, authfile, "=
UT", flags, NULL));
+    expect_fatal(get_user_pass_cr(&up, authfile, "UT",=
 flags, NULL));
 
     reset_user_pass(&up);
 
     flags |=3D GET_USER_PAS=
S_PASSWORD_ONLY;
     openvpn_test_get_srcdir_dir(authfile, PATH_MAX, "inpu=
t/empty=2Etxt");
-    expect_assert_failure(get_user_pass_cr(&up, authfile,=
 "UT", flags, NULL));
+    expect_fatal(get_user_pass_cr(&up, authfile, "UT=
", flags, NULL));
 }
 #endif /* ifndef _MSC_VER */
 

-- 
To view, visit ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2451?usp=3Demail
To unsubscribe, o=
r for help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/setti=
ngs?usp=3Demail

Gerrit-MessageType: newchange
Gerrit-Project: openvpn
Gerr=
it-Branch: master
Gerrit-Change-Id: Id75e60fd8d6d80df75726a7cd1e419308e6d26=
64
Gerrit-Change-Number: 2451
Gerrit-PatchSet: 1
Gerrit-Owner: R=C4=83zvan =
Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Reviewer: Arne Schwabe <arne-openvp=
n@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforg=
e=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>

--6nCsH0aX/T8=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>R=C4=83zvan Cojocaru would li=
ke Arne Schwabe to <strong>review</strong> this change=2E
</p><p><a href=3D=
"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2451?usp=3Demail">View Change</=
a></p><pre class=3D"blocks" style=3D"font-family: monospace,monospace; whit=
e-space: pre-wrap;">test_user_pass: Don&#39;t rely on symbolization to igno=
re fatal error leaks<br><br>The gc_arena that get_user_pass_cr() leaks when=
 M_FATAL jumps out of it<br>was suppressed with &quot;leak:_assertions$&quo=
t;, which only matches symbolized<br>stacks=2E Without llvm-symbolizer LSan=
 reports it, unless a stale pointer<br>on the stack happens to keep it reac=
hable=2E<br><br>Wrap these calls in __lsan_disable()/__lsan_enable()=2E Kee=
p the<br>suppressions file for GCC -fsanitize=3Dleak alone, which defines n=
o macro=2E<br><br>Change-Id: Id75e60fd8d6d80df75726a7cd1e419308e6d2664<br>S=
igned-off-by: Razvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt;<br>---<br>M tes=
ts/unit_tests/openvpn/test_user_pass=2Ec<br>1 file changed, 28 insertions(+=
), 7 deletions(-)<br><br></pre><pre class=3D"blocks" style=3D"font-family: =
monospace,monospace; white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvp=
n=2Enet:29418/openvpn refs/changes/51/2451/1</pre><pre style=3D"font-family=
: monospace,monospace; white-space: pre-wrap;"><span>diff --git a/tests/uni=
t_tests/openvpn/test_user_pass=2Ec b/tests/unit_tests/openvpn/test_user_pas=
s=2Ec</span><br><span>index 54b3617=2E=2E62d03cb 100644</span><br><span>---=
 a/tests/unit_tests/openvpn/test_user_pass=2Ec</span><br><span>+++ b/tests/=
unit_tests/openvpn/test_user_pass=2Ec</span><br><span>@@ -36,6 +36,30 @@</s=
pan><br><span> </span><br><span> #include &quot;misc=2Ec&quot;</span><br><s=
pan> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+#if defined(__=
SANITIZE_ADDRESS__)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
#define HAVE_LSAN</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#e=
lif defined(__has_feature)</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+#if __has_feature(address_sanitizer) || __has_feature(leak_sanitizer=
)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#define HAVE_LSAN<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+/* M_FATAL jumps out of get_user_pass_cr() before it frees its gc=
_arena,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * so ignore=
 what it allocates=2E GCC defines no macro for -fsanitize=3Dleak</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+ * alone: input/leak_suppr=2Et=
xt covers that=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+#ifdef HAVE_LSAN</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#i=
nclude &lt;sanitizer/lsan_interface=2Eh&gt;</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+#define expect_fatal(call)           \</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    do                          =
     \</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {        =
                        \</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+        __lsan_disable();            \</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+        expect_assert_failure(call); \</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+        __lsan_enable();       =
      \</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    } while =
(0)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#else</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+#define expect_fatal(call) exp=
ect_assert_failure(call)</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+#endif</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><=
br><span> struct management *management; /* global */</span><br><span> </sp=
an><br><span> /* mocking */</span><br><span>@@ -228,7 +252,6 @@</span><br><=
span> </span><br><span> /* NOTE: expect_assert_failure does not seem to wor=
k with MSVC */</span><br><span> #ifndef _MSC_VER</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-/* NOTE: leaks gc memory */</span><br><span> sta=
tic void</span><br><span> test_get_user_pass_inline_creds_assertions(void *=
*state)</span><br><span> {</span><br><span>@@ -241,7 +264,7 @@</span><br><s=
pan>     /*FIXME: query_user_exec() called even though nothing queued */</s=
pan><br><span>     /*FIXME? username error thrown very late in stdin handli=
ng */</span><br><span>     will_return(query_user_exec_builtin, true);</spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">-    expect_assert_failure(=
get_user_pass_cr(&amp;up, &quot;\nipassword\n&quot;, &quot;UT&quot;, flags,=
 NULL));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    expect_=
fatal(get_user_pass_cr(&amp;up, &quot;\nipassword\n&quot;, &quot;UT&quot;, =
flags, NULL));</span><br><span> }</span><br><span> #endif</span><br><span> =
</span><br><span>@@ -299,7 +322,6 @@</span><br><span> </span><br><span> /* =
NOTE: expect_assert_failure does not seem to work with MSVC */</span><br><s=
pan> #ifndef _MSC_VER</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
/* NOTE: leaks gc memory */</span><br><span> static void</span><br><span> t=
est_get_user_pass_authfile_stdin_assertions(void **state)</span><br><span> =
{</span><br><span>@@ -312,7 +334,7 @@</span><br><span>     will_return(quer=
y_user_exec_builtin, &quot;&quot;);</span><br><span>     will_return(query_=
user_exec_builtin, &quot;cpassword&quot;);</span><br><span>     will_return=
(query_user_exec_builtin, true);</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-    expect_assert_failure(get_user_pass_cr(&amp;up, &quot;stdin&=
quot;, &quot;UT&quot;, flags, NULL));</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    expect_fatal(get_user_pass_cr(&amp;up, &quot;stdin&qu=
ot;, &quot;UT&quot;, flags, NULL));</span><br><span> }</span><br><span> #en=
dif</span><br><span> </span><br><span>@@ -501,7 +523,6 @@</span><br><span> =
</span><br><span> /* NOTE: expect_assert_failure does not seem to work with=
 MSVC */</span><br><span> #ifndef _MSC_VER</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-/* NOTE: leaks gc memory */</span><br><span> static vo=
id</span><br><span> test_get_user_pass_authfile_file_assertions(void **stat=
e)</span><br><span> {</span><br><span>@@ -512,13 +533,13 @@</span><br><span=
>     char authfile[PATH_MAX] =3D { 0 };</span><br><span> </span><br><span>=
     openvpn_test_get_srcdir_dir(authfile, PATH_MAX, &quot;input/empty=2Etx=
t&quot;);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    expect_a=
ssert_failure(get_user_pass_cr(&amp;up, authfile, &quot;UT&quot;, flags, NU=
LL));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    expect_fat=
al(get_user_pass_cr(&amp;up, authfile, &quot;UT&quot;, flags, NULL));</span=
><br><span> </span><br><span>     reset_user_pass(&amp;up);</span><br><span=
> </span><br><span>     flags |=3D GET_USER_PASS_PASSWORD_ONLY;</span><br><=
span>     openvpn_test_get_srcdir_dir(authfile, PATH_MAX, &quot;input/empty=
=2Etxt&quot;);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    exp=
ect_assert_failure(get_user_pass_cr(&amp;up, authfile, &quot;UT&quot;, flag=
s, NULL));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    expec=
t_fatal(get_user_pass_cr(&amp;up, authfile, &quot;UT&quot;, flags, NULL));<=
/span><br><span> }</span><br><span> #endif /* ifndef _MSC_VER */</span><br>=
</pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn=
/+/2451?usp=3Demail">change 2451</a>=2E To unsubscribe, or for help writing=
 mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=
=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg=
/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=
=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2451?usp=3Demail"/><meta itemprop=3D"name" content=3D"Vi=
ew Change"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: =
newchange </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div=
>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"d=
isplay:none"> Gerrit-Change-Id: Id75e60fd8d6d80df75726a7cd1e419308e6d2664 <=
/div>
<div style=3D"display:none"> Gerrit-Change-Number: 2451 </div>
<div s=
tyle=3D"display:none"> Gerrit-PatchSet: 1 </div>
<div style=3D"display:none=
"> Gerrit-Owner: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
=
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn=
@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-d=
evel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"d=
isplay:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg=
&gt; </div>

</body></html>
--6nCsH0aX/T8=--


--===============2671377121186735408==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============2671377121186735408==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============2671377121186735408==--

