Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77618606A31A
	for <openvpn-devel@archiver.kernel.org>; Tue,  1 Dec 2026 16:17:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=jgKFt4E3;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=RXHzRnrP;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=KhEbEO+7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=nkPsXDo45ekzXaNLP8xHkfokataPqXpF3Q1MiwbK/kQ=; b=jgKFt4E32VULx3
	Id4iNggj4TPI54w/6XVrbRzHhMxl8ft8eAXEBLkU60gOpSraJbuJTrOmWzq9Vcyjy4gprG25nL+mm
	dbHHbiVapOK+OrDqyJxQ74uMVDyQ8C6y/mqShLyW2Cy7Yiw+VuWYgZ4pfW9Z4A1Nn+YBLJrfnjrKq
	XwY=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xYQXl-000000002TU-2ugs;
	Tue, 01 Dec 2026 16:17:25 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@blue4.greenie.muc.de>)
 id 1xYQXj-000000002TF-28zm for openvpn-devel@lists.sourceforge.net;
 Tue, 01 Dec 2026 16:17:23 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=QX9rtQ6HtpEORVg5Mffm5RlfJL1p7GID18dykFWSnU4=; b=RXHzRnrPnE8gN4fYdqRKouv6Ur
 Ew7X1efNih57AO+6Jwb/6EcQQuET3mDQicIEu4RfCkyeW6ycTn4YQepmXtRIWXj+OO/MuYgI3oKfo
 +sTtpTDMQCSNTGmDx6/69AhWVwZ+kHGBLftyJ6S4uw183+U/dsz5iWE4UIcYIK2ah2EI=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=QX9rtQ6HtpEORVg5Mffm5RlfJL1p7GID18dykFWSnU4=; b=KhEbEO+7BIB/nXJ4D0HvKpyl7M
 WillM2+GukXfdRT9khWu1L7Sg4AwafVA8Xg7RzjwzZfSxibD1+5gU5wCR+TlQhbRGpEChKrjsmT1r
 iGGoC4sQ+6MSYv59XkZvDJHa8dXGDgxWOazbuemH9vQkrZF5gAfPRypbNfTF9XuFRFME=;
Received: from [193.149.48.129] (helo=blue.greenie.muc.de)
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xYQXg-000000003va-17GX for openvpn-devel@lists.sourceforge.net;
 Tue, 01 Dec 2026 16:17:23 +0000
Received: from blue.greenie.muc.de (localhost [127.0.0.1])
 by blue.greenie.muc.de (8.18.1/8.18.1) with ESMTP id 6B1GHDvG009845
 for <openvpn-devel@lists.sourceforge.net>; Tue, 1 Dec 2026 17:17:13 +0100
Received: (from gert@localhost)
 by blue.greenie.muc.de (8.18.2/8.18.1/Submit) id 6B1GHDsP009844
 for openvpn-devel@lists.sourceforge.net; Tue, 1 Dec 2026 17:17:13 +0100
From: Gert Doering <gert@greenie.muc.de>
To: openvpn-devel@lists.sourceforge.net
Date: Tue,  1 Dec 2026 17:17:07 +0100
Message-ID: <20261201161712.9829-1-gert@greenie.muc.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <gerrit.1795426616000.I6c6dfed1557608d5b1442fb008bf84fa4f948579@gerrit.openvpn.net>
References: <gerrit.1795426616000.I6c6dfed1557608d5b1442fb008bf84fa4f948579@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 1.3 (+)
X-Headers-End: 1xYQXg-000000003va-17GX
Subject: [Openvpn-devel] [PATCH v14] Reject certificates with too large
 serial numbers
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

From: Max Fillinger <max@max-fillinger.net>

Arturs Parker and Jim Biniyaz, ResilientX Security, reported that
OpenVPN with the Mbed TLS backend can be DoS'd by sending certificates
with extremely large (8 KB) serial numbers, because the functions for
writing these serial numbers in decimal are inefficient.

This could be fixed by checking the serial number size before printing,
but we decided instead to check the certificates immediately (both in
Mbed TLS and OpenSSL) and refuse them if their serial number is too
large. This is because someone sending a certificate with an excessively
long serial number is likely up to no good, and we would rather not wait
to find out if they can also cause problems in other places.

We use 40 bytes as the limit for serial numbers, which is twice the
maximum allowed by RFC 5280.

CVE: 2026-135412
Reported-by: Arturs Parker and Jim Biniyaz, ResilientX Security
Github: OpenVPN/openvpn-private-issues/issues/187
Change-Id: I6c6dfed1557608d5b1442fb008bf84fa4f948579
Signed-off-by: Max Fillinger <max@max-fillinger.net>
Acked-by: Steffan Karger <steffan@karger.me>
Gerrit URL: https://gerrit.openvpn.net/c/openvpn-private/+/2325
---

This change was reviewed on Gerrit and approved by at least one
developer. I request to merge it to master.

Gerrit URL: https://gerrit.openvpn.net/c/openvpn-private/+/2325
This mail reflects revision 14 of this Change.

Acked-by according to Gerrit (reflected above):
Steffan Karger <steffan@karger.me>

        
diff --git a/src/openvpn/ssl_verify.h b/src/openvpn/ssl_verify.h
index e77bc4a..39f39b0 100644
--- a/src/openvpn/ssl_verify.h
+++ b/src/openvpn/ssl_verify.h
@@ -53,6 +53,20 @@
 /** Maximum length of common name */
 #define TLS_USERNAME_LEN 64
 
+/**
+ * Maximum length for serial numbers.
+ *
+ * RFC 5280 says that conformant CAs must not issue certificates with serial
+ * numbers longer than 20 bytes. To be generous, we allow double that amount.
+ *
+ * Note that the OpenSSL and Mbed TLS backends calculate the serial size
+ * slightly differently, with Mbed TLS taking the length of the DER encoded
+ * number in the certificate, and OpenSSL the size of the bignum representation.
+ * For some numbers, there is a 1 byte difference in the sizes of these
+ * representations.
+ */
+#define MAX_SERIAL_SIZE 40
+
 /** Structure containing the hash for a single certificate */
 struct cert_hash
 {
diff --git a/src/openvpn/ssl_verify_mbedtls.c b/src/openvpn/ssl_verify_mbedtls.c
index bba2f2f..3e0a4ea 100644
--- a/src/openvpn/ssl_verify_mbedtls.c
+++ b/src/openvpn/ssl_verify_mbedtls.c
@@ -43,6 +43,19 @@
 
 #define MAX_SUBJECT_LENGTH 256
 
+/**
+ * Check the size of a certificate serial number.
+ *
+ * @param cert  Certificate to check.
+ *
+ * @return True if the size of the serial number is acceptable.
+ */
+static bool
+backend_x509_serial_size_ok(const mbedtls_x509_crt *cert)
+{
+    return cert->serial.len <= MAX_SERIAL_SIZE;
+}
+
 int
 verify_callback(void *session_obj, mbedtls_x509_crt *cert, int cert_depth, uint32_t *flags)
 {
@@ -54,6 +67,14 @@
 
     session->verified = false;
 
+    if (!backend_x509_serial_size_ok(cert))
+    {
+        *flags |= MBEDTLS_X509_BADCERT_OTHER;
+        msg(D_TLS_ERRORS, "VERIFY ERROR: depth=%d, Certificate with excessively long serial, maximum is %d bytes.",
+            cert_depth, MAX_SERIAL_SIZE);
+        goto cleanup;
+    }
+
     /* Remember certificate hash */
     struct buffer cert_fingerprint = x509_get_sha256_fingerprint(cert, &gc);
     cert_hash_remember(session, cert_depth, &cert_fingerprint);
@@ -112,6 +133,7 @@
         *flags |= MBEDTLS_X509_BADCERT_OTHER;
     }
 
+cleanup:
     gc_free(&gc);
 
     /*
diff --git a/src/openvpn/ssl_verify_openssl.c b/src/openvpn/ssl_verify_openssl.c
index 731ab3e..ee29691 100644
--- a/src/openvpn/ssl_verify_openssl.c
+++ b/src/openvpn/ssl_verify_openssl.c
@@ -46,6 +46,28 @@
 #include <openssl/err.h>
 #include <openssl/x509v3.h>
 
+/**
+ * Check the size of a certificate serial number.
+ *
+ * @param cert  Certificate to check.
+ *
+ * @return True if the size of the serial number is acceptable.
+ */
+static bool
+backend_x509_serial_size_ok(const X509 *cert)
+{
+    bool size_ok = false;
+    const ASN1_INTEGER *asn1_i = X509_get0_serialNumber(cert);
+    BIGNUM *bn_serial = ASN1_INTEGER_to_BN(asn1_i, NULL);
+    if (bn_serial != NULL)
+    {
+        int size = BN_num_bytes(bn_serial);
+        size_ok = size <= MAX_SERIAL_SIZE;
+    }
+    BN_free(bn_serial);
+    return size_ok;
+}
+
 int
 verify_callback(int preverify_ok, X509_STORE_CTX *ctx)
 {
@@ -61,6 +83,13 @@
     ASSERT(session);
 
     X509 *current_cert = X509_STORE_CTX_get_current_cert(ctx);
+    if (!backend_x509_serial_size_ok(current_cert))
+    {
+        msg(D_TLS_ERRORS, "VERIFY ERROR: depth=%d, Certificate with excessively long serial, maximum is %d bytes.",
+            X509_STORE_CTX_get_error_depth(ctx), MAX_SERIAL_SIZE);
+        goto cleanup;
+    }
+
     struct buffer cert_hash = x509_get_sha256_fingerprint(current_cert, &gc);
     cert_hash_remember(session, X509_STORE_CTX_get_error_depth(ctx), &cert_hash);
 


_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
