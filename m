Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83E01606A31A
	for <openvpn-devel@archiver.kernel.org>; Sun, 20 Dec 2026 08:00:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=HfYMg+tf;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=dw06Wdgv;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=WJvdzMhA;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=X/PO4s4d
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=VVO1ktTbKAecwKsOk3h6ggXluwz4QnxSaaOZ0DQi0nk=; b=HfYMg+tfGe+A2dILBWSDGrJJ8x
	CTTdHFcGW0x2ebVXePsDXMyei/yikzyg33K0aV7yzFGWg9S1XgTmh9KJXsL7g16C99jQj1UlzbnY1
	gy81q+kwlzUq0O6cxIJvfBBQw5T51ITV0Hzc/h51q/apH5kK5sZ42noPf8yBdNfVFne8=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xfBqW-000000000iV-1xCv;
	Sun, 20 Dec 2026 08:00:44 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xfBqV-000000000iO-0xGB
 for openvpn-devel@lists.sourceforge.net;
 Sun, 20 Dec 2026 08:00:43 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=WGYttMlAQzEuWOCavdABJN4/frQalywSe13d0rZfvEY=; b=dw06Wdgvm9q8Tsy5usXJDqsKrP
 2M/IwDmul4+BDXRf1thVRI9e4YP7x3l1sCspNMp/8ZliSZ7cYA7n+rJK6B9L+a85zQWAy/FSVtNp1
 xaVc3WdHI2V/8IUoPMXIp8uapyrMCbMaDa61c+HR5DZqDO0GhgRNzenhQfYXIGy9YTQA=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=WGYttMlAQzEuWOCavdABJN4/frQalywSe13d0rZfvEY=; b=WJvdzMhAxGWSnbpCbAQQPatpFU
 nDmhks7YkFnECDbjJj88DAMaSHU9bRLzdZttEMOPe+M9NwFdG+IxiDgSUrdXwetWPgPzLW+lOOy0e
 9Mc8pJXt6x5Vse9F8u7jR7IgvnKKFX1eRLxcJbhoCHJANeZlZG/ZC902VdM8HdlbHqxY=;
Received: from mail-wm1-f46.google.com ([209.85.128.46])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xfBqT-000000000XQ-1vDT for openvpn-devel@lists.sourceforge.net;
 Sun, 20 Dec 2026 08:00:43 +0000
Received: by mail-wm1-f46.google.com with SMTP id
 5b1f17b1804b1-4bd8154f27bso27390215e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Sun, 20 Dec 2026 00:00:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797753635; x=1798358435; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=WGYttMlAQzEuWOCavdABJN4/frQalywSe13d0rZfvEY=;
 b=X/PO4s4dbuS1Ey36GFdk2+3idkgSbUeE3zUorZ9McUTdCGDwIxoQiD/jvYE8UBvmw2
 hZb0zb4irN2tmRE+jTbYc9G9d1PNk65pwwLn6Z8ig67YHVxMFVjheuXmgOHnCuvou2Ve
 rZu6MyW+FTaLUBr5pF3cOqJSbZzBIH1FNFbuEaj2HqOvcjZsOD4tVFMJUKJ7MuUV2VjS
 WdQ3agtR3sWIqKa6eeTdnQIgmqIQtXcdDajtoz8BmtwgfFXQkaeV30m1eiy82qagKWkD
 XQp5SYO8870dx4QVhpfzxitMeYqPCjOMSmJf4wOrQBkv1jOL4l+DlblDqX3iQLiecOtg
 k9EQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797753635; x=1798358435;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=WGYttMlAQzEuWOCavdABJN4/frQalywSe13d0rZfvEY=;
 b=F7cvAG56nsRx/0Ju5RryUxylAHFpJmrfgRSR5buS1qm//lWOaFtnCg5c/nXYW6bKU+
 7t+ziPO5jYIZgUNPb0hjjfIcdh4jnYVeWjonkAmwRRMUVvfDFTemblWaoPNfHy6tIOL+
 gl2sUp6drTfXFOXDrysaUwF5s+1zWvEXjl6TyoBZqbSXuIWfwzv5VrFUwsmMmehrBxfp
 jPTrS6iJn0YWGxc8EgZjlnz1nLl3IS5Kway9ugIA22/wO7fVDZo1BqUvH1WUIT/MHJN3
 WPc3KEkUIwrMaTdue5mo0tQ0hROIsFrMdJoH0GBH3WQwZLWMd56g/TUeUHXodF19CSTO
 HXZA==
X-Gm-Message-State: AB4q+uFPPlEsSMxYZ+BU6+P13zr8QWftHowGvJvHf9pUBTAfrBrh+4JM
 jV+NaUkICqpIHR4VURyK4YgWCOIQfwToG6blhty/qXXI3qf7ADfGQcsul1LuYDA0Y6H/N/Z1Dia
 elNfJKaMcznG7m6DgoJca+PoH5jOk+Soz1pyDECsFaldXUYX/CmROp7pmuSdNkKrCDdqg
X-Gm-Gg: AZFdTZf+xyrNhXJxC6D3Ix0+fNd/+tQ2TjhUdsA/igHZu9ic06/Md6wbx4nWTZBywM6
 TgU89rUleoie0vNpt+ndUOJdnldYIbqv8niBi4tYUrMNiz/7VZsA01+GvZYjCQSvmZgNkdPw7UA
 RGPYhPGM8snbgLUBO3H4rsNnUD7scciifhbpkreBgUtgjpAuYKq/4/excaI1YQP/0aXCMSX9I8B
 ANvhAb1KFzG3Fjsu30N9LcY3t/FPofSKX2jNPhUGjElRelO7ZozqDPPnAhfvSatmXK8lhv4o1jT
 C63QzPUHcTdP5h8QUQJGCfXqgfJoJJJXhXMSW3Lrq+OLlbLn4KZBnmwPVGLdZbaM8SMy1A2WRs3
 O1lhJsLwFYkW49HnaLyxLPppxjTBxhqHnqo8ueFGQPmiWHu8UEjVpSmFvCq098C+d6ase7FN1e8
 u6jlCnkboyvvcFm8O8XOGomhVKHL6m0OwotfYvFo2gD9K2a/TileozKukME+Eoim7H7h8Rb0Hf/
 bD3DCYf7qTTj8vhlxXMNpEAWdPsJOXSzyHHHgMWyJ1DqnmLpK3EjghPaq1rBvtjrnHCY6wmqmM3
 TOJ3lF70VK1AmyUDB+OZFQWFkw5AOolej41/eKeq+PX3w16JQxUEFwa7CaOtB0qQMzOayGa8hs6
 M7MEBWylObLZDdvNb/lfvy8hbyei2ltXHXrtRjBoJq3oOQqkcUumn7k4SOsRdxnHwV6iUMTeIVK
 a9AjmXTQvqOTFbhwhTCgUdl2RXMuALSOnHaXw2vg==
X-Received: by 2002:a05:600c:1986:b0:4a8:cb23:f71b with SMTP id
 5b1f17b1804b1-4bdb257ef75mr65498045e9.18.1797753632777; 
 Sun, 20 Dec 2026 00:00:32 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb4676bd7sm46195995e9.4.2026.12.20.00.00.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 00:00:32 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sun, 20 Dec 2026 08:00:31 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: Id75e60fd8d6d80df75726a7cd1e419308e6d2664
X-Gerrit-Change-Number: 2451
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2451?usp=email>
X-Gerrit-Commit: 5fdb9b1ddccb4578e7bdb93066ff966319ef0227
In-Reply-To: <gerrit.1797750984000.Id75e60fd8d6d80df75726a7cd1e419308e6d2664@gerrit.openvpn.net>
References: <gerrit.1797750984000.Id75e60fd8d6d80df75726a7cd1e419308e6d2664@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3NzUwOTg0MDAwLklkNzVlNjBmZDhkNmQ4MGRmNzU3MjZhN2NkMWU0MTkzMDhlNmQyNjY0QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <65154aaad6f6f57c3b786105ae0b8e8733370c2b-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xfBqT-000000000XQ-1vDT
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
Content-Type: multipart/mixed; boundary="===============8185928758649055012=="
X-Spam-Status: No, score=-14.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============8185928758649055012==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="iER8S8YRL74="; charset=UTF-8

--iER8S8YRL74=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe, =


I'd like you to reexamine a change=2E Please visit

    https://gerrit=2E=
openvpn=2Enet/c/openvpn/+/2451?usp=3Demail

to look at the new patch set (#=
2)=2E


Change subject: test_user_pass: Don't rely on symbolization to igno=
re fatal error leaks
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E

test_user_pass: Don't rely on symbolization to ignore fatal error l=
eaks

The gc_arena that get_user_pass_cr() leaks when M_FATAL jumps out of =
it
was suppressed with "leak:_assertions$", which only matches symbolized
s=
tacks=2E Without llvm-symbolizer LSan reports it, unless a stale pointer
on=
 the stack happens to keep it reachable=2E

Wrap these calls in __lsan_disa=
ble()/__lsan_enable()=2E Keep the
suppressions file for -fsanitize=3Dleak a=
lone with GCC lacking
__has_feature=2E

Change-Id: Id75e60fd8d6d80df75726a7=
cd1e419308e6d2664
Signed-off-by: Razvan Cojocaru <razvanc@mailbox=2Eorg>
--=
-
M tests/unit_tests/openvpn/test_user_pass=2Ec
1 file changed, 29 insertio=
ns(+), 7 deletions(-)


  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openv=
pn refs/changes/51/2451/2

diff --git a/tests/unit_tests/openvpn/test_user_=
pass=2Ec b/tests/unit_tests/openvpn/test_user_pass=2Ec
index 54b3617=2E=2Ef=
c1a8a9 100644
--- a/tests/unit_tests/openvpn/test_user_pass=2Ec
+++ b/tests=
/unit_tests/openvpn/test_user_pass=2Ec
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
t it allocates=2E GCC without __has_feature can't detect
+ * -fsanitize=3Dl=
eak alone: input/leak_suppr=2Etxt covers that=2E */
+#ifdef HAVE_LSAN
+#inc=
lude <sanitizer/lsan_interface=2Eh>
+#define expect_fatal(call)           \=

+    do                               \
+    {                            =
    \
+        __lsan_disable();            \
+        expect_assert_failur=
e(call); \
+        __lsan_enable();             \
+    } while (0)
+#else
=
+#define expect_fatal(call) expect_assert_failure(call)
+#endif
+
 struct m=
anagement *management; /* global */
 
 /* mocking */
@@ -228,7 +253,6 @@
 
=
 /* NOTE: expect_assert_failure does not seem to work with MSVC */
 #ifndef=
 _MSC_VER
-/* NOTE: leaks gc memory */
 static void
 test_get_user_pass_inl=
ine_creds_assertions(void **state)
 {
@@ -241,7 +265,7 @@
     /*FIXME: que=
ry_user_exec() called even though nothing queued */
     /*FIXME? username =
error thrown very late in stdin handling */
     will_return(query_user_exe=
c_builtin, true);
-    expect_assert_failure(get_user_pass_cr(&up, "\nipass=
word\n", "UT", flags, NULL));
+    expect_fatal(get_user_pass_cr(&up, "\nip=
assword\n", "UT", flags, NULL));
 }
 #endif
 
@@ -299,7 +323,6 @@
 
 /* NOT=
E: expect_assert_failure does not seem to work with MSVC */
 #ifndef _MSC_V=
ER
-/* NOTE: leaks gc memory */
 static void
 test_get_user_pass_authfile_s=
tdin_assertions(void **state)
 {
@@ -312,7 +335,7 @@
     will_return(query=
_user_exec_builtin, "");
     will_return(query_user_exec_builtin, "cpasswo=
rd");
     will_return(query_user_exec_builtin, true);
-    expect_assert_f=
ailure(get_user_pass_cr(&up, "stdin", "UT", flags, NULL));
+    expect_fata=
l(get_user_pass_cr(&up, "stdin", "UT", flags, NULL));
 }
 #endif
 
@@ -501,=
7 +524,6 @@
 
 /* NOTE: expect_assert_failure does not seem to work with MS=
VC */
 #ifndef _MSC_VER
-/* NOTE: leaks gc memory */
 static void
 test_get=
_user_pass_authfile_file_assertions(void **state)
 {
@@ -512,13 +534,13 @@
=
     char authfile[PATH_MAX] =3D { 0 };
 
     openvpn_test_get_srcdir_dir(=
authfile, PATH_MAX, "input/empty=2Etxt");
-    expect_assert_failure(get_us=
er_pass_cr(&up, authfile, "UT", flags, NULL));
+    expect_fatal(get_user_p=
ass_cr(&up, authfile, "UT", flags, NULL));
 
     reset_user_pass(&up);
 
 =
    flags |=3D GET_USER_PASS_PASSWORD_ONLY;
     openvpn_test_get_srcdir_di=
r(authfile, PATH_MAX, "input/empty=2Etxt");
-    expect_assert_failure(get_=
user_pass_cr(&up, authfile, "UT", flags, NULL));
+    expect_fatal(get_user=
_pass_cr(&up, authfile, "UT", flags, NULL));
 }
 #endif /* ifndef _MSC_VER =
*/
 

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2451?us=
p=3Demail
To unsubscribe, or for help writing mail filters, visit https://g=
errit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: newpatchset=

Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Id75e60fd8=
d6d80df75726a7cd1e419308e6d2664
Gerrit-Change-Number: 2451
Gerrit-PatchSet:=
 2
Gerrit-Owner: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Review=
er: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <ope=
nvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-=
openvpn@rfc2549=2Eorg>

--iER8S8YRL74=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>R=C4=83zvan Cojocaru <strong>=
uploaded patch set #2</strong> to this change=2E</p><p><a href=3D"https://g=
errit=2Eopenvpn=2Enet/c/openvpn/+/2451?usp=3Demail">View Change</a></p><pre=
 class=3D"blocks" style=3D"font-family: monospace,monospace; white-space: p=
re-wrap;">test_user_pass: Don&#39;t rely on symbolization to ignore fatal e=
rror leaks<br><br>The gc_arena that get_user_pass_cr() leaks when M_FATAL j=
umps out of it<br>was suppressed with &quot;leak:_assertions$&quot;, which =
only matches symbolized<br>stacks=2E Without llvm-symbolizer LSan reports i=
t, unless a stale pointer<br>on the stack happens to keep it reachable=2E<b=
r><br>Wrap these calls in __lsan_disable()/__lsan_enable()=2E Keep the<br>s=
uppressions file for -fsanitize=3Dleak alone with GCC lacking<br>__has_feat=
ure=2E<br><br>Change-Id: Id75e60fd8d6d80df75726a7cd1e419308e6d2664<br>Signe=
d-off-by: Razvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt;<br>---<br>M tests/u=
nit_tests/openvpn/test_user_pass=2Ec<br>1 file changed, 29 insertions(+), 7=
 deletions(-)<br><br></pre><pre class=3D"blocks" style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2E=
net:29418/openvpn refs/changes/51/2451/2</pre><pre style=3D"font-family: mo=
nospace,monospace; white-space: pre-wrap;"><span>diff --git a/tests/unit_te=
sts/openvpn/test_user_pass=2Ec b/tests/unit_tests/openvpn/test_user_pass=2E=
c</span><br><span>index 54b3617=2E=2Efc1a8a9 100644</span><br><span>--- a/t=
ests/unit_tests/openvpn/test_user_pass=2Ec</span><br><span>+++ b/tests/unit=
_tests/openvpn/test_user_pass=2Ec</span><br><span>@@ -36,6 +36,31 @@</span>=
<br><span> </span><br><span> #include &quot;misc=2Ec&quot;</span><br><span>=
 </span><br><span style=3D"color: hsl(120, 100%, 40%);">+#ifndef __has_feat=
ure</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#define __has_fe=
ature(x) 0</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#endif</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+#if defined(__SANITIZE_ADDRESS__) || __ha=
s_feature(address_sanitizer) \</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    || __has_feature(leak_sanitizer)</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+#define HAVE_LSAN</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+#endif</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* M_F=
ATAL jumps out of get_user_pass_cr() before it frees its gc_arena,</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+ * so ignore what it allocat=
es=2E GCC without __has_feature can&#39;t detect</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+ * -fsanitize=3Dleak alone: input/leak_suppr=
=2Etxt covers that=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+#ifdef HAVE_LSAN</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+#include &lt;sanitizer/lsan_interface=2Eh&gt;</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+#define expect_fatal(call)           \</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    do                      =
         \</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {    =
                            \</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+        __lsan_disable();            \</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+        expect_assert_failure(call); \</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+        __lsan_enable();   =
          \</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    } wh=
ile (0)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#else</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+#define expect_fatal(call)=
 expect_assert_failure(call)</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+#endif</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</sp=
an><br><span> struct management *management; /* global */</span><br><span> =
</span><br><span> /* mocking */</span><br><span>@@ -228,7 +253,6 @@</span><=
br><span> </span><br><span> /* NOTE: expect_assert_failure does not seem to=
 work with MSVC */</span><br><span> #ifndef _MSC_VER</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-/* NOTE: leaks gc memory */</span><br><span=
> static void</span><br><span> test_get_user_pass_inline_creds_assertions(v=
oid **state)</span><br><span> {</span><br><span>@@ -241,7 +265,7 @@</span><=
br><span>     /*FIXME: query_user_exec() called even though nothing queued =
*/</span><br><span>     /*FIXME? username error thrown very late in stdin h=
andling */</span><br><span>     will_return(query_user_exec_builtin, true);=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    expect_assert_fai=
lure(get_user_pass_cr(&amp;up, &quot;\nipassword\n&quot;, &quot;UT&quot;, f=
lags, NULL));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    ex=
pect_fatal(get_user_pass_cr(&amp;up, &quot;\nipassword\n&quot;, &quot;UT&qu=
ot;, flags, NULL));</span><br><span> }</span><br><span> #endif</span><br><s=
pan> </span><br><span>@@ -299,7 +323,6 @@</span><br><span> </span><br><span=
> /* NOTE: expect_assert_failure does not seem to work with MSVC */</span><=
br><span> #ifndef _MSC_VER</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-/* NOTE: leaks gc memory */</span><br><span> static void</span><br><sp=
an> test_get_user_pass_authfile_stdin_assertions(void **state)</span><br><s=
pan> {</span><br><span>@@ -312,7 +335,7 @@</span><br><span>     will_return=
(query_user_exec_builtin, &quot;&quot;);</span><br><span>     will_return(q=
uery_user_exec_builtin, &quot;cpassword&quot;);</span><br><span>     will_r=
eturn(query_user_exec_builtin, true);</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-    expect_assert_failure(get_user_pass_cr(&amp;up, &quot;s=
tdin&quot;, &quot;UT&quot;, flags, NULL));</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    expect_fatal(get_user_pass_cr(&amp;up, &quot;std=
in&quot;, &quot;UT&quot;, flags, NULL));</span><br><span> }</span><br><span=
> #endif</span><br><span> </span><br><span>@@ -501,7 +524,6 @@</span><br><s=
pan> </span><br><span> /* NOTE: expect_assert_failure does not seem to work=
 with MSVC */</span><br><span> #ifndef _MSC_VER</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-/* NOTE: leaks gc memory */</span><br><span> stat=
ic void</span><br><span> test_get_user_pass_authfile_file_assertions(void *=
*state)</span><br><span> {</span><br><span>@@ -512,13 +534,13 @@</span><br>=
<span>     char authfile[PATH_MAX] =3D { 0 };</span><br><span> </span><br><=
span>     openvpn_test_get_srcdir_dir(authfile, PATH_MAX, &quot;input/empty=
=2Etxt&quot;);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    exp=
ect_assert_failure(get_user_pass_cr(&amp;up, authfile, &quot;UT&quot;, flag=
s, NULL));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    expec=
t_fatal(get_user_pass_cr(&amp;up, authfile, &quot;UT&quot;, flags, NULL));<=
/span><br><span> </span><br><span>     reset_user_pass(&amp;up);</span><br>=
<span> </span><br><span>     flags |=3D GET_USER_PASS_PASSWORD_ONLY;</span>=
<br><span>     openvpn_test_get_srcdir_dir(authfile, PATH_MAX, &quot;input/=
empty=2Etxt&quot;);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-  =
  expect_assert_failure(get_user_pass_cr(&amp;up, authfile, &quot;UT&quot;,=
 flags, NULL));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
expect_fatal(get_user_pass_cr(&amp;up, authfile, &quot;UT&quot;, flags, NUL=
L));</span><br><span> }</span><br><span> #endif /* ifndef _MSC_VER */</span=
><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/op=
envpn/+/2451?usp=3Demail">change 2451</a>=2E To unsubscribe, or for help wr=
iting mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/setting=
s?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=
=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://=
schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eop=
envpn=2Enet/c/openvpn/+/2451?usp=3Demail"/><meta itemprop=3D"name" content=
=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-Message=
Type: newpatchset </div>
<div style=3D"display:none"> Gerrit-Project: openv=
pn </div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div st=
yle=3D"display:none"> Gerrit-Change-Id: Id75e60fd8d6d80df75726a7cd1e419308e=
6d2664 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2451 </div=
>
<div style=3D"display:none"> Gerrit-PatchSet: 2 </div>
<div style=3D"disp=
lay:none"> Gerrit-Owner: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt;=
 </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne=
-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: o=
penvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div st=
yle=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc25=
49=2Eorg&gt; </div>

</body></html>
--iER8S8YRL74=--


--===============8185928758649055012==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============8185928758649055012==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============8185928758649055012==--

