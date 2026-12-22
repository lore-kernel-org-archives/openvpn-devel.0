Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9614F606A333
	for <openvpn-devel@archiver.kernel.org>; Tue, 22 Dec 2026 14:59:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=FK4OozdB;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=fzki1fr7;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Cxeum8aZ;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=Y2xF3EHY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=IaIvsy7KRXSJETUdxRzmE/hpcV1vYlCDnXCg7sTKMcc=; b=FK4OozdB3RcMlR2gyZfduEKYF3
	djM1P2iydDc+U76xLity22ii3QyfeXbycSsLHAaIyzLt4LnhFtWqLxzN2uR8UKNIPueu4QZKgzqUF
	EGTve2RkDXyXrhpx+L7d5we/w2UpvOiLxAwnjMKg69HAyoqFYUzBlnwhm9zIcwdjUuOg=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xg1L7-000000006kk-3pGb;
	Tue, 22 Dec 2026 14:59:45 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xg1L6-000000006kd-265F
 for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 14:59:44 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=9Z/hKXWLiGltDd1D2L72uEFZ5jAybE5MOvScGR9F5gA=; b=fzki1fr71YYloF5oiJlel017RH
 dQMyNFAuVp479LxKIF+QdzVhy9pH8jNaUxoRb2ooDjhgFbNkt7zSXlOFQ0hkwR43tStNaAWWIYdNz
 213hA+C3m/AZdEq+o5covMPuH7TwI21QUP/0eTH+UjJhOw8MGgMVkMITgEDwmmHmtT+o=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=9Z/hKXWLiGltDd1D2L72uEFZ5jAybE5MOvScGR9F5gA=; b=Cxeum8aZExc4FTaMupcBrZ7L95
 hPGr7XsR8Ijqq4inw2r2eazhV1ItJBuCJsi/lHR70g2yp/WZN+cNBDHMzf6l90aix8U6P3y48d08s
 2A96qBb5RDzBCwXetz0SoQRCywyZUGadILIiO83p9A9K3wQRjCp1KXK+2XahowP+uRjc=;
Received: from mail-wr1-f54.google.com ([209.85.221.54])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xg1L4-000000005M5-2tSY for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 14:59:44 +0000
Received: by mail-wr1-f54.google.com with SMTP id
 ffacd0b85a97d-4ef905a69b2so525750f8f.1
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 22 Dec 2026 06:59:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797951576; x=1798556376; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=9Z/hKXWLiGltDd1D2L72uEFZ5jAybE5MOvScGR9F5gA=;
 b=Y2xF3EHYEYNV4XVJivS++aZhhS3Lg2T8bsszc7CxAWmmmRiJ5a6JILw4VEA2A2GxFH
 5ph9T9aRftTk5disuk40bnyJDc3y4anCXZKWI7n3jBK+TQmACEGyha6GzuzqpbIuaIbZ
 F0OSzLhvJ++y9kLVEHT9JUKZ9KBKSWpKSxUV8cIIlCGQvVA8R+Y7NPbXYh6LxxpdpZdc
 1SOiYe/8wvrMjwv6NKg5//qYj0yT28U4bYldt8ge7ZORAr64lc0qD30W8rnWFVpNvYnF
 s5F9wPNVVrLJ6SsByDNNoXic57JE9R5bN6VnWZkU98C9kt7gtqXqGWZgfR2hatf82pL2
 lrOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797951576; x=1798556376;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=9Z/hKXWLiGltDd1D2L72uEFZ5jAybE5MOvScGR9F5gA=;
 b=bnm/+waQeNdprJp5leIzM+jzPz8GHrI1EjVDmWbJyKc1ZQUHUbTXZA5lSM9dNNLYxi
 AQZ2dDeHSf7neoC8qD6/tWk9pQAPrc7RHnpk4BcQe/FT39UHlLAuo4TSfMJKJjcGs+yT
 UTzGd9dgmYK3DYP/givTdX2GL87UkT+M9t/YlSTrDgWqDJ9b2cMe0C6Yfq/89+tx0UWu
 xV8Jw55GgtdmYHbMhxahnW9J9KldByHQFPEF4emULXktLSZ+xhFwvVIC51j/4SxTFpLY
 GjwwdnNckc8W9+Qs3b//YiwCioscJuW3deNLk64w6uGXrfO7AHM83ZxQse16GiTqcfJJ
 B0vg==
X-Gm-Message-State: AB4q+uEJ3a4qTSKoWk6T+IRk/2QITXbonLO3BA1sQMK4FKDKyKIDOEt7
 HC8Sctefw/+aatwDe6nDtROglAZ3VHY5nvD1f1dbx9a+UEG/S0FWCHCjJs4rRbNNomO7lU7m/mi
 H6WSHV7D+MW2802AWlDk1OhDma1O+FhEudRONw67al6ZLSPIUzpBsbwKE479oSPdP5rRO
X-Gm-Gg: AZFdTZeCpLnITTErQCd4evT4TcpmBpQ9dYQv5+t1Oa58C/oaSoc0fHyRiqyI+XgtE5k
 bUMpY+H/EvnFIvyj4V8b1CBq4fbtv9tmVpA70S+ZdksoMLqSYLkQvIKOs4lvB/YScak4jHe3o5G
 LmM0ji0b/rPLmdvwU4NORG4UCEl3wFE7O+jvRZoF5ppGMhQSt13DLLym3P4fU38Eu8Q7D4xZhsP
 JxGApG9KIQKjtk0Tmb2zD+t9hg+L4Rz7XyhueCOx6DvdyTYTqB0jE5TfDIqTt0u+SKef14eMZ2T
 ujZC9v9Wm10vxXC+S5SWMyJ21kwAvlcecqyBi5fSdSkxu/vANZWC9TvP0wV3wV4Zg+9+FnVDMrG
 aakGzqh4QwPRgQjEk1pHTLPNyIUD0uGcwnvmhVZtsm8aPkBHPsXAL/5FewCBVFWxVAwPIpxwBS0
 kZXGzlcxVfV5kJ+vZ5Puw3UQlGIwrv2RknVpI1Dwd+Eulj//IyYUR0WZIjg0RaT8/XZBLfvn5uF
 /HpFIgMc2DPyNxcP3aoOXoVPXDnZWwvmxUHI9RjsSts37D9/ttYnLHT23aPxKlFYsjNg03rVNyv
 76SKfcmLd+EPpgJM60tGEsqp0lHn7MRmWhYomTlaYnu8tWInehokVNbfkEigE3vgUAbuwJqPD9O
 JaZzoM3Z2cUACFDiXSXtF3i5dm5wGMqZzRIDkk088lNkp7RgW5YduogqWKLZp0/aCOfoZKCKxDT
 rQYVtAuNiRC2QeNT9rSZI/Y3Awlf/UgYXn6sgrNw==
X-Received: by 2002:a05:6000:248a:b0:4ed:ebf6:5d38 with SMTP id
 ffacd0b85a97d-4effb7b4f9dmr4778997f8f.1.1797951575846; 
 Tue, 22 Dec 2026 06:59:35 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4efa786d8b7sm19694605f8f.12.2026.12.22.06.59.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 06:59:35 -0800 (PST)
X-Google-Original-From: "Frank Lichtenheld (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 22 Dec 2026 14:59:33 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I9fd98200430d5f3ab006a51d38704a4191983d87
X-Gerrit-Change-Number: 2457
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2457?usp=email>
X-Gerrit-Commit: ab0e87b56242cc218c5ef05472b2b9652b27b092
In-Reply-To: <gerrit.1797874601000.I9fd98200430d5f3ab006a51d38704a4191983d87@gerrit.openvpn.net>
References: <gerrit.1797874601000.I9fd98200430d5f3ab006a51d38704a4191983d87@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3ODc0NjAxMDAwLkk5ZmQ5ODIwMDQzMGQ1ZjNhYjAwNmE1MWQzODcwNGE0MTkxOTgzZDg3QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <2f01d9b38b0fb46918f4a6b08b4fbf38d4e391f9-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xg1L4-000000005M5-2tSY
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
 openvpn-devel@lists.sourceforge.net, gert@greenie.muc.de
Cc: "Frank Lichtenheld \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============9190368027795917256=="
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============9190368027795917256==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="sB7ihvKdqRI="; charset=UTF-8

--sB7ihvKdqRI=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Gert Doering=2E

Hello =
Arne Schwabe, Gert Doering, 

I'd like you to reexamine a change=2E Please =
visit

    https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2457?usp=3Demail

to =
look at the new patch set (#2)=2E

The following approvals got outdated and=
 were removed:
Code-Review+2 by Gert Doering


Change subject: pool: Fix si=
gn conversion warnings
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E

pool: Fix sign conversion warnings

Mostly requires casting, but=
 try to simplify the
code as well=2E

Also resolves some cppcheck shiftTooM=
anyBitsSigned
warnings=2E

Change-Id: I9fd98200430d5f3ab006a51d38704a419198=
3d87
Signed-off-by: Frank Lichtenheld <frank@lichtenheld=2Ecom>
---
M src/o=
penvpn/pool=2Ec
1 file changed, 29 insertions(+), 34 deletions(-)


  git p=
ull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/57/2457/2

diff=
 --git a/src/openvpn/pool=2Ec b/src/openvpn/pool=2Ec
index e4fc082=2E=2E6f7=
cbb0 100644
--- a/src/openvpn/pool=2Ec
+++ b/src/openvpn/pool=2Ec
@@ -151,1=
1 +151,6 @@
     return ret;
 }
 
-#if defined(__GNUC__) || defined(__clang=
__)
-#pragma GCC diagnostic push
-#pragma GCC diagnostic ignored "-Wsign-co=
nversion"
-#endif
-
 struct ifconfig_pool *
 ifconfig_pool_init(const bool =
ipv4_pool, enum pool_type type, in_addr_t start, in_addr_t end,
           =
         const bool duplicate_cn, const bool ipv6_pool, const struct in6_ad=
dr ipv6_base,
@@ -179,12 +174,12 @@
         {
             case IFCONFIG_P=
OOL_30NET:
                 pool->ipv4=2Ebase =3D start & ~3u;
-           =
     pool_ipv4_size =3D (((end | 3) + 1) - pool->ipv4=2Ebase) >> 2;
+      =
          pool_ipv4_size =3D (int)((((end | 3) + 1) - pool->ipv4=2Ebase) >>=
 2);
                 break;
 
             case IFCONFIG_POOL_INDIV:
     =
            pool->ipv4=2Ebase =3D start;
-                pool_ipv4_size =
=3D end - start + 1;
+                pool_ipv4_size =3D (int)(end - start =
+ 1);
                 break;
 
             default:
@@ -212,10 +207,11 @@=

          * integer form
          */
         uint32_t base =3D in6_addr_=
low32(&ipv6_base);
+        int used_bits =3D 128 - ipv6_netbits;
         =
/* some bits of the last 4 bytes may still be part of the network
         =
 * portion of the address, therefore we need to set them to 0
          */
=
-        if ((128 - ipv6_netbits) < 32)
+        if (used_bits < 32)
      =
   {
             /* extract only the bits that are really part of the host=
 portion of
              * the address=2E
@@ -224,7 +220,7 @@
            =
  * the following operation first computes mask=3D0x3fffff and then
       =
       * uses mask to extract the wanted bits from base
              */
- =
           uint32_t mask =3D (1 << (128 - ipv6_netbits)) - 1;
+            =
uint32_t mask =3D (1u << used_bits) - 1;
             base &=3D mask;
     =
    }
 
@@ -248,7 +244,7 @@
         }
 
         pool_ipv6_size =3D
-     =
       ipv6_netbits >=3D 112 ? (1 << (128 - ipv6_netbits)) - base : IFCONFI=
G_POOL_MAX;
+            used_bits <=3D 16 ? (int)((1u << used_bits) - base=
) : IFCONFIG_POOL_MAX;
 
         if (pool_ipv6_size < 2)
         {
@@ -28=
9,8 +285,7 @@
     }
 
     ASSERT(pool->size > 0);
-
-    ALLOC_ARRAY_CLEA=
R(pool->list, struct ifconfig_pool_entry, pool->size);
+    ALLOC_ARRAY_CLE=
AR(pool->list, struct ifconfig_pool_entry, (size_t)pool->size);
 
     gc_f=
ree(&gc);
     return pool;
@@ -374,38 +369,38 @@
 static ifconfig_pool_han=
dle
 ifconfig_pool_ip_base_to_handle(const struct ifconfig_pool *pool, cons=
t in_addr_t addr)
 {
-    ifconfig_pool_handle ret =3D -1;
+    ifconfig_po=
ol_handle ret;
+
+    if (addr < pool->ipv4=2Ebase)
+    {
+        return =
-1;
+    }
+    ifconfig_pool_handle diff =3D (ifconfig_pool_handle)(addr -=
 pool->ipv4=2Ebase);
 
     switch (pool->ipv4=2Etype)
     {
         case=
 IFCONFIG_POOL_30NET:
-        {
-            ret =3D (addr - pool->ipv4=2E=
base) >> 2;
+            ret =3D diff >> 2;
             break;
-        }
=
 
         case IFCONFIG_POOL_INDIV:
-        {
-            ret =3D (addr =
- pool->ipv4=2Ebase);
+            ret =3D diff;
             break;
-     =
   }
 
         default:
             ASSERT(0);
     }
 
-    if (ret < 0 =
|| ret >=3D pool->size)
+    if (ret >=3D pool->size)
     {
-        ret =
=3D -1;
+        return -1;
     }
-
     return ret;
 }
 
 static ifconfig=
_pool_handle
 ifconfig_pool_ipv6_base_to_handle(const struct ifconfig_pool =
*pool, const struct in6_addr *in_addr)
 {
-    ifconfig_pool_handle ret;
  =
   uint32_t base, addr;
 
     /* IPv6 pool is always IFCONFIG_POOL_INDIV=
=2E
@@ -425,13 +420,17 @@
     base =3D in6_addr_low32(&pool->ipv6=2Ebase);=

     addr =3D in6_addr_low32(in_addr);
 
-    ret =3D addr - base;
-    if=
 (ret < 0 || ret >=3D pool->size)
+    if (addr < base)
     {
-        ret=
 =3D -1;
+        return -1;
+    }
+    ifconfig_pool_handle diff =3D (ifc=
onfig_pool_handle)(addr - base);
+    if (diff >=3D pool->size)
+    {
+   =
     return -1;
     }
 
-    return ret;
+    return diff;
 }
 
 static in=
_addr_t
@@ -445,13 +444,13 @@
         {
             case IFCONFIG_POOL_30=
NET:
             {
-                ret =3D pool->ipv4=2Ebase + (hand << 2=
);
+                ret =3D pool->ipv4=2Ebase + ((in_addr_t)hand << 2);
   =
              break;
             }
 
             case IFCONFIG_POOL_INDIV=
:
             {
-                ret =3D pool->ipv4=2Ebase + hand;
+      =
          ret =3D pool->ipv4=2Ebase + (in_addr_t)hand;
                 bre=
ak;
             }
 
@@ -471,7 +470,7 @@
     /* IPv6 pools are always INDI=
V (--linear) */
     if (pool->ipv6=2Eenabled && hand >=3D 0 && hand < pool=
->size)
     {
-        ret =3D add_in6_addr(pool->ipv6=2Ebase, hand);
+   =
     ret =3D add_in6_addr(pool->ipv6=2Ebase, (uint32_t)hand);
     }
     r=
eturn ret;
 }
@@ -712,10 +711,6 @@
     }
 }
 
-#if defined(__GNUC__) || de=
fined(__clang__)
-#pragma GCC diagnostic pop
-#endif
-
 void
 ifconfig_pool=
_write(struct ifconfig_pool_persist *persist, const struct ifconfig_pool *p=
ool)
 {

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2457=
?usp=3Demail
To unsubscribe, or for help writing mail filters, visit https:=
//gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: newpatch=
set
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I9fd982=
00430d5f3ab006a51d38704a4191983d87
Gerrit-Change-Number: 2457
Gerrit-PatchS=
et: 2
Gerrit-Owner: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Revi=
ewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Frank Lich=
tenheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: Gert Doering <gert@green=
ie=2Emuc=2Ede>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=
=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-=
Attention: Gert Doering <gert@greenie=2Emuc=2Ede>

--sB7ihvKdqRI=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Gert Doering=2E </p>
<p>Frank Lichtenhe=
ld <strong>uploaded patch set #2</strong> to this change=2E</p><p><a href=
=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2457?usp=3Demail">View Chang=
e</a></p><p>The following approvals got outdated and were removed:
Code-Rev=
iew+2 by Gert Doering</p><pre class=3D"blocks" style=3D"font-family: monosp=
ace,monospace; white-space: pre-wrap;">pool: Fix sign conversion warnings<b=
r><br>Mostly requires casting, but try to simplify the<br>code as well=2E<b=
r><br>Also resolves some cppcheck shiftTooManyBitsSigned<br>warnings=2E<br>=
<br>Change-Id: I9fd98200430d5f3ab006a51d38704a4191983d87<br>Signed-off-by: =
Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt;<br>---<br>M src/openvpn/p=
ool=2Ec<br>1 file changed, 29 insertions(+), 34 deletions(-)<br><br></pre><=
pre class=3D"blocks" style=3D"font-family: monospace,monospace; white-space=
: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/chang=
es/57/2457/2</pre><pre style=3D"font-family: monospace,monospace; white-spa=
ce: pre-wrap;"><span>diff --git a/src/openvpn/pool=2Ec b/src/openvpn/pool=
=2Ec</span><br><span>index e4fc082=2E=2E6f7cbb0 100644</span><br><span>--- =
a/src/openvpn/pool=2Ec</span><br><span>+++ b/src/openvpn/pool=2Ec</span><br=
><span>@@ -151,11 +151,6 @@</span><br><span>     return ret;</span><br><spa=
n> }</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-#if defined(__GNUC__) || defined(__clang__)</span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-#pragma GCC diagnostic push</span><br><span style=3D=
"color: hsl(0, 100%, 40%);">-#pragma GCC diagnostic ignored &quot;-Wsign-co=
nversion&quot;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#endif<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span> stru=
ct ifconfig_pool *</span><br><span> ifconfig_pool_init(const bool ipv4_pool=
, enum pool_type type, in_addr_t start, in_addr_t end,</span><br><span>    =
                const bool duplicate_cn, const bool ipv6_pool, const struct=
 in6_addr ipv6_base,</span><br><span>@@ -179,12 +174,12 @@</span><br><span>=
         {</span><br><span>             case IFCONFIG_POOL_30NET:</span><br=
><span>                 pool-&gt;ipv4=2Ebase =3D start &amp; ~3u;</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-                pool_ipv4_size =
=3D (((end | 3) + 1) - pool-&gt;ipv4=2Ebase) &gt;&gt; 2;</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+                pool_ipv4_size =3D (in=
t)((((end | 3) + 1) - pool-&gt;ipv4=2Ebase) &gt;&gt; 2);</span><br><span>  =
               break;</span><br><span> </span><br><span>             case I=
FCONFIG_POOL_INDIV:</span><br><span>                 pool-&gt;ipv4=2Ebase =
=3D start;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-           =
     pool_ipv4_size =3D end - start + 1;</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+                pool_ipv4_size =3D (int)(end - start +=
 1);</span><br><span>                 break;</span><br><span> </span><br><s=
pan>             default:</span><br><span>@@ -212,10 +207,11 @@</span><br><=
span>          * integer form</span><br><span>          */</span><br><span>=
         uint32_t base =3D in6_addr_low32(&amp;ipv6_base);</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+        int used_bits =3D 128 - ipv6=
_netbits;</span><br><span>         /* some bits of the last 4 bytes may sti=
ll be part of the network</span><br><span>          * portion of the addres=
s, therefore we need to set them to 0</span><br><span>          */</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-        if ((128 - ipv6_netbit=
s) &lt; 32)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
if (used_bits &lt; 32)</span><br><span>         {</span><br><span>         =
    /* extract only the bits that are really part of the host portion of</s=
pan><br><span>              * the address=2E</span><br><span>@@ -224,7 +220=
,7 @@</span><br><span>              * the following operation first compute=
s mask=3D0x3fffff and then</span><br><span>              * uses mask to ext=
ract the wanted bits from base</span><br><span>              */</span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-            uint32_t mask =3D (1 =
&lt;&lt; (128 - ipv6_netbits)) - 1;</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+            uint32_t mask =3D (1u &lt;&lt; used_bits) - 1;<=
/span><br><span>             base &amp;=3D mask;</span><br><span>         }=
</span><br><span> </span><br><span>@@ -248,7 +244,7 @@</span><br><span>    =
     }</span><br><span> </span><br><span>         pool_ipv6_size =3D</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-            ipv6_netbits &gt=
;=3D 112 ? (1 &lt;&lt; (128 - ipv6_netbits)) - base : IFCONFIG_POOL_MAX;</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+            used_bits =
&lt;=3D 16 ? (int)((1u &lt;&lt; used_bits) - base) : IFCONFIG_POOL_MAX;</sp=
an><br><span> </span><br><span>         if (pool_ipv6_size &lt; 2)</span><b=
r><span>         {</span><br><span>@@ -289,8 +285,7 @@</span><br><span>    =
 }</span><br><span> </span><br><span>     ASSERT(pool-&gt;size &gt; 0);</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=3D=
"color: hsl(0, 100%, 40%);">-    ALLOC_ARRAY_CLEAR(pool-&gt;list, struct if=
config_pool_entry, pool-&gt;size);</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    ALLOC_ARRAY_CLEAR(pool-&gt;list, struct ifconfig_pool_en=
try, (size_t)pool-&gt;size);</span><br><span> </span><br><span>     gc_free=
(&amp;gc);</span><br><span>     return pool;</span><br><span>@@ -374,38 +36=
9,38 @@</span><br><span> static ifconfig_pool_handle</span><br><span> ifcon=
fig_pool_ip_base_to_handle(const struct ifconfig_pool *pool, const in_addr_=
t addr)</span><br><span> {</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-    ifconfig_pool_handle ret =3D -1;</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    ifconfig_pool_handle ret;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    if (addr &lt; pool-&gt;ipv4=2Ebase)</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+        return -1;</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    ifconfig_pool_handle diff =3D (ifconfig_pool_handle)(addr - pool-=
&gt;ipv4=2Ebase);</span><br><span> </span><br><span>     switch (pool-&gt;i=
pv4=2Etype)</span><br><span>     {</span><br><span>         case IFCONFIG_P=
OOL_30NET:</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        {</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-            ret =3D (ad=
dr - pool-&gt;ipv4=2Ebase) &gt;&gt; 2;</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+            ret =3D diff &gt;&gt; 2;</span><br><span>   =
          break;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-     =
   }</span><br><span> </span><br><span>         case IFCONFIG_POOL_INDIV:</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-        {</span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-            ret =3D (addr - pool-&g=
t;ipv4=2Ebase);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
        ret =3D diff;</span><br><span>             break;</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-        }</span><br><span> </span><br><=
span>         default:</span><br><span>             ASSERT(0);</span><br><s=
pan>     }</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-    if (ret &lt; 0 || ret &gt;=3D pool-&gt;size)</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    if (ret &gt;=3D pool-&gt;size)</spa=
n><br><span>     {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   =
     ret =3D -1;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
     return -1;</span><br><span>     }</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-</span><br><span>     return ret;</span><br><span> }</span=
><br><span> </span><br><span> static ifconfig_pool_handle</span><br><span> =
ifconfig_pool_ipv6_base_to_handle(const struct ifconfig_pool *pool, const s=
truct in6_addr *in_addr)</span><br><span> {</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-    ifconfig_pool_handle ret;</span><br><span>     ui=
nt32_t base, addr;</span><br><span> </span><br><span>     /* IPv6 pool is a=
lways IFCONFIG_POOL_INDIV=2E</span><br><span>@@ -425,13 +420,17 @@</span><b=
r><span>     base =3D in6_addr_low32(&amp;pool-&gt;ipv6=2Ebase);</span><br>=
<span>     addr =3D in6_addr_low32(in_addr);</span><br><span> </span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">-    ret =3D addr - base;</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-    if (ret &lt; 0 || ret &gt;=
=3D pool-&gt;size)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   if (addr &lt; base)</span><br><span>     {</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-        ret =3D -1;</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+        return -1;</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    ifconfig_pool_handle diff =3D (ifconfig_pool_handle)(addr - ba=
se);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (diff &g=
t;=3D pool-&gt;size)</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        retur=
n -1;</span><br><span>     }</span><br><span> </span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-    return ret;</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    return diff;</span><br><span> }</span><br><span> <=
/span><br><span> static in_addr_t</span><br><span>@@ -445,13 +444,13 @@</sp=
an><br><span>         {</span><br><span>             case IFCONFIG_POOL_30N=
ET:</span><br><span>             {</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-                ret =3D pool-&gt;ipv4=2Ebase + (hand &lt;&lt; =
2);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+                =
ret =3D pool-&gt;ipv4=2Ebase + ((in_addr_t)hand &lt;&lt; 2);</span><br><spa=
n>                 break;</span><br><span>             }</span><br><span> <=
/span><br><span>             case IFCONFIG_POOL_INDIV:</span><br><span>    =
         {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-           =
     ret =3D pool-&gt;ipv4=2Ebase + hand;</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+                ret =3D pool-&gt;ipv4=2Ebase + (in_ad=
dr_t)hand;</span><br><span>                 break;</span><br><span>        =
     }</span><br><span> </span><br><span>@@ -471,7 +470,7 @@</span><br><spa=
n>     /* IPv6 pools are always INDIV (--linear) */</span><br><span>     if=
 (pool-&gt;ipv6=2Eenabled &amp;&amp; hand &gt;=3D 0 &amp;&amp; hand &lt; po=
ol-&gt;size)</span><br><span>     {</span><br><span style=3D"color: hsl(0, =
100%, 40%);">-        ret =3D add_in6_addr(pool-&gt;ipv6=2Ebase, hand);</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+        ret =3D add_in6=
_addr(pool-&gt;ipv6=2Ebase, (uint32_t)hand);</span><br><span>     }</span><=
br><span>     return ret;</span><br><span> }</span><br><span>@@ -712,10 +71=
1,6 @@</span><br><span>     }</span><br><span> }</span><br><span> </span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-#if defined(__GNUC__) || defin=
ed(__clang__)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#pragma =
GCC diagnostic pop</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#en=
dif</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span> =
void</span><br><span> ifconfig_pool_write(struct ifconfig_pool_persist *per=
sist, const struct ifconfig_pool *pool)</span><br><span> {</span><br></pre>=
<p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/245=
7?usp=3Demail">change 2457</a>=2E To unsubscribe, or for help writing mail =
filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Dema=
il">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/Email=
Message"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg=
/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2457?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Chan=
ge"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: newpatc=
hset </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<di=
v style=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"displa=
y:none"> Gerrit-Change-Id: I9fd98200430d5f3ab006a51d38704a4191983d87 </div>=

<div style=3D"display:none"> Gerrit-Change-Number: 2457 </div>
<div style=
=3D"display:none"> Gerrit-PatchSet: 2 </div>
<div style=3D"display:none"> G=
errit-Owner: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div =
style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2=
549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Frank Li=
chtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none=
"> Gerrit-Reviewer: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<di=
v style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=
=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attenti=
on: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"di=
splay:none"> Gerrit-Attention: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;=
 </div>

</body></html>
--sB7ihvKdqRI=--


--===============9190368027795917256==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============9190368027795917256==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============9190368027795917256==--

