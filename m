Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EA3C606A31D
	for <openvpn-devel@archiver.kernel.org>; Tue,  8 Dec 2026 10:42:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=kyt7EReW;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=e9psRB8Z;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=CTW2BSpk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ZSdv4S+UqbodN48WryOGM2ThCwUapekJtmLeshIoOQc=; b=kyt7EReW5j9/f7
	QdKbGCph+iyve/vEo1jdQ+rLgbX6JbVkLGI5WWLRpMdr511szm2j9rGHPiKKzloN3W21/ZHqfWhV4
	dF8DVDYi1v0PiXHL+l1s5KG+rjCfJ9xJvHGXQx0pyI9VnqRdiKYA3M06D/dSofzgo/ikZZVjY5OfJ
	x/k=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xaset-000000002Hd-3x0F;
	Tue, 08 Dec 2026 10:42:55 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@blue4.greenie.muc.de>)
 id 1xases-000000002HX-2rw3 for openvpn-devel@lists.sourceforge.net;
 Tue, 08 Dec 2026 10:42:54 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=4HORZT+Qc+oXMGP2UaDGDfIepU6JnoOhX6RDSXhZlaY=; b=e9psRB8ZnbeyGCWHfJUO/PpyG2
 6BBEo57bOSQuQaT+cWsX+fetOUx+pVuT7zjD9svH55gZcGfXn/cE+RcgKgJfXczyIhskJ7V47nTi7
 Ms3lcRhHYc5XMbWnNN+hTinBipu2Nx4YrL5Djp/mp/vzdb54L8/s1mTZ4yE5LO1AdlXY=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=4HORZT+Qc+oXMGP2UaDGDfIepU6JnoOhX6RDSXhZlaY=; b=CTW2BSpkgL+PJvZP+MeGb0yKV1
 xNUqMt0hniS1d9P9Cck4sPgRqS1aAuNfPdgBMkIbg/oHk5zEiYboR3Hp9kL/YYwqtJSV34NTAyd2C
 VctXc4JgVEEpO1V3p6Op3aYHufMXswGBmeVeJ2HqVVye4r8UwEeJJ4x/82le7g3Siwcc=;
Received: from [193.149.48.129] (helo=blue.greenie.muc.de)
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xasep-000000008LS-2VWq for openvpn-devel@lists.sourceforge.net;
 Tue, 08 Dec 2026 10:42:54 +0000
Received: from blue.greenie.muc.de (localhost [127.0.0.1])
 by blue.greenie.muc.de (8.18.1/8.18.1) with ESMTP id 6B8Agib5005591
 for <openvpn-devel@lists.sourceforge.net>; Tue, 8 Dec 2026 11:42:44 +0100
Received: (from gert@localhost)
 by blue.greenie.muc.de (8.18.2/8.18.1/Submit) id 6B8AgiA5005590
 for openvpn-devel@lists.sourceforge.net; Tue, 8 Dec 2026 11:42:44 +0100
From: Gert Doering <gert@greenie.muc.de>
To: openvpn-devel@lists.sourceforge.net
Date: Tue,  8 Dec 2026 11:42:39 +0100
Message-ID: <20261208104244.5576-1-gert@greenie.muc.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <gerrit.1782719911000.If04ce09d4c353f5384c0c48f48f63e05869a373f@gerrit.openvpn.net>
References: <gerrit.1782719911000.If04ce09d4c353f5384c0c48f48f63e05869a373f@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 1.3 (+)
X-Headers-End: 1xasep-000000008LS-2VWq
Subject: [Openvpn-devel] [PATCH v26] probe: Add client probe reply parser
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Lev Stipakov <lev@openvpn.net>

Add probe_reply_find(), the client-side counterpart of
probe_request_find(): it scans a received P_CONTROL_V2 message for the
probe reply TLV, skipping other and future TLV types that are marked
optional. The reply's request_id names the probe it answers, with which
the client matches the reply to its probe.

Exercised by unit tests; the client probe path calls it in a follow-up.

Change-Id: If04ce09d4c353f5384c0c48f48f63e05869a373f
Signed-off-by: Lev Stipakov <lev@openvpn.net>
Acked-by: Razvan Cojocaru <razvanc@mailbox.org>
Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/1745
---

This change was reviewed on Gerrit and approved by at least one
developer. I request to merge it to master.

Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/1745
This mail reflects revision 26 of this Change.

Acked-by according to Gerrit (reflected above):
Razvan Cojocaru <razvanc@mailbox.org>

        
diff --git a/src/openvpn/probe.c b/src/openvpn/probe.c
index b59c654..27de23a 100644
--- a/src/openvpn/probe.c
+++ b/src/openvpn/probe.c
@@ -102,6 +102,14 @@
 }
 
 bool
+probe_reply_find(struct buffer *payload, struct probe_reply *reply)
+{
+    struct buffer value;
+    return ctrl_msg_find_tlv(payload, TLV_TYPE_PROBE_REPLY, &value)
+           && probe_reply_read(&value, reply);
+}
+
+bool
 probe_timestamp_in_window(uint64_t probe_ts, uint64_t now, uint64_t window_secs)
 {
     /* both clocks are unsigned and either may be ahead, so subtract the
diff --git a/src/openvpn/probe.h b/src/openvpn/probe.h
index 0918d4c..901ebd9 100644
--- a/src/openvpn/probe.h
+++ b/src/openvpn/probe.h
@@ -153,6 +153,20 @@
 bool probe_request_find(struct buffer *payload, struct probe_request *req);
 
 /**
+ * Find the probe reply TLV in the payload of a received P_CONTROL_V2 message
+ * and parse it; the client-side counterpart of probe_request_find(), with the
+ * same handling of the other TLV types.
+ *
+ * The request_id of the reply names the probe it answers, which is how the
+ * client tells apart the replies to the probes it has outstanding.
+ *
+ * @param payload  the message payload, positioned at the first TLV
+ * @param reply    filled with the probe reply on success
+ * @return true if the payload holds exactly one well-formed probe reply
+ */
+bool probe_reply_find(struct buffer *payload, struct probe_reply *reply);
+
+/**
  * Is the timestamp of a probe request close enough to our own clock?
  *
  * This is how a server bounds the age of the requests it answers, and with it
diff --git a/tests/unit_tests/openvpn/test_pkt.c b/tests/unit_tests/openvpn/test_pkt.c
index 8496993..cfb3a3b 100644
--- a/tests/unit_tests/openvpn/test_pkt.c
+++ b/tests/unit_tests/openvpn/test_pkt.c
@@ -982,7 +982,12 @@
         cmocka_unit_test(test_probe_timestamp_in_window),
         cmocka_unit_test(test_probe_request_check_valid),
         cmocka_unit_test(test_probe_request_check_stale),
-        cmocka_unit_test(test_probe_request_check_no_request)
+        cmocka_unit_test(test_probe_request_check_no_request),
+        cmocka_unit_test(test_probe_reply_find),
+        cmocka_unit_test(test_probe_reply_find_skips_unknown),
+        cmocka_unit_test(test_probe_reply_find_rejects_unknown_mandatory),
+        cmocka_unit_test(test_probe_reply_find_missing),
+        cmocka_unit_test(test_probe_reply_find_request_tlv)
     };
 
     return cmocka_run_group_tests_name("pkt tests", tests, NULL, NULL);
diff --git a/tests/unit_tests/openvpn/test_probe.c b/tests/unit_tests/openvpn/test_probe.c
index 1c6d2c1..d1272117 100644
--- a/tests/unit_tests/openvpn/test_probe.c
+++ b/tests/unit_tests/openvpn/test_probe.c
@@ -599,3 +599,112 @@
 
     gc_free(&gc);
 }
+
+/* A payload of just a probe reply is found by the client scan, with all
+ * fields surviving. */
+void
+test_probe_reply_find(void **state)
+{
+    struct gc_arena gc = gc_new();
+    struct buffer buf = alloc_buf_gc(128, &gc);
+
+    const struct probe_reply in = {
+        .request_id = 0xdeadbeefcafef00dULL,
+        .priority = 5,
+        .weight = 50,
+        .max_latency_diff = 25,
+        .connect_lifetime = 120,
+        .flags = PROBE_REPLY_FLAG_RESEND_WKC,
+    };
+    assert_true(probe_reply_write(&buf, &in));
+
+    struct probe_reply out = { 0 };
+    assert_true(probe_reply_find(&buf, &out));
+    assert_true(out.request_id == in.request_id);
+    assert_int_equal(out.priority, in.priority);
+    assert_int_equal(out.weight, in.weight);
+    assert_int_equal(out.max_latency_diff, in.max_latency_diff);
+    assert_int_equal(out.connect_lifetime, in.connect_lifetime);
+    assert_int_equal(out.flags, in.flags);
+
+    gc_free(&gc);
+}
+
+/* A TLV of another type that is marked optional is skipped, so the reply is
+ * still found behind one. */
+void
+test_probe_reply_find_skips_unknown(void **state)
+{
+    struct gc_arena gc = gc_new();
+    struct buffer buf = alloc_buf_gc(128, &gc);
+
+    assert_true(ctrl_msg_tlv_write_header(&buf, 0x7ff, true, 4));
+    assert_true(buf_write_u32(&buf, 0xabad1dea));
+    const struct probe_reply in = { .priority = 7 };
+    assert_true(probe_reply_write(&buf, &in));
+
+    struct probe_reply out = { 0 };
+    assert_true(probe_reply_find(&buf, &out));
+    assert_int_equal(out.priority, 7);
+
+    gc_free(&gc);
+}
+
+/* As on the request side, a TLV we do not know that is not marked optional
+ * rejects the message whether it comes before or after the reply. */
+void
+test_probe_reply_find_rejects_unknown_mandatory(void **state)
+{
+    struct gc_arena gc = gc_new();
+    const struct probe_reply in = { .priority = 7 };
+
+    struct buffer before = alloc_buf_gc(128, &gc);
+    assert_true(ctrl_msg_tlv_write_header(&before, 0x7ff, false, 4));
+    assert_true(buf_write_u32(&before, 0xabad1dea));
+    assert_true(probe_reply_write(&before, &in));
+
+    struct buffer after = alloc_buf_gc(128, &gc);
+    assert_true(probe_reply_write(&after, &in));
+    assert_true(ctrl_msg_tlv_write_header(&after, 0x7ff, false, 4));
+    assert_true(buf_write_u32(&after, 0xabad1dea));
+
+    struct probe_reply out = { 0 };
+    assert_false(probe_reply_find(&before, &out));
+    assert_false(probe_reply_find(&after, &out));
+
+    gc_free(&gc);
+}
+
+/* A payload that holds no probe reply at all. */
+void
+test_probe_reply_find_missing(void **state)
+{
+    struct gc_arena gc = gc_new();
+    struct buffer buf = alloc_buf_gc(128, &gc);
+
+    assert_true(ctrl_msg_tlv_write_header(&buf, 0x7ff, true, 4));
+    assert_true(buf_write_u32(&buf, 0));
+
+    struct probe_reply out = { 0 };
+    assert_false(probe_reply_find(&buf, &out));
+
+    gc_free(&gc);
+}
+
+/* A probe request is not a probe reply: a client handed one must not take it
+ * for an answer. The request TLV is mandatory, so it rejects the message
+ * rather than being skipped. */
+void
+test_probe_reply_find_request_tlv(void **state)
+{
+    struct gc_arena gc = gc_new();
+    struct buffer buf = alloc_buf_gc(128, &gc);
+
+    const struct probe_request in = { .request_id = 42 };
+    assert_true(probe_request_write(&buf, &in));
+
+    struct probe_reply out = { 0 };
+    assert_false(probe_reply_find(&buf, &out));
+
+    gc_free(&gc);
+}
diff --git a/tests/unit_tests/openvpn/test_probe.h b/tests/unit_tests/openvpn/test_probe.h
index 941bf99..52864cc 100644
--- a/tests/unit_tests/openvpn/test_probe.h
+++ b/tests/unit_tests/openvpn/test_probe.h
@@ -69,4 +69,14 @@
 
 void test_probe_request_check_no_request(void **state);
 
+void test_probe_reply_find(void **state);
+
+void test_probe_reply_find_skips_unknown(void **state);
+
+void test_probe_reply_find_rejects_unknown_mandatory(void **state);
+
+void test_probe_reply_find_missing(void **state);
+
+void test_probe_reply_find_request_tlv(void **state);
+
 #endif


_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
