Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DED6B606A335
	for <openvpn-devel@archiver.kernel.org>; Mon, 21 Dec 2026 11:21:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=YG0rHVPl;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Fkcwscxt;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=IK0AFeXD;
	dkim=neutral header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=C0vfp281
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=1NBbA+LUPLpTC/lWtTLnFo6Z6Dbo+zGrQNjupOnPeH8=; b=YG0rHVPl7PZ74q
	dN7AGWZjYmhUyWc2YmVugaMtvZ6VXlOJt1I1hGjdmtWzpfH+PKF/TaDZ28LvBhi2exl38V+nWKtvi
	TJ3hHiOTtp0hPNie2/Sqrms0OmoXbQdB+AWxrwe+RUcg8LN5dO/MCPmIjY5v6qY4lTFX9ZoSfv2Ai
	tuw=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xfbSV-000000000X3-2Ww7;
	Mon, 21 Dec 2026 11:21:39 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <ralf@mandelbit.com>) id 1xfbSO-000000000Vz-3N22
 for openvpn-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 11:21:34 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=35p+e3ZkMu/mj7S8EEW+vAbS0OOOT1sGx6cfNcdeGqg=; b=FkcwscxtXhZ5hF0gHC4XisaZEL
 w8+xSp6wQdMuH66M6hUd8Tn/OGZgRlTTBU+1+qmNTwRDWkNhi8Z2+LlzrU3tS7tiqPSwuniQG6lay
 fafUnWBSI35szDzydPMejifeqfAsLJ2PACO2Jov8YoZZHv2FEoycNYB1IUFL1A1PjN9A=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=35p+e3ZkMu/mj7S8EEW+vAbS0OOOT1sGx6cfNcdeGqg=; b=IK0AFeXD5z+RkDOnC18uBwNTuh
 hIffEblou0WyMg+dzv85nMYVLPklHs+685Asu5JoCaEiKP4R5Q0ae/LjVXFTxQJkgyc6QuP7GKTu4
 jZPiapAQ86GFaifdPCdrfgwOEzZjrmIIJjK1ZUH2Isf2obx27CPUsa10g4F77GFDQVtY=;
Received: from mout-b-110.mailbox.org ([195.10.208.55])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xfbSM-000000007wM-3ACu for openvpn-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 11:21:32 +0000
Received: from smtp1.mailbox.org (smtp1.mailbox.org
 [IPv6:2001:67c:2050:b231:465::1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-b-110.mailbox.org (Postfix) with ESMTPS id 4jtG6V0QNpzNkl6
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 21 Dec 2026 12:21:22 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
 s=MBO0001; t=1797852082;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=35p+e3ZkMu/mj7S8EEW+vAbS0OOOT1sGx6cfNcdeGqg=;
 b=C0vfp2810zb6okbkBNufplSL/7mK2M3fU3A5UGSeg2VXOZ0ZjcMhiCdhxxXbSBjUZe1ISy
 y25uk1V3N4CbdePOX3K+vyAemweK9q2R0ZcBsIaGVnT/lYkfN6idtF0QYc+/47msdoQ9yP
 RH+WD9yk9WJy1HzRzYd8sdhtvaNeEwY4lr0WOzULaEc37gesyJ2Fia2w4P2AsNAsYt3rpd
 HBxab8+dVYZ9PYhBD8iikLP5wdDtCJ+gWzFTgLviMl+oi99CagiDkylL2HvS1KAqckN5Dd
 +cRo9crkrIh8KJ3Sm052yreKuDHDh4yzpQr+bHDciGEkxLQWMrAbJs1TR4rs4Q==
Authentication-Results: outgoing_mbo_mout; dkim=none;
 spf=pass (outgoing_mbo_mout: domain of ralf@mandelbit.com designates
 2001:67c:2050:b231:465::1 as permitted sender)
 smtp.mailfrom=ralf@mandelbit.com
From: Ralf Lici <ralf@mandelbit.com>
To: openvpn-devel@lists.sourceforge.net
Date: Mon, 21 Dec 2026 12:21:10 +0100
Message-ID: <1d884b2eeace6e999649a452953ea3d2f24b85f8.1797850903.git.ralf@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797850903.git.ralf@mandelbit.com>
References: <cover.1797850903.git.ralf@mandelbit.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=7405; i=ralf@mandelbit.com;
 h=from:subject:message-id; bh=eSI4er9tsglcZ55UB+dk8palKLyVtRMj2asIwV+HVJU=;
 b=owGbwMvMwCV2eVsY21e+FY8ZT6slMWRrci+btPLHHeVgQ/eCx9ZucysixZrX7+5bEnhkzuoLi
 hrNi3dN7yhlYRDjYpAVU2SZ+ur3Z5dThyof1EqUwcxhZQIZwsDFKQAT0dnB8Feig7d1bV57oIyY
 StVuNtGpe2dxuT2a5+0YH3ck6c2RVFOG/3nBaWfeZOau/72GTyxP7MjSippXBkw1i95IrZijr7b
 ZgQEA
X-Developer-Key: i=ralf@mandelbit.com; a=openpgp;
 fpr=95EAFBF344CAC279E07D1876D3B65606F50EA8E3
X-Rspamd-Queue-Id: 4jtG6V0QNpzNkl6
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xfbSM-000000007wM-3ACu
Subject: [Openvpn-devel] [PATCH ovpn net-next v3 01/15] ovpn: prepare packet
 ID state for usage limits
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

OpenVPN needs packet-ID and cipher usage thresholds to decide when a
data-channel key should be renewed or stopped. The existing transmit
packet-ID helper only returns the next ID and has no way to request a
threshold notification.

Make the transmit packet-ID helper return 1 for every packet ID at or
past the fixed OpenVPN packet-ID soft threshold. Record in the key slot
that userspace was notified so the notification is sent once, and clear
the record if sending fails so a later packet tries again. The hard
packet-ID wrap check still stops TX; this only gives userspace a chance
to rekey while packet-ID space is still available.

Log the rekey request only once the notification has been sent, so
retries do not flood the log.

Signed-off-by: Ralf Lici <ralf@mandelbit.com>
---
Changes since v2 https://lore.kernel.org/openvpn-devel/39811083c88fcb2edf0a3013f7f19112b8f7be14.1797607706.git.ralf@mandelbit.com/
- Ignore multicast errors in ovpn_nl_key_swap_notify again, as in v1,
  so that a listener that cannot keep up does not cause a retry for
  every packet. (Sashiko)
- Reword the key-swap-ntf doc.

Changes since v1 https://lore.kernel.org/openvpn-devel/7de45e75646f67f3c2ba056b9ca4857c2edbe307.1797593732.git.ralf@mandelbit.com/
- Return multicast errors from ovpn_nl_key_swap_notify, other than a
  missing listener, so that the notification is retried. (Sashiko)
- Document that key-swap-ntf is also sent before a key reaches its
  limit. (Sashiko)

Changes since RFC v2 https://lore.kernel.org/openvpn-devel/6c66a38af8ea53e4fbc587f087c594573fd8ee6a.1782986577.git.ralf@mandelbit.com/
- Notify userspace for every packet past the soft threshold until the
  notification is sent, rather than only for the packet at the
  threshold.
- Log the rekey request only after the notification is sent.

No changes since RFC v1 https://lore.kernel.org/openvpn-devel/6c66a38af8ea53e4fbc587f087c594573fd8ee6a.1782919654.git.ralf@mandelbit.com/

 Documentation/netlink/specs/ovpn.yaml |  5 +++--
 drivers/net/ovpn/crypto.h             |  2 ++
 drivers/net/ovpn/crypto_aead.c        |  8 ++++++++
 drivers/net/ovpn/netlink.c            |  6 +++---
 drivers/net/ovpn/pktid.h              | 28 +++++++++++++++++++++------
 5 files changed, 38 insertions(+), 11 deletions(-)

diff --git a/Documentation/netlink/specs/ovpn.yaml b/Documentation/netlink/specs/ovpn.yaml
index ac50d1d7c00a..333b140d59f5 100644
--- a/Documentation/netlink/specs/ovpn.yaml
+++ b/Documentation/netlink/specs/ovpn.yaml
@@ -505,8 +505,9 @@ operations:
       name: key-swap-ntf
       notify: key-get
       doc: >-
-        Notification about key having exhausted its IV space and requiring
-        renegotiation
+        Notification that a key should be renegotiated, sent when it
+        approaches or reaches its packet ID limit. A key that reached a TX
+        limit is removed and notified again
       mcgrp: peers
     -
       name: key-del
diff --git a/drivers/net/ovpn/crypto.h b/drivers/net/ovpn/crypto.h
index e3feb16d5498..aeac63dbcf68 100644
--- a/drivers/net/ovpn/crypto.h
+++ b/drivers/net/ovpn/crypto.h
@@ -47,6 +47,8 @@ struct ovpn_crypto_key_slot {
 
 	struct ovpn_pktid_recv pid_recv ____cacheline_aligned_in_smp;
 	struct ovpn_pktid_xmit pid_xmit ____cacheline_aligned_in_smp;
+	/* whether userspace was notified that TX should rekey */
+	atomic_t xmit_rekey_notified;
 	struct rcu_work free_work;
 	struct kref refcount;
 };
diff --git a/drivers/net/ovpn/crypto_aead.c b/drivers/net/ovpn/crypto_aead.c
index 74eaf6fac2f5..9ea1c6ab49b9 100644
--- a/drivers/net/ovpn/crypto_aead.c
+++ b/drivers/net/ovpn/crypto_aead.c
@@ -20,6 +20,7 @@
 #include "pktid.h"
 #include "crypto_aead.h"
 #include "crypto.h"
+#include "netlink.h"
 #include "peer.h"
 #include "proto.h"
 #include "skb.h"
@@ -208,6 +209,12 @@ int ovpn_aead_encrypt(struct ovpn_peer *peer, struct ovpn_crypto_key_slot *ks,
 	ret = ovpn_pktid_xmit_next(&ks->pid_xmit, &pktid);
 	if (unlikely(ret < 0))
 		return ret;
+	/* notify userspace once, retry with a later packet if sending fails */
+	if (unlikely(ret > 0) &&
+	    !atomic_read(&ks->xmit_rekey_notified) &&
+	    !atomic_xchg(&ks->xmit_rekey_notified, 1) &&
+	    ovpn_nl_key_swap_notify(peer, ks->key_id))
+		atomic_set(&ks->xmit_rekey_notified, 0);
 
 	/* concat 4 bytes packet id and 8 bytes nonce tail into 12 bytes
 	 * nonce
@@ -430,6 +437,7 @@ ovpn_aead_crypto_key_slot_new(const struct ovpn_key_config *kc)
 	INIT_RCU_WORK(&ks->free_work, ovpn_aead_crypto_key_slot_free_work);
 	kref_init(&ks->refcount);
 	ks->key_id = kc->key_id;
+	atomic_set(&ks->xmit_rekey_notified, 0);
 
 	ks->encrypt = ovpn_aead_init("encrypt", alg_name,
 				     kc->encrypt.cipher_key,
diff --git a/drivers/net/ovpn/netlink.c b/drivers/net/ovpn/netlink.c
index 5432bc2eb8e8..5084531e5e0d 100644
--- a/drivers/net/ovpn/netlink.c
+++ b/drivers/net/ovpn/netlink.c
@@ -1398,9 +1398,6 @@ int ovpn_nl_key_swap_notify(struct ovpn_peer *peer, u8 key_id)
 	int ret = -EMSGSIZE;
 	void *hdr;
 
-	netdev_info(peer->ovpn->dev, "peer with id %u must rekey - primary key unusable.\n",
-		    peer->id);
-
 	msg = nlmsg_new(NLMSG_DEFAULT_SIZE, GFP_ATOMIC);
 	if (!msg)
 		return -ENOMEM;
@@ -1437,6 +1434,9 @@ int ovpn_nl_key_swap_notify(struct ovpn_peer *peer, u8 key_id)
 				OVPN_NLGRP_PEERS, GFP_ATOMIC);
 	rcu_read_unlock();
 
+	netdev_info(peer->ovpn->dev, "peer with id %u should rekey key %u\n",
+		    peer->id, key_id);
+
 	return 0;
 err_unlock:
 	rcu_read_unlock();
diff --git a/drivers/net/ovpn/pktid.h b/drivers/net/ovpn/pktid.h
index 21845f353bc8..2e610de0e56b 100644
--- a/drivers/net/ovpn/pktid.h
+++ b/drivers/net/ovpn/pktid.h
@@ -17,6 +17,11 @@
  */
 #define PKTID_RECV_EXPIRE (30 * HZ)
 
+/* notify userspace when the packet ID space is close to wrapping, same
+ * threshold as OpenVPN's PACKET_ID_WRAP_TRIGGER
+ */
+#define PKTID_XMIT_REKEY_NOTIFY 0xff000000U
+
 /* Packet-ID state for transmitter */
 struct ovpn_pktid_xmit {
 	atomic_t seq_num;
@@ -52,20 +57,31 @@ struct ovpn_pktid_recv {
 	spinlock_t lock;
 };
 
-/* Get the next packet ID for xmit */
+/**
+ * ovpn_pktid_xmit_next - allocate a transmit packet ID
+ * @pid: transmit packet ID state
+ * @pktid: location where the generated packet ID is stored
+ *
+ * The returned packet ID becomes part of the AEAD nonce, so the helper rejects
+ * the packet before the 32-bit packet-ID space wraps.
+ *
+ * Crossing the soft threshold does not reject the packet. It returns 1 so the
+ * caller can request a rekey while packet-ID space remains.
+ *
+ * Return: 1 if userspace should be notified, 0 if no notification is needed,
+ * or a negative error code otherwise.
+ */
 static inline int ovpn_pktid_xmit_next(struct ovpn_pktid_xmit *pid, u32 *pktid)
 {
 	const u32 seq_num = atomic_fetch_add_unless(&pid->seq_num, 1, 0);
-	/* when the 32bit space is over, we return an error because the packet
-	 * ID is used to create the cipher IV and we do not want to reuse the
-	 * same value more than once
-	 */
+
+	/* packet IDs are used to create cipher IVs and must not wrap */
 	if (unlikely(!seq_num))
 		return -ERANGE;
 
 	*pktid = seq_num;
 
-	return 0;
+	return seq_num >= PKTID_XMIT_REKEY_NOTIFY;
 }
 
 /* Write 12-byte AEAD IV to dest */
-- 
2.56.1



_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
