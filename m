Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 754AF606A31A
	for <openvpn-devel@archiver.kernel.org>; Fri, 25 Dec 2026 17:56:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=fxYIhoyG;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Js05WGSk;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=RGFSuL6c;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=T82kh7tp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=GUImXGFPBdUWSAgF5qxfE5qHH7T33IV89E7dNAR8q4U=; b=fxYIhoyGtLYSW85ukE1vTHYj/D
	3kkOm3ByUOPqnTAcPbj2mAf5CSpsizw/IT5iApw33ag32lyBSAda3QQltEPZ1jVCTOa//4XFDcudC
	tW+YOW27d4czifX6Wd7VtNA74YROgBMc3WU7QGtan3jubY7hnAzlwqnzFWkIEzZzn9sU=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xh9Wk-000000001XP-2Yn1;
	Fri, 25 Dec 2026 17:56:26 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xh9Wj-000000001XC-0JKw
 for openvpn-devel@lists.sourceforge.net;
 Fri, 25 Dec 2026 17:56:25 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=G8mT//NatZVWU5tuUqhxpdA2wR/AHCgS+XpTPDU79TU=; b=Js05WGSkqxti2vCEttNBeCpT+k
 8GJOKx6pwHGqPOpnCTR6JnpvUKi7T8ASSCy4PuWAMKGXLkZFY0tncXrKjaIcQ+oOpFtyw8FpIAUF7
 zU3RefEdhBsPRkZ0CSLqrSQ3lkpnTo2aaGxYnKeSef6dYCBWjd4BbEvribE/irYAUEio=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=G8mT//NatZVWU5tuUqhxpdA2wR/AHCgS+XpTPDU79TU=; b=RGFSuL6cRy+86TzbhnGgma23ye
 dYGV51pHM3O5/joVcaEvT9t05wguIjSKB8PdAGMvZgKib+efVP0RFaMP+zG5Du+B0wnaGelj1L3cd
 eREmCTMqbwDAV+uLHHFcgjfApLvcLpjq5DDLKfQ8C+usfJFyMch0eRj2AZh0H1xRgNyE=;
Received: from mail-wm1-f43.google.com ([209.85.128.43])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xh9Wf-000000002q4-3uxm for openvpn-devel@lists.sourceforge.net;
 Fri, 25 Dec 2026 17:56:25 +0000
Received: by mail-wm1-f43.google.com with SMTP id
 5b1f17b1804b1-4ba013938d7so31239905e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 25 Dec 2026 09:56:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798221375; x=1798826175; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=G8mT//NatZVWU5tuUqhxpdA2wR/AHCgS+XpTPDU79TU=;
 b=T82kh7tpbIUgqI8t8nAy/u70lO+KXdp2gRRDkcLjCBfHFqV8nfI7j9StGHvi9VMGT0
 ysaPl8t1T+iUxG+4peEryo8wjxpJH0tu1wGFEWgT6XjkpsCf+ZElrmkC0Sg3AJhYzRP9
 tMZQAre0MczuwMvlgxKSwSUhZMYFKYU141QZbV16h6RLGm4sVA8cSiR65QOEDYItMpJr
 I26nDImxlYlD4A75JIDlMcjVjkndsIQqJZ0YOqL5d6opCW4pwnxLnjsfSf9AqecIffUQ
 CAYzp5Qm0DGLWiuWZDhHmed69TfXkiitbgV4R2GCL4YXKNwnb+2yCkpwyxuStbjoOFVo
 1Xbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798221375; x=1798826175;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=G8mT//NatZVWU5tuUqhxpdA2wR/AHCgS+XpTPDU79TU=;
 b=z1b3Aa2ETOGaYN1Q4Tch6XhJL9eq2cPvpbtSQqh/fyUqytbWMgpYZ+CoSL80Q1wZnh
 H3pAf6So1qZrg1Fn2xIBYRCITwdgERA+7kq7YN8ewLH6NdPEj+Y5OVhL0PzP1x/FBSsD
 rVabOUIcDbCeMeWLQcAhf+cptFoAHHSfE0h1BZd9bZT+ATlyxGMT62wmXZP4xPa/k6Rg
 evY/b6NCIcS7AvAhxsARv96MDxK+P6XW+87RTFXl9buxCYgJxCLuIa2dhgESdLFbhYrE
 i/oDlIWL2m4x3Li6AfqrrvYO1QyyGrWykAtXGy3GxifA22PRaEx4Iiz3jwT39+0qr5em
 jV/A==
X-Gm-Message-State: AB4q+uHKAputwBWeErOaofF6SmawDFvYyYecXvxuTMDlrcfE2DW/7m09
 lYWZVM0EoLFaygm2eL/zrUxGsIH1Iw1k4AdDyjFmIGjpZ6bIL0H25aFmFuTIX6UQD+p8fiICCaf
 +io53Up9Bsg98yF4ME0QN7UasyK9eZe+azlHhTREExbz1z+rBZw7YAYdMx2l8xCiqHc1NlX6mYs
 Na9zrUIQ==
X-Gm-Gg: AZFdTZd/oHHBf4vxLgL+fO+CSERp/GkaJfnQsOxnSnmSy9mYmi0MfL05JEVvwd6lAS+
 GhbqPd1CRN5FU5tiSjv2mUwueqGL2sDtbq/Mlw+x90fTVuB7H1WdWLv0Qr21v7UDJF+waAkhMUt
 0XYHHE8Z2BTtYa7XIy0TQ1saXY8wXACEDEVKDDW/97yvgPc5kxmSr5UgvFvHkbdei8tG7yWGMRc
 l1KtFq02KHgPKWzrX52LisJemcjMjsPBeirP2uwKyQUVp4J/6Dx3n9d7DKGzkyc5TxfJL8FhOY6
 pT3XghLLZNox6QSCQqFeNBPusCud1I1wQ+EVx8oYIwwP1ZKpRY4i9VnsGfY50P+23cGUlfBLuAW
 Itt/R0C2Tf/83Yij7uvJuhRc75EfTFyFfT0+ZtsMBphCTBuFTiCZZuBQzxjs55ES06/KWAK1bmY
 ZD//KV8oH4FzOV/Mq9BaN+jEOc+EvV7WTjei1LW6pIKZkx3KgM3iJAsVnsPhd1TxNU6CGjfqDOG
 mp/oMlgIai0EgLKqsFPd/WF64tQOCfr24b3P8PhTx0YrgEWxdXh1FZjFEixa45WwjoG4Ha09KVn
 bhgeRshVEiSueDkhB2zBJ/jR20Em+utf8CJmFjZ1IhB+2iovBvvRuBddTWKj7ZwdW/YwJYvhWrI
 ailsLw4liAIyOmHGg5TtcziChFqRj6r16tOqYOp+Ip5WSx0gtc3AuTOrjZ/O7gQpwuRPkCf9+e7
 +p3HWtpfZxA8jX70F/KtIZnFEScrxhfYLNmvdlmA==
X-Received: by 2002:a05:600c:474a:b0:4bd:c09f:8d95 with SMTP id
 5b1f17b1804b1-4bdcf891592mr219137485e9.8.1798221374944; 
 Fri, 25 Dec 2026 09:56:14 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae2f95dcsm523968665e9.7.2026.12.25.09.56.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Dec 2026 09:56:14 -0800 (PST)
X-Google-Original-From: "Nexory (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 25 Dec 2026 17:56:13 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I738088e6f36e8d0aa455a10f44e9957b1cbee527
X-Gerrit-Change-Number: 2477
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2477?usp=email>
X-Gerrit-Commit: 37b50afdf95cc007d0c5425179e1cdc820c2e050
In-Reply-To: <gerrit.1798191887000.I738088e6f36e8d0aa455a10f44e9957b1cbee527@gerrit.openvpn.net>
References: <gerrit.1798191887000.I738088e6f36e8d0aa455a10f44e9957b1cbee527@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4MTkxODg3MDAwLkk3MzgwODhlNmYzNmU4ZDBhYTQ1NWExMGY0NGU5OTU3YjFjYmVlNTI3QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <3f364eb4b54e419c7ca04643aef1a4c6c989e22f-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xh9Wf-000000002q4-3uxm
Subject: [Openvpn-devel] [L] Change in openvpn[master]: ssl_mbedtls: support
 --tls-ciphersuites
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Nexory \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: NexoryOSS@gmail.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Nexory \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============4492315083028095938=="
X-Spam-Status: No, score=-14.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,
	SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============4492315083028095938==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="eVRusIp2QKo="; charset=UTF-8

--eVRusIp2QKo=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Nexory=2E

Hello Arne S=
chwabe, 

I'd like you to reexamine a change=2E Please visit

    https://g=
errit=2Eopenvpn=2Enet/c/openvpn/+/2477?usp=3Demail

to look at the new patc=
h set (#2)=2E

The following approvals got outdated and were removed:
Build=
-Request+1 by Arne Schwabe, Code-Review-1 by Arne Schwabe


Change subject:=
 ssl_mbedtls: support --tls-ciphersuites
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E

ssl_mbedtls: support --tls-ciphersuites

With =
Mbed TLS, --tls-ciphersuites is ignored with a warning, so a
connection can=
 use a TLS 1=2E3 cipher suite that is not in the list=2E
--tls-cipher repla=
ces the library's list for all TLS versions, so if it
only has TLS 1=2E2 ci=
pher suites, the TLS 1=2E3 handshake fails=2E

Pass both options to the bac=
kend in one call and combine them into the
single list that Mbed TLS uses=
=2E As with OpenSSL, --tls-cipher is now for
TLS 1=2E2 and older and --tls-=
ciphersuites for TLS 1=2E3, and an option that
is not set keeps the default=
s of the library=2E

TLS 1=2E3 cipher suites (TLS1-3-=2E=2E=2E) in --tls-ci=
pher were the only way to
restrict them so far=2E They are now an error tha=
t points to
--tls-ciphersuites, as ignoring them would allow more cipher su=
ites than
configured=2E A list with only unknown cipher suites is an error =
as well,
like with OpenSSL=2E

Add a unit test that covers both backends=2E=


Change-Id: I738088e6f36e8d0aa455a10f44e9957b1cbee527
Signed-off-by: Nexor=
y <St4yl3r30@hotmail=2Ede>
---
M Changes=2Emd
M doc/man-sections/tls-option=
s=2Erst
M src/openvpn/ssl=2Ec
M src/openvpn/ssl_backend=2Eh
M src/openvpn/s=
sl_mbedtls=2Ec
M src/openvpn/ssl_openssl=2Ec
M tests/unit_tests/openvpn/tes=
t_ssl=2Ec
7 files changed, 265 insertions(+), 59 deletions(-)


  git pull =
ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/77/2477/2

diff --g=
it a/Changes=2Emd b/Changes=2Emd
index a2f2a69=2E=2Eeadd0c6 100644
--- a/Ch=
anges=2Emd
+++ b/Changes=2Emd
@@ -57,6 +57,18 @@
   command sources `dns_va=
rs_file`, you can remove that, the variable is no
   longer set=2E
 
+* **`=
--tls-ciphersuites` now works with Mbed TLS**
+
+  OpenVPN built with Mbed =
TLS used to ignore this option with a warning, and
+  `--tls-cipher` applie=
d to all TLS versions=2E As with OpenSSL, `--tls-cipher` is
+  now only use=
d for TLS 1=2E2 and older and `--tls-ciphersuites` for TLS 1=2E3=2E
+
+  If=
 your `--tls-cipher` list contains TLS 1=2E3 cipher suites (`TLS1-3-=2E=2E=
=2E`),
+  OpenVPN now exits with an error=2E Move them to `--tls-ciphersuit=
es`=2E To disable
+  TLS 1=2E2 or TLS 1=2E3, use `--tls-version-min 1=2E3` =
or `--tls-version-max 1=2E2`=2E
+  OpenVPN also exits with an error if Mbed=
 TLS knows none of the cipher suites
+  given to one of these options=2E
+
=
 ## Maintainer-visible changes
 
 - The configure-time option `--enable-deb=
ug` is no longer  available
diff --git a/doc/man-sections/tls-options=2Erst=
 b/doc/man-sections/tls-options=2Erst
index 3aa710c=2E=2Ebb1bbb4 100644
---=
 a/doc/man-sections/tls-options=2Erst
+++ b/doc/man-sections/tls-options=2E=
rst
@@ -461,7 +461,8 @@
   OpenSSL and/or mbed TLS documentation for detail=
s on the cipher list
   interpretation=2E
 
-  For OpenSSL, the ``--tls-cip=
her`` option is used for TLS 1=2E2 and below=2E
+  The ``--tls-cipher`` opt=
ion is used for TLS 1=2E2 and below, see
+  ``--tls-ciphersuites`` for TLS =
1=2E3=2E
 
   Use ``--show-tls`` to see a list of TLS ciphers supported by =
your crypto
   library=2E
@@ -472,8 +473,8 @@
   using OpenSSL=2E
 
 --tls-=
ciphersuites l
-  Same as ``--tls-cipher`` but for TLS 1=2E3 and up=2E mbed=
 TLS has no
-  TLS 1=2E3 support yet and only the ``--tls-cipher`` setting =
is used=2E
+  Same as ``--tls-cipher`` but for TLS 1=2E3 and up=2E The IANA=
 names, e=2Eg=2E
+  :code:`TLS_AES_256_GCM_SHA384`, work with both OpenSSL =
and mbed TLS=2E
 
   The default for ``--tls-ciphersuites`` is to use the c=
rypto library's
   default=2E
diff --git a/src/openvpn/ssl=2Ec b/src/openvp=
n/ssl=2Ec
index 86543e8=2E=2E63981dd 100644
--- a/src/openvpn/ssl=2Ec
+++ b=
/src/openvpn/ssl=2Ec
@@ -555,8 +555,7 @@
     /* Allowable ciphers */
     =
/* Since @SECLEVEL also influences loading of certificates, set the
      *=
 cipher restrictions before loading certificates */
-    tls_ctx_restrict_c=
iphers(new_ctx, options->cipher_list);
-    tls_ctx_restrict_ciphers_tls13(=
new_ctx, options->cipher_list_tls13);
+    tls_ctx_restrict_ciphers(new_ctx=
, options->cipher_list, options->cipher_list_tls13);
 
     /* Set the allo=
w groups/curves for TLS if we want to override them */
     if (options->tl=
s_groups)
diff --git a/src/openvpn/ssl_backend=2Eh b/src/openvpn/ssl_backen=
d=2Eh
index b4604ea=2E=2Ed4a2f57 100644
--- a/src/openvpn/ssl_backend=2Eh
+=
++ b/src/openvpn/ssl_backend=2Eh
@@ -153,24 +153,16 @@
 bool tls_ctx_set_op=
tions(struct tls_root_ctx *ctx, unsigned int ssl_flags);
 
 /**
- * Restric=
t the list of ciphers that can be used within the TLS context for TLS 1=2E2=

- * and below
+ * Restrict the list of ciphers that can be used within the=
 TLS context
  *
- * @param ctx           TLS context to restrict, must be =
valid=2E
- * @param ciphers       String containing : delimited cipher name=
s, or NULL to use
- *                                      sane defaults=2E=

+ * @param ctx            TLS context to restrict, must be valid=2E
+ * @p=
aram ciphers        String containing : delimited cipher names for TLS 1=2E=
2
+ *                       and below, or NULL to use sane defaults=2E
+ * =
@param ciphers_tls13  String containing : delimited cipher names for TLS 1=
=2E3
+ *                       and higher, or NULL to use sane defaults=2E
=
  */
-void tls_ctx_restrict_ciphers(struct tls_root_ctx *ctx, const char *c=
iphers);
-
-/**
- * Restrict the list of ciphers that can be used within th=
e TLS context for TLS 1=2E3
- * and higher
- *
- * @param ctx           TLS=
 context to restrict, must be valid=2E
- * @param ciphers       String cont=
aining : delimited cipher names, or NULL to use
- *                        =
              sane defaults=2E
- */
-void tls_ctx_restrict_ciphers_tls13(st=
ruct tls_root_ctx *ctx, const char *ciphers);
+void tls_ctx_restrict_cipher=
s(struct tls_root_ctx *ctx, const char *ciphers,
+                         =
     const char *ciphers_tls13);
 
 /**
  * Set the TLS certificate profile=
=2E  The profile defines which crypto
diff --git a/src/openvpn/ssl_mbedtls=
=2Ec b/src/openvpn/ssl_mbedtls=2Ec
index b679fb7=2E=2Ed91623d 100644
--- a/=
src/openvpn/ssl_mbedtls=2Ec
+++ b/src/openvpn/ssl_mbedtls=2Ec
@@ -163,6 +16=
3,9 @@
     return true;
 }
 
+/* Prefix of the Mbed TLS names of all TLS 1=
=2E3 cipher suites */
+#define TLS13_CIPHER_PREFIX "TLS1-3-"
+
 static cons=
t char *
 tls_translate_cipher_name(const char *cipher_name)
 {
@@ -184,55 =
+187,134 @@
     return pair->iana_name;
 }
 
-void
-tls_ctx_restrict_ciphe=
rs_tls13(struct tls_root_ctx *ctx, const char *ciphers)
+/**
+ * Translate =
the IANA name of a TLS 1=2E3 cipher suite, e=2Eg=2E TLS_AES_128_GCM_SHA256,=

+ * to the name used by Mbed TLS, e=2Eg=2E TLS1-3-AES-128-GCM-SHA256=2E As=
 in the OpenSSL
+ * backend, the IANA name can also be written with - inste=
ad of _=2E
+ */
+static const char *
+tls_translate_cipher_name_tls13(const=
 char *cipher_name, struct gc_arena *gc)
+{
+    struct buffer name =3D all=
oc_buf_gc(strlen(cipher_name) + sizeof(TLS13_CIPHER_PREFIX), gc);
+
+    if=
 (strprefix(cipher_name, "TLS_") || strprefix(cipher_name, "TLS-"))
+    {
=
+        buf_printf(&name, "%s%s", TLS13_CIPHER_PREFIX, cipher_name + strle=
n("TLS_"));
+    }
+    else
+    {
+        buf_printf(&name, "%s", cipher=
_name);
+    }
+    string_mod(BSTR(&name), CC_ANY, CC_UNDERBAR, '-');
+
+ =
   return BSTR(&name);
+}
+
+/**
+ * Append the cipher suites for one of th=
e options --tls-cipher and
+ * --tls-ciphersuites to a list of Mbed TLS cip=
her suite IDs=2E
+ *
+ * @param list      List to append to, must have enou=
gh space left=2E
+ * @param count     Number of cipher suites already in th=
e list=2E
+ * @param ciphers   Value of the option, or NULL to append the c=
ipher suites that
+ *                  Mbed TLS enables by default=2E
+ * @=
param tls13     true for the TLS 1=2E3 cipher suites (--tls-ciphersuites), =
false
+ *                  for the ones of TLS 1=2E2 and below (--tls-ciphe=
r)=2E
+ *
+ * @return the new number of cipher suites in the list=2E
+ */
+=
static size_t
+append_ciphersuites(int *list, size_t count, const char *cip=
hers, bool tls13)
 {
     if (ciphers =3D=3D NULL)
     {
-        /* Nothi=
ng to do, return without warning message */
-        return;
+        for (=
const int *id =3D mbedtls_ssl_list_ciphersuites(); *id !=3D 0; id++)
+     =
   {
+            if (strprefix(mbedtls_ssl_get_ciphersuite_name(*id), TLS1=
3_CIPHER_PREFIX) =3D=3D tls13)
+            {
+                list[count++=
] =3D *id;
+            }
+        }
+        return count;
     }
 
-    m=
sg(M_WARN,
-        "mbed TLS does not support setting tls-ciphersuites=2E =
"
-        "Ignoring TLS 1=2E3 cipher list: %s",
-        ciphers);
+    co=
nst size_t old_count =3D count;
+    struct gc_arena gc =3D gc_new();
+    =
char *tmp_ciphers =3D string_alloc(ciphers, &gc);
+
+    const char *token;=

+    while ((token =3D strsep(&tmp_ciphers, ":")))
+    {
+        const c=
har *name =3D tls13 ? tls_translate_cipher_name_tls13(token, &gc)
+        =
                         : tls_translate_cipher_name(token);
+        int i=
d =3D mbedtls_ssl_get_ciphersuite_id(name);
+        if (id =3D=3D 0)
+    =
    {
+            msg(M_WARN, "Warning: unknown or unsupported cipher suit=
e specified: %s", token);
+        }
+        else
+        {
+            =
list[count++] =3D id;
+        }
+    }
+    gc_free(&gc);
+
+    if (count=
 =3D=3D old_count)
+    {
+        msg(M_FATAL, "Error: All cipher suites i=
n \"%s\" are invalid or unsupported=2E", ciphers);
+    }
+    return count=
;
 }
 
+/**
+ * Combine the lists from --tls-cipher and --tls-ciphersuites =
into the one list
+ * that Mbed TLS uses for all TLS versions=2E If only on=
e of the options is set, the
+ * list gets the default cipher suites of Mbe=
d TLS in place of the other=2E
+ */
 void
-tls_ctx_restrict_ciphers(struct =
tls_root_ctx *ctx, const char *ciphers)
+tls_ctx_restrict_ciphers(struct tl=
s_root_ctx *ctx, const char *ciphers, const char *ciphers_tls13)
 {
-    ch=
ar *tmp_ciphers, *tmp_ciphers_orig;
+    ASSERT(NULL !=3D ctx);
 
-    if (=
NULL =3D=3D ciphers)
+#if !defined(MBEDTLS_SSL_PROTO_TLS1_3)
+    if (ciphe=
rs_tls13 !=3D NULL)
+    {
+        msg(M_WARN,
+            "This mbed TLS=
 library does not support TLS 1=2E3=2E "
+            "Ignoring TLS 1=2E3 c=
ipher list: %s",
+            ciphers_tls13);
+        ciphers_tls13 =3D NU=
LL;
+    }
+#endif
+
+    if (ciphers =3D=3D NULL && ciphers_tls13 =3D=3D N=
ULL)
     {
         return; /* Nothing to do */
     }
 
-    ASSERT(NULL =
!=3D ctx);
-
-    /* Get number of ciphers */
-    size_t cipher_count =3D =
get_num_elements(ciphers, ':');
-
-    /* Allocate an array for them */
-  =
  ALLOC_ARRAY_CLEAR(ctx->allowed_ciphers, int, cipher_count + 1)
-
-    /* =
Parse allowed ciphers, getting IDs */
-    int i =3D 0;
-    char *lasts =
=3D NULL;
-    tmp_ciphers_orig =3D tmp_ciphers =3D string_alloc(ciphers, N=
ULL);
-
-    const char *token =3D strtok_r(tmp_ciphers, ":", &lasts);
-   =
 while (token)
+    if (ciphers !=3D NULL && strstr(ciphers, TLS13_CIPHER_P=
REFIX))
     {
-        ctx->allowed_ciphers[i] =3D mbedtls_ssl_get_ciphers=
uite_id(tls_translate_cipher_name(token));
-        if (0 !=3D ctx->allowed=
_ciphers[i])
-        {
-            i++;
-        }
-        token =3D str=
tok_r(NULL, ":", &lasts);
+        msg(M_FATAL,
+            "Error: --tls-=
cipher is only for TLS 1=2E2 and older=2E "
+            "Use --tls-ciphers=
uites for the TLS 1=2E3 cipher suites in \"%s\"=2E",
+            ciphers);=

     }
-    free(tmp_ciphers_orig);
+
+    size_t max_count =3D 0;
+    fo=
r (const int *id =3D mbedtls_ssl_list_ciphersuites(); *id !=3D 0; id++)
+  =
  {
+        max_count++;
+    }
+    /* get_num_elements() does not accept=
 an empty list, append_ciphersuites()
+     * reports that error */
+    ma=
x_count +=3D (ciphers && *ciphers) ? get_num_elements(ciphers, ':') : 0;
+ =
   max_count +=3D (ciphers_tls13 && *ciphers_tls13) ? get_num_elements(ciph=
ers_tls13, ':') : 0;
+
+    /* The list must be terminated with 0 */
+    A=
LLOC_ARRAY_CLEAR(ctx->allowed_ciphers, int, max_count + 1)
+
+    size_t co=
unt =3D append_ciphersuites(ctx->allowed_ciphers, 0, ciphers_tls13, true);
=
+    append_ciphersuites(ctx->allowed_ciphers, count, ciphers, false);
 }
 =

 void
@@ -1209,7 +1291,7 @@
 
     tls_ctx_new(&tls_ctx);
     tls_ctx_set=
_cert_profile(&tls_ctx, tls_cert_profile);
-    tls_ctx_restrict_ciphers(&t=
ls_ctx, cipher_list);
+    tls_ctx_restrict_ciphers(&tls_ctx, tls13 ? NULL =
: cipher_list, tls13 ? cipher_list : NULL);
 
     if (tls_ctx=2Eallowed_ci=
phers)
     {
diff --git a/src/openvpn/ssl_openssl=2Ec b/src/openvpn/ssl_op=
enssl=2Ec
index 41ec9c3=2E=2E4b136b0 100644
--- a/src/openvpn/ssl_openssl=
=2Ec
+++ b/src/openvpn/ssl_openssl=2Ec
@@ -393,8 +393,8 @@
     }
 }
 
-voi=
d
-tls_ctx_restrict_ciphers(struct tls_root_ctx *ctx, const char *ciphers)
=
+static void
+tls_ctx_restrict_ciphers_tls12(struct tls_root_ctx *ctx, cons=
t char *ciphers)
 {
     if (ciphers =3D=3D NULL)
     {
@@ -453,7 +453,7 @=
@
     }
 }
 
-void
+static void
 tls_ctx_restrict_ciphers_tls13(struct tls=
_root_ctx *ctx, const char *ciphers)
 {
     if (ciphers =3D=3D NULL)
@@ -4=
75,6 +475,13 @@
 }
 
 void
+tls_ctx_restrict_ciphers(struct tls_root_ctx *c=
tx, const char *ciphers, const char *ciphers_tls13)
+{
+    tls_ctx_restric=
t_ciphers_tls12(ctx, ciphers);
+    tls_ctx_restrict_ciphers_tls13(ctx, cip=
hers_tls13);
+}
+
+void
 tls_ctx_set_cert_profile(struct tls_root_ctx *ctx,=
 const char *profile)
 {
 #if (!defined(LIBRESSL_VERSION_NUMBER) || LIBRESS=
L_VERSION_NUMBER > 0x3060000fL) \
@@ -2583,7 +2590,7 @@
     else
     {
  =
       SSL_CTX_set_max_proto_version(tls_ctx=2Ectx, TLS1_2_VERSION);
-     =
   tls_ctx_restrict_ciphers(&tls_ctx, cipher_list);
+        tls_ctx_restri=
ct_ciphers_tls12(&tls_ctx, cipher_list);
     }
 
     tls_ctx_set_cert_pro=
file(&tls_ctx, tls_cert_profile);
diff --git a/tests/unit_tests/openvpn/tes=
t_ssl=2Ec b/tests/unit_tests/openvpn/test_ssl=2Ec
index 9a28a9d=2E=2E60d5aa=
0 100644
--- a/tests/unit_tests/openvpn/test_ssl=2Ec
+++ b/tests/unit_tests=
/openvpn/test_ssl=2Ec
@@ -265,6 +265,118 @@
 #endif /* HAVE_OPENSSL_STORE *=
/
 }
 
+/* check if a cipher suite, given by its IANA ID, is enabled in the=
 context */
+static bool
+cipher_enabled(const struct tls_root_ctx *ctx, ui=
nt16_t id)
+{
+#if defined(ENABLE_CRYPTO_OPENSSL)
+    STACK_OF(SSL_CIPHER)=
 *ciphers =3D SSL_CTX_get_ciphers(ctx->ctx);
+    for (uint16_t i =3D 0; i =
< sk_SSL_CIPHER_num(ciphers); i++)
+    {
+        if ((SSL_CIPHER_get_id(s=
k_SSL_CIPHER_value(ciphers, i)) & 0xFFFF) =3D=3D id)
+        {
+          =
  return true;
+        }
+    }
+#elif defined(ENABLE_CRYPTO_MBEDTLS)
+   =
 const int *ciphers =3D ctx->allowed_ciphers ? ctx->allowed_ciphers
+      =
                                        : mbedtls_ssl_list_ciphersuites();
=
+    for (; *ciphers !=3D 0; ciphers++)
+    {
+        if (*ciphers =3D=3D=
 id)
+        {
+            return true;
+        }
+    }
+#endif
+    re=
turn false;
+}
+
+/* NOTE: expect_assert_failure does not seem to work with=
 MSVC */
+#ifndef _MSC_VER
+static void
+assert_ciphers_rejected(const char=
 *ciphers, const char *ciphers_tls13)
+{
+    struct tls_root_ctx ctx =3D {=
 0 };
+
+    tls_ctx_new(&ctx);
+    expect_assert_failure(tls_ctx_restrict=
_ciphers(&ctx, ciphers, ciphers_tls13));
+    tls_ctx_free(&ctx);
+}
+#endi=
f
+
+static void
+test_restrict_ciphers(void **state)
+{
+#if defined(ENABL=
E_CRYPTO_MBEDTLS) && !defined(MBEDTLS_SSL_PROTO_TLS1_2)
+    /* The test ne=
eds the TLS 1=2E2 cipher suites */
+    skip();
+#endif
+
+    const uint16=
_t tls12_aes_128 =3D 0xC02F; /* TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256 */
+ =
   const uint16_t tls12_aes_256 =3D 0xC030; /* TLS_ECDHE_RSA_WITH_AES_256_G=
CM_SHA384 */
+    const uint16_t tls13_aes_128 =3D 0x1301; /* TLS_AES_128_G=
CM_SHA256 */
+    const uint16_t tls13_aes_256 =3D 0x1302; /* TLS_AES_256_G=
CM_SHA384 */
+    /* Mbed TLS can be built without TLS 1=2E3 */
+    const =
bool has_tls13 =3D tls_version_max() >=3D TLS_VER_1_3;
+    struct tls_root=
_ctx ctx =3D { 0 };
+
+    /* only --tls-ciphersuites, TLS 1=2E2 keeps its =
default */
+    tls_ctx_new(&ctx);
+    tls_ctx_restrict_ciphers(&ctx, NULL=
, "TLS_AES_256_GCM_SHA384");
+    assert_int_equal(cipher_enabled(&ctx, tls=
13_aes_256), has_tls13);
+    assert_false(cipher_enabled(&ctx, tls13_aes_1=
28));
+    assert_true(cipher_enabled(&ctx, tls12_aes_256));
+    assert_tr=
ue(cipher_enabled(&ctx, tls12_aes_128));
+    tls_ctx_free(&ctx);
+
+    /*=
 only --tls-cipher, TLS 1=2E3 keeps its default */
+    tls_ctx_new(&ctx);
=
+    tls_ctx_restrict_ciphers(&ctx, "TLS-ECDHE-RSA-WITH-AES-256-GCM-SHA384"=
, NULL);
+#ifndef ENABLE_CRYPTO_WOLFSSL
+    /* wolfSSL also disables the T=
LS 1=2E3 cipher suites here */
+    assert_int_equal(cipher_enabled(&ctx, t=
ls13_aes_256), has_tls13);
+    assert_int_equal(cipher_enabled(&ctx, tls13=
_aes_128), has_tls13);
+#endif
+    assert_true(cipher_enabled(&ctx, tls12_=
aes_256));
+    assert_false(cipher_enabled(&ctx, tls12_aes_128));
+    tls=
_ctx_free(&ctx);
+
+    /* both, with an unknown name and with - instead of=
 _ */
+    tls_ctx_new(&ctx);
+    tls_ctx_restrict_ciphers(&ctx, "TLS_UNKN=
OWN:TLS-ECDHE-RSA-WITH-AES-256-GCM-SHA384",
+                             "=
TLS-AES-128-GCM-SHA256");
+    assert_false(cipher_enabled(&ctx, tls13_aes_=
256));
+    assert_int_equal(cipher_enabled(&ctx, tls13_aes_128), has_tls13=
);
+    assert_true(cipher_enabled(&ctx, tls12_aes_256));
+    assert_false=
(cipher_enabled(&ctx, tls12_aes_128));
+    tls_ctx_free(&ctx);
+
+#ifndef =
_MSC_VER
+    assert_ciphers_rejected("TLS_UNKNOWN", NULL);
+    if (has_tl=
s13)
+    {
+        assert_ciphers_rejected(NULL, "TLS_UNKNOWN");
+    }
+=
#if defined(ENABLE_CRYPTO_MBEDTLS)
+    /* TLS 1=2E3 cipher suites belong i=
n --tls-ciphersuites */
+    assert_ciphers_rejected("TLS-ECDHE-RSA-WITH-AE=
S-256-GCM-SHA384:TLS1-3-AES-128-GCM-SHA256", NULL);
+
+    /* An empty list=
 must give an error message and not trigger an ASSERT, which
+     * expect=
_assert_failure would accept as well */
+    const char *empty_list_error =
=3D "Error: All cipher suites in \"\" are invalid or unsupported=2E";
+    =
assert_ciphers_rejected("", NULL);
+    assert_string_equal(mock_msg_buf, e=
mpty_list_error);
+    if (has_tls13)
+    {
+        CLEAR(mock_msg_buf);
=
+        assert_ciphers_rejected(NULL, "");
+        assert_string_equal(mo=
ck_msg_buf, empty_list_error);
+    }
+#endif
+#endif
+}
+
 #if defined(__G=
NUC__) || defined(__clang__)
 #pragma GCC diagnostic push
 #pragma GCC diag=
nostic ignored "-Wsign-conversion"
@@ -1154,6 +1266,7 @@
         cmocka_un=
it_test(crypto_pem_encode_certificate),
         cmocka_unit_test(test_load=
_certificate_and_key),
         cmocka_unit_test(test_load_certificate_and_=
key_uri),
+        cmocka_unit_test(test_restrict_ciphers),
         cmocka=
_unit_test(test_data_channel_roundtrip_aes_128_gcm),
         cmocka_unit_t=
est(test_data_channel_roundtrip_aes_128_gcm_epoch),
         cmocka_unit_te=
st(test_data_channel_roundtrip_aes_192_gcm),

-- 
To view, visit https://ge=
rrit=2Eopenvpn=2Enet/c/openvpn/+/2477?usp=3Demail
To unsubscribe, or for he=
lp writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=
=3Demail

Gerrit-MessageType: newpatchset
Gerrit-Project: openvpn
Gerrit-Br=
anch: master
Gerrit-Change-Id: I738088e6f36e8d0aa455a10f44e9957b1cbee527
Ge=
rrit-Change-Number: 2477
Gerrit-PatchSet: 2
Gerrit-Owner: Nexory <NexoryOSS=
@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Ge=
rrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Att=
ention: Nexory <NexoryOSS@gmail=2Ecom>
Gerrit-Attention: Arne Schwabe <arne=
-openvpn@rfc2549=2Eorg>

--eVRusIp2QKo=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Nexory=2E </p>
<p>Nexory <strong>upload=
ed patch set #2</strong> to this change=2E</p><p><a href=3D"https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2477?usp=3Demail">View Change</a></p><p>The fo=
llowing approvals got outdated and were removed:
Build-Request+1 by Arne Sc=
hwabe, Code-Review-1 by Arne Schwabe</p><pre class=3D"blocks" style=3D"font=
-family: monospace,monospace; white-space: pre-wrap;">ssl_mbedtls: support =
--tls-ciphersuites<br><br>With Mbed TLS, --tls-ciphersuites is ignored with=
 a warning, so a<br>connection can use a TLS 1=2E3 cipher suite that is not=
 in the list=2E<br>--tls-cipher replaces the library&#39;s list for all TLS=
 versions, so if it<br>only has TLS 1=2E2 cipher suites, the TLS 1=2E3 hand=
shake fails=2E<br><br>Pass both options to the backend in one call and comb=
ine them into the<br>single list that Mbed TLS uses=2E As with OpenSSL, --t=
ls-cipher is now for<br>TLS 1=2E2 and older and --tls-ciphersuites for TLS =
1=2E3, and an option that<br>is not set keeps the defaults of the library=
=2E<br><br>TLS 1=2E3 cipher suites (TLS1-3-=2E=2E=2E) in --tls-cipher were =
the only way to<br>restrict them so far=2E They are now an error that point=
s to<br>--tls-ciphersuites, as ignoring them would allow more cipher suites=
 than<br>configured=2E A list with only unknown cipher suites is an error a=
s well,<br>like with OpenSSL=2E<br><br>Add a unit test that covers both bac=
kends=2E<br><br>Change-Id: I738088e6f36e8d0aa455a10f44e9957b1cbee527<br>Sig=
ned-off-by: Nexory &lt;St4yl3r30@hotmail=2Ede&gt;<br>---<br>M Changes=2Emd<=
br>M doc/man-sections/tls-options=2Erst<br>M src/openvpn/ssl=2Ec<br>M src/o=
penvpn/ssl_backend=2Eh<br>M src/openvpn/ssl_mbedtls=2Ec<br>M src/openvpn/ss=
l_openssl=2Ec<br>M tests/unit_tests/openvpn/test_ssl=2Ec<br>7 files changed=
, 265 insertions(+), 59 deletions(-)<br><br></pre><pre class=3D"blocks" sty=
le=3D"font-family: monospace,monospace; white-space: pre-wrap;">git pull ss=
h://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/77/2477/2</pre><pre s=
tyle=3D"font-family: monospace,monospace; white-space: pre-wrap;"><span>dif=
f --git a/Changes=2Emd b/Changes=2Emd</span><br><span>index a2f2a69=2E=2Eea=
dd0c6 100644</span><br><span>--- a/Changes=2Emd</span><br><span>+++ b/Chang=
es=2Emd</span><br><span>@@ -57,6 +57,18 @@</span><br><span>   command sourc=
es `dns_vars_file`, you can remove that, the variable is no</span><br><span=
>   longer set=2E</span><br><span> </span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+* **`--tls-ciphersuites` now works with Mbed TLS**</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+  OpenVPN built with Mbed TLS used to ignore th=
is option with a warning, and</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+  `--tls-cipher` applied to all TLS versions=2E As with OpenSSL, =
`--tls-cipher` is</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
now only used for TLS 1=2E2 and older and `--tls-ciphersuites` for TLS 1=2E=
3=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+  If your `--tls-cipher` list cont=
ains TLS 1=2E3 cipher suites (`TLS1-3-=2E=2E=2E`),</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+  OpenVPN now exits with an error=2E Move th=
em to `--tls-ciphersuites`=2E To disable</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+  TLS 1=2E2 or TLS 1=2E3, use `--tls-version-min 1=2E3=
` or `--tls-version-max 1=2E2`=2E</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+  OpenVPN also exits with an error if Mbed TLS knows none of =
the cipher suites</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
given to one of these options=2E</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+</span><br><span> ## Maintainer-visible changes</span><br><spa=
n> </span><br><span> - The configure-time option `--enable-debug` is no lon=
ger  available</span><br><span>diff --git a/doc/man-sections/tls-options=2E=
rst b/doc/man-sections/tls-options=2Erst</span><br><span>index 3aa710c=2E=
=2Ebb1bbb4 100644</span><br><span>--- a/doc/man-sections/tls-options=2Erst<=
/span><br><span>+++ b/doc/man-sections/tls-options=2Erst</span><br><span>@@=
 -461,7 +461,8 @@</span><br><span>   OpenSSL and/or mbed TLS documentation =
for details on the cipher list</span><br><span>   interpretation=2E</span><=
br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-  For OpenS=
SL, the ``--tls-cipher`` option is used for TLS 1=2E2 and below=2E</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+  The ``--tls-cipher`` optio=
n is used for TLS 1=2E2 and below, see</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+  ``--tls-ciphersuites`` for TLS 1=2E3=2E</span><br><spa=
n> </span><br><span>   Use ``--show-tls`` to see a list of TLS ciphers supp=
orted by your crypto</span><br><span>   library=2E</span><br><span>@@ -472,=
8 +473,8 @@</span><br><span>   using OpenSSL=2E</span><br><span> </span><br=
><span> --tls-ciphersuites l</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-  Same as ``--tls-cipher`` but for TLS 1=2E3 and up=2E mbed TLS has =
no</span><br><span style=3D"color: hsl(0, 100%, 40%);">-  TLS 1=2E3 support=
 yet and only the ``--tls-cipher`` setting is used=2E</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+  Same as ``--tls-cipher`` but for TLS 1=
=2E3 and up=2E The IANA names, e=2Eg=2E</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+  :code:`TLS_AES_256_GCM_SHA384`, work with both OpenSS=
L and mbed TLS=2E</span><br><span> </span><br><span>   The default for ``--=
tls-ciphersuites`` is to use the crypto library&#39;s</span><br><span>   de=
fault=2E</span><br><span>diff --git a/src/openvpn/ssl=2Ec b/src/openvpn/ssl=
=2Ec</span><br><span>index 86543e8=2E=2E63981dd 100644</span><br><span>--- =
a/src/openvpn/ssl=2Ec</span><br><span>+++ b/src/openvpn/ssl=2Ec</span><br><=
span>@@ -555,8 +555,7 @@</span><br><span>     /* Allowable ciphers */</span=
><br><span>     /* Since @SECLEVEL also influences loading of certificates,=
 set the</span><br><span>      * cipher restrictions before loading certifi=
cates */</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    tls_ctx_r=
estrict_ciphers(new_ctx, options-&gt;cipher_list);</span><br><span style=3D=
"color: hsl(0, 100%, 40%);">-    tls_ctx_restrict_ciphers_tls13(new_ctx, op=
tions-&gt;cipher_list_tls13);</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    tls_ctx_restrict_ciphers(new_ctx, options-&gt;cipher_list, op=
tions-&gt;cipher_list_tls13);</span><br><span> </span><br><span>     /* Set=
 the allow groups/curves for TLS if we want to override them */</span><br><=
span>     if (options-&gt;tls_groups)</span><br><span>diff --git a/src/open=
vpn/ssl_backend=2Eh b/src/openvpn/ssl_backend=2Eh</span><br><span>index b46=
04ea=2E=2Ed4a2f57 100644</span><br><span>--- a/src/openvpn/ssl_backend=2Eh<=
/span><br><span>+++ b/src/openvpn/ssl_backend=2Eh</span><br><span>@@ -153,2=
4 +153,16 @@</span><br><span> bool tls_ctx_set_options(struct tls_root_ctx =
*ctx, unsigned int ssl_flags);</span><br><span> </span><br><span> /**</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">- * Restrict the list of cip=
hers that can be used within the TLS context for TLS 1=2E2</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">- * and below</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+ * Restrict the list of ciphers that can be u=
sed within the TLS context</span><br><span>  *</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">- * @param ctx           TLS context to restrict, m=
ust be valid=2E</span><br><span style=3D"color: hsl(0, 100%, 40%);">- * @pa=
ram ciphers       String containing : delimited cipher names, or NULL to us=
e</span><br><span style=3D"color: hsl(0, 100%, 40%);">- *                  =
                    sane defaults=2E</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+ * @param ctx            TLS context to restrict, must be =
valid=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * @param c=
iphers        String containing : delimited cipher names for TLS 1=2E2</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+ *                      =
 and below, or NULL to use sane defaults=2E</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+ * @param ciphers_tls13  String containing : delimi=
ted cipher names for TLS 1=2E3</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+ *                       and higher, or NULL to use sane default=
s=2E</span><br><span>  */</span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-void tls_ctx_restrict_ciphers(struct tls_root_ctx *ctx, const char *cip=
hers);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><spa=
n style=3D"color: hsl(0, 100%, 40%);">-/**</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">- * Restrict the list of ciphers that can be used withi=
n the TLS context for TLS 1=2E3</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">- * and higher</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>- *</span><br><span style=3D"color: hsl(0, 100%, 40%);">- * @param ctx    =
       TLS context to restrict, must be valid=2E</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">- * @param ciphers       String containing : deli=
mited cipher names, or NULL to use</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">- *                                      sane defaults=2E</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">- */</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-void tls_ctx_restrict_ciphers_tls13(struct =
tls_root_ctx *ctx, const char *ciphers);</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+void tls_ctx_restrict_ciphers(struct tls_root_ctx *ctx=
, const char *ciphers,</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+                              const char *ciphers_tls13);</span><br><spa=
n> </span><br><span> /**</span><br><span>  * Set the TLS certificate profil=
e=2E  The profile defines which crypto</span><br><span>diff --git a/src/ope=
nvpn/ssl_mbedtls=2Ec b/src/openvpn/ssl_mbedtls=2Ec</span><br><span>index b6=
79fb7=2E=2Ed91623d 100644</span><br><span>--- a/src/openvpn/ssl_mbedtls=2Ec=
</span><br><span>+++ b/src/openvpn/ssl_mbedtls=2Ec</span><br><span>@@ -163,=
6 +163,9 @@</span><br><span>     return true;</span><br><span> }</span><br>=
<span> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* Prefix of=
 the Mbed TLS names of all TLS 1=2E3 cipher suites */</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+#define TLS13_CIPHER_PREFIX &quot;TLS1-3-=
&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><s=
pan> static const char *</span><br><span> tls_translate_cipher_name(const c=
har *cipher_name)</span><br><span> {</span><br><span>@@ -184,55 +187,134 @@=
</span><br><span>     return pair-&gt;iana_name;</span><br><span> }</span><=
br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-void</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-tls_ctx_restrict_ciphers_tls=
13(struct tls_root_ctx *ctx, const char *ciphers)</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+/**</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+ * Translate the IANA name of a TLS 1=2E3 cipher suite, e=2Eg=
=2E TLS_AES_128_GCM_SHA256,</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+ * to the name used by Mbed TLS, e=2Eg=2E TLS1-3-AES-128-GCM-SHA256=
=2E As in the OpenSSL</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+ * backend, the IANA name can also be written with - instead of _=2E</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+ */</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+static const char *</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+tls_translate_cipher_name_tls13(const ch=
ar *cipher_name, struct gc_arena *gc)</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    struct buffer name =3D alloc_buf_gc(strlen(cipher_name) + sizeof(TLS13_=
CIPHER_PREFIX), gc);</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (strprefix(=
cipher_name, &quot;TLS_&quot;) || strprefix(cipher_name, &quot;TLS-&quot;))=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+        buf_printf(&amp;name, &qu=
ot;%s%s&quot;, TLS13_CIPHER_PREFIX, cipher_name + strlen(&quot;TLS_&quot;))=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    else</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+        buf_printf(&amp;name, &quot;%s&quot;, cipher_na=
me);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    string_mod(BSTR(&amp;name=
), CC_ANY, CC_UNDERBAR, &#39;-&#39;);</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   return BSTR(&amp;name);</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+/**</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+ * Append the cipher suites for one of the opt=
ions --tls-cipher and</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+ * --tls-ciphersuites to a list of Mbed TLS cipher suite IDs=2E</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+ * @param list      List to append to, must ha=
ve enough space left=2E</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+ * @param count     Number of cipher suites already in the list=2E</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+ * @param ciphers   Valu=
e of the option, or NULL to append the cipher suites that</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+ *                  Mbed TLS enables =
by default=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * @pa=
ram tls13     true for the TLS 1=2E3 cipher suites (--tls-ciphersuites), fa=
lse</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *              =
    for the ones of TLS 1=2E2 and below (--tls-cipher)=2E</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+ * @return the new number of cipher suites in the list=
=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ */</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+static size_t</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+append_ciphersuites(int *list, size_t =
count, const char *ciphers, bool tls13)</span><br><span> {</span><br><span>=
     if (ciphers =3D=3D NULL)</span><br><span>     {</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-        /* Nothing to do, return without wa=
rning message */</span><br><span style=3D"color: hsl(0, 100%, 40%);">-     =
   return;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        f=
or (const int *id =3D mbedtls_ssl_list_ciphersuites(); *id !=3D 0; id++)</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+            if (strprefix(mbedtl=
s_ssl_get_ciphersuite_name(*id), TLS13_CIPHER_PREFIX) =3D=3D tls13)</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+            {</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+                list[count++] =3D=
 *id;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            }<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+        return count;</span><b=
r><span>     }</span><br><span> </span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-    msg(M_WARN,</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-        &quot;mbed TLS does not support setting tls-ciphersuites=2E &q=
uot;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        &quot;Ign=
oring TLS 1=2E3 cipher list: %s&quot;,</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-        ciphers);</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    const size_t old_count =3D count;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    struct gc_arena gc =3D gc_new();</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    char *tmp_ciphers =
=3D string_alloc(ciphers, &amp;gc);</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 const char *token;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    while ((token =3D strsep(&amp;tmp_ciphers, &quot;:&quot;)))</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+        const char *name =3D tls13 ? tls_tran=
slate_cipher_name_tls13(token, &amp;gc)</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+                                 : tls_translate_cipher=
_name(token);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
  int id =3D mbedtls_ssl_get_ciphersuite_id(name);</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+        if (id =3D=3D 0)</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+            msg(M_WARN, &quot;Warning: unknown or=
 unsupported cipher suite specified: %s&quot;, token);</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+        else</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+        {</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+            list[count++] =3D id;</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+        }</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  gc_free(&amp;gc);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (count =3D=
=3D old_count)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        msg(M_FATAL=
, &quot;Error: All cipher suites in \&quot;%s\&quot; are invalid or unsuppo=
rted=2E&quot;, ciphers);</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    retur=
n count;</span><br><span> }</span><br><span> </span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+/**</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+ * Combine the lists from --tls-cipher and --tls-ciphersuites int=
o the one list</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * th=
at Mbed TLS uses for all TLS versions=2E If only one of the options is set,=
 the</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * list gets th=
e default cipher suites of Mbed TLS in place of the other=2E</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+ */</span><br><span> void</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-tls_ctx_restrict_ciphers(struc=
t tls_root_ctx *ctx, const char *ciphers)</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+tls_ctx_restrict_ciphers(struct tls_root_ctx *ctx, co=
nst char *ciphers, const char *ciphers_tls13)</span><br><span> {</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-    char *tmp_ciphers, *tmp_ciph=
ers_orig;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    ASSERT=
(NULL !=3D ctx);</span><br><span> </span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-    if (NULL =3D=3D ciphers)</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+#if !defined(MBEDTLS_SSL_PROTO_TLS1_3)</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    if (ciphers_tls13 !=3D NULL)</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+        msg(M_WARN,</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+            &quot;This mbed TLS lib=
rary does not support TLS 1=2E3=2E &quot;</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+            &quot;Ignoring TLS 1=2E3 cipher list: %s&=
quot;,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            c=
iphers_tls13);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
   ciphers_tls13 =3D NULL;</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#endif<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    if (ciphers =3D=3D NULL &amp;&amp; =
ciphers_tls13 =3D=3D NULL)</span><br><span>     {</span><br><span>         =
return; /* Nothing to do */</span><br><span>     }</span><br><span> </span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-    ASSERT(NULL !=3D ctx);</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-    /* Get number of ciphers */</span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-    size_t cipher_count =3D get_n=
um_elements(ciphers, &#39;:&#39;);</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    /* A=
llocate an array for them */</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-    ALLOC_ARRAY_CLEAR(ctx-&gt;allowed_ciphers, int, cipher_count + 1=
)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-    /* Parse allowed ciphers, getting IDs=
 */</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    int i =3D 0;</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-    char *lasts =3D NUL=
L;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    tmp_ciphers_ori=
g =3D tmp_ciphers =3D string_alloc(ciphers, NULL);</span><br><span style=3D=
"color: hsl(0, 100%, 40%);">-</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-    const char *token =3D strtok_r(tmp_ciphers, &quot;:&quot;, &amp=
;lasts);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    while (to=
ken)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (ciphers=
 !=3D NULL &amp;&amp; strstr(ciphers, TLS13_CIPHER_PREFIX))</span><br><span=
>     {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        ctx-&g=
t;allowed_ciphers[i] =3D mbedtls_ssl_get_ciphersuite_id(tls_translate_ciphe=
r_name(token));</span><br><span style=3D"color: hsl(0, 100%, 40%);">-      =
  if (0 !=3D ctx-&gt;allowed_ciphers[i])</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-        {</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-            i++;</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-        }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        to=
ken =3D strtok_r(NULL, &quot;:&quot;, &amp;lasts);</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+        msg(M_FATAL,</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+            &quot;Error: --tls-cipher is =
only for TLS 1=2E2 and older=2E &quot;</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+            &quot;Use --tls-ciphersuites for the TLS 1=
=2E3 cipher suites in \&quot;%s\&quot;=2E&quot;,</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+            ciphers);</span><br><span>     }</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-    free(tmp_ciphers_or=
ig);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    size_t max_count =3D 0;</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    for (const int *id =3D=
 mbedtls_ssl_list_ciphersuites(); *id !=3D 0; id++)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+        max_count++;</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    /* get_num_elements() does not accept an empty list, append_ciph=
ersuites()</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     * re=
ports that error */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    max_count +=3D (ciphers &amp;&amp; *ciphers) ? get_num_elements(ciphers=
, &#39;:&#39;) : 0;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    max_count +=3D (ciphers_tls13 &amp;&amp; *ciphers_tls13) ? get_num_elem=
ents(ciphers_tls13, &#39;:&#39;) : 0;</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   /* The list must be terminated with 0 */</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    ALLOC_ARRAY_CLEAR(ctx-&gt;allowed_ciphers, int,=
 max_count + 1)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    size_t count =3D ap=
pend_ciphersuites(ctx-&gt;allowed_ciphers, 0, ciphers_tls13, true);</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    append_ciphersuites(ctx=
-&gt;allowed_ciphers, count, ciphers, false);</span><br><span> }</span><br>=
<span> </span><br><span> void</span><br><span>@@ -1209,7 +1291,7 @@</span><=
br><span> </span><br><span>     tls_ctx_new(&amp;tls_ctx);</span><br><span>=
     tls_ctx_set_cert_profile(&amp;tls_ctx, tls_cert_profile);</span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">-    tls_ctx_restrict_ciphers(&amp;=
tls_ctx, cipher_list);</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    tls_ctx_restrict_ciphers(&amp;tls_ctx, tls13 ? NULL : cipher_list, t=
ls13 ? cipher_list : NULL);</span><br><span> </span><br><span>     if (tls_=
ctx=2Eallowed_ciphers)</span><br><span>     {</span><br><span>diff --git a/=
src/openvpn/ssl_openssl=2Ec b/src/openvpn/ssl_openssl=2Ec</span><br><span>i=
ndex 41ec9c3=2E=2E4b136b0 100644</span><br><span>--- a/src/openvpn/ssl_open=
ssl=2Ec</span><br><span>+++ b/src/openvpn/ssl_openssl=2Ec</span><br><span>@=
@ -393,8 +393,8 @@</span><br><span>     }</span><br><span> }</span><br><spa=
n> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-void</span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-tls_ctx_restrict_ciphers(struct tls=
_root_ctx *ctx, const char *ciphers)</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+static void</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+tls_ctx_restrict_ciphers_tls12(struct tls_root_ctx *ctx, const cha=
r *ciphers)</span><br><span> {</span><br><span>     if (ciphers =3D=3D NULL=
)</span><br><span>     {</span><br><span>@@ -453,7 +453,7 @@</span><br><spa=
n>     }</span><br><span> }</span><br><span> </span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-void</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+static void</span><br><span> tls_ctx_restrict_ciphers_tls13(struct=
 tls_root_ctx *ctx, const char *ciphers)</span><br><span> {</span><br><span=
>     if (ciphers =3D=3D NULL)</span><br><span>@@ -475,6 +475,13 @@</span><=
br><span> }</span><br><span> </span><br><span> void</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+tls_ctx_restrict_ciphers(struct tls_root_=
ctx *ctx, const char *ciphers, const char *ciphers_tls13)</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    tls_ctx_restrict_ciphers_tls12(ctx, ciphers);</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    tls_ctx_restrict_ciph=
ers_tls13(ctx, ciphers_tls13);</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+void</span><br><span> tls_=
ctx_set_cert_profile(struct tls_root_ctx *ctx, const char *profile)</span><=
br><span> {</span><br><span> #if (!defined(LIBRESSL_VERSION_NUMBER) || LIBR=
ESSL_VERSION_NUMBER &gt; 0x3060000fL) \</span><br><span>@@ -2583,7 +2590,7 =
@@</span><br><span>     else</span><br><span>     {</span><br><span>       =
  SSL_CTX_set_max_proto_version(tls_ctx=2Ectx, TLS1_2_VERSION);</span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-        tls_ctx_restrict_ciphers(=
&amp;tls_ctx, cipher_list);</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+        tls_ctx_restrict_ciphers_tls12(&amp;tls_ctx, cipher_list);<=
/span><br><span>     }</span><br><span> </span><br><span>     tls_ctx_set_c=
ert_profile(&amp;tls_ctx, tls_cert_profile);</span><br><span>diff --git a/t=
ests/unit_tests/openvpn/test_ssl=2Ec b/tests/unit_tests/openvpn/test_ssl=2E=
c</span><br><span>index 9a28a9d=2E=2E60d5aa0 100644</span><br><span>--- a/t=
ests/unit_tests/openvpn/test_ssl=2Ec</span><br><span>+++ b/tests/unit_tests=
/openvpn/test_ssl=2Ec</span><br><span>@@ -265,6 +265,118 @@</span><br><span=
> #endif /* HAVE_OPENSSL_STORE */</span><br><span> }</span><br><span> </spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+/* check if a cipher sui=
te, given by its IANA ID, is enabled in the context */</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+static bool</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+cipher_enabled(const struct tls_root_ctx *ctx, u=
int16_t id)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+#if defined(ENABLE_CRYPTO_=
OPENSSL)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    STACK_O=
F(SSL_CIPHER) *ciphers =3D SSL_CTX_get_ciphers(ctx-&gt;ctx);</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    for (uint16_t i =3D 0; i &lt; =
sk_SSL_CIPHER_num(ciphers); i++)</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
       if ((SSL_CIPHER_get_id(sk_SSL_CIPHER_value(ciphers, i)) &amp; 0xFFFF=
) =3D=3D id)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
 {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            retur=
n true;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+#elif defined(ENABLE_CRYPTO_MBEDTLS)=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    const int *ciph=
ers =3D ctx-&gt;allowed_ciphers ? ctx-&gt;allowed_ciphers</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+                                     =
         : mbedtls_ssl_list_ciphersuites();</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    for (; *ciphers !=3D 0; ciphers++)</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+        if (*ciphers =3D=3D id)</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+            return true;</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+#endif</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   return false;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+/* NOTE: expect_assert_failure does not =
seem to work with MSVC */</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+#ifndef _MSC_VER</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+static void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+asser=
t_ciphers_rejected(const char *ciphers, const char *ciphers_tls13)</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    struct tls_root_ctx ctx =3D { 0 };</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    tls_ctx_new(&amp;ctx);</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    expect_assert_failure(tls_ctx_restr=
ict_ciphers(&amp;ctx, ciphers, ciphers_tls13));</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    tls_ctx_free(&amp;ctx);</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+#endif</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static void</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+test_restrict_ciphers(=
void **state)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+#if defined(ENABLE_CRYPT=
O_MBEDTLS) &amp;&amp; !defined(MBEDTLS_SSL_PROTO_TLS1_2)</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    /* The test needs the TLS 1=2E2 ci=
pher suites */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    s=
kip();</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#endif</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    const uint16_t tls12_aes_128 =3D 0xC02F; =
/* TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256 */</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    const uint16_t tls12_aes_256 =3D 0xC030; /* TLS=
_ECDHE_RSA_WITH_AES_256_GCM_SHA384 */</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    const uint16_t tls13_aes_128 =3D 0x1301; /* TLS_AES_1=
28_GCM_SHA256 */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 const uint16_t tls13_aes_256 =3D 0x1302; /* TLS_AES_256_GCM_SHA384 */</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* Mbed TLS can be b=
uilt without TLS 1=2E3 */</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    const bool has_tls13 =3D tls_version_max() &gt;=3D TLS_VER_1_3;</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct tls_root_c=
tx ctx =3D { 0 };</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* only --tls-cip=
hersuites, TLS 1=2E2 keeps its default */</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    tls_ctx_new(&amp;ctx);</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    tls_ctx_restrict_ciphers(&amp;ctx, NULL, &=
quot;TLS_AES_256_GCM_SHA384&quot;);</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    assert_int_equal(cipher_enabled(&amp;ctx, tls13_aes_256=
), has_tls13);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    a=
ssert_false(cipher_enabled(&amp;ctx, tls13_aes_128));</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    assert_true(cipher_enabled(&amp;ctx, =
tls12_aes_256));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 assert_true(cipher_enabled(&amp;ctx, tls12_aes_128));</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    tls_ctx_free(&amp;ctx);</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    /* only --tls-cipher, TLS 1=2E3 keeps its defau=
lt */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    tls_ctx_ne=
w(&amp;ctx);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    tls=
_ctx_restrict_ciphers(&amp;ctx, &quot;TLS-ECDHE-RSA-WITH-AES-256-GCM-SHA384=
&quot;, NULL);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#ifnd=
ef ENABLE_CRYPTO_WOLFSSL</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    /* wolfSSL also disables the TLS 1=2E3 cipher suites here */</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(ciph=
er_enabled(&amp;ctx, tls13_aes_256), has_tls13);</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    assert_int_equal(cipher_enabled(&amp;ctx, =
tls13_aes_128), has_tls13);</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+#endif</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    a=
ssert_true(cipher_enabled(&amp;ctx, tls12_aes_256));</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    assert_false(cipher_enabled(&amp;ctx,=
 tls12_aes_128));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  tls_ctx_free(&amp;ctx);</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* both, =
with an unknown name and with - instead of _ */</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    tls_ctx_new(&amp;ctx);</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    tls_ctx_restrict_ciphers(&amp;ctx, &=
quot;TLS_UNKNOWN:TLS-ECDHE-RSA-WITH-AES-256-GCM-SHA384&quot;,</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+                             &quo=
t;TLS-AES-128-GCM-SHA256&quot;);</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    assert_false(cipher_enabled(&amp;ctx, tls13_aes_256));</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(ci=
pher_enabled(&amp;ctx, tls13_aes_128), has_tls13);</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    assert_true(cipher_enabled(&amp;ctx, tls=
12_aes_256));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    as=
sert_false(cipher_enabled(&amp;ctx, tls12_aes_128));</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    tls_ctx_free(&amp;ctx);</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+#ifndef _MSC_VER</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    assert_ciphers_rejected(&quot;TLS_UNKNOWN&quot;, NU=
LL);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (has_tls=
13)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+        assert_ciphers_rejecte=
d(NULL, &quot;TLS_UNKNOWN&quot;);</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
#if defined(ENABLE_CRYPTO_MBEDTLS)</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    /* TLS 1=2E3 cipher suites belong in --tls-ciphersuites =
*/</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_cipher=
s_rejected(&quot;TLS-ECDHE-RSA-WITH-AES-256-GCM-SHA384:TLS1-3-AES-128-GCM-S=
HA256&quot;, NULL);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* An empty lis=
t must give an error message and not trigger an ASSERT, which</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+     * expect_assert_failure woul=
d accept as well */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    const char *empty_list_error =3D &quot;Error: All cipher suites in \&qu=
ot;\&quot; are invalid or unsupported=2E&quot;;</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    assert_ciphers_rejected(&quot;&quot;, NULL)=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_string_=
equal(mock_msg_buf, empty_list_error);</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    if (has_tls13)</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+        CLEAR(mock_msg_buf);</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+        assert_ciphers_rejected(NULL, &quot;&quot;);</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+        assert_string_equal(m=
ock_msg_buf, empty_list_error);</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#e=
ndif</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#endif</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+</span><br><span> #if defined(__GNUC__) || def=
ined(__clang__)</span><br><span> #pragma GCC diagnostic push</span><br><spa=
n> #pragma GCC diagnostic ignored &quot;-Wsign-conversion&quot;</span><br><=
span>@@ -1154,6 +1266,7 @@</span><br><span>         cmocka_unit_test(crypto=
_pem_encode_certificate),</span><br><span>         cmocka_unit_test(test_lo=
ad_certificate_and_key),</span><br><span>         cmocka_unit_test(test_loa=
d_certificate_and_key_uri),</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+        cmocka_unit_test(test_restrict_ciphers),</span><br><span>  =
       cmocka_unit_test(test_data_channel_roundtrip_aes_128_gcm),</span><br=
><span>         cmocka_unit_test(test_data_channel_roundtrip_aes_128_gcm_ep=
och),</span><br><span>         cmocka_unit_test(test_data_channel_roundtrip=
_aes_192_gcm),</span><br></pre><p>To view, visit <a href=3D"https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2477?usp=3Demail">change 2477</a>=2E To unsubs=
cribe, or for help writing mail filters, visit <a href=3D"https://gerrit=2E=
openvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemt=
ype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action"=
 itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D=
"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2477?usp=3Demail"/><meta itempr=
op=3D"name" content=3D"View Change"/></div></div>

<div style=3D"display:no=
ne"> Gerrit-MessageType: newpatchset </div>
<div style=3D"display:none"> Ge=
rrit-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: ma=
ster </div>
<div style=3D"display:none"> Gerrit-Change-Id: I738088e6f36e8d0=
aa455a10f44e9957b1cbee527 </div>
<div style=3D"display:none"> Gerrit-Change=
-Number: 2477 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 2 </div>=

<div style=3D"display:none"> Gerrit-Owner: Nexory &lt;NexoryOSS@gmail=2Eco=
m&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt=
;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-=
CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<d=
iv style=3D"display:none"> Gerrit-Attention: Nexory &lt;NexoryOSS@gmail=2Ec=
om&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &=
lt;arne-openvpn@rfc2549=2Eorg&gt; </div>

</body></html>
--eVRusIp2QKo=--


--===============4492315083028095938==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============4492315083028095938==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============4492315083028095938==--

