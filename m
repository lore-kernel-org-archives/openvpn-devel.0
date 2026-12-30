Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BE90606A31F
	for <openvpn-devel@archiver.kernel.org>; Wed, 30 Dec 2026 21:41:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=GzFXkXXr;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=eBLriNpB;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=CgS2Zc9h
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=xs0suv5cTHAlcqiZdTy2NOHvQ6u2j2sLUGpsu7QCqic=; b=GzFXkXXr4zOQkJ
	Rx5T47O3lFhRaqn7vcngQ163zF1ue6xm1WziHNenZNH4l882wMbUXD/VyRQsMEc0R16jl0tD6s5A4
	GFOYlmRrCkvBIbthTNy92tE10piKyszj4pAfFP3hM4Yg8P02JsQGRlXgo7hWhJmJr2kfGtPyaSKPC
	GgM=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xj1QX-0000000036F-0MZh;
	Wed, 30 Dec 2026 21:41:45 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@blue4.greenie.muc.de>)
 id 1xj1QV-00000000368-0itw for openvpn-devel@lists.sourceforge.net;
 Wed, 30 Dec 2026 21:41:43 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=3nDSIlC5dGDtMhdEipXoLsZdsfIJ8QxEJAz5v7kRhoc=; b=eBLriNpBKazRfkrY0sD+XOiXu0
 i6g17l19heX/6nWBulcjGye71mJ8ZGXIHsMWtgAVMKPGBWGwA86ynRujEzJSegyOI98wXcuww38hh
 IRI4ayKr7cDRh4y2oUg11AUpwvXL7AjuEljb3VMy9PMtklfHpM7G2tyj0Kii8HJOAUH8=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=3nDSIlC5dGDtMhdEipXoLsZdsfIJ8QxEJAz5v7kRhoc=; b=CgS2Zc9hVjH9Fg6z4TVh02DavM
 buWXy/RgmM4aYwAGpPl8942xa4QtmebZSUZq/nAz/oV7nRQh/0CjlBwI8WrvHpfg91GuYVE6433jk
 kX4FCiH8TXePsP6tKjA5CI7lY6QSMnMVk0snWCFngq1KFa1k0KRHkOOk+CfGjS6QfwDI=;
Received: from [193.149.48.129] (helo=blue.greenie.muc.de)
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xj1QT-0000000035z-1rWG for openvpn-devel@lists.sourceforge.net;
 Wed, 30 Dec 2026 21:41:43 +0000
Received: from blue.greenie.muc.de (localhost [127.0.0.1])
 by blue.greenie.muc.de (8.18.1/8.18.1) with ESMTP id 6BULfYqc009633
 for <openvpn-devel@lists.sourceforge.net>; Wed, 30 Dec 2026 22:41:34 +0100
Received: (from gert@localhost)
 by blue.greenie.muc.de (8.18.2/8.18.1/Submit) id 6BULfYro009632
 for openvpn-devel@lists.sourceforge.net; Wed, 30 Dec 2026 22:41:34 +0100
From: Gert Doering <gert@greenie.muc.de>
To: openvpn-devel@lists.sourceforge.net
Date: Wed, 30 Dec 2026 22:41:27 +0100
Message-ID: <20261230214133.9597-1-gert@greenie.muc.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <gerrit.1798630336000.Iaecddaa5e7a16e3058f77d8d9417c2caae468168@gerrit.openvpn.net>
References: <gerrit.1798630336000.Iaecddaa5e7a16e3058f77d8d9417c2caae468168@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 1.3 (+)
X-Headers-End: 1xj1QT-0000000035z-1rWG
Subject: [Openvpn-devel] [PATCH v2] tls-crypt-v2: default to force-cookie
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

From: Steffan Karger <steffan@karger.me>

To support tls-crypt-v2 clients that can't resend their wrapped client
key, a UDP server has to create state for the first packet it receives
from such a client. That enables state exhaustion attacks, which the
cookie based handshake was designed to prevent. When we introduced that
handshake in 2.6, we chose to accept older clients by default to not
break existing setups.

By now, all supported releases do support the cookie based handshake. So
switch to the secure default, and require users that still need to
support 2.5 and older clients to explicitly set allow-noncookie, or to
set compat-mode to 2.5.x or lower.

Refused clients will just see their connection attempts time out. To
help admins figure out why, log refused connection attempts at verb 3
instead of verb 7. The connect-freq-initial limit prevents this from
flooding the log.

This only changes the behaviour of UDP servers. TCP servers do not use
the cookie based handshake, and still accept older clients.

Change-Id: Iaecddaa5e7a16e3058f77d8d9417c2caae468168
Signed-off-by: Steffan Karger <steffan@karger.me>
Acked-by: Arne Schwabe <arne-openvpn@rfc2549.org>
Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2511
---

This change was reviewed on Gerrit and approved by at least one
developer. I request to merge it to master.

Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2511
This mail reflects revision 2 of this Change.

Acked-by according to Gerrit (reflected above):
Arne Schwabe <arne-openvpn@rfc2549.org>

        
diff --git a/Changes.md b/Changes.md
index a2f2a69..627a7a4 100644
--- a/Changes.md
+++ b/Changes.md
@@ -57,6 +57,13 @@
   command sources `dns_vars_file`, you can remove that, the variable is no
   longer set.
 
+* **`--tls-crypt-v2` now defaults to `force-cookie`**
+
+  UDP servers using `--tls-crypt-v2` no longer accept tls-crypt-v2 clients that
+  do not support the cookie based handshake, i.e. OpenVPN 2.5 and older. Use
+  `--tls-crypt-v2 keyfile allow-noncookie` or `--compat-mode 2.5.0` if you still
+  need to support such clients.
+
 ## Maintainer-visible changes
 
 - The configure-time option `--enable-debug` is no longer  available
diff --git a/doc/man-sections/generic-options.rst b/doc/man-sections/generic-options.rst
index 17e4372..add4e68 100644
--- a/doc/man-sections/generic-options.rst
+++ b/doc/man-sections/generic-options.rst
@@ -70,6 +70,8 @@
 
   - 2.5.x or lower: ``--allow-compression asym`` is automatically added
     to the configuration if no other compression options are present.
+  - 2.5.x or lower: ``allow-noncookie`` is added to ``--tls-crypt-v2`` when
+    ``force-cookie`` is not explicitly set.
   - 2.4.x or lower: The cipher in ``--cipher`` is appended to
     ``--data-ciphers``.
   - 2.3.x or lower: ``--data-ciphers-fallback`` is automatically added with
diff --git a/doc/man-sections/tls-options.rst b/doc/man-sections/tls-options.rst
index 3aa710c..d2eef26 100644
--- a/doc/man-sections/tls-options.rst
+++ b/doc/man-sections/tls-options.rst
@@ -551,8 +551,9 @@
   clients that support a cookie based stateless three way handshake that
   avoids replay attacks and state exhaustion on the server side (OpenVPN
   2.6 and later). The option :code:`allow-noncookie` explicitly allows
-  older tls-crypt-v2 clients. The default is (currently)
-  :code:`allow-noncookie`.
+  older tls-crypt-v2 clients. The default is :code:`force-cookie` (since
+  OpenVPN 2.8, :code:`allow-noncookie` before that), unless
+  ``--compat-mode`` is set to 2.5.x or lower.
 
 --tls-crypt-v2-verify cmd
   Run command ``cmd`` to verify the metadata of the client-specific
diff --git a/src/openvpn/mudp.c b/src/openvpn/mudp.c
index 783daf0..4a1575a 100644
--- a/src/openvpn/mudp.c
+++ b/src/openvpn/mudp.c
@@ -193,13 +193,13 @@
         {
             /* For tls-crypt-v2 we need to keep the state of the first packet
              * to store the unwrapped key if the client doesn't support resending
-             * the wrapped key. Unless the user specifically disallowed
-             * compatibility with such clients to avoid state exhaustion */
+             * the wrapped key. To avoid state exhaustion, only do so if the
+             * user explicitly allowed such clients */
             if (tas->tls_wrap.opt.flags & CO_FORCE_TLSCRYPTV2_COOKIE)
             {
                 struct gc_arena gc = gc_new();
                 const char *peer = print_link_socket_actual(&m->top.c2.from, &gc);
-                msg(D_MULTI_DEBUG,
+                msg(D_MULTI_LOW,
                     "tls-crypt-v2 force-cookie is enabled, "
                     "ignoring connection attempt from old client (%s)",
                     peer);
diff --git a/src/openvpn/options.c b/src/openvpn/options.c
index 01e48ff..a0b6f72 100644
--- a/src/openvpn/options.c
+++ b/src/openvpn/options.c
@@ -833,6 +833,8 @@
     o->ce.mssfix = 0;
     o->ce.mssfix_default = true;
     o->ce.mssfix_encap = true;
+    o->ce.tls_crypt_v2_force_cookie = true;
+    o->ce.tls_crypt_v2_force_cookie_default = true;
     o->route_default_table_id = NET_ROUTE_TABLE_DEFAULT;
     o->route_delay_window = 30;
     o->resolve_retry_seconds = RESOLV_RETRY_INFINITE;
@@ -2705,6 +2707,12 @@
         append_cipher_to_ncp_list(o, o->ciphername);
     }
 
+    /* Versions < 2.6.0 do not support the tls-crypt-v2 cookie handshake */
+    if (o->ce.tls_crypt_v2_force_cookie_default && need_compatibility_before(o, 20600))
+    {
+        o->ce.tls_crypt_v2_force_cookie = false;
+    }
+
 #ifdef USE_COMP
     /* Compression is deprecated and we do not want to announce support for it
      * by default anymore, additionally DCO breaks with compression.
@@ -7597,10 +7605,12 @@
         if (p[2] && streq(p[2], "force-cookie"))
         {
             options->ce.tls_crypt_v2_force_cookie = true;
+            options->ce.tls_crypt_v2_force_cookie_default = false;
         }
         else if (p[2] && streq(p[2], "allow-noncookie"))
         {
             options->ce.tls_crypt_v2_force_cookie = false;
+            options->ce.tls_crypt_v2_force_cookie_default = false;
         }
         else if (p[2])
         {
diff --git a/src/openvpn/options.h b/src/openvpn/options.h
index 466b79b..994d85f 100644
--- a/src/openvpn/options.h
+++ b/src/openvpn/options.h
@@ -179,6 +179,7 @@
 
     /* Allow only client that support resending the wrapped client key */
     bool tls_crypt_v2_force_cookie;
+    bool tls_crypt_v2_force_cookie_default; /* true if not explicitly set */
 };
 
 struct remote_entry


_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
