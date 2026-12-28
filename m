Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BF23606A31F
	for <openvpn-devel@archiver.kernel.org>; Mon, 28 Dec 2026 16:35:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=XA+bID2y;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=m7rshvgA;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=QPXWDE2T
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=S/2/krcW48XdGXRBUd/04trg/MNUrwV/l7OWfsX6ayg=; b=XA+bID2yRr73lp
	BQfYhmCqA9Y3kBU7A9HoZxDbPygHFNvwmTd0pt6FKfDu9xEHOlL5htySAYaPCEZGbkMP2sfgjlW7H
	PcJwFADqpVfYnzncW1ACOh3vZYXqs5/jPXeENSKkqYjoAUA1L44mN+e3uvv6EgX7SNeeILSA2MEJr
	wkk=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xiDhH-0000000043z-2X5V;
	Mon, 28 Dec 2026 16:35:43 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@blue4.greenie.muc.de>)
 id 1xiDhF-0000000043t-1lYY for openvpn-devel@lists.sourceforge.net;
 Mon, 28 Dec 2026 16:35:41 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=BZHI44eOiKvdBqMEuLJRr2MOBzwZ9GXgdY2jzQGM1Lk=; b=m7rshvgAOXoTuLpB+0BelRZImC
 M8AeO59mKM93m69CPbTYmCDta86Qb8ESjBDxcaXzLmeUJskUBIGsVr9BrBjuxi4VzD6MFw/DAQitb
 2HvFVzAMfqyT3weWYCREnTzx/q9/PIcjw5g2QNH/q/ORx3w960aI4qMY0jU+VVQFa1X8=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=BZHI44eOiKvdBqMEuLJRr2MOBzwZ9GXgdY2jzQGM1Lk=; b=QPXWDE2TsUbH1v9j/FCQKpP8ZV
 e+tqxvDkNKryEy6HWs5AufuHtHfB7sV12j2sdz/seHIHb7M4rMPyNsV8AbgSQyzWdVpUV3WhKsu/3
 eftYZCwciVHnhy+zxhc5H69l0G+uFdjv0EICiVVw9agTT164kmAwyUBNfSu+0onveWEM=;
Received: from [193.149.48.129] (helo=blue.greenie.muc.de)
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xiDhE-000000006Ed-17Bi for openvpn-devel@lists.sourceforge.net;
 Mon, 28 Dec 2026 16:35:41 +0000
Received: from blue.greenie.muc.de (localhost [127.0.0.1])
 by blue.greenie.muc.de (8.18.1/8.18.1) with ESMTP id 6BSGZXcm021019
 for <openvpn-devel@lists.sourceforge.net>; Mon, 28 Dec 2026 17:35:33 +0100
Received: (from gert@localhost)
 by blue.greenie.muc.de (8.18.2/8.18.1/Submit) id 6BSGZXX9021018
 for openvpn-devel@lists.sourceforge.net; Mon, 28 Dec 2026 17:35:33 +0100
From: Gert Doering <gert@greenie.muc.de>
To: openvpn-devel@lists.sourceforge.net
Date: Mon, 28 Dec 2026 17:35:25 +0100
Message-ID: <20261228163532.20998-1-gert@greenie.muc.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <gerrit.1798324426000.I1c2e2a9cfe13ae7b32d1ed27a5faad00e60345fd@gerrit.openvpn.net>
References: <gerrit.1798324426000.I1c2e2a9cfe13ae7b32d1ed27a5faad00e60345fd@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 1.3 (+)
X-Headers-End: 1xiDhE-000000006Ed-17Bi
Subject: [Openvpn-devel] [PATCH v2] ACC: ensure that base64 encoded ACC do
 not contain special characters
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
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Arne Schwabe <arne@rfc2549.org>

Since we pass the base64 payload directly to the management interface,
we should not pass anything that might end up breaking the management
interface parsing, such as newlines. That could lead to an attacker
faking output from OpenVPN.

Remove CC_XDIGIT and replace it with CC_BASE64. Adding CC_BASE64 as
an additional class would be the highest bit of an integer and would
force replacing int/unsigned with either consequent unsigned int or
a larger integer type like uint64_t.

Also move the debug logging that an acc message is received to
D_PUSH_DEBUG.

Reported-By: @tikipiya
Change-Id: I1c2e2a9cfe13ae7b32d1ed27a5faad00e60345fd
Signed-off-by: Arne Schwabe <arne@rfc2549.org>
Acked-by: Razvan Cojocaru <razvanc@mailbox.org>
Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2497
---

This change was reviewed on Gerrit and approved by at least one
developer. I request to merge it to master.

Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2497
This mail reflects revision 2 of this Change.

Acked-by according to Gerrit (reflected above):
Razvan Cojocaru <razvanc@mailbox.org>

        
diff --git a/src/openvpn/acc.c b/src/openvpn/acc.c
index dae614a..25a7793 100644
--- a/src/openvpn/acc.c
+++ b/src/openvpn/acc.c
@@ -49,7 +49,8 @@
     const char *payload_msg = NULL;
 
     /* For simplicity, we always encode payload to be base64 encoded
-     * if not already in base64 format */
+     * if not already in base64 format. This also encodes all problematic
+     * characters, so on the management interface it is only base64 characters */
     if (flags & ACC_MESSAGE_FLAGS_ASCII)
     {
         char *b64out = NULL;
@@ -82,7 +83,7 @@
     }
     gc_free(&gc);
 #endif /* ifdef ENABLE_MANAGEMENT */
-    msg(D_PUSH, "Received custom app control message (protocol '%s'%s)",
+    msg(D_PUSH_DEBUG, "Received custom app control message (protocol '%s'%s)",
         protocol, fragment ? ", fragment" : "");
 }
 
@@ -222,6 +223,18 @@
         goto err;
     }
 
+    if (*buf_cblast(&buf) != 0)
+    {
+        err_reason = "message not NUL terminated";
+        goto err;
+    }
+
+    if (flags & ACC_MESSAGE_FLAGS_BASE64
+        && !string_check_buf(&buf, CC_BASE64 | CC_NULL, 0))
+    {
+        err_reason = "invalid characters in base64 encoded payload";
+        goto err;
+    }
 
     log_acc_message(c, &buf, payload_len, protocol, flags);
     gc_free(&gc);
diff --git a/src/openvpn/buffer.c b/src/openvpn/buffer.c
index 402c5ae..2059f2a 100644
--- a/src/openvpn/buffer.c
+++ b/src/openvpn/buffer.c
@@ -893,11 +893,10 @@
     {
         return true;
     }
-    if ((flags & CC_XDIGIT) && isxdigit(c))
+    if ((flags & CC_BASE64) && (isalnum(c) || c == '+' || c == '/' || c == '='))
     {
         return true;
     }
-
     if ((flags & CC_BLANK) && (c == ' ' || c == '\t'))
     {
         return true;
diff --git a/src/openvpn/buffer.h b/src/openvpn/buffer.h
index 4664f0e..cf64661 100644
--- a/src/openvpn/buffer.h
+++ b/src/openvpn/buffer.h
@@ -1694,7 +1694,7 @@
 #define CC_PRINT  (1 << 7)         /**< printable (>= 32, != 127) */
 #define CC_PUNCT  (1 << 8)         /**< punctuation \c ispunct() */
 #define CC_SPACE  (1 << 9)         /**< whitespace \c isspace() */
-#define CC_XDIGIT (1 << 10)        /**< hex digit \c isxdigit() */
+#define CC_BASE64 (1 << 10)        /**< Base64: isalnum(), plus (+), slash(/), equal (=)  */
 
 #define CC_BLANK   (1 << 11)       /**< space or tab */
 #define CC_NEWLINE (1 << 12)       /**< newline */
diff --git a/tests/unit_tests/openvpn/test_acc.c b/tests/unit_tests/openvpn/test_acc.c
index bc103b4..7c1c356 100644
--- a/tests/unit_tests/openvpn/test_acc.c
+++ b/tests/unit_tests/openvpn/test_acc.c
@@ -82,7 +82,7 @@
     skip();
 #else
     /* ensure that the messages get to mock_msg */
-    x_debug_level = 3;
+    x_debug_level = 7;
     management = (void *)0x12345678;
     struct gc_arena gc = gc_new();
 
@@ -165,6 +165,27 @@
     assert_string_equal(mock_msg_buf, error);
     assert_string_equal(mock_managment_buf, "");
 
+    /* last character not NUL */
+    const char msg_nonull[] = "ACC,power,12,6F,aGVsbG8gdw===";
+    buf_set_read(&msg_buf, (void *)msg_nonull, sizeof(msg_nonull) - 1);
+    receive_acc_message(&c, &msg_buf);
+
+    error = "WARNING: Received malformed custom app control channel message "
+            "(message not NUL terminated): 4143432c 706f7765 722c3132 2c36462c "
+            "61475673 62473867 64773d3d 3d";
+    assert_string_equal(mock_msg_buf, error);
+    assert_string_equal(mock_managment_buf, "");
+
+    /* Invalid characters present */
+    const char invalid_chars_msg[] = "ACC,flower,36,6,HELLO\nCLIENT:ENV,username=admin\nEND\n";
+    buf_set_read(&msg_buf, (void *)invalid_chars_msg, sizeof(invalid_chars_msg));
+    receive_acc_message(&c, &msg_buf);
+    error = "WARNING: Received malformed custom app control channel message "
+            "(invalid characters in base64 encoded payload): 4143432c 666c6f77 "
+            "65722c33 362c362c 48454c4c 4f0a434c 49454e54 3a454e5[more...]";
+    assert_string_equal(mock_msg_buf, error);
+    assert_string_equal(mock_managment_buf, "");
+
     x_debug_level = 0;
     management = NULL;
     gc_free(&gc);


_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
