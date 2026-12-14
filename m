Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E55E4606A32C
	for <openvpn-devel@archiver.kernel.org>; Mon, 14 Dec 2026 10:11:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=TPUCA+sH;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=QhshPeJf;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=OD7S5BuD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Ls4Z8rml/g20nNm32OSQyCTFcBrmCjlymciQqYwD49Q=; b=TPUCA+sHxY6DNb
	cNcOvEJExycDe/oKWRPAjgfIphkHCu7/g2rUY5wcI8tI4Nnnd2V4NwwjlSFahqwWv9PQEcCYWrhvG
	bTo95n0Bw6bJL2n5dliR1OunMplAgKGW32TwDid0BJrBq41aEgFrakCl2xmbclrbmNiXvkg7TzW7B
	wDw=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xd31X-000000002Q9-1wl5;
	Mon, 14 Dec 2026 10:11:15 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@blue4.greenie.muc.de>)
 id 1xd31U-000000002Og-41go for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 10:11:12 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=JDt6lBWqibR7t46oxb/Au80yCNBp6yBPIelZlCN1GHs=; b=QhshPeJfDD84w7QThwVYiUV0M3
 HC2GxTaIxfVf2+BoCfNjL7e///FeKYFqPQeBO3t82Le4trE659x8eLpTP0SpW0dPuC9GarPxEC4O+
 JegOvgnBvh/Z4Pb63ZEtDHArvooT5dZ3c70gUzUQyZCWW0rEbkHonMEhZ2kC/SfR0ns8=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=JDt6lBWqibR7t46oxb/Au80yCNBp6yBPIelZlCN1GHs=; b=OD7S5BuDmNYYQyIyjBtjx5k6zi
 MKnVCHJuNTYmB/qYY/PPwekctjE34d9XV2TSpYLCr33aC8FwUxnLJuaQsbjlNzu46wL/uUJu2BGLy
 0uwxNOQevGtT1bKwf/u3BcKPzR1vx6yNEjVS4rQdSPvWNAIEIsN4UM9ch0n8/DzX/xO4=;
Received: from [193.149.48.129] (helo=blue.greenie.muc.de)
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xd31F-000000005PG-0SK0 for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 10:10:58 +0000
Received: from blue.greenie.muc.de (localhost [127.0.0.1])
 by blue.greenie.muc.de (8.18.1/8.18.1) with ESMTP id 6BEAAoMB027555
 for <openvpn-devel@lists.sourceforge.net>; Mon, 14 Dec 2026 11:10:50 +0100
Received: (from gert@localhost)
 by blue.greenie.muc.de (8.18.2/8.18.1/Submit) id 6BEAAod2027554
 for openvpn-devel@lists.sourceforge.net; Mon, 14 Dec 2026 11:10:50 +0100
From: Gert Doering <gert@greenie.muc.de>
To: openvpn-devel@lists.sourceforge.net
Date: Mon, 14 Dec 2026 11:10:41 +0100
Message-ID: <20261214101050.27536-1-gert@greenie.muc.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <gerrit.1794064436000.Ie9b2723486214232aad33991b267dc0ff4d1c535@gerrit.openvpn.net>
References: <gerrit.1794064436000.Ie9b2723486214232aad33991b267dc0ff4d1c535@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 1.3 (+)
X-Headers-End: 1xd31F-000000005PG-0SK0
Subject: [Openvpn-devel] [PATCH v3] route: add route_exec() for the per-OS
 route commands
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Razvan Cojocaru <razvanc@mailbox.org>

The non-Windows add and delete paths that run the route command all
log it, run it with openvpn_execve_check() and turn the result into
RTA_SUCCESS or RTA_ERROR. Do that in one helper.

Change-Id: Ie9b2723486214232aad33991b267dc0ff4d1c535
Signed-off-by: Razvan Cojocaru <razvanc@mailbox.org>
Acked-by: Gert Doering <gert@greenie.muc.de>
Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2150
---

This change was reviewed on Gerrit and approved by at least one
developer. I request to merge it to master.

Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2150
This mail reflects revision 3 of this Change.

Acked-by according to Gerrit (reflected above):
Gert Doering <gert@greenie.muc.de>

        
diff --git a/src/openvpn/route.c b/src/openvpn/route.c
index 5f192fb..9836141 100644
--- a/src/openvpn/route.c
+++ b/src/openvpn/route.c
@@ -1449,6 +1449,16 @@
 }
 #endif
 
+#if !defined(ROUTE_NET_API) && !defined(TARGET_ANDROID) && !defined(_WIN32)
+/* Log and run a route command, returning RTA_SUCCESS or RTA_ERROR */
+static int
+route_exec(const struct argv *argv, const struct env_set *es, const char *error_message)
+{
+    argv_msg(D_ROUTE, argv);
+    return openvpn_execve_check(argv, es, 0, error_message) ? RTA_SUCCESS : RTA_ERROR;
+}
+#endif
+
 bool
 add_route(struct route_ipv4 *r, const struct tuntap *tt, unsigned int flags,
           const struct route_gateway_info *rgi, /* may be NULL */
@@ -1607,9 +1617,7 @@
         argv_printf_cat(&argv, "%d", r->metric);
     }
 
-    argv_msg(D_ROUTE, &argv);
-    bool ret = openvpn_execve_check(&argv, es, 0, "ERROR: Solaris route add command failed");
-    status = ret ? RTA_SUCCESS : RTA_ERROR;
+    status = route_exec(&argv, es, "ERROR: Solaris route add command failed");
 
 #elif defined(TARGET_DARWIN)
 
@@ -1634,9 +1642,7 @@
         argv_printf_cat(&argv, "-net %s %s %s", network, gateway, netmask);
     }
 
-    argv_msg(D_ROUTE, &argv);
-    bool ret = openvpn_execve_check(&argv, es, 0, "ERROR: OS X route add command failed");
-    status = ret ? RTA_SUCCESS : RTA_ERROR;
+    status = route_exec(&argv, es, "ERROR: OS X route add command failed");
 
 #elif defined(TARGET_OPENBSD) || defined(TARGET_NETBSD)
 
@@ -1653,18 +1659,14 @@
 
     /* FIXME -- add on-link support for OpenBSD/NetBSD */
 
-    argv_msg(D_ROUTE, &argv);
-    bool ret = openvpn_execve_check(&argv, es, 0, "ERROR: OpenBSD/NetBSD route add command failed");
-    status = ret ? RTA_SUCCESS : RTA_ERROR;
+    status = route_exec(&argv, es, "ERROR: OpenBSD/NetBSD route add command failed");
 
 #elif defined(TARGET_AIX)
 
     {
         int netbits = netmask_to_netbits2(r->netmask);
         argv_printf(&argv, "%s add -net %s/%d %s", ROUTE_PATH, network, netbits, gateway);
-        argv_msg(D_ROUTE, &argv);
-        bool ret = openvpn_execve_check(&argv, es, 0, "ERROR: AIX route add command failed");
-        status = ret ? RTA_SUCCESS : RTA_ERROR;
+        status = route_exec(&argv, es, "ERROR: AIX route add command failed");
     }
 
 #elif defined(TARGET_HAIKU)
@@ -1672,9 +1674,7 @@
     /* ex: route add /dev/net/ipro1000/0 0.0.0.0 gw 192.168.1.1 netmask 128.0.0.0 */
     argv_printf(&argv, "%s add %s inet %s gw %s netmask %s", ROUTE_PATH, rgi->iface, network,
                 gateway, netmask);
-    argv_msg(D_ROUTE, &argv);
-    bool ret = openvpn_execve_check(&argv, es, 0, "ERROR: Haiku inet route add command failed");
-    status = ret ? RTA_SUCCESS : RTA_ERROR;
+    status = route_exec(&argv, es, "ERROR: Haiku inet route add command failed");
 
 #else  /* if defined(ROUTE_NET_API) */
     msg(M_FATAL,
@@ -1864,9 +1864,7 @@
         argv_printf_cat(&argv, "0");
     }
 
-    argv_msg(D_ROUTE, &argv);
-    bool ret = openvpn_execve_check(&argv, es, 0, "ERROR: Solaris route add -inet6 command failed");
-    status = ret ? RTA_SUCCESS : RTA_ERROR;
+    status = route_exec(&argv, es, "ERROR: Solaris route add -inet6 command failed");
 
 #elif defined(TARGET_DARWIN)
 
@@ -1881,42 +1879,32 @@
         argv_printf_cat(&argv, "-iface %s", device);
     }
 
-    argv_msg(D_ROUTE, &argv);
-    bool ret = openvpn_execve_check(&argv, es, 0, "ERROR: MacOS X route add -inet6 command failed");
-    status = ret ? RTA_SUCCESS : RTA_ERROR;
+    status = route_exec(&argv, es, "ERROR: MacOS X route add -inet6 command failed");
 
 #elif defined(TARGET_OPENBSD)
 
     argv_printf(&argv, "%s add -inet6 %s -prefixlen %d %s", ROUTE_PATH, network, r6->netbits,
                 gateway);
 
-    argv_msg(D_ROUTE, &argv);
-    bool ret = openvpn_execve_check(&argv, es, 0, "ERROR: OpenBSD route add -inet6 command failed");
-    status = ret ? RTA_SUCCESS : RTA_ERROR;
+    status = route_exec(&argv, es, "ERROR: OpenBSD route add -inet6 command failed");
 
 #elif defined(TARGET_NETBSD)
 
     argv_printf(&argv, "%s add -inet6 %s/%d %s", ROUTE_PATH, network, r6->netbits, gateway);
 
-    argv_msg(D_ROUTE, &argv);
-    bool ret = openvpn_execve_check(&argv, es, 0, "ERROR: NetBSD route add -inet6 command failed");
-    status = ret ? RTA_SUCCESS : RTA_ERROR;
+    status = route_exec(&argv, es, "ERROR: NetBSD route add -inet6 command failed");
 
 #elif defined(TARGET_AIX)
 
     argv_printf(&argv, "%s add -inet6 %s/%d %s", ROUTE_PATH, network, r6->netbits, gateway);
-    argv_msg(D_ROUTE, &argv);
-    bool ret = openvpn_execve_check(&argv, es, 0, "ERROR: AIX route add command failed");
-    status = ret ? RTA_SUCCESS : RTA_ERROR;
+    status = route_exec(&argv, es, "ERROR: AIX route add command failed");
 
 #elif defined(TARGET_HAIKU)
 
     /* ex: route add /dev/net/ipro1000/0 inet6 :: gw beef::cafe prefixlen 64 */
     argv_printf(&argv, "%s add %s inet6 %s gw %s prefixlen %d", ROUTE_PATH, r6->iface, network,
                 gateway, r6->netbits);
-    argv_msg(D_ROUTE, &argv);
-    bool ret = openvpn_execve_check(&argv, es, 0, "ERROR: Haiku inet6 route add command failed");
-    status = ret ? RTA_SUCCESS : RTA_ERROR;
+    status = route_exec(&argv, es, "ERROR: Haiku inet6 route add command failed");
 
 #else  /* if defined(ROUTE_NET_API) */
     msg(M_FATAL,
@@ -2029,8 +2017,7 @@
 
     argv_printf(&argv, "%s delete %s -netmask %s %s", ROUTE_PATH, network, netmask, gateway);
 
-    argv_msg(D_ROUTE, &argv);
-    openvpn_execve_check(&argv, es, 0, "ERROR: Solaris route delete command failed");
+    route_exec(&argv, es, "ERROR: Solaris route delete command failed");
 
 #elif defined(TARGET_DARWIN)
 
@@ -2044,15 +2031,13 @@
         argv_printf(&argv, "%s delete -net %s %s %s", ROUTE_PATH, network, gateway, netmask);
     }
 
-    argv_msg(D_ROUTE, &argv);
-    openvpn_execve_check(&argv, es, 0, "ERROR: OS X route delete command failed");
+    route_exec(&argv, es, "ERROR: OS X route delete command failed");
 
 #elif defined(TARGET_OPENBSD) || defined(TARGET_NETBSD)
 
     argv_printf(&argv, "%s delete -net %s %s -netmask %s", ROUTE_PATH, network, gateway, netmask);
 
-    argv_msg(D_ROUTE, &argv);
-    openvpn_execve_check(&argv, es, 0, "ERROR: OpenBSD/NetBSD route delete command failed");
+    route_exec(&argv, es, "ERROR: OpenBSD/NetBSD route delete command failed");
 
 #elif defined(TARGET_ANDROID)
     /* Avoids the unused variables warnings that all other platforms use
@@ -2067,8 +2052,7 @@
     {
         int netbits = netmask_to_netbits2(r->netmask);
         argv_printf(&argv, "%s delete -net %s/%d %s", ROUTE_PATH, network, netbits, gateway);
-        argv_msg(D_ROUTE, &argv);
-        openvpn_execve_check(&argv, es, 0, "ERROR: AIX route delete command failed");
+        route_exec(&argv, es, "ERROR: AIX route delete command failed");
     }
 
 #elif defined(TARGET_HAIKU)
@@ -2076,8 +2060,7 @@
     /* ex: route delete /dev/net/ipro1000/0 inet 192.168.0.0 gw 192.168.1.1 netmask 255.255.0.0 */
     argv_printf(&argv, "%s delete %s inet %s gw %s netmask %s", ROUTE_PATH, rgi->iface, network,
                 gateway, netmask);
-    argv_msg(D_ROUTE, &argv);
-    openvpn_execve_check(&argv, es, 0, "ERROR: Haiku inet route delete command failed");
+    route_exec(&argv, es, "ERROR: Haiku inet route delete command failed");
 
 #else  /* if defined(ROUTE_NET_API) */
     msg(M_FATAL,
@@ -2182,8 +2165,7 @@
 
     argv_printf(&argv, "%s delete -inet6 %s/%d %s", ROUTE_PATH, network, r6->netbits, gateway);
 
-    argv_msg(D_ROUTE, &argv);
-    openvpn_execve_check(&argv, es, 0, "ERROR: Solaris route delete -inet6 command failed");
+    route_exec(&argv, es, "ERROR: Solaris route delete -inet6 command failed");
 
 #elif defined(TARGET_DARWIN)
 
@@ -2198,29 +2180,25 @@
         argv_printf_cat(&argv, "-iface %s", device);
     }
 
-    argv_msg(D_ROUTE, &argv);
-    openvpn_execve_check(&argv, es, 0, "ERROR: MacOS X route delete -inet6 command failed");
+    route_exec(&argv, es, "ERROR: MacOS X route delete -inet6 command failed");
 
 #elif defined(TARGET_OPENBSD)
 
     argv_printf(&argv, "%s delete -inet6 %s -prefixlen %d %s", ROUTE_PATH, network, r6->netbits,
                 gateway);
 
-    argv_msg(D_ROUTE, &argv);
-    openvpn_execve_check(&argv, es, 0, "ERROR: OpenBSD route delete -inet6 command failed");
+    route_exec(&argv, es, "ERROR: OpenBSD route delete -inet6 command failed");
 
 #elif defined(TARGET_NETBSD)
 
     argv_printf(&argv, "%s delete -inet6 %s/%d %s", ROUTE_PATH, network, r6->netbits, gateway);
 
-    argv_msg(D_ROUTE, &argv);
-    openvpn_execve_check(&argv, es, 0, "ERROR: NetBSD route delete -inet6 command failed");
+    route_exec(&argv, es, "ERROR: NetBSD route delete -inet6 command failed");
 
 #elif defined(TARGET_AIX)
 
     argv_printf(&argv, "%s delete -inet6 %s/%d %s", ROUTE_PATH, network, r6->netbits, gateway);
-    argv_msg(D_ROUTE, &argv);
-    openvpn_execve_check(&argv, es, 0, "ERROR: AIX route delete command failed");
+    route_exec(&argv, es, "ERROR: AIX route delete command failed");
 
 #elif defined(TARGET_ANDROID)
     msg(D_ROUTE_DEBUG, "Deleting routes on Android is not possible/not "
@@ -2234,8 +2212,7 @@
     /* ex: route delete /dev/net/ipro1000/0 inet6 :: gw beef::cafe prefixlen 64 */
     argv_printf(&argv, "%s delete %s inet6 %s gw %s prefixlen %d", ROUTE_PATH, r6->iface, network,
                 gateway, r6->netbits);
-    argv_msg(D_ROUTE, &argv);
-    openvpn_execve_check(&argv, es, 0, "ERROR: Haiku inet6 route delete command failed");
+    route_exec(&argv, es, "ERROR: Haiku inet6 route delete command failed");
 
 #else  /* if defined(ROUTE_NET_API) */
     msg(M_FATAL,


_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
