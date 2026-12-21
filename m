Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF216606A332
	for <openvpn-devel@archiver.kernel.org>; Mon, 21 Dec 2026 11:21:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Oo5k1rtk;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=QbwYfQE8;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=KHzyiIcV;
	dkim=neutral header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=1QxbMjRJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=4oAyc2U8Kdp4QbkhyrGBcQohRg0DOaDPDFtakkRckpg=; b=Oo5k1rtkHpD7kn
	rTaf6io8EmRWzvEFGTwlMPyK8iB4symx64VUYP513NA5N/nLdbzqtCKy7BJYJenlifnZrZsoWMseR
	lkmHNDIqFFGn011DP7N/I3PmvPjRFHB8RRsajCd++BVoJctBomBDV/wM/R/el6/bKqZtrlCRiKaTw
	SEw=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xfbSW-000000000YC-20Y1;
	Mon, 21 Dec 2026 11:21:40 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <ralf@mandelbit.com>) id 1xfbSU-000000000Wo-1NOB
 for openvpn-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 11:21:38 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=++NrtWSDC5Ztib6yua7bXOF/uhF7RdjkJ9nu7qbHJEM=; b=QbwYfQE8uWwSkoOSAzAOEHJCBd
 6Vr/WopOAkRt1PQrH3C6KTjY9Z3e9cAGTW52grlIq8J7WxE55aotBdnX0cyKSkrsa1n2vKMVKO/uj
 vHet0lMfgmQdkFPCObyQwlj4U/MiWNJHO8aqp0++jMM800NNOQXoVrSbKoZhmFrbS0eA=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=++NrtWSDC5Ztib6yua7bXOF/uhF7RdjkJ9nu7qbHJEM=; b=KHzyiIcVXyqfqbIv8Ur7X9LBY+
 YClkiA96n2l+cEexJIsWxu2p81POR2jo3Vsq0siyy/iPO9bcr/d2PZtb3HgPrx3dIOR8yTJ0T+I29
 9rObqK03hbTKRYB4pUoBt5lyAoPUrJRu6aySLsY2kZg80Tj2lUFhw19tPOF8LcbNVDyc=;
Received: from mout-b-106.mailbox.org ([195.10.208.46])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xfbSR-000000007wW-1aHh for openvpn-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 11:21:38 +0000
Received: from smtp1.mailbox.org (smtp1.mailbox.org
 [IPv6:2001:67c:2050:b231:465::1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-b-106.mailbox.org (Postfix) with ESMTPS id 4jtG6Z6yDmzNkg2
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 21 Dec 2026 12:21:26 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
 s=MBO0001; t=1797852087;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=++NrtWSDC5Ztib6yua7bXOF/uhF7RdjkJ9nu7qbHJEM=;
 b=1QxbMjRJQSYB3fAgFa5xYiUAXqNSNOApN6dVJEit04rTApruHLJijlvS+xbTgYusN6wFvj
 Od7nluAGGrREcti5WHed0ckP/b71hRwxLGoUJ66+3HPNJcMnYKMaj2GceT7/yazJsKBQYw
 NtRrKdNn5kWxy9enMZeKRwQDZ17FufyJ9XXAj3qZiWAc8dwjlO9q8pvmnQNXy4cm5ucEUH
 Bwvl0nPEOoaI/xGvsJQ8FQmvVomXicYEnubn98dzkWieeR4c0vAT3qcWdJHpJ1jRR9mnQH
 kSwwXo9Zm58mYSfDuAPDxT4Zu+zdsuMaLbSpoMLqRTrRUNJmvQoc3bgMwCSQHQ==
Authentication-Results: outgoing_mbo_mout; dkim=none;
 spf=pass (outgoing_mbo_mout: domain of ralf@mandelbit.com designates
 2001:67c:2050:b231:465::1 as permitted sender)
 smtp.mailfrom=ralf@mandelbit.com
From: Ralf Lici <ralf@mandelbit.com>
To: openvpn-devel@lists.sourceforge.net
Date: Mon, 21 Dec 2026 12:21:24 +0100
Message-ID: <61543b2fb4e424286106e23bf79559e43ff35664.1797850903.git.ralf@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797850903.git.ralf@mandelbit.com>
References: <cover.1797850903.git.ralf@mandelbit.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=17663; i=ralf@mandelbit.com;
 h=from:subject:message-id; bh=ofCGz360Xdbctx3JxCNg2nRa3TFW5YT/Ek2vGz/xLN8=;
 b=owGbwMvMwCV2eVsY21e+FY8ZT6slMWRrcq+Qn/nI6NZlC/PZixPO7FCd3Vq14b+SltrDsjt9Z
 advB3/d1FHKwiDGxSArpsgy9dXvzy6nDlU+qJUog5nDygQyhIGLUwAmMqOakeGqWVRNVUipcIwE
 96eXrC9fBL5tatp+SUP063QDgbkv7I8xMrzkDnkS03Evekrh/bCUt5bXg9TFKtpX+4vEn4zSbfR
 OYAEA
X-Developer-Key: i=ralf@mandelbit.com; a=openpgp;
 fpr=95EAFBF344CAC279E07D1876D3B65606F50EA8E3
X-Rspamd-Queue-Id: 4jtG6Z6yDmzNkg2
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xfbSR-000000007wW-1aHh
Subject: [Openvpn-devel] [PATCH ovpn net-next v3 15/15] selftests: ovpn:
 exercise epoch keys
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

Extend ovpn-cli's key installation command with an explicit key type so
that the tests can install either direct keys or epoch keys. Use the
same selector for the TCP connect helper when it auto-installs a key.

Add epoch wrappers around the existing UDP and TCP data-path tests. For
UDP, the packet capture filter also checks epoch 1 in DATA_V2 packet
IDs, so the tests verify netlink key installation and the epoch packet
layout without adding a separate topology.

Add YNL tests for KEY_NEW attribute validation to verify that a valid
epoch key is accepted while mixed direct and epoch material, missing key
material, a single epoch direction, or a cipher key length that does not
match the cipher are rejected.

Epoch rotation and future-key refill cannot be covered here because the
selftests use production limits, and the short traffic run does not
consume enough packet-ID or AEAD budget to advance epochs.

Signed-off-by: Ralf Lici <ralf@mandelbit.com>
---
No changes since v2 https://lore.kernel.org/openvpn-devel/e26421ca65ad687df74d504375437da179650bb8.1797607706.git.ralf@mandelbit.com/

No changes since v1 https://lore.kernel.org/openvpn-devel/96635ce86fff9b57f45e2a96769d25f09e5c74c4.1797593732.git.ralf@mandelbit.com/

Changes since RFC v2 https://lore.kernel.org/openvpn-devel/93d28583fda6f6983e567ca9a724892478e688ad.1782986577.git.ralf@mandelbit.com/
- Add YNL tests for KEY_NEW attribute validation.

No changes since RFC v1 https://lore.kernel.org/openvpn-devel/d6fa57646d97b24e60613f8b28665610244846e8.1782919654.git.ralf@mandelbit.com/

 tools/testing/selftests/net/ovpn/Makefile     |   2 +
 tools/testing/selftests/net/ovpn/common.sh    |  20 ++-
 tools/testing/selftests/net/ovpn/ovpn-cli.c   | 116 +++++++++++++++---
 .../selftests/net/ovpn/test-epoch-tcp.sh      |  11 ++
 .../testing/selftests/net/ovpn/test-epoch.sh  |  10 ++
 tools/testing/selftests/net/ovpn/test-mark.sh |   3 +-
 tools/testing/selftests/net/ovpn/test.sh      |  54 +++++++-
 7 files changed, 188 insertions(+), 28 deletions(-)
 create mode 100755 tools/testing/selftests/net/ovpn/test-epoch-tcp.sh
 create mode 100755 tools/testing/selftests/net/ovpn/test-epoch.sh

diff --git a/tools/testing/selftests/net/ovpn/Makefile b/tools/testing/selftests/net/ovpn/Makefile
index 35e4c9d4fc68..6fa212c6d0a3 100644
--- a/tools/testing/selftests/net/ovpn/Makefile
+++ b/tools/testing/selftests/net/ovpn/Makefile
@@ -36,6 +36,8 @@ TEST_PROGS := \
 	test-chachapoly.sh \
 	test-close-socket-tcp.sh \
 	test-close-socket.sh \
+	test-epoch-tcp.sh \
+	test-epoch.sh \
 	test-float.sh \
 	test-large-mtu.sh \
 	test-mark.sh \
diff --git a/tools/testing/selftests/net/ovpn/common.sh b/tools/testing/selftests/net/ovpn/common.sh
index da732c64ffea..43bc2ee04621 100644
--- a/tools/testing/selftests/net/ovpn/common.sh
+++ b/tools/testing/selftests/net/ovpn/common.sh
@@ -12,6 +12,7 @@ OVPN_TCP_PEERS_FILE=${OVPN_TCP_PEERS_FILE:-tcp_peers.txt}
 OVPN_CLI=${OVPN_CLI:-${OVPN_COMMON_DIR}/ovpn-cli}
 OVPN_YNL=${OVPN_YNL:-${OVPN_COMMON_DIR}/../../../../net/ynl/pyynl/cli.py}
 OVPN_ALG=${OVPN_ALG:-aes}
+OVPN_KEY_TYPE=${OVPN_KEY_TYPE:-direct}
 OVPN_PROTO=${OVPN_PROTO:-UDP}
 OVPN_FLOAT=${OVPN_FLOAT:-0}
 OVPN_SYMMETRIC_ID=${OVPN_SYMMETRIC_ID:-0}
@@ -197,8 +198,14 @@ ovpn_build_capture_filter() {
 	# headers in the outer packet.
 	if [[ "${2}" == *:* ]]; then
 		printf "ip6 and ip6[6] = 17 and ip6[48:4] = %s" "${1}"
+		if [ "${OVPN_KEY_TYPE}" == "epoch" ]; then
+			printf " and ip6[52:2] = 0x0001"
+		fi
 	else
 		printf "ip and udp[8:4] = %s" "${1}"
+		if [ "${OVPN_KEY_TYPE}" == "epoch" ]; then
+			printf " and udp[12:2] = 0x0001"
+		fi
 	fi
 }
 
@@ -229,8 +236,8 @@ ovpn_add_peer() {
 
 			for p in $(seq 1 ${OVPN_NUM_PEERS}); do
 				ip netns exec "${server_ns}" ${OVPN_CLI} \
-					new_key tun0 ${p} 1 0 ${OVPN_ALG} 0 \
-					data64.key
+					new_key tun0 ${p} 1 0 ${OVPN_ALG} \
+					${OVPN_KEY_TYPE} 0 data64.key
 			done
 		else
 			peer_ns="ovpn_peer${1}"
@@ -252,7 +259,8 @@ ovpn_add_peer() {
 				tun${1} ${PEER_ID} ${TX_ID} ${LPORT} ${RADDR} \
 				${RPORT}
 			ip netns exec "${peer_ns}" ${OVPN_CLI} new_key tun${1} \
-				${PEER_ID} 1 0 ${OVPN_ALG} 1 data64.key
+				${PEER_ID} 1 0 ${OVPN_ALG} ${OVPN_KEY_TYPE} \
+				1 data64.key
 		fi
 	else
 		if [ ${1} -eq 0 ]; then
@@ -263,7 +271,8 @@ ovpn_add_peer() {
 				for p in $(seq 1 ${OVPN_NUM_PEERS}); do
 					ip netns exec "${server_ns}" \
 						${OVPN_CLI} new_key tun0 ${p} \
-						1 0 ${OVPN_ALG} 0 data64.key \
+						1 0 ${OVPN_ALG} \
+						${OVPN_KEY_TYPE} 0 data64.key \
 						|| rc=1
 				done
 				exit ${rc}
@@ -281,7 +290,8 @@ ovpn_add_peer() {
 				TX_ID=${1}
 			fi
 			ip netns exec "${peer_ns}" ${OVPN_CLI} connect tun${1} \
-				${PEER_ID} ${TX_ID} 10.10.${1}.1 1 data64.key
+				${PEER_ID} ${TX_ID} 10.10.${1}.1 1 \
+				${OVPN_KEY_TYPE} data64.key
 		fi
 	fi
 }
diff --git a/tools/testing/selftests/net/ovpn/ovpn-cli.c b/tools/testing/selftests/net/ovpn/ovpn-cli.c
index 00b80bc5157f..97bb12a5a9b8 100644
--- a/tools/testing/selftests/net/ovpn/ovpn-cli.c
+++ b/tools/testing/selftests/net/ovpn/ovpn-cli.c
@@ -63,6 +63,11 @@ enum ovpn_key_direction {
 	KEY_DIR_OUT,
 };
 
+enum ovpn_key_type {
+	KEY_TYPE_DIRECT = 0,
+	KEY_TYPE_EPOCH,
+};
+
 #define KEY_LEN (256 / 8)
 #define NONCE_LEN 8
 
@@ -132,6 +137,7 @@ struct ovpn_ctx {
 	__u32 keepalive_interval;
 	__u32 keepalive_timeout;
 
+	enum ovpn_key_type key_type;
 	enum ovpn_key_direction key_dir;
 	enum ovpn_key_slot key_slot;
 	int key_id;
@@ -453,6 +459,18 @@ static int ovpn_parse_cipher(const char *cipher, struct ovpn_ctx *ctx)
 	return 0;
 }
 
+static int ovpn_parse_key_type(const char *type, struct ovpn_ctx *ctx)
+{
+	if (strcmp(type, "direct") == 0)
+		ctx->key_type = KEY_TYPE_DIRECT;
+	else if (strcmp(type, "epoch") == 0)
+		ctx->key_type = KEY_TYPE_EPOCH;
+	else
+		return -ENOTSUP;
+
+	return 0;
+}
+
 static int ovpn_parse_key_direction(const char *dir, struct ovpn_ctx *ctx)
 {
 	int in_dir;
@@ -971,9 +989,38 @@ static int ovpn_get_peer(struct ovpn_ctx *ovpn)
 	return ret;
 }
 
+static int ovpn_put_direct_key(struct nl_msg *msg, int attr, const __u8 *key,
+			       const __u8 *nonce)
+{
+	struct nlattr *key_dir;
+
+	key_dir = nla_nest_start(msg, attr);
+	NLA_PUT(msg, OVPN_A_KEYDIR_CIPHER_KEY, KEY_LEN, key);
+	NLA_PUT(msg, OVPN_A_KEYDIR_NONCE_TAIL, NONCE_LEN, nonce);
+	nla_nest_end(msg, key_dir);
+
+	return 0;
+nla_put_failure:
+	return -1;
+}
+
+static int ovpn_put_epoch_key(struct nl_msg *msg, int attr, const __u8 *key)
+{
+	struct nlattr *epoch;
+
+	epoch = nla_nest_start(msg, attr);
+	NLA_PUT(msg, OVPN_A_EPOCH_KEY, KEY_LEN, key);
+	NLA_PUT_U32(msg, OVPN_A_EPOCH_CIPHER_KEY_LEN, KEY_LEN);
+	nla_nest_end(msg, epoch);
+
+	return 0;
+nla_put_failure:
+	return -1;
+}
+
 static int ovpn_new_key(struct ovpn_ctx *ovpn)
 {
-	struct nlattr *keyconf, *key_dir;
+	struct nlattr *keyconf;
 	struct nl_ctx *ctx;
 	int ret = -1;
 
@@ -987,15 +1034,37 @@ static int ovpn_new_key(struct ovpn_ctx *ovpn)
 	NLA_PUT_U32(ctx->nl_msg, OVPN_A_KEYCONF_KEY_ID, ovpn->key_id);
 	NLA_PUT_U32(ctx->nl_msg, OVPN_A_KEYCONF_CIPHER_ALG, ovpn->cipher);
 
-	key_dir = nla_nest_start(ctx->nl_msg, OVPN_A_KEYCONF_ENCRYPT_DIR);
-	NLA_PUT(ctx->nl_msg, OVPN_A_KEYDIR_CIPHER_KEY, KEY_LEN, ovpn->key_enc);
-	NLA_PUT(ctx->nl_msg, OVPN_A_KEYDIR_NONCE_TAIL, NONCE_LEN, ovpn->nonce);
-	nla_nest_end(ctx->nl_msg, key_dir);
+	switch (ovpn->key_type) {
+	case KEY_TYPE_DIRECT:
+		ret = ovpn_put_direct_key(ctx->nl_msg,
+					  OVPN_A_KEYCONF_ENCRYPT_DIR,
+					  ovpn->key_enc, ovpn->nonce);
+		if (ret)
+			goto nla_put_failure;
 
-	key_dir = nla_nest_start(ctx->nl_msg, OVPN_A_KEYCONF_DECRYPT_DIR);
-	NLA_PUT(ctx->nl_msg, OVPN_A_KEYDIR_CIPHER_KEY, KEY_LEN, ovpn->key_dec);
-	NLA_PUT(ctx->nl_msg, OVPN_A_KEYDIR_NONCE_TAIL, NONCE_LEN, ovpn->nonce);
-	nla_nest_end(ctx->nl_msg, key_dir);
+		ret = ovpn_put_direct_key(ctx->nl_msg,
+					  OVPN_A_KEYCONF_DECRYPT_DIR,
+					  ovpn->key_dec, ovpn->nonce);
+		if (ret)
+			goto nla_put_failure;
+		break;
+	case KEY_TYPE_EPOCH:
+		ret = ovpn_put_epoch_key(ctx->nl_msg,
+					 OVPN_A_KEYCONF_ENCRYPT_EPOCH,
+					 ovpn->key_enc);
+		if (ret)
+			goto nla_put_failure;
+
+		ret = ovpn_put_epoch_key(ctx->nl_msg,
+					 OVPN_A_KEYCONF_DECRYPT_EPOCH,
+					 ovpn->key_dec);
+		if (ret)
+			goto nla_put_failure;
+		break;
+	default:
+		ret = -EINVAL;
+		goto nla_put_failure;
+	}
 
 	nla_nest_end(ctx->nl_msg, keyconf);
 
@@ -1741,7 +1810,7 @@ static void usage(const char *cmd)
 		"\tipv6: whether the socket should listen to the IPv6 wildcard address\n");
 
 	fprintf(stderr,
-		"* connect <iface> <peer_id> <tx_id> <raddr> <rport> [key_file]: start connecting peer of TCP-based VPN session\n");
+		"* connect <iface> <peer_id> <tx_id> <raddr> <rport> [key_type key_file]: start connecting peer of TCP-based VPN session\n");
 	fprintf(stderr, "\tiface: ovpn interface name\n");
 	fprintf(stderr,
 		"\tpeer_id: peer ID found in data packets received from this peer\n");
@@ -1749,8 +1818,8 @@ static void usage(const char *cmd)
 		"\ttx_id: peer ID to be used when sending to this peer, 'none' for symmetric peer ID\n");
 	fprintf(stderr, "\traddr: peer IP address to connect to\n");
 	fprintf(stderr, "\trport: peer TCP port to connect to\n");
-	fprintf(stderr,
-		"\tkey_file: file containing the symmetric key for encryption\n");
+	fprintf(stderr, "\tkey_type: key type, supported: direct, epoch\n");
+	fprintf(stderr, "\tkey_file: file containing the pre-shared key\n");
 
 	fprintf(stderr,
 		"* new_peer <iface> <peer_id> <tx_id> <lport> <raddr> <rport> [vpnaddr]: add new peer\n");
@@ -1799,7 +1868,7 @@ static void usage(const char *cmd)
 		"\tpeer_id: peer ID of the peer to query. All peers are returned if omitted\n");
 
 	fprintf(stderr,
-		"* new_key <iface> <peer_id> <slot> <key_id> <cipher> <key_dir> <key_file>: set data channel key\n");
+		"* new_key <iface> <peer_id> <slot> <key_id> <cipher> <key_type> <key_dir> <key_file>: set data channel key\n");
 	fprintf(stderr, "\tiface: ovpn interface name\n");
 	fprintf(stderr,
 		"\tpeer_id: peer ID of the peer to configure the key for\n");
@@ -1807,6 +1876,7 @@ static void usage(const char *cmd)
 	fprintf(stderr, "\tkey_id: an ID from 0 to 7\n");
 	fprintf(stderr,
 		"\tcipher: cipher to use, supported: aes (AES-GCM), chachapoly (CHACHA20POLY1305)\n");
+	fprintf(stderr, "\tkey_type: key type, supported: direct, epoch\n");
 	fprintf(stderr,
 		"\tkey_dir: key direction, must 0 on one host and 1 on the other\n");
 	fprintf(stderr, "\tkey_file: file containing the pre-shared key\n");
@@ -2302,12 +2372,19 @@ static int ovpn_parse_cmd_args(struct ovpn_ctx *ovpn, int argc, char *argv[])
 		}
 
 		if (argc > 7) {
+			if (argc < 9)
+				return -EINVAL;
+
 			ovpn->key_slot = OVPN_KEY_SLOT_PRIMARY;
 			ovpn->key_id = 0;
 			ovpn->cipher = OVPN_CIPHER_ALG_AES_GCM;
 			ovpn->key_dir = KEY_DIR_OUT;
 
-			ret = ovpn_parse_key(argv[7], ovpn);
+			ret = ovpn_parse_key_type(argv[7], ovpn);
+			if (ret < 0)
+				return -1;
+
+			ret = ovpn_parse_key(argv[8], ovpn);
 			if (ret)
 				return -1;
 		}
@@ -2412,7 +2489,7 @@ static int ovpn_parse_cmd_args(struct ovpn_ctx *ovpn, int argc, char *argv[])
 		}
 		break;
 	case CMD_NEW_KEY:
-		if (argc < 9)
+		if (argc < 10)
 			return -EINVAL;
 
 		ovpn->peer_id = strtoul(argv[3], NULL, 10);
@@ -2435,11 +2512,15 @@ static int ovpn_parse_cmd_args(struct ovpn_ctx *ovpn, int argc, char *argv[])
 		if (ret < 0)
 			return -1;
 
-		ret = ovpn_parse_key_direction(argv[7], ovpn);
+		ret = ovpn_parse_key_type(argv[7], ovpn);
 		if (ret < 0)
 			return -1;
 
-		ret = ovpn_parse_key(argv[8], ovpn);
+		ret = ovpn_parse_key_direction(argv[8], ovpn);
+		if (ret < 0)
+			return -1;
+
+		ret = ovpn_parse_key(argv[9], ovpn);
 		if (ret)
 			return -1;
 		break;
@@ -2503,6 +2584,7 @@ int main(int argc, char *argv[])
 	memset(&ovpn, 0, sizeof(ovpn));
 	ovpn.sa_family = AF_UNSPEC;
 	ovpn.cipher = OVPN_CIPHER_ALG_NONE;
+	ovpn.key_type = KEY_TYPE_DIRECT;
 
 	ovpn.cmd = ovpn_parse_cmd(argv[1]);
 	if (ovpn.cmd == CMD_INVALID) {
diff --git a/tools/testing/selftests/net/ovpn/test-epoch-tcp.sh b/tools/testing/selftests/net/ovpn/test-epoch-tcp.sh
new file mode 100755
index 000000000000..ec7b243d1923
--- /dev/null
+++ b/tools/testing/selftests/net/ovpn/test-epoch-tcp.sh
@@ -0,0 +1,11 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0
+# Copyright (C) 2026 OpenVPN, Inc.
+#
+#	Author:	Ralf Lici <ralf@mandelbit.com>
+#		Antonio Quartulli <antonio@openvpn.net>
+
+OVPN_KEY_TYPE="epoch"
+OVPN_PROTO="TCP"
+
+source test.sh
diff --git a/tools/testing/selftests/net/ovpn/test-epoch.sh b/tools/testing/selftests/net/ovpn/test-epoch.sh
new file mode 100755
index 000000000000..17641dad87c4
--- /dev/null
+++ b/tools/testing/selftests/net/ovpn/test-epoch.sh
@@ -0,0 +1,10 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0
+# Copyright (C) 2026 OpenVPN, Inc.
+#
+#	Author:	Ralf Lici <ralf@mandelbit.com>
+#		Antonio Quartulli <antonio@openvpn.net>
+
+OVPN_KEY_TYPE="epoch"
+
+source test.sh
diff --git a/tools/testing/selftests/net/ovpn/test-mark.sh b/tools/testing/selftests/net/ovpn/test-mark.sh
index 7c1d56e9c525..43b4798fefde 100755
--- a/tools/testing/selftests/net/ovpn/test-mark.sh
+++ b/tools/testing/selftests/net/ovpn/test-mark.sh
@@ -43,7 +43,8 @@ ovpn_mark_prepare_network() {
 	for p in $(seq 1 3); do
 		ovpn_cmd_ok "install server key for peer ${p}" \
 			ip netns exec ovpn_peer0 "${OVPN_CLI}" new_key tun0 \
-				"${p}" 1 0 "${OVPN_ALG}" 0 data64.key
+				"${p}" 1 0 "${OVPN_ALG}" "${OVPN_KEY_TYPE}" \
+				0 data64.key
 	done
 
 	for p in $(seq 1 3); do
diff --git a/tools/testing/selftests/net/ovpn/test.sh b/tools/testing/selftests/net/ovpn/test.sh
index 0762fa83e4b5..cd0a2231cd76 100755
--- a/tools/testing/selftests/net/ovpn/test.sh
+++ b/tools/testing/selftests/net/ovpn/test.sh
@@ -147,6 +147,7 @@ ovpn_run_basic_traffic() {
 			#     - with asymmetric ID: "${p}" one way and "${p} + 9" the
 			#	other way
 			#     - with symmetric ID: "${p}" both ways
+			# - epoch keys: 2 bytes for epoch ("1" at this point)
 			header1=$(printf "0x4800000%x" ${p})
 			header2=$(printf "0x4800000%x" $((p + OVPN_ID_OFFSET)))
 			raddr=$(awk "NR == ${p} {print \$3}" \
@@ -214,6 +215,47 @@ ovpn_run_iperf() {
 	wait "${iperf_pid}" || return 1
 }
 
+ovpn_key_new_raw() {
+	local cipher="$1"
+	local keys="${2:+, $2}"
+	local ifindex
+
+	ifindex=$(ip netns exec ovpn_peer0 cat /sys/class/net/tun0/ifindex)
+	ip netns exec ovpn_peer0 "${OVPN_YNL}" --family ovpn --do key-new \
+		--json "{\"ifindex\": ${ifindex}, \"keyconf\": {
+			\"peer-id\": 1, \"slot\": \"secondary\",
+			\"key-id\": 1, \"cipher-alg\": \"${cipher}\"${keys}}}"
+}
+
+ovpn_epoch_dir() {
+	printf '"%s-epoch": {"key": "%064x", "cipher-key-len": %u}' "$1" 1 "$2"
+}
+
+ovpn_direct_dir() {
+	printf '"%s-dir": {"cipher-key": "%064x", "nonce-tail": "%016x"}' \
+		"$1" 1 1
+}
+
+ovpn_run_key_new_validation() {
+	# the secondary slot is replaced by the key rollout stage
+	ovpn_cmd_ok "accept epoch key" \
+		ovpn_key_new_raw aes-gcm \
+			"$(ovpn_epoch_dir encrypt 32), $(ovpn_epoch_dir decrypt 32)"
+	ovpn_cmd_fail "reject direct and epoch keys together" \
+		ovpn_key_new_raw aes-gcm \
+			"$(ovpn_direct_dir encrypt), $(ovpn_epoch_dir decrypt 32)"
+	ovpn_cmd_fail "reject key without key material" \
+		ovpn_key_new_raw aes-gcm
+	ovpn_cmd_fail "reject epoch key with one direction" \
+		ovpn_key_new_raw aes-gcm "$(ovpn_epoch_dir encrypt 32)"
+	ovpn_cmd_fail "reject AES-GCM epoch key with bad cipher key length" \
+		ovpn_key_new_raw aes-gcm \
+			"$(ovpn_epoch_dir encrypt 20), $(ovpn_epoch_dir decrypt 20)"
+	ovpn_cmd_fail "reject ChaCha20-Poly1305 epoch key with short key" \
+		ovpn_key_new_raw chacha20-poly1305 \
+			"$(ovpn_epoch_dir encrypt 16), $(ovpn_epoch_dir decrypt 16)"
+}
+
 ovpn_run_key_rollover() {
 	local p
 	local peer_ns
@@ -224,11 +266,12 @@ ovpn_run_key_rollover() {
 		peer_ns="ovpn_peer${p}"
 		ovpn_cmd_ok "add secondary key on peer0 for peer ${p}" \
 			ip netns exec ovpn_peer0 ${OVPN_CLI} new_key tun0 \
-				${p} 2 1 ${OVPN_ALG} 0 data64.key
+				${p} 2 1 ${OVPN_ALG} ${OVPN_KEY_TYPE} \
+				0 data64.key
 		ovpn_cmd_ok "add secondary key on peer${p} for peer ${p}" \
 			ip netns exec "${peer_ns}" ${OVPN_CLI} new_key tun${p} \
-				$((p + OVPN_ID_OFFSET)) 2 1 ${OVPN_ALG} 1 \
-				data64.key
+				$((p + OVPN_ID_OFFSET)) 2 1 ${OVPN_ALG} \
+				${OVPN_KEY_TYPE} 1 data64.key
 		ovpn_cmd_ok "swap keys on peer${p}" \
 			ip netns exec "${peer_ns}" ${OVPN_CLI} swap_keys \
 				tun${p} $((p + OVPN_ID_OFFSET))
@@ -365,9 +408,9 @@ trap ovpn_stage_err ERR
 
 ktap_print_header
 if [ "${OVPN_FLOAT}" == "1" ]; then
-	ktap_set_plan 14
+	ktap_set_plan 15
 else
-	ktap_set_plan 13
+	ktap_set_plan 14
 fi
 
 ovpn_cleanup
@@ -380,6 +423,7 @@ ovpn_run_stage "run LAN traffic behind peer1" ovpn_run_lan_traffic
 [ "${OVPN_FLOAT}" == "1" ] && ovpn_run_stage "run floating peer checks" \
 	ovpn_run_float_mode
 ovpn_run_stage "run iperf throughput" ovpn_run_iperf
+ovpn_run_stage "validate KEY_NEW key formats" ovpn_run_key_new_validation
 ovpn_run_stage "run key rollout" ovpn_run_key_rollover
 ovpn_run_stage "query peers" ovpn_run_queries
 ovpn_run_stage "query missing peer fails" ovpn_query_peer_missing
-- 
2.56.1



_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
