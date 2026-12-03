Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B383606A322
	for <openvpn-devel@archiver.kernel.org>; Thu,  3 Dec 2026 14:14:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=WmtJo6of;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=UQC+sc/y;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=j18wiS+g
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=HVaSBZ/DPd5fTyyXOiCjnF0edY/+t7N66x5W/fXDzXM=; b=WmtJo6of4tep/D
	JEKTmfAu+EBiNo1yRZLZsFbgM03YR3iMnb4ldilGpgxhKaR718zL4Mdyas0zSWbYFrhNBJrPPEEmV
	RRtuhS9AplQtEeghGlIDDqA1SkTfvWZVjyfRvQgQ+NYeE2H5BQyqLsP/fo+xmrtQaR3RZM/b3dvVJ
	xDc=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xZ7Zc-0000000020r-49j4;
	Thu, 03 Dec 2026 14:14:12 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@blue4.greenie.muc.de>)
 id 1xZ7Za-0000000020S-2zdx for openvpn-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 14:14:10 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=1ngWQWgtYpTgEgqWGCZgxYD+vLncxgyixXAFiaiHCok=; b=UQC+sc/yUTi2kOkBatw8frHs5G
 0RXRM6CO4FbIe6ay5fBzQ/NjB5H4un4lFeOTkVerCWDAs+y35bptJIPL/Xp+gqXv/J81RwwnHo1rJ
 YS6US/rrNzXooQP6HLzHq7+CQpKTyPFCxSjKOa9YRVP1ThPIHLc6g4YRNEp5dxN2rSNc=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=1ngWQWgtYpTgEgqWGCZgxYD+vLncxgyixXAFiaiHCok=; b=j18wiS+g0qc9Vh7G2g7AV0bNtz
 2TuUSdSOp4w7IkMiMA/J+acQAq4G3JGZiHQoJgqbvqwUFA5E0lmyM/hEcd/w22FU2T5taMGotJq9u
 0e5hzrT8f3ltLgaZ9t+M4pcnozLRW4foQO+goM3QQucpLLYmGhUajhkcwVTLO6/aM+uc=;
Received: from [193.149.48.129] (helo=blue.greenie.muc.de)
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xZ7ZY-000000003C4-28RB for openvpn-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 14:14:10 +0000
Received: from blue.greenie.muc.de (localhost [127.0.0.1])
 by blue.greenie.muc.de (8.18.1/8.18.1) with ESMTP id 6B3EE1LA032396
 for <openvpn-devel@lists.sourceforge.net>; Thu, 3 Dec 2026 15:14:01 +0100
Received: (from gert@localhost)
 by blue.greenie.muc.de (8.18.2/8.18.1/Submit) id 6B3EE119032395
 for openvpn-devel@lists.sourceforge.net; Thu, 3 Dec 2026 15:14:01 +0100
From: Gert Doering <gert@greenie.muc.de>
To: openvpn-devel@lists.sourceforge.net
Date: Thu,  3 Dec 2026 15:13:55 +0100
Message-ID: <20261203141401.32384-1-gert@greenie.muc.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <gerrit.1796306907000.Idadbfdfc4c1190aa8e6133fc81a7c97e8aee9768@gerrit.openvpn.net>
References: <gerrit.1796306907000.Idadbfdfc4c1190aa8e6133fc81a7c97e8aee9768@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 1.3 (+)
X-Headers-End: 1xZ7ZY-000000003C4-28RB
Subject: [Openvpn-devel] [PATCH v1] Changes: Fix some typos and syntax
 issues in 2.7.10 description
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

From: Frank Lichtenheld <frank@lichtenheld.com>

- Fix several typos reported by Razvan Cojocaru
- Fix a problem with unquoted < > breaking conversion
  to HTML. Reported by @albert-github.

Github: Fixes OpenVPN/openvpn#1171
Change-Id: Idadbfdfc4c1190aa8e6133fc81a7c97e8aee9768
Signed-off-by: Frank Lichtenheld <frank@lichtenheld.com>
Acked-by: Gert Doering <gert@greenie.muc.de>
Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2404
---

This change was reviewed on Gerrit and approved by at least one
developer. I request to merge it to release/2.7.

Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2404
This mail reflects revision 1 of this Change.

Acked-by according to Gerrit (reflected above):
Gert Doering <gert@greenie.muc.de>

        
diff --git a/Changes.md b/Changes.md
index 08ed672..ad4f695 100644
--- a/Changes.md
+++ b/Changes.md
@@ -10,7 +10,7 @@
   (Issue found & fix provided by Razvan Cojocaru <razvanc@mailbox.org>)
 
 - avoid CPU starvation bug in TLS handshake on mbedTLS builds when
-  receiving oversized certificiates (CVE-2026-135412).
+  receiving oversized certificates (CVE-2026-135412).
 
   (Issue reported by Arturs Parker and Jim Biniyaz, ResilientX Security,
    tracked in Github: OpenVPN/openvpn-private-issues#187)
@@ -36,7 +36,7 @@
 
 - dco: fix handling of "status" command on the management-interface
   during a reconnect with no active c2.tls_multi.  In some circumstances
-  it would just return "nothing" (confusing managment clients), in
+  it would just return "nothing" (confusing management clients), in
   other circumstances it could trigger an ASSERT() in dco_freebsd.c,
   or a NULL-pointer crash in dco_linux.c (GH OpenVPN/openvpn#1146).
 
@@ -57,8 +57,8 @@
 
 - ssl_openssl: don't log inline CRL contents
 
-  An inline <crl-verify> config would log the wrong string, ending up
-  with the full CRL in the log, not just the name / <<inline>> tag
+  An inline `<crl-verify>` config would log the wrong string, ending up
+  with the full CRL in the log, not just the name / `<<inline>>` tag
 
 - route: initialize the table of block-local routes
 
@@ -72,7 +72,7 @@
   are now always rejected (CVE-2026-135412 fix) - this is unlikely to have
   negative effects, as RFC5280 forbids "more than 20" already.
 
-- implement multi-line reponses for pkcs11-id commands, bringing those
+- implement multi-line responses for pkcs11-id commands, bringing those
   in line with the normal command/response/status protocol.  Only activated
   for management-clients that use "version 7" management.
 


_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
