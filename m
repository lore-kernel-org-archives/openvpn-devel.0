Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F7EC606A31A
	for <openvpn-devel@archiver.kernel.org>; Sat, 26 Dec 2026 14:14:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Dv2S3KXn;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=L/UbH2aY;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=iH1c+ivm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=I2v6ttrqCUKSK5O1oVdSVqJTcVvDpQf1XOho7aZ5HtU=; b=Dv2S3KXnTuJsvh
	hlWxM3rUDzJyIZGypmKsB/Z5p+JE275AB7o177jil3wlg8FmnidrUfmOSsyl6VbstsXXzwEs18Qmg
	mWPT/teFvZwRdu2Nzib91LIaDHI9C68tTgZSxk/z004uYdG/DgsgnrDtJRf1Lml4LshzCYNy+YQrp
	pao=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xhSXh-000000000hq-2zQn;
	Sat, 26 Dec 2026 14:14:41 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@blue4.greenie.muc.de>)
 id 1xhSXg-000000000hk-21lb for openvpn-devel@lists.sourceforge.net;
 Sat, 26 Dec 2026 14:14:40 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=mWuWMb79wW/A5u+kb/RPmBZRNGWI3+mJf8Cw1oLP+XA=; b=L/UbH2aYse1lr9/B4JoRRx0mHl
 JCVml+CuL9yADQpj4zY7IFqg73mi+p8JTcTWIl8NlWLngI0eTTEVMPPLjHCj+oFczlT67+fJLkoxq
 dgpE3ur3Lffj9F4UvaV6yRoq75QTkbA4Lrtm73QJSA7cRDPJoiL2ayVl+j/qLZur7G24=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=mWuWMb79wW/A5u+kb/RPmBZRNGWI3+mJf8Cw1oLP+XA=; b=iH1c+ivmvq4jOKARZOZAirLg5Z
 Zhz9yyKJ9TozZJDMIRHxayAohKFgk4K1N/IwiT0SiptPVVX/tJY7mVgT3yM1xbRyAmEE3imCiN2jM
 5LQ/LPdlnkA9rTe8gXuWPsgUiABpja0ZdzWITu4HOVfvPjy0wmaBgtTKinUX02QjSDwY=;
Received: from [193.149.48.129] (helo=blue.greenie.muc.de)
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xhSXf-000000000jw-1ADX for openvpn-devel@lists.sourceforge.net;
 Sat, 26 Dec 2026 14:14:40 +0000
Received: from blue.greenie.muc.de (localhost [127.0.0.1])
 by blue.greenie.muc.de (8.18.1/8.18.1) with ESMTP id 6BQEEWZ6003104
 for <openvpn-devel@lists.sourceforge.net>; Sat, 26 Dec 2026 15:14:32 +0100
Received: (from gert@localhost)
 by blue.greenie.muc.de (8.18.2/8.18.1/Submit) id 6BQEEW72003103
 for openvpn-devel@lists.sourceforge.net; Sat, 26 Dec 2026 15:14:32 +0100
From: Gert Doering <gert@greenie.muc.de>
To: openvpn-devel@lists.sourceforge.net
Date: Sat, 26 Dec 2026 15:14:26 +0100
Message-ID: <20261226141432.3092-1-gert@greenie.muc.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <gerrit.1798229473000.Id40d99e4b5a1eae495e3e65e7d96f8ff92139aae@gerrit.openvpn.net>
References: <gerrit.1798229473000.Id40d99e4b5a1eae495e3e65e7d96f8ff92139aae@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 1.3 (+)
X-Headers-End: 1xhSXf-000000000jw-1ADX
Subject: [Openvpn-devel] [PATCH v1] plugins: don't hang when fork() fails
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

From: Razvan Cojocaru <razvanc@mailbox.org>

auth-pam and down-root took a -1 from fork() for the parent case and
waited for the init response of a child that was never created. The
control channel is a SOCK_DGRAM socketpair, so closing the other end
does not wake up the reader and openvpn blocked forever.

Close both sockets and return an error instead.

To test, preload a fork() that returns -1: loading auth-pam, or the up
call of down-root, now fails instead of hanging.

Change-Id: Id40d99e4b5a1eae495e3e65e7d96f8ff92139aae
Signed-off-by: Razvan Cojocaru <razvanc@mailbox.org>
Acked-by: Gert Doering <gert@greenie.muc.de>
Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2480
---

This change was reviewed on Gerrit and approved by at least one
developer. I request to merge it to master.

Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2480
This mail reflects revision 1 of this Change.

Acked-by according to Gerrit (reflected above):
Gert Doering <gert@greenie.muc.de>

        
diff --git a/src/plugins/auth-pam/auth-pam.c b/src/plugins/auth-pam/auth-pam.c
index 16fd2a1..6f256b2 100644
--- a/src/plugins/auth-pam/auth-pam.c
+++ b/src/plugins/auth-pam/auth-pam.c
@@ -471,7 +471,14 @@
      */
     pid = fork();
 
-    if (pid)
+    if (pid < 0)
+    {
+        plugin_log(PLOG_ERR | PLOG_ERRNO, MODULE, "fork failed");
+        close(fd[0]);
+        close(fd[1]);
+        goto error;
+    }
+    else if (pid)
     {
         int status;
 
diff --git a/src/plugins/down-root/down-root.c b/src/plugins/down-root/down-root.c
index cd57189..f8e5315 100644
--- a/src/plugins/down-root/down-root.c
+++ b/src/plugins/down-root/down-root.c
@@ -369,7 +369,14 @@
          */
         pid = fork();
 
-        if (pid)
+        if (pid < 0)
+        {
+            warn("DOWN-ROOT: fork failed");
+            close(fd[0]);
+            close(fd[1]);
+            return OPENVPN_PLUGIN_FUNC_ERROR;
+        }
+        else if (pid)
         {
             int status;
 


_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
