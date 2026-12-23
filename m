Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11E41606A334
	for <openvpn-devel@archiver.kernel.org>; Wed, 23 Dec 2026 07:15:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=TtUFqet9;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=ivgZkBiy;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=ZN2rpPyI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=oCx6kHfQbSzHhTEQcS4trdno0NrvIr/YzAYxGMx1ptM=; b=TtUFqet9iCsS9L
	xo1EUcQKbNQduoBRCXLWsawakAZ4GtYF4KtJF4LgWu8QYrP8qS/UlwmrRb8TU+bq6dH4tCrUeQVof
	aNo1bPQzJaDbB9xsen4I34X4jbSnD8y1ZzcfrPGJb7NXc/v0yAd/gNrBBar/P3IcW+76BLK9b76+H
	tGg=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xgGZO-000000008W5-245a;
	Wed, 23 Dec 2026 07:15:30 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@blue4.greenie.muc.de>)
 id 1xgGZN-000000008Vs-0YWc for openvpn-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 07:15:29 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=0aqtuYP/aooY1KvT5gB8YShnL9tZblKtuDVkTqWXseo=; b=ivgZkBiytr+0Dlk5BYq/fwkQS3
 bcjJRgvUoX2yfboXsrIK/UvHkmWw2syxcaqX6jeojaqPV1YYLkgZEG6eYmmYBfyXOtBd3fkJ5X1lA
 iKvcEg6+JcMON3Rqiv3uqRsN4xQ3ZHJsdCo3cRT6Mc0F9PoVCRIkN9C7wGLIcLXEtt3k=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=0aqtuYP/aooY1KvT5gB8YShnL9tZblKtuDVkTqWXseo=; b=ZN2rpPyIS2K8ChfoXSa2jwht3Z
 jmOqOXFTtB6jPbWS3AVrn7RY+evSAGJ6bwsK5o4xJyHvYn365P73+sN7G6XZKtVBDQ+Gs20w05UUV
 z/5gZ5pI4jIDKvfN/g/2zFxTHFlnfYWmB+QggMmYAH3LkP/zezv7/1XHC6Nv1A2kAzrg=;
Received: from [193.149.48.129] (helo=blue.greenie.muc.de)
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xgGZL-000000003OF-1pSE for openvpn-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 07:15:29 +0000
Received: from blue.greenie.muc.de (localhost [127.0.0.1])
 by blue.greenie.muc.de (8.18.1/8.18.1) with ESMTP id 6BN7FKx3009863
 for <openvpn-devel@lists.sourceforge.net>; Wed, 23 Dec 2026 08:15:20 +0100
Received: (from gert@localhost)
 by blue.greenie.muc.de (8.18.2/8.18.1/Submit) id 6BN7FKCI009862
 for openvpn-devel@lists.sourceforge.net; Wed, 23 Dec 2026 08:15:20 +0100
From: Gert Doering <gert@greenie.muc.de>
To: openvpn-devel@lists.sourceforge.net
Date: Wed, 23 Dec 2026 08:15:15 +0100
Message-ID: <20261223071520.9852-1-gert@greenie.muc.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <gerrit.1797643613000.Ief6cb27f745adf127847bc1966732b702ba267e3@gerrit.openvpn.net>
References: <gerrit.1797643613000.Ief6cb27f745adf127847bc1966732b702ba267e3@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 1.3 (+)
X-Headers-End: 1xgGZL-000000003OF-1pSE
Subject: [Openvpn-devel] [PATCH v3] env_set: Clear the temporary copies of
 an env value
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
X-Spam-Status: No, score=-18.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Hansaem Wi <hansaemw@gmail.com>

setenv_str_ex() copies the value with string_mod_const() and builds the
"name=value" string in a local gc arena, then releases both with
gc_free() without clearing them. env_set_add() keeps its own copy, and
remove_env_item() clears that one when the variable is deleted, but the
two temporaries stay in freed memory. For --auth-user-pass-verify scripts
and plugins the value is the client's password, set once per
authentication in verify_user_pass_script() and verify_user_pass_plugin().

Clear both temporaries before gc_free(). Since string_mod_const() no
longer returns a const pointer (commit e23f3e24), neither temporary has
to be cast for clearing.

Found by scanning freed heap blocks for a known password on a server with
--auth-user-pass-verify via-env: every client authentication freed two
blocks from setenv_str_ex() holding the password. With this change, none.

Assisted-by: Claude Code:claude-opus-5-5
Change-Id: Ief6cb27f745adf127847bc1966732b702ba267e3
Signed-off-by: Hansaem Wi <hansaemw@gmail.com>
Acked-by: Gert Doering <gert@greenie.muc.de>
Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2449
---

This change was reviewed on Gerrit and approved by at least one
developer. I request to merge it to master.

Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2449
This mail reflects revision 3 of this Change.

Acked-by according to Gerrit (reflected above):
Gert Doering <gert@greenie.muc.de>

        
diff --git a/src/openvpn/env_set.c b/src/openvpn/env_set.c
index 9494851..45bcd72 100644
--- a/src/openvpn/env_set.c
+++ b/src/openvpn/env_set.c
@@ -355,7 +355,7 @@
 {
     struct gc_arena gc = gc_new();
     const char *name_tmp;
-    const char *val_tmp = NULL;
+    char *val_tmp = NULL;
 
     ASSERT(name && strlen(name) > 1);
 
@@ -370,11 +370,16 @@
 
     if (val_tmp)
     {
-        const char *str = construct_name_value(name_tmp, val_tmp, &gc);
+        char *str = construct_name_value(name_tmp, val_tmp, &gc);
         env_set_add(es, str);
 #if DEBUG_VERBOSE_SETENV
         msg(M_INFO, "SETENV_ES '%s'", str);
 #endif
+        /* env_set_add() keeps its own copy, which is cleared when the
+         * variable is deleted. The value may be a password, so clear the
+         * temporary copies before gc_free() releases them. */
+        secure_memzero(str, strlen(str));
+        secure_memzero(val_tmp, strlen(val_tmp));
     }
     else
     {


_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
