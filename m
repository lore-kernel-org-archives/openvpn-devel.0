Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 698BF606A31D
	for <openvpn-devel@archiver.kernel.org>; Wed,  9 Dec 2026 12:56:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=KkRgMAL/;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=PtlHHcF8;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=DV450InE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=+lP0M3+8oencj1IVh+iBou3yWBoPTkLfGOr8fVsQnIM=; b=KkRgMAL/j3H65i
	9CASCUmG+zGajJyTCkvmCdaeQ9SWa75b9pBatXvtWWyjKToXRjtFIkhCHRKmShkx5rEVtYPnaTf3l
	z8IxWvolpqWnZ6bYNXdYa3aQhAkvdMho0nL++5TglnSFDZOnyeOu6c0vj5wF95mTmiRZUv+GeE9y1
	TR0=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xbHDt-000000006dY-2o2e;
	Wed, 09 Dec 2026 12:56:41 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@blue4.greenie.muc.de>)
 id 1xbHDr-000000006dH-2OIv for openvpn-devel@lists.sourceforge.net;
 Wed, 09 Dec 2026 12:56:39 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=QtVN0GjWPFOYWc2RxfF6IFj6p+46PBljArGFxK2iFs0=; b=PtlHHcF8WxUMryUbmA9IpxNPfi
 +JUvXg8L8WP1kmpLEzwM65GsZIB/MVEsSalYz8F8aMfQBPx9h+5C/U2cnIs2TTpnzVuaXrTiITXjz
 MQxyNt+Qb8PtarO10+9ypVY4KGMsTf9J0LVHUN4YUPy3XNkAez7Avf1poEWMwKD1stHs=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=QtVN0GjWPFOYWc2RxfF6IFj6p+46PBljArGFxK2iFs0=; b=DV450InEkPI2/6i2EXX59Jb8OZ
 b6JVmyyPH8x6VugwBTz0Yi51RFeRj3yz5GLp2OZFb2GcBISW0eP7kPodkgBBLPSh8Mva7r6B1MfbW
 raK2OCUTgaj+dL/V60TEShgX4c/ZrZAwZt30L2/zx4M5go/sE85B3QBqvzuPl7v8LR+Y=;
Received: from [193.149.48.129] (helo=blue.greenie.muc.de)
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xbHDp-000000003Ih-2tY0 for openvpn-devel@lists.sourceforge.net;
 Wed, 09 Dec 2026 12:56:39 +0000
Received: from blue.greenie.muc.de (localhost [127.0.0.1])
 by blue.greenie.muc.de (8.18.1/8.18.1) with ESMTP id 6B9CuUNm004009
 for <openvpn-devel@lists.sourceforge.net>; Wed, 9 Dec 2026 13:56:30 +0100
Received: (from gert@localhost)
 by blue.greenie.muc.de (8.18.2/8.18.1/Submit) id 6B9CuU5U004008
 for openvpn-devel@lists.sourceforge.net; Wed, 9 Dec 2026 13:56:30 +0100
From: Gert Doering <gert@greenie.muc.de>
To: openvpn-devel@lists.sourceforge.net
Date: Wed,  9 Dec 2026 13:56:25 +0100
Message-ID: <20261209125630.3997-1-gert@greenie.muc.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <gerrit.1796571151000.I5c2b3d0ff3b9a8bbbfe605b2805b9af178c84d9a@gerrit.openvpn.net>
References: <gerrit.1796571151000.I5c2b3d0ff3b9a8bbbfe605b2805b9af178c84d9a@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 1.3 (+)
X-Headers-End: 1xbHDp-000000003Ih-2tY0
Subject: [Openvpn-devel] [PATCH v2] configure: compile the hardening flag
 test with -c first
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Aravind O R <aravindor@gmail.com>

Since fe4f98d8 ("configure: add compiler and linker hardening flags"),
the macos-15 builds on GitHub Actions fail with --enable-werror:

  clang: error: argument unused during compilation:
  '-fstack-clash-protection' [-Werror,-Wunused-command-line-argument]

clang does not use -fstack-clash-protection for macOS targets and
reports it as unused. The configure test did not see that on macOS 15:
it compiles and links the test program in one step, with LIBS after the
source file (-lresolv there), and older clang versions do not report
unused compile options when the last input of a link is a library.
clang 18 behaves that way, and so does Apple clang 17 on macos-15.
Newer clang reports the option in that case too: on macos-26 (Apple
clang 21), configure already leaves it out. The build compiles each
file with -c, where the option is always reported.

Compile the test program with -c first and link it afterwards, so a
flag is only added if both steps succeed without output on stderr. The
program is written once with AC_LANG_CONFTEST, and AC_COMPILE_IFELSE
and AC_LINK_IFELSE both use it.

Tested on x86_64 Linux only. With gcc 16 and clang 23 (also with
ASan/UBSan, and with LIBS=-lm), configure adds the same flags as
before. For an arm64 macOS target, the clang 18 driver of Ubuntu 24.04
reports -fstack-clash-protection as unused with -c and in a link that
ends with the source file, but not in a link that ends with -lresolv.
Not tested on macOS itself.

Assisted-by: Claude Code:claude-opus-5-5
Change-Id: I5c2b3d0ff3b9a8bbbfe605b2805b9af178c84d9a
Signed-off-by: Aravind O R <aravindor@gmail.com>
Acked-by: Frank Lichtenheld <frank@lichtenheld.com>
Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2410
---

This change was reviewed on Gerrit and approved by at least one
developer. I request to merge it to master.

Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2410
This mail reflects revision 2 of this Change.

Acked-by according to Gerrit (reflected above):
Frank Lichtenheld <frank@lichtenheld.com>

        
diff --git a/configure.ac b/configure.ac
index 2a9efc3..803498d 100644
--- a/configure.ac
+++ b/configure.ac
@@ -1293,12 +1293,17 @@
 # fortified libc functions still compiles and links with -Werror, as in
 # ACL_CHECK_ADD_COMPILE_FLAGS, and without any output on stderr: with
 # ac_c_werror_flag set (as AC_LANG_WERROR does, but only for this test),
-# AC_LINK_IFELSE fails on such output. That catches linker warnings, which
-# -Werror does not turn into errors (GNU ld and lld only warn about an
-# unknown -z option). If the user's flags alone make the program warn,
-# nothing is added. The accepted flags go in front of CFLAGS and LDFLAGS,
-# so a choice made there by the user (e.g. -fno-stack-protector or
-# -Wl,-z,lazy) takes precedence.
+# AC_COMPILE_IFELSE and AC_LINK_IFELSE fail on such output. That catches
+# linker warnings, which -Werror does not turn into errors (GNU ld and lld
+# only warn about an unknown -z option). The program is compiled with -c
+# first, like the sources: when older clang versions (e.g. clang 18, or
+# Apple clang 17 on macOS 15) compile and link in one step and the last
+# input is a library, like -lresolv from LIBS, they do not report an
+# option the target does not use, such as -fstack-clash-protection on
+# macOS. If the user's flags alone make the program warn, nothing is
+# added. The accepted flags go in front of CFLAGS and LDFLAGS, so a choice
+# made there by the user (e.g. -fno-stack-protector or -Wl,-z,lazy) takes
+# precedence.
 AC_DEFUN([ACL_CHECK_ADD_HARDENING_FLAG], [
     AC_MSG_CHECKING([whether to add $2])
     old_hardening_flags="$hardening_$1"
@@ -1309,7 +1314,8 @@
     CFLAGS="-Werror $hardening_cflags $CFLAGS"
     LDFLAGS="$hardening_ldflags $LDFLAGS"
     ac_c_werror_flag="yes"
-    AC_LINK_IFELSE([AC_LANG_SOURCE([[$3
+    hardening_ok="no"
+    AC_LANG_CONFTEST([AC_LANG_SOURCE([[$3
 #include <stdio.h>
 #include <string.h>
 int main(int argc, char **argv)
@@ -1318,7 +1324,10 @@
     snprintf(buf, sizeof(buf), "%s", argv[0]);
     memcpy(buf, argv[0], (size_t)argc);
     return buf[0];
-}]])], [hardening_ok="yes"], [hardening_ok="no"; hardening_$1="$old_hardening_flags"])
+}]])])
+    AC_COMPILE_IFELSE([], [AC_LINK_IFELSE([], [hardening_ok="yes"])])
+    rm -f conftest.$ac_ext
+    test "${hardening_ok}" = "yes" || hardening_$1="$old_hardening_flags"
     AC_MSG_RESULT([$hardening_ok])
     CFLAGS="$old_cflags"
     LDFLAGS="$old_ldflags"


_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
