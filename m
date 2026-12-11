Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57A1F606A31A
	for <openvpn-devel@archiver.kernel.org>; Fri, 11 Dec 2026 06:58:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=SGOj5RMP;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=gxP+nTjZ;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=XmQC6LvH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=G+r8BUfhK2Ac5anta80WfHqAiCIv2m3xWXbriBZDv48=; b=SGOj5RMP3iuhAq
	SOHKm/Me0VZcVLQ21KL4idU1z6DHzduZXlDgdxOSN/dDogjuacRwtFN2r/HFO/VJVXJ9BeqGq/yys
	tZAvSYBd944JR4GWg5DfkzkpkodLkp/CZ+utUo0DG7l0JVVZ+xVESbk11P6Hn+5GHV2fVRmaqYrMP
	gcU=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xbuaS-000000007lQ-2jUS;
	Fri, 11 Dec 2026 06:58:36 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@blue4.greenie.muc.de>)
 id 1xbuaA-000000007l2-2BvL for openvpn-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 06:58:18 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Oh0p1E37u7jFYU/zfX/BkVXA2wcnfpoUUIumfO8xeOY=; b=gxP+nTjZ/By+5p5Oiy4otHx9As
 xysCJpSAQ3qpdxdwH20yeircISre5/EBzyhk4PvjGPW5+eVaJ46YkmpQfXB8HUPhtL5Pk0v9pXj9H
 6/4jYYvwYBM8A+L/XDIfwyIL/bFiwe+mW6N9hX1v0/masbNoKcXQjN1gh+vicMIsGDi4=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Oh0p1E37u7jFYU/zfX/BkVXA2wcnfpoUUIumfO8xeOY=; b=XmQC6LvHbLYp683NTDRbxYXTBO
 2zY5N/JY7llDvfdgyQwflihxbTcXDMmy9flRld0y+c/ZzQG3fWjtnqxW0jRfLfGFH9gyxJC8XeiC2
 ghSIeDZiWvNPUd/O+GpOVrxcJjCB/9qXj/fffX/DBx6z4jUZspnncZYoS8Ck+DZLB+iM=;
Received: from [193.149.48.129] (helo=blue.greenie.muc.de)
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xbuZw-0000000032t-49lb for openvpn-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 06:58:06 +0000
Received: from blue.greenie.muc.de (localhost [127.0.0.1])
 by blue.greenie.muc.de (8.18.1/8.18.1) with ESMTP id 6BB6vvL9001666
 for <openvpn-devel@lists.sourceforge.net>; Fri, 11 Dec 2026 07:57:57 +0100
Received: (from gert@localhost)
 by blue.greenie.muc.de (8.18.2/8.18.1/Submit) id 6BB6vvJm001664
 for openvpn-devel@lists.sourceforge.net; Fri, 11 Dec 2026 07:57:57 +0100
From: Gert Doering <gert@greenie.muc.de>
To: openvpn-devel@lists.sourceforge.net
Date: Fri, 11 Dec 2026 07:57:51 +0100
Message-ID: <20261211065757.1650-1-gert@greenie.muc.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <gerrit.1796223614000.I950417b78593c5a04d94112e22cae21419bdc425@gerrit.openvpn.net>
References: <gerrit.1796223614000.I950417b78593c5a04d94112e22cae21419bdc425@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 1.3 (+)
X-Headers-End: 1xbuZw-0000000032t-49lb
Subject: [Openvpn-devel] [PATCH v2] event: clean up function po_wait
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

- Add early return to remove one level of indentation
- Fix various cast issues, adding required ones and
  removing superfluous ones

Change-Id: I950417b78593c5a04d94112e22cae21419bdc425
Signed-off-by: Frank Lichtenheld <frank@lichtenheld.com>
Acked-by: Razvan Cojocaru <razvanc@mailbox.org>
Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2392
---

This change was reviewed on Gerrit and approved by at least one
developer. I request to merge it to master.

Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2392
This mail reflects revision 2 of this Change.

Acked-by according to Gerrit (reflected above):
Razvan Cojocaru <razvanc@mailbox.org>

        
diff --git a/src/openvpn/event.c b/src/openvpn/event.c
index 06df285..60bcf74 100644
--- a/src/openvpn/event.c
+++ b/src/openvpn/event.c
@@ -835,47 +835,46 @@
 po_wait(struct event_set *es, const struct timeval *tv, struct event_set_return *out, int outlen)
 {
     struct po_set *pos = (struct po_set *)es;
-    int stat;
 
-    stat = poll(pos->events, pos->n_events, tv_to_ms_timeout(tv));
-
+    ASSERT(pos->n_events >= 0);
+    int stat = poll(pos->events, (nfds_t)pos->n_events, tv_to_ms_timeout(tv));
     ASSERT(stat <= pos->n_events);
-
-    if (stat > 0)
+    if (stat <= 0)
     {
-        int i, j = 0;
-        const struct pollfd *pfdp = pos->events;
-        for (i = 0; i < pos->n_events && j < outlen; ++i)
-        {
-            if (pfdp->revents & (POLLIN | POLLPRI | POLLERR | POLLHUP | POLLOUT))
-            {
-                out->rwflags = 0;
-                if (pfdp->revents & (POLLIN | POLLPRI | POLLERR | POLLHUP))
-                {
-                    out->rwflags |= EVENT_READ;
-                }
-                if (pfdp->revents & POLLOUT)
-                {
-                    out->rwflags |= EVENT_WRITE;
-                }
-                out->arg = pos->args[i];
-                dmsg(D_EVENT_WAIT,
-                     "PO_WAIT[%d,%d] fd=%d rev=0x%08x rwflags=0x%04x arg=" ptr_format " %s", i, j,
-                     pfdp->fd, pfdp->revents, out->rwflags, (ptr_type)out->arg,
-                     pos->fast ? "" : "[scalable]");
-                ++out;
-                ++j;
-            }
-            else if (pfdp->revents)
-            {
-                msg(D_EVENT_ERRORS, "Error: poll: unknown revents=0x%04x for fd=%d",
-                    (unsigned int)pfdp->revents, pfdp->fd);
-            }
-            ++pfdp;
-        }
-        return j;
+        return stat;
     }
-    return stat;
+
+    int j = 0;
+    const struct pollfd *pfdp = pos->events;
+    for (int i = 0; i < pos->n_events && j < outlen; ++i)
+    {
+        if (pfdp->revents & (POLLIN | POLLPRI | POLLERR | POLLHUP | POLLOUT))
+        {
+            out->rwflags = 0;
+            if (pfdp->revents & (POLLIN | POLLPRI | POLLERR | POLLHUP))
+            {
+                out->rwflags |= EVENT_READ;
+            }
+            if (pfdp->revents & POLLOUT)
+            {
+                out->rwflags |= EVENT_WRITE;
+            }
+            out->arg = pos->args[i];
+            dmsg(D_EVENT_WAIT,
+                 "PO_WAIT[%d,%d] fd=%d rev=0x%08x rwflags=0x%04x arg=" ptr_format " %s", i, j,
+                 pfdp->fd, (unsigned int)pfdp->revents, out->rwflags, (ptr_type)out->arg,
+                 pos->fast ? "" : "[scalable]");
+            ++out;
+            ++j;
+        }
+        else if (pfdp->revents)
+        {
+            msg(D_EVENT_ERRORS, "Error: poll: unknown revents=0x%04x for fd=%d",
+                (unsigned int)pfdp->revents, pfdp->fd);
+        }
+        ++pfdp;
+    }
+    return j;
 }
 
 static struct event_set *


_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
