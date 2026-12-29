Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C147606A31F
	for <openvpn-devel@archiver.kernel.org>; Tue, 29 Dec 2026 16:09:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=ln/4V1b+;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=QUFTaYB3;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Rh1MKIhI;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=HZHIqPh+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=AWE2rRr4PO5sGOclxEYB0c6qYmRF6sBtB1Z2nqCl4ZM=; b=ln/4V1b+WaIuf2aPFAKOrwYWMi
	ni0UBjo6v0JaV+10rO4a8vg9zu4dNbgIT4UHalJ/3a7S7GEJk6c07Vw4F/zIiaAV6Ch8HnLvcKjkY
	0/arK2RCO8cNqT9mJoJ0cgbqdXZ6pv/MA1jLah2XlAYIKdYuPiqFQfRYWrFTsp+x6LxA=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xiZkx-000000000j9-2PKX;
	Tue, 29 Dec 2026 16:08:59 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xiZkw-000000000j2-1cla
 for openvpn-devel@lists.sourceforge.net;
 Tue, 29 Dec 2026 16:08:58 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=M4d1gvBkADBjFye3MS+0PVk2Tx2yqR4diD3WMq0as0Y=; b=QUFTaYB3aI+HQxawthLnhNH6ZU
 ZP8jmmZH1S4GnCBGxaVscWYnYVeUpdnrAwMbEl8kNg4gBvnImdmhqrdpLrZWASb0vP7g4AkV2+m9g
 lqFepAO98Or87xDshOFm+zqeQeUZlk4NNcmqfKIUFgPWX9jKSvWP9TWHfBMYXfcwi/II=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=M4d1gvBkADBjFye3MS+0PVk2Tx2yqR4diD3WMq0as0Y=; b=Rh1MKIhIr9CWsDXgSFz8k437vV
 KTEzNHzFUO111y/ZafFgIV9q9gNrml+w5n9AhRna6QdqYzLun9Mwcp1GDBvUsKX/I7U7EOK0HMjZE
 cKwRJr/AEMOZ75stS6XZd4okyDjJbJ/Gecd+UiBgFHsSOinfU2p661K0BQHHunNxidjc=;
Received: from mail-wm1-f46.google.com ([209.85.128.46])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xiZku-000000007h1-1TCk for openvpn-devel@lists.sourceforge.net;
 Tue, 29 Dec 2026 16:08:58 +0000
Received: by mail-wm1-f46.google.com with SMTP id
 5b1f17b1804b1-4bdd1aca78bso41504085e9.3
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 29 Dec 2026 08:08:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798560530; x=1799165330; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=M4d1gvBkADBjFye3MS+0PVk2Tx2yqR4diD3WMq0as0Y=;
 b=HZHIqPh+x4PoOZkyAIm+tm1AuVelYMwLaYHyDYJdhgYfCPfg9LMsF0xs7/yIbkNThb
 bXKKOl86F0koHSoYTb8ak8ABI+3Q7EFmPrjEAiXhTjYMRenTVvqpnnxjkxIK5ilSoih8
 FYEslBLKAsCDvp+bZKAQASE4PxvgPULwXpCCvCvLlFNKEjU9PniaeVm/kpR7lpqyV9qm
 0q79pYmrnkXpUMIloWvTRRp+bIV5th6+H7jzO3VdeciD2zZdXv/oYJ6EJJwpR01Z6jeI
 VuVKrNShCQ2CnvdtypLW16qowjJZJe64gnqXwnZ6X5dM2H3Gt3iTSxZ8PdvKMcWYVBEj
 hZug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798560530; x=1799165330;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=M4d1gvBkADBjFye3MS+0PVk2Tx2yqR4diD3WMq0as0Y=;
 b=WSAIvUB3/PmRWJFc7xYjVexfliL53L3bARy731DHd3Ss3ALscnURbCEU9JeXXiGECu
 Uwrdy1X2qyYezN9Xtmwry9noh4XCU6uKt8pgAFYkuSxTzAxDdGjpI4wvc6v1TNq8LCH+
 dKmAFGWmVuc0/5tfADpwUo1FWnFIDkFgcMQ5Wn4lCduX9H8QrsKpu96Nly3iHi8zLtQn
 rYNU3PLNdIVjm/7WJMzk7TjSpPpWwncAJuxh+BDm+B5P4Nid73P2V2yRYcrs96uNCD9A
 dHsZPISZTCGykZ+4CP0PT+TkE3P+kzx9owTsfzDpGa2yU4QSx8xVOrAQqyxVVyh1cY9L
 UT9A==
X-Gm-Message-State: AB4q+uErptvpXqDZrk1oXCOj/V1sEDuAMnyyhQQ5z3hMta1VFgxaT+qV
 pSnMQaIpjEi1+DYjAWgph6r5C0z12FJvidd0FrLWBB6nE0V2GW9ZeeUAnsbRXbUG3v0skhW6BEK
 d54i+JJOpLkoJuFrpkjHR9W8wY0F+3CYEbBN27s4bcjq9TVYjRl+kODKSSoqsqH7NaLbUnxAr/8
 s7sTbg1w==
X-Gm-Gg: AZFdTZecWUnFSYJBMXUAiZoJ3q4NQnbi3gPUiOYYD1ma4PvbTIgQU2eS6WlXtdvQbfa
 +ztEeFsP3F/jjP17xS5S4cBiTD8AZphoPkroZBC9z5VPWZdTo1uSwsf3fz85z8EIqqYa6YyZFVQ
 coNezRtZlXi1fDikva7u4HnIc1keHUrhpdRbQ1T+n9SyYsqpJUjOh5B4vXajP+vDltWrCu6gfKs
 2ZeP1o14EKUH79F8wjVZPPU9nSftC54zuGC3OVFREVS94RvZlI6XbxW35E/wD99cCjGPDl6OpXQ
 rj4TjeiPHiZDFlyOa2uJ+ddp9DCkqigkBA4QGR1gfBK2qAGXlVutMk6a1xs8CISx8D7Klkob9zB
 lricE4f+mNJY4JVyBiGZBZTUmOapiKPe/dONNswbJEZazJDQY2NUVRalO3YFXCLHfPU6u0+EBkS
 01LVnhPLLaSWD4hbx5zDqyULWeavhAkTNtQkLVGkqb9iC9lYmWvunuqk9Gch+WufHF2wrPz64a5
 GorBw8xfvOwwiLqDnXaepmYxLUYiLUl6wViJIPJXgvH4seFqWqE+VelPiA043XExgFhOqKsU591
 n/wkEZeK2mj/KK2DzQrhteEAzT3KI9xmqw+sVy41iph9N12q4DGK7MRDeAjl9v9DwtLuRCeh6or
 7pk/b7N4rxlKvikUwXV42Y6rtsGovttnbz15k0OQkVDNXX97LWUYtG58yzArFXzg0B6K0jwGxNV
 /eZ9HUU12CQAO4PtbLv6opy/FXE9RfkKGhdaInWw==
X-Received: by 2002:a05:600c:4688:b0:4bd:b787:3d6c with SMTP id
 5b1f17b1804b1-4bdcf8c0d86mr395411535e9.12.1798560529509; 
 Tue, 29 Dec 2026 08:08:49 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb102afe0sm672266455e9.6.2026.12.29.08.08.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 08:08:49 -0800 (PST)
X-Google-Original-From: "Arne Schwabe (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 29 Dec 2026 16:08:48 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: Ica34d9d921360af8ea7c20c299d68aab455e0d04
X-Gerrit-Change-Number: 2501
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2501?usp=email>
X-Gerrit-Commit: 1111d8555ef5d4e608f105ed6a61d0f9c5e987a4
In-Reply-To: <gerrit.1798501616000.Ica34d9d921360af8ea7c20c299d68aab455e0d04@gerrit.openvpn.net>
References: <gerrit.1798501616000.Ica34d9d921360af8ea7c20c299d68aab455e0d04@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4NTAxNjE2MDAwLkljYTM0ZDlkOTIxMzYwYWY4ZWE3YzIwYzI5OWQ2OGFhYjQ1NWUwZDA0QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <16e1e85cf538e22ce9c564d165becc8570d9d6d3-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.0 (+)
X-Headers-End: 1xiZku-000000007h1-1TCk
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
Content-Type: multipart/mixed; boundary="===============6654241663030920203=="
X-Spam-Status: No, score=-8.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,MISSING_HEADERS,
	SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============6654241663030920203==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="ie/l4ZnJlsw="; charset=UTF-8

--ie/l4ZnJlsw=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Gert Doering=2E

Hello =
Gert Doering, 

I'd like you to reexamine a change=2E Please visit

    htt=
ps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2501?usp=3Demail

to look at the ne=
w patch set (#3)=2E


Change subject: Align --tls-groups behaviour of other=
 TLS backends with OpenSSL 3=2E5=2E0
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E

Align --tls-groups behaviour of other TLS backend=
s with OpenSSL 3=2E5=2E0

This now errors out on all TLS backends when an u=
nknown group
is specified=2E Also add support for ? to allow ignoring these=
 as with
OpenSSL 3=2E5=2E0=2E Also ignore * as keyshare indicate for improv=
ed
compatibility=2E

Change-Id: Ica34d9d921360af8ea7c20c299d68aab455e0d04
-=
--
M Changes=2Emd
M doc/man-sections/tls-options=2Erst
M src/openvpn/ssl_mb=
edtls=2Ec
M src/openvpn/ssl_openssl=2Ec
M tests/unit_tests/openvpn/test_ssl=
=2Ec
5 files changed, 115 insertions(+), 18 deletions(-)


  git pull ssh:/=
/gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/01/2501/3

diff --git a/=
Changes=2Emd b/Changes=2Emd
index a2f2a69=2E=2E091ea1e1 100644
--- a/Change=
s=2Emd
+++ b/Changes=2Emd
@@ -57,6 +57,14 @@
   command sources `dns_vars_f=
ile`, you can remove that, the variable is no
   longer set=2E
 
+* **`tls-=
groups` errors out with unknown groups on all TLS backends**
+     
+  Prev=
iously only on OpenSSL 3=2E0+, unknown groups caused OpenVPN to 
+  error o=
ut=2E Now all TLS backend will use that behaviour=2E Additionally,
+  indic=
ating an optional group by prefixing it with ? is now also allowed
+  on ot=
her TLS backends and * to indicate a keyshare is ignored to improve
+  comp=
atibility=2E
+
 ## Maintainer-visible changes
 
 - The configure-time optio=
n `--enable-debug` is no longer  available
diff --git a/doc/man-sections/tl=
s-options=2Erst b/doc/man-sections/tls-options=2Erst
index 3aa710c=2E=2Ecfa=
2eb4 100644
--- a/doc/man-sections/tls-options=2Erst
+++ b/doc/man-sections=
/tls-options=2Erst
@@ -387,21 +387,31 @@
     Set the allowed elliptic curv=
es/groups for the TLS session=2E
     These groups are allowed to be used i=
n signatures and key exchange=2E
 
+    The default list of TLS libraries t=
hat is used when the option is unset
+    typically has at least one hybrid=
 PQ key-exchange
+    like X25519MLKEM768 and multiple classical groups ena=
bled like
+    X25519, P-256, X448 and P-384=2E
+
     mbedTLS currently al=
lows all known curves per default=2E
 
-    OpenSSL 1=2E1+ restricts the li=
st per default to
-    ::
-
-      "X25519:secp256r1:X448:secp521r1:secp384=
r1"=2E
-
-    If you use certificates that use non-standard curves, you
-  =
  might need to add them here=2E If you do not force the ecdh curve
+    If=
 you use certificates that use non-standard curves with TLS 1=2E2, you
+   =
 might need to add these curves here=2E If you do not force the ecdh curve
=
     by using ``--ecdh-curve``, the groups for ecdh will also be picked
   =
  from this list=2E
 
     OpenVPN maps the curve name ``secp256r1`` to ``p=
rime256v1`` to allow
     specifying the same tls-groups option for mbedTLS=
 and OpenSSL=2E
 
+    When compiled with OpenSSL 3=2E0+ as TLS backend, th=
e syntax described
+    in the OpenSSL SSL_set1_groups_list(3) manual page =
is used for this
+    option=2E
+
+    On other TLS libraries the syntax fo=
llows the OpenSSL 3=2E5+ syntax
+    and only accepts a list of : separated=
 groups=2E The character ? to
+    indicate optional groups is supported as=
 well=2E The * character to
+    indicate a keyshare is ignored and the use=
 of / and - is unsupported=2E
+    OpenSSL supports the ? prefix since 3=2E=
4 and the * prefix since 3=2E5=2E
+
     Warning: this option not only affe=
cts elliptic curve certificates
     but also the key exchange in TLS 1=2E3=
 and using this option improperly
     will disable TLS 1=2E3=2E
diff --git=
 a/src/openvpn/ssl_mbedtls=2Ec b/src/openvpn/ssl_mbedtls=2Ec
index b679fb7=
=2E=2E7627a11 100644
--- a/src/openvpn/ssl_mbedtls=2Ec
+++ b/src/openvpn/ss=
l_mbedtls=2Ec
@@ -344,10 +344,35 @@
     const char *token;
     while ((to=
ken =3D strsep(&tmp_groups, ":")))
     {
-        const mbedtls_ecp_curve_=
info *ci =3D mbedtls_ecp_curve_info_from_name(token);
-        if (!ci)
+  =
      bool optional =3D false;
+        const char *group =3D token;
+
+   =
     if (group[0] =3D=3D '*')
         {
-            msg(M_WARN, "Warning =
unknown curve/group specified: %s", token);
+            /* ignore keyshare=
 indicator when first character */
+            group++;
+        }
+
+    =
    if (group[0] =3D=3D '?')
+        {
+            optional =3D true;
+  =
          group++;
+        }
+
+        if (group[0] =3D=3D '*')
+        =
{
+            /* ignore keyshare indicator also in the case of ?* */
+    =
        group++;
+        }
+
+        const mbedtls_ecp_curve_info *ci =3D=
 mbedtls_ecp_curve_info_from_name(group);
+        if (!ci && optional)
+  =
      {
+            msg(M_WARN, "Warning: ignoring unknown optional curve/=
group: %s", token);
+        }
+        else if (!ci && !optional)
+       =
 {
+            msg(M_FATAL, "Error: unknown curve/group specified: %s", to=
ken);
         }
         else
         {
diff --git a/src/openvpn/ssl_open=
ssl=2Ec b/src/openvpn/ssl_openssl=2Ec
index 41ec9c3=2E=2E471a493 100644
---=
 a/src/openvpn/ssl_openssl=2Ec
+++ b/src/openvpn/ssl_openssl=2Ec
@@ -543,15=
 +543,41 @@
     const char *token;
     while ((token =3D strsep(&tmp_grou=
ps, ":")))
     {
-        if (streq(token, "secp256r1"))
-        {
-     =
       token =3D "prime256v1";
-        }
-        int nid =3D OBJ_sn2nid(t=
oken);
+        const char *group =3D token;
+        bool optional =3D fal=
se;
 
-        if (nid =3D=3D 0)
+        if (group[0] =3D=3D '*')
        =
 {
-            msg(M_WARN, "Warning unknown curve/group specified: %s", to=
ken);
+            /* ignore keyshare indicator when first character */
+  =
          group++;
+        }
+
+        if (group[0] =3D=3D '?')
+        =
{
+            optional =3D true;
+            group++;
+        }
+
+     =
   if (group[0] =3D=3D '*')
+        {
+            /* ignore keyshare indi=
cator also in the case of ?* */
+            group++;
+        }
+
+       =
 if (streq(group, "secp256r1"))
+        {
+            group =3D "prime256=
v1";
+        }
+
+        int nid =3D OBJ_sn2nid(group);
+
+        if (ni=
d =3D=3D 0 && optional)
+        {
+            msg(M_WARN, "Warning: Ignor=
ing optional unknown curve/group: %s", token);
+        }
+        else if =
(nid =3D=3D 0 && !optional)
+        {
+            msg(M_FATAL, "Error: un=
known curve/group specified: %s", token);
         }
         else
        =
 {
diff --git a/tests/unit_tests/openvpn/test_ssl=2Ec b/tests/unit_tests/op=
envpn/test_ssl=2Ec
index 9a28a9d=2E=2E327e002 100644
--- a/tests/unit_tests=
/openvpn/test_ssl=2Ec
+++ b/tests/unit_tests/openvpn/test_ssl=2Ec
@@ -1145,=
6 +1145,33 @@
     gc_free(&gc);
 }
 
+
+static void
+test_set_tls_groups(v=
oid **state)
+{
+    struct tls_root_ctx ctx =3D { 0 };
+
+    tls_ctx_new(=
&ctx);
+
+    /* An invalid group should be ignored, OpenSSL needs 3=2E4=2E=
0+ to understand ? */
+#if !(defined(OPENSSL_VERSION) && OPENSSL_VERSION_NU=
MBER < 0x30400000L && OPENSSL_VERSION_NUMBER >=3D 0x30000000L)
+    tls_ctx=
_set_tls_groups(&ctx, "secp384r1:?nonvalid");
+    tls_ctx_set_tls_groups(&=
ctx, "?secp521r1");
+#endif
+
+    /* These variants should also work, Open=
SSL needs 3=2E5=2E0+ to understand * */
+#if !(defined(OPENSSL_VERSION) && =
OPENSSL_VERSION_NUMBER < 0x30500000L && OPENSSL_VERSION_NUMBER >=3D 0x30000=
000L)
+    tls_ctx_set_tls_groups(&ctx, "*secp384r1:X25519");
+#endif
+    =
tls_ctx_set_tls_groups(&ctx, "secp521r1");
+
+    /* This should cause a M_=
FATAL error message */
+    expect_assert_failure(tls_ctx_set_tls_groups(&c=
tx, "secp384r1:nonvalid"));
+
+    tls_ctx_free(&ctx);
+}
+
+
 int
 main(vo=
id)
 {
@@ -1178,7 +1205,8 @@
         cmocka_unit_test(test_parse_acc_param=
eters),
         cmocka_unit_test(test_acc_common_protocols),
         cmoc=
ka_unit_test(test_acc_send_message),
-        cmocka_unit_test(test_list_in=
tersection)
+        cmocka_unit_test(test_list_intersection),
+        cmo=
cka_unit_test(test_set_tls_groups)
     };
 
 #if defined(ENABLE_CRYPTO_OPE=
NSSL)

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2501?u=
sp=3Demail
To unsubscribe, or for help writing mail filters, visit https://=
gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: newpatchse=
t
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Ica34d9d9=
21360af8ea7c20c299d68aab455e0d04
Gerrit-Change-Number: 2501
Gerrit-PatchSet=
: 3
Gerrit-Owner: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer=
: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit-CC: openvpn-devel <openvpn-=
devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openv=
pn@rfc2549=2Eorg>
Gerrit-Attention: Gert Doering <gert@greenie=2Emuc=2Ede>

--ie/l4ZnJlsw=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Gert Doering=2E </p>
<p>Arne Schwabe <s=
trong>uploaded patch set #3</strong> to this change=2E</p><p><a href=3D"htt=
ps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2501?usp=3Demail">View Change</a></=
p><pre class=3D"blocks" style=3D"font-family: monospace,monospace; white-sp=
ace: pre-wrap;">Align --tls-groups behaviour of other TLS backends with Ope=
nSSL 3=2E5=2E0<br><br>This now errors out on all TLS backends when an unkno=
wn group<br>is specified=2E Also add support for ? to allow ignoring these =
as with<br>OpenSSL 3=2E5=2E0=2E Also ignore * as keyshare indicate for impr=
oved<br>compatibility=2E<br><br>Change-Id: Ica34d9d921360af8ea7c20c299d68aa=
b455e0d04<br>---<br>M Changes=2Emd<br>M doc/man-sections/tls-options=2Erst<=
br>M src/openvpn/ssl_mbedtls=2Ec<br>M src/openvpn/ssl_openssl=2Ec<br>M test=
s/unit_tests/openvpn/test_ssl=2Ec<br>5 files changed, 115 insertions(+), 18=
 deletions(-)<br><br></pre><pre class=3D"blocks" style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2E=
net:29418/openvpn refs/changes/01/2501/3</pre><pre style=3D"font-family: mo=
nospace,monospace; white-space: pre-wrap;"><span>diff --git a/Changes=2Emd =
b/Changes=2Emd</span><br><span>index a2f2a69=2E=2E091ea1e1 100644</span><br=
><span>--- a/Changes=2Emd</span><br><span>+++ b/Changes=2Emd</span><br><spa=
n>@@ -57,6 +57,14 @@</span><br><span>   command sources `dns_vars_file`, yo=
u can remove that, the variable is no</span><br><span>   longer set=2E</spa=
n><br><span> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+* **`t=
ls-groups` errors out with unknown groups on all TLS backends**</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+     </span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+  Previously only on OpenSSL 3=2E0+, unknown =
groups caused OpenVPN to </span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+  error out=2E Now all TLS backend will use that behaviour=2E Additio=
nally,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  indicating =
an optional group by prefixing it with ? is now also allowed</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+  on other TLS backends and * to i=
ndicate a keyshare is ignored to improve</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+  compatibility=2E</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+</span><br><span> ## Maintainer-visible changes</span><=
br><span> </span><br><span> - The configure-time option `--enable-debug` is=
 no longer  available</span><br><span>diff --git a/doc/man-sections/tls-opt=
ions=2Erst b/doc/man-sections/tls-options=2Erst</span><br><span>index 3aa71=
0c=2E=2Ecfa2eb4 100644</span><br><span>--- a/doc/man-sections/tls-options=
=2Erst</span><br><span>+++ b/doc/man-sections/tls-options=2Erst</span><br><=
span>@@ -387,21 +387,31 @@</span><br><span>     Set the allowed elliptic cu=
rves/groups for the TLS session=2E</span><br><span>     These groups are al=
lowed to be used in signatures and key exchange=2E</span><br><span> </span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    The default list of TL=
S libraries that is used when the option is unset</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    typically has at least one hybrid PQ key-=
exchange</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    like X2=
5519MLKEM768 and multiple classical groups enabled like</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    X25519, P-256, X448 and P-384=2E</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span>     =
mbedTLS currently allows all known curves per default=2E</span><br><span> <=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-    OpenSSL 1=2E1+ res=
tricts the list per default to</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-    ::</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-      &quot;X25519:secp256r=
1:X448:secp521r1:secp384r1&quot;=2E</span><br><span style=3D"color: hsl(0, =
100%, 40%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    If =
you use certificates that use non-standard curves, you</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-    might need to add them here=2E If you =
do not force the ecdh curve</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    If you use certificates that use non-standard curves with TLS 1=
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
L 3=2E5+ syntax</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
and only accepts a list of : separated groups=2E The character ? to</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    indicate optional group=
s is supported as well=2E The * character to</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    indicate a keyshare is ignored and the use of =
/ and - is unsupported=2E</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    OpenSSL supports the ? prefix since 3=2E4 and the * prefix since =
3=2E5=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br>=
<span>     Warning: this option not only affects elliptic curve certificate=
s</span><br><span>     but also the key exchange in TLS 1=2E3 and using thi=
s option improperly</span><br><span>     will disable TLS 1=2E3=2E</span><b=
r><span>diff --git a/src/openvpn/ssl_mbedtls=2Ec b/src/openvpn/ssl_mbedtls=
=2Ec</span><br><span>index b679fb7=2E=2E7627a11 100644</span><br><span>--- =
a/src/openvpn/ssl_mbedtls=2Ec</span><br><span>+++ b/src/openvpn/ssl_mbedtls=
=2Ec</span><br><span>@@ -344,10 +344,35 @@</span><br><span>     const char =
*token;</span><br><span>     while ((token =3D strsep(&amp;tmp_groups, &quo=
t;:&quot;)))</span><br><span>     {</span><br><span style=3D"color: hsl(0, =
100%, 40%);">-        const mbedtls_ecp_curve_info *ci =3D mbedtls_ecp_curv=
e_info_from_name(token);</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-        if (!ci)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
        bool optional =3D false;</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+        const char *group =3D token;</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+        if (group[0] =3D=3D &#39;*&#39;)</span><br><span>       =
  {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-            msg(M_=
WARN, &quot;Warning unknown curve/group specified: %s&quot;, token);</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+            /* ignore keys=
hare indicator when first character */</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+            group++;</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+        }</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        i=
f (group[0] =3D=3D &#39;?&#39;)</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+        {</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+            optional =3D true;</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+            group++;</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+        }</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        if (gro=
up[0] =3D=3D &#39;*&#39;)</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+        {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
        /* ignore keyshare indicator also in the case of ?* */</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+            group++;</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+        const mbedtls_ecp_curve_info *ci =3D mbedtls_ecp_cur=
ve_info_from_name(group);</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+        if (!ci &amp;&amp; optional)</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+        {</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+            msg(M_WARN, &quot;Warning: ignoring unknown option=
al curve/group: %s&quot;, token);</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+        }</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+        else if (!ci &amp;&amp; !optional)</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+            msg(M_FATAL, &quot;Error: unknown curve/group =
specified: %s&quot;, token);</span><br><span>         }</span><br><span>   =
      else</span><br><span>         {</span><br><span>diff --git a/src/open=
vpn/ssl_openssl=2Ec b/src/openvpn/ssl_openssl=2Ec</span><br><span>index 41e=
c9c3=2E=2E471a493 100644</span><br><span>--- a/src/openvpn/ssl_openssl=2Ec<=
/span><br><span>+++ b/src/openvpn/ssl_openssl=2Ec</span><br><span>@@ -543,1=
5 +543,41 @@</span><br><span>     const char *token;</span><br><span>     w=
hile ((token =3D strsep(&amp;tmp_groups, &quot;:&quot;)))</span><br><span> =
    {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        if (stre=
q(token, &quot;secp256r1&quot;))</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-        {</span><br><span style=3D"color: hsl(0, 100%, 40%);">- =
           token =3D &quot;prime256v1&quot;;</span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-        }</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-        int nid =3D OBJ_sn2nid(token);</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+        const char *group =3D token;</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+        bool optional =3D fa=
lse;</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-        if (nid =3D=3D 0)</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+        if (group[0] =3D=3D &#39;*&#39;)</span><br><span>         {<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-            msg(M_WARN=
, &quot;Warning unknown curve/group specified: %s&quot;, token);</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+            /* ignore keyshare=
 indicator when first character */</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+            group++;</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+        }</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        if (g=
roup[0] =3D=3D &#39;?&#39;)</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+        {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
          optional =3D true;</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+            group++;</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+        }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        if (group[0=
] =3D=3D &#39;*&#39;)</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+        {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
    /* ignore keyshare indicator also in the case of ?* */</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+            group++;</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+        if (streq(group, &quot;secp256r1&quot;))</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+            group =3D &quot;prime256v1&quot;;=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+        int nid =3D OBJ_sn2nid(group);</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+        if (nid =3D=3D 0 &amp;&amp; optional)</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+            msg(M_WARN, &quot;Wa=
rning: Ignoring optional unknown curve/group: %s&quot;, token);</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        else if (nid =3D=3D 0 &amp;&amp; =
!optional)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        {=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            msg(M_F=
ATAL, &quot;Error: unknown curve/group specified: %s&quot;, token);</span><=
br><span>         }</span><br><span>         else</span><br><span>         =
{</span><br><span>diff --git a/tests/unit_tests/openvpn/test_ssl=2Ec b/test=
s/unit_tests/openvpn/test_ssl=2Ec</span><br><span>index 9a28a9d=2E=2E327e00=
2 100644</span><br><span>--- a/tests/unit_tests/openvpn/test_ssl=2Ec</span>=
<br><span>+++ b/tests/unit_tests/openvpn/test_ssl=2Ec</span><br><span>@@ -1=
145,6 +1145,33 @@</span><br><span>     gc_free(&amp;gc);</span><br><span> }=
</span><br><span> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+static void</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+test_set_tls_groups(void **s=
tate)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    struct tls_root_ctx ctx =3D =
{ 0 };</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    tls_ctx_new(&amp;ctx);</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    /* An invalid group should be ignored, O=
penSSL needs 3=2E4=2E0+ to understand ? */</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+#if !(defined(OPENSSL_VERSION) &amp;&amp; OPENSSL_VE=
RSION_NUMBER &lt; 0x30400000L &amp;&amp; OPENSSL_VERSION_NUMBER &gt;=3D 0x3=
0000000L)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    tls_ct=
x_set_tls_groups(&amp;ctx, &quot;secp384r1:?nonvalid&quot;);</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    tls_ctx_set_tls_groups(&amp;ct=
x, &quot;?secp521r1&quot;);</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+#endif</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* These variants sh=
ould also work, OpenSSL needs 3=2E5=2E0+ to understand * */</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+#if !(defined(OPENSSL_VERSION) &amp=
;&amp; OPENSSL_VERSION_NUMBER &lt; 0x30500000L &amp;&amp; OPENSSL_VERSION_N=
UMBER &gt;=3D 0x30000000L)</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    tls_ctx_set_tls_groups(&amp;ctx, &quot;*secp384r1:X25519&quot;);=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    tls_ctx_set_tls_groups(&amp;=
ctx, &quot;secp521r1&quot;);</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* Thi=
s should cause a M_FATAL error message */</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    expect_assert_failure(tls_ctx_set_tls_groups(&amp=
;ctx, &quot;secp384r1:nonvalid&quot;));</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    tls_ctx_free(&amp;ctx);</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span> int</span>=
<br><span> main(void)</span><br><span> {</span><br><span>@@ -1178,7 +1205,8=
 @@</span><br><span>         cmocka_unit_test(test_parse_acc_parameters),</=
span><br><span>         cmocka_unit_test(test_acc_common_protocols),</span>=
<br><span>         cmocka_unit_test(test_acc_send_message),</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-        cmocka_unit_test(test_list_in=
tersection)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
cmocka_unit_test(test_list_intersection),</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+        cmocka_unit_test(test_set_tls_groups)</span><=
br><span>     };</span><br><span> </span><br><span> #if defined(ENABLE_CRYP=
TO_OPENSSL)</span><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eo=
penvpn=2Enet/c/openvpn/+/2501?usp=3Demail">change 2501</a>=2E To unsubscrib=
e, or for help writing mail filters, visit <a href=3D"https://gerrit=2Eopen=
vpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=
=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" it=
emtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2501?usp=3Demail"/><meta itemprop=
=3D"name" content=3D"View Change"/></div></div>

<div style=3D"display:none=
"> Gerrit-MessageType: newpatchset </div>
<div style=3D"display:none"> Gerr=
it-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: mast=
er </div>
<div style=3D"display:none"> Gerrit-Change-Id: Ica34d9d921360af8e=
a7c20c299d68aab455e0d04 </div>
<div style=3D"display:none"> Gerrit-Change-N=
umber: 2501 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 3 </div>
<=
div style=3D"display:none"> Gerrit-Owner: Arne Schwabe &lt;arne-openvpn@rfc=
2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Gert Do=
ering &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"> G=
errit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </d=
iv>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-op=
envpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Attentio=
n: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div>

</body></html>
--ie/l4ZnJlsw=--


--===============6654241663030920203==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============6654241663030920203==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============6654241663030920203==--

