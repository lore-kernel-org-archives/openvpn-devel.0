Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F715606A31D
	for <openvpn-devel@archiver.kernel.org>; Wed,  9 Dec 2026 15:11:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=W+D/Am/E;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=k7zvPuWc;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=j4MJiWj6;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=WYXRYp9g
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=F8UynG5mB/E7jA2XlAiTEJv+I77f+v8G2zco3ONTZlE=; b=W+D/Am/Evjxb1/a8BEMc328jO5
	VoFqdo1m07MjRR8jHWp13BW8hbKkWc4rbi+VCxZ6SJgDjTnI06CRD06Pcv2Icgg+9ubAfnsA7rq1i
	LuZYwY8bxAZL1asHVVfPCMC+BnnBjXKY6BJFollN9G+zrYOjNhgaEIMC7v6o63NuUEKo=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xbJKd-000000005w8-15cq;
	Wed, 09 Dec 2026 15:11:47 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xbJKb-000000005vt-0JvT
 for openvpn-devel@lists.sourceforge.net;
 Wed, 09 Dec 2026 15:11:45 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=tdbc8jH5OCdy8wKx1Erz4wjsyZcNVRMrTrnBjgUuE9k=; b=k7zvPuWczN2+VUgHe5+esCbrP2
 XZbv+qAYCY5JE9wYlIiEHPi7tUwmUnj3q/w+lPRVN7jfOSxSNFBV6cPNnT4LYGtLn26EXgyOxyoqN
 m2uCInF9TRugOix2IyIbXF9wxv3YRsP1qK3DWRnGMwEoNItJe1EfzoDhWKas+bgDazQg=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=tdbc8jH5OCdy8wKx1Erz4wjsyZcNVRMrTrnBjgUuE9k=; b=j4MJiWj6QYHmNhvmLLkk63ENh8
 hTFNiNnTQftCqRNtSS5PCk0lF54F6G0S4E7Y6y+IKffas3H9VMIplaZZjsF7JkkoSJc8Vkhgf2iJq
 uoXc8/FJp25EnersJkOFuSZJZsJb5+smjyOgK1rPbf2zSBXPUO5KiLvo9DZALNeUN38k=;
Received: from mail-wm1-f43.google.com ([209.85.128.43])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xbJKZ-000000005C4-1Gie for openvpn-devel@lists.sourceforge.net;
 Wed, 09 Dec 2026 15:11:44 +0000
Received: by mail-wm1-f43.google.com with SMTP id
 5b1f17b1804b1-4bbd2c5931bso7333425e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 09 Dec 2026 07:11:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796829097; x=1797433897; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=tdbc8jH5OCdy8wKx1Erz4wjsyZcNVRMrTrnBjgUuE9k=;
 b=WYXRYp9grVqwfRyK16pED3136d6JHdhnwSQMA67KsnX+cfGUZoeav1YB/+TkwSJ3Di
 9krLTFkDrAcunSu0FlL4QXGUUF6Y5CLQQ19mMEcAdV6Az+tiOPdYuiMfIZDjEInp3zZo
 Ud+UwJhNm+YceTb0h5MeEwT6JnhdiaQ0TJ0bVToxYaKEXVDAOlE/d33TVv9MhyVSUqKJ
 nNg2/iu2ExN+OKYwNBNAmQ/wCWiyaM7VK2cQ44XYEKKYSJ/Ns6eG/Pxd8qhkmBt4qU18
 4LNllzsaLrKqx2JRdMugtY0VZfOAVUEtNPe6SlD+qWQaLVYmT7ETtYpI/WxwdJ1EVtj0
 7Yew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796829097; x=1797433897;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=tdbc8jH5OCdy8wKx1Erz4wjsyZcNVRMrTrnBjgUuE9k=;
 b=k21DDt1RKyR9EUANu7Z5XZRijW5O6l+ARP1mXVSPGQuCpdFFAcpxC1PcCS0X8Z2GPE
 ASqQSc3mWtQsI+81CWBKwiwzfD7KQ3LMntPaf/Lh5eNy51lGBKHoU5lRBxIjDXEMEMFq
 bHjTV+bxesLdnN5DXWNDPOwzipjwFsrNPIJ/MXv/E76VFLm/kEAZlQ2FrnyF59pUVHYb
 FYroC1n5W9sNxf53/pyFgnwJROA2gfu14MspNJv4ZkZjVYxYVYX6QknXVo7VB3/jzHyE
 +j5rhZMIPz8AyGzDH9BVLZxL77urc7Kgv+tLVVqrnJVb13mSCmBUTsR0P83lgczAq6Ny
 iZsA==
X-Forwarded-Encrypted: i=1;
 AL+hErGQ7m3BEW0wwrhZt4FpijxS6hYxZksWWi8/WpFKk7DS3BKKEBxPk95lS8RmvsPShHaYHW/JCR6k87DbG6e8@lists.sourceforge.net
X-Gm-Message-State: APuU4Z9xEU0wg0fQ2kRyZ0+p3D4kCweqqq/JRwTrCewr+ISSDBCnaeUj
 cUm7z5XxDQ9+Yj6/3gbpd33cVz4oGrHKmnlhCV0rmCf67IOw/JMX06daxDydhFybsZtEByBDtIX
 WVsBWCc/tHYGEEC7GFC8+ma6LyxwAiio5cLfrFFJB84dXC2ET7yo0D1ys4tw2VihY5Qji
X-Gm-Gg: AZFdTZeeBcxfsMGd5fvvB1/W0K+FVvY0hHZzdPjWu4/UjWbob/aeuNyL/J6Qy7O4SKn
 fpabxgGI+H/y57Y4PwNsAruSLttj2fSOzaeG92RxaWWkgiWb3mi1pS9SJ1DVKvt4GSWaF89qoAB
 llmFyo+fEItNnRPeyTOmlcgvtFlGckuntOj1a2qzM8AmMMfM5I7jB/A3k0fFnYWENPAoWgwYiA9
 i8YPPVax22W7Ldvj3DbH1E0v0Yss+eGOR8Jgjt2KxqDpye6cV1EO9IGplSJSVQc7J7D+IQ12VFP
 lllqglRODkxqnoz6r5Kk3K+geUVkUJJuQW/G1M9zDP+XIvBxG8MB0t935GUq1ALUKjoriQf+AlZ
 2UTu/xLait5rp7ydan+s4kQTYKpn9n5eSKzfwl1nmEWOfd6HbIUbFDs78D9ntqWkm5sDByWus58
 LC1oXdlru3YJwAyp9Gb8imTbiw66Udrn1hr/gU/nY/HJyxmH79K7oenZLTavTdlHZQwSc1Mg2Of
 96hWMHhP1FzpTxBDu+uXnO547wKhOG6wNeK0bIAKsJ59/rs3ZL4PT1JPVg9hKomIZ0JlZC0gsUq
 AHKGfm4qMCvjg7XxCbjQW+5TGuAqooWnCO8HI6+y/XP9dFGVI9GOJy7aKaT/+55c+zU5dVCv38c
 SpfIv2EGisYknZKAavb6qsPukS7eopfO9SAKeXV+GKKAI498VjcftLpU85iNqV8Ndr138cIZIQc
 77rmafjQoepcLlkQ==
X-Received: by 2002:a05:600c:3ac9:b0:4bb:7e4e:de69 with SMTP id
 5b1f17b1804b1-4bc0ed48b7emr62121275e9.20.1796829096382; 
 Wed, 09 Dec 2026 07:11:36 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc0ed61f92sm65057605e9.0.2026.12.09.07.11.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 07:11:36 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 9 Dec 2026 15:11:35 +0000
To: Aravind O R <aravindor@gmail.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: merged
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: I5c2b3d0ff3b9a8bbbfe605b2805b9af178c84d9a
X-Gerrit-Change-Number: 2410
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2410?usp=email>
X-Gerrit-Commit: 5e09c18a613d8c2e09f44cb7a879651802687460
In-Reply-To: <gerrit.1796571151000.I5c2b3d0ff3b9a8bbbfe605b2805b9af178c84d9a@gerrit.openvpn.net>
References: <gerrit.1796571151000.I5c2b3d0ff3b9a8bbbfe605b2805b9af178c84d9a@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2NTcxMTUxMDAwLkk1YzJiM2QwZmYzYjlhOGJiYmZlNjA1YjI4MDViOWFmMTc4Yzg0ZDlhQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <3398ec8449e6751eec08eae8f6a8f8048d5a31ca-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xbJKZ-000000005C4-1Gie
Subject: [Openvpn-devel] [S] Change in openvpn[master]: configure: compile
 the hardening flag test with -c first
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
Reply-To: gert@greenie.muc.de, aravindor@gmail.com, arne-openvpn@rfc2549.org,
 razvanc@mailbox.org, openvpn-devel@lists.sourceforge.net,
 frank@lichtenheld.com
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============1053167094962375424=="
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1053167094962375424==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="4k36NQ6mWG4="; charset=UTF-8

--4k36NQ6mWG4=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has submitted this change=2E ( https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2410?usp=3Demail )

Change subject: configure: compile the hard=
ening flag test with -c first
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E

configure: compile the hardening flag test with -c first

=
Since fe4f98d8 ("configure: add compiler and linker hardening flags"),
the =
macos-15 builds on GitHub Actions fail with --enable-werror:

  clang: erro=
r: argument unused during compilation:
  '-fstack-clash-protection' [-Werro=
r,-Wunused-command-line-argument]

clang does not use -fstack-clash-protect=
ion for macOS targets and
reports it as unused=2E The configure test did no=
t see that on macOS 15:
it compiles and links the test program in one step,=
 with LIBS after the
source file (-lresolv there), and older clang versions=
 do not report
unused compile options when the last input of a link is a li=
brary=2E
clang 18 behaves that way, and so does Apple clang 17 on macos-15=
=2E
Newer clang reports the option in that case too: on macos-26 (Apple
cla=
ng 21), configure already leaves it out=2E The build compiles each
file wit=
h -c, where the option is always reported=2E

Compile the test program with=
 -c first and link it afterwards, so a
flag is only added if both steps suc=
ceed without output on stderr=2E The
program is written once with AC_LANG_C=
ONFTEST, and AC_COMPILE_IFELSE
and AC_LINK_IFELSE both use it=2E

Tested on=
 x86_64 Linux only=2E With gcc 16 and clang 23 (also with
ASan/UBSan, and w=
ith LIBS=3D-lm), configure adds the same flags as
before=2E For an arm64 ma=
cOS target, the clang 18 driver of Ubuntu 24=2E04
reports -fstack-clash-pro=
tection as unused with -c and in a link that
ends with the source file, but=
 not in a link that ends with -lresolv=2E
Not tested on macOS itself=2E

As=
sisted-by: Claude Code:claude-opus-5-5
Change-Id: I5c2b3d0ff3b9a8bbbfe605b2=
805b9af178c84d9a
Signed-off-by: Aravind O R <aravindor@gmail=2Ecom>
Acked-b=
y: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit URL: https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2410
Message-Id: <20261209125630=2E3997-1-gert=
@greenie=2Emuc=2Ede>
URL: https://www=2Email-archive=2Ecom/openvpn-devel@li=
sts=2Esourceforge=2Enet/msg42562=2Ehtml
Signed-off-by: Gert Doering <gert@g=
reenie=2Emuc=2Ede>
---
M configure=2Eac
1 file changed, 17 insertions(+), 8=
 deletions(-)




diff --git a/configure=2Eac b/configure=2Eac
index 2a9efc=
3=2E=2E803498d 100644
--- a/configure=2Eac
+++ b/configure=2Eac
@@ -1293,12=
 +1293,17 @@
 # fortified libc functions still compiles and links with -Wer=
ror, as in
 # ACL_CHECK_ADD_COMPILE_FLAGS, and without any output on stderr=
: with
 # ac_c_werror_flag set (as AC_LANG_WERROR does, but only for this t=
est),
-# AC_LINK_IFELSE fails on such output=2E That catches linker warning=
s, which
-# -Werror does not turn into errors (GNU ld and lld only warn abo=
ut an
-# unknown -z option)=2E If the user's flags alone make the program w=
arn,
-# nothing is added=2E The accepted flags go in front of CFLAGS and LD=
FLAGS,
-# so a choice made there by the user (e=2Eg=2E -fno-stack-protector=
 or
-# -Wl,-z,lazy) takes precedence=2E
+# AC_COMPILE_IFELSE and AC_LINK_IF=
ELSE fail on such output=2E That catches
+# linker warnings, which -Werror =
does not turn into errors (GNU ld and lld
+# only warn about an unknown -z =
option)=2E The program is compiled with -c
+# first, like the sources: when=
 older clang versions (e=2Eg=2E clang 18, or
+# Apple clang 17 on macOS 15)=
 compile and link in one step and the last
+# input is a library, like -lre=
solv from LIBS, they do not report an
+# option the target does not use, su=
ch as -fstack-clash-protection on
+# macOS=2E If the user's flags alone mak=
e the program warn, nothing is
+# added=2E The accepted flags go in front o=
f CFLAGS and LDFLAGS, so a choice
+# made there by the user (e=2Eg=2E -fno-=
stack-protector or -Wl,-z,lazy) takes
+# precedence=2E
 AC_DEFUN([ACL_CHECK=
_ADD_HARDENING_FLAG], [
     AC_MSG_CHECKING([whether to add $2])
     old_=
hardening_flags=3D"$hardening_$1"
@@ -1309,7 +1314,8 @@
     CFLAGS=3D"-Wer=
ror $hardening_cflags $CFLAGS"
     LDFLAGS=3D"$hardening_ldflags $LDFLAGS"=

     ac_c_werror_flag=3D"yes"
-    AC_LINK_IFELSE([AC_LANG_SOURCE([[$3
+  =
  hardening_ok=3D"no"
+    AC_LANG_CONFTEST([AC_LANG_SOURCE([[$3
 #include =
<stdio=2Eh>
 #include <string=2Eh>
 int main(int argc, char **argv)
@@ -131=
8,7 +1324,10 @@
     snprintf(buf, sizeof(buf), "%s", argv[0]);
     memcpy=
(buf, argv[0], (size_t)argc);
     return buf[0];
-}]])], [hardening_ok=3D"=
yes"], [hardening_ok=3D"no"; hardening_$1=3D"$old_hardening_flags"])
+}]])]=
)
+    AC_COMPILE_IFELSE([], [AC_LINK_IFELSE([], [hardening_ok=3D"yes"])])
=
+    rm -f conftest=2E$ac_ext
+    test "${hardening_ok}" =3D "yes" || hard=
ening_$1=3D"$old_hardening_flags"
     AC_MSG_RESULT([$hardening_ok])
     =
CFLAGS=3D"$old_cflags"
     LDFLAGS=3D"$old_ldflags"

-- 
To view, visit ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2410?usp=3Demail
To unsubscribe, o=
r for help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/setti=
ngs?usp=3Demail

Gerrit-MessageType: merged
Gerrit-Project: openvpn
Gerrit-=
Branch: master
Gerrit-Change-Id: I5c2b3d0ff3b9a8bbbfe605b2805b9af178c84d9a
=
Gerrit-Change-Number: 2410
Gerrit-PatchSet: 3
Gerrit-Owner: Aravind O R <ar=
avindor@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2E=
org>
Gerrit-Reviewer: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Re=
viewer: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit-Reviewer: R=C4=83zvan=
 Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Reviewer: openvpn-devel <openvpn-d=
evel@lists=2Esourceforge=2Enet>

--4k36NQ6mWG4=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>submitted</strong> this change=2E</p><p><a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2410?usp=3Demail">View Change</a></p><div style=3D"w=
hite-space:pre-wrap"></div><pre class=3D"blocks" style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;">configure: compile the hardening f=
lag test with -c first<br><br>Since fe4f98d8 (&quot;configure: add compiler=
 and linker hardening flags&quot;),<br>the macos-15 builds on GitHub Action=
s fail with --enable-werror:<br><br>  clang: error: argument unused during =
compilation:<br>  &#39;-fstack-clash-protection&#39; [-Werror,-Wunused-comm=
and-line-argument]<br><br>clang does not use -fstack-clash-protection for m=
acOS targets and<br>reports it as unused=2E The configure test did not see =
that on macOS 15:<br>it compiles and links the test program in one step, wi=
th LIBS after the<br>source file (-lresolv there), and older clang versions=
 do not report<br>unused compile options when the last input of a link is a=
 library=2E<br>clang 18 behaves that way, and so does Apple clang 17 on mac=
os-15=2E<br>Newer clang reports the option in that case too: on macos-26 (A=
pple<br>clang 21), configure already leaves it out=2E The build compiles ea=
ch<br>file with -c, where the option is always reported=2E<br><br>Compile t=
he test program with -c first and link it afterwards, so a<br>flag is only =
added if both steps succeed without output on stderr=2E The<br>program is w=
ritten once with AC_LANG_CONFTEST, and AC_COMPILE_IFELSE<br>and AC_LINK_IFE=
LSE both use it=2E<br><br>Tested on x86_64 Linux only=2E With gcc 16 and cl=
ang 23 (also with<br>ASan/UBSan, and with LIBS=3D-lm), configure adds the s=
ame flags as<br>before=2E For an arm64 macOS target, the clang 18 driver of=
 Ubuntu 24=2E04<br>reports -fstack-clash-protection as unused with -c and i=
n a link that<br>ends with the source file, but not in a link that ends wit=
h -lresolv=2E<br>Not tested on macOS itself=2E<br><br>Assisted-by: Claude C=
ode:claude-opus-5-5<br>Change-Id: I5c2b3d0ff3b9a8bbbfe605b2805b9af178c84d9a=
<br>Signed-off-by: Aravind O R &lt;aravindor@gmail=2Ecom&gt;<br>Acked-by: F=
rank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt;<br>Gerrit URL: https://ger=
rit=2Eopenvpn=2Enet/c/openvpn/+/2410<br>Message-Id: &lt;20261209125630=2E39=
97-1-gert@greenie=2Emuc=2Ede&gt;<br>URL: https://www=2Email-archive=2Ecom/o=
penvpn-devel@lists=2Esourceforge=2Enet/msg42562=2Ehtml<br>Signed-off-by: Ge=
rt Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>---<br>M configure=2Eac<br>1 =
file changed, 17 insertions(+), 8 deletions(-)<br><br></pre>
<pre style=3D"=
font-family: monospace,monospace; white-space: pre-wrap;"><span>diff --git =
a/configure=2Eac b/configure=2Eac</span><br><span>index 2a9efc3=2E=2E803498=
d 100644</span><br><span>--- a/configure=2Eac</span><br><span>+++ b/configu=
re=2Eac</span><br><span>@@ -1293,12 +1293,17 @@</span><br><span> # fortifie=
d libc functions still compiles and links with -Werror, as in</span><br><sp=
an> # ACL_CHECK_ADD_COMPILE_FLAGS, and without any output on stderr: with</=
span><br><span> # ac_c_werror_flag set (as AC_LANG_WERROR does, but only fo=
r this test),</span><br><span style=3D"color: hsl(0, 100%, 40%);">-# AC_LIN=
K_IFELSE fails on such output=2E That catches linker warnings, which</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-# -Werror does not turn into=
 errors (GNU ld and lld only warn about an</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-# unknown -z option)=2E If the user&#39;s flags alone =
make the program warn,</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-# nothing is added=2E The accepted flags go in front of CFLAGS and LDFLAGS=
,</span><br><span style=3D"color: hsl(0, 100%, 40%);">-# so a choice made t=
here by the user (e=2Eg=2E -fno-stack-protector or</span><br><span style=3D=
"color: hsl(0, 100%, 40%);">-# -Wl,-z,lazy) takes precedence=2E</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+# AC_COMPILE_IFELSE and AC_LINK=
_IFELSE fail on such output=2E That catches</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+# linker warnings, which -Werror does not turn into=
 errors (GNU ld and lld</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+# only warn about an unknown -z option)=2E The program is compiled with=
 -c</span><br><span style=3D"color: hsl(120, 100%, 40%);">+# first, like th=
e sources: when older clang versions (e=2Eg=2E clang 18, or</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+# Apple clang 17 on macOS 15) compi=
le and link in one step and the last</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+# input is a library, like -lresolv from LIBS, they do not=
 report an</span><br><span style=3D"color: hsl(120, 100%, 40%);">+# option =
the target does not use, such as -fstack-clash-protection on</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+# macOS=2E If the user&#39;s flags=
 alone make the program warn, nothing is</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+# added=2E The accepted flags go in front of CFLAGS an=
d LDFLAGS, so a choice</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+# made there by the user (e=2Eg=2E -fno-stack-protector or -Wl,-z,lazy) =
takes</span><br><span style=3D"color: hsl(120, 100%, 40%);">+# precedence=
=2E</span><br><span> AC_DEFUN([ACL_CHECK_ADD_HARDENING_FLAG], [</span><br><=
span>     AC_MSG_CHECKING([whether to add $2])</span><br><span>     old_har=
dening_flags=3D&quot;$hardening_$1&quot;</span><br><span>@@ -1309,7 +1314,8=
 @@</span><br><span>     CFLAGS=3D&quot;-Werror $hardening_cflags $CFLAGS&q=
uot;</span><br><span>     LDFLAGS=3D&quot;$hardening_ldflags $LDFLAGS&quot;=
</span><br><span>     ac_c_werror_flag=3D&quot;yes&quot;</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-    AC_LINK_IFELSE([AC_LANG_SOURCE([[$3<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    hardening_ok=3D&=
quot;no&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    AC=
_LANG_CONFTEST([AC_LANG_SOURCE([[$3</span><br><span> #include &lt;stdio=2Eh=
&gt;</span><br><span> #include &lt;string=2Eh&gt;</span><br><span> int main=
(int argc, char **argv)</span><br><span>@@ -1318,7 +1324,10 @@</span><br><s=
pan>     snprintf(buf, sizeof(buf), &quot;%s&quot;, argv[0]);</span><br><sp=
an>     memcpy(buf, argv[0], (size_t)argc);</span><br><span>     return buf=
[0];</span><br><span style=3D"color: hsl(0, 100%, 40%);">-}]])], [hardening=
_ok=3D&quot;yes&quot;], [hardening_ok=3D&quot;no&quot;; hardening_$1=3D&quo=
t;$old_hardening_flags&quot;])</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+}]])])</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  AC_COMPILE_IFELSE([], [AC_LINK_IFELSE([], [hardening_ok=3D&quot;yes&quot;=
])])</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    rm -f conft=
est=2E$ac_ext</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    te=
st &quot;${hardening_ok}&quot; =3D &quot;yes&quot; || hardening_$1=3D&quot;=
$old_hardening_flags&quot;</span><br><span>     AC_MSG_RESULT([$hardening_o=
k])</span><br><span>     CFLAGS=3D&quot;$old_cflags&quot;</span><br><span> =
    LDFLAGS=3D&quot;$old_ldflags&quot;</span><br></pre><p>To view, visit <a=
 href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2410?usp=3Demail">chang=
e 2410</a>=2E To unsubscribe, or for help writing mail filters, visit <a hr=
ef=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E<=
/p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemsc=
ope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link i=
temprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2410?usp=
=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<=
div style=3D"display:none"> Gerrit-MessageType: merged </div>
<div style=3D=
"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:none">=
 Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id=
: I5c2b3d0ff3b9a8bbbfe605b2805b9af178c84d9a </div>
<div style=3D"display:no=
ne"> Gerrit-Change-Number: 2410 </div>
<div style=3D"display:none"> Gerrit-=
PatchSet: 3 </div>
<div style=3D"display:none"> Gerrit-Owner: Aravind O R &=
lt;aravindor@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Rev=
iewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D=
"display:none"> Gerrit-Reviewer: Frank Lichtenheld &lt;frank@lichtenheld=2E=
com&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Gert Doering &=
lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"> Gerrit-R=
eviewer: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div sty=
le=3D"display:none"> Gerrit-Reviewer: openvpn-devel &lt;openvpn-devel@lists=
=2Esourceforge=2Enet&gt; </div>

</body></html>
--4k36NQ6mWG4=--


--===============1053167094962375424==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============1053167094962375424==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============1053167094962375424==--

