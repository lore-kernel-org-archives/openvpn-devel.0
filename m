Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 129B1606A31A
	for <openvpn-devel@archiver.kernel.org>; Fri, 11 Dec 2026 23:28:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=mM4ujXkt;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=fqU1tsjY;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=KFRXs7SD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=iv1fZry6R/tzZXmtbm5hsPKqYEseyKhI1KsfxkvSu7E=; b=mM4ujXktBpo8tJ
	oTyr6kZ0OYn8mjNQBf86unLjwAA4XiN66GFR70u+/ZBmNF+6pqibl/YCJHaULfVaD58Z+ilsmysxP
	9kBM5sQ5uRSTJxtwlqECMevq8FkwsH+ivRPFP3KR0cLFcTCQqZSaAr1y9sck4j7d6MUrz1tf9FK5/
	C2A=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xcA1q-000000002zt-2SAb;
	Fri, 11 Dec 2026 23:27:54 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@blue4.greenie.muc.de>)
 id 1xcA1p-000000002zm-0IZD for openvpn-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 23:27:53 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=g5eXwDOjtEN2c1rm6NhH92ZOJVJ80f9ttnApPQ/49W4=; b=fqU1tsjY3tZfYSQPliYvPY0YAw
 7f3rE2qE9/E29VfTI39AOzsr/cc+wW88iCTZZ3mDLkhej9vOct2n6duJkCnm51KRPe0O5ipjV2kbg
 V6ei5mDJqEqrywkTZ4y6tMjsVpxNGvZUdLpb+2hr0Rrr0/E1piA/TK6R6IDQ9w1LML0Y=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=g5eXwDOjtEN2c1rm6NhH92ZOJVJ80f9ttnApPQ/49W4=; b=KFRXs7SDX1KTxDb3BlH+Hafva1
 FlnHn/Ym6WEVaqKMolCfW/T3bqYPc8S+CQiiW+wjMciYPK820XtqlSltehCVtj9Db+m8bYFlAm7rA
 3AcqJZ9OmgqwwK/KtOLOgBtskzD7MtF7LC5TVrYfwlT6O9LTBynIJJ1v5i95ItGNushs=;
Received: from [193.149.48.129] (helo=blue.greenie.muc.de)
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xcA1n-000000006zS-3WBe for openvpn-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 23:27:52 +0000
Received: from blue.greenie.muc.de (localhost [127.0.0.1])
 by blue.greenie.muc.de (8.18.1/8.18.1) with ESMTP id 6BBNRipS003977
 for <openvpn-devel@lists.sourceforge.net>; Sat, 12 Dec 2026 00:27:44 +0100
Received: (from gert@localhost)
 by blue.greenie.muc.de (8.18.2/8.18.1/Submit) id 6BBNRimf003976
 for openvpn-devel@lists.sourceforge.net; Sat, 12 Dec 2026 00:27:44 +0100
From: Gert Doering <gert@greenie.muc.de>
To: openvpn-devel@lists.sourceforge.net
Date: Sat, 12 Dec 2026 00:27:39 +0100
Message-ID: <20261211232744.3963-1-gert@greenie.muc.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <gerrit.1797004363000.I8fd3536f0d6559131b1c6e9b18a4dba750bcbb1d@gerrit.openvpn.net>
References: <gerrit.1797004363000.I8fd3536f0d6559131b1c6e9b18a4dba750bcbb1d@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 1.3 (+)
X-Headers-End: 1xcA1n-000000006zS-3WBe
Subject: [Openvpn-devel] [PATCH v2] push: Remove push_options wrapper
 function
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

From: Frank Lichtenheld <frank@lichtenheld.com>

This was a very expensive and complex way to
write string_alloc...

This called make_extended_arg_array with an array
of size 1 (see "!p[2]" in "push" branch in options.c)
which called "make_arg_array(p[0], NULL, gc)" which
called "string_alloc(first, gc)". So we can just
directly call string_alloc and save a lot of
complexity.

This might slightly change behavior for the case
when the string is longer than 255 characters since
that was silently truncated by print_argv before.
It will now survive this step. This is arguably a
bug fix. Other parts of the machinery should complain
(i.e. parse_line).

Change-Id: I8fd3536f0d6559131b1c6e9b18a4dba750bcbb1d
Signed-off-by: Frank Lichtenheld <frank@lichtenheld.com>
Acked-by: Razvan Cojocaru <razvanc@mailbox.org>
Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2422
---

This change was reviewed on Gerrit and approved by at least one
developer. I request to merge it to master.

Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2422
This mail reflects revision 2 of this Change.

Acked-by according to Gerrit (reflected above):
Razvan Cojocaru <razvanc@mailbox.org>

        
diff --git a/src/openvpn/options.c b/src/openvpn/options.c
index f3abd59..23226f0 100644
--- a/src/openvpn/options.c
+++ b/src/openvpn/options.c
@@ -5726,7 +5726,7 @@
     else if (streq(p[0], "push") && p[1] && !p[2])
     {
         VERIFY_PERMISSION(OPT_P_PUSH);
-        push_options(options, &p[1], msglevel, &options->gc);
+        push_option(options, string_alloc(p[1], &options->gc), msglevel);
     }
     else if (streq(p[0], "push-reset") && !p[1])
     {
diff --git a/src/openvpn/push.c b/src/openvpn/push.c
index 274f652..99cf4e0 100644
--- a/src/openvpn/push.c
+++ b/src/openvpn/push.c
@@ -978,14 +978,6 @@
     }
 }
 
-void
-push_options(struct options *o, char **p, msglvl_t msglevel, struct gc_arena *gc)
-{
-    const char **argv = make_extended_arg_array(p, false, gc);
-    const char *opt = print_argv(argv, gc, 0);
-    push_option(o, opt, msglevel);
-}
-
 static bool
 push_option_fmt(struct gc_arena *gc, struct push_list *push_list,
                 msglvl_t msglevel, const char *format, ...)
diff --git a/src/openvpn/push.h b/src/openvpn/push.h
index e08cd66..4c2c637 100644
--- a/src/openvpn/push.h
+++ b/src/openvpn/push.h
@@ -111,8 +111,6 @@
 
 void push_option(struct options *o, const char *opt, msglvl_t msglevel);
 
-void push_options(struct options *o, char **p, msglvl_t msglevel, struct gc_arena *gc);
-
 void push_reset(struct options *o);
 
 void push_remove_option(struct options *o, const char *p);


_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
