Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C134E606A31A
	for <openvpn-devel@archiver.kernel.org>; Mon, 21 Dec 2026 11:22:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=PnWZidhP;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=jpA207H3;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=UOpePsbJ;
	dkim=neutral header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=HJELpjJZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=RYD/H44QwSHJXfHReuZxQpkmc3pofMuysAR9ip2aA70=; b=PnWZidhPQ1NKug
	vTDmgLP/2A3hVOlvRzHxQOOR4Gpz6pLQmFGCCDanhjzF6ywKbi20X3kGno7O0eTrKsC+f5h6KlewS
	gJswJ4Cf3+jxzg/XN9yeD9EIt/ovVpiUuIcYH4JVO989dWf8o6vrt8z2VhhLpzpZFqcJ6UPfZVIsT
	imE=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xfbSq-000000002Cb-20v7;
	Mon, 21 Dec 2026 11:22:00 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <ralf@mandelbit.com>) id 1xfbSW-00000000289-0n8X
 for openvpn-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 11:21:40 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=CMtu/SJ3lxHLysoel8jvuph714gIQiJm2Tqq27O0rnA=; b=jpA207H3tJsHnL39S5w9+ApTxe
 U6KcXzCtetk/LJiSoARmPTxdgq2OnS+ggrNWXNk+7OhVUp3X/SDuJ6cWO14KcNfLelpCgp1nSeRHe
 bAMlQkmU6znv3Rpd9aQvhmRWEwqS1FN9EqbL2/DkBbO+rar2Hpe25Q4brPqwwpt0QNq4=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=CMtu/SJ3lxHLysoel8jvuph714gIQiJm2Tqq27O0rnA=; b=UOpePsbJRowpFKLISqANtQFHNC
 U6NC+obodrhzsy2hmEXNBuNeoKhNMXfEbO/A1HGRxc14pkbWFVdO502/57Hhrio4po/ycvdnqypEQ
 7H7nBa4Zlx5rL76s1FK60wrexxrst2+wOqP/znUiaycdmmjhBnEX7+0cUhdVtpgrfh8U=;
Received: from mout-b-201.mailbox.org ([195.10.208.61])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xfbSQ-000000007De-0t8B for openvpn-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 11:21:40 +0000
Received: from smtp1.mailbox.org (smtp1.mailbox.org
 [IPv6:2001:67c:2050:b231:465::1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-b-201.mailbox.org (Postfix) with ESMTPS id 4jtG6Y6rBHzLm0F
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 21 Dec 2026 12:21:25 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
 s=MBO0001; t=1797852086;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=CMtu/SJ3lxHLysoel8jvuph714gIQiJm2Tqq27O0rnA=;
 b=HJELpjJZ8G0SJw2GO7bub9agHpBtxZOkHIn22eUnzxcW6c6Xk18/sME+sO2pzXmQH8dG+1
 s6zfw8oIkvhW8GBZgg6deshbaIdk6c+sn8OSLebmvxYycymFiOrK8GGsXImxCa7zB2wLQm
 mnTEya51L/Kqw+qTb/bT+LY8/qVAcpU9k+wuBuPYf1FHLkNHkb+w4dryrIAtPQ9Iof2YOu
 ywHkahmGiod6/jM2i8RXVKOzj8po+qaklOp+uBfFc+lHq1dJJCrcvF3A1tgaTX/dEvZ5XN
 wQXKTvZ4Htq/gwDECmNfn2yDit3iA0D4pGlhNbMNk1F94I79zfGn28HzPIhvtA==
Authentication-Results: outgoing_mbo_mout; dkim=none;
 spf=pass (outgoing_mbo_mout: domain of ralf@mandelbit.com designates
 2001:67c:2050:b231:465::1 as permitted sender)
 smtp.mailfrom=ralf@mandelbit.com
From: Ralf Lici <ralf@mandelbit.com>
To: openvpn-devel@lists.sourceforge.net
Date: Mon, 21 Dec 2026 12:21:21 +0100
Message-ID: <199abbd8de6c05b1143cb33f08bcb58573c26049.1797850903.git.ralf@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797850903.git.ralf@mandelbit.com>
References: <cover.1797850903.git.ralf@mandelbit.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=30780; i=ralf@mandelbit.com;
 h=from:subject:message-id; bh=VGFxqtijCF/BUK0pylNbNJuMY833tCgtRFNcXbMAro0=;
 b=owGbwMvMwCV2eVsY21e+FY8ZT6slMWRrci8PkEuov+DetoMvjIFpR/e7C8e+C7uxRn4till36
 NY7O+a3HaUsDGJcDLJiiixTX/3+7HLqUOWDWokymDmsTCBDGLg4BWAi+8UZ/rtxMjw8rfxNXEbY
 +Nnad49dJv/RVmYMtWY5ac91rDckqpmRYc3BC3/W/Aibc3rn90KNp6XxtRk+Flbuouc7ym3vHwq
 8ygkA
X-Developer-Key: i=ralf@mandelbit.com; a=openpgp;
 fpr=95EAFBF344CAC279E07D1876D3B65606F50EA8E3
X-Rspamd-Queue-Id: 4jtG6Y6rBHzLm0F
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xfbSQ-000000007De-0t8B
Subject: [Openvpn-devel] [PATCH ovpn net-next v3 12/15] ovpn: handle epoch
 AEAD packet format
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

Add the epoch packet layout to the AEAD path. Epoch packets carry the
authentication tag at the tail and an 8-byte packet ID made of a 16-bit
epoch and a 48-bit counter. Let the transmit packet-ID state take its
limits from the key format, as the epoch counter is 48 bits wide.

Select the current RX key through RCU without serializing readers. When
a packet needs a retiring or future key, use a sequence counter to
obtain a coherent view of RX key state while keeping rx_lock on the
writer side. RCU and per-CPU context references protect the selected key
across concurrent replacement.

The receiver accepts packets up to two epochs ahead, whereas the
protocol draft suggests four. With AES-GCM an epoch covers about 1 TB,
so a peer only gets more than two epochs ahead after minutes of one-way
traffic at 100 Gbit/s with no return traffic, as reverse packets such as
TCP or QUIC ACKs advance both sides one epoch at a time. Keeping two
future keys per direction halves the number of prederived key contexts
held per key slot.

Direct packets keep the existing layout. Epoch keys are still not
accepted through netlink, and key promotion is added separately.

Signed-off-by: Ralf Lici <ralf@mandelbit.com>
---
No changes since v2 https://lore.kernel.org/openvpn-devel/0c00f2d55e77a3c382c28653a9a1b5ddf280f4f4.1797607706.git.ralf@mandelbit.com/

Changes since v1 https://lore.kernel.org/openvpn-devel/df767a2bc3a09a8e7ec9872981b52cc1a92bcfac.1797593732.git.ralf@mandelbit.com/
- Keep the new per-packet key slot fields in the first cacheline.

Changes since RFC v2 https://lore.kernel.org/openvpn-devel/2cc52c1ed08c310a554f800f4bf1bf0b3d78712f.1782986577.git.ralf@mandelbit.com/
- Look up the current RX key through RCU and retiring/future keys
  through a sequence counter instead of taking rx_lock for every epoch
  packet.
- Accept packets up to two epochs ahead instead of 16 and document why.
- Retrieve the replay state only after a packet has authenticated.
- Take the TX packet-ID limits from the key format.
- Move the epoch packet-ID helpers and layout constants here from 8/15.
- Drop redundant length checks in ovpn_decrypt_post.

Changes since RFC v1 https://lore.kernel.org/openvpn-devel/6536c6ad31267534d8daefb08b44f904ba7112da.1782919654.git.ralf@mandelbit.com/
- Size AEAD scatterlists from the actual direct/epoch entry count and
  mark the end on the last populated entry, avoiding an empty trailing
  SG entry for the epoch tail-tag layout.

 drivers/net/ovpn/crypto.h      |   8 +-
 drivers/net/ovpn/crypto_aead.c | 412 ++++++++++++++++++++-------------
 drivers/net/ovpn/crypto_key.c  |  16 +-
 drivers/net/ovpn/io.c          |  15 +-
 drivers/net/ovpn/pktid.c       |  11 +-
 drivers/net/ovpn/pktid.h       |  58 ++++-
 drivers/net/ovpn/proto.h       |   8 +
 7 files changed, 354 insertions(+), 174 deletions(-)

diff --git a/drivers/net/ovpn/crypto.h b/drivers/net/ovpn/crypto.h
index 888dd8299051..7af8e2701d3a 100644
--- a/drivers/net/ovpn/crypto.h
+++ b/drivers/net/ovpn/crypto.h
@@ -13,6 +13,7 @@
 #include <linux/kref.h>
 #include <linux/percpu-refcount.h>
 #include <linux/rcupdate.h>
+#include <linux/seqlock.h>
 #include <linux/workqueue.h>
 
 #include "crypto_epoch.h"
@@ -87,6 +88,9 @@ struct ovpn_crypto_key_slot {
 	struct ovpn_key_ctx __rcu *encrypt;
 	struct ovpn_key_ctx __rcu *decrypt;
 	struct ovpn_key_ctx __rcu *retiring_key;
+	unsigned int aad_size;
+	unsigned int payload_offset;
+	unsigned int tail_tag_size;
 
 	const char *alg_name;
 	struct ovpn_epoch_key epoch_key_send;
@@ -98,8 +102,10 @@ struct ovpn_crypto_key_slot {
 
 	/* protects encrypt and future_tx_keys */
 	spinlock_t tx_lock;
-	/* protects decrypt, retiring_key and future_rx_keys */
+	/* serializes updates to decrypt, retiring_key and future_rx_keys */
 	spinlock_t rx_lock;
+	/* detects concurrent updates during lockless RX key lookup */
+	seqcount_spinlock_t rx_seqcount;
 
 	struct kref refcount;
 };
diff --git a/drivers/net/ovpn/crypto_aead.c b/drivers/net/ovpn/crypto_aead.c
index 483f2426c7d1..3f240b6329be 100644
--- a/drivers/net/ovpn/crypto_aead.c
+++ b/drivers/net/ovpn/crypto_aead.c
@@ -41,17 +41,12 @@ bool ovpn_aead_decrypt_failure_record(struct ovpn_key_ctx *key)
 	       atomic_cmpxchg(&key->decrypt_failure_notified, 0, 1) == 0;
 }
 
-static int ovpn_aead_encap_overhead(const struct ovpn_key_ctx *key)
-{
-	return OVPN_AEAD_DIRECT_AAD_SIZE + crypto_aead_authsize(key->tfm);
-}
-
 /**
  * ovpn_aead_crypto_tmp_size - compute the size of a temporary object containing
  *			       an AEAD request structure with extra space for SG
  *			       and IV.
  * @tfm: the AEAD cipher handle
- * @nfrags: the number of fragments in the skb
+ * @sg_nents: the number of scatterlist entries
  *
  * This function calculates the size of a contiguous memory block that includes
  * the initialization vector (IV), the AEAD request, and an array of scatterlist
@@ -63,7 +58,7 @@ static int ovpn_aead_encap_overhead(const struct ovpn_key_ctx *key)
  * Return: the size of the temporary memory that needs to be allocated
  */
 static unsigned int ovpn_aead_crypto_tmp_size(struct crypto_aead *tfm,
-					      const unsigned int nfrags)
+					      const unsigned int sg_nents)
 {
 	unsigned int len = OVPN_NONCE_SIZE;
 
@@ -79,8 +74,8 @@ static unsigned int ovpn_aead_crypto_tmp_size(struct crypto_aead *tfm,
 	/* round up to the next multiple of the scatterlist alignment */
 	len = ALIGN(len, __alignof__(struct scatterlist));
 
-	/* add enough space for nfrags + 2 scatterlist entries */
-	len += array_size(sizeof(struct scatterlist), nfrags + 2);
+	/* add enough space for the scatterlist entries */
+	len += array_size(sizeof(struct scatterlist), sg_nents);
 	return len;
 }
 
@@ -147,11 +142,11 @@ static struct scatterlist *ovpn_aead_crypto_req_sg(struct crypto_aead *aead,
 int ovpn_aead_encrypt(struct ovpn_peer *peer, struct ovpn_crypto_key_slot *ks,
 		      struct sk_buff *skb)
 {
-	unsigned int plaintext_len, tag_size;
+	unsigned int plaintext_len, payload_sg_len, sg_nents, tag_size;
 	struct ovpn_key_ctx *key = NULL;
+	u64 aead_blocks, pktid, seq;
 	struct aead_request *req;
 	struct sk_buff *trailer;
-	u64 aead_blocks, pktid;
 	struct scatterlist *sg;
 	bool notify = false;
 	int nfrags, ret;
@@ -163,6 +158,18 @@ int ovpn_aead_encrypt(struct ovpn_peer *peer, struct ovpn_crypto_key_slot *ks,
 	ovpn_skb_cb(skb)->ks = ks;
 	plaintext_len = skb->len;
 
+	/* direct-key DATA_V2 wire format:
+	 * 48000001 00000005 7e7046bd 444a7e28 cc6387b1 64a4d6c1 380275a...
+	 * [ OP32 ] [seq # ] [             auth tag            ] [ payload ... ]
+	 *          [4-byte
+	 *          IV head]
+	 *
+	 * epoch-key DATA_V2 wire format:
+	 * 48000001 0001 000000000005 38.. 7e7046bd 444a7e28 cc6387b1 64a4d6c1
+	 * [ OP32 ] [ep] [  seq #   ] [pl] [             auth tag            ]
+	 *          [ 8B packet ID  ]
+	 */
+
 	key = ovpn_key_ctx_get(&ks->encrypt);
 	if (unlikely(!key))
 		return -ENOKEY;
@@ -170,68 +177,12 @@ int ovpn_aead_encrypt(struct ovpn_peer *peer, struct ovpn_crypto_key_slot *ks,
 
 	tag_size = crypto_aead_authsize(key->tfm);
 
-	/* Sample AEAD header format:
-	 * 48000001 00000005 7e7046bd 444a7e28 cc6387b1 64a4d6c1 380275a...
-	 * [ OP32 ] [seq # ] [             auth tag            ] [ payload ... ]
-	 *          [4-byte
-	 *          IV head]
-	 */
-
-	/* check that there's enough headroom in the skb for packet
-	 * encapsulation
-	 */
-	if (unlikely(skb_cow_head(skb, OVPN_HEAD_ROOM)))
-		return -ENOBUFS;
-
-	/* get number of skb frags and ensure that packet data is writable */
-	nfrags = skb_cow_data(skb, 0, &trailer);
-	if (unlikely(nfrags < 0))
-		return nfrags;
-
-	if (unlikely(nfrags + 2 > (MAX_SKB_FRAGS + 2)))
-		return -ENOSPC;
-
-	/* allocate temporary memory for iv, sg and req */
-	tmp = kmalloc(ovpn_aead_crypto_tmp_size(key->tfm, nfrags),
-		      GFP_ATOMIC);
-	if (unlikely(!tmp))
-		return -ENOMEM;
-
-	ovpn_skb_cb(skb)->crypto_tmp = tmp;
-
-	iv = ovpn_aead_crypto_tmp_iv(key->tfm, tmp);
-	req = ovpn_aead_crypto_tmp_req(key->tfm, iv);
-	sg = ovpn_aead_crypto_req_sg(key->tfm, req);
-
-	/* sg table:
-	 * 0: op, wire nonce (AD, len=OVPN_AEAD_DIRECT_AAD_SIZE),
-	 * 1, 2, 3, ..., n: payload,
-	 * n+1: auth_tag (len=tag_size)
-	 */
-	sg_init_table(sg, nfrags + 2);
-
-	/* build scatterlist to encrypt packet payload */
-	ret = skb_to_sgvec_nomark(skb, sg + 1, 0, skb->len);
-	if (unlikely(ret < 0)) {
-		netdev_err(peer->ovpn->dev,
-			   "encrypt: cannot map skb to sg: %d\n", ret);
-		return ret;
-	}
-
-	/* append auth_tag onto scatterlist */
-	__skb_push(skb, tag_size);
-	sg_set_buf(sg + ret + 1, skb->data, tag_size);
-
-	/* obtain packet ID, which is used both as a first
-	 * 4 bytes of nonce and last 4 bytes of associated data.
-	 */
-	ret = ovpn_pktid_xmit_next(&key->pktid_xmit, &pktid);
+	ret = ovpn_pktid_xmit_next(&key->pktid_xmit, &seq);
 	if (unlikely(ret < 0))
 		return ret;
 	notify = ret > 0;
 
-	aead_blocks = ovpn_aead_limit_blocks(ks->cipher_alg,
-					     OVPN_AEAD_DIRECT_AAD_SIZE,
+	aead_blocks = ovpn_aead_limit_blocks(ks->cipher_alg, ks->aad_size,
 					     plaintext_len);
 	ret = ovpn_key_usage_xmit(&key->xmit_usage, &ks->xmit_limit,
 				  aead_blocks);
@@ -242,91 +193,34 @@ int ovpn_aead_encrypt(struct ovpn_peer *peer, struct ovpn_crypto_key_slot *ks,
 	/* notify userspace once when either the packet-ID space or AEAD usage
 	 * limit is crossed, or retry with a later packet if sending fails
 	 */
-	if (unlikely(notify) &&
+	if (unlikely(notify) && !ks->epoch_format &&
 	    !atomic_read(&key->xmit_rekey_notified) &&
 	    !atomic_xchg(&key->xmit_rekey_notified, 1) &&
 	    ovpn_nl_key_swap_notify(peer, ks->key_id))
 		atomic_set(&key->xmit_rekey_notified, 0);
 
-	/* concat 4 bytes packet id and 8 bytes nonce tail into 12 bytes
-	 * nonce
+	/* check that there's enough headroom in the skb for packet
+	 * encapsulation
 	 */
-	ovpn_pktid_aead_write(pktid, key->implicit_iv, iv);
+	if (unlikely(skb_cow_head(skb, OVPN_HEAD_ROOM)))
+		return -ENOBUFS;
 
-	/* make space for packet id and push it to the front */
-	__skb_push(skb, OVPN_NONCE_WIRE_SIZE);
-	memcpy(skb->data, iv, OVPN_NONCE_WIRE_SIZE);
-
-	/* add packet op as head of additional data */
-	op = ovpn_opcode_compose(OVPN_DATA_V2, ks->key_id, peer->tx_id);
-	__skb_push(skb, OVPN_OPCODE_SIZE);
-	BUILD_BUG_ON(sizeof(op) != OVPN_OPCODE_SIZE);
-	*((__force __be32 *)skb->data) = htonl(op);
-
-	/* AEAD Additional data */
-	sg_set_buf(sg, skb->data, OVPN_AEAD_DIRECT_AAD_SIZE);
-
-	/* setup async crypto operation */
-	aead_request_set_tfm(req, key->tfm);
-	aead_request_set_callback(req, 0, ovpn_encrypt_post, skb);
-	aead_request_set_crypt(req, sg, sg,
-			       skb->len - ovpn_aead_encap_overhead(key), iv);
-	aead_request_set_ad(req, OVPN_AEAD_DIRECT_AAD_SIZE);
-
-	/* encrypt it */
-	return crypto_aead_encrypt(req);
-}
-
-int ovpn_aead_decrypt(struct ovpn_peer *peer, struct ovpn_crypto_key_slot *ks,
-		      struct sk_buff *skb)
-{
-	unsigned int payload_offset, tag_size;
-	struct ovpn_key_ctx *key = NULL;
-	int ret, payload_len, nfrags;
-	struct aead_request *req;
-	struct sk_buff *trailer;
-	struct scatterlist *sg;
-	void *tmp;
-	u8 *iv;
-
-	ovpn_skb_cb(skb)->peer = peer;
-	ovpn_skb_cb(skb)->ks = ks;
-
-	key = ovpn_key_ctx_get(&ks->decrypt);
-	if (unlikely(!key))
-		return -ENOKEY;
-	ovpn_skb_cb(skb)->key = key;
-
-	tag_size = crypto_aead_authsize(key->tfm);
-	payload_offset = OVPN_AEAD_DIRECT_TAG_OFFSET + tag_size;
-	payload_len = skb->len - payload_offset;
-
-	ovpn_skb_cb(skb)->payload_offset = payload_offset;
-
-	/* sanity check on packet size, payload size must be >= 0 */
-	if (unlikely(payload_len < 0))
-		return -EINVAL;
-
-	if (unlikely(ovpn_aead_decrypt_failure_exceeded(key)))
-		return -EKEYREJECTED;
-
-	/* Prepare the skb data buffer to be accessed up until the auth tag.
-	 * This is required because this area is directly mapped into the sg
-	 * list.
-	 */
-	if (unlikely(!pskb_may_pull(skb, payload_offset)))
-		return -ENODATA;
-
-	/* get number of skb frags and ensure that packet data is writable */
-	nfrags = skb_cow_data(skb, 0, &trailer);
+	/* ensure packet data is writable and epoch tag tailroom exists */
+	nfrags = skb_cow_data(skb, ks->tail_tag_size, &trailer);
 	if (unlikely(nfrags < 0))
 		return nfrags;
 
-	if (unlikely(nfrags + 2 > (MAX_SKB_FRAGS + 2)))
+	sg_nents = nfrags + 1 + !ks->tail_tag_size;
+	if (unlikely(sg_nents > MAX_SKB_FRAGS + 2))
 		return -ENOSPC;
 
+	/* epoch packets place the authentication tag after payload */
+	if (ks->tail_tag_size)
+		pskb_put(skb, trailer, ks->tail_tag_size);
+	payload_sg_len = plaintext_len + ks->tail_tag_size;
+
 	/* allocate temporary memory for iv, sg and req */
-	tmp = kmalloc(ovpn_aead_crypto_tmp_size(key->tfm, nfrags),
+	tmp = kmalloc(ovpn_aead_crypto_tmp_size(key->tfm, sg_nents),
 		      GFP_ATOMIC);
 	if (unlikely(!tmp))
 		return -ENOMEM;
@@ -338,39 +232,245 @@ int ovpn_aead_decrypt(struct ovpn_peer *peer, struct ovpn_crypto_key_slot *ks,
 	sg = ovpn_aead_crypto_req_sg(key->tfm, req);
 
 	/* sg table:
-	 * 0: op, wire nonce (AD, len=OVPN_AEAD_DIRECT_AAD_SIZE),
-	 * 1, 2, 3, ..., n: payload,
-	 * n+1: auth_tag (len=tag_size)
+	 * 0: op, packet ID (AD, len=ks->aad_size),
+	 * 1, 2, 3, ..., n: payload and epoch auth_tag,
+	 * n+1: direct auth_tag (len=tag_size)
 	 */
-	sg_init_table(sg, nfrags + 2);
+	sg_init_table(sg, sg_nents);
+
+	/* build scatterlist to encrypt packet payload */
+	ret = skb_to_sgvec_nomark(skb, sg + 1, 0, payload_sg_len);
+	if (unlikely(ret < 0)) {
+		netdev_err(peer->ovpn->dev,
+			   "encrypt: cannot map skb to sg: %d\n", ret);
+		return ret;
+	}
+
+	if (!ks->tail_tag_size) {
+		/* direct packets prepend the tag before payload */
+		__skb_push(skb, tag_size);
+		sg_set_buf(sg + ret + 1, skb->data, tag_size);
+	}
+	sg_mark_end(sg + ret + !ks->tail_tag_size);
+
+	/* create the AEAD IV from packet ID and implicit IV */
+	pktid = ovpn_pktid_aead_write(ks->epoch_format, key->epoch, seq,
+				      key->implicit_iv, iv);
+
+	/* prepend the associated data */
+	__skb_push(skb, ks->aad_size);
+	op = ovpn_opcode_compose(OVPN_DATA_V2, ks->key_id, peer->tx_id);
+	BUILD_BUG_ON(sizeof(op) != OVPN_OPCODE_SIZE);
+	*((__force __be32 *)skb->data) = htonl(op);
+	/* packet ID is 64 bits for epoch packets and 32 bits otherwise */
+	ovpn_pktid_wire_write(skb->data + OVPN_OPCODE_SIZE,
+			      ks->epoch_format, pktid);
+
+	/* AEAD Additional data */
+	sg_set_buf(sg, skb->data, ks->aad_size);
+
+	/* setup async crypto operation */
+	aead_request_set_tfm(req, key->tfm);
+	aead_request_set_callback(req, 0, ovpn_encrypt_post, skb);
+	aead_request_set_crypt(req, sg, sg, plaintext_len, iv);
+	aead_request_set_ad(req, ks->aad_size);
+
+	/* encrypt it */
+	return crypto_aead_encrypt(req);
+}
+
+/**
+ * ovpn_aead_decrypt_key - get the decrypt key matching a packet epoch
+ * @ks: key slot containing RX epoch state
+ * @pkt_epoch: epoch decoded from the packet ID
+ *
+ * Direct-key packets must carry epoch 0. Epoch RX first tries the current key,
+ * then the retiring key for reordered packets, and finally the future ring. A
+ * future key is returned only for authentication; promotion happens after the
+ * packet has authenticated.
+ *
+ * Return: referenced key context or an error pointer.
+ */
+static struct ovpn_key_ctx *
+ovpn_aead_decrypt_key(struct ovpn_crypto_key_slot *ks, u16 pkt_epoch)
+{
+	u16 current_epoch, epoch_diff, index;
+	struct ovpn_key_ctx *key;
+	unsigned int sequence;
+
+	/* direct packet decoding always reports epoch 0 */
+	if (!ks->epoch_format) {
+		key = ovpn_key_ctx_get(&ks->decrypt);
+		return key ?: ERR_PTR(-ENOKEY);
+	}
+
+	/* current epoch needs no multi-pointer snapshot */
+	key = ovpn_key_ctx_get(&ks->decrypt);
+	if (key) {
+		if (likely(key->epoch == pkt_epoch))
+			return key;
+		ovpn_key_ctx_put(key);
+	}
+
+	/* RCU protects candidates while the seqcount validates the snapshot */
+	rcu_read_lock();
+retry:
+	sequence = read_seqcount_begin(&ks->rx_seqcount);
+	key = rcu_dereference(ks->decrypt);
+	if (unlikely(!key)) {
+		key = ERR_PTR(-ENOKEY);
+		goto validate;
+	}
+	/* current key is the expected RX path */
+	if (likely(key->epoch == pkt_epoch))
+		goto validate;
+	current_epoch = key->epoch;
+
+	key = rcu_dereference(ks->retiring_key);
+	/* retiring key accepts late packets from the previous epoch */
+	if (unlikely(key && key->epoch == pkt_epoch))
+		goto validate;
+
+	key = ERR_PTR(-ERANGE);
+	if (unlikely(pkt_epoch < current_epoch))
+		goto validate;
+	/* stay away from the epoch range where future refill wraps */
+	if (unlikely(pkt_epoch >
+		     OVPN_MAX_EPOCH - OVPN_EPOCH_FUTURE_KEYS_COUNT - 1))
+		goto validate;
+
+	epoch_diff = pkt_epoch - current_epoch;
+	if (unlikely(epoch_diff > OVPN_EPOCH_FUTURE_KEYS_COUNT))
+		goto validate;
+
+	/* future keys start at tail/current_epoch + 1 */
+	index = (READ_ONCE(ks->future_rx_keys.tail) + epoch_diff - 1) %
+		OVPN_EPOCH_FUTURE_KEYS_COUNT;
+	key = rcu_dereference(ks->future_rx_keys.keys[index]);
+	if (unlikely(!key || key->epoch != pkt_epoch))
+		key = ERR_PTR(-ENOKEY);
+
+validate:
+	if (read_seqcount_retry(&ks->rx_seqcount, sequence))
+		goto retry;
+	/* the candidate may have been retired after validating the snapshot */
+	if (!IS_ERR(key) &&
+	    unlikely(!percpu_ref_tryget_live_rcu(&key->refcount)))
+		goto retry;
+
+	rcu_read_unlock();
+	return key;
+}
+
+int ovpn_aead_decrypt(struct ovpn_peer *peer, struct ovpn_crypto_key_slot *ks,
+		      struct sk_buff *skb)
+{
+	unsigned int payload_offset, payload_sg_len, sg_nents, tag_size;
+	int ret, payload_len, nfrags;
+	struct ovpn_key_ctx *key;
+	struct aead_request *req;
+	struct sk_buff *trailer;
+	struct scatterlist *sg;
+	u16 pkt_epoch;
+	u64 pkt_seq;
+	void *tmp;
+	u8 *iv;
+
+	payload_offset = ks->payload_offset;
+	ovpn_skb_cb(skb)->payload_offset = payload_offset;
+	ovpn_skb_cb(skb)->peer = peer;
+	ovpn_skb_cb(skb)->ks = ks;
+
+	if (unlikely(skb->len < payload_offset))
+		return -EINVAL;
+	payload_len = skb->len - payload_offset;
+	if (ks->tail_tag_size) {
+		if (unlikely(payload_len < ks->tail_tag_size))
+			return -EINVAL;
+		payload_len -= ks->tail_tag_size;
+	}
+
+	/* sanity check on packet size, payload size must be >= 0 */
+	if (unlikely(payload_len < 0))
+		return -EINVAL;
+
+	/* make additional data contiguous for sg[0] */
+	if (unlikely(!pskb_may_pull(skb, payload_offset)))
+		return -ENODATA;
+
+	/* epoch packet ID includes both epoch and per-epoch counter */
+	pkt_seq = ovpn_pktid_read(skb->data + OVPN_OPCODE_SIZE,
+				  ks->epoch_format, &pkt_epoch);
+	key = ovpn_aead_decrypt_key(ks, pkt_epoch);
+	if (IS_ERR(key))
+		return PTR_ERR(key);
+	ovpn_skb_cb(skb)->key = key;
+
+	if (unlikely(ovpn_aead_decrypt_failure_exceeded(key)))
+		return -EKEYREJECTED;
+
+	tag_size = crypto_aead_authsize(key->tfm);
+	/* epoch tag is at the tail and remains in the crypto input */
+	payload_sg_len = payload_len + ks->tail_tag_size;
+
+	/* get number of skb frags and ensure that packet data is writable */
+	nfrags = skb_cow_data(skb, 0, &trailer);
+	if (unlikely(nfrags < 0))
+		return nfrags;
+
+	sg_nents = nfrags + 1 + !ks->tail_tag_size;
+	if (unlikely(sg_nents > MAX_SKB_FRAGS + 2))
+		return -ENOSPC;
+
+	/* allocate temporary memory for iv, sg and req */
+	tmp = kmalloc(ovpn_aead_crypto_tmp_size(key->tfm, sg_nents),
+		      GFP_ATOMIC);
+	if (unlikely(!tmp))
+		return -ENOMEM;
+
+	ovpn_skb_cb(skb)->crypto_tmp = tmp;
+
+	iv = ovpn_aead_crypto_tmp_iv(key->tfm, tmp);
+	req = ovpn_aead_crypto_tmp_req(key->tfm, iv);
+	sg = ovpn_aead_crypto_req_sg(key->tfm, req);
+
+	/* sg table:
+	 * 0: op, packet ID (AD, len=ks->aad_size),
+	 * 1, 2, 3, ..., n: payload and epoch auth_tag,
+	 * n+1: direct auth_tag (len=tag_size)
+	 */
+	sg_init_table(sg, sg_nents);
 
 	/* packet op is head of additional data */
-	sg_set_buf(sg, skb->data, OVPN_AEAD_DIRECT_AAD_SIZE);
+	sg_set_buf(sg, skb->data, ks->aad_size);
 
 	/* build scatterlist to decrypt packet payload */
-	ret = skb_to_sgvec_nomark(skb, sg + 1, payload_offset, payload_len);
+	ret = skb_to_sgvec_nomark(skb, sg + 1, payload_offset,
+				  payload_sg_len);
 	if (unlikely(ret < 0)) {
 		netdev_err(peer->ovpn->dev,
 			   "decrypt: cannot map skb to sg: %d\n", ret);
 		return ret;
 	}
 
-	/* append auth_tag onto scatterlist */
-	sg_set_buf(sg + ret + 1, skb->data + OVPN_AEAD_DIRECT_TAG_OFFSET,
-		   tag_size);
+	if (!ks->tail_tag_size) {
+		/* direct tag is prepended; epoch tag is in payload sg */
+		sg_set_buf(sg + ret + 1,
+			   skb->data + OVPN_AEAD_DIRECT_TAG_OFFSET,
+			   tag_size);
+	}
+	sg_mark_end(sg + ret + !ks->tail_tag_size);
 
-	/* copy nonce into IV buffer */
-	memcpy(iv, skb->data + OVPN_AEAD_DIRECT_PKTID_OFFSET,
-	       OVPN_NONCE_WIRE_SIZE);
-	memcpy(iv + OVPN_NONCE_WIRE_SIZE,
-	       key->implicit_iv + OVPN_NONCE_WIRE_SIZE, OVPN_NONCE_TAIL_SIZE);
+	/* rebuild the AEAD IV from packet ID and implicit IV */
+	ovpn_pktid_aead_write(ks->epoch_format, pkt_epoch, pkt_seq,
+			      key->implicit_iv, iv);
 
 	/* setup async crypto operation */
 	aead_request_set_tfm(req, key->tfm);
 	aead_request_set_callback(req, 0, ovpn_decrypt_post, skb);
 	aead_request_set_crypt(req, sg, sg, payload_len + tag_size, iv);
 
-	aead_request_set_ad(req, OVPN_AEAD_DIRECT_AAD_SIZE);
+	aead_request_set_ad(req, ks->aad_size);
 
 	/* decrypt it */
 	return crypto_aead_decrypt(req);
diff --git a/drivers/net/ovpn/crypto_key.c b/drivers/net/ovpn/crypto_key.c
index 1255fc7b7530..fb4ff9b864fd 100644
--- a/drivers/net/ovpn/crypto_key.c
+++ b/drivers/net/ovpn/crypto_key.c
@@ -153,7 +153,8 @@ struct ovpn_pktid_recv *ovpn_key_ctx_replay_state(struct ovpn_key_ctx *key)
 static struct ovpn_key_ctx *
 ovpn_key_ctx_new(const char *title, const char *alg_name,
 		 const u8 *cipher_key, unsigned int cipher_key_len,
-		 const u8 *implicit_iv, u16 epoch, bool encrypt)
+		 const u8 *implicit_iv, u16 epoch, bool epoch_format,
+		 bool encrypt)
 {
 	struct ovpn_key_ctx *key;
 	int ret;
@@ -178,7 +179,7 @@ ovpn_key_ctx_new(const char *title, const char *alg_name,
 	INIT_WORK(&key->free_work, ovpn_key_ctx_free_work);
 	/* RX replay state is allocated on first authenticated use */
 	if (encrypt)
-		ovpn_pktid_xmit_init(&key->pktid_xmit);
+		ovpn_pktid_xmit_init(&key->pktid_xmit, epoch_format);
 
 	ret = percpu_ref_init(&key->refcount, ovpn_key_ctx_release, 0,
 			      GFP_KERNEL);
@@ -212,7 +213,7 @@ ovpn_key_ctx_create_direct(bool encrypt, const char *alg_name,
 
 	key = ovpn_key_ctx_new(encrypt ? "encrypt" : "decrypt", alg_name,
 			       dir->cipher_key, dir->cipher_key_size,
-			       implicit_iv, 0, encrypt);
+			       implicit_iv, 0, false, encrypt);
 	memzero_explicit(implicit_iv, sizeof(implicit_iv));
 
 	return key;
@@ -234,7 +235,7 @@ ovpn_key_ctx_create_epoch(bool encrypt, const char *alg_name,
 
 	key = ovpn_key_ctx_new(encrypt ? "encrypt" : "decrypt", alg_name,
 			       cipher_key, epoch_key->cipher_key_len,
-			       implicit_iv, epoch_key->epoch, encrypt);
+			       implicit_iv, epoch_key->epoch, true, encrypt);
 
 out:
 	memzero_explicit(cipher_key, sizeof(cipher_key));
@@ -393,10 +394,17 @@ ovpn_crypto_key_slot_new(const struct ovpn_key_config *kc)
 	kref_init(&ks->refcount);
 	spin_lock_init(&ks->tx_lock);
 	spin_lock_init(&ks->rx_lock);
+	seqcount_spinlock_init(&ks->rx_seqcount, &ks->rx_lock);
 	ks->key_id = kc->key_id;
 	ks->cipher_alg = kc->cipher_alg;
 	ks->alg_name = alg_name;
 	ks->epoch_format = kc->use_epoch_keys;
+	ks->aad_size = kc->use_epoch_keys ? OVPN_AEAD_EPOCH_AAD_SIZE :
+					     OVPN_AEAD_DIRECT_AAD_SIZE;
+	ks->payload_offset = kc->use_epoch_keys ?
+			     OVPN_AEAD_EPOCH_AAD_SIZE :
+			     OVPN_AEAD_DIRECT_TAG_OFFSET + OVPN_AEAD_TAG_SIZE;
+	ks->tail_tag_size = kc->use_epoch_keys ? OVPN_AEAD_TAG_SIZE : 0;
 	ovpn_key_usage_limit_init(&ks->xmit_limit, kc->cipher_alg);
 
 	if (kc->use_epoch_keys) {
diff --git a/drivers/net/ovpn/io.c b/drivers/net/ovpn/io.c
index 13ee3d4636c6..4d6502c4f93e 100644
--- a/drivers/net/ovpn/io.c
+++ b/drivers/net/ovpn/io.c
@@ -114,8 +114,9 @@ void ovpn_decrypt_post(void *data, int ret)
 	struct ovpn_socket *sock;
 	struct ovpn_key_ctx *key;
 	struct ovpn_peer *peer;
+	u16 pkt_epoch;
 	__be16 proto;
-	__be32 *pid;
+	u64 pktid;
 
 	/* crypto is happening asynchronously. this function will be called
 	 * again later by the crypto callback with a proper return code
@@ -134,6 +135,7 @@ void ovpn_decrypt_post(void *data, int ret)
 	if (unlikely(ret == -EBADMSG)) {
 		/* retry with a later failure if sending fails */
 		if (key && unlikely(ovpn_aead_decrypt_failure_record(key)) &&
+		    !ks->epoch_format &&
 		    ovpn_nl_key_swap_notify(peer, ks->key_id))
 			atomic_set(&key->decrypt_failure_notified, 0);
 		goto drop;
@@ -147,9 +149,9 @@ void ovpn_decrypt_post(void *data, int ret)
 	if (unlikely(!pktid_recv))
 		goto drop;
 
-	/* PID sits after the op */
-	pid = (__force __be32 *)(skb->data + OVPN_AEAD_DIRECT_PKTID_OFFSET);
-	ret = ovpn_pktid_recv(pktid_recv, ntohl(*pid), 0);
+	pktid = ovpn_pktid_read(skb->data + OVPN_OPCODE_SIZE,
+				ks->epoch_format, &pkt_epoch);
+	ret = ovpn_pktid_recv(pktid_recv, pktid, 0);
 	if (unlikely(ret < 0)) {
 		net_err_ratelimited("%s: PKT ID RX error for peer %u: %d\n",
 				    netdev_name(peer->ovpn->dev), peer->id,
@@ -157,6 +159,11 @@ void ovpn_decrypt_post(void *data, int ret)
 		goto drop;
 	}
 
+	/* drop the epoch-format tail tag */
+	if (ks->tail_tag_size &&
+	    unlikely(pskb_trim(skb, skb->len - ks->tail_tag_size)))
+		goto drop;
+
 	/* keep track of last received authenticated packet for keepalive */
 	WRITE_ONCE(peer->last_recv, ktime_get_boottime_seconds());
 
diff --git a/drivers/net/ovpn/pktid.c b/drivers/net/ovpn/pktid.c
index e9b5e0f7f53d..fcdd8f18d45d 100644
--- a/drivers/net/ovpn/pktid.c
+++ b/drivers/net/ovpn/pktid.c
@@ -17,11 +17,16 @@
 #include "main.h"
 #include "pktid.h"
 
-void ovpn_pktid_xmit_init(struct ovpn_pktid_xmit *pid)
+void ovpn_pktid_xmit_init(struct ovpn_pktid_xmit *pid, bool epoch_format)
 {
 	atomic64_set(&pid->seq_num, 1);
-	pid->limit.soft = PKTID_XMIT_REKEY_NOTIFY;
-	pid->limit.hard = PKTID_DIRECT_MAX;
+	if (epoch_format) {
+		pid->limit.soft = U64_MAX;
+		pid->limit.hard = PKTID_EPOCH_SEQ_MAX;
+	} else {
+		pid->limit.soft = PKTID_XMIT_REKEY_NOTIFY;
+		pid->limit.hard = PKTID_DIRECT_MAX;
+	}
 }
 
 void ovpn_pktid_recv_init(struct ovpn_pktid_recv *pr)
diff --git a/drivers/net/ovpn/pktid.h b/drivers/net/ovpn/pktid.h
index b4757f33a184..102506981509 100644
--- a/drivers/net/ovpn/pktid.h
+++ b/drivers/net/ovpn/pktid.h
@@ -13,6 +13,9 @@
 #include "crypto_limits.h"
 #include "proto.h"
 
+#include <linux/bitfield.h>
+#include <linux/unaligned.h>
+
 /* If no packets received for this length of time, set a backtrack floor
  * at highest received packet ID thus far.
  */
@@ -23,6 +26,9 @@
  */
 #define PKTID_XMIT_REKEY_NOTIFY 0xff000000U
 #define PKTID_DIRECT_MAX U32_MAX
+#define PKTID_EPOCH_SEQ_MAX GENMASK_ULL(47, 0)
+#define PKTID_EPOCH_MASK GENMASK_ULL(63, 48)
+#define PKTID_EPOCH_SEQ_MASK GENMASK_ULL(47, 0)
 
 /* Packet-ID state for transmitter */
 struct ovpn_pktid_xmit {
@@ -89,19 +95,59 @@ static inline int ovpn_pktid_xmit_next(struct ovpn_pktid_xmit *pid, u64 *pktid)
 	return seq_num >= pid->limit.soft;
 }
 
-/* write the direct-key AEAD IV to dest */
-static inline void ovpn_pktid_aead_write(const u32 pktid,
-					 const u8 implicit_iv[],
-					 unsigned char *dest)
+/* write the AEAD IV to dest and return the wire packet ID */
+static inline u64 ovpn_pktid_aead_write(bool epoch_format, u16 epoch, u64 seq,
+					const u8 implicit_iv[],
+					unsigned char *dest)
 {
-	*(__force __be32 *)(dest) = htonl(pktid);
+	u64 pktid;
+
+	if (epoch_format) {
+		/* epoch packets carry a 16-bit epoch and 48-bit counter */
+		pktid = FIELD_PREP(PKTID_EPOCH_MASK, epoch) |
+			FIELD_PREP(PKTID_EPOCH_SEQ_MASK, seq);
+		put_unaligned_be64(pktid ^ get_unaligned_be64(implicit_iv),
+				   dest);
+		memcpy(dest + OVPN_EPOCH_NONCE_WIRE_SIZE,
+		       implicit_iv + OVPN_EPOCH_NONCE_WIRE_SIZE,
+		       OVPN_NONCE_SIZE - OVPN_EPOCH_NONCE_WIRE_SIZE);
+		return pktid;
+	}
+
+	put_unaligned_be32(seq, dest);
 	BUILD_BUG_ON(OVPN_NONCE_WIRE_SIZE + OVPN_NONCE_TAIL_SIZE !=
 		     OVPN_NONCE_SIZE);
 	memcpy(dest + OVPN_NONCE_WIRE_SIZE,
 	       implicit_iv + OVPN_NONCE_WIRE_SIZE, OVPN_NONCE_TAIL_SIZE);
+
+	return seq;
 }
 
-void ovpn_pktid_xmit_init(struct ovpn_pktid_xmit *pid);
+static inline u64 ovpn_pktid_read(const u8 *buf, bool epoch_format,
+				  u16 *epoch)
+{
+	u64 pktid;
+
+	if (epoch_format) {
+		pktid = get_unaligned_be64(buf);
+		*epoch = FIELD_GET(PKTID_EPOCH_MASK, pktid);
+		return FIELD_GET(PKTID_EPOCH_SEQ_MASK, pktid);
+	}
+
+	*epoch = 0;
+	return get_unaligned_be32(buf);
+}
+
+static inline void ovpn_pktid_wire_write(u8 *buf, bool epoch_format,
+					 u64 pktid)
+{
+	if (epoch_format)
+		put_unaligned_be64(pktid, buf);
+	else
+		put_unaligned_be32(pktid, buf);
+}
+
+void ovpn_pktid_xmit_init(struct ovpn_pktid_xmit *pid, bool epoch_format);
 void ovpn_pktid_recv_init(struct ovpn_pktid_recv *pr);
 
 int ovpn_pktid_recv(struct ovpn_pktid_recv *pr, u64 pkt_id, u32 pkt_time);
diff --git a/drivers/net/ovpn/proto.h b/drivers/net/ovpn/proto.h
index 3e09c30b473c..ea1e4f07d3b9 100644
--- a/drivers/net/ovpn/proto.h
+++ b/drivers/net/ovpn/proto.h
@@ -37,6 +37,7 @@
  * and is normally the head of the IV
  */
 #define OVPN_NONCE_WIRE_SIZE (OVPN_NONCE_SIZE - OVPN_NONCE_TAIL_SIZE)
+#define OVPN_EPOCH_NONCE_WIRE_SIZE	8
 
 #define OVPN_OPCODE_SIZE		4 /* DATA_V2 opcode size */
 #define OVPN_OPCODE_KEYID_MASK		0x07000000
@@ -56,6 +57,13 @@
 					 OVPN_NONCE_WIRE_SIZE)
 #define OVPN_AEAD_DIRECT_AAD_SIZE	OVPN_AEAD_DIRECT_TAG_OFFSET
 
+/* epoch-key AEAD packet layout */
+#define OVPN_AEAD_EPOCH_OP_OFFSET	0
+#define OVPN_AEAD_EPOCH_PKTID_OFFSET	(OVPN_AEAD_EPOCH_OP_OFFSET + \
+					 OVPN_OPCODE_SIZE)
+#define OVPN_AEAD_EPOCH_AAD_SIZE	(OVPN_AEAD_EPOCH_PKTID_OFFSET + \
+					 OVPN_EPOCH_NONCE_WIRE_SIZE)
+
 #define OVPN_PEER_ID_UNDEF		0x00FFFFFF
 
 /**
-- 
2.56.1



_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
