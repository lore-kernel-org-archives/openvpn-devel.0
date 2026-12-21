Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CC7B606A332
	for <openvpn-devel@archiver.kernel.org>; Mon, 21 Dec 2026 11:21:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=O3m4lPup;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=UHaSCXak;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=ZYRCH96L;
	dkim=neutral header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=W4cKFwxC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=5T7+SRErwg/UxjFY6p0FHQn/9CbIXVgMPfw01nZcv/E=; b=O3m4lPupUjd83U
	uOroWJEYzsTWVv+ntXyvZ71qwjHmclUespogHuE3hkr3A/Dk2nbWpHPthwY0Ir9ovc8JBkE7tMf8S
	iotzIDbmdxrKSfEZfS+01FfuhEj/xxfJekpptCeRSquSTuthy16iz+4pS2yFgHGFIeA5jU2X1YLf8
	Q0s=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xfbSV-000000000XN-3GoI;
	Mon, 21 Dec 2026 11:21:39 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <ralf@mandelbit.com>) id 1xfbSS-000000000WR-0o4R
 for openvpn-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 11:21:36 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=FBEsM1dk4enrnk2/j9f5kQqlKVbwBqFOZzmEtdOTfEc=; b=UHaSCXakLVJ3uZ7JXqDT/Ohoyd
 Jj2yR3t7U/5AUt6EeiIfLQSVyomJJ1IOZk3pxwf8R62AICXbYnfxqY0o1qmr5RL2fyXIcc7pFu1cq
 T0FNjiXGq0m3kxFXy3uTvDtf+xnLFBjai/0xkKRLhzyxbQ0XOm5F3fofktDGmB/QfwBQ=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=FBEsM1dk4enrnk2/j9f5kQqlKVbwBqFOZzmEtdOTfEc=; b=ZYRCH96LOTiMjgel9n3gIX4Gt7
 cdGHSydE6ywHK0yi0GF0p7EjpM+USW5v71duaZmIfGH9ETuGEFbfqNDXepydm4iUtZyxf3eL25y54
 BHHSG1Db8uVdfVevXaH62iksRJEiMgdx4kpL8dry4w7kr1YkV0v0EM/BcKBaKrcCPTcc=;
Received: from mout-b-202.mailbox.org ([195.10.208.62])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xfbSO-000000007wP-0uMK for openvpn-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 11:21:36 +0000
Received: from smtp1.mailbox.org (smtp1.mailbox.org
 [IPv6:2001:67c:2050:b231:465::1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-b-202.mailbox.org (Postfix) with ESMTPS id 4jtG6W66wyzKmG0
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 21 Dec 2026 12:21:23 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
 s=MBO0001; t=1797852083;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=FBEsM1dk4enrnk2/j9f5kQqlKVbwBqFOZzmEtdOTfEc=;
 b=W4cKFwxCMtqRKAgfSQG93GumysWchINQNUE1ZuDXuMblU7CPhGHJV8UnuOOG53+U7k1yFQ
 EYdGDpIUaI3EVk2C7GvgLQ+BEY3yaWWA50lvj9hlokiIfC1CcnLWVXfho9c2Ej6qpqTaJA
 XlSET2m5OSt9rK08iZJwUi8GlwYgo6FhkhiEF/LkGf7oqMO5FCdMN61441UXFeOzTTlixJ
 +BKzprFd+0V95UM3m4je9ZHUZ4BfCA8th29xuAe6v+FBOPaKSOuQdlJ4/rIBhElEs9GS/c
 ByO+5uir45uN3tAT3pcW0NaWK7Yu8za5kRlpxx5AAPqgqHhbCgth69sFhDU4Iw==
Authentication-Results: outgoing_mbo_mout; dkim=none;
 spf=pass (outgoing_mbo_mout: domain of ralf@mandelbit.com designates
 2001:67c:2050:b231:465::1 as permitted sender)
 smtp.mailfrom=ralf@mandelbit.com
From: Ralf Lici <ralf@mandelbit.com>
To: openvpn-devel@lists.sourceforge.net
Date: Mon, 21 Dec 2026 12:21:15 +0100
Message-ID: <70b37d11b63b162eb2e1cf16216e76914ba27376.1797850903.git.ralf@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797850903.git.ralf@mandelbit.com>
References: <cover.1797850903.git.ralf@mandelbit.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=18053; i=ralf@mandelbit.com;
 h=from:subject:message-id; bh=U/3x4SbdUCisDuH4BOBwxGssPXJmc993jG8RBA1ozik=;
 b=owGbwMvMwCV2eVsY21e+FY8ZT6slMWRrci+bdydI+bjE7M996ltauTod2TWuvrrT+eNgyyI59
 4yn0fsWdJSyMIhxMciKKbJMffX7s8upQ5UPaiXKYOawMoEMYeDiFICJHLVhZLhZ+vCDLzvPZjem
 oJrOcKe23Q8r959l1vmau/ykS8ssx8kM/1RYFuQIX5I7ZPjjC99HM+HgN4v8QhaebGyOzez2bFd
 j5QAA
X-Developer-Key: i=ralf@mandelbit.com; a=openpgp;
 fpr=95EAFBF344CAC279E07D1876D3B65606F50EA8E3
X-Rspamd-Queue-Id: 4jtG6W66wyzKmG0
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xfbSO-000000007wP-0uMK
Subject: [Openvpn-devel] [PATCH ovpn net-next v3 06/15] ovpn: move direct
 key state into key contexts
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
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Key slots currently mix slot-wide state with per-direction runtime
state. That includes AEAD transforms, implicit IV material, packet ID
state, usage accounting and decrypt failure tracking.

Move those per-direction pieces into struct ovpn_key_ctx. Keep the slot
focused on key id, cipher selection and shared usage limits. This gives
directly installed keys a cleaner state boundary before adding derived
key formats.

Signed-off-by: Ralf Lici <ralf@mandelbit.com>
---
No changes since v2 https://lore.kernel.org/openvpn-devel/992f43f54467af8f62c4656602799db909613fff.1797607706.git.ralf@mandelbit.com/

No changes since v1 https://lore.kernel.org/openvpn-devel/3630e8fa51fba0789b0cd8fcccaaa691ca8c2d7c.1797593732.git.ralf@mandelbit.com/

Changes since RFC v2 https://lore.kernel.org/openvpn-devel/aa345de7ec6ae403cde52ce692d01b4906c918cc.1782986577.git.ralf@mandelbit.com/
- Adapt to the notification changes in 1/15-3/15.
- Allocate key contexts with kzalloc_obj.

No functional changes since RFC v1 https://lore.kernel.org/openvpn-devel/1c59dc2e7d63b93d66427eab461e4b1ea7dfcd20.1782919654.git.ralf@mandelbit.com/

 drivers/net/ovpn/crypto.h      | 34 ++++++++-------
 drivers/net/ovpn/crypto_aead.c | 65 ++++++++++++++--------------
 drivers/net/ovpn/crypto_aead.h |  2 +-
 drivers/net/ovpn/crypto_key.c  | 78 ++++++++++++++++++++++++----------
 drivers/net/ovpn/io.c          |  8 ++--
 drivers/net/ovpn/pktid.h       | 10 +++--
 6 files changed, 119 insertions(+), 78 deletions(-)

diff --git a/drivers/net/ovpn/crypto.h b/drivers/net/ovpn/crypto.h
index 03e35af370dc..88ec950ab9bb 100644
--- a/drivers/net/ovpn/crypto.h
+++ b/drivers/net/ovpn/crypto.h
@@ -24,7 +24,7 @@ struct ovpn_key_direction {
 	size_t nonce_tail_size; /* only needed for GCM modes */
 };
 
-/* all info for a particular symmetric key (primary or secondary) */
+/* direct-key material for a primary or secondary slot */
 struct ovpn_key_config {
 	enum ovpn_cipher_alg cipher_alg;
 	u8 key_id;
@@ -38,24 +38,28 @@ struct ovpn_peer_key_reset {
 	struct ovpn_key_config key;
 };
 
+/* state for one concrete AEAD key direction */
+struct ovpn_key_ctx {
+	struct crypto_aead *tfm;
+	u8 implicit_iv[OVPN_NONCE_SIZE];
+	union {
+		struct ovpn_pktid_recv recv;
+		struct ovpn_pktid_xmit xmit;
+	} pid ____cacheline_aligned_in_smp;
+	atomic64_t xmit_usage;
+	/* whether userspace was notified that TX should rekey */
+	atomic_t xmit_rekey_notified;
+	atomic64_t decrypt_failures;
+	/* whether userspace was notified of excessive decrypt failures */
+	atomic_t decrypt_failure_notified;
+};
+
 struct ovpn_crypto_key_slot {
 	u8 key_id;
 	enum ovpn_cipher_alg cipher_alg;
 	struct ovpn_limit xmit_limit;
-
-	struct crypto_aead *encrypt;
-	struct crypto_aead *decrypt;
-	atomic64_t decrypt_failures;
-	/* whether userspace was notified of excessive decrypt failures */
-	atomic_t decrypt_failure_notified;
-	u8 nonce_tail_xmit[OVPN_NONCE_TAIL_SIZE];
-	u8 nonce_tail_recv[OVPN_NONCE_TAIL_SIZE];
-
-	struct ovpn_pktid_recv pid_recv ____cacheline_aligned_in_smp;
-	struct ovpn_pktid_xmit pid_xmit ____cacheline_aligned_in_smp;
-	atomic64_t xmit_usage;
-	/* whether userspace was notified that TX should rekey */
-	atomic_t xmit_rekey_notified;
+	struct ovpn_key_ctx *encrypt;
+	struct ovpn_key_ctx *decrypt;
 	struct rcu_work free_work;
 	struct kref refcount;
 };
diff --git a/drivers/net/ovpn/crypto_aead.c b/drivers/net/ovpn/crypto_aead.c
index 58404d7e402b..7ff567833935 100644
--- a/drivers/net/ovpn/crypto_aead.c
+++ b/drivers/net/ovpn/crypto_aead.c
@@ -27,24 +27,23 @@
 #define OVPN_AEAD_DECRYPT_FAILURE_NOTIFY	BIT_ULL(35)
 #define OVPN_AEAD_DECRYPT_FAILURE_LIMIT		BIT_ULL(36)
 
-static bool
-ovpn_aead_decrypt_failure_exceeded(const struct ovpn_crypto_key_slot *ks)
+static bool ovpn_aead_decrypt_failure_exceeded(const struct ovpn_key_ctx *key)
 {
-	return atomic64_read(&ks->decrypt_failures) >
+	return atomic64_read(&key->decrypt_failures) >
 	       OVPN_AEAD_DECRYPT_FAILURE_LIMIT;
 }
 
-bool ovpn_aead_decrypt_failure_record(struct ovpn_crypto_key_slot *ks)
+bool ovpn_aead_decrypt_failure_record(struct ovpn_key_ctx *key)
 {
-	u64 failures = atomic64_inc_return(&ks->decrypt_failures);
+	u64 failures = atomic64_inc_return(&key->decrypt_failures);
 
 	return failures > OVPN_AEAD_DECRYPT_FAILURE_NOTIFY &&
-	       atomic_cmpxchg(&ks->decrypt_failure_notified, 0, 1) == 0;
+	       atomic_cmpxchg(&key->decrypt_failure_notified, 0, 1) == 0;
 }
 
-static int ovpn_aead_encap_overhead(const struct ovpn_crypto_key_slot *ks)
+static int ovpn_aead_encap_overhead(const struct ovpn_key_ctx *key)
 {
-	return OVPN_AEAD_DIRECT_AAD_SIZE + crypto_aead_authsize(ks->encrypt);
+	return OVPN_AEAD_DIRECT_AAD_SIZE + crypto_aead_authsize(key->tfm);
 }
 
 /**
@@ -148,8 +147,8 @@ static struct scatterlist *ovpn_aead_crypto_req_sg(struct crypto_aead *aead,
 int ovpn_aead_encrypt(struct ovpn_peer *peer, struct ovpn_crypto_key_slot *ks,
 		      struct sk_buff *skb)
 {
-	const unsigned int tag_size = crypto_aead_authsize(ks->encrypt);
-	unsigned int plaintext_len;
+	struct ovpn_key_ctx *key = ks->encrypt;
+	unsigned int plaintext_len, tag_size;
 	struct aead_request *req;
 	struct sk_buff *trailer;
 	struct scatterlist *sg;
@@ -163,6 +162,7 @@ int ovpn_aead_encrypt(struct ovpn_peer *peer, struct ovpn_crypto_key_slot *ks,
 	ovpn_skb_cb(skb)->peer = peer;
 	ovpn_skb_cb(skb)->ks = ks;
 	plaintext_len = skb->len;
+	tag_size = crypto_aead_authsize(key->tfm);
 
 	/* Sample AEAD header format:
 	 * 48000001 00000005 7e7046bd 444a7e28 cc6387b1 64a4d6c1 380275a...
@@ -186,16 +186,16 @@ int ovpn_aead_encrypt(struct ovpn_peer *peer, struct ovpn_crypto_key_slot *ks,
 		return -ENOSPC;
 
 	/* allocate temporary memory for iv, sg and req */
-	tmp = kmalloc(ovpn_aead_crypto_tmp_size(ks->encrypt, nfrags),
+	tmp = kmalloc(ovpn_aead_crypto_tmp_size(key->tfm, nfrags),
 		      GFP_ATOMIC);
 	if (unlikely(!tmp))
 		return -ENOMEM;
 
 	ovpn_skb_cb(skb)->crypto_tmp = tmp;
 
-	iv = ovpn_aead_crypto_tmp_iv(ks->encrypt, tmp);
-	req = ovpn_aead_crypto_tmp_req(ks->encrypt, iv);
-	sg = ovpn_aead_crypto_req_sg(ks->encrypt, req);
+	iv = ovpn_aead_crypto_tmp_iv(key->tfm, tmp);
+	req = ovpn_aead_crypto_tmp_req(key->tfm, iv);
+	sg = ovpn_aead_crypto_req_sg(key->tfm, req);
 
 	/* sg table:
 	 * 0: op, wire nonce (AD, len=OVPN_AEAD_DIRECT_AAD_SIZE),
@@ -219,7 +219,7 @@ int ovpn_aead_encrypt(struct ovpn_peer *peer, struct ovpn_crypto_key_slot *ks,
 	/* obtain packet ID, which is used both as a first
 	 * 4 bytes of nonce and last 4 bytes of associated data.
 	 */
-	ret = ovpn_pktid_xmit_next(&ks->pid_xmit, &pktid);
+	ret = ovpn_pktid_xmit_next(&key->pid.xmit, &pktid);
 	if (unlikely(ret < 0))
 		return ret;
 	notify = ret > 0;
@@ -227,7 +227,7 @@ int ovpn_aead_encrypt(struct ovpn_peer *peer, struct ovpn_crypto_key_slot *ks,
 	aead_blocks = ovpn_aead_limit_blocks(ks->cipher_alg,
 					     OVPN_AEAD_DIRECT_AAD_SIZE,
 					     plaintext_len);
-	ret = ovpn_key_usage_xmit(&ks->xmit_usage, &ks->xmit_limit,
+	ret = ovpn_key_usage_xmit(&key->xmit_usage, &ks->xmit_limit,
 				  aead_blocks);
 	if (unlikely(ret < 0))
 		return ret;
@@ -237,15 +237,15 @@ int ovpn_aead_encrypt(struct ovpn_peer *peer, struct ovpn_crypto_key_slot *ks,
 	 * limit is crossed, or retry with a later packet if sending fails
 	 */
 	if (unlikely(notify) &&
-	    !atomic_read(&ks->xmit_rekey_notified) &&
-	    !atomic_xchg(&ks->xmit_rekey_notified, 1) &&
+	    !atomic_read(&key->xmit_rekey_notified) &&
+	    !atomic_xchg(&key->xmit_rekey_notified, 1) &&
 	    ovpn_nl_key_swap_notify(peer, ks->key_id))
-		atomic_set(&ks->xmit_rekey_notified, 0);
+		atomic_set(&key->xmit_rekey_notified, 0);
 
 	/* concat 4 bytes packet id and 8 bytes nonce tail into 12 bytes
 	 * nonce
 	 */
-	ovpn_pktid_aead_write(pktid, ks->nonce_tail_xmit, iv);
+	ovpn_pktid_aead_write(pktid, key->implicit_iv, iv);
 
 	/* make space for packet id and push it to the front */
 	__skb_push(skb, OVPN_NONCE_WIRE_SIZE);
@@ -261,10 +261,10 @@ int ovpn_aead_encrypt(struct ovpn_peer *peer, struct ovpn_crypto_key_slot *ks,
 	sg_set_buf(sg, skb->data, OVPN_AEAD_DIRECT_AAD_SIZE);
 
 	/* setup async crypto operation */
-	aead_request_set_tfm(req, ks->encrypt);
+	aead_request_set_tfm(req, key->tfm);
 	aead_request_set_callback(req, 0, ovpn_encrypt_post, skb);
 	aead_request_set_crypt(req, sg, sg,
-			       skb->len - ovpn_aead_encap_overhead(ks), iv);
+			       skb->len - ovpn_aead_encap_overhead(key), iv);
 	aead_request_set_ad(req, OVPN_AEAD_DIRECT_AAD_SIZE);
 
 	/* encrypt it */
@@ -274,15 +274,16 @@ int ovpn_aead_encrypt(struct ovpn_peer *peer, struct ovpn_crypto_key_slot *ks,
 int ovpn_aead_decrypt(struct ovpn_peer *peer, struct ovpn_crypto_key_slot *ks,
 		      struct sk_buff *skb)
 {
-	const unsigned int tag_size = crypto_aead_authsize(ks->decrypt);
+	struct ovpn_key_ctx *key = ks->decrypt;
+	unsigned int payload_offset, tag_size;
 	int ret, payload_len, nfrags;
-	unsigned int payload_offset;
 	struct aead_request *req;
 	struct sk_buff *trailer;
 	struct scatterlist *sg;
 	void *tmp;
 	u8 *iv;
 
+	tag_size = crypto_aead_authsize(key->tfm);
 	payload_offset = OVPN_AEAD_DIRECT_TAG_OFFSET + tag_size;
 	payload_len = skb->len - payload_offset;
 
@@ -294,7 +295,7 @@ int ovpn_aead_decrypt(struct ovpn_peer *peer, struct ovpn_crypto_key_slot *ks,
 	if (unlikely(payload_len < 0))
 		return -EINVAL;
 
-	if (unlikely(ovpn_aead_decrypt_failure_exceeded(ks)))
+	if (unlikely(ovpn_aead_decrypt_failure_exceeded(key)))
 		return -EKEYREJECTED;
 
 	/* Prepare the skb data buffer to be accessed up until the auth tag.
@@ -313,16 +314,16 @@ int ovpn_aead_decrypt(struct ovpn_peer *peer, struct ovpn_crypto_key_slot *ks,
 		return -ENOSPC;
 
 	/* allocate temporary memory for iv, sg and req */
-	tmp = kmalloc(ovpn_aead_crypto_tmp_size(ks->decrypt, nfrags),
+	tmp = kmalloc(ovpn_aead_crypto_tmp_size(key->tfm, nfrags),
 		      GFP_ATOMIC);
 	if (unlikely(!tmp))
 		return -ENOMEM;
 
 	ovpn_skb_cb(skb)->crypto_tmp = tmp;
 
-	iv = ovpn_aead_crypto_tmp_iv(ks->decrypt, tmp);
-	req = ovpn_aead_crypto_tmp_req(ks->decrypt, iv);
-	sg = ovpn_aead_crypto_req_sg(ks->decrypt, req);
+	iv = ovpn_aead_crypto_tmp_iv(key->tfm, tmp);
+	req = ovpn_aead_crypto_tmp_req(key->tfm, iv);
+	sg = ovpn_aead_crypto_req_sg(key->tfm, req);
 
 	/* sg table:
 	 * 0: op, wire nonce (AD, len=OVPN_AEAD_DIRECT_AAD_SIZE),
@@ -349,11 +350,11 @@ int ovpn_aead_decrypt(struct ovpn_peer *peer, struct ovpn_crypto_key_slot *ks,
 	/* copy nonce into IV buffer */
 	memcpy(iv, skb->data + OVPN_AEAD_DIRECT_PKTID_OFFSET,
 	       OVPN_NONCE_WIRE_SIZE);
-	memcpy(iv + OVPN_NONCE_WIRE_SIZE, ks->nonce_tail_recv,
-	       OVPN_NONCE_TAIL_SIZE);
+	memcpy(iv + OVPN_NONCE_WIRE_SIZE,
+	       key->implicit_iv + OVPN_NONCE_WIRE_SIZE, OVPN_NONCE_TAIL_SIZE);
 
 	/* setup async crypto operation */
-	aead_request_set_tfm(req, ks->decrypt);
+	aead_request_set_tfm(req, key->tfm);
 	aead_request_set_callback(req, 0, ovpn_decrypt_post, skb);
 	aead_request_set_crypt(req, sg, sg, payload_len + tag_size, iv);
 
diff --git a/drivers/net/ovpn/crypto_aead.h b/drivers/net/ovpn/crypto_aead.h
index 57a7b88cd6c5..4f83a3aa37fd 100644
--- a/drivers/net/ovpn/crypto_aead.h
+++ b/drivers/net/ovpn/crypto_aead.h
@@ -20,6 +20,6 @@ int ovpn_aead_encrypt(struct ovpn_peer *peer, struct ovpn_crypto_key_slot *ks,
 int ovpn_aead_decrypt(struct ovpn_peer *peer, struct ovpn_crypto_key_slot *ks,
 		      struct sk_buff *skb);
 
-bool ovpn_aead_decrypt_failure_record(struct ovpn_crypto_key_slot *ks);
+bool ovpn_aead_decrypt_failure_record(struct ovpn_key_ctx *key);
 
 #endif /* _NET_OVPN_OVPNAEAD_H_ */
diff --git a/drivers/net/ovpn/crypto_key.c b/drivers/net/ovpn/crypto_key.c
index e895470e5ef8..59f36488c3b7 100644
--- a/drivers/net/ovpn/crypto_key.c
+++ b/drivers/net/ovpn/crypto_key.c
@@ -75,10 +75,57 @@ static struct crypto_aead *ovpn_aead_init(const char *title,
 	return ERR_PTR(ret);
 }
 
+static void ovpn_key_ctx_free(struct ovpn_key_ctx *key)
+{
+	if (!key)
+		return;
+
+	if (key->tfm)
+		crypto_free_aead(key->tfm);
+	memzero_explicit(key->implicit_iv, sizeof(key->implicit_iv));
+	kfree(key);
+}
+
+static struct ovpn_key_ctx *
+ovpn_key_ctx_new(const char *title, const char *alg_name,
+		 const struct ovpn_key_direction *dir, bool encrypt)
+{
+	struct ovpn_key_ctx *key;
+	size_t tail_offset;
+	int ret;
+
+	key = kzalloc_obj(*key);
+	if (!key)
+		return ERR_PTR(-ENOMEM);
+
+	/* create the concrete AEAD transform first */
+	key->tfm = ovpn_aead_init(title, alg_name, dir->cipher_key,
+				  dir->cipher_key_size);
+	if (IS_ERR(key->tfm)) {
+		ret = PTR_ERR(key->tfm);
+		key->tfm = NULL;
+		ovpn_key_ctx_free(key);
+		return ERR_PTR(ret);
+	}
+
+	/* store the implicit IV in a full nonce-sized buffer */
+	tail_offset = OVPN_NONCE_SIZE - dir->nonce_tail_size;
+	memcpy(key->implicit_iv + tail_offset, dir->nonce_tail,
+	       dir->nonce_tail_size);
+
+	/* initialize only the packet ID direction this context owns */
+	if (encrypt)
+		ovpn_pktid_xmit_init(&key->pid.xmit);
+	else
+		ovpn_pktid_recv_init(&key->pid.recv);
+
+	return key;
+}
+
 static void ovpn_crypto_key_slot_free(struct ovpn_crypto_key_slot *ks)
 {
-	crypto_free_aead(ks->encrypt);
-	crypto_free_aead(ks->decrypt);
+	ovpn_key_ctx_free(ks->encrypt);
+	ovpn_key_ctx_free(ks->decrypt);
 }
 
 static void ovpn_crypto_key_slot_free_work(struct work_struct *work)
@@ -126,38 +173,23 @@ ovpn_crypto_key_slot_new(const struct ovpn_key_config *kc)
 	ks->key_id = kc->key_id;
 	ks->cipher_alg = kc->cipher_alg;
 	ovpn_key_usage_limit_init(&ks->xmit_limit, kc->cipher_alg);
-	atomic64_set(&ks->xmit_usage, 0);
-	atomic_set(&ks->xmit_rekey_notified, 0);
-	atomic64_set(&ks->decrypt_failures, 0);
-	atomic_set(&ks->decrypt_failure_notified, 0);
 
-	ks->encrypt = ovpn_aead_init("encrypt", alg_name,
-				     kc->encrypt.cipher_key,
-				     kc->encrypt.cipher_key_size);
+	ks->encrypt = ovpn_key_ctx_new("encrypt", alg_name, &kc->encrypt,
+				       true);
 	if (IS_ERR(ks->encrypt)) {
 		ret = PTR_ERR(ks->encrypt);
 		ks->encrypt = NULL;
 		goto destroy_ks;
 	}
 
-	ks->decrypt = ovpn_aead_init("decrypt", alg_name,
-				     kc->decrypt.cipher_key,
-				     kc->decrypt.cipher_key_size);
+	ks->decrypt = ovpn_key_ctx_new("decrypt", alg_name, &kc->decrypt,
+				       false);
 	if (IS_ERR(ks->decrypt)) {
 		ret = PTR_ERR(ks->decrypt);
 		ks->decrypt = NULL;
 		goto destroy_ks;
 	}
 
-	memcpy(ks->nonce_tail_xmit, kc->encrypt.nonce_tail,
-	       OVPN_NONCE_TAIL_SIZE);
-	memcpy(ks->nonce_tail_recv, kc->decrypt.nonce_tail,
-	       OVPN_NONCE_TAIL_SIZE);
-
-	/* init packet ID generation/validation */
-	ovpn_pktid_xmit_init(&ks->pid_xmit);
-	ovpn_pktid_recv_init(&ks->pid_recv);
-
 	return ks;
 
 destroy_ks:
@@ -170,10 +202,10 @@ enum ovpn_cipher_alg ovpn_crypto_key_slot_alg(struct ovpn_crypto_key_slot *ks)
 {
 	const char *alg_name;
 
-	if (!ks->encrypt)
+	if (!ks->encrypt || !ks->encrypt->tfm)
 		return OVPN_CIPHER_ALG_NONE;
 
-	alg_name = crypto_tfm_alg_name(crypto_aead_tfm(ks->encrypt));
+	alg_name = crypto_tfm_alg_name(crypto_aead_tfm(ks->encrypt->tfm));
 
 	if (!strcmp(alg_name, ALG_NAME_AES))
 		return OVPN_CIPHER_ALG_AES_GCM;
diff --git a/drivers/net/ovpn/io.c b/drivers/net/ovpn/io.c
index 45ed15c2b3fd..cc90bb182caa 100644
--- a/drivers/net/ovpn/io.c
+++ b/drivers/net/ovpn/io.c
@@ -111,6 +111,7 @@ void ovpn_decrypt_post(void *data, int ret)
 	unsigned int payload_offset = 0;
 	struct sk_buff *skb = data;
 	struct ovpn_socket *sock;
+	struct ovpn_key_ctx *key;
 	struct ovpn_peer *peer;
 	__be16 proto;
 	__be32 *pid;
@@ -123,6 +124,7 @@ void ovpn_decrypt_post(void *data, int ret)
 
 	payload_offset = ovpn_skb_cb(skb)->payload_offset;
 	ks = ovpn_skb_cb(skb)->ks;
+	key = ks->decrypt;
 	peer = ovpn_skb_cb(skb)->peer;
 
 	/* crypto is done, cleanup skb CB and its members */
@@ -130,9 +132,9 @@ void ovpn_decrypt_post(void *data, int ret)
 
 	if (unlikely(ret == -EBADMSG)) {
 		/* retry with a later failure if sending fails */
-		if (unlikely(ovpn_aead_decrypt_failure_record(ks)) &&
+		if (unlikely(ovpn_aead_decrypt_failure_record(key)) &&
 		    ovpn_nl_key_swap_notify(peer, ks->key_id))
-			atomic_set(&ks->decrypt_failure_notified, 0);
+			atomic_set(&key->decrypt_failure_notified, 0);
 		goto drop;
 	}
 
@@ -141,7 +143,7 @@ void ovpn_decrypt_post(void *data, int ret)
 
 	/* PID sits after the op */
 	pid = (__force __be32 *)(skb->data + OVPN_AEAD_DIRECT_PKTID_OFFSET);
-	ret = ovpn_pktid_recv(&ks->pid_recv, ntohl(*pid), 0);
+	ret = ovpn_pktid_recv(&key->pid.recv, ntohl(*pid), 0);
 	if (unlikely(ret < 0)) {
 		net_err_ratelimited("%s: PKT ID RX error for peer %u: %d\n",
 				    netdev_name(peer->ovpn->dev), peer->id,
diff --git a/drivers/net/ovpn/pktid.h b/drivers/net/ovpn/pktid.h
index 2e610de0e56b..299e55161442 100644
--- a/drivers/net/ovpn/pktid.h
+++ b/drivers/net/ovpn/pktid.h
@@ -84,14 +84,16 @@ static inline int ovpn_pktid_xmit_next(struct ovpn_pktid_xmit *pid, u32 *pktid)
 	return seq_num >= PKTID_XMIT_REKEY_NOTIFY;
 }
 
-/* Write 12-byte AEAD IV to dest */
+/* write the direct-key AEAD IV to dest */
 static inline void ovpn_pktid_aead_write(const u32 pktid,
-					 const u8 nt[],
+					 const u8 implicit_iv[],
 					 unsigned char *dest)
 {
 	*(__force __be32 *)(dest) = htonl(pktid);
-	BUILD_BUG_ON(4 + OVPN_NONCE_TAIL_SIZE != OVPN_NONCE_SIZE);
-	memcpy(dest + 4, nt, OVPN_NONCE_TAIL_SIZE);
+	BUILD_BUG_ON(OVPN_NONCE_WIRE_SIZE + OVPN_NONCE_TAIL_SIZE !=
+		     OVPN_NONCE_SIZE);
+	memcpy(dest + OVPN_NONCE_WIRE_SIZE,
+	       implicit_iv + OVPN_NONCE_WIRE_SIZE, OVPN_NONCE_TAIL_SIZE);
 }
 
 void ovpn_pktid_xmit_init(struct ovpn_pktid_xmit *pid);
-- 
2.56.1



_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
