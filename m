Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F6A8606A335
	for <openvpn-devel@archiver.kernel.org>; Mon, 21 Dec 2026 11:21:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=QS4vtDt5;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=CyPmc/Hh;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=bf0R24AC;
	dkim=neutral header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=OgGq5tC1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=sdQxxm3iASwdRRv2GdJ65IbG9BZDCufj3Lxn1KQQPJM=; b=QS4vtDt5mfba5G
	LzmgXuYM+szPDiUfw/njiFF/wvDlGPf7AaWrArhlpYvC9Ecth44KqoL8J4rXXFWdpmOGNHGZ3MRuB
	tW8H0ZkbZvr1IFo8019dIdWJo1fIX0Hq4QgIsCjFWRLjAucIkH8T2ByZJFhUMgMUf+zDfRX/oPcVl
	CDA=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xfbSU-0000000027C-18D2;
	Mon, 21 Dec 2026 11:21:38 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <ralf@mandelbit.com>) id 1xfbST-0000000026r-0Bjt
 for openvpn-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 11:21:37 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=dB/4/sRe2tlBWhore0i1EmafiYoJhrh4zO/UMJXX3PY=; b=CyPmc/HhOwJtUS6SZctK5TcSyK
 m7jEOzEwD9YTepK1/zaVehyFs49GkBVOF1CEV3On7coQkD/1WBaDsZJemUVc5TER/csJU/NWMXBxb
 iy+J3PgwCUU1ATwYU4XxxfJPlP81ajlNoQ2N7HWXqBQMaXfxrGYWZ37E9eftKpNUTjns=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=dB/4/sRe2tlBWhore0i1EmafiYoJhrh4zO/UMJXX3PY=; b=bf0R24ACo2WilGc42auwKvD+x9
 enWgMg/UZgV6dm8j5kAlcQhUrXvkg/u1r0Qa5Y/ceWj40RrLPzmrGGUmd8s/J/PzealDPkXezM9v7
 PeFRIbdZyTfLQFgDzLb5JYUK5kLlqAneYTDBfoB1u+LIBjDE4O5POLIo7aoRWb7zU8FU=;
Received: from mout-b-110.mailbox.org ([195.10.208.55])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xfbSP-000000007wT-3xkZ for openvpn-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 11:21:36 +0000
Received: from smtp1.mailbox.org (smtp1.mailbox.org
 [IPv6:2001:67c:2050:b231:465::1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-b-110.mailbox.org (Postfix) with ESMTPS id 4jtG6Y4ZyDzNkgc
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 21 Dec 2026 12:21:25 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
 s=MBO0001; t=1797852085;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=dB/4/sRe2tlBWhore0i1EmafiYoJhrh4zO/UMJXX3PY=;
 b=OgGq5tC1/B4lT9Zr5yeL1jEts9AWtDVf+xN6RQ5n8sYqcNav1a0NAWK5OtrKVbtJQ3fy/9
 SWPpwYe1zCsL8JNC8w1+NerRU6930dZXhX/gPVFrzpAGGkB0kC5vwYaMQ69Hfhkhvtyf+w
 oX+nx+I3f6tMexPEoTcbP6FFYV8rtu1btGiEc6tCummlz7jKCHOIZLef8oYVEZGH8vG3l1
 HnLTg6Yka/uiHO0JRkLc7NnWNSU6SR/GejMqLjMVMez6VR5k97zXs9QPdJUXftd8Cp4x9K
 9f7m7K2eBrNMHAms1r28TOoR+eN/Gn7E1P0ULfE2rqxIq7Vfo3TchT7nejD5lA==
Authentication-Results: outgoing_mbo_mout; dkim=none;
 spf=pass (outgoing_mbo_mout: domain of ralf@mandelbit.com designates
 2001:67c:2050:b231:465::1 as permitted sender)
 smtp.mailfrom=ralf@mandelbit.com
From: Ralf Lici <ralf@mandelbit.com>
To: openvpn-devel@lists.sourceforge.net
Date: Mon, 21 Dec 2026 12:21:20 +0100
Message-ID: <747440ae40df740c1a51d707800261f81edc3ca2.1797850903.git.ralf@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797850903.git.ralf@mandelbit.com>
References: <cover.1797850903.git.ralf@mandelbit.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=16996; i=ralf@mandelbit.com;
 h=from:subject:message-id; bh=hr01NhEvq144jaONt+WEQMUpxzVPxkAs35xMOX4W4sY=;
 b=owGbwMvMwCV2eVsY21e+FY8ZT6slMWRrci8PMnlbado/d9Ychyue1ZoCt+J3aDqW6aaUd87Lq
 lF7+FWzo5SFQYyLQVZMkWXqq9+fXU4dqnxQK1EGM4eVCWQIAxenAEzk9nWG/9VfNplYS5T/OuYS
 FbJ+5ccak/aPZ79Wv1vGvm7SXc6bMfEM/53WT3nTOUu8rmQj67PGy7PiLduDp29f0lAvXHNLzHr
 SZl4A
X-Developer-Key: i=ralf@mandelbit.com; a=openpgp;
 fpr=95EAFBF344CAC279E07D1876D3B65606F50EA8E3
X-Rspamd-Queue-Id: 4jtG6Y4ZyDzNkgc
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xfbSP-000000007wT-3xkZ
Subject: [Openvpn-devel] [PATCH ovpn net-next v3 11/15] ovpn: add epoch key
 slot state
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

Unlike direct keys, epoch keys do not import ready-to-use AEAD keys.
Instead, userspace provides per-direction PRKs and the kernel derives
the AEAD key context and implicit IV for each epoch.

Add the slot state needed to keep TX and RX epoch derivation separate,
track the current encrypt and decrypt key contexts, and prederive future
key rings for both directions so the data path can advance epochs
without deriving keys on the fast path.

Initialize each derived context's per-CPU reference at creation time,
including future contexts. RX may authenticate packets with a future
context before promotion, and promotion itself can run in
packet-processing context where allocating reference state is not
allowed. Destroy contexts directly if they are discarded before
publication, and kill published ones when their slot or ring drops
ownership.

Keep the direct-key path creating one AEAD context per direction via an
explicit direct-key helper alongside the new epoch helper, sharing the
same underlying key-context initialization.

Packet layout handling and epoch key promotion are added in later
patches.

Signed-off-by: Ralf Lici <ralf@mandelbit.com>
---
No changes since v2 https://lore.kernel.org/openvpn-devel/117a91052e17770c5f2bce75baa506bf796da2cd.1797607706.git.ralf@mandelbit.com/

Changes since v1 https://lore.kernel.org/openvpn-devel/7f54b5f395aefa6b1e726066965862cb58db3fc0.1797593732.git.ralf@mandelbit.com/
- Keep the key slot fields used for every packet in the first
  cacheline. (Sashiko)
- Allow different cipher key lengths per direction, as for direct keys.
  (Sashiko)

Changes since RFC v2 https://lore.kernel.org/openvpn-devel/89168cc93435b0d954e136a9bea55460813fd6a4.1782986577.git.ralf@mandelbit.com/
- Reduce the future-key rings from 16 to 2 entries per direction.
- Adapt epoch key contexts to the lazily allocated replay state (9/15).
- Move the refill machinery to 13/15.
- Allocate key contexts with kzalloc_obj, initialize locks
  unconditionally and make the key-context constructors static.

Changes since RFC v1 https://lore.kernel.org/openvpn-devel/d0034ab911faf74ba4bb658f9f13fa97dd7a274c.1782919654.git.ralf@mandelbit.com/
- Derive future keys from scratch PRK state and only commit the slot PRK
  after all future keys are created, keeping failed refills retryable.
- Zero temporary epoch key material on all key-context creation paths,
  including failures.
- Queue refill work on an ovpn-owned workqueue that is drained during
  module exit, so refill workers cannot outlive module text.

 drivers/net/ovpn/crypto.h       |  39 +++++-
 drivers/net/ovpn/crypto_epoch.h |  22 ++++
 drivers/net/ovpn/crypto_key.c   | 216 ++++++++++++++++++++++++++++----
 drivers/net/ovpn/netlink.c      |   8 +-
 4 files changed, 255 insertions(+), 30 deletions(-)

diff --git a/drivers/net/ovpn/crypto.h b/drivers/net/ovpn/crypto.h
index ad1b28f2dabf..888dd8299051 100644
--- a/drivers/net/ovpn/crypto.h
+++ b/drivers/net/ovpn/crypto.h
@@ -15,6 +15,7 @@
 #include <linux/rcupdate.h>
 #include <linux/workqueue.h>
 
+#include "crypto_epoch.h"
 #include "crypto_limits.h"
 #include "pktid.h"
 #include "proto.h"
@@ -27,12 +28,28 @@ struct ovpn_key_direction {
 	size_t nonce_tail_size; /* only needed for GCM modes */
 };
 
-/* direct-key material for a primary or secondary slot */
+/* PRK material imported from userspace to derive epoch data keys */
+struct ovpn_epoch_prk {
+	const u8 *key;
+	size_t key_size;
+	unsigned int cipher_key_len;
+};
+
+/* key material for a primary or secondary slot */
 struct ovpn_key_config {
 	enum ovpn_cipher_alg cipher_alg;
 	u8 key_id;
-	struct ovpn_key_direction encrypt;
-	struct ovpn_key_direction decrypt;
+	bool use_epoch_keys;
+	union {
+		struct {
+			struct ovpn_key_direction encrypt;
+			struct ovpn_key_direction decrypt;
+		} direct;
+		struct {
+			struct ovpn_epoch_prk encrypt;
+			struct ovpn_epoch_prk decrypt;
+		} epoch;
+	};
 };
 
 /* used to pass settings from netlink to the crypto engine */
@@ -43,6 +60,7 @@ struct ovpn_peer_key_reset {
 
 /* state for one concrete AEAD key direction */
 struct ovpn_key_ctx {
+	u16 epoch;
 	struct crypto_aead *tfm;
 	u8 implicit_iv[OVPN_NONCE_SIZE];
 	/* taken for every packet, keep it in the cacheline of tfm */
@@ -63,11 +81,26 @@ struct ovpn_key_ctx {
 
 struct ovpn_crypto_key_slot {
 	u8 key_id;
+	bool epoch_format;
 	enum ovpn_cipher_alg cipher_alg;
 	struct ovpn_limit xmit_limit;
 	struct ovpn_key_ctx __rcu *encrypt;
 	struct ovpn_key_ctx __rcu *decrypt;
+	struct ovpn_key_ctx __rcu *retiring_key;
+
+	const char *alg_name;
+	struct ovpn_epoch_key epoch_key_send;
+	struct ovpn_epoch_key epoch_key_recv;
 	struct rcu_work free_work;
+
+	struct ovpn_future_keys future_tx_keys;
+	struct ovpn_future_keys future_rx_keys;
+
+	/* protects encrypt and future_tx_keys */
+	spinlock_t tx_lock;
+	/* protects decrypt, retiring_key and future_rx_keys */
+	spinlock_t rx_lock;
+
 	struct kref refcount;
 };
 
diff --git a/drivers/net/ovpn/crypto_epoch.h b/drivers/net/ovpn/crypto_epoch.h
index b3195354950f..fffc4cc3c6b8 100644
--- a/drivers/net/ovpn/crypto_epoch.h
+++ b/drivers/net/ovpn/crypto_epoch.h
@@ -12,11 +12,15 @@
 
 #include <crypto/sha2.h>
 #include <linux/limits.h>
+#include <linux/rcupdate.h>
 #include <linux/types.h>
 #include <uapi/linux/ovpn.h>
 
 #define OVPN_EPOCH_PRK_SIZE 32
 #define OVPN_MAX_EPOCH U16_MAX
+#define OVPN_EPOCH_FUTURE_KEYS_COUNT 2
+
+struct ovpn_key_ctx;
 
 /* PRK used for key derivation through HKDF-Expand-Label */
 struct ovpn_epoch_key {
@@ -25,6 +29,24 @@ struct ovpn_epoch_key {
 	struct hmac_sha256_key prk;
 };
 
+/* ring buffer of prederived future epoch data keys */
+struct ovpn_future_keys {
+	struct ovpn_key_ctx __rcu *keys[OVPN_EPOCH_FUTURE_KEYS_COUNT];
+	u16 head;
+	u16 tail;
+	bool full;
+};
+
+static inline u16
+ovpn_epoch_future_keys_count(const struct ovpn_future_keys *fk)
+{
+	if (fk->full)
+		return OVPN_EPOCH_FUTURE_KEYS_COUNT;
+
+	return (fk->head - fk->tail + OVPN_EPOCH_FUTURE_KEYS_COUNT) %
+	       OVPN_EPOCH_FUTURE_KEYS_COUNT;
+}
+
 void ovpn_epoch_key_init(struct ovpn_epoch_key *epoch_key, const u8 prk[],
 			 unsigned int cipher_key_len);
 int ovpn_epoch_iterate(struct ovpn_epoch_key *epoch_key);
diff --git a/drivers/net/ovpn/crypto_key.c b/drivers/net/ovpn/crypto_key.c
index 16b2d8c9c78e..1255fc7b7530 100644
--- a/drivers/net/ovpn/crypto_key.c
+++ b/drivers/net/ovpn/crypto_key.c
@@ -13,6 +13,7 @@
 
 #include "ovpnpriv.h"
 #include "crypto.h"
+#include "crypto_epoch.h"
 #include "pktid.h"
 #include "proto.h"
 
@@ -151,10 +152,10 @@ struct ovpn_pktid_recv *ovpn_key_ctx_replay_state(struct ovpn_key_ctx *key)
 
 static struct ovpn_key_ctx *
 ovpn_key_ctx_new(const char *title, const char *alg_name,
-		 const struct ovpn_key_direction *dir, bool encrypt)
+		 const u8 *cipher_key, unsigned int cipher_key_len,
+		 const u8 *implicit_iv, u16 epoch, bool encrypt)
 {
 	struct ovpn_key_ctx *key;
-	size_t tail_offset;
 	int ret;
 
 	key = kzalloc_obj(*key);
@@ -162,8 +163,7 @@ ovpn_key_ctx_new(const char *title, const char *alg_name,
 		return ERR_PTR(-ENOMEM);
 
 	/* create the concrete AEAD transform first */
-	key->tfm = ovpn_aead_init(title, alg_name, dir->cipher_key,
-				  dir->cipher_key_size);
+	key->tfm = ovpn_aead_init(title, alg_name, cipher_key, cipher_key_len);
 	if (IS_ERR(key->tfm)) {
 		ret = PTR_ERR(key->tfm);
 		key->tfm = NULL;
@@ -172,9 +172,8 @@ ovpn_key_ctx_new(const char *title, const char *alg_name,
 	}
 
 	/* store the implicit IV in a full nonce-sized buffer */
-	tail_offset = OVPN_NONCE_SIZE - dir->nonce_tail_size;
-	memcpy(key->implicit_iv + tail_offset, dir->nonce_tail,
-	       dir->nonce_tail_size);
+	key->epoch = epoch;
+	memcpy(key->implicit_iv, implicit_iv, sizeof(key->implicit_iv));
 
 	INIT_WORK(&key->free_work, ovpn_key_ctx_free_work);
 	/* RX replay state is allocated on first authenticated use */
@@ -191,22 +190,145 @@ ovpn_key_ctx_new(const char *title, const char *alg_name,
 	return key;
 }
 
-/* destroy initialized contexts while unwinding an unpublished slot */
+/* destroy an initialized context which has never been published */
+static void ovpn_key_ctx_destroy(struct ovpn_key_ctx *key)
+{
+	percpu_ref_exit(&key->refcount);
+	ovpn_key_ctx_free(key);
+}
+
+static struct ovpn_key_ctx *
+ovpn_key_ctx_create_direct(bool encrypt, const char *alg_name,
+			   const struct ovpn_key_direction *dir)
+{
+	u8 implicit_iv[OVPN_NONCE_SIZE];
+	struct ovpn_key_ctx *key;
+	size_t tail_offset;
+
+	tail_offset = OVPN_NONCE_SIZE - dir->nonce_tail_size;
+	memset(implicit_iv, 0, sizeof(implicit_iv));
+	memcpy(implicit_iv + tail_offset, dir->nonce_tail,
+	       dir->nonce_tail_size);
+
+	key = ovpn_key_ctx_new(encrypt ? "encrypt" : "decrypt", alg_name,
+			       dir->cipher_key, dir->cipher_key_size,
+			       implicit_iv, 0, encrypt);
+	memzero_explicit(implicit_iv, sizeof(implicit_iv));
+
+	return key;
+}
+
+static struct ovpn_key_ctx *
+ovpn_key_ctx_create_epoch(bool encrypt, const char *alg_name,
+			  struct ovpn_epoch_key *epoch_key)
+{
+	u8 cipher_key[OVPN_EPOCH_PRK_SIZE], implicit_iv[OVPN_NONCE_SIZE];
+	struct ovpn_key_ctx *key;
+	int ret;
+
+	ret = ovpn_epoch_derive_key(epoch_key, cipher_key, implicit_iv);
+	if (ret) {
+		key = ERR_PTR(ret);
+		goto out;
+	}
+
+	key = ovpn_key_ctx_new(encrypt ? "encrypt" : "decrypt", alg_name,
+			       cipher_key, epoch_key->cipher_key_len,
+			       implicit_iv, epoch_key->epoch, encrypt);
+
+out:
+	memzero_explicit(cipher_key, sizeof(cipher_key));
+	memzero_explicit(implicit_iv, sizeof(implicit_iv));
+
+	return key;
+}
+
+static int ovpn_epoch_init_future_keys(bool encrypt, const char *alg_name,
+				       struct ovpn_epoch_key *epoch_key,
+				       struct ovpn_future_keys *future_keys)
+{
+	struct ovpn_key_ctx *key;
+	int ret;
+	u16 i;
+
+	future_keys->head = 0;
+	future_keys->tail = 0;
+	future_keys->full = false;
+
+	/* each generated key advances the PRK and stores the next epoch */
+	for (i = 0; i < OVPN_EPOCH_FUTURE_KEYS_COUNT; i++) {
+		ret = ovpn_epoch_iterate(epoch_key);
+		if (ret)
+			goto err;
+
+		key = ovpn_key_ctx_create_epoch(encrypt, alg_name, epoch_key);
+		if (IS_ERR(key)) {
+			ret = PTR_ERR(key);
+			goto err;
+		}
+
+		RCU_INIT_POINTER(future_keys->keys[future_keys->head], key);
+		future_keys->head = (future_keys->head + 1) %
+				    OVPN_EPOCH_FUTURE_KEYS_COUNT;
+	}
+
+	future_keys->full = true;
+	return 0;
+
+err:
+	for (i = 0; i < OVPN_EPOCH_FUTURE_KEYS_COUNT; i++) {
+		key = rcu_access_pointer(future_keys->keys[i]);
+		RCU_INIT_POINTER(future_keys->keys[i], NULL);
+		if (key)
+			ovpn_key_ctx_destroy(key);
+	}
+	future_keys->head = 0;
+	future_keys->tail = 0;
+	future_keys->full = false;
+
+	return ret;
+}
+
+static void ovpn_crypto_key_slot_free_state(struct ovpn_crypto_key_slot *ks)
+{
+	memzero_explicit(&ks->epoch_key_send, sizeof(ks->epoch_key_send));
+	memzero_explicit(&ks->epoch_key_recv, sizeof(ks->epoch_key_recv));
+}
+
+/* apply @fn to the epoch-only contexts: retiring and future keys */
+static void ovpn_epoch_keys_apply(struct ovpn_crypto_key_slot *ks,
+				  void (*fn)(struct ovpn_key_ctx *key))
+{
+	struct ovpn_key_ctx *key;
+	u8 i;
+
+	key = rcu_access_pointer(ks->retiring_key);
+	if (key)
+		fn(key);
+	for (i = 0; i < OVPN_EPOCH_FUTURE_KEYS_COUNT; i++) {
+		key = rcu_access_pointer(ks->future_tx_keys.keys[i]);
+		if (key)
+			fn(key);
+		key = rcu_access_pointer(ks->future_rx_keys.keys[i]);
+		if (key)
+			fn(key);
+	}
+}
+
+/* destroy contexts while unwinding a slot which was never published */
 static void ovpn_crypto_key_slot_destroy(struct ovpn_crypto_key_slot *ks)
 {
 	struct ovpn_key_ctx *key;
 
 	key = rcu_access_pointer(ks->encrypt);
-	if (key) {
-		percpu_ref_exit(&key->refcount);
-		ovpn_key_ctx_free(key);
-	}
-
+	if (key)
+		ovpn_key_ctx_destroy(key);
 	key = rcu_access_pointer(ks->decrypt);
-	if (key) {
-		percpu_ref_exit(&key->refcount);
-		ovpn_key_ctx_free(key);
-	}
+	if (key)
+		ovpn_key_ctx_destroy(key);
+	ovpn_epoch_keys_apply(ks, ovpn_key_ctx_destroy);
+
+	ovpn_crypto_key_slot_free_state(ks);
 }
 
 /* the slot's final release proves that no context users remain */
@@ -214,6 +336,7 @@ void ovpn_crypto_key_slot_kill_contexts(struct ovpn_crypto_key_slot *ks)
 {
 	ovpn_key_ctx_kill(rcu_access_pointer(ks->encrypt));
 	ovpn_key_ctx_kill(rcu_access_pointer(ks->decrypt));
+	ovpn_epoch_keys_apply(ks, ovpn_key_ctx_kill);
 }
 
 static void ovpn_crypto_key_slot_free_work(struct work_struct *work)
@@ -222,6 +345,7 @@ static void ovpn_crypto_key_slot_free_work(struct work_struct *work)
 
 	ks = container_of(to_rcu_work(work), struct ovpn_crypto_key_slot,
 			  free_work);
+	ovpn_crypto_key_slot_free_state(ks);
 	kfree(ks);
 }
 
@@ -245,37 +369,81 @@ ovpn_crypto_key_slot_new(const struct ovpn_key_config *kc)
 		return ERR_PTR(-EOPNOTSUPP);
 	}
 
-	if (kc->encrypt.nonce_tail_size != OVPN_NONCE_TAIL_SIZE ||
-	    kc->decrypt.nonce_tail_size != OVPN_NONCE_TAIL_SIZE)
+	if (!kc->use_epoch_keys) {
+		if (kc->direct.encrypt.nonce_tail_size !=
+		    OVPN_NONCE_TAIL_SIZE ||
+		    kc->direct.decrypt.nonce_tail_size !=
+		    OVPN_NONCE_TAIL_SIZE)
+			return ERR_PTR(-EINVAL);
+	} else if (kc->epoch.encrypt.key_size != OVPN_EPOCH_PRK_SIZE ||
+		   kc->epoch.decrypt.key_size != OVPN_EPOCH_PRK_SIZE ||
+		   !kc->epoch.encrypt.cipher_key_len ||
+		   kc->epoch.encrypt.cipher_key_len > OVPN_EPOCH_PRK_SIZE ||
+		   !kc->epoch.decrypt.cipher_key_len ||
+		   kc->epoch.decrypt.cipher_key_len > OVPN_EPOCH_PRK_SIZE) {
 		return ERR_PTR(-EINVAL);
+	}
 
 	/* build the key slot */
-	ks = kmalloc_obj(*ks);
+	ks = kzalloc_obj(*ks);
 	if (!ks)
 		return ERR_PTR(-ENOMEM);
 
-	ks->encrypt = NULL;
-	ks->decrypt = NULL;
 	INIT_RCU_WORK(&ks->free_work, ovpn_crypto_key_slot_free_work);
 	kref_init(&ks->refcount);
+	spin_lock_init(&ks->tx_lock);
+	spin_lock_init(&ks->rx_lock);
 	ks->key_id = kc->key_id;
 	ks->cipher_alg = kc->cipher_alg;
+	ks->alg_name = alg_name;
+	ks->epoch_format = kc->use_epoch_keys;
 	ovpn_key_usage_limit_init(&ks->xmit_limit, kc->cipher_alg);
 
-	key = ovpn_key_ctx_new("encrypt", alg_name, &kc->encrypt, true);
+	if (kc->use_epoch_keys) {
+		/* tx and rx PRKs advance independently */
+		ovpn_epoch_key_init(&ks->epoch_key_send, kc->epoch.encrypt.key,
+				    kc->epoch.encrypt.cipher_key_len);
+		key = ovpn_key_ctx_create_epoch(true, alg_name,
+						&ks->epoch_key_send);
+	} else {
+		key = ovpn_key_ctx_create_direct(true, alg_name,
+						 &kc->direct.encrypt);
+	}
 	if (IS_ERR(key)) {
 		ret = PTR_ERR(key);
 		goto destroy_ks;
 	}
 	RCU_INIT_POINTER(ks->encrypt, key);
 
-	key = ovpn_key_ctx_new("decrypt", alg_name, &kc->decrypt, false);
+	if (kc->use_epoch_keys) {
+		ovpn_epoch_key_init(&ks->epoch_key_recv, kc->epoch.decrypt.key,
+				    kc->epoch.decrypt.cipher_key_len);
+		key = ovpn_key_ctx_create_epoch(false, alg_name,
+						&ks->epoch_key_recv);
+	} else {
+		key = ovpn_key_ctx_create_direct(false, alg_name,
+						 &kc->direct.decrypt);
+	}
 	if (IS_ERR(key)) {
 		ret = PTR_ERR(key);
 		goto destroy_ks;
 	}
 	RCU_INIT_POINTER(ks->decrypt, key);
 
+	if (kc->use_epoch_keys) {
+		ret = ovpn_epoch_init_future_keys(true, alg_name,
+						  &ks->epoch_key_send,
+						  &ks->future_tx_keys);
+		if (ret)
+			goto destroy_ks;
+
+		ret = ovpn_epoch_init_future_keys(false, alg_name,
+						  &ks->epoch_key_recv,
+						  &ks->future_rx_keys);
+		if (ret)
+			goto destroy_ks;
+	}
+
 	return ks;
 
 destroy_ks:
diff --git a/drivers/net/ovpn/netlink.c b/drivers/net/ovpn/netlink.c
index 5084531e5e0d..41bec3cf8066 100644
--- a/drivers/net/ovpn/netlink.c
+++ b/drivers/net/ovpn/netlink.c
@@ -974,7 +974,7 @@ int ovpn_nl_key_new_doit(struct sk_buff *skb, struct genl_info *info)
 {
 	struct nlattr *attrs[OVPN_A_KEYCONF_MAX + 1];
 	struct ovpn_priv *ovpn = info->user_ptr[0];
-	struct ovpn_peer_key_reset pkr;
+	struct ovpn_peer_key_reset pkr = {};
 	struct ovpn_peer *peer;
 	u32 peer_id;
 	int ret;
@@ -1009,12 +1009,14 @@ int ovpn_nl_key_new_doit(struct sk_buff *skb, struct genl_info *info)
 	pkr.key.cipher_alg = nla_get_u32(attrs[OVPN_A_KEYCONF_CIPHER_ALG]);
 
 	ret = ovpn_nl_get_key_dir(info, attrs[OVPN_A_KEYCONF_ENCRYPT_DIR],
-				  pkr.key.cipher_alg, &pkr.key.encrypt);
+				  pkr.key.cipher_alg,
+				  &pkr.key.direct.encrypt);
 	if (ret < 0)
 		return ret;
 
 	ret = ovpn_nl_get_key_dir(info, attrs[OVPN_A_KEYCONF_DECRYPT_DIR],
-				  pkr.key.cipher_alg, &pkr.key.decrypt);
+				  pkr.key.cipher_alg,
+				  &pkr.key.direct.decrypt);
 	if (ret < 0)
 		return ret;
 
-- 
2.56.1



_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
