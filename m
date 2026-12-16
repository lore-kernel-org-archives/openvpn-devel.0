Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77611606A31D
	for <openvpn-devel@archiver.kernel.org>; Wed, 16 Dec 2026 07:00:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Q6ePVy3X;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=SPnAxgwd;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=OVQgjbQQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=d4JnXy8bG4CRrNwZIy//+xbaXjNsp0XyTPYJG/QpsLY=; b=Q6ePVy3XcW16vh
	TV0yYe3cmcQAqNVhe+PtxtlrHCZNYWoWeaWDG3SfWDFApZy55hJES7kSwfP1I4XXavWOlR/fo73N7
	MoXnIcybnEExnAfHiXlvDaEoeOhhaQZf5z3f0ZNwm5jsrj2+gnkInxRUUd+kaNw5J8Vhz8/nxmaPu
	OpU=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xdj07-000000002Kp-2Zz4;
	Wed, 16 Dec 2026 07:00:35 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@blue4.greenie.muc.de>)
 id 1xdj06-000000002Ki-2sHC for openvpn-devel@lists.sourceforge.net;
 Wed, 16 Dec 2026 07:00:34 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=M9Pl4XIXLTPKMc7vZdByAUu6PIWJNoejx2Kqf8EJ0ZA=; b=SPnAxgwds45HVy6wH5G8X7yDiC
 T2/5/ZWUZgI42QfHuEovn/ZiaJgfhvr7BReRxipfXal7WDSHXh7raL3lUjqTnenk7Dfqi0u4dvM1D
 xJ0epDj8wg1EeVFw9emSwibXRwCeqrDsr426MoKAakd1NI7z+6gRN7kliNt/Y0CzPnEw=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=M9Pl4XIXLTPKMc7vZdByAUu6PIWJNoejx2Kqf8EJ0ZA=; b=OVQgjbQQt/DpF93I/7K5WU7scl
 xZ3ZiL9+2TIYNgIE3QV0/qFsLPK5/3Mt0AXllAfMswYCkvrp+J6bPgIKt0KIR4d8QFxccT9+bXU/D
 Li0JJLbqe3YYf40AR4ZUn3sRECzUfqquv9JDNfx26PnnvUANxGjVrnr50B+9TURFXrpo=;
Received: from [193.149.48.129] (helo=blue.greenie.muc.de)
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xdj04-0000000036D-3YBH for openvpn-devel@lists.sourceforge.net;
 Wed, 16 Dec 2026 07:00:34 +0000
Received: from blue.greenie.muc.de (localhost [127.0.0.1])
 by blue.greenie.muc.de (8.18.1/8.18.1) with ESMTP id 6BG70QlP012735
 for <openvpn-devel@lists.sourceforge.net>; Wed, 16 Dec 2026 08:00:26 +0100
Received: (from gert@localhost)
 by blue.greenie.muc.de (8.18.2/8.18.1/Submit) id 6BG70Qs2012734
 for openvpn-devel@lists.sourceforge.net; Wed, 16 Dec 2026 08:00:26 +0100
From: Gert Doering <gert@greenie.muc.de>
To: openvpn-devel@lists.sourceforge.net
Date: Wed, 16 Dec 2026 08:00:19 +0100
Message-ID: <20261216070026.12722-1-gert@greenie.muc.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <gerrit.1797361513000.Id3ad7f6ca907cbeba30e9f37236f75952c179b2d@gerrit.openvpn.net>
References: <gerrit.1797361513000.Id3ad7f6ca907cbeba30e9f37236f75952c179b2d@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 1.3 (+)
X-Headers-End: 1xdj04-0000000036D-3YBH
Subject: [Openvpn-devel] [PATCH v1] ssl_verify: don't leave the password in
 the env on early plugin return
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

From: Razvan Cojocaru <razvanc@mailbox.org>

verify_user_pass_plugin() put the password in the session's env set and
then returned early if the auth control files could not be created,
without deleting it again. Set it only once the plugin is about to be
called.

Broken since 3e0fd2b0 ("Don't throw fatal errors from create_temp_file()").

Change-Id: Id3ad7f6ca907cbeba30e9f37236f75952c179b2d
Signed-off-by: Razvan Cojocaru <razvanc@mailbox.org>
Acked-by: Max Fillinger <max@max-fillinger.net>
Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2436
---

This change was reviewed on Gerrit and approved by at least one
developer. I request to merge it to master.

Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2436
This mail reflects revision 1 of this Change.

Acked-by according to Gerrit (reflected above):
Max Fillinger <max@max-fillinger.net>

        
diff --git a/src/openvpn/ssl_verify.c b/src/openvpn/ssl_verify.c
index 2f81968..6d3da45 100644
--- a/src/openvpn/ssl_verify.c
+++ b/src/openvpn/ssl_verify.c
@@ -1475,9 +1475,6 @@
     int retval = OPENVPN_PLUGIN_FUNC_ERROR;
     struct key_state *ks = &session->key[KS_PRIMARY]; /* primary key */
 
-    /* set password in private env space */
-    setenv_str(session->opt->es, "password", up->password);
-
     /* generate filename for deferred auth control file */
     if (!key_state_gen_auth_control_files(&ks->plugin_auth, session->opt))
     {
@@ -1488,6 +1485,9 @@
         return retval;
     }
 
+    /* set password in private env space */
+    setenv_str(session->opt->es, "password", up->password);
+
     /* call command */
     retval = plugin_call(session->opt->plugins, OPENVPN_PLUGIN_AUTH_USER_PASS_VERIFY, NULL, NULL,
                          session->opt->es);


_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
