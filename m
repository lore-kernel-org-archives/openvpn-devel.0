Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCA7E606A31A
	for <openvpn-devel@archiver.kernel.org>; Tue, 22 Dec 2026 22:06:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=fpO6FiJh;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Po5yMShq;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=M2gYI1W6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=PdtrJHZligl8sbv91IbRNp4GcsKJrmbxx+MDatNLaHQ=; b=fpO6FiJhIz4BDy
	5r8ffZYcxV2+Xo8Qj5+8IDMd6vS7z2FXSLEWSz3peEJDtUFSAFx19W5Pglh13NGWImdY9IU9/5rN4
	vax9Vp/NqfIEN+vXBBaiYmH2lUo2lWKfo+DKoTDWbaWz4ztalR57hxpAZ95p0FouWxeQkFQC7cAjC
	2mU=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xg80C-000000005xC-1n0F;
	Tue, 22 Dec 2026 22:06:36 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@blue4.greenie.muc.de>)
 id 1xg80A-000000005wx-3ugl for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 22:06:34 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=bbm8RdHzatKXECaaOyIjZT4gDHUDyN0vxsRajRGh+TU=; b=Po5yMShq9LN9zYsclswEPl3grs
 Ei2jhg01qDZL89HD0e5WgxvnsDhDoPAoVNneFom+dWViQicN+ON5ybvcc+xBoBiP1LwB1/kyCs01U
 BB9bHmgeyaQfD1Q0CfLAcrC8AxFUzpc/AZUZcabNy8pUjzuvdSBDMzeOR2IsUVDwA9os=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=bbm8RdHzatKXECaaOyIjZT4gDHUDyN0vxsRajRGh+TU=; b=M2gYI1W6+RS2yojKvM2Vh4k/uT
 KQGcG43zaifY54kFYp4/Btp6H9fhVyhh3be7uT2T9tMMgNhsk89j8Gpufqzg8V+C1Tsk+IgpFQMbL
 PtRrNICoRKJJwH0PZRnciCQst4BSDIcBdcoZGOb+29QZ716jzBYdwjYC/uoUULO7e0Ro=;
Received: from [193.149.48.129] (helo=blue.greenie.muc.de)
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xg809-0000000084F-1Gvg for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 22:06:34 +0000
Received: from blue.greenie.muc.de (localhost [127.0.0.1])
 by blue.greenie.muc.de (8.18.1/8.18.1) with ESMTP id 6BMM6Qmn026249
 for <openvpn-devel@lists.sourceforge.net>; Tue, 22 Dec 2026 23:06:26 +0100
Received: (from gert@localhost)
 by blue.greenie.muc.de (8.18.2/8.18.1/Submit) id 6BMM6QPl026248
 for openvpn-devel@lists.sourceforge.net; Tue, 22 Dec 2026 23:06:26 +0100
From: Gert Doering <gert@greenie.muc.de>
To: openvpn-devel@lists.sourceforge.net
Date: Tue, 22 Dec 2026 23:06:21 +0100
Message-ID: <20261222220626.26222-1-gert@greenie.muc.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <gerrit.1797874601000.Id23036489d6b5aabfe0654f818902e9786ebbb8d@gerrit.openvpn.net>
References: <gerrit.1797874601000.Id23036489d6b5aabfe0654f818902e9786ebbb8d@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 1.3 (+)
X-Headers-End: 1xg809-0000000084F-1Gvg
Subject: [Openvpn-devel] [PATCH v2] Windows: make overlapped_io->status a
 DWORD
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

From: Frank Lichtenheld <frank@lichtenheld.com>

We fill it with GetLastError() mostly, so
this fits.

While looking at the code, fix some other
sign conversion warnings related to
overlapped_io.

Change-Id: Id23036489d6b5aabfe0654f818902e9786ebbb8d
Signed-off-by: Frank Lichtenheld <frank@lichtenheld.com>
Acked-by: Razvan Cojocaru <razvanc@mailbox.org>
Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2460
---

This change was reviewed on Gerrit and approved by at least one
developer. I request to merge it to master.

Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2460
This mail reflects revision 2 of this Change.

Acked-by according to Gerrit (reflected above):
Razvan Cojocaru <razvanc@mailbox.org>

        
diff --git a/src/openvpn/tun.c b/src/openvpn/tun.c
index cfe3e84..f6fbda8 100644
--- a/src/openvpn/tun.c
+++ b/src/openvpn/tun.c
@@ -3387,13 +3387,13 @@
         tt->reads.buf = tt->reads.buf_init;
 
         int len = maxsize ? maxsize : BLEN(&tt->reads.buf);
-        ASSERT(len <= BLEN(&tt->reads.buf));
+        ASSERT(len > 0 && len <= BLEN(&tt->reads.buf));
 
         /* the overlapped read will signal this event on I/O completion */
         ASSERT(ResetEvent(tt->reads.overlapped.hEvent));
 
         status =
-            ReadFile(tt->hand, BPTR(&tt->reads.buf), len, &tt->reads.size, &tt->reads.overlapped);
+            ReadFile(tt->hand, BPTR(&tt->reads.buf), (DWORD)len, &tt->reads.size, &tt->reads.overlapped);
 
         if (status) /* operation completed immediately? */
         {
@@ -3408,7 +3408,7 @@
         }
         else
         {
-            const int err = GetLastError();
+            const DWORD err = GetLastError();
             if (err == ERROR_IO_PENDING) /* operation queued? */
             {
                 tt->reads.iostate = IOSTATE_QUEUED;
@@ -3445,7 +3445,7 @@
         /* the overlapped write will signal this event on I/O completion */
         ASSERT(ResetEvent(tt->writes.overlapped.hEvent));
 
-        status = WriteFile(tt->hand, BPTR(&tt->writes.buf), BLEN(&tt->writes.buf), &tt->writes.size,
+        status = WriteFile(tt->hand, BPTR(&tt->writes.buf), (DWORD)BLEN(&tt->writes.buf), &tt->writes.size,
                            &tt->writes.overlapped);
 
         if (status) /* operation completed immediately? */
@@ -3462,7 +3462,7 @@
         }
         else
         {
-            const int err = GetLastError();
+            const DWORD err = GetLastError();
             if (err == ERROR_IO_PENDING) /* operation queued? */
             {
                 tt->writes.iostate = IOSTATE_QUEUED;
@@ -3487,7 +3487,7 @@
 int
 tun_write_win32(struct tuntap *tt, const struct buffer *buf)
 {
-    int err = 0;
+    DWORD err = 0;
     int status = 0;
     if (overlapped_io_active(&tt->writes))
     {
diff --git a/src/openvpn/win32.h b/src/openvpn/win32.h
index 4a15fb1..4609627 100644
--- a/src/openvpn/win32.h
+++ b/src/openvpn/win32.h
@@ -210,7 +210,7 @@
     OVERLAPPED overlapped;
     DWORD size;
     DWORD flags;
-    int status;
+    DWORD status;
     bool addr_defined;
     union
     {


_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
