Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E31F606A31D
	for <openvpn-devel@archiver.kernel.org>; Mon,  7 Dec 2026 21:18:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=lTvK5+z6;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=b/0bn7s9;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=cne7Pu7w
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=PaiZKrA6BomrhzifFw9GNqmN0Gied8LWIun9VRSbjJg=; b=lTvK5+z6m9mK1t
	wRE1n50R6GOex7rXFfXCXcAAL22soTglH1mQ6oTGEMKpp3QHVjWsMCOVTRQGxEA1kMQycw9HCrV+7
	IzYzLJHPrykZHH2zyCJ6Tk8qVyuioUUn7TI20wsMYO0UpZA9WQVk5lw+StECdPGOCYmuem6izs5kv
	4ew=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xag6e-000000007HI-3sUV;
	Mon, 07 Dec 2026 21:18:44 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@blue4.greenie.muc.de>)
 id 1xag6U-000000007GE-1ESz for openvpn-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 21:18:34 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=81fMBBSua7UndyD2Nc2hAp/hC7uumfXLBhatTto9hWA=; b=b/0bn7s9KiuzJqF9XIPbgUJuuP
 m7ELFemKfgF57GPta6BP6WKLTziM7W25gkeA0gP/6L/FuyB+rFzypsm7g/k/Y+I7lIWfjCCN4Pd3p
 tPcFm6M3VoeWej7BAwDjXXeY4X7bYP5raK/revLaNHqzPhjFiqW/VWb0TqbfoY/lWtoo=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=81fMBBSua7UndyD2Nc2hAp/hC7uumfXLBhatTto9hWA=; b=cne7Pu7whqG4Nwuf+RQpQVDLV6
 xxKnfuijbGtFi4LKVM6KpQgWlDBrixET1ee8K8H3pfUfCmEu8LPsLmEQEQ0uN8ezFTDv9YDLXpzzY
 tu/4ZGSuPgkeYq/8Hv1kDbYWcUQFByqBmMSqmrphTihesYJOouWewMqc/w5dXe89un3o=;
Received: from [193.149.48.129] (helo=blue.greenie.muc.de)
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xag6S-0000000010X-2In7 for openvpn-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 21:18:34 +0000
Received: from blue.greenie.muc.de (localhost [127.0.0.1])
 by blue.greenie.muc.de (8.18.1/8.18.1) with ESMTP id 6B7LIPaU019933
 for <openvpn-devel@lists.sourceforge.net>; Mon, 7 Dec 2026 22:18:25 +0100
Received: (from gert@localhost)
 by blue.greenie.muc.de (8.18.2/8.18.1/Submit) id 6B7LIPom019932
 for openvpn-devel@lists.sourceforge.net; Mon, 7 Dec 2026 22:18:25 +0100
From: Gert Doering <gert@greenie.muc.de>
To: openvpn-devel@lists.sourceforge.net
Date: Mon,  7 Dec 2026 22:18:20 +0100
Message-ID: <20261207211824.19918-1-gert@greenie.muc.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <gerrit.1793747232000.I24744f5bc1b036e8abb9c1ec3cca13124aead441@gerrit.openvpn.net>
References: <gerrit.1793747232000.I24744f5bc1b036e8abb9c1ec3cca13124aead441@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 1.3 (+)
X-Headers-End: 1xag6S-0000000010X-2In7
Subject: [Openvpn-devel] [PATCH v1] openvpnserv: let workers clean up when
 stopping on error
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

From: Heiko Hund <heiko@ist.eigentlich.net>

If ConnectNamedPipe() or WaitForMultipleObjects() failed, the service
stopped without waiting for its worker threads, so routes and DNS
settings of running connections were left behind. The service also
reported a wrong exit code.

Signal the workers and wait for them like on a regular stop, and
report the actual error.

Change-Id: I24744f5bc1b036e8abb9c1ec3cca13124aead441
Signed-off-by: Heiko Hund <heiko@ist.eigentlich.net>
Acked-by: Razvan Cojocaru <razvanc@mailbox.org>
Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2115
---

This change was reviewed on Gerrit and approved by at least one
developer. I request to merge it to master.

Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2115
This mail reflects revision 1 of this Change.

Acked-by according to Gerrit (reflected above):
Razvan Cojocaru <razvanc@mailbox.org>

        
diff --git a/src/openvpnserv/interactive.c b/src/openvpnserv/interactive.c
index 37e8667..2def870 100644
--- a/src/openvpnserv/interactive.c
+++ b/src/openvpnserv/interactive.c
@@ -4077,7 +4077,7 @@
             }
             else if (connect_error != ERROR_IO_PENDING)
             {
-                MsgToEventLog(M_SYSERR, L"Could not connect pipe");
+                error = MsgToEventLog(M_SYSERR, L"Could not connect pipe");
                 break;
             }
         }
@@ -4146,10 +4146,7 @@
             CancelIo(pipe);
             if (error == WAIT_FAILED)
             {
-                MsgToEventLog(M_SYSERR, L"WaitForMultipleObjects failed");
-                SetEvent(exit_event);
-                /* Give some time for worker threads to exit and then terminate */
-                Sleep(1000);
+                error = MsgToEventLog(M_SYSERR, L"WaitForMultipleObjects failed");
                 break;
             }
             if (!threads)
@@ -4168,6 +4165,20 @@
         }
     }
 
+    /* Let worker threads undo their changes before stopping */
+    if (threads)
+    {
+        status.dwCurrentState = SERVICE_STOP_PENDING;
+        ReportStatusToSCMgr(service, &status);
+        SetEvent(exit_event);
+        /* handles[0] is io_event, the rest are the worker threads */
+        if (WaitForMultipleObjects(handle_count - 1, handles + 1, TRUE, INFINITE) == WAIT_FAILED)
+        {
+            Sleep(5000); /* if we can't wait, give some time */
+        }
+    }
+    CloseHandleEx(&pipe);
+
 out:
     FreeWaitHandles(handles);
     CloseHandleEx(&io_event);


_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
