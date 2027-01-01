Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3737A606A31F
	for <openvpn-devel@archiver.kernel.org>; Fri,  1 Jan 2027 18:02:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=F+NNAi5y;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=ZTmlCw7H;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=ExGDTOeo;
	dkim=neutral header.d=f3wireless.com header.i=@f3wireless.com header.a=rsa-sha256 header.s=google header.b=E+zdxNXn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:To:Message-ID:Date:MIME-Version:From:Sender:Reply-To:Cc:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References:List-Unsubscribe-Post:List-Owner;
	bh=XOYg43Ns2Sa8ResjSQlp0LKvlCnzg5874vG6FbmpCds=; b=F+NNAi5ydl+suKUOqPVaTrW4c/
	TaNZQ6aQS7nDbe+WUdAIKE/0DYXLBzyOer8cYfbxq2sK5sMcCLuflDhId4biAHVirntsj2RUt/N8x
	DVGh+Fb1BzF95ZcPo6zKgRhMKdYtwx4qSmnQThArXqFNFkaVUNq4tr4q8WsEsIOzITa8=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xjgx8-000000001KT-3vW9;
	Fri, 01 Jan 2027 18:02:10 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chris@f3wireless.com>) id 1xjgx7-000000001KM-2hYb
 for openvpn-devel@lists.sourceforge.net;
 Fri, 01 Jan 2027 18:02:09 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:To:Subject:Message-ID:Date:
 MIME-Version:From:Sender:Reply-To:Cc:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=4bZtJ+yuRmQz0hkBOSDpxCt+pAdMqB0XJX4ZtvJFHxw=; b=ZTmlCw7HYVNl57WvntcYyoGtnf
 yvT7yF2kxh/TxCtN6C04PLVUKS15QkzLHGNyVpYfN6UhbKifBk/ietUIadV4YiyA7SsWFvTDYnrYk
 CiVus/rDAZH7mN5ioROvSmxPvAKFV4YZt0Sn9m0xvh6AKZJXBHz5lH36NZiK8L8iYCHY=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:To:Subject:Message-ID:Date:MIME-Version:From:Sender:Reply-To
 :Cc:Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=4bZtJ+yuRmQz0hkBOSDpxCt+pAdMqB0XJX4ZtvJFHxw=; b=ExGDTOeoMHmZkz7/h5gwCZkXoA
 Q5DQ5Gtl1ylG5i/bOFETIFRJsfl1caD8I9G8+SJuA6BKc+BmUsoKZ284+qUJ4j1Q/lCBg5aYSU0gB
 9bOE+/GN2L9Y5F0WNgN3mdM0KeBMiuqKHSN4WNP5L5Zl5jlDlAO2d3BD8xEdKHbBR8gI=;
Received: from mail-lf1-f45.google.com ([209.85.167.45])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xjgx7-000000002uI-09aq for openvpn-devel@lists.sourceforge.net;
 Fri, 01 Jan 2027 18:02:09 +0000
Received: by mail-lf1-f45.google.com with SMTP id
 2adb3069b0e04-5c5a63083acso6820304e87.1
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 01 Jan 2027 10:02:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798826522; cv=none;
 d=google.com; s=arc-20260327;
 b=f2CYfLimUcAE34kx8qTuFpleBFP5/fuqQtuSSliASJV7Z2kQCUmFGYcu52KlRUNb2W
 z8axCVMNC7FoXerxfaOAnGvwO/+mDFAXwzQWKZ82FBxZuNY+SHHYXk2YMVjLd8ql9MsW
 cBQpTAocZMTeD2Nbp7dv8Gf9v7orxHZtFSXKkliACzPUih5BS+8+OpZa9g4STscsJBBo
 ZwJ9RAe0jvwT9evXNqa/XCuYwBgy0Lzf2MfkGQEvb2SWuh6zRLMkOI1h3TAGS/4QFXYo
 20hdBj/tAHIkUj3BlxsievQ4RGSOtcdHMPOSq4YyPEg0vKR8mD7lQ2mUOZYyMiT4PFQO
 09dQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=to:subject:message-id:date:mime-version:from:dkim-signature;
 bh=4bZtJ+yuRmQz0hkBOSDpxCt+pAdMqB0XJX4ZtvJFHxw=;
 fh=4NbAC/LsuMLI0S0hprUlLSLCiHwg6SCAifhH718Jh0Q=;
 b=DWXZAVsYbMW3Bs2E6NDtbtX+UO6snlB85HS0CPfNTTJe+9SSCQbt7NOQSGIsT4fDg9
 6dOzt+DASrxNyZ5NhPxoI86iyALfSYkQqVE2FvaDd8X8w2LYYiEBa3rpeK0b54rRsANE
 y9Q9NXOI2wXEQYLnjOorPqi2phx/vAwRsfoICEbJDPVws29VPX69n9w6ztoGu48jKcbL
 j79rdjBbZQGyGLYg5V08grhJ6R6rWdXGJhh2F7ZVpUBLnMBwPkGqpOxYWfr5+J+1K1en
 9hEeEe3IIz0hgOOkVOrqoV3Cd+Qrxhm+vjoMm3VCxC7PT5ikm1Iap5j7iQgDyf1K3hwc
 3GdQ==; darn=lists.sourceforge.net
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=f3wireless.com; s=google; t=1798826522; x=1799431322;
 darn=lists.sourceforge.net; 
 h=content-type:to:subject:message-id:date:mime-version:from:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=4bZtJ+yuRmQz0hkBOSDpxCt+pAdMqB0XJX4ZtvJFHxw=;
 b=E+zdxNXnNLeQPTySB0SzgPIMFhsrf6sN7DY7uMDvFQidcbjmZ0or1t1G+aqXP8FZds
 pyvhWg5T2CC2OilDD2pfAXtEebW6E/M57Xb0IuJDj+tIYY6iU/DAF5AHS3uvrMmA11a2
 RlOld2elcbjXl9i7abC/J29SXnLVncI7TAKy4s8dKTijyceEsMWGndVLCIebFiSEqKpp
 n62tE39nmYDwozw24XDVrY8UqRF05MHNO35PYgb3gGHgAPqY9Ih/bvQRGRBtQhY5trhT
 FF1EKCyudT0gIcCpLJyNf7e/jWv6pcVJauDJY/qjeaBaO0NS1f0MNpsa74GTp8F3cBd5
 +2OQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798826522; x=1799431322;
 h=content-type:to:subject:message-id:date:mime-version:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=4bZtJ+yuRmQz0hkBOSDpxCt+pAdMqB0XJX4ZtvJFHxw=;
 b=EAGZg6h5m+vYvOD2WA6utnQz6RDbTb7rMJn0EIUvkHjAtavYCCkjH84GpeDORcpJOx
 K0TiPGwmSfV7Dsmr8abac4zA4gn2t32z8GtHmy0JiHtY2j2hEMjkcOtJw/Uj8ZpuDSrB
 GMaVClhoAQFk1oEtyHfa8qy82MoR66GA7CxkVhi2qVBHoz9QdbpGa2ziN0mPFygG9BVN
 DEOPqUZRQUZizd8gOiwYq1e2+vqqRFphGnnwcaibzx5TQ0r/wcufnCuRQ5F18GEMjKXJ
 B2GHlaWzFdrJJsPZDmMaedFCnvoDc4qx/XvzTUy4CBTTEOqDnrQPBjxdnGJ83a7ytPKB
 B1jw==
X-Gm-Message-State: AB4q+uH9Xt/dEz9DGVVICb5xp7Dfr9TsditkULAOLlo64KSHHC04iw5H
 Sy3Gh24P8Wr+NSqstfjewVs6EcWkfGNL8onmjK32DpsizXqD6iwIXpsbfiVYaJe7nmYhpf2QmWq
 PPr2s6r9Ig1Cv7ib6Gjxmbz7yYex7MRx54C/3ZYnp3d9nZri+gcEAJVE=
X-Gm-Gg: AZFdTZfKBwqcLZ9lEw+Bi1dph/pZHcj70SrL4kVP/tGKlR8sPcrb3njTa2eeX/PED/Y
 q0zpx8bj4sxJ+hxnEgEF10kS+xNoMNZA83xb6uq5j4KI/tCnUkHGHF2RaCZrVKAqE6qoB7z8R4G
 9S8Ar3cHFfF1NuAe9T4z11EfYdCyrReihdwFPVjUoPFidPJPvzT9Mufeh2XehrxTouutlVxnzTz
 ycsKDi0S8uSH6/vBY9bTyIQFL+Sq87azzthfEnCyqS/2tyT1AY9lrxVdtZiP9pLqu65pDm1TAf1
 Ud6aqwcf1dNL8hZm2iMaQuZd7Ml+3q8GN/i2MqlhWwcVA/d8ObTgp8Pgsb+2c3m0AHUwPXp7Flk
 /j2NIm0T03RNHgJ05r83Xvj0j1icmCP7/BR5/HOXHwd9M2sa0ZGJepSpdfUI3yaXFrbs/4PfdRi
 BkX2E7zoeX0XXRqYxgvcdROwI6sofbXkaYidnOxvMzXQ6wybQNZKEdhL+mcf1vLcqB437maHNG
X-Received: by 2002:a17:906:a49d:b0:c27:420b:7c79 with SMTP id
 a640c23a62f3a-c59ea957a55mr1855785266b.48.1798824624812; Fri, 01 Jan 2027
 09:30:24 -0800 (PST)
Received: from 586030565299 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 1 Jan 2027 12:30:23 -0500
From: Chris Anderson <chris@f3wireless.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 1 Jan 2027 12:30:23 -0500
X-Gm-Features: Aa3M54pAiRC3Ei3aEpLqvolnsXW4u6cxb3OcIFT6sqh_FT8kG4vyDxMguvx1Z-U
Message-ID: <CAHXew1ubAv2mOC1+Ge_WfW6UzRXdjCCRHpZmtdf0Y8ff_1wEPg@mail.gmail.com>
To: openvpn-devel@lists.sourceforge.net
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xjgx7-000000002uI-09aq
Subject: [Openvpn-devel] [PATCH] ssl_openssl: load the OpenSSL config into
 the TLS library context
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
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When the private key is external (--cryptoapicert, --pkcs11-providers,
--management-external-key), load_xkey_provider() creates tls_libctx
and loads the providers of the default library context into it by
name. The OpenSSL configuration file is applied only to the default
context, so the providers in tls_libctx run without the configuration
they were loaded with in the default context.

For the FIPS provider this means none of the settings from
fipsmodule.cnf reach its instance in tls_libctx. With a FIPS-only
configuration (fips and base providers activated, default not), the
FIPS provider instance in tls_libctx keeps its built-in defaults for
the approved-mode checks, and for most of them, such as
tls1-prf-ems-check and drbg-no-trunc-md, the default is off. So the
checks the configuration turns on apply to TLS with a key from a file,
but not to TLS with an external key. For example, a TLS 1.2 handshake
without Extended Master Secret is refused with a key from a file and
completes with an external key.

Load the configuration file into tls_libctx with
CONF_modules_load_file_ex() before copying the providers, with the
flags OPENSSL_init_crypto(OPENSSL_INIT_LOAD_CONFIG) uses for the
default context. As there, a missing file or a failing module is
ignored, unless the configuration sets config_diagnostics.

The default properties of tls_libctx are still set to
"?provider!=ovpn.xkey" afterwards, so a default_properties setting in
the configuration (such as fips=yes) is not applied to tls_libctx.
Applying fips=yes there would exclude ovpn.xkey and break external
keys.

Tested on Windows 10 22H2 and Windows 11 with v2.7.9 plus this
change (MSVC build, OpenSSL 3.6.5) and the OpenSSL 3.5.9 FIPS
provider, installed with fipsinstall -pedantic, under a configuration
that activates only fips and base, with --management-external-key
and with a YubiKey 5 FIPS EC P-256 key through --pkcs11-providers:
- before: the FIPS provider instance in tls_libctx reads 25 of its
  options as 0 and gets no parameters from the configuration; a
  TLS 1.2 handshake without EMS completes
- after: all of its options read 1, as in the default context; the
  same handshake fails with "Provider routines::ems not enabled"
- TLS 1.3, and TLS 1.2 with EMS, connect as before
(The provider options were read with a debug-only patch.)

On Linux (Ubuntu 26.04, gcc 15.2, OpenSSL 3.6.5), master with this
change builds with --enable-werror and make check passes, including
the pkcs11 unit test with SoftHSM2.

Signed-off-by: Chris Anderson <chris@f3wireless.com>
---
 src/openvpn/ssl_openssl.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/src/openvpn/ssl_openssl.c b/src/openvpn/ssl_openssl.c
index 88644c46..c330f499 100644
--- a/src/openvpn/ssl_openssl.c
+++ b/src/openvpn/ssl_openssl.c
@@ -69,6 +69,7 @@
 #define HAVE_OPENSSL_STORE_API
 #include <openssl/ui.h>
 #include <openssl/store.h>
+#include <openssl/conf.h>
 #endif

 #if defined(_MSC_VER) && !defined(_M_ARM64)
@@ -2706,6 +2707,22 @@ load_xkey_provider(void)
         tls_libctx = OSSL_LIB_CTX_new();
         check_malloc_return(tls_libctx);

+        /* Apply the OpenSSL config file that configured the default libctx
+         * (OPENSSL_CONF or the built-in default) to this libctx as well, with
+         * the flags OPENSSL_init_crypto(OPENSSL_INIT_LOAD_CONFIG)
uses. Without
+         * this, providers copied below (e.g. fips) run with no configuration
+         * parameters (such as the fipsmodule.cnf settings) in this libctx.
+         */
+        if (CONF_modules_load_file_ex(tls_libctx, NULL, NULL,
+                                      CONF_MFLAGS_DEFAULT_SECTION
+                                          | CONF_MFLAGS_IGNORE_MISSING_FILE
+                                          | CONF_MFLAGS_IGNORE_RETURN_CODES)
+            <= 0)
+        {
+            crypto_msg(M_FATAL, "failed to load the OpenSSL
configuration into "
+                                "the TLS library context");
+        }
+
         /* Load all providers in default LIBCTX into this libctx.
          * OpenSSL has a child libctx functionality to automate this,
          * but currently that is usable only from within providers.
-- 
2.53.0


_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
