Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7AC7606A31A
	for <openvpn-devel@archiver.kernel.org>; Wed, 23 Dec 2026 02:46:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=dgZFECnv;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Iyh9Z1gS;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=O8Y/RuOY;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=YKXPXXd0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2BFFr3JcmHC06GmztNW2s10FdZr7XlGEMANxbPUlXUw=; b=dgZFECnvgGp4oaRRAnwHFCpuuo
	fLFnvMx7EDGlfmBT43HQC9gsjJswuQelx252PUF6RCLwGo+uAJOa1q4NxbMHbcYCwWd345ib5Y1/Y
	bdsyC72V5tCmEtUwONISd8Xk2pR3T4JlmXw/rtVrgpY5aSmeNm1Jz0TVSazCjGRFUrQA=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xgCNU-000000003iI-3OtK;
	Wed, 23 Dec 2026 02:46:56 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xgCNT-000000003i9-1V1D
 for openvpn-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 02:46:55 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=dWIc/wRnshdH8tOlFO2Cx6tmNSQpA0Veau082wxBzzE=; b=Iyh9Z1gSfFSP6L+CwsF+HoGzX/
 14vUhl2XFSlsgU7NQcESImZTcPfCJr2iLr8AGhBWVeoNKtb2+7xoSVskvQ7X9G8keyG1IwnP1DNVk
 Sri2vDCZg/4UwkSfsqdXfYDGsRqV5P/kL+uV/sr10xUqXh9n4r0r5mRlOh7M5wfDHItc=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=dWIc/wRnshdH8tOlFO2Cx6tmNSQpA0Veau082wxBzzE=; b=O8Y/RuOYAUnAW/4w6M5Z7730aS
 PIvd1I3raE2biz58CnGDeXamwuvLw92b4gbglG/nGbckoWCAG+E9Rst+1KMkC1hMMoD0Fv9qgJMNd
 s260EIGymxRij8wJd1CsvDueIXYWVowE9TMrCS1pbG5G8yF4LvYtv9oQqMdXaqx1bfBY=;
Received: from mail-wr1-f51.google.com ([209.85.221.51])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xgCNR-000000007Og-0z6N for openvpn-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 02:46:55 +0000
Received: by mail-wr1-f51.google.com with SMTP id
 ffacd0b85a97d-4f10ba7c8e8so846053f8f.0
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 22 Dec 2026 18:46:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797994007; x=1798598807; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=dWIc/wRnshdH8tOlFO2Cx6tmNSQpA0Veau082wxBzzE=;
 b=YKXPXXd0Xc6ifyh5fE+y5tRxHAzg1CfyXytc0F/0I5RInvOKVaP6IxZufB6MF1go1s
 39EnhoQWArWDfirfSzllqSODP6Reks46QfSWq8hL3TU3mdM9E9d2Ym5n3p0s1PgDaGPa
 Db5UfNflzzXiUbMu+ryYBcU7MvTM+Ou2DVXJa33ZdTZMoY/lJmtaODTcMqiqvrj7qd1i
 jPlDDH8n7WkgvtgQe8+d2015xoUrU3LjORWfaFeIjHs1OrOWqu5ZUj92+LMO2ya29OeL
 p3X7Mk0+8uIs9XdCHmZwtI+C4ffDCQwTsvwDCnPh0fbCR6bG+OSZZf+KwYFTIxN+ACIh
 trCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797994007; x=1798598807;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=dWIc/wRnshdH8tOlFO2Cx6tmNSQpA0Veau082wxBzzE=;
 b=VyJIey0gqrAHNMeb/E9Sb0fNar088kBlf2sZ6dUcGjcwuRwbUKXwiGJlm75yTzKZe+
 VXMihd3X7u6WeO+qAOIehYr6NE4XE6mM2S89tSWXkTTTeYNPv/EkzUz+0wiGKw2c1ULZ
 bQ9ZfiYmE2VV82P+TeJCU1HLa7LPpPwy+zIXiazgEWnaJtCR03dqjEUHtL+bb8+EVEXp
 9IO+3IGOLysOwobfsUIjhgacQPppB4+y1b44DaKYOrvtiHtcWVJ4oUJnv+lMXLhodPQl
 PgMOq4VjqyJJsgcrh9INRLT5Kp+myJN1O3Km3PD8AlY6NXQiL6QgfqPOT7VxoiNeu1g7
 hgBg==
X-Gm-Message-State: AB4q+uFGx37YWgxMyrdd3KQw6yXiPeFnRAKbdr8HPPUnYUL7xlSeEgHz
 WdqswUd+pGicNASo/xtSAUAxR40qdBFxhK1FYNhWmnGA4tUekZfC0vc6R2Ouk8c1cIKNBZeV+GZ
 rZkZ89X9SZuNjqQK/NfXotMjRZMGCzLorpJUQFy7AWv2OK+77O0dD78+yVbLuIl+FbJfsWf6skZ
 DiN6KrfA==
X-Gm-Gg: AZFdTZeBUZhNWo5qdznSDNZijLxzTvkj+q79np5YYCJ0yTwM93oRpKer47EH8fY8pUc
 vqPneitq0uWkpOLCDflB9xF/L/lWD7ag2eq+9YU+IB0M8rtNG3asiwTQ706llIJQb0ZqOKy7e/S
 dpSx+T/8ZNayT9ZcCF080hVDpMi69U1RYIoTd5VGIsgQvMnKx/ObZb2+IS0YyoBxJd0sHulLo0r
 m8Kl23Jg+CnGw7uTN1UExOsBUdKiJauJKLc3etsRB/Wi9YV2bzRz/SPwouo0rafn1uDcXTMrXeY
 6C/6g5XaJA4W76xCR3XRBsKZcP+a5nTR6+9MlgDrpRgku+CcTZLZW7Xa1vW9wSABhTwhSAv3u7W
 gKHKSzxtYB05A7SUdVoUfl1xBNhZ7ZwiCfI5H6cgq+96z+0JWuPDANSxyNr6GKmF36Ad0hwge8Z
 8GFJk+k/YVD0ONLFp9T/mNBODAWtpd0aNPmvbxSBVcffxyG+troiqouGTaBiZ0yplwkCL162FQP
 e2mYbtJhNTOjjTr5GT6hTc2tDpVaO7Qg/rUUStIyTBCCSIxikAWRw3HOJ5lPQtqy0ZZIIfHBwYq
 8kJJ0oyhrBS3i2sssMQIHrqSqqCocyYyow8TXcSo/cJeVmQgksPrvZQXY6XXd0ugRBlUyX3cu5S
 mEHVghvibzO70qEdInAlwpKz67grFOSEviNdmJUapvqZfzKDVpQNlhl7ARVzx0JoOLw+MaS5pVa
 k/SmcF+PVpGSfo9FJK6JoujGNafPsYy5d3mT7Q3g==
X-Received: by 2002:a05:6000:26ca:b0:4a7:1fca:e52e with SMTP id
 ffacd0b85a97d-4f00e1d50bbmr7456765f8f.50.1797994006405; 
 Tue, 22 Dec 2026 18:46:46 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f0bcc1ee0bsm6675694f8f.4.2026.12.22.18.46.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 18:46:46 -0800 (PST)
X-Google-Original-From: "Arne Schwabe (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 23 Dec 2026 02:46:45 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 4
X-Gerrit-Change-Id: I71c881694bceb118e43ac1722e4455f3dabac2ca
X-Gerrit-Change-Number: 2466
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2466?usp=email>
X-Gerrit-Commit: 454b3f25da9d65e0828c1280de2de85bb700b8b8
In-Reply-To: <gerrit.1797971852000.I71c881694bceb118e43ac1722e4455f3dabac2ca@gerrit.openvpn.net>
References: <gerrit.1797971852000.I71c881694bceb118e43ac1722e4455f3dabac2ca@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3OTcxODUyMDAwLkk3MWM4ODE2OTRiY2ViMTE4ZTQzYWMxNzIyZTQ0NTVmM2RhYmFjMmNhQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <799b014eb0572989a22a2236df8b30b70791ee31-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.0 (+)
X-Headers-End: 1xgCNR-000000007Og-0z6N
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
Content-Type: multipart/mixed; boundary="===============2852606033446005921=="
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,
	MISSING_HEADERS,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2852606033446005921==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="amw/Sv8Y0r4="; charset=UTF-8

--amw/Sv8Y0r4=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Arne Schwabe has uploaded a new patch set (#4)=2E ( https://gerrit=2Eopenvp=
n=2Enet/c/openvpn/+/2466?usp=3Demail )


Change subject: Add variables for =
the tls parameters to environment
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E

Add variables for the tls parameters to environment
=

This lets scripts and management log the parameters of the TLS connection
=
established in a better way than just parsing the OpenVPN log output=2E

Th=
is is mainly trigger by the general craziness of postquantum crypto
going o=
n and can be used to easier log if TLS 1=2E3, post-quantum key-exchange
and=
 what TLS cipher is being used=2E

Change-Id: I71c881694bceb118e43ac1722e44=
55f3dabac2ca
Signed-off-by: Arne Schwabe <arne@rfc2549=2Eorg>
---
M doc/man=
-sections/script-options=2Erst
M src/openvpn/openssl_compat=2Eh
M src/openv=
pn/ssl=2Ec
M src/openvpn/ssl_backend=2Eh
M src/openvpn/ssl_mbedtls=2Ec
M sr=
c/openvpn/ssl_openssl=2Ec
M tests/unit_tests/openvpn/mock_ssl_dependencies=
=2Ec
M tests/unit_tests/openvpn/test_ssl=2Ec
8 files changed, 343 insertion=
s(+), 3 deletions(-)


  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvp=
n refs/changes/66/2466/4

diff --git a/doc/man-sections/script-options=2Ers=
t b/doc/man-sections/script-options=2Erst
index 474c7fd=2E=2E90ce71c 100644=

--- a/doc/man-sections/script-options=2Erst
+++ b/doc/man-sections/script-=
options=2Erst
@@ -922,6 +922,16 @@
     Client connection timestamp, format=
ted as a unix integer date/time
     value=2E Set prior to execution of the=
 ``--client-connect`` script=2E
 
+:code:`tls_cipher`
+    The negotiated c=
ipher for the TLS connection=2E This prefers the IANA
+    name over the Op=
enSSL name if available=2E
+
+:code:`tls_version`
+    The TLS version that=
 has been negotiated for the TLS connection=2E
+
+:code:`tls_group`
+    Th=
e TLS group that is used for the TLS connection=2E
+
 :code:`tls_digest_{n}=
` / :code:`tls_digest_sha256_{n}`
     Contains the certificate SHA1 / SHA2=
56 fingerprint, where ``n`` is the
     verification level=2E Only set for =
TLS connections=2E Set prior to execution
diff --git a/src/openvpn/openssl_=
compat=2Eh b/src/openvpn/openssl_compat=2Eh
index ae182d2=2E=2Ee5df617 1006=
44
--- a/src/openvpn/openssl_compat=2Eh
+++ b/src/openvpn/openssl_compat=2E=
h
@@ -205,6 +205,20 @@
     int nid =3D (int)SSL_get_negotiated_group(s);
 =
    return SSL_group_to_name(s, nid);
 }
+#elif defined(OPENSSL_IS_AWSLC)
+=
static inline const char *
+SSL_get0_group_name(SSL *s)
+{
+    int nid =3D=
 SSL_get_negotiated_group(s);
+
+    /* if it is an unknown group, handle t=
he same as not being able to
+     * get a group */
+    if (nid & TLSEXT_n=
id_unknown)
+    {
+        return NULL;
+    }
+    return OBJ_nid2sn(nid)=
;
+}
 #endif
 
 /* Introduced in OpenSSL 3=2E6=2E0 */
diff --git a/src/open=
vpn/ssl=2Ec b/src/openvpn/ssl=2Ec
index 86543e8=2E=2E077a335 100644
--- a/s=
rc/openvpn/ssl=2Ec
+++ b/src/openvpn/ssl=2Ec
@@ -2320,6 +2320,28 @@
     }
=
 }
 
+static void
+export_tls_session_parameters(struct tls_session *sessio=
n)
+{
+    const char *tls_group =3D tls_get_group_name(&session->key[KS_PR=
IMARY]=2Eks_ssl);
+    if (tls_group)
+    {
+        setenv_str(session->o=
pt->es, "tls_group", tls_group);
+    }
+
+    const char *tls_version =3D =
tls_get_tls_version(&session->key[KS_PRIMARY]=2Eks_ssl);
+    if (tls_versi=
on)
+    {
+        setenv_str(session->opt->es, "tls_version", tls_version=
);
+    }
+
+    const char *tls_cipher =3D tls_get_negotiated_cipher(&sess=
ion->key[KS_PRIMARY]=2Eks_ssl);
+    if (tls_cipher)
+    {
+        setenv=
_str(session->opt->es, "tls_cipher", tls_cipher);
+    }
+}
+
 /**
  * Hand=
le reading key data, peer-info, username/password, OCC
  * from the TLS con=
trol channel (cleartext)=2E
@@ -2410,6 +2432,7 @@
     }
 
     determine_c=
ommon_acc_protocols(multi, session);
+    export_tls_session_parameters(ses=
sion);
 
     if (username_len < 0 || password_len < 0)
     {
diff --git a=
/src/openvpn/ssl_backend=2Eh b/src/openvpn/ssl_backend=2Eh
index b4604ea=2E=
=2E866100d 100644
--- a/src/openvpn/ssl_backend=2Eh
+++ b/src/openvpn/ssl_b=
ackend=2Eh
@@ -535,4 +535,26 @@
  */
 const char *get_ssl_library_version(v=
oid);
 
+/**
+ * Returns the name of negotiated group for the TLS session
+=
 *
+ * @param ks_ssl the TLS context
+ * @return a group name or NULL if no=
t supported
+ */
+const char *
+tls_get_group_name(struct key_state_ssl *ks=
_ssl);
+
+/**
+ * Return the TLS version as string in the OpenSSL format:
+=
 * e=2Eg=2E TLSv1=2E3, TLSv1=2E0 etc=2E
+ */
+const char *
+tls_get_tls_ver=
sion(struct key_state_ssl *ks_ssl);
+
+/**
+ * Returns the negotiated TLS c=
ipher
+ */
+const char *
+tls_get_negotiated_cipher(struct key_state_ssl *k=
s_ssl);
+
 #endif /* SSL_BACKEND_H_ */
diff --git a/src/openvpn/ssl_mbedtls=
=2Ec b/src/openvpn/ssl_mbedtls=2Ec
index b679fb7=2E=2Ee0a3f59 100644
--- a/=
src/openvpn/ssl_mbedtls=2Ec
+++ b/src/openvpn/ssl_mbedtls=2Ec
@@ -1270,4 +1=
270,22 @@
     return; /* no external key provider in mbedTLS build */
 }
 =

+const char *
+tls_get_group_name(struct key_state_ssl *ks_ssl)
+{
+    /*=
 mbed TLS does not seem to offer an API to return the negotiated group */
+=
    return NULL;
+}
+
+const char *
+tls_get_tls_version(struct key_state_s=
sl *ks_ssl)
+{
+    return mbedtls_ssl_get_version(ks_ssl->ctx);
+}
+
+cons=
t char *
+tls_get_negotiated_cipher(struct key_state_ssl *ks_ssl)
+{
+    r=
eturn mbedtls_ssl_get_ciphersuite(ks_ssl->ctx);
+}
 #endif /* defined(ENABL=
E_CRYPTO_MBEDTLS) */
diff --git a/src/openvpn/ssl_openssl=2Ec b/src/openvpn=
/ssl_openssl=2Ec
index 41ec9c3=2E=2E51af288 100644
--- a/src/openvpn/ssl_op=
enssl=2Ec
+++ b/src/openvpn/ssl_openssl=2Ec
@@ -2527,6 +2527,49 @@
 }
 #end=
if
 
+#if OPENSSL_VERSION_NUMBER >=3D 0x30000000L || defined(OPENSSL_IS_AWS=
LC)
+const char *
+tls_get_group_name(struct key_state_ssl *ks_ssl)
+{
+   =
 return SSL_get0_group_name(ks_ssl->ssl);
+}
+#else
+const char *
+tls_get_=
group_name(struct key_state_ssl *ks_ssl)
+{
+    return NULL;
+}
+#endif
+
=
+
+const char *
+tls_get_tls_version(struct key_state_ssl *ks_ssl)
+{
+    =
return SSL_get_version(ks_ssl->ssl);
+}
+
+const char *
+tls_get_negotiated=
_cipher(struct key_state_ssl *ks_ssl)
+{
+    const SSL_CIPHER *cipher =3D =
SSL_get_current_cipher(ks_ssl->ssl);
+    if (!cipher)
+    {
+        retu=
rn NULL;
+    }
+
+    const char *cipher_name =3D SSL_CIPHER_get_name(ciph=
er);
+    const tls_cipher_name_pair *pair =3D tls_get_cipher_name_pair(cip=
her_name, strlen(cipher_name));
+    if (pair)
+    {
+        return pair-=
>iana_name;
+    }
+    else
+    {
+        return cipher_name;
+    }
+}
=
+
+
 /* **************************************
  *
  * Information function=
s
diff --git a/tests/unit_tests/openvpn/mock_ssl_dependencies=2Ec b/tests/u=
nit_tests/openvpn/mock_ssl_dependencies=2Ec
index 65e4635=2E=2Ed8fe503 1006=
44
--- a/tests/unit_tests/openvpn/mock_ssl_dependencies=2Ec
+++ b/tests/uni=
t_tests/openvpn/mock_ssl_dependencies=2Ec
@@ -56,13 +56,12 @@
 cert_hash_re=
member(struct tls_session *session, const int cert_depth,
                 =
   const struct buffer *cert_hash)
 {
-    assert_false(true);
 }
 
 result=
_t
 verify_cert(struct tls_session *session, openvpn_x509_cert_t *cert, int=
 cert_depth)
 {
-    return FAILURE;
+    return SUCCESS;
 }
 
 void
diff -=
-git a/tests/unit_tests/openvpn/test_ssl=2Ec b/tests/unit_tests/openvpn/tes=
t_ssl=2Ec
index 9a28a9d=2E=2Eeca5194 100644
--- a/tests/unit_tests/openvpn/=
test_ssl=2Ec
+++ b/tests/unit_tests/openvpn/test_ssl=2Ec
@@ -132,6 +132,37 =
@@
     "cYmo67DlvSOi496T3zrgvp1HKfHD5ohMyvzw0+e8lmjJqJjn+PegMkM=3D\n"
    =
 "-----END PRIVATE KEY-----\n";
 
+/* Server certificate
+ * generated usin=
g
+ *
+ * openssl req -x509 -newkey ec -pkeyopt ec_paramgen_curve:secp384r1=
 -keyout - \
+ * -noenc -sha256 -days 3650 -subj '/CN=3Dovpn-test-server-se=
cp384r1'  -nodes \
+ * -addext 'subjectAltName=3DDNS:unittest-server=2Eexam=
ple=2Ecom' \
+ * -addext 'extendedKeyUsage=3DserverAuth'
+ */
+static const=
 char *const unittest_cert_server =3D
+    "-----BEGIN CERTIFICATE-----\n"
=
+    "MIIB+DCCAX6gAwIBAgIUVNDrEbqsJFBzNCJyEJ1lQ1etFAQwCgYIKoZIzj0EAwIw\n"
+=
    "JTEjMCEGA1UEAwwab3Zwbi10ZXN0LXNlcnZlci1zZWNwMzg0cjEwHhcNMjYxMjIy\n"
+ =
   "MjAwMzUyWhcNMzYxMjE5MjAwMzUyWjAlMSMwIQYDVQQDDBpvdnBuLXRlc3Qtc2Vy\n"
+  =
  "dmVyLXNlY3AzODRyMTB2MBAGByqGSM49AgEGBSuBBAAiA2IABNyC8BNatLDX1OGG\n"
+   =
 "+GXepenSqjUfxzp8RrH2kE6n4MAFB+g0UWsb0MobIpw7CeN3AAAUYHdLS0NdiHaz\n"
+    =
"U8wEk+CjVyclxOH5+NEuLAPLFLd2fYyOTositgY/qBYxmINLo6NvMG0wHQYDVR0O\n"
+    "=
BBYEFK77vfxq8Uyd6a/Oaj1yTF7uLFrYMA8GA1UdEwEB/wQFMAMBAf8wJgYDVR0R\n"
+    "B=
B8wHYIbdW5pdHRlc3Qtc2VydmVyLmV4YW1wbGUuY29tMBMGA1UdJQQMMAoGCCsG\n"
+    "AQ=
UFBwMBMAoGCCqGSM49BAMCA2gAMGUCMQC/WdHz/ump/zrvVUVi2VBH198+HUEk\n"
+    "cyW=
J5WModJkQc8B41JL+JTbNX62EtwM8Da0CMC6YbgSbZvCsg5SQTW3pJ8R0NLVM\n"
+    "Qyd8=
4vgdJv7hbq/Yy+1Aw//Fuym7JJPtRtTNUw=3D=3D\n"
+    "-----END CERTIFICATE-----=
\n";
+
+static const char *const unittest_key_server =3D
+    "-----BEGIN P=
RIVATE KEY-----\n"
+    "MIG2AgEAMBAGByqGSM49AgEGBSuBBAAiBIGeMIGbAgEBBDAGLj=
Lho5uLQGeVJ2Nt\n"
+    "Dk/TQDG0k8wBWugHPMgL0r1u+4pkN9M5p2HYsRtSR4o5MiOhZAN=
iAATcgvATWrSw\n"
+    "19Thhvhl3qXp0qo1H8c6fEax9pBOp+DABQfoNFFrG9DKGyKcOwnj=
dwAAFGB3S0tD\n"
+    "XYh2s1PMBJPgo1cnJcTh+fjRLiwDyxS3dn2Mjk6LIrYGP6gWMZiDS=
6M=3D\n"
+    "-----END PRIVATE KEY-----\n";
+
 
 static struct
 {
@@ -1145=
,6 +1176,185 @@
     gc_free(&gc);
 }
 
+static inline bool
+xfer_oneway(st=
ruct key_state_ssl *sender, struct key_state_ssl *recv, struct buffer *send=
er_recv_buf)
+{
+    uint8_t ct_buf[1024];
+    struct buffer ct_buffer =3D=
 { 0 };
+    buf_set_write(&ct_buffer, ct_buf, sizeof(ct_buf));
+
+    int =
ret =3D key_state_read_ciphertext(sender, &ct_buffer);
+    assert_int_not_=
equal(ret, -1);
+
+    if (ret =3D=3D 1)
+    {
+        assert_int_equal(k=
ey_state_write_ciphertext(recv, &ct_buffer), 1);
+    }
+
+    int ret_read=
 =3D key_state_read_plaintext(sender, sender_recv_buf);
+    if (ret_read =
=3D=3D -1)
+    {
+        msg(M_INFO, "error during key_state_read_plainte=
xt");
+        return false;
+    }
+
+    if (ret =3D=3D 1 || ret_read =3D=
=3D 1)
+    {
+        return true;
+    }
+
+    return false;
+}
+
+stati=
c void
+xfer(struct key_state_ssl *sender, struct key_state_ssl *receiver, =
struct buffer *send_read_buf, struct buffer *recv_read_buf)
+{
+    while (=
xfer_oneway(sender, receiver, send_read_buf) || xfer_oneway(receiver, sende=
r, recv_read_buf))
+    {
+        /* as long as both sides exchange data, =
keep passing data back and forth */
+    }
+}
+
+/**
+ * Helper function to=
 correctly free the context memory allocation and
+ * tls context itself
+ =
*/
+static void
+tls_ctx_free_helper(void *ctx)
+{
+    tls_ctx_free(ctx);
=
+    free(ctx);
+}
+
+static struct key_state_ssl *
+init_keystate_ssl(stru=
ct gc_arena *gc, bool is_server)
+{
+    struct tls_root_ctx *ctx;
+    ALL=
OC_OBJ_CLEAR(ctx, struct tls_root_ctx);
+
+    tls_ctx_new(ctx);
+
+    /* =
use default profile=2E mbed TLS requires this to work */
+    tls_ctx_set_c=
ert_profile(ctx, NULL);
+
+    if (is_server)
+    {
+        tls_ctx_load_=
cert_file(ctx, unittest_cert_server, true);
+        assert_int_equal(tls_c=
tx_load_priv_file(ctx, unittest_key_server, true), 0);
+    }
+    else
+  =
  {
+        tls_ctx_load_cert_file(ctx, unittest_cert, true);
+        ass=
ert_int_equal(tls_ctx_load_priv_file(ctx, unittest_key, true), 0);
+    }
+=
    assert_true(tls_ctx_initialised(ctx));
+    gc_addspecial(ctx, &tls_ctx=
_free_helper, gc);
+
+    struct key_state_ssl *ks_ssl;
+    ALLOC_OBJ_CLEA=
R_GC(ks_ssl, struct key_state_ssl, gc);
+
+    struct tls_session *session;=

+    ALLOC_OBJ_CLEAR_GC(session, struct tls_session, gc);
+
+    struct tl=
s_options *tls_opt;
+    ALLOC_OBJ_CLEAR_GC(tls_opt, struct tls_options, gc=
);
+
+    /* session is used for the verify callback=2E We disable certific=
ate
+     * check here together with the verify_cert function
+     * in mo=
ck_ssl_dependencies=2Ec */
+    session->opt =3D tls_opt;
+    session->opt=
->ssl_ctx =3D ctx;
+    session->opt->verify_hash_no_ca =3D true;
+
+    ke=
y_state_ssl_init(ks_ssl, ctx, is_server, session);
+    return ks_ssl;
+}
+=

+static void
+test_ssl_handshake(void **state)
+{
+    (void)state;
+    s=
truct gc_arena gc =3D gc_new();
+
+
+    struct key_state_ssl *ks_ssl_clien=
t =3D init_keystate_ssl(&gc, false);
+    struct key_state_ssl *ks_ssl_serv=
er =3D init_keystate_ssl(&gc, true);
+
+
+    const int max_ssl_iterations =
=3D 5;
+
+    struct buffer read_client =3D alloc_buf_gc(1024, &gc);
+    s=
truct buffer read_server =3D alloc_buf_gc(1024, &gc);
+
+    buf_clear(&rea=
d_client);
+    buf_clear(&read_server);
+
+    for (int i =3D 0; i < max_s=
sl_iterations; i++)
+    {
+        xfer(ks_ssl_client, ks_ssl_server, &rea=
d_client, &read_server);
+    }
+
+    assert_int_equal(buf_len(&read_clien=
t), 0);
+    assert_int_equal(buf_len(&read_server), 0);
+
+    /* check if=
 our TLS connection is established and can exchange data */
+    const char=
 *hello_world =3D "hello world!";
+    const char *hello_back =3D "hello ba=
ck from server";
+
+    assert_int_equal(key_state_write_plaintext_const(ks=
_ssl_client, (const uint8_t *)hello_world, (int)strlen(hello_world)), 1);
+=
    assert_int_equal(key_state_write_plaintext_const(ks_ssl_server, (const =
uint8_t *)hello_back, (int)strlen(hello_back)), 1);
+
+    for (int i =3D 0=
; i < max_ssl_iterations; i++)
+    {
+        xfer(ks_ssl_client, ks_ssl_s=
erver, &read_client, &read_server);
+    }
+
+    assert_string_equal(buf_c=
str(&read_server), hello_world);
+    assert_string_equal(buf_cstr(&read_cl=
ient), hello_back);
+
+    const char *tls_version =3D tls_get_tls_version(=
ks_ssl_client);
+    const char *tls_version_serv =3D tls_get_tls_version(k=
s_ssl_server);
+
+    assert_string_equal(tls_version, tls_version_serv);
+=
    assert_string_equal(tls_version, "TLSv1=2E3");
+
+    const char *tls_g=
roup =3D tls_get_group_name(ks_ssl_client);
+
+#if defined(ENABLE_CRYPTO_MB=
EDTLS) || defined(LIBRESSL_VERSION_NUMBER) \
+    || (defined(OPENSSL_VERSI=
ON_NUMBER) && OPENSSL_VERSION_NUMBER < 0x30000000L && !defined(OPENSSL_IS_A=
WSLC))
+    /* TLS group is not implemented in mbed TLS or LibreSSL or Open=
SSL < 3=2E0 */
+    assert_null(tls_group);
+#else
+    /* Expected groups:=
 FIPS (secp256r1), common hybrid PQC group (X25519MLKEM768),
+     * common=
 non-PQC group (X25519) */
+    const char *tls_group_serv =3D tls_get_grou=
p_name(ks_ssl_server);
+    assert_string_equal(tls_group, tls_group_serv);=

+
+    if (strcmp(tls_group, "secp256r1") && strcmp(tls_group, "X25519MLKE=
M768")
+        && strcmp(tls_group, "x25519"))
+    {
+        fail_msg("u=
ncommon group or error: %s", np(tls_group));
+    }
+#endif
+
+    const ch=
ar *tls_cipher =3D tls_get_negotiated_cipher(ks_ssl_client);
+    const cha=
r *tls_cipher_serv =3D tls_get_negotiated_cipher(ks_ssl_server);
+
+    ass=
ert_string_equal(tls_cipher, tls_cipher_serv);
+
+    if (strcmp(tls_cipher=
, "TLS_AES_256_GCM_SHA384") && strcmp(tls_cipher, "TLS_CHACHA20_POLY1305_SH=
A256")
+        && strcmp(tls_cipher, "TLS_AES_128_GCM_SHA256")
+        &&=
 strcmp(tls_cipher, "TLS1-3-CHACHA20-POLY1305-SHA256"))
+    {
+        fai=
l_msg("unexpected tls cipher in unit test: %s", np(tls_cipher));
+    }
+
+=
    key_state_ssl_free(ks_ssl_client);
+    key_state_ssl_free(ks_ssl_serve=
r);
+
+    gc_free(&gc);
+}
+
 int
 main(void)
 {
@@ -1178,7 +1388,8 @@
   =
      cmocka_unit_test(test_parse_acc_parameters),
         cmocka_unit_tes=
t(test_acc_common_protocols),
         cmocka_unit_test(test_acc_send_messa=
ge),
-        cmocka_unit_test(test_list_intersection)
+        cmocka_unit=
_test(test_list_intersection),
+        cmocka_unit_test(test_ssl_handshake=
)
     };
 
 #if defined(ENABLE_CRYPTO_OPENSSL)

-- 
To view, visit https:/=
/gerrit=2Eopenvpn=2Enet/c/openvpn/+/2466?usp=3Demail
To unsubscribe, or for=
 help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?u=
sp=3Demail

Gerrit-MessageType: newpatchset
Gerrit-Project: openvpn
Gerrit-=
Branch: master
Gerrit-Change-Id: I71c881694bceb118e43ac1722e4455f3dabac2ca
=
Gerrit-Change-Number: 2466
Gerrit-PatchSet: 4
Gerrit-Owner: Arne Schwabe <a=
rne-openvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2E=
sourceforge=2Enet>

--amw/Sv8Y0r4=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Arne Schwabe <str=
ong>uploaded patch set #4</strong> to this change=2E</p><p><a href=3D"https=
://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2466?usp=3Demail">View Change</a></p>=
<pre class=3D"blocks" style=3D"font-family: monospace,monospace; white-spac=
e: pre-wrap;">Add variables for the tls parameters to environment<br><br>Th=
is lets scripts and management log the parameters of the TLS connection<br>=
established in a better way than just parsing the OpenVPN log output=2E<br>=
<br>This is mainly trigger by the general craziness of postquantum crypto<b=
r>going on and can be used to easier log if TLS 1=2E3, post-quantum key-exc=
hange<br>and what TLS cipher is being used=2E<br><br>Change-Id: I71c881694b=
ceb118e43ac1722e4455f3dabac2ca<br>Signed-off-by: Arne Schwabe &lt;arne@rfc2=
549=2Eorg&gt;<br>---<br>M doc/man-sections/script-options=2Erst<br>M src/op=
envpn/openssl_compat=2Eh<br>M src/openvpn/ssl=2Ec<br>M src/openvpn/ssl_back=
end=2Eh<br>M src/openvpn/ssl_mbedtls=2Ec<br>M src/openvpn/ssl_openssl=2Ec<b=
r>M tests/unit_tests/openvpn/mock_ssl_dependencies=2Ec<br>M tests/unit_test=
s/openvpn/test_ssl=2Ec<br>8 files changed, 343 insertions(+), 3 deletions(-=
)<br><br></pre><pre class=3D"blocks" style=3D"font-family: monospace,monosp=
ace; white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/op=
envpn refs/changes/66/2466/4</pre><pre style=3D"font-family: monospace,mono=
space; white-space: pre-wrap;"><span>diff --git a/doc/man-sections/script-o=
ptions=2Erst b/doc/man-sections/script-options=2Erst</span><br><span>index =
474c7fd=2E=2E90ce71c 100644</span><br><span>--- a/doc/man-sections/script-o=
ptions=2Erst</span><br><span>+++ b/doc/man-sections/script-options=2Erst</s=
pan><br><span>@@ -922,6 +922,16 @@</span><br><span>     Client connection t=
imestamp, formatted as a unix integer date/time</span><br><span>     value=
=2E Set prior to execution of the ``--client-connect`` script=2E</span><br>=
<span> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+:code:`tls_c=
ipher`</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    The negot=
iated cipher for the TLS connection=2E This prefers the IANA</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    name over the OpenSSL name if =
available=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+:code:`tls_version`</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    The TLS version that h=
as been negotiated for the TLS connection=2E</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+:code:`tls_group`</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    The TLS group that is used for the TLS connection=2E</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+</span><br><span> :code:`tls_diges=
t_{n}` / :code:`tls_digest_sha256_{n}`</span><br><span>     Contains the ce=
rtificate SHA1 / SHA256 fingerprint, where ``n`` is the</span><br><span>   =
  verification level=2E Only set for TLS connections=2E Set prior to execut=
ion</span><br><span>diff --git a/src/openvpn/openssl_compat=2Eh b/src/openv=
pn/openssl_compat=2Eh</span><br><span>index ae182d2=2E=2Ee5df617 100644</sp=
an><br><span>--- a/src/openvpn/openssl_compat=2Eh</span><br><span>+++ b/src=
/openvpn/openssl_compat=2Eh</span><br><span>@@ -205,6 +205,20 @@</span><br>=
<span>     int nid =3D (int)SSL_get_negotiated_group(s);</span><br><span>  =
   return SSL_group_to_name(s, nid);</span><br><span> }</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+#elif defined(OPENSSL_IS_AWSLC)</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+static inline const char *<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+SSL_get0_group_name(=
SSL *s)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    int nid =3D SSL_get_negoti=
ated_group(s);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* if it is an unkno=
wn group, handle the same as not being able to</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+     * get a group */</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    if (nid &amp; TLSEXT_nid_unknown)</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        return NULL;</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    return OBJ_nid2sn(nid);</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+}</span><br><span> #endif</span><br><span> </s=
pan><br><span> /* Introduced in OpenSSL 3=2E6=2E0 */</span><br><span>diff -=
-git a/src/openvpn/ssl=2Ec b/src/openvpn/ssl=2Ec</span><br><span>index 8654=
3e8=2E=2E077a335 100644</span><br><span>--- a/src/openvpn/ssl=2Ec</span><br=
><span>+++ b/src/openvpn/ssl=2Ec</span><br><span>@@ -2320,6 +2320,28 @@</sp=
an><br><span>     }</span><br><span> }</span><br><span> </span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+static void</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+export_tls_session_parameters(struct tls_sessi=
on *session)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    const char *tls_group=
 =3D tls_get_group_name(&amp;session-&gt;key[KS_PRIMARY]=2Eks_ssl);</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    if (tls_group)</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        setenv_str(session-&gt;opt-&gt;es=
, &quot;tls_group&quot;, tls_group);</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    const char *=
tls_version =3D tls_get_tls_version(&amp;session-&gt;key[KS_PRIMARY]=2Eks_s=
sl);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (tls_ver=
sion)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+        setenv_str(session-&=
gt;opt-&gt;es, &quot;tls_version&quot;, tls_version);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    const char *tls_cipher =3D tls_get_negotiated_cipher(&amp;session-&gt;=
key[KS_PRIMARY]=2Eks_ssl);</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    if (tls_cipher)</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
 setenv_str(session-&gt;opt-&gt;es, &quot;tls_cipher&quot;, tls_cipher);</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+</span><br><span> /**</span><br><span>  * Handle readi=
ng key data, peer-info, username/password, OCC</span><br><span>  * from the=
 TLS control channel (cleartext)=2E</span><br><span>@@ -2410,6 +2432,7 @@</=
span><br><span>     }</span><br><span> </span><br><span>     determine_comm=
on_acc_protocols(multi, session);</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    export_tls_session_parameters(session);</span><br><span> =
</span><br><span>     if (username_len &lt; 0 || password_len &lt; 0)</span=
><br><span>     {</span><br><span>diff --git a/src/openvpn/ssl_backend=2Eh =
b/src/openvpn/ssl_backend=2Eh</span><br><span>index b4604ea=2E=2E866100d 10=
0644</span><br><span>--- a/src/openvpn/ssl_backend=2Eh</span><br><span>+++ =
b/src/openvpn/ssl_backend=2Eh</span><br><span>@@ -535,4 +535,26 @@</span><b=
r><span>  */</span><br><span> const char *get_ssl_library_version(void);</s=
pan><br><span> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+/**<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * Returns the name =
of negotiated group for the TLS session</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+ *</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+ * @param ks_ssl the TLS context</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+ * @return a group name or NULL if not supported</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+ */</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+const char *</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+tls_get_group_name(struct key_state_ssl *ks_ssl);</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+/**</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+ * Return the TLS version as string in the OpenSSL format=
:</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * e=2Eg=2E TLSv1=
=2E3, TLSv1=2E0 etc=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+ */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+const char *<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+tls_get_tls_version(=
struct key_state_ssl *ks_ssl);</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/**</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+ * Returns the negotiate=
d TLS cipher</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ */</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+const char *</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+tls_get_negotiated_cipher(stru=
ct key_state_ssl *ks_ssl);</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+</span><br><span> #endif /* SSL_BACKEND_H_ */</span><br><span>diff -=
-git a/src/openvpn/ssl_mbedtls=2Ec b/src/openvpn/ssl_mbedtls=2Ec</span><br>=
<span>index b679fb7=2E=2Ee0a3f59 100644</span><br><span>--- a/src/openvpn/s=
sl_mbedtls=2Ec</span><br><span>+++ b/src/openvpn/ssl_mbedtls=2Ec</span><br>=
<span>@@ -1270,4 +1270,22 @@</span><br><span>     return; /* no external ke=
y provider in mbedTLS build */</span><br><span> }</span><br><span> </span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+const char *</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+tls_get_group_name(struct key_stat=
e_ssl *ks_ssl)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* mbed TLS does no=
t seem to offer an API to return the negotiated group */</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    return NULL;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+con=
st char *</span><br><span style=3D"color: hsl(120, 100%, 40%);">+tls_get_tl=
s_version(struct key_state_ssl *ks_ssl)</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    return mbedtls_ssl_get_version(ks_ssl-&gt;ctx);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+con=
st char *</span><br><span style=3D"color: hsl(120, 100%, 40%);">+tls_get_ne=
gotiated_cipher(struct key_state_ssl *ks_ssl)</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    return mbedtls_ssl_get_ciphersuite(ks_ssl-&gt;ctx);</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span> #endif /* de=
fined(ENABLE_CRYPTO_MBEDTLS) */</span><br><span>diff --git a/src/openvpn/ss=
l_openssl=2Ec b/src/openvpn/ssl_openssl=2Ec</span><br><span>index 41ec9c3=
=2E=2E51af288 100644</span><br><span>--- a/src/openvpn/ssl_openssl=2Ec</spa=
n><br><span>+++ b/src/openvpn/ssl_openssl=2Ec</span><br><span>@@ -2527,6 +2=
527,49 @@</span><br><span> }</span><br><span> #endif</span><br><span> </spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+#if OPENSSL_VERSION_NUMB=
ER &gt;=3D 0x30000000L || defined(OPENSSL_IS_AWSLC)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+const char *</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+tls_get_group_name(struct key_state_ssl *ks_ssl)=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    return SSL_get0_group_name(ks_ssl=
-&gt;ssl);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+#else</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+const char *</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+tls_get_group_name(struct key_state_ssl *ks_ssl)=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    return NULL;</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+#endif</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+const char *</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+tls_get_tls_version(struct key_state_ssl =
*ks_ssl)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    return SSL_get_version(ks=
_ssl-&gt;ssl);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+const char *</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+tls_get_negotiated_cipher(struct key_state_ssl *=
ks_ssl)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    const SSL_CIPHER *cipher =
=3D SSL_get_current_cipher(ks_ssl-&gt;ssl);</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    if (!cipher)</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+        return NULL;</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    const char *cipher_na=
me =3D SSL_CIPHER_get_name(cipher);</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    const tls_cipher_name_pair *pair =3D tls_get_cipher_nam=
e_pair(cipher_name, strlen(cipher_name));</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    if (pair)</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+        return pair-&gt;iana_name;</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    else</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+        return cipher_=
name;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+</span><br><span> /* **************************************</span=
><br><span>  *</span><br><span>  * Information functions</span><br><span>di=
ff --git a/tests/unit_tests/openvpn/mock_ssl_dependencies=2Ec b/tests/unit_=
tests/openvpn/mock_ssl_dependencies=2Ec</span><br><span>index 65e4635=2E=2E=
d8fe503 100644</span><br><span>--- a/tests/unit_tests/openvpn/mock_ssl_depe=
ndencies=2Ec</span><br><span>+++ b/tests/unit_tests/openvpn/mock_ssl_depend=
encies=2Ec</span><br><span>@@ -56,13 +56,12 @@</span><br><span> cert_hash_r=
emember(struct tls_session *session, const int cert_depth,</span><br><span>=
                    const struct buffer *cert_hash)</span><br><span> {</spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">-    assert_false(true);</s=
pan><br><span> }</span><br><span> </span><br><span> result_t</span><br><spa=
n> verify_cert(struct tls_session *session, openvpn_x509_cert_t *cert, int =
cert_depth)</span><br><span> {</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-    return FAILURE;</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    return SUCCESS;</span><br><span> }</span><br><span> </span><br=
><span> void</span><br><span>diff --git a/tests/unit_tests/openvpn/test_ssl=
=2Ec b/tests/unit_tests/openvpn/test_ssl=2Ec</span><br><span>index 9a28a9d=
=2E=2Eeca5194 100644</span><br><span>--- a/tests/unit_tests/openvpn/test_ss=
l=2Ec</span><br><span>+++ b/tests/unit_tests/openvpn/test_ssl=2Ec</span><br=
><span>@@ -132,6 +132,37 @@</span><br><span>     &quot;cYmo67DlvSOi496T3zrg=
vp1HKfHD5ohMyvzw0+e8lmjJqJjn+PegMkM=3D\n&quot;</span><br><span>     &quot;-=
----END PRIVATE KEY-----\n&quot;;</span><br><span> </span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+/* Server certificate</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+ * generated using</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+ * openssl req -x509 -newkey ec -pkeyopt ec_paramgen_curv=
e:secp384r1 -keyout - \</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+ * -noenc -sha256 -days 3650 -subj &#39;/CN=3Dovpn-test-server-secp384r=
1&#39;  -nodes \</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * =
-addext &#39;subjectAltName=3DDNS:unittest-server=2Eexample=2Ecom&#39; \</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+ * -addext &#39;extend=
edKeyUsage=3DserverAuth&#39;</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+ */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static =
const char *const unittest_cert_server =3D</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    &quot;-----BEGIN CERTIFICATE-----\n&quot;</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    &quot;MIIB+DCCAX6gAwIB=
AgIUVNDrEbqsJFBzNCJyEJ1lQ1etFAQwCgYIKoZIzj0EAwIw\n&quot;</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    &quot;JTEjMCEGA1UEAwwab3Zwbi10ZXN0=
LXNlcnZlci1zZWNwMzg0cjEwHhcNMjYxMjIy\n&quot;</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    &quot;MjAwMzUyWhcNMzYxMjE5MjAwMzUyWjAlMSMwIQYD=
VQQDDBpvdnBuLXRlc3Qtc2Vy\n&quot;</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    &quot;dmVyLXNlY3AzODRyMTB2MBAGByqGSM49AgEGBSuBBAAiA2IABNyC=
8BNatLDX1OGG\n&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    &quot;+GXepenSqjUfxzp8RrH2kE6n4MAFB+g0UWsb0MobIpw7CeN3AAAUYHdLS0NdiHaz=
\n&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    &quot;U=
8wEk+CjVyclxOH5+NEuLAPLFLd2fYyOTositgY/qBYxmINLo6NvMG0wHQYDVR0O\n&quot;</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    &quot;BBYEFK77vfxq8=
Uyd6a/Oaj1yTF7uLFrYMA8GA1UdEwEB/wQFMAMBAf8wJgYDVR0R\n&quot;</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    &quot;BB8wHYIbdW5pdHRlc3Qtc2Vyd=
mVyLmV4YW1wbGUuY29tMBMGA1UdJQQMMAoGCCsG\n&quot;</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    &quot;AQUFBwMBMAoGCCqGSM49BAMCA2gAMGUCMQC/W=
dHz/ump/zrvVUVi2VBH198+HUEk\n&quot;</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    &quot;cyWJ5WModJkQc8B41JL+JTbNX62EtwM8Da0CMC6YbgSbZvCsg=
5SQTW3pJ8R0NLVM\n&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    &quot;Qyd84vgdJv7hbq/Yy+1Aw//Fuym7JJPtRtTNUw=3D=3D\n&quot;</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    &quot;-----END CERTIFICA=
TE-----\n&quot;;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+static const char *con=
st unittest_key_server =3D</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    &quot;-----BEGIN PRIVATE KEY-----\n&quot;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    &quot;MIG2AgEAMBAGByqGSM49AgEGBSuBBAA=
iBIGeMIGbAgEBBDAGLjLho5uLQGeVJ2Nt\n&quot;</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    &quot;Dk/TQDG0k8wBWugHPMgL0r1u+4pkN9M5p2HYsRtSR4o=
5MiOhZANiAATcgvATWrSw\n&quot;</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    &quot;19Thhvhl3qXp0qo1H8c6fEax9pBOp+DABQfoNFFrG9DKGyKcOwnjdwA=
AFGB3S0tD\n&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  &quot;XYh2s1PMBJPgo1cnJcTh+fjRLiwDyxS3dn2Mjk6LIrYGP6gWMZiDS6M=3D\n&quot;<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    &quot;-----END P=
RIVATE KEY-----\n&quot;;</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+</span><br><span> </span><br><span> static struct</span><br><span> {</=
span><br><span>@@ -1145,6 +1176,185 @@</span><br><span>     gc_free(&amp;gc=
);</span><br><span> }</span><br><span> </span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+static inline bool</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+xfer_oneway(struct key_state_ssl *sender, struct key_sta=
te_ssl *recv, struct buffer *sender_recv_buf)</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    uint8_t ct_buf[1024];</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    struct buffer ct_buffer =3D { 0 };</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    buf_set_write(&amp;ct_buffer, ct_buf,=
 sizeof(ct_buf));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    int ret =3D key_s=
tate_read_ciphertext(sender, &amp;ct_buffer);</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    assert_int_not_equal(ret, -1);</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    if (ret =3D=3D 1)</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+        assert_int_equal(key_state_write_ciphertext(recv, &amp;ct=
_buffer), 1);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    int ret_read =3D key_state_read_pla=
intext(sender, sender_recv_buf);</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    if (ret_read =3D=3D -1)</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+        msg(M_INFO, &quot;error during key_state_read_plaintext&quot=
;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        return f=
alse;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    if (ret =3D=3D 1 || ret_read =3D=3D 1)</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+        return true;</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    return false;</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+static void</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+xfer(struct key_state_ssl *sender, struct=
 key_state_ssl *receiver, struct buffer *send_read_buf, struct buffer *recv=
_read_buf)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    while (xfer_oneway(send=
er, receiver, send_read_buf) || xfer_oneway(receiver, sender, recv_read_buf=
))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+        /* as long as both side=
s exchange data, keep passing data back and forth */</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/**</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+ * Helper function to correctly f=
ree the context memory allocation and</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+ * tls context itself</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+ */</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+static void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+tls_=
ctx_free_helper(void *ctx)</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    tls_ctx=
_free(ctx);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    free=
(ctx);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+static struct key_state_ssl *</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+init_keystate_ssl(struct gc_arena *gc, b=
ool is_server)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct tls_root_ctx=
 *ctx;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    ALLOC_OBJ=
_CLEAR(ctx, struct tls_root_ctx);</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    t=
ls_ctx_new(ctx);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* use default pro=
file=2E mbed TLS requires this to work */</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    tls_ctx_set_cert_profile(ctx, NULL);</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    if (is_server)</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+        tls_ctx_load_cert_file(ctx, unittest_cert_server, true);</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+        assert_int_eq=
ual(tls_ctx_load_priv_file(ctx, unittest_key_server, true), 0);</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    else</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+        tls_ctx_load_cert_file(ctx, unittest_cert, true);</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+        assert_int_equal(tls_ctx=
_load_priv_file(ctx, unittest_key, true), 0);</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    assert_true(tls_ctx_initialised(ctx));</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    gc_addspecial(ctx, &amp;tls_ctx_free=
_helper, gc);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct key_state_ssl =
*ks_ssl;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    ALLOC_O=
BJ_CLEAR_GC(ks_ssl, struct key_state_ssl, gc);</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    struct tls_session *session;</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    ALLOC_OBJ_CLEAR_GC(session, struct tls_session, gc=
);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    struct tls_options *tls_opt;</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    ALLOC_OBJ_CLEAR_GC(=
tls_opt, struct tls_options, gc);</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /=
* session is used for the verify callback=2E We disable certificate</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+     * check here together =
with the verify_cert function</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+     * in mock_ssl_dependencies=2Ec */</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    session-&gt;opt =3D tls_opt;</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    session-&gt;opt-&gt;ssl_ctx =
=3D ctx;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    session=
-&gt;opt-&gt;verify_hash_no_ca =3D true;</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    key_state_ssl_init(ks_ssl, ctx, is_server, session);</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    return ks_ssl;</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+static void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+test_ss=
l_handshake(void **state)</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    (void)st=
ate;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct gc_a=
rena gc =3D gc_new();</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    struct key_state_ssl *ks_ssl_cli=
ent =3D init_keystate_ssl(&amp;gc, false);</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    struct key_state_ssl *ks_ssl_server =3D init_key=
state_ssl(&amp;gc, true);</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    const int max_ssl_iterations=
 =3D 5;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    struct buffer read_client =
=3D alloc_buf_gc(1024, &amp;gc);</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    struct buffer read_server =3D alloc_buf_gc(1024, &amp;gc);=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    buf_clear(&amp;read_client);</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    buf_clear(&amp;read_s=
erver);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    for (int i =3D 0; i &lt; ma=
x_ssl_iterations; i++)</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        xfe=
r(ks_ssl_client, ks_ssl_server, &amp;read_client, &amp;read_server);</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    assert_int_equal(buf_len(&amp;read_client), 0);</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(buf_le=
n(&amp;read_server), 0);</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* check i=
f our TLS connection is established and can exchange data */</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    const char *hello_world =3D &q=
uot;hello world!&quot;;</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    const char *hello_back =3D &quot;hello back from server&quot;;</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(key_state_write_plai=
ntext_const(ks_ssl_client, (const uint8_t *)hello_world, (int)strlen(hello_=
world)), 1);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    ass=
ert_int_equal(key_state_write_plaintext_const(ks_ssl_server, (const uint8_t=
 *)hello_back, (int)strlen(hello_back)), 1);</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    for (int i =3D 0; i &lt; max_ssl_iterations; i++)</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+        xfer(ks_ssl_client, ks_ssl_server, &amp;r=
ead_client, &amp;read_server);</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_string_equa=
l(buf_cstr(&amp;read_server), hello_world);</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    assert_string_equal(buf_cstr(&amp;read_client),=
 hello_back);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    const char *tls_versi=
on =3D tls_get_tls_version(ks_ssl_client);</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    const char *tls_version_serv =3D tls_get_tls_ver=
sion(ks_ssl_server);</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_string_=
equal(tls_version, tls_version_serv);</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    assert_string_equal(tls_version, &quot;TLSv1=2E3&quot=
;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    const char *tls_group =3D tls_g=
et_group_name(ks_ssl_client);</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#if defin=
ed(ENABLE_CRYPTO_MBEDTLS) || defined(LIBRESSL_VERSION_NUMBER) \</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    || (defined(OPENSSL_VERSION=
_NUMBER) &amp;&amp; OPENSSL_VERSION_NUMBER &lt; 0x30000000L &amp;&amp; !def=
ined(OPENSSL_IS_AWSLC))</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    /* TLS group is not implemented in mbed TLS or LibreSSL or OpenSSL =
&lt; 3=2E0 */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    as=
sert_null(tls_group);</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+#else</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* Expec=
ted groups: FIPS (secp256r1), common hybrid PQC group (X25519MLKEM768),</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+     * common non-PQC g=
roup (X25519) */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 const char *tls_group_serv =3D tls_get_group_name(ks_ssl_server);</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    assert_string_equal(tls_=
group, tls_group_serv);</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (strcmp(=
tls_group, &quot;secp256r1&quot;) &amp;&amp; strcmp(tls_group, &quot;X25519=
MLKEM768&quot;)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
    &amp;&amp; strcmp(tls_group, &quot;x25519&quot;))</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+        fail_msg(&quot;uncommon group or error: %s&quot=
;, np(tls_group));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#endif</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    const char *tls_cipher =3D tls_get_negotiat=
ed_cipher(ks_ssl_client);</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    const char *tls_cipher_serv =3D tls_get_negotiated_cipher(ks_ssl_=
server);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    assert_string_equal(tls_ci=
pher, tls_cipher_serv);</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (strcmp(=
tls_cipher, &quot;TLS_AES_256_GCM_SHA384&quot;) &amp;&amp; strcmp(tls_ciphe=
r, &quot;TLS_CHACHA20_POLY1305_SHA256&quot;)</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+        &amp;&amp; strcmp(tls_cipher, &quot;TLS_AE=
S_128_GCM_SHA256&quot;)</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+        &amp;&amp; strcmp(tls_cipher, &quot;TLS1-3-CHACHA20-POLY1305-SH=
A256&quot;))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+        fail_msg(&quo=
t;unexpected tls cipher in unit test: %s&quot;, np(tls_cipher));</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    key_state_ssl_free(ks_ssl_client);</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    key_state_ssl_free(ks_ssl_server);</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    gc_free(&amp;gc);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+</span><br><span> int</span><br><span> main(void)</span><br=
><span> {</span><br><span>@@ -1178,7 +1388,8 @@</span><br><span>         cm=
ocka_unit_test(test_parse_acc_parameters),</span><br><span>         cmocka_=
unit_test(test_acc_common_protocols),</span><br><span>         cmocka_unit_=
test(test_acc_send_message),</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-        cmocka_unit_test(test_list_intersection)</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+        cmocka_unit_test(test_list_inte=
rsection),</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        c=
mocka_unit_test(test_ssl_handshake)</span><br><span>     };</span><br><span=
> </span><br><span> #if defined(ENABLE_CRYPTO_OPENSSL)</span><br></pre><p>T=
o view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2466?us=
p=3Demail">change 2466</a>=2E To unsubscribe, or for help writing mail filt=
ers, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">=
settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMess=
age"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/Vie=
wAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/op=
envpn/+/2466?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/=
></div></div>

<div style=3D"display:none"> Gerrit-MessageType: newpatchset=
 </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div st=
yle=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:no=
ne"> Gerrit-Change-Id: I71c881694bceb118e43ac1722e4455f3dabac2ca </div>
<di=
v style=3D"display:none"> Gerrit-Change-Number: 2466 </div>
<div style=3D"d=
isplay:none"> Gerrit-PatchSet: 4 </div>
<div style=3D"display:none"> Gerrit=
-Owner: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=
=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourc=
eforge=2Enet&gt; </div>

</body></html>
--amw/Sv8Y0r4=--


--===============2852606033446005921==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============2852606033446005921==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============2852606033446005921==--

