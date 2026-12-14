Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34A9A606A329
	for <openvpn-devel@archiver.kernel.org>; Mon, 14 Dec 2026 13:45:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=lTyvNMdP;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=hyEIvqML;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=RXafSdBd;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=cxfhku0z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=280d/k1tc00lQgAZhn3xP8HB1nQ6U9AGO4WmEIhVt8w=; b=lTyvNMdPfmAiCBL3PaP5YdupV8
	fbHwdg0SAEVcar+xYq+r28Il/t50WhnWRQSKtrDcOpBISpByf6/8AXr3n2tahqCDxM0WP2/7MW+HR
	KpON2D4ysa/a3RK9dO4wv24OHzAHK7vNxu4Zz2kT4P9kHqalJXK3Ws/dTXqdAzviqNik=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xd6Me-000000004tW-0AMB;
	Mon, 14 Dec 2026 13:45:16 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xd6Mc-000000004tO-01vV
 for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 13:45:14 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=UaLojVVUdb3j1oHYj37R9ZE3vrAVvjJ8+O4m8fxk5Qw=; b=hyEIvqMLl4JsbLvIbacBSAF8lM
 mte/TedYdImac3XgkzE4JqXiXS4nPxLdqmUmZpOJ5HqlGOyTt8irGTdlqbxdr9c4VVKGWYXQyO7lC
 QuE4LRLQoWkIlQd5qgYmc15r/TmL+wGYng2v/E74ZNAaxmNIoojlB0I/Sd60sLfUhMuI=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=UaLojVVUdb3j1oHYj37R9ZE3vrAVvjJ8+O4m8fxk5Qw=; b=RXafSdBdpL1h09kA8GcGX8RdNq
 LJLAqTzHw+ZFczhK384ZGCmaZ/tIV7VcqjWCLuO9cXYxCvUrrgZj1bMPUKGPLXll6+hKGiWTRvjkM
 JbcJYzj4kzI4lQs2zb8gGtxVgFtWAFfo5TQYM6jbAtOZvY3Cz0K0S61Lvh7LcsEPgNNI=;
Received: from mail-wr1-f51.google.com ([209.85.221.51])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xd6MX-000000001TT-1LQH for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 13:45:13 +0000
Received: by mail-wr1-f51.google.com with SMTP id
 ffacd0b85a97d-4c84abcb7bdso2187364f8f.1
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 14 Dec 2026 05:45:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797255903; x=1797860703; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=UaLojVVUdb3j1oHYj37R9ZE3vrAVvjJ8+O4m8fxk5Qw=;
 b=cxfhku0zJXYIUid78Sm588Ob8/Fe/4Uu68mv3+teRCeCJOEUlFxbZxPwXhCiqWtfbF
 46O8y041yC6yko9epS656831mez+CBXeOp/gaFojmJxRD5Zxx727FpWC7k/dj6d/b0ki
 bhu9ZIId4qHAhacEI7MZr1ifiMuOl3X1nc1jGaPDrm6TKUgHEW6pLFvD4F/4JkIWF7R4
 msenI/ssVIdYdo2xY9l+j6+9uASCnql/4eBnc3Nu9lS4l2hScISNdJ/BdYiJnZfQB8Rv
 Qi8C5xjwTrumIpjcX3vfJ/mQbemISmsDGkhWTArvYhzJmMOzFVR506B0SIl0g6xT6Fxe
 hsfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797255903; x=1797860703;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=UaLojVVUdb3j1oHYj37R9ZE3vrAVvjJ8+O4m8fxk5Qw=;
 b=sks8VdnrkKYvxqunzGFG2S0MJ0iyxl1t3jznJDw2+KkTJp6mva5HWrp8joWKkgctHE
 zXHJcU0TbJCxOqihqYh0aNlJ3KFlXy1lgJNMS0Utw6RZ74aZAm5Mr6y2PN0Y37EAbf60
 59Q3HI+prrofvqTzS1r/shHV1m7WfRg6P35yUFOKTxxU5+CK+xS3SaWuAu6oRo8yOi59
 sFfKNqqSMoWR9Z79bO11wnZVtewswR1/bz0aqKIm31eAAbx/L7ouwTMzDVc7rtvuh5Re
 KTNfr8xVnJaiUxiArm9lOxYjXJrjs7mwU6wRzZSSUtpqd2pV+b+JewzofYivtWeIM6Uy
 ullg==
X-Gm-Message-State: AB4q+uE4RVLCpl3XxZ/PRFh+5PVFlvkalQiOjbRVvacH9uTAoIXgxAne
 3bEuWdJj8TIgKV/rikwOuyRhUSX7IGI+LoF6XfyJ9KItQEMR8UfvbuIMqZjIcDdumfyzNAwrx1U
 UdMdR+VeWLrCndqUSotmD7H/tVeqVI1N1mPf2mjyO919GPvecD1Acx+AMjjmZ84OXdj/j
X-Gm-Gg: AZFdTZcSsx6v9uXtqsi07bJPAGz5esDjMS6WgScoQy/ziW5MuPqex6nwRGAczrN+t2R
 0xLczJvbwa+NPUrpX9+TgxbwecjyeNqY8inc/43Q5y6SCAoUlx/auX0+6FWz7g+qsQq0GPcsVI4
 I5vXykhSSypGrCsmdl+D8IDmoeCa+stnm0KLS6gdX+ElErm0Vf7QdZeTFBwnmLsstMA0odjfZz7
 O5tA/ARUwF5/mR8idfhHH+7/Vjg27N3DKY3tonW0JoAVtR1Owd8+yKeykQanVj6by5+msaf8Aqf
 i9OaIW35ciQwB8zNXKVqppfdarok75h8EaMLfs1Nfqq0SXaNIRfh9UL+hNv8pyy7M/6EoH3mOHc
 xPt6nemyoMRE2GGQxlWqRMgRjrriBjT7CPb8foQc5qABwVve2p/SW1BzexCW4i9zZbrKRtHXOaQ
 aGfDJIkh0GcK8cwbHrYQnGJPA4ZSp3O0f5DTT20nJP1GFNp91TUsNoq3DxXD3WvnRSWczof/ERU
 yULHjyryBMJ+TQfJlFHw1LcKzcC0LwL2tekIuFaJPPiQBUT3NPLLp33vzh2vlqj62RCNnqo7EVw
 1Jq8vrxDH3AmZHT07ZZw00U4rbvvUi1MQPQybzlUU5/D1NKJFcJ7B0UY1CPSimHLgqLnurBsGKF
 yzPY8my6SL/vpt8ihkvuEjVf6q3/PUxOtyg1UVIf8o3odBxm4BUnSsze98mwmS9YD+hqUyiurBr
 ECFnPZf/RzyaofL8JZKeVDkNkQ3rusW6Te80vQD4LY7jFixTCT06jRY8u3WYM=
X-Received: by 2002:a05:6000:268a:b0:4dd:cb63:db6b with SMTP id
 ffacd0b85a97d-4e558ae0693mr9685124f8f.42.1797255901870; 
 Mon, 14 Dec 2026 05:45:01 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e64cc9c235sm10289308f8f.33.2026.12.14.05.45.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 05:45:01 -0800 (PST)
X-Google-Original-From: "Aravind O R (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 14 Dec 2026 13:45:00 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>,
 Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: Ibd7347fbff1c491a78a4c7c78b57b47095e484f3
X-Gerrit-Change-Number: 2426
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2426?usp=email>
X-Gerrit-Commit: dee505899ce1f7f9e4ccba20b8c32ea530a71602
In-Reply-To: <gerrit.1797242933000.Ibd7347fbff1c491a78a4c7c78b57b47095e484f3@gerrit.openvpn.net>
References: <gerrit.1797242933000.Ibd7347fbff1c491a78a4c7c78b57b47095e484f3@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3MjQyOTMzMDAwLkliZDczNDdmYmZmMWM0OTFhNzhhNGM3Yzc4YjU3YjQ3MDk1ZTQ4NGYzQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <e37b9d0214a4923ce5c7242dea60419ffacf7b60-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xd6MX-000000001TT-1LQH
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
 openvpn-devel@lists.sourceforge.net, frank@lichtenheld.com,
 gert@greenie.muc.de
Cc: "Aravind O R \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============8841232496218517553=="
X-Spam-Status: No, score=-14.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,
	SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============8841232496218517553==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="jdfDHbeT9ok="; charset=UTF-8

--jdfDHbeT9ok=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Aravind O R, Arne Schwabe, Frank Lich=
tenheld=2E

Hello Arne Schwabe, Frank Lichtenheld, 

I'd like you to reexam=
ine a change=2E Please visit

    https://gerrit=2Eopenvpn=2Enet/c/openvpn/=
+/2426?usp=3Demail

to look at the new patch set (#2)=2E

The following app=
rovals got outdated and were removed:
Code-Review-1 by Frank Lichtenheld


=
Change subject: CMake: add compiler and linker hardening flags
=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

CMake: add compiler and l=
inker hardening flags

Add the hardening flags that configure adds since co=
mmit fe4f98d8
("configure: add compiler and linker hardening flags") to the=
 CMake
build, so that CMake builds for Linux, the other Unix systems and
An=
droid get the flags that configure adds, where the toolchain accepts
them (=
_FORTIFY_SOURCE in Release only, see below):

  -D_FORTIFY_SOURCE=3D3 (or 2=
), in the Release configuration only
  -fstack-protector-strong
  -fstack-c=
lash-protection
  -fcf-protection=3Dfull (x86) or -mbranch-protection=3Dsta=
ndard (arm64)
  -Wl,-z,relro -Wl,-z,now
  -Wl,-z,noexecstack

-DENABLE_HARD=
ENING=3DOFF leaves them out, like --disable-hardening=2E
The checks are in =
contrib/cmake/hardening=2Ecmake, which CMakeLists=2Etxt
includes=2E

The ch=
ecks are the ones from configure: a flag is used if a small
program with a =
stack buffer and fortified libc calls compiles and
links with -Werror and w=
ith no "warning:" in the output=2E That catches
the GNU ld and lld warnings=
 about an unknown -z option=2E configure
rejects any output on stderr; here=
 FAIL_REGEX rejects any "warning:",
in the C locale (as check_linker_flag()=
 does) because GNU ld
translates its warnings=2E check_linker_flag() itself=
 is not used: it
needs CMake 3=2E18, and it accepts -Wl,-z,bogus with GNU l=
d 2=2E47 and
lld, as it only looks for the flag as written followed by "ign=
ored"=2E
The -fcf-protection and -mbranch-protection rules (left to the use=
r
if CC or the C flags already set them, x86 and arm64 only) are the
same=
=2E As in configure, the checks run on every configure, because
their resul=
t depends on the flags=2E try_compile() compiles with -c
before linking, so=
 the clang behaviour fixed for configure in 5e09c18a
does not come up here=
=2E

The accepted flags go in front of CMAKE_C_FLAGS, CMAKE_C_FLAGS_RELEASE=

(for _FORTIFY_SOURCE) and CMAKE_*_LINKER_FLAGS, so options set there by
th=
e user take precedence=2E A _FORTIFY_SOURCE setting in CMAKE_C_FLAGS
comes =
before the Release flags in the build, so the check sees it
first: with -U_=
FORTIFY_SOURCE or another level the flag is left out,
and with the same lev=
el it only repeats the define=2E

_FORTIFY_SOURCE goes into CMAKE_C_FLAGS_R=
ELEASE only, and all checks
use the Release flags: glibc warns about _FORTI=
FY_SOURCE without
optimization (Debug, or no build type), and the ASAN conf=
iguration
must not have it=2E RelWithDebInfo and MinSizeRel do not get it, =
because
the checks do not see their flags: an -O0 there would break a
USE_W=
ERROR build=2E In configure it depends on the optimization in
CFLAGS instea=
d=2E The Android NDK adds -D_FORTIFY_SOURCE=3D2 itself=2E

Windows builds d=
o not change=2E MSVC has its own flags=2E MinGW is left
alone as in configu=
re: there -fstack-protector-strong links, but the
executable then imports l=
ibssp-0=2Edll (gcc 13 and mingw-w64 11 on
Ubuntu 24=2E04), and the PE linke=
r has no -z options=2E

Tested on Manjaro (Arch based; gcc 16, clang 23, GN=
U ld and lld,
cmake 4=2E4), Ninja Multi-Config and single-config Ninja:
- t=
he Release, Debug and ASAN builds with USE_WERROR have no new
  warnings (t=
he gcc ASAN build fails on master too: -Wsign-conversion
  in proto=2Ec and=
 ssl_verify_openssl=2Ec)
- ctest passes
- the Release binary has GNU_RELRO,=
 BIND_NOW, a non-executable stack,
  a stack protector and fortified calls
=
- -U_FORTIFY_SOURCE, -O0 in the Release flags and -fsanitize=3Daddress
  dr=
op _FORTIFY_SOURCE, also when changed in an existing build
  directory
- -f=
no-stack-protector, -Wl,-z,lazy and -fcf-protection=3Dbranch from
  the use=
r take precedence
- a -z option that the linker only warns about is rejecte=
d, with GNU
  ld (also in a German locale) and with lld

Compared with mast=
er, with gcc and clang, Release and Debug, there are
no new warnings and ct=
est passes on:
- Ubuntu 24=2E04 (cmake 3=2E28) and Debian 12 (cmake 3=2E25)=
, with
  USE_WERROR
- Alpine 3=2E22 (musl), without USE_WERROR, because mas=
ter does not
  build there with it

Also tested:
- cmake 3=2E14=2E7 on Ubun=
tu 24=2E04, with BUILD_TESTING=3DOFF because the
  unit tests use cmake_pat=
h()
- Android arm64-v8a with NDK 28=2E2, using the command from the
  "andr=
oid" GitHub job: no warnings, as on master, for the default
  build type (R=
elWithDebInfo, which keeps the NDK's own
  -D_FORTIFY_SOURCE=3D2) and for R=
elease

Not tested: macOS, the BSDs, and MinGW (no change there)=2E

Assist=
ed-by: Claude Code:claude-opus-5-5
Change-Id: Ibd7347fbff1c491a78a4c7c78b57=
b47095e484f3
Signed-off-by: Aravind O R <aravindor@gmail=2Ecom>
---
M CMake=
Lists=2Etxt
A contrib/cmake/hardening=2Ecmake
2 files changed, 150 insertio=
ns(+), 0 deletions(-)


  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openv=
pn refs/changes/26/2426/2

diff --git a/CMakeLists=2Etxt b/CMakeLists=2Etxt=

index d9a0369=2E=2Eb655d9a 100644
--- a/CMakeLists=2Etxt
+++ b/CMakeLists=
=2Etxt
@@ -40,6 +40,7 @@
 option(ENABLE_LZO "BUILD with lzo" ON)
 option(EN=
ABLE_PKCS11 "BUILD with pkcs11-helper" ON)
 option(USE_WERROR "Treat compil=
er warnings as errors (-Werror)" ON)
+option(ENABLE_HARDENING "Add compiler=
 and linker hardening flags (except on Windows)" ON)
 option(FAKE_ANDROID "=
Target Android but do not use actual cross compile/Android cmake to build f=
or simple compile checks on Linux")
 option(ENABLE_DEBUG "Enable building w=
ith debug" OFF)
 
@@ -131,6 +132,13 @@
     endif ()
 endif ()
 
+# Hardeni=
ng flags for GCC and Clang, see contrib/cmake/hardening=2Ecmake=2E
+# MSVC =
has its own above=2E MinGW is left alone as in configure: there
+# -fstack-=
protector-strong can make the executables depend on libssp-0=2Edll=2E
+if (=
ENABLE_HARDENING AND NOT WIN32)
+    include(${CMAKE_CURRENT_SOURCE_DIR}/co=
ntrib/cmake/hardening=2Ecmake)
+endif ()
+
 find_package(Python3 REQUIRED C=
OMPONENTS Interpreter)
 execute_process(
     COMMAND ${Python3_EXECUTABLE}=
 ${CMAKE_CURRENT_SOURCE_DIR}/contrib/cmake/parse-version=2Em4=2Epy ${CMAKE_=
CURRENT_SOURCE_DIR}/version=2Em4
diff --git a/contrib/cmake/hardening=2Ecma=
ke b/contrib/cmake/hardening=2Ecmake
new file mode 100644
index 0000000=2E=
=2E3587bed
--- /dev/null
+++ b/contrib/cmake/hardening=2Ecmake
@@ -0,0 +1,1=
42 @@
+#
+#  OpenVPN -- An application to securely tunnel IP networks
+#   =
          over a single UDP port, with support for SSL/TLS-based
+#        =
     session authentication and key exchange,
+#             packet encrypt=
ion, packet authentication, and
+#             packet compression=2E
+#
+# =
 Copyright (C) 2026 OpenVPN Inc <sales@openvpn=2Enet>
+#  Copyright (C) 202=
6 Aravind O R <aravindor@gmail=2Ecom>
+#
+#  This program is free software;=
 you can redistribute it and/or modify
+#  it under the terms of the GNU Ge=
neral Public License version 2
+#  as published by the Free Software Founda=
tion=2E
+#
+#  This program is distributed in the hope that it will be usef=
ul,
+#  but WITHOUT ANY WARRANTY; without even the implied warranty of
+#  =
MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE=2E  See the
+#  GNU Gen=
eral Public License for more details=2E
+#
+#  You should have received a c=
opy of the GNU General Public License along
+#  with this program; if not, =
see <https://www=2Egnu=2Eorg/licenses/>=2E
+#
+
+include(CheckCSourceCompil=
es)
+
+# Hardening flags for GCC and Clang: the same flags and checks as in=

+# configure=2Eac, see the comment there for why each flag is used or left=

+# out=2E CMakeLists=2Etxt includes this when ENABLE_HARDENING is ON, exce=
pt
+# on Windows=2E
+#
+# A flag is only used if a small program with a sta=
ck buffer and calls to
+# fortified libc functions still compiles and links=
 with -Werror and
+# without "warning:" in the output, which also catches l=
inker warnings
+# (GNU ld and lld only warn about an unknown -z option)=2E =
The checks run on
+# every configure, as the result depends on the flags=2E=
 The accepted flags
+# go in front of CMAKE_C_FLAGS and CMAKE_*_LINKER_FLAG=
S, so a choice made
+# there by the user (e=2Eg=2E -fno-stack-protector or =
-Wl,-z,lazy) takes
+# precedence; add_compile_options() and add_link_option=
s() would come
+# after it=2E _FORTIFY_SOURCE needs optimization and can hi=
de an overflow
+# from ASan, so it is only added to the Release flags, and =
all flags are
+# checked with those=2E
+function(check_hardening_flag kind =
flag prologue)
+    string(MAKE_C_IDENTIFIER "HARDENING${flag}" result)
+  =
  unset(${result} CACHE)
+    set(CMAKE_TRY_COMPILE_CONFIGURATION Release)
=
+    set(CMAKE_TRY_COMPILE_TARGET_TYPE EXECUTABLE)
+    set(c_flags "${HARD=
ENING_FORTIFY_FLAG} ${HARDENING_C_FLAGS}")
+    set(linker_flags "${HARDENI=
NG_LINKER_FLAGS}")
+    if (kind STREQUAL "ldflags")
+        string(APPEND=
 linker_flags " ${flag}")
+    else ()
+        string(APPEND c_flags " ${f=
lag}")
+    endif ()
+    set(CMAKE_C_FLAGS "-Werror ${c_flags} ${CMAKE_C_F=
LAGS}")
+    set(CMAKE_EXE_LINKER_FLAGS "${linker_flags} ${CMAKE_EXE_LINKER=
_FLAGS}")
+    # The warnings are translated, so check in the C locale like=

+    # check_linker_flag() does=2E
+    foreach (var LC_ALL LC_MESSAGES LA=
NG)
+        set(saved_${var} "$ENV{${var}}")
+        set(ENV{${var}} C)
+=
    endforeach ()
+    check_c_source_compiles("${prologue}
+#include <stdi=
o=2Eh>
+#include <string=2Eh>
+int main(int argc, char **argv)
+{
+    char=
 buf[16];
+    snprintf(buf, sizeof(buf), \"%s\", argv[0]);
+    memcpy(buf=
, argv[0], (size_t)argc);
+    return buf[0];
+}" ${result} FAIL_REGEX "war=
ning:")
+    foreach (var LC_ALL LC_MESSAGES LANG)
+        set(ENV{${var}}=
 "${saved_${var}}")
+    endforeach ()
+    if (${result})
+        if (kin=
d STREQUAL "fortify")
+            set(HARDENING_FORTIFY_FLAG "${flag}" PAR=
ENT_SCOPE)
+        elseif (kind STREQUAL "ldflags")
+            set(HARDE=
NING_LINKER_FLAGS "${HARDENING_LINKER_FLAGS} ${flag}" PARENT_SCOPE)
+      =
  else ()
+            set(HARDENING_C_FLAGS "${HARDENING_C_FLAGS} ${flag}"=
 PARENT_SCOPE)
+        endif ()
+    endif ()
+endfunction()
+
+set(HARDEN=
ING_C_FLAGS "")
+set(HARDENING_FORTIFY_FLAG "")
+set(HARDENING_LINKER_FLAGS=
 "")
+# Level 3 needs GCC 12 or clang 9, so fall back to 2=2E Not added whe=
n
+# the flags already set another level or -U_FORTIFY_SOURCE, or for ASan=
=2E
+foreach (level 3 2)
+    check_hardening_flag(fortify -D_FORTIFY_SOURC=
E=3D${level} "
+#if !defined(_FORTIFY_SOURCE) || _FORTIFY_SOURCE !=3D ${lev=
el}
+#error _FORTIFY_SOURCE is set elsewhere
+#endif
+#if defined(__SANITIZ=
E_ADDRESS__)
+#error ASan build
+#elif defined(__has_feature)
+#if __has_fe=
ature(address_sanitizer)
+#error ASan build
+#endif
+#endif")
+    if (HARD=
ENING_FORTIFY_FLAG)
+        break ()
+    endif ()
+endforeach ()
+check_h=
ardening_flag(cflags -fstack-protector-strong "")
+check_hardening_flag(cfl=
ags -fstack-clash-protection "")
+# As in configure: left to the user if CC=
 or the C flags already set
+# them, and each only tried on x86 or arm64=2E=

+set(user_c_flags "${CMAKE_C_COMPILER_ARG1} ${CMAKE_C_FLAGS}")
+foreach (c=
onfig ${CMAKE_CONFIGURATION_TYPES} ${CMAKE_BUILD_TYPE})
+    string(TOUPPER=
 "${config}" config)
+    string(APPEND user_c_flags " ${CMAKE_C_FLAGS_${co=
nfig}}")
+endforeach ()
+if (user_c_flags MATCHES "-fcf-protection")
+    m=
essage(STATUS "Not adding -fcf-protection=3Dfull, set by the user")
+else (=
)
+    check_hardening_flag(cflags -fcf-protection=3Dfull "
+#if !defined(_=
_x86_64__) && !defined(__i386__)
+#error not x86
+#endif")
+endif ()
+if (u=
ser_c_flags MATCHES "-mbranch-protection")
+    message(STATUS "Not adding =
-mbranch-protection=3Dstandard, set by the user")
+else ()
+    check_harde=
ning_flag(cflags -mbranch-protection=3Dstandard "
+#if !defined(__aarch64__=
)
+#error not arm64
+#endif")
+endif ()
+check_hardening_flag(ldflags -Wl,-=
z,relro "")
+check_hardening_flag(ldflags -Wl,-z,now "")
+check_hardening_f=
lag(ldflags -Wl,-z,noexecstack "")
+string(STRIP "${HARDENING_C_FLAGS}" HAR=
DENING_C_FLAGS)
+string(STRIP "${HARDENING_LINKER_FLAGS}" HARDENING_LINKER_=
FLAGS)
+message(STATUS "Hardening flags: ${HARDENING_C_FLAGS}; Release conf=
iguration only: ${HARDENING_FORTIFY_FLAG}; linker: ${HARDENING_LINKER_FLAGS=
}")
+set(CMAKE_C_FLAGS "${HARDENING_C_FLAGS} ${CMAKE_C_FLAGS}")
+set(CMAKE_=
C_FLAGS_RELEASE "${HARDENING_FORTIFY_FLAG} ${CMAKE_C_FLAGS_RELEASE}")
+fore=
ach (type EXE SHARED MODULE)
+    set(CMAKE_${type}_LINKER_FLAGS "${HARDENI=
NG_LINKER_FLAGS} ${CMAKE_${type}_LINKER_FLAGS}")
+endforeach ()

-- 
To vie=
w, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2426?usp=3Demail
To uns=
ubscribe, or for help writing mail filters, visit https://gerrit=2Eopenvpn=
=2Enet/settings?usp=3Demail

Gerrit-MessageType: newpatchset
Gerrit-Project=
: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Ibd7347fbff1c491a78a4c7c7=
8b57b47095e484f3
Gerrit-Change-Number: 2426
Gerrit-PatchSet: 2
Gerrit-Owner=
: Aravind O R <aravindor@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-o=
penvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Frank Lichtenheld <frank@lichtenheld=
=2Ecom>
Gerrit-CC: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit-CC: openvp=
n-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Aravind=
 O R <aravindor@gmail=2Ecom>
Gerrit-Attention: Arne Schwabe <arne-openvpn@r=
fc2549=2Eorg>
Gerrit-Attention: Frank Lichtenheld <frank@lichtenheld=2Ecom>=


--jdfDHbeT9ok=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Aravind O R, Arne Schwabe, Frank Lichtenheld=2E </p>
=
<p>Aravind O R <strong>uploaded patch set #2</strong> to this change=2E</p>=
<p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2426?usp=3Demail">=
View Change</a></p><p>The following approvals got outdated and were removed=
:
Code-Review-1 by Frank Lichtenheld</p><pre class=3D"blocks" style=3D"font=
-family: monospace,monospace; white-space: pre-wrap;">CMake: add compiler a=
nd linker hardening flags<br><br>Add the hardening flags that configure add=
s since commit fe4f98d8<br>(&quot;configure: add compiler and linker harden=
ing flags&quot;) to the CMake<br>build, so that CMake builds for Linux, the=
 other Unix systems and<br>Android get the flags that configure adds, where=
 the toolchain accepts<br>them (_FORTIFY_SOURCE in Release only, see below)=
:<br><br>  -D_FORTIFY_SOURCE=3D3 (or 2), in the Release configuration only<=
br>  -fstack-protector-strong<br>  -fstack-clash-protection<br>  -fcf-prote=
ction=3Dfull (x86) or -mbranch-protection=3Dstandard (arm64)<br>  -Wl,-z,re=
lro -Wl,-z,now<br>  -Wl,-z,noexecstack<br><br>-DENABLE_HARDENING=3DOFF leav=
es them out, like --disable-hardening=2E<br>The checks are in contrib/cmake=
/hardening=2Ecmake, which CMakeLists=2Etxt<br>includes=2E<br><br>The checks=
 are the ones from configure: a flag is used if a small<br>program with a s=
tack buffer and fortified libc calls compiles and<br>links with -Werror and=
 with no &quot;warning:&quot; in the output=2E That catches<br>the GNU ld a=
nd lld warnings about an unknown -z option=2E configure<br>rejects any outp=
ut on stderr; here FAIL_REGEX rejects any &quot;warning:&quot;,<br>in the C=
 locale (as check_linker_flag() does) because GNU ld<br>translates its warn=
ings=2E check_linker_flag() itself is not used: it<br>needs CMake 3=2E18, a=
nd it accepts -Wl,-z,bogus with GNU ld 2=2E47 and<br>lld, as it only looks =
for the flag as written followed by &quot;ignored&quot;=2E<br>The -fcf-prot=
ection and -mbranch-protection rules (left to the user<br>if CC or the C fl=
ags already set them, x86 and arm64 only) are the<br>same=2E As in configur=
e, the checks run on every configure, because<br>their result depends on th=
e flags=2E try_compile() compiles with -c<br>before linking, so the clang b=
ehaviour fixed for configure in 5e09c18a<br>does not come up here=2E<br><br=
>The accepted flags go in front of CMAKE_C_FLAGS, CMAKE_C_FLAGS_RELEASE<br>=
(for _FORTIFY_SOURCE) and CMAKE_*_LINKER_FLAGS, so options set there by<br>=
the user take precedence=2E A _FORTIFY_SOURCE setting in CMAKE_C_FLAGS<br>c=
omes before the Release flags in the build, so the check sees it<br>first: =
with -U_FORTIFY_SOURCE or another level the flag is left out,<br>and with t=
he same level it only repeats the define=2E<br><br>_FORTIFY_SOURCE goes int=
o CMAKE_C_FLAGS_RELEASE only, and all checks<br>use the Release flags: glib=
c warns about _FORTIFY_SOURCE without<br>optimization (Debug, or no build t=
ype), and the ASAN configuration<br>must not have it=2E RelWithDebInfo and =
MinSizeRel do not get it, because<br>the checks do not see their flags: an =
-O0 there would break a<br>USE_WERROR build=2E In configure it depends on t=
he optimization in<br>CFLAGS instead=2E The Android NDK adds -D_FORTIFY_SOU=
RCE=3D2 itself=2E<br><br>Windows builds do not change=2E MSVC has its own f=
lags=2E MinGW is left<br>alone as in configure: there -fstack-protector-str=
ong links, but the<br>executable then imports libssp-0=2Edll (gcc 13 and mi=
ngw-w64 11 on<br>Ubuntu 24=2E04), and the PE linker has no -z options=2E<br=
><br>Tested on Manjaro (Arch based; gcc 16, clang 23, GNU ld and lld,<br>cm=
ake 4=2E4), Ninja Multi-Config and single-config Ninja:<br>- the Release, D=
ebug and ASAN builds with USE_WERROR have no new<br>  warnings (the gcc ASA=
N build fails on master too: -Wsign-conversion<br>  in proto=2Ec and ssl_ve=
rify_openssl=2Ec)<br>- ctest passes<br>- the Release binary has GNU_RELRO, =
BIND_NOW, a non-executable stack,<br>  a stack protector and fortified call=
s<br>- -U_FORTIFY_SOURCE, -O0 in the Release flags and -fsanitize=3Daddress=
<br>  drop _FORTIFY_SOURCE, also when changed in an existing build<br>  dir=
ectory<br>- -fno-stack-protector, -Wl,-z,lazy and -fcf-protection=3Dbranch =
from<br>  the user take precedence<br>- a -z option that the linker only wa=
rns about is rejected, with GNU<br>  ld (also in a German locale) and with =
lld<br><br>Compared with master, with gcc and clang, Release and Debug, the=
re are<br>no new warnings and ctest passes on:<br>- Ubuntu 24=2E04 (cmake 3=
=2E28) and Debian 12 (cmake 3=2E25), with<br>  USE_WERROR<br>- Alpine 3=2E2=
2 (musl), without USE_WERROR, because master does not<br>  build there with=
 it<br><br>Also tested:<br>- cmake 3=2E14=2E7 on Ubuntu 24=2E04, with BUILD=
_TESTING=3DOFF because the<br>  unit tests use cmake_path()<br>- Android ar=
m64-v8a with NDK 28=2E2, using the command from the<br>  &quot;android&quot=
; GitHub job: no warnings, as on master, for the default<br>  build type (R=
elWithDebInfo, which keeps the NDK&#39;s own<br>  -D_FORTIFY_SOURCE=3D2) an=
d for Release<br><br>Not tested: macOS, the BSDs, and MinGW (no change ther=
e)=2E<br><br>Assisted-by: Claude Code:claude-opus-5-5<br>Change-Id: Ibd7347=
fbff1c491a78a4c7c78b57b47095e484f3<br>Signed-off-by: Aravind O R &lt;aravin=
dor@gmail=2Ecom&gt;<br>---<br>M CMakeLists=2Etxt<br>A contrib/cmake/hardeni=
ng=2Ecmake<br>2 files changed, 150 insertions(+), 0 deletions(-)<br><br></p=
re><pre class=3D"blocks" style=3D"font-family: monospace,monospace; white-s=
pace: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/c=
hanges/26/2426/2</pre><pre style=3D"font-family: monospace,monospace; white=
-space: pre-wrap;"><span>diff --git a/CMakeLists=2Etxt b/CMakeLists=2Etxt</=
span><br><span>index d9a0369=2E=2Eb655d9a 100644</span><br><span>--- a/CMak=
eLists=2Etxt</span><br><span>+++ b/CMakeLists=2Etxt</span><br><span>@@ -40,=
6 +40,7 @@</span><br><span> option(ENABLE_LZO &quot;BUILD with lzo&quot; ON=
)</span><br><span> option(ENABLE_PKCS11 &quot;BUILD with pkcs11-helper&quot=
; ON)</span><br><span> option(USE_WERROR &quot;Treat compiler warnings as e=
rrors (-Werror)&quot; ON)</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+option(ENABLE_HARDENING &quot;Add compiler and linker hardening flags=
 (except on Windows)&quot; ON)</span><br><span> option(FAKE_ANDROID &quot;T=
arget Android but do not use actual cross compile/Android cmake to build fo=
r simple compile checks on Linux&quot;)</span><br><span> option(ENABLE_DEBU=
G &quot;Enable building with debug&quot; OFF)</span><br><span> </span><br><=
span>@@ -131,6 +132,13 @@</span><br><span>     endif ()</span><br><span> en=
dif ()</span><br><span> </span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+# Hardening flags for GCC and Clang, see contrib/cmake/hardening=2Ecma=
ke=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+# MSVC has its=
 own above=2E MinGW is left alone as in configure: there</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+# -fstack-protector-strong can make th=
e executables depend on libssp-0=2Edll=2E</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+if (ENABLE_HARDENING AND NOT WIN32)</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    include(${CMAKE_CURRENT_SOURCE_DI=
R}/contrib/cmake/hardening=2Ecmake)</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+endif ()</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+</span><br><span> find_package(Python3 REQUIRED COMPONENTS Interpreter=
)</span><br><span> execute_process(</span><br><span>     COMMAND ${Python3_=
EXECUTABLE} ${CMAKE_CURRENT_SOURCE_DIR}/contrib/cmake/parse-version=2Em4=2E=
py ${CMAKE_CURRENT_SOURCE_DIR}/version=2Em4</span><br><span>diff --git a/co=
ntrib/cmake/hardening=2Ecmake b/contrib/cmake/hardening=2Ecmake</span><br><=
span>new file mode 100644</span><br><span>index 0000000=2E=2E3587bed</span>=
<br><span>--- /dev/null</span><br><span>+++ b/contrib/cmake/hardening=2Ecma=
ke</span><br><span>@@ -0,0 +1,142 @@</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+#</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#=
  OpenVPN -- An application to securely tunnel IP networks</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+#             over a single UDP port=
, with support for SSL/TLS-based</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+#             session authentication and key exchange,</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+#             packet encryp=
tion, packet authentication, and</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+#             packet compression=2E</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+#</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+#  Copyright (C) 2026 OpenVPN Inc &lt;sales@openvpn=2Enet&gt;</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+#  Copyright (C) 2026 =
Aravind O R &lt;aravindor@gmail=2Ecom&gt;</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+#</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+#  This program is free software; you can redistribute it and/or modify=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#  it under the ter=
ms of the GNU General Public License version 2</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+#  as published by the Free Software Foundation=
=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+#  This program is distributed in =
the hope that it will be useful,</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+#  but WITHOUT ANY WARRANTY; without even the implied warranty=
 of</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#  MERCHANTABILI=
TY or FITNESS FOR A PARTICULAR PURPOSE=2E  See the</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+#  GNU General Public License for more detai=
ls=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+#  You should have received a co=
py of the GNU General Public License along</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+#  with this program; if not, see &lt;https://www=2E=
gnu=2Eorg/licenses/&gt;=2E</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+#</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+include(CheckCSourceCompiles)<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+# Hardening flags for GCC and Clang: th=
e same flags and checks as in</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+# configure=2Eac, see the comment there for why each flag is used=
 or left</span><br><span style=3D"color: hsl(120, 100%, 40%);">+# out=2E CM=
akeLists=2Etxt includes this when ENABLE_HARDENING is ON, except</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+# on Windows=2E</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+#</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+# A flag is only used if a small program with a stac=
k buffer and calls to</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+# fortified libc functions still compiles and links with -Werror and</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+# without &quot;warning:=
&quot; in the output, which also catches linker warnings</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+# (GNU ld and lld only warn about an u=
nknown -z option)=2E The checks run on</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+# every configure, as the result depends on the flags=2E=
 The accepted flags</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
# go in front of CMAKE_C_FLAGS and CMAKE_*_LINKER_FLAGS, so a choice made</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+# there by the user (=
e=2Eg=2E -fno-stack-protector or -Wl,-z,lazy) takes</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+# precedence; add_compile_options() and a=
dd_link_options() would come</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+# after it=2E _FORTIFY_SOURCE needs optimization and can hide an o=
verflow</span><br><span style=3D"color: hsl(120, 100%, 40%);">+# from ASan,=
 so it is only added to the Release flags, and all flags are</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+# checked with those=2E</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+function(check_hardening_flag =
kind flag prologue)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    string(MAKE_C_IDENTIFIER &quot;HARDENING${flag}&quot; result)</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    unset(${result} CACHE)</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    set(CMAKE_TRY_COMP=
ILE_CONFIGURATION Release)</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    set(CMAKE_TRY_COMPILE_TARGET_TYPE EXECUTABLE)</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    set(c_flags &quot;${HARDENING_FORT=
IFY_FLAG} ${HARDENING_C_FLAGS}&quot;)</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    set(linker_flags &quot;${HARDENING_LINKER_FLAGS}&quot=
;)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (kind STRE=
QUAL &quot;ldflags&quot;)</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+        string(APPEND linker_flags &quot; ${flag}&quot;)</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    else ()</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+        string(APPEND c_flags &quot; ${f=
lag}&quot;)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    endi=
f ()</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    set(CMAKE_C=
_FLAGS &quot;-Werror ${c_flags} ${CMAKE_C_FLAGS}&quot;)</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    set(CMAKE_EXE_LINKER_FLAGS &quot;${=
linker_flags} ${CMAKE_EXE_LINKER_FLAGS}&quot;)</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    # The warnings are translated, so check in t=
he C locale like</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 # check_linker_flag() does=2E</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    foreach (var LC_ALL LC_MESSAGES LANG)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        set(saved_${var} &quot;$ENV{${var=
}}&quot;)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        se=
t(ENV{${var}} C)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 endforeach ()</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    c=
heck_c_source_compiles(&quot;${prologue}</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+#include &lt;stdio=2Eh&gt;</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+#include &lt;string=2Eh&gt;</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+int main(int argc, char **argv)</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    char buf[16];</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    snprintf(buf, sizeof(buf), \&quot;%s\&quot;=
, argv[0]);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    memc=
py(buf, argv[0], (size_t)argc);</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    return buf[0];</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+}&quot; ${result} FAIL_REGEX &quot;warning:&quot;)</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    foreach (var LC_ALL LC_MESSAG=
ES LANG)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        set=
(ENV{${var}} &quot;${saved_${var}}&quot;)</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    endforeach ()</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    if (${result})</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+        if (kind STREQUAL &quot;fortify&quot;)</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+            set(HARDENING_FOR=
TIFY_FLAG &quot;${flag}&quot; PARENT_SCOPE)</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+        elseif (kind STREQUAL &quot;ldflags&quot;)<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+            set(HARD=
ENING_LINKER_FLAGS &quot;${HARDENING_LINKER_FLAGS} ${flag}&quot; PARENT_SCO=
PE)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        else ()<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+            set(HARD=
ENING_C_FLAGS &quot;${HARDENING_C_FLAGS} ${flag}&quot; PARENT_SCOPE)</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+        endif ()</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    endif ()</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+endfunction()</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+set(HARDENING_C_FLAGS &quot;&quot;)</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+set(HARDENING_FORTIFY_FLAG &quot;&quot;)</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+set(HARDENING_LINKER_FL=
AGS &quot;&quot;)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+# =
Level 3 needs GCC 12 or clang 9, so fall back to 2=2E Not added when</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+# the flags already set an=
other level or -U_FORTIFY_SOURCE, or for ASan=2E</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+foreach (level 3 2)</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    check_hardening_flag(fortify -D_FORTIFY_SO=
URCE=3D${level} &quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+#if !defined(_FORTIFY_SOURCE) || _FORTIFY_SOURCE !=3D ${level}</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+#error _FORTIFY_SOURCE is set=
 elsewhere</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#endif</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+#if defined(__SANITIZE=
_ADDRESS__)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#error A=
San build</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#elif defi=
ned(__has_feature)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#=
if __has_feature(address_sanitizer)</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+#error ASan build</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+#endif</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+#endif&quot;)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    i=
f (HARDENING_FORTIFY_FLAG)</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+        break ()</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    endif ()</span><br><span style=3D"color: hsl(120, 100%, 40%);">+end=
foreach ()</span><br><span style=3D"color: hsl(120, 100%, 40%);">+check_har=
dening_flag(cflags -fstack-protector-strong &quot;&quot;)</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+check_hardening_flag(cflags -fstack-c=
lash-protection &quot;&quot;)</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+# As in configure: left to the user if CC or the C flags already =
set</span><br><span style=3D"color: hsl(120, 100%, 40%);">+# them, and each=
 only tried on x86 or arm64=2E</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+set(user_c_flags &quot;${CMAKE_C_COMPILER_ARG1} ${CMAKE_C_FLAGS}=
&quot;)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+foreach (con=
fig ${CMAKE_CONFIGURATION_TYPES} ${CMAKE_BUILD_TYPE})</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    string(TOUPPER &quot;${config}&quot; =
config)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    string(A=
PPEND user_c_flags &quot; ${CMAKE_C_FLAGS_${config}}&quot;)</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+endforeach ()</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+if (user_c_flags MATCHES &quot;-fcf-prote=
ction&quot;)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    mes=
sage(STATUS &quot;Not adding -fcf-protection=3Dfull, set by the user&quot;)=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+else ()</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    check_hardening_flag(cflags=
 -fcf-protection=3Dfull &quot;</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+#if !defined(__x86_64__) &amp;&amp; !defined(__i386__)</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+#error not x86</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+#endif&quot;)</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+endif ()</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+if (user_c_flags MATCHES &quot;-mbranch-protection&=
quot;)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    message(S=
TATUS &quot;Not adding -mbranch-protection=3Dstandard, set by the user&quot=
;)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+else ()</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    check_hardening_flag(cfla=
gs -mbranch-protection=3Dstandard &quot;</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+#if !defined(__aarch64__)</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+#error not arm64</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+#endif&quot;)</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+endif ()</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+check_hardening_flag(ldflags -Wl,-z,relro &quot;&quot;)</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+check_hardening_flag(ldflags -Wl=
,-z,now &quot;&quot;)</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+check_hardening_flag(ldflags -Wl,-z,noexecstack &quot;&quot;)</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+string(STRIP &quot;${HARDENING_=
C_FLAGS}&quot; HARDENING_C_FLAGS)</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+string(STRIP &quot;${HARDENING_LINKER_FLAGS}&quot; HARDENING_=
LINKER_FLAGS)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+messag=
e(STATUS &quot;Hardening flags: ${HARDENING_C_FLAGS}; Release configuration=
 only: ${HARDENING_FORTIFY_FLAG}; linker: ${HARDENING_LINKER_FLAGS}&quot;)<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+set(CMAKE_C_FLAGS &q=
uot;${HARDENING_C_FLAGS} ${CMAKE_C_FLAGS}&quot;)</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+set(CMAKE_C_FLAGS_RELEASE &quot;${HARDENING_FO=
RTIFY_FLAG} ${CMAKE_C_FLAGS_RELEASE}&quot;)</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+foreach (type EXE SHARED MODULE)</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    set(CMAKE_${type}_LINKER_FLAGS &qu=
ot;${HARDENING_LINKER_FLAGS} ${CMAKE_${type}_LINKER_FLAGS}&quot;)</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+endforeach ()</span><br></pre=
><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/24=
26?usp=3Demail">change 2426</a>=2E To unsubscribe, or for help writing mail=
 filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Dem=
ail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/Emai=
lMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eor=
g/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet=
/c/openvpn/+/2426?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Cha=
nge"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: newpat=
chset </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<d=
iv style=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"displ=
ay:none"> Gerrit-Change-Id: Ibd7347fbff1c491a78a4c7c78b57b47095e484f3 </div=
>
<div style=3D"display:none"> Gerrit-Change-Number: 2426 </div>
<div style=
=3D"display:none"> Gerrit-PatchSet: 2 </div>
<div style=3D"display:none"> G=
errit-Owner: Aravind O R &lt;aravindor@gmail=2Ecom&gt; </div>
<div style=3D=
"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eor=
g&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Frank Lichtenhel=
d &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerri=
t-CC: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div style=3D"dis=
play:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=
=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Aravind O =
R &lt;aravindor@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-=
Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div styl=
e=3D"display:none"> Gerrit-Attention: Frank Lichtenheld &lt;frank@lichtenhe=
ld=2Ecom&gt; </div>

</body></html>
--jdfDHbeT9ok=--


--===============8841232496218517553==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============8841232496218517553==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============8841232496218517553==--

