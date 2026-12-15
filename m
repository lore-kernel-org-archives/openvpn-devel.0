Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 206E1606A31F
	for <openvpn-devel@archiver.kernel.org>; Tue, 15 Dec 2026 20:09:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=UlTBr7Wd;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=VvdtNY35;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=ERD0uGa8;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=by/3bCzG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=JEK4+Pw3ZghNsfWh8sOUSZH+fTZOgeLlBfQxs9fwqwA=; b=UlTBr7WdkLZZmH0UyMxxyCzM6i
	f4Pl+GT8EQXgE5SziQzsCaaYW5g+YyqBKAUybvXkkEH+hENBbZWd//Yaejm2vxXNRp3pzeaPJq8Oz
	LnCE5IqZDBvRpUJHufjx2eAPgvYevsZbEK0gDWJep2hYDtQwXQ1mlnYcscK3PDrZHovE=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xdYqG-000000003GP-3SJg;
	Tue, 15 Dec 2026 20:09:44 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xdYqE-000000003GI-3IT6
 for openvpn-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 20:09:42 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=4UHD+e/7D8uNrEsR/nQfIvC8LBXzZfeGlGy9SSSvN+M=; b=VvdtNY35anvAfzPXAKosmixZzZ
 03B9TbEHe6HQEPMSWAF9OQPniwGxGaE5R7bD0ixTqfWyL5pjAIXWv4B8RFX04SeZ4nQkyZPVbsxma
 Jmy2KIoTrG4WaWasfGvU9I8O4dpnWf0PrXxvwtWjVFf23nzN6dmviFatZkgXSMwReofY=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=4UHD+e/7D8uNrEsR/nQfIvC8LBXzZfeGlGy9SSSvN+M=; b=ERD0uGa86b7mAGilD8rroYF/Cg
 vUYXZlPrlJJeHEKR6CGf8mi08V//vsjqHTXdMqmO48/9pOt7uGYV67nPS1qfNtUUnCyqyH5Gyw/jK
 zdRFSgRSYRP6i9dYqhzS1AbuV6lpy/IUL8eu53D5MlWtUgOeZEFvfw7BIZJMr7xZgRmA=;
Received: from mail-wm1-f46.google.com ([209.85.128.46])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xdYqB-000000005bN-0j2P for openvpn-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 20:09:42 +0000
Received: by mail-wm1-f46.google.com with SMTP id
 5b1f17b1804b1-4bc1ec9e134so7374515e9.3
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 15 Dec 2026 12:09:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797365372; x=1797970172; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=4UHD+e/7D8uNrEsR/nQfIvC8LBXzZfeGlGy9SSSvN+M=;
 b=by/3bCzGOGdFFuIh1f7yscf7Fg8fWnZ0dyhog7oc6JpfvdgW7As0RckEhoc8zGmTbc
 PkNVvYX9IMT1xkgQsFBDlcna44FUzq/uhT597ZEwIe8f3W+G7Mxs1rW1oYp47aSk4L1f
 J7oJ9c4OBdgX2BoCtT3nkcHwE17VeyjYjhzQ4leOQf2gJUbceKIkjMGOOJe3ko43D6Ho
 kvuC0jj7hLiJzsvDzEYDpIt+3bXDutcZgJQjrVF6ns8C4QN2o0AWaS+u88z5jCjsJfA9
 4V5Pf7mfd5xCivSkBNJ5Z+Whp0+WAeogbvdR+Iymh0JwwssxjtC/z06KtqHq8tgJjkMe
 aI7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797365372; x=1797970172;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=4UHD+e/7D8uNrEsR/nQfIvC8LBXzZfeGlGy9SSSvN+M=;
 b=RW2dWPV7OCUVi2lgQCS5iBTMBfH6uINXXTADGF2vBlPRpMnh1z+oyIyRsypTimfdXA
 6vOySjywlp4NXzxHep4kHOAwR5I5HzYsTXpaUAshmd/QA/p22ZHRpfvHSyQD/2K8f1fm
 VNKbRFFP+fTn2B/hoVY0UBNJoggyZULYFA3Fr8sqKUTL1t4wHhIGWx7RxIi6tK9AAz5/
 Km/7DW6NYuWHAkd+qtCzkZF3gOUl0aZPul187zrDG5HiljGxEUYMnHFxvlff7p0zjJP/
 lAeoHqnNRausXAbkURJmJxeQxgiNHisUUtzLFiQLti1ad6uHigspbzrclPRBPYCueHAH
 6YFg==
X-Forwarded-Encrypted: i=1;
 AL+hErG6w4G5SgXj1o8MecMPoA20S6Nq/SzrVGKI2T5naOOGI9GVLQxUHGsXZvbHRWuDrec5kfOX3R00A+T3VS0w@lists.sourceforge.net
X-Gm-Message-State: AB4q+uEKJjjWajiaVeRK4npHYWvg4hHcW4NORWYVIkv0q+Sab1JU3TYT
 jieqseiA29Hzhq4ndKOqspANaz7FmjzEospaN72Qne7pNQJlKTUmrMosJTB+9KdeUeokBOh6Y4G
 y/79k46u7+DQyOxKt71lhM7GKUgvLsSMwgtkTk4zHMIS+effX+Ub7nt6GMjcBWwYzY6KX
X-Gm-Gg: AZFdTZeNirfUttoosC5E7qAKgjNC7GBq4KSkU3hzavMP5lzbyANhOcsRuOF7fUssUVm
 srdM3NJ+E6LfZE3XYd2026cwd2gEs24IcbEfH3QO1sq+EHQ8yGWWNBobIe9oVjTpy7EfvE6WQZ6
 mpxk7LpmOwq2H/EgES0SsBw5t1OUFqjaFQaDLDD8VkMJkVoX4VfPIfsSs1R/gLyh0N9XmqvebeG
 dFDP9x7ZaRmpl4RVCtDpHZpdJTKijDOnLNCrcXM3XfSVil3wlVge6hBapo71zZ1jJjuDnhUgDdC
 XAonAEz1Yh3mR7eTWvVah5PqXdCIYOJzcCiWi1RTZoUpGdF28XvlPe7AQrwtrP8jb8CGOZoIX41
 oGLJkEm9PgDQRUElKw7OXJZ1cX/w8DRnTtUXZEjyLk2GQdm86/lOBTkTXUCM+4b81rR56L6fRAN
 wWdeZmIo31GWqFW6uGQ1GndLpIYd8VWYivHPJljx4saes9k1hlCZ7Mzoyjtg2PtE2Htdhwub/MA
 X4cy50e//WHn6liTu9E2RiMHD/dV25l8qRwLXiYU8Dl70yssFBZGvzGcRVFpmh58wjsloUTkj65
 elND1ha4hbbjjHPUrrYcmwkXsJoxnNeeOEcpO4ykGbzmkYpUbNTnV1Gp9C7/uznpz8Iwg3MYaZn
 h1XTfWN5CzIdmr5b54C0LIj9mqfZhNE0noOfKuwD1jGgaxRYY4or7slEqOiyfq/Ja2OjEIcTAVf
 WFBd3JI5GcPkwwxZdnfJaQVnBfyNbeGsmsfl7B5g==
X-Received: by 2002:a05:600c:524a:b0:4bd:46dd:e650 with SMTP id
 5b1f17b1804b1-4bd9368c3bfmr2071835e9.1.1797365372242; 
 Tue, 15 Dec 2026 12:09:32 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8bfc1d61sm63796585e9.7.2026.12.15.12.09.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 12:09:31 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 15 Dec 2026 20:09:31 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: merged
X-Gerrit-PatchSet: 7
X-Gerrit-Change-Id: I76cd424b34e91f07a6d187b23a258d9dcbf7ed0f
X-Gerrit-Change-Number: 2145
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2145?usp=email>
X-Gerrit-Commit: 319a994f2be8cab83145e6adb40d816a6bd706dd
In-Reply-To: <gerrit.1793957909000.I76cd424b34e91f07a6d187b23a258d9dcbf7ed0f@gerrit.openvpn.net>
References: <gerrit.1793957909000.I76cd424b34e91f07a6d187b23a258d9dcbf7ed0f@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzkzOTU3OTA5MDAwLkk3NmNkNDI0YjM0ZTkxZjA3YTZkMTg3YjIzYTI1OGQ5ZGNiZjdlZDBmQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <bd0ee59c5cf0a5cb5e4bbe2808f2e72bb5577696-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xdYqB-000000005bN-0j2P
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
From: "Gert Doering \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: gert@greenie.muc.de, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net, frank@lichtenheld.com
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============6300344293649898109=="
X-Spam-Status: No, score=-14.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,
	SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============6300344293649898109==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="RxSHYrlfneI="; charset=UTF-8

--RxSHYrlfneI=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has submitted this change=2E ( https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2145?usp=3Demail )

Change subject: ssl_verify: share fingerpri=
nt and x509 env helpers between backends
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E

ssl_verify: share fingerprint and x509 env hel=
pers between backends

Replace x509_get_sha1_fingerprint() and x509_get_sha=
256_fingerprint()
with x509_get_fingerprint(cert, algo, gc) in both backend=
s=2E This also
removes the switch in verify_cert(), whose default case coul=
d not be
reached, as verify_hash_algo is always MD_SHA1 or MD_SHA256=2E The=

backends now switch over the enum without a default, so a new
algorithm ge=
ts a -Wswitch warning, and ASSERT on unknown values=2E

Move the identical =
do_setenv_x509() copies from the backends to
ssl_verify=2Ec, with a stub fo=
r test_ssl as for verify_cert()=2E

Change-Id: I76cd424b34e91f07a6d187b23a2=
58d9dcbf7ed0f
Signed-off-by: Razvan Cojocaru <razvanc@mailbox=2Eorg>
Acked-=
by: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit URL: https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2145
Message-Id: <20261214165652=2E6622-1-gert=
@greenie=2Emuc=2Ede>
URL: https://www=2Email-archive=2Ecom/openvpn-devel@li=
sts=2Esourceforge=2Enet/msg42685=2Ehtml
Signed-off-by: Gert Doering <gert@g=
reenie=2Emuc=2Ede>
---
M src/openvpn/ssl_verify=2Ec
M src/openvpn/ssl_verif=
y_backend=2Eh
M src/openvpn/ssl_verify_mbedtls=2Ec
M src/openvpn/ssl_verify=
_openssl=2Ec
M tests/unit_tests/openvpn/mock_ssl_dependencies=2Ec
5 files c=
hanged, 83 insertions(+), 131 deletions(-)




diff --git a/src/openvpn/ssl=
_verify=2Ec b/src/openvpn/ssl_verify=2Ec
index 2f81968=2E=2E604d5e7 100644
=
--- a/src/openvpn/ssl_verify=2Ec
+++ b/src/openvpn/ssl_verify=2Ec
@@ -53,6 =
+53,19 @@
     string_mod(str, CC_PRINT, CC_CRLF, '_');
 }
 
+void
+do_sete=
nv_x509(struct env_set *es, const char *name, char *value, int depth)
+{
+ =
   string_mod(value, CC_ANY, CC_CRLF, '?');
+    msg(D_X509_ATTR, "X509 ATT=
RIBUTE name=3D'%s' value=3D'%s' depth=3D%d", name, value, depth);
+    cons=
t size_t name_expand_size =3D 64 + strlen(name);
+    char *name_expand =3D=
 malloc(name_expand_size);
+    check_malloc_return(name_expand);
+    snpr=
intf(name_expand, name_expand_size, "X509_%d_%s", depth, name);
+    setenv=
_str(es, name_expand, value);
+    free(name_expand);
+}
+
 /*
  * Export t=
he untrusted IP address and port to the environment
  */
@@ -433,8 +446,8 @=
@
 
     /* export X509 cert fingerprints */
     {
-        struct buffer =
sha1 =3D x509_get_sha1_fingerprint(peer_cert, &gc);
-        struct buffer =
sha256 =3D x509_get_sha256_fingerprint(peer_cert, &gc);
+        struct buf=
fer sha1 =3D x509_get_fingerprint(peer_cert, MD_SHA1, &gc);
+        struct=
 buffer sha256 =3D x509_get_fingerprint(peer_cert, MD_SHA256, &gc);
 
     =
    snprintf(envname, sizeof(envname), "tls_digest_%d", cert_depth);
      =
   setenv_str(es, envname, format_hex_ex(BPTR(&sha1), BLEN(&sha1), 0, 1, ":=
", &gc));
@@ -676,31 +689,7 @@
 
     if (cert_depth =3D=3D opt->verify_has=
h_depth && opt->verify_hash)
     {
-        struct buffer cert_fp =3D { 0 =
};
-
-        switch (opt->verify_hash_algo)
-        {
-            case M=
D_SHA1:
-                cert_fp =3D x509_get_sha1_fingerprint(cert, &gc);
=
-                break;
-
-            case MD_SHA256:
-                cer=
t_fp =3D x509_get_sha256_fingerprint(cert, &gc);
-                break;
-
=
-            default:
-                /* This should normally not happen a=
t all; the algorithm used
-                 * is parsed by add_option() [op=
tions=2Ec] and set to a predefined
-                 * value in an enumerat=
ed type=2E  So if this unlikely scenario
-                 * happens, consi=
der this a failure
-                 */
-                msg(M_WARN,
-     =
               "Unexpected invalid algorithm used with "
-                 =
   "--verify-hash (%i)",
-                    opt->verify_hash_algo);
-    =
            ret =3D FAILURE;
-                goto cleanup;
-        }
+   =
     struct buffer cert_fp =3D x509_get_fingerprint(cert, opt->verify_hash_=
algo, &gc);
 
         if (BLEN(&cert_fp) =3D=3D 0)
         {
diff --git a=
/src/openvpn/ssl_verify_backend=2Eh b/src/openvpn/ssl_verify_backend=2Eh
in=
dex 46720d6=2E=2E93916b7 100644
--- a/src/openvpn/ssl_verify_backend=2Eh
++=
+ b/src/openvpn/ssl_verify_backend=2Eh
@@ -75,6 +75,17 @@
                 =
        const struct buffer *cert_hash);
 
 /*
+ * Export an X509 attribute=
 as the X509_<depth>_<name> environment variable,
+ * replacing CR and LF i=
n value with '?'=2E
+ *
+ * @param es            Environment set to add the=
 variable to
+ * @param name          Attribute name
+ * @param value      =
   Attribute value, modified in place
+ * @param depth         Depth of the=
 certificate the attribute belongs to
+ */
+void do_setenv_x509(struct env_=
set *es, const char *name, char *value, int depth);
+
+/*
  * Library-speci=
fic functions=2E
  *
  * The following functions must be implemented on a l=
ibrary-specific basis=2E
@@ -91,24 +102,16 @@
 char *x509_get_subject(openv=
pn_x509_cert_t *cert, struct gc_arena *gc);
 
 /**
- * Retrieve the certifi=
cate's SHA1 fingerprint=2E
+ * Retrieve the certificate's fingerprint=2E
  =
*
  * @param cert          Certificate to retrieve the fingerprint from=2E
=
+ * @param algo          Hash algorithm to use=2E
  * @param gc            =
Garbage collection arena to use when allocating string=2E
  *
- * @return  =
            a string containing the certificate fingerprint
+ * @return    =
          a buffer containing the certificate fingerprint
  */
-struct buff=
er x509_get_sha1_fingerprint(openvpn_x509_cert_t *cert, struct gc_arena *gc=
);
-
-/**
- * Retrieve the certificate's SHA256 fingerprint=2E
- *
- * @par=
am cert          Certificate to retrieve the fingerprint from=2E
- * @param=
 gc            Garbage collection arena to use when allocating string=2E
- =
*
- * @return              a string containing the certificate fingerprint
=
- */
-struct buffer x509_get_sha256_fingerprint(openvpn_x509_cert_t *cert, =
struct gc_arena *gc);
+struct buffer x509_get_fingerprint(openvpn_x509_cert=
_t *cert, hash_algo_type algo,
+                                   struct g=
c_arena *gc);
 
 /*
  * Retrieve the certificate's username from the specif=
ied field=2E
diff --git a/src/openvpn/ssl_verify_mbedtls=2Ec b/src/openvpn/=
ssl_verify_mbedtls=2Ec
index 3e0a4ea=2E=2E33fb9b0 100644
--- a/src/openvpn/=
ssl_verify_mbedtls=2Ec
+++ b/src/openvpn/ssl_verify_mbedtls=2Ec
@@ -76,7 +7=
6,7 @@
     }
 
     /* Remember certificate hash */
-    struct buffer cer=
t_fingerprint =3D x509_get_sha256_fingerprint(cert, &gc);
+    const struct=
 buffer cert_fingerprint =3D x509_get_fingerprint(cert, MD_SHA256, &gc);
  =
   cert_hash_remember(session, cert_depth, &cert_fingerprint);
 
     if (s=
ession->opt->verify_hash_no_ca)
@@ -529,9 +529,23 @@
     return FAILURE;
 =
}
 
-static struct buffer
-x509_get_fingerprint(const mbedtls_md_info_t *md=
_info, mbedtls_x509_crt *cert, struct gc_arena *gc)
+struct buffer
+x509_ge=
t_fingerprint(mbedtls_x509_crt *cert, hash_algo_type algo, struct gc_arena =
*gc)
 {
+    mbedtls_md_type_t md_type =3D MBEDTLS_MD_NONE;
+    switch (al=
go)
+    {
+        case MD_SHA1:
+            md_type =3D MBEDTLS_MD_SHA1;=

+            break;
+
+        case MD_SHA256:
+            md_type =3D MB=
EDTLS_MD_SHA256;
+            break;
+    }
+    ASSERT(md_type !=3D MBEDTL=
S_MD_NONE);
+
+    const mbedtls_md_info_t *md_info =3D mbedtls_md_info_fro=
m_type(md_type);
     const size_t md_size =3D mbedtls_md_get_size(md_info)=
;
     struct buffer fingerprint =3D alloc_buf_gc(md_size, gc);
     mbedtl=
s_md(md_info, cert->raw=2Ep, cert->raw=2Elen, BPTR(&fingerprint));
@@ -539,=
18 +553,6 @@
     return fingerprint;
 }
 
-struct buffer
-x509_get_sha1_fi=
ngerprint(mbedtls_x509_crt *cert, struct gc_arena *gc)
-{
-    return x509_=
get_fingerprint(mbedtls_md_info_from_type(MBEDTLS_MD_SHA1), cert, gc);
-}
-=

-struct buffer
-x509_get_sha256_fingerprint(mbedtls_x509_crt *cert, struct=
 gc_arena *gc)
-{
-    return x509_get_fingerprint(mbedtls_md_info_from_typ=
e(MBEDTLS_MD_SHA256), cert, gc);
-}
-
 char *
 x509_get_subject(mbedtls_x50=
9_crt *cert, struct gc_arena *gc)
 {
@@ -569,22 +571,6 @@
     return subje=
ct;
 }
 
-static void
-do_setenv_x509(struct env_set *es, const char *name,=
 char *value, int depth)
-{
-    char *name_expand;
-    size_t name_expand=
_size;
-
-    string_mod(value, CC_ANY, CC_CRLF, '?');
-    msg(D_X509_ATTR=
, "X509 ATTRIBUTE name=3D'%s' value=3D'%s' depth=3D%d", name, value, depth)=
;
-    name_expand_size =3D 64 + strlen(name);
-    name_expand =3D (char *=
)malloc(name_expand_size);
-    check_malloc_return(name_expand);
-    snpr=
intf(name_expand, name_expand_size, "X509_%d_%s", depth, name);
-    setenv=
_str(es, name_expand, value);
-    free(name_expand);
-}
-
 static char *
 =
asn1_buf_to_c_string(const mbedtls_asn1_buf *orig, struct gc_arena *gc)
 {
=
@@ -728,23 +714,14 @@
     {
         if (depth =3D=3D 0 || (xt->flags & XT=
_FULL_CHAIN))
         {
-            if (0 =3D=3D strcmp(xt->name, "SHA1")=
 || 0 =3D=3D strcmp(xt->name, "SHA256"))
+            const bool is_sha1 =
=3D strcmp(xt->name, "SHA1") =3D=3D 0;
+            if (is_sha1 || strcmp(x=
t->name, "SHA256") =3D=3D 0)
             {
                 /* Fingerprint=
 is not part of X509 structure */
-                struct buffer cert_hash;=

-                char *fingerprint;
-
-                if (0 =3D=3D strcmp=
(xt->name, "SHA1"))
-                {
-                    cert_hash =3D x=
509_get_sha1_fingerprint(cert, &gc);
-                }
-                el=
se
-                {
-                    cert_hash =3D x509_get_sha256_fi=
ngerprint(cert, &gc);
-                }
-
-                fingerprint =3D=

-                    format_hex_ex(BPTR(&cert_hash), BLEN(&cert_hash), 0, =
1 | FHE_CAPS, ":", &gc);
+                const hash_algo_type algo =3D is_=
sha1 ? MD_SHA1 : MD_SHA256;
+                struct buffer cert_hash =3D x5=
09_get_fingerprint(cert, algo, &gc);
+                char *fingerprint =3D=

+                    format_hex_ex(BPTR(&cert_hash), BLENZ(&cert_hash), 0,=
 1 | FHE_CAPS, ":", &gc);
                 do_setenv_x509(es, xt->name, fin=
gerprint, depth);
             }
             else
diff --git a/src/openvpn=
/ssl_verify_openssl=2Ec b/src/openvpn/ssl_verify_openssl=2Ec
index bb5d26d=
=2E=2E718680b 100644
--- a/src/openvpn/ssl_verify_openssl=2Ec
+++ b/src/ope=
nvpn/ssl_verify_openssl=2Ec
@@ -94,7 +94,7 @@
         goto cleanup;
     }=

 
-    struct buffer cert_hash =3D x509_get_sha256_fingerprint(current_cer=
t, &gc);
+    const struct buffer cert_hash =3D x509_get_fingerprint(curren=
t_cert, MD_SHA256, &gc);
     cert_hash_remember(session, X509_STORE_CTX_ge=
t_error_depth(ctx), &cert_hash);
 
     /* did peer present cert which was =
signed by our root cert? */
@@ -393,22 +393,25 @@
 }
 
 struct buffer
-x509=
_get_sha1_fingerprint(X509 *cert, struct gc_arena *gc)
+x509_get_fingerprin=
t(X509 *cert, hash_algo_type algo, struct gc_arena *gc)
 {
-    const EVP_M=
D *sha1 =3D EVP_sha1();
-    struct buffer hash =3D alloc_buf_gc((size_t)EV=
P_MD_size(sha1), gc);
-    X509_digest(cert, EVP_sha1(), BPTR(&hash), NULL)=
;
-    ASSERT(buf_inc_len(&hash, (int)EVP_MD_size(sha1)));
-    return hash=
;
-}
+    const EVP_MD *md =3D NULL;
+    switch (algo)
+    {
+        cas=
e MD_SHA1:
+            md =3D EVP_sha1();
+            break;
 
-struct bu=
ffer
-x509_get_sha256_fingerprint(X509 *cert, struct gc_arena *gc)
-{
-    =
const EVP_MD *sha256 =3D EVP_sha256();
-    struct buffer hash =3D alloc_bu=
f_gc((size_t)EVP_MD_size(sha256), gc);
-    X509_digest(cert, EVP_sha256(),=
 BPTR(&hash), NULL);
-    ASSERT(buf_inc_len(&hash, (int)EVP_MD_size(sha256=
)));
+        case MD_SHA256:
+            md =3D EVP_sha256();
+          =
  break;
+    }
+    ASSERT(md);
+
+    const int md_size =3D (int)EVP_MD_s=
ize(md);
+    struct buffer hash =3D alloc_buf_gc((size_t)md_size, gc);
+  =
  X509_digest(cert, md, BPTR(&hash), NULL);
+    ASSERT(buf_inc_len(&hash, =
md_size));
     return hash;
 }
 
@@ -501,23 +504,6 @@
     }
 }
 
-/* work=
er method for setenv_x509_track */
-static void
-do_setenv_x509(struct env_=
set *es, const char *name, char *value, int depth)
-{
-    char *name_expan=
d;
-    size_t name_expand_size;
-
-    string_mod(value, CC_ANY, CC_CRLF, =
'?');
-    msg(D_X509_ATTR, "X509 ATTRIBUTE name=3D'%s' value=3D'%s' depth=
=3D%d", name, value, depth);
-    name_expand_size =3D 64 + strlen(name);
-=
    name_expand =3D (char *)malloc(name_expand_size);
-    check_malloc_ret=
urn(name_expand);
-    snprintf(name_expand, name_expand_size, "X509_%d_%s"=
, depth, name);
-    setenv_str(es, name_expand, value);
-    free(name_exp=
and);
-}
-
 void
 x509_setenv_track(const struct x509_track *xt, struct env=
_set *es, const int depth, X509 *x509)
 {
@@ -539,19 +525,10 @@
           =
      case NID_sha1:
                 case NID_sha256:
                 {
-=
                    struct buffer fp_buf;
-                    char *fp_str=
 =3D NULL;
-
-                    if (xt->nid =3D=3D NID_sha1)
-           =
         {
-                        fp_buf =3D x509_get_sha1_fingerprint(x5=
09, &gc);
-                    }
-                    else
-               =
     {
-                        fp_buf =3D x509_get_sha256_fingerprint(x509=
, &gc);
-                    }
-
-                    fp_str =3D format_hex=
_ex(BPTR(&fp_buf), BLEN(&fp_buf), 0, 1 | FHE_CAPS, ":", &gc);
+            =
        const hash_algo_type algo =3D xt->nid =3D=3D NID_sha1 ? MD_SHA1 : M=
D_SHA256;
+                    struct buffer fp_buf =3D x509_get_fingerprin=
t(x509, algo, &gc);
+                    char *fp_str =3D
+                =
        format_hex_ex(BPTR(&fp_buf), BLENZ(&fp_buf), 0, 1 | FHE_CAPS, ":", =
&gc);
                     do_setenv_x509(es, xt->name, fp_str, depth);
   =
              }
                 break;
diff --git a/tests/unit_tests/openv=
pn/mock_ssl_dependencies=2Ec b/tests/unit_tests/openvpn/mock_ssl_dependenci=
es=2Ec
index b22dd89=2E=2E65e4635 100644
--- a/tests/unit_tests/openvpn/moc=
k_ssl_dependencies=2Ec
+++ b/tests/unit_tests/openvpn/mock_ssl_dependencies=
=2Ec
@@ -64,3 +64,9 @@
 {
     return FAILURE;
 }
+
+void
+do_setenv_x509(s=
truct env_set *es, const char *name, char *value, int depth)
+{
+    assert=
_false(true);
+}

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openv=
pn/+/2145?usp=3Demail
To unsubscribe, or for help writing mail filters, vis=
it https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType:=
 merged
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I76=
cd424b34e91f07a6d187b23a258d9dcbf7ed0f
Gerrit-Change-Number: 2145
Gerrit-Pa=
tchSet: 7
Gerrit-Owner: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit=
-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Frank=
 Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-CC: openvpn-devel <openvpn-de=
vel@lists=2Esourceforge=2Enet>

--RxSHYrlfneI=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>submitted</strong> this change=2E</p><p><a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2145?usp=3Demail">View Change</a></p><div style=3D"w=
hite-space:pre-wrap"></div><pre class=3D"blocks" style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;">ssl_verify: share fingerprint and =
x509 env helpers between backends<br><br>Replace x509_get_sha1_fingerprint(=
) and x509_get_sha256_fingerprint()<br>with x509_get_fingerprint(cert, algo=
, gc) in both backends=2E This also<br>removes the switch in verify_cert(),=
 whose default case could not be<br>reached, as verify_hash_algo is always =
MD_SHA1 or MD_SHA256=2E The<br>backends now switch over the enum without a =
default, so a new<br>algorithm gets a -Wswitch warning, and ASSERT on unkno=
wn values=2E<br><br>Move the identical do_setenv_x509() copies from the bac=
kends to<br>ssl_verify=2Ec, with a stub for test_ssl as for verify_cert()=
=2E<br><br>Change-Id: I76cd424b34e91f07a6d187b23a258d9dcbf7ed0f<br>Signed-o=
ff-by: Razvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt;<br>Acked-by: Frank Lic=
htenheld &lt;frank@lichtenheld=2Ecom&gt;<br>Gerrit URL: https://gerrit=2Eop=
envpn=2Enet/c/openvpn/+/2145<br>Message-Id: &lt;20261214165652=2E6622-1-ger=
t@greenie=2Emuc=2Ede&gt;<br>URL: https://www=2Email-archive=2Ecom/openvpn-d=
evel@lists=2Esourceforge=2Enet/msg42685=2Ehtml<br>Signed-off-by: Gert Doeri=
ng &lt;gert@greenie=2Emuc=2Ede&gt;<br>---<br>M src/openvpn/ssl_verify=2Ec<b=
r>M src/openvpn/ssl_verify_backend=2Eh<br>M src/openvpn/ssl_verify_mbedtls=
=2Ec<br>M src/openvpn/ssl_verify_openssl=2Ec<br>M tests/unit_tests/openvpn/=
mock_ssl_dependencies=2Ec<br>5 files changed, 83 insertions(+), 131 deletio=
ns(-)<br><br></pre>
<pre style=3D"font-family: monospace,monospace; white-s=
pace: pre-wrap;"><span>diff --git a/src/openvpn/ssl_verify=2Ec b/src/openvp=
n/ssl_verify=2Ec</span><br><span>index 2f81968=2E=2E604d5e7 100644</span><b=
r><span>--- a/src/openvpn/ssl_verify=2Ec</span><br><span>+++ b/src/openvpn/=
ssl_verify=2Ec</span><br><span>@@ -53,6 +53,19 @@</span><br><span>     stri=
ng_mod(str, CC_PRINT, CC_CRLF, &#39;_&#39;);</span><br><span> }</span><br><=
span> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+void</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+do_setenv_x509(struct env_se=
t *es, const char *name, char *value, int depth)</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    string_mod(value, CC_ANY, CC_CRLF, &#39;?&#39;);</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    msg(D_X509_ATTR, &quot;X509=
 ATTRIBUTE name=3D&#39;%s&#39; value=3D&#39;%s&#39; depth=3D%d&quot;, name,=
 value, depth);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
const size_t name_expand_size =3D 64 + strlen(name);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    char *name_expand =3D malloc(name_exp=
and_size);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    check=
_malloc_return(name_expand);</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    snprintf(name_expand, name_expand_size, &quot;X509_%d_%s&quot;=
, depth, name);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
setenv_str(es, name_expand, value);</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    free(name_expand);</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+</span><br><span> /*</span><br><span>  * Export the untrusted IP address a=
nd port to the environment</span><br><span>  */</span><br><span>@@ -433,8 +=
446,8 @@</span><br><span> </span><br><span>     /* export X509 cert fingerp=
rints */</span><br><span>     {</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-        struct buffer sha1 =3D x509_get_sha1_fingerprint(peer_cer=
t, &amp;gc);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        s=
truct buffer sha256 =3D x509_get_sha256_fingerprint(peer_cert, &amp;gc);</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+        struct buffer =
sha1 =3D x509_get_fingerprint(peer_cert, MD_SHA1, &amp;gc);</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+        struct buffer sha256 =3D x5=
09_get_fingerprint(peer_cert, MD_SHA256, &amp;gc);</span><br><span> </span>=
<br><span>         snprintf(envname, sizeof(envname), &quot;tls_digest_%d&q=
uot;, cert_depth);</span><br><span>         setenv_str(es, envname, format_=
hex_ex(BPTR(&amp;sha1), BLEN(&amp;sha1), 0, 1, &quot;:&quot;, &amp;gc));</s=
pan><br><span>@@ -676,31 +689,7 @@</span><br><span> </span><br><span>     i=
f (cert_depth =3D=3D opt-&gt;verify_hash_depth &amp;&amp; opt-&gt;verify_ha=
sh)</span><br><span>     {</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-        struct buffer cert_fp =3D { 0 };</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-        switch (opt-&gt;verify_hash_algo)</span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-        {</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-            case MD_SHA1:</span><br><span style=3D"color: hsl(0,=
 100%, 40%);">-                cert_fp =3D x509_get_sha1_fingerprint(cert, =
&amp;gc);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-            =
    break;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-            case MD_SHA256:</spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">-                cert_fp =
=3D x509_get_sha256_fingerprint(cert, &amp;gc);</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-                break;</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-            default:</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-                /* This should normally not happen at all; the algorit=
hm used</span><br><span style=3D"color: hsl(0, 100%, 40%);">-              =
   * is parsed by add_option() [options=2Ec] and set to a predefined</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-                 * value in =
an enumerated type=2E  So if this unlikely scenario</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-                 * happens, consider this a=
 failure</span><br><span style=3D"color: hsl(0, 100%, 40%);">-             =
    */</span><br><span style=3D"color: hsl(0, 100%, 40%);">-               =
 msg(M_WARN,</span><br><span style=3D"color: hsl(0, 100%, 40%);">-         =
           &quot;Unexpected invalid algorithm used with &quot;</span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">-                    &quot;--verify=
-hash (%i)&quot;,</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    =
                opt-&gt;verify_hash_algo);</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-                ret =3D FAILURE;</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-                goto cleanup;</span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-        }</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+        struct buffer cert_fp =3D x509_get_fi=
ngerprint(cert, opt-&gt;verify_hash_algo, &amp;gc);</span><br><span> </span=
><br><span>         if (BLEN(&amp;cert_fp) =3D=3D 0)</span><br><span>      =
   {</span><br><span>diff --git a/src/openvpn/ssl_verify_backend=2Eh b/src/=
openvpn/ssl_verify_backend=2Eh</span><br><span>index 46720d6=2E=2E93916b7 1=
00644</span><br><span>--- a/src/openvpn/ssl_verify_backend=2Eh</span><br><s=
pan>+++ b/src/openvpn/ssl_verify_backend=2Eh</span><br><span>@@ -75,6 +75,1=
7 @@</span><br><span>                         const struct buffer *cert_has=
h);</span><br><span> </span><br><span> /*</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+ * Export an X509 attribute as the X509_&lt;depth&gt;=
_&lt;name&gt; environment variable,</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+ * replacing CR and LF in value with &#39;?&#39;=2E</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+ * @param es            Environment set to a=
dd the variable to</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
* @param name          Attribute name</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+ * @param value         Attribute value, modified in plac=
e</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * @param depth   =
      Depth of the certificate the attribute belongs to</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+ */</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+void do_setenv_x509(struct env_set *es, const char *nam=
e, char *value, int depth);</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/*</span><b=
r><span>  * Library-specific functions=2E</span><br><span>  *</span><br><sp=
an>  * The following functions must be implemented on a library-specific ba=
sis=2E</span><br><span>@@ -91,24 +102,16 @@</span><br><span> char *x509_get=
_subject(openvpn_x509_cert_t *cert, struct gc_arena *gc);</span><br><span> =
</span><br><span> /**</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
 * Retrieve the certificate&#39;s SHA1 fingerprint=2E</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+ * Retrieve the certificate&#39;s fingerp=
rint=2E</span><br><span>  *</span><br><span>  * @param cert          Certif=
icate to retrieve the fingerprint from=2E</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+ * @param algo          Hash algorithm to use=2E</spa=
n><br><span>  * @param gc            Garbage collection arena to use when a=
llocating string=2E</span><br><span>  *</span><br><span style=3D"color: hsl=
(0, 100%, 40%);">- * @return              a string containing the certifica=
te fingerprint</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * @r=
eturn              a buffer containing the certificate fingerprint</span><b=
r><span>  */</span><br><span style=3D"color: hsl(0, 100%, 40%);">-struct bu=
ffer x509_get_sha1_fingerprint(openvpn_x509_cert_t *cert, struct gc_arena *=
gc);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-/**</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">- * Retrieve the certificate&#39;s SHA256 fingerprint=2E<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">- *</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">- * @param cert          Certificate to re=
trieve the fingerprint from=2E</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">- * @param gc            Garbage collection arena to use when alloc=
ating string=2E</span><br><span style=3D"color: hsl(0, 100%, 40%);">- *</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">- * @return              a=
 string containing the certificate fingerprint</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">- */</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-struct buffer x509_get_sha256_fingerprint(openvpn_x509_cert_t *cert,=
 struct gc_arena *gc);</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+struct buffer x509_get_fingerprint(openvpn_x509_cert_t *cert, hash_algo_=
type algo,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+         =
                          struct gc_arena *gc);</span><br><span> </span><br=
><span> /*</span><br><span>  * Retrieve the certificate&#39;s username from=
 the specified field=2E</span><br><span>diff --git a/src/openvpn/ssl_verify=
_mbedtls=2Ec b/src/openvpn/ssl_verify_mbedtls=2Ec</span><br><span>index 3e0=
a4ea=2E=2E33fb9b0 100644</span><br><span>--- a/src/openvpn/ssl_verify_mbedt=
ls=2Ec</span><br><span>+++ b/src/openvpn/ssl_verify_mbedtls=2Ec</span><br><=
span>@@ -76,7 +76,7 @@</span><br><span>     }</span><br><span> </span><br><=
span>     /* Remember certificate hash */</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-    struct buffer cert_fingerprint =3D x509_get_sha256_=
fingerprint(cert, &amp;gc);</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    const struct buffer cert_fingerprint =3D x509_get_fingerprint(c=
ert, MD_SHA256, &amp;gc);</span><br><span>     cert_hash_remember(session, =
cert_depth, &amp;cert_fingerprint);</span><br><span> </span><br><span>     =
if (session-&gt;opt-&gt;verify_hash_no_ca)</span><br><span>@@ -529,9 +529,2=
3 @@</span><br><span>     return FAILURE;</span><br><span> }</span><br><spa=
n> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-static struct buff=
er</span><br><span style=3D"color: hsl(0, 100%, 40%);">-x509_get_fingerprin=
t(const mbedtls_md_info_t *md_info, mbedtls_x509_crt *cert, struct gc_arena=
 *gc)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+struct buffer<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+x509_get_fingerprint=
(mbedtls_x509_crt *cert, hash_algo_type algo, struct gc_arena *gc)</span><b=
r><span> {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    mbedt=
ls_md_type_t md_type =3D MBEDTLS_MD_NONE;</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    switch (algo)</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+        case MD_SHA1:</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+            md_type =3D MBEDTLS_MD_SHA1;</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+            break;</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+        case MD_SHA256:</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+            md_type =3D MBEDTLS_MD_SHA256;</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+            break;</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    ASSERT(md_type !=3D MBEDTLS_MD_NONE);</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    const mbedtls_md_info_t *md_info =3D mbedtls_md=
_info_from_type(md_type);</span><br><span>     const size_t md_size =3D mbe=
dtls_md_get_size(md_info);</span><br><span>     struct buffer fingerprint =
=3D alloc_buf_gc(md_size, gc);</span><br><span>     mbedtls_md(md_info, cer=
t-&gt;raw=2Ep, cert-&gt;raw=2Elen, BPTR(&amp;fingerprint));</span><br><span=
>@@ -539,18 +553,6 @@</span><br><span>     return fingerprint;</span><br><s=
pan> }</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-struct buffer</span><br><span style=3D"color: hsl(0, 100%, 40%);">-x509_=
get_sha1_fingerprint(mbedtls_x509_crt *cert, struct gc_arena *gc)</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-{</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-    return x509_get_fingerprint(mbedtls_md_info_fro=
m_type(MBEDTLS_MD_SHA1), cert, gc);</span><br><span style=3D"color: hsl(0, =
100%, 40%);">-}</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-struct buffer</span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-x509_get_sha256_fingerprint(mbedtls=
_x509_crt *cert, struct gc_arena *gc)</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-{</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    =
return x509_get_fingerprint(mbedtls_md_info_from_type(MBEDTLS_MD_SHA256), c=
ert, gc);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-}</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span> char *</span><=
br><span> x509_get_subject(mbedtls_x509_crt *cert, struct gc_arena *gc)</sp=
an><br><span> {</span><br><span>@@ -569,22 +571,6 @@</span><br><span>     r=
eturn subject;</span><br><span> }</span><br><span> </span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-static void</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-do_setenv_x509(struct env_set *es, const char *name, =
char *value, int depth)</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-{</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    char *name_exp=
and;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    size_t name_e=
xpand_size;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-    string_mod(value, CC_ANY, C=
C_CRLF, &#39;?&#39;);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
    msg(D_X509_ATTR, &quot;X509 ATTRIBUTE name=3D&#39;%s&#39; value=3D&#39;=
%s&#39; depth=3D%d&quot;, name, value, depth);</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-    name_expand_size =3D 64 + strlen(name);</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-    name_expand =3D (char *)=
malloc(name_expand_size);</span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-    check_malloc_return(name_expand);</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-    snprintf(name_expand, name_expand_size, &quot;X509_=
%d_%s&quot;, depth, name);</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-    setenv_str(es, name_expand, value);</span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-    free(name_expand);</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-}</span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-</span><br><span> static char *</span><br><span> asn1_buf_to_c_string(c=
onst mbedtls_asn1_buf *orig, struct gc_arena *gc)</span><br><span> {</span>=
<br><span>@@ -728,23 +714,14 @@</span><br><span>     {</span><br><span>    =
     if (depth =3D=3D 0 || (xt-&gt;flags &amp; XT_FULL_CHAIN))</span><br><s=
pan>         {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-       =
     if (0 =3D=3D strcmp(xt-&gt;name, &quot;SHA1&quot;) || 0 =3D=3D strcmp(=
xt-&gt;name, &quot;SHA256&quot;))</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+            const bool is_sha1 =3D strcmp(xt-&gt;name, &quot;=
SHA1&quot;) =3D=3D 0;</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+            if (is_sha1 || strcmp(xt-&gt;name, &quot;SHA256&quot;) =3D=3D=
 0)</span><br><span>             {</span><br><span>                 /* Fing=
erprint is not part of X509 structure */</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-                struct buffer cert_hash;</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-                char *fingerprint;</s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-                if (0 =3D=3D strcmp(xt-&gt;=
name, &quot;SHA1&quot;))</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-                {</span><br><span style=3D"color: hsl(0, 100%, 40%);">- =
                   cert_hash =3D x509_get_sha1_fingerprint(cert, &amp;gc);<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-                }</spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">-                else</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-                {</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-                    cert_hash =
=3D x509_get_sha256_fingerprint(cert, &amp;gc);</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-                }</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-                fingerprint =3D</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-                    format_hex_ex(BPTR(&amp;cert_hash), BLEN(&am=
p;cert_hash), 0, 1 | FHE_CAPS, &quot;:&quot;, &amp;gc);</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+                const hash_algo_type al=
go =3D is_sha1 ? MD_SHA1 : MD_SHA256;</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+                struct buffer cert_hash =3D x509_get_fing=
erprint(cert, algo, &amp;gc);</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+                char *fingerprint =3D</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+                    format_hex_ex(BPTR(&amp;cer=
t_hash), BLENZ(&amp;cert_hash), 0, 1 | FHE_CAPS, &quot;:&quot;, &amp;gc);</=
span><br><span>                 do_setenv_x509(es, xt-&gt;name, fingerprint=
, depth);</span><br><span>             }</span><br><span>             else<=
/span><br><span>diff --git a/src/openvpn/ssl_verify_openssl=2Ec b/src/openv=
pn/ssl_verify_openssl=2Ec</span><br><span>index bb5d26d=2E=2E718680b 100644=
</span><br><span>--- a/src/openvpn/ssl_verify_openssl=2Ec</span><br><span>+=
++ b/src/openvpn/ssl_verify_openssl=2Ec</span><br><span>@@ -94,7 +94,7 @@</=
span><br><span>         goto cleanup;</span><br><span>     }</span><br><spa=
n> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-    struct buffer =
cert_hash =3D x509_get_sha256_fingerprint(current_cert, &amp;gc);</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    const struct buffer cert_=
hash =3D x509_get_fingerprint(current_cert, MD_SHA256, &amp;gc);</span><br>=
<span>     cert_hash_remember(session, X509_STORE_CTX_get_error_depth(ctx),=
 &amp;cert_hash);</span><br><span> </span><br><span>     /* did peer presen=
t cert which was signed by our root cert? */</span><br><span>@@ -393,22 +39=
3,25 @@</span><br><span> }</span><br><span> </span><br><span> struct buffer=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-x509_get_sha1_fingerp=
rint(X509 *cert, struct gc_arena *gc)</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+x509_get_fingerprint(X509 *cert, hash_algo_type algo, str=
uct gc_arena *gc)</span><br><span> {</span><br><span style=3D"color: hsl(0,=
 100%, 40%);">-    const EVP_MD *sha1 =3D EVP_sha1();</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-    struct buffer hash =3D alloc_buf_gc((si=
ze_t)EVP_MD_size(sha1), gc);</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-    X509_digest(cert, EVP_sha1(), BPTR(&amp;hash), NULL);</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-    ASSERT(buf_inc_len(&amp;hash=
, (int)EVP_MD_size(sha1)));</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-    return hash;</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    const EVP_MD =
*md =3D NULL;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    sw=
itch (algo)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+        case MD_SHA1:<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+            md =3D E=
VP_sha1();</span><br><span style=3D"color: hsl(120, 100%, 40%);">+         =
   break;</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-struct buffer</span><br><span style=3D"color: hsl(0, 100%, 40%);">-x5=
09_get_sha256_fingerprint(X509 *cert, struct gc_arena *gc)</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-{</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-    const EVP_MD *sha256 =3D EVP_sha256();</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-    struct buffer hash =3D alloc_buf_=
gc((size_t)EVP_MD_size(sha256), gc);</span><br><span style=3D"color: hsl(0,=
 100%, 40%);">-    X509_digest(cert, EVP_sha256(), BPTR(&amp;hash), NULL);<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-    ASSERT(buf_inc_len=
(&amp;hash, (int)EVP_MD_size(sha256)));</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+        case MD_SHA256:</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+            md =3D EVP_sha256();</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+            break;</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    ASSERT(md);</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   const int md_size =3D (int)EVP_MD_size(md);</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    struct buffer hash =3D alloc_buf_gc((size_t)=
md_size, gc);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    X5=
09_digest(cert, md, BPTR(&amp;hash), NULL);</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    ASSERT(buf_inc_len(&amp;hash, md_size));</span>=
<br><span>     return hash;</span><br><span> }</span><br><span> </span><br>=
<span>@@ -501,23 +504,6 @@</span><br><span>     }</span><br><span> }</span>=
<br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-/* worker =
method for setenv_x509_track */</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-static void</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
do_setenv_x509(struct env_set *es, const char *name, char *value, int depth=
)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-{</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-    char *name_expand;</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-    size_t name_expand_size;</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-    string_mod(value, CC_ANY, CC_CRLF, &#39;?&#39;);<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-    msg(D_X509_ATTR, &=
quot;X509 ATTRIBUTE name=3D&#39;%s&#39; value=3D&#39;%s&#39; depth=3D%d&quo=
t;, name, value, depth);</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-    name_expand_size =3D 64 + strlen(name);</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-    name_expand =3D (char *)malloc(name_expand_siz=
e);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    check_malloc_r=
eturn(name_expand);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-  =
  snprintf(name_expand, name_expand_size, &quot;X509_%d_%s&quot;, depth, na=
me);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    setenv_str(es=
, name_expand, value);</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-    free(name_expand);</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-}</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span> =
void</span><br><span> x509_setenv_track(const struct x509_track *xt, struct=
 env_set *es, const int depth, X509 *x509)</span><br><span> {</span><br><sp=
an>@@ -539,19 +525,10 @@</span><br><span>                 case NID_sha1:</s=
pan><br><span>                 case NID_sha256:</span><br><span>           =
      {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-              =
      struct buffer fp_buf;</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-                    char *fp_str =3D NULL;</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-                    if (xt-&gt;nid =3D=3D NID_sha1)</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-                    {</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-                        fp_buf =3D x509=
_get_sha1_fingerprint(x509, &amp;gc);</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-                    }</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-                    else</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-                    {</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-                        fp_buf =3D x509_get_sha256_finge=
rprint(x509, &amp;gc);</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-                    }</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-</span><br><span style=3D"color: hsl(0, 100%, 40%);">-                    =
fp_str =3D format_hex_ex(BPTR(&amp;fp_buf), BLEN(&amp;fp_buf), 0, 1 | FHE_C=
APS, &quot;:&quot;, &amp;gc);</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+                    const hash_algo_type algo =3D xt-&gt;nid =3D=
=3D NID_sha1 ? MD_SHA1 : MD_SHA256;</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+                    struct buffer fp_buf =3D x509_get_finge=
rprint(x509, algo, &amp;gc);</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+                    char *fp_str =3D</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+                        format_hex_ex(BPTR(&amp;f=
p_buf), BLENZ(&amp;fp_buf), 0, 1 | FHE_CAPS, &quot;:&quot;, &amp;gc);</span=
><br><span>                     do_setenv_x509(es, xt-&gt;name, fp_str, dep=
th);</span><br><span>                 }</span><br><span>                 br=
eak;</span><br><span>diff --git a/tests/unit_tests/openvpn/mock_ssl_depende=
ncies=2Ec b/tests/unit_tests/openvpn/mock_ssl_dependencies=2Ec</span><br><s=
pan>index b22dd89=2E=2E65e4635 100644</span><br><span>--- a/tests/unit_test=
s/openvpn/mock_ssl_dependencies=2Ec</span><br><span>+++ b/tests/unit_tests/=
openvpn/mock_ssl_dependencies=2Ec</span><br><span>@@ -64,3 +64,9 @@</span><=
br><span> {</span><br><span>     return FAILURE;</span><br><span> }</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+void</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+do_setenv_x509(struct env_set *es, const char *name, char *va=
lue, int depth)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_false(true)=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br></pre>=
<p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/214=
5?usp=3Demail">change 2145</a>=2E To unsubscribe, or for help writing mail =
filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Dema=
il">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/Email=
Message"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg=
/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2145?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Chan=
ge"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: merged =
</div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div sty=
le=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:non=
e"> Gerrit-Change-Id: I76cd424b34e91f07a6d187b23a258d9dcbf7ed0f </div>
<div=
 style=3D"display:none"> Gerrit-Change-Number: 2145 </div>
<div style=3D"di=
splay:none"> Gerrit-PatchSet: 7 </div>
<div style=3D"display:none"> Gerrit-=
Owner: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=
=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=
=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Frank Licht=
enheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> =
Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </=
div>

</body></html>
--RxSHYrlfneI=--


--===============6300344293649898109==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============6300344293649898109==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============6300344293649898109==--

