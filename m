Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AC6E606A31F
	for <openvpn-devel@archiver.kernel.org>; Mon, 28 Dec 2026 23:47:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=hzDhne/D;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=OYwJRsS0;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=S6sw5z02;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=CKop2Hl+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=nRBGvrx8bb6NJnPgkg6QgpyS0ypP0R53zvlNnfq7r0M=; b=hzDhne/DxQZjHzpc/gYLBX38nH
	+mPUgdJYXyqjcxR4gHFslBKB6lXOuPSyAcjTAZP7xbY2JxBkxuLCpHF4lzpBGGYa0NTpGuzZgFhhw
	TCPmNsydf34lmwXTPQA9dsWLm5hO0W5GW2al98A5+lajdOKhIfO5DkbvazFHv0JZWatM=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xiKQp-00000000490-3DAw;
	Mon, 28 Dec 2026 23:47:11 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xiKQm-0000000048s-26Eu
 for openvpn-devel@lists.sourceforge.net;
 Mon, 28 Dec 2026 23:47:08 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:Date:From
 :Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=hSZZsGRNR7Ltj20Qmlv9yZIH4svw702XVufEVaBIc8k=; b=OYwJRsS0awmuLB014/BTIQh71M
 J9kp26nKpYLSsYluHF7faY/5fz4d96G+GSNL5kHzXYYQl/uAzMCLu1ryvPW21hzm9H/CwY+HZhWh4
 PhSeF9gDiYRGhHsb4ZOA35npKcnqINK7mA8LIhfEHL1I92x4erL4ijem+LzxVi7iGxEk=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:Date:From:Sender:To:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=hSZZsGRNR7Ltj20Qmlv9yZIH4svw702XVufEVaBIc8k=; b=S6sw5z024FKZz+weVLkCMkM/Jk
 r5aBRu39VmI048Iqux7MiD8Xo9j8k5O24ygP5bTK/96QS8sMP0oAUxZomGXHjlc0H3cxdK5djeWO2
 QOsDhZsJfO/wJKUAoMqNw3aaofbw5HP6mkUUjnVLa6zXiexABNGapoEQ78orGwc9apJs=;
Received: from mail-wr1-f42.google.com ([209.85.221.42])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xiKQj-000000008D3-1oTy for openvpn-devel@lists.sourceforge.net;
 Mon, 28 Dec 2026 23:47:08 +0000
Received: by mail-wr1-f42.google.com with SMTP id
 ffacd0b85a97d-4f156d4b91cso1833525f8f.3
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 28 Dec 2026 15:47:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798501619; x=1799106419; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :date:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=hSZZsGRNR7Ltj20Qmlv9yZIH4svw702XVufEVaBIc8k=;
 b=CKop2Hl+Nch36MTkJcJkGJYN8JgTphB2PFCTOO6KRTU7nrVlhYH2CeLpvr4pC2WEAu
 SvrmDs05vMNnvxHThJMfOqny9rcpeu8vmqGP/gSYgWRV+f8eOYF20ybIRxIWRyMikQPn
 V2wj/Q+Fo3esoHkXV/a3DghW+9jfjvChj6r95OIqxJAtESIKvvkdp5oewn0qVbZwb9Iv
 +0rHQlvS6fJ8GJ9LT9A2DNZ61Av02rtNWZDnjHRdGr7k2iCUNtyfA2a5E/CKBv25fEu2
 SbOUgGIpxlU3V64N4PfYKr1Z8sTiXC2pEjhLjrv90+QEU1rjklrGTk+twa1cUxL0ufjB
 S8sA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798501619; x=1799106419;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=hSZZsGRNR7Ltj20Qmlv9yZIH4svw702XVufEVaBIc8k=;
 b=U6QN4fPvbJGy1huX9VE6Sq7RMFucnzNj4khZ17qPjQu2n6yFAjTNJjnEpvNF+1dk8/
 AgS0JxnKWIjS9k8wdAmH5qeSxjmJLD9TgVqz5iW6d5XO1XnDzGHwGGyHXUdZ/Ito0TeC
 H7EPIwa7SKms/31SU4g3XGYogAUtYsTxK45TRoPbD99iBgEgcD2wxh28BEDuRUdSthq7
 HynZTQcNcMizjPkTbaHIXL7eDyW95hSvE9HwaZUXMQn5vIWfUqqJtE2x4jbLIE2FhAZX
 1ohcHblnWY0R2Hlo6picEjpIyqhP6rmKpCLBgHvzk3xTRmLy1POBddQbWEaynib7QOwC
 ww3g==
X-Gm-Message-State: AB4q+uHvaA9+ndxuytIMiNamGSEQ8ItUchDFc/2rt/ih4Wzovi/TeK71
 KvuXDANXV7DAp6JJ8h7z+l5WomD8IgWoE4Me3whlaVuWUgGgyMBzKpZfA7vedWlTjW7dQCHCjIC
 j9AwuSxhesvBqw25LYIbJHtleMOJ5eo19qc6ZBZFX09WlzQGuqMaih8QvpgOrljuEMZz8pC1jEz
 HSZe0iFw==
X-Gm-Gg: AZFdTZcWy/p37vImYodfA+1QtGlJU1iNIYa2ekF9hBY3iWjv0XS/x1G2Fc0kFC/Uh23
 dGs38sceMYXjn2Lm2q+SS6skW+AnSEQCLYfBevVb9jS4b4BAonEBILoF9k1f7zcxWY349fOMeRt
 9tHiDWjpsM3HFbTWkn2qvyWLoCe/p1r7qA2OTPxHTtsdB5HwkSi/yUUxZeBEDJyHj7PXN+b+2Y4
 7Iiq2vTzk3QsoE1SQrWp8QcP3W1eN2Q4ocFFr13uo7rEAt/zYJYist46NqT9ANRuKpg4QeVoZVn
 YwcK/9uOpi3tmjub/ezen4Tih359/xof+HGi4a4TXvVukTqDiaNh0RWsiIfXW9swx/L8OiUrwHj
 oO99xfbJpIYBpuZBbT5riXsCqlLRF1frgq2e4hxDmSi3ukGYJckyM5GSW8WdrEIdH2lB2kdi6GN
 6VKe2o7qdUgP+xCgcinHAl8X57kNxM6BtEOPK8B8GYfP3GO6qxTgSGykQE+PVQu7cXrTmRCz5YG
 9OHXXzPqhE89cYlz0shSkj+k/03p181LVqbLO6kt42p8PQ+g20h/z3aR4q70sDFqZs0fy2cdP9R
 HHcPWA9QyqmVIafde0jIqHoqjocqZB4dUK3QbQ8oa/XFBqaf9eRHr0fbLirRjqEL9fuZmySkzmR
 +jC0qonJsi4o+mKi40OuniouDpt+J5WXE6KtqvOwQhzJsU3/1PlfriBz3W72tt+FHvp31cnz446
 r6S5W7gZkeVvOkgdT9ggSw1dX4VAhypoQiInb0AQ==
X-Received: by 2002:a05:6000:4517:b0:4f1:4dcb:d8be with SMTP id
 ffacd0b85a97d-4f14dcbda91mr15928141f8f.38.1798501618659; 
 Mon, 28 Dec 2026 15:46:58 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f14e68a5c3sm31021220f8f.3.2026.12.28.15.46.58
 for <openvpn-devel@lists.sourceforge.net>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Dec 2026 15:46:58 -0800 (PST)
X-Google-Original-From: "Arne Schwabe (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 28 Dec 2026 23:46:58 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: Ica34d9d921360af8ea7c20c299d68aab455e0d04
X-Gerrit-Change-Number: 2501
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2501?usp=email>
X-Gerrit-Commit: ecf6d4b739bca907e9d7d5eeda292eea35308b6c
References: <gerrit.1798501616000.Ica34d9d921360af8ea7c20c299d68aab455e0d04@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4NTAxNjE2MDAwLkljYTM0ZDlkOTIxMzYwYWY4ZWE3YzIwYzI5OWQ2OGFhYjQ1NWUwZDA0QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <12fd032b207eb45a16ceda079923d9302cb1a662-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.0 (+)
X-Headers-End: 1xiKQj-000000008D3-1oTy
Subject: [Openvpn-devel] [M] Change in openvpn[master]: Align --tls-groups
 behaviour of other TLS backends with OpenSSL 3.5.0
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Arne Schwabe \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: arne-openvpn@rfc2549.org, openvpn-devel@lists.sourceforge.net
Cc: "Arne Schwabe \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============0444245488204770594=="
X-Spam-Status: No, score=-7.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,MISSING_HEADERS,
	SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============0444245488204770594==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="lluPbSmdr8U="; charset=UTF-8

--lluPbSmdr8U=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Arne Schwabe has uploaded this change for review=2E ( https://gerrit=2Eopen=
vpn=2Enet/c/openvpn/+/2501?usp=3Demail )


Change subject: Align --tls-grou=
ps behaviour of other TLS backends with OpenSSL 3=2E5=2E0
=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

Align --tls-groups behaviour=
 of other TLS backends with OpenSSL 3=2E5=2E0

This now errors out on all T=
LS backends when an unknown group
is specified=2E Also add support for ? to=
 allow ignoring these as with
OpenSSL 3=2E5=2E0=2E Also ignore * as keyshar=
e indicate for improved
compatibility=2E

Change-Id: Ica34d9d921360af8ea7c2=
0c299d68aab455e0d04
---
M Changes=2Emd
M doc/man-sections/tls-options=2Erst=

M src/openvpn/ssl_mbedtls=2Ec
M src/openvpn/ssl_openssl=2Ec
M tests/unit_t=
ests/openvpn/test_ssl=2Ec
5 files changed, 110 insertions(+), 18 deletions(=
-)



  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/01=
/2501/1

diff --git a/Changes=2Emd b/Changes=2Emd
index a2f2a69=2E=2E091ea1=
e1 100644
--- a/Changes=2Emd
+++ b/Changes=2Emd
@@ -57,6 +57,14 @@
   comma=
nd sources `dns_vars_file`, you can remove that, the variable is no
   long=
er set=2E
 
+* **`tls-groups` errors out with unknown groups on all TLS bac=
kends**
+     
+  Previously only on OpenSSL 3=2E0+, unknown groups caused =
OpenVPN to 
+  error out=2E Now all TLS backend will use that behaviour=2E =
Additionally,
+  indicating an optional group by prefixing it with ? is now=
 also allowed
+  on other TLS backends and * to indicate a keyshare is igno=
red to improve
+  compatibility=2E
+
 ## Maintainer-visible changes
 
 - Th=
e configure-time option `--enable-debug` is no longer  available
diff --git=
 a/doc/man-sections/tls-options=2Erst b/doc/man-sections/tls-options=2Erst
=
index 3aa710c=2E=2E6a31667 100644
--- a/doc/man-sections/tls-options=2Erst
=
+++ b/doc/man-sections/tls-options=2Erst
@@ -387,21 +387,30 @@
     Set the=
 allowed elliptic curves/groups for the TLS session=2E
     These groups ar=
e allowed to be used in signatures and key exchange=2E
 
+    The default l=
ist of TLS libraries that is used when the option is unset
+    typically h=
as at least one hybrid PQ key-exchange
+    like X25519MLKEM768 and multipl=
e classical groups enabled like
+    X25519, P-256, X448 and P-384=2E
+
   =
  mbedTLS currently allows all known curves per default=2E
 
-    OpenSSL 1=
=2E1+ restricts the list per default to
-    ::
-
-      "X25519:secp256r1:=
X448:secp521r1:secp384r1"=2E
-
-    If you use certificates that use non-st=
andard curves, you
-    might need to add them here=2E If you do not force =
the ecdh curve
+    If you use certificates that use non-standard curves wi=
th TLS 1=2E2, you
+    might need to add these curves here=2E If you do not=
 force the ecdh curve
     by using ``--ecdh-curve``, the groups for ecdh w=
ill also be picked
     from this list=2E
 
     OpenVPN maps the curve nam=
e ``secp256r1`` to ``prime256v1`` to allow
     specifying the same tls-gro=
ups option for mbedTLS and OpenSSL=2E
 
+    When compiled with OpenSSL 3=
=2E0+ as TLS backend, the syntax described
+    in the OpenSSL SSL_set1_gro=
ups_list(3) manual page is used for this
+    option=2E
+
+    On other TLS=
 libraries the syntax follows the OpenSSL 3=2E0+ syntax
+    and only accep=
ts a list of : separated groups=2E The character ? to
+    indicate optiona=
l groups is supported as well=2E The * character to
+    indicate a keyshar=
e is ignored and the use of / and - is unsupported=2E
+
     Warning: this =
option not only affects elliptic curve certificates
     but also the key e=
xchange in TLS 1=2E3 and using this option improperly
     will disable TLS=
 1=2E3=2E
diff --git a/src/openvpn/ssl_mbedtls=2Ec b/src/openvpn/ssl_mbedtl=
s=2Ec
index b679fb7=2E=2E7627a11 100644
--- a/src/openvpn/ssl_mbedtls=2Ec
+=
++ b/src/openvpn/ssl_mbedtls=2Ec
@@ -344,10 +344,35 @@
     const char *tok=
en;
     while ((token =3D strsep(&tmp_groups, ":")))
     {
-        const=
 mbedtls_ecp_curve_info *ci =3D mbedtls_ecp_curve_info_from_name(token);
- =
       if (!ci)
+        bool optional =3D false;
+        const char *grou=
p =3D token;
+
+        if (group[0] =3D=3D '*')
         {
-            ms=
g(M_WARN, "Warning unknown curve/group specified: %s", token);
+           =
 /* ignore keyshare indicator when first character */
+            group++;=

+        }
+
+        if (group[0] =3D=3D '?')
+        {
+            opt=
ional =3D true;
+            group++;
+        }
+
+        if (group[0] =
=3D=3D '*')
+        {
+            /* ignore keyshare indicator also in th=
e case of ?* */
+            group++;
+        }
+
+        const mbedtls_e=
cp_curve_info *ci =3D mbedtls_ecp_curve_info_from_name(group);
+        if =
(!ci && optional)
+        {
+            msg(M_WARN, "Warning: ignoring un=
known optional curve/group: %s", token);
+        }
+        else if (!ci &=
& !optional)
+        {
+            msg(M_FATAL, "Error: unknown curve/gro=
up specified: %s", token);
         }
         else
         {
diff --git a=
/src/openvpn/ssl_openssl=2Ec b/src/openvpn/ssl_openssl=2Ec
index 41ec9c3=2E=
=2E471a493 100644
--- a/src/openvpn/ssl_openssl=2Ec
+++ b/src/openvpn/ssl_o=
penssl=2Ec
@@ -543,15 +543,41 @@
     const char *token;
     while ((token=
 =3D strsep(&tmp_groups, ":")))
     {
-        if (streq(token, "secp256r1=
"))
-        {
-            token =3D "prime256v1";
-        }
-        int=
 nid =3D OBJ_sn2nid(token);
+        const char *group =3D token;
+        =
bool optional =3D false;
 
-        if (nid =3D=3D 0)
+        if (group[0]=
 =3D=3D '*')
         {
-            msg(M_WARN, "Warning unknown curve/gro=
up specified: %s", token);
+            /* ignore keyshare indicator when f=
irst character */
+            group++;
+        }
+
+        if (group[0] =
=3D=3D '?')
+        {
+            optional =3D true;
+            group++=
;
+        }
+
+        if (group[0] =3D=3D '*')
+        {
+            /*=
 ignore keyshare indicator also in the case of ?* */
+            group++;
=
+        }
+
+        if (streq(group, "secp256r1"))
+        {
+          =
  group =3D "prime256v1";
+        }
+
+        int nid =3D OBJ_sn2nid(grou=
p);
+
+        if (nid =3D=3D 0 && optional)
+        {
+            msg(M_=
WARN, "Warning: Ignoring optional unknown curve/group: %s", token);
+      =
  }
+        else if (nid =3D=3D 0 && !optional)
+        {
+            ms=
g(M_FATAL, "Error: unknown curve/group specified: %s", token);
         }
 =
        else
         {
diff --git a/tests/unit_tests/openvpn/test_ssl=2Ec =
b/tests/unit_tests/openvpn/test_ssl=2Ec
index 9a28a9d=2E=2Eb081847 100644
-=
-- a/tests/unit_tests/openvpn/test_ssl=2Ec
+++ b/tests/unit_tests/openvpn/t=
est_ssl=2Ec
@@ -1145,6 +1145,29 @@
     gc_free(&gc);
 }
 
+
+static void
+=
test_set_tls_groups(void **state)
+{
+    struct tls_root_ctx ctx;
+
+    t=
ls_ctx_new(&ctx);
+
+    /* An invalid group should be ignored */
+    tls_=
ctx_set_tls_groups(&ctx, "secp384r1:?nonvalid");
+
+    /* These variants s=
hould also work */
+    tls_ctx_set_tls_groups(&ctx, "*secp384r1:X25519");
=
+
+    tls_ctx_set_tls_groups(&ctx, "?secp521r1");
+
+    /* This should ca=
use a M_FATAL error message */
+    expect_assert_failure(tls_ctx_set_tls_g=
roups(&ctx, "secp384r1:nonvalid"));
+
+    tls_ctx_free(&ctx);
+}
+
+
 int
=
 main(void)
 {
@@ -1178,7 +1201,8 @@
         cmocka_unit_test(test_parse_a=
cc_parameters),
         cmocka_unit_test(test_acc_common_protocols),
     =
    cmocka_unit_test(test_acc_send_message),
-        cmocka_unit_test(test=
_list_intersection)
+        cmocka_unit_test(test_list_intersection),
+   =
     cmocka_unit_test(test_set_tls_groups)
     };
 
 #if defined(ENABLE_CR=
YPTO_OPENSSL)

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/=
+/2501?usp=3Demail
To unsubscribe, or for help writing mail filters, visit =
https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: ne=
wchange
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Ica=
34d9d921360af8ea7c20c299d68aab455e0d04
Gerrit-Change-Number: 2501
Gerrit-Pa=
tchSet: 1
Gerrit-Owner: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC=
: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>

--lluPbSmdr8U=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Arne Schwabe has =
uploaded this change for <strong>review</strong>=2E</p><p><a href=3D"https:=
//gerrit=2Eopenvpn=2Enet/c/openvpn/+/2501?usp=3Demail">View Change</a></p><=
pre class=3D"blocks" style=3D"font-family: monospace,monospace; white-space=
: pre-wrap;">Align --tls-groups behaviour of other TLS backends with OpenSS=
L 3=2E5=2E0<br><br>This now errors out on all TLS backends when an unknown =
group<br>is specified=2E Also add support for ? to allow ignoring these as =
with<br>OpenSSL 3=2E5=2E0=2E Also ignore * as keyshare indicate for improve=
d<br>compatibility=2E<br><br>Change-Id: Ica34d9d921360af8ea7c20c299d68aab45=
5e0d04<br>---<br>M Changes=2Emd<br>M doc/man-sections/tls-options=2Erst<br>=
M src/openvpn/ssl_mbedtls=2Ec<br>M src/openvpn/ssl_openssl=2Ec<br>M tests/u=
nit_tests/openvpn/test_ssl=2Ec<br>5 files changed, 110 insertions(+), 18 de=
letions(-)<br><br></pre><pre class=3D"blocks" style=3D"font-family: monospa=
ce,monospace; white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet=
:29418/openvpn refs/changes/01/2501/1</pre><pre style=3D"font-family: monos=
pace,monospace; white-space: pre-wrap;"><span>diff --git a/Changes=2Emd b/C=
hanges=2Emd</span><br><span>index a2f2a69=2E=2E091ea1e1 100644</span><br><s=
pan>--- a/Changes=2Emd</span><br><span>+++ b/Changes=2Emd</span><br><span>@=
@ -57,6 +57,14 @@</span><br><span>   command sources `dns_vars_file`, you c=
an remove that, the variable is no</span><br><span>   longer set=2E</span><=
br><span> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+* **`tls-=
groups` errors out with unknown groups on all TLS backends**</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+     </span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+  Previously only on OpenSSL 3=2E0+, unknown gro=
ups caused OpenVPN to </span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+  error out=2E Now all TLS backend will use that behaviour=2E Additional=
ly,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  indicating an =
optional group by prefixing it with ? is now also allowed</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+  on other TLS backends and * to indi=
cate a keyshare is ignored to improve</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+  compatibility=2E</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+</span><br><span> ## Maintainer-visible changes</span><br>=
<span> </span><br><span> - The configure-time option `--enable-debug` is no=
 longer  available</span><br><span>diff --git a/doc/man-sections/tls-option=
s=2Erst b/doc/man-sections/tls-options=2Erst</span><br><span>index 3aa710c=
=2E=2E6a31667 100644</span><br><span>--- a/doc/man-sections/tls-options=2Er=
st</span><br><span>+++ b/doc/man-sections/tls-options=2Erst</span><br><span=
>@@ -387,21 +387,30 @@</span><br><span>     Set the allowed elliptic curves=
/groups for the TLS session=2E</span><br><span>     These groups are allowe=
d to be used in signatures and key exchange=2E</span><br><span> </span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    The default list of TLS li=
braries that is used when the option is unset</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    typically has at least one hybrid PQ key-exch=
ange</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    like X25519=
MLKEM768 and multiple classical groups enabled like</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    X25519, P-256, X448 and P-384=2E</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span>     mb=
edTLS currently allows all known curves per default=2E</span><br><span> </s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">-    OpenSSL 1=2E1+ restr=
icts the list per default to</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-    ::</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-      &quot;X25519:secp256r1:=
X448:secp521r1:secp384r1&quot;=2E</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    If yo=
u use certificates that use non-standard curves, you</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-    might need to add them here=2E If you d=
o not force the ecdh curve</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    If you use certificates that use non-standard curves with TLS 1=
=2E2, you</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    might =
need to add these curves here=2E If you do not force the ecdh curve</span><=
br><span>     by using ``--ecdh-curve``, the groups for ecdh will also be p=
icked</span><br><span>     from this list=2E</span><br><span> </span><br><s=
pan>     OpenVPN maps the curve name ``secp256r1`` to ``prime256v1`` to all=
ow</span><br><span>     specifying the same tls-groups option for mbedTLS a=
nd OpenSSL=2E</span><br><span> </span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    When compiled with OpenSSL 3=2E0+ as TLS backend, the synta=
x described</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    in t=
he OpenSSL SSL_set1_groups_list(3) manual page is used for this</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    option=2E</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    On other TLS libraries the syntax follows the OpenSS=
L 3=2E0+ syntax</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
and only accepts a list of : separated groups=2E The character ? to</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    indicate optional group=
s is supported as well=2E The * character to</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    indicate a keyshare is ignored and the use of =
/ and - is unsupported=2E</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+</span><br><span>     Warning: this option not only affects elliptic =
curve certificates</span><br><span>     but also the key exchange in TLS 1=
=2E3 and using this option improperly</span><br><span>     will disable TLS=
 1=2E3=2E</span><br><span>diff --git a/src/openvpn/ssl_mbedtls=2Ec b/src/op=
envpn/ssl_mbedtls=2Ec</span><br><span>index b679fb7=2E=2E7627a11 100644</sp=
an><br><span>--- a/src/openvpn/ssl_mbedtls=2Ec</span><br><span>+++ b/src/op=
envpn/ssl_mbedtls=2Ec</span><br><span>@@ -344,10 +344,35 @@</span><br><span=
>     const char *token;</span><br><span>     while ((token =3D strsep(&amp=
;tmp_groups, &quot;:&quot;)))</span><br><span>     {</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-        const mbedtls_ecp_curve_info *ci =
=3D mbedtls_ecp_curve_info_from_name(token);</span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-        if (!ci)</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+        bool optional =3D false;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        const char *group =3D token;</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        if (group[0] =3D=3D &#39;*&#39;)<=
/span><br><span>         {</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-            msg(M_WARN, &quot;Warning unknown curve/group specified: %=
s&quot;, token);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
         /* ignore keyshare indicator when first character */</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+            group++;</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+        if (group[0] =3D=3D &#39;?&#39;)</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+            optional =3D true;</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+            group++;</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+        if (group[0] =3D=3D &#39;*&#39;)</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+            /* ignore keyshare indicator also in the ca=
se of ?* */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
    group++;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
 }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+        const mbedtls_ecp_curve_info=
 *ci =3D mbedtls_ecp_curve_info_from_name(group);</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+        if (!ci &amp;&amp; optional)</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+            msg(M_WARN, &quot;Warning:=
 ignoring unknown optional curve/group: %s&quot;, token);</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+        else if (!ci &amp;&amp; !optional)</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+            msg(M_FATAL, &quot;Err=
or: unknown curve/group specified: %s&quot;, token);</span><br><span>      =
   }</span><br><span>         else</span><br><span>         {</span><br><sp=
an>diff --git a/src/openvpn/ssl_openssl=2Ec b/src/openvpn/ssl_openssl=2Ec</=
span><br><span>index 41ec9c3=2E=2E471a493 100644</span><br><span>--- a/src/=
openvpn/ssl_openssl=2Ec</span><br><span>+++ b/src/openvpn/ssl_openssl=2Ec</=
span><br><span>@@ -543,15 +543,41 @@</span><br><span>     const char *token=
;</span><br><span>     while ((token =3D strsep(&amp;tmp_groups, &quot;:&qu=
ot;)))</span><br><span>     {</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-        if (streq(token, &quot;secp256r1&quot;))</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-        {</span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-            token =3D &quot;prime256v1&quot;;</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-        }</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-        int nid =3D OBJ_sn2nid(token);</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+        const char *g=
roup =3D token;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
    bool optional =3D false;</span><br><span> </span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-        if (nid =3D=3D 0)</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+        if (group[0] =3D=3D &#39;*&#39;)</sp=
an><br><span>         {</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-            msg(M_WARN, &quot;Warning unknown curve/group specified: %s&q=
uot;, token);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
      /* ignore keyshare indicator when first character */</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+            group++;</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+        if (group[0] =3D=3D &#39;?&#39;)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+            optional =3D true;</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+            group++;</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+        if (group[0] =3D=3D &#39;*&#39;)</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+            /* ignore keyshare indicator also in the case=
 of ?* */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+          =
  group++;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        }=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+        if (streq(group, &quot;secp256=
r1&quot;))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        {=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            group =
=3D &quot;prime256v1&quot;;</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+        }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+        int nid =3D O=
BJ_sn2nid(group);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+        if (nid =3D=
=3D 0 &amp;&amp; optional)</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+        {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
         msg(M_WARN, &quot;Warning: Ignoring optional unknown curve/group: =
%s&quot;, token);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
      }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        else=
 if (nid =3D=3D 0 &amp;&amp; !optional)</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+        {</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+            msg(M_FATAL, &quot;Error: unknown curve/group specifi=
ed: %s&quot;, token);</span><br><span>         }</span><br><span>         e=
lse</span><br><span>         {</span><br><span>diff --git a/tests/unit_test=
s/openvpn/test_ssl=2Ec b/tests/unit_tests/openvpn/test_ssl=2Ec</span><br><s=
pan>index 9a28a9d=2E=2Eb081847 100644</span><br><span>--- a/tests/unit_test=
s/openvpn/test_ssl=2Ec</span><br><span>+++ b/tests/unit_tests/openvpn/test_=
ssl=2Ec</span><br><span>@@ -1145,6 +1145,29 @@</span><br><span>     gc_free=
(&amp;gc);</span><br><span> }</span><br><span> </span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+static void</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+test_set_tls_groups(void **state)</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 struct tls_root_ctx ctx;</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    tls_ctx_n=
ew(&amp;ctx);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* An invalid group s=
hould be ignored */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    tls_ctx_set_tls_groups(&amp;ctx, &quot;secp384r1:?nonvalid&quot;);</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    /* These variants should also work */=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    tls_ctx_set_tls=
_groups(&amp;ctx, &quot;*secp384r1:X25519&quot;);</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    tls_ctx_set_tls_groups(&amp;ctx, &quot;?secp521r1&quot;);</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    /* This should cause a M_FATAL error =
message */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    expec=
t_assert_failure(tls_ctx_set_tls_groups(&amp;ctx, &quot;secp384r1:nonvalid&=
quot;));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    tls_ctx_free(&amp;ctx);</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+</span><br><span> int</span><br><span> main(void)</span><br=
><span> {</span><br><span>@@ -1178,7 +1201,8 @@</span><br><span>         cm=
ocka_unit_test(test_parse_acc_parameters),</span><br><span>         cmocka_=
unit_test(test_acc_common_protocols),</span><br><span>         cmocka_unit_=
test(test_acc_send_message),</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-        cmocka_unit_test(test_list_intersection)</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+        cmocka_unit_test(test_list_inte=
rsection),</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        c=
mocka_unit_test(test_set_tls_groups)</span><br><span>     };</span><br><spa=
n> </span><br><span> #if defined(ENABLE_CRYPTO_OPENSSL)</span><br></pre><p>=
To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2501?u=
sp=3Demail">change 2501</a>=2E To unsubscribe, or for help writing mail fil=
ters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail"=
>settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMes=
sage"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/Vi=
ewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/o=
penvpn/+/2501?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"=
/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: newchange =
</div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div sty=
le=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:non=
e"> Gerrit-Change-Id: Ica34d9d921360af8ea7c20c299d68aab455e0d04 </div>
<div=
 style=3D"display:none"> Gerrit-Change-Number: 2501 </div>
<div style=3D"di=
splay:none"> Gerrit-PatchSet: 1 </div>
<div style=3D"display:none"> Gerrit-=
Owner: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D=
"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourcefo=
rge=2Enet&gt; </div>

</body></html>
--lluPbSmdr8U=--


--===============0444245488204770594==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============0444245488204770594==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============0444245488204770594==--

