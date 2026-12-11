Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5471606A327
	for <openvpn-devel@archiver.kernel.org>; Fri, 11 Dec 2026 15:26:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=hEjCF9yX;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=nAR/7HVn;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=HM+oD6y6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=mLruqRO0W6kdH7LCsRQmJiP+j8QZ7eSd9sOrW2nAjI8=; b=hEjCF9yXxZ0K4w
	zm5pDchPsOPAknw9VvyNswlbnSjKDDYzcRZ3g2A+oJVEA1Ap88cG7curKgUBi57XeECORZeU1b8/e
	bU0i85bVbhY+CpPETFm0ubjWy2HUx9ooYQFFr1nW1aocQwPZi8LZ5hppv3Z3q9nXckRLfBrzhReEx
	EyY=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xc2WF-000000007Bg-1qXl;
	Fri, 11 Dec 2026 15:26:47 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@blue4.greenie.muc.de>)
 id 1xc2WD-000000007BY-2PDm for openvpn-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 15:26:45 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=wbdxxB1EUpqGtLaGpZsmkT+WktX3l19fhZH9MQxu3vs=; b=nAR/7HVnJnoshi4k/8H15eVj6V
 yZYwTVd54Ee1xaznh9jOe+raR4WHrWi2RaQvQnMXbJcJH4pUenNic2luiNFYI9IeohTOQSVJFyOlG
 edZApSmLfj0xCCDX9ufqzCgL3CXJkukNGBFBVHlOxCp1YIbmg31OXs7Rz2whkn63jo74=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=wbdxxB1EUpqGtLaGpZsmkT+WktX3l19fhZH9MQxu3vs=; b=HM+oD6y6wr5AHpUMwfa1KCqE5D
 4ppY8uRnoDFnTRXUlY3dDYf//SyvxUUrhsfgqAR8NsBHUWhd0+h/73jAq3aC9BBi13ABpMrukHX0A
 pHO0YirdWxzRRJcK2Z7yl+QdnXnHheJwnagSgm+ThHx+NQvByoHKXVHNu4bNWmkQAoVg=;
Received: from [193.149.48.129] (helo=blue.greenie.muc.de)
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xc2WB-000000004yu-2vKT for openvpn-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 15:26:45 +0000
Received: from blue.greenie.muc.de (localhost [127.0.0.1])
 by blue.greenie.muc.de (8.18.1/8.18.1) with ESMTP id 6BBFQad8020595
 for <openvpn-devel@lists.sourceforge.net>; Fri, 11 Dec 2026 16:26:36 +0100
Received: (from gert@localhost)
 by blue.greenie.muc.de (8.18.2/8.18.1/Submit) id 6BBFQaeA020594
 for openvpn-devel@lists.sourceforge.net; Fri, 11 Dec 2026 16:26:36 +0100
From: Gert Doering <gert@greenie.muc.de>
To: openvpn-devel@lists.sourceforge.net
Date: Fri, 11 Dec 2026 16:26:31 +0100
Message-ID: <20261211152636.20576-1-gert@greenie.muc.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <gerrit.1796940890000.I0b6b511695ffe5064f97bb736ed998e2d2e342af@gerrit.openvpn.net>
References: <gerrit.1796940890000.I0b6b511695ffe5064f97bb736ed998e2d2e342af@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 1.3 (+)
X-Headers-End: 1xc2WB-000000004yu-2vKT
Subject: [Openvpn-devel] [PATCH v2] platform: Fix various sign conversion
 warnings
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

- Fix flags type in platform_gen_path
- Fix mode type for platform_open
- Explicitly cast timeval members in
  platform_sleep_milliseconds

Change-Id: I0b6b511695ffe5064f97bb736ed998e2d2e342af
Signed-off-by: Frank Lichtenheld <frank@lichtenheld.com>
Acked-by: Razvan Cojocaru <razvanc@mailbox.org>
Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2419
---

This change was reviewed on Gerrit and approved by at least one
developer. I request to merge it to master.

Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2419
This mail reflects revision 2 of this Change.

Acked-by according to Gerrit (reflected above):
Razvan Cojocaru <razvanc@mailbox.org>

        
diff --git a/src/openvpn/platform.c b/src/openvpn/platform.c
index e10161f..e76be7b 100644
--- a/src/openvpn/platform.c
+++ b/src/openvpn/platform.c
@@ -33,6 +33,7 @@
 #include "crypto.h"
 #include "error.h"
 #include "misc.h"
+#include "otime.h"
 #include "win32.h"
 
 #include "memdbg.h"
@@ -76,11 +77,6 @@
 
 /* Get/Set UID of process */
 
-#if defined(__GNUC__) || defined(__clang__)
-#pragma GCC diagnostic push
-#pragma GCC diagnostic ignored "-Wsign-conversion"
-#endif
-
 bool
 platform_user_get(const char *username, struct platform_state_user *state)
 {
@@ -481,8 +477,8 @@
     Sleep(n);
 #else
     struct timeval tv;
-    tv.tv_sec = n / 1000;
-    tv.tv_usec = (n % 1000) * 1000;
+    tv.tv_sec = (tv_sec_t)(n / 1000);
+    tv.tv_usec = (tv_usec_t)((n % 1000) * 1000);
     select(0, NULL, NULL, NULL, &tv);
 #endif
 }
@@ -515,7 +511,7 @@
 }
 
 int
-platform_open(const char *path, int flags, int mode)
+platform_open(const char *path, int flags, platform_mode_t mode)
 {
 #ifdef _WIN32
     struct gc_arena gc = gc_new();
@@ -622,11 +618,13 @@
 platform_gen_path(const char *directory, const char *filename, struct gc_arena *gc)
 {
 #ifdef _WIN32
-    const int CC_PATH_RESERVED = CC_LESS_THAN | CC_GREATER_THAN | CC_COLON | CC_DOUBLE_QUOTE
-                                 | CC_SLASH | CC_BACKSLASH | CC_PIPE | CC_QUESTION_MARK
-                                 | CC_ASTERISK;
+    const unsigned int CC_PATH_RESERVED = CC_LESS_THAN | CC_GREATER_THAN
+                                          | CC_COLON | CC_DOUBLE_QUOTE
+                                          | CC_SLASH | CC_BACKSLASH
+                                          | CC_PIPE | CC_QUESTION_MARK
+                                          | CC_ASTERISK;
 #else
-    const int CC_PATH_RESERVED = CC_SLASH;
+    const unsigned int CC_PATH_RESERVED = CC_SLASH;
 #endif
 
     if (!gc)
@@ -663,10 +661,6 @@
     }
 }
 
-#if defined(__GNUC__) || defined(__clang__)
-#pragma GCC diagnostic pop
-#endif
-
 bool
 platform_absolute_pathname(const char *pathname)
 {
diff --git a/src/openvpn/platform.h b/src/openvpn/platform.h
index 784427bb..223fb4c 100644
--- a/src/openvpn/platform.h
+++ b/src/openvpn/platform.h
@@ -112,7 +112,12 @@
 
 FILE *platform_fopen(const char *path, const char *mode);
 
-int platform_open(const char *path, int flags, int mode);
+#ifdef _WIN32
+typedef int platform_mode_t;
+#else
+typedef mode_t platform_mode_t;
+#endif
+int platform_open(const char *path, int flags, platform_mode_t mode);
 
 #ifdef _WIN32
 typedef struct _stat platform_stat_t;


_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
