Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CD2E606A323
	for <openvpn-devel@archiver.kernel.org>; Sun, 29 Nov 2026 17:13:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=TKM2AQ3i;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=h66TGvJA;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=cfbgdh4l
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=kA+pp6jTZ/und3lfsPR3E8SEV4oaah2a89EMR102udA=; b=TKM2AQ3iBjkQ0k
	eL6vv93SRxHDt4Q/fn7/ZewOW51i8Tqzh0vAcFEfqGJuLcOq8Q2HsULZb5fRU951u29HEyHYCSWYK
	1fZYVPN932+nqgDBJOu93gHlM3mjgzZyeQqOUT+usn4fhftJJuTuXg3Z/wFWxVEYKDUWjqjeGmMAw
	hJc=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xXiT9-0000000068L-3mS7;
	Sun, 29 Nov 2026 17:13:43 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@blue4.greenie.muc.de>)
 id 1xXiT7-0000000068D-39LX for openvpn-devel@lists.sourceforge.net;
 Sun, 29 Nov 2026 17:13:41 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=5ow+MHCBlouHhAB7y1PU9+Vid4SWbTGji14ZTyf6nQI=; b=h66TGvJAXiwhmCyBAvIbrT7raq
 SwYWdSvFJv7l/0AAreMqauNoX9fX30c7ZQ7GzUFSaM28sOPyDBSj5feQsAvKSqPreewMLW9IxHUVj
 nDF5fd3gOuChwjGpmXKne2ppJcEMXdms6KUleMINFTIWtHgjPTAuBKQduOqZqQoRnc0Y=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=5ow+MHCBlouHhAB7y1PU9+Vid4SWbTGji14ZTyf6nQI=; b=cfbgdh4ljQG6q5BBzBQtaC3S7U
 KQExUG9a3X6Vxv0JYxrjVKepdVqwvIAL17Tpd2Iz+7ygl/yFFdJ1ZrLddKjz6RIjdH0rXYMvlwCG9
 qWVH0N/3RMDVRH8TiXxA3l+2bmAFg39y+ILaz7xw9bAXJ+Yd2GvU3bVu+lPtSL9iklyk=;
Received: from [193.149.48.129] (helo=blue.greenie.muc.de)
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xXiT6-000000003v3-1k2r for openvpn-devel@lists.sourceforge.net;
 Sun, 29 Nov 2026 17:13:41 +0000
Received: from blue.greenie.muc.de (localhost [127.0.0.1])
 by blue.greenie.muc.de (8.18.1/8.18.1) with ESMTP id 6ATHDXZ5015386
 for <openvpn-devel@lists.sourceforge.net>; Sun, 29 Nov 2026 18:13:33 +0100
Received: (from gert@localhost)
 by blue.greenie.muc.de (8.18.2/8.18.1/Submit) id 6ATHDX1H015385
 for openvpn-devel@lists.sourceforge.net; Sun, 29 Nov 2026 18:13:33 +0100
From: Gert Doering <gert@greenie.muc.de>
To: openvpn-devel@lists.sourceforge.net
Date: Sun, 29 Nov 2026 18:13:28 +0100
Message-ID: <20261129171333.15374-1-gert@greenie.muc.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <gerrit.1795704131000.Id795de7dfe1324fb00660b6f8a9043732aa3e84c@gerrit.openvpn.net>
References: <gerrit.1795704131000.Id795de7dfe1324fb00660b6f8a9043732aa3e84c@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 1.3 (+)
X-Headers-End: 1xXiT6-000000003v3-1k2r
Subject: [Openvpn-devel] [PATCH v1] openvpnserv: report pipe creation errors
 where they happen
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

Log failures to create or disconnect the first pipe instance with
their own messages, instead of falling through to the generic one.
This makes a pipe name already in use distinguishable, and logs
the error before CloseHandleEx() can clobber it.

Change-Id: Id795de7dfe1324fb00660b6f8a9043732aa3e84c
Signed-off-by: Razvan Cojocaru <razvanc@mailbox.org>
Acked-by: Heiko Hund <heiko@ist.eigentlich.net>
Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2356
---

This change was reviewed on Gerrit and approved by at least one
developer. I request to merge it to master.

Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2356
This mail reflects revision 1 of this Change.

Acked-by according to Gerrit (reflected above):
Heiko Hund <heiko@ist.eigentlich.net>

        
diff --git a/src/openvpnserv/interactive.c b/src/openvpnserv/interactive.c
index 1cb191a..a381fa1 100644
--- a/src/openvpnserv/interactive.c
+++ b/src/openvpnserv/interactive.c
@@ -4066,35 +4066,34 @@
     swprintf(pipe_name, _countof(pipe_name), L"\\\\.\\pipe\\" _L(PACKAGE) L"%ls\\service",
              service_instance);
 
+    HANDLE pipe = INVALID_HANDLE_VALUE;
+
     static HANDLE blocker = INVALID_HANDLE_VALUE;
     if (blocker == INVALID_HANDLE_VALUE)
     {
         blocker = CreateNamedPipe(pipe_name, flags | FILE_FLAG_FIRST_PIPE_INSTANCE, mode,
                                   PIPE_UNLIMITED_INSTANCES, 1024, 1024, 0, &sa);
-        if (blocker != INVALID_HANDLE_VALUE && !DisconnectNamedPipe(blocker))
+        if (blocker == INVALID_HANDLE_VALUE)
         {
-            DWORD error = GetLastError();
+            MsgToEventLog(M_SYSERR, L"Could not create first instance of named pipe");
+            goto out;
+        }
+        if (!DisconnectNamedPipe(blocker))
+        {
+            MsgToEventLog(M_SYSERR, L"Could not disconnect first instance of named pipe");
             CloseHandleEx(&blocker);
-            SetLastError(error);
+            goto out;
         }
     }
 
-    /* Without the first instance, fail and try again with the next call */
-    HANDLE pipe = INVALID_HANDLE_VALUE;
-    if (blocker != INVALID_HANDLE_VALUE)
-    {
-        pipe = CreateNamedPipe(pipe_name, flags, mode, PIPE_UNLIMITED_INSTANCES, 1024, 1024, 0,
-                               &sa);
-    }
-
-    LocalFree(sd);
-
+    pipe = CreateNamedPipe(pipe_name, flags, mode, PIPE_UNLIMITED_INSTANCES, 1024, 1024, 0, &sa);
     if (pipe == INVALID_HANDLE_VALUE)
     {
         MsgToEventLog(M_SYSERR, L"Could not create named pipe");
-        return INVALID_HANDLE_VALUE;
     }
 
+out:
+    LocalFree(sd);
     return pipe;
 }
 


_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
