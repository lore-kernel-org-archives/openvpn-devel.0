Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B856606A31C
	for <openvpn-devel@archiver.kernel.org>; Mon,  7 Dec 2026 21:52:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=TBRHyd0d;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=bGUb/Hxr;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=YhiDVdkI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=oCklVZpOWnebPnQMKQRVt43QaSD5g/wiNpJ9EgfwcmE=; b=TBRHyd0dTJBvor
	Tc/tH145wpM4OTCkAnAyhDZezV+DDABZoiL8utIHROHKenbZffgwnTnGpB5QKDnRqVgWhJzrr6/kP
	EBFh2lCXPRDImkjBF5YqSPVcvEQsyNV4IwfF9F246fl42S8irhFceCuzEPet8bzQhpF+yUAb0YlrB
	9HU=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xagdJ-0000000080k-3wql;
	Mon, 07 Dec 2026 21:52:29 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@blue4.greenie.muc.de>)
 id 1xagdJ-0000000080d-0121 for openvpn-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 21:52:29 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=QiV9l8kV4+zZ0Rqifk0WNGM+SFZoCJZtH0V0PD6ofKk=; b=bGUb/HxrfsvTsuqFpxUH2bVWnO
 VM/EeRAEJc9WBPVoAPWXUPTaB4QBIWA9YiiB6fVhrFTFgzm3Pwqhr11zmEFdUF1GPwtK3euG7z6Gr
 Y6HCqb7ACyYA1Wm0LBBwUnFsFPddDc5s3qMOZqyV2oC+WpL9LHpY6EXghEaVv3TiogTU=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=QiV9l8kV4+zZ0Rqifk0WNGM+SFZoCJZtH0V0PD6ofKk=; b=YhiDVdkIvqrMypU39XNuOxRQxW
 CXQ9zIOoVvxL+u1erF65Zd+05DswnmDlk5mU3W7AruCiepBzqxlLYBgIykboljKcbuov6cBgeUIoS
 bfF0xvu5IEC0wmXCiigrnhSau/h6RDePuiRogO41Q0uJONrAWbNLg4AFFnbMxEYW8i34=;
Received: from [193.149.48.129] (helo=blue.greenie.muc.de)
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xagdH-000000006nz-0we6 for openvpn-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 21:52:28 +0000
Received: from blue.greenie.muc.de (localhost [127.0.0.1])
 by blue.greenie.muc.de (8.18.1/8.18.1) with ESMTP id 6B7LqKeq023307
 for <openvpn-devel@lists.sourceforge.net>; Mon, 7 Dec 2026 22:52:20 +0100
Received: (from gert@localhost)
 by blue.greenie.muc.de (8.18.2/8.18.1/Submit) id 6B7LqKdX023306
 for openvpn-devel@lists.sourceforge.net; Mon, 7 Dec 2026 22:52:20 +0100
From: Gert Doering <gert@greenie.muc.de>
To: openvpn-devel@lists.sourceforge.net
Date: Mon,  7 Dec 2026 22:52:15 +0100
Message-ID: <20261207215220.23294-1-gert@greenie.muc.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <gerrit.1796223614000.I237e59c490fb50003f207b56c743429f78fc4b8e@gerrit.openvpn.net>
References: <gerrit.1796223614000.I237e59c490fb50003f207b56c743429f78fc4b8e@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 1.3 (+)
X-Headers-End: 1xagdH-000000006nz-0we6
Subject: [Openvpn-devel] [PATCH v1] Avoid sign conversion warnings related
 to FD_* in musl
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

In musl FD_* do unsigned operations of the operand
without casting. glibc uses explicit casting where
required. Cast the operands to an unsigned value
so that both libraries are happy.

The surrounding code already ensures that the
fd is non-negative, so this is safe.

This does not work on Windows, but most of the
code is guarded by #if SELECT, which is non-Windows
anyway.

Change-Id: I237e59c490fb50003f207b56c743429f78fc4b8e
Signed-off-by: Frank Lichtenheld <frank@lichtenheld.com>
Acked-by: Razvan Cojocaru <razvanc@mailbox.org>
Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2390
---

This change was reviewed on Gerrit and approved by at least one
developer. I request to merge it to master.

Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2390
This mail reflects revision 1 of this Change.

Acked-by according to Gerrit (reflected above):
Razvan Cojocaru <razvanc@mailbox.org>

        
diff --git a/src/openvpn/event.c b/src/openvpn/event.c
index c4a856d..06df285 100644
--- a/src/openvpn/event.c
+++ b/src/openvpn/event.c
@@ -964,8 +964,8 @@
 
     if (event >= 0 && event < ses->capacity)
     {
-        FD_CLR(event, &ses->readfds);
-        FD_CLR(event, &ses->writefds);
+        FD_CLR((unsigned int)event, &ses->readfds);
+        FD_CLR((unsigned int)event, &ses->writefds);
         ses->args[event] = NULL;
     }
     else
@@ -1006,7 +1006,7 @@
             }
             else
             {
-                FD_CLR(event, &ses->readfds);
+                FD_CLR((unsigned int)event, &ses->readfds);
             }
             if (rwflags & EVENT_WRITE)
             {
@@ -1014,7 +1014,7 @@
             }
             else
             {
-                FD_CLR(event, &ses->writefds);
+                FD_CLR((unsigned int)event, &ses->writefds);
             }
         }
     }
@@ -1029,11 +1029,11 @@
 se_wait_return(struct se_set *ses, const fd_set *read, const fd_set *write, struct event_set_return *out,
                int outlen)
 {
-    int i, j = 0;
-    for (i = 0; i <= ses->maxfd && j < outlen; ++i)
+    int j = 0;
+    for (int i = 0; i <= ses->maxfd && j < outlen; ++i)
     {
-        const bool r = FD_ISSET(i, read);
-        const bool w = FD_ISSET(i, write);
+        const bool r = FD_ISSET((unsigned int)i, read);
+        const bool w = FD_ISSET((unsigned int)i, write);
         if (r || w)
         {
             out->rwflags = 0;
diff --git a/src/openvpn/fdmisc.h b/src/openvpn/fdmisc.h
index 15ee3cd..732427b 100644
--- a/src/openvpn/fdmisc.h
+++ b/src/openvpn/fdmisc.h
@@ -35,23 +35,19 @@
 
 void set_cloexec(socket_descriptor_t fd);
 
-#if defined(__GNUC__) || defined(__clang__)
-#pragma GCC diagnostic push
-#pragma GCC diagnostic ignored "-Wsign-conversion"
-#endif
-
 static inline void
 openvpn_fd_set(socket_descriptor_t fd, fd_set *setp)
 {
 #ifndef _WIN32 /* The Windows FD_SET() implementation does not overflow */
     ASSERT(fd >= 0 && fd < FD_SETSIZE);
-#endif
+    /* fd is known to be non-negative here; the cast avoids
+     * -Wsign-conversion with libc implementations (e.g. musl)
+     * whose FD_SET() does unsigned arithmetic on the descriptor */
+    FD_SET((unsigned int)fd, setp);
+#else
     FD_SET(fd, setp);
+#endif
 }
 #undef FD_SET /* prevent direct use of FD_SET() */
 
-#if defined(__GNUC__) || defined(__clang__)
-#pragma GCC diagnostic pop
-#endif
-
-#endif /* FD_MISC_H */
+#endif        /* FD_MISC_H */


_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
