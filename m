Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A360C606A31F
	for <openvpn-devel@archiver.kernel.org>; Sun,  6 Dec 2026 15:45:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=SA+H9lQ0;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=eFDN6wur;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=EJ297vjT;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=PNCzf8IY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=l9vMKHl88lrzR4/IsnS+OJt1VTunnC9s792Sl4sgxJw=; b=SA+H9lQ0zsTo2LsoHdgc9qQ2RO
	Vpk1dujcfywztHARntINvDuF4/EIiBZzBHetxB8wpVhTcIJ7s7XsNTNaYCRAu/s1QpQzGLbc+41VO
	pX+qaeKrZYEQoF7iXs09waiMfuqfo8HLa7JYf0SCEG4HxmsyF52L89cnsfeZEzpju7sE=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xaEQG-000000000RJ-0CV4;
	Sun, 06 Dec 2026 15:45:08 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xaEQE-000000000RB-0O1t
 for openvpn-devel@lists.sourceforge.net;
 Sun, 06 Dec 2026 15:45:06 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 To:Date:From:Sender:Cc:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=I4PPEc3Izvz+vslmaPTLTovcEOOdkeYDXVPV1efcnHY=; b=eFDN6wur6N9F1LP6r1H8ZMOJ/6
 OGON/7uJ3SJPt0jo/7C58/6btah1vYPQBZ1ejK+QNC3PHPl0Ae2IeAINCCptFrM2AsK9HCx0TB0O/
 /hI8nkw3y+Qw7geIjnFJxE8fibtEQ+AgeGZ4MlLIRl9mlNlE5BgrASsAUyhAjPV4uSnw=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:To:Date:From:Sender:
 Cc:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=I4PPEc3Izvz+vslmaPTLTovcEOOdkeYDXVPV1efcnHY=; b=EJ297vjThEGay+qd6mu65ffTOP
 pHoCyZg49XcglhpaSlDRGXOR8uWfhKxzSxT9/FAYEOACEsITY5XrXNHMc1KPymDAhuWFXElaoBV/G
 QufQ/O6nVx81txPtEyRS9li4EkJbj9No0JUBH1o2CDdD5erInLzHwSN+7ig7NRx4/DZw=;
Received: from mail-wm1-f47.google.com ([209.85.128.47])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xaEQC-000000008SB-26O2 for openvpn-devel@lists.sourceforge.net;
 Sun, 06 Dec 2026 15:45:06 +0000
Received: by mail-wm1-f47.google.com with SMTP id
 5b1f17b1804b1-4a1fbd52ab6so17894435e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Sun, 06 Dec 2026 07:45:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796571898; x=1797176698; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=I4PPEc3Izvz+vslmaPTLTovcEOOdkeYDXVPV1efcnHY=;
 b=PNCzf8IYSALY58x1pfy8c1Ko9JOJc9VjDWwqqt1qK1xQKa77aionIo84f7XxawCdD8
 BDABLN97LfVBWZ+7EiFNrUQ3i6+Yj5U6yGGjcO4E4FB805LmKJBa3M8MMKq3aWz4frt6
 9oKXfVXvKNMmMCo6i86DnfOVrrJxX62Zz56tvl72SZi8zfe8qPD4an550K9yfrCLwKSy
 PtRkr5UzU8yDfsRQ724MpaguNDB4vvxHHezql9Yv9evlOH8JU1KCUT0t85jzYSEcGFqZ
 O4RLcXCzFm1IQciH+t5aUoTnoS7ESC5XlI90zY6ESVqlCoN02RrZJ2v6nvOEcpq777nC
 DFXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796571898; x=1797176698;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:to:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=I4PPEc3Izvz+vslmaPTLTovcEOOdkeYDXVPV1efcnHY=;
 b=Bj2a8ffhVmZ2swbUZuiXuOrsFwQaOyXBW3u0Be5enPav2HXlHj50ajxh+Toi8bJFKu
 DKBgvhai0Ss0fYbcqLERulNXHQ16mzMa6AuVNxJlZaAXLX2OvirjZX3w4wZuo/gPDvu4
 wMOvVZ3dsZ7WvdRfkiJTCcKBotYt3WMYs/8j13D3HF/7VKXgFl42exZaOx6rzPHr7y31
 Y4BQR+qez3p3rM4p+ggSs59rVpWYchWcqkrKe6RZ0U5DJ37OKED+jeetzqerD98go0Z2
 nMlLSS7THcz6p9e8kgstHvWsmInSNOSr7OvHME4OZt/IPS9BLpn0Yw27sLp41thihFbf
 ZaDA==
X-Gm-Message-State: APuU4Z9zU18RZcMNEKiVR66LFd/5/2rwJco0s962uTHmKrr0mJhXTrbQ
 F86ryr5Pea4DzQhuE74ASnFG904Wsa1kZh8nImYB45d1s/PjPefGiz20/xWUtooTSw3IRCdy5eg
 c1G5aAWGxKOTM1Im1kvT2me1U7+FwiBFIf82m+OPix4qey8LqZ9oK4feZJjHXCY8Tqw1YVaUWo9
 A8dkYi8w==
X-Gm-Gg: AZFdTZek83tZyQOq92XSZlsuVXDZV/Y7pFt/YNrLE4WRu7R0x1DP+1ms70Zb3dgmVvg
 PKXUJ5RhWCECqtvFPn8bgrdEtXbDqTi2qWIlGozBGr2rSomE6rze8fXG9XrZlG2Vid4yrjyNQxY
 6A9sm6m34Hp0EYW7+6QUpRaemDEhYGNHgsxWEH/g1V7kuSpSKibN1bIS+48cT+ubws301VIuhKZ
 pv4R7kZ0z+9kk7Bmt2YFlWApbf1n1NrKw0giOJChxqgXDgmEH8/1/4UHjRyx73zkAeNXBR4efSn
 LL30kyyv54u8FPwHFFmmZvXtTC7wACw+90OBR2ExLchyvcb/ylmmfqBVzjqehdga+i57UP+Bg4g
 bKkMDxw1G+zMHwHjCsvHsCeyoPg6i0hqpWWfA3dEwNsNVjS4RdgSKwTnUMqMqBDt42vea/FpALa
 pYF24v4PwZr+yR5Fqh6wVgCTJ0m3/YM/Avu8y7uEz8WdgmyBPINf4OP7JJbh3HHFG0m4Wrf+kkU
 TmZ5ft+XSwpu3fRts9d97UcZyBDi9xmrmhv/0hvcTdC3T/FOt+eU5bK+6//cPtC88fKl9SIeKly
 wqAKXgybBYxcEnIEypSW20y7sXk4gkZgnr6R2lbzDAYB0y1qk6TRlChHXRsUGuPZdemz8f+6mml
 r1Fy3TesHWUUqcotSJ3PF4h1SPiBmH6Hpll6S6RQByqag1ZMUV7XP6oRm0tOOVNOeYhRnUu53Zj
 k1Pp9KrGb+76Ug+g==
X-Received: by 2002:a05:600c:4689:b0:4bb:6861:657d with SMTP id
 5b1f17b1804b1-4bbeb8dd83emr163560815e9.21.1796571897583; 
 Sun, 06 Dec 2026 07:44:57 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbf1690444sm89483605e9.0.2026.12.06.07.44.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 07:44:57 -0800 (PST)
X-Google-Original-From: "Aravind O R (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sun, 6 Dec 2026 15:44:56 +0000
To: openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>,
 Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I5c2b3d0ff3b9a8bbbfe605b2805b9af178c84d9a
X-Gerrit-Change-Number: 2410
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2410?usp=email>
X-Gerrit-Commit: 2eafa9242c7f0b4b90b4e7e038098f2fd7489668
In-Reply-To: <gerrit.1796571151000.I5c2b3d0ff3b9a8bbbfe605b2805b9af178c84d9a@gerrit.openvpn.net>
References: <gerrit.1796571151000.I5c2b3d0ff3b9a8bbbfe605b2805b9af178c84d9a@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2NTcxMTUxMDAwLkk1YzJiM2QwZmYzYjlhOGJiYmZlNjA1YjI4MDViOWFmMTc4Yzg0ZDlhQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <6c14f3177d57aecf0aa02ac551e3761a82901691-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xaEQC-000000008SB-26O2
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
From: "Aravind O R \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: aravindor@gmail.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, frank@lichtenheld.com,
 gert@greenie.muc.de
Cc: "Aravind O R \(Code Review\)" <gerrit@openvpn.net>
Content-Type: multipart/mixed; boundary="===============5854229021814157173=="
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============5854229021814157173==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="srldtsLR9UQ="; charset=UTF-8

--srldtsLR9UQ=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Frank Lichtenheld, Gert=
 Doering, openvpn-devel=2E

Hello Arne Schwabe, Frank Lichtenheld, Gert Doe=
ring, openvpn-devel, 

I'd like you to reexamine a change=2E Please visit

=
    https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2410?usp=3Demail

to look at=
 the new patch set (#2)=2E


Change subject: configure: compile the hardeni=
ng flag test with -c first
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E

configure: compile the hardening flag test with -c first

Sin=
ce fe4f98d8 ("configure: add compiler and linker hardening flags"),
the mac=
os-15 builds on GitHub Actions fail with --enable-werror:

  clang: error: =
argument unused during compilation:
  '-fstack-clash-protection' [-Werror,-=
Wunused-command-line-argument]

clang does not use -fstack-clash-protection=
 for macOS targets and
reports it as unused=2E The configure test did not s=
ee that on macOS 15:
it compiles and links the test program in one step, wi=
th LIBS after the
source file (-lresolv there), and older clang versions do=
 not report
unused compile options when the last input of a link is a libra=
ry=2E
clang 18 behaves that way, and so does Apple clang 17 on macos-15=2E
=
Newer clang reports the option in that case too: on macos-26 (Apple
clang 2=
1), configure already leaves it out=2E The build compiles each
file with -c=
, where the option is always reported=2E

Compile the test program with -c =
first and link it afterwards, so a
flag is only added if both steps succeed=
 without output on stderr=2E The
program is written once with AC_LANG_CONFT=
EST, and AC_COMPILE_IFELSE
and AC_LINK_IFELSE both use it=2E

Tested on x86=
_64 Linux only=2E With gcc 16 and clang 23 (also with
ASan/UBSan, and with =
LIBS=3D-lm), configure adds the same flags as
before=2E For an arm64 macOS =
target, the clang 18 driver of Ubuntu 24=2E04
reports -fstack-clash-protect=
ion as unused with -c and in a link that
ends with the source file, but not=
 in a link that ends with -lresolv=2E
Not tested on macOS itself=2E

Assist=
ed-by: Claude Code:claude-opus-5-5
Change-Id: I5c2b3d0ff3b9a8bbbfe605b2805b=
9af178c84d9a
Signed-off-by: Aravind O R <aravindor@gmail=2Ecom>
---
M confi=
gure=2Eac
1 file changed, 17 insertions(+), 8 deletions(-)


  git pull ssh=
://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/10/2410/2

diff --git =
a/configure=2Eac b/configure=2Eac
index 2a9efc3=2E=2E803498d 100644
--- a/c=
onfigure=2Eac
+++ b/configure=2Eac
@@ -1293,12 +1293,17 @@
 # fortified lib=
c functions still compiles and links with -Werror, as in
 # ACL_CHECK_ADD_C=
OMPILE_FLAGS, and without any output on stderr: with
 # ac_c_werror_flag se=
t (as AC_LANG_WERROR does, but only for this test),
-# AC_LINK_IFELSE fails=
 on such output=2E That catches linker warnings, which
-# -Werror does not =
turn into errors (GNU ld and lld only warn about an
-# unknown -z option)=
=2E If the user's flags alone make the program warn,
-# nothing is added=2E=
 The accepted flags go in front of CFLAGS and LDFLAGS,
-# so a choice made =
there by the user (e=2Eg=2E -fno-stack-protector or
-# -Wl,-z,lazy) takes p=
recedence=2E
+# AC_COMPILE_IFELSE and AC_LINK_IFELSE fail on such output=2E=
 That catches
+# linker warnings, which -Werror does not turn into errors (=
GNU ld and lld
+# only warn about an unknown -z option)=2E The program is c=
ompiled with -c
+# first, like the sources: when older clang versions (e=2E=
g=2E clang 18, or
+# Apple clang 17 on macOS 15) compile and link in one st=
ep and the last
+# input is a library, like -lresolv from LIBS, they do not=
 report an
+# option the target does not use, such as -fstack-clash-protect=
ion on
+# macOS=2E If the user's flags alone make the program warn, nothing=
 is
+# added=2E The accepted flags go in front of CFLAGS and LDFLAGS, so a =
choice
+# made there by the user (e=2Eg=2E -fno-stack-protector or -Wl,-z,l=
azy) takes
+# precedence=2E
 AC_DEFUN([ACL_CHECK_ADD_HARDENING_FLAG], [
   =
  AC_MSG_CHECKING([whether to add $2])
     old_hardening_flags=3D"$hardeni=
ng_$1"
@@ -1309,7 +1314,8 @@
     CFLAGS=3D"-Werror $hardening_cflags $CFLA=
GS"
     LDFLAGS=3D"$hardening_ldflags $LDFLAGS"
     ac_c_werror_flag=3D"y=
es"
-    AC_LINK_IFELSE([AC_LANG_SOURCE([[$3
+    hardening_ok=3D"no"
+    =
AC_LANG_CONFTEST([AC_LANG_SOURCE([[$3
 #include <stdio=2Eh>
 #include <stri=
ng=2Eh>
 int main(int argc, char **argv)
@@ -1318,7 +1324,10 @@
     snprin=
tf(buf, sizeof(buf), "%s", argv[0]);
     memcpy(buf, argv[0], (size_t)argc=
);
     return buf[0];
-}]])], [hardening_ok=3D"yes"], [hardening_ok=3D"no"=
; hardening_$1=3D"$old_hardening_flags"])
+}]])])
+    AC_COMPILE_IFELSE([]=
, [AC_LINK_IFELSE([], [hardening_ok=3D"yes"])])
+    rm -f conftest=2E$ac_e=
xt
+    test "${hardening_ok}" =3D "yes" || hardening_$1=3D"$old_hardening_=
flags"
     AC_MSG_RESULT([$hardening_ok])
     CFLAGS=3D"$old_cflags"
    =
 LDFLAGS=3D"$old_ldflags"

-- 
To view, visit https://gerrit=2Eopenvpn=2Ene=
t/c/openvpn/+/2410?usp=3Demail
To unsubscribe, or for help writing mail fil=
ters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-Mes=
sageType: newpatchset
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-=
Change-Id: I5c2b3d0ff3b9a8bbbfe605b2805b9af178c84d9a
Gerrit-Change-Number: =
2410
Gerrit-PatchSet: 2
Gerrit-Owner: Aravind O R <aravindor@gmail=2Ecom>
G=
errit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: =
Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: Gert Doering <=
gert@greenie=2Emuc=2Ede>
Gerrit-Reviewer: openvpn-devel <openvpn-devel@list=
s=2Esourceforge=2Enet>
Gerrit-Attention: openvpn-devel <openvpn-devel@lists=
=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=
=2Eorg>
Gerrit-Attention: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit-Att=
ention: Frank Lichtenheld <frank@lichtenheld=2Ecom>

--srldtsLR9UQ=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Frank Lichtenheld, Gert Doering, openvp=
n-devel=2E </p>
<p>Aravind O R <strong>uploaded patch set #2</strong> to th=
is change=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/24=
10?usp=3Demail">View Change</a></p><pre class=3D"blocks" style=3D"font-fami=
ly: monospace,monospace; white-space: pre-wrap;">configure: compile the har=
dening flag test with -c first<br><br>Since fe4f98d8 (&quot;configure: add =
compiler and linker hardening flags&quot;),<br>the macos-15 builds on GitHu=
b Actions fail with --enable-werror:<br><br>  clang: error: argument unused=
 during compilation:<br>  &#39;-fstack-clash-protection&#39; [-Werror,-Wunu=
sed-command-line-argument]<br><br>clang does not use -fstack-clash-protecti=
on for macOS targets and<br>reports it as unused=2E The configure test did =
not see that on macOS 15:<br>it compiles and links the test program in one =
step, with LIBS after the<br>source file (-lresolv there), and older clang =
versions do not report<br>unused compile options when the last input of a l=
ink is a library=2E<br>clang 18 behaves that way, and so does Apple clang 1=
7 on macos-15=2E<br>Newer clang reports the option in that case too: on mac=
os-26 (Apple<br>clang 21), configure already leaves it out=2E The build com=
piles each<br>file with -c, where the option is always reported=2E<br><br>C=
ompile the test program with -c first and link it afterwards, so a<br>flag =
is only added if both steps succeed without output on stderr=2E The<br>prog=
ram is written once with AC_LANG_CONFTEST, and AC_COMPILE_IFELSE<br>and AC_=
LINK_IFELSE both use it=2E<br><br>Tested on x86_64 Linux only=2E With gcc 1=
6 and clang 23 (also with<br>ASan/UBSan, and with LIBS=3D-lm), configure ad=
ds the same flags as<br>before=2E For an arm64 macOS target, the clang 18 d=
river of Ubuntu 24=2E04<br>reports -fstack-clash-protection as unused with =
-c and in a link that<br>ends with the source file, but not in a link that =
ends with -lresolv=2E<br>Not tested on macOS itself=2E<br><br>Assisted-by: =
Claude Code:claude-opus-5-5<br>Change-Id: I5c2b3d0ff3b9a8bbbfe605b2805b9af1=
78c84d9a<br>Signed-off-by: Aravind O R &lt;aravindor@gmail=2Ecom&gt;<br>---=
<br>M configure=2Eac<br>1 file changed, 17 insertions(+), 8 deletions(-)<br=
><br></pre><pre class=3D"blocks" style=3D"font-family: monospace,monospace;=
 white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvp=
n refs/changes/10/2410/2</pre><pre style=3D"font-family: monospace,monospac=
e; white-space: pre-wrap;"><span>diff --git a/configure=2Eac b/configure=2E=
ac</span><br><span>index 2a9efc3=2E=2E803498d 100644</span><br><span>--- a/=
configure=2Eac</span><br><span>+++ b/configure=2Eac</span><br><span>@@ -129=
3,12 +1293,17 @@</span><br><span> # fortified libc functions still compiles=
 and links with -Werror, as in</span><br><span> # ACL_CHECK_ADD_COMPILE_FLA=
GS, and without any output on stderr: with</span><br><span> # ac_c_werror_f=
lag set (as AC_LANG_WERROR does, but only for this test),</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-# AC_LINK_IFELSE fails on such output=
=2E That catches linker warnings, which</span><br><span style=3D"color: hsl=
(0, 100%, 40%);">-# -Werror does not turn into errors (GNU ld and lld only =
warn about an</span><br><span style=3D"color: hsl(0, 100%, 40%);">-# unknow=
n -z option)=2E If the user&#39;s flags alone make the program warn,</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-# nothing is added=2E The ac=
cepted flags go in front of CFLAGS and LDFLAGS,</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-# so a choice made there by the user (e=2Eg=2E -f=
no-stack-protector or</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
# -Wl,-z,lazy) takes precedence=2E</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+# AC_COMPILE_IFELSE and AC_LINK_IFELSE fail on such output=
=2E That catches</span><br><span style=3D"color: hsl(120, 100%, 40%);">+# l=
inker warnings, which -Werror does not turn into errors (GNU ld and lld</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+# only warn about an un=
known -z option)=2E The program is compiled with -c</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+# first, like the sources: when older cla=
ng versions (e=2Eg=2E clang 18, or</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+# Apple clang 17 on macOS 15) compile and link in one step a=
nd the last</span><br><span style=3D"color: hsl(120, 100%, 40%);">+# input =
is a library, like -lresolv from LIBS, they do not report an</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+# option the target does not use, =
such as -fstack-clash-protection on</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+# macOS=2E If the user&#39;s flags alone make the program w=
arn, nothing is</span><br><span style=3D"color: hsl(120, 100%, 40%);">+# ad=
ded=2E The accepted flags go in front of CFLAGS and LDFLAGS, so a choice</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+# made there by the us=
er (e=2Eg=2E -fno-stack-protector or -Wl,-z,lazy) takes</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+# precedence=2E</span><br><span> AC_DEF=
UN([ACL_CHECK_ADD_HARDENING_FLAG], [</span><br><span>     AC_MSG_CHECKING([=
whether to add $2])</span><br><span>     old_hardening_flags=3D&quot;$harde=
ning_$1&quot;</span><br><span>@@ -1309,7 +1314,8 @@</span><br><span>     CF=
LAGS=3D&quot;-Werror $hardening_cflags $CFLAGS&quot;</span><br><span>     L=
DFLAGS=3D&quot;$hardening_ldflags $LDFLAGS&quot;</span><br><span>     ac_c_=
werror_flag=3D&quot;yes&quot;</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-    AC_LINK_IFELSE([AC_LANG_SOURCE([[$3</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    hardening_ok=3D&quot;no&quot;</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    AC_LANG_CONFTEST([AC_LANG_SOU=
RCE([[$3</span><br><span> #include &lt;stdio=2Eh&gt;</span><br><span> #incl=
ude &lt;string=2Eh&gt;</span><br><span> int main(int argc, char **argv)</sp=
an><br><span>@@ -1318,7 +1324,10 @@</span><br><span>     snprintf(buf, size=
of(buf), &quot;%s&quot;, argv[0]);</span><br><span>     memcpy(buf, argv[0]=
, (size_t)argc);</span><br><span>     return buf[0];</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-}]])], [hardening_ok=3D&quot;yes&quot;], [h=
ardening_ok=3D&quot;no&quot;; hardening_$1=3D&quot;$old_hardening_flags&quo=
t;])</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}]])])</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    AC_COMPILE_IFELSE([], [A=
C_LINK_IFELSE([], [hardening_ok=3D&quot;yes&quot;])])</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    rm -f conftest=2E$ac_ext</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    test &quot;${hardening_ok}&q=
uot; =3D &quot;yes&quot; || hardening_$1=3D&quot;$old_hardening_flags&quot;=
</span><br><span>     AC_MSG_RESULT([$hardening_ok])</span><br><span>     C=
FLAGS=3D&quot;$old_cflags&quot;</span><br><span>     LDFLAGS=3D&quot;$old_l=
dflags&quot;</span><br></pre><p>To view, visit <a href=3D"https://gerrit=2E=
openvpn=2Enet/c/openvpn/+/2410?usp=3Demail">change 2410</a>=2E To unsubscri=
be, or for help writing mail filters, visit <a href=3D"https://gerrit=2Eope=
nvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=
=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" it=
emtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2410?usp=3Demail"/><meta itemprop=
=3D"name" content=3D"View Change"/></div></div>

<div style=3D"display:none=
"> Gerrit-MessageType: newpatchset </div>
<div style=3D"display:none"> Gerr=
it-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: mast=
er </div>
<div style=3D"display:none"> Gerrit-Change-Id: I5c2b3d0ff3b9a8bbb=
fe605b2805b9af178c84d9a </div>
<div style=3D"display:none"> Gerrit-Change-N=
umber: 2410 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 2 </div>
<=
div style=3D"display:none"> Gerrit-Owner: Aravind O R &lt;aravindor@gmail=
=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwab=
e &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Ge=
rrit-Reviewer: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<di=
v style=3D"display:none"> Gerrit-Reviewer: Gert Doering &lt;gert@greenie=2E=
muc=2Ede&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: openvpn-d=
evel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"d=
isplay:none"> Gerrit-Attention: openvpn-devel &lt;openvpn-devel@lists=2Esou=
rceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Ar=
ne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:=
none"> Gerrit-Attention: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div=
>
<div style=3D"display:none"> Gerrit-Attention: Frank Lichtenheld &lt;fran=
k@lichtenheld=2Ecom&gt; </div>

</body></html>
--srldtsLR9UQ=--


--===============5854229021814157173==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============5854229021814157173==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============5854229021814157173==--

