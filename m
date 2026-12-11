Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83BAB606A31A
	for <openvpn-devel@archiver.kernel.org>; Fri, 11 Dec 2026 22:44:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=NQeQJTBn;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=MK/Wzp9X;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=M+6UqhAH;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=QxRSLp8f
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Q8GXFfhCpj1bH1qk70WVcRknB5h7Uv48I/gCPPN4b3I=; b=NQeQJTBnrgv7AbYp1N3ldRAZWk
	LdesBGGMZ6nlU6HI4dCPbsmdpxON1iT58VsSVHCoHql5cXviqPPymut0S/tM67XQ15MoObNzycoRz
	/FaoJ9XTnFNva7V2qtJNJ/XjJ9gRb0PO9+LE0FcQ/mFTHLwmm+iekI7z92NseXPezt/8=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xc9Lr-000000008Vb-1wvP;
	Fri, 11 Dec 2026 22:44:31 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xc9Lp-000000008VT-3cdP
 for openvpn-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 22:44:29 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=pT5a9MzdwBpctKTBWrOQfL4o+rzm5/5WKRZIFgCTGlo=; b=MK/Wzp9XaReOt2tTkeWpmmbAJS
 XVhE+b2PP7QCY6Wl8zYVkDu4ccd6XNmiY7TVXMlaARBqV6xqHQ2LkvlUbpZMSoMXvuMGDUzlm3Dat
 IVKtSmGSTTCGwZq7+6km591XNbLZKv/R6Ne0iF3tFVzFsNt8xqmAhe8cdTi8BOd6Nh0c=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=pT5a9MzdwBpctKTBWrOQfL4o+rzm5/5WKRZIFgCTGlo=; b=M+6UqhAHzd1SsI8ugDbEO4LKPN
 UDaLhBh9EVWqJL7ziG21Vo82JBf6sbfjNc+Jkla3sCmBc1SrKWeyD+dpdheHFDQLCnn2K+LtDlMfM
 ObM9f0MMR2Yz9Lo+JawEKgq/Dy4X+ed3h2oFDpsgXjCDwJ2KKUSQCLot5WL6p3uPh/tc=;
Received: from mail-wm1-f42.google.com ([209.85.128.42])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xc9Lo-000000002W7-272a for openvpn-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 22:44:29 +0000
Received: by mail-wm1-f42.google.com with SMTP id
 5b1f17b1804b1-4bc2d6c2339so9119735e9.3
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 11 Dec 2026 14:44:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797029062; x=1797633862; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=pT5a9MzdwBpctKTBWrOQfL4o+rzm5/5WKRZIFgCTGlo=;
 b=QxRSLp8fejVItTWhHllO1bficMcIB/+XIi+5ssgUse1SmRpxygn1dXBu4xhLnY4BIV
 KE8RyAeVYmi3sHCtL1WYXFeUKjLTKyFvhIP10ClQyk/Uii8ykAawNV9Q8rN1vMCGkEnT
 xPJbNKAL9nkMrSXWEPDPXQtLwv2Cde6FSHExta4+UzNqnNgVsghkGCCQsOgWKsut4RKE
 uYAjVQj+qV5M+VY4rKDCBGy9ybRj7JDSa6Wm8PxsJEzsg+T7B7syw24yxDZLEk6BShGR
 hJalnlyhqnFQ71W5GCnQoW+OxTrerZS+Ijan6UJiihucliKaWrt5XU+jzKmIVsOukQ16
 4mfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797029062; x=1797633862;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=pT5a9MzdwBpctKTBWrOQfL4o+rzm5/5WKRZIFgCTGlo=;
 b=10HWHWB9Oc2cSpO/2k7f+aQXY49AJv0t8rj64rYSgAZfhs1l+BVOUqv5FWlPu4sUEL
 3Foy7+1/zgHjQirhTvRntFMGoHyNzP9nIxQHBjN9EBa9BJu48YkaSe4xfWttNvSnJF+v
 GvHbm94QLSe4MLHh0NedWYer5D7KD0QPjo+uXfHXxRzNjf6dtd54Ba5EneG37/tUbVls
 5DIgHbu/MrrJsQEtSN8MCvn4ckvsRjmdeHrpMUr1L3WuZyt7XEpzDY+3eZJFLCFjGYRf
 Er86pULTv0UxZQdrGfOfArsmwKojFxMrdsbLG+a7+dcoEdw+qMHxr6t20rhQr/l8v5rE
 TXQQ==
X-Gm-Message-State: APuU4Z+mUhzrZPWMh2Dtk+p4Iq7x/G3fKJLp7V/NRVoxC5obCMPNmvr+
 1Y934hrWjocbm/xkOB7ODRpeFQt5UcHHd/MDxXah5wPEzzce0tPTOW2HXabW3zZ+vbVnddxiS6J
 9AqrEB+EZYNWA9cFkmAXlSShdCWubjcLjdPdL/MTjf7zxRBLEZjsFSOglVjV/h2mGTkIF
X-Gm-Gg: AZFdTZem7p/TG7QpoinIR6fr1qCGKcfTzSeKS10w6Z9luWRQ/Y4sf0K3UtXB0mb7qlC
 ELmEne8T8MwdVMiwNADbQpZ4b0V20uGALsQexxcWoT3YAhz/GBunW4Jjo1Lg+7J/RzWd/FZvaLS
 aNQmyQYOBR4Xi5Ya4CzFtRWwJucUspku/SbvvUX9mQEJVzyS423dbHIbNJifumSGS6TA6uAfFAF
 5uG7LfSg/yuqok1zcMQRQWD4XSxn2yb8AWvjsLd1GAAVHtL7eaIAmsBgHoscs6KzRgQgIHDyWc5
 kUSB6C4lzYRzytRTdSpPBKWoWaREiJO34lK7YrsKN9sTD+ZvHUTB9ydVk+arWrJrOnyLtLRl+Rc
 emHGrTlUJpDEUzQjK2DLTUoRuX/SVfwy1Gk0xJlL5pMFAQDFxu3T8ry0aC+B6XfEYN8iU6DQQcx
 2PToDBZpad/PQsW1eLmzlKK5xo5zIDSjAObXsotmOEObyO6/NcH33S6Xor8FoJFkZoKJDM6ymY7
 QvHqtHEsylx1qR76c68fVHEjlTb2N/q6ekjMFbXVTjs28Noxxvoksjq0G8MlK4+b44EkpxdNQEE
 1+ZnoZvpf7Bpp11Wi1g1l3Ybb7vQFdGDu6TCxqvRg8OYeOD8YJ3WIXXj3Rgo2vKHTd9ppumFbZj
 gR+TGxEz7u/YB2OdH52UcqAsWB+DE7wMgDifHno5ZsHDsvjviO/RsLrtuOzUaTmLVsliNoFxPHE
 ByskTvckH4ju7wjwCOAWfxrGpouLX3QwP2ogjR
X-Received: by 2002:a05:600c:4e47:b0:4bb:5d39:95fa with SMTP id
 5b1f17b1804b1-4bc27a0d510mr87961605e9.12.1797029061721; 
 Fri, 11 Dec 2026 14:44:21 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc2a781f4asm78270185e9.6.2026.12.11.14.44.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 14:44:21 -0800 (PST)
X-Google-Original-From: "Frank Lichtenheld (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 11 Dec 2026 22:44:17 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I4f8dda31e3e4cfd7ca8895e0771e6c3d0af4e7fe
X-Gerrit-Change-Number: 2421
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2421?usp=email>
X-Gerrit-Commit: 5e4f07d1746f71dcaea862069928f4a9910bab71
In-Reply-To: <gerrit.1797004363000.I4f8dda31e3e4cfd7ca8895e0771e6c3d0af4e7fe@gerrit.openvpn.net>
References: <gerrit.1797004363000.I4f8dda31e3e4cfd7ca8895e0771e6c3d0af4e7fe@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3MDA0MzYzMDAwLkk0ZjhkZGEzMWUzZTRjZmQ3Y2E4ODk1ZTA3NzFlNmMzZDBhZjRlN2ZlQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <5d817967936286174e0b7a213af002447a093ceb-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xc9Lo-000000002W7-272a
Subject: [Openvpn-devel] [S] Change in openvpn[master]: buffer: Switch
 buf_parse param size to size_t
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
Reply-To: frank@lichtenheld.com, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Frank Lichtenheld \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============1076469886566027225=="
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1076469886566027225==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="LB4ch+a9Aew="; charset=UTF-8

--LB4ch+a9Aew=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Frank Lichtenheld, R=C4=
=83zvan Cojocaru=2E

Hello Arne Schwabe, R=C4=83zvan Cojocaru, 

I'd like y=
ou to reexamine a change=2E Please visit

    https://gerrit=2Eopenvpn=2Ene=
t/c/openvpn/+/2421?usp=3Demail

to look at the new patch set (#2)=2E

The f=
ollowing approvals got outdated and were removed:
Code-Review-1 by R=C4=83z=
van Cojocaru


Change subject: buffer: Switch buf_parse param size to size_=
t
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

buffer: Sw=
itch buf_parse param size to size_t

Most callers already used it that way,=
 switch the
few remaining ones over=2E

Change-Id: I4f8dda31e3e4cfd7ca8895e=
0771e6c3d0af4e7fe
Signed-off-by: Frank Lichtenheld <frank@lichtenheld=2Ecom=
>
---
M src/openvpn/buffer=2Ec
M src/openvpn/buffer=2Eh
M src/openvpn/misc=
=2Ec
M src/openvpn/options_parse=2Ec
M src/openvpn/pool=2Ec
5 files changed=
, 9 insertions(+), 17 deletions(-)


  git pull ssh://gerrit=2Eopenvpn=2Ene=
t:29418/openvpn refs/changes/21/2421/2

diff --git a/src/openvpn/buffer=2Ec=
 b/src/openvpn/buffer=2Ec
index c33a987=2E=2E126de0c 100644
--- a/src/openv=
pn/buffer=2Ec
+++ b/src/openvpn/buffer=2Ec
@@ -780,10 +780,10 @@
  */
 
 bo=
ol
-buf_parse(struct buffer *buf, const int delim, char *line, const int si=
ze)
+buf_parse(struct buffer *buf, const int delim, char *line, const size_=
t size)
 {
     bool eol =3D false;
-    int n =3D 0;
+    size_t n =3D 0;
=
     int c;
 
     ASSERT(size > 0);
diff --git a/src/openvpn/buffer=2Eh b/=
src/openvpn/buffer=2Eh
index 32b49d3=2E=2E09ef677 100644
--- a/src/openvpn/=
buffer=2Eh
+++ b/src/openvpn/buffer=2Eh
@@ -913,7 +913,7 @@
  *         ext=
racted; true otherwise (including when a delimiter was found
  *         or=
 \c line was truncated)=2E
  */
-bool buf_parse(struct buffer *buf, const i=
nt delim, char *line, const int size);
+bool buf_parse(struct buffer *buf, =
const int delim, char *line, const size_t size);
 
 /** @name Hex Dump
  * =
 @brief Output a binary buffer to a hex string and return it=2E
diff --git =
a/src/openvpn/misc=2Ec b/src/openvpn/misc=2Ec
index 9a307a2=2E=2E3986a31 10=
0644
--- a/src/openvpn/misc=2Ec
+++ b/src/openvpn/misc=2Ec
@@ -133,7 +133,7=
 @@
         return NULL;
     }
 
-    const int work_len =3D (int)len + 1=
;
+    const size_t work_len =3D len + 1;
     char *work =3D (char *)gc_ma=
lloc(work_len, false, gc);
 
     struct buffer b;
diff --git a/src/openvpn=
/options_parse=2Ec b/src/openvpn/options_parse=2Ec
index 0a5eae5=2E=2E404f9=
14 100644
--- a/src/openvpn/options_parse=2Ec
+++ b/src/openvpn/options_par=
se=2Ec
@@ -234,17 +234,13 @@
     } u;
 };
 
-#if defined(__GNUC__) || defi=
ned(__clang__)
-#pragma GCC diagnostic push
-#pragma GCC diagnostic ignored=
 "-Wsign-conversion"
-#endif
-
 static bool
-in_src_get(const struct in_src=
 *is, char *line, const int size)
+in_src_get(const struct in_src *is, char=
 *line, const size_t size)
 {
     if (is->type =3D=3D IS_TYPE_FP)
     {
-=
        return BOOL_CAST(fgets(line, size, is->u=2Efp));
+        ASSERT(si=
ze <=3D INT_MAX);
+        return BOOL_CAST(fgets(line, (int)size, is->u=2E=
fp));
     }
     else if (is->type =3D=3D IS_TYPE_BUF)
     {
@@ -284,7 +2=
80,7 @@
         if (!buf_safe(&buf, strlen(line) + 1))
         {
        =
     /* Increase buffer size */
-            struct buffer buf2 =3D alloc_b=
uf(buf=2Ecapacity * 2);
+            struct buffer buf2 =3D alloc_buf(buf_f=
orward_capacity_total(&buf) * 2);
             ASSERT(buf_copy(&buf2, &buf)=
);
             buf_clear(&buf);
             free_buf(&buf);
@@ -303,10 +2=
99,6 @@
     return ret;
 }
 
-#if defined(__GNUC__) || defined(__clang__)
=
-#pragma GCC diagnostic pop
-#endif
-
 static int
 check_inline_file(const =
struct in_src *is, char *p[], struct gc_arena *gc)
 {
diff --git a/src/open=
vpn/pool=2Ec b/src/openvpn/pool=2Ec
index eafd553=2E=2E9ee7601 100644
--- a=
/src/openvpn/pool=2Ec
+++ b/src/openvpn/pool=2Ec
@@ -589,7 +589,7 @@
 void
=
 ifconfig_pool_read(struct ifconfig_pool_persist *persist, struct ifconfig_=
pool *pool)
 {
-    const int buf_size =3D 128;
+    const size_t buf_size =
=3D 128;
 
     update_time();
 

-- 
To view, visit https://gerrit=2Eopenv=
pn=2Enet/c/openvpn/+/2421?usp=3Demail
To unsubscribe, or for help writing m=
ail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Ger=
rit-MessageType: newpatchset
Gerrit-Project: openvpn
Gerrit-Branch: master
=
Gerrit-Change-Id: I4f8dda31e3e4cfd7ca8895e0771e6c3d0af4e7fe
Gerrit-Change-N=
umber: 2421
Gerrit-PatchSet: 2
Gerrit-Owner: Frank Lichtenheld <frank@licht=
enheld=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Ge=
rrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-CC: open=
vpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: R=C4=
=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Attention: Arne Schwabe <ar=
ne-openvpn@rfc2549=2Eorg>
Gerrit-Attention: Frank Lichtenheld <frank@lichte=
nheld=2Ecom>

--LB4ch+a9Aew=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Frank Lichtenheld, R=C4=83zvan Cojocaru=
=2E </p>
<p>Frank Lichtenheld <strong>uploaded patch set #2</strong> to thi=
s change=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/242=
1?usp=3Demail">View Change</a></p><p>The following approvals got outdated a=
nd were removed:
Code-Review-1 by R=C4=83zvan Cojocaru</p><pre class=3D"blo=
cks" style=3D"font-family: monospace,monospace; white-space: pre-wrap;">buf=
fer: Switch buf_parse param size to size_t<br><br>Most callers already used=
 it that way, switch the<br>few remaining ones over=2E<br><br>Change-Id: I4=
f8dda31e3e4cfd7ca8895e0771e6c3d0af4e7fe<br>Signed-off-by: Frank Lichtenheld=
 &lt;frank@lichtenheld=2Ecom&gt;<br>---<br>M src/openvpn/buffer=2Ec<br>M sr=
c/openvpn/buffer=2Eh<br>M src/openvpn/misc=2Ec<br>M src/openvpn/options_par=
se=2Ec<br>M src/openvpn/pool=2Ec<br>5 files changed, 9 insertions(+), 17 de=
letions(-)<br><br></pre><pre class=3D"blocks" style=3D"font-family: monospa=
ce,monospace; white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet=
:29418/openvpn refs/changes/21/2421/2</pre><pre style=3D"font-family: monos=
pace,monospace; white-space: pre-wrap;"><span>diff --git a/src/openvpn/buff=
er=2Ec b/src/openvpn/buffer=2Ec</span><br><span>index c33a987=2E=2E126de0c =
100644</span><br><span>--- a/src/openvpn/buffer=2Ec</span><br><span>+++ b/s=
rc/openvpn/buffer=2Ec</span><br><span>@@ -780,10 +780,10 @@</span><br><span=
>  */</span><br><span> </span><br><span> bool</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-buf_parse(struct buffer *buf, const int delim, char=
 *line, const int size)</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+buf_parse(struct buffer *buf, const int delim, char *line, const size_t=
 size)</span><br><span> {</span><br><span>     bool eol =3D false;</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-    int n =3D 0;</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    size_t n =3D 0;</span><br><sp=
an>     int c;</span><br><span> </span><br><span>     ASSERT(size &gt; 0);<=
/span><br><span>diff --git a/src/openvpn/buffer=2Eh b/src/openvpn/buffer=2E=
h</span><br><span>index 32b49d3=2E=2E09ef677 100644</span><br><span>--- a/s=
rc/openvpn/buffer=2Eh</span><br><span>+++ b/src/openvpn/buffer=2Eh</span><b=
r><span>@@ -913,7 +913,7 @@</span><br><span>  *         extracted; true oth=
erwise (including when a delimiter was found</span><br><span>  *         or=
 \c line was truncated)=2E</span><br><span>  */</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-bool buf_parse(struct buffer *buf, const int deli=
m, char *line, const int size);</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+bool buf_parse(struct buffer *buf, const int delim, char *line,=
 const size_t size);</span><br><span> </span><br><span> /** @name Hex Dump<=
/span><br><span>  *  @brief Output a binary buffer to a hex string and retu=
rn it=2E</span><br><span>diff --git a/src/openvpn/misc=2Ec b/src/openvpn/mi=
sc=2Ec</span><br><span>index 9a307a2=2E=2E3986a31 100644</span><br><span>--=
- a/src/openvpn/misc=2Ec</span><br><span>+++ b/src/openvpn/misc=2Ec</span><=
br><span>@@ -133,7 +133,7 @@</span><br><span>         return NULL;</span><b=
r><span>     }</span><br><span> </span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-    const int work_len =3D (int)len + 1;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    const size_t work_len =3D len + 1;</s=
pan><br><span>     char *work =3D (char *)gc_malloc(work_len, false, gc);</=
span><br><span> </span><br><span>     struct buffer b;</span><br><span>diff=
 --git a/src/openvpn/options_parse=2Ec b/src/openvpn/options_parse=2Ec</spa=
n><br><span>index 0a5eae5=2E=2E404f914 100644</span><br><span>--- a/src/ope=
nvpn/options_parse=2Ec</span><br><span>+++ b/src/openvpn/options_parse=2Ec<=
/span><br><span>@@ -234,17 +234,13 @@</span><br><span>     } u;</span><br><=
span> };</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-#if defined(__GNUC__) || defined(__clang__)</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-#pragma GCC diagnostic push</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-#pragma GCC diagnostic ignored &quot;-Wsig=
n-conversion&quot;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#en=
dif</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span> =
static bool</span><br><span style=3D"color: hsl(0, 100%, 40%);">-in_src_get=
(const struct in_src *is, char *line, const int size)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+in_src_get(const struct in_src *is, char =
*line, const size_t size)</span><br><span> {</span><br><span>     if (is-&g=
t;type =3D=3D IS_TYPE_FP)</span><br><span>     {</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-        return BOOL_CAST(fgets(line, size, is-&g=
t;u=2Efp));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
ASSERT(size &lt;=3D INT_MAX);</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+        return BOOL_CAST(fgets(line, (int)size, is-&gt;u=2Efp));<=
/span><br><span>     }</span><br><span>     else if (is-&gt;type =3D=3D IS_=
TYPE_BUF)</span><br><span>     {</span><br><span>@@ -284,7 +280,7 @@</span>=
<br><span>         if (!buf_safe(&amp;buf, strlen(line) + 1))</span><br><sp=
an>         {</span><br><span>             /* Increase buffer size */</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-            struct buffer b=
uf2 =3D alloc_buf(buf=2Ecapacity * 2);</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+            struct buffer buf2 =3D alloc_buf(buf_forward=
_capacity_total(&amp;buf) * 2);</span><br><span>             ASSERT(buf_cop=
y(&amp;buf2, &amp;buf));</span><br><span>             buf_clear(&amp;buf);<=
/span><br><span>             free_buf(&amp;buf);</span><br><span>@@ -303,10=
 +299,6 @@</span><br><span>     return ret;</span><br><span> }</span><br><s=
pan> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-#if defined(__GN=
UC__) || defined(__clang__)</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-#pragma GCC diagnostic pop</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-#endif</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</sp=
an><br><span> static int</span><br><span> check_inline_file(const struct in=
_src *is, char *p[], struct gc_arena *gc)</span><br><span> {</span><br><spa=
n>diff --git a/src/openvpn/pool=2Ec b/src/openvpn/pool=2Ec</span><br><span>=
index eafd553=2E=2E9ee7601 100644</span><br><span>--- a/src/openvpn/pool=2E=
c</span><br><span>+++ b/src/openvpn/pool=2Ec</span><br><span>@@ -589,7 +589=
,7 @@</span><br><span> void</span><br><span> ifconfig_pool_read(struct ifco=
nfig_pool_persist *persist, struct ifconfig_pool *pool)</span><br><span> {<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-    const int buf_size=
 =3D 128;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    const =
size_t buf_size =3D 128;</span><br><span> </span><br><span>     update_time=
();</span><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2421?usp=3Demail">change 2421</a>=2E To unsubscribe, or =
for help writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2E=
net/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"htt=
p://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=
=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://=
gerrit=2Eopenvpn=2Enet/c/openvpn/+/2421?usp=3Demail"/><meta itemprop=3D"nam=
e" content=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerr=
it-MessageType: newpatchset </div>
<div style=3D"display:none"> Gerrit-Proj=
ect: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master </di=
v>
<div style=3D"display:none"> Gerrit-Change-Id: I4f8dda31e3e4cfd7ca8895e0=
771e6c3d0af4e7fe </div>
<div style=3D"display:none"> Gerrit-Change-Number: =
2421 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 2 </div>
<div sty=
le=3D"display:none"> Gerrit-Owner: Frank Lichtenheld &lt;frank@lichtenheld=
=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwab=
e &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Ge=
rrit-Reviewer: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<d=
iv style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=
=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attenti=
on: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D=
"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eo=
rg&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Frank Lichtenh=
eld &lt;frank@lichtenheld=2Ecom&gt; </div>

</body></html>
--LB4ch+a9Aew=--


--===============1076469886566027225==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============1076469886566027225==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============1076469886566027225==--

