Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED5C5606A687
	for <openvpn-devel@archiver.kernel.org>; Fri, 18 Dec 2026 13:09:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=TjSvtvD5;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Ko7mlohu;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=lTQJM7V1;
	dkim=neutral header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=Rc68hLbv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=D49hL9F5I5L2XjX1eajdtqDwL5fgOmVg0p7i2pih7nA=; b=TjSvtvD5/rmtBq
	GX+mtneYG+q4zt/7IjL+4SGC9MB7X2QPWGQOImxwtrQBSDsaNaX96PSfUlkhrGp24t/cObuvPj+9q
	8MLhkn2uOpBP7ZPenPsKoOuwhpW9OS+cTL0ZfLhJ/nmGnXMtKu7xmZOpnqv11+045EoGQk/3SUl8f
	cpE=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xeXiS-000000005iQ-1UjN;
	Fri, 18 Dec 2026 13:09:44 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <ralf@mandelbit.com>) id 1xeXiP-000000005iD-1FUf
 for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 13:09:42 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=sdxhYpca81gwigjppSos7zDhMYNhQ8fDhi7l6iXCSNg=; b=Ko7mlohuBQqacHRztldQnDghT4
 hUv7ErYK2rgxqi5idm0iNeh40686cJaRfp1CNp4wuUWjsEWN29aWUMCkRT0yH5LM09zWDKWgV0mq4
 A4rFHkOplpzRN85O3ermhGNexsQlLWZ58ijk6mdNlu8+49HQP5rfbGPYtN0TuF+ubN0s=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=sdxhYpca81gwigjppSos7zDhMYNhQ8fDhi7l6iXCSNg=; b=lTQJM7V1yDG4HLbTdaZctDzyhk
 1e23YrmFbOCOw69Bo2pRqn8KAk5/byK3DUW7N2nUSxR/+Xp6Kkb4Yb2Ld1krQkaXZMLWgshenzEVS
 COwJZP/mlihnwBq4tyaee72MRIcsspE7kbXSM8ROvAsLWw/z2VbSd1ldTXQa4Os5G2NI=;
Received: from mout-b-202.mailbox.org ([195.10.208.62])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xeXiM-000000004RX-0Zxa for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 13:09:41 +0000
Received: from smtp202.mailbox.org (smtp202.mailbox.org
 [IPv6:2001:67c:2050:b231:465::202])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-b-202.mailbox.org (Postfix) with ESMTPS id 4jrSfd6BR2zKnvy
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 18 Dec 2026 14:09:29 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
 s=MBO0001; t=1797599369;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=sdxhYpca81gwigjppSos7zDhMYNhQ8fDhi7l6iXCSNg=;
 b=Rc68hLbv9+/jaaJHv1NbxO4An5t/HsFwljMQex6NGQZ8oqJWSlUMlAnJQF1TjATgL0TK5Y
 FM4b0/qrLxvPud4ciKAfNIAYD/byPcZl+5x+HpufKFc4wgldQRw2I7JxaVqn6a58sQXscN
 Ach335BKnOfCOdVfKVkpzAjpzYY7zhWEXVWxMAsl5AG7D4jzcrBDNPugKDB5R737AHGc59
 upUMP+n3svqL14Caeko2lv6zCNMITjQUV0sBmMtPUy+BgBrYWTYcqiVMjY3t+6lrWtV6hc
 RG6yc7mdDWqo9vd7iki4mVwY8YPxBlDCRtOLf4k2MuezRaaspMaF1XBzH6xPiA==
Authentication-Results: outgoing_mbo_mout; dkim=none;
 spf=pass (outgoing_mbo_mout: domain of ralf@mandelbit.com designates
 2001:67c:2050:b231:465::202 as permitted sender)
 smtp.mailfrom=ralf@mandelbit.com
From: Ralf Lici <ralf@mandelbit.com>
To: openvpn-devel@lists.sourceforge.net
Date: Fri, 18 Dec 2026 14:09:01 +0100
Message-ID: <7de45e75646f67f3c2ba056b9ca4857c2edbe307.1797593732.git.ralf@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797593732.git.ralf@mandelbit.com>
References: <cover.1797593732.git.ralf@mandelbit.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Rspamd-Queue-Id: 4jrSfd6BR2zKnvy
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xeXiM-000000004RX-0Zxa
Subject: [Openvpn-devel] [PATCH ovpn net-next 01/15] ovpn: prepare packet ID
 state for usage limits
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
Changes since RFC v2 https://lore.kernel.org/openvpn-devel/6c66a38af8ea53e4fbc587f087c594573fd8ee6a.1782986577.git.ralf@mandelbit.com/
- Notify userspace for every packet past the soft threshold until the
  notification is sent, rather than only for the packet at the
  threshold.
- Log the rekey request only after the notification is sent.

No changes since RFC v1 https://lore.kernel.org/openvpn-devel/6c66a38af8ea53e4fbc587f087c594573fd8ee6a.1782919654.git.ralf@mandelbit.com/

 drivers/net/ovpn/crypto.h      |  2 ++
 drivers/net/ovpn/crypto_aead.c |  8 ++++++++
 drivers/net/ovpn/netlink.c     |  6 +++---
 drivers/net/ovpn/pktid.h       | 28 ++++++++++++++++++++++------
 4 files changed, 35 insertions(+), 9 deletions(-)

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
