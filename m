Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3B9B606A322
	for <openvpn-devel@archiver.kernel.org>; Thu,  3 Dec 2026 09:36:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=UakxFstS;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=AqWzngIN;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Ty8rCDTV;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=NFqcUW8l
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3SDxrGCClpuFdfXsm+gjPELJMgnxo7P+SU4BZSSZPzM=; b=UakxFstS7Tp4pPCunjCRYoo/n7
	bUD1mJBire1VdvRaQDu4yY3mJFW7Oo690SGtyIseh08lNQd2ROJ4rPsMs6EmWK33d2rFARElsSSYt
	d6W6dl9iF2Z23muytW0h91JLsxt7IzSvIuEAN1XHCGWFNBupkJe38e37T2Zs00sKIojg=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xZ3FI-000000005xg-1VqQ;
	Thu, 03 Dec 2026 09:36:56 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xZ3FH-000000005xT-2WLp
 for openvpn-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 09:36:55 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=C9vPhA3TZ7F4crvJXBhsDrxg0cLS6l0p8Mu1aDUZSHs=; b=AqWzngINdxHWC/88j7XZEd5fV2
 hpvxxxbHD4HjpGvk0jlZfdPDGZGm7IT5rfvsFrZmo+WStol4ibBICqcdhl5VuuPNKp2f3DeVdUn9o
 6W8LuCzkjSKZRpZTB7CvPHCwoICv7Wy5nhdT234qdJsJndmcBQyU3sg8PZH2dKy2lJds=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=C9vPhA3TZ7F4crvJXBhsDrxg0cLS6l0p8Mu1aDUZSHs=; b=Ty8rCDTVJ8N8kE7gi7cwgP+s80
 /gqdv8glA+gUbGgPYhkdVyjtOr+/wr56+aup4p5Rc0MWooAUsn3CagYTdoiyQMKyofBw01IUHQ+/j
 KIAO4XsaGZucn0AwRrn9S5ArkW+15rOeXknGekYqr+jEltziOTv2IjYlH0/O+qBEWR0M=;
Received: from mail-wr1-f47.google.com ([209.85.221.47])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xZ3FF-000000005PQ-1dhc for openvpn-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 09:36:55 +0000
Received: by mail-wr1-f47.google.com with SMTP id
 ffacd0b85a97d-48e3b22e971so7217608f8f.0
 for <openvpn-devel@lists.sourceforge.net>;
 Thu, 03 Dec 2026 01:36:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796290607; x=1796895407; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=C9vPhA3TZ7F4crvJXBhsDrxg0cLS6l0p8Mu1aDUZSHs=;
 b=NFqcUW8l0epQV9Q/7ikeiO7vYquBtrSeev3HCjmMa0lXOxcK9fqy56dab1cRPq0mc0
 dx7euLPZSaphYKtn0VMwUNwOT8DYHitfn0g/Zjmyr3ppUfEGozwNwnfrPsws4vMko5FK
 R6+GWTMev9bFS/bugCP7+bp+VXpr+o+U97aU4wJQ3W4QnPwSTSEUy1kEGp7Gz9+7MJjk
 UHViAiI1SIoKnnMIot8okRZtPGuqzU6eMtLO0dAtCQ1CO8kZCpBjSUgUAekusJMttAQL
 S1qcZrouPrQD4jADnwYpuqmrDuuM//eFH7+AU31MY0UsoLtxcFjTBmJo4wdaFJqEmDH1
 pKKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796290607; x=1796895407;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=C9vPhA3TZ7F4crvJXBhsDrxg0cLS6l0p8Mu1aDUZSHs=;
 b=kkDV45Pos+b6tMHZz7x7JLtr1dhL5BsE52kgn3ZkVM0d8L848SFQgRbJ/3KwBLwxnT
 wbfkSLT9HOdv4Jj9KDrQaO3/i3blANp1rNGz/DCojvJxtGX++ws0UwCZQItEUhKQn2Ow
 GTxV5Dwk26IVL30Uo12x8RIgajDRmKTzK2vbFusf+9upG53b/Mj0FeVvJVV2X65vxA7e
 UPb/VAMColOh6lbXklOgph/tPShvW/HRD4fsN7tnJzB/RHcZJSUflyt5pIlRoeTVfHcH
 4NWcrGEnvJCYiz+VhUkV9OYH548sYhw97sk+L/S5hkX0aFogLkYeutfBTObw1BIN2S8D
 DHDw==
X-Gm-Message-State: APuU4Z/YfzAzbppyGc3sQ4GJUcRRgDmyOCX8NMJJ17BM6vCakZcQiLxy
 8u/0vVeTHxT0DG0H8RJOXbR28EAg4zs1Nfjf0PAIIlnsFXDBmr9sR/tFVQ5syBy79/MkzwwDZbS
 iIU3RA+xphLhQHUVkZgIMDhQ++8/Vn4nMzZL1GF61P/SsTsHPlrCSi88EfDSalGvV01jfXP6j4U
 NaTzeY+Q==
X-Gm-Gg: AZFdTZd51lnmpn2qB7iR+SJK68bRhfiZwEoffGC/nXiY4UK3m41SgpfD+pvbrqZGX2D
 XPWwpALid0R1NW/Fv8DRWQVS/9K7csXKowlbSJ5P4gLIJs8PXV82l1TPJjirg01qorw06cD/90b
 o6XuFDaz2B+necwLQQPLNnvzijgRlYA3AzRBlP3xhmw/ysVouv3JnNgfHZSaU0p4XZ1fWd+iQfs
 lxJahaAdZvdAt1Yu6B7qsPTjTzeDgrkpKc4BZQ0bCyJZno0KQFo9dK2//syzTzlvH69W0MoJUkv
 fD8rNZ63H0BVVpbgWUc2B01abRiQBPGVToTegLVTgS5XO5UfAnA8U/IvgAnsFVNpSuiC1dqNYfk
 mNyajSIyGBDKl05pFznAvLpLQqerhdikBSP9gvcl//oIwn0Fv7HcDn8Z3VdcfstIuPThaUuZHt8
 lKukrNIuQRUcKwgdkWqg2jBMxjxyM2nsP5uC0FZThB6Zh1alEmqb979SR3tNgnrRhtyTjZrB2RU
 qaQmbwNxcnMVr4/i4299wkX2imXy03pJIPdI3CF4qQj+sGg+78/xPqwsg+TzAZI2x2AgO11Dld0
 4lCfQ9+ro59Rlj0zUt8H0BUANdTp0H/YPNLV57EWOsQlV+OpeTt+ld973Oxx3rH3OTdiOHgAp/6
 ihTj2wncIGoclzRu8yUX5ozgcYsEthJVO7RseVeh9UTvWMlza1R2ZCZ8/IbohhAyHmL0eP1vX4S
 KtYQp/v3H5g1QqmA==
X-Received: by 2002:a05:6000:2583:b0:4bc:d311:c64a with SMTP id
 ffacd0b85a97d-4bcd311c947mr45521971f8f.53.1796290606401; 
 Thu, 03 Dec 2026 01:36:46 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab658e2e6dsm80035730f8f.6.2026.12.03.01.36.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 01:36:45 -0800 (PST)
X-Google-Original-From: "Aravind O R (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Thu, 3 Dec 2026 09:36:44 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>,
 Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 4
X-Gerrit-Change-Id: I8fe2cbeadde3bad2185c4cee824ed2fe307e29e2
X-Gerrit-Change-Number: 2213
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2213?usp=email>
X-Gerrit-Commit: 5b126b617b64c26855991197fb702340b2794c72
In-Reply-To: <gerrit.1794933726000.I8fe2cbeadde3bad2185c4cee824ed2fe307e29e2@gerrit.openvpn.net>
References: <gerrit.1794933726000.I8fe2cbeadde3bad2185c4cee824ed2fe307e29e2@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk0OTMzNzI2MDAwLkk4ZmUyY2JlYWRkZTNiYWQyMTg1YzRjZWU4MjRlZDJmZTMwN2UyOWUyQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <945245e47fcbc6e24306efe3d4870918899db9b7-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xZ3FF-000000005PQ-1dhc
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
Content-Type: multipart/mixed; boundary="===============4643689088188866668=="
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============4643689088188866668==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="PltM3b2g6Gs="; charset=UTF-8

--PltM3b2g6Gs=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Aravind O R, Arne Schwabe, Frank Lich=
tenheld=2E

Hello Arne Schwabe, Frank Lichtenheld, 

I'd like you to reexam=
ine a change=2E Please visit

    https://gerrit=2Eopenvpn=2Enet/c/openvpn/=
+/2213?usp=3Demail

to look at the new patch set (#4)=2E

The following app=
rovals got outdated and were removed:
Build-Request+1 by Frank Lichtenheld
=


Change subject: configure: add compiler and linker hardening flags
=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

configure: add comp=
iler and linker hardening flags

The MSVC build already uses /sdl, /guard:c=
f and, for x86/x64 Release
builds, /CETCOMPAT=2E A =2E/configure build only=
 gets what the compiler
enables by default or what is passed in CFLAGS and =
LDFLAGS=2E
Distribution packages get hardening flags from their build tools=
, but
self-built binaries and embedded builds often do not=2E Compiler defa=
ults
differ too: on Ubuntu 24=2E04 a build with gcc gets a stack protector =
and
BIND_NOW, the same build with clang gets neither=2E

Add the run-time p=
rotections from the OpenSSF "Compiler Options
Hardening Guide for C and C++=
" that Fedora and Arch apply to all their
packages, and Debian with dpkg-bu=
ildflags hardening=3D+all, through build
flags or toolchain defaults, where=
 the toolchain accepts them:

  -D_FORTIFY_SOURCE=3D3 (or 2)
  -fstack-prot=
ector-strong
  -fstack-clash-protection
  -fcf-protection=3Dfull (x86) or -=
mbranch-protection=3Dstandard (arm64)
  -Wl,-z,relro -Wl,-z,now
  -Wl,-z,no=
execstack

-Wl,-z,noexecstack is the default for compiler output, but gold,=
 and
GNU ld as built by Debian and Ubuntu, make the stack executable when a=
n
object has no =2Enote=2EGNU-stack section=2E

Of the distribution flags, =
-fexceptions is left out because openvpn
creates no threads, -Wl,--as-neede=
d because it changes which libraries
are linked rather than protecting the =
code, and -pie because the
plugins link with the same LDFLAGS: with gcc, -p=
ie after -shared links
an executable=2E C++-only flags do not apply, and
-W=
l,--no-copy-dt-needed-entries is already the GNU ld default=2E Of the
guide=
's other flags, -Wl,-z,nodlopen would stop the plugins from
loading, and -f=
no-strict-overflow, -fno-strict-aliasing,
-fno-delete-null-pointer-checks, =
-ftrivial-auto-var-init,
-fzero-call-used-regs, -fzero-init-padding-bits an=
d
-fstrict-flex-arrays are not applied by distributions by default, so
they=
 deserve their own discussion=2E -fhardened (GCC 14) also enables
-ftrivial=
-auto-var-init=3Dzero and -pie=2E Warning flags stay with the
existing list=
 in configure=2Eac=2E

A flag is only used if a small test program with a s=
tack buffer and
calls to fortified libc functions still compiles and links =
with -Werror,
as in ACL_CHECK_ADD_COMPILE_FLAGS, and with nothing on stderr=
, so
nothing is added if the user's flags alone make it warn=2E The stderr
=
check also catches linker warnings, which -Werror does not turn into
errors=
; they matter because GNU ld and lld only warn about an unknown
-z option=
=2E The accepted flags go in front of CFLAGS and LDFLAGS,
so a choice made =
there, like -fno-stack-protector or -Wl,-z,lazy, takes
precedence=2E GCC 14=
 and later combine repeated -fcf-protection options
instead, so -fcf-protec=
tion and -mbranch-protection are not added when
CC, CPPFLAGS or CFLAGS alre=
ady set one=2E Of these two,
-fcf-protection=3Dfull is only tried when the =
compiler targets x86 and
-mbranch-protection=3Dstandard only for arm64, che=
cked with the
preprocessor in the test program, so -m32 or --target in CC o=
r CFLAGS
count=2E On the FreeBSD 15 amd64 buildbot, the test program built =
with
-mbranch-protection=3Dstandard, but make then failed on it=2E
--disabl=
e-hardening turns all of this off=2E

_FORTIFY_SOURCE goes into CFLAGS rath=
er than CPPFLAGS, as Fedora and
Arch do, because it needs optimization: a m=
ake-time CFLAGS=3D-O0 then
replaces it together with the -O flag=2E Level 3=
 needs GCC 12 or clang 9,
otherwise level 2 is used, and glibc 2=2E32 and o=
lder treat 3 as 2=2E
Unlike the guide, this does not use -U_FORTIFY_SOURCE,=
 so a level
chosen elsewhere is respected: the define is skipped when CPPFL=
AGS,
CFLAGS or the compiler set another level or -U_FORTIFY_SOURCE, when
bu=
ilding without optimization, and for ASan builds, where FORTIFY can
hide an=
 overflow from ASan=2E

MinGW builds are not changed: there -fstack-protect=
or and
_FORTIFY_SOURCE can need libssp or a recent mingw-w64 runtime=2E The=

CMake build can follow in a separate patch=2E

Tested on x86_64 Linux only=
=2E On Arch (GCC 16, clang 23, glibc 2=2E44, bfd,
gold and lld): configure =
with 19 combinations of CC, CPPFLAGS, CFLAGS
and LDFLAGS (among them the Ar=
ch package flags, Debian-style flags, -O0,
-U_FORTIFY_SOURCE, -fcf-protecti=
on in CC, CPPFLAGS and CFLAGS,
-Wl,-z,execstack and the ASan flags of the G=
itHub workflow), and "make
check" of --enable-werror builds with gcc, clang=
, and clang with
ASan/UBSan=2E In containers, gcc and clang builds with and=
 without this
patch on Ubuntu 22=2E04 and 24=2E04, Debian 11 and 12, AlmaLi=
nux 9 and
Alpine 3=2E22 (GCC 10 to 14, clang 11 to 22, musl): no new warnin=
gs and
the same test results (t_net fails either way, the containers have n=
o ip
tool)=2E Debian 11 gcc and Alpine clang were built without
--enable-we=
rror, which fails there on master too=2E The two architecture
checks were t=
ried with clang -fsyntax-only for x86_64 and i386 FreeBSD,
aarch64 FreeBSD =
and Linux, and arm64 macOS: each target only accepts its
own flag=2E Not te=
sted: the BSDs themselves, macOS, Solaris and other
architectures=2E

Assis=
ted-by: Claude Code:claude-opus-5-5
Change-Id: I8fe2cbeadde3bad2185c4cee824=
ed2fe307e29e2
Signed-off-by: Aravind O R <aravindor@gmail=2Ecom>
---
M Chan=
ges=2Emd
M configure=2Eac
2 files changed, 128 insertions(+), 0 deletions(-=
)


  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/13/2=
213/4

diff --git a/Changes=2Emd b/Changes=2Emd
index 8d10d1e=2E=2Ea2f2a69 =
100644
--- a/Changes=2Emd
+++ b/Changes=2Emd
@@ -66,6 +66,14 @@
 - Support =
for Mbed TLS 3 is dropped=2E If you build OpenVPN with the Mbed TLS crypto
=
   backend, you need to upgrade to Mbed TLS 4=2E
 
+- configure now adds co=
mpiler and linker hardening flags that the toolchain
+  accepts without war=
nings: `-D_FORTIFY_SOURCE=3D3` (or 2),
+  `-fstack-protector-strong`, `-fst=
ack-clash-protection`,
+  `-fcf-protection=3Dfull` (x86) or `-mbranch-prote=
ction=3Dstandard` (arm64), and
+  `-Wl,-z,relro -Wl,-z,now -Wl,-z,noexecsta=
ck`=2E Flags given in `CFLAGS` or
+  `LDFLAGS`, and a `_FORTIFY_SOURCE` lev=
el in `CPPFLAGS`, take precedence=2E
+  MinGW builds are not changed=2E Use=
 `--disable-hardening` to turn this off=2E
+
 # Overview of changes in 2=2E=
7
 
 ## New features
diff --git a/configure=2Eac b/configure=2Eac
index ef0=
5253=2E=2Ed943eb6 100644
--- a/configure=2Eac
+++ b/configure=2Eac
@@ -214,=
6 +214,13 @@
 )
 
 AC_ARG_ENABLE(
+	[hardening],
+	[AS_HELP_STRING([--disab=
le-hardening], [do not add compiler and linker hardening flags like -D_FORT=
IFY_SOURCE, -fstack-protector-strong and -Wl,-z,now @<:@default=3Dyes@:>@])=
],
+	,
+	[enable_hardening=3D"yes"]
+)
+
+AC_ARG_ENABLE(
 	[selinux],
 	[AS=
_HELP_STRING([--enable-selinux], [enable SELinux support @<:@default=3Dno@:=
>@])],
 	,
@@ -1270,6 +1277,119 @@
    [CFLAGS=3D"`echo $CFLAGS | $SED -e '=
s/-O[a-z0-9]*//g'`"]
 fi
 
+# Hardening flags: the run-time protections fro=
m the OpenSSF "Compiler
+# Options Hardening Guide for C and C++" that Fedo=
ra and Arch apply to
+# all their packages, and Debian with dpkg-buildflags=
 hardening=3D+all,
+# through build flags or toolchain defaults=2E Left out=
 of those are
+# -fexceptions, because openvpn creates no threads, -Wl,--as=
-needed,
+# because it changes which libraries are linked rather than prote=
cting
+# the code, and -pie, because it must only reach the executable whil=
e
+# the plugins link with the same LDFLAGS=2E -Wl,-z,noexecstack is the
+#=
 default for compiler output, but GNU ld and gold can make the stack
+# exe=
cutable when an object has no =2Enote=2EGNU-stack section, so it is set
+# =
explicitly=2E
+#
+# A flag is only used if a small program with a stack buf=
fer and calls to
+# fortified libc functions still compiles and links with =
-Werror, as in
+# ACL_CHECK_ADD_COMPILE_FLAGS, and without any output on st=
derr
+# (ac_c_werror_flag, as AC_LANG_WERROR sets it), so if the user's fla=
gs
+# alone make it warn, nothing is added=2E The accepted flags go in fron=
t of
+# CFLAGS and LDFLAGS, so a choice made there by the user (e=2Eg=2E
+#=
 -fno-stack-protector or -Wl,-z,lazy) takes precedence=2E
+AC_DEFUN([ACL_CH=
ECK_ADD_HARDENING_FLAG], [
+    AC_MSG_CHECKING([whether to add $2])
+    o=
ld_hardening_flags=3D"$hardening_$1"
+    hardening_$1=3D"${hardening_$1:+$=
hardening_$1 }$2"
+    old_cflags=3D"$CFLAGS"
+    old_ldflags=3D"$LDFLAGS"=

+    old_werror_flag=3D"$ac_c_werror_flag"
+    CFLAGS=3D"-Werror $hardeni=
ng_cflags $CFLAGS"
+    LDFLAGS=3D"$hardening_ldflags $LDFLAGS"
+    ac_c_w=
error_flag=3D"yes"
+    AC_LINK_IFELSE([AC_LANG_SOURCE([[$3
+#include <stdi=
o=2Eh>
+#include <string=2Eh>
+int main(int argc, char **argv)
+{
+    char=
 buf[16];
+    snprintf(buf, sizeof(buf), "%s", argv[0]);
+    memcpy(buf, =
argv[0], (size_t)argc);
+    return buf[0];
+}]])], [hardening_ok=3D"yes"],=
 [hardening_ok=3D"no"; hardening_$1=3D"$old_hardening_flags"])
+    AC_MSG_=
RESULT([$hardening_ok])
+    CFLAGS=3D"$old_cflags"
+    LDFLAGS=3D"$old_ld=
flags"
+    ac_c_werror_flag=3D"$old_werror_flag"]
+)
+
+# MinGW is left al=
one: there -fstack-protector and _FORTIFY_SOURCE can
+# need libssp or a re=
cent mingw-w64 runtime=2E
+if test "${enable_hardening}" =3D "yes" -a "${WI=
N32}" !=3D "yes"; then
+	hardening_cflags=3D""
+	hardening_ldflags=3D""
+	#=
 Level 3 needs GCC 12 or clang 9 (glibc 2=2E33 and later warn
+	# otherwise=
), so fall back to 2=2E Older glibc treats 3 as 2=2E Not added
+	# without =
optimization (glibc warns), when CPPFLAGS, CFLAGS or the
+	# compiler alrea=
dy set another level or -U_FORTIFY_SOURCE, or for ASan
+	# builds, where FO=
RTIFY can hide an overflow from ASan (with clang, the
+	# fortified functio=
n aborts before ASan reports it)=2E
+	for fortify_level in 3 2; do
+		ACL_C=
HECK_ADD_HARDENING_FLAG([cflags], [-D_FORTIFY_SOURCE=3D$fortify_level], [
+=
#if !defined(_FORTIFY_SOURCE) || _FORTIFY_SOURCE !=3D $fortify_level
+#erro=
r "_FORTIFY_SOURCE is set elsewhere"
+#endif
+#if defined(__SANITIZE_ADDRES=
S__)
+#error "ASan build"
+#elif defined(__has_feature)
+#if __has_feature(=
address_sanitizer)
+#error "ASan build"
+#endif
+#endif
+		])
+		test "${ha=
rdening_ok}" =3D "yes" && break
+	done
+	ACL_CHECK_ADD_HARDENING_FLAG([cfla=
gs], [-fstack-protector-strong])
+	ACL_CHECK_ADD_HARDENING_FLAG([cflags], [=
-fstack-clash-protection])
+	# GCC 14 and later combine repeated -fcf-prote=
ction options instead of
+	# using the last one, so a value set by the user=
 would not take
+	# precedence over ours=2E Leave the option to the user th=
en, and treat
+	# -mbranch-protection the same way=2E Each of the two is on=
ly tried for
+	# the architecture it is meant for, x86 and arm64, as distri=
butions do=2E
+	# The check uses the compiler's own target, so -m32 or --ta=
rget in CC
+	# or CFLAGS count=2E
+	case "${CC} ${CPPFLAGS} ${CFLAGS}" in
+=
		*-fcf-protection*)
+			AC_MSG_CHECKING([whether to add -fcf-protection=3D=
full])
+			AC_MSG_RESULT([no, set by the user])
+			;;
+		*)
+			ACL_CHECK_=
ADD_HARDENING_FLAG([cflags], [-fcf-protection=3Dfull], [
+#if !defined(__x8=
6_64__) && !defined(__i386__)
+#error "not x86"
+#endif
+			])
+			;;
+	esa=
c
+	case "${CC} ${CPPFLAGS} ${CFLAGS}" in
+		*-mbranch-protection*)
+			AC_=
MSG_CHECKING([whether to add -mbranch-protection=3Dstandard])
+			AC_MSG_RE=
SULT([no, set by the user])
+			;;
+		*)
+			ACL_CHECK_ADD_HARDENING_FLAG([=
cflags], [-mbranch-protection=3Dstandard], [
+#if !defined(__aarch64__)
+#e=
rror "not arm64"
+#endif
+			])
+			;;
+	esac
+	ACL_CHECK_ADD_HARDENING_FLA=
G([ldflags], [-Wl,-z,relro])
+	ACL_CHECK_ADD_HARDENING_FLAG([ldflags], [-Wl=
,-z,now])
+	ACL_CHECK_ADD_HARDENING_FLAG([ldflags], [-Wl,-z,noexecstack])
+=
	CFLAGS=3D"${hardening_cflags} ${CFLAGS}"
+	LDFLAGS=3D"${hardening_ldflags}=
 ${LDFLAGS}"
+fi
+
 if test "${enable_pedantic}" =3D "yes"; then
 	CFLAGS=
=3D"${CFLAGS} -pedantic"
 	AC_DEFINE([PEDANTIC], [1], [Enable pedantic mode=
])

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2213?usp=
=3Demail
To unsubscribe, or for help writing mail filters, visit https://ge=
rrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: newpatchset
=
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I8fe2cbeadd=
e3bad2185c4cee824ed2fe307e29e2
Gerrit-Change-Number: 2213
Gerrit-PatchSet: =
4
Gerrit-Owner: Aravind O R <aravindor@gmail=2Ecom>
Gerrit-Reviewer: Arne S=
chwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Frank Lichtenheld <fra=
nk@lichtenheld=2Ecom>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourc=
eforge=2Enet>
Gerrit-Attention: Aravind O R <aravindor@gmail=2Ecom>
Gerrit-=
Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Attention: Fran=
k Lichtenheld <frank@lichtenheld=2Ecom>

--PltM3b2g6Gs=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Aravind O R, Arne Schwabe, Frank Lichtenheld=2E </p>
=
<p>Aravind O R <strong>uploaded patch set #4</strong> to this change=2E</p>=
<p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2213?usp=3Demail">=
View Change</a></p><p>The following approvals got outdated and were removed=
:
Build-Request+1 by Frank Lichtenheld</p><pre class=3D"blocks" style=3D"fo=
nt-family: monospace,monospace; white-space: pre-wrap;">configure: add comp=
iler and linker hardening flags<br><br>The MSVC build already uses /sdl, /g=
uard:cf and, for x86/x64 Release<br>builds, /CETCOMPAT=2E A =2E/configure b=
uild only gets what the compiler<br>enables by default or what is passed in=
 CFLAGS and LDFLAGS=2E<br>Distribution packages get hardening flags from th=
eir build tools, but<br>self-built binaries and embedded builds often do no=
t=2E Compiler defaults<br>differ too: on Ubuntu 24=2E04 a build with gcc ge=
ts a stack protector and<br>BIND_NOW, the same build with clang gets neithe=
r=2E<br><br>Add the run-time protections from the OpenSSF &quot;Compiler Op=
tions<br>Hardening Guide for C and C++&quot; that Fedora and Arch apply to =
all their<br>packages, and Debian with dpkg-buildflags hardening=3D+all, th=
rough build<br>flags or toolchain defaults, where the toolchain accepts the=
m:<br><br>  -D_FORTIFY_SOURCE=3D3 (or 2)<br>  -fstack-protector-strong<br> =
 -fstack-clash-protection<br>  -fcf-protection=3Dfull (x86) or -mbranch-pro=
tection=3Dstandard (arm64)<br>  -Wl,-z,relro -Wl,-z,now<br>  -Wl,-z,noexecs=
tack<br><br>-Wl,-z,noexecstack is the default for compiler output, but gold=
, and<br>GNU ld as built by Debian and Ubuntu, make the stack executable wh=
en an<br>object has no =2Enote=2EGNU-stack section=2E<br><br>Of the distrib=
ution flags, -fexceptions is left out because openvpn<br>creates no threads=
, -Wl,--as-needed because it changes which libraries<br>are linked rather t=
han protecting the code, and -pie because the<br>plugins link with the same=
 LDFLAGS: with gcc, -pie after -shared links<br>an executable=2E C++-only f=
lags do not apply, and<br>-Wl,--no-copy-dt-needed-entries is already the GN=
U ld default=2E Of the<br>guide&#39;s other flags, -Wl,-z,nodlopen would st=
op the plugins from<br>loading, and -fno-strict-overflow, -fno-strict-alias=
ing,<br>-fno-delete-null-pointer-checks, -ftrivial-auto-var-init,<br>-fzero=
-call-used-regs, -fzero-init-padding-bits and<br>-fstrict-flex-arrays are n=
ot applied by distributions by default, so<br>they deserve their own discus=
sion=2E -fhardened (GCC 14) also enables<br>-ftrivial-auto-var-init=3Dzero =
and -pie=2E Warning flags stay with the<br>existing list in configure=2Eac=
=2E<br><br>A flag is only used if a small test program with a stack buffer =
and<br>calls to fortified libc functions still compiles and links with -Wer=
ror,<br>as in ACL_CHECK_ADD_COMPILE_FLAGS, and with nothing on stderr, so<b=
r>nothing is added if the user&#39;s flags alone make it warn=2E The stderr=
<br>check also catches linker warnings, which -Werror does not turn into<br=
>errors; they matter because GNU ld and lld only warn about an unknown<br>-=
z option=2E The accepted flags go in front of CFLAGS and LDFLAGS,<br>so a c=
hoice made there, like -fno-stack-protector or -Wl,-z,lazy, takes<br>preced=
ence=2E GCC 14 and later combine repeated -fcf-protection options<br>instea=
d, so -fcf-protection and -mbranch-protection are not added when<br>CC, CPP=
FLAGS or CFLAGS already set one=2E Of these two,<br>-fcf-protection=3Dfull =
is only tried when the compiler targets x86 and<br>-mbranch-protection=3Dst=
andard only for arm64, checked with the<br>preprocessor in the test program=
, so -m32 or --target in CC or CFLAGS<br>count=2E On the FreeBSD 15 amd64 b=
uildbot, the test program built with<br>-mbranch-protection=3Dstandard, but=
 make then failed on it=2E<br>--disable-hardening turns all of this off=2E<=
br><br>_FORTIFY_SOURCE goes into CFLAGS rather than CPPFLAGS, as Fedora and=
<br>Arch do, because it needs optimization: a make-time CFLAGS=3D-O0 then<b=
r>replaces it together with the -O flag=2E Level 3 needs GCC 12 or clang 9,=
<br>otherwise level 2 is used, and glibc 2=2E32 and older treat 3 as 2=2E<b=
r>Unlike the guide, this does not use -U_FORTIFY_SOURCE, so a level<br>chos=
en elsewhere is respected: the define is skipped when CPPFLAGS,<br>CFLAGS o=
r the compiler set another level or -U_FORTIFY_SOURCE, when<br>building wit=
hout optimization, and for ASan builds, where FORTIFY can<br>hide an overfl=
ow from ASan=2E<br><br>MinGW builds are not changed: there -fstack-protecto=
r and<br>_FORTIFY_SOURCE can need libssp or a recent mingw-w64 runtime=2E T=
he<br>CMake build can follow in a separate patch=2E<br><br>Tested on x86_64=
 Linux only=2E On Arch (GCC 16, clang 23, glibc 2=2E44, bfd,<br>gold and ll=
d): configure with 19 combinations of CC, CPPFLAGS, CFLAGS<br>and LDFLAGS (=
among them the Arch package flags, Debian-style flags, -O0,<br>-U_FORTIFY_S=
OURCE, -fcf-protection in CC, CPPFLAGS and CFLAGS,<br>-Wl,-z,execstack and =
the ASan flags of the GitHub workflow), and &quot;make<br>check&quot; of --=
enable-werror builds with gcc, clang, and clang with<br>ASan/UBSan=2E In co=
ntainers, gcc and clang builds with and without this<br>patch on Ubuntu 22=
=2E04 and 24=2E04, Debian 11 and 12, AlmaLinux 9 and<br>Alpine 3=2E22 (GCC =
10 to 14, clang 11 to 22, musl): no new warnings and<br>the same test resul=
ts (t_net fails either way, the containers have no ip<br>tool)=2E Debian 11=
 gcc and Alpine clang were built without<br>--enable-werror, which fails th=
ere on master too=2E The two architecture<br>checks were tried with clang -=
fsyntax-only for x86_64 and i386 FreeBSD,<br>aarch64 FreeBSD and Linux, and=
 arm64 macOS: each target only accepts its<br>own flag=2E Not tested: the B=
SDs themselves, macOS, Solaris and other<br>architectures=2E<br><br>Assiste=
d-by: Claude Code:claude-opus-5-5<br>Change-Id: I8fe2cbeadde3bad2185c4cee82=
4ed2fe307e29e2<br>Signed-off-by: Aravind O R &lt;aravindor@gmail=2Ecom&gt;<=
br>---<br>M Changes=2Emd<br>M configure=2Eac<br>2 files changed, 128 insert=
ions(+), 0 deletions(-)<br><br></pre><pre class=3D"blocks" style=3D"font-fa=
mily: monospace,monospace; white-space: pre-wrap;">git pull ssh://gerrit=2E=
openvpn=2Enet:29418/openvpn refs/changes/13/2213/4</pre><pre style=3D"font-=
family: monospace,monospace; white-space: pre-wrap;"><span>diff --git a/Cha=
nges=2Emd b/Changes=2Emd</span><br><span>index 8d10d1e=2E=2Ea2f2a69 100644<=
/span><br><span>--- a/Changes=2Emd</span><br><span>+++ b/Changes=2Emd</span=
><br><span>@@ -66,6 +66,14 @@</span><br><span> - Support for Mbed TLS 3 is =
dropped=2E If you build OpenVPN with the Mbed TLS crypto</span><br><span>  =
 backend, you need to upgrade to Mbed TLS 4=2E</span><br><span> </span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+- configure now adds compiler =
and linker hardening flags that the toolchain</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+  accepts without warnings: `-D_FORTIFY_SOURCE=3D=
3` (or 2),</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  `-fstac=
k-protector-strong`, `-fstack-clash-protection`,</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+  `-fcf-protection=3Dfull` (x86) or `-mbranch-=
protection=3Dstandard` (arm64), and</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+  `-Wl,-z,relro -Wl,-z,now -Wl,-z,noexecstack`=2E Flags giv=
en in `CFLAGS` or</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
`LDFLAGS`, and a `_FORTIFY_SOURCE` level in `CPPFLAGS`, take precedence=2E<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+  MinGW builds are n=
ot changed=2E Use `--disable-hardening` to turn this off=2E</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+</span><br><span> # Overview of cha=
nges in 2=2E7</span><br><span> </span><br><span> ## New features</span><br>=
<span>diff --git a/configure=2Eac b/configure=2Eac</span><br><span>index ef=
05253=2E=2Ed943eb6 100644</span><br><span>--- a/configure=2Eac</span><br><s=
pan>+++ b/configure=2Eac</span><br><span>@@ -214,6 +214,13 @@</span><br><sp=
an> )</span><br><span> </span><br><span> AC_ARG_ENABLE(</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+	[hardening],</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+	[AS_HELP_STRING([--disable-hardening], [do n=
ot add compiler and linker hardening flags like -D_FORTIFY_SOURCE, -fstack-=
protector-strong and -Wl,-z,now @&lt;:@default=3Dyes@:&gt;@])],</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+	,</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+	[enable_hardening=3D&quot;yes&quot;]</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+)</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+AC_ARG_ENABLE(</span><br><span> 	[selinux],</span><br><span> 	[AS_H=
ELP_STRING([--enable-selinux], [enable SELinux support @&lt;:@default=3Dno@=
:&gt;@])],</span><br><span> 	,</span><br><span>@@ -1270,6 +1277,119 @@</spa=
n><br><span>    [CFLAGS=3D&quot;`echo $CFLAGS | $SED -e &#39;s/-O[a-z0-9]*/=
/g&#39;`&quot;]</span><br><span> fi</span><br><span> </span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+# Hardening flags: the run-time protectio=
ns from the OpenSSF &quot;Compiler</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+# Options Hardening Guide for C and C++&quot; that Fedora an=
d Arch apply to</span><br><span style=3D"color: hsl(120, 100%, 40%);">+# al=
l their packages, and Debian with dpkg-buildflags hardening=3D+all,</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+# through build flags or to=
olchain defaults=2E Left out of those are</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+# -fexceptions, because openvpn creates no threads, -=
Wl,--as-needed,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+# be=
cause it changes which libraries are linked rather than protecting</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+# the code, and -pie, becaus=
e it must only reach the executable while</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+# the plugins link with the same LDFLAGS=2E -Wl,-z,no=
execstack is the</span><br><span style=3D"color: hsl(120, 100%, 40%);">+# d=
efault for compiler output, but GNU ld and gold can make the stack</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+# executable when an object =
has no =2Enote=2EGNU-stack section, so it is set</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+# explicitly=2E</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+#</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+# A flag is only used if a small program with a stack buffer and cal=
ls to</span><br><span style=3D"color: hsl(120, 100%, 40%);">+# fortified li=
bc functions still compiles and links with -Werror, as in</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+# ACL_CHECK_ADD_COMPILE_FLAGS, and wi=
thout any output on stderr</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+# (ac_c_werror_flag, as AC_LANG_WERROR sets it), so if the user&#39;=
s flags</span><br><span style=3D"color: hsl(120, 100%, 40%);">+# alone make=
 it warn, nothing is added=2E The accepted flags go in front of</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+# CFLAGS and LDFLAGS, so a choi=
ce made there by the user (e=2Eg=2E</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+# -fno-stack-protector or -Wl,-z,lazy) takes precedence=2E<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+AC_DEFUN([ACL_CHECK_=
ADD_HARDENING_FLAG], [</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    AC_MSG_CHECKING([whether to add $2])</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    old_hardening_flags=3D&quot;$hardening_$1&quot;=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    hardening_$1=3D=
&quot;${hardening_$1:+$hardening_$1 }$2&quot;</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    old_cflags=3D&quot;$CFLAGS&quot;</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    old_ldflags=3D&quot;$LDFLAGS=
&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    old_werro=
r_flag=3D&quot;$ac_c_werror_flag&quot;</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    CFLAGS=3D&quot;-Werror $hardening_cflags $CFLAGS&quo=
t;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    LDFLAGS=3D&qu=
ot;$hardening_ldflags $LDFLAGS&quot;</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    ac_c_werror_flag=3D&quot;yes&quot;</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    AC_LINK_IFELSE([AC_LANG_SOURCE([[$3=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#include &lt;stdio=
=2Eh&gt;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#include &l=
t;string=2Eh&gt;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+int=
 main(int argc, char **argv)</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    char =
buf[16];</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    snprint=
f(buf, sizeof(buf), &quot;%s&quot;, argv[0]);</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    memcpy(buf, argv[0], (size_t)argc);</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    return buf[0];</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+}]])], [hardening_ok=3D&quot;y=
es&quot;], [hardening_ok=3D&quot;no&quot;; hardening_$1=3D&quot;$old_harden=
ing_flags&quot;])</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  AC_MSG_RESULT([$hardening_ok])</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    CFLAGS=3D&quot;$old_cflags&quot;</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    LDFLAGS=3D&quot;$old_ldflags&quot;</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    ac_c_werror_flag=3D&qu=
ot;$old_werror_flag&quot;]</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+# MinGW is left alone: there -=
fstack-protector and _FORTIFY_SOURCE can</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+# need libssp or a recent mingw-w64 runtime=2E</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+if test &quot;${enable_hard=
ening}&quot; =3D &quot;yes&quot; -a &quot;${WIN32}&quot; !=3D &quot;yes&quo=
t;; then</span><br><span style=3D"color: hsl(120, 100%, 40%);">+	hardening_=
cflags=3D&quot;&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+	hardening_ldflags=3D&quot;&quot;</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+	# Level 3 needs GCC 12 or clang 9 (glibc 2=2E33 and later =
warn</span><br><span style=3D"color: hsl(120, 100%, 40%);">+	# otherwise), =
so fall back to 2=2E Older glibc treats 3 as 2=2E Not added</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+	# without optimization (glibc warn=
s), when CPPFLAGS, CFLAGS or the</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+	# compiler already set another level or -U_FORTIFY_SOURCE, or=
 for ASan</span><br><span style=3D"color: hsl(120, 100%, 40%);">+	# builds,=
 where FORTIFY can hide an overflow from ASan (with clang, the</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+	# fortified function aborts bef=
ore ASan reports it)=2E</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+	for fortify_level in 3 2; do</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+		ACL_CHECK_ADD_HARDENING_FLAG([cflags], [-D_FORTIFY_SOURCE=
=3D$fortify_level], [</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+#if !defined(_FORTIFY_SOURCE) || _FORTIFY_SOURCE !=3D $fortify_level</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+#error &quot;_FORTIFY_SO=
URCE is set elsewhere&quot;</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+#endif</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#if d=
efined(__SANITIZE_ADDRESS__)</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+#error &quot;ASan build&quot;</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+#elif defined(__has_feature)</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+#if __has_feature(address_sanitizer)</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+#error &quot;ASan build&quot;<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+		])</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+		test &quot;${hardening_ok}&quot; =3D &quot;yes&quot; &amp;&=
amp; break</span><br><span style=3D"color: hsl(120, 100%, 40%);">+	done</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+	ACL_CHECK_ADD_HARDENIN=
G_FLAG([cflags], [-fstack-protector-strong])</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+	ACL_CHECK_ADD_HARDENING_FLAG([cflags], [-fstack-c=
lash-protection])</span><br><span style=3D"color: hsl(120, 100%, 40%);">+	#=
 GCC 14 and later combine repeated -fcf-protection options instead of</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+	# using the last one, so=
 a value set by the user would not take</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+	# precedence over ours=2E Leave the option to the user=
 then, and treat</span><br><span style=3D"color: hsl(120, 100%, 40%);">+	# =
-mbranch-protection the same way=2E Each of the two is only tried for</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+	# the architecture it is=
 meant for, x86 and arm64, as distributions do=2E</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+	# The check uses the compiler&#39;s own targ=
et, so -m32 or --target in CC</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+	# or CFLAGS count=2E</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+	case &quot;${CC} ${CPPFLAGS} ${CFLAGS}&quot; in</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+		*-fcf-protection*)</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+			AC_MSG_CHECKING([whether to ad=
d -fcf-protection=3Dfull])</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+			AC_MSG_RESULT([no, set by the user])</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+			;;</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+		*)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+		=
	ACL_CHECK_ADD_HARDENING_FLAG([cflags], [-fcf-protection=3Dfull], [</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+#if !defined(__x86_64__) &a=
mp;&amp; !defined(__i386__)</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+#error &quot;not x86&quot;</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+#endif</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+			])</span><br><span style=3D"color: hsl(120, 100%, 40%);">+			;;</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+	esac</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+	case &quot;${CC} ${CPPFLAGS} ${CFLAGS}&=
quot; in</span><br><span style=3D"color: hsl(120, 100%, 40%);">+		*-mbranch=
-protection*)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+			AC_=
MSG_CHECKING([whether to add -mbranch-protection=3Dstandard])</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+			AC_MSG_RESULT([no, set by the =
user])</span><br><span style=3D"color: hsl(120, 100%, 40%);">+			;;</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+		*)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+			ACL_CHECK_ADD_HARDENING_FLAG([cflags],=
 [-mbranch-protection=3Dstandard], [</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+#if !defined(__aarch64__)</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+#error &quot;not arm64&quot;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+			])</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+			;;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+	esac</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+	ACL_CHECK_ADD_HARDEN=
ING_FLAG([ldflags], [-Wl,-z,relro])</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+	ACL_CHECK_ADD_HARDENING_FLAG([ldflags], [-Wl,-z,now])</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+	ACL_CHECK_ADD_HARDENING=
_FLAG([ldflags], [-Wl,-z,noexecstack])</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+	CFLAGS=3D&quot;${hardening_cflags} ${CFLAGS}&quot;</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+	LDFLAGS=3D&quot;${harde=
ning_ldflags} ${LDFLAGS}&quot;</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+fi</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span=
><br><span> if test &quot;${enable_pedantic}&quot; =3D &quot;yes&quot;; the=
n</span><br><span> 	CFLAGS=3D&quot;${CFLAGS} -pedantic&quot;</span><br><spa=
n> 	AC_DEFINE([PEDANTIC], [1], [Enable pedantic mode])</span><br></pre><p>T=
o view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2213?us=
p=3Demail">change 2213</a>=2E To unsubscribe, or for help writing mail filt=
ers, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">=
settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMess=
age"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/Vie=
wAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/op=
envpn/+/2213?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/=
></div></div>

<div style=3D"display:none"> Gerrit-MessageType: newpatchset=
 </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div st=
yle=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:no=
ne"> Gerrit-Change-Id: I8fe2cbeadde3bad2185c4cee824ed2fe307e29e2 </div>
<di=
v style=3D"display:none"> Gerrit-Change-Number: 2213 </div>
<div style=3D"d=
isplay:none"> Gerrit-PatchSet: 4 </div>
<div style=3D"display:none"> Gerrit=
-Owner: Aravind O R &lt;aravindor@gmail=2Ecom&gt; </div>
<div style=3D"disp=
lay:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt;=
 </div>
<div style=3D"display:none"> Gerrit-Reviewer: Frank Lichtenheld &lt=
;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-CC:=
 openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div =
style=3D"display:none"> Gerrit-Attention: Aravind O R &lt;aravindor@gmail=
=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwa=
be &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> G=
errit-Attention: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>

=
</body></html>
--PltM3b2g6Gs=--


--===============4643689088188866668==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============4643689088188866668==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============4643689088188866668==--

