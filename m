Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D364606A31A
	for <openvpn-devel@archiver.kernel.org>; Thu, 24 Dec 2026 12:49:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=ghuQjciO;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=aTKl0KYj;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=CzTqQcrs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=PZsNX10BkereQECIGuU1R4WrSHFcCahkT9zf9W2w+6k=; b=ghuQjciOsf2ivb
	bhX6jcyaWfBbBakx062qt3vWbyqItcVWsIp0y8NVk6zOdrS/0Z5wBiRzRbJyxbb4jE6d9rT91VuWi
	5sWvVQu5/G9+dRRmFzC+roaHovv4bzPxAjF2goWr1AUD2qUJ5hT44x+eVhU3Z7WCWzcZFUmM42kGT
	QPg=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xgiG2-000000006Ix-0rAV;
	Thu, 24 Dec 2026 12:49:22 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@blue4.greenie.muc.de>)
 id 1xgiG0-000000006Ij-2aPk for openvpn-devel@lists.sourceforge.net;
 Thu, 24 Dec 2026 12:49:20 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=wJ+vh5tQvJabuObP7sY8dv7hVmRrw8InGLuAtAPliuo=; b=aTKl0KYjN6zPrYl4tbhNRuXbxl
 YoXNxYp69B56uTMhJASMo/6SJKv36kJ8j7vU1w0EDZXxz0hcgd9jIvrAFmVs/Ejf9PRnXWF7k9g8S
 l+HMtZUywct25KLz5pS1rOOjHrML5x63XeGC2lVFEgneNmhaNChWVc8aWMn4VtEbZAR0=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=wJ+vh5tQvJabuObP7sY8dv7hVmRrw8InGLuAtAPliuo=; b=CzTqQcrsLatWHSIayWn44FdcP8
 2LP1gGHe77PxvloRwANt0O2ZAi/sabGfKa+3jn1PpkU59D4kJ4SkdS3JItCpqj85XGp3KeIWqR3UG
 IJyk95bkXaSF09N0VdyCIkAoTaEhDTmH7/8P3mOn8u8o3ZKLxiGjtl+RMGEzv8q/U6xU=;
Received: from [193.149.48.129] (helo=blue.greenie.muc.de)
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xgiFx-000000004UT-25cZ for openvpn-devel@lists.sourceforge.net;
 Thu, 24 Dec 2026 12:49:20 +0000
Received: from blue.greenie.muc.de (localhost [127.0.0.1])
 by blue.greenie.muc.de (8.18.1/8.18.1) with ESMTP id 6BOCnANi026554
 for <openvpn-devel@lists.sourceforge.net>; Thu, 24 Dec 2026 13:49:10 +0100
Received: (from gert@localhost)
 by blue.greenie.muc.de (8.18.2/8.18.1/Submit) id 6BOCnA4Q026553
 for openvpn-devel@lists.sourceforge.net; Thu, 24 Dec 2026 13:49:10 +0100
From: Gert Doering <gert@greenie.muc.de>
To: openvpn-devel@lists.sourceforge.net
Date: Thu, 24 Dec 2026 13:49:05 +0100
Message-ID: <20261224124910.26523-1-gert@greenie.muc.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <gerrit.1794832614000.Ic3e13e414b3c64cdafb57dcfe9d396159f8f5f44@gerrit.openvpn.net>
References: <gerrit.1794832614000.Ic3e13e414b3c64cdafb57dcfe9d396159f8f5f44@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 1.3 (+)
X-Headers-End: 1xgiFx-000000004UT-25cZ
Subject: [Openvpn-devel] [PATCH v3] socks: convert service port to host byte
 order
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
X-Spam-Status: No, score=-18.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Razvan Cojocaru <razvanc@mailbox.org>

getservbyname() returns s_port in network byte order, but the caller
splits the port as a host-order value. On little-endian hosts a remote
port given as a service name (e.g. "https") was sent byte-swapped in the
SOCKS5 CONNECT request.

To test, connect with "--remote foobar https --socks-proxy <host> <port>"
and check the port the SOCKS proxy is asked to connect to: 443 with the
fix, 47873 (0xbb01) without it.

Also reported in Github: OpenVPN/openvpn#1211

Change-Id: Ic3e13e414b3c64cdafb57dcfe9d396159f8f5f44
Signed-off-by: Razvan Cojocaru <razvanc@mailbox.org>
Acked-by: Gert Doering <gert@greenie.muc.de>
Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2192
---

This change was reviewed on Gerrit and approved by at least one
developer. I request to merge it to master.

Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2192
This mail reflects revision 3 of this Change.

Acked-by according to Gerrit (reflected above):
Gert Doering <gert@greenie.muc.de>

        
diff --git a/src/openvpn/socks.c b/src/openvpn/socks.c
index 51e3a1e..5cd6d8b 100644
--- a/src/openvpn/socks.c
+++ b/src/openvpn/socks.c
@@ -332,7 +332,7 @@
     const struct servent *service = getservbyname(servname, NULL);
     if (service)
     {
-        return service->s_port;
+        return ntohs((uint16_t)service->s_port);
     }
 
     return 0;


_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
