Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 100F1606A32A
	for <openvpn-devel@archiver.kernel.org>; Tue,  1 Dec 2026 20:38:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=bOjQJHNV;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=KXxsFMSj;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=l7LF0hNN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ulGmKaZUbLlYjrdabAhZ/5piSS4Lm4NcsCB9Z/No06g=; b=bOjQJHNVPZGTrt
	/5cvNNS4fdtltJd6jHO5XM5AKt+ut/gQyTILumcmt7CEEvjx6W64PR2IKX9ksesQY4vpqlpb0OL3e
	iE9xqNoZlzf3IBzOUjA9Cp48+CmBRTxCu0AFUzuPBcGQ+BhaSZgR9f1up1akxn2E5nqKhRCJuLVtd
	YNk=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xYUcb-000000003Ux-3AbJ;
	Tue, 01 Dec 2026 20:38:41 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@blue4.greenie.muc.de>)
 id 1xYUca-000000003Ur-2ZNi for openvpn-devel@lists.sourceforge.net;
 Tue, 01 Dec 2026 20:38:40 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=4XAo9SERYcPlSPEtZ41IZ+GzQ/yNRuXBsE5Sipfs/6k=; b=KXxsFMSjvQmmBryNhbVLyyZgDw
 SynlmcH+sTs6aAeCmJaRK/DiWV/xoosA8jDw2AcrQXfrsAV2pzjJXYMHwB9hPAsHwaLgTNXVIbBgY
 IzL2/8hXoEO0LYDIO/od+HgYTXvfhlyqy0OfE8cU2y027nlFWTIftok09V67aidZwjOU=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=4XAo9SERYcPlSPEtZ41IZ+GzQ/yNRuXBsE5Sipfs/6k=; b=l7LF0hNNBix5fxM0TUo0l1dHUw
 BbnZEpGq4cYAAmu3iIOl7iA9PHCiyiFoDpgFprF6dyyxSsznC6/Q3KMUGOdxG5lqvtuOiTomKwp/T
 9k/VRA1GUdHRKvE02cGeJfOVLMrcKM2i3650IHEz6kVF1My4a7+A0ctXhoUWEgxmUV3s=;
Received: from [193.149.48.129] (helo=blue.greenie.muc.de)
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xYUcY-000000004S1-3tvR for openvpn-devel@lists.sourceforge.net;
 Tue, 01 Dec 2026 20:38:40 +0000
Received: from blue.greenie.muc.de (localhost [127.0.0.1])
 by blue.greenie.muc.de (8.18.1/8.18.1) with ESMTP id 6B1KcW2b004799
 for <openvpn-devel@lists.sourceforge.net>; Tue, 1 Dec 2026 21:38:32 +0100
Received: (from gert@localhost)
 by blue.greenie.muc.de (8.18.2/8.18.1/Submit) id 6B1KcWv8004798
 for openvpn-devel@lists.sourceforge.net; Tue, 1 Dec 2026 21:38:32 +0100
From: Gert Doering <gert@greenie.muc.de>
To: openvpn-devel@lists.sourceforge.net
Date: Tue,  1 Dec 2026 21:38:26 +0100
Message-ID: <20261201203831.4783-1-gert@greenie.muc.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <gerrit.1796058651000.Ie5d209e05b6882ef679e5c5d95711c8f416515d6@gerrit.openvpn.net>
References: <gerrit.1796058651000.Ie5d209e05b6882ef679e5c5d95711c8f416515d6@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 1.3 (+)
X-Headers-End: 1xYUcY-000000004S1-3tvR
Subject: [Openvpn-devel] [PATCH v2] fdmisc: Avoid sign conversion warning on
 Windows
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

ioctlsocket takes a long but at least MinGW
defines the ioctl numbers as unsigned long,
so a cast is required.

Change-Id: Ie5d209e05b6882ef679e5c5d95711c8f416515d6
Signed-off-by: Frank Lichtenheld <frank@lichtenheld.com>
Acked-by: Razvan Cojocaru <razvanc@mailbox.org>
Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2379
---

This change was reviewed on Gerrit and approved by at least one
developer. I request to merge it to master.

Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2379
This mail reflects revision 2 of this Change.

Acked-by according to Gerrit (reflected above):
Razvan Cojocaru <razvanc@mailbox.org>

        
diff --git a/src/openvpn/fdmisc.c b/src/openvpn/fdmisc.c
index e715964..e9d310f 100644
--- a/src/openvpn/fdmisc.c
+++ b/src/openvpn/fdmisc.c
@@ -31,18 +31,13 @@
 
 #include "memdbg.h"
 
-#if defined(_WIN32) && (defined(__GNUC__) || defined(__clang__))
-#pragma GCC diagnostic push
-#pragma GCC diagnostic ignored "-Wsign-conversion"
-#endif
-
 /* Set a file descriptor to non-blocking */
 bool
 set_nonblock_action(socket_descriptor_t fd)
 {
 #ifdef _WIN32
     u_long arg = 1;
-    if (ioctlsocket(fd, FIONBIO, &arg))
+    if (ioctlsocket(fd, (long)FIONBIO, &arg))
     {
         return false;
     }
@@ -55,10 +50,6 @@
     return true;
 }
 
-#if defined(_WIN32) && (defined(__GNUC__) || defined(__clang__))
-#pragma GCC diagnostic pop
-#endif
-
 /* Set a file descriptor to not be passed across execs */
 bool
 set_cloexec_action(socket_descriptor_t fd)


_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
