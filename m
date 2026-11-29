Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78C27606A31C
	for <openvpn-devel@archiver.kernel.org>; Sun, 29 Nov 2026 04:16:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=XViVp1v6;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Gyn+ea0G;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=bE/gRKrp;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=gBWL2JSk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=VMpr3cl2hQ1QRJ1FIv9jdFWvUfVzU4+Ik/+eboIm2XM=; b=XViVp1v6rpS3hGDuyjV5hASTcm
	epiW/4KYGCu0BtlunKZDxe1ubYLqjvy69BCr5hM5pSziwgQ+YP8pQeJ2rICHeWNJ5JOJwZbKMCOmd
	zSHjw/JyGQXnB6lINKt2IpAFiNVF67qm/7xrFXayvXXcPgQWzjt2wUB+Oic+nasiB3oU=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xXWKt-000000001CN-3tTy;
	Sun, 29 Nov 2026 04:16:23 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xXWKt-000000001CH-00b1
 for openvpn-devel@lists.sourceforge.net;
 Sun, 29 Nov 2026 04:16:23 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Lp0U/i2dz30K7jQkfwGbBo998cavUAU2N8npvMBIpdc=; b=Gyn+ea0GPKbT/Ok/P9BlRXaPlm
 cpmfGI7Wij981WxY4mRw8o+pNYh5LrZCY8sOeVygjeeOsZlxInEqaimD03Z+T84KgMqv/vypThjmf
 XpFNTlx89FSGpunEnW1WwjxaU4iape9+ltS0ZAezES3p4tgNeGwgh/ndLGxuDFGwsYJo=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Lp0U/i2dz30K7jQkfwGbBo998cavUAU2N8npvMBIpdc=; b=bE/gRKrpYFhzV0rSrvCTeCLh7V
 W5ZnYm9PHxL8AZMUpZ/eq3hdSBHtVhHK/RBDQQw0wDrYdFf1jybH2JKo1osBiP4Ln3TwAlg/ABxbZ
 9WTF1pVSxdv1QKOcJqrayQrIWP8NyOrIgURvSRyYeDjjcBAEofRZG0KJW1aZ9tk9yIH8=;
Received: from mail-wm1-f48.google.com ([209.85.128.48])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xXWKq-000000002rg-1KJy for openvpn-devel@lists.sourceforge.net;
 Sun, 29 Nov 2026 04:16:22 +0000
Received: by mail-wm1-f48.google.com with SMTP id
 5b1f17b1804b1-4bb70074ab2so98445555e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Sat, 28 Nov 2026 20:16:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1795925774; x=1796530574; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=Lp0U/i2dz30K7jQkfwGbBo998cavUAU2N8npvMBIpdc=;
 b=gBWL2JSkm1af0XajyuFruxZvTMc2zlp0r9Y/n8HnWXGjRqKg7fMWLQ7WYJr9ne4mWG
 sJbzjbZ3v49ShLl5+EsM4NomW0hxH3vYNzp/XY5zj7QXM1dSXfu05s36PmdY5mv2CBtJ
 yx1p5Hc1jLjHbKMVA8d/8kkrs1nAPpT1Bwe8kI+J4y0ymqLlFwUNM5yuk2+fDn68etzC
 HKqZMlo6G+vCyilb2m83MPSEplfZSJHISY7rPnMrZ14VsNoKXR2tb1H55+U1D8NvkQ1k
 pjxljv2HUmWbjhLeve1TLGjUBQigdJTQpNrTRiwu5hDzbl4ls1Xo6MyjQr92fbhwB+uv
 vz6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795925774; x=1796530574;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=Lp0U/i2dz30K7jQkfwGbBo998cavUAU2N8npvMBIpdc=;
 b=TCZ7NYSJYJ0eUxe6SMPyj6h3C14rpuR5y6jPC9iqIx/FILAMExY62SzohILKc2Tuhn
 uP5xCQza3SCzKpAQUKSnK0zGtJQWwLcJnzdKWRYspLzD1rDjmxKnj9zQ3UOOaDDujuj+
 VvzDte10sqFjMFCvw6W1tkbnKSAU9p/d17SgonKfR8EipEoThZ3k5tPH+IYBjJMicOU7
 lq7ImmhRuubEHPn5/Nd7h2XKPBBxI8tOh550u8SO0f0BShnPTua9/YLKaNXXNRo5KsIQ
 2IOlynxvyIigLYaJJmN8yXmMgKQ3ShE4vHKlDNk+akjyp2JAZ/lYbb8BdOlz0lZ9kz9/
 TB9w==
X-Gm-Message-State: APuU4Z9mdRM2FWDOHxBDMmADtEhVSWCkiT+79lmB1wHwupY05PbamzTf
 C+io1+8+s34idScXIYMOb+GAnBB+TTu/HLX8OYjVulhT/oHdziHSOUtywfBhmTfRlb4KBLZ9Scw
 6ea/AjOpaf0kOUv8kPmby6wI9f+liw/LKyAaMu4gMLcVPyKZdo5cTbO4IfhXDFAj64fmzhCmf54
 /LUY5Iyw==
X-Gm-Gg: AZFdTZc1B6dwgJoZVI+nZZAlkSbnBpattk7MlzE+sVMDv8d2IQFRziBkfusPTROkn9u
 10N42ZYAoU5eXqiMkqtat6c7rQCoewkzaskfOha+gIYvy24l3FLJ5/AUE/c/JC0Iy5eW6aKgpu2
 i4xVxqnOxoBsXe3EdWYSCecWFZWdg6mQJNCAhGVvJ17Rdcz5uMLGMKUcOwXJkPHMc4nQkwAR3k5
 gu0/LgYhZTbTrOHBbsj04bnh1xjpWsRU/H88SzOtSQikEIPd1Gxk9MT+xkwxNOR8xOCmrIB246R
 0EjBwANjt7BLBwUEInb2tzgOOnRLWRat1pARoq1dyWa64/cxm5S93FvmA1FggOfuvoXWcCGtQD5
 ATSKnQxbtrU1m46fZKikp7ZTt7GoIiEsl1mCf/b8wlTfGa1cSJjG5rtQuBwf+7XsoNR2GKX/aWf
 5h+Ou7AeTBRNapeCOz3gecteO1x/0/plwr/hivwJfe78gsGKiM5nllPL+RyGTvKYDZzd4MrAbGz
 eTYkT1ByPR+80lYaDj3RItrLjodupf9QeNM0ywQTrIa9kTZ2p0h8tT4T4z1MKFDpJEyNqT0lwjs
 lwEg4hqfT/YNhu2RrwWIFwLBO26qfjWiSnn5Gq8yZyb1REqSXM8hPlQC00sSoW7ylyLJ7DiEuqZ
 IQpcx6GCV+WnaRg/7ywuJtKO4G7Z8Yvo8XXg2HJy3eTl8AtNRFSKtlkt034xNNpPtm4e1bk1yTn
 aBtV8z6JjpYwUevcU=
X-Received: by 2002:a05:600c:a115:b0:4bb:a5e1:74ac with SMTP id
 5b1f17b1804b1-4bba5e195bcmr204346275e9.4.1795925773294; 
 Sat, 28 Nov 2026 20:16:13 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb884b39b6sm761852345e9.12.2026.11.28.20.16.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 28 Nov 2026 20:16:12 -0800 (PST)
X-Google-Original-From: "Aravind O R (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sun, 29 Nov 2026 04:16:11 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>,
 Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: I8fe2cbeadde3bad2185c4cee824ed2fe307e29e2
X-Gerrit-Change-Number: 2213
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2213?usp=email>
X-Gerrit-Commit: 9cbbf819dcc352e59843110c3bb0ceae5378245d
In-Reply-To: <gerrit.1794933726000.I8fe2cbeadde3bad2185c4cee824ed2fe307e29e2@gerrit.openvpn.net>
References: <gerrit.1794933726000.I8fe2cbeadde3bad2185c4cee824ed2fe307e29e2@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk0OTMzNzI2MDAwLkk4ZmUyY2JlYWRkZTNiYWQyMTg1YzRjZWU4MjRlZDJmZTMwN2UyOWUyQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <662a0c0d8ef803d71dc779a91e6d2a0cffc1f01f-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xXWKq-000000002rg-1KJy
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
Content-Type: multipart/mixed; boundary="===============0559981626651591500=="
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============0559981626651591500==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="ujNLCgrhlPw="; charset=UTF-8

--ujNLCgrhlPw=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Aravind O R, Arne Schwabe, Frank Lich=
tenheld=2E

Hello Arne Schwabe, Frank Lichtenheld, 

I'd like you to reexam=
ine a change=2E Please visit

    https://gerrit=2Eopenvpn=2Enet/c/openvpn/=
+/2213?usp=3Demail

to look at the new patch set (#3)=2E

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
 functions still compiles and links without any
warning, so nothing is adde=
d if the user's flags alone make it warn=2E
Warnings count as failure becau=
se GNU ld and lld only warn about an
unknown -z option=2E The accepted flag=
s go in front of CFLAGS and LDFLAGS,
so a choice made there, like -fno-stac=
k-protector or -Wl,-z,lazy, takes
precedence=2E GCC 14 and later combine re=
peated -fcf-protection options
instead, so -fcf-protection and -mbranch-pro=
tection are not added when
CC, CPPFLAGS or CFLAGS already set one=2E Of the=
se two,
-fcf-protection=3Dfull is only tried when the compiler targets x86 =
and
-mbranch-protection=3Dstandard only for arm64, checked with the
preproc=
essor in the test program, so -m32 or --target in CC or CFLAGS
count=2E On =
the FreeBSD 15 amd64 buildbot, the test program built with
-mbranch-protect=
ion=3Dstandard, but make then failed on it=2E
--disable-hardening turns all=
 of this off=2E

_FORTIFY_SOURCE goes into CFLAGS rather than CPPFLAGS, as =
Fedora and
Arch do, because it needs optimization: a make-time CFLAGS=3D-O0=
 then
replaces it together with the -O flag=2E Level 3 needs GCC 12 or clan=
g 9,
otherwise level 2 is used, and glibc 2=2E32 and older treat 3 as 2=2E
=
Unlike the guide, this does not use -U_FORTIFY_SOURCE, so a level
chosen el=
sewhere is respected: the define is skipped when CPPFLAGS,
CFLAGS or the co=
mpiler set another level or -U_FORTIFY_SOURCE, when
building without optimi=
zation, and for ASan builds, where FORTIFY can
hide an overflow from ASan=
=2E

MinGW builds are not changed: there -fstack-protector and
_FORTIFY_SOU=
RCE can need libssp or a recent mingw-w64 runtime=2E The
CMake build can fo=
llow in a separate patch=2E

Tested on x86_64 Linux only=2E On Arch (GCC 16=
, clang 23, glibc 2=2E44, bfd,
gold and lld): configure with 19 combination=
s of CC, CPPFLAGS, CFLAGS
and LDFLAGS (among them the Arch package flags, D=
ebian-style flags, -O0,
-U_FORTIFY_SOURCE, -fcf-protection in CC, CPPFLAGS =
and CFLAGS,
-Wl,-z,execstack and the ASan flags of the GitHub workflow), an=
d "make
check" of --enable-werror builds with gcc, clang, and clang with
AS=
an/UBSan=2E In containers, gcc and clang builds with and without this
patch=
 on Ubuntu 22=2E04 and 24=2E04, Debian 11 and 12, AlmaLinux 9 and
Alpine 3=
=2E22 (GCC 10 to 14, clang 11 to 22, musl): no new warnings and
the same te=
st results (t_net fails either way, the containers have no ip
tool)=2E Debi=
an 11 gcc and Alpine clang were built without
--enable-werror, which fails =
there on master too=2E The two architecture
checks were tried with clang -f=
syntax-only for x86_64 and i386 FreeBSD,
aarch64 FreeBSD and Linux, and arm=
64 macOS: each target only accepts its
own flag=2E Not tested: the BSDs the=
mselves, macOS, Solaris and other
architectures=2E

Assisted-by: Claude Cod=
e:claude-opus-5-5
Change-Id: I8fe2cbeadde3bad2185c4cee824ed2fe307e29e2
Sign=
ed-off-by: Aravind O R <aravindor@gmail=2Ecom>
---
M Changes=2Emd
M configu=
re=2Eac
2 files changed, 127 insertions(+), 0 deletions(-)


  git pull ssh=
://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/13/2213/3

diff --git =
a/Changes=2Emd b/Changes=2Emd
index 89a72fe=2E=2E10c9b96 100644
--- a/Chang=
es=2Emd
+++ b/Changes=2Emd
@@ -45,6 +45,14 @@
 - Support for Mbed TLS 3 is =
dropped=2E If you build OpenVPN with the Mbed TLS crypto
   backend, you ne=
ed to upgrade to Mbed TLS 4=2E
 
+- configure now adds compiler and linker =
hardening flags that the toolchain
+  accepts without warnings: `-D_FORTIFY=
_SOURCE=3D3` (or 2),
+  `-fstack-protector-strong`, `-fstack-clash-protecti=
on`,
+  `-fcf-protection=3Dfull` (x86) or `-mbranch-protection=3Dstandard` =
(arm64), and
+  `-Wl,-z,relro -Wl,-z,now -Wl,-z,noexecstack`=2E Flags given=
 in `CFLAGS` or
+  `LDFLAGS`, and a `_FORTIFY_SOURCE` level in `CPPFLAGS`, =
take precedence=2E
+  MinGW builds are not changed=2E Use `--disable-harden=
ing` to turn this off=2E
+
 # Overview of changes in 2=2E7
 
 ## New featur=
es
diff --git a/configure=2Eac b/configure=2Eac
index 585c3bd=2E=2E8546fd3 =
100644
--- a/configure=2Eac
+++ b/configure=2Eac
@@ -214,6 +214,13 @@
 )
 
=
 AC_ARG_ENABLE(
+	[hardening],
+	[AS_HELP_STRING([--disable-hardening], [do=
 not add compiler and linker hardening flags like -D_FORTIFY_SOURCE, -fstac=
k-protector-strong and -Wl,-z,now @<:@default=3Dyes@:>@])],
+	,
+	[enable_h=
ardening=3D"yes"]
+)
+
+AC_ARG_ENABLE(
 	[selinux],
 	[AS_HELP_STRING([--en=
able-selinux], [enable SELinux support @<:@default=3Dno@:>@])],
 	,
@@ -126=
3,6 +1270,118 @@
    [CFLAGS=3D"`echo $CFLAGS | $SED -e 's/-O[a-z0-9]*//g'`=
"]
 fi
 
+# Hardening flags: the run-time protections from the OpenSSF "Com=
piler
+# Options Hardening Guide for C and C++" that Fedora and Arch apply =
to
+# all their packages, and Debian with dpkg-buildflags hardening=3D+all,=

+# through build flags or toolchain defaults=2E Left out of those are
+# -=
fexceptions, because openvpn creates no threads, -Wl,--as-needed,
+# becaus=
e it changes which libraries are linked rather than protecting
+# the code,=
 and -pie, because it must only reach the executable while
+# the plugins l=
ink with the same LDFLAGS=2E -Wl,-z,noexecstack is the
+# default for compi=
ler output, but GNU ld and gold can make the stack
+# executable when an ob=
ject has no =2Enote=2EGNU-stack section, so it is set
+# explicitly=2E
+#
+=
# A flag is only used if a small program with a stack buffer and calls to
+=
# fortified libc functions still compiles and links without any warning
+# =
(ac_c_werror_flag, as AC_LANG_WERROR sets it), so if the user's flags
+# al=
one make it warn, nothing is added=2E The accepted flags go in front of
+# =
CFLAGS and LDFLAGS, so a choice made there by the user (e=2Eg=2E
+# -fno-st=
ack-protector or -Wl,-z,lazy) takes precedence=2E
+AC_DEFUN([ACL_CHECK_ADD_=
HARDENING_FLAG], [
+    AC_MSG_CHECKING([whether to add $2])
+    old_harde=
ning_flags=3D"$hardening_$1"
+    hardening_$1=3D"${hardening_$1:+$hardenin=
g_$1 }$2"
+    old_cflags=3D"$CFLAGS"
+    old_ldflags=3D"$LDFLAGS"
+    ol=
d_werror_flag=3D"$ac_c_werror_flag"
+    CFLAGS=3D"$hardening_cflags $CFLAG=
S"
+    LDFLAGS=3D"$hardening_ldflags $LDFLAGS"
+    ac_c_werror_flag=3D"ye=
s"
+    AC_LINK_IFELSE([AC_LANG_SOURCE([[$3
+#include <stdio=2Eh>
+#include=
 <string=2Eh>
+int main(int argc, char **argv)
+{
+    char buf[16];
+    s=
nprintf(buf, sizeof(buf), "%s", argv[0]);
+    memcpy(buf, argv[0], (size_t=
)argc);
+    return buf[0];
+}]])], [hardening_ok=3D"yes"], [hardening_ok=
=3D"no"; hardening_$1=3D"$old_hardening_flags"])
+    AC_MSG_RESULT([$harde=
ning_ok])
+    CFLAGS=3D"$old_cflags"
+    LDFLAGS=3D"$old_ldflags"
+    ac=
_c_werror_flag=3D"$old_werror_flag"]
+)
+
+# MinGW is left alone: there -fs=
tack-protector and _FORTIFY_SOURCE can
+# need libssp or a recent mingw-w64=
 runtime=2E
+if test "${enable_hardening}" =3D "yes" -a "${WIN32}" !=3D "ye=
s"; then
+	hardening_cflags=3D""
+	hardening_ldflags=3D""
+	# Level 3 needs=
 GCC 12 or clang 9 (glibc 2=2E33 and later warn
+	# otherwise), so fall bac=
k to 2=2E Older glibc treats 3 as 2=2E Not added
+	# without optimization (=
glibc warns), when CPPFLAGS, CFLAGS or the
+	# compiler already set another=
 level or -U_FORTIFY_SOURCE, or for ASan
+	# builds, where FORTIFY can hide=
 an overflow from ASan (with clang, the
+	# fortified function aborts befor=
e ASan reports it)=2E
+	for fortify_level in 3 2; do
+		ACL_CHECK_ADD_HARDE=
NING_FLAG([cflags], [-D_FORTIFY_SOURCE=3D$fortify_level], [
+#if !defined(_=
FORTIFY_SOURCE) || _FORTIFY_SOURCE !=3D $fortify_level
+#error "_FORTIFY_SO=
URCE is set elsewhere"
+#endif
+#if defined(__SANITIZE_ADDRESS__)
+#error "=
ASan build"
+#elif defined(__has_feature)
+#if __has_feature(address_saniti=
zer)
+#error "ASan build"
+#endif
+#endif
+		])
+		test "${hardening_ok}" =
=3D "yes" && break
+	done
+	ACL_CHECK_ADD_HARDENING_FLAG([cflags], [-fstack=
-protector-strong])
+	ACL_CHECK_ADD_HARDENING_FLAG([cflags], [-fstack-clash=
-protection])
+	# GCC 14 and later combine repeated -fcf-protection options=
 instead of
+	# using the last one, so a value set by the user would not ta=
ke
+	# precedence over ours=2E Leave the option to the user then, and treat=

+	# -mbranch-protection the same way=2E Each of the two is only tried for
=
+	# the architecture it is meant for, x86 and arm64, as distributions do=2E=

+	# The check uses the compiler's own target, so -m32 or --target in CC
+	=
# or CFLAGS count=2E
+	case "${CC} ${CPPFLAGS} ${CFLAGS}" in
+		*-fcf-prote=
ction*)
+			AC_MSG_CHECKING([whether to add -fcf-protection=3Dfull])
+			AC=
_MSG_RESULT([no, set by the user])
+			;;
+		*)
+			ACL_CHECK_ADD_HARDENING=
_FLAG([cflags], [-fcf-protection=3Dfull], [
+#if !defined(__x86_64__) && !d=
efined(__i386__)
+#error "not x86"
+#endif
+			])
+			;;
+	esac
+	case "${C=
C} ${CPPFLAGS} ${CFLAGS}" in
+		*-mbranch-protection*)
+			AC_MSG_CHECKING(=
[whether to add -mbranch-protection=3Dstandard])
+			AC_MSG_RESULT([no, set=
 by the user])
+			;;
+		*)
+			ACL_CHECK_ADD_HARDENING_FLAG([cflags], [-mb=
ranch-protection=3Dstandard], [
+#if !defined(__aarch64__)
+#error "not arm=
64"
+#endif
+			])
+			;;
+	esac
+	ACL_CHECK_ADD_HARDENING_FLAG([ldflags], =
[-Wl,-z,relro])
+	ACL_CHECK_ADD_HARDENING_FLAG([ldflags], [-Wl,-z,now])
+	A=
CL_CHECK_ADD_HARDENING_FLAG([ldflags], [-Wl,-z,noexecstack])
+	CFLAGS=3D"${=
hardening_cflags} ${CFLAGS}"
+	LDFLAGS=3D"${hardening_ldflags} ${LDFLAGS}"
=
+fi
+
 if test "${enable_pedantic}" =3D "yes"; then
 	CFLAGS=3D"${CFLAGS} -=
pedantic"
 	AC_DEFINE([PEDANTIC], [1], [Enable pedantic mode])

-- 
To view=
, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2213?usp=3Demail
To unsu=
bscribe, or for help writing mail filters, visit https://gerrit=2Eopenvpn=
=2Enet/settings?usp=3Demail

Gerrit-MessageType: newpatchset
Gerrit-Project=
: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I8fe2cbeadde3bad2185c4cee=
824ed2fe307e29e2
Gerrit-Change-Number: 2213
Gerrit-PatchSet: 3
Gerrit-Owner=
: Aravind O R <aravindor@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-o=
penvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Frank Lichtenheld <frank@lichtenheld=
=2Ecom>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
=
Gerrit-Attention: Aravind O R <aravindor@gmail=2Ecom>
Gerrit-Attention: Arn=
e Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Attention: Frank Lichtenheld =
<frank@lichtenheld=2Ecom>

--ujNLCgrhlPw=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Aravind O R, Arne Schwabe, Frank Lichtenheld=2E </p>
=
<p>Aravind O R <strong>uploaded patch set #3</strong> to this change=2E</p>=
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
 still compiles and links without any<br>warning, so nothing is added if th=
e user&#39;s flags alone make it warn=2E<br>Warnings count as failure becau=
se GNU ld and lld only warn about an<br>unknown -z option=2E The accepted f=
lags go in front of CFLAGS and LDFLAGS,<br>so a choice made there, like -fn=
o-stack-protector or -Wl,-z,lazy, takes<br>precedence=2E GCC 14 and later c=
ombine repeated -fcf-protection options<br>instead, so -fcf-protection and =
-mbranch-protection are not added when<br>CC, CPPFLAGS or CFLAGS already se=
t one=2E Of these two,<br>-fcf-protection=3Dfull is only tried when the com=
piler targets x86 and<br>-mbranch-protection=3Dstandard only for arm64, che=
cked with the<br>preprocessor in the test program, so -m32 or --target in C=
C or CFLAGS<br>count=2E On the FreeBSD 15 amd64 buildbot, the test program =
built with<br>-mbranch-protection=3Dstandard, but make then failed on it=2E=
<br>--disable-hardening turns all of this off=2E<br><br>_FORTIFY_SOURCE goe=
s into CFLAGS rather than CPPFLAGS, as Fedora and<br>Arch do, because it ne=
eds optimization: a make-time CFLAGS=3D-O0 then<br>replaces it together wit=
h the -O flag=2E Level 3 needs GCC 12 or clang 9,<br>otherwise level 2 is u=
sed, and glibc 2=2E32 and older treat 3 as 2=2E<br>Unlike the guide, this d=
oes not use -U_FORTIFY_SOURCE, so a level<br>chosen elsewhere is respected:=
 the define is skipped when CPPFLAGS,<br>CFLAGS or the compiler set another=
 level or -U_FORTIFY_SOURCE, when<br>building without optimization, and for=
 ASan builds, where FORTIFY can<br>hide an overflow from ASan=2E<br><br>Min=
GW builds are not changed: there -fstack-protector and<br>_FORTIFY_SOURCE c=
an need libssp or a recent mingw-w64 runtime=2E The<br>CMake build can foll=
ow in a separate patch=2E<br><br>Tested on x86_64 Linux only=2E On Arch (GC=
C 16, clang 23, glibc 2=2E44, bfd,<br>gold and lld): configure with 19 comb=
inations of CC, CPPFLAGS, CFLAGS<br>and LDFLAGS (among them the Arch packag=
e flags, Debian-style flags, -O0,<br>-U_FORTIFY_SOURCE, -fcf-protection in =
CC, CPPFLAGS and CFLAGS,<br>-Wl,-z,execstack and the ASan flags of the GitH=
ub workflow), and &quot;make<br>check&quot; of --enable-werror builds with =
gcc, clang, and clang with<br>ASan/UBSan=2E In containers, gcc and clang bu=
ilds with and without this<br>patch on Ubuntu 22=2E04 and 24=2E04, Debian 1=
1 and 12, AlmaLinux 9 and<br>Alpine 3=2E22 (GCC 10 to 14, clang 11 to 22, m=
usl): no new warnings and<br>the same test results (t_net fails either way,=
 the containers have no ip<br>tool)=2E Debian 11 gcc and Alpine clang were =
built without<br>--enable-werror, which fails there on master too=2E The tw=
o architecture<br>checks were tried with clang -fsyntax-only for x86_64 and=
 i386 FreeBSD,<br>aarch64 FreeBSD and Linux, and arm64 macOS: each target o=
nly accepts its<br>own flag=2E Not tested: the BSDs themselves, macOS, Sola=
ris and other<br>architectures=2E<br><br>Assisted-by: Claude Code:claude-op=
us-5-5<br>Change-Id: I8fe2cbeadde3bad2185c4cee824ed2fe307e29e2<br>Signed-of=
f-by: Aravind O R &lt;aravindor@gmail=2Ecom&gt;<br>---<br>M Changes=2Emd<br=
>M configure=2Eac<br>2 files changed, 127 insertions(+), 0 deletions(-)<br>=
<br></pre><pre class=3D"blocks" style=3D"font-family: monospace,monospace; =
white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn=
 refs/changes/13/2213/3</pre><pre style=3D"font-family: monospace,monospace=
; white-space: pre-wrap;"><span>diff --git a/Changes=2Emd b/Changes=2Emd</s=
pan><br><span>index 89a72fe=2E=2E10c9b96 100644</span><br><span>--- a/Chang=
es=2Emd</span><br><span>+++ b/Changes=2Emd</span><br><span>@@ -45,6 +45,14 =
@@</span><br><span> - Support for Mbed TLS 3 is dropped=2E If you build Ope=
nVPN with the Mbed TLS crypto</span><br><span>   backend, you need to upgra=
de to Mbed TLS 4=2E</span><br><span> </span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+- configure now adds compiler and linker hardening flags =
that the toolchain</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
 accepts without warnings: `-D_FORTIFY_SOURCE=3D3` (or 2),</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+  `-fstack-protector-strong`, `-fsta=
ck-clash-protection`,</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+  `-fcf-protection=3Dfull` (x86) or `-mbranch-protection=3Dstandard` (arm=
64), and</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  `-Wl,-z,r=
elro -Wl,-z,now -Wl,-z,noexecstack`=2E Flags given in `CFLAGS` or</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+  `LDFLAGS`, and a `_FORTIFY_=
SOURCE` level in `CPPFLAGS`, take precedence=2E</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+  MinGW builds are not changed=2E Use `--disabl=
e-hardening` to turn this off=2E</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+</span><br><span> # Overview of changes in 2=2E7</span><br><sp=
an> </span><br><span> ## New features</span><br><span>diff --git a/configur=
e=2Eac b/configure=2Eac</span><br><span>index 585c3bd=2E=2E8546fd3 100644</=
span><br><span>--- a/configure=2Eac</span><br><span>+++ b/configure=2Eac</s=
pan><br><span>@@ -214,6 +214,13 @@</span><br><span> )</span><br><span> </sp=
an><br><span> AC_ARG_ENABLE(</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+	[hardening],</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+	[AS_HELP_STRING([--disable-hardening], [do not add compiler and linker =
hardening flags like -D_FORTIFY_SOURCE, -fstack-protector-strong and -Wl,-z=
,now @&lt;:@default=3Dyes@:&gt;@])],</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+	,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
	[enable_hardening=3D&quot;yes&quot;]</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+AC_ARG_ENABLE(</spa=
n><br><span> 	[selinux],</span><br><span> 	[AS_HELP_STRING([--enable-selinu=
x], [enable SELinux support @&lt;:@default=3Dno@:&gt;@])],</span><br><span>=
 	,</span><br><span>@@ -1263,6 +1270,118 @@</span><br><span>    [CFLAGS=3D&=
quot;`echo $CFLAGS | $SED -e &#39;s/-O[a-z0-9]*//g&#39;`&quot;]</span><br><=
span> fi</span><br><span> </span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+# Hardening flags: the run-time protections from the OpenSSF &quot;C=
ompiler</span><br><span style=3D"color: hsl(120, 100%, 40%);">+# Options Ha=
rdening Guide for C and C++&quot; that Fedora and Arch apply to</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+# all their packages, and Debia=
n with dpkg-buildflags hardening=3D+all,</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+# through build flags or toolchain defaults=2E Left ou=
t of those are</span><br><span style=3D"color: hsl(120, 100%, 40%);">+# -fe=
xceptions, because openvpn creates no threads, -Wl,--as-needed,</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+# because it changes which libr=
aries are linked rather than protecting</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+# the code, and -pie, because it must only reach the ex=
ecutable while</span><br><span style=3D"color: hsl(120, 100%, 40%);">+# the=
 plugins link with the same LDFLAGS=2E -Wl,-z,noexecstack is the</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+# default for compiler output,=
 but GNU ld and gold can make the stack</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+# executable when an object has no =2Enote=2EGNU-stack =
section, so it is set</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+# explicitly=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+# A flag is only use=
d if a small program with a stack buffer and calls to</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+# fortified libc functions still compiles=
 and links without any warning</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+# (ac_c_werror_flag, as AC_LANG_WERROR sets it), so if the user&=
#39;s flags</span><br><span style=3D"color: hsl(120, 100%, 40%);">+# alone =
make it warn, nothing is added=2E The accepted flags go in front of</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+# CFLAGS and LDFLAGS, so a =
choice made there by the user (e=2Eg=2E</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+# -fno-stack-protector or -Wl,-z,lazy) takes precedence=
=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+AC_DEFUN([ACL_CH=
ECK_ADD_HARDENING_FLAG], [</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    AC_MSG_CHECKING([whether to add $2])</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    old_hardening_flags=3D&quot;$hardening_$1&q=
uot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    hardening_$=
1=3D&quot;${hardening_$1:+$hardening_$1 }$2&quot;</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    old_cflags=3D&quot;$CFLAGS&quot;</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    old_ldflags=3D&quot;$LDF=
LAGS&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    old_w=
error_flag=3D&quot;$ac_c_werror_flag&quot;</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    CFLAGS=3D&quot;$hardening_cflags $CFLAGS&quot;</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    LDFLAGS=3D&quot;$=
hardening_ldflags $LDFLAGS&quot;</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    ac_c_werror_flag=3D&quot;yes&quot;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    AC_LINK_IFELSE([AC_LANG_SOURCE([[$3</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+#include &lt;stdio=2E=
h&gt;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#include &lt;s=
tring=2Eh&gt;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+int ma=
in(int argc, char **argv)</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    char buf=
[16];</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    snprintf(b=
uf, sizeof(buf), &quot;%s&quot;, argv[0]);</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    memcpy(buf, argv[0], (size_t)argc);</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    return buf[0];</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+}]])], [hardening_ok=3D&quot;yes&=
quot;], [hardening_ok=3D&quot;no&quot;; hardening_$1=3D&quot;$old_hardening=
_flags&quot;])</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    A=
C_MSG_RESULT([$hardening_ok])</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    CFLAGS=3D&quot;$old_cflags&quot;</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    LDFLAGS=3D&quot;$old_ldflags&quot;</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    ac_c_werror_flag=3D&quot;=
$old_werror_flag&quot;]</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+# MinGW is left alone: there -fst=
ack-protector and _FORTIFY_SOURCE can</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+# need libssp or a recent mingw-w64 runtime=2E</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+if test &quot;${enable_hardeni=
ng}&quot; =3D &quot;yes&quot; -a &quot;${WIN32}&quot; !=3D &quot;yes&quot;;=
 then</span><br><span style=3D"color: hsl(120, 100%, 40%);">+	hardening_cfl=
ags=3D&quot;&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+	=
hardening_ldflags=3D&quot;&quot;</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+	# Level 3 needs GCC 12 or clang 9 (glibc 2=2E33 and later war=
n</span><br><span style=3D"color: hsl(120, 100%, 40%);">+	# otherwise), so =
fall back to 2=2E Older glibc treats 3 as 2=2E Not added</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+	# without optimization (glibc warns),=
 when CPPFLAGS, CFLAGS or the</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+	# compiler already set another level or -U_FORTIFY_SOURCE, or fo=
r ASan</span><br><span style=3D"color: hsl(120, 100%, 40%);">+	# builds, wh=
ere FORTIFY can hide an overflow from ASan (with clang, the</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+	# fortified function aborts before=
 ASan reports it)=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+	for fortify_level in 3 2; do</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+		ACL_CHECK_ADD_HARDENING_FLAG([cflags], [-D_FORTIFY_SOURCE=3D$f=
ortify_level], [</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#if=
 !defined(_FORTIFY_SOURCE) || _FORTIFY_SOURCE !=3D $fortify_level</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+#error &quot;_FORTIFY_SOURCE =
is set elsewhere&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+#endif</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#if define=
d(__SANITIZE_ADDRESS__)</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+#error &quot;ASan build&quot;</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+#elif defined(__has_feature)</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+#if __has_feature(address_sanitizer)</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+#error &quot;ASan build&quot;</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+		])</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+		test &quot;${hardening_ok}&quot; =3D &quot;yes&quot; &amp;&amp; =
break</span><br><span style=3D"color: hsl(120, 100%, 40%);">+	done</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+	ACL_CHECK_ADD_HARDENING_FLA=
G([cflags], [-fstack-protector-strong])</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+	ACL_CHECK_ADD_HARDENING_FLAG([cflags], [-fstack-clash-=
protection])</span><br><span style=3D"color: hsl(120, 100%, 40%);">+	# GCC =
14 and later combine repeated -fcf-protection options instead of</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+	# using the last one, so a va=
lue set by the user would not take</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+	# precedence over ours=2E Leave the option to the user then=
, and treat</span><br><span style=3D"color: hsl(120, 100%, 40%);">+	# -mbra=
nch-protection the same way=2E Each of the two is only tried for</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+	# the architecture it is mean=
t for, x86 and arm64, as distributions do=2E</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+	# The check uses the compiler&#39;s own target, s=
o -m32 or --target in CC</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+	# or CFLAGS count=2E</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+	case &quot;${CC} ${CPPFLAGS} ${CFLAGS}&quot; in</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+		*-fcf-protection*)</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+			AC_MSG_CHECKING([whether to add -fc=
f-protection=3Dfull])</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+			AC_MSG_RESULT([no, set by the user])</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+			;;</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+		*)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+			ACL_=
CHECK_ADD_HARDENING_FLAG([cflags], [-fcf-protection=3Dfull], [</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+#if !defined(__x86_64__) &amp;&a=
mp; !defined(__i386__)</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+#error &quot;not x86&quot;</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+#endif</span><br><span style=3D"color: hsl(120, 100%, 40%);">+			=
])</span><br><span style=3D"color: hsl(120, 100%, 40%);">+			;;</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+	esac</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+	case &quot;${CC} ${CPPFLAGS} ${CFLAGS}&quot;=
 in</span><br><span style=3D"color: hsl(120, 100%, 40%);">+		*-mbranch-prot=
ection*)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+			AC_MSG_C=
HECKING([whether to add -mbranch-protection=3Dstandard])</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+			AC_MSG_RESULT([no, set by the user]=
)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+			;;</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+		*)</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+			ACL_CHECK_ADD_HARDENING_FLAG([cflags], [-mbr=
anch-protection=3Dstandard], [</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+#if !defined(__aarch64__)</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+#error &quot;not arm64&quot;</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+#endif</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+			])</span><br><span style=3D"color: hsl(120, 100%, 40%);">+	=
		;;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+	esac</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+	ACL_CHECK_ADD_HARDENING_FLAG=
([ldflags], [-Wl,-z,relro])</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+	ACL_CHECK_ADD_HARDENING_FLAG([ldflags], [-Wl,-z,now])</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+	ACL_CHECK_ADD_HARDENING_FLAG([l=
dflags], [-Wl,-z,noexecstack])</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+	CFLAGS=3D&quot;${hardening_cflags} ${CFLAGS}&quot;</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+	LDFLAGS=3D&quot;${hardening_ldf=
lags} ${LDFLAGS}&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+fi</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><sp=
an> if test &quot;${enable_pedantic}&quot; =3D &quot;yes&quot;; then</span>=
<br><span> 	CFLAGS=3D&quot;${CFLAGS} -pedantic&quot;</span><br><span> 	AC_D=
EFINE([PEDANTIC], [1], [Enable pedantic mode])</span><br></pre><p>To view, =
visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2213?usp=3Demai=
l">change 2213</a>=2E To unsubscribe, or for help writing mail filters, vis=
it <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings=
</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><di=
v itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"=
><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/=
2213?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div><=
/div>

<div style=3D"display:none"> Gerrit-MessageType: newpatchset </div>
=
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"d=
isplay:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Ger=
rit-Change-Id: I8fe2cbeadde3bad2185c4cee824ed2fe307e29e2 </div>
<div style=
=3D"display:none"> Gerrit-Change-Number: 2213 </div>
<div style=3D"display:=
none"> Gerrit-PatchSet: 3 </div>
<div style=3D"display:none"> Gerrit-Owner:=
 Aravind O R &lt;aravindor@gmail=2Ecom&gt; </div>
<div style=3D"display:non=
e"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>=

<div style=3D"display:none"> Gerrit-Reviewer: Frank Lichtenheld &lt;frank@=
lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvp=
n-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=
=3D"display:none"> Gerrit-Attention: Aravind O R &lt;aravindor@gmail=2Ecom&=
gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;=
arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-A=
ttention: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>

</body>=
</html>
--ujNLCgrhlPw=--


--===============0559981626651591500==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============0559981626651591500==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============0559981626651591500==--

