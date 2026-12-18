Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 895A0606A32E
	for <openvpn-devel@archiver.kernel.org>; Fri, 18 Dec 2026 15:36:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=IxfP6Zhc;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=X0iiAx9F;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=B0hsDfuV;
	dkim=neutral header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=kVWB6Ocr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=RdrtAQEHj/gxGi/e1kDetQlVErEMfMzGTEAcn6EqkQ0=; b=IxfP6ZhcAZhP8e
	3WcZ/rH8e0XE9KSLSBXuiL2WF/2CCHQt7mOxv84l4sKLs8T2ee2+vX4omvA2NiHRJhyVF1JEAZUOr
	QC2AxCzSFu6Y/cLPzrXmghhJabYAkGJyWq4v0gaXty8Zzj3qGcxTc9AH1vEERovYulTr8iN/n4R93
	iHY=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xea0d-00000000117-0y97;
	Fri, 18 Dec 2026 15:36:39 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <ralf@mandelbit.com>) id 1xea0a-0000000010j-0ttm
 for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 15:36:36 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=5hVxPgPLFosHbQiVqHEZyQ/Ee8qON7jdhfQoYzpk3BU=; b=X0iiAx9FvxMjNq9sLvD0fbaKCL
 E+elhHyDdr4jM5SPC1jaRkb19YGUycFvEybh1zOPpCIl+d2z0FiAp1tPWKRhJ+64AGAUMNskY7Yt1
 5TghAmUrKcd9zHlWFatSjPdbJchrFG0K6NWsY1wPguhVGQhJnsTb63YUBShF1NLhBtSU=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=5hVxPgPLFosHbQiVqHEZyQ/Ee8qON7jdhfQoYzpk3BU=; b=B0hsDfuVC03k0qvrM8nVDHRYIO
 Y+mkUwPwWJ6o73UNF5UgFi/spjaHiVQikMLn4kckzTP1u1gbZwbLYpdf0X5240Q4dbFseXOJFpptJ
 7RpchmxugZ2J4G/E1A74T3jihEVlyq69tCNiIKDb5timFVh7fnYZpZH/9KSwHtwCcHt0=;
Received: from mout-b-110.mailbox.org ([195.10.208.55])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xea0Y-000000001t4-0n9P for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 15:36:36 +0000
Received: from smtp2.mailbox.org (smtp2.mailbox.org
 [IPv6:2001:67c:2050:b231:465::2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-b-110.mailbox.org (Postfix) with ESMTPS id 4jrWwB2lZWzNldY
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 18 Dec 2026 16:36:26 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
 s=MBO0001; t=1797608186;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=5hVxPgPLFosHbQiVqHEZyQ/Ee8qON7jdhfQoYzpk3BU=;
 b=kVWB6OcrCGz+anT/mLjUrKsBxNS1x+SCT08TzfyKK2UB/7JXzz6hjusDnJuDPmf55PfyeE
 bbqM5KYvDL93vBf38UNVfWVU9PUzlYDcMPZqhItKTgqbGnW2be1xusuwgeEEFGtWpgXI/J
 CQdpzYR72UQkPkPtvLkb+ZUsiAlRuj7NrTBTnge+DyWTrG0gNX4K7yIaE0+DWvEfkKaOO1
 KcQte67R8McxzniTD1iy6QeSq00fjp/hZpILZz5CWdjQefig5YP3/6cIjmYWeZQMXamlUF
 ptcHwlEk53nH+C7vPQGpSwr0O/Kla07Jwy4wdXwI/WWyafRecFO+nVk//XjLfw==
Authentication-Results: outgoing_mbo_mout; dkim=none;
 spf=pass (outgoing_mbo_mout: domain of ralf@mandelbit.com designates
 2001:67c:2050:b231:465::2 as permitted sender)
 smtp.mailfrom=ralf@mandelbit.com
From: Ralf Lici <ralf@mandelbit.com>
To: openvpn-devel@lists.sourceforge.net
Date: Fri, 18 Dec 2026 16:36:02 +0100
Message-ID: <7aef7d860a58c8cd19fedac8ad19daf2f0808549.1797607706.git.ralf@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797607706.git.ralf@mandelbit.com>
References: <cover.1797607706.git.ralf@mandelbit.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Rspamd-Queue-Id: 4jrWwB2lZWzNldY
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xea0Y-000000001t4-0n9P
Subject: [Openvpn-devel] [PATCH ovpn net-next v2 09/15] ovpn: allocate
 replay state after authentication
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
X-Spam-Status: No, score=-18.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The replay window dominates struct ovpn_key_ctx even though TX keys
never use it and RX keys do not need it until they successfully
authenticate a packet. Store the TX packet-ID state directly and
allocate RX replay state on its first authenticated use.

Concurrent crypto completions may attempt the first allocation
simultaneously. Use cmpxchg to install one replay state and discard the
losing allocation. If allocation fails, drop the packet and allow a
later packet to retry.

With x86_64 defconfig, pahole reports that struct ovpn_key_ctx shrinks
from 448 to 192 bytes. The separately allocated replay state is 312
bytes. An active RX key therefore uses 504 bytes across the two objects
before allocator overhead, while TX keys and unused RX keys avoid the
replay-state allocation entirely.

This becomes more significant with the prederived epoch keys added later
in this series, since future RX keys that never authenticate traffic do
not allocate a replay window.

Signed-off-by: Ralf Lici <ralf@mandelbit.com>
---
Changes since v1 https://lore.kernel.org/openvpn-devel/2d6c39ac14abadb6fe2cb859c3ab558ec81dc811.1797593732.git.ralf@mandelbit.com/
- Update the struct size quoted in the commit message.

New since RFC v2.

 drivers/net/ovpn/crypto.h      |  8 +++---
 drivers/net/ovpn/crypto_aead.c |  2 +-
 drivers/net/ovpn/crypto_key.c  | 50 +++++++++++++++++++++++++++++-----
 drivers/net/ovpn/io.c          |  8 +++++-
 4 files changed, 55 insertions(+), 13 deletions(-)

diff --git a/drivers/net/ovpn/crypto.h b/drivers/net/ovpn/crypto.h
index 116cd42e2608..ad1b28f2dabf 100644
--- a/drivers/net/ovpn/crypto.h
+++ b/drivers/net/ovpn/crypto.h
@@ -47,10 +47,9 @@ struct ovpn_key_ctx {
 	u8 implicit_iv[OVPN_NONCE_SIZE];
 	/* taken for every packet, keep it in the cacheline of tfm */
 	struct percpu_ref refcount;
-	union {
-		struct ovpn_pktid_recv recv;
-		struct ovpn_pktid_xmit xmit;
-	} pid ____cacheline_aligned_in_smp;
+	struct ovpn_pktid_xmit pktid_xmit ____cacheline_aligned_in_smp;
+	/* allocated after an RX key first authenticates a packet */
+	struct ovpn_pktid_recv *pktid_recv;
 	atomic64_t xmit_usage;
 	/* whether userspace was notified that TX should rekey */
 	atomic_t xmit_rekey_notified;
@@ -183,6 +182,7 @@ ovpn_key_ctx_get(struct ovpn_key_ctx __rcu **rcu_ptr)
 }
 
 void ovpn_crypto_key_slot_kill_contexts(struct ovpn_crypto_key_slot *ks);
+struct ovpn_pktid_recv *ovpn_key_ctx_replay_state(struct ovpn_key_ctx *key);
 
 int ovpn_crypto_state_reset(struct ovpn_crypto_state *cs,
 			    const struct ovpn_peer_key_reset *pkr);
diff --git a/drivers/net/ovpn/crypto_aead.c b/drivers/net/ovpn/crypto_aead.c
index a94e70b1812e..483f2426c7d1 100644
--- a/drivers/net/ovpn/crypto_aead.c
+++ b/drivers/net/ovpn/crypto_aead.c
@@ -225,7 +225,7 @@ int ovpn_aead_encrypt(struct ovpn_peer *peer, struct ovpn_crypto_key_slot *ks,
 	/* obtain packet ID, which is used both as a first
 	 * 4 bytes of nonce and last 4 bytes of associated data.
 	 */
-	ret = ovpn_pktid_xmit_next(&key->pid.xmit, &pktid);
+	ret = ovpn_pktid_xmit_next(&key->pktid_xmit, &pktid);
 	if (unlikely(ret < 0))
 		return ret;
 	notify = ret > 0;
diff --git a/drivers/net/ovpn/crypto_key.c b/drivers/net/ovpn/crypto_key.c
index 89f82ae10851..16b2d8c9c78e 100644
--- a/drivers/net/ovpn/crypto_key.c
+++ b/drivers/net/ovpn/crypto_key.c
@@ -75,8 +75,9 @@ static struct crypto_aead *ovpn_aead_init(const char *title,
 	return ERR_PTR(ret);
 }
 
-static void ovpn_key_ctx_free_crypto(struct ovpn_key_ctx *key)
+static void ovpn_key_ctx_free_state(struct ovpn_key_ctx *key)
 {
+	kfree(key->pktid_recv);
 	if (key->tfm)
 		crypto_free_aead(key->tfm);
 	memzero_explicit(key->implicit_iv, sizeof(key->implicit_iv));
@@ -87,7 +88,7 @@ static void ovpn_key_ctx_free(struct ovpn_key_ctx *key)
 	if (!key)
 		return;
 
-	ovpn_key_ctx_free_crypto(key);
+	ovpn_key_ctx_free_state(key);
 	kfree(key);
 }
 
@@ -99,7 +100,7 @@ static void ovpn_key_ctx_free_work(struct work_struct *work)
 	/* the context may have been replaced independently of its key slot */
 	cond_synchronize_rcu(key->rcu_state);
 	percpu_ref_exit(&key->refcount);
-	ovpn_key_ctx_free_crypto(key);
+	ovpn_key_ctx_free_state(key);
 	kfree(key);
 }
 
@@ -111,6 +112,43 @@ static void ovpn_key_ctx_release(struct percpu_ref *ref)
 	queue_work(ovpn_wq, &key->free_work);
 }
 
+/**
+ * ovpn_key_ctx_replay_state - return replay state for an authenticated packet
+ * @key: receive key context that authenticated the packet
+ *
+ * Replay state is allocated only after a receive key authenticates traffic.
+ * Concurrent completions can reach this function for the same key, so only
+ * the first allocation is installed and the others are discarded.
+ *
+ * Return: replay state on success or NULL if allocation failed
+ */
+struct ovpn_pktid_recv *ovpn_key_ctx_replay_state(struct ovpn_key_ctx *key)
+{
+	struct ovpn_pktid_recv *new, *recv;
+
+	/* pairs with the cmpxchg below */
+	recv = READ_ONCE(key->pktid_recv);
+	if (likely(recv))
+		return recv;
+
+	/* this key has no replay state yet so allocate it now */
+	new = kmalloc_obj(*new, GFP_ATOMIC | __GFP_NOWARN);
+	if (unlikely(!new))
+		return NULL;
+
+	ovpn_pktid_recv_init(new);
+	/* another completion may have installed state while this one
+	 * allocated
+	 */
+	recv = cmpxchg(&key->pktid_recv, NULL, new);
+	if (recv)
+		kfree(new);
+	else
+		recv = new;
+
+	return recv;
+}
+
 static struct ovpn_key_ctx *
 ovpn_key_ctx_new(const char *title, const char *alg_name,
 		 const struct ovpn_key_direction *dir, bool encrypt)
@@ -139,11 +177,9 @@ ovpn_key_ctx_new(const char *title, const char *alg_name,
 	       dir->nonce_tail_size);
 
 	INIT_WORK(&key->free_work, ovpn_key_ctx_free_work);
-	/* initialize only the packet ID direction this context owns */
+	/* RX replay state is allocated on first authenticated use */
 	if (encrypt)
-		ovpn_pktid_xmit_init(&key->pid.xmit);
-	else
-		ovpn_pktid_recv_init(&key->pid.recv);
+		ovpn_pktid_xmit_init(&key->pktid_xmit);
 
 	ret = percpu_ref_init(&key->refcount, ovpn_key_ctx_release, 0,
 			      GFP_KERNEL);
diff --git a/drivers/net/ovpn/io.c b/drivers/net/ovpn/io.c
index 33aa5ace61a8..13ee3d4636c6 100644
--- a/drivers/net/ovpn/io.c
+++ b/drivers/net/ovpn/io.c
@@ -107,6 +107,7 @@ static void ovpn_netdev_write(struct ovpn_peer *peer, struct sk_buff *skb)
 
 void ovpn_decrypt_post(void *data, int ret)
 {
+	struct ovpn_pktid_recv *pktid_recv;
 	struct ovpn_crypto_key_slot *ks;
 	unsigned int payload_offset = 0;
 	struct sk_buff *skb = data;
@@ -141,9 +142,14 @@ void ovpn_decrypt_post(void *data, int ret)
 	if (unlikely(ret < 0))
 		goto drop;
 
+	/* retrieve or allocate the replay state */
+	pktid_recv = ovpn_key_ctx_replay_state(key);
+	if (unlikely(!pktid_recv))
+		goto drop;
+
 	/* PID sits after the op */
 	pid = (__force __be32 *)(skb->data + OVPN_AEAD_DIRECT_PKTID_OFFSET);
-	ret = ovpn_pktid_recv(&key->pid.recv, ntohl(*pid), 0);
+	ret = ovpn_pktid_recv(pktid_recv, ntohl(*pid), 0);
 	if (unlikely(ret < 0)) {
 		net_err_ratelimited("%s: PKT ID RX error for peer %u: %d\n",
 				    netdev_name(peer->ovpn->dev), peer->id,
-- 
2.56.1



_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
