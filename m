Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE939606A31A
	for <openvpn-devel@archiver.kernel.org>; Mon, 21 Dec 2026 11:21:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=YUWFdeoK;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=WKOR0otx;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=cMwzC68g;
	dkim=neutral header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=vKvBtA5c
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=0xBbRPm9Zx8arxcG3BvGNZIiHipRT2it60E//q2kjeA=; b=YUWFdeoKzgeEVn
	4UGbLzVj9aqSg9t5MQKH5PB5HR461xKHpnd/ENm8i/k9VFdbHUZS/dMDCAISww120XQd7i+/OzN1j
	jYhVjQ58NwKDJvvQLthnDifyHacHRWT9BGemRwCLU4eGcl/9wSDyY+sKeR12x2CJonW94UofUbrob
	R2M=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xfbSo-000000002Fh-2EL7;
	Mon, 21 Dec 2026 11:21:58 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <ralf@mandelbit.com>) id 1xfbSW-000000002BA-07mR
 for openvpn-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 11:21:40 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=O31q5lH5fvKURx1ZBUUyujqkboVChqOAsqHm7/c68DQ=; b=WKOR0otxi+MkTovI88ysQYUVDh
 gHPyLIYL/3G7wV6CLttye2wRRY2motBQxSWZQ2w6YmRNwwW2fec3YMavTAWE/Cg+P3Q5tBMH6zJgI
 /beuZhDvbIrTavMQlq6Av8Ba81vSKLvv6lyQB/6xhHs66ee0qC/ysG2PmvR4KSZe1nHI=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=O31q5lH5fvKURx1ZBUUyujqkboVChqOAsqHm7/c68DQ=; b=cMwzC68g0mNa4Jxx5Swx6E1yMR
 FzV68qWsMJLnfAKNM4e+FIA0CW0P/krDDXCdOaWupo/fBAWV9bFv+jatikg57FeBeteqkaJ7VbI8i
 GJEc8O8xJjWqdqVBSUtAOPmA3silSVT2A16igHD4PNc2MZManCDOYH8f/mJ5wiL8nJD4=;
Received: from mout-b-105.mailbox.org ([195.10.208.50])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xfbSP-000000007wU-4Aix for openvpn-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 11:21:39 +0000
Received: from smtp1.mailbox.org (smtp1.mailbox.org
 [IPv6:2001:67c:2050:b231:465::1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-b-105.mailbox.org (Postfix) with ESMTPS id 4jtG6Z2Jrzz9sBF
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 21 Dec 2026 12:21:26 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
 s=MBO0001; t=1797852086;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=O31q5lH5fvKURx1ZBUUyujqkboVChqOAsqHm7/c68DQ=;
 b=vKvBtA5cVdoeAFhsSS14PMXTWnKaCW/rEUC4vrgejjqSqn3i0pplWBvjtz0JWfSClsHtTF
 PDuL1h9g1TqfyDJdL6ee8SmT7e6ZqdU75UpE1TYEAZrqjtW02PPBmC4bx05Nib1ZFF1t36
 54/4On2APGFqRDkUtaHWyJ0EccqKb3VA5tyECaaiVwSaH/BjpvB2Marc4IUPavEqpa3Npg
 3YqnPNR0I7xFGb4VdN2CHmQqd1w2OK9jyeUl29tEE+GrcRGG6Jg5R/NGUfYqAv2pd9rhmc
 cdREyfVmm76g7pqQNpMslYa0/dQeZwdL1ac3wOzsCOfHDIqyLiWVyURDn32CzA==
Authentication-Results: outgoing_mbo_mout; dkim=none;
 spf=pass (outgoing_mbo_mout: domain of ralf@mandelbit.com designates
 2001:67c:2050:b231:465::1 as permitted sender)
 smtp.mailfrom=ralf@mandelbit.com
From: Ralf Lici <ralf@mandelbit.com>
To: openvpn-devel@lists.sourceforge.net
Date: Mon, 21 Dec 2026 12:21:22 +0100
Message-ID: <9406902d3c4eaa059007a207e8a9bf94850cfab6.1797850903.git.ralf@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797850903.git.ralf@mandelbit.com>
References: <cover.1797850903.git.ralf@mandelbit.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=28964; i=ralf@mandelbit.com;
 h=from:subject:message-id; bh=U/EZB1vTMkU/S67qreHGrNI+XfviIgGSI+LnkE8pbv0=;
 b=owGbwMvMwCV2eVsY21e+FY8ZT6slMWRrcq+4+Ic7yLAmzljRaEarltSX/4eW1t9Xf3nZ6Ob8n
 nM6jC8DOkpZGMS4GGTFFFmmvvr92eXUocoHtRJlMHNYmUCGMHBxCsBE+NQZGb7PPrzYkGN98d8q
 y4O9xg/O+zopf+lZH/aqJe7J88RNdc6MDNf8rBpeVmneUORatlpnUvFWZUHNVXs3z5P7pH9CRVv
 DkgMA
X-Developer-Key: i=ralf@mandelbit.com; a=openpgp;
 fpr=95EAFBF344CAC279E07D1876D3B65606F50EA8E3
X-Rspamd-Queue-Id: 4jtG6Z2Jrzz9sBF
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xfbSP-000000007wU-4Aix
Subject: [Openvpn-devel] [PATCH ovpn net-next v3 13/15] ovpn: rotate epoch
 data keys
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

Epoch keys derive per-epoch AEAD keys. TX must move to a fresh epoch
before the current sequence space or AEAD usage budget is exhausted to
avoid reusing nonces or exceeding the cipher usage limit.

Add TX promotion from the prederived future-key ring. Mandatory
rotations retry encryption with the new key and stop the packet if the
next key cannot be promoted. Optional rotations are requested when TX
crosses a soft limit or RX asks the peer to leave a failing current
decrypt epoch, and the packet that promotes still goes out with the
current key. Record the highest requested TX epoch in the slot so failed
immediate promotions are retried and concurrent requests cannot be lost.

On RX, promote to a future key only after a packet from that epoch has
authenticated. Keep the previous current key as the retiring key because
late packets still arrive from the epoch the peer just left, including
after a multi-epoch jump.

Refill consumed future-key slots in workqueue context, and schedule a
refill again when a needed future key is missing so a failed refill does
not leave the ring empty. Refill work items hold a key-slot reference,
which protects the slot object but not module text. Queue them on the
module-owned ovpn workqueue so no refill work can outlive the module.
A refill loops until the ring is full instead of requeueing itself, as
module cleanup only flushes work queued before the last peer is gone.

When RX observes that the peer has moved forward, ask local TX to follow
so outbound packets signal the peer to leave the old epoch. TX moves one
epoch per packet sent, so a quiet TX never runs past the receive window
of the peer.

A TX catching up on several epochs still sends a single packet per
epoch, so consecutive losses, or a burst that outruns the refill of the
peer's future keys, can leave TX past the receive window of the peer
until the next rekey. This requires the quiet side to send nothing while
the peer moves at least three epochs ahead, which keepalives rule out in
practice.

Userspace cannot see the TX epoch while the data channel is offloaded,
so notify it once when TX is promoted to epoch 0xF000 or later, the
threshold at which OpenVPN starts a renegotiation. TX stops at the last
epoch the peer accepts and keeps using that key until it is exhausted.

Signed-off-by: Ralf Lici <ralf@mandelbit.com>
---
Changes since v2 https://lore.kernel.org/openvpn-devel/4b0a6dab8f86196efb62ff383967f121161ffb1a.1797607706.git.ralf@mandelbit.com/
- Take rx_lock unconditionally for RX promotion, so that an
  authenticated promotion is never skipped. (Sashiko)
- Ratelimit the errors of ovpn_aead_init, which a failing refill can
  repeat. (Sashiko)
- Document the limits of the one-epoch-per-packet TX catch-up in the
  commit message.

Changes since v1 https://lore.kernel.org/openvpn-devel/1be459859a7610a07ec2cd21a7644026025c1b8c.1797593732.git.ralf@mandelbit.com/
- Loop in the refill worker instead of requeueing it, so that module
  cleanup flushes every refill. (Sashiko)

Changes since RFC v2 https://lore.kernel.org/openvpn-devel/cefff8406c2af4caccb09aba655c6d5a1357467f.1782986577.git.ralf@mandelbit.com/
- Move the future-key refill machinery here from 11/15.
- Promote TX one epoch per packet sent, taking the oldest future key.
  RX promotion only records the TX epoch to follow, so a quiet TX never
  runs past the receive window of the peer.
- Send the packet that triggers an optional rotation with the current
  key, and retry encryption only for mandatory rotations.
- Keep the previous current key as the retiring key after multi-epoch
  jumps.
- Reschedule the RX refill when a needed future key is missing.
- Notify userspace once TX reaches epoch 0xF000 and stop at the last
  epoch the peer accepts.
- Request a TX rotation for decrypt failures latched before promotion.
- Drop the unreachable epoch-exhaustion path on RX.
- Retry ovpn_key_ctx_get if the key was replaced during retirement, and
  publish the new key before the old one is killed.
- Fix CONFIG_LOCKDEP=n builds.

Changes since RFC v1 https://lore.kernel.org/openvpn-devel/52f95fd94d4093c784820ecd46e28d0cb1784916.1782919654.git.ralf@mandelbit.com/
- Hoist loop-local declarations to function scope and clarify the
  comment explaining why the TX rotate-request clear race is harmless
  (no functional change).

 drivers/net/ovpn/crypto.h       |  19 ++-
 drivers/net/ovpn/crypto_aead.c  | 200 ++++++++++++++++++++++++++++----
 drivers/net/ovpn/crypto_aead.h  |   3 +
 drivers/net/ovpn/crypto_epoch.h |   4 +
 drivers/net/ovpn/crypto_key.c   | 140 +++++++++++++++++++++-
 drivers/net/ovpn/io.c           | 179 +++++++++++++++++++++++++++-
 6 files changed, 511 insertions(+), 34 deletions(-)

diff --git a/drivers/net/ovpn/crypto.h b/drivers/net/ovpn/crypto.h
index 7af8e2701d3a..b2f0bd3f29f5 100644
--- a/drivers/net/ovpn/crypto.h
+++ b/drivers/net/ovpn/crypto.h
@@ -91,6 +91,10 @@ struct ovpn_crypto_key_slot {
 	unsigned int aad_size;
 	unsigned int payload_offset;
 	unsigned int tail_tag_size;
+	/* highest epoch requested by either the TX or RX path */
+	atomic_t tx_epoch_request;
+	/* userspace was asked to rekey before the epoch space runs out */
+	atomic_t epoch_rekey_notified;
 
 	const char *alg_name;
 	struct ovpn_epoch_key epoch_key_send;
@@ -100,6 +104,9 @@ struct ovpn_crypto_key_slot {
 	struct ovpn_future_keys future_tx_keys;
 	struct ovpn_future_keys future_rx_keys;
 
+	struct work_struct tx_refill;
+	struct work_struct rx_refill;
+
 	/* protects encrypt and future_tx_keys */
 	spinlock_t tx_lock;
 	/* serializes updates to decrypt, retiring_key and future_rx_keys */
@@ -212,9 +219,17 @@ ovpn_key_ctx_get(struct ovpn_key_ctx __rcu **rcu_ptr)
 	struct ovpn_key_ctx *key;
 
 	rcu_read_lock();
+retry:
 	key = rcu_dereference(*rcu_ptr);
-	if (unlikely(key && !percpu_ref_tryget_live_rcu(&key->refcount)))
+	if (unlikely(key && !percpu_ref_tryget_live_rcu(&key->refcount))) {
+		/* The key was replaced while being retired: use the new one.
+		 * Pairs with smp_wmb before the old key is killed.
+		 */
+		smp_rmb();
+		if (key != rcu_access_pointer(*rcu_ptr))
+			goto retry;
 		key = NULL;
+	}
 	rcu_read_unlock();
 
 	return key;
@@ -244,4 +259,6 @@ int ovpn_crypto_config_get(struct ovpn_crypto_state *cs,
 
 bool ovpn_crypto_kill_key(struct ovpn_crypto_state *cs, u8 key_id);
 
+void ovpn_schedule_refill(struct ovpn_crypto_key_slot *ks, bool encrypt);
+
 #endif /* _NET_OVPN_OVPNCRYPTO_H_ */
diff --git a/drivers/net/ovpn/crypto_aead.c b/drivers/net/ovpn/crypto_aead.c
index 3f240b6329be..e3ab562045ad 100644
--- a/drivers/net/ovpn/crypto_aead.c
+++ b/drivers/net/ovpn/crypto_aead.c
@@ -139,17 +139,179 @@ static struct scatterlist *ovpn_aead_crypto_req_sg(struct crypto_aead *aead,
 			     __alignof__(struct scatterlist));
 }
 
+/**
+ * ovpn_aead_advance_encrypt_key - promote TX to the next epoch
+ * @peer: peer using the key slot
+ * @ks: key slot containing TX epoch state
+ * @encrypt: TX key context held by the caller
+ *
+ * Replace @encrypt with the oldest prederived future key, which belongs to the
+ * next epoch, unless another context already replaced it. If another context
+ * is updating TX state or the ring is empty, the caller decides whether to
+ * keep using @encrypt or stop processing the packet. Once TX reaches
+ * OVPN_EPOCH_REKEY_NOTIFY, userspace is asked for fresh key material.
+ *
+ * Return:
+ * - 0 if TX moved past @encrypt,
+ * - -EBUSY if the TX lock is busy,
+ * - -ENOKEY if the future ring is empty.
+ */
+static int ovpn_aead_advance_encrypt_key(struct ovpn_peer *peer,
+					 struct ovpn_crypto_key_slot *ks,
+					 struct ovpn_key_ctx *encrypt)
+{
+	struct ovpn_key_ctx *new_encrypt;
+	struct ovpn_key_ctx __rcu **slot;
+
+	/* concurrent promotion or refill means another context is moving tx */
+	if (unlikely(!spin_trylock_bh(&ks->tx_lock)))
+		return -EBUSY;
+
+	if (unlikely(rcu_access_pointer(ks->encrypt) != encrypt)) {
+		spin_unlock_bh(&ks->tx_lock);
+		return 0;
+	}
+
+	/* refill can lag behind packet processing under pressure */
+	if (unlikely(!ovpn_epoch_future_keys_count(&ks->future_tx_keys))) {
+		spin_unlock_bh(&ks->tx_lock);
+		ovpn_schedule_refill(ks, true);
+		return -ENOKEY;
+	}
+
+	/* the oldest future key belongs to the next epoch */
+	slot = &ks->future_tx_keys.keys[ks->future_tx_keys.tail];
+	new_encrypt = rcu_dereference_protected(*slot,
+						lockdep_is_held(&ks->tx_lock));
+	if (WARN_ON_ONCE(!new_encrypt ||
+			 new_encrypt->epoch != encrypt->epoch + 1)) {
+		spin_unlock_bh(&ks->tx_lock);
+		return -ENOKEY;
+	}
+
+	/* each concrete key carries fresh packet-ID state */
+	RCU_INIT_POINTER(*slot, NULL);
+	rcu_assign_pointer(ks->encrypt, new_encrypt);
+	ks->future_tx_keys.tail = (ks->future_tx_keys.tail + 1) %
+				  OVPN_EPOCH_FUTURE_KEYS_COUNT;
+	ks->future_tx_keys.full = false;
+	spin_unlock_bh(&ks->tx_lock);
+
+	/* order the new key before the old one dies, pairs with smp_rmb in
+	 * ovpn_key_ctx_get
+	 */
+	smp_wmb();
+	ovpn_key_ctx_kill(encrypt);
+
+	ovpn_schedule_refill(ks, true);
+
+	/* userspace cannot see the TX epoch: ask it once for fresh key
+	 * material before the epoch space runs out, or retry with a later
+	 * promotion if sending fails
+	 */
+	if (unlikely(encrypt->epoch + 1 >= OVPN_EPOCH_REKEY_NOTIFY) &&
+	    !atomic_xchg(&ks->epoch_rekey_notified, 1) &&
+	    ovpn_nl_key_swap_notify(peer, ks->key_id))
+		atomic_set(&ks->epoch_rekey_notified, 0);
+
+	return 0;
+}
+
+void ovpn_aead_request_encrypt_epoch(struct ovpn_crypto_key_slot *ks,
+				     unsigned int target_epoch)
+{
+	int requested = atomic_read(&ks->tx_epoch_request);
+
+	/* concurrent requests can only move the target epoch forward */
+	while (requested < target_epoch &&
+	       !atomic_try_cmpxchg_relaxed(&ks->tx_epoch_request, &requested,
+					    target_epoch))
+		;
+}
+
+static int ovpn_aead_encrypt_next_seq(struct ovpn_peer *peer,
+				      struct ovpn_crypto_key_slot *ks,
+				      struct ovpn_key_ctx *encrypt,
+				      unsigned int pkt_len, u64 *seq)
+{
+	unsigned int max_epoch;
+	bool must_rotate = false;
+	bool notify = false;
+	u64 aead_blocks;
+	int ret;
+
+	/* hard packet-ID exhaustion requires fresh key material */
+	ret = ovpn_pktid_xmit_next(&encrypt->pktid_xmit, seq);
+	if (unlikely(ret < 0)) {
+		if (!ks->epoch_format)
+			return ret;
+		must_rotate = true;
+	} else {
+		notify = ret > 0;
+		aead_blocks = ovpn_aead_limit_blocks(ks->cipher_alg,
+						     ks->aad_size, pkt_len);
+		ret = ovpn_key_usage_xmit(&encrypt->xmit_usage,
+					  &ks->xmit_limit, aead_blocks);
+		if (unlikely(ret < 0)) {
+			/* epoch keys rotate at the hard limit */
+			if (!ks->epoch_format)
+				return ret;
+			must_rotate = true;
+		} else {
+			notify |= ret > 0;
+		}
+	}
+
+	if (!ks->epoch_format) {
+		/* notify userspace once when either the packet-ID space or
+		 * AEAD usage limit is crossed, or retry with a later packet if
+		 * sending fails
+		 */
+		if (unlikely(notify) &&
+		    !atomic_read(&encrypt->xmit_rekey_notified) &&
+		    !atomic_xchg(&encrypt->xmit_rekey_notified, 1) &&
+		    ovpn_nl_key_swap_notify(peer, ks->key_id))
+			atomic_set(&encrypt->xmit_rekey_notified, 0);
+		return 0;
+	}
+
+	if (unlikely(must_rotate || notify))
+		ovpn_aead_request_encrypt_epoch(ks, encrypt->epoch + 1);
+
+	if (likely(atomic_read(&ks->tx_epoch_request) <= encrypt->epoch))
+		return 0;
+
+	/* never promote to an epoch the peer rejects because its future keys
+	 * would run past the epoch space: keep the last usable key until it
+	 * is exhausted
+	 */
+	max_epoch = OVPN_MAX_EPOCH - OVPN_EPOCH_FUTURE_KEYS_COUNT - 1;
+	if (unlikely(encrypt->epoch >= max_epoch))
+		return must_rotate ? -ERANGE : 0;
+
+	/* move one epoch per packet, so that each packet lands right after
+	 * the last epoch the peer may have seen
+	 */
+	ret = ovpn_aead_advance_encrypt_key(peer, ks, encrypt);
+	if (unlikely(ret))
+		return must_rotate ? ret : 0;
+
+	/* an exhausted key needs the new one, otherwise send this packet with
+	 * the current key
+	 */
+	return must_rotate ? -EAGAIN : 0;
+}
+
 int ovpn_aead_encrypt(struct ovpn_peer *peer, struct ovpn_crypto_key_slot *ks,
 		      struct sk_buff *skb)
 {
 	unsigned int plaintext_len, payload_sg_len, sg_nents, tag_size;
 	struct ovpn_key_ctx *key = NULL;
-	u64 aead_blocks, pktid, seq;
 	struct aead_request *req;
 	struct sk_buff *trailer;
 	struct scatterlist *sg;
-	bool notify = false;
 	int nfrags, ret;
+	u64 pktid, seq;
 	void *tmp;
 	u32 op;
 	u8 *iv;
@@ -170,6 +332,7 @@ int ovpn_aead_encrypt(struct ovpn_peer *peer, struct ovpn_crypto_key_slot *ks,
 	 *          [ 8B packet ID  ]
 	 */
 
+retry:
 	key = ovpn_key_ctx_get(&ks->encrypt);
 	if (unlikely(!key))
 		return -ENOKEY;
@@ -177,27 +340,16 @@ int ovpn_aead_encrypt(struct ovpn_peer *peer, struct ovpn_crypto_key_slot *ks,
 
 	tag_size = crypto_aead_authsize(key->tfm);
 
-	ret = ovpn_pktid_xmit_next(&key->pktid_xmit, &seq);
+	ret = ovpn_aead_encrypt_next_seq(peer, ks, key, plaintext_len, &seq);
+	if (unlikely(ret == -EAGAIN)) {
+		/* retry with the promoted epoch key */
+		ovpn_skb_cb(skb)->key = NULL;
+		ovpn_key_ctx_put(key);
+		key = NULL;
+		goto retry;
+	}
 	if (unlikely(ret < 0))
 		return ret;
-	notify = ret > 0;
-
-	aead_blocks = ovpn_aead_limit_blocks(ks->cipher_alg, ks->aad_size,
-					     plaintext_len);
-	ret = ovpn_key_usage_xmit(&key->xmit_usage, &ks->xmit_limit,
-				  aead_blocks);
-	if (unlikely(ret < 0))
-		return ret;
-	notify |= ret > 0;
-
-	/* notify userspace once when either the packet-ID space or AEAD usage
-	 * limit is crossed, or retry with a later packet if sending fails
-	 */
-	if (unlikely(notify) && !ks->epoch_format &&
-	    !atomic_read(&key->xmit_rekey_notified) &&
-	    !atomic_xchg(&key->xmit_rekey_notified, 1) &&
-	    ovpn_nl_key_swap_notify(peer, ks->key_id))
-		atomic_set(&key->xmit_rekey_notified, 0);
 
 	/* check that there's enough headroom in the skb for packet
 	 * encapsulation
@@ -402,8 +554,12 @@ int ovpn_aead_decrypt(struct ovpn_peer *peer, struct ovpn_crypto_key_slot *ks,
 	pkt_seq = ovpn_pktid_read(skb->data + OVPN_OPCODE_SIZE,
 				  ks->epoch_format, &pkt_epoch);
 	key = ovpn_aead_decrypt_key(ks, pkt_epoch);
-	if (IS_ERR(key))
+	if (IS_ERR(key)) {
+		/* an in-window future key is missing until refill catches up */
+		if (PTR_ERR(key) == -ENOKEY && ks->epoch_format)
+			ovpn_schedule_refill(ks, false);
 		return PTR_ERR(key);
+	}
 	ovpn_skb_cb(skb)->key = key;
 
 	if (unlikely(ovpn_aead_decrypt_failure_exceeded(key)))
diff --git a/drivers/net/ovpn/crypto_aead.h b/drivers/net/ovpn/crypto_aead.h
index 4f83a3aa37fd..3b8f0fd7fa4d 100644
--- a/drivers/net/ovpn/crypto_aead.h
+++ b/drivers/net/ovpn/crypto_aead.h
@@ -15,6 +15,9 @@
 #include <asm/types.h>
 #include <linux/skbuff.h>
 
+void ovpn_aead_request_encrypt_epoch(struct ovpn_crypto_key_slot *ks,
+				     unsigned int target_epoch);
+
 int ovpn_aead_encrypt(struct ovpn_peer *peer, struct ovpn_crypto_key_slot *ks,
 		      struct sk_buff *skb);
 int ovpn_aead_decrypt(struct ovpn_peer *peer, struct ovpn_crypto_key_slot *ks,
diff --git a/drivers/net/ovpn/crypto_epoch.h b/drivers/net/ovpn/crypto_epoch.h
index fffc4cc3c6b8..ec7b6c7faae7 100644
--- a/drivers/net/ovpn/crypto_epoch.h
+++ b/drivers/net/ovpn/crypto_epoch.h
@@ -19,6 +19,10 @@
 #define OVPN_EPOCH_PRK_SIZE 32
 #define OVPN_MAX_EPOCH U16_MAX
 #define OVPN_EPOCH_FUTURE_KEYS_COUNT 2
+/* ask userspace for a rekey when the TX epoch approaches the 16-bit limit,
+ * same threshold as OpenVPN userspace
+ */
+#define OVPN_EPOCH_REKEY_NOTIFY 0xF000
 
 struct ovpn_key_ctx;
 
diff --git a/drivers/net/ovpn/crypto_key.c b/drivers/net/ovpn/crypto_key.c
index fb4ff9b864fd..422dd5d89ecb 100644
--- a/drivers/net/ovpn/crypto_key.c
+++ b/drivers/net/ovpn/crypto_key.c
@@ -32,22 +32,23 @@ static struct crypto_aead *ovpn_aead_init(const char *title,
 	aead = crypto_alloc_aead(alg_name, 0, 0);
 	if (IS_ERR(aead)) {
 		ret = PTR_ERR(aead);
-		pr_err("%s crypto_alloc_aead failed, err=%d\n", title, ret);
+		pr_err_ratelimited("%s crypto_alloc_aead failed, err=%d\n",
+				   title, ret);
 		aead = NULL;
 		goto error;
 	}
 
 	ret = crypto_aead_setkey(aead, key, keylen);
 	if (ret) {
-		pr_err("%s crypto_aead_setkey size=%u failed, err=%d\n", title,
-		       keylen, ret);
+		pr_err_ratelimited("%s crypto_aead_setkey size=%u failed, err=%d\n",
+				   title, keylen, ret);
 		goto error;
 	}
 
 	ret = crypto_aead_setauthsize(aead, OVPN_AEAD_TAG_SIZE);
 	if (ret) {
-		pr_err("%s crypto_aead_setauthsize failed, err=%d\n", title,
-		       ret);
+		pr_err_ratelimited("%s crypto_aead_setauthsize failed, err=%d\n",
+				   title, ret);
 		goto error;
 	}
 
@@ -57,7 +58,8 @@ static struct crypto_aead *ovpn_aead_init(const char *title,
 	 * expect this.
 	 */
 	if (crypto_aead_ivsize(aead) != OVPN_NONCE_SIZE) {
-		pr_err("%s IV size must be %d\n", title, OVPN_NONCE_SIZE);
+		pr_err_ratelimited("%s IV size must be %d\n", title,
+				   OVPN_NONCE_SIZE);
 		ret = -EINVAL;
 		goto error;
 	}
@@ -290,6 +292,130 @@ static int ovpn_epoch_init_future_keys(bool encrypt, const char *alg_name,
 	return ret;
 }
 
+void ovpn_schedule_refill(struct ovpn_crypto_key_slot *ks, bool encrypt)
+{
+	struct work_struct *work = encrypt ? &ks->tx_refill : &ks->rx_refill;
+
+	if (!ovpn_crypto_key_slot_hold(ks))
+		return;
+
+	if (!queue_work(ovpn_wq, work))
+		ovpn_crypto_key_slot_put(ks);
+}
+
+static void ovpn_refill_future_buffer(struct ovpn_crypto_key_slot *ks,
+				      bool encrypt)
+{
+	struct ovpn_key_ctx *new_futures[OVPN_EPOCH_FUTURE_KEYS_COUNT];
+	struct ovpn_key_ctx *old_futures[OVPN_EPOCH_FUTURE_KEYS_COUNT];
+	u16 replaced = 0, created = 0, free_slots, i;
+	struct ovpn_future_keys *future_keys;
+	struct ovpn_epoch_key *epoch_key;
+	struct ovpn_epoch_key scratch_key;
+	struct ovpn_key_ctx __rcu **slot;
+	/* selected tx/rx future-key ring lock */
+	spinlock_t *lock;
+	bool full;
+
+	/* select the tx or rx future-key state */
+	if (encrypt) {
+		future_keys = &ks->future_tx_keys;
+		epoch_key = &ks->epoch_key_send;
+		lock = &ks->tx_lock;
+	} else {
+		future_keys = &ks->future_rx_keys;
+		epoch_key = &ks->epoch_key_recv;
+		lock = &ks->rx_lock;
+	}
+
+again:
+	/* calculate how many keys are needed to refill the ring */
+	spin_lock_bh(lock);
+	free_slots = OVPN_EPOCH_FUTURE_KEYS_COUNT -
+		     ovpn_epoch_future_keys_count(future_keys);
+	spin_unlock_bh(lock);
+
+	if (!free_slots)
+		return;
+
+	/* derive new keys without holding the ring lock, advancing a copy of
+	 * the PRK so the slot only moves forward once all keys exist
+	 */
+	scratch_key = *epoch_key;
+	for (created = 0; created < free_slots; created++) {
+		if (ovpn_epoch_iterate(&scratch_key))
+			goto err;
+
+		new_futures[created] =
+			ovpn_key_ctx_create_epoch(encrypt, ks->alg_name,
+						  &scratch_key);
+		if (IS_ERR(new_futures[created]))
+			goto err;
+	}
+
+	*epoch_key = scratch_key;
+	memzero_explicit(&scratch_key, sizeof(scratch_key));
+
+	/* insert generated keys under the selected ring lock */
+	spin_lock_bh(lock);
+	if (!encrypt)
+		write_seqcount_begin(&ks->rx_seqcount);
+	for (replaced = 0; replaced < created; replaced++) {
+		if (WARN_ON_ONCE(future_keys->full))
+			break;
+
+		/* the ring remains monotonic and consecutive */
+		slot = &future_keys->keys[future_keys->head];
+		old_futures[replaced] =
+			rcu_dereference_protected(*slot, lockdep_is_held(lock));
+		rcu_assign_pointer(*slot, new_futures[replaced]);
+		future_keys->head = (future_keys->head + 1) %
+				    OVPN_EPOCH_FUTURE_KEYS_COUNT;
+		if (future_keys->head == future_keys->tail)
+			future_keys->full = true;
+	}
+	full = future_keys->full;
+	if (!encrypt)
+		write_seqcount_end(&ks->rx_seqcount);
+	spin_unlock_bh(lock);
+
+	for (i = 0; i < replaced; i++) {
+		if (old_futures[i])
+			ovpn_key_ctx_kill(old_futures[i]);
+	}
+	for (i = replaced; i < created; i++)
+		ovpn_key_ctx_destroy(new_futures[i]);
+
+	/* keep refilling until the ring is full */
+	if (!full)
+		goto again;
+
+	return;
+
+err:
+	for (i = 0; i < created; i++)
+		ovpn_key_ctx_destroy(new_futures[i]);
+	memzero_explicit(&scratch_key, sizeof(scratch_key));
+}
+
+static void ovpn_refill_future_buffer_tx(struct work_struct *work)
+{
+	struct ovpn_crypto_key_slot *ks;
+
+	ks = container_of(work, struct ovpn_crypto_key_slot, tx_refill);
+	ovpn_refill_future_buffer(ks, true);
+	ovpn_crypto_key_slot_put(ks);
+}
+
+static void ovpn_refill_future_buffer_rx(struct work_struct *work)
+{
+	struct ovpn_crypto_key_slot *ks;
+
+	ks = container_of(work, struct ovpn_crypto_key_slot, rx_refill);
+	ovpn_refill_future_buffer(ks, false);
+	ovpn_crypto_key_slot_put(ks);
+}
+
 static void ovpn_crypto_key_slot_free_state(struct ovpn_crypto_key_slot *ks)
 {
 	memzero_explicit(&ks->epoch_key_send, sizeof(ks->epoch_key_send));
@@ -395,6 +521,8 @@ ovpn_crypto_key_slot_new(const struct ovpn_key_config *kc)
 	spin_lock_init(&ks->tx_lock);
 	spin_lock_init(&ks->rx_lock);
 	seqcount_spinlock_init(&ks->rx_seqcount, &ks->rx_lock);
+	INIT_WORK(&ks->tx_refill, ovpn_refill_future_buffer_tx);
+	INIT_WORK(&ks->rx_refill, ovpn_refill_future_buffer_rx);
 	ks->key_id = kc->key_id;
 	ks->cipher_alg = kc->cipher_alg;
 	ks->alg_name = alg_name;
diff --git a/drivers/net/ovpn/io.c b/drivers/net/ovpn/io.c
index 4d6502c4f93e..e471046b7cda 100644
--- a/drivers/net/ovpn/io.c
+++ b/drivers/net/ovpn/io.c
@@ -105,6 +105,169 @@ static void ovpn_netdev_write(struct ovpn_peer *peer, struct sk_buff *skb)
 	local_bh_enable();
 }
 
+static void ovpn_rx_request_tx_rotation(struct ovpn_crypto_key_slot *ks,
+					const struct ovpn_key_ctx *decrypt)
+{
+	struct ovpn_key_ctx *current_decrypt, *encrypt;
+
+	rcu_read_lock();
+	current_decrypt = rcu_dereference(ks->decrypt);
+	encrypt = rcu_dereference(ks->encrypt);
+	/* only current rx key usage can ask the peer to move forward */
+	if (decrypt == current_decrypt &&
+	    (!encrypt || decrypt->epoch >= encrypt->epoch))
+		ovpn_aead_request_encrypt_epoch(ks, decrypt->epoch + 1);
+	rcu_read_unlock();
+}
+
+/**
+ * ovpn_advance_decrypt_key - promote RX to a target epoch
+ * @ks: key slot containing RX epoch state
+ * @target_epoch: authenticated epoch to promote RX to
+ *
+ * RX promotion consumes future keys up to @target_epoch, keeps the previous
+ * current key as retiring key for reordered packets, and schedules refill for
+ * the consumed future-key slots. Local TX is asked to follow, one epoch per
+ * packet sent.
+ *
+ * Return: 0 on success, -EALREADY if RX is already at or beyond @target_epoch,
+ * or -EINVAL if the future ring cannot provide @target_epoch.
+ */
+static int ovpn_advance_decrypt_key(struct ovpn_crypto_key_slot *ks,
+				    u16 target_epoch)
+{
+	u16 stale_count = 0, advance, count, index, stale_index, i;
+	struct ovpn_key_ctx *stale[OVPN_EPOCH_FUTURE_KEYS_COUNT];
+	struct ovpn_key_ctx *old_decrypt, *new_decrypt, *future;
+	struct ovpn_key_ctx *old_retiring;
+	struct ovpn_key_ctx __rcu **slot;
+
+	spin_lock_bh(&ks->rx_lock);
+
+	old_retiring = rcu_dereference_protected(ks->retiring_key,
+						 lockdep_is_held(&ks->rx_lock));
+	old_decrypt = rcu_dereference_protected(ks->decrypt,
+						lockdep_is_held(&ks->rx_lock));
+	/* current decrypt key is always installed while the slot is alive */
+	if (unlikely(target_epoch <= old_decrypt->epoch)) {
+		spin_unlock_bh(&ks->rx_lock);
+		return -EALREADY;
+	}
+
+	count = ovpn_epoch_future_keys_count(&ks->future_rx_keys);
+	advance = target_epoch - old_decrypt->epoch;
+	/* authenticated epoch must be available in the future ring */
+	if (unlikely(count < advance)) {
+		spin_unlock_bh(&ks->rx_lock);
+		return -EINVAL;
+	}
+
+	/* get the authenticated future key from the ring */
+	index = (ks->future_rx_keys.tail + advance - 1) %
+		OVPN_EPOCH_FUTURE_KEYS_COUNT;
+	slot = &ks->future_rx_keys.keys[index];
+	new_decrypt = rcu_dereference_protected(*slot,
+						lockdep_is_held(&ks->rx_lock));
+	if (WARN_ON_ONCE(!new_decrypt ||
+			 new_decrypt->epoch != target_epoch)) {
+		spin_unlock_bh(&ks->rx_lock);
+		return -EINVAL;
+	}
+
+	write_seqcount_begin(&ks->rx_seqcount);
+	for (i = 0; i < advance; i++) {
+		/* drop skipped future keys when advancing past them */
+		stale_index = (ks->future_rx_keys.tail + i) %
+			      OVPN_EPOCH_FUTURE_KEYS_COUNT;
+		slot = &ks->future_rx_keys.keys[stale_index];
+		future = rcu_replace_pointer(*slot, NULL,
+					     lockdep_is_held(&ks->rx_lock));
+		if (future != new_decrypt)
+			stale[stale_count++] = future;
+	}
+
+	/* late packets after a jump come from the old current epoch */
+	rcu_assign_pointer(ks->retiring_key, old_decrypt);
+	rcu_assign_pointer(ks->decrypt, new_decrypt);
+	WRITE_ONCE(ks->future_rx_keys.tail,
+		   (ks->future_rx_keys.tail + advance) %
+		   OVPN_EPOCH_FUTURE_KEYS_COUNT);
+	ks->future_rx_keys.full = false;
+	write_seqcount_end(&ks->rx_seqcount);
+	spin_unlock_bh(&ks->rx_lock);
+
+	ovpn_schedule_refill(ks, false);
+	/* order the new keys before the old ones die, pairs with smp_rmb in
+	 * ovpn_key_ctx_get
+	 */
+	smp_wmb();
+	if (old_retiring)
+		ovpn_key_ctx_kill(old_retiring);
+	for (i = 0; i < stale_count; i++)
+		ovpn_key_ctx_kill(stale[i]);
+
+	/* tx follows the peer one epoch per packet sent, so that a quiet tx
+	 * never runs past the peer's receive window
+	 */
+	ovpn_aead_request_encrypt_epoch(ks, target_epoch);
+
+	return 0;
+}
+
+/**
+ * ovpn_check_rotate_keys - promote RX after authenticating a future epoch
+ * @peer: peer that supplied the authenticated packet
+ * @ks: key slot containing RX epoch state
+ * @decrypt: key that authenticated the packet
+ *
+ * Current and retiring keys do not move RX state. A future key is promoted only
+ * after authentication has completed, which prevents unauthenticated packets
+ * from forcing epoch advancement.
+ */
+static void ovpn_check_rotate_keys(struct ovpn_peer *peer,
+				   struct ovpn_crypto_key_slot *ks,
+				   struct ovpn_key_ctx *decrypt)
+{
+	struct ovpn_key_ctx *current_decrypt;
+	u16 current_epoch;
+	int ret;
+
+	if (!ks->epoch_format)
+		return;
+
+	/* current key means no promotion is needed */
+	current_decrypt = rcu_access_pointer(ks->decrypt);
+	if (likely(decrypt == current_decrypt))
+		return;
+
+	/* reading the epoch needs no reference because a context is freed only
+	 * after the RCU readers that could have seen it have completed
+	 */
+	rcu_read_lock();
+	current_epoch = rcu_dereference(ks->decrypt)->epoch;
+	rcu_read_unlock();
+	/* retiring or older packets do not move rx forward */
+	if (likely(decrypt->epoch <= current_epoch))
+		return;
+
+	/* a future key is promoted only after successful authentication */
+	ret = ovpn_advance_decrypt_key(ks, decrypt->epoch);
+	if (unlikely(ret == -EALREADY))
+		return;
+	if (unlikely(ret)) {
+		net_warn_ratelimited("%s: decrypt: cannot advance key to epoch %u\n",
+				     netdev_name(peer->ovpn->dev),
+				     decrypt->epoch);
+		return;
+	}
+
+	/* failures latched while the key was in the future ring still ask
+	 * the peer to leave its epoch
+	 */
+	if (unlikely(atomic_read(&decrypt->decrypt_failure_notified)))
+		ovpn_rx_request_tx_rotation(ks, decrypt);
+}
+
 void ovpn_decrypt_post(void *data, int ret)
 {
 	struct ovpn_pktid_recv *pktid_recv;
@@ -133,11 +296,15 @@ void ovpn_decrypt_post(void *data, int ret)
 	kfree(ovpn_skb_cb(skb)->crypto_tmp);
 
 	if (unlikely(ret == -EBADMSG)) {
-		/* retry with a later failure if sending fails */
-		if (key && unlikely(ovpn_aead_decrypt_failure_record(key)) &&
-		    !ks->epoch_format &&
-		    ovpn_nl_key_swap_notify(peer, ks->key_id))
-			atomic_set(&key->decrypt_failure_notified, 0);
+		if (key && unlikely(ovpn_aead_decrypt_failure_record(key))) {
+			/* epoch keys ask the peer to rotate; direct keys retry
+			 * with a later failure if sending fails
+			 */
+			if (ks->epoch_format)
+				ovpn_rx_request_tx_rotation(ks, key);
+			else if (ovpn_nl_key_swap_notify(peer, ks->key_id))
+				atomic_set(&key->decrypt_failure_notified, 0);
+		}
 		goto drop;
 	}
 
@@ -159,6 +326,8 @@ void ovpn_decrypt_post(void *data, int ret)
 		goto drop;
 	}
 
+	ovpn_check_rotate_keys(peer, ks, key);
+
 	/* drop the epoch-format tail tag */
 	if (ks->tail_tag_size &&
 	    unlikely(pskb_trim(skb, skb->len - ks->tail_tag_size)))
-- 
2.56.1



_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
