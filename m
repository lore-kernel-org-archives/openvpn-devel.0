Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11A5B606A31F
	for <openvpn-devel@archiver.kernel.org>; Sat,  5 Dec 2026 20:21:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=N+3T98Ry;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=GJEWJg/O;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=gJmNb2D5;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=SGnvubo+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=99mK12obTK0HBckUUwqh4sruxS+JSAQkFM2VQArVVJI=; b=N+3T98RyPXLD8iUByRPif+OzKC
	kVKxa96vHeH6k3y+alPrarspu0BK+ZD1uEK8qphVIDHBrhYNFp9f4gt8LS+O7fkuQTnECtse9WSRj
	qbDLlISN10c5y+/bK0ZIRuvAPoGi4h2SJtEEx+DaLe+w+286h4UHC5xYlyLZs4d7K9wU=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xZwFw-000000000Sa-470A;
	Sat, 05 Dec 2026 20:21:16 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xZwFv-000000000SU-0Xeo
 for openvpn-devel@lists.sourceforge.net;
 Sat, 05 Dec 2026 20:21:15 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=/MQXVu//jOKeoFyu++sKWUoYfOLxafi4leMS38A1oWk=; b=GJEWJg/OEqCRGWGepndQl7Aspp
 v3XB+z7BV6txPXpduOhq07/ywAjZguxZxGVGc9TYPIYBIFAgi7hHxiNeyTGkQtvzkCxohcXgRjRIo
 RYsVB44qQNvP3xUlqLEpxe2v2ZLFkPT80RhDhD5jhenfiK8rd1jg1kZ/ykDZsrBWpyew=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=/MQXVu//jOKeoFyu++sKWUoYfOLxafi4leMS38A1oWk=; b=gJmNb2D5oQBaz5mmsHd5rIpLFQ
 TIsrZ+HwbtrxnaT0nmbJtT9taEfwUkI4Z6eW3vq77Gb676C5iFY+RFRGTXe9Czbvtf7Din8vuZQrD
 /qwLBoN2OG2EU3BrKIDCNehetGfKayZ3r0sMM4c7hgjSSAQTP8J/ICvJdLYDr3RPim9c=;
Received: from mail-wm1-f54.google.com ([209.85.128.54])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xZwFt-000000006Xb-0IrC for openvpn-devel@lists.sourceforge.net;
 Sat, 05 Dec 2026 20:21:15 +0000
Received: by mail-wm1-f54.google.com with SMTP id
 5b1f17b1804b1-4bb6ba3b244so16197825e9.3
 for <openvpn-devel@lists.sourceforge.net>;
 Sat, 05 Dec 2026 12:21:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796502066; x=1797106866; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=/MQXVu//jOKeoFyu++sKWUoYfOLxafi4leMS38A1oWk=;
 b=SGnvubo+pke06y5viSohc/enuMkFvJ80/RwZbTZa/2QYIz4oWAL4ngjHHHPn7djyCq
 n64uunZeLjSLuWpuXVWnHWfxp05AIcxXHz3xl7lPYd9m5mtFn926BTuBcegbaBdUal+t
 q4IBcoEMoLnyF6UHzIi5bMF4QmTlwym+WVkajAQehb/eEfNhjyazHN6dZueyK616rQac
 OJfJ4Frf70iLRMMkX4sOE/20J2ZPDEy3lsvSKeNE7W4C7SvUR30dSqHvEOkn5g+IruoN
 jUVrf4uT0jJiRJTa/5XZmSuXE2AnPXBjEGb7PX1n5KLHdRqWcFTZ8VQ6fROShxvk+ilW
 PZCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796502066; x=1797106866;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=/MQXVu//jOKeoFyu++sKWUoYfOLxafi4leMS38A1oWk=;
 b=C4J9JQ6oKJIqAzJz3PajxVHpFC/QTUsOstExjTUXXCoLEadzAQ/LVN3e8no75zAe4T
 6HZLTC1ek2W1Mbb+2ZVfraEVjBP7/vzmByGhc5e9WbI+LIYQrBr3UWpEOPQuKX9DANzR
 /j3COLOv9J/+d6CqjVveILScc8BTxW/KiamJqfOmW5SXAkXcc1fB0fKz/UL9pN+PirvH
 Da8BdWDiBv8Tt0XLdQyyKjBzsU3BJKRYOPk9RtEL9g3JnUXo+E62adl3uVuzCYmftJss
 LZjiZoSSuuxOR7pFvbdUiBKDHTPWKrWXmZ3sb4xAsnBW0AX+MFICS0+8BaQPgoor6JJZ
 ZNrQ==
X-Gm-Message-State: APuU4Z+ezMjbxElQ6UAw5LhryWw9IFKVgcpeHOTYk3qfkjrF7NcSj1up
 U5rR20O2EbBAkdHjrj/0bdafiHamxBXosAxPYyRzkoPg/sgILt3/K8OilStAZ7QzMPlE/wdnSz4
 AbCypDpdWXyI3d+kB7gUJIoA/3++0YWELWyuOvQmjBaIOolx3b5rJh4T0loNWV1/pa+3V
X-Gm-Gg: AZFdTZdLjvcTekHoi6hELUKUWTjybTJhOw3z54kglt0uA/+E5eYf2gESgse/aAzAm6n
 c3SNSyjQLtg62RjngsREWVD4iuKv/puOT0gOfNJBDmTi8XhGmQ2E8afius0XEb1KO55lpRte6Zf
 SbMPijYd6HjlwqFlW2owPhR1rOGZxYqmWj6eJjsKLQpifHgBzTegPG1+nyrsaVrDX+2N7LZjBvR
 q2KRg+bMngAFC5n1M3PWhwkIMy+hogh9ZjzgefoSprwZeIsFIHVHhf+8cbhvq3USa9u69ViNvR0
 Zb7epIOC7nypH2LJCy7IzaSWZ2zPxYi/MMwXdPCYMgnJE9ITtcK0PuxJCj/CiHZSJXX2Jkv5OkY
 F5MxjBT1oHxMRG+SE3jpWJTlEh09OQXYwBW7FFsJ3qvIiA6PYBQdsUCAf04Fa++BIajRHvxxWjJ
 cvcDRHVCjq7+mXd7YstBLbubUHYn3t1ChR6IEq2hwrp6Q9OMUml1QV5xYaNv5wYTZVKUMhpE/Kr
 HWB6uFNE+x2p9AUnuvI0IfDDkepcxv96Xz4YBWGML8y0NxUi6yaVOSqUfNHZ4scktwF3541uXpi
 Iz3ydqUdFIECjgyJIrGC14guJcjtFDtP8FJVB+/+d4nw/r03vOX2SRVSfcXiZg8D7RCYnh8i3pO
 gGH6WTwOuD0wH+Xih4EYX/boTBcsZ5QVxLCeAJHv7mh4JLSvdLSRtYDGUoa0n+Guz7unYfTHxK6
 Fzqya6WbV9xL2ODfZh//kM0UJXe2w0gRmMMR0=
X-Received: by 2002:a05:600c:4692:b0:4a1:825a:56fd with SMTP id
 5b1f17b1804b1-4bbeb8f783dmr115039225e9.32.1796502066129; 
 Sat, 05 Dec 2026 12:21:06 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d172e41e06sm12977112f8f.24.2026.12.05.12.21.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 12:21:05 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sat, 5 Dec 2026 20:21:04 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 5
X-Gerrit-Change-Id: I76cd424b34e91f07a6d187b23a258d9dcbf7ed0f
X-Gerrit-Change-Number: 2145
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2145?usp=email>
X-Gerrit-Commit: c855f434b264790d710f97b6ddfb1653f9072b30
In-Reply-To: <gerrit.1793957909000.I76cd424b34e91f07a6d187b23a258d9dcbf7ed0f@gerrit.openvpn.net>
References: <gerrit.1793957909000.I76cd424b34e91f07a6d187b23a258d9dcbf7ed0f@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzkzOTU3OTA5MDAwLkk3NmNkNDI0YjM0ZTkxZjA3YTZkMTg3YjIzYTI1OGQ5ZGNiZjdlZDBmQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <98f228a04e1078bf3a37535d7f1db94f9dbcae53-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xZwFt-000000006Xb-0IrC
Subject: [Openvpn-devel] [M] Change in openvpn[master]: ssl_verify: share
 fingerprint and x509 env helpers between backends
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= via Openvpn-devel
 <openvpn-devel@lists.sourceforge.net>
Reply-To: razvanc@mailbox.org, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net
Cc: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============0375120660734595092=="
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============0375120660734595092==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="t9y0fjeV9hY="; charset=UTF-8

--t9y0fjeV9hY=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe, =


I'd like you to reexamine a change=2E Please visit

    https://gerrit=2E=
openvpn=2Enet/c/openvpn/+/2145?usp=3Demail

to look at the new patch set (#=
5)=2E


Change subject: ssl_verify: share fingerprint and x509 env helpers =
between backends
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E

ssl_verify: share fingerprint and x509 env helpers between backends

R=
eplace x509_get_sha1_fingerprint() and x509_get_sha256_fingerprint()
with x=
509_get_fingerprint(cert, algo, gc) in both backends=2E This also
removes t=
he switch in verify_cert(), whose default case could not be
reached, as ver=
ify_hash_algo is always MD_SHA1 or MD_SHA256=2E The
backends now switch ove=
r the enum without a default, so a new
algorithm gets a -Wswitch warning, a=
nd ASSERT on unknown values=2E

Move the identical do_setenv_x509() copies =
from the backends to
ssl_verify=2Ec, with a stub for test_ssl as for verify=
_cert()=2E

Change-Id: I76cd424b34e91f07a6d187b23a258d9dcbf7ed0f
Signed-off=
-by: Razvan Cojocaru <razvanc@mailbox=2Eorg>
---
M src/openvpn/ssl_verify=
=2Ec
M src/openvpn/ssl_verify_backend=2Eh
M src/openvpn/ssl_verify_mbedtls=
=2Ec
M src/openvpn/ssl_verify_openssl=2Ec
M tests/unit_tests/openvpn/mock_s=
sl_dependencies=2Ec
5 files changed, 82 insertions(+), 130 deletions(-)


 =
 git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/45/2145/5=


diff --git a/src/openvpn/ssl_verify=2Ec b/src/openvpn/ssl_verify=2Ec
inde=
x 2f81968=2E=2Eb98e683 100644
--- a/src/openvpn/ssl_verify=2Ec
+++ b/src/op=
envpn/ssl_verify=2Ec
@@ -53,6 +53,19 @@
     string_mod(str, CC_PRINT, CC_C=
RLF, '_');
 }
 
+void
+do_setenv_x509(struct env_set *es, const char *name,=
 char *value, int depth)
+{
+    string_mod(value, CC_ANY, CC_CRLF, '?');
+=
    msg(D_X509_ATTR, "X509 ATTRIBUTE name=3D'%s' value=3D'%s' depth=3D%d", =
name, value, depth);
+    const size_t name_expand_size =3D 64 + strlen(nam=
e);
+    char *name_expand =3D (char *)malloc(name_expand_size);
+    check=
_malloc_return(name_expand);
+    snprintf(name_expand, name_expand_size, "=
X509_%d_%s", depth, name);
+    setenv_str(es, name_expand, value);
+    fr=
ee(name_expand);
+}
+
 /*
  * Export the untrusted IP address and port to t=
he environment
  */
@@ -433,8 +446,8 @@
 
     /* export X509 cert fingerpr=
ints */
     {
-        struct buffer sha1 =3D x509_get_sha1_fingerprint(pe=
er_cert, &gc);
-        struct buffer sha256 =3D x509_get_sha256_fingerprin=
t(peer_cert, &gc);
+        struct buffer sha1 =3D x509_get_fingerprint(pee=
r_cert, MD_SHA1, &gc);
+        struct buffer sha256 =3D x509_get_fingerpri=
nt(peer_cert, MD_SHA256, &gc);
 
         snprintf(envname, sizeof(envname)=
, "tls_digest_%d", cert_depth);
         setenv_str(es, envname, format_hex=
_ex(BPTR(&sha1), BLEN(&sha1), 0, 1, ":", &gc));
@@ -676,31 +689,7 @@
 
    =
 if (cert_depth =3D=3D opt->verify_hash_depth && opt->verify_hash)
     {
-=
        struct buffer cert_fp =3D { 0 };
-
-        switch (opt->verify_has=
h_algo)
-        {
-            case MD_SHA1:
-                cert_fp =3D =
x509_get_sha1_fingerprint(cert, &gc);
-                break;
-
-          =
  case MD_SHA256:
-                cert_fp =3D x509_get_sha256_fingerprint(=
cert, &gc);
-                break;
-
-            default:
-              =
  /* This should normally not happen at all; the algorithm used
-          =
       * is parsed by add_option() [options=2Ec] and set to a predefined
- =
                * value in an enumerated type=2E  So if this unlikely scena=
rio
-                 * happens, consider this a failure
-                 =
*/
-                msg(M_WARN,
-                    "Unexpected invalid al=
gorithm used with "
-                    "--verify-hash (%i)",
-           =
         opt->verify_hash_algo);
-                ret =3D FAILURE;
-       =
         goto cleanup;
-        }
+        struct buffer cert_fp =3D x509_g=
et_fingerprint(cert, opt->verify_hash_algo, &gc);
 
         if (BLEN(&cert=
_fp) =3D=3D 0)
         {
diff --git a/src/openvpn/ssl_verify_backend=2Eh b=
/src/openvpn/ssl_verify_backend=2Eh
index 46720d6=2E=2E93916b7 100644
--- a=
/src/openvpn/ssl_verify_backend=2Eh
+++ b/src/openvpn/ssl_verify_backend=2E=
h
@@ -75,6 +75,17 @@
                         const struct buffer *cert_has=
h);
 
 /*
+ * Export an X509 attribute as the X509_<depth>_<name> environme=
nt variable,
+ * replacing CR and LF in value with '?'=2E
+ *
+ * @param es=
            Environment set to add the variable to
+ * @param name         =
 Attribute name
+ * @param value         Attribute value, modified in place=

+ * @param depth         Depth of the certificate the attribute belongs to=

+ */
+void do_setenv_x509(struct env_set *es, const char *name, char *valu=
e, int depth);
+
+/*
  * Library-specific functions=2E
  *
  * The followin=
g functions must be implemented on a library-specific basis=2E
@@ -91,24 +1=
02,16 @@
 char *x509_get_subject(openvpn_x509_cert_t *cert, struct gc_arena=
 *gc);
 
 /**
- * Retrieve the certificate's SHA1 fingerprint=2E
+ * Retrie=
ve the certificate's fingerprint=2E
  *
  * @param cert          Certificat=
e to retrieve the fingerprint from=2E
+ * @param algo          Hash algorit=
hm to use=2E
  * @param gc            Garbage collection arena to use when =
allocating string=2E
  *
- * @return              a string containing the c=
ertificate fingerprint
+ * @return              a buffer containing the cer=
tificate fingerprint
  */
-struct buffer x509_get_sha1_fingerprint(openvpn_=
x509_cert_t *cert, struct gc_arena *gc);
-
-/**
- * Retrieve the certificat=
e's SHA256 fingerprint=2E
- *
- * @param cert          Certificate to retri=
eve the fingerprint from=2E
- * @param gc            Garbage collection are=
na to use when allocating string=2E
- *
- * @return              a string c=
ontaining the certificate fingerprint
- */
-struct buffer x509_get_sha256_f=
ingerprint(openvpn_x509_cert_t *cert, struct gc_arena *gc);
+struct buffer =
x509_get_fingerprint(openvpn_x509_cert_t *cert, hash_algo_type algo,
+     =
                              struct gc_arena *gc);
 
 /*
  * Retrieve the =
certificate's username from the specified field=2E
diff --git a/src/openvpn=
/ssl_verify_mbedtls=2Ec b/src/openvpn/ssl_verify_mbedtls=2Ec
index 3e0a4ea=
=2E=2Efc6a3f1 100644
--- a/src/openvpn/ssl_verify_mbedtls=2Ec
+++ b/src/ope=
nvpn/ssl_verify_mbedtls=2Ec
@@ -76,7 +76,7 @@
     }
 
     /* Remember cer=
tificate hash */
-    struct buffer cert_fingerprint =3D x509_get_sha256_fi=
ngerprint(cert, &gc);
+    const struct buffer cert_fingerprint =3D x509_ge=
t_fingerprint(cert, MD_SHA256, &gc);
     cert_hash_remember(session, cert_=
depth, &cert_fingerprint);
 
     if (session->opt->verify_hash_no_ca)
@@ -=
529,9 +529,23 @@
     return FAILURE;
 }
 
-static struct buffer
-x509_get_=
fingerprint(const mbedtls_md_info_t *md_info, mbedtls_x509_crt *cert, struc=
t gc_arena *gc)
+struct buffer
+x509_get_fingerprint(mbedtls_x509_crt *cert=
, hash_algo_type algo, struct gc_arena *gc)
 {
+    mbedtls_md_type_t md_ty=
pe =3D MBEDTLS_MD_NONE;
+    switch (algo)
+    {
+        case MD_SHA1:
+ =
           md_type =3D MBEDTLS_MD_SHA1;
+            break;
+
+        case=
 MD_SHA256:
+            md_type =3D MBEDTLS_MD_SHA256;
+            break;=

+    }
+    ASSERT(md_type !=3D MBEDTLS_MD_NONE);
+
+    const mbedtls_md_=
info_t *md_info =3D mbedtls_md_info_from_type(md_type);
     const size_t m=
d_size =3D mbedtls_md_get_size(md_info);
     struct buffer fingerprint =3D=
 alloc_buf_gc(md_size, gc);
     mbedtls_md(md_info, cert->raw=2Ep, cert->r=
aw=2Elen, BPTR(&fingerprint));
@@ -539,18 +553,6 @@
     return fingerprint=
;
 }
 
-struct buffer
-x509_get_sha1_fingerprint(mbedtls_x509_crt *cert, st=
ruct gc_arena *gc)
-{
-    return x509_get_fingerprint(mbedtls_md_info_from=
_type(MBEDTLS_MD_SHA1), cert, gc);
-}
-
-struct buffer
-x509_get_sha256_fin=
gerprint(mbedtls_x509_crt *cert, struct gc_arena *gc)
-{
-    return x509_g=
et_fingerprint(mbedtls_md_info_from_type(MBEDTLS_MD_SHA256), cert, gc);
-}
=
-
 char *
 x509_get_subject(mbedtls_x509_crt *cert, struct gc_arena *gc)
 {=

@@ -569,22 +571,6 @@
     return subject;
 }
 
-static void
-do_setenv_x50=
9(struct env_set *es, const char *name, char *value, int depth)
-{
-    cha=
r *name_expand;
-    size_t name_expand_size;
-
-    string_mod(value, CC_A=
NY, CC_CRLF, '?');
-    msg(D_X509_ATTR, "X509 ATTRIBUTE name=3D'%s' value=
=3D'%s' depth=3D%d", name, value, depth);
-    name_expand_size =3D 64 + st=
rlen(name);
-    name_expand =3D (char *)malloc(name_expand_size);
-    che=
ck_malloc_return(name_expand);
-    snprintf(name_expand, name_expand_size,=
 "X509_%d_%s", depth, name);
-    setenv_str(es, name_expand, value);
-    =
free(name_expand);
-}
-
 static char *
 asn1_buf_to_c_string(const mbedtls_=
asn1_buf *orig, struct gc_arena *gc)
 {
@@ -728,22 +714,13 @@
     {
      =
   if (depth =3D=3D 0 || (xt->flags & XT_FULL_CHAIN))
         {
-         =
   if (0 =3D=3D strcmp(xt->name, "SHA1") || 0 =3D=3D strcmp(xt->name, "SHA2=
56"))
+            const bool sha1 =3D strcmp(xt->name, "SHA1") =3D=3D 0;
+=
            if (sha1 || strcmp(xt->name, "SHA256") =3D=3D 0)
             {=

                 /* Fingerprint is not part of X509 structure */
-        =
        struct buffer cert_hash;
-                char *fingerprint;
-
-   =
             if (0 =3D=3D strcmp(xt->name, "SHA1"))
-                {
-   =
                 cert_hash =3D x509_get_sha1_fingerprint(cert, &gc);
-     =
           }
-                else
-                {
-                    =
cert_hash =3D x509_get_sha256_fingerprint(cert, &gc);
-                }
-
=
-                fingerprint =3D
+                const hash_algo_type algo=
 =3D sha1 ? MD_SHA1 : MD_SHA256;
+                struct buffer cert_hash =
=3D x509_get_fingerprint(cert, algo, &gc);
+                char *fingerpri=
nt =3D
                     format_hex_ex(BPTR(&cert_hash), BLEN(&cert_hash=
), 0, 1 | FHE_CAPS, ":", &gc);
                 do_setenv_x509(es, xt->name=
, fingerprint, depth);
             }
diff --git a/src/openvpn/ssl_verify_o=
penssl=2Ec b/src/openvpn/ssl_verify_openssl=2Ec
index bb5d26d=2E=2E71d681e =
100644
--- a/src/openvpn/ssl_verify_openssl=2Ec
+++ b/src/openvpn/ssl_verif=
y_openssl=2Ec
@@ -94,7 +94,7 @@
         goto cleanup;
     }
 
-    struct=
 buffer cert_hash =3D x509_get_sha256_fingerprint(current_cert, &gc);
+    =
const struct buffer cert_hash =3D x509_get_fingerprint(current_cert, MD_SHA=
256, &gc);
     cert_hash_remember(session, X509_STORE_CTX_get_error_depth(=
ctx), &cert_hash);
 
     /* did peer present cert which was signed by our =
root cert? */
@@ -393,22 +393,25 @@
 }
 
 struct buffer
-x509_get_sha1_fing=
erprint(X509 *cert, struct gc_arena *gc)
+x509_get_fingerprint(X509 *cert, =
hash_algo_type algo, struct gc_arena *gc)
 {
-    const EVP_MD *sha1 =3D EV=
P_sha1();
-    struct buffer hash =3D alloc_buf_gc((size_t)EVP_MD_size(sha1=
), gc);
-    X509_digest(cert, EVP_sha1(), BPTR(&hash), NULL);
-    ASSERT(=
buf_inc_len(&hash, (int)EVP_MD_size(sha1)));
-    return hash;
-}
+    cons=
t EVP_MD *md =3D NULL;
+    switch (algo)
+    {
+        case MD_SHA1:
+  =
          md =3D EVP_sha1();
+            break;
 
-struct buffer
-x509_get=
_sha256_fingerprint(X509 *cert, struct gc_arena *gc)
-{
-    const EVP_MD *=
sha256 =3D EVP_sha256();
-    struct buffer hash =3D alloc_buf_gc((size_t)E=
VP_MD_size(sha256), gc);
-    X509_digest(cert, EVP_sha256(), BPTR(&hash), =
NULL);
-    ASSERT(buf_inc_len(&hash, (int)EVP_MD_size(sha256)));
+        =
case MD_SHA256:
+            md =3D EVP_sha256();
+            break;
+    =
}
+    ASSERT(md);
+
+    const int md_size =3D (int)EVP_MD_size(md);
+    =
struct buffer hash =3D alloc_buf_gc((size_t)md_size, gc);
+    X509_digest(=
cert, md, BPTR(&hash), NULL);
+    ASSERT(buf_inc_len(&hash, md_size));
   =
  return hash;
 }
 
@@ -501,23 +504,6 @@
     }
 }
 
-/* worker method for =
setenv_x509_track */
-static void
-do_setenv_x509(struct env_set *es, const=
 char *name, char *value, int depth)
-{
-    char *name_expand;
-    size_t=
 name_expand_size;
-
-    string_mod(value, CC_ANY, CC_CRLF, '?');
-    msg=
(D_X509_ATTR, "X509 ATTRIBUTE name=3D'%s' value=3D'%s' depth=3D%d", name, v=
alue, depth);
-    name_expand_size =3D 64 + strlen(name);
-    name_expand=
 =3D (char *)malloc(name_expand_size);
-    check_malloc_return(name_expand=
);
-    snprintf(name_expand, name_expand_size, "X509_%d_%s", depth, name);=

-    setenv_str(es, name_expand, value);
-    free(name_expand);
-}
-
 voi=
d
 x509_setenv_track(const struct x509_track *xt, struct env_set *es, const=
 int depth, X509 *x509)
 {
@@ -539,19 +525,10 @@
                 case NID_=
sha1:
                 case NID_sha256:
                 {
-               =
     struct buffer fp_buf;
-                    char *fp_str =3D NULL;
-
- =
                   if (xt->nid =3D=3D NID_sha1)
-                    {
-   =
                     fp_buf =3D x509_get_sha1_fingerprint(x509, &gc);
-    =
                }
-                    else
-                    {
-       =
                 fp_buf =3D x509_get_sha256_fingerprint(x509, &gc);
-      =
              }
-
-                    fp_str =3D format_hex_ex(BPTR(&fp_bu=
f), BLEN(&fp_buf), 0, 1 | FHE_CAPS, ":", &gc);
+                    const h=
ash_algo_type algo =3D xt->nid =3D=3D NID_sha1 ? MD_SHA1 : MD_SHA256;
+    =
                struct buffer fp_buf =3D x509_get_fingerprint(x509, algo, &=
gc);
+                    char *fp_str =3D
+                        format_=
hex_ex(BPTR(&fp_buf), BLEN(&fp_buf), 0, 1 | FHE_CAPS, ":", &gc);
          =
           do_setenv_x509(es, xt->name, fp_str, depth);
                 }
=
                 break;
diff --git a/tests/unit_tests/openvpn/mock_ssl_depe=
ndencies=2Ec b/tests/unit_tests/openvpn/mock_ssl_dependencies=2Ec
index b22=
dd89=2E=2E65e4635 100644
--- a/tests/unit_tests/openvpn/mock_ssl_dependenci=
es=2Ec
+++ b/tests/unit_tests/openvpn/mock_ssl_dependencies=2Ec
@@ -64,3 +6=
4,9 @@
 {
     return FAILURE;
 }
+
+void
+do_setenv_x509(struct env_set *e=
s, const char *name, char *value, int depth)
+{
+    assert_false(true);
+}=


-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2145?usp=3D=
email
To unsubscribe, or for help writing mail filters, visit https://gerri=
t=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: newpatchset
Ger=
rit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I76cd424b34e91=
f07a6d187b23a258d9dcbf7ed0f
Gerrit-Change-Number: 2145
Gerrit-PatchSet: 5
G=
errit-Owner: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Reviewer: =
Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <openvpn=
-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-open=
vpn@rfc2549=2Eorg>

--t9y0fjeV9hY=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>R=C4=83zvan Cojocaru <strong>=
uploaded patch set #5</strong> to this change=2E</p><p><a href=3D"https://g=
errit=2Eopenvpn=2Enet/c/openvpn/+/2145?usp=3Demail">View Change</a></p><pre=
 class=3D"blocks" style=3D"font-family: monospace,monospace; white-space: p=
re-wrap;">ssl_verify: share fingerprint and x509 env helpers between backen=
ds<br><br>Replace x509_get_sha1_fingerprint() and x509_get_sha256_fingerpri=
nt()<br>with x509_get_fingerprint(cert, algo, gc) in both backends=2E This =
also<br>removes the switch in verify_cert(), whose default case could not b=
e<br>reached, as verify_hash_algo is always MD_SHA1 or MD_SHA256=2E The<br>=
backends now switch over the enum without a default, so a new<br>algorithm =
gets a -Wswitch warning, and ASSERT on unknown values=2E<br><br>Move the id=
entical do_setenv_x509() copies from the backends to<br>ssl_verify=2Ec, wit=
h a stub for test_ssl as for verify_cert()=2E<br><br>Change-Id: I76cd424b34=
e91f07a6d187b23a258d9dcbf7ed0f<br>Signed-off-by: Razvan Cojocaru &lt;razvan=
c@mailbox=2Eorg&gt;<br>---<br>M src/openvpn/ssl_verify=2Ec<br>M src/openvpn=
/ssl_verify_backend=2Eh<br>M src/openvpn/ssl_verify_mbedtls=2Ec<br>M src/op=
envpn/ssl_verify_openssl=2Ec<br>M tests/unit_tests/openvpn/mock_ssl_depende=
ncies=2Ec<br>5 files changed, 82 insertions(+), 130 deletions(-)<br><br></p=
re><pre class=3D"blocks" style=3D"font-family: monospace,monospace; white-s=
pace: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/c=
hanges/45/2145/5</pre><pre style=3D"font-family: monospace,monospace; white=
-space: pre-wrap;"><span>diff --git a/src/openvpn/ssl_verify=2Ec b/src/open=
vpn/ssl_verify=2Ec</span><br><span>index 2f81968=2E=2Eb98e683 100644</span>=
<br><span>--- a/src/openvpn/ssl_verify=2Ec</span><br><span>+++ b/src/openvp=
n/ssl_verify=2Ec</span><br><span>@@ -53,6 +53,19 @@</span><br><span>     st=
ring_mod(str, CC_PRINT, CC_CRLF, &#39;_&#39;);</span><br><span> }</span><br=
><span> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+void</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+do_setenv_x509(struct env_=
set *es, const char *name, char *value, int depth)</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    string_mod(value, CC_ANY, CC_CRLF, &#39;?&#39;);</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    msg(D_X509_ATTR, &quot;X5=
09 ATTRIBUTE name=3D&#39;%s&#39; value=3D&#39;%s&#39; depth=3D%d&quot;, nam=
e, value, depth);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  const size_t name_expand_size =3D 64 + strlen(name);</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    char *name_expand =3D (char *)malloc=
(name_expand_size);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    check_malloc_return(name_expand);</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    snprintf(name_expand, name_expand_size, &quot;X509_%d=
_%s&quot;, depth, name);</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    setenv_str(es, name_expand, value);</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    free(name_expand);</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+</span><br><span> /*</span><br><span>  * Export the untrusted IP =
address and port to the environment</span><br><span>  */</span><br><span>@@=
 -433,8 +446,8 @@</span><br><span> </span><br><span>     /* export X509 cer=
t fingerprints */</span><br><span>     {</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-        struct buffer sha1 =3D x509_get_sha1_fingerprint=
(peer_cert, &amp;gc);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
        struct buffer sha256 =3D x509_get_sha256_fingerprint(peer_cert, &am=
p;gc);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        struc=
t buffer sha1 =3D x509_get_fingerprint(peer_cert, MD_SHA1, &amp;gc);</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+        struct buffer sha2=
56 =3D x509_get_fingerprint(peer_cert, MD_SHA256, &amp;gc);</span><br><span=
> </span><br><span>         snprintf(envname, sizeof(envname), &quot;tls_di=
gest_%d&quot;, cert_depth);</span><br><span>         setenv_str(es, envname=
, format_hex_ex(BPTR(&amp;sha1), BLEN(&amp;sha1), 0, 1, &quot;:&quot;, &amp=
;gc));</span><br><span>@@ -676,31 +689,7 @@</span><br><span> </span><br><sp=
an>     if (cert_depth =3D=3D opt-&gt;verify_hash_depth &amp;&amp; opt-&gt;=
verify_hash)</span><br><span>     {</span><br><span style=3D"color: hsl(0, =
100%, 40%);">-        struct buffer cert_fp =3D { 0 };</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-        switch (opt-&gt;verify_hash_algo)</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-        {</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-            case MD_SHA1:</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-                cert_fp =3D x509_get_sha1_fingerpri=
nt(cert, &amp;gc);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   =
             break;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-            case MD_SHA=
256:</span><br><span style=3D"color: hsl(0, 100%, 40%);">-                c=
ert_fp =3D x509_get_sha256_fingerprint(cert, &amp;gc);</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-                break;</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-            default:</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-                /* This should normally not happen at all; the =
algorithm used</span><br><span style=3D"color: hsl(0, 100%, 40%);">-       =
          * is parsed by add_option() [options=2Ec] and set to a predefined=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-                 * va=
lue in an enumerated type=2E  So if this unlikely scenario</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-                 * happens, consider t=
his a failure</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        =
         */</span><br><span style=3D"color: hsl(0, 100%, 40%);">-          =
      msg(M_WARN,</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    =
                &quot;Unexpected invalid algorithm used with &quot;</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-                    &quot;--v=
erify-hash (%i)&quot;,</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-                    opt-&gt;verify_hash_algo);</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-                ret =3D FAILURE;</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-                goto cleanup;</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-        }</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+        struct buffer cert_fp =3D x509_g=
et_fingerprint(cert, opt-&gt;verify_hash_algo, &amp;gc);</span><br><span> <=
/span><br><span>         if (BLEN(&amp;cert_fp) =3D=3D 0)</span><br><span> =
        {</span><br><span>diff --git a/src/openvpn/ssl_verify_backend=2Eh b=
/src/openvpn/ssl_verify_backend=2Eh</span><br><span>index 46720d6=2E=2E9391=
6b7 100644</span><br><span>--- a/src/openvpn/ssl_verify_backend=2Eh</span><=
br><span>+++ b/src/openvpn/ssl_verify_backend=2Eh</span><br><span>@@ -75,6 =
+75,17 @@</span><br><span>                         const struct buffer *cer=
t_hash);</span><br><span> </span><br><span> /*</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+ * Export an X509 attribute as the X509_&lt;dept=
h&gt;_&lt;name&gt; environment variable,</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+ * replacing CR and LF in value with &#39;?&#39;=2E</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+ * @param es            Environment set=
 to add the variable to</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+ * @param name          Attribute name</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+ * @param value         Attribute value, modified in=
 place</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * @param dep=
th         Depth of the certificate the attribute belongs to</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+ */</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+void do_setenv_x509(struct env_set *es, const char=
 *name, char *value, int depth);</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/*</sp=
an><br><span>  * Library-specific functions=2E</span><br><span>  *</span><b=
r><span>  * The following functions must be implemented on a library-specif=
ic basis=2E</span><br><span>@@ -91,24 +102,16 @@</span><br><span> char *x50=
9_get_subject(openvpn_x509_cert_t *cert, struct gc_arena *gc);</span><br><s=
pan> </span><br><span> /**</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">- * Retrieve the certificate&#39;s SHA1 fingerprint=2E</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+ * Retrieve the certificate&#39;s fi=
ngerprint=2E</span><br><span>  *</span><br><span>  * @param cert          C=
ertificate to retrieve the fingerprint from=2E</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+ * @param algo          Hash algorithm to use=2E=
</span><br><span>  * @param gc            Garbage collection arena to use w=
hen allocating string=2E</span><br><span>  *</span><br><span style=3D"color=
: hsl(0, 100%, 40%);">- * @return              a string containing the cert=
ificate fingerprint</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
 * @return              a buffer containing the certificate fingerprint</sp=
an><br><span>  */</span><br><span style=3D"color: hsl(0, 100%, 40%);">-stru=
ct buffer x509_get_sha1_fingerprint(openvpn_x509_cert_t *cert, struct gc_ar=
ena *gc);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-/**</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">- * Retrieve the certificate&#39;s SHA256 fingerprin=
t=2E</span><br><span style=3D"color: hsl(0, 100%, 40%);">- *</span><br><spa=
n style=3D"color: hsl(0, 100%, 40%);">- * @param cert          Certificate =
to retrieve the fingerprint from=2E</span><br><span style=3D"color: hsl(0, =
100%, 40%);">- * @param gc            Garbage collection arena to use when =
allocating string=2E</span><br><span style=3D"color: hsl(0, 100%, 40%);">- =
*</span><br><span style=3D"color: hsl(0, 100%, 40%);">- * @return          =
    a string containing the certificate fingerprint</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">- */</span><br><span style=3D"color: hsl(0, =
100%, 40%);">-struct buffer x509_get_sha256_fingerprint(openvpn_x509_cert_t=
 *cert, struct gc_arena *gc);</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+struct buffer x509_get_fingerprint(openvpn_x509_cert_t *cert, has=
h_algo_type algo,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
                                 struct gc_arena *gc);</span><br><span> </s=
pan><br><span> /*</span><br><span>  * Retrieve the certificate&#39;s userna=
me from the specified field=2E</span><br><span>diff --git a/src/openvpn/ssl=
_verify_mbedtls=2Ec b/src/openvpn/ssl_verify_mbedtls=2Ec</span><br><span>in=
dex 3e0a4ea=2E=2Efc6a3f1 100644</span><br><span>--- a/src/openvpn/ssl_verif=
y_mbedtls=2Ec</span><br><span>+++ b/src/openvpn/ssl_verify_mbedtls=2Ec</spa=
n><br><span>@@ -76,7 +76,7 @@</span><br><span>     }</span><br><span> </spa=
n><br><span>     /* Remember certificate hash */</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-    struct buffer cert_fingerprint =3D x509_get_=
sha256_fingerprint(cert, &amp;gc);</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    const struct buffer cert_fingerprint =3D x509_get_finger=
print(cert, MD_SHA256, &amp;gc);</span><br><span>     cert_hash_remember(se=
ssion, cert_depth, &amp;cert_fingerprint);</span><br><span> </span><br><spa=
n>     if (session-&gt;opt-&gt;verify_hash_no_ca)</span><br><span>@@ -529,9=
 +529,23 @@</span><br><span>     return FAILURE;</span><br><span> }</span><=
br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-static stru=
ct buffer</span><br><span style=3D"color: hsl(0, 100%, 40%);">-x509_get_fin=
gerprint(const mbedtls_md_info_t *md_info, mbedtls_x509_crt *cert, struct g=
c_arena *gc)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+struct =
buffer</span><br><span style=3D"color: hsl(120, 100%, 40%);">+x509_get_fing=
erprint(mbedtls_x509_crt *cert, hash_algo_type algo, struct gc_arena *gc)</=
span><br><span> {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  mbedtls_md_type_t md_type =3D MBEDTLS_MD_NONE;</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    switch (algo)</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+        case MD_SHA1:</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+            md_type =3D MBEDTLS_MD_SHA1;</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+            break;</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+        case MD_SHA256:</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+            md_type =3D MBEDTLS_MD_SHA256;</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+            break;</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    ASSERT(md_type !=3D MBEDTLS_MD_NONE);</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    const mbedtls_md_info_t *md_info =3D mbe=
dtls_md_info_from_type(md_type);</span><br><span>     const size_t md_size =
=3D mbedtls_md_get_size(md_info);</span><br><span>     struct buffer finger=
print =3D alloc_buf_gc(md_size, gc);</span><br><span>     mbedtls_md(md_inf=
o, cert-&gt;raw=2Ep, cert-&gt;raw=2Elen, BPTR(&amp;fingerprint));</span><br=
><span>@@ -539,18 +553,6 @@</span><br><span>     return fingerprint;</span>=
<br><span> }</span><br><span> </span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-struct buffer</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-x509_get_sha1_fingerprint(mbedtls_x509_crt *cert, struct gc_arena *gc)</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-{</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-    return x509_get_fingerprint(mbedtls_md_=
info_from_type(MBEDTLS_MD_SHA1), cert, gc);</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-}</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-</span><br><span style=3D"color: hsl(0, 100%, 40%);">-struct buffer</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-x509_get_sha256_fingerprint=
(mbedtls_x509_crt *cert, struct gc_arena *gc)</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-{</span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-    return x509_get_fingerprint(mbedtls_md_info_from_type(MBEDTLS_MD_SH=
A256), cert, gc);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-}</s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span> char *=
</span><br><span> x509_get_subject(mbedtls_x509_crt *cert, struct gc_arena =
*gc)</span><br><span> {</span><br><span>@@ -569,22 +571,6 @@</span><br><spa=
n>     return subject;</span><br><span> }</span><br><span> </span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-static void</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-do_setenv_x509(struct env_set *es, const char *=
name, char *value, int depth)</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-{</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    char *na=
me_expand;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    size_t =
name_expand_size;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-    string_mod(value, CC_=
ANY, CC_CRLF, &#39;?&#39;);</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-    msg(D_X509_ATTR, &quot;X509 ATTRIBUTE name=3D&#39;%s&#39; value=
=3D&#39;%s&#39; depth=3D%d&quot;, name, value, depth);</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-    name_expand_size =3D 64 + strlen(name)=
;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    name_expand =3D =
(char *)malloc(name_expand_size);</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-    check_malloc_return(name_expand);</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-    snprintf(name_expand, name_expand_size, &qu=
ot;X509_%d_%s&quot;, depth, name);</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-    setenv_str(es, name_expand, value);</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-    free(name_expand);</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-}</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-</span><br><span> static char *</span><br><span> asn1_buf_to_c=
_string(const mbedtls_asn1_buf *orig, struct gc_arena *gc)</span><br><span>=
 {</span><br><span>@@ -728,22 +714,13 @@</span><br><span>     {</span><br><=
span>         if (depth =3D=3D 0 || (xt-&gt;flags &amp; XT_FULL_CHAIN))</sp=
an><br><span>         {</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-            if (0 =3D=3D strcmp(xt-&gt;name, &quot;SHA1&quot;) || 0 =3D=
=3D strcmp(xt-&gt;name, &quot;SHA256&quot;))</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+            const bool sha1 =3D strcmp(xt-&gt;name=
, &quot;SHA1&quot;) =3D=3D 0;</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+            if (sha1 || strcmp(xt-&gt;name, &quot;SHA256&quot;) =
=3D=3D 0)</span><br><span>             {</span><br><span>                 /=
* Fingerprint is not part of X509 structure */</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-                struct buffer cert_hash;</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-                char *fingerpri=
nt;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-                if (0 =3D=3D strcmp(xt-=
&gt;name, &quot;SHA1&quot;))</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-                {</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-                    cert_hash =3D x509_get_sha1_fingerprint(cert, &amp;g=
c);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-                }<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-                else</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-                {</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-                    cert_ha=
sh =3D x509_get_sha256_fingerprint(cert, &amp;gc);</span><br><span style=3D=
"color: hsl(0, 100%, 40%);">-                }</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-                fingerprint =3D</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+                const hash_algo_type algo =3D sha1 ? MD_SHA=
1 : MD_SHA256;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
           struct buffer cert_hash =3D x509_get_fingerprint(cert, algo, &am=
p;gc);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+             =
   char *fingerprint =3D</span><br><span>                     format_hex_ex=
(BPTR(&amp;cert_hash), BLEN(&amp;cert_hash), 0, 1 | FHE_CAPS, &quot;:&quot;=
, &amp;gc);</span><br><span>                 do_setenv_x509(es, xt-&gt;name=
, fingerprint, depth);</span><br><span>             }</span><br><span>diff =
--git a/src/openvpn/ssl_verify_openssl=2Ec b/src/openvpn/ssl_verify_openssl=
=2Ec</span><br><span>index bb5d26d=2E=2E71d681e 100644</span><br><span>--- =
a/src/openvpn/ssl_verify_openssl=2Ec</span><br><span>+++ b/src/openvpn/ssl_=
verify_openssl=2Ec</span><br><span>@@ -94,7 +94,7 @@</span><br><span>      =
   goto cleanup;</span><br><span>     }</span><br><span> </span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-    struct buffer cert_hash =3D x509_ge=
t_sha256_fingerprint(current_cert, &amp;gc);</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    const struct buffer cert_hash =3D x509_get_fin=
gerprint(current_cert, MD_SHA256, &amp;gc);</span><br><span>     cert_hash_=
remember(session, X509_STORE_CTX_get_error_depth(ctx), &amp;cert_hash);</sp=
an><br><span> </span><br><span>     /* did peer present cert which was sign=
ed by our root cert? */</span><br><span>@@ -393,22 +393,25 @@</span><br><sp=
an> }</span><br><span> </span><br><span> struct buffer</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-x509_get_sha1_fingerprint(X509 *cert, stru=
ct gc_arena *gc)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+x50=
9_get_fingerprint(X509 *cert, hash_algo_type algo, struct gc_arena *gc)</sp=
an><br><span> {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    co=
nst EVP_MD *sha1 =3D EVP_sha1();</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-    struct buffer hash =3D alloc_buf_gc((size_t)EVP_MD_size(sha1=
), gc);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    X509_diges=
t(cert, EVP_sha1(), BPTR(&amp;hash), NULL);</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-    ASSERT(buf_inc_len(&amp;hash, (int)EVP_MD_size(sh=
a1)));</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    return hash=
;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-}</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    const EVP_MD *md =3D NULL;</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    switch (algo)</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        case MD_SHA1:</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+            md =3D EVP_sha1();</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+            break;</span><br=
><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-struct buffer=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-x509_get_sha256_finge=
rprint(X509 *cert, struct gc_arena *gc)</span><br><span style=3D"color: hsl=
(0, 100%, 40%);">-{</span><br><span style=3D"color: hsl(0, 100%, 40%);">-  =
  const EVP_MD *sha256 =3D EVP_sha256();</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-    struct buffer hash =3D alloc_buf_gc((size_t)EVP_MD_s=
ize(sha256), gc);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    =
X509_digest(cert, EVP_sha256(), BPTR(&amp;hash), NULL);</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-    ASSERT(buf_inc_len(&amp;hash, (int)EV=
P_MD_size(sha256)));</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+        case MD_SHA256:</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+            md =3D EVP_sha256();</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+            break;</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    ASSERT(md);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    const int md_siz=
e =3D (int)EVP_MD_size(md);</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    struct buffer hash =3D alloc_buf_gc((size_t)md_size, gc);</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    X509_digest(cert, md,=
 BPTR(&amp;hash), NULL);</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    ASSERT(buf_inc_len(&amp;hash, md_size));</span><br><span>     retu=
rn hash;</span><br><span> }</span><br><span> </span><br><span>@@ -501,23 +5=
04,6 @@</span><br><span>     }</span><br><span> }</span><br><span> </span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-/* worker method for setenv_x=
509_track */</span><br><span style=3D"color: hsl(0, 100%, 40%);">-static vo=
id</span><br><span style=3D"color: hsl(0, 100%, 40%);">-do_setenv_x509(stru=
ct env_set *es, const char *name, char *value, int depth)</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-{</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-    char *name_expand;</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-    size_t name_expand_size;</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-    string_mod(value, CC_ANY, CC_CRLF, &#39;?&#39;);</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-    msg(D_X509_ATTR, &quot;X509 ATTRIBUTE=
 name=3D&#39;%s&#39; value=3D&#39;%s&#39; depth=3D%d&quot;, name, value, de=
pth);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    name_expand_=
size =3D 64 + strlen(name);</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-    name_expand =3D (char *)malloc(name_expand_size);</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-    check_malloc_return(name_expand);=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    snprintf(name_exp=
and, name_expand_size, &quot;X509_%d_%s&quot;, depth, name);</span><br><spa=
n style=3D"color: hsl(0, 100%, 40%);">-    setenv_str(es, name_expand, valu=
e);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    free(name_expa=
nd);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-}</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-</span><br><span> void</span><br><spa=
n> x509_setenv_track(const struct x509_track *xt, struct env_set *es, const=
 int depth, X509 *x509)</span><br><span> {</span><br><span>@@ -539,19 +525,=
10 @@</span><br><span>                 case NID_sha1:</span><br><span>     =
            case NID_sha256:</span><br><span>                 {</span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-                    struct buffer=
 fp_buf;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-             =
       char *fp_str =3D NULL;</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%);">-             =
       if (xt-&gt;nid =3D=3D NID_sha1)</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-                    {</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-                        fp_buf =3D x509_get_sha1_fingerpri=
nt(x509, &amp;gc);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   =
                 }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   =
                 else</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
                    {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
                        fp_buf =3D x509_get_sha256_fingerprint(x509, &amp;g=
c);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-                  =
  }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-                    fp_str =3D format_h=
ex_ex(BPTR(&amp;fp_buf), BLEN(&amp;fp_buf), 0, 1 | FHE_CAPS, &quot;:&quot;,=
 &amp;gc);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+         =
           const hash_algo_type algo =3D xt-&gt;nid =3D=3D NID_sha1 ? MD_SH=
A1 : MD_SHA256;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
                struct buffer fp_buf =3D x509_get_fingerprint(x509, algo, &=
amp;gc);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+           =
         char *fp_str =3D</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+                        format_hex_ex(BPTR(&amp;fp_buf), BLEN(&amp;fp=
_buf), 0, 1 | FHE_CAPS, &quot;:&quot;, &amp;gc);</span><br><span>          =
           do_setenv_x509(es, xt-&gt;name, fp_str, depth);</span><br><span>=
                 }</span><br><span>                 break;</span><br><span>=
diff --git a/tests/unit_tests/openvpn/mock_ssl_dependencies=2Ec b/tests/uni=
t_tests/openvpn/mock_ssl_dependencies=2Ec</span><br><span>index b22dd89=2E=
=2E65e4635 100644</span><br><span>--- a/tests/unit_tests/openvpn/mock_ssl_d=
ependencies=2Ec</span><br><span>+++ b/tests/unit_tests/openvpn/mock_ssl_dep=
endencies=2Ec</span><br><span>@@ -64,3 +64,9 @@</span><br><span> {</span><b=
r><span>     return FAILURE;</span><br><span> }</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+do_set=
env_x509(struct env_set *es, const char *name, char *value, int depth)</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    assert_false(true);</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+}</span><br></pre><p>To view, visit <=
a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2145?usp=3Demail">chan=
ge 2145</a>=2E To unsubscribe, or for help writing mail filters, visit <a h=
ref=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E=
</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div items=
cope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link =
itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2145?us=
p=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

=
<div style=3D"display:none"> Gerrit-MessageType: newpatchset </div>
<div st=
yle=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:=
none"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Cha=
nge-Id: I76cd424b34e91f07a6d187b23a258d9dcbf7ed0f </div>
<div style=3D"disp=
lay:none"> Gerrit-Change-Number: 2145 </div>
<div style=3D"display:none"> G=
errit-PatchSet: 5 </div>
<div style=3D"display:none"> Gerrit-Owner: R=C4=83=
zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:no=
ne"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div=
>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@l=
ists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Att=
ention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>

</body></ht=
ml>
--t9y0fjeV9hY=--


--===============0375120660734595092==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============0375120660734595092==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============0375120660734595092==--

