Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76E4E606A31D
	for <openvpn-devel@archiver.kernel.org>; Wed, 16 Dec 2026 03:34:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=PuQh2Z7+;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=d2MFPwlh;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=b/1ZlVDh;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=EmGVV4yl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=ZrX1mObswWW4jT5o5wGCPHobxP8Sb4NqBb/Bc3nNpBw=; b=PuQh2Z7+TXg+kaAqitLkcF58fp
	eruhkiOsm/5KeA5+9+Unzlfn//epiRioFw8UQ1PlTWyRLcz8zjN/gA5YH/iuhpopcoB0a1tJKx6wG
	94hkx8ex1tnEDUNZ8kfLxy9yI5rlZRSSLYtEPbNMOhKh/ZAqpObFvn/71goRboC5G/yc=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xdfmJ-000000004Ez-0sOl;
	Wed, 16 Dec 2026 03:34:07 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xdfmI-000000004Et-0wkz
 for openvpn-devel@lists.sourceforge.net;
 Wed, 16 Dec 2026 03:34:06 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=cQaK+xUprii5oj7vs8u+987WdQobxs9fiUcLaDkQV+4=; b=d2MFPwlhM+Wc24GOOJfT1ujaA1
 ZCTqxSiiQcHHzh0n9dJdR+R0S9/zY1UxzGtS8J//PQrJC8u5uflfkSV1IAOr7JLSy87h4UrgJYu5U
 u0dU79qm6tmDOvhdLbIp6c2HKAxGkKppqkc7PsVJtJhLwoILsQi4X5BbgwYa9CC8txTw=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=cQaK+xUprii5oj7vs8u+987WdQobxs9fiUcLaDkQV+4=; b=b/1ZlVDh8sgNPgQEqvrBCuZHZn
 iO8W/+IQcLLl6EFwbpoauZ9TmGlWOU5PYdGD92oMkccEkk8GVdVnm8hK3zQvgr+1VeowAxHdCtKYr
 tEA7cCanl/uy6wFkIwE6XH764Jkeh0OSdx1w8z6T26sXXCZUA9G4n9Hz3b3cnLdDlPS0=;
Received: from mail-wm1-f47.google.com ([209.85.128.47])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xdfmG-000000007oG-2RFF for openvpn-devel@lists.sourceforge.net;
 Wed, 16 Dec 2026 03:34:06 +0000
Received: by mail-wm1-f47.google.com with SMTP id
 5b1f17b1804b1-4bd46dde6e3so8284365e9.3
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 15 Dec 2026 19:34:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797392038; x=1797996838; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=cQaK+xUprii5oj7vs8u+987WdQobxs9fiUcLaDkQV+4=;
 b=EmGVV4yleMj/ZAQYqeTFgCTOiH+IoGfTX1C2mq9M1XI2waOxF1jLdH19GcVBzEVPMg
 N4USX8bH3Wt4/DKHO6uIoGIsDXf+zCCTCankfHA3XKo/im9KMQMTWkA6cOw2+DDeEk6y
 jOZ8OpJIVZbccHKUQqMGBspl0m2K/Ydn+xh1PNvxKLxSyOfcLlvmIaFGfFx/EYqwR5qn
 x6Nf0XR7Y4CQCLw0WeQ1qLaookpkL3JAcOk8VLZ4/023HIHQ5EybI1cGZf/0HrwilA9h
 ilyXGPXoJkboDDaNX/5FwWMaMfhPSabelLSyh8b/k/sszt4K1d8Mj8dwDLkCpHwtk+a7
 DeJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797392038; x=1797996838;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=cQaK+xUprii5oj7vs8u+987WdQobxs9fiUcLaDkQV+4=;
 b=gT49Y4rQbXePCOOe4tpqEmhwXRYEvK+wijlH/oRLJYkLdbwwQq6jo0Q8Y+v+TBLH3H
 iXBGBxP+o5T7+X46gLNkBg7Ba2DfSH57SVZpby5ASWz5CE1ki0OvvtClFkvs8df+o+g9
 vHj3Reg8bFwZsT1+4knV4GCIu9n3zfcFhdRv1O6HgbiW8HeRNlTT+nEF4um/zRnPrcBb
 f6TmuRvYlpagp5/AhXYWr8a2gW0spPDDDJCURyUjIBHipSlYaNZFNaiSsYH7eIfxRwsy
 JgLhqpDr3jIgRrwwctR52Hk6Zbdty3fl3m5zrGUVN/k78TnSHLASZqOZnMqRK/9YE5qu
 Owbg==
X-Gm-Message-State: AB4q+uH2jbrH/34bcKS0oavEMLyCLF5Dxa5ps8a3FYgc2BPNI3OfHe0i
 BXIx2wHkTVnB+5xLXNjRztXgPxknlidNn6S58G6rPPS8logB8nJhHtrrtF3TuHAuJDs27Xs6ykn
 7NR3K3uSPRPvpsboAaYi0bLeFBT8W7LZ38HLWQNogwftycwCCpd0c7Vay+BQiDgcmWuu4TgS9FQ
 /8HhFcXQ==
X-Gm-Gg: AZFdTZdBAoWt8Hi/e1BfkfgMf9Jya+iYa6/qSDgkOeO3MtWyFssBbxGQaqAEFptFreq
 ZCp9VLqMBPWMmtkM3Ipqk3UVxyXBcaeLBym15XzAxTeeKpoA5604e/vEx5+W10QkcknWI12Kalm
 h4SvCLZOD+zGFOc/cUMzMMkNz3XuHOVON2eGT292frmJDRz5oQE71V7cyQ+pzrp6uILk4gv7cGx
 ukOdTOS8JHDAjAANYAP3TARAvp+xWAD/b3IIF82Zb6VVh4SNvlGY+1BVoh84wxf6x8HXm1BOWMF
 HFO20/EEajFwB0GRwPJOgqv+NbTUHHErcGW3YxBI4E+VJbUn3Aj9izrWZfpYROljOcQj9qE9oOL
 25Afn7ROqME2NOOmYfApvEPu24EyG2KI/Pa4jSuVjnXT/13UvEcMrWuvResKJb2yCq+b/+xkJfJ
 ++0Bxia2deQkCwkDLVtcpwoHAxIea2qK+OhCUXhu5njIjUfEwldS0/CHELGY5juRMHGR7gXNW3E
 5xS6IjwO7PGaB/j6tv3qxiaIaK2TI2TIeldr2dhCTNRaD+tyR28Yet4BdsQ8vXvtcnMMfk69jMC
 MkSZ71aVVk/3lCEnooIPT+Xrh+fgHgiSSLt6JMRGq1aDZ4o/TB9AEgjDioEgyt5BWlxiolF6wc6
 6wS/1GXSOXniNrjJJ4xqsIJC1UtT68awl6ojzqc4yO1SzzKlGczqqxWnTV3XjhrCJTLUHg+3cQD
 sqT+6SSt5iRppGZTwJsS9nmLyjwYjDTRwGkH0GPOYlPknQqe+vBQNlOC4VKKA=
X-Received: by 2002:a05:600c:c168:b0:4bd:803c:837 with SMTP id
 5b1f17b1804b1-4bd92d1dd19mr23766265e9.17.1797392037888; 
 Tue, 15 Dec 2026 19:33:57 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd934769e5sm14346605e9.1.2026.12.15.19.33.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 19:33:57 -0800 (PST)
X-Google-Original-From: "Hansaem Wi (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 16 Dec 2026 03:33:57 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I4acfbc56e62b741c0db77a3aee062c321a4d8a18
X-Gerrit-Change-Number: 2441
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2441?usp=email>
X-Gerrit-Commit: 0538343ecc22bcee5a141d675b2a9116ebd780c3
References: <gerrit.1797392035000.I4acfbc56e62b741c0db77a3aee062c321a4d8a18@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3MzkyMDM1MDAwLkk0YWNmYmM1NmU2MmI3NDFjMGRiNzdhM2FlZTA2MmMzMjFhNGQ4YTE4QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <86eab708cc953811e89f5da203178d11a185a530-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xdfmG-000000007oG-2RFF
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
From: "Hansaem Wi \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: hansaemw@gmail.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Hansaem Wi \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============8821449296118881927=="
X-Spam-Status: No, score=-14.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============8821449296118881927==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="5degNb3ZMIM="; charset=UTF-8

--5degNb3ZMIM=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2441?usp=3Demail

to review the following change=2E
=


Change subject: Escape control characters in the OpenSSL certificate subj=
ect again
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

E=
scape control characters in the OpenSSL certificate subject again

Commit 2=
2a24132 ("Check for \0 and RFC 2253 chars in cert subjects")
dropped ASN1_S=
TRFLGS_ESC_CTRL from x509_get_subject() so that embedded
null bytes reach t=
he new check instead of being printed as \00=2E As a
side effect, other con=
trol characters are no longer escaped either: a
CR or LF in the subject of =
a certificate presented during the TLS
handshake now goes verbatim into the=
 "VERIFY ERROR: =2E=2E=2E subject=3D" log
line and to the management interf=
ace (>LOG:), where it starts a new
line=2E

The backports of that fix to re=
lease/2=2E7 (cf4384ee) and release/2=2E6
(e47a507c) avoid this by printing =
the subject twice: once without
ESC_CTRL to look for null bytes, and then w=
ith ESC_CTRL for the result=2E
Do the same on master, keeping ASN1_STRFLGS_=
ESC_2253 in both passes=2E

Mbed TLS (4=2E0 and later) escapes control char=
acters in
mbedtls_x509_dn_gets() in the same \XX form, so the new unit test=

expects the same subject string from both backends=2E

Assisted-by: Claude=
 Code:claude-opus-5-5
Change-Id: I4acfbc56e62b741c0db77a3aee062c321a4d8a18
=
Signed-off-by: Hansaem Wi <hansaemw@gmail=2Ecom>
---
M src/openvpn/ssl_veri=
fy_openssl=2Ec
M tests/unit_tests/openvpn/test_ssl=2Ec
2 files changed, 55 =
insertions(+), 0 deletions(-)



  git pull ssh://gerrit=2Eopenvpn=2Enet:29=
418/openvpn refs/changes/41/2441/1

diff --git a/src/openvpn/ssl_verify_ope=
nssl=2Ec b/src/openvpn/ssl_verify_openssl=2Ec
index 718680b=2E=2Eefe72ca 10=
0644
--- a/src/openvpn/ssl_verify_openssl=2Ec
+++ b/src/openvpn/ssl_verify_=
openssl=2Ec
@@ -428,6 +428,7 @@
         goto err;
     }
 
+    /* Get the=
 subject with unescaped control characters so that we can check for null by=
tes=2E */
     X509_NAME_print_ex(subject_bio, X509_get_subject_name(cert),=
 0,
                        XN_FLAG_SEP_CPLUS_SPC | XN_FLAG_FN_SN | ASN1_ST=
RFLGS_ESC_2253 | ASN1_STRFLGS_UTF8_CONVERT);
 
@@ -448,6 +449,22 @@
       =
  }
     }
 
+    /* Now output the subject with escaped control characters=
, so that a CR or
+     * LF in the peer's certificate cannot start a new l=
ine in the log or on
+     * the management interface=2E */
+    if (BIO_re=
set(subject_bio) !=3D 1)
+    {
+        goto err;
+    }
+    X509_NAME_pr=
int_ex(subject_bio, X509_get_subject_name(cert), 0,
+                      =
 XN_FLAG_SEP_CPLUS_SPC | XN_FLAG_FN_SN | ASN1_STRFLGS_ESC_2253 | ASN1_STRFL=
GS_UTF8_CONVERT
+                           | ASN1_STRFLGS_ESC_CTRL);
+    =
if (BIO_eof(subject_bio))
+    {
+        goto err;
+    }
+    BIO_get_mem=
_ptr(subject_bio, &subject_mem);
+
     subject =3D gc_malloc(subject_mem->=
length + 1, false, gc);
 
     memcpy(subject, subject_mem->data, subject_m=
em->length);
diff --git a/tests/unit_tests/openvpn/test_ssl=2Ec b/tests/uni=
t_tests/openvpn/test_ssl=2Ec
index 85b8d12=2E=2E9a28a9d 100644
--- a/tests/=
unit_tests/openvpn/test_ssl=2Ec
+++ b/tests/unit_tests/openvpn/test_ssl=2Ec=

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

Gerrit-MessageType: newchange
Gerrit-Proje=
ct: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I4acfbc56e62b741c0db77a=
3aee062c321a4d8a18
Gerrit-Change-Number: 2441
Gerrit-PatchSet: 1
Gerrit-Own=
er: Hansaem Wi <hansaemw@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-o=
penvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourc=
eforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>

--5degNb3ZMIM=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Hansaem Wi would like Arne Sc=
hwabe to <strong>review</strong> this change=2E
</p><p><a href=3D"https://g=
errit=2Eopenvpn=2Enet/c/openvpn/+/2441?usp=3Demail">View Change</a></p><pre=
 class=3D"blocks" style=3D"font-family: monospace,monospace; white-space: p=
re-wrap;">Escape control characters in the OpenSSL certificate subject agai=
n<br><br>Commit 22a24132 (&quot;Check for \0 and RFC 2253 chars in cert sub=
jects&quot;)<br>dropped ASN1_STRFLGS_ESC_CTRL from x509_get_subject() so th=
at embedded<br>null bytes reach the new check instead of being printed as \=
00=2E As a<br>side effect, other control characters are no longer escaped e=
ither: a<br>CR or LF in the subject of a certificate presented during the T=
LS<br>handshake now goes verbatim into the &quot;VERIFY ERROR: =2E=2E=2E su=
bject=3D&quot; log<br>line and to the management interface (&gt;LOG:), wher=
e it starts a new<br>line=2E<br><br>The backports of that fix to release/2=
=2E7 (cf4384ee) and release/2=2E6<br>(e47a507c) avoid this by printing the =
subject twice: once without<br>ESC_CTRL to look for null bytes, and then wi=
th ESC_CTRL for the result=2E<br>Do the same on master, keeping ASN1_STRFLG=
S_ESC_2253 in both passes=2E<br><br>Mbed TLS (4=2E0 and later) escapes cont=
rol characters in<br>mbedtls_x509_dn_gets() in the same \XX form, so the ne=
w unit test<br>expects the same subject string from both backends=2E<br><br=
>Assisted-by: Claude Code:claude-opus-5-5<br>Change-Id: I4acfbc56e62b741c0d=
b77a3aee062c321a4d8a18<br>Signed-off-by: Hansaem Wi &lt;hansaemw@gmail=2Eco=
m&gt;<br>---<br>M src/openvpn/ssl_verify_openssl=2Ec<br>M tests/unit_tests/=
openvpn/test_ssl=2Ec<br>2 files changed, 55 insertions(+), 0 deletions(-)<b=
r><br></pre><pre class=3D"blocks" style=3D"font-family: monospace,monospace=
; white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openv=
pn refs/changes/41/2441/1</pre><pre style=3D"font-family: monospace,monospa=
ce; white-space: pre-wrap;"><span>diff --git a/src/openvpn/ssl_verify_opens=
sl=2Ec b/src/openvpn/ssl_verify_openssl=2Ec</span><br><span>index 718680b=
=2E=2Eefe72ca 100644</span><br><span>--- a/src/openvpn/ssl_verify_openssl=
=2Ec</span><br><span>+++ b/src/openvpn/ssl_verify_openssl=2Ec</span><br><sp=
an>@@ -428,6 +428,7 @@</span><br><span>         goto err;</span><br><span> =
    }</span><br><span> </span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    /* Get the subject with unescaped control characters so that we can=
 check for null bytes=2E */</span><br><span>     X509_NAME_print_ex(subject=
_bio, X509_get_subject_name(cert), 0,</span><br><span>                     =
   XN_FLAG_SEP_CPLUS_SPC | XN_FLAG_FN_SN | ASN1_STRFLGS_ESC_2253 | ASN1_STR=
FLGS_UTF8_CONVERT);</span><br><span> </span><br><span>@@ -448,6 +449,22 @@<=
/span><br><span>         }</span><br><span>     }</span><br><span> </span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    /* Now output the subje=
ct with escaped control characters, so that a CR or</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+     * LF in the peer&#39;s certificate c=
annot start a new line in the log or on</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+     * the management interface=2E */</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    if (BIO_reset(subject_bio) !=3D 1=
)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+        goto err;</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    X509_NAME_print_ex(subject_bio, X509_get_sub=
ject_name(cert), 0,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
                       XN_FLAG_SEP_CPLUS_SPC | XN_FLAG_FN_SN | ASN1_STRFLGS=
_ESC_2253 | ASN1_STRFLGS_UTF8_CONVERT</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+                           | ASN1_STRFLGS_ESC_CTRL);</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (BIO_eof(subject_=
bio))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+        goto err;</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    BIO_get_mem_ptr(subject_bio, &amp;subjec=
t_mem);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><=
span>     subject =3D gc_malloc(subject_mem-&gt;length + 1, false, gc);</sp=
an><br><span> </span><br><span>     memcpy(subject, subject_mem-&gt;data, s=
ubject_mem-&gt;length);</span><br><span>diff --git a/tests/unit_tests/openv=
pn/test_ssl=2Ec b/tests/unit_tests/openvpn/test_ssl=2Ec</span><br><span>ind=
ex 85b8d12=2E=2E9a28a9d 100644</span><br><span>--- a/tests/unit_tests/openv=
pn/test_ssl=2Ec</span><br><span>+++ b/tests/unit_tests/openvpn/test_ssl=2Ec=
</span><br><span>@@ -1045,6 +1045,43 @@</span><br><span>     free_certifica=
te(cert);</span><br><span> }</span><br><span> </span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+/* Cert with CN=3D&quot;line1\r\nline2&quot;=2E<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+ * Generated with the same Python scr=
ipt as above, with</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
*</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * name =3D &quot;=
line1\r\nline2&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+ * distinguished_name =3D x509=2EName([x509=2ENameAttribute(NameOID=2ECOMM=
ON_NAME, name)])</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ */=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static const char *=
cert_with_ctrl_chars =3D</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    &quot;-----BEGIN CERTIFICATE-----\n&quot;</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    &quot;MIIBaTCB8aADAgECAhQ0J9I8m3Up5hVigc=
wCBnIGAJ/i/jAKBggqhkjOPQQDAjAX\n&quot;</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    &quot;MRUwEwYDVQQDDAxsaW5lMQ0KbGluZTIwHhcNMjYxMjE2MD=
MzMTQ4WhcNMzYxMjEz\n&quot;</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    &quot;MDMzMTQ4WjAXMRUwEwYDVQQDDAxsaW5lMQ0KbGluZTIwdjAQBgcqhkjOPQ=
IBBgUr\n&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    &=
quot;gQQAIgNiAARL28LY3DUId2JniVjYBWjbi1ejAGiBKjJbqHrFFVFwS+mZh4JUa1Of\n&quo=
t;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    &quot;iZZBWyP=
ylHo9TxdH1S64WnUENtf/Ju07GsVqJDEphRcMOjQxH0h6IwUyGi5X661F\n&quot;</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    &quot;NZLS52RAM8MwCgYIKoZ=
Izj0EAwIDZwAwZAIwYx+HZl9dbrr/x7YQe9knb2fui8FI\n&quot;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    &quot;J/Apshzq0iQfNi3avCPGaRPMkDLfOrp=
yvvuNAjAryeE1VObHceLXjXf7PiGLHJOk\n&quot;</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    &quot;uJPBD+qjU+vkhHFHAkaQE81hZJrVTYC/Fvqumtk=3D\=
n&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    &quot;--=
---END CERTIFICATE-----\n&quot;;</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+void</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+ssl_test_escape_ctrl_=
chars_in_subject(void **state)</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    ope=
nvpn_x509_cert_t *cert =3D get_certificate(cert_with_ctrl_chars);</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    struct gc_arena gc =3D gc=
_new();</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    char *subject =3D x509_get_=
subject(cert, &amp;gc);</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    assert_non_null(subject);</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /=
* The subject ends up in the log and on the management interface, so a</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+     * CR or LF from the=
 peer&#39;s certificate must not reach them unescaped=2E</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+     * OpenSSL and Mbed TLS both escap=
e control characters as \XX=2E */</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    assert_string_equal(subject, &quot;CN=3Dline1\\0D\\0Aline=
2&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    gc_free(&amp;gc);</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    free_certificate(cert);=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+</span><br><span> void</span><br><spa=
n> ssl_test_extract_peer_info(void **state)</span><br><span> {</span><br><s=
pan>@@ -1135,6 +1172,7 @@</span><br><span>         cmocka_unit_test(ssl_tes=
t_extract_last_matching_field),</span><br><span>         cmocka_unit_test(s=
sl_test_reject_null_in_cert_subject),</span><br><span>         cmocka_unit_=
test(ssl_test_escape_rfc_2253_chars_in_subject),</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+        cmocka_unit_test(ssl_test_escape_ctrl_=
chars_in_subject),</span><br><span>         cmocka_unit_test(ssl_test_extra=
ct_peer_info),</span><br><span>         cmocka_unit_test(test_acc_parse_cli=
ent_messages),</span><br><span>         cmocka_unit_test(test_parse_acc_par=
ameters),</span><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2441?usp=3Demail">change 2441</a>=2E To unsubscribe,=
 or for help writing mail filters, visit <a href=3D"https://gerrit=2Eopenvp=
n=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D=
"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemt=
ype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https=
://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2441?usp=3Demail"/><meta itemprop=3D"=
name" content=3D"View Change"/></div></div>

<div style=3D"display:none"> G=
errit-MessageType: newchange </div>
<div style=3D"display:none"> Gerrit-Pro=
ject: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master </d=
iv>
<div style=3D"display:none"> Gerrit-Change-Id: I4acfbc56e62b741c0db77a3=
aee062c321a4d8a18 </div>
<div style=3D"display:none"> Gerrit-Change-Number:=
 2441 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 1 </div>
<div st=
yle=3D"display:none"> Gerrit-Owner: Hansaem Wi &lt;hansaemw@gmail=2Ecom&gt;=
 </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne=
-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: o=
penvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div st=
yle=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc25=
49=2Eorg&gt; </div>

</body></html>
--5degNb3ZMIM=--


--===============8821449296118881927==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============8821449296118881927==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============8821449296118881927==--

