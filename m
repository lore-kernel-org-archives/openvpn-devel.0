Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E517606A333
	for <openvpn-devel@archiver.kernel.org>; Fri, 18 Dec 2026 15:36:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=IHBwqGMU;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=GbNlVOxm;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=jYbIxGOB;
	dkim=neutral header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=nRYD1EPZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=5O5jksRNqWsV/GKGGTVQWWQzgf8Hy/sdp4biYKcSHzU=; b=IHBwqGMUAK1xwx
	Xk9+e+HZS01JlYc5vDmP8aXs39Sn4qq0RwdLiM41+C2FwlAnd37WVE/PF2GJM/uR/1Iz/QRGCID9I
	WYcIGxlRDPmekbr1DZTvbLsq9wgviwsq8vtaQYwlpA/T9JQaqhxKyGpuVz31xPSIufbJ7f0OF+j8B
	+L4=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xea0d-0000000088n-13Mu;
	Fri, 18 Dec 2026 15:36:39 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <ralf@mandelbit.com>) id 1xea0b-0000000088C-01nH
 for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 15:36:37 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=0DIDY5dgEmjDJH3UULd1ht6MznIzIzRdzRy/Ez+dgHY=; b=GbNlVOxmQlajfQ6fQsF+KFo8eE
 IXQpRLEcJSWjLpfIqEL7muAN8elBJL0lu69VDOiV5rCuAeiZkP/EaFYCVGCCScBSCv4vgBhF7pl7z
 61lI9dLD1rtnE6JjJ1Zyqn+mTCdfI106y+uzsgHzqc9OlXaFc4oPmuGuqAkPixn2IzwU=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=0DIDY5dgEmjDJH3UULd1ht6MznIzIzRdzRy/Ez+dgHY=; b=jYbIxGOBLZBrCbmwV8rB3CU+cv
 FABEnUsojI7eIuC1f3o4hiOf5cisp6wvWWgaU3ETXX5sBTOmYg4B3CaOgDBKl7VGOX25MxOWDHw6S
 rFD/6EmwOdC89cyt/oWzDAvWOF8g/0SFac7AzBeTJyTHnR4oc9/Uwj9stqQ+7+qH+sa4=;
Received: from mout-b-206.mailbox.org ([195.10.208.51])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xea0X-000000001t3-46B1 for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 15:36:36 +0000
Received: from smtp2.mailbox.org (smtp2.mailbox.org
 [IPv6:2001:67c:2050:b231:465::2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-b-206.mailbox.org (Postfix) with ESMTPS id 4jrWw975ZqzB6
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 18 Dec 2026 16:36:25 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
 s=MBO0001; t=1797608186;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=0DIDY5dgEmjDJH3UULd1ht6MznIzIzRdzRy/Ez+dgHY=;
 b=nRYD1EPZ9oHcClqOoAIURWXRy7tHipFT/xqrLRr6Wbz25NYlHwuFatnKPaYCLCy042+uR3
 JjSOesXX2uDW5KCiWigqHpjB6G5P56ThVUyQsHlZlPU9BasT3wM6FzRq2n0Zn7inWxc6mm
 j1mqJQOV8DnYT7ktWrtYWcGvpBkQkC+NhZjZr3GLzLje6pejgQWAb2mAu3QCmCdDUZRdQ2
 TBqEhUYBH+a+JcZyrCosC20Bik3EBy8yiQphJMK/xi4GRu+9ZYqfuO92YIxXWObavzbD2g
 s4dNKFCh9e+cKRGNMK3GYpqE0uRfGocR2QLFaLqyz47CPEhrN2Tcfe08OwolOQ==
Authentication-Results: outgoing_mbo_mout; dkim=none;
 spf=pass (outgoing_mbo_mout: domain of ralf@mandelbit.com designates
 2001:67c:2050:b231:465::2 as permitted sender)
 smtp.mailfrom=ralf@mandelbit.com
From: Ralf Lici <ralf@mandelbit.com>
To: openvpn-devel@lists.sourceforge.net
Date: Fri, 18 Dec 2026 16:36:01 +0100
Message-ID: <6d3ad88923e8e66e62113eeece7e5eaefb4bf432.1797607706.git.ralf@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797607706.git.ralf@mandelbit.com>
References: <cover.1797607706.git.ralf@mandelbit.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Rspamd-Queue-Id: 4jrWw975ZqzB6
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xea0X-000000001t3-46B1
Subject: [Openvpn-devel] [PATCH ovpn net-next v2 08/15] ovpn: generalize
 AEAD packet ID handling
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

Prepare the data path for packet ID spaces larger than the direct-key
32-bit counter.

Widen packet ID accounting to u64 and store the packet-ID soft and hard
limits in the transmit packet-ID state. This keeps wrap and
rekey-notification policy with the packet-ID allocator instead of
hardcoding the direct-key thresholds in it.

Allocate transmit packet IDs with a relaxed 64-bit fetch-and-increment.
Packet-ID allocation only requires uniqueness, and a 64-bit counter
cannot wrap, so IDs past the hard limit are simply rejected.

Signed-off-by: Ralf Lici <ralf@mandelbit.com>
---
No changes since v1 https://lore.kernel.org/openvpn-devel/07a45f17ed2a3a9bbb5cc03755859be6b2c77baf.1797593732.git.ralf@mandelbit.com/

Changes since RFC v2 https://lore.kernel.org/openvpn-devel/b98b04bd71269954e3906a02f9ecce41acff8a61.1782986577.git.ralf@mandelbit.com/
- Allocate TX packet IDs with atomic64_fetch_inc_relaxed.
- Move the epoch-only packet-ID helpers and layout fields to 12/15.

No functional changes since RFC v1 https://lore.kernel.org/openvpn-devel/ca32807ed19fe093ee611254a551bba6a5552e2d.1782919654.git.ralf@mandelbit.com/

 drivers/net/ovpn/crypto_aead.c |  4 ++--
 drivers/net/ovpn/pktid.c       | 10 ++++++----
 drivers/net/ovpn/pktid.h       | 33 +++++++++++++++++++--------------
 3 files changed, 27 insertions(+), 20 deletions(-)

diff --git a/drivers/net/ovpn/crypto_aead.c b/drivers/net/ovpn/crypto_aead.c
index 1dc9b93aa725..a94e70b1812e 100644
--- a/drivers/net/ovpn/crypto_aead.c
+++ b/drivers/net/ovpn/crypto_aead.c
@@ -151,12 +151,12 @@ int ovpn_aead_encrypt(struct ovpn_peer *peer, struct ovpn_crypto_key_slot *ks,
 	struct ovpn_key_ctx *key = NULL;
 	struct aead_request *req;
 	struct sk_buff *trailer;
+	u64 aead_blocks, pktid;
 	struct scatterlist *sg;
 	bool notify = false;
-	u64 aead_blocks;
 	int nfrags, ret;
-	u32 pktid, op;
 	void *tmp;
+	u32 op;
 	u8 *iv;
 
 	ovpn_skb_cb(skb)->peer = peer;
diff --git a/drivers/net/ovpn/pktid.c b/drivers/net/ovpn/pktid.c
index f1c243b84463..e9b5e0f7f53d 100644
--- a/drivers/net/ovpn/pktid.c
+++ b/drivers/net/ovpn/pktid.c
@@ -19,7 +19,9 @@
 
 void ovpn_pktid_xmit_init(struct ovpn_pktid_xmit *pid)
 {
-	atomic_set(&pid->seq_num, 1);
+	atomic64_set(&pid->seq_num, 1);
+	pid->limit.soft = PKTID_XMIT_REKEY_NOTIFY;
+	pid->limit.hard = PKTID_DIRECT_MAX;
 }
 
 void ovpn_pktid_recv_init(struct ovpn_pktid_recv *pr)
@@ -31,7 +33,7 @@ void ovpn_pktid_recv_init(struct ovpn_pktid_recv *pr)
 /* Packet replay detection.
  * Allows ID backtrack of up to REPLAY_WINDOW_SIZE - 1.
  */
-int ovpn_pktid_recv(struct ovpn_pktid_recv *pr, u32 pkt_id, u32 pkt_time)
+int ovpn_pktid_recv(struct ovpn_pktid_recv *pr, u64 pkt_id, u32 pkt_time)
 {
 	const unsigned long now = jiffies;
 	int ret;
@@ -71,7 +73,7 @@ int ovpn_pktid_recv(struct ovpn_pktid_recv *pr, u32 pkt_id, u32 pkt_time)
 		pr->id = pkt_id;
 	} else if (pkt_id > pr->id) {
 		/* ID jumped forward by more than one */
-		const unsigned int delta = pkt_id - pr->id;
+		const u64 delta = pkt_id - pr->id;
 
 		if (delta < REPLAY_WINDOW_SIZE) {
 			unsigned int i;
@@ -95,7 +97,7 @@ int ovpn_pktid_recv(struct ovpn_pktid_recv *pr, u32 pkt_id, u32 pkt_time)
 		pr->id = pkt_id;
 	} else {
 		/* ID backtrack */
-		const unsigned int delta = pr->id - pkt_id;
+		const u64 delta = pr->id - pkt_id;
 
 		if (delta > pr->max_backtrack)
 			pr->max_backtrack = delta;
diff --git a/drivers/net/ovpn/pktid.h b/drivers/net/ovpn/pktid.h
index 299e55161442..b4757f33a184 100644
--- a/drivers/net/ovpn/pktid.h
+++ b/drivers/net/ovpn/pktid.h
@@ -10,6 +10,7 @@
 #ifndef _NET_OVPN_OVPNPKTID_H_
 #define _NET_OVPN_OVPNPKTID_H_
 
+#include "crypto_limits.h"
 #include "proto.h"
 
 /* If no packets received for this length of time, set a backtrack floor
@@ -21,10 +22,12 @@
  * threshold as OpenVPN's PACKET_ID_WRAP_TRIGGER
  */
 #define PKTID_XMIT_REKEY_NOTIFY 0xff000000U
+#define PKTID_DIRECT_MAX U32_MAX
 
 /* Packet-ID state for transmitter */
 struct ovpn_pktid_xmit {
-	atomic_t seq_num;
+	atomic64_t seq_num;
+	struct ovpn_limit limit;
 };
 
 /* replay window sizing in bytes = 2^REPLAY_WINDOW_ORDER */
@@ -47,12 +50,12 @@ struct ovpn_pktid_recv {
 	/* expiration of history in jiffies */
 	unsigned long expire;
 	/* highest sequence number received */
-	u32 id;
+	u64 id;
 	/* highest time stamp received */
 	u32 time;
 	/* we will only accept backtrack IDs > id_floor */
-	u32 id_floor;
-	unsigned int max_backtrack;
+	u64 id_floor;
+	u64 max_backtrack;
 	/* protects entire pktd ID state */
 	spinlock_t lock;
 };
@@ -62,26 +65,28 @@ struct ovpn_pktid_recv {
  * @pid: transmit packet ID state
  * @pktid: location where the generated packet ID is stored
  *
- * The returned packet ID becomes part of the AEAD nonce, so the helper rejects
- * the packet before the 32-bit packet-ID space wraps.
+ * The returned packet ID becomes part of the AEAD nonce. Reusing it would
+ * reuse an IV, so the helper rejects the packet once the configured packet-ID
+ * space is exhausted.
  *
- * Crossing the soft threshold does not reject the packet. It returns 1 so the
- * caller can request a rekey while packet-ID space remains.
+ * The hard limit stops TX. Crossing the soft limit returns 1 so the caller can
+ * arrange a fresh key before that happens.
  *
  * Return: 1 if userspace should be notified, 0 if no notification is needed,
  * or a negative error code otherwise.
  */
-static inline int ovpn_pktid_xmit_next(struct ovpn_pktid_xmit *pid, u32 *pktid)
+static inline int ovpn_pktid_xmit_next(struct ovpn_pktid_xmit *pid, u64 *pktid)
 {
-	const u32 seq_num = atomic_fetch_add_unless(&pid->seq_num, 1, 0);
+	/* ID allocation only requires atomicity, not ordering */
+	u64 seq_num = atomic64_fetch_inc_relaxed(&pid->seq_num);
 
-	/* packet IDs are used to create cipher IVs and must not wrap */
-	if (unlikely(!seq_num))
+	/* a 64-bit counter cannot wrap: IDs past the limit are only rejected */
+	if (unlikely(seq_num > pid->limit.hard))
 		return -ERANGE;
 
 	*pktid = seq_num;
 
-	return seq_num >= PKTID_XMIT_REKEY_NOTIFY;
+	return seq_num >= pid->limit.soft;
 }
 
 /* write the direct-key AEAD IV to dest */
@@ -99,6 +104,6 @@ static inline void ovpn_pktid_aead_write(const u32 pktid,
 void ovpn_pktid_xmit_init(struct ovpn_pktid_xmit *pid);
 void ovpn_pktid_recv_init(struct ovpn_pktid_recv *pr);
 
-int ovpn_pktid_recv(struct ovpn_pktid_recv *pr, u32 pkt_id, u32 pkt_time);
+int ovpn_pktid_recv(struct ovpn_pktid_recv *pr, u64 pkt_id, u32 pkt_time);
 
 #endif /* _NET_OVPN_OVPNPKTID_H_ */
-- 
2.56.1



_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
