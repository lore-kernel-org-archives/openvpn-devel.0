Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC621606A31A
	for <openvpn-devel@archiver.kernel.org>; Thu, 10 Dec 2026 07:57:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=hGq/hk4l;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=cnfyIP4k;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=K70MYKkt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=k+gIwyLOhxhu5T4tazzuDasr4hRrR8YKPb3WB0UDc6g=; b=hGq/hk4lX4Db6i
	uxm4uagwSQwoyFV7yFxY0jVsQbLKbG0oEa+zch0fBm4izkmnI3ryOF5tqLqmwmVdMvDtmjFjujdZO
	oFr3jZfwhhzyNmS0ZxXY4uW6uDC+X6zJIkgmzc78fwUnC/cDXp9o7DAsbT1betc6fewu7i2+4zbme
	+G4=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xbZ2H-000000001sq-4Bpf;
	Thu, 10 Dec 2026 07:57:54 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@blue4.greenie.muc.de>)
 id 1xbZ22-000000001sb-1YJE for openvpn-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 07:57:38 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=KfPAbl3EIdeOiiEX78Acu/1oUM8Q4TlUXxeMSvVdfiM=; b=cnfyIP4km5cXSYdoX8eTsYucW7
 2rJrJecs1EZV0JeeBe06Nmskqf/QHKJ+IXMhwKSIwKxWzTkHpsF9lJcYNqR1nNnPwXRd53iEMejap
 zZsGEZ9euKhzz2t/Lyy/KLDNJpPVpY239aVZift+8Z9tq3ObnsyG5xQHYwGyHl+jPM1A=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=KfPAbl3EIdeOiiEX78Acu/1oUM8Q4TlUXxeMSvVdfiM=; b=K70MYKktiN4MNFFyrGZreqZieF
 0DaPF5IY7FXj+Oc+9J7PZzbFbdJz6zmS0uAirDITQIlYMSxAz6NeSdTikUVXVaM70S5gKJQs68bHz
 A3A/lJkcZ+xkLxp62wgT9APBSD7WY86W6bWf3cLzt/nG7M8eTCnGXK80GZl0b4/td6Jk=;
Received: from [193.149.48.129] (helo=blue.greenie.muc.de)
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xbZ20-000000003mF-2s4f for openvpn-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 07:57:38 +0000
Received: from blue.greenie.muc.de (localhost [127.0.0.1])
 by blue.greenie.muc.de (8.18.1/8.18.1) with ESMTP id 6BA7vT5e021571
 for <openvpn-devel@lists.sourceforge.net>; Thu, 10 Dec 2026 08:57:29 +0100
Received: (from gert@localhost)
 by blue.greenie.muc.de (8.18.2/8.18.1/Submit) id 6BA7vTEG021570
 for openvpn-devel@lists.sourceforge.net; Thu, 10 Dec 2026 08:57:29 +0100
From: Gert Doering <gert@greenie.muc.de>
To: openvpn-devel@lists.sourceforge.net
Date: Thu, 10 Dec 2026 08:57:23 +0100
Message-ID: <20261210075729.21556-1-gert@greenie.muc.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <gerrit.1796232760000.I00032bd06b32bbc18bce092e2ebd1ec0c5c7b907@gerrit.openvpn.net>
References: <gerrit.1796232760000.I00032bd06b32bbc18bce092e2ebd1ec0c5c7b907@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 1.3 (+)
X-Headers-End: 1xbZ20-000000003mF-2s4f
Subject: [Openvpn-devel] [PATCH v4] probe: Move the probe TLV rules out of
 the generic TLV layer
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

From: Lev Stipakov <lev@openvpn.net>

ctrl_msg_find_tlv() walked a payload for one TLV type and rejected the
message on a second TLV of that type or on any TLV it did not understand
that was not marked optional. Both rules belong to the probe messages,
not to the TLV framing: the specification allows several TLVs of a type
unless that type forbids it, and the probe request and probe reply are
the ones that forbid it. A later message whose TLVs may repeat could not
have used the helper.

Move the walk into probe.c as probe_tlv_find(), where the rules it
applies are the rules of the messages it parses, and drop the generic
helper. ctrl_msg_tlv_next() remains the TLV layer's way of walking a
payload, which is what a message carrying several TLVs it knows about
will want.

No behaviour change: the tests that covered the rules now reach them
through probe_request_find(), and the ones that only needed a TLV value
decoded take it from ctrl_msg_tlv_next().

Change-Id: I00032bd06b32bbc18bce092e2ebd1ec0c5c7b907
Signed-off-by: Lev Stipakov <lev@openvpn.net>
Acked-by: Razvan Cojocaru <razvanc@mailbox.org>
Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2395
---

This change was reviewed on Gerrit and approved by at least one
developer. I request to merge it to master.

Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2395
This mail reflects revision 4 of this Change.

Acked-by according to Gerrit (reflected above):
Razvan Cojocaru <razvanc@mailbox.org>

        
diff --git a/src/openvpn/control_msg.c b/src/openvpn/control_msg.c
index a77413f..e14355c 100644
--- a/src/openvpn/control_msg.c
+++ b/src/openvpn/control_msg.c
@@ -91,32 +91,3 @@
     buf_set_read(value, v, hdr->value_len);
     return true;
 }
-
-bool
-ctrl_msg_find_tlv(struct buffer *payload, uint16_t wanted_type, struct buffer *value)
-{
-    bool found = false;
-    while (BLEN(payload) > 0)
-    {
-        struct ctrl_msg_tlv_header hdr;
-        struct buffer v;
-        if (!ctrl_msg_tlv_next(payload, &hdr, &v))
-        {
-            return false;
-        }
-        if (hdr.type == wanted_type)
-        {
-            if (found)
-            {
-                return false; /* the TLV may occur only once */
-            }
-            *value = v;
-            found = true;
-        }
-        else if (!hdr.optional)
-        {
-            return false; /* a mandatory TLV we do not understand, wherever it sits */
-        }
-    }
-    return found;
-}
diff --git a/src/openvpn/control_msg.h b/src/openvpn/control_msg.h
index bf3525f..307d1f0 100644
--- a/src/openvpn/control_msg.h
+++ b/src/openvpn/control_msg.h
@@ -107,32 +107,4 @@
  */
 bool ctrl_msg_tlv_next(struct buffer *buf, struct ctrl_msg_tlv_header *hdr, struct buffer *value);
 
-/**
- * Scan payload for the TLV of type wanted_type, skipping any other TLV type
- * that is marked optional.
- *
- * This is for messages that carry exactly one mandatory TLV, which is what the
- * probe messages are. Any other TLV that is not marked optional invalidates
- * the message wherever it appears, as does a second TLV of wanted_type, so the
- * whole sequence is walked even once the wanted TLV has been found. A message
- * carrying several mandatory TLVs walks them with ctrl_msg_tlv_next() instead.
- *
- * The optional flag is consulted only for the types the caller did not ask
- * for: it says whether a TLV may be ignored when its type is not understood,
- * so it carries nothing for wanted_type, which is matched on the type alone.
- *
- * On success value covers exactly the found TLV's value bytes; as in
- * ctrl_msg_tlv_next(), a header claiming more bytes than payload holds is
- * rejected rather than reported as found. payload is consumed as it is read.
- *
- * @param payload      buffer positioned at a TLV header
- * @param wanted_type  the TLV type to look for
- * @param value        set to a buffer covering the found TLV's value; it points
- *                     into payload and owns no storage
- * @return true if the TLV was found, false if it is absent or present more
- *         than once, if a TLV header or value is malformed or truncated, or if
- *         a TLV we do not understand is not marked optional.
- */
-bool ctrl_msg_find_tlv(struct buffer *payload, uint16_t wanted_type, struct buffer *value);
-
 #endif /* ifndef CONTROL_MSG_H */
diff --git a/src/openvpn/probe.c b/src/openvpn/probe.c
index d7211be..f63b142 100644
--- a/src/openvpn/probe.c
+++ b/src/openvpn/probe.c
@@ -93,11 +93,55 @@
     return true;
 }
 
+/* Walk the TLVs of a received message and return the value of the one of
+ * wanted_type. Both probe TLVs may appear only once in a CONTROL_V2 message --
+ * the specification says so for the request to rule out amplification, and for
+ * the reply because it answers a single request -- so a second one rejects the
+ * message, as does any TLV we do not understand that is not marked optional,
+ * wherever it sits. Hence the whole sequence is walked even once the wanted
+ * TLV has been found.
+ *
+ * These are rules of the probe messages, not of the TLV framing: the
+ * specification allows repeats of a type unless that type forbids them, so a
+ * message whose TLVs do not is parsed with ctrl_msg_tlv_next() directly.
+ */
+static bool
+probe_tlv_find(struct buffer *payload, uint16_t wanted_type, struct buffer *value)
+{
+    bool found = false;
+    while (BLEN(payload) > 0)
+    {
+        struct ctrl_msg_tlv_header hdr;
+        struct buffer v;
+        if (!ctrl_msg_tlv_next(payload, &hdr, &v))
+        {
+            return false;
+        }
+        if (hdr.type == wanted_type)
+        {
+            if (found)
+            {
+                return false;
+            }
+            *value = v;
+            found = true;
+        }
+        else if (!hdr.optional)
+        {
+            /* The optional flag is only consulted here, for a type we did not
+             * ask for: it says whether a TLV may be ignored when its type is
+             * not understood, so it carries nothing for wanted_type. */
+            return false;
+        }
+    }
+    return found;
+}
+
 bool
 probe_request_find(struct buffer *payload, struct probe_request *req)
 {
     struct buffer value;
-    return ctrl_msg_find_tlv(payload, TLV_TYPE_PROBE_REQUEST, &value)
+    return probe_tlv_find(payload, TLV_TYPE_PROBE_REQUEST, &value)
            && probe_request_read(&value, req);
 }
 
@@ -105,7 +149,7 @@
 probe_reply_find(struct buffer *payload, struct probe_reply *reply)
 {
     struct buffer value;
-    return ctrl_msg_find_tlv(payload, TLV_TYPE_PROBE_REPLY, &value)
+    return probe_tlv_find(payload, TLV_TYPE_PROBE_REPLY, &value)
            && probe_reply_read(&value, reply);
 }
 
diff --git a/src/openvpn/probe.h b/src/openvpn/probe.h
index 8069c67..a97c37f 100644
--- a/src/openvpn/probe.h
+++ b/src/openvpn/probe.h
@@ -107,7 +107,7 @@
 /**
  * Read a probe request TLV value from buf.
  *
- * buf must cover exactly the TLV's value, as ctrl_msg_find_tlv() returns it.
+ * buf must cover exactly the TLV's value, as ctrl_msg_tlv_next() returns it.
  * Bytes beyond the fields understood here are ignored, so a longer value from
  * a future version still parses. Flag bits that are not known are kept in
  * flags rather than rejected, for the same reason.
@@ -143,8 +143,8 @@
  * message and parse it.
  *
  * A TLV of another type is skipped if it is marked optional and rejects the
- * whole message if it is not, as ctrl_msg_find_tlv() defines. payload is
- * consumed as it is read.
+ * whole message if it is not, and a second probe request rejects it too.
+ * payload is consumed as it is read.
  *
  * @param payload  the message payload, positioned at the first TLV
  * @param req      filled with the probe request on success
diff --git a/tests/unit_tests/openvpn/test_pkt.c b/tests/unit_tests/openvpn/test_pkt.c
index dc5589f..91c4d51 100644
--- a/tests/unit_tests/openvpn/test_pkt.c
+++ b/tests/unit_tests/openvpn/test_pkt.c
@@ -968,12 +968,11 @@
         cmocka_unit_test(test_probe_request_too_short),
         cmocka_unit_test(test_probe_reply_too_short),
         cmocka_unit_test(test_probe_reply_flags_contradict),
-        cmocka_unit_test(test_find_tlv_value_truncated),
-        cmocka_unit_test(test_find_tlv_trailing_bytes),
-        cmocka_unit_test(test_find_tlv_skips_optional_after_wanted),
-        cmocka_unit_test(test_find_tlv_rejects_unknown_mandatory),
-        cmocka_unit_test(test_find_tlv_rejects_duplicate),
-        cmocka_unit_test(test_find_tlv_empty_payload),
+        cmocka_unit_test(test_probe_find_value_truncated),
+        cmocka_unit_test(test_probe_find_trailing_bytes),
+        cmocka_unit_test(test_probe_find_skips_optional_after_wanted),
+        cmocka_unit_test(test_probe_find_rejects_duplicate),
+        cmocka_unit_test(test_probe_find_empty_payload),
         cmocka_unit_test(test_probe_request_find),
         cmocka_unit_test(test_probe_request_find_skips_unknown),
         cmocka_unit_test(test_probe_request_find_rejects_unknown_mandatory),
diff --git a/tests/unit_tests/openvpn/test_probe.c b/tests/unit_tests/openvpn/test_probe.c
index 335f8d6..a1b5305 100644
--- a/tests/unit_tests/openvpn/test_probe.c
+++ b/tests/unit_tests/openvpn/test_probe.c
@@ -59,7 +59,7 @@
     assert_int_equal(hdr.value_len, PROBE_REQUEST_LEN);
 
     struct buffer value;
-    assert_true(ctrl_msg_find_tlv(&buf, TLV_TYPE_PROBE_REQUEST, &value));
+    assert_true(ctrl_msg_tlv_next(&buf, &hdr, &value));
     assert_int_equal(BLEN(&value), PROBE_REQUEST_LEN);
 
     struct probe_request out = { 0 };
@@ -129,7 +129,7 @@
     assert_int_equal(hdr.value_len, PROBE_REPLY_LEN);
 
     struct buffer value;
-    assert_true(ctrl_msg_find_tlv(&buf, TLV_TYPE_PROBE_REPLY, &value));
+    assert_true(ctrl_msg_tlv_next(&buf, &hdr, &value));
 
     struct probe_reply out = { 0 };
     assert_true(probe_reply_read(&value, &out));
@@ -198,8 +198,9 @@
     assert_true(buf_write_u32(&buf, 0x80000000));    /* flags, unknown bit set */
     assert_true(buf_write_u32(&buf, 0x11223344));    /* unknown trailing field */
 
+    struct ctrl_msg_tlv_header hdr;
     struct buffer value;
-    assert_true(ctrl_msg_find_tlv(&buf, TLV_TYPE_PROBE_REQUEST, &value));
+    assert_true(ctrl_msg_tlv_next(&buf, &hdr, &value));
     assert_int_equal(BLEN(&value), extended_len);
 
     struct probe_request out = { 0 };
@@ -277,8 +278,9 @@
         const struct probe_reply in = { .request_id = 1, .flags = flags };
         assert_true(probe_reply_write(&buf, &in));
 
+        struct ctrl_msg_tlv_header hdr;
         struct buffer value;
-        assert_true(ctrl_msg_find_tlv(&buf, TLV_TYPE_PROBE_REPLY, &value));
+        assert_true(ctrl_msg_tlv_next(&buf, &hdr, &value));
 
         struct probe_reply out = { 0 };
         assert_int_equal(probe_reply_read(&value, &out), expect_ok);
@@ -291,23 +293,23 @@
  * rejected by the scan rather than reported as found -- for the TLV being
  * looked for as much as for one that would merely be skipped. */
 void
-test_find_tlv_value_truncated(void **state)
+test_probe_find_value_truncated(void **state)
 {
     struct gc_arena gc = gc_new();
-    struct buffer value;
+    struct probe_request out = { 0 };
 
     /* the wanted TLV declares 20 value bytes, only 8 are present */
     struct buffer buf = alloc_buf_gc(128, &gc);
     assert_true(ctrl_msg_tlv_write_header(&buf, TLV_TYPE_PROBE_REQUEST, false, PROBE_REQUEST_LEN));
     assert_true(buf_write_u64(&buf, 0xdeadbeefULL));
-    assert_false(ctrl_msg_find_tlv(&buf, TLV_TYPE_PROBE_REQUEST, &value));
+    assert_false(probe_request_find(&buf, &out));
 
     /* same defect on a TLV that would be skipped: the scan must not walk past
      * the end of the payload looking for the next header */
     struct buffer buf2 = alloc_buf_gc(128, &gc);
     assert_true(ctrl_msg_tlv_write_header(&buf2, 0x7ff, false, 64));
     assert_true(buf_write_u32(&buf2, 0));
-    assert_false(ctrl_msg_find_tlv(&buf2, TLV_TYPE_PROBE_REQUEST, &value));
+    assert_false(probe_request_find(&buf2, &out));
 
     gc_free(&gc);
 }
@@ -315,10 +317,10 @@
 /* Bytes left over after the last TLV that are too few for a header make the
  * message malformed, even when the wanted TLV was already found. */
 void
-test_find_tlv_trailing_bytes(void **state)
+test_probe_find_trailing_bytes(void **state)
 {
     struct gc_arena gc = gc_new();
-    struct buffer value;
+    struct probe_request out = { 0 };
 
     /* 1 to 3 bytes: less than a 4-byte TLV header */
     for (int trailing = 1; trailing < CTRL_MSG_TLV_HEADER_LEN; trailing++)
@@ -330,7 +332,7 @@
         {
             assert_true(buf_write_u8(&buf, 0));
         }
-        assert_false(ctrl_msg_find_tlv(&buf, TLV_TYPE_PROBE_REQUEST, &value));
+        assert_false(probe_request_find(&buf, &out));
     }
 
     gc_free(&gc);
@@ -339,65 +341,36 @@
 /* An unknown TLV marked optional after the wanted one is skipped, and the
  * wanted value is still the one returned. */
 void
-test_find_tlv_skips_optional_after_wanted(void **state)
+test_probe_find_skips_optional_after_wanted(void **state)
 {
     struct gc_arena gc = gc_new();
     struct buffer buf = alloc_buf_gc(128, &gc);
-    struct buffer value;
 
     const struct probe_request in = { .request_id = 1, .timestamp = 7 };
     assert_true(probe_request_write(&buf, &in));
     assert_true(ctrl_msg_tlv_write_header(&buf, 0x7ff, true, 4));
     assert_true(buf_write_u32(&buf, 0));
 
-    assert_true(ctrl_msg_find_tlv(&buf, TLV_TYPE_PROBE_REQUEST, &value));
-    assert_int_equal(BLEN(&value), PROBE_REQUEST_LEN);
     struct probe_request out = { 0 };
-    assert_true(probe_request_read(&value, &out));
+    assert_true(probe_request_find(&buf, &out));
     assert_true(out.timestamp == 7);
 
     gc_free(&gc);
 }
 
-/* A TLV we do not know that is not marked optional carries something its
- * sender requires us to act on, so the scan rejects the message whether that
- * TLV comes before or after the wanted one. */
-void
-test_find_tlv_rejects_unknown_mandatory(void **state)
-{
-    struct gc_arena gc = gc_new();
-    struct buffer value;
-    const struct probe_request in = { .request_id = 1, .timestamp = 7 };
-
-    struct buffer before = alloc_buf_gc(128, &gc);
-    assert_true(ctrl_msg_tlv_write_header(&before, 0x7ff, false, 4));
-    assert_true(buf_write_u32(&before, 0xcafef00d));
-    assert_true(probe_request_write(&before, &in));
-
-    struct buffer after = alloc_buf_gc(128, &gc);
-    assert_true(probe_request_write(&after, &in));
-    assert_true(ctrl_msg_tlv_write_header(&after, 0x7ff, false, 4));
-    assert_true(buf_write_u32(&after, 0xcafef00d));
-
-    assert_false(ctrl_msg_find_tlv(&before, TLV_TYPE_PROBE_REQUEST, &value));
-    assert_false(ctrl_msg_find_tlv(&after, TLV_TYPE_PROBE_REQUEST, &value));
-
-    gc_free(&gc);
-}
-
 /* The wanted TLV may occur only once: a second one rejects the message. Repeats
  * of an unknown TLV marked optional are skipped like any other. */
 void
-test_find_tlv_rejects_duplicate(void **state)
+test_probe_find_rejects_duplicate(void **state)
 {
     struct gc_arena gc = gc_new();
-    struct buffer value;
+    struct probe_request out = { 0 };
     const struct probe_request in = { .request_id = 1 };
 
     struct buffer buf = alloc_buf_gc(128, &gc);
     assert_true(probe_request_write(&buf, &in));
     assert_true(probe_request_write(&buf, &in));
-    assert_false(ctrl_msg_find_tlv(&buf, TLV_TYPE_PROBE_REQUEST, &value));
+    assert_false(probe_request_find(&buf, &out));
 
     buf = alloc_buf_gc(128, &gc);
     for (int i = 0; i < 2; i++)
@@ -406,20 +379,20 @@
         assert_true(buf_write_u32(&buf, 0));
     }
     assert_true(probe_request_write(&buf, &in));
-    assert_true(ctrl_msg_find_tlv(&buf, TLV_TYPE_PROBE_REQUEST, &value));
+    assert_true(probe_request_find(&buf, &out));
 
     gc_free(&gc);
 }
 
 /* An empty payload holds no TLV. */
 void
-test_find_tlv_empty_payload(void **state)
+test_probe_find_empty_payload(void **state)
 {
     struct gc_arena gc = gc_new();
     struct buffer buf = alloc_buf_gc(16, &gc);
-    struct buffer value;
+    struct probe_request out = { 0 };
 
-    assert_false(ctrl_msg_find_tlv(&buf, TLV_TYPE_PROBE_REQUEST, &value));
+    assert_false(probe_request_find(&buf, &out));
 
     gc_free(&gc);
 }
diff --git a/tests/unit_tests/openvpn/test_probe.h b/tests/unit_tests/openvpn/test_probe.h
index ee61754..6aa0672 100644
--- a/tests/unit_tests/openvpn/test_probe.h
+++ b/tests/unit_tests/openvpn/test_probe.h
@@ -39,17 +39,16 @@
 
 void test_probe_reply_flags_contradict(void **state);
 
-void test_find_tlv_value_truncated(void **state);
+void test_probe_find_value_truncated(void **state);
 
-void test_find_tlv_trailing_bytes(void **state);
+void test_probe_find_trailing_bytes(void **state);
 
-void test_find_tlv_skips_optional_after_wanted(void **state);
+void test_probe_find_skips_optional_after_wanted(void **state);
 
-void test_find_tlv_rejects_unknown_mandatory(void **state);
 
-void test_find_tlv_rejects_duplicate(void **state);
+void test_probe_find_rejects_duplicate(void **state);
 
-void test_find_tlv_empty_payload(void **state);
+void test_probe_find_empty_payload(void **state);
 
 void test_probe_request_find(void **state);
 


_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
