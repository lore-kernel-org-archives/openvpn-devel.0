Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 362DD606A32A
	for <openvpn-devel@archiver.kernel.org>; Mon, 30 Nov 2026 17:45:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=KxUmhPLM;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Qv84X3nS;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Mixx9mRZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=MJ4yCyzZNzSsHsVqvrXQCx7NgaIxe3j9x5YSL07Q6qE=; b=KxUmhPLMm54/RK
	Gdsc8ZFWFLFuJfvMVce/GjY/2K6GLhTemr+DWqLrn1cvWHCJPNPL4g1Os7PRAHjTACT/c4JBhBOKO
	MfrP77+uODVK3urkWvz0wmuxvfGFvbVcH62ERCNVrQzwsU1hUKtgOAanQmIbkVqFq0nXFPEL1wUDx
	BMI=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xY5Qy-000000003Qt-2pPr;
	Mon, 30 Nov 2026 17:45:00 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@blue4.greenie.muc.de>)
 id 1xY5Qy-000000003Qn-0xil for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 17:45:00 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=zd4JNmM88DQ8K/muudb4KigkrleqwFr55Juu368kIJ0=; b=Qv84X3nSfWZN+lGTSNSRHrO65+
 W/4ND3f+BAKtiYuDkbLhC4/CSC7Xq22qUQrW82BKL80zFmNK2htmb6mL/Qzl3qgkIpwHZGTyrLNba
 mbpwpuNZ9X4HuHnRaTNqKBDutgAuRKvMzbBHwu4DCQXppxTZLRi145k15TAeJeiftPtk=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=zd4JNmM88DQ8K/muudb4KigkrleqwFr55Juu368kIJ0=; b=Mixx9mRZZYD1OVQHvDvO3IMlND
 1KRkxDmPHLGZRXKTDOJhSo9Uuam+JUhq/Ci5w4KUdNZHdLPsOxBQcF/qjF0Y4hwouTzXEbJSbDscv
 VuZZSvAOIelMxjOwdZY3nYAXFNQTrMbmkWeZT/E1TmAiIWyoIisKQG3K7xN+3rjOr+oc=;
Received: from [193.149.48.129] (helo=blue.greenie.muc.de)
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xY5Qw-0000000064F-1NzP for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 17:45:00 +0000
Received: from blue.greenie.muc.de (localhost [127.0.0.1])
 by blue.greenie.muc.de (8.18.1/8.18.1) with ESMTP id 6AUHipqj031995
 for <openvpn-devel@lists.sourceforge.net>; Mon, 30 Nov 2026 18:44:51 +0100
Received: (from gert@localhost)
 by blue.greenie.muc.de (8.18.2/8.18.1/Submit) id 6AUHiplN031994
 for openvpn-devel@lists.sourceforge.net; Mon, 30 Nov 2026 18:44:51 +0100
From: Gert Doering <gert@greenie.muc.de>
To: openvpn-devel@lists.sourceforge.net
Date: Mon, 30 Nov 2026 18:44:46 +0100
Message-ID: <20261130174451.31979-1-gert@greenie.muc.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <gerrit.1796058651000.Ia23cdfc2736c2ef1bef044b6c1ad31e56609ca8f@gerrit.openvpn.net>
References: <gerrit.1796058651000.Ia23cdfc2736c2ef1bef044b6c1ad31e56609ca8f@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 1.3 (+)
X-Headers-End: 1xY5Qw-0000000064F-1NzP
Subject: [Openvpn-devel] [PATCH v1] tapctl: Various code cleanups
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

- Switch to msglvl_t for x_msg() argument to make
  code more in sync with main openvpn source.
  Fixes one sign conversion warning.
- Remove exessive comments about error handling for Reg*
- Remove remaining #ifndef UNICODE handling. UNICODE is
  always enforced (see basic.h).
- Remove unnecessary casts for malloc return value.

Change-Id: Ia23cdfc2736c2ef1bef044b6c1ad31e56609ca8f
Signed-off-by: Frank Lichtenheld <frank@lichtenheld.com>
Acked-by: Razvan Cojocaru <razvanc@mailbox.org>
Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2380
---

This change was reviewed on Gerrit and approved by at least one
developer. I request to merge it to master.

Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2380
This mail reflects revision 1 of this Change.

Acked-by according to Gerrit (reflected above):
Razvan Cojocaru <razvanc@mailbox.org>

        
diff --git a/src/tapctl/error.h b/src/tapctl/error.h
index 4424f56..f1848b6 100644
--- a/src/tapctl/error.h
+++ b/src/tapctl/error.h
@@ -25,11 +25,13 @@
 #include <stdbool.h>
 #include <stdlib.h>
 
+typedef unsigned int msglvl_t;
+
 /*
  * These globals should not be accessed directly,
  * but rather through macros or inline functions defined below.
  */
-extern unsigned int x_debug_level;
+extern msglvl_t x_debug_level;
 extern int x_msg_line_num;
 
 /* msg() flags */
@@ -58,7 +60,7 @@
 
 
 /** Check muting filter */
-bool dont_mute(unsigned int flags);
+bool dont_mute(msglvl_t flags);
 
 /* Macro to ensure (and teach static analysis tools) we exit on fatal errors */
 #ifdef _MSC_VER
@@ -84,9 +86,9 @@
         EXIT_FATAL(flags);               \
     } while (false)
 
-void x_msg(const unsigned int flags, const char *format, ...); /* should be called via msg above */
+void x_msg(const msglvl_t flags, const char *format, ...); /* should be called via msg above */
 
-void x_msg_va(const unsigned int flags, const char *format, va_list arglist);
+void x_msg_va(const msglvl_t flags, const char *format, va_list arglist);
 
 /* Inline functions */
 
@@ -98,7 +100,7 @@
 
 /** Return true if flags represent */
 static inline bool
-msg_test(unsigned int flags)
+msg_test(msglvl_t flags)
 {
     return check_debug_level(flags);
 }
diff --git a/src/tapctl/tap.c b/src/tapctl/tap.c
index a3d83e9..76ec569 100644
--- a/src/tapctl/tap.c
+++ b/src/tapctl/tap.c
@@ -394,8 +394,9 @@
     DWORD dwResult = RegQueryValueEx(hKey, szName, NULL, &dwValueType, NULL, &dwSize);
     if (dwResult != ERROR_SUCCESS)
     {
-        SetLastError(dwResult); /* MSDN does not mention RegQueryValueEx() to set GetLastError().
-                                   But we do have an error code. Set last error manually. */
+        /* MSDN does not mention RegQueryValueEx() to set GetLastError(). But
+           we do have an error code. Set last error manually. */
+        SetLastError(dwResult);
         msg(M_NONFATAL | M_ERRNO, "%s: enumerating \"%ls\" registry value failed", __FUNCTION__,
             szName);
         return dwResult;
@@ -407,7 +408,7 @@
         case REG_EXPAND_SZ:
         {
             /* Read value. */
-            LPWSTR szValue = (LPWSTR)malloc(dwSize);
+            LPWSTR szValue = malloc(dwSize);
             if (szValue == NULL)
             {
                 msg(M_FATAL, "%s: malloc(%u) failed", __FUNCTION__, dwSize);
@@ -417,9 +418,7 @@
             dwResult = RegQueryValueEx(hKey, szName, NULL, NULL, (LPBYTE)szValue, &dwSize);
             if (dwResult != ERROR_SUCCESS)
             {
-                SetLastError(
-                    dwResult); /* MSDN does not mention RegQueryValueEx() to set GetLastError(). But
-                                  we do have an error code. Set last error manually. */
+                SetLastError(dwResult);
                 msg(M_NONFATAL | M_ERRNO, "%s: reading \"%ls\" registry value failed", __FUNCTION__,
                     szName);
                 free(szValue);
@@ -429,15 +428,9 @@
             if (dwValueType == REG_EXPAND_SZ)
             {
                 /* Expand the environment strings. */
-                DWORD
-                dwSizeExp = dwSize * 2, dwCountExp =
-#ifdef UNICODE
-                                            dwSizeExp / sizeof(WCHAR);
-#else
-                                            dwSizeExp / sizeof(WCHAR)
-                                            - 1; /* Note: ANSI version requires one extra char. */
-#endif
-                LPWSTR szValueExp = (LPWSTR)malloc(dwSizeExp);
+                DWORD dwSizeExp = dwSize * 2;
+                DWORD dwCountExp = dwSizeExp / sizeof(WCHAR);
+                LPWSTR szValueExp = malloc(dwSizeExp);
                 if (szValueExp == NULL)
                 {
                     free(szValue);
@@ -465,14 +458,9 @@
                 {
                     /* Retry with a bigger buffer. */
                     free(szValueExp);
-#ifdef UNICODE
                     dwSizeExp = dwCountExpResult * sizeof(WCHAR);
-#else
-                    /* Note: ANSI version requires one extra char. */
-                    dwSizeExp = (dwCountExpResult + 1) * sizeof(WCHAR);
-#endif
                     dwCountExp = dwCountExpResult;
-                    szValueExp = (LPWSTR)malloc(dwSizeExp);
+                    szValueExp = malloc(dwSizeExp);
                     if (szValueExp == NULL)
                     {
                         free(szValue);
@@ -555,9 +543,7 @@
                 continue;
             }
 
-            SetLastError(
-                dwResult); /* MSDN does not mention RegQueryValueEx() to set GetLastError(). But we
-                              do have an error code. Set last error manually. */
+            SetLastError(dwResult);
             msg(M_NONFATAL | M_ERRNO, "%s: querying \"NetCfgInstanceId\" registry value failed",
                 __FUNCTION__);
             break;
@@ -973,7 +959,7 @@
 tap_set_adapter_name(_In_ LPCGUID pguidAdapter, _In_ LPCWSTR szName, _In_ BOOL bSilent)
 {
     DWORD dwResult;
-    int msg_flag = bSilent ? M_WARN : M_NONFATAL;
+    msglvl_t msg_flag = bSilent ? M_WARN : M_NONFATAL;
     msg_flag |= M_ERRNO;
 
     if (pguidAdapter == NULL || szName == NULL)
@@ -999,8 +985,7 @@
     dwResult = RegOpenKeyEx(HKEY_LOCAL_MACHINE, szRegKey, 0, KEY_QUERY_VALUE, &hKey);
     if (dwResult != ERROR_SUCCESS)
     {
-        SetLastError(dwResult); /* MSDN does not mention RegOpenKeyEx() to set GetLastError(). But
-                                   we do have an error code. Set last error manually. */
+        SetLastError(dwResult);
         msg(msg_flag, "%s: RegOpenKeyEx(HKLM, \"%ls\") failed", __FUNCTION__, szRegKey);
         goto cleanup_szAdapterId;
     }
@@ -1167,8 +1152,7 @@
         dwResult = RegOpenKeyEx(HKEY_LOCAL_MACHINE, szRegKey, 0, KEY_READ, &hKey);
         if (dwResult != ERROR_SUCCESS)
         {
-            SetLastError(dwResult); /* MSDN does not mention RegOpenKeyEx() to set GetLastError().
-                                       But we do have an error code. Set last error manually. */
+            SetLastError(dwResult);
             msg(M_WARN | M_ERRNO, "%s: RegOpenKeyEx(HKLM, \"%ls\") failed", __FUNCTION__, szRegKey);
             goto cleanup_szAdapterId;
         }
@@ -1187,12 +1171,11 @@
         /* Append to the list. */
         size_t hwid_size = (wcszlen(szzDeviceHardwareIDs) + 1) * sizeof(WCHAR);
         size_t name_size = (wcslen(szName) + 1) * sizeof(WCHAR);
-        struct tap_adapter_node *node = (struct tap_adapter_node *)malloc(
-            sizeof(struct tap_adapter_node) + hwid_size + name_size);
+        size_t alloc_size = sizeof(struct tap_adapter_node) + hwid_size + name_size;
+        struct tap_adapter_node *node = malloc(alloc_size);
         if (node == NULL)
         {
-            msg(M_FATAL, "%s: malloc(%u) failed", __FUNCTION__,
-                sizeof(struct tap_adapter_node) + hwid_size + name_size);
+            msg(M_FATAL, "%s: malloc(%zu) failed", __FUNCTION__, alloc_size);
             dwResult = ERROR_OUTOFMEMORY;
             goto cleanup_szName;
         }


_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
