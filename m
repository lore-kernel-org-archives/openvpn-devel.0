Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F90F606A31D
	for <openvpn-devel@archiver.kernel.org>; Fri, 11 Dec 2026 15:53:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=G0TampBZ;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=M77aLtTp;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Z9OCEUt0;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=TzuEV/DG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=WPs5AXfqP+j49hcKtIE5762qZbQOcgvbi/XAqsnOPfM=; b=G0TampBZNorHguXYqqClp6aF12
	RSPALyxRUMWUu4Vb8dUalsjC9v2QxYT7yUdxRkeKfkcu1GKZP28iq08KE9ivg9XDNsp0JWVtBJ1qE
	CY6sI0LqWUL6ZDlvp/8BjErNG0zfCHXdq0hOCZga96dF92D+/HN+NgXhmhmudSZprR20=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xc2vf-000000007mQ-39bs;
	Fri, 11 Dec 2026 15:53:03 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xc2va-000000007lz-3Shs
 for openvpn-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 15:52:58 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=ugy6gvTwDw5R7DAOOQQI+gAI0/m9Poaj0/Ac3+dsuVE=; b=M77aLtTpEqCxXB6OWAgdku0xgH
 QhcD70ECqOzi1jEV7lckqS+W46iiRXZNDX6gKAA0MLFveuSHAgRKGVCTxmvnd6BN2CZf9lQax73Eq
 58EiwPGw91NVbNq9Z3QSrthNGtFW5Dgaa51QJAAebkdWxNnhQOqxjzzkfQ15w7NXcWv8=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=ugy6gvTwDw5R7DAOOQQI+gAI0/m9Poaj0/Ac3+dsuVE=; b=Z9OCEUt0tC6YGQPgEpueiSpUH0
 D1jct7As0pQclD52D9C3gfM9x/oRoJZ5N+dK44HwYFBojyHOZK3eyM6PP9apZb4vwW+orIC38xisw
 kXFhFn33PK074a+DvpCiQHN51camTx8I45ex27a5LhQajrwUgCFn1MurWdlNFbJ682PQ=;
Received: from mail-wm1-f53.google.com ([209.85.128.53])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xc2vZ-000000005W0-2yS8 for openvpn-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 15:52:58 +0000
Received: by mail-wm1-f53.google.com with SMTP id
 5b1f17b1804b1-4bb72b44a97so6335645e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 11 Dec 2026 07:52:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797004371; x=1797609171; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=ugy6gvTwDw5R7DAOOQQI+gAI0/m9Poaj0/Ac3+dsuVE=;
 b=TzuEV/DGPWe9QVvWikThFPUETcu2W6v0qbbPSdC9JbGBQ27PCwKcRvii4oVt+oaVur
 TN4KGKszeXi14I5U43UMToMAHWKKayw0Z/0WnlR7OJWudmwfBBxgGULhKCmGC50PcCVN
 NavTFQSv4Ncrd/VBeRjBrgwe9JgbpiV+RwsEP6OlOrTNIr4TIfVwnmDFtYCWmQsXfG2v
 /yitebdlxfBPJpdCQ7pgPCcxg09edbVViNW7qUxP16u7fk27t/R5ohPrQc51Hioci9W8
 WSj+N3+5RZcJ8S3gqjubfiNw8L9MsFDKbAafRhFpPKL7/o935IfVHnqlZT0fcFP+1sKg
 Y53g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797004371; x=1797609171;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ugy6gvTwDw5R7DAOOQQI+gAI0/m9Poaj0/Ac3+dsuVE=;
 b=SckZaEEM3V3jIUC1p8jJBXtl8CL2ASdfwAyur2cotL3VgfjLm3TbZtMGjMItiWoKEr
 u2VvTGoDirpByaDtBqlC6pIYIWi3ioI7tvm6tRukPdWIEG47i4kARfOJOY8aKPDiN/np
 RV+HpQ4u1tKYzSaCK0CU7jBS1BOSCNjGCI8LeB8B9WTQAQJ8MsDiHNVbNRPmbUzvYFL2
 REJAr9ucb5H7XShe7tNO9OqPCNeJgueMwB1WmqLge0BTunG2DZ5xuHDd2xExR7vdQ2ct
 XCgg+6eq+BKxgjm/U0kvGxTAzJvp3yiFu/MQubKF5Ab0jUAcMWGae9nics+BsW2TDesi
 mlCQ==
X-Gm-Message-State: APuU4Z+DZXbV3Wpyx+43QS6m4o0RTbX4IO+0Ujtwq5HpyiupNUTXvPpD
 DY5UHQWdu4Y0CLTPHD12WhrJYQfMHgrl/VJsC0okJmMdOL4Oco6/AvQbPtIMSG6e45z4oPGHCjh
 hNC4Dvr6oEG9ngQ89+Mi/t0TztHUdxfi3bRGEj1X/xlTLtwP5ulp3d49B74xB9eEvSTGIJPvciK
 krp8Yp+A==
X-Gm-Gg: AZFdTZfgzbfyvEnxrjNr5hm0uKLHgCD6y89Ilc7VeO9s8e7jOtnZz3P/ZUrn3CK3fVo
 LmMcc4TYpLC4K/F7clhGPtPWmzv5ddp8P2r7fvS79H2Ar3De0F+mneFJcQx8LmOWmoHLk99MCWp
 KBsvGZDEiHffFPfNLYuLMl0cro7HvmKt6H5quvPpcUMhyYFrmfQC8kQI0r0bfK/so4iq5fDiEzE
 RLXYDGZECZVSnrf37d5tUb2ehJUYT9jjNetjnMcLEf05FYC/wdOEbxlr+J5IoL/E39dRoyXUJZ5
 D1MWldaguZpvavtCtG8VlSbf9wxgsMCD07DqfQZLPqONixdfLwpJpvviheR4YlL2GhCVW8WXd5K
 FhOpQJYhbKf+3wjoiBeaEM49R9PvRtwlpfYS7BCazgDpIewkhHJQRWA+qiTw9Wsar1m3Sr83mGh
 t95UVPthoFS0RyIKOn7he929EhoyjJOUMgUFBWVHWLxCIBth88UVp9zwuviqCUnRO/WoklmpcMI
 Zqd7VvtO7z54I5ENdp7Q6aS5xzc52Bva7ZzE5uHcVOHGXlvPhZZi5KVymYj36ur6I5TrkWVfKxY
 rApRxUFY2J2tZ0rzVZ/uCwC6HWvtQftDgNABWDzYi8BqfiRakp/2HQQYfmPb+s0Xj3Wt/51OCsS
 MlqHbtXXuhKON2F/cTGOcTj3eDEOXJ3rUdiLivXqogbp9PrYFIGhrzRZFYrn5seukPZ5pEJj+bF
 jBruNRTrFu2X5Dol7EIBNZ+AcnT3uFSHuJKwHO
X-Received: by 2002:a05:600c:1da2:b0:4bc:19d3:778a with SMTP id
 5b1f17b1804b1-4bc277f0498mr66833915e9.0.1797004370835; 
 Fri, 11 Dec 2026 07:52:50 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc2a4960absm85002835e9.8.2026.12.11.07.52.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 07:52:50 -0800 (PST)
X-Google-Original-From: "Frank Lichtenheld (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 11 Dec 2026 15:52:49 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: Ief49103daf279f81812be7cbb9ef1f88db8457d2
X-Gerrit-Change-Number: 2423
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2423?usp=email>
X-Gerrit-Commit: 18b97c785cf1b1644421b19173ff848cfb971fe9
References: <gerrit.1797004363000.Ief49103daf279f81812be7cbb9ef1f88db8457d2@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3MDA0MzYzMDAwLkllZjQ5MTAzZGFmMjc5ZjgxODEyYmU3Y2JiOWVmMWY4OGRiODQ1N2QyQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <97a73912e1f693bf59829dbcb72d6585f8259262-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xc2vZ-000000005W0-2yS8
Subject: [Openvpn-devel] [M] Change in openvpn[master]: misc: Remove
 make_extended_arg_array and clean make_arg_array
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
Content-Type: multipart/mixed; boundary="===============7037463319761785594=="
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7037463319761785594==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="Ibcc49bO1Kc="; charset=UTF-8

--Ibcc49bO1Kc=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2423?usp=3Demail

to review the following change=2E
=


Change subject: misc: Remove make_extended_arg_array and clean make_arg_a=
rray
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

misc: R=
emove make_extended_arg_array and clean make_arg_array

Most of this code w=
as completely unused=2E Expecially
after I removed the caller in push=2Ec a=
nd there was
only one caller left for make_extended_arg_array()
in plugin=
=2Ec=2E

While cleaning up also clean sign conversion
warnings=2E

Change-I=
d: Ief49103daf279f81812be7cbb9ef1f88db8457d2
Signed-off-by: Frank Lichtenhe=
ld <frank@lichtenheld=2Ecom>
---
M src/openvpn/misc=2Ec
M src/openvpn/misc=
=2Eh
M src/openvpn/plugin=2Ec
3 files changed, 17 insertions(+), 95 deletio=
ns(-)



  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes=
/23/2423/1

diff --git a/src/openvpn/misc=2Ec b/src/openvpn/misc=2Ec
index =
3986a31=2E=2Ed7726c3 100644
--- a/src/openvpn/misc=2Ec
+++ b/src/openvpn/mi=
sc=2Ec
@@ -72,11 +72,6 @@
 #endif
 }
 
-#if defined(__GNUC__) || defined(__=
clang__)
-#pragma GCC diagnostic push
-#pragma GCC diagnostic ignored "-Wsi=
gn-conversion"
-#endif
-
 #ifdef ENABLE_MANAGEMENT
 /* Get username/passwor=
d from the management interface */
 static bool
@@ -566,105 +561,31 @@
 mak=
e_arg_array(const char *first, const char *parms, struct gc_arena *gc)
 {
 =
    char **ret =3D NULL;
+    const size_t array_size =3D MAX_PARMS + 2; /*=
 first plus 0 termination */
+    int max_parms =3D MAX_PARMS + 1;
     int=
 base =3D 0;
-    const int max_parms =3D MAX_PARMS + 2;
     int n =3D 0;
=
 
     /* alloc return array */
-    ALLOC_ARRAY_CLEAR_GC(ret, char *, max_=
parms, gc);
+    ALLOC_ARRAY_CLEAR_GC(ret, char *, array_size, gc);
 
     =
/* process first parameter, if provided */
     if (first)
     {
         =
ret[base++] =3D string_alloc(first, gc);
+        max_parms--;
     }
 
   =
  if (parms)
     {
-        n =3D parse_line(parms, &ret[base], max_parms =
- base - 1, "make_arg_array", 0, M_WARN, gc);
-        ASSERT(n >=3D 0 && n=
 + base + 1 <=3D max_parms);
+        n =3D parse_line(parms, &ret[base], m=
ax_parms, "make_arg_array", 0, M_WARN, gc);
+        ASSERT(n >=3D 0 && n <=
=3D max_parms);
     }
     ret[base + n] =3D NULL;
 
     return (const ch=
ar **)ret;
 }
 
-static const char **
-make_inline_array(const char *str, s=
truct gc_arena *gc)
-{
-    char line[OPTION_LINE_SIZE];
-    struct buffer=
 buf;
-    int len =3D 0;
-    char **ret =3D NULL;
-    int i =3D 0;
-
-  =
  buf_set_read(&buf, (const uint8_t *)str, strlen(str));
-    while (buf_pa=
rse(&buf, '\n', line, sizeof(line)))
-    {
-        ++len;
-    }
-
-    /=
* alloc return array */
-    ALLOC_ARRAY_CLEAR_GC(ret, char *, len + 1, gc)=
;
-
-    buf_set_read(&buf, (const uint8_t *)str, strlen(str));
-    while =
(buf_parse(&buf, '\n', line, sizeof(line)))
-    {
-        chomp(line);
- =
       ASSERT(i < len);
-        ret[i] =3D string_alloc(skip_leading_white=
space(line), gc);
-        ++i;
-    }
-    ASSERT(i <=3D len);
-    ret[i]=
 =3D NULL;
-    return (const char **)ret;
-}
-
-static const char **
-make=
_arg_copy(char **p, struct gc_arena *gc)
-{
-    char **ret =3D NULL;
-    =
const int len =3D string_array_len((const char **)p);
-    const int max_pa=
rms =3D len + 1;
-    int i;
-
-    /* alloc return array */
-    ALLOC_ARR=
AY_CLEAR_GC(ret, char *, max_parms, gc);
-
-    for (i =3D 0; i < len; ++i)=

-    {
-        ret[i] =3D p[i];
-    }
-
-    return (const char **)ret;
=
-}
-
-const char **
-make_extended_arg_array(char **p, bool is_inline, stru=
ct gc_arena *gc)
-{
-    const int argc =3D string_array_len((const char **=
)p);
-    if (is_inline)
-    {
-        return make_inline_array(p[0], gc)=
;
-    }
-    else if (argc =3D=3D 0)
-    {
-        return make_arg_array=
(NULL, NULL, gc);
-    }
-    else if (argc =3D=3D 1)
-    {
-        retur=
n make_arg_array(p[0], NULL, gc);
-    }
-    else if (argc =3D=3D 2)
-    =
{
-        return make_arg_array(p[0], p[1], gc);
-    }
-    else
-    {
-=
        return make_arg_copy(p, gc);
-    }
-}
-
 /*
  * Remove security-se=
nsitive strings from control message
  * so that they will not be output to=
 log file=2E
@@ -737,7 +658,7 @@
     int state =3D 0;
     while (*line)
 =
    {
-        const uint8_t c =3D *line;
+        const int c =3D *line;
 =
        switch (state)
         {
             case 0:
@@ -767,10 +688,6 @@=

     return (state =3D=3D 2);
 }
 
-#if defined(__GNUC__) || defined(__cla=
ng__)
-#pragma GCC diagnostic pop
-#endif
-
 void
 output_peer_info_env(str=
uct env_set *es, const char *peer_info)
 {
diff --git a/src/openvpn/misc=2E=
h b/src/openvpn/misc=2Eh
index 76bcac3=2E=2E18c5aff 100644
--- a/src/openvp=
n/misc=2Eh
+++ b/src/openvpn/misc=2Eh
@@ -38,12 +38,15 @@
 /* Set standard =
file descriptors to /dev/null */
 void set_std_files_to_null(bool stdin_onl=
y);
 
-/* Make arrays of strings */
-
+/** Convert
+    "first" and "some o=
ptions for first"
+    into
+    <tt>[ "first", "some", "options", "for", "=
first" ]</tt>
+    by parsing the options with parse_line()=2E
+    @return=
 array allocated in @p gc
+*/
 const char **make_arg_array(const char *firs=
t, const char *parms, struct gc_arena *gc);
 
-const char **make_extended_a=
rg_array(char **p, bool is_inline, struct gc_arena *gc);
-
 /*
  * Get and =
store a username/password
  */
diff --git a/src/openvpn/plugin=2Ec b/src/op=
envpn/plugin=2Ec
index 2872265=2E=2Efbbb818 100644
--- a/src/openvpn/plugin=
=2Ec
+++ b/src/openvpn/plugin=2Ec
@@ -169,7 +169,9 @@
     if (list->n < MA=
X_PLUGINS)
     {
         struct plugin_option *o =3D &list->plugins[list-=
>n++];
-        o->argv =3D make_extended_arg_array(p, false, gc);
+       =
 const char *plugin_name =3D p[0];
+        const char *plugin_args =3D p[1=
];
+        o->argv =3D make_arg_array(plugin_name, plugin_args, gc);
     =
    if (o->argv[0])
         {
             o->so_pathname =3D o->argv[0];
=

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2423?usp=3De=
mail
To unsubscribe, or for help writing mail filters, visit https://gerrit=
=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: newchange
Gerrit=
-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Ief49103daf279f81=
812be7cbb9ef1f88db8457d2
Gerrit-Change-Number: 2423
Gerrit-PatchSet: 1
Gerr=
it-Owner: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: Arne=
 Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-dev=
el@lists=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@=
rfc2549=2Eorg>

--Ibcc49bO1Kc=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Frank Lichtenheld would like =
Arne Schwabe to <strong>review</strong> this change=2E
</p><p><a href=3D"ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2423?usp=3Demail">View Change</a><=
/p><pre class=3D"blocks" style=3D"font-family: monospace,monospace; white-s=
pace: pre-wrap;">misc: Remove make_extended_arg_array and clean make_arg_ar=
ray<br><br>Most of this code was completely unused=2E Expecially<br>after I=
 removed the caller in push=2Ec and there was<br>only one caller left for m=
ake_extended_arg_array()<br>in plugin=2Ec=2E<br><br>While cleaning up also =
clean sign conversion<br>warnings=2E<br><br>Change-Id: Ief49103daf279f81812=
be7cbb9ef1f88db8457d2<br>Signed-off-by: Frank Lichtenheld &lt;frank@lichten=
held=2Ecom&gt;<br>---<br>M src/openvpn/misc=2Ec<br>M src/openvpn/misc=2Eh<b=
r>M src/openvpn/plugin=2Ec<br>3 files changed, 17 insertions(+), 95 deletio=
ns(-)<br><br></pre><pre class=3D"blocks" style=3D"font-family: monospace,mo=
nospace; white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:2941=
8/openvpn refs/changes/23/2423/1</pre><pre style=3D"font-family: monospace,=
monospace; white-space: pre-wrap;"><span>diff --git a/src/openvpn/misc=2Ec =
b/src/openvpn/misc=2Ec</span><br><span>index 3986a31=2E=2Ed7726c3 100644</s=
pan><br><span>--- a/src/openvpn/misc=2Ec</span><br><span>+++ b/src/openvpn/=
misc=2Ec</span><br><span>@@ -72,11 +72,6 @@</span><br><span> #endif</span><=
br><span> }</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, =
40%);">-#if defined(__GNUC__) || defined(__clang__)</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-#pragma GCC diagnostic push</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-#pragma GCC diagnostic ignored &quot;=
-Wsign-conversion&quot;</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-#endif</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><s=
pan> #ifdef ENABLE_MANAGEMENT</span><br><span> /* Get username/password fro=
m the management interface */</span><br><span> static bool</span><br><span>=
@@ -566,105 +561,31 @@</span><br><span> make_arg_array(const char *first, c=
onst char *parms, struct gc_arena *gc)</span><br><span> {</span><br><span> =
    char **ret =3D NULL;</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    const size_t array_size =3D MAX_PARMS + 2; /* first plus 0 termina=
tion */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    int max_=
parms =3D MAX_PARMS + 1;</span><br><span>     int base =3D 0;</span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-    const int max_parms =3D MAX_PAR=
MS + 2;</span><br><span>     int n =3D 0;</span><br><span> </span><br><span=
>     /* alloc return array */</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-    ALLOC_ARRAY_CLEAR_GC(ret, char *, max_parms, gc);</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    ALLOC_ARRAY_CLEAR_GC(ret, ch=
ar *, array_size, gc);</span><br><span> </span><br><span>     /* process fi=
rst parameter, if provided */</span><br><span>     if (first)</span><br><sp=
an>     {</span><br><span>         ret[base++] =3D string_alloc(first, gc);=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        max_parms--=
;</span><br><span>     }</span><br><span> </span><br><span>     if (parms)<=
/span><br><span>     {</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-        n =3D parse_line(parms, &amp;ret[base], max_parms - base - 1, &quo=
t;make_arg_array&quot;, 0, M_WARN, gc);</span><br><span style=3D"color: hsl=
(0, 100%, 40%);">-        ASSERT(n &gt;=3D 0 &amp;&amp; n + base + 1 &lt;=
=3D max_parms);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
    n =3D parse_line(parms, &amp;ret[base], max_parms, &quot;make_arg_array=
&quot;, 0, M_WARN, gc);</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+        ASSERT(n &gt;=3D 0 &amp;&amp; n &lt;=3D max_parms);</span><br><=
span>     }</span><br><span>     ret[base + n] =3D NULL;</span><br><span> <=
/span><br><span>     return (const char **)ret;</span><br><span> }</span><b=
r><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-static const=
 char **</span><br><span style=3D"color: hsl(0, 100%, 40%);">-make_inline_a=
rray(const char *str, struct gc_arena *gc)</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-{</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-    char line[OPTION_LINE_SIZE];</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-    struct buffer buf;</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-    int len =3D 0;</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-    char **ret =3D NULL;</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-    int i =3D 0;</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    buf_set_r=
ead(&amp;buf, (const uint8_t *)str, strlen(str));</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-    while (buf_parse(&amp;buf, &#39;\n&#39;, li=
ne, sizeof(line)))</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   =
 {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        ++len;</spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">-    }</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-    /* alloc return array */</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-    ALLOC_ARRAY_CLEAR_GC(ret, char *, len + 1, gc);</spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-    buf_set_read(&amp;buf, (const uint8_t *)str=
, strlen(str));</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    wh=
ile (buf_parse(&amp;buf, &#39;\n&#39;, line, sizeof(line)))</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-    {</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-        chomp(line);</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-        ASSERT(i &lt; len);</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-        ret[i] =3D string_alloc(skip_leading_whi=
tespace(line), gc);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-  =
      ++i;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    }</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-    ASSERT(i &lt;=3D len);<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-    ret[i] =3D NULL;</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-    return (const char =
**)ret;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-}</span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-static const char **</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-make_arg_copy(char **p, struct gc_arena *gc)</span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-{</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-    char **ret =3D NULL;</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-    const int len =3D string_array_len((const char=
 **)p);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    const int =
max_parms =3D len + 1;</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-    int i;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-    /* alloc return array */</s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">-    ALLOC_ARRAY_CLEAR_GC=
(ret, char *, max_parms, gc);</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    for (i =
=3D 0; i &lt; len; ++i)</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-    {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        ret[i]=
 =3D p[i];</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    }</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-    return (const char **)ret;</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-}</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%);">-const=
 char **</span><br><span style=3D"color: hsl(0, 100%, 40%);">-make_extended=
_arg_array(char **p, bool is_inline, struct gc_arena *gc)</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-{</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-    const int argc =3D string_array_len((const char **)p);<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-    if (is_inline)</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-    {</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-        return make_inline_array(p[0], gc=
);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    }</span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-    else if (argc =3D=3D 0)</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-    {</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-        return make_arg_array(NULL, NULL, g=
c);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    }</span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">-    else if (argc =3D=3D 1)</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-    {</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-        return make_arg_array(p[0], NULL, g=
c);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    }</span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">-    else if (argc =3D=3D 2)</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-    {</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-        return make_arg_array(p[0], p[1], g=
c);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    }</span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">-    else</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-    {</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-        return make_arg_copy(p, gc);</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-    }</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-}</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><b=
r><span> /*</span><br><span>  * Remove security-sensitive strings from cont=
rol message</span><br><span>  * so that they will not be output to log file=
=2E</span><br><span>@@ -737,7 +658,7 @@</span><br><span>     int state =3D =
0;</span><br><span>     while (*line)</span><br><span>     {</span><br><spa=
n style=3D"color: hsl(0, 100%, 40%);">-        const uint8_t c =3D *line;</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+        const int c =
=3D *line;</span><br><span>         switch (state)</span><br><span>        =
 {</span><br><span>             case 0:</span><br><span>@@ -767,10 +688,6 @=
@</span><br><span>     return (state =3D=3D 2);</span><br><span> }</span><b=
r><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-#if defined(=
__GNUC__) || defined(__clang__)</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-#pragma GCC diagnostic pop</span><br><span style=3D"color: hsl(0,=
 100%, 40%);">-#endif</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
</span><br><span> void</span><br><span> output_peer_info_env(struct env_set=
 *es, const char *peer_info)</span><br><span> {</span><br><span>diff --git =
a/src/openvpn/misc=2Eh b/src/openvpn/misc=2Eh</span><br><span>index 76bcac3=
=2E=2E18c5aff 100644</span><br><span>--- a/src/openvpn/misc=2Eh</span><br><=
span>+++ b/src/openvpn/misc=2Eh</span><br><span>@@ -38,12 +38,15 @@</span><=
br><span> /* Set standard file descriptors to /dev/null */</span><br><span>=
 void set_std_files_to_null(bool stdin_only);</span><br><span> </span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-/* Make arrays of strings */</spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+/** Convert</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    &quot;first&quot; and &quot;some options for firs=
t&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    into</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    &lt;tt&gt;[ &quot;f=
irst&quot;, &quot;some&quot;, &quot;options&quot;, &quot;for&quot;, &quot;f=
irst&quot; ]&lt;/tt&gt;</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    by parsing the options with parse_line()=2E</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    @return array allocated in @p gc</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+*/</span><br><span> cons=
t char **make_arg_array(const char *first, const char *parms, struct gc_are=
na *gc);</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-const char **make_extended_arg_array(char **p, bool is_inline, struct =
gc_arena *gc);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span>=
<br><span> /*</span><br><span>  * Get and store a username/password</span><=
br><span>  */</span><br><span>diff --git a/src/openvpn/plugin=2Ec b/src/ope=
nvpn/plugin=2Ec</span><br><span>index 2872265=2E=2Efbbb818 100644</span><br=
><span>--- a/src/openvpn/plugin=2Ec</span><br><span>+++ b/src/openvpn/plugi=
n=2Ec</span><br><span>@@ -169,7 +169,9 @@</span><br><span>     if (list-&gt=
;n &lt; MAX_PLUGINS)</span><br><span>     {</span><br><span>         struct=
 plugin_option *o =3D &amp;list-&gt;plugins[list-&gt;n++];</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-        o-&gt;argv =3D make_extended_a=
rg_array(p, false, gc);</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+        const char *plugin_name =3D p[0];</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+        const char *plugin_args =3D p[1];</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+        o-&gt;argv =3D make=
_arg_array(plugin_name, plugin_args, gc);</span><br><span>         if (o-&g=
t;argv[0])</span><br><span>         {</span><br><span>             o-&gt;so=
_pathname =3D o-&gt;argv[0];</span><br></pre><p>To view, visit <a href=3D"h=
ttps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2423?usp=3Demail">change 2423</a>=
=2E To unsubscribe, or for help writing mail filters, visit <a href=3D"http=
s://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div it=
emscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itempr=
op=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D=
"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2423?usp=3Demail"/=
><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<div style=
=3D"display:none"> Gerrit-MessageType: newchange </div>
<div style=3D"displ=
ay:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Gerri=
t-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: Ief4=
9103daf279f81812be7cbb9ef1f88db8457d2 </div>
<div style=3D"display:none"> G=
errit-Change-Number: 2423 </div>
<div style=3D"display:none"> Gerrit-PatchS=
et: 1 </div>
<div style=3D"display:none"> Gerrit-Owner: Frank Lichtenheld &=
lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-R=
eviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=
=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourc=
eforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne=
 Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>

</body></html>
--Ibcc49bO1Kc=--


--===============7037463319761785594==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============7037463319761785594==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============7037463319761785594==--

