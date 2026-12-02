Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3072606A31A
	for <openvpn-devel@archiver.kernel.org>; Wed,  2 Dec 2026 14:55:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=I5rK6fEc;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=feR89MES;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=OlaCaMBY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=sy2bgOt6MnTToJRBexkLWrvMrItqJCeeD9A+0/uV2D4=; b=I5rK6fEcWnhvP6
	X71B6NRIG8E4CR4Px6vwk63J8mkf0SkVVsAsPCDufCb/fDHRD1RZpaCvT0WPTHQE4tLseH7PrvegO
	4Q5wTyYAZ2noOJjD6rKUZYJrekzlDxf3aXieLGpEQ0hwZskHzVKDsOw/xg5h1+T7n7ceUNZRmxP1h
	xv0=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xYljc-000000007ct-3uQQ;
	Wed, 02 Dec 2026 14:55:04 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@blue4.greenie.muc.de>)
 id 1xYljY-000000007UL-20Cn for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 14:55:00 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=j3TxuG6UWK/6jl2viFpuqVOjxjF9dwx3fUMSG3w2BrA=; b=feR89MESBAvKG138daKsYUT60P
 qnsAf9Xg/IufM6SKDmNJWS8AmFlAVFQJuu47K3yAzjy9LDIzM8n0hDNEiNeTyqOEDqg1jbapPInGv
 L/jxnZ9jHaeXhfd1iQx+9wJOf3LMfnz6Cufh99r1kgPtJzyNOODepcB5BeC/KTPbrR/o=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=j3TxuG6UWK/6jl2viFpuqVOjxjF9dwx3fUMSG3w2BrA=; b=OlaCaMBYOz7uk/E25LXBnzsGl3
 aG1zbqdBmk3/LEcSsUQCIHFvOestTR7zrXFOoQIdb7HVS2KbzQAWDN0MNa3SYNwaeRxd6RZDN5AmE
 EJ5JnLQtB5aEB2kbqUO0lOquxoJNOONqH6Lv6DZ910wlPdXypAy2nmv7hWzC/3tMa7EU=;
Received: from [193.149.48.129] (helo=blue.greenie.muc.de)
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xYljW-000000008NV-2QG7 for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 14:55:00 +0000
Received: from blue.greenie.muc.de (localhost [127.0.0.1])
 by blue.greenie.muc.de (8.18.1/8.18.1) with ESMTP id 6B2EspOq019429
 for <openvpn-devel@lists.sourceforge.net>; Wed, 2 Dec 2026 15:54:51 +0100
Received: (from gert@localhost)
 by blue.greenie.muc.de (8.18.2/8.18.1/Submit) id 6B2Espat019428
 for openvpn-devel@lists.sourceforge.net; Wed, 2 Dec 2026 15:54:51 +0100
From: Gert Doering <gert@greenie.muc.de>
To: openvpn-devel@lists.sourceforge.net
Date: Wed,  2 Dec 2026 15:54:46 +0100
Message-ID: <20261202145451.19416-1-gert@greenie.muc.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <gerrit.1796136384000.I625256cd3a3054cf94510137f3f4579fc5e8098c@gerrit.openvpn.net>
References: <gerrit.1796136384000.I625256cd3a3054cf94510137f3f4579fc5e8098c@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 1.3 (+)
X-Headers-End: 1xYljW-000000008NV-2QG7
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
Gerrit URL: https://gerrit.openvpn.net/c/openvpn-private/+/2385
---

This change was reviewed on Gerrit and approved by at least one
developer. I request to merge it to master.

Gerrit URL: https://gerrit.openvpn.net/c/openvpn-private/+/2385
This mail reflects revision 2 of this Change.

Acked-by according to Gerrit (reflected above):
Ralf Lici <ralf@mandelbit.com>

        
diff --git a/src/openvpn/forward.c b/src/openvpn/forward.c
index b4277db..12ba552 100644
--- a/src/openvpn/forward.c
+++ b/src/openvpn/forward.c
@@ -1004,6 +1004,15 @@
 
     /* Remove socks header if applicable */
     socks_postprocess_incoming_link(c, sock);
+
+    /* A datagram from an unspecified source address (0.0.0.0 or ::)
+     * cannot be answered, and later processing assumes a defined peer */
+    if (c->c2.buf.len > 0 && proto_is_udp(sock->info.proto)
+        && !link_socket_actual_defined(&c->c2.from))
+    {
+        msg(D_LINK_ERRORS, "UDP: dropping packet from unspecified source address");
+        c->c2.buf.len = 0;
+    }
 }
 
 bool


_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
