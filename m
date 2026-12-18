Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59C5C606A32D
	for <openvpn-devel@archiver.kernel.org>; Fri, 18 Dec 2026 18:26:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=JrwUuRp9;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=H7nwuTlh;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=hfywUQZF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=2u5AIh7mNYqzYOtrxWdzGkTlQ6qlZWqmhEBf+KDNdRo=; b=JrwUuRp9p5R44T
	er9Sv8WfD1KW3sg2jsUPysYrhB8aS07qQ3mxglYmPaYn2m3R5gCVMiEQLzzY0gDjZKYITeCAZJv0G
	N0GCoHRmC1yd22ZzefZ/nFdnRtNmllrcU/NZ+GGmhg3HjrtYDhrwDKgkcuz+CGe/zBYsIUH0P7FTI
	yaE=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xecer-000000004Ki-0BpZ;
	Fri, 18 Dec 2026 18:26:21 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@blue4.greenie.muc.de>)
 id 1xeceq-000000004KY-0hCz for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 18:26:20 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=WEDC7uP7ukMD2pqXcSN3i5W1WIb+62Z5ExTxPj8oj50=; b=H7nwuTlh7XX7MSkbEhQFkd9z1d
 TxicGr2mp5zWoiQdgTiA+iteDgnzAK9vVN2+sKo+lvDeYcNH7vaWUSV/cj9IIa4+Ek9Ssgr6m5rdn
 j1OHsC3trJR4YNcvaIfSe7VQKMHG25gQVb+yujRKo4L53lMCtqevtnEJa6jC8TYoFTuY=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=WEDC7uP7ukMD2pqXcSN3i5W1WIb+62Z5ExTxPj8oj50=; b=hfywUQZFUr7C/uA9sIWBstQUp4
 tIhaCDb1FCWowX7jMHzl9NVSldlHX3iqQMCH8+J6mwdMYF0kRJvSxVpNWZLj2EKfupb7UtNAzN3/x
 RFZiRYuZDaxpR6vTgmdpoQnE/0lw2T7B4NL9RVsikGw0vpvA4bNPH34XVepF2vQj3PoA=;
Received: from [193.149.48.129] (helo=blue.greenie.muc.de)
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xecep-000000005sv-1Ml5 for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 18:26:20 +0000
Received: from blue.greenie.muc.de (localhost [127.0.0.1])
 by blue.greenie.muc.de (8.18.1/8.18.1) with ESMTP id 6BIIQCUL019400
 for <openvpn-devel@lists.sourceforge.net>; Fri, 18 Dec 2026 19:26:12 +0100
Received: (from gert@localhost)
 by blue.greenie.muc.de (8.18.2/8.18.1/Submit) id 6BIIQC4w019399
 for openvpn-devel@lists.sourceforge.net; Fri, 18 Dec 2026 19:26:12 +0100
From: Gert Doering <gert@greenie.muc.de>
To: openvpn-devel@lists.sourceforge.net
Date: Fri, 18 Dec 2026 19:26:06 +0100
Message-ID: <20261218182611.19388-1-gert@greenie.muc.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <gerrit.1793641772000.Iecdf8c79b2a3aabf26476c7a36c4b132fcef9e45@gerrit.openvpn.net>
References: <gerrit.1793641772000.Iecdf8c79b2a3aabf26476c7a36c4b132fcef9e45@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 1.3 (+)
X-Headers-End: 1xecep-000000005sv-1Ml5
Subject: [Openvpn-devel] [PATCH v4] init: simplify
 management_callback_send_cc_message()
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
X-Spam-Status: No, score=-18.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Razvan Cojocaru <razvanc@mailbox.org>

Format into a PUSH_BUNDLE_SIZE stack buffer with a single
checked_snprintf(), which fails on truncation, and drop the separate
length calculation and the gc arena. The size limit is unchanged.

Change-Id: Iecdf8c79b2a3aabf26476c7a36c4b132fcef9e45
Signed-off-by: Razvan Cojocaru <razvanc@mailbox.org>
Acked-by: Gert Doering <gert@greenie.muc.de>
Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2095
---

This change was reviewed on Gerrit and approved by at least one
developer. I request to merge it to master.

Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2095
This mail reflects revision 4 of this Change.

Acked-by according to Gerrit (reflected above):
Gert Doering <gert@greenie.muc.de>

        
diff --git a/src/openvpn/init.c b/src/openvpn/init.c
index 49fcaf6..fdb26ab 100644
--- a/src/openvpn/init.c
+++ b/src/openvpn/init.c
@@ -299,27 +299,14 @@
 management_callback_send_cc_message(void *arg, const char *command, const char *parameters)
 {
     struct context *c = (struct context *)arg;
-    size_t len = strlen(command) + 1;
-    if (parameters)
-    {
-        len += 1 + strlen(parameters);
-    }
-    if (len > PUSH_BUNDLE_SIZE)
+    char cc_string[PUSH_BUNDLE_SIZE];
+
+    if (!checked_snprintf(cc_string, sizeof(cc_string), "%s%s%s", command,
+                          parameters ? "," : "", parameters ? parameters : ""))
     {
         return false;
     }
-
-    struct gc_arena gc = gc_new();
-    struct buffer buf = alloc_buf_gc(len, &gc);
-    ASSERT(buf_printf(&buf, "%s", command));
-    if (parameters)
-    {
-        ASSERT(buf_printf(&buf, ",%s", parameters));
-    }
-    bool status = send_control_channel_string(c, BSTR(&buf), D_PUSH);
-
-    gc_free(&gc);
-    return status;
+    return send_control_channel_string(c, cc_string, D_PUSH);
 }
 
 static unsigned int


_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
