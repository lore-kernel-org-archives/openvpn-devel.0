Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4937B606A322
	for <openvpn-devel@archiver.kernel.org>; Thu,  3 Dec 2026 23:35:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Xhf8FcS8;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=HITUWK4v;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=m6gpBMf6;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=Py3s21FT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=w/qjlh4vZf81WB5WxbvqUM58kxTYBp/mgn+M2uehgBc=; b=Xhf8FcS8YnabG4pIu1kKDmCgnI
	MPyvvYonOCgEDojhT7w7wJCVv7a/QyO/pMtyBG38Oi1Gzm2iZSxaK/0TOLaIwCTcEH+kPzq2lZzbG
	f6j8xGx3vdesi4JHVvKkQXJ8mCwpL2W9ZMtYfyI6RO+iKD3K2j46E14K7xdEnI43OFeY=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xZGKX-000000002RY-0EhZ;
	Thu, 03 Dec 2026 23:35:13 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xZGKN-000000002Qt-1SmV
 for openvpn-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 23:35:03 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=lGwx2LlHT4B1zXddyTYxx5RICnuO9AlC5zZRx7VrK/M=; b=HITUWK4vnwLxOo40H4WRqbf2Zq
 IJCd7P936ZveXvoj/XNLUxitoRlOWpk/xbrTONltjN+AYgSpsSK0dz4AUsJUopFe9qllTwAp33pRm
 PXN3x1YOIj2AeGF6lmZrj+nMhdzSHK259Ov8FUf8s/PdSuL86MmZqgf+p6OtyTNUaCa8=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=lGwx2LlHT4B1zXddyTYxx5RICnuO9AlC5zZRx7VrK/M=; b=m6gpBMf6mNFBt+eM3JwJ6ARpzA
 eB+KNh11zgubApWh1mjrBE4ruMGGcXUKv+Dtj3tGPbHzayiSnvEZQW+sfgQGDwQGuYEK57TETNC9X
 BFm4H7JeKebWMALO5f0pQZesBrynu+dapOkugmxc05v8HLORu5acnaThm6rWaC+NDZNI=;
Received: from mail-wm1-f44.google.com ([209.85.128.44])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xZGKK-000000007xz-16yB for openvpn-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 23:35:03 +0000
Received: by mail-wm1-f44.google.com with SMTP id
 5b1f17b1804b1-4bb64ef5a14so2538045e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Thu, 03 Dec 2026 15:35:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796340894; x=1796945694; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=lGwx2LlHT4B1zXddyTYxx5RICnuO9AlC5zZRx7VrK/M=;
 b=Py3s21FTWEtQu0tPVnr0OZlDvUwVRb+ptCnJ+QUo5qWN/L9SXvHsY9Y5w+3HIXjZvZ
 BZfRQ2iu3B+TQwtFQoAuuleM4pNackMuOWZoMM7cap9zfkuK3DatOn6vNxjJwfuuQxgf
 REHaJ1pGRlrUGizH5cQRXJFa8AXpFnGBlLASTpWtsR6Rq2eu/jqBOF7KuFdzjrd9sCyO
 ErrNMJI8NX8o7xphZqz/FgGHOzcio8HSz+nzwK443tPT4shrNPyLguWvtpwi8d9K83nb
 VgtbgUFulU5phuJ0My9Hhel5lXbbU7ZldDl1HA/y8awDcCrPiC40LAGruObvWW/+wlbZ
 dHEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796340894; x=1796945694;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=lGwx2LlHT4B1zXddyTYxx5RICnuO9AlC5zZRx7VrK/M=;
 b=QGfdavYByr/3B3REyeVGfwM7ZlncylZeIZi4QWOzHDcQfdSBil+PasbT35YkZa7ckZ
 eUnaY07YuLtGY/AZ9Ax+paMGNtmALoj/0djy0m8jY1PcZGo5qVmtFuJcaZ4qcjO+TH8v
 qSPgfrWPnsQHyPG6+lTnLkyM4C7boUSe7aXbrW2u1aaItBN73YOUyOupUqFXiIDw8E3D
 qqJtg/7PaaiPGGv6mHjdhUWIGUEkd0Y9Pe1MIjWTXTOUOQLJG9KaLCwpAxCZTmg1pKau
 3Ccy1HUtiPR7CqPuU8snJQVtCwHKTEklnqFuGsMl6O4qBC9GUFAuHPDfZfIR3YEVVsgQ
 nShQ==
X-Gm-Message-State: APuU4Z9Tvv5QGeqpmqnNyzVCaZVmCQ8G+hKVxBWHDneUE56WDOCt8Ne4
 95IEecDsg+2hMwf3uy9vGFFCECBwUalbRkRtTS5fbWYC2lDxStSX46ESEZsx8hoEO7U1HVfx3dR
 0VmQM6Cngi1PKp9L+UumClZbUshteNXDpeulpWl1FQKib3IfLjCdZ8Kcr9m+QTzC7ZdKCV7Uw2r
 E9yyqhww==
X-Gm-Gg: AZFdTZcI1RAtCM5JTH77WujM6fgpr6g5QGUpNJvruzYCxgZ6SZgys+9uBi/N+2Y5r4a
 shgmRHdQOVmkrRJhR3qv9Mwq3Py0iI9AdPl2l5T+hqgTD+2b8B2VsIOPfyyH2RjHnOlHnuQMh+R
 wiL8iKncEjghXpi+f44PpSYL6CHaGlIoKu3VvDzL009tT9pPzdWMqoxjmjvDByUUA2G16hMRC6H
 WX3KfKSqLTBVOb3QtRT+w2x7cs2yf0mN8zr8Tg9t5pYwjwZID3UaFLhO/rRrCie+XqmkbhmG4zh
 8smN0r5e7hauckf11dtos2vEC1hP+Y/CyQN/FCKeoRyl+bAaisyfBsd45MrZ4tqL2HHE06Vjq+6
 KHxkZEYuygLYDXzmn+0VLIszB9TWiwmK8EWuOunm5nJjDtQ6IZadLA3/ry2Cc87Nky+tyeC+/a6
 1S/IT11sZsjfB/b7SpTkm3ulY/p/VHC/rJR56k/M/UotANq2NPgtyrltP7QFP8XGfBjBMUCtX6L
 chaCi4py0ll3sED31ccVt4TeCuZCTUk8kzqnRQSnUp+6Ta0PqSAGWezQIx4afYLdXP1DJ5MKFiY
 l9vyQn+Bge4N6p0OFAYpSrTB5V9OEa0FfsH5gwfOEhegCBwvG0KMBNVe3ItzypSOK5bljOch2O6
 +CUiifkOa4Vhe4hHfQbM8KFl/zqbho6XPkqtM4El0UvWgLT2R/Q+La/KxTeldVC4KowPNPIczB7
 IJyn7PxdC4axUotT8=
X-Received: by 2002:a05:600c:4584:b0:4a1:6992:f861 with SMTP id
 5b1f17b1804b1-4bbeb6eed30mr3954425e9.1.1796340893517; 
 Thu, 03 Dec 2026 15:34:53 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbea2ac245sm10170055e9.13.2026.12.03.15.34.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 15:34:53 -0800 (PST)
X-Google-Original-From: "Nexory (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Thu, 3 Dec 2026 23:34:52 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: Ie0f44579359d735c9a903185024f1cfb1e976dcf
X-Gerrit-Change-Number: 2408
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2408?usp=email>
X-Gerrit-Commit: 3330752a340b2f1a005169cb59cfc01c310fe9e2
References: <gerrit.1796340891000.Ie0f44579359d735c9a903185024f1cfb1e976dcf@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MzQwODkxMDAwLkllMGY0NDU3OTM1OWQ3MzVjOWE5MDMxODUwMjRmMWNmYjFlOTc2ZGNmQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <5976ac0cdb141f83346a897f1b568124dadbc9f9-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xZGKK-000000007xz-16yB
Subject: [Openvpn-devel] [S] Change in openvpn[master]: ssl_ncp: match
 IV_CIPHERS and IV_COMP_STUBv2 only at the start of a line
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
Content-Type: multipart/mixed; boundary="===============6541041378153952574=="
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============6541041378153952574==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="VMUsEdIADAw="; charset=UTF-8

--VMUsEdIADAw=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2408?usp=3Demail

to review the following change=2E
=


Change subject: ssl_ncp: match IV_CIPHERS and IV_COMP_STUBv2 only at the =
start of a line
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E

ssl_ncp: match IV_CIPHERS and IV_COMP_STUBv2 only at the start of a li=
ne

Commit 06ced3fd made the peer info helpers look for a variable only at
=
the start of a line, so that UV_IV_NCP is no longer taken for IV_NCP=2E
Thr=
ee checks still run strstr() over the whole peer info:
tls_peer_supports_nc=
p() and ncp_get_best_cipher() for "IV_CIPHERS=3D"
and multi_client_connect_=
compress_migrate() for "IV_COMP_STUBv2=3D1"=2E
They also match UV_IV_CIPHER=
S=3D=2E=2E=2E and the value of any other variable
that contains the string=
=2E

In ncp_get_best_cipher() the check disagrees with tls_peer_ncp_list()
=
a few lines above it=2E For a client that sends UV_IV_CIPHERS without
IV_CI=
PHERS or IV_NCP=3D2 the cipher list is empty, but the OCC cipher is
ignored=
 as well, so the function returns NULL even if that cipher is
in --data-cip=
hers=2E

Add peer_info_has_var() for the two IV_CIPHERS checks and read
IV_=
COMP_STUBv2 with peer_info_extract_uint()=2E

Change-Id: Ie0f44579359d735c9=
a903185024f1cfb1e976dcf
Signed-off-by: Nexory <St4yl3r30@hotmail=2Ede>
---
=
M src/openvpn/multi=2Ec
M src/openvpn/ssl_ncp=2Ec
M src/openvpn/ssl_util=2E=
c
M src/openvpn/ssl_util=2Eh
M tests/unit_tests/openvpn/test_ncp=2Ec
5 file=
s changed, 37 insertions(+), 3 deletions(-)



  git pull ssh://gerrit=2Eop=
envpn=2Enet:29418/openvpn refs/changes/08/2408/1

diff --git a/src/openvpn/=
multi=2Ec b/src/openvpn/multi=2Ec
index 8dbde76=2E=2Eeec69d1 100644
--- a/s=
rc/openvpn/multi=2Ec
+++ b/src/openvpn/multi=2Ec
@@ -2569,7 +2569,7 @@
 
  =
   if (o->comp=2Eflags & COMP_F_MIGRATE && mi->context=2Ec2=2Etls_multi->re=
mote_usescomp)
     {
-        if (peer_info && strstr(peer_info, "IV_COMP_=
STUBv2=3D1"))
+        if (peer_info_extract_uint(peer_info, "IV_COMP_STUBv=
2=3D") =3D=3D 1)
         {
             push_option(o, "compress stub-v2",=
 M_USAGE);
         }
diff --git a/src/openvpn/ssl_ncp=2Ec b/src/openvpn/ss=
l_ncp=2Ec
index 7b15f5f=2E=2Eec1332a 100644
--- a/src/openvpn/ssl_ncp=2Ec
+=
++ b/src/openvpn/ssl_ncp=2Ec
@@ -72,7 +72,7 @@
     {
         return false=
;
     }
-    else if (tls_peer_info_ncp_ver(peer_info) >=3D 2 || strstr(pe=
er_info, "IV_CIPHERS=3D"))
+    else if (tls_peer_info_ncp_ver(peer_info) >=
=3D 2 || peer_info_has_var(peer_info, "IV_CIPHERS=3D"))
     {
         ret=
urn true;
     }
@@ -251,7 +251,7 @@
     /* non-NCP clients without OCC?  =
"assume nothing" */
     /* For client doing the newer version of NCP (that=
 send IV_CIPHERS)
      * we cannot assume that they will accept remote_cip=
her */
-    if (remote_cipher =3D=3D NULL || (peer_info && strstr(peer_info=
, "IV_CIPHERS=3D")))
+    if (remote_cipher =3D=3D NULL || peer_info_has_va=
r(peer_info, "IV_CIPHERS=3D"))
     {
         remote_cipher =3D "";
     }=

diff --git a/src/openvpn/ssl_util=2Ec b/src/openvpn/ssl_util=2Ec
index 6c1=
7fe5=2E=2E58b2b8d 100644
--- a/src/openvpn/ssl_util=2Ec
+++ b/src/openvpn/s=
sl_util=2Ec
@@ -86,6 +86,12 @@
     return var_value;
 }
 
+bool
+peer_info=
_has_var(const char *peer_info, const char *var)
+{
+    return peer_info_e=
xtract_varstr(peer_info, var) !=3D NULL;
+}
+
 #if defined(__GNUC__) || def=
ined(__clang__)
 #pragma GCC diagnostic push
 #pragma GCC diagnostic ignore=
d "-Wsign-conversion"
diff --git a/src/openvpn/ssl_util=2Eh b/src/openvpn/s=
sl_util=2Eh
index db5e17c=2E=2Ed9e8359 100644
--- a/src/openvpn/ssl_util=2E=
h
+++ b/src/openvpn/ssl_util=2Eh
@@ -68,6 +68,16 @@
 char *extract_var_peer=
_info(const char *peer_info, const char *var, struct gc_arena *gc);
 
 /**
=
+ * Checks whether a variable is present in peer info
+ *
+ * @param peer_i=
nfo     The peer's peer_info
+ * @param var           The variable includin=
g =3D, e=2Eg=2E IV_CIPHERS=3D
+ *
+ * @return  true if a line of peer_info =
starts with var, false otherwise
+ */
+bool peer_info_has_var(const char *p=
eer_info, const char *var);
+
+/**
  * Extracts the IV_PROTO variable and r=
eturns its value or 0
  * if it cannot be extracted=2E
  *
diff --git a/tes=
ts/unit_tests/openvpn/test_ncp=2Ec b/tests/unit_tests/openvpn/test_ncp=2Ec
=
index 99e1aac=2E=2E4ca4f3a 100644
--- a/tests/unit_tests/openvpn/test_ncp=
=2Ec
+++ b/tests/unit_tests/openvpn/test_ncp=2Ec
@@ -181,6 +181,17 @@
     =
assert_string_equal("BF-CBC:FOO-BAR", peer_list);
     assert_true(tls_peer=
_supports_ncp(client_peer_info));
 
+    /* IV_CIPHERS in the name or the v=
alue of another variable is not IV_CIPHERS */
+    client_peer_info =3D "UV=
_IV_CIPHERS=3DBF-CBC:FOO-BAR\nIV_BAR=3D7";
+    peer_list =3D tls_peer_ncp_=
list(client_peer_info, &gc);
+    assert_string_equal("", peer_list);
+    =
assert_false(tls_peer_supports_ncp(client_peer_info));
+
+    client_peer_i=
nfo =3D "IV_GUI_VER=3DIV_CIPHERS=3DBF-CBC\nIV_BAR=3D7";
+    peer_list =3D =
tls_peer_ncp_list(client_peer_info, &gc);
+    assert_string_equal("", peer=
_list);
+    assert_false(tls_peer_supports_ncp(client_peer_info));
+
     =
client_peer_info =3D "IV_YOLO=3DNO\nIV_BAR=3D7";
     peer_list =3D tls_pee=
r_ncp_list(client_peer_info, &gc);
     assert_string_equal("", peer_list);=

@@ -211,6 +222,13 @@
 
     assert_string_equal(best_cipher, "BF-CBC");
 
=
+    /* UV_IV_CIPHERS does not make the client a NCP client, its OCC cipher=
 is still used */
+    best_cipher =3D ncp_get_best_cipher(serverlistbfcbc,=
 "UV_IV_CIPHERS=3DAES-128-GCM\nIV_BAR=3D7",
+                              =
        "BF-CBC", &gc);
+
+    assert_non_null(best_cipher);
+    assert_st=
ring_equal(best_cipher, "BF-CBC");
+
 
     best_cipher =3D ncp_get_best_ci=
pher(serverlist, "IV_NCP=3D1\nIV_BAR=3D7", "AES-128-GCM", &gc);
 

-- 
To v=
iew, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2408?usp=3Demail
To u=
nsubscribe, or for help writing mail filters, visit https://gerrit=2Eopenvp=
n=2Enet/settings?usp=3Demail

Gerrit-MessageType: newchange
Gerrit-Project:=
 openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Ie0f44579359d735c9a9031850=
24f1cfb1e976dcf
Gerrit-Change-Number: 2408
Gerrit-PatchSet: 1
Gerrit-Owner:=
 Nexory <NexoryOSS@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn=
@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=
=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>

--VMUsEdIADAw=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Nexory would like Arne Schwab=
e to <strong>review</strong> this change=2E
</p><p><a href=3D"https://gerri=
t=2Eopenvpn=2Enet/c/openvpn/+/2408?usp=3Demail">View Change</a></p><pre cla=
ss=3D"blocks" style=3D"font-family: monospace,monospace; white-space: pre-w=
rap;">ssl_ncp: match IV_CIPHERS and IV_COMP_STUBv2 only at the start of a l=
ine<br><br>Commit 06ced3fd made the peer info helpers look for a variable o=
nly at<br>the start of a line, so that UV_IV_NCP is no longer taken for IV_=
NCP=2E<br>Three checks still run strstr() over the whole peer info:<br>tls_=
peer_supports_ncp() and ncp_get_best_cipher() for &quot;IV_CIPHERS=3D&quot;=
<br>and multi_client_connect_compress_migrate() for &quot;IV_COMP_STUBv2=3D=
1&quot;=2E<br>They also match UV_IV_CIPHERS=3D=2E=2E=2E and the value of an=
y other variable<br>that contains the string=2E<br><br>In ncp_get_best_ciph=
er() the check disagrees with tls_peer_ncp_list()<br>a few lines above it=
=2E For a client that sends UV_IV_CIPHERS without<br>IV_CIPHERS or IV_NCP=
=3D2 the cipher list is empty, but the OCC cipher is<br>ignored as well, so=
 the function returns NULL even if that cipher is<br>in --data-ciphers=2E<b=
r><br>Add peer_info_has_var() for the two IV_CIPHERS checks and read<br>IV_=
COMP_STUBv2 with peer_info_extract_uint()=2E<br><br>Change-Id: Ie0f44579359=
d735c9a903185024f1cfb1e976dcf<br>Signed-off-by: Nexory &lt;St4yl3r30@hotmai=
l=2Ede&gt;<br>---<br>M src/openvpn/multi=2Ec<br>M src/openvpn/ssl_ncp=2Ec<b=
r>M src/openvpn/ssl_util=2Ec<br>M src/openvpn/ssl_util=2Eh<br>M tests/unit_=
tests/openvpn/test_ncp=2Ec<br>5 files changed, 37 insertions(+), 3 deletion=
s(-)<br><br></pre><pre class=3D"blocks" style=3D"font-family: monospace,mon=
ospace; white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418=
/openvpn refs/changes/08/2408/1</pre><pre style=3D"font-family: monospace,m=
onospace; white-space: pre-wrap;"><span>diff --git a/src/openvpn/multi=2Ec =
b/src/openvpn/multi=2Ec</span><br><span>index 8dbde76=2E=2Eeec69d1 100644</=
span><br><span>--- a/src/openvpn/multi=2Ec</span><br><span>+++ b/src/openvp=
n/multi=2Ec</span><br><span>@@ -2569,7 +2569,7 @@</span><br><span> </span><=
br><span>     if (o-&gt;comp=2Eflags &amp; COMP_F_MIGRATE &amp;&amp; mi-&gt=
;context=2Ec2=2Etls_multi-&gt;remote_usescomp)</span><br><span>     {</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-        if (peer_info &amp;=
&amp; strstr(peer_info, &quot;IV_COMP_STUBv2=3D1&quot;))</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+        if (peer_info_extract_uint(pee=
r_info, &quot;IV_COMP_STUBv2=3D&quot;) =3D=3D 1)</span><br><span>         {=
</span><br><span>             push_option(o, &quot;compress stub-v2&quot;, =
M_USAGE);</span><br><span>         }</span><br><span>diff --git a/src/openv=
pn/ssl_ncp=2Ec b/src/openvpn/ssl_ncp=2Ec</span><br><span>index 7b15f5f=2E=
=2Eec1332a 100644</span><br><span>--- a/src/openvpn/ssl_ncp=2Ec</span><br><=
span>+++ b/src/openvpn/ssl_ncp=2Ec</span><br><span>@@ -72,7 +72,7 @@</span>=
<br><span>     {</span><br><span>         return false;</span><br><span>   =
  }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    else if (tls_p=
eer_info_ncp_ver(peer_info) &gt;=3D 2 || strstr(peer_info, &quot;IV_CIPHERS=
=3D&quot;))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    else=
 if (tls_peer_info_ncp_ver(peer_info) &gt;=3D 2 || peer_info_has_var(peer_i=
nfo, &quot;IV_CIPHERS=3D&quot;))</span><br><span>     {</span><br><span>   =
      return true;</span><br><span>     }</span><br><span>@@ -251,7 +251,7 =
@@</span><br><span>     /* non-NCP clients without OCC?  &quot;assume nothi=
ng&quot; */</span><br><span>     /* For client doing the newer version of N=
CP (that send IV_CIPHERS)</span><br><span>      * we cannot assume that the=
y will accept remote_cipher */</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-    if (remote_cipher =3D=3D NULL || (peer_info &amp;&amp; strstr(=
peer_info, &quot;IV_CIPHERS=3D&quot;)))</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    if (remote_cipher =3D=3D NULL || peer_info_has_var(=
peer_info, &quot;IV_CIPHERS=3D&quot;))</span><br><span>     {</span><br><sp=
an>         remote_cipher =3D &quot;&quot;;</span><br><span>     }</span><b=
r><span>diff --git a/src/openvpn/ssl_util=2Ec b/src/openvpn/ssl_util=2Ec</s=
pan><br><span>index 6c17fe5=2E=2E58b2b8d 100644</span><br><span>--- a/src/o=
penvpn/ssl_util=2Ec</span><br><span>+++ b/src/openvpn/ssl_util=2Ec</span><b=
r><span>@@ -86,6 +86,12 @@</span><br><span>     return var_value;</span><br=
><span> }</span><br><span> </span><br><span style=3D"color: hsl(120, 100%, =
40%);">+bool</span><br><span style=3D"color: hsl(120, 100%, 40%);">+peer_in=
fo_has_var(const char *peer_info, const char *var)</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    return peer_info_extract_varstr(peer_info, var) !=3D NULL;=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+</span><br><span> #if defined(__GNUC_=
_) || defined(__clang__)</span><br><span> #pragma GCC diagnostic push</span=
><br><span> #pragma GCC diagnostic ignored &quot;-Wsign-conversion&quot;</s=
pan><br><span>diff --git a/src/openvpn/ssl_util=2Eh b/src/openvpn/ssl_util=
=2Eh</span><br><span>index db5e17c=2E=2Ed9e8359 100644</span><br><span>--- =
a/src/openvpn/ssl_util=2Eh</span><br><span>+++ b/src/openvpn/ssl_util=2Eh</=
span><br><span>@@ -68,6 +68,16 @@</span><br><span> char *extract_var_peer_i=
nfo(const char *peer_info, const char *var, struct gc_arena *gc);</span><br=
><span> </span><br><span> /**</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+ * Checks whether a variable is present in peer info</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+ * @param peer_info     The peer&#39;s peer_info<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * @param var       =
    The variable including =3D, e=2Eg=2E IV_CIPHERS=3D</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+ * @return  true if a line of peer_info starts with var, =
false otherwise</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ */<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+bool peer_info_has_v=
ar(const char *peer_info, const char *var);</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+/**</span><br><span>  * Extracts the IV_PROTO variable and returns its=
 value or 0</span><br><span>  * if it cannot be extracted=2E</span><br><spa=
n>  *</span><br><span>diff --git a/tests/unit_tests/openvpn/test_ncp=2Ec b/=
tests/unit_tests/openvpn/test_ncp=2Ec</span><br><span>index 99e1aac=2E=2E4c=
a4f3a 100644</span><br><span>--- a/tests/unit_tests/openvpn/test_ncp=2Ec</s=
pan><br><span>+++ b/tests/unit_tests/openvpn/test_ncp=2Ec</span><br><span>@=
@ -181,6 +181,17 @@</span><br><span>     assert_string_equal(&quot;BF-CBC:F=
OO-BAR&quot;, peer_list);</span><br><span>     assert_true(tls_peer_support=
s_ncp(client_peer_info));</span><br><span> </span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    /* IV_CIPHERS in the name or the value of anoth=
er variable is not IV_CIPHERS */</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    client_peer_info =3D &quot;UV_IV_CIPHERS=3DBF-CBC:FOO-BAR\=
nIV_BAR=3D7&quot;;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   peer_list =3D tls_peer_ncp_list(client_peer_info, &amp;gc);</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    assert_string_equal(&quot;&q=
uot;, peer_list);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  assert_false(tls_peer_supports_ncp(client_peer_info));</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    client_peer_info =3D &quot;IV_GUI_VER=3DIV_CIPHERS=3D=
BF-CBC\nIV_BAR=3D7&quot;;</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    peer_list =3D tls_peer_ncp_list(client_peer_info, &amp;gc);</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_string_equal(&=
quot;&quot;, peer_list);</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    assert_false(tls_peer_supports_ncp(client_peer_info));</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span>     client_pe=
er_info =3D &quot;IV_YOLO=3DNO\nIV_BAR=3D7&quot;;</span><br><span>     peer=
_list =3D tls_peer_ncp_list(client_peer_info, &amp;gc);</span><br><span>   =
  assert_string_equal(&quot;&quot;, peer_list);</span><br><span>@@ -211,6 +=
222,13 @@</span><br><span> </span><br><span>     assert_string_equal(best_c=
ipher, &quot;BF-CBC&quot;);</span><br><span> </span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    /* UV_IV_CIPHERS does not make the client a N=
CP client, its OCC cipher is still used */</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    best_cipher =3D ncp_get_best_cipher(serverlistbf=
cbc, &quot;UV_IV_CIPHERS=3DAES-128-GCM\nIV_BAR=3D7&quot;,</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+                                     =
 &quot;BF-CBC&quot;, &amp;gc);</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    asse=
rt_non_null(best_cipher);</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    assert_string_equal(best_cipher, &quot;BF-CBC&quot;);</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span> </span><br><s=
pan>     best_cipher =3D ncp_get_best_cipher(serverlist, &quot;IV_NCP=3D1\n=
IV_BAR=3D7&quot;, &quot;AES-128-GCM&quot;, &amp;gc);</span><br></pre><p>To =
view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2408?usp=
=3Demail">change 2408</a>=2E To unsubscribe, or for help writing mail filte=
rs, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">s=
ettings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessa=
ge"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/View=
Action"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/ope=
nvpn/+/2408?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/>=
</div></div>

<div style=3D"display:none"> Gerrit-MessageType: newchange </=
div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=
=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"=
> Gerrit-Change-Id: Ie0f44579359d735c9a903185024f1cfb1e976dcf </div>
<div s=
tyle=3D"display:none"> Gerrit-Change-Number: 2408 </div>
<div style=3D"disp=
lay:none"> Gerrit-PatchSet: 1 </div>
<div style=3D"display:none"> Gerrit-Ow=
ner: Nexory &lt;NexoryOSS@gmail=2Ecom&gt; </div>
<div style=3D"display:none=
"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
=
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lis=
ts=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Atten=
tion: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>

</body></html=
>
--VMUsEdIADAw=--


--===============6541041378153952574==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============6541041378153952574==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============6541041378153952574==--

