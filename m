Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D257606A31A
	for <openvpn-devel@archiver.kernel.org>; Sun, 20 Dec 2026 13:06:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=c++nus7t;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=On6TMaaR;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=dPfUrgrI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=LKmW35kFMlxyjpfGhG9+sKmzYT86c9y7guk+YFD1Jd8=; b=c++nus7t0EuiDj
	SymLzUKArpeTs3VEgsVLu1fZsHmsAcHrztTXpd1Ae+qiZz0tbXmNunLydTOeIO0jMxPFmMqirWCrq
	Gb5Cv/kpb4O9BpjuXlbCqicEuA8hIblBZE3wfgY0qhHYYhE1UmJ5aHcURLEQNmiKaKfkwcwbKa4GJ
	K9A=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xfGc5-000000003BJ-2IVk;
	Sun, 20 Dec 2026 13:06:09 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@blue4.greenie.muc.de>)
 id 1xfGc3-000000003B4-3UbA for openvpn-devel@lists.sourceforge.net;
 Sun, 20 Dec 2026 13:06:07 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=/P7atV9Mj7OmxyIbe5z4CO7a2QDcLu+g1xZMug+7cqA=; b=On6TMaaRR6izidxKQGk9pI0yl3
 jCJy1JWBmO7NFTgwQj29G8zPUgU2isB7znMgBpEXZL6NOXBEkA5qlMbkqITFXVWwNKnDyZ46TCXVb
 2oy8ql3qqmTzE1XYhMlKYwxDEKsT3GbJ/O1g55ejk2Xbewbj+88428aa6ZZYrZcJGUv0=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=/P7atV9Mj7OmxyIbe5z4CO7a2QDcLu+g1xZMug+7cqA=; b=dPfUrgrIm0mrQOymQYVFkkw9tf
 eMrTKI+m4vbKKvm4hO7X/jZet3J610E6y+xIi0bgTwEfU951/xjnL6G8D6kHozwnnnjpwMQOtbaUC
 ZldrU9MwaQSRs+A9WnQNWoQCkRcGBV1apqSIRilrcBO/dY11uE4KlHZgCoh+5AmK45Xg=;
Received: from [193.149.48.129] (helo=blue.greenie.muc.de)
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xfGc2-000000001Qi-3HGm for openvpn-devel@lists.sourceforge.net;
 Sun, 20 Dec 2026 13:06:07 +0000
Received: from blue.greenie.muc.de (localhost [127.0.0.1])
 by blue.greenie.muc.de (8.18.1/8.18.1) with ESMTP id 6BKD5xsu029329
 for <openvpn-devel@lists.sourceforge.net>; Sun, 20 Dec 2026 14:05:59 +0100
Received: (from gert@localhost)
 by blue.greenie.muc.de (8.18.2/8.18.1/Submit) id 6BKD5xdS029328
 for openvpn-devel@lists.sourceforge.net; Sun, 20 Dec 2026 14:05:59 +0100
From: Gert Doering <gert@greenie.muc.de>
To: openvpn-devel@lists.sourceforge.net
Date: Sun, 20 Dec 2026 14:05:54 +0100
Message-ID: <20261220130559.29314-1-gert@greenie.muc.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <gerrit.1797392035000.I4acfbc56e62b741c0db77a3aee062c321a4d8a18@gerrit.openvpn.net>
References: <gerrit.1797392035000.I4acfbc56e62b741c0db77a3aee062c321a4d8a18@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 1.3 (+)
X-Headers-End: 1xfGc2-000000001Qi-3HGm
Subject: [Openvpn-devel] [PATCH v1] Escape control characters in the OpenSSL
 certificate subject again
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

From: Hansaem Wi <hansaemw@gmail.com>

Commit 22a24132 ("Check for \0 and RFC 2253 chars in cert subjects")
dropped ASN1_STRFLGS_ESC_CTRL from x509_get_subject() so that embedded
null bytes reach the new check instead of being printed as \00. As a
side effect, other control characters are no longer escaped either: a
CR or LF in the subject of a certificate presented during the TLS
handshake now goes verbatim into the "VERIFY ERROR: ... subject=" log
line and to the management interface (>LOG:), where it starts a new
line.

The backports of that fix to release/2.7 (cf4384ee) and release/2.6
(e47a507c) avoid this by printing the subject twice: once without
ESC_CTRL to look for null bytes, and then with ESC_CTRL for the result.
Do the same on master, keeping ASN1_STRFLGS_ESC_2253 in both passes.

Mbed TLS (4.0 and later) escapes control characters in
mbedtls_x509_dn_gets() in the same \XX form, so the new unit test
expects the same subject string from both backends.

Assisted-by: Claude Code:claude-opus-5-5
Change-Id: I4acfbc56e62b741c0db77a3aee062c321a4d8a18
Signed-off-by: Hansaem Wi <hansaemw@gmail.com>
Acked-by: Max Fillinger <max@max-fillinger.net>
Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2441
---

This change was reviewed on Gerrit and approved by at least one
developer. I request to merge it to master.

Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2441
This mail reflects revision 1 of this Change.

Acked-by according to Gerrit (reflected above):
Max Fillinger <max@max-fillinger.net>

        
diff --git a/src/openvpn/ssl_verify_openssl.c b/src/openvpn/ssl_verify_openssl.c
index 718680b..efe72ca 100644
--- a/src/openvpn/ssl_verify_openssl.c
+++ b/src/openvpn/ssl_verify_openssl.c
@@ -428,6 +428,7 @@
         goto err;
     }
 
+    /* Get the subject with unescaped control characters so that we can check for null bytes. */
     X509_NAME_print_ex(subject_bio, X509_get_subject_name(cert), 0,
                        XN_FLAG_SEP_CPLUS_SPC | XN_FLAG_FN_SN | ASN1_STRFLGS_ESC_2253 | ASN1_STRFLGS_UTF8_CONVERT);
 
@@ -448,6 +449,22 @@
         }
     }
 
+    /* Now output the subject with escaped control characters, so that a CR or
+     * LF in the peer's certificate cannot start a new line in the log or on
+     * the management interface. */
+    if (BIO_reset(subject_bio) != 1)
+    {
+        goto err;
+    }
+    X509_NAME_print_ex(subject_bio, X509_get_subject_name(cert), 0,
+                       XN_FLAG_SEP_CPLUS_SPC | XN_FLAG_FN_SN | ASN1_STRFLGS_ESC_2253 | ASN1_STRFLGS_UTF8_CONVERT
+                           | ASN1_STRFLGS_ESC_CTRL);
+    if (BIO_eof(subject_bio))
+    {
+        goto err;
+    }
+    BIO_get_mem_ptr(subject_bio, &subject_mem);
+
     subject = gc_malloc(subject_mem->length + 1, false, gc);
 
     memcpy(subject, subject_mem->data, subject_mem->length);
diff --git a/tests/unit_tests/openvpn/test_ssl.c b/tests/unit_tests/openvpn/test_ssl.c
index 85b8d12..9a28a9d 100644
--- a/tests/unit_tests/openvpn/test_ssl.c
+++ b/tests/unit_tests/openvpn/test_ssl.c
@@ -1045,6 +1045,43 @@
     free_certificate(cert);
 }
 
+/* Cert with CN="line1\r\nline2".
+ *
+ * Generated with the same Python script as above, with
+ *
+ * name = "line1\r\nline2"
+ * distinguished_name = x509.Name([x509.NameAttribute(NameOID.COMMON_NAME, name)])
+ */
+static const char *cert_with_ctrl_chars =
+    "-----BEGIN CERTIFICATE-----\n"
+    "MIIBaTCB8aADAgECAhQ0J9I8m3Up5hVigcwCBnIGAJ/i/jAKBggqhkjOPQQDAjAX\n"
+    "MRUwEwYDVQQDDAxsaW5lMQ0KbGluZTIwHhcNMjYxMjE2MDMzMTQ4WhcNMzYxMjEz\n"
+    "MDMzMTQ4WjAXMRUwEwYDVQQDDAxsaW5lMQ0KbGluZTIwdjAQBgcqhkjOPQIBBgUr\n"
+    "gQQAIgNiAARL28LY3DUId2JniVjYBWjbi1ejAGiBKjJbqHrFFVFwS+mZh4JUa1Of\n"
+    "iZZBWyPylHo9TxdH1S64WnUENtf/Ju07GsVqJDEphRcMOjQxH0h6IwUyGi5X661F\n"
+    "NZLS52RAM8MwCgYIKoZIzj0EAwIDZwAwZAIwYx+HZl9dbrr/x7YQe9knb2fui8FI\n"
+    "J/Apshzq0iQfNi3avCPGaRPMkDLfOrpyvvuNAjAryeE1VObHceLXjXf7PiGLHJOk\n"
+    "uJPBD+qjU+vkhHFHAkaQE81hZJrVTYC/Fvqumtk=\n"
+    "-----END CERTIFICATE-----\n";
+
+void
+ssl_test_escape_ctrl_chars_in_subject(void **state)
+{
+    openvpn_x509_cert_t *cert = get_certificate(cert_with_ctrl_chars);
+    struct gc_arena gc = gc_new();
+
+    char *subject = x509_get_subject(cert, &gc);
+    assert_non_null(subject);
+
+    /* The subject ends up in the log and on the management interface, so a
+     * CR or LF from the peer's certificate must not reach them unescaped.
+     * OpenSSL and Mbed TLS both escape control characters as \XX. */
+    assert_string_equal(subject, "CN=line1\\0D\\0Aline2");
+
+    gc_free(&gc);
+    free_certificate(cert);
+}
+
 void
 ssl_test_extract_peer_info(void **state)
 {
@@ -1135,6 +1172,7 @@
         cmocka_unit_test(ssl_test_extract_last_matching_field),
         cmocka_unit_test(ssl_test_reject_null_in_cert_subject),
         cmocka_unit_test(ssl_test_escape_rfc_2253_chars_in_subject),
+        cmocka_unit_test(ssl_test_escape_ctrl_chars_in_subject),
         cmocka_unit_test(ssl_test_extract_peer_info),
         cmocka_unit_test(test_acc_parse_client_messages),
         cmocka_unit_test(test_parse_acc_parameters),


_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
