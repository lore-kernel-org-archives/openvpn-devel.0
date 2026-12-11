Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D37B7606A696
	for <openvpn-devel@archiver.kernel.org>; Fri, 11 Dec 2026 15:27:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Z77W7pUZ;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=diP58n/y;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Uy9TabdO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=RK13NqCt0JFi+AiljvbUqmhV9TH8XFD5bPuetoeS/qI=; b=Z77W7pUZe9tlM/
	6er2SUFE13/hGOhtuV9VkLFIcqm9WyobpAdM9tl8Ii9qhweEQNoPdPV2cvsZ/PMl1FJ2g9lts/fZ0
	T81ply5utIYtSRFvMix3lEepHsvva4f2U4KrstUIIG9wewnHzECgyMk1XfvZxsY0Y8FBSeEm5Rldt
	2JE=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xc2Ww-000000001En-1dBy;
	Fri, 11 Dec 2026 15:27:30 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@blue4.greenie.muc.de>)
 id 1xc2Wu-000000001EY-1UkG for openvpn-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 15:27:28 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=hHBAXpIq8XCvNSKlIiSpX7L70Nviwrj3sfss8skwl+U=; b=diP58n/yJuscn/HAoVnSqVAYXX
 fkJWDft/vL7taKzZjhw/4wKz1Ae3mW9GTchFF8yNaGs1BviOr+WPbrqCPYa28A/siVUmaYlyKT1Qo
 MaQUoEx07/XGeswUhXqT3f8rVq82Z3k+T5a8hpL7FjALEi805phEcuZSHLc2uO+aBtKs=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=hHBAXpIq8XCvNSKlIiSpX7L70Nviwrj3sfss8skwl+U=; b=Uy9TabdOg6uKP9PK1c87iqnXsl
 abPbQG0ZNMRbov9A+6XUDuUxbjywboMJTqQD2+YsPQHiUAUnlUP2BTwuQE2ffcBXpAJHIgWbN+GCv
 PA5f5blNY3aL1gg3w7pE0Jol/9kaJvx9xJbYOC8nlkTJdzgWemqIhhyErI3RIXbF7znQ=;
Received: from [193.149.48.129] (helo=blue.greenie.muc.de)
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xc2Ws-000000003BS-2AOL for openvpn-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 15:27:28 +0000
Received: from blue.greenie.muc.de (localhost [127.0.0.1])
 by blue.greenie.muc.de (8.18.1/8.18.1) with ESMTP id 6BBFRKFj020658
 for <openvpn-devel@lists.sourceforge.net>; Fri, 11 Dec 2026 16:27:20 +0100
Received: (from gert@localhost)
 by blue.greenie.muc.de (8.18.2/8.18.1/Submit) id 6BBFRKHd020657
 for openvpn-devel@lists.sourceforge.net; Fri, 11 Dec 2026 16:27:20 +0100
From: Gert Doering <gert@greenie.muc.de>
To: openvpn-devel@lists.sourceforge.net
Date: Fri, 11 Dec 2026 16:27:13 +0100
Message-ID: <20261211152719.20642-1-gert@greenie.muc.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <gerrit.1782719911000.I55da68cc341bcfc707fd34ca2f84ff9b6a55501f@gerrit.openvpn.net>
References: <gerrit.1782719911000.I55da68cc341bcfc707fd34ca2f84ff9b6a55501f@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 1.3 (+)
X-Headers-End: 1xc2Ws-000000003BS-2AOL
Subject: [Openvpn-devel] [PATCH v31] probe: Add probe-result ranking for
 server selection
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

Add probe_rank_results(), which orders probe results best-first, following
the selection algorithm in the "probe request and probe reply" section of
the OpenVPN wire protocol spec: responders before non-responders,
responders grouped by priority (lowest value first), and within a priority
group the candidates -- those whose RTT is within the margin of the
fastest -- ahead of the rest, in weighted-random order so load is
distributed by weight, weight-0 candidates last. Non-candidates follow by
RTT.

The margin is the client's own setting when it configured one, else the
max_latency_diff the fastest target advertised; when several tie for the
fastest, the smallest of their values applies, so the result does not
depend on the configured order.

The candidates are a prefix of the RTT-sorted run, so the split needs a
count rather than a partition, and the ranking allocates nothing.

The RNG is a parameter rather than a direct get_random() call, so this
module stays free of the crypto layer and the weighted ordering is
deterministically testable.

Exercised by unit tests; the client probe path calls it in a follow-up.

Change-Id: I55da68cc341bcfc707fd34ca2f84ff9b6a55501f
Signed-off-by: Lev Stipakov <lev@openvpn.net>
Acked-by: Steffan Karger <steffan@karger.me>
Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/1746
---

This change was reviewed on Gerrit and approved by at least one
developer. I request to merge it to master.

Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/1746
This mail reflects revision 31 of this Change.

Acked-by according to Gerrit (reflected above):
Steffan Karger <steffan@karger.me>

        
diff --git a/src/openvpn/probe.c b/src/openvpn/probe.c
index 27de23a..3d718b0 100644
--- a/src/openvpn/probe.c
+++ b/src/openvpn/probe.c
@@ -28,6 +28,7 @@
 
 #include "probe.h"
 #include "control_msg.h"
+#include "integer.h"
 
 bool
 probe_request_write(struct buffer *buf, const struct probe_request *r)
@@ -128,3 +129,146 @@
     }
     return probe_timestamp_in_window(req->timestamp, now, window_secs) ? PROBE_OK : PROBE_STALE;
 }
+
+/* Base ordering: responders before non-responders, then by priority (lower
+ * first), then by RTT (lower first), then by original index for determinism.
+ * This groups responders into priority runs pre-sorted by RTT, which the
+ * candidate-band step below relies on (run[0] is the fastest in its group). */
+static int
+probe_result_compare(const void *a, const void *b)
+{
+    const struct probe_result *ra = a;
+    const struct probe_result *rb = b;
+
+    if (ra->responded && rb->responded)
+    {
+        /* both answered: lowest priority first, then lowest RTT */
+        if (ra->reply.priority != rb->reply.priority)
+        {
+            return ra->reply.priority < rb->reply.priority ? -1 : 1;
+        }
+        if (ra->rtt_ms != rb->rtt_ms)
+        {
+            return ra->rtt_ms < rb->rtt_ms ? -1 : 1;
+        }
+    }
+    else if (ra->responded)
+    {
+        return -1; /* only a answered: it ranks first */
+    }
+    else if (rb->responded)
+    {
+        return 1; /* only b answered */
+    }
+
+    /* neither answered, or all keys equal: keep the configured order */
+    return ra->index - rb->index;
+}
+
+/* The candidate-band margin (ms) of an RTT-sorted priority run[0..m): the
+ * client's own setting when it has one, else the max_latency_diff of the
+ * fastest target. When several tie for the fastest, the smallest of their
+ * values applies, so the band does not depend on the configured order. */
+static unsigned int
+probe_effective_margin(const struct probe_result *run, int m, int client_margin)
+{
+    if (client_margin >= 0)
+    {
+        return (unsigned int)client_margin;
+    }
+    unsigned int margin = run[0].reply.max_latency_diff;
+    for (int k = 1; k < m && run[k].rtt_ms == run[0].rtt_ms; k++)
+    {
+        margin = min_uint(margin, run[k].reply.max_latency_diff);
+    }
+    return margin;
+}
+
+/* Reorder cand[0..nc) into weighted-random order by reply.weight, as in the
+ * "probe request and probe reply" section of the OpenVPN wire protocol spec:
+ * each position is filled by a remaining entry chosen with probability
+ * proportional to its weight, and the weight-0 entries come last in their
+ * current (RTT-sorted) order. */
+static void
+probe_weighted_order(struct probe_result *cand, int nc, int64_t (*rng)(void))
+{
+    for (int pos = 0; pos < nc; pos++)
+    {
+        int64_t sum = 0;
+        for (int k = pos; k < nc; k++)
+        {
+            sum += cand[k].reply.weight;
+        }
+        int chosen = pos;
+        if (sum > 0)
+        {
+            int64_t r = rng() % sum;
+            int64_t acc = 0;
+            for (int k = pos; k < nc; k++)
+            {
+                acc += cand[k].reply.weight;
+                if (acc > r)
+                {
+                    chosen = k;
+                    break;
+                }
+            }
+        }
+        /* Move the chosen entry to pos, keeping the rest in RTT order (the
+         * selected entry is removed from the list, not swapped). */
+        struct probe_result sel = cand[chosen];
+        for (int k = chosen; k > pos; k--)
+        {
+            cand[k] = cand[k - 1];
+        }
+        cand[pos] = sel;
+    }
+}
+
+/* Reorder one priority run (run[0..m), already RTT-sorted) in place: the
+ * candidates compete on weight, the rest keep their RTT order behind them. */
+static void
+probe_order_priority_run(struct probe_result *run, int m, int client_margin, int64_t (*rng)(void))
+{
+    if (m <= 1)
+    {
+        return;
+    }
+
+    /* run is RTT-sorted, so the candidates are exactly its prefix; the band is
+     * inclusive, so the fastest is always one. */
+    const unsigned int margin = probe_effective_margin(run, m, client_margin);
+    int nc = 0;
+    while (nc < m && run[nc].rtt_ms - run[0].rtt_ms <= margin)
+    {
+        nc++;
+    }
+
+    probe_weighted_order(run, nc, rng);
+}
+
+void
+probe_rank_results(struct probe_result *results, int n, int client_margin, int64_t (*rng)(void))
+{
+    if (n <= 1)
+    {
+        return;
+    }
+
+    /* Base order: responders first, grouped by priority, RTT-sorted within. */
+    qsort(results, (size_t)n, sizeof(*results), probe_result_compare);
+
+    /* Reorder each priority run of responders by candidate-band + weight. */
+    int i = 0;
+    while (i < n && results[i].responded)
+    {
+        int j = i;
+        while (j < n && results[j].responded
+               && results[j].reply.priority == results[i].reply.priority)
+        {
+            j++;
+        }
+        probe_order_priority_run(results + i, j - i, client_margin, rng);
+        i = j;
+    }
+}
diff --git a/src/openvpn/probe.h b/src/openvpn/probe.h
index 901ebd9..eb747b44 100644
--- a/src/openvpn/probe.h
+++ b/src/openvpn/probe.h
@@ -216,4 +216,43 @@
 enum probe_verdict probe_request_check(struct buffer *payload, uint64_t now, uint64_t window_secs,
                                        struct probe_request *req);
 
+/**
+ * Outcome of probing one target, used to order targets best-first.
+ * @c rtt_ms and @c reply are only meaningful when @c responded is true.
+ */
+struct probe_result
+{
+    int index;                /**< caller's identifier for the target; must be
+                               *   unique, it breaks ties deterministically */
+    bool responded;           /**< the target answered the probe */
+    unsigned int rtt_ms;      /**< probe round-trip time in ms */
+    struct probe_reply reply; /**< the values the server advertised */
+};
+
+/**
+ * Order results best-first, in place, per the server-probe selection policy:
+ *   - targets that responded rank before those that did not (non-responders
+ *     keep their original relative order, last);
+ *   - responders are grouped by priority, lowest priority value first;
+ *   - within a priority group, the "candidates" are the responders whose RTT is
+ *     no more than the margin larger than the fastest one's, so the fastest is
+ *     always one. The margin is the client's own setting, else the
+ *     max_latency_diff of the fastest target (the smallest one when several
+ *     tie). Candidates are ordered ahead of non-candidates;
+ *   - candidates are ordered by weighted-random selection, so a server is
+ *     chosen first with probability proportional to its weight; weight-0
+ *     candidates come last. Non-candidates follow, ordered by RTT.
+ *
+ * This is the algorithm of the "probe request and probe reply" section of the
+ * OpenVPN wire protocol spec.
+ *
+ * @param results        results to reorder in place
+ * @param n              number of results
+ * @param client_margin  client's candidate-band margin in ms, or < 0 if the
+ *                       client did not set one
+ * @param rng            returns a non-negative random value (e.g. get_random)
+ */
+void probe_rank_results(struct probe_result *results, int n, int client_margin,
+                        int64_t (*rng)(void));
+
 #endif /* ifndef PROBE_H */
diff --git a/tests/unit_tests/openvpn/test_pkt.c b/tests/unit_tests/openvpn/test_pkt.c
index cfb3a3b..a9bdf65 100644
--- a/tests/unit_tests/openvpn/test_pkt.c
+++ b/tests/unit_tests/openvpn/test_pkt.c
@@ -987,7 +987,20 @@
         cmocka_unit_test(test_probe_reply_find_skips_unknown),
         cmocka_unit_test(test_probe_reply_find_rejects_unknown_mandatory),
         cmocka_unit_test(test_probe_reply_find_missing),
-        cmocka_unit_test(test_probe_reply_find_request_tlv)
+        cmocka_unit_test(test_probe_reply_find_request_tlv),
+        cmocka_unit_test(test_rank_responder_before_nonresponder),
+        cmocka_unit_test(test_rank_by_priority),
+        cmocka_unit_test(test_rank_candidate_band),
+        cmocka_unit_test(test_rank_advertised_margin),
+        cmocka_unit_test(test_rank_client_margin_overrides_advertised),
+        cmocka_unit_test(test_rank_advertised_zero_margin),
+        cmocka_unit_test(test_rank_slower_servers_margin_has_no_effect),
+        cmocka_unit_test(test_rank_zero_margin_weights_ties),
+        cmocka_unit_test(test_rank_margin_boundary_is_inclusive),
+        cmocka_unit_test(test_rank_weighted_selection),
+        cmocka_unit_test(test_rank_weighted_keeps_rtt_order_of_rest),
+        cmocka_unit_test(test_rank_tied_fastest_smallest_margin),
+        cmocka_unit_test(test_rank_nonresponders_last)
     };
 
     return cmocka_run_group_tests_name("pkt tests", tests, NULL, NULL);
diff --git a/tests/unit_tests/openvpn/test_probe.c b/tests/unit_tests/openvpn/test_probe.c
index d1272117..b05353c 100644
--- a/tests/unit_tests/openvpn/test_probe.c
+++ b/tests/unit_tests/openvpn/test_probe.c
@@ -708,3 +708,289 @@
 
     gc_free(&gc);
 }
+
+/* Deterministic RNG stubs for the weighted-selection ordering. rank_rng_zero
+ * makes the weighted draw always pick the first remaining candidate, preserving
+ * order; rank_rng_fixed returns a value we set to land in a chosen weight slice. */
+static int64_t
+rank_rng_zero(void)
+{
+    return 0;
+}
+
+static int64_t rank_rng_value;
+static int64_t
+rank_rng_fixed(void)
+{
+    return rank_rng_value;
+}
+
+/* Picking a weighted entry must not disturb the RTT order of the entries it
+ * was picked ahead of: the selection is removed, not swapped. */
+void
+test_rank_weighted_keeps_rtt_order_of_rest(void **state)
+{
+    /* same priority, all in band; only the slowest advertises a weight, so it
+     * is drawn first and the two weight-0 entries must follow in RTT order. */
+    struct probe_result r[] = {
+        { .index = 0, .responded = true, .rtt_ms = 20, .reply = { .priority = 10, .weight = 0 } },
+        { .index = 1, .responded = true, .rtt_ms = 30, .reply = { .priority = 10, .weight = 0 } },
+        { .index = 2, .responded = true, .rtt_ms = 40, .reply = { .priority = 10, .weight = 10 } },
+    };
+
+    rank_rng_value = 0;
+    probe_rank_results(r, 3, 100, rank_rng_fixed);
+
+    assert_int_equal(r[0].index, 2); /* the only weighted entry wins the draw */
+    assert_int_equal(r[1].index, 0); /* 20 ms before 30 ms */
+    assert_int_equal(r[2].index, 1);
+}
+
+/* Responders rank ahead of non-responders regardless of index order. */
+void
+test_rank_responder_before_nonresponder(void **state)
+{
+    struct probe_result r[] = {
+        { .index = 0, .responded = false },
+        { .index = 1, .responded = true, .reply = { .priority = 100, .weight = 50 } },
+    };
+    probe_rank_results(r, 2, 10, rank_rng_zero);
+    assert_int_equal(r[0].index, 1);
+    assert_int_equal(r[1].index, 0);
+}
+
+/* Among responders, the lowest priority value wins (an absolute ordering). */
+void
+test_rank_by_priority(void **state)
+{
+    struct probe_result r[] = {
+        { .index = 0, .responded = true, .reply = { .priority = 20, .weight = 50 } },
+        { .index = 1, .responded = true, .reply = { .priority = 5, .weight = 50 } },
+        { .index = 2, .responded = true, .reply = { .priority = 10, .weight = 50 } },
+    };
+    probe_rank_results(r, 3, 10, rank_rng_zero);
+    assert_int_equal(r[0].index, 1); /* priority 5 */
+    assert_int_equal(r[1].index, 2); /* priority 10 */
+    assert_int_equal(r[2].index, 0); /* priority 20 */
+}
+
+/* Within a priority, only servers within the latency margin of the fastest are
+ * candidates; a slower (out-of-band) server ranks behind a faster one no matter
+ * how large its weight. */
+void
+test_rank_candidate_band(void **state)
+{
+    struct probe_result r[] = {
+        { .index = 0,
+          .responded = true,
+          .rtt_ms = 100,
+          .reply = { .priority = 10, .weight = 1000 } },
+        { .index = 1, .responded = true, .rtt_ms = 20, .reply = { .priority = 10, .weight = 1 } },
+    };
+    /* margin 10ms: 20ms is fastest; 100ms is 80ms slower -> out of band */
+    probe_rank_results(r, 2, 10, rank_rng_zero);
+    assert_int_equal(r[0].index, 1); /* fast, in-band, despite tiny weight */
+    assert_int_equal(r[1].index, 0); /* slow, out-of-band, despite huge weight */
+}
+
+/* The fastest remote's advertised max_latency_diff admits slower remotes into
+ * the weighted draw. */
+void
+test_rank_advertised_margin(void **state)
+{
+    struct probe_result r[] = {
+        { .index = 0,
+          .responded = true,
+          .rtt_ms = 20,
+          .reply = { .priority = 10, .weight = 1, .max_latency_diff = 200 } },
+        { .index = 1,
+          .responded = true,
+          .rtt_ms = 100,
+          .reply = { .priority = 10, .weight = 1000 } },
+    };
+    /* Client did not set a margin (-1), so the fastest server's advertised
+     * value applies: it says 200, so the 100ms server is a candidate 80ms
+     * behind it; with weight 1000 (slice [1,1001)) a draw of 500 selects it
+     * first. */
+    rank_rng_value = 500;
+    probe_rank_results(r, 2, -1, rank_rng_fixed);
+    assert_int_equal(r[0].index, 1);
+}
+
+/* A client margin, even 0, overrides whatever the servers advertise. */
+void
+test_rank_client_margin_overrides_advertised(void **state)
+{
+    struct probe_result r[] = {
+        { .index = 0,
+          .responded = true,
+          .rtt_ms = 20,
+          .reply = { .priority = 10, .weight = 1, .max_latency_diff = 200 } },
+        { .index = 1, .responded = true, .rtt_ms = 100, .reply = { .priority = 10, .weight = 1000 } },
+    };
+    /* With the fastest's advertised 200 ms the slow server would be a
+     * candidate (see test_rank_advertised_margin); the client's 0 leaves only
+     * the fastest. */
+    rank_rng_value = 500;
+    probe_rank_results(r, 2, 0, rank_rng_fixed);
+    assert_int_equal(r[0].index, 0);
+    assert_int_equal(r[1].index, 1);
+}
+
+/* A slower server's own margin does not admit it: with the fastest advertising
+ * 0, the 100ms server is no candidate however wide its margin or heavy its
+ * weight. */
+void
+test_rank_slower_servers_margin_has_no_effect(void **state)
+{
+    struct probe_result r[] = {
+        { .index = 0, .responded = true, .rtt_ms = 20, .reply = { .priority = 10, .weight = 1 } },
+        { .index = 1,
+          .responded = true,
+          .rtt_ms = 100,
+          .reply = { .priority = 10, .weight = 1000, .max_latency_diff = 200 } },
+    };
+    rank_rng_value = 500;
+    probe_rank_results(r, 2, -1, rank_rng_fixed);
+    assert_int_equal(r[0].index, 0);
+}
+
+/* Among candidates, weight drives proportional selection: a draw is mapped to
+ * the server whose cumulative weight slice it falls in. */
+void
+test_rank_weighted_selection(void **state)
+{
+    /* equal priority and RTT -> both in band; weights 30 and 70, sum 100:
+     * index 0 owns [0,30), index 1 owns [30,100). */
+    const struct probe_result base[] = {
+        { .index = 0, .responded = true, .rtt_ms = 20, .reply = { .priority = 10, .weight = 30 } },
+        { .index = 1, .responded = true, .rtt_ms = 20, .reply = { .priority = 10, .weight = 70 } },
+    };
+    struct probe_result r[2];
+
+    memcpy(r, base, sizeof(base));
+    rank_rng_value = 10; /* falls in index 0's slice */
+    probe_rank_results(r, 2, 50, rank_rng_fixed);
+    assert_int_equal(r[0].index, 0);
+
+    memcpy(r, base, sizeof(base));
+    rank_rng_value = 50; /* falls in index 1's slice */
+    probe_rank_results(r, 2, 50, rank_rng_fixed);
+    assert_int_equal(r[0].index, 1);
+}
+
+/* The fastest advertising 0 means "compare on latency alone": only remotes
+ * tying it are candidates, so weight cannot float a slower one ahead of it.
+ * When the fastest advertises a band, weight decides. */
+void
+test_rank_advertised_zero_margin(void **state)
+{
+    const struct probe_result base[] = {
+        { .index = 0, .responded = true, .rtt_ms = 20, .reply = { .priority = 10, .weight = 1 } },
+        { .index = 1, .responded = true, .rtt_ms = 40, .reply = { .priority = 10, .weight = 1000 } },
+    };
+    struct probe_result r[2];
+
+    memcpy(r, base, sizeof(base));
+    rank_rng_value = 500;
+    probe_rank_results(r, 2, -1, rank_rng_fixed);
+    assert_int_equal(r[0].index, 0); /* fastest advertises 0 -> it wins */
+
+    memcpy(r, base, sizeof(base));
+    r[0].reply.max_latency_diff = 50;
+    rank_rng_value = 500;            /* falls in the weight-1000 slice [1,1001) */
+    probe_rank_results(r, 2, -1, rank_rng_fixed);
+    assert_int_equal(r[0].index, 1); /* 20ms behind but inside a 50ms band */
+}
+
+/* Targets tied at the fastest RTT are all candidates even at margin 0, so
+ * weight still distributes load between them. */
+void
+test_rank_zero_margin_weights_ties(void **state)
+{
+    struct probe_result r[] = {
+        { .index = 0,
+          .responded = true,
+          .rtt_ms = 20,
+          .reply = { .priority = 10, .weight = 1, .max_latency_diff = 0 } },
+        { .index = 1,
+          .responded = true,
+          .rtt_ms = 20,
+          .reply = { .priority = 10, .weight = 1000, .max_latency_diff = 0 } },
+    };
+    rank_rng_value = 500; /* falls in the weight-1000 slice [1,1001) */
+    probe_rank_results(r, 2, -1, rank_rng_fixed);
+    assert_int_equal(r[0].index, 1);
+}
+
+/* A target exactly the fastest's advertised margin behind it is still a
+ * candidate ("RTT minus the lowest RTT is less than or equal to the
+ * max_latency_diff of the fastest remote"). */
+void
+test_rank_margin_boundary_is_inclusive(void **state)
+{
+    struct probe_result r[] = {
+        { .index = 0,
+          .responded = true,
+          .rtt_ms = 20,
+          .reply = { .priority = 10, .weight = 1, .max_latency_diff = 10 } },
+        { .index = 1,
+          .responded = true,
+          .rtt_ms = 30,
+          .reply = { .priority = 10, .weight = 1000 } },
+    };
+    rank_rng_value = 500;
+    probe_rank_results(r, 2, -1, rank_rng_fixed);
+    assert_int_equal(r[0].index, 1); /* exactly 10ms behind, in band, wins on weight */
+}
+
+/* When several remotes tie for the fastest, the smallest of their advertised
+ * margins applies, whatever order they were configured in. */
+void
+test_rank_tied_fastest_smallest_margin(void **state)
+{
+    /* A and B answer at 20 ms advertising 50 and 0; C answers at 40 ms with a
+     * weight that wins any draw it is in. With margin 0, C is no candidate. */
+    const struct probe_result a = { .index = 0,
+                                    .responded = true,
+                                    .rtt_ms = 20,
+                                    .reply = { .priority = 10, .max_latency_diff = 50 } };
+    const struct probe_result b = { .index = 1,
+                                    .responded = true,
+                                    .rtt_ms = 20,
+                                    .reply = { .priority = 10, .max_latency_diff = 0 } };
+    const struct probe_result c = { .index = 2,
+                                    .responded = true,
+                                    .rtt_ms = 40,
+                                    .reply = { .priority = 10, .weight = 1000 } };
+
+    struct probe_result ab[] = { a, b, c };
+    struct probe_result ba[] = { b, a, c }; /* B configured first */
+    ba[0].index = 0;
+    ba[1].index = 1;
+
+    rank_rng_value = 500;
+    probe_rank_results(ab, 3, -1, rank_rng_fixed);
+    assert_int_equal(ab[2].index, 2);
+
+    rank_rng_value = 500;
+    probe_rank_results(ba, 3, -1, rank_rng_fixed);
+    assert_int_equal(ba[2].index, 2);
+}
+
+/* Non-responders are placed last, keeping their original relative order. */
+void
+test_rank_nonresponders_last(void **state)
+{
+    struct probe_result r[] = {
+        { .index = 0, .responded = false },
+        { .index = 1, .responded = true, .rtt_ms = 20, .reply = { .priority = 10, .weight = 50 } },
+        { .index = 2, .responded = false },
+        { .index = 3, .responded = true, .rtt_ms = 20, .reply = { .priority = 10, .weight = 50 } },
+    };
+    probe_rank_results(r, 4, 10, rank_rng_zero);
+    assert_int_equal(r[0].index, 1); /* responder (rng_zero keeps order) */
+    assert_int_equal(r[1].index, 3); /* responder */
+    assert_int_equal(r[2].index, 0); /* non-responder, original order kept */
+    assert_int_equal(r[3].index, 2);
+}
diff --git a/tests/unit_tests/openvpn/test_probe.h b/tests/unit_tests/openvpn/test_probe.h
index 52864cc..f503a34 100644
--- a/tests/unit_tests/openvpn/test_probe.h
+++ b/tests/unit_tests/openvpn/test_probe.h
@@ -79,4 +79,30 @@
 
 void test_probe_reply_find_request_tlv(void **state);
 
+void test_rank_responder_before_nonresponder(void **state);
+
+void test_rank_by_priority(void **state);
+
+void test_rank_candidate_band(void **state);
+
+void test_rank_advertised_margin(void **state);
+
+void test_rank_client_margin_overrides_advertised(void **state);
+
+void test_rank_advertised_zero_margin(void **state);
+
+void test_rank_slower_servers_margin_has_no_effect(void **state);
+
+void test_rank_zero_margin_weights_ties(void **state);
+
+void test_rank_margin_boundary_is_inclusive(void **state);
+
+void test_rank_weighted_selection(void **state);
+
+void test_rank_weighted_keeps_rtt_order_of_rest(void **state);
+
+void test_rank_tied_fastest_smallest_margin(void **state);
+
+void test_rank_nonresponders_last(void **state);
+
 #endif


_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
