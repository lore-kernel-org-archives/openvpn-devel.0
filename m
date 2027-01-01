Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 855BD606A31F
	for <openvpn-devel@archiver.kernel.org>; Fri,  1 Jan 2027 22:11:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=LNoUCYrU;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=d0jOGvY4;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Tl4ubpKH;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=P8ly/0TB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=DZmjUTisCFMX+GkEsNFfgJxVc3THsWa9DmmdMmDdZZk=; b=LNoUCYrUmmkp1eOsyy6jJie1xJ
	we9JBdaImRWH1DOtmUOTMppKHdkEdbmqf7Eog+6Yw3OGJxTEBxvpwYI+UgkV458yrJaXmRa3Bhvbq
	fPjAifQQqWMhB5C8VWxswtmIDKBhKhJ1iKJxdcG8RO75XsyJY7NZ5eXM1bwKk+TrtH/Q=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xjkqI-000000006qT-43hM;
	Fri, 01 Jan 2027 22:11:22 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xjkqI-000000006qN-0IAW
 for openvpn-devel@lists.sourceforge.net;
 Fri, 01 Jan 2027 22:11:22 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=7gzdgFK5gSZ2bjtrpuwfQ5DpU0lorWUvYH/zZDNhOTE=; b=d0jOGvY4PHICSbOxFkLzePOcar
 dPYMI9LyDVrfMCFDv3zeE5m0ZPQMJ6EGPDqKzpf4Fe1HLXAAyItKbF3GwXtyEdIz0VJvv6UquKCZm
 D04cLjbcv3AE/pHabDZCvZvflGfnrRYXvjKlsjM+5vHYCF/ZDFp+O24B2fgVhR6m06QQ=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=7gzdgFK5gSZ2bjtrpuwfQ5DpU0lorWUvYH/zZDNhOTE=; b=Tl4ubpKHzyrwRUTxA65PpN2aLL
 J7XBLPy+f0/5BsjlebPbPA/cp7zmAlamnubHUwFAdGdz7IfM07zrsz4bZ4T+sRz4X8HY0pDgPb2q8
 EP2AE7M8M4U6Htt67nZWKb1llHzf9IAodDe89b3qZ45GubPq53HTumVnHLbulKp2ilaI=;
Received: from mail-wm1-f52.google.com ([209.85.128.52])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xjkqF-000000007PI-2u6Y for openvpn-devel@lists.sourceforge.net;
 Fri, 01 Jan 2027 22:11:21 +0000
Received: by mail-wm1-f52.google.com with SMTP id
 5b1f17b1804b1-4bf4c2d96e1so10560365e9.3
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 01 Jan 2027 14:11:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798841473; x=1799446273; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=7gzdgFK5gSZ2bjtrpuwfQ5DpU0lorWUvYH/zZDNhOTE=;
 b=P8ly/0TBqf6kR5G0GjMOXl/y4b2/KBDb8+u3Pu00j+v9BpDpD2pMS19OsBycC5Sdij
 5Ip/qpHF1qj/awwAiXf+GuNDYTxazkkqb3n5n2EsYtcQGHXrq9kk1cMeZu9bxVtYOcnM
 iYwAwcIEElSMKP+8vctvDdYk+8eQgsbzXMaS1FZIFhPeOjErkv4GabILrk//DgitJHGI
 nFpVqORGABJT+Dro02qO3dJGR6aseEBXx0xgTQWC8Qi2BM7OvWn3LHNgE7IVt9EwO1jG
 jd1jq4wNgPxxSreMxlbBteIz1AO+BI/lXzkVGj6Kudp4oG3+Aif+CPyFXc8TfLhMH5Q7
 o8cA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798841473; x=1799446273;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=7gzdgFK5gSZ2bjtrpuwfQ5DpU0lorWUvYH/zZDNhOTE=;
 b=wBi/k4e6jBeJKSymNyNbij8qE1m6h7S2Oqf07oq3AWginwLa3NikHUEFBcTM09gUOI
 9oQEsvH0vwOMUW+670UkKT4VwakxIRRp5voMAWK8bCL+Fpwd0fkS/9ntJ2KL08WGAhAl
 X0TUOoY5R7L1iyn8Vuep8lkvOEO8PVhkP5sSQiSv8/uFSskwBFzi485zMwHPz9Eqb4nb
 3bNmBxyk7xBsgFbugPj2vplbrap4OSOXnL4nnxHTYMyw38aCZzzWliCeKDx5LrO9ppZQ
 pojhd3ben5SMXm/AG1cVGrLmVBK13hVlaAp83uAA/+AEtubO8Qs9qPwRvae7qgDWsa2j
 fgfg==
X-Gm-Message-State: AB4q+uGo6dzw0c4QI5QuexMqrImSN5P8xkFhRZNwP3zZwZLi0y40fkkX
 gtnULkGmJ77OFp/vMj+wfbXOsP/UkX0P+Omw+Pw+I/liFU3RQu1kx7b+YGDZoDKYOl5tny7QUZL
 BXke31ti/5LQHN4VtWO+C9skfRD8HHBDXQGecwZcez3Pvbqbpg7UqfSLkxl1gRgPFxH2+
X-Gm-Gg: AZFdTZdyb+GLXr45Ep8uj9dFz24TNe2NmfdpcidDQew2ZrgOgkufpdeeCtKR2dUV4HT
 QhTdqVifkCq7HryCcUKGQcXGX6hRT6+oXQqEaOAE/fjcBkxnC+GAjdStEc8JjM8BWShcWL+T2va
 amj8urFtOkJ6zVjfM7mDEE8vJUaG6gjDFZkQm8DPhxfVcVPIfOSeKHn75Ko9a6PkWk6JnjJDnk7
 gu3yzpd7HQ0ggpNAwG7/GaSmKpN5jLehKfgV1f4nC6fTpIiIKHZPfi6V88BwBdd1CwW/HuOfmyp
 vRE+/K201o7qqxhriJynT6H3TnfJaAjvlXqydM8N0ZnUbvgKpKNsvD6UtfyZSyDWacV3c2oDwLe
 enkZeimOn3xMWkAuXvXH6KAd+tY41lKEqWtz7LmONH9iUBzTfLjdNuSX3eBI/CZGDFoFeer4jVP
 dO6quVUNnevjNHMXlfuJylZn5VBbmV9T9LX1PLYhMVaLm9Pl61AhusCTjwJ7mx3nqRUPm1cC0Yp
 pkGnFe5BRozvHrlg7iuZ8g0z7OFQPom3p/kbdZoIagMUeKYsEC/3RMAJQl7vUrfUqgsdcdhBGqz
 2ZIMRz/CnJgR5HvqlM+VVuthrOugdLK2OlH7yBbP7U1hHiaTVYWkFaqF/v6Y0hMmxMbHj3ME9U8
 Qcu2BE/hmu3s/OrIbtyfF+MEnXk1X7Pk6jU9XxMQ7c8Q6oya8h56oeW1JeBEW+k/KnHJ8d152Vr
 emKxjnsSo3e3I2XPRMsXvt9/UzlCtzHJ+6+Ud4
X-Received: by 2002:a05:600c:3110:b0:4bf:3cb3:c8e9 with SMTP id
 5b1f17b1804b1-4bf3cc1a675mr203808875e9.11.1798841472895; 
 Fri, 01 Jan 2027 14:11:12 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f1413a3713sm60541137f8f.11.2027.01.01.14.11.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 01 Jan 2027 14:11:12 -0800 (PST)
X-Google-Original-From: "Arne Schwabe (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 1 Jan 2027 22:11:11 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 4
X-Gerrit-Change-Id: Ica34d9d921360af8ea7c20c299d68aab455e0d04
X-Gerrit-Change-Number: 2501
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2501?usp=email>
X-Gerrit-Commit: be84924b2bc1f9225e30b990e3b2a57086d49693
In-Reply-To: <gerrit.1798501616000.Ica34d9d921360af8ea7c20c299d68aab455e0d04@gerrit.openvpn.net>
References: <gerrit.1798501616000.Ica34d9d921360af8ea7c20c299d68aab455e0d04@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4NTAxNjE2MDAwLkljYTM0ZDlkOTIxMzYwYWY4ZWE3YzIwYzI5OWQ2OGFhYjQ1NWUwZDA0QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <cebfbd861c1f66ded758ae265e09e248dd5abc3f-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xjkqF-000000007PI-2u6Y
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
Reply-To: arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net, gert@greenie.muc.de
Cc: "Arne Schwabe \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============4047602337126367637=="
X-Spam-Status: No, score=-13.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,
	SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============4047602337126367637==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="F02/ePNoKBE="; charset=UTF-8

--F02/ePNoKBE=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Gert Doering, R=C4=83zv=
an Cojocaru=2E

Hello Gert Doering, R=C4=83zvan Cojocaru, 

I'd like you to=
 reexamine a change=2E Please visit

    https://gerrit=2Eopenvpn=2Enet/c/o=
penvpn/+/2501?usp=3Demail

to look at the new patch set (#4)=2E

The follow=
ing approvals got outdated and were removed:
Code-Review-1 by R=C4=83zvan C=
ojocaru


Change subject: Align --tls-groups behaviour of other TLS backend=
s with OpenSSL 3=2E5=2E0
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E

Align --tls-groups behaviour of other TLS backends with OpenS=
SL 3=2E5=2E0

This now errors out on all TLS backends when an unknown group=

is specified=2E Also add support for ? to allow ignoring these as with
Ope=
nSSL 3=2E5=2E0=2E Also ignore * as keyshare indicator for improved
compatib=
ility=2E

Change-Id: Ica34d9d921360af8ea7c20c299d68aab455e0d04
Signed-off-b=
y: Arne Schwabe <arne@rfc2549=2Eorg>
---
M Changes=2Emd
M doc/man-sections/=
tls-options=2Erst
M src/openvpn/ssl_mbedtls=2Ec
M src/openvpn/ssl_openssl=
=2Ec
M tests/unit_tests/openvpn/test_ssl=2Ec
5 files changed, 134 insertion=
s(+), 18 deletions(-)


  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openv=
pn refs/changes/01/2501/4

diff --git a/Changes=2Emd b/Changes=2Emd
index 6=
27a7a4=2E=2Eba261c5 100644
--- a/Changes=2Emd
+++ b/Changes=2Emd
@@ -64,6 +=
64,15 @@
   `--tls-crypt-v2 keyfile allow-noncookie` or `--compat-mode 2=2E=
5=2E0` if you still
   need to support such clients=2E
 
+* **`tls-groups` =
errors out with unknown groups on all TLS backends**
+
+  Previously only w=
hen OpenSSL 3=2E0+ was used as TLS backend, unknown groups
+  specified in =
`--tls-groups` caused OpenVPN to error out=2E 
+  Now all TLS backends will=
 use that behaviour=2E Additionally,
+  indicating an optional group by pre=
fixing it with ? is now also allowed
+  on other TLS backends and * to indi=
cate a keyshare is ignored to improve
+  compatibility=2E
+
 ## Maintainer-=
visible changes
 
 - The configure-time option `--enable-debug` is no longe=
r  available
diff --git a/doc/man-sections/tls-options=2Erst b/doc/man-sect=
ions/tls-options=2Erst
index d2eef26=2E=2E318e231 100644
--- a/doc/man-sect=
ions/tls-options=2Erst
+++ b/doc/man-sections/tls-options=2Erst
@@ -387,21 =
+387,31 @@
     Set the allowed elliptic curves/groups for the TLS session=
=2E
     These groups are allowed to be used in signatures and key exchange=
=2E
 
+    The default list of TLS libraries that is used when the option i=
s unset
+    typically has at least one hybrid PQ key-exchange
+    like X2=
5519MLKEM768 and multiple classical groups enabled like
+    X25519, P-256,=
 X448 and P-384=2E
+
     mbedTLS currently allows all known curves per def=
ault=2E
 
-    OpenSSL 1=2E1+ restricts the list per default to
-    ::
-
-=
      "X25519:secp256r1:X448:secp521r1:secp384r1"=2E
-
-    If you use cert=
ificates that use non-standard curves, you
-    might need to add them here=
=2E If you do not force the ecdh curve
+    If you use certificates that us=
e non-standard curves with TLS 1=2E2, you
+    might need to add these curv=
es here=2E If you do not force the ecdh curve
     by using ``--ecdh-curve`=
`, the groups for ecdh will also be picked
     from this list=2E
 
     Op=
enVPN maps the curve name ``secp256r1`` to ``prime256v1`` to allow
     spe=
cifying the same tls-groups option for mbedTLS and OpenSSL=2E
 
+    When c=
ompiled with OpenSSL 3=2E0+ as TLS backend, the syntax described
+    in th=
e OpenSSL SSL_set1_groups_list(3) manual page is used for this
+    option=
=2E
+
+    On other TLS libraries the syntax follows the OpenSSL 3=2E5+ syn=
tax
+    and only accepts a list of : separated groups=2E The character ? t=
o
+    indicate optional groups is supported as well=2E The * character to
=
+    indicate a keyshare is ignored and the use of / and - is unsupported=
=2E
+    OpenSSL supports the ? prefix since 3=2E3 and the * prefix since 3=
=2E5=2E
+
     Warning: this option not only affects elliptic curve certifi=
cates
     but also the key exchange in TLS 1=2E3 and using this option imp=
roperly
     will disable TLS 1=2E3=2E
diff --git a/src/openvpn/ssl_mbedtls=
=2Ec b/src/openvpn/ssl_mbedtls=2Ec
index b679fb7=2E=2E7627a11 100644
--- a/=
src/openvpn/ssl_mbedtls=2Ec
+++ b/src/openvpn/ssl_mbedtls=2Ec
@@ -344,10 +3=
44,35 @@
     const char *token;
     while ((token =3D strsep(&tmp_groups,=
 ":")))
     {
-        const mbedtls_ecp_curve_info *ci =3D mbedtls_ecp_cu=
rve_info_from_name(token);
-        if (!ci)
+        bool optional =3D fal=
se;
+        const char *group =3D token;
+
+        if (group[0] =3D=3D '*=
')
         {
-            msg(M_WARN, "Warning unknown curve/group specifi=
ed: %s", token);
+            /* ignore keyshare indicator when first chara=
cter */
+            group++;
+        }
+
+        if (group[0] =3D=3D '?'=
)
+        {
+            optional =3D true;
+            group++;
+       =
 }
+
+        if (group[0] =3D=3D '*')
+        {
+            /* ignore ke=
yshare indicator also in the case of ?* */
+            group++;
+        }=

+
+        const mbedtls_ecp_curve_info *ci =3D mbedtls_ecp_curve_info_fro=
m_name(group);
+        if (!ci && optional)
+        {
+            msg(M_=
WARN, "Warning: ignoring unknown optional curve/group: %s", token);
+      =
  }
+        else if (!ci && !optional)
+        {
+            msg(M_FATAL=
, "Error: unknown curve/group specified: %s", token);
         }
         e=
lse
         {
diff --git a/src/openvpn/ssl_openssl=2Ec b/src/openvpn/ssl_o=
penssl=2Ec
index 41ec9c3=2E=2E471a493 100644
--- a/src/openvpn/ssl_openssl=
=2Ec
+++ b/src/openvpn/ssl_openssl=2Ec
@@ -543,15 +543,41 @@
     const cha=
r *token;
     while ((token =3D strsep(&tmp_groups, ":")))
     {
-       =
 if (streq(token, "secp256r1"))
-        {
-            token =3D "prime256=
v1";
-        }
-        int nid =3D OBJ_sn2nid(token);
+        const char=
 *group =3D token;
+        bool optional =3D false;
 
-        if (nid =3D=
=3D 0)
+        if (group[0] =3D=3D '*')
         {
-            msg(M_WARN=
, "Warning unknown curve/group specified: %s", token);
+            /* igno=
re keyshare indicator when first character */
+            group++;
+      =
  }
+
+        if (group[0] =3D=3D '?')
+        {
+            optional =
=3D true;
+            group++;
+        }
+
+        if (group[0] =3D=3D '=
*')
+        {
+            /* ignore keyshare indicator also in the case o=
f ?* */
+            group++;
+        }
+
+        if (streq(group, "secp2=
56r1"))
+        {
+            group =3D "prime256v1";
+        }
+
+     =
   int nid =3D OBJ_sn2nid(group);
+
+        if (nid =3D=3D 0 && optional)
=
+        {
+            msg(M_WARN, "Warning: Ignoring optional unknown cur=
ve/group: %s", token);
+        }
+        else if (nid =3D=3D 0 && !option=
al)
+        {
+            msg(M_FATAL, "Error: unknown curve/group specif=
ied: %s", token);
         }
         else
         {
diff --git a/tests/un=
it_tests/openvpn/test_ssl=2Ec b/tests/unit_tests/openvpn/test_ssl=2Ec
index=
 9a28a9d=2E=2Ec3a2f33 100644
--- a/tests/unit_tests/openvpn/test_ssl=2Ec
++=
+ b/tests/unit_tests/openvpn/test_ssl=2Ec
@@ -1145,6 +1145,51 @@
     gc_fr=
ee(&gc);
 }
 
+
+static void
+cleanup_tls_ctx(struct tls_root_ctx *ctx)
+{
=
+#ifdef ENABLE_CRYPTO_MBEDTLS
+    /* in the real program M_FATAL causes th=
e program to exit, so we manually
+     * clean it up in the unit test to a=
void memory leaks */
+    free(ctx->groups);
+    ctx->groups =3D NULL;
+#e=
ndif
+}
+
+static void
+test_set_tls_groups(void **state)
+{
+    struct tl=
s_root_ctx ctx =3D { 0 };
+
+    tls_ctx_new(&ctx);
+
+    /* An invalid gr=
oup should be ignored, OpenSSL needs 3=2E3=2E0+ to understand ? */
+#if !(d=
efined(OPENSSL_VERSION) && OPENSSL_VERSION_NUMBER < 0x30300000L && OPENSSL_=
VERSION_NUMBER >=3D 0x30000000L) && !defined(ENABLE_CRYPTO_WOLFSSL)
+    tl=
s_ctx_set_tls_groups(&ctx, "secp384r1:?nonvalid");
+    cleanup_tls_ctx(&ct=
x);
+
+    tls_ctx_set_tls_groups(&ctx, "?secp521r1");
+    cleanup_tls_ctx=
(&ctx);
+#endif
+
+    /* These variants should also work, OpenSSL needs 3=
=2E5=2E0+ to understand * */
+#if !(defined(OPENSSL_VERSION) && OPENSSL_VER=
SION_NUMBER < 0x30500000L && OPENSSL_VERSION_NUMBER >=3D 0x30000000L) && !d=
efined(ENABLE_CRYPTO_WOLFSSL)
+    tls_ctx_set_tls_groups(&ctx, "*secp384r1=
:X25519");
+    cleanup_tls_ctx(&ctx);
+
+#endif
+    tls_ctx_set_tls_group=
s(&ctx, "secp521r1");
+    cleanup_tls_ctx(&ctx);
+
+    /* This should cau=
se a M_FATAL error message */
+    expect_assert_failure(tls_ctx_set_tls_gr=
oups(&ctx, "secp384r1:nonvalid"));
+    cleanup_tls_ctx(&ctx);
+
+    tls_c=
tx_free(&ctx);
+}
+
+
 int
 main(void)
 {
@@ -1178,7 +1223,8 @@
         cm=
ocka_unit_test(test_parse_acc_parameters),
         cmocka_unit_test(test_a=
cc_common_protocols),
         cmocka_unit_test(test_acc_send_message),
-  =
      cmocka_unit_test(test_list_intersection)
+        cmocka_unit_test(te=
st_list_intersection),
+        cmocka_unit_test(test_set_tls_groups)
     =
};
 
 #if defined(ENABLE_CRYPTO_OPENSSL)

-- 
To view, visit https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2501?usp=3Demail
To unsubscribe, or for help w=
riting mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Dem=
ail

Gerrit-MessageType: newpatchset
Gerrit-Project: openvpn
Gerrit-Branch:=
 master
Gerrit-Change-Id: Ica34d9d921360af8ea7c20c299d68aab455e0d04
Gerrit-=
Change-Number: 2501
Gerrit-PatchSet: 4
Gerrit-Owner: Arne Schwabe <arne-ope=
nvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Gert Doering <gert@greenie=2Emuc=2Ede>=

Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-CC: o=
penvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: R=
=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Attention: Arne Schwabe =
<arne-openvpn@rfc2549=2Eorg>
Gerrit-Attention: Gert Doering <gert@greenie=
=2Emuc=2Ede>

--F02/ePNoKBE=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Gert Doering, R=C4=83zvan Cojocaru=2E <=
/p>
<p>Arne Schwabe <strong>uploaded patch set #4</strong> to this change=
=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2501?usp=3D=
email">View Change</a></p><p>The following approvals got outdated and were =
removed:
Code-Review-1 by R=C4=83zvan Cojocaru</p><pre class=3D"blocks" sty=
le=3D"font-family: monospace,monospace; white-space: pre-wrap;">Align --tls=
-groups behaviour of other TLS backends with OpenSSL 3=2E5=2E0<br><br>This =
now errors out on all TLS backends when an unknown group<br>is specified=2E=
 Also add support for ? to allow ignoring these as with<br>OpenSSL 3=2E5=2E=
0=2E Also ignore * as keyshare indicator for improved<br>compatibility=2E<b=
r><br>Change-Id: Ica34d9d921360af8ea7c20c299d68aab455e0d04<br>Signed-off-by=
: Arne Schwabe &lt;arne@rfc2549=2Eorg&gt;<br>---<br>M Changes=2Emd<br>M doc=
/man-sections/tls-options=2Erst<br>M src/openvpn/ssl_mbedtls=2Ec<br>M src/o=
penvpn/ssl_openssl=2Ec<br>M tests/unit_tests/openvpn/test_ssl=2Ec<br>5 file=
s changed, 134 insertions(+), 18 deletions(-)<br><br></pre><pre class=3D"bl=
ocks" style=3D"font-family: monospace,monospace; white-space: pre-wrap;">gi=
t pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/01/2501/4</p=
re><pre style=3D"font-family: monospace,monospace; white-space: pre-wrap;">=
<span>diff --git a/Changes=2Emd b/Changes=2Emd</span><br><span>index 627a7a=
4=2E=2Eba261c5 100644</span><br><span>--- a/Changes=2Emd</span><br><span>++=
+ b/Changes=2Emd</span><br><span>@@ -64,6 +64,15 @@</span><br><span>   `--t=
ls-crypt-v2 keyfile allow-noncookie` or `--compat-mode 2=2E5=2E0` if you st=
ill</span><br><span>   need to support such clients=2E</span><br><span> </s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+* **`tls-groups` error=
s out with unknown groups on all TLS backends**</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+  Previously only when OpenSSL 3=2E0+ was used as TLS backend, unk=
nown groups</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  specif=
ied in `--tls-groups` caused OpenVPN to error out=2E </span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+  Now all TLS backends will use that beha=
viour=2E Additionally,</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+  indicating an optional group by prefixing it with ? is now also allowe=
d</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  on other TLS bac=
kends and * to indicate a keyshare is ignored to improve</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+  compatibility=2E</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+</span><br><span> ## Maintainer-visible=
 changes</span><br><span> </span><br><span> - The configure-time option `--=
enable-debug` is no longer  available</span><br><span>diff --git a/doc/man-=
sections/tls-options=2Erst b/doc/man-sections/tls-options=2Erst</span><br><=
span>index d2eef26=2E=2E318e231 100644</span><br><span>--- a/doc/man-sectio=
ns/tls-options=2Erst</span><br><span>+++ b/doc/man-sections/tls-options=2Er=
st</span><br><span>@@ -387,21 +387,31 @@</span><br><span>     Set the allow=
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
lows the OpenSSL 3=2E5+ syntax</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    and only accepts a list of : separated groups=2E The charact=
er ? to</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    indicate=
 optional groups is supported as well=2E The * character to</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    indicate a keyshare is ignored =
and the use of / and - is unsupported=2E</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    OpenSSL supports the ? prefix since 3=2E3 and the =
* prefix since 3=2E5=2E</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+</span><br><span>     Warning: this option not only affects elliptic cu=
rve certificates</span><br><span>     but also the key exchange in TLS 1=2E=
3 and using this option improperly</span><br><span>     will disable TLS 1=
=2E3=2E</span><br><span>diff --git a/src/openvpn/ssl_mbedtls=2Ec b/src/open=
vpn/ssl_mbedtls=2Ec</span><br><span>index b679fb7=2E=2E7627a11 100644</span=
><br><span>--- a/src/openvpn/ssl_mbedtls=2Ec</span><br><span>+++ b/src/open=
vpn/ssl_mbedtls=2Ec</span><br><span>@@ -344,10 +344,35 @@</span><br><span> =
    const char *token;</span><br><span>     while ((token =3D strsep(&amp;t=
mp_groups, &quot;:&quot;)))</span><br><span>     {</span><br><span style=3D=
"color: hsl(0, 100%, 40%);">-        const mbedtls_ecp_curve_info *ci =3D m=
bedtls_ecp_curve_info_from_name(token);</span><br><span style=3D"color: hsl=
(0, 100%, 40%);">-        if (!ci)</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+        bool optional =3D false;</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+        const char *group =3D token;</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+        if (group[0] =3D=3D &#39;*&#39;)</span><b=
r><span>         {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   =
         msg(M_WARN, &quot;Warning unknown curve/group specified: %s&quot;,=
 token);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+           =
 /* ignore keyshare indicator when first character */</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+            group++;</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+        if (group[0] =3D=3D &#39;?&#39;)</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+            optional =3D true;</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+            group++;</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
        if (group[0] =3D=3D &#39;*&#39;)</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+        {</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+            /* ignore keyshare indicator also in the case of ?* =
*/</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            group=
++;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+        const mbedtls_ecp_curve_info *ci =3D =
mbedtls_ecp_curve_info_from_name(group);</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+        if (!ci &amp;&amp; optional)</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+            msg(M_WARN, &quot;Warning: ignoring=
 unknown optional curve/group: %s&quot;, token);</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+        else if (!ci &amp;&amp; !optional)</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+            msg(M_FATAL, &quot;Error: unk=
nown curve/group specified: %s&quot;, token);</span><br><span>         }</s=
pan><br><span>         else</span><br><span>         {</span><br><span>diff=
 --git a/src/openvpn/ssl_openssl=2Ec b/src/openvpn/ssl_openssl=2Ec</span><b=
r><span>index 41ec9c3=2E=2E471a493 100644</span><br><span>--- a/src/openvpn=
/ssl_openssl=2Ec</span><br><span>+++ b/src/openvpn/ssl_openssl=2Ec</span><b=
r><span>@@ -543,15 +543,41 @@</span><br><span>     const char *token;</span=
><br><span>     while ((token =3D strsep(&amp;tmp_groups, &quot;:&quot;)))<=
/span><br><span>     {</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-        if (streq(token, &quot;secp256r1&quot;))</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-        {</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-            token =3D &quot;prime256v1&quot;;</span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-        }</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-        int nid =3D OBJ_sn2nid(token);</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+        const char *group =
=3D token;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        b=
ool optional =3D false;</span><br><span> </span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-        if (nid =3D=3D 0)</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+        if (group[0] =3D=3D &#39;*&#39;)</span><b=
r><span>         {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   =
         msg(M_WARN, &quot;Warning unknown curve/group specified: %s&quot;,=
 token);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+           =
 /* ignore keyshare indicator when first character */</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+            group++;</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+        if (group[0] =3D=3D &#39;?&#39;)</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+            optional =3D true;</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+            group++;</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
        if (group[0] =3D=3D &#39;*&#39;)</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+        {</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+            /* ignore keyshare indicator also in the case of ?* =
*/</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            group=
++;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+        if (streq(group, &quot;secp256r1&quot=
;))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        {</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+            group =3D &quo=
t;prime256v1&quot;;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
        }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+        int nid =3D OBJ_sn2ni=
d(group);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+        if (nid =3D=3D 0 &amp=
;&amp; optional)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
     {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            m=
sg(M_WARN, &quot;Warning: Ignoring optional unknown curve/group: %s&quot;, =
token);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+        else if (nid =
=3D=3D 0 &amp;&amp; !optional)</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+        {</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+            msg(M_FATAL, &quot;Error: unknown curve/group specified: %s&qu=
ot;, token);</span><br><span>         }</span><br><span>         else</span=
><br><span>         {</span><br><span>diff --git a/tests/unit_tests/openvpn=
/test_ssl=2Ec b/tests/unit_tests/openvpn/test_ssl=2Ec</span><br><span>index=
 9a28a9d=2E=2Ec3a2f33 100644</span><br><span>--- a/tests/unit_tests/openvpn=
/test_ssl=2Ec</span><br><span>+++ b/tests/unit_tests/openvpn/test_ssl=2Ec</=
span><br><span>@@ -1145,6 +1145,51 @@</span><br><span>     gc_free(&amp;gc)=
;</span><br><span> }</span><br><span> </span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
static void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+cleanup_=
tls_ctx(struct tls_root_ctx *ctx)</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#ifd=
ef ENABLE_CRYPTO_MBEDTLS</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    /* in the real program M_FATAL causes the program to exit, so we m=
anually</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     * clean=
 it up in the unit test to avoid memory leaks */</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    free(ctx-&gt;groups);</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    ctx-&gt;groups =3D NULL;</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static=
 void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+test_set_tls_g=
roups(void **state)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct tls_roo=
t_ctx ctx =3D { 0 };</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    tls_ctx_new(&a=
mp;ctx);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    /* An invalid group should=
 be ignored, OpenSSL needs 3=2E3=2E0+ to understand ? */</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+#if !(defined(OPENSSL_VERSION) &amp;&a=
mp; OPENSSL_VERSION_NUMBER &lt; 0x30300000L &amp;&amp; OPENSSL_VERSION_NUMB=
ER &gt;=3D 0x30000000L) &amp;&amp; !defined(ENABLE_CRYPTO_WOLFSSL)</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    tls_ctx_set_tls_groups(&=
amp;ctx, &quot;secp384r1:?nonvalid&quot;);</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    cleanup_tls_ctx(&amp;ctx);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    tls_ctx_set_tls_groups(&amp;ctx, &quot;?secp521r1&quot;)=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    cleanup_tls_ct=
x(&amp;ctx);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#endif<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    /* These variants should also work,=
 OpenSSL needs 3=2E5=2E0+ to understand * */</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+#if !(defined(OPENSSL_VERSION) &amp;&amp; OPENSSL_=
VERSION_NUMBER &lt; 0x30500000L &amp;&amp; OPENSSL_VERSION_NUMBER &gt;=3D 0=
x30000000L) &amp;&amp; !defined(ENABLE_CRYPTO_WOLFSSL)</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    tls_ctx_set_tls_groups(&amp;ctx, &qu=
ot;*secp384r1:X25519&quot;);</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    cleanup_tls_ctx(&amp;ctx);</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+#endif</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    tls_ctx_=
set_tls_groups(&amp;ctx, &quot;secp521r1&quot;);</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    cleanup_tls_ctx(&amp;ctx);</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    /* This should cause a M_FATAL error message */</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    expect_assert_fail=
ure(tls_ctx_set_tls_groups(&amp;ctx, &quot;secp384r1:nonvalid&quot;));</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    cleanup_tls_ctx(&amp=
;ctx);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    tls_ctx_free(&amp;ctx);</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+</span><br><span> int</span><br><span> main(void)</span><br>=
<span> {</span><br><span>@@ -1178,7 +1223,8 @@</span><br><span>         cmo=
cka_unit_test(test_parse_acc_parameters),</span><br><span>         cmocka_u=
nit_test(test_acc_common_protocols),</span><br><span>         cmocka_unit_t=
est(test_acc_send_message),</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-        cmocka_unit_test(test_list_intersection)</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+        cmocka_unit_test(test_list_inter=
section),</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        cm=
ocka_unit_test(test_set_tls_groups)</span><br><span>     };</span><br><span=
> </span><br><span> #if defined(ENABLE_CRYPTO_OPENSSL)</span><br></pre><p>T=
o view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2501?us=
p=3Demail">change 2501</a>=2E To unsubscribe, or for help writing mail filt=
ers, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">=
settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMess=
age"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/Vie=
wAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/op=
envpn/+/2501?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/=
></div></div>

<div style=3D"display:none"> Gerrit-MessageType: newpatchset=
 </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div st=
yle=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:no=
ne"> Gerrit-Change-Id: Ica34d9d921360af8ea7c20c299d68aab455e0d04 </div>
<di=
v style=3D"display:none"> Gerrit-Change-Number: 2501 </div>
<div style=3D"d=
isplay:none"> Gerrit-PatchSet: 4 </div>
<div style=3D"display:none"> Gerrit=
-Owner: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=
=3D"display:none"> Gerrit-Reviewer: Gert Doering &lt;gert@greenie=2Emuc=2Ed=
e&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan Cojo=
caru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerr=
it-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>=

<div style=3D"display:none"> Gerrit-Attention: R=C4=83zvan Cojocaru &lt;ra=
zvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Attentio=
n: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"dis=
play:none"> Gerrit-Attention: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; =
</div>

</body></html>
--F02/ePNoKBE=--


--===============4047602337126367637==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============4047602337126367637==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============4047602337126367637==--

