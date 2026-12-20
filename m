Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA1C0606A332
	for <openvpn-devel@archiver.kernel.org>; Sun, 20 Dec 2026 17:13:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=CWG7jzVv;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=LcSoOdiE;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=X/vzZL55;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=Hp+io21M
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=7qbr4foiwo0edxdJ9hZ1CVXXn9DZHClQs6y7jQmsln8=; b=CWG7jzVvRUJ9JKznf96WW3ONQu
	T4yveewJoo7wWNzEN4D/zzQarcHD0SQlRz3cRu3kzAG2ovAAzFzhHgMjTVXal/XEPV1v9RfCbBvRf
	46g/mArUT2+oaOA6MXT1n1p5x9Ct1YEQMWLsELCQEVTnCGgMkxiQGyjMNu4r7pQ9lPg4=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xfKTH-000000002xr-2Sor;
	Sun, 20 Dec 2026 17:13:19 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xfKTF-000000002xk-2WSK
 for openvpn-devel@lists.sourceforge.net;
 Sun, 20 Dec 2026 17:13:17 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=vVD6qhEGLB/SwHNQs9B8DsCQyT7ItJJc6RuXK0QB6IU=; b=LcSoOdiEsGgIragE4LEX1LmQdr
 HOY/yaUZ273c2W9SMJjFG1+Q8OR+Vjelj2X/qnuAItGm7iXtyrd3p4ewVm/B/GvyTIzCORgmoV2po
 RB/N6KvYhFP/+2GwHpHviHZIF+6qA6KdqBaOXWaQRgR1SWo5T+0USmwjXHWGt1gh8rl4=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=vVD6qhEGLB/SwHNQs9B8DsCQyT7ItJJc6RuXK0QB6IU=; b=X/vzZL55JNrQE9FbWk0uXL8vdW
 VJSiItUWgpON5ybAZQu76oNEm8ouziyVdGzgmdSxekMn/NGC+IF0Pf5P77h14Jc0nu5ykMEsiEkf2
 ARnjrPm5pQyybZLz15rMoqGc9bRkAka7EC+Yn45aKf1nR62CjZTdPw6F6bE75G1lIoh8=;
Received: from mail-wm1-f44.google.com ([209.85.128.44])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xfKTE-000000007C7-10C7 for openvpn-devel@lists.sourceforge.net;
 Sun, 20 Dec 2026 17:13:17 +0000
Received: by mail-wm1-f44.google.com with SMTP id
 5b1f17b1804b1-4bce42696e3so32111045e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Sun, 20 Dec 2026 09:13:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797786790; x=1798391590; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=vVD6qhEGLB/SwHNQs9B8DsCQyT7ItJJc6RuXK0QB6IU=;
 b=Hp+io21MGkY9b6XN0+h2VHluKtQjkmbNMCFb7YnXVYrxRpQQogxaHHSWayt20yd9fU
 jLd1CKNP8MevjtFFwVKQ4/CYiBKZYoJy5Pk1QSFyB4A5rOXCPhkHQlhD2YXAGcKevN3B
 NLZ+a4g0HevS+uPQt8A+mvHjec7k+V8NC2mJzV67clEDfE0lCjGCksOoSfbgdeOqkdqX
 ATcRv3vAqVIhETX448Xjl7xSC9fpMr07TsCKdIw96Wmz+z1FsHpa7K+jaeNO6Qcb89cM
 bWgcnv5mffGv85b0yd6uWx39XQ6qRvupODfjSukAiW/Vy53N330UHsj+Sb01pxKJw/SF
 mcuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797786790; x=1798391590;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=vVD6qhEGLB/SwHNQs9B8DsCQyT7ItJJc6RuXK0QB6IU=;
 b=KhZ98ue9h+J1wdoEmoehX7HIKuX5fDu/xUXnJcyJj7xMl3J+NYSoooDMJZErnY4Swn
 l4DzsRPDnHGA5DrSz88VonTpsZrdn6L+8IEbl3F7uWvXGdRGvfiJYQRGH0zi8SyXNlnJ
 Ro4R6N31Uu5e7vLH93ZXzYBNu1Z6zUmy3sFrM0FVau3vE3+RAmra7zB+FnU2NX5ULdXI
 R8Iv8BhF4QETZPWGH4DFHKHjt75wl/vLPaDreZASz3rSQXJVqGTARk0KzoOpa8+ZFA7W
 3hxsmFa0syBLT80dcYsK3rkMleDp5Xlow50NfaCXFFBI+SV2N9iNEb4WuGmF5e/v3OoX
 3C4A==
X-Forwarded-Encrypted: i=1;
 AL+hErFRfXe6TSsWQCUWUvHFicAbwD646k3s6tlobEXgVZHTzKfl9xikrskY54Bw8nloR/2yeMg5E7cvBHBvxEi8@lists.sourceforge.net
X-Gm-Message-State: AB4q+uGjnYVFlybYdcZuR3GGJGYdpYec66scAbtfwdyC6Te1Okkd5gfE
 waxlhYBftXm2Li1f0E17nQPw35qMwvS9gLLyvO07k10PyTi1HkEYQDUlGTAbTlgg9+3IJ9WDaCV
 2eLEA26WOgBTn92k9K+nDPFZs7qnwVVRw5UhfBAoWzvzmmJSeqPwQP2EgyW41mrBcA6pN
X-Gm-Gg: AZFdTZcXLkAKJ0/vnMY+O63vTN4uE4cXK1Q7DTwxkeLHjlKf74oNP99BdEvfSkM7S9e
 IqQs/WOM1E8K/9AJsLzTKCX8SFgEEkbsRHDLjtxPIZVJePIlRiQeWHALq6oRg0S0rQMcbGrRwtO
 Be779a1QCpHCtN4HSUMOe1COrklmcAN9tBGpzuvDhnpBPoo3hr5qP42ksuvUiGD2i1uzC02kxWA
 oMIL5qQFmKqX1Gm0PfOlOY2Drmyu6EVfECD0SCZGjhhc3eD/iHUIOfdzw5U1e6zkA1UtWLjOKWg
 cEsQBS+yHrcYordxuXsM+Nvl6pWMVluRasc3SzVRxGGTHCS6gvTAjY2Bu1M7cfIC9efZnxN2B6W
 GyhK0d72vblkh+Vz4xWvMRG+hIG5dA7/n6RMi16h3XFXDDPBeDByDoOOI2aHQ4hkA/h37M3CrdG
 /Vfgpu8DH3WK7+3WgxYcZ+qFh00a4pAMi9H9GXQd/zQiShJ+0W2nuzYBHCcFIuGK60islr23WfU
 lkxQpN0/92c1Iaa/QXev7KCyKzEJIU9rNazCBV+g5mmWBZlbkjTacDvLAjYS2haswGxwQfBOyQF
 4ep9S+fQSTKeX/HId1zIR2I8GK8mcTCKM7JIQTcSOHUUUWKLarVHljSZFJfV60Gxs+VSfzvhUO7
 srwF2Pa+XCrTclI8/9v0odbIR32ssu+uWSETMP6vmyKQFp301ae8VPhEPItZEzqIYiUHxhy7yCL
 e/IdeDEIoOqgc3EeaKk5aP/miPm5B4QrMCF3N2xujxKAwm6E4WjYNEMGIKdv4=
X-Received: by 2002:a05:600c:2252:b0:4bd:c31d:ba4a with SMTP id
 5b1f17b1804b1-4bdc31dbc7amr4070515e9.2.1797786789558; 
 Sun, 20 Dec 2026 09:13:09 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb734a072sm79806445e9.8.2026.12.20.09.13.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 09:13:09 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sun, 20 Dec 2026 17:13:08 +0000
To: Hansaem Wi <hansaemw@gmail.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: merged
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I4acfbc56e62b741c0db77a3aee062c321a4d8a18
X-Gerrit-Change-Number: 2441
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2441?usp=email>
X-Gerrit-Commit: 81900f5cbe11752fcf949583ad97e40c177f3804
In-Reply-To: <gerrit.1797392035000.I4acfbc56e62b741c0db77a3aee062c321a4d8a18@gerrit.openvpn.net>
References: <gerrit.1797392035000.I4acfbc56e62b741c0db77a3aee062c321a4d8a18@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3MzkyMDM1MDAwLkk0YWNmYmM1NmU2MmI3NDFjMGRiNzdhM2FlZTA2MmMzMjFhNGQ4YTE4QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <5dbdb155c46debd5259e1e579a7368788d438726-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xfKTE-000000007C7-10C7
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
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>, Max Fillinger <max@max-fillinger.net>
Content-Type: multipart/mixed; boundary="===============3581199563656904080=="
X-Spam-Status: No, score=-14.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3581199563656904080==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="4glfAC2NqKs="; charset=UTF-8

--4glfAC2NqKs=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has submitted this change=2E ( https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2441?usp=3Demail )

Change subject: Escape control characters i=
n the OpenSSL certificate subject again
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E

Escape control characters in the OpenSSL certi=
ficate subject again

Commit 22a24132 ("Check for \0 and RFC 2253 chars in =
cert subjects")
dropped ASN1_STRFLGS_ESC_CTRL from x509_get_subject() so th=
at embedded
null bytes reach the new check instead of being printed as \00=
=2E As a
side effect, other control characters are no longer escaped either=
: a
CR or LF in the subject of a certificate presented during the TLS
hands=
hake now goes verbatim into the "VERIFY ERROR: =2E=2E=2E subject=3D" log
li=
ne and to the management interface (>LOG:), where it starts a new
line=2E

=
The backports of that fix to release/2=2E7 (cf4384ee) and release/2=2E6
(e4=
7a507c) avoid this by printing the subject twice: once without
ESC_CTRL to =
look for null bytes, and then with ESC_CTRL for the result=2E
Do the same o=
n master, keeping ASN1_STRFLGS_ESC_2253 in both passes=2E

Mbed TLS (4=2E0 =
and later) escapes control characters in
mbedtls_x509_dn_gets() in the same=
 \XX form, so the new unit test
expects the same subject string from both b=
ackends=2E

Assisted-by: Claude Code:claude-opus-5-5
Change-Id: I4acfbc56e6=
2b741c0db77a3aee062c321a4d8a18
Signed-off-by: Hansaem Wi <hansaemw@gmail=2E=
com>
Acked-by: Max Fillinger <max@max-fillinger=2Enet>
Gerrit URL: https://=
gerrit=2Eopenvpn=2Enet/c/openvpn/+/2441
Message-Id: <20261220130559=2E29314=
-1-gert@greenie=2Emuc=2Ede>
URL: https://www=2Email-archive=2Ecom/openvpn-d=
evel@lists=2Esourceforge=2Enet/msg42823=2Ehtml
Signed-off-by: Gert Doering =
<gert@greenie=2Emuc=2Ede>
---
M src/openvpn/ssl_verify_openssl=2Ec
M tests/=
unit_tests/openvpn/test_ssl=2Ec
2 files changed, 55 insertions(+), 0 deleti=
ons(-)




diff --git a/src/openvpn/ssl_verify_openssl=2Ec b/src/openvpn/ss=
l_verify_openssl=2Ec
index d8db59e=2E=2E14d49b1 100644
--- a/src/openvpn/ss=
l_verify_openssl=2Ec
+++ b/src/openvpn/ssl_verify_openssl=2Ec
@@ -428,6 +42=
8,7 @@
         goto err;
     }
 
+    /* Get the subject with unescaped c=
ontrol characters so that we can check for null bytes=2E */
     X509_NAME_=
print_ex(subject_bio, X509_get_subject_name(cert), 0,
                     =
   XN_FLAG_SEP_CPLUS_SPC | XN_FLAG_FN_SN | ASN1_STRFLGS_ESC_2253 | ASN1_STR=
FLGS_UTF8_CONVERT);
 
@@ -448,6 +449,22 @@
         }
     }
 
+    /* Now =
output the subject with escaped control characters, so that a CR or
+     *=
 LF in the peer's certificate cannot start a new line in the log or on
+   =
  * the management interface=2E */
+    if (BIO_reset(subject_bio) !=3D 1)
=
+    {
+        goto err;
+    }
+    X509_NAME_print_ex(subject_bio, X509_=
get_subject_name(cert), 0,
+                       XN_FLAG_SEP_CPLUS_SPC | =
XN_FLAG_FN_SN | ASN1_STRFLGS_ESC_2253 | ASN1_STRFLGS_UTF8_CONVERT
+        =
                   | ASN1_STRFLGS_ESC_CTRL);
+    if (BIO_eof(subject_bio))=

+    {
+        goto err;
+    }
+    BIO_get_mem_ptr(subject_bio, &subjec=
t_mem);
+
     subject =3D gc_malloc(subject_mem->length + 1, false, gc);
 =

     memcpy(subject, subject_mem->data, subject_mem->length);
diff --git a=
/tests/unit_tests/openvpn/test_ssl=2Ec b/tests/unit_tests/openvpn/test_ssl=
=2Ec
index 85b8d12=2E=2E9a28a9d 100644
--- a/tests/unit_tests/openvpn/test_=
ssl=2Ec
+++ b/tests/unit_tests/openvpn/test_ssl=2Ec
@@ -1045,6 +1045,43 @@
=
     free_certificate(cert);
 }
 
+/* Cert with CN=3D"line1\r\nline2"=2E
+ =
*
+ * Generated with the same Python script as above, with
+ *
+ * name =3D=
 "line1\r\nline2"
+ * distinguished_name =3D x509=2EName([x509=2ENameAttrib=
ute(NameOID=2ECOMMON_NAME, name)])
+ */
+static const char *cert_with_ctrl_=
chars =3D
+    "-----BEGIN CERTIFICATE-----\n"
+    "MIIBaTCB8aADAgECAhQ0J9=
I8m3Up5hVigcwCBnIGAJ/i/jAKBggqhkjOPQQDAjAX\n"
+    "MRUwEwYDVQQDDAxsaW5lMQ0=
KbGluZTIwHhcNMjYxMjE2MDMzMTQ4WhcNMzYxMjEz\n"
+    "MDMzMTQ4WjAXMRUwEwYDVQQD=
DAxsaW5lMQ0KbGluZTIwdjAQBgcqhkjOPQIBBgUr\n"
+    "gQQAIgNiAARL28LY3DUId2Jni=
VjYBWjbi1ejAGiBKjJbqHrFFVFwS+mZh4JUa1Of\n"
+    "iZZBWyPylHo9TxdH1S64WnUENt=
f/Ju07GsVqJDEphRcMOjQxH0h6IwUyGi5X661F\n"
+    "NZLS52RAM8MwCgYIKoZIzj0EAwI=
DZwAwZAIwYx+HZl9dbrr/x7YQe9knb2fui8FI\n"
+    "J/Apshzq0iQfNi3avCPGaRPMkDLf=
OrpyvvuNAjAryeE1VObHceLXjXf7PiGLHJOk\n"
+    "uJPBD+qjU+vkhHFHAkaQE81hZJrVT=
YC/Fvqumtk=3D\n"
+    "-----END CERTIFICATE-----\n";
+
+void
+ssl_test_esca=
pe_ctrl_chars_in_subject(void **state)
+{
+    openvpn_x509_cert_t *cert =
=3D get_certificate(cert_with_ctrl_chars);
+    struct gc_arena gc =3D gc_n=
ew();
+
+    char *subject =3D x509_get_subject(cert, &gc);
+    assert_non=
_null(subject);
+
+    /* The subject ends up in the log and on the managem=
ent interface, so a
+     * CR or LF from the peer's certificate must not r=
each them unescaped=2E
+     * OpenSSL and Mbed TLS both escape control cha=
racters as \XX=2E */
+    assert_string_equal(subject, "CN=3Dline1\\0D\\0Al=
ine2");
+
+    gc_free(&gc);
+    free_certificate(cert);
+}
+
 void
 ssl_t=
est_extract_peer_info(void **state)
 {
@@ -1135,6 +1172,7 @@
         cmock=
a_unit_test(ssl_test_extract_last_matching_field),
         cmocka_unit_tes=
t(ssl_test_reject_null_in_cert_subject),
         cmocka_unit_test(ssl_test=
_escape_rfc_2253_chars_in_subject),
+        cmocka_unit_test(ssl_test_esca=
pe_ctrl_chars_in_subject),
         cmocka_unit_test(ssl_test_extract_peer_=
info),
         cmocka_unit_test(test_acc_parse_client_messages),
         =
cmocka_unit_test(test_parse_acc_parameters),

-- 
To view, visit https://ge=
rrit=2Eopenvpn=2Enet/c/openvpn/+/2441?usp=3Demail
To unsubscribe, or for he=
lp writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=
=3Demail

Gerrit-MessageType: merged
Gerrit-Project: openvpn
Gerrit-Branch:=
 master
Gerrit-Change-Id: I4acfbc56e62b741c0db77a3aee062c321a4d8a18
Gerrit-=
Change-Number: 2441
Gerrit-PatchSet: 2
Gerrit-Owner: Hansaem Wi <hansaemw@g=
mail=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerr=
it-Reviewer: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit-Reviewer: Max Fi=
llinger <max@max-fillinger=2Enet>
Gerrit-CC: openvpn-devel <openvpn-devel@l=
ists=2Esourceforge=2Enet>

--4glfAC2NqKs=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>submitted</strong> this change=2E</p><p><a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2441?usp=3Demail">View Change</a></p><div style=3D"w=
hite-space:pre-wrap"></div><pre class=3D"blocks" style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;">Escape control characters in the O=
penSSL certificate subject again<br><br>Commit 22a24132 (&quot;Check for \0=
 and RFC 2253 chars in cert subjects&quot;)<br>dropped ASN1_STRFLGS_ESC_CTR=
L from x509_get_subject() so that embedded<br>null bytes reach the new chec=
k instead of being printed as \00=2E As a<br>side effect, other control cha=
racters are no longer escaped either: a<br>CR or LF in the subject of a cer=
tificate presented during the TLS<br>handshake now goes verbatim into the &=
quot;VERIFY ERROR: =2E=2E=2E subject=3D&quot; log<br>line and to the manage=
ment interface (&gt;LOG:), where it starts a new<br>line=2E<br><br>The back=
ports of that fix to release/2=2E7 (cf4384ee) and release/2=2E6<br>(e47a507=
c) avoid this by printing the subject twice: once without<br>ESC_CTRL to lo=
ok for null bytes, and then with ESC_CTRL for the result=2E<br>Do the same =
on master, keeping ASN1_STRFLGS_ESC_2253 in both passes=2E<br><br>Mbed TLS =
(4=2E0 and later) escapes control characters in<br>mbedtls_x509_dn_gets() i=
n the same \XX form, so the new unit test<br>expects the same subject strin=
g from both backends=2E<br><br>Assisted-by: Claude Code:claude-opus-5-5<br>=
Change-Id: I4acfbc56e62b741c0db77a3aee062c321a4d8a18<br>Signed-off-by: Hans=
aem Wi &lt;hansaemw@gmail=2Ecom&gt;<br>Acked-by: Max Fillinger &lt;max@max-=
fillinger=2Enet&gt;<br>Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn=
/+/2441<br>Message-Id: &lt;20261220130559=2E29314-1-gert@greenie=2Emuc=2Ede=
&gt;<br>URL: https://www=2Email-archive=2Ecom/openvpn-devel@lists=2Esourcef=
orge=2Enet/msg42823=2Ehtml<br>Signed-off-by: Gert Doering &lt;gert@greenie=
=2Emuc=2Ede&gt;<br>---<br>M src/openvpn/ssl_verify_openssl=2Ec<br>M tests/u=
nit_tests/openvpn/test_ssl=2Ec<br>2 files changed, 55 insertions(+), 0 dele=
tions(-)<br><br></pre>
<pre style=3D"font-family: monospace,monospace; whit=
e-space: pre-wrap;"><span>diff --git a/src/openvpn/ssl_verify_openssl=2Ec b=
/src/openvpn/ssl_verify_openssl=2Ec</span><br><span>index d8db59e=2E=2E14d4=
9b1 100644</span><br><span>--- a/src/openvpn/ssl_verify_openssl=2Ec</span><=
br><span>+++ b/src/openvpn/ssl_verify_openssl=2Ec</span><br><span>@@ -428,6=
 +428,7 @@</span><br><span>         goto err;</span><br><span>     }</span>=
<br><span> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* G=
et the subject with unescaped control characters so that we can check for n=
ull bytes=2E */</span><br><span>     X509_NAME_print_ex(subject_bio, X509_g=
et_subject_name(cert), 0,</span><br><span>                        XN_FLAG_S=
EP_CPLUS_SPC | XN_FLAG_FN_SN | ASN1_STRFLGS_ESC_2253 | ASN1_STRFLGS_UTF8_CO=
NVERT);</span><br><span> </span><br><span>@@ -448,6 +449,22 @@</span><br><s=
pan>         }</span><br><span>     }</span><br><span> </span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    /* Now output the subject with esca=
ped control characters, so that a CR or</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+     * LF in the peer&#39;s certificate cannot start a =
new line in the log or on</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+     * the management interface=2E */</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    if (BIO_reset(subject_bio) !=3D 1)</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+        goto err;</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    X509_NAME_print_ex(subject_bio, X509_get_subject_name(cert=
), 0,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+              =
         XN_FLAG_SEP_CPLUS_SPC | XN_FLAG_FN_SN | ASN1_STRFLGS_ESC_2253 | AS=
N1_STRFLGS_UTF8_CONVERT</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+                           | ASN1_STRFLGS_ESC_CTRL);</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    if (BIO_eof(subject_bio))</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        goto err;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    BIO_get_mem_ptr(subject_bio, &amp;subject_mem);</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span>     s=
ubject =3D gc_malloc(subject_mem-&gt;length + 1, false, gc);</span><br><spa=
n> </span><br><span>     memcpy(subject, subject_mem-&gt;data, subject_mem-=
&gt;length);</span><br><span>diff --git a/tests/unit_tests/openvpn/test_ssl=
=2Ec b/tests/unit_tests/openvpn/test_ssl=2Ec</span><br><span>index 85b8d12=
=2E=2E9a28a9d 100644</span><br><span>--- a/tests/unit_tests/openvpn/test_ss=
l=2Ec</span><br><span>+++ b/tests/unit_tests/openvpn/test_ssl=2Ec</span><br=
><span>@@ -1045,6 +1045,43 @@</span><br><span>     free_certificate(cert);<=
/span><br><span> }</span><br><span> </span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+/* Cert with CN=3D&quot;line1\r\nline2&quot;=2E</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+ * Generated with the same Python script as abo=
ve, with</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+ * name =3D &quot;line1\r\nl=
ine2&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * distin=
guished_name =3D x509=2EName([x509=2ENameAttribute(NameOID=2ECOMMON_NAME, n=
ame)])</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ */</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+static const char *cert_with_=
ctrl_chars =3D</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    &=
quot;-----BEGIN CERTIFICATE-----\n&quot;</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    &quot;MIIBaTCB8aADAgECAhQ0J9I8m3Up5hVigcwCBnIGAJ/i=
/jAKBggqhkjOPQQDAjAX\n&quot;</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    &quot;MRUwEwYDVQQDDAxsaW5lMQ0KbGluZTIwHhcNMjYxMjE2MDMzMTQ4WhcN=
MzYxMjEz\n&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 &quot;MDMzMTQ4WjAXMRUwEwYDVQQDDAxsaW5lMQ0KbGluZTIwdjAQBgcqhkjOPQIBBgUr\n&q=
uot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    &quot;gQQAI=
gNiAARL28LY3DUId2JniVjYBWjbi1ejAGiBKjJbqHrFFVFwS+mZh4JUa1Of\n&quot;</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    &quot;iZZBWyPylHo9TxdH1=
S64WnUENtf/Ju07GsVqJDEphRcMOjQxH0h6IwUyGi5X661F\n&quot;</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    &quot;NZLS52RAM8MwCgYIKoZIzj0EAwIDZ=
wAwZAIwYx+HZl9dbrr/x7YQe9knb2fui8FI\n&quot;</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    &quot;J/Apshzq0iQfNi3avCPGaRPMkDLfOrpyvvuNAjAry=
eE1VObHceLXjXf7PiGLHJOk\n&quot;</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    &quot;uJPBD+qjU+vkhHFHAkaQE81hZJrVTYC/Fvqumtk=3D\n&quot;</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    &quot;-----END CER=
TIFICATE-----\n&quot;;</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+void</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+ssl_test_escape_ctrl_chars_in_s=
ubject(void **state)</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    openvpn_x509_=
cert_t *cert =3D get_certificate(cert_with_ctrl_chars);</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    struct gc_arena gc =3D gc_new();</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    char *subject =3D x509_get_subject(ce=
rt, &amp;gc);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    as=
sert_non_null(subject);</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* The subj=
ect ends up in the log and on the management interface, so a</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+     * CR or LF from the peer&#39;=
s certificate must not reach them unescaped=2E</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+     * OpenSSL and Mbed TLS both escape control =
characters as \XX=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    assert_string_equal(subject, &quot;CN=3Dline1\\0D\\0Aline2&quot;);<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    gc_free(&amp;gc);</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    free_certificate(cert);</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+</span><br><span> void</span><br><span> ssl_tes=
t_extract_peer_info(void **state)</span><br><span> {</span><br><span>@@ -11=
35,6 +1172,7 @@</span><br><span>         cmocka_unit_test(ssl_test_extract_=
last_matching_field),</span><br><span>         cmocka_unit_test(ssl_test_re=
ject_null_in_cert_subject),</span><br><span>         cmocka_unit_test(ssl_t=
est_escape_rfc_2253_chars_in_subject),</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+        cmocka_unit_test(ssl_test_escape_ctrl_chars_in_s=
ubject),</span><br><span>         cmocka_unit_test(ssl_test_extract_peer_in=
fo),</span><br><span>         cmocka_unit_test(test_acc_parse_client_messag=
es),</span><br><span>         cmocka_unit_test(test_parse_acc_parameters),<=
/span><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet=
/c/openvpn/+/2441?usp=3Demail">change 2441</a>=2E To unsubscribe, or for he=
lp writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/se=
ttings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://sc=
hema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"htt=
p://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2441?usp=3Demail"/><meta itemprop=3D"name" con=
tent=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-Mes=
sageType: merged </div>
<div style=3D"display:none"> Gerrit-Project: openvp=
n </div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div sty=
le=3D"display:none"> Gerrit-Change-Id: I4acfbc56e62b741c0db77a3aee062c321a4=
d8a18 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2441 </div>=

<div style=3D"display:none"> Gerrit-PatchSet: 2 </div>
<div style=3D"displ=
ay:none"> Gerrit-Owner: Hansaem Wi &lt;hansaemw@gmail=2Ecom&gt; </div>
<div=
 style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc=
2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Gert Do=
ering &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"> G=
errit-Reviewer: Max Fillinger &lt;max@max-fillinger=2Enet&gt; </div>
<div s=
tyle=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Es=
ourceforge=2Enet&gt; </div>

</body></html>
--4glfAC2NqKs=--


--===============3581199563656904080==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============3581199563656904080==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============3581199563656904080==--

