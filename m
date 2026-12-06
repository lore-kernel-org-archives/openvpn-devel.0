Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10B96606A321
	for <openvpn-devel@archiver.kernel.org>; Sun,  6 Dec 2026 13:16:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Ps9bN0x7;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=gZU72/xa;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=bfI4gfQN;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=MsJDtHqF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=e6rbKdJICIwqpP5MAKOawmeodmKQsWdoC8g6x2T5W90=; b=Ps9bN0x7GXITrhNFCtmeTqpmNR
	dm9+reO4SEVZqkGmkJ+MV6i82NeU+iKV4F61bVhe5XxONqGvmfvCvQe5k9HWMmc5MKVTLbpWjYQMU
	4CdiAZXt1eYj4nT8V53bndv0cPu2Da1ZonbcgaFh7aNlmajA7nPbTzVJuY6id3ZTA128=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xaC6V-000000001Kc-3BDg;
	Sun, 06 Dec 2026 13:16:35 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xaC6U-000000001KV-2dj4
 for openvpn-devel@lists.sourceforge.net;
 Sun, 06 Dec 2026 13:16:34 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=1Bc8AFsekDRzHeuKlBHwFidXOwqsCwKQ0uQ3NTe420o=; b=gZU72/xaL26BljUGPaIRUbW/+s
 6EFA/YsQbH4Z97aXk13yFgrcsgk0T3FTO49oVVSL6NS5+FKmgsT1Qw8xSYDSCUzTPlFONNhIH+AXu
 pIPHxOBTo3wQtNEloBUNhGNZ7KdvzMIYsdknbIxY7uhF57CHE3aEG1b3Xm98NlmIDW64=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=1Bc8AFsekDRzHeuKlBHwFidXOwqsCwKQ0uQ3NTe420o=; b=bfI4gfQNgPC79Uu/jHfZ9WZJGY
 nr3/IZU/jpxuZw4e4efDepoC1ummB1louutS0afytQAPNjiCP16xM/MM5Au1gkvdhXZMJCbvHz8ZV
 sNWOR/CZTaMXXAiyY9aTBNmPA+Zy4JsBsb+4sX8lN5rqAHfdiodrM0nUF6DpdQg/c0xE=;
Received: from mail-wm1-f43.google.com ([209.85.128.43])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xaC6R-000000004zF-45U6 for openvpn-devel@lists.sourceforge.net;
 Sun, 06 Dec 2026 13:16:34 +0000
Received: by mail-wm1-f43.google.com with SMTP id
 5b1f17b1804b1-4a2d6d01ecbso13902015e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Sun, 06 Dec 2026 05:16:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796562985; x=1797167785; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=1Bc8AFsekDRzHeuKlBHwFidXOwqsCwKQ0uQ3NTe420o=;
 b=MsJDtHqFsynXG+eKqaq+HLhEa6h0LXrP6zS+hp0WFXcOCsSijoGU/bM/dP9084JFRP
 2/thvBzui+y4AJE+jsVh20BOovfv6vkY0vDXO8BjhJHjMTvO+w55plULtse3Smfj7Yzi
 GnvoMlJx1lWit38EUY6GRZshPZpL2cfYfsW9KaJCywLYEe+TPfmtyGhf6ikaXQOADNhr
 /S/oPezdo9U4JKKOSc5rGNB7svVof6+qJVTxigiSkqI7tWT5kYJk+lNhuzoWweHR9/PM
 hzJQQ8ZaoezfxgXUPSnGBwVzgZwv5vF4CvrhiQDdG6stGco05VBiH8n9n/j94zmozuRj
 I8gA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796562985; x=1797167785;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=1Bc8AFsekDRzHeuKlBHwFidXOwqsCwKQ0uQ3NTe420o=;
 b=wmjd8n6jMdblyrjHNPQxx5MlS776l5i3xRvrSLXNwvy5NQCNTLvGpsq1Db5ItxLFCE
 4+FCxFXniFHknzFdxhT7axq0gOsesevuRRwubTZRK2sI3/WceAhnT/C3UOqMU5J/7DkW
 cexD6XkSIGMNbqEfVNA/9TgZ+Cb3Hpu4eKHdaINdu8iw0BRdap4Ao86QUgpngq03bUU2
 CynJZHk6xhD0sG12WTXkTNOUXpPHBWnmSCiAjS5iL9CFCbJi8N36gttdnG9oQhQaLwoy
 2VDemX/QN4B/esg0kh8XcuvSY4dFIW6S4Gjssty0wj8iIR24PddQgZDdijP9KwdL9nBO
 8pNA==
X-Gm-Message-State: APuU4Z+PRgXz2gUxoBFzoSlWK/02pQvTeCakSkXPRlRgQsOE/SEtSmC/
 sqJyHSzFGqwWnsWUu61wthlowRMtkqn3c0hK2FLCor7jX7lmOnXIKuetNhK73zKvHMrMUc80OD4
 oA7cwLbwJVT+4125HydkEdI+4HGPdnSp1DYnzQ1MrXtT3MBXqAXSV4GUjYydmZeV+fj4P
X-Gm-Gg: AZFdTZevpVNvkctfGDahcQfk3w4IMzBt7bvo0xysY4k4uQV2CTPDwgzYYgcXpiBthIJ
 lu/HPHZ7vvUb57JlI4G/GzgqgMgevBpkjwehMgWw4rYRmEoq4JCpCipDUvkEumGq4Kql6p0iMqC
 +49Luzgxg5plEV1kEJZSa491kRTn70wglEai5HNWfMUxSefmboP4w/LWNO3fBDk6neSSoBlqCLD
 7Da0dg+SIsuzGSYPxMAsi/hH1iDLr8sATOGdj6dhAVZzv4nyNkVii7fIKD0QDjQAQGaun5up2yf
 zzGZoQcFYRDZy3pTV3Y+mUCZTuOU8xjSJ9uh/ceKNjuKYOnlnNN1blvKEvtL76PAF2adX6EKE61
 Az516oYq2o/QTVcPx4U+Mj7JFx57lW769NOHdKPGXWfH3aaNp6MVyY0NyMZosHYD/Qfu0V0LDzb
 hm+0Y73AYKV41/xNziG+qi91OybnGEcMv7/FNIkNa8WOwXLxauzxX+CXfkGdEh9sEmNZXbv+yFQ
 s57PJ4hbmoOvkAFdntznb7tjxeogqI5F5j17B0zS2t/62oTjvCfaRbRP+G4DQwWILmT8Qqb86ie
 SCW87bA7ubKtjlKaatB5tvlTLGL4TPtpTFLWTmKyoyrvoA+pQI5P2TcJybASwoG7JkWdVGbCgjc
 Lwu5iioKS37MY3e7NGhYFjK4XwU412xiPFGAtR50di+nSBS9FifdWNh2pmWhBq6uI2is6j9S3AX
 2IU2lSg+NquC0s6C8B7oxR9y3btst/8bhNjeE=
X-Received: by 2002:a05:600c:4f84:b0:4a7:9006:b176 with SMTP id
 5b1f17b1804b1-4bbeb84cd78mr155431965e9.7.1796562984668; 
 Sun, 06 Dec 2026 05:16:24 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe00daf7fsm329730785e9.13.2026.12.06.05.16.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 05:16:24 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sun, 6 Dec 2026 13:16:22 +0000
To: Aravind O R <aravindor@gmail.com>, Arne Schwabe <arne-openvpn@rfc2549.org>,
 Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 7
X-Gerrit-Change-Id: I8fe2cbeadde3bad2185c4cee824ed2fe307e29e2
X-Gerrit-Change-Number: 2213
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2213?usp=email>
X-Gerrit-Commit: fe4f98d85890237d448d2cc1e31ed10b01e57e7a
In-Reply-To: <gerrit.1794933726000.I8fe2cbeadde3bad2185c4cee824ed2fe307e29e2@gerrit.openvpn.net>
References: <gerrit.1794933726000.I8fe2cbeadde3bad2185c4cee824ed2fe307e29e2@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk0OTMzNzI2MDAwLkk4ZmUyY2JlYWRkZTNiYWQyMTg1YzRjZWU4MjRlZDJmZTMwN2UyOWUyQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <1d71b9c928bb46f0cfc851e5d6081b03e4adba03-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xaC6R-000000004zF-45U6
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
From: "Gert Doering \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: gert@greenie.muc.de, aravindor@gmail.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, frank@lichtenheld.com
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============2027148998735892712=="
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2027148998735892712==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="NBBD+v1ngRQ="; charset=UTF-8

--NBBD+v1ngRQ=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has uploaded a new patch set (#7) to the change originally cre=
ated by Aravind O R=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2213?us=
p=3Demail )

The following approvals got outdated and were removed:
Build-R=
equest+1 by Frank Lichtenheld, Code-Review+2 by Frank Lichtenheld


Change =
subject: configure: add compiler and linker hardening flags
=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

configure: add compiler and =
linker hardening flags

The MSVC build already uses /sdl, /guard:cf and, fo=
r x86/x64 Release
builds, /CETCOMPAT=2E A =2E/configure build only gets wha=
t the compiler
enables by default or what is passed in CFLAGS and LDFLAGS=
=2E
Distribution packages get hardening flags from their build tools, but
s=
elf-built binaries and embedded builds often do not=2E Compiler defaults
di=
ffer too: on Ubuntu 24=2E04 a build with gcc gets a stack protector and
BIN=
D_NOW, the same build with clang gets neither=2E

Add the run-time protecti=
ons from the OpenSSF "Compiler Options
Hardening Guide for C and C++" that =
Fedora and Arch apply to all their
packages, and Debian with dpkg-buildflag=
s hardening=3D+all, through build
flags or toolchain defaults, where the to=
olchain accepts them:

  -D_FORTIFY_SOURCE=3D3 (or 2)
  -fstack-protector-s=
trong
  -fstack-clash-protection
  -fcf-protection=3Dfull (x86) or -mbranch=
-protection=3Dstandard (arm64)
  -Wl,-z,relro -Wl,-z,now
  -Wl,-z,noexecsta=
ck

-Wl,-z,noexecstack is the default for compiler output, but gold, and
GN=
U ld as built by Debian and Ubuntu, make the stack executable when an
objec=
t has no =2Enote=2EGNU-stack section=2E

Of the distribution flags, -fexcep=
tions is left out because openvpn
creates no threads, -Wl,--as-needed becau=
se it changes which libraries
are linked rather than protecting the code, a=
nd -pie because the
plugins link with the same LDFLAGS: with gcc, -pie afte=
r -shared links
an executable=2E C++-only flags do not apply, and
-Wl,--no-=
copy-dt-needed-entries is already the GNU ld default=2E Of the
guide's othe=
r flags, -Wl,-z,nodlopen would stop the plugins from
loading, and -fno-stri=
ct-overflow, -fno-strict-aliasing,
-fno-delete-null-pointer-checks, -ftrivi=
al-auto-var-init,
-fzero-call-used-regs, -fzero-init-padding-bits and
-fstr=
ict-flex-arrays are not applied by distributions by default, so
they deserv=
e their own discussion=2E -fhardened (GCC 14) also enables
-ftrivial-auto-v=
ar-init=3Dzero and -pie=2E Warning flags stay with the
existing list in con=
figure=2Eac=2E

A flag is only used if a small test program with a stack bu=
ffer and
calls to fortified libc functions still compiles and links with -W=
error,
as in ACL_CHECK_ADD_COMPILE_FLAGS, and with nothing on stderr, so
no=
thing is added if the user's flags alone make it warn=2E The stderr
check a=
lso catches linker warnings, which -Werror does not turn into
errors; they =
matter because GNU ld and lld only warn about an unknown
-z option=2E The a=
ccepted flags go in front of CFLAGS and LDFLAGS,
so a choice made there, li=
ke -fno-stack-protector or -Wl,-z,lazy, takes
precedence=2E GCC 14 and late=
r combine repeated -fcf-protection options
instead, so -fcf-protection and =
-mbranch-protection are not added when
CC, CPPFLAGS or CFLAGS already set o=
ne=2E Of these two,
-fcf-protection=3Dfull is only tried when the compiler =
targets x86 and
-mbranch-protection=3Dstandard only for arm64, checked with=
 the
preprocessor in the test program, so -m32 or --target in CC or CFLAGS
=
count=2E On the FreeBSD 15 amd64 buildbot, the test program built with
-mbr=
anch-protection=3Dstandard, but make then failed on it=2E
--disable-hardeni=
ng turns all of this off=2E

_FORTIFY_SOURCE goes into CFLAGS rather than C=
PPFLAGS, as Fedora and
Arch do, because it needs optimization: a make-time =
CFLAGS=3D-O0 then
replaces it together with the -O flag=2E Level 3 needs GC=
C 12 or clang 9,
otherwise level 2 is used, and glibc 2=2E32 and older trea=
t 3 as 2=2E
Unlike the guide, this does not use -U_FORTIFY_SOURCE, so a lev=
el
chosen elsewhere is respected: the define is skipped when CPPFLAGS,
CFLA=
GS or the compiler set another level or -U_FORTIFY_SOURCE, when
building wi=
thout optimization, and for ASan builds, where FORTIFY can
hide an overflow=
 from ASan=2E

MinGW builds are not changed: there -fstack-protector and
_F=
ORTIFY_SOURCE can need libssp or a recent mingw-w64 runtime=2E The
CMake bu=
ild can follow in a separate patch=2E

Tested on x86_64 Linux only=2E On Ar=
ch (GCC 16, clang 23, glibc 2=2E44, bfd,
gold and lld): configure with 19 c=
ombinations of CC, CPPFLAGS, CFLAGS
and LDFLAGS (among them the Arch packag=
e flags, Debian-style flags, -O0,
-U_FORTIFY_SOURCE, -fcf-protection in CC,=
 CPPFLAGS and CFLAGS,
-Wl,-z,execstack and the ASan flags of the GitHub wor=
kflow), and "make
check" of --enable-werror builds with gcc, clang, and cla=
ng with
ASan/UBSan=2E In containers, gcc and clang builds with and without =
this
patch on Ubuntu 22=2E04 and 24=2E04, Debian 11 and 12, AlmaLinux 9 and=

Alpine 3=2E22 (GCC 10 to 14, clang 11 to 22, musl): no new warnings and
th=
e same test results (t_net fails either way, the containers have no ip
tool=
)=2E Debian 11 gcc and Alpine clang were built without
--enable-werror, whi=
ch fails there on master too=2E The two architecture
checks were tried with=
 clang -fsyntax-only for x86_64 and i386 FreeBSD,
aarch64 FreeBSD and Linux=
, and arm64 macOS: each target only accepts its
own flag=2E Not tested: the=
 BSDs themselves, macOS, Solaris and other
architectures=2E

Assisted-by: C=
laude Code:claude-opus-5-5
Change-Id: I8fe2cbeadde3bad2185c4cee824ed2fe307e=
29e2
Signed-off-by: Aravind O R <aravindor@gmail=2Ecom>
Acked-by: Frank Lic=
htenheld <frank@lichtenheld=2Ecom>
Gerrit URL: https://gerrit=2Eopenvpn=2En=
et/c/openvpn/+/2213
Message-Id: <20261204142849=2E11091-1-gert@greenie=2Emu=
c=2Ede>
URL: https://www=2Email-archive=2Ecom/openvpn-devel@lists=2Esourcef=
orge=2Enet/msg42462=2Ehtml
Signed-off-by: Gert Doering <gert@greenie=2Emuc=
=2Ede>
---
M Changes=2Emd
M configure=2Eac
2 files changed, 131 insertions(=
+), 0 deletions(-)


  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn =
refs/changes/13/2213/7

diff --git a/Changes=2Emd b/Changes=2Emd
index 8d10=
d1e=2E=2Ea2f2a69 100644
--- a/Changes=2Emd
+++ b/Changes=2Emd
@@ -66,6 +66,=
14 @@
 - Support for Mbed TLS 3 is dropped=2E If you build OpenVPN with the=
 Mbed TLS crypto
   backend, you need to upgrade to Mbed TLS 4=2E
 
+- conf=
igure now adds compiler and linker hardening flags that the toolchain
+  ac=
cepts without warnings: `-D_FORTIFY_SOURCE=3D3` (or 2),
+  `-fstack-protect=
or-strong`, `-fstack-clash-protection`,
+  `-fcf-protection=3Dfull` (x86) o=
r `-mbranch-protection=3Dstandard` (arm64), and
+  `-Wl,-z,relro -Wl,-z,now=
 -Wl,-z,noexecstack`=2E Flags given in `CFLAGS` or
+  `LDFLAGS`, and a `_FO=
RTIFY_SOURCE` level in `CPPFLAGS`, take precedence=2E
+  MinGW builds are n=
ot changed=2E Use `--disable-hardening` to turn this off=2E
+
 # Overview o=
f changes in 2=2E7
 
 ## New features
diff --git a/configure=2Eac b/configu=
re=2Eac
index ef05253=2E=2E2a9efc3 100644
--- a/configure=2Eac
+++ b/config=
ure=2Eac
@@ -214,6 +214,13 @@
 )
 
 AC_ARG_ENABLE(
+	[hardening],
+	[AS_HEL=
P_STRING([--disable-hardening], [do not add compiler and linker hardening f=
lags like -D_FORTIFY_SOURCE, -fstack-protector-strong and -Wl,-z,now @<:@de=
fault=3Dyes@:>@])],
+	,
+	[enable_hardening=3D"yes"]
+)
+
+AC_ARG_ENABLE(
 =
	[selinux],
 	[AS_HELP_STRING([--enable-selinux], [enable SELinux support @=
<:@default=3Dno@:>@])],
 	,
@@ -1270,6 +1277,122 @@
    [CFLAGS=3D"`echo $C=
FLAGS | $SED -e 's/-O[a-z0-9]*//g'`"]
 fi
 
+# Hardening flags: the run-tim=
e protections from the OpenSSF "Compiler
+# Options Hardening Guide for C a=
nd C++" that Fedora and Arch apply to
+# all their packages, and Debian wit=
h dpkg-buildflags hardening=3D+all,
+# through build flags or toolchain def=
aults=2E Left out of those are
+# -fexceptions, because openvpn creates no =
threads, -Wl,--as-needed,
+# because it changes which libraries are linked =
rather than protecting
+# the code, and -pie, because it must only reach th=
e executable while
+# the plugins link with the same LDFLAGS=2E -Wl,-z,noex=
ecstack is the
+# default for compiler output, but GNU ld and gold can make=
 the stack
+# executable when an object has no =2Enote=2EGNU-stack section,=
 so it is set
+# explicitly=2E
+#
+# A flag is only used if a small program=
 with a stack buffer and calls to
+# fortified libc functions still compile=
s and links with -Werror, as in
+# ACL_CHECK_ADD_COMPILE_FLAGS, and without=
 any output on stderr: with
+# ac_c_werror_flag set (as AC_LANG_WERROR does=
, but only for this test),
+# AC_LINK_IFELSE fails on such output=2E That c=
atches linker warnings, which
+# -Werror does not turn into errors (GNU ld =
and lld only warn about an
+# unknown -z option)=2E If the user's flags alo=
ne make the program warn,
+# nothing is added=2E The accepted flags go in f=
ront of CFLAGS and LDFLAGS,
+# so a choice made there by the user (e=2Eg=2E=
 -fno-stack-protector or
+# -Wl,-z,lazy) takes precedence=2E
+AC_DEFUN([ACL=
_CHECK_ADD_HARDENING_FLAG], [
+    AC_MSG_CHECKING([whether to add $2])
+  =
  old_hardening_flags=3D"$hardening_$1"
+    hardening_$1=3D"${hardening_$1=
:+$hardening_$1 }$2"
+    old_cflags=3D"$CFLAGS"
+    old_ldflags=3D"$LDFLA=
GS"
+    old_werror_flag=3D"$ac_c_werror_flag"
+    CFLAGS=3D"-Werror $hard=
ening_cflags $CFLAGS"
+    LDFLAGS=3D"$hardening_ldflags $LDFLAGS"
+    ac_=
c_werror_flag=3D"yes"
+    AC_LINK_IFELSE([AC_LANG_SOURCE([[$3
+#include <s=
tdio=2Eh>
+#include <string=2Eh>
+int main(int argc, char **argv)
+{
+    c=
har buf[16];
+    snprintf(buf, sizeof(buf), "%s", argv[0]);
+    memcpy(bu=
f, argv[0], (size_t)argc);
+    return buf[0];
+}]])], [hardening_ok=3D"yes=
"], [hardening_ok=3D"no"; hardening_$1=3D"$old_hardening_flags"])
+    AC_M=
SG_RESULT([$hardening_ok])
+    CFLAGS=3D"$old_cflags"
+    LDFLAGS=3D"$old=
_ldflags"
+    ac_c_werror_flag=3D"$old_werror_flag"]
+)
+
+# MinGW is left=
 alone: there -fstack-protector and _FORTIFY_SOURCE can
+# need libssp or a=
 recent mingw-w64 runtime=2E
+if test "${enable_hardening}" =3D "yes" -a "$=
{WIN32}" !=3D "yes"; then
+	hardening_cflags=3D""
+	hardening_ldflags=3D""
=
+	# Level 3 needs GCC 12 or clang 9 (glibc 2=2E33 and later warn
+	# otherw=
ise), so fall back to 2=2E Older glibc treats 3 as 2=2E Not added
+	# witho=
ut optimization (glibc warns), when CPPFLAGS, CFLAGS or the
+	# compiler al=
ready set another level or -U_FORTIFY_SOURCE, or for ASan
+	# builds, where=
 FORTIFY can hide an overflow from ASan (with clang, the
+	# fortified func=
tion aborts before ASan reports it)=2E
+	for fortify_level in 3 2; do
+		AC=
L_CHECK_ADD_HARDENING_FLAG([cflags], [-D_FORTIFY_SOURCE=3D$fortify_level], =
[
+#if !defined(_FORTIFY_SOURCE) || _FORTIFY_SOURCE !=3D $fortify_level
+#e=
rror "_FORTIFY_SOURCE is set elsewhere"
+#endif
+#if defined(__SANITIZE_ADD=
RESS__)
+#error "ASan build"
+#elif defined(__has_feature)
+#if __has_featu=
re(address_sanitizer)
+#error "ASan build"
+#endif
+#endif
+		])
+		test "$=
{hardening_ok}" =3D "yes" && break
+	done
+	ACL_CHECK_ADD_HARDENING_FLAG([c=
flags], [-fstack-protector-strong])
+	ACL_CHECK_ADD_HARDENING_FLAG([cflags]=
, [-fstack-clash-protection])
+	# GCC 14 and later combine repeated -fcf-pr=
otection options instead of
+	# using the last one, so a value set by the u=
ser would not take
+	# precedence over ours=2E Leave the option to the user=
 then, and treat
+	# -mbranch-protection the same way=2E Each of the two is=
 only tried for
+	# the architecture it is meant for, x86 and arm64, as dis=
tributions do=2E
+	# The check uses the compiler's own target, so -m32 or -=
-target in CC
+	# or CFLAGS count=2E
+	case "${CC} ${CPPFLAGS} ${CFLAGS}" i=
n
+		*-fcf-protection*)
+			AC_MSG_CHECKING([whether to add -fcf-protection=
=3Dfull])
+			AC_MSG_RESULT([no, set by the user])
+			;;
+		*)
+			ACL_CHE=
CK_ADD_HARDENING_FLAG([cflags], [-fcf-protection=3Dfull], [
+#if !defined(_=
_x86_64__) && !defined(__i386__)
+#error "not x86"
+#endif
+			])
+			;;
+	=
esac
+	case "${CC} ${CPPFLAGS} ${CFLAGS}" in
+		*-mbranch-protection*)
+			=
AC_MSG_CHECKING([whether to add -mbranch-protection=3Dstandard])
+			AC_MSG=
_RESULT([no, set by the user])
+			;;
+		*)
+			ACL_CHECK_ADD_HARDENING_FLA=
G([cflags], [-mbranch-protection=3Dstandard], [
+#if !defined(__aarch64__)
=
+#error "not arm64"
+#endif
+			])
+			;;
+	esac
+	ACL_CHECK_ADD_HARDENING_=
FLAG([ldflags], [-Wl,-z,relro])
+	ACL_CHECK_ADD_HARDENING_FLAG([ldflags], [=
-Wl,-z,now])
+	ACL_CHECK_ADD_HARDENING_FLAG([ldflags], [-Wl,-z,noexecstack]=
)
+	CFLAGS=3D"${hardening_cflags} ${CFLAGS}"
+	LDFLAGS=3D"${hardening_ldfla=
gs} ${LDFLAGS}"
+fi
+
 if test "${enable_pedantic}" =3D "yes"; then
 	CFLAG=
S=3D"${CFLAGS} -pedantic"
 	AC_DEFINE([PEDANTIC], [1], [Enable pedantic mod=
e])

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
7
Gerrit-Owner: Aravind O R <aravindor@gmail=2Ecom>
Gerrit-Reviewer: Arne S=
chwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Frank Lichtenheld <fra=
nk@lichtenheld=2Ecom>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourc=
eforge=2Enet>

--NBBD+v1ngRQ=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>uploaded patch set #7</strong> to the change originally created by Arav=
ind O R=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2213=
?usp=3Demail">View Change</a></p><p>The following approvals got outdated an=
d were removed:
Build-Request+1 by Frank Lichtenheld, Code-Review+2 by Fran=
k Lichtenheld</p><pre class=3D"blocks" style=3D"font-family: monospace,mono=
space; white-space: pre-wrap;">configure: add compiler and linker hardening=
 flags<br><br>The MSVC build already uses /sdl, /guard:cf and, for x86/x64 =
Release<br>builds, /CETCOMPAT=2E A =2E/configure build only gets what the c=
ompiler<br>enables by default or what is passed in CFLAGS and LDFLAGS=2E<br=
>Distribution packages get hardening flags from their build tools, but<br>s=
elf-built binaries and embedded builds often do not=2E Compiler defaults<br=
>differ too: on Ubuntu 24=2E04 a build with gcc gets a stack protector and<=
br>BIND_NOW, the same build with clang gets neither=2E<br><br>Add the run-t=
ime protections from the OpenSSF &quot;Compiler Options<br>Hardening Guide =
for C and C++&quot; that Fedora and Arch apply to all their<br>packages, an=
d Debian with dpkg-buildflags hardening=3D+all, through build<br>flags or t=
oolchain defaults, where the toolchain accepts them:<br><br>  -D_FORTIFY_SO=
URCE=3D3 (or 2)<br>  -fstack-protector-strong<br>  -fstack-clash-protection=
<br>  -fcf-protection=3Dfull (x86) or -mbranch-protection=3Dstandard (arm64=
)<br>  -Wl,-z,relro -Wl,-z,now<br>  -Wl,-z,noexecstack<br><br>-Wl,-z,noexec=
stack is the default for compiler output, but gold, and<br>GNU ld as built =
by Debian and Ubuntu, make the stack executable when an<br>object has no =
=2Enote=2EGNU-stack section=2E<br><br>Of the distribution flags, -fexceptio=
ns is left out because openvpn<br>creates no threads, -Wl,--as-needed becau=
se it changes which libraries<br>are linked rather than protecting the code=
, and -pie because the<br>plugins link with the same LDFLAGS: with gcc, -pi=
e after -shared links<br>an executable=2E C++-only flags do not apply, and<=
br>-Wl,--no-copy-dt-needed-entries is already the GNU ld default=2E Of the<=
br>guide&#39;s other flags, -Wl,-z,nodlopen would stop the plugins from<br>=
loading, and -fno-strict-overflow, -fno-strict-aliasing,<br>-fno-delete-nul=
l-pointer-checks, -ftrivial-auto-var-init,<br>-fzero-call-used-regs, -fzero=
-init-padding-bits and<br>-fstrict-flex-arrays are not applied by distribut=
ions by default, so<br>they deserve their own discussion=2E -fhardened (GCC=
 14) also enables<br>-ftrivial-auto-var-init=3Dzero and -pie=2E Warning fla=
gs stay with the<br>existing list in configure=2Eac=2E<br><br>A flag is onl=
y used if a small test program with a stack buffer and<br>calls to fortifie=
d libc functions still compiles and links with -Werror,<br>as in ACL_CHECK_=
ADD_COMPILE_FLAGS, and with nothing on stderr, so<br>nothing is added if th=
e user&#39;s flags alone make it warn=2E The stderr<br>check also catches l=
inker warnings, which -Werror does not turn into<br>errors; they matter bec=
ause GNU ld and lld only warn about an unknown<br>-z option=2E The accepted=
 flags go in front of CFLAGS and LDFLAGS,<br>so a choice made there, like -=
fno-stack-protector or -Wl,-z,lazy, takes<br>precedence=2E GCC 14 and later=
 combine repeated -fcf-protection options<br>instead, so -fcf-protection an=
d -mbranch-protection are not added when<br>CC, CPPFLAGS or CFLAGS already =
set one=2E Of these two,<br>-fcf-protection=3Dfull is only tried when the c=
ompiler targets x86 and<br>-mbranch-protection=3Dstandard only for arm64, c=
hecked with the<br>preprocessor in the test program, so -m32 or --target in=
 CC or CFLAGS<br>count=2E On the FreeBSD 15 amd64 buildbot, the test progra=
m built with<br>-mbranch-protection=3Dstandard, but make then failed on it=
=2E<br>--disable-hardening turns all of this off=2E<br><br>_FORTIFY_SOURCE =
goes into CFLAGS rather than CPPFLAGS, as Fedora and<br>Arch do, because it=
 needs optimization: a make-time CFLAGS=3D-O0 then<br>replaces it together =
with the -O flag=2E Level 3 needs GCC 12 or clang 9,<br>otherwise level 2 i=
s used, and glibc 2=2E32 and older treat 3 as 2=2E<br>Unlike the guide, thi=
s does not use -U_FORTIFY_SOURCE, so a level<br>chosen elsewhere is respect=
ed: the define is skipped when CPPFLAGS,<br>CFLAGS or the compiler set anot=
her level or -U_FORTIFY_SOURCE, when<br>building without optimization, and =
for ASan builds, where FORTIFY can<br>hide an overflow from ASan=2E<br><br>=
MinGW builds are not changed: there -fstack-protector and<br>_FORTIFY_SOURC=
E can need libssp or a recent mingw-w64 runtime=2E The<br>CMake build can f=
ollow in a separate patch=2E<br><br>Tested on x86_64 Linux only=2E On Arch =
(GCC 16, clang 23, glibc 2=2E44, bfd,<br>gold and lld): configure with 19 c=
ombinations of CC, CPPFLAGS, CFLAGS<br>and LDFLAGS (among them the Arch pac=
kage flags, Debian-style flags, -O0,<br>-U_FORTIFY_SOURCE, -fcf-protection =
in CC, CPPFLAGS and CFLAGS,<br>-Wl,-z,execstack and the ASan flags of the G=
itHub workflow), and &quot;make<br>check&quot; of --enable-werror builds wi=
th gcc, clang, and clang with<br>ASan/UBSan=2E In containers, gcc and clang=
 builds with and without this<br>patch on Ubuntu 22=2E04 and 24=2E04, Debia=
n 11 and 12, AlmaLinux 9 and<br>Alpine 3=2E22 (GCC 10 to 14, clang 11 to 22=
, musl): no new warnings and<br>the same test results (t_net fails either w=
ay, the containers have no ip<br>tool)=2E Debian 11 gcc and Alpine clang we=
re built without<br>--enable-werror, which fails there on master too=2E The=
 two architecture<br>checks were tried with clang -fsyntax-only for x86_64 =
and i386 FreeBSD,<br>aarch64 FreeBSD and Linux, and arm64 macOS: each targe=
t only accepts its<br>own flag=2E Not tested: the BSDs themselves, macOS, S=
olaris and other<br>architectures=2E<br><br>Assisted-by: Claude Code:claude=
-opus-5-5<br>Change-Id: I8fe2cbeadde3bad2185c4cee824ed2fe307e29e2<br>Signed=
-off-by: Aravind O R &lt;aravindor@gmail=2Ecom&gt;<br>Acked-by: Frank Licht=
enheld &lt;frank@lichtenheld=2Ecom&gt;<br>Gerrit URL: https://gerrit=2Eopen=
vpn=2Enet/c/openvpn/+/2213<br>Message-Id: &lt;20261204142849=2E11091-1-gert=
@greenie=2Emuc=2Ede&gt;<br>URL: https://www=2Email-archive=2Ecom/openvpn-de=
vel@lists=2Esourceforge=2Enet/msg42462=2Ehtml<br>Signed-off-by: Gert Doerin=
g &lt;gert@greenie=2Emuc=2Ede&gt;<br>---<br>M Changes=2Emd<br>M configure=
=2Eac<br>2 files changed, 131 insertions(+), 0 deletions(-)<br><br></pre><p=
re class=3D"blocks" style=3D"font-family: monospace,monospace; white-space:=
 pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/change=
s/13/2213/7</pre><pre style=3D"font-family: monospace,monospace; white-spac=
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
<div style=3D"display:none"> Gerrit-PatchSet: 7 </div>=

<div style=3D"display:none"> Gerrit-Owner: Aravind O R &lt;aravindor@gmail=
=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwab=
e &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Ge=
rrit-Reviewer: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<di=
v style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=
=2Esourceforge=2Enet&gt; </div>

</body></html>
--NBBD+v1ngRQ=--


--===============2027148998735892712==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============2027148998735892712==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============2027148998735892712==--

