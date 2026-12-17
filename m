Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 891FB606A31D
	for <openvpn-devel@archiver.kernel.org>; Thu, 17 Dec 2026 13:02:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=KUYjz40k;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=MHyCy2RY;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=JABYokrf;
	dkim=neutral header.d=jrdltd-co-uk.20260707.gappssmtp.com header.i=@jrdltd-co-uk.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=nYugUn9u
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-Id:Date:To:From:Sender:Reply-To:Cc:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References:List-Unsubscribe-Post:List-Owner;
	bh=Df2L9DsBlE/BobqrN6C0NazJGVzBRuzMBsWmx3xS7FY=; b=KUYjz40k7ggWHuv+CMYeYLu7tb
	9sIt7BXqstIh+t42GBL3oxBdcKrMcdCVI0VtDpuKYF33fikyS1POzsWYXyjA2v5Q+lwu59UwCGRjW
	3aO2d9MjzJzCF53LzbtzDk6FB/Xhm3Iue1Gb3g0K6ogxqiS1AfJo4gvCxpaC3PuE8vks=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xeB7q-000000007ZZ-3lZ9;
	Thu, 17 Dec 2026 13:02:26 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <lukasz.przybylik@jrdltd.co.uk>)
 id 1xeB7U-000000007Z4-157R for openvpn-devel@lists.sourceforge.net;
 Thu, 17 Dec 2026 13:02:04 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:Message-Id:
 Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=OAwBGViMvLRGzbBPhDOE46UFBhMFagborUeDs3Z3l6k=; b=MHyCy2RYkUAjvW+D8Lwz5wHSGD
 GEZf8+IVwUZW9YPrTLt2zxSwXGrBwl+VEA85PB2HEg+4NKQX4vZ0SYbnqbhPuX0TCvxzRUAkhm4ef
 qaaaDhodOq4kjM+QmcJbM8Rq4x9Orj2nobB7sX54ZZjhsVyLTcs8T4B37yVO7szkwYtY=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:Message-Id:Date:Subject:To:From:
 Sender:Reply-To:Cc:Content-Type:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=OAwBGViMvLRGzbBPhDOE46UFBhMFagborUeDs3Z3l6k=; b=JABYokrffcb6ToMWIxZBhmhinn
 KEzyHhFgd7M7/ZQXZlCBq0/xXr+CNnrM1b+x6yILfzc+jmWKYWT4WXDh5VHxusuA2fsdcn8Gb4GG3
 usVWAz+tgcPkZAB5n7nGwIqJ/rg8mYHCTUUPRSg+V+Dj7fsaXIAS0dgW9nNwbsqbd0TQ=;
Received: from mail-lf1-f42.google.com ([209.85.167.42])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xeB7L-000000008KV-33Ja for openvpn-devel@lists.sourceforge.net;
 Thu, 17 Dec 2026 13:01:56 +0000
Received: by mail-lf1-f42.google.com with SMTP id
 2adb3069b0e04-5c3a2d841cdso591705e87.2
 for <openvpn-devel@lists.sourceforge.net>;
 Thu, 17 Dec 2026 05:01:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=jrdltd-co-uk.20260707.gappssmtp.com; s=20260707; t=1797512509; x=1798117309;
 darn=lists.sourceforge.net; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=OAwBGViMvLRGzbBPhDOE46UFBhMFagborUeDs3Z3l6k=;
 b=nYugUn9umbFIiUlPn427fz/6aeNCDaygiBf4BPWN8+10k8LnbdzF1IlLpLUZxf4iP9
 4cdr5tbqe9yx+DcV1xiKvHsqOQx42T+YRuwMC0+iWVlFSpyv5Pg36V8l5EQBohYsqcn8
 bnWqMPBPXTd+vSRjR8oQ36bDxO7ZpUDckk7kzLJsvxS40jxrBn4S9/DXrFt47HO+BYC/
 2qCKeRLbeVz5LELBGQzvxL15eVcQt8DX2uwk4UGcSaMEHoBDjQ0w9YlhAp3uvQRTDR++
 ICeUO3VO1OKd3ebytVtc9kn1P+eOo8f+GGBT90zQbuEgsnyZFnCTsMO8Ds8O9C5AXIDB
 G+Ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797512509; x=1798117309;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=OAwBGViMvLRGzbBPhDOE46UFBhMFagborUeDs3Z3l6k=;
 b=vjkVKRR9Afaz4siusNyBCpN8L2OtJ9i4BbN06+7u4YDQDadxLmbnPerLoZrUiBrQvt
 ETLEX7MvF8RscwHGX12jNwABrevncAMKIce1csLYWjONeDnndMC/A/aCWWdlbRV0ZETE
 bFr699khfds8gz78bgQDCByTZeyXRdgUJ3EpBox5EDerZATQ1pmueNPsXF/f1a8idILT
 tspwTnciAMkdqKx4t7gxCFN2Au/94NrDNeUUDxt+DwxvGJEo+7xFtSMWn9oXb5buMduT
 7f5qcUJq3xLppzs44Or0dJfQmZvRxWy/cp0pEdRMyPl93RXPaZ5VQJgEQ+bftFCS51TE
 fznQ==
X-Gm-Message-State: AB4q+uFvUBlafPMkp4mD1gGQNGPmdfiBMV+RaxyY535VA2HHyZjBDSZH
 A3BfQv7s0yLnOpeeqYPv1fLZPaQC5jwuct4fC5QggEBTbkR6AHb8eVm2DRvTFOHubaPzg0mR8e+
 ZI2KCSQ==
X-Gm-Gg: AZFdTZcOoKgRMoE9PqWW8miIq6Z9cMAntKSMpabA5a6xqE5Vv7spZDT14+0aZg3CMZt
 T04HYt2MnikyF6RpQmpaxhPgJ22o7GgjHWWCJwnzPpU9bH5AdZpkgvcseg/9pHviIxfdm89SJ5D
 sWi6kFGFH40NkOt2le9vD8v8x5a1qxu+9pjl7/Raf3jodcDmPkfC7ILAdzK04HubXbSQym4NVCB
 yFisV+mWXPiWTgM5iPw/TCDMgK6IlrJLHZj9Mdmp+dPFbfRWL1htqlL6Obh3kG85KU7XpWHPfZG
 JuiJlocMeKKOEDuo8IdCKC9ZfIqYdoXxjARM99wdYHDLL5bsY5PP8dDGuF8EUK8CIlqF2Ia4ydO
 kEtZApZBUXOpt0skMolhBFr+XlsQZ78ep7neIWshnxH++1DCn5wflHijc1AZbd4MwRz17DZcS0C
 mfm8DT+wBvAJWzIAQEQsXHSt30UnLPC54HwVbUE22gHZ/dKLydwmzHIBljnumCW5beRT22kw7Ai
 lg5Lvl9UxJrB/bnio2ThjhS7Nt65vwvPnnoGyl4LRAmr+72jMQivKCCfJSjCCXstIJ+51RCpLrV
 dUIKzbWTQMKXWIUwC5QPL0eREwlRk38CDRe/XDqE4gHlSK9v3jXtJZTiR2LRUygCUN12iblha+b
 ZveHXAw==
X-Received: by 2002:adf:e18b:0:b0:4d5:a2ed:6764 with SMTP id
 ffacd0b85a97d-4ec1da7d6f7mr3059778f8f.46.1797509432262; 
 Thu, 17 Dec 2026 04:10:32 -0800 (PST)
Received: from worker.. (haq18.internetdsl.tpnet.pl. [79.187.16.18])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ec1eaea34bsm3976644f8f.21.2026.12.17.04.10.31
 for <openvpn-devel@lists.sourceforge.net>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 04:10:31 -0800 (PST)
From: Lukasz <lukasz.przybylik@jrdltd.co.uk>
To: openvpn-devel@lists.sourceforge.net
Date: Thu, 17 Dec 2026 12:10:28 +0000
Message-Id: <20261217121028.2008387-1-lukasz.przybylik@jrdltd.co.uk>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xeB7L-000000008KV-33Ja
Subject: [Openvpn-devel] [PATCH] Allow reading the PKCS#11 token PIN from a
 file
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
X-Spam-Status: No, score=-23.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Unattended clients cannot always answer an interactive PIN prompt.
Add --pkcs11-pin file so a client can read the PIN at initialization
and supply it when the PKCS#11 provider requests it.

Check file access with the same private-file checks as --askpass.
Keep the interactive prompt when no PIN file is configured.

This continues the work discussed in OpenVPN/openvpn#130.
Related: https://github.com/OpenVPN/openvpn/issues/452
Related: https://github.com/OpenVPN/openvpn/pull/630
PR: https://github.com/OpenVPN/openvpn/pull/740

Signed-off-by: Lukasz <lukasz.przybylik@jrdltd.co.uk>
---
 doc/man-sections/pkcs11-options.rst    | 12 ++++
 src/openvpn/check_file_access.c        |  4 ++
 src/openvpn/init.c                     |  2 +-
 src/openvpn/options.c                  | 13 ++++
 src/openvpn/options.h                  |  1 +
 src/openvpn/pkcs11.c                   | 93 ++++++++++++++++++++++----
 src/openvpn/pkcs11.h                   |  3 +-
 tests/unit_tests/openvpn/test_pkcs11.c |  2 +-
 8 files changed, 114 insertions(+), 16 deletions(-)

diff --git a/doc/man-sections/pkcs11-options.rst b/doc/man-sections/pkcs11-options.rst
index dfc27af3..66a66a7a 100644
--- a/doc/man-sections/pkcs11-options.rst
+++ b/doc/man-sections/pkcs11-options.rst
@@ -83,3 +83,15 @@ PKCS#11 / SmartCard options
 
   ``--verb`` option can be used BEFORE this option to produce debugging
   information.
+
+--pkcs11-pin pin
+  Specify the file with the PIN for the PKCS#11 token.
+
+  Valid syntax:
+  ::
+
+     pkcs11-pin file.txt
+
+  If the PIN is specified from file, the file should contain only the PIN,
+  without any additional characters.
+  When ``--pkcs11-pin`` is not specified, the user will be prompted to enter the PIN.
diff --git a/src/openvpn/check_file_access.c b/src/openvpn/check_file_access.c
index be9b4b28..9fb61d99 100644
--- a/src/openvpn/check_file_access.c
+++ b/src/openvpn/check_file_access.c
@@ -315,6 +315,10 @@ options_postprocess_filechecks(struct options *options)
     /* ** Password files ** */
     errs |= check_file_access(CHKACC_FILE | CHKACC_ACPTSTDIN | CHKACC_PRIVATE,
                               options->key_pass_file, R_OK, "--askpass");
+#ifdef ENABLE_PKCS11
+    errs |= check_file_access(CHKACC_FILE | CHKACC_ACPTSTDIN | CHKACC_PRIVATE,
+                              options->pkcs11_pin_file, R_OK, "--pkcs11-pin");
+#endif
 #ifdef ENABLE_MANAGEMENT
     errs |=
         check_file_access(CHKACC_FILE | CHKACC_ACPTSTDIN | CHKACC_PRIVATE,
diff --git a/src/openvpn/init.c b/src/openvpn/init.c
index 49fcaf63..d403cab2 100644
--- a/src/openvpn/init.c
+++ b/src/openvpn/init.c
@@ -751,7 +751,7 @@ context_init_1(struct context *c)
     if (c->first_time)
     {
         int i;
-        pkcs11_initialize(true, c->options.pkcs11_pin_cache_period);
+        pkcs11_initialize(true, c->options.pkcs11_pin_cache_period, c->options.pkcs11_pin_file);
         for (i = 0; i < MAX_PARMS && c->options.pkcs11_providers[i] != NULL; i++)
         {
             pkcs11_addProvider(
diff --git a/src/openvpn/options.c b/src/openvpn/options.c
index 05583c67..c1332969 100644
--- a/src/openvpn/options.c
+++ b/src/openvpn/options.c
@@ -697,6 +697,7 @@ static const char usage_message[] =
     "                                  cache until token is removed.\n"
     "--pkcs11-id-management          : Acquire identity from management interface.\n"
     "--pkcs11-id serialized-id 'id'  : Identity to use, get using standalone --show-pkcs11-ids\n"
+    "--pkcs11-pin file               : File containing the PIN for the PKCS#11 token.\n"
 #endif /* ENABLE_PKCS11 */
     "\n"
     "SSL Library information:\n"
@@ -7701,6 +7702,18 @@ add_option(struct options *options, char *p[], bool is_inline, const char *file,
         VERIFY_PERMISSION(OPT_P_GENERAL);
         options->pkcs11_id_management = true;
     }
+    else if (streq(p[0], "pkcs11-pin") && p[1] && !p[2])
+    {
+        VERIFY_PERMISSION(OPT_P_GENERAL);
+        if (p[1])
+        {
+            options->pkcs11_pin_file = p[1];
+        }
+        else
+        {
+            options->pkcs11_pin_file = NULL;
+        }
+    }
 #endif /* ifdef ENABLE_PKCS11 */
     else if (streq(p[0], "rmtun") && !p[1])
     {
diff --git a/src/openvpn/options.h b/src/openvpn/options.h
index 0112c5fb..d0c695ad 100644
--- a/src/openvpn/options.h
+++ b/src/openvpn/options.h
@@ -633,6 +633,7 @@ struct options
     int pkcs11_pin_cache_period;
     const char *pkcs11_id;
     bool pkcs11_id_management;
+    const char *pkcs11_pin_file;
 #endif
 
 #ifdef ENABLE_CRYPTOAPI
diff --git a/src/openvpn/pkcs11.c b/src/openvpn/pkcs11.c
index 36102241..07a1900f 100644
--- a/src/openvpn/pkcs11.c
+++ b/src/openvpn/pkcs11.c
@@ -39,6 +39,16 @@
 #include "console.h"
 #include "pkcs11_backend.h"
 
+
+struct pkcs11_context
+{
+    int nPINCachePeriod;
+    struct user_pass token_pass;
+    const char *pin_file;
+};
+
+static struct pkcs11_context pkcs11_ctx; /* GLOBAL */
+
 static time_t
 __mytime(void)
 {
@@ -172,6 +182,41 @@ _pkcs11_openvpn_log(void *const global_data, unsigned flags, const char *const s
     msg(_pkcs11_msg_pkcs112openvpn(flags), "%s", Buffer);
 }
 
+
+static PKCS11H_BOOL
+pkcs11_password_setup(
+    const char *pkcs11_pin_file,
+    struct user_pass *token_pass)
+{
+    if (!token_pass)
+    {
+        return false;
+    }
+    if (pkcs11_pin_file)
+    {
+        msg(M_INFO, "pkcs11_password_setup - pkcs11_pin_file='%s'", pkcs11_pin_file);
+    }
+    else
+    {
+        /* If pin file is not provided, clear the token_pass and continue */
+        CLEAR(token_pass);
+        return true;
+    }
+    token_pass->defined = false;
+    token_pass->nocache = true;
+
+    if (!strlen(token_pass->password))
+    {
+        get_user_pass(
+            token_pass,
+            pkcs11_pin_file,
+            UP_TYPE_PRIVATE_KEY,
+            GET_USER_PASS_MANAGEMENT | GET_USER_PASS_PASSWORD_ONLY);
+    }
+
+    return true;
+}
+
 static PKCS11H_BOOL
 _pkcs11_openvpn_token_prompt(void *const global_data, void *const user_data,
                              const pkcs11h_token_id_t token, const unsigned retry)
@@ -206,11 +251,15 @@ _pkcs11_openvpn_pin_prompt(void *const global_data, void *const user_data,
                            const pkcs11h_token_id_t token, const unsigned retry, char *const pin,
                            const size_t pin_max)
 {
-    struct user_pass token_pass;
     char prompt[1024];
-    CLEAR(token_pass);
+    struct pkcs11_context *ctx = NULL;
+
+    if (!global_data)
+    {
+        return false;
+    }
+    ctx = (struct pkcs11_context *)global_data;
 
-    (void)global_data;
     (void)user_data;
     (void)retry;
 
@@ -218,19 +267,23 @@ _pkcs11_openvpn_pin_prompt(void *const global_data, void *const user_data,
 
     snprintf(prompt, sizeof(prompt), "%s token", token->label);
 
-    token_pass.defined = false;
-    token_pass.nocache = true;
+    ctx->token_pass.defined = false;
+    ctx->token_pass.nocache = true;
 
-    if (!get_user_pass(&token_pass, NULL, prompt,
-                       GET_USER_PASS_MANAGEMENT | GET_USER_PASS_PASSWORD_ONLY
-                           | GET_USER_PASS_NOFATAL))
+    if (
+        !strlen(ctx->token_pass.password)
+        && !get_user_pass(
+            &ctx->token_pass,
+            NULL,
+            prompt,
+            GET_USER_PASS_MANAGEMENT | GET_USER_PASS_PASSWORD_ONLY | GET_USER_PASS_NOFATAL))
     {
         return false;
     }
     else
     {
-        strlcpy(pin, token_pass.password, pin_max);
-        purge_user_pass(&token_pass, true);
+        strlcpy(pin, ctx->token_pass.password, pin_max);
+        purge_user_pass(&ctx->token_pass, true);
 
         if (strlen(pin) == 0)
         {
@@ -244,12 +297,26 @@ _pkcs11_openvpn_pin_prompt(void *const global_data, void *const user_data,
 }
 
 bool
-pkcs11_initialize(const bool protected_auth, const int nPINCachePeriod)
+pkcs11_initialize(const bool protected_auth, const int nPINCachePeriod,
+                  const char *pin_file)
 {
     CK_RV rv = CKR_FUNCTION_FAILED;
+    pkcs11_ctx.nPINCachePeriod = nPINCachePeriod;
 
     dmsg(D_PKCS11_DEBUG, "PKCS#11: pkcs11_initialize - entered");
 
+    if (!pkcs11_password_setup(pin_file, &pkcs11_ctx.token_pass))
+    {
+        msg(M_FATAL, "PKCS#11: Cannot initialize pkcs11 password");
+        return false;
+    }
+
+    if (!pkcs11_password_setup(pin_file, &pkcs11_ctx.token_pass))
+    {
+        msg(M_FATAL, "PKCS#11: Cannot initialize pkcs11 password");
+        return false;
+    }
+
     if ((rv = pkcs11h_engine_setSystem(&s_pkcs11h_sys_engine)) != CKR_OK)
     {
         msg(M_FATAL, "PKCS#11: Cannot initialize system engine %ld-'%s'", rv,
@@ -277,13 +344,13 @@ pkcs11_initialize(const bool protected_auth, const int nPINCachePeriod)
         goto cleanup;
     }
 
-    if ((rv = pkcs11h_setTokenPromptHook(_pkcs11_openvpn_token_prompt, NULL)) != CKR_OK)
+    if ((rv = pkcs11h_setTokenPromptHook(_pkcs11_openvpn_token_prompt, &pkcs11_ctx)) != CKR_OK)
     {
         msg(M_FATAL, "PKCS#11: Cannot set hooks %ld-'%s'", rv, pkcs11h_getMessage(rv));
         goto cleanup;
     }
 
-    if ((rv = pkcs11h_setPINPromptHook(_pkcs11_openvpn_pin_prompt, NULL)) != CKR_OK)
+    if ((rv = pkcs11h_setPINPromptHook(_pkcs11_openvpn_pin_prompt, &pkcs11_ctx)) != CKR_OK)
     {
         msg(M_FATAL, "PKCS#11: Cannot set hooks %ld-'%s'", rv, pkcs11h_getMessage(rv));
         goto cleanup;
diff --git a/src/openvpn/pkcs11.h b/src/openvpn/pkcs11.h
index 3ce37031..66737224 100644
--- a/src/openvpn/pkcs11.h
+++ b/src/openvpn/pkcs11.h
@@ -27,7 +27,8 @@
 
 #include "ssl_common.h"
 
-bool pkcs11_initialize(const bool fProtectedAuthentication, const int nPINCachePeriod);
+bool pkcs11_initialize(const bool fProtectedAuthentication, const int nPINCachePeriod,
+                       const char *pin_file);
 
 void pkcs11_terminate(void);
 
diff --git a/tests/unit_tests/openvpn/test_pkcs11.c b/tests/unit_tests/openvpn/test_pkcs11.c
index c6b02807..de27d067 100644
--- a/tests/unit_tests/openvpn/test_pkcs11.c
+++ b/tests/unit_tests/openvpn/test_pkcs11.c
@@ -323,7 +323,7 @@ setup_pkcs11(void **state)
     /* set default propq as we do in ssl_openssl.c */
     EVP_set_default_properties(tls_libctx, "?provider!=ovpn.xkey");
 #endif
-    pkcs11_initialize(true, 60); /* protected auth enabled, pin-cache = 60s */
+    pkcs11_initialize(true, 60, NULL); /* protected auth enabled, pin-cache = 60s, pin_file = NULL */
     pkcs11_addProvider(SOFTHSM2_MODULE_PATH, false, 0, false);
     return 0;
 }
-- 
2.34.1



_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
