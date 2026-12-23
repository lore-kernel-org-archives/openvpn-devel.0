Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31EBC606A334
	for <openvpn-devel@archiver.kernel.org>; Wed, 23 Dec 2026 00:00:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=VQ7RmzN3;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=SzSn35jA;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=MHWYLe6j;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=U9M2L3KC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=Aib69MHiBJ9eJqXJAgZfopvTxh0Uin4EeB7NkRQrxUY=; b=VQ7RmzN3ndgpy9jN+o/IwEkz4w
	KRM0G6A1kPS1Ksn4PCtKJANvfiiH1UPxRmxVWVXuqRmRrYxWOmTo2Wv33hsxWDS1+cjJtMePHQeTT
	MeDi00hr98f5/1ZkwWeA7uPSsreZEt3+F43JlV5jIHBf/ZeBB1a+v4jH2ROXSCFZHiak=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xg9mG-000000001IG-3Nj9;
	Wed, 23 Dec 2026 00:00:20 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xg9mF-000000001I9-0V10
 for openvpn-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 00:00:19 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=/rRtNCVXFlNC2tyKTj/MzsfFg8SNDcRjaRZgr6kQ9dk=; b=SzSn35jAcZ9VtgwplRKEXaU/xy
 kbaqjWaTupWGz4yAEUrN161+Ddzqh2Ti40y8M6wrq52E0BluC6U+npX0BchzuWWg/y0NZX1xJwpo4
 k3z2Ju/Bhn+LFTHVP1XwTHzZyYitxW/y/Gp4e4BsHq5BgC2+7BfBtpZJO9vZtFawJPxI=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=/rRtNCVXFlNC2tyKTj/MzsfFg8SNDcRjaRZgr6kQ9dk=; b=MHWYLe6jRW99Yt73oBVt1+ubkn
 HF98QkhflrFT5oz0RQKqGww42cjQraQU6y8nSwPkoIDQvg/RUis9Fon4OLOjj6LqQAchECzES/PTg
 IaBnrXY7D0tp+R/egRI80e9AmcZvFGGlDO5Fc7n/9hC6r50bg6aWtv+r6UmUqXj6FN0E=;
Received: from mail-wm1-f44.google.com ([209.85.128.44])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xg9mB-000000004Cy-0tcY for openvpn-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 00:00:19 +0000
Received: by mail-wm1-f44.google.com with SMTP id
 5b1f17b1804b1-4bdb779be7fso10125165e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 22 Dec 2026 16:00:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797984009; x=1798588809; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=/rRtNCVXFlNC2tyKTj/MzsfFg8SNDcRjaRZgr6kQ9dk=;
 b=U9M2L3KCScFa+PwkVV5FgcHFftlHNjZFfiirA8NkKf2zMjOv+dlKi0i+HAgDpIsxIX
 CD92FuUGISEQKOuFXAZZfbmHwQV4mSiJ2KZJogDvgikAkuy9zqpUVi7VwFTDwxAGE5i5
 xuWwryJmCeBC/pUkxjR/GeML5VJ8AYc+faGelixsTNvIuPiudJY7IBV0IE255ve0JQ6O
 BQpxrc7KIP56oVL1sCUT6UwzWTYsyRY2Yco7xoyV/MWNF+xNWq2w6h6XvPEm+oZFRIKH
 dVSuec52zn3HhSTg1MnpkGrMeIobZgdxUnO4VasevRyisHoc37OO0Jj+uzTOw9TTlP9T
 y8BA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797984009; x=1798588809;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=/rRtNCVXFlNC2tyKTj/MzsfFg8SNDcRjaRZgr6kQ9dk=;
 b=BUVx39wVk4E1qFn2t35k4NZDdIL7rOvwbyTbuE1hJMoEMxGCbJR8WITHNUcygvG27E
 qvnQW1eAxmM1ct7i86MvDTQpmk69XJYy6N0ytBRoEdHUdPQusMMC6fBWPDymYQGzUYxs
 5cuXEyzwiOk1kvgzde4fQCrtIGd1R2r9djp0kO1cgvo7dHCNUypAgF7ak656Tj3T54T7
 EZo8k+b7Q4CAZZmQJTxZkympPFzGiy9h1AiQCQSa9xWcJW11kxKi2aF6JCalXP9+LXeF
 26sS74Wfs+WoRCwQGYvi1SX+wlOARrEesk9lBHX57IPUV6c9+qsHNn2eJVf23S8HOZm2
 JYFw==
X-Gm-Message-State: AB4q+uFMfOoSnAzni1c3ZFbltGW9Y/wVajClDnnmfXWBUAE8YuL1RWU2
 u//BZG0+aMi7AziJ2397dm1RxEHkRNELGnZLuySg1kntJFhaoIG5HsUgDAx4ptzZHx0ac98CvQH
 KTJ4gZ6Yetjw6obt7yNK8EuTMpN9uJE4eUBidg8h4X0uN+daxK9UUxXWB7bEfOsuc3sH+/bEIGD
 /TcMm2Og==
X-Gm-Gg: AZFdTZevSXJs9lg0tD2wmpheWZudkD7P1JIaek9iEdkqbk9u2lnsj8mfouQnbzGwBl+
 DATQw/yXUn48Xr26397KRjmY/X3KhLD23MJzSaIKhqKu3m4RCpxDfqmFsTQvZ1oKMXCrFBjQNg+
 Lr14RO3+oZmwMZmeMQEtZCs1qYcmcxcezBbWETWr3MSYSbTaw+D2qBWu1fnZNWkEEHLOFSyMP5q
 k++9dAdPsgaHWts2Xc9XFD8m9F+XbqnZzhfuo067CSD+HzsMsJYbb325z2naKQaIayqpzZEgq1u
 CtLAcVaeg1a2QBk0HXerajdAjgHI8sYlCxI7indlmpjBoa8ZLXZJ4GmtF+rsvxmjDuRizhl98j+
 5HbKWOv0dIw/j8AB/cgKJhpX++gKrfBXrf6x2wE8ryM/T3ZA4j+5AnJSq/Zmj6aqngdqbAeDVdR
 6jUt7fiFlQxJlwtZeF6RHYrHc8Q98PjmpBUzB/H12zDG7mR3D888sP2nR+SrmYFLxnECUSSSJup
 D3u6I/UFWB4MezYfX0TCGxfXgXmy3C45WIqjNtLQWM1JLkRE3jsb7sqE9JewFSpaM4mZEZzD/c0
 rIyFRIeSafMVxq48AmoRJrIW5nkv2Ea3bC16fhzzmQlWTQjiEcm2Wkaj9HCsESM8cGx2GAtGPZC
 VukA6aUfkVc5hqrswsc+CxXqP/VvR5iMPD2etgwsO2aQwCtwvP5sWqPqbFdI35XWOad84qdr5Jf
 VBI9FHN0VW79Hf66HfWNRGr1Ydlwk3VlS4UxocoY0=
X-Received: by 2002:a05:600d:2:b0:4bd:c114:f2ba with SMTP id
 5b1f17b1804b1-4bdcf85bcdbmr56073835e9.4.1797984008200; 
 Tue, 22 Dec 2026 16:00:08 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdd83888d2sm12672605e9.4.2026.12.22.16.00.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 16:00:07 -0800 (PST)
X-Google-Original-From: "Herman Semenoff (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 23 Dec 2026 00:00:07 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: Ib37dba4526202605a40122695ef0a652598d9970
X-Gerrit-Change-Number: 2469
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2469?usp=email>
X-Gerrit-Commit: 8bcd9b8694cc17a9e85a6a660a4c6fd04ded411e
References: <gerrit.1797984005000.Ib37dba4526202605a40122695ef0a652598d9970@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3OTg0MDA1MDAwLkliMzdkYmE0NTI2MjAyNjA1YTQwMTIyNjk1ZWYwYTY1MjU5OGQ5OTcwQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <93b54c0201441792b7669208a8ed7a46bb19f762-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xg9mB-000000004Cy-0tcY
Subject: [Openvpn-devel] [L] Change in openvpn[master]: Reduce binary and
 Flash size by moving hot-expanded inline helpers ou...
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Herman Semenoff \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: arne-openvpn@rfc2549.org, openvpn-devel@lists.sourceforge.net
Cc: "Herman Semenoff \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============6012384539488862435=="
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============6012384539488862435==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="uoRMfk6n16A="; charset=UTF-8

--uoRMfk6n16A=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2469?usp=3Demail

to review the following change=2E
=


Change subject: Reduce binary and Flash size by moving hot-expanded inlin=
e helpers out-of-line
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E

Reduce binary and Flash size by moving hot-expanded inline helpe=
rs out-of-line

Reduce compiled code size and Flash footprint (=2Etext, =2E=
ipk, data=2Etar=2Egz,
and xz-compressed payload) on memory-constrained targ=
ets (e=2Eg=2E, OpenWrt
/ musl / --enable-small) without changing compile fl=
ags or disabling
features:

- error: move msg_test() out-of-line into error=
=2Ec (and mock_msg=2Ec for
  unit tests), keeping msg() short-circuit and c=
heck_debug_level() inline=2E
- buffer: move gc_free() (373 call sites) and =
secure_memzero() (65 call
  sites) from static inline in buffer=2Eh to buff=
er=2Ec=2E
- buffer: move 24 multi-branch buffer manipulation helpers out-of=
-line
  into buffer=2Ec, leaving tiny 1-2 instruction accessors inline=2E
-=
 error: add 2-arg assert_failed_nocond(filename, line) for ENABLE_SMALL
  A=
SSERT() to eliminate the redundant NULL 3rd argument at ~862 sites=2E

Meas=
ured on OpenWrt 24=2E10=2E5 (mipsel_24kc, musl, mbedTLS, --enable-small):
-=
 mips_text:   355,091 B -> 346,947 B (-8,144 B)
- LOAD[0]:     355,456 B ->=
 347,328 B (-8,128 B)
- =2Eipk:        197,846 B -> 193,432 B (-4,414 B)
- =
data=2Etar=2Egz: 197,229 B -> 192,920 B (-4,309 B)
- code_xz:     157,416 B=
 -> 154,228 B (-3,188 B)
- Router RSS (3-run median): RssAnon 316 kB, VmDat=
a 316 kB (no regression)

Change-Id: Ib37dba4526202605a40122695ef0a652598d9=
970
---
M src/openvpn/buffer=2Ec
M src/openvpn/buffer=2Eh
M src/openvpn/err=
or=2Ec
M src/openvpn/error=2Eh
M tests/unit_tests/openvpn/mock_msg=2Ec
5 fi=
les changed, 410 insertions(+), 328 deletions(-)



  git pull ssh://gerrit=
=2Eopenvpn=2Enet:29418/openvpn refs/changes/69/2469/1

diff --git a/src/ope=
nvpn/buffer=2Ec b/src/openvpn/buffer=2Ec
index 126de0c=2E=2Ea538569 100644
=
--- a/src/openvpn/buffer=2Ec
+++ b/src/openvpn/buffer=2Ec
@@ -1455,3 +1455,=
354 @@
 #if defined(__GNUC__) || defined(__clang__)
 #pragma GCC diagnostic=
 pop
 #endif
+
+void
+secure_memzero(void *data, size_t len)
+{
+#if define=
d(_WIN32)
+    SecureZeroMemory(data, len);
+#elif defined(__GNUC__) || def=
ined(__clang__)
+    memset(data, 0, len);
+    __asm__ __volatile__("" : :=
 "r"(data) : "memory");
+#else
+    volatile char *p =3D (volatile char *)d=
ata;
+    while (len--)
+    {
+        *p++ =3D 0;
+    }
+#endif
+}
+
+vo=
id
+gc_free(struct gc_arena *a)
+{
+    if (a->list)
+    {
+        x_gc_f=
ree(a);
+    }
+    if (a->list_special)
+    {
+        x_gc_freespecial(a=
);
+    }
+}
+
+#if defined(__GNUC__) || defined(__clang__)
+#pragma GCC di=
agnostic push
+#pragma GCC diagnostic ignored "-Wsign-conversion"
+#endif
+=

+bool
+buf_safe_bidir(const struct buffer *buf, int len)
+{
+    if (buf_v=
alid(buf) && buf_size_valid_signed(len))
+    {
+        int newlen =3D buf=
->len + len;
+        return newlen >=3D 0 && buf->offset + newlen <=3D buf=
->capacity;
+    }
+    else
+    {
+        return false;
+    }
+}
+
+siz=
e_t
+buf_forward_capacity(const struct buffer *buf)
+{
+    if (buf_valid(b=
uf))
+    {
+        int ret =3D buf->capacity - (buf->offset + buf->len);
=
+        if (ret < 0)
+        {
+            ret =3D 0;
+        }
+      =
  return (size_t)ret;
+    }
+    else
+    {
+        return 0;
+    }
+}
=
+
+size_t
+buf_forward_capacity_total(const struct buffer *buf)
+{
+    if =
(buf_valid(buf))
+    {
+        int ret =3D buf->capacity - buf->offset;
+=
        if (ret < 0)
+        {
+            ret =3D 0;
+        }
+       =
 return (size_t)ret;
+    }
+    else
+    {
+        return 0;
+    }
+}
+=

+bool
+buf_inc_len(struct buffer *buf, int inc)
+{
+    if (!buf_safe_bidi=
r(buf, inc))
+    {
+        return false;
+    }
+    buf->len +=3D inc;
+=
    return true;
+}
+
+uint8_t *
+buf_prepend(struct buffer *buf, ssize_t s=
ize)
+{
+    if (!buf_valid(buf) || size < 0 || size > buf->offset)
+    {
=
+        return NULL;
+    }
+    buf->offset -=3D (int)size;
+    buf->len=
 +=3D (int)size;
+    return BPTR(buf);
+}
+
+bool
+buf_advance(struct buff=
er *buf, ssize_t size)
+{
+    if (!buf_valid(buf) || size < 0 || buf->len =
< size)
+    {
+        return false;
+    }
+    buf->offset +=3D (int)siz=
e;
+    buf->len -=3D (int)size;
+    return true;
+}
+
+uint8_t *
+buf_wri=
te_alloc(struct buffer *buf, size_t size)
+{
+    uint8_t *ret;
+    if (!b=
uf_safe(buf, size))
+    {
+        return NULL;
+    }
+    ret =3D BPTR(b=
uf) + buf->len;
+    buf->len +=3D (int)size;
+    return ret;
+}
+
+uint8_=
t *
+buf_read_alloc(struct buffer *buf, int size)
+{
+    uint8_t *ret;
+  =
  if (size < 0 || buf->len < size)
+    {
+        return NULL;
+    }
+   =
 ret =3D BPTR(buf);
+    buf->offset +=3D size;
+    buf->len -=3D size;
+ =
   return ret;
+}
+
+bool
+buf_write(struct buffer *dest, const void *src, =
size_t size)
+{
+    uint8_t *cp =3D buf_write_alloc(dest, size);
+    if (=
!cp)
+    {
+        return false;
+    }
+    memcpy(cp, src, size);
+    =
return true;
+}
+
+bool
+buf_write_prepend(struct buffer *dest, const void =
*src, int size)
+{
+    uint8_t *cp =3D buf_prepend(dest, size);
+    if (!=
cp)
+    {
+        return false;
+    }
+    memcpy(cp, src, size);
+    r=
eturn true;
+}
+
+bool
+buf_write_u8(struct buffer *dest, uint8_t data)
+{
=
+    return buf_write(dest, &data, sizeof(uint8_t));
+}
+
+bool
+buf_write_=
u16(struct buffer *dest, uint16_t data)
+{
+    uint16_t u16 =3D htons(data=
);
+    return buf_write(dest, &u16, sizeof(uint16_t));
+}
+
+bool
+buf_wri=
te_u32(struct buffer *dest, uint32_t data)
+{
+    uint32_t u32 =3D htonl(d=
ata);
+    return buf_write(dest, &u32, sizeof(uint32_t));
+}
+
+bool
+buf_=
write_u64(struct buffer *dest, uint64_t data)
+{
+    uint64_t u64 =3D hton=
ll(data);
+    return buf_write(dest, &u64, sizeof(uint64_t));
+}
+
+bool
+=
buf_copy_n(struct buffer *dest, struct buffer *src, int n)
+{
+    const ui=
nt8_t *cp =3D buf_read_alloc(src, n);
+    if (!cp)
+    {
+        return =
false;
+    }
+    return buf_write(dest, cp, n);
+}
+
+bool
+buf_copy_rang=
e(struct buffer *dest, int dest_index, const struct buffer *src, int src_in=
dex,
+               int src_len)
+{
+    if (src_index < 0 || src_len < 0 =
|| src_index + src_len > src->len || dest_index < 0
+        || dest->offse=
t + dest_index + src_len > dest->capacity)
+    {
+        return false;
+ =
   }
+    memcpy(dest->data + dest->offset + dest_index, src->data + src->o=
ffset + src_index, src_len);
+    if (dest_index + src_len > dest->len)
+  =
  {
+        dest->len =3D dest_index + src_len;
+    }
+    return true;
+=
}
+
+bool
+buf_copy_excess(struct buffer *dest, struct buffer *src, int len=
)
+{
+    if (len < 0)
+    {
+        return false;
+    }
+    if (src->l=
en > len)
+    {
+        struct buffer b =3D *src;
+        src->len =3D l=
en;
+        if (!buf_advance(&b, len))
+        {
+            return fals=
e;
+        }
+        return buf_copy(dest, &b);
+    }
+    else
+    {
+=
        return true;
+    }
+}
+
+bool
+buf_read(struct buffer *src, void *=
dest, int size)
+{
+    const uint8_t *cp =3D buf_read_alloc(src, size);
+ =
   if (!cp)
+    {
+        return false;
+    }
+    memcpy(dest, cp, size=
);
+    return true;
+}
+
+int
+buf_read_u8(struct buffer *buf)
+{
+    int=
 ret =3D buf_peek_u8(buf);
+    if (ret >=3D 0)
+    {
+        buf_advance=
(buf, 1);
+    }
+    return ret;
+}
+
+int
+buf_read_u16(struct buffer *bu=
f)
+{
+    uint16_t ret;
+    if (!buf_read(buf, &ret, sizeof(uint16_t)))
+=
    {
+        return -1;
+    }
+    return ntohs(ret);
+}
+
+uint32_t
+bu=
f_read_u32(struct buffer *buf, bool *good)
+{
+    uint32_t ret;
+    if (!=
buf_read(buf, &ret, sizeof(uint32_t)))
+    {
+        if (good)
+        {=

+            *good =3D false;
+        }
+        return 0;
+    }
+    el=
se
+    {
+        if (good)
+        {
+            *good =3D true;
+     =
   }
+        return ntohl(ret);
+    }
+}
+
+uint64_t
+buf_read_u64(struct=
 buffer *buf, bool *good)
+{
+    uint64_t ret;
+    if (!buf_read(buf, &re=
t, sizeof(uint64_t)))
+    {
+        if (good)
+        {
+            *go=
od =3D false;
+        }
+        return 0;
+    }
+    else
+    {
+      =
  if (good)
+        {
+            *good =3D true;
+        }
+        ret=
urn ntohll(ret);
+    }
+}
+
+bool
+buf_string_match(const struct buffer *s=
rc, const void *match, int size)
+{
+    if (size !=3D src->len)
+    {
+  =
      return false;
+    }
+    return memcmp(CBPTR(src), match, size) =3D=
=3D 0;
+}
+
+bool
+buf_string_match_head(const struct buffer *src, const vo=
id *match, int size)
+{
+    if (size < 0 || size > src->len)
+    {
+     =
   return false;
+    }
+    return memcmp(CBPTR(src), match, size) =3D=3D =
0;
+}
+
+#if defined(__GNUC__) || defined(__clang__)
+#pragma GCC diagnosti=
c pop
+#endif
diff --git a/src/openvpn/buffer=2Eh b/src/openvpn/buffer=2Eh
=
index 09ef677=2E=2E96c245d 100644
--- a/src/openvpn/buffer=2Eh
+++ b/src/op=
envpn/buffer=2Eh
@@ -744,22 +744,7 @@
  * @param data  Pointer to data to z=
eroise=2E
  * @param len   Length of data, in bytes=2E
  */
-static inline =
void
-secure_memzero(void *data, size_t len)
-{
-#if defined(_WIN32)
-    S=
ecureZeroMemory(data, len);
-#elif defined(__GNUC__) || defined(__clang__)
=
-    memset(data, 0, len);
-    __asm__ __volatile__("" : : "r"(data) : "me=
mory");
-#else
-    volatile char *p =3D (volatile char *)data;
-    while =
(len--)
-    {
-        *p++ =3D 0;
-    }
-#endif
-}
+void secure_memzero(=
void *data, size_t len);
 
 /**
  * printf-style append to a buffer with ov=
erflow check=2E
@@ -1009,19 +994,7 @@
  * @return true if the resulting len=
gth would remain non-negative and within
  *         the allocated capacity=
=2E
  */
-static inline bool
-buf_safe_bidir(const struct buffer *buf, int =
len)
-{
-    if (buf_valid(buf) && buf_size_valid_signed(len))
-    {
-    =
    int newlen =3D buf->len + len;
-        return newlen >=3D 0 && buf->of=
fset + newlen <=3D buf->capacity;
-    }
-    else
-    {
-        return f=
alse;
-    }
-}
+bool buf_safe_bidir(const struct buffer *buf, int len);
 
=
 /**
  * Return the number of bytes that can still be appended to the buffe=
r=2E
@@ -1034,23 +1007,7 @@
  * @return Number of bytes available for appen=
ding, or 0 if \c buf is
  *         invalid=2E
  */
-static inline size_t
-=
buf_forward_capacity(const struct buffer *buf)
-{
-    if (buf_valid(buf))
=
-    {
-        int ret =3D buf->capacity - (buf->offset + buf->len);
-    =
    if (ret < 0)
-        {
-            ret =3D 0;
-        }
-        ret=
urn (size_t)ret;
-    }
-    else
-    {
-        return 0;
-    }
-}
+size=
_t buf_forward_capacity(const struct buffer *buf);
 
 /**
  * Return the to=
tal number of bytes available from the current offset to the
@@ -1063,23 +1=
020,7 @@
  *
  * @return Capacity minus offset, or 0 if \c buf is invalid=
=2E
  */
-static inline size_t
-buf_forward_capacity_total(const struct buf=
fer *buf)
-{
-    if (buf_valid(buf))
-    {
-        int ret =3D buf->capa=
city - buf->offset;
-        if (ret < 0)
-        {
-            ret =3D 0=
;
-        }
-        return (size_t)ret;
-    }
-    else
-    {
-        =
return 0;
-    }
-}
+size_t buf_forward_capacity_total(const struct buffer =
*buf);
 
 /**
  * Return the number of bytes available for prepending to th=
e buffer=2E
@@ -1115,16 +1056,7 @@
  *
  * @return true on success, false i=
f the adjustment would violate bounds=2E
  */
-static inline bool
-buf_inc_=
len(struct buffer *buf, int inc)
-{
-    if (!buf_safe_bidir(buf, inc))
-  =
  {
-        return false;
-    }
-    buf->len +=3D inc;
-    return true;=

-}
+bool buf_inc_len(struct buffer *buf, int inc);
 
 /**
  * Make space a=
t the front of a buffer for prepending data=2E
@@ -1138,17 +1070,7 @@
  * @=
return Pointer to the newly reserved space (new content start), or NULL
  *=
         if \c buf is invalid or there is insufficient prepend capacity=2E
=
  */
-static inline uint8_t *
-buf_prepend(struct buffer *buf, ssize_t size=
)
-{
-    if (!buf_valid(buf) || size < 0 || size > buf->offset)
-    {
-  =
      return NULL;
-    }
-    buf->offset -=3D (int)size;
-    buf->len +=
=3D (int)size;
-    return BPTR(buf);
-}
+uint8_t * buf_prepend(struct buff=
er *buf, ssize_t size);
 
 /**
  * Advance the content start of a buffer, c=
onsuming bytes from the front=2E
@@ -1161,17 +1083,7 @@
  * @return true on=
 success, false if \c buf is invalid or \c size exceeds
  *         the cur=
rent length=2E
  */
-static inline bool
-buf_advance(struct buffer *buf, ss=
ize_t size)
-{
-    if (!buf_valid(buf) || size < 0 || buf->len < size)
-  =
  {
-        return false;
-    }
-    buf->offset +=3D (int)size;
-    buf=
->len -=3D (int)size;
-    return true;
-}
+bool buf_advance(struct buffer =
*buf, ssize_t size);
 
 /**
  * Reserve space at the end of a buffer for wr=
iting=2E
@@ -1185,18 +1097,7 @@
  * @return Pointer to the start of the res=
erved space, or NULL if there is
  *         insufficient capacity=2E
  */
=
-static inline uint8_t *
-buf_write_alloc(struct buffer *buf, size_t size)
=
-{
-    uint8_t *ret;
-    if (!buf_safe(buf, size))
-    {
-        return=
 NULL;
-    }
-    ret =3D BPTR(buf) + buf->len;
-    buf->len +=3D (int)si=
ze;
-    return ret;
-}
+uint8_t * buf_write_alloc(struct buffer *buf, size=
_t size);
 
 /**
  * Consume bytes from the front of a buffer for reading=
=2E
@@ -1210,19 +1111,7 @@
  * @return Pointer to the start of the consumed=
 region, or NULL if \c size
  *         is negative or exceeds the current =
length=2E
  */
-static inline uint8_t *
-buf_read_alloc(struct buffer *buf,=
 int size)
-{
-    uint8_t *ret;
-    if (size < 0 || buf->len < size)
-   =
 {
-        return NULL;
-    }
-    ret =3D BPTR(buf);
-    buf->offset +=
=3D size;
-    buf->len -=3D size;
-    return ret;
-}
+uint8_t * buf_read_=
alloc(struct buffer *buf, int size);
 
 /**
  * Append data to a buffer=2E
=
@@ -1235,17 +1124,7 @@
  *
  * @return true on success, false if there is i=
nsufficient capacity=2E
  */
-static inline bool
-buf_write(struct buffer *=
dest, const void *src, size_t size)
-{
-    uint8_t *cp =3D buf_write_alloc=
(dest, size);
-    if (!cp)
-    {
-        return false;
-    }
-    memcp=
y(cp, src, size);
-    return true;
-}
+bool buf_write(struct buffer *dest,=
 const void *src, size_t size);
 
 #if defined(__GNUC__) || defined(__clang=
__)
 #pragma GCC diagnostic push
@@ -1264,17 +1143,7 @@
  *
  * @return tru=
e on success, false if there is insufficient prepend capacity=2E
  */
-stat=
ic inline bool
-buf_write_prepend(struct buffer *dest, const void *src, int=
 size)
-{
-    uint8_t *cp =3D buf_prepend(dest, size);
-    if (!cp)
-    =
{
-        return false;
-    }
-    memcpy(cp, src, size);
-    return tru=
e;
-}
+bool buf_write_prepend(struct buffer *dest, const void *src, int siz=
e);
 
 /**
  * Append a uint8_t to a buffer=2E
@@ -1284,11 +1153,7 @@
  *
 =
 * @return true on success, false if there is insufficient capacity=2E
  */=

-static inline bool
-buf_write_u8(struct buffer *dest, uint8_t data)
-{
- =
   return buf_write(dest, &data, sizeof(uint8_t));
-}
+bool buf_write_u8(st=
ruct buffer *dest, uint8_t data);
 
 /**
  * Append a uint16_t to a buffer =
in network byte order=2E
@@ -1298,12 +1163,7 @@
  *
  * @return true on suc=
cess, false if there is insufficient capacity=2E
  */
-static inline bool
-=
buf_write_u16(struct buffer *dest, uint16_t data)
-{
-    uint16_t u16 =3D =
htons(data);
-    return buf_write(dest, &u16, sizeof(uint16_t));
-}
+bool =
buf_write_u16(struct buffer *dest, uint16_t data);
 
 /**
  * Append a uint=
32_t to a buffer in network byte order=2E
@@ -1313,12 +1173,7 @@
  *
  * @r=
eturn true on success, false if there is insufficient capacity=2E
  */
-sta=
tic inline bool
-buf_write_u32(struct buffer *dest, uint32_t data)
-{
-    =
uint32_t u32 =3D htonl(data);
-    return buf_write(dest, &u32, sizeof(uint=
32_t));
-}
+bool buf_write_u32(struct buffer *dest, uint32_t data);
 
 /**
=
  * Append a uint64_t to a buffer in network byte order=2E
@@ -1328,12 +118=
3,7 @@
  *
  * @return true on success, false if there is insufficient capa=
city=2E
  */
-static inline bool
-buf_write_u64(struct buffer *dest, uint64=
_t data)
-{
-    uint64_t u64 =3D htonll(data);
-    return buf_write(dest,=
 &u64, sizeof(uint64_t));
-}
+bool buf_write_u64(struct buffer *dest, uint6=
4_t data);
 
 /**
  * Copy the content of one buffer to the end of another=
=2E
@@ -1361,16 +1211,7 @@
  * @return true on success, false if \c src has=
 fewer than \c n bytes or
  *         \c dest has insufficient capacity=2E
=
  */
-static inline bool
-buf_copy_n(struct buffer *dest, struct buffer *sr=
c, int n)
-{
-    const uint8_t *cp =3D buf_read_alloc(src, n);
-    if (!c=
p)
-    {
-        return false;
-    }
-    return buf_write(dest, cp, n);=

-}
+bool buf_copy_n(struct buffer *dest, struct buffer *src, int n);
 
 /*=
*
  * Copy a range of bytes from one buffer into a specific position in ano=
ther=2E
@@ -1388,22 +1229,7 @@
  *
  * @return true on success, false if an=
y index or length is out of range=2E
  */
-static inline bool
-buf_copy_ran=
ge(struct buffer *dest, int dest_index, const struct buffer *src, int src_i=
ndex,
-               int src_len)
-{
-    if (src_index < 0 || src_len < 0=
 || src_index + src_len > src->len || dest_index < 0
-        || dest->offs=
et + dest_index + src_len > dest->capacity)
-    {
-        return false;
-=
    }
-    memcpy(dest->data + dest->offset + dest_index, src->data + src->=
offset + src_index, src_len);
-    if (dest_index + src_len > dest->len)
- =
   {
-        dest->len =3D dest_index + src_len;
-    }
-    return true;
=
-}
+bool buf_copy_range(struct buffer *dest, int dest_index, const struct b=
uffer *src, int src_index, int src_len);
 
 /**
  * Truncate \c src to \c l=
en bytes and copy any excess to \c dest=2E
@@ -1418,28 +1244,7 @@
  *
  * @=
return true on success, false if \c len is negative or copying fails=2E
  *=
/
-static inline bool
-buf_copy_excess(struct buffer *dest, struct buffer *=
src, int len)
-{
-    if (len < 0)
-    {
-        return false;
-    }
-  =
  if (src->len > len)
-    {
-        struct buffer b =3D *src;
-        sr=
c->len =3D len;
-        if (!buf_advance(&b, len))
-        {
-           =
 return false;
-        }
-        return buf_copy(dest, &b);
-    }
-    e=
lse
-    {
-        return true;
-    }
-}
+bool buf_copy_excess(struct buf=
fer *dest, struct buffer *src, int len);
 
 /**
  * Read bytes from the fro=
nt of a buffer into a caller-supplied destination=2E
@@ -1452,17 +1257,7 @@=

  *
  * @return true on success, false if \c src has fewer than \c size by=
tes=2E
  */
-static inline bool
-buf_read(struct buffer *src, void *dest, i=
nt size)
-{
-    const uint8_t *cp =3D buf_read_alloc(src, size);
-    if (=
!cp)
-    {
-        return false;
-    }
-    memcpy(dest, cp, size);
-   =
 return true;
-}
+bool buf_read(struct buffer *src, void *dest, int size);
=
 
 /**
  * Return the first byte of the buffer without consuming it=2E
@@ -=
1491,16 +1286,7 @@
  *
  * @return The byte value (0=E2=80=93255), or -1 if=
 the buffer is empty=2E
  */
-static inline int
-buf_read_u8(struct buffer =
*buf)
-{
-    int ret =3D buf_peek_u8(buf);
-    if (ret >=3D 0)
-    {
-  =
      buf_advance(buf, 1);
-    }
-    return ret;
-}
+int buf_read_u8(stru=
ct buffer *buf);
 
 /**
  * Read and consume a uint16_t from the front of a=
 buffer=2E
@@ -1512,16 +1298,7 @@
  * @return The host-byte-order value, or=
 -1 if the buffer has fewer than 2
  *         bytes=2E
  */
-static inline=
 int
-buf_read_u16(struct buffer *buf)
-{
-    uint16_t ret;
-    if (!buf_=
read(buf, &ret, sizeof(uint16_t)))
-    {
-        return -1;
-    }
-    r=
eturn ntohs(ret);
-}
+int buf_read_u16(struct buffer *buf);
 
 /**
  * Read=
 and consume a uint32_t from the front of a buffer=2E
@@ -1534,27 +1311,7 @=
@
  * @return The host-byte-order value, or 0 if the buffer has fewer than =
4
  *         bytes (check \c *good to distinguish from a legitimate zero)=
=2E
  */
-static inline uint32_t
-buf_read_u32(struct buffer *buf, bool *go=
od)
-{
-    uint32_t ret;
-    if (!buf_read(buf, &ret, sizeof(uint32_t)))
=
-    {
-        if (good)
-        {
-            *good =3D false;
-       =
 }
-        return 0;
-    }
-    else
-    {
-        if (good)
-        {=

-            *good =3D true;
-        }
-        return ntohl(ret);
-    }=

-}
+uint32_t buf_read_u32(struct buffer *buf, bool *good);
 
 /**
  * Read=
 and consume a uint64_t from the front of a buffer=2E
@@ -1567,27 +1324,7 @=
@
  * @return The host-byte-order value, or 0 if the buffer has fewer than =
8
  *         bytes (check \c *good to distinguish from a legitimate zero)=
=2E
  */
-static inline uint64_t
-buf_read_u64(struct buffer *buf, bool *go=
od)
-{
-    uint64_t ret;
-    if (!buf_read(buf, &ret, sizeof(uint64_t)))
=
-    {
-        if (good)
-        {
-            *good =3D false;
-       =
 }
-        return 0;
-    }
-    else
-    {
-        if (good)
-        {=

-            *good =3D true;
-        }
-        return ntohll(ret);
-    =
}
-}
+uint64_t buf_read_u64(struct buffer *buf, bool *good);
 
 /** Return =
true if buffer contents are equal */
 static inline bool
@@ -1600,29 +1337,=
13 @@
  * Compare src buffer contents with match=2E
  * *NOT* constant time=
=2E Do not use when comparing HMACs=2E
  */
-static inline bool
-buf_string=
_match(const struct buffer *src, const void *match, int size)
-{
-    if (s=
ize !=3D src->len)
-    {
-        return false;
-    }
-    return memcmp(=
CBPTR(src), match, size) =3D=3D 0;
-}
+bool buf_string_match(const struct b=
uffer *src, const void *match, int size);
 
 /**
  * Compare first size byt=
es of src buffer contents with match=2E
  * *NOT* constant time=2E Do not u=
se when comparing HMACs=2E
  */
-static inline bool
-buf_string_match_head(=
const struct buffer *src, const void *match, int size)
-{
-    if (size < 0=
 || size > src->len)
-    {
-        return false;
-    }
-    return memcm=
p(CBPTR(src), match, size) =3D=3D 0;
-}
+bool buf_string_match_head(const s=
truct buffer *src, const void *match, int size);
 
 #if defined(__GNUC__) |=
| defined(__clang__)
 #pragma GCC diagnostic pop
@@ -1970,18 +1691,7 @@
  *=

  * @param a  The arena to free=2E
  */
-static inline void
-gc_free(struc=
t gc_arena *a)
-{
-    if (a->list)
-    {
-        x_gc_free(a);
-    }
- =
   if (a->list_special)
-    {
-        x_gc_freespecial(a);
-    }
-}
+voi=
d gc_free(struct gc_arena *a);
 
 /**
  * Free all allocations in a garbage=
 collection arena and reinitialise it=2E
diff --git a/src/openvpn/error=2Ec=
 b/src/openvpn/error=2Ec
index 18d0b57=2E=2Efc9c8bd 100644
--- a/src/openvp=
n/error=2Ec
+++ b/src/openvpn/error=2Ec
@@ -382,6 +382,12 @@
  * Apply muti=
ng filter=2E
  */
 bool
+msg_test(msglvl_t flags)
+{
+    return check_debu=
g_level(flags) && dont_mute(flags);
+}
+
+bool
 dont_mute(msglvl_t flags)
 =
{
     bool ret =3D true;
@@ -416,6 +422,12 @@
 }
 
 void
+assert_failed_no=
cond(const char *filename, int line)
+{
+    assert_failed(filename, line, =
NULL);
+}
+
+void
 assert_failed(const char *filename, int line, const char=
 *condition)
 {
     if (condition)
diff --git a/src/openvpn/error=2Eh b/sr=
c/openvpn/error=2Eh
index 91d4ffe=2E=2E6fb2604 100644
--- a/src/openvpn/err=
or=2Eh
+++ b/src/openvpn/error=2Eh
@@ -227,13 +227,20 @@
         }        =
                                  \
     } while (false)
 #else
-#define AS=
SERT(x)                                    \
-    do                       =
                        \
-    {                                           =
     \
-        if (!(x))                                    \
-        {  =
                                          \
-            assert_failed(__FI=
LE__, __LINE__, NULL); \
-        }                                        =
    \
+void
+assert_failed_nocond(const char *filename, int line)
+#ifndef =
_MSC_VER
+    __attribute__((__noreturn__))
+#endif
+    ;
+
+#define ASSER=
T(x)                             \
+    do                                 =
       \
+    {                                         \
+        if (!(x)=
)                             \
+        {                                 =
    \
+            assert_failed_nocond(__FILE__, __LINE__); \
+        }  =
                                   \
     } while (false)
 #endif
 
@@ -256=
,11 +263,7 @@
 }
 
 /** Return true if flags represent an enabled, not mute=
d log level */
-static inline bool
-msg_test(msglvl_t flags)
-{
-    return=
 check_debug_level(flags) && dont_mute(flags);
-}
+bool msg_test(msglvl_t f=
lags);
 
 #if PORT_SHARE
 /* Call if we forked */
diff --git a/tests/unit_t=
ests/openvpn/mock_msg=2Ec b/tests/unit_tests/openvpn/mock_msg=2Ec
index 456=
b859=2E=2E8a1c720 100644
--- a/tests/unit_tests/openvpn/mock_msg=2Ec
+++ b/=
tests/unit_tests/openvpn/mock_msg=2Ec
@@ -144,6 +144,12 @@
 }
 
 bool
+msg_=
test(msglvl_t flags)
+{
+    return check_debug_level(flags) && dont_mute(f=
lags);
+}
+
+bool
 dont_mute(msglvl_t flags)
 {
     return true;

-- 
To v=
iew, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2469?usp=3Demail
To u=
nsubscribe, or for help writing mail filters, visit https://gerrit=2Eopenvp=
n=2Enet/settings?usp=3Demail

Gerrit-MessageType: newchange
Gerrit-Project:=
 openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Ib37dba4526202605a40122695=
ef0a652598d9970
Gerrit-Change-Number: 2469
Gerrit-PatchSet: 1
Gerrit-Owner:=
 Herman Semenoff
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>=

Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-=
Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>

--uoRMfk6n16A=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Herman Semenoff would like Ar=
ne Schwabe to <strong>review</strong> this change=2E
</p><p><a href=3D"http=
s://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2469?usp=3Demail">View Change</a></p=
><pre class=3D"blocks" style=3D"font-family: monospace,monospace; white-spa=
ce: pre-wrap;">Reduce binary and Flash size by moving hot-expanded inline h=
elpers out-of-line<br><br>Reduce compiled code size and Flash footprint (=
=2Etext, =2Eipk, data=2Etar=2Egz,<br>and xz-compressed payload) on memory-c=
onstrained targets (e=2Eg=2E, OpenWrt<br>/ musl / --enable-small) without c=
hanging compile flags or disabling<br>features:<br><br>- error: move msg_te=
st() out-of-line into error=2Ec (and mock_msg=2Ec for<br>  unit tests), kee=
ping msg() short-circuit and check_debug_level() inline=2E<br>- buffer: mov=
e gc_free() (373 call sites) and secure_memzero() (65 call<br>  sites) from=
 static inline in buffer=2Eh to buffer=2Ec=2E<br>- buffer: move 24 multi-br=
anch buffer manipulation helpers out-of-line<br>  into buffer=2Ec, leaving =
tiny 1-2 instruction accessors inline=2E<br>- error: add 2-arg assert_faile=
d_nocond(filename, line) for ENABLE_SMALL<br>  ASSERT() to eliminate the re=
dundant NULL 3rd argument at ~862 sites=2E<br><br>Measured on OpenWrt 24=2E=
10=2E5 (mipsel_24kc, musl, mbedTLS, --enable-small):<br>- mips_text:   355,=
091 B -&gt; 346,947 B (-8,144 B)<br>- LOAD[0]:     355,456 B -&gt; 347,328 =
B (-8,128 B)<br>- =2Eipk:        197,846 B -&gt; 193,432 B (-4,414 B)<br>- =
data=2Etar=2Egz: 197,229 B -&gt; 192,920 B (-4,309 B)<br>- code_xz:     157=
,416 B -&gt; 154,228 B (-3,188 B)<br>- Router RSS (3-run median): RssAnon 3=
16 kB, VmData 316 kB (no regression)<br><br>Change-Id: Ib37dba4526202605a40=
122695ef0a652598d9970<br>---<br>M src/openvpn/buffer=2Ec<br>M src/openvpn/b=
uffer=2Eh<br>M src/openvpn/error=2Ec<br>M src/openvpn/error=2Eh<br>M tests/=
unit_tests/openvpn/mock_msg=2Ec<br>5 files changed, 410 insertions(+), 328 =
deletions(-)<br><br></pre><pre class=3D"blocks" style=3D"font-family: monos=
pace,monospace; white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2En=
et:29418/openvpn refs/changes/69/2469/1</pre><pre style=3D"font-family: mon=
ospace,monospace; white-space: pre-wrap;"><span>diff --git a/src/openvpn/bu=
ffer=2Ec b/src/openvpn/buffer=2Ec</span><br><span>index 126de0c=2E=2Ea53856=
9 100644</span><br><span>--- a/src/openvpn/buffer=2Ec</span><br><span>+++ b=
/src/openvpn/buffer=2Ec</span><br><span>@@ -1455,3 +1455,354 @@</span><br><=
span> #if defined(__GNUC__) || defined(__clang__)</span><br><span> #pragma =
GCC diagnostic pop</span><br><span> #endif</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+secure_memz=
ero(void *data, size_t len)</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#if define=
d(_WIN32)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    Secure=
ZeroMemory(data, len);</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+#elif defined(__GNUC__) || defined(__clang__)</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    memset(data, 0, len);</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    __asm__ __volatile__(&quot;&quot; : =
: &quot;r&quot;(data) : &quot;memory&quot;);</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+#else</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    volatile char *p =3D (volatile char *)data;</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    while (len--)</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+        *p++ =3D 0;</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+#endif</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+void</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+gc_free(struct gc_arena *a)</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    if (a-&gt;list)</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
   x_gc_free(a);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (a-&gt;lis=
t_special)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+        x_gc_freespecia=
l(a);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+#if defined(__GNUC__) || defined(__clang__)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+#pragma GCC diagnostic push</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+#pragma GCC diagnostic ignored &q=
uot;-Wsign-conversion&quot;</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+#endif</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+bool</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+buf_safe_bidir(const struct buffer *buf=
, int len)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    if (buf_valid(buf) &amp=
;&amp; buf_size_valid_signed(len))</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+        int newlen =3D buf-&gt;len + len;</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+        return newlen &gt;=3D 0 &amp;&amp; buf-&gt;o=
ffset + newlen &lt;=3D buf-&gt;capacity;</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    else</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        return fal=
se;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+size_t</span><br><span style=3D"color: hsl(120, 100%, 40%);">+buf_f=
orward_capacity(const struct buffer *buf)</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    if (buf_valid(buf))</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
  int ret =3D buf-&gt;capacity - (buf-&gt;offset + buf-&gt;len);</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+        if (ret &lt; 0)</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+            ret =3D 0;</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        return (size_t)ret;</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    else</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+        return 0;</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+size_t</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+buf_forward_capacity_total(const struct buffer *buf)</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    if (buf_valid(buf))</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+        int ret =3D buf-&gt;capacity - buf-&gt;offset;</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+        if (ret &lt; 0)=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        {</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+            ret =3D 0;</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+        return (size_t)ret;</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    else</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+        return 0;</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+bool</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+buf_inc_len(struct buffer *buf, int inc)</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    if (!buf_safe_bidir(buf, inc))</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+        return false;</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    buf-&gt;len +=3D inc;</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    return true;</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+uint8_t *</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+buf_prepend(struct buffer *buf, ssiz=
e_t size)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    if (!buf_valid(buf) || s=
ize &lt; 0 || size &gt; buf-&gt;offset)</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+        return NULL;</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    buf=
-&gt;offset -=3D (int)size;</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    buf-&gt;len +=3D (int)size;</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    return BPTR(buf);</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+bool</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+buf_advance(struct buffer *buf=
, ssize_t size)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (!buf_valid(buf=
) || size &lt; 0 || buf-&gt;len &lt; size)</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+        return false;</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 buf-&gt;offset +=3D (int)size;</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    buf-&gt;len -=3D (int)size;</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    return true;</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+uint8_t *</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+buf_write_alloc(struct buf=
fer *buf, size_t size)</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    uint8_t *re=
t;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (!buf_safe=
(buf, size))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+        return NULL;<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    ret =3D BPTR(buf) + buf-&gt;le=
n;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    buf-&gt;len +=
=3D (int)size;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    r=
eturn ret;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+uint8_t *</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+buf_read_alloc(struct buffer *buf, int size)</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    uint8_t *ret;</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    if (size &lt; 0 || buf-&gt;len &lt; size)</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+        return NULL;</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    ret =3D BPTR(buf);</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    buf-&gt;offset +=3D size;</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    buf-&gt;len -=3D size;</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    return ret;</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+bool</span><br><span style=3D"color: hsl(120, 100%, 40%);">+buf_write(str=
uct buffer *dest, const void *src, size_t size)</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    uint8_t *cp =3D buf_write_alloc(dest, size);</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    if (!cp)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+        return false;</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    memcpy(cp, src, size);</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    return true;</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+bool</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+buf_write_prepend(struct buffer *dest, c=
onst void *src, int size)</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    uint8_t =
*cp =3D buf_prepend(dest, size);</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    if (!cp)</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
return false;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    memcpy(cp, src, =
size);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    return tr=
ue;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+bool</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+buf_write_u8(struct buffer *dest, uint8_t data)</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    return buf_write(dest, &amp;data, sizeof(uint8_t));</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+bool</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+buf_write_u16(struct buffer *dest, uint16_t data)</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    uint16_t u16 =3D htons(data);</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    return buf_write(dest, &amp;u16, sizeof(uint=
16_t));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+bool</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+buf_write_u32(struct buffer *dest, uint32_t data)</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    uint32_t u32 =3D htonl(data);</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    return buf_write(dest, &amp;u32, s=
izeof(uint32_t));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+bool</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+buf_write_u64(struct buffer *dest, uint64_t data)</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    uint64_t u64 =3D htonll(data);</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    return buf_write(dest,=
 &amp;u64, sizeof(uint64_t));</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+bool</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+buf_copy_n(struct buffer *dest, struct bu=
ffer *src, int n)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    const uint8_t *c=
p =3D buf_read_alloc(src, n);</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    if (!cp)</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        ret=
urn false;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    return buf_write(de=
st, cp, n);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+bool</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+buf_copy_range(struct buffer *dest, int dest_index, const st=
ruct buffer *src, int src_index,</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+               int src_len)</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    if (src_index &lt; 0 || src_len &lt; 0 || src_index + src_len &gt; s=
rc-&gt;len || dest_index &lt; 0</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+        || dest-&gt;offset + dest_index + src_len &gt; dest-&gt=
;capacity)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+        return false;</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    memcpy(dest-&gt;data + dest-&gt=
;offset + dest_index, src-&gt;data + src-&gt;offset + src_index, src_len);<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (dest_index +=
 src_len &gt; dest-&gt;len)</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
  dest-&gt;len =3D dest_index + src_len;</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    return true;</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+bool</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+buf_copy_excess(struct buffer *dest, struct buff=
er *src, int len)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (len &lt; 0)<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+        return false;</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    if (src-&gt;len &gt; len)</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+        struct buffer b =3D *src;</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+        src-&gt;len =3D len;</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+        if (!buf_advance(&a=
mp;b, len))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            return=
 false;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+        return buf_cop=
y(dest, &amp;b);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    else</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        return true;</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+bool</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+buf_read(struct buffer *src, vo=
id *dest, int size)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    const uint8_t =
*cp =3D buf_read_alloc(src, size);</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    if (!cp)</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
  return false;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    memcpy(dest, c=
p, size);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    return=
 true;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+int</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+buf_read_u8(struct buffer *buf)</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    int ret =3D buf_peek_u8(buf);</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    if (ret &gt;=3D 0)</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+        buf_advance(buf, 1);</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    return ret;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+int</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+buf_read_u16(struct buffer *buf)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    uint16_t ret;</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    if (!buf_read(buf, &amp;ret, sizeof(uint16_t)))</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        return -1;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    return ntohs(ret);</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+uint32_t</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+buf_read_u32(struct buffe=
r *buf, bool *good)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    uint32_t ret;<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (!buf_read(bu=
f, &amp;ret, sizeof(uint32_t)))</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
      if (good)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            *g=
ood =3D false;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
   }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        return =
0;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    else</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+        if (good)</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+        {</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+            *good =3D true;</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+        }</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+        return ntohl(ret);</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+uint64_t</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+buf_read_u64(struct buffer *buf, bool *good)</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    uint64_t ret;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    if (!buf_read(buf, &amp;ret, sizeof(u=
int64_t)))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+        if (good)</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+            *good =3D false;</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+        return 0;</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    else</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
      if (good)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            *g=
ood =3D true;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
  }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        return n=
tohll(ret);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+bool</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+buf_string_match(const struct buffer *src, const void *match, int size)</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    if (size !=3D src-&gt;len)</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        return false;</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    return memcmp(CBPTR(src), match, size) =3D=3D 0;<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+bool</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+buf_string_match_head(const struct buffer *src, const void *match, int s=
ize)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    if (size &lt; 0 || size &gt; =
src-&gt;len)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+        return false;=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    return memcmp(CBPTR(src), mat=
ch, size) =3D=3D 0;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+#if defined(__GNUC__) || defined(__cl=
ang__)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#pragma GCC d=
iagnostic pop</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#endif=
</span><br><span>diff --git a/src/openvpn/buffer=2Eh b/src/openvpn/buffer=
=2Eh</span><br><span>index 09ef677=2E=2E96c245d 100644</span><br><span>--- =
a/src/openvpn/buffer=2Eh</span><br><span>+++ b/src/openvpn/buffer=2Eh</span=
><br><span>@@ -744,22 +744,7 @@</span><br><span>  * @param data  Pointer to=
 data to zeroise=2E</span><br><span>  * @param len   Length of data, in byt=
es=2E</span><br><span>  */</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-static inline void</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-secure_memzero(void *data, size_t len)</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-{</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#=
if defined(_WIN32)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   =
 SecureZeroMemory(data, len);</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-#elif defined(__GNUC__) || defined(__clang__)</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-    memset(data, 0, len);</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-    __asm__ __volatile__(&quot;&quot; :=
 : &quot;r&quot;(data) : &quot;memory&quot;);</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-#else</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-    volatile char *p =3D (volatile char *)data;</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-    while (len--)</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-    {</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-        *p++ =3D 0;</span><br><span style=3D"color: hsl(0, =
100%, 40%);">-    }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#e=
ndif</span><br><span style=3D"color: hsl(0, 100%, 40%);">-}</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+void secure_memzero(void *data, siz=
e_t len);</span><br><span> </span><br><span> /**</span><br><span>  * printf=
-style append to a buffer with overflow check=2E</span><br><span>@@ -1009,1=
9 +994,7 @@</span><br><span>  * @return true if the resulting length would =
remain non-negative and within</span><br><span>  *         the allocated ca=
pacity=2E</span><br><span>  */</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-static inline bool</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-buf_safe_bidir(const struct buffer *buf, int len)</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-{</span><br><span style=3D"color: hsl(0, =
100%, 40%);">-    if (buf_valid(buf) &amp;&amp; buf_size_valid_signed(len))=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    {</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-        int newlen =3D buf-&gt;len + =
len;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        return ne=
wlen &gt;=3D 0 &amp;&amp; buf-&gt;offset + newlen &lt;=3D buf-&gt;capacity;=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    }</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-    else</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-    {</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-        return false;</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-    }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-}</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+bool buf_safe_bidir(const=
 struct buffer *buf, int len);</span><br><span> </span><br><span> /**</span=
><br><span>  * Return the number of bytes that can still be appended to the=
 buffer=2E</span><br><span>@@ -1034,23 +1007,7 @@</span><br><span>  * @retu=
rn Number of bytes available for appending, or 0 if \c buf is</span><br><sp=
an>  *         invalid=2E</span><br><span>  */</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-static inline size_t</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-buf_forward_capacity(const struct buffer *buf)</spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">-{</span><br><span style=3D=
"color: hsl(0, 100%, 40%);">-    if (buf_valid(buf))</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-    {</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-        int ret =3D buf-&gt;capacity - (buf-&gt;offset + bu=
f-&gt;len);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        if=
 (ret &lt; 0)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        =
{</span><br><span style=3D"color: hsl(0, 100%, 40%);">-            ret =3D =
0;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        }</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-        return (size_t)ret;</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-    }</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-    else</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-    {</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-        return 0;</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-    }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-}</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+size_t buf_forward_capacity(const=
 struct buffer *buf);</span><br><span> </span><br><span> /**</span><br><spa=
n>  * Return the total number of bytes available from the current offset to=
 the</span><br><span>@@ -1063,23 +1020,7 @@</span><br><span>  *</span><br><=
span>  * @return Capacity minus offset, or 0 if \c buf is invalid=2E</span>=
<br><span>  */</span><br><span style=3D"color: hsl(0, 100%, 40%);">-static =
inline size_t</span><br><span style=3D"color: hsl(0, 100%, 40%);">-buf_forw=
ard_capacity_total(const struct buffer *buf)</span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-{</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-    if (buf_valid(buf))</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-    {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        int=
 ret =3D buf-&gt;capacity - buf-&gt;offset;</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-        if (ret &lt; 0)</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-        {</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-            ret =3D 0;</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-        }</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-        return (size_t)ret;</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-    }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    else<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-    {</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-        return 0;</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-    }</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+s=
ize_t buf_forward_capacity_total(const struct buffer *buf);</span><br><span=
> </span><br><span> /**</span><br><span>  * Return the number of bytes avai=
lable for prepending to the buffer=2E</span><br><span>@@ -1115,16 +1056,7 @=
@</span><br><span>  *</span><br><span>  * @return true on success, false if=
 the adjustment would violate bounds=2E</span><br><span>  */</span><br><spa=
n style=3D"color: hsl(0, 100%, 40%);">-static inline bool</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-buf_inc_len(struct buffer *buf, int inc=
)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-{</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-    if (!buf_safe_bidir(buf, inc))</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-    {</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-        return false;</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-    }</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-    buf-&gt;len +=3D inc;</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-    return true;</span><br><span style=3D"color: hsl(0,=
 100%, 40%);">-}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+boo=
l buf_inc_len(struct buffer *buf, int inc);</span><br><span> </span><br><sp=
an> /**</span><br><span>  * Make space at the front of a buffer for prepend=
ing data=2E</span><br><span>@@ -1138,17 +1070,7 @@</span><br><span>  * @ret=
urn Pointer to the newly reserved space (new content start), or NULL</span>=
<br><span>  *         if \c buf is invalid or there is insufficient prepend=
 capacity=2E</span><br><span>  */</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-static inline uint8_t *</span><br><span style=3D"color: hsl(0, =
100%, 40%);">-buf_prepend(struct buffer *buf, ssize_t size)</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-{</span><br><span style=3D"color: hsl=
(0, 100%, 40%);">-    if (!buf_valid(buf) || size &lt; 0 || size &gt; buf-&=
gt;offset)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    {</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-        return NULL;</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-    }</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-    buf-&gt;offset -=3D (int)size;</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-    buf-&gt;len +=3D (int)size=
;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    return BPTR(buf)=
;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-}</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+uint8_t * buf_prepend(struct buffer *b=
uf, ssize_t size);</span><br><span> </span><br><span> /**</span><br><span> =
 * Advance the content start of a buffer, consuming bytes from the front=2E=
</span><br><span>@@ -1161,17 +1083,7 @@</span><br><span>  * @return true on=
 success, false if \c buf is invalid or \c size exceeds</span><br><span>  *=
         the current length=2E</span><br><span>  */</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-static inline bool</span><br><span style=3D=
"color: hsl(0, 100%, 40%);">-buf_advance(struct buffer *buf, ssize_t size)<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-{</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-    if (!buf_valid(buf) || size &lt; 0 || =
buf-&gt;len &lt; size)</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-    {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        return =
false;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    }</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-    buf-&gt;offset +=3D (int)si=
ze;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    buf-&gt;len -=
=3D (int)size;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    ret=
urn true;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-}</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+bool buf_advance(struct buffer=
 *buf, ssize_t size);</span><br><span> </span><br><span> /**</span><br><spa=
n>  * Reserve space at the end of a buffer for writing=2E</span><br><span>@=
@ -1185,18 +1097,7 @@</span><br><span>  * @return Pointer to the start of t=
he reserved space, or NULL if there is</span><br><span>  *         insuffic=
ient capacity=2E</span><br><span>  */</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-static inline uint8_t *</span><br><span style=3D"color: hsl=
(0, 100%, 40%);">-buf_write_alloc(struct buffer *buf, size_t size)</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-{</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-    uint8_t *ret;</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-    if (!buf_safe(buf, size))</span><br><span style=3D=
"color: hsl(0, 100%, 40%);">-    {</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-        return NULL;</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-    }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    =
ret =3D BPTR(buf) + buf-&gt;len;</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-    buf-&gt;len +=3D (int)size;</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-    return ret;</span><br><span style=3D"color: hsl(0,=
 100%, 40%);">-}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+uin=
t8_t * buf_write_alloc(struct buffer *buf, size_t size);</span><br><span> <=
/span><br><span> /**</span><br><span>  * Consume bytes from the front of a =
buffer for reading=2E</span><br><span>@@ -1210,19 +1111,7 @@</span><br><spa=
n>  * @return Pointer to the start of the consumed region, or NULL if \c si=
ze</span><br><span>  *         is negative or exceeds the current length=2E=
</span><br><span>  */</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
static inline uint8_t *</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-buf_read_alloc(struct buffer *buf, int size)</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-{</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-    uint8_t *ret;</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-    if (size &lt; 0 || buf-&gt;len &lt; size)</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-    {</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-        return NULL;</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-    }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    ret =
=3D BPTR(buf);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    buf=
-&gt;offset +=3D size;</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-    buf-&gt;len -=3D size;</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-    return ret;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+uint8_t * buf_read=
_alloc(struct buffer *buf, int size);</span><br><span> </span><br><span> /*=
*</span><br><span>  * Append data to a buffer=2E</span><br><span>@@ -1235,1=
7 +1124,7 @@</span><br><span>  *</span><br><span>  * @return true on succes=
s, false if there is insufficient capacity=2E</span><br><span>  */</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-static inline bool</span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-buf_write(struct buffer *dest, co=
nst void *src, size_t size)</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-{</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    uint8_t *c=
p =3D buf_write_alloc(dest, size);</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-    if (!cp)</span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-    {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        retu=
rn false;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    }</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-    memcpy(cp, src, size);</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-    return true;</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-}</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+bool buf_write(struct buffer *dest, const void=
 *src, size_t size);</span><br><span> </span><br><span> #if defined(__GNUC_=
_) || defined(__clang__)</span><br><span> #pragma GCC diagnostic push</span=
><br><span>@@ -1264,17 +1143,7 @@</span><br><span>  *</span><br><span>  * @=
return true on success, false if there is insufficient prepend capacity=2E<=
/span><br><span>  */</span><br><span style=3D"color: hsl(0, 100%, 40%);">-s=
tatic inline bool</span><br><span style=3D"color: hsl(0, 100%, 40%);">-buf_=
write_prepend(struct buffer *dest, const void *src, int size)</span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-{</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-    uint8_t *cp =3D buf_prepend(dest, size);</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-    if (!cp)</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-    {</span><br><span style=3D"color: hsl=
(0, 100%, 40%);">-        return false;</span><br><span style=3D"color: hsl=
(0, 100%, 40%);">-    }</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-    memcpy(cp, src, size);</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-    return true;</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+bool buf_write_p=
repend(struct buffer *dest, const void *src, int size);</span><br><span> </=
span><br><span> /**</span><br><span>  * Append a uint8_t to a buffer=2E</sp=
an><br><span>@@ -1284,11 +1153,7 @@</span><br><span>  *</span><br><span>  *=
 @return true on success, false if there is insufficient capacity=2E</span>=
<br><span>  */</span><br><span style=3D"color: hsl(0, 100%, 40%);">-static =
inline bool</span><br><span style=3D"color: hsl(0, 100%, 40%);">-buf_write_=
u8(struct buffer *dest, uint8_t data)</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-{</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    =
return buf_write(dest, &amp;data, sizeof(uint8_t));</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-}</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+bool buf_write_u8(struct buffer *dest, uint8_t data);</span><=
br><span> </span><br><span> /**</span><br><span>  * Append a uint16_t to a =
buffer in network byte order=2E</span><br><span>@@ -1298,12 +1163,7 @@</spa=
n><br><span>  *</span><br><span>  * @return true on success, false if there=
 is insufficient capacity=2E</span><br><span>  */</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-static inline bool</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-buf_write_u16(struct buffer *dest, uint16_t data)<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-{</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-    uint16_t u16 =3D htons(data);</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-    return buf_write(dest, &am=
p;u16, sizeof(uint16_t));</span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+bool buf_write=
_u16(struct buffer *dest, uint16_t data);</span><br><span> </span><br><span=
> /**</span><br><span>  * Append a uint32_t to a buffer in network byte ord=
er=2E</span><br><span>@@ -1313,12 +1173,7 @@</span><br><span>  *</span><br>=
<span>  * @return true on success, false if there is insufficient capacity=
=2E</span><br><span>  */</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-static inline bool</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
buf_write_u32(struct buffer *dest, uint32_t data)</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-{</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-    uint32_t u32 =3D htonl(data);</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-    return buf_write(dest, &amp;u32, sizeof(uint32_t));=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-}</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+bool buf_write_u32(struct buffer *dest,=
 uint32_t data);</span><br><span> </span><br><span> /**</span><br><span>  *=
 Append a uint64_t to a buffer in network byte order=2E</span><br><span>@@ =
-1328,12 +1183,7 @@</span><br><span>  *</span><br><span>  * @return true on=
 success, false if there is insufficient capacity=2E</span><br><span>  */</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-static inline bool</spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">-buf_write_u64(struct buffe=
r *dest, uint64_t data)</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-{</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    uint64_t u64 =
=3D htonll(data);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    =
return buf_write(dest, &amp;u64, sizeof(uint64_t));</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-}</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+bool buf_write_u64(struct buffer *dest, uint64_t data);</span=
><br><span> </span><br><span> /**</span><br><span>  * Copy the content of o=
ne buffer to the end of another=2E</span><br><span>@@ -1361,16 +1211,7 @@</=
span><br><span>  * @return true on success, false if \c src has fewer than =
\c n bytes or</span><br><span>  *         \c dest has insufficient capacity=
=2E</span><br><span>  */</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-static inline bool</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
buf_copy_n(struct buffer *dest, struct buffer *src, int n)</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-{</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-    const uint8_t *cp =3D buf_read_alloc(src, n);</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-    if (!cp)</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-    {</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-        return false;</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-    }</span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-    return buf_write(dest, cp, n);</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+b=
ool buf_copy_n(struct buffer *dest, struct buffer *src, int n);</span><br><=
span> </span><br><span> /**</span><br><span>  * Copy a range of bytes from =
one buffer into a specific position in another=2E</span><br><span>@@ -1388,=
22 +1229,7 @@</span><br><span>  *</span><br><span>  * @return true on succe=
ss, false if any index or length is out of range=2E</span><br><span>  */</s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">-static inline bool</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-buf_copy_range(struct buffe=
r *dest, int dest_index, const struct buffer *src, int src_index,</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-               int src_len)</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-{</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-    if (src_index &lt; 0 || src_len &lt; 0 =
|| src_index + src_len &gt; src-&gt;len || dest_index &lt; 0</span><br><spa=
n style=3D"color: hsl(0, 100%, 40%);">-        || dest-&gt;offset + dest_in=
dex + src_len &gt; dest-&gt;capacity)</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-    {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
        return false;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
    }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    memcpy(dest-=
&gt;data + dest-&gt;offset + dest_index, src-&gt;data + src-&gt;offset + sr=
c_index, src_len);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   =
 if (dest_index + src_len &gt; dest-&gt;len)</span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-    {</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-        dest-&gt;len =3D dest_index + src_len;</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-    }</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-    return true;</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+bool bu=
f_copy_range(struct buffer *dest, int dest_index, const struct buffer *src,=
 int src_index, int src_len);</span><br><span> </span><br><span> /**</span>=
<br><span>  * Truncate \c src to \c len bytes and copy any excess to \c des=
t=2E</span><br><span>@@ -1418,28 +1244,7 @@</span><br><span>  *</span><br><=
span>  * @return true on success, false if \c len is negative or copying fa=
ils=2E</span><br><span>  */</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-static inline bool</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-buf_copy_excess(struct buffer *dest, struct buffer *src, int len)</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-{</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-    if (len &lt; 0)</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-    {</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-        return false;</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-    }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    if =
(src-&gt;len &gt; len)</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-    {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        struct =
buffer b =3D *src;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   =
     src-&gt;len =3D len;</span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-        if (!buf_advance(&amp;b, len))</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-        {</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-            return false;</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-        }</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-        return buf_copy(dest, &amp;b);</span><br><span style=3D"color: hsl=
(0, 100%, 40%);">-    }</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-    else</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    {</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-        return true;</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-    }</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-}</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+bool buf_copy_excess(struct buffer *dest, struct buffer *src,=
 int len);</span><br><span> </span><br><span> /**</span><br><span>  * Read =
bytes from the front of a buffer into a caller-supplied destination=2E</spa=
n><br><span>@@ -1452,17 +1257,7 @@</span><br><span>  *</span><br><span>  * =
@return true on success, false if \c src has fewer than \c size bytes=2E</s=
pan><br><span>  */</span><br><span style=3D"color: hsl(0, 100%, 40%);">-sta=
tic inline bool</span><br><span style=3D"color: hsl(0, 100%, 40%);">-buf_re=
ad(struct buffer *src, void *dest, int size)</span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-{</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-    const uint8_t *cp =3D buf_read_alloc(src, size);</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-    if (!cp)</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-    {</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-        return false;</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-    }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    mem=
cpy(dest, cp, size);</span><br><span style=3D"color: hsl(0, 100%, 40%);">- =
   return true;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-}</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+bool buf_read(struct buf=
fer *src, void *dest, int size);</span><br><span> </span><br><span> /**</sp=
an><br><span>  * Return the first byte of the buffer without consuming it=
=2E</span><br><span>@@ -1491,16 +1286,7 @@</span><br><span>  *</span><br><s=
pan>  * @return The byte value (0=E2=80=93255), or -1 if the buffer is empt=
y=2E</span><br><span>  */</span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-static inline int</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
buf_read_u8(struct buffer *buf)</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-{</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    int re=
t =3D buf_peek_u8(buf);</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-    if (ret &gt;=3D 0)</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-    {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        buf_a=
dvance(buf, 1);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    }<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-    return ret;</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-}</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+int buf_read_u8(struct buffer *buf);</span><br=
><span> </span><br><span> /**</span><br><span>  * Read and consume a uint16=
_t from the front of a buffer=2E</span><br><span>@@ -1512,16 +1298,7 @@</sp=
an><br><span>  * @return The host-byte-order value, or -1 if the buffer has=
 fewer than 2</span><br><span>  *         bytes=2E</span><br><span>  */</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-static inline int</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-buf_read_u16(struct buffer *b=
uf)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-{</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-    uint16_t ret;</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-    if (!buf_read(buf, &amp;ret, sizeof(ui=
nt16_t)))</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    {</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-        return -1;</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-    }</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-    return ntohs(ret);</span><br><span style=3D=
"color: hsl(0, 100%, 40%);">-}</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+int buf_read_u16(struct buffer *buf);</span><br><span> </span><b=
r><span> /**</span><br><span>  * Read and consume a uint32_t from the front=
 of a buffer=2E</span><br><span>@@ -1534,27 +1311,7 @@</span><br><span>  * =
@return The host-byte-order value, or 0 if the buffer has fewer than 4</spa=
n><br><span>  *         bytes (check \c *good to distinguish from a legitim=
ate zero)=2E</span><br><span>  */</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-static inline uint32_t</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-buf_read_u32(struct buffer *buf, bool *good)</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-{</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-    uint32_t ret;</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-    if (!buf_read(buf, &amp;ret, sizeof(uint32_t)))</span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-    {</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-        if (good)</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-        {</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-            *good =3D false;</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-        }</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-        return 0;</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-    }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    else</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-    {</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-        if (good)</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-        {</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-            *good =3D true;</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-        }</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-        return ntohl(ret);</span><br><span style=3D"color: hsl(0,=
 100%, 40%);">-    }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-}=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+uint32_t buf_read_u=
32(struct buffer *buf, bool *good);</span><br><span> </span><br><span> /**<=
/span><br><span>  * Read and consume a uint64_t from the front of a buffer=
=2E</span><br><span>@@ -1567,27 +1324,7 @@</span><br><span>  * @return The =
host-byte-order value, or 0 if the buffer has fewer than 8</span><br><span>=
  *         bytes (check \c *good to distinguish from a legitimate zero)=2E=
</span><br><span>  */</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
static inline uint64_t</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-buf_read_u64(struct buffer *buf, bool *good)</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-{</span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-    uint64_t ret;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
    if (!buf_read(buf, &amp;ret, sizeof(uint64_t)))</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-    {</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-        if (good)</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-        {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
            *good =3D false;</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-        }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-     =
   return 0;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    }</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-    else</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-    {</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-        if (good)</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-        {</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-            *good =3D true;</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-        }</span><br><span style=3D"color: hsl(0, 100%, 40%);">- =
       return ntohll(ret);</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-    }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-}</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+uint64_t buf_read_u64(struct =
buffer *buf, bool *good);</span><br><span> </span><br><span> /** Return tru=
e if buffer contents are equal */</span><br><span> static inline bool</span=
><br><span>@@ -1600,29 +1337,13 @@</span><br><span>  * Compare src buffer c=
ontents with match=2E</span><br><span>  * *NOT* constant time=2E Do not use=
 when comparing HMACs=2E</span><br><span>  */</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-static inline bool</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-buf_string_match(const struct buffer *src, const void =
*match, int size)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-{</s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">-    if (size !=3D src-&g=
t;len)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    {</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-        return false;</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-    }</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-    return memcmp(CBPTR(src), match, size) =3D=
=3D 0;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-}</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+bool buf_string_match(const struc=
t buffer *src, const void *match, int size);</span><br><span> </span><br><s=
pan> /**</span><br><span>  * Compare first size bytes of src buffer content=
s with match=2E</span><br><span>  * *NOT* constant time=2E Do not use when =
comparing HMACs=2E</span><br><span>  */</span><br><span style=3D"color: hsl=
(0, 100%, 40%);">-static inline bool</span><br><span style=3D"color: hsl(0,=
 100%, 40%);">-buf_string_match_head(const struct buffer *src, const void *=
match, int size)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-{</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-    if (size &lt; 0 || si=
ze &gt; src-&gt;len)</span><br><span style=3D"color: hsl(0, 100%, 40%);">- =
   {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        return fa=
lse;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    }</span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-    return memcmp(CBPTR(src), mat=
ch, size) =3D=3D 0;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-}<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+bool buf_string_matc=
h_head(const struct buffer *src, const void *match, int size);</span><br><s=
pan> </span><br><span> #if defined(__GNUC__) || defined(__clang__)</span><b=
r><span> #pragma GCC diagnostic pop</span><br><span>@@ -1970,18 +1691,7 @@<=
/span><br><span>  *</span><br><span>  * @param a  The arena to free=2E</spa=
n><br><span>  */</span><br><span style=3D"color: hsl(0, 100%, 40%);">-stati=
c inline void</span><br><span style=3D"color: hsl(0, 100%, 40%);">-gc_free(=
struct gc_arena *a)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-{<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-    if (a-&gt;list)</s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">-    {</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-        x_gc_free(a);</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-    }</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-    if (a-&gt;list_special)</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-    {</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-        x_gc_freespecial(a);</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-    }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+void gc_free(struc=
t gc_arena *a);</span><br><span> </span><br><span> /**</span><br><span>  * =
Free all allocations in a garbage collection arena and reinitialise it=2E</=
span><br><span>diff --git a/src/openvpn/error=2Ec b/src/openvpn/error=2Ec</=
span><br><span>index 18d0b57=2E=2Efc9c8bd 100644</span><br><span>--- a/src/=
openvpn/error=2Ec</span><br><span>+++ b/src/openvpn/error=2Ec</span><br><sp=
an>@@ -382,6 +382,12 @@</span><br><span>  * Apply muting filter=2E</span><b=
r><span>  */</span><br><span> bool</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+msg_test(msglvl_t flags)</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    return check_debug_level(flags) &amp;&amp; dont_mute(flags);</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+bool</span><br><span> dont_mute(msglvl_t flags)</span><br><span> =
{</span><br><span>     bool ret =3D true;</span><br><span>@@ -416,6 +422,12=
 @@</span><br><span> }</span><br><span> </span><br><span> void</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+assert_failed_nocond(const char =
*filename, int line)</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_failed=
(filename, line, NULL);</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+void</span><br><span> assert_fail=
ed(const char *filename, int line, const char *condition)</span><br><span> =
{</span><br><span>     if (condition)</span><br><span>diff --git a/src/open=
vpn/error=2Eh b/src/openvpn/error=2Eh</span><br><span>index 91d4ffe=2E=2E6f=
b2604 100644</span><br><span>--- a/src/openvpn/error=2Eh</span><br><span>++=
+ b/src/openvpn/error=2Eh</span><br><span>@@ -227,13 +227,20 @@</span><br><=
span>         }                                          \</span><br><span>=
     } while (false)</span><br><span> #else</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-#define ASSERT(x)                                    =
\</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    do              =
                                 \</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-    {                                                \</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-        if (!(x))            =
                        \</span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-        {                                            \</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-            assert_failed(__FILE__, __=
LINE__, NULL); \</span><br><span style=3D"color: hsl(0, 100%, 40%);">-     =
   }                                            \</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+void</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+assert_failed_nocond(const char *filename, int line)</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+#ifndef _MSC_VER</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    __attribute__((__noreturn_=
_))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#endif</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    ;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+#define ASSERT(x)                             \</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    do                          =
              \</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
{                                         \</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+        if (!(x))                             \</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+        {              =
                       \</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+            assert_failed_nocond(__FILE__, __LINE__); \</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+        }                         =
            \</span><br><span>     } while (false)</span><br><span> #endif<=
/span><br><span> </span><br><span>@@ -256,11 +263,7 @@</span><br><span> }</=
span><br><span> </span><br><span> /** Return true if flags represent an ena=
bled, not muted log level */</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-static inline bool</span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-msg_test(msglvl_t flags)</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-{</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    return ch=
eck_debug_level(flags) &amp;&amp; dont_mute(flags);</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-}</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+bool msg_test(msglvl_t flags);</span><br><span> </span><br><s=
pan> #if PORT_SHARE</span><br><span> /* Call if we forked */</span><br><spa=
n>diff --git a/tests/unit_tests/openvpn/mock_msg=2Ec b/tests/unit_tests/ope=
nvpn/mock_msg=2Ec</span><br><span>index 456b859=2E=2E8a1c720 100644</span><=
br><span>--- a/tests/unit_tests/openvpn/mock_msg=2Ec</span><br><span>+++ b/=
tests/unit_tests/openvpn/mock_msg=2Ec</span><br><span>@@ -144,6 +144,12 @@<=
/span><br><span> }</span><br><span> </span><br><span> bool</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+msg_test(msglvl_t flags)</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    return check_debug_level(flags) &amp;&amp; do=
nt_mute(flags);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+bool</span><br><span> dont_mute(msglvl_t =
flags)</span><br><span> {</span><br><span>     return true;</span><br></pre=
><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/24=
69?usp=3Demail">change 2469</a>=2E To unsubscribe, or for help writing mail=
 filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Dem=
ail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/Emai=
lMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eor=
g/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet=
/c/openvpn/+/2469?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Cha=
nge"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: newcha=
nge </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div=
 style=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display=
:none"> Gerrit-Change-Id: Ib37dba4526202605a40122695ef0a652598d9970 </div>
=
<div style=3D"display:none"> Gerrit-Change-Number: 2469 </div>
<div style=
=3D"display:none"> Gerrit-PatchSet: 1 </div>
<div style=3D"display:none"> G=
errit-Owner: Herman Semenoff </div>
<div style=3D"display:none"> Gerrit-Rev=
iewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D=
"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourcefo=
rge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne Sc=
hwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>

</body></html>
--uoRMfk6n16A=--


--===============6012384539488862435==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============6012384539488862435==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============6012384539488862435==--

