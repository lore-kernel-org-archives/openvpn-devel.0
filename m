Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92C01606A32D
	for <openvpn-devel@archiver.kernel.org>; Fri, 18 Dec 2026 13:55:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=SUTBqpJP;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=mL7fKnBG;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=CCqU1c8Q
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=pSD+aQ7z1kvDwiA3dKtXZ/Dcf0u/bSAxWa3U8JWOwZY=; b=SUTBqpJPBMEI1X
	MXzEC6ReKXJ9yga9I2v1b7J+Iryv2vSUB8+gsX4a1lf89qjOtfRQFZm4wvryhmTJhZOOHjriVg2on
	yV4W6+z3iKOF02AdPcfBlQGLezn/+AM5jLofCVyVvdzURZiQb9FyblHX5qGByn8IaMLgkRbO2LGY/
	quU=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xeYQU-000000005sh-1imw;
	Fri, 18 Dec 2026 13:55:14 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@blue4.greenie.muc.de>)
 id 1xeYQT-000000005sa-3IjJ for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 13:55:13 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=WCoIikCgByCrr77pvSkaW7zbQmw87mMCU1dJMZYZu60=; b=mL7fKnBGpkAb7D4E4PnlOE4ItM
 AfI4uBhFiE9y83h72Bv5qGC/JHMDRxdfCzks2UY0nrWF+CqOQZddp7JroXjgytWe8kCTuc1nY7+TM
 WdYVIozSBwm+oiFCoug5YrmkkSNxW7HgcwTelHSYxQG9Hf4ojhZzz+Qjjs+ES4IKS2d4=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=WCoIikCgByCrr77pvSkaW7zbQmw87mMCU1dJMZYZu60=; b=CCqU1c8QNjfHbPOjscyOgVwTHE
 hvHJsXCsoc+Cf4WtntANu2rBFmHJfeS6RDX17kFII7UIOV8FaMXui9FoYtjwraTKeQUzxQfPUwBG5
 mDsBvbeCnSe+NGBU+yRMnjdOgboC3bzHgrr1LsJld+GEU4XBaNiCNkhwPQCGjCzSty4M=;
Received: from [193.149.48.129] (helo=blue.greenie.muc.de)
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xeYQS-000000005QH-0B4j for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 13:55:13 +0000
Received: from blue.greenie.muc.de (localhost [127.0.0.1])
 by blue.greenie.muc.de (8.18.1/8.18.1) with ESMTP id 6BIDt5lN023370
 for <openvpn-devel@lists.sourceforge.net>; Fri, 18 Dec 2026 14:55:05 +0100
Received: (from gert@localhost)
 by blue.greenie.muc.de (8.18.2/8.18.1/Submit) id 6BIDt5gx023369
 for openvpn-devel@lists.sourceforge.net; Fri, 18 Dec 2026 14:55:05 +0100
From: Gert Doering <gert@greenie.muc.de>
To: openvpn-devel@lists.sourceforge.net
Date: Fri, 18 Dec 2026 14:54:57 +0100
Message-ID: <20261218135502.23356-1-gert@greenie.muc.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <gerrit.1797424618000.I96aa3a680b3acdf53b28ee379a99570329650e35@gerrit.openvpn.net>
References: <gerrit.1797424618000.I96aa3a680b3acdf53b28ee379a99570329650e35@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 1.3 (+)
X-Headers-End: 1xeYQS-000000005QH-0B4j
Subject: [Openvpn-devel] [PATCH v1] Fix --show-tls output with Mbed TLS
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

From: Max Fillinger <maximilian.fillinger@sentyron.com>

Change-Id: I96aa3a680b3acdf53b28ee379a99570329650e35
Signed-off-by: Max Fillinger <maximilian.fillinger@sentyron.com>
Acked-by: Arne Schwabe <arne-openvpn@rfc2549.org>
Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2442
---

This change was reviewed on Gerrit and approved by at least one
developer. I request to merge it to master.

Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2442
This mail reflects revision 1 of this Change.

Acked-by according to Gerrit (reflected above):
Arne Schwabe <arne-openvpn@rfc2549.org>

        
diff --git a/src/openvpn/ssl_mbedtls.c b/src/openvpn/ssl_mbedtls.c
index dbc1b9d..b679fb7 100644
--- a/src/openvpn/ssl_mbedtls.c
+++ b/src/openvpn/ssl_mbedtls.c
@@ -1204,11 +1204,6 @@
 void
 show_available_tls_ciphers_list(const char *cipher_list, const char *tls_cert_profile, bool tls13)
 {
-    if (tls13)
-    {
-        /* mbed TLS has no TLS 1.3 support currently */
-        return;
-    }
     struct tls_root_ctx tls_ctx;
     const int *ciphers = mbedtls_ssl_list_ciphersuites();
 
@@ -1221,10 +1216,30 @@
         ciphers = tls_ctx.allowed_ciphers;
     }
 
-    while (*ciphers != 0)
+    const char *tls13_prefix = "TLS1-3";
+    if (tls13)
     {
-        printf("%s\n", mbedtls_ssl_get_ciphersuite_name(*ciphers));
-        ciphers++;
+        while (*ciphers != 0)
+        {
+            const char *ciphersuite_name = mbedtls_ssl_get_ciphersuite_name(*ciphers);
+            if (strncmp(ciphersuite_name, tls13_prefix, strlen(tls13_prefix)) == 0)
+            {
+                printf("%s\n", ciphersuite_name);
+            }
+            ciphers++;
+        }
+    }
+    else
+    {
+        while (*ciphers != 0)
+        {
+            const char *ciphersuite_name = mbedtls_ssl_get_ciphersuite_name(*ciphers);
+            if (strncmp(ciphersuite_name, tls13_prefix, strlen(tls13_prefix)) != 0)
+            {
+                printf("%s\n", ciphersuite_name);
+            }
+            ciphers++;
+        }
     }
     tls_ctx_free(&tls_ctx);
 }


_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
