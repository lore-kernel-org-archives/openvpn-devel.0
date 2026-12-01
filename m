Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4993606A320
	for <openvpn-devel@archiver.kernel.org>; Tue,  1 Dec 2026 20:38:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=QlY86xaQ;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=c40EB0BR;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Gyw80BOA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=4vHrPL684pSSklgcl4ZmKPgRyE3AeRqmZnGAtMx1A6o=; b=QlY86xaQqh1aHW
	LEfICggQ3oq2ST5zLgzQCNlzXA2bzlEA4RDHJLiKsEHWJuGjRVnhasGECE+MEg8dJW8Ro9CB1/AEO
	8wOpefcX14YR37Wq3pgMQiR7KvGeyDTnyb8ij4hxcgjmFgtfBvCDoS8vs4Y4MOZKidZOJ96eUxoZ3
	IrE=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xYUcI-000000008Qj-20vt;
	Tue, 01 Dec 2026 20:38:22 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@blue4.greenie.muc.de>)
 id 1xYUcG-000000008Qd-1Oxx for openvpn-devel@lists.sourceforge.net;
 Tue, 01 Dec 2026 20:38:20 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=cwylrgubEE+f7L+6JYEquZfiwMvIi9UBOKN3ULxqMXw=; b=c40EB0BRCS8ZWM1+Ipc0gf5cPV
 kOxk3HqRTIQ80Kjv4WyKWH5DQdJbp3YLxdjyqTqwqTIymT09Zh8h+VjgV7LkYxT2AOk0LkzVpEent
 jNcqxO381W9z/DJM2LFANJzFsoOKOHqwdJ5TNBBsv1zrkNn1hg9KWpcsaaO5ik/kh7bs=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=cwylrgubEE+f7L+6JYEquZfiwMvIi9UBOKN3ULxqMXw=; b=Gyw80BOADzLqVgl6vGiMSLjOj/
 Pp7m+JYWRDzC1SV4Ion2h9YAZCqdmVimSBCkkitINUbLkE1qvr3cvpU2lz/3nZ9uWSATThDwMhOLV
 cEHLh39Xg6DZqoUWRudcV4PnSfOnD5PkDcLvW80OtjjDtb560l2RZFO6o6ma91o9vu2g=;
Received: from [193.149.48.129] (helo=blue.greenie.muc.de)
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xYUcE-000000004PX-1yuG for openvpn-devel@lists.sourceforge.net;
 Tue, 01 Dec 2026 20:38:20 +0000
Received: from blue.greenie.muc.de (localhost [127.0.0.1])
 by blue.greenie.muc.de (8.18.1/8.18.1) with ESMTP id 6B1KcBrc004763
 for <openvpn-devel@lists.sourceforge.net>; Tue, 1 Dec 2026 21:38:11 +0100
Received: (from gert@localhost)
 by blue.greenie.muc.de (8.18.2/8.18.1/Submit) id 6B1KcBF5004762
 for openvpn-devel@lists.sourceforge.net; Tue, 1 Dec 2026 21:38:11 +0100
From: Gert Doering <gert@greenie.muc.de>
To: openvpn-devel@lists.sourceforge.net
Date: Tue,  1 Dec 2026 21:38:06 +0100
Message-ID: <20261201203811.4743-1-gert@greenie.muc.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <gerrit.1796058651000.I473c876cecffb4d057f6ffb23e50c3274de95989@gerrit.openvpn.net>
References: <gerrit.1796058651000.I473c876cecffb4d057f6ffb23e50c3274de95989@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 1.3 (+)
X-Headers-End: 1xYUcE-000000004PX-1yuG
Subject: [Openvpn-devel] [PATCH v2] tapctl: Fix sign conversion warnings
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

- Mostly related to the annoying LSTATUS return
  value of Reg* functions.
- Fixes one actual bug where get_reg_string could
  return ERROR_SUCCESS when ExpandEnvironmentStrings
  failed. But not sure how to trigger that.

Change-Id: I473c876cecffb4d057f6ffb23e50c3274de95989
Signed-off-by: Frank Lichtenheld <frank@lichtenheld.com>
Acked-by: Razvan Cojocaru <razvanc@mailbox.org>
Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2381
---

This change was reviewed on Gerrit and approved by at least one
developer. I request to merge it to master.

Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2381
This mail reflects revision 2 of this Change.

Acked-by according to Gerrit (reflected above):
Razvan Cojocaru <razvanc@mailbox.org>

        
diff --git a/src/tapctl/tap.c b/src/tapctl/tap.c
index 672bd2d..5aac7ff 100644
--- a/src/tapctl/tap.c
+++ b/src/tapctl/tap.c
@@ -102,11 +102,6 @@
 }
 #endif
 
-#if defined(__GNUC__) || defined(__clang__)
-#pragma GCC diagnostic push
-#pragma GCC diagnostic ignored "-Wsign-conversion"
-#endif
-
 /**
  * Returns length of string of strings
  *
@@ -121,7 +116,7 @@
     for (s = szz; s[0]; s += wcslen(s) + 1)
     {
     }
-    return s - szz;
+    return (size_t)(s - szz);
 }
 
 
@@ -391,7 +386,7 @@
     }
 
     DWORD dwValueType = REG_NONE, dwSize = 0;
-    DWORD dwResult = RegQueryValueEx(hKey, szName, NULL, &dwValueType, NULL, &dwSize);
+    DWORD dwResult = (DWORD)RegQueryValueEx(hKey, szName, NULL, &dwValueType, NULL, &dwSize);
     if (dwResult != ERROR_SUCCESS)
     {
         /* MSDN does not mention RegQueryValueEx() to set GetLastError(). But
@@ -415,7 +410,7 @@
                 return ERROR_OUTOFMEMORY;
             }
 
-            dwResult = RegQueryValueEx(hKey, szName, NULL, NULL, (LPBYTE)szValue, &dwSize);
+            dwResult = (DWORD)RegQueryValueEx(hKey, szName, NULL, NULL, (LPBYTE)szValue, &dwSize);
             if (dwResult != ERROR_SUCCESS)
             {
                 SetLastError(dwResult);
@@ -441,6 +436,7 @@
                 DWORD dwCountExpResult = ExpandEnvironmentStrings(szValue, szValueExp, dwCountExp);
                 if (dwCountExpResult == 0)
                 {
+                    dwResult = GetLastError();
                     msg(M_NONFATAL | M_ERRNO, "%s: expanding \"%ls\" registry value failed",
                         __FUNCTION__, szName);
                     free(szValueExp);
@@ -533,7 +529,7 @@
         /* Query the NetCfgInstanceId value. Using get_reg_string() right on might clutter the
          * output with error messages while the registry is still being populated. */
         LPWSTR szCfgGuidString = NULL;
-        dwResult = RegQueryValueEx(hKey, L"NetCfgInstanceId", NULL, NULL, NULL, NULL);
+        dwResult = (DWORD)RegQueryValueEx(hKey, L"NetCfgInstanceId", NULL, NULL, NULL, NULL);
         if (dwResult != ERROR_SUCCESS)
         {
             if (dwResult == ERROR_FILE_NOT_FOUND && --iNumAttempts > 0)
@@ -953,7 +949,7 @@
 
     /* Open network adapter registry key. */
     HKEY hKey = NULL;
-    dwResult = RegOpenKeyEx(HKEY_LOCAL_MACHINE, szRegKey, 0, KEY_QUERY_VALUE, &hKey);
+    dwResult = (DWORD)RegOpenKeyEx(HKEY_LOCAL_MACHINE, szRegKey, 0, KEY_QUERY_VALUE, &hKey);
     if (dwResult != ERROR_SUCCESS)
     {
         SetLastError(dwResult);
@@ -1120,7 +1116,7 @@
 
         /* Open network adapter registry key. */
         HKEY hKey = NULL;
-        dwResult = RegOpenKeyEx(HKEY_LOCAL_MACHINE, szRegKey, 0, KEY_READ, &hKey);
+        dwResult = (DWORD)RegOpenKeyEx(HKEY_LOCAL_MACHINE, szRegKey, 0, KEY_READ, &hKey);
         if (dwResult != ERROR_SUCCESS)
         {
             SetLastError(dwResult);
@@ -1185,10 +1181,6 @@
     return dwResult;
 }
 
-#if defined(__GNUC__) || defined(__clang__)
-#pragma GCC diagnostic pop
-#endif
-
 void
 tap_free_adapter_list(_In_ struct tap_adapter_node *pAdapterList)
 {


_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
