Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 267B0606A31C
	for <openvpn-devel@archiver.kernel.org>; Mon,  7 Dec 2026 21:27:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=ZlNCqiXb;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=cGZVXZq0;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=fjwpEDuQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=589Tyd5uFinx9YqVSV5nMA6XTdsL6EC4RM7cns/hR+o=; b=ZlNCqiXbpxm4fi
	3pqpsMCVaMbAS7asWydw1YNGq+1lo4HiXGWPjhuhJxKKSGm9BzYuODSjnJ0EGr4zqc9SrRhhPzUdY
	bLdJjM3w0y9eeGZ3n5qm0sodVX0HBarFJ67SDjdFTVvlgJt58MPVCYyjCdLVtFC7H2Snkgbe18+eL
	RSo=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xagFW-000000005UB-0E1q;
	Mon, 07 Dec 2026 21:27:54 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@blue4.greenie.muc.de>)
 id 1xagFU-000000005U3-1qv3 for openvpn-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 21:27:52 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Kdecpn05qtYKWiGHW9EqTTQOaoLj8ezgPNuVcanl/EY=; b=cGZVXZq0CMc5eM0BjuOxO0x496
 DUH9IB1yGqWEbgDvcjED72MA69FfmC57K+f5Mx9FZzjI11YLreAjl29PnPY432wibo8IVMlO4qsrH
 CpYmeFvM7qLp1pYpjpJIo0SJ8zjv7sR+rlXs17zCUR/ggwvvSCiuBf4MEqehgsfQmgT0=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Kdecpn05qtYKWiGHW9EqTTQOaoLj8ezgPNuVcanl/EY=; b=fjwpEDuQWisTCxnoCB3GHhWXg+
 nRlr42QDezHq7b9LZGNGh6td47sajVq860fcrvjgowlCUi7Ec7qiDmM/9Nkt3KZqPw99756CshedW
 M7DGVm0nzOEhCbi5eyOH1LInlSDkIB3gNgG+V/lNz9aHhwxvvpXPw8DlTmDgXGvwV/eY=;
Received: from [193.149.48.129] (helo=blue.greenie.muc.de)
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xagFR-0000000062F-2lFc for openvpn-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 21:27:52 +0000
Received: from blue.greenie.muc.de (localhost [127.0.0.1])
 by blue.greenie.muc.de (8.18.1/8.18.1) with ESMTP id 6B7LReEm020839
 for <openvpn-devel@lists.sourceforge.net>; Mon, 7 Dec 2026 22:27:40 +0100
Received: (from gert@localhost)
 by blue.greenie.muc.de (8.18.2/8.18.1/Submit) id 6B7LReno020838
 for openvpn-devel@lists.sourceforge.net; Mon, 7 Dec 2026 22:27:40 +0100
From: Gert Doering <gert@greenie.muc.de>
To: openvpn-devel@lists.sourceforge.net
Date: Mon,  7 Dec 2026 22:27:34 +0100
Message-ID: <20261207212739.20826-1-gert@greenie.muc.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <gerrit.1796306907000.Ifaebb8f5e7245c505a29c87f917f92bf16fa8027@gerrit.openvpn.net>
References: <gerrit.1796306907000.Ifaebb8f5e7245c505a29c87f917f92bf16fa8027@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 1.3 (+)
X-Headers-End: 1xagFR-0000000062F-2lFc
Subject: [Openvpn-devel] [PATCH v1] unit_tests: Fix build with CMocka 2.0.3
 (2.7)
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

From: Frank Lichtenheld <frank@lichtenheld.com>

As seen in Fedora Rawhide builds.

- mock_assert type for line argument changed, make sure
  we avoid sign conversion errors.
- fail_msg doesn't seem to work without and VA_ARGS anymore.
  This might or might not be a bug (the documentation hasn't
  changed, but work around it either way).

Change-Id: Ifaebb8f5e7245c505a29c87f917f92bf16fa8027
Signed-off-by: Frank Lichtenheld <frank@lichtenheld.com>
Acked-by: Razvan Cojocaru <razvanc@mailbox.org>
Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2405
(cherry picked from commit 0ef03ce6abcdc821fd3e281505cffa2fa7cd1d73)
---

This change was reviewed on Gerrit and approved by at least one
developer. I request to merge it to release/2.7.

Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2405
This mail reflects revision 1 of this Change.

Acked-by according to Gerrit (reflected above):
Razvan Cojocaru <razvanc@mailbox.org>

        
diff --git a/tests/unit_tests/openvpn/mock_msg.c b/tests/unit_tests/openvpn/mock_msg.c
index 8176d2a..926c906 100644
--- a/tests/unit_tests/openvpn/mock_msg.c
+++ b/tests/unit_tests/openvpn/mock_msg.c
@@ -25,19 +25,22 @@
 #endif
 
 #include <stdarg.h>
-#include <stddef.h>
 #include <stdio.h>
 #include <stdlib.h>
-#include <setjmp.h>
-#include <stdint.h>
-#ifndef NO_CMOCKA
-#include <cmocka.h>
-#endif
 
 #include "errlevel.h"
 #include "error.h"
 #include "mock_msg.h"
 
+#ifndef NO_CMOCKA
+#include <stddef.h>
+#include <setjmp.h>
+#include <stdint.h>
+#include <cmocka.h>
+
+#include "test_common.h"
+#endif
+
 msglvl_t x_debug_level = 0; /* Default to (almost) no debugging output */
 msglvl_t print_x_debug_level = 0;
 
@@ -106,7 +109,7 @@
 void
 assert_failed(const char *filename, int line, const char *condition)
 {
-    mock_assert(false, condition ? condition : "", filename, line);
+    mock_assert(false, condition ? condition : "", filename, (ovpn_cmocka_line_t)line);
     /* Keep compiler happy.  Should not happen, mock_assert() does not return */
     exit(1);
 }
diff --git a/tests/unit_tests/openvpn/test_common.h b/tests/unit_tests/openvpn/test_common.h
index fb070aa..cbead68 100644
--- a/tests/unit_tests/openvpn/test_common.h
+++ b/tests/unit_tests/openvpn/test_common.h
@@ -20,6 +20,9 @@
  *  with this program; if not, see <https://www.gnu.org/licenses/>.
  */
 
+#ifndef TEST_COMMON_H
+#define TEST_COMMON_H
+
 #include <setjmp.h>
 #include <stdio.h>
 #include <stdlib.h>
@@ -31,6 +34,7 @@
 
 /* Do we use cmocka < 2.0.0? */
 #ifndef HAVE_CMOCKA_VERSION_H
+
 #define HAVE_OLD_CMOCKA_API 1
 /* compat with various versions of cmocka.h
  * Older versions have LargestIntegralType. Newer
@@ -48,6 +52,20 @@
 #define expect_uint_value           expect_value
 #define expect_check_data           expect_check
 #define cast_ptr_to_cmocka_value(x) (x)
+
+typedef int ovpn_cmocka_line_t;
+
+#else
+
+#include <cmocka_version.h>
+
+/* handle differences in different 2.x versions */
+#if CMOCKA_VERSION_INT >= CM_VERSION_INT(2, 0, 3)
+typedef size_t ovpn_cmocka_line_t;
+#else
+typedef int ovpn_cmocka_line_t;
+#endif
+
 #endif
 
 /**
@@ -78,7 +96,7 @@
  * @param filename      name of the filename to retrieve relative to the
  *                      unit test source directory
  */
-void
+static inline void
 openvpn_test_get_srcdir_dir(char *buf, size_t bufsize, const char *filename)
 {
     const char *srcdir = getenv("srcdir");
@@ -93,3 +111,5 @@
 
     snprintf(buf, bufsize, "%s/%s", srcdir, filename);
 }
+
+#endif
diff --git a/tests/unit_tests/openvpn/test_provider.c b/tests/unit_tests/openvpn/test_provider.c
index 038b3cf..9573f8c 100644
--- a/tests/unit_tests/openvpn/test_provider.c
+++ b/tests/unit_tests/openvpn/test_provider.c
@@ -256,7 +256,7 @@
 
     if (!mctx || EVP_DigestSignInit_ex(mctx, &pctx, mdname, NULL, NULL, pkey, params) <= 0)
     {
-        fail_msg("Failed to initialize EVP_DigestSignInit_ex()");
+        fail_msg("%s", "Failed to initialize EVP_DigestSignInit_ex()");
         goto done;
     }
 
@@ -266,7 +266,7 @@
 
     if ((sig = test_calloc(1, siglen)) == NULL)
     {
-        fail_msg("Out of memory");
+        fail_msg("%s", "Out of memory");
     }
     assert_int_equal(EVP_DigestSign(mctx, sig, &siglen, (uint8_t *)test_msg, strlen(test_msg)), 1);
 


_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
