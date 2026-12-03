Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEEBC606A333
	for <openvpn-devel@archiver.kernel.org>; Thu,  3 Dec 2026 09:56:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=l3tBiMxi;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=GGvxdHau;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=JdlOmemU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=MOgSuI68zv2bXAtkD4QG/GEL8rKyuFwQKnud/bOAe2U=; b=l3tBiMxiMksfyP
	U++F6HThoJxco4nIRdB5POjbNHVf5zdFitHzXxpmL2GXEeqb/NSgGZxJWJST7jon13tdGoxMywStw
	ocqbSvRw7ST4wroN1DEWtkanv4gNBm9xRI9KbAvfBpBye76WXSh7WOsVUBs76S08qeH5/Gyn8N1mB
	teM=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xZ3Xx-000000007hT-3KGh;
	Thu, 03 Dec 2026 09:56:13 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@blue4.greenie.muc.de>)
 id 1xZ3Xw-000000007hF-38Ny for openvpn-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 09:56:12 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Q6sjgJSizlh4JoXHOCv/ffSDh80GejqceQ8v0ydWPOc=; b=GGvxdHau8495IVOK9xKJUr4YWX
 toyfd5NEzxwYyP99fj+4TFvOkgcTujfDlxMieGunh5cSz4Y5G1yLzgUQz0+RSi2E8YLk3mIvdAc3o
 DPjFJ+VaMDi2w6J9LINLyPBiOLereZeNv4e5Vl9Q/QaB7TXKMQrAfEItmaO7OCYoBs98=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Q6sjgJSizlh4JoXHOCv/ffSDh80GejqceQ8v0ydWPOc=; b=JdlOmemUSeMk6+rVVQHZtsTKwK
 4eB4xYlmnn1vwT6b+/Ng9ctDzTWQ9QORsQqhg1E4HLkAEnAN5eBZPLq66NGHA4qSgERbKQcks+7si
 TArWI5yzOxEmOJGfXJ+pjKOMSASoMCXq0QR/Mk5HzfNAxXPaqq5u3rS5s7udgGTSi7io=;
Received: from [193.149.48.129] (helo=blue.greenie.muc.de)
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xZ3Xv-000000005to-1vTa for openvpn-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 09:56:12 +0000
Received: from blue.greenie.muc.de (localhost [127.0.0.1])
 by blue.greenie.muc.de (8.18.1/8.18.1) with ESMTP id 6B39u4Qr006965
 for <openvpn-devel@lists.sourceforge.net>; Thu, 3 Dec 2026 10:56:04 +0100
Received: (from gert@localhost)
 by blue.greenie.muc.de (8.18.2/8.18.1/Submit) id 6B39u4TZ006964
 for openvpn-devel@lists.sourceforge.net; Thu, 3 Dec 2026 10:56:04 +0100
From: Gert Doering <gert@greenie.muc.de>
To: openvpn-devel@lists.sourceforge.net
Date: Thu,  3 Dec 2026 10:55:58 +0100
Message-ID: <20261203095603.6951-1-gert@greenie.muc.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <gerrit.1796183260000.Ibd33f20108d3ca8ddc17f145502d21d2f6e6d91a@gerrit.openvpn.net>
References: <gerrit.1796183260000.Ibd33f20108d3ca8ddc17f145502d21d2f6e6d91a@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 1.3 (+)
X-Headers-End: 1xZ3Xv-000000005to-1vTa
Subject: [Openvpn-devel] [PATCH v2] pkcs11: Initialize pkcs11-helper early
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

From: Selva Nair <selva.nair@gmail.com>

Initializing before open_management() is required for
management interface directives such as pkcs11-id-count to
not error out if used during the first management-hold,
for example.

Github: fixes OpenVPN/openvpn#1166

Change-Id: Ibd33f20108d3ca8ddc17f145502d21d2f6e6d91a
Signed-off-by: Selva Nair <selva.nair@gmail.com>
Acked-by: Razvan Cojocaru <razvanc@mailbox.org>
Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2388
---

This change was reviewed on Gerrit and approved by at least one
developer. I request to merge it to master.

Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2388
This mail reflects revision 2 of this Change.

Acked-by according to Gerrit (reflected above):
Razvan Cojocaru <razvanc@mailbox.org>

        
diff --git a/src/openvpn/init.c b/src/openvpn/init.c
index 49fcaf6..d26d759 100644
--- a/src/openvpn/init.c
+++ b/src/openvpn/init.c
@@ -747,20 +747,6 @@
 
     do_link_socket_addr_new(c);
 
-#if defined(ENABLE_PKCS11)
-    if (c->first_time)
-    {
-        int i;
-        pkcs11_initialize(true, c->options.pkcs11_pin_cache_period);
-        for (i = 0; i < MAX_PARMS && c->options.pkcs11_providers[i] != NULL; i++)
-        {
-            pkcs11_addProvider(
-                c->options.pkcs11_providers[i], c->options.pkcs11_protected_authentication[i],
-                c->options.pkcs11_private_mode[i], c->options.pkcs11_cert_private[i]);
-        }
-    }
-#endif
-
 #if 0 /* test get_user_pass with GET_USER_PASS_NEED_OK flag */
     {
         /*
@@ -786,6 +772,26 @@
 }
 
 void
+init_pkcs11(const struct context *c)
+{
+#if defined(ENABLE_PKCS11)
+    if (c->first_time)
+    {
+        if (!pkcs11_initialize(true, c->options.pkcs11_pin_cache_period))
+        {
+            msg(M_FATAL, "ERROR: pkcs11-helper initialization failed.");
+        }
+        for (int i = 0; i < MAX_PARMS && c->options.pkcs11_providers[i] != NULL; i++)
+        {
+            pkcs11_addProvider(
+                c->options.pkcs11_providers[i], c->options.pkcs11_protected_authentication[i],
+                c->options.pkcs11_private_mode[i], c->options.pkcs11_cert_private[i]);
+        }
+    }
+#endif
+}
+
+void
 context_gc_free(struct context *c)
 {
     gc_free(&c->c2.gc);
diff --git a/src/openvpn/init.h b/src/openvpn/init.h
index d028280..b3ee75b 100644
--- a/src/openvpn/init.h
+++ b/src/openvpn/init.h
@@ -34,6 +34,7 @@
 void context_clear_2(struct context *c);
 
 void context_init_1(struct context *c);
+void init_pkcs11(const struct context *c);
 
 void context_clear_all_except_first_time(struct context *c);
 
diff --git a/src/openvpn/openvpn.c b/src/openvpn/openvpn.c
index d9a7c85..50be82c 100644
--- a/src/openvpn/openvpn.c
+++ b/src/openvpn/openvpn.c
@@ -280,6 +280,8 @@
                 write_pid_file(c.options.writepid, c.options.chroot_dir);
             }
 
+            init_pkcs11(&c);
+
 #ifdef ENABLE_MANAGEMENT
             /* open management subsystem */
             if (!open_management(&c))


_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
