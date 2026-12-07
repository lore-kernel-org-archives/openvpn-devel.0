Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03966606A339
	for <openvpn-devel@archiver.kernel.org>; Mon,  7 Dec 2026 21:52:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=nKfIP89r;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=HIQtS+eU;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=MQjrgjqa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=pEiTWA5ThxRWN0pkPBXNgGP9ztMKvMpACbIgR9AylLw=; b=nKfIP89rWt/0CE
	dDF46hafjgitCFO8Am8kRJQaKd+PTff6px6dwwdiGhWctJf/UPTwbJsH/z6yBcYq50tdArxNlFgxd
	7hV3wLuGZaKvntCRb73pbPuCoqrjn2HPJW1NhHPhUKko8jeKXWIOVnHytUKkItRS8mLwR1eSyiWco
	Yqc=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xagdC-000000002gT-0mPN;
	Mon, 07 Dec 2026 21:52:22 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@blue4.greenie.muc.de>)
 id 1xagd2-000000002gI-3sBT for openvpn-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 21:52:12 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=RuKCrFl0mvMMxn9BQnw7AaqN+gncObX3axChcz/41yE=; b=HIQtS+eUghmxh26N2KWMzGDH+l
 FPCQCwcrx3UklmgkVWcxXPXbUPKG355aIexggBflhyEoFsLmgHdMhV5uz/Sxqmt+T16ZJ6TOswoxi
 M38AHDg6iL1e0FYQR2OtVtCEMi6b+ovMNBgXSn1vjyWc5ujoDo/tAHZmiA1KqpNJ7czY=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=RuKCrFl0mvMMxn9BQnw7AaqN+gncObX3axChcz/41yE=; b=MQjrgjqa0uZkQtbWK8Dsv/Modn
 dpdamWWt7JaWp8vgmsCihT1yVdjEe3kP7jSHBFYYdpERA2mMZLl8MwlTuZ4cBwtC5Hfo/THNq9tZk
 WehQIFlI+7OKtjXy509g6YNyIItpmuNY6YZX7hdy0ZxLXDSxdFueihCpKOpwwOCMWhgs=;
Received: from [193.149.48.129] (helo=blue.greenie.muc.de)
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xagd1-000000006ng-0UMp for openvpn-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 21:52:12 +0000
Received: from blue.greenie.muc.de (localhost [127.0.0.1])
 by blue.greenie.muc.de (8.18.1/8.18.1) with ESMTP id 6B7Lq4LN023266
 for <openvpn-devel@lists.sourceforge.net>; Mon, 7 Dec 2026 22:52:04 +0100
Received: (from gert@localhost)
 by blue.greenie.muc.de (8.18.2/8.18.1/Submit) id 6B7Lq4gF023265
 for openvpn-devel@lists.sourceforge.net; Mon, 7 Dec 2026 22:52:04 +0100
From: Gert Doering <gert@greenie.muc.de>
To: openvpn-devel@lists.sourceforge.net
Date: Mon,  7 Dec 2026 22:51:59 +0100
Message-ID: <20261207215204.23249-1-gert@greenie.muc.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <gerrit.1796223614000.Id7bb50f7cdced3a73b930b124381405e59dbfbad@gerrit.openvpn.net>
References: <gerrit.1796223614000.Id7bb50f7cdced3a73b930b124381405e59dbfbad@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 1.3 (+)
X-Headers-End: 1xagd1-000000006ng-0UMp
Subject: [Openvpn-devel] [PATCH v1] test_pkcs11: Avoid sign conversion
 warnings with OpenSSL forks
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Frank Lichtenheld <frank@lichtenheld.com>

- Use openssl_err_t. For printf just use a big type that should
  cover all the variants instead of adding a dedicated format
  define.
- Cast return value of EVP_MD_size like we do everwhere else
  already.

Change-Id: Id7bb50f7cdced3a73b930b124381405e59dbfbad
Signed-off-by: Frank Lichtenheld <frank@lichtenheld.com>
Acked-by: Razvan Cojocaru <razvanc@mailbox.org>
Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2391
---

This change was reviewed on Gerrit and approved by at least one
developer. I request to merge it to master.

Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2391
This mail reflects revision 1 of this Change.

Acked-by according to Gerrit (reflected above):
Razvan Cojocaru <razvanc@mailbox.org>

        
diff --git a/tests/unit_tests/openvpn/test_pkcs11.c b/tests/unit_tests/openvpn/test_pkcs11.c
index 3351eac..c6b02807 100644
--- a/tests/unit_tests/openvpn/test_pkcs11.c
+++ b/tests/unit_tests/openvpn/test_pkcs11.c
@@ -33,6 +33,7 @@
 #include "cert_data.h"
 #include "pkcs11.h"
 #include "ssl.h"
+#include "openssl_compat.h"
 
 #include <setjmp.h>
 #include <cmocka.h>
@@ -50,10 +51,10 @@
 void
 crypto_print_openssl_errors(const unsigned int flags)
 {
-    unsigned long e;
+    openssl_err_t e;
     while ((e = ERR_get_error()))
     {
-        msg(flags, "OpenSSL error %lu: %s", e, ERR_error_string(e, NULL));
+        msg(flags, "OpenSSL error %zu: %s", (size_t)e, ERR_error_string(e, NULL));
     }
 }
 #endif
@@ -183,7 +184,7 @@
 static void
 sha1_fingerprint(X509 *x509, uint8_t *hash, int capacity)
 {
-    assert_true(capacity >= EVP_MD_size(EVP_sha1()));
+    assert_true(capacity >= (int)EVP_MD_size(EVP_sha1()));
     assert_int_equal(X509_digest(x509, EVP_sha1(), hash, NULL), 1);
 }
 


_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
