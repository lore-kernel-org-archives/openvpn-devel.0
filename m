Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDA08606A32D
	for <openvpn-devel@archiver.kernel.org>; Fri, 18 Dec 2026 14:38:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=iEL0pcKB;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=O/eeoxqx;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=E31h0Iho
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=So10XMYWsvAGGAWg0rNtSgXoPu+6L0T6R6tIcKq35mM=; b=iEL0pcKBh/TruV
	TlkvSJOakm863v4FcUEzNid+mP+oBhM6LRR0XaS0K6Uz+kcyCspsJamaQb2DhUiiYCPR3fX/hN110
	JMr2swp0fN9TuTvHV7OxKjDobdL3vweUfSd1pR84I6p2VuqF8Mn1zDn4ZbN6JuJ/20THeLDjiOVkC
	6Sk=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xeZ6N-000000007rS-3BrS;
	Fri, 18 Dec 2026 14:38:31 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@blue4.greenie.muc.de>)
 id 1xeZ6M-000000007rL-1QPH for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 14:38:30 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=7vE6Dbx2QKA86LtBBeRXVbmHpWvJRTIyUH9EdbxXJ+I=; b=O/eeoxqxSDd0N3Aj4F9iYwoSCY
 oSWks/2d0rL42ra0LWbSB84Q4kuQ4k9oD81QfYx8h7jKTevGZPZCSunS3r1Q2W1RYEhKxqA2it+ib
 nBjCfKzBa8popYKYhbFHLkgC8XVvg92d2invaTzeaGFkfpFfUXEHkeStJrYSGRakEcH0=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=7vE6Dbx2QKA86LtBBeRXVbmHpWvJRTIyUH9EdbxXJ+I=; b=E31h0IhoPUHB532gnRCEUp/1Xl
 MRtKNPpf8XAC9gqYxrtYN/04rPs8wH6TqSwZL0oN4fT0GhPpGj4RO712T8Or6m64dqYyd192t4LnM
 D7wp5ArbAmmTn+QI5tXbOTJBpl4+4/ISe0ikoJNdV1pdjsprrM9Kbt5J/39bAHLh1zdU=;
Received: from [193.149.48.129] (helo=blue.greenie.muc.de)
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xeZ6J-000000006bT-2wH0 for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 14:38:30 +0000
Received: from blue.greenie.muc.de (localhost [127.0.0.1])
 by blue.greenie.muc.de (8.18.1/8.18.1) with ESMTP id 6BIEcKOT028743
 for <openvpn-devel@lists.sourceforge.net>; Fri, 18 Dec 2026 15:38:20 +0100
Received: (from gert@localhost)
 by blue.greenie.muc.de (8.18.2/8.18.1/Submit) id 6BIEcKbR028742
 for openvpn-devel@lists.sourceforge.net; Fri, 18 Dec 2026 15:38:20 +0100
From: Gert Doering <gert@greenie.muc.de>
To: openvpn-devel@lists.sourceforge.net
Date: Fri, 18 Dec 2026 15:38:15 +0100
Message-ID: <20261218143820.28729-1-gert@greenie.muc.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <gerrit.1797361094000.Ie90e37222792eafdaaa9ecc102af2f18a665ae60@gerrit.openvpn.net>
References: <gerrit.1797361094000.Ie90e37222792eafdaaa9ecc102af2f18a665ae60@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 1.3 (+)
X-Headers-End: 1xeZ6J-000000006bT-2wH0
Subject: [Openvpn-devel] [PATCH v1] openvpnmsica: print wide strings with %ls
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
X-Spam-Status: No, score=-18.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Razvan Cojocaru <razvanc@mailbox.org>

Three error messages passed a wide string to "%s". vsnprintf() then
reads the UTF-16 string as narrow and prints only its first character.

Change-Id: Ie90e37222792eafdaaa9ecc102af2f18a665ae60
Signed-off-by: Razvan Cojocaru <razvanc@mailbox.org>
Acked-by: Lev Stipakov <lstipakov@gmail.com>
Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2435
---

This change was reviewed on Gerrit and approved by at least one
developer. I request to merge it to master.

Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2435
This mail reflects revision 1 of this Change.

Acked-by according to Gerrit (reflected above):
Lev Stipakov <lstipakov@gmail.com>

        
diff --git a/src/openvpnmsica/openvpnmsica.c b/src/openvpnmsica/openvpnmsica.c
index 0ae8992..78f68a5 100644
--- a/src/openvpnmsica/openvpnmsica.c
+++ b/src/openvpnmsica/openvpnmsica.c
@@ -290,7 +290,7 @@
     {
         SetLastError(uiResult); /* MSDN does not mention MsiSetProperty() to set GetLastError(). But
                                    we do have an error code. Set last error manually. */
-        msg(M_NONFATAL | M_ERRNO, "%s: MsiSetProperty(\"%s\") failed", __FUNCTION__,
+        msg(M_NONFATAL | M_ERRNO, "%s: MsiSetProperty(\"%ls\") failed", __FUNCTION__,
             szAdaptersPropertyName);
         goto cleanup_szAdaptersActive;
     }
@@ -300,7 +300,7 @@
         /* MSDN does not mention MsiSetProperty() to set GetLastError(). But
          * we do have an error code. Set last error manually. */
         SetLastError(uiResult);
-        msg(M_NONFATAL | M_ERRNO, "%s: MsiSetProperty(\"%s\") failed", __FUNCTION__,
+        msg(M_NONFATAL | M_ERRNO, "%s: MsiSetProperty(\"%ls\") failed", __FUNCTION__,
             szActiveAdaptersPropertyName);
         goto cleanup_szAdaptersActive;
     }
@@ -437,7 +437,7 @@
     if (!ShellExecuteEx(&sei))
     {
         uiResult = GetLastError();
-        msg(M_NONFATAL | M_ERRNO, "%s: ShellExecuteEx(%s) failed", __FUNCTION__, szPath);
+        msg(M_NONFATAL | M_ERRNO, "%s: ShellExecuteEx(\"%ls\") failed", __FUNCTION__, szPath);
         goto cleanup_malloc_szPath;
     }
 


_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
