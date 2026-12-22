Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B6C4606A31A
	for <openvpn-devel@archiver.kernel.org>; Tue, 22 Dec 2026 22:10:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Hp0C1weV;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=GR8tcAjo;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=OG9toTRf;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=G/NdK3Vw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=MEXhO2N8R8hCxp91kA7gyYYFoZiLLi/6K0tNdhHiGT8=; b=Hp0C1weV4StuBjj3mYDcqcB2rw
	MSTKsjrKnVUqrpWNOHs35VFtMd8xRNb5i60HMay4R0b19G3DListdcAsJfXuhFBREC5N/XvtAFMmM
	DAuL72EEWcKY5vJrob1qlOnVbANlBfEtjhMHYUsMutibaeR+MnUMFdKBIMgaHK5XmG84=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xg849-000000006LH-3eV2;
	Tue, 22 Dec 2026 22:10:41 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xg848-000000006L0-07vo
 for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 22:10:40 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=a4/cB8eKtyHfyt75K2wd1AlYauNKg7SAZp9H4FDPw98=; b=GR8tcAjo+kaPRzOzEzJkNvCYWl
 tGOkhKwI+rSnM1TX9tPfusN+/ff8aX1otuZFImp1u0SzypFm+iKnZQA48PTvynUcsVHHYW4z77+kk
 fZRjLVz42DQ8QEDhtDNvcQNrr71MLfzIfl7KKSB30rLNaor+CL/oxGNqa8U7tsVNrDrg=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=a4/cB8eKtyHfyt75K2wd1AlYauNKg7SAZp9H4FDPw98=; b=OG9toTRfKHiklnDXt1QIhuVc7+
 Y7xMGaO7vV6PdXObREZf0/ZqB87x4Zh7Nn5/alkEtznaBfw2xg31jOw1o1rkWXHMXLjEkxNTViNCA
 biDhDM4HcuMpD6KqMoTuQDguPSk9ANMBH2oWOe6IsKDIBKUUhBO4dlXacvTRkGNig1sE=;
Received: from mail-wr1-f48.google.com ([209.85.221.48])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xg842-000000008Bs-3XL7 for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 22:10:39 +0000
Received: by mail-wr1-f48.google.com with SMTP id
 ffacd0b85a97d-4eeeb4fbd5aso757906f8f.0
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 22 Dec 2026 14:10:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797977428; x=1798582228; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=a4/cB8eKtyHfyt75K2wd1AlYauNKg7SAZp9H4FDPw98=;
 b=G/NdK3Vw42v8o3Z8F5V3koL1aFp+bWOYOt9gNJzTTI58tZ4cThpVs9hboUTII28ySl
 atuYfue8K/u4kFw+4c96sR6VfVJfABJoznC1G4AH4NlcLHXlPYwnf6m6kldtnmJA+Ove
 qyqDZaa3gApTd7ciPK/vWLYMV/7zksZw92aVN2HAuVNV2NlqJVY5P2d7R+rujYxShXiX
 6F9BAvXQ15JZ8tiu8bjUMsQ08z3FO9NfkB8i7L5sWdGpivTh9JfKhHAM8E9u2vkjJTHr
 y6h6wBjnU6vJbnx34lem3RXn4h84MPA6ww84xlzK9OL1ppBfVxCw9hyS9SsshSaeCNFs
 +MbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797977428; x=1798582228;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=a4/cB8eKtyHfyt75K2wd1AlYauNKg7SAZp9H4FDPw98=;
 b=kino6L2y5tT3mUWQgGd5QRtIozaHI0JVaKbwz44IxNeJmrLhF0KUz8KbYaedycu4bJ
 zhe2ptK8kZvDu41LgYCC2Mj2HXdfHB/NWg02JCVcH/dKBMFq3qWvtPgBFH8vqx+x4ijX
 f96CE34kh1aF/1iFplCwGz7tlkAG8hqDnyrLuba9qQdiH0ngfbPIEfxxBiEQkuXoD8Ha
 /KSinsMJ39BFMvpGSoqzd4xz/W6qCu9LqE//mX5i2pzBwlgETwglqi8Kv+VYvAsFDGN9
 5kOMoP7Wm0qIhpicV9yZ106kQu4Zy86Tx4XZZPfiUaYyYNuMVLLvG3rXK7mKAgotio2a
 7hgg==
X-Forwarded-Encrypted: i=1;
 AL+hErHdZX3i9pG2hWXKqgS3PHTtRHrJ3AcqgDPNnrsOLmJb2JzVnJdhJe5A1Kh5/MsHO+V4oZdb3QDRl/5KH9Mn@lists.sourceforge.net
X-Gm-Message-State: AB4q+uHi1lBug9rQwqN53Utsu5rPnwTgcjADAbYpX5JvXEINaNRs9vK0
 ARFBlIYYg0OHu8j/WNbb36cZPZ6PqeEhYXcaEHey1i/Wh7dC1kIZWZs5+rTDzPYcUZlnb95BXRV
 ioL/6NhsQuRETSD1nWi0a3wjYeLq9v7yll1HHJI8BX5vdAVYz8EL/fmKfVxjJJCZYZDud
X-Gm-Gg: AZFdTZfsfh+FQRdI82dzxXXrllx9co2uJs/vBr7uKkIiP5EId9Xld1quFQNLpwbJ+ZJ
 ZtDzjQGx9YEzndrO3IflkADcdPhDYtRderfUCRHoFPArtJCJZ3JDPQKKKk3C35q919quehkCCda
 8Gqe9oONjNBik0F1SqxdrydaZFIfR5uEJGLqE5MUDKonX56aIET3S7IMKUV4nyo5pjd/HrW6LVv
 2qHJcwAI6v8Ia73wuWEJEl0ef6T2VTrwmQne4yBGq5OHf0MXNC2Kq4H+cZDgATOAWN+2JjrMHK1
 aBApIGwjmavsIwnWLoijwOA9u6JMYXcbA6kFwdCY7+57EgF+jBpQtZ47rE+paOU0D+6lVp1BaZW
 BC2BqFlsViQRYAfqj27JSeW9kGT0kZl/KEDa3YAvkExokGObRLlE1Ay97ZVDJ55ht9kdNIkDUpT
 M8lcBgIZgXTk0rxQEL4QuaXg/ohqmyW4OVrBMj5RicGC5tvEVtxJDCYgNtAwKI5QI4HoHdRKqGQ
 7V5dTl8Bm1LyIo8h8f7Te9Uk48N/XJubloaGB2Ff6y7BEAb0tjZ7PoY6Klo92qgg1rKb+ghIOnD
 E7O5O8mJLpuAev+g4vwXOq3E82LwlvJlEsPH4b4cJX3cviKxOGEZ08o517zpRjoyTgVaiRVBoRd
 tJpffpDK5Yd8JI8cZJinqoWyLpIfDAbnuSKp8bmjcuYk2wyorJot/rjGuxyZuyTSO82d+usN/MX
 KLwNYfxNyJmKk+3CLtnkarw0bxB3SXxy8i8FGVqg==
X-Received: by 2002:a05:600c:3e85:b0:4bd:86e1:712c with SMTP id
 5b1f17b1804b1-4bdcf8dc30bmr60636285e9.27.1797977428161; 
 Tue, 22 Dec 2026 14:10:28 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb734a072sm246901525e9.8.2026.12.22.14.10.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 14:10:27 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 22 Dec 2026 22:10:27 +0000
To: Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: merged
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: I9fd98200430d5f3ab006a51d38704a4191983d87
X-Gerrit-Change-Number: 2457
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2457?usp=email>
X-Gerrit-Commit: 8a0a6a1561040b96868d00d04ae927fc7388bab8
In-Reply-To: <gerrit.1797874601000.I9fd98200430d5f3ab006a51d38704a4191983d87@gerrit.openvpn.net>
References: <gerrit.1797874601000.I9fd98200430d5f3ab006a51d38704a4191983d87@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3ODc0NjAxMDAwLkk5ZmQ5ODIwMDQzMGQ1ZjNhYjAwNmE1MWQzODcwNGE0MTkxOTgzZDg3QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <c1b27126f0e5f34c407b7e3e0565372ff18ab7cd-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xg842-000000008Bs-3XL7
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
From: "Gert Doering \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: gert@greenie.muc.de, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, frank@lichtenheld.com
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============2595979592533342169=="
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2595979592533342169==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="SLWZ+wQLtEA="; charset=UTF-8

--SLWZ+wQLtEA=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has submitted this change=2E ( https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2457?usp=3Demail )

Change subject: pool: Fix sign conversion w=
arnings
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

pool=
: Fix sign conversion warnings

Mostly requires casting, but try to simplif=
y the
code as well=2E

Also resolves some cppcheck shiftTooManyBitsSigned
w=
arnings=2E

Change-Id: I9fd98200430d5f3ab006a51d38704a4191983d87
Signed-off=
-by: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Acked-by: Gert Doering <ge=
rt@greenie=2Emuc=2Ede>
Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn=
/+/2457
Message-Id: <20261222170403=2E28277-1-gert@greenie=2Emuc=2Ede>
URL:=
 https://lore=2Ekernel=2Eorg/openvpn-devel/20261222170403=2E28277-1-gert@gr=
eenie=2Emuc=2Ede
Signed-off-by: Gert Doering <gert@greenie=2Emuc=2Ede>
---
=
M src/openvpn/pool=2Ec
1 file changed, 29 insertions(+), 34 deletions(-)


=


diff --git a/src/openvpn/pool=2Ec b/src/openvpn/pool=2Ec
index 9ee7601=2E=
=2Eb07492a 100644
--- a/src/openvpn/pool=2Ec
+++ b/src/openvpn/pool=2Ec
@@ =
-151,11 +151,6 @@
     return ret;
 }
 
-#if defined(__GNUC__) || defined(_=
_clang__)
-#pragma GCC diagnostic push
-#pragma GCC diagnostic ignored "-Ws=
ign-conversion"
-#endif
-
 struct ifconfig_pool *
 ifconfig_pool_init(const=
 bool ipv4_pool, enum pool_type type, in_addr_t start, in_addr_t end,
     =
               const bool duplicate_cn, const bool ipv6_pool, const struct =
in6_addr ipv6_base,
@@ -179,12 +174,12 @@
         {
             case IFCO=
NFIG_POOL_30NET:
                 pool->ipv4=2Ebase =3D start & ~3u;
-     =
           pool_ipv4_size =3D (((end | 3) + 1) - pool->ipv4=2Ebase) >> 2;
+=
                pool_ipv4_size =3D (int)((((end | 3) + 1) - pool->ipv4=2Eba=
se) >> 2);
                 break;
 
             case IFCONFIG_POOL_INDIV:=

                 pool->ipv4=2Ebase =3D start;
-                pool_ipv4_s=
ize =3D end - start + 1;
+                pool_ipv4_size =3D (int)(end - st=
art + 1);
                 break;
 
             default:
@@ -212,10 +207,1=
1 @@
          * integer form
          */
         uint32_t base =3D in6_a=
ddr_low32(&ipv6_base);
+        int used_bits =3D 128 - ipv6_netbits;
     =
    /* some bits of the last 4 bytes may still be part of the network
     =
     * portion of the address, therefore we need to set them to 0
         =
 */
-        if ((128 - ipv6_netbits) < 32)
+        if (used_bits < 32)
  =
       {
             /* extract only the bits that are really part of the =
host portion of
              * the address=2E
@@ -224,7 +220,7 @@
        =
      * the following operation first computes mask=3D0x3fffff and then
   =
           * uses mask to extract the wanted bits from base
              *=
/
-            uint32_t mask =3D (1 << (128 - ipv6_netbits)) - 1;
+        =
    uint32_t mask =3D (1u << used_bits) - 1;
             base &=3D mask;
 =
        }
 
@@ -248,7 +244,7 @@
         }
 
         pool_ipv6_size =3D
- =
           ipv6_netbits >=3D 112 ? (1 << (128 - ipv6_netbits)) - base : IFC=
ONFIG_POOL_MAX;
+            used_bits <=3D 16 ? (int)((1u << used_bits) - =
base) : IFCONFIG_POOL_MAX;
 
         if (pool_ipv6_size < 2)
         {
@@=
 -289,8 +285,7 @@
     }
 
     ASSERT(pool->size > 0);
-
-    ALLOC_ARRAY_=
CLEAR(pool->list, struct ifconfig_pool_entry, pool->size);
+    ALLOC_ARRAY=
_CLEAR(pool->list, struct ifconfig_pool_entry, (size_t)pool->size);
 
     =
gc_free(&gc);
     return pool;
@@ -374,38 +369,38 @@
 static ifconfig_pool=
_handle
 ifconfig_pool_ip_base_to_handle(const struct ifconfig_pool *pool, =
const in_addr_t addr)
 {
-    ifconfig_pool_handle ret =3D -1;
+    ifconfi=
g_pool_handle ret;
+
+    if (addr < pool->ipv4=2Ebase)
+    {
+        ret=
urn -1;
+    }
+    ifconfig_pool_handle diff =3D (ifconfig_pool_handle)(ad=
dr - pool->ipv4=2Ebase);
 
     switch (pool->ipv4=2Etype)
     {
         =
case IFCONFIG_POOL_30NET:
-        {
-            ret =3D (addr - pool->ipv=
4=2Ebase) >> 2;
+            ret =3D diff >> 2;
             break;
-      =
  }
 
         case IFCONFIG_POOL_INDIV:
-        {
-            ret =3D (a=
ddr - pool->ipv4=2Ebase);
+            ret =3D diff;
             break;
- =
       }
 
         default:
             ASSERT(0);
     }
 
-    if (ret =
< 0 || ret >=3D pool->size)
+    if (ret >=3D pool->size)
     {
-        r=
et =3D -1;
+        return -1;
     }
-
     return ret;
 }
 
 static ifcon=
fig_pool_handle
 ifconfig_pool_ipv6_base_to_handle(const struct ifconfig_po=
ol *pool, const struct in6_addr *in_addr)
 {
-    ifconfig_pool_handle ret;=

     uint32_t base, addr;
 
     /* IPv6 pool is always IFCONFIG_POOL_INDI=
V=2E
@@ -425,13 +420,17 @@
     base =3D in6_addr_low32(&pool->ipv6=2Ebase)=
;
     addr =3D in6_addr_low32(in_addr);
 
-    ret =3D addr - base;
-    i=
f (ret < 0 || ret >=3D pool->size)
+    if (addr < base)
     {
-        re=
t =3D -1;
+        return -1;
+    }
+    ifconfig_pool_handle diff =3D (if=
config_pool_handle)(addr - base);
+    if (diff >=3D pool->size)
+    {
+  =
      return -1;
     }
 
-    return ret;
+    return diff;
 }
 
 static i=
n_addr_t
@@ -445,13 +444,13 @@
         {
             case IFCONFIG_POOL_3=
0NET:
             {
-                ret =3D pool->ipv4=2Ebase + (hand << =
2);
+                ret =3D pool->ipv4=2Ebase + ((in_addr_t)hand << 2);
  =
               break;
             }
 
             case IFCONFIG_POOL_INDI=
V:
             {
-                ret =3D pool->ipv4=2Ebase + hand;
+     =
           ret =3D pool->ipv4=2Ebase + (in_addr_t)hand;
                 br=
eak;
             }
 
@@ -471,7 +470,7 @@
     /* IPv6 pools are always IND=
IV (--linear) */
     if (pool->ipv6=2Eenabled && hand >=3D 0 && hand < poo=
l->size)
     {
-        ret =3D add_in6_addr(pool->ipv6=2Ebase, hand);
+  =
      ret =3D add_in6_addr(pool->ipv6=2Ebase, (uint32_t)hand);
     }
     =
return ret;
 }
@@ -712,10 +711,6 @@
     }
 }
 
-#if defined(__GNUC__) || d=
efined(__clang__)
-#pragma GCC diagnostic pop
-#endif
-
 void
 ifconfig_poo=
l_write(struct ifconfig_pool_persist *persist, const struct ifconfig_pool *=
pool)
 {

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/245=
7?usp=3Demail
To unsubscribe, or for help writing mail filters, visit https=
://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: merged
=
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I9fd9820043=
0d5f3ab006a51d38704a4191983d87
Gerrit-Change-Number: 2457
Gerrit-PatchSet: =
3
Gerrit-Owner: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer=
: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Frank Lichtenh=
eld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: Gert Doering <gert@greenie=
=2Emuc=2Ede>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2E=
net>

--SLWZ+wQLtEA=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>submitted</strong> this change=2E</p><p><a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2457?usp=3Demail">View Change</a></p><div style=3D"w=
hite-space:pre-wrap"></div><pre class=3D"blocks" style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;">pool: Fix sign conversion warnings=
<br><br>Mostly requires casting, but try to simplify the<br>code as well=2E=
<br><br>Also resolves some cppcheck shiftTooManyBitsSigned<br>warnings=2E<b=
r><br>Change-Id: I9fd98200430d5f3ab006a51d38704a4191983d87<br>Signed-off-by=
: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt;<br>Acked-by: Gert Doeri=
ng &lt;gert@greenie=2Emuc=2Ede&gt;<br>Gerrit URL: https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2457<br>Message-Id: &lt;20261222170403=2E28277-1-gert@gr=
eenie=2Emuc=2Ede&gt;<br>URL: https://lore=2Ekernel=2Eorg/openvpn-devel/2026=
1222170403=2E28277-1-gert@greenie=2Emuc=2Ede<br>Signed-off-by: Gert Doering=
 &lt;gert@greenie=2Emuc=2Ede&gt;<br>---<br>M src/openvpn/pool=2Ec<br>1 file=
 changed, 29 insertions(+), 34 deletions(-)<br><br></pre>
<pre style=3D"fon=
t-family: monospace,monospace; white-space: pre-wrap;"><span>diff --git a/s=
rc/openvpn/pool=2Ec b/src/openvpn/pool=2Ec</span><br><span>index 9ee7601=2E=
=2Eb07492a 100644</span><br><span>--- a/src/openvpn/pool=2Ec</span><br><spa=
n>+++ b/src/openvpn/pool=2Ec</span><br><span>@@ -151,11 +151,6 @@</span><br=
><span>     return ret;</span><br><span> }</span><br><span> </span><br><spa=
n style=3D"color: hsl(0, 100%, 40%);">-#if defined(__GNUC__) || defined(__c=
lang__)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#pragma GCC di=
agnostic push</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#pragma =
GCC diagnostic ignored &quot;-Wsign-conversion&quot;</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-#endif</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-</span><br><span> struct ifconfig_pool *</span><br><span> =
ifconfig_pool_init(const bool ipv4_pool, enum pool_type type, in_addr_t sta=
rt, in_addr_t end,</span><br><span>                    const bool duplicate=
_cn, const bool ipv6_pool, const struct in6_addr ipv6_base,</span><br><span=
>@@ -179,12 +174,12 @@</span><br><span>         {</span><br><span>         =
    case IFCONFIG_POOL_30NET:</span><br><span>                 pool-&gt;ipv=
4=2Ebase =3D start &amp; ~3u;</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-                pool_ipv4_size =3D (((end | 3) + 1) - pool-&gt;ipv4=
=2Ebase) &gt;&gt; 2;</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+                pool_ipv4_size =3D (int)((((end | 3) + 1) - pool-&gt;ipv4=
=2Ebase) &gt;&gt; 2);</span><br><span>                 break;</span><br><sp=
an> </span><br><span>             case IFCONFIG_POOL_INDIV:</span><br><span=
>                 pool-&gt;ipv4=2Ebase =3D start;</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-                pool_ipv4_size =3D end - start =
+ 1;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+               =
 pool_ipv4_size =3D (int)(end - start + 1);</span><br><span>               =
  break;</span><br><span> </span><br><span>             default:</span><br>=
<span>@@ -212,10 +207,11 @@</span><br><span>          * integer form</span>=
<br><span>          */</span><br><span>         uint32_t base =3D in6_addr_=
low32(&amp;ipv6_base);</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+        int used_bits =3D 128 - ipv6_netbits;</span><br><span>         /=
* some bits of the last 4 bytes may still be part of the network</span><br>=
<span>          * portion of the address, therefore we need to set them to =
0</span><br><span>          */</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-        if ((128 - ipv6_netbits) &lt; 32)</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+        if (used_bits &lt; 32)</span><br><sp=
an>         {</span><br><span>             /* extract only the bits that ar=
e really part of the host portion of</span><br><span>              * the ad=
dress=2E</span><br><span>@@ -224,7 +220,7 @@</span><br><span>              =
* the following operation first computes mask=3D0x3fffff and then</span><br=
><span>              * uses mask to extract the wanted bits from base</span=
><br><span>              */</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-            uint32_t mask =3D (1 &lt;&lt; (128 - ipv6_netbits)) - 1;<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+            uint32_t=
 mask =3D (1u &lt;&lt; used_bits) - 1;</span><br><span>             base &a=
mp;=3D mask;</span><br><span>         }</span><br><span> </span><br><span>@=
@ -248,7 +244,7 @@</span><br><span>         }</span><br><span> </span><br><=
span>         pool_ipv6_size =3D</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-            ipv6_netbits &gt;=3D 112 ? (1 &lt;&lt; (128 - ipv6_n=
etbits)) - base : IFCONFIG_POOL_MAX;</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+            used_bits &lt;=3D 16 ? (int)((1u &lt;&lt; used=
_bits) - base) : IFCONFIG_POOL_MAX;</span><br><span> </span><br><span>     =
    if (pool_ipv6_size &lt; 2)</span><br><span>         {</span><br><span>@=
@ -289,8 +285,7 @@</span><br><span>     }</span><br><span> </span><br><span=
>     ASSERT(pool-&gt;size &gt; 0);</span><br><span style=3D"color: hsl(0, =
100%, 40%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    ALL=
OC_ARRAY_CLEAR(pool-&gt;list, struct ifconfig_pool_entry, pool-&gt;size);</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    ALLOC_ARRAY_CLEAR=
(pool-&gt;list, struct ifconfig_pool_entry, (size_t)pool-&gt;size);</span><=
br><span> </span><br><span>     gc_free(&amp;gc);</span><br><span>     retu=
rn pool;</span><br><span>@@ -374,38 +369,38 @@</span><br><span> static ifco=
nfig_pool_handle</span><br><span> ifconfig_pool_ip_base_to_handle(const str=
uct ifconfig_pool *pool, const in_addr_t addr)</span><br><span> {</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-    ifconfig_pool_handle ret =
=3D -1;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    ifconfig=
_pool_handle ret;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (addr &lt; poo=
l-&gt;ipv4=2Ebase)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        return =
-1;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    ifconfig_pool_handle diff =
=3D (ifconfig_pool_handle)(addr - pool-&gt;ipv4=2Ebase);</span><br><span> <=
/span><br><span>     switch (pool-&gt;ipv4=2Etype)</span><br><span>     {</=
span><br><span>         case IFCONFIG_POOL_30NET:</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-        {</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-            ret =3D (addr - pool-&gt;ipv4=2Ebase) &gt;&gt; =
2;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            ret =
=3D diff &gt;&gt; 2;</span><br><span>             break;</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-        }</span><br><span> </span><br><s=
pan>         case IFCONFIG_POOL_INDIV:</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-        {</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-            ret =3D (addr - pool-&gt;ipv4=2Ebase);</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+            ret =3D diff;</span><br><sp=
an>             break;</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-        }</span><br><span> </span><br><span>         default:</span><br><s=
pan>             ASSERT(0);</span><br><span>     }</span><br><span> </span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-    if (ret &lt; 0 || ret &g=
t;=3D pool-&gt;size)</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    if (ret &gt;=3D pool-&gt;size)</span><br><span>     {</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-        ret =3D -1;</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+        return -1;</span><br><span>   =
  }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span> =
    return ret;</span><br><span> }</span><br><span> </span><br><span> stati=
c ifconfig_pool_handle</span><br><span> ifconfig_pool_ipv6_base_to_handle(c=
onst struct ifconfig_pool *pool, const struct in6_addr *in_addr)</span><br>=
<span> {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    ifconfig_=
pool_handle ret;</span><br><span>     uint32_t base, addr;</span><br><span>=
 </span><br><span>     /* IPv6 pool is always IFCONFIG_POOL_INDIV=2E</span>=
<br><span>@@ -425,13 +420,17 @@</span><br><span>     base =3D in6_addr_low3=
2(&amp;pool-&gt;ipv6=2Ebase);</span><br><span>     addr =3D in6_addr_low32(=
in_addr);</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-    ret =3D addr - base;</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-    if (ret &lt; 0 || ret &gt;=3D pool-&gt;size)</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    if (addr &lt; base)</span><br><sp=
an>     {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        ret =
=3D -1;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        retu=
rn -1;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    ifconfig_pool_handle di=
ff =3D (ifconfig_pool_handle)(addr - base);</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    if (diff &gt;=3D pool-&gt;size)</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+        return -1;</span><br><span>     }</span><=
br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-    return =
ret;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    return diff=
;</span><br><span> }</span><br><span> </span><br><span> static in_addr_t</s=
pan><br><span>@@ -445,13 +444,13 @@</span><br><span>         {</span><br><s=
pan>             case IFCONFIG_POOL_30NET:</span><br><span>             {</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-                ret =3D=
 pool-&gt;ipv4=2Ebase + (hand &lt;&lt; 2);</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+                ret =3D pool-&gt;ipv4=2Ebase + ((in_=
addr_t)hand &lt;&lt; 2);</span><br><span>                 break;</span><br>=
<span>             }</span><br><span> </span><br><span>             case IF=
CONFIG_POOL_INDIV:</span><br><span>             {</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-                ret =3D pool-&gt;ipv4=2Ebase + =
hand;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+              =
  ret =3D pool-&gt;ipv4=2Ebase + (in_addr_t)hand;</span><br><span>         =
        break;</span><br><span>             }</span><br><span> </span><br><=
span>@@ -471,7 +470,7 @@</span><br><span>     /* IPv6 pools are always INDI=
V (--linear) */</span><br><span>     if (pool-&gt;ipv6=2Eenabled &amp;&amp;=
 hand &gt;=3D 0 &amp;&amp; hand &lt; pool-&gt;size)</span><br><span>     {<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-        ret =3D add_in=
6_addr(pool-&gt;ipv6=2Ebase, hand);</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+        ret =3D add_in6_addr(pool-&gt;ipv6=2Ebase, (uint32_=
t)hand);</span><br><span>     }</span><br><span>     return ret;</span><br>=
<span> }</span><br><span>@@ -712,10 +711,6 @@</span><br><span>     }</span>=
<br><span> }</span><br><span> </span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-#if defined(__GNUC__) || defined(__clang__)</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-#pragma GCC diagnostic pop</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-#endif</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-</span><br><span> void</span><br><span> ifconfig_pool=
_write(struct ifconfig_pool_persist *persist, const struct ifconfig_pool *p=
ool)</span><br><span> {</span><br></pre><p>To view, visit <a href=3D"https:=
//gerrit=2Eopenvpn=2Enet/c/openvpn/+/2457?usp=3Demail">change 2457</a>=2E T=
o unsubscribe, or for help writing mail filters, visit <a href=3D"https://g=
errit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemsco=
pe itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D=
"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url"=
 href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2457?usp=3Demail"/><met=
a itemprop=3D"name" content=3D"View Change"/></div></div>

<div style=3D"di=
splay:none"> Gerrit-MessageType: merged </div>
<div style=3D"display:none">=
 Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch:=
 master </div>
<div style=3D"display:none"> Gerrit-Change-Id: I9fd98200430d=
5f3ab006a51d38704a4191983d87 </div>
<div style=3D"display:none"> Gerrit-Cha=
nge-Number: 2457 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 3 </d=
iv>
<div style=3D"display:none"> Gerrit-Owner: Frank Lichtenheld &lt;frank@=
lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: =
Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"displa=
y:none"> Gerrit-Reviewer: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt;=
 </div>
<div style=3D"display:none"> Gerrit-Reviewer: Gert Doering &lt;gert=
@greenie=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"> Gerrit-CC: open=
vpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>

</body></=
html>
--SLWZ+wQLtEA=--


--===============2595979592533342169==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============2595979592533342169==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============2595979592533342169==--

