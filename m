Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16AB9606A31F
	for <openvpn-devel@archiver.kernel.org>; Thu, 31 Dec 2026 23:44:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=nB2aJTsv;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=h31kR5eP;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Av85eMPy;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=b00dnH8d
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=MuY/877LnYhV+bVa0wnzrpb1FZK8feETuIEd4dPqbKE=; b=nB2aJTsvJmDyiDGcral7UXWzKe
	m7O1BMd2j/qIdW/knZN02K2GRa8mIWA2IirNenPocogHxRbQT8UMcVpqLj/kspmo/UOeO4BKEjoRe
	yCBmNXJgVGIIf5vQxGQb5zkHP2RqMffEN0sPHt9Dxw754GcI7qTDFIKP6ITMzvddaUcs=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xjPoK-000000007V3-2ePc;
	Thu, 31 Dec 2026 23:43:56 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xjPoI-000000007Uv-30mc
 for openvpn-devel@lists.sourceforge.net;
 Thu, 31 Dec 2026 23:43:54 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=jTbRiKaNmjeQ+hHYHy9bmqaFELnxGznxYhc9pY1W2ic=; b=h31kR5ePsaQ7G4Sis1IdkusfWy
 fqMuWo6pbq+Xy7Czbudjv0sr/Pt6OshbGhIfzMqGZGoBFEQjBvzM52UyXI3V/sU88wVaic2CZqJrG
 lGTqjdeKexWpgYrRgF30D0Skmt9rFJuk0IypmUA29BtAFLhcLfW7av+sKQKkVwkEG9m0=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=jTbRiKaNmjeQ+hHYHy9bmqaFELnxGznxYhc9pY1W2ic=; b=Av85eMPy/n0CstCqOZMRSUIISj
 T3gXfo+yMe9lwkr3eGzyumGitIR9pVuSKVWUwrQQUfdPMkUDgS4jLg7tVIvWilX5FGg7VVTnIWSmG
 cKvXUxGX7cIMBHw9OtYRur/Ixz/hv+EUM8SYrgnXghAqwhDij70B7OuRNsPJDLbEmttU=;
Received: from mail-wm1-f42.google.com ([209.85.128.42])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xjPoG-000000002Sk-3wsN for openvpn-devel@lists.sourceforge.net;
 Thu, 31 Dec 2026 23:43:54 +0000
Received: by mail-wm1-f42.google.com with SMTP id
 5b1f17b1804b1-4bdc46187d0so56260865e9.3
 for <openvpn-devel@lists.sourceforge.net>;
 Thu, 31 Dec 2026 15:43:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798760626; x=1799365426; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=jTbRiKaNmjeQ+hHYHy9bmqaFELnxGznxYhc9pY1W2ic=;
 b=b00dnH8dRiV6Xv1JRdxEkpVh/YZo75SWVlWK6aZuJ9oB6JrjmN3uU931u6J43pM1Hp
 2zzIpbueOgHQDiXZ1lWZrfikpPX0M+nCX6XKqjpkIMjP/5rBldWSknDEJNv9RAM654Pi
 Y25qsQFOM3dpDuGxtnKiYLroQ+JYrdfroILgCBmKA59PmCKYIv/QZcfsMyBWgcQ9HGOC
 m8O/+T7jT7RO+C6obMXA+pSBaNv7LuDW/hc9J/j8td4owLKmtY+4E2+XC7XWXF1poa10
 1ZiALnP+5TVBWk4Lkfl7JrdOshARmzEMIAAaUo88FZQ3s5NsDfMdgj9n/Rau+FbGvZ9r
 jMdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798760626; x=1799365426;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=jTbRiKaNmjeQ+hHYHy9bmqaFELnxGznxYhc9pY1W2ic=;
 b=yKAFybArAFNMS+nIMJqtf8yci/2XJYzXZs+qSZS6EKnieECDZwktavpHprQgLyWgeB
 iYrI5CRU81EO4jNtBytUAvG482P2wfWBmgtejNWp6l11aVHut0+FNPPajxCGwEwDpYCk
 UDG7oBAnJrXBKTpM08QDGWiZVRy6cMWKhWUekBZbn2zmq2OmYl26aMHLG8+9erGHWtJe
 39hD9AJrG4KrSr8Y+UWMyc1OTMJ7pw8rbRX3//pxFKjgQyjHXa61+ydiJavNurDdwupj
 DSBlgJ3XA8WyZbWknFDRvCGeZwVzI/1q7ibIpIuNK+gn90A3NUVFoy9JLKBb4A5im8tN
 LX0g==
X-Gm-Message-State: AB4q+uFHZyuwyahq6NlmTuiex/2RxRSKEvb9P8Eq8OxoYBk5psopjAgc
 4KdyOouVUWHx+XuLGxY1w+6IYGmhk5Z2h961yWkLKuKQXfRKPXaF3bYlzbYYBEkBYpaH3Ukwsan
 YjgYrYKskOmy+rwpyFqHYy2UP+x8XZaGTdvH+OuZBaYpZlXck76njHOMq2U0QCTFy39RFp4hOqq
 V6eNgKFQ==
X-Gm-Gg: AZFdTZcWvWHlvTC00LdqlmreCAdZ4DDQ6AGDH7KdhVONWk3x2mPxB7dfDIVdqZhafGs
 TsoU9F0q4t7SQE1ySXyYpo97+14/UCyeEPydajioHNVZbbFTAzWOJntyEpMBDGbwC1YLHgcqFkH
 aeDaELYEvHKGbNvgXIUMvt66PFmeguoPo0wV0Gzoua5/Fav3kOiCtourmb8NdCW5hHYa2xzr/HH
 8R16QVEUpr4aQcmbFmPurtMwR/vJm9GiZXc/mFarW6YbE+pvNTJIjcwUixEy6WGNykcwyRVvCMU
 CCaHu+UWRNlStsuMaAlpis8ZdhzAqwota9sDpgVqHzZXu2H5qEb7/WOs9qimIoVaZfE1mBc4t4G
 KpL3Du7iM5fbSsa6Rn6JY/193iCclLfvby4pinKbLLpFvRvSyOH2qOm/y7rMEtpGT/5aCngjWsk
 opDBzkeY4fjxXGStPBfwoQxSaDbnF6AhiDUfhblTztk9Lzz9j9+dpERiaYKrxOHM053BT27ZQ/I
 KR/enFiq3kwV5ZN5dp2Og0NDxdwsjlFgeFaB/gP0vR8SzQWaDi7CNeTThUtCdVB08VwQpQHN2at
 /Bqa2hE1QmXzpOY9kqoem6X9/TY/qxrDJsW9XEljuHUsrGt+WEaHhf8mOc4wqnVlJ2JheInigR9
 a+foW+gkTbYCu6XqzIuJRk46F7tiyDb5j6HiMd4OtC4LPozbPb4Ek/vicApzTYGNvkLj8UZGH6g
 IDbTZRkU/VHbpJhanIDAjK6S9YxZGQ2jXqCqMLh+eIQbnYM38Ept7lz1h02IA=
X-Received: by 2002:a05:600c:474f:b0:4bd:c336:88d2 with SMTP id
 5b1f17b1804b1-4bdcf8bff47mr498194295e9.34.1798760626241; 
 Thu, 31 Dec 2026 15:43:46 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bf4a7bb2dcsm21621065e9.2.2026.12.31.15.43.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 15:43:45 -0800 (PST)
X-Google-Original-From: "Hansaem Wi (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Thu, 31 Dec 2026 23:43:45 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I4838639ab7883bb4f0abe2d409194e109185380f
X-Gerrit-Change-Number: 2520
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2520?usp=email>
X-Gerrit-Commit: c9be24f1b600851f6a2f39ed49086de235716b6e
References: <gerrit.1798760624000.I4838639ab7883bb4f0abe2d409194e109185380f@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4NzYwNjI0MDAwLkk0ODM4NjM5YWI3ODgzYmI0ZjBhYmUyZDQwOTE5NGUxMDkxODUzODBmQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <604b4f7af0ac50f8ff8fc0d1e51c6c7fb9a14897-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xjPoG-000000002Sk-3wsN
Subject: [Openvpn-devel] [S] Change in openvpn[master]: Replace the
 remaining strcpy calls with strlcpy
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Hansaem Wi \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: hansaemw@gmail.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Hansaem Wi \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============3464693527758758292=="
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3464693527758758292==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="MM2CnvNIIIo="; charset=UTF-8

--MM2CnvNIIIo=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2520?usp=3Demail

to review the following change=2E
=


Change subject: Replace the remaining strcpy calls with strlcpy
=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

Replace the remaining =
strcpy calls with strlcpy

Finish the strlcpy conversion started in the str=
lcpy topic (Gerrit
1993-1997): replace the remaining strcpy calls in src/op=
envpn outside
disabled code with strlcpy, passing the destination capacity =
at
each site=2E

All current callers fit their destinations, so behaviour d=
oes not
change=2E This removes the last unbounded copies so that a later ch=
ange
to a source string or buffer size cannot turn one of them into an
over=
flow=2E

The call in auth-pam is left alone because an open change (2375)
r=
ewrites that function=2E The call inside "#if 0" in init=2Ec is left as
is=
=2E

Change-Id: I4838639ab7883bb4f0abe2d409194e109185380f
Signed-off-by: Ha=
nsaem Wi <hansaemw@gmail=2Ecom>
Assisted-by: Kimi Code:kimi-k3=2E1-pro
Assi=
sted-by: Claude Code:claude-opus-5-5
---
M src/openvpn/auth_token=2Ec
M src=
/openvpn/crypto_openssl=2Ec
M src/openvpn/env_set=2Ec
M src/openvpn/manage=
=2Ec
M src/openvpn/misc=2Ec
M src/openvpn/route=2Ec
M src/openvpn/win32-uti=
l=2Ec
M src/openvpn/win32=2Ec
8 files changed, 10 insertions(+), 10 deletio=
ns(-)



  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes=
/20/2520/1

diff --git a/src/openvpn/auth_token=2Ec b/src/openvpn/auth_toke=
n=2Ec
index d8e599b=2E=2E41a5fe2 100644
--- a/src/openvpn/auth_token=2Ec
++=
+ b/src/openvpn/auth_token=2Ec
@@ -361,7 +361,7 @@
         ret |=3D AUTH_T=
OKEN_HMAC_OK;
         ret |=3D AUTH_TOKEN_VALID_EMPTYUSER;
         /* ove=
rwrite the username of the client with the empty one */
-        strcpy(up-=
>username, "");
+        strlcpy(up->username, "", sizeof(up->username));
 =
    }
     else
     {
diff --git a/src/openvpn/crypto_openssl=2Ec b/src/op=
envpn/crypto_openssl=2Ec
index 1246bc6=2E=2E8194a12 100644
--- a/src/openvp=
n/crypto_openssl=2Ec
+++ b/src/openvpn/crypto_openssl=2Ec
@@ -705,7 +705,7 =
@@
         goto cleanup;
     }
 
-    strcpy(mode_str, "-CBC");
+    strl=
cpy(mode_str, "-CBC", strlen(mode_str) + 1);
 
     cbc_cipher =3D EVP_CIPH=
ER_fetch(NULL, translate_cipher_name_from_openvpn(name), NULL);
     if (cb=
c_cipher)
diff --git a/src/openvpn/env_set=2Ec b/src/openvpn/env_set=2Ec
in=
dex 45bcd72=2E=2E99d9e65 100644
--- a/src/openvpn/env_set=2Ec
+++ b/src/ope=
nvpn/env_set=2Ec
@@ -323,7 +323,7 @@
     unsigned int counter =3D 1;
     =
const size_t tmpname_len =3D strlen(name) + 5; /* 3 digits counter max */
 =
    char *tmpname =3D gc_malloc(tmpname_len, true, NULL);
-    strcpy(tmpna=
me, name);
+    strlcpy(tmpname, name, tmpname_len);
     while (NULL !=3D =
env_set_get(es, tmpname) && counter < 1000)
     {
         ASSERT(checked_=
snprintf(tmpname, tmpname_len, "%s_%u", name, counter));
diff --git a/src/o=
penvpn/manage=2Ec b/src/openvpn/manage=2Ec
index 36c2172=2E=2E3102276 10064=
4
--- a/src/openvpn/manage=2Ec
+++ b/src/openvpn/manage=2Ec
@@ -2498,7 +249=
8,7 @@
 {
     struct user_pass up;
     CLEAR(up);
-    strcpy(up=2Euserna=
me, "tunmethod");
+    strlcpy(up=2Eusername, "tunmethod", sizeof(up=2Euser=
name));
     management_query_user_pass(management, &up, "PERSIST_TUN_ACTIO=
N", GET_USER_PASS_NEED_OK,
                                (void *)0);
    =
 if (!strcmp("NOACTION", up=2Epassword))
diff --git a/src/openvpn/misc=2Ec =
b/src/openvpn/misc=2Ec
index 3986a31=2E=2E45f6aa0 100644
--- a/src/openvpn/=
misc=2Ec
+++ b/src/openvpn/misc=2Ec
@@ -245,7 +245,7 @@
 
                 =
if (!strlen(up->password))
                 {
-                    strcpy(u=
p->password, "ok");
+                    strlcpy(up->password, "ok", sizeof=
(up->password));
                 }
             }
             else if (fl=
ags & GET_USER_PASS_INLINE_CREDS)
diff --git a/src/openvpn/route=2Ec b/src/=
openvpn/route=2Ec
index f77d55a=2E=2Ebce0d0d 100644
--- a/src/openvpn/route=
=2Ec
+++ b/src/openvpn/route=2Ec
@@ -2950,7 +2950,7 @@
 
     rgi->gateway=
=2Eaddr =3D 127 << 24 | 'd' << 16 | 'g' << 8 | 'w';
     rgi->flags =3D RGI=
_ADDR_DEFINED | RGI_IFACE_DEFINED;
-    strcpy(rgi->iface, "android-gw");
+=
    strlcpy(rgi->iface, "android-gw", sizeof(rgi->iface));
 
     /* Skip s=
canning/fetching interface from loopback interface we do
      * normally o=
n Linux=2E
@@ -2970,7 +2970,7 @@
     ASSERT(inet_pton(AF_INET6, "fe80::ad"=
, &rgi6->addrs->addr_ipv6) =3D=3D 1);
     rgi6->addrs->netbits_ipv6 =3D 64=
;
     rgi6->flags =3D RGI_ADDR_DEFINED | RGI_IFACE_DEFINED;
-    strcpy(rg=
i6->iface, "android-gw");
+    strlcpy(rgi6->iface, "android-gw", sizeof(rg=
i6->iface));
 }
 
 #elif defined(TARGET_LINUX)
diff --git a/src/openvpn/win=
32-util=2Ec b/src/openvpn/win32-util=2Ec
index 5f99e2b=2E=2Ec23886f 100644
=
--- a/src/openvpn/win32-util=2Ec
+++ b/src/openvpn/win32-util=2Ec
@@ -98,7 =
+98,7 @@
     for (i =3D 0; i < a->argc; ++i)
     {
         const char *a=
rg =3D a->argv[i];
-        strcpy(work, arg);
+        strlcpy(work, arg, =
maxlen + 1);
         /* cmd=2Eexe expands %VAR% and !VAR! even inside quot=
es, so a value like
          * %X509_0_O% could turn back into a quote and=
 start a new command=2E
          * Replace those along with the double quo=
tes and CRLF=2E */
diff --git a/src/openvpn/win32=2Ec b/src/openvpn/win32=
=2Ec
index a4ed152=2E=2Ea1f9a99 100644
--- a/src/openvpn/win32=2Ec
+++ b/sr=
c/openvpn/win32=2Ec
@@ -1014,7 +1014,7 @@
         {
             if (env_a=
llowed(e->string))
             {
-                strcpy(p, e->string);
+ =
               strlcpy(p, e->string, nchars - (size_t)(p - ret));
         =
        p +=3D strlen(e->string) + 1;
             }
             if (strnc=
mp(e->string, "PATH=3D", 5) =3D=3D 0)
@@ -1027,7 +1027,7 @@
         if (!p=
ath_seen)
         {
             msg(M_INFO, "env_block: add %s", force_pa=
th);
-            strcpy(p, force_path);
+            strlcpy(p, force_path=
, nchars - (size_t)(p - ret));
             p +=3D strlen(force_path) + 1;
=
         }
 

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+=
/2520?usp=3Demail
To unsubscribe, or for help writing mail filters, visit h=
ttps://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: new=
change
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I483=
8639ab7883bb4f0abe2d409194e109185380f
Gerrit-Change-Number: 2520
Gerrit-Pat=
chSet: 1
Gerrit-Owner: Hansaem Wi <hansaemw@gmail=2Ecom>
Gerrit-Reviewer: A=
rne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-=
devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openv=
pn@rfc2549=2Eorg>

--MM2CnvNIIIo=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Hansaem Wi would like Arne Sc=
hwabe to <strong>review</strong> this change=2E
</p><p><a href=3D"https://g=
errit=2Eopenvpn=2Enet/c/openvpn/+/2520?usp=3Demail">View Change</a></p><pre=
 class=3D"blocks" style=3D"font-family: monospace,monospace; white-space: p=
re-wrap;">Replace the remaining strcpy calls with strlcpy<br><br>Finish the=
 strlcpy conversion started in the strlcpy topic (Gerrit<br>1993-1997): rep=
lace the remaining strcpy calls in src/openvpn outside<br>disabled code wit=
h strlcpy, passing the destination capacity at<br>each site=2E<br><br>All c=
urrent callers fit their destinations, so behaviour does not<br>change=2E T=
his removes the last unbounded copies so that a later change<br>to a source=
 string or buffer size cannot turn one of them into an<br>overflow=2E<br><b=
r>The call in auth-pam is left alone because an open change (2375)<br>rewri=
tes that function=2E The call inside &quot;#if 0&quot; in init=2Ec is left =
as<br>is=2E<br><br>Change-Id: I4838639ab7883bb4f0abe2d409194e109185380f<br>=
Signed-off-by: Hansaem Wi &lt;hansaemw@gmail=2Ecom&gt;<br>Assisted-by: Kimi=
 Code:kimi-k3=2E1-pro<br>Assisted-by: Claude Code:claude-opus-5-5<br>---<br=
>M src/openvpn/auth_token=2Ec<br>M src/openvpn/crypto_openssl=2Ec<br>M src/=
openvpn/env_set=2Ec<br>M src/openvpn/manage=2Ec<br>M src/openvpn/misc=2Ec<b=
r>M src/openvpn/route=2Ec<br>M src/openvpn/win32-util=2Ec<br>M src/openvpn/=
win32=2Ec<br>8 files changed, 10 insertions(+), 10 deletions(-)<br><br></pr=
e><pre class=3D"blocks" style=3D"font-family: monospace,monospace; white-sp=
ace: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/ch=
anges/20/2520/1</pre><pre style=3D"font-family: monospace,monospace; white-=
space: pre-wrap;"><span>diff --git a/src/openvpn/auth_token=2Ec b/src/openv=
pn/auth_token=2Ec</span><br><span>index d8e599b=2E=2E41a5fe2 100644</span><=
br><span>--- a/src/openvpn/auth_token=2Ec</span><br><span>+++ b/src/openvpn=
/auth_token=2Ec</span><br><span>@@ -361,7 +361,7 @@</span><br><span>       =
  ret |=3D AUTH_TOKEN_HMAC_OK;</span><br><span>         ret |=3D AUTH_TOKEN=
_VALID_EMPTYUSER;</span><br><span>         /* overwrite the username of the=
 client with the empty one */</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-        strcpy(up-&gt;username, &quot;&quot;);</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+        strlcpy(up-&gt;username, &quot;&=
quot;, sizeof(up-&gt;username));</span><br><span>     }</span><br><span>   =
  else</span><br><span>     {</span><br><span>diff --git a/src/openvpn/cryp=
to_openssl=2Ec b/src/openvpn/crypto_openssl=2Ec</span><br><span>index 1246b=
c6=2E=2E8194a12 100644</span><br><span>--- a/src/openvpn/crypto_openssl=2Ec=
</span><br><span>+++ b/src/openvpn/crypto_openssl=2Ec</span><br><span>@@ -7=
05,7 +705,7 @@</span><br><span>         goto cleanup;</span><br><span>     =
}</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-  =
  strcpy(mode_str, &quot;-CBC&quot;);</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    strlcpy(mode_str, &quot;-CBC&quot;, strlen(mode_str) =
+ 1);</span><br><span> </span><br><span>     cbc_cipher =3D EVP_CIPHER_fetc=
h(NULL, translate_cipher_name_from_openvpn(name), NULL);</span><br><span>  =
   if (cbc_cipher)</span><br><span>diff --git a/src/openvpn/env_set=2Ec b/s=
rc/openvpn/env_set=2Ec</span><br><span>index 45bcd72=2E=2E99d9e65 100644</s=
pan><br><span>--- a/src/openvpn/env_set=2Ec</span><br><span>+++ b/src/openv=
pn/env_set=2Ec</span><br><span>@@ -323,7 +323,7 @@</span><br><span>     uns=
igned int counter =3D 1;</span><br><span>     const size_t tmpname_len =3D =
strlen(name) + 5; /* 3 digits counter max */</span><br><span>     char *tmp=
name =3D gc_malloc(tmpname_len, true, NULL);</span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-    strcpy(tmpname, name);</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    strlcpy(tmpname, name, tmpname_len);</spa=
n><br><span>     while (NULL !=3D env_set_get(es, tmpname) &amp;&amp; count=
er &lt; 1000)</span><br><span>     {</span><br><span>         ASSERT(checke=
d_snprintf(tmpname, tmpname_len, &quot;%s_%u&quot;, name, counter));</span>=
<br><span>diff --git a/src/openvpn/manage=2Ec b/src/openvpn/manage=2Ec</spa=
n><br><span>index 36c2172=2E=2E3102276 100644</span><br><span>--- a/src/ope=
nvpn/manage=2Ec</span><br><span>+++ b/src/openvpn/manage=2Ec</span><br><spa=
n>@@ -2498,7 +2498,7 @@</span><br><span> {</span><br><span>     struct user=
_pass up;</span><br><span>     CLEAR(up);</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-    strcpy(up=2Eusername, &quot;tunmethod&quot;);</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    strlcpy(up=2Eusername=
, &quot;tunmethod&quot;, sizeof(up=2Eusername));</span><br><span>     manag=
ement_query_user_pass(management, &amp;up, &quot;PERSIST_TUN_ACTION&quot;, =
GET_USER_PASS_NEED_OK,</span><br><span>                                (voi=
d *)0);</span><br><span>     if (!strcmp(&quot;NOACTION&quot;, up=2Epasswor=
d))</span><br><span>diff --git a/src/openvpn/misc=2Ec b/src/openvpn/misc=2E=
c</span><br><span>index 3986a31=2E=2E45f6aa0 100644</span><br><span>--- a/s=
rc/openvpn/misc=2Ec</span><br><span>+++ b/src/openvpn/misc=2Ec</span><br><s=
pan>@@ -245,7 +245,7 @@</span><br><span> </span><br><span>                 =
if (!strlen(up-&gt;password))</span><br><span>                 {</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-                    strcpy(up-&g=
t;password, &quot;ok&quot;);</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+                    strlcpy(up-&gt;password, &quot;ok&quot;, sizeo=
f(up-&gt;password));</span><br><span>                 }</span><br><span>   =
          }</span><br><span>             else if (flags &amp; GET_USER_PASS=
_INLINE_CREDS)</span><br><span>diff --git a/src/openvpn/route=2Ec b/src/ope=
nvpn/route=2Ec</span><br><span>index f77d55a=2E=2Ebce0d0d 100644</span><br>=
<span>--- a/src/openvpn/route=2Ec</span><br><span>+++ b/src/openvpn/route=
=2Ec</span><br><span>@@ -2950,7 +2950,7 @@</span><br><span> </span><br><spa=
n>     rgi-&gt;gateway=2Eaddr =3D 127 &lt;&lt; 24 | &#39;d&#39; &lt;&lt; 16=
 | &#39;g&#39; &lt;&lt; 8 | &#39;w&#39;;</span><br><span>     rgi-&gt;flags=
 =3D RGI_ADDR_DEFINED | RGI_IFACE_DEFINED;</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-    strcpy(rgi-&gt;iface, &quot;android-gw&quot;);</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    strlcpy(rgi-&gt;ifa=
ce, &quot;android-gw&quot;, sizeof(rgi-&gt;iface));</span><br><span> </span=
><br><span>     /* Skip scanning/fetching interface from loopback interface=
 we do</span><br><span>      * normally on Linux=2E</span><br><span>@@ -297=
0,7 +2970,7 @@</span><br><span>     ASSERT(inet_pton(AF_INET6, &quot;fe80::=
ad&quot;, &amp;rgi6-&gt;addrs-&gt;addr_ipv6) =3D=3D 1);</span><br><span>   =
  rgi6-&gt;addrs-&gt;netbits_ipv6 =3D 64;</span><br><span>     rgi6-&gt;fla=
gs =3D RGI_ADDR_DEFINED | RGI_IFACE_DEFINED;</span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-    strcpy(rgi6-&gt;iface, &quot;android-gw&quot;);<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    strlcpy(rgi6-&gt=
;iface, &quot;android-gw&quot;, sizeof(rgi6-&gt;iface));</span><br><span> }=
</span><br><span> </span><br><span> #elif defined(TARGET_LINUX)</span><br><=
span>diff --git a/src/openvpn/win32-util=2Ec b/src/openvpn/win32-util=2Ec</=
span><br><span>index 5f99e2b=2E=2Ec23886f 100644</span><br><span>--- a/src/=
openvpn/win32-util=2Ec</span><br><span>+++ b/src/openvpn/win32-util=2Ec</sp=
an><br><span>@@ -98,7 +98,7 @@</span><br><span>     for (i =3D 0; i &lt; a-=
&gt;argc; ++i)</span><br><span>     {</span><br><span>         const char *=
arg =3D a-&gt;argv[i];</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-        strcpy(work, arg);</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+        strlcpy(work, arg, maxlen + 1);</span><br><span>         /*=
 cmd=2Eexe expands %VAR% and !VAR! even inside quotes, so a value like</spa=
n><br><span>          * %X509_0_O% could turn back into a quote and start a=
 new command=2E</span><br><span>          * Replace those along with the do=
uble quotes and CRLF=2E */</span><br><span>diff --git a/src/openvpn/win32=
=2Ec b/src/openvpn/win32=2Ec</span><br><span>index a4ed152=2E=2Ea1f9a99 100=
644</span><br><span>--- a/src/openvpn/win32=2Ec</span><br><span>+++ b/src/o=
penvpn/win32=2Ec</span><br><span>@@ -1014,7 +1014,7 @@</span><br><span>    =
     {</span><br><span>             if (env_allowed(e-&gt;string))</span><b=
r><span>             {</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-                strcpy(p, e-&gt;string);</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+                strlcpy(p, e-&gt;string, nchars - (si=
ze_t)(p - ret));</span><br><span>                 p +=3D strlen(e-&gt;strin=
g) + 1;</span><br><span>             }</span><br><span>             if (str=
ncmp(e-&gt;string, &quot;PATH=3D&quot;, 5) =3D=3D 0)</span><br><span>@@ -10=
27,7 +1027,7 @@</span><br><span>         if (!path_seen)</span><br><span>  =
       {</span><br><span>             msg(M_INFO, &quot;env_block: add %s&q=
uot;, force_path);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   =
         strcpy(p, force_path);</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+            strlcpy(p, force_path, nchars - (size_t)(p - ret));=
</span><br><span>             p +=3D strlen(force_path) + 1;</span><br><spa=
n>         }</span><br></pre><p>To view, visit <a href=3D"https://gerrit=2E=
openvpn=2Enet/c/openvpn/+/2520?usp=3Demail">change 2520</a>=2E To unsubscri=
be, or for help writing mail filters, visit <a href=3D"https://gerrit=2Eope=
nvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=
=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" it=
emtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2520?usp=3Demail"/><meta itemprop=
=3D"name" content=3D"View Change"/></div></div>

<div style=3D"display:none=
"> Gerrit-MessageType: newchange </div>
<div style=3D"display:none"> Gerrit=
-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master=
 </div>
<div style=3D"display:none"> Gerrit-Change-Id: I4838639ab7883bb4f0a=
be2d409194e109185380f </div>
<div style=3D"display:none"> Gerrit-Change-Num=
ber: 2520 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 1 </div>
<di=
v style=3D"display:none"> Gerrit-Owner: Hansaem Wi &lt;hansaemw@gmail=2Ecom=
&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;=
arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-C=
C: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<di=
v style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@r=
fc2549=2Eorg&gt; </div>

</body></html>
--MM2CnvNIIIo=--


--===============3464693527758758292==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============3464693527758758292==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============3464693527758758292==--

