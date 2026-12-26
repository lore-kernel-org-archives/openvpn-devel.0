Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7359E606A31A
	for <openvpn-devel@archiver.kernel.org>; Sat, 26 Dec 2026 12:29:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Vz/ok7KF;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=U/BAwE5w;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=hWIa7XBm;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=M6l+fAqc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=/NsDKAW6lv8RCpJid5rFXzwRTCl4Q7FOdW0CkoHj9Rc=; b=Vz/ok7KFSDbC4s/OfpbI6XvTBo
	47jDJvv/jtXX9iM4bgDMUK3iFpgTMRNwKsn8fNKtnn1io2pfYLHgKde3CFklDoS3yzZuuG2RRa1Ea
	SbIeQHPkXHrTIDSx3N69ZW2KLomqxWKum6LCX6rWszx9asknmH4bBPBQLTKEeD4i+d94=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xhQtV-000000005Q4-0XoR;
	Sat, 26 Dec 2026 12:29:05 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xhQtT-000000005Ow-1a07
 for openvpn-devel@lists.sourceforge.net;
 Sat, 26 Dec 2026 12:29:03 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=jT3ep6iG6s4LPKLsjbgvgrdss5kr4brYHDWbH14Ez/s=; b=U/BAwE5wKUmZOShhw29SzMygku
 GSI8xJPtkhewt029gjQCWPpOQ/DqePjtbD5MuY89rgF1fEcbcbjjx2XcR7v7IUfPaTnLYSkPwp0vS
 lCFzcRFnMCq0YDeu4lZhOQB+xsHITDD3wXRuFfFddxFExx24HABSZIeHicjpkK9YUz/M=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=jT3ep6iG6s4LPKLsjbgvgrdss5kr4brYHDWbH14Ez/s=; b=hWIa7XBmiFvzSNY7c3FIQ1UGT3
 H7U8IEeXFFVrNOB9LR+qxbgZfMzp/Eho8UxkcgofDaYr8/SZfdQh4S44SmJfm8eXeE5E1bfvNxG6D
 TxoNBYk0gg2kHCEq/lvUiu+WqfUVdA5+4QqWKahNkw27tA7mFuX0r+x3hHHoHzC2VMh8=;
Received: from mail-wr1-f42.google.com ([209.85.221.42])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xhQtM-000000003mu-3PLZ for openvpn-devel@lists.sourceforge.net;
 Sat, 26 Dec 2026 12:28:57 +0000
Received: by mail-wr1-f42.google.com with SMTP id
 ffacd0b85a97d-4efc3dab70bso2181385f8f.3
 for <openvpn-devel@lists.sourceforge.net>;
 Sat, 26 Dec 2026 04:28:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798288130; x=1798892930; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=jT3ep6iG6s4LPKLsjbgvgrdss5kr4brYHDWbH14Ez/s=;
 b=M6l+fAqc6QqOsJUL6TO3knmTLzAUZctLE9G6QEP7YYksvCDStYnhOzAnMdxYsYL0qK
 Gmu3WIUAH/IlzCi9CufHSRXZeFT2cSehBdiqK2Lz5IyXC5jdrzEWhWfxzGrsaac+gVE+
 Lby3/sz/jjp/agoZ6Kti7hEofGMFtnppGPn3y8cuXhmnt+3lrwDcvqcfrLvvNKoW6dqo
 aDOoJA4UueZs10Y5DUCSxmjQeYw4hkf4Za6cOYJB3n2CZGxxAfGo3lhk1NuHRMKU3cmh
 tdCjvwvkIJO0UwYQEmL841tRxrcK5F89/X+Z+CqGafhgvP54gnIlnNFo1aOjKx17gCom
 9W9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798288130; x=1798892930;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=jT3ep6iG6s4LPKLsjbgvgrdss5kr4brYHDWbH14Ez/s=;
 b=OTni3LG+iJnQyHx2aZwPc4mOYqQnx4FIskNuObb/y2fqlBIy/7XdkKwWp+quLwDExH
 OxYicQkEXdcz29ykRu3f1PtGl/nte+U8R2gUbOqS/u4MV2POAgCvUv9NXpwwisdsfyvD
 cYNBW2qIxCvZS+Gx4/RU4MGLeJRJ9847HLQx7ekk0UJwzFbdOpbGwhsHoRAZPoWaa/Ds
 Ypm2TKHhIt0plOiEwzyGrMfCJLuD/xX4MVXLaPDGbAFbyELNuLR/nVdBZcZtH+hjw7Mn
 nkhfMfaL8DDXfXPZmH5YWKGzHDuWwabpxnb3OC7Nq4sZG31yrhu0+j0AuW7iSKa1dGG+
 FSoQ==
X-Gm-Message-State: AB4q+uGh7O5tmC/XrN+pogOxDpBJvWikAfdqQSUjf+xRBjCYgOOOUWKt
 SBm4gTBnM9hh8dEJUundwu5j3RuTR9Gr44lZ+6ba7SFkA6l4LeenoI6ktlgHmufaHtMAnb0dXIT
 2LfehHPyvcTLCOdboAnFqX7ZgDG33kIDcmwP1i2BpoMD6eYKKQ2cE3P2yDRszTCHVIL02kjSee0
 izBkOHTg==
X-Gm-Gg: AZFdTZd3l17G5PzFh73bYMmSwQEERjHU2KjCJTF8Ze43gqc6jO5Fds6YJVCy9EsXT82
 W706pLjXDM28aPVPkpLWyupPiy5qkhOtmpMfd8s12LbfdpJr07XtmRdbIZfFMbdcieo5gT3+brE
 s9W/KpuulPqgp/7efwBU372/xomYOdSHvl5eGh1PZhSi9gcPY1MBNbBRiuug8bxDZWCjxlipo14
 vESgCIRRhcW3/mBg4KpTvuzCeLQKe0Ai6jl4AGC7lQElt0C/TaWka4npB61d0CySKcwVqf3f9d9
 VUooJ/WB0NofSIHhPzgPk4Kpx1/kg9xCjWHRk0SxAUfzJEDU8ONffKjBC0M7ug27OiDmI164rqf
 DL3kMgpwGKQS8CNBZw5Zjbh+cnrRvWJCbbFTeMlm3jNcBLnQrrvsnSvItoYn983QqIQ+5n4Q70s
 3R/yHbDSSmcu1B3Tf7lpCEa8QaR2QU3jO2Rwqm4aKN/vPMsm1yfkuebDWy2wvFUOuMWVotSHfUL
 d6qCZ8UVjJnhWJd9d8NdYVd9GaM9ypfi2BWZgZ+bdxL40ByZME/guwXkv2biP7XVdCapLrzKhzM
 qovsE8Yspck16TkNjmZIHrdoA1EL9UqoPB3i5fOATFkurfHgdSuRxxnBpnfz8pXC7Yx8ctTfssG
 Awniz8SBa2nkruDTp1sULM8YFuLEzmoMtU04N4rFu1oqdrENbI/CoqCIgfLoxgVT2Je89iOOxrh
 zfoA7vKvP9T7cCWLqg7B0jMnZ22j39rFufomJX/iSgTAnAgVwKKP193tCRjV8=
X-Received: by 2002:a05:6000:4555:b0:4ef:dfb5:d65e with SMTP id
 ffacd0b85a97d-4effbcc906bmr16347626f8f.15.1798288130117; 
 Sat, 26 Dec 2026 04:28:50 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4efe04844c1sm40151737f8f.6.2026.12.26.04.28.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 04:28:49 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?Camilo_Andr=C3=A9s_Mendoza_Pava_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sat, 26 Dec 2026 12:28:49 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I8cd6ef5d292cef96e2faa45229a7333e20155a94
X-Gerrit-Change-Number: 2490
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2490?usp=email>
X-Gerrit-Commit: ca5ef8ee6ff34e67decf85d0e21c0bb855a858cf
References: <gerrit.1798288128000.I8cd6ef5d292cef96e2faa45229a7333e20155a94@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4Mjg4MTI4MDAwLkk4Y2Q2ZWY1ZDI5MmNlZjk2ZTJmYWE0NTIyOWE3MzMzZTIwMTU1YTk0QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <8819f3de151e14aa6785910e345efd6689e93c13-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xhQtM-000000003mu-3PLZ
Subject: [Openvpn-devel] [S] Change in openvpn[master]: proxy: only accept a
 complete number as HTTP status code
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
Content-Type: multipart/mixed; boundary="===============4038275060979171615=="
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============4038275060979171615==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="aF90jikVkTQ="; charset=UTF-8

--aF90jikVkTQ=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2490?usp=3Demail

to review the following change=2E
=


Change subject: proxy: only accept a complete number as HTTP status code
=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

proxy: only a=
ccept a complete number as HTTP status code

The status code in the answer =
of an HTTP proxy was read with sscanf(),
which stops at the first character=
 that does not fit and does not
report numbers that are too large=2E "HTTP/=
1=2E1 200abc" and, with glibc
on 64 bit, "HTTP/1=2E1 4294967496" were both =
taken as 200, so the
connection continued as if the proxy had accepted the =
CONNECT request=2E

A status code has exactly three digits (RFC 9112, secti=
on 4)=2E Require
that the second word of the status line has this length an=
d parse it
with atoi_constrained()=2E The words are separated by the same
c=
haracters as before and the reason phrase is still optional=2E

A proxy tha=
t sends other characters directly after the code, like
"200-OK", is not acc=
epted any more=2E

Tested with a small proxy that answers with a chosen sta=
tus line: 5 of
14 checks failed before, none with the change=2E Not tested =
with other
proxies=2E

Assisted-by: Claude Code:claude-opus-5-6
Change-Id: =
I8cd6ef5d292cef96e2faa45229a7333e20155a94
Signed-off-by: Camilo Andr=C3=A9s=
 Mendoza Pava <camilomendoza=2Edev@outlook=2Ecom>
Co-Authored-By: Claude Op=
us 5=2E6 <noreply@anthropic=2Ecom>
Claude-Session: https://claude=2Eai/code=
/session_0194Lx4Qj2w4EgeFxwakRVsr
---
M src/openvpn/proxy=2Ec
1 file change=
d, 32 insertions(+), 6 deletions(-)



  git pull ssh://gerrit=2Eopenvpn=2E=
net:29418/openvpn refs/changes/90/2490/1

diff --git a/src/openvpn/proxy=2E=
c b/src/openvpn/proxy=2Ec
index 437733e=2E=2E2aca49c 100644
--- a/src/openv=
pn/proxy=2Ec
+++ b/src/openvpn/proxy=2Ec
@@ -35,6 +35,7 @@
 #include "proxy=
=2Eh"
 #include "base64=2Eh"
 #include "httpdigest=2Eh"
+#include "options_=
util=2Eh"
 #include "memdbg=2Eh"
 #include "forward=2Eh"
 
@@ -537,6 +538,3=
3 @@
     free(hp);
 }
 
+/**
+ * Parses the status code of an HTTP status =
line, e=2Eg=2E "HTTP/1=2E1 200 OK"=2E
+ *
+ * @param line      the status l=
ine
+ *
+ * @return the status code, or 0 if it does not consist of exactly=
 three digits
+ */
+static int
+parse_http_status(const char *line)
+{
+   =
 const char *whitespace =3D " \t\r\n\v\f";
+    char code[4] =3D { 0 };
+  =
  int status =3D 0;
+
+    /* skip the HTTP version */
+    line +=3D strsp=
n(line, whitespace);
+    line +=3D strcspn(line, whitespace);
+    line +=
=3D strspn(line, whitespace);
+
+    if (strcspn(line, whitespace) =3D=3D s=
izeof(code) - 1)
+    {
+        memcpy(code, line, sizeof(code) - 1);
+   =
     atoi_constrained(code, &status, "HTTP proxy status code", 100, 999, D_=
LINK_ERRORS);
+    }
+    return status;
+}
+
 static bool
 add_proxy_heade=
rs(const struct http_proxy_info *p,
                   socket_descriptor_t =
sd, /* already open to proxy */
@@ -615,7 +643,6 @@
     struct gc_arena gc=
 =3D gc_new();
     char buf[512];
     int status;
-    int nparms;
     b=
ool ret =3D false;
     bool processed =3D false;
     volatile int *signal=
_received =3D &sig_info->signal_received;
@@ -636,7 +663,6 @@
      */
    =
 if (p->auth_method =3D=3D HTTP_AUTH_DIGEST && p->proxy_authenticate)
     =
{
-        nparms =3D 1;
         status =3D 407;
     }
     else
@@ -700,=
11 +726,11 @@
         msg(D_PROXY, "HTTP proxy returned: '%s'", buf);
 
  =
       /* parse return string */
-        nparms =3D sscanf(buf, "%*s %d", =
&status);
+        status =3D parse_http_status(buf);
     }
 
     /* chec=
k for a "407 Proxy Authentication Required" response */
-    while (nparms =
>=3D 1 && status =3D=3D 407)
+    while (status =3D=3D 407)
     {
        =
 msg(D_PROXY, "Proxy requires authentication");
 
@@ -811,7 +837,7 @@
     =
        msg(D_PROXY, "HTTP proxy returned: '%s'", buf);
 
             /* p=
arse return string */
-            nparms =3D sscanf(buf, "%*s %d", &status=
);
+            status =3D parse_http_status(buf);
             processed =
=3D true;
         }
         else if (p->options=2Eauth_retry)
@@ -857,7 +=
883,7 @@
     }
 
     /* check return code, success =3D 200 */
-    if (np=
arms < 1 || status !=3D 200)
+    if (status !=3D 200)
     {
         msg(=
D_LINK_ERRORS, "HTTP proxy returned bad status");
 #if 0

-- 
To view, visi=
t https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2490?usp=3Demail
To unsubscrib=
e, or for help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/s=
ettings?usp=3Demail

Gerrit-MessageType: newchange
Gerrit-Project: openvpn
=
Gerrit-Branch: master
Gerrit-Change-Id: I8cd6ef5d292cef96e2faa45229a7333e20=
155a94
Gerrit-Change-Number: 2490
Gerrit-PatchSet: 1
Gerrit-Owner: Camilo A=
ndr=C3=A9s Mendoza Pava <camilomendoza=2Edev@outlook=2Ecom>
Gerrit-Reviewer=
: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <openv=
pn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-op=
envpn@rfc2549=2Eorg>

--aF90jikVkTQ=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Camilo Andr=C3=A9s Mendoza Pa=
va would like Arne Schwabe to <strong>review</strong> this change=2E
</p><p=
><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2490?usp=3Demail">Vi=
ew Change</a></p><pre class=3D"blocks" style=3D"font-family: monospace,mono=
space; white-space: pre-wrap;">proxy: only accept a complete number as HTTP=
 status code<br><br>The status code in the answer of an HTTP proxy was read=
 with sscanf(),<br>which stops at the first character that does not fit and=
 does not<br>report numbers that are too large=2E &quot;HTTP/1=2E1 200abc&q=
uot; and, with glibc<br>on 64 bit, &quot;HTTP/1=2E1 4294967496&quot; were b=
oth taken as 200, so the<br>connection continued as if the proxy had accept=
ed the CONNECT request=2E<br><br>A status code has exactly three digits (RF=
C 9112, section 4)=2E Require<br>that the second word of the status line ha=
s this length and parse it<br>with atoi_constrained()=2E The words are sepa=
rated by the same<br>characters as before and the reason phrase is still op=
tional=2E<br><br>A proxy that sends other characters directly after the cod=
e, like<br>&quot;200-OK&quot;, is not accepted any more=2E<br><br>Tested wi=
th a small proxy that answers with a chosen status line: 5 of<br>14 checks =
failed before, none with the change=2E Not tested with other<br>proxies=2E<=
br><br>Assisted-by: Claude Code:claude-opus-5-6<br>Change-Id: I8cd6ef5d292c=
ef96e2faa45229a7333e20155a94<br>Signed-off-by: Camilo Andr=C3=A9s Mendoza P=
ava &lt;camilomendoza=2Edev@outlook=2Ecom&gt;<br>Co-Authored-By: Claude Opu=
s 5=2E6 &lt;noreply@anthropic=2Ecom&gt;<br>Claude-Session: https://claude=
=2Eai/code/session_0194Lx4Qj2w4EgeFxwakRVsr<br>---<br>M src/openvpn/proxy=
=2Ec<br>1 file changed, 32 insertions(+), 6 deletions(-)<br><br></pre><pre =
class=3D"blocks" style=3D"font-family: monospace,monospace; white-space: pr=
e-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/9=
0/2490/1</pre><pre style=3D"font-family: monospace,monospace; white-space: =
pre-wrap;"><span>diff --git a/src/openvpn/proxy=2Ec b/src/openvpn/proxy=2Ec=
</span><br><span>index 437733e=2E=2E2aca49c 100644</span><br><span>--- a/sr=
c/openvpn/proxy=2Ec</span><br><span>+++ b/src/openvpn/proxy=2Ec</span><br><=
span>@@ -35,6 +35,7 @@</span><br><span> #include &quot;proxy=2Eh&quot;</spa=
n><br><span> #include &quot;base64=2Eh&quot;</span><br><span> #include &quo=
t;httpdigest=2Eh&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+#include &quot;options_util=2Eh&quot;</span><br><span> #include &quot;me=
mdbg=2Eh&quot;</span><br><span> #include &quot;forward=2Eh&quot;</span><br>=
<span> </span><br><span>@@ -537,6 +538,33 @@</span><br><span>     free(hp);=
</span><br><span> }</span><br><span> </span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+/**</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+ * Parses the status code of an HTTP status line, e=2Eg=2E &quot;HTTP/1=
=2E1 200 OK&quot;=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+ *</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * @param line  =
    the status line</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
 *</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * @return the st=
atus code, or 0 if it does not consist of exactly three digits</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+ */</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+static int</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+parse_http_status(const char *line)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    const char *whitespace =3D &quot; \t\r\n\v\f&quot;;</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    char code[4] =3D { =
0 };</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    int status =
=3D 0;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    /* skip the HTTP version */<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    line +=3D strspn=
(line, whitespace);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    line +=3D strcspn(line, whitespace);</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    line +=3D strspn(line, whitespace);</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    if (strcspn(line, whitespace) =3D=3D sizeof(code)=
 - 1)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+        memcpy(code, line, s=
izeof(code) - 1);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
      atoi_constrained(code, &amp;status, &quot;HTTP proxy status code&quot=
;, 100, 999, D_LINK_ERRORS);</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    r=
eturn status;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span> static=
 bool</span><br><span> add_proxy_headers(const struct http_proxy_info *p,</=
span><br><span>                   socket_descriptor_t sd, /* already open t=
o proxy */</span><br><span>@@ -615,7 +643,6 @@</span><br><span>     struct =
gc_arena gc =3D gc_new();</span><br><span>     char buf[512];</span><br><sp=
an>     int status;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-  =
  int nparms;</span><br><span>     bool ret =3D false;</span><br><span>    =
 bool processed =3D false;</span><br><span>     volatile int *signal_receiv=
ed =3D &amp;sig_info-&gt;signal_received;</span><br><span>@@ -636,7 +663,6 =
@@</span><br><span>      */</span><br><span>     if (p-&gt;auth_method =3D=
=3D HTTP_AUTH_DIGEST &amp;&amp; p-&gt;proxy_authenticate)</span><br><span> =
    {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        nparms =
=3D 1;</span><br><span>         status =3D 407;</span><br><span>     }</spa=
n><br><span>     else</span><br><span>@@ -700,11 +726,11 @@</span><br><span=
>         msg(D_PROXY, &quot;HTTP proxy returned: &#39;%s&#39;&quot;, buf);=
</span><br><span> </span><br><span>         /* parse return string */</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-        nparms =3D sscanf(b=
uf, &quot;%*s %d&quot;, &amp;status);</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+        status =3D parse_http_status(buf);</span><br><spa=
n>     }</span><br><span> </span><br><span>     /* check for a &quot;407 Pr=
oxy Authentication Required&quot; response */</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-    while (nparms &gt;=3D 1 &amp;&amp; status =3D=
=3D 407)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    while (=
status =3D=3D 407)</span><br><span>     {</span><br><span>         msg(D_PR=
OXY, &quot;Proxy requires authentication&quot;);</span><br><span> </span><b=
r><span>@@ -811,7 +837,7 @@</span><br><span>             msg(D_PROXY, &quot=
;HTTP proxy returned: &#39;%s&#39;&quot;, buf);</span><br><span> </span><br=
><span>             /* parse return string */</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-            nparms =3D sscanf(buf, &quot;%*s %d&quo=
t;, &amp;status);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
          status =3D parse_http_status(buf);</span><br><span>             p=
rocessed =3D true;</span><br><span>         }</span><br><span>         else=
 if (p-&gt;options=2Eauth_retry)</span><br><span>@@ -857,7 +883,7 @@</span>=
<br><span>     }</span><br><span> </span><br><span>     /* check return cod=
e, success =3D 200 */</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
    if (nparms &lt; 1 || status !=3D 200)</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    if (status !=3D 200)</span><br><span>     {</span=
><br><span>         msg(D_LINK_ERRORS, &quot;HTTP proxy returned bad status=
&quot;);</span><br><span> #if 0</span><br></pre><p>To view, visit <a href=
=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2490?usp=3Demail">change 249=
0</a>=2E To unsubscribe, or for help writing mail filters, visit <a href=3D=
"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><d=
iv itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope i=
temprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itempr=
op=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2490?usp=3Dem=
ail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<div s=
tyle=3D"display:none"> Gerrit-MessageType: newchange </div>
<div style=3D"d=
isplay:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> G=
errit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: =
I8cd6ef5d292cef96e2faa45229a7333e20155a94 </div>
<div style=3D"display:none=
"> Gerrit-Change-Number: 2490 </div>
<div style=3D"display:none"> Gerrit-Pa=
tchSet: 1 </div>
<div style=3D"display:none"> Gerrit-Owner: Camilo Andr=C3=
=A9s Mendoza Pava &lt;camilomendoza=2Edev@outlook=2Ecom&gt; </div>
<div sty=
le=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=
=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt=
;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:n=
one"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </d=
iv>

</body></html>
--aF90jikVkTQ=--


--===============4038275060979171615==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============4038275060979171615==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============4038275060979171615==--

