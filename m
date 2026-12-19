Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 393F1606A32F
	for <openvpn-devel@archiver.kernel.org>; Sat, 19 Dec 2026 12:57:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=F9XnlZUG;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=KJHllNIF;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=jcotled2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=MEWi310j6OW64+se29VcQOE93EWpWIIVvp8qPUTRimc=; b=F9XnlZUG8U1hHl
	6rynvlHTC4eItMlT3F8Qk6skIHXxJaxTObHaVQ/BVgj6d/2qg4j+UAzbTllClbraTQHEqhi5REyXV
	7VoAvToOf9gY3w3rOFC54zx6QKxeY2AQw8YWInsWoWlWjB2PQ8j4/hE2VKqsPWVymNnqDAmyl6p2n
	MCk=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xeu0K-0000000056I-0rh9;
	Sat, 19 Dec 2026 12:57:40 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@blue4.greenie.muc.de>)
 id 1xeu0I-00000000564-3bHc for openvpn-devel@lists.sourceforge.net;
 Sat, 19 Dec 2026 12:57:38 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=9rPkDM3TmZu2zJmmlUNZvmLY2L9qc/7Tn5ZnEJseYRs=; b=KJHllNIFio9uGDe0c6/pOIZL0w
 J21/k8Lsl0W6KfVZmGqCNpve99qkbbebc7NwB/sqvf5L/xV59XNEr9tpVLG6yHuc7B7mV299DsF/1
 /CIO1BVxM9Ss6141rttpbiENzet5qY2F6b9vVB+k72zaGPeZIUjBO3FBtySd/Pp/sjU4=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=9rPkDM3TmZu2zJmmlUNZvmLY2L9qc/7Tn5ZnEJseYRs=; b=jcotled2A1aKVYNMKlObv5YnQo
 0Q5kMX72srvKIbuieCwxCWW5o/L3a7RdeFFVMyXcE22XG1cCbj1lSk+UMvTBqKSXdCro5CM2xdw89
 +MguWWUicxEjxKJS9qbpVaogMYvmEULriyM8NBIAGTDHP/cb5ybaAzBNVKcwwXzcRPQ0=;
Received: from [193.149.48.129] (helo=blue.greenie.muc.de)
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xeu0H-000000005VN-0D2P for openvpn-devel@lists.sourceforge.net;
 Sat, 19 Dec 2026 12:57:38 +0000
Received: from blue.greenie.muc.de (localhost [127.0.0.1])
 by blue.greenie.muc.de (8.18.1/8.18.1) with ESMTP id 6BJCvTaJ006286
 for <openvpn-devel@lists.sourceforge.net>; Sat, 19 Dec 2026 13:57:29 +0100
Received: (from gert@localhost)
 by blue.greenie.muc.de (8.18.2/8.18.1/Submit) id 6BJCvT0Y006285
 for openvpn-devel@lists.sourceforge.net; Sat, 19 Dec 2026 13:57:29 +0100
From: Gert Doering <gert@greenie.muc.de>
To: openvpn-devel@lists.sourceforge.net
Date: Sat, 19 Dec 2026 13:57:24 +0100
Message-ID: <20261219125729.6273-1-gert@greenie.muc.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <gerrit.1797359970000.I3540ad68263f739f8ccbcd919bf2f96215ab35a5@gerrit.openvpn.net>
References: <gerrit.1797359970000.I3540ad68263f739f8ccbcd919bf2f96215ab35a5@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 1.3 (+)
X-Headers-End: 1xeu0H-000000005VN-0D2P
Subject: [Openvpn-devel] [PATCH v2] options: warn if --hand-window is not
 larger than --tls-timeout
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
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Razvan Cojocaru <razvanc@mailbox.org>

With --hand-window not larger than --tls-timeout, the handshake
expires before the first control packet is retransmitted, so a
single lost packet fails it.

Change-Id: I3540ad68263f739f8ccbcd919bf2f96215ab35a5
Signed-off-by: Razvan Cojocaru <razvanc@mailbox.org>
Acked-by: Arne Schwabe <arne-openvpn@rfc2549.org>
Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2433
---

This change was reviewed on Gerrit and approved by at least one
developer. I request to merge it to master.

Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2433
This mail reflects revision 2 of this Change.

Acked-by according to Gerrit (reflected above):
Arne Schwabe <arne-openvpn@rfc2549.org>

        
diff --git a/doc/man-sections/tls-options.rst b/doc/man-sections/tls-options.rst
index de4d324..3aa710c 100644
--- a/doc/man-sections/tls-options.rst
+++ b/doc/man-sections/tls-options.rst
@@ -211,7 +211,8 @@
   seconds). If the handshake fails we will attempt to reset our connection
   with our peer and try again. Even in the event of handshake failure we
   will still use our expiring key for up to ``--tran-window`` seconds to
-  maintain continuity of transmission of tunnel data.
+  maintain continuity of transmission of tunnel data. Should be larger than
+  ``--tls-timeout``.
 
   The ``--hand-window`` parameter also controls the amount of time that
   the OpenVPN client repeats the pull request until it times out.
diff --git a/src/openvpn/options.c b/src/openvpn/options.c
index 05583c6..748d781 100644
--- a/src/openvpn/options.c
+++ b/src/openvpn/options.c
@@ -2551,6 +2551,14 @@
 
     dns_options_verify(M_FATAL, &o->dns_options);
 
+    if (o->handshake_window <= o->tls_timeout)
+    {
+        msg(M_WARN,
+            "WARNING: --hand-window (%d) is not larger than --tls-timeout (%d), "
+            "a single lost control packet will cause the handshake to fail",
+            o->handshake_window, o->tls_timeout);
+    }
+
     if (dco_enabled(o))
     {
         if (o->enable_c2c)


_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
