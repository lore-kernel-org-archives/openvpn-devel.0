Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15F1D606A31F
	for <openvpn-devel@archiver.kernel.org>; Sun,  6 Dec 2026 15:32:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=U42XurX1;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=ASbzf+jM;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Vg/GHj1t;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=e32h6rqA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=+1g3kfEdoLYPoLXVKqEVq5owEpbdpFZjrRLwOlEhj+8=; b=U42XurX1n1GIl9uEbm1NkqROzc
	tivFb85rZCPdgVB/e+bFBKCfUYlJTH6eSKPOcjox4iNsMLO/PM6qGlD4yqT1lt8j8gjGC7FYxAECe
	sf740A7g3SgxqjVhVGW9cKrAWZDsKcP8hnkQM7MDGLOLi+EGyVkeeZE2zwYV86d+BkXU=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xaEEI-000000007va-0gsM;
	Sun, 06 Dec 2026 15:32:46 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xaEEG-000000007vU-2R7K
 for openvpn-devel@lists.sourceforge.net;
 Sun, 06 Dec 2026 15:32:44 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=OXDsjXLCfv2tVNBkb6pYuUpFLXYR/SHNmEs7fO+Heg4=; b=ASbzf+jMboyy997v/rYgkIAN9Y
 SidOd/Y1fyotwt3g6DxJ4ZD0WEytP+3BRAPwjGz5wUiGa4lBaIauOYKhWeu+uxg1BDvDa8odedAxm
 OQ06XGXGqF7KGPLIeI0jdctOYnWovaxU/iln9vtJHBe8ETg00dHEJyTJnKTu9aTC+SlU=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=OXDsjXLCfv2tVNBkb6pYuUpFLXYR/SHNmEs7fO+Heg4=; b=Vg/GHj1tygSbrNOQEe/Wb7MHol
 WJ8UlRtvQ34j/3HtXPqaNcNoxC6GiJTqguvupSSFmwRGj13lAIhJlE9rD9a7yuSN7Dh77Vch+P3oo
 00OwsR5rrE6hmgRckgil7uIew6LzK1Cd1DC0PriQhWOxlLQ+c4/NMDhYuKq0xnSPxJlE=;
Received: from mail-wr1-f54.google.com ([209.85.221.54])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xaEEE-0000000086V-3Cbn for openvpn-devel@lists.sourceforge.net;
 Sun, 06 Dec 2026 15:32:44 +0000
Received: by mail-wr1-f54.google.com with SMTP id
 ffacd0b85a97d-4ad6219f7d8so2110851f8f.0
 for <openvpn-devel@lists.sourceforge.net>;
 Sun, 06 Dec 2026 07:32:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796571156; x=1797175956; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=OXDsjXLCfv2tVNBkb6pYuUpFLXYR/SHNmEs7fO+Heg4=;
 b=e32h6rqAwJjNkKG6rX7NrvA3qV26RiweevkcxFabHpz2IVjFN3AqtLkK+xGq+ibJzj
 znEar93rf4bV4ZlX3UhK+aaLheYQyeNbxpqHCv3rNcExTCutLRi/hcfM9XgFEyfyu54R
 gO3FB9e27UN7EhrXNNk2xlUUbrrFj5Wwaj7SN5BHdRjfMjAGfxxhWDGJhP9PNgWvIlbh
 Zs28SUckA1H/0yTfzD98U6U4OCo8k6STG3IPf8feEA+VtcT3299L3nKJkDkGnuD+nPgj
 srWKMd7K9AGSXK0LIQ4QcTYHSs9Zu4Hu0JMd9wFo3QwrYIkgA/zKHFoqC61g7JgVmkSs
 lhCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796571156; x=1797175956;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=OXDsjXLCfv2tVNBkb6pYuUpFLXYR/SHNmEs7fO+Heg4=;
 b=qEHZiEXFLPLMnVai0rKzey+vrZ5ZgGaT5zNLruHxTeXLzm7ameNILBwxhYrfzePJ7e
 eQUwTFbk5sJNysQ/A5B3NxK94cq0QBMWSlOFEW+t0Amx4+qysnZ+5Jce0RdJVgHY2X1w
 PwZkLhDmNRTBMSaeeIWBSJcMasc0hlqWONXDGfLS0i8L/r3L3E1ESi5WPVDziiOmgahM
 qH88td9l1ZgAFAunELUdaLDmpuMWa6WntnyJsNUNJtUySr4eO2LTyVhN+fBSJwCMnvVn
 EsF/7PVenwu5qJehgcCPv7F3tlRrVbvmitIaZAm6DmBYJrCrImEhg2ylVF1GaQr+qs6q
 LP5A==
X-Gm-Message-State: APuU4Z8VwMFvwUkRWgaLrYqXxa6ZUBj/kYirXhM1a8HMzHBjd2f1mwDD
 flddeao0vNNFTs8IuPE7TDxvTWySCfEdLNS4BwY8hlpeV4yq95X9xQ+rIsvePfCGCey9RriWvq+
 CLaHxlfIzYZZj3DD0yiBg/s4d+zgvyPn4j5DkMxape8cGttd8jG9vv9krcRbLrkvBKm9e
X-Gm-Gg: AZFdTZdSNHb/7DfDrcej22ZTb3hdHcrEOkYssuvtqOs+33s63Rxea9HtXFkxhd70XSj
 Fd/I/7jIMy93Q7FJkoAPDDD3use6VSDBRJqN6B4AN2IuEfOM2G5u/mtshjO3vNmeBTfxZ2gVU+X
 /P3D+FYbT7R13+pF8RQN+2zoCd2AZZkhkgBlpVu9VUGDwZlzX/TPrrq0+qH75O2Zg+0/GKQUKnI
 druCSABWPkCuFz7Qje/xn8B7rpumhPgNcX1PqU/2Tu7BV5MN/PBItLY+FXHdtMlzo0kDs3O7z7K
 vqOe8ArQ5i4SN4XM3bai0kN34JNNAwIrr/kHnE/zGr5jon73wMuhFETCgsQ+XHgI50tZYOg4IOv
 2BccyvSAGg0cGI0sDq0ijsenFZHMwEThYKmn2Q0UoOpW9p9xopUp0P2ekUjUjoy1u50QgM2LvVg
 KljenkEdmsgIQBxEs+HfXZqPZyGIqFJTx49Tk5rhh/688BhdDdaWaiSSROJZJcVbpA5AvehyooN
 Cc279mqMokoYYNJLmGR8XzHjkBdvqrgQLGdJVy1HuOpX07Rh8mNjRiaN/pldQgMTZzu1mvcdQCj
 60DGXNLR0kQvaWjve8hOmnVejpCLkSh/PhCRli7exAD477yUP5VAKoG9zXYTcvr5GpiUw4yxWWb
 COXFPGdQQNpBfC+jOwVjkmQO048/Dw9PL7/jqotQy3DE0E8vT51FXmzSv1o65Pb7pA2W+FnT39R
 dNYByY+y7mEjo0og==
X-Received: by 2002:a05:600c:a106:b0:4bb:e92c:f0eb with SMTP id
 5b1f17b1804b1-4bbeb8cfb4bmr121536675e9.17.1796571155611; 
 Sun, 06 Dec 2026 07:32:35 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d174ef2372sm18393136f8f.59.2026.12.06.07.32.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 07:32:35 -0800 (PST)
X-Google-Original-From: "Aravind O R (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sun, 6 Dec 2026 15:32:32 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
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
Message-ID: <c8fba03e14f4ba3f4a7f1cd275af1b485ac04046-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xaEEE-0000000086V-3Cbn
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
 openvpn-devel@lists.sourceforge.net
Cc: "Aravind O R \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============1348805060728649145=="
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1348805060728649145==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="n9ohQdnuNQ4="; charset=UTF-8

--n9ohQdnuNQ4=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2410?usp=3Demail

to review the following change=2E
=


Change subject: configure: compile the hardening flag test with -c first
=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

configure: co=
mpile the hardening flag test with -c first

Since fe4f98d8 ("configure: ad=
d compiler and linker hardening flags"),
the macos-15 builds on GitHub Acti=
ons fail with --enable-werror:

  clang: error: argument unused during comp=
ilation:
  '-fstack-clash-protection' [-Werror,-Wunused-command-line-argume=
nt]

configure added -fstack-clash-protection there because its test progra=
m
is compiled and linked in one step, and Apple clang 17 on macOS 15 does
n=
ot complain about the option that way=2E The build compiles each file
with =
-c, and then it reports the option as unused: clang only applies
stack clas=
h protection to Linux, FreeBSD and Fuchsia targets=2E

Compile the test pro=
gram with -c first and link it afterwards, so a
flag is only added if both =
steps succeed without output on stderr=2E The
program is written once with =
AC_LANG_CONFTEST, and AC_COMPILE_IFELSE
and AC_LINK_IFELSE both use it=2E

=
Tested on x86_64 Linux only=2E With gcc and clang, configure adds the
same =
flags as before=2E With a wrapper around clang that handles
-fstack-clash-p=
rotection the way Apple clang 17 did in the failing job
(silent when compil=
ing and linking in one step, unused with -c), master
fails in src/compat wi=
th the same four errors, and with this patch
configure leaves the flag out =
and the --enable-werror build succeeds=2E
Not tested on macOS itself=2E

As=
sisted-by: Claude Code:claude-opus-5-5
Change-Id: I5c2b3d0ff3b9a8bbbfe605b2=
805b9af178c84d9a
Signed-off-by: Aravind O R <aravindor@gmail=2Ecom>
---
M c=
onfigure=2Eac
1 file changed, 15 insertions(+), 8 deletions(-)



  git pul=
l ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/10/2410/1

diff -=
-git a/configure=2Eac b/configure=2Eac
index 2a9efc3=2E=2E72968ea 100644
--=
- a/configure=2Eac
+++ b/configure=2Eac
@@ -1293,12 +1293,15 @@
 # fortifie=
d libc functions still compiles and links with -Werror, as in
 # ACL_CHECK_=
ADD_COMPILE_FLAGS, and without any output on stderr: with
 # ac_c_werror_fl=
ag set (as AC_LANG_WERROR does, but only for this test),
-# AC_LINK_IFELSE =
fails on such output=2E That catches linker warnings, which
-# -Werror does=
 not turn into errors (GNU ld and lld only warn about an
-# unknown -z opti=
on)=2E If the user's flags alone make the program warn,
-# nothing is added=
=2E The accepted flags go in front of CFLAGS and LDFLAGS,
-# so a choice ma=
de there by the user (e=2Eg=2E -fno-stack-protector or
-# -Wl,-z,lazy) take=
s precedence=2E
+# AC_COMPILE_IFELSE and AC_LINK_IFELSE fail on such output=
=2E That catches
+# linker warnings, which -Werror does not turn into error=
s (GNU ld and lld
+# only warn about an unknown -z option)=2E The program i=
s first compiled on
+# its own with -c, like the sources: Apple clang 17 on=
 macOS 15 accepts
+# -fstack-clash-protection when it compiles and links in=
 one step, but
+# with -c it warns that the argument is unused, and does no=
thing with it=2E
+# If the user's flags alone make the program warn, nothin=
g is added=2E The
+# accepted flags go in front of CFLAGS and LDFLAGS, so a=
 choice made there
+# by the user (e=2Eg=2E -fno-stack-protector or -Wl,-z,=
lazy) takes precedence=2E
 AC_DEFUN([ACL_CHECK_ADD_HARDENING_FLAG], [
     =
AC_MSG_CHECKING([whether to add $2])
     old_hardening_flags=3D"$hardening=
_$1"
@@ -1309,7 +1312,8 @@
     CFLAGS=3D"-Werror $hardening_cflags $CFLAGS=
"
     LDFLAGS=3D"$hardening_ldflags $LDFLAGS"
     ac_c_werror_flag=3D"yes=
"
-    AC_LINK_IFELSE([AC_LANG_SOURCE([[$3
+    hardening_ok=3D"no"
+    AC=
_LANG_CONFTEST([AC_LANG_SOURCE([[$3
 #include <stdio=2Eh>
 #include <string=
=2Eh>
 int main(int argc, char **argv)
@@ -1318,7 +1322,10 @@
     snprintf=
(buf, sizeof(buf), "%s", argv[0]);
     memcpy(buf, argv[0], (size_t)argc);=

     return buf[0];
-}]])], [hardening_ok=3D"yes"], [hardening_ok=3D"no"; =
hardening_$1=3D"$old_hardening_flags"])
+}]])])
+    AC_COMPILE_IFELSE([], =
[AC_LINK_IFELSE([], [hardening_ok=3D"yes"])])
+    rm -f conftest=2E$ac_ext=

+    test "${hardening_ok}" =3D "yes" || hardening_$1=3D"$old_hardening_fl=
ags"
     AC_MSG_RESULT([$hardening_ok])
     CFLAGS=3D"$old_cflags"
     L=
DFLAGS=3D"$old_ldflags"

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2410?usp=3Demail
To unsubscribe, or for help writing mail filte=
rs, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-Messa=
geType: newchange
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Chan=
ge-Id: I5c2b3d0ff3b9a8bbbfe605b2805b9af178c84d9a
Gerrit-Change-Number: 2410=

Gerrit-PatchSet: 1
Gerrit-Owner: Aravind O R <aravindor@gmail=2Ecom>
Gerri=
t-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-de=
vel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwab=
e <arne-openvpn@rfc2549=2Eorg>

--n9ohQdnuNQ4=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Aravind O R would like Arne S=
chwabe to <strong>review</strong> this change=2E
</p><p><a href=3D"https://=
gerrit=2Eopenvpn=2Enet/c/openvpn/+/2410?usp=3Demail">View Change</a></p><pr=
e class=3D"blocks" style=3D"font-family: monospace,monospace; white-space: =
pre-wrap;">configure: compile the hardening flag test with -c first<br><br>=
Since fe4f98d8 (&quot;configure: add compiler and linker hardening flags&qu=
ot;),<br>the macos-15 builds on GitHub Actions fail with --enable-werror:<b=
r><br>  clang: error: argument unused during compilation:<br>  &#39;-fstack=
-clash-protection&#39; [-Werror,-Wunused-command-line-argument]<br><br>conf=
igure added -fstack-clash-protection there because its test program<br>is c=
ompiled and linked in one step, and Apple clang 17 on macOS 15 does<br>not =
complain about the option that way=2E The build compiles each file<br>with =
-c, and then it reports the option as unused: clang only applies<br>stack c=
lash protection to Linux, FreeBSD and Fuchsia targets=2E<br><br>Compile the=
 test program with -c first and link it afterwards, so a<br>flag is only ad=
ded if both steps succeed without output on stderr=2E The<br>program is wri=
tten once with AC_LANG_CONFTEST, and AC_COMPILE_IFELSE<br>and AC_LINK_IFELS=
E both use it=2E<br><br>Tested on x86_64 Linux only=2E With gcc and clang, =
configure adds the<br>same flags as before=2E With a wrapper around clang t=
hat handles<br>-fstack-clash-protection the way Apple clang 17 did in the f=
ailing job<br>(silent when compiling and linking in one step, unused with -=
c), master<br>fails in src/compat with the same four errors, and with this =
patch<br>configure leaves the flag out and the --enable-werror build succee=
ds=2E<br>Not tested on macOS itself=2E<br><br>Assisted-by: Claude Code:clau=
de-opus-5-5<br>Change-Id: I5c2b3d0ff3b9a8bbbfe605b2805b9af178c84d9a<br>Sign=
ed-off-by: Aravind O R &lt;aravindor@gmail=2Ecom&gt;<br>---<br>M configure=
=2Eac<br>1 file changed, 15 insertions(+), 8 deletions(-)<br><br></pre><pre=
 class=3D"blocks" style=3D"font-family: monospace,monospace; white-space: p=
re-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/=
10/2410/1</pre><pre style=3D"font-family: monospace,monospace; white-space:=
 pre-wrap;"><span>diff --git a/configure=2Eac b/configure=2Eac</span><br><s=
pan>index 2a9efc3=2E=2E72968ea 100644</span><br><span>--- a/configure=2Eac<=
/span><br><span>+++ b/configure=2Eac</span><br><span>@@ -1293,12 +1293,15 @=
@</span><br><span> # fortified libc functions still compiles and links with=
 -Werror, as in</span><br><span> # ACL_CHECK_ADD_COMPILE_FLAGS, and without=
 any output on stderr: with</span><br><span> # ac_c_werror_flag set (as AC_=
LANG_WERROR does, but only for this test),</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-# AC_LINK_IFELSE fails on such output=2E That catches =
linker warnings, which</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-# -Werror does not turn into errors (GNU ld and lld only warn about an</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-# unknown -z option)=2E I=
f the user&#39;s flags alone make the program warn,</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-# nothing is added=2E The accepted flags go=
 in front of CFLAGS and LDFLAGS,</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-# so a choice made there by the user (e=2Eg=2E -fno-stack-protec=
tor or</span><br><span style=3D"color: hsl(0, 100%, 40%);">-# -Wl,-z,lazy) =
takes precedence=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
# AC_COMPILE_IFELSE and AC_LINK_IFELSE fail on such output=2E That catches<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+# linker warnings, w=
hich -Werror does not turn into errors (GNU ld and lld</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+# only warn about an unknown -z option)=
=2E The program is first compiled on</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+# its own with -c, like the sources: Apple clang 17 on mac=
OS 15 accepts</span><br><span style=3D"color: hsl(120, 100%, 40%);">+# -fst=
ack-clash-protection when it compiles and links in one step, but</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+# with -c it warns that the ar=
gument is unused, and does nothing with it=2E</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+# If the user&#39;s flags alone make the program =
warn, nothing is added=2E The</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+# accepted flags go in front of CFLAGS and LDFLAGS, so a choice m=
ade there</span><br><span style=3D"color: hsl(120, 100%, 40%);">+# by the u=
ser (e=2Eg=2E -fno-stack-protector or -Wl,-z,lazy) takes precedence=2E</spa=
n><br><span> AC_DEFUN([ACL_CHECK_ADD_HARDENING_FLAG], [</span><br><span>   =
  AC_MSG_CHECKING([whether to add $2])</span><br><span>     old_hardening_f=
lags=3D&quot;$hardening_$1&quot;</span><br><span>@@ -1309,7 +1312,8 @@</spa=
n><br><span>     CFLAGS=3D&quot;-Werror $hardening_cflags $CFLAGS&quot;</sp=
an><br><span>     LDFLAGS=3D&quot;$hardening_ldflags $LDFLAGS&quot;</span><=
br><span>     ac_c_werror_flag=3D&quot;yes&quot;</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-    AC_LINK_IFELSE([AC_LANG_SOURCE([[$3</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    hardening_ok=3D&quot;no&=
quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    AC_LANG_CO=
NFTEST([AC_LANG_SOURCE([[$3</span><br><span> #include &lt;stdio=2Eh&gt;</sp=
an><br><span> #include &lt;string=2Eh&gt;</span><br><span> int main(int arg=
c, char **argv)</span><br><span>@@ -1318,7 +1322,10 @@</span><br><span>    =
 snprintf(buf, sizeof(buf), &quot;%s&quot;, argv[0]);</span><br><span>     =
memcpy(buf, argv[0], (size_t)argc);</span><br><span>     return buf[0];</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-}]])], [hardening_ok=3D&q=
uot;yes&quot;], [hardening_ok=3D&quot;no&quot;; hardening_$1=3D&quot;$old_h=
ardening_flags&quot;])</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+}]])])</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    AC_COM=
PILE_IFELSE([], [AC_LINK_IFELSE([], [hardening_ok=3D&quot;yes&quot;])])</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    rm -f conftest=2E$a=
c_ext</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    test &quot=
;${hardening_ok}&quot; =3D &quot;yes&quot; || hardening_$1=3D&quot;$old_har=
dening_flags&quot;</span><br><span>     AC_MSG_RESULT([$hardening_ok])</spa=
n><br><span>     CFLAGS=3D&quot;$old_cflags&quot;</span><br><span>     LDFL=
AGS=3D&quot;$old_ldflags&quot;</span><br></pre><p>To view, visit <a href=3D=
"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2410?usp=3Demail">change 2410</=
a>=2E To unsubscribe, or for help writing mail filters, visit <a href=3D"ht=
tps://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div =
itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope item=
prop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=
=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2410?usp=3Demai=
l"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<div sty=
le=3D"display:none"> Gerrit-MessageType: newchange </div>
<div style=3D"dis=
play:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Ger=
rit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: I5=
c2b3d0ff3b9a8bbbfe605b2805b9af178c84d9a </div>
<div style=3D"display:none">=
 Gerrit-Change-Number: 2410 </div>
<div style=3D"display:none"> Gerrit-Patc=
hSet: 1 </div>
<div style=3D"display:none"> Gerrit-Owner: Aravind O R &lt;a=
ravindor@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewe=
r: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"dis=
play:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=
=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwa=
be &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>

</body></html>
--n9ohQdnuNQ4=--


--===============1348805060728649145==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============1348805060728649145==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============1348805060728649145==--

