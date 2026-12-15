Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3460606A31D
	for <openvpn-devel@archiver.kernel.org>; Tue, 15 Dec 2026 22:10:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=gttV9Wbr;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=LP5ys/TG;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=c3W6D4AW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=yeg4I4talR3ce90Pa8HjPbcwWUc2DNUMOqD4EA46Aa0=; b=gttV9Wbrdego7k
	4QC1HVeQEdCUeKYPkjONxQjOZfSm1Lgm3BuX7tsc17QgJyPRJaxMKn3jMz9wcdR9wdvDw8/998kkL
	0F0/Y4M0Mj9LQ9R93j9fiZ4KySeE9DdKtzUDIGue4sqz4YtnaT/9O4DsmpdgdiLURQcKL7MyF5o+v
	R8I=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xdajG-000000007eA-39Bk;
	Tue, 15 Dec 2026 22:10:38 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@blue4.greenie.muc.de>)
 id 1xdajE-000000007dq-205O for openvpn-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 22:10:36 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=gYhfsoMG+7sjDPR9Aqbz3cnYm8R8nHezn9anXmFS0pQ=; b=LP5ys/TGFDyi94SnE4c4rtGd4+
 RdpDRTJagFcCBTR7x+xED1dCjvSWirlq+/vGDynwMv1bdv2mqXWmKbCzYVW62ve2jvZWSQVCKiD6/
 cGgQyjleJUI77tHR5EIDcMXdBYyY+xTl66kmUdj7BY7TDGnG6LRkO3dCwPEF1qI0WKoM=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=gYhfsoMG+7sjDPR9Aqbz3cnYm8R8nHezn9anXmFS0pQ=; b=c3W6D4AWXfdQx8w/bC83+0SWWX
 M9fFGOW9FYuziyKx7asyeX0ZHpsqSzuPvjU6cGN+9K/Wu3MbV56loRvFxkH0K25lWPSYVst0oek65
 ruUZin5AuZEc2d4s4V34M0tAUltQJHyeo/az7e9NKWXtsRPeM8eY8fWLPz2V3AYHuM6c=;
Received: from [193.149.48.129] (helo=blue.greenie.muc.de)
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xdajD-0000000019W-13u3 for openvpn-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 22:10:36 +0000
Received: from blue.greenie.muc.de (localhost [127.0.0.1])
 by blue.greenie.muc.de (8.18.1/8.18.1) with ESMTP id 6BFMASf3020862
 for <openvpn-devel@lists.sourceforge.net>; Tue, 15 Dec 2026 23:10:28 +0100
Received: (from gert@localhost)
 by blue.greenie.muc.de (8.18.2/8.18.1/Submit) id 6BFMASEE020861
 for openvpn-devel@lists.sourceforge.net; Tue, 15 Dec 2026 23:10:28 +0100
From: Gert Doering <gert@greenie.muc.de>
To: openvpn-devel@lists.sourceforge.net
Date: Tue, 15 Dec 2026 23:10:22 +0100
Message-ID: <20261215221028.20848-1-gert@greenie.muc.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <gerrit.1797367928000.Id18f39e6310a85b372c638d982f6dfb79d697760@gerrit.openvpn.net>
References: <gerrit.1797367928000.Id18f39e6310a85b372c638d982f6dfb79d697760@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 1.3 (+)
X-Headers-End: 1xdajD-0000000019W-13u3
Subject: [Openvpn-devel] [PATCH v1] options: let a later --crl-verify reset
 directory mode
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
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Robson Pereira <robsonapwork@gmail.com>

"crl-verify <dir> dir" sets SSLF_CRL_VERIFY_DIR, but a later
"crl-verify <file>" only replaced the path and kept the flag. OpenVPN
then treated the CRL file as a CRL directory: the file was never
loaded, and the per-certificate lookup of "<file>/<serial>" always
fails, which verify_check_crl_dir() takes as "not revoked".

In most setups the startup access check catches this, because it
wants the "directory" to be executable, so OpenVPN refuses to start
with a confusing error. If the CRL file happens to have an execute
bit, OpenVPN starts and accepts revoked certificates.

Clear the flag for every --crl-verify, so the last one wins, mode
included.

Tested with a p2p TLS server and client (--dev null) and a revoked
client certificate: with "crl-verify <dir> dir" followed by
"crl-verify crl.pem", OpenVPN used to refuse to start, or, with
crl.pem made executable, accepted the revoked client. Now it starts,
loads crl.pem and rejects the revoked client while still accepting a
valid one. A single --crl-verify, and file followed by dir, behave as
before.

GitHub: closes OpenVPN/openvpn#1177
Assisted-by: Claude Code:claude-opus-5-5
Change-Id: Id18f39e6310a85b372c638d982f6dfb79d697760
Signed-off-by: Robson Pereira <robsonapwork@gmail.com>
Acked-by: Razvan Cojocaru <razvanc@mailbox.org>
Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2439
---

This change was reviewed on Gerrit and approved by at least one
developer. I request to merge it to master.

Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2439
This mail reflects revision 1 of this Change.

Acked-by according to Gerrit (reflected above):
Razvan Cojocaru <razvanc@mailbox.org>

        
diff --git a/src/openvpn/options.c b/src/openvpn/options.c
index 05583c6..85e3576 100644
--- a/src/openvpn/options.c
+++ b/src/openvpn/options.c
@@ -7307,6 +7307,8 @@
     else if (streq(p[0], "crl-verify") && p[1] && ((p[2] && streq(p[2], "dir")) || !p[2]))
     {
         VERIFY_PERMISSION(OPT_P_GENERAL | OPT_P_INLINE);
+        /* the last --crl-verify wins, including its mode */
+        options->ssl_flags &= ~SSLF_CRL_VERIFY_DIR;
         if (p[2] && streq(p[2], "dir"))
         {
             options->ssl_flags |= SSLF_CRL_VERIFY_DIR;


_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
