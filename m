Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52B5F606A31D
	for <openvpn-devel@archiver.kernel.org>; Wed, 16 Dec 2026 21:11:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=guiFR5M6;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=h3A8a26h;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=C0seg8SE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/t1uRB/bIcNN8OAQnCGeCKQaxt3/mYQKhTNrvH+Xuc4=; b=guiFR5M6uzWxEH
	NWaR7QwKvg7pv9EBgSkOSrPMESgryq2xquUGwY9gGV72ibkapWqbjQ2kZql72sPtkp025UGq1BpZ+
	IfM/jxOjegzRTLeuSe1gWU5NI8j8R3X1LN7x1SnEbIdVjpzSJOnYQRTRY7Yz9ohqGCHQJiav7OtNB
	zAY=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xdwHO-000000002Df-2eYF;
	Wed, 16 Dec 2026 21:11:18 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@blue4.greenie.muc.de>)
 id 1xdwHN-000000002DZ-30A7 for openvpn-devel@lists.sourceforge.net;
 Wed, 16 Dec 2026 21:11:17 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=dumZce7nZhBsEOsBY0s6Xof7uQwNCVSQ6bL/YbBir8U=; b=h3A8a26hE7tLubNJAGwCexfkNr
 VCbGqa2H1EApik+n5TNK+UuET3kGJQZ383ieqRVawyKlpGJIiZpNEg/TIU9fr157GGuhmy2+GxN6m
 mu2P6YManDgvymb5DWxzS28zZUGNVxckuVq7+wxo4ruklGnd2Xs/rUNG6Oe5abhkcZZs=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=dumZce7nZhBsEOsBY0s6Xof7uQwNCVSQ6bL/YbBir8U=; b=C0seg8SE99/ui1EHo8mBauWL8q
 LW41V6V0hTBceNzPWbW5OJOCZaN/eHdFiWNLtirk2Z6Qs4sX/JFF8BDcyaLk1WKuXBrPBKIhtSUTA
 ngHnAs0TJgu0O4KVK8wOp73jSCd5lY53k4vHciwdINjjUfT2yQb6/NW2VACno+dGgKs4=;
Received: from [193.149.48.129] (helo=blue.greenie.muc.de)
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xdwHL-000000002so-2rCQ for openvpn-devel@lists.sourceforge.net;
 Wed, 16 Dec 2026 21:11:17 +0000
Received: from blue.greenie.muc.de (localhost [127.0.0.1])
 by blue.greenie.muc.de (8.18.1/8.18.1) with ESMTP id 6BGLB8Nx000629
 for <openvpn-devel@lists.sourceforge.net>; Wed, 16 Dec 2026 22:11:08 +0100
Received: (from gert@localhost)
 by blue.greenie.muc.de (8.18.2/8.18.1/Submit) id 6BGLB8ZK000628
 for openvpn-devel@lists.sourceforge.net; Wed, 16 Dec 2026 22:11:08 +0100
From: Gert Doering <gert@greenie.muc.de>
To: openvpn-devel@lists.sourceforge.net
Date: Wed, 16 Dec 2026 22:11:02 +0100
Message-ID: <20261216211107.610-1-gert@greenie.muc.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <gerrit.1797454241000.Iacc6096b5765ecbbd2216f4639ad636b9923198d@gerrit.openvpn.net>
References: <gerrit.1797454241000.Iacc6096b5765ecbbd2216f4639ad636b9923198d@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 1.3 (+)
X-Headers-End: 1xdwHL-000000002so-2rCQ
Subject: [Openvpn-devel] [PATCH v1] dns: Avoid sign conversion warning in
 dns_server_addr_parse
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
X-Spam-Status: No, score=-18.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Frank Lichtenheld <frank@lichtenheld.com>

We need to cast this at some point before memcpy.

Use last_colon instead of first_colon since the rest
of the code above it does. We can only reach this code
if they are identical so it doesn't change the behavior.

Change-Id: Iacc6096b5765ecbbd2216f4639ad636b9923198d
Signed-off-by: Frank Lichtenheld <frank@lichtenheld.com>
Acked-by: Razvan Cojocaru <razvanc@mailbox.org>
Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2444
---

This change was reviewed on Gerrit and approved by at least one
developer. I request to merge it to master.

Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2444
This mail reflects revision 1 of this Change.

Acked-by according to Gerrit (reflected above):
Razvan Cojocaru <razvanc@mailbox.org>

        
diff --git a/src/openvpn/dns.c b/src/openvpn/dns.c
index 8c6fd97..1467aae 100644
--- a/src/openvpn/dns.c
+++ b/src/openvpn/dns.c
@@ -58,11 +58,6 @@
     return true;
 }
 
-#if defined(__GNUC__) || defined(__clang__)
-#pragma GCC diagnostic push
-#pragma GCC diagnostic ignored "-Wsign-conversion"
-#endif
-
 bool
 dns_server_addr_parse(struct dns_server *server, const char *addr)
 {
@@ -88,7 +83,7 @@
             {
                 return false;
             }
-            copylen = first_colon - addr;
+            copylen = (size_t)(last_colon - addr);
         }
         af = AF_INET;
     }
@@ -103,7 +98,7 @@
             {
                 return false;
             }
-            copylen = bracket - addr;
+            copylen = (size_t)(bracket - addr);
         }
         af = AF_INET6;
     }
@@ -149,10 +144,6 @@
     return true;
 }
 
-#if defined(__GNUC__) || defined(__clang__)
-#pragma GCC diagnostic pop
-#endif
-
 bool
 dns_domain_list_append(struct dns_domain **entry, char **domains, struct gc_arena *gc)
 {


_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
