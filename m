Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41A3F606A31C
	for <openvpn-devel@archiver.kernel.org>; Mon, 30 Nov 2026 17:26:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=ZQgG59nh;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=UdT2JFkH;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=VZDRseD+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Gc0tEOoUEwy9fneLhNTu6Oa2/M1fj7LRvrp5pi/WpCY=; b=ZQgG59nh8sId0s
	C6X7UWz3Gpxu3970ZuQKiWus/2p6uxvhQ+QAHy4aWgX7QhQ6dJe7MKSEOq+rnSDaNqsdQLCmWU9wt
	D6mMwvrnNyNkMIjlinrtJjFyNlVeq2ysOGT055VSACzruZFxEETtYOVPlGLbyXQF9O+rYR3ysqbiK
	/fo=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xY58d-000000003E3-2ELs;
	Mon, 30 Nov 2026 17:26:03 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@blue4.greenie.muc.de>)
 id 1xY58b-000000003Dk-2FsY for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 17:26:01 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=S5tDmZSFFWeNVuqJ9LPXykshTJBx+rTOrePzykjeO7o=; b=UdT2JFkH95srA9xSHVeEI10qaM
 aOA5bXWGElYl3IH34Fq1L8A4orkmK+dkkmk1X1nsxn3k6/cDILyldIaRawpoetaQ+FEQcaQlhwxO2
 9YE032txwg4cZxcdmIgDj32DWGbOGwlHwnaScoBXGbhwhfoEYRdmVm9D6adjBeJaATo4=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=S5tDmZSFFWeNVuqJ9LPXykshTJBx+rTOrePzykjeO7o=; b=VZDRseD+8N2a+Ov29bSiALCmyM
 ceAQIhY68BDZVADjMPcV8bJ64AhvWENW3VYCr8Czh73vYtisB8euKqqUHeHwFeymDbBd64gYOOWah
 lBP1KJTrXIhMyZPnynZA5fwAtzFp7t8+zKRIh1oruaV6JGpBxbKaY77JHCBYIECPWRHk=;
Received: from [193.149.48.129] (helo=blue.greenie.muc.de)
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xY58Z-000000005Xn-3MU5 for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 17:26:01 +0000
Received: from blue.greenie.muc.de (localhost [127.0.0.1])
 by blue.greenie.muc.de (8.18.1/8.18.1) with ESMTP id 6AUHPqB7029884
 for <openvpn-devel@lists.sourceforge.net>; Mon, 30 Nov 2026 18:25:52 +0100
Received: (from gert@localhost)
 by blue.greenie.muc.de (8.18.2/8.18.1/Submit) id 6AUHPqqH029883
 for openvpn-devel@lists.sourceforge.net; Mon, 30 Nov 2026 18:25:52 +0100
From: Gert Doering <gert@greenie.muc.de>
To: openvpn-devel@lists.sourceforge.net
Date: Mon, 30 Nov 2026 18:25:46 +0100
Message-ID: <20261130172552.29874-1-gert@greenie.muc.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <gerrit.1796040564000.I9b0ea680539846b287d5a5b77f981437f7dc7835@gerrit.openvpn.net>
References: <gerrit.1796040564000.I9b0ea680539846b287d5a5b77f981437f7dc7835@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 1.3 (+)
X-Headers-End: 1xY58Z-000000005Xn-3MU5
Subject: [Openvpn-devel] [PATCH v1] auth-pam: keep the text after the last
 match in searchandreplace()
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

The text following the last occurrence of the search string was never
copied, so a name/value like "USERNAME@example.com" was answered with
the bare username.

Copy the rest of the string after the loop and add a test for it.

Change-Id: I9b0ea680539846b287d5a5b77f981437f7dc7835
Signed-off-by: Razvan Cojocaru <razvanc@mailbox.org>
Acked-by: Frank Lichtenheld <frank@lichtenheld.com>
Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2374
---

This change was reviewed on Gerrit and approved by at least one
developer. I request to merge it to master.

Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2374
This mail reflects revision 1 of this Change.

Acked-by according to Gerrit (reflected above):
Frank Lichtenheld <frank@lichtenheld.com>

        
diff --git a/src/plugins/auth-pam/utils.c b/src/plugins/auth-pam/utils.c
index 01cc4de..22c4eea 100644
--- a/src/plugins/auth-pam/utils.c
+++ b/src/plugins/auth-pam/utils.c
@@ -88,6 +88,7 @@
         searching = scratch + searchforlen;
         scratch = strstr(searching, searchfor);
     }
+    memcpy(target, searching, strlen(searching));
     return strdup(temp);
 }
 
diff --git a/tests/unit_tests/plugins/auth-pam/test_search_and_replace.c b/tests/unit_tests/plugins/auth-pam/test_search_and_replace.c
index 89f0642..cee8ebc 100644
--- a/tests/unit_tests/plugins/auth-pam/test_search_and_replace.c
+++ b/tests/unit_tests/plugins/auth-pam/test_search_and_replace.c
@@ -64,6 +64,17 @@
 }
 
 static void
+replace_with_trailing_text__trailing_text_is_kept(void **state)
+{
+    char *replaced = searchandreplace("aXbXcd", "X", "YY");
+
+    assert_non_null(replaced);
+    assert_string_equal("aYYbYYcd", replaced);
+
+    free(replaced);
+}
+
+static void
 pattern_not_found__returns_original(void **state)
 {
     char *replaced = searchandreplace("abc", "X", "Y");
@@ -84,6 +95,7 @@
         cmocka_unit_test(replace_single_char__one_time__match_is_replaced),
         cmocka_unit_test(replace_single_char__multiple_times__match_all_matches_are_replaced),
         cmocka_unit_test(replace_longer_text__multiple_times__match_all_matches_are_replaced),
+        cmocka_unit_test(replace_with_trailing_text__trailing_text_is_kept),
         cmocka_unit_test(pattern_not_found__returns_original),
     };
 


_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
