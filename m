Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76FDA606A31D
	for <openvpn-devel@archiver.kernel.org>; Tue, 15 Dec 2026 12:39:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=fYpcfqSc;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=gvsCA3Hg;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=WxRxMx0k
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=wsjkNzdzE1l3ymk8DM/2bqM3YqxxqK6+2umdXcWrF/0=; b=fYpcfqScpWuvXC
	o5gb6WWRaKTD0eM/7lqAAv5Blw+rku+nl4XDPwHfWyDZcaw3h25P6zDhyynpTje3ArzakFyLP6C7U
	lVjuW8naYRqIDrGB2RmGTzvI6Pn+qpBdV7TlgHKvduns0CvcC7l7Dvk5uquVdJJu0p3ZsUxu15oMg
	7NM=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xdRoL-000000003jT-0hWb;
	Tue, 15 Dec 2026 12:39:17 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@blue4.greenie.muc.de>)
 id 1xdRoJ-000000003jN-2kIY for openvpn-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 12:39:15 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=l4Byvs0dUuHJzFAx6zBitspfLRtk3wdBK4K8oPbKT54=; b=gvsCA3HgINnWZP/whl3lj17edW
 iawvMIiVrIJEOA1H3F8z4SQE2NK6HmvVI+H3TvXv/Xg/VvrgU5H8mWqU4C/EDCpdEJ61knnQJcxX8
 JH318xdAaW3ccJhUX2Mg6Hw5D37w3vjN0PK+82sysme82ctsE7teW+iV0p1h1qhdEtTk=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=l4Byvs0dUuHJzFAx6zBitspfLRtk3wdBK4K8oPbKT54=; b=WxRxMx0ktZ29PswbWaorVuGVV0
 qWyOO29hbKAE8F4HG1swWTLeCq3nVqdVwshoZV4GveqBWldocrmMw90coxh3ZwRaIOlP3Ni7ulkuF
 Otwhi3Qh0qEwCCaRFw91Ogpt8JpYdrylknxdUAtavzcLgmGnWF6VpKPUAAMXiQTPe7yk=;
Received: from [193.149.48.129] (helo=blue.greenie.muc.de)
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xdRoH-000000006ky-3DVA for openvpn-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 12:39:15 +0000
Received: from blue.greenie.muc.de (localhost [127.0.0.1])
 by blue.greenie.muc.de (8.18.1/8.18.1) with ESMTP id 6BFCd6v6028153
 for <openvpn-devel@lists.sourceforge.net>; Tue, 15 Dec 2026 13:39:06 +0100
Received: (from gert@localhost)
 by blue.greenie.muc.de (8.18.2/8.18.1/Submit) id 6BFCd6AM028150
 for openvpn-devel@lists.sourceforge.net; Tue, 15 Dec 2026 13:39:06 +0100
From: Gert Doering <gert@greenie.muc.de>
To: openvpn-devel@lists.sourceforge.net
Date: Tue, 15 Dec 2026 13:39:01 +0100
Message-ID: <20261215123906.28129-1-gert@greenie.muc.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <gerrit.1796240098000.I5d5781c81fbea73833a9bd6196c583fa18973a57@gerrit.openvpn.net>
References: <gerrit.1796240098000.I5d5781c81fbea73833a9bd6196c583fa18973a57@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 1.3 (+)
X-Headers-End: 1xdRoH-000000006ky-3DVA
Subject: [Openvpn-devel] [PATCH v2] ssl: don't report a missing string
 length as success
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
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Razvan Cojocaru <razvanc@mailbox.org>

read_string() negated the result of buf_read_u16(), so a length that
couldn't be read (-1) came back as 1, a successful read of an empty
string. A key method 2 message that ended before the options, username
or password was accepted as if they had been sent.

Return -1 when the length can't be read and handle a zero length
separately. Document where each result leaves the buffer.

Change-Id: I5d5781c81fbea73833a9bd6196c583fa18973a57
Signed-off-by: Razvan Cojocaru <razvanc@mailbox.org>
Acked-by: Frank Lichtenheld <frank@lichtenheld.com>
Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2397
---

This change was reviewed on Gerrit and approved by at least one
developer. I request to merge it to master.

Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2397
This mail reflects revision 2 of this Change.

Acked-by according to Gerrit (reflected above):
Frank Lichtenheld <frank@lichtenheld.com>

        
diff --git a/src/openvpn/ssl.c b/src/openvpn/ssl.c
index acdc7e5..527d056 100644
--- a/src/openvpn/ssl.c
+++ b/src/openvpn/ssl.c
@@ -1895,20 +1895,31 @@
  * buffer \c buf. Will return the non-negative value if reading was successful.
  * The returned value will include the trailing 0 byte.
  *
- * If the message is over the capacity or could not be read
- * it will return the negative length that was in the
- * header and try to skip the string. If the string cannot be skipped, the
- * buf will stay at the current position or position + 2
+ * If the header itself cannot be read, -1 is returned and the buffer stays
+ * at the current position. If the length reported by the header is zero,
+ * zero is returned and the buffer is at position + 2. If the length reported
+ * by the header is bigger than @p capacity, \c -length is returned and the
+ * buffer is either at position + 2 + length or position + 2 (depending on
+ * whether @c length is also bigger than the length of the buffer). If the
+ * length reported by the header is not bigger than @p capacity but the
+ * string cannot be read, \c -length is returned and the buffer is at
+ * position + 2.
  */
 static int
 read_string(struct buffer *buf, char *str, const unsigned int capacity)
 {
     const int len = buf_read_u16(buf);
-    if (len < 1 || len > (int)capacity)
+    if (len < 0)
+    {
+        return -1;
+    }
+    if (len == 0)
+    {
+        return 0;
+    }
+    if (len > (int)capacity)
     {
         buf_advance(buf, len);
-
-        /* will also return 0 for a no string being present */
         return -len;
     }
     if (!buf_read(buf, str, len))


_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
