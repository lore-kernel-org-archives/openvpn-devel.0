Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DD9A606A322
	for <openvpn-devel@archiver.kernel.org>; Thu,  3 Dec 2026 14:26:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Jx40lKvs;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=MsaMClbi;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=fn7iF95g
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=5Z5aaMlwEcazt4PaHs00kuK9Jg/8InryG+/jqkjaoPc=; b=Jx40lKvsUZijkG
	oJYk9Z1LZEOzvuUahZOq6Xcrxkhg5KfV0lR07LFu5fXGsy/AtMmGBYoI9zWxW+eWS8waVBpF7eroB
	ZXSxAm7D0O//n36NcJ5MjhCobdCXw9wmKPWLZiAQOzCIXjTSOR/zjYBF061HZR2P2p4FzNcjNYoKw
	JcM=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xZ7lf-0000000044L-3dkd;
	Thu, 03 Dec 2026 14:26:39 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@blue4.greenie.muc.de>)
 id 1xZ7le-0000000044D-3WD0 for openvpn-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 14:26:38 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=xoVgUPw+wnCkItL8X7TKGvMf+DtSRAxSD4PpAN2lZfA=; b=MsaMClbiCcVzBs+3tldiXQJcca
 I1KAPFI5TQ4FllM2/ifYO1q1sg2/AY0EwrJ24pVJ2I77LeKiJ4qTXarZDY2oj+Cvmd4suMK5TTVpj
 nxBIDLvezU2mpCt5FPwxTmTAq4Lt/DzOmtZVhz3k1zmsXB7JWIoXFGwnRJfrmUDr7fDw=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=xoVgUPw+wnCkItL8X7TKGvMf+DtSRAxSD4PpAN2lZfA=; b=fn7iF95gv9oFGfiH3w83s0X3bm
 vX+P/ZBPySngVQVzW+E3VqBoJb+3aKNzl/f1MnS0FibZwMGTs4Ryy3vlvq9IUfLmGk9GxImSTUr4l
 h7uWb6QE2p7Yqp44tqAz6ldBv0wrSxw6OhKKhTgZ3SGCN4EuGTb5jvmY+7dDr6Lu/Agg=;
Received: from [193.149.48.129] (helo=blue.greenie.muc.de)
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xZ7ld-000000000lE-3BtR for openvpn-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 14:26:38 +0000
Received: from blue.greenie.muc.de (localhost [127.0.0.1])
 by blue.greenie.muc.de (8.18.1/8.18.1) with ESMTP id 6B3EQU3k001259
 for <openvpn-devel@lists.sourceforge.net>; Thu, 3 Dec 2026 15:26:30 +0100
Received: (from gert@localhost)
 by blue.greenie.muc.de (8.18.2/8.18.1/Submit) id 6B3EQUrs001258
 for openvpn-devel@lists.sourceforge.net; Thu, 3 Dec 2026 15:26:30 +0100
From: Gert Doering <gert@greenie.muc.de>
To: openvpn-devel@lists.sourceforge.net
Date: Thu,  3 Dec 2026 15:26:24 +0100
Message-ID: <20261203142630.1244-1-gert@greenie.muc.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <gerrit.1788477047000.I10326c787cd8149e7617279e45166073d66b9101@gerrit.openvpn.net>
References: <gerrit.1788477047000.I10326c787cd8149e7617279e45166073d66b9101@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 1.3 (+)
X-Headers-End: 1xZ7ld-000000000lE-3BtR
Subject: [Openvpn-devel] [PATCH v2] dco_freebsd: close DCO fds when closing
 the tun device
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

From: Antonio Quartulli <antonio@mandelbit.com>

On FreeBSD close_tun_dco() is never called: its only call site lives in
the Linux close_tun(), behind a TARGET_FREEBSD guard that can never be
true there. As a result the DCO control socket and notification pipe
leak every time the tun device is closed (e.g. on restart without
--persist-tun).

Call close_tun_dco() from the FreeBSD close_tun() as well. Since that
function already destroys the interface via "ifconfig destroy" (and
keeps it when persistent_if is set), reduce close_tun_dco() to closing
the fds and drop the now unused remove_interface().

While at it, remove the dead TARGET_FREEBSD guard from the Linux
close_tun().

Change-Id: I10326c787cd8149e7617279e45166073d66b9101
Signed-off-by: Antonio Quartulli <antonio@mandelbit.com>
Acked-by: Razvan Cojocaru <razvanc@mailbox.org>
Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/1897
---

This change was reviewed on Gerrit and approved by at least one
developer. I request to merge it to master.

Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/1897
This mail reflects revision 2 of this Change.

Acked-by according to Gerrit (reflected above):
Razvan Cojocaru <razvanc@mailbox.org>

        
diff --git a/src/openvpn/dco_freebsd.c b/src/openvpn/dco_freebsd.c
index d933aaf..78b8daa 100644
--- a/src/openvpn/dco_freebsd.c
+++ b/src/openvpn/dco_freebsd.c
@@ -306,26 +306,6 @@
     return 0;
 }
 
-static int
-remove_interface(struct tuntap *tt)
-{
-    int ret;
-    struct ifreq ifr;
-
-    CLEAR(ifr);
-    snprintf(ifr.ifr_name, IFNAMSIZ, "%s", tt->dco.ifname);
-
-    ret = ioctl(tt->dco.fd, SIOCIFDESTROY, &ifr);
-    if (ret)
-    {
-        msg(M_ERR, "Failed to remove interface %s", ifr.ifr_name);
-    }
-
-    tt->dco.ifname[0] = 0;
-
-    return ret;
-}
-
 int
 open_tun_dco(struct tuntap *tt, openvpn_net_ctx_t *ctx, const char *dev)
 {
@@ -348,7 +328,7 @@
 void
 close_tun_dco(struct tuntap *tt, openvpn_net_ctx_t *ctx)
 {
-    remove_interface(tt);
+    /* the interface itself is destroyed by close_tun() via ifconfig */
     close_fd(&tt->dco);
 }
 
diff --git a/src/openvpn/tun.c b/src/openvpn/tun.c
index af48921..b793556 100644
--- a/src/openvpn/tun.c
+++ b/src/openvpn/tun.c
@@ -2240,12 +2240,10 @@
 {
     ASSERT(tt);
 
-#if defined(TARGET_LINUX) || defined(TARGET_FREEBSD)
     if (tun_dco_enabled(tt))
     {
         close_tun_dco(tt, ctx);
     }
-#endif
     close_tun_generic(tt);
     free(tt);
 }
@@ -2825,6 +2823,11 @@
 {
     ASSERT(tt);
 
+    if (tun_dco_enabled(tt))
+    {
+        close_tun_dco(tt, ctx);
+    }
+
     if (tt->persistent_if) /* keep pre-existing if around */
     {
         close_tun_generic(tt);


_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
