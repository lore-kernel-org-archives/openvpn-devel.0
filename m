Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB987606A31A
	for <openvpn-devel@archiver.kernel.org>; Tue, 22 Dec 2026 20:37:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=aKQog7GV;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=liN6mXXI;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=dzxRrlrO;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=GPwg21ud
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=eiq/tdp66XM8rjsD9rHeh3MkPK7YMwiW+S7XbA2OFIU=; b=aKQog7GVAXAlqqA5u5dBxfnbVj
	Yb1qkJD1pfJkukcCFzVRmTXGSdAAgazhTVj0r1qxKUD21fUm1GzsH/fU3knY9W8tTdUwpe9B0dM2s
	7w5KYaRxOUsJcCz43g4YtNQrXs42uEGtopEZEqUWkadQrN5bKrIQo2fH4L7NE+uyIkps=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xg6cH-000000007IL-47I3;
	Tue, 22 Dec 2026 20:37:49 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xg6cB-000000007Hn-2da4
 for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 20:37:43 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:Date:From
 :Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=+58AL0T+y+7pL+W+zqrYQ55o17b3UNf+0/TkFUwJ/Is=; b=liN6mXXIhp4hoo///k5fnjjXw8
 F1l0/F+FPooR/pkEBMwJaaL8NSYAHRWB8MD8GHtuirP55B3ZgU4bg3feyLh+gZkBav66rsR84LFA9
 j5OepfPDHDcZzqxVO73VyrSDE0vCpLk0xfTaoKogf/fl5kd/COXx8XQSAVkA6NMbO8P0=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:Date:From:Sender:To:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=+58AL0T+y+7pL+W+zqrYQ55o17b3UNf+0/TkFUwJ/Is=; b=dzxRrlrOntqcYwNPHQyVTKppDm
 bhqQWAJfBIUqDCLZ9q/+nwbIWVcVxDe6w3voIbdQyZduF9mHtGw0K/cIIXXYcsFIBtzrttcvF5cRR
 5e2w/Rp4VWoOlWprSYzfJcnTH9RGAAbj4xZnt/JbhtQRWx+KEDQDCPBnQnwbP7ZtpR50=;
Received: from mail-wr1-f48.google.com ([209.85.221.48])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xg6c9-000000004fz-1n3B for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 20:37:43 +0000
Received: by mail-wr1-f48.google.com with SMTP id
 ffacd0b85a97d-4eeeb4fbd5aso722087f8f.0
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 22 Dec 2026 12:37:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797971855; x=1798576655; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :date:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=+58AL0T+y+7pL+W+zqrYQ55o17b3UNf+0/TkFUwJ/Is=;
 b=GPwg21udUX8118JjQfSNMLSt+KdMwAyE23yTTIZEFAS/JZgtLGHyDed1Ltamg9jdBZ
 bJIGK5ZB0whAlZ7jDjbe+9yJ/72T8xm8BhcMALdvJTmgUZ53YINOTQW+hDuxXyXaYNFn
 C63iyqd8YHM4ln2Qo5LabYsTQtZDlxxWH8+XEoMJLng3o5QCNQSN2EkLGfkWqU0Pwb/L
 UhXsLfGL50W8WhDzZB4EBkgm5DbbD0ojCDMGgrEYDmHqBeHZdU7BhXq1PNq1RQrDhJEx
 rg3mRswra8KNkONB8BdIi6c2VWTFQmPeH8C7QPhW+7/73HfJEo7Dh7dfYpL137cegA1B
 4DVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797971855; x=1798576655;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=+58AL0T+y+7pL+W+zqrYQ55o17b3UNf+0/TkFUwJ/Is=;
 b=h0XNwvEeBFDzX6HTAniujfUzaPZ55tpJ7zsLlXFn9c1WthmH8CAVtgW2D6lrCHEKnz
 /jutN9OrCEsNEZhxyKGj26WOFrZFRTCe1iZoZZFt4AysQzocPpaTSG3jx6Iba0IybBIN
 hYPMLuCO8H56XstB09jDDQ2Ov4yX1oseQIAxyiyaYjOUHyGLALCpmi9NfjfzWmJHLPxw
 ylMebimZmjQWzQHPn+7egiKcfEhibDYhJhSGpecM7JkFGld9XD6qppYQ3bSLKcPnfihg
 OOPYj6R/FD4vxRTfpeWG5saLdKLBFbd8dCYqTewh04Vzwutvam8VGDCSTNKRfmpQw2rd
 hQCg==
X-Gm-Message-State: AB4q+uH/kdkDrSdq3V0/99jACif0we9yfMHApe70aqK5KCj12nHNToHc
 szT3OflXDocnJslMgK0Yo+j/vcUvH5fdslSxu6Q40r0hZFcBwZEcZr7fQvvxP5PPUqj2gZP5eCb
 4FnBUqaFzImmlYHSrcPMCJihnT0K4JTFsnPt6b5GfCGbVR79RN280rRk/i/wJLwUqZCE9Kh+9gt
 HouiBNUA==
X-Gm-Gg: AZFdTZeixbxaepkbOW5jK4lhS17AwusZFmb/wOmch45rio6X09/lc8WiucedLvyZmA7
 6nrAzAZl5r5aQoTv0yKwIOnL5y/TtW2B2SQiOQ6KBfydnhwz+yW74JX0mwOLb1Zlhe1ZY1UGycg
 FXcUMGDqL+cM9roNfNGRNg6eCx/w4bxqm3vl16R/ZeV5+XPLuvbw3yXEH2kxXcx9YKu3sNv8zuE
 EvtFstx8I8Mk//p/d1BZmvCMx9yBY1S4LjbJ3xRaimab15D0lgSBF2vQC9TD3mW3+RPfgJrhjBI
 fJab+qNHluFUCgSsBYBbJVDUoHbwfEekRfXc79XqFVhQOb7FIoCZ6vsJD6LdGy7kwQDn0K8ILAm
 eCTFnT2W9AXc/g2ZEI1KSrS/BvJG+En+9O9qUpVvigeOmPQthgw0SqmIvrhZaLaumF0mhUjYHlh
 puF1tg/0rWOJmbS402OnGwKojgw67LYEH6qnldoumspNaJKlFVRXYoeUk/2N1hz6LFtsximO7t2
 g9eBD36cEzK45ikwftDiCz+14sGXS0xHktBHTCz2GAXAsCNK5hVONvAIk4N77lCeIk4ikuQMD7c
 U1e2XDVHNj1Od8bRAGuUHxgaeYVkKvb38jBWx63J5B3MAntyAANtnJyvhkqgntZs3+vh2tr+k/g
 pEVHksEvgTRa6BCzt5wvD5D+c8oGcqwn1RtmSEkDRs+lmMglb47G/fVJgZE+WWSQZCY8/SZli5a
 7gAOOlpbdZ7PafvZQQst3t0vI+KdexPAFmEP5y5AcTEazlwYJVRsBVzQh/TC0=
X-Received: by 2002:a05:600c:37c9:b0:4bd:c36a:5583 with SMTP id
 5b1f17b1804b1-4bdcf8c0f59mr59987375e9.15.1797971854354; 
 Tue, 22 Dec 2026 12:37:34 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae4edd25sm314725275e9.11.2026.12.22.12.37.33
 for <openvpn-devel@lists.sourceforge.net>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 12:37:34 -0800 (PST)
X-Google-Original-From: "Arne Schwabe (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 22 Dec 2026 20:37:33 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I71c881694bceb118e43ac1722e4455f3dabac2ca
X-Gerrit-Change-Number: 2466
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2466?usp=email>
X-Gerrit-Commit: 7a8c0bd0793b718b36d4b8db9fdeff7667583ade
References: <gerrit.1797971852000.I71c881694bceb118e43ac1722e4455f3dabac2ca@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3OTcxODUyMDAwLkk3MWM4ODE2OTRiY2ViMTE4ZTQzYWMxNzIyZTQ0NTVmM2RhYmFjMmNhQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <18f00ea7153d98a9a76cdbce655e6b697bebd771-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.0 (+)
X-Headers-End: 1xg6c9-000000004fz-1n3B
Subject: [Openvpn-devel] [L] Change in openvpn[master]: Add variables for
 the tls parameters to environment
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Arne Schwabe \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: arne-openvpn@rfc2549.org, openvpn-devel@lists.sourceforge.net
Cc: "Arne Schwabe \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============5269798750162692590=="
X-Spam-Status: No, score=-7.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,MISSING_HEADERS,
	SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============5269798750162692590==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="4alZ9JJt5jc="; charset=UTF-8

--4alZ9JJt5jc=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Arne Schwabe has uploaded this change for review=2E ( https://gerrit=2Eopen=
vpn=2Enet/c/openvpn/+/2466?usp=3Demail )


Change subject: Add variables fo=
r the tls parameters to environment
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E

Add variables for the tls parameters to environment
=

This lets scripts and management log the parameters of the TLS connection
=
established in a better way than just parsing the OpenVPN log output=2E

Ch=
ange-Id: I71c881694bceb118e43ac1722e4455f3dabac2ca
---
M doc/man-sections/s=
cript-options=2Erst
M src/openvpn/openssl_compat=2Eh
M src/openvpn/ssl=2Ec
=
M src/openvpn/ssl_backend=2Eh
M src/openvpn/ssl_mbedtls=2Ec
M src/openvpn/s=
sl_openssl=2Ec
M tests/unit_tests/openvpn/mock_ssl_dependencies=2Ec
M tests=
/unit_tests/openvpn/test_ssl=2Ec
8 files changed, 344 insertions(+), 3 dele=
tions(-)



  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/chan=
ges/66/2466/1

diff --git a/doc/man-sections/script-options=2Erst b/doc/man=
-sections/script-options=2Erst
index 474c7fd=2E=2E90ce71c 100644
--- a/doc/=
man-sections/script-options=2Erst
+++ b/doc/man-sections/script-options=2Er=
st
@@ -922,6 +922,16 @@
     Client connection timestamp, formatted as a un=
ix integer date/time
     value=2E Set prior to execution of the ``--client=
-connect`` script=2E
 
+:code:`tls_cipher`
+    The negotiated cipher for t=
he TLS connection=2E This prefers the IANA
+    name over the OpenSSL name =
if available=2E
+
+:code:`tls_version`
+    The TLS version that has been n=
egotiated for the TLS connection=2E
+
+:code:`tls_group`
+    The TLS group=
 that is used for the TLS connection=2E
+
 :code:`tls_digest_{n}` / :code:`=
tls_digest_sha256_{n}`
     Contains the certificate SHA1 / SHA256 fingerpr=
int, where ``n`` is the
     verification level=2E Only set for TLS connect=
ions=2E Set prior to execution
diff --git a/src/openvpn/openssl_compat=2Eh =
b/src/openvpn/openssl_compat=2Eh
index ae182d2=2E=2Ee5df617 100644
--- a/sr=
c/openvpn/openssl_compat=2Eh
+++ b/src/openvpn/openssl_compat=2Eh
@@ -205,6=
 +205,20 @@
     int nid =3D (int)SSL_get_negotiated_group(s);
     return =
SSL_group_to_name(s, nid);
 }
+#elif defined(OPENSSL_IS_AWSLC)
+static inli=
ne const char *
+SSL_get0_group_name(SSL *s)
+{
+    int nid =3D SSL_get_ne=
gotiated_group(s);
+
+    /* if it is an unknown group, handle the same as =
not being able to
+     * get a group */
+    if (nid & TLSEXT_nid_unknown)=

+    {
+        return NULL;
+    }
+    return OBJ_nid2sn(nid);
+}
 #endi=
f
 
 /* Introduced in OpenSSL 3=2E6=2E0 */
diff --git a/src/openvpn/ssl=2Ec=
 b/src/openvpn/ssl=2Ec
index 86543e8=2E=2E077a335 100644
--- a/src/openvpn/=
ssl=2Ec
+++ b/src/openvpn/ssl=2Ec
@@ -2320,6 +2320,28 @@
     }
 }
 
+stati=
c void
+export_tls_session_parameters(struct tls_session *session)
+{
+    =
const char *tls_group =3D tls_get_group_name(&session->key[KS_PRIMARY]=2Eks=
_ssl);
+    if (tls_group)
+    {
+        setenv_str(session->opt->es, "tl=
s_group", tls_group);
+    }
+
+    const char *tls_version =3D tls_get_tls=
_version(&session->key[KS_PRIMARY]=2Eks_ssl);
+    if (tls_version)
+    {
=
+        setenv_str(session->opt->es, "tls_version", tls_version);
+    }
+=

+    const char *tls_cipher =3D tls_get_negotiated_cipher(&session->key[KS=
_PRIMARY]=2Eks_ssl);
+    if (tls_cipher)
+    {
+        setenv_str(sessio=
n->opt->es, "tls_cipher", tls_cipher);
+    }
+}
+
 /**
  * Handle reading =
key data, peer-info, username/password, OCC
  * from the TLS control channe=
l (cleartext)=2E
@@ -2410,6 +2432,7 @@
     }
 
     determine_common_acc_p=
rotocols(multi, session);
+    export_tls_session_parameters(session);
 
  =
   if (username_len < 0 || password_len < 0)
     {
diff --git a/src/openvp=
n/ssl_backend=2Eh b/src/openvpn/ssl_backend=2Eh
index b4604ea=2E=2E866100d =
100644
--- a/src/openvpn/ssl_backend=2Eh
+++ b/src/openvpn/ssl_backend=2Eh
=
@@ -535,4 +535,26 @@
  */
 const char *get_ssl_library_version(void);
 
+/*=
*
+ * Returns the name of negotiated group for the TLS session
+ *
+ * @par=
am ks_ssl the TLS context
+ * @return a group name or NULL if not supported=

+ */
+const char *
+tls_get_group_name(struct key_state_ssl *ks_ssl);
+
+/=
**
+ * Return the TLS version as string in the OpenSSL format:
+ * e=2Eg=2E=
 TLSv1=2E3, TLSv1=2E0 etc=2E
+ */
+const char *
+tls_get_tls_version(struct=
 key_state_ssl *ks_ssl);
+
+/**
+ * Returns the negotiated TLS cipher
+ */
=
+const char *
+tls_get_negotiated_cipher(struct key_state_ssl *ks_ssl);
+
 =
#endif /* SSL_BACKEND_H_ */
diff --git a/src/openvpn/ssl_mbedtls=2Ec b/src/=
openvpn/ssl_mbedtls=2Ec
index b679fb7=2E=2Ee0a3f59 100644
--- a/src/openvpn=
/ssl_mbedtls=2Ec
+++ b/src/openvpn/ssl_mbedtls=2Ec
@@ -1270,4 +1270,22 @@
 =
    return; /* no external key provider in mbedTLS build */
 }
 
+const cha=
r *
+tls_get_group_name(struct key_state_ssl *ks_ssl)
+{
+    /* mbed TLS d=
oes not seem to offer an API to return the negotiated group */
+    return =
NULL;
+}
+
+const char *
+tls_get_tls_version(struct key_state_ssl *ks_ssl)=

+{
+    return mbedtls_ssl_get_version(ks_ssl->ctx);
+}
+
+const char *
+t=
ls_get_negotiated_cipher(struct key_state_ssl *ks_ssl)
+{
+    return mbedt=
ls_ssl_get_ciphersuite(ks_ssl->ctx);
+}
 #endif /* defined(ENABLE_CRYPTO_MB=
EDTLS) */
diff --git a/src/openvpn/ssl_openssl=2Ec b/src/openvpn/ssl_openss=
l=2Ec
index 41ec9c3=2E=2E51af288 100644
--- a/src/openvpn/ssl_openssl=2Ec
+=
++ b/src/openvpn/ssl_openssl=2Ec
@@ -2527,6 +2527,49 @@
 }
 #endif
 
+#if O=
PENSSL_VERSION_NUMBER >=3D 0x30000000L || defined(OPENSSL_IS_AWSLC)
+const =
char *
+tls_get_group_name(struct key_state_ssl *ks_ssl)
+{
+    return SSL=
_get0_group_name(ks_ssl->ssl);
+}
+#else
+const char *
+tls_get_group_name(=
struct key_state_ssl *ks_ssl)
+{
+    return NULL;
+}
+#endif
+
+
+const ch=
ar *
+tls_get_tls_version(struct key_state_ssl *ks_ssl)
+{
+    return SSL_=
get_version(ks_ssl->ssl);
+}
+
+const char *
+tls_get_negotiated_cipher(str=
uct key_state_ssl *ks_ssl)
+{
+    const SSL_CIPHER *cipher =3D SSL_get_cur=
rent_cipher(ks_ssl->ssl);
+    if (!cipher)
+    {
+        return NULL;
+ =
   }
+
+    const char *cipher_name =3D SSL_CIPHER_get_name(cipher);
+    c=
onst tls_cipher_name_pair *pair =3D tls_get_cipher_name_pair(cipher_name, s=
trlen(cipher_name));
+    if (pair)
+    {
+        return pair->iana_name;=

+    }
+    else
+    {
+        return cipher_name;
+    }
+}
+
+
 /* ***=
***********************************
  *
  * Information functions
diff --gi=
t a/tests/unit_tests/openvpn/mock_ssl_dependencies=2Ec b/tests/unit_tests/o=
penvpn/mock_ssl_dependencies=2Ec
index 65e4635=2E=2Ed8fe503 100644
--- a/te=
sts/unit_tests/openvpn/mock_ssl_dependencies=2Ec
+++ b/tests/unit_tests/ope=
nvpn/mock_ssl_dependencies=2Ec
@@ -56,13 +56,12 @@
 cert_hash_remember(stru=
ct tls_session *session, const int cert_depth,
                    const st=
ruct buffer *cert_hash)
 {
-    assert_false(true);
 }
 
 result_t
 verify_=
cert(struct tls_session *session, openvpn_x509_cert_t *cert, int cert_depth=
)
 {
-    return FAILURE;
+    return SUCCESS;
 }
 
 void
diff --git a/test=
s/unit_tests/openvpn/test_ssl=2Ec b/tests/unit_tests/openvpn/test_ssl=2Ec
i=
ndex 9a28a9d=2E=2E8fdd8bd 100644
--- a/tests/unit_tests/openvpn/test_ssl=2E=
c
+++ b/tests/unit_tests/openvpn/test_ssl=2Ec
@@ -132,6 +132,37 @@
     "cY=
mo67DlvSOi496T3zrgvp1HKfHD5ohMyvzw0+e8lmjJqJjn+PegMkM=3D\n"
     "-----END =
PRIVATE KEY-----\n";
 
+/* Server certificate
+ * generated using
+ *
+ * o=
penssl req -x509 -newkey ec -pkeyopt ec_paramgen_curve:secp384r1 -keyout - =
\
+ * -noenc -sha256 -days 3650 -subj '/CN=3Dovpn-test-server-secp384r1'  -=
nodes \
+ * -addext 'subjectAltName=3DDNS:unittest-server=2Eexample=2Ecom' =
\
+ * -addext 'extendedKeyUsage=3DserverAuth'
+ */
+static const char *cons=
t unittest_cert_server =3D
+    "-----BEGIN CERTIFICATE-----\n"
+    "MIIB+=
DCCAX6gAwIBAgIUVNDrEbqsJFBzNCJyEJ1lQ1etFAQwCgYIKoZIzj0EAwIw\n"
+    "JTEjMC=
EGA1UEAwwab3Zwbi10ZXN0LXNlcnZlci1zZWNwMzg0cjEwHhcNMjYxMjIy\n"
+    "MjAwMzU=
yWhcNMzYxMjE5MjAwMzUyWjAlMSMwIQYDVQQDDBpvdnBuLXRlc3Qtc2Vy\n"
+    "dmVyLXNl=
Y3AzODRyMTB2MBAGByqGSM49AgEGBSuBBAAiA2IABNyC8BNatLDX1OGG\n"
+    "+GXepenSq=
jUfxzp8RrH2kE6n4MAFB+g0UWsb0MobIpw7CeN3AAAUYHdLS0NdiHaz\n"
+    "U8wEk+CjVy=
clxOH5+NEuLAPLFLd2fYyOTositgY/qBYxmINLo6NvMG0wHQYDVR0O\n"
+    "BBYEFK77vfx=
q8Uyd6a/Oaj1yTF7uLFrYMA8GA1UdEwEB/wQFMAMBAf8wJgYDVR0R\n"
+    "BB8wHYIbdW5p=
dHRlc3Qtc2VydmVyLmV4YW1wbGUuY29tMBMGA1UdJQQMMAoGCCsG\n"
+    "AQUFBwMBMAoGC=
CqGSM49BAMCA2gAMGUCMQC/WdHz/ump/zrvVUVi2VBH198+HUEk\n"
+    "cyWJ5WModJkQc8=
B41JL+JTbNX62EtwM8Da0CMC6YbgSbZvCsg5SQTW3pJ8R0NLVM\n"
+    "Qyd84vgdJv7hbq/=
Yy+1Aw//Fuym7JJPtRtTNUw=3D=3D\n"
+    "-----END CERTIFICATE-----\n";
+
+sta=
tic const char *const unittest_key_server =3D
+    "-----BEGIN PRIVATE KEY-=
----\n"
+    "MIG2AgEAMBAGByqGSM49AgEGBSuBBAAiBIGeMIGbAgEBBDAGLjLho5uLQGeVJ=
2Nt\n"
+    "Dk/TQDG0k8wBWugHPMgL0r1u+4pkN9M5p2HYsRtSR4o5MiOhZANiAATcgvATWr=
Sw\n"
+    "19Thhvhl3qXp0qo1H8c6fEax9pBOp+DABQfoNFFrG9DKGyKcOwnjdwAAFGB3S0t=
D\n"
+    "XYh2s1PMBJPgo1cnJcTh+fjRLiwDyxS3dn2Mjk6LIrYGP6gWMZiDS6M=3D\n"
+ =
   "-----END PRIVATE KEY-----\n";
+
 
 static struct
 {
@@ -1145,6 +1176,18=
6 @@
     gc_free(&gc);
 }
 
+static inline bool
+xfer_oneway(struct key_st=
ate_ssl *sender, struct key_state_ssl *recv, struct buffer *send_recv_buf)
=
+{
+    uint8_t ct_buf[1024];
+    struct buffer ct_buffer =3D { 0 };
+    =
buf_set_write(&ct_buffer, ct_buf, sizeof(ct_buf));
+
+    int ret =3D key_s=
tate_read_ciphertext(sender, &ct_buffer);
+    assert_int_not_equal(ret, -1=
);
+
+    if (ret =3D=3D 1)
+    {
+        assert_int_equal(key_state_writ=
e_ciphertext(recv, &ct_buffer), 1);
+    }
+
+    int ret_read =3D key_stat=
e_read_plaintext(sender, send_recv_buf);
+    if (ret_read =3D=3D -1)
+    =
{
+        msg(M_INFO, "error during key_state_read_plaintext");
+        r=
eturn false;
+    }
+
+    if (ret =3D=3D 1 || ret_read =3D=3D 1)
+    {
+ =
       return true;
+    }
+
+    return false;
+}
+
+static void
+xfer(str=
uct key_state_ssl *sender, struct key_state_ssl *receiver, struct buffer *s=
end_read_buf, struct buffer *recv_read_buf)
+{
+    while (xfer_oneway(send=
er, receiver, send_read_buf) || xfer_oneway(receiver, sender, recv_read_buf=
))
+    {
+        /* as long as both sides exchange data, keep passing dat=
a back and forth */
+    }
+}
+
+/* Helper to make the function to free
+ *=
 the context*/
+static void
+tls_ctx_free_helper(void *ctx)
+{
+    tls_ctx=
_free(ctx);
+    free(ctx);
+}
+
+struct key_state_ssl *
+init_keystate_ssl=
(struct gc_arena *gc, bool is_server)
+{
+    struct tls_root_ctx *ctx;
+  =
  ALLOC_OBJ_CLEAR(ctx, struct tls_root_ctx);
+
+    tls_ctx_new(ctx);
+
+  =
  /* use default profile=2E mbed TLS requires this to work */
+    tls_ctx_=
set_cert_profile(ctx, NULL);
+
+    if (is_server)
+    {
+        tls_ctx_=
load_cert_file(ctx, unittest_cert_server, true);
+        assert_int_equal(=
tls_ctx_load_priv_file(ctx, unittest_key_server, true), 0);
+    }
+    els=
e
+    {
+        tls_ctx_load_cert_file(ctx, unittest_cert, true);
+      =
  assert_int_equal(tls_ctx_load_priv_file(ctx, unittest_key, true), 0);
+  =
  }
+    assert_true(tls_ctx_initialised(ctx));
+    gc_addspecial(ctx, &tl=
s_ctx_free_helper, gc);
+
+    struct key_state_ssl *ks_ssl;
+    ALLOC_OBJ=
_CLEAR_GC(ks_ssl, struct key_state_ssl, gc);
+
+    struct tls_session *ses=
sion;
+    ALLOC_OBJ_CLEAR_GC(session, struct tls_session, gc);
+
+    stru=
ct tls_options *tls_opt;
+    ALLOC_OBJ_CLEAR_GC(tls_opt, struct tls_option=
s, gc);
+
+    /* session is used for the verify callback=2E We disable cer=
tificate
+     * check here together with the verify_cert function
+     * =
in mock_ssl_dependencies=2Ec */
+    session->opt =3D tls_opt;
+    session=
->opt->ssl_ctx =3D ctx;
+    session->opt->verify_hash_no_ca =3D true;
+
+ =
   // assert_true(tls_ctx_set_options(ctx, SSLF_CLIENT_CERT_OPTIONAL));
+
+=
    key_state_ssl_init(ks_ssl, ctx, is_server, session);
+    return ks_ssl=
;
+}
+
+static void
+test_ssl_handshake(void **state)
+{
+    mock_set_prin=
t_debug_level(1023);
+    x_debug_level =3D 7;
+    (void)state;
+    struc=
t gc_arena gc =3D gc_new();
+
+
+    struct key_state_ssl *ks_ssl_client =
=3D init_keystate_ssl(&gc, false);
+    struct key_state_ssl *ks_ssl_server=
 =3D init_keystate_ssl(&gc, true);
+
+
+    const int max_ssl_iterations =
=3D 50;
+
+    struct buffer read_client =3D alloc_buf_gc(1024, &gc);
+    =
struct buffer read_server =3D alloc_buf_gc(1024, &gc);
+
+    buf_clear(&re=
ad_client);
+    buf_clear(&read_server);
+
+    for (int i =3D 0; i < max_=
ssl_iterations; i++)
+    {
+        xfer(ks_ssl_client, ks_ssl_server, &re=
ad_client, &read_server);
+    }
+
+    assert_int_equal(buf_len(&read_clie=
nt), 0);
+    assert_int_equal(buf_len(&read_server), 0);
+
+    /* check i=
f our TLS connection is established and can exchange data */
+    const cha=
r *hello_world =3D "hello world!";
+    const char *hello_back =3D "hello b=
ack from server";
+
+    assert_int_equal(key_state_write_plaintext_const(k=
s_ssl_client, (uint8_t *)hello_world, (int)strlen(hello_world)), 1);
+    a=
ssert_int_equal(key_state_write_plaintext_const(ks_ssl_server, (uint8_t *)h=
ello_back, (int)strlen(hello_back)), 1);
+
+    for (int i =3D 0; i < 5; i+=
+)
+    {
+        xfer(ks_ssl_client, ks_ssl_server, &read_client, &read_s=
erver);
+    }
+
+    assert_string_equal(buf_cstr(&read_server), hello_wor=
ld);
+    assert_string_equal(buf_cstr(&read_client), hello_back);
+
+    c=
onst char *tls_version =3D tls_get_tls_version(ks_ssl_client);
+    const c=
har *tls_version_serv =3D tls_get_tls_version(ks_ssl_server);
+
+    assert=
_string_equal(tls_version, tls_version_serv);
+    assert_string_equal(tls_=
version, "TLSv1=2E3");
+
+    const char *tls_group =3D tls_get_group_name(=
ks_ssl_client);
+
+#if !defined(ENABLE_CRYPTO_MBEDTLS) && !defined(LIBRESSL=
_VERSION_NUMBER)
+    /* TLS group is not implemented in mbed TLS or LibreS=
SL */
+    /* Expected groups: FIPS (secp256r1), common hybrid PQC group (X=
25519MLKEM768),
+     * common non-PCQ group (X25519) */
+    const char *t=
ls_group_serv =3D tls_get_group_name(ks_ssl_server);
+    assert_string_equ=
al(tls_group, tls_group_serv);
+
+    if (strcmp(tls_group, "secp256r1") &&=
 strcmp(tls_group, "X25519MLKEM768")
+        && strcmp(tls_group, "x25519"=
))
+    {
+        assert_string_equal(tls_group, "(uncommon cipher or erro=
r)");
+    }
+#else
+    assert_null(tls_group);
+#endif
+
+    const char =
*tls_cipher =3D tls_get_negotiated_cipher(ks_ssl_client);
+    const char *=
tls_cipher_serv =3D tls_get_negotiated_cipher(ks_ssl_server);
+
+    assert=
_string_equal(tls_cipher, tls_cipher_serv);
+    /* in mbed TLS TLS cipher =
does not seem to work and always returns NULL=2E */
+    if (strcmp(tls_cip=
her, "TLS_AES_256_GCM_SHA384") && strcmp(tls_cipher, "TLS_CHACHA20_POLY1305=
_SHA256")
+        && strcmp(tls_cipher, "TLS_AES_128_GCM_SHA256")
+       =
 && strcmp(tls_cipher, "TLS1-3-CHACHA20-POLY1305-SHA256"))
+    {
+        =
assert_string_equal(tls_cipher, "(unexpected tls cipher in unit test");
+  =
  }
+
+    key_state_ssl_free(ks_ssl_client);
+    key_state_ssl_free(ks_ss=
l_server);
+
+    gc_free(&gc);
+}
+
 int
 main(void)
 {
@@ -1178,7 +1389,8=
 @@
         cmocka_unit_test(test_parse_acc_parameters),
         cmocka_u=
nit_test(test_acc_common_protocols),
         cmocka_unit_test(test_acc_sen=
d_message),
-        cmocka_unit_test(test_list_intersection)
+        cmoc=
ka_unit_test(test_list_intersection),
+        cmocka_unit_test(test_ssl_ha=
ndshake)
     };
 
 #if defined(ENABLE_CRYPTO_OPENSSL)

-- 
To view, visit =
https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2466?usp=3Demail
To unsubscribe,=
 or for help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/set=
tings?usp=3Demail

Gerrit-MessageType: newchange
Gerrit-Project: openvpn
Ge=
rrit-Branch: master
Gerrit-Change-Id: I71c881694bceb118e43ac1722e4455f3daba=
c2ca
Gerrit-Change-Number: 2466
Gerrit-PatchSet: 1
Gerrit-Owner: Arne Schwa=
be <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lis=
ts=2Esourceforge=2Enet>

--4alZ9JJt5jc=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Arne Schwabe has =
uploaded this change for <strong>review</strong>=2E</p><p><a href=3D"https:=
//gerrit=2Eopenvpn=2Enet/c/openvpn/+/2466?usp=3Demail">View Change</a></p><=
pre class=3D"blocks" style=3D"font-family: monospace,monospace; white-space=
: pre-wrap;">Add variables for the tls parameters to environment<br><br>Thi=
s lets scripts and management log the parameters of the TLS connection<br>e=
stablished in a better way than just parsing the OpenVPN log output=2E<br><=
br>Change-Id: I71c881694bceb118e43ac1722e4455f3dabac2ca<br>---<br>M doc/man=
-sections/script-options=2Erst<br>M src/openvpn/openssl_compat=2Eh<br>M src=
/openvpn/ssl=2Ec<br>M src/openvpn/ssl_backend=2Eh<br>M src/openvpn/ssl_mbed=
tls=2Ec<br>M src/openvpn/ssl_openssl=2Ec<br>M tests/unit_tests/openvpn/mock=
_ssl_dependencies=2Ec<br>M tests/unit_tests/openvpn/test_ssl=2Ec<br>8 files=
 changed, 344 insertions(+), 3 deletions(-)<br><br></pre><pre class=3D"bloc=
ks" style=3D"font-family: monospace,monospace; white-space: pre-wrap;">git =
pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/66/2466/1</pre=
><pre style=3D"font-family: monospace,monospace; white-space: pre-wrap;"><s=
pan>diff --git a/doc/man-sections/script-options=2Erst b/doc/man-sections/s=
cript-options=2Erst</span><br><span>index 474c7fd=2E=2E90ce71c 100644</span=
><br><span>--- a/doc/man-sections/script-options=2Erst</span><br><span>+++ =
b/doc/man-sections/script-options=2Erst</span><br><span>@@ -922,6 +922,16 @=
@</span><br><span>     Client connection timestamp, formatted as a unix int=
eger date/time</span><br><span>     value=2E Set prior to execution of the =
``--client-connect`` script=2E</span><br><span> </span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+:code:`tls_cipher`</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    The negotiated cipher for the TLS connectio=
n=2E This prefers the IANA</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    name over the OpenSSL name if available=2E</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+:code:`tls_version`</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    The TLS version that has been negotiated for the TLS con=
nection=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+:code:`tls_group`</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    The TLS group that is used=
 for the TLS connection=2E</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+</span><br><span> :code:`tls_digest_{n}` / :code:`tls_digest_sha256_=
{n}`</span><br><span>     Contains the certificate SHA1 / SHA256 fingerprin=
t, where ``n`` is the</span><br><span>     verification level=2E Only set f=
or TLS connections=2E Set prior to execution</span><br><span>diff --git a/s=
rc/openvpn/openssl_compat=2Eh b/src/openvpn/openssl_compat=2Eh</span><br><s=
pan>index ae182d2=2E=2Ee5df617 100644</span><br><span>--- a/src/openvpn/ope=
nssl_compat=2Eh</span><br><span>+++ b/src/openvpn/openssl_compat=2Eh</span>=
<br><span>@@ -205,6 +205,20 @@</span><br><span>     int nid =3D (int)SSL_ge=
t_negotiated_group(s);</span><br><span>     return SSL_group_to_name(s, nid=
);</span><br><span> }</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+#elif defined(OPENSSL_IS_AWSLC)</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+static inline const char *</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+SSL_get0_group_name(SSL *s)</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    int nid =3D SSL_get_negotiated_group(s);</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    /* if it is an unknown group, handle the same as not b=
eing able to</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     * =
get a group */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    i=
f (nid &amp; TLSEXT_nid_unknown)</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
       return NULL;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    return OBJ=
_nid2sn(nid);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</spa=
n><br><span> #endif</span><br><span> </span><br><span> /* Introduced in Ope=
nSSL 3=2E6=2E0 */</span><br><span>diff --git a/src/openvpn/ssl=2Ec b/src/op=
envpn/ssl=2Ec</span><br><span>index 86543e8=2E=2E077a335 100644</span><br><=
span>--- a/src/openvpn/ssl=2Ec</span><br><span>+++ b/src/openvpn/ssl=2Ec</s=
pan><br><span>@@ -2320,6 +2320,28 @@</span><br><span>     }</span><br><span=
> }</span><br><span> </span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+static void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+export=
_tls_session_parameters(struct tls_session *session)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    const char *tls_group =3D tls_get_group_name(&amp;sessi=
on-&gt;key[KS_PRIMARY]=2Eks_ssl);</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    if (tls_group)</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
       setenv_str(session-&gt;opt-&gt;es, &quot;tls_group&quot;, tls_group)=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    const char *tls_version =3D tls_get_tls_version=
(&amp;session-&gt;key[KS_PRIMARY]=2Eks_ssl);</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    if (tls_version)</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+        setenv_str(session-&gt;opt-&gt;es, &quot;tls_version&qu=
ot;, tls_version);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    const char *tls_cipher =3D tls=
_get_negotiated_cipher(&amp;session-&gt;key[KS_PRIMARY]=2Eks_ssl);</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    if (tls_cipher)</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        setenv_str(session-&gt;opt-&gt;es=
, &quot;tls_cipher&quot;, tls_cipher);</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><s=
pan> /**</span><br><span>  * Handle reading key data, peer-info, username/p=
assword, OCC</span><br><span>  * from the TLS control channel (cleartext)=
=2E</span><br><span>@@ -2410,6 +2432,7 @@</span><br><span>     }</span><br>=
<span> </span><br><span>     determine_common_acc_protocols(multi, session)=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    export_tls_ses=
sion_parameters(session);</span><br><span> </span><br><span>     if (userna=
me_len &lt; 0 || password_len &lt; 0)</span><br><span>     {</span><br><spa=
n>diff --git a/src/openvpn/ssl_backend=2Eh b/src/openvpn/ssl_backend=2Eh</s=
pan><br><span>index b4604ea=2E=2E866100d 100644</span><br><span>--- a/src/o=
penvpn/ssl_backend=2Eh</span><br><span>+++ b/src/openvpn/ssl_backend=2Eh</s=
pan><br><span>@@ -535,4 +535,26 @@</span><br><span>  */</span><br><span> co=
nst char *get_ssl_library_version(void);</span><br><span> </span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+/**</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+ * Returns the name of negotiated group for the TLS =
session</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+ * @param ks_ssl the TLS cont=
ext</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * @return a gro=
up name or NULL if not supported</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+ */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+con=
st char *</span><br><span style=3D"color: hsl(120, 100%, 40%);">+tls_get_gr=
oup_name(struct key_state_ssl *ks_ssl);</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+/**</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * Return the T=
LS version as string in the OpenSSL format:</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+ * e=2Eg=2E TLSv1=2E3, TLSv1=2E0 etc=2E</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+ */</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+const char *</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+tls_get_tls_version(struct key_state_ssl *ks_ssl);</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+/**</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+ * Returns the negotiated TLS cipher</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+ */</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+const char *</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+tls_get_negotiated_cipher(struct key_state_ssl *ks_ssl);</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span> #endif /=
* SSL_BACKEND_H_ */</span><br><span>diff --git a/src/openvpn/ssl_mbedtls=2E=
c b/src/openvpn/ssl_mbedtls=2Ec</span><br><span>index b679fb7=2E=2Ee0a3f59 =
100644</span><br><span>--- a/src/openvpn/ssl_mbedtls=2Ec</span><br><span>++=
+ b/src/openvpn/ssl_mbedtls=2Ec</span><br><span>@@ -1270,4 +1270,22 @@</spa=
n><br><span>     return; /* no external key provider in mbedTLS build */</s=
pan><br><span> }</span><br><span> </span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+const char *</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+tls_get_group_name(struct key_state_ssl *ks_ssl)</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    /* mbed TLS does not seem to offer an API to return =
the negotiated group */</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    return NULL;</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+const char *</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+tls_get_tls_version(struct key_state_ssl =
*ks_ssl)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    return mbedtls_ssl_get_ve=
rsion(ks_ssl-&gt;ctx);</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+const char *</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+tls_get_negotiated_cipher(struct key_stat=
e_ssl *ks_ssl)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    return mbedtls_ssl_=
get_ciphersuite(ks_ssl-&gt;ctx);</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+}</span><br><span> #endif /* defined(ENABLE_CRYPTO_MBEDTLS) */=
</span><br><span>diff --git a/src/openvpn/ssl_openssl=2Ec b/src/openvpn/ssl=
_openssl=2Ec</span><br><span>index 41ec9c3=2E=2E51af288 100644</span><br><s=
pan>--- a/src/openvpn/ssl_openssl=2Ec</span><br><span>+++ b/src/openvpn/ssl=
_openssl=2Ec</span><br><span>@@ -2527,6 +2527,49 @@</span><br><span> }</spa=
n><br><span> #endif</span><br><span> </span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+#if OPENSSL_VERSION_NUMBER &gt;=3D 0x30000000L || defined=
(OPENSSL_IS_AWSLC)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+c=
onst char *</span><br><span style=3D"color: hsl(120, 100%, 40%);">+tls_get_=
group_name(struct key_state_ssl *ks_ssl)</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    return SSL_get0_group_name(ks_ssl-&gt;ssl);</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+#else</span><br><span style=3D"color: hsl(120, 100%, 40%);">+c=
onst char *</span><br><span style=3D"color: hsl(120, 100%, 40%);">+tls_get_=
group_name(struct key_state_ssl *ks_ssl)</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    return NULL;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+const char *</span><br><span style=3D"color: hsl(120, 100%, 40%);">+t=
ls_get_tls_version(struct key_state_ssl *ks_ssl)</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    return SSL_get_version(ks_ssl-&gt;ssl);</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+co=
nst char *</span><br><span style=3D"color: hsl(120, 100%, 40%);">+tls_get_n=
egotiated_cipher(struct key_state_ssl *ks_ssl)</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    const SSL_CIPHER *cipher =3D SSL_get_current_cipher(ks_ssl-&gt=
;ssl);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (!ciph=
er)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+        return NULL;</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    const char *cipher_name =3D SSL_CIPHER_get_name(cipher);=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    const tls_ciphe=
r_name_pair *pair =3D tls_get_cipher_name_pair(cipher_name, strlen(cipher_n=
ame));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (pair)=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+        return pair-&gt;iana_name=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    else</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+        return cipher_name;</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span> /* **=
************************************</span><br><span>  *</span><br><span>  =
* Information functions</span><br><span>diff --git a/tests/unit_tests/openv=
pn/mock_ssl_dependencies=2Ec b/tests/unit_tests/openvpn/mock_ssl_dependenci=
es=2Ec</span><br><span>index 65e4635=2E=2Ed8fe503 100644</span><br><span>--=
- a/tests/unit_tests/openvpn/mock_ssl_dependencies=2Ec</span><br><span>+++ =
b/tests/unit_tests/openvpn/mock_ssl_dependencies=2Ec</span><br><span>@@ -56=
,13 +56,12 @@</span><br><span> cert_hash_remember(struct tls_session *sessi=
on, const int cert_depth,</span><br><span>                    const struct =
buffer *cert_hash)</span><br><span> {</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-    assert_false(true);</span><br><span> }</span><br><span>=
 </span><br><span> result_t</span><br><span> verify_cert(struct tls_session=
 *session, openvpn_x509_cert_t *cert, int cert_depth)</span><br><span> {</s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">-    return FAILURE;</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    return SUCCESS;</spa=
n><br><span> }</span><br><span> </span><br><span> void</span><br><span>diff=
 --git a/tests/unit_tests/openvpn/test_ssl=2Ec b/tests/unit_tests/openvpn/t=
est_ssl=2Ec</span><br><span>index 9a28a9d=2E=2E8fdd8bd 100644</span><br><sp=
an>--- a/tests/unit_tests/openvpn/test_ssl=2Ec</span><br><span>+++ b/tests/=
unit_tests/openvpn/test_ssl=2Ec</span><br><span>@@ -132,6 +132,37 @@</span>=
<br><span>     &quot;cYmo67DlvSOi496T3zrgvp1HKfHD5ohMyvzw0+e8lmjJqJjn+PegMk=
M=3D\n&quot;</span><br><span>     &quot;-----END PRIVATE KEY-----\n&quot;;<=
/span><br><span> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+/*=
 Server certificate</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
 * generated using</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
*</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * openssl req -x5=
09 -newkey ec -pkeyopt ec_paramgen_curve:secp384r1 -keyout - \</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+ * -noenc -sha256 -days 3650 -su=
bj &#39;/CN=3Dovpn-test-server-secp384r1&#39;  -nodes \</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+ * -addext &#39;subjectAltName=3DDNS:un=
ittest-server=2Eexample=2Ecom&#39; \</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+ * -addext &#39;extendedKeyUsage=3DserverAuth&#39;</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+ */</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+static const char *const unittest_cert_se=
rver =3D</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    &quot;-=
----BEGIN CERTIFICATE-----\n&quot;</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    &quot;MIIB+DCCAX6gAwIBAgIUVNDrEbqsJFBzNCJyEJ1lQ1etFAQwCg=
YIKoZIzj0EAwIw\n&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    &quot;JTEjMCEGA1UEAwwab3Zwbi10ZXN0LXNlcnZlci1zZWNwMzg0cjEwHhcNMjYxMj=
Iy\n&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    &quot=
;MjAwMzUyWhcNMzYxMjE5MjAwMzUyWjAlMSMwIQYDVQQDDBpvdnBuLXRlc3Qtc2Vy\n&quot;</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    &quot;dmVyLXNlY3A=
zODRyMTB2MBAGByqGSM49AgEGBSuBBAAiA2IABNyC8BNatLDX1OGG\n&quot;</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    &quot;+GXepenSqjUfxzp8RrH2kE6=
n4MAFB+g0UWsb0MobIpw7CeN3AAAUYHdLS0NdiHaz\n&quot;</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    &quot;U8wEk+CjVyclxOH5+NEuLAPLFLd2fYyOTos=
itgY/qBYxmINLo6NvMG0wHQYDVR0O\n&quot;</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    &quot;BBYEFK77vfxq8Uyd6a/Oaj1yTF7uLFrYMA8GA1UdEwEB/wQ=
FMAMBAf8wJgYDVR0R\n&quot;</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    &quot;BB8wHYIbdW5pdHRlc3Qtc2VydmVyLmV4YW1wbGUuY29tMBMGA1UdJQQMMAo=
GCCsG\n&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    &q=
uot;AQUFBwMBMAoGCCqGSM49BAMCA2gAMGUCMQC/WdHz/ump/zrvVUVi2VBH198+HUEk\n&quot=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    &quot;cyWJ5WMo=
dJkQc8B41JL+JTbNX62EtwM8Da0CMC6YbgSbZvCsg5SQTW3pJ8R0NLVM\n&quot;</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    &quot;Qyd84vgdJv7hbq/Yy+1A=
w//Fuym7JJPtRtTNUw=3D=3D\n&quot;</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    &quot;-----END CERTIFICATE-----\n&quot;;</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+static const char *const unittest_key_server =3D</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    &quot;-----BEGIN PRIVAT=
E KEY-----\n&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   &quot;MIG2AgEAMBAGByqGSM49AgEGBSuBBAAiBIGeMIGbAgEBBDAGLjLho5uLQGeVJ2Nt\n=
&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    &quot;Dk/=
TQDG0k8wBWugHPMgL0r1u+4pkN9M5p2HYsRtSR4o5MiOhZANiAATcgvATWrSw\n&quot;</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    &quot;19Thhvhl3qXp0qo=
1H8c6fEax9pBOp+DABQfoNFFrG9DKGyKcOwnjdwAAFGB3S0tD\n&quot;</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    &quot;XYh2s1PMBJPgo1cnJcTh+fjRLiw=
DyxS3dn2Mjk6LIrYGP6gWMZiDS6M=3D\n&quot;</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    &quot;-----END PRIVATE KEY-----\n&quot;;</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span> </span><br><=
span> static struct</span><br><span> {</span><br><span>@@ -1145,6 +1176,186=
 @@</span><br><span>     gc_free(&amp;gc);</span><br><span> }</span><br><sp=
an> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+static inline b=
ool</span><br><span style=3D"color: hsl(120, 100%, 40%);">+xfer_oneway(stru=
ct key_state_ssl *sender, struct key_state_ssl *recv, struct buffer *send_r=
ecv_buf)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    uint8_t ct_buf[1024];</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct buffer ct_bu=
ffer =3D { 0 };</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
buf_set_write(&amp;ct_buffer, ct_buf, sizeof(ct_buf));</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    int ret =3D key_state_read_ciphertext(sender, &amp;ct_b=
uffer);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_i=
nt_not_equal(ret, -1);</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (ret =3D=
=3D 1)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+        assert_int_equal(ke=
y_state_write_ciphertext(recv, &amp;ct_buffer), 1);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    int ret_read =3D key_state_read_plaintext(sender, send_recv_buf);</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (ret_read =3D=3D =
-1)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+        msg(M_INFO, &quot;erro=
r during key_state_read_plaintext&quot;);</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+        return false;</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (r=
et =3D=3D 1 || ret_read =3D=3D 1)</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
        return true;</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    return false;</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+static void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+xfer=
(struct key_state_ssl *sender, struct key_state_ssl *receiver, struct buffe=
r *send_read_buf, struct buffer *recv_read_buf)</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    while (xfer_oneway(sender, receiver, send_read_buf) || xfer_o=
neway(receiver, sender, recv_read_buf))</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+        /* as long as both sides exchange data, keep passing data bac=
k and forth */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+/* Helper to make the function to free</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+ * the context*/</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+static void</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+tls_ctx_free_helper(void *ctx)</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    tls_ctx_free(ctx);</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    free(ctx);</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+struct key_state_ss=
l *</span><br><span style=3D"color: hsl(120, 100%, 40%);">+init_keystate_ss=
l(struct gc_arena *gc, bool is_server)</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    struct tls_root_ctx *ctx;</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    ALLOC_OBJ_CLEAR(ctx, struct tls_root_ctx);</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    tls_ctx_new(ctx);</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    /* use default profile=2E mbed TLS requires this to work */</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    tls_ctx_set_cert_profile(=
ctx, NULL);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    if (is_server)</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        tls_ctx_load_cert_file(ctx, unitt=
est_cert_server, true);</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+        assert_int_equal(tls_ctx_load_priv_file(ctx, unittest_key_serve=
r, true), 0);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    else</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+        tls_ctx_load_cert_file(ctx, unittest_=
cert, true);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
 assert_int_equal(tls_ctx_load_priv_file(ctx, unittest_key, true), 0);</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    assert_true(tls_ctx_initialised(ct=
x));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    gc_addspeci=
al(ctx, &amp;tls_ctx_free_helper, gc);</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    struct key_state_ssl *ks_ssl;</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    ALLOC_OBJ_CLEAR_GC(ks_ssl, struct key_state_ssl, gc);</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    struct tls_session *session;</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    ALLOC_OBJ_CLEAR_GC(sessi=
on, struct tls_session, gc);</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct=
 tls_options *tls_opt;</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    ALLOC_OBJ_CLEAR_GC(tls_opt, struct tls_options, gc);</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    /* session is used for the verify callback=2E We d=
isable certificate</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
    * check here together with the verify_cert function</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+     * in mock_ssl_dependencies=2Ec */<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    session-&gt;opt =
=3D tls_opt;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    ses=
sion-&gt;opt-&gt;ssl_ctx =3D ctx;</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    session-&gt;opt-&gt;verify_hash_no_ca =3D true;</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    // assert_true(tls_ctx_set_options(ctx, SSLF=
_CLIENT_CERT_OPTIONAL));</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    key_state_=
ssl_init(ks_ssl, ctx, is_server, session);</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    return ks_ssl;</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static void</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+test_ssl_handshake(void=
 **state)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    mock_set_print_debug_lev=
el(1023);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    x_debu=
g_level =3D 7;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    (=
void)state;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    stru=
ct gc_arena gc =3D gc_new();</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    struct key_state_ssl *ks_=
ssl_client =3D init_keystate_ssl(&amp;gc, false);</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    struct key_state_ssl *ks_ssl_server =3D i=
nit_keystate_ssl(&amp;gc, true);</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    const int max_ssl_ite=
rations =3D 50;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct buffer read_=
client =3D alloc_buf_gc(1024, &amp;gc);</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    struct buffer read_server =3D alloc_buf_gc(1024, &a=
mp;gc);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    buf_clear(&amp;read_client)=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    buf_clear(&amp=
;read_server);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    for (int i =3D 0; i =
&lt; max_ssl_iterations; i++)</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
    xfer(ks_ssl_client, ks_ssl_server, &amp;read_client, &amp;read_server);=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    assert_int_equal(buf_len(&amp;read_client), 0);<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal=
(buf_len(&amp;read_server), 0);</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* =
check if our TLS connection is established and can exchange data */</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    const char *hello_world=
 =3D &quot;hello world!&quot;;</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    const char *hello_back =3D &quot;hello back from server&quot=
;;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(key_state_write=
_plaintext_const(ks_ssl_client, (uint8_t *)hello_world, (int)strlen(hello_w=
orld)), 1);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    asse=
rt_int_equal(key_state_write_plaintext_const(ks_ssl_server, (uint8_t *)hell=
o_back, (int)strlen(hello_back)), 1);</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   for (int i =3D 0; i &lt; 5; i++)</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+        xfer(ks_ssl_client, ks_ssl_server, &amp;read_client, &amp;read_se=
rver);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    assert_string_equal(buf_cstr(&amp;read_ser=
ver), hello_world);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    assert_string_equal(buf_cstr(&amp;read_client), hello_back);</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    const char *tls_version =3D tls_get_tls_versi=
on(ks_ssl_client);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   const char *tls_version_serv =3D tls_get_tls_version(ks_ssl_server);</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    assert_string_equal(tls_version, tls_=
version_serv);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    a=
ssert_string_equal(tls_version, &quot;TLSv1=2E3&quot;);</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    const char *tls_group =3D tls_get_group_name(ks_ssl_cl=
ient);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+#if !defined(ENABLE_CRYPTO_MBEDT=
LS) &amp;&amp; !defined(LIBRESSL_VERSION_NUMBER)</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    /* TLS group is not implemented in mbed TL=
S or LibreSSL */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 /* Expected groups: FIPS (secp256r1), common hybrid PQC group (X25519MLKEM=
768),</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     * common =
non-PCQ group (X25519) */</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    const char *tls_group_serv =3D tls_get_group_name(ks_ssl_server);=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_string_e=
qual(tls_group, tls_group_serv);</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if=
 (strcmp(tls_group, &quot;secp256r1&quot;) &amp;&amp; strcmp(tls_group, &qu=
ot;X25519MLKEM768&quot;)</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+        &amp;&amp; strcmp(tls_group, &quot;x25519&quot;))</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+        assert_string_equal(tls_group, &quot;(=
uncommon cipher or error)&quot;);</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
#else</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_nul=
l(tls_group);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#endif=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    const char *tls_cipher =3D tls_get=
_negotiated_cipher(ks_ssl_client);</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    const char *tls_cipher_serv =3D tls_get_negotiated_ciphe=
r(ks_ssl_server);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_string_equ=
al(tls_cipher, tls_cipher_serv);</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    /* in mbed TLS TLS cipher does not seem to work and always=
 returns NULL=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    if (strcmp(tls_cipher, &quot;TLS_AES_256_GCM_SHA384&quot;) &amp;&amp; s=
trcmp(tls_cipher, &quot;TLS_CHACHA20_POLY1305_SHA256&quot;)</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+        &amp;&amp; strcmp(tls_ciphe=
r, &quot;TLS_AES_128_GCM_SHA256&quot;)</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+        &amp;&amp; strcmp(tls_cipher, &quot;TLS1-3-CHACH=
A20-POLY1305-SHA256&quot;))</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
  assert_string_equal(tls_cipher, &quot;(unexpected tls cipher in unit test=
&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    key_state_ssl_free(ks_ssl_client);</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    key_state_ssl_free(ks=
_ssl_server);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    gc_free(&amp;gc);</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span> int</span><br><span> ma=
in(void)</span><br><span> {</span><br><span>@@ -1178,7 +1389,8 @@</span><br=
><span>         cmocka_unit_test(test_parse_acc_parameters),</span><br><spa=
n>         cmocka_unit_test(test_acc_common_protocols),</span><br><span>   =
      cmocka_unit_test(test_acc_send_message),</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-        cmocka_unit_test(test_list_intersection)</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+        cmocka_unit_t=
est(test_list_intersection),</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+        cmocka_unit_test(test_ssl_handshake)</span><br><span>     =
};</span><br><span> </span><br><span> #if defined(ENABLE_CRYPTO_OPENSSL)</s=
pan><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c=
/openvpn/+/2466?usp=3Demail">change 2466</a>=2E To unsubscribe, or for help=
 writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/sett=
ings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://sche=
ma=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http:=
//schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2E=
openvpn=2Enet/c/openvpn/+/2466?usp=3Demail"/><meta itemprop=3D"name" conten=
t=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-Messag=
eType: newchange </div>
<div style=3D"display:none"> Gerrit-Project: openvp=
n </div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div sty=
le=3D"display:none"> Gerrit-Change-Id: I71c881694bceb118e43ac1722e4455f3dab=
ac2ca </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2466 </div>=

<div style=3D"display:none"> Gerrit-PatchSet: 1 </div>
<div style=3D"displ=
ay:none"> Gerrit-Owner: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </d=
iv>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel=
@lists=2Esourceforge=2Enet&gt; </div>

</body></html>
--4alZ9JJt5jc=--


--===============5269798750162692590==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============5269798750162692590==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============5269798750162692590==--

