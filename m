Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBF49606A32D
	for <openvpn-devel@archiver.kernel.org>; Fri, 18 Dec 2026 15:36:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=lsK5uSrp;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=U4XIdWo/;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=hU+W4Ttv;
	dkim=neutral header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=Pf6NmLLR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=vvle/bDZpi3jpI9vt/lKfEFV0P/q32tg1yyf/CV7u5k=; b=lsK5uSrpthTmew
	GH6vPWc0rztgbx/xeBblTDTVMnoOWQilkLucyR2WIYfaXyMiazU7PR2maFYxY/w9xhSHeJlfzCc6B
	lEA9ODZSkweuL1q/CxCp4I1d32POMvqjlPRM/x/VCY3aKAe+KXpLehcUl8I12tv6+GXbnagAI6PZu
	LVM=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xea0k-000000008Bt-1x1h;
	Fri, 18 Dec 2026 15:36:46 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <ralf@mandelbit.com>) id 1xea0e-000000008AU-43xL
 for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 15:36:40 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=9/rbM41mO+UkNHtgqMA6lZTAoDkJy/V+DqLLBMyztcw=; b=U4XIdWo/2WHjXxc5ba2C3IRuNZ
 iVEr9hOBWhHK8GxGZgqNtTIoaLD4EJhPnV4/iMRAfreI/t37LIAOMLMizZmHIL3sO6r/2xO9vTI1t
 l8zyCzAMthkPXKLFz2jseo5w/D+kD7hTo+TA2gOZ2WgPEdGgPWpZIpxBtehIRRqSTlDk=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=9/rbM41mO+UkNHtgqMA6lZTAoDkJy/V+DqLLBMyztcw=; b=hU+W4Ttv/MMgN4jX48qu7o7hqc
 P+xQOh0yU7KOgrqgK+KICnQTyRVJj9GH+xWmJWY9edoLHH8NfTNmVzxSjL8bRWXEMYcQ9ttt9awL6
 ZmoE+Ng5eQhPxAQ5t6heDsoNviNDnxI9AKcHlL5zH9C7HFnsUnF1rhJGi0FoGzxfN8Yg=;
Received: from mout-b-210.mailbox.org ([195.10.208.40])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xea0Z-000000001t6-1X84 for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 15:36:40 +0000
Received: from smtp2.mailbox.org (smtp2.mailbox.org
 [IPv6:2001:67c:2050:b231:465::2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-b-210.mailbox.org (Postfix) with ESMTPS id 4jrWwB6kHXzFpxM
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 18 Dec 2026 16:36:26 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
 s=MBO0001; t=1797608186;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=9/rbM41mO+UkNHtgqMA6lZTAoDkJy/V+DqLLBMyztcw=;
 b=Pf6NmLLRsb34dAQnTn6T1ypkO8suV7dV2+FYM7giNYoZmx38e409+Y+awq2AUjGGp2SgCY
 OrQRQYh7lQS7StyopmnhjN6uitSAU8z7zICLy5TOeZFclr+KjH6WvP03zSQYWQs0HC4FXW
 KCEumVNQF1Bdjp89+frAGADQsaOWAGpa1Ec0FP+5Lxyba8dSMSaTyl5JwVDMzeDjvpc1k0
 e/4niy7cGaVc5z9ZdbbHWw09dn+32DEtb0WHoExd2+vdw3BKoxgJGb91z51FxCiL9f9MLt
 87vPfXr8En3fwGaU/dfxgjO7ejpyqzq1Kmmw1XuDUCFJV+TxNmE1TK7wCDdr1g==
Authentication-Results: outgoing_mbo_mout; dkim=none;
 spf=pass (outgoing_mbo_mout: domain of ralf@mandelbit.com designates
 2001:67c:2050:b231:465::2 as permitted sender)
 smtp.mailfrom=ralf@mandelbit.com
From: Ralf Lici <ralf@mandelbit.com>
To: openvpn-devel@lists.sourceforge.net
Date: Fri, 18 Dec 2026 16:36:03 +0100
Message-ID: <15f1477937d4a0816c97ef28b2449a7f664afb07.1797607706.git.ralf@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797607706.git.ralf@mandelbit.com>
References: <cover.1797607706.git.ralf@mandelbit.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Rspamd-Queue-Id: 4jrWwB6kHXzFpxM
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xea0Z-000000001t6-1X84
Subject: [Openvpn-devel] [PATCH ovpn net-next v2 10/15] ovpn: add epoch key
 derivation support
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

Add the HKDF-Expand-Label helper used to derive per-epoch data keys and
implicit IVs from an imported epoch PRK, using the OpenVPN labels
"datakey upd", "data_key" and "data_iv".

Use the HMAC-SHA256 library rather than an hmac(sha256) shash, following
the approach used by fscrypt for HKDF. Keeping each PRK as a prepared
HMAC key avoids transform allocations when deriving data keys or
advancing to the next epoch, so these operations cannot fail.

Because epoch derivation uses HMAC-SHA256, the PRK is fixed at 32 bytes.
Keep this size internal until the netlink key format is introduced.

Signed-off-by: Ralf Lici <ralf@mandelbit.com>
---
No changes since v1 https://lore.kernel.org/openvpn-devel/40840ae9653aba9626b7417a8299d151f723695d.1797593732.git.ralf@mandelbit.com/

Changes since RFC v2 https://lore.kernel.org/openvpn-devel/8074a8cd4c5c9ce1c0d0dabf0830514d20dd47a2.1782986577.git.ralf@mandelbit.com/
- Use the HMAC-SHA256 library instead of an hmac(sha256) shash.
- Replace ovpn_epoch_set_prk with ovpn_epoch_key_init.

Changes since RFC v1 https://lore.kernel.org/openvpn-devel/2232f95098268c00dd6ce56e346e02fa0b111a17.1782919654.git.ralf@mandelbit.com/
- Split PRK derivation from PRK installation so later refill code can
  derive scratch future-key state without mutating the active epoch key.

 drivers/net/Kconfig             |   1 +
 drivers/net/ovpn/Makefile       |   1 +
 drivers/net/ovpn/crypto_epoch.c | 161 ++++++++++++++++++++++++++++++++
 drivers/net/ovpn/crypto_epoch.h |  34 +++++++
 4 files changed, 197 insertions(+)
 create mode 100644 drivers/net/ovpn/crypto_epoch.c
 create mode 100644 drivers/net/ovpn/crypto_epoch.h

diff --git a/drivers/net/Kconfig b/drivers/net/Kconfig
index ff79c466712d..6f958535e60e 100644
--- a/drivers/net/Kconfig
+++ b/drivers/net/Kconfig
@@ -109,6 +109,7 @@ config OVPN
 	select CRYPTO_AES
 	select CRYPTO_GCM
 	select CRYPTO_CHACHA20POLY1305
+	select CRYPTO_LIB_SHA256
 	select STREAM_PARSER
 	help
 	  This module enhances the performance of the OpenVPN userspace software
diff --git a/drivers/net/ovpn/Makefile b/drivers/net/ovpn/Makefile
index 704af1deb7c1..9dc2906e7c22 100644
--- a/drivers/net/ovpn/Makefile
+++ b/drivers/net/ovpn/Makefile
@@ -10,6 +10,7 @@ obj-$(CONFIG_OVPN) := ovpn.o
 ovpn-y += bind.o
 ovpn-y += crypto.o
 ovpn-y += crypto_aead.o
+ovpn-y += crypto_epoch.o
 ovpn-y += crypto_key.o
 ovpn-y += main.o
 ovpn-y += io.o
diff --git a/drivers/net/ovpn/crypto_epoch.c b/drivers/net/ovpn/crypto_epoch.c
new file mode 100644
index 000000000000..947bd99760d3
--- /dev/null
+++ b/drivers/net/ovpn/crypto_epoch.c
@@ -0,0 +1,161 @@
+// SPDX-License-Identifier: GPL-2.0
+/*  OpenVPN data channel offload
+ *
+ *  Copyright (C) 2026 OpenVPN, Inc.
+ *
+ *  Author:	Ralf Lici <ralf@mandelbit.com>
+ *		Antonio Quartulli <antonio@openvpn.net>
+ */
+
+#include <linux/netdevice.h>
+#include <linux/unaligned.h>
+
+#include "crypto_epoch.h"
+#include "proto.h"
+
+#define OVPN_EPOCH_DATA_KEY_LABEL "data_key"
+#define OVPN_EPOCH_DATA_IV_LABEL "data_iv"
+#define OVPN_EPOCH_UPDATE_LABEL "datakey upd"
+#define OVPN_EPOCH_LABEL_PREFIX "ovpn "
+#define OVPN_EPOCH_INFO_MAX_SIZE 21
+
+static void ovpn_hkdf_expand(const struct hmac_sha256_key *prk,
+			     const u8 *info, size_t info_len, u8 *okm,
+			     size_t okm_len)
+{
+	u8 prev[SHA256_DIGEST_SIZE];
+	struct hmac_sha256_ctx ctx;
+	size_t copied = 0, todo;
+	u8 counter = 1;
+
+	/* T(0) is the empty string */
+	while (copied < okm_len) {
+		/* T(n) = HMAC-Hash(PRK, T(n-1) | info | n) */
+		hmac_sha256_init(&ctx, prk);
+		if (copied)
+			hmac_sha256_update(&ctx, prev, sizeof(prev));
+		hmac_sha256_update(&ctx, info, info_len);
+		hmac_sha256_update(&ctx, &counter, sizeof(counter));
+		hmac_sha256_final(&ctx, prev);
+
+		/* copy a full digest block or the final partial block */
+		todo = min(sizeof(prev), okm_len - copied);
+		memcpy(okm + copied, prev, todo);
+		copied += todo;
+		counter++;
+	}
+
+	memzero_explicit(prev, sizeof(prev));
+}
+
+static int ovpn_expand_label(const struct hmac_sha256_key *prk,
+			     const u8 *label, size_t label_len, u8 *okm,
+			     u16 okm_len)
+{
+	static const u8 label_prefix[] = OVPN_EPOCH_LABEL_PREFIX;
+	u8 prefix_len = sizeof(label_prefix) - 1, full_len;
+	u8 info[OVPN_EPOCH_INFO_MAX_SIZE];
+	u16 info_len;
+
+	if (WARN_ON_ONCE(!label_len || label_len > 250))
+		return -EINVAL;
+
+	full_len = prefix_len + label_len;
+	info_len = sizeof(okm_len) + full_len + 2;
+	if (WARN_ON_ONCE(info_len > sizeof(info)))
+		return -EINVAL;
+
+	/* encode length, "ovpn " label and empty context */
+	put_unaligned_be16(okm_len, info);
+	info[2] = full_len;
+	memcpy(&info[3], label_prefix, prefix_len);
+	memcpy(&info[3 + prefix_len], label, label_len);
+	info[3 + full_len] = 0;
+
+	ovpn_hkdf_expand(prk, info, info_len, okm, okm_len);
+	memzero_explicit(info, info_len);
+
+	return 0;
+}
+
+/**
+ * ovpn_epoch_key_init - load the first PRK of a direction
+ * @epoch_key: PRK derivation state to initialize
+ * @prk: E_1 as provided by userspace
+ * @cipher_key_len: length of the AEAD keys derived from this PRK
+ *
+ * Epoch 0 is reserved for direct keys, so epoch keys start at 1.
+ */
+void ovpn_epoch_key_init(struct ovpn_epoch_key *epoch_key, const u8 prk[],
+			 unsigned int cipher_key_len)
+{
+	hmac_sha256_preparekey(&epoch_key->prk, prk, OVPN_EPOCH_PRK_SIZE);
+	epoch_key->epoch = 1;
+	epoch_key->cipher_key_len = cipher_key_len;
+}
+
+/**
+ * ovpn_epoch_iterate - advance an epoch PRK to the next epoch
+ * @epoch_key: PRK derivation state
+ *
+ * Epoch data keys are derived from a per-direction PRK. Advancing from E_N to
+ * E_N+1 uses OVPN-Expand-Label(E_N, "datakey upd", "", 32).
+ *
+ * Return: 0 on success, -ERANGE if @epoch_key is already at the last epoch, or
+ * another negative error code otherwise.
+ */
+int ovpn_epoch_iterate(struct ovpn_epoch_key *epoch_key)
+{
+	u8 key[OVPN_EPOCH_PRK_SIZE];
+	int ret;
+
+	BUILD_BUG_ON(OVPN_EPOCH_PRK_SIZE != SHA256_DIGEST_SIZE);
+
+	if (unlikely(epoch_key->epoch == OVPN_MAX_EPOCH))
+		return -ERANGE;
+
+	ret = ovpn_expand_label(&epoch_key->prk, OVPN_EPOCH_UPDATE_LABEL,
+				sizeof(OVPN_EPOCH_UPDATE_LABEL) - 1,
+				key, sizeof(key));
+	if (ret)
+		goto out;
+
+	/* expose the next epoch only after its PRK is installed */
+	hmac_sha256_preparekey(&epoch_key->prk, key, sizeof(key));
+	epoch_key->epoch++;
+
+out:
+	memzero_explicit(key, sizeof(key));
+	return ret;
+}
+
+/**
+ * ovpn_epoch_derive_key - derive the concrete AEAD key for an epoch
+ * @epoch_key: PRK derivation state
+ * @cipher_key: destination for the AEAD cipher key
+ * @implicit_iv: destination for the AEAD implicit IV
+ *
+ * K_i is OVPN-Expand-Label(E_i, "data_key", "", key_size), while the implicit
+ * IV is OVPN-Expand-Label(E_i, "data_iv", "", OVPN_NONCE_SIZE).
+ *
+ * Return: 0 on success or a negative error code otherwise.
+ */
+int ovpn_epoch_derive_key(const struct ovpn_epoch_key *epoch_key,
+			  u8 cipher_key[], u8 implicit_iv[])
+{
+	int ret;
+
+	if (WARN_ON_ONCE(!epoch_key->cipher_key_len ||
+			 epoch_key->cipher_key_len > OVPN_EPOCH_PRK_SIZE))
+		return -EINVAL;
+
+	ret = ovpn_expand_label(&epoch_key->prk, OVPN_EPOCH_DATA_KEY_LABEL,
+				sizeof(OVPN_EPOCH_DATA_KEY_LABEL) - 1,
+				cipher_key, epoch_key->cipher_key_len);
+	if (ret)
+		return ret;
+
+	return ovpn_expand_label(&epoch_key->prk, OVPN_EPOCH_DATA_IV_LABEL,
+				 sizeof(OVPN_EPOCH_DATA_IV_LABEL) - 1,
+				 implicit_iv, OVPN_NONCE_SIZE);
+}
diff --git a/drivers/net/ovpn/crypto_epoch.h b/drivers/net/ovpn/crypto_epoch.h
new file mode 100644
index 000000000000..b3195354950f
--- /dev/null
+++ b/drivers/net/ovpn/crypto_epoch.h
@@ -0,0 +1,34 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*  OpenVPN data channel offload
+ *
+ *  Copyright (C) 2026 OpenVPN, Inc.
+ *
+ *  Author:	Ralf Lici <ralf@mandelbit.com>
+ *		Antonio Quartulli <antonio@openvpn.net>
+ */
+
+#ifndef _NET_OVPN_OVPNEPOCH_H_
+#define _NET_OVPN_OVPNEPOCH_H_
+
+#include <crypto/sha2.h>
+#include <linux/limits.h>
+#include <linux/types.h>
+#include <uapi/linux/ovpn.h>
+
+#define OVPN_EPOCH_PRK_SIZE 32
+#define OVPN_MAX_EPOCH U16_MAX
+
+/* PRK used for key derivation through HKDF-Expand-Label */
+struct ovpn_epoch_key {
+	u16 epoch;
+	unsigned int cipher_key_len;
+	struct hmac_sha256_key prk;
+};
+
+void ovpn_epoch_key_init(struct ovpn_epoch_key *epoch_key, const u8 prk[],
+			 unsigned int cipher_key_len);
+int ovpn_epoch_iterate(struct ovpn_epoch_key *epoch_key);
+int ovpn_epoch_derive_key(const struct ovpn_epoch_key *epoch_key,
+			  u8 cipher_key[], u8 implicit_iv[]);
+
+#endif /* _NET_OVPN_OVPNEPOCH_H_ */
-- 
2.56.1



_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
