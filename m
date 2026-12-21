Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56CDB606A33A
	for <openvpn-devel@archiver.kernel.org>; Mon, 21 Dec 2026 11:21:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=cicxKmVl;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=IT+cUZsj;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Qi+JV37Z;
	dkim=neutral header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=Uw75u/66
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=4BovpvJL/ves00Si9QlYBWx0lCTN/fBFthzsHgDn1bY=; b=cicxKmVlLc1Usc
	uN30RlRc+E/CH7Scd5vMF6MYj+cfNY6G4mUH8nh7XbuB/TdM0kIZnSn9MpnsXm/+xHxvehbpLTWcJ
	HSCW+RcFTaayq97XluKkP+V4qCVbNo/TXuxdlKHNTV9+cF7xtMf5nQV+u8uUst3bXd4Va4ltiD2AU
	V9o=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xfbSU-000000002AM-0CtX;
	Mon, 21 Dec 2026 11:21:38 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <ralf@mandelbit.com>) id 1xfbSS-0000000029s-21Ju
 for openvpn-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 11:21:36 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=i2p87nWVXJtJ5GlV5HtbVHCzu5/qBNkPI7hb+71JUgI=; b=IT+cUZsjhAnlZj9d7NKlc2YIJF
 aiCfpfF6i84jQD73V7mM0Vr0mYmrmm3QpKe5a41gHZcLGsZeUOGBz8TBKKdZKSu+8SjtQ5CS4oRhH
 vLFI4Faz5DBDl6jWO12suMyEfk1Jyv6aaOCNr4HScwkVicsbC1GBHXlncDkVqkQBolEQ=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=i2p87nWVXJtJ5GlV5HtbVHCzu5/qBNkPI7hb+71JUgI=; b=Qi+JV37ZYBVnm7ILIxq5RUzmpM
 Zu7a1lDCLIoqMFanPZILHn2kD+Drk1lKtO/Dxwc90lqFmMP6IL4DXhav4P9n80g7nTiCGEbmtSjuU
 oXnjRyJzN7OUkXsyVLiprvZQ2x3xWFQbw/6N3uWftT6rLq30JyN+sJzNywPrS4RgNfe4=;
Received: from mout-b-206.mailbox.org ([195.10.208.51])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xfbSO-000000007DX-0O1g for openvpn-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 11:21:36 +0000
Received: from smtp1.mailbox.org (smtp1.mailbox.org
 [IPv6:2001:67c:2050:b231:465::1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-b-206.mailbox.org (Postfix) with ESMTPS id 4jtG6X18jWzH3
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 21 Dec 2026 12:21:24 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
 s=MBO0001; t=1797852084;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=i2p87nWVXJtJ5GlV5HtbVHCzu5/qBNkPI7hb+71JUgI=;
 b=Uw75u/66A6Ad+o/D2EzHQd90UeqZZxOnRhon0Bf3285DXGgWJU2099gx/hzH4v7FRIhrNo
 N8HTqgYFLo+D6l8acLWRfZhNbARlEXLaHB6HIknuxMU4UJDe2knqVTkTx/tIdr9wMb35fL
 8bIjMqg0nRU97bjRaSLnUgzfM/6KghLRRV+6qhPSukfIGktWOd3FWzqcNy5XSorL5Nl3Ty
 hlS7rJJmJaV7Nl/xCMoo+QPcNfIBve1rklig8VizDk0U18OvvIX8IuNkVfJ+rwxnj9/Cqc
 f+WNuDe4cUDYE3PeCOYMVjDLAAaDHYzr/EnQQTAjYEIxjEY1kIeglMvcyE9prg==
Authentication-Results: outgoing_mbo_mout; dkim=none;
 spf=pass (outgoing_mbo_mout: domain of ralf@mandelbit.com designates
 2001:67c:2050:b231:465::1 as permitted sender)
 smtp.mailfrom=ralf@mandelbit.com
From: Ralf Lici <ralf@mandelbit.com>
To: openvpn-devel@lists.sourceforge.net
Date: Mon, 21 Dec 2026 12:21:16 +0100
Message-ID: <41ed949fced3ffbea62b47d14487de974d78329f.1797850903.git.ralf@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797850903.git.ralf@mandelbit.com>
References: <cover.1797850903.git.ralf@mandelbit.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=15811; i=ralf@mandelbit.com;
 h=from:subject:message-id; bh=P1JdrxhFIPxxoeYxiijYylG84uE798rSV2YOFGhJ3cw=;
 b=owGbwMvMwCV2eVsY21e+FY8ZT6slMWRrci8/+XIhg5HBS/ujEfmNLguUZK2kk1QS9iRvl5IL9
 EiUUN7fUcrCIMbFICumyDL11e/PLqcOVT6olSiDmcPKBDKEgYtTACbCr8jIsOL42kdnU3JTXNad
 rGB4s2TzOU326BMc/A+tFzMez1vZncDwv0ClX4dN9TDTWs1ntpPcAqz7/3oIvrl48rm9iJDLc7a
 vDAA=
X-Developer-Key: i=ralf@mandelbit.com; a=openpgp;
 fpr=95EAFBF344CAC279E07D1876D3B65606F50EA8E3
X-Rspamd-Queue-Id: 4jtG6X18jWzH3
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xfbSO-000000007DX-0O1g
Subject: [Openvpn-devel] [PATCH ovpn net-next v3 07/15] ovpn: make key
 contexts per-CPU refcounted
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

Epoch key rotation needs to replace encrypt and decrypt key contexts
while packets may still hold references from the asynchronous AEAD path.

Publish key contexts through RCU and let each encrypt or decrypt request
hold a reference to its key context until completion. Because these
references are taken per packet and TX flows on different CPUs share the
same context, use a percpu_ref instead of a shared atomic counter, at
the cost of one per-CPU counter and percpu_ref bookkeeping per context.

Every context user also holds a reference to the enclosing key slot.
When the final slot reference is dropped, no context users remain, so
its contexts can be killed before the slot itself is deferred through
RCU. This also starts context teardown before the module-cleanup RCU
barrier rather than from the slot's free worker.

The final context release can run in packet completion context, where
freeing an AEAD transform is not guaranteed to be safe. Record the RCU
state when unpublishing a context and queue its teardown on ovpn_wq,
where cond_synchronize_rcu waits for a grace period only if readers that
could have seen the old pointer are still active.

Direct-key behavior is otherwise unchanged.

Signed-off-by: Ralf Lici <ralf@mandelbit.com>
---
No changes since v2 https://lore.kernel.org/openvpn-devel/f380a90c26ea754095951f2a7a80ae0e38fe5a5a.1797607706.git.ralf@mandelbit.com/

Changes since v1 https://lore.kernel.org/openvpn-devel/1ffa44bd6f2f312cf91c3e21a0b2f1987ce70ab0.1797593732.git.ralf@mandelbit.com/
- Move the context refcount to the first cacheline. (Sashiko)
- Make ovpn_key_ctx_release static. (Sashiko)

Changes since RFC v2 https://lore.kernel.org/openvpn-devel/cc179c678d26e116d5d63cce58ae741de6dd78ab.1782986577.git.ralf@mandelbit.com/
- Use a percpu_ref instead of a kref, as references are taken per
  packet.
- Kill the contexts of a slot when its final reference is dropped.
- Free key contexts from an ovpn_wq worker rather than from an RCU
  callback, as freeing an AEAD transform may sleep. (Sashiko)
- Make ovpn_key_ctx_get return the key context.

The per-CPU refcount follows the conversion of the other per-packet
references in the data path to per-CPU counters:
https://lore.kernel.org/openvpn-devel/20261012163333.60389-1-marco@mandelbit.com/

No functional changes since RFC v1 https://lore.kernel.org/openvpn-devel/4ae05d37fc69c2c29d83f824616b1aee6315ab6b.1782919654.git.ralf@mandelbit.com/

 drivers/net/ovpn/crypto.c      |  2 +
 drivers/net/ovpn/crypto.h      | 47 +++++++++++++++-
 drivers/net/ovpn/crypto_aead.c | 20 +++++--
 drivers/net/ovpn/crypto_key.c  | 99 ++++++++++++++++++++++++----------
 drivers/net/ovpn/io.c          |  8 ++-
 drivers/net/ovpn/skb.h         |  2 +
 6 files changed, 141 insertions(+), 37 deletions(-)

diff --git a/drivers/net/ovpn/crypto.c b/drivers/net/ovpn/crypto.c
index 1e3cedff066c..80fcfc8f4281 100644
--- a/drivers/net/ovpn/crypto.c
+++ b/drivers/net/ovpn/crypto.c
@@ -22,6 +22,8 @@ void ovpn_crypto_key_slot_release(struct kref *kref)
 	struct ovpn_crypto_key_slot *ks;
 
 	ks = container_of(kref, struct ovpn_crypto_key_slot, refcount);
+	/* key-context users also hold a reference to this slot */
+	ovpn_crypto_key_slot_kill_contexts(ks);
 	queue_rcu_work(ovpn_wq, &ks->free_work);
 }
 
diff --git a/drivers/net/ovpn/crypto.h b/drivers/net/ovpn/crypto.h
index 88ec950ab9bb..116cd42e2608 100644
--- a/drivers/net/ovpn/crypto.h
+++ b/drivers/net/ovpn/crypto.h
@@ -10,6 +10,9 @@
 #ifndef _NET_OVPN_OVPNCRYPTO_H_
 #define _NET_OVPN_OVPNCRYPTO_H_
 
+#include <linux/kref.h>
+#include <linux/percpu-refcount.h>
+#include <linux/rcupdate.h>
 #include <linux/workqueue.h>
 
 #include "crypto_limits.h"
@@ -42,6 +45,8 @@ struct ovpn_peer_key_reset {
 struct ovpn_key_ctx {
 	struct crypto_aead *tfm;
 	u8 implicit_iv[OVPN_NONCE_SIZE];
+	/* taken for every packet, keep it in the cacheline of tfm */
+	struct percpu_ref refcount;
 	union {
 		struct ovpn_pktid_recv recv;
 		struct ovpn_pktid_xmit xmit;
@@ -52,14 +57,17 @@ struct ovpn_key_ctx {
 	atomic64_t decrypt_failures;
 	/* whether userspace was notified of excessive decrypt failures */
 	atomic_t decrypt_failure_notified;
+	struct work_struct free_work;
+	/* RCU state recorded when this context is unpublished */
+	unsigned long rcu_state;
 };
 
 struct ovpn_crypto_key_slot {
 	u8 key_id;
 	enum ovpn_cipher_alg cipher_alg;
 	struct ovpn_limit xmit_limit;
-	struct ovpn_key_ctx *encrypt;
-	struct ovpn_key_ctx *decrypt;
+	struct ovpn_key_ctx __rcu *encrypt;
+	struct ovpn_key_ctx __rcu *decrypt;
 	struct rcu_work free_work;
 	struct kref refcount;
 };
@@ -141,6 +149,41 @@ static inline void ovpn_crypto_key_slot_put(struct ovpn_crypto_key_slot *ks)
 	kref_put(&ks->refcount, ovpn_crypto_key_slot_release);
 }
 
+static inline void ovpn_key_ctx_put(struct ovpn_key_ctx *key)
+{
+	if (key)
+		percpu_ref_put(&key->refcount);
+}
+
+/**
+ * ovpn_key_ctx_kill - stop new users and drop the initial reference
+ * @key: key context which has already been unpublished
+ *
+ * Save the current RCU state so the final worker only waits when readers that
+ * could still have seen this context have not completed yet.
+ */
+static inline void ovpn_key_ctx_kill(struct ovpn_key_ctx *key)
+{
+	key->rcu_state = get_state_synchronize_rcu();
+	percpu_ref_kill(&key->refcount);
+}
+
+static inline struct ovpn_key_ctx *
+ovpn_key_ctx_get(struct ovpn_key_ctx __rcu **rcu_ptr)
+{
+	struct ovpn_key_ctx *key;
+
+	rcu_read_lock();
+	key = rcu_dereference(*rcu_ptr);
+	if (unlikely(key && !percpu_ref_tryget_live_rcu(&key->refcount)))
+		key = NULL;
+	rcu_read_unlock();
+
+	return key;
+}
+
+void ovpn_crypto_key_slot_kill_contexts(struct ovpn_crypto_key_slot *ks);
+
 int ovpn_crypto_state_reset(struct ovpn_crypto_state *cs,
 			    const struct ovpn_peer_key_reset *pkr);
 
diff --git a/drivers/net/ovpn/crypto_aead.c b/drivers/net/ovpn/crypto_aead.c
index 7ff567833935..1dc9b93aa725 100644
--- a/drivers/net/ovpn/crypto_aead.c
+++ b/drivers/net/ovpn/crypto_aead.c
@@ -147,8 +147,8 @@ static struct scatterlist *ovpn_aead_crypto_req_sg(struct crypto_aead *aead,
 int ovpn_aead_encrypt(struct ovpn_peer *peer, struct ovpn_crypto_key_slot *ks,
 		      struct sk_buff *skb)
 {
-	struct ovpn_key_ctx *key = ks->encrypt;
 	unsigned int plaintext_len, tag_size;
+	struct ovpn_key_ctx *key = NULL;
 	struct aead_request *req;
 	struct sk_buff *trailer;
 	struct scatterlist *sg;
@@ -162,6 +162,12 @@ int ovpn_aead_encrypt(struct ovpn_peer *peer, struct ovpn_crypto_key_slot *ks,
 	ovpn_skb_cb(skb)->peer = peer;
 	ovpn_skb_cb(skb)->ks = ks;
 	plaintext_len = skb->len;
+
+	key = ovpn_key_ctx_get(&ks->encrypt);
+	if (unlikely(!key))
+		return -ENOKEY;
+	ovpn_skb_cb(skb)->key = key;
+
 	tag_size = crypto_aead_authsize(key->tfm);
 
 	/* Sample AEAD header format:
@@ -274,8 +280,8 @@ int ovpn_aead_encrypt(struct ovpn_peer *peer, struct ovpn_crypto_key_slot *ks,
 int ovpn_aead_decrypt(struct ovpn_peer *peer, struct ovpn_crypto_key_slot *ks,
 		      struct sk_buff *skb)
 {
-	struct ovpn_key_ctx *key = ks->decrypt;
 	unsigned int payload_offset, tag_size;
+	struct ovpn_key_ctx *key = NULL;
 	int ret, payload_len, nfrags;
 	struct aead_request *req;
 	struct sk_buff *trailer;
@@ -283,13 +289,19 @@ int ovpn_aead_decrypt(struct ovpn_peer *peer, struct ovpn_crypto_key_slot *ks,
 	void *tmp;
 	u8 *iv;
 
+	ovpn_skb_cb(skb)->peer = peer;
+	ovpn_skb_cb(skb)->ks = ks;
+
+	key = ovpn_key_ctx_get(&ks->decrypt);
+	if (unlikely(!key))
+		return -ENOKEY;
+	ovpn_skb_cb(skb)->key = key;
+
 	tag_size = crypto_aead_authsize(key->tfm);
 	payload_offset = OVPN_AEAD_DIRECT_TAG_OFFSET + tag_size;
 	payload_len = skb->len - payload_offset;
 
 	ovpn_skb_cb(skb)->payload_offset = payload_offset;
-	ovpn_skb_cb(skb)->peer = peer;
-	ovpn_skb_cb(skb)->ks = ks;
 
 	/* sanity check on packet size, payload size must be >= 0 */
 	if (unlikely(payload_len < 0))
diff --git a/drivers/net/ovpn/crypto_key.c b/drivers/net/ovpn/crypto_key.c
index 59f36488c3b7..89f82ae10851 100644
--- a/drivers/net/ovpn/crypto_key.c
+++ b/drivers/net/ovpn/crypto_key.c
@@ -75,17 +75,42 @@ static struct crypto_aead *ovpn_aead_init(const char *title,
 	return ERR_PTR(ret);
 }
 
+static void ovpn_key_ctx_free_crypto(struct ovpn_key_ctx *key)
+{
+	if (key->tfm)
+		crypto_free_aead(key->tfm);
+	memzero_explicit(key->implicit_iv, sizeof(key->implicit_iv));
+}
+
 static void ovpn_key_ctx_free(struct ovpn_key_ctx *key)
 {
 	if (!key)
 		return;
 
-	if (key->tfm)
-		crypto_free_aead(key->tfm);
-	memzero_explicit(key->implicit_iv, sizeof(key->implicit_iv));
+	ovpn_key_ctx_free_crypto(key);
 	kfree(key);
 }
 
+static void ovpn_key_ctx_free_work(struct work_struct *work)
+{
+	struct ovpn_key_ctx *key;
+
+	key = container_of(work, struct ovpn_key_ctx, free_work);
+	/* the context may have been replaced independently of its key slot */
+	cond_synchronize_rcu(key->rcu_state);
+	percpu_ref_exit(&key->refcount);
+	ovpn_key_ctx_free_crypto(key);
+	kfree(key);
+}
+
+static void ovpn_key_ctx_release(struct percpu_ref *ref)
+{
+	struct ovpn_key_ctx *key;
+
+	key = container_of(ref, struct ovpn_key_ctx, refcount);
+	queue_work(ovpn_wq, &key->free_work);
+}
+
 static struct ovpn_key_ctx *
 ovpn_key_ctx_new(const char *title, const char *alg_name,
 		 const struct ovpn_key_direction *dir, bool encrypt)
@@ -113,19 +138,46 @@ ovpn_key_ctx_new(const char *title, const char *alg_name,
 	memcpy(key->implicit_iv + tail_offset, dir->nonce_tail,
 	       dir->nonce_tail_size);
 
+	INIT_WORK(&key->free_work, ovpn_key_ctx_free_work);
 	/* initialize only the packet ID direction this context owns */
 	if (encrypt)
 		ovpn_pktid_xmit_init(&key->pid.xmit);
 	else
 		ovpn_pktid_recv_init(&key->pid.recv);
 
+	ret = percpu_ref_init(&key->refcount, ovpn_key_ctx_release, 0,
+			      GFP_KERNEL);
+	if (ret) {
+		ovpn_key_ctx_free(key);
+		return ERR_PTR(ret);
+	}
+
 	return key;
 }
 
-static void ovpn_crypto_key_slot_free(struct ovpn_crypto_key_slot *ks)
+/* destroy initialized contexts while unwinding an unpublished slot */
+static void ovpn_crypto_key_slot_destroy(struct ovpn_crypto_key_slot *ks)
 {
-	ovpn_key_ctx_free(ks->encrypt);
-	ovpn_key_ctx_free(ks->decrypt);
+	struct ovpn_key_ctx *key;
+
+	key = rcu_access_pointer(ks->encrypt);
+	if (key) {
+		percpu_ref_exit(&key->refcount);
+		ovpn_key_ctx_free(key);
+	}
+
+	key = rcu_access_pointer(ks->decrypt);
+	if (key) {
+		percpu_ref_exit(&key->refcount);
+		ovpn_key_ctx_free(key);
+	}
+}
+
+/* the slot's final release proves that no context users remain */
+void ovpn_crypto_key_slot_kill_contexts(struct ovpn_crypto_key_slot *ks)
+{
+	ovpn_key_ctx_kill(rcu_access_pointer(ks->encrypt));
+	ovpn_key_ctx_kill(rcu_access_pointer(ks->decrypt));
 }
 
 static void ovpn_crypto_key_slot_free_work(struct work_struct *work)
@@ -134,7 +186,6 @@ static void ovpn_crypto_key_slot_free_work(struct work_struct *work)
 
 	ks = container_of(to_rcu_work(work), struct ovpn_crypto_key_slot,
 			  free_work);
-	ovpn_crypto_key_slot_free(ks);
 	kfree(ks);
 }
 
@@ -142,6 +193,7 @@ struct ovpn_crypto_key_slot *
 ovpn_crypto_key_slot_new(const struct ovpn_key_config *kc)
 {
 	struct ovpn_crypto_key_slot *ks = NULL;
+	struct ovpn_key_ctx *key;
 	const char *alg_name;
 	int ret;
 
@@ -174,43 +226,32 @@ ovpn_crypto_key_slot_new(const struct ovpn_key_config *kc)
 	ks->cipher_alg = kc->cipher_alg;
 	ovpn_key_usage_limit_init(&ks->xmit_limit, kc->cipher_alg);
 
-	ks->encrypt = ovpn_key_ctx_new("encrypt", alg_name, &kc->encrypt,
-				       true);
-	if (IS_ERR(ks->encrypt)) {
-		ret = PTR_ERR(ks->encrypt);
-		ks->encrypt = NULL;
+	key = ovpn_key_ctx_new("encrypt", alg_name, &kc->encrypt, true);
+	if (IS_ERR(key)) {
+		ret = PTR_ERR(key);
 		goto destroy_ks;
 	}
+	RCU_INIT_POINTER(ks->encrypt, key);
 
-	ks->decrypt = ovpn_key_ctx_new("decrypt", alg_name, &kc->decrypt,
-				       false);
-	if (IS_ERR(ks->decrypt)) {
-		ret = PTR_ERR(ks->decrypt);
-		ks->decrypt = NULL;
+	key = ovpn_key_ctx_new("decrypt", alg_name, &kc->decrypt, false);
+	if (IS_ERR(key)) {
+		ret = PTR_ERR(key);
 		goto destroy_ks;
 	}
+	RCU_INIT_POINTER(ks->decrypt, key);
 
 	return ks;
 
 destroy_ks:
-	ovpn_crypto_key_slot_free(ks);
+	ovpn_crypto_key_slot_destroy(ks);
 	kfree(ks);
 	return ERR_PTR(ret);
 }
 
 enum ovpn_cipher_alg ovpn_crypto_key_slot_alg(struct ovpn_crypto_key_slot *ks)
 {
-	const char *alg_name;
-
-	if (!ks->encrypt || !ks->encrypt->tfm)
+	if (!ks)
 		return OVPN_CIPHER_ALG_NONE;
 
-	alg_name = crypto_tfm_alg_name(crypto_aead_tfm(ks->encrypt->tfm));
-
-	if (!strcmp(alg_name, ALG_NAME_AES))
-		return OVPN_CIPHER_ALG_AES_GCM;
-	else if (!strcmp(alg_name, ALG_NAME_CHACHAPOLY))
-		return OVPN_CIPHER_ALG_CHACHA20_POLY1305;
-	else
-		return OVPN_CIPHER_ALG_NONE;
+	return ks->cipher_alg;
 }
diff --git a/drivers/net/ovpn/io.c b/drivers/net/ovpn/io.c
index cc90bb182caa..33aa5ace61a8 100644
--- a/drivers/net/ovpn/io.c
+++ b/drivers/net/ovpn/io.c
@@ -124,7 +124,7 @@ void ovpn_decrypt_post(void *data, int ret)
 
 	payload_offset = ovpn_skb_cb(skb)->payload_offset;
 	ks = ovpn_skb_cb(skb)->ks;
-	key = ks->decrypt;
+	key = ovpn_skb_cb(skb)->key;
 	peer = ovpn_skb_cb(skb)->peer;
 
 	/* crypto is done, cleanup skb CB and its members */
@@ -132,7 +132,7 @@ void ovpn_decrypt_post(void *data, int ret)
 
 	if (unlikely(ret == -EBADMSG)) {
 		/* retry with a later failure if sending fails */
-		if (unlikely(ovpn_aead_decrypt_failure_record(key)) &&
+		if (key && unlikely(ovpn_aead_decrypt_failure_record(key)) &&
 		    ovpn_nl_key_swap_notify(peer, ks->key_id))
 			atomic_set(&key->decrypt_failure_notified, 0);
 		goto drop;
@@ -214,6 +214,7 @@ void ovpn_decrypt_post(void *data, int ret)
 		ovpn_dev_dstats_rx_dropped(peer->ovpn->dev);
 	kfree_skb(skb);
 drop_nocount:
+	ovpn_key_ctx_put(key);
 	if (likely(ks))
 		ovpn_crypto_key_slot_put(ks);
 	ovpn_peer_put(peer);
@@ -249,6 +250,7 @@ void ovpn_encrypt_post(void *data, int ret)
 	struct ovpn_crypto_key_slot *ks;
 	struct sk_buff *skb = data;
 	struct ovpn_socket *sock;
+	struct ovpn_key_ctx *key;
 	struct ovpn_peer *peer;
 	unsigned int orig_len;
 
@@ -260,6 +262,7 @@ void ovpn_encrypt_post(void *data, int ret)
 
 	ks = ovpn_skb_cb(skb)->ks;
 	peer = ovpn_skb_cb(skb)->peer;
+	key = ovpn_skb_cb(skb)->key;
 
 	/* crypto is done, cleanup skb CB and its members */
 	kfree(ovpn_skb_cb(skb)->crypto_tmp);
@@ -312,6 +315,7 @@ void ovpn_encrypt_post(void *data, int ret)
 	if (unlikely(skb))
 		ovpn_dev_dstats_tx_dropped(peer->ovpn->dev);
 	kfree_skb(skb);
+	ovpn_key_ctx_put(key);
 	if (likely(ks))
 		ovpn_crypto_key_slot_put(ks);
 	ovpn_peer_put(peer);
diff --git a/drivers/net/ovpn/skb.h b/drivers/net/ovpn/skb.h
index 4fb7ea025426..75d64161d774 100644
--- a/drivers/net/ovpn/skb.h
+++ b/drivers/net/ovpn/skb.h
@@ -22,6 +22,7 @@
  * struct ovpn_cb - ovpn skb control block
  * @peer: the peer this skb was received from/sent to
  * @ks: the crypto key slot used to encrypt/decrypt this skb
+ * @key: the key context used to encrypt/decrypt this skb
  * @crypto_tmp: pointer to temporary memory used for crypto operations
  *		containing the IV, the scatter gather list and the aead request
  * @payload_offset: offset in the skb where the payload starts
@@ -30,6 +31,7 @@
 struct ovpn_cb {
 	struct ovpn_peer *peer;
 	struct ovpn_crypto_key_slot *ks;
+	struct ovpn_key_ctx *key;
 	void *crypto_tmp;
 	unsigned int payload_offset;
 	bool nosignal;
-- 
2.56.1



_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
