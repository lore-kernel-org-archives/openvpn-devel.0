Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1144606A31F
	for <openvpn-devel@archiver.kernel.org>; Sun,  6 Dec 2026 15:33:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=FobqbdIX;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=aMKdlvIV;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=RxUKrHWN;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=QybeLiyW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=s/4TQTn2xiJZUXSHe5h5I4mob/OTYxh8b1QxnYYTZN4=; b=FobqbdIXJ/JKzJxQ0UTdicnMyX
	7MrvsE5bzZoS6pdmxO6xJtLFHD715WElJVUalv9MrslnuYKuANawh0qh0ORorOj5b/Ejl7xfSEvCg
	qMssLOAGSBiFH/5WtbPPEB0jiDTpKGupBUNSxUD+Ms5RkOX4pT9fcDM7K2N6ieeGSCNY=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xaEEz-000000007yC-1MK9;
	Sun, 06 Dec 2026 15:33:29 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xaEEx-000000007y5-1rCe
 for openvpn-devel@lists.sourceforge.net;
 Sun, 06 Dec 2026 15:33:27 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:To:Date:From
 :Sender:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=WdxS2PG0mx/A1YufKPZc3cI2V8P8kG7bfpkuvyBZJHE=; b=aMKdlvIVGrvsgUZgpKiEx3FRwp
 Yh502qcvnqhlwoH5cHxJGvk8GGbOTV7ZXkrN/RoRcTnkZGb9NcEaXBV0TQFQcrFVOjkwLpsnXpm+6
 Dyt7H7uLNW6GtSwZSzTQOeJ07HaLl/17o6pXdSUkCzZcxTjwJgZeKarAbpZKkXbaDkDQ=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:To:Date:From:Sender:Cc:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=WdxS2PG0mx/A1YufKPZc3cI2V8P8kG7bfpkuvyBZJHE=; b=RxUKrHWNtljXwCNokcoiN18FMZ
 wAIzUZaBHR0xNKhdvq+XMeCyDEh54dJqIbZO+QRvwytrzFsrDlLxt4buA/S8NdZOe5h8FAHEjnqBs
 9d+U6EvbdprFVqc+ceX9mhWxN5EzoKxnIMp29ToZ72mg51CJEX27WZRQS2Fii0Eyluog=;
Received: from mail-wm1-f42.google.com ([209.85.128.42])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xaEEv-0000000087I-2YGA for openvpn-devel@lists.sourceforge.net;
 Sun, 06 Dec 2026 15:33:26 +0000
Received: by mail-wm1-f42.google.com with SMTP id
 5b1f17b1804b1-4bb64c99d2fso22204375e9.3
 for <openvpn-devel@lists.sourceforge.net>;
 Sun, 06 Dec 2026 07:33:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796571199; x=1797175999; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:to
 :date:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=WdxS2PG0mx/A1YufKPZc3cI2V8P8kG7bfpkuvyBZJHE=;
 b=QybeLiyWDBJ3X0DI36erTnw5JHDnD3ChpiHftDoocMQn0e3DJn7wFn+oJQIbZmhzZT
 kzj3R7rPvULHfFMr24M4uvqxv2vPpSNLDM5zSHPoNQSobuKrIOyAXS13BrY7VsmI3i8Z
 x5zoF52GYdiBYmMFoJfcTGQqMdYeaU2/AfgPxB7zyd2UgTPFXqpBA12I558HpP+puq35
 cSq2N9GApPvo5oeHSEQV6AoSrA+esM34q1ZgLbMe4rUzDyvyPh6LJM8RuQ38eddAM5Wc
 rj1feyoNA62nlCjxSWZJFp6vCIPeuDEBA7bllTNatfswv65Tf8LzButbCXRpuP3JQmgK
 GwhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796571199; x=1797175999;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:to
 :date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=WdxS2PG0mx/A1YufKPZc3cI2V8P8kG7bfpkuvyBZJHE=;
 b=YhyZDkZbYmNsSQ49IpBE+9fymVIByg19JLDGTKzgS10tnYPqOXZw2V1g02YZhrGF73
 QNCjUKGaBvn/1fSvV5kNTcqtFF2z9KyC73/aCeVpHcQNMG6uf+wXJ9nsdxorMLrNHc0z
 6uGNGX0ROQZtCxGfEsgY9jZqtv+ueUc/2PDbR8AiK2TrlB+W7pYAt/1PlBq+Wvv8hRdk
 SZQN0jheyRX1aGYQvrpIdLugPBG/HFLVpdCnCecBqDx/vVjH8SLQXIqOeZBSClbeJ77m
 DTFk5oriTWV0TiIKk2SPitVkKn9xcCFxi4Sb09vuontfG83I2I/QP1oFYddnqlhJflWc
 EM+g==
X-Gm-Message-State: APuU4Z+HwgpIRXJ0IiR2WlcE2fZRIZ6C+8zlLfj5iBFhEm35FhwAhje9
 /6ZSMucx3nVFdceHbm9W8kd60s6BF08Cfm56i2tIip6C0MWbD+xAQepV+EMdAPOLbiuSW/0yuOf
 /Eq5c2hdnGAKyYWmwC9uImNwR+IiPCpYOzHqEmv6+X65GmoLEl53UMUqxmh+K4J6OoR+ZbW36h2
 4v0VPKmQ==
X-Gm-Gg: AZFdTZcsIk6BYda+JvBNOY0QgkicMW4yK08D5uqP+pz0E09JBYxjJYSgIzyzFc9KXe9
 VgUxIH2WKYkRA08XLfo1Zafz84LwHBTf1Cqon2QAMofXDlTP+jLlRT4Eb0maGjhYklSOTL4WaDB
 pSSX82fJb+E+CSH3jloIqXs7SUCaoGRGQlg1sr8wLmEcfnTqs1DI3DQPyho83GjpHkcXOJQa/Xu
 gX0HtzvqFwxk9Xb/WxYFHSFIkKUqhCKg+C6pR6Cfrdb6ZEKMk/ViCd6PlhTDzugqnbIfhP2/dYB
 XRl1EQf97mzgUritkhC8v7nF2lNq7W+TPm8HDKSS/aAhO5475rAqIjgf4y2I9iVHnzV3fzeyUyO
 bsaOY5rmaxAxm5hV/xDQgvrZSNuMCuXFe0e/XWWiKWlWhJOpSjtLTeXAuCk0ki73nzvOoRMEflW
 fOvOMzx2aydTpl4JAM+1CBAEzZn+kzsxTBDdFHt3Crte1Tcb0cFSDibh3vR90IfqvMcfjuydTHU
 At+B3Br3fyXLLu0wpAc4UaghPaEEPjApy9JSvWfN601XHaeP4ZuBlHt1CqYz1XvVWzFd5pk/09l
 RYEK26RcguT1GB9l4mqHFBFCTy700U8rbLHthk3AhOPmnSnPzWUxDR6JeIM0Cv3xHIhf++e4N4S
 acftaYzyjyiIotkG/fKPDMw9Fo2Im6wnSsyiJVageYAkRJ9Fn8FlyYs55ikm8y+qgTAnpBQ1A3M
 IDpQzlY2MZTgQKAQ==
X-Received: by 2002:a05:600c:3b8a:b0:4a2:1a:a129 with SMTP id
 5b1f17b1804b1-4bbeb8de4c3mr159757875e9.35.1796571198723; 
 Sun, 06 Dec 2026 07:33:18 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbf17364a9sm86866195e9.1.2026.12.06.07.33.18
 for <openvpn-devel@lists.sourceforge.net>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 07:33:18 -0800 (PST)
X-Google-Original-From: "Aravind O R (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sun, 6 Dec 2026 15:33:18 +0000
To: openvpn-devel <openvpn-devel@lists.sourceforge.net>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I5c2b3d0ff3b9a8bbbfe605b2805b9af178c84d9a
X-Gerrit-Change-Number: 2410
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2410?usp=email>
X-Gerrit-Commit: 0fb05d445b4cffc9f9d9731cd7ef44b3aaed6cd2
References: <gerrit.1796571151000.I5c2b3d0ff3b9a8bbbfe605b2805b9af178c84d9a@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2NTcxMTUxMDAwLkk1YzJiM2QwZmYzYjlhOGJiYmZlNjA1YjI4MDViOWFmMTc4Yzg0ZDlhQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <ec162c8887c63f9680bad51b176e3661210784ce-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xaEEv-0000000087I-2YGA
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
Reply-To: aravindor@gmail.com, openvpn-devel@lists.sourceforge.net
Cc: "Aravind O R \(Code Review\)" <gerrit@openvpn.net>
Content-Type: multipart/mixed; boundary="===============0728381162106939760=="
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============0728381162106939760==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="sysgY2VUdVo="; charset=UTF-8

--sysgY2VUdVo=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Frank Lichtenheld, Gert=
 Doering, openvpn-devel=2E

Hello openvpn-devel,

I'd like you to do a code=
 review=2E
Please visit

    https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/241=
0?usp=3Demail

to review the following change=2E


Change subject: configur=
e: compile the hardening flag test with -c first
=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

configure: compile the hardening flag=
 test with -c first

Since fe4f98d8 ("configure: add compiler and linker ha=
rdening flags"),
the macos-15 builds on GitHub Actions fail with --enable-w=
error:

  clang: error: argument unused during compilation:
  '-fstack-clas=
h-protection' [-Werror,-Wunused-command-line-argument]

configure added -fs=
tack-clash-protection there because its test program
is compiled and linked=
 in one step, and Apple clang 17 on macOS 15 does
not complain about the op=
tion that way=2E The build compiles each file
with -c, and then it reports =
the option as unused: clang only applies
stack clash protection to Linux, F=
reeBSD and Fuchsia targets=2E

Compile the test program with -c first and l=
ink it afterwards, so a
flag is only added if both steps succeed without ou=
tput on stderr=2E The
program is written once with AC_LANG_CONFTEST, and AC=
_COMPILE_IFELSE
and AC_LINK_IFELSE both use it=2E

Tested on x86_64 Linux o=
nly=2E With gcc and clang, configure adds the
same flags as before=2E With =
a wrapper around clang that handles
-fstack-clash-protection the way Apple =
clang 17 did in the failing job
(silent when compiling and linking in one s=
tep, unused with -c), master
fails in src/compat with the same four errors,=
 and with this patch
configure leaves the flag out and the --enable-werror =
build succeeds=2E
Not tested on macOS itself=2E

Assisted-by: Claude Code:c=
laude-opus-5-5
Change-Id: I5c2b3d0ff3b9a8bbbfe605b2805b9af178c84d9a
Signed-=
off-by: Aravind O R <aravindor@gmail=2Ecom>
---
M configure=2Eac
1 file cha=
nged, 15 insertions(+), 8 deletions(-)



  git pull ssh://gerrit=2Eopenvpn=
=2Enet:29418/openvpn refs/changes/10/2410/1

diff --git a/configure=2Eac b/=
configure=2Eac
index 2a9efc3=2E=2E72968ea 100644
--- a/configure=2Eac
+++ b=
/configure=2Eac
@@ -1293,12 +1293,15 @@
 # fortified libc functions still c=
ompiles and links with -Werror, as in
 # ACL_CHECK_ADD_COMPILE_FLAGS, and w=
ithout any output on stderr: with
 # ac_c_werror_flag set (as AC_LANG_WERRO=
R does, but only for this test),
-# AC_LINK_IFELSE fails on such output=2E =
That catches linker warnings, which
-# -Werror does not turn into errors (G=
NU ld and lld only warn about an
-# unknown -z option)=2E If the user's fla=
gs alone make the program warn,
-# nothing is added=2E The accepted flags g=
o in front of CFLAGS and LDFLAGS,
-# so a choice made there by the user (e=
=2Eg=2E -fno-stack-protector or
-# -Wl,-z,lazy) takes precedence=2E
+# AC_C=
OMPILE_IFELSE and AC_LINK_IFELSE fail on such output=2E That catches
+# lin=
ker warnings, which -Werror does not turn into errors (GNU ld and lld
+# on=
ly warn about an unknown -z option)=2E The program is first compiled on
+# =
its own with -c, like the sources: Apple clang 17 on macOS 15 accepts
+# -f=
stack-clash-protection when it compiles and links in one step, but
+# with =
-c it warns that the argument is unused, and does nothing with it=2E
+# If =
the user's flags alone make the program warn, nothing is added=2E The
+# ac=
cepted flags go in front of CFLAGS and LDFLAGS, so a choice made there
+# b=
y the user (e=2Eg=2E -fno-stack-protector or -Wl,-z,lazy) takes precedence=
=2E
 AC_DEFUN([ACL_CHECK_ADD_HARDENING_FLAG], [
     AC_MSG_CHECKING([wheth=
er to add $2])
     old_hardening_flags=3D"$hardening_$1"
@@ -1309,7 +1312,=
8 @@
     CFLAGS=3D"-Werror $hardening_cflags $CFLAGS"
     LDFLAGS=3D"$har=
dening_ldflags $LDFLAGS"
     ac_c_werror_flag=3D"yes"
-    AC_LINK_IFELSE(=
[AC_LANG_SOURCE([[$3
+    hardening_ok=3D"no"
+    AC_LANG_CONFTEST([AC_LAN=
G_SOURCE([[$3
 #include <stdio=2Eh>
 #include <string=2Eh>
 int main(int ar=
gc, char **argv)
@@ -1318,7 +1322,10 @@
     snprintf(buf, sizeof(buf), "%s=
", argv[0]);
     memcpy(buf, argv[0], (size_t)argc);
     return buf[0];
-=
}]])], [hardening_ok=3D"yes"], [hardening_ok=3D"no"; hardening_$1=3D"$old_h=
ardening_flags"])
+}]])])
+    AC_COMPILE_IFELSE([], [AC_LINK_IFELSE([], [h=
ardening_ok=3D"yes"])])
+    rm -f conftest=2E$ac_ext
+    test "${hardenin=
g_ok}" =3D "yes" || hardening_$1=3D"$old_hardening_flags"
     AC_MSG_RESUL=
T([$hardening_ok])
     CFLAGS=3D"$old_cflags"
     LDFLAGS=3D"$old_ldflags=
"

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2410?usp=
=3Demail
To unsubscribe, or for help writing mail filters, visit https://ge=
rrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: newchange
Ge=
rrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I5c2b3d0ff3b9=
a8bbbfe605b2805b9af178c84d9a
Gerrit-Change-Number: 2410
Gerrit-PatchSet: 1
=
Gerrit-Owner: Aravind O R <aravindor@gmail=2Ecom>
Gerrit-Reviewer: Arne Sch=
wabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Frank Lichtenheld <frank=
@lichtenheld=2Ecom>
Gerrit-Reviewer: Gert Doering <gert@greenie=2Emuc=2Ede>=

Gerrit-Reviewer: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
G=
errit-Attention: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Ge=
rrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Attention:=
 Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit-Attention: Frank Lichtenheld=
 <frank@lichtenheld=2Ecom>

--sysgY2VUdVo=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Frank Lichtenheld, Gert Doering, openvp=
n-devel=2E </p>
<p>Aravind O R would like openvpn-devel to <strong>review</=
strong> this change=2E
</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/o=
penvpn/+/2410?usp=3Demail">View Change</a></p><pre class=3D"blocks" style=
=3D"font-family: monospace,monospace; white-space: pre-wrap;">configure: co=
mpile the hardening flag test with -c first<br><br>Since fe4f98d8 (&quot;co=
nfigure: add compiler and linker hardening flags&quot;),<br>the macos-15 bu=
ilds on GitHub Actions fail with --enable-werror:<br><br>  clang: error: ar=
gument unused during compilation:<br>  &#39;-fstack-clash-protection&#39; [=
-Werror,-Wunused-command-line-argument]<br><br>configure added -fstack-clas=
h-protection there because its test program<br>is compiled and linked in on=
e step, and Apple clang 17 on macOS 15 does<br>not complain about the optio=
n that way=2E The build compiles each file<br>with -c, and then it reports =
the option as unused: clang only applies<br>stack clash protection to Linux=
, FreeBSD and Fuchsia targets=2E<br><br>Compile the test program with -c fi=
rst and link it afterwards, so a<br>flag is only added if both steps succee=
d without output on stderr=2E The<br>program is written once with AC_LANG_C=
ONFTEST, and AC_COMPILE_IFELSE<br>and AC_LINK_IFELSE both use it=2E<br><br>=
Tested on x86_64 Linux only=2E With gcc and clang, configure adds the<br>sa=
me flags as before=2E With a wrapper around clang that handles<br>-fstack-c=
lash-protection the way Apple clang 17 did in the failing job<br>(silent wh=
en compiling and linking in one step, unused with -c), master<br>fails in s=
rc/compat with the same four errors, and with this patch<br>configure leave=
s the flag out and the --enable-werror build succeeds=2E<br>Not tested on m=
acOS itself=2E<br><br>Assisted-by: Claude Code:claude-opus-5-5<br>Change-Id=
: I5c2b3d0ff3b9a8bbbfe605b2805b9af178c84d9a<br>Signed-off-by: Aravind O R &=
lt;aravindor@gmail=2Ecom&gt;<br>---<br>M configure=2Eac<br>1 file changed, =
15 insertions(+), 8 deletions(-)<br><br></pre><pre class=3D"blocks" style=
=3D"font-family: monospace,monospace; white-space: pre-wrap;">git pull ssh:=
//gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/10/2410/1</pre><pre sty=
le=3D"font-family: monospace,monospace; white-space: pre-wrap;"><span>diff =
--git a/configure=2Eac b/configure=2Eac</span><br><span>index 2a9efc3=2E=2E=
72968ea 100644</span><br><span>--- a/configure=2Eac</span><br><span>+++ b/c=
onfigure=2Eac</span><br><span>@@ -1293,12 +1293,15 @@</span><br><span> # fo=
rtified libc functions still compiles and links with -Werror, as in</span><=
br><span> # ACL_CHECK_ADD_COMPILE_FLAGS, and without any output on stderr: =
with</span><br><span> # ac_c_werror_flag set (as AC_LANG_WERROR does, but o=
nly for this test),</span><br><span style=3D"color: hsl(0, 100%, 40%);">-# =
AC_LINK_IFELSE fails on such output=2E That catches linker warnings, which<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-# -Werror does not tur=
n into errors (GNU ld and lld only warn about an</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-# unknown -z option)=2E If the user&#39;s flags =
alone make the program warn,</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-# nothing is added=2E The accepted flags go in front of CFLAGS and L=
DFLAGS,</span><br><span style=3D"color: hsl(0, 100%, 40%);">-# so a choice =
made there by the user (e=2Eg=2E -fno-stack-protector or</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-# -Wl,-z,lazy) takes precedence=2E</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+# AC_COMPILE_IFELSE and A=
C_LINK_IFELSE fail on such output=2E That catches</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+# linker warnings, which -Werror does not tur=
n into errors (GNU ld and lld</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+# only warn about an unknown -z option)=2E The program is first c=
ompiled on</span><br><span style=3D"color: hsl(120, 100%, 40%);">+# its own=
 with -c, like the sources: Apple clang 17 on macOS 15 accepts</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+# -fstack-clash-protection when =
it compiles and links in one step, but</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+# with -c it warns that the argument is unused, and does=
 nothing with it=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
# If the user&#39;s flags alone make the program warn, nothing is added=2E =
The</span><br><span style=3D"color: hsl(120, 100%, 40%);">+# accepted flags=
 go in front of CFLAGS and LDFLAGS, so a choice made there</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+# by the user (e=2Eg=2E -fno-stack-p=
rotector or -Wl,-z,lazy) takes precedence=2E</span><br><span> AC_DEFUN([ACL=
_CHECK_ADD_HARDENING_FLAG], [</span><br><span>     AC_MSG_CHECKING([whether=
 to add $2])</span><br><span>     old_hardening_flags=3D&quot;$hardening_$1=
&quot;</span><br><span>@@ -1309,7 +1312,8 @@</span><br><span>     CFLAGS=3D=
&quot;-Werror $hardening_cflags $CFLAGS&quot;</span><br><span>     LDFLAGS=
=3D&quot;$hardening_ldflags $LDFLAGS&quot;</span><br><span>     ac_c_werror=
_flag=3D&quot;yes&quot;</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-    AC_LINK_IFELSE([AC_LANG_SOURCE([[$3</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    hardening_ok=3D&quot;no&quot;</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    AC_LANG_CONFTEST([AC_LANG_SOURCE([[=
$3</span><br><span> #include &lt;stdio=2Eh&gt;</span><br><span> #include &l=
t;string=2Eh&gt;</span><br><span> int main(int argc, char **argv)</span><br=
><span>@@ -1318,7 +1322,10 @@</span><br><span>     snprintf(buf, sizeof(buf=
), &quot;%s&quot;, argv[0]);</span><br><span>     memcpy(buf, argv[0], (siz=
e_t)argc);</span><br><span>     return buf[0];</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-}]])], [hardening_ok=3D&quot;yes&quot;], [hardenin=
g_ok=3D&quot;no&quot;; hardening_$1=3D&quot;$old_hardening_flags&quot;])</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+}]])])</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    AC_COMPILE_IFELSE([], [AC_LINK_=
IFELSE([], [hardening_ok=3D&quot;yes&quot;])])</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    rm -f conftest=2E$ac_ext</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    test &quot;${hardening_ok}&quot; =
=3D &quot;yes&quot; || hardening_$1=3D&quot;$old_hardening_flags&quot;</spa=
n><br><span>     AC_MSG_RESULT([$hardening_ok])</span><br><span>     CFLAGS=
=3D&quot;$old_cflags&quot;</span><br><span>     LDFLAGS=3D&quot;$old_ldflag=
s&quot;</span><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenv=
pn=2Enet/c/openvpn/+/2410?usp=3Demail">change 2410</a>=2E To unsubscribe, o=
r for help writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=
=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"=
http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemty=
pe=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https:=
//gerrit=2Eopenvpn=2Enet/c/openvpn/+/2410?usp=3Demail"/><meta itemprop=3D"n=
ame" content=3D"View Change"/></div></div>

<div style=3D"display:none"> Ge=
rrit-MessageType: newchange </div>
<div style=3D"display:none"> Gerrit-Proj=
ect: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master </di=
v>
<div style=3D"display:none"> Gerrit-Change-Id: I5c2b3d0ff3b9a8bbbfe605b2=
805b9af178c84d9a </div>
<div style=3D"display:none"> Gerrit-Change-Number: =
2410 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 1 </div>
<div sty=
le=3D"display:none"> Gerrit-Owner: Aravind O R &lt;aravindor@gmail=2Ecom&gt=
; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arn=
e-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Revi=
ewer: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=
=3D"display:none"> Gerrit-Reviewer: Gert Doering &lt;gert@greenie=2Emuc=2Ed=
e&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: openvpn-devel &l=
t;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:=
none"> Gerrit-Attention: openvpn-devel &lt;openvpn-devel@lists=2Esourceforg=
e=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schw=
abe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> =
Gerrit-Attention: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div =
style=3D"display:none"> Gerrit-Attention: Frank Lichtenheld &lt;frank@licht=
enheld=2Ecom&gt; </div>

</body></html>
--sysgY2VUdVo=--


--===============0728381162106939760==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============0728381162106939760==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============0728381162106939760==--

