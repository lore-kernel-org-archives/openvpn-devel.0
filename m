Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C8DE606A31D
	for <openvpn-devel@archiver.kernel.org>; Mon, 14 Dec 2026 10:25:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=DJDw2e+P;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=LTd54caK;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=HMR0I+Ww
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=BhkTlyhjZtSS8lI1edwNZe9z+bAUU53QS9G1D040NrI=; b=DJDw2e+PbpgahN
	LKFCrL+rgt/fNhKp168879cxDcf1UU3aZX+C+CjKGVhwr8VbIEGmWtWx7cFKpgcC4TV5h9rKB0Ez9
	/5NvvaYFFtaSz+kY+YndK5eBHy7DwwqPCL22aGv1YtvuGBVCy1RxRABrcp4HTPmTUdJ82SL2GUM0R
	XVI=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xd3FE-000000000Sp-09iZ;
	Mon, 14 Dec 2026 10:25:24 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@blue4.greenie.muc.de>)
 id 1xd3FD-000000000Sf-0OVT for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 10:25:23 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=N8yNlkwp2nspr6eZqAaBLvdQlM7YDof1/b0LYPb+SNE=; b=LTd54caKCEf8G4kQ/iYVy4Tm8i
 5yuVxVWT8zWJjJ6IK5+l7nryUzdyKpU6GjRLNjEG8MUUg6e+64cyRgkVI6fDhy2Mi9ZukypUUxHjc
 /EfWS8l24I2qqQS11St0xH45VGfGzWXtajLGEBRyvOmIa/wKzXsheO9PLxSfSKNEFkQQ=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=N8yNlkwp2nspr6eZqAaBLvdQlM7YDof1/b0LYPb+SNE=; b=HMR0I+Wwmj6z6o/la7Pqd4vy5U
 emJWZgEfeTQtWAE1+WxzjuurL3sAhctQmlbhDfbqdrAVVzhHtYgRNktEMjBT4dk57f2PXqx/yQ1CH
 W+1PHx7GtbPqDdXQJhAlCLbQG70ZSeGrEzMp6U2FDXO5rASazF+F+qyrQ86kOkj9LJtQ=;
Received: from [193.149.48.129] (helo=blue.greenie.muc.de)
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xd3FB-000000000MM-1q9R for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 10:25:23 +0000
Received: from blue.greenie.muc.de (localhost [127.0.0.1])
 by blue.greenie.muc.de (8.18.1/8.18.1) with ESMTP id 6BEAPELW029511
 for <openvpn-devel@lists.sourceforge.net>; Mon, 14 Dec 2026 11:25:14 +0100
Received: (from gert@localhost)
 by blue.greenie.muc.de (8.18.2/8.18.1/Submit) id 6BEAPE2n029510
 for openvpn-devel@lists.sourceforge.net; Mon, 14 Dec 2026 11:25:14 +0100
From: Gert Doering <gert@greenie.muc.de>
To: openvpn-devel@lists.sourceforge.net
Date: Mon, 14 Dec 2026 11:25:08 +0100
Message-ID: <20261214102514.29497-1-gert@greenie.muc.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <gerrit.1797243837000.I94e38b62d2429d0a0a596cdab0e419af870d1e78@gerrit.openvpn.net>
References: <gerrit.1797243837000.I94e38b62d2429d0a0a596cdab0e419af870d1e78@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 1.3 (+)
X-Headers-End: 1xd3FB-000000000MM-1q9R
Subject: [Openvpn-devel] [PATCH v1] probe: Initialize the TLV value buffer
 in probe_*_find()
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Lev Stipakov <lev@openvpn.net>

probe_tlv_find() sets the value only when it returns true, but gcc 13
for mingw at -O3 does not see that and fails the Release build with
-Werror=maybe-uninitialized.

Change-Id: I94e38b62d2429d0a0a596cdab0e419af870d1e78
Signed-off-by: Lev Stipakov <lev@openvpn.net>
Acked-by: Gert Doering <gert@greenie.muc.de>
Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2427
---

This change was reviewed on Gerrit and approved by at least one
developer. I request to merge it to master.

Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2427
This mail reflects revision 1 of this Change.

Acked-by according to Gerrit (reflected above):
Gert Doering <gert@greenie.muc.de>

        
diff --git a/src/openvpn/probe.c b/src/openvpn/probe.c
index f7d8f12..138853d 100644
--- a/src/openvpn/probe.c
+++ b/src/openvpn/probe.c
@@ -141,7 +141,7 @@
 bool
 probe_request_find(struct buffer *payload, struct probe_request *req)
 {
-    struct buffer value;
+    struct buffer value = { 0 };
     return probe_tlv_find(payload, TLV_TYPE_PROBE_REQUEST, &value)
            && probe_request_read(&value, req);
 }
@@ -149,7 +149,7 @@
 bool
 probe_reply_find(struct buffer *payload, struct probe_reply *reply)
 {
-    struct buffer value;
+    struct buffer value = { 0 };
     return probe_tlv_find(payload, TLV_TYPE_PROBE_REPLY, &value)
            && probe_reply_read(&value, reply);
 }


_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
