Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BCF2606A31D
	for <openvpn-devel@archiver.kernel.org>; Mon, 14 Dec 2026 10:09:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=hdk+WW9m;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=GymykKd9;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=GAeQmF/X
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Qa//hR/5YmYfYRNDOmnaxxQa6EKP1kINWrYQAKnz6jA=; b=hdk+WW9mStONZ6
	nIK2y7C822ygu5ErUHLTJnbkcpbLc2rvrba2KaEJDGs4TM2aOHbkIFqNgLZTkDeJXVFkslZnz5WiY
	zZJE2j6+zzkftfGfaJJ0KYdLvFeCrRGBtXpGOEbEOfA5hxJkWaMedT9f9XBSChDX9VD6bJ+fQHE5j
	pzg=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xd2zx-000000002Hx-0jSe;
	Mon, 14 Dec 2026 10:09:37 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@blue4.greenie.muc.de>)
 id 1xd2zw-000000002Hk-00cV for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 10:09:36 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Vs4Qzkp2eysJe39QhLcnnETSC5Bw9EL8uOn9lI0DMtg=; b=GymykKd9Yi0ssaTF/btDamGGR7
 uuXCX9RxMoHSYEjZXIVzejCfp/YPSELoGk5m6jzLgNJrFGFp3Z3GaWhB5l0dZTFpRhLsf2eBYmwJS
 kHSU/VUzEMnU1KkwahKV8EMp/AuyRitJOsJmuqbJKUqoWe86p0himOu5HTswZOrdCCeg=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Vs4Qzkp2eysJe39QhLcnnETSC5Bw9EL8uOn9lI0DMtg=; b=GAeQmF/XRMmlRr7jS4o/IRcB4B
 9lzbNpfQ5oYTFSO/Czroex14b24vGe6ZsK97Ub6GOaDf1s0ZKOsjpNbjJJYcavj/ddcvmIe67s+5+
 hWlAczW7OCsBJkiohvwO0tqNeOwEzIuTlclJe3pcKwr3eqaDpYp9tEquCnoCMMhEldMs=;
Received: from [193.149.48.129] (helo=blue.greenie.muc.de)
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xd2zu-000000005Ia-1JuL for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 10:09:35 +0000
Received: from blue.greenie.muc.de (localhost [127.0.0.1])
 by blue.greenie.muc.de (8.18.1/8.18.1) with ESMTP id 6BEA9R7h027386
 for <openvpn-devel@lists.sourceforge.net>; Mon, 14 Dec 2026 11:09:27 +0100
Received: (from gert@localhost)
 by blue.greenie.muc.de (8.18.2/8.18.1/Submit) id 6BEA9Rhf027385
 for openvpn-devel@lists.sourceforge.net; Mon, 14 Dec 2026 11:09:27 +0100
From: Gert Doering <gert@greenie.muc.de>
To: openvpn-devel@lists.sourceforge.net
Date: Mon, 14 Dec 2026 11:09:20 +0100
Message-ID: <20261214100927.27372-1-gert@greenie.muc.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <gerrit.1796646740000.If07a7b12da44aadd377cf134579098bd5933e7d9@gerrit.openvpn.net>
References: <gerrit.1796646740000.If07a7b12da44aadd377cf134579098bd5933e7d9@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 1.3 (+)
X-Headers-End: 1xd2zu-000000005Ia-1JuL
Subject: [Openvpn-devel] [PATCH v1] status: don't stop writing after a line
 that is too long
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

status_printf() sets so->errors when a line does not fit in 512 bytes,
and then skips every later line. The --status file's status_output
lives until restart, so on a PKCS#11 build a client with a long username
leaves the file empty from then on. For management status, the rest of
the output, including END, is lost.

Skip only the long line, and warn the first time. A new truncated flag
makes status_close() still report it. Write errors stay sticky, so a
short write is never followed by more output.

Broken since 6cd276ba ("status_printf function will now set error flag
on output truncation or failure of write() to write the expected number
of bytes.").

Change-Id: If07a7b12da44aadd377cf134579098bd5933e7d9
Signed-off-by: Razvan Cojocaru <razvanc@mailbox.org>
Acked-by: Gert Doering <gert@greenie.muc.de>
Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2413
---

This change was reviewed on Gerrit and approved by at least one
developer. I request to merge it to master.

Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2413
This mail reflects revision 1 of this Change.

Acked-by according to Gerrit (reflected above):
Gert Doering <gert@greenie.muc.de>

        
diff --git a/src/openvpn/status.c b/src/openvpn/status.c
index 0a3fc019..4912f87 100644
--- a/src/openvpn/status.c
+++ b/src/openvpn/status.c
@@ -189,7 +189,7 @@
     bool ret = true;
     if (so)
     {
-        if (so->errors)
+        if (so->errors || so->truncated)
         {
             ret = false;
         }
@@ -233,7 +233,13 @@
 
         if (stat < 0 || stat >= STATUS_PRINTF_MAXLEN)
         {
-            so->errors = true;
+            if (!so->truncated)
+            {
+                msg(M_WARN, "WARNING: skipping status lines longer than %d characters",
+                    STATUS_PRINTF_MAXLEN - 1);
+            }
+            so->truncated = true;
+            return;
         }
 
         if (so->msglevel >= 0 && !so->errors)
diff --git a/src/openvpn/status.h b/src/openvpn/status.h
index 4c01d75..b96b14b 100644
--- a/src/openvpn/status.h
+++ b/src/openvpn/status.h
@@ -62,6 +62,7 @@
     struct event_timeout et;
 
     bool errors;
+    bool truncated; /* a line was too long and skipped */
 };
 
 struct status_output *status_open(const char *filename, const int refresh_freq, const int msglevel,


_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
