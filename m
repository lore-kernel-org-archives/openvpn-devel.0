Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B581A606A31D
	for <openvpn-devel@archiver.kernel.org>; Wed,  9 Dec 2026 15:11:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=ZjLJDclq;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Rcw9oJaX;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=NGHG/7WK;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=AGdx3sIM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=DlpOzh8EbJTcLsuFDg1i94OHXLFEvdBPE3q/mEMcu9I=; b=ZjLJDclqWmeaIySKRAL0XaflSd
	uH/zw3miagPgJAi2mCalVtqUYRiPF/flSCGa153KM1H+o6iIxGg/+rwVwTj8Se3Wp5CMkaaz61eQ2
	vNV5QTCx4J6acQBgIE6vetnY+JWc2cWxnKJNwa5bRbFmsTXd3WEf71ilSvij9hLspICA=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xbJKc-000000000lh-1l1z;
	Wed, 09 Dec 2026 15:11:46 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xbJKb-000000000lW-1Uiz
 for openvpn-devel@lists.sourceforge.net;
 Wed, 09 Dec 2026 15:11:45 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 To:Date:From:Sender:Cc:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=U+9aroKgv0bJBlmixwgKiCenDBP0LtK4ZFoPZk/HISs=; b=Rcw9oJaXzpfNt9qufzuZNB1vr7
 CyULmupD/GaTfBhQ/9FGrxeOIWOjtRyJcGzjz6TrVxZz1D/v7KdY4UI/YPpRDgJbLIQfzB+OzrQS5
 /UMOGnKMZMp5GtBi5YMHcqGGv3jgjlAh9vVyuKZ+gThkDVioUzZalKWn2Lu0wBGrw0Vo=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:To:Date:From:Sender:
 Cc:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=U+9aroKgv0bJBlmixwgKiCenDBP0LtK4ZFoPZk/HISs=; b=NGHG/7WKXodICtE2G9jI+wyONa
 hobbA30j09tGIhZjhzJ9QdQWQA7+PaXB1K6+K1BgxpVVW4zD4CqVqQW24tf4xM/HZANUq4tgdr/uK
 ZoK71FAxQiUG+11Em0fYi9uKftzJ0ZYHm2c99gN3sNk8OLyIv/lKvUPjdCythdZNVg2w=;
Received: from mail-wm1-f46.google.com ([209.85.128.46])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xbJKY-000000006ky-1YNy for openvpn-devel@lists.sourceforge.net;
 Wed, 09 Dec 2026 15:11:45 +0000
Received: by mail-wm1-f46.google.com with SMTP id
 5b1f17b1804b1-4a9a8d6cea8so10417565e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 09 Dec 2026 07:11:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796829096; x=1797433896; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=U+9aroKgv0bJBlmixwgKiCenDBP0LtK4ZFoPZk/HISs=;
 b=AGdx3sIMg0N2gP64n5df5Bm4QWdXv82xeXfMByCCab8RDDSTTpxQVLpdciLVTNuDeZ
 vUsfLvphgaDnRxzdS4XSK3oUNLlOaNsCint0yHckVcQHfv6WvOBeMOKVPxTGhAhWDsHD
 S4UK0cJAWg4iNjXHSZghKRiY8ZZ9QhqOQGlqAirsq4PWqIeWKTb53RQnanqnR+/RuH6y
 EbKNAzvDMF31Ij6Uh68Dhm7/gGXoms+6eKp3q3lJFXlKY0StJX4GOQys5daoy61Ztrhi
 B+YJZH3VqcvITCP0DSWd5FYyhBMNJvTvM14PZVsFv8l0eyJqDQydZf/u3mt5ac72B7Yk
 /Vzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796829096; x=1797433896;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:to:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=U+9aroKgv0bJBlmixwgKiCenDBP0LtK4ZFoPZk/HISs=;
 b=UWHfq2igvnj+s+QXruW6pTsRXD1kY+zxZ0MZFPrqgCIHzpQWJuwF6JD3tgQdCPpe8q
 1KO45zPckjZOIH25qF45QNS5Aq1e/pprHlReRHo88dHvwA3MYklL7em2zNCt7M0S5r8J
 ShHfhaBm0ZzBEzFkTgqsDmsBUralI+22Ce33ZJojveZxS1NopxsyWGVg7yoOX7IlSrT/
 16H7th2hLsGzI7l9yPl0HDf6fN3H6upUUnDutZAqMtDDaPkvq9WPHkyEFO6FO1UodDUe
 EwGiqvsvAikIA91kAdlLe9HTqVe+MNDDB0vnecnpHCZcSO5XwEbnld9Hx3z032VwIau2
 arOQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEe5NDQC2Ip2Ixt39a4vz9s9pGwGYROTcqp//YpLcxuWbw7TdKGgdM8hO18Mgn8H877x0S9CIPwNBUlsbS8@lists.sourceforge.net
X-Gm-Message-State: APuU4Z+boyps1KUsLAsUw9D/SgUHEgDrWpzR3Nx4ffAoDfV1M0JmpI4W
 n0YZ4/K2MzUkQoqzgiJ7Sht3lDTSivxWUH0+SdLHjfD0OY8ECjFt2sGhXrzWCqTdJRlpHPCjWaK
 VX1fLoBPj4+zWs0Msw7mSSqNyJ9lAb5omnY3Vxh6UsEtmkv5Bx8SSNKL/xHhezskc3fSH
X-Gm-Gg: AZFdTZfM1klGSbKgKSy9nOhhl2WSmXBXt5CrsCQFkgBzOrH1ru7cmx5fdPYYx0KZT8+
 6aMOWDferpTJfZ5GYIWtxTvkcJ9zQ2HcELIm/3S13tTpWmdrRMFTae+cK84TKbH28gp20lEsBmW
 d9aqqqiRESXKJWmoETlKuDnM1/AA6hcinDnQPKLS3ZL98mjFggFlrUwIH+GuHHgmtAKw1IFdCef
 2fKxKuMBrqlVw4GA5QM1hTK6dzGBsHwJLDdr8+Ju+wyM0EhL80Ym+m4xNA3NT8UaJT8Nwsr+6c1
 gEuOHMr1LMrgMyce/nQ5ELpyJ1cLGqj6K5OEKq4l47pexPUyOSAtwlgEj4DBNo7g8NMZ3iCRo+n
 B9uDgK5BHzGGerGFr5uG5PvywpbTbc7D7G+rtj9JrluqCT9bPsM5LTfkq49b/5BW4UHcfN09BV7
 hqYmlEdfAnVbdLuLhiRkEfkr8md5wfLJbSoK3B09ienJZlJ8GNW+DfVl/gIeZC2WtCyBTGDZpvR
 D6JWvh2s/GnEGAGBczEoFLYFsYyk4x9htZbdWgS7rDCSZaRsen1P8y5ejlp89lREQ6YRelbIrny
 8mmBoE6WFvUk4I8ywNRWyvPiBbamsNuHXKMW9q/LGhXzpBVITCBNvAiE8dwNmQa+nr9/BwLa+Ob
 kS9ykAB+LagMrT+J6A5S1kb9+KPZulc+cdZz1x8MNChgFwBsGlQTw1c88fnDEy5yPaRO8Eg5p4H
 eAKIqB8AAP9LfIcazsp3F+dOroILYTzvifM70=
X-Received: by 2002:a05:600c:4987:b0:4bb:679b:fc6 with SMTP id
 5b1f17b1804b1-4bc06d88ab4mr92625325e9.12.1796829095483; 
 Wed, 09 Dec 2026 07:11:35 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e0298adfc2sm6826595f8f.48.2026.12.09.07.11.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 07:11:35 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 9 Dec 2026 15:11:33 +0000
To: Aravind O R <aravindor@gmail.com>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>,
 Arne Schwabe <arne-openvpn@rfc2549.org>,
 Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: I5c2b3d0ff3b9a8bbbfe605b2805b9af178c84d9a
X-Gerrit-Change-Number: 2410
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2410?usp=email>
X-Gerrit-Commit: 5e09c18a613d8c2e09f44cb7a879651802687460
In-Reply-To: <gerrit.1796571151000.I5c2b3d0ff3b9a8bbbfe605b2805b9af178c84d9a@gerrit.openvpn.net>
References: <gerrit.1796571151000.I5c2b3d0ff3b9a8bbbfe605b2805b9af178c84d9a@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2NTcxMTUxMDAwLkk1YzJiM2QwZmYzYjlhOGJiYmZlNjA1YjI4MDViOWFmMTc4Yzg0ZDlhQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <3398ec8449e6751eec08eae8f6a8f8048d5a31ca-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xbJKY-000000006ky-1YNy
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
From: "Gert Doering \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: gert@greenie.muc.de, aravindor@gmail.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, razvanc@mailbox.org,
 frank@lichtenheld.com
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>
Content-Type: multipart/mixed; boundary="===============4082069145743553597=="
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============4082069145743553597==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="gbXjldiTpeM="; charset=UTF-8

--gbXjldiTpeM=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has uploaded a new patch set (#3) to the change originally cre=
ated by Aravind O R=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2410?us=
p=3Demail )

The following approvals got outdated and were removed:
Build-R=
equest+1 by Frank Lichtenheld, Code-Review+1 by R=C4=83zvan Cojocaru, Code-=
Review+2 by Frank Lichtenheld


Change subject: configure: compile the hard=
ening flag test with -c first
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E

configure: compile the hardening flag test with -c first

=
Since fe4f98d8 ("configure: add compiler and linker hardening flags"),
the =
macos-15 builds on GitHub Actions fail with --enable-werror:

  clang: erro=
r: argument unused during compilation:
  '-fstack-clash-protection' [-Werro=
r,-Wunused-command-line-argument]

clang does not use -fstack-clash-protect=
ion for macOS targets and
reports it as unused=2E The configure test did no=
t see that on macOS 15:
it compiles and links the test program in one step,=
 with LIBS after the
source file (-lresolv there), and older clang versions=
 do not report
unused compile options when the last input of a link is a li=
brary=2E
clang 18 behaves that way, and so does Apple clang 17 on macos-15=
=2E
Newer clang reports the option in that case too: on macos-26 (Apple
cla=
ng 21), configure already leaves it out=2E The build compiles each
file wit=
h -c, where the option is always reported=2E

Compile the test program with=
 -c first and link it afterwards, so a
flag is only added if both steps suc=
ceed without output on stderr=2E The
program is written once with AC_LANG_C=
ONFTEST, and AC_COMPILE_IFELSE
and AC_LINK_IFELSE both use it=2E

Tested on=
 x86_64 Linux only=2E With gcc 16 and clang 23 (also with
ASan/UBSan, and w=
ith LIBS=3D-lm), configure adds the same flags as
before=2E For an arm64 ma=
cOS target, the clang 18 driver of Ubuntu 24=2E04
reports -fstack-clash-pro=
tection as unused with -c and in a link that
ends with the source file, but=
 not in a link that ends with -lresolv=2E
Not tested on macOS itself=2E

As=
sisted-by: Claude Code:claude-opus-5-5
Change-Id: I5c2b3d0ff3b9a8bbbfe605b2=
805b9af178c84d9a
Signed-off-by: Aravind O R <aravindor@gmail=2Ecom>
Acked-b=
y: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit URL: https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2410
Message-Id: <20261209125630=2E3997-1-gert=
@greenie=2Emuc=2Ede>
URL: https://www=2Email-archive=2Ecom/openvpn-devel@li=
sts=2Esourceforge=2Enet/msg42562=2Ehtml
Signed-off-by: Gert Doering <gert@g=
reenie=2Emuc=2Ede>
---
M configure=2Eac
1 file changed, 17 insertions(+), 8=
 deletions(-)


  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/=
changes/10/2410/3

diff --git a/configure=2Eac b/configure=2Eac
index 2a9ef=
c3=2E=2E803498d 100644
--- a/configure=2Eac
+++ b/configure=2Eac
@@ -1293,1=
2 +1293,17 @@
 # fortified libc functions still compiles and links with -We=
rror, as in
 # ACL_CHECK_ADD_COMPILE_FLAGS, and without any output on stder=
r: with
 # ac_c_werror_flag set (as AC_LANG_WERROR does, but only for this =
test),
-# AC_LINK_IFELSE fails on such output=2E That catches linker warnin=
gs, which
-# -Werror does not turn into errors (GNU ld and lld only warn ab=
out an
-# unknown -z option)=2E If the user's flags alone make the program =
warn,
-# nothing is added=2E The accepted flags go in front of CFLAGS and L=
DFLAGS,
-# so a choice made there by the user (e=2Eg=2E -fno-stack-protecto=
r or
-# -Wl,-z,lazy) takes precedence=2E
+# AC_COMPILE_IFELSE and AC_LINK_I=
FELSE fail on such output=2E That catches
+# linker warnings, which -Werror=
 does not turn into errors (GNU ld and lld
+# only warn about an unknown -z=
 option)=2E The program is compiled with -c
+# first, like the sources: whe=
n older clang versions (e=2Eg=2E clang 18, or
+# Apple clang 17 on macOS 15=
) compile and link in one step and the last
+# input is a library, like -lr=
esolv from LIBS, they do not report an
+# option the target does not use, s=
uch as -fstack-clash-protection on
+# macOS=2E If the user's flags alone ma=
ke the program warn, nothing is
+# added=2E The accepted flags go in front =
of CFLAGS and LDFLAGS, so a choice
+# made there by the user (e=2Eg=2E -fno=
-stack-protector or -Wl,-z,lazy) takes
+# precedence=2E
 AC_DEFUN([ACL_CHEC=
K_ADD_HARDENING_FLAG], [
     AC_MSG_CHECKING([whether to add $2])
     old=
_hardening_flags=3D"$hardening_$1"
@@ -1309,7 +1314,8 @@
     CFLAGS=3D"-We=
rror $hardening_cflags $CFLAGS"
     LDFLAGS=3D"$hardening_ldflags $LDFLAGS=
"
     ac_c_werror_flag=3D"yes"
-    AC_LINK_IFELSE([AC_LANG_SOURCE([[$3
+ =
   hardening_ok=3D"no"
+    AC_LANG_CONFTEST([AC_LANG_SOURCE([[$3
 #include=
 <stdio=2Eh>
 #include <string=2Eh>
 int main(int argc, char **argv)
@@ -13=
18,7 +1324,10 @@
     snprintf(buf, sizeof(buf), "%s", argv[0]);
     memcp=
y(buf, argv[0], (size_t)argc);
     return buf[0];
-}]])], [hardening_ok=3D=
"yes"], [hardening_ok=3D"no"; hardening_$1=3D"$old_hardening_flags"])
+}]])=
])
+    AC_COMPILE_IFELSE([], [AC_LINK_IFELSE([], [hardening_ok=3D"yes"])])=

+    rm -f conftest=2E$ac_ext
+    test "${hardening_ok}" =3D "yes" || har=
dening_$1=3D"$old_hardening_flags"
     AC_MSG_RESULT([$hardening_ok])
    =
 CFLAGS=3D"$old_cflags"
     LDFLAGS=3D"$old_ldflags"

-- 
To view, visit h=
ttps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2410?usp=3Demail
To unsubscribe, =
or for help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/sett=
ings?usp=3Demail

Gerrit-MessageType: newpatchset
Gerrit-Project: openvpn
G=
errit-Branch: master
Gerrit-Change-Id: I5c2b3d0ff3b9a8bbbfe605b2805b9af178c=
84d9a
Gerrit-Change-Number: 2410
Gerrit-PatchSet: 3
Gerrit-Owner: Aravind O=
 R <aravindor@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2=
549=2Eorg>
Gerrit-Reviewer: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Ger=
rit-Reviewer: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit-Reviewer: R=C4=
=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Reviewer: openvpn-devel <op=
envpn-devel@lists=2Esourceforge=2Enet>

--gbXjldiTpeM=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>uploaded patch set #3</strong> to the change originally created by Arav=
ind O R=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2410=
?usp=3Demail">View Change</a></p><p>The following approvals got outdated an=
d were removed:
Build-Request+1 by Frank Lichtenheld, Code-Review+1 by R=C4=
=83zvan Cojocaru, Code-Review+2 by Frank Lichtenheld</p><pre class=3D"block=
s" style=3D"font-family: monospace,monospace; white-space: pre-wrap;">confi=
gure: compile the hardening flag test with -c first<br><br>Since fe4f98d8 (=
&quot;configure: add compiler and linker hardening flags&quot;),<br>the mac=
os-15 builds on GitHub Actions fail with --enable-werror:<br><br>  clang: e=
rror: argument unused during compilation:<br>  &#39;-fstack-clash-protectio=
n&#39; [-Werror,-Wunused-command-line-argument]<br><br>clang does not use -=
fstack-clash-protection for macOS targets and<br>reports it as unused=2E Th=
e configure test did not see that on macOS 15:<br>it compiles and links the=
 test program in one step, with LIBS after the<br>source file (-lresolv the=
re), and older clang versions do not report<br>unused compile options when =
the last input of a link is a library=2E<br>clang 18 behaves that way, and =
so does Apple clang 17 on macos-15=2E<br>Newer clang reports the option in =
that case too: on macos-26 (Apple<br>clang 21), configure already leaves it=
 out=2E The build compiles each<br>file with -c, where the option is always=
 reported=2E<br><br>Compile the test program with -c first and link it afte=
rwards, so a<br>flag is only added if both steps succeed without output on =
stderr=2E The<br>program is written once with AC_LANG_CONFTEST, and AC_COMP=
ILE_IFELSE<br>and AC_LINK_IFELSE both use it=2E<br><br>Tested on x86_64 Lin=
ux only=2E With gcc 16 and clang 23 (also with<br>ASan/UBSan, and with LIBS=
=3D-lm), configure adds the same flags as<br>before=2E For an arm64 macOS t=
arget, the clang 18 driver of Ubuntu 24=2E04<br>reports -fstack-clash-prote=
ction as unused with -c and in a link that<br>ends with the source file, bu=
t not in a link that ends with -lresolv=2E<br>Not tested on macOS itself=2E=
<br><br>Assisted-by: Claude Code:claude-opus-5-5<br>Change-Id: I5c2b3d0ff3b=
9a8bbbfe605b2805b9af178c84d9a<br>Signed-off-by: Aravind O R &lt;aravindor@g=
mail=2Ecom&gt;<br>Acked-by: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&g=
t;<br>Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2410<br>Messag=
e-Id: &lt;20261209125630=2E3997-1-gert@greenie=2Emuc=2Ede&gt;<br>URL: https=
://www=2Email-archive=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/msg4256=
2=2Ehtml<br>Signed-off-by: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>=
---<br>M configure=2Eac<br>1 file changed, 17 insertions(+), 8 deletions(-)=
<br><br></pre><pre class=3D"blocks" style=3D"font-family: monospace,monospa=
ce; white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/ope=
nvpn refs/changes/10/2410/3</pre><pre style=3D"font-family: monospace,monos=
pace; white-space: pre-wrap;"><span>diff --git a/configure=2Eac b/configure=
=2Eac</span><br><span>index 2a9efc3=2E=2E803498d 100644</span><br><span>---=
 a/configure=2Eac</span><br><span>+++ b/configure=2Eac</span><br><span>@@ -=
1293,12 +1293,17 @@</span><br><span> # fortified libc functions still compi=
les and links with -Werror, as in</span><br><span> # ACL_CHECK_ADD_COMPILE_=
FLAGS, and without any output on stderr: with</span><br><span> # ac_c_werro=
r_flag set (as AC_LANG_WERROR does, but only for this test),</span><br><spa=
n style=3D"color: hsl(0, 100%, 40%);">-# AC_LINK_IFELSE fails on such outpu=
t=2E That catches linker warnings, which</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-# -Werror does not turn into errors (GNU ld and lld only=
 warn about an</span><br><span style=3D"color: hsl(0, 100%, 40%);">-# unkno=
wn -z option)=2E If the user&#39;s flags alone make the program warn,</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-# nothing is added=2E The a=
ccepted flags go in front of CFLAGS and LDFLAGS,</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-# so a choice made there by the user (e=2Eg=2E -=
fno-stack-protector or</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-# -Wl,-z,lazy) takes precedence=2E</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+# AC_COMPILE_IFELSE and AC_LINK_IFELSE fail on such output=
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
<div style=3D"display:none"> Gerrit-PatchSet: 3 </div>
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
<div style=3D"display:none"> Gerrit-Reviewer: R=C4=83zv=
an Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none=
"> Gerrit-Reviewer: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2En=
et&gt; </div>

</body></html>
--gbXjldiTpeM=--


--===============4082069145743553597==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============4082069145743553597==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============4082069145743553597==--

