Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D30BE606A31D
	for <openvpn-devel@archiver.kernel.org>; Wed, 16 Dec 2026 06:57:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=AmK6M/ab;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Z/56qDvO;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Cw8QhT/D
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=YtpMFHo/u2Zd5bVpFNTV+iFEEuivqage4npv431fyTA=; b=AmK6M/abaebSRM
	FXYw6sib6Wr0BmE0Oh/QM4T84fWg96QBGeKjo3eDvDjDTsd8GDc0j4AiPiKu5srkNAziTLykvGVJb
	0qjzzjJuYueXk+l5KP1Po0SDwAcEm1Ljw3GDXlUCbS/O4w2xDIvUU35Wdgr+dS4tr/G183KkgpFyP
	jH8=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xdixZ-0000000008c-15H6;
	Wed, 16 Dec 2026 06:57:57 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@blue4.greenie.muc.de>)
 id 1xdixX-0000000008E-3nXD for openvpn-devel@lists.sourceforge.net;
 Wed, 16 Dec 2026 06:57:55 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=iBtuyZfC6QoU29F9aQZRevdRJblCWifwAc9OS3ac9zM=; b=Z/56qDvONX72HEgXbs2u1EwcZw
 kEBsdtUh+XHkeiC6XyCsQh7GuA7TtuZoI6S5Eze4X2Rv7o1DsHGMh0Hn2Pk6nDxw0iEj55q0aHOJp
 7f8H7IH0ewI5NaIxS3z8UfB+NS1EE84K8qsc9g0mF1vl4yfygBM1J0sGLb9taOMXrLxc=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=iBtuyZfC6QoU29F9aQZRevdRJblCWifwAc9OS3ac9zM=; b=Cw8QhT/DCLlI4QOkU47KHxomCb
 LN1OEpGl5JjYQbk+dga3b6sjPMZahtCFbjVdcjm+q+r5hzG+IN2Cb1JZDc9I6iGoW88ZR2oPMpVVU
 RSoOkATHd3tlUEaH13CKFVW0t4DuBe/iARqeA+Zlnaujnl4crd5svZi3VuI13p6NlzJk=;
Received: from [193.149.48.129] (helo=blue.greenie.muc.de)
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xdixW-0000000034V-0xdH for openvpn-devel@lists.sourceforge.net;
 Wed, 16 Dec 2026 06:57:55 +0000
Received: from blue.greenie.muc.de (localhost [127.0.0.1])
 by blue.greenie.muc.de (8.18.1/8.18.1) with ESMTP id 6BG6vl5m012500
 for <openvpn-devel@lists.sourceforge.net>; Wed, 16 Dec 2026 07:57:47 +0100
Received: (from gert@localhost)
 by blue.greenie.muc.de (8.18.2/8.18.1/Submit) id 6BG6vlG6012498
 for openvpn-devel@lists.sourceforge.net; Wed, 16 Dec 2026 07:57:47 +0100
From: Gert Doering <gert@greenie.muc.de>
To: openvpn-devel@lists.sourceforge.net
Date: Wed, 16 Dec 2026 07:57:39 +0100
Message-ID: <20261216065746.12487-1-gert@greenie.muc.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <gerrit.1796856616000.Ia780b2e1d33d72fe2ff38bca6561198d29c8f53d@gerrit.openvpn.net>
References: <gerrit.1796856616000.Ia780b2e1d33d72fe2ff38bca6561198d29c8f53d@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 1.3 (+)
X-Headers-End: 1xdixW-0000000034V-0xdH
Subject: [Openvpn-devel] [PATCH v5] Check that remote-cert-ku is parsed
 correctly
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

From: Max Fillinger <max@max-fillinger.net>

If an invalid remote-cert-ku was specified in the configuration, it
could lead to OpenVPN silently ignoring the option and accepting
remote certificates with any (or no) key usage bits. Replace the sscanf
call with strtoul and verify that the value makes sense.

Github: OpenVPN/openvpn/issues/1172
Reported-by: Liheng Ji <jiliheng0123@gmail.com>
Change-Id: Ia780b2e1d33d72fe2ff38bca6561198d29c8f53d
Signed-off-by: Max Fillinger <max@max-fillinger.net>
Acked-by: Razvan Cojocaru <razvanc@mailbox.org>
Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2416
---

This change was reviewed on Gerrit and approved by at least one
developer. I request to merge it to master.

Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2416
This mail reflects revision 5 of this Change.

Acked-by according to Gerrit (reflected above):
Razvan Cojocaru <razvanc@mailbox.org>

        
diff --git a/src/openvpn/options.c b/src/openvpn/options.c
index 05583c6..c8441f1 100644
--- a/src/openvpn/options.c
+++ b/src/openvpn/options.c
@@ -7399,7 +7399,16 @@
         size_t j;
         for (j = 1; j < MAX_PARMS && p[j] != NULL; ++j)
         {
-            sscanf(p[j], "%x", &(options->remote_cert_ku[j - 1]));
+            char *endptr = NULL;
+            unsigned long val = strtoul(p[j], &endptr, 16);
+
+            /* The value should be one byte in hexadecimal. */
+            if (val == 0 || val > 255 || *endptr != '\0')
+            {
+                msg(msglevel, "Invalid remote-cert-ku: \"%s\"", p[j]);
+                goto err;
+            }
+            options->remote_cert_ku[j - 1] = (unsigned int)val;
         }
         if (j == 1)
         {


_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
