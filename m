Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4DD5606A325
	for <openvpn-devel@archiver.kernel.org>; Mon, 30 Nov 2026 15:27:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=EViS28Oa;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=mittdJgQ;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=nSEQR9Zo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=et3IkOYx6iy7Ug7Kgjql7ApddkjLWj0EiqUt7wpSQds=; b=EViS28Oa6zUL1m
	ZcTNBsZXiwUzkP7/TOGbw1rOmBmz9a9uAnn84lAUX+LyG8QZfH0UDnWo+mgSKSpEBnyjNUx2eEi5j
	SgaHVcY0VrRuqf6+hRayzNJ2JRFj7f7MFnc8HCuSwfvLUSaYUI60LI+ZyAZ+tKBJG+sxLgUnSWMLN
	ueQ=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xY3IH-000000007w9-0YWm;
	Mon, 30 Nov 2026 15:27:53 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@blue4.greenie.muc.de>)
 id 1xY3IG-000000007vw-04h0 for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 15:27:52 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=o3/srIdz7fLotnl1wu3MiveDdEGJ8m/RXhEPszb8mdE=; b=mittdJgQXJ5BfHAaiF0oCMFYUk
 rULHrQDR+YfLWr6FHfYgcqMpbaBhwTFnzw/Zt1wu2klxtBZBzxeCSCNs9EJioKW6BdPIlBBZ+krd9
 5iV1e5XrFHYnj2sn1PX27r/5w6YgqvQIuW4M1sPONUmX7k3fK2mu/1PEoLqVAu2SGolM=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=o3/srIdz7fLotnl1wu3MiveDdEGJ8m/RXhEPszb8mdE=; b=nSEQR9ZoRITaWuClmrhVkMdl5L
 93TX8JO7mIIOhqjRjsK5/N59nTvsXXqo1WH1DtijKzkykZ+jJJkRkKN7Onod5PKgIq7cfa/U5kALR
 EUYu3z7sjK9E5/WbW17oqmZhHISDE6DjE/6kV1Y1Jty/6SdUHeGLiPFxxCFCzSNw3yY4=;
Received: from [193.149.48.129] (helo=blue.greenie.muc.de)
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xY3ID-000000007WB-0ULZ for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 15:27:51 +0000
Received: from blue.greenie.muc.de (localhost [127.0.0.1])
 by blue.greenie.muc.de (8.18.1/8.18.1) with ESMTP id 6AUFRgcs017676
 for <openvpn-devel@lists.sourceforge.net>; Mon, 30 Nov 2026 16:27:42 +0100
Received: (from gert@localhost)
 by blue.greenie.muc.de (8.18.2/8.18.1/Submit) id 6AUFRg5G017675
 for openvpn-devel@lists.sourceforge.net; Mon, 30 Nov 2026 16:27:42 +0100
From: Gert Doering <gert@greenie.muc.de>
To: openvpn-devel@lists.sourceforge.net
Date: Mon, 30 Nov 2026 16:27:36 +0100
Message-ID: <20261130152742.17661-1-gert@greenie.muc.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <gerrit.1796042103000.I21c051e6fa7b89904da2d4d6ec4770c94bc44af7@gerrit.openvpn.net>
References: <gerrit.1796042103000.I21c051e6fa7b89904da2d4d6ec4770c94bc44af7@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 1.3 (+)
X-Headers-End: 1xY3ID-000000007WB-0ULZ
Subject: [Openvpn-devel] [PATCH v1] tapctl: don't crash on a missing list
 --hwid value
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

From: Razvan Cojocaru <razvanc@mailbox.org>

"tapctl list --hwid" without a value crashed in wcslen(), and a value
too long for the hardware ID buffer made memcpy_s() fail.

Warn and ignore --hwid in both cases, as the create command does.

Change-Id: I21c051e6fa7b89904da2d4d6ec4770c94bc44af7
Signed-off-by: Razvan Cojocaru <razvanc@mailbox.org>
Acked-by: Frank Lichtenheld <frank@lichtenheld.com>
Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2376
---

This change was reviewed on Gerrit and approved by at least one
developer. I request to merge it to master.

Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2376
This mail reflects revision 1 of this Change.

Acked-by according to Gerrit (reflected above):
Frank Lichtenheld <frank@lichtenheld.com>

        
diff --git a/src/tapctl/main.c b/src/tapctl/main.c
index 6697d14..12ab270 100644
--- a/src/tapctl/main.c
+++ b/src/tapctl/main.c
@@ -512,11 +512,20 @@
     {
         if (wcsicmp(argv[i], L"--hwid") == 0)
         {
+            if (++i >= argc)
+            {
+                fwprintf(stderr, L"--hwid option requires a value. Ignored.\n");
+                break;
+            }
+            /* leave room for the two terminating zeros */
+            size_t len = wcslen(argv[i]);
+            if (len > _countof(szzHwId) - 2)
+            {
+                fwprintf(stderr, L"--hwid value is too long. Ignored.\n");
+                continue;
+            }
             memset(szzHwId, 0, sizeof(szzHwId));
-            ++i;
-            memcpy_s(szzHwId,
-                     sizeof(szzHwId) - 2 * sizeof(WCHAR),
-                     argv[i], wcslen(argv[i]) * sizeof(WCHAR));
+            wmemcpy(szzHwId, argv[i], len);
         }
         else
         {


_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
