Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7382C606A32F
	for <openvpn-devel@archiver.kernel.org>; Sat, 19 Dec 2026 09:26:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=OCvGjUxc;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=IcIeT5ju;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=KicpJFWm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=6vXVhxsUkihjWQdlnxxIqua8XAkSKmkUu89dAUhqdnw=; b=OCvGjUxcxmUuFW
	NPQp8kwcH+U46ELTDmaPhbLXUxeKv7wpsAgG85vgTAtn2IgDGH+//+pTl4CigFivxybEF3HjjkKfa
	R1hF0kJFRZJhhz86llx+/wJhum8fv5rMfjwj9bXI97sMJbOVKV5ewusUbBuwVhJLKN8ltp8B/qV6a
	OT4=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xeqhl-000000007qQ-1eKV;
	Sat, 19 Dec 2026 09:26:17 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@blue4.greenie.muc.de>)
 id 1xeqhk-000000007pr-1pgW for openvpn-devel@lists.sourceforge.net;
 Sat, 19 Dec 2026 09:26:16 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=LXxNi2S2IPsdf0+BVX+VU/yD6XXaDD4RFDbFn45WVhc=; b=IcIeT5ju0QFDO1+kNEGMM26HFf
 chr8Yr5LQYQPyLpXVJYVkZqU72g2iFPZ5tySUSxCKzPdl8HOam3Tm3dhvclM5ZookRqdhSE9IVvG0
 TSY4vMGumT8e7XvcLxD1d30qJgKVWu86Xyr02ostEbjxZpt44DLF8ZvSxBXRaDB1xRHw=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=LXxNi2S2IPsdf0+BVX+VU/yD6XXaDD4RFDbFn45WVhc=; b=KicpJFWmG9a+vMT9WnEYipT5GI
 6YzMrJLvQLWjDemFlMwOFxbrA9S02PDkM3a5GmfN3OdU0pPHhpZzk8dA1gyoNQ3N1lKM1+zDKAv2k
 mrLj1YzOQ0kszDEDD99HxCwRw9Tb/OhUEp0shwBTfZUa6Cp56w4aVE/BsjY2sOyAQ8rA=;
Received: from [193.149.48.129] (helo=blue.greenie.muc.de)
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xeqhj-000000001QP-1ZXr for openvpn-devel@lists.sourceforge.net;
 Sat, 19 Dec 2026 09:26:16 +0000
Received: from blue.greenie.muc.de (localhost [127.0.0.1])
 by blue.greenie.muc.de (8.18.1/8.18.1) with ESMTP id 6BJ9Q8Tj017343
 for <openvpn-devel@lists.sourceforge.net>; Sat, 19 Dec 2026 10:26:08 +0100
Received: (from gert@localhost)
 by blue.greenie.muc.de (8.18.2/8.18.1/Submit) id 6BJ9Q8GT017342
 for openvpn-devel@lists.sourceforge.net; Sat, 19 Dec 2026 10:26:08 +0100
From: Gert Doering <gert@greenie.muc.de>
To: openvpn-devel@lists.sourceforge.net
Date: Sat, 19 Dec 2026 10:26:00 +0100
Message-ID: <20261219092605.17324-1-gert@greenie.muc.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <gerrit.1797643613000.Ief6cb27f745adf127847bc1966732b702ba267e3@gerrit.openvpn.net>
References: <gerrit.1797643613000.Ief6cb27f745adf127847bc1966732b702ba267e3@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 1.3 (+)
X-Headers-End: 1xeqhj-000000001QP-1ZXr
Subject: [Openvpn-devel] [PATCH v1] env_set: Clear the temporary copies of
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
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

Clear both temporaries before gc_free().

Found by scanning freed heap blocks for a known password on a server with
--auth-user-pass-verify via-env: every client authentication freed two
blocks from setenv_str_ex() holding the password. With this change, none.

Assisted-by: Claude Code:claude-opus-5-5
Change-Id: Ief6cb27f745adf127847bc1966732b702ba267e3
Signed-off-by: Hansaem Wi <hansaemw@gmail.com>
Acked-by: Razvan Cojocaru <razvanc@mailbox.org>
Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2449
---

This change was reviewed on Gerrit and approved by at least one
developer. I request to merge it to master.

Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2449
This mail reflects revision 1 of this Change.

Acked-by according to Gerrit (reflected above):
Razvan Cojocaru <razvanc@mailbox.org>

        
diff --git a/src/openvpn/env_set.c b/src/openvpn/env_set.c
index 9494851..ed8a22c 100644
--- a/src/openvpn/env_set.c
+++ b/src/openvpn/env_set.c
@@ -375,6 +375,11 @@
 #if DEBUG_VERBOSE_SETENV
         msg(M_INFO, "SETENV_ES '%s'", str);
 #endif
+        /* env_set_add() keeps its own copy, which is cleared when the
+         * variable is deleted. The value may be a password, so clear the
+         * temporary copies before gc_free() releases them. */
+        secure_memzero((char *)str, strlen(str));
+        secure_memzero((char *)val_tmp, strlen(val_tmp));
     }
     else
     {


_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
