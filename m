Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A4B9606A682
	for <openvpn-devel@archiver.kernel.org>; Mon, 14 Dec 2026 10:09:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=FtScKN1M;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=IRcJbIU+;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Sdf6d32e;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=Nsh7bZFn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=S0NbR6+5zP4LL6w+2TNQF3Lq+1wIfSRAxJ8y9/LumQA=; b=FtScKN1MvQcqCCpSHZ4jiwsT0o
	3+q8L3N30ztvxkByf14/wDmjALibknXpoeLWI2aVpKYK2NinsH/C2ohmvlvUrAOcQttO2bojacujY
	zKdKUrIw3fY6wRpEP9gQJ/hBNsTApIKarDJiO8UcZYxNRRjTDuknXrdJK7so6yFdKh6Y=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xd2zU-000000002XZ-1Bc6;
	Mon, 14 Dec 2026 10:09:08 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xd2zS-000000002XS-2xr2
 for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 10:09:06 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=rlyTYFwphwlmsitx2WIm8iqHltIvnjvXbTJUYsV8djc=; b=IRcJbIU+Ql5O1O8oL4faMGWJMo
 82PFekGqKVwK9+Q2dvOAlGpUmM9zsERCtf0ym2eKopOgwkvAItW5Vk8coAzIpoJnUyHU/kj6XkJRh
 GuE5pSlXplJs6N6av6xtB9/NbwO05iM+3+nS9ElxN77Obv9+w+xH5rUixzaTuGh6+c8g=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=rlyTYFwphwlmsitx2WIm8iqHltIvnjvXbTJUYsV8djc=; b=Sdf6d32evSe+RrmPpid87kNWlP
 TIpIRLgHLUGPGVyF7RA3VWocNIhSAPeFIvN1QA/NkbrYFQL9DWI2jRw0VkDG074Cz9WTKyaGSEgqk
 xwa17lLXRr55MhlPCUDVn906lj7D4d5+XvsJRkoJLj4m06wU60P84aqRVDvxqIT050b0=;
Received: from mail-wr1-f53.google.com ([209.85.221.53])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xd2zQ-000000007WF-2LBk for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 10:09:06 +0000
Received: by mail-wr1-f53.google.com with SMTP id
 ffacd0b85a97d-492690dd5daso2370025f8f.1
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 14 Dec 2026 02:09:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797242938; x=1797847738; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=rlyTYFwphwlmsitx2WIm8iqHltIvnjvXbTJUYsV8djc=;
 b=Nsh7bZFn6eA9/28Msoo8qhywVGBTuIsciioDSjXGwnZ2jcAudO/OISQS22cocxAfJe
 P52qX6TD0WzalxmAu8Be/iXOC3sv9B5CU51ffBrM8+MNGH8HBAdQJ8kn1+RbgVNab15z
 WzxPTA9LEn79XMp/qiNmejgTPzpCZCiAd/19KCrdov1jHY5wF5ENJHUh8zBDWdaTuv1S
 ZacdxeMqJN/OU/SYLXSpy443Z/1ChKS2igvitZxvUsK2RjFNPuX3MOAFqIe9h7iTliAf
 +9FSxMtXKdpFNMZM7tA2pVNGsd2HspYnET4H7mNitbYY0ypc9AgTx/L3Cbq7+WebuNMc
 SLtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797242938; x=1797847738;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=rlyTYFwphwlmsitx2WIm8iqHltIvnjvXbTJUYsV8djc=;
 b=qoSAqJn0jfq3TpxKdcqipjfbWmKv9lPseG/nGXchCNMIwHU1j5TGAQxUyh/fJU2thf
 YCoVuO6gbqNTol2mX1gr1obWy3nwgKtP6vDl7dyj87dTDA0BFcbQtRlNzLZYAnstEUbW
 JN9nmEaNHe0M1bMQHKJdY0dGiRHS7TJzmRJ9uJ8a+Cdzsiwh8qoMobAJInoYgjp5hYQB
 P4r0gfHz8Fc7ljMEcQjAaKcWVPW8k3FOTUXOyWrDEghPrA9xHIMsPWmukIcXmntIWCpq
 XhA8DhAfggGVt5h4/J/x5SiHlQJBpuevi6u9nVcCypFUPBYzlxhBqBZpt6M4Q0520mt6
 wEng==
X-Gm-Message-State: AB4q+uHy+CdVd1AiSbP37UVRETtnUsfDic+ezbANJWeuPgRUbD8IjqjL
 zor2AJY2MWudzGbh5nWpC6Ij4GTp1yeP8hCIiorPYiGdPOMXMjA5OALalS7zsXVLIHMCpuexgry
 ppoYMhdy+zvZExUnl+hWLFGKZgeQ/QTxKlxH06EcTPH/IDpB7vEIdCIXkkOXxWKAuCCHX6N4UXI
 S5CgiTIw==
X-Gm-Gg: AZFdTZc/mTeGUN8z8JVyq0iWFcij5OWcG4psL06iYIqyFOkhionR2Ev+ReisB3/0Kkc
 9Pc3YZXY1ayC+k4RBVkuxzBu1wWxAE6lLv2zgjCuXLfAnvDKCK1J+2p2E9V+NjxUKh2iC0ZPTHm
 p0XOctCwPUbCrOpOmTe7RgoidgM5+lyFHwvatrf+nuYTYgHuausgvm1fr6jydcUk1xuR70Xybii
 27DNzl1GNrscJe1iK1OaHw4yRJJfGOwRlPCS/l98StH9dt832IAXzA2MrgW5k6zZyrswQivbbyW
 uV2I2KUPFmTl58nXEpltzjHJ/5Z97r5tpgOUBvgLM4Xau+New+7U45C5CelwcC9G+/vQ19DXT8B
 eYOd223jO451biRtNVPnyLsicgxkiEovEfE0qOxkma+IJ9f28xyTnOmhVy1xcAJ/bWK8UBbe9ld
 UP7+dF90gyVJCo+RoD8+CMpYJQmxkwaDsBPuSipZeLHzGf2dk7rzpiY6ZJHOLrumAZGQZ7VNeS6
 yw44f7D0UPXZDHFlTvefng7PuINiVP8ZziGQi1B4xRAJINt92NMzDqaNFO/AXQ2JNQ7Woq7iLET
 VGcF/97637Xi3VH4r6RbVCEvzMXZuLMPVfUbWFEZ70iTrufHSx2Rgon2MTE+5WBPnW5EnVhrrKF
 hSRy94kYbV1xUWh4QvXWb1QCZLThta/AEmXy33rHGMPWqJT1GeKP2vCBuP+YM9I9CqHf6hHUrTN
 C1ORPwDo+kAnRPHMswlIImfPWB9IQd2HTNEcWrgA==
X-Received: by 2002:a05:6000:3101:b0:4a4:c39a:1d4d with SMTP id
 ffacd0b85a97d-4e5592ba335mr8163715f8f.52.1797242937513; 
 Mon, 14 Dec 2026 02:08:57 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e64c20941asm9142913f8f.12.2026.12.14.02.08.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 02:08:57 -0800 (PST)
X-Google-Original-From: "Aravind O R (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 14 Dec 2026 10:08:56 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: Ibd7347fbff1c491a78a4c7c78b57b47095e484f3
X-Gerrit-Change-Number: 2426
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2426?usp=email>
X-Gerrit-Commit: 4533437a440ec80b04bc6c695ffa9fdc282e23c8
References: <gerrit.1797242933000.Ibd7347fbff1c491a78a4c7c78b57b47095e484f3@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3MjQyOTMzMDAwLkliZDczNDdmYmZmMWM0OTFhNzhhNGM3Yzc4YjU3YjQ3MDk1ZTQ4NGYzQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <73e5b0f748dd1e63636517e6434ee411ed43e3a8-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xd2zQ-000000007WF-2LBk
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
From: "Aravind O R \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: aravindor@gmail.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Aravind O R \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============9007271056997716926=="
X-Spam-Status: No, score=-14.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,
	SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============9007271056997716926==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="D4V/rQzbmCs="; charset=UTF-8

--D4V/rQzbmCs=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Frank Lichtenheld=2E

H=
ello Arne Schwabe,

I'd like you to do a code review=2E
Please visit

    h=
ttps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2426?usp=3Demail

to review the f=
ollowing change=2E


Change subject: CMake: add compiler and linker hardeni=
ng flags
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

CMak=
e: add compiler and linker hardening flags

Add the hardening flags that co=
nfigure adds since commit fe4f98d8
("configure: add compiler and linker har=
dening flags") to the CMake
build, so that CMake builds for Linux, the othe=
r Unix systems and
Android get the flags that configure adds, where the too=
lchain accepts
them (_FORTIFY_SOURCE in Release only, see below):

  -D_FOR=
TIFY_SOURCE=3D3 (or 2), in the Release configuration only
  -fstack-protect=
or-strong
  -fstack-clash-protection
  -fcf-protection=3Dfull (x86) or -mbr=
anch-protection=3Dstandard (arm64)
  -Wl,-z,relro -Wl,-z,now
  -Wl,-z,noexe=
cstack

-DENABLE_HARDENING=3DOFF leaves them out, like --disable-hardening=
=2E

The checks are the ones from configure: a flag is used if a small
prog=
ram with a stack buffer and fortified libc calls compiles and
links with -W=
error and with no "warning:" in the output=2E That catches
the GNU ld and l=
ld warnings about an unknown -z option=2E configure
rejects any output on s=
tderr; here FAIL_REGEX rejects any "warning:",
in the C locale (as check_li=
nker_flag() does) because GNU ld
translates its warnings=2E check_linker_fl=
ag() itself is not used: it
needs CMake 3=2E18, and it accepts -Wl,-z,bogus=
 with GNU ld 2=2E47 and
lld, as it only looks for the flag as written follo=
wed by "ignored"=2E
The -fcf-protection and -mbranch-protection rules (left=
 to the user
if CC or the C flags already set them, x86 and arm64 only) are=
 the
same=2E As in configure, the checks run on every configure, because
th=
eir result depends on the flags=2E try_compile() compiles with -c
before li=
nking, so the clang behaviour fixed for configure in 5e09c18a
does not come=
 up here=2E

The accepted flags go in front of CMAKE_C_FLAGS, CMAKE_C_FLAGS=
_RELEASE
(for _FORTIFY_SOURCE) and CMAKE_*_LINKER_FLAGS, so options set the=
re by
the user take precedence=2E A _FORTIFY_SOURCE setting in CMAKE_C_FLAG=
S
comes before the Release flags in the build, so the check sees it
first: =
with -U_FORTIFY_SOURCE or another level the flag is left out,
and with the =
same level it only repeats the define=2E

_FORTIFY_SOURCE goes into CMAKE_C=
_FLAGS_RELEASE only, and all checks
use the Release flags: glibc warns abou=
t _FORTIFY_SOURCE without
optimization (Debug, or no build type), and the A=
SAN configuration
must not have it=2E RelWithDebInfo and MinSizeRel do not =
get it, because
the checks do not see their flags: an -O0 there would break=
 a
USE_WERROR build=2E In configure it depends on the optimization in
CFLAG=
S instead=2E The Android NDK adds -D_FORTIFY_SOURCE=3D2 itself=2E

Windows =
builds do not change=2E MSVC has its own flags=2E MinGW is left
alone as in=
 configure: there -fstack-protector-strong links, but the
executable then i=
mports libssp-0=2Edll (gcc 13 and mingw-w64 11 on
Ubuntu 24=2E04), and the =
PE linker has no -z options=2E

Tested on Manjaro (Arch based; gcc 16, clan=
g 23, GNU ld and lld,
cmake 4=2E4), Ninja Multi-Config and single-config Ni=
nja:
- the Release, Debug and ASAN builds with USE_WERROR have no new
  war=
nings (the gcc ASAN build fails on master too: -Wsign-conversion
  in proto=
=2Ec and ssl_verify_openssl=2Ec)
- ctest passes
- the Release binary has GN=
U_RELRO, BIND_NOW, a non-executable stack,
  a stack protector and fortifie=
d calls
- -U_FORTIFY_SOURCE, -O0 in the Release flags and -fsanitize=3Daddr=
ess
  drop _FORTIFY_SOURCE, also when changed in an existing build
  direct=
ory
- -fno-stack-protector, -Wl,-z,lazy and -fcf-protection=3Dbranch from
 =
 the user take precedence
- a -z option that the linker only warns about is=
 rejected, with GNU
  ld (also in a German locale) and with lld

Compared w=
ith master, with gcc and clang, Release and Debug, there are
no new warning=
s and ctest passes on:
- Ubuntu 24=2E04 (cmake 3=2E28) and Debian 12 (cmake=
 3=2E25), with
  USE_WERROR
- Alpine 3=2E22 (musl), without USE_WERROR, bec=
ause master does not
  build there with it

Also tested:
- cmake 3=2E14=2E7=
 on Ubuntu 24=2E04, with BUILD_TESTING=3DOFF because the
  unit tests use c=
make_path()
- Android arm64-v8a with NDK 28=2E2, using the command from the=

  "android" GitHub job: no warnings, as on master, for the default
  build=
 type (RelWithDebInfo, which keeps the NDK's own
  -D_FORTIFY_SOURCE=3D2) a=
nd for Release

Not tested: macOS, the BSDs, and MinGW (no change there)=2E=


Assisted-by: Claude Code:claude-opus-5-5
Change-Id: Ibd7347fbff1c491a78a4=
c7c78b57b47095e484f3
Signed-off-by: Aravind O R <aravindor@gmail=2Ecom>
---=

M CMakeLists=2Etxt
1 file changed, 121 insertions(+), 0 deletions(-)



  =
git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/26/2426/1
=

diff --git a/CMakeLists=2Etxt b/CMakeLists=2Etxt
index d9a0369=2E=2Ecd18a6=
7 100644
--- a/CMakeLists=2Etxt
+++ b/CMakeLists=2Etxt
@@ -40,6 +40,7 @@
 o=
ption(ENABLE_LZO "BUILD with lzo" ON)
 option(ENABLE_PKCS11 "BUILD with pkc=
s11-helper" ON)
 option(USE_WERROR "Treat compiler warnings as errors (-Wer=
ror)" ON)
+option(ENABLE_HARDENING "Add compiler and linker hardening flags=
 (not on Windows)" ON)
 option(FAKE_ANDROID "Target Android but do not use =
actual cross compile/Android cmake to build for simple compile checks on Li=
nux")
 option(ENABLE_DEBUG "Enable building with debug" OFF)
 
@@ -131,6 +1=
32,126 @@
     endif ()
 endif ()
 
+# Hardening flags for GCC and Clang: t=
he same flags and checks as in
+# configure=2Eac, see the comment there for=
 why each flag is used or left
+# out=2E MSVC has its own above=2E MinGW is=
 left alone as in configure: there
+# -fstack-protector-strong can make the=
 executables depend on libssp-0=2Edll=2E
+#
+# A flag is only used if a sma=
ll program with a stack buffer and calls to
+# fortified libc functions sti=
ll compiles and links with -Werror and
+# without "warning:" in the output,=
 which also catches linker warnings
+# (GNU ld and lld only warn about an u=
nknown -z option)=2E The checks run on
+# every configure, as the result de=
pends on the flags=2E The accepted flags
+# go in front of CMAKE_C_FLAGS an=
d CMAKE_*_LINKER_FLAGS, so a choice made
+# there by the user (e=2Eg=2E -fn=
o-stack-protector or -Wl,-z,lazy) takes
+# precedence; add_compile_options(=
) and add_link_options() would come
+# after it=2E _FORTIFY_SOURCE needs op=
timization and can hide an overflow
+# from ASan, so it is only added to th=
e Release flags, and all flags are
+# checked with those=2E
+function(check=
_hardening_flag kind flag prologue)
+    string(MAKE_C_IDENTIFIER "HARDENIN=
G${flag}" result)
+    unset(${result} CACHE)
+    set(CMAKE_TRY_COMPILE_CO=
NFIGURATION Release)
+    set(CMAKE_TRY_COMPILE_TARGET_TYPE EXECUTABLE)
+  =
  set(c_flags "${HARDENING_FORTIFY_FLAG} ${HARDENING_C_FLAGS}")
+    set(li=
nker_flags "${HARDENING_LINKER_FLAGS}")
+    if (kind STREQUAL "ldflags")
+=
        string(APPEND linker_flags " ${flag}")
+    else ()
+        string=
(APPEND c_flags " ${flag}")
+    endif ()
+    set(CMAKE_C_FLAGS "-Werror $=
{c_flags} ${CMAKE_C_FLAGS}")
+    set(CMAKE_EXE_LINKER_FLAGS "${linker_flag=
s} ${CMAKE_EXE_LINKER_FLAGS}")
+    # The warnings are translated, so check=
 in the C locale like
+    # check_linker_flag() does=2E
+    foreach (var =
LC_ALL LC_MESSAGES LANG)
+        set(saved_${var} "$ENV{${var}}")
+       =
 set(ENV{${var}} C)
+    endforeach ()
+    check_c_source_compiles("${prol=
ogue}
+#include <stdio=2Eh>
+#include <string=2Eh>
+int main(int argc, char=
 **argv)
+{
+    char buf[16];
+    snprintf(buf, sizeof(buf), \"%s\", argv=
[0]);
+    memcpy(buf, argv[0], (size_t)argc);
+    return buf[0];
+}" ${re=
sult} FAIL_REGEX "warning:")
+    foreach (var LC_ALL LC_MESSAGES LANG)
+  =
      set(ENV{${var}} "${saved_${var}}")
+    endforeach ()
+    if (${resu=
lt})
+        if (kind STREQUAL "fortify")
+            set(HARDENING_FORTI=
FY_FLAG "${flag}" PARENT_SCOPE)
+        elseif (kind STREQUAL "ldflags")
+=
            set(HARDENING_LINKER_FLAGS "${HARDENING_LINKER_FLAGS} ${flag}" =
PARENT_SCOPE)
+        else ()
+            set(HARDENING_C_FLAGS "${HARDEN=
ING_C_FLAGS} ${flag}" PARENT_SCOPE)
+        endif ()
+    endif ()
+endfun=
ction()
+
+if (ENABLE_HARDENING AND NOT WIN32)
+    set(HARDENING_C_FLAGS "=
")
+    set(HARDENING_FORTIFY_FLAG "")
+    set(HARDENING_LINKER_FLAGS "")
=
+    # Level 3 needs GCC 12 or clang 9, so fall back to 2=2E Not added when=

+    # the flags already set another level or -U_FORTIFY_SOURCE, or for AS=
an=2E
+    foreach (level 3 2)
+        check_hardening_flag(fortify -D_FOR=
TIFY_SOURCE=3D${level} "
+#if !defined(_FORTIFY_SOURCE) || _FORTIFY_SOURCE =
!=3D ${level}
+#error _FORTIFY_SOURCE is set elsewhere
+#endif
+#if defined=
(__SANITIZE_ADDRESS__)
+#error ASan build
+#elif defined(__has_feature)
+#i=
f __has_feature(address_sanitizer)
+#error ASan build
+#endif
+#endif")
+  =
      if (HARDENING_FORTIFY_FLAG)
+            break ()
+        endif ()
+=
    endforeach ()
+    check_hardening_flag(cflags -fstack-protector-strong=
 "")
+    check_hardening_flag(cflags -fstack-clash-protection "")
+    # A=
s in configure: left to the user if CC or the C flags already set
+    # th=
em, and each only tried on x86 or arm64=2E
+    set(user_c_flags "${CMAKE_C=
_COMPILER_ARG1} ${CMAKE_C_FLAGS}")
+    foreach (config ${CMAKE_CONFIGURATI=
ON_TYPES} ${CMAKE_BUILD_TYPE})
+        string(TOUPPER "${config}" config)
=
+        string(APPEND user_c_flags " ${CMAKE_C_FLAGS_${config}}")
+    end=
foreach ()
+    if (user_c_flags MATCHES "-fcf-protection")
+        messag=
e(STATUS "Not adding -fcf-protection=3Dfull, set by the user")
+    else ()=

+        check_hardening_flag(cflags -fcf-protection=3Dfull "
+#if !define=
d(__x86_64__) && !defined(__i386__)
+#error not x86
+#endif")
+    endif ()=

+    if (user_c_flags MATCHES "-mbranch-protection")
+        message(STAT=
US "Not adding -mbranch-protection=3Dstandard, set by the user")
+    else =
()
+        check_hardening_flag(cflags -mbranch-protection=3Dstandard "
+#=
if !defined(__aarch64__)
+#error not arm64
+#endif")
+    endif ()
+    che=
ck_hardening_flag(ldflags -Wl,-z,relro "")
+    check_hardening_flag(ldflag=
s -Wl,-z,now "")
+    check_hardening_flag(ldflags -Wl,-z,noexecstack "")
+=
    string(STRIP "${HARDENING_C_FLAGS}" HARDENING_C_FLAGS)
+    string(STRI=
P "${HARDENING_LINKER_FLAGS}" HARDENING_LINKER_FLAGS)
+    message(STATUS "=
Hardening flags: ${HARDENING_C_FLAGS}; Release configuration only: ${HARDEN=
ING_FORTIFY_FLAG}; linker: ${HARDENING_LINKER_FLAGS}")
+    set(CMAKE_C_FLA=
GS "${HARDENING_C_FLAGS} ${CMAKE_C_FLAGS}")
+    set(CMAKE_C_FLAGS_RELEASE =
"${HARDENING_FORTIFY_FLAG} ${CMAKE_C_FLAGS_RELEASE}")
+    foreach (type EX=
E SHARED MODULE)
+        set(CMAKE_${type}_LINKER_FLAGS "${HARDENING_LINKE=
R_FLAGS} ${CMAKE_${type}_LINKER_FLAGS}")
+    endforeach ()
+endif ()
+
 fi=
nd_package(Python3 REQUIRED COMPONENTS Interpreter)
 execute_process(
     =
COMMAND ${Python3_EXECUTABLE} ${CMAKE_CURRENT_SOURCE_DIR}/contrib/cmake/par=
se-version=2Em4=2Epy ${CMAKE_CURRENT_SOURCE_DIR}/version=2Em4

-- 
To view,=
 visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2426?usp=3Demail
To unsub=
scribe, or for help writing mail filters, visit https://gerrit=2Eopenvpn=2E=
net/settings?usp=3Demail

Gerrit-MessageType: newchange
Gerrit-Project: ope=
nvpn
Gerrit-Branch: master
Gerrit-Change-Id: Ibd7347fbff1c491a78a4c7c78b57b=
47095e484f3
Gerrit-Change-Number: 2426
Gerrit-PatchSet: 1
Gerrit-Owner: Ara=
vind O R <aravindor@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvp=
n@rfc2549=2Eorg>
Gerrit-Reviewer: Frank Lichtenheld <frank@lichtenheld=2Eco=
m>
Gerrit-CC: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit-CC: openvpn-dev=
el <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe=
 <arne-openvpn@rfc2549=2Eorg>
Gerrit-Attention: Frank Lichtenheld <frank@li=
chtenheld=2Ecom>

--D4V/rQzbmCs=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Frank Lichtenheld=2E </p>
<p>Aravind O =
R would like Arne Schwabe to <strong>review</strong> this change=2E
</p><p>=
<a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2426?usp=3Demail">Vie=
w Change</a></p><pre class=3D"blocks" style=3D"font-family: monospace,monos=
pace; white-space: pre-wrap;">CMake: add compiler and linker hardening flag=
s<br><br>Add the hardening flags that configure adds since commit fe4f98d8<=
br>(&quot;configure: add compiler and linker hardening flags&quot;) to the =
CMake<br>build, so that CMake builds for Linux, the other Unix systems and<=
br>Android get the flags that configure adds, where the toolchain accepts<b=
r>them (_FORTIFY_SOURCE in Release only, see below):<br><br>  -D_FORTIFY_SO=
URCE=3D3 (or 2), in the Release configuration only<br>  -fstack-protector-s=
trong<br>  -fstack-clash-protection<br>  -fcf-protection=3Dfull (x86) or -m=
branch-protection=3Dstandard (arm64)<br>  -Wl,-z,relro -Wl,-z,now<br>  -Wl,=
-z,noexecstack<br><br>-DENABLE_HARDENING=3DOFF leaves them out, like --disa=
ble-hardening=2E<br><br>The checks are the ones from configure: a flag is u=
sed if a small<br>program with a stack buffer and fortified libc calls comp=
iles and<br>links with -Werror and with no &quot;warning:&quot; in the outp=
ut=2E That catches<br>the GNU ld and lld warnings about an unknown -z optio=
n=2E configure<br>rejects any output on stderr; here FAIL_REGEX rejects any=
 &quot;warning:&quot;,<br>in the C locale (as check_linker_flag() does) bec=
ause GNU ld<br>translates its warnings=2E check_linker_flag() itself is not=
 used: it<br>needs CMake 3=2E18, and it accepts -Wl,-z,bogus with GNU ld 2=
=2E47 and<br>lld, as it only looks for the flag as written followed by &quo=
t;ignored&quot;=2E<br>The -fcf-protection and -mbranch-protection rules (le=
ft to the user<br>if CC or the C flags already set them, x86 and arm64 only=
) are the<br>same=2E As in configure, the checks run on every configure, be=
cause<br>their result depends on the flags=2E try_compile() compiles with -=
c<br>before linking, so the clang behaviour fixed for configure in 5e09c18a=
<br>does not come up here=2E<br><br>The accepted flags go in front of CMAKE=
_C_FLAGS, CMAKE_C_FLAGS_RELEASE<br>(for _FORTIFY_SOURCE) and CMAKE_*_LINKER=
_FLAGS, so options set there by<br>the user take precedence=2E A _FORTIFY_S=
OURCE setting in CMAKE_C_FLAGS<br>comes before the Release flags in the bui=
ld, so the check sees it<br>first: with -U_FORTIFY_SOURCE or another level =
the flag is left out,<br>and with the same level it only repeats the define=
=2E<br><br>_FORTIFY_SOURCE goes into CMAKE_C_FLAGS_RELEASE only, and all ch=
ecks<br>use the Release flags: glibc warns about _FORTIFY_SOURCE without<br=
>optimization (Debug, or no build type), and the ASAN configuration<br>must=
 not have it=2E RelWithDebInfo and MinSizeRel do not get it, because<br>the=
 checks do not see their flags: an -O0 there would break a<br>USE_WERROR bu=
ild=2E In configure it depends on the optimization in<br>CFLAGS instead=2E =
The Android NDK adds -D_FORTIFY_SOURCE=3D2 itself=2E<br><br>Windows builds =
do not change=2E MSVC has its own flags=2E MinGW is left<br>alone as in con=
figure: there -fstack-protector-strong links, but the<br>executable then im=
ports libssp-0=2Edll (gcc 13 and mingw-w64 11 on<br>Ubuntu 24=2E04), and th=
e PE linker has no -z options=2E<br><br>Tested on Manjaro (Arch based; gcc =
16, clang 23, GNU ld and lld,<br>cmake 4=2E4), Ninja Multi-Config and singl=
e-config Ninja:<br>- the Release, Debug and ASAN builds with USE_WERROR hav=
e no new<br>  warnings (the gcc ASAN build fails on master too: -Wsign-conv=
ersion<br>  in proto=2Ec and ssl_verify_openssl=2Ec)<br>- ctest passes<br>-=
 the Release binary has GNU_RELRO, BIND_NOW, a non-executable stack,<br>  a=
 stack protector and fortified calls<br>- -U_FORTIFY_SOURCE, -O0 in the Rel=
ease flags and -fsanitize=3Daddress<br>  drop _FORTIFY_SOURCE, also when ch=
anged in an existing build<br>  directory<br>- -fno-stack-protector, -Wl,-z=
,lazy and -fcf-protection=3Dbranch from<br>  the user take precedence<br>- =
a -z option that the linker only warns about is rejected, with GNU<br>  ld =
(also in a German locale) and with lld<br><br>Compared with master, with gc=
c and clang, Release and Debug, there are<br>no new warnings and ctest pass=
es on:<br>- Ubuntu 24=2E04 (cmake 3=2E28) and Debian 12 (cmake 3=2E25), wit=
h<br>  USE_WERROR<br>- Alpine 3=2E22 (musl), without USE_WERROR, because ma=
ster does not<br>  build there with it<br><br>Also tested:<br>- cmake 3=2E1=
4=2E7 on Ubuntu 24=2E04, with BUILD_TESTING=3DOFF because the<br>  unit tes=
ts use cmake_path()<br>- Android arm64-v8a with NDK 28=2E2, using the comma=
nd from the<br>  &quot;android&quot; GitHub job: no warnings, as on master,=
 for the default<br>  build type (RelWithDebInfo, which keeps the NDK&#39;s=
 own<br>  -D_FORTIFY_SOURCE=3D2) and for Release<br><br>Not tested: macOS, =
the BSDs, and MinGW (no change there)=2E<br><br>Assisted-by: Claude Code:cl=
aude-opus-5-5<br>Change-Id: Ibd7347fbff1c491a78a4c7c78b57b47095e484f3<br>Si=
gned-off-by: Aravind O R &lt;aravindor@gmail=2Ecom&gt;<br>---<br>M CMakeLis=
ts=2Etxt<br>1 file changed, 121 insertions(+), 0 deletions(-)<br><br></pre>=
<pre class=3D"blocks" style=3D"font-family: monospace,monospace; white-spac=
e: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/chan=
ges/26/2426/1</pre><pre style=3D"font-family: monospace,monospace; white-sp=
ace: pre-wrap;"><span>diff --git a/CMakeLists=2Etxt b/CMakeLists=2Etxt</spa=
n><br><span>index d9a0369=2E=2Ecd18a67 100644</span><br><span>--- a/CMakeLi=
sts=2Etxt</span><br><span>+++ b/CMakeLists=2Etxt</span><br><span>@@ -40,6 +=
40,7 @@</span><br><span> option(ENABLE_LZO &quot;BUILD with lzo&quot; ON)</=
span><br><span> option(ENABLE_PKCS11 &quot;BUILD with pkcs11-helper&quot; O=
N)</span><br><span> option(USE_WERROR &quot;Treat compiler warnings as erro=
rs (-Werror)&quot; ON)</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+option(ENABLE_HARDENING &quot;Add compiler and linker hardening flags (n=
ot on Windows)&quot; ON)</span><br><span> option(FAKE_ANDROID &quot;Target =
Android but do not use actual cross compile/Android cmake to build for simp=
le compile checks on Linux&quot;)</span><br><span> option(ENABLE_DEBUG &quo=
t;Enable building with debug&quot; OFF)</span><br><span> </span><br><span>@=
@ -131,6 +132,126 @@</span><br><span>     endif ()</span><br><span> endif (=
)</span><br><span> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
# Hardening flags for GCC and Clang: the same flags and checks as in</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+# configure=2Eac, see the =
comment there for why each flag is used or left</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+# out=2E MSVC has its own above=2E MinGW is lef=
t alone as in configure: there</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+# -fstack-protector-strong can make the executables depend on li=
bssp-0=2Edll=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+# A flag is only used =
if a small program with a stack buffer and calls to</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+# fortified libc functions still compiles=
 and links with -Werror and</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+# without &quot;warning:&quot; in the output, which also catches li=
nker warnings</span><br><span style=3D"color: hsl(120, 100%, 40%);">+# (GNU=
 ld and lld only warn about an unknown -z option)=2E The checks run on</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+# every configure, as th=
e result depends on the flags=2E The accepted flags</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+# go in front of CMAKE_C_FLAGS and CMAKE_=
*_LINKER_FLAGS, so a choice made</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+# there by the user (e=2Eg=2E -fno-stack-protector or -Wl,-z,l=
azy) takes</span><br><span style=3D"color: hsl(120, 100%, 40%);">+# precede=
nce; add_compile_options() and add_link_options() would come</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+# after it=2E _FORTIFY_SOURCE need=
s optimization and can hide an overflow</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+# from ASan, so it is only added to the Release flags, =
and all flags are</span><br><span style=3D"color: hsl(120, 100%, 40%);">+# =
checked with those=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+function(check_hardening_flag kind flag prologue)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    string(MAKE_C_IDENTIFIER &quot;HARDEN=
ING${flag}&quot; result)</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    unset(${result} CACHE)</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    set(CMAKE_TRY_COMPILE_CONFIGURATION Release)</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    set(CMAKE_TRY_COMPILE_TARGET_T=
YPE EXECUTABLE)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
set(c_flags &quot;${HARDENING_FORTIFY_FLAG} ${HARDENING_C_FLAGS}&quot;)</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    set(linker_flags &q=
uot;${HARDENING_LINKER_FLAGS}&quot;)</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    if (kind STREQUAL &quot;ldflags&quot;)</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+        string(APPEND linker_flags =
&quot; ${flag}&quot;)</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    else ()</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
  string(APPEND c_flags &quot; ${flag}&quot;)</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    endif ()</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    set(CMAKE_C_FLAGS &quot;-Werror ${c_flags} ${CMAKE_C=
_FLAGS}&quot;)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    s=
et(CMAKE_EXE_LINKER_FLAGS &quot;${linker_flags} ${CMAKE_EXE_LINKER_FLAGS}&q=
uot;)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    # The warn=
ings are translated, so check in the C locale like</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    # check_linker_flag() does=2E</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    foreach (var LC_ALL LC_MES=
SAGES LANG)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
set(saved_${var} &quot;$ENV{${var}}&quot;)</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+        set(ENV{${var}} C)</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    endforeach ()</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    check_c_source_compiles(&quot;${prologue}</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+#include &lt;stdio=2E=
h&gt;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#include &lt;s=
tring=2Eh&gt;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+int ma=
in(int argc, char **argv)</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    char buf=
[16];</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    snprintf(b=
uf, sizeof(buf), \&quot;%s\&quot;, argv[0]);</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    memcpy(buf, argv[0], (size_t)argc);</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    return buf[0];</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+}&quot; ${result} FAIL_REGEX &q=
uot;warning:&quot;)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    foreach (var LC_ALL LC_MESSAGES LANG)</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+        set(ENV{${var}} &quot;${saved_${var}}&quot;)<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    endforeach ()</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (${result})</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+        if (kind STREQU=
AL &quot;fortify&quot;)</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+            set(HARDENING_FORTIFY_FLAG &quot;${flag}&quot; PARENT_SCOPE=
)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        elseif (ki=
nd STREQUAL &quot;ldflags&quot;)</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+            set(HARDENING_LINKER_FLAGS &quot;${HARDENING_LINKE=
R_FLAGS} ${flag}&quot; PARENT_SCOPE)</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+        else ()</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+            set(HARDENING_C_FLAGS &quot;${HARDENING_C_FLAGS} $=
{flag}&quot; PARENT_SCOPE)</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+        endif ()</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    endif ()</span><br><span style=3D"color: hsl(120, 100%, 40%);">+end=
function()</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+if (ENABLE_HARDENING AND NOT=
 WIN32)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    set(HARD=
ENING_C_FLAGS &quot;&quot;)</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    set(HARDENING_FORTIFY_FLAG &quot;&quot;)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    set(HARDENING_LINKER_FLAGS &quot;&quo=
t;)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    # Level 3 ne=
eds GCC 12 or clang 9, so fall back to 2=2E Not added when</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    # the flags already set another =
level or -U_FORTIFY_SOURCE, or for ASan=2E</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    foreach (level 3 2)</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+        check_hardening_flag(fortify -D_FORTIFY_=
SOURCE=3D${level} &quot;</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+#if !defined(_FORTIFY_SOURCE) || _FORTIFY_SOURCE !=3D ${level}</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+#error _FORTIFY_SOURCE is s=
et elsewhere</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#endif<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+#if defined(__SANITI=
ZE_ADDRESS__)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#error=
 ASan build</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#elif de=
fined(__has_feature)</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+#if __has_feature(address_sanitizer)</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+#error ASan build</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+#endif</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+#endif&quot;)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
     if (HARDENING_FORTIFY_FLAG)</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+            break ()</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+        endif ()</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    endforeach ()</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    check_hardening_flag(cflags -fstack-protector-strong &quot;&qu=
ot;)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    check_harde=
ning_flag(cflags -fstack-clash-protection &quot;&quot;)</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    # As in configure: left to the user=
 if CC or the C flags already set</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    # them, and each only tried on x86 or arm64=2E</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    set(user_c_flags &quot;${C=
MAKE_C_COMPILER_ARG1} ${CMAKE_C_FLAGS}&quot;)</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    foreach (config ${CMAKE_CONFIGURATION_TYPES} =
${CMAKE_BUILD_TYPE})</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+        string(TOUPPER &quot;${config}&quot; config)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        string(APPEND user_c_flags &quot;=
 ${CMAKE_C_FLAGS_${config}}&quot;)</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    endforeach ()</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    if (user_c_flags MATCHES &quot;-fcf-protection&quot;)</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+        message(STATUS &=
quot;Not adding -fcf-protection=3Dfull, set by the user&quot;)</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    else ()</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+        check_hardening_flag(cflags -fcf=
-protection=3Dfull &quot;</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+#if !defined(__x86_64__) &amp;&amp; !defined(__i386__)</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+#error not x86</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+#endif&quot;)</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    endif ()</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    if (user_c_flags MATCHES &quot;-mbranch-protecti=
on&quot;)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        me=
ssage(STATUS &quot;Not adding -mbranch-protection=3Dstandard, set by the us=
er&quot;)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    else (=
)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        check_hard=
ening_flag(cflags -mbranch-protection=3Dstandard &quot;</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+#if !defined(__aarch64__)</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+#error not arm64</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+#endif&quot;)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    endif ()</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    check_hardening_flag(ldflags -Wl,-z,relro &q=
uot;&quot;)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    chec=
k_hardening_flag(ldflags -Wl,-z,now &quot;&quot;)</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    check_hardening_flag(ldflags -Wl,-z,noexe=
cstack &quot;&quot;)</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    string(STRIP &quot;${HARDENING_C_FLAGS}&quot; HARDENING_C_FLAGS)</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    string(STRIP &quot;${=
HARDENING_LINKER_FLAGS}&quot; HARDENING_LINKER_FLAGS)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    message(STATUS &quot;Hardening flags:=
 ${HARDENING_C_FLAGS}; Release configuration only: ${HARDENING_FORTIFY_FLAG=
}; linker: ${HARDENING_LINKER_FLAGS}&quot;)</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    set(CMAKE_C_FLAGS &quot;${HARDENING_C_FLAGS} ${=
CMAKE_C_FLAGS}&quot;)</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    set(CMAKE_C_FLAGS_RELEASE &quot;${HARDENING_FORTIFY_FLAG} ${CMAKE_C_F=
LAGS_RELEASE}&quot;)</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    foreach (type EXE SHARED MODULE)</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+        set(CMAKE_${type}_LINKER_FLAGS &quot;${HARDENING_=
LINKER_FLAGS} ${CMAKE_${type}_LINKER_FLAGS}&quot;)</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    endforeach ()</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+endif ()</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+</span><br><span> find_package(Python3 REQUIRED COMPONENT=
S Interpreter)</span><br><span> execute_process(</span><br><span>     COMMA=
ND ${Python3_EXECUTABLE} ${CMAKE_CURRENT_SOURCE_DIR}/contrib/cmake/parse-ve=
rsion=2Em4=2Epy ${CMAKE_CURRENT_SOURCE_DIR}/version=2Em4</span><br></pre><p=
>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2426?=
usp=3Demail">change 2426</a>=2E To unsubscribe, or for help writing mail fi=
lters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail=
">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMe=
ssage"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/V=
iewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/=
openvpn/+/2426?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change=
"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: newchange=
 </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div st=
yle=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:no=
ne"> Gerrit-Change-Id: Ibd7347fbff1c491a78a4c7c78b57b47095e484f3 </div>
<di=
v style=3D"display:none"> Gerrit-Change-Number: 2426 </div>
<div style=3D"d=
isplay:none"> Gerrit-PatchSet: 1 </div>
<div style=3D"display:none"> Gerrit=
-Owner: Aravind O R &lt;aravindor@gmail=2Ecom&gt; </div>
<div style=3D"disp=
lay:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt;=
 </div>
<div style=3D"display:none"> Gerrit-Reviewer: Frank Lichtenheld &lt=
;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-CC:=
 Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div style=3D"display:=
none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet=
&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt=
;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-=
Attention: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>

</body=
></html>
--D4V/rQzbmCs=--


--===============9007271056997716926==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============9007271056997716926==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============9007271056997716926==--

