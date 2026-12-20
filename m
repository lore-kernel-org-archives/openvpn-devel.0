Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A24CE60A2629
	for <openvpn-devel@archiver.kernel.org>; Sun, 20 Dec 2026 10:01:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=aMba7gpE;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=ZmjN3SnV;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Mp7y34J8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=4rlk6CJ7zhQyLK+Q/RV+5RQCDtnO5b1qlgwZjchIQpY=; b=aMba7gpELyYNfp
	Wbp6uzM2xQ1+qxPLOnCglxq5WiFIpPojvEOsOTfuCtZ55fMIIqHg2BwDtXPYQdhk/fFSQe6rmPQTH
	Uk8HXTs6GKSxNf6PyVIAt60ROHTC87hQFFaLR1+R9Nvg7c4NZGPlHcTZmZ0cvh8mHG7BX7F0d6Z42
	jKw=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xfDj3-000000003bp-1TmW;
	Sun, 20 Dec 2026 10:01:09 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@blue4.greenie.muc.de>)
 id 1xfDj1-000000003bh-44Cw for openvpn-devel@lists.sourceforge.net;
 Sun, 20 Dec 2026 10:01:07 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=katsWI+3IMKkCRoh5ZO1CoV3/08TPmELryJvrT7elEM=; b=ZmjN3SnVR9TbstttzpJMhfimyI
 TyCVjdMUg6Bi9uIPjgNu9siDmUznCFPYNjZbrdBSxgBOmL38Djiv6Z4kQEqXJkQpfi9UhH2gcrRiU
 TykpiUTNB9HjYZaAN2i5hlTbPJKkhlS+StQ2vx3N3i8AOv+ZdWgHzport7AeGkCPuQ+U=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=katsWI+3IMKkCRoh5ZO1CoV3/08TPmELryJvrT7elEM=; b=Mp7y34J8Mcg4H61oKXfR/kVvDA
 pW1vkEKd4ojeCk+0CnxGbhz4R0J8rRf2pEELlVKCD/MZu9c5Dxlz87M31uRaHn/EXZf4rbTz648Ks
 pPWXLD7drgwOSyOIQNdwIX6vFfL5vuL5ceUDnHTG7V5i+G+5wmskcKXt34RiZyOCZ9Xw=;
Received: from [193.149.48.129] (helo=blue.greenie.muc.de)
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xfDix-0000000011Q-1JfT for openvpn-devel@lists.sourceforge.net;
 Sun, 20 Dec 2026 10:01:04 +0000
Received: from blue.greenie.muc.de (localhost [127.0.0.1])
 by blue.greenie.muc.de (8.18.1/8.18.1) with ESMTP id 6BKA0uOA009004
 for <openvpn-devel@lists.sourceforge.net>; Sun, 20 Dec 2026 11:00:56 +0100
Received: (from gert@localhost)
 by blue.greenie.muc.de (8.18.2/8.18.1/Submit) id 6BKA0uWB009003
 for openvpn-devel@lists.sourceforge.net; Sun, 20 Dec 2026 11:00:56 +0100
From: Gert Doering <gert@greenie.muc.de>
To: openvpn-devel@lists.sourceforge.net
Date: Sun, 20 Dec 2026 11:00:49 +0100
Message-ID: <20261220100056.8970-1-gert@greenie.muc.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <gerrit.1797643618000.I9a85b3b9f9ec03e5684d02aec634acc13b8ee745@gerrit.openvpn.net>
References: <gerrit.1797643618000.I9a85b3b9f9ec03e5684d02aec634acc13b8ee745@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 1.3 (+)
X-Headers-End: 1xfDix-0000000011Q-1JfT
Subject: [Openvpn-devel] [PATCH v1] manage: Clear management command
 arguments after use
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

GUIs pass the user's password and the private key passphrase to OpenVPN
with the "password" management command. man_process_command() splits the
command line with parse_line(), which copies every argument into a gc
arena, and gc_free() releases those copies without clearing them. The
command line buffer itself is cleared in command_line_next(), as is the
decoded password-base64 value, but the parsed copy of the password stays
in freed memory. man_read() also leaves the last bytes it received in a
256-byte buffer on the stack.

Clear the parsed arguments before gc_free(), and the receive buffer
before man_read() returns.

Found by scanning freed heap blocks for a known password while a client
got its username and password over the management interface
(--management-query-passwords): one block freed in man_process_command()
held the password. With this change, none.

Assisted-by: Claude Code:claude-opus-5-5
Change-Id: I9a85b3b9f9ec03e5684d02aec634acc13b8ee745
Signed-off-by: Hansaem Wi <hansaemw@gmail.com>
Acked-by: Razvan Cojocaru <razvanc@mailbox.org>
Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2450
---

This change was reviewed on Gerrit and approved by at least one
developer. I request to merge it to master.

Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2450
This mail reflects revision 1 of this Change.

Acked-by according to Gerrit (reflected above):
Razvan Cojocaru <razvanc@mailbox.org>

        
diff --git a/src/openvpn/manage.c b/src/openvpn/manage.c
index 8c30a13..36c2172 100644
--- a/src/openvpn/manage.c
+++ b/src/openvpn/manage.c
@@ -2352,6 +2352,13 @@
         {
             man_dispatch_command(man, so, (const char **)parms);
         }
+
+        /* Commands such as "password" carry secrets; clear the copies
+         * parse_line() made before gc_free() releases them. */
+        for (int i = 0; i < MAX_PARMS && parms[i]; ++i)
+        {
+            secure_memzero(parms[i], strlen(parms[i]));
+        }
     }
 
     CLEAR(parms);
@@ -2606,6 +2613,8 @@
             man_reset_client_socket(man, false);
         }
     }
+    /* buf may hold a password command */
+    secure_memzero(buf, sizeof(buf));
     return len;
 }
 


_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
