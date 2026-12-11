Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FBC3606A31D
	for <openvpn-devel@archiver.kernel.org>; Fri, 11 Dec 2026 15:26:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=giibAted;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=AfZO/k+f;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=IYlgo8Yc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=MJK48ZxsRCeNzH91sGSgqRSBCJrZKMZ6Rgw3AParsXE=; b=giibAtedJz7qok
	ykGa8SSjoiaBVDD2e4GWAwTM5gw2lOyplXinR3TtxwEKH+h7igNCcxoc9Vr6YQ6DmUD3gUlRGpPIy
	opB6B6xsJMr22msanQoLjcK0mILmkuOk6pUY7+cBu+nbcLJnrK6v61M0kTlSreJLIXvC1aXSvN2N9
	cW0=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xc2W5-0000000018J-0mpj;
	Fri, 11 Dec 2026 15:26:37 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@blue4.greenie.muc.de>)
 id 1xc2Vm-0000000016Y-0aUZ for openvpn-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 15:26:18 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=/TXgVFs3KqgdjPY9jDMpwDgkb68nG06ovB++tMg227Y=; b=AfZO/k+f0X0P7QZPPMD6Y2JrFk
 sAjZe+c6YKVc2YiK90Ym6ryEjpxTA13uYjVf+NoGiM13tKM5ZPoEYAyOMOBIKzzdkHDCVa5hF0DY0
 fCmB6HU0+Uofb/MYVT8xQbZugfVKVDHUdVoS3zsARFzjvqTeGRQcsCPi6/HPW/Lh8HHc=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=/TXgVFs3KqgdjPY9jDMpwDgkb68nG06ovB++tMg227Y=; b=IYlgo8Ycl6p0b9m3TaJSZkmXuw
 3ceCQh+E6C/OWwhdeM72WaW2r+9uWiFPjIlwL5vGn7sdd8q506NDFEiYxRAHz1dHHcoracyJtMlu0
 3kXntJ4hnfFi1Uetu9nWoNIGD+tnLzzW3/Oo3b7KgOBcS/qi4GLDzje7Ss02buCTU9is=;
Received: from [193.149.48.129] (helo=blue.greenie.muc.de)
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xc2Vb-0000000039J-1JHw for openvpn-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 15:26:08 +0000
Received: from blue.greenie.muc.de (localhost [127.0.0.1])
 by blue.greenie.muc.de (8.18.1/8.18.1) with ESMTP id 6BBFQ05l020499
 for <openvpn-devel@lists.sourceforge.net>; Fri, 11 Dec 2026 16:26:00 +0100
Received: (from gert@localhost)
 by blue.greenie.muc.de (8.18.2/8.18.1/Submit) id 6BBFQ0m1020498
 for openvpn-devel@lists.sourceforge.net; Fri, 11 Dec 2026 16:26:00 +0100
From: Gert Doering <gert@greenie.muc.de>
To: openvpn-devel@lists.sourceforge.net
Date: Fri, 11 Dec 2026 16:25:55 +0100
Message-ID: <20261211152600.20484-1-gert@greenie.muc.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <gerrit.1796940890000.I027a4a354b355f562849b20a893f3121946b9ad2@gerrit.openvpn.net>
References: <gerrit.1796940890000.I027a4a354b355f562849b20a893f3121946b9ad2@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 1.3 (+)
X-Headers-End: 1xc2Vb-0000000039J-1JHw
Subject: [Openvpn-devel] [PATCH v2] mtu: Make BUF_SIZE a size_t to avoid
 conversion warnings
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

It is only used as argument to calls of alloc_buf(_gc)
so it should be size_t everywhere. In the case of
reliable_init this call was indirect, so change the
buf_size param to be size_t as well.

Change-Id: I027a4a354b355f562849b20a893f3121946b9ad2
Signed-off-by: Frank Lichtenheld <frank@lichtenheld.com>
Acked-by: Razvan Cojocaru <razvanc@mailbox.org>
Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2418
---

This change was reviewed on Gerrit and approved by at least one
developer. I request to merge it to master.

Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2418
This mail reflects revision 2 of this Change.

Acked-by according to Gerrit (reflected above):
Razvan Cojocaru <razvanc@mailbox.org>

        
diff --git a/src/openvpn/mtu.h b/src/openvpn/mtu.h
index 8f07e75..5d98ffe 100644
--- a/src/openvpn/mtu.h
+++ b/src/openvpn/mtu.h
@@ -185,7 +185,7 @@
  * data. Also crypto needs an extra block for encryption. Therefore tailroom is
  * larger than the headroom.
  */
-#define BUF_SIZE(f) ((f)->buf.headroom + (f)->buf.payload_size + (f)->buf.tailroom)
+#define BUF_SIZE(f) ((size_t)((f)->buf.headroom + (f)->buf.payload_size + (f)->buf.tailroom))
 
 /*
  * Function prototypes.
diff --git a/src/openvpn/reliable.c b/src/openvpn/reliable.c
index b045b1f..21aed2f 100644
--- a/src/openvpn/reliable.c
+++ b/src/openvpn/reliable.c
@@ -317,7 +317,7 @@
 #endif
 
 void
-reliable_init(struct reliable *rel, int buf_size, int offset, int array_size, bool hold)
+reliable_init(struct reliable *rel, size_t buf_size, int offset, int array_size, bool hold)
 {
     CLEAR(*rel);
     ASSERT(array_size > 0 && array_size <= RELIABLE_CAPACITY);
diff --git a/src/openvpn/reliable.h b/src/openvpn/reliable.h
index 7b6fced..7f05d3e 100644
--- a/src/openvpn/reliable.h
+++ b/src/openvpn/reliable.h
@@ -262,7 +262,7 @@
  *     structure can store simultaneously.
  * @param hold description
  */
-void reliable_init(struct reliable *rel, int buf_size, int offset, int array_size, bool hold);
+void reliable_init(struct reliable *rel, size_t buf_size, int offset, int array_size, bool hold);
 
 /**
  * Free allocated memory associated with a reliable structure and the pointer


_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
