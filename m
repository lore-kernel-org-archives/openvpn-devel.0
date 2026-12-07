Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03752606A338
	for <openvpn-devel@archiver.kernel.org>; Mon,  7 Dec 2026 21:52:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=JnTUjszi;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=QrLlVR3l;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=hV3QMjts
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=fOLWHfjkYCa8h3ynPZL0XmLs66qsGzmIE0F9hgWIipc=; b=JnTUjsziX4VtQN
	X+79aPkGudGgkqSf9BUfLKgejE9EVtluNawwjT+a13VOL8v9AgYjRRhaHEHyVZDLdTZ4fH1JfuMaG
	H+/yTgfDSodlmx6seuS0WsSi24XOyjbAT1HWHHVJJlZj5LFVIy8IlS829xd0pkuyb2pjyTndsnn7b
	A2o=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xagdB-000000005yE-37dW;
	Mon, 07 Dec 2026 21:52:21 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@blue4.greenie.muc.de>)
 id 1xagcj-000000005xg-3eew for openvpn-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 21:51:53 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=nNxupz1hi4BXgQxBzsAJ/XNwTloYm4AwLcePw8KjFMQ=; b=QrLlVR3lqEA1GdHRpPrP+8C40V
 vTLs9LRXK9YvqjnXifPrv7EdSrnWKspbFi5CA41waQqt2d9xmXoudT6cwXwPn8tfLYHzEw/5uVDob
 y2v6D4JEgLKsxkimt7hrczdMfSIHXpbtqj+oFWeQzbWX5Ce+vhYFTzlG31DiBL/ZOZFs=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=nNxupz1hi4BXgQxBzsAJ/XNwTloYm4AwLcePw8KjFMQ=; b=hV3QMjtseD/k/MyG42zgcN8Rvk
 QgukQ3aDO2f4gx1GwUZDt/O8j2yTsMXlLW1aq4xTxqQGFoKSSXi8Gc5dbo0cNd5gEdXKWjhxrUbMO
 j+Yi5lYx1SmTVBaRbcKn5/c+C0q/cKSGZXesd/jreIKRrX3UdTbXhnls2AdhJnP0WN/Q=;
Received: from [193.149.48.129] (helo=blue.greenie.muc.de)
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xagci-0000000020L-2ciz for openvpn-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 21:51:53 +0000
Received: from blue.greenie.muc.de (localhost [127.0.0.1])
 by blue.greenie.muc.de (8.18.1/8.18.1) with ESMTP id 6B7Lpjvs023232
 for <openvpn-devel@lists.sourceforge.net>; Mon, 7 Dec 2026 22:51:45 +0100
Received: (from gert@localhost)
 by blue.greenie.muc.de (8.18.2/8.18.1/Submit) id 6B7Lpjos023231
 for openvpn-devel@lists.sourceforge.net; Mon, 7 Dec 2026 22:51:45 +0100
From: Gert Doering <gert@greenie.muc.de>
To: openvpn-devel@lists.sourceforge.net
Date: Mon,  7 Dec 2026 22:51:37 +0100
Message-ID: <20261207215143.23214-1-gert@greenie.muc.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <gerrit.1796223614000.Ic852ce88ca2a25c00c317ee89cae38a6e977773e@gerrit.openvpn.net>
References: <gerrit.1796223614000.Ic852ce88ca2a25c00c317ee89cae38a6e977773e@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 1.3 (+)
X-Headers-End: 1xagci-0000000020L-2ciz
Subject: [Openvpn-devel] [PATCH v1] event: Avoid sign conversion warnings
 related to ALLOC_ARRAY_CLEAR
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

capacity is int, changing that is a big change without
much upside. We already make sure that everything is
positive. So just cast it when used as last argument
to ALLOC_ARRAY_CLEAR and be done with it.

Change-Id: Ic852ce88ca2a25c00c317ee89cae38a6e977773e
Signed-off-by: Frank Lichtenheld <frank@lichtenheld.com>
Acked-by: Razvan Cojocaru <razvanc@mailbox.org>
Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2393
---

This change was reviewed on Gerrit and approved by at least one
developer. I request to merge it to master.

Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2393
This mail reflects revision 1 of this Change.

Acked-by according to Gerrit (reflected above):
Razvan Cojocaru <razvanc@mailbox.org>

        
diff --git a/src/openvpn/event.c b/src/openvpn/event.c
index d083085..a10a4a0 100644
--- a/src/openvpn/event.c
+++ b/src/openvpn/event.c
@@ -486,11 +486,6 @@
 #endif
 }
 
-#if defined(__GNUC__) || defined(__clang__)
-#pragma GCC diagnostic push
-#pragma GCC diagnostic ignored "-Wsign-conversion"
-#endif
-
 static struct event_set *
 we_init(int *maxevents, unsigned int flags)
 {
@@ -519,27 +514,18 @@
     *maxevents = min_int(*maxevents, WSA_MAXIMUM_WAIT_EVENTS);
 
     /* Allocate space for Win32 event handles */
-    ALLOC_ARRAY_CLEAR(wes->events, HANDLE, wes->capacity);
+    ALLOC_ARRAY_CLEAR(wes->events, HANDLE, (size_t)wes->capacity);
 
     /* Allocate space for event_set_return objects */
-    ALLOC_ARRAY_CLEAR(wes->esr, struct event_set_return, wes->capacity);
+    ALLOC_ARRAY_CLEAR(wes->esr, struct event_set_return, (size_t)wes->capacity);
 
     dmsg(D_EVENT_WAIT, "WE_INIT maxevents=%d capacity=%d", *maxevents, wes->capacity);
 
     return (struct event_set *)wes;
 }
 
-#if defined(__GNUC__) || defined(__clang__)
-#pragma GCC diagnostic pop
-#endif
-
 #endif /* _WIN32 */
 
-#if defined(__GNUC__) || defined(__clang__)
-#pragma GCC diagnostic push
-#pragma GCC diagnostic ignored "-Wsign-conversion"
-#endif
-
 #if EPOLL
 
 struct ep_set
@@ -695,7 +681,7 @@
     /* allocate space for epoll_wait return */
     ASSERT(*maxevents > 0);
     eps->maxevents = *maxevents;
-    ALLOC_ARRAY_CLEAR(eps->events, struct epoll_event, eps->maxevents);
+    ALLOC_ARRAY_CLEAR(eps->events, struct epoll_event, (size_t)eps->maxevents);
 
     /* set epoll control fd */
     eps->epfd = fd;
@@ -905,10 +891,10 @@
     pos->capacity = *maxevents;
 
     /* Allocate space for pollfd structures to be passed to poll() */
-    ALLOC_ARRAY_CLEAR(pos->events, struct pollfd, pos->capacity);
+    ALLOC_ARRAY_CLEAR(pos->events, struct pollfd, (size_t)pos->capacity);
 
     /* Allocate space for event_set_return objects */
-    ALLOC_ARRAY_CLEAR(pos->args, void *, pos->capacity);
+    ALLOC_ARRAY_CLEAR(pos->args, void *, (size_t)pos->capacity);
 
     return (struct event_set *)pos;
 }
@@ -1129,16 +1115,12 @@
     ses->capacity = SELECT_MAX_FDS;
 
     /* Allocate space for event_set_return void * args */
-    ALLOC_ARRAY_CLEAR(ses->args, void *, ses->capacity);
+    ALLOC_ARRAY_CLEAR(ses->args, void *, (size_t)ses->capacity);
 
     return (struct event_set *)ses;
 }
 #endif /* SELECT */
 
-#if defined(__GNUC__) || defined(__clang__)
-#pragma GCC diagnostic pop
-#endif
-
 static struct event_set *
 event_set_init_simple(int *maxevents, unsigned int flags)
 {


_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
