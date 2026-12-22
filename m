Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2223D606A31A
	for <openvpn-devel@archiver.kernel.org>; Tue, 22 Dec 2026 22:05:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=fBEKiyFl;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Y5fbajpe;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Zakb0eLb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=fxzg36t5Jxc+PuU4X/2Hc9rHl0WOyIu+GvMpdQG5Q2g=; b=fBEKiyFlQmttPX
	lFYG99Dmdnzf7+5GpDSx7DOteqq30HRKKOfAauNTleyE2PcZnTpoBYaXDeX9tud0C9PgPs2izgyVm
	GS7NP8l4tsDLDvKf+RqRY/C6J0+mPY0FysgFqvP+NtWeGVP3P3nUdhfdX6rTxL4IFn3ITrbmDDgEV
	jQk=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xg7zS-0000000079f-3iGC;
	Tue, 22 Dec 2026 22:05:50 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@blue4.greenie.muc.de>)
 id 1xg7zG-0000000079T-0NJC for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 22:05:38 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Mvja7h22lRunlTN0z2C4C1E+tV/7UYJz4hYml22tAz0=; b=Y5fbajpeZHZynjfPA10DuX9ewR
 ogC239gCjazFrU7E9oDYCz+khfgLXjOrimbflF95SqHiaRid1V0v7R1dyXtW4Ar2Ae2xI1I6I1UD+
 rXdrYbvpJXxu8y26cd5vPEQsgHJh1l7S0nmBvTJBmg1+7Im3/9zUDJOfoJIJOFg660pI=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Mvja7h22lRunlTN0z2C4C1E+tV/7UYJz4hYml22tAz0=; b=Zakb0eLb01J5C+Gsvb0PUT20E2
 W4YZtRdcdc+rDSb9kaQ+AECcM69pLS96de32ds7WWIxOIUVK9VZN5N0TcZYkStBctXsZyhMNOkC1E
 EPQ7CsyJpy1RS5sFlMdFUtvL9lRSEjvAiZQsMRSp8oHNH2pEhhGtM092kr57jivzEzvw=;
Received: from [193.149.48.129] (helo=blue.greenie.muc.de)
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xg7zE-000000001AJ-2Hrs for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 22:05:38 +0000
Received: from blue.greenie.muc.de (localhost [127.0.0.1])
 by blue.greenie.muc.de (8.18.1/8.18.1) with ESMTP id 6BMM5TJ3026108
 for <openvpn-devel@lists.sourceforge.net>; Tue, 22 Dec 2026 23:05:29 +0100
Received: (from gert@localhost)
 by blue.greenie.muc.de (8.18.2/8.18.1/Submit) id 6BMM5TPT026107
 for openvpn-devel@lists.sourceforge.net; Tue, 22 Dec 2026 23:05:29 +0100
From: Gert Doering <gert@greenie.muc.de>
To: openvpn-devel@lists.sourceforge.net
Date: Tue, 22 Dec 2026 23:05:24 +0100
Message-ID: <20261222220529.26086-1-gert@greenie.muc.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <gerrit.1797861053000.Ibefd744058dbda526527005e9e749cd8548bdf53@gerrit.openvpn.net>
References: <gerrit.1797861053000.Ibefd744058dbda526527005e9e749cd8548bdf53@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 1.3 (+)
X-Headers-End: 1xg7zE-000000001AJ-2Hrs
Subject: [Openvpn-devel] [PATCH v3] options_parse: Change index parameter of
 check_push_update_option_flags to size_t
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
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Frank Lichtenheld <frank@lichtenheld.com>

This avoids sign conversion warnings.

Change-Id: Ibefd744058dbda526527005e9e749cd8548bdf53
Signed-off-by: Frank Lichtenheld <frank@lichtenheld.com>
Acked-by: Razvan Cojocaru <razvanc@mailbox.org>
Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2455
---

This change was reviewed on Gerrit and approved by at least one
developer. I request to merge it to master.

Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2455
This mail reflects revision 3 of this Change.

Acked-by according to Gerrit (reflected above):
Razvan Cojocaru <razvanc@mailbox.org>

        
diff --git a/src/openvpn/options_parse.c b/src/openvpn/options_parse.c
index 404f914..e0a8887 100644
--- a/src/openvpn/options_parse.c
+++ b/src/openvpn/options_parse.c
@@ -521,7 +521,7 @@
         CLEAR(p);
         ++line_num;
         uint64_t push_update_option_flags = 0;
-        int i = 0;
+        size_t i = 0;
 
         /* skip leading spaces matching the behaviour of parse_line */
         while (isspace(line[i]))
diff --git a/src/openvpn/options_util.c b/src/openvpn/options_util.c
index 23fdac7..fbf2bed 100644
--- a/src/openvpn/options_util.c
+++ b/src/openvpn/options_util.c
@@ -211,13 +211,8 @@
                                            "route-metric", "topology",
                                            "tun-mtu", "keepalive" };
 
-#if defined(__GNUC__) || defined(__clang__)
-#pragma GCC diagnostic push
-#pragma GCC diagnostic ignored "-Wsign-conversion"
-#endif
-
 bool
-check_push_update_option_flags(char *line, int *i, uint64_t *flags)
+check_push_update_option_flags(char *line, size_t *i, uint64_t *flags)
 {
     *flags = 0;
     bool opt_is_updatable = false;
@@ -278,10 +273,6 @@
     return true;
 }
 
-#if defined(__GNUC__) || defined(__clang__)
-#pragma GCC diagnostic pop
-#endif
-
 bool
 apply_pull_filter(const struct options *o, char *line)
 {
diff --git a/src/openvpn/options_util.h b/src/openvpn/options_util.h
index 5226a6f..e9c037d 100644
--- a/src/openvpn/options_util.h
+++ b/src/openvpn/options_util.h
@@ -112,6 +112,6 @@
  *         - The `line` parameter is empty or `NULL`.
  *         - The `?` flag is absent and the option is not updatable.
  */
-bool check_push_update_option_flags(char *line, int *i, uint64_t *flags);
+bool check_push_update_option_flags(char *line, size_t *i, uint64_t *flags);
 
 #endif /* ifndef OPTIONS_UTIL_H_ */
diff --git a/tests/unit_tests/openvpn/test_push_update_msg.c b/tests/unit_tests/openvpn/test_push_update_msg.c
index a93f916..08e007d 100644
--- a/tests/unit_tests/openvpn/test_push_update_msg.c
+++ b/tests/unit_tests/openvpn/test_push_update_msg.c
@@ -42,7 +42,7 @@
     while (buf_parse(buf, ',', line, sizeof(line)))
     {
         uint64_t push_update_option_flags = 0;
-        int i = 0;
+        size_t i = 0;
 
         if (is_update || options->pull_filter_list)
         {


_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
