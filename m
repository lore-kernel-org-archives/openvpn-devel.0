Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F378606A692
	for <openvpn-devel@archiver.kernel.org>; Sun, 20 Dec 2026 10:00:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Nzs1RcKL;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=fcrKAp52;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=UpVd16/q
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=hHFXPiZBsLlWBKarwcB20X4k2py1TB8UeElXkg5Dwyk=; b=Nzs1RcKL5HGonS
	1zqZxPCBVdo1vb7LmxdHWA6z5wDCWAQduqoaFX9uvyIqNH1jEpi+O3lFqsrqruM4n/7tdSe4DHv6o
	mkrWzUc/svJ+p5uyL5UyKB0764gE60bq4Yvg4onaXmRx4FxmGflO5PDaVnpqE4HGKfL2Ax7UsmLkD
	LdY=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xfDio-000000005br-0CC1;
	Sun, 20 Dec 2026 10:00:54 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@blue4.greenie.muc.de>)
 id 1xfDid-000000005b3-0BWi for openvpn-devel@lists.sourceforge.net;
 Sun, 20 Dec 2026 10:00:43 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=1BaEW2QK0rKkh4eB6iiRJUOldarrj0q1kyk+PUxLoRo=; b=fcrKAp524bXeYQqIOazyr6Dteu
 oC5TC/BuWw51aEMUcngQcePXvKCVSY7Hbjg+h/oJLicA96h2l9tAtmAMiLrEJ9vs303LpXyf7AOdz
 8LXqJCl8X6iBlEr8un5Si2AWqpM49mnp5Pm9A2wuNydGUB0m2ecSSn+SgLG5HKJCEC5A=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=1BaEW2QK0rKkh4eB6iiRJUOldarrj0q1kyk+PUxLoRo=; b=UpVd16/qWJBbWuYuraDZDp6C3w
 85JEz2Rc7PtS/kMWseBvWq8nLt89f5LQIP/Zd3/KtVm8W1eYdQBuerNxt7ViKx2o5S9ixCCwS9OVC
 UIv9BymVyExuu3w9yfx1fdOSeTgRHvt0jNWO41hlW6PZlFXDMrRYRBoWzEqpliftd1yY=;
Received: from [193.149.48.129] (helo=blue.greenie.muc.de)
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xfDia-0000000011A-3eQp for openvpn-devel@lists.sourceforge.net;
 Sun, 20 Dec 2026 10:00:42 +0000
Received: from blue.greenie.muc.de (localhost [127.0.0.1])
 by blue.greenie.muc.de (8.18.1/8.18.1) with ESMTP id 6BKA0Ywl008947
 for <openvpn-devel@lists.sourceforge.net>; Sun, 20 Dec 2026 11:00:34 +0100
Received: (from gert@localhost)
 by blue.greenie.muc.de (8.18.2/8.18.1/Submit) id 6BKA0Yn8008946
 for openvpn-devel@lists.sourceforge.net; Sun, 20 Dec 2026 11:00:34 +0100
From: Gert Doering <gert@greenie.muc.de>
To: openvpn-devel@lists.sourceforge.net
Date: Sun, 20 Dec 2026 11:00:24 +0100
Message-ID: <20261220100033.8914-1-gert@greenie.muc.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <gerrit.1797643603000.I9ba8d31172c51d34b16589619a6b91668fa2346c@gerrit.openvpn.net>
References: <gerrit.1797643603000.I9ba8d31172c51d34b16589619a6b91668fa2346c@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 1.3 (+)
X-Headers-End: 1xfDia-0000000011A-3eQp
Subject: [Openvpn-devel] [PATCH v1] ssl_openssl: Have OpenSSL clear the
 received control channel plaintext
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

From: Hansaem Wi <hansaemw@gmail.com>

The control channel carries usernames and passwords, auth tokens and the
key method 2 key material. OpenSSL keeps received plaintext in its record
buffers until it is overwritten and frees those buffers without clearing
them; with SSL_MODE_RELEASE_BUFFERS that happens whenever a connection
goes idle. On a server, the password of every client that authenticates
is left in freed memory this way, and the key method 2 material that
key_state_free() now wipes is still present in OpenSSL's copy.

Set SSL_OP_CLEANSE_PLAINTEXT (OpenSSL 3.0 and later), which makes OpenSSL
clear the plaintext after passing it to the application and when the
connection is freed. LibreSSL and older OpenSSL versions do not have the
option and are not affected.

Found by scanning freed heap blocks for a known password while a client
authenticated against a server (--auth-user-pass, --auth-user-pass-verify
via-env, OpenSSL 3.5.9): in each run the server freed three OpenSSL record
buffers holding the password, plus 10 to 12 blocks that later reused that
memory. With this change, none.

Assisted-by: Claude Code:claude-opus-5-5
Change-Id: I9ba8d31172c51d34b16589619a6b91668fa2346c
Signed-off-by: Hansaem Wi <hansaemw@gmail.com>
Acked-by: Razvan Cojocaru <razvanc@mailbox.org>
Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2447
---

This change was reviewed on Gerrit and approved by at least one
developer. I request to merge it to master.

Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2447
This mail reflects revision 1 of this Change.

Acked-by according to Gerrit (reflected above):
Razvan Cojocaru <razvanc@mailbox.org>

        
diff --git a/src/openvpn/ssl_openssl.c b/src/openvpn/ssl_openssl.c
index 88644c4..41ec9c3 100644
--- a/src/openvpn/ssl_openssl.c
+++ b/src/openvpn/ssl_openssl.c
@@ -273,6 +273,13 @@
 #ifdef SSL_OP_NO_RENEGOTIATION
     sslopt |= SSL_OP_NO_RENEGOTIATION;
 #endif
+    /* The control channel carries usernames, passwords, auth tokens and the
+     * key method 2 key material. Have OpenSSL clear its copy of the received
+     * plaintext after passing it on, and when the SSL object is freed, instead
+     * of leaving it in its record buffers. */
+#ifdef SSL_OP_CLEANSE_PLAINTEXT
+    sslopt |= SSL_OP_CLEANSE_PLAINTEXT;
+#endif
 
 #if defined(LIBRESSL_VERSION_NUMBER) && (defined(__GNUC__) || defined(__clang__))
 #pragma GCC diagnostic push


_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
