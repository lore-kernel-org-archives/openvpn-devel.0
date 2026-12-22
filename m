Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5583606A31A
	for <openvpn-devel@archiver.kernel.org>; Tue, 22 Dec 2026 22:10:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=T2PuWJqt;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=VuZATt7Z;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Y1YN4szy;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=SeFqN8JH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=zsH/OhL0QD7kAfHLX8hHrAniJm7rVmoz8wGil2FnA9E=; b=T2PuWJqtSHJCF/ZwT8efBjZg8b
	H5QfOOTRkJtzzvRHKm35sMkGjh2zf025NSAjqryHewYva/1W554oODlQvYDujSIAGUN7MXLnh+BC9
	taALt3oJ57Ek4eoGeOxVAO0ur7BFSRZ69z2Qoh5Ltk0hOr3BODywqwF9MHtJ4sZ+48o4=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xg847-000000004pI-2Bkc;
	Tue, 22 Dec 2026 22:10:39 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xg846-000000004pA-16N1
 for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 22:10:38 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=iKMNP5hZYoSKFe8HaWYnrmLxecxFPBeyxmVp6OJ4kFw=; b=VuZATt7ZZIYxXDCxn+FLYnqkEZ
 DSHGwC66K6YyLUXJ3ZysXoUnfRGTJT8kuf7ONo7FwcBrI7VJjcXKfS2U5B9rP70cO5h7Cp/jZ1GGs
 A3u71eC7vGcQyCHAV2ApWEqrIevorE3hi/OF1sd4sIjtctpW8bH+6LGISsF1AdK7Xe1M=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=iKMNP5hZYoSKFe8HaWYnrmLxecxFPBeyxmVp6OJ4kFw=; b=Y1YN4szyBnRHjjxk4f4A3EQuHA
 mBk1eH7LD4yIk8k3B+z5HBQreCuXxhoXL9vkj8oANtCOFwWOIAYe2Xhgq1iXnV87YLooh+aQq2pIq
 2yRZxH8e36hc3P8C24iZbOviOUbdSvHZzQyeYSZhmMjDlhqPqwpO3L+EYIfwFZUnNCYs=;
Received: from mail-wm1-f52.google.com ([209.85.128.52])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xg842-000000008Bq-0tJI for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 22:10:38 +0000
Received: by mail-wm1-f52.google.com with SMTP id
 5b1f17b1804b1-4bd92ae9808so10555995e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 22 Dec 2026 14:10:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797977428; x=1798582228; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=iKMNP5hZYoSKFe8HaWYnrmLxecxFPBeyxmVp6OJ4kFw=;
 b=SeFqN8JHGudyt4t6O6R1cPiG1D7fiPtPKYOrmZ2b4xOBu+uKGgRq0ijiyw1t1pq7n5
 8ZIpEMBOqDqBCcvy64qBFZSN7W7dy1NQ52qh4gUMIGA6eUbojYTC0wD/Y5NSUhcW46+i
 9FpSzR767ks44S4WaNejrS069Gp7HPFG1+eArDLKoGdIywR4xJLPG6BrZu28Mrn2qtWL
 Ks2A8sfj0BCyxWoOoqo4TLH2OSdronxu4tMDWefBFONAsNerenRw0/axPRazndTCtDuv
 frqwvXx/79tLMLNjEsbDs61/xcdjmfCWLUEw4TP9n6Mwfg/OwWPTdNP+yhsMZdy/KAoI
 xYLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797977428; x=1798582228;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=iKMNP5hZYoSKFe8HaWYnrmLxecxFPBeyxmVp6OJ4kFw=;
 b=QsbV6TvZ9a4TcUweClnRv8lVMjDEoIu2DluhSuqqbJR5hbVxN+e2IvXDQRIO17mC4U
 zPGKfv205nDMVvbHR3e9+95vzdiaGXT+C1uN+I1pqK9LDdhrR2LOXg3Xvvb4DniBWOCJ
 XtLsdshqek91MAiFRIMhnaIyLnLHPh86d9iXDE6rtMu0BpXOzJqfJ97DsUZgFJu+YDHG
 EYfKZ6DV1v+vseY4F9HVKwY+v/1U+jI8+TiNpWN2OUlJM1IWcrYMivcoCVINQTn4X3kZ
 C6J9b/XQUMGUgYSFwJHb0I20deWmNtk0/3YSWxnLQ/KpW9R35UrHJoabbewS6xnfQzwd
 zlcw==
X-Gm-Message-State: AB4q+uFvua/LeE/HtR+SgPlL1TYXVxCDGfBPy+mBEjlst5usP3S3LE3+
 B2BDG0kAfwNFrFc90m8/oI58fps9xz4zZtvXId/NCbjK/aT7Cz+3M7VEBFIhMzznTR5z8tFvwmE
 sDARJLyLnA8QAd4ZLenGijmUNc05IzJ48hRU/nYXEAO9YtOxwo/ZcowBLSkTcqE6vPmDykFu2RS
 WjGqHGjQ==
X-Gm-Gg: AZFdTZfZcLLNz5vPBi9IAbU9kpAFJJkXrD9XUbV8UgLJZajClVnYTuP4IXIsItDYHMD
 OuMKuyOneeiLHxrQ108TTgDm0tXZN4hHIJDtsfOa8807bkUaZkeDhNdjiJ2Wq791HfgcfUmaDHL
 PpIK4tc7sCqnp0LMWnyGSLcEgDZtDBpLKHy+0qZQMPdfjvFvAYrIQ2P9HS9zyS3m6oFDkURs6+Q
 h0p9grTzW+HBpk2VP0muOhDKYRADX1LfNFPy01l06OQMf/y31Ms/HsdftFPn4AUJrry7r8vAkSm
 N2+VMVxpBnpb8mG2Me67/SJtVr2K3mVjKhJ5pKKMKBGHB4GgoikU8V+Y5/clBK7wJNLzuZIa3vy
 uM9Q/KospDsiXnPPfBVMIJx77cR7e2sxcAYuVew0yIF/3SfD1kvJV1ZEuoKjCXSSLOlTpA0OLRS
 tiDx21lAGutp3hHeLhI8j74L/m5a7ti0R2fUTT77LJcecTso/RiE9hWPeKi9YM3zHBd7Tkb95zt
 ZrM6uuSF+wllvV9lrBU0r9wNQyNlroshFP9/Y5IP5D1UwFGsGUDToDWlmoxHnSaEe1o1z7Taf4u
 YvORgYirCQGQzUK+wQ6Xr67D3rHYZTFrpI7tD5aP9ivtpfavsk/r3EiD7ONFVj9bQV64Gz4alhU
 H8rtv43FsSbbURPC1qSeqwjh0UHBOpAAmFaM1P1oa1Hvmr0GQ1sKSiePnOmMcVCg6YswLSONZLu
 5WSMgm4goRTfrvlun18THpbyhsgEbkVSXip70YPA==
X-Received: by 2002:a05:600c:c107:b0:4bd:828c:2304 with SMTP id
 5b1f17b1804b1-4bdcf85bd45mr55757965e9.1.1797977427449; 
 Tue, 22 Dec 2026 14:10:27 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4efe04844c1sm16796868f8f.6.2026.12.22.14.10.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 14:10:27 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 22 Dec 2026 22:10:26 +0000
To: Frank Lichtenheld <frank@lichtenheld.com>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: I9fd98200430d5f3ab006a51d38704a4191983d87
X-Gerrit-Change-Number: 2457
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2457?usp=email>
X-Gerrit-Commit: 8a0a6a1561040b96868d00d04ae927fc7388bab8
In-Reply-To: <gerrit.1797874601000.I9fd98200430d5f3ab006a51d38704a4191983d87@gerrit.openvpn.net>
References: <gerrit.1797874601000.I9fd98200430d5f3ab006a51d38704a4191983d87@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3ODc0NjAxMDAwLkk5ZmQ5ODIwMDQzMGQ1ZjNhYjAwNmE1MWQzODcwNGE0MTkxOTgzZDg3QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <c1b27126f0e5f34c407b7e3e0565372ff18ab7cd-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xg842-000000008Bq-0tJI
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
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============7736692396700644038=="
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7736692396700644038==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="jIqUjZyJLHo="; charset=UTF-8

--jIqUjZyJLHo=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has uploaded a new patch set (#3) to the change originally cre=
ated by Frank Lichtenheld=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2=
457?usp=3Demail )

The following approvals got outdated and were removed:
C=
ode-Review+2 by Gert Doering


Change subject: pool: Fix sign conversion wa=
rnings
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
  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/57/2457/=
3

diff --git a/src/openvpn/pool=2Ec b/src/openvpn/pool=2Ec
index 9ee7601=
=2E=2Eb07492a 100644
--- a/src/openvpn/pool=2Ec
+++ b/src/openvpn/pool=2Ec
=
@@ -151,11 +151,6 @@
     return ret;
 }
 
-#if defined(__GNUC__) || define=
d(__clang__)
-#pragma GCC diagnostic push
-#pragma GCC diagnostic ignored "=
-Wsign-conversion"
-#endif
-
 struct ifconfig_pool *
 ifconfig_pool_init(co=
nst bool ipv4_pool, enum pool_type type, in_addr_t start, in_addr_t end,
  =
                  const bool duplicate_cn, const bool ipv6_pool, const stru=
ct in6_addr ipv6_base,
@@ -179,12 +174,12 @@
         {
             case I=
FCONFIG_POOL_30NET:
                 pool->ipv4=2Ebase =3D start & ~3u;
-  =
              pool_ipv4_size =3D (((end | 3) + 1) - pool->ipv4=2Ebase) >> 2=
;
+                pool_ipv4_size =3D (int)((((end | 3) + 1) - pool->ipv4=
=2Ebase) >> 2);
                 break;
 
             case IFCONFIG_POOL_I=
NDIV:
                 pool->ipv4=2Ebase =3D start;
-                pool_i=
pv4_size =3D end - start + 1;
+                pool_ipv4_size =3D (int)(end=
 - start + 1);
                 break;
 
             default:
@@ -212,10 +=
207,11 @@
          * integer form
          */
         uint32_t base =3D =
in6_addr_low32(&ipv6_base);
+        int used_bits =3D 128 - ipv6_netbits;
=
         /* some bits of the last 4 bytes may still be part of the network
=
          * portion of the address, therefore we need to set them to 0
    =
      */
-        if ((128 - ipv6_netbits) < 32)
+        if (used_bits < 3=
2)
         {
             /* extract only the bits that are really part of=
 the host portion of
              * the address=2E
@@ -224,7 +220,7 @@
   =
           * the following operation first computes mask=3D0x3fffff and the=
n
              * uses mask to extract the wanted bits from base
          =
    */
-            uint32_t mask =3D (1 << (128 - ipv6_netbits)) - 1;
+   =
         uint32_t mask =3D (1u << used_bits) - 1;
             base &=3D ma=
sk;
         }
 
@@ -248,7 +244,7 @@
         }
 
         pool_ipv6_size =
=3D
-            ipv6_netbits >=3D 112 ? (1 << (128 - ipv6_netbits)) - base=
 : IFCONFIG_POOL_MAX;
+            used_bits <=3D 16 ? (int)((1u << used_bi=
ts) - base) : IFCONFIG_POOL_MAX;
 
         if (pool_ipv6_size < 2)
       =
  {
@@ -289,8 +285,7 @@
     }
 
     ASSERT(pool->size > 0);
-
-    ALLOC_=
ARRAY_CLEAR(pool->list, struct ifconfig_pool_entry, pool->size);
+    ALLOC=
_ARRAY_CLEAR(pool->list, struct ifconfig_pool_entry, (size_t)pool->size);
 =

     gc_free(&gc);
     return pool;
@@ -374,38 +369,38 @@
 static ifconfi=
g_pool_handle
 ifconfig_pool_ip_base_to_handle(const struct ifconfig_pool *=
pool, const in_addr_t addr)
 {
-    ifconfig_pool_handle ret =3D -1;
+    i=
fconfig_pool_handle ret;
+
+    if (addr < pool->ipv4=2Ebase)
+    {
+     =
   return -1;
+    }
+    ifconfig_pool_handle diff =3D (ifconfig_pool_hand=
le)(addr - pool->ipv4=2Ebase);
 
     switch (pool->ipv4=2Etype)
     {
   =
      case IFCONFIG_POOL_30NET:
-        {
-            ret =3D (addr - poo=
l->ipv4=2Ebase) >> 2;
+            ret =3D diff >> 2;
             break;
-=
        }
 
         case IFCONFIG_POOL_INDIV:
-        {
-            ret =
=3D (addr - pool->ipv4=2Ebase);
+            ret =3D diff;
             bre=
ak;
-        }
 
         default:
             ASSERT(0);
     }
 
-    if=
 (ret < 0 || ret >=3D pool->size)
+    if (ret >=3D pool->size)
     {
-   =
     ret =3D -1;
+        return -1;
     }
-
     return ret;
 }
 
 static=
 ifconfig_pool_handle
 ifconfig_pool_ipv6_base_to_handle(const struct ifcon=
fig_pool *pool, const struct in6_addr *in_addr)
 {
-    ifconfig_pool_handl=
e ret;
     uint32_t base, addr;
 
     /* IPv6 pool is always IFCONFIG_POO=
L_INDIV=2E
@@ -425,13 +420,17 @@
     base =3D in6_addr_low32(&pool->ipv6=
=2Ebase);
     addr =3D in6_addr_low32(in_addr);
 
-    ret =3D addr - base=
;
-    if (ret < 0 || ret >=3D pool->size)
+    if (addr < base)
     {
-  =
      ret =3D -1;
+        return -1;
+    }
+    ifconfig_pool_handle diff=
 =3D (ifconfig_pool_handle)(addr - base);
+    if (diff >=3D pool->size)
+ =
   {
+        return -1;
     }
 
-    return ret;
+    return diff;
 }
 
 =
static in_addr_t
@@ -445,13 +444,13 @@
         {
             case IFCONFI=
G_POOL_30NET:
             {
-                ret =3D pool->ipv4=2Ebase + (=
hand << 2);
+                ret =3D pool->ipv4=2Ebase + ((in_addr_t)hand <=
< 2);
                 break;
             }
 
             case IFCONFIG_P=
OOL_INDIV:
             {
-                ret =3D pool->ipv4=2Ebase + hand=
;
+                ret =3D pool->ipv4=2Ebase + (in_addr_t)hand;
           =
      break;
             }
 
@@ -471,7 +470,7 @@
     /* IPv6 pools are al=
ways INDIV (--linear) */
     if (pool->ipv6=2Eenabled && hand >=3D 0 && ha=
nd < pool->size)
     {
-        ret =3D add_in6_addr(pool->ipv6=2Ebase, ha=
nd);
+        ret =3D add_in6_addr(pool->ipv6=2Ebase, (uint32_t)hand);
    =
 }
     return ret;
 }
@@ -712,10 +711,6 @@
     }
 }
 
-#if defined(__GNUC=
__) || defined(__clang__)
-#pragma GCC diagnostic pop
-#endif
-
 void
 ifco=
nfig_pool_write(struct ifconfig_pool_persist *persist, const struct ifconfi=
g_pool *pool)
 {

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openv=
pn/+/2457?usp=3Demail
To unsubscribe, or for help writing mail filters, vis=
it https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType:=
 newpatchset
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id=
: I9fd98200430d5f3ab006a51d38704a4191983d87
Gerrit-Change-Number: 2457
Gerr=
it-PatchSet: 3
Gerrit-Owner: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Ge=
rrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: F=
rank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: Gert Doering <g=
ert@greenie=2Emuc=2Ede>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esou=
rceforge=2Enet>

--jIqUjZyJLHo=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>uploaded patch set #3</strong> to the change originally created by Fran=
k Lichtenheld=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/=
+/2457?usp=3Demail">View Change</a></p><p>The following approvals got outda=
ted and were removed:
Code-Review+2 by Gert Doering</p><pre class=3D"blocks=
" style=3D"font-family: monospace,monospace; white-space: pre-wrap;">pool: =
Fix sign conversion warnings<br><br>Mostly requires casting, but try to sim=
plify the<br>code as well=2E<br><br>Also resolves some cppcheck shiftTooMan=
yBitsSigned<br>warnings=2E<br><br>Change-Id: I9fd98200430d5f3ab006a51d38704=
a4191983d87<br>Signed-off-by: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom=
&gt;<br>Acked-by: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>Gerrit UR=
L: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2457<br>Message-Id: &lt;20261=
222170403=2E28277-1-gert@greenie=2Emuc=2Ede&gt;<br>URL: https://lore=2Ekern=
el=2Eorg/openvpn-devel/20261222170403=2E28277-1-gert@greenie=2Emuc=2Ede<br>=
Signed-off-by: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>---<br>M src=
/openvpn/pool=2Ec<br>1 file changed, 29 insertions(+), 34 deletions(-)<br><=
br></pre><pre class=3D"blocks" style=3D"font-family: monospace,monospace; w=
hite-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn =
refs/changes/57/2457/3</pre><pre style=3D"font-family: monospace,monospace;=
 white-space: pre-wrap;"><span>diff --git a/src/openvpn/pool=2Ec b/src/open=
vpn/pool=2Ec</span><br><span>index 9ee7601=2E=2Eb07492a 100644</span><br><s=
pan>--- a/src/openvpn/pool=2Ec</span><br><span>+++ b/src/openvpn/pool=2Ec</=
span><br><span>@@ -151,11 +151,6 @@</span><br><span>     return ret;</span>=
<br><span> }</span><br><span> </span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-#if defined(__GNUC__) || defined(__clang__)</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-#pragma GCC diagnostic push</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-#pragma GCC diagnostic ignored &quot;=
-Wsign-conversion&quot;</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-#endif</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><s=
pan> struct ifconfig_pool *</span><br><span> ifconfig_pool_init(const bool =
ipv4_pool, enum pool_type type, in_addr_t start, in_addr_t end,</span><br><=
span>                    const bool duplicate_cn, const bool ipv6_pool, con=
st struct in6_addr ipv6_base,</span><br><span>@@ -179,12 +174,12 @@</span><=
br><span>         {</span><br><span>             case IFCONFIG_POOL_30NET:<=
/span><br><span>                 pool-&gt;ipv4=2Ebase =3D start &amp; ~3u;<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-                pool_i=
pv4_size =3D (((end | 3) + 1) - pool-&gt;ipv4=2Ebase) &gt;&gt; 2;</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+                pool_ipv4_siz=
e =3D (int)((((end | 3) + 1) - pool-&gt;ipv4=2Ebase) &gt;&gt; 2);</span><br=
><span>                 break;</span><br><span> </span><br><span>          =
   case IFCONFIG_POOL_INDIV:</span><br><span>                 pool-&gt;ipv4=
=2Ebase =3D start;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   =
             pool_ipv4_size =3D end - start + 1;</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+                pool_ipv4_size =3D (int)(end -=
 start + 1);</span><br><span>                 break;</span><br><span> </spa=
n><br><span>             default:</span><br><span>@@ -212,10 +207,11 @@</sp=
an><br><span>          * integer form</span><br><span>          */</span><b=
r><span>         uint32_t base =3D in6_addr_low32(&amp;ipv6_base);</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+        int used_bits =3D 12=
8 - ipv6_netbits;</span><br><span>         /* some bits of the last 4 bytes=
 may still be part of the network</span><br><span>          * portion of th=
e address, therefore we need to set them to 0</span><br><span>          */<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-        if ((128 - ipv=
6_netbits) &lt; 32)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
        if (used_bits &lt; 32)</span><br><span>         {</span><br><span> =
            /* extract only the bits that are really part of the host porti=
on of</span><br><span>              * the address=2E</span><br><span>@@ -22=
4,7 +220,7 @@</span><br><span>              * the following operation first=
 computes mask=3D0x3fffff and then</span><br><span>              * uses mas=
k to extract the wanted bits from base</span><br><span>              */</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-            uint32_t mask=
 =3D (1 &lt;&lt; (128 - ipv6_netbits)) - 1;</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+            uint32_t mask =3D (1u &lt;&lt; used_bit=
s) - 1;</span><br><span>             base &amp;=3D mask;</span><br><span>  =
       }</span><br><span> </span><br><span>@@ -248,7 +244,7 @@</span><br><s=
pan>         }</span><br><span> </span><br><span>         pool_ipv6_size =
=3D</span><br><span style=3D"color: hsl(0, 100%, 40%);">-            ipv6_n=
etbits &gt;=3D 112 ? (1 &lt;&lt; (128 - ipv6_netbits)) - base : IFCONFIG_PO=
OL_MAX;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            =
used_bits &lt;=3D 16 ? (int)((1u &lt;&lt; used_bits) - base) : IFCONFIG_POO=
L_MAX;</span><br><span> </span><br><span>         if (pool_ipv6_size &lt; 2=
)</span><br><span>         {</span><br><span>@@ -289,8 +285,7 @@</span><br>=
<span>     }</span><br><span> </span><br><span>     ASSERT(pool-&gt;size &g=
t; 0);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><spa=
n style=3D"color: hsl(0, 100%, 40%);">-    ALLOC_ARRAY_CLEAR(pool-&gt;list,=
 struct ifconfig_pool_entry, pool-&gt;size);</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    ALLOC_ARRAY_CLEAR(pool-&gt;list, struct ifconf=
ig_pool_entry, (size_t)pool-&gt;size);</span><br><span> </span><br><span>  =
   gc_free(&amp;gc);</span><br><span>     return pool;</span><br><span>@@ -=
374,38 +369,38 @@</span><br><span> static ifconfig_pool_handle</span><br><s=
pan> ifconfig_pool_ip_base_to_handle(const struct ifconfig_pool *pool, cons=
t in_addr_t addr)</span><br><span> {</span><br><span style=3D"color: hsl(0,=
 100%, 40%);">-    ifconfig_pool_handle ret =3D -1;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    ifconfig_pool_handle ret;</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    if (addr &lt; pool-&gt;ipv4=2Ebase)</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+        return -1;</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    ifconfig_pool_handle diff =3D (ifconfig_pool_handle)(ad=
dr - pool-&gt;ipv4=2Ebase);</span><br><span> </span><br><span>     switch (=
pool-&gt;ipv4=2Etype)</span><br><span>     {</span><br><span>         case =
IFCONFIG_POOL_30NET:</span><br><span style=3D"color: hsl(0, 100%, 40%);">- =
       {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-            r=
et =3D (addr - pool-&gt;ipv4=2Ebase) &gt;&gt; 2;</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+            ret =3D diff &gt;&gt; 2;</span><br=
><span>             break;</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-        }</span><br><span> </span><br><span>         case IFCONFIG_POO=
L_INDIV:</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        {</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-            ret =3D (addr=
 - pool-&gt;ipv4=2Ebase);</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+            ret =3D diff;</span><br><span>             break;</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-        }</span><br><span> </=
span><br><span>         default:</span><br><span>             ASSERT(0);</s=
pan><br><span>     }</span><br><span> </span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-    if (ret &lt; 0 || ret &gt;=3D pool-&gt;size)</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    if (ret &gt;=3D pool-&gt;=
size)</span><br><span>     {</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-        ret =3D -1;</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+        return -1;</span><br><span>     }</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-</span><br><span>     return ret;</span><br><spa=
n> }</span><br><span> </span><br><span> static ifconfig_pool_handle</span><=
br><span> ifconfig_pool_ipv6_base_to_handle(const struct ifconfig_pool *poo=
l, const struct in6_addr *in_addr)</span><br><span> {</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-    ifconfig_pool_handle ret;</span><br><sp=
an>     uint32_t base, addr;</span><br><span> </span><br><span>     /* IPv6=
 pool is always IFCONFIG_POOL_INDIV=2E</span><br><span>@@ -425,13 +420,17 @=
@</span><br><span>     base =3D in6_addr_low32(&amp;pool-&gt;ipv6=2Ebase);<=
/span><br><span>     addr =3D in6_addr_low32(in_addr);</span><br><span> </s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">-    ret =3D addr - base;=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    if (ret &lt; 0 ||=
 ret &gt;=3D pool-&gt;size)</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    if (addr &lt; base)</span><br><span>     {</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-        ret =3D -1;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        return -1;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    ifconfig_pool_handle diff =3D (ifconfig_pool_handle=
)(addr - base);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
if (diff &gt;=3D pool-&gt;size)</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
      return -1;</span><br><span>     }</span><br><span> </span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-    return ret;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    return diff;</span><br><span> }</span=
><br><span> </span><br><span> static in_addr_t</span><br><span>@@ -445,13 +=
444,13 @@</span><br><span>         {</span><br><span>             case IFCO=
NFIG_POOL_30NET:</span><br><span>             {</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-                ret =3D pool-&gt;ipv4=2Ebase + (h=
and &lt;&lt; 2);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
             ret =3D pool-&gt;ipv4=2Ebase + ((in_addr_t)hand &lt;&lt; 2);</=
span><br><span>                 break;</span><br><span>             }</span=
><br><span> </span><br><span>             case IFCONFIG_POOL_INDIV:</span><=
br><span>             {</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-                ret =3D pool-&gt;ipv4=2Ebase + hand;</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+                ret =3D pool-&gt;ipv4=2E=
base + (in_addr_t)hand;</span><br><span>                 break;</span><br><=
span>             }</span><br><span> </span><br><span>@@ -471,7 +470,7 @@</=
span><br><span>     /* IPv6 pools are always INDIV (--linear) */</span><br>=
<span>     if (pool-&gt;ipv6=2Eenabled &amp;&amp; hand &gt;=3D 0 &amp;&amp;=
 hand &lt; pool-&gt;size)</span><br><span>     {</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-        ret =3D add_in6_addr(pool-&gt;ipv6=2Ebas=
e, hand);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        re=
t =3D add_in6_addr(pool-&gt;ipv6=2Ebase, (uint32_t)hand);</span><br><span> =
    }</span><br><span>     return ret;</span><br><span> }</span><br><span>@=
@ -712,10 +711,6 @@</span><br><span>     }</span><br><span> }</span><br><sp=
an> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-#if defined(__GNU=
C__) || defined(__clang__)</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-#pragma GCC diagnostic pop</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-#endif</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</spa=
n><br><span> void</span><br><span> ifconfig_pool_write(struct ifconfig_pool=
_persist *persist, const struct ifconfig_pool *pool)</span><br><span> {</sp=
an><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/=
openvpn/+/2457?usp=3Demail">change 2457</a>=2E To unsubscribe, or for help =
writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/setti=
ngs?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schem=
a=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http:/=
/schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eo=
penvpn=2Enet/c/openvpn/+/2457?usp=3Demail"/><meta itemprop=3D"name" content=
=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-Message=
Type: newpatchset </div>
<div style=3D"display:none"> Gerrit-Project: openv=
pn </div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div st=
yle=3D"display:none"> Gerrit-Change-Id: I9fd98200430d5f3ab006a51d38704a4191=
983d87 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2457 </div=
>
<div style=3D"display:none"> Gerrit-PatchSet: 3 </div>
<div style=3D"disp=
lay:none"> Gerrit-Owner: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; =
</div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-=
openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Review=
er: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"=
display:none"> Gerrit-Reviewer: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt=
; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-=
devel@lists=2Esourceforge=2Enet&gt; </div>

</body></html>
--jIqUjZyJLHo=--


--===============7736692396700644038==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============7736692396700644038==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============7736692396700644038==--

