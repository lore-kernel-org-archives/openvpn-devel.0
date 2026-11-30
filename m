Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 212FA606A31A
	for <openvpn-devel@archiver.kernel.org>; Mon, 30 Nov 2026 22:16:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=ljOiCsNv;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=l2B0kRDh;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=OUAElRW0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=evS7w0g5fbTGvdwgzZ8angnhMfIux0s6FZaSyGr1VsQ=; b=ljOiCsNvESiMFi
	bYI+IF8yZs4rpzTlj88ToSYKdR4YauREYS3BMmwOYEWfyFNRdVLYuo90vLJv1kfvCe4lmvWOBvG5L
	6s2JIHztMCRgZT8WrkfjgicOBkLLmxOtP2VgDr0BR3nkzSrwOG3Wu0alhn1GgV0lqwk5Ka9O1kNWZ
	XrM=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xY9fq-0000000013L-3V94;
	Mon, 30 Nov 2026 22:16:38 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@blue4.greenie.muc.de>)
 id 1xY9fp-0000000013E-3PPy for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 22:16:37 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=dr1KiuBLQv2Qff+ETI3SD/Uzhwm+ah8kaYbvt2KJKuc=; b=l2B0kRDheGho4T3ujpcvLH8gDY
 IAjIxkxT8JUTpk+8ubenDV3AIMmiihrPuCFEWjnLMNWJKc0xWEWngNjjyzEUcsjnIlFuYQts/kQc6
 6Ojmt+dg5oXDNUxZFV3w2EOHs/qHfra5gvehPbiPR6xDf+uvUXJOqrshkAsJc3B7z8X0=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=dr1KiuBLQv2Qff+ETI3SD/Uzhwm+ah8kaYbvt2KJKuc=; b=OUAElRW0iK0UCUPKo5PYpB1uSH
 X5Wrvrluuu3X93TuyNyr4PTxGdX16syqhqlEdm2dvXvuLyaHhz30fkrqJ4YsTdapPIZ9w36amR1Uh
 KY6ansmzjXS+v8ZjNIgiXgSlvH+n5zcRlKqTwuQVvmBugqKTrU+06Aedhy/rYIMhzlU4=;
Received: from [193.149.48.129] (helo=blue.greenie.muc.de)
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xY9fm-000000001TD-40SH for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 22:16:37 +0000
Received: from blue.greenie.muc.de (localhost [127.0.0.1])
 by blue.greenie.muc.de (8.18.1/8.18.1) with ESMTP id 6AUMGSnh027144
 for <openvpn-devel@lists.sourceforge.net>; Mon, 30 Nov 2026 23:16:28 +0100
Received: (from gert@localhost)
 by blue.greenie.muc.de (8.18.2/8.18.1/Submit) id 6AUMGS8k027143
 for openvpn-devel@lists.sourceforge.net; Mon, 30 Nov 2026 23:16:28 +0100
From: Gert Doering <gert@greenie.muc.de>
To: openvpn-devel@lists.sourceforge.net
Date: Mon, 30 Nov 2026 23:16:21 +0100
Message-ID: <20261130221627.27132-1-gert@greenie.muc.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <gerrit.1795976493000.I7e85442c6d7309b90e18a0ced7ae709b26c6dfc7@gerrit.openvpn.net>
References: <gerrit.1795976493000.I7e85442c6d7309b90e18a0ced7ae709b26c6dfc7@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 1.3 (+)
X-Headers-End: 1xY9fm-000000001TD-40SH
Subject: [Openvpn-devel] [PATCH v1] tapctl: use delete_device() to remove a
 half-created adapter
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Razvan Cojocaru <razvanc@mailbox.org>

tap_create_adapter() open-coded delete_device() on its cleanup path.

Change-Id: I7e85442c6d7309b90e18a0ced7ae709b26c6dfc7
Signed-off-by: Razvan Cojocaru <razvanc@mailbox.org>
Acked-by: Frank Lichtenheld <frank@lichtenheld.com>
Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2370
---

This change was reviewed on Gerrit and approved by at least one
developer. I request to merge it to master.

Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2370
This mail reflects revision 1 of this Change.

Acked-by according to Gerrit (reflected above):
Frank Lichtenheld <frank@lichtenheld.com>

        
diff --git a/src/tapctl/tap.c b/src/tapctl/tap.c
index a3d83e9..ffe7869 100644
--- a/src/tapctl/tap.c
+++ b/src/tapctl/tap.c
@@ -769,36 +769,7 @@
     if (dwResult != ERROR_SUCCESS)
     {
         /* The adapter was installed. But, the adapter ID was unobtainable. Clean-up. */
-        SP_REMOVEDEVICE_PARAMS removedevice_params = {
-            .ClassInstallHeader = {
-                .cbSize = sizeof(SP_CLASSINSTALL_HEADER),
-                .InstallFunction = DIF_REMOVE,
-            },
-            .Scope = DI_REMOVEDEVICE_GLOBAL,
-            .HwProfile = 0,
-        };
-
-        /* Set class installer parameters for DIF_REMOVE. */
-        if (SetupDiSetClassInstallParams(hDevInfoList, &devinfo_data,
-                                         &removedevice_params.ClassInstallHeader,
-                                         sizeof(SP_REMOVEDEVICE_PARAMS)))
-        {
-            /* Call appropriate class installer. */
-            if (SetupDiCallClassInstaller(DIF_REMOVE, hDevInfoList, &devinfo_data))
-            {
-                /* Check if a system reboot is required. */
-                check_reboot(hDevInfoList, &devinfo_data, pbRebootRequired);
-            }
-            else
-            {
-                msg(M_NONFATAL | M_ERRNO, "%s: SetupDiCallClassInstaller(DIF_REMOVE) failed",
-                    __FUNCTION__);
-            }
-        }
-        else
-        {
-            msg(M_NONFATAL | M_ERRNO, "%s: SetupDiSetClassInstallParams failed", __FUNCTION__);
-        }
+        delete_device(hDevInfoList, &devinfo_data, pbRebootRequired);
     }
 
 cleanup_hDevInfoList:


_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
