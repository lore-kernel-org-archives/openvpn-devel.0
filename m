Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43A7E606A31C
	for <openvpn-devel@archiver.kernel.org>; Mon, 30 Nov 2026 19:01:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=h8Ebip96;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=PqKMZTJS;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=X4t+gYxv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=xem+BU6Z+pMWq4A5mWZPk3vl9szvT7CTqGlBqX6You0=; b=h8Ebip96iGmQFL
	RhOkUuQ2iekQQw1GDutEMGpaqXLIpo3SJfO4Fv3JdFHr/Ug8jOZZ4lB20jHYH7xK9xDgqiJawbqii
	tUPOBNb5r4cXRz1mNqc24RXjk3K9XPLRA2Xv+UHkEvY/ScgVcdQHB+onowxJmtuOjSkPUNxjSg8q1
	Y8A=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xY6cb-000000000K1-20E4;
	Mon, 30 Nov 2026 19:01:05 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@blue4.greenie.muc.de>)
 id 1xY6cZ-000000000Jv-3NPd for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 19:01:03 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=v0pgtfVVaiMwi5V+QGwie9A2XlkcLzjIyzHLLxfC+qo=; b=PqKMZTJSLLrgc3YwidfwfPKx++
 Td7BqSVG+0JdsuN0xQ33NNnGRqN/NgAwhgiKFharytkI046GQsfgENkK9GZTNDXQHzv2FwUCj8cZ9
 6HE6gpKpDyK2sgwo+0WjjCJSEh5ju+fb40uYRNR0HONz2y8TlLwPC3iL4c1HvfbYrwzw=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=v0pgtfVVaiMwi5V+QGwie9A2XlkcLzjIyzHLLxfC+qo=; b=X4t+gYxvpia4SvnCWv4YHSZsxs
 Bbb1LCOz7Cfi/5+4O7ohzJI7WIxj1/NT4QBphTtxUKAO5QjrW1hQPVm1fmBva4X5GwD9imfs75UHZ
 5ToJjiCoEcNHOEaO6SdywPMaxWB2CkUhGG9hHEzpFtVIFhfDTTbEQit9TGAC2/9OjPCE=;
Received: from [193.149.48.129] (helo=blue.greenie.muc.de)
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xY6cX-0000000083T-2xeF for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 19:01:03 +0000
Received: from blue.greenie.muc.de (localhost [127.0.0.1])
 by blue.greenie.muc.de (8.18.1/8.18.1) with ESMTP id 6AUJ0sMU007663
 for <openvpn-devel@lists.sourceforge.net>; Mon, 30 Nov 2026 20:00:54 +0100
Received: (from gert@localhost)
 by blue.greenie.muc.de (8.18.2/8.18.1/Submit) id 6AUJ0sh3007662
 for openvpn-devel@lists.sourceforge.net; Mon, 30 Nov 2026 20:00:54 +0100
From: Gert Doering <gert@greenie.muc.de>
To: openvpn-devel@lists.sourceforge.net
Date: Mon, 30 Nov 2026 20:00:48 +0100
Message-ID: <20261130190054.7645-1-gert@greenie.muc.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <gerrit.1794924454000.I06302e82cdc7c98503430500daa4ec95f5ce961f@gerrit.openvpn.net>
References: <gerrit.1794924454000.I06302e82cdc7c98503430500daa4ec95f5ce961f@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 1.3 (+)
X-Headers-End: 1xY6cX-0000000083T-2xeF
Subject: [Openvpn-devel] [PATCH v3] manage: stop polling the listen socket
 while a client is connected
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

From: Gianmarco De Gregori <gianmarco@mandelbit.com>

In server mode the management listen socket stays in the persistent
event set after a client is accepted. A second connection queued on it
keeps it readable, so every event wait returns immediately for the
management, management_io() finds nothing to do on the client socket,
and the server spins at 100% CPU while timers starve.

Remove sd_top from the event set on accept; it is re-added when the
state goes back to MS_LISTEN. Reset the cached state on removal, so the
next update registers the right socket even after an accept or close in
a standalone management loop, and skip the removal when nothing is
registered.

Trac: #681
Change-Id: I06302e82cdc7c98503430500daa4ec95f5ce961f
Signed-off-by: Gianmarco De Gregori <gianmarco@mandelbit.com>
Acked-by: Razvan Cojocaru <razvanc@mailbox.org>
Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2212
---

This change was reviewed on Gerrit and approved by at least one
developer. I request to merge it to master.

Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2212
This mail reflects revision 3 of this Change.

Acked-by according to Gerrit (reflected above):
Razvan Cojocaru <razvanc@mailbox.org>

        
diff --git a/src/openvpn/manage.c b/src/openvpn/manage.c
index bada1ae..a3e8be6a 100644
--- a/src/openvpn/manage.c
+++ b/src/openvpn/manage.c
@@ -344,6 +344,17 @@
 #endif
 }
 
+#ifndef _WIN32
+static void
+man_delete_event(struct management *man, const socket_descriptor_t sd)
+{
+    if (man->persist.callback.delete_event)
+    {
+        (*man->persist.callback.delete_event)(man->persist.callback.arg, sd);
+    }
+}
+#endif
+
 static void
 man_close_socket(struct management *man, const socket_descriptor_t sd)
 {
@@ -352,10 +363,7 @@
      * Windows doesn't need this because the ne32 event is permanently
      * enabled at struct management scope.
      */
-    if (man->persist.callback.delete_event)
-    {
-        (*man->persist.callback.delete_event)(man->persist.callback.arg, sd);
-    }
+    man_delete_event(man, sd);
 #endif
     openvpn_close_socket(sd);
 }
@@ -2070,6 +2078,8 @@
         {
 #ifdef _WIN32
             man_stop_ne32(man);
+#else
+            man_delete_event(man, man->connection.sd_top);
 #endif
         }
 
diff --git a/src/openvpn/multi.c b/src/openvpn/multi.c
index 900b5a3..4113f26 100644
--- a/src/openvpn/multi.c
+++ b/src/openvpn/multi.c
@@ -4057,9 +4057,10 @@
 management_delete_event(void *arg, event_t event)
 {
     struct multi_context *m = (struct multi_context *)arg;
-    if (m->multi_io)
+    if (m->multi_io && m->multi_io->management_persist_flags)
     {
         multi_io_delete_event(m->multi_io, event);
+        m->multi_io->management_persist_flags = 0;
     }
 }
 


_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
