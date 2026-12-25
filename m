Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B98AC606A31A
	for <openvpn-devel@archiver.kernel.org>; Fri, 25 Dec 2026 22:58:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=b8qUcEUf;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=EE/DsvNc;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=TFavTlzg;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=CWXDFCwL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=82PUTl4gr8nbAySKu/vLnhgcz+Tj2WYQphI9o8yifq8=; b=b8qUcEUfyQnarwb9JBY20hrbQd
	zIw9CKc/q6Kwmyi05jgwjg1QEfd/lGI3PelOjMkonxi/wnb4NxAZaOnuXg2V9fCvSE9wW/0qe8DG/
	24fEDcs0znYOL6lhvBFE5avO+XIf/ZISexLJTsMHep91YUEcmCudA9yif8ct80B6YNqw=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xhEF5-000000006Eb-2xl4;
	Fri, 25 Dec 2026 22:58:31 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xhEF5-000000006EV-0s1w
 for openvpn-devel@lists.sourceforge.net;
 Fri, 25 Dec 2026 22:58:31 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=dlTDtqB7WOSkJssmKFBE7WAiJDwcbBmHjd2FT4OFjJA=; b=EE/DsvNcq8qOJryBm5EdUzNJDQ
 unxjrI7BCP/U7ggxy4RcRSFDlw0GP96cXwKx+cUobGiWzAlXMgIA5MH6R6kmadfNUZ9G4DFdFs7HH
 MO0U189fGEEL1BXM50vfvmszrbqencj/DsTVbPo+94T/M4sVSptdFrlQBz49q2EGf/CY=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=dlTDtqB7WOSkJssmKFBE7WAiJDwcbBmHjd2FT4OFjJA=; b=TFavTlzgH8hg/u1UtQIhy/eQhj
 hmXFd2ijK2UZZIupR65MqUInmHI3Ik3MWhVTdupEyMFngcwkEsEX/OWq69TKbm0cVA/speg1D2VkW
 0eW6W2DeF95rTnMhvFoQl8lWV63w0xWp3zNKsSQCfxX9hFTEpSgkH7/dbovwSj5AVhLc=;
Received: from mail-wr1-f52.google.com ([209.85.221.52])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xhEF3-000000000xB-0J7Z for openvpn-devel@lists.sourceforge.net;
 Fri, 25 Dec 2026 22:58:31 +0000
Received: by mail-wr1-f52.google.com with SMTP id
 ffacd0b85a97d-4f15bc78ad7so271425f8f.0
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 25 Dec 2026 14:58:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798239502; x=1798844302; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=dlTDtqB7WOSkJssmKFBE7WAiJDwcbBmHjd2FT4OFjJA=;
 b=CWXDFCwLKyiGJBwPtCMSdb6HZJI/0qBSqBCUDZ2U8QGeztyBtUoucVhINW4iTRTXXU
 yGvdV/6bACOGQPjOvT3nDehEfhN2HmKvyl1N/kp6VCBYR1cM+44XsE94AlHevdtOw3VO
 6wSQvaMGCKokajsc6kY3xZKx4jClyIpFC4v7cNyrZtAUnldFLnh3Ddg0ICUeeIYpihEe
 SrA62x0l906N1utEkesq7IY9XORL/A82+9rTYOZEJ6sTH0azAhva/dKxjLFXgibsO/UL
 dEaClM2HCz8OWRykm1AQm7BP2AHfU4Izqh96cwoApP0kS+JKm3Ijjflf3ADvueALj4Rh
 U6gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798239502; x=1798844302;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=dlTDtqB7WOSkJssmKFBE7WAiJDwcbBmHjd2FT4OFjJA=;
 b=SlNi+5pQZTtb25myxwjKH3p0S9wSMEXDNnHcSQZLUz3e47Awt8QKKEcvOR5lfW0btt
 DUat2jfHyVUc6H0Z4IOnhGWiK85UjFka9lhUGpVuAM/inGPPGDuFbFPNMou0u2lhh50u
 LjQ0FP0xYcml9erXqARSE/cmGFxhnpD3N3y1G2hcglgbld9u1EvWXZHqCgYA3UEvnhvb
 Q/NMzDiHV5oyyDd6IpTdBrgxJ90nUF/Co8+W228LzaN/RBTuYzfuIYR7+Zoi9X1Fiq1t
 I3OB1ervEXEhKIzqhCfUrRYth09okKkg1ODstBOJF93xF/RO+2PRnUjgu8kBCMyTmLoS
 3rng==
X-Gm-Message-State: AB4q+uEk7mCmluZz06i/2iz0KMj8lZD280OrzHfvsw+JNXSrCrt2UvLS
 0MTh17chIWwIK1/BgSqfeoX12cXbMkCIE2HeHERKorQesNEGe+0NuyTSdM2vsCpFirhxfz0f1RO
 T933Cc5wWT7a+shvqD7RdNgsJAD/8TVeb9IxEB4S496BIhSOOsKYJmGqjASDtEJV790erICEusa
 DtafZoPA==
X-Gm-Gg: AZFdTZewkwUm3hTlXdu8qheyTY01l9rwtTodzA4Lg8yBWXzoadvTPLn1Ga4WdpZxVSh
 ag6tCNqWcNf0whNS24d/Y7NVfi9TEl0AvPzVuCyDw5uy2P7rMcncPm39wc8V7G6UsW0zPc2E891
 GYCAKanzDgUk5TkKa1dwtMsQrXibonBOcp7mPzwUgAt00rXxknushdr1AYr0BUgDxIiSNyZT2Fe
 ZpVeRBupyHK4gtY6gC/Z3I1x2ImD7CnwWia1jK23vxAeHFrWQ+53JkSdVNDm5xrL2aPs1RFSZK+
 UFDTIiWiBKl06l3JwxRdMB+XZdSG1AcCFw/BuScP9wyvaO7uY+zMKIz7mJCaTGJmq3N3ZRApvL7
 U2D9u/7SeNEJ+IY1p9OKjxRVq5Ou6sHCMKxdi3NxyTcQGUkj88m6/cuTTIfmD+LEjAQ+rD4FprW
 GScETSdeYmYZh9wg5eGvwLiuTt5ytnU3RGdQ7N4AxnzDH6otEoSwl/L1qZIplrnv6PfVsIFZrlG
 iI3OAqlExncaDiRDXI5aSyg/cnGVTj6h2MQvZfpQSRf9Gmho46XpXMwKni6QaX28cf/cqGdnDpt
 ktsFEf/09Su84xsCq0sQcNQ+HtpXmMG8EazA6IvE/YYw1DEdx1N4FFIq+VzJJjT2E+9dFXI2/2Y
 tJAyGE6GoRQhZBIEHs2nMDwXK522MDm5iFQO7DZtyW/NnAcviaz85u1SXHKXGrR4eIL51MfETyx
 ueUsmBZOiAX/SIdSAb1DaCASvkYzihPNDb96To/w==
X-Received: by 2002:a05:6000:3113:b0:4ef:f876:986a with SMTP id
 ffacd0b85a97d-4f00dbfa038mr21389410f8f.49.1798239502208; 
 Fri, 25 Dec 2026 14:58:22 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef405b942dsm47476506f8f.20.2026.12.25.14.58.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Dec 2026 14:58:21 -0800 (PST)
X-Google-Original-From: "Nexory (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 25 Dec 2026 22:58:21 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I3d0f15a55bb8e8467b75a5cea7e5787e528df131
X-Gerrit-Change-Number: 2483
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2483?usp=email>
X-Gerrit-Commit: 8c108a1bde98da8e07e6aa5b610dda6e99ec20c7
References: <gerrit.1798239500000.I3d0f15a55bb8e8467b75a5cea7e5787e528df131@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4MjM5NTAwMDAwLkkzZDBmMTVhNTViYjhlODQ2N2I3NWE1Y2VhN2U1Nzg3ZTUyOGRmMTMxQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <b9cdd10868be0f2d0e17b19193f78c2e8ee316ac-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xhEF3-000000000xB-0J7Z
Subject: [Openvpn-devel] [M] Change in openvpn[master]: ssl_openssl: don't
 use a partially loaded CRL file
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
Content-Type: multipart/mixed; boundary="===============8819771193963172036=="
X-Spam-Status: No, score=-14.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,
	SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============8819771193963172036==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="HskAKooVzbQ="; charset=UTF-8

--HskAKooVzbQ=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2483?usp=3Demail

to review the following change=2E
=


Change subject: ssl_openssl: don't use a partially loaded CRL file
=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

ssl_openssl: don't =
use a partially loaded CRL file

If one of several CRLs in the --crl-verify=
 file is damaged,
backend_tls_ctx_reload_crl() keeps the CRLs before it and=
 skips the
rest=2E A missing CRL only causes a warning in verify_callback()=
, so
revoked certificates whose CRL was skipped are accepted=2E A read erro=
r or
a block of zeros between two CRLs counts as the end of the file=2E

Dr=
op all CRLs in these cases, so all certificates are rejected until
the size=
 or modification time of the file changes=2E This already happens
if the fi=
rst CRL can't be parsed, and with Mbed TLS=2E Keeping the
previous list wou=
ld still accept certificates revoked since then, and at
startup there is no=
ne=2E

Damage that makes OpenSSL skip a CRL without an error, e=2Eg=2E in a=
 BEGIN
or END line, is still not detected, and neither are zeros before a C=
RL
in the --ca file=2E wolfSSL is left unchanged, as it doesn't report the
=
end of a valid file reliably=2E

Add a unit test that fails with OpenSSL wi=
thout this change=2E

Change-Id: I3d0f15a55bb8e8467b75a5cea7e5787e528df131
=
Signed-off-by: Nexory <St4yl3r30@hotmail=2Ede>
---
M Changes=2Emd
M README=
=2Ewolfssl
M doc/man-sections/tls-options=2Erst
M src/openvpn/ssl_openssl=
=2Ec
M tests/unit_tests/openvpn/test_ssl=2Ec
5 files changed, 101 insertion=
s(+), 1 deletion(-)



  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvp=
n refs/changes/83/2483/1

diff --git a/Changes=2Emd b/Changes=2Emd
index a2=
f2a69=2E=2E92ba604 100644
--- a/Changes=2Emd
+++ b/Changes=2Emd
@@ -23,6 +2=
3,14 @@
   the characters mentioned above were already escaped=2E However, =
the behavior of
   Mbed TLS is slightly different from OpenSSL in that it a=
lso escapes "=3D"=2E
 
+* **A damaged `--crl-verify` file is no longer used=
 in part**
+
+  (OpenSSL backend, except with wolfSSL:) If a CRL in the fil=
e cannot be
+  parsed, or if reading the file fails, OpenVPN now rejects al=
l certificates,
+  as it already did with Mbed TLS=2E Before, this CRL and =
all CRLs after it were
+  ignored, so certificates revoked in them were acc=
epted=2E If all peers are
+  rejected and the log says "VERIFY ERROR: CRL n=
ot loaded", check this file=2E
+
 * **`secret` has been removed**
 
   Stat=
ic key mode (non-TLS) is no longer considered "good and secure enough" for
=
diff --git a/README=2Ewolfssl b/README=2Ewolfssl
index 3e531ae=2E=2Eabc5d70=
 100644
--- a/README=2Ewolfssl
+++ b/README=2Ewolfssl
@@ -30,6 +30,8 @@
  *=
 Windows CryptoAPI support
  * No TLS1=2E0 PRF support (No compaitbility wi=
th OpenVPN 2=2E5 or older or
    other build that do not support TLS EKM)
+=
 * Rejecting all certificates if the --crl-verify file is damaged, the CRLs=

+   before the damage are still used
 
 
 ********************************=
*****************************************
diff --git a/doc/man-sections/tls=
-options=2Erst b/doc/man-sections/tls-options=2Erst
index 3aa710c=2E=2Ee926=
985 100644
--- a/doc/man-sections/tls-options=2Erst
+++ b/doc/man-sections/=
tls-options=2Erst
@@ -155,7 +155,11 @@
 
      VERIFY WARNING: depth=3D0, u=
nable to get certificate CRL
 
-  but the connection will be allowed=2E  If=
 the optional :code:`dir` flag
+  but the connection will be allowed=2E  If=
 a CRL in the file cannot be parsed,
+  or if reading the file fails, all c=
ertificates are rejected until the size
+  or modification time of the file=
 changes=2E  With OpenSSL, a damaged BEGIN or
+  END line may cause a CRL t=
o be skipped without an error=2E  With wolfSSL, the
+  CRLs before the dama=
ge are still used=2E  If the optional :code:`dir` flag
   is specified, ena=
ble a different mode where the ``crl-verify`` is
   pointed at a directory =
containing files named as revoked serial numbers
   (the files may be empty=
, the contents are never read)=2E If a client
diff --git a/src/openvpn/ssl_=
openssl=2Ec b/src/openvpn/ssl_openssl=2Ec
index 41ec9c3=2E=2E3bf9dc6 100644=

--- a/src/openvpn/ssl_openssl=2Ec
+++ b/src/openvpn/ssl_openssl=2Ec
@@ -13=
98,6 +1398,24 @@
              * raised last; ERR_peek_error() would be the=
 oldest queued one=2E
              */
             bool eof =3D ERR_GET_RE=
ASON(ERR_peek_last_error()) =3D=3D PEM_R_NO_START_LINE;
+#if !defined(ENABL=
E_CRYPTO_WOLFSSL)
+            /*
+             * The same error is raised =
if reading the file fails, so ask the
+             * BIO too=2E If this is=
 not the end of the file, don't use any of
+             * the CRLs read so=
 far=2E A CRL that is missing only causes a
+             * warning in veri=
fy_callback(), but without any CRL
+             * tls_verify_crl_missing()=
 makes us reject all certificates=2E
+             *
+             * With w=
olfSSL, neither the error nor BIO_eof() reliably tells
+             * the =
end of a valid file from a damaged CRL=2E
+             */
+            if =
(!eof || !BIO_eof(in))
+            {
+                sk_X509_CRL_pop_free=
(crls, X509_CRL_free);
+                crls =3D NULL;
+                num=
_crls_loaded =3D 0;
+            }
+#endif
             /* but warn if no C=
RLs have been loaded */
             if (num_crls_loaded > 0 && eof)
      =
       {
diff --git a/tests/unit_tests/openvpn/test_ssl=2Ec b/tests/unit_te=
sts/openvpn/test_ssl=2Ec
index 9a28a9d=2E=2E121c71e 100644
--- a/tests/unit=
_tests/openvpn/test_ssl=2Ec
+++ b/tests/unit_tests/openvpn/test_ssl=2Ec
@@ =
-1082,6 +1082,73 @@
     free_certificate(cert);
 }
 
+/* Generated with an=
 empty index=2Etxt as database of the CA and
+ * openssl req -x509 -newkey =
ec -pkeyopt ec_paramgen_curve:prime256v1 -keyout ca=2Ekey -noenc \
+ * -sha=
256 -days 3650 -subj '/CN=3Dovpn-test-ca' -out ca=2Ecrt
+ * openssl ca -gen=
crl -config ca=2Ecnf -cert ca=2Ecrt -keyfile ca=2Ekey -md sha256 -crldays 3=
650 */
+#define UNITTEST_CRL                                               =
      \
+    "-----BEGIN X509 CRL-----\n"                                  =
       \
+    "MIGbMEMwCgYIKoZIzj0EAwIwFzEVMBMGA1UEAwwMb3Zwbi10ZXN0LWNhFw0y=
NjEy\n" \
+    "MjUxMDIxMDhaFw0zNjEyMjIxMDIxMDhaMAoGCCqGSM49BAMCA0gAMEUCIQC=
SqdWH\n" \
+    "3jBAHNXQ//f2UIZ94yGK/yzr0YQKkNj7De/zegIgXgbAi6fRM+OgySB4SG=
Zj8OzZ\n" \
+    "S9hCosYrcm2s41ydDZM=3D\n"                                =
             \
+    "-----END X509 CRL-----\n"
+
+static bool
+crl_missing_=
after_reload(struct tls_root_ctx *ctx, const char *crl, bool crl_inline)
+{=

+    const struct tls_options opt =3D { =2Essl_ctx =3D ctx, =2Ecrl_file =
=3D crl };
+
+    backend_tls_ctx_reload_crl(ctx, crl, crl_inline);
+    re=
turn tls_verify_crl_missing(&opt);
+}
+
+static void
+test_reload_crl_bundl=
e(void **state)
+{
+#if defined(ENABLE_CRYPTO_WOLFSSL)
+    /* see backend_=
tls_ctx_reload_crl() */
+    skip();
+    return;
+#endif
+
+    const char=
 *bundle =3D "# first\n" UNITTEST_CRL "\n# second\n" UNITTEST_CRL;
+    con=
st char *bad_first =3D "-----BEGIN X509 CRL-----\n%\n-----END X509 CRL-----=
\n" UNITTEST_CRL;
+    const char *bad_second =3D
+        UNITTEST_CRL "--=
---BEGIN X509 CRL-----\n%\n-----END X509 CRL-----\n" UNITTEST_CRL;
+    con=
st char *truncated =3D UNITTEST_CRL "-----BEGIN X509 CRL-----\nMIGw\n";
+
+=
    struct tls_root_ctx ctx =3D { 0 };
+    tls_ctx_new(&ctx);
+
+    asser=
t_false(crl_missing_after_reload(&ctx, bundle, true));
+#if defined(ENABLE_=
CRYPTO_OPENSSL)
+    assert_int_equal(sk_X509_CRL_num(ctx=2Ecrls), 2);
+#en=
dif
+
+    /* a list that is only partially readable must not be used at al=
l */
+    assert_true(crl_missing_after_reload(&ctx, bad_first, true));
+  =
  assert_true(crl_missing_after_reload(&ctx, bad_second, true));
+    asser=
t_true(crl_missing_after_reload(&ctx, truncated, true));
+    assert_false(=
crl_missing_after_reload(&ctx, bundle, true));
+
+    /* zeros between two =
CRLs, as a crash can leave them, are not EOF */
+    struct gc_arena gc =3D=
 gc_new();
+    const char *crlfile =3D platform_create_temp_file(platform_=
get_tmp_dir(), "crl", &gc);
+    const char zeros[512] =3D { 0 };
+    FILE=
 *fp =3D fopen(crlfile, "wb");
+    assert_non_null(fp);
+    assert_true(f=
puts(UNITTEST_CRL, fp) >=3D 0);
+    assert_int_equal(fwrite(zeros, sizeof(=
zeros), 1, fp), 1);
+    assert_true(fputs(UNITTEST_CRL, fp) >=3D 0);
+    =
assert_int_equal(fclose(fp), 0);
+    assert_true(crl_missing_after_reload(=
&ctx, crlfile, false));
+
+    unlink(crlfile);
+    gc_free(&gc);
+    tls=
_ctx_free(&ctx);
+}
+
 void
 ssl_test_extract_peer_info(void **state)
 {
@@=
 -1173,6 +1240,7 @@
         cmocka_unit_test(ssl_test_reject_null_in_cert_=
subject),
         cmocka_unit_test(ssl_test_escape_rfc_2253_chars_in_subje=
ct),
         cmocka_unit_test(ssl_test_escape_ctrl_chars_in_subject),
+   =
     cmocka_unit_test(test_reload_crl_bundle),
         cmocka_unit_test(ss=
l_test_extract_peer_info),
         cmocka_unit_test(test_acc_parse_client_=
messages),
         cmocka_unit_test(test_parse_acc_parameters),

-- 
To vi=
ew, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2483?usp=3Demail
To un=
subscribe, or for help writing mail filters, visit https://gerrit=2Eopenvpn=
=2Enet/settings?usp=3Demail

Gerrit-MessageType: newchange
Gerrit-Project: =
openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I3d0f15a55bb8e8467b75a5cea7=
e5787e528df131
Gerrit-Change-Number: 2483
Gerrit-PatchSet: 1
Gerrit-Owner: =
Nexory <NexoryOSS@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@=
rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=
=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>

--HskAKooVzbQ=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Nexory would like Arne Schwab=
e to <strong>review</strong> this change=2E
</p><p><a href=3D"https://gerri=
t=2Eopenvpn=2Enet/c/openvpn/+/2483?usp=3Demail">View Change</a></p><pre cla=
ss=3D"blocks" style=3D"font-family: monospace,monospace; white-space: pre-w=
rap;">ssl_openssl: don&#39;t use a partially loaded CRL file<br><br>If one =
of several CRLs in the --crl-verify file is damaged,<br>backend_tls_ctx_rel=
oad_crl() keeps the CRLs before it and skips the<br>rest=2E A missing CRL o=
nly causes a warning in verify_callback(), so<br>revoked certificates whose=
 CRL was skipped are accepted=2E A read error or<br>a block of zeros betwee=
n two CRLs counts as the end of the file=2E<br><br>Drop all CRLs in these c=
ases, so all certificates are rejected until<br>the size or modification ti=
me of the file changes=2E This already happens<br>if the first CRL can&#39;=
t be parsed, and with Mbed TLS=2E Keeping the<br>previous list would still =
accept certificates revoked since then, and at<br>startup there is none=2E<=
br><br>Damage that makes OpenSSL skip a CRL without an error, e=2Eg=2E in a=
 BEGIN<br>or END line, is still not detected, and neither are zeros before =
a CRL<br>in the --ca file=2E wolfSSL is left unchanged, as it doesn&#39;t r=
eport the<br>end of a valid file reliably=2E<br><br>Add a unit test that fa=
ils with OpenSSL without this change=2E<br><br>Change-Id: I3d0f15a55bb8e846=
7b75a5cea7e5787e528df131<br>Signed-off-by: Nexory &lt;St4yl3r30@hotmail=2Ed=
e&gt;<br>---<br>M Changes=2Emd<br>M README=2Ewolfssl<br>M doc/man-sections/=
tls-options=2Erst<br>M src/openvpn/ssl_openssl=2Ec<br>M tests/unit_tests/op=
envpn/test_ssl=2Ec<br>5 files changed, 101 insertions(+), 1 deletion(-)<br>=
<br></pre><pre class=3D"blocks" style=3D"font-family: monospace,monospace; =
white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn=
 refs/changes/83/2483/1</pre><pre style=3D"font-family: monospace,monospace=
; white-space: pre-wrap;"><span>diff --git a/Changes=2Emd b/Changes=2Emd</s=
pan><br><span>index a2f2a69=2E=2E92ba604 100644</span><br><span>--- a/Chang=
es=2Emd</span><br><span>+++ b/Changes=2Emd</span><br><span>@@ -23,6 +23,14 =
@@</span><br><span>   the characters mentioned above were already escaped=
=2E However, the behavior of</span><br><span>   Mbed TLS is slightly differ=
ent from OpenSSL in that it also escapes &quot;=3D&quot;=2E</span><br><span=
> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+* **A damaged `--=
crl-verify` file is no longer used in part**</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+  (OpenSSL backend, except with wolfSSL:) If a CRL in the file cannot=
 be</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  parsed, or if =
reading the file fails, OpenVPN now rejects all certificates,</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+  as it already did with Mbed TLS=
=2E Before, this CRL and all CRLs after it were</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+  ignored, so certificates revoked in them were=
 accepted=2E If all peers are</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+  rejected and the log says &quot;VERIFY ERROR: CRL not loaded&qu=
ot;, check this file=2E</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+</span><br><span> * **`secret` has been removed**</span><br><span> </sp=
an><br><span>   Static key mode (non-TLS) is no longer considered &quot;goo=
d and secure enough&quot; for</span><br><span>diff --git a/README=2Ewolfssl=
 b/README=2Ewolfssl</span><br><span>index 3e531ae=2E=2Eabc5d70 100644</span=
><br><span>--- a/README=2Ewolfssl</span><br><span>+++ b/README=2Ewolfssl</s=
pan><br><span>@@ -30,6 +30,8 @@</span><br><span>  * Windows CryptoAPI suppo=
rt</span><br><span>  * No TLS1=2E0 PRF support (No compaitbility with OpenV=
PN 2=2E5 or older or</span><br><span>    other build that do not support TL=
S EKM)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * Rejecting =
all certificates if the --crl-verify file is damaged, the CRLs</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+   before the damage are still u=
sed</span><br><span> </span><br><span> </span><br><span> ******************=
*******************************************************</span><br><span>dif=
f --git a/doc/man-sections/tls-options=2Erst b/doc/man-sections/tls-options=
=2Erst</span><br><span>index 3aa710c=2E=2Ee926985 100644</span><br><span>--=
- a/doc/man-sections/tls-options=2Erst</span><br><span>+++ b/doc/man-sectio=
ns/tls-options=2Erst</span><br><span>@@ -155,7 +155,11 @@</span><br><span> =
</span><br><span>      VERIFY WARNING: depth=3D0, unable to get certificate=
 CRL</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-  but the connection will be allowed=2E  If the optional :code:`dir` flag<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+  but the connection=
 will be allowed=2E  If a CRL in the file cannot be parsed,</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+  or if reading the file fails, all=
 certificates are rejected until the size</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+  or modification time of the file changes=2E  With O=
penSSL, a damaged BEGIN or</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+  END line may cause a CRL to be skipped without an error=2E  With w=
olfSSL, the</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  CRLs b=
efore the damage are still used=2E  If the optional :code:`dir` flag</span>=
<br><span>   is specified, enable a different mode where the ``crl-verify``=
 is</span><br><span>   pointed at a directory containing files named as rev=
oked serial numbers</span><br><span>   (the files may be empty, the content=
s are never read)=2E If a client</span><br><span>diff --git a/src/openvpn/s=
sl_openssl=2Ec b/src/openvpn/ssl_openssl=2Ec</span><br><span>index 41ec9c3=
=2E=2E3bf9dc6 100644</span><br><span>--- a/src/openvpn/ssl_openssl=2Ec</spa=
n><br><span>+++ b/src/openvpn/ssl_openssl=2Ec</span><br><span>@@ -1398,6 +1=
398,24 @@</span><br><span>              * raised last; ERR_peek_error() wou=
ld be the oldest queued one=2E</span><br><span>              */</span><br><=
span>             bool eof =3D ERR_GET_REASON(ERR_peek_last_error()) =3D=3D=
 PEM_R_NO_START_LINE;</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+#if !defined(ENABLE_CRYPTO_WOLFSSL)</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+            /*</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+             * The same error is raised if reading the file fa=
ils, so ask the</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
         * BIO too=2E If this is not the end of the file, don&#39;t use any=
 of</span><br><span style=3D"color: hsl(120, 100%, 40%);">+             * t=
he CRLs read so far=2E A CRL that is missing only causes a</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+             * warning in verify_cal=
lback(), but without any CRL</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+             * tls_verify_crl_missing() makes us reject all certif=
icates=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+          =
   *</span><br><span style=3D"color: hsl(120, 100%, 40%);">+             * =
With wolfSSL, neither the error nor BIO_eof() reliably tells</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+             * the end of a valid =
file from a damaged CRL=2E</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+             */</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+            if (!eof || !BIO_eof(in))</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+            {</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+                sk_X509_CRL_pop_free(crls, X509_CRL_free);</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+                crls =
=3D NULL;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+          =
      num_crls_loaded =3D 0;</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+            }</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+#endif</span><br><span>             /* but warn if no CRLs have been loa=
ded */</span><br><span>             if (num_crls_loaded &gt; 0 &amp;&amp; e=
of)</span><br><span>             {</span><br><span>diff --git a/tests/unit_=
tests/openvpn/test_ssl=2Ec b/tests/unit_tests/openvpn/test_ssl=2Ec</span><b=
r><span>index 9a28a9d=2E=2E121c71e 100644</span><br><span>--- a/tests/unit_=
tests/openvpn/test_ssl=2Ec</span><br><span>+++ b/tests/unit_tests/openvpn/t=
est_ssl=2Ec</span><br><span>@@ -1082,6 +1082,73 @@</span><br><span>     fre=
e_certificate(cert);</span><br><span> }</span><br><span> </span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+/* Generated with an empty index=2Etx=
t as database of the CA and</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+ * openssl req -x509 -newkey ec -pkeyopt ec_paramgen_curve:prime256=
v1 -keyout ca=2Ekey -noenc \</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+ * -sha256 -days 3650 -subj &#39;/CN=3Dovpn-test-ca&#39; -out ca=
=2Ecrt</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * openssl ca=
 -gencrl -config ca=2Ecnf -cert ca=2Ecrt -keyfile ca=2Ekey -md sha256 -crld=
ays 3650 */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#define =
UNITTEST_CRL                                                     \</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    &quot;-----BEGIN X509 CR=
L-----\n&quot;                                         \</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    &quot;MIGbMEMwCgYIKoZIzj0EAwIwFzEV=
MBMGA1UEAwwMb3Zwbi10ZXN0LWNhFw0yNjEy\n&quot; \</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    &quot;MjUxMDIxMDhaFw0zNjEyMjIxMDIxMDhaMAoGCC=
qGSM49BAMCA0gAMEUCIQCSqdWH\n&quot; \</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    &quot;3jBAHNXQ//f2UIZ94yGK/yzr0YQKkNj7De/zegIgXgbAi6fR=
M+OgySB4SGZj8OzZ\n&quot; \</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    &quot;S9hCosYrcm2s41ydDZM=3D\n&quot;                            =
                 \</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   &quot;-----END X509 CRL-----\n&quot;</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+static bool</span><br><span style=3D"color: hsl(120, 100%, 40%);">+crl_mis=
sing_after_reload(struct tls_root_ctx *ctx, const char *crl, bool crl_inlin=
e)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    const struct tls_options opt =
=3D { =2Essl_ctx =3D ctx, =2Ecrl_file =3D crl };</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    backend_tls_ctx_reload_crl(ctx, crl, crl_inline);</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    return tls_verify_crl_missi=
ng(&amp;opt);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+static void</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+test_reload_crl_bundle(void **state)</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+#if defined(ENABLE_CRYPTO_WOLFSSL)</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    /* see backend_tls_ctx_reload_c=
rl() */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    skip();<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    return;</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    const char *bundle =3D &quot;# first\n&quot; UNITTEST_CR=
L &quot;\n# second\n&quot; UNITTEST_CRL;</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    const char *bad_first =3D &quot;-----BEGIN X509 CR=
L-----\n%\n-----END X509 CRL-----\n&quot; UNITTEST_CRL;</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    const char *bad_second =3D</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+        UNITTEST_CRL &quot;-=
----BEGIN X509 CRL-----\n%\n-----END X509 CRL-----\n&quot; UNITTEST_CRL;</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    const char *trunca=
ted =3D UNITTEST_CRL &quot;-----BEGIN X509 CRL-----\nMIGw\n&quot;;</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    struct tls_root_ctx ctx =3D { 0 };</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    tls_ctx_new(&amp;ctx);</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    assert_false(crl_missing_after_reloa=
d(&amp;ctx, bundle, true));</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+#if defined(ENABLE_CRYPTO_OPENSSL)</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    assert_int_equal(sk_X509_CRL_num(ctx=2Ecrls), 2)=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    /* a list that is only partially readable must=
 not be used at all */</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    assert_true(crl_missing_after_reload(&amp;ctx, bad_first, true));</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_true(crl_mi=
ssing_after_reload(&amp;ctx, bad_second, true));</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    assert_true(crl_missing_after_reload(&amp;=
ctx, truncated, true));</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    assert_false(crl_missing_after_reload(&amp;ctx, bundle, true));</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    /* zeros between two CRLs, as a crash=
 can leave them, are not EOF */</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    struct gc_arena gc =3D gc_new();</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    const char *crlfile =3D platform_create_te=
mp_file(platform_get_tmp_dir(), &quot;crl&quot;, &amp;gc);</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    const char zeros[512] =3D { 0 };=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    FILE *fp =3D fo=
pen(crlfile, &quot;wb&quot;);</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    assert_non_null(fp);</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    assert_true(fputs(UNITTEST_CRL, fp) &gt;=3D 0);</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(fwrite(=
zeros, sizeof(zeros), 1, fp), 1);</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    assert_true(fputs(UNITTEST_CRL, fp) &gt;=3D 0);</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(fclose(f=
p), 0);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_t=
rue(crl_missing_after_reload(&amp;ctx, crlfile, false));</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    unlink(crlfile);</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    gc_free(&amp;gc);</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    tls_ctx_free(&amp;ctx);</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+</span><br><span> void</span><br><span> ssl_test_extract_peer_in=
fo(void **state)</span><br><span> {</span><br><span>@@ -1173,6 +1240,7 @@</=
span><br><span>         cmocka_unit_test(ssl_test_reject_null_in_cert_subje=
ct),</span><br><span>         cmocka_unit_test(ssl_test_escape_rfc_2253_cha=
rs_in_subject),</span><br><span>         cmocka_unit_test(ssl_test_escape_c=
trl_chars_in_subject),</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+        cmocka_unit_test(test_reload_crl_bundle),</span><br><span>      =
   cmocka_unit_test(ssl_test_extract_peer_info),</span><br><span>         c=
mocka_unit_test(test_acc_parse_client_messages),</span><br><span>         c=
mocka_unit_test(test_parse_acc_parameters),</span><br></pre><p>To view, vis=
it <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2483?usp=3Demail">=
change 2483</a>=2E To unsubscribe, or for help writing mail filters, visit =
<a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a=
>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div i=
temscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><l=
ink itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/248=
3?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></di=
v>

<div style=3D"display:none"> Gerrit-MessageType: newchange </div>
<div =
style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"displa=
y:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-C=
hange-Id: I3d0f15a55bb8e8467b75a5cea7e5787e528df131 </div>
<div style=3D"di=
splay:none"> Gerrit-Change-Number: 2483 </div>
<div style=3D"display:none">=
 Gerrit-PatchSet: 1 </div>
<div style=3D"display:none"> Gerrit-Owner: Nexor=
y &lt;NexoryOSS@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-=
Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=
=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourc=
eforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne=
 Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>

</body></html>
--HskAKooVzbQ=--


--===============8819771193963172036==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============8819771193963172036==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============8819771193963172036==--

