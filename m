Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21E53606A322
	for <openvpn-devel@archiver.kernel.org>; Thu,  3 Dec 2026 14:36:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=FxRQw9nB;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=h3iTYV3H;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=klVFIhxT;
	dkim=neutral header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=ykOcy6cb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:Date:To:From:Sender:Reply-To:Cc:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References:List-Unsubscribe-Post:List-Owner;
	bh=IOQk21MsGOaIAl7mDC+UV/hOF7WYGRm0T2hMa5YYFv4=; b=FxRQw9nBcNMtrDtXtmcidJdXZA
	LrhtKutoxc9z2SI7xtHPr9i7FaBB4h2RP58X0zgcSDaUIm49IVkIyuG5reBAc+33DvVbkcprBMl1+
	ISqoeEmdIn7eOoiSRXU/zQCInpTdCbEEIkd2YwGvD0sl6KqniGbpMFcrtpI0ATiaXl7s=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xZ7um-000000007mg-1vj2;
	Thu, 03 Dec 2026 14:36:04 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <ralf@mandelbit.com>) id 1xZ7ul-000000007mZ-2wKY
 for openvpn-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 14:36:03 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:Message-ID:
 Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=hN3cOQms2i+qHERTtlATg4pDbkKo8NY8CWfM4KyJK1M=; b=h3iTYV3HhvdY78fxbiHosy852A
 gUM6u84MFUSILDOn4TwBZbJxVYPnzY0QH17vRX/ib3aRoWotXgI3ngy35yhxS+sTroah6S+1v6TWW
 IScmNff1QBV3wrzyBpTDQYhnXDKwmW5268oJ3HZkSPLuA+YQPdj4hkXkfJI896+sXSzM=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:To:From:
 Sender:Reply-To:Cc:Content-Type:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=hN3cOQms2i+qHERTtlATg4pDbkKo8NY8CWfM4KyJK1M=; b=klVFIhxTiXIKPSYRXsjiKME/v/
 StmXtMFLFLh0Dww7ascQQMzx8CVUa8GLU4EhgPis9r5hLbL/+TAhcUn8Qe18DtMLmrRTWc8D3G5lw
 aZXa3WhDEhdnQa9cq5nezyW753J2JgQ9K0N/FMX+bwA8XRWg1/UbvGJ1GyIl0aeX62fc=;
Received: from mout-b-112.mailbox.org ([195.10.208.42])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xZ7uk-000000003fj-0tU2 for openvpn-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 14:36:03 +0000
Received: from smtp202.mailbox.org (smtp202.mailbox.org
 [IPv6:2001:67c:2050:b231:465::202])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-b-112.mailbox.org (Postfix) with ESMTPS id 4jgHHF6PV0z5vX5
 for <openvpn-devel@lists.sourceforge.net>;
 Thu, 03 Dec 2026 15:35:53 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
 s=MBO0001; t=1796308553;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding;
 bh=hN3cOQms2i+qHERTtlATg4pDbkKo8NY8CWfM4KyJK1M=;
 b=ykOcy6cbWDrF4Vks2YwLn1aKs4k9O4bxwobAl4n4T9puN0Qh1b5EorWQVCCot/EtWOCsOd
 zS8KPfDfb5u+CvoAwKsHuNcQlyAEabaeIEJAHzwCpkqqEEVcD5LM1uqfbCwjRkKh3Cp9RV
 /G/I+tuYltemrDUySuNFLUIzBJUptcOp/RQ3zYBRwR6dZuBNn5hYYb9B0bjgk09ObFf2lK
 ngoWjZpuYGe15Hl3gP3JbDuPD5aZvqezYUEX8Usw1QCxx5c6v7ZDGZTNDer0tWjKY7DDh+
 BrgmUWQgN8FmLQRXAm6glWadmp3kA+0Oep6BPv8u6rc8W+QwtYIJwVTLOkIT8g==
Authentication-Results: outgoing_mbo_mout; dkim=none;
 spf=pass (outgoing_mbo_mout: domain of ralf@mandelbit.com designates
 2001:67c:2050:b231:465::202 as permitted sender)
 smtp.mailfrom=ralf@mandelbit.com
From: Ralf Lici <ralf@mandelbit.com>
To: openvpn-devel@lists.sourceforge.net
Date: Thu,  3 Dec 2026 15:35:48 +0100
Message-ID: <1cc8904a091e98db3f0b5c62e4e35edef936c3a1.1796308415.git.ralf@mandelbit.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Rspamd-Queue-Id: 4jgHHF6PV0z5vX5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xZ7uk-000000003fj-0tU2
Subject: [Openvpn-devel] [PATCH ovpn net v4] ovpn: reject UDP remotes
 incompatible with socket family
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ovpn accepts a userspace-provided socket and a peer remote endpoint
through netlink. For UDP peers, the remote endpoint family selects the
transmit path used later by ovpn_udp_output.

Accepting an IPv6 remote on an AF_INET socket is unsafe. On TX,
ovpn_udp6_output() hands the socket to ip6_dst_lookup_flow(), which
dereferences inet6_sk(sk), e.g. to read srcprefs in
ip6_route_output_flags() when no local address is set. inet6_sk() is
NULL for AF_INET sockets, therefore the first packet sent to such a
peer triggers a NULL pointer dereference.

When a remote is configured through peer new or peer set, reject it if
the socket cannot send to it: an IPv6 remote on a non-AF_INET6 socket,
or an IPv4 remote on an IPv6-only socket. This gives userspace a clear
extack instead of installing a peer that cannot work.

The socket remains owned by userspace after it is attached to ovpn, so
this only covers the socket state visible while the netlink request is
handled. The transmit path still has to re-check socket/remote
compatibility before sending.

Signed-off-by: Ralf Lici <ralf@mandelbit.com>
---
Changes since netdev PR 2026-11-24 https://lore.kernel.org/netdev/20261125002239.1191542-4-antonio@openvpn.net/
- Slim down for net by dropping the parse-once refactor of the peer
  new/set paths and the new helper, and doing the check inline in
  ovpn_nl_peer_modify. (Paolo)

 drivers/net/ovpn/netlink.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/drivers/net/ovpn/netlink.c b/drivers/net/ovpn/netlink.c
index 5432bc2eb8e8..1013810946ee 100644
--- a/drivers/net/ovpn/netlink.c
+++ b/drivers/net/ovpn/netlink.c
@@ -319,6 +319,7 @@ static int ovpn_nl_peer_modify(struct ovpn_peer *peer, struct genl_info *info,
 			       struct nlattr **attrs)
 {
 	struct sockaddr_storage ss = {};
+	struct ovpn_socket *sock;
 	void *local_ip = NULL;
 	u32 interv, timeout;
 	bool rehash = false;
@@ -327,6 +328,22 @@ static int ovpn_nl_peer_modify(struct ovpn_peer *peer, struct genl_info *info,
 	spin_lock_bh(&peer->lock);
 
 	if (ovpn_nl_attr_sockaddr_remote(attrs, &ss)) {
+		/* The socket is owned by userspace: make sure it can reach the
+		 * remote. An IPv6 remote on a socket without IPv6 state would
+		 * crash the TX path in ip6_dst_lookup_flow.
+		 */
+		sock = rcu_dereference_bh(peer->sock);
+		if (sock && ((ss.ss_family == AF_INET6 &&
+			      sock->sk->sk_family != AF_INET6) ||
+			     (ss.ss_family == AF_INET &&
+			      sock->sk->sk_family == AF_INET6 &&
+			      ipv6_only_sock(sock->sk)))) {
+			NL_SET_ERR_MSG_MOD(info->extack,
+					   "remote address family not supported by socket");
+			ret = -EAFNOSUPPORT;
+			goto err_unlock;
+		}
+
 		/* we carry the local IP in a generic container.
 		 * ovpn_peer_reset_sockaddr() will properly interpret it
 		 * based on ss.ss_family
-- 
2.56.1



_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
