Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 657C8606A32F
	for <openvpn-devel@archiver.kernel.org>; Tue,  8 Dec 2026 08:45:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=cPzHa455;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=J5yblmj6;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=H3sGqC7W
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=d2GzWfiEVpxukwiGqEH+dRPuJYMa/dp/no7XzmFJGBE=; b=cPzHa455bZjW5v
	GNRdErdI4y2YEYmCp6gSHxFxw95Bi/aQh/bl/CkiiKauuQcjyp7yqmFQS038ZJGyk3g39ZndtYVi4
	QVNf4b9S1Zm5kj5hWMgyCAgvfvzCHQNBX3inVBLBxqjuI+Io5+F5sRtWs53hlz6cMeQGQh4D934w5
	2U4=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xaqpR-000000007ja-0w3y;
	Tue, 08 Dec 2026 08:45:41 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@blue4.greenie.muc.de>)
 id 1xaqpP-000000007jT-0g4j for openvpn-devel@lists.sourceforge.net;
 Tue, 08 Dec 2026 08:45:39 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=FR+Sr5IuxxXQ58i/UfPBzU4WZv6AoCWlzJ0g8QhMhe8=; b=J5yblmj6cHBDMK/xrVSG4JZ0kl
 J5hPuv5f8330inzZamnPVw6VYIp6GOviwEZ27ulqmSaEK5os5jgKejsn4Q4gOQvzfNirAHa6oc5WV
 sSBBqO6I7GA/uxiRxF6Q2kR3Gi5TEXXyl53dAnqGZm6MghBbjOjv+DKEZh+fPyxAcaqk=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=FR+Sr5IuxxXQ58i/UfPBzU4WZv6AoCWlzJ0g8QhMhe8=; b=H3sGqC7Wd9Kc/cvyz+zT7WGGGH
 BbKtlwwzZsslDHnFOcG1SsuyMl04DHcZXLJo7AUBOXh0EExxFGKP4DU+JuOHMDHrDWGPBaD7kmU8U
 zmhfzocWwSmybO81ycnAnt4RSikWITGNdZ/yzRGLckDvJjcIZrSOk27Ue8fmhxoFsb5o=;
Received: from [193.149.48.129] (helo=blue.greenie.muc.de)
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xaqpN-000000008Q0-2E9b for openvpn-devel@lists.sourceforge.net;
 Tue, 08 Dec 2026 08:45:39 +0000
Received: from blue.greenie.muc.de (localhost [127.0.0.1])
 by blue.greenie.muc.de (8.18.1/8.18.1) with ESMTP id 6B88jUdn024601
 for <openvpn-devel@lists.sourceforge.net>; Tue, 8 Dec 2026 09:45:30 +0100
Received: (from gert@localhost)
 by blue.greenie.muc.de (8.18.2/8.18.1/Submit) id 6B88jUiH024600
 for openvpn-devel@lists.sourceforge.net; Tue, 8 Dec 2026 09:45:30 +0100
From: Gert Doering <gert@greenie.muc.de>
To: openvpn-devel@lists.sourceforge.net
Date: Tue,  8 Dec 2026 09:45:25 +0100
Message-ID: <20261208084530.24585-1-gert@greenie.muc.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <gerrit.1794388129000.Ia99aacf7ad7b6863b2f2a7297d0229faae529d9f@gerrit.openvpn.net>
References: <gerrit.1794388129000.Ia99aacf7ad7b6863b2f2a7297d0229faae529d9f@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 1.3 (+)
X-Headers-End: 1xaqpN-000000008Q0-2E9b
Subject: [Openvpn-devel] [PATCH v1] openvpnserv: don't leave stale domains
 in unused NRPT exclude slot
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Antonio Quartulli <antonio@mandelbit.com>

GetNrptExcludeData() fills data[i].domains before it knows whether the
interface will be used. If the interface is then skipped, because it
has no name servers or reading them fails, i is not advanced and the
domains stay in data[i] until the next interface overwrites them.

When the skipped interface is the last one enumerated, nothing
overwrites them. SetNrptExcludeRules() stops at the first entry with
domains_size == 0, so it then creates an exclude rule from the stale
domains, with an empty or incomplete name server list.

Clear domains_size of the unused slot on the way out.

Broken since 0f3b7d17 ("win: implement --dns option support with
NRPT").

Change-Id: Ia99aacf7ad7b6863b2f2a7297d0229faae529d9f
Signed-off-by: Antonio Quartulli <antonio@mandelbit.com>
Acked-by: Razvan Cojocaru <razvanc@mailbox.org>
Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2174
---

This change was reviewed on Gerrit and approved by at least one
developer. I request to merge it to master.

Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2174
This mail reflects revision 1 of this Change.

Acked-by according to Gerrit (reflected above):
Razvan Cojocaru <razvanc@mailbox.org>

        
diff --git a/src/openvpnserv/interactive.c b/src/openvpnserv/interactive.c
index 81205d6..ff48bb7 100644
--- a/src/openvpnserv/interactive.c
+++ b/src/openvpnserv/interactive.c
@@ -2482,13 +2482,13 @@
 {
     HKEY v4_itfs = INVALID_HANDLE_VALUE;
     HKEY v6_itfs = INVALID_HANDLE_VALUE;
+    size_t i = 0;
 
     if (!GetInterfacesKey(AF_INET, &v4_itfs) || !GetInterfacesKey(AF_INET6, &v6_itfs))
     {
         goto out;
     }
 
-    size_t i = 0;
     DWORD enum_index = 0;
     while (i < data_size)
     {
@@ -2583,6 +2583,12 @@
     }
 
 out:
+    /* data[i] is not in use, but may still hold the domains of a skipped
+     * interface. Clear them, the caller stops at the first empty entry. */
+    if (i < data_size)
+    {
+        data[i].domains_size = 0;
+    }
     RegCloseKey(v6_itfs);
     RegCloseKey(v4_itfs);
 }


_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
