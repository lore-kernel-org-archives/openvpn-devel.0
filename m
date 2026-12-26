Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 656E8606A31A
	for <openvpn-devel@archiver.kernel.org>; Sat, 26 Dec 2026 12:28:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=LyeluAU9;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=ax6c1xvj;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Bj/vijCM;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=FV+nphEB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=0c+iokcx4XpHDLeg/liK+RYYZEq46WzT2KSQjVccFDI=; b=LyeluAU9r1bQIbiRwR4tJXtFF0
	Z1kWauuZ4wiuX8nPaGIHVJul20Ubt2LoPWC4bXhidHuISJ7hGuNQhRD/Cptbs1WiOuq/1f3/Hgi7s
	o6IcTkseHVgkfmf/MuBNfGUNcooPXRyKwz1V8Q0IC8JZH+zBkXac1Ezn9XK0xZM6E4kw=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xhQtM-000000006ic-0RRR;
	Sat, 26 Dec 2026 12:28:56 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xhQtJ-000000006iP-3NoY
 for openvpn-devel@lists.sourceforge.net;
 Sat, 26 Dec 2026 12:28:53 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=IyzCbvw8+AFhP2W5HELgkk2GdzM5o+cYaCZ74k+to2I=; b=ax6c1xvjSU+azTUNQwjmkB0DDQ
 uLuF+BugBz2w+X6ilVxbHS9/RNktv+S39cl1M/fztDAL2GbinHW2Yx05P5jdY3a8bpRRVO8npFPXy
 WfWPB/eCVlOfsQ0pCSxXJ2tpRHSy4y3m1zMLbHpNOmTyL6yj7bHcaNm1eLPze1YMJXMM=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=IyzCbvw8+AFhP2W5HELgkk2GdzM5o+cYaCZ74k+to2I=; b=Bj/vijCMK4PhC5edhVjaZq3yH7
 eHHA7YH554oMDO+O8IBlpLIJ45cGD4Fq9CA5AAe/kZ/kVew2tfemAgi3TYNFWW1BYd+Sqz3Imvujr
 rabExE8ugr4jblhGH10pVoz72hBBlL4NHzJpQdpyLMQUOqPCqWD2VCT11hVZdDWgi4uM=;
Received: from mail-wr1-f43.google.com ([209.85.221.43])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xhQtI-000000006c9-0I53 for openvpn-devel@lists.sourceforge.net;
 Sat, 26 Dec 2026 12:28:53 +0000
Received: by mail-wr1-f43.google.com with SMTP id
 ffacd0b85a97d-4f13ac1b76bso1736956f8f.1
 for <openvpn-devel@lists.sourceforge.net>;
 Sat, 26 Dec 2026 04:28:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798288125; x=1798892925; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=IyzCbvw8+AFhP2W5HELgkk2GdzM5o+cYaCZ74k+to2I=;
 b=FV+nphEBzoi7s5WT/A3SCbD6m9vi5wzq3rPymfsOUzJmsWcEqxKnWlyoMirwUrrj2p
 l8zaFmabxa0L9uEVSIIAaFzFH/5uZCF3AZ8NiISrGfzIpU/qaYKK7NIDk1oZAcVVlCIP
 cKx+hmEwIADkODFZIAEoO32cNqvjviRamQ9iYDpBNPeDUqU7GT/0Eiao+OMWSoBJ9CUo
 anreDkRjYpUhOp6FPHvVzB2roQO2qQ9Q+2D0Qs9hrJQGqodgxewDUxiRiLPlrjlWGepw
 TKqjSuw0BWZwzDU7xOre6ZWFc5s/9v1fbUljxkRcjAOP5xqKvGh0Emy29aojGuyFCAJk
 lhUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798288125; x=1798892925;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=IyzCbvw8+AFhP2W5HELgkk2GdzM5o+cYaCZ74k+to2I=;
 b=CauXj7QPBUpqSIK7l7t8AHUMFBvTABlGTmWMKQeFDYkGBm9ZcClbmet35Q+pdOx99T
 U2TmBM39CtkTqsGO6b6ei2mXn4lFrji4vvBsd3joG8I6Bh9cAZxlFxN6Rg8NBO6Q0JDg
 FwLYyKS32rOYWoTQQpkFHtA7IXbqE5M2Nd5JFvQhZzVVaFJHfM83eAXiN5XOEtlcCWon
 UQT3EOxP1b8yY4eGJbS8UZZRcV5TDM0eNMex7cggZn4W++M+WevGwdolpiYkKSgknVJk
 Gur2AN/sF8fdOMYWkqzP2WQP4n2Wx6h8Nfyg1prs1cN8fNPyDlQjm46jsGK5p76M1Kvm
 CL0Q==
X-Gm-Message-State: AB4q+uHk0GbbIODm/AWvepcL9ZH+VsmRiyZrxJrO1JlQo5S6mMKsiqrs
 l3uyDsk0LLyz3cU4NMWm92K0B1ncwNDk2cV9eeJH5UKOiBBp8xMghhRHHpVVl5L8/QDOO8J2q4A
 hsRyN91yeCAkuRjth9dk+DAvOO2Jk8IuVww4HfFSlTxoR/VbLfmcyiEpdNghCMeg0TBYzVAho8+
 UTFTojUw==
X-Gm-Gg: AZFdTZfNqSHMHyfcRFg/DDkrhghTWe6CG4ZJVj2QV4pqG0pn4Qi7f19P7XKQwaQsr/8
 7rhqc6qNIKh/kCSeM3bL3yP1ESyxP0Zx29i+2B6bdyHTGpKQSKmVXe45N8IXJ7N/NPtWvxWY5yZ
 rIrabcjVIvO9e0+Si4Sv/xi950u7Nwc/Wegt/JYPsPM/60WqJz5/ctUQE0XfkUXsu+T63cKCKhT
 vO2rr05CpPcSWhWvyWoqAn8/Mr90Xom0rWhNfpjF1VbhJRhQMh96uUsF+Rzqgh1yX1HPd2noWWD
 y1Vq4Io4YktG4qLIYCCyEILC/9dvSISCw2Bsz83X3vsWDPeFLYMDGIiQZQ1Ru+FwizloSnu2+TV
 DGU0+Uu6F61ko1My139Vu8TGQEGFIVqaRnv8FXOPG6NAeo2Z2soCevtKVsVyENYs76OvyiaA8LL
 0nDwlHUCFdSPj9oTUby9UUxFgWD7l5rewaPwz+uz6pxgn88BxqIZtWbAVEuDbNVN3xP9njaax9z
 vmb++7sGcPdqmgYHKBez0NAtwhAZBdnkSl6Mg+QAyGelY1Gq0tlfsUN5hleNyZZWaj7EllQDmRV
 6AppPJ3ymxSCYZqaoVUUWc5WLbUtoRd6Pe6TiPDlTiXLlF4lljTQVw0wxDwcAUcf5XaXjkRQmio
 rONwRP/YZ0TIAiASB8r4lhiIqGNcDom6mF+I0BFYfy7QJ0d2RMLTlyZp6vm4l6is205IXLxdYtF
 g5WFbaCFLF7eYqJHW/bGuEZ/Fi7CB/4hOpCk7JQA==
X-Received: by 2002:a05:6000:260b:b0:4f1:44a9:19b with SMTP id
 ffacd0b85a97d-4f144a90af0mr15846495f8f.9.1798288125290; 
 Sat, 26 Dec 2026 04:28:45 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f01653ea71sm29012715f8f.13.2026.12.26.04.28.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 04:28:44 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?Camilo_Andr=C3=A9s_Mendoza_Pava_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sat, 26 Dec 2026 12:28:44 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: Ifd40466313e318a06fa711aa4f7fd1b90515f743
X-Gerrit-Change-Number: 2489
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2489?usp=email>
X-Gerrit-Commit: c2cee4a8626dc43eeadb12f31b16744b09871ce5
References: <gerrit.1798288123000.Ifd40466313e318a06fa711aa4f7fd1b90515f743@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4Mjg4MTIzMDAwLklmZDQwNDY2MzEzZTMxOGEwNmZhNzExYWE0ZjdmZDFiOTA1MTVmNzQzQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <d33ef881dcd4189e60cad253b13d91ccc17a16af-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xhQtI-000000006c9-0I53
Subject: [Openvpn-devel] [M] Change in openvpn[master]: ssl_util: only
 accept complete numbers in the peer info
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: =?UTF-8?Q?Camilo_Andr=C3=A9s_Mendoza_Pava_=28Code_Review=29?= via
 Openvpn-devel <openvpn-devel@lists.sourceforge.net>
Reply-To: camilomendoza.dev@outlook.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net
Cc: =?UTF-8?Q?Camilo_Andr=C3=A9s_Mendoza_Pava_=28Code_Review=29?=
 <gerrit@openvpn.net>, openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============4285838528062928270=="
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,
	SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============4285838528062928270==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="bZX/oVu8XQs="; charset=UTF-8

--bZX/oVu8XQs=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2489?usp=3Demail

to review the following change=2E
=


Change subject: ssl_util: only accept complete numbers in the peer info
=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

ssl_util: onl=
y accept complete numbers in the peer info

The numbers in the peer info (I=
V_PROTO, IV_NCP, IV_MTU,
IV_COMP_STUBv2 and ID) are sent by the peer and we=
re read with
sscanf() into an int, although the conversions used were %u an=
d %x=2E
sscanf() stops at the first character that does not fit and does no=
t
report numbers that are too large, so "IV_PROTO=3D94abc" was used as 94
a=
nd, with glibc on 64 bit, "IV_PROTO=3D4294967390" as 94 too=2E The
conversi=
on also skips leading whitespace including '\n', so an empty
variable was f=
illed with the number at the start of the next line=2E

Extract the value u=
p to the end of the line first and then require
that the number ends there=
=2E The decimal numbers are parsed with
valid_integer() and positive_atoi()=
=2E ID is hexadecimal, which these
functions do not support, so use strtoul=
() and check its result=2E The
range that is accepted does not change=2E

A=
 value that is refused is handled like one that is missing, which was
alrea=
dy the case for "IV_PROTO=3Dseven", and now a warning is logged=2E So
the f=
eatures that a malformed IV_PROTO announces are not used, and a
server that=
 requires one of them (--force-tls-key-material-export or
data channel offl=
oad) rejects this client=2E OpenVPN 2=2E4, 2=2E6 and
OpenVPN 3 send IV_PROT=
O as a plain decimal number=2E

peer_info_extract_int() does not need the f=
ormat string any more=2E
Without the mismatch between format and type these=
 functions also
compile without disabling -Wsign-conversion, so the pragma =
now only
covers options_string_compat_lzo()=2E

Tested with a server and a =
client that sends chosen values: 7 of 17
checks failed before, none with th=
e change=2E

Assisted-by: Claude Code:claude-opus-5-6
Change-Id: Ifd4046631=
3e318a06fa711aa4f7fd1b90515f743
Signed-off-by: Camilo Andr=C3=A9s Mendoza P=
ava <camilomendoza=2Edev@outlook=2Ecom>
Co-Authored-By: Claude Opus 5=2E6 <=
noreply@anthropic=2Ecom>
Claude-Session: https://claude=2Eai/code/session_0=
194Lx4Qj2w4EgeFxwakRVsr
---
M CMakeLists=2Etxt
M src/openvpn/ssl_util=2Ec
M=
 src/openvpn/ssl_util=2Eh
M tests/unit_tests/openvpn/Makefile=2Eam
M tests/=
unit_tests/openvpn/test_ssl=2Ec
5 files changed, 73 insertions(+), 27 delet=
ions(-)



  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/chang=
es/89/2489/1

diff --git a/CMakeLists=2Etxt b/CMakeLists=2Etxt
index 97aa81=
b=2E=2Ebdf07f0 100644
--- a/CMakeLists=2Etxt
+++ b/CMakeLists=2Etxt
@@ -893=
,6 +893,7 @@
         src/openvpn/crypto_mbedtls=2Ec
         src/openvpn/c=
rypto_openssl=2Ec
         src/openvpn/crypto=2Ec
+        src/openvpn/opti=
ons_util=2Ec
         src/openvpn/otime=2Ec
         src/openvpn/packet_id=
=2Ec
         src/openvpn/ssl_util=2Ec
diff --git a/src/openvpn/ssl_util=2E=
c b/src/openvpn/ssl_util=2Ec
index 58b2b8d=2E=2E6b27be5 100644
--- a/src/op=
envpn/ssl_util=2Ec
+++ b/src/openvpn/ssl_util=2Ec
@@ -26,6 +26,7 @@
 #inclu=
de "syshead=2Eh"
 #include "openvpn=2Eh"
 #include "ssl_util=2Eh"
+#include=
 "options_util=2Eh"
 
 /**
  * Looks for the string field at the start of p=
eer_info or
@@ -92,47 +93,67 @@
     return peer_info_extract_varstr(peer_i=
nfo, var) !=3D NULL;
 }
 
-#if defined(__GNUC__) || defined(__clang__)
-#pr=
agma GCC diagnostic push
-#pragma GCC diagnostic ignored "-Wsign-conversion=
"
-#endif
-
 unsigned int
-peer_info_extract_int(const char *peer_info, con=
st char *field, const char *format, unsigned int default_value)
+peer_info_=
extract_int(const char *peer_info, const char *field, unsigned int default_=
value)
 {
-    const char *optstr =3D peer_info_extract_varstr(peer_info, f=
ield);
-    if (optstr)
-    {
-        optstr +=3D strlen(field);
+    str=
uct gc_arena gc =3D gc_new();
+    unsigned int ret =3D default_value;
 
- =
       int value =3D 0;
-        int r =3D sscanf(optstr, format, &value);
=
-        if (r =3D=3D 1 && value >=3D 0)
+    const char *value =3D extract=
_var_peer_info(peer_info, field, &gc);
+    if (value)
+    {
+        if (=
valid_integer(value, true))
         {
-            return value;
+        =
    ret =3D (unsigned int)positive_atoi(value, M_WARN);
+        }
+       =
 else
+        {
+            msg(M_WARN, "WARNING: ignoring invalid number=
 in peer info variable %s", field);
         }
     }
-    return default_v=
alue;
+
+    gc_free(&gc);
+    return ret;
 }
 
 unsigned int
 peer_info_e=
xtract_uint(const char *peer_info, const char *field)
 {
-    return peer_i=
nfo_extract_int(peer_info, field, "%u", 0);
+    return peer_info_extract_i=
nt(peer_info, field, 0);
 }
 
 uint32_t
 extract_asymmetric_peer_id(const c=
har *peer_info)
 {
-    uint32_t peer_id =3D peer_info_extract_int(peer_inf=
o, "ID=3D", "%x", MAX_PEER_ID);
-    if (peer_id < MAX_PEER_ID)
+    struct=
 gc_arena gc =3D gc_new();
+    uint32_t ret =3D MAX_PEER_ID;
+
+    const =
char *value =3D extract_var_peer_info(peer_info, "ID=3D", &gc);
+    if (va=
lue)
     {
-        return peer_id;
+        char *endptr;
+        unsign=
ed long peer_id =3D strtoul(value, &endptr, 16);
+
+        /* strtoul woul=
d also accept a sign or leading whitespace */
+        if (isxdigit((unsign=
ed char)value[0]) && *endptr =3D=3D '\0' && peer_id < MAX_PEER_ID)
+       =
 {
+            ret =3D (uint32_t)peer_id;
+        }
+        else
+      =
  {
+            msg(M_WARN, "WARNING: ignoring invalid peer-id in peer inf=
o variable ID=3D");
+        }
     }
 
-    return MAX_PEER_ID;
+    gc_fr=
ee(&gc);
+    return ret;
 }
 
+#if defined(__GNUC__) || defined(__clang__)=

+#pragma GCC diagnostic push
+#pragma GCC diagnostic ignored "-Wsign-conve=
rsion"
+#endif
+
 const char *
 options_string_compat_lzo(const char *optio=
ns, struct gc_arena *gc)
 {
diff --git a/src/openvpn/ssl_util=2Eh b/src/ope=
nvpn/ssl_util=2Eh
index d9e8359=2E=2E74cdf3e 100644
--- a/src/openvpn/ssl_u=
til=2Eh
+++ b/src/openvpn/ssl_util=2Eh
@@ -34,15 +34,15 @@
 
 /**
  * Extra=
cts the named integer variable and returns its value or default_value
- * i=
f it cannot be extracted=2E
+ * if it cannot be extracted=2E The whole valu=
e has to be a decimal number between
+ * 0 and INT_MAX, otherwise it is tre=
ated as if the variable was not present=2E
  *
  * @param peer_info     pee=
r info string to search in
  * @param field         name of the field to be=
 extracted including the =3D
- * @param format        sscanf/printf format =
string of the type to extract
  * @param default_value default value to ret=
urn if the field cannot be extracted
  */
 unsigned int
-peer_info_extract_=
int(const char *peer_info, const char *field, const char *format, unsigned =
int default_value);
+peer_info_extract_int(const char *peer_info, const cha=
r *field, unsigned int default_value);
 
 /**
  * Extracts the named intege=
r variable and returns its value or 0
@@ -90,7 +90,7 @@
 }
 
 /**
- * Extra=
cts the ID variable and returns its value or
+ * Extracts the ID variable, =
a hexadecimal number, and returns its value or
  * MAX_PEER_ID if it cannot=
 be extracted=2E
  *
  * @param peer_info     peer info string to search fo=
r ID
diff --git a/tests/unit_tests/openvpn/Makefile=2Eam b/tests/unit_tests=
/openvpn/Makefile=2Eam
index de498d2=2E=2E7511431 100644
--- a/tests/unit_t=
ests/openvpn/Makefile=2Eam
+++ b/tests/unit_tests/openvpn/Makefile=2Eam
@@ =
-375,6 +375,7 @@
 	$(top_srcdir)/src/openvpn/crypto_epoch=2Ec \
 	$(top_src=
dir)/src/openvpn/crypto_mbedtls=2Ec \
 	$(top_srcdir)/src/openvpn/crypto_op=
enssl=2Ec \
+	$(top_srcdir)/src/openvpn/options_util=2Ec \
 	$(top_srcdir)/=
src/openvpn/otime=2Ec \
 	$(top_srcdir)/src/openvpn/packet_id=2Ec \
 	$(top=
_srcdir)/src/openvpn/platform=2Ec \
diff --git a/tests/unit_tests/openvpn/t=
est_ssl=2Ec b/tests/unit_tests/openvpn/test_ssl=2Ec
index 9a28a9d=2E=2Ea752=
9ee 100644
--- a/tests/unit_tests/openvpn/test_ssl=2Ec
+++ b/tests/unit_tes=
ts/openvpn/test_ssl=2Ec
@@ -1103,15 +1103,30 @@
     assert_int_equal(extra=
ct_iv_proto(test_prefix), 0);
 
     assert_int_equal(peer_info_extract_uin=
t(peer_info_normal, "IV_COMP_STUB=3D"), 1);
-    assert_int_equal(peer_info=
_extract_int(empty, "IV_COMP_STUB=3D", "%d", 0xfe0d0d), 0xfe0d0d);
+    ass=
ert_int_equal(peer_info_extract_int(empty, "IV_COMP_STUB=3D", 0xfe0d0d), 0x=
fe0d0d);
     assert_int_equal(peer_info_extract_uint(invalid_proto, "IV_CO=
MP_STUB=3D"), 0);
 
-    assert_int_equal(peer_info_extract_int(test_prefix=
, "NP=3D", "%d", 23), 112);
+    assert_int_equal(peer_info_extract_int(tes=
t_prefix, "NP=3D", 23), 112);
     assert_int_equal(peer_info_extract_uint(=
test_prefix, "PD=3D"), 8);
-    assert_int_equal(peer_info_extract_int(test=
_prefix, "P=3D", "%x", 0xfe0d0d), 0xfe0d0d);
+    assert_int_equal(peer_inf=
o_extract_int(test_prefix, "P=3D", 0xfe0d0d), 0xfe0d0d);
     assert_int_eq=
ual(peer_info_extract_uint(peer_info_normal, "P=3D"), 78);
     assert_int_=
equal(peer_info_extract_uint(test_prefix, "UV_IV_PROTO=3D"), 773);
 
+    /=
* the largest value that is accepted */
+    assert_int_equal(extract_iv_pr=
oto("IV_PROTO=3D2147483647"), INT_MAX);
+
+    /* the whole value needs to =
be a number that fits */
+    assert_int_equal(extract_iv_proto("IV_PROTO=
=3D94abc\nIV_NCP=3D2"), 0);
+    assert_int_equal(extract_iv_proto("IV_PROT=
O=3D94 \nIV_NCP=3D2"), 0);
+    assert_int_equal(extract_iv_proto("IV_PROTO=
=3D-94"), 0);
+    assert_int_equal(extract_iv_proto("IV_PROTO=3D2147483648=
"), 0);
+    /* 2**32 + 94 */
+    assert_int_equal(extract_iv_proto("IV_PR=
OTO=3D4294967390"), 0);
+    assert_int_equal(peer_info_extract_int("NP=3D1=
12x", "NP=3D", 23), 23);
+
+    /* an empty value must not pick up the numb=
er on the next line */
+    assert_int_equal(extract_iv_proto("IV_PROTO=3D\=
n94"), 0);
+
     struct gc_arena gc =3D gc_new();
 
     const char *peer_=
ciphers =3D extract_var_peer_info(peer_info_normal, "IV_CIPHERS=3D", &gc);
=
@@ -1141,6 +1156,14 @@
     assert_int_equal(extract_asymmetric_peer_id("X=
=3Dfoo\nID=3D12ab"), 0x12ab);
     assert_int_equal(extract_asymmetric_peer=
_id("X=3Dfoo\nID=3D34dd\nY=3Dbar"), 0x34dd);
     assert_int_equal(extract_=
asymmetric_peer_id("X=3Dfoo\nID=3D12345678"), MAX_PEER_ID);
+    assert_int=
_equal(extract_asymmetric_peer_id("ID=3D0"), 0);
+    assert_int_equal(extr=
act_asymmetric_peer_id("ID=3Dfffffe"), 0xfffffe);
+    assert_int_equal(ext=
ract_asymmetric_peer_id("ID=3Dffffff"), MAX_PEER_ID);
+    assert_int_equal=
(extract_asymmetric_peer_id("ID=3D12xy"), MAX_PEER_ID);
+    assert_int_equ=
al(extract_asymmetric_peer_id("ID=3D-12"), MAX_PEER_ID);
+    assert_int_eq=
ual(extract_asymmetric_peer_id("ID=3D\n12"), MAX_PEER_ID);
+    /* 2**32 + =
0x12 */
+    assert_int_equal(extract_asymmetric_peer_id("ID=3D100000012"),=
 MAX_PEER_ID);
 
     gc_free(&gc);
 }

-- 
To view, visit https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2489?usp=3Demail
To unsubscribe, or for help w=
riting mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Dem=
ail

Gerrit-MessageType: newchange
Gerrit-Project: openvpn
Gerrit-Branch: m=
aster
Gerrit-Change-Id: Ifd40466313e318a06fa711aa4f7fd1b90515f743
Gerrit-Ch=
ange-Number: 2489
Gerrit-PatchSet: 1
Gerrit-Owner: Camilo Andr=C3=A9s Mendo=
za Pava <camilomendoza=2Edev@outlook=2Ecom>
Gerrit-Reviewer: Arne Schwabe <=
arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=
=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=
=2Eorg>

--bZX/oVu8XQs=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Camilo Andr=C3=A9s Mendoza Pa=
va would like Arne Schwabe to <strong>review</strong> this change=2E
</p><p=
><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2489?usp=3Demail">Vi=
ew Change</a></p><pre class=3D"blocks" style=3D"font-family: monospace,mono=
space; white-space: pre-wrap;">ssl_util: only accept complete numbers in th=
e peer info<br><br>The numbers in the peer info (IV_PROTO, IV_NCP, IV_MTU,<=
br>IV_COMP_STUBv2 and ID) are sent by the peer and were read with<br>sscanf=
() into an int, although the conversions used were %u and %x=2E<br>sscanf()=
 stops at the first character that does not fit and does not<br>report numb=
ers that are too large, so &quot;IV_PROTO=3D94abc&quot; was used as 94<br>a=
nd, with glibc on 64 bit, &quot;IV_PROTO=3D4294967390&quot; as 94 too=2E Th=
e<br>conversion also skips leading whitespace including &#39;\n&#39;, so an=
 empty<br>variable was filled with the number at the start of the next line=
=2E<br><br>Extract the value up to the end of the line first and then requi=
re<br>that the number ends there=2E The decimal numbers are parsed with<br>=
valid_integer() and positive_atoi()=2E ID is hexadecimal, which these<br>fu=
nctions do not support, so use strtoul() and check its result=2E The<br>ran=
ge that is accepted does not change=2E<br><br>A value that is refused is ha=
ndled like one that is missing, which was<br>already the case for &quot;IV_=
PROTO=3Dseven&quot;, and now a warning is logged=2E So<br>the features that=
 a malformed IV_PROTO announces are not used, and a<br>server that requires=
 one of them (--force-tls-key-material-export or<br>data channel offload) r=
ejects this client=2E OpenVPN 2=2E4, 2=2E6 and<br>OpenVPN 3 send IV_PROTO a=
s a plain decimal number=2E<br><br>peer_info_extract_int() does not need th=
e format string any more=2E<br>Without the mismatch between format and type=
 these functions also<br>compile without disabling -Wsign-conversion, so th=
e pragma now only<br>covers options_string_compat_lzo()=2E<br><br>Tested wi=
th a server and a client that sends chosen values: 7 of 17<br>checks failed=
 before, none with the change=2E<br><br>Assisted-by: Claude Code:claude-opu=
s-5-6<br>Change-Id: Ifd40466313e318a06fa711aa4f7fd1b90515f743<br>Signed-off=
-by: Camilo Andr=C3=A9s Mendoza Pava &lt;camilomendoza=2Edev@outlook=2Ecom&=
gt;<br>Co-Authored-By: Claude Opus 5=2E6 &lt;noreply@anthropic=2Ecom&gt;<br=
>Claude-Session: https://claude=2Eai/code/session_0194Lx4Qj2w4EgeFxwakRVsr<=
br>---<br>M CMakeLists=2Etxt<br>M src/openvpn/ssl_util=2Ec<br>M src/openvpn=
/ssl_util=2Eh<br>M tests/unit_tests/openvpn/Makefile=2Eam<br>M tests/unit_t=
ests/openvpn/test_ssl=2Ec<br>5 files changed, 73 insertions(+), 27 deletion=
s(-)<br><br></pre><pre class=3D"blocks" style=3D"font-family: monospace,mon=
ospace; white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418=
/openvpn refs/changes/89/2489/1</pre><pre style=3D"font-family: monospace,m=
onospace; white-space: pre-wrap;"><span>diff --git a/CMakeLists=2Etxt b/CMa=
keLists=2Etxt</span><br><span>index 97aa81b=2E=2Ebdf07f0 100644</span><br><=
span>--- a/CMakeLists=2Etxt</span><br><span>+++ b/CMakeLists=2Etxt</span><b=
r><span>@@ -893,6 +893,7 @@</span><br><span>         src/openvpn/crypto_mbe=
dtls=2Ec</span><br><span>         src/openvpn/crypto_openssl=2Ec</span><br>=
<span>         src/openvpn/crypto=2Ec</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+        src/openvpn/options_util=2Ec</span><br><span>    =
     src/openvpn/otime=2Ec</span><br><span>         src/openvpn/packet_id=
=2Ec</span><br><span>         src/openvpn/ssl_util=2Ec</span><br><span>diff=
 --git a/src/openvpn/ssl_util=2Ec b/src/openvpn/ssl_util=2Ec</span><br><spa=
n>index 58b2b8d=2E=2E6b27be5 100644</span><br><span>--- a/src/openvpn/ssl_u=
til=2Ec</span><br><span>+++ b/src/openvpn/ssl_util=2Ec</span><br><span>@@ -=
26,6 +26,7 @@</span><br><span> #include &quot;syshead=2Eh&quot;</span><br><=
span> #include &quot;openvpn=2Eh&quot;</span><br><span> #include &quot;ssl_=
util=2Eh&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#incl=
ude &quot;options_util=2Eh&quot;</span><br><span> </span><br><span> /**</sp=
an><br><span>  * Looks for the string field at the start of peer_info or</s=
pan><br><span>@@ -92,47 +93,67 @@</span><br><span>     return peer_info_ext=
ract_varstr(peer_info, var) !=3D NULL;</span><br><span> }</span><br><span> =
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#if defined(__GNUC__)=
 || defined(__clang__)</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-#pragma GCC diagnostic push</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-#pragma GCC diagnostic ignored &quot;-Wsign-conversion&quot;</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-#endif</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-</span><br><span> unsigned int</span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">-peer_info_extract_int(const char *=
peer_info, const char *field, const char *format, unsigned int default_valu=
e)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+peer_info_extract=
_int(const char *peer_info, const char *field, unsigned int default_value)<=
/span><br><span> {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   =
 const char *optstr =3D peer_info_extract_varstr(peer_info, field);</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-    if (optstr)</span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-    {</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-        optstr +=3D strlen(field);</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    struct gc_arena gc =3D gc_new();=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    unsigned int re=
t =3D default_value;</span><br><span> </span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-        int value =3D 0;</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-        int r =3D sscanf(optstr, format, &amp;value);</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-        if (r =3D=3D 1 =
&amp;&amp; value &gt;=3D 0)</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    const char *value =3D extract_var_peer_info(peer_info, field, &=
amp;gc);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (val=
ue)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+        if (valid_integer(valu=
e, true))</span><br><span>         {</span><br><span style=3D"color: hsl(0,=
 100%, 40%);">-            return value;</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+            ret =3D (unsigned int)positive_atoi(value,=
 M_WARN);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        }<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+        else</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+            msg(M_WARN, &quot;WARNING=
: ignoring invalid number in peer info variable %s&quot;, field);</span><br=
><span>         }</span><br><span>     }</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-    return default_value;</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    gc_free(&amp;gc);</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    return ret;</span><br><span> }</span><br><span> </span><br><spa=
n> unsigned int</span><br><span> peer_info_extract_uint(const char *peer_in=
fo, const char *field)</span><br><span> {</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-    return peer_info_extract_int(peer_info, field, &quo=
t;%u&quot;, 0);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
return peer_info_extract_int(peer_info, field, 0);</span><br><span> }</span=
><br><span> </span><br><span> uint32_t</span><br><span> extract_asymmetric_=
peer_id(const char *peer_info)</span><br><span> {</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-    uint32_t peer_id =3D peer_info_extract_int(=
peer_info, &quot;ID=3D&quot;, &quot;%x&quot;, MAX_PEER_ID);</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-    if (peer_id &lt; MAX_PEER_ID)</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct gc_arena gc =
=3D gc_new();</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    ui=
nt32_t ret =3D MAX_PEER_ID;</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    const c=
har *value =3D extract_var_peer_info(peer_info, &quot;ID=3D&quot;, &amp;gc)=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (value)</sp=
an><br><span>     {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-  =
      return peer_id;</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+        char *endptr;</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+        unsigned long peer_id =3D strtoul(value, &amp;endptr, 16);</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        /* strtoul would also accept a si=
gn or leading whitespace */</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+        if (isxdigit((unsigned char)value[0]) &amp;&amp; *endptr =
=3D=3D &#39;\0&#39; &amp;&amp; peer_id &lt; MAX_PEER_ID)</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+            ret =3D (uint32_t)peer_id;</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+        else</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+            msg(M_WARN, &quot;WARNING: ignoring invalid =
peer-id in peer info variable ID=3D&quot;);</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+        }</span><br><span>     }</span><br><span> <=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-    return MAX_PEER_ID=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    gc_free(&amp;g=
c);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    return ret;<=
/span><br><span> }</span><br><span> </span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+#if defined(__GNUC__) || defined(__clang__)</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+#pragma GCC diagnostic push</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+#pragma GCC diagnostic ign=
ored &quot;-Wsign-conversion&quot;</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+#endif</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+</span><br><span> const char *</span><br><span> options_string_compat_lzo=
(const char *options, struct gc_arena *gc)</span><br><span> {</span><br><sp=
an>diff --git a/src/openvpn/ssl_util=2Eh b/src/openvpn/ssl_util=2Eh</span><=
br><span>index d9e8359=2E=2E74cdf3e 100644</span><br><span>--- a/src/openvp=
n/ssl_util=2Eh</span><br><span>+++ b/src/openvpn/ssl_util=2Eh</span><br><sp=
an>@@ -34,15 +34,15 @@</span><br><span> </span><br><span> /**</span><br><sp=
an>  * Extracts the named integer variable and returns its value or default=
_value</span><br><span style=3D"color: hsl(0, 100%, 40%);">- * if it cannot=
 be extracted=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * =
if it cannot be extracted=2E The whole value has to be a decimal number bet=
ween</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * 0 and INT_MA=
X, otherwise it is treated as if the variable was not present=2E</span><br>=
<span>  *</span><br><span>  * @param peer_info     peer info string to sear=
ch in</span><br><span>  * @param field         name of the field to be extr=
acted including the =3D</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>- * @param format        sscanf/printf format string of the type to extrac=
t</span><br><span>  * @param default_value default value to return if the f=
ield cannot be extracted</span><br><span>  */</span><br><span> unsigned int=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-peer_info_extract_int=
(const char *peer_info, const char *field, const char *format, unsigned int=
 default_value);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+pee=
r_info_extract_int(const char *peer_info, const char *field, unsigned int d=
efault_value);</span><br><span> </span><br><span> /**</span><br><span>  * E=
xtracts the named integer variable and returns its value or 0</span><br><sp=
an>@@ -90,7 +90,7 @@</span><br><span> }</span><br><span> </span><br><span> =
/**</span><br><span style=3D"color: hsl(0, 100%, 40%);">- * Extracts the ID=
 variable and returns its value or</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+ * Extracts the ID variable, a hexadecimal number, and retur=
ns its value or</span><br><span>  * MAX_PEER_ID if it cannot be extracted=
=2E</span><br><span>  *</span><br><span>  * @param peer_info     peer info =
string to search for ID</span><br><span>diff --git a/tests/unit_tests/openv=
pn/Makefile=2Eam b/tests/unit_tests/openvpn/Makefile=2Eam</span><br><span>i=
ndex de498d2=2E=2E7511431 100644</span><br><span>--- a/tests/unit_tests/ope=
nvpn/Makefile=2Eam</span><br><span>+++ b/tests/unit_tests/openvpn/Makefile=
=2Eam</span><br><span>@@ -375,6 +375,7 @@</span><br><span> 	$(top_srcdir)/s=
rc/openvpn/crypto_epoch=2Ec \</span><br><span> 	$(top_srcdir)/src/openvpn/c=
rypto_mbedtls=2Ec \</span><br><span> 	$(top_srcdir)/src/openvpn/crypto_open=
ssl=2Ec \</span><br><span style=3D"color: hsl(120, 100%, 40%);">+	$(top_src=
dir)/src/openvpn/options_util=2Ec \</span><br><span> 	$(top_srcdir)/src/ope=
nvpn/otime=2Ec \</span><br><span> 	$(top_srcdir)/src/openvpn/packet_id=2Ec =
\</span><br><span> 	$(top_srcdir)/src/openvpn/platform=2Ec \</span><br><spa=
n>diff --git a/tests/unit_tests/openvpn/test_ssl=2Ec b/tests/unit_tests/ope=
nvpn/test_ssl=2Ec</span><br><span>index 9a28a9d=2E=2Ea7529ee 100644</span><=
br><span>--- a/tests/unit_tests/openvpn/test_ssl=2Ec</span><br><span>+++ b/=
tests/unit_tests/openvpn/test_ssl=2Ec</span><br><span>@@ -1103,15 +1103,30 =
@@</span><br><span>     assert_int_equal(extract_iv_proto(test_prefix), 0);=
</span><br><span> </span><br><span>     assert_int_equal(peer_info_extract_=
uint(peer_info_normal, &quot;IV_COMP_STUB=3D&quot;), 1);</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-    assert_int_equal(peer_info_extract_i=
nt(empty, &quot;IV_COMP_STUB=3D&quot;, &quot;%d&quot;, 0xfe0d0d), 0xfe0d0d)=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equ=
al(peer_info_extract_int(empty, &quot;IV_COMP_STUB=3D&quot;, 0xfe0d0d), 0xf=
e0d0d);</span><br><span>     assert_int_equal(peer_info_extract_uint(invali=
d_proto, &quot;IV_COMP_STUB=3D&quot;), 0);</span><br><span> </span><br><spa=
n style=3D"color: hsl(0, 100%, 40%);">-    assert_int_equal(peer_info_extra=
ct_int(test_prefix, &quot;NP=3D&quot;, &quot;%d&quot;, 23), 112);</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(peer_inf=
o_extract_int(test_prefix, &quot;NP=3D&quot;, 23), 112);</span><br><span>  =
   assert_int_equal(peer_info_extract_uint(test_prefix, &quot;PD=3D&quot;),=
 8);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    assert_int_eq=
ual(peer_info_extract_int(test_prefix, &quot;P=3D&quot;, &quot;%x&quot;, 0x=
fe0d0d), 0xfe0d0d);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    assert_int_equal(peer_info_extract_int(test_prefix, &quot;P=3D&quot;, 0=
xfe0d0d), 0xfe0d0d);</span><br><span>     assert_int_equal(peer_info_extrac=
t_uint(peer_info_normal, &quot;P=3D&quot;), 78);</span><br><span>     asser=
t_int_equal(peer_info_extract_uint(test_prefix, &quot;UV_IV_PROTO=3D&quot;)=
, 773);</span><br><span> </span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    /* the largest value that is accepted */</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    assert_int_equal(extract_iv_proto(&quot;=
IV_PROTO=3D2147483647&quot;), INT_MAX);</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    /* the whole value needs to be a number that fits */</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(extract_iv_proto=
(&quot;IV_PROTO=3D94abc\nIV_NCP=3D2&quot;), 0);</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    assert_int_equal(extract_iv_proto(&quot;IV_=
PROTO=3D94 \nIV_NCP=3D2&quot;), 0);</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    assert_int_equal(extract_iv_proto(&quot;IV_PROTO=3D-94&=
quot;), 0);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    asse=
rt_int_equal(extract_iv_proto(&quot;IV_PROTO=3D2147483648&quot;), 0);</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* 2**32 + 94 */</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(ext=
ract_iv_proto(&quot;IV_PROTO=3D4294967390&quot;), 0);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(peer_info_extract_in=
t(&quot;NP=3D112x&quot;, &quot;NP=3D&quot;, 23), 23);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    /* an empty value must not pick up the number on the nex=
t line */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert=
_int_equal(extract_iv_proto(&quot;IV_PROTO=3D\n94&quot;), 0);</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+</span><br><span>     struct gc_a=
rena gc =3D gc_new();</span><br><span> </span><br><span>     const char *pe=
er_ciphers =3D extract_var_peer_info(peer_info_normal, &quot;IV_CIPHERS=3D&=
quot;, &amp;gc);</span><br><span>@@ -1141,6 +1156,14 @@</span><br><span>   =
  assert_int_equal(extract_asymmetric_peer_id(&quot;X=3Dfoo\nID=3D12ab&quot=
;), 0x12ab);</span><br><span>     assert_int_equal(extract_asymmetric_peer_=
id(&quot;X=3Dfoo\nID=3D34dd\nY=3Dbar&quot;), 0x34dd);</span><br><span>     =
assert_int_equal(extract_asymmetric_peer_id(&quot;X=3Dfoo\nID=3D12345678&qu=
ot;), MAX_PEER_ID);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    assert_int_equal(extract_asymmetric_peer_id(&quot;ID=3D0&quot;), 0);</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(e=
xtract_asymmetric_peer_id(&quot;ID=3Dfffffe&quot;), 0xfffffe);</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(extract_asy=
mmetric_peer_id(&quot;ID=3Dffffff&quot;), MAX_PEER_ID);</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(extract_asymmetric=
_peer_id(&quot;ID=3D12xy&quot;), MAX_PEER_ID);</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    assert_int_equal(extract_asymmetric_peer_id(=
&quot;ID=3D-12&quot;), MAX_PEER_ID);</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    assert_int_equal(extract_asymmetric_peer_id(&quot;ID=
=3D\n12&quot;), MAX_PEER_ID);</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    /* 2**32 + 0x12 */</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    assert_int_equal(extract_asymmetric_peer_id(&quot;ID=3D100=
000012&quot;), MAX_PEER_ID);</span><br><span> </span><br><span>     gc_free=
(&amp;gc);</span><br><span> }</span><br></pre><p>To view, visit <a href=3D"=
https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2489?usp=3Demail">change 2489</a=
>=2E To unsubscribe, or for help writing mail filters, visit <a href=3D"htt=
ps://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div i=
temscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemp=
rop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=
=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2489?usp=3Demai=
l"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<div sty=
le=3D"display:none"> Gerrit-MessageType: newchange </div>
<div style=3D"dis=
play:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Ger=
rit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: If=
d40466313e318a06fa711aa4f7fd1b90515f743 </div>
<div style=3D"display:none">=
 Gerrit-Change-Number: 2489 </div>
<div style=3D"display:none"> Gerrit-Patc=
hSet: 1 </div>
<div style=3D"display:none"> Gerrit-Owner: Camilo Andr=C3=A9=
s Mendoza Pava &lt;camilomendoza=2Edev@outlook=2Ecom&gt; </div>
<div style=
=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=
=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt=
;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:n=
one"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </d=
iv>

</body></html>
--bZX/oVu8XQs=--


--===============4285838528062928270==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============4285838528062928270==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============4285838528062928270==--

