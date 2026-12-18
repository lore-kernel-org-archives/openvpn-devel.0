Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F22E0606A32D
	for <openvpn-devel@archiver.kernel.org>; Fri, 18 Dec 2026 15:36:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=N8xgLzSw;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=gE16NuvN;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=YPO7J97I;
	dkim=neutral header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=YdJDlwVM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=8O1pv/8/vOVsQG7VAidprWsn5nNALjDRoVqjzE9TiUM=; b=N8xgLzSw9Q5HV3
	MBDHcf+1B7tKKzr8jndaYM/SBr5wyydC/MV+uw+QT7abA4PdC54FjuARW+AHjLnVKqcKnDz67BAFQ
	rXRz+PxKe67XYFE1C/2ErFKNfELCzub02ThPxgFsdwPH6+XB0jFDU0YY3zbJRajd1BFvGTsvhP5db
	zOE=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xea0e-000000007Xi-2r6r;
	Fri, 18 Dec 2026 15:36:40 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <ralf@mandelbit.com>) id 1xea0Y-000000007Ww-0F0i
 for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 15:36:34 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=o9sVtekkDKQqVNGuQqVVaIMZDcMQvLyoKw2Opb6PnCg=; b=gE16NuvNd35kli1zHjeKBxJ4tu
 nmPPiSXNwLIivmNVQxhQPi2v82cONWpQAQn4lPzITsCgSghu7QSUHVDq1AaHVLoGLnlp4B2K4OzLf
 4czWppcCDGVJFYn9aXS6bjwS66k7dIWBT0+nZLjowkkKj7mzFAIVgaRf+3pzPV2ZYUa8=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=o9sVtekkDKQqVNGuQqVVaIMZDcMQvLyoKw2Opb6PnCg=; b=YPO7J97IVuuHyYZlrXNf8WTsu+
 s96CJxKyqlwS54zR5vxJCxQsMqPbE92EdtPCOzVAV/vu6r4nNe05vVhZ7SiNxqY7EqtrtSWwJ9xpq
 W2o7jALRsAWiaQ0F90QRPmfo7TgdN9EeN+yxRDMqvZMs8T7a8gVGVVS2NWt5kJLtdDNM=;
Received: from mout-b-110.mailbox.org ([195.10.208.55])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xea0U-000000007zX-3uim for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 15:36:33 +0000
Received: from smtp2.mailbox.org (smtp2.mailbox.org
 [IPv6:2001:67c:2050:b231:465::2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-b-110.mailbox.org (Postfix) with ESMTPS id 4jrWw64jkCzNkfw
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 18 Dec 2026 16:36:22 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
 s=MBO0001; t=1797608182;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=o9sVtekkDKQqVNGuQqVVaIMZDcMQvLyoKw2Opb6PnCg=;
 b=YdJDlwVM5WUP/adW2ozxJZ6BAp00e7GrRDk2RVkkbZ/jJIeY1TaE/ef7XRkAyDDC7N3F7c
 6aRIQgihVTsgs7Xp3+80Z0rPFU51pCpnGAYLAB2DH/f/5wOGoiXOuCAbW370Nbi4BSur0I
 FrsLVU/YrPdcljAGGf41aTD4teFUuY2HUaQxkZgBuT5rNQ2uTuKxTaPijLUirV0rvJESJo
 2Wh3FZTP4T+uvkvrDuxB8a5rZW6uW+CK2G/HcRW6wOjKUOfsCGFPfQ7q3xZZAOaOavuCxE
 TXoZgt8Qumx2ehp4ciVOJ3OKGBUJQbXPJ7syGZkL/odrYYWghPuAYBFjvZJtFg==
Authentication-Results: outgoing_mbo_mout; dkim=none;
 spf=pass (outgoing_mbo_mout: domain of ralf@mandelbit.com designates
 2001:67c:2050:b231:465::2 as permitted sender)
 smtp.mailfrom=ralf@mandelbit.com
From: Ralf Lici <ralf@mandelbit.com>
To: openvpn-devel@lists.sourceforge.net
Date: Fri, 18 Dec 2026 16:35:54 +0100
Message-ID: <39811083c88fcb2edf0a3013f7f19112b8f7be14.1797607706.git.ralf@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797607706.git.ralf@mandelbit.com>
References: <cover.1797607706.git.ralf@mandelbit.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Rspamd-Queue-Id: 4jrWw64jkCzNkfw
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xea0U-000000007zX-3uim
Subject: [Openvpn-devel] [PATCH ovpn net-next v2 01/15] ovpn: prepare packet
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
X-Spam-Status: No, score=-18.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
 drivers/net/ovpn/netlink.c            | 13 ++++++++-----
 drivers/net/ovpn/pktid.h              | 28 +++++++++++++++++++++------
 5 files changed, 43 insertions(+), 13 deletions(-)

diff --git a/Documentation/netlink/specs/ovpn.yaml b/Documentation/netlink/specs/ovpn.yaml
index ac50d1d7c00a..82f8d90e5d69 100644
--- a/Documentation/netlink/specs/ovpn.yaml
+++ b/Documentation/netlink/specs/ovpn.yaml
@@ -505,8 +505,9 @@ operations:
       name: key-swap-ntf
       notify: key-get
       doc: >-
-        Notification about key having exhausted its IV space and requiring
-        renegotiation
+        Notification about key approaching or having reached its packet ID or
+        usage limit and requiring renegotiation. A key that reached the limit
+        is removed and notified again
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
index 5432bc2eb8e8..8f275017257e 100644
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
@@ -1433,9 +1430,15 @@ int ovpn_nl_key_swap_notify(struct ovpn_peer *peer, u8 key_id)
 		ret = -EINVAL;
 		goto err_unlock;
 	}
-	genlmsg_multicast_netns(&ovpn_nl_family, sock_net(sock->sk), msg, 0,
-				OVPN_NLGRP_PEERS, GFP_ATOMIC);
+	ret = genlmsg_multicast_netns(&ovpn_nl_family, sock_net(sock->sk), msg,
+				      0, OVPN_NLGRP_PEERS, GFP_ATOMIC);
 	rcu_read_unlock();
+	/* msg is already consumed, and no listener is not a failure */
+	if (ret && ret != -ESRCH)
+		return ret;
+
+	netdev_info(peer->ovpn->dev, "peer with id %u should rekey key %u\n",
+		    peer->id, key_id);
 
 	return 0;
 err_unlock:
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
