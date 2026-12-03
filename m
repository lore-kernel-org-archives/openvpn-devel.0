Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0388C606A322
	for <openvpn-devel@archiver.kernel.org>; Thu,  3 Dec 2026 14:20:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=WDnxbSaQ;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=EbTJvMxU;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=ZtQD73S4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=so/2aGFibHIAcdFOb0Tt9ZWfDrwwAFTm+eAjJ0zyz04=; b=WDnxbSaQbXb8Z6
	hroFjAsbQs05cFp4phGCiZMnTTodhydfeDG5qbjr5ezTf8PLwDz472qjqpT7HwzjvCRu1Bz70HUQT
	ZDOjajtYHXS6ovkNuZtuCoXdD6c4WlWPtOx+UTEAEtLaVCp/pvFmBmbS/0HCUUHVL2JjcZdeSVp6p
	Vn4=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xZ7ff-000000007Ka-2OfS;
	Thu, 03 Dec 2026 14:20:27 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@blue4.greenie.muc.de>)
 id 1xZ7fe-000000007KU-2tvJ for openvpn-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 14:20:26 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=BSMxC++Orucjxkvb43Hn75H1sNs413GeR01TO+WIsa4=; b=EbTJvMxU15w5NLlHHN19mHl2hw
 8W5MeTGiscZST7X7+/mJ3xhozG0obs4nXRGtSk3iNfN9BZrMmSgNKTxPXvqK/aR7VK0S/1BVB++1l
 i5QUleLJ2c4OYH3PosdUTskfCeNSshPUQBiWP11EqGfygSeLaiexnE5O0xsPa1P1mQfY=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=BSMxC++Orucjxkvb43Hn75H1sNs413GeR01TO+WIsa4=; b=ZtQD73S4C2DK9fHwXoGYgPIzCk
 5Oaos3/yexVKsdNobw0tqRoQBwfVuCf/5Zv7r0AbDSGH1GS1YpqnhT7v+oaMOdweD2XrNOvmdNyAm
 DjvxpWHNeGM5l+NjBIZtqFiY6V8ttMQVvU9dVS63rzdG5n4qou/TOIXAoiaxkZF4wL9o=;
Received: from [193.149.48.129] (helo=blue.greenie.muc.de)
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xZ7fc-000000003II-3c6R for openvpn-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 14:20:26 +0000
Received: from blue.greenie.muc.de (localhost [127.0.0.1])
 by blue.greenie.muc.de (8.18.1/8.18.1) with ESMTP id 6B3EKIs5000613
 for <openvpn-devel@lists.sourceforge.net>; Thu, 3 Dec 2026 15:20:18 +0100
Received: (from gert@localhost)
 by blue.greenie.muc.de (8.18.2/8.18.1/Submit) id 6B3EKIpj000612
 for openvpn-devel@lists.sourceforge.net; Thu, 3 Dec 2026 15:20:18 +0100
From: Gert Doering <gert@greenie.muc.de>
To: openvpn-devel@lists.sourceforge.net
Date: Thu,  3 Dec 2026 15:20:13 +0100
Message-ID: <20261203142017.602-1-gert@greenie.muc.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <gerrit.1796230718000.Ifaebb8f5e7245c505a29c87f917f92bf16fa8027@gerrit.openvpn.net>
References: <gerrit.1796230718000.Ifaebb8f5e7245c505a29c87f917f92bf16fa8027@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 1.3 (+)
X-Headers-End: 1xZ7fc-000000003II-3c6R
Subject: [Openvpn-devel] [PATCH v4] unit_tests: Fix build with CMocka 2.0.3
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2394
---

This change was reviewed on Gerrit and approved by at least one
developer. I request to merge it to master.

Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2394
This mail reflects revision 4 of this Change.

Acked-by according to Gerrit (reflected above):
Razvan Cojocaru <razvanc@mailbox.org>

        
diff --git a/dev-tools/openvpn-cppcheck-library.cfg b/dev-tools/openvpn-cppcheck-library.cfg
index 37195d8..9ea9b80 100644
--- a/dev-tools/openvpn-cppcheck-library.cfg
+++ b/dev-tools/openvpn-cppcheck-library.cfg
@@ -32,6 +32,7 @@
   <!-- work around macro confusion -->
   <define name="CMSG_FIRSTHDR" value="cmsg_firsthdr" />
   <define name="CMSG_NXTHDR" value="cmsg_nxthdr" />
+  <define name="CM_VERSION_INT(a, b, c)" value="((a) &lt;&lt; 16 | (b) &lt;&lt; 8 | (c))" />
   <!-- otherwise a lot of unused variables are shown for enable-small builds -->
   <define name="DMSG_ALWAYS_AVAILABLE" value="1" />
   <!-- cppcheck understands it directly in format string, but not
diff --git a/tests/unit_tests/openvpn/mock_msg.c b/tests/unit_tests/openvpn/mock_msg.c
index 3e73d19..456b859 100644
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
 
@@ -115,7 +118,7 @@
 void
 assert_failed(const char *filename, int line, const char *condition)
 {
-    mock_assert(false, condition ? condition : "", filename, line);
+    mock_assert(false, condition ? condition : "", filename, (ovpn_cmocka_line_t)line);
     /* Keep compiler happy.  Should not happen, mock_assert() does not return */
     exit(1);
 }
diff --git a/tests/unit_tests/openvpn/test_common.h b/tests/unit_tests/openvpn/test_common.h
index 85e099f..e8bdf88 100644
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
@@ -50,6 +54,20 @@
 #define cast_ptr_to_cmocka_value(x)           (x)
 #define assert_int_in_range(value, min, max)  assert_in_range((value), (min), (max))
 #define assert_uint_in_range(value, min, max) assert_in_range((value), (min), (max))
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
@@ -97,3 +115,5 @@
 
     snprintf(buf, bufsize, "%s/%s", srcdir, filename);
 }
+
+#endif
diff --git a/tests/unit_tests/openvpn/test_provider.c b/tests/unit_tests/openvpn/test_provider.c
index 5d31da3..c2c0a41 100644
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
