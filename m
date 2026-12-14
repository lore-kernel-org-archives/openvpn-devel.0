Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0607606A327
	for <openvpn-devel@archiver.kernel.org>; Mon, 14 Dec 2026 16:30:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=i1MEPE44;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=CK15Njyj;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=latf1h6K;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=QMmvB1Dx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=fW2MMU9s8AGnygTswyG2cmX1c5WF/ElJgk5QNicCiEU=; b=i1MEPE44izgMalnA4j9ePooGBb
	11s1/JIA1Osnabr1xPWKFPnT8OyZChlP7Wo3CnZt3okvunJJVc77UIXck8cor16O+7BLDnpxrxN4f
	EDb6JdZbPCVs4qvjtsyaBAP9I31SwvLW1ucawirBw1jpXK6/cCNPl5plCvRSWh3DZMiY=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xd8wa-000000002wF-17VZ;
	Mon, 14 Dec 2026 16:30:32 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xd8wZ-000000002w9-2463
 for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 16:30:31 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=uBjRF3t4/PIFJbIl/hY32q90eOHsi50U2lutXdwhA54=; b=CK15Njyj7xFYyNF/9brCO1+9Pg
 ++6qg54UHwb6UNPR67tR9iNdgp7RLBpEBTuWvCBmBkMh4y0B37loXpYjYCnIMD/mlrKs2eE6Tf0ks
 mdYkmGTvY424Mzs7Ip05ZR+RXAZGC1Hb+tCuGvSBjPv1vDsHMMCqzlbvQo+T3KLMiJak=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=uBjRF3t4/PIFJbIl/hY32q90eOHsi50U2lutXdwhA54=; b=latf1h6K9VfyPTULwZCgfbWgcm
 UHPMYbRImPHxQBNud3Pt50D6LBLHVjNLRe/KMc4DGdP2FZQrQBfNnzTQvi6VJQqTJuikcaQ7uSCU/
 jneDdbnewFcbckG0pq0Q27a7B96elJaN7oDCFQMdxZUS9UEvqhcGggYpYOHuCCViKnMk=;
Received: from mail-wr1-f50.google.com ([209.85.221.50])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xd8wW-000000001Js-0hNt for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 16:30:31 +0000
Received: by mail-wr1-f50.google.com with SMTP id
 ffacd0b85a97d-492690dd5daso2741065f8f.1
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 14 Dec 2026 08:30:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797265821; x=1797870621; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=uBjRF3t4/PIFJbIl/hY32q90eOHsi50U2lutXdwhA54=;
 b=QMmvB1DxZ21IORemo05c1wHyAng8JJWcCbUXgXFaPskybK8kJjUq/GXwGmrv1i9FM3
 DMBvF39kclvsNod66tuMKKQL1HAUbGdnyO5gTcyyrfsAMYM6OkpgXxItHnU4jtsxhLjd
 PAmCSQKGYOO8wWR2fENST2cWsWSqdYKz2akk2Zq2GFpq+Yj5tfikKtSsRvSwM+//DNq9
 6qPW71PYWffUn+dcTrDKcyHKd3NE9t4GGM1m2nEjLvdWd1QFUcQD65i+uISkpC7xpwZa
 CVtwVFloDeUckmodIL+pxmrL17IWck/CLmNaVr0UZttWGxEZttpn5Ur9oXxvpCbSScuB
 bGyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797265821; x=1797870621;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=uBjRF3t4/PIFJbIl/hY32q90eOHsi50U2lutXdwhA54=;
 b=kbOtoC6JnwjTe52cAl0CE/gS+cKdLjgWV+XrGrkzDBWkW6kQ9Y6HaRckSfD9jAw535
 cLO8VicdXWURBycYRJ0FI8NHyIkoxoP1eNWF5DrMUAt0/Q78aHP1O/U+R6vgSGI4sBei
 mvzIYsxQcBkcono7BWZiU5jnet3vSOFLUmC/jM7LGuzjT+EnIPAsD+oisTUTzzf22JVy
 h+5154YksUffFp08lkUPRzoHBx/Fa4GV5YzReQ41Ai+jpAE3U+5oUvf+BftQ4KP/iJa+
 Jrqh353wT9NC+9+FHidVughzZW7jv9HJHzK7xs1ZY1lV9CaEsu61tgpm2eksySvMNCIW
 8y2Q==
X-Gm-Message-State: AB4q+uFA26VbwTtihhM4RQwtRxDy7BelY3Qd0E5jAMJYctt4HyPDfaOA
 88YEXOB/SS23Hpjy5orBsBiHE0PAJ5PSL/lmuHYpb8QNJM7g0HPKlqldr7UnF7gYEbXD1XiTCl9
 jzoGG76TTvtsIfmBDA8m/vtjEV8Naqs9/dpC5Q++6crgTOLnCipSRsqrCCmeLtPddyo4J
X-Gm-Gg: AZFdTZdKqp7KR6FuoRWePdlS+X+bTYcqZYqjy2lSRfavTT//8nIdh3qMWnzVQQ9O+m7
 tseX3GObHRipGgt12d3S8K9hAqZH9u/R01Glxq9tGvT5U8GfsvL/J7qGr9cUqPiunJiReuAkJ7Q
 5ZpnSFOD5b37a7pP8vSAj/8aqj5hTjOswUg+szNY4tEsqUhM4+tE9WhmHQ9b2oDlvYp9GZkxPtI
 Vqbd68TwtmsIWXEbF0+R97T7/PkvrRwiGH1dFmPG+LRKqYwu9qDJ3PxjvPB8As1aUQ4ZsZUOeJd
 UUHEqgtun4bsVS/vMGmNr80k9RlKaWrmXE2Ob7nJZlQ7/Uxuy6vyqwXtkwXdrfU5KqUfYHZm9Qk
 v6dLRRyp8LOOwz/KMjkD39rJIRYGpqeECkh5Ci9V5g83Gx3YMWYacFoH4RfFK+DAJLAZhryt5B1
 CG755/nrZDOYWZGjr5+HfpnPkBYszaJvxIwDTUG4/qkMoh0JoBGBlk9OuUtX69A8p4VmNYizXJC
 KMBCiP8cjzTZUc+AMzbvx3On77XhvaTVyFleVeWtjF93BZM3PEf0CKs80UjzfWzSxcAWGFnOTRY
 HMIgWGpNJgFW6i5x6PaLoAcQ8HCBf4PC0bGneFVULZAuA/CEi/ljAx2G7ia/gHee9XvITVzLKG0
 pv8HtNG8DR/VbYek5PoF5sBC3wdTDMN5pzYBjBqy+UfPGFhAXQTKoQhO59XHU+LNNfVXA4Zrld5
 5QtvF3Lo2UixmFsh2VdRJ1Q9EnkKdmIS2y9YcV4rHq1gxGiY18MF/WvgU5JVo=
X-Received: by 2002:a05:6000:40c9:b0:4e1:8092:1c2f with SMTP id
 ffacd0b85a97d-4e558cca966mr11512581f8f.37.1797265821291; 
 Mon, 14 Dec 2026 08:30:21 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e64cc9cdf9sm11441871f8f.39.2026.12.14.08.30.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 08:30:20 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 14 Dec 2026 16:30:19 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>,
 Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 6
X-Gerrit-Change-Id: I76cd424b34e91f07a6d187b23a258d9dcbf7ed0f
X-Gerrit-Change-Number: 2145
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2145?usp=email>
X-Gerrit-Commit: bb5d14ba03985edb104470c9df51ecdebd583d1f
In-Reply-To: <gerrit.1793957909000.I76cd424b34e91f07a6d187b23a258d9dcbf7ed0f@gerrit.openvpn.net>
References: <gerrit.1793957909000.I76cd424b34e91f07a6d187b23a258d9dcbf7ed0f@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzkzOTU3OTA5MDAwLkk3NmNkNDI0YjM0ZTkxZjA3YTZkMTg3YjIzYTI1OGQ5ZGNiZjdlZDBmQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <6d8805075f823a25d3867143f93b4d7b6fdb3bb8-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xd8wW-000000001Js-0hNt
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
 openvpn-devel@lists.sourceforge.net, frank@lichtenheld.com
Cc: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============0751768249757586082=="
X-Spam-Status: No, score=-14.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,
	SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============0751768249757586082==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="mcmou8kUSdM="; charset=UTF-8

--mcmou8kUSdM=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Frank Lichtenheld, R=C4=
=83zvan Cojocaru=2E

Hello Arne Schwabe, Frank Lichtenheld, 

I'd like you =
to reexamine a change=2E Please visit

    https://gerrit=2Eopenvpn=2Enet/c=
/openvpn/+/2145?usp=3Demail

to look at the new patch set (#6)=2E

The foll=
owing approvals got outdated and were removed:
Code-Review-1 by Frank Licht=
enheld


Change subject: ssl_verify: share fingerprint and x509 env helpers=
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
5 files changed, 83 insertions(+), 131 deletions(-)


 =
 git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/45/2145/6=


diff --git a/src/openvpn/ssl_verify=2Ec b/src/openvpn/ssl_verify=2Ec
inde=
x 2f81968=2E=2E604d5e7 100644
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
+    char *name_expand =3D malloc(name_expand_size);
+    check_malloc_=
return(name_expand);
+    snprintf(name_expand, name_expand_size, "X509_%d_=
%s", depth, name);
+    setenv_str(es, name_expand, value);
+    free(name_=
expand);
+}
+
 /*
  * Export the untrusted IP address and port to the envir=
onment
  */
@@ -433,8 +446,8 @@
 
     /* export X509 cert fingerprints */
=
     {
-        struct buffer sha1 =3D x509_get_sha1_fingerprint(peer_cert,=
 &gc);
-        struct buffer sha256 =3D x509_get_sha256_fingerprint(peer_c=
ert, &gc);
+        struct buffer sha1 =3D x509_get_fingerprint(peer_cert, =
MD_SHA1, &gc);
+        struct buffer sha256 =3D x509_get_fingerprint(peer_=
cert, MD_SHA256, &gc);
 
         snprintf(envname, sizeof(envname), "tls_d=
igest_%d", cert_depth);
         setenv_str(es, envname, format_hex_ex(BPTR=
(&sha1), BLEN(&sha1), 0, 1, ":", &gc));
@@ -676,31 +689,7 @@
 
     if (cer=
t_depth =3D=3D opt->verify_hash_depth && opt->verify_hash)
     {
-        =
struct buffer cert_fp =3D { 0 };
-
-        switch (opt->verify_hash_algo)
=
-        {
-            case MD_SHA1:
-                cert_fp =3D x509_get=
_sha1_fingerprint(cert, &gc);
-                break;
-
-            case M=
D_SHA256:
-                cert_fp =3D x509_get_sha256_fingerprint(cert, &g=
c);
-                break;
-
-            default:
-                /* Thi=
s should normally not happen at all; the algorithm used
-                 *=
 is parsed by add_option() [options=2Ec] and set to a predefined
-         =
        * value in an enumerated type=2E  So if this unlikely scenario
-   =
              * happens, consider this a failure
-                 */
-    =
            msg(M_WARN,
-                    "Unexpected invalid algorithm =
used with "
-                    "--verify-hash (%i)",
-                   =
 opt->verify_hash_algo);
-                ret =3D FAILURE;
-               =
 goto cleanup;
-        }
+        struct buffer cert_fp =3D x509_get_finge=
rprint(cert, opt->verify_hash_algo, &gc);
 
         if (BLEN(&cert_fp) =3D=
=3D 0)
         {
diff --git a/src/openvpn/ssl_verify_backend=2Eh b/src/ope=
nvpn/ssl_verify_backend=2Eh
index 46720d6=2E=2E93916b7 100644
--- a/src/ope=
nvpn/ssl_verify_backend=2Eh
+++ b/src/openvpn/ssl_verify_backend=2Eh
@@ -75=
,6 +75,17 @@
                         const struct buffer *cert_hash);
 
 /=
*
+ * Export an X509 attribute as the X509_<depth>_<name> environment varia=
ble,
+ * replacing CR and LF in value with '?'=2E
+ *
+ * @param es        =
    Environment set to add the variable to
+ * @param name          Attribu=
te name
+ * @param value         Attribute value, modified in place
+ * @pa=
ram depth         Depth of the certificate the attribute belongs to
+ */
+v=
oid do_setenv_x509(struct env_set *es, const char *name, char *value, int d=
epth);
+
+/*
  * Library-specific functions=2E
  *
  * The following functi=
ons must be implemented on a library-specific basis=2E
@@ -91,24 +102,16 @@=

 char *x509_get_subject(openvpn_x509_cert_t *cert, struct gc_arena *gc);
 =

 /**
- * Retrieve the certificate's SHA1 fingerprint=2E
+ * Retrieve the c=
ertificate's fingerprint=2E
  *
  * @param cert          Certificate to ret=
rieve the fingerprint from=2E
+ * @param algo          Hash algorithm to us=
e=2E
  * @param gc            Garbage collection arena to use when allocati=
ng string=2E
  *
- * @return              a string containing the certifica=
te fingerprint
+ * @return              a buffer containing the certificate=
 fingerprint
  */
-struct buffer x509_get_sha1_fingerprint(openvpn_x509_cer=
t_t *cert, struct gc_arena *gc);
-
-/**
- * Retrieve the certificate's SHA2=
56 fingerprint=2E
- *
- * @param cert          Certificate to retrieve the =
fingerprint from=2E
- * @param gc            Garbage collection arena to us=
e when allocating string=2E
- *
- * @return              a string containin=
g the certificate fingerprint
- */
-struct buffer x509_get_sha256_fingerpri=
nt(openvpn_x509_cert_t *cert, struct gc_arena *gc);
+struct buffer x509_get=
_fingerprint(openvpn_x509_cert_t *cert, hash_algo_type algo,
+             =
                      struct gc_arena *gc);
 
 /*
  * Retrieve the certific=
ate's username from the specified field=2E
diff --git a/src/openvpn/ssl_ver=
ify_mbedtls=2Ec b/src/openvpn/ssl_verify_mbedtls=2Ec
index 3e0a4ea=2E=2E33f=
b9b0 100644
--- a/src/openvpn/ssl_verify_mbedtls=2Ec
+++ b/src/openvpn/ssl_=
verify_mbedtls=2Ec
@@ -76,7 +76,7 @@
     }
 
     /* Remember certificate =
hash */
-    struct buffer cert_fingerprint =3D x509_get_sha256_fingerprint=
(cert, &gc);
+    const struct buffer cert_fingerprint =3D x509_get_fingerp=
rint(cert, MD_SHA256, &gc);
     cert_hash_remember(session, cert_depth, &c=
ert_fingerprint);
 
     if (session->opt->verify_hash_no_ca)
@@ -529,9 +52=
9,23 @@
     return FAILURE;
 }
 
-static struct buffer
-x509_get_fingerpri=
nt(const mbedtls_md_info_t *md_info, mbedtls_x509_crt *cert, struct gc_aren=
a *gc)
+struct buffer
+x509_get_fingerprint(mbedtls_x509_crt *cert, hash_al=
go_type algo, struct gc_arena *gc)
 {
+    mbedtls_md_type_t md_type =3D MB=
EDTLS_MD_NONE;
+    switch (algo)
+    {
+        case MD_SHA1:
+          =
  md_type =3D MBEDTLS_MD_SHA1;
+            break;
+
+        case MD_SHA25=
6:
+            md_type =3D MBEDTLS_MD_SHA256;
+            break;
+    }
+=
    ASSERT(md_type !=3D MBEDTLS_MD_NONE);
+
+    const mbedtls_md_info_t *m=
d_info =3D mbedtls_md_info_from_type(md_type);
     const size_t md_size =
=3D mbedtls_md_get_size(md_info);
     struct buffer fingerprint =3D alloc_=
buf_gc(md_size, gc);
     mbedtls_md(md_info, cert->raw=2Ep, cert->raw=2Ele=
n, BPTR(&fingerprint));
@@ -539,18 +553,6 @@
     return fingerprint;
 }
 
=
-struct buffer
-x509_get_sha1_fingerprint(mbedtls_x509_crt *cert, struct gc=
_arena *gc)
-{
-    return x509_get_fingerprint(mbedtls_md_info_from_type(M=
BEDTLS_MD_SHA1), cert, gc);
-}
-
-struct buffer
-x509_get_sha256_fingerprin=
t(mbedtls_x509_crt *cert, struct gc_arena *gc)
-{
-    return x509_get_fing=
erprint(mbedtls_md_info_from_type(MBEDTLS_MD_SHA256), cert, gc);
-}
-
 char=
 *
 x509_get_subject(mbedtls_x509_crt *cert, struct gc_arena *gc)
 {
@@ -56=
9,22 +571,6 @@
     return subject;
 }
 
-static void
-do_setenv_x509(struc=
t env_set *es, const char *name, char *value, int depth)
-{
-    char *name=
_expand;
-    size_t name_expand_size;
-
-    string_mod(value, CC_ANY, CC_=
CRLF, '?');
-    msg(D_X509_ATTR, "X509 ATTRIBUTE name=3D'%s' value=3D'%s' =
depth=3D%d", name, value, depth);
-    name_expand_size =3D 64 + strlen(nam=
e);
-    name_expand =3D (char *)malloc(name_expand_size);
-    check_mallo=
c_return(name_expand);
-    snprintf(name_expand, name_expand_size, "X509_%=
d_%s", depth, name);
-    setenv_str(es, name_expand, value);
-    free(nam=
e_expand);
-}
-
 static char *
 asn1_buf_to_c_string(const mbedtls_asn1_buf=
 *orig, struct gc_arena *gc)
 {
@@ -728,23 +714,14 @@
     {
         if (d=
epth =3D=3D 0 || (xt->flags & XT_FULL_CHAIN))
         {
-            if (0=
 =3D=3D strcmp(xt->name, "SHA1") || 0 =3D=3D strcmp(xt->name, "SHA256"))
+ =
           const bool is_sha1 =3D strcmp(xt->name, "SHA1") =3D=3D 0;
+     =
       if (is_sha1 || strcmp(xt->name, "SHA256") =3D=3D 0)
             {
 =
                /* Fingerprint is not part of X509 structure */
-          =
      struct buffer cert_hash;
-                char *fingerprint;
-
-     =
           if (0 =3D=3D strcmp(xt->name, "SHA1"))
-                {
-     =
               cert_hash =3D x509_get_sha1_fingerprint(cert, &gc);
-       =
         }
-                else
-                {
-                    ce=
rt_hash =3D x509_get_sha256_fingerprint(cert, &gc);
-                }
-
- =
               fingerprint =3D
-                    format_hex_ex(BPTR(&cer=
t_hash), BLEN(&cert_hash), 0, 1 | FHE_CAPS, ":", &gc);
+                con=
st hash_algo_type algo =3D is_sha1 ? MD_SHA1 : MD_SHA256;
+                =
struct buffer cert_hash =3D x509_get_fingerprint(cert, algo, &gc);
+       =
         char *fingerprint =3D
+                    format_hex_ex(BPTR(&cer=
t_hash), BLENZ(&cert_hash), 0, 1 | FHE_CAPS, ":", &gc);
                 do=
_setenv_x509(es, xt->name, fingerprint, depth);
             }
            =
 else
diff --git a/src/openvpn/ssl_verify_openssl=2Ec b/src/openvpn/ssl_ver=
ify_openssl=2Ec
index bb5d26d=2E=2E718680b 100644
--- a/src/openvpn/ssl_ver=
ify_openssl=2Ec
+++ b/src/openvpn/ssl_verify_openssl=2Ec
@@ -94,7 +94,7 @@
=
         goto cleanup;
     }
 
-    struct buffer cert_hash =3D x509_get_s=
ha256_fingerprint(current_cert, &gc);
+    const struct buffer cert_hash =
=3D x509_get_fingerprint(current_cert, MD_SHA256, &gc);
     cert_hash_reme=
mber(session, X509_STORE_CTX_get_error_depth(ctx), &cert_hash);
 
     /* d=
id peer present cert which was signed by our root cert? */
@@ -393,22 +393,=
25 @@
 }
 
 struct buffer
-x509_get_sha1_fingerprint(X509 *cert, struct gc_=
arena *gc)
+x509_get_fingerprint(X509 *cert, hash_algo_type algo, struct gc=
_arena *gc)
 {
-    const EVP_MD *sha1 =3D EVP_sha1();
-    struct buffer h=
ash =3D alloc_buf_gc((size_t)EVP_MD_size(sha1), gc);
-    X509_digest(cert,=
 EVP_sha1(), BPTR(&hash), NULL);
-    ASSERT(buf_inc_len(&hash, (int)EVP_MD=
_size(sha1)));
-    return hash;
-}
+    const EVP_MD *md =3D NULL;
+    sw=
itch (algo)
+    {
+        case MD_SHA1:
+            md =3D EVP_sha1();
+=
            break;
 
-struct buffer
-x509_get_sha256_fingerprint(X509 *cert=
, struct gc_arena *gc)
-{
-    const EVP_MD *sha256 =3D EVP_sha256();
-    =
struct buffer hash =3D alloc_buf_gc((size_t)EVP_MD_size(sha256), gc);
-    =
X509_digest(cert, EVP_sha256(), BPTR(&hash), NULL);
-    ASSERT(buf_inc_len=
(&hash, (int)EVP_MD_size(sha256)));
+        case MD_SHA256:
+            m=
d =3D EVP_sha256();
+            break;
+    }
+    ASSERT(md);
+
+    cons=
t int md_size =3D (int)EVP_MD_size(md);
+    struct buffer hash =3D alloc_b=
uf_gc((size_t)md_size, gc);
+    X509_digest(cert, md, BPTR(&hash), NULL);
=
+    ASSERT(buf_inc_len(&hash, md_size));
     return hash;
 }
 
@@ -501,23=
 +504,6 @@
     }
 }
 
-/* worker method for setenv_x509_track */
-static v=
oid
-do_setenv_x509(struct env_set *es, const char *name, char *value, int =
depth)
-{
-    char *name_expand;
-    size_t name_expand_size;
-
-    stri=
ng_mod(value, CC_ANY, CC_CRLF, '?');
-    msg(D_X509_ATTR, "X509 ATTRIBUTE =
name=3D'%s' value=3D'%s' depth=3D%d", name, value, depth);
-    name_expand=
_size =3D 64 + strlen(name);
-    name_expand =3D (char *)malloc(name_expan=
d_size);
-    check_malloc_return(name_expand);
-    snprintf(name_expand, =
name_expand_size, "X509_%d_%s", depth, name);
-    setenv_str(es, name_expa=
nd, value);
-    free(name_expand);
-}
-
 void
 x509_setenv_track(const str=
uct x509_track *xt, struct env_set *es, const int depth, X509 *x509)
 {
@@ =
-539,19 +525,10 @@
                 case NID_sha1:
                 case NI=
D_sha256:
                 {
-                    struct buffer fp_buf;
-  =
                  char *fp_str =3D NULL;
-
-                    if (xt->nid=
 =3D=3D NID_sha1)
-                    {
-                        fp_buf =
=3D x509_get_sha1_fingerprint(x509, &gc);
-                    }
-         =
           else
-                    {
-                        fp_buf =3D =
x509_get_sha256_fingerprint(x509, &gc);
-                    }
-
-         =
           fp_str =3D format_hex_ex(BPTR(&fp_buf), BLEN(&fp_buf), 0, 1 | FH=
E_CAPS, ":", &gc);
+                    const hash_algo_type algo =3D xt->n=
id =3D=3D NID_sha1 ? MD_SHA1 : MD_SHA256;
+                    struct buffe=
r fp_buf =3D x509_get_fingerprint(x509, algo, &gc);
+                    ch=
ar *fp_str =3D
+                        format_hex_ex(BPTR(&fp_buf), BLENZ(=
&fp_buf), 0, 1 | FHE_CAPS, ":", &gc);
                     do_setenv_x509(e=
s, xt->name, fp_str, depth);
                 }
                 break;
dif=
f --git a/tests/unit_tests/openvpn/mock_ssl_dependencies=2Ec b/tests/unit_t=
ests/openvpn/mock_ssl_dependencies=2Ec
index b22dd89=2E=2E65e4635 100644
--=
- a/tests/unit_tests/openvpn/mock_ssl_dependencies=2Ec
+++ b/tests/unit_tes=
ts/openvpn/mock_ssl_dependencies=2Ec
@@ -64,3 +64,9 @@
 {
     return FAILU=
RE;
 }
+
+void
+do_setenv_x509(struct env_set *es, const char *name, char *=
value, int depth)
+{
+    assert_false(true);
+}

-- 
To view, visit https:=
//gerrit=2Eopenvpn=2Enet/c/openvpn/+/2145?usp=3Demail
To unsubscribe, or fo=
r help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?=
usp=3Demail

Gerrit-MessageType: newpatchset
Gerrit-Project: openvpn
Gerrit=
-Branch: master
Gerrit-Change-Id: I76cd424b34e91f07a6d187b23a258d9dcbf7ed0f=

Gerrit-Change-Number: 2145
Gerrit-PatchSet: 6
Gerrit-Owner: R=C4=83zvan Co=
jocaru <razvanc@mailbox=2Eorg>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@=
rfc2549=2Eorg>
Gerrit-Reviewer: Frank Lichtenheld <frank@lichtenheld=2Ecom>=

Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-=
Attention: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Attention: A=
rne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Attention: Frank Lichtenhel=
d <frank@lichtenheld=2Ecom>

--mcmou8kUSdM=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Frank Lichtenheld, R=C4=83zvan Cojocaru=
=2E </p>
<p>R=C4=83zvan Cojocaru <strong>uploaded patch set #6</strong> to =
this change=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/=
2145?usp=3Demail">View Change</a></p><p>The following approvals got outdate=
d and were removed:
Code-Review-1 by Frank Lichtenheld</p><pre class=3D"blo=
cks" style=3D"font-family: monospace,monospace; white-space: pre-wrap;">ssl=
_verify: share fingerprint and x509 env helpers between backends<br><br>Rep=
lace x509_get_sha1_fingerprint() and x509_get_sha256_fingerprint()<br>with =
x509_get_fingerprint(cert, algo, gc) in both backends=2E This also<br>remov=
es the switch in verify_cert(), whose default case could not be<br>reached,=
 as verify_hash_algo is always MD_SHA1 or MD_SHA256=2E The<br>backends now =
switch over the enum without a default, so a new<br>algorithm gets a -Wswit=
ch warning, and ASSERT on unknown values=2E<br><br>Move the identical do_se=
tenv_x509() copies from the backends to<br>ssl_verify=2Ec, with a stub for =
test_ssl as for verify_cert()=2E<br><br>Change-Id: I76cd424b34e91f07a6d187b=
23a258d9dcbf7ed0f<br>Signed-off-by: Razvan Cojocaru &lt;razvanc@mailbox=2Eo=
rg&gt;<br>---<br>M src/openvpn/ssl_verify=2Ec<br>M src/openvpn/ssl_verify_b=
ackend=2Eh<br>M src/openvpn/ssl_verify_mbedtls=2Ec<br>M src/openvpn/ssl_ver=
ify_openssl=2Ec<br>M tests/unit_tests/openvpn/mock_ssl_dependencies=2Ec<br>=
5 files changed, 83 insertions(+), 131 deletions(-)<br><br></pre><pre class=
=3D"blocks" style=3D"font-family: monospace,monospace; white-space: pre-wra=
p;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/45/214=
5/6</pre><pre style=3D"font-family: monospace,monospace; white-space: pre-w=
rap;"><span>diff --git a/src/openvpn/ssl_verify=2Ec b/src/openvpn/ssl_verif=
y=2Ec</span><br><span>index 2f81968=2E=2E604d5e7 100644</span><br><span>---=
 a/src/openvpn/ssl_verify=2Ec</span><br><span>+++ b/src/openvpn/ssl_verify=
=2Ec</span><br><span>@@ -53,6 +53,19 @@</span><br><span>     string_mod(str=
, CC_PRINT, CC_CRLF, &#39;_&#39;);</span><br><span> }</span><br><span> </sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+void</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+do_setenv_x509(struct env_set *es, con=
st char *name, char *value, int depth)</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    string_mod(value, CC_ANY, CC_CRLF, &#39;?&#39;);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    msg(D_X509_ATTR, &quot;X509 ATTRIBUTE=
 name=3D&#39;%s&#39; value=3D&#39;%s&#39; depth=3D%d&quot;, name, value, de=
pth);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    const size=
_t name_expand_size =3D 64 + strlen(name);</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    char *name_expand =3D malloc(name_expand_size);<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    check_malloc_ret=
urn(name_expand);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  snprintf(name_expand, name_expand_size, &quot;X509_%d_%s&quot;, depth, na=
me);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    setenv_str(=
es, name_expand, value);</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    free(name_expand);</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br=
><span> /*</span><br><span>  * Export the untrusted IP address and port to =
the environment</span><br><span>  */</span><br><span>@@ -433,8 +446,8 @@</s=
pan><br><span> </span><br><span>     /* export X509 cert fingerprints */</s=
pan><br><span>     {</span><br><span style=3D"color: hsl(0, 100%, 40%);">- =
       struct buffer sha1 =3D x509_get_sha1_fingerprint(peer_cert, &amp;gc)=
;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        struct buffe=
r sha256 =3D x509_get_sha256_fingerprint(peer_cert, &amp;gc);</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+        struct buffer sha1 =3D x5=
09_get_fingerprint(peer_cert, MD_SHA1, &amp;gc);</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+        struct buffer sha256 =3D x509_get_fing=
erprint(peer_cert, MD_SHA256, &amp;gc);</span><br><span> </span><br><span> =
        snprintf(envname, sizeof(envname), &quot;tls_digest_%d&quot;, cert_=
depth);</span><br><span>         setenv_str(es, envname, format_hex_ex(BPTR=
(&amp;sha1), BLEN(&amp;sha1), 0, 1, &quot;:&quot;, &amp;gc));</span><br><sp=
an>@@ -676,31 +689,7 @@</span><br><span> </span><br><span>     if (cert_dep=
th =3D=3D opt-&gt;verify_hash_depth &amp;&amp; opt-&gt;verify_hash)</span><=
br><span>     {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-      =
  struct buffer cert_fp =3D { 0 };</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        =
switch (opt-&gt;verify_hash_algo)</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-        {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
            case MD_SHA1:</span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-                cert_fp =3D x509_get_sha1_fingerprint(cert, &amp;gc);</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-                break;<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-            case MD_SHA256:</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-                cert_fp =3D x509_get_=
sha256_fingerprint(cert, &amp;gc);</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-                break;</span><br><span style=3D"color: hsl(0, =
100%, 40%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%);">-       =
     default:</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        =
        /* This should normally not happen at all; the algorithm used</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-                 * is parse=
d by add_option() [options=2Ec] and set to a predefined</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-                 * value in an enumerated=
 type=2E  So if this unlikely scenario</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-                 * happens, consider this a failure</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-                 */</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-                msg(M_WARN,</s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">-                    &quo=
t;Unexpected invalid algorithm used with &quot;</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-                    &quot;--verify-hash (%i)&quot=
;,</span><br><span style=3D"color: hsl(0, 100%, 40%);">-                   =
 opt-&gt;verify_hash_algo);</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-                ret =3D FAILURE;</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-                goto cleanup;</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-        }</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+        struct buffer cert_fp =3D x509_get_fingerprint(cert,=
 opt-&gt;verify_hash_algo, &amp;gc);</span><br><span> </span><br><span>    =
     if (BLEN(&amp;cert_fp) =3D=3D 0)</span><br><span>         {</span><br>=
<span>diff --git a/src/openvpn/ssl_verify_backend=2Eh b/src/openvpn/ssl_ver=
ify_backend=2Eh</span><br><span>index 46720d6=2E=2E93916b7 100644</span><br=
><span>--- a/src/openvpn/ssl_verify_backend=2Eh</span><br><span>+++ b/src/o=
penvpn/ssl_verify_backend=2Eh</span><br><span>@@ -75,6 +75,17 @@</span><br>=
<span>                         const struct buffer *cert_hash);</span><br><=
span> </span><br><span> /*</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+ * Export an X509 attribute as the X509_&lt;depth&gt;_&lt;name&gt; e=
nvironment variable,</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+ * replacing CR and LF in value with &#39;?&#39;=2E</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+ * @param es            Environment set to add the variabl=
e to</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * @param name =
         Attribute name</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+ * @param value         Attribute value, modified in place</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+ * @param depth         Depth of=
 the certificate the attribute belongs to</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+ */</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+void do_setenv_x509(struct env_set *es, const char *name, char *value=
, int depth);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+/*</span><br><span>  * Li=
brary-specific functions=2E</span><br><span>  *</span><br><span>  * The fol=
lowing functions must be implemented on a library-specific basis=2E</span><=
br><span>@@ -91,24 +102,16 @@</span><br><span> char *x509_get_subject(openv=
pn_x509_cert_t *cert, struct gc_arena *gc);</span><br><span> </span><br><sp=
an> /**</span><br><span style=3D"color: hsl(0, 100%, 40%);">- * Retrieve th=
e certificate&#39;s SHA1 fingerprint=2E</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+ * Retrieve the certificate&#39;s fingerprint=2E</span>=
<br><span>  *</span><br><span>  * @param cert          Certificate to retri=
eve the fingerprint from=2E</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+ * @param algo          Hash algorithm to use=2E</span><br><span>  =
* @param gc            Garbage collection arena to use when allocating stri=
ng=2E</span><br><span>  *</span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">- * @return              a string containing the certificate fingerprint=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * @return         =
     a buffer containing the certificate fingerprint</span><br><span>  */</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-struct buffer x509_get_=
sha1_fingerprint(openvpn_x509_cert_t *cert, struct gc_arena *gc);</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-/**</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">- * Retrieve the certificate&#39;s SHA256 fingerprint=2E</span><br><spa=
n style=3D"color: hsl(0, 100%, 40%);">- *</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">- * @param cert          Certificate to retrieve the fin=
gerprint from=2E</span><br><span style=3D"color: hsl(0, 100%, 40%);">- * @p=
aram gc            Garbage collection arena to use when allocating string=
=2E</span><br><span style=3D"color: hsl(0, 100%, 40%);">- *</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">- * @return              a string cont=
aining the certificate fingerprint</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">- */</span><br><span style=3D"color: hsl(0, 100%, 40%);">-struc=
t buffer x509_get_sha256_fingerprint(openvpn_x509_cert_t *cert, struct gc_a=
rena *gc);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+struct bu=
ffer x509_get_fingerprint(openvpn_x509_cert_t *cert, hash_algo_type algo,</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+                     =
              struct gc_arena *gc);</span><br><span> </span><br><span> /*</=
span><br><span>  * Retrieve the certificate&#39;s username from the specifi=
ed field=2E</span><br><span>diff --git a/src/openvpn/ssl_verify_mbedtls=2Ec=
 b/src/openvpn/ssl_verify_mbedtls=2Ec</span><br><span>index 3e0a4ea=2E=2E33=
fb9b0 100644</span><br><span>--- a/src/openvpn/ssl_verify_mbedtls=2Ec</span=
><br><span>+++ b/src/openvpn/ssl_verify_mbedtls=2Ec</span><br><span>@@ -76,=
7 +76,7 @@</span><br><span>     }</span><br><span> </span><br><span>     /*=
 Remember certificate hash */</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-    struct buffer cert_fingerprint =3D x509_get_sha256_fingerprint(=
cert, &amp;gc);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
const struct buffer cert_fingerprint =3D x509_get_fingerprint(cert, MD_SHA2=
56, &amp;gc);</span><br><span>     cert_hash_remember(session, cert_depth, =
&amp;cert_fingerprint);</span><br><span> </span><br><span>     if (session-=
&gt;opt-&gt;verify_hash_no_ca)</span><br><span>@@ -529,9 +529,23 @@</span><=
br><span>     return FAILURE;</span><br><span> }</span><br><span> </span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-static struct buffer</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-x509_get_fingerprint(const mbed=
tls_md_info_t *md_info, mbedtls_x509_crt *cert, struct gc_arena *gc)</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+struct buffer</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+x509_get_fingerprint(mbedtls_x50=
9_crt *cert, hash_algo_type algo, struct gc_arena *gc)</span><br><span> {</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    mbedtls_md_type_t=
 md_type =3D MBEDTLS_MD_NONE;</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    switch (algo)</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
  case MD_SHA1:</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
        md_type =3D MBEDTLS_MD_SHA1;</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+            break;</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
     case MD_SHA256:</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+            md_type =3D MBEDTLS_MD_SHA256;</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+            break;</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    ASSERT(md_type !=3D MBEDTLS_MD_NONE);</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    const mbedtls_md_info_t *md_info =3D mbedtls_md_info_from_t=
ype(md_type);</span><br><span>     const size_t md_size =3D mbedtls_md_get_=
size(md_info);</span><br><span>     struct buffer fingerprint =3D alloc_buf=
_gc(md_size, gc);</span><br><span>     mbedtls_md(md_info, cert-&gt;raw=2Ep=
, cert-&gt;raw=2Elen, BPTR(&amp;fingerprint));</span><br><span>@@ -539,18 +=
553,6 @@</span><br><span>     return fingerprint;</span><br><span> }</span>=
<br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-struct buf=
fer</span><br><span style=3D"color: hsl(0, 100%, 40%);">-x509_get_sha1_fing=
erprint(mbedtls_x509_crt *cert, struct gc_arena *gc)</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-{</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-    return x509_get_fingerprint(mbedtls_md_info_from_type(MBEDT=
LS_MD_SHA1), cert, gc);</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-}</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-struct buffer</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-x509_get_sha256_fingerprint(mbedtls_x509_crt *c=
ert, struct gc_arena *gc)</span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-{</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    return x509_=
get_fingerprint(mbedtls_md_info_from_type(MBEDTLS_MD_SHA256), cert, gc);</s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">-}</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-</span><br><span> char *</span><br><span> x=
509_get_subject(mbedtls_x509_crt *cert, struct gc_arena *gc)</span><br><spa=
n> {</span><br><span>@@ -569,22 +571,6 @@</span><br><span>     return subje=
ct;</span><br><span> }</span><br><span> </span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-static void</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-do_setenv_x509(struct env_set *es, const char *name, char *value, =
int depth)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-{</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-    char *name_expand;</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-    size_t name_expand_size;</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-    string_mod(value, CC_ANY, CC_CRLF, &#39=
;?&#39;);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    msg(D_X5=
09_ATTR, &quot;X509 ATTRIBUTE name=3D&#39;%s&#39; value=3D&#39;%s&#39; dept=
h=3D%d&quot;, name, value, depth);</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-    name_expand_size =3D 64 + strlen(name);</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-    name_expand =3D (char *)malloc(name_=
expand_size);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    chec=
k_malloc_return(name_expand);</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-    snprintf(name_expand, name_expand_size, &quot;X509_%d_%s&quot;,=
 depth, name);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    set=
env_str(es, name_expand, value);</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-    free(name_expand);</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-}</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><=
br><span> static char *</span><br><span> asn1_buf_to_c_string(const mbedtls=
_asn1_buf *orig, struct gc_arena *gc)</span><br><span> {</span><br><span>@@=
 -728,23 +714,14 @@</span><br><span>     {</span><br><span>         if (dep=
th =3D=3D 0 || (xt-&gt;flags &amp; XT_FULL_CHAIN))</span><br><span>        =
 {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-            if (0 =
=3D=3D strcmp(xt-&gt;name, &quot;SHA1&quot;) || 0 =3D=3D strcmp(xt-&gt;name=
, &quot;SHA256&quot;))</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+            const bool is_sha1 =3D strcmp(xt-&gt;name, &quot;SHA1&quot;)=
 =3D=3D 0;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+         =
   if (is_sha1 || strcmp(xt-&gt;name, &quot;SHA256&quot;) =3D=3D 0)</span><=
br><span>             {</span><br><span>                 /* Fingerprint is =
not part of X509 structure */</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-                struct buffer cert_hash;</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-                char *fingerprint;</span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-                if (0 =3D=3D strcmp(xt-&gt;name, &quot;S=
HA1&quot;))</span><br><span style=3D"color: hsl(0, 100%, 40%);">-          =
      {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-              =
      cert_hash =3D x509_get_sha1_fingerprint(cert, &amp;gc);</span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-                }</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-                else</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-                {</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-                    cert_hash =3D x509_get_=
sha256_fingerprint(cert, &amp;gc);</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-                }</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%);">-            =
    fingerprint =3D</span><br><span style=3D"color: hsl(0, 100%, 40%);">-  =
                  format_hex_ex(BPTR(&amp;cert_hash), BLEN(&amp;cert_hash),=
 0, 1 | FHE_CAPS, &quot;:&quot;, &amp;gc);</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+                const hash_algo_type algo =3D is_sha=
1 ? MD_SHA1 : MD_SHA256;</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+                struct buffer cert_hash =3D x509_get_fingerprint(cert,=
 algo, &amp;gc);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
             char *fingerprint =3D</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+                    format_hex_ex(BPTR(&amp;cert_hash), BLEN=
Z(&amp;cert_hash), 0, 1 | FHE_CAPS, &quot;:&quot;, &amp;gc);</span><br><spa=
n>                 do_setenv_x509(es, xt-&gt;name, fingerprint, depth);</sp=
an><br><span>             }</span><br><span>             else</span><br><sp=
an>diff --git a/src/openvpn/ssl_verify_openssl=2Ec b/src/openvpn/ssl_verify=
_openssl=2Ec</span><br><span>index bb5d26d=2E=2E718680b 100644</span><br><s=
pan>--- a/src/openvpn/ssl_verify_openssl=2Ec</span><br><span>+++ b/src/open=
vpn/ssl_verify_openssl=2Ec</span><br><span>@@ -94,7 +94,7 @@</span><br><spa=
n>         goto cleanup;</span><br><span>     }</span><br><span> </span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-    struct buffer cert_hash =3D=
 x509_get_sha256_fingerprint(current_cert, &amp;gc);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    const struct buffer cert_hash =3D x50=
9_get_fingerprint(current_cert, MD_SHA256, &amp;gc);</span><br><span>     c=
ert_hash_remember(session, X509_STORE_CTX_get_error_depth(ctx), &amp;cert_h=
ash);</span><br><span> </span><br><span>     /* did peer present cert which=
 was signed by our root cert? */</span><br><span>@@ -393,22 +393,25 @@</spa=
n><br><span> }</span><br><span> </span><br><span> struct buffer</span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-x509_get_sha1_fingerprint(X509 *c=
ert, struct gc_arena *gc)</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+x509_get_fingerprint(X509 *cert, hash_algo_type algo, struct gc_arena=
 *gc)</span><br><span> {</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-    const EVP_MD *sha1 =3D EVP_sha1();</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-    struct buffer hash =3D alloc_buf_gc((size_t)EVP_MD_=
size(sha1), gc);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    X=
509_digest(cert, EVP_sha1(), BPTR(&amp;hash), NULL);</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-    ASSERT(buf_inc_len(&amp;hash, (int)EVP_=
MD_size(sha1)));</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    r=
eturn hash;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-}</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    const EVP_MD *md =3D NUL=
L;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    switch (algo)=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+        case MD_SHA1:</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+            md =3D EVP_sha1();<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+            break;</=
span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-struc=
t buffer</span><br><span style=3D"color: hsl(0, 100%, 40%);">-x509_get_sha2=
56_fingerprint(X509 *cert, struct gc_arena *gc)</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-{</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-    const EVP_MD *sha256 =3D EVP_sha256();</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-    struct buffer hash =3D alloc_buf_gc((size_t)=
EVP_MD_size(sha256), gc);</span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-    X509_digest(cert, EVP_sha256(), BPTR(&amp;hash), NULL);</span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-    ASSERT(buf_inc_len(&amp;hash,=
 (int)EVP_MD_size(sha256)));</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+        case MD_SHA256:</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+            md =3D EVP_sha256();</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+            break;</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    ASSERT(md);</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    const in=
t md_size =3D (int)EVP_MD_size(md);</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    struct buffer hash =3D alloc_buf_gc((size_t)md_size, gc=
);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    X509_digest(c=
ert, md, BPTR(&amp;hash), NULL);</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    ASSERT(buf_inc_len(&amp;hash, md_size));</span><br><span> =
    return hash;</span><br><span> }</span><br><span> </span><br><span>@@ -5=
01,23 +504,6 @@</span><br><span>     }</span><br><span> }</span><br><span> =
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-/* worker method for =
setenv_x509_track */</span><br><span style=3D"color: hsl(0, 100%, 40%);">-s=
tatic void</span><br><span style=3D"color: hsl(0, 100%, 40%);">-do_setenv_x=
509(struct env_set *es, const char *name, char *value, int depth)</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-{</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-    char *name_expand;</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-    size_t name_expand_size;</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-    string_mod(value, CC_ANY, CC_CRLF, &#39;?&#39;);</span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-    msg(D_X509_ATTR, &quot;X509 A=
TTRIBUTE name=3D&#39;%s&#39; value=3D&#39;%s&#39; depth=3D%d&quot;, name, v=
alue, depth);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    name=
_expand_size =3D 64 + strlen(name);</span><br><span style=3D"color: hsl(0, =
100%, 40%);">-    name_expand =3D (char *)malloc(name_expand_size);</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-    check_malloc_return(name_=
expand);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    snprintf(=
name_expand, name_expand_size, &quot;X509_%d_%s&quot;, depth, name);</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-    setenv_str(es, name_expa=
nd, value);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    free(n=
ame_expand);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-}</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span> void</span>=
<br><span> x509_setenv_track(const struct x509_track *xt, struct env_set *e=
s, const int depth, X509 *x509)</span><br><span> {</span><br><span>@@ -539,=
19 +525,10 @@</span><br><span>                 case NID_sha1:</span><br><sp=
an>                 case NID_sha256:</span><br><span>                 {</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-                    struc=
t buffer fp_buf;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-     =
               char *fp_str =3D NULL;</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%);">-     =
               if (xt-&gt;nid =3D=3D NID_sha1)</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-                    {</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-                        fp_buf =3D x509_get_sha1_f=
ingerprint(x509, &amp;gc);</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-                    }</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-                    else</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-                    {</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-                        fp_buf =3D x509_get_sha256_fingerprint(x509=
, &amp;gc);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-          =
          }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-                    fp_str =3D =
format_hex_ex(BPTR(&amp;fp_buf), BLEN(&amp;fp_buf), 0, 1 | FHE_CAPS, &quot;=
:&quot;, &amp;gc);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
                   const hash_algo_type algo =3D xt-&gt;nid =3D=3D NID_sha1=
 ? MD_SHA1 : MD_SHA256;</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+                    struct buffer fp_buf =3D x509_get_fingerprint(x509,=
 algo, &amp;gc);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
                 char *fp_str =3D</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+                        format_hex_ex(BPTR(&amp;fp_buf), BLEN=
Z(&amp;fp_buf), 0, 1 | FHE_CAPS, &quot;:&quot;, &amp;gc);</span><br><span> =
                    do_setenv_x509(es, xt-&gt;name, fp_str, depth);</span><=
br><span>                 }</span><br><span>                 break;</span><=
br><span>diff --git a/tests/unit_tests/openvpn/mock_ssl_dependencies=2Ec b/=
tests/unit_tests/openvpn/mock_ssl_dependencies=2Ec</span><br><span>index b2=
2dd89=2E=2E65e4635 100644</span><br><span>--- a/tests/unit_tests/openvpn/mo=
ck_ssl_dependencies=2Ec</span><br><span>+++ b/tests/unit_tests/openvpn/mock=
_ssl_dependencies=2Ec</span><br><span>@@ -64,3 +64,9 @@</span><br><span> {<=
/span><br><span>     return FAILURE;</span><br><span> }</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+void</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+do_setenv_x509(struct env_set *es, const char *name, char *value, int dep=
th)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    assert_false(true);</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+}</span><br></pre><p>To view, =
visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2145?usp=3Demai=
l">change 2145</a>=2E To unsubscribe, or for help writing mail filters, vis=
it <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings=
</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><di=
v itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"=
><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/=
2145?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div><=
/div>

<div style=3D"display:none"> Gerrit-MessageType: newpatchset </div>
=
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"d=
isplay:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Ger=
rit-Change-Id: I76cd424b34e91f07a6d187b23a258d9dcbf7ed0f </div>
<div style=
=3D"display:none"> Gerrit-Change-Number: 2145 </div>
<div style=3D"display:=
none"> Gerrit-PatchSet: 6 </div>
<div style=3D"display:none"> Gerrit-Owner:=
 R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"di=
splay:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&g=
t; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Frank Lichtenheld &=
lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-C=
C: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<di=
v style=3D"display:none"> Gerrit-Attention: R=C4=83zvan Cojocaru &lt;razvan=
c@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: A=
rne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display=
:none"> Gerrit-Attention: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt;=
 </div>

</body></html>
--mcmou8kUSdM=--


--===============0751768249757586082==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============0751768249757586082==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============0751768249757586082==--

