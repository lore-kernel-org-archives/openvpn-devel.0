Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA003606A32C
	for <openvpn-devel@archiver.kernel.org>; Fri,  4 Dec 2026 12:52:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=U6apbsk+;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=fshqAN0f;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=ZNkzMjZG;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=HGum/26W
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ItxroACYSeN6O7ez04ZjF1cN1O/MbcTL1nBLecYboqc=; b=U6apbsk+Md8NybkVjNzmdFQeq+
	CgM0oBVmZK+PPKPcC2qBTTwh2qqNTDgaFDil2amn9uijWY57QQ95Q4iM+T8FPZgOeXrWoj7ijLDsO
	EuWYDnmcCyjsxXBSoPm2IsPIWX7PW9aVV1Dd7nQY9Jk9jwhtQaFTUbYd1Hm7VTdOGlAY=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xZSlj-000000006xX-06py;
	Fri, 04 Dec 2026 12:52:07 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xZSlh-000000006xI-28zz
 for openvpn-devel@lists.sourceforge.net;
 Fri, 04 Dec 2026 12:52:05 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=wu7/CSWCfVRusbI2nyOPfM0n6/SIDaQDrvutpohTD3Q=; b=fshqAN0f8skgzBb1K3Z8EoMIOE
 5eVWFG3c+G+mqGuy/pyAQe1WtLCBPwFz5Sy7oD9mQYnFNhzaMTH77j2tmzYcAAKfoj9LEO0XJTzAU
 /iyYUkCm152oFbLg0FaGHW9/ypQaFHvbZkA1plJFKiDEv5h9HipMu1zMML/WEijb4dzM=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=wu7/CSWCfVRusbI2nyOPfM0n6/SIDaQDrvutpohTD3Q=; b=ZNkzMjZGlkhVPIMMxR2Cu+13rs
 AAK2hMffLRBQsDM5AxGmovK1cxu7AR1qExHHqyS3E/3qgO3M30f2bf/F02NcZEFtlpd2drwYj9JaG
 sNuJ6xUHJyvbLVexwjFysnz4ieO00Ofa3uzqHXMxcWiW4KxKix5uJQLelgEhfEaPehsA=;
Received: from mail-wm1-f52.google.com ([209.85.128.52])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xZSle-000000001Ur-38q0 for openvpn-devel@lists.sourceforge.net;
 Fri, 04 Dec 2026 12:52:05 +0000
Received: by mail-wm1-f52.google.com with SMTP id
 5b1f17b1804b1-4ba013938d7so7708075e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 04 Dec 2026 04:52:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796388716; x=1796993516; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=wu7/CSWCfVRusbI2nyOPfM0n6/SIDaQDrvutpohTD3Q=;
 b=HGum/26Wf24AZv6+sfGD3XG05QiM2oPeDwPAG+knX8pT8aAb4mfMLdVg/ZlcmyqCZq
 7cqRYOU8Ij1iYUIz7nc/7cIzcCUTjG3rGda4d9J0P/RsFu2f2JKr7Jg3R34bozLyXyrc
 goT6XBEWFLL961mSZg89QDcl4PkGK70SwJedcJEsk/9m+Ulj3is9WO13wyXk4m3PhQF5
 Mt+EQUgfDMKuz93eybOTCrt6Pqx/gabgcPjbvHAOq+YfVXsC/2qTd5JmCqXiFNmsFPMs
 1EvTMZq/Yj4Nw7L4jh2AFvbhOCM9+LoxQqujtDffUI+D2EFau+u2UDHe0xaDk7+RLjY/
 QINQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796388716; x=1796993516;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=wu7/CSWCfVRusbI2nyOPfM0n6/SIDaQDrvutpohTD3Q=;
 b=zUzHykjGur1djUmp3Q16WXSX5QH9zbAALqpOEyX/OX/UwRgctICnjkmwYDnqUuMsow
 c6MgNJkwAAqf9yxuc21MFqN0CY+avnNZW/eODHcbb+JYq9nPJKJO9s3OghsiQNFrigVf
 jEMhhj8dxOZOfXUcd1sqD/t+facWDt9UK4D+qI/bsaNv2B/8Kajcc00Vry7flDljoNhI
 X3e+0T4yM23qsndn/vu6B50xvJ411DhdxwOda40qPAYRLwz+d4oja8J5NDtyUau8Obn4
 5Be8LOIVQjKacqKKtEk/HC4AzpDuaAz01BJ6mWBaJ0Vr/4lOBKMY8jrXzfumqmNYAFcj
 pkTw==
X-Gm-Message-State: APuU4Z/Kc8vj4i5bGZuQxN7hCknV8C1kdjc+X87mhsNgUZ0jXoUUm095
 o9DdA8tNFBW6si82deC2m7xmbChlTwH6jVWbT+ZRAwTFUYRIu6G7cmvPw5zeaAYUL5OGpIAGx+R
 SIKWodsuR9w7nLDdL4JUNbN7G+pYuURH9Q0lC0MRzttgbwXxAckDXR8282rebrt98iZ4pTuvtrB
 EVnL1FNw==
X-Gm-Gg: AZFdTZeaaQ1Rm5CgxOwszCn9SL2T61AN8vxq4ASbvuUAXgUsh2eSWLP8H3OdKvJ7QPJ
 0obgZdvgbABH4cr5HPaycULYGnFoafchy4Ktr0/egE0Vh8UMJs1CXvB8MlSd5vryQecsGktJ0gF
 5ovl2nTAOIo9dZB9toGQvUHq1IlTyT7Fwij/bk+bupWa+bpl6mLLxEfNcHp6fnCt8hrKcGPeeyR
 3NXNrp7e+DiWI/zSeeHwSh9k0fC1cTDrQ0A2pQkZrLznLSwe612sHOTJvSLRiBzegZl7FflyJbh
 aQtbUvPDFDiuxUyvpgWlXCisCqcR5TGSwP5Eh3ZSmbJjv6sX03xTCBf4aSDw1XPzRH9a3A3tv+3
 Dmuve16PXsecjqiaxUJMiOgld36BcHx8BjpcYYamrgMxmCDRY2eBSrhxHUYAPfBYMsFUokMfLbm
 bG1W1r56E/QFZWsUBY7FoBCO01zGMOPaoGDBlMbkzqiEXTlXrm4SOmDLLgjEX3GBnZq+iCDgQki
 16Bs+aiNx2Pvt39jqq/mAS5H4LgEE1HYwMYRmusm7+fKdKQTK1bkfqv6ACeqB78rDDrQODo3nhS
 dbnInqcfVBw/jrgyzboT+TRWBogScq/sgPiyc9mV1vES1hhPN5BevxFzALQGt9ZNqSiC61hOahU
 hjm0f6xXXb9POiD87Mr+Fp2/tpLmCpImM4o2lc0ojtoITQU0JI1+qtLBGYwSSs3L9G0avuDZnaL
 Wm0WiM8NCx+jUIlQ==
X-Received: by 2002:a05:600c:628b:b0:4bb:e92c:f0ec with SMTP id
 5b1f17b1804b1-4bbeb8dc4b0mr35325475e9.19.1796388715764; 
 Fri, 04 Dec 2026 04:51:55 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d1738cfb63sm5503320f8f.37.2026.12.04.04.51.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 04:51:55 -0800 (PST)
X-Google-Original-From: "Aravind O R (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 4 Dec 2026 12:51:53 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>,
 Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 5
X-Gerrit-Change-Id: I8fe2cbeadde3bad2185c4cee824ed2fe307e29e2
X-Gerrit-Change-Number: 2213
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2213?usp=email>
X-Gerrit-Commit: 3335c4043ec484bfb80908799045afde7b3bc80d
In-Reply-To: <gerrit.1794933726000.I8fe2cbeadde3bad2185c4cee824ed2fe307e29e2@gerrit.openvpn.net>
References: <gerrit.1794933726000.I8fe2cbeadde3bad2185c4cee824ed2fe307e29e2@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk0OTMzNzI2MDAwLkk4ZmUyY2JlYWRkZTNiYWQyMTg1YzRjZWU4MjRlZDJmZTMwN2UyOWUyQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <b6d72f58175a26e115318d21150f09df990d6310-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xZSle-000000001Ur-38q0
Subject: [Openvpn-devel] [M] Change in openvpn[master]: configure: add
 compiler and linker hardening flags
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
 openvpn-devel@lists.sourceforge.net, frank@lichtenheld.com
Cc: "Aravind O R \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============0623651464248864071=="
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============0623651464248864071==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="fJZCAJ4pSOE="; charset=UTF-8

--fJZCAJ4pSOE=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Aravind O R, Arne Schwabe, Frank Lich=
tenheld=2E

Hello Arne Schwabe, Frank Lichtenheld, 

I'd like you to reexam=
ine a change=2E Please visit

    https://gerrit=2Eopenvpn=2Enet/c/openvpn/=
+/2213?usp=3Demail

to look at the new patch set (#5)=2E

The following app=
rovals got outdated and were removed:
Build-Request+1 by Frank Lichtenheld,=
 Code-Review-1 by Frank Lichtenheld


Change subject: configure: add compil=
er and linker hardening flags
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E

configure: add compiler and linker hardening flags

The MS=
VC build already uses /sdl, /guard:cf and, for x86/x64 Release
builds, /CET=
COMPAT=2E A =2E/configure build only gets what the compiler
enables by defa=
ult or what is passed in CFLAGS and LDFLAGS=2E
Distribution packages get ha=
rdening flags from their build tools, but
self-built binaries and embedded =
builds often do not=2E Compiler defaults
differ too: on Ubuntu 24=2E04 a bu=
ild with gcc gets a stack protector and
BIND_NOW, the same build with clang=
 gets neither=2E

Add the run-time protections from the OpenSSF "Compiler O=
ptions
Hardening Guide for C and C++" that Fedora and Arch apply to all the=
ir
packages, and Debian with dpkg-buildflags hardening=3D+all, through buil=
d
flags or toolchain defaults, where the toolchain accepts them:

  -D_FORT=
IFY_SOURCE=3D3 (or 2)
  -fstack-protector-strong
  -fstack-clash-protection=

  -fcf-protection=3Dfull (x86) or -mbranch-protection=3Dstandard (arm64)
 =
 -Wl,-z,relro -Wl,-z,now
  -Wl,-z,noexecstack

-Wl,-z,noexecstack is the de=
fault for compiler output, but gold, and
GNU ld as built by Debian and Ubun=
tu, make the stack executable when an
object has no =2Enote=2EGNU-stack sec=
tion=2E

Of the distribution flags, -fexceptions is left out because openvp=
n
creates no threads, -Wl,--as-needed because it changes which libraries
ar=
e linked rather than protecting the code, and -pie because the
plugins link=
 with the same LDFLAGS: with gcc, -pie after -shared links
an executable=2E=
 C++-only flags do not apply, and
-Wl,--no-copy-dt-needed-entries is alread=
y the GNU ld default=2E Of the
guide's other flags, -Wl,-z,nodlopen would s=
top the plugins from
loading, and -fno-strict-overflow, -fno-strict-aliasin=
g,
-fno-delete-null-pointer-checks, -ftrivial-auto-var-init,
-fzero-call-us=
ed-regs, -fzero-init-padding-bits and
-fstrict-flex-arrays are not applied =
by distributions by default, so
they deserve their own discussion=2E -fhard=
ened (GCC 14) also enables
-ftrivial-auto-var-init=3Dzero and -pie=2E Warni=
ng flags stay with the
existing list in configure=2Eac=2E

A flag is only u=
sed if a small test program with a stack buffer and
calls to fortified libc=
 functions still compiles and links with -Werror,
as in ACL_CHECK_ADD_COMPI=
LE_FLAGS, and with nothing on stderr, so
nothing is added if the user's fla=
gs alone make it warn=2E The stderr
check also catches linker warnings, whi=
ch -Werror does not turn into
errors; they matter because GNU ld and lld on=
ly warn about an unknown
-z option=2E The accepted flags go in front of CFL=
AGS and LDFLAGS,
so a choice made there, like -fno-stack-protector or -Wl,-=
z,lazy, takes
precedence=2E GCC 14 and later combine repeated -fcf-protecti=
on options
instead, so -fcf-protection and -mbranch-protection are not adde=
d when
CC, CPPFLAGS or CFLAGS already set one=2E Of these two,
-fcf-protect=
ion=3Dfull is only tried when the compiler targets x86 and
-mbranch-protect=
ion=3Dstandard only for arm64, checked with the
preprocessor in the test pr=
ogram, so -m32 or --target in CC or CFLAGS
count=2E On the FreeBSD 15 amd64=
 buildbot, the test program built with
-mbranch-protection=3Dstandard, but =
make then failed on it=2E
--disable-hardening turns all of this off=2E

_FO=
RTIFY_SOURCE goes into CFLAGS rather than CPPFLAGS, as Fedora and
Arch do, =
because it needs optimization: a make-time CFLAGS=3D-O0 then
replaces it to=
gether with the -O flag=2E Level 3 needs GCC 12 or clang 9,
otherwise level=
 2 is used, and glibc 2=2E32 and older treat 3 as 2=2E
Unlike the guide, th=
is does not use -U_FORTIFY_SOURCE, so a level
chosen elsewhere is respected=
: the define is skipped when CPPFLAGS,
CFLAGS or the compiler set another l=
evel or -U_FORTIFY_SOURCE, when
building without optimization, and for ASan=
 builds, where FORTIFY can
hide an overflow from ASan=2E

MinGW builds are =
not changed: there -fstack-protector and
_FORTIFY_SOURCE can need libssp or=
 a recent mingw-w64 runtime=2E The
CMake build can follow in a separate pat=
ch=2E

Tested on x86_64 Linux only=2E On Arch (GCC 16, clang 23, glibc 2=2E=
44, bfd,
gold and lld): configure with 19 combinations of CC, CPPFLAGS, CFL=
AGS
and LDFLAGS (among them the Arch package flags, Debian-style flags, -O0=
,
-U_FORTIFY_SOURCE, -fcf-protection in CC, CPPFLAGS and CFLAGS,
-Wl,-z,exe=
cstack and the ASan flags of the GitHub workflow), and "make
check" of --en=
able-werror builds with gcc, clang, and clang with
ASan/UBSan=2E In contain=
ers, gcc and clang builds with and without this
patch on Ubuntu 22=2E04 and=
 24=2E04, Debian 11 and 12, AlmaLinux 9 and
Alpine 3=2E22 (GCC 10 to 14, cl=
ang 11 to 22, musl): no new warnings and
the same test results (t_net fails=
 either way, the containers have no ip
tool)=2E Debian 11 gcc and Alpine cl=
ang were built without
--enable-werror, which fails there on master too=2E =
The two architecture
checks were tried with clang -fsyntax-only for x86_64 =
and i386 FreeBSD,
aarch64 FreeBSD and Linux, and arm64 macOS: each target o=
nly accepts its
own flag=2E Not tested: the BSDs themselves, macOS, Solaris=
 and other
architectures=2E

Assisted-by: Claude Code:claude-opus-5-5
Chang=
e-Id: I8fe2cbeadde3bad2185c4cee824ed2fe307e29e2
Signed-off-by: Aravind O R =
<aravindor@gmail=2Ecom>
---
M Changes=2Emd
M configure=2Eac
2 files changed=
, 131 insertions(+), 0 deletions(-)


  git pull ssh://gerrit=2Eopenvpn=2En=
et:29418/openvpn refs/changes/13/2213/5

diff --git a/Changes=2Emd b/Change=
s=2Emd
index 8d10d1e=2E=2Ea2f2a69 100644
--- a/Changes=2Emd
+++ b/Changes=
=2Emd
@@ -66,6 +66,14 @@
 - Support for Mbed TLS 3 is dropped=2E If you bui=
ld OpenVPN with the Mbed TLS crypto
   backend, you need to upgrade to Mbed=
 TLS 4=2E
 
+- configure now adds compiler and linker hardening flags that =
the toolchain
+  accepts without warnings: `-D_FORTIFY_SOURCE=3D3` (or 2),
=
+  `-fstack-protector-strong`, `-fstack-clash-protection`,
+  `-fcf-protect=
ion=3Dfull` (x86) or `-mbranch-protection=3Dstandard` (arm64), and
+  `-Wl,=
-z,relro -Wl,-z,now -Wl,-z,noexecstack`=2E Flags given in `CFLAGS` or
+  `L=
DFLAGS`, and a `_FORTIFY_SOURCE` level in `CPPFLAGS`, take precedence=2E
+ =
 MinGW builds are not changed=2E Use `--disable-hardening` to turn this off=
=2E
+
 # Overview of changes in 2=2E7
 
 ## New features
diff --git a/confi=
gure=2Eac b/configure=2Eac
index ef05253=2E=2E2a9efc3 100644
--- a/configur=
e=2Eac
+++ b/configure=2Eac
@@ -214,6 +214,13 @@
 )
 
 AC_ARG_ENABLE(
+	[ha=
rdening],
+	[AS_HELP_STRING([--disable-hardening], [do not add compiler and=
 linker hardening flags like -D_FORTIFY_SOURCE, -fstack-protector-strong an=
d -Wl,-z,now @<:@default=3Dyes@:>@])],
+	,
+	[enable_hardening=3D"yes"]
+)
=
+
+AC_ARG_ENABLE(
 	[selinux],
 	[AS_HELP_STRING([--enable-selinux], [enabl=
e SELinux support @<:@default=3Dno@:>@])],
 	,
@@ -1270,6 +1277,122 @@
    =
[CFLAGS=3D"`echo $CFLAGS | $SED -e 's/-O[a-z0-9]*//g'`"]
 fi
 
+# Hardening=
 flags: the run-time protections from the OpenSSF "Compiler
+# Options Hard=
ening Guide for C and C++" that Fedora and Arch apply to
+# all their packa=
ges, and Debian with dpkg-buildflags hardening=3D+all,
+# through build fla=
gs or toolchain defaults=2E Left out of those are
+# -fexceptions, because =
openvpn creates no threads, -Wl,--as-needed,
+# because it changes which li=
braries are linked rather than protecting
+# the code, and -pie, because it=
 must only reach the executable while
+# the plugins link with the same LDF=
LAGS=2E -Wl,-z,noexecstack is the
+# default for compiler output, but GNU l=
d and gold can make the stack
+# executable when an object has no =2Enote=
=2EGNU-stack section, so it is set
+# explicitly=2E
+#
+# A flag is only us=
ed if a small program with a stack buffer and calls to
+# fortified libc fu=
nctions still compiles and links with -Werror, as in
+# ACL_CHECK_ADD_COMPI=
LE_FLAGS, and without any output on stderr: with
+# ac_c_werror_flag set (a=
s AC_LANG_WERROR does, but only for this test),
+# AC_LINK_IFELSE fails on =
such output=2E That catches linker warnings, which
+# -Werror does not turn=
 into errors (GNU ld and lld only warn about an
+# unknown -z option)=2E If=
 the user's flags alone make the program warn,
+# nothing is added=2E The a=
ccepted flags go in front of CFLAGS and LDFLAGS,
+# so a choice made there =
by the user (e=2Eg=2E -fno-stack-protector or
+# -Wl,-z,lazy) takes precede=
nce=2E
+AC_DEFUN([ACL_CHECK_ADD_HARDENING_FLAG], [
+    AC_MSG_CHECKING([wh=
ether to add $2])
+    old_hardening_flags=3D"$hardening_$1"
+    hardening=
_$1=3D"${hardening_$1:+$hardening_$1 }$2"
+    old_cflags=3D"$CFLAGS"
+    =
old_ldflags=3D"$LDFLAGS"
+    old_werror_flag=3D"$ac_c_werror_flag"
+    CF=
LAGS=3D"-Werror $hardening_cflags $CFLAGS"
+    LDFLAGS=3D"$hardening_ldfla=
gs $LDFLAGS"
+    ac_c_werror_flag=3D"yes"
+    AC_LINK_IFELSE([AC_LANG_SOU=
RCE([[$3
+#include <stdio=2Eh>
+#include <string=2Eh>
+int main(int argc, c=
har **argv)
+{
+    char buf[16];
+    snprintf(buf, sizeof(buf), "%s", arg=
v[0]);
+    memcpy(buf, argv[0], (size_t)argc);
+    return buf[0];
+}]])],=
 [hardening_ok=3D"yes"], [hardening_ok=3D"no"; hardening_$1=3D"$old_hardeni=
ng_flags"])
+    AC_MSG_RESULT([$hardening_ok])
+    CFLAGS=3D"$old_cflags"=

+    LDFLAGS=3D"$old_ldflags"
+    ac_c_werror_flag=3D"$old_werror_flag"]
=
+)
+
+# MinGW is left alone: there -fstack-protector and _FORTIFY_SOURCE ca=
n
+# need libssp or a recent mingw-w64 runtime=2E
+if test "${enable_harden=
ing}" =3D "yes" -a "${WIN32}" !=3D "yes"; then
+	hardening_cflags=3D""
+	ha=
rdening_ldflags=3D""
+	# Level 3 needs GCC 12 or clang 9 (glibc 2=2E33 and =
later warn
+	# otherwise), so fall back to 2=2E Older glibc treats 3 as 2=
=2E Not added
+	# without optimization (glibc warns), when CPPFLAGS, CFLAGS=
 or the
+	# compiler already set another level or -U_FORTIFY_SOURCE, or for=
 ASan
+	# builds, where FORTIFY can hide an overflow from ASan (with clang,=
 the
+	# fortified function aborts before ASan reports it)=2E
+	for fortify=
_level in 3 2; do
+		ACL_CHECK_ADD_HARDENING_FLAG([cflags], [-D_FORTIFY_SOU=
RCE=3D$fortify_level], [
+#if !defined(_FORTIFY_SOURCE) || _FORTIFY_SOURCE =
!=3D $fortify_level
+#error "_FORTIFY_SOURCE is set elsewhere"
+#endif
+#if=
 defined(__SANITIZE_ADDRESS__)
+#error "ASan build"
+#elif defined(__has_fe=
ature)
+#if __has_feature(address_sanitizer)
+#error "ASan build"
+#endif
+=
#endif
+		])
+		test "${hardening_ok}" =3D "yes" && break
+	done
+	ACL_CHEC=
K_ADD_HARDENING_FLAG([cflags], [-fstack-protector-strong])
+	ACL_CHECK_ADD_=
HARDENING_FLAG([cflags], [-fstack-clash-protection])
+	# GCC 14 and later c=
ombine repeated -fcf-protection options instead of
+	# using the last one, =
so a value set by the user would not take
+	# precedence over ours=2E Leave=
 the option to the user then, and treat
+	# -mbranch-protection the same wa=
y=2E Each of the two is only tried for
+	# the architecture it is meant for=
, x86 and arm64, as distributions do=2E
+	# The check uses the compiler's o=
wn target, so -m32 or --target in CC
+	# or CFLAGS count=2E
+	case "${CC} $=
{CPPFLAGS} ${CFLAGS}" in
+		*-fcf-protection*)
+			AC_MSG_CHECKING([whether=
 to add -fcf-protection=3Dfull])
+			AC_MSG_RESULT([no, set by the user])
+=
			;;
+		*)
+			ACL_CHECK_ADD_HARDENING_FLAG([cflags], [-fcf-protection=3Df=
ull], [
+#if !defined(__x86_64__) && !defined(__i386__)
+#error "not x86"
+=
#endif
+			])
+			;;
+	esac
+	case "${CC} ${CPPFLAGS} ${CFLAGS}" in
+		*-mb=
ranch-protection*)
+			AC_MSG_CHECKING([whether to add -mbranch-protection=
=3Dstandard])
+			AC_MSG_RESULT([no, set by the user])
+			;;
+		*)
+			ACL=
_CHECK_ADD_HARDENING_FLAG([cflags], [-mbranch-protection=3Dstandard], [
+#i=
f !defined(__aarch64__)
+#error "not arm64"
+#endif
+			])
+			;;
+	esac
+	=
ACL_CHECK_ADD_HARDENING_FLAG([ldflags], [-Wl,-z,relro])
+	ACL_CHECK_ADD_HAR=
DENING_FLAG([ldflags], [-Wl,-z,now])
+	ACL_CHECK_ADD_HARDENING_FLAG([ldflag=
s], [-Wl,-z,noexecstack])
+	CFLAGS=3D"${hardening_cflags} ${CFLAGS}"
+	LDFL=
AGS=3D"${hardening_ldflags} ${LDFLAGS}"
+fi
+
 if test "${enable_pedantic}"=
 =3D "yes"; then
 	CFLAGS=3D"${CFLAGS} -pedantic"
 	AC_DEFINE([PEDANTIC], [=
1], [Enable pedantic mode])

-- 
To view, visit https://gerrit=2Eopenvpn=2E=
net/c/openvpn/+/2213?usp=3Demail
To unsubscribe, or for help writing mail f=
ilters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-M=
essageType: newpatchset
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerri=
t-Change-Id: I8fe2cbeadde3bad2185c4cee824ed2fe307e29e2
Gerrit-Change-Number=
: 2213
Gerrit-PatchSet: 5
Gerrit-Owner: Aravind O R <aravindor@gmail=2Ecom>=

Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer=
: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-CC: openvpn-devel <ope=
nvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Aravind O R <aravin=
dor@gmail=2Ecom>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg=
>
Gerrit-Attention: Frank Lichtenheld <frank@lichtenheld=2Ecom>

--fJZCAJ4pSOE=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Aravind O R, Arne Schwabe, Frank Lichtenheld=2E </p>
=
<p>Aravind O R <strong>uploaded patch set #5</strong> to this change=2E</p>=
<p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2213?usp=3Demail">=
View Change</a></p><p>The following approvals got outdated and were removed=
:
Build-Request+1 by Frank Lichtenheld, Code-Review-1 by Frank Lichtenheld<=
/p><pre class=3D"blocks" style=3D"font-family: monospace,monospace; white-s=
pace: pre-wrap;">configure: add compiler and linker hardening flags<br><br>=
The MSVC build already uses /sdl, /guard:cf and, for x86/x64 Release<br>bui=
lds, /CETCOMPAT=2E A =2E/configure build only gets what the compiler<br>ena=
bles by default or what is passed in CFLAGS and LDFLAGS=2E<br>Distribution =
packages get hardening flags from their build tools, but<br>self-built bina=
ries and embedded builds often do not=2E Compiler defaults<br>differ too: o=
n Ubuntu 24=2E04 a build with gcc gets a stack protector and<br>BIND_NOW, t=
he same build with clang gets neither=2E<br><br>Add the run-time protection=
s from the OpenSSF &quot;Compiler Options<br>Hardening Guide for C and C++&=
quot; that Fedora and Arch apply to all their<br>packages, and Debian with =
dpkg-buildflags hardening=3D+all, through build<br>flags or toolchain defau=
lts, where the toolchain accepts them:<br><br>  -D_FORTIFY_SOURCE=3D3 (or 2=
)<br>  -fstack-protector-strong<br>  -fstack-clash-protection<br>  -fcf-pro=
tection=3Dfull (x86) or -mbranch-protection=3Dstandard (arm64)<br>  -Wl,-z,=
relro -Wl,-z,now<br>  -Wl,-z,noexecstack<br><br>-Wl,-z,noexecstack is the d=
efault for compiler output, but gold, and<br>GNU ld as built by Debian and =
Ubuntu, make the stack executable when an<br>object has no =2Enote=2EGNU-st=
ack section=2E<br><br>Of the distribution flags, -fexceptions is left out b=
ecause openvpn<br>creates no threads, -Wl,--as-needed because it changes wh=
ich libraries<br>are linked rather than protecting the code, and -pie becau=
se the<br>plugins link with the same LDFLAGS: with gcc, -pie after -shared =
links<br>an executable=2E C++-only flags do not apply, and<br>-Wl,--no-copy=
-dt-needed-entries is already the GNU ld default=2E Of the<br>guide&#39;s o=
ther flags, -Wl,-z,nodlopen would stop the plugins from<br>loading, and -fn=
o-strict-overflow, -fno-strict-aliasing,<br>-fno-delete-null-pointer-checks=
, -ftrivial-auto-var-init,<br>-fzero-call-used-regs, -fzero-init-padding-bi=
ts and<br>-fstrict-flex-arrays are not applied by distributions by default,=
 so<br>they deserve their own discussion=2E -fhardened (GCC 14) also enable=
s<br>-ftrivial-auto-var-init=3Dzero and -pie=2E Warning flags stay with the=
<br>existing list in configure=2Eac=2E<br><br>A flag is only used if a smal=
l test program with a stack buffer and<br>calls to fortified libc functions=
 still compiles and links with -Werror,<br>as in ACL_CHECK_ADD_COMPILE_FLAG=
S, and with nothing on stderr, so<br>nothing is added if the user&#39;s fla=
gs alone make it warn=2E The stderr<br>check also catches linker warnings, =
which -Werror does not turn into<br>errors; they matter because GNU ld and =
lld only warn about an unknown<br>-z option=2E The accepted flags go in fro=
nt of CFLAGS and LDFLAGS,<br>so a choice made there, like -fno-stack-protec=
tor or -Wl,-z,lazy, takes<br>precedence=2E GCC 14 and later combine repeate=
d -fcf-protection options<br>instead, so -fcf-protection and -mbranch-prote=
ction are not added when<br>CC, CPPFLAGS or CFLAGS already set one=2E Of th=
ese two,<br>-fcf-protection=3Dfull is only tried when the compiler targets =
x86 and<br>-mbranch-protection=3Dstandard only for arm64, checked with the<=
br>preprocessor in the test program, so -m32 or --target in CC or CFLAGS<br=
>count=2E On the FreeBSD 15 amd64 buildbot, the test program built with<br>=
-mbranch-protection=3Dstandard, but make then failed on it=2E<br>--disable-=
hardening turns all of this off=2E<br><br>_FORTIFY_SOURCE goes into CFLAGS =
rather than CPPFLAGS, as Fedora and<br>Arch do, because it needs optimizati=
on: a make-time CFLAGS=3D-O0 then<br>replaces it together with the -O flag=
=2E Level 3 needs GCC 12 or clang 9,<br>otherwise level 2 is used, and glib=
c 2=2E32 and older treat 3 as 2=2E<br>Unlike the guide, this does not use -=
U_FORTIFY_SOURCE, so a level<br>chosen elsewhere is respected: the define i=
s skipped when CPPFLAGS,<br>CFLAGS or the compiler set another level or -U_=
FORTIFY_SOURCE, when<br>building without optimization, and for ASan builds,=
 where FORTIFY can<br>hide an overflow from ASan=2E<br><br>MinGW builds are=
 not changed: there -fstack-protector and<br>_FORTIFY_SOURCE can need libss=
p or a recent mingw-w64 runtime=2E The<br>CMake build can follow in a separ=
ate patch=2E<br><br>Tested on x86_64 Linux only=2E On Arch (GCC 16, clang 2=
3, glibc 2=2E44, bfd,<br>gold and lld): configure with 19 combinations of C=
C, CPPFLAGS, CFLAGS<br>and LDFLAGS (among them the Arch package flags, Debi=
an-style flags, -O0,<br>-U_FORTIFY_SOURCE, -fcf-protection in CC, CPPFLAGS =
and CFLAGS,<br>-Wl,-z,execstack and the ASan flags of the GitHub workflow),=
 and &quot;make<br>check&quot; of --enable-werror builds with gcc, clang, a=
nd clang with<br>ASan/UBSan=2E In containers, gcc and clang builds with and=
 without this<br>patch on Ubuntu 22=2E04 and 24=2E04, Debian 11 and 12, Alm=
aLinux 9 and<br>Alpine 3=2E22 (GCC 10 to 14, clang 11 to 22, musl): no new =
warnings and<br>the same test results (t_net fails either way, the containe=
rs have no ip<br>tool)=2E Debian 11 gcc and Alpine clang were built without=
<br>--enable-werror, which fails there on master too=2E The two architectur=
e<br>checks were tried with clang -fsyntax-only for x86_64 and i386 FreeBSD=
,<br>aarch64 FreeBSD and Linux, and arm64 macOS: each target only accepts i=
ts<br>own flag=2E Not tested: the BSDs themselves, macOS, Solaris and other=
<br>architectures=2E<br><br>Assisted-by: Claude Code:claude-opus-5-5<br>Cha=
nge-Id: I8fe2cbeadde3bad2185c4cee824ed2fe307e29e2<br>Signed-off-by: Aravind=
 O R &lt;aravindor@gmail=2Ecom&gt;<br>---<br>M Changes=2Emd<br>M configure=
=2Eac<br>2 files changed, 131 insertions(+), 0 deletions(-)<br><br></pre><p=
re class=3D"blocks" style=3D"font-family: monospace,monospace; white-space:=
 pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/change=
s/13/2213/5</pre><pre style=3D"font-family: monospace,monospace; white-spac=
e: pre-wrap;"><span>diff --git a/Changes=2Emd b/Changes=2Emd</span><br><spa=
n>index 8d10d1e=2E=2Ea2f2a69 100644</span><br><span>--- a/Changes=2Emd</spa=
n><br><span>+++ b/Changes=2Emd</span><br><span>@@ -66,6 +66,14 @@</span><br=
><span> - Support for Mbed TLS 3 is dropped=2E If you build OpenVPN with th=
e Mbed TLS crypto</span><br><span>   backend, you need to upgrade to Mbed T=
LS 4=2E</span><br><span> </span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+- configure now adds compiler and linker hardening flags that the too=
lchain</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  accepts wit=
hout warnings: `-D_FORTIFY_SOURCE=3D3` (or 2),</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+  `-fstack-protector-strong`, `-fstack-clash-pro=
tection`,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  `-fcf-pr=
otection=3Dfull` (x86) or `-mbranch-protection=3Dstandard` (arm64), and</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+  `-Wl,-z,relro -Wl,-z,=
now -Wl,-z,noexecstack`=2E Flags given in `CFLAGS` or</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+  `LDFLAGS`, and a `_FORTIFY_SOURCE` leve=
l in `CPPFLAGS`, take precedence=2E</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+  MinGW builds are not changed=2E Use `--disable-hardening`=
 to turn this off=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+</span><br><span> # Overview of changes in 2=2E7</span><br><span> </span><=
br><span> ## New features</span><br><span>diff --git a/configure=2Eac b/con=
figure=2Eac</span><br><span>index ef05253=2E=2E2a9efc3 100644</span><br><sp=
an>--- a/configure=2Eac</span><br><span>+++ b/configure=2Eac</span><br><spa=
n>@@ -214,6 +214,13 @@</span><br><span> )</span><br><span> </span><br><span=
> AC_ARG_ENABLE(</span><br><span style=3D"color: hsl(120, 100%, 40%);">+	[h=
ardening],</span><br><span style=3D"color: hsl(120, 100%, 40%);">+	[AS_HELP=
_STRING([--disable-hardening], [do not add compiler and linker hardening fl=
ags like -D_FORTIFY_SOURCE, -fstack-protector-strong and -Wl,-z,now @&lt;:@=
default=3Dyes@:&gt;@])],</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+	,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+	[enable_har=
dening=3D&quot;yes&quot;]</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+AC_ARG_ENABLE(</span><br><span>=
 	[selinux],</span><br><span> 	[AS_HELP_STRING([--enable-selinux], [enable =
SELinux support @&lt;:@default=3Dno@:&gt;@])],</span><br><span> 	,</span><b=
r><span>@@ -1270,6 +1277,122 @@</span><br><span>    [CFLAGS=3D&quot;`echo $=
CFLAGS | $SED -e &#39;s/-O[a-z0-9]*//g&#39;`&quot;]</span><br><span> fi</sp=
an><br><span> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+# Har=
dening flags: the run-time protections from the OpenSSF &quot;Compiler</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+# Options Hardening Guid=
e for C and C++&quot; that Fedora and Arch apply to</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+# all their packages, and Debian with dpk=
g-buildflags hardening=3D+all,</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+# through build flags or toolchain defaults=2E Left out of those=
 are</span><br><span style=3D"color: hsl(120, 100%, 40%);">+# -fexceptions,=
 because openvpn creates no threads, -Wl,--as-needed,</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+# because it changes which libraries are =
linked rather than protecting</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+# the code, and -pie, because it must only reach the executable w=
hile</span><br><span style=3D"color: hsl(120, 100%, 40%);">+# the plugins l=
ink with the same LDFLAGS=2E -Wl,-z,noexecstack is the</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+# default for compiler output, but GNU l=
d and gold can make the stack</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+# executable when an object has no =2Enote=2EGNU-stack section, s=
o it is set</span><br><span style=3D"color: hsl(120, 100%, 40%);">+# explic=
itly=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+# A flag is only used if a sma=
ll program with a stack buffer and calls to</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+# fortified libc functions still compiles and links=
 with -Werror, as in</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+# ACL_CHECK_ADD_COMPILE_FLAGS, and without any output on stderr: with</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+# ac_c_werror_flag set (=
as AC_LANG_WERROR does, but only for this test),</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+# AC_LINK_IFELSE fails on such output=2E That =
catches linker warnings, which</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+# -Werror does not turn into errors (GNU ld and lld only warn ab=
out an</span><br><span style=3D"color: hsl(120, 100%, 40%);">+# unknown -z =
option)=2E If the user&#39;s flags alone make the program warn,</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+# nothing is added=2E The accep=
ted flags go in front of CFLAGS and LDFLAGS,</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+# so a choice made there by the user (e=2Eg=2E -fn=
o-stack-protector or</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+# -Wl,-z,lazy) takes precedence=2E</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+AC_DEFUN([ACL_CHECK_ADD_HARDENING_FLAG], [</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    AC_MSG_CHECKING([whether to add =
$2])</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    old_hardeni=
ng_flags=3D&quot;$hardening_$1&quot;</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    hardening_$1=3D&quot;${hardening_$1:+$hardening_$1 }$2=
&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    old_cflag=
s=3D&quot;$CFLAGS&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    old_ldflags=3D&quot;$LDFLAGS&quot;</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    old_werror_flag=3D&quot;$ac_c_werror_flag&quot;<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    CFLAGS=3D&quot;-=
Werror $hardening_cflags $CFLAGS&quot;</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    LDFLAGS=3D&quot;$hardening_ldflags $LDFLAGS&quot;</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    ac_c_werror_flag=
=3D&quot;yes&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   AC_LINK_IFELSE([AC_LANG_SOURCE([[$3</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+#include &lt;stdio=2Eh&gt;</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+#include &lt;string=2Eh&gt;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+int main(int argc, char **argv)</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    char buf[16];</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    snprintf(buf, sizeof(buf), &quot;%s&quot;, ar=
gv[0]);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    memcpy(b=
uf, argv[0], (size_t)argc);</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    return buf[0];</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+}]])], [hardening_ok=3D&quot;yes&quot;], [hardening_ok=3D&quot;no&qu=
ot;; hardening_$1=3D&quot;$old_hardening_flags&quot;])</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    AC_MSG_RESULT([$hardening_ok])</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    CFLAGS=3D&quot;$old_c=
flags&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    LDFL=
AGS=3D&quot;$old_ldflags&quot;</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    ac_c_werror_flag=3D&quot;$old_werror_flag&quot;]</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+)</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+# MinGW is left alone: there -fstack-protector and _FORTIFY_SOURCE c=
an</span><br><span style=3D"color: hsl(120, 100%, 40%);">+# need libssp or =
a recent mingw-w64 runtime=2E</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+if test &quot;${enable_hardening}&quot; =3D &quot;yes&quot; -a &q=
uot;${WIN32}&quot; !=3D &quot;yes&quot;; then</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+	hardening_cflags=3D&quot;&quot;</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+	hardening_ldflags=3D&quot;&quot;</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+	# Level 3 needs GCC 1=
2 or clang 9 (glibc 2=2E33 and later warn</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+	# otherwise), so fall back to 2=2E Older glibc treat=
s 3 as 2=2E Not added</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+	# without optimization (glibc warns), when CPPFLAGS, CFLAGS or the</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+	# compiler already set a=
nother level or -U_FORTIFY_SOURCE, or for ASan</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+	# builds, where FORTIFY can hide an overflow fr=
om ASan (with clang, the</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+	# fortified function aborts before ASan reports it)=2E</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+	for fortify_level in 3 2; do</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+		ACL_CHECK_ADD_HARDENIN=
G_FLAG([cflags], [-D_FORTIFY_SOURCE=3D$fortify_level], [</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+#if !defined(_FORTIFY_SOURCE) || _FORT=
IFY_SOURCE !=3D $fortify_level</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+#error &quot;_FORTIFY_SOURCE is set elsewhere&quot;</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+#if defined(__SANITIZE_ADDRESS__)</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+#error &quot;ASan build&quot;</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+#elif defined(__has_f=
eature)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#if __has_fe=
ature(address_sanitizer)</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+#error &quot;ASan build&quot;</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+#endif</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+#endif</span><br><span style=3D"color: hsl(120, 100%, 40%);">+		])</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+		test &quot;${hardening_o=
k}&quot; =3D &quot;yes&quot; &amp;&amp; break</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+	done</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+	ACL_CHECK_ADD_HARDENING_FLAG([cflags], [-fstack-protector-stro=
ng])</span><br><span style=3D"color: hsl(120, 100%, 40%);">+	ACL_CHECK_ADD_=
HARDENING_FLAG([cflags], [-fstack-clash-protection])</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+	# GCC 14 and later combine repeated -fcf=
-protection options instead of</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+	# using the last one, so a value set by the user would not take=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+	# precedence over =
ours=2E Leave the option to the user then, and treat</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+	# -mbranch-protection the same way=2E Ea=
ch of the two is only tried for</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+	# the architecture it is meant for, x86 and arm64, as distribu=
tions do=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+	# The c=
heck uses the compiler&#39;s own target, so -m32 or --target in CC</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+	# or CFLAGS count=2E</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+	case &quot;${CC} ${CPPFLA=
GS} ${CFLAGS}&quot; in</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+		*-fcf-protection*)</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+			AC_MSG_CHECKING([whether to add -fcf-protection=3Dfull])</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+			AC_MSG_RESULT([no, set by th=
e user])</span><br><span style=3D"color: hsl(120, 100%, 40%);">+			;;</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+		*)</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+			ACL_CHECK_ADD_HARDENING_FLAG([cflags]=
, [-fcf-protection=3Dfull], [</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+#if !defined(__x86_64__) &amp;&amp; !defined(__i386__)</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+#error &quot;not x86&quot;</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+			])</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+			;;</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+	esac</span><br><span style=3D"color: hsl(120, 100%, 40%);">+	ca=
se &quot;${CC} ${CPPFLAGS} ${CFLAGS}&quot; in</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+		*-mbranch-protection*)</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+			AC_MSG_CHECKING([whether to add -mbranch-=
protection=3Dstandard])</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+			AC_MSG_RESULT([no, set by the user])</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+			;;</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+		*)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+			AC=
L_CHECK_ADD_HARDENING_FLAG([cflags], [-mbranch-protection=3Dstandard], [</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+#if !defined(__aarch64=
__)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#error &quot;not=
 arm64&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#endif<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+			])</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+			;;</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+	esac</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+	ACL_CHECK_ADD_HARDENING_FLAG([ldflags], [-Wl,-z,relro])</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+	ACL_CHECK_ADD_HARDENING_=
FLAG([ldflags], [-Wl,-z,now])</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+	ACL_CHECK_ADD_HARDENING_FLAG([ldflags], [-Wl,-z,noexecstack])</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+	CFLAGS=3D&quot;${hard=
ening_cflags} ${CFLAGS}&quot;</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+	LDFLAGS=3D&quot;${hardening_ldflags} ${LDFLAGS}&quot;</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+fi</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+</span><br><span> if test &quot;${enable_pedant=
ic}&quot; =3D &quot;yes&quot;; then</span><br><span> 	CFLAGS=3D&quot;${CFLA=
GS} -pedantic&quot;</span><br><span> 	AC_DEFINE([PEDANTIC], [1], [Enable pe=
dantic mode])</span><br></pre><p>To view, visit <a href=3D"https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2213?usp=3Demail">change 2213</a>=2E To unsubs=
cribe, or for help writing mail filters, visit <a href=3D"https://gerrit=2E=
openvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemt=
ype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action"=
 itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D=
"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2213?usp=3Demail"/><meta itempr=
op=3D"name" content=3D"View Change"/></div></div>

<div style=3D"display:no=
ne"> Gerrit-MessageType: newpatchset </div>
<div style=3D"display:none"> Ge=
rrit-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: ma=
ster </div>
<div style=3D"display:none"> Gerrit-Change-Id: I8fe2cbeadde3bad=
2185c4cee824ed2fe307e29e2 </div>
<div style=3D"display:none"> Gerrit-Change=
-Number: 2213 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 5 </div>=

<div style=3D"display:none"> Gerrit-Owner: Aravind O R &lt;aravindor@gmail=
=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwab=
e &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Ge=
rrit-Reviewer: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<di=
v style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=
=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attenti=
on: Aravind O R &lt;aravindor@gmail=2Ecom&gt; </div>
<div style=3D"display:=
none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </=
div>
<div style=3D"display:none"> Gerrit-Attention: Frank Lichtenheld &lt;f=
rank@lichtenheld=2Ecom&gt; </div>

</body></html>
--fJZCAJ4pSOE=--


--===============0623651464248864071==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============0623651464248864071==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============0623651464248864071==--

