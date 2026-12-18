Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED7FE606A32D
	for <openvpn-devel@archiver.kernel.org>; Fri, 18 Dec 2026 16:32:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=bQgcWbSv;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=PowwNzPq;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Mn2feFqQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=xsgMtpOd+VXPL24Jzn7rPRewcsEIWGkxtG1bqLY8SEU=; b=bQgcWbSv6O1+Vy
	K+8P14420K06jOO4accC4bHW7nmRzfV7pvxhzsdeQkel+NAHcmBEPB4v3YW2sGhhmXCUOgBAuzUUW
	TX8e127olzSfn8KRoFTgu8PqAyYtyvD3V9M1b4Cm3BwQy/Sijt+dSqY9/zxt+jMjQWeb6nDuMGHRo
	rao=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xeasi-0000000018q-2qZH;
	Fri, 18 Dec 2026 16:32:32 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@blue4.greenie.muc.de>)
 id 1xeash-0000000018k-1ZsF for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 16:32:31 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=ZRxFI9o3o4K59lVZw8nQRoPzA6n6Cfg9JHLA5T+rQNI=; b=PowwNzPq+uh7HwKZ8CdVoSvNw0
 O0BKpKUgSwvouTyiHrxFHHte/UNQgZGprH4wA89xmnCJwv+STKtaF9g6xaEA1VhRjVPAHyVhsXj7r
 jGTRRDI3mXss8i5HZ6qFHA4KIj8mmf2inRrHXFRrfclEqof1As0dUysQGxc80BmuQ8ts=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=ZRxFI9o3o4K59lVZw8nQRoPzA6n6Cfg9JHLA5T+rQNI=; b=Mn2feFqQ10G7q5WU6IN/BSD6Ug
 NtGGZSfiqZaIyrBRqUomfVDEzh+wuqygPH8hjgC8etu0MpfNYk2W5lonPBAfCn+79W78JJO5Mqwpf
 /WeTyXDqm+c3PrUmr9Xsar2/qm3lNUDN5KRUdFZ2kVP5Y1CsL/x9VvLDgSAy4HE/v/wg=;
Received: from [193.149.48.129] (helo=blue.greenie.muc.de)
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xease-0000000012F-3drE for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 16:32:31 +0000
Received: from blue.greenie.muc.de (localhost [127.0.0.1])
 by blue.greenie.muc.de (8.18.1/8.18.1) with ESMTP id 6BIGWMQm007740
 for <openvpn-devel@lists.sourceforge.net>; Fri, 18 Dec 2026 17:32:22 +0100
Received: (from gert@localhost)
 by blue.greenie.muc.de (8.18.2/8.18.1/Submit) id 6BIGWL2o007739
 for openvpn-devel@lists.sourceforge.net; Fri, 18 Dec 2026 17:32:21 +0100
From: Gert Doering <gert@greenie.muc.de>
To: openvpn-devel@lists.sourceforge.net
Date: Fri, 18 Dec 2026 17:32:16 +0100
Message-ID: <20261218163221.7727-1-gert@greenie.muc.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <gerrit.1797264174000.Id6cb6e0d365b3985f6142159b8ebf9bdaafdd408@gerrit.openvpn.net>
References: <gerrit.1797264174000.Id6cb6e0d365b3985f6142159b8ebf9bdaafdd408@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 1.3 (+)
X-Headers-End: 1xease-0000000012F-3drE
Subject: [Openvpn-devel] [PATCH v2] cmake: Document that minimum version is
 at least 3.20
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

From: Frank Lichtenheld <frank@lichtenheld.com>

For cmake_path()

Reported-by: Aravind O R <aravindor@gmail.com>
Change-Id: Id6cb6e0d365b3985f6142159b8ebf9bdaafdd408
Signed-off-by: Frank Lichtenheld <frank@lichtenheld.com>
Acked-by: Razvan Cojocaru <razvanc@mailbox.org>
Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2429
---

This change was reviewed on Gerrit and approved by at least one
developer. I request to merge it to master.

Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2429
This mail reflects revision 2 of this Change.

Acked-by according to Gerrit (reflected above):
Razvan Cojocaru <razvanc@mailbox.org>

        
diff --git a/CMakeLists.txt b/CMakeLists.txt
index b655d9a..97aa81b 100644
--- a/CMakeLists.txt
+++ b/CMakeLists.txt
@@ -1,4 +1,4 @@
-cmake_minimum_required(VERSION 3.14)
+cmake_minimum_required(VERSION 3.20)
 set(CMAKE_CONFIGURATION_TYPES "Release;Debug;ASAN")
 project(openvpn)
 
@@ -16,7 +16,7 @@
 include(CheckSymbolExists)
 include(CheckIncludeFiles)
 include(CheckCCompilerFlag)
-include(CheckLinkerFlag OPTIONAL)
+include(CheckLinkerFlag)
 include(CheckTypeSize)
 include(CheckStructHasMember)
 include(CheckCSourceCompiles)
@@ -724,12 +724,7 @@
     endif ()
 
     # MSVC and Apple's LLVM ld do not support --wrap
-    # This test requires cmake >= 3.18, so check if check_linker_flag is
-    # available
-    if (COMMAND check_linker_flag)
-        check_linker_flag(C -Wl,--wrap=parse_line LD_SUPPORTS_WRAP)
-    endif()
-
+    check_linker_flag(C -Wl,--wrap=parse_line LD_SUPPORTS_WRAP)
     # Clang-cl (which is also MSVC) is wrongly detected to support wrap
     if (NOT MSVC AND "${LD_SUPPORTS_WRAP}")
         list(APPEND unit_tests


_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
