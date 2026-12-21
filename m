Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70E45606A332
	for <openvpn-devel@archiver.kernel.org>; Mon, 21 Dec 2026 11:21:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=AJ0qhQA+;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=h5tQRFYR;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=add4zkNK;
	dkim=neutral header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=MXv1HC77
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Tz0/wcx72JuKM3iTZfvWKvaEFXb5pFMdL04PdoKlYjs=; b=AJ0qhQA+33SMLW
	8mQXh3WOF0bwo3+bLmXCkCi0PuB0nzEIKqvlwa6Mu7t4qn3mx0YLC1AjBueA9D85fCb29N3PouMjT
	/ywECrrpKwxaL1ETSmvE2Ws1r7vL6EeVHhLF5jFcSp8wW31p9uDhMS2x1uXM29Vd7ihXpf0wYqOe9
	bJA=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xfbSV-0000000027Q-0dTk;
	Mon, 21 Dec 2026 11:21:39 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <ralf@mandelbit.com>) id 1xfbST-0000000026v-0kqk
 for openvpn-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 11:21:37 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=OwvjTY74e5sFWnRcJpvDR4KvulwG9i6nzTGtB07ZwJM=; b=h5tQRFYRIqQdgzJ9MjPcl+R2Y3
 pXSVHCJ85xRMUz535Vl2GWCIEVR1+sJ1rtLsd6HxLfQTwPWXTa2lrkmgk/q9kV3ZVe6Xb25Czg56v
 PVeYT/FcuL3Uff1w3vsXwQil8reYpKbL4OHGu7IEuiomcJ6VEPDC6lRbAA936FtijwPE=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=OwvjTY74e5sFWnRcJpvDR4KvulwG9i6nzTGtB07ZwJM=; b=add4zkNKISSJ0uxhf0ni/1D916
 eKpZkEAR3BAWz+ZHb8ISQWOTgEEgwdxkehm+0OFzxUw/D7XOklaH/u/+yFMOIaW4lpmVAXxboWrFH
 6/5Ynu6aFjfjE/9+trvkBXtFUfAxhdGNwj/yY9+C9LmPRIsArhrlz19F7rPUith0q5HU=;
Received: from mout-b-105.mailbox.org ([195.10.208.50])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xfbSO-000000007DZ-1itm for openvpn-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 11:21:37 +0000
Received: from smtp1.mailbox.org (smtp1.mailbox.org
 [IPv6:2001:67c:2050:b231:465::1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-b-105.mailbox.org (Postfix) with ESMTPS id 4jtG6X37smz9rxr
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 21 Dec 2026 12:21:24 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
 s=MBO0001; t=1797852084;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=OwvjTY74e5sFWnRcJpvDR4KvulwG9i6nzTGtB07ZwJM=;
 b=MXv1HC77bYpWp+Sf2oQj5NDNLdtOOUxy2ER2S1AgfsBkbI+KPRfLTLTHHdtLTixz42LzyS
 Dq4EKBK2P0baJA9U/XJzrXrCPX5puSLa4hCOaADD20v11tYEA+ADiW0aYmvpD2JczA+y3N
 4QohPji86xiLpZqyc/6DPvnQxyWRoCmYp5gJfs2OEmLhebGmTlxje3U7BtSUxKPsWYeaRe
 /+PnzR66NncKSvt3eIgX1IA+XxB/QNhd3/Hsjc6Vfvkp8HT8FlpcEwdeQvQMDlNCTOxoHM
 IUBU/cd55Q2n9MknlqP3CRWuqK4eigUfpwYC5xdAn4tOkC+pCUktMtLqpMCtkw==
Authentication-Results: outgoing_mbo_mout; dkim=none;
 spf=pass (outgoing_mbo_mout: domain of ralf@mandelbit.com designates
 2001:67c:2050:b231:465::1 as permitted sender)
 smtp.mailfrom=ralf@mandelbit.com
From: Ralf Lici <ralf@mandelbit.com>
To: openvpn-devel@lists.sourceforge.net
Date: Mon, 21 Dec 2026 12:21:17 +0100
Message-ID: <a9e2f77f99caf30a7a0fa54459f40258da46f130.1797850903.git.ralf@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797850903.git.ralf@mandelbit.com>
References: <cover.1797850903.git.ralf@mandelbit.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=6829; i=ralf@mandelbit.com;
 h=from:subject:message-id; bh=bseHW9hyDyXWxXtNSRoiFNhx/Bl94xiSsEBaUoGKLlM=;
 b=owGbwMvMwCV2eVsY21e+FY8ZT6slMWRrci9nbJ+hZ/ggTi9DsMdV7Zt3yJMv6+fU6zGKifgzn
 FFVTPzYUcrCIMbFICumyDL11e/PLqcOVT6olSiDmcPKBDKEgYtTACbiLc3IsGuRiGzK37/3Xdl4
 Kpua/58ONP/3e95Gbz0rd6YPYulT9jP805rTNunT61exOQsqboRpK5j/t1hwY0P8Ld1lWQ3/3Gw
 FmQA=
X-Developer-Key: i=ralf@mandelbit.com; a=openpgp;
 fpr=95EAFBF344CAC279E07D1876D3B65606F50EA8E3
X-Rspamd-Queue-Id: 4jtG6X37smz9rxr
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xfbSO-000000007DZ-1itm
Subject: [Openvpn-devel] [PATCH ovpn net-next v3 08/15] ovpn: generalize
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
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
No changes since v2 https://lore.kernel.org/openvpn-devel/6d3ad88923e8e66e62113eeece7e5eaefb4bf432.1797607706.git.ralf@mandelbit.com/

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
