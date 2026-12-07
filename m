Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E3FD606A31C
	for <openvpn-devel@archiver.kernel.org>; Mon,  7 Dec 2026 21:28:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=fIs84lVE;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=hA7sbJk9;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=PawPZgkS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=N4xKX7smVIJBu9hppqxbcix+k88wJrXSpNcSfw/iH30=; b=fIs84lVEfttCji
	3wriq5kTEQYixR8y1EMMnlsAU3QUWfgHj4bDz+VrQ86Ve0bdKj/+8sM0RBQgonphorSvsrdPXprxO
	A4KMJ8eoY3p37JHSdLTNr9CtskG9P3uxKhPlV0YV3yaAPD4IvF2FK6/Aq/x+NDpsi/K/grM1Y+UVE
	Wug=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xagFo-000000007Ts-3APP;
	Mon, 07 Dec 2026 21:28:12 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@blue4.greenie.muc.de>)
 id 1xagFn-000000007Tk-3qJm for openvpn-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 21:28:11 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=5zhqRoWg35hgpKHyI3e6FXpcMBF/P6fH8kEoyAGO/1A=; b=hA7sbJk9rluHdJgKuWmoe30z4j
 hPx9YchdspCj1v4zbxICMygUWnlqrZw2dNSSLSF39H2Xa4m44kWuxYibeeDobx0kfcpEx4fP4NnK2
 6H7xmK4aa071hXStEyn24XuuaWGAJflxCTYDP7oSP6jqSuwwuYTReYN0UdjT+xzODgQI=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=5zhqRoWg35hgpKHyI3e6FXpcMBF/P6fH8kEoyAGO/1A=; b=PawPZgkSdSX2u0WERUdPTOCcVk
 ubuQvhXVGMgrdyk3hTW0zK15M/TY42UIA3WMKC0TIX2edmaxC8TgKU9Jy2hX659vraDK9IcBIsnvA
 WTzgJl3/QpnD6uWQ2fgIs0dSuV+MUwHXuQB3gsmngvIRhiktk/vFobA8tt8B34Iezj9Q=;
Received: from [193.149.48.129] (helo=blue.greenie.muc.de)
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xagFl-0000000062z-2StH for openvpn-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 21:28:11 +0000
Received: from blue.greenie.muc.de (localhost [127.0.0.1])
 by blue.greenie.muc.de (8.18.1/8.18.1) with ESMTP id 6B7LS07Q020871
 for <openvpn-devel@lists.sourceforge.net>; Mon, 7 Dec 2026 22:28:00 +0100
Received: (from gert@localhost)
 by blue.greenie.muc.de (8.18.2/8.18.1/Submit) id 6B7LS0rY020870
 for openvpn-devel@lists.sourceforge.net; Mon, 7 Dec 2026 22:28:00 +0100
From: Gert Doering <gert@greenie.muc.de>
To: openvpn-devel@lists.sourceforge.net
Date: Mon,  7 Dec 2026 22:27:55 +0100
Message-ID: <20261207212800.20858-1-gert@greenie.muc.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <gerrit.1796074236000.I494fb8f3c95d2654fc6237631e1b1258b20a0936@gerrit.openvpn.net>
References: <gerrit.1796074236000.I494fb8f3c95d2654fc6237631e1b1258b20a0936@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 1.3 (+)
X-Headers-End: 1xagFl-0000000062z-2StH
Subject: [Openvpn-devel] [PATCH v1] crypto.h: fix doxygen warnings for
 struct key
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

From: Heiko Hund <heiko@ist.eigentlich.net>

The note about the wire format was appended to the @ingroup line, so
doxygen took each of its words for a group name and warned about it.
Move the note into its own paragraph.

Change-Id: I494fb8f3c95d2654fc6237631e1b1258b20a0936
Signed-off-by: Heiko Hund <heiko@ist.eigentlich.net>
Acked-by: Razvan Cojocaru <razvanc@mailbox.org>
Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2384
---

This change was reviewed on Gerrit and approved by at least one
developer. I request to merge it to master.

Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2384
This mail reflects revision 1 of this Change.

Acked-by according to Gerrit (reflected above):
Razvan Cojocaru <razvanc@mailbox.org>

        
diff --git a/src/openvpn/crypto.h b/src/openvpn/crypto.h
index f0cacde..300e9b7 100644
--- a/src/openvpn/crypto.h
+++ b/src/openvpn/crypto.h
@@ -138,8 +138,10 @@
 
 /**
  * Container for unidirectional cipher and HMAC %key material.
- * @ingroup control_processor. This is used as a wire format/file format
- * key, so it cannot be changed to add fields or change the length of fields
+ * @ingroup control_processor
+ *
+ * This is used as a wire format/file format key, so it cannot be changed
+ * to add fields or change the length of fields.
  */
 struct key
 {


_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
