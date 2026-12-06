Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 968CD606A31F
	for <openvpn-devel@archiver.kernel.org>; Sun,  6 Dec 2026 19:19:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=BoOSF8hE;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=DEi3FOP7;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=CNuebKvO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=l+ikMowBJ3xAkjcZnqALLBlMJrIvTUR18696NiqbhQQ=; b=BoOSF8hEWzFn9J
	sOkmJQs/Pn27EdH7ryefsT/0rZCiv3KH3zIhB0JhFXvra+W9iTnrURzrSEsC0Xks4SNQeWJ/ZDGgG
	2x6jJjKSMUWp4yltil6qUqpz6tu0HFPlcvlBp8anpUXktUyKrxJhpf4huWhC+j6Zj4SXU0cmW3Zfe
	hGM=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xaHlf-00000000110-1K16;
	Sun, 06 Dec 2026 19:19:27 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@blue4.greenie.muc.de>)
 id 1xaHle-0000000010u-1Nef for openvpn-devel@lists.sourceforge.net;
 Sun, 06 Dec 2026 19:19:26 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=SyplUbiwZpK6nZ8fyWpGp7p+6cxWo/+FumjuhMk5AsI=; b=DEi3FOP7SGF9C5SEJ0WZE9mMHJ
 +5MUfhozEwATKPOWoKCxEjX5eINH71g9P3ucL+TBBznLo36Vj+p3NUNRzi+uBzJJL0sFu0zIAzzZt
 81DP7wgTJjMnUGCcByHfIXk47O8cpLNeu7h4IBDSvscvs/0Ih8M60P9Ee1re3fUOhs4c=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=SyplUbiwZpK6nZ8fyWpGp7p+6cxWo/+FumjuhMk5AsI=; b=CNuebKvO/OsX2gpV7LlftLDXo5
 WNf+MA2TmmFdpLsPJ96wAYZK/X63X5/suUyr9qBhwSgTJwj+4cPgSN0ww8fmZoegSq8aONejz7nvA
 qYrRCfIsibCK3UbVTAUDnQvA/L9O4BNJzk/WcInUAq9Y5KPwgVdq5iecl6Z4QBdOXzjM=;
Received: from [193.149.48.129] (helo=blue.greenie.muc.de)
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xaHld-000000002qK-0ZN2 for openvpn-devel@lists.sourceforge.net;
 Sun, 06 Dec 2026 19:19:26 +0000
Received: from blue.greenie.muc.de (localhost [127.0.0.1])
 by blue.greenie.muc.de (8.18.1/8.18.1) with ESMTP id 6B6JJIJX026589
 for <openvpn-devel@lists.sourceforge.net>; Sun, 6 Dec 2026 20:19:18 +0100
Received: (from gert@localhost)
 by blue.greenie.muc.de (8.18.2/8.18.1/Submit) id 6B6JJIor026588
 for openvpn-devel@lists.sourceforge.net; Sun, 6 Dec 2026 20:19:18 +0100
From: Gert Doering <gert@greenie.muc.de>
To: openvpn-devel@lists.sourceforge.net
Date: Sun,  6 Dec 2026 20:19:12 +0100
Message-ID: <20261206191917.26574-1-gert@greenie.muc.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <gerrit.1796583877000.Ie84c6ab01fa7a8b812b2c785b8f6bba1af2ecb45@gerrit.openvpn.net>
References: <gerrit.1796583877000.Ie84c6ab01fa7a8b812b2c785b8f6bba1af2ecb45@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 1.3 (+)
X-Headers-End: 1xaHld-000000002qK-0ZN2
Subject: [Openvpn-devel] [PATCH v1] auth-pam: fix build of
 searchandreplace() trailing text copy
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
X-Spam-Status: No, score=-17.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Razvan Cojocaru <razvanc@mailbox.org>

The cherry-pick of a79fd623 used the master-only target pointer. Append
the trailing text with strcat() instead.

Change-Id: Ie84c6ab01fa7a8b812b2c785b8f6bba1af2ecb45
Signed-off-by: Razvan Cojocaru <razvanc@mailbox.org>
Acked-by: Gert Doering <gert@greenie.muc.de>
Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2412
---

This change was reviewed on Gerrit and approved by at least one
developer. I request to merge it to release/2.7.

Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2412
This mail reflects revision 1 of this Change.

Acked-by according to Gerrit (reflected above):
Gert Doering <gert@greenie.muc.de>

        
diff --git a/src/plugins/auth-pam/utils.c b/src/plugins/auth-pam/utils.c
index 073f47d..b1e3df1 100644
--- a/src/plugins/auth-pam/utils.c
+++ b/src/plugins/auth-pam/utils.c
@@ -84,7 +84,7 @@
         searching = scratch + strlen(searchfor);
         scratch = strstr(searching, searchfor);
     }
-    memcpy(target, searching, strlen(searching));
+    strcat(temp, searching);
     return strdup(temp);
 }
 


_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
