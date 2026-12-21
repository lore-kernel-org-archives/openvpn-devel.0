Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A5796071076
	for <openvpn-devel@archiver.kernel.org>; Mon, 21 Dec 2026 17:37:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=TlxvrRHN;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=dGOWKCPI;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=BmsYC4gA;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=Di0d1yC/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=vaDgYp9O4ks3vl0LeSM46uI/Z79NkYauNf0PpD6mgdc=; b=TlxvrRHNmyI5Ke04/uD1ctKW0f
	9ri8HRxsYVjNpMYczWeJVka7rjn9HV4u9Us8fqqD/qO8cEYqFz+blCKDvyQ7ClSOk6SNxIvvtIRcK
	M2E9x4veOOilLnC/37oBARV7RcwBJkcX9HkvBFdnxl3NoZJ2Pow6xtdjlghjzyRbbTEU=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xfhJk-000000007k9-0Zim;
	Mon, 21 Dec 2026 17:37:00 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xfhJi-000000007k1-0ClB
 for openvpn-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 17:36:58 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=st9cGq9E07oxHLgVdmNP1WK1e8bprlA9AGnhEPZ7O+8=; b=dGOWKCPISOMN7vCDX6bbpBM2MB
 F9G0klifzFRmGshQhdrhVw2HX4ovV2jVqB4PrhSyKCtHuKVXMUYhq3PPSTgsAEvJ4BmntgnoZkHJU
 3IPcmnmCtG9WtFnIGfX3sR+15W5KoG2vVGp9nE5hVKgdlLXibCB9+hFGzzd58vMAo9iA=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=st9cGq9E07oxHLgVdmNP1WK1e8bprlA9AGnhEPZ7O+8=; b=BmsYC4gAL8X13jmPXMcyRmVbou
 uS/ATETY1xVNGP7tvxtinwiE69qNpdmEATIBpbDN4Z/w587kb9QdRb0KyuzR0gl8/7mAASWHMRIlg
 bQ/ySxVo5F/lKt7qibvU/K9LJ+8lYriWmb0cLsjiA8O0q3gLczITwcGDX3zqJuuB4b00=;
Received: from mail-wr1-f50.google.com ([209.85.221.50])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xfhJg-000000000aI-1zX7 for openvpn-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 17:36:57 +0000
Received: by mail-wr1-f50.google.com with SMTP id
 ffacd0b85a97d-4efdb556955so607676f8f.3
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 21 Dec 2026 09:36:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797874610; x=1798479410; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=st9cGq9E07oxHLgVdmNP1WK1e8bprlA9AGnhEPZ7O+8=;
 b=Di0d1yC/FhQcFFg78cVWW7HNxd+hw7ZScSLf5AgfxRitqdd/IECWW7O7o3wlxkwbUO
 DnE1PWmzvrKT1kPoNexLZFxpBj7wSVjcdQcJegfjDXzcZjih5Out7R79Mcx2hC3eFHCD
 c3GxaIHu/TN/lEIdILQEb/0V+IhZaINITSn6mK/VVoceyKaSK+8zmItuOu0rJ6jTJ/9E
 gJPlX37levhYHQjxOx/c8dYUPeLzWW8qyPzybf2eH6Vv7HIUFO9pCbO1evyYPdGEqwQv
 kCk1QfE2nqcZdg+gVaE0mLAA2p6bJ7OdAeq44zbgNeOxlNit+MjA7Q/aQiRlJLjqvv/4
 6dhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797874610; x=1798479410;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=st9cGq9E07oxHLgVdmNP1WK1e8bprlA9AGnhEPZ7O+8=;
 b=qwiHarrpiQW2Z48cOtEP6O6iZ43LLeZDeqiZP/Q3TkLOoNjVFXTd7hoKEU0ibJ57go
 CN+H5xepupVGOkngFh0iDrkkGbdcBVbxxb5F9wmSr7vA3154ZRz/WDnOVQgK+M5abJVn
 /9Xs6vUUvwBBnSvNK1yzsDgyhM252/0KncwPJrDmJ6wyeWCXWj9DZpoTV6xgEWXGs4R0
 LTX5TJZB4YS6CrJyB/LvJu7irfYsLxwG11Te8KzYjqIJdJ9WowpL0nAIgpw4GDqPolDk
 G4NrBEfy2Z0sAYYHGDjwY10bUkjdFYpBghVmbIMOg+gnW1u1VRMY9vcec7Sfrd13DLT1
 F0Tg==
X-Gm-Message-State: AB4q+uEXmTaWPZg9JWdGT3ABpd0qwXeLgD7xqiWslMTzYyZ5K6+VElt1
 tzJVSBZw4urYIgXlZKpHu3VfwpWw0XOT0QwOh99kQiqAuniCskby0iKgHFx0Qr0aGufSlMnxwmz
 /Ou0a9yGsa0Hpxc7Zz918GcJPqDUYbjilDT123RBDstVJoW4jj5JZbIfqbXzeOraSclKHjZZlNl
 ypV2NY+A==
X-Gm-Gg: AZFdTZfH+Pmok6hwrDXHWfc52/3+o1D6/nQHDcEYAl85B1uCVkenwtkoNSQYfdBDK6O
 xvHIaj4dtn1262LsCqkZ0Ov1otYdhAcH/20zh2O3Ei7gKMe/MGEWpBKbyy2666W9axb9JrfLSM1
 MadDxKbB+6zz064y8T3c9EWcO8HJBpqL6i/KTTkaf3oJHgLP0rb3i4A8Bppg3UyDTOJymkGt91p
 RG9phzE0tHx46IdcOEc6eTRWLhAUFo2XrGW4vk+fcChS8tJJT2k450H2VfR/1iZM4ghGA9f/x/O
 UrN7+OD+57HPFSqBEdjGDpFokOAG4P+OALO7oRHEUGmGpJwekQVzS1AJnW0vTgtXU/KJ1YheAJ3
 DVTpVNHsdC7puJhz96TJ9N12AWxIV3kP55VI8s1bTJyjKgrmg8NDhJcgftouKf/viK2+vni+eYo
 816LM4VNOwl9jRWTyvs2gtyOXgbab1B8xnjexOcb98RRPcUIzJ5i56OdrrbuIBAE/lDBvNA11b7
 f1I3JP7dnLmAwMiV57GVcv+CEbuBRHm6/4mV2C8VaWX/Fi3y5VBpJ/+cMu15rFzOy64cbm+2jGc
 vykskG63EdbF612Up487cCcjciQ0YFOUrtRtbiHcBS65+TzsNhCQb8HrAEb/w2EkVmu2Ss+7vim
 7AE/IzWsE699LrVAvkKkucSxFsCK/bn2TVYyjGlK/V6cLv6YnDhY9qPXvvBYRm2jgADkY4UQiid
 5DVLJcTOsC/YNDLtl/MNd2oq7DYvjBB8gyQWDR+A==
X-Received: by 2002:a05:6000:268a:b0:4ef:dba9:fb4b with SMTP id
 ffacd0b85a97d-4efdba9fbd4mr5125325f8f.43.1797874609728; 
 Mon, 21 Dec 2026 09:36:49 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4efef94c775sm5585034f8f.31.2026.12.21.09.36.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 09:36:49 -0800 (PST)
X-Google-Original-From: "Frank Lichtenheld (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 21 Dec 2026 17:36:49 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I9fd98200430d5f3ab006a51d38704a4191983d87
X-Gerrit-Change-Number: 2457
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2457?usp=email>
X-Gerrit-Commit: 75b439aa1d8391e767c705a1f915220fc79523c3
References: <gerrit.1797874601000.I9fd98200430d5f3ab006a51d38704a4191983d87@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3ODc0NjAxMDAwLkk5ZmQ5ODIwMDQzMGQ1ZjNhYjAwNmE1MWQzODcwNGE0MTkxOTgzZDg3QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <a03b945d48aa3e05e553cb54a49c7613385f96fe-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xfhJg-000000000aI-1zX7
Subject: [Openvpn-devel] [M] Change in openvpn[master]: pool: Fix sign
 conversion warnings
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
Content-Type: multipart/mixed; boundary="===============0023104559460068396=="
X-Spam-Status: No, score=-14.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============0023104559460068396==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="RRVFlVoB2jY="; charset=UTF-8

--RRVFlVoB2jY=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2457?usp=3Demail

to review the following change=2E
=


Change subject: pool: Fix sign conversion warnings
=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

pool: Fix sign conversion warnings=


Mostly requires casting, but try to simplify the
code as well=2E

Also re=
solves some cppcheck shiftTooManyBitsSigned
warnings=2E

Change-Id: I9fd982=
00430d5f3ab006a51d38704a4191983d87
Signed-off-by: Frank Lichtenheld <frank@=
lichtenheld=2Ecom>
---
M src/openvpn/pool=2Ec
1 file changed, 29 insertions=
(+), 40 deletions(-)



  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openv=
pn refs/changes/57/2457/1

diff --git a/src/openvpn/pool=2Ec b/src/openvpn/=
pool=2Ec
index 9ee7601=2E=2Ef2a1502 100644
--- a/src/openvpn/pool=2Ec
+++ b=
/src/openvpn/pool=2Ec
@@ -151,11 +151,6 @@
     return ret;
 }
 
-#if defin=
ed(__GNUC__) || defined(__clang__)
-#pragma GCC diagnostic push
-#pragma GC=
C diagnostic ignored "-Wsign-conversion"
-#endif
-
 struct ifconfig_pool *
=
 ifconfig_pool_init(const bool ipv4_pool, enum pool_type type, in_addr_t st=
art, in_addr_t end,
                    const bool duplicate_cn, const bool=
 ipv6_pool, const struct in6_addr ipv6_base,
@@ -179,12 +174,12 @@
        =
 {
             case IFCONFIG_POOL_30NET:
                 pool->ipv4=2Ebas=
e =3D start & ~3u;
-                pool_ipv4_size =3D (((end | 3) + 1) - p=
ool->ipv4=2Ebase) >> 2;
+                pool_ipv4_size =3D (int)((((end | =
3) + 1) - pool->ipv4=2Ebase) >> 2);
                 break;
 
             =
case IFCONFIG_POOL_INDIV:
                 pool->ipv4=2Ebase =3D start;
-  =
              pool_ipv4_size =3D end - start + 1;
+                pool_ipv=
4_size =3D (int)(end - start + 1);
                 break;
 
             d=
efault:
@@ -212,10 +207,11 @@
          * integer form
          */
       =
  uint32_t base =3D in6_addr_low32(&ipv6_base);
+        int used_bits =3D =
128 - ipv6_netbits;
         /* some bits of the last 4 bytes may still be =
part of the network
          * portion of the address, therefore we need t=
o set them to 0
          */
-        if ((128 - ipv6_netbits) < 32)
+     =
   if (used_bits < 32)
         {
             /* extract only the bits tha=
t are really part of the host portion of
              * the address=2E
@@ =
-224,7 +220,7 @@
              * the following operation first computes mas=
k=3D0x3fffff and then
              * uses mask to extract the wanted bits =
from base
              */
-            uint32_t mask =3D (1 << (128 - ipv6=
_netbits)) - 1;
+            uint32_t mask =3D (1u << used_bits) - 1;
     =
        base &=3D mask;
         }
 
@@ -248,7 +244,7 @@
         }
 
     =
    pool_ipv6_size =3D
-            ipv6_netbits >=3D 112 ? (1 << (128 - ip=
v6_netbits)) - base : IFCONFIG_POOL_MAX;
+            used_bits < 16 ? (int=
)((1u << used_bits) - base) : IFCONFIG_POOL_MAX;
 
         if (pool_ipv6_s=
ize < 2)
         {
@@ -289,8 +285,7 @@
     }
 
     ASSERT(pool->size > 0=
);
-
-    ALLOC_ARRAY_CLEAR(pool->list, struct ifconfig_pool_entry, pool->s=
ize);
+    ALLOC_ARRAY_CLEAR(pool->list, struct ifconfig_pool_entry, (size_=
t)pool->size);
 
     gc_free(&gc);
     return pool;
@@ -374,38 +369,32 @@=

 static ifconfig_pool_handle
 ifconfig_pool_ip_base_to_handle(const struct=
 ifconfig_pool *pool, const in_addr_t addr)
 {
-    ifconfig_pool_handle re=
t =3D -1;
+    if (addr < pool->ipv4=2Ebase)
+    {
+        return -1;
+  =
  }
+    ifconfig_pool_handle diff =3D (ifconfig_pool_handle)(addr - pool->=
ipv4=2Ebase);
+    if (diff >=3D pool->size)
+    {
+        return -1;
+  =
  }
 
     switch (pool->ipv4=2Etype)
     {
         case IFCONFIG_POOL_30=
NET:
-        {
-            ret =3D (addr - pool->ipv4=2Ebase) >> 2;
-    =
        break;
-        }
+            return diff >> 2;
 
         case IF=
CONFIG_POOL_INDIV:
-        {
-            ret =3D (addr - pool->ipv4=2Ebas=
e);
-            break;
-        }
+            return diff;
 
         def=
ault:
             ASSERT(0);
     }
-
-    if (ret < 0 || ret >=3D pool->s=
ize)
-    {
-        ret =3D -1;
-    }
-
-    return ret;
 }
 
 static ifc=
onfig_pool_handle
 ifconfig_pool_ipv6_base_to_handle(const struct ifconfig_=
pool *pool, const struct in6_addr *in_addr)
 {
-    ifconfig_pool_handle re=
t;
     uint32_t base, addr;
 
     /* IPv6 pool is always IFCONFIG_POOL_IN=
DIV=2E
@@ -425,13 +414,17 @@
     base =3D in6_addr_low32(&pool->ipv6=2Ebas=
e);
     addr =3D in6_addr_low32(in_addr);
 
-    ret =3D addr - base;
-   =
 if (ret < 0 || ret >=3D pool->size)
+    if (addr < base)
     {
-        =
ret =3D -1;
+        return -1;
+    }
+    ifconfig_pool_handle diff =3D (=
ifconfig_pool_handle)(addr - base);
+    if (diff >=3D pool->size)
+    {
+=
        return -1;
     }
 
-    return ret;
+    return diff;
 }
 
 static=
 in_addr_t
@@ -445,13 +438,13 @@
         {
             case IFCONFIG_POOL=
_30NET:
             {
-                ret =3D pool->ipv4=2Ebase + (hand <=
< 2);
+                ret =3D pool->ipv4=2Ebase + ((in_addr_t)hand << 2);
=
                 break;
             }
 
             case IFCONFIG_POOL_IN=
DIV:
             {
-                ret =3D pool->ipv4=2Ebase + hand;
+   =
             ret =3D pool->ipv4=2Ebase + (in_addr_t)hand;
                 =
break;
             }
 
@@ -471,7 +464,7 @@
     /* IPv6 pools are always I=
NDIV (--linear) */
     if (pool->ipv6=2Eenabled && hand >=3D 0 && hand < p=
ool->size)
     {
-        ret =3D add_in6_addr(pool->ipv6=2Ebase, hand);
+=
        ret =3D add_in6_addr(pool->ipv6=2Ebase, (uint32_t)hand);
     }
   =
  return ret;
 }
@@ -712,10 +705,6 @@
     }
 }
 
-#if defined(__GNUC__) ||=
 defined(__clang__)
-#pragma GCC diagnostic pop
-#endif
-
 void
 ifconfig_p=
ool_write(struct ifconfig_pool_persist *persist, const struct ifconfig_pool=
 *pool)
 {

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2=
457?usp=3Demail
To unsubscribe, or for help writing mail filters, visit htt=
ps://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: newch=
ange
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I9fd98=
200430d5f3ab006a51d38704a4191983d87
Gerrit-Change-Number: 2457
Gerrit-Patch=
Set: 1
Gerrit-Owner: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Rev=
iewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <=
openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <ar=
ne-openvpn@rfc2549=2Eorg>

--RRVFlVoB2jY=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Frank Lichtenheld would like =
Arne Schwabe to <strong>review</strong> this change=2E
</p><p><a href=3D"ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2457?usp=3Demail">View Change</a><=
/p><pre class=3D"blocks" style=3D"font-family: monospace,monospace; white-s=
pace: pre-wrap;">pool: Fix sign conversion warnings<br><br>Mostly requires =
casting, but try to simplify the<br>code as well=2E<br><br>Also resolves so=
me cppcheck shiftTooManyBitsSigned<br>warnings=2E<br><br>Change-Id: I9fd982=
00430d5f3ab006a51d38704a4191983d87<br>Signed-off-by: Frank Lichtenheld &lt;=
frank@lichtenheld=2Ecom&gt;<br>---<br>M src/openvpn/pool=2Ec<br>1 file chan=
ged, 29 insertions(+), 40 deletions(-)<br><br></pre><pre class=3D"blocks" s=
tyle=3D"font-family: monospace,monospace; white-space: pre-wrap;">git pull =
ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/57/2457/1</pre><pre=
 style=3D"font-family: monospace,monospace; white-space: pre-wrap;"><span>d=
iff --git a/src/openvpn/pool=2Ec b/src/openvpn/pool=2Ec</span><br><span>ind=
ex 9ee7601=2E=2Ef2a1502 100644</span><br><span>--- a/src/openvpn/pool=2Ec</=
span><br><span>+++ b/src/openvpn/pool=2Ec</span><br><span>@@ -151,11 +151,6=
 @@</span><br><span>     return ret;</span><br><span> }</span><br><span> </=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-#if defined(__GNUC__) |=
| defined(__clang__)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#=
pragma GCC diagnostic push</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-#pragma GCC diagnostic ignored &quot;-Wsign-conversion&quot;</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-#endif</span><br><span style=3D=
"color: hsl(0, 100%, 40%);">-</span><br><span> struct ifconfig_pool *</span=
><br><span> ifconfig_pool_init(const bool ipv4_pool, enum pool_type type, i=
n_addr_t start, in_addr_t end,</span><br><span>                    const bo=
ol duplicate_cn, const bool ipv6_pool, const struct in6_addr ipv6_base,</sp=
an><br><span>@@ -179,12 +174,12 @@</span><br><span>         {</span><br><sp=
an>             case IFCONFIG_POOL_30NET:</span><br><span>                 =
pool-&gt;ipv4=2Ebase =3D start &amp; ~3u;</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-                pool_ipv4_size =3D (((end | 3) + 1) - p=
ool-&gt;ipv4=2Ebase) &gt;&gt; 2;</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+                pool_ipv4_size =3D (int)((((end | 3) + 1) - po=
ol-&gt;ipv4=2Ebase) &gt;&gt; 2);</span><br><span>                 break;</s=
pan><br><span> </span><br><span>             case IFCONFIG_POOL_INDIV:</spa=
n><br><span>                 pool-&gt;ipv4=2Ebase =3D start;</span><br><spa=
n style=3D"color: hsl(0, 100%, 40%);">-                pool_ipv4_size =3D e=
nd - start + 1;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
            pool_ipv4_size =3D (int)(end - start + 1);</span><br><span>    =
             break;</span><br><span> </span><br><span>             default:=
</span><br><span>@@ -212,10 +207,11 @@</span><br><span>          * integer =
form</span><br><span>          */</span><br><span>         uint32_t base =
=3D in6_addr_low32(&amp;ipv6_base);</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+        int used_bits =3D 128 - ipv6_netbits;</span><br><sp=
an>         /* some bits of the last 4 bytes may still be part of the netwo=
rk</span><br><span>          * portion of the address, therefore we need to=
 set them to 0</span><br><span>          */</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-        if ((128 - ipv6_netbits) &lt; 32)</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+        if (used_bits &lt; 32)<=
/span><br><span>         {</span><br><span>             /* extract only the=
 bits that are really part of the host portion of</span><br><span>         =
     * the address=2E</span><br><span>@@ -224,7 +220,7 @@</span><br><span> =
             * the following operation first computes mask=3D0x3fffff and t=
hen</span><br><span>              * uses mask to extract the wanted bits fr=
om base</span><br><span>              */</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-            uint32_t mask =3D (1 &lt;&lt; (128 - ipv6_ne=
tbits)) - 1;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
     uint32_t mask =3D (1u &lt;&lt; used_bits) - 1;</span><br><span>       =
      base &amp;=3D mask;</span><br><span>         }</span><br><span> </spa=
n><br><span>@@ -248,7 +244,7 @@</span><br><span>         }</span><br><span>=
 </span><br><span>         pool_ipv6_size =3D</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-            ipv6_netbits &gt;=3D 112 ? (1 &lt;&lt; =
(128 - ipv6_netbits)) - base : IFCONFIG_POOL_MAX;</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+            used_bits &lt; 16 ? (int)((1u &lt=
;&lt; used_bits) - base) : IFCONFIG_POOL_MAX;</span><br><span> </span><br><=
span>         if (pool_ipv6_size &lt; 2)</span><br><span>         {</span><=
br><span>@@ -289,8 +285,7 @@</span><br><span>     }</span><br><span> </span=
><br><span>     ASSERT(pool-&gt;size &gt; 0);</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-    ALLOC_ARRAY_CLEAR(pool-&gt;list, struct ifconfig_pool_entry, pool-&g=
t;size);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    ALLOC_A=
RRAY_CLEAR(pool-&gt;list, struct ifconfig_pool_entry, (size_t)pool-&gt;size=
);</span><br><span> </span><br><span>     gc_free(&amp;gc);</span><br><span=
>     return pool;</span><br><span>@@ -374,38 +369,32 @@</span><br><span> s=
tatic ifconfig_pool_handle</span><br><span> ifconfig_pool_ip_base_to_handle=
(const struct ifconfig_pool *pool, const in_addr_t addr)</span><br><span> {=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    ifconfig_pool_han=
dle ret =3D -1;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
if (addr &lt; pool-&gt;ipv4=2Ebase)</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+        return -1;</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    ifconfig_=
pool_handle diff =3D (ifconfig_pool_handle)(addr - pool-&gt;ipv4=2Ebase);</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (diff &gt;=3D =
pool-&gt;size)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        return -1;<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><spa=
n> </span><br><span>     switch (pool-&gt;ipv4=2Etype)</span><br><span>    =
 {</span><br><span>         case IFCONFIG_POOL_30NET:</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-        {</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-            ret =3D (addr - pool-&gt;ipv4=2Ebase) &gt;&=
gt; 2;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-            bre=
ak;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        }</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+            return diff &gt;=
&gt; 2;</span><br><span> </span><br><span>         case IFCONFIG_POOL_INDIV=
:</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        {</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-            ret =3D (addr - pool=
-&gt;ipv4=2Ebase);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   =
         break;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-      =
  }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            retu=
rn diff;</span><br><span> </span><br><span>         default:</span><br><spa=
n>             ASSERT(0);</span><br><span>     }</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-    if (ret &lt; 0 || ret &gt;=3D pool-&gt;size)</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-    {</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-        ret =3D -1;</span><br><span style=3D"color: hsl(0,=
 100%, 40%);">-    }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-    return ret;</span>=
<br><span> }</span><br><span> </span><br><span> static ifconfig_pool_handle=
</span><br><span> ifconfig_pool_ipv6_base_to_handle(const struct ifconfig_p=
ool *pool, const struct in6_addr *in_addr)</span><br><span> {</span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-    ifconfig_pool_handle ret;</span=
><br><span>     uint32_t base, addr;</span><br><span> </span><br><span>    =
 /* IPv6 pool is always IFCONFIG_POOL_INDIV=2E</span><br><span>@@ -425,13 +=
414,17 @@</span><br><span>     base =3D in6_addr_low32(&amp;pool-&gt;ipv6=
=2Ebase);</span><br><span>     addr =3D in6_addr_low32(in_addr);</span><br>=
<span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-    ret =3D ad=
dr - base;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    if (ret=
 &lt; 0 || ret &gt;=3D pool-&gt;size)</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    if (addr &lt; base)</span><br><span>     {</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-        ret =3D -1;</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+        return -1;</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    ifconfig_pool_handle diff =3D (ifconfig_poo=
l_handle)(addr - base);</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    if (diff &gt;=3D pool-&gt;size)</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+        return -1;</span><br><span>     }</span><br><span> </span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-    return ret;</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    return diff;</span><br><span> }=
</span><br><span> </span><br><span> static in_addr_t</span><br><span>@@ -44=
5,13 +438,13 @@</span><br><span>         {</span><br><span>             cas=
e IFCONFIG_POOL_30NET:</span><br><span>             {</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-                ret =3D pool-&gt;ipv4=2Ebas=
e + (hand &lt;&lt; 2);</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+                ret =3D pool-&gt;ipv4=2Ebase + ((in_addr_t)hand &lt;&lt;=
 2);</span><br><span>                 break;</span><br><span>             }=
</span><br><span> </span><br><span>             case IFCONFIG_POOL_INDIV:</=
span><br><span>             {</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-                ret =3D pool-&gt;ipv4=2Ebase + hand;</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+                ret =3D pool-&gt;i=
pv4=2Ebase + (in_addr_t)hand;</span><br><span>                 break;</span=
><br><span>             }</span><br><span> </span><br><span>@@ -471,7 +464,=
7 @@</span><br><span>     /* IPv6 pools are always INDIV (--linear) */</spa=
n><br><span>     if (pool-&gt;ipv6=2Eenabled &amp;&amp; hand &gt;=3D 0 &amp=
;&amp; hand &lt; pool-&gt;size)</span><br><span>     {</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-        ret =3D add_in6_addr(pool-&gt;ipv6=
=2Ebase, hand);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
    ret =3D add_in6_addr(pool-&gt;ipv6=2Ebase, (uint32_t)hand);</span><br><=
span>     }</span><br><span>     return ret;</span><br><span> }</span><br><=
span>@@ -712,10 +705,6 @@</span><br><span>     }</span><br><span> }</span><=
br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-#if defined=
(__GNUC__) || defined(__clang__)</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-#pragma GCC diagnostic pop</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-#endif</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-</span><br><span> void</span><br><span> ifconfig_pool_write(struct ifconfi=
g_pool_persist *persist, const struct ifconfig_pool *pool)</span><br><span>=
 {</span><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2E=
net/c/openvpn/+/2457?usp=3Demail">change 2457</a>=2E To unsubscribe, or for=
 help writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet=
/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http:/=
/schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"=
http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerr=
it=2Eopenvpn=2Enet/c/openvpn/+/2457?usp=3Demail"/><meta itemprop=3D"name" c=
ontent=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-M=
essageType: newchange </div>
<div style=3D"display:none"> Gerrit-Project: o=
penvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<di=
v style=3D"display:none"> Gerrit-Change-Id: I9fd98200430d5f3ab006a51d38704a=
4191983d87 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2457 <=
/div>
<div style=3D"display:none"> Gerrit-PatchSet: 1 </div>
<div style=3D"=
display:none"> Gerrit-Owner: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&=
gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;a=
rne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC=
: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div=
 style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rf=
c2549=2Eorg&gt; </div>

</body></html>
--RRVFlVoB2jY=--


--===============0023104559460068396==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============0023104559460068396==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============0023104559460068396==--

