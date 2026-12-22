Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4850606A31A
	for <openvpn-devel@archiver.kernel.org>; Tue, 22 Dec 2026 16:00:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=QiUamSWf;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=BvPJcDzX;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=bfRCt7QJ;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=KHr4nusj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=TcBAv64GUkyB6ch0SIcoj0+HSR7qRds0BQh9sFS/hE4=; b=QiUamSWfWER8Shi2k1rQUNm2MP
	R62qKr56HEU/mMne925h0fKOF1OSJD1lY/pJ+PhUgzuUHBZe/d+dH8DPHmCg/mkcbCoNqpvDoGbw2
	qGxSU9cGGzl6eEzCnn3jBieRGAEmHt+Jx1+dYw0IdZhF8lUbz2N80VWE25cAkSMLjLHs=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xg2IJ-000000006aa-07NR;
	Tue, 22 Dec 2026 16:00:55 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xg2IH-000000006aU-0Sgi
 for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 16:00:53 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=TAJNBnYUOy3dgcC7CQhZqM4WizmU8EWft+VldAe/FcU=; b=BvPJcDzXMvWsBFpqBxYRKLaZve
 H4EPIcCWo3v6tUJgex8iunDC6lR792F3yr4kEUk80hKwdrsmDS0X9n94rzSnGFBUGpQkEW4lqmYGA
 0WlVMhiVx0RGBrr6x5qJiMo52qIZQogpCpu0IJqVq93IoaflKwhW6uiTw59eJ5SeiODc=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=TAJNBnYUOy3dgcC7CQhZqM4WizmU8EWft+VldAe/FcU=; b=bfRCt7QJb92G3+Gpf11wANfXyp
 EnIkHFJFJFcic2vG9IprAVH+Fu7W/UdfyajVwpCLy0Gk45ZRGNtbMWdQi+HgkCfpelagUvGdPQ2zH
 DwbbfvAnCDl7Q8WJZk8WMF4tYcktPcjLmuPKV4PLHnsFcQZx2yGxBIVXmQuotWy/cGVw=;
Received: from mail-wm1-f42.google.com ([209.85.128.42])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xg2IA-000000006qr-28Bl for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 16:00:53 +0000
Received: by mail-wm1-f42.google.com with SMTP id
 5b1f17b1804b1-4bdc862b885so10057645e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 22 Dec 2026 08:00:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797955240; x=1798560040; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=TAJNBnYUOy3dgcC7CQhZqM4WizmU8EWft+VldAe/FcU=;
 b=KHr4nusjlgp1DPjupjq0kHGTQmW0LWxRfwsFN0fxp4iSED+StTNRjIYyy6Mx4r8WEI
 0MM1fqaEhqtmPgC3BX35zh70z8sG8hprut1pb9605qpo1ctdiI5wsL+CgNyMWffzLZHU
 Q4sNiA425kfq7G8IqmOCn9d5npvGgYXlktssT5cDh24tVEi9K18JsrLf7irgN8XRoz5q
 YyutgP7FA/wi52Gdxejq2lQY0bLY4cuSETrEviJrtFQW6v00AaW8ZakXtNnS3y2s1bSY
 nJvgOnQnIzkk6fyzw9iH+u16dnzYDEHImIoY3UNuXPUTSwuVzeR17Z9Nhm9R2EDFeWw6
 z65Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797955240; x=1798560040;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=TAJNBnYUOy3dgcC7CQhZqM4WizmU8EWft+VldAe/FcU=;
 b=oh7Un5YZMiDW+QGlbbSKlL5OyX45jLJiaEKytCg5dRL4C/A2Dl/wVmVGK2+AStDMnm
 d/u78KlaY25Pl1tiJLOtM2U/0F7aBWIet9TTQYDYinol6EUg91wRWyT0tTeJ6azp7sUY
 66alaubBgmLOD7uVzRnfW0s8fogHAa7wlYFj9YmP4PUN+DU3b5VOZ7WGpsRQmGAcF1vs
 0/Xnj777MK4q1b2XKG7QKvdC+vmPo8oXlNuvzLgiMJHFxgMSB2sxFbHcZCN/c5Rbeio1
 3hZJHIP9X4WuCV2mcUEBRrS3YhTWE2JE07jxL6/PRwcp4kb1ydc28H66Pr+TZMzMEuay
 uFmA==
X-Gm-Message-State: AB4q+uEXpStJ3ZIr6T+Iy1lSILjQtcu+GFK1Kmldp88C20GTlDbIkVt+
 o7TLwhmFMPMpoT6FtV+Zoa8QeY8ZUM0QqwtwSCrvVGRR9b0gHptJfldH/c7RFB859aERc3xh9sP
 8FojIQbRT8SVrXQ4a+wnUOLBlKYVh9S1a004gHMMwqtLxwxW3kF2G2UuvVGS23Z/Mu9oPHW1AEd
 YiJbzfWg==
X-Gm-Gg: AZFdTZes6+dDCJYWmRNYeva9l5lhypSrPByBmXdl8DOKwEUixXiBsoBRW8CH1NoHVkk
 nfPLBnNZ/MLq8N1y9re6thd1ZzF78+RSHoOza1BCa0omwrdp0P8DsONpmc92X7RZE8N+y1HgCcp
 j23XY9gJH714AlzyET17cmn3uDCkbMjg4a3L43TfXwELfte+LKFpcfVw9arcBgW7vgKiwUBrT/6
 HR1ShnZuq9YorkeT8DM7jNX0lUzfE1KOPLO/ogINR7RRyqCqzUvqjWAk3xoq3o6N7WG2HnDcRJZ
 Ox+pUGq7OmXRhFkbgsyBxofWLz5g/MihA5gXhqkGLiHNBwKdwaTx233gsf/UT+CfEdJsIHI4mHb
 PsA426pjxRbY0p/vAOnjta1GX3jKvmzfLWet/RbJSIlsWXqvz7f005yrCYdIbT1aTg9CreSGyVo
 FDg7/psvoSxSrY/vj1ljnGnJV6hDnOUTz4qwXRkh2RTyvXupw3rEsAfk17hxSWeQuS+vfgXIhe9
 15RFUlbdsqzphaTgWCShufVBpUjhM+5at37nS+i2hxnD89fDeay6Bvs5BbgV48YwGxFXJibgIK8
 3mlelvqAjrYbb3IgsNBdDpdtJEXZMm0NCGlKuMA49OdBviEoeQ8o6gye5L3vLMps5yki557immk
 Spbg732HHt4jKz4u4r6bDPPNaIjE98rEuoip5iXrGeAVXTqr9wY1N/lG6dnwCDq8TGyb9gHm/t/
 gA0nbCjjStHS3jHUAxc1hl+Ji22l7lIXLEEuzne7fP3uj89jJGwTK0GsgE5/w=
X-Received: by 2002:a05:600c:4e54:b0:4bd:c354:387f with SMTP id
 5b1f17b1804b1-4bdcf8be555mr43304335e9.27.1797955238730; 
 Tue, 22 Dec 2026 08:00:38 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb734a072sm226566935e9.8.2026.12.22.08.00.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 08:00:38 -0800 (PST)
X-Google-Original-From: "Frank Lichtenheld (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 22 Dec 2026 16:00:37 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: Ic9998b21e0ff24652fd7ee5cf983cfd2c335cc61
X-Gerrit-Change-Number: 2465
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2465?usp=email>
X-Gerrit-Commit: 8126ece1c719139a7a8a21e3045367eb884c3599
In-Reply-To: <gerrit.1797951573000.Ic9998b21e0ff24652fd7ee5cf983cfd2c335cc61@gerrit.openvpn.net>
References: <gerrit.1797951573000.Ic9998b21e0ff24652fd7ee5cf983cfd2c335cc61@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3OTUxNTczMDAwLkljOTk5OGIyMWUwZmYyNDY1MmZkN2VlNWNmOTgzY2ZkMmMzMzVjYzYxQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <d3259aefa79faaddf08b18ee4de619fe1481b8be-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xg2IA-000000006qr-28Bl
Subject: [Openvpn-devel] [XL] Change in openvpn[master]: pool: replace
 IFCONFIG_POOL_TEST with a unit test
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Frank Lichtenheld \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: frank@lichtenheld.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Frank Lichtenheld \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============0611911885863196229=="
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,
	SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============0611911885863196229==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="FFg+5a19Ls0="; charset=UTF-8

--FFg+5a19Ls0=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe, =


I'd like you to reexamine a change=2E Please visit

    https://gerrit=2E=
openvpn=2Enet/c/openvpn/+/2465?usp=3Demail

to look at the new patch set (#=
2)=2E


Change subject: pool: replace IFCONFIG_POOL_TEST with a unit test
=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

pool: replace=
 IFCONFIG_POOL_TEST with a unit test

ifconfig_pool_test() could only be en=
abled by editing pool=2Eh and then
ran in init_static() instead of OpenVPN =
itself=2E It no longer compiled,
since it still called ifconfig_pool_init()=
 and ifconfig_pool_release()
with outdated arguments, and it only printed t=
he assigned addresses
without checking them=2E

Remove it and add test_pool=
, a cmocka unit test for pool=2Ec=2E It covers:
- ifconfig_pool_verify_rang=
e() and the range check in
  ifconfig_pool_init()
- pool setup for IPv4 (30=
net and individual addresses), IPv6 and
  dual stack pools, including the s=
kipping of the all-zero IPv6 host
  address and the pool size warnings
- ac=
quiring addresses, including a full pool and NULL outputs
- the slot select=
ion on reacquire: the first free slot in
  duplicate_cn mode, otherwise the=
 client's previous slot or the slot
  released earliest, and hard releases =
forgetting the client
- reading and writing the ifconfig-pool-persist file,=
 including
  invalid and out of range entries, IPv4/IPv6 offset mismatches,=

  fixed (read only) mode and the write trigger

getaddr() and get_ipv6_add=
r() are replaced by inet_pton() based stubs
to avoid pulling in resolve=2Ec=
 and its dependencies=2E

Change-Id: Ic9998b21e0ff24652fd7ee5cf983cfd2c335c=
c61
Signed-off-by: Frank Lichtenheld <frank@lichtenheld=2Ecom>
---
M CMakeL=
ists=2Etxt
M src/openvpn/init=2Ec
M src/openvpn/pool=2Ec
M src/openvpn/pool=
=2Eh
M tests/unit_tests/openvpn/Makefile=2Eam
A tests/unit_tests/openvpn/te=
st_pool=2Ec
6 files changed, 1,172 insertions(+), 96 deletions(-)


  git p=
ull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/65/2465/2

diff=
 --git a/CMakeLists=2Etxt b/CMakeLists=2Etxt
index 97aa81b=2E=2E0229eea 100=
644
--- a/CMakeLists=2Etxt
+++ b/CMakeLists=2Etxt
@@ -710,6 +710,7 @@
     =
    "test_options_parse"
         "test_packet_id"
         "test_pkt"
+   =
     "test_pool"
         "test_provider"
         "test_socket"
         "=
test_ssl"
@@ -943,6 +944,17 @@
         src/openvpn/base64=2Ec
         )
 =

+    target_link_libraries(test_pool PUBLIC ${RESOLV_LIBRARIES})
+    targ=
et_sources(test_pool PRIVATE
+        tests/unit_tests/openvpn/mock_get_ran=
dom=2Ec
+        src/openvpn/fdmisc=2Ec
+        src/openvpn/interval=2Ec
+=
        src/openvpn/otime=2Ec
+        src/openvpn/pool=2Ec
+        src/op=
envpn/socket_util=2Ec
+        src/openvpn/status=2Ec
+        )
+
     tar=
get_link_libraries(test_socket PUBLIC ${RESOLV_LIBRARIES})
     target_sour=
ces(test_socket PRIVATE
         tests/unit_tests/openvpn/mock_get_random=
=2Ec
diff --git a/src/openvpn/init=2Ec b/src/openvpn/init=2Ec
index fdb26ab=
=2E=2E8a4f150 100644
--- a/src/openvpn/init=2Ec
+++ b/src/openvpn/init=2Ec
=
@@ -847,11 +847,6 @@
 
     init_ssl_lib();
 
-#ifdef IFCONFIG_POOL_TEST
- =
   ifconfig_pool_test(0x0A010004, 0x0A0100FF);
-    return false;
-#endif
-=

 #ifdef TIME_TEST
     time_test();
     return false;
diff --git a/src/op=
envpn/pool=2Ec b/src/openvpn/pool=2Ec
index 9ee7601=2E=2Ee4fc082 100644
---=
 a/src/openvpn/pool=2Ec
+++ b/src/openvpn/pool=2Ec
@@ -726,87 +726,3 @@
   =
      status_flush(persist->file);
     }
 }
-
-/*
- * TESTING ONLY
- */
-
=
-#ifdef IFCONFIG_POOL_TEST
-
-#define DUP_CN
-
-void
-ifconfig_pool_test(in=
_addr_t start, in_addr_t end)
-{
-    struct gc_arena gc =3D gc_new();
-   =
 struct ifconfig_pool *p =3D ifconfig_pool_init(IFCONFIG_POOL_30NET, start,=
 end);
-    /*struct ifconfig_pool *p =3D ifconfig_pool_init (IFCONFIG_POOL=
_INDIV, start, end);*/
-    ifconfig_pool_handle array[256];
-    int i;
-
=
-    CLEAR(array);
-
-    msg(M_INFO | M_NOPREFIX, "************ 1");
-    =
for (i =3D 0; i < (int)SIZE(array); ++i)
-    {
-        char *cn;
-       =
 ifconfig_pool_handle h;
-        in_addr_t local, remote;
-        char bu=
f[256];
-        snprintf(buf, sizeof(buf), "common-name-%d", i);
-#ifdef D=
UP_CN
-        cn =3D NULL;
-#else
-        cn =3D buf;
-#endif
-        h =
=3D ifconfig_pool_acquire(p, &local, &remote, NULL, cn);
-        if (h < 0=
)
-        {
-            break;
-        }
-        msg(M_INFO | M_NOPREFI=
X, "IFCONFIG_POOL TEST pass 1: l=3D%s r=3D%s cn=3D%s",
-            print_i=
n_addr_t(local, 0, &gc), print_in_addr_t(remote, 0, &gc), cn ? cn : "[NULL]=
");
-        array[i] =3D h;
-    }
-
-    msg(M_INFO | M_NOPREFIX, "******=
******* 2");
-    for (i =3D (int)SIZE(array) / 16; i < (int)SIZE(array) / =
8; ++i)
-    {
-        msg(M_INFO, "Attempt to release %d cn=3D%s", array[=
i], p->list[i]=2Ecommon_name);
-        if (!ifconfig_pool_release(p, array=
[i]))
-        {
-            break;
-        }
-        msg(M_INFO, "Succe=
eded");
-    }
-
-    CLEAR(array);
-
-    msg(M_INFO | M_NOPREFIX, "******=
********** 3");
-    for (i =3D 0; i < (int)SIZE(array); ++i)
-    {
-     =
   char *cn;
-        ifconfig_pool_handle h;
-        in_addr_t local, rem=
ote;
-        char buf[256];
-        snprintf(buf, sizeof(buf), "common-na=
me-%d", i + 24);
-#ifdef DUP_CN
-        cn =3D NULL;
-#else
-        cn =
=3D buf;
-#endif
-        h =3D ifconfig_pool_acquire(p, &local, &remote, N=
ULL, cn);
-        if (h < 0)
-        {
-            break;
-        }
-  =
      msg(M_INFO | M_NOPREFIX, "IFCONFIG_POOL TEST pass 3: l=3D%s r=3D%s cn=
=3D%s",
-            print_in_addr_t(local, 0, &gc), print_in_addr_t(remote=
, 0, &gc), cn ? cn : "[NULL]");
-        array[i] =3D h;
-    }
-
-    ifco=
nfig_pool_free(p);
-    gc_free(&gc);
-}
-
-#endif /* ifdef IFCONFIG_POOL_T=
EST */
diff --git a/src/openvpn/pool=2Eh b/src/openvpn/pool=2Eh
index e2d3f=
82=2E=2Ee16bd8c 100644
--- a/src/openvpn/pool=2Eh
+++ b/src/openvpn/pool=2E=
h
@@ -23,8 +23,6 @@
 #ifndef POOL_H
 #define POOL_H
 
-/*#define IFCONFIG_P=
OOL_TEST*/
-
 #include "basic=2Eh"
 #include "status=2Eh"
 
@@ -96,9 +94,4 =
@@
 
 void ifconfig_pool_write(struct ifconfig_pool_persist *persist, const=
 struct ifconfig_pool *pool);
 
-#ifdef IFCONFIG_POOL_TEST
-void ifconfig_p=
ool_test(in_addr_t start, in_addr_t end);
-
-#endif
-
 #endif /* ifndef POO=
L_H */
diff --git a/tests/unit_tests/openvpn/Makefile=2Eam b/tests/unit_tes=
ts/openvpn/Makefile=2Eam
index de498d2=2E=2E785c4b3 100644
--- a/tests/unit=
_tests/openvpn/Makefile=2Eam
+++ b/tests/unit_tests/openvpn/Makefile=2Eam
@=
@ -17,6 +17,7 @@
 	options_parse_testdriver \
 	packet_id_testdriver \
 	pk=
t_testdriver \
+	pool_testdriver \
 	provider_testdriver \
 	push_update_ms=
g_testdriver \
 	socket_testdriver \
@@ -442,6 +443,24 @@
 	$(top_srcdir)/s=
rc/openvpn/list=2Ec \
 	$(top_srcdir)/src/openvpn/ssl_util=2Ec
 
+pool_test=
driver_CFLAGS  =3D \
+	-I$(top_srcdir)/include -I$(top_srcdir)/src/compat -=
I$(top_srcdir)/src/openvpn \
+	@TEST_CFLAGS@
+pool_testdriver_LDFLAGS =3D @=
TEST_LDFLAGS@ $(SOCKETS_LIBS)
+pool_testdriver_SOURCES =3D test_pool=2Ec \
=
+	mock_msg=2Ec mock_msg=2Eh test_common=2Eh \
+	mock_get_random=2Ec \
+	$(t=
op_srcdir)/src/compat/compat-strlcpy=2Ec \
+	$(top_srcdir)/src/openvpn/buff=
er=2Ec \
+	$(top_srcdir)/src/openvpn/fdmisc=2Ec \
+	$(top_srcdir)/src/openv=
pn/interval=2Ec \
+	$(top_srcdir)/src/openvpn/otime=2Ec \
+	$(top_srcdir)/s=
rc/openvpn/platform=2Ec \
+	$(top_srcdir)/src/openvpn/pool=2Ec \
+	$(top_sr=
cdir)/src/openvpn/socket_util=2Ec \
+	$(top_srcdir)/src/openvpn/status=2Ec =
\
+	$(top_srcdir)/src/openvpn/win32-util=2Ec
+
 socket_testdriver_CFLAGS  =
=3D \
 	-I$(top_srcdir)/include -I$(top_srcdir)/src/compat -I$(top_srcdir)/=
src/openvpn \
 	-DSOURCEDIR=3D\"$(top_srcdir)\" @TEST_CFLAGS@
diff --git a/=
tests/unit_tests/openvpn/test_pool=2Ec b/tests/unit_tests/openvpn/test_pool=
=2Ec
new file mode 100644
index 0000000=2E=2E23083b6
--- /dev/null
+++ b/te=
sts/unit_tests/openvpn/test_pool=2Ec
@@ -0,0 +1,1141 @@
+/*
+ *  OpenVPN --=
 An application to securely tunnel IP networks
+ *             over a singl=
e UDP port, with support for SSL/TLS-based
+ *             session authenti=
cation and key exchange,
+ *             packet encryption, packet authenti=
cation, and
+ *             packet compression=2E
+ *
+ *  Copyright (C) 20=
26 OpenVPN Inc <sales@openvpn=2Enet>
+ *
+ *  This program is free software=
; you can redistribute it and/or modify
+ *  it under the terms of the GNU =
General Public License version 2
+ *  as published by the Free Software Fou=
ndation=2E
+ *
+ *  This program is distributed in the hope that it will be=
 useful,
+ *  but WITHOUT ANY WARRANTY; without even the implied warranty o=
f
+ *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE=2E  See the
+ * =
 GNU General Public License for more details=2E
+ *
+ *  You should have re=
ceived a copy of the GNU General Public License along
+ *  with this progra=
m; if not, see <https://www=2Egnu=2Eorg/licenses/>=2E
+ */
+
+#ifdef HAVE_C=
ONFIG_H
+#include "config=2Eh"
+#endif
+
+#include "syshead=2Eh"
+
+#includ=
e <stdio=2Eh>
+#include <stdlib=2Eh>
+#include <stdarg=2Eh>
+#include <stri=
ng=2Eh>
+#include <setjmp=2Eh>
+#include <cmocka=2Eh>
+
+#include "pool=2Eh=
"
+#include "buffer=2Eh"
+#include "otime=2Eh"
+#include "platform=2Eh"
+#i=
nclude "resolve=2Eh"
+#include "status=2Eh"
+#include "env_set=2Eh"
+
+#inc=
lude "test_common=2Eh"
+#include "mock_msg=2Eh"
+
+/*
+ * Stubs for the nam=
e resolution functions used by ifconfig_pool_read()=2E
+ * The pool file on=
ly ever contains numeric addresses, so a simple
+ * inet_pton() based repla=
cement is sufficient and avoids pulling in
+ * resolve=2Ec with all its dep=
endencies=2E
+ */
+in_addr_t
+getaddr(unsigned int flags, const char *hostn=
ame, int resolve_retry_seconds, bool *succeeded,
+        struct signal_inf=
o *sig_info)
+{
+    struct in_addr addr;
+    if (inet_pton(AF_INET, hostn=
ame, &addr) !=3D 1)
+    {
+        if (succeeded)
+        {
+            =
*succeeded =3D false;
+        }
+        return 0;
+    }
+    if (succeed=
ed)
+    {
+        *succeeded =3D true;
+    }
+    return (flags & GETADD=
R_HOST_ORDER) ? ntohl(addr=2Es_addr) : addr=2Es_addr;
+}
+
+bool
+get_ipv6_=
addr(const char *hostname, struct in6_addr *network, unsigned int *netbits,=

+              msglvl_t msglevel)
+{
+    /* like the real function, allow=
 NULL to only validate the address */
+    struct in6_addr addr;
+    if (i=
net_pton(AF_INET6, hostname, &addr) !=3D 1)
+    {
+        return false;
+=
    }
+    if (network)
+    {
+        *network =3D addr;
+    }
+    retu=
rn true;
+}
+
+/* used by socket_util=2Ec, but not by the code under test *=
/
+void
+setenv_str(struct env_set *es, const char *name, const char *value=
)
+{
+    assert_true(0);
+}
+
+void
+setenv_int(struct env_set *es, const =
char *name, int value)
+{
+    assert_true(0);
+}
+
+#define IP4(a, b, c, d=
) ((in_addr_t)(((a) << 24) | ((b) << 16) | ((c) << 8) | (d)))
+
+static str=
uct in6_addr
+ip6(const char *str)
+{
+    struct in6_addr a;
+    assert_i=
nt_equal(inet_pton(AF_INET6, str, &a), 1);
+    return a;
+}
+
+static void=

+assert_ip6_equal(const struct in6_addr a, const char *expected)
+{
+    s=
truct in6_addr e =3D ip6(expected);
+    if (memcmp(&a, &e, sizeof(a)) !=3D=
 0)
+    {
+        char buf[INET6_ADDRSTRLEN];
+        inet_ntop(AF_INET6=
, &a, buf, sizeof(buf));
+        fail_msg("IPv6 address mismatch: got %s, =
expected %s", buf, expected);
+    }
+}
+
+static const struct in6_addr no_=
ipv6 =3D IN6ADDR_ANY_INIT;
+
+static struct ifconfig_pool *
+pool_v4(enum p=
ool_type type, in_addr_t start, in_addr_t end, bool duplicate_cn)
+{
+    r=
eturn ifconfig_pool_init(true, type, start, end, duplicate_cn, false, no_ip=
v6, 0);
+}
+
+static struct ifconfig_pool *
+pool_v6(const char *base, int =
netbits)
+{
+    return ifconfig_pool_init(false, IFCONFIG_POOL_INDIV, 0, 0=
, false, true, ip6(base), netbits);
+}
+
+/* ------------------------------=
---------------------------------------- */
+/* ifconfig_pool_verify_range =
                                            */
+/* ------------------------=
---------------------------------------------- */
+
+static void
+test_veri=
fy_range(void **state)
+{
+    const in_addr_t start =3D IP4(10, 1, 0, 0);
=
+
+    assert_true(ifconfig_pool_verify_range(M_WARN, start, start));
+    =
assert_true(ifconfig_pool_verify_range(M_WARN, start, start + 100));
+    a=
ssert_true(ifconfig_pool_verify_range(M_WARN, start, start + IFCONFIG_POOL_=
MAX - 1));
+
+    assert_false(ifconfig_pool_verify_range(M_WARN, start, st=
art + IFCONFIG_POOL_MAX));
+    assert_non_null(strstr(mock_msg_buf, "too l=
arge"));
+
+    /* start > end, this also triggers the "too large" check si=
nce
+     * end - start wraps around */
+    assert_false(ifconfig_pool_ver=
ify_range(M_WARN, start + 1, start));
+}
+
+/* ----------------------------=
------------------------------------------ */
+/* ifconfig_pool_init       =
                                              */
+/* ----------------------=
------------------------------------------------ */
+
+static void
+test_in=
it_30net(void **state)
+{
+    /* the classic example: 10=2E1=2E0=2E4 - 10=
=2E1=2E0=2E255 */
+    struct ifconfig_pool *p =3D pool_v4(IFCONFIG_POOL_30=
NET, IP4(10, 1, 0, 4), IP4(10, 1, 0, 255),
+                               =
       false);
+    assert_true(p->ipv4=2Eenabled);
+    assert_false(p->ip=
v6=2Eenabled);
+    assert_int_equal(p->ipv4=2Etype, IFCONFIG_POOL_30NET);
=
+    assert_int_equal(p->ipv4=2Ebase, IP4(10, 1, 0, 4));
+    assert_int_eq=
ual(p->size, 63);
+    assert_false(p->duplicate_cn);
+    ifconfig_pool_fr=
ee(p);
+
+    /* start and end not aligned to /30 boundaries */
+    p =3D =
pool_v4(IFCONFIG_POOL_30NET, IP4(10, 1, 0, 6), IP4(10, 1, 0, 13), true);
+ =
   assert_int_equal(p->ipv4=2Ebase, IP4(10, 1, 0, 4));
+    /* 10=2E1=2E0=
=2E4/30, =2E8/30, =2E12/30 */
+    assert_int_equal(p->size, 3);
+    asser=
t_true(p->duplicate_cn);
+    ifconfig_pool_free(p);
+
+    /* smallest pos=
sible pool: two /30 */
+    p =3D pool_v4(IFCONFIG_POOL_30NET, IP4(10, 1, 0=
, 0), IP4(10, 1, 0, 7), false);
+    assert_int_equal(p->size, 2);
+    ifc=
onfig_pool_free(p);
+}
+
+static void
+test_init_indiv(void **state)
+{
+  =
  struct ifconfig_pool *p =3D pool_v4(IFCONFIG_POOL_INDIV, IP4(10, 1, 0, 6)=
, IP4(10, 1, 0, 13),
+                                      false);
+    as=
sert_int_equal(p->ipv4=2Etype, IFCONFIG_POOL_INDIV);
+    assert_int_equal(=
p->ipv4=2Ebase, IP4(10, 1, 0, 6));
+    assert_int_equal(p->size, 8);
+    =
ifconfig_pool_free(p);
+
+    /* maximum size */
+    p =3D pool_v4(IFCONFI=
G_POOL_INDIV, IP4(10, 1, 0, 0), IP4(10, 1, 0, 0) + IFCONFIG_POOL_MAX - 1,
+=
                false);
+    assert_int_equal(p->size, IFCONFIG_POOL_MAX);
=
+    ifconfig_pool_free(p);
+}
+
+/* NOTE: expect_assert_failure() does not=
 work with MSVC=2E It catches the ASSERT
+ * by longjmp()ing out of assert_=
failed(), and MSVC's longjmp() unwinds the
+ * intervening frames through R=
tlUnwindEx() instead of just restoring the
+ * registers, which faults=2E *=
/
+#ifndef _MSC_VER
+static void
+test_init_invalid_range(void **state)
+{
=
+    /* start > end */
+    expect_assert_failure(pool_v4(IFCONFIG_POOL_IND=
IV, IP4(10, 1, 0, 10), IP4(10, 1, 0, 1), false));
+    /* too large */
+   =
 expect_assert_failure(pool_v4(IFCONFIG_POOL_INDIV, IP4(10, 1, 0, 0),
+    =
                              IP4(10, 1, 0, 0) + IFCONFIG_POOL_MAX, false))=
;
+}
+#endif /* ifndef _MSC_VER */
+
+static void
+test_init_ipv6(void **st=
ate)
+{
+    /* base with host part zero gets incremented to avoid ::0 */
+=
    struct ifconfig_pool *p =3D pool_v6("2001:db8::", 64);
+    assert_fals=
e(p->ipv4=2Eenabled);
+    assert_true(p->ipv6=2Eenabled);
+    assert_ip6_=
equal(p->ipv6=2Ebase, "2001:db8::1");
+    assert_int_equal(p->size, IFCONF=
IG_POOL_MAX);
+    ifconfig_pool_free(p);
+
+    /* base not at the start o=
f the subnet is used as-is */
+    p =3D pool_v6("2001:db8::1000", 64);
+  =
  assert_ip6_equal(p->ipv6=2Ebase, "2001:db8::1000");
+    assert_int_equal=
(p->size, IFCONFIG_POOL_MAX);
+    ifconfig_pool_free(p);
+
+    /* small n=
etworks: size is limited by the end of the network */
+    p =3D pool_v6("2=
001:db8::", 124);
+    assert_ip6_equal(p->ipv6=2Ebase, "2001:db8::1");
+  =
  assert_int_equal(p->size, 15);
+    ifconfig_pool_free(p);
+
+    p =3D p=
ool_v6("2001:db8::8", 124);
+    assert_ip6_equal(p->ipv6=2Ebase, "2001:db8=
::8");
+    assert_int_equal(p->size, 8);
+    ifconfig_pool_free(p);
+
+  =
  /* network bits inside the last 32 bits must be ignored when computing
+ =
    * the offset into the network=2E 2001:db8::1:0/112 has host part 0 */
+=
    p =3D pool_v6("2001:db8::1:0", 112);
+    assert_ip6_equal(p->ipv6=2Eba=
se, "2001:db8::1:1");
+    assert_int_equal(p->size, 65535);
+    ifconfig_=
pool_free(p);
+
+    p =3D pool_v6("2001:db8::ffff:fff0", 124);
+    assert=
_ip6_equal(p->ipv6=2Ebase, "2001:db8::ffff:fff1");
+    assert_int_equal(p-=
>size, 15);
+    ifconfig_pool_free(p);
+
+    /* netbits < 112: always the=
 maximum size */
+    p =3D pool_v6("2001:db8::ffff:fff0", 96);
+    assert=
_ip6_equal(p->ipv6=2Ebase, "2001:db8::ffff:fff0");
+    assert_int_equal(p-=
>size, IFCONFIG_POOL_MAX);
+    ifconfig_pool_free(p);
+
+    /* smallest p=
ossible pool */
+    p =3D pool_v6("2001:db8::", 126);
+    assert_int_equa=
l(p->size, 3);
+    ifconfig_pool_free(p);
+    p =3D pool_v6("2001:db8::1"=
, 126);
+    assert_ip6_equal(p->ipv6=2Ebase, "2001:db8::1");
+    assert_i=
nt_equal(p->size, 3);
+    ifconfig_pool_free(p);
+}
+
+static void
+test_i=
nit_dual_stack(void **state)
+{
+    /* the pool size notice is M_INFO */
+=
    mock_set_debug_level(1);
+
+    /* IPv4 pool smaller: IPv4 pool size wi=
ns */
+    struct ifconfig_pool *p =3D
+        ifconfig_pool_init(true, IF=
CONFIG_POOL_30NET, IP4(10, 1, 0, 4), IP4(10, 1, 0, 255), false,
+          =
                 true, ip6("2001:db8::"), 64);
+    assert_true(p->ipv4=2Ee=
nabled);
+    assert_true(p->ipv6=2Eenabled);
+    assert_int_equal(p->size=
, 63);
+    assert_non_null(strstr(mock_msg_buf, "IPv4 pool size limits"));=

+    ifconfig_pool_free(p);
+
+    /* IPv6 pool smaller: IPv6 pool size wi=
ns, warning is printed */
+    p =3D ifconfig_pool_init(true, IFCONFIG_POOL=
_INDIV, IP4(10, 1, 0, 1), IP4(10, 1, 0, 100), false,
+                     =
      true, ip6("2001:db8::"), 124);
+    assert_int_equal(p->size, 15);
+ =
   assert_non_null(strstr(mock_msg_buf, "IPv6 pool size limits"));
+    ifc=
onfig_pool_free(p);
+
+    /* equal size: no message about the pool size */=

+    CLEAR(mock_msg_buf);
+    p =3D ifconfig_pool_init(true, IFCONFIG_POO=
L_INDIV, IP4(10, 1, 0, 1), IP4(10, 1, 0, 15), false,
+                     =
      true, ip6("2001:db8::"), 124);
+    assert_int_equal(p->size, 15);
+ =
   assert_null(strstr(mock_msg_buf, "pool size limits"));
+    ifconfig_poo=
l_free(p);
+
+    mock_set_debug_level(0);
+}
+
+static void
+test_free_nul=
l(void **state)
+{
+    ifconfig_pool_free(NULL);
+}
+
+/* ----------------=
------------------------------------------------------ */
+/* ifconfig_pool=
_acquire / ifconfig_pool_release                          */
+/* ----------=
------------------------------------------------------------ */
+
+static v=
oid
+test_acquire_30net(void **state)
+{
+    struct ifconfig_pool *p =3D p=
ool_v4(IFCONFIG_POOL_30NET, IP4(10, 1, 0, 4), IP4(10, 1, 0, 255),
+        =
                              true);
+    assert_int_equal(p->size, 63);
+
=
+    for (int i =3D 0; i < p->size; i++)
+    {
+        in_addr_t local =
=3D 0, remote =3D 0;
+        ifconfig_pool_handle h =3D ifconfig_pool_acqu=
ire(p, &local, &remote, NULL, NULL);
+        assert_int_equal(h, i);
+    =
    assert_true(p->list[h]=2Ein_use);
+        assert_null(p->list[h]=2Ecom=
mon_name);
+        in_addr_t b =3D IP4(10, 1, 0, 4) + 4 * (in_addr_t)i;
+ =
       assert_int_equal(local, b + 1);
+        assert_int_equal(remote, b =
+ 2);
+    }
+
+    /* pool exhausted */
+    in_addr_t local =3D 0x1234567=
8, remote =3D 0x12345678;
+    assert_int_equal(ifconfig_pool_acquire(p, &l=
ocal, &remote, NULL, NULL), -1);
+    /* output is not touched */
+    asse=
rt_int_equal(local, 0x12345678);
+    assert_int_equal(remote, 0x12345678);=

+
+    ifconfig_pool_free(p);
+}
+
+static void
+test_acquire_indiv(void *=
*state)
+{
+    struct ifconfig_pool *p =3D pool_v4(IFCONFIG_POOL_INDIV, IP=
4(10, 1, 0, 10), IP4(10, 1, 0, 19),
+                                      =
true);
+    assert_int_equal(p->size, 10);
+
+    for (int i =3D 0; i < p->=
size; i++)
+    {
+        in_addr_t local =3D 0xffffffff, remote =3D 0;
+ =
       ifconfig_pool_handle h =3D ifconfig_pool_acquire(p, &local, &remote,=
 NULL, NULL);
+        assert_int_equal(h, i);
+        assert_true(p->list=
[h]=2Ein_use);
+        assert_null(p->list[h]=2Ecommon_name);
+        ass=
ert_int_equal(local, 0);
+        assert_int_equal(remote, IP4(10, 1, 0, 10=
) + (in_addr_t)i);
+    }
+
+    /* pool exhausted */
+    in_addr_t local =
=3D 0x12345678, remote =3D 0x12345678;
+    assert_int_equal(ifconfig_pool_=
acquire(p, &local, &remote, NULL, NULL), -1);
+    /* output is not touched=
 */
+    assert_int_equal(local, 0x12345678);
+    assert_int_equal(remote,=
 0x12345678);
+
+    ifconfig_pool_free(p);
+}
+
+static void
+test_acquire=
_null_outputs(void **state)
+{
+    struct ifconfig_pool *p =3D
+        if=
config_pool_init(true, IFCONFIG_POOL_INDIV, IP4(10, 1, 0, 10), IP4(10, 1, 0=
, 19), false,
+                           true, ip6("2001:db8::"), 64);
+
+=
    /* local without remote: IPv4 output is skipped */
+    in_addr_t local=
 =3D 0x12345678;
+    ifconfig_pool_handle h =3D ifconfig_pool_acquire(p, &=
local, NULL, NULL, "cn1");
+    assert_int_equal(h, 0);
+    assert_true(p-=
>list[h]=2Ein_use);
+    assert_string_equal(p->list[h]=2Ecommon_name, "cn1=
");
+    assert_int_equal(local, 0x12345678);
+
+    /* nothing requested a=
t all still allocates a slot */
+    h =3D ifconfig_pool_acquire(p, NULL, N=
ULL, NULL, "cn2");
+    assert_int_equal(h, 1);
+    assert_true(p->list[h]=
=2Ein_use);
+    assert_string_equal(p->list[h]=2Ecommon_name, "cn2");
+
+ =
   ifconfig_pool_free(p);
+}
+
+static void
+test_acquire_ipv6(void **state=
)
+{
+    struct ifconfig_pool *p =3D pool_v6("2001:db8::fffe", 64);
+
+   =
 in_addr_t local =3D 0x12345678, remote =3D 0x12345678;
+    struct in6_add=
r r6;
+
+    ifconfig_pool_handle h =3D ifconfig_pool_acquire(p, &local, &r=
emote, &r6, NULL);
+    assert_int_equal(h, 0);
+    assert_true(p->list[h]=
=2Ein_use);
+    assert_null(p->list[h]=2Ecommon_name);
+    assert_ip6_equ=
al(r6, "2001:db8::fffe");
+    /* no IPv4 pool: IPv4 output untouched */
+ =
   assert_int_equal(local, 0x12345678);
+    assert_int_equal(remote, 0x123=
45678);
+
+    h =3D ifconfig_pool_acquire(p, NULL, NULL, &r6, NULL);
+    =
assert_int_equal(h, 1);
+    assert_true(p->list[h]=2Ein_use);
+    assert_=
null(p->list[h]=2Ecommon_name);
+    assert_ip6_equal(r6, "2001:db8::ffff")=
;
+
+    /* carries over into the next 16 bit group */
+    h =3D ifconfig_=
pool_acquire(p, NULL, NULL, &r6, NULL);
+    assert_int_equal(h, 2);
+    a=
ssert_true(p->list[h]=2Ein_use);
+    assert_null(p->list[h]=2Ecommon_name)=
;
+    assert_ip6_equal(r6, "2001:db8::1:0");
+
+    ifconfig_pool_free(p);=

+}
+
+static void
+test_acquire_dual_stack(void **state)
+{
+    struct if=
config_pool *p =3D
+        ifconfig_pool_init(true, IFCONFIG_POOL_30NET, I=
P4(10, 8, 0, 4), IP4(10, 8, 0, 255), false,
+                           tru=
e, ip6("2001:db8::"), 64);
+
+    for (int i =3D 0; i < 5; i++)
+    {
+   =
     char cn[32];
+        snprintf(cn, sizeof(cn), "client%d", i);
+      =
  in_addr_t local, remote;
+        struct in6_addr r6;
+        ifconfig_p=
ool_handle h =3D ifconfig_pool_acquire(p, &local, &remote, &r6, cn);
+     =
   assert_int_equal(h, i);
+        assert_true(p->list[h]=2Ein_use);
+    =
    /* the pool keeps its own copy of the common name */
+        assert_st=
ring_equal(p->list[h]=2Ecommon_name, cn);
+        assert_ptr_not_equal(p->=
list[h]=2Ecommon_name, cn);
+        assert_int_equal(local, IP4(10, 8, 0, =
5) + 4 * (in_addr_t)i);
+        assert_int_equal(remote, IP4(10, 8, 0, 6) =
+ 4 * (in_addr_t)i);
+
+        char expected6[64];
+        snprintf(expec=
ted6, sizeof(expected6), "2001:db8::%x", i + 1);
+        assert_ip6_equal(=
r6, expected6);
+    }
+
+    ifconfig_pool_free(p);
+}
+
+static void
+tes=
t_release_invalid(void **state)
+{
+    struct ifconfig_pool *p =3D pool_v4=
(IFCONFIG_POOL_INDIV, IP4(10, 1, 0, 1), IP4(10, 1, 0, 4),
+                =
                      false);
+
+    assert_false(ifconfig_pool_release(NUL=
L, 0, true));
+    assert_false(ifconfig_pool_release(p, -1, true));
+    a=
ssert_false(ifconfig_pool_release(p, p->size, true));
+    assert_false(ifc=
onfig_pool_release(p, p->size + 1000, false));
+
+    /* releasing a slot t=
hat is not in use is harmless */
+    assert_true(ifconfig_pool_release(p, =
0, true));
+    assert_false(p->list[0]=2Ein_use);
+
+    ifconfig_pool_fre=
e(p);
+}
+
+/*
+ * Fill a pool of 8 slots with clients c0=2E=2Ec7, then rel=
ease slot 5 at time 100
+ * and slot 2 at time 200=2E Slot 5 is now both th=
e slot released earliest and
+ * the slot previously held by "c5", so witho=
ut duplicate_cn both selection
+ * rules pick slot 5 for "c5"=2E With dupli=
cate_cn the first free slot (2) is
+ * taken regardless of release time and=
 common name=2E
+ */
+static void
+check_release_order(bool duplicate_cn)
+=
{
+    struct ifconfig_pool *p =3D pool_v4(IFCONFIG_POOL_INDIV, IP4(10, 1, =
0, 1), IP4(10, 1, 0, 8),
+                                      duplicate_c=
n);
+
+    for (int i =3D 0; i < 8; i++)
+    {
+        char cn[32];
+    =
    snprintf(cn, sizeof(cn), "c%d", i);
+        assert_int_equal(ifconfig_=
pool_acquire(p, NULL, NULL, NULL, cn), i);
+    }
+    assert_int_equal(ifc=
onfig_pool_acquire(p, NULL, NULL, NULL, "other"), -1);
+
+    now =3D 100;
=
+    assert_true(ifconfig_pool_release(p, 5, false));
+    now =3D 200;
+  =
  assert_true(ifconfig_pool_release(p, 2, false));
+    assert_false(p->lis=
t[2]=2Ein_use);
+    assert_false(p->list[5]=2Ein_use);
+
+    const int fi=
rst =3D duplicate_cn ? 2 : 5;
+    const int second =3D duplicate_cn ? 5 : =
2;
+
+    assert_int_equal(ifconfig_pool_acquire(p, NULL, NULL, NULL, "c5")=
, first);
+    assert_string_equal(p->list[first]=2Ecommon_name, "c5");
+  =
  assert_int_equal(ifconfig_pool_acquire(p, NULL, NULL, NULL, "other"), sec=
ond);
+    assert_string_equal(p->list[second]=2Ecommon_name, "other");
+  =
  assert_int_equal(ifconfig_pool_acquire(p, NULL, NULL, NULL, NULL), -1);
+=

+    ifconfig_pool_free(p);
+}
+
+static void
+test_release_duplicate_cn(v=
oid **state)
+{
+    /* in duplicate_cn mode, the first free slot is always=
 taken */
+    check_release_order(true);
+    /* without it, the same scen=
ario returns the client's old slot */
+    check_release_order(false);
+
+ =
   /* in duplicate_cn mode, one common name can hold every slot */
+    str=
uct ifconfig_pool *p =3D pool_v4(IFCONFIG_POOL_INDIV, IP4(10, 1, 0, 1), IP4=
(10, 1, 0, 8),
+                                      true);
+    for (int =
i =3D 0; i < 8; i++)
+    {
+        assert_int_equal(ifconfig_pool_acquire=
(p, NULL, NULL, NULL, "same"), i);
+        assert_true(p->list[i]=2Ein_use=
);
+        assert_string_equal(p->list[i]=2Ecommon_name, "same");
+    }
+=
    assert_int_equal(ifconfig_pool_acquire(p, NULL, NULL, NULL, "same"), -1=
);
+    ifconfig_pool_free(p);
+}
+
+static void
+test_release_soft_sticky(=
void **state)
+{
+    struct ifconfig_pool *p =3D pool_v4(IFCONFIG_POOL_30N=
ET, IP4(10, 1, 0, 0), IP4(10, 1, 0, 31),
+                                 =
     false);
+    assert_int_equal(p->size, 8);
+
+    now =3D 1000;
+    a=
ssert_int_equal(ifconfig_pool_acquire(p, NULL, NULL, NULL, "alice"), 0);
+ =
   assert_int_equal(ifconfig_pool_acquire(p, NULL, NULL, NULL, "bob"), 1);
=
+    assert_int_equal(ifconfig_pool_acquire(p, NULL, NULL, NULL, "carol"), =
2);
+
+    /* soft release keeps the common name and records the release ti=
me */
+    assert_true(ifconfig_pool_release(p, 1, false));
+    assert_fal=
se(p->list[1]=2Ein_use);
+    assert_string_equal(p->list[1]=2Ecommon_name,=
 "bob");
+    assert_int_equal(p->list[1]=2Elast_release, 1000);
+
+    /* =
a different client prefers never used slots over released ones */
+    asse=
rt_int_equal(ifconfig_pool_acquire(p, NULL, NULL, NULL, "dave"), 3);
+
+   =
 /* the returning client gets its old address back */
+    in_addr_t local,=
 remote;
+    assert_int_equal(ifconfig_pool_acquire(p, &local, &remote, NU=
LL, "bob"), 1);
+    assert_int_equal(local, IP4(10, 1, 0, 5));
+    assert=
_int_equal(remote, IP4(10, 1, 0, 6));
+    assert_true(p->list[1]=2Ein_use)=
;
+    assert_string_equal(p->list[1]=2Ecommon_name, "bob");
+    assert_in=
t_equal(p->list[1]=2Elast_release, 0);
+
+    /* a client without a common =
name never matches a previous allocation */
+    assert_true(ifconfig_pool_=
release(p, 2, false));
+    assert_int_equal(ifconfig_pool_acquire(p, NULL,=
 NULL, NULL, NULL), 4);
+
+    ifconfig_pool_free(p);
+}
+
+static void
+te=
st_release_hard(void **state)
+{
+    struct ifconfig_pool *p =3D pool_v4(I=
FCONFIG_POOL_INDIV, IP4(10, 1, 0, 1), IP4(10, 1, 0, 4),
+                  =
                    false);
+
+    now =3D 2000;
+    assert_int_equal(ifco=
nfig_pool_acquire(p, NULL, NULL, NULL, "placeholder"), 0);
+    assert_int_=
equal(ifconfig_pool_acquire(p, NULL, NULL, NULL, "alice"), 1);
+    assert_=
int_equal(ifconfig_pool_acquire(p, NULL, NULL, NULL, "bob"), 2);
+    asser=
t_int_equal(ifconfig_pool_acquire(p, NULL, NULL, NULL, "carol"), 3);
+
+   =
 /* hard release forgets the client */
+    assert_true(ifconfig_pool_relea=
se(p, 1, true));
+    assert_false(p->list[1]=2Ein_use);
+    assert_null(p=
->list[1]=2Ecommon_name);
+    assert_int_equal(p->list[1]=2Elast_release, =
0);
+
+    /* free slot 0 with release time 0 as well, so it ties with alic=
e's old
+     * slot and wins by its lower index */
+    assert_true(ifconf=
ig_pool_release(p, 0, true));
+
+    /* soft release keeps the name */
+   =
 assert_true(ifconfig_pool_release(p, 2, false));
+    assert_string_equal(=
p->list[2]=2Ecommon_name, "bob");
+
+    /* "alice" is not remembered anymo=
re: she gets the first of the slots
+     * released earliest (0), not her =
old slot (1) */
+    assert_int_equal(ifconfig_pool_acquire(p, NULL, NULL, =
NULL, "alice"), 0);
+    /* "bob" is still remembered and gets his old slot=
, even though slot 1
+     * was released earlier */
+    assert_int_equal(=
ifconfig_pool_acquire(p, NULL, NULL, NULL, "bob"), 2);
+    /* alice's old =
slot is free for anyone */
+    assert_int_equal(ifconfig_pool_acquire(p, N=
ULL, NULL, NULL, "dave"), 1);
+    assert_int_equal(ifconfig_pool_acquire(p=
, NULL, NULL, NULL, "erin"), -1);
+
+    ifconfig_pool_free(p);
+}
+
+stati=
c void
+test_release_lru(void **state)
+{
+    struct ifconfig_pool *p =3D =
pool_v4(IFCONFIG_POOL_INDIV, IP4(10, 1, 0, 1), IP4(10, 1, 0, 4),
+         =
                             false);
+
+    for (int i =3D 0; i < 4; i++)
+=
    {
+        char cn[32];
+        snprintf(cn, sizeof(cn), "c%d", i);
+ =
       assert_int_equal(ifconfig_pool_acquire(p, NULL, NULL, NULL, cn), i);=

+    }
+
+    /* release in non-sequential order at increasing times */
+ =
   now =3D 100;
+    ifconfig_pool_release(p, 2, false);
+    now =3D 200;
=
+    ifconfig_pool_release(p, 0, false);
+    now =3D 300;
+    ifconfig_po=
ol_release(p, 3, false);
+
+    /* new clients take over the slot released =
earliest */
+    assert_int_equal(ifconfig_pool_acquire(p, NULL, NULL, NULL=
, "n1"), 2);
+    assert_string_equal(p->list[2]=2Ecommon_name, "n1");
+   =
 /* "c3" still gets its old slot, even though slot 0 was released earlier *=
/
+    assert_int_equal(ifconfig_pool_acquire(p, NULL, NULL, NULL, "c3"), 3=
);
+    /* the next new client gets the remaining slot */
+    assert_int_e=
qual(ifconfig_pool_acquire(p, NULL, NULL, NULL, "n2"), 0);
+    assert_stri=
ng_equal(p->list[0]=2Ecommon_name, "n2");
+    assert_int_equal(ifconfig_po=
ol_acquire(p, NULL, NULL, NULL, "n3"), -1);
+
+    ifconfig_pool_free(p);
+=
}
+
+static void
+test_exhaust_and_refill(void **state)
+{
+    /* the test=
 that used to live in ifconfig_pool_test() */
+    struct ifconfig_pool *p =
=3D pool_v4(IFCONFIG_POOL_30NET, IP4(10, 1, 0, 4), IP4(10, 1, 0, 255),
+   =
                                   true);
+    ifconfig_pool_handle array[2=
56];
+    int count =3D 0;
+    /* range of handles released and reacquired=
, end is exclusive */
+    const int first_released =3D 256 / 16;
+    cons=
t int end_released =3D 256 / 8;
+
+    for (int i =3D 0; i < 256; ++i)
+   =
 {
+        array[i] =3D ifconfig_pool_acquire(p, NULL, NULL, NULL, NULL);
=
+        if (array[i] < 0)
+        {
+            break;
+        }
+     =
   count++;
+    }
+    assert_int_equal(count, p->size);
+
+    for (int i=
 =3D first_released; i < end_released; ++i)
+    {
+        assert_true(ifc=
onfig_pool_release(p, array[i], false));
+    }
+
+    count =3D 0;
+    fo=
r (int i =3D 0; i < 256; ++i)
+    {
+        ifconfig_pool_handle h =3D if=
config_pool_acquire(p, NULL, NULL, NULL, NULL);
+        if (h < 0)
+      =
  {
+            break;
+        }
+        assert_int_equal(h, first_relea=
sed + i);
+        count++;
+    }
+    assert_int_equal(count, end_release=
d - first_released);
+
+    ifconfig_pool_free(p);
+}
+
+/* ---------------=
------------------------------------------------------- */
+/* persistence:=
 ifconfig_pool_read / ifconfig_pool_write                  */
+/* ---------=
------------------------------------------------------------- */
+
+struct =
persist_state
+{
+    struct gc_arena gc;
+    const char *filename;
+};
+
=
+static int
+persist_setup(void **state)
+{
+    struct persist_state *s =
=3D calloc(1, sizeof(*s));
+    assert_non_null(s);
+    s->gc =3D gc_new()=
;
+    s->filename =3D platform_create_temp_file(platform_get_tmp_dir(), "p=
ool", &s->gc);
+    assert_non_null(s->filename);
+    *state =3D s;
+    r=
eturn 0;
+}
+
+static int
+persist_teardown(void **state)
+{
+    struct pe=
rsist_state *s =3D *state;
+    platform_unlink(s->filename);
+    gc_free(=
&s->gc);
+    free(s);
+    return 0;
+}
+
+static void
+write_file(const c=
har *filename, const char *content)
+{
+    FILE *f =3D platform_fopen(file=
name, "wb");
+    assert_non_null(f);
+    assert_int_equal(fwrite(content,=
 1, strlen(content), f), strlen(content));
+    int ret =3D fclose(f);
+   =
 assert_int_equal(ret, 0);
+}
+
+static char *
+read_file(const char *filen=
ame)
+{
+    /* text mode: status files are written in text mode as well, w=
hich uses
+     * CRLF line endings on Windows */
+    FILE *f =3D platform=
_fopen(filename, "r");
+    assert_non_null(f);
+    static char buf[4096];=

+    size_t len =3D fread(buf, 1, sizeof(buf) - 1, f);
+    buf[len] =3D '=
\0';
+    fclose(f);
+    return buf;
+}
+
+static void
+read_pool_file(str=
uct ifconfig_pool *p, const char *filename, int refresh_freq)
+{
+    struc=
t ifconfig_pool_persist *persist =3D ifconfig_pool_persist_init(filename, r=
efresh_freq);
+    assert_non_null(persist);
+    assert_non_null(persist->=
file);
+    assert_int_equal(persist->fixed, refresh_freq <=3D 0);
+    ifc=
onfig_pool_read(persist, p);
+    ifconfig_pool_persist_close(persist);
+}
=
+
+static void
+test_persist_read_v4(void **state)
+{
+    const struct per=
sist_state *s =3D *state;
+    write_file(s->filename, "# a comment\n"
+   =
                         "; another comment\n"
+                           =
 "\n"
+                            "alice,10=2E8=2E0=2E8,\n"
+             =
               "bob,10=2E8=2E0=2E12\r\n"
+                            "caro=
l,10=2E8=2E0=2E17,\n"            /* not a /30 base: rounded down */
+      =
                      "dave,10=2E9=2E0=2E4,\n"              /* out of range=
 */
+                            "erin,not-an-ip,\n"             /* invalid=
 */
+                            "frank\n"                       /* missing=
 IP */
+                            "gina,,\n"                      /* empt=
y IP */
+                            "harry,10=2E8=2E0=2E36,2001:db8::1\n" =
/* IPv6 ignored, no v6 pool */
+                            "ivan,10=2E8=2E=
0=2E252,\n"            /* last /30 of the pool */
+                        =
    "judy,10=2E8=2E1=2E0,\n"              /* first /30 after the pool */
+ =
   );
+
+    struct ifconfig_pool *p =3D pool_v4(IFCONFIG_POOL_30NET, IP4(1=
0, 8, 0, 4), IP4(10, 8, 0, 255),
+                                      fal=
se);
+    read_pool_file(p, s->filename, 600);
+
+    for (int i =3D 0; i <=
 p->size; i++)
+    {
+        assert_false(p->list[i]=2Ein_use);
+        =
assert_false(p->list[i]=2Efixed);
+    }
+    assert_null(p->list[0]=2Ecomm=
on_name);
+    assert_string_equal(p->list[1]=2Ecommon_name, "alice");
+   =
 assert_string_equal(p->list[2]=2Ecommon_name, "bob");
+    assert_string_e=
qual(p->list[3]=2Ecommon_name, "carol");
+    assert_null(p->list[4]=2Ecomm=
on_name);
+    assert_null(p->list[5]=2Ecommon_name);
+    assert_null(p->l=
ist[6]=2Ecommon_name);
+    assert_null(p->list[7]=2Ecommon_name);
+    ass=
ert_string_equal(p->list[8]=2Ecommon_name, "harry");
+    for (int i =3D 9;=
 i < 62; i++)
+    {
+        assert_null(p->list[i]=2Ecommon_name);
+    }=

+    /* the handle is the offset in /30 units, so addresses beyond the fir=
st
+     * pool->size addresses must still be found */
+    assert_int_equa=
l(p->size, 63);
+    assert_non_null(p->list[62]=2Ecommon_name);
+    asser=
t_string_equal(p->list[62]=2Ecommon_name, "ivan");
+
+    /* clients get th=
eir persisted addresses */
+    in_addr_t local, remote;
+    assert_int_eq=
ual(ifconfig_pool_acquire(p, &local, &remote, NULL, "bob"), 2);
+    assert=
_int_equal(remote, IP4(10, 8, 0, 14));
+    assert_int_equal(ifconfig_pool_=
acquire(p, NULL, NULL, NULL, "harry"), 8);
+    assert_int_equal(ifconfig_p=
ool_acquire(p, &local, &remote, NULL, "ivan"), 62);
+    assert_int_equal(r=
emote, IP4(10, 8, 0, 254));
+
+    /* a new client gets a slot not used by =
a persisted client */
+    assert_int_equal(ifconfig_pool_acquire(p, NULL, =
NULL, NULL, "dave"), 0);
+    assert_int_equal(ifconfig_pool_acquire(p, NUL=
L, NULL, NULL, "erin"), 4);
+
+    ifconfig_pool_free(p);
+}
+
+static void=

+test_persist_read_indiv(void **state)
+{
+    const struct persist_state =
*s =3D *state;
+    write_file(s->filename, "alice,10=2E8=2E0=2E100,\n"
+  =
                          "bob,10=2E8=2E0=2E99,\n"   /* before the start */=

+                            "carol,10=2E8=2E0=2E109\n" /* last address */=

+                            "dave,10=2E8=2E0=2E110\n"  /* after the end *=
/
+    );
+
+    struct ifconfig_pool *p =3D pool_v4(IFCONFIG_POOL_INDIV, I=
P4(10, 8, 0, 100),
+                                      IP4(10, 8, 0, 109=
), false);
+    read_pool_file(p, s->filename, 600);
+
+    assert_string_e=
qual(p->list[0]=2Ecommon_name, "alice");
+    assert_string_equal(p->list[9=
]=2Ecommon_name, "carol");
+    for (int i =3D 1; i < 9; i++)
+    {
+     =
   assert_null(p->list[i]=2Ecommon_name);
+    }
+
+    ifconfig_pool_free(=
p);
+}
+
+static void
+test_persist_read_v6(void **state)
+{
+    const str=
uct persist_state *s =3D *state;
+    write_file(s->filename, "alice,,2001:=
db8::1\n"
+                            "bob,,2001:db8::3\n"
+              =
              "carol,,2001:db8:1::4\n" /* different prefix */
+            =
                "dave,,2001:db8::\n"     /* before the base */
+           =
                 "erin,,bogus\n"          /* invalid */
+                  =
          "frank,,2001:db8::10\n"  /* after the end */
+                   =
         "gina,,2001:db8::f\n"    /* last */
+    );
+
+    struct ifconfig=
_pool *p =3D pool_v6("2001:db8::", 124);
+    assert_int_equal(p->size, 15)=
;
+    read_pool_file(p, s->filename, 600);
+
+    assert_string_equal(p->l=
ist[0]=2Ecommon_name, "alice");
+    assert_string_equal(p->list[2]=2Ecommo=
n_name, "bob");
+    assert_string_equal(p->list[14]=2Ecommon_name, "gina")=
;
+    int named =3D 0;
+    for (int i =3D 0; i < p->size; i++)
+    {
+  =
      named +=3D p->list[i]=2Ecommon_name !=3D NULL;
+    }
+    assert_int=
_equal(named, 3);
+
+    struct in6_addr r6;
+    assert_int_equal(ifconfig=
_pool_acquire(p, NULL, NULL, &r6, "bob"), 2);
+    assert_ip6_equal(r6, "20=
01:db8::3");
+
+    ifconfig_pool_free(p);
+}
+
+static void
+test_persist_=
read_dual_stack(void **state)
+{
+    const struct persist_state *s =3D *st=
ate;
+    write_file(s->filename,
+               "alice,10=2E8=2E0=2E4,200=
1:db8::1\n" /* matching offsets */
+               "bob,10=2E8=2E0=2E8,2001=
:db8::5\n"   /* mismatch: IPv4 wins */
+               "carol,10=2E9=2E0=2E=
0,2001:db8::3\n" /* IPv4 out of range: IPv6 used */
+               "dave,b=
ogus,2001:db8::4\n"     /* IPv4 invalid: IPv6 used */
+               "erin=
,,2001:db8::5\n"          /* IPv6 only */
+    );
+
+    struct ifconfig_po=
ol *p =3D
+        ifconfig_pool_init(true, IFCONFIG_POOL_30NET, IP4(10, 8,=
 0, 4), IP4(10, 8, 0, 255), false,
+                           true, ip6("2=
001:db8::"), 64);
+    read_pool_file(p, s->filename, 600);
+
+    assert_s=
tring_equal(p->list[0]=2Ecommon_name, "alice");
+    assert_string_equal(p-=
>list[1]=2Ecommon_name, "bob");
+    assert_string_equal(p->list[2]=2Ecommo=
n_name, "carol");
+    assert_string_equal(p->list[3]=2Ecommon_name, "dave"=
);
+    assert_string_equal(p->list[4]=2Ecommon_name, "erin");
+
+    ifcon=
fig_pool_free(p);
+}
+
+static void
+test_persist_read_duplicate_entries(vo=
id **state)
+{
+    const struct persist_state *s =3D *state;
+    write_fi=
le(s->filename, "alice,10=2E8=2E0=2E1,\n"
+                            "bob=
,10=2E8=2E0=2E1,\n"); /* later entry overwrites earlier */
+
+    struct if=
config_pool *p =3D pool_v4(IFCONFIG_POOL_INDIV, IP4(10, 8, 0, 1), IP4(10, 8=
, 0, 10),
+                                      false);
+    read_pool_fil=
e(p, s->filename, 600);
+    assert_string_equal(p->list[0]=2Ecommon_name, =
"bob");
+    ifconfig_pool_free(p);
+}
+
+static void
+test_persist_read_fi=
xed(void **state)
+{
+    const struct persist_state *s =3D *state;
+    wr=
ite_file(s->filename, "alice,10=2E8=2E0=2E1,\n"
+                          =
  "bob,10=2E8=2E0=2E3,\n");
+
+    struct ifconfig_pool *p =3D pool_v4(IFCO=
NFIG_POOL_INDIV, IP4(10, 8, 0, 1), IP4(10, 8, 0, 4),
+                     =
                 false);
+    /* refresh_freq 0: entries are fixed */
+    =
read_pool_file(p, s->filename, 0);
+
+    assert_true(p->list[0]=2Efixed);
=
+    assert_false(p->list[1]=2Efixed);
+    assert_true(p->list[2]=2Efixed)=
;
+    assert_false(p->list[3]=2Efixed);
+
+    /* other clients never get =
the fixed addresses */
+    assert_int_equal(ifconfig_pool_acquire(p, NULL,=
 NULL, NULL, "x"), 1);
+    assert_int_equal(ifconfig_pool_acquire(p, NULL,=
 NULL, NULL, "y"), 3);
+    assert_int_equal(ifconfig_pool_acquire(p, NULL,=
 NULL, NULL, "z"), -1);
+
+    /* but the owner does */
+    assert_int_equ=
al(ifconfig_pool_acquire(p, NULL, NULL, NULL, "bob"), 2);
+    assert_int_e=
qual(ifconfig_pool_acquire(p, NULL, NULL, NULL, "alice"), 0);
+
+    ifconf=
ig_pool_free(p);
+}
+
+static void
+test_persist_read_missing_file(void **s=
tate)
+{
+    const struct persist_state *s =3D *state;
+    platform_unlin=
k(s->filename);
+
+    struct ifconfig_pool *p =3D pool_v4(IFCONFIG_POOL_IN=
DIV, IP4(10, 8, 0, 1), IP4(10, 8, 0, 4),
+                                 =
     false);
+    /* read only: file cannot be opened */
+    struct ifconf=
ig_pool_persist *persist =3D ifconfig_pool_persist_init(s->filename, 0);
+ =
   assert_non_null(persist);
+    ifconfig_pool_read(persist, p);
+    asse=
rt_false(ifconfig_pool_write_trigger(persist));
+    ifconfig_pool_persist_=
close(persist);
+
+    for (int i =3D 0; i < p->size; i++)
+    {
+        =
assert_null(p->list[i]=2Ecommon_name);
+    }
+
+    /* NULL arguments are =
ignored */
+    ifconfig_pool_read(NULL, p);
+    ifconfig_pool_write(NULL,=
 p);
+    ifconfig_pool_persist_close(NULL);
+
+    ifconfig_pool_free(p);
=
+}
+
+static void
+test_persist_write(void **state)
+{
+    const struct pe=
rsist_state *s =3D *state;
+    platform_unlink(s->filename);
+
+    struct=
 ifconfig_pool *p =3D
+        ifconfig_pool_init(true, IFCONFIG_POOL_30NET=
, IP4(10, 8, 0, 4), IP4(10, 8, 0, 255), false,
+                           =
true, ip6("2001:db8::"), 64);
+    assert_int_equal(ifconfig_pool_acquire(p=
, NULL, NULL, NULL, "alice"), 0);
+    assert_int_equal(ifconfig_pool_acqui=
re(p, NULL, NULL, NULL, NULL), 1);
+    assert_int_equal(ifconfig_pool_acqu=
ire(p, NULL, NULL, NULL, "carol"), 2);
+    assert_int_equal(ifconfig_pool_=
acquire(p, NULL, NULL, NULL, "dave"), 3);
+    /* soft released clients are=
 still written, hard released are not */
+    ifconfig_pool_release(p, 2, f=
alse);
+    ifconfig_pool_release(p, 3, true);
+
+    struct ifconfig_pool_=
persist *persist =3D ifconfig_pool_persist_init(s->filename, 600);
+    ifc=
onfig_pool_write(persist, p);
+    ifconfig_pool_persist_close(persist);
+
=
+    assert_string_equal(read_file(s->filename), "alice,10=2E8=2E0=2E4,2001=
:db8::1\n"
+                                                "carol,10=2E8=
=2E0=2E12,2001:db8::3\n");
+
+    /* round trip */
+    struct ifconfig_poo=
l *p2 =3D
+        ifconfig_pool_init(true, IFCONFIG_POOL_30NET, IP4(10, 8,=
 0, 4), IP4(10, 8, 0, 255), false,
+                           true, ip6("2=
001:db8::"), 64);
+    read_pool_file(p2, s->filename, 600);
+    for (int =
i =3D 0; i < p->size; i++)
+    {
+        if (i =3D=3D 0 || i =3D=3D 2)
+ =
       {
+            assert_string_equal(p2->list[i]=2Ecommon_name, p->lis=
t[i]=2Ecommon_name);
+        }
+        else
+        {
+            asser=
t_null(p2->list[i]=2Ecommon_name);
+        }
+    }
+
+    /* writing agai=
n replaces the old content */
+    ifconfig_pool_release(p, 0, true);
+    =
persist =3D ifconfig_pool_persist_init(s->filename, 600);
+    ifconfig_poo=
l_write(persist, p);
+    ifconfig_pool_persist_close(persist);
+    assert=
_string_equal(read_file(s->filename), "carol,10=2E8=2E0=2E12,2001:db8::3\n"=
);
+
+    ifconfig_pool_free(p2);
+    ifconfig_pool_free(p);
+}
+
+static =
void
+test_persist_write_single_stack(void **state)
+{
+    const struct pe=
rsist_state *s =3D *state;
+
+    struct ifconfig_pool *p =3D pool_v4(IFCON=
FIG_POOL_INDIV, IP4(10, 8, 0, 1), IP4(10, 8, 0, 4),
+                      =
                false);
+    ifconfig_pool_acquire(p, NULL, NULL, NULL, "al=
ice");
+    struct ifconfig_pool_persist *persist =3D ifconfig_pool_persist=
_init(s->filename, 600);
+    ifconfig_pool_write(persist, p);
+    ifconfi=
g_pool_persist_close(persist);
+    assert_string_equal(read_file(s->filena=
me), "alice,10=2E8=2E0=2E1,\n");
+    ifconfig_pool_free(p);
+
+    p =3D p=
ool_v6("2001:db8::100", 64);
+    ifconfig_pool_acquire(p, NULL, NULL, NULL=
, "bob");
+    persist =3D ifconfig_pool_persist_init(s->filename, 600);
+ =
   ifconfig_pool_write(persist, p);
+    ifconfig_pool_persist_close(persis=
t);
+    assert_string_equal(read_file(s->filename), "bob,,2001:db8::100\n"=
);
+    ifconfig_pool_free(p);
+}
+
+static void
+test_persist_write_readon=
ly(void **state)
+{
+    const struct persist_state *s =3D *state;
+    wri=
te_file(s->filename, "old,10=2E8=2E0=2E1,\n");
+
+    struct ifconfig_pool =
*p =3D pool_v4(IFCONFIG_POOL_INDIV, IP4(10, 8, 0, 1), IP4(10, 8, 0, 4),
+  =
                                    false);
+    ifconfig_pool_acquire(p, N=
ULL, NULL, NULL, "alice");
+
+    /* refresh_freq 0 opens the file read onl=
y, nothing is written */
+    struct ifconfig_pool_persist *persist =3D ifc=
onfig_pool_persist_init(s->filename, 0);
+    ifconfig_pool_write(persist, =
p);
+    assert_false(ifconfig_pool_write_trigger(persist));
+    ifconfig_=
pool_persist_close(persist);
+    assert_string_equal(read_file(s->filename=
), "old,10=2E8=2E0=2E1,\n");
+
+    ifconfig_pool_free(p);
+}
+
+static voi=
d
+test_persist_write_trigger(void **state)
+{
+    const struct persist_st=
ate *s =3D *state;
+
+    now =3D 10000;
+    struct ifconfig_pool_persist =
*persist =3D ifconfig_pool_persist_init(s->filename, 60);
+    /* first tri=
gger fires immediately, then only after refresh_freq */
+    assert_true(if=
config_pool_write_trigger(persist));
+    assert_false(ifconfig_pool_write_=
trigger(persist));
+    now +=3D 59;
+    assert_false(ifconfig_pool_write_=
trigger(persist));
+    now +=3D 1;
+    assert_true(ifconfig_pool_write_tr=
igger(persist));
+    assert_false(ifconfig_pool_write_trigger(persist));
+=
    ifconfig_pool_persist_close(persist);
+}
+
+#define PERSIST_TEST(t) cmo=
cka_unit_test_setup_teardown(t, persist_setup, persist_teardown)
+
+int
+ma=
in(void)
+{
+    openvpn_unit_test_setup();
+
+    const struct CMUnitTest =
tests[] =3D {
+        cmocka_unit_test(test_verify_range),
+        cmocka=
_unit_test(test_init_30net),
+        cmocka_unit_test(test_init_indiv),
+#=
ifndef _MSC_VER
+        cmocka_unit_test(test_init_invalid_range),
+#endif=

+        cmocka_unit_test(test_init_ipv6),
+        cmocka_unit_test(test_=
init_dual_stack),
+        cmocka_unit_test(test_free_null),
+        cmock=
a_unit_test(test_acquire_30net),
+        cmocka_unit_test(test_acquire_ind=
iv),
+        cmocka_unit_test(test_acquire_null_outputs),
+        cmocka_=
unit_test(test_acquire_ipv6),
+        cmocka_unit_test(test_acquire_dual_s=
tack),
+        cmocka_unit_test(test_release_invalid),
+        cmocka_uni=
t_test(test_release_duplicate_cn),
+        cmocka_unit_test(test_release_s=
oft_sticky),
+        cmocka_unit_test(test_release_hard),
+        cmocka_=
unit_test(test_release_lru),
+        cmocka_unit_test(test_exhaust_and_ref=
ill),
+        PERSIST_TEST(test_persist_read_v4),
+        PERSIST_TEST(te=
st_persist_read_indiv),
+        PERSIST_TEST(test_persist_read_v6),
+     =
   PERSIST_TEST(test_persist_read_dual_stack),
+        PERSIST_TEST(test_p=
ersist_read_duplicate_entries),
+        PERSIST_TEST(test_persist_read_fix=
ed),
+        PERSIST_TEST(test_persist_read_missing_file),
+        PERSIS=
T_TEST(test_persist_write),
+        PERSIST_TEST(test_persist_write_single=
_stack),
+        PERSIST_TEST(test_persist_write_readonly),
+        PERSI=
ST_TEST(test_persist_write_trigger),
+    };
+
+    return cmocka_run_group=
_tests_name("pool", tests, NULL, NULL);
+}

-- 
To view, visit https://gerr=
it=2Eopenvpn=2Enet/c/openvpn/+/2465?usp=3Demail
To unsubscribe, or for help=
 writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3D=
email

Gerrit-MessageType: newpatchset
Gerrit-Project: openvpn
Gerrit-Branc=
h: master
Gerrit-Change-Id: Ic9998b21e0ff24652fd7ee5cf983cfd2c335cc61
Gerri=
t-Change-Number: 2465
Gerrit-PatchSet: 2
Gerrit-Owner: Frank Lichtenheld <f=
rank@lichtenheld=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=
=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
=
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>

--FFg+5a19Ls0=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Frank Lichtenheld <strong>upl=
oaded patch set #2</strong> to this change=2E</p><p><a href=3D"https://gerr=
it=2Eopenvpn=2Enet/c/openvpn/+/2465?usp=3Demail">View Change</a></p><pre cl=
ass=3D"blocks" style=3D"font-family: monospace,monospace; white-space: pre-=
wrap;">pool: replace IFCONFIG_POOL_TEST with a unit test<br><br>ifconfig_po=
ol_test() could only be enabled by editing pool=2Eh and then<br>ran in init=
_static() instead of OpenVPN itself=2E It no longer compiled,<br>since it s=
till called ifconfig_pool_init() and ifconfig_pool_release()<br>with outdat=
ed arguments, and it only printed the assigned addresses<br>without checkin=
g them=2E<br><br>Remove it and add test_pool, a cmocka unit test for pool=
=2Ec=2E It covers:<br>- ifconfig_pool_verify_range() and the range check in=
<br>  ifconfig_pool_init()<br>- pool setup for IPv4 (30net and individual a=
ddresses), IPv6 and<br>  dual stack pools, including the skipping of the al=
l-zero IPv6 host<br>  address and the pool size warnings<br>- acquiring add=
resses, including a full pool and NULL outputs<br>- the slot selection on r=
eacquire: the first free slot in<br>  duplicate_cn mode, otherwise the clie=
nt&#39;s previous slot or the slot<br>  released earliest, and hard release=
s forgetting the client<br>- reading and writing the ifconfig-pool-persist =
file, including<br>  invalid and out of range entries, IPv4/IPv6 offset mis=
matches,<br>  fixed (read only) mode and the write trigger<br><br>getaddr()=
 and get_ipv6_addr() are replaced by inet_pton() based stubs<br>to avoid pu=
lling in resolve=2Ec and its dependencies=2E<br><br>Change-Id: Ic9998b21e0f=
f24652fd7ee5cf983cfd2c335cc61<br>Signed-off-by: Frank Lichtenheld &lt;frank=
@lichtenheld=2Ecom&gt;<br>---<br>M CMakeLists=2Etxt<br>M src/openvpn/init=
=2Ec<br>M src/openvpn/pool=2Ec<br>M src/openvpn/pool=2Eh<br>M tests/unit_te=
sts/openvpn/Makefile=2Eam<br>A tests/unit_tests/openvpn/test_pool=2Ec<br>6 =
files changed, 1,172 insertions(+), 96 deletions(-)<br><br></pre><pre class=
=3D"blocks" style=3D"font-family: monospace,monospace; white-space: pre-wra=
p;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/65/246=
5/2</pre><pre style=3D"font-family: monospace,monospace; white-space: pre-w=
rap;"><span>diff --git a/CMakeLists=2Etxt b/CMakeLists=2Etxt</span><br><spa=
n>index 97aa81b=2E=2E0229eea 100644</span><br><span>--- a/CMakeLists=2Etxt<=
/span><br><span>+++ b/CMakeLists=2Etxt</span><br><span>@@ -710,6 +710,7 @@<=
/span><br><span>         &quot;test_options_parse&quot;</span><br><span>   =
      &quot;test_packet_id&quot;</span><br><span>         &quot;test_pkt&qu=
ot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        &quot;te=
st_pool&quot;</span><br><span>         &quot;test_provider&quot;</span><br>=
<span>         &quot;test_socket&quot;</span><br><span>         &quot;test_=
ssl&quot;</span><br><span>@@ -943,6 +944,17 @@</span><br><span>         src=
/openvpn/base64=2Ec</span><br><span>         )</span><br><span> </span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    target_link_libraries(test=
_pool PUBLIC ${RESOLV_LIBRARIES})</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    target_sources(test_pool PRIVATE</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+        tests/unit_tests/openvpn/mock_get_ra=
ndom=2Ec</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        src=
/openvpn/fdmisc=2Ec</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
        src/openvpn/interval=2Ec</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+        src/openvpn/otime=2Ec</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+        src/openvpn/pool=2Ec</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        src/openvpn/socket_util=2Ec</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+        src/openvpn/statu=
s=2Ec</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        )</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span>     ta=
rget_link_libraries(test_socket PUBLIC ${RESOLV_LIBRARIES})</span><br><span=
>     target_sources(test_socket PRIVATE</span><br><span>         tests/uni=
t_tests/openvpn/mock_get_random=2Ec</span><br><span>diff --git a/src/openvp=
n/init=2Ec b/src/openvpn/init=2Ec</span><br><span>index fdb26ab=2E=2E8a4f15=
0 100644</span><br><span>--- a/src/openvpn/init=2Ec</span><br><span>+++ b/s=
rc/openvpn/init=2Ec</span><br><span>@@ -847,11 +847,6 @@</span><br><span> <=
/span><br><span>     init_ssl_lib();</span><br><span> </span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-#ifdef IFCONFIG_POOL_TEST</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-    ifconfig_pool_test(0x0A010004, 0x0=
A0100FF);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    return f=
alse;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#endif</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span> #ifdef TIME_T=
EST</span><br><span>     time_test();</span><br><span>     return false;</s=
pan><br><span>diff --git a/src/openvpn/pool=2Ec b/src/openvpn/pool=2Ec</spa=
n><br><span>index 9ee7601=2E=2Ee4fc082 100644</span><br><span>--- a/src/ope=
nvpn/pool=2Ec</span><br><span>+++ b/src/openvpn/pool=2Ec</span><br><span>@@=
 -726,87 +726,3 @@</span><br><span>         status_flush(persist-&gt;file);=
</span><br><span>     }</span><br><span> }</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
/*</span><br><span style=3D"color: hsl(0, 100%, 40%);">- * TESTING ONLY</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">- */</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-#ifdef IFCONFIG_POOL_TEST</span><br><span style=3D"color: hsl(0,=
 100%, 40%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#defin=
e DUP_CN</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">-void</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-ifconfig_pool_test(in_addr_t start, in_addr_t end)<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-{</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-    struct gc_arena gc =3D gc_new();</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-    struct ifconfig_pool *p=
 =3D ifconfig_pool_init(IFCONFIG_POOL_30NET, start, end);</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-    /*struct ifconfig_pool *p =3D ifcon=
fig_pool_init (IFCONFIG_POOL_INDIV, start, end);*/</span><br><span style=3D=
"color: hsl(0, 100%, 40%);">-    ifconfig_pool_handle array[256];</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-    int i;</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-    CLEAR(array);</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    msg(M_INF=
O | M_NOPREFIX, &quot;************ 1&quot;);</span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-    for (i =3D 0; i &lt; (int)SIZE(array); ++i)</spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">-    {</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-        char *cn;</span><br><span style=3D=
"color: hsl(0, 100%, 40%);">-        ifconfig_pool_handle h;</span><br><spa=
n style=3D"color: hsl(0, 100%, 40%);">-        in_addr_t local, remote;</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-        char buf[256];</s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">-        snprintf(buf, si=
zeof(buf), &quot;common-name-%d&quot;, i);</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-#ifdef DUP_CN</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-        cn =3D NULL;</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-#else</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    =
    cn =3D buf;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#endif=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        h =3D ifconfi=
g_pool_acquire(p, &amp;local, &amp;remote, NULL, cn);</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-        if (h &lt; 0)</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-        {</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-            break;</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-        }</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-        msg(M_INFO | M_NOPREFIX, &quot;IFCONFIG_POOL TEST pass 1: l=3D=
%s r=3D%s cn=3D%s&quot;,</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-            print_in_addr_t(local, 0, &amp;gc), print_in_addr_t(remote, =
0, &amp;gc), cn ? cn : &quot;[NULL]&quot;);</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-        array[i] =3D h;</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-    }</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    msg(M_INF=
O | M_NOPREFIX, &quot;************* 2&quot;);</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-    for (i =3D (int)SIZE(array) / 16; i &lt; (int)S=
IZE(array) / 8; ++i)</span><br><span style=3D"color: hsl(0, 100%, 40%);">- =
   {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        msg(M_INF=
O, &quot;Attempt to release %d cn=3D%s&quot;, array[i], p-&gt;list[i]=2Ecom=
mon_name);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        if =
(!ifconfig_pool_release(p, array[i]))</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-        {</span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-            break;</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-        }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        msg=
(M_INFO, &quot;Succeeded&quot;);</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-    }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">-    CLEAR(array);</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-    msg(M_INFO | M_NOPREFIX, &quot;****************=
 3&quot;);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    for (i =
=3D 0; i &lt; (int)SIZE(array); ++i)</span><br><span style=3D"color: hsl(0,=
 100%, 40%);">-    {</span><br><span style=3D"color: hsl(0, 100%, 40%);">- =
       char *cn;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-     =
   ifconfig_pool_handle h;</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-        in_addr_t local, remote;</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-        char buf[256];</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-        snprintf(buf, sizeof(buf), &quot;common-name-%d&qu=
ot;, i + 24);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#ifdef D=
UP_CN</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        cn =3D N=
ULL;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#else</span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-        cn =3D buf;</span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-#endif</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-        h =3D ifconfig_pool_acquire(p, &amp;local,=
 &amp;remote, NULL, cn);</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-        if (h &lt; 0)</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-        {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-         =
   break;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        }</s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">-        msg(M_INFO | M_N=
OPREFIX, &quot;IFCONFIG_POOL TEST pass 3: l=3D%s r=3D%s cn=3D%s&quot;,</spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">-            print_in_addr_=
t(local, 0, &amp;gc), print_in_addr_t(remote, 0, &amp;gc), cn ? cn : &quot;=
[NULL]&quot;);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-       =
 array[i] =3D h;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    }=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-    ifconfig_pool_free(p);</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-    gc_free(&amp;gc);</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-}</span><br><span style=3D"color: hsl=
(0, 100%, 40%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#en=
dif /* ifdef IFCONFIG_POOL_TEST */</span><br><span>diff --git a/src/openvpn=
/pool=2Eh b/src/openvpn/pool=2Eh</span><br><span>index e2d3f82=2E=2Ee16bd8c=
 100644</span><br><span>--- a/src/openvpn/pool=2Eh</span><br><span>+++ b/sr=
c/openvpn/pool=2Eh</span><br><span>@@ -23,8 +23,6 @@</span><br><span> #ifnd=
ef POOL_H</span><br><span> #define POOL_H</span><br><span> </span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-/*#define IFCONFIG_POOL_TEST*/</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span> #include &=
quot;basic=2Eh&quot;</span><br><span> #include &quot;status=2Eh&quot;</span=
><br><span> </span><br><span>@@ -96,9 +94,4 @@</span><br><span> </span><br>=
<span> void ifconfig_pool_write(struct ifconfig_pool_persist *persist, cons=
t struct ifconfig_pool *pool);</span><br><span> </span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-#ifdef IFCONFIG_POOL_TEST</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-void ifconfig_pool_test(in_addr_t start, in=
_addr_t end);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-#endif</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-</span><br><span> #endif /* ifndef POOL_H *=
/</span><br><span>diff --git a/tests/unit_tests/openvpn/Makefile=2Eam b/tes=
ts/unit_tests/openvpn/Makefile=2Eam</span><br><span>index de498d2=2E=2E785c=
4b3 100644</span><br><span>--- a/tests/unit_tests/openvpn/Makefile=2Eam</sp=
an><br><span>+++ b/tests/unit_tests/openvpn/Makefile=2Eam</span><br><span>@=
@ -17,6 +17,7 @@</span><br><span> 	options_parse_testdriver \</span><br><sp=
an> 	packet_id_testdriver \</span><br><span> 	pkt_testdriver \</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+	pool_testdriver \</span><br><sp=
an> 	provider_testdriver \</span><br><span> 	push_update_msg_testdriver \</=
span><br><span> 	socket_testdriver \</span><br><span>@@ -442,6 +443,24 @@</=
span><br><span> 	$(top_srcdir)/src/openvpn/list=2Ec \</span><br><span> 	$(t=
op_srcdir)/src/openvpn/ssl_util=2Ec</span><br><span> </span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+pool_testdriver_CFLAGS  =3D \</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+	-I$(top_srcdir)/include -I$(to=
p_srcdir)/src/compat -I$(top_srcdir)/src/openvpn \</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+	@TEST_CFLAGS@</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+pool_testdriver_LDFLAGS =3D @TEST_LDFLAGS@ $(SOCK=
ETS_LIBS)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+pool_testd=
river_SOURCES =3D test_pool=2Ec \</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+	mock_msg=2Ec mock_msg=2Eh test_common=2Eh \</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+	mock_get_random=2Ec \</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+	$(top_srcdir)/src/compat/compat-=
strlcpy=2Ec \</span><br><span style=3D"color: hsl(120, 100%, 40%);">+	$(top=
_srcdir)/src/openvpn/buffer=2Ec \</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+	$(top_srcdir)/src/openvpn/fdmisc=2Ec \</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+	$(top_srcdir)/src/openvpn/interval=2Ec \=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+	$(top_srcdir)/src/=
openvpn/otime=2Ec \</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
	$(top_srcdir)/src/openvpn/platform=2Ec \</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+	$(top_srcdir)/src/openvpn/pool=2Ec \</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+	$(top_srcdir)/src/openvpn/socket_u=
til=2Ec \</span><br><span style=3D"color: hsl(120, 100%, 40%);">+	$(top_src=
dir)/src/openvpn/status=2Ec \</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+	$(top_srcdir)/src/openvpn/win32-util=2Ec</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span> socket_testdriver_CFLAG=
S  =3D \</span><br><span> 	-I$(top_srcdir)/include -I$(top_srcdir)/src/comp=
at -I$(top_srcdir)/src/openvpn \</span><br><span> 	-DSOURCEDIR=3D\&quot;$(t=
op_srcdir)\&quot; @TEST_CFLAGS@</span><br><span>diff --git a/tests/unit_tes=
ts/openvpn/test_pool=2Ec b/tests/unit_tests/openvpn/test_pool=2Ec</span><br=
><span>new file mode 100644</span><br><span>index 0000000=2E=2E23083b6</spa=
n><br><span>--- /dev/null</span><br><span>+++ b/tests/unit_tests/openvpn/te=
st_pool=2Ec</span><br><span>@@ -0,0 +1,1141 @@</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+/*</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+ *  OpenVPN -- An application to securely tunnel IP networks</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+ *             over a si=
ngle UDP port, with support for SSL/TLS-based</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+ *             session authentication and key exc=
hange,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *           =
  packet encryption, packet authentication, and</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+ *             packet compression=2E</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+ *  Copyright (C) 2026 OpenVPN Inc &lt;sales@op=
envpn=2Enet&gt;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  This program is f=
ree software; you can redistribute it and/or modify</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+ *  it under the terms of the GNU General=
 Public License version 2</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+ *  as published by the Free Software Foundation=2E</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+ *  This program is distributed in the hope that it wi=
ll be useful,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  bu=
t WITHOUT ANY WARRANTY; without even the implied warranty of</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+ *  MERCHANTABILITY or FITNESS FOR=
 A PARTICULAR PURPOSE=2E  See the</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+ *  GNU General Public License for more details=2E</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+ *  You should have received a copy of the GNU =
General Public License along</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+ *  with this program; if not, see &lt;https://www=2Egnu=2Eorg/lic=
enses/&gt;=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ */</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+#ifdef HAVE_CONFIG_H</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+#include &quot;config=2Eh&quot;</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+#include &quot;syshead=2Eh&quot;</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+#include &lt;stdio=2Eh&gt;</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+#include &lt;stdlib=2Eh&gt;</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+#include &lt;stdarg=2Eh&gt;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+#include &lt;string=2Eh&gt;</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+#include &lt;setjmp=2Eh&gt;</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+#include &lt;cmocka=2Eh&g=
t;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+#include &quot;pool=2Eh&quot;</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+#include &quot;buffer=2Eh&=
quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#include &quot=
;otime=2Eh&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#in=
clude &quot;platform=2Eh&quot;</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+#include &quot;resolve=2Eh&quot;</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+#include &quot;status=2Eh&quot;</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+#include &quot;env_set=2Eh&quot;</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+#include &quot;test_common=2Eh&quot;</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+#include &quot;mock_msg=2Eh&=
quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+/*</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+ * Stubs for the name resolution functions used by=
 ifconfig_pool_read()=2E</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+ * The pool file only ever contains numeric addresses, so a simple</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+ * inet_pton() based re=
placement is sufficient and avoids pulling in</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+ * resolve=2Ec with all its dependencies=2E</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+ */</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+in_addr_t</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+getaddr(unsigned int flags, const char *hostname, i=
nt resolve_retry_seconds, bool *succeeded,</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+        struct signal_info *sig_info)</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    struct in_addr addr;</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    if (inet_pton(AF_INET, hostname, &amp;addr)=
 !=3D 1)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+        if (succeeded)</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+            *succeeded =3D false=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+        return 0;</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    if (succeeded)</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+        *succeeded =3D true;</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    return (flags &amp; GETADDR_HOST_ORDER) ? ntohl(addr=2Es_add=
r) : addr=2Es_addr;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+bool</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+get_ipv6_addr(const char *hostname, struct in6_addr =
*network, unsigned int *netbits,</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+              msglvl_t msglevel)</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    /* like the real function, allow NULL to only validate the addr=
ess */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct in=
6_addr addr;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if =
(inet_pton(AF_INET6, hostname, &amp;addr) !=3D 1)</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+        return false;</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    if (network)</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        *netw=
ork =3D addr;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    return true;</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+/* used by socket_util=2Ec, but not by the code under test *=
/</span><br><span style=3D"color: hsl(120, 100%, 40%);">+void</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+setenv_str(struct env_set *es, co=
nst char *name, const char *value)</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 assert_true(0);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+void</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+setenv_int(struct env_set *es, const char *name, int va=
lue)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    assert_true(0);</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+#define IP4(a, b, c, d) ((in_addr_t)(((a) &lt;&lt; 24) | ((b) &lt;&lt;=
 16) | ((c) &lt;&lt; 8) | (d)))</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static =
struct in6_addr</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ip6(=
const char *str)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct in6_addr a=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equ=
al(inet_pton(AF_INET6, str, &amp;a), 1);</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    return a;</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+static void</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+assert_ip6_equal(const struct =
in6_addr a, const char *expected)</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
struct in6_addr e =3D ip6(expected);</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    if (memcmp(&amp;a, &amp;e, sizeof(a)) !=3D 0)</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        char buf[INET6_ADDRSTRLEN];</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+        inet_ntop(AF_INET=
6, &amp;a, buf, sizeof(buf));</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+        fail_msg(&quot;IPv6 address mismatch: got %s, expected %s=
&quot;, buf, expected);</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+static const struct in6_addr no_ipv6 =3D IN6ADD=
R_ANY_INIT;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+static struct ifconfig_pool=
 *</span><br><span style=3D"color: hsl(120, 100%, 40%);">+pool_v4(enum pool=
_type type, in_addr_t start, in_addr_t end, bool duplicate_cn)</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    return ifconfig_pool_init(true, type, start, e=
nd, duplicate_cn, false, no_ipv6, 0);</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static struct ifcon=
fig_pool *</span><br><span style=3D"color: hsl(120, 100%, 40%);">+pool_v6(c=
onst char *base, int netbits)</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    retu=
rn ifconfig_pool_init(false, IFCONFIG_POOL_INDIV, 0, 0, false, true, ip6(ba=
se), netbits);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+/* --------------------------------------=
-------------------------------- */</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+/* ifconfig_pool_verify_range                              =
               */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/*=
 ---------------------------------------------------------------------- */<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+static void</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+test_verify_range(void **state)</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    const in_addr_t start =3D IP4(10, 1, 0, 0);</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    assert_true(ifconfig_pool_verify_range(M=
_WARN, start, start));</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    assert_true(ifconfig_pool_verify_range(M_WARN, start, start + 100));=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_true(ifc=
onfig_pool_verify_range(M_WARN, start, start + IFCONFIG_POOL_MAX - 1));</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    assert_false(ifconfig_pool_verify_ran=
ge(M_WARN, start, start + IFCONFIG_POOL_MAX));</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    assert_non_null(strstr(mock_msg_buf, &quot;t=
oo large&quot;));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* start &gt; end=
, this also triggers the &quot;too large&quot; check since</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+     * end - start wraps around */</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_false(ifco=
nfig_pool_verify_range(M_WARN, start + 1, start));</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* ---=
------------------------------------------------------------------- */</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+/* ifconfig_pool_init   =
                                                  */</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+/* --------------------------------------=
-------------------------------- */</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+sta=
tic void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+test_init_3=
0net(void **state)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* the classic =
example: 10=2E1=2E0=2E4 - 10=2E1=2E0=2E255 */</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    struct ifconfig_pool *p =3D pool_v4(IFCONFIG_=
POOL_30NET, IP4(10, 1, 0, 4), IP4(10, 1, 0, 255),</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+                                      false);=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_true(p-&=
gt;ipv4=2Eenabled);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    assert_false(p-&gt;ipv6=2Eenabled);</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    assert_int_equal(p-&gt;ipv4=2Etype, IFCONFIG_POOL_3=
0NET);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_in=
t_equal(p-&gt;ipv4=2Ebase, IP4(10, 1, 0, 4));</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    assert_int_equal(p-&gt;size, 63);</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    assert_false(p-&gt;duplicat=
e_cn);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    ifconfig_=
pool_free(p);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* start and end not =
aligned to /30 boundaries */</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    p =3D pool_v4(IFCONFIG_POOL_30NET, IP4(10, 1, 0, 6), IP4(10, 1=
, 0, 13), true);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 assert_int_equal(p-&gt;ipv4=2Ebase, IP4(10, 1, 0, 4));</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    /* 10=2E1=2E0=2E4/30, =2E8/30, =2E1=
2/30 */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_i=
nt_equal(p-&gt;size, 3);</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    assert_true(p-&gt;duplicate_cn);</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    ifconfig_pool_free(p);</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    /* smallest possible pool: two /30 */</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    p =3D pool_v4(IFCONFIG_POOL_30NET, IP=
4(10, 1, 0, 0), IP4(10, 1, 0, 7), false);</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    assert_int_equal(p-&gt;size, 2);</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    ifconfig_pool_free(p);</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+static void</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+test_init_indiv(void **state)</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    str=
uct ifconfig_pool *p =3D pool_v4(IFCONFIG_POOL_INDIV, IP4(10, 1, 0, 6), IP4=
(10, 1, 0, 13),</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
                                  false);</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    assert_int_equal(p-&gt;ipv4=2Etype, IFCONFIG_POOL=
_INDIV);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_=
int_equal(p-&gt;ipv4=2Ebase, IP4(10, 1, 0, 6));</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    assert_int_equal(p-&gt;size, 8);</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    ifconfig_pool_free(p);</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    /* maximum size */</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    p =3D pool_v4(IFCONFIG_POOL_INDIV,=
 IP4(10, 1, 0, 0), IP4(10, 1, 0, 0) + IFCONFIG_POOL_MAX - 1,</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+                false);</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(p-&gt;siz=
e, IFCONFIG_POOL_MAX);</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    ifconfig_pool_free(p);</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+/* NOTE: expect_assert_fail=
ure() does not work with MSVC=2E It catches the ASSERT</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+ * by longjmp()ing out of assert_failed(=
), and MSVC&#39;s longjmp() unwinds the</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+ * intervening frames through RtlUnwindEx() instead of =
just restoring the</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
* registers, which faults=2E */</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+#ifndef _MSC_VER</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+static void</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+test_init_invalid_range(void **state)</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    /* start &gt; end */</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    expect_assert_failure(pool_v4(IFCONFIG_POOL_INDIV, IP4(10, 1, 0, =
10), IP4(10, 1, 0, 1), false));</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    /* too large */</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    expect_assert_failure(pool_v4(IFCONFIG_POOL_INDIV, IP4(10, =
1, 0, 0),</span><br><span style=3D"color: hsl(120, 100%, 40%);">+          =
                        IP4(10, 1, 0, 0) + IFCONFIG_POOL_MAX, false));</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+#endif /* ifndef _MSC_VER */</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+static void</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+test_init_ipv6(void **state)</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    /* base with host part zero gets incremented to avoid ::0 */</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct ifconfig_poo=
l *p =3D pool_v6(&quot;2001:db8::&quot;, 64);</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    assert_false(p-&gt;ipv4=2Eenabled);</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    assert_true(p-&gt;ipv6=2E=
enabled);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert=
_ip6_equal(p-&gt;ipv6=2Ebase, &quot;2001:db8::1&quot;);</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(p-&gt;size, IFCONF=
IG_POOL_MAX);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if=
config_pool_free(p);</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* base not at=
 the start of the subnet is used as-is */</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    p =3D pool_v6(&quot;2001:db8::1000&quot;, 64);</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_ip6_equal(p=
-&gt;ipv6=2Ebase, &quot;2001:db8::1000&quot;);</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    assert_int_equal(p-&gt;size, IFCONFIG_POOL_M=
AX);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    ifconfig_po=
ol_free(p);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    /* small networks: size=
 is limited by the end of the network */</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    p =3D pool_v6(&quot;2001:db8::&quot;, 124);</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_ip6_equal(p-&gt=
;ipv6=2Ebase, &quot;2001:db8::1&quot;);</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    assert_int_equal(p-&gt;size, 15);</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    ifconfig_pool_free(p);</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    p =3D pool_v6(&quot;2001:db8::8&quot;, 124);<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_ip6_equal=
(p-&gt;ipv6=2Ebase, &quot;2001:db8::8&quot;);</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    assert_int_equal(p-&gt;size, 8);</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    ifconfig_pool_free(p);</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    /* network bits inside the last 32 bits =
must be ignored when computing</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+     * the offset into the network=2E 2001:db8::1:0/112 has host=
 part 0 */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    p =3D=
 pool_v6(&quot;2001:db8::1:0&quot;, 112);</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    assert_ip6_equal(p-&gt;ipv6=2Ebase, &quot;2001:db=
8::1:1&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    a=
ssert_int_equal(p-&gt;size, 65535);</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    ifconfig_pool_free(p);</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    p =3D pool_v6(&quot;2001:db8::ffff:fff0&quot;, 124);</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    assert_ip6_equal(p-&gt;ipv6=2E=
base, &quot;2001:db8::ffff:fff1&quot;);</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    assert_int_equal(p-&gt;size, 15);</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    ifconfig_pool_free(p);</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    /* netbits &lt; 112: always the maximum size =
*/</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    p =3D pool_v6=
(&quot;2001:db8::ffff:fff0&quot;, 96);</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    assert_ip6_equal(p-&gt;ipv6=2Ebase, &quot;2001:db8::=
ffff:fff0&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  assert_int_equal(p-&gt;size, IFCONFIG_POOL_MAX);</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    ifconfig_pool_free(p);</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    /* smallest possible pool */</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    p =3D pool_v6(&quot;2001:db8::&quot;,=
 126);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_in=
t_equal(p-&gt;size, 3);</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    ifconfig_pool_free(p);</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    p =3D pool_v6(&quot;2001:db8::1&quot;, 126);</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    assert_ip6_equal(p-&gt;ipv6=2Eb=
ase, &quot;2001:db8::1&quot;);</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    assert_int_equal(p-&gt;size, 3);</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    ifconfig_pool_free(p);</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+st=
atic void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+test_init_=
dual_stack(void **state)</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* the po=
ol size notice is M_INFO */</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    mock_set_debug_level(1);</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  /* IPv4 pool smaller: IPv4 pool size wins */</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    struct ifconfig_pool *p =3D</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+        ifconfig_pool_init(true, IFC=
ONFIG_POOL_30NET, IP4(10, 1, 0, 4), IP4(10, 1, 0, 255), false,</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+                           true,=
 ip6(&quot;2001:db8::&quot;), 64);</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    assert_true(p-&gt;ipv4=2Eenabled);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    assert_true(p-&gt;ipv6=2Eenabled);</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(p=
-&gt;size, 63);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
assert_non_null(strstr(mock_msg_buf, &quot;IPv4 pool size limits&quot;));</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    ifconfig_pool_fre=
e(p);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    /* IPv6 pool smaller: IPv6 po=
ol size wins, warning is printed */</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    p =3D ifconfig_pool_init(true, IFCONFIG_POOL_INDIV, IP4=
(10, 1, 0, 1), IP4(10, 1, 0, 100), false,</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+                           true, ip6(&quot;2001:db8::=
&quot;), 124);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    a=
ssert_int_equal(p-&gt;size, 15);</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    assert_non_null(strstr(mock_msg_buf, &quot;IPv6 pool size =
limits&quot;));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
ifconfig_pool_free(p);</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* equal siz=
e: no message about the pool size */</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    CLEAR(mock_msg_buf);</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    p =3D ifconfig_pool_init(true, IFCONFIG_POOL_INDI=
V, IP4(10, 1, 0, 1), IP4(10, 1, 0, 15), false,</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+                           true, ip6(&quot;2001:=
db8::&quot;), 124);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    assert_int_equal(p-&gt;size, 15);</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    assert_null(strstr(mock_msg_buf, &quot;pool size limi=
ts&quot;));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    ifco=
nfig_pool_free(p);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    mock_set_debug_l=
evel(0);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+static void</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+test_free_null(void **state)</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    ifconfig_pool_free(NULL);</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* --------------=
-------------------------------------------------------- */</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+/* ifconfig_pool_acquire / ifconfig=
_pool_release                          */</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+/* --------------------------------------------------=
-------------------- */</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static void</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+test_acquire_30net(void=
 **state)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    struct ifconfig_pool *p =
=3D pool_v4(IFCONFIG_POOL_30NET, IP4(10, 1, 0, 4), IP4(10, 1, 0, 255),</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+                        =
              true);</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    assert_int_equal(p-&gt;size, 63);</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    for (int i =3D 0; i &lt; p-&gt;size; i++)</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+        in_addr_t local =3D 0, remote =3D 0;</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+        ifconfig_pool_handle h =3D ifc=
onfig_pool_acquire(p, &amp;local, &amp;remote, NULL, NULL);</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+        assert_int_equal(h, i);</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+        assert_true(p-&=
gt;list[h]=2Ein_use);</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+        assert_null(p-&gt;list[h]=2Ecommon_name);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        in_addr_t b =3D IP4(10, 1, 0, 4) =
+ 4 * (in_addr_t)i;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
        assert_int_equal(local, b + 1);</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+        assert_int_equal(remote, b + 2);</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    /* pool exhausted */</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    in_addr_t local =3D 0x12345678, remote =3D 0x12345678;</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(if=
config_pool_acquire(p, &amp;local, &amp;remote, NULL, NULL), -1);</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    /* output is not touched =
*/</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_eq=
ual(local, 0x12345678);</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    assert_int_equal(remote, 0x12345678);</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    ifconfig_pool_free(p);</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+static void</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+test_acquire_indiv(void **state=
)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    struct ifconfig_pool *p =3D pool=
_v4(IFCONFIG_POOL_INDIV, IP4(10, 1, 0, 10), IP4(10, 1, 0, 19),</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+                                =
      true);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    ass=
ert_int_equal(p-&gt;size, 10);</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    for =
(int i =3D 0; i &lt; p-&gt;size; i++)</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+        in_addr_t local =3D 0xffffffff, remote =3D 0;</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+        ifconfig_pool_handle h =3D if=
config_pool_acquire(p, &amp;local, &amp;remote, NULL, NULL);</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+        assert_int_equal(h, i);</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+        assert_true(p-=
&gt;list[h]=2Ein_use);</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+        assert_null(p-&gt;list[h]=2Ecommon_name);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        assert_int_equal(local, 0);</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+        assert_int_equal(=
remote, IP4(10, 1, 0, 10) + (in_addr_t)i);</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* poo=
l exhausted */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    i=
n_addr_t local =3D 0x12345678, remote =3D 0x12345678;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(ifconfig_pool_acquir=
e(p, &amp;local, &amp;remote, NULL, NULL), -1);</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    /* output is not touched */</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(local, 0x12345=
678);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int=
_equal(remote, 0x12345678);</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    ifconfi=
g_pool_free(p);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+static void</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+test_acquire_null_outputs(void **state)</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    struct ifconfig_pool *p =3D</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+        ifconfig_pool_init(true, IF=
CONFIG_POOL_INDIV, IP4(10, 1, 0, 10), IP4(10, 1, 0, 19), false,</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+                           true=
, ip6(&quot;2001:db8::&quot;), 64);</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 /* local without remote: IPv4 output is skipped */</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    in_addr_t local =3D 0x12345678;</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    ifconfig_pool_handle =
h =3D ifconfig_pool_acquire(p, &amp;local, NULL, NULL, &quot;cn1&quot;);</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(h=
, 0);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_tru=
e(p-&gt;list[h]=2Ein_use);</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    assert_string_equal(p-&gt;list[h]=2Ecommon_name, &quot;cn1&quot;=
);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_eq=
ual(local, 0x12345678);</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* nothing =
requested at all still allocates a slot */</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    h =3D ifconfig_pool_acquire(p, NULL, NULL, NULL,=
 &quot;cn2&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   assert_int_equal(h, 1);</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    assert_true(p-&gt;list[h]=2Ein_use);</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    assert_string_equal(p-&gt;list[h]=2Ecommon_=
name, &quot;cn2&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    ifconfig_po=
ol_free(p);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+static void</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+test_acquire_ipv6(void **state)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    struct ifconfig_pool *p =3D pool_v6(&quot;2001:db8::fff=
e&quot;, 64);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    in_addr_t local =3D 0=
x12345678, remote =3D 0x12345678;</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    struct in6_addr r6;</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   ifconfig_pool_handle h =3D ifconfig_pool_acquire(p, &amp;local, &amp;rem=
ote, &amp;r6, NULL);</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    assert_int_equal(h, 0);</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    assert_true(p-&gt;list[h]=2Ein_use);</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    assert_null(p-&gt;list[h]=2Ecommon_name);=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_ip6_equa=
l(r6, &quot;2001:db8::fffe&quot;);</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    /* no IPv4 pool: IPv4 output untouched */</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(local, 0x1234=
5678);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_in=
t_equal(remote, 0x12345678);</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    h =3D =
ifconfig_pool_acquire(p, NULL, NULL, &amp;r6, NULL);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(h, 1);</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    assert_true(p-&gt;list[h]=2Ei=
n_use);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_n=
ull(p-&gt;list[h]=2Ecommon_name);</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    assert_ip6_equal(r6, &quot;2001:db8::ffff&quot;);</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    /* carries over into the next 16 bit group=
 */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    h =3D ifconf=
ig_pool_acquire(p, NULL, NULL, &amp;r6, NULL);</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    assert_int_equal(h, 2);</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    assert_true(p-&gt;list[h]=2Ein_use);=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_null(p-&=
gt;list[h]=2Ecommon_name);</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    assert_ip6_equal(r6, &quot;2001:db8::1:0&quot;);</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    ifconfig_pool_free(p);</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static vo=
id</span><br><span style=3D"color: hsl(120, 100%, 40%);">+test_acquire_dual=
_stack(void **state)</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct ifconf=
ig_pool *p =3D</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
   ifconfig_pool_init(true, IFCONFIG_POOL_30NET, IP4(10, 8, 0, 4), IP4(10, =
8, 0, 255), false,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
                          true, ip6(&quot;2001:db8::&quot;), 64);</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    for (int i =3D 0; i &lt; 5; i++)</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+        char cn[32];</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+        snprintf(cn, sizeof(cn), &quot;clien=
t%d&quot;, i);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
   in_addr_t local, remote;</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+        struct in6_addr r6;</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+        ifconfig_pool_handle h =3D ifconfig_pool_acquire(p,=
 &amp;local, &amp;remote, &amp;r6, cn);</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+        assert_int_equal(h, i);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        assert_true(p-&gt;list[h]=2Ein_us=
e);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        /* the p=
ool keeps its own copy of the common name */</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+        assert_string_equal(p-&gt;list[h]=2Ecommon=
_name, cn);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
assert_ptr_not_equal(p-&gt;list[h]=2Ecommon_name, cn);</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+        assert_int_equal(local, IP4(10, =
8, 0, 5) + 4 * (in_addr_t)i);</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+        assert_int_equal(remote, IP4(10, 8, 0, 6) + 4 * (in_addr_=
t)i);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+        char expected6[64];</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+        snprintf(expected=
6, sizeof(expected6), &quot;2001:db8::%x&quot;, i + 1);</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+        assert_ip6_equal(r6, expected6)=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    ifconfig_pool_free(p);</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static=
 void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+test_release_i=
nvalid(void **state)</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct ifconf=
ig_pool *p =3D pool_v4(IFCONFIG_POOL_INDIV, IP4(10, 1, 0, 1), IP4(10, 1, 0,=
 4),</span><br><span style=3D"color: hsl(120, 100%, 40%);">+               =
                       false);</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    asse=
rt_false(ifconfig_pool_release(NULL, 0, true));</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    assert_false(ifconfig_pool_release(p, -1, t=
rue));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_fa=
lse(ifconfig_pool_release(p, p-&gt;size, true));</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    assert_false(ifconfig_pool_release(p, p-&g=
t;size + 1000, false));</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* releasin=
g a slot that is not in use is harmless */</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    assert_true(ifconfig_pool_release(p, 0, true));<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_false(p-&=
gt;list[0]=2Ein_use);</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    ifconfig_pool=
_free(p);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+/*</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+ * Fill a pool of 8 slots with clients c0=2E=2Ec7, then release =
slot 5 at time 100</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
* and slot 2 at time 200=2E Slot 5 is now both the slot released earliest a=
nd</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * the slot previ=
ously held by &quot;c5&quot;, so without duplicate_cn both selection</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+ * rules pick slot 5 for &=
quot;c5&quot;=2E With duplicate_cn the first free slot (2) is</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+ * taken regardless of release ti=
me and common name=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+ */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static void</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+check_release_order(bo=
ol duplicate_cn)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct ifconfig_p=
ool *p =3D pool_v4(IFCONFIG_POOL_INDIV, IP4(10, 1, 0, 1), IP4(10, 1, 0, 8),=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+                   =
                   duplicate_cn);</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    f=
or (int i =3D 0; i &lt; 8; i++)</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
      char cn[32];</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
       snprintf(cn, sizeof(cn), &quot;c%d&quot;, i);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        assert_int_equal(ifconfig_pool_ac=
quire(p, NULL, NULL, NULL, cn), i);</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    assert_int_equal(ifconfig_pool_acquire(p, NULL, NULL, NULL, &quot;oth=
er&quot;), -1);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    now =3D 100;</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_true(ifconfig_p=
ool_release(p, 5, false));</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    now =3D 200;</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    assert_true(ifconfig_pool_release(p, 2, false));</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    assert_false(p-&gt;list[2]=2Ein_us=
e);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_false=
(p-&gt;list[5]=2Ein_use);</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    const int=
 first =3D duplicate_cn ? 2 : 5;</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    const int second =3D duplicate_cn ? 5 : 2;</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    assert_int_equal(ifconfig_pool_acquire(p, NULL, NU=
LL, NULL, &quot;c5&quot;), first);</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    assert_string_equal(p-&gt;list[first]=2Ecommon_name, &qu=
ot;c5&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    as=
sert_int_equal(ifconfig_pool_acquire(p, NULL, NULL, NULL, &quot;other&quot;=
), second);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    asse=
rt_string_equal(p-&gt;list[second]=2Ecommon_name, &quot;other&quot;);</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(ifco=
nfig_pool_acquire(p, NULL, NULL, NULL, NULL), -1);</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    ifconfig_pool_free(p);</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static void</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+test_release_duplicate_cn(=
void **state)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* in duplicate_cn m=
ode, the first free slot is always taken */</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    check_release_order(true);</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    /* without it, the same scenario ret=
urns the client&#39;s old slot */</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    check_release_order(false);</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    /* in duplicate_cn mode, one common name can hold every slot */<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct ifconfig_=
pool *p =3D pool_v4(IFCONFIG_POOL_INDIV, IP4(10, 1, 0, 1), IP4(10, 1, 0, 8)=
,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+                  =
                    true);</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    for (int i =3D 0; i &lt; 8; i++)</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+        assert_int_equal(ifconfig_pool_acquire(p, NULL, NULL, NUL=
L, &quot;same&quot;), i);</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+        assert_true(p-&gt;list[i]=2Ein_use);</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+        assert_string_equal(p-&gt;list[i]=2E=
common_name, &quot;same&quot;);</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  assert_int_equal(ifconfig_pool_acquire(p, NULL, NULL, NULL, &quot;same&qu=
ot;), -1);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    ifcon=
fig_pool_free(p);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+static void</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+test_release_soft_sticky(void **state)</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    struct ifconfig_pool *p =3D pool_v4(IFCONF=
IG_POOL_30NET, IP4(10, 1, 0, 0), IP4(10, 1, 0, 31),</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+                                      fal=
se);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_=
equal(p-&gt;size, 8);</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    now =3D 1000;=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equa=
l(ifconfig_pool_acquire(p, NULL, NULL, NULL, &quot;alice&quot;), 0);</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(ifcon=
fig_pool_acquire(p, NULL, NULL, NULL, &quot;bob&quot;), 1);</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(ifconfig_pool_=
acquire(p, NULL, NULL, NULL, &quot;carol&quot;), 2);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    /* soft release keeps the common name and records the re=
lease time */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    as=
sert_true(ifconfig_pool_release(p, 1, false));</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    assert_false(p-&gt;list[1]=2Ein_use);</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_string_equal(p-=
&gt;list[1]=2Ecommon_name, &quot;bob&quot;);</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    assert_int_equal(p-&gt;list[1]=2Elast_release,=
 1000);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    /* a different client prefe=
rs never used slots over released ones */</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    assert_int_equal(ifconfig_pool_acquire(p, NULL, N=
ULL, NULL, &quot;dave&quot;), 3);</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /=
* the returning client gets its old address back */</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    in_addr_t local, remote;</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(ifconfig_po=
ol_acquire(p, &amp;local, &amp;remote, NULL, &quot;bob&quot;), 1);</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(local, =
IP4(10, 1, 0, 5));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   assert_int_equal(remote, IP4(10, 1, 0, 6));</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    assert_true(p-&gt;list[1]=2Ein_use);</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_string_equal(p-&=
gt;list[1]=2Ecommon_name, &quot;bob&quot;);</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    assert_int_equal(p-&gt;list[1]=2Elast_release, =
0);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    /* a client without a common na=
me never matches a previous allocation */</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    assert_true(ifconfig_pool_release(p, 2, false));<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal=
(ifconfig_pool_acquire(p, NULL, NULL, NULL, NULL), 4);</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    ifconfig_pool_free(p);</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static void</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+test_release_hard(void=
 **state)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    struct ifconfig_pool *p =
=3D pool_v4(IFCONFIG_POOL_INDIV, IP4(10, 1, 0, 1), IP4(10, 1, 0, 4),</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+                          =
            false);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    now =3D 2000;</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(=
ifconfig_pool_acquire(p, NULL, NULL, NULL, &quot;placeholder&quot;), 0);</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(i=
fconfig_pool_acquire(p, NULL, NULL, NULL, &quot;alice&quot;), 1);</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(ifconfig=
_pool_acquire(p, NULL, NULL, NULL, &quot;bob&quot;), 2);</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(ifconfig_pool_acq=
uire(p, NULL, NULL, NULL, &quot;carol&quot;), 3);</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    /* hard release forgets the client */</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    assert_true(ifconfig_pool_release(p, =
1, true));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    asser=
t_false(p-&gt;list[1]=2Ein_use);</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    assert_null(p-&gt;list[1]=2Ecommon_name);</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(p-&gt;list[1]=
=2Elast_release, 0);</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* free slot 0=
 with release time 0 as well, so it ties with alice&#39;s old</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+     * slot and wins by its lower=
 index */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert=
_true(ifconfig_pool_release(p, 0, true));</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    /* soft release keeps the name */</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    assert_true(ifconfig_pool_release(p, 2, false));</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_string_equ=
al(p-&gt;list[2]=2Ecommon_name, &quot;bob&quot;);</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    /* &quot;alice&quot; is not remembered anymore: she gets the=
 first of the slots</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
     * released earliest (0), not her old slot (1) */</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(ifconfig_pool_acquir=
e(p, NULL, NULL, NULL, &quot;alice&quot;), 0);</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    /* &quot;bob&quot; is still remembered and g=
ets his old slot, even though slot 1</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+     * was released earlier */</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    assert_int_equal(ifconfig_pool_acquire(p, N=
ULL, NULL, NULL, &quot;bob&quot;), 2);</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    /* alice&#39;s old slot is free for anyone */</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(ifcon=
fig_pool_acquire(p, NULL, NULL, NULL, &quot;dave&quot;), 1);</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(ifconfig_pool=
_acquire(p, NULL, NULL, NULL, &quot;erin&quot;), -1);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    ifconfig_pool_free(p);</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static void</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+test_release_lru(void *=
*state)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    struct ifconfig_pool *p =
=3D pool_v4(IFCONFIG_POOL_INDIV, IP4(10, 1, 0, 1), IP4(10, 1, 0, 4),</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+                          =
            false);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    for (int i =3D =
0; i &lt; 4; i++)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        char cn[=
32];</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        snprint=
f(cn, sizeof(cn), &quot;c%d&quot;, i);</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+        assert_int_equal(ifconfig_pool_acquire(p, NULL, =
NULL, NULL, cn), i);</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    /* release in non-sequential=
 order at increasing times */</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    now =3D 100;</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    ifconfig_pool_release(p, 2, false);</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    now =3D 200;</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    ifconfig_pool_release(p, 0, false);</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    now =3D 300;</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    ifconfig_pool_release(p, 3, fa=
lse);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    /* new clients take over the =
slot released earliest */</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    assert_int_equal(ifconfig_pool_acquire(p, NULL, NULL, NULL, &quot=
;n1&quot;), 2);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
assert_string_equal(p-&gt;list[2]=2Ecommon_name, &quot;n1&quot;);</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    /* &quot;c3&quot; still g=
ets its old slot, even though slot 0 was released earlier */</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(ifconfig_pool=
_acquire(p, NULL, NULL, NULL, &quot;c3&quot;), 3);</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    /* the next new client gets the remainin=
g slot */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert=
_int_equal(ifconfig_pool_acquire(p, NULL, NULL, NULL, &quot;n2&quot;), 0);<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_string_eq=
ual(p-&gt;list[0]=2Ecommon_name, &quot;n2&quot;);</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    assert_int_equal(ifconfig_pool_acquire(p,=
 NULL, NULL, NULL, &quot;n3&quot;), -1);</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    ifconfig_pool_free(p);</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+static void</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+test_exhaust_and_refill(void **state=
)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    /* the test that used to live in=
 ifconfig_pool_test() */</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    struct ifconfig_pool *p =3D pool_v4(IFCONFIG_POOL_30NET, IP4(10, 1=
, 0, 4), IP4(10, 1, 0, 255),</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+                                      true);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    ifconfig_pool_handle array[256];</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    int count =3D 0;</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* range of handles=
 released and reacquired, end is exclusive */</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    const int first_released =3D 256 / 16;</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    const int end_released=
 =3D 256 / 8;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    for (int i =3D 0; i &=
lt; 256; ++i)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+        array[i] =3D=
 ifconfig_pool_acquire(p, NULL, NULL, NULL, NULL);</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+        if (array[i] &lt; 0)</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+            break;</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+        count++;</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    assert_int_equal(count, p-&gt;size);</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    for (int i =3D first_released; i &lt; end_released; ++i)</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+        assert_true(ifconfig_pool_release(p,=
 array[i], false));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    count =3D 0;</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    for (int i =3D 0; i &lt; 256; ++=
i)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+        ifconfig_pool_handle h =
=3D ifconfig_pool_acquire(p, NULL, NULL, NULL, NULL);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        if (h &lt; 0)</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+            break;</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+        assert_int_equal(h, first_released + i);</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+        count++;</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    assert_int_equal(count, end_released - first=
_released);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    ifconfig_pool_free(p);<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+/* ------------------------------------------------------=
---------------- */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
/* persistence: ifconfig_pool_read / ifconfig_pool_write                  *=
/</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* ---------------=
------------------------------------------------------- */</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+struct persist_state</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    struct gc_arena gc;</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    const char *filename;</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+};</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+static int</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+persist_setup(void **state)</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    struct persist_state *s =3D calloc(1,=
 sizeof(*s));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    as=
sert_non_null(s);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  s-&gt;gc =3D gc_new();</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    s-&gt;filename =3D platform_create_temp_file(platform_get_tmp_dir(=
), &quot;pool&quot;, &amp;s-&gt;gc);</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    assert_non_null(s-&gt;filename);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    *state =3D s;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    return 0;</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static in=
t</span><br><span style=3D"color: hsl(120, 100%, 40%);">+persist_teardown(v=
oid **state)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct persist_state =
*s =3D *state;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    p=
latform_unlink(s-&gt;filename);</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    gc_free(&amp;s-&gt;gc);</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    free(s);</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    return 0;</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+static void</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+write_file(const char *filename, const=
 char *content)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    FILE *f =3D platfo=
rm_fopen(filename, &quot;wb&quot;);</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    assert_non_null(f);</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    assert_int_equal(fwrite(content, 1, strlen(content)=
, f), strlen(content));</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    int ret =3D fclose(f);</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    assert_int_equal(ret, 0);</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static char *</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+read_file(const char *=
filename)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    /* text mode: status fil=
es are written in text mode as well, which uses</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+     * CRLF line endings on Windows */</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    FILE *f =3D platform_fop=
en(filename, &quot;r&quot;);</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    assert_non_null(f);</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    static char buf[4096];</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    size_t len =3D fread(buf, 1, sizeof(buf) - 1, f);</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    buf[len] =3D &#39=
;\0&#39;;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    fclose=
(f);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    return buf;=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+static void</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+read_pool_file(struct ifconfig_pool *p, const char *filename, in=
t refresh_freq)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct ifconfig_po=
ol_persist *persist =3D ifconfig_pool_persist_init(filename, refresh_freq);=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_non_null=
(persist);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    asser=
t_non_null(persist-&gt;file);</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    assert_int_equal(persist-&gt;fixed, refresh_freq &lt;=3D 0);<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    ifconfig_pool_re=
ad(persist, p);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
ifconfig_pool_persist_close(persist);</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static void</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+test_persist_read_v4(void *=
*state)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    const struct persist_state=
 *s =3D *state;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
write_file(s-&gt;filename, &quot;# a comment\n&quot;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+                            &quot;; anoth=
er comment\n&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
                           &quot;\n&quot;</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+                            &quot;alice,10=2E8=2E0=2E=
8,\n&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+         =
                   &quot;bob,10=2E8=2E0=2E12\r\n&quot;</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+                            &quot;carol,=
10=2E8=2E0=2E17,\n&quot;            /* not a /30 base: rounded down */</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+                        =
    &quot;dave,10=2E9=2E0=2E4,\n&quot;              /* out of range */</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+                        =
    &quot;erin,not-an-ip,\n&quot;             /* invalid */</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+                            &quot;f=
rank\n&quot;                       /* missing IP */</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+                            &quot;gina,,\=
n&quot;                      /* empty IP */</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+                            &quot;harry,10=2E8=2E0=
=2E36,2001:db8::1\n&quot; /* IPv6 ignored, no v6 pool */</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+                            &quot;ivan=
,10=2E8=2E0=2E252,\n&quot;            /* last /30 of the pool */</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+                            &q=
uot;judy,10=2E8=2E1=2E0,\n&quot;              /* first /30 after the pool *=
/</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    );</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    struct ifconfig_pool *p =3D pool_v4(IFCONFIG_P=
OOL_30NET, IP4(10, 8, 0, 4), IP4(10, 8, 0, 255),</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+                                      false);<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    read_pool_file(p=
, s-&gt;filename, 600);</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    for (int i =
=3D 0; i &lt; p-&gt;size; i++)</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
     assert_false(p-&gt;list[i]=2Ein_use);</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+        assert_false(p-&gt;list[i]=2Efixed);</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    assert_null(p-&gt;list[0]=2Ecommon_na=
me);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_stri=
ng_equal(p-&gt;list[1]=2Ecommon_name, &quot;alice&quot;);</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    assert_string_equal(p-&gt;list[2]=
=2Ecommon_name, &quot;bob&quot;);</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    assert_string_equal(p-&gt;list[3]=2Ecommon_name, &quot;ca=
rol&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    asse=
rt_null(p-&gt;list[4]=2Ecommon_name);</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    assert_null(p-&gt;list[5]=2Ecommon_name);</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    assert_null(p-&gt;list[6]=
=2Ecommon_name);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 assert_null(p-&gt;list[7]=2Ecommon_name);</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    assert_string_equal(p-&gt;list[8]=2Ecommon_name,=
 &quot;harry&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    for (int i =3D 9; i &lt; 62; i++)</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+        assert_null(p-&gt;list[i]=2Ecommon_name);</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    /* the handle is the offset in /30 units, so addre=
sses beyond the first</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+     * pool-&gt;size addresses must still be found */</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(p-&gt;size, 63);</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_non_null(p=
-&gt;list[62]=2Ecommon_name);</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    assert_string_equal(p-&gt;list[62]=2Ecommon_name, &quot;ivan&=
quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    /* clients get their persis=
ted addresses */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 in_addr_t local, remote;</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    assert_int_equal(ifconfig_pool_acquire(p, &amp;local, &amp;remote=
, NULL, &quot;bob&quot;), 2);</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    assert_int_equal(remote, IP4(10, 8, 0, 14));</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(ifconfig_pool_a=
cquire(p, NULL, NULL, NULL, &quot;harry&quot;), 8);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(ifconfig_pool_acquir=
e(p, &amp;local, &amp;remote, NULL, &quot;ivan&quot;), 62);</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(remote, IP4(10=
, 8, 0, 254));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* a new client gets=
 a slot not used by a persisted client */</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    assert_int_equal(ifconfig_pool_acquire(p, NULL, N=
ULL, NULL, &quot;dave&quot;), 0);</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    assert_int_equal(ifconfig_pool_acquire(p, NULL, NULL, NUL=
L, &quot;erin&quot;), 4);</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    ifconfig_=
pool_free(p);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+static void</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+test_persist_read_indiv(void **state)</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    const struct persist_state *s =3D *state;</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    write_file(s-&gt;fi=
lename, &quot;alice,10=2E8=2E0=2E100,\n&quot;</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+                            &quot;bob,10=2E8=2E0=
=2E99,\n&quot;   /* before the start */</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+                            &quot;carol,10=2E8=2E0=2E10=
9\n&quot; /* last address */</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+                            &quot;dave,10=2E8=2E0=2E110\n&quot;  /=
* after the end */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   );</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    struct ifconfig_pool *p =3D p=
ool_v4(IFCONFIG_POOL_INDIV, IP4(10, 8, 0, 100),</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+                                      IP4(10, 8=
, 0, 109), false);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   read_pool_file(p, s-&gt;filename, 600);</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    assert_string_equal(p-&gt;list[0]=2Ecommon_name, &quot;alice&quot;)=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_string_=
equal(p-&gt;list[9]=2Ecommon_name, &quot;carol&quot;);</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    for (int i =3D 1; i &lt; 9; i++)</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+        assert_null(p-&gt;list[i]=2Ec=
ommon_name);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    ifconfig_pool_free(p);</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+static void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+tes=
t_persist_read_v6(void **state)</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    co=
nst struct persist_state *s =3D *state;</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    write_file(s-&gt;filename, &quot;alice,,2001:db8::1=
\n&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+           =
                 &quot;bob,,2001:db8::3\n&quot;</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+                            &quot;carol,,2001:d=
b8:1::4\n&quot; /* different prefix */</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+                            &quot;dave,,2001:db8::\n&quo=
t;     /* before the base */</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+                            &quot;erin,,bogus\n&quot;          /* =
invalid */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+         =
                   &quot;frank,,2001:db8::10\n&quot;  /* after the end */</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+                     =
       &quot;gina,,2001:db8::f\n&quot;    /* last */</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    );</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    struct ifconfig_pool *p =3D pool_v6(&quot;2001:db8::&quot;, 124);</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(p-=
&gt;size, 15);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    r=
ead_pool_file(p, s-&gt;filename, 600);</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    assert_string_equal(p-&gt;list[0]=2Ecommon_name, &quot;alice&quot;);</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_string_equa=
l(p-&gt;list[2]=2Ecommon_name, &quot;bob&quot;);</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    assert_string_equal(p-&gt;list[14]=2Ecommo=
n_name, &quot;gina&quot;);</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    int named =3D 0;</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    for (int i =3D 0; i &lt; p-&gt;size; i++)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+        named +=3D p-&gt;list[i]=2Ecommon_name !=3D NUL=
L;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(named, 3);=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    struct in6_addr r6;</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(ifconfig_pool=
_acquire(p, NULL, NULL, &amp;r6, &quot;bob&quot;), 2);</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    assert_ip6_equal(r6, &quot;2001:db8:=
:3&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    ifconfig_pool_free(p);</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+static void</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+test_persist_read_dual_stack(void **state)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    const struct persist_state *s =3D *state;</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    write_file(s-&gt;filename,</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+               &quot;a=
lice,10=2E8=2E0=2E4,2001:db8::1\n&quot; /* matching offsets */</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+               &quot;bob,10=2E8=
=2E0=2E8,2001:db8::5\n&quot;   /* mismatch: IPv4 wins */</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+               &quot;carol,10=2E9=2E0=
=2E0,2001:db8::3\n&quot; /* IPv4 out of range: IPv6 used */</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+               &quot;dave,bogus,200=
1:db8::4\n&quot;     /* IPv4 invalid: IPv6 used */</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+               &quot;erin,,2001:db8::5\n&quo=
t;          /* IPv6 only */</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    );</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct ifconfig_pool=
 *p =3D</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        ifco=
nfig_pool_init(true, IFCONFIG_POOL_30NET, IP4(10, 8, 0, 4), IP4(10, 8, 0, 2=
55), false,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
                   true, ip6(&quot;2001:db8::&quot;), 64);</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    read_pool_file(p, s-&gt;filename=
, 600);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    assert_string_equal(p-&gt;l=
ist[0]=2Ecommon_name, &quot;alice&quot;);</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    assert_string_equal(p-&gt;list[1]=2Ecommon_name, =
&quot;bob&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  assert_string_equal(p-&gt;list[2]=2Ecommon_name, &quot;carol&quot;);</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_string_equal(=
p-&gt;list[3]=2Ecommon_name, &quot;dave&quot;);</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    assert_string_equal(p-&gt;list[4]=2Ecommon_=
name, &quot;erin&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    ifconfig_p=
ool_free(p);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+static void</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+test_persist_read_duplicate_entries(void **state)</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    const struct persist_state *s =3D *s=
tate;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    write_file=
(s-&gt;filename, &quot;alice,10=2E8=2E0=2E1,\n&quot;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+                            &quot;bob,10=
=2E8=2E0=2E1,\n&quot;); /* later entry overwrites earlier */</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    struct ifconfig_pool *p =3D pool_v4(IFCONFIG_POOL=
_INDIV, IP4(10, 8, 0, 1), IP4(10, 8, 0, 10),</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+                                      false);</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    read_pool_file(p, s-=
&gt;filename, 600);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    assert_string_equal(p-&gt;list[0]=2Ecommon_name, &quot;bob&quot;);</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    ifconfig_pool_free(p=
);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+static void</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+test_persist_read_fixed(void **state)</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    const struct persist_state *s =3D *state;</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    write_file(s-&gt;filename, &quot=
;alice,10=2E8=2E0=2E1,\n&quot;</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+                            &quot;bob,10=2E8=2E0=2E3,\n&quot;);<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    struct ifconfig_pool *p =3D pool_v4=
(IFCONFIG_POOL_INDIV, IP4(10, 8, 0, 1), IP4(10, 8, 0, 4),</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+                                     =
 false);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* refr=
esh_freq 0: entries are fixed */</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    read_pool_file(p, s-&gt;filename, 0);</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    assert_true(p-&gt;list[0]=2Efixed);</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    assert_false(p-&gt;list[1]=2Efixed)=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_true(p-=
&gt;list[2]=2Efixed);</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    assert_false(p-&gt;list[3]=2Efixed);</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    /* other clients never get the fixed addresses */</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(ifconfig_pool_ac=
quire(p, NULL, NULL, NULL, &quot;x&quot;), 1);</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    assert_int_equal(ifconfig_pool_acquire(p, NU=
LL, NULL, NULL, &quot;y&quot;), 3);</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    assert_int_equal(ifconfig_pool_acquire(p, NULL, NULL, N=
ULL, &quot;z&quot;), -1);</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* but th=
e owner does */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
assert_int_equal(ifconfig_pool_acquire(p, NULL, NULL, NULL, &quot;bob&quot;=
), 2);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_in=
t_equal(ifconfig_pool_acquire(p, NULL, NULL, NULL, &quot;alice&quot;), 0);<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    ifconfig_pool_free(p);</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+static void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+te=
st_persist_read_missing_file(void **state)</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    const struct persist_state *s =3D *state;</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    platform_unlink(s-&gt;filename);</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    struct ifconfig_pool *p =3D pool_v4(IFCONF=
IG_POOL_INDIV, IP4(10, 8, 0, 1), IP4(10, 8, 0, 4),</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+                                      false)=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* read only: =
file cannot be opened */</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    struct ifconfig_pool_persist *persist =3D ifconfig_pool_persist_in=
it(s-&gt;filename, 0);</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    assert_non_null(persist);</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    ifconfig_pool_read(persist, p);</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    assert_false(ifconfig_pool_write_trigger(p=
ersist));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    ifconf=
ig_pool_persist_close(persist);</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    for=
 (int i =3D 0; i &lt; p-&gt;size; i++)</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+        assert_null(p-&gt;list[i]=2Ecommon_name);</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    /* NULL arguments are ignored */</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    ifconfig_pool_read(NULL, p);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    ifconfig_pool_write(NULL, p);</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    ifconfig_pool_persist_c=
lose(NULL);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    ifconfig_pool_free(p);<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+static void</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+test_persist_write(void **state)</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    const struct persist_state *s =3D *state;</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    platform_unlink(s-&gt;filename);</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    struct ifconfig_pool *p =3D</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+        ifconfig_pool_init(true, I=
FCONFIG_POOL_30NET, IP4(10, 8, 0, 4), IP4(10, 8, 0, 255), false,</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+                           tru=
e, ip6(&quot;2001:db8::&quot;), 64);</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    assert_int_equal(ifconfig_pool_acquire(p, NULL, NULL, =
NULL, &quot;alice&quot;), 0);</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    assert_int_equal(ifconfig_pool_acquire(p, NULL, NULL, NULL, N=
ULL), 1);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert=
_int_equal(ifconfig_pool_acquire(p, NULL, NULL, NULL, &quot;carol&quot;), 2=
);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_eq=
ual(ifconfig_pool_acquire(p, NULL, NULL, NULL, &quot;dave&quot;), 3);</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* soft released clie=
nts are still written, hard released are not */</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    ifconfig_pool_release(p, 2, false);</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    ifconfig_pool_release(p=
, 3, true);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    struct ifconfig_pool_pe=
rsist *persist =3D ifconfig_pool_persist_init(s-&gt;filename, 600);</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    ifconfig_pool_write(per=
sist, p);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    ifconf=
ig_pool_persist_close(persist);</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    ass=
ert_string_equal(read_file(s-&gt;filename), &quot;alice,10=2E8=2E0=2E4,2001=
:db8::1\n&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
                                            &quot;carol,10=2E8=2E0=2E12,200=
1:db8::3\n&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* round trip */=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct ifconfig=
_pool *p2 =3D</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
  ifconfig_pool_init(true, IFCONFIG_POOL_30NET, IP4(10, 8, 0, 4), IP4(10, 8=
, 0, 255), false,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
                         true, ip6(&quot;2001:db8::&quot;), 64);</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    read_pool_file(p2, s-&gt;f=
ilename, 600);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    f=
or (int i =3D 0; i &lt; p-&gt;size; i++)</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+        if (i =3D=3D 0 || i =3D=3D 2)</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+            assert_string_equal(p2-&gt;list[i]=2Ecommon_name=
, p-&gt;list[i]=2Ecommon_name);</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+        }</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+        else</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
   {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            ass=
ert_null(p2-&gt;list[i]=2Ecommon_name);</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+        }</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* writing again re=
places the old content */</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    ifconfig_pool_release(p, 0, true);</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    persist =3D ifconfig_pool_persist_init(s-&gt;f=
ilename, 600);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    i=
fconfig_pool_write(persist, p);</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    ifconfig_pool_persist_close(persist);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    assert_string_equal(read_file(s-&gt;f=
ilename), &quot;carol,10=2E8=2E0=2E12,2001:db8::3\n&quot;);</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    ifconfig_pool_free(p2);</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    ifconfig_pool_free(p);</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+s=
tatic void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+test_pers=
ist_write_single_stack(void **state)</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   const struct persist_state *s =3D *state;</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    struct ifconfig_pool *p =3D pool_v4(IFCONFIG_POOL_INDIV, IP4(10, =
8, 0, 1), IP4(10, 8, 0, 4),</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+                                      false);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    ifconfig_pool_acquire(p, NULL, NULL, =
NULL, &quot;alice&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    struct ifconfig_pool_persist *persist =3D ifconfig_pool_persist_i=
nit(s-&gt;filename, 600);</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    ifconfig_pool_write(persist, p);</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    ifconfig_pool_persist_close(persist);</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    assert_string_equal(read_f=
ile(s-&gt;filename), &quot;alice,10=2E8=2E0=2E1,\n&quot;);</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    ifconfig_pool_free(p);</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    p =3D pool_v6(&quot;2001:db8::100&quot;, 64)=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    ifconfig_pool_=
acquire(p, NULL, NULL, NULL, &quot;bob&quot;);</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    persist =3D ifconfig_pool_persist_init(s-&gt=
;filename, 600);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 ifconfig_pool_write(persist, p);</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    ifconfig_pool_persist_close(persist);</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    assert_string_equal(read_file(s-&gt=
;filename), &quot;bob,,2001:db8::100\n&quot;);</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    ifconfig_pool_free(p);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+sta=
tic void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+test_persis=
t_write_readonly(void **state)</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    con=
st struct persist_state *s =3D *state;</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    write_file(s-&gt;filename, &quot;old,10=2E8=2E0=2E1,=
\n&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    struct ifconfig_pool *p =
=3D pool_v4(IFCONFIG_POOL_INDIV, IP4(10, 8, 0, 1), IP4(10, 8, 0, 4),</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+                          =
            false);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    ifconfig_pool_acquire(p, NULL, NULL, NULL, &quot;alice&quot;);</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    /* refresh_freq 0 opens the file read only,=
 nothing is written */</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    struct ifconfig_pool_persist *persist =3D ifconfig_pool_persist_init=
(s-&gt;filename, 0);</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    ifconfig_pool_write(persist, p);</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    assert_false(ifconfig_pool_write_trigger(persist));</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    ifconfig_pool_per=
sist_close(persist);</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    assert_string_equal(read_file(s-&gt;filename), &quot;old,10=2E8=2E0=2E=
1,\n&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    ifconfig_pool_free(p);=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+static void</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+test_persist_write_trigger(void **state)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    const struct persist_state *s =3D *state;</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    now =3D 10000;</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    struct ifconfig_pool_persist *persist =3D ifconfi=
g_pool_persist_init(s-&gt;filename, 60);</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    /* first trigger fires immediately, then only afte=
r refresh_freq */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  assert_true(ifconfig_pool_write_trigger(persist));</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    assert_false(ifconfig_pool_write_trig=
ger(persist));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    n=
ow +=3D 59;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    asse=
rt_false(ifconfig_pool_write_trigger(persist));</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    now +=3D 1;</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    assert_true(ifconfig_pool_write_trigger(persist=
));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_false=
(ifconfig_pool_write_trigger(persist));</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    ifconfig_pool_persist_close(persist);</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+#define PERSIST_TEST(t) cmocka_unit_test_setup_teardown(t, persist_set=
up, persist_teardown)</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+int</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+main(void)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    openvpn_unit_test_setup();</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    const struct CMUnitTest tests[] =3D {</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+        cmocka_unit_test(test_verify_range),<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+        cmocka_unit_=
test(test_init_30net),</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+        cmocka_unit_test(test_init_indiv),</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+#ifndef _MSC_VER</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+        cmocka_unit_test(test_init_invalid_range),</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+        cmocka_unit_test(test_init=
_ipv6),</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        cmoc=
ka_unit_test(test_init_dual_stack),</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+        cmocka_unit_test(test_free_null),</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+        cmocka_unit_test(test_acquire=
_30net),</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        cmo=
cka_unit_test(test_acquire_indiv),</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+        cmocka_unit_test(test_acquire_null_outputs),</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+        cmocka_unit_test(te=
st_acquire_ipv6),</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
      cmocka_unit_test(test_acquire_dual_stack),</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+        cmocka_unit_test(test_release_invalid)=
,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        cmocka_uni=
t_test(test_release_duplicate_cn),</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+        cmocka_unit_test(test_release_soft_sticky),</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+        cmocka_unit_test(tes=
t_release_hard),</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
     cmocka_unit_test(test_release_lru),</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+        cmocka_unit_test(test_exhaust_and_refill),</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+        PERSIST_TEST(te=
st_persist_read_v4),</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+        PERSIST_TEST(test_persist_read_indiv),</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+        PERSIST_TEST(test_persist_read_v6),</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+        PERSIST_TEST(te=
st_persist_read_dual_stack),</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+        PERSIST_TEST(test_persist_read_duplicate_entries),</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+        PERSIST_TEST(test_p=
ersist_read_fixed),</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
        PERSIST_TEST(test_persist_read_missing_file),</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        PERSIST_TEST(test_persist_write),=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        PERSIST_TES=
T(test_persist_write_single_stack),</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+        PERSIST_TEST(test_persist_write_readonly),</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+        PERSIST_TEST(test_pe=
rsist_write_trigger),</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    };</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    return cmocka_run_group_te=
sts_name(&quot;pool&quot;, tests, NULL, NULL);</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+}</span><br></pre><p>To view, visit <a href=3D"h=
ttps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2465?usp=3Demail">change 2465</a>=
=2E To unsubscribe, or for help writing mail filters, visit <a href=3D"http=
s://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div it=
emscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itempr=
op=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D=
"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2465?usp=3Demail"/=
><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<div style=
=3D"display:none"> Gerrit-MessageType: newpatchset </div>
<div style=3D"dis=
play:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Ger=
rit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: Ic=
9998b21e0ff24652fd7ee5cf983cfd2c335cc61 </div>
<div style=3D"display:none">=
 Gerrit-Change-Number: 2465 </div>
<div style=3D"display:none"> Gerrit-Patc=
hSet: 2 </div>
<div style=3D"display:none"> Gerrit-Owner: Frank Lichtenheld=
 &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit=
-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div styl=
e=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esour=
ceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arn=
e Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>

</body></html>
--FFg+5a19Ls0=--


--===============0611911885863196229==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============0611911885863196229==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============0611911885863196229==--

