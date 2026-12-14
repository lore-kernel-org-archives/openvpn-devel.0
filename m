Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 272EC606A31D
	for <openvpn-devel@archiver.kernel.org>; Mon, 14 Dec 2026 16:57:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=IIA/z4M1;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=NqZoBGgW;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=iQk8x5Gi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Yl6OJbn1AH5M9wmePXsTgqYoFfq7QOk/pxNOouKEJlw=; b=IIA/z4M1gLSx7G
	GYHGxSfTy0cOlMBj8Dd7TFRy+ohwEY0tCi3Ltn7yLFkZ5nOckGX4GjQNez6xqNi7JK3rhJ1G2+TO/
	73zkWBt/Wrkz+RVsxLNby7zN1yx9jTJ39l5CoSyOJ1ofyTbPRGzjVgsuX9cakjntScnRJN2GOceH1
	wAE=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xd9MF-00000000079-3d2P;
	Mon, 14 Dec 2026 16:57:03 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@blue4.greenie.muc.de>)
 id 1xd9MD-0000000006s-3xnR for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 16:57:01 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=MJ6M7II4byiNQbhiWQ2NDe8jdf0vcm9ggfqpnuyJNVU=; b=NqZoBGgWlK5zy2xka/PjQXczXB
 YvKcghoc4Rwf0gyRN8LSIJ3XueBy3y7Dwbej3CnG1FJy9Asj4v3/iCS47kM3EjLddZh6IFIAmaYMJ
 zzNhhL2Gr4JzdY/FLRVcFGSGt7pSJ+xupdmrUJrqYhbq71ra0Vosg7iu4kkD7t/pkr6I=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=MJ6M7II4byiNQbhiWQ2NDe8jdf0vcm9ggfqpnuyJNVU=; b=iQk8x5GiohCZXJgb/pwaHpNrQo
 dBoSIaniS9BvsTQvL891FfcURbtFEos/qPklPDwEz4aZuWcnhSm59p8iSjIsocE76hdMxke4abbJB
 OZ0t2mSc2lLK3EiIXmffvhenbFUfB8Cy3nvMEsGwFAzF0LhwUz+r5B+jo2WwUEJeDgkM=;
Received: from [193.149.48.129] (helo=blue.greenie.muc.de)
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xd9MC-000000006NG-0G0r for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 16:57:01 +0000
Received: from blue.greenie.muc.de (localhost [127.0.0.1])
 by blue.greenie.muc.de (8.18.1/8.18.1) with ESMTP id 6BEGurBJ006654
 for <openvpn-devel@lists.sourceforge.net>; Mon, 14 Dec 2026 17:56:53 +0100
Received: (from gert@localhost)
 by blue.greenie.muc.de (8.18.2/8.18.1/Submit) id 6BEGurW9006653
 for openvpn-devel@lists.sourceforge.net; Mon, 14 Dec 2026 17:56:53 +0100
From: Gert Doering <gert@greenie.muc.de>
To: openvpn-devel@lists.sourceforge.net
Date: Mon, 14 Dec 2026 17:56:47 +0100
Message-ID: <20261214165652.6622-1-gert@greenie.muc.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <gerrit.1793957909000.I76cd424b34e91f07a6d187b23a258d9dcbf7ed0f@gerrit.openvpn.net>
References: <gerrit.1793957909000.I76cd424b34e91f07a6d187b23a258d9dcbf7ed0f@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 1.3 (+)
X-Headers-End: 1xd9MC-000000006NG-0G0r
Subject: [Openvpn-devel] [PATCH v6] ssl_verify: share fingerprint and x509
 env helpers between backends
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

From: Razvan Cojocaru <razvanc@mailbox.org>

Replace x509_get_sha1_fingerprint() and x509_get_sha256_fingerprint()
with x509_get_fingerprint(cert, algo, gc) in both backends. This also
removes the switch in verify_cert(), whose default case could not be
reached, as verify_hash_algo is always MD_SHA1 or MD_SHA256. The
backends now switch over the enum without a default, so a new
algorithm gets a -Wswitch warning, and ASSERT on unknown values.

Move the identical do_setenv_x509() copies from the backends to
ssl_verify.c, with a stub for test_ssl as for verify_cert().

Change-Id: I76cd424b34e91f07a6d187b23a258d9dcbf7ed0f
Signed-off-by: Razvan Cojocaru <razvanc@mailbox.org>
Acked-by: Frank Lichtenheld <frank@lichtenheld.com>
Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2145
---

This change was reviewed on Gerrit and approved by at least one
developer. I request to merge it to master.

Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2145
This mail reflects revision 6 of this Change.

Acked-by according to Gerrit (reflected above):
Frank Lichtenheld <frank@lichtenheld.com>

        
diff --git a/src/openvpn/ssl_verify.c b/src/openvpn/ssl_verify.c
index 2f81968..604d5e7 100644
--- a/src/openvpn/ssl_verify.c
+++ b/src/openvpn/ssl_verify.c
@@ -53,6 +53,19 @@
     string_mod(str, CC_PRINT, CC_CRLF, '_');
 }
 
+void
+do_setenv_x509(struct env_set *es, const char *name, char *value, int depth)
+{
+    string_mod(value, CC_ANY, CC_CRLF, '?');
+    msg(D_X509_ATTR, "X509 ATTRIBUTE name='%s' value='%s' depth=%d", name, value, depth);
+    const size_t name_expand_size = 64 + strlen(name);
+    char *name_expand = malloc(name_expand_size);
+    check_malloc_return(name_expand);
+    snprintf(name_expand, name_expand_size, "X509_%d_%s", depth, name);
+    setenv_str(es, name_expand, value);
+    free(name_expand);
+}
+
 /*
  * Export the untrusted IP address and port to the environment
  */
@@ -433,8 +446,8 @@
 
     /* export X509 cert fingerprints */
     {
-        struct buffer sha1 = x509_get_sha1_fingerprint(peer_cert, &gc);
-        struct buffer sha256 = x509_get_sha256_fingerprint(peer_cert, &gc);
+        struct buffer sha1 = x509_get_fingerprint(peer_cert, MD_SHA1, &gc);
+        struct buffer sha256 = x509_get_fingerprint(peer_cert, MD_SHA256, &gc);
 
         snprintf(envname, sizeof(envname), "tls_digest_%d", cert_depth);
         setenv_str(es, envname, format_hex_ex(BPTR(&sha1), BLEN(&sha1), 0, 1, ":", &gc));
@@ -676,31 +689,7 @@
 
     if (cert_depth == opt->verify_hash_depth && opt->verify_hash)
     {
-        struct buffer cert_fp = { 0 };
-
-        switch (opt->verify_hash_algo)
-        {
-            case MD_SHA1:
-                cert_fp = x509_get_sha1_fingerprint(cert, &gc);
-                break;
-
-            case MD_SHA256:
-                cert_fp = x509_get_sha256_fingerprint(cert, &gc);
-                break;
-
-            default:
-                /* This should normally not happen at all; the algorithm used
-                 * is parsed by add_option() [options.c] and set to a predefined
-                 * value in an enumerated type.  So if this unlikely scenario
-                 * happens, consider this a failure
-                 */
-                msg(M_WARN,
-                    "Unexpected invalid algorithm used with "
-                    "--verify-hash (%i)",
-                    opt->verify_hash_algo);
-                ret = FAILURE;
-                goto cleanup;
-        }
+        struct buffer cert_fp = x509_get_fingerprint(cert, opt->verify_hash_algo, &gc);
 
         if (BLEN(&cert_fp) == 0)
         {
diff --git a/src/openvpn/ssl_verify_backend.h b/src/openvpn/ssl_verify_backend.h
index 46720d6..93916b7 100644
--- a/src/openvpn/ssl_verify_backend.h
+++ b/src/openvpn/ssl_verify_backend.h
@@ -75,6 +75,17 @@
                         const struct buffer *cert_hash);
 
 /*
+ * Export an X509 attribute as the X509_<depth>_<name> environment variable,
+ * replacing CR and LF in value with '?'.
+ *
+ * @param es            Environment set to add the variable to
+ * @param name          Attribute name
+ * @param value         Attribute value, modified in place
+ * @param depth         Depth of the certificate the attribute belongs to
+ */
+void do_setenv_x509(struct env_set *es, const char *name, char *value, int depth);
+
+/*
  * Library-specific functions.
  *
  * The following functions must be implemented on a library-specific basis.
@@ -91,24 +102,16 @@
 char *x509_get_subject(openvpn_x509_cert_t *cert, struct gc_arena *gc);
 
 /**
- * Retrieve the certificate's SHA1 fingerprint.
+ * Retrieve the certificate's fingerprint.
  *
  * @param cert          Certificate to retrieve the fingerprint from.
+ * @param algo          Hash algorithm to use.
  * @param gc            Garbage collection arena to use when allocating string.
  *
- * @return              a string containing the certificate fingerprint
+ * @return              a buffer containing the certificate fingerprint
  */
-struct buffer x509_get_sha1_fingerprint(openvpn_x509_cert_t *cert, struct gc_arena *gc);
-
-/**
- * Retrieve the certificate's SHA256 fingerprint.
- *
- * @param cert          Certificate to retrieve the fingerprint from.
- * @param gc            Garbage collection arena to use when allocating string.
- *
- * @return              a string containing the certificate fingerprint
- */
-struct buffer x509_get_sha256_fingerprint(openvpn_x509_cert_t *cert, struct gc_arena *gc);
+struct buffer x509_get_fingerprint(openvpn_x509_cert_t *cert, hash_algo_type algo,
+                                   struct gc_arena *gc);
 
 /*
  * Retrieve the certificate's username from the specified field.
diff --git a/src/openvpn/ssl_verify_mbedtls.c b/src/openvpn/ssl_verify_mbedtls.c
index 3e0a4ea..33fb9b0 100644
--- a/src/openvpn/ssl_verify_mbedtls.c
+++ b/src/openvpn/ssl_verify_mbedtls.c
@@ -76,7 +76,7 @@
     }
 
     /* Remember certificate hash */
-    struct buffer cert_fingerprint = x509_get_sha256_fingerprint(cert, &gc);
+    const struct buffer cert_fingerprint = x509_get_fingerprint(cert, MD_SHA256, &gc);
     cert_hash_remember(session, cert_depth, &cert_fingerprint);
 
     if (session->opt->verify_hash_no_ca)
@@ -529,9 +529,23 @@
     return FAILURE;
 }
 
-static struct buffer
-x509_get_fingerprint(const mbedtls_md_info_t *md_info, mbedtls_x509_crt *cert, struct gc_arena *gc)
+struct buffer
+x509_get_fingerprint(mbedtls_x509_crt *cert, hash_algo_type algo, struct gc_arena *gc)
 {
+    mbedtls_md_type_t md_type = MBEDTLS_MD_NONE;
+    switch (algo)
+    {
+        case MD_SHA1:
+            md_type = MBEDTLS_MD_SHA1;
+            break;
+
+        case MD_SHA256:
+            md_type = MBEDTLS_MD_SHA256;
+            break;
+    }
+    ASSERT(md_type != MBEDTLS_MD_NONE);
+
+    const mbedtls_md_info_t *md_info = mbedtls_md_info_from_type(md_type);
     const size_t md_size = mbedtls_md_get_size(md_info);
     struct buffer fingerprint = alloc_buf_gc(md_size, gc);
     mbedtls_md(md_info, cert->raw.p, cert->raw.len, BPTR(&fingerprint));
@@ -539,18 +553,6 @@
     return fingerprint;
 }
 
-struct buffer
-x509_get_sha1_fingerprint(mbedtls_x509_crt *cert, struct gc_arena *gc)
-{
-    return x509_get_fingerprint(mbedtls_md_info_from_type(MBEDTLS_MD_SHA1), cert, gc);
-}
-
-struct buffer
-x509_get_sha256_fingerprint(mbedtls_x509_crt *cert, struct gc_arena *gc)
-{
-    return x509_get_fingerprint(mbedtls_md_info_from_type(MBEDTLS_MD_SHA256), cert, gc);
-}
-
 char *
 x509_get_subject(mbedtls_x509_crt *cert, struct gc_arena *gc)
 {
@@ -569,22 +571,6 @@
     return subject;
 }
 
-static void
-do_setenv_x509(struct env_set *es, const char *name, char *value, int depth)
-{
-    char *name_expand;
-    size_t name_expand_size;
-
-    string_mod(value, CC_ANY, CC_CRLF, '?');
-    msg(D_X509_ATTR, "X509 ATTRIBUTE name='%s' value='%s' depth=%d", name, value, depth);
-    name_expand_size = 64 + strlen(name);
-    name_expand = (char *)malloc(name_expand_size);
-    check_malloc_return(name_expand);
-    snprintf(name_expand, name_expand_size, "X509_%d_%s", depth, name);
-    setenv_str(es, name_expand, value);
-    free(name_expand);
-}
-
 static char *
 asn1_buf_to_c_string(const mbedtls_asn1_buf *orig, struct gc_arena *gc)
 {
@@ -728,23 +714,14 @@
     {
         if (depth == 0 || (xt->flags & XT_FULL_CHAIN))
         {
-            if (0 == strcmp(xt->name, "SHA1") || 0 == strcmp(xt->name, "SHA256"))
+            const bool is_sha1 = strcmp(xt->name, "SHA1") == 0;
+            if (is_sha1 || strcmp(xt->name, "SHA256") == 0)
             {
                 /* Fingerprint is not part of X509 structure */
-                struct buffer cert_hash;
-                char *fingerprint;
-
-                if (0 == strcmp(xt->name, "SHA1"))
-                {
-                    cert_hash = x509_get_sha1_fingerprint(cert, &gc);
-                }
-                else
-                {
-                    cert_hash = x509_get_sha256_fingerprint(cert, &gc);
-                }
-
-                fingerprint =
-                    format_hex_ex(BPTR(&cert_hash), BLEN(&cert_hash), 0, 1 | FHE_CAPS, ":", &gc);
+                const hash_algo_type algo = is_sha1 ? MD_SHA1 : MD_SHA256;
+                struct buffer cert_hash = x509_get_fingerprint(cert, algo, &gc);
+                char *fingerprint =
+                    format_hex_ex(BPTR(&cert_hash), BLENZ(&cert_hash), 0, 1 | FHE_CAPS, ":", &gc);
                 do_setenv_x509(es, xt->name, fingerprint, depth);
             }
             else
diff --git a/src/openvpn/ssl_verify_openssl.c b/src/openvpn/ssl_verify_openssl.c
index bb5d26d..718680b 100644
--- a/src/openvpn/ssl_verify_openssl.c
+++ b/src/openvpn/ssl_verify_openssl.c
@@ -94,7 +94,7 @@
         goto cleanup;
     }
 
-    struct buffer cert_hash = x509_get_sha256_fingerprint(current_cert, &gc);
+    const struct buffer cert_hash = x509_get_fingerprint(current_cert, MD_SHA256, &gc);
     cert_hash_remember(session, X509_STORE_CTX_get_error_depth(ctx), &cert_hash);
 
     /* did peer present cert which was signed by our root cert? */
@@ -393,22 +393,25 @@
 }
 
 struct buffer
-x509_get_sha1_fingerprint(X509 *cert, struct gc_arena *gc)
+x509_get_fingerprint(X509 *cert, hash_algo_type algo, struct gc_arena *gc)
 {
-    const EVP_MD *sha1 = EVP_sha1();
-    struct buffer hash = alloc_buf_gc((size_t)EVP_MD_size(sha1), gc);
-    X509_digest(cert, EVP_sha1(), BPTR(&hash), NULL);
-    ASSERT(buf_inc_len(&hash, (int)EVP_MD_size(sha1)));
-    return hash;
-}
+    const EVP_MD *md = NULL;
+    switch (algo)
+    {
+        case MD_SHA1:
+            md = EVP_sha1();
+            break;
 
-struct buffer
-x509_get_sha256_fingerprint(X509 *cert, struct gc_arena *gc)
-{
-    const EVP_MD *sha256 = EVP_sha256();
-    struct buffer hash = alloc_buf_gc((size_t)EVP_MD_size(sha256), gc);
-    X509_digest(cert, EVP_sha256(), BPTR(&hash), NULL);
-    ASSERT(buf_inc_len(&hash, (int)EVP_MD_size(sha256)));
+        case MD_SHA256:
+            md = EVP_sha256();
+            break;
+    }
+    ASSERT(md);
+
+    const int md_size = (int)EVP_MD_size(md);
+    struct buffer hash = alloc_buf_gc((size_t)md_size, gc);
+    X509_digest(cert, md, BPTR(&hash), NULL);
+    ASSERT(buf_inc_len(&hash, md_size));
     return hash;
 }
 
@@ -501,23 +504,6 @@
     }
 }
 
-/* worker method for setenv_x509_track */
-static void
-do_setenv_x509(struct env_set *es, const char *name, char *value, int depth)
-{
-    char *name_expand;
-    size_t name_expand_size;
-
-    string_mod(value, CC_ANY, CC_CRLF, '?');
-    msg(D_X509_ATTR, "X509 ATTRIBUTE name='%s' value='%s' depth=%d", name, value, depth);
-    name_expand_size = 64 + strlen(name);
-    name_expand = (char *)malloc(name_expand_size);
-    check_malloc_return(name_expand);
-    snprintf(name_expand, name_expand_size, "X509_%d_%s", depth, name);
-    setenv_str(es, name_expand, value);
-    free(name_expand);
-}
-
 void
 x509_setenv_track(const struct x509_track *xt, struct env_set *es, const int depth, X509 *x509)
 {
@@ -539,19 +525,10 @@
                 case NID_sha1:
                 case NID_sha256:
                 {
-                    struct buffer fp_buf;
-                    char *fp_str = NULL;
-
-                    if (xt->nid == NID_sha1)
-                    {
-                        fp_buf = x509_get_sha1_fingerprint(x509, &gc);
-                    }
-                    else
-                    {
-                        fp_buf = x509_get_sha256_fingerprint(x509, &gc);
-                    }
-
-                    fp_str = format_hex_ex(BPTR(&fp_buf), BLEN(&fp_buf), 0, 1 | FHE_CAPS, ":", &gc);
+                    const hash_algo_type algo = xt->nid == NID_sha1 ? MD_SHA1 : MD_SHA256;
+                    struct buffer fp_buf = x509_get_fingerprint(x509, algo, &gc);
+                    char *fp_str =
+                        format_hex_ex(BPTR(&fp_buf), BLENZ(&fp_buf), 0, 1 | FHE_CAPS, ":", &gc);
                     do_setenv_x509(es, xt->name, fp_str, depth);
                 }
                 break;
diff --git a/tests/unit_tests/openvpn/mock_ssl_dependencies.c b/tests/unit_tests/openvpn/mock_ssl_dependencies.c
index b22dd89..65e4635 100644
--- a/tests/unit_tests/openvpn/mock_ssl_dependencies.c
+++ b/tests/unit_tests/openvpn/mock_ssl_dependencies.c
@@ -64,3 +64,9 @@
 {
     return FAILURE;
 }
+
+void
+do_setenv_x509(struct env_set *es, const char *name, char *value, int depth)
+{
+    assert_false(true);
+}


_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
