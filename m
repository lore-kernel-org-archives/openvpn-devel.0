Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A55A606A33E
	for <openvpn-devel@archiver.kernel.org>; Tue, 15 Dec 2026 20:35:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=dFqG1cD8;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=g94cRtsn;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=PLlKr8lJ;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=dIoxxqO5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=GCgiitFOmKMM8LVrFdcXvLmIa+rWqiG4R/HGGAwp2so=; b=dFqG1cD8QhF7arssLVAYpvWOEg
	4WD+4NojNJRfp0bcLE5nE2YQn6KBV3fC8Mdk+z8O+2CMEIV5s5R/PNLfULiimneU7zHIR4AQe/i9s
	Hvl4iW6ppJpddI3BawL0rYG7U33Xr2vrcqM1gNUEVy5ra9QyqPIyW7zuFe25ZXoOckPE=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xdZEu-0000000060N-0Dph;
	Tue, 15 Dec 2026 20:35:12 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xdZEs-0000000060G-3aFc
 for openvpn-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 20:35:10 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=GOyaAyPRcPw2goAZbp2Wj2XFVdiEnWxD2yXCd79Nhnk=; b=g94cRtsn0X4KogySzfsfstLtNJ
 rh8EDSfMtzm66GHEd3IN4h89C7zcFQ2M8SDf0i/uzx+Xy8WD54NaegduLsEDqqYnvIRH8WQjk5Pzf
 Bu9C3AmWoYNx1sQqJLk5KCWBMw7IAhRwaxuXwK60dIb4DQZ8vMY5MIAPw+3uQmeSfjW0=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=GOyaAyPRcPw2goAZbp2Wj2XFVdiEnWxD2yXCd79Nhnk=; b=PLlKr8lJlxvZl3AKsXp84+sR69
 pu9cggfUrggE/yGjrR0zQkafEXrAN4boH2DIsqJmmXnd+6EqHQ55ATxFM+TgzFyW7QqHA4zXwg7yn
 X0+BFdPBboCtMJ911FPum8jrY/K3qPXkdu43BTOa5apDh7Ul9jS3HJrPp5kLrJ8f1+cI=;
Received: from mail-wr1-f45.google.com ([209.85.221.45])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xdZEo-000000005Ah-3oEr for openvpn-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 20:35:10 +0000
Received: by mail-wr1-f45.google.com with SMTP id
 ffacd0b85a97d-492fcbfaa88so818404f8f.3
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 15 Dec 2026 12:35:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797366900; x=1797971700; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=GOyaAyPRcPw2goAZbp2Wj2XFVdiEnWxD2yXCd79Nhnk=;
 b=dIoxxqO5HMa+Tf49zLGELDlVoHiqJylVovDaSGgsWmSy/47yWg+4cjKjzJnOvwpwbP
 cGfJrZ4/Qhn5aSN2/AHO/xWVQmayoPE0baY1cBnDFaMmI/ADbflqQT6XnvCj2M9FRDVj
 yFOso9DaaT3yxiI/LzUvkGxd7mpuMiOwQZ16GcBttn4tPFbwEULQH+vb5n/YL5IK7XDa
 QRzsi/AbR0Eubsn3UGIy2j7OocOfU4Fu2EswpV8Z8q+1hinhzJJSLOcU/yq1k76Nig6w
 bgq9N0jAM8NfAE8lkApGxOy5lnp6cXRFonO7RyMy/QvLtQVR82B4y+KYi5d24RcOJVpx
 A1zA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797366900; x=1797971700;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=GOyaAyPRcPw2goAZbp2Wj2XFVdiEnWxD2yXCd79Nhnk=;
 b=Ns21+pMxowzoGu2mZQBw0DU3X01cFcEJv8bxsa9Dxy4MtCgrTTOTyVwn8DuV3UEmxg
 PQ35UGQwnbMQ4AMY8DZ3Bc4yXTQ9nwXQGzulS4pR0Cb46qLrhx9HrvEPSBqcfJxfivWs
 V4pb3VCRZZ4tNv15ENWSb3BgOSKMV/RiVwBhfhpll/zsaEvSZyjslmySalugqGHzwg62
 1Ve7EWYA90r+IaZ+ZcBjrmmKLHR9TrJCRwQP7D9KeroupU2yezXoaoBnIM/RGzgVc70V
 DpKUFzYUp/YZAL0z4RjAIBBs+wCGQZuLPj4CfHrbjMy5ri86x26gkUMgu1d1UN5X2d7Y
 XAtA==
X-Gm-Message-State: AB4q+uFpPpx7sxtLvM/Eypo4duRkfK8TAiWTSB/Qdjz5VZLauCGivb6e
 0sPL0IedZbLG2n4Gz2/lf+xAq/FJNnr9CTAeyPV1O357LLt1a4qNLpoFB/R7gGko2BR39ko3NRD
 D9wY4E/mHS7461vsFL4IFVLdijksO+XYL4i+mrzNPlvlPDvafsXPsZC/2HMvjQvTogj0H
X-Gm-Gg: AZFdTZe/4M4gIwv6TIBCZgGRMj1uTnuQLvJ8z51lpY0ebi8KHfdU+CWw5jp0hss9myR
 zBDOgtWPCJNDsWlAGaSWv2jpJO1Kw9eRXy+AWlv2sfSxznLZ1opGW5gE4VtkGBrHHZEjMMBCUby
 jMbaCua3OlOaEEVSkNlXQM1MARFbeI1kJq+6Ptl7+lY8zBKLc19q+41D6xaM2Vw9+Ajz09FxbSN
 PGk7nRni4j5+eun6PE0OXdJE06ebvEZCaV2cla/m5J0gNRSgzPzLgvnNPAyxYuH0x9J2fbFawsC
 RN5pw/3NMg3NvLJzphV+USp7/O+M7z8UyCcQdowCC3kt1Ms+R9gmGeyL/R5t6v39Wzmc9xsDxO5
 NDQOUoS3isbHraqhc7qJa5hvr6gZgeXVndxQkLiZ1s38fNUwukcKpVrSmPvMC+RWu0yEDYjlN1Z
 0PAdzedK0QEoCDIHZFtEx4nGGImzvV+PcScS3LyKQlgrYQRiyUvh+QsOIcNZUdLsRrxGHDOByrI
 t3RGZuRdQSMxo0kNHddxDTlRkJ5yi7AkgGZc3rx58MYk42+a4RByXf3mIevw2L7kbzFg/i/fNV+
 U37WqsD2K3B0vIcbrqDvDwFPJHP8Nuq0QG1Ra24R8cyiE2fLby+aAD6ckIn3KdOpNs/JkL479rm
 nCgdpu0xz5YcFX3ki4Ix8lKeHuCV0+vC3f2EwHPuZJWlf0pvX5smh8XRLt8gpnGuBGBq043J4Bm
 ksQc6XP3njpN9N4pH79J+FcfuIsUop//H4EmVMMg==
X-Received: by 2002:a05:600c:c4a7:b0:4bb:6c71:b269 with SMTP id
 5b1f17b1804b1-4bd936d1796mr2838895e9.28.1797366899894; 
 Tue, 15 Dec 2026 12:34:59 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd897a1a2csm110895865e9.10.2026.12.15.12.34.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 12:34:59 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 15 Dec 2026 20:34:58 +0000
To: Aravind O R <aravindor@gmail.com>, Arne Schwabe <arne-openvpn@rfc2549.org>,
 Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: Ibd7347fbff1c491a78a4c7c78b57b47095e484f3
X-Gerrit-Change-Number: 2426
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2426?usp=email>
X-Gerrit-Commit: cb784691fff4309b024e63098da22202d2c04a11
In-Reply-To: <gerrit.1797242933000.Ibd7347fbff1c491a78a4c7c78b57b47095e484f3@gerrit.openvpn.net>
References: <gerrit.1797242933000.Ibd7347fbff1c491a78a4c7c78b57b47095e484f3@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3MjQyOTMzMDAwLkliZDczNDdmYmZmMWM0OTFhNzhhNGM3Yzc4YjU3YjQ3MDk1ZTQ4NGYzQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <ecd3e84541ec67dbe5ec65c908fe3f349df93ce1-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xdZEo-000000005Ah-3oEr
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
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============1474475493597371509=="
X-Spam-Status: No, score=-14.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,
	SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1474475493597371509==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="FImbEMOxCMc="; charset=UTF-8

--FImbEMOxCMc=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has uploaded a new patch set (#3) to the change originally cre=
ated by Aravind O R=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2426?us=
p=3Demail )

The following approvals got outdated and were removed:
Build-R=
equest+1 by Frank Lichtenheld, Code-Review+2 by Frank Lichtenheld


Change =
subject: CMake: add compiler and linker hardening flags
=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

CMake: add compiler and linker =
hardening flags

Add the hardening flags that configure adds since commit f=
e4f98d8
("configure: add compiler and linker hardening flags") to the CMake=

build, so that CMake builds for Linux, the other Unix systems and
Android =
get the flags that configure adds, where the toolchain accepts
them (_FORTI=
FY_SOURCE in Release only, see below):

  -D_FORTIFY_SOURCE=3D3 (or 2), in =
the Release configuration only
  -fstack-protector-strong
  -fstack-clash-p=
rotection
  -fcf-protection=3Dfull (x86) or -mbranch-protection=3Dstandard =
(arm64)
  -Wl,-z,relro -Wl,-z,now
  -Wl,-z,noexecstack

-DENABLE_HARDENING=
=3DOFF leaves them out, like --disable-hardening=2E
The checks are in contr=
ib/cmake/hardening=2Ecmake, which CMakeLists=2Etxt
includes=2E

The checks =
are the ones from configure: a flag is used if a small
program with a stack=
 buffer and fortified libc calls compiles and
links with -Werror and with n=
o "warning:" in the output=2E That catches
the GNU ld and lld warnings abou=
t an unknown -z option=2E configure
rejects any output on stderr; here FAIL=
_REGEX rejects any "warning:",
in the C locale (as check_linker_flag() does=
) because GNU ld
translates its warnings=2E check_linker_flag() itself is n=
ot used: it
needs CMake 3=2E18, and it accepts -Wl,-z,bogus with GNU ld 2=
=2E47 and
lld, as it only looks for the flag as written followed by "ignore=
d"=2E
The -fcf-protection and -mbranch-protection rules (left to the user
i=
f CC or the C flags already set them, x86 and arm64 only) are the
same=2E A=
s in configure, the checks run on every configure, because
their result dep=
ends on the flags=2E try_compile() compiles with -c
before linking, so the =
clang behaviour fixed for configure in 5e09c18a
does not come up here=2E

T=
he accepted flags go in front of CMAKE_C_FLAGS, CMAKE_C_FLAGS_RELEASE
(for =
_FORTIFY_SOURCE) and CMAKE_*_LINKER_FLAGS, so options set there by
the user=
 take precedence=2E A _FORTIFY_SOURCE setting in CMAKE_C_FLAGS
comes before=
 the Release flags in the build, so the check sees it
first: with -U_FORTIF=
Y_SOURCE or another level the flag is left out,
and with the same level it =
only repeats the define=2E

_FORTIFY_SOURCE goes into CMAKE_C_FLAGS_RELEASE=
 only, and all checks
use the Release flags: glibc warns about _FORTIFY_SOU=
RCE without
optimization (Debug, or no build type), and the ASAN configurat=
ion
must not have it=2E RelWithDebInfo and MinSizeRel do not get it, becaus=
e
the checks do not see their flags: an -O0 there would break a
USE_WERROR =
build=2E In configure it depends on the optimization in
CFLAGS instead=2E T=
he Android NDK adds -D_FORTIFY_SOURCE=3D2 itself=2E

Windows builds do not =
change=2E MSVC has its own flags=2E MinGW is left
alone as in configure: th=
ere -fstack-protector-strong links, but the
executable then imports libssp-=
0=2Edll (gcc 13 and mingw-w64 11 on
Ubuntu 24=2E04), and the PE linker has =
no -z options=2E

Tested on Manjaro (Arch based; gcc 16, clang 23, GNU ld a=
nd lld,
cmake 4=2E4), Ninja Multi-Config and single-config Ninja:
- the Rel=
ease, Debug and ASAN builds with USE_WERROR have no new
  warnings (the gcc=
 ASAN build fails on master too: -Wsign-conversion
  in proto=2Ec and ssl_v=
erify_openssl=2Ec)
- ctest passes
- the Release binary has GNU_RELRO, BIND_=
NOW, a non-executable stack,
  a stack protector and fortified calls
- -U_F=
ORTIFY_SOURCE, -O0 in the Release flags and -fsanitize=3Daddress
  drop _FO=
RTIFY_SOURCE, also when changed in an existing build
  directory
- -fno-sta=
ck-protector, -Wl,-z,lazy and -fcf-protection=3Dbranch from
  the user take=
 precedence
- a -z option that the linker only warns about is rejected, wit=
h GNU
  ld (also in a German locale) and with lld

Compared with master, wi=
th gcc and clang, Release and Debug, there are
no new warnings and ctest pa=
sses on:
- Ubuntu 24=2E04 (cmake 3=2E28) and Debian 12 (cmake 3=2E25), with=

  USE_WERROR
- Alpine 3=2E22 (musl), without USE_WERROR, because master do=
es not
  build there with it

Also tested:
- cmake 3=2E14=2E7 on Ubuntu 24=
=2E04, with BUILD_TESTING=3DOFF because the
  unit tests use cmake_path()
-=
 Android arm64-v8a with NDK 28=2E2, using the command from the
  "android" =
GitHub job: no warnings, as on master, for the default
  build type (RelWit=
hDebInfo, which keeps the NDK's own
  -D_FORTIFY_SOURCE=3D2) and for Releas=
e

Not tested: macOS, the BSDs, and MinGW (no change there)=2E

Assisted-by=
: Claude Code:claude-opus-5-5
Change-Id: Ibd7347fbff1c491a78a4c7c78b57b4709=
5e484f3
Signed-off-by: Aravind O R <aravindor@gmail=2Ecom>
Acked-by: Frank =
Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit URL: https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2426
Message-Id: <20261215170143=2E21510-1-gert@greenie=
=2Emuc=2Ede>
URL: https://www=2Email-archive=2Ecom/openvpn-devel@lists=2Eso=
urceforge=2Enet/msg42716=2Ehtml
Signed-off-by: Gert Doering <gert@greenie=
=2Emuc=2Ede>
---
M CMakeLists=2Etxt
A contrib/cmake/hardening=2Ecmake
2 fil=
es changed, 150 insertions(+), 0 deletions(-)


  git pull ssh://gerrit=2Eo=
penvpn=2Enet:29418/openvpn refs/changes/26/2426/3

diff --git a/CMakeLists=
=2Etxt b/CMakeLists=2Etxt
index d9a0369=2E=2Eb655d9a 100644
--- a/CMakeList=
s=2Etxt
+++ b/CMakeLists=2Etxt
@@ -40,6 +40,7 @@
 option(ENABLE_LZO "BUILD =
with lzo" ON)
 option(ENABLE_PKCS11 "BUILD with pkcs11-helper" ON)
 option(=
USE_WERROR "Treat compiler warnings as errors (-Werror)" ON)
+option(ENABLE=
_HARDENING "Add compiler and linker hardening flags (except on Windows)" ON=
)
 option(FAKE_ANDROID "Target Android but do not use actual cross compile/=
Android cmake to build for simple compile checks on Linux")
 option(ENABLE_=
DEBUG "Enable building with debug" OFF)
 
@@ -131,6 +132,13 @@
     endif (=
)
 endif ()
 
+# Hardening flags for GCC and Clang, see contrib/cmake/harde=
ning=2Ecmake=2E
+# MSVC has its own above=2E MinGW is left alone as in conf=
igure: there
+# -fstack-protector-strong can make the executables depend on=
 libssp-0=2Edll=2E
+if (ENABLE_HARDENING AND NOT WIN32)
+    include(${CMAK=
E_CURRENT_SOURCE_DIR}/contrib/cmake/hardening=2Ecmake)
+endif ()
+
 find_pa=
ckage(Python3 REQUIRED COMPONENTS Interpreter)
 execute_process(
     COMMA=
ND ${Python3_EXECUTABLE} ${CMAKE_CURRENT_SOURCE_DIR}/contrib/cmake/parse-ve=
rsion=2Em4=2Epy ${CMAKE_CURRENT_SOURCE_DIR}/version=2Em4
diff --git a/contr=
ib/cmake/hardening=2Ecmake b/contrib/cmake/hardening=2Ecmake
new file mode =
100644
index 0000000=2E=2E3587bed
--- /dev/null
+++ b/contrib/cmake/hardeni=
ng=2Ecmake
@@ -0,0 +1,142 @@
+#
+#  OpenVPN -- An application to securely t=
unnel IP networks
+#             over a single UDP port, with support for S=
SL/TLS-based
+#             session authentication and key exchange,
+#    =
         packet encryption, packet authentication, and
+#             packe=
t compression=2E
+#
+#  Copyright (C) 2026 OpenVPN Inc <sales@openvpn=2Enet=
>
+#  Copyright (C) 2026 Aravind O R <aravindor@gmail=2Ecom>
+#
+#  This pr=
ogram is free software; you can redistribute it and/or modify
+#  it under =
the terms of the GNU General Public License version 2
+#  as published by t=
he Free Software Foundation=2E
+#
+#  This program is distributed in the ho=
pe that it will be useful,
+#  but WITHOUT ANY WARRANTY; without even the i=
mplied warranty of
+#  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE=
=2E  See the
+#  GNU General Public License for more details=2E
+#
+#  You =
should have received a copy of the GNU General Public License along
+#  wit=
h this program; if not, see <https://www=2Egnu=2Eorg/licenses/>=2E
+#
+
+in=
clude(CheckCSourceCompiles)
+
+# Hardening flags for GCC and Clang: the sam=
e flags and checks as in
+# configure=2Eac, see the comment there for why e=
ach flag is used or left
+# out=2E CMakeLists=2Etxt includes this when ENAB=
LE_HARDENING is ON, except
+# on Windows=2E
+#
+# A flag is only used if a =
small program with a stack buffer and calls to
+# fortified libc functions =
still compiles and links with -Werror and
+# without "warning:" in the outp=
ut, which also catches linker warnings
+# (GNU ld and lld only warn about a=
n unknown -z option)=2E The checks run on
+# every configure, as the result=
 depends on the flags=2E The accepted flags
+# go in front of CMAKE_C_FLAGS=
 and CMAKE_*_LINKER_FLAGS, so a choice made
+# there by the user (e=2Eg=2E =
-fno-stack-protector or -Wl,-z,lazy) takes
+# precedence; add_compile_optio=
ns() and add_link_options() would come
+# after it=2E _FORTIFY_SOURCE needs=
 optimization and can hide an overflow
+# from ASan, so it is only added to=
 the Release flags, and all flags are
+# checked with those=2E
+function(ch=
eck_hardening_flag kind flag prologue)
+    string(MAKE_C_IDENTIFIER "HARDE=
NING${flag}" result)
+    unset(${result} CACHE)
+    set(CMAKE_TRY_COMPILE=
_CONFIGURATION Release)
+    set(CMAKE_TRY_COMPILE_TARGET_TYPE EXECUTABLE)
=
+    set(c_flags "${HARDENING_FORTIFY_FLAG} ${HARDENING_C_FLAGS}")
+    set=
(linker_flags "${HARDENING_LINKER_FLAGS}")
+    if (kind STREQUAL "ldflags"=
)
+        string(APPEND linker_flags " ${flag}")
+    else ()
+        str=
ing(APPEND c_flags " ${flag}")
+    endif ()
+    set(CMAKE_C_FLAGS "-Werro=
r ${c_flags} ${CMAKE_C_FLAGS}")
+    set(CMAKE_EXE_LINKER_FLAGS "${linker_f=
lags} ${CMAKE_EXE_LINKER_FLAGS}")
+    # The warnings are translated, so ch=
eck in the C locale like
+    # check_linker_flag() does=2E
+    foreach (v=
ar LC_ALL LC_MESSAGES LANG)
+        set(saved_${var} "$ENV{${var}}")
+    =
    set(ENV{${var}} C)
+    endforeach ()
+    check_c_source_compiles("${p=
rologue}
+#include <stdio=2Eh>
+#include <string=2Eh>
+int main(int argc, c=
har **argv)
+{
+    char buf[16];
+    snprintf(buf, sizeof(buf), \"%s\", a=
rgv[0]);
+    memcpy(buf, argv[0], (size_t)argc);
+    return buf[0];
+}" $=
{result} FAIL_REGEX "warning:")
+    foreach (var LC_ALL LC_MESSAGES LANG)
=
+        set(ENV{${var}} "${saved_${var}}")
+    endforeach ()
+    if (${r=
esult})
+        if (kind STREQUAL "fortify")
+            set(HARDENING_FO=
RTIFY_FLAG "${flag}" PARENT_SCOPE)
+        elseif (kind STREQUAL "ldflags"=
)
+            set(HARDENING_LINKER_FLAGS "${HARDENING_LINKER_FLAGS} ${flag=
}" PARENT_SCOPE)
+        else ()
+            set(HARDENING_C_FLAGS "${HAR=
DENING_C_FLAGS} ${flag}" PARENT_SCOPE)
+        endif ()
+    endif ()
+end=
function()
+
+set(HARDENING_C_FLAGS "")
+set(HARDENING_FORTIFY_FLAG "")
+se=
t(HARDENING_LINKER_FLAGS "")
+# Level 3 needs GCC 12 or clang 9, so fall ba=
ck to 2=2E Not added when
+# the flags already set another level or -U_FORT=
IFY_SOURCE, or for ASan=2E
+foreach (level 3 2)
+    check_hardening_flag(f=
ortify -D_FORTIFY_SOURCE=3D${level} "
+#if !defined(_FORTIFY_SOURCE) || _FO=
RTIFY_SOURCE !=3D ${level}
+#error _FORTIFY_SOURCE is set elsewhere
+#endif=

+#if defined(__SANITIZE_ADDRESS__)
+#error ASan build
+#elif defined(__has=
_feature)
+#if __has_feature(address_sanitizer)
+#error ASan build
+#endif
=
+#endif")
+    if (HARDENING_FORTIFY_FLAG)
+        break ()
+    endif ()
=
+endforeach ()
+check_hardening_flag(cflags -fstack-protector-strong "")
+c=
heck_hardening_flag(cflags -fstack-clash-protection "")
+# As in configure:=
 left to the user if CC or the C flags already set
+# them, and each only t=
ried on x86 or arm64=2E
+set(user_c_flags "${CMAKE_C_COMPILER_ARG1} ${CMAKE=
_C_FLAGS}")
+foreach (config ${CMAKE_CONFIGURATION_TYPES} ${CMAKE_BUILD_TYP=
E})
+    string(TOUPPER "${config}" config)
+    string(APPEND user_c_flags=
 " ${CMAKE_C_FLAGS_${config}}")
+endforeach ()
+if (user_c_flags MATCHES "-=
fcf-protection")
+    message(STATUS "Not adding -fcf-protection=3Dfull, se=
t by the user")
+else ()
+    check_hardening_flag(cflags -fcf-protection=
=3Dfull "
+#if !defined(__x86_64__) && !defined(__i386__)
+#error not x86
+=
#endif")
+endif ()
+if (user_c_flags MATCHES "-mbranch-protection")
+    me=
ssage(STATUS "Not adding -mbranch-protection=3Dstandard, set by the user")
=
+else ()
+    check_hardening_flag(cflags -mbranch-protection=3Dstandard "
=
+#if !defined(__aarch64__)
+#error not arm64
+#endif")
+endif ()
+check_har=
dening_flag(ldflags -Wl,-z,relro "")
+check_hardening_flag(ldflags -Wl,-z,n=
ow "")
+check_hardening_flag(ldflags -Wl,-z,noexecstack "")
+string(STRIP "=
${HARDENING_C_FLAGS}" HARDENING_C_FLAGS)
+string(STRIP "${HARDENING_LINKER_=
FLAGS}" HARDENING_LINKER_FLAGS)
+message(STATUS "Hardening flags: ${HARDENI=
NG_C_FLAGS}; Release configuration only: ${HARDENING_FORTIFY_FLAG}; linker:=
 ${HARDENING_LINKER_FLAGS}")
+set(CMAKE_C_FLAGS "${HARDENING_C_FLAGS} ${CMA=
KE_C_FLAGS}")
+set(CMAKE_C_FLAGS_RELEASE "${HARDENING_FORTIFY_FLAG} ${CMAKE=
_C_FLAGS_RELEASE}")
+foreach (type EXE SHARED MODULE)
+    set(CMAKE_${type=
}_LINKER_FLAGS "${HARDENING_LINKER_FLAGS} ${CMAKE_${type}_LINKER_FLAGS}")
+=
endforeach ()

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/=
+/2426?usp=3Demail
To unsubscribe, or for help writing mail filters, visit =
https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: ne=
wpatchset
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I=
bd7347fbff1c491a78a4c7c78b57b47095e484f3
Gerrit-Change-Number: 2426
Gerrit-=
PatchSet: 3
Gerrit-Owner: Aravind O R <aravindor@gmail=2Ecom>
Gerrit-Review=
er: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Frank Lichte=
nheld <frank@lichtenheld=2Ecom>
Gerrit-CC: Gert Doering <gert@greenie=2Emuc=
=2Ede>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>

--FImbEMOxCMc=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>uploaded patch set #3</strong> to the change originally created by Arav=
ind O R=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2426=
?usp=3Demail">View Change</a></p><p>The following approvals got outdated an=
d were removed:
Build-Request+1 by Frank Lichtenheld, Code-Review+2 by Fran=
k Lichtenheld</p><pre class=3D"blocks" style=3D"font-family: monospace,mono=
space; white-space: pre-wrap;">CMake: add compiler and linker hardening fla=
gs<br><br>Add the hardening flags that configure adds since commit fe4f98d8=
<br>(&quot;configure: add compiler and linker hardening flags&quot;) to the=
 CMake<br>build, so that CMake builds for Linux, the other Unix systems and=
<br>Android get the flags that configure adds, where the toolchain accepts<=
br>them (_FORTIFY_SOURCE in Release only, see below):<br><br>  -D_FORTIFY_S=
OURCE=3D3 (or 2), in the Release configuration only<br>  -fstack-protector-=
strong<br>  -fstack-clash-protection<br>  -fcf-protection=3Dfull (x86) or -=
mbranch-protection=3Dstandard (arm64)<br>  -Wl,-z,relro -Wl,-z,now<br>  -Wl=
,-z,noexecstack<br><br>-DENABLE_HARDENING=3DOFF leaves them out, like --dis=
able-hardening=2E<br>The checks are in contrib/cmake/hardening=2Ecmake, whi=
ch CMakeLists=2Etxt<br>includes=2E<br><br>The checks are the ones from conf=
igure: a flag is used if a small<br>program with a stack buffer and fortifi=
ed libc calls compiles and<br>links with -Werror and with no &quot;warning:=
&quot; in the output=2E That catches<br>the GNU ld and lld warnings about a=
n unknown -z option=2E configure<br>rejects any output on stderr; here FAIL=
_REGEX rejects any &quot;warning:&quot;,<br>in the C locale (as check_linke=
r_flag() does) because GNU ld<br>translates its warnings=2E check_linker_fl=
ag() itself is not used: it<br>needs CMake 3=2E18, and it accepts -Wl,-z,bo=
gus with GNU ld 2=2E47 and<br>lld, as it only looks for the flag as written=
 followed by &quot;ignored&quot;=2E<br>The -fcf-protection and -mbranch-pro=
tection rules (left to the user<br>if CC or the C flags already set them, x=
86 and arm64 only) are the<br>same=2E As in configure, the checks run on ev=
ery configure, because<br>their result depends on the flags=2E try_compile(=
) compiles with -c<br>before linking, so the clang behaviour fixed for conf=
igure in 5e09c18a<br>does not come up here=2E<br><br>The accepted flags go =
in front of CMAKE_C_FLAGS, CMAKE_C_FLAGS_RELEASE<br>(for _FORTIFY_SOURCE) a=
nd CMAKE_*_LINKER_FLAGS, so options set there by<br>the user take precedenc=
e=2E A _FORTIFY_SOURCE setting in CMAKE_C_FLAGS<br>comes before the Release=
 flags in the build, so the check sees it<br>first: with -U_FORTIFY_SOURCE =
or another level the flag is left out,<br>and with the same level it only r=
epeats the define=2E<br><br>_FORTIFY_SOURCE goes into CMAKE_C_FLAGS_RELEASE=
 only, and all checks<br>use the Release flags: glibc warns about _FORTIFY_=
SOURCE without<br>optimization (Debug, or no build type), and the ASAN conf=
iguration<br>must not have it=2E RelWithDebInfo and MinSizeRel do not get i=
t, because<br>the checks do not see their flags: an -O0 there would break a=
<br>USE_WERROR build=2E In configure it depends on the optimization in<br>C=
FLAGS instead=2E The Android NDK adds -D_FORTIFY_SOURCE=3D2 itself=2E<br><b=
r>Windows builds do not change=2E MSVC has its own flags=2E MinGW is left<b=
r>alone as in configure: there -fstack-protector-strong links, but the<br>e=
xecutable then imports libssp-0=2Edll (gcc 13 and mingw-w64 11 on<br>Ubuntu=
 24=2E04), and the PE linker has no -z options=2E<br><br>Tested on Manjaro =
(Arch based; gcc 16, clang 23, GNU ld and lld,<br>cmake 4=2E4), Ninja Multi=
-Config and single-config Ninja:<br>- the Release, Debug and ASAN builds wi=
th USE_WERROR have no new<br>  warnings (the gcc ASAN build fails on master=
 too: -Wsign-conversion<br>  in proto=2Ec and ssl_verify_openssl=2Ec)<br>- =
ctest passes<br>- the Release binary has GNU_RELRO, BIND_NOW, a non-executa=
ble stack,<br>  a stack protector and fortified calls<br>- -U_FORTIFY_SOURC=
E, -O0 in the Release flags and -fsanitize=3Daddress<br>  drop _FORTIFY_SOU=
RCE, also when changed in an existing build<br>  directory<br>- -fno-stack-=
protector, -Wl,-z,lazy and -fcf-protection=3Dbranch from<br>  the user take=
 precedence<br>- a -z option that the linker only warns about is rejected, =
with GNU<br>  ld (also in a German locale) and with lld<br><br>Compared wit=
h master, with gcc and clang, Release and Debug, there are<br>no new warnin=
gs and ctest passes on:<br>- Ubuntu 24=2E04 (cmake 3=2E28) and Debian 12 (c=
make 3=2E25), with<br>  USE_WERROR<br>- Alpine 3=2E22 (musl), without USE_W=
ERROR, because master does not<br>  build there with it<br><br>Also tested:=
<br>- cmake 3=2E14=2E7 on Ubuntu 24=2E04, with BUILD_TESTING=3DOFF because =
the<br>  unit tests use cmake_path()<br>- Android arm64-v8a with NDK 28=2E2=
, using the command from the<br>  &quot;android&quot; GitHub job: no warnin=
gs, as on master, for the default<br>  build type (RelWithDebInfo, which ke=
eps the NDK&#39;s own<br>  -D_FORTIFY_SOURCE=3D2) and for Release<br><br>No=
t tested: macOS, the BSDs, and MinGW (no change there)=2E<br><br>Assisted-b=
y: Claude Code:claude-opus-5-5<br>Change-Id: Ibd7347fbff1c491a78a4c7c78b57b=
47095e484f3<br>Signed-off-by: Aravind O R &lt;aravindor@gmail=2Ecom&gt;<br>=
Acked-by: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt;<br>Gerrit URL: =
https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2426<br>Message-Id: &lt;20261215=
170143=2E21510-1-gert@greenie=2Emuc=2Ede&gt;<br>URL: https://www=2Email-arc=
hive=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/msg42716=2Ehtml<br>Signe=
d-off-by: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>---<br>M CMakeLis=
ts=2Etxt<br>A contrib/cmake/hardening=2Ecmake<br>2 files changed, 150 inser=
tions(+), 0 deletions(-)<br><br></pre><pre class=3D"blocks" style=3D"font-f=
amily: monospace,monospace; white-space: pre-wrap;">git pull ssh://gerrit=
=2Eopenvpn=2Enet:29418/openvpn refs/changes/26/2426/3</pre><pre style=3D"fo=
nt-family: monospace,monospace; white-space: pre-wrap;"><span>diff --git a/=
CMakeLists=2Etxt b/CMakeLists=2Etxt</span><br><span>index d9a0369=2E=2Eb655=
d9a 100644</span><br><span>--- a/CMakeLists=2Etxt</span><br><span>+++ b/CMa=
keLists=2Etxt</span><br><span>@@ -40,6 +40,7 @@</span><br><span> option(ENA=
BLE_LZO &quot;BUILD with lzo&quot; ON)</span><br><span> option(ENABLE_PKCS1=
1 &quot;BUILD with pkcs11-helper&quot; ON)</span><br><span> option(USE_WERR=
OR &quot;Treat compiler warnings as errors (-Werror)&quot; ON)</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+option(ENABLE_HARDENING &quot;Ad=
d compiler and linker hardening flags (except on Windows)&quot; ON)</span><=
br><span> option(FAKE_ANDROID &quot;Target Android but do not use actual cr=
oss compile/Android cmake to build for simple compile checks on Linux&quot;=
)</span><br><span> option(ENABLE_DEBUG &quot;Enable building with debug&quo=
t; OFF)</span><br><span> </span><br><span>@@ -131,6 +132,13 @@</span><br><s=
pan>     endif ()</span><br><span> endif ()</span><br><span> </span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+# Hardening flags for GCC and Cla=
ng, see contrib/cmake/hardening=2Ecmake=2E</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+# MSVC has its own above=2E MinGW is left alone as i=
n configure: there</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#=
 -fstack-protector-strong can make the executables depend on libssp-0=2Edll=
=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+if (ENABLE_HARDE=
NING AND NOT WIN32)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    include(${CMAKE_CURRENT_SOURCE_DIR}/contrib/cmake/hardening=2Ecmake)</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+endif ()</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+</span><br><span> find_package(Py=
thon3 REQUIRED COMPONENTS Interpreter)</span><br><span> execute_process(</s=
pan><br><span>     COMMAND ${Python3_EXECUTABLE} ${CMAKE_CURRENT_SOURCE_DIR=
}/contrib/cmake/parse-version=2Em4=2Epy ${CMAKE_CURRENT_SOURCE_DIR}/version=
=2Em4</span><br><span>diff --git a/contrib/cmake/hardening=2Ecmake b/contri=
b/cmake/hardening=2Ecmake</span><br><span>new file mode 100644</span><br><s=
pan>index 0000000=2E=2E3587bed</span><br><span>--- /dev/null</span><br><spa=
n>+++ b/contrib/cmake/hardening=2Ecmake</span><br><span>@@ -0,0 +1,142 @@</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+#</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+#  OpenVPN -- An application to securel=
y tunnel IP networks</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+#             over a single UDP port, with support for SSL/TLS-based</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+#             session aut=
hentication and key exchange,</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+#             packet encryption, packet authentication, and</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+#             packet comp=
ression=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+#  Copyright (C) 2026 OpenV=
PN Inc &lt;sales@openvpn=2Enet&gt;</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+#  Copyright (C) 2026 Aravind O R &lt;aravindor@gmail=2Ecom&=
gt;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+#  This program is free software; =
you can redistribute it and/or modify</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+#  it under the terms of the GNU General Public License v=
ersion 2</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#  as publi=
shed by the Free Software Foundation=2E</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+#</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+#  This program is distributed in the hope that it will be useful,</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+#  but WITHOUT ANY WARRANT=
Y; without even the implied warranty of</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+#  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE=
=2E  See the</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#  GNU =
General Public License for more details=2E</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+#</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+#  You should have received a copy of the GNU General Public License a=
long</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#  with this pr=
ogram; if not, see &lt;https://www=2Egnu=2Eorg/licenses/&gt;=2E</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+#</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+include(CheckCSourceCompiles)</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+# =
Hardening flags for GCC and Clang: the same flags and checks as in</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+# configure=2Eac, see the co=
mment there for why each flag is used or left</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+# out=2E CMakeLists=2Etxt includes this when ENAB=
LE_HARDENING is ON, except</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+# on Windows=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+#</span><br><span style=3D"color: hsl(120, 100%, 40%);">+# A flag is onl=
y used if a small program with a stack buffer and calls to</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+# fortified libc functions still com=
piles and links with -Werror and</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+# without &quot;warning:&quot; in the output, which also catch=
es linker warnings</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#=
 (GNU ld and lld only warn about an unknown -z option)=2E The checks run on=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+# every configure, =
as the result depends on the flags=2E The accepted flags</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+# go in front of CMAKE_C_FLAGS and CMA=
KE_*_LINKER_FLAGS, so a choice made</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+# there by the user (e=2Eg=2E -fno-stack-protector or -Wl,-=
z,lazy) takes</span><br><span style=3D"color: hsl(120, 100%, 40%);">+# prec=
edence; add_compile_options() and add_link_options() would come</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+# after it=2E _FORTIFY_SOURCE n=
eeds optimization and can hide an overflow</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+# from ASan, so it is only added to the Release flag=
s, and all flags are</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+# checked with those=2E</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+function(check_hardening_flag kind flag prologue)</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    string(MAKE_C_IDENTIFIER &quot;HARDE=
NING${flag}&quot; result)</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    unset(${result} CACHE)</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    set(CMAKE_TRY_COMPILE_CONFIGURATION Release)</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    set(CMAKE_TRY_COMPILE_TARGET_=
TYPE EXECUTABLE)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 set(c_flags &quot;${HARDENING_FORTIFY_FLAG} ${HARDENING_C_FLAGS}&quot;)</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    set(linker_flags &=
quot;${HARDENING_LINKER_FLAGS}&quot;)</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    if (kind STREQUAL &quot;ldflags&quot;)</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+        string(APPEND linker_flags=
 &quot; ${flag}&quot;)</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    else ()</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
   string(APPEND c_flags &quot; ${flag}&quot;)</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    endif ()</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    set(CMAKE_C_FLAGS &quot;-Werror ${c_flags} ${CMAKE_=
C_FLAGS}&quot;)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
set(CMAKE_EXE_LINKER_FLAGS &quot;${linker_flags} ${CMAKE_EXE_LINKER_FLAGS}&=
quot;)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    # The war=
nings are translated, so check in the C locale like</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    # check_linker_flag() does=2E</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    foreach (var LC_ALL LC_=
MESSAGES LANG)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
   set(saved_${var} &quot;$ENV{${var}}&quot;)</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+        set(ENV{${var}} C)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    endforeach ()</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    check_c_source_compiles(&quot;${prolo=
gue}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#include &lt;st=
dio=2Eh&gt;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#include=
 &lt;string=2Eh&gt;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
int main(int argc, char **argv)</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    ch=
ar buf[16];</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    snpr=
intf(buf, sizeof(buf), \&quot;%s\&quot;, argv[0]);</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    memcpy(buf, argv[0], (size_t)argc);</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    return buf[0];</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+}&quot; ${result} FAIL_RE=
GEX &quot;warning:&quot;)</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    foreach (var LC_ALL LC_MESSAGES LANG)</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+        set(ENV{${var}} &quot;${saved_${var}}&q=
uot;)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    endforeach=
 ()</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (${result=
})</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        if (kind =
STREQUAL &quot;fortify&quot;)</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+            set(HARDENING_FORTIFY_FLAG &quot;${flag}&quot; PARENT=
_SCOPE)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        else=
if (kind STREQUAL &quot;ldflags&quot;)</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+            set(HARDENING_LINKER_FLAGS &quot;${HARDENING=
_LINKER_FLAGS} ${flag}&quot; PARENT_SCOPE)</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+        else ()</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+            set(HARDENING_C_FLAGS &quot;${HARDENING_C_FL=
AGS} ${flag}&quot; PARENT_SCOPE)</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+        endif ()</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    endif ()</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+endfunction()</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+set(HARDENING_C_FLAGS =
&quot;&quot;)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+set(HA=
RDENING_FORTIFY_FLAG &quot;&quot;)</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+set(HARDENING_LINKER_FLAGS &quot;&quot;)</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+# Level 3 needs GCC 12 or clang 9, so f=
all back to 2=2E Not added when</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+# the flags already set another level or -U_FORTIFY_SOURCE, or =
for ASan=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+foreach =
(level 3 2)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    chec=
k_hardening_flag(fortify -D_FORTIFY_SOURCE=3D${level} &quot;</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+#if !defined(_FORTIFY_SOURCE) || _=
FORTIFY_SOURCE !=3D ${level}</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+#error _FORTIFY_SOURCE is set elsewhere</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+#endif</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+#if defined(__SANITIZE_ADDRESS__)</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+#error ASan build</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+#elif defined(__has_feature)</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+#if __has_feature(address_sanitizer)</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+#error ASan build</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+#endif&quot;)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    if (HARDENING_FORTIFY_FLAG)</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+        break ()</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    endif ()</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+endforeach ()</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+check_hardening_flag(cflags -fstack-protector=
-strong &quot;&quot;)</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+check_hardening_flag(cflags -fstack-clash-protection &quot;&quot;)</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+# As in configure: left to=
 the user if CC or the C flags already set</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+# them, and each only tried on x86 or arm64=2E</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+set(user_c_flags &quot;${=
CMAKE_C_COMPILER_ARG1} ${CMAKE_C_FLAGS}&quot;)</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+foreach (config ${CMAKE_CONFIGURATION_TYPES} ${C=
MAKE_BUILD_TYPE})</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  string(TOUPPER &quot;${config}&quot; config)</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    string(APPEND user_c_flags &quot; ${CMAKE_C_=
FLAGS_${config}}&quot;)</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+endforeach ()</span><br><span style=3D"color: hsl(120, 100%, 40%);">+if=
 (user_c_flags MATCHES &quot;-fcf-protection&quot;)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    message(STATUS &quot;Not adding -fcf-=
protection=3Dfull, set by the user&quot;)</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+else ()</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    check_hardening_flag(cflags -fcf-protection=3Dfull &quot;</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+#if !defined(__x86_64__=
) &amp;&amp; !defined(__i386__)</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+#error not x86</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+#endif&quot;)</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+endif ()</span><br><span style=3D"color: hsl(120, 100%, 40%);">+if (user_c=
_flags MATCHES &quot;-mbranch-protection&quot;)</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    message(STATUS &quot;Not adding -mbranch-pr=
otection=3Dstandard, set by the user&quot;)</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+else ()</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    check_hardening_flag(cflags -mbranch-protection=3Dstandard =
&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#if !defined(=
__aarch64__)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#error =
not arm64</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#endif&quo=
t;)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+endif ()</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+check_hardening_flag(ldflag=
s -Wl,-z,relro &quot;&quot;)</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+check_hardening_flag(ldflags -Wl,-z,now &quot;&quot;)</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+check_hardening_flag(ldflags -Wl=
,-z,noexecstack &quot;&quot;)</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+string(STRIP &quot;${HARDENING_C_FLAGS}&quot; HARDENING_C_FLAGS)<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+string(STRIP &quot;$=
{HARDENING_LINKER_FLAGS}&quot; HARDENING_LINKER_FLAGS)</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+message(STATUS &quot;Hardening flags: ${=
HARDENING_C_FLAGS}; Release configuration only: ${HARDENING_FORTIFY_FLAG}; =
linker: ${HARDENING_LINKER_FLAGS}&quot;)</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+set(CMAKE_C_FLAGS &quot;${HARDENING_C_FLAGS} ${CMAKE_C=
_FLAGS}&quot;)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+set(C=
MAKE_C_FLAGS_RELEASE &quot;${HARDENING_FORTIFY_FLAG} ${CMAKE_C_FLAGS_RELEAS=
E}&quot;)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+foreach (t=
ype EXE SHARED MODULE)</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    set(CMAKE_${type}_LINKER_FLAGS &quot;${HARDENING_LINKER_FLAGS} ${CMA=
KE_${type}_LINKER_FLAGS}&quot;)</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+endforeach ()</span><br></pre><p>To view, visit <a href=3D"http=
s://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2426?usp=3Demail">change 2426</a>=2E=
 To unsubscribe, or for help writing mail filters, visit <a href=3D"https:/=
/gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div items=
cope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=
=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"u=
rl" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2426?usp=3Demail"/><=
meta itemprop=3D"name" content=3D"View Change"/></div></div>

<div style=3D=
"display:none"> Gerrit-MessageType: newpatchset </div>
<div style=3D"displa=
y:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Gerrit=
-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: Ibd73=
47fbff1c491a78a4c7c78b57b47095e484f3 </div>
<div style=3D"display:none"> Ge=
rrit-Change-Number: 2426 </div>
<div style=3D"display:none"> Gerrit-PatchSe=
t: 3 </div>
<div style=3D"display:none"> Gerrit-Owner: Aravind O R &lt;arav=
indor@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: =
Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"displa=
y:none"> Gerrit-Reviewer: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt;=
 </div>
<div style=3D"display:none"> Gerrit-CC: Gert Doering &lt;gert@green=
ie=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-de=
vel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>

</body></html>
--FImbEMOxCMc=--


--===============1474475493597371509==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============1474475493597371509==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============1474475493597371509==--

