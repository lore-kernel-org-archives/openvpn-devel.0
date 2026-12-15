Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBCCD606A31D
	for <openvpn-devel@archiver.kernel.org>; Tue, 15 Dec 2026 20:12:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=XWbjSJht;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=BbSGuvii;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=b7IHAbCY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=tbou+HDGb/4ItBMLEtSwCACPKl2VV8tZH8CQxdCihwg=; b=XWbjSJhtcGLunr
	Wc6NIRTwu+d8Vs+XltLoXD91akTotBkc/QGz0xfo4BENUs9JF3YVFJ+dRmkm9vyXP6ZLtRV8Q66fj
	29uXt59Ssfk5ka+KRhe9l+5RUZ9wkcqftmQtjrF8ECN34dADWbPLE3FrulLTMoVF24BfT+ECjY8Qc
	0QY=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xdYsn-000000005Wg-1upe;
	Tue, 15 Dec 2026 20:12:21 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@blue4.greenie.muc.de>)
 id 1xdYsl-000000005WZ-41q6 for openvpn-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 20:12:19 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Q+75R+8JaUe606CouZ5+V4l5NuV2LrsOg3JP6HqgF9c=; b=BbSGuviigTHNIe1OyFa2ddYvHz
 VT5o0VZRQXhpXVUeNO746bjXx7sDUGOPcLl98HZ6FqE6Seb9uV43cRjEEl+pQ+XK37GkTWQLvOoJj
 rx7x6ExkynbVtPMutw+NdVJYtCIP21hq8as8Uzu2G0xcAwyxRjNn7Gmx2OaD7Fj79Eec=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Q+75R+8JaUe606CouZ5+V4l5NuV2LrsOg3JP6HqgF9c=; b=b7IHAbCYndtdSPemcGs+4YgpOo
 ZjNNwRT0o9kce7/PKZj9SWT7acZQJyXXpdiaNL9CMr5HUaIvY5bw/wy6Hr3623wVzyd/Vil5DCJWh
 jVssuvN75pMiOemKAR0f8vZncmOqa02YUQPL0LU5GGDqeehoXonWZVur8Zpjnw8Vt6YA=;
Received: from [193.149.48.129] (helo=blue.greenie.muc.de)
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xdYsk-000000005gz-16Bh for openvpn-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 20:12:19 +0000
Received: from blue.greenie.muc.de (localhost [127.0.0.1])
 by blue.greenie.muc.de (8.18.1/8.18.1) with ESMTP id 6BFKCBNA009354
 for <openvpn-devel@lists.sourceforge.net>; Tue, 15 Dec 2026 21:12:11 +0100
Received: (from gert@localhost)
 by blue.greenie.muc.de (8.18.2/8.18.1/Submit) id 6BFKCBra009353
 for openvpn-devel@lists.sourceforge.net; Tue, 15 Dec 2026 21:12:11 +0100
From: Gert Doering <gert@greenie.muc.de>
To: openvpn-devel@lists.sourceforge.net
Date: Tue, 15 Dec 2026 21:12:05 +0100
Message-ID: <20261215201211.9328-1-gert@greenie.muc.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <gerrit.1797356194000.I62bbfc749fe3fcc8c1399c9e4efcbc16b07082aa@gerrit.openvpn.net>
References: <gerrit.1797356194000.I62bbfc749fe3fcc8c1399c9e4efcbc16b07082aa@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 1.3 (+)
X-Headers-End: 1xdYsk-000000005gz-16Bh
Subject: [Openvpn-devel] [PATCH v1] openvpn: Avoid sign conversion warnings
 in wmain()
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

From: Frank Lichtenheld <frank@lichtenheld.com>

Nothing to be done but casting here. But add some
error handling which was weirdly missing.

Change-Id: I62bbfc749fe3fcc8c1399c9e4efcbc16b07082aa
Signed-off-by: Frank Lichtenheld <frank@lichtenheld.com>
Acked-by: Razvan Cojocaru <razvanc@mailbox.org>
Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2432
---

This change was reviewed on Gerrit and approved by at least one
developer. I request to merge it to master.

Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2432
This mail reflects revision 1 of this Change.

Acked-by according to Gerrit (reflected above):
Razvan Cojocaru <razvanc@mailbox.org>

        
diff --git a/src/openvpn/openvpn.c b/src/openvpn/openvpn.c
index d9a7c85..94da727 100644
--- a/src/openvpn/openvpn.c
+++ b/src/openvpn/openvpn.c
@@ -352,17 +352,10 @@
 
 #ifdef _WIN32
 
-#if defined(__GNUC__) || defined(__clang__)
-#pragma GCC diagnostic push
-#pragma GCC diagnostic ignored "-Wsign-conversion"
-#endif
-
 int
 wmain(int argc, wchar_t *wargv[])
 {
     char **argv;
-    int ret;
-    int i;
 
     /* Initialize the message output, so that msg() can be used below */
     error_reset();
@@ -393,23 +386,26 @@
         return 1;
     }
 
-    if ((argv = calloc(argc + 1, sizeof(char *))) == NULL)
+    if ((argv = calloc((size_t)argc + 1, sizeof(char *))) == NULL)
     {
         LocalFree(wargv);
         return 1;
     }
 
-    for (i = 0; i < argc; i++)
+    for (int i = 0; i < argc; i++)
     {
-        int n = WideCharToMultiByte(CP_UTF8, 0, wargv[i], -1, NULL, 0, NULL, NULL);
-        argv[i] = malloc(n);
-        WideCharToMultiByte(CP_UTF8, 0, wargv[i], -1, argv[i], n, NULL, NULL);
+        int size = WideCharToMultiByte(CP_UTF8, 0, wargv[i], -1, NULL, 0, NULL, NULL);
+        argv[i] = malloc((size_t)size);
+        if (!WideCharToMultiByte(CP_UTF8, 0, wargv[i], -1, argv[i], size, NULL, NULL))
+        {
+            msg(M_FATAL | M_ERRNO, "Failed to convert command line to UTF-8.");
+        }
     }
     LocalFree(wargv);
 
-    ret = openvpn_main(argc, argv);
+    int ret = openvpn_main(argc, argv);
 
-    for (i = 0; i < argc; i++)
+    for (int i = 0; i < argc; i++)
     {
         free(argv[i]);
     }
@@ -418,10 +414,6 @@
     return ret;
 }
 
-#if defined(__GNUC__) || defined(__clang__)
-#pragma GCC diagnostic pop
-#endif
-
 #else  /* ifdef _WIN32 */
 int
 main(int argc, char *argv[])


_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
