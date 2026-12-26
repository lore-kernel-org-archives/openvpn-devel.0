Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44C6B606A31A
	for <openvpn-devel@archiver.kernel.org>; Sat, 26 Dec 2026 06:12:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=HX2Wpm9d;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=EKpE7eAw;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=euduV+c0;
	dkim=neutral header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AMiTYkHZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:Date:To:From:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References:List-Unsubscribe-Post:List-Owner;
	bh=XqkhW6fNRjgFCijsfIcoDXruzlceV6ENH3IpWHZu+jY=; b=HX2Wpm9d0cSUtoNdQw3rpqi1yI
	vCQvYEhdA7hunnzYQm0zyTo3AWfjIMXLaENLvbAPAymrPR+IqGpL/J87F9BA6YS4HHm5o+r8RfZPH
	Gnsr2huzQm8c/4At89jfvCBrjw6dnEQt/v8PAMvnm5KDEeShHM8J8RU5Ob0CDHgkBVJ4=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xhL1D-000000001yD-1rlS;
	Sat, 26 Dec 2026 06:12:39 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gofursp@gmail.com>) id 1xhL16-000000001xV-2ZVM
 for openvpn-devel@lists.sourceforge.net;
 Sat, 26 Dec 2026 06:12:32 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Lbi+wFnn8MQABY5nX+vTqwDwM46cJ8UcBsN+6QmdqTI=; b=EKpE7eAw9q/L9yl6nzSS25d9yo
 J+9UZ/BxSMWVzdTbAREzzOqYZGXHXl9JIE990iMszVF+R0ydDmpvz2JQXaJCEJcvcQrXoQW18JWgH
 RbBWCWFX86Xsu1MXbmDoKKm375/JorfF4y8V/wT3ZifOMl90zOxp0Dq94Sq+5A9YxPSc=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:Cc:To:From
 :Sender:Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Lbi+wFnn8MQABY5nX+vTqwDwM46cJ8UcBsN+6QmdqTI=; b=euduV+c0wSjNNCyFziVRR6zJCc
 lCvprIyVAa7SpUrGxVKxw7gCJg4FYA6R9e0ROlp05IuQ5hgsCt6BSLm98WHAAOQT1WvfLZ1ioW+cl
 BHUQT6WMOH7kwFcyEpyczsQ9lZRr5oSWYyEbdBSQwWTCabNRSXfk0QU1uzNroy0sbeRg=;
Received: from mail-dy1-f181.google.com ([74.125.82.181])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xhL16-000000003Wd-0bGz for openvpn-devel@lists.sourceforge.net;
 Sat, 26 Dec 2026 06:12:32 +0000
Received: by mail-dy1-f181.google.com with SMTP id
 5a478bee46e88-38a456f1491so1964848eec.1
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 25 Dec 2026 22:12:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798265546; x=1798870346; darn=lists.sourceforge.net;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=Lbi+wFnn8MQABY5nX+vTqwDwM46cJ8UcBsN+6QmdqTI=;
 b=AMiTYkHZ6woADkpT3QLs4t/g+/30gldswpqhBat3gYiCXh+arWZLqazR2AXkIzire+
 wyQeHs/HqPwALBESqmGMAtJEPfv0VPNT2KDyE4QVf0IfvVusp4qlgTSZxjpxoIuY/M/w
 wnAYvHGVB82ZuJXjOwuGa1tf1Gxa6KrGps1s+5pRW9abDS0/SlmQOzw8ZM7npdLe9D07
 g2eeXYlAqP47NjGS6D5Rg4yIvSCLG2+fAGQOf6WXJ3E3SiHN5/8q3TLdu22aW8PPrq44
 zzAnywYFQSDEdJXicUMSI2K2wizzBq6n5+v0nrMXV5MWsNFzY9pTku7+DxaCSsb5hldw
 1FWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798265546; x=1798870346;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Lbi+wFnn8MQABY5nX+vTqwDwM46cJ8UcBsN+6QmdqTI=;
 b=eoJceiPS7M9YFc7lrVbZVR21EG7+igDNCI4FgKtKxSW6aa6YlxsJS8CWx1KDPxSdgD
 ZDK8V/K5FMISFvmLGVgsPUBsqFfEBTuAGlsVLBD/kexvRUUgcOdQ4n09/enqh+eCASvM
 pMTcQ9bJci/UVS33U7wx1lPseQFuc94C7ReMiaN21/F51po/CAZTsoNQrbTGmUqOziwU
 IXCYEhKoqIMpJ7gUqj7tiVrftL2oj35NeZdjvQxRet+SsipfJ24aW7WN1jiiy7e8cYVK
 rvEsl4lfVcRvzzAXz7haCe6w3xaYLDIXBQopxTVwmOXvLU1rbza/oIALHYyuM7Kmq99d
 5NkQ==
X-Gm-Message-State: AB4q+uEgJvS/EoHYxcQn1CX9ggNiZA+rHtDmnplKXPg1zQnhwSn8r86D
 bXmM0z4bfyKiEU5+y04ywLJmEcIvapYaw8wNCXrJxVFeIUrdrgwFxMu4b1CMY6cDlag=
X-Gm-Gg: AZFdTZdisOD/mOvhrMzefy7weFGI48BFdcgDPgpX8XxMwfjEWwt1gJqFRX27yEw0Y51
 oFLMyQut4S6gm3KfhihlhiFW0PQqlDwBKUsl+i2erpNv/QjmiTYC7W+EYAQb0JWqBLGNjhyCExJ
 Y7Rrt9qNrsUqg/8Z6BqHTeA+Hp9111Y+jZA700IvieJf+oIWXNatIcoSFP75LHumRVDhTfA0S58
 oEXdzWEH4aFPglPgytvqtEeAJb2aeyk3X8MMnyDp8psKdD9TVOHJukWdimXqqFOvdamH7+O/tck
 2CMx18cjFn2hyLyjDFUzt4LVGDzk6mpQwO6C3lkXFz6EzsUoD+peUNxLt8m008lmtolyCuLGEW+
 prQiOIecLURLg5W/43ugj4nyEmpa2LVciojxbC5UVRfLQmGjP74eskB7DMp4EzaPEqQbcTxUDC3
 dN8CvYCG87kPGALZH5Il0kk/gK71FSmSwwu6HLNoEfgADb7+uDMDUcvog7kQSppXEXir5YDO1nV
 3puAZp2RIt/NPIg8isa5HzwfFMPtYdHDrwiZFHfkDtyyoTcibGy5DMXmjusao7QzP+sdLCw1DMk
 4VYw6112oHjAdZbzzcca3TUJxh/HgO88mE7prCKJ0Yi50bfxOVAW1NLDOtx/Mg==
X-Received: by 2002:a05:7301:4195:b0:38a:5951:97b7 with SMTP id
 5a478bee46e88-38b148088d0mr22029326eec.2.1798265546334; 
 Fri, 25 Dec 2026 22:12:26 -0800 (PST)
Received: from DESKTOP-2P7I3B9 ([125.166.116.70])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d297552bdsm19036038eec.11.2026.12.25.22.12.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Dec 2026 22:12:25 -0800 (PST)
From: gofur <gofursp@gmail.com>
To: openvpn-devel@lists.sourceforge.net
Date: Sat, 26 Dec 2026 13:12:16 +0700
Message-ID: <20261226061216.28405-1-gofursp@gmail.com>
X-Mailer: git-send-email 2.53.0.windows.2
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xhL16-000000003Wd-0bGz
Subject: [Openvpn-devel] [PATCH] platform: reject empty filename and
 non-regular files in ccd path checks
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
Cc: gert@greenie.muc.de, gofur <gofursp@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--client-config-dir with --ccd-exclusive is documented to require, as a
condition of authentication, that a connecting client has a
client-config-dir file. On POSIX that check can pass with no file at
all when the common name is empty.

verify_final_auth_checks() builds the ccd path with
platform_gen_path(dir, cn) and accepts the client when
platform_test_file(path) is true. platform_gen_path() only rejects "."
and "..", so an empty CN produces the path "<ccd-dir>/".
platform_test_file() is a plain fopen(path, "r"), and opening a
directory for reading succeeds on Linux, so the exclusive check passes
and the client is admitted with a pool address and no ccd
configuration. The same applies in multi_client_connect_late_setup(),
where the directory itself is then treated as the ccd file, the
DEFAULT file is never tried, and importing the directory fails
silently.

An empty CN is reachable two ways: a client certificate carrying an
explicitly empty CN value, and username/password authentication
without client certificates and without --username-as-common-name,
where verify_final_auth_checks() forces common_name to "" when it is
NULL. In the second setup --ccd-exclusive is effectively disabled for
every valid user on Linux. Authentication itself is not bypassed; what
is lost is the administrator's ability to revoke a client by removing
its ccd file, which is the point of the option. On Windows the bug
does not trigger because _wfopen() on a directory fails.

Fix both layers:

- platform_gen_path(): reject an empty filename next to the existing
  "." and ".." rejections, so no caller can turn a directory into a
  file path.
- platform_test_file(): stat the path first and only accept regular
  files, then keep the existing fopen() readability check. This also
  stops a FIFO at the ccd path from blocking the server in fopen(),
  which the current code does. Symlinks to regular files still pass,
  since stat follows them. The check uses (st_mode & S_IFMT) == S_IFREG
  via platform_stat(), so it builds the same on Windows.

Tested with a small harness replicating the pristine and patched
platform_gen_path()/platform_test_file() logic against a temporary ccd
directory: empty CN passes the exclusive check before the patch and is
rejected after; a normal CN file passes both; a missing CN is rejected
both; symlink-to-regular passes after; symlink-to-directory and FIFO
are rejected after (the FIFO blocks in fopen() before). 13/13 cases.
Not tested with a full server/client setup.

Signed-off-by: gofur triad <gofursp@gmail.com>
---
 src/openvpn/platform.c | 25 ++++++++++++++++---------
 1 file changed, 16 insertions(+), 9 deletions(-)

diff --git a/src/openvpn/platform.c b/src/openvpn/platform.c
index e76be7b..ee1ca02 100644
--- a/src/openvpn/platform.c
+++ b/src/openvpn/platform.c
@@ -634,7 +634,8 @@ platform_gen_path(const char *directory, const char *filename, struct gc_arena *
 
     const char *safe_filename = string_mod_const(filename, CC_PRINT, CC_PATH_RESERVED, '_', gc);
 
-    if (safe_filename && strcmp(safe_filename, ".") && strcmp(safe_filename, "..")
+    if (safe_filename && safe_filename[0] && strcmp(safe_filename, ".")
+        && strcmp(safe_filename, "..")
 #ifdef _WIN32
         && win_safe_filename(safe_filename)
 #endif
@@ -686,19 +687,25 @@ platform_test_file(const char *filename)
     bool ret = false;
     if (filename)
     {
-        FILE *fp = platform_fopen(filename, "r");
-        if (fp)
+        platform_stat_t st;
+        const int stat_ret = platform_stat(filename, &st);
+        if (stat_ret == 0 && (st.st_mode & S_IFMT) == S_IFREG)
         {
-            fclose(fp);
-            ret = true;
-        }
-        else
-        {
-            if (errno == EACCES)
+            FILE *fp = platform_fopen(filename, "r");
+            if (fp)
+            {
+                fclose(fp);
+                ret = true;
+            }
+            else if (errno == EACCES)
             {
                 msg(M_WARN | M_ERRNO, "Could not access file '%s'", filename);
             }
         }
+        else if (stat_ret != 0 && errno == EACCES)
+        {
+            msg(M_WARN | M_ERRNO, "Could not access file '%s'", filename);
+        }
     }
 
     dmsg(D_TEST_FILE, "TEST FILE '%s' [%d]", filename ? filename : "UNDEF", ret);
-- 
2.53.0.windows.2



_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
