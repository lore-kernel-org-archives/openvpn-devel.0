Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58BBC606A31D
	for <openvpn-devel@archiver.kernel.org>; Tue, 15 Dec 2026 20:09:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=iyLxKczL;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=CbOfofVf;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=kn4RyHFJ;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=Ozot7gJF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=etA8mm+r12RxV3vcxK5fuONFwdVOI7EMvl5yEgppXSo=; b=iyLxKczLE3Fu9kmIJtTVDGN0wg
	1WbTTbG6tAN+fzlWl0ouaHFvLkx6Ex2tWEZe1a0fd4/oJF8Yq3DxnCiZGc092B/OFS4TB0qmgH+B1
	INStUj+7XRUifV36DZPijlLgI4XkhjS6ppclzpurFm54Cstmk/5CRUiDSx8Y8NCXpZX8=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xdYqG-000000005Ri-0DAt;
	Tue, 15 Dec 2026 20:09:44 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xdYqE-000000005Rb-3IYV
 for openvpn-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 20:09:42 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=eeQu4MaFNgcgmQGDL6ZZdeyXIeAiEwcv+onbaLf4uaI=; b=CbOfofVf9haCbRGfu2Dz9nfg+E
 cbp3tF4nHf/61wya0KGrHqTFffzmtAM2m81+AovdVzIlV8jjPBdTKNBvadIuVU543UnKD//uOo5GP
 NHBRK/0x0T38zLLKsrsVoLpU4fdqA4vzoygwWiYdWZjxHIEng3lSAg+ozda7MoRI2gQs=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=eeQu4MaFNgcgmQGDL6ZZdeyXIeAiEwcv+onbaLf4uaI=; b=kn4RyHFJNKSk1TSc82oU10oqhr
 ctI6owIlAFMb8kQktUuXu0K6goc1aAhOHc03c6dV/HdAomC0eqPnfBHgnNAOZGGG06i0KFM9sYXiy
 NLpzkwvFo8yfvPKSzwZn0DttEnYMqKAh5BebH/xSeh5ou136HSMAHXNRLDn8qgr7u9Gw=;
Received: from mail-wr1-f47.google.com ([209.85.221.47])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xdYqA-000000004bB-1Muu for openvpn-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 20:09:42 +0000
Received: by mail-wr1-f47.google.com with SMTP id
 ffacd0b85a97d-4aa5833c263so892736f8f.2
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 15 Dec 2026 12:09:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797365372; x=1797970172; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=eeQu4MaFNgcgmQGDL6ZZdeyXIeAiEwcv+onbaLf4uaI=;
 b=Ozot7gJFsAwTH6fVasyXzSINgISWJujyJ2F3LPgcq4PSottEe2dhCFPe3KoeXudgC1
 M629eKHDtaUbJrwq/jsY+0cDQ1L5fhCwrsDdiE7tN3liP8S0ye3mUJ+aiOh5WL7BSHuR
 4m4V+RY2Y+gUJ0OYoiz7ULnG/wxu/biLsOiEYU+KtSJJd3HUEnLTYS9BCG90L7KfVce5
 zCjfQT5srBe5hJIdKtOh+vshLUAxUgWAKMawP7B49OKQkFfwcQjowZo6dP4OxRZ81Zmb
 mMrgsuE39kx2TYdbrxTPpPKlATwE0oZB5M+2JcNjQb7FWzHNj0oZUeQ/8jWEujTLTRm9
 pi8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797365372; x=1797970172;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=eeQu4MaFNgcgmQGDL6ZZdeyXIeAiEwcv+onbaLf4uaI=;
 b=ZGVLxfYnA0A6C1zkv3zpB4iktsMwRtMXPhPYlgdL4w4BIwxjALSTAttMlzI2TBQVqO
 SX7aIFeXiv60dwTZgPXYEl1DWtRoxu4fsWBovkWzFnQLQ28nuHmDpH6cucK7dp2XKVWF
 V5wdkcs08miAS4gD97AJUEHkKX0vipmOOCH8eWtlFef+8MnBo2y5YaFNtOb+iPkt4uVF
 Z0cNFWVWUqVsL6fqOQ6f0nzBGzmHuhEus4WiRSWotrLZzsf1YXaxsZj7YSZV8mPo3kIf
 HRYGPiaoizYo6ZUQ5J9RHVOz9OAzINCW3vQAQQ2k3xb/1MbutN7dYaonqzGFgzeOEMp7
 xqQw==
X-Gm-Message-State: AB4q+uGwAxl6oCCeHOsCuVrU1y8ICmh0t9Gdqf/HWt67Fl9Gn9xJI7e7
 yeAstlLE0mtyIj3jWR0Sa7AY/EWI/Sjq/UiMu8biF4d+4dLSUij/GDfy51CHq8NXlU+wsM1c9EF
 BlEzE0j2f0oGpaUaeu6C8GaSbaCY0KM8eJ6Wwx/UznT0mPzodPQM6o4bHWEYtoOgcp9vP
X-Gm-Gg: AZFdTZd5JH6bTFc3rFYByTeJ6rxlqcyzY2l8WK3acnee+o6FbUKDwMz/J+AWahubuWM
 ncFdpfC/+bswfKCgDhjTvfHI5c3Qg/lZ4zNQfgk45YEo9ar7El3f8NXCQW/MW+6ClnYIxxKZbe9
 mcrcp1ag2xmICqYvv861zac4WUaSUIrm92pbhmGMSZnF75f+xiXxxV/Qa9CzNEb5cwF7v8JmvHH
 XNbdfyKUUGCTjm2YqcpCMXXqVdP/Uo4eVZoOS/GhRYckqcsVq7TQ/qbszY92dLBuqflYi+Jjwkg
 TA751SV1w8aiqLX0OT0s5nSikYduJmFMaK14HlewyiIoHp2amHu2XXbBybfb0tDeLwJcZR3n8xN
 ZWY/p1cSxWANo51CSOYnnv80wL0/eoQsZyk4SG9n4XAdZ6m5tRgyA6TyeKQ50XVO9H3opIzO+YM
 Ii3O0tD7lSbQC0UoHc3b5OPnVhIXQOvBv2veA/+YJNfSzr2QN3MwtZGbv2bIu4kqfMHw3IPgDBM
 BJStFAwB1bAOVV+WVAW3dPFV+xnpHKMP7qCjDZY2ElWwxWDOIGeL0S57wFHR0GkCNcv7bTxKyIy
 jtVLt+6G4dKqO3aiALzmITYsNTnDvI50hhgpR/70HYa22T0Cu7QQhx/NBBMaGF0Zgm5g702+T+Q
 EOyLaNAUNv0EwrmL7H+EwkSVLor6kFC67QyS+Qiuv9MtY25nNGZuWkLzBYOgTW7wXVRRgL/iMzu
 /yZryltW0B3Nw7duCnLEnliWdRtAIW62WMRDBFxPo=
X-Received: by 2002:a5d:5f43:0:b0:4e2:96e7:3480 with SMTP id
 ffacd0b85a97d-4ea5d751d9dmr623715f8f.22.1797365371381; 
 Tue, 15 Dec 2026 12:09:31 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5be5c673sm591955f8f.26.2026.12.15.12.09.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 12:09:30 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 15 Dec 2026 20:09:30 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>,
 Arne Schwabe <arne-openvpn@rfc2549.org>,
 Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 7
X-Gerrit-Change-Id: I76cd424b34e91f07a6d187b23a258d9dcbf7ed0f
X-Gerrit-Change-Number: 2145
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2145?usp=email>
X-Gerrit-Commit: 319a994f2be8cab83145e6adb40d816a6bd706dd
In-Reply-To: <gerrit.1793957909000.I76cd424b34e91f07a6d187b23a258d9dcbf7ed0f@gerrit.openvpn.net>
References: <gerrit.1793957909000.I76cd424b34e91f07a6d187b23a258d9dcbf7ed0f@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzkzOTU3OTA5MDAwLkk3NmNkNDI0YjM0ZTkxZjA3YTZkMTg3YjIzYTI1OGQ5ZGNiZjdlZDBmQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <bd0ee59c5cf0a5cb5e4bbe2808f2e72bb5577696-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xdYqA-000000004bB-1Muu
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
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============3796014819091121661=="
X-Spam-Status: No, score=-14.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,
	SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3796014819091121661==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="f9CzhHqEWHI="; charset=UTF-8

--f9CzhHqEWHI=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has uploaded a new patch set (#7) to the change originally cre=
ated by R=C4=83zvan Cojocaru=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/=
+/2145?usp=3Demail )

The following approvals got outdated and were removed=
:
Code-Review+2 by Frank Lichtenheld


Change subject: ssl_verify: share fi=
ngerprint and x509 env helpers between backends
=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

ssl_verify: share fingerprint and x509 e=
nv helpers between backends

Replace x509_get_sha1_fingerprint() and x509_g=
et_sha256_fingerprint()
with x509_get_fingerprint(cert, algo, gc) in both b=
ackends=2E This also
removes the switch in verify_cert(), whose default cas=
e could not be
reached, as verify_hash_algo is always MD_SHA1 or MD_SHA256=
=2E The
backends now switch over the enum without a default, so a new
algor=
ithm gets a -Wswitch warning, and ASSERT on unknown values=2E

Move the ide=
ntical do_setenv_x509() copies from the backends to
ssl_verify=2Ec, with a =
stub for test_ssl as for verify_cert()=2E

Change-Id: I76cd424b34e91f07a6d1=
87b23a258d9dcbf7ed0f
Signed-off-by: Razvan Cojocaru <razvanc@mailbox=2Eorg>=

Acked-by: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit URL: https://=
gerrit=2Eopenvpn=2Enet/c/openvpn/+/2145
Message-Id: <20261214165652=2E6622-=
1-gert@greenie=2Emuc=2Ede>
URL: https://www=2Email-archive=2Ecom/openvpn-de=
vel@lists=2Esourceforge=2Enet/msg42685=2Ehtml
Signed-off-by: Gert Doering <=
gert@greenie=2Emuc=2Ede>
---
M src/openvpn/ssl_verify=2Ec
M src/openvpn/ssl=
_verify_backend=2Eh
M src/openvpn/ssl_verify_mbedtls=2Ec
M src/openvpn/ssl_=
verify_openssl=2Ec
M tests/unit_tests/openvpn/mock_ssl_dependencies=2Ec
5 f=
iles changed, 83 insertions(+), 131 deletions(-)


  git pull ssh://gerrit=
=2Eopenvpn=2Enet:29418/openvpn refs/changes/45/2145/7

diff --git a/src/ope=
nvpn/ssl_verify=2Ec b/src/openvpn/ssl_verify=2Ec
index 2f81968=2E=2E604d5e7=
 100644
--- a/src/openvpn/ssl_verify=2Ec
+++ b/src/openvpn/ssl_verify=2Ec
@=
@ -53,6 +53,19 @@
     string_mod(str, CC_PRINT, CC_CRLF, '_');
 }
 
+void
=
+do_setenv_x509(struct env_set *es, const char *name, char *value, int dept=
h)
+{
+    string_mod(value, CC_ANY, CC_CRLF, '?');
+    msg(D_X509_ATTR, "=
X509 ATTRIBUTE name=3D'%s' value=3D'%s' depth=3D%d", name, value, depth);
+=
    const size_t name_expand_size =3D 64 + strlen(name);
+    char *name_ex=
pand =3D malloc(name_expand_size);
+    check_malloc_return(name_expand);
+=
    snprintf(name_expand, name_expand_size, "X509_%d_%s", depth, name);
+  =
  setenv_str(es, name_expand, value);
+    free(name_expand);
+}
+
 /*
  * =
Export the untrusted IP address and port to the environment
  */
@@ -433,8 =
+446,8 @@
 
     /* export X509 cert fingerprints */
     {
-        struct=
 buffer sha1 =3D x509_get_sha1_fingerprint(peer_cert, &gc);
-        struct=
 buffer sha256 =3D x509_get_sha256_fingerprint(peer_cert, &gc);
+        st=
ruct buffer sha1 =3D x509_get_fingerprint(peer_cert, MD_SHA1, &gc);
+      =
  struct buffer sha256 =3D x509_get_fingerprint(peer_cert, MD_SHA256, &gc);=

 
         snprintf(envname, sizeof(envname), "tls_digest_%d", cert_depth)=
;
         setenv_str(es, envname, format_hex_ex(BPTR(&sha1), BLEN(&sha1), =
0, 1, ":", &gc));
@@ -676,31 +689,7 @@
 
     if (cert_depth =3D=3D opt->ve=
rify_hash_depth && opt->verify_hash)
     {
-        struct buffer cert_fp =
=3D { 0 };
-
-        switch (opt->verify_hash_algo)
-        {
-          =
  case MD_SHA1:
-                cert_fp =3D x509_get_sha1_fingerprint(cert=
, &gc);
-                break;
-
-            case MD_SHA256:
-           =
     cert_fp =3D x509_get_sha256_fingerprint(cert, &gc);
-                b=
reak;
-
-            default:
-                /* This should normally not =
happen at all; the algorithm used
-                 * is parsed by add_opti=
on() [options=2Ec] and set to a predefined
-                 * value in an =
enumerated type=2E  So if this unlikely scenario
-                 * happen=
s, consider this a failure
-                 */
-                msg(M_WARN=
,
-                    "Unexpected invalid algorithm used with "
-         =
           "--verify-hash (%i)",
-                    opt->verify_hash_algo=
);
-                ret =3D FAILURE;
-                goto cleanup;
-      =
  }
+        struct buffer cert_fp =3D x509_get_fingerprint(cert, opt->veri=
fy_hash_algo, &gc);
 
         if (BLEN(&cert_fp) =3D=3D 0)
         {
diff=
 --git a/src/openvpn/ssl_verify_backend=2Eh b/src/openvpn/ssl_verify_backen=
d=2Eh
index 46720d6=2E=2E93916b7 100644
--- a/src/openvpn/ssl_verify_backen=
d=2Eh
+++ b/src/openvpn/ssl_verify_backend=2Eh
@@ -75,6 +75,17 @@
         =
                const struct buffer *cert_hash);
 
 /*
+ * Export an X509 a=
ttribute as the X509_<depth>_<name> environment variable,
+ * replacing CR =
and LF in value with '?'=2E
+ *
+ * @param es            Environment set to=
 add the variable to
+ * @param name          Attribute name
+ * @param val=
ue         Attribute value, modified in place
+ * @param depth         Dept=
h of the certificate the attribute belongs to
+ */
+void do_setenv_x509(str=
uct env_set *es, const char *name, char *value, int depth);
+
+/*
  * Libra=
ry-specific functions=2E
  *
  * The following functions must be implemente=
d on a library-specific basis=2E
@@ -91,24 +102,16 @@
 char *x509_get_subje=
ct(openvpn_x509_cert_t *cert, struct gc_arena *gc);
 
 /**
- * Retrieve the=
 certificate's SHA1 fingerprint=2E
+ * Retrieve the certificate's fingerpri=
nt=2E
  *
  * @param cert          Certificate to retrieve the fingerprint =
from=2E
+ * @param algo          Hash algorithm to use=2E
  * @param gc    =
        Garbage collection arena to use when allocating string=2E
  *
- * @=
return              a string containing the certificate fingerprint
+ * @re=
turn              a buffer containing the certificate fingerprint
  */
-str=
uct buffer x509_get_sha1_fingerprint(openvpn_x509_cert_t *cert, struct gc_a=
rena *gc);
-
-/**
- * Retrieve the certificate's SHA256 fingerprint=2E
- *
=
- * @param cert          Certificate to retrieve the fingerprint from=2E
- =
* @param gc            Garbage collection arena to use when allocating stri=
ng=2E
- *
- * @return              a string containing the certificate fing=
erprint
- */
-struct buffer x509_get_sha256_fingerprint(openvpn_x509_cert_t=
 *cert, struct gc_arena *gc);
+struct buffer x509_get_fingerprint(openvpn_x=
509_cert_t *cert, hash_algo_type algo,
+                                   =
struct gc_arena *gc);
 
 /*
  * Retrieve the certificate's username from th=
e specified field=2E
diff --git a/src/openvpn/ssl_verify_mbedtls=2Ec b/src/=
openvpn/ssl_verify_mbedtls=2Ec
index 3e0a4ea=2E=2E33fb9b0 100644
--- a/src/=
openvpn/ssl_verify_mbedtls=2Ec
+++ b/src/openvpn/ssl_verify_mbedtls=2Ec
@@ =
-76,7 +76,7 @@
     }
 
     /* Remember certificate hash */
-    struct bu=
ffer cert_fingerprint =3D x509_get_sha256_fingerprint(cert, &gc);
+    cons=
t struct buffer cert_fingerprint =3D x509_get_fingerprint(cert, MD_SHA256, =
&gc);
     cert_hash_remember(session, cert_depth, &cert_fingerprint);
 
  =
   if (session->opt->verify_hash_no_ca)
@@ -529,9 +529,23 @@
     return FA=
ILURE;
 }
 
-static struct buffer
-x509_get_fingerprint(const mbedtls_md_in=
fo_t *md_info, mbedtls_x509_crt *cert, struct gc_arena *gc)
+struct buffer
=
+x509_get_fingerprint(mbedtls_x509_crt *cert, hash_algo_type algo, struct g=
c_arena *gc)
 {
+    mbedtls_md_type_t md_type =3D MBEDTLS_MD_NONE;
+    sw=
itch (algo)
+    {
+        case MD_SHA1:
+            md_type =3D MBEDTLS_=
MD_SHA1;
+            break;
+
+        case MD_SHA256:
+            md_typ=
e =3D MBEDTLS_MD_SHA256;
+            break;
+    }
+    ASSERT(md_type !=
=3D MBEDTLS_MD_NONE);
+
+    const mbedtls_md_info_t *md_info =3D mbedtls_m=
d_info_from_type(md_type);
     const size_t md_size =3D mbedtls_md_get_siz=
e(md_info);
     struct buffer fingerprint =3D alloc_buf_gc(md_size, gc);
 =
    mbedtls_md(md_info, cert->raw=2Ep, cert->raw=2Elen, BPTR(&fingerprint))=
;
@@ -539,18 +553,6 @@
     return fingerprint;
 }
 
-struct buffer
-x509_g=
et_sha1_fingerprint(mbedtls_x509_crt *cert, struct gc_arena *gc)
-{
-    re=
turn x509_get_fingerprint(mbedtls_md_info_from_type(MBEDTLS_MD_SHA1), cert,=
 gc);
-}
-
-struct buffer
-x509_get_sha256_fingerprint(mbedtls_x509_crt *ce=
rt, struct gc_arena *gc)
-{
-    return x509_get_fingerprint(mbedtls_md_inf=
o_from_type(MBEDTLS_MD_SHA256), cert, gc);
-}
-
 char *
 x509_get_subject(m=
bedtls_x509_crt *cert, struct gc_arena *gc)
 {
@@ -569,22 +571,6 @@
     re=
turn subject;
 }
 
-static void
-do_setenv_x509(struct env_set *es, const c=
har *name, char *value, int depth)
-{
-    char *name_expand;
-    size_t n=
ame_expand_size;
-
-    string_mod(value, CC_ANY, CC_CRLF, '?');
-    msg(D=
_X509_ATTR, "X509 ATTRIBUTE name=3D'%s' value=3D'%s' depth=3D%d", name, val=
ue, depth);
-    name_expand_size =3D 64 + strlen(name);
-    name_expand =
=3D (char *)malloc(name_expand_size);
-    check_malloc_return(name_expand)=
;
-    snprintf(name_expand, name_expand_size, "X509_%d_%s", depth, name);
=
-    setenv_str(es, name_expand, value);
-    free(name_expand);
-}
-
 stat=
ic char *
 asn1_buf_to_c_string(const mbedtls_asn1_buf *orig, struct gc_are=
na *gc)
 {
@@ -728,23 +714,14 @@
     {
         if (depth =3D=3D 0 || (xt-=
>flags & XT_FULL_CHAIN))
         {
-            if (0 =3D=3D strcmp(xt->na=
me, "SHA1") || 0 =3D=3D strcmp(xt->name, "SHA256"))
+            const bool=
 is_sha1 =3D strcmp(xt->name, "SHA1") =3D=3D 0;
+            if (is_sha1 ||=
 strcmp(xt->name, "SHA256") =3D=3D 0)
             {
                 /* Fi=
ngerprint is not part of X509 structure */
-                struct buffer c=
ert_hash;
-                char *fingerprint;
-
-                if (0 =3D=
=3D strcmp(xt->name, "SHA1"))
-                {
-                    cert_=
hash =3D x509_get_sha1_fingerprint(cert, &gc);
-                }
-        =
        else
-                {
-                    cert_hash =3D x509_get=
_sha256_fingerprint(cert, &gc);
-                }
-
-                finge=
rprint =3D
-                    format_hex_ex(BPTR(&cert_hash), BLEN(&cert_=
hash), 0, 1 | FHE_CAPS, ":", &gc);
+                const hash_algo_type al=
go =3D is_sha1 ? MD_SHA1 : MD_SHA256;
+                struct buffer cert_h=
ash =3D x509_get_fingerprint(cert, algo, &gc);
+                char *finge=
rprint =3D
+                    format_hex_ex(BPTR(&cert_hash), BLENZ(&cert=
_hash), 0, 1 | FHE_CAPS, ":", &gc);
                 do_setenv_x509(es, xt-=
>name, fingerprint, depth);
             }
             else
diff --git a/s=
rc/openvpn/ssl_verify_openssl=2Ec b/src/openvpn/ssl_verify_openssl=2Ec
inde=
x bb5d26d=2E=2E718680b 100644
--- a/src/openvpn/ssl_verify_openssl=2Ec
+++ =
b/src/openvpn/ssl_verify_openssl=2Ec
@@ -94,7 +94,7 @@
         goto cleanu=
p;
     }
 
-    struct buffer cert_hash =3D x509_get_sha256_fingerprint(cu=
rrent_cert, &gc);
+    const struct buffer cert_hash =3D x509_get_fingerpri=
nt(current_cert, MD_SHA256, &gc);
     cert_hash_remember(session, X509_STO=
RE_CTX_get_error_depth(ctx), &cert_hash);
 
     /* did peer present cert w=
hich was signed by our root cert? */
@@ -393,22 +393,25 @@
 }
 
 struct buf=
fer
-x509_get_sha1_fingerprint(X509 *cert, struct gc_arena *gc)
+x509_get_f=
ingerprint(X509 *cert, hash_algo_type algo, struct gc_arena *gc)
 {
-    co=
nst EVP_MD *sha1 =3D EVP_sha1();
-    struct buffer hash =3D alloc_buf_gc((=
size_t)EVP_MD_size(sha1), gc);
-    X509_digest(cert, EVP_sha1(), BPTR(&has=
h), NULL);
-    ASSERT(buf_inc_len(&hash, (int)EVP_MD_size(sha1)));
-    re=
turn hash;
-}
+    const EVP_MD *md =3D NULL;
+    switch (algo)
+    {
+  =
      case MD_SHA1:
+            md =3D EVP_sha1();
+            break;
 
-=
struct buffer
-x509_get_sha256_fingerprint(X509 *cert, struct gc_arena *gc)=

-{
-    const EVP_MD *sha256 =3D EVP_sha256();
-    struct buffer hash =3D=
 alloc_buf_gc((size_t)EVP_MD_size(sha256), gc);
-    X509_digest(cert, EVP_=
sha256(), BPTR(&hash), NULL);
-    ASSERT(buf_inc_len(&hash, (int)EVP_MD_si=
ze(sha256)));
+        case MD_SHA256:
+            md =3D EVP_sha256();
+ =
           break;
+    }
+    ASSERT(md);
+
+    const int md_size =3D (int=
)EVP_MD_size(md);
+    struct buffer hash =3D alloc_buf_gc((size_t)md_size,=
 gc);
+    X509_digest(cert, md, BPTR(&hash), NULL);
+    ASSERT(buf_inc_le=
n(&hash, md_size));
     return hash;
 }
 
@@ -501,23 +504,6 @@
     }
 }
 =

-/* worker method for setenv_x509_track */
-static void
-do_setenv_x509(st=
ruct env_set *es, const char *name, char *value, int depth)
-{
-    char *n=
ame_expand;
-    size_t name_expand_size;
-
-    string_mod(value, CC_ANY, =
CC_CRLF, '?');
-    msg(D_X509_ATTR, "X509 ATTRIBUTE name=3D'%s' value=3D'%=
s' depth=3D%d", name, value, depth);
-    name_expand_size =3D 64 + strlen(=
name);
-    name_expand =3D (char *)malloc(name_expand_size);
-    check_ma=
lloc_return(name_expand);
-    snprintf(name_expand, name_expand_size, "X50=
9_%d_%s", depth, name);
-    setenv_str(es, name_expand, value);
-    free(=
name_expand);
-}
-
 void
 x509_setenv_track(const struct x509_track *xt, st=
ruct env_set *es, const int depth, X509 *x509)
 {
@@ -539,19 +525,10 @@
   =
              case NID_sha1:
                 case NID_sha256:
            =
     {
-                    struct buffer fp_buf;
-                    char=
 *fp_str =3D NULL;
-
-                    if (xt->nid =3D=3D NID_sha1)
-   =
                 {
-                        fp_buf =3D x509_get_sha1_finger=
print(x509, &gc);
-                    }
-                    else
-       =
             {
-                        fp_buf =3D x509_get_sha256_fingerpr=
int(x509, &gc);
-                    }
-
-                    fp_str =3D fo=
rmat_hex_ex(BPTR(&fp_buf), BLEN(&fp_buf), 0, 1 | FHE_CAPS, ":", &gc);
+    =
                const hash_algo_type algo =3D xt->nid =3D=3D NID_sha1 ? MD_=
SHA1 : MD_SHA256;
+                    struct buffer fp_buf =3D x509_get_fi=
ngerprint(x509, algo, &gc);
+                    char *fp_str =3D
+        =
                format_hex_ex(BPTR(&fp_buf), BLENZ(&fp_buf), 0, 1 | FHE_CAP=
S, ":", &gc);
                     do_setenv_x509(es, xt->name, fp_str, dep=
th);
                 }
                 break;
diff --git a/tests/unit_tes=
ts/openvpn/mock_ssl_dependencies=2Ec b/tests/unit_tests/openvpn/mock_ssl_de=
pendencies=2Ec
index b22dd89=2E=2E65e4635 100644
--- a/tests/unit_tests/ope=
nvpn/mock_ssl_dependencies=2Ec
+++ b/tests/unit_tests/openvpn/mock_ssl_depe=
ndencies=2Ec
@@ -64,3 +64,9 @@
 {
     return FAILURE;
 }
+
+void
+do_seten=
v_x509(struct env_set *es, const char *name, char *value, int depth)
+{
+  =
  assert_false(true);
+}

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet=
/c/openvpn/+/2145?usp=3Demail
To unsubscribe, or for help writing mail filt=
ers, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-Mess=
ageType: newpatchset
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-C=
hange-Id: I76cd424b34e91f07a6d187b23a258d9dcbf7ed0f
Gerrit-Change-Number: 2=
145
Gerrit-PatchSet: 7
Gerrit-Owner: R=C4=83zvan Cojocaru <razvanc@mailbox=
=2Eorg>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-R=
eviewer: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-CC: openvpn-dev=
el <openvpn-devel@lists=2Esourceforge=2Enet>

--f9CzhHqEWHI=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>uploaded patch set #7</strong> to the change originally created by R=C4=
=83zvan Cojocaru=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openv=
pn/+/2145?usp=3Demail">View Change</a></p><p>The following approvals got ou=
tdated and were removed:
Code-Review+2 by Frank Lichtenheld</p><pre class=
=3D"blocks" style=3D"font-family: monospace,monospace; white-space: pre-wra=
p;">ssl_verify: share fingerprint and x509 env helpers between backends<br>=
<br>Replace x509_get_sha1_fingerprint() and x509_get_sha256_fingerprint()<b=
r>with x509_get_fingerprint(cert, algo, gc) in both backends=2E This also<b=
r>removes the switch in verify_cert(), whose default case could not be<br>r=
eached, as verify_hash_algo is always MD_SHA1 or MD_SHA256=2E The<br>backen=
ds now switch over the enum without a default, so a new<br>algorithm gets a=
 -Wswitch warning, and ASSERT on unknown values=2E<br><br>Move the identica=
l do_setenv_x509() copies from the backends to<br>ssl_verify=2Ec, with a st=
ub for test_ssl as for verify_cert()=2E<br><br>Change-Id: I76cd424b34e91f07=
a6d187b23a258d9dcbf7ed0f<br>Signed-off-by: Razvan Cojocaru &lt;razvanc@mail=
box=2Eorg&gt;<br>Acked-by: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt=
;<br>Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2145<br>Message=
-Id: &lt;20261214165652=2E6622-1-gert@greenie=2Emuc=2Ede&gt;<br>URL: https:=
//www=2Email-archive=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/msg42685=
=2Ehtml<br>Signed-off-by: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>-=
--<br>M src/openvpn/ssl_verify=2Ec<br>M src/openvpn/ssl_verify_backend=2Eh<=
br>M src/openvpn/ssl_verify_mbedtls=2Ec<br>M src/openvpn/ssl_verify_openssl=
=2Ec<br>M tests/unit_tests/openvpn/mock_ssl_dependencies=2Ec<br>5 files cha=
nged, 83 insertions(+), 131 deletions(-)<br><br></pre><pre class=3D"blocks"=
 style=3D"font-family: monospace,monospace; white-space: pre-wrap;">git pul=
l ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/45/2145/7</pre><p=
re style=3D"font-family: monospace,monospace; white-space: pre-wrap;"><span=
>diff --git a/src/openvpn/ssl_verify=2Ec b/src/openvpn/ssl_verify=2Ec</span=
><br><span>index 2f81968=2E=2E604d5e7 100644</span><br><span>--- a/src/open=
vpn/ssl_verify=2Ec</span><br><span>+++ b/src/openvpn/ssl_verify=2Ec</span><=
br><span>@@ -53,6 +53,19 @@</span><br><span>     string_mod(str, CC_PRINT, =
CC_CRLF, &#39;_&#39;);</span><br><span> }</span><br><span> </span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+void</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+do_setenv_x509(struct env_set *es, const char *nam=
e, char *value, int depth)</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    string_=
mod(value, CC_ANY, CC_CRLF, &#39;?&#39;);</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    msg(D_X509_ATTR, &quot;X509 ATTRIBUTE name=3D&#39=
;%s&#39; value=3D&#39;%s&#39; depth=3D%d&quot;, name, value, depth);</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    const size_t name_expa=
nd_size =3D 64 + strlen(name);</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    char *name_expand =3D malloc(name_expand_size);</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    check_malloc_return(name_exp=
and);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    snprintf(n=
ame_expand, name_expand_size, &quot;X509_%d_%s&quot;, depth, name);</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    setenv_str(es, name_exp=
and, value);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    fre=
e(name_expand);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span> /*</=
span><br><span>  * Export the untrusted IP address and port to the environm=
ent</span><br><span>  */</span><br><span>@@ -433,8 +446,8 @@</span><br><spa=
n> </span><br><span>     /* export X509 cert fingerprints */</span><br><spa=
n>     {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        struc=
t buffer sha1 =3D x509_get_sha1_fingerprint(peer_cert, &amp;gc);</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-        struct buffer sha256 =3D=
 x509_get_sha256_fingerprint(peer_cert, &amp;gc);</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+        struct buffer sha1 =3D x509_get_finge=
rprint(peer_cert, MD_SHA1, &amp;gc);</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+        struct buffer sha256 =3D x509_get_fingerprint(peer=
_cert, MD_SHA256, &amp;gc);</span><br><span> </span><br><span>         snpr=
intf(envname, sizeof(envname), &quot;tls_digest_%d&quot;, cert_depth);</spa=
n><br><span>         setenv_str(es, envname, format_hex_ex(BPTR(&amp;sha1),=
 BLEN(&amp;sha1), 0, 1, &quot;:&quot;, &amp;gc));</span><br><span>@@ -676,3=
1 +689,7 @@</span><br><span> </span><br><span>     if (cert_depth =3D=3D op=
t-&gt;verify_hash_depth &amp;&amp; opt-&gt;verify_hash)</span><br><span>   =
  {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        struct buf=
fer cert_fp =3D { 0 };</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        switch (opt-=
&gt;verify_hash_algo)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
        {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-            =
case MD_SHA1:</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        =
        cert_fp =3D x509_get_sha1_fingerprint(cert, &amp;gc);</span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-                break;</span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-            case MD_SHA256:</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-                cert_fp =3D x509_get_sha256_finge=
rprint(cert, &amp;gc);</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-                break;</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-</span><br><span style=3D"color: hsl(0, 100%, 40%);">-            default=
:</span><br><span style=3D"color: hsl(0, 100%, 40%);">-                /* T=
his should normally not happen at all; the algorithm used</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-                 * is parsed by add_opt=
ion() [options=2Ec] and set to a predefined</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-                 * value in an enumerated type=2E  So=
 if this unlikely scenario</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-                 * happens, consider this a failure</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-                 */</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-                msg(M_WARN,</span><br><spa=
n style=3D"color: hsl(0, 100%, 40%);">-                    &quot;Unexpected=
 invalid algorithm used with &quot;</span><br><span style=3D"color: hsl(0, =
100%, 40%);">-                    &quot;--verify-hash (%i)&quot;,</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-                    opt-&gt;ver=
ify_hash_algo);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-      =
          ret =3D FAILURE;</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-                goto cleanup;</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-        }</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+        struct buffer cert_fp =3D x509_get_fingerprint(cert, opt-&gt;ver=
ify_hash_algo, &amp;gc);</span><br><span> </span><br><span>         if (BLE=
N(&amp;cert_fp) =3D=3D 0)</span><br><span>         {</span><br><span>diff -=
-git a/src/openvpn/ssl_verify_backend=2Eh b/src/openvpn/ssl_verify_backend=
=2Eh</span><br><span>index 46720d6=2E=2E93916b7 100644</span><br><span>--- =
a/src/openvpn/ssl_verify_backend=2Eh</span><br><span>+++ b/src/openvpn/ssl_=
verify_backend=2Eh</span><br><span>@@ -75,6 +75,17 @@</span><br><span>     =
                    const struct buffer *cert_hash);</span><br><span> </spa=
n><br><span> /*</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * E=
xport an X509 attribute as the X509_&lt;depth&gt;_&lt;name&gt; environment =
variable,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * replaci=
ng CR and LF in value with &#39;?&#39;=2E</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+ *</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+ * @param es            Environment set to add the variable to</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+ * @param name          Att=
ribute name</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * @para=
m value         Attribute value, modified in place</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+ * @param depth         Depth of the certifi=
cate the attribute belongs to</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+ */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+void d=
o_setenv_x509(struct env_set *es, const char *name, char *value, int depth)=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+/*</span><br><span>  * Library-specif=
ic functions=2E</span><br><span>  *</span><br><span>  * The following funct=
ions must be implemented on a library-specific basis=2E</span><br><span>@@ =
-91,24 +102,16 @@</span><br><span> char *x509_get_subject(openvpn_x509_cert=
_t *cert, struct gc_arena *gc);</span><br><span> </span><br><span> /**</spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">- * Retrieve the certificat=
e&#39;s SHA1 fingerprint=2E</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+ * Retrieve the certificate&#39;s fingerprint=2E</span><br><span>  =
*</span><br><span>  * @param cert          Certificate to retrieve the fing=
erprint from=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * @=
param algo          Hash algorithm to use=2E</span><br><span>  * @param gc =
           Garbage collection arena to use when allocating string=2E</span>=
<br><span>  *</span><br><span style=3D"color: hsl(0, 100%, 40%);">- * @retu=
rn              a string containing the certificate fingerprint</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+ * @return              a buffe=
r containing the certificate fingerprint</span><br><span>  */</span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-struct buffer x509_get_sha1_fingerp=
rint(openvpn_x509_cert_t *cert, struct gc_arena *gc);</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-/**</span><br><span style=3D"color: hsl(0, 100%, 40%);">- * Retr=
ieve the certificate&#39;s SHA256 fingerprint=2E</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">- *</span><br><span style=3D"color: hsl(0, 100%, =
40%);">- * @param cert          Certificate to retrieve the fingerprint fro=
m=2E</span><br><span style=3D"color: hsl(0, 100%, 40%);">- * @param gc     =
       Garbage collection arena to use when allocating string=2E</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">- *</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">- * @return              a string containing the cer=
tificate fingerprint</span><br><span style=3D"color: hsl(0, 100%, 40%);">- =
*/</span><br><span style=3D"color: hsl(0, 100%, 40%);">-struct buffer x509_=
get_sha256_fingerprint(openvpn_x509_cert_t *cert, struct gc_arena *gc);</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+struct buffer x509_get_=
fingerprint(openvpn_x509_cert_t *cert, hash_algo_type algo,</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+                                   =
struct gc_arena *gc);</span><br><span> </span><br><span> /*</span><br><span=
>  * Retrieve the certificate&#39;s username from the specified field=2E</s=
pan><br><span>diff --git a/src/openvpn/ssl_verify_mbedtls=2Ec b/src/openvpn=
/ssl_verify_mbedtls=2Ec</span><br><span>index 3e0a4ea=2E=2E33fb9b0 100644</=
span><br><span>--- a/src/openvpn/ssl_verify_mbedtls=2Ec</span><br><span>+++=
 b/src/openvpn/ssl_verify_mbedtls=2Ec</span><br><span>@@ -76,7 +76,7 @@</sp=
an><br><span>     }</span><br><span> </span><br><span>     /* Remember cert=
ificate hash */</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    st=
ruct buffer cert_fingerprint =3D x509_get_sha256_fingerprint(cert, &amp;gc)=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    const struct b=
uffer cert_fingerprint =3D x509_get_fingerprint(cert, MD_SHA256, &amp;gc);<=
/span><br><span>     cert_hash_remember(session, cert_depth, &amp;cert_fing=
erprint);</span><br><span> </span><br><span>     if (session-&gt;opt-&gt;ve=
rify_hash_no_ca)</span><br><span>@@ -529,9 +529,23 @@</span><br><span>     =
return FAILURE;</span><br><span> }</span><br><span> </span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-static struct buffer</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-x509_get_fingerprint(const mbedtls_md_info_=
t *md_info, mbedtls_x509_crt *cert, struct gc_arena *gc)</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+struct buffer</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+x509_get_fingerprint(mbedtls_x509_crt *cert,=
 hash_algo_type algo, struct gc_arena *gc)</span><br><span> {</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    mbedtls_md_type_t md_type =3D=
 MBEDTLS_MD_NONE;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  switch (algo)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        case MD_SH=
A1:</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            md_t=
ype =3D MBEDTLS_MD_SHA1;</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+            break;</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        case MD=
_SHA256:</span><br><span style=3D"color: hsl(120, 100%, 40%);">+           =
 md_type =3D MBEDTLS_MD_SHA256;</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+            break;</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 ASSERT(md_type !=3D MBEDTLS_MD_NONE);</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    const mbedtls_md_info_t *md_info =3D mbedtls_md_info_from_type(md_type)=
;</span><br><span>     const size_t md_size =3D mbedtls_md_get_size(md_info=
);</span><br><span>     struct buffer fingerprint =3D alloc_buf_gc(md_size,=
 gc);</span><br><span>     mbedtls_md(md_info, cert-&gt;raw=2Ep, cert-&gt;r=
aw=2Elen, BPTR(&amp;fingerprint));</span><br><span>@@ -539,18 +553,6 @@</sp=
an><br><span>     return fingerprint;</span><br><span> }</span><br><span> <=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-struct buffer</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-x509_get_sha1_fingerprint(mbed=
tls_x509_crt *cert, struct gc_arena *gc)</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-{</span><br><span style=3D"color: hsl(0, 100%, 40%);">- =
   return x509_get_fingerprint(mbedtls_md_info_from_type(MBEDTLS_MD_SHA1), =
cert, gc);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-}</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-struct buffer</span><br><span style=3D"color: hsl(0,=
 100%, 40%);">-x509_get_sha256_fingerprint(mbedtls_x509_crt *cert, struct g=
c_arena *gc)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-{</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-    return x509_get_fingerpri=
nt(mbedtls_md_info_from_type(MBEDTLS_MD_SHA256), cert, gc);</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-}</span><br><span style=3D"color: hsl=
(0, 100%, 40%);">-</span><br><span> char *</span><br><span> x509_get_subjec=
t(mbedtls_x509_crt *cert, struct gc_arena *gc)</span><br><span> {</span><br=
><span>@@ -569,22 +571,6 @@</span><br><span>     return subject;</span><br>=
<span> }</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-static void</span><br><span style=3D"color: hsl(0, 100%, 40%);">-do_se=
tenv_x509(struct env_set *es, const char *name, char *value, int depth)</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-{</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-    char *name_expand;</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-    size_t name_expand_size;</span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-    string_mod(value, CC_ANY, CC_CRLF, &#39;?&#39;);</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-    msg(D_X509_ATTR, &quo=
t;X509 ATTRIBUTE name=3D&#39;%s&#39; value=3D&#39;%s&#39; depth=3D%d&quot;,=
 name, value, depth);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
    name_expand_size =3D 64 + strlen(name);</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-    name_expand =3D (char *)malloc(name_expand_size);=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    check_malloc_retu=
rn(name_expand);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    s=
nprintf(name_expand, name_expand_size, &quot;X509_%d_%s&quot;, depth, name)=
;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    setenv_str(es, n=
ame_expand, value);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-  =
  free(name_expand);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-}=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span> sta=
tic char *</span><br><span> asn1_buf_to_c_string(const mbedtls_asn1_buf *or=
ig, struct gc_arena *gc)</span><br><span> {</span><br><span>@@ -728,23 +714=
,14 @@</span><br><span>     {</span><br><span>         if (depth =3D=3D 0 |=
| (xt-&gt;flags &amp; XT_FULL_CHAIN))</span><br><span>         {</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-            if (0 =3D=3D strcmp(=
xt-&gt;name, &quot;SHA1&quot;) || 0 =3D=3D strcmp(xt-&gt;name, &quot;SHA256=
&quot;))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+           =
 const bool is_sha1 =3D strcmp(xt-&gt;name, &quot;SHA1&quot;) =3D=3D 0;</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+            if (is_sha1=
 || strcmp(xt-&gt;name, &quot;SHA256&quot;) =3D=3D 0)</span><br><span>     =
        {</span><br><span>                 /* Fingerprint is not part of X5=
09 structure */</span><br><span style=3D"color: hsl(0, 100%, 40%);">-      =
          struct buffer cert_hash;</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-                char *fingerprint;</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-                if (0 =3D=3D strcmp(xt-&gt;name, &quot;SHA1&quot;))</s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">-                {</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-                    cert_has=
h =3D x509_get_sha1_fingerprint(cert, &amp;gc);</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-                }</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-                else</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-                {</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-                    cert_hash =3D x509_get_sha256_fingerpr=
int(cert, &amp;gc);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-  =
              }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-                fingerprint=
 =3D</span><br><span style=3D"color: hsl(0, 100%, 40%);">-                 =
   format_hex_ex(BPTR(&amp;cert_hash), BLEN(&amp;cert_hash), 0, 1 | FHE_CAP=
S, &quot;:&quot;, &amp;gc);</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+                const hash_algo_type algo =3D is_sha1 ? MD_SHA1 : M=
D_SHA256;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+          =
      struct buffer cert_hash =3D x509_get_fingerprint(cert, algo, &amp;gc)=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+                ch=
ar *fingerprint =3D</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
                    format_hex_ex(BPTR(&amp;cert_hash), BLENZ(&amp;cert_has=
h), 0, 1 | FHE_CAPS, &quot;:&quot;, &amp;gc);</span><br><span>             =
    do_setenv_x509(es, xt-&gt;name, fingerprint, depth);</span><br><span>  =
           }</span><br><span>             else</span><br><span>diff --git a=
/src/openvpn/ssl_verify_openssl=2Ec b/src/openvpn/ssl_verify_openssl=2Ec</s=
pan><br><span>index bb5d26d=2E=2E718680b 100644</span><br><span>--- a/src/o=
penvpn/ssl_verify_openssl=2Ec</span><br><span>+++ b/src/openvpn/ssl_verify_=
openssl=2Ec</span><br><span>@@ -94,7 +94,7 @@</span><br><span>         goto=
 cleanup;</span><br><span>     }</span><br><span> </span><br><span style=3D=
"color: hsl(0, 100%, 40%);">-    struct buffer cert_hash =3D x509_get_sha25=
6_fingerprint(current_cert, &amp;gc);</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    const struct buffer cert_hash =3D x509_get_fingerprin=
t(current_cert, MD_SHA256, &amp;gc);</span><br><span>     cert_hash_remembe=
r(session, X509_STORE_CTX_get_error_depth(ctx), &amp;cert_hash);</span><br>=
<span> </span><br><span>     /* did peer present cert which was signed by o=
ur root cert? */</span><br><span>@@ -393,22 +393,25 @@</span><br><span> }</=
span><br><span> </span><br><span> struct buffer</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-x509_get_sha1_fingerprint(X509 *cert, struct gc_a=
rena *gc)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+x509_get_f=
ingerprint(X509 *cert, hash_algo_type algo, struct gc_arena *gc)</span><br>=
<span> {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    const EVP=
_MD *sha1 =3D EVP_sha1();</span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-    struct buffer hash =3D alloc_buf_gc((size_t)EVP_MD_size(sha1), gc);=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    X509_digest(cert,=
 EVP_sha1(), BPTR(&amp;hash), NULL);</span><br><span style=3D"color: hsl(0,=
 100%, 40%);">-    ASSERT(buf_inc_len(&amp;hash, (int)EVP_MD_size(sha1)));<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-    return hash;</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-}</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    const EVP_MD *md =3D NULL;</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    switch (algo)</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+        case MD_SHA1:</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+            md =3D EVP_sha1();</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+            break;</span><br><span> <=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-struct buffer</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-x509_get_sha256_fingerprint(X5=
09 *cert, struct gc_arena *gc)</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-{</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    const E=
VP_MD *sha256 =3D EVP_sha256();</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-    struct buffer hash =3D alloc_buf_gc((size_t)EVP_MD_size(sha25=
6), gc);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    X509_dige=
st(cert, EVP_sha256(), BPTR(&amp;hash), NULL);</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-    ASSERT(buf_inc_len(&amp;hash, (int)EVP_MD_size=
(sha256)));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
case MD_SHA256:</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
        md =3D EVP_sha256();</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+            break;</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    AS=
SERT(md);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    const int md_size =3D (in=
t)EVP_MD_size(md);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   struct buffer hash =3D alloc_buf_gc((size_t)md_size, gc);</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    X509_digest(cert, md, BPTR(&am=
p;hash), NULL);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
ASSERT(buf_inc_len(&amp;hash, md_size));</span><br><span>     return hash;<=
/span><br><span> }</span><br><span> </span><br><span>@@ -501,23 +504,6 @@</=
span><br><span>     }</span><br><span> }</span><br><span> </span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-/* worker method for setenv_x509_track=
 */</span><br><span style=3D"color: hsl(0, 100%, 40%);">-static void</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-do_setenv_x509(struct env_se=
t *es, const char *name, char *value, int depth)</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-{</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-    char *name_expand;</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-    size_t name_expand_size;</span><br><span style=3D"color: hsl(0,=
 100%, 40%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    st=
ring_mod(value, CC_ANY, CC_CRLF, &#39;?&#39;);</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-    msg(D_X509_ATTR, &quot;X509 ATTRIBUTE name=3D&=
#39;%s&#39; value=3D&#39;%s&#39; depth=3D%d&quot;, name, value, depth);</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-    name_expand_size =3D =
64 + strlen(name);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   =
 name_expand =3D (char *)malloc(name_expand_size);</span><br><span style=3D=
"color: hsl(0, 100%, 40%);">-    check_malloc_return(name_expand);</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-    snprintf(name_expand, name=
_expand_size, &quot;X509_%d_%s&quot;, depth, name);</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-    setenv_str(es, name_expand, value);</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-    free(name_expand);</s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">-}</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-</span><br><span> void</span><br><span> x50=
9_setenv_track(const struct x509_track *xt, struct env_set *es, const int d=
epth, X509 *x509)</span><br><span> {</span><br><span>@@ -539,19 +525,10 @@<=
/span><br><span>                 case NID_sha1:</span><br><span>           =
      case NID_sha256:</span><br><span>                 {</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-                    struct buffer fp_bu=
f;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-                   =
 char *fp_str =3D NULL;</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-</span><br><span style=3D"color: hsl(0, 100%, 40%);">-                   =
 if (xt-&gt;nid =3D=3D NID_sha1)</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-                    {</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-                        fp_buf =3D x509_get_sha1_fingerprint(x50=
9, &amp;gc);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-         =
           }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-         =
           else</span><br><span style=3D"color: hsl(0, 100%, 40%);">-      =
              {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-      =
                  fp_buf =3D x509_get_sha256_fingerprint(x509, &amp;gc);</s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">-                    }</s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-                    fp_str =3D format_hex_e=
x(BPTR(&amp;fp_buf), BLEN(&amp;fp_buf), 0, 1 | FHE_CAPS, &quot;:&quot;, &am=
p;gc);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+             =
       const hash_algo_type algo =3D xt-&gt;nid =3D=3D NID_sha1 ? MD_SHA1 :=
 MD_SHA256;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
            struct buffer fp_buf =3D x509_get_fingerprint(x509, algo, &amp;=
gc);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+               =
     char *fp_str =3D</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+                        format_hex_ex(BPTR(&amp;fp_buf), BLENZ(&amp;fp_bu=
f), 0, 1 | FHE_CAPS, &quot;:&quot;, &amp;gc);</span><br><span>             =
        do_setenv_x509(es, xt-&gt;name, fp_str, depth);</span><br><span>   =
              }</span><br><span>                 break;</span><br><span>dif=
f --git a/tests/unit_tests/openvpn/mock_ssl_dependencies=2Ec b/tests/unit_t=
ests/openvpn/mock_ssl_dependencies=2Ec</span><br><span>index b22dd89=2E=2E6=
5e4635 100644</span><br><span>--- a/tests/unit_tests/openvpn/mock_ssl_depen=
dencies=2Ec</span><br><span>+++ b/tests/unit_tests/openvpn/mock_ssl_depende=
ncies=2Ec</span><br><span>@@ -64,3 +64,9 @@</span><br><span> {</span><br><s=
pan>     return FAILURE;</span><br><span> }</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+do_setenv_=
x509(struct env_set *es, const char *name, char *value, int depth)</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    assert_false(true);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+}</span><br></pre><p>To view, visit <a hr=
ef=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2145?usp=3Demail">change 2=
145</a>=2E To unsubscribe, or for help writing mail filters, visit <a href=
=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p=
><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscop=
e itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link ite=
mprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2145?usp=
=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<=
div style=3D"display:none"> Gerrit-MessageType: newpatchset </div>
<div sty=
le=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:n=
one"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Chan=
ge-Id: I76cd424b34e91f07a6d187b23a258d9dcbf7ed0f </div>
<div style=3D"displ=
ay:none"> Gerrit-Change-Number: 2145 </div>
<div style=3D"display:none"> Ge=
rrit-PatchSet: 7 </div>
<div style=3D"display:none"> Gerrit-Owner: R=C4=83z=
van Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:non=
e"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>=

<div style=3D"display:none"> Gerrit-Reviewer: Frank Lichtenheld &lt;frank@=
lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvp=
n-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>

</body></ht=
ml>
--f9CzhHqEWHI=--


--===============3796014819091121661==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============3796014819091121661==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============3796014819091121661==--

