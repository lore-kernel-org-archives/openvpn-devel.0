Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36026606A33C
	for <openvpn-devel@archiver.kernel.org>; Mon, 21 Dec 2026 11:21:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=hY2j4MEV;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Yd3kS8tu;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=E5NvE7Er;
	dkim=neutral header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=ydRP8T+r
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=jmQRbO9II9SHKt3e29V1+7IaZ3GcFevya1FAoAsUB1k=; b=hY2j4MEVLRhpa0
	FhPBV4JFBN1bTNkMN0ir2V92c3zoF159rGuxAOU+yBxxzjhVgnJHUbhPwh3AJ4/Gfyh97LcV6egg5
	271aTIqcPprL0IcNt7iQMhoSbeEx6wbisbtUl9J6PiwKXLwYYAoJOJC8ubgRI4xT3qk3Wmq13lDWB
	KQ4=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xfbSS-0000000026U-05QD;
	Mon, 21 Dec 2026 11:21:36 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <ralf@mandelbit.com>) id 1xfbSO-0000000026E-317k
 for openvpn-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 11:21:34 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=F0ZKISHljJ944pTFb5hYMRp1BsekMd/ct8uxFC8IEfw=; b=Yd3kS8tuzL4S5rvmAOfrSwitiM
 bmAZmJTjwCcb6rbofqiNwNh+zTZeKBPCb7b+I2EyozcYf2TFUWDGiyr4UVcWTdZO0LaQDesptCLbF
 Ouzp5DaHETM4jgNJmxavqDiwhGwYbm99UDjlkErzt8nDEViWTfcrZtUjp4eDqairFb9k=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=F0ZKISHljJ944pTFb5hYMRp1BsekMd/ct8uxFC8IEfw=; b=E5NvE7Erb4TIvN6LWvmuXlB++W
 6tkfcWoeiPYAtLFl79VnIRbJycUboZKIsVp7K8gFPFDyFfAZKnYNcWc7Z+PAKO8mjYSc3hKKvZSX/
 spQOC5nSBrzRp+HEG31MdvzHRJoondVk5n4bHRyaahEuxcJrgJJuzSUggGmwQL7iGaOs=;
Received: from mout-b-201.mailbox.org ([195.10.208.61])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xfbSM-000000007DP-3ojC for openvpn-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 11:21:32 +0000
Received: from smtp1.mailbox.org (smtp1.mailbox.org
 [IPv6:2001:67c:2050:b231:465::1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-b-201.mailbox.org (Postfix) with ESMTPS id 4jtG6V2lzJzLlrV
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 21 Dec 2026 12:21:22 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
 s=MBO0001; t=1797852082;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=F0ZKISHljJ944pTFb5hYMRp1BsekMd/ct8uxFC8IEfw=;
 b=ydRP8T+rz6fN4KaYBrcI9GrDRuImqZNmuO37QcURMN/O1+pzl+KaJAkx3oPe2yqukiBMB7
 W2nyoL0iVGzC9jCO14NVCVxaCxQifVIGfGGIBNEa+SFFJSJ/LCDewcKgDCIoYsA9Fhm2uB
 Ih3DjKmgq55bUIkdPK1cEtouoJDUSTeXgsdVtg67/2rn980OdZzW53VqoE+XuY0oG/phtH
 VA+htX1Y7TBqKNfQv9RbaMrbTQ0sF7E+F2ibS9oNZ7nEWYrqwWRfrvsoB4fDqTxoQ4RIkS
 k8SkHVj2HuAu8v84a1yuYv3PHH1o/dxIw+qOAsWUPRajw9EW3i6EyLLOIXi4NQ==
Authentication-Results: outgoing_mbo_mout; dkim=none;
 spf=pass (outgoing_mbo_mout: domain of ralf@mandelbit.com designates
 2001:67c:2050:b231:465::1 as permitted sender)
 smtp.mailfrom=ralf@mandelbit.com
From: Ralf Lici <ralf@mandelbit.com>
To: openvpn-devel@lists.sourceforge.net
Date: Mon, 21 Dec 2026 12:21:11 +0100
Message-ID: <f1e371113251838a790914b8f4e8684e79b421a1.1797850903.git.ralf@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797850903.git.ralf@mandelbit.com>
References: <cover.1797850903.git.ralf@mandelbit.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=9649; i=ralf@mandelbit.com;
 h=from:subject:message-id; bh=xhOUBLRgZiWy1zla4fTjlW4Wum7uoRlnEmEqr+Upt88=;
 b=owGbwMvMwCV2eVsY21e+FY8ZT6slMWRrci9zkXWMuPhaLa/GYXPo6vf7Q/zWb+NO521+niwdw
 fx62ep7HaUsDGJcDLJiiixTX/3+7HLqUOWDWokymDmsTCBDGLg4BWAij88y/NNj+ca+e0FGQ2XR
 zoT3H+byBZcZO91Ubjt35nzbPy//0EsM/2tPLndYwnvKZa1x8KHN8bdU3txc6XNT+ttCpuiOuXs
 DjzABAA==
X-Developer-Key: i=ralf@mandelbit.com; a=openpgp;
 fpr=95EAFBF344CAC279E07D1876D3B65606F50EA8E3
X-Rspamd-Queue-Id: 4jtG6V2lzJzLlrV
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xfbSM-000000007DP-3ojC
Subject: [Openvpn-devel] [PATCH ovpn net-next v3 02/15] ovpn: enforce
 AES-GCM usage limits on TX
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

AES-GCM has a finite per-key usage bound expressed as the sum of
protected packets and processed blocks. ovpn already stops before
packet-ID wrap, but it did not account for this tighter limit, so a
large-volume key could exceed the AES-GCM usage budget without any
kernel-side action.

Keep the configured cipher in the key slot and convert authenticated
data and plaintext length to AES block units for AES-GCM. The block
helper is cipher-specific rather than based on crypto_aead_blocksize,
since GCM implementations can advertise a provider block size that is
not the GCM accounting block.

On TX, reserve each packet and its blocks together in one atomic usage
counter. Keep this accounting independent from packet-ID allocation.
Either limit can request a rekey, and the existing notification record
ensures userspace is notified once. Stop before the hard usage limit is
crossed and notify userspace at 7/8 of that limit so it can rekey first.

Only the encryptor has a complete view of the packets protected with a
key. A receiver cannot account for packets lost before arrival, so keep
usage enforcement on TX where the q + s calculation is exact.

Signed-off-by: Ralf Lici <ralf@mandelbit.com>
---
Changes since v2 https://lore.kernel.org/openvpn-devel/92a9ed59c46c7d5c542785b5f595eec039345c88.1797607706.git.ralf@mandelbit.com/
- Mention the usage limit in the key-swap-ntf doc.

Changes since v1 https://lore.kernel.org/openvpn-devel/b87e99c7611586b362346a7efb4446de74f56e98.1797593732.git.ralf@mandelbit.com/
- Skip usage accounting for ciphers without a usage limit and update
  the counter with a relaxed atomic. (Sashiko)

Changes since RFC v2 https://lore.kernel.org/openvpn-devel/039bea1f79025e6374c6d3237f4f6e003060a996.1782986577.git.ralf@mandelbit.com/
- Enforce the usage limit on TX only and drop RX accounting, as a
  receiver cannot account for packets lost before arrival.
- Count packets and blocks together in one atomic counter, independent
  of packet-ID allocation.
- Retry the usage notification with a later packet if it cannot be sent.
- Attribute the AES-GCM limit to the CFRG usage limits draft.

No functional changes since RFC v1 https://lore.kernel.org/openvpn-devel/bee985b879f9e5b740921e448fa024500ac1340c.1782919654.git.ralf@mandelbit.com/

 Documentation/netlink/specs/ovpn.yaml |  4 +-
 drivers/net/ovpn/crypto.h             |  4 ++
 drivers/net/ovpn/crypto_aead.c        | 23 ++++++-
 drivers/net/ovpn/crypto_limits.h      | 87 +++++++++++++++++++++++++++
 drivers/net/ovpn/io.c                 |  4 +-
 5 files changed, 116 insertions(+), 6 deletions(-)
 create mode 100644 drivers/net/ovpn/crypto_limits.h

diff --git a/Documentation/netlink/specs/ovpn.yaml b/Documentation/netlink/specs/ovpn.yaml
index 333b140d59f5..925da2ce28a1 100644
--- a/Documentation/netlink/specs/ovpn.yaml
+++ b/Documentation/netlink/specs/ovpn.yaml
@@ -506,8 +506,8 @@ operations:
       notify: key-get
       doc: >-
         Notification that a key should be renegotiated, sent when it
-        approaches or reaches its packet ID limit. A key that reached a TX
-        limit is removed and notified again
+        approaches or reaches its packet ID or usage limit. A key that reached
+        a TX limit is removed and notified again
       mcgrp: peers
     -
       name: key-del
diff --git a/drivers/net/ovpn/crypto.h b/drivers/net/ovpn/crypto.h
index aeac63dbcf68..f7b8bbe94b6f 100644
--- a/drivers/net/ovpn/crypto.h
+++ b/drivers/net/ovpn/crypto.h
@@ -12,6 +12,7 @@
 
 #include <linux/workqueue.h>
 
+#include "crypto_limits.h"
 #include "pktid.h"
 #include "proto.h"
 
@@ -39,6 +40,8 @@ struct ovpn_peer_key_reset {
 
 struct ovpn_crypto_key_slot {
 	u8 key_id;
+	enum ovpn_cipher_alg cipher_alg;
+	struct ovpn_limit xmit_limit;
 
 	struct crypto_aead *encrypt;
 	struct crypto_aead *decrypt;
@@ -47,6 +50,7 @@ struct ovpn_crypto_key_slot {
 
 	struct ovpn_pktid_recv pid_recv ____cacheline_aligned_in_smp;
 	struct ovpn_pktid_xmit pid_xmit ____cacheline_aligned_in_smp;
+	atomic64_t xmit_usage;
 	/* whether userspace was notified that TX should rekey */
 	atomic_t xmit_rekey_notified;
 	struct rcu_work free_work;
diff --git a/drivers/net/ovpn/crypto_aead.c b/drivers/net/ovpn/crypto_aead.c
index 9ea1c6ab49b9..428c84ffbe33 100644
--- a/drivers/net/ovpn/crypto_aead.c
+++ b/drivers/net/ovpn/crypto_aead.c
@@ -140,9 +140,12 @@ int ovpn_aead_encrypt(struct ovpn_peer *peer, struct ovpn_crypto_key_slot *ks,
 		      struct sk_buff *skb)
 {
 	const unsigned int tag_size = crypto_aead_authsize(ks->encrypt);
+	unsigned int plaintext_len;
 	struct aead_request *req;
 	struct sk_buff *trailer;
 	struct scatterlist *sg;
+	bool notify = false;
+	u64 aead_blocks;
 	int nfrags, ret;
 	u32 pktid, op;
 	void *tmp;
@@ -150,6 +153,7 @@ int ovpn_aead_encrypt(struct ovpn_peer *peer, struct ovpn_crypto_key_slot *ks,
 
 	ovpn_skb_cb(skb)->peer = peer;
 	ovpn_skb_cb(skb)->ks = ks;
+	plaintext_len = skb->len;
 
 	/* Sample AEAD header format:
 	 * 48000001 00000005 7e7046bd 444a7e28 cc6387b1 64a4d6c1 380275a...
@@ -209,8 +213,20 @@ int ovpn_aead_encrypt(struct ovpn_peer *peer, struct ovpn_crypto_key_slot *ks,
 	ret = ovpn_pktid_xmit_next(&ks->pid_xmit, &pktid);
 	if (unlikely(ret < 0))
 		return ret;
-	/* notify userspace once, retry with a later packet if sending fails */
-	if (unlikely(ret > 0) &&
+	notify = ret > 0;
+
+	aead_blocks = ovpn_aead_limit_blocks(ks->cipher_alg, OVPN_AAD_SIZE,
+					     plaintext_len);
+	ret = ovpn_key_usage_xmit(&ks->xmit_usage, &ks->xmit_limit,
+				  aead_blocks);
+	if (unlikely(ret < 0))
+		return ret;
+	notify |= ret > 0;
+
+	/* notify userspace once when either the packet-ID space or AEAD usage
+	 * limit is crossed, or retry with a later packet if sending fails
+	 */
+	if (unlikely(notify) &&
 	    !atomic_read(&ks->xmit_rekey_notified) &&
 	    !atomic_xchg(&ks->xmit_rekey_notified, 1) &&
 	    ovpn_nl_key_swap_notify(peer, ks->key_id))
@@ -437,6 +453,9 @@ ovpn_aead_crypto_key_slot_new(const struct ovpn_key_config *kc)
 	INIT_RCU_WORK(&ks->free_work, ovpn_aead_crypto_key_slot_free_work);
 	kref_init(&ks->refcount);
 	ks->key_id = kc->key_id;
+	ks->cipher_alg = kc->cipher_alg;
+	ovpn_key_usage_limit_init(&ks->xmit_limit, kc->cipher_alg);
+	atomic64_set(&ks->xmit_usage, 0);
 	atomic_set(&ks->xmit_rekey_notified, 0);
 
 	ks->encrypt = ovpn_aead_init("encrypt", alg_name,
diff --git a/drivers/net/ovpn/crypto_limits.h b/drivers/net/ovpn/crypto_limits.h
new file mode 100644
index 000000000000..0ba300733421
--- /dev/null
+++ b/drivers/net/ovpn/crypto_limits.h
@@ -0,0 +1,87 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*  OpenVPN data channel offload
+ *
+ *  Copyright (C) 2026 OpenVPN, Inc.
+ *
+ *  Author:	Ralf Lici <ralf@mandelbit.com>
+ *		Antonio Quartulli <antonio@openvpn.net>
+ */
+
+#ifndef _NET_OVPN_CRYPTO_LIMITS_H_
+#define _NET_OVPN_CRYPTO_LIMITS_H_
+
+#include <crypto/aes.h>
+#include <linux/atomic.h>
+#include <linux/limits.h>
+#include <linux/math.h>
+#include <linux/types.h>
+#include <uapi/linux/ovpn.h>
+
+/* AES-GCM usage limit (q + s) from the CFRG AEAD usage limits draft, as
+ * adopted by the OpenVPN data channel draft
+ */
+#define OVPN_AES_GCM_USAGE_LIMIT ((1ULL << 36) - 1)
+
+/* notify userspace at 7/8 of the AES-GCM hard limit */
+#define OVPN_AES_GCM_USAGE_NOTIFY (OVPN_AES_GCM_USAGE_LIMIT / 8 * 7)
+
+struct ovpn_limit {
+	u64 soft;
+	u64 hard;
+};
+
+static inline void ovpn_key_usage_limit_init(struct ovpn_limit *limit,
+					     enum ovpn_cipher_alg cipher_alg)
+{
+	limit->soft = U64_MAX;
+	limit->hard = U64_MAX;
+
+	switch (cipher_alg) {
+	case OVPN_CIPHER_ALG_AES_GCM:
+		limit->soft = OVPN_AES_GCM_USAGE_NOTIFY;
+		limit->hard = OVPN_AES_GCM_USAGE_LIMIT;
+		break;
+	case OVPN_CIPHER_ALG_CHACHA20_POLY1305:
+	default:
+		break;
+	}
+}
+
+static inline int ovpn_key_usage_xmit(atomic64_t *usage,
+				      const struct ovpn_limit *limit,
+				      u64 blocks)
+{
+	u64 total;
+
+	/* ciphers without a usage limit need no accounting */
+	if (limit->hard == U64_MAX)
+		return 0;
+
+	/* count protected packets and their plaintext blocks, the counter
+	 * orders no other memory access
+	 */
+	total = atomic64_add_return_relaxed(1 + blocks, usage);
+
+	/* tx must stop before the hard limit is crossed */
+	if (unlikely(total > limit->hard))
+		return -ERANGE;
+
+	/* soft limits ask the caller to rekey before tx must stop */
+	return total > limit->soft;
+}
+
+static inline u64 ovpn_aead_limit_blocks(enum ovpn_cipher_alg cipher_alg,
+					 unsigned int aad,
+					 unsigned int bytes)
+{
+	switch (cipher_alg) {
+	case OVPN_CIPHER_ALG_AES_GCM:
+		return DIV_ROUND_UP_ULL(aad, AES_BLOCK_SIZE) +
+		       DIV_ROUND_UP_ULL(bytes, AES_BLOCK_SIZE);
+	case OVPN_CIPHER_ALG_CHACHA20_POLY1305:
+	default:
+		return 0;
+	}
+}
+
+#endif /* _NET_OVPN_CRYPTO_LIMITS_H_ */
diff --git a/drivers/net/ovpn/io.c b/drivers/net/ovpn/io.c
index f14eb4e6c46a..0ab4c0212579 100644
--- a/drivers/net/ovpn/io.c
+++ b/drivers/net/ovpn/io.c
@@ -255,8 +255,8 @@ void ovpn_encrypt_post(void *data, int ret)
 	kfree(ovpn_skb_cb(skb)->crypto_tmp);
 
 	if (unlikely(ret == -ERANGE)) {
-		/* we ran out of IVs and we must kill the key as it can't be
-		 * use anymore
+		/* the key reached a hard usage limit (packet IDs or AEAD
+		 * usage) and must not be used anymore
 		 */
 		netdev_warn(peer->ovpn->dev,
 			    "killing key %u for peer %u\n", ks->key_id,
-- 
2.56.1



_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
