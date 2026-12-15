Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7332F606A338
	for <openvpn-devel@archiver.kernel.org>; Tue, 15 Dec 2026 20:35:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=HgkfC8hv;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=PW7zxlkc;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=ddT+aoB5;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=LnEhlDoa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=11qvnhLIUzQPBSaUTfxTX4rlgzq0+0+F9BeG1rcLWEE=; b=HgkfC8hvqXjPS83Ut+iYaZ8O7G
	HJOfgxceHMhO4OXDW+/gHzfDW2DE5qz94STzPambZb6GoJYgTMxrxWESrMzUcUl2EnTQnIY7eQaBt
	9BE+wKPAufzv4UOt+C3hy4DzoFdMgxk7CuNcieHp5Bwz2ftimjNziF7otlM1WiO8WLVo=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xdZEv-000000003ld-0chH;
	Tue, 15 Dec 2026 20:35:13 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xdZEt-000000003lW-2VH3
 for openvpn-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 20:35:11 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=MaTeiQQaOsl0UqIlUOe3fOZ+E9RuuOfENwHmeFe/4P4=; b=PW7zxlkcnyf6bavaW+8eY4ZFuE
 4QSF5PJLB9NhRVSHObgcY0rYYkd5g4uxdfD1p6TUQxnrUJ0um1TrXLYnNz6vDnl0StynLHAoJ+l1P
 MQm31xVEtTZXXsG3Io5vcdCpdw3yyaZiH6uOOSZ4CuarRh6RyStk5M4BXflt3MfYpkAs=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=MaTeiQQaOsl0UqIlUOe3fOZ+E9RuuOfENwHmeFe/4P4=; b=ddT+aoB5Z7PmalspZAaqiPWaDm
 B9Z1dx8WLrL26zyvJi2vr+4kUfUJXPYwDTHwKlWe16rNiKCpzDS+/kUJ3+hsqhBfdfzSISL5v2aM6
 Z1ocpUlLuU5XhjJ3/fxwMl50MOd+zq6jJjqsKDJsdyV6D9IEiraPoXyZeTkpAvqqUABQ=;
Received: from mail-wr1-f53.google.com ([209.85.221.53])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xdZEp-000000006Xq-3apg for openvpn-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 20:35:11 +0000
Received: by mail-wr1-f53.google.com with SMTP id
 ffacd0b85a97d-4a68190a2a7so1011400f8f.1
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 15 Dec 2026 12:35:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797366901; x=1797971701; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=MaTeiQQaOsl0UqIlUOe3fOZ+E9RuuOfENwHmeFe/4P4=;
 b=LnEhlDoan5ZiZLUssP5RvJouyoC4RJXzHqas3mdlPHr6njiKT/uK5tX5fbvpwwGcuq
 5drNSJZOakl8k7+tJxA05DCkrI6SzyZwZKEvyEt4W6TU8sdfSIompfA2C/huS6SWEIEk
 HMUHZdiXsVzr6klzNdE+ArodCrxuWjH+n8pPS35b0b5Wa7ZRJaMKQ7CoKLgx1vV0l29D
 4GYvf46V5dQ1YA0aozl2ODSgQVQjjfzCK2tr8J5QGY6N5Du4DQDOhhe0N3/J73cxr/ou
 TbEdBsfryQ+aJriEP9822dDVhPIgViUiTx5NaI2Bxp0RLyHQK8bzzFcIi97v1XUYO+Ff
 /ZlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797366901; x=1797971701;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=MaTeiQQaOsl0UqIlUOe3fOZ+E9RuuOfENwHmeFe/4P4=;
 b=IHKBzIESKw2BEoUd7sLPIcNZKgRPmyEz9ODes0dIERJHyqd0Xb/bH2se69m81QJ7y9
 XStj5OCEcsYfW37z19RM6g54fNtP7qACqMAwGxV/kx79OeorWEPIaExiUQK/AI2GJYB0
 FQJV6NqUjkWg1DF6A31B9Bj+Dh5+t+uSQnx6DuyVPMZtyiengxX/ygGlIikVPBwbkFrm
 qAoouBVdgtJ7nf1CsHcEpmwQK+FYKhOWxZVGbPgWGdNG5VwIGnWYbIwqTYRWliYXK5oZ
 FEk5tbiFWw+zbX9B7YYrXZbQ5QWj3yt+QKXA2C/bP/luSlq3V/AgxppWMwLI01LcOHQR
 5diQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFRXFHbJO24mZZPb7KL58F00150fwi/49MEzlHpcdEgo0KWy30XRRXqcDXNe5Ut7jewpOJiXxJ13q/ZB1pH@lists.sourceforge.net
X-Gm-Message-State: AB4q+uHFJcaT763EP5nbjUiCVWCyX3HQG2FgF5lTvUsMiFIvxmjzRnNx
 gefDN6MWxy5yVehkRXpGwD2cVjAksi6ouOHlqe8dHrEFnf30mAOO3sM7abkt98ywVATPBIoVplj
 5bMThcwZipznoFfAtE8a4N1D6g4jf4mrPsPoLIJNQCLHWjc7Z/y3LVLb9Dm4+ppboTqYh
X-Gm-Gg: AZFdTZeqPyO+icT3MRLCThzelmy9J/unI9s1HbWnUK/6G3eRnNpuz6MPNhN2KLZIopZ
 6xHuOIWDCxNJWvjrkCgYkoMGM2NCrgPwJyn+xfR6GypH5A30hz3c2qg8ft/bS9m4GUn4WbKcibp
 0xAcTC5MMPyAWwq1SjI2C5W6v8TvcZE9Kwd1I0QgyCm3svmMlx6pFGlT/5UYQErN+RzH4oqyGpN
 yN83jPTPGKVUECOzn+++7tibELaQnOzdViEL17kgikmSGPVacIAAEAgL+xjl1m+dhcxKHA6jWiG
 v3zIRovoYWobx2EIA7vCWHIaXSYLaVFV2TwNFSBdrorEOjuHRzCpkClnBo90Q3qxawJq/p8LvCb
 i5WKTmBmIIKc2NPD7OnFsLoLxU+iTHRoDRR6ATR0s6raVBjtCEA0v5Jb6WsmDCWz6UovNad3lge
 wBqsz4I1Pub83YzD/zxdVUa/unSIuqCn5p++hXu5LJiEUTbRtkDE40/S1US07I0/Ap6ZJTRcE+7
 DksVDrPNk2Y2lGanTHsPkj5RL5SlCiUs0dAd8I4cDbCJ74utMnHvaI7w0U+YLNzZ7s1r+rueN3U
 E0KqzB7Q6owfD667L0BrqRKqerFqt+cJYXSe4njbNi7X1ctTYvwtIohLvSpDRRqJzUeTXDc3HBr
 VLgSXLpbLMNaCVQEhACq6adg7z3x730d7zXp4Sr3AVWyQWo4YFB6/8iqV5SKvEN7jHP9EjoUB8v
 4vo2V9rguKcFp+YyVUGAWlcl3KUvlSORMKRCguCA==
X-Received: by 2002:a5d:59c5:0:b0:4ce:2986:5442 with SMTP id
 ffacd0b85a97d-4ea7ecd232bmr47112f8f.16.1797366900774; 
 Tue, 15 Dec 2026 12:35:00 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5c327ac1sm778392f8f.36.2026.12.15.12.35.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 12:35:00 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 15 Dec 2026 20:35:00 +0000
To: Aravind O R <aravindor@gmail.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: merged
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: Ibd7347fbff1c491a78a4c7c78b57b47095e484f3
X-Gerrit-Change-Number: 2426
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2426?usp=email>
X-Gerrit-Commit: cb784691fff4309b024e63098da22202d2c04a11
In-Reply-To: <gerrit.1797242933000.Ibd7347fbff1c491a78a4c7c78b57b47095e484f3@gerrit.openvpn.net>
References: <gerrit.1797242933000.Ibd7347fbff1c491a78a4c7c78b57b47095e484f3@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3MjQyOTMzMDAwLkliZDczNDdmYmZmMWM0OTFhNzhhNGM3Yzc4YjU3YjQ3MDk1ZTQ4NGYzQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <ecd3e84541ec67dbe5ec65c908fe3f349df93ce1-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xdZEp-000000006Xq-3apg
Subject: [Openvpn-devel] [M] Change in openvpn[master]: CMake: add compiler
 and linker hardening flags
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
 openvpn-devel@lists.sourceforge.net, frank@lichtenheld.com
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============0235492495115680036=="
X-Spam-Status: No, score=-14.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,
	SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============0235492495115680036==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="h4fGBDYuces="; charset=UTF-8

--h4fGBDYuces=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has submitted this change=2E ( https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2426?usp=3Demail )

Change subject: CMake: add compiler and lin=
ker hardening flags
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E

CMake: add compiler and linker hardening flags

Add the hardening f=
lags that configure adds since commit fe4f98d8
("configure: add compiler an=
d linker hardening flags") to the CMake
build, so that CMake builds for Lin=
ux, the other Unix systems and
Android get the flags that configure adds, w=
here the toolchain accepts
them (_FORTIFY_SOURCE in Release only, see below=
):

  -D_FORTIFY_SOURCE=3D3 (or 2), in the Release configuration only
  -fs=
tack-protector-strong
  -fstack-clash-protection
  -fcf-protection=3Dfull (=
x86) or -mbranch-protection=3Dstandard (arm64)
  -Wl,-z,relro -Wl,-z,now
  =
-Wl,-z,noexecstack

-DENABLE_HARDENING=3DOFF leaves them out, like --disabl=
e-hardening=2E
The checks are in contrib/cmake/hardening=2Ecmake, which CMa=
keLists=2Etxt
includes=2E

The checks are the ones from configure: a flag i=
s used if a small
program with a stack buffer and fortified libc calls comp=
iles and
links with -Werror and with no "warning:" in the output=2E That ca=
tches
the GNU ld and lld warnings about an unknown -z option=2E configure
r=
ejects any output on stderr; here FAIL_REGEX rejects any "warning:",
in the=
 C locale (as check_linker_flag() does) because GNU ld
translates its warni=
ngs=2E check_linker_flag() itself is not used: it
needs CMake 3=2E18, and i=
t accepts -Wl,-z,bogus with GNU ld 2=2E47 and
lld, as it only looks for the=
 flag as written followed by "ignored"=2E
The -fcf-protection and -mbranch-=
protection rules (left to the user
if CC or the C flags already set them, x=
86 and arm64 only) are the
same=2E As in configure, the checks run on every=
 configure, because
their result depends on the flags=2E try_compile() comp=
iles with -c
before linking, so the clang behaviour fixed for configure in =
5e09c18a
does not come up here=2E

The accepted flags go in front of CMAKE_=
C_FLAGS, CMAKE_C_FLAGS_RELEASE
(for _FORTIFY_SOURCE) and CMAKE_*_LINKER_FLA=
GS, so options set there by
the user take precedence=2E A _FORTIFY_SOURCE s=
etting in CMAKE_C_FLAGS
comes before the Release flags in the build, so the=
 check sees it
first: with -U_FORTIFY_SOURCE or another level the flag is l=
eft out,
and with the same level it only repeats the define=2E

_FORTIFY_SO=
URCE goes into CMAKE_C_FLAGS_RELEASE only, and all checks
use the Release f=
lags: glibc warns about _FORTIFY_SOURCE without
optimization (Debug, or no =
build type), and the ASAN configuration
must not have it=2E RelWithDebInfo =
and MinSizeRel do not get it, because
the checks do not see their flags: an=
 -O0 there would break a
USE_WERROR build=2E In configure it depends on the=
 optimization in
CFLAGS instead=2E The Android NDK adds -D_FORTIFY_SOURCE=
=3D2 itself=2E

Windows builds do not change=2E MSVC has its own flags=2E M=
inGW is left
alone as in configure: there -fstack-protector-strong links, b=
ut the
executable then imports libssp-0=2Edll (gcc 13 and mingw-w64 11 on
U=
buntu 24=2E04), and the PE linker has no -z options=2E

Tested on Manjaro (=
Arch based; gcc 16, clang 23, GNU ld and lld,
cmake 4=2E4), Ninja Multi-Con=
fig and single-config Ninja:
- the Release, Debug and ASAN builds with USE_=
WERROR have no new
  warnings (the gcc ASAN build fails on master too: -Wsi=
gn-conversion
  in proto=2Ec and ssl_verify_openssl=2Ec)
- ctest passes
- t=
he Release binary has GNU_RELRO, BIND_NOW, a non-executable stack,
  a stac=
k protector and fortified calls
- -U_FORTIFY_SOURCE, -O0 in the Release fla=
gs and -fsanitize=3Daddress
  drop _FORTIFY_SOURCE, also when changed in an=
 existing build
  directory
- -fno-stack-protector, -Wl,-z,lazy and -fcf-pr=
otection=3Dbranch from
  the user take precedence
- a -z option that the li=
nker only warns about is rejected, with GNU
  ld (also in a German locale) =
and with lld

Compared with master, with gcc and clang, Release and Debug, =
there are
no new warnings and ctest passes on:
- Ubuntu 24=2E04 (cmake 3=2E=
28) and Debian 12 (cmake 3=2E25), with
  USE_WERROR
- Alpine 3=2E22 (musl),=
 without USE_WERROR, because master does not
  build there with it

Also te=
sted:
- cmake 3=2E14=2E7 on Ubuntu 24=2E04, with BUILD_TESTING=3DOFF becaus=
e the
  unit tests use cmake_path()
- Android arm64-v8a with NDK 28=2E2, us=
ing the command from the
  "android" GitHub job: no warnings, as on master,=
 for the default
  build type (RelWithDebInfo, which keeps the NDK's own
  =
-D_FORTIFY_SOURCE=3D2) and for Release

Not tested: macOS, the BSDs, and Mi=
nGW (no change there)=2E

Assisted-by: Claude Code:claude-opus-5-5
Change-I=
d: Ibd7347fbff1c491a78a4c7c78b57b47095e484f3
Signed-off-by: Aravind O R <ar=
avindor@gmail=2Ecom>
Acked-by: Frank Lichtenheld <frank@lichtenheld=2Ecom>
=
Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2426
Message-Id: <20=
261215170143=2E21510-1-gert@greenie=2Emuc=2Ede>
URL: https://www=2Email-arc=
hive=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/msg42716=2Ehtml
Signed-o=
ff-by: Gert Doering <gert@greenie=2Emuc=2Ede>
---
M CMakeLists=2Etxt
A cont=
rib/cmake/hardening=2Ecmake
2 files changed, 150 insertions(+), 0 deletions=
(-)




diff --git a/CMakeLists=2Etxt b/CMakeLists=2Etxt
index d9a0369=2E=
=2Eb655d9a 100644
--- a/CMakeLists=2Etxt
+++ b/CMakeLists=2Etxt
@@ -40,6 +4=
0,7 @@
 option(ENABLE_LZO "BUILD with lzo" ON)
 option(ENABLE_PKCS11 "BUILD=
 with pkcs11-helper" ON)
 option(USE_WERROR "Treat compiler warnings as err=
ors (-Werror)" ON)
+option(ENABLE_HARDENING "Add compiler and linker harden=
ing flags (except on Windows)" ON)
 option(FAKE_ANDROID "Target Android but=
 do not use actual cross compile/Android cmake to build for simple compile =
checks on Linux")
 option(ENABLE_DEBUG "Enable building with debug" OFF)
 
=
@@ -131,6 +132,13 @@
     endif ()
 endif ()
 
+# Hardening flags for GCC a=
nd Clang, see contrib/cmake/hardening=2Ecmake=2E
+# MSVC has its own above=
=2E MinGW is left alone as in configure: there
+# -fstack-protector-strong =
can make the executables depend on libssp-0=2Edll=2E
+if (ENABLE_HARDENING =
AND NOT WIN32)
+    include(${CMAKE_CURRENT_SOURCE_DIR}/contrib/cmake/harde=
ning=2Ecmake)
+endif ()
+
 find_package(Python3 REQUIRED COMPONENTS Interpr=
eter)
 execute_process(
     COMMAND ${Python3_EXECUTABLE} ${CMAKE_CURRENT_=
SOURCE_DIR}/contrib/cmake/parse-version=2Em4=2Epy ${CMAKE_CURRENT_SOURCE_DI=
R}/version=2Em4
diff --git a/contrib/cmake/hardening=2Ecmake b/contrib/cmak=
e/hardening=2Ecmake
new file mode 100644
index 0000000=2E=2E3587bed
--- /de=
v/null
+++ b/contrib/cmake/hardening=2Ecmake
@@ -0,0 +1,142 @@
+#
+#  OpenV=
PN -- An application to securely tunnel IP networks
+#             over a s=
ingle UDP port, with support for SSL/TLS-based
+#             session authe=
ntication and key exchange,
+#             packet encryption, packet authen=
tication, and
+#             packet compression=2E
+#
+#  Copyright (C) 202=
6 OpenVPN Inc <sales@openvpn=2Enet>
+#  Copyright (C) 2026 Aravind O R <ara=
vindor@gmail=2Ecom>
+#
+#  This program is free software; you can redistrib=
ute it and/or modify
+#  it under the terms of the GNU General Public Licen=
se version 2
+#  as published by the Free Software Foundation=2E
+#
+#  Thi=
s program is distributed in the hope that it will be useful,
+#  but WITHOU=
T ANY WARRANTY; without even the implied warranty of
+#  MERCHANTABILITY or=
 FITNESS FOR A PARTICULAR PURPOSE=2E  See the
+#  GNU General Public Licens=
e for more details=2E
+#
+#  You should have received a copy of the GNU Gen=
eral Public License along
+#  with this program; if not, see <https://www=
=2Egnu=2Eorg/licenses/>=2E
+#
+
+include(CheckCSourceCompiles)
+
+# Hardeni=
ng flags for GCC and Clang: the same flags and checks as in
+# configure=2E=
ac, see the comment there for why each flag is used or left
+# out=2E CMake=
Lists=2Etxt includes this when ENABLE_HARDENING is ON, except
+# on Windows=
=2E
+#
+# A flag is only used if a small program with a stack buffer and ca=
lls to
+# fortified libc functions still compiles and links with -Werror an=
d
+# without "warning:" in the output, which also catches linker warnings
+=
# (GNU ld and lld only warn about an unknown -z option)=2E The checks run o=
n
+# every configure, as the result depends on the flags=2E The accepted fl=
ags
+# go in front of CMAKE_C_FLAGS and CMAKE_*_LINKER_FLAGS, so a choice m=
ade
+# there by the user (e=2Eg=2E -fno-stack-protector or -Wl,-z,lazy) tak=
es
+# precedence; add_compile_options() and add_link_options() would come
+=
# after it=2E _FORTIFY_SOURCE needs optimization and can hide an overflow
+=
# from ASan, so it is only added to the Release flags, and all flags are
+#=
 checked with those=2E
+function(check_hardening_flag kind flag prologue)
+=
    string(MAKE_C_IDENTIFIER "HARDENING${flag}" result)
+    unset(${result=
} CACHE)
+    set(CMAKE_TRY_COMPILE_CONFIGURATION Release)
+    set(CMAKE_T=
RY_COMPILE_TARGET_TYPE EXECUTABLE)
+    set(c_flags "${HARDENING_FORTIFY_FL=
AG} ${HARDENING_C_FLAGS}")
+    set(linker_flags "${HARDENING_LINKER_FLAGS}=
")
+    if (kind STREQUAL "ldflags")
+        string(APPEND linker_flags " =
${flag}")
+    else ()
+        string(APPEND c_flags " ${flag}")
+    endi=
f ()
+    set(CMAKE_C_FLAGS "-Werror ${c_flags} ${CMAKE_C_FLAGS}")
+    set=
(CMAKE_EXE_LINKER_FLAGS "${linker_flags} ${CMAKE_EXE_LINKER_FLAGS}")
+    #=
 The warnings are translated, so check in the C locale like
+    # check_li=
nker_flag() does=2E
+    foreach (var LC_ALL LC_MESSAGES LANG)
+        set=
(saved_${var} "$ENV{${var}}")
+        set(ENV{${var}} C)
+    endforeach (=
)
+    check_c_source_compiles("${prologue}
+#include <stdio=2Eh>
+#include=
 <string=2Eh>
+int main(int argc, char **argv)
+{
+    char buf[16];
+    s=
nprintf(buf, sizeof(buf), \"%s\", argv[0]);
+    memcpy(buf, argv[0], (size=
_t)argc);
+    return buf[0];
+}" ${result} FAIL_REGEX "warning:")
+    for=
each (var LC_ALL LC_MESSAGES LANG)
+        set(ENV{${var}} "${saved_${var}=
}")
+    endforeach ()
+    if (${result})
+        if (kind STREQUAL "fort=
ify")
+            set(HARDENING_FORTIFY_FLAG "${flag}" PARENT_SCOPE)
+    =
    elseif (kind STREQUAL "ldflags")
+            set(HARDENING_LINKER_FLAG=
S "${HARDENING_LINKER_FLAGS} ${flag}" PARENT_SCOPE)
+        else ()
+     =
       set(HARDENING_C_FLAGS "${HARDENING_C_FLAGS} ${flag}" PARENT_SCOPE)
+=
        endif ()
+    endif ()
+endfunction()
+
+set(HARDENING_C_FLAGS "")
=
+set(HARDENING_FORTIFY_FLAG "")
+set(HARDENING_LINKER_FLAGS "")
+# Level 3 =
needs GCC 12 or clang 9, so fall back to 2=2E Not added when
+# the flags a=
lready set another level or -U_FORTIFY_SOURCE, or for ASan=2E
+foreach (lev=
el 3 2)
+    check_hardening_flag(fortify -D_FORTIFY_SOURCE=3D${level} "
+#=
if !defined(_FORTIFY_SOURCE) || _FORTIFY_SOURCE !=3D ${level}
+#error _FORT=
IFY_SOURCE is set elsewhere
+#endif
+#if defined(__SANITIZE_ADDRESS__)
+#er=
ror ASan build
+#elif defined(__has_feature)
+#if __has_feature(address_san=
itizer)
+#error ASan build
+#endif
+#endif")
+    if (HARDENING_FORTIFY_FLA=
G)
+        break ()
+    endif ()
+endforeach ()
+check_hardening_flag(cfl=
ags -fstack-protector-strong "")
+check_hardening_flag(cflags -fstack-clash=
-protection "")
+# As in configure: left to the user if CC or the C flags a=
lready set
+# them, and each only tried on x86 or arm64=2E
+set(user_c_flag=
s "${CMAKE_C_COMPILER_ARG1} ${CMAKE_C_FLAGS}")
+foreach (config ${CMAKE_CON=
FIGURATION_TYPES} ${CMAKE_BUILD_TYPE})
+    string(TOUPPER "${config}" conf=
ig)
+    string(APPEND user_c_flags " ${CMAKE_C_FLAGS_${config}}")
+endfore=
ach ()
+if (user_c_flags MATCHES "-fcf-protection")
+    message(STATUS "No=
t adding -fcf-protection=3Dfull, set by the user")
+else ()
+    check_hard=
ening_flag(cflags -fcf-protection=3Dfull "
+#if !defined(__x86_64__) && !de=
fined(__i386__)
+#error not x86
+#endif")
+endif ()
+if (user_c_flags MATCH=
ES "-mbranch-protection")
+    message(STATUS "Not adding -mbranch-protecti=
on=3Dstandard, set by the user")
+else ()
+    check_hardening_flag(cflags =
-mbranch-protection=3Dstandard "
+#if !defined(__aarch64__)
+#error not arm=
64
+#endif")
+endif ()
+check_hardening_flag(ldflags -Wl,-z,relro "")
+chec=
k_hardening_flag(ldflags -Wl,-z,now "")
+check_hardening_flag(ldflags -Wl,-=
z,noexecstack "")
+string(STRIP "${HARDENING_C_FLAGS}" HARDENING_C_FLAGS)
+=
string(STRIP "${HARDENING_LINKER_FLAGS}" HARDENING_LINKER_FLAGS)
+message(S=
TATUS "Hardening flags: ${HARDENING_C_FLAGS}; Release configuration only: $=
{HARDENING_FORTIFY_FLAG}; linker: ${HARDENING_LINKER_FLAGS}")
+set(CMAKE_C_=
FLAGS "${HARDENING_C_FLAGS} ${CMAKE_C_FLAGS}")
+set(CMAKE_C_FLAGS_RELEASE "=
${HARDENING_FORTIFY_FLAG} ${CMAKE_C_FLAGS_RELEASE}")
+foreach (type EXE SHA=
RED MODULE)
+    set(CMAKE_${type}_LINKER_FLAGS "${HARDENING_LINKER_FLAGS} =
${CMAKE_${type}_LINKER_FLAGS}")
+endforeach ()

-- 
To view, visit https://=
gerrit=2Eopenvpn=2Enet/c/openvpn/+/2426?usp=3Demail
To unsubscribe, or for =
help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?us=
p=3Demail

Gerrit-MessageType: merged
Gerrit-Project: openvpn
Gerrit-Branch=
: master
Gerrit-Change-Id: Ibd7347fbff1c491a78a4c7c78b57b47095e484f3
Gerrit=
-Change-Number: 2426
Gerrit-PatchSet: 3
Gerrit-Owner: Aravind O R <aravindo=
r@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
G=
errit-Reviewer: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-CC: Gert=
 Doering <gert@greenie=2Emuc=2Ede>
Gerrit-CC: openvpn-devel <openvpn-devel@=
lists=2Esourceforge=2Enet>

--h4fGBDYuces=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>submitted</strong> this change=2E</p><p><a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2426?usp=3Demail">View Change</a></p><div style=3D"w=
hite-space:pre-wrap"></div><pre class=3D"blocks" style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;">CMake: add compiler and linker har=
dening flags<br><br>Add the hardening flags that configure adds since commi=
t fe4f98d8<br>(&quot;configure: add compiler and linker hardening flags&quo=
t;) to the CMake<br>build, so that CMake builds for Linux, the other Unix s=
ystems and<br>Android get the flags that configure adds, where the toolchai=
n accepts<br>them (_FORTIFY_SOURCE in Release only, see below):<br><br>  -D=
_FORTIFY_SOURCE=3D3 (or 2), in the Release configuration only<br>  -fstack-=
protector-strong<br>  -fstack-clash-protection<br>  -fcf-protection=3Dfull =
(x86) or -mbranch-protection=3Dstandard (arm64)<br>  -Wl,-z,relro -Wl,-z,no=
w<br>  -Wl,-z,noexecstack<br><br>-DENABLE_HARDENING=3DOFF leaves them out, =
like --disable-hardening=2E<br>The checks are in contrib/cmake/hardening=2E=
cmake, which CMakeLists=2Etxt<br>includes=2E<br><br>The checks are the ones=
 from configure: a flag is used if a small<br>program with a stack buffer a=
nd fortified libc calls compiles and<br>links with -Werror and with no &quo=
t;warning:&quot; in the output=2E That catches<br>the GNU ld and lld warnin=
gs about an unknown -z option=2E configure<br>rejects any output on stderr;=
 here FAIL_REGEX rejects any &quot;warning:&quot;,<br>in the C locale (as c=
heck_linker_flag() does) because GNU ld<br>translates its warnings=2E check=
_linker_flag() itself is not used: it<br>needs CMake 3=2E18, and it accepts=
 -Wl,-z,bogus with GNU ld 2=2E47 and<br>lld, as it only looks for the flag =
as written followed by &quot;ignored&quot;=2E<br>The -fcf-protection and -m=
branch-protection rules (left to the user<br>if CC or the C flags already s=
et them, x86 and arm64 only) are the<br>same=2E As in configure, the checks=
 run on every configure, because<br>their result depends on the flags=2E tr=
y_compile() compiles with -c<br>before linking, so the clang behaviour fixe=
d for configure in 5e09c18a<br>does not come up here=2E<br><br>The accepted=
 flags go in front of CMAKE_C_FLAGS, CMAKE_C_FLAGS_RELEASE<br>(for _FORTIFY=
_SOURCE) and CMAKE_*_LINKER_FLAGS, so options set there by<br>the user take=
 precedence=2E A _FORTIFY_SOURCE setting in CMAKE_C_FLAGS<br>comes before t=
he Release flags in the build, so the check sees it<br>first: with -U_FORTI=
FY_SOURCE or another level the flag is left out,<br>and with the same level=
 it only repeats the define=2E<br><br>_FORTIFY_SOURCE goes into CMAKE_C_FLA=
GS_RELEASE only, and all checks<br>use the Release flags: glibc warns about=
 _FORTIFY_SOURCE without<br>optimization (Debug, or no build type), and the=
 ASAN configuration<br>must not have it=2E RelWithDebInfo and MinSizeRel do=
 not get it, because<br>the checks do not see their flags: an -O0 there wou=
ld break a<br>USE_WERROR build=2E In configure it depends on the optimizati=
on in<br>CFLAGS instead=2E The Android NDK adds -D_FORTIFY_SOURCE=3D2 itsel=
f=2E<br><br>Windows builds do not change=2E MSVC has its own flags=2E MinGW=
 is left<br>alone as in configure: there -fstack-protector-strong links, bu=
t the<br>executable then imports libssp-0=2Edll (gcc 13 and mingw-w64 11 on=
<br>Ubuntu 24=2E04), and the PE linker has no -z options=2E<br><br>Tested o=
n Manjaro (Arch based; gcc 16, clang 23, GNU ld and lld,<br>cmake 4=2E4), N=
inja Multi-Config and single-config Ninja:<br>- the Release, Debug and ASAN=
 builds with USE_WERROR have no new<br>  warnings (the gcc ASAN build fails=
 on master too: -Wsign-conversion<br>  in proto=2Ec and ssl_verify_openssl=
=2Ec)<br>- ctest passes<br>- the Release binary has GNU_RELRO, BIND_NOW, a =
non-executable stack,<br>  a stack protector and fortified calls<br>- -U_FO=
RTIFY_SOURCE, -O0 in the Release flags and -fsanitize=3Daddress<br>  drop _=
FORTIFY_SOURCE, also when changed in an existing build<br>  directory<br>- =
-fno-stack-protector, -Wl,-z,lazy and -fcf-protection=3Dbranch from<br>  th=
e user take precedence<br>- a -z option that the linker only warns about is=
 rejected, with GNU<br>  ld (also in a German locale) and with lld<br><br>C=
ompared with master, with gcc and clang, Release and Debug, there are<br>no=
 new warnings and ctest passes on:<br>- Ubuntu 24=2E04 (cmake 3=2E28) and D=
ebian 12 (cmake 3=2E25), with<br>  USE_WERROR<br>- Alpine 3=2E22 (musl), wi=
thout USE_WERROR, because master does not<br>  build there with it<br><br>A=
lso tested:<br>- cmake 3=2E14=2E7 on Ubuntu 24=2E04, with BUILD_TESTING=3DO=
FF because the<br>  unit tests use cmake_path()<br>- Android arm64-v8a with=
 NDK 28=2E2, using the command from the<br>  &quot;android&quot; GitHub job=
: no warnings, as on master, for the default<br>  build type (RelWithDebInf=
o, which keeps the NDK&#39;s own<br>  -D_FORTIFY_SOURCE=3D2) and for Releas=
e<br><br>Not tested: macOS, the BSDs, and MinGW (no change there)=2E<br><br=
>Assisted-by: Claude Code:claude-opus-5-5<br>Change-Id: Ibd7347fbff1c491a78=
a4c7c78b57b47095e484f3<br>Signed-off-by: Aravind O R &lt;aravindor@gmail=2E=
com&gt;<br>Acked-by: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt;<br>G=
errit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2426<br>Message-Id: &=
lt;20261215170143=2E21510-1-gert@greenie=2Emuc=2Ede&gt;<br>URL: https://www=
=2Email-archive=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/msg42716=2Eht=
ml<br>Signed-off-by: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>---<br=
>M CMakeLists=2Etxt<br>A contrib/cmake/hardening=2Ecmake<br>2 files changed=
, 150 insertions(+), 0 deletions(-)<br><br></pre>
<pre style=3D"font-family=
: monospace,monospace; white-space: pre-wrap;"><span>diff --git a/CMakeList=
s=2Etxt b/CMakeLists=2Etxt</span><br><span>index d9a0369=2E=2Eb655d9a 10064=
4</span><br><span>--- a/CMakeLists=2Etxt</span><br><span>+++ b/CMakeLists=
=2Etxt</span><br><span>@@ -40,6 +40,7 @@</span><br><span> option(ENABLE_LZO=
 &quot;BUILD with lzo&quot; ON)</span><br><span> option(ENABLE_PKCS11 &quot=
;BUILD with pkcs11-helper&quot; ON)</span><br><span> option(USE_WERROR &quo=
t;Treat compiler warnings as errors (-Werror)&quot; ON)</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+option(ENABLE_HARDENING &quot;Add compi=
ler and linker hardening flags (except on Windows)&quot; ON)</span><br><spa=
n> option(FAKE_ANDROID &quot;Target Android but do not use actual cross com=
pile/Android cmake to build for simple compile checks on Linux&quot;)</span=
><br><span> option(ENABLE_DEBUG &quot;Enable building with debug&quot; OFF)=
</span><br><span> </span><br><span>@@ -131,6 +132,13 @@</span><br><span>   =
  endif ()</span><br><span> endif ()</span><br><span> </span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+# Hardening flags for GCC and Clang, see=
 contrib/cmake/hardening=2Ecmake=2E</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+# MSVC has its own above=2E MinGW is left alone as in confi=
gure: there</span><br><span style=3D"color: hsl(120, 100%, 40%);">+# -fstac=
k-protector-strong can make the executables depend on libssp-0=2Edll=2E</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+if (ENABLE_HARDENING AN=
D NOT WIN32)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    inc=
lude(${CMAKE_CURRENT_SOURCE_DIR}/contrib/cmake/hardening=2Ecmake)</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+endif ()</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+</span><br><span> find_package(Python3 R=
EQUIRED COMPONENTS Interpreter)</span><br><span> execute_process(</span><br=
><span>     COMMAND ${Python3_EXECUTABLE} ${CMAKE_CURRENT_SOURCE_DIR}/contr=
ib/cmake/parse-version=2Em4=2Epy ${CMAKE_CURRENT_SOURCE_DIR}/version=2Em4</=
span><br><span>diff --git a/contrib/cmake/hardening=2Ecmake b/contrib/cmake=
/hardening=2Ecmake</span><br><span>new file mode 100644</span><br><span>ind=
ex 0000000=2E=2E3587bed</span><br><span>--- /dev/null</span><br><span>+++ b=
/contrib/cmake/hardening=2Ecmake</span><br><span>@@ -0,0 +1,142 @@</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+#</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+#  OpenVPN -- An application to securely tunne=
l IP networks</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#     =
        over a single UDP port, with support for SSL/TLS-based</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+#             session authentica=
tion and key exchange,</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+#             packet encryption, packet authentication, and</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+#             packet compression=
=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+#  Copyright (C) 2026 OpenVPN Inc =
&lt;sales@openvpn=2Enet&gt;</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+#  Copyright (C) 2026 Aravind O R &lt;aravindor@gmail=2Ecom&gt;</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+#</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+#  This program is free software; you can=
 redistribute it and/or modify</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+#  it under the terms of the GNU General Public License version =
2</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#  as published by=
 the Free Software Foundation=2E</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+#</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#  Th=
is program is distributed in the hope that it will be useful,</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+#  but WITHOUT ANY WARRANTY; with=
out even the implied warranty of</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+#  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE=2E  See=
 the</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#  GNU General =
Public License for more details=2E</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+#</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#  =
You should have received a copy of the GNU General Public License along</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+#  with this program; i=
f not, see &lt;https://www=2Egnu=2Eorg/licenses/&gt;=2E</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+#</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+i=
nclude(CheckCSourceCompiles)</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+# Hardenin=
g flags for GCC and Clang: the same flags and checks as in</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+# configure=2Eac, see the comment th=
ere for why each flag is used or left</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+# out=2E CMakeLists=2Etxt includes this when ENABLE_HARDE=
NING is ON, except</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#=
 on Windows=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+# A flag is only used i=
f a small program with a stack buffer and calls to</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+# fortified libc functions still compiles an=
d links with -Werror and</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+# without &quot;warning:&quot; in the output, which also catches linke=
r warnings</span><br><span style=3D"color: hsl(120, 100%, 40%);">+# (GNU ld=
 and lld only warn about an unknown -z option)=2E The checks run on</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+# every configure, as the r=
esult depends on the flags=2E The accepted flags</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+# go in front of CMAKE_C_FLAGS and CMAKE_*_LIN=
KER_FLAGS, so a choice made</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+# there by the user (e=2Eg=2E -fno-stack-protector or -Wl,-z,lazy) =
takes</span><br><span style=3D"color: hsl(120, 100%, 40%);">+# precedence; =
add_compile_options() and add_link_options() would come</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+# after it=2E _FORTIFY_SOURCE needs opt=
imization and can hide an overflow</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+# from ASan, so it is only added to the Release flags, and a=
ll flags are</span><br><span style=3D"color: hsl(120, 100%, 40%);">+# check=
ed with those=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+fun=
ction(check_hardening_flag kind flag prologue)</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    string(MAKE_C_IDENTIFIER &quot;HARDENING${fl=
ag}&quot; result)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  unset(${result} CACHE)</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    set(CMAKE_TRY_COMPILE_CONFIGURATION Release)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    set(CMAKE_TRY_COMPILE_TARGET_TYPE EXE=
CUTABLE)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    set(c_f=
lags &quot;${HARDENING_FORTIFY_FLAG} ${HARDENING_C_FLAGS}&quot;)</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    set(linker_flags &quot;${H=
ARDENING_LINKER_FLAGS}&quot;)</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    if (kind STREQUAL &quot;ldflags&quot;)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        string(APPEND linker_flags &quot;=
 ${flag}&quot;)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
else ()</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        stri=
ng(APPEND c_flags &quot; ${flag}&quot;)</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    endif ()</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    set(CMAKE_C_FLAGS &quot;-Werror ${c_flags} ${CMAKE_C_FLAGS=
}&quot;)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    set(CMA=
KE_EXE_LINKER_FLAGS &quot;${linker_flags} ${CMAKE_EXE_LINKER_FLAGS}&quot;)<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    # The warnings a=
re translated, so check in the C locale like</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    # check_linker_flag() does=2E</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    foreach (var LC_ALL LC_MESSAGES =
LANG)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        set(sa=
ved_${var} &quot;$ENV{${var}}&quot;)</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+        set(ENV{${var}} C)</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    endforeach ()</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    check_c_source_compiles(&quot;${prologue}</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+#include &lt;stdio=2Eh&gt;<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+#include &lt;string=
=2Eh&gt;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+int main(in=
t argc, char **argv)</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    char buf[16];=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    snprintf(buf, s=
izeof(buf), \&quot;%s\&quot;, argv[0]);</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    memcpy(buf, argv[0], (size_t)argc);</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    return buf[0];</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+}&quot; ${result} FAIL_REGEX &quot;w=
arning:&quot;)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    f=
oreach (var LC_ALL LC_MESSAGES LANG)</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+        set(ENV{${var}} &quot;${saved_${var}}&quot;)</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    endforeach ()</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    if (${result})</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+        if (kind STREQUAL &q=
uot;fortify&quot;)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
           set(HARDENING_FORTIFY_FLAG &quot;${flag}&quot; PARENT_SCOPE)</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+        elseif (kind ST=
REQUAL &quot;ldflags&quot;)</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+            set(HARDENING_LINKER_FLAGS &quot;${HARDENING_LINKER_FLA=
GS} ${flag}&quot; PARENT_SCOPE)</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+        else ()</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+            set(HARDENING_C_FLAGS &quot;${HARDENING_C_FLAGS} ${flag=
}&quot; PARENT_SCOPE)</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+        endif ()</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   endif ()</span><br><span style=3D"color: hsl(120, 100%, 40%);">+endfunct=
ion()</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+set(HARDENING_C_FLAGS &quot;&quot=
;)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+set(HARDENING_FOR=
TIFY_FLAG &quot;&quot;)</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+set(HARDENING_LINKER_FLAGS &quot;&quot;)</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+# Level 3 needs GCC 12 or clang 9, so fall back to=
 2=2E Not added when</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+# the flags already set another level or -U_FORTIFY_SOURCE, or for ASan=2E=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+foreach (level 3 2)=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    check_hardening=
_flag(fortify -D_FORTIFY_SOURCE=3D${level} &quot;</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+#if !defined(_FORTIFY_SOURCE) || _FORTIFY_SOU=
RCE !=3D ${level}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#e=
rror _FORTIFY_SOURCE is set elsewhere</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+#endif</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+#if defined(__SANITIZE_ADDRESS__)</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+#error ASan build</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+#elif defined(__has_feature)</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+#if __has_feature(address_sanitizer)</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+#error ASan build</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+#endif&quot;)</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    if (HARDENING_FORTIFY_FLAG)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        break ()</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    endif ()</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+endforeach ()</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+check_hardening_flag(cflags -fstack-protector-strong &quo=
t;&quot;)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+check_hard=
ening_flag(cflags -fstack-clash-protection &quot;&quot;)</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+# As in configure: left to the user if=
 CC or the C flags already set</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+# them, and each only tried on x86 or arm64=2E</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+set(user_c_flags &quot;${CMAKE_C_COMP=
ILER_ARG1} ${CMAKE_C_FLAGS}&quot;)</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+foreach (config ${CMAKE_CONFIGURATION_TYPES} ${CMAKE_BUILD_T=
YPE})</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    string(TOU=
PPER &quot;${config}&quot; config)</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    string(APPEND user_c_flags &quot; ${CMAKE_C_FLAGS_${conf=
ig}}&quot;)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+endforea=
ch ()</span><br><span style=3D"color: hsl(120, 100%, 40%);">+if (user_c_fla=
gs MATCHES &quot;-fcf-protection&quot;)</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    message(STATUS &quot;Not adding -fcf-protection=3Df=
ull, set by the user&quot;)</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+else ()</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
check_hardening_flag(cflags -fcf-protection=3Dfull &quot;</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+#if !defined(__x86_64__) &amp;&amp; !=
defined(__i386__)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#e=
rror not x86</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#endif&=
quot;)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+endif ()</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+if (user_c_flags MATCHES=
 &quot;-mbranch-protection&quot;)</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    message(STATUS &quot;Not adding -mbranch-protection=3Dsta=
ndard, set by the user&quot;)</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+else ()</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  check_hardening_flag(cflags -mbranch-protection=3Dstandard &quot;</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+#if !defined(__aarch64__)</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+#error not arm64</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+#endif&quot;)</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+endif ()</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+check_hardening_flag(ldflags -Wl,-z,relro=
 &quot;&quot;)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+check=
_hardening_flag(ldflags -Wl,-z,now &quot;&quot;)</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+check_hardening_flag(ldflags -Wl,-z,noexecstac=
k &quot;&quot;)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+stri=
ng(STRIP &quot;${HARDENING_C_FLAGS}&quot; HARDENING_C_FLAGS)</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+string(STRIP &quot;${HARDENING_LIN=
KER_FLAGS}&quot; HARDENING_LINKER_FLAGS)</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+message(STATUS &quot;Hardening flags: ${HARDENING_C_FL=
AGS}; Release configuration only: ${HARDENING_FORTIFY_FLAG}; linker: ${HARD=
ENING_LINKER_FLAGS}&quot;)</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+set(CMAKE_C_FLAGS &quot;${HARDENING_C_FLAGS} ${CMAKE_C_FLAGS}&quot;)=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+set(CMAKE_C_FLAGS_R=
ELEASE &quot;${HARDENING_FORTIFY_FLAG} ${CMAKE_C_FLAGS_RELEASE}&quot;)</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+foreach (type EXE SHARED=
 MODULE)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    set(CMA=
KE_${type}_LINKER_FLAGS &quot;${HARDENING_LINKER_FLAGS} ${CMAKE_${type}_LIN=
KER_FLAGS}&quot;)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+en=
dforeach ()</span><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eo=
penvpn=2Enet/c/openvpn/+/2426?usp=3Demail">change 2426</a>=2E To unsubscrib=
e, or for help writing mail filters, visit <a href=3D"https://gerrit=2Eopen=
vpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=
=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" it=
emtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2426?usp=3Demail"/><meta itemprop=
=3D"name" content=3D"View Change"/></div></div>

<div style=3D"display:none=
"> Gerrit-MessageType: merged </div>
<div style=3D"display:none"> Gerrit-Pr=
oject: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master </=
div>
<div style=3D"display:none"> Gerrit-Change-Id: Ibd7347fbff1c491a78a4c7=
c78b57b47095e484f3 </div>
<div style=3D"display:none"> Gerrit-Change-Number=
: 2426 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 3 </div>
<div s=
tyle=3D"display:none"> Gerrit-Owner: Aravind O R &lt;aravindor@gmail=2Ecom&=
gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;a=
rne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Re=
viewer: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=
=3D"display:none"> Gerrit-CC: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; =
</div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-de=
vel@lists=2Esourceforge=2Enet&gt; </div>

</body></html>
--h4fGBDYuces=--


--===============0235492495115680036==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============0235492495115680036==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============0235492495115680036==--

