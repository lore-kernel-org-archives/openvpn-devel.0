Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AAFC606A681
	for <openvpn-devel@archiver.kernel.org>; Fri, 11 Dec 2026 08:58:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=g10rNPXN;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=XUXZmVKW;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Pxi0M53d
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=sslJKxspdzewDNg/9zY82fdTgsREG8eTLBEbiWI6sCs=; b=g10rNPXNhwwgdh
	e9IaLmm884/YJl05yPn8PTuCZWXVwFxtRzsvrnbAz0aNfQ4zdtsNs3i3ZVdW5O+2zqQlk7cByjbuC
	pdvV12b9KXkq9vy5JFL6CnbgRyw2SHTScvIXM4b32KvN1v5Rh0yQhKxuNPSLE39l648+47rug9UnW
	sQE=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xbwSi-000000006q7-3qP4;
	Fri, 11 Dec 2026 08:58:44 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@blue4.greenie.muc.de>)
 id 1xbwSh-000000006q0-2gw5 for openvpn-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 08:58:43 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=lv/QdmDl+n61bcviSAH2BcienXWJA4XbVXmpTgGfoSc=; b=XUXZmVKWLt4XJo1KHuCf/ns+T5
 KphSLwVhdL4cGMXceCdXFfJ3xNtQzJtvPjxWC8dArSiTPwkGqw5JXrnSYGBRgmlW0jamxHEp8OeE1
 X9xlHzdxwrWWZPk8DV+zBVjFwT+GET48xBdhvQ3S71YHw06d4rfYcQ4CRIRuatMgSaEw=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=lv/QdmDl+n61bcviSAH2BcienXWJA4XbVXmpTgGfoSc=; b=Pxi0M53ddUkgXcIjzmX13KMdI1
 TZpPNQF82/hznVuHr+d3jtoMJij5JR0FGnywbRJjIjSpJ1nXBEXKB0lV8jKfiIYdC9CBWjQBUQNNN
 8Pc8FwQTvXCuucJHMEDEiIrRWalJaPNUt6/4+j9X5oC9FfLjuXHuJbX18/ekr06acVbo=;
Received: from [193.149.48.129] (helo=blue.greenie.muc.de)
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xbwSg-000000008IZ-11iN for openvpn-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 08:58:43 +0000
Received: from blue.greenie.muc.de (localhost [127.0.0.1])
 by blue.greenie.muc.de (8.18.1/8.18.1) with ESMTP id 6BB8wZwG013591
 for <openvpn-devel@lists.sourceforge.net>; Fri, 11 Dec 2026 09:58:35 +0100
Received: (from gert@localhost)
 by blue.greenie.muc.de (8.18.2/8.18.1/Submit) id 6BB8wZ9E013590
 for openvpn-devel@lists.sourceforge.net; Fri, 11 Dec 2026 09:58:35 +0100
From: Gert Doering <gert@greenie.muc.de>
To: openvpn-devel@lists.sourceforge.net
Date: Fri, 11 Dec 2026 09:58:29 +0100
Message-ID: <20261211085834.13580-1-gert@greenie.muc.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <gerrit.1796940890000.I915468068e24d0c8cba96926ac2257815f68d5a9@gerrit.openvpn.net>
References: <gerrit.1796940890000.I915468068e24d0c8cba96926ac2257815f68d5a9@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 1.3 (+)
X-Headers-End: 1xbwSg-000000008IZ-11iN
Subject: [Openvpn-devel] [PATCH v1] tun_afunix: Use size_t for read/write to
 avoid warnings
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Frank Lichtenheld <frank@lichtenheld.com>

This removes warnings from tun_afunix.c but adds one
to forward.c in the read case. But payload_size is the
final boss of the conversion fixes...

Change-Id: I915468068e24d0c8cba96926ac2257815f68d5a9
Signed-off-by: Frank Lichtenheld <frank@lichtenheld.com>
Acked-by: Razvan Cojocaru <razvanc@mailbox.org>
Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2417
---

This change was reviewed on Gerrit and approved by at least one
developer. I request to merge it to master.

Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2417
This mail reflects revision 1 of this Change.

Acked-by according to Gerrit (reflected above):
Razvan Cojocaru <razvanc@mailbox.org>

        
diff --git a/src/openvpn/forward.c b/src/openvpn/forward.c
index 12ba552..fb2402b 100644
--- a/src/openvpn/forward.c
+++ b/src/openvpn/forward.c
@@ -1931,7 +1931,7 @@
 #else
         if (c->c1.tuntap->backend_driver == DRIVER_AFUNIX)
         {
-            size = write_tun_afunix(c->c1.tuntap, BPTR(&c->c2.to_tun), BLEN(&c->c2.to_tun));
+            size = write_tun_afunix(c->c1.tuntap, BPTR(&c->c2.to_tun), BLENZ(&c->c2.to_tun));
         }
         else
         {
diff --git a/src/openvpn/tun_afunix.c b/src/openvpn/tun_afunix.c
index 155bf8d..d6ec66a 100644
--- a/src/openvpn/tun_afunix.c
+++ b/src/openvpn/tun_afunix.c
@@ -48,11 +48,6 @@
 #include <stdlib.h>
 
 
-#if defined(__GNUC__) || defined(__clang__)
-#pragma GCC diagnostic push
-#pragma GCC diagnostic ignored "-Wsign-conversion"
-#endif
-
 static void
 tun_afunix_exec_child(const char *dev_node, struct tuntap *tt, const struct env_set *env)
 {
@@ -69,7 +64,7 @@
 
     /* exit when executing fails to easier spot errors here and treat this
      * command like an external script */
-    int flags = S_NOWAITPID | S_SCRIPT | S_FATAL;
+    unsigned int flags = S_NOWAITPID | S_SCRIPT | S_FATAL;
     tt->afunix.childprocess = openvpn_execve_check(&argv, env, flags, msgprefix);
     if (!openvpn_waitpid_check(tt->afunix.childprocess, msgprefix, M_WARN))
     {
@@ -151,7 +146,7 @@
 }
 
 ssize_t
-write_tun_afunix(struct tuntap *tt, const uint8_t *buf, int len)
+write_tun_afunix(struct tuntap *tt, const uint8_t *buf, size_t len)
 {
     const char *msg = "ERROR: failure during write to AF_UNIX socket: ";
     if (!openvpn_waitpid_check(tt->afunix.childprocess, msg, M_WARN))
@@ -164,7 +159,7 @@
 }
 
 ssize_t
-read_tun_afunix(struct tuntap *tt, uint8_t *buf, int len)
+read_tun_afunix(struct tuntap *tt, uint8_t *buf, size_t len)
 {
     const char *msg = "ERROR: failure during read from AF_UNIX socket: ";
     if (!openvpn_waitpid_check(tt->afunix.childprocess, msg, M_WARN))
@@ -177,10 +172,6 @@
     return read(tt->fd, buf, len);
 }
 
-#if defined(__GNUC__) || defined(__clang__)
-#pragma GCC diagnostic pop
-#endif
-
 #else  /* ifndef WIN32 */
 
 // cppcheck-suppress-begin constParameterPointer ; stubs
@@ -199,14 +190,14 @@
 }
 
 ssize_t
-write_tun_afunix(struct tuntap *tt, const uint8_t *buf, int len)
+write_tun_afunix(struct tuntap *tt, const uint8_t *buf, size_t len)
 {
     /* should never be called as open_tun_afunix always fails */
     ASSERT(0);
 }
 
 ssize_t
-read_tun_afunix(struct tuntap *tt, uint8_t *buf, int len)
+read_tun_afunix(struct tuntap *tt, uint8_t *buf, size_t len)
 {
     /* should never be called as open_tun_afunix always fails */
     ASSERT(0);
diff --git a/src/openvpn/tun_afunix.h b/src/openvpn/tun_afunix.h
index 5307e31..ab1ab66 100644
--- a/src/openvpn/tun_afunix.h
+++ b/src/openvpn/tun_afunix.h
@@ -43,12 +43,12 @@
 /**
  * Writes a packet to a AF_UNIX based tun device.
  */
-ssize_t write_tun_afunix(struct tuntap *tt, const uint8_t *buf, int len);
+ssize_t write_tun_afunix(struct tuntap *tt, const uint8_t *buf, size_t len);
 
 /**
  * Reads a packet from a AF_UNIX based tun device.
  */
-ssize_t read_tun_afunix(struct tuntap *tt, uint8_t *buf, int len);
+ssize_t read_tun_afunix(struct tuntap *tt, uint8_t *buf, size_t len);
 
 #endif /* AFUNIX_TUN_H */
 


_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
