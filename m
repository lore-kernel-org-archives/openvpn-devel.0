Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0AD6606A31A
	for <openvpn-devel@archiver.kernel.org>; Wed, 23 Dec 2026 19:54:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=lE1NMu7c;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=NgFxDUYD;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Bcgil2b1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=BtZ+n0TYOiynLlsUiN/EWcUVpwU6KlwxzSmfLLJRErY=; b=lE1NMu7cmFmV9y
	tKOqnqdu4kzmMmU5ID3qzngM1JfoBmwc0IENnw65fMOHvInZGGMxUSnDiy2J/5VjDeldhSXnd/Fwn
	En26N07WiVNw1uueYpu7zOeIe+VxnuqJXI/HU9EX96iPOgiK/UkdLNal9l7DqcrsJ4Lc8wvgcIT2T
	dEk=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xgSPW-000000002Vq-0O6a;
	Wed, 23 Dec 2026 19:54:06 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@blue4.greenie.muc.de>)
 id 1xgSPU-000000002Vd-366t for openvpn-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 19:54:04 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=QbI26dwDWOIb4MHcXmKWPU42JWEbUjDBsQdvOoyepBQ=; b=NgFxDUYDnfcSdTQAdlH6pnsPGZ
 ddE8f8DmDIC5T71THBe9mcs2E7gurJb2VpdBWbS/+Tl1bXlKFRJ82RNkbfYuXM0hEX25Za0UlSUfy
 NVG0cwf34VBws0WXkK0AKY97UxT+26w1Sh/FEc3HiLHlXcQgLP6w1FuikKLuZdAURUJg=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=QbI26dwDWOIb4MHcXmKWPU42JWEbUjDBsQdvOoyepBQ=; b=Bcgil2b1/YYW6vr9+8PM6EbEXF
 jXNQzRZpwafU6E9Wy6b3yqvYLv8v1CFFNkzcQq806kqcYLOgZP1rviUtvccPEeWEkxDn9hsCZhgY9
 z5j3/+MjYg2IFIuje8FJWxUB7gF4E4ov4xrb4aQK8j+LfLlVFudaaSe3GuzGU6SOu8hM=;
Received: from [193.149.48.129] (helo=blue.greenie.muc.de)
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xgSPT-000000001JF-01wy for openvpn-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 19:54:04 +0000
Received: from blue.greenie.muc.de (localhost [127.0.0.1])
 by blue.greenie.muc.de (8.18.1/8.18.1) with ESMTP id 6BNJruHd019225
 for <openvpn-devel@lists.sourceforge.net>; Wed, 23 Dec 2026 20:53:56 +0100
Received: (from gert@localhost)
 by blue.greenie.muc.de (8.18.2/8.18.1/Submit) id 6BNJruIZ019224
 for openvpn-devel@lists.sourceforge.net; Wed, 23 Dec 2026 20:53:56 +0100
From: Gert Doering <gert@greenie.muc.de>
To: openvpn-devel@lists.sourceforge.net
Date: Wed, 23 Dec 2026 20:53:50 +0100
Message-ID: <20261223195355.19208-1-gert@greenie.muc.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <gerrit.1797643608000.I69b33fb29ea91fa010430de3ae357608fc780ac1@gerrit.openvpn.net>
References: <gerrit.1797643608000.I69b33fb29ea91fa010430de3ae357608fc780ac1@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 1.3 (+)
X-Headers-End: 1xgSPT-000000001JF-01wy
Subject: [Openvpn-devel] [PATCH v5] Keep credential,
 key and config file contents out of stdio buffers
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
X-Spam-Status: No, score=-18.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Hansaem Wi <hansaemw@gmail.com>

fclose() frees the stdio buffer without clearing it, so whatever was read
through it stays in freed memory: the password from an --auth-user-pass
file, the private key passphrase from an --askpass file, key files read
with buffer_read_from_file() (tls-auth, tls-crypt, tls-crypt-v2 and
auth-token keys), and config files, which may contain inline keys and
<auth-user-pass> credentials.

Read key files with a single platform_open() and read() in
buffer_read_from_file(), like buffer_write_file() writes them. The
credential and config file readers parse line by line with fgets(), so
give stdio a buffer on the stack there with setvbuf() and clear it after
fclose(). Reads stay buffered, which matters for read_config_file(): it
also runs on every client connect for --client-config-dir and
--client-connect files. Also clear the password buffer on the stack in
get_user_pass_cr().

Found by scanning freed heap blocks for known secrets: without this change
a client freed a 4 KiB stdio buffer holding the --auth-user-pass password,
one holding the --askpass passphrase, one holding the tls-crypt-v2 client
key and one holding the inline key and credentials of its config, and a
server freed one holding the tls-crypt-v2 server key. With this change,
none.

Assisted-by: Claude Code:claude-opus-5-5
Change-Id: I69b33fb29ea91fa010430de3ae357608fc780ac1
Signed-off-by: Hansaem Wi <hansaemw@gmail.com>
Acked-by: Razvan Cojocaru <razvanc@mailbox.org>
Acked-by: Gert Doering <gert@greenie.muc.de>
Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2448
---

This change was reviewed on Gerrit and approved by at least one
developer. I request to merge it to master.

Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2448
This mail reflects revision 5 of this Change.

Acked-by according to Gerrit (reflected above):
Razvan Cojocaru <razvanc@mailbox.org>
Gert Doering <gert@greenie.muc.de>

        
diff --git a/src/openvpn/buffer.c b/src/openvpn/buffer.c
index 126de0c..a243972 100644
--- a/src/openvpn/buffer.c
+++ b/src/openvpn/buffer.c
@@ -1406,16 +1406,19 @@
         return ret;
     }
 
-    FILE *fp = platform_fopen(filename, "r");
-    if (!fp)
+    /* Used for key files: read() straight into ret instead of going through
+     * stdio, so that no copy of the file is left in a stdio buffer that
+     * fclose() would free without clearing. */
+    int fd = platform_open(filename, O_RDONLY, 0);
+    if (fd == -1)
     {
         return ret;
     }
 
     const size_t size = file_stat.st_size;
     ret = alloc_buf_gc(size + 1, gc); /* space for trailing \0 */
-    size_t read_size = fread(BPTR(&ret), 1, size, fp);
-    if (read_size == 0)
+    const ssize_t read_size = read(fd, BPTR(&ret), (unsigned int)size);
+    if (read_size <= 0)
     {
         free_buf_gc(&ret, gc);
         goto cleanup;
@@ -1424,7 +1427,7 @@
     buf_null_terminate(&ret);
 
 cleanup:
-    fclose(fp);
+    close(fd);
     return ret;
 }
 
diff --git a/src/openvpn/misc.c b/src/openvpn/misc.c
index 3986a31..250ef38 100644
--- a/src/openvpn/misc.c
+++ b/src/openvpn/misc.c
@@ -277,12 +277,17 @@
                  */
                 FILE *fp;
                 char password_buf[USER_PASS_LEN] = { '\0' };
+                char iobuf[1024];
 
                 fp = platform_fopen(auth_file, "r");
                 if (!fp)
                 {
                     msg(M_ERR, "Error opening '%s' auth file: %s", prefix, auth_file);
                 }
+                /* Give stdio our own buffer and clear it after fclose(), so
+                 * that no copy of the credentials is left in a buffer that
+                 * fclose() frees without clearing. */
+                setvbuf(fp, iobuf, _IOFBF, sizeof(iobuf));
 
                 if ((flags & GET_USER_PASS_PASSWORD_ONLY) == 0)
                 {
@@ -323,6 +328,8 @@
                 }
 
                 fclose(fp);
+                secure_memzero(iobuf, sizeof(iobuf));
+                secure_memzero(password_buf, sizeof(password_buf));
 
                 if (!(flags & GET_USER_PASS_PASSWORD_ONLY) && strlen(up->username) == 0)
                 {
diff --git a/src/openvpn/options_parse.c b/src/openvpn/options_parse.c
index 404f914..5cab8b1 100644
--- a/src/openvpn/options_parse.c
+++ b/src/openvpn/options_parse.c
@@ -351,6 +351,7 @@
     FILE *fp;
     char line[OPTION_LINE_SIZE + 1];
     char *p[MAX_PARMS + 1];
+    char iobuf[1024];
 
     ++level;
     if (level <= max_recursive_levels)
@@ -365,6 +366,15 @@
         }
         if (fp)
         {
+            /* The config may contain inline keys and credentials. Give stdio
+             * our own buffer and clear it after fclose(), so that no copy is
+             * left in a buffer that fclose() frees without clearing. This
+             * also runs for every client connect (--client-config-dir), so
+             * keep the reads buffered. */
+            if (fp != stdin)
+            {
+                setvbuf(fp, iobuf, _IOFBF, sizeof(iobuf));
+            }
             int line_num = 0;
             while (fgets(line, sizeof(line), fp))
             {
@@ -396,6 +406,7 @@
             if (fp != stdin)
             {
                 fclose(fp);
+                secure_memzero(iobuf, sizeof(iobuf));
             }
         }
         else


_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
