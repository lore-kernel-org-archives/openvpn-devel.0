Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7C58606A31A
	for <openvpn-devel@archiver.kernel.org>; Fri, 25 Dec 2026 09:45:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=iM6BoX1P;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=TevqJPea;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=b0kJbxMq;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=KEnHyzvm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=dFff/lrqIvXoZex491nLLQpyqTm+nsaEVpo5B3j/F+E=; b=iM6BoX1PbIU68poXOsZC8hHBla
	QrCEYUnTEfhupTlglHv+yMQYX/VOGq+EeloO4DhIoLb3BstXCvNY606xfDqDJAfz5+JIzUPmqa22w
	mZRWjaiOPsqVbwLnsDKj0vlbN4oZhFxZQE2YX34XXfZY8yrxwuglV8CSic8eVC3I2qQg=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xh1r9-000000006el-2Pdj;
	Fri, 25 Dec 2026 09:44:59 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xh1r8-000000006ee-2G3w
 for openvpn-devel@lists.sourceforge.net;
 Fri, 25 Dec 2026 09:44:58 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=kqw0r2GUX47XquX0AJiLeUwKPSE3pjzmG6CkD10oXwA=; b=TevqJPeaksI5HdNFBzMaGUiphR
 wSTceGhDzgg4NPM0PuomJR1Z8KXklwXC5KcrLWcutGx32ZJHQq+EZnXrYMPcTuyyhQg8VQICdiYOz
 pKjNU4TCSjEzOASjmPyswnPI/0Q/CBYpAvcLxnuSWsMdXsKtCdYYM8pzHuQ6zc/gz/rM=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=kqw0r2GUX47XquX0AJiLeUwKPSE3pjzmG6CkD10oXwA=; b=b0kJbxMqUOOliR74ee7LFuK+Hp
 PbMTNDbt9oNNshW4MBF1t2i0bKlYXH39WTvhUjQ9Bc5KNwfOIr40J4NjKMTOlr5G1ltC7Z5qbv0Hn
 01D0S/HBXEKzTkzu8ZvT9lGBosezcP4MBxy1AqSiIQ0+hNpyNeQKclG6YhezU0A9Skow=;
Received: from mail-wr1-f43.google.com ([209.85.221.43])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xh1r6-000000005GB-1fq6 for openvpn-devel@lists.sourceforge.net;
 Fri, 25 Dec 2026 09:44:58 +0000
Received: by mail-wr1-f43.google.com with SMTP id
 ffacd0b85a97d-4f151f8c807so973641f8f.3
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 25 Dec 2026 01:44:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798191890; x=1798796690; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=kqw0r2GUX47XquX0AJiLeUwKPSE3pjzmG6CkD10oXwA=;
 b=KEnHyzvmSuRJE8Gng7V/QNCPv5Dh0KLqDbmnCjpFpAyw1nl/4jLw6FSOZPdEYlX3W9
 5GOaifK24wKIyyGjzFbNJsLBCQg/c/XpXbDisQysz4Szz9w802dtXDzxsbTTvKmuroba
 VJevs4dxWXoYddkdKVFsh3EpIgRi6hUX0ytBFQO2wcQCEtJl0VodmuPgzPE9Vhp7kK9/
 9z9pPAqy7dm5S9qpp5TG9ok6vqLwR6yjrr1XYM9X6L80qGu23+QQnhFmszNp+U54AY4R
 GgP/8o5/bLCQubLY2pEReYK1d3fu5TrMSh/v0rYgM7wWYXkP8KLt1KzDU4BchJSUW21T
 6/DQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798191890; x=1798796690;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=kqw0r2GUX47XquX0AJiLeUwKPSE3pjzmG6CkD10oXwA=;
 b=fPnzJpo9An9zFH7g/8RjJGjyTHmzQMPuaddPe7wUjcVlqy0APex6m48m0zDYFehsWR
 CZ5PnQeaXg1IfhIabnc7zK0/bJdNXnVE6Kl+jOsgXWc8zCbizfxdSnBtxtWYCZh9MOhg
 nUoRkNPPZcqGFOOUm0tJaKm7/XcEefsx4dZQcbRLNhkqCHzZBz7lSMrHukD4bY3eZcuo
 jHtmU4aKLPefUTv/NG1hD+W6XcnejKYVZncVCf9E7wgeBRCDrNecCu6H3M6CW0oRrpnI
 81ThcDycR3x/rSZtwIbbiRSh8krcxIRPS3rtwUlxXpIK+5kSqGrtD55TPMVlDgguTE24
 EAqw==
X-Gm-Message-State: AB4q+uHFYy5gwNTq3cc9qzqzvABU+IXuRBuibpVheZytBYhyhh4khKGj
 qwNWKWFGenWICtlpLW5znt7FANkArvvlC4eYF4USenfbrX43AYkNJXupagjQz7UhnHvoDriagKE
 NLCMmscX77GRtyiyOx7Z0oKd5zf4tMdZ58w+CD87pv/qXRriQmTEbc4U1UiUO3oJd/jEikFDCQG
 fgNLcUfg==
X-Gm-Gg: AZFdTZcODgZp1sSzTkkdIlI2gQDvZwTSmV7GC6/NqS6//L5T1eYeXusPPqtbJFU0QWu
 4XyRtOsA3dvEEG7o9HUPHWlcofVjBjJMCuDeOLcpe0am24eLsruSYisOmQYaL3T+g0RpOpnKPTj
 rtntVD7rRbFjQo00yidjJrfM7geg6Ciw8bayxsHcI/SaG6P66At4qMnEDZ7BPBDa313G4Pu3XWd
 jdFxBBjvUJOLv/ZdsFn+/XtM+Zzu6UR6x2NalY/YZ42uj6p3iE7ojKX8ghJXQ29EZ0WsSLywfsf
 TpNmrmjtKw1KDaUHJs+LT6meuUumTO8J/iTpGXkfo2cUacvySxHjX6wmulPa2ecJceFLd/qPNWr
 hd58lpWw0C1D9POKE52tn9gY27/2PwTRGKVoSJSlyq6UY4FBwr9JtmRZpz6KC8qQhTHcntJYoqn
 0zoHPmwLJpnodlAMNJ7NJAVNbAss+2cE/BzmLcI3DJRFaLPyOkrNhAh6z28O9AGdVqTZpJ3HRma
 6+feIfgfzFGsBkPlqTaRShOdpIl7OsPnQI7o9jwAUKjPDcTqJPV17EK+ZKQZgVEv4WNC067EMnH
 LbQrDfzV/tQ7+XEuH3NBv7JtM++NuArriqr8o4pGGqVx7/IPQbXRik+GqZLMPGpt9gSnDVfzgo4
 cBD+Ki8oMuJomk40If1Dg0GRp5G+BBH9pGoH+GYhONMFPtl9ig3IkKXXnGXxnckB7MtDcDvzMLA
 Rc+nYX5USpHs7AyKCSqE5wd8ie76VXSyC6pXoAew==
X-Received: by 2002:a05:6000:2011:b0:4e3:a4e:4370 with SMTP id
 ffacd0b85a97d-4f00deea025mr18752138f8f.34.1798191889521; 
 Fri, 25 Dec 2026 01:44:49 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f14e68a588sm10794558f8f.5.2026.12.25.01.44.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Dec 2026 01:44:49 -0800 (PST)
X-Google-Original-From: "Nexory (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 25 Dec 2026 09:44:48 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I738088e6f36e8d0aa455a10f44e9957b1cbee527
X-Gerrit-Change-Number: 2477
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2477?usp=email>
X-Gerrit-Commit: 3dbce28a5296eb2411c2e7870c11146e956673c0
References: <gerrit.1798191887000.I738088e6f36e8d0aa455a10f44e9957b1cbee527@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4MTkxODg3MDAwLkk3MzgwODhlNmYzNmU4ZDBhYTQ1NWExMGY0NGU5OTU3YjFjYmVlNTI3QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <cc3f7cacc932b997e6bbe5114d821a61195d576b-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xh1r6-000000005GB-1fq6
Subject: [Openvpn-devel] [L] Change in openvpn[master]: ssl_mbedtls: support
 --tls-ciphersuites
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Nexory \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: NexoryOSS@gmail.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Nexory \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============6981725314103825848=="
X-Spam-Status: No, score=-14.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,
	SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============6981725314103825848==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="Krjw4dwSLkc="; charset=UTF-8

--Krjw4dwSLkc=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2477?usp=3Demail

to review the following change=2E
=


Change subject: ssl_mbedtls: support --tls-ciphersuites
=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

ssl_mbedtls: support --tls-c=
iphersuites

With Mbed TLS, --tls-ciphersuites is ignored with a warning, s=
o a
connection can use a TLS 1=2E3 cipher suite that is not in the list=2E
=
--tls-cipher replaces the library's list for all TLS versions, so if it
onl=
y has TLS 1=2E2 cipher suites, the TLS 1=2E3 handshake fails=2E

Put the ci=
pher suites from both options into the single list that Mbed
TLS uses, and =
keep the library's TLS 1=2E3 defaults if neither option has
a TLS 1=2E3 cip=
her suite=2E TLS 1=2E3 cipher suites in --tls-cipher still
work, as that wa=
s the only way to restrict them=2E If a list has no valid
cipher suite, exi=
t with an error like the OpenSSL backend does=2E

Add a unit test=2E It fai=
ls with Mbed TLS without this change and also
passes with OpenSSL=2E

Chang=
e-Id: I738088e6f36e8d0aa455a10f44e9957b1cbee527
Signed-off-by: Nexory <St4y=
l3r30@hotmail=2Ede>
---
M Changes=2Emd
M doc/man-sections/tls-options=2Erst=

M src/openvpn/ssl_mbedtls=2Ec
M tests/unit_tests/openvpn/test_ssl=2Ec
4 fi=
les changed, 221 insertions(+), 34 deletions(-)



  git pull ssh://gerrit=
=2Eopenvpn=2Enet:29418/openvpn refs/changes/77/2477/1

diff --git a/Changes=
=2Emd b/Changes=2Emd
index a2f2a69=2E=2Ed4088d2 100644
--- a/Changes=2Emd
+=
++ b/Changes=2Emd
@@ -57,6 +57,14 @@
   command sources `dns_vars_file`, yo=
u can remove that, the variable is no
   longer set=2E
 
+* **`--tls-cipher=
suites` now works with Mbed TLS**
+
+  OpenVPN built with Mbed TLS used to =
ignore this option with a warning=2E The
+  option now restricts the TLS 1=
=2E3 cipher suites=2E `--tls-cipher` without TLS 1=2E3
+  cipher suites no =
longer disables TLS 1=2E3, use `--tls-version-max 1=2E2` for that=2E
+  If =
none of the cipher suites given to one of these options is known to Mbed
+ =
 TLS, OpenVPN now exits with an error=2E
+
 ## Maintainer-visible changes
 =

 - The configure-time option `--enable-debug` is no longer  available
diff=
 --git a/doc/man-sections/tls-options=2Erst b/doc/man-sections/tls-options=
=2Erst
index 3aa710c=2E=2Ee985ffd 100644
--- a/doc/man-sections/tls-options=
=2Erst
+++ b/doc/man-sections/tls-options=2Erst
@@ -461,7 +461,9 @@
   Open=
SSL and/or mbed TLS documentation for details on the cipher list
   interpr=
etation=2E
 
-  For OpenSSL, the ``--tls-cipher`` option is used for TLS 1=
=2E2 and below=2E
+  The ``--tls-cipher`` option is used for TLS 1=2E2 and =
below=2E With mbed TLS,
+  the list can also contain TLS 1=2E3 cipher suite=
s under their mbed TLS names,
+  which are used unless ``--tls-ciphersuites=
`` is set=2E
 
   Use ``--show-tls`` to see a list of TLS ciphers supported=
 by your crypto
   library=2E
@@ -472,8 +474,8 @@
   using OpenSSL=2E
 
 --=
tls-ciphersuites l
-  Same as ``--tls-cipher`` but for TLS 1=2E3 and up=2E =
mbed TLS has no
-  TLS 1=2E3 support yet and only the ``--tls-cipher`` sett=
ing is used=2E
+  Same as ``--tls-cipher`` but for TLS 1=2E3 and up=2E The =
IANA names, e=2Eg=2E
+  :code:`TLS_AES_256_GCM_SHA384`, work with both Open=
SSL and mbed TLS=2E
 
   The default for ``--tls-ciphersuites`` is to use t=
he crypto library's
   default=2E
diff --git a/src/openvpn/ssl_mbedtls=2Ec =
b/src/openvpn/ssl_mbedtls=2Ec
index b679fb7=2E=2E71469df 100644
--- a/src/o=
penvpn/ssl_mbedtls=2Ec
+++ b/src/openvpn/ssl_mbedtls=2Ec
@@ -163,6 +163,9 @=
@
     return true;
 }
 
+/* Prefix of all TLS 1=2E3 cipher suite names in =
Mbed TLS */
+#define TLS13_CIPHER_PREFIX "TLS1-3-"
+
 static const char *
 =
tls_translate_cipher_name(const char *cipher_name)
 {
@@ -184,6 +187,100 @@=

     return pair->iana_name;
 }
 
+/**
+ * Translate the IANA name of a TL=
S 1=2E3 cipher suite, e=2Eg=2E TLS_AES_128_GCM_SHA256,
+ * to the name used=
 by Mbed TLS, e=2Eg=2E TLS1-3-AES-128-GCM-SHA256=2E As in the OpenSSL
+ * b=
ackend, the IANA name can also be written with - instead of _=2E
+ */
+stat=
ic const char *
+tls_translate_cipher_name_tls13(const char *cipher_name, s=
truct gc_arena *gc)
+{
+    struct buffer name =3D alloc_buf_gc(strlen(ciph=
er_name) + sizeof(TLS13_CIPHER_PREFIX), gc);
+
+    if (strprefix(cipher_na=
me, "TLS_") || strprefix(cipher_name, "TLS-"))
+    {
+        buf_printf(&=
name, "%s%s", TLS13_CIPHER_PREFIX, cipher_name + strlen("TLS_"));
+    }
+ =
   else
+    {
+        buf_printf(&name, "%s", cipher_name);
+    }
+    s=
tring_mod(BSTR(&name), CC_ANY, CC_UNDERBAR, '-');
+
+    return BSTR(&name)=
;
+}
+
+static bool
+is_tls13_ciphersuite(int id)
+{
+    return strprefix(=
mbedtls_ssl_get_ciphersuite_name(id), TLS13_CIPHER_PREFIX);
+}
+
+/**
+ * M=
bed TLS has a single list for the cipher suites of all TLS versions=2E
+ * =
--tls-ciphersuites replaces the TLS 1=2E3 entries and --tls-cipher the othe=
rs=2E
+ * TLS 1=2E3 cipher suites in --tls-cipher replace the TLS 1=2E3 ent=
ries as well=2E
+ */
+static void
+tls_ctx_update_allowed_ciphers(struct tl=
s_root_ctx *ctx, const char *ciphers, bool tls13)
+{
+    ASSERT(NULL !=3D =
ctx);
+
+    const int *current =3D ctx->allowed_ciphers ? ctx->allowed_cip=
hers
+                                              : mbedtls_ssl_list_ciph=
ersuites();
+    size_t max_count =3D get_num_elements(ciphers, ':');
+    =
for (const int *id =3D current; *id !=3D 0; id++)
+    {
+        max_count=
++;
+    }
+
+    int *allowed_ciphers;
+    ALLOC_ARRAY_CLEAR(allowed_ciph=
ers, int, max_count + 1)
+
+    /* Parse allowed ciphers, getting IDs */
+ =
   struct gc_arena gc =3D gc_new();
+    size_t count =3D 0;
+    bool keep=
_tls13 =3D !tls13;
+    char *tmp_ciphers =3D string_alloc(ciphers, &gc);
+=

+    const char *token;
+    while ((token =3D strsep(&tmp_ciphers, ":")))=

+    {
+        const char *name =3D tls13 ? tls_translate_cipher_name_tls=
13(token, &gc)
+                                 : tls_translate_cipher_nam=
e(token);
+        int id =3D mbedtls_ssl_get_ciphersuite_id(name);
+      =
  if (id =3D=3D 0)
+        {
+            msg(M_WARN, "Warning: unknown or=
 unsupported cipher suite specified: %s", token);
+            continue;
+ =
       }
+
+        allowed_ciphers[count++] =3D id;
+        if (is_tls13_=
ciphersuite(id))
+        {
+            keep_tls13 =3D false;
+        }
+=
    }
+    gc_free(&gc);
+
+    if (count =3D=3D 0)
+    {
+        free(al=
lowed_ciphers);
+        msg(M_FATAL, "Error: All cipher suites in \"%s\" a=
re invalid or unsupported=2E", ciphers);
+    }
+
+    for (const int *id =
=3D current; *id !=3D 0; id++)
+    {
+        if (is_tls13_ciphersuite(*id=
) ? keep_tls13 : tls13)
+        {
+            allowed_ciphers[count++] =
=3D *id;
+        }
+    }
+
+    free(ctx->allowed_ciphers);
+    ctx->all=
owed_ciphers =3D allowed_ciphers;
+}
+
 void
 tls_ctx_restrict_ciphers_tls1=
3(struct tls_root_ctx *ctx, const char *ciphers)
 {
@@ -193,46 +290,23 @@
 =
        return;
     }
 
+#if defined(MBEDTLS_SSL_PROTO_TLS1_3)
+    tls_ct=
x_update_allowed_ciphers(ctx, ciphers, true);
+#else
     msg(M_WARN,
-    =
    "mbed TLS does not support setting tls-ciphersuites=2E "
+        "This=
 mbed TLS library does not support TLS 1=2E3=2E "
         "Ignoring TLS 1=
=2E3 cipher list: %s",
         ciphers);
+#endif
 }
 
 void
 tls_ctx_restr=
ict_ciphers(struct tls_root_ctx *ctx, const char *ciphers)
 {
-    char *tm=
p_ciphers, *tmp_ciphers_orig;
-
-    if (NULL =3D=3D ciphers)
+    if (ciph=
ers !=3D NULL)
     {
-        return; /* Nothing to do */
+        tls_ctx=
_update_allowed_ciphers(ctx, ciphers, false);
     }
-
-    ASSERT(NULL !=
=3D ctx);
-
-    /* Get number of ciphers */
-    size_t cipher_count =3D g=
et_num_elements(ciphers, ':');
-
-    /* Allocate an array for them */
-   =
 ALLOC_ARRAY_CLEAR(ctx->allowed_ciphers, int, cipher_count + 1)
-
-    /* P=
arse allowed ciphers, getting IDs */
-    int i =3D 0;
-    char *lasts =3D=
 NULL;
-    tmp_ciphers_orig =3D tmp_ciphers =3D string_alloc(ciphers, NULL=
);
-
-    const char *token =3D strtok_r(tmp_ciphers, ":", &lasts);
-    wh=
ile (token)
-    {
-        ctx->allowed_ciphers[i] =3D mbedtls_ssl_get_cip=
hersuite_id(tls_translate_cipher_name(token));
-        if (0 !=3D ctx->all=
owed_ciphers[i])
-        {
-            i++;
-        }
-        token =3D=
 strtok_r(NULL, ":", &lasts);
-    }
-    free(tmp_ciphers_orig);
 }
 
 voi=
d
@@ -1209,7 +1283,14 @@
 
     tls_ctx_new(&tls_ctx);
     tls_ctx_set_cer=
t_profile(&tls_ctx, tls_cert_profile);
-    tls_ctx_restrict_ciphers(&tls_c=
tx, cipher_list);
+    if (tls13)
+    {
+        tls_ctx_restrict_ciphers_=
tls13(&tls_ctx, cipher_list);
+    }
+    else
+    {
+        tls_ctx_rest=
rict_ciphers(&tls_ctx, cipher_list);
+    }
 
     if (tls_ctx=2Eallowed_ci=
phers)
     {
diff --git a/tests/unit_tests/openvpn/test_ssl=2Ec b/tests/un=
it_tests/openvpn/test_ssl=2Ec
index 9a28a9d=2E=2E9238622 100644
--- a/tests=
/unit_tests/openvpn/test_ssl=2Ec
+++ b/tests/unit_tests/openvpn/test_ssl=2E=
c
@@ -54,6 +54,10 @@
 
 #include "test_acc=2Eh"
 
+#if defined(ENABLE_CRYPT=
O_OPENSSL)
+#include "openssl_compat=2Eh"
+#endif
+
 /* Mock function to be=
 allowed to include win32=2Ec which is required for
  * getting the temp di=
rectory */
 #ifdef _WIN32
@@ -265,6 +269,97 @@
 #endif /* HAVE_OPENSSL_STOR=
E */
 }
 
+/* check if a cipher suite, given by its IANA ID, is enabled in =
the context */
+static bool
+cipher_enabled(const struct tls_root_ctx *ctx,=
 uint16_t id)
+{
+#if defined(ENABLE_CRYPTO_OPENSSL)
+    STACK_OF(SSL_CIPH=
ER) *ciphers =3D SSL_CTX_get_ciphers(ctx->ctx);
+    for (openssl_stack_siz=
e_t i =3D 0; i < sk_SSL_CIPHER_num(ciphers); i++)
+    {
+        if ((SSL_=
CIPHER_get_id(sk_SSL_CIPHER_value(ciphers, i)) & 0xFFFF) =3D=3D id)
+      =
  {
+            return true;
+        }
+    }
+#elif defined(ENABLE_CRYPT=
O_MBEDTLS)
+    const int *ciphers =3D ctx->allowed_ciphers ? ctx->allowed_=
ciphers
+                                              : mbedtls_ssl_list_c=
iphersuites();
+    for (; *ciphers !=3D 0; ciphers++)
+    {
+        if (=
*ciphers =3D=3D id)
+        {
+            return true;
+        }
+    }
=
+#endif
+    return false;
+}
+
+static void
+test_restrict_ciphers(void **=
state)
+{
+    const uint16_t tls12_aes_128 =3D 0xC02F; /* TLS_ECDHE_RSA_WI=
TH_AES_128_GCM_SHA256 */
+    const uint16_t tls12_aes_256 =3D 0xC030; /* T=
LS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 */
+    const uint16_t tls13_aes_128 =
=3D 0x1301; /* TLS_AES_128_GCM_SHA256 */
+    const uint16_t tls13_aes_256 =
=3D 0x1302; /* TLS_AES_256_GCM_SHA384 */
+    /* Mbed TLS can be built with=
out TLS 1=2E3 */
+    const bool has_tls13 =3D tls_version_max() >=3D TLS_V=
ER_1_3;
+    struct tls_root_ctx ctx =3D { 0 };
+
+    /* only --tls-cipher=
suites, TLS 1=2E2 keeps its default */
+    tls_ctx_new(&ctx);
+    tls_ctx=
_restrict_ciphers(&ctx, NULL);
+    tls_ctx_restrict_ciphers_tls13(&ctx, "T=
LS_AES_256_GCM_SHA384");
+    assert_int_equal(cipher_enabled(&ctx, tls13_a=
es_256), has_tls13);
+    assert_false(cipher_enabled(&ctx, tls13_aes_128))=
;
+    assert_true(cipher_enabled(&ctx, tls12_aes_256));
+    assert_true(c=
ipher_enabled(&ctx, tls12_aes_128));
+    tls_ctx_free(&ctx);
+
+    /* onl=
y --tls-cipher, TLS 1=2E3 keeps its default */
+    tls_ctx_new(&ctx);
+   =
 tls_ctx_restrict_ciphers(&ctx, "TLS-ECDHE-RSA-WITH-AES-256-GCM-SHA384");
+=
    tls_ctx_restrict_ciphers_tls13(&ctx, NULL);
+    assert_int_equal(ciphe=
r_enabled(&ctx, tls13_aes_256), has_tls13);
+    assert_int_equal(cipher_en=
abled(&ctx, tls13_aes_128), has_tls13);
+    assert_true(cipher_enabled(&ct=
x, tls12_aes_256));
+    assert_false(cipher_enabled(&ctx, tls12_aes_128));=

+    tls_ctx_free(&ctx);
+
+    /* both, with an unknown name and with - i=
nstead of _ */
+    tls_ctx_new(&ctx);
+    tls_ctx_restrict_ciphers(&ctx, =
"TLS_UNKNOWN:TLS-ECDHE-RSA-WITH-AES-256-GCM-SHA384");
+    tls_ctx_restrict=
_ciphers_tls13(&ctx, "TLS-AES-128-GCM-SHA256");
+    assert_false(cipher_en=
abled(&ctx, tls13_aes_256));
+    assert_int_equal(cipher_enabled(&ctx, tls=
13_aes_128), has_tls13);
+    assert_true(cipher_enabled(&ctx, tls12_aes_25=
6));
+    assert_false(cipher_enabled(&ctx, tls12_aes_128));
+
+    /* NOTE=
: expect_assert_failure does not seem to work with MSVC */
+#ifndef _MSC_VE=
R
+    expect_assert_failure(tls_ctx_restrict_ciphers(&ctx, "TLS_UNKNOWN"))=
;
+    if (has_tls13)
+    {
+        expect_assert_failure(tls_ctx_restric=
t_ciphers_tls13(&ctx, "TLS_UNKNOWN"));
+    }
+#endif
+    tls_ctx_free(&ct=
x);
+
+#if defined(ENABLE_CRYPTO_MBEDTLS)
+    /* only TLS 1=2E3 cipher sui=
tes in --tls-cipher disable TLS 1=2E2 */
+    if (has_tls13)
+    {
+      =
  tls_ctx_new(&ctx);
+        tls_ctx_restrict_ciphers(&ctx, "TLS1-3-AES-12=
8-GCM-SHA256");
+        assert_true(cipher_enabled(&ctx, tls13_aes_128));
=
+        assert_false(cipher_enabled(&ctx, tls13_aes_256));
+        assert=
_false(cipher_enabled(&ctx, tls12_aes_256));
+        tls_ctx_free(&ctx);
+=
    }
+#endif
+}
+
 #if defined(__GNUC__) || defined(__clang__)
 #pragma GC=
C diagnostic push
 #pragma GCC diagnostic ignored "-Wsign-conversion"
@@ -1=
154,6 +1249,7 @@
         cmocka_unit_test(crypto_pem_encode_certificate),
=
         cmocka_unit_test(test_load_certificate_and_key),
         cmocka_u=
nit_test(test_load_certificate_and_key_uri),
+        cmocka_unit_test(test=
_restrict_ciphers),
         cmocka_unit_test(test_data_channel_roundtrip_a=
es_128_gcm),
         cmocka_unit_test(test_data_channel_roundtrip_aes_128_=
gcm_epoch),
         cmocka_unit_test(test_data_channel_roundtrip_aes_192_g=
cm),

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2477?us=
p=3Demail
To unsubscribe, or for help writing mail filters, visit https://g=
errit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: newchange
G=
errit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I738088e6f36=
e8d0aa455a10f44e9957b1cbee527
Gerrit-Change-Number: 2477
Gerrit-PatchSet: 1=

Gerrit-Owner: Nexory <NexoryOSS@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwabe=
 <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=
=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=
=2Eorg>

--Krjw4dwSLkc=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Nexory would like Arne Schwab=
e to <strong>review</strong> this change=2E
</p><p><a href=3D"https://gerri=
t=2Eopenvpn=2Enet/c/openvpn/+/2477?usp=3Demail">View Change</a></p><pre cla=
ss=3D"blocks" style=3D"font-family: monospace,monospace; white-space: pre-w=
rap;">ssl_mbedtls: support --tls-ciphersuites<br><br>With Mbed TLS, --tls-c=
iphersuites is ignored with a warning, so a<br>connection can use a TLS 1=
=2E3 cipher suite that is not in the list=2E<br>--tls-cipher replaces the l=
ibrary&#39;s list for all TLS versions, so if it<br>only has TLS 1=2E2 ciph=
er suites, the TLS 1=2E3 handshake fails=2E<br><br>Put the cipher suites fr=
om both options into the single list that Mbed<br>TLS uses, and keep the li=
brary&#39;s TLS 1=2E3 defaults if neither option has<br>a TLS 1=2E3 cipher =
suite=2E TLS 1=2E3 cipher suites in --tls-cipher still<br>work, as that was=
 the only way to restrict them=2E If a list has no valid<br>cipher suite, e=
xit with an error like the OpenSSL backend does=2E<br><br>Add a unit test=
=2E It fails with Mbed TLS without this change and also<br>passes with Open=
SSL=2E<br><br>Change-Id: I738088e6f36e8d0aa455a10f44e9957b1cbee527<br>Signe=
d-off-by: Nexory &lt;St4yl3r30@hotmail=2Ede&gt;<br>---<br>M Changes=2Emd<br=
>M doc/man-sections/tls-options=2Erst<br>M src/openvpn/ssl_mbedtls=2Ec<br>M=
 tests/unit_tests/openvpn/test_ssl=2Ec<br>4 files changed, 221 insertions(+=
), 34 deletions(-)<br><br></pre><pre class=3D"blocks" style=3D"font-family:=
 monospace,monospace; white-space: pre-wrap;">git pull ssh://gerrit=2Eopenv=
pn=2Enet:29418/openvpn refs/changes/77/2477/1</pre><pre style=3D"font-famil=
y: monospace,monospace; white-space: pre-wrap;"><span>diff --git a/Changes=
=2Emd b/Changes=2Emd</span><br><span>index a2f2a69=2E=2Ed4088d2 100644</spa=
n><br><span>--- a/Changes=2Emd</span><br><span>+++ b/Changes=2Emd</span><br=
><span>@@ -57,6 +57,14 @@</span><br><span>   command sources `dns_vars_file=
`, you can remove that, the variable is no</span><br><span>   longer set=2E=
</span><br><span> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+*=
 **`--tls-ciphersuites` now works with Mbed TLS**</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+  OpenVPN built with Mbed TLS used to ignore this option with a =
warning=2E The</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  opt=
ion now restricts the TLS 1=2E3 cipher suites=2E `--tls-cipher` without TLS=
 1=2E3</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  cipher suit=
es no longer disables TLS 1=2E3, use `--tls-version-max 1=2E2` for that=2E<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+  If none of the cip=
her suites given to one of these options is known to Mbed</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+  TLS, OpenVPN now exits with an erro=
r=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><spa=
n> ## Maintainer-visible changes</span><br><span> </span><br><span> - The c=
onfigure-time option `--enable-debug` is no longer  available</span><br><sp=
an>diff --git a/doc/man-sections/tls-options=2Erst b/doc/man-sections/tls-o=
ptions=2Erst</span><br><span>index 3aa710c=2E=2Ee985ffd 100644</span><br><s=
pan>--- a/doc/man-sections/tls-options=2Erst</span><br><span>+++ b/doc/man-=
sections/tls-options=2Erst</span><br><span>@@ -461,7 +461,9 @@</span><br><s=
pan>   OpenSSL and/or mbed TLS documentation for details on the cipher list=
</span><br><span>   interpretation=2E</span><br><span> </span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-  For OpenSSL, the ``--tls-cipher`` optio=
n is used for TLS 1=2E2 and below=2E</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+  The ``--tls-cipher`` option is used for TLS 1=2E2 and be=
low=2E With mbed TLS,</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+  the list can also contain TLS 1=2E3 cipher suites under their mbed TLS =
names,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  which are u=
sed unless ``--tls-ciphersuites`` is set=2E</span><br><span> </span><br><sp=
an>   Use ``--show-tls`` to see a list of TLS ciphers supported by your cry=
pto</span><br><span>   library=2E</span><br><span>@@ -472,8 +474,8 @@</span=
><br><span>   using OpenSSL=2E</span><br><span> </span><br><span> --tls-cip=
hersuites l</span><br><span style=3D"color: hsl(0, 100%, 40%);">-  Same as =
``--tls-cipher`` but for TLS 1=2E3 and up=2E mbed TLS has no</span><br><spa=
n style=3D"color: hsl(0, 100%, 40%);">-  TLS 1=2E3 support yet and only the=
 ``--tls-cipher`` setting is used=2E</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+  Same as ``--tls-cipher`` but for TLS 1=2E3 and up=2E The=
 IANA names, e=2Eg=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+  :code:`TLS_AES_256_GCM_SHA384`, work with both OpenSSL and mbed TLS=2E<=
/span><br><span> </span><br><span>   The default for ``--tls-ciphersuites``=
 is to use the crypto library&#39;s</span><br><span>   default=2E</span><br=
><span>diff --git a/src/openvpn/ssl_mbedtls=2Ec b/src/openvpn/ssl_mbedtls=
=2Ec</span><br><span>index b679fb7=2E=2E71469df 100644</span><br><span>--- =
a/src/openvpn/ssl_mbedtls=2Ec</span><br><span>+++ b/src/openvpn/ssl_mbedtls=
=2Ec</span><br><span>@@ -163,6 +163,9 @@</span><br><span>     return true;<=
/span><br><span> }</span><br><span> </span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+/* Prefix of all TLS 1=2E3 cipher suite names in Mbed TLS =
*/</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#define TLS13_CIP=
HER_PREFIX &quot;TLS1-3-&quot;</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+</span><br><span> static const char *</span><br><span> tls_trans=
late_cipher_name(const char *cipher_name)</span><br><span> {</span><br><spa=
n>@@ -184,6 +187,100 @@</span><br><span>     return pair-&gt;iana_name;</sp=
an><br><span> }</span><br><span> </span><br><span style=3D"color: hsl(120, =
100%, 40%);">+/**</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *=
 Translate the IANA name of a TLS 1=2E3 cipher suite, e=2Eg=2E TLS_AES_128_=
GCM_SHA256,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * to th=
e name used by Mbed TLS, e=2Eg=2E TLS1-3-AES-128-GCM-SHA256=2E As in the Op=
enSSL</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * backend, th=
e IANA name can also be written with - instead of _=2E</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+ */</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+static const char *</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+tls_translate_cipher_name_tls13(const char *cipher_name,=
 struct gc_arena *gc)</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct buffe=
r name =3D alloc_buf_gc(strlen(cipher_name) + sizeof(TLS13_CIPHER_PREFIX), =
gc);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    if (strprefix(cipher_name, &qu=
ot;TLS_&quot;) || strprefix(cipher_name, &quot;TLS-&quot;))</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+        buf_printf(&amp;name, &quot;%s%s&quot;, T=
LS13_CIPHER_PREFIX, cipher_name + strlen(&quot;TLS_&quot;));</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    else</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+        buf_printf(&amp;name, &quot;%s&quot;, cipher_name);</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    string_mod(BSTR(&amp;name), CC_ANY, CC_UNDE=
RBAR, &#39;-&#39;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    return BSTR(&am=
p;name);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+static bool</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+is_tls13_ciphersuite(int id)</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    return strprefix(mbedtls_ssl_get_ciphersuite_name(id), TLS13_=
CIPHER_PREFIX);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+/**</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+ * Mbed TLS has a single list for the cipher suites of al=
l TLS versions=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *=
 --tls-ciphersuites replaces the TLS 1=2E3 entries and --tls-cipher the oth=
ers=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * TLS 1=2E3 =
cipher suites in --tls-cipher replace the TLS 1=2E3 entries as well=2E</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+ */</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+static void</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+tls_ctx_update_allowed_ciphers(struct tls_root_c=
tx *ctx, const char *ciphers, bool tls13)</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    ASSERT(NULL !=3D ctx);</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    cons=
t int *current =3D ctx-&gt;allowed_ciphers ? ctx-&gt;allowed_ciphers</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+                          =
                    : mbedtls_ssl_list_ciphersuites();</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    size_t max_count =3D get_num_element=
s(ciphers, &#39;:&#39;);</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    for (const int *id =3D current; *id !=3D 0; id++)</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+        max_count++;</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    int=
 *allowed_ciphers;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   ALLOC_ARRAY_CLEAR(allowed_ciphers, int, max_count + 1)</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    /* Parse allowed ciphers, getting IDs */</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    struct gc_arena gc =3D gc_n=
ew();</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    size_t cou=
nt =3D 0;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    bool k=
eep_tls13 =3D !tls13;</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    char *tmp_ciphers =3D string_alloc(ciphers, &amp;gc);</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    const char *token;</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    while ((token =3D strsep(&amp;tmp_ciphers, &quo=
t;:&quot;)))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+        const char *n=
ame =3D tls13 ? tls_translate_cipher_name_tls13(token, &amp;gc)</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+                               =
  : tls_translate_cipher_name(token);</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+        int id =3D mbedtls_ssl_get_ciphersuite_id(name);<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+        if (id =3D=
=3D 0)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        {</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+            msg(M_WARN,=
 &quot;Warning: unknown or unsupported cipher suite specified: %s&quot;, to=
ken);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            co=
ntinue;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        allowed_ciphers[count++] =3D id;<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+        if (is_tls13=
_ciphersuite(id))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
      {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            =
keep_tls13 =3D false;</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+        }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    gc_free(&amp;gc);<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    if (count =3D=3D 0)</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+        free(allowed_ciphers);</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+        msg(M_FATAL, &quot;Error: All =
cipher suites in \&quot;%s\&quot; are invalid or unsupported=2E&quot;, ciph=
ers);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    for (const int *id =3D current; *id !=3D 0;=
 id++)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+        if (is_tls13_cipher=
suite(*id) ? keep_tls13 : tls13)</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+        {</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+            allowed_ciphers[count++] =3D *id;</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    free(ctx-&=
gt;allowed_ciphers);</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    ctx-&gt;allowed_ciphers =3D allowed_ciphers;</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+</span><br><span> void</span><br><span> tls_ctx_restrict_cipher=
s_tls13(struct tls_root_ctx *ctx, const char *ciphers)</span><br><span> {</=
span><br><span>@@ -193,46 +290,23 @@</span><br><span>         return;</span=
><br><span>     }</span><br><span> </span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+#if defined(MBEDTLS_SSL_PROTO_TLS1_3)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    tls_ctx_update_allowed_ciphers(ctx, c=
iphers, true);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#else=
</span><br><span>     msg(M_WARN,</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-        &quot;mbed TLS does not support setting tls-ciphersuite=
s=2E &quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
&quot;This mbed TLS library does not support TLS 1=2E3=2E &quot;</span><br>=
<span>         &quot;Ignoring TLS 1=2E3 cipher list: %s&quot;,</span><br><s=
pan>         ciphers);</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+#endif</span><br><span> }</span><br><span> </span><br><span> void</span>=
<br><span> tls_ctx_restrict_ciphers(struct tls_root_ctx *ctx, const char *c=
iphers)</span><br><span> {</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-    char *tmp_ciphers, *tmp_ciphers_orig;</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-    if (NULL =3D=3D ciphers)</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    if (ciphers !=3D NULL)</span><br><span>     {</span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">-        return; /* Nothing to do *=
/</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        tls_ctx_up=
date_allowed_ciphers(ctx, ciphers, false);</span><br><span>     }</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-    ASSERT(NULL !=3D ctx);</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-    /* Get number of ciphers */</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-    size_t cipher_count =3D get_num_elements(ciphers, &#39=
;:&#39;);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-    /* Allocate an array for them=
 */</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    ALLOC_ARRAY_CL=
EAR(ctx-&gt;allowed_ciphers, int, cipher_count + 1)</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-    /* Parse allowed ciphers, getting IDs */</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-    int i =3D 0;</span><br><span style=3D=
"color: hsl(0, 100%, 40%);">-    char *lasts =3D NULL;</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-    tmp_ciphers_orig =3D tmp_ciphers =3D s=
tring_alloc(ciphers, NULL);</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    const char =
*token =3D strtok_r(tmp_ciphers, &quot;:&quot;, &amp;lasts);</span><br><spa=
n style=3D"color: hsl(0, 100%, 40%);">-    while (token)</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-    {</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-        ctx-&gt;allowed_ciphers[i] =3D mbedtls_ssl_get_c=
iphersuite_id(tls_translate_cipher_name(token));</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-        if (0 !=3D ctx-&gt;allowed_ciphers[i])</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-        {</span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-            i++;</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-        }</span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-        token =3D strtok_r(NULL, &quot;:&quot;, &amp=
;lasts);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    }</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-    free(tmp_ciphers_orig);</=
span><br><span> }</span><br><span> </span><br><span> void</span><br><span>@=
@ -1209,7 +1283,14 @@</span><br><span> </span><br><span>     tls_ctx_new(&a=
mp;tls_ctx);</span><br><span>     tls_ctx_set_cert_profile(&amp;tls_ctx, tl=
s_cert_profile);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    t=
ls_ctx_restrict_ciphers(&amp;tls_ctx, cipher_list);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    if (tls13)</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+        tls_ctx_restrict_ciphers_tls13(&amp;tls_ctx, cipher_=
list);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    else</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+        tls_ctx_restrict_ciphers(&amp;tls_ctx, ciphe=
r_list);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span=
><br><span> </span><br><span>     if (tls_ctx=2Eallowed_ciphers)</span><br>=
<span>     {</span><br><span>diff --git a/tests/unit_tests/openvpn/test_ssl=
=2Ec b/tests/unit_tests/openvpn/test_ssl=2Ec</span><br><span>index 9a28a9d=
=2E=2E9238622 100644</span><br><span>--- a/tests/unit_tests/openvpn/test_ss=
l=2Ec</span><br><span>+++ b/tests/unit_tests/openvpn/test_ssl=2Ec</span><br=
><span>@@ -54,6 +54,10 @@</span><br><span> </span><br><span> #include &quot=
;test_acc=2Eh&quot;</span><br><span> </span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+#if defined(ENABLE_CRYPTO_OPENSSL)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+#include &quot;openssl_compat=2Eh&quot;</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+</span><br><span> /* Mock function=
 to be allowed to include win32=2Ec which is required for</span><br><span> =
 * getting the temp directory */</span><br><span> #ifdef _WIN32</span><br><=
span>@@ -265,6 +269,97 @@</span><br><span> #endif /* HAVE_OPENSSL_STORE */<=
/span><br><span> }</span><br><span> </span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+/* check if a cipher suite, given by its IANA ID, is enabl=
ed in the context */</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+static bool</span><br><span style=3D"color: hsl(120, 100%, 40%);">+cipher_=
enabled(const struct tls_root_ctx *ctx, uint16_t id)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+#if defined(ENABLE_CRYPTO_OPENSSL)</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    STACK_OF(SSL_CIPHER) *ciphers =3D SSL_CT=
X_get_ciphers(ctx-&gt;ctx);</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    for (openssl_stack_size_t i =3D 0; i &lt; sk_SSL_CIPHER_num(cip=
hers); i++)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+        if ((SSL_CIPHE=
R_get_id(sk_SSL_CIPHER_value(ciphers, i)) &amp; 0xFFFF) =3D=3D id)</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+            return true;</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+#elif defined(ENABLE_CRYPTO_MBEDTLS)</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    const int *ciphers =3D ctx-&gt;all=
owed_ciphers ? ctx-&gt;allowed_ciphers</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+                                              : mbedtls_=
ssl_list_ciphersuites();</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    for (; *ciphers !=3D 0; ciphers++)</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+        if (*ciphers =3D=3D id)</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+        {</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+            return true;</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+        }</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#endif<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    return false;</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+static void</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+test_restrict_ciphers(void **state)</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    const uint16_t tls12_aes_128 =3D 0xC02F; /* TLS_ECDHE_RSA_WITH_AE=
S_128_GCM_SHA256 */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    const uint16_t tls12_aes_256 =3D 0xC030; /* TLS_ECDHE_RSA_WITH_AES_256_=
GCM_SHA384 */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    co=
nst uint16_t tls13_aes_128 =3D 0x1301; /* TLS_AES_128_GCM_SHA256 */</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    const uint16_t tls13_ae=
s_256 =3D 0x1302; /* TLS_AES_256_GCM_SHA384 */</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    /* Mbed TLS can be built without TLS 1=2E3 *=
/</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    const bool has=
_tls13 =3D tls_version_max() &gt;=3D TLS_VER_1_3;</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    struct tls_root_ctx ctx =3D { 0 };</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    /* only --tls-ciphersuites, TLS 1=2E2 kee=
ps its default */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  tls_ctx_new(&amp;ctx);</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    tls_ctx_restrict_ciphers(&amp;ctx, NULL);</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    tls_ctx_restrict_ciphers_tls13(&amp;ctx,=
 &quot;TLS_AES_256_GCM_SHA384&quot;);</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    assert_int_equal(cipher_enabled(&amp;ctx, tls13_aes_2=
56), has_tls13);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 assert_false(cipher_enabled(&amp;ctx, tls13_aes_128));</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    assert_true(cipher_enabled(&amp;ctx=
, tls12_aes_256));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   assert_true(cipher_enabled(&amp;ctx, tls12_aes_128));</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    tls_ctx_free(&amp;ctx);</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    /* only --tls-cipher, TLS 1=2E3 keeps its def=
ault */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    tls_ctx_=
new(&amp;ctx);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    t=
ls_ctx_restrict_ciphers(&amp;ctx, &quot;TLS-ECDHE-RSA-WITH-AES-256-GCM-SHA3=
84&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    tls_c=
tx_restrict_ciphers_tls13(&amp;ctx, NULL);</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    assert_int_equal(cipher_enabled(&amp;ctx, tls13_=
aes_256), has_tls13);</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    assert_int_equal(cipher_enabled(&amp;ctx, tls13_aes_128), has_tls13);=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_true(cip=
her_enabled(&amp;ctx, tls12_aes_256));</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    assert_false(cipher_enabled(&amp;ctx, tls12_aes_128)=
);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    tls_ctx_free(=
&amp;ctx);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    /* both, with an unknown=
 name and with - instead of _ */</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    tls_ctx_new(&amp;ctx);</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    tls_ctx_restrict_ciphers(&amp;ctx, &quot;TLS_UNKNOW=
N:TLS-ECDHE-RSA-WITH-AES-256-GCM-SHA384&quot;);</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    tls_ctx_restrict_ciphers_tls13(&amp;ctx, &q=
uot;TLS-AES-128-GCM-SHA256&quot;);</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    assert_false(cipher_enabled(&amp;ctx, tls13_aes_256));</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(=
cipher_enabled(&amp;ctx, tls13_aes_128), has_tls13);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    assert_true(cipher_enabled(&amp;ctx, =
tls12_aes_256));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 assert_false(cipher_enabled(&amp;ctx, tls12_aes_128));</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    /* NOTE: expect_assert_failure does not seem to work w=
ith MSVC */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#ifndef =
_MSC_VER</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    expect_=
assert_failure(tls_ctx_restrict_ciphers(&amp;ctx, &quot;TLS_UNKNOWN&quot;))=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (has_tls13)=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+        expect_assert_failure(tls=
_ctx_restrict_ciphers_tls13(&amp;ctx, &quot;TLS_UNKNOWN&quot;));</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+#endif</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    tls_ctx_free(&amp;ctx);</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+#if defined(ENABLE_CRYPTO_MBEDTLS)</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    /* only TLS 1=2E3 cipher suites in --tls-cipher d=
isable TLS 1=2E2 */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    if (has_tls13)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        tls_ctx=
_new(&amp;ctx);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
    tls_ctx_restrict_ciphers(&amp;ctx, &quot;TLS1-3-AES-128-GCM-SHA256&quot=
;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        assert_t=
rue(cipher_enabled(&amp;ctx, tls13_aes_128));</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+        assert_false(cipher_enabled(&amp;ctx, tls=
13_aes_256));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
  assert_false(cipher_enabled(&amp;ctx, tls12_aes_256));</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+        tls_ctx_free(&amp;ctx);</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+</span><br><span> #if defined(__GNUC__) || defined(__clang__)</span><br=
><span> #pragma GCC diagnostic push</span><br><span> #pragma GCC diagnostic=
 ignored &quot;-Wsign-conversion&quot;</span><br><span>@@ -1154,6 +1249,7 @=
@</span><br><span>         cmocka_unit_test(crypto_pem_encode_certificate),=
</span><br><span>         cmocka_unit_test(test_load_certificate_and_key),<=
/span><br><span>         cmocka_unit_test(test_load_certificate_and_key_uri=
),</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        cmocka_un=
it_test(test_restrict_ciphers),</span><br><span>         cmocka_unit_test(t=
est_data_channel_roundtrip_aes_128_gcm),</span><br><span>         cmocka_un=
it_test(test_data_channel_roundtrip_aes_128_gcm_epoch),</span><br><span>   =
      cmocka_unit_test(test_data_channel_roundtrip_aes_192_gcm),</span><br>=
</pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn=
/+/2477?usp=3Demail">change 2477</a>=2E To unsubscribe, or for help writing=
 mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=
=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg=
/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=
=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2477?usp=3Demail"/><meta itemprop=3D"name" content=3D"Vi=
ew Change"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: =
newchange </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div=
>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"d=
isplay:none"> Gerrit-Change-Id: I738088e6f36e8d0aa455a10f44e9957b1cbee527 <=
/div>
<div style=3D"display:none"> Gerrit-Change-Number: 2477 </div>
<div s=
tyle=3D"display:none"> Gerrit-PatchSet: 1 </div>
<div style=3D"display:none=
"> Gerrit-Owner: Nexory &lt;NexoryOSS@gmail=2Ecom&gt; </div>
<div style=3D"=
display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg=
&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openv=
pn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> =
Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>

<=
/body></html>
--Krjw4dwSLkc=--


--===============6981725314103825848==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============6981725314103825848==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============6981725314103825848==--

