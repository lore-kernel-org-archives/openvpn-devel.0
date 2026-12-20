Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE357606A31A
	for <openvpn-devel@archiver.kernel.org>; Sun, 20 Dec 2026 17:13:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=lZZ4/U6E;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=aVExn4oE;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=O5pGZzxU;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=dXHhN8nz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+gxyS7IIy5dFr2DhXl/QehMV0j0HpOfC7M1ixPe7D8Q=; b=lZZ4/U6Es1xxqeufdgKZJhbsjp
	pyqwUmNN52eT0Lg0bxjO9iAgX+L0toVdudQhV1gP2lxz9t50nVYnSzYYAEbGN6N4OjNAQgL+X8F4z
	vRdz4QZmvOmo9jd2uNniy/ZDUtCF0Zun2q5/qOtn9iAwJYNw9oHBTditXoTKUS3O7H8g=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xfKTG-000000004dM-1goq;
	Sun, 20 Dec 2026 17:13:18 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xfKTF-000000004dF-0GxY
 for openvpn-devel@lists.sourceforge.net;
 Sun, 20 Dec 2026 17:13:17 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=a1edbyMRLAPHrrTZBD58/NW3DI14K6c8rV7VdFCN81Y=; b=aVExn4oEVXm3nKwWbCq8ESXWl2
 CKX+xwCGQY5meDaumBf+0bjXIjLIeVri2Ir/R5QhKdoLryPQgXkV+s/2p58+ado3M2wsBI8EQ1jjg
 EIdlyuGX1dvS71oxp60pvs80alPYKRfhWG4y0xUa2vWNuNXNpYrGJdJW1jnunfPXY7W8=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=a1edbyMRLAPHrrTZBD58/NW3DI14K6c8rV7VdFCN81Y=; b=O5pGZzxU3GxCdpOhaSYEJCuDR3
 38PMoTtHM8vMixrLj5+dQb7IVrHkSxngpjpac/hAixP4XGwXYRN3Ww9iEqt8aSiGa4pGeG4iOTaD4
 992ZG/TB4d5uNj5LK6EX4D/qS9C4kQ4GbI8syAA2d+z5lGGuwtjQVXFLpEq7MAjcEutU=;
Received: from mail-wm1-f48.google.com ([209.85.128.48])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xfKTD-0000000016X-2LSc for openvpn-devel@lists.sourceforge.net;
 Sun, 20 Dec 2026 17:13:16 +0000
Received: by mail-wm1-f48.google.com with SMTP id
 5b1f17b1804b1-4bd88ecdb6cso30256765e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Sun, 20 Dec 2026 09:13:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797786789; x=1798391589; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=a1edbyMRLAPHrrTZBD58/NW3DI14K6c8rV7VdFCN81Y=;
 b=dXHhN8nzZbXeXktgi5cpgDtNYqPo7/VL9q9knphnOISoS/Ae73vdWXpQd0fD+slORF
 MEOL2bMkR8adcfGX1tAGk8pt2Q35S6Srk424+me2bCkd4FHlIhbE19KQpsRwjSx76rj1
 6ArqyI4B/+c8dinnSIoW1JFWQAYXpj8Grf0Wmx9ux/PJwCtF/tZMDSBXgO1+v613qsrH
 3TVKzwCqlRPboJc64Nut1blHQ8oFDTgXldfKRNcAxa9fXubPLrwG5L2eNguN8t126SiQ
 jT36/5R9+rD72m/r58IUl0ueaS+Q0jdPIcHt12CpdbW9ereuWVREbXhCC4IG/jWYR7Z3
 /tMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797786789; x=1798391589;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=a1edbyMRLAPHrrTZBD58/NW3DI14K6c8rV7VdFCN81Y=;
 b=nqBEf4CnBlH7jEoYSR3fG/2RMLWgu+TJjp2yAFElGU5FmwRCvkyJ0Fb9MKFd/LlcAM
 KHsc0JioJJSNPM2s32f21T3Gzu+kv5AiW5YpZG5PZK/AEBgING66ofA4SiDKuqWPLN21
 d/tCXxdjYldxbi14x7cBJilt5r17ItWpi9zRWE0ObkgP6cxpCI91XtNIWX4m0jU46BsG
 IRAriwwy8/0TAHDtEVXzNOWQcnZWncIjqQTGryprn7rhZhCd52+0yyQerjeTjj2UD547
 TU67f0HDVLRepj0S+Vb7ICSfW4OWZT/1ecQTdtv2edtBaWNmzKnzBSB5Y5pecibQOh6j
 iSIQ==
X-Gm-Message-State: AB4q+uF9GMizGlYvtBCXwVyDIVeMF0d76En+koKX1OU7QJc7kCGwX+/W
 lQBH1BZwUk/PTVoSJkM/dv7aEUSSjRkP3x5p+f4wMNGCWhCUQgCuPTEWY2jL8E8rWxeULs3my1k
 N/Beu58m42MWFw/nyODXXIBvl2Wx++GVbFFoLk8WJXB9QoHK31d9sYFbqBmFJtnS4QoAQZ78x5K
 rgoqyRdA==
X-Gm-Gg: AZFdTZcOxIoFQyRwmAy8Nlust6tgukeXC0QZ2PCC9EJiIYgkRjxanKlbVj2gS7tDXCI
 5nv1xS3EJpCdixiuNydJ5PDF5ZVtWDKDW1wEGezSJ4//OhqS3ZIEFfUP1Slp8NpbEIYKfYxpgoA
 8yYniSqR5Uvtdmpps0pP1mTmOoQrhaUS5IuxfSCOGzzyoV+MmbgP8wlO1fRG+4DAa3Bwx7xT/5w
 FWWaUpy3PLbgMI2Pq7Zk9UwS+4zMEy0l1VgOkHU38lkN8rNZSE4X2JirtfM6cZK272QjOhdUb9t
 vYgpy/Wvn4tZyTPTYJP/vThyqykurbr5BTpnEVQn8MrVGpn/NpbrU6ABudQ0aqozPuXIYV1oBhr
 0DJqpCaCNq8xZICNKJ18e9gMwSY25wMFR+TZmZL5helxjXoc+PZy9V0YW1WktWaybL0zCjI6Z55
 Gv3kS83n91VtGugWgQOwd5vsCaX/DPzcXYHOdncOv9/Bvz1Grdj+jyfPlCDNnwG5tqKXGtmlKjP
 aVbKEBETd1MRynFu+D3fYrrI7W4bDwOO+5Yi1sD+tg5A/MrXhXS5GLNvSCwGZ4kaSp4jLPnoogD
 LOcG96czdt+TN1anNgxnK3axQaCHs+pV9EVHUuVYj+cuyrGzICXFO7NCzDx+DCgjm1AyxMxFim6
 zx+V73Qy5V7oxONuODjcddAzzYsWIWkBtZzdDbg7qJ1xZJlOJJFLP9srEv7/rCj4WRbq3wGm4mG
 XDiOu1rcpni1VH+Eabe6HsyKhPIe6/CzUKcymthQ==
X-Received: by 2002:a05:600c:3485:b0:4bd:9511:486f with SMTP id
 5b1f17b1804b1-4bdb2545b2fmr77428525e9.9.1797786788788; 
 Sun, 20 Dec 2026 09:13:08 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb0dd40a5sm117259095e9.1.2026.12.20.09.13.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 09:13:08 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sun, 20 Dec 2026 17:13:07 +0000
To: Hansaem Wi <hansaemw@gmail.com>, Max Fillinger <max@max-fillinger.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I4acfbc56e62b741c0db77a3aee062c321a4d8a18
X-Gerrit-Change-Number: 2441
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2441?usp=email>
X-Gerrit-Commit: 81900f5cbe11752fcf949583ad97e40c177f3804
In-Reply-To: <gerrit.1797392035000.I4acfbc56e62b741c0db77a3aee062c321a4d8a18@gerrit.openvpn.net>
References: <gerrit.1797392035000.I4acfbc56e62b741c0db77a3aee062c321a4d8a18@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3MzkyMDM1MDAwLkk0YWNmYmM1NmU2MmI3NDFjMGRiNzdhM2FlZTA2MmMzMjFhNGQ4YTE4QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <5dbdb155c46debd5259e1e579a7368788d438726-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xfKTD-0000000016X-2LSc
Subject: [Openvpn-devel] [M] Change in openvpn[master]: Escape control
 characters in the OpenSSL certificate subject again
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
 openvpn-devel@lists.sourceforge.net, max@max-fillinger.net, hansaemw@gmail.com
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============7322559545253623277=="
X-Spam-Status: No, score=-14.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7322559545253623277==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="roPsvGydEAo="; charset=UTF-8

--roPsvGydEAo=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has uploaded a new patch set (#2) to the change originally cre=
ated by Hansaem Wi=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2441?usp=
=3Demail )

The following approvals got outdated and were removed:
Build-Re=
quest+1 by Gert Doering, Code-Review+2 by Max Fillinger


Change subject: E=
scape control characters in the OpenSSL certificate subject again
=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

Escape control charact=
ers in the OpenSSL certificate subject again

Commit 22a24132 ("Check for \=
0 and RFC 2253 chars in cert subjects")
dropped ASN1_STRFLGS_ESC_CTRL from =
x509_get_subject() so that embedded
null bytes reach the new check instead =
of being printed as \00=2E As a
side effect, other control characters are n=
o longer escaped either: a
CR or LF in the subject of a certificate present=
ed during the TLS
handshake now goes verbatim into the "VERIFY ERROR: =2E=
=2E=2E subject=3D" log
line and to the management interface (>LOG:), where =
it starts a new
line=2E

The backports of that fix to release/2=2E7 (cf4384=
ee) and release/2=2E6
(e47a507c) avoid this by printing the subject twice: =
once without
ESC_CTRL to look for null bytes, and then with ESC_CTRL for th=
e result=2E
Do the same on master, keeping ASN1_STRFLGS_ESC_2253 in both pa=
sses=2E

Mbed TLS (4=2E0 and later) escapes control characters in
mbedtls_x=
509_dn_gets() in the same \XX form, so the new unit test
expects the same s=
ubject string from both backends=2E

Assisted-by: Claude Code:claude-opus-5=
-5
Change-Id: I4acfbc56e62b741c0db77a3aee062c321a4d8a18
Signed-off-by: Hans=
aem Wi <hansaemw@gmail=2Ecom>
Acked-by: Max Fillinger <max@max-fillinger=2E=
net>
Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2441
Message-Id=
: <20261220130559=2E29314-1-gert@greenie=2Emuc=2Ede>
URL: https://www=2Emai=
l-archive=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/msg42823=2Ehtml
Sig=
ned-off-by: Gert Doering <gert@greenie=2Emuc=2Ede>
---
M src/openvpn/ssl_ve=
rify_openssl=2Ec
M tests/unit_tests/openvpn/test_ssl=2Ec
2 files changed, 5=
5 insertions(+), 0 deletions(-)


  git pull ssh://gerrit=2Eopenvpn=2Enet:2=
9418/openvpn refs/changes/41/2441/2

diff --git a/src/openvpn/ssl_verify_op=
enssl=2Ec b/src/openvpn/ssl_verify_openssl=2Ec
index d8db59e=2E=2E14d49b1 1=
00644
--- a/src/openvpn/ssl_verify_openssl=2Ec
+++ b/src/openvpn/ssl_verify=
_openssl=2Ec
@@ -428,6 +428,7 @@
         goto err;
     }
 
+    /* Get th=
e subject with unescaped control characters so that we can check for null b=
ytes=2E */
     X509_NAME_print_ex(subject_bio, X509_get_subject_name(cert)=
, 0,
                        XN_FLAG_SEP_CPLUS_SPC | XN_FLAG_FN_SN | ASN1_S=
TRFLGS_ESC_2253 | ASN1_STRFLGS_UTF8_CONVERT);
 
@@ -448,6 +449,22 @@
      =
   }
     }
 
+    /* Now output the subject with escaped control character=
s, so that a CR or
+     * LF in the peer's certificate cannot start a new =
line in the log or on
+     * the management interface=2E */
+    if (BIO_r=
eset(subject_bio) !=3D 1)
+    {
+        goto err;
+    }
+    X509_NAME_p=
rint_ex(subject_bio, X509_get_subject_name(cert), 0,
+                     =
  XN_FLAG_SEP_CPLUS_SPC | XN_FLAG_FN_SN | ASN1_STRFLGS_ESC_2253 | ASN1_STRF=
LGS_UTF8_CONVERT
+                           | ASN1_STRFLGS_ESC_CTRL);
+   =
 if (BIO_eof(subject_bio))
+    {
+        goto err;
+    }
+    BIO_get_me=
m_ptr(subject_bio, &subject_mem);
+
     subject =3D gc_malloc(subject_mem-=
>length + 1, false, gc);
 
     memcpy(subject, subject_mem->data, subject_=
mem->length);
diff --git a/tests/unit_tests/openvpn/test_ssl=2Ec b/tests/un=
it_tests/openvpn/test_ssl=2Ec
index 85b8d12=2E=2E9a28a9d 100644
--- a/tests=
/unit_tests/openvpn/test_ssl=2Ec
+++ b/tests/unit_tests/openvpn/test_ssl=2E=
c
@@ -1045,6 +1045,43 @@
     free_certificate(cert);
 }
 
+/* Cert with CN=
=3D"line1\r\nline2"=2E
+ *
+ * Generated with the same Python script as abo=
ve, with
+ *
+ * name =3D "line1\r\nline2"
+ * distinguished_name =3D x509=
=2EName([x509=2ENameAttribute(NameOID=2ECOMMON_NAME, name)])
+ */
+static c=
onst char *cert_with_ctrl_chars =3D
+    "-----BEGIN CERTIFICATE-----\n"
+ =
   "MIIBaTCB8aADAgECAhQ0J9I8m3Up5hVigcwCBnIGAJ/i/jAKBggqhkjOPQQDAjAX\n"
+  =
  "MRUwEwYDVQQDDAxsaW5lMQ0KbGluZTIwHhcNMjYxMjE2MDMzMTQ4WhcNMzYxMjEz\n"
+   =
 "MDMzMTQ4WjAXMRUwEwYDVQQDDAxsaW5lMQ0KbGluZTIwdjAQBgcqhkjOPQIBBgUr\n"
+    =
"gQQAIgNiAARL28LY3DUId2JniVjYBWjbi1ejAGiBKjJbqHrFFVFwS+mZh4JUa1Of\n"
+    "=
iZZBWyPylHo9TxdH1S64WnUENtf/Ju07GsVqJDEphRcMOjQxH0h6IwUyGi5X661F\n"
+    "N=
ZLS52RAM8MwCgYIKoZIzj0EAwIDZwAwZAIwYx+HZl9dbrr/x7YQe9knb2fui8FI\n"
+    "J/=
Apshzq0iQfNi3avCPGaRPMkDLfOrpyvvuNAjAryeE1VObHceLXjXf7PiGLHJOk\n"
+    "uJP=
BD+qjU+vkhHFHAkaQE81hZJrVTYC/Fvqumtk=3D\n"
+    "-----END CERTIFICATE-----\=
n";
+
+void
+ssl_test_escape_ctrl_chars_in_subject(void **state)
+{
+    op=
envpn_x509_cert_t *cert =3D get_certificate(cert_with_ctrl_chars);
+    str=
uct gc_arena gc =3D gc_new();
+
+    char *subject =3D x509_get_subject(cer=
t, &gc);
+    assert_non_null(subject);
+
+    /* The subject ends up in th=
e log and on the management interface, so a
+     * CR or LF from the peer'=
s certificate must not reach them unescaped=2E
+     * OpenSSL and Mbed TLS=
 both escape control characters as \XX=2E */
+    assert_string_equal(subje=
ct, "CN=3Dline1\\0D\\0Aline2");
+
+    gc_free(&gc);
+    free_certificate(=
cert);
+}
+
 void
 ssl_test_extract_peer_info(void **state)
 {
@@ -1135,6 +=
1172,7 @@
         cmocka_unit_test(ssl_test_extract_last_matching_field),
=
         cmocka_unit_test(ssl_test_reject_null_in_cert_subject),
         c=
mocka_unit_test(ssl_test_escape_rfc_2253_chars_in_subject),
+        cmocka=
_unit_test(ssl_test_escape_ctrl_chars_in_subject),
         cmocka_unit_tes=
t(ssl_test_extract_peer_info),
         cmocka_unit_test(test_acc_parse_cli=
ent_messages),
         cmocka_unit_test(test_parse_acc_parameters),

-- 
T=
o view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2441?usp=3Demail
T=
o unsubscribe, or for help writing mail filters, visit https://gerrit=2Eope=
nvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: newpatchset
Gerrit-Pro=
ject: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I4acfbc56e62b741c0db7=
7a3aee062c321a4d8a18
Gerrit-Change-Number: 2441
Gerrit-PatchSet: 2
Gerrit-O=
wner: Hansaem Wi <hansaemw@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne=
-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Gert Doering <gert@greenie=2Emuc=
=2Ede>
Gerrit-Reviewer: Max Fillinger <max@max-fillinger=2Enet>
Gerrit-CC: =
openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>

--roPsvGydEAo=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>uploaded patch set #2</strong> to the change originally created by Hans=
aem Wi=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2441?=
usp=3Demail">View Change</a></p><p>The following approvals got outdated and=
 were removed:
Build-Request+1 by Gert Doering, Code-Review+2 by Max Fillin=
ger</p><pre class=3D"blocks" style=3D"font-family: monospace,monospace; whi=
te-space: pre-wrap;">Escape control characters in the OpenSSL certificate s=
ubject again<br><br>Commit 22a24132 (&quot;Check for \0 and RFC 2253 chars =
in cert subjects&quot;)<br>dropped ASN1_STRFLGS_ESC_CTRL from x509_get_subj=
ect() so that embedded<br>null bytes reach the new check instead of being p=
rinted as \00=2E As a<br>side effect, other control characters are no longe=
r escaped either: a<br>CR or LF in the subject of a certificate presented d=
uring the TLS<br>handshake now goes verbatim into the &quot;VERIFY ERROR: =
=2E=2E=2E subject=3D&quot; log<br>line and to the management interface (&gt=
;LOG:), where it starts a new<br>line=2E<br><br>The backports of that fix t=
o release/2=2E7 (cf4384ee) and release/2=2E6<br>(e47a507c) avoid this by pr=
inting the subject twice: once without<br>ESC_CTRL to look for null bytes, =
and then with ESC_CTRL for the result=2E<br>Do the same on master, keeping =
ASN1_STRFLGS_ESC_2253 in both passes=2E<br><br>Mbed TLS (4=2E0 and later) e=
scapes control characters in<br>mbedtls_x509_dn_gets() in the same \XX form=
, so the new unit test<br>expects the same subject string from both backend=
s=2E<br><br>Assisted-by: Claude Code:claude-opus-5-5<br>Change-Id: I4acfbc5=
6e62b741c0db77a3aee062c321a4d8a18<br>Signed-off-by: Hansaem Wi &lt;hansaemw=
@gmail=2Ecom&gt;<br>Acked-by: Max Fillinger &lt;max@max-fillinger=2Enet&gt;=
<br>Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2441<br>Message-=
Id: &lt;20261220130559=2E29314-1-gert@greenie=2Emuc=2Ede&gt;<br>URL: https:=
//www=2Email-archive=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/msg42823=
=2Ehtml<br>Signed-off-by: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>-=
--<br>M src/openvpn/ssl_verify_openssl=2Ec<br>M tests/unit_tests/openvpn/te=
st_ssl=2Ec<br>2 files changed, 55 insertions(+), 0 deletions(-)<br><br></pr=
e><pre class=3D"blocks" style=3D"font-family: monospace,monospace; white-sp=
ace: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/ch=
anges/41/2441/2</pre><pre style=3D"font-family: monospace,monospace; white-=
space: pre-wrap;"><span>diff --git a/src/openvpn/ssl_verify_openssl=2Ec b/s=
rc/openvpn/ssl_verify_openssl=2Ec</span><br><span>index d8db59e=2E=2E14d49b=
1 100644</span><br><span>--- a/src/openvpn/ssl_verify_openssl=2Ec</span><br=
><span>+++ b/src/openvpn/ssl_verify_openssl=2Ec</span><br><span>@@ -428,6 +=
428,7 @@</span><br><span>         goto err;</span><br><span>     }</span><b=
r><span> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* Get=
 the subject with unescaped control characters so that we can check for nul=
l bytes=2E */</span><br><span>     X509_NAME_print_ex(subject_bio, X509_get=
_subject_name(cert), 0,</span><br><span>                        XN_FLAG_SEP=
_CPLUS_SPC | XN_FLAG_FN_SN | ASN1_STRFLGS_ESC_2253 | ASN1_STRFLGS_UTF8_CONV=
ERT);</span><br><span> </span><br><span>@@ -448,6 +449,22 @@</span><br><spa=
n>         }</span><br><span>     }</span><br><span> </span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    /* Now output the subject with escape=
d control characters, so that a CR or</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+     * LF in the peer&#39;s certificate cannot start a ne=
w line in the log or on</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+     * the management interface=2E */</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    if (BIO_reset(subject_bio) !=3D 1)</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+        goto err;</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    X509_NAME_print_ex(subject_bio, X509_get_subject_name(cert),=
 0,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+                =
       XN_FLAG_SEP_CPLUS_SPC | XN_FLAG_FN_SN | ASN1_STRFLGS_ESC_2253 | ASN1=
_STRFLGS_UTF8_CONVERT</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+                           | ASN1_STRFLGS_ESC_CTRL);</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    if (BIO_eof(subject_bio))</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+        goto err;</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    BIO_get_mem_ptr(subject_bio, &amp;subject_mem);</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span>     subjec=
t =3D gc_malloc(subject_mem-&gt;length + 1, false, gc);</span><br><span> </=
span><br><span>     memcpy(subject, subject_mem-&gt;data, subject_mem-&gt;l=
ength);</span><br><span>diff --git a/tests/unit_tests/openvpn/test_ssl=2Ec =
b/tests/unit_tests/openvpn/test_ssl=2Ec</span><br><span>index 85b8d12=2E=2E=
9a28a9d 100644</span><br><span>--- a/tests/unit_tests/openvpn/test_ssl=2Ec<=
/span><br><span>+++ b/tests/unit_tests/openvpn/test_ssl=2Ec</span><br><span=
>@@ -1045,6 +1045,43 @@</span><br><span>     free_certificate(cert);</span>=
<br><span> }</span><br><span> </span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+/* Cert with CN=3D&quot;line1\r\nline2&quot;=2E</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+ * Generated with the same Python script as above, wi=
th</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+ * name =3D &quot;line1\r\nline2&q=
uot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * distinguishe=
d_name =3D x509=2EName([x509=2ENameAttribute(NameOID=2ECOMMON_NAME, name)])=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ */</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+static const char *cert_with_ctrl_c=
hars =3D</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    &quot;-=
----BEGIN CERTIFICATE-----\n&quot;</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    &quot;MIIBaTCB8aADAgECAhQ0J9I8m3Up5hVigcwCBnIGAJ/i/jAKBg=
gqhkjOPQQDAjAX\n&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    &quot;MRUwEwYDVQQDDAxsaW5lMQ0KbGluZTIwHhcNMjYxMjE2MDMzMTQ4WhcNMzYxMj=
Ez\n&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    &quot=
;MDMzMTQ4WjAXMRUwEwYDVQQDDAxsaW5lMQ0KbGluZTIwdjAQBgcqhkjOPQIBBgUr\n&quot;</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    &quot;gQQAIgNiAAR=
L28LY3DUId2JniVjYBWjbi1ejAGiBKjJbqHrFFVFwS+mZh4JUa1Of\n&quot;</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    &quot;iZZBWyPylHo9TxdH1S64WnU=
ENtf/Ju07GsVqJDEphRcMOjQxH0h6IwUyGi5X661F\n&quot;</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    &quot;NZLS52RAM8MwCgYIKoZIzj0EAwIDZwAwZAI=
wYx+HZl9dbrr/x7YQe9knb2fui8FI\n&quot;</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    &quot;J/Apshzq0iQfNi3avCPGaRPMkDLfOrpyvvuNAjAryeE1VOb=
HceLXjXf7PiGLHJOk\n&quot;</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    &quot;uJPBD+qjU+vkhHFHAkaQE81hZJrVTYC/Fvqumtk=3D\n&quot;</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    &quot;-----END CERTIFICA=
TE-----\n&quot;;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+void</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+ssl_test_escape_ctrl_chars_in_subject=
(void **state)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    openvpn_x509_cert_t=
 *cert =3D get_certificate(cert_with_ctrl_chars);</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    struct gc_arena gc =3D gc_new();</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    char *subject =3D x509_get_subject(cert, &a=
mp;gc);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_n=
on_null(subject);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* The subject en=
ds up in the log and on the management interface, so a</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+     * CR or LF from the peer&#39;s cert=
ificate must not reach them unescaped=2E</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+     * OpenSSL and Mbed TLS both escape control charac=
ters as \XX=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  assert_string_equal(subject, &quot;CN=3Dline1\\0D\\0Aline2&quot;);</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    gc_free(&amp;gc);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    free_certificate(cert);</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+</span><br><span> void</span><br><span> ssl_test_ex=
tract_peer_info(void **state)</span><br><span> {</span><br><span>@@ -1135,6=
 +1172,7 @@</span><br><span>         cmocka_unit_test(ssl_test_extract_last=
_matching_field),</span><br><span>         cmocka_unit_test(ssl_test_reject=
_null_in_cert_subject),</span><br><span>         cmocka_unit_test(ssl_test_=
escape_rfc_2253_chars_in_subject),</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+        cmocka_unit_test(ssl_test_escape_ctrl_chars_in_subje=
ct),</span><br><span>         cmocka_unit_test(ssl_test_extract_peer_info),=
</span><br><span>         cmocka_unit_test(test_acc_parse_client_messages),=
</span><br><span>         cmocka_unit_test(test_parse_acc_parameters),</spa=
n><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/o=
penvpn/+/2441?usp=3Demail">change 2441</a>=2E To unsubscribe, or for help w=
riting mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settin=
gs?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=
=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://=
schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eop=
envpn=2Enet/c/openvpn/+/2441?usp=3Demail"/><meta itemprop=3D"name" content=
=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-Message=
Type: newpatchset </div>
<div style=3D"display:none"> Gerrit-Project: openv=
pn </div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div st=
yle=3D"display:none"> Gerrit-Change-Id: I4acfbc56e62b741c0db77a3aee062c321a=
4d8a18 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2441 </div=
>
<div style=3D"display:none"> Gerrit-PatchSet: 2 </div>
<div style=3D"disp=
lay:none"> Gerrit-Owner: Hansaem Wi &lt;hansaemw@gmail=2Ecom&gt; </div>
<di=
v style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rf=
c2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Gert D=
oering &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"> =
Gerrit-Reviewer: Max Fillinger &lt;max@max-fillinger=2Enet&gt; </div>
<div =
style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2E=
sourceforge=2Enet&gt; </div>

</body></html>
--roPsvGydEAo=--


--===============7322559545253623277==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============7322559545253623277==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============7322559545253623277==--

