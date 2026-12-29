Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA570606A335
	for <openvpn-devel@archiver.kernel.org>; Tue, 29 Dec 2026 12:32:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=JOOxEfxq;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=CJyqNnZI;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=nJHfpuTs;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=ZJXSNY0R
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=kbn9mtA+6ZX5B/H691I+tOlSLUHqzr5gN0cKZeTIH0E=; b=JOOxEfxqFhWbFzGhO54pkDoaDg
	HsO5YMHHsUigDrBc11+m2ACpnTZ2vE2Ma9Iz4Y7WXxwVXwO9igOALNRCBS+5yR4iAjOBuOaERW70L
	d4IdebvLHXV0Rk3RocUiRjMfo8aUm3wC8/48BkKi6rXnIW8G6n9DL3qsSXdwXuPK029o=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xiWNI-000000000p5-42C8;
	Tue, 29 Dec 2026 12:32:20 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xiWNI-000000000ow-1CZD
 for openvpn-devel@lists.sourceforge.net;
 Tue, 29 Dec 2026 12:32:20 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=JTDpN7ISgfpsxEaUkR4M0fvhwpdjHgyxZRgKfyNB4HE=; b=CJyqNnZIbZ8incWYk5B9wV2Jm6
 5O5aswnUwRGBaAYzUiuMLAV6iZ2bcdOPxDXKO6NViB0luS99K0S8ePfg6npm6PgCPMgXembXlYscS
 t8W9svUfuAkHP5hkbfRYJ194yMmFgzwOctbBiXDZYHRrL8Hg3xIs0ZgSZUDQ8pb1xnVU=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=JTDpN7ISgfpsxEaUkR4M0fvhwpdjHgyxZRgKfyNB4HE=; b=nJHfpuTs9/qJidiw5Oll0sCcYu
 2KN5pR7wQz3kSTT7ZoR73Pk8ax6BegfEniDK/3gOwqn1ihNVZkBoWUbaNWvO5003EX5olNhQkK+SA
 pRQT9gkZn25O28f5x0a2mxtYNrQvSTx5YoJh+6S9lqHo4dN3Yg0CzIeiLGahxh0vW/oo=;
Received: from mail-wr1-f51.google.com ([209.85.221.51])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xiWNF-000000001on-3DET for openvpn-devel@lists.sourceforge.net;
 Tue, 29 Dec 2026 12:32:20 +0000
Received: by mail-wr1-f51.google.com with SMTP id
 ffacd0b85a97d-4f156d4b91cso2107630f8f.3
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 29 Dec 2026 04:32:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798547531; x=1799152331; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=JTDpN7ISgfpsxEaUkR4M0fvhwpdjHgyxZRgKfyNB4HE=;
 b=ZJXSNY0RBsVO/xq/XtXeaQ+LyZ3IO6E8Ve5rLUyKlDs3NF7YShQsPLxR3gZQOo+v7Y
 DoqZaaJSbcchvI3Og6g3H6lEX8FdaBdf4DkhXifDyDUlmPISPq2P/KquhS56QTWoVm/J
 K1IyvgYKupg2c8YtX3TACJj4xXOp62b6h3ePb2pEXtkIrzmRl99l3CLQWYYYwLfgwwCj
 L1aDlJMYTXgcDmnZdYzxsxGOnt3KLUB/WxEOy/baXE1bDDqPOTOouPeSrMS0CgeKM2JO
 zJp/LOwG0XtM+Ckr3o0FhoUbOBZE49k3rNR49STu+qiN6fTFStUqBfshDkXmjWAax6Q7
 y2qA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798547531; x=1799152331;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=JTDpN7ISgfpsxEaUkR4M0fvhwpdjHgyxZRgKfyNB4HE=;
 b=NIqT/qortDDCjEi2sBQhC86Vv8+hxBSjpZDWgUgLQ6NEN39ooo9XOazAIZI3Ws82ds
 ulhLMbKS7gM2y/RPIuEGh14Pz6AW5UmP9pLfIGhmbGMBC6gTyIn3H5OtSxYPO7G4j1sG
 qWDy0K2JothiIe5LsNSdOm27Q8gUT6fYq5aoUQOZwC9uakM8AZRfgHIXjobQ/gQAKXS2
 fqlApoI/XhbF1BBV6bB0KLduZ5X3lKCYvSWGi3QxkZE9CmlJ0BY2mQ574NY5CNb4CHwx
 gSOQnfO/8fvDJVxK0JnVIS+4X+50xkVZbP+bwknyg0JkW+2luvdgngbFRvKDHi/zzA15
 LJAg==
X-Gm-Message-State: AB4q+uHPWALeGfcFDr/WZehr4l+sfvYiSE4OiIEF0/cq6OcIZOBKxcHG
 KsrhdEyUpWjblhKV+VzMbJ+l8wbbCN2iNpyDfFOSODBPgmG/8C6fP3Lp/IyvpWEZzvFIQpx2DDM
 PzfCohG/g9fUNKRrjbiZHHaELv/nMJTtbs/95g3XhrfhgZF9KTzGZbXve556XiBxS9JZZaMW5LM
 sxYGUiyw==
X-Gm-Gg: AZFdTZd+iMLrb9hncrUWOj6r54VhsjEYRM3K3joKcTEOMklP8nN6UgN4qkLPEvG3Dew
 yyVFMrYKlmg1b6Kcay50iAiMIIY99oronG1LBpx1wVb4ZKqZ/r0VPt0OeiPM3SRyj2y/ktZ3Nyw
 7nQko0V5ythXl3TQ94MUdD4DDKv20j7lJapOIetQ8YKFqpCK1ntTl9jFlINBZf9E+xsekBYO5GL
 L4/pr4Y66qtoD7ezFGSotQZXcKJOd4xbBf6ysYKpCspAYDmCTj+v1h/KPUriADDCoIUOyz9t/ul
 3j2b3puGHl12EsNMlLruxI8fO9uym6SfnTlRYpLes1vFjWB8qeEeXKi5hXl/6M0dOj0yyC6/BvV
 diq2R6Jyu/ZiT/Z7VJXLpyEVpZwJ16W3pgwQzwVTg+0zJZ208o9Hr2AWTBh0M3CkaXNBTm1axiL
 USQslH+HWkXgqELWqqLN/IuoUF8hECJl5tBYT9UyOfZpfk2IYWT6cvx0MWy9IqAhEjymS62z5mr
 wQRbqhXeSHz3NJuvxC21dGw44LjDrEok3eKH95axnU4ZPBsUZCmtfFzYDLaNs4czl0pDYBU8utL
 qJTWI1lUhR3rUgAeWhH9cvo7bIpOuZIbLh1wCvfsqKVI+tubZ0fpO9yYuhNke8zAJXze9lFNMeY
 25mG9c0Dk6VQ6RqTQUOlp9aFVllFhqPIApsufaN8Jcgag/l3F0344AJERUF0yY4NL+ryIU5F5Bn
 Td5qN6+B2435gcY47iDObxX4cgNyb34AwfA4cD4GcyEPAa1ApUOh4T+AMx9l8=
X-Received: by 2002:a05:6000:2003:b0:4ef:e992:1baf with SMTP id
 ffacd0b85a97d-4f00dc002dbmr38066437f8f.30.1798547530719; 
 Tue, 29 Dec 2026 04:32:10 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4effa7a9f11sm44704936f8f.15.2026.12.29.04.32.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 04:32:10 -0800 (PST)
X-Google-Original-From: "Arne Schwabe (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 29 Dec 2026 12:32:09 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: Ica34d9d921360af8ea7c20c299d68aab455e0d04
X-Gerrit-Change-Number: 2501
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2501?usp=email>
X-Gerrit-Commit: f1d2caf9210f39fe3f64052cbf2fb0c57f01c46a
In-Reply-To: <gerrit.1798501616000.Ica34d9d921360af8ea7c20c299d68aab455e0d04@gerrit.openvpn.net>
References: <gerrit.1798501616000.Ica34d9d921360af8ea7c20c299d68aab455e0d04@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4NTAxNjE2MDAwLkljYTM0ZDlkOTIxMzYwYWY4ZWE3YzIwYzI5OWQ2OGFhYjQ1NWUwZDA0QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <e0b008b8619e602fc9958d4259a61e4464a1ba7e-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.0 (+)
X-Headers-End: 1xiWNF-000000001on-3DET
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
Reply-To: arne-openvpn@rfc2549.org, openvpn-devel@lists.sourceforge.net,
 gert@greenie.muc.de
Cc: "Arne Schwabe \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============6769683216312933601=="
X-Spam-Status: No, score=-8.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,MISSING_HEADERS,
	SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============6769683216312933601==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="iU8bbZwu2hg="; charset=UTF-8

--iU8bbZwu2hg=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Gert Doering=2E

Hello =
Gert Doering, 

I'd like you to reexamine a change=2E Please visit

    htt=
ps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2501?usp=3Demail

to look at the ne=
w patch set (#2)=2E

The following approvals got outdated and were removed:=

Code-Review-1 by Gert Doering


Change subject: Align --tls-groups behavio=
ur of other TLS backends with OpenSSL 3=2E5=2E0
=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

Align --tls-groups behaviour of other TL=
S backends with OpenSSL 3=2E5=2E0

This now errors out on all TLS backends =
when an unknown group
is specified=2E Also add support for ? to allow ignor=
ing these as with
OpenSSL 3=2E5=2E0=2E Also ignore * as keyshare indicate f=
or improved
compatibility=2E

Change-Id: Ica34d9d921360af8ea7c20c299d68aab4=
55e0d04
---
M Changes=2Emd
M doc/man-sections/tls-options=2Erst
M src/openv=
pn/ssl_mbedtls=2Ec
M src/openvpn/ssl_openssl=2Ec
M tests/unit_tests/openvpn=
/test_ssl=2Ec
5 files changed, 110 insertions(+), 18 deletions(-)


  git p=
ull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/01/2501/2

diff=
 --git a/Changes=2Emd b/Changes=2Emd
index a2f2a69=2E=2E091ea1e1 100644
---=
 a/Changes=2Emd
+++ b/Changes=2Emd
@@ -57,6 +57,14 @@
   command sources `d=
ns_vars_file`, you can remove that, the variable is no
   longer set=2E
 
+=
* **`tls-groups` errors out with unknown groups on all TLS backends**
+    =
 
+  Previously only on OpenSSL 3=2E0+, unknown groups caused OpenVPN to 
+=
  error out=2E Now all TLS backend will use that behaviour=2E Additionally,=

+  indicating an optional group by prefixing it with ? is now also allowed=

+  on other TLS backends and * to indicate a keyshare is ignored to improv=
e
+  compatibility=2E
+
 ## Maintainer-visible changes
 
 - The configure-t=
ime option `--enable-debug` is no longer  available
diff --git a/doc/man-se=
ctions/tls-options=2Erst b/doc/man-sections/tls-options=2Erst
index 3aa710c=
=2E=2E6a31667 100644
--- a/doc/man-sections/tls-options=2Erst
+++ b/doc/man=
-sections/tls-options=2Erst
@@ -387,21 +387,30 @@
     Set the allowed elli=
ptic curves/groups for the TLS session=2E
     These groups are allowed to =
be used in signatures and key exchange=2E
 
+    The default list of TLS li=
braries that is used when the option is unset
+    typically has at least o=
ne hybrid PQ key-exchange
+    like X25519MLKEM768 and multiple classical g=
roups enabled like
+    X25519, P-256, X448 and P-384=2E
+
     mbedTLS cur=
rently allows all known curves per default=2E
 
-    OpenSSL 1=2E1+ restric=
ts the list per default to
-    ::
-
-      "X25519:secp256r1:X448:secp521r=
1:secp384r1"=2E
-
-    If you use certificates that use non-standard curves=
, you
-    might need to add them here=2E If you do not force the ecdh curv=
e
+    If you use certificates that use non-standard curves with TLS 1=2E2,=
 you
+    might need to add these curves here=2E If you do not force the ec=
dh curve
     by using ``--ecdh-curve``, the groups for ecdh will also be p=
icked
     from this list=2E
 
     OpenVPN maps the curve name ``secp256r1=
`` to ``prime256v1`` to allow
     specifying the same tls-groups option fo=
r mbedTLS and OpenSSL=2E
 
+    When compiled with OpenSSL 3=2E0+ as TLS ba=
ckend, the syntax described
+    in the OpenSSL SSL_set1_groups_list(3) man=
ual page is used for this
+    option=2E
+
+    On other TLS libraries the =
syntax follows the OpenSSL 3=2E0+ syntax
+    and only accepts a list of : =
separated groups=2E The character ? to
+    indicate optional groups is sup=
ported as well=2E The * character to
+    indicate a keyshare is ignored an=
d the use of / and - is unsupported=2E
+
     Warning: this option not only=
 affects elliptic curve certificates
     but also the key exchange in TLS =
1=2E3 and using this option improperly
     will disable TLS 1=2E3=2E
diff =
--git a/src/openvpn/ssl_mbedtls=2Ec b/src/openvpn/ssl_mbedtls=2Ec
index b67=
9fb7=2E=2E7627a11 100644
--- a/src/openvpn/ssl_mbedtls=2Ec
+++ b/src/openvp=
n/ssl_mbedtls=2Ec
@@ -344,10 +344,35 @@
     const char *token;
     while =
((token =3D strsep(&tmp_groups, ":")))
     {
-        const mbedtls_ecp_cu=
rve_info *ci =3D mbedtls_ecp_curve_info_from_name(token);
-        if (!ci)=

+        bool optional =3D false;
+        const char *group =3D token;
+
=
+        if (group[0] =3D=3D '*')
         {
-            msg(M_WARN, "Warn=
ing unknown curve/group specified: %s", token);
+            /* ignore keys=
hare indicator when first character */
+            group++;
+        }
+
+=
        if (group[0] =3D=3D '?')
+        {
+            optional =3D true;=

+            group++;
+        }
+
+        if (group[0] =3D=3D '*')
+    =
    {
+            /* ignore keyshare indicator also in the case of ?* */
+=
            group++;
+        }
+
+        const mbedtls_ecp_curve_info *ci=
 =3D mbedtls_ecp_curve_info_from_name(group);
+        if (!ci && optional)=

+        {
+            msg(M_WARN, "Warning: ignoring unknown optional cu=
rve/group: %s", token);
+        }
+        else if (!ci && !optional)
+   =
     {
+            msg(M_FATAL, "Error: unknown curve/group specified: %s"=
, token);
         }
         else
         {
diff --git a/src/openvpn/ssl_=
openssl=2Ec b/src/openvpn/ssl_openssl=2Ec
index 41ec9c3=2E=2E471a493 100644=

--- a/src/openvpn/ssl_openssl=2Ec
+++ b/src/openvpn/ssl_openssl=2Ec
@@ -54=
3,15 +543,41 @@
     const char *token;
     while ((token =3D strsep(&tmp_=
groups, ":")))
     {
-        if (streq(token, "secp256r1"))
-        {
- =
           token =3D "prime256v1";
-        }
-        int nid =3D OBJ_sn2n=
id(token);
+        const char *group =3D token;
+        bool optional =3D=
 false;
 
-        if (nid =3D=3D 0)
+        if (group[0] =3D=3D '*')
    =
     {
-            msg(M_WARN, "Warning unknown curve/group specified: %s"=
, token);
+            /* ignore keyshare indicator when first character */=

+            group++;
+        }
+
+        if (group[0] =3D=3D '?')
+    =
    {
+            optional =3D true;
+            group++;
+        }
+
+ =
       if (group[0] =3D=3D '*')
+        {
+            /* ignore keyshare =
indicator also in the case of ?* */
+            group++;
+        }
+
+   =
     if (streq(group, "secp256r1"))
+        {
+            group =3D "prim=
e256v1";
+        }
+
+        int nid =3D OBJ_sn2nid(group);
+
+        if=
 (nid =3D=3D 0 && optional)
+        {
+            msg(M_WARN, "Warning: I=
gnoring optional unknown curve/group: %s", token);
+        }
+        else=
 if (nid =3D=3D 0 && !optional)
+        {
+            msg(M_FATAL, "Error=
: unknown curve/group specified: %s", token);
         }
         else
    =
     {
diff --git a/tests/unit_tests/openvpn/test_ssl=2Ec b/tests/unit_test=
s/openvpn/test_ssl=2Ec
index 9a28a9d=2E=2Edb61331 100644
--- a/tests/unit_t=
ests/openvpn/test_ssl=2Ec
+++ b/tests/unit_tests/openvpn/test_ssl=2Ec
@@ -1=
145,6 +1145,29 @@
     gc_free(&gc);
 }
 
+
+static void
+test_set_tls_grou=
ps(void **state)
+{
+    struct tls_root_ctx ctx =3D { 0 };
+
+    tls_ctx_=
new(&ctx);
+
+    /* An invalid group should be ignored */
+    tls_ctx_set=
_tls_groups(&ctx, "secp384r1:?nonvalid");
+
+    /* These variants should a=
lso work */
+    tls_ctx_set_tls_groups(&ctx, "*secp384r1:X25519");
+
+    =
tls_ctx_set_tls_groups(&ctx, "?secp521r1");
+
+    /* This should cause a M=
_FATAL error message */
+    expect_assert_failure(tls_ctx_set_tls_groups(&=
ctx, "secp384r1:nonvalid"));
+
+    tls_ctx_free(&ctx);
+}
+
+
 int
 main(v=
oid)
 {
@@ -1178,7 +1201,8 @@
         cmocka_unit_test(test_parse_acc_para=
meters),
         cmocka_unit_test(test_acc_common_protocols),
         cmo=
cka_unit_test(test_acc_send_message),
-        cmocka_unit_test(test_list_i=
ntersection)
+        cmocka_unit_test(test_list_intersection),
+        cm=
ocka_unit_test(test_set_tls_groups)
     };
 
 #if defined(ENABLE_CRYPTO_OP=
ENSSL)

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2501?=
usp=3Demail
To unsubscribe, or for help writing mail filters, visit https:/=
/gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: newpatchs=
et
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Ica34d9d=
921360af8ea7c20c299d68aab455e0d04
Gerrit-Change-Number: 2501
Gerrit-PatchSe=
t: 2
Gerrit-Owner: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewe=
r: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit-CC: openvpn-devel <openvpn=
-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-open=
vpn@rfc2549=2Eorg>
Gerrit-Attention: Gert Doering <gert@greenie=2Emuc=2Ede>=


--iU8bbZwu2hg=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Gert Doering=2E </p>
<p>Arne Schwabe <s=
trong>uploaded patch set #2</strong> to this change=2E</p><p><a href=3D"htt=
ps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2501?usp=3Demail">View Change</a></=
p><p>The following approvals got outdated and were removed:
Code-Review-1 b=
y Gert Doering</p><pre class=3D"blocks" style=3D"font-family: monospace,mon=
ospace; white-space: pre-wrap;">Align --tls-groups behaviour of other TLS b=
ackends with OpenSSL 3=2E5=2E0<br><br>This now errors out on all TLS backen=
ds when an unknown group<br>is specified=2E Also add support for ? to allow=
 ignoring these as with<br>OpenSSL 3=2E5=2E0=2E Also ignore * as keyshare i=
ndicate for improved<br>compatibility=2E<br><br>Change-Id: Ica34d9d921360af=
8ea7c20c299d68aab455e0d04<br>---<br>M Changes=2Emd<br>M doc/man-sections/tl=
s-options=2Erst<br>M src/openvpn/ssl_mbedtls=2Ec<br>M src/openvpn/ssl_opens=
sl=2Ec<br>M tests/unit_tests/openvpn/test_ssl=2Ec<br>5 files changed, 110 i=
nsertions(+), 18 deletions(-)<br><br></pre><pre class=3D"blocks" style=3D"f=
ont-family: monospace,monospace; white-space: pre-wrap;">git pull ssh://ger=
rit=2Eopenvpn=2Enet:29418/openvpn refs/changes/01/2501/2</pre><pre style=3D=
"font-family: monospace,monospace; white-space: pre-wrap;"><span>diff --git=
 a/Changes=2Emd b/Changes=2Emd</span><br><span>index a2f2a69=2E=2E091ea1e1 =
100644</span><br><span>--- a/Changes=2Emd</span><br><span>+++ b/Changes=2Em=
d</span><br><span>@@ -57,6 +57,14 @@</span><br><span>   command sources `dn=
s_vars_file`, you can remove that, the variable is no</span><br><span>   lo=
nger set=2E</span><br><span> </span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+* **`tls-groups` errors out with unknown groups on all TLS backen=
ds**</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     </span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+  Previously only on OpenSSL =
3=2E0+, unknown groups caused OpenVPN to </span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+  error out=2E Now all TLS backend will use that beha=
viour=2E Additionally,</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+  indicating an optional group by prefixing it with ? is now also allowe=
d</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  on other TLS bac=
kends and * to indicate a keyshare is ignored to improve</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+  compatibility=2E</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+</span><br><span> ## Maintainer-visible=
 changes</span><br><span> </span><br><span> - The configure-time option `--=
enable-debug` is no longer  available</span><br><span>diff --git a/doc/man-=
sections/tls-options=2Erst b/doc/man-sections/tls-options=2Erst</span><br><=
span>index 3aa710c=2E=2E6a31667 100644</span><br><span>--- a/doc/man-sectio=
ns/tls-options=2Erst</span><br><span>+++ b/doc/man-sections/tls-options=2Er=
st</span><br><span>@@ -387,21 +387,30 @@</span><br><span>     Set the allow=
ed elliptic curves/groups for the TLS session=2E</span><br><span>     These=
 groups are allowed to be used in signatures and key exchange=2E</span><br>=
<span> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+    The defa=
ult list of TLS libraries that is used when the option is unset</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    typically has at least one =
hybrid PQ key-exchange</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    like X25519MLKEM768 and multiple classical groups enabled like</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    X25519, P-256, X448 a=
nd P-384=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><=
br><span>     mbedTLS currently allows all known curves per default=2E</spa=
n><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-    Open=
SSL 1=2E1+ restricts the list per default to</span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-    ::</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%);">-      &quot;X=
25519:secp256r1:X448:secp521r1:secp384r1&quot;=2E</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-    If you use certificates that use non-standard curves, you</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-    might need to add them h=
ere=2E If you do not force the ecdh curve</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    If you use certificates that use non-standard cur=
ves with TLS 1=2E2, you</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    might need to add these curves here=2E If you do not force the ecdh=
 curve</span><br><span>     by using ``--ecdh-curve``, the groups for ecdh =
will also be picked</span><br><span>     from this list=2E</span><br><span>=
 </span><br><span>     OpenVPN maps the curve name ``secp256r1`` to ``prime=
256v1`` to allow</span><br><span>     specifying the same tls-groups option=
 for mbedTLS and OpenSSL=2E</span><br><span> </span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    When compiled with OpenSSL 3=2E0+ as TLS back=
end, the syntax described</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    in the OpenSSL SSL_set1_groups_list(3) manual page is used for th=
is</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    option=2E</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    On other TLS libraries the syntax fol=
lows the OpenSSL 3=2E0+ syntax</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    and only accepts a list of : separated groups=2E The charact=
er ? to</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    indicate=
 optional groups is supported as well=2E The * character to</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    indicate a keyshare is ignored =
and the use of / and - is unsupported=2E</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+</span><br><span>     Warning: this option not only af=
fects elliptic curve certificates</span><br><span>     but also the key exc=
hange in TLS 1=2E3 and using this option improperly</span><br><span>     wi=
ll disable TLS 1=2E3=2E</span><br><span>diff --git a/src/openvpn/ssl_mbedtl=
s=2Ec b/src/openvpn/ssl_mbedtls=2Ec</span><br><span>index b679fb7=2E=2E7627=
a11 100644</span><br><span>--- a/src/openvpn/ssl_mbedtls=2Ec</span><br><spa=
n>+++ b/src/openvpn/ssl_mbedtls=2Ec</span><br><span>@@ -344,10 +344,35 @@</=
span><br><span>     const char *token;</span><br><span>     while ((token =
=3D strsep(&amp;tmp_groups, &quot;:&quot;)))</span><br><span>     {</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-        const mbedtls_ecp_cur=
ve_info *ci =3D mbedtls_ecp_curve_info_from_name(token);</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-        if (!ci)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        bool optional =3D false;</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+        const char *group =
=3D token;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+        if (group[0] =3D=3D =
&#39;*&#39;)</span><br><span>         {</span><br><span style=3D"color: hsl=
(0, 100%, 40%);">-            msg(M_WARN, &quot;Warning unknown curve/group=
 specified: %s&quot;, token);</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+            /* ignore keyshare indicator when first character */<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+            group++;=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+        if (group[0] =3D=3D &#39;?&#39;)</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+            optional =3D true;</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+            group++;</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+        if (group[0] =3D=3D &#39;*&#39;)</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+            /* ignore keyshare indicator =
also in the case of ?* */</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+            group++;</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+        }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+        const mbedtls_=
ecp_curve_info *ci =3D mbedtls_ecp_curve_info_from_name(group);</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+        if (!ci &amp;&amp; opti=
onal)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        {</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+            msg(M_WARN, =
&quot;Warning: ignoring unknown optional curve/group: %s&quot;, token);</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+        else if (!ci &amp;&amp; !=
optional)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        {<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+            msg(M_FA=
TAL, &quot;Error: unknown curve/group specified: %s&quot;, token);</span><b=
r><span>         }</span><br><span>         else</span><br><span>         {=
</span><br><span>diff --git a/src/openvpn/ssl_openssl=2Ec b/src/openvpn/ssl=
_openssl=2Ec</span><br><span>index 41ec9c3=2E=2E471a493 100644</span><br><s=
pan>--- a/src/openvpn/ssl_openssl=2Ec</span><br><span>+++ b/src/openvpn/ssl=
_openssl=2Ec</span><br><span>@@ -543,15 +543,41 @@</span><br><span>     con=
st char *token;</span><br><span>     while ((token =3D strsep(&amp;tmp_grou=
ps, &quot;:&quot;)))</span><br><span>     {</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-        if (streq(token, &quot;secp256r1&quot;))</spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">-        {</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-            token =3D &quot;prime256v1=
&quot;;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        }</spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">-        int nid =3D OBJ_sn=
2nid(token);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
 const char *group =3D token;</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+        bool optional =3D false;</span><br><span> </span><br><spa=
n style=3D"color: hsl(0, 100%, 40%);">-        if (nid =3D=3D 0)</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+        if (group[0] =3D=3D &#=
39;*&#39;)</span><br><span>         {</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-            msg(M_WARN, &quot;Warning unknown curve/group s=
pecified: %s&quot;, token);</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+            /* ignore keyshare indicator when first character */</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+            group++;</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+        if (group[0] =3D=3D &#39;?&#39;)</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+            optional =3D true;</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+            group++;</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+        if (group[0] =3D=3D &#39;*&#39;)</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+            /* ignore keyshare indicator also=
 in the case of ?* */</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+            group++;</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+        }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+        if (streq(group, &=
quot;secp256r1&quot;))</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+        {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
     group =3D &quot;prime256v1&quot;;</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+        }</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        in=
t nid =3D OBJ_sn2nid(group);</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        if=
 (nid =3D=3D 0 &amp;&amp; optional)</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+        {</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+            msg(M_WARN, &quot;Warning: Ignoring optional unknown curv=
e/group: %s&quot;, token);</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+        }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
     else if (nid =3D=3D 0 &amp;&amp; !optional)</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+            msg(M_FATAL, &quot;Error: unknown curve/grou=
p specified: %s&quot;, token);</span><br><span>         }</span><br><span> =
        else</span><br><span>         {</span><br><span>diff --git a/tests/=
unit_tests/openvpn/test_ssl=2Ec b/tests/unit_tests/openvpn/test_ssl=2Ec</sp=
an><br><span>index 9a28a9d=2E=2Edb61331 100644</span><br><span>--- a/tests/=
unit_tests/openvpn/test_ssl=2Ec</span><br><span>+++ b/tests/unit_tests/open=
vpn/test_ssl=2Ec</span><br><span>@@ -1145,6 +1145,29 @@</span><br><span>   =
  gc_free(&amp;gc);</span><br><span> }</span><br><span> </span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+static void</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+test_set_tls_groups(void **state)</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    struct tls_root_ctx ctx =3D { 0 };</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    tls_ctx_new(&amp;ctx);</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /*=
 An invalid group should be ignored */</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    tls_ctx_set_tls_groups(&amp;ctx, &quot;secp384r1:?no=
nvalid&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* These variants sh=
ould also work */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  tls_ctx_set_tls_groups(&amp;ctx, &quot;*secp384r1:X25519&quot;);</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    tls_ctx_set_tls_groups(&amp;ctx, &quot;?sec=
p521r1&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* This should cause=
 a M_FATAL error message */</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    expect_assert_failure(tls_ctx_set_tls_groups(&amp;ctx, &quot;se=
cp384r1:nonvalid&quot;));</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    tls_ctx_f=
ree(&amp;ctx);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span> int</span><br><span> ma=
in(void)</span><br><span> {</span><br><span>@@ -1178,7 +1201,8 @@</span><br=
><span>         cmocka_unit_test(test_parse_acc_parameters),</span><br><spa=
n>         cmocka_unit_test(test_acc_common_protocols),</span><br><span>   =
      cmocka_unit_test(test_acc_send_message),</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-        cmocka_unit_test(test_list_intersection)</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+        cmocka_unit_t=
est(test_list_intersection),</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+        cmocka_unit_test(test_set_tls_groups)</span><br><span>    =
 };</span><br><span> </span><br><span> #if defined(ENABLE_CRYPTO_OPENSSL)</=
span><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2501?usp=3Demail">change 2501</a>=2E To unsubscribe, or for hel=
p writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/set=
tings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://sch=
ema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http=
://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2501?usp=3Demail"/><meta itemprop=3D"name" con=
tent=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-Mes=
sageType: newpatchset </div>
<div style=3D"display:none"> Gerrit-Project: o=
penvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<di=
v style=3D"display:none"> Gerrit-Change-Id: Ica34d9d921360af8ea7c20c299d68a=
ab455e0d04 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2501 <=
/div>
<div style=3D"display:none"> Gerrit-PatchSet: 2 </div>
<div style=3D"=
display:none"> Gerrit-Owner: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt=
; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Gert Doering &lt;ger=
t@greenie=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"> Gerrit-CC: ope=
nvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div styl=
e=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=
=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Gert Doeri=
ng &lt;gert@greenie=2Emuc=2Ede&gt; </div>

</body></html>
--iU8bbZwu2hg=--


--===============6769683216312933601==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============6769683216312933601==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============6769683216312933601==--

