Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 351D3606A33B
	for <openvpn-devel@archiver.kernel.org>; Mon, 21 Dec 2026 11:21:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=NCOH0nih;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=d1qDtkOB;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=KIpMSs+X;
	dkim=neutral header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=EuJovAw1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=m00z4NTOW22BdkxvKD7i4xAZQRUjjx5vrAIYE8VRBWE=; b=NCOH0nihuyfIC2
	NhiM2779c9UlgG00GT+jAVSweHtBhTsQGnkQcTz0eFc5gLYSiu1lnb0ol3wXQ/2l7IW1if+YMhF78
	ci4cjy2D1JI6jc04eZ7DsdAQSVx/KThjd1katfqFmysKNHDiud0XUw+balnt45qtScgI8lrSxKjGg
	KXU=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xfbSS-0000000026Z-0bo6;
	Mon, 21 Dec 2026 11:21:36 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <ralf@mandelbit.com>) id 1xfbSR-0000000026M-0JXL
 for openvpn-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 11:21:35 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=icA67JdId6wBsX++OOfZ1KostVWH5SaeP77QAKAZsUo=; b=d1qDtkOBYnEDryakfH1dJKHBD5
 3u9fORnpaM7CbAD/KUNGHKspUW+u09GwIh2tg56ZOJSVI7jvrZJDQms363ddIR3tJ2ancEPjPHl5i
 dOLRYwXnby+2rVaTQ5leZuCwrTIEWPURraCQeXW8Gga/ABbmFrfxCHe3idDXXP5Lp0xw=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=icA67JdId6wBsX++OOfZ1KostVWH5SaeP77QAKAZsUo=; b=KIpMSs+XQ2D4kyHQZsURlrahju
 WObR78F1wvUPH+oh/AIQggMAQopwnGpjdnBjBpi0SiENutKcPYSvAwHsOSvx1XnSChERjbP3zkBQv
 K4gOIpjkA71BVPeyIJnatPh/ccRp4KrwN5drIumhqBs7GzP7noZT+k4Fq2pZbX98HNXo=;
Received: from mout-b-210.mailbox.org ([195.10.208.40])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xfbSM-000000007DU-475D for openvpn-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 11:21:35 +0000
Received: from smtp1.mailbox.org (smtp1.mailbox.org
 [IPv6:2001:67c:2050:b231:465::1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-b-210.mailbox.org (Postfix) with ESMTPS id 4jtG6V53MQzFqFM
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 21 Dec 2026 12:21:22 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
 s=MBO0001; t=1797852082;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=icA67JdId6wBsX++OOfZ1KostVWH5SaeP77QAKAZsUo=;
 b=EuJovAw1u2F2qcOletUr7zBvM3dV8VD+y0SzCNiFQdV6v3ZeU/9egipSwGraNkM3X39Qnt
 7E557vwmmL26nSi2k0J09y28qHhtzZw9EtwFxc+XIwXL9Kwc8Thni0zvjZuv7yMm3uz7mz
 gboirDQGqfAH1dfV0GumML+Gx04nAUcsZDseuLKGJc+gibED7aEN6F/x7uvCt/UaK4m6Er
 /5O9ri8X0Z5dIuZh7ygi0heVHEgQbaOgSqK44/3gvbhE59J0NEdlSGSX2ISUt8AiVhi4OJ
 3u5Gs7I09IPQ4fTpA+XaqfgyxZBTc/KvPnSP0DfJjlzPRpiSgQkeViHpKL/DaQ==
Authentication-Results: outgoing_mbo_mout; dkim=none;
 spf=pass (outgoing_mbo_mout: domain of ralf@mandelbit.com designates
 2001:67c:2050:b231:465::1 as permitted sender)
 smtp.mailfrom=ralf@mandelbit.com
From: Ralf Lici <ralf@mandelbit.com>
To: openvpn-devel@lists.sourceforge.net
Date: Mon, 21 Dec 2026 12:21:12 +0100
Message-ID: <027c099e406edb21d87e9afe2b98844f26e74c89.1797850903.git.ralf@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797850903.git.ralf@mandelbit.com>
References: <cover.1797850903.git.ralf@mandelbit.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=6047; i=ralf@mandelbit.com;
 h=from:subject:message-id; bh=YRmXCRBSLoOt8u8N7LJJj2tid01GGcWDi6QufcS2P2Y=;
 b=owGbwMvMwCV2eVsY21e+FY8ZT6slMWRrci+Lmnvj78+5F09eWHGzRt10+ZNjzhzc4kfe6AmE2
 YjZPj6wtaOUhUGMi0FWTJFl6qvfn11OHap8UCtRBjOHlQlkCAMXpwBMpHwWI8P+3zsXv5hge+/D
 kaWVsu95xY8U7zuYWnZg8rtcZ7n/2k+jGf5p86t9DUy5s+/8f97oVdEv3JT+pz795p846de6OGP
 N7p+cAA==
X-Developer-Key: i=ralf@mandelbit.com; a=openpgp;
 fpr=95EAFBF344CAC279E07D1876D3B65606F50EA8E3
X-Rspamd-Queue-Id: 4jtG6V53MQzFqFM
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xfbSM-000000007DU-475D
Subject: [Openvpn-devel] [PATCH ovpn net-next v3 03/15] ovpn: limit AEAD
 decrypt verification failures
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

OpenVPN userspace tracks AEAD tag verification failures per decrypt key.
It asks for a new key after more than 2^35 failures and stops attempting
AEAD decryption with that key after more than 2^36 failures.

Mirror that behavior in ovpn. Count only crypto_aead_decrypt
authentication failures, reported by the crypto API as -EBADMSG, and
notify userspace once when the soft threshold is crossed, retrying with
a later failure if the notification cannot be sent. Once the hard
threshold is exceeded, reject new decrypt attempts with the same key
before submitting more crypto work.

This applies to all ovpn AEAD ciphers, not only AES-GCM, and is
independent from the AES-GCM packet/block usage limits.

Signed-off-by: Ralf Lici <ralf@mandelbit.com>
---
Changes since v2 https://lore.kernel.org/openvpn-devel/faa2622522c6d8acea8f3956634cb21e08eec58d.1797607706.git.ralf@mandelbit.com/
- Mention decrypt failures in the key-swap-ntf doc. (Sashiko)

No changes since v1 https://lore.kernel.org/openvpn-devel/bd5e1082cf82f78d3e948031610370c936f4aea1.1797593732.git.ralf@mandelbit.com/

Changes since RFC v2 https://lore.kernel.org/openvpn-devel/9ddcecb7c766c02e48f3bbe7c88eba4e195df68f.1782986577.git.ralf@mandelbit.com/
- Replace the decrypt-failure notification bit with an atomic flag and
  retry the notification with a later failure if it cannot be sent.

No changes since RFC v1 https://lore.kernel.org/openvpn-devel/ff21c6997ad080e4b23541fccba120730de8e96d.1782919654.git.ralf@mandelbit.com/

 Documentation/netlink/specs/ovpn.yaml |  5 +++--
 drivers/net/ovpn/crypto.h             |  3 +++
 drivers/net/ovpn/crypto_aead.c        | 22 ++++++++++++++++++++++
 drivers/net/ovpn/crypto_aead.h        |  1 +
 drivers/net/ovpn/io.c                 |  8 ++++++++
 5 files changed, 37 insertions(+), 2 deletions(-)

diff --git a/Documentation/netlink/specs/ovpn.yaml b/Documentation/netlink/specs/ovpn.yaml
index 925da2ce28a1..7a488ec59738 100644
--- a/Documentation/netlink/specs/ovpn.yaml
+++ b/Documentation/netlink/specs/ovpn.yaml
@@ -506,8 +506,9 @@ operations:
       notify: key-get
       doc: >-
         Notification that a key should be renegotiated, sent when it
-        approaches or reaches its packet ID or usage limit. A key that reached
-        a TX limit is removed and notified again
+        approaches or reaches its packet ID or usage limit or accumulates too
+        many decrypt failures. A key that reached a TX limit is removed and
+        notified again
       mcgrp: peers
     -
       name: key-del
diff --git a/drivers/net/ovpn/crypto.h b/drivers/net/ovpn/crypto.h
index f7b8bbe94b6f..33432864e9be 100644
--- a/drivers/net/ovpn/crypto.h
+++ b/drivers/net/ovpn/crypto.h
@@ -45,6 +45,9 @@ struct ovpn_crypto_key_slot {
 
 	struct crypto_aead *encrypt;
 	struct crypto_aead *decrypt;
+	atomic64_t decrypt_failures;
+	/* whether userspace was notified of excessive decrypt failures */
+	atomic_t decrypt_failure_notified;
 	u8 nonce_tail_xmit[OVPN_NONCE_TAIL_SIZE];
 	u8 nonce_tail_recv[OVPN_NONCE_TAIL_SIZE];
 
diff --git a/drivers/net/ovpn/crypto_aead.c b/drivers/net/ovpn/crypto_aead.c
index 428c84ffbe33..760a44844ff7 100644
--- a/drivers/net/ovpn/crypto_aead.c
+++ b/drivers/net/ovpn/crypto_aead.c
@@ -30,6 +30,23 @@
 
 #define ALG_NAME_AES		"gcm(aes)"
 #define ALG_NAME_CHACHAPOLY	"rfc7539(chacha20,poly1305)"
+#define OVPN_AEAD_DECRYPT_FAILURE_NOTIFY	BIT_ULL(35)
+#define OVPN_AEAD_DECRYPT_FAILURE_LIMIT		BIT_ULL(36)
+
+static bool
+ovpn_aead_decrypt_failure_exceeded(const struct ovpn_crypto_key_slot *ks)
+{
+	return atomic64_read(&ks->decrypt_failures) >
+	       OVPN_AEAD_DECRYPT_FAILURE_LIMIT;
+}
+
+bool ovpn_aead_decrypt_failure_record(struct ovpn_crypto_key_slot *ks)
+{
+	u64 failures = atomic64_inc_return(&ks->decrypt_failures);
+
+	return failures > OVPN_AEAD_DECRYPT_FAILURE_NOTIFY &&
+	       atomic_cmpxchg(&ks->decrypt_failure_notified, 0, 1) == 0;
+}
 
 static int ovpn_aead_encap_overhead(const struct ovpn_crypto_key_slot *ks)
 {
@@ -284,6 +301,9 @@ int ovpn_aead_decrypt(struct ovpn_peer *peer, struct ovpn_crypto_key_slot *ks,
 	if (unlikely(payload_len < 0))
 		return -EINVAL;
 
+	if (unlikely(ovpn_aead_decrypt_failure_exceeded(ks)))
+		return -EKEYREJECTED;
+
 	/* Prepare the skb data buffer to be accessed up until the auth tag.
 	 * This is required because this area is directly mapped into the sg
 	 * list.
@@ -457,6 +477,8 @@ ovpn_aead_crypto_key_slot_new(const struct ovpn_key_config *kc)
 	ovpn_key_usage_limit_init(&ks->xmit_limit, kc->cipher_alg);
 	atomic64_set(&ks->xmit_usage, 0);
 	atomic_set(&ks->xmit_rekey_notified, 0);
+	atomic64_set(&ks->decrypt_failures, 0);
+	atomic_set(&ks->decrypt_failure_notified, 0);
 
 	ks->encrypt = ovpn_aead_init("encrypt", alg_name,
 				     kc->encrypt.cipher_key,
diff --git a/drivers/net/ovpn/crypto_aead.h b/drivers/net/ovpn/crypto_aead.h
index fae3b585a43b..3a8dc096d63e 100644
--- a/drivers/net/ovpn/crypto_aead.h
+++ b/drivers/net/ovpn/crypto_aead.h
@@ -24,5 +24,6 @@ struct ovpn_crypto_key_slot *
 ovpn_aead_crypto_key_slot_new(const struct ovpn_key_config *kc);
 
 enum ovpn_cipher_alg ovpn_aead_crypto_alg(struct ovpn_crypto_key_slot *ks);
+bool ovpn_aead_decrypt_failure_record(struct ovpn_crypto_key_slot *ks);
 
 #endif /* _NET_OVPN_OVPNAEAD_H_ */
diff --git a/drivers/net/ovpn/io.c b/drivers/net/ovpn/io.c
index 0ab4c0212579..e0b854068f38 100644
--- a/drivers/net/ovpn/io.c
+++ b/drivers/net/ovpn/io.c
@@ -128,6 +128,14 @@ void ovpn_decrypt_post(void *data, int ret)
 	/* crypto is done, cleanup skb CB and its members */
 	kfree(ovpn_skb_cb(skb)->crypto_tmp);
 
+	if (unlikely(ret == -EBADMSG)) {
+		/* retry with a later failure if sending fails */
+		if (unlikely(ovpn_aead_decrypt_failure_record(ks)) &&
+		    ovpn_nl_key_swap_notify(peer, ks->key_id))
+			atomic_set(&ks->decrypt_failure_notified, 0);
+		goto drop;
+	}
+
 	if (unlikely(ret < 0))
 		goto drop;
 
-- 
2.56.1



_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
