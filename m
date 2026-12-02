Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87BC9606A322
	for <openvpn-devel@archiver.kernel.org>; Wed,  2 Dec 2026 15:16:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=REQp9uDF;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=UrK+VQNv;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=a3R93Fa0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=JqZ/digftli+lG/W2cNWEzkgCvKjKtmesNymwl+08ZM=; b=REQp9uDF+8ZbUz
	O3BjCEV31P8xC7gLWX8yuOY8y+NwqXY2bYzzV13LFNlPQn/EiIyM+ZSmfGdm9NneJQk0rc+coSvI0
	QM5z1kW8P53B9deJL5hnpssItwXfg5ikQDEPpLe1/nyiSV5amvMI5dfBCtNZlvIo9solW1WO20o3o
	GkA=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xYm4Q-000000003Ez-3rvi;
	Wed, 02 Dec 2026 15:16:34 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@blue4.greenie.muc.de>)
 id 1xYm4P-000000003Ek-18EN for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 15:16:33 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=LP1GQYtDC+Wg58d6ilV0p/B8zVZ62+ESuhwQKl1xjhE=; b=UrK+VQNv5fbr7ALn/ZWIoUEnvR
 3AeMMPvdP8vHzLy7b2FKm31Jy6stHkHAWTYIjjymlstHgLLdfu3Ub26BmVbnjLm+bixzTmIAaWE5X
 CteJrywmVfMTaD3Etcyvyk+tm8dTmChFN4UMgH+cSUI03ve5ASzC3dxi+UaeSAY7CkV8=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=LP1GQYtDC+Wg58d6ilV0p/B8zVZ62+ESuhwQKl1xjhE=; b=a3R93Fa02gbqIwFbdojdjcj6GD
 wsgo3TDiOJlYyORL/6guyHGkBrXiZercT2oh3k+XOXu01Sit7SorSRBb6neMdBDMstY7wrqRqPJW9
 kjznbLGjQDhdEoRWPYKO7rY7Y/fkfbGFEb3qPS9amUNu5dgczdEvVfZh2xSBwXX0YZuo=;
Received: from [193.149.48.129] (helo=blue.greenie.muc.de)
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xYm4N-000000007BT-1Ocb for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 15:16:33 +0000
Received: from blue.greenie.muc.de (localhost [127.0.0.1])
 by blue.greenie.muc.de (8.18.1/8.18.1) with ESMTP id 6B2FGOdf021496
 for <openvpn-devel@lists.sourceforge.net>; Wed, 2 Dec 2026 16:16:24 +0100
Received: (from gert@localhost)
 by blue.greenie.muc.de (8.18.2/8.18.1/Submit) id 6B2FGOln021495
 for openvpn-devel@lists.sourceforge.net; Wed, 2 Dec 2026 16:16:24 +0100
From: Gert Doering <gert@greenie.muc.de>
To: openvpn-devel@lists.sourceforge.net
Date: Wed,  2 Dec 2026 16:16:18 +0100
Message-ID: <20261202151624.21484-1-gert@greenie.muc.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <gerrit.1796136386000.I625256cd3a3054cf94510137f3f4579fc5e8098c@gerrit.openvpn.net>
References: <gerrit.1796136386000.I625256cd3a3054cf94510137f3f4579fc5e8098c@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 1.3 (+)
X-Headers-End: 1xYm4N-000000007BT-1Ocb
Subject: [Openvpn-devel] [PATCH v2] forward: drop datagrams from an
 unspecified source address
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

From: Razvan Cojocaru <razvanc@mailbox.org>

A UDP packet from 0.0.0.0 (sent to 255.255.255.255) or from :: crashed
the receiving process before any authentication:

- p2p without --remote: link_socket_bad_incoming_addr() dereferenced
  the NULL remote_list
- server: the stateless HMAC reset reply was sent to the unspecified
  address and hit the ASSERT in process_outgoing_link(); 2.5 crashed
  like p2p instead

tls-auth/tls-crypt don't prevent it on a server, since a replayed client
reset is answered. Such packets can be sent by hosts on the same link,
and by authenticated clients of a TAP server through their tunnel.

Drop them right after reading, before any other processing.

CVE: 2026-142094
Change-Id: I625256cd3a3054cf94510137f3f4579fc5e8098c
Signed-off-by: Razvan Cojocaru <razvanc@mailbox.org>
Acked-by: Ralf Lici <ralf@mandelbit.com>
Gerrit URL: https://gerrit.openvpn.net/c/openvpn-private/+/2387
---

This change was reviewed on Gerrit and approved by at least one
developer. I request to merge it to release/2.6.

Gerrit URL: https://gerrit.openvpn.net/c/openvpn-private/+/2387
This mail reflects revision 2 of this Change.

Acked-by according to Gerrit (reflected above):
Ralf Lici <ralf@mandelbit.com>

        
diff --git a/src/openvpn/forward.c b/src/openvpn/forward.c
index 2255951..eb43944 100644
--- a/src/openvpn/forward.c
+++ b/src/openvpn/forward.c
@@ -986,6 +986,15 @@
     /* Remove socks header if applicable */
     socks_postprocess_incoming_link(c);
 
+    /* A datagram from an unspecified source address (0.0.0.0 or ::)
+     * cannot be answered, and later processing assumes a defined peer */
+    if (c->c2.buf.len > 0 && proto_is_udp(c->c2.link_socket->info.proto)
+        && !link_socket_actual_defined(&c->c2.from))
+    {
+        msg(D_LINK_ERRORS, "UDP: dropping packet from unspecified source address");
+        c->c2.buf.len = 0;
+    }
+
     perf_pop();
 }
 


_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
