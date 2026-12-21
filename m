Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3779A606A33D
	for <openvpn-devel@archiver.kernel.org>; Mon, 21 Dec 2026 11:21:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=UM6/qYBF;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=SRnhyEoV;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=ih9fTiZs;
	dkim=neutral header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=Ef0OOlRm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:Date:To:From:Sender:Reply-To:Cc:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References:List-Unsubscribe-Post:List-Owner;
	bh=yRIo7SCNZ8nM1CAFmP83FMUS75WF6YHynmKu46tItko=; b=UM6/qYBF1l6irdyVngAkrtxwmC
	cmi61y5uDFWxiqx0xEvl9a7+rG5swaVyGipcuVW0rLhZND229Qck4O0n6B90ZWuQOvBzJgMRLIZ+H
	ORs6nC+L2S+d7bLOs45nV5/yWBZhe0ksnIYzw1tmItgFnPU1Wx2YKNT81r2xPNkWgQr8=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xfbSS-0000000026a-2i5e;
	Mon, 21 Dec 2026 11:21:36 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <ralf@mandelbit.com>) id 1xfbSP-0000000026Q-3eLv
 for openvpn-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 11:21:34 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:Message-ID:
 Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=9PNySCWr0oDLYH3bICxTTYeWwCRIZvHpZb6MQXBgPJQ=; b=SRnhyEoVLrm5k5pEeGW/6CDyD1
 Zv0yX/3ZVnKnt8jboi/R1MU3jw0BlVXroJ90Mwwl1sgpgZqdJZwn7hdckzHnLGOZ0IgkfXbbUxB1v
 5zwPhcFA/gQcJohLnAbYmgN/KkWcJ5geCGgi2ggAK2xNpm3SgV2+12IvUgDI7O9PQji0=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:To:From:
 Sender:Reply-To:Cc:Content-Type:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=9PNySCWr0oDLYH3bICxTTYeWwCRIZvHpZb6MQXBgPJQ=; b=ih9fTiZs2HvQCvUrngfmCDQu1D
 rZfljPD7k3b3fjNRJ9Y1Oa8QnKLEprMjgLJHYmWh1ThUQX1uRak66fyhGEIgloMYgBR65E5H1m4I6
 5Hn6tSqvv1uq0Z35ABwHfm4F4wfON03GUXNO80nCLDTVzjbdn7Tlje3iQXVzCfVzqJz0=;
Received: from mout-b-202.mailbox.org ([195.10.208.62])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xfbSM-000000007DO-1ebM for openvpn-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 11:21:33 +0000
Received: from smtp1.mailbox.org (smtp1.mailbox.org
 [IPv6:2001:67c:2050:b231:465::1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-b-202.mailbox.org (Postfix) with ESMTPS id 4jtG6T5G3WzKnQp
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 21 Dec 2026 12:21:21 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
 s=MBO0001; t=1797852081;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding;
 bh=9PNySCWr0oDLYH3bICxTTYeWwCRIZvHpZb6MQXBgPJQ=;
 b=Ef0OOlRm+Z0Ab+QT9QNT8WhvdIXoV80DLbELSwGNR4riss5Gf60wb15R5FzqPZQqfDir0L
 qeS88AjeclzKX1HIdONQ4xyOls16r6k0zR1qMpktfIu5Y1shuH3/2es1cLp93gABG/1H9e
 CaC2iOWmm+ZqZCFi+5iXiIv90W0THh0FSdpt6MKMP5aiWfqemtAnTJrn4i9CGkkyGWLnXP
 kIj6qVnJ+as5El9oMbNd07yIbfvo0lXNj8pJ5A0eVDJy1HWApE/LF0yztF0qTNb8T/d+e7
 3H934bSreJfCvX5KHt4Z9ZnVv35a91HbAvFgvQ4sndBJHT5L8dqVrjs630Motw==
Authentication-Results: outgoing_mbo_mout; dkim=none;
 spf=pass (outgoing_mbo_mout: domain of ralf@mandelbit.com designates
 2001:67c:2050:b231:465::1 as permitted sender)
 smtp.mailfrom=ralf@mandelbit.com
From: Ralf Lici <ralf@mandelbit.com>
To: openvpn-devel@lists.sourceforge.net
Date: Mon, 21 Dec 2026 12:21:09 +0100
Message-ID: <cover.1797850903.git.ralf@mandelbit.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=9020; i=ralf@mandelbit.com;
 h=from:subject:message-id; bh=ZsKQHg8CGdgKZS+WtuIGCj5G5o+dmuBjsXjBAKxqzGY=;
 b=owGbwMvMwCV2eVsY21e+FY8ZT6slMWRrci/tUhP9fWxzhMbxDs9De2X2mx/b5vD/5Nz3AhtZ3
 hh5rYhY0VHKwiDGxSArpsgy9dXvzy6nDlU+qJUog5nDygQyhIGLUwAmckmR4X/834d+rwKEVlxm
 WizbcGPNEWWRo+XamU85NW6vt5UJLnnP8Ifb53l5aJLGuTUnexUOmeakXCgPiNxRozzF87Fk0Kw
 CUQ4A
X-Developer-Key: i=ralf@mandelbit.com; a=openpgp;
 fpr=95EAFBF344CAC279E07D1876D3B65606F50EA8E3
X-Rspamd-Queue-Id: 4jtG6T5G3WzKnQp
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xfbSM-000000007DO-1ebM
Subject: [Openvpn-devel] [PATCH ovpn net-next v3 00/15] ovpn: add epoch data
 channel keys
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
X-Spam-Status: No, score=-13.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

This series adds support for OpenVPN epoch data channel keys to the ovpn
kernel module, as specified in the OpenVPN wire protocol draft:

  https://openvpn.github.io/openvpn-rfc/openvpn-wire-protocol.html#section-7.2
  https://openvpn.github.io/openvpn-rfc/openvpn-wire-protocol.html#section-7.5

Epoch keys allow OpenVPN to rotate data-channel AEAD keys without a full
userspace renegotiation whenever a key approaches a packet-ID or cipher
usage limit. Instead of installing a ready-to-use AEAD key and nonce
tail, userspace installs per-direction epoch PRKs and the kernel derives
per-epoch keys and implicit IVs with OVPN-Expand-Label. Conceptually
this matches (D)TLS 1.3, where OVPN-Expand-Label mirrors TLS 1.3's
HKDF-Expand-Label with an "ovpn " prefix and advancing an epoch is the
data-channel analogue of a TLS 1.3 key update or DTLS 1.3 epoch
increment. Epoch packets keep the DATA_V2 opcode with an 8-byte packet
ID (16-bit epoch and 48-bit sequence number), an XOR-based IV, and the
AEAD tag at the tail so payload and tag form one contiguous scatterlist.

The first three patches add TX packet-ID and AES-GCM usage-limit
accounting along with AEAD decrypt verification failure limits. Patches
4-9 refactor direct-key state into per-CPU refcounted key contexts, make
packet layout and packet-ID handling explicit, and allocate RX replay
state lazily on first authentication. Patches 10-15 add epoch key
derivation, key-slot state, packet layout handling, rotation and
workqueue refill, netlink UAPI, and selftests.

Each epoch slot holds current TX/RX contexts, one retiring RX context,
and two future contexts per direction (up to seven contexts total)
rather than the four future keys suggested by the draft. With AES-GCM an
epoch covers about 1 TB, so a peer only falls more than two epochs
behind after minutes of 100 Gbit/s one-way traffic with no return
traffic or keepalives, and two future keys halve the pre-derived context
footprint. When RX advances, TX follows at most one epoch per packet
sent so a quiet sender does not jump past the peer's receive window, and
userspace is notified once TX reaches epoch 0xF000. Key contexts use
percpu_ref because a reference is taken per packet across TX CPUs; patch
7/15 follows the per-CPU conversion series [1].

The selftests verify epoch key installation, UDP/TCP packet layout, and
KEY_NEW attribute validation. They do not exercise rotation or refill
since the production thresholds are cryptographic safety limits and
should not gain test-only knobs. Rotation was tested instead with a
local debug patch lowering those limits on a KASAN, lockdep and kmemleak
kernel (where the kselftests also pass), running iperf3 without splats
or leaks across:
- TCP rotations driven by packet-ID and AES-GCM usage limits (50-80
  epochs);
- one-way UDP where only one side sends, with no loss;
- reordering with netem;
- injected garbage hitting decrypt-failure limits;
- userspace rekeys and key swaps under traffic;
- reaching the end of the epoch space;
- peer and interface teardown under traffic.

Some pre-existing issues also came up during review and are handled
separately:
- ovpn_nl_key_swap_notify puts OVPN_A_KEYCONF_KEY_ID as u16 instead of
  u32 (fix already posted on openvpn-devel).
- ovpn_crypto_kill_key looks up the slot by key ID, so an in-flight
  packet from an old slot can kill a newer slot with the same ID.
- cs->primary_idx is read without READ_ONCE.
- ovpn-cli ovpn_parse_key returns success without copying the key when
  the key file is too short.

[1] https://lore.kernel.org/openvpn-devel/20261012163333.60389-1-marco@mandelbit.com/

Thanks,

Ralf Lici
Mandelbit Srl

---
Changes since v2 https://lore.kernel.org/openvpn-devel/cover.1797607706.git.ralf@mandelbit.com/
- Ignore multicast errors in the rekey notification again, as in v1.
  (Sashiko)
- Document all key-swap-ntf triggers in the spec. (Sashiko)
- Take rx_lock unconditionally for RX epoch promotion. (Sashiko)
- Ratelimit the AEAD transform setup errors, which future-key refills
  can repeat. (Sashiko)
- Document the limits of the TX epoch catch-up in 13/15.

Changes since v1 https://lore.kernel.org/openvpn-devel/cover.1797593732.git.ralf@mandelbit.com/
- Retry the rekey notification when its multicast fails. (Sashiko)
- Skip usage accounting for ciphers without a usage limit. (Sashiko)
- Keep the per-packet key context and key slot fields in the first
  cacheline. (Sashiko)
- Allow different epoch cipher key lengths per direction. (Sashiko)
- Loop in the refill worker instead of requeueing it, so that module
  cleanup flushes every refill. (Sashiko)

Changes since RFC v2 https://lore.kernel.org/openvpn-devel/cover.1782986577.git.ralf@mandelbit.com/
- Rebase onto the current ovpn net-next main tree.
- Enforce AES-GCM usage limits on TX only and drop RX accounting.
- Retry rekey, usage and decrypt-failure notifications that could not be
  sent.
- Refcount key contexts with a percpu_ref and free them from ovpn_wq.
  (Sashiko)
- New patch 9/15 allocates receive replay state only after a key
  authenticates its first packet.
- Derive epoch keys with the HMAC-SHA256 library.
- Reduce the future-key rings from 16 to 2 entries per direction, so the
  receiver accepts packets up to two epochs ahead.
- Look up retiring and future RX keys without taking rx_lock in the
  packet path.
- Promote TX one epoch per packet sent when following RX.
- Notify userspace at TX epoch 0xF000 and stop at the last epoch the
  peer accepts.
- Validate the epoch cipher key length per cipher and add KEY_NEW
  validation selftests.

Changes since RFC v1 https://lore.kernel.org/openvpn-devel/cover.1782919654.git.ralf@mandelbit.com/
- Address review findings by avoiding PRK advancement on failed
  future-key refill, zeroing derived key material on all epoch key
  creation paths, fixing epoch scatterlist sizing/termination, and
  preventing refill work from outliving module text.
- Expand the cover letter based on Arne's suggestion.
- Mention in the cover letter that we're aiming for a unified
  HKDF-Expand implementation as follow-up work.

Ralf Lici (15):
  ovpn: prepare packet ID state for usage limits
  ovpn: enforce AES-GCM usage limits on TX
  ovpn: limit AEAD decrypt verification failures
  ovpn: make direct-key AEAD layout explicit
  ovpn: move key slot lifecycle out of AEAD
  ovpn: move direct key state into key contexts
  ovpn: make key contexts per-CPU refcounted
  ovpn: generalize AEAD packet ID handling
  ovpn: allocate replay state after authentication
  ovpn: add epoch key derivation support
  ovpn: add epoch key slot state
  ovpn: handle epoch AEAD packet format
  ovpn: rotate epoch data keys
  ovpn: accept epoch keys from netlink
  selftests: ovpn: exercise epoch keys

 Documentation/netlink/specs/ovpn.yaml         |  41 +-
 drivers/net/Kconfig                           |   1 +
 drivers/net/ovpn/Makefile                     |   2 +
 drivers/net/ovpn/crypto.c                     |   7 +-
 drivers/net/ovpn/crypto.h                     | 137 +++-
 drivers/net/ovpn/crypto_aead.c                | 629 +++++++++++-------
 drivers/net/ovpn/crypto_aead.h                |   8 +-
 drivers/net/ovpn/crypto_epoch.c               | 161 +++++
 drivers/net/ovpn/crypto_epoch.h               |  59 ++
 drivers/net/ovpn/crypto_key.c                 | 597 +++++++++++++++++
 drivers/net/ovpn/crypto_limits.h              |  87 +++
 drivers/net/ovpn/io.c                         | 208 +++++-
 drivers/net/ovpn/io.h                         |   8 +-
 drivers/net/ovpn/netlink-gen.c                |   9 +-
 drivers/net/ovpn/netlink-gen.h                |   3 +-
 drivers/net/ovpn/netlink.c                    | 130 +++-
 drivers/net/ovpn/pktid.c                      |  17 +-
 drivers/net/ovpn/pktid.h                      | 113 +++-
 drivers/net/ovpn/proto.h                      |  17 +
 drivers/net/ovpn/skb.h                        |   2 +
 include/uapi/linux/ovpn.h                     |  11 +
 tools/testing/selftests/net/ovpn/Makefile     |   2 +
 tools/testing/selftests/net/ovpn/common.sh    |  20 +-
 tools/testing/selftests/net/ovpn/ovpn-cli.c   | 116 +++-
 .../selftests/net/ovpn/test-epoch-tcp.sh      |  11 +
 .../testing/selftests/net/ovpn/test-epoch.sh  |  10 +
 tools/testing/selftests/net/ovpn/test-mark.sh |   3 +-
 tools/testing/selftests/net/ovpn/test.sh      |  54 +-
 28 files changed, 2120 insertions(+), 343 deletions(-)
 create mode 100644 drivers/net/ovpn/crypto_epoch.c
 create mode 100644 drivers/net/ovpn/crypto_epoch.h
 create mode 100644 drivers/net/ovpn/crypto_key.c
 create mode 100644 drivers/net/ovpn/crypto_limits.h
 create mode 100755 tools/testing/selftests/net/ovpn/test-epoch-tcp.sh
 create mode 100755 tools/testing/selftests/net/ovpn/test-epoch.sh


base-commit: 7ccc5e05043b1bb84326b19a2b05938d8f7a2ae6
-- 
2.56.1



_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
