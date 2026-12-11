Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31AEF606A31A
	for <openvpn-devel@archiver.kernel.org>; Fri, 11 Dec 2026 15:53:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=RUR35Uwu;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Fr/wsHNh;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=adx9DvaE;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=Iihfzed+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=2QXmhqvEGFC6TBr/HcnAGuFTaYx7nYd51b+cRWX28BA=; b=RUR35UwuoqQf8xKHemJhiCIwKl
	4hdyxDVSCnXw8PAXj5VIJBH82FbVcugZf02MEgvmfyDaktVhqBOBOf+GfPmtvMXiazCHnjiWBzGpN
	90sATlCgBW+ABd8hBGB1rrB1d7ywwLiwl+pc7/DrQve9eioA7WuWfbvkvCVQ6sW8mXO4=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xc2vc-000000004II-3hen;
	Fri, 11 Dec 2026 15:53:00 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xc2vZ-000000004I9-3bV6
 for openvpn-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 15:52:57 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=MzNm55UR/rxyEc9DmpFaDGHXmJyyN3oSL9MHX2Bv7Jw=; b=Fr/wsHNhTzsFI1YvhtLOn8Mxf7
 4UY6MzA+cg4XdAL0OHwbPDkd/IBdIAYIjTv4pb3CAjX9n2qeTEbxSgOrLW7lVIia+LjzNJHdHXwxN
 YD6ifQ8TlqJ+5lU1Q+DtNcc4xBa/m6bZf46gmrkC+Mz4SLASZGcMewSrQ6zWLQ5W3yH4=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=MzNm55UR/rxyEc9DmpFaDGHXmJyyN3oSL9MHX2Bv7Jw=; b=adx9DvaE8PX7cc7iokroWbuS7W
 0OTo/i8IRT/I8HSOOoaGXQjQ4N8oqQZmjdOIwqfcao/mBlS5Lr5ZTrwiOT7/TBUpz9gxdvwhlPQX9
 Eu+CtG4S8Enhu7DAsvNq7DWEIg1N/8UFsIRYN0TBXl1sEXWSwawuRr5It9eBjI2lvW8U=;
Received: from mail-wr1-f53.google.com ([209.85.221.53])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xc2vY-000000003az-1DVs for openvpn-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 15:52:57 +0000
Received: by mail-wr1-f53.google.com with SMTP id
 ffacd0b85a97d-4ac08f4a0b2so702937f8f.3
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 11 Dec 2026 07:52:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797004370; x=1797609170; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=MzNm55UR/rxyEc9DmpFaDGHXmJyyN3oSL9MHX2Bv7Jw=;
 b=Iihfzed+5waP4hc6tVcAvDgpLdDwWRIJYojl2F7ZY9asP/W0hEx4+JDgltCH/UtIEz
 seOVr+oSzSNPAMHwc/5uCCt8S/Xga6zKXfR8lZpFs2WxbdmMpjm936aFN3HhnlXQ/uIu
 iRMvMdKdpb67Nm66INlWusLMuUozNC7/VxsG17xV2HmaooNcI9IpIQSZ6hn0DS3Ne9xr
 HLlLoIpet36+3eEbxMmSa3paF1MjE+pF9cBeKZhFvbFY1nzOj3pKeeOk+YGy/9zxFR2P
 hYG3z7GdwzKGlQZvDgB+no+Hxz6rU1ZapJvlckIvTNODuc86IRtUmvP4TWIF8ncBXkmf
 w8dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797004370; x=1797609170;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=MzNm55UR/rxyEc9DmpFaDGHXmJyyN3oSL9MHX2Bv7Jw=;
 b=rwotOwDeLQRrQIwBASBfz6smNAbK3n57ApsIeKZpzncYarlf5Xt22n56iWK+f8jcYo
 l8UNadndCVELdkl1J7rQlsUNhXIl9zgAr+NLaLK1dtdzRcRfJ6xqYqig63oVUrwGiMOu
 injtqlFh6aR5hXCfFayhLUsbQAj/+GbLnIKSBUhJNlBBQQbAJzPMW7qKGSO9FwesHKPM
 wOtlInUXumzLyZy+3ZCCB0KTQEL2yECi3OkmFBEMuXbz3sxeg7CUn0IcmGxfOIjXfP+W
 qh3ppcKfWe//4Vx4llz2RLUltxPivjoITFB+pDumllG7Td06IL1bkdoRht7W9kJUyqLc
 nmrg==
X-Gm-Message-State: AB4q+uHsbEGkavaiS5iuU5yORmBt1ga0N6lmZ2SQbFf7DJxZihdPTMXw
 v8QcKfKFSWd7/pTE0U07oPNmPjIeqzaazYUvBV06Cquf1myRZdektLWIwA0atSvCA5i5Mrf3pVL
 MW6A0dbyI5uEofIB5fgES9lvStBBkURn/irwml7B1EbmIR2jW0uDMrDXoxWyLrzFgneAZhnvWop
 z850GNVQ==
X-Gm-Gg: AZFdTZdhXOURkt2+XoZ2TJ/rT7QecWrgWs00O1DQrHX/Dz0A1AAT70Qbzu1NplKIQnr
 pzf7fRDX91sAVGNicgV2dB3Jt3BV8PcK4Lox4ZFAiz2PIApfLUdEtZSrp9DkoC8k1YD7G/vYrsd
 tKUuCOR0bieKjxYWI18erdTIKHxtXJkxvkuPceTPjAMNO1SIsLpUIFuO/UGcHbZapA6ycBdWCiI
 V40n7MFZrzzaZKqbsmeSDe6KwJ1kAtL5HVUnsJavTOO7LB7cepHNt/S1GLGk2MdUES4ydwFA6TO
 cY0Is9gFdlXy2hwJKrnqRHuUMDhVtTXRvvy7f+8xyKDEQHr1d0uXL6M41qVa9/EpM3zaAF3ujDX
 UDgwcvN1SMp1DVe06ak9uwn6rKHNTY9V1W4nRgmoPcmyxZQQVcIKVmpf7/FEtMnjzspRNsNHMnC
 Th0hCpMbgg9VvSKCtHeFlkUapcRVGy6C0yyI/xwb9Rnl2RNNSzTLpIpEnrXfx/4LeWLzLwxmLz8
 SAPediBuXFKRU1gF5em+UCjeLS+JgdDr+CwXGMCEePW5f/eWEsDMWz+oGD3hyggzUppXT4hPrto
 VHZT5boU8YIWm5OTl0RJVb9I41V/kiTKEM9uIFuXC92lJGXiFF0LXIv5QIyA7PEfAUnAA9fiA1D
 GKwhB1PGucdFXbUKxlgX+XzpRtfuENkVh94OzbUOUQ/kpZ5rLKapvjBFkovVVPFLrC+KlJQIrt7
 PGifbZtBu8zb8cyr0XEZ4rkbi6xfrtlrgb7Exd
X-Received: by 2002:a05:6000:1a8b:b0:4e4:64f9:46d6 with SMTP id
 ffacd0b85a97d-4e464f94756mr925524f8f.49.1797004369607; 
 Fri, 11 Dec 2026 07:52:49 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e33f5f9596sm6199520f8f.7.2026.12.11.07.52.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 07:52:49 -0800 (PST)
X-Google-Original-From: "Frank Lichtenheld (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 11 Dec 2026 15:52:48 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I4f8dda31e3e4cfd7ca8895e0771e6c3d0af4e7fe
X-Gerrit-Change-Number: 2421
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2421?usp=email>
X-Gerrit-Commit: d2855a6e13bb7a0b7a50d6be20a9472616bb2444
References: <gerrit.1797004363000.I4f8dda31e3e4cfd7ca8895e0771e6c3d0af4e7fe@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3MDA0MzYzMDAwLkk0ZjhkZGEzMWUzZTRjZmQ3Y2E4ODk1ZTA3NzFlNmMzZDBhZjRlN2ZlQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <d22a35c03f9e6fc8aebd069815317824c897b5b7-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xc2vY-000000003az-1DVs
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
Reply-To: frank@lichtenheld.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Frank Lichtenheld \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============4237371772841680211=="
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============4237371772841680211==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="piSHHxJ9kJE="; charset=UTF-8

--piSHHxJ9kJE=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2421?usp=3Demail

to review the following change=2E
=


Change subject: buffer: Switch buf_parse param size to size_t
=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

buffer: Switch buf_par=
se param size to size_t

Most callers already used it that way, switch the
=
few remaining ones over=2E

Change-Id: I4f8dda31e3e4cfd7ca8895e0771e6c3d0af=
4e7fe
Signed-off-by: Frank Lichtenheld <frank@lichtenheld=2Ecom>
---
M src/=
openvpn/buffer=2Ec
M src/openvpn/buffer=2Eh
M src/openvpn/misc=2Ec
M src/op=
envpn/options_parse=2Ec
M src/openvpn/pool=2Ec
5 files changed, 9 insertion=
s(+), 17 deletions(-)



  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/open=
vpn refs/changes/21/2421/1

diff --git a/src/openvpn/buffer=2Ec b/src/openv=
pn/buffer=2Ec
index c33a987=2E=2E126de0c 100644
--- a/src/openvpn/buffer=2E=
c
+++ b/src/openvpn/buffer=2Ec
@@ -780,10 +780,10 @@
  */
 
 bool
-buf_pars=
e(struct buffer *buf, const int delim, char *line, const int size)
+buf_par=
se(struct buffer *buf, const int delim, char *line, const size_t size)
 {
 =
    bool eol =3D false;
-    int n =3D 0;
+    size_t n =3D 0;
     int c;
=
 
     ASSERT(size > 0);
diff --git a/src/openvpn/buffer=2Eh b/src/openvpn/=
buffer=2Eh
index 32b49d3=2E=2E09ef677 100644
--- a/src/openvpn/buffer=2Eh
+=
++ b/src/openvpn/buffer=2Eh
@@ -913,7 +913,7 @@
  *         extracted; true=
 otherwise (including when a delimiter was found
  *         or \c line was=
 truncated)=2E
  */
-bool buf_parse(struct buffer *buf, const int delim, ch=
ar *line, const int size);
+bool buf_parse(struct buffer *buf, const int de=
lim, char *line, const size_t size);
 
 /** @name Hex Dump
  *  @brief Outp=
ut a binary buffer to a hex string and return it=2E
diff --git a/src/openvp=
n/misc=2Ec b/src/openvpn/misc=2Ec
index 9a307a2=2E=2E3986a31 100644
--- a/s=
rc/openvpn/misc=2Ec
+++ b/src/openvpn/misc=2Ec
@@ -133,7 +133,7 @@
        =
 return NULL;
     }
 
-    const int work_len =3D (int)len + 1;
+    const=
 size_t work_len =3D len + 1;
     char *work =3D (char *)gc_malloc(work_le=
n, false, gc);
 
     struct buffer b;
diff --git a/src/openvpn/options_par=
se=2Ec b/src/openvpn/options_parse=2Ec
index 0a5eae5=2E=2E482d86a 100644
--=
- a/src/openvpn/options_parse=2Ec
+++ b/src/openvpn/options_parse=2Ec
@@ -2=
34,17 +234,13 @@
     } u;
 };
 
-#if defined(__GNUC__) || defined(__clang_=
_)
-#pragma GCC diagnostic push
-#pragma GCC diagnostic ignored "-Wsign-con=
version"
-#endif
-
 static bool
-in_src_get(const struct in_src *is, char *=
line, const int size)
+in_src_get(const struct in_src *is, char *line, cons=
t size_t size)
 {
     if (is->type =3D=3D IS_TYPE_FP)
     {
-        retu=
rn BOOL_CAST(fgets(line, size, is->u=2Efp));
+        ASSERT(size <=3D INT_=
MAX);
+        return BOOL_CAST(fgets(line, (int)size, is->u=2Efp));
     }=

     else if (is->type =3D=3D IS_TYPE_BUF)
     {
@@ -284,7 +280,7 @@
    =
     if (!buf_safe(&buf, strlen(line) + 1))
         {
             /* Incr=
ease buffer size */
-            struct buffer buf2 =3D alloc_buf(buf=2Ecap=
acity * 2);
+            struct buffer buf2 =3D alloc_buf(BCAP(&buf) * 2);
=
             ASSERT(buf_copy(&buf2, &buf));
             buf_clear(&buf);
 =
            free_buf(&buf);
@@ -303,10 +299,6 @@
     return ret;
 }
 
-#if=
 defined(__GNUC__) || defined(__clang__)
-#pragma GCC diagnostic pop
-#endi=
f
-
 static int
 check_inline_file(const struct in_src *is, char *p[], stru=
ct gc_arena *gc)
 {
diff --git a/src/openvpn/pool=2Ec b/src/openvpn/pool=2E=
c
index eafd553=2E=2E9ee7601 100644
--- a/src/openvpn/pool=2Ec
+++ b/src/op=
envpn/pool=2Ec
@@ -589,7 +589,7 @@
 void
 ifconfig_pool_read(struct ifconfi=
g_pool_persist *persist, struct ifconfig_pool *pool)
 {
-    const int buf_=
size =3D 128;
+    const size_t buf_size =3D 128;
 
     update_time();
 

=
-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2421?usp=3Dem=
ail
To unsubscribe, or for help writing mail filters, visit https://gerrit=
=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: newchange
Gerrit=
-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I4f8dda31e3e4cfd7=
ca8895e0771e6c3d0af4e7fe
Gerrit-Change-Number: 2421
Gerrit-PatchSet: 1
Gerr=
it-Owner: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: Arne=
 Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-dev=
el@lists=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@=
rfc2549=2Eorg>

--piSHHxJ9kJE=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Frank Lichtenheld would like =
Arne Schwabe to <strong>review</strong> this change=2E
</p><p><a href=3D"ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2421?usp=3Demail">View Change</a><=
/p><pre class=3D"blocks" style=3D"font-family: monospace,monospace; white-s=
pace: pre-wrap;">buffer: Switch buf_parse param size to size_t<br><br>Most =
callers already used it that way, switch the<br>few remaining ones over=2E<=
br><br>Change-Id: I4f8dda31e3e4cfd7ca8895e0771e6c3d0af4e7fe<br>Signed-off-b=
y: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt;<br>---<br>M src/openvp=
n/buffer=2Ec<br>M src/openvpn/buffer=2Eh<br>M src/openvpn/misc=2Ec<br>M src=
/openvpn/options_parse=2Ec<br>M src/openvpn/pool=2Ec<br>5 files changed, 9 =
insertions(+), 17 deletions(-)<br><br></pre><pre class=3D"blocks" style=3D"=
font-family: monospace,monospace; white-space: pre-wrap;">git pull ssh://ge=
rrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/21/2421/1</pre><pre style=
=3D"font-family: monospace,monospace; white-space: pre-wrap;"><span>diff --=
git a/src/openvpn/buffer=2Ec b/src/openvpn/buffer=2Ec</span><br><span>index=
 c33a987=2E=2E126de0c 100644</span><br><span>--- a/src/openvpn/buffer=2Ec</=
span><br><span>+++ b/src/openvpn/buffer=2Ec</span><br><span>@@ -780,10 +780=
,10 @@</span><br><span>  */</span><br><span> </span><br><span> bool</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-buf_parse(struct buffer *buf,=
 const int delim, char *line, const int size)</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+buf_parse(struct buffer *buf, const int delim, ch=
ar *line, const size_t size)</span><br><span> {</span><br><span>     bool e=
ol =3D false;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    int =
n =3D 0;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    size_t =
n =3D 0;</span><br><span>     int c;</span><br><span> </span><br><span>    =
 ASSERT(size &gt; 0);</span><br><span>diff --git a/src/openvpn/buffer=2Eh b=
/src/openvpn/buffer=2Eh</span><br><span>index 32b49d3=2E=2E09ef677 100644</=
span><br><span>--- a/src/openvpn/buffer=2Eh</span><br><span>+++ b/src/openv=
pn/buffer=2Eh</span><br><span>@@ -913,7 +913,7 @@</span><br><span>  *      =
   extracted; true otherwise (including when a delimiter was found</span><b=
r><span>  *         or \c line was truncated)=2E</span><br><span>  */</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-bool buf_parse(struct buffe=
r *buf, const int delim, char *line, const int size);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+bool buf_parse(struct buffer *buf, const =
int delim, char *line, const size_t size);</span><br><span> </span><br><spa=
n> /** @name Hex Dump</span><br><span>  *  @brief Output a binary buffer to=
 a hex string and return it=2E</span><br><span>diff --git a/src/openvpn/mis=
c=2Ec b/src/openvpn/misc=2Ec</span><br><span>index 9a307a2=2E=2E3986a31 100=
644</span><br><span>--- a/src/openvpn/misc=2Ec</span><br><span>+++ b/src/op=
envpn/misc=2Ec</span><br><span>@@ -133,7 +133,7 @@</span><br><span>        =
 return NULL;</span><br><span>     }</span><br><span> </span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-    const int work_len =3D (int)len + 1;</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    const size_t work=
_len =3D len + 1;</span><br><span>     char *work =3D (char *)gc_malloc(wor=
k_len, false, gc);</span><br><span> </span><br><span>     struct buffer b;<=
/span><br><span>diff --git a/src/openvpn/options_parse=2Ec b/src/openvpn/op=
tions_parse=2Ec</span><br><span>index 0a5eae5=2E=2E482d86a 100644</span><br=
><span>--- a/src/openvpn/options_parse=2Ec</span><br><span>+++ b/src/openvp=
n/options_parse=2Ec</span><br><span>@@ -234,17 +234,13 @@</span><br><span> =
    } u;</span><br><span> };</span><br><span> </span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-#if defined(__GNUC__) || defined(__clang__)</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-#pragma GCC diagnostic push<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-#pragma GCC diagnostic=
 ignored &quot;-Wsign-conversion&quot;</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-#endif</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-</span><br><span> static bool</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-in_src_get(const struct in_src *is, char *line, const int size)</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+in_src_get(const stru=
ct in_src *is, char *line, const size_t size)</span><br><span> {</span><br>=
<span>     if (is-&gt;type =3D=3D IS_TYPE_FP)</span><br><span>     {</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-        return BOOL_CAST(fge=
ts(line, size, is-&gt;u=2Efp));</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+        ASSERT(size &lt;=3D INT_MAX);</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+        return BOOL_CAST(fgets(line, (int)siz=
e, is-&gt;u=2Efp));</span><br><span>     }</span><br><span>     else if (is=
-&gt;type =3D=3D IS_TYPE_BUF)</span><br><span>     {</span><br><span>@@ -28=
4,7 +280,7 @@</span><br><span>         if (!buf_safe(&amp;buf, strlen(line)=
 + 1))</span><br><span>         {</span><br><span>             /* Increase =
buffer size */</span><br><span style=3D"color: hsl(0, 100%, 40%);">-       =
     struct buffer buf2 =3D alloc_buf(buf=2Ecapacity * 2);</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+            struct buffer buf2 =3D a=
lloc_buf(BCAP(&amp;buf) * 2);</span><br><span>             ASSERT(buf_copy(=
&amp;buf2, &amp;buf));</span><br><span>             buf_clear(&amp;buf);</s=
pan><br><span>             free_buf(&amp;buf);</span><br><span>@@ -303,10 +=
299,6 @@</span><br><span>     return ret;</span><br><span> }</span><br><spa=
n> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-#if defined(__GNUC=
__) || defined(__clang__)</span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-#pragma GCC diagnostic pop</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-#endif</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span=
><br><span> static int</span><br><span> check_inline_file(const struct in_s=
rc *is, char *p[], struct gc_arena *gc)</span><br><span> {</span><br><span>=
diff --git a/src/openvpn/pool=2Ec b/src/openvpn/pool=2Ec</span><br><span>in=
dex eafd553=2E=2E9ee7601 100644</span><br><span>--- a/src/openvpn/pool=2Ec<=
/span><br><span>+++ b/src/openvpn/pool=2Ec</span><br><span>@@ -589,7 +589,7=
 @@</span><br><span> void</span><br><span> ifconfig_pool_read(struct ifconf=
ig_pool_persist *persist, struct ifconfig_pool *pool)</span><br><span> {</s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">-    const int buf_size =
=3D 128;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    const s=
ize_t buf_size =3D 128;</span><br><span> </span><br><span>     update_time(=
);</span><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2E=
net/c/openvpn/+/2421?usp=3Demail">change 2421</a>=2E To unsubscribe, or for=
 help writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet=
/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http:/=
/schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"=
http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerr=
it=2Eopenvpn=2Enet/c/openvpn/+/2421?usp=3Demail"/><meta itemprop=3D"name" c=
ontent=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-M=
essageType: newchange </div>
<div style=3D"display:none"> Gerrit-Project: o=
penvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<di=
v style=3D"display:none"> Gerrit-Change-Id: I4f8dda31e3e4cfd7ca8895e0771e6c=
3d0af4e7fe </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2421 <=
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
--piSHHxJ9kJE=--


--===============4237371772841680211==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============4237371772841680211==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============4237371772841680211==--

