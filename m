Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A409606A334
	for <openvpn-devel@archiver.kernel.org>; Sun,  6 Dec 2026 13:16:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=GGTsY71Q;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=jLMFn/UH;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=ixaGm6Av;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=XzlhplfF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=A0BzZjMi8tXrv7gmpS4ZdJ/zos0rXH23qIZEGh04QRA=; b=GGTsY71QLor/dhJrn0WWCDwXvj
	ptwdk/jZHImQ83t/PMiVygLKCX/dYxc4raEQmUlpy0iVaXXTD1oS197mZpMckrznZ7xSeWyv0DAtZ
	+nhJBRgNHXyQ3DlMF1Qn7QbElUT4dF+TBh0qhqV9bjBsXFpK7Rbghamp+ngYq5I+sdCk=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xaC6W-000000004J3-1PuD;
	Sun, 06 Dec 2026 13:16:36 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xaC6U-000000004Io-2iy2
 for openvpn-devel@lists.sourceforge.net;
 Sun, 06 Dec 2026 13:16:34 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=m1ZzsKTatCOZliyBYwm9gaYruA5SR1wo8z0NIUaoAr0=; b=jLMFn/UH0cZwms+N44dbMyS9FX
 qIgRlIopqM+CCDYM7i2NhUCAJmIsgsHFrnJB8UkpP0rZlTEbUt7fSdDYMjuor0AgpSa48x67LAS7a
 6wx/6AsgYfCRJkVyRf8kK5WPulf0fWkXIvRg9kCRMjJg5Gc+W6w8uy0H9Uuen1RcERGo=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=m1ZzsKTatCOZliyBYwm9gaYruA5SR1wo8z0NIUaoAr0=; b=ixaGm6AvWdAYKQCVgxeD+GAZFq
 7xOoI+0ZKa/PCAVb+7izYYAJP3rJp00ua61rp3Q8px0a+ceYIDwsmnfQMCGc+lQftP+XfEyfz8E+s
 tXH/DZfCecyVkZC+jIxqjQmk4rxOfZjQUiUeJENLy6YNUYesSqmX1hTqu396e+sRVrZM=;
Received: from mail-wm1-f50.google.com ([209.85.128.50])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xaC6S-000000003MH-0wp3 for openvpn-devel@lists.sourceforge.net;
 Sun, 06 Dec 2026 13:16:34 +0000
Received: by mail-wm1-f50.google.com with SMTP id
 5b1f17b1804b1-4bb6057b333so11535535e9.3
 for <openvpn-devel@lists.sourceforge.net>;
 Sun, 06 Dec 2026 05:16:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796562986; x=1797167786; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=m1ZzsKTatCOZliyBYwm9gaYruA5SR1wo8z0NIUaoAr0=;
 b=XzlhplfFftEUPMqIxrtmLABgsMZDbRQ1cVBmLayNlm2iAKeEv3cLyFBbXfRiaSNqO1
 vTsXmklKpnSTmaLQwNOVYbNplhotGlucW6wXWxcpVF3pMLOLQA8vJnj7rUavJrlJfC+A
 j/rFnT1U+qaXGB3eJDG0C7NOlsejW7ExXLXoPlXO7TSgwzKbOoFe6x5Pfv6iKb9N2TBU
 SDi4pDvDEviwgUWHQ1dFjjS+gXgQCCKxOwGzsgzUeAgW2fFLgygWx0akt49LA06/5ItB
 tnnish2dZmQHZEPRziUtMT88mSU52jqagSIRyQpw3O+33SWkNGxLMAQtEPLYX0apxHAY
 Cs8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796562986; x=1797167786;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=m1ZzsKTatCOZliyBYwm9gaYruA5SR1wo8z0NIUaoAr0=;
 b=sITBtidJgKQBcf/OtweJCPaZTi4cntBd0PxQhhzNw1If+GxLJIDd3BAfnwBmDx2ebb
 ghmYwvITv3le/qix6Z5lU+z7fSOdvzvas8YTqE4e7I3UmxoBmqhWYi05B2Xquftasf3F
 4LNTfPCcFXaBjwasB6wG2doAKQTZgYNOVK3MSoFtQkRSJD+8J+rvH8bKJk91tlYSnQl3
 Rv30K5CyTiUvTXSbRq+F+hrMLMoZoAiIjyPuMf+ZmXOYkxlubx1r0/JBJityu3Kr0EI/
 WxlW7EABCYG+WvnzGTq+tUBh2hDMgW9YQD0er/4ngBY77MGv90W+wIyOhgIE5IyJdhg2
 dDsQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHp3dPWt/E0lhC0U6nF0Ury1FF5CYTMzml/PZ7KNPcuwLjBo8fKKBdU/3Bn/g88yGXUQOHB1//0oVJX6YXA@lists.sourceforge.net
X-Gm-Message-State: APuU4Z9DPoB/2zuwlFZECZ1FE2opyCb1OZXbfrG+aY1V90xgvsSi0JKR
 WhO1UVEKpKwL8cSfMHpZvUbYuUqU+lADNkFbQqyq2giXc7V7MHoX64zvL434Q/Ov3TQCeN3l4x8
 ojyLhZWhO3aRsmFd4C8yebqBdmlGGym0ciSlT1OG0EKTQ/QyOVpenzKcwB/nyoYpyZs8P
X-Gm-Gg: AZFdTZfDmSHjMQKjhjUhyeQKqJTOmViijSe/Aj9GVrvqF1OLieKzD1j5dwvdfBMFBY5
 I/cnBCHQIREL49BxjLGi6Hz17aZLX6dW8G5wvyFje5j1bLzITe8DH4Rj57oBleA9ohIlTbTLuuL
 HwWgvZwWlNeBGKfxUDsuGqUfciQatTCk53q5+b1DCc8JmzNoEveexDTNVheBcUX5gTlO8BrdizM
 g0XT+P5NTi3CsykNFk8muNcyVi1OKIpjnLtI87PDdY/sR8X+cfs26YtIVwWhTfu+cH5hvcS2LmO
 D/XbOWzlBuTYQYoiqjTb+UPi8Wre7knvtHg5LRsgDt9UVYsyZragRBgAt0GDTJ+YB3zVurl5UVM
 sHXEGiVIO1oYAXumF/bi0yyJIi1PEkOF1QLh6b2j335oXr4NKCpfFPGkg2DZIpOTrg80e9T7wY4
 5U4PZEntmuAeFKO73P2pkTtFguiIQ/jTCTWr5GsaV7AZQmhUpWKmUuAbNMpxAWJhqzykSc2D2jO
 7LlRfRH78eh+xqNHRnxJikYnieC2+k24N97/D1U9KNuAGHJ1MatUlvITlyTjC2y0tQ1kdHWfXMM
 vnZdADm9DmCWJM3xAzNZBr3EM+nhyd/XW5FKBeSjIJIaRvB0yPy0ZRnHSI+ruWR8aQ8P1RpEGwp
 WLkWnev+MBWRqiP0Hws3IckK/r2NWJL7gyJoYD64J2vdrTNlyEwLHkOlYAC/etvbtqK7yKUdaqk
 FI5TJahaYbtATQUg==
X-Received: by 2002:a05:600c:45c3:b0:4a3:59c9:a744 with SMTP id
 5b1f17b1804b1-4bbeb876ff4mr144408655e9.7.1796562985387; 
 Sun, 06 Dec 2026 05:16:25 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe00a30absm304700735e9.10.2026.12.06.05.16.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 05:16:25 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sun, 6 Dec 2026 13:16:24 +0000
To: Aravind O R <aravindor@gmail.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: merged
X-Gerrit-PatchSet: 7
X-Gerrit-Change-Id: I8fe2cbeadde3bad2185c4cee824ed2fe307e29e2
X-Gerrit-Change-Number: 2213
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2213?usp=email>
X-Gerrit-Commit: fe4f98d85890237d448d2cc1e31ed10b01e57e7a
In-Reply-To: <gerrit.1794933726000.I8fe2cbeadde3bad2185c4cee824ed2fe307e29e2@gerrit.openvpn.net>
References: <gerrit.1794933726000.I8fe2cbeadde3bad2185c4cee824ed2fe307e29e2@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk0OTMzNzI2MDAwLkk4ZmUyY2JlYWRkZTNiYWQyMTg1YzRjZWU4MjRlZDJmZTMwN2UyOWUyQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <1d71b9c928bb46f0cfc851e5d6081b03e4adba03-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xaC6S-000000003MH-0wp3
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
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============3400634087326373571=="
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3400634087326373571==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="rNBzWi7duqs="; charset=UTF-8

--rNBzWi7duqs=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has submitted this change=2E ( https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2213?usp=3Demail )

Change subject: configure: add compiler and=
 linker hardening flags
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E

configure: add compiler and linker hardening flags

The MSVC bui=
ld already uses /sdl, /guard:cf and, for x86/x64 Release
builds, /CETCOMPAT=
=2E A =2E/configure build only gets what the compiler
enables by default or=
 what is passed in CFLAGS and LDFLAGS=2E
Distribution packages get hardenin=
g flags from their build tools, but
self-built binaries and embedded builds=
 often do not=2E Compiler defaults
differ too: on Ubuntu 24=2E04 a build wi=
th gcc gets a stack protector and
BIND_NOW, the same build with clang gets =
neither=2E

Add the run-time protections from the OpenSSF "Compiler Options=

Hardening Guide for C and C++" that Fedora and Arch apply to all their
pac=
kages, and Debian with dpkg-buildflags hardening=3D+all, through build
flag=
s or toolchain defaults, where the toolchain accepts them:

  -D_FORTIFY_SO=
URCE=3D3 (or 2)
  -fstack-protector-strong
  -fstack-clash-protection
  -fc=
f-protection=3Dfull (x86) or -mbranch-protection=3Dstandard (arm64)
  -Wl,-=
z,relro -Wl,-z,now
  -Wl,-z,noexecstack

-Wl,-z,noexecstack is the default =
for compiler output, but gold, and
GNU ld as built by Debian and Ubuntu, ma=
ke the stack executable when an
object has no =2Enote=2EGNU-stack section=
=2E

Of the distribution flags, -fexceptions is left out because openvpn
cr=
eates no threads, -Wl,--as-needed because it changes which libraries
are li=
nked rather than protecting the code, and -pie because the
plugins link wit=
h the same LDFLAGS: with gcc, -pie after -shared links
an executable=2E C++=
-only flags do not apply, and
-Wl,--no-copy-dt-needed-entries is already th=
e GNU ld default=2E Of the
guide's other flags, -Wl,-z,nodlopen would stop =
the plugins from
loading, and -fno-strict-overflow, -fno-strict-aliasing,
-=
fno-delete-null-pointer-checks, -ftrivial-auto-var-init,
-fzero-call-used-r=
egs, -fzero-init-padding-bits and
-fstrict-flex-arrays are not applied by d=
istributions by default, so
they deserve their own discussion=2E -fhardened=
 (GCC 14) also enables
-ftrivial-auto-var-init=3Dzero and -pie=2E Warning f=
lags stay with the
existing list in configure=2Eac=2E

A flag is only used =
if a small test program with a stack buffer and
calls to fortified libc fun=
ctions still compiles and links with -Werror,
as in ACL_CHECK_ADD_COMPILE_F=
LAGS, and with nothing on stderr, so
nothing is added if the user's flags a=
lone make it warn=2E The stderr
check also catches linker warnings, which -=
Werror does not turn into
errors; they matter because GNU ld and lld only w=
arn about an unknown
-z option=2E The accepted flags go in front of CFLAGS =
and LDFLAGS,
so a choice made there, like -fno-stack-protector or -Wl,-z,la=
zy, takes
precedence=2E GCC 14 and later combine repeated -fcf-protection o=
ptions
instead, so -fcf-protection and -mbranch-protection are not added wh=
en
CC, CPPFLAGS or CFLAGS already set one=2E Of these two,
-fcf-protection=
=3Dfull is only tried when the compiler targets x86 and
-mbranch-protection=
=3Dstandard only for arm64, checked with the
preprocessor in the test progr=
am, so -m32 or --target in CC or CFLAGS
count=2E On the FreeBSD 15 amd64 bu=
ildbot, the test program built with
-mbranch-protection=3Dstandard, but mak=
e then failed on it=2E
--disable-hardening turns all of this off=2E

_FORTI=
FY_SOURCE goes into CFLAGS rather than CPPFLAGS, as Fedora and
Arch do, bec=
ause it needs optimization: a make-time CFLAGS=3D-O0 then
replaces it toget=
her with the -O flag=2E Level 3 needs GCC 12 or clang 9,
otherwise level 2 =
is used, and glibc 2=2E32 and older treat 3 as 2=2E
Unlike the guide, this =
does not use -U_FORTIFY_SOURCE, so a level
chosen elsewhere is respected: t=
he define is skipped when CPPFLAGS,
CFLAGS or the compiler set another leve=
l or -U_FORTIFY_SOURCE, when
building without optimization, and for ASan bu=
ilds, where FORTIFY can
hide an overflow from ASan=2E

MinGW builds are not=
 changed: there -fstack-protector and
_FORTIFY_SOURCE can need libssp or a =
recent mingw-w64 runtime=2E The
CMake build can follow in a separate patch=
=2E

Tested on x86_64 Linux only=2E On Arch (GCC 16, clang 23, glibc 2=2E44=
, bfd,
gold and lld): configure with 19 combinations of CC, CPPFLAGS, CFLAG=
S
and LDFLAGS (among them the Arch package flags, Debian-style flags, -O0,
=
-U_FORTIFY_SOURCE, -fcf-protection in CC, CPPFLAGS and CFLAGS,
-Wl,-z,execs=
tack and the ASan flags of the GitHub workflow), and "make
check" of --enab=
le-werror builds with gcc, clang, and clang with
ASan/UBSan=2E In container=
s, gcc and clang builds with and without this
patch on Ubuntu 22=2E04 and 2=
4=2E04, Debian 11 and 12, AlmaLinux 9 and
Alpine 3=2E22 (GCC 10 to 14, clan=
g 11 to 22, musl): no new warnings and
the same test results (t_net fails e=
ither way, the containers have no ip
tool)=2E Debian 11 gcc and Alpine clan=
g were built without
--enable-werror, which fails there on master too=2E Th=
e two architecture
checks were tried with clang -fsyntax-only for x86_64 an=
d i386 FreeBSD,
aarch64 FreeBSD and Linux, and arm64 macOS: each target onl=
y accepts its
own flag=2E Not tested: the BSDs themselves, macOS, Solaris a=
nd other
architectures=2E

Assisted-by: Claude Code:claude-opus-5-5
Change-=
Id: I8fe2cbeadde3bad2185c4cee824ed2fe307e29e2
Signed-off-by: Aravind O R <a=
ravindor@gmail=2Ecom>
Acked-by: Frank Lichtenheld <frank@lichtenheld=2Ecom>=

Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2213
Message-Id: <2=
0261204142849=2E11091-1-gert@greenie=2Emuc=2Ede>
URL: https://www=2Email-ar=
chive=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/msg42462=2Ehtml
Signed-=
off-by: Gert Doering <gert@greenie=2Emuc=2Ede>
---
M Changes=2Emd
M configu=
re=2Eac
2 files changed, 131 insertions(+), 0 deletions(-)




diff --git a=
/Changes=2Emd b/Changes=2Emd
index 8d10d1e=2E=2Ea2f2a69 100644
--- a/Change=
s=2Emd
+++ b/Changes=2Emd
@@ -66,6 +66,14 @@
 - Support for Mbed TLS 3 is d=
ropped=2E If you build OpenVPN with the Mbed TLS crypto
   backend, you nee=
d to upgrade to Mbed TLS 4=2E
 
+- configure now adds compiler and linker h=
ardening flags that the toolchain
+  accepts without warnings: `-D_FORTIFY_=
SOURCE=3D3` (or 2),
+  `-fstack-protector-strong`, `-fstack-clash-protectio=
n`,
+  `-fcf-protection=3Dfull` (x86) or `-mbranch-protection=3Dstandard` (=
arm64), and
+  `-Wl,-z,relro -Wl,-z,now -Wl,-z,noexecstack`=2E Flags given =
in `CFLAGS` or
+  `LDFLAGS`, and a `_FORTIFY_SOURCE` level in `CPPFLAGS`, t=
ake precedence=2E
+  MinGW builds are not changed=2E Use `--disable-hardeni=
ng` to turn this off=2E
+
 # Overview of changes in 2=2E7
 
 ## New feature=
s
diff --git a/configure=2Eac b/configure=2Eac
index ef05253=2E=2E2a9efc3 1=
00644
--- a/configure=2Eac
+++ b/configure=2Eac
@@ -214,6 +214,13 @@
 )
 
 =
AC_ARG_ENABLE(
+	[hardening],
+	[AS_HELP_STRING([--disable-hardening], [do =
not add compiler and linker hardening flags like -D_FORTIFY_SOURCE, -fstack=
-protector-strong and -Wl,-z,now @<:@default=3Dyes@:>@])],
+	,
+	[enable_ha=
rdening=3D"yes"]
+)
+
+AC_ARG_ENABLE(
 	[selinux],
 	[AS_HELP_STRING([--ena=
ble-selinux], [enable SELinux support @<:@default=3Dno@:>@])],
 	,
@@ -1270=
,6 +1277,122 @@
    [CFLAGS=3D"`echo $CFLAGS | $SED -e 's/-O[a-z0-9]*//g'`"=
]
 fi
 
+# Hardening flags: the run-time protections from the OpenSSF "Comp=
iler
+# Options Hardening Guide for C and C++" that Fedora and Arch apply t=
o
+# all their packages, and Debian with dpkg-buildflags hardening=3D+all,
=
+# through build flags or toolchain defaults=2E Left out of those are
+# -f=
exceptions, because openvpn creates no threads, -Wl,--as-needed,
+# because=
 it changes which libraries are linked rather than protecting
+# the code, =
and -pie, because it must only reach the executable while
+# the plugins li=
nk with the same LDFLAGS=2E -Wl,-z,noexecstack is the
+# default for compil=
er output, but GNU ld and gold can make the stack
+# executable when an obj=
ect has no =2Enote=2EGNU-stack section, so it is set
+# explicitly=2E
+#
+#=
 A flag is only used if a small program with a stack buffer and calls to
+#=
 fortified libc functions still compiles and links with -Werror, as in
+# A=
CL_CHECK_ADD_COMPILE_FLAGS, and without any output on stderr: with
+# ac_c_=
werror_flag set (as AC_LANG_WERROR does, but only for this test),
+# AC_LIN=
K_IFELSE fails on such output=2E That catches linker warnings, which
+# -We=
rror does not turn into errors (GNU ld and lld only warn about an
+# unknow=
n -z option)=2E If the user's flags alone make the program warn,
+# nothing=
 is added=2E The accepted flags go in front of CFLAGS and LDFLAGS,
+# so a =
choice made there by the user (e=2Eg=2E -fno-stack-protector or
+# -Wl,-z,l=
azy) takes precedence=2E
+AC_DEFUN([ACL_CHECK_ADD_HARDENING_FLAG], [
+    A=
C_MSG_CHECKING([whether to add $2])
+    old_hardening_flags=3D"$hardening_=
$1"
+    hardening_$1=3D"${hardening_$1:+$hardening_$1 }$2"
+    old_cflags=
=3D"$CFLAGS"
+    old_ldflags=3D"$LDFLAGS"
+    old_werror_flag=3D"$ac_c_we=
rror_flag"
+    CFLAGS=3D"-Werror $hardening_cflags $CFLAGS"
+    LDFLAGS=
=3D"$hardening_ldflags $LDFLAGS"
+    ac_c_werror_flag=3D"yes"
+    AC_LINK=
_IFELSE([AC_LANG_SOURCE([[$3
+#include <stdio=2Eh>
+#include <string=2Eh>
+=
int main(int argc, char **argv)
+{
+    char buf[16];
+    snprintf(buf, si=
zeof(buf), "%s", argv[0]);
+    memcpy(buf, argv[0], (size_t)argc);
+    re=
turn buf[0];
+}]])], [hardening_ok=3D"yes"], [hardening_ok=3D"no"; hardenin=
g_$1=3D"$old_hardening_flags"])
+    AC_MSG_RESULT([$hardening_ok])
+    CF=
LAGS=3D"$old_cflags"
+    LDFLAGS=3D"$old_ldflags"
+    ac_c_werror_flag=3D=
"$old_werror_flag"]
+)
+
+# MinGW is left alone: there -fstack-protector an=
d _FORTIFY_SOURCE can
+# need libssp or a recent mingw-w64 runtime=2E
+if t=
est "${enable_hardening}" =3D "yes" -a "${WIN32}" !=3D "yes"; then
+	harden=
ing_cflags=3D""
+	hardening_ldflags=3D""
+	# Level 3 needs GCC 12 or clang =
9 (glibc 2=2E33 and later warn
+	# otherwise), so fall back to 2=2E Older g=
libc treats 3 as 2=2E Not added
+	# without optimization (glibc warns), whe=
n CPPFLAGS, CFLAGS or the
+	# compiler already set another level or -U_FORT=
IFY_SOURCE, or for ASan
+	# builds, where FORTIFY can hide an overflow from=
 ASan (with clang, the
+	# fortified function aborts before ASan reports it=
)=2E
+	for fortify_level in 3 2; do
+		ACL_CHECK_ADD_HARDENING_FLAG([cflags=
], [-D_FORTIFY_SOURCE=3D$fortify_level], [
+#if !defined(_FORTIFY_SOURCE) |=
| _FORTIFY_SOURCE !=3D $fortify_level
+#error "_FORTIFY_SOURCE is set elsew=
here"
+#endif
+#if defined(__SANITIZE_ADDRESS__)
+#error "ASan build"
+#eli=
f defined(__has_feature)
+#if __has_feature(address_sanitizer)
+#error "ASa=
n build"
+#endif
+#endif
+		])
+		test "${hardening_ok}" =3D "yes" && break=

+	done
+	ACL_CHECK_ADD_HARDENING_FLAG([cflags], [-fstack-protector-strong]=
)
+	ACL_CHECK_ADD_HARDENING_FLAG([cflags], [-fstack-clash-protection])
+	# =
GCC 14 and later combine repeated -fcf-protection options instead of
+	# us=
ing the last one, so a value set by the user would not take
+	# precedence =
over ours=2E Leave the option to the user then, and treat
+	# -mbranch-prot=
ection the same way=2E Each of the two is only tried for
+	# the architectu=
re it is meant for, x86 and arm64, as distributions do=2E
+	# The check use=
s the compiler's own target, so -m32 or --target in CC
+	# or CFLAGS count=
=2E
+	case "${CC} ${CPPFLAGS} ${CFLAGS}" in
+		*-fcf-protection*)
+			AC_MS=
G_CHECKING([whether to add -fcf-protection=3Dfull])
+			AC_MSG_RESULT([no, =
set by the user])
+			;;
+		*)
+			ACL_CHECK_ADD_HARDENING_FLAG([cflags], [=
-fcf-protection=3Dfull], [
+#if !defined(__x86_64__) && !defined(__i386__)
=
+#error "not x86"
+#endif
+			])
+			;;
+	esac
+	case "${CC} ${CPPFLAGS} ${=
CFLAGS}" in
+		*-mbranch-protection*)
+			AC_MSG_CHECKING([whether to add -=
mbranch-protection=3Dstandard])
+			AC_MSG_RESULT([no, set by the user])
+	=
		;;
+		*)
+			ACL_CHECK_ADD_HARDENING_FLAG([cflags], [-mbranch-protection=
=3Dstandard], [
+#if !defined(__aarch64__)
+#error "not arm64"
+#endif
+			=
])
+			;;
+	esac
+	ACL_CHECK_ADD_HARDENING_FLAG([ldflags], [-Wl,-z,relro])
=
+	ACL_CHECK_ADD_HARDENING_FLAG([ldflags], [-Wl,-z,now])
+	ACL_CHECK_ADD_HAR=
DENING_FLAG([ldflags], [-Wl,-z,noexecstack])
+	CFLAGS=3D"${hardening_cflags=
} ${CFLAGS}"
+	LDFLAGS=3D"${hardening_ldflags} ${LDFLAGS}"
+fi
+
 if test "=
${enable_pedantic}" =3D "yes"; then
 	CFLAGS=3D"${CFLAGS} -pedantic"
 	AC_D=
EFINE([PEDANTIC], [1], [Enable pedantic mode])

-- 
To view, visit https://=
gerrit=2Eopenvpn=2Enet/c/openvpn/+/2213?usp=3Demail
To unsubscribe, or for =
help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?us=
p=3Demail

Gerrit-MessageType: merged
Gerrit-Project: openvpn
Gerrit-Branch=
: master
Gerrit-Change-Id: I8fe2cbeadde3bad2185c4cee824ed2fe307e29e2
Gerrit=
-Change-Number: 2213
Gerrit-PatchSet: 7
Gerrit-Owner: Aravind O R <aravindo=
r@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
G=
errit-Reviewer: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-CC: open=
vpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>

--rNBzWi7duqs=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>submitted</strong> this change=2E</p><p><a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2213?usp=3Demail">View Change</a></p><div style=3D"w=
hite-space:pre-wrap"></div><pre class=3D"blocks" style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;">configure: add compiler and linker=
 hardening flags<br><br>The MSVC build already uses /sdl, /guard:cf and, fo=
r x86/x64 Release<br>builds, /CETCOMPAT=2E A =2E/configure build only gets =
what the compiler<br>enables by default or what is passed in CFLAGS and LDF=
LAGS=2E<br>Distribution packages get hardening flags from their build tools=
, but<br>self-built binaries and embedded builds often do not=2E Compiler d=
efaults<br>differ too: on Ubuntu 24=2E04 a build with gcc gets a stack prot=
ector and<br>BIND_NOW, the same build with clang gets neither=2E<br><br>Add=
 the run-time protections from the OpenSSF &quot;Compiler Options<br>Harden=
ing Guide for C and C++&quot; that Fedora and Arch apply to all their<br>pa=
ckages, and Debian with dpkg-buildflags hardening=3D+all, through build<br>=
flags or toolchain defaults, where the toolchain accepts them:<br><br>  -D_=
FORTIFY_SOURCE=3D3 (or 2)<br>  -fstack-protector-strong<br>  -fstack-clash-=
protection<br>  -fcf-protection=3Dfull (x86) or -mbranch-protection=3Dstand=
ard (arm64)<br>  -Wl,-z,relro -Wl,-z,now<br>  -Wl,-z,noexecstack<br><br>-Wl=
,-z,noexecstack is the default for compiler output, but gold, and<br>GNU ld=
 as built by Debian and Ubuntu, make the stack executable when an<br>object=
 has no =2Enote=2EGNU-stack section=2E<br><br>Of the distribution flags, -f=
exceptions is left out because openvpn<br>creates no threads, -Wl,--as-need=
ed because it changes which libraries<br>are linked rather than protecting =
the code, and -pie because the<br>plugins link with the same LDFLAGS: with =
gcc, -pie after -shared links<br>an executable=2E C++-only flags do not app=
ly, and<br>-Wl,--no-copy-dt-needed-entries is already the GNU ld default=2E=
 Of the<br>guide&#39;s other flags, -Wl,-z,nodlopen would stop the plugins =
from<br>loading, and -fno-strict-overflow, -fno-strict-aliasing,<br>-fno-de=
lete-null-pointer-checks, -ftrivial-auto-var-init,<br>-fzero-call-used-regs=
, -fzero-init-padding-bits and<br>-fstrict-flex-arrays are not applied by d=
istributions by default, so<br>they deserve their own discussion=2E -fharde=
ned (GCC 14) also enables<br>-ftrivial-auto-var-init=3Dzero and -pie=2E War=
ning flags stay with the<br>existing list in configure=2Eac=2E<br><br>A fla=
g is only used if a small test program with a stack buffer and<br>calls to =
fortified libc functions still compiles and links with -Werror,<br>as in AC=
L_CHECK_ADD_COMPILE_FLAGS, and with nothing on stderr, so<br>nothing is add=
ed if the user&#39;s flags alone make it warn=2E The stderr<br>check also c=
atches linker warnings, which -Werror does not turn into<br>errors; they ma=
tter because GNU ld and lld only warn about an unknown<br>-z option=2E The =
accepted flags go in front of CFLAGS and LDFLAGS,<br>so a choice made there=
, like -fno-stack-protector or -Wl,-z,lazy, takes<br>precedence=2E GCC 14 a=
nd later combine repeated -fcf-protection options<br>instead, so -fcf-prote=
ction and -mbranch-protection are not added when<br>CC, CPPFLAGS or CFLAGS =
already set one=2E Of these two,<br>-fcf-protection=3Dfull is only tried wh=
en the compiler targets x86 and<br>-mbranch-protection=3Dstandard only for =
arm64, checked with the<br>preprocessor in the test program, so -m32 or --t=
arget in CC or CFLAGS<br>count=2E On the FreeBSD 15 amd64 buildbot, the tes=
t program built with<br>-mbranch-protection=3Dstandard, but make then faile=
d on it=2E<br>--disable-hardening turns all of this off=2E<br><br>_FORTIFY_=
SOURCE goes into CFLAGS rather than CPPFLAGS, as Fedora and<br>Arch do, bec=
ause it needs optimization: a make-time CFLAGS=3D-O0 then<br>replaces it to=
gether with the -O flag=2E Level 3 needs GCC 12 or clang 9,<br>otherwise le=
vel 2 is used, and glibc 2=2E32 and older treat 3 as 2=2E<br>Unlike the gui=
de, this does not use -U_FORTIFY_SOURCE, so a level<br>chosen elsewhere is =
respected: the define is skipped when CPPFLAGS,<br>CFLAGS or the compiler s=
et another level or -U_FORTIFY_SOURCE, when<br>building without optimizatio=
n, and for ASan builds, where FORTIFY can<br>hide an overflow from ASan=2E<=
br><br>MinGW builds are not changed: there -fstack-protector and<br>_FORTIF=
Y_SOURCE can need libssp or a recent mingw-w64 runtime=2E The<br>CMake buil=
d can follow in a separate patch=2E<br><br>Tested on x86_64 Linux only=2E O=
n Arch (GCC 16, clang 23, glibc 2=2E44, bfd,<br>gold and lld): configure wi=
th 19 combinations of CC, CPPFLAGS, CFLAGS<br>and LDFLAGS (among them the A=
rch package flags, Debian-style flags, -O0,<br>-U_FORTIFY_SOURCE, -fcf-prot=
ection in CC, CPPFLAGS and CFLAGS,<br>-Wl,-z,execstack and the ASan flags o=
f the GitHub workflow), and &quot;make<br>check&quot; of --enable-werror bu=
ilds with gcc, clang, and clang with<br>ASan/UBSan=2E In containers, gcc an=
d clang builds with and without this<br>patch on Ubuntu 22=2E04 and 24=2E04=
, Debian 11 and 12, AlmaLinux 9 and<br>Alpine 3=2E22 (GCC 10 to 14, clang 1=
1 to 22, musl): no new warnings and<br>the same test results (t_net fails e=
ither way, the containers have no ip<br>tool)=2E Debian 11 gcc and Alpine c=
lang were built without<br>--enable-werror, which fails there on master too=
=2E The two architecture<br>checks were tried with clang -fsyntax-only for =
x86_64 and i386 FreeBSD,<br>aarch64 FreeBSD and Linux, and arm64 macOS: eac=
h target only accepts its<br>own flag=2E Not tested: the BSDs themselves, m=
acOS, Solaris and other<br>architectures=2E<br><br>Assisted-by: Claude Code=
:claude-opus-5-5<br>Change-Id: I8fe2cbeadde3bad2185c4cee824ed2fe307e29e2<br=
>Signed-off-by: Aravind O R &lt;aravindor@gmail=2Ecom&gt;<br>Acked-by: Fran=
k Lichtenheld &lt;frank@lichtenheld=2Ecom&gt;<br>Gerrit URL: https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2213<br>Message-Id: &lt;20261204142849=2E11091=
-1-gert@greenie=2Emuc=2Ede&gt;<br>URL: https://www=2Email-archive=2Ecom/ope=
nvpn-devel@lists=2Esourceforge=2Enet/msg42462=2Ehtml<br>Signed-off-by: Gert=
 Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>---<br>M Changes=2Emd<br>M conf=
igure=2Eac<br>2 files changed, 131 insertions(+), 0 deletions(-)<br><br></p=
re>
<pre style=3D"font-family: monospace,monospace; white-space: pre-wrap;"=
><span>diff --git a/Changes=2Emd b/Changes=2Emd</span><br><span>index 8d10d=
1e=2E=2Ea2f2a69 100644</span><br><span>--- a/Changes=2Emd</span><br><span>+=
++ b/Changes=2Emd</span><br><span>@@ -66,6 +66,14 @@</span><br><span> - Sup=
port for Mbed TLS 3 is dropped=2E If you build OpenVPN with the Mbed TLS cr=
ypto</span><br><span>   backend, you need to upgrade to Mbed TLS 4=2E</span=
><br><span> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+- confi=
gure now adds compiler and linker hardening flags that the toolchain</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+  accepts without warnings=
: `-D_FORTIFY_SOURCE=3D3` (or 2),</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+  `-fstack-protector-strong`, `-fstack-clash-protection`,</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+  `-fcf-protection=3Dfu=
ll` (x86) or `-mbranch-protection=3Dstandard` (arm64), and</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+  `-Wl,-z,relro -Wl,-z,now -Wl,-z,no=
execstack`=2E Flags given in `CFLAGS` or</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+  `LDFLAGS`, and a `_FORTIFY_SOURCE` level in `CPPFLAG=
S`, take precedence=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+  MinGW builds are not changed=2E Use `--disable-hardening` to turn this=
 off=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><=
span> # Overview of changes in 2=2E7</span><br><span> </span><br><span> ## =
New features</span><br><span>diff --git a/configure=2Eac b/configure=2Eac</=
span><br><span>index ef05253=2E=2E2a9efc3 100644</span><br><span>--- a/conf=
igure=2Eac</span><br><span>+++ b/configure=2Eac</span><br><span>@@ -214,6 +=
214,13 @@</span><br><span> )</span><br><span> </span><br><span> AC_ARG_ENAB=
LE(</span><br><span style=3D"color: hsl(120, 100%, 40%);">+	[hardening],</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+	[AS_HELP_STRING([--di=
sable-hardening], [do not add compiler and linker hardening flags like -D_F=
ORTIFY_SOURCE, -fstack-protector-strong and -Wl,-z,now @&lt;:@default=3Dyes=
@:&gt;@])],</span><br><span style=3D"color: hsl(120, 100%, 40%);">+	,</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+	[enable_hardening=3D&quo=
t;yes&quot;]</span><br><span style=3D"color: hsl(120, 100%, 40%);">+)</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+AC_ARG_ENABLE(</span><br><span> 	[selinux],<=
/span><br><span> 	[AS_HELP_STRING([--enable-selinux], [enable SELinux suppo=
rt @&lt;:@default=3Dno@:&gt;@])],</span><br><span> 	,</span><br><span>@@ -1=
270,6 +1277,122 @@</span><br><span>    [CFLAGS=3D&quot;`echo $CFLAGS | $SED=
 -e &#39;s/-O[a-z0-9]*//g&#39;`&quot;]</span><br><span> fi</span><br><span>=
 </span><br><span style=3D"color: hsl(120, 100%, 40%);">+# Hardening flags:=
 the run-time protections from the OpenSSF &quot;Compiler</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+# Options Hardening Guide for C and C=
++&quot; that Fedora and Arch apply to</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+# all their packages, and Debian with dpkg-buildflags ha=
rdening=3D+all,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+# th=
rough build flags or toolchain defaults=2E Left out of those are</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+# -fexceptions, because openvp=
n creates no threads, -Wl,--as-needed,</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+# because it changes which libraries are linked rather t=
han protecting</span><br><span style=3D"color: hsl(120, 100%, 40%);">+# the=
 code, and -pie, because it must only reach the executable while</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+# the plugins link with the sa=
me LDFLAGS=2E -Wl,-z,noexecstack is the</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+# default for compiler output, but GNU ld and gold can =
make the stack</span><br><span style=3D"color: hsl(120, 100%, 40%);">+# exe=
cutable when an object has no =2Enote=2EGNU-stack section, so it is set</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+# explicitly=2E</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+#</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+# A flag is only used if a small program with=
 a stack buffer and calls to</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+# fortified libc functions still compiles and links with -Werror, =
as in</span><br><span style=3D"color: hsl(120, 100%, 40%);">+# ACL_CHECK_AD=
D_COMPILE_FLAGS, and without any output on stderr: with</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+# ac_c_werror_flag set (as AC_LANG_WERR=
OR does, but only for this test),</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+# AC_LINK_IFELSE fails on such output=2E That catches linker =
warnings, which</span><br><span style=3D"color: hsl(120, 100%, 40%);">+# -W=
error does not turn into errors (GNU ld and lld only warn about an</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+# unknown -z option)=2E If t=
he user&#39;s flags alone make the program warn,</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+# nothing is added=2E The accepted flags go in=
 front of CFLAGS and LDFLAGS,</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+# so a choice made there by the user (e=2Eg=2E -fno-stack-protect=
or or</span><br><span style=3D"color: hsl(120, 100%, 40%);">+# -Wl,-z,lazy)=
 takes precedence=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+AC_DEFUN([ACL_CHECK_ADD_HARDENING_FLAG], [</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    AC_MSG_CHECKING([whether to add $2])</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    old_hardening_flags=3D&quo=
t;$hardening_$1&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    hardening_$1=3D&quot;${hardening_$1:+$hardening_$1 }$2&quot;</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    old_cflags=3D&quot;$CFLA=
GS&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    old_ldf=
lags=3D&quot;$LDFLAGS&quot;</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    old_werror_flag=3D&quot;$ac_c_werror_flag&quot;</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    CFLAGS=3D&quot;-Werror $hardeni=
ng_cflags $CFLAGS&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    LDFLAGS=3D&quot;$hardening_ldflags $LDFLAGS&quot;</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    ac_c_werror_flag=3D&quot;yes&quot=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    AC_LINK_IFELSE=
([AC_LANG_SOURCE([[$3</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+#include &lt;stdio=2Eh&gt;</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+#include &lt;string=2Eh&gt;</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+int main(int argc, char **argv)</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    char buf[16];</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    snprintf(buf, sizeof(buf), &quot;%s&quot;, argv[0]);</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    memcpy(buf, argv[0], (siz=
e_t)argc);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    retur=
n buf[0];</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}]])], [ha=
rdening_ok=3D&quot;yes&quot;], [hardening_ok=3D&quot;no&quot;; hardening_$1=
=3D&quot;$old_hardening_flags&quot;])</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    AC_MSG_RESULT([$hardening_ok])</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    CFLAGS=3D&quot;$old_cflags&quot;</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    LDFLAGS=3D&quot;$old=
_ldflags&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    a=
c_c_werror_flag=3D&quot;$old_werror_flag&quot;]</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+)</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+# MinGW i=
s left alone: there -fstack-protector and _FORTIFY_SOURCE can</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+# need libssp or a recent mingw-w=
64 runtime=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+if tes=
t &quot;${enable_hardening}&quot; =3D &quot;yes&quot; -a &quot;${WIN32}&quo=
t; !=3D &quot;yes&quot;; then</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+	hardening_cflags=3D&quot;&quot;</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+	hardening_ldflags=3D&quot;&quot;</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+	# Level 3 needs GCC 12 or clang 9 (gl=
ibc 2=2E33 and later warn</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+	# otherwise), so fall back to 2=2E Older glibc treats 3 as 2=2E Not =
added</span><br><span style=3D"color: hsl(120, 100%, 40%);">+	# without opt=
imization (glibc warns), when CPPFLAGS, CFLAGS or the</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+	# compiler already set another level or =
-U_FORTIFY_SOURCE, or for ASan</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+	# builds, where FORTIFY can hide an overflow from ASan (with cl=
ang, the</span><br><span style=3D"color: hsl(120, 100%, 40%);">+	# fortifie=
d function aborts before ASan reports it)=2E</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+	for fortify_level in 3 2; do</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+		ACL_CHECK_ADD_HARDENING_FLAG([cflags],=
 [-D_FORTIFY_SOURCE=3D$fortify_level], [</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+#if !defined(_FORTIFY_SOURCE) || _FORTIFY_SOURCE !=3D =
$fortify_level</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#erro=
r &quot;_FORTIFY_SOURCE is set elsewhere&quot;</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+#endif</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+#if defined(__SANITIZE_ADDRESS__)</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+#error &quot;ASan build&quot;</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+#elif defined(__has_feature)</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+#if __has_feature(address_sa=
nitizer)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#error &quo=
t;ASan build&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#=
endif</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#endif</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+		])</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+		test &quot;${hardening_ok}&quot; =3D &q=
uot;yes&quot; &amp;&amp; break</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+	done</span><br><span style=3D"color: hsl(120, 100%, 40%);">+	AC=
L_CHECK_ADD_HARDENING_FLAG([cflags], [-fstack-protector-strong])</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+	ACL_CHECK_ADD_HARDENING_FLAG(=
[cflags], [-fstack-clash-protection])</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+	# GCC 14 and later combine repeated -fcf-protection opti=
ons instead of</span><br><span style=3D"color: hsl(120, 100%, 40%);">+	# us=
ing the last one, so a value set by the user would not take</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+	# precedence over ours=2E Leave th=
e option to the user then, and treat</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+	# -mbranch-protection the same way=2E Each of the two is =
only tried for</span><br><span style=3D"color: hsl(120, 100%, 40%);">+	# th=
e architecture it is meant for, x86 and arm64, as distributions do=2E</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+	# The check uses the com=
piler&#39;s own target, so -m32 or --target in CC</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+	# or CFLAGS count=2E</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+	case &quot;${CC} ${CPPFLAGS} ${CFLAGS}&q=
uot; in</span><br><span style=3D"color: hsl(120, 100%, 40%);">+		*-fcf-prot=
ection*)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+			AC_MSG_C=
HECKING([whether to add -fcf-protection=3Dfull])</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+			AC_MSG_RESULT([no, set by the user])</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+			;;</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+		*)</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+			ACL_CHECK_ADD_HARDENING_FLAG([cflags], [-fcf-protect=
ion=3Dfull], [</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#if !=
defined(__x86_64__) &amp;&amp; !defined(__i386__)</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+#error &quot;not x86&quot;</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+			])</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+			;;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+	esa=
c</span><br><span style=3D"color: hsl(120, 100%, 40%);">+	case &quot;${CC} =
${CPPFLAGS} ${CFLAGS}&quot; in</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+		*-mbranch-protection*)</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+			AC_MSG_CHECKING([whether to add -mbranch-protection=3Dst=
andard])</span><br><span style=3D"color: hsl(120, 100%, 40%);">+			AC_MSG_R=
ESULT([no, set by the user])</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+			;;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+		*)<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+			ACL_CHECK_ADD_HAR=
DENING_FLAG([cflags], [-mbranch-protection=3Dstandard], [</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+#if !defined(__aarch64__)</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+#error &quot;not arm64&quot;</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+			])</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+			;;</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+	esac</span><br><span style=3D"color: hsl(120, 100%, 40%);">+	A=
CL_CHECK_ADD_HARDENING_FLAG([ldflags], [-Wl,-z,relro])</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+	ACL_CHECK_ADD_HARDENING_FLAG([ldflags],=
 [-Wl,-z,now])</span><br><span style=3D"color: hsl(120, 100%, 40%);">+	ACL_=
CHECK_ADD_HARDENING_FLAG([ldflags], [-Wl,-z,noexecstack])</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+	CFLAGS=3D&quot;${hardening_cflags} $=
{CFLAGS}&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+	LDFL=
AGS=3D&quot;${hardening_ldflags} ${LDFLAGS}&quot;</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+fi</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+</span><br><span> if test &quot;${enable_pedantic}&quot; =3D &=
quot;yes&quot;; then</span><br><span> 	CFLAGS=3D&quot;${CFLAGS} -pedantic&q=
uot;</span><br><span> 	AC_DEFINE([PEDANTIC], [1], [Enable pedantic mode])</=
span><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2213?usp=3Demail">change 2213</a>=2E To unsubscribe, or for hel=
p writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/set=
tings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://sch=
ema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http=
://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2213?usp=3Demail"/><meta itemprop=3D"name" con=
tent=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-Mes=
sageType: merged </div>
<div style=3D"display:none"> Gerrit-Project: openvp=
n </div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div sty=
le=3D"display:none"> Gerrit-Change-Id: I8fe2cbeadde3bad2185c4cee824ed2fe307=
e29e2 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2213 </div>=

<div style=3D"display:none"> Gerrit-PatchSet: 7 </div>
<div style=3D"displ=
ay:none"> Gerrit-Owner: Aravind O R &lt;aravindor@gmail=2Ecom&gt; </div>
<d=
iv style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@r=
fc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Frank=
 Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:n=
one"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&=
gt; </div>

</body></html>
--rNBzWi7duqs=--


--===============3400634087326373571==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============3400634087326373571==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============3400634087326373571==--

