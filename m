Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC3BE606A325
	for <openvpn-devel@archiver.kernel.org>; Wed,  2 Dec 2026 15:00:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=MLVB161J;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=KutEorMa;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Vxgs3Ca0;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=JF6q1+QA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=8f0iKDr5IoQM7B+PI42nNAc9onFgTKD5seBNZtPTEpc=; b=MLVB161JczdsK7XY5/kuITd+f+
	RPhZcdSyOlRfCD79cEMdQAFSB+wmY4/g333U7E+RQL6KByFEscpXIkNssX3hnqPfVtIHmuGPA5RAt
	r3r531+TN532Fdl2+0hFiPVhmjbsTyY3+xGqPl8UtSRZYVtsvXmSxvp18Kq6EV5Gyyik=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xYlou-000000007yp-2QCg;
	Wed, 02 Dec 2026 15:00:32 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xYlos-000000007yi-1ZlG
 for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 15:00:30 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=a0hDCkPnE3gao3AQsUyQFkW1XACx/D3sYWO+wjxqgkM=; b=KutEorMay2OFzkg/Dek1ovc4NZ
 8rDMotP6r4BgaDyjrwZFGxWYCfLN0eTtRQqtOffMQvE+y2RjaleKLiKIvgfOLwyk1OV5cyyWAglyr
 1rNXAy7mM2YJAM6Ud09PuC3Ko+oQz8dH4rIm1kdvLWMuh0NWR5X+jyLD33cR4jDs7SIY=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=a0hDCkPnE3gao3AQsUyQFkW1XACx/D3sYWO+wjxqgkM=; b=Vxgs3Ca0hCPdSPWV+c9DBzKrrc
 296jHX9U7vjJq39qZJod/YuiYp/Pg93+3SEFdoH6T/jtJgOrXo5bN8W8mYZizBAbQ9J8BWl4LQVqo
 0RaqeN7AuGUu8LNKwqAass0bcyAZb/lnWWCkk00d3Hvi2eoXXnYLVb8OWWRqgzRIbpn0=;
Received: from mail-wm1-f50.google.com ([209.85.128.50])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xYloq-000000000YU-37Gs for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 15:00:30 +0000
Received: by mail-wm1-f50.google.com with SMTP id
 5b1f17b1804b1-4bb702a7548so120674135e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 02 Dec 2026 07:00:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796223622; x=1796828422; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=a0hDCkPnE3gao3AQsUyQFkW1XACx/D3sYWO+wjxqgkM=;
 b=JF6q1+QAE2lIMFHEewPUwSfZkOLGub0Lf143k2K0jLSYDsJH8EVLaclzKf+jK1yNLo
 MdG8xcNrKDL1oEVQbEaxewkc1boO+Wm8olKwb74LJODyNTqEnI7WHyjVeSn/C6Alc/s2
 X5BxCUFXpF2uhC8s3PaH+2k9rW4AYKm+2NVQ09Hx5NpiNuH/xIpPzgubR5G6dp/qns+U
 UByFwGkMn1wNgezgZO3Co+/rB83Q+B+2UOuT0KKVIbaNindi1RhIMSQyv0UCkcH/TOzN
 0i8+P95KnO4uzLVpgDNrH5MMdwvgqYFChgoVv+Ly2764BjKzgDGntWEJbX7x+5865Xqm
 9iaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796223622; x=1796828422;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=a0hDCkPnE3gao3AQsUyQFkW1XACx/D3sYWO+wjxqgkM=;
 b=1e4mW2SsTIGHDXyX7I/eb1cGd5CBXdLlG+0mezQqNHFV+RHV/0so/bjsSkPlXp7lJo
 ZZvQYoEYw+28bR5NM+u1Sxc4TvNiKPpOJz5N9kX3HUFMiZy/c+Ti3l+ueYus7ziJ38l3
 Wq3fvDsSZ8zRIEjtfgv/Iig1M2gcMSm/XEgYaR69tI7rV7DDKCEtWbGl68L8VTlHFoDQ
 mFKQlIUuT+5HE7ms++wYLfXrL14Y3UB6KspaukhXyukzZnQ9lTMLwtVcJeoKVxMUZiUI
 lxloIkG/ni+6D0Fo7dc76Vayy9o/99iSL+yD2NWi1LlW89RJk+w7wM3KPy/mTZVEKXbf
 z1KA==
X-Gm-Message-State: APuU4Z+4RLYR4ymULiSl+lXktELsLlVnTn54xhR3ax22M/bX6L63+8fd
 bkee0RSR8m82e+/UB0c79bHHDsr8Yip5/dAR6jMTvd6VD9vGCQxCP9yBolC727QwEhZuasC9uL4
 EbfmtowcWeTtow7J2nYG0ti3sBrhfuaG6+yPrQ2+ZJ5n9S4TQ3CC5VOFjfub/aEPlW8vxWVNnF6
 36qXAa1A==
X-Gm-Gg: AZFdTZc4ubGDh0FqUIxf3/uvazhX9sHZwo0KUBlXt4BCzmqS457RO/MJc+1nee3oL05
 5CuM6zk8q5FmMYYbvaaP2XCnP7UlMHajjYSEoueJ5fvTs184WEr2/Wk+utU2wPrNDl3rDotJ+Dy
 4WyXIvWKcOJSUM+vm765PiNI4qEGzHFOOv8+Tn6+knNqYiEnjDU7quKbj/+OXA97xEZoTcFKb6E
 AVpC3qshFtwEvM9n9RnEvIMcdhQg2s/ZJHa0/8Ks2FPHYUG8YTJGwJL45G1e40jpkqnhS/xylT+
 IM4M0k/zVyUQVOpjPgOyJWpP/HgXp9ftSerYPnhaE/fRz7PC5mYk8gg1Jbvg1TRjC6omeHF/gjk
 0+pyP3/mG2RVFpAqwA549H7E1UPVQ6hHMI7oNcOWLP5GagM7s7KwoiEZKl6fp6gLD0yKyk9t+5B
 73ZwNPA+7S7iG1soVBWpnxN3gruDHh6E7zKz/KD0gQ2PmSFqWP4HCsOVvVGZw9XRxao1Cc1FUS5
 TCRadEwA4C8/zZpkPp4hqVubgnsZ3u9Sg27XF2dDI2sS1bbWybpFXfzfntaMadxBGa0Eit5RDtJ
 VRwY9QB0NZ0ThHV4Y1ls1iji0D4O+N+cE28R72PHa+xoo3by1V6dISfP1Xh4qdAQg07m+8csOXy
 YHUuSb7d/WCB0z4Rl/NavzAOX6a5gINjwAbZ6m6U3eJjMdMzNA4qc7xowSMT6Ymy/0dcPdv+biI
 F6wu35nrOjOHtiBg==
X-Received: by 2002:a05:600c:a0b:b0:4b7:6a8b:9df2 with SMTP id
 5b1f17b1804b1-4bb8882432bmr794843385e9.25.1796223621984; 
 Wed, 02 Dec 2026 07:00:21 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab658e2c8csm78958258f8f.2.2026.12.02.07.00.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 07:00:21 -0800 (PST)
X-Google-Original-From: "Frank Lichtenheld (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 2 Dec 2026 15:00:21 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: Id7bb50f7cdced3a73b930b124381405e59dbfbad
X-Gerrit-Change-Number: 2391
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2391?usp=email>
X-Gerrit-Commit: b243c51398bebd1619ccb6c09601b43c07dfb8d0
References: <gerrit.1796223614000.Id7bb50f7cdced3a73b930b124381405e59dbfbad@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MjIzNjE0MDAwLklkN2JiNTBmN2NkY2VkM2E3M2I5MzBiMTI0MzgxNDA1ZTU5ZGJmYmFkQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <ab2c99896cd78180225e0e1cc6f00c0cc6175d86-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xYloq-000000000YU-37Gs
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: test_pkcs11: Avoid
 sign conversion warnings with OpenSSL forks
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
Content-Type: multipart/mixed; boundary="===============0205558673953514568=="
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============0205558673953514568==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="1j5uXYYdVjQ="; charset=UTF-8

--1j5uXYYdVjQ=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2391?usp=3Demail

to review the following change=2E
=


Change subject: test_pkcs11: Avoid sign conversion warnings with OpenSSL =
forks
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

test_pk=
cs11: Avoid sign conversion warnings with OpenSSL forks

- Use openssl_err_=
t=2E For printf just use a big type that should
  cover all the variants in=
stead of adding a dedicated format
  define=2E
- Cast return value of EVP_M=
D_size like we do everwhere else
  already=2E

Change-Id: Id7bb50f7cdced3a7=
3b930b124381405e59dbfbad
Signed-off-by: Frank Lichtenheld <frank@lichtenhel=
d=2Ecom>
---
M tests/unit_tests/openvpn/test_pkcs11=2Ec
1 file changed, 4 i=
nsertions(+), 3 deletions(-)



  git pull ssh://gerrit=2Eopenvpn=2Enet:294=
18/openvpn refs/changes/91/2391/1

diff --git a/tests/unit_tests/openvpn/te=
st_pkcs11=2Ec b/tests/unit_tests/openvpn/test_pkcs11=2Ec
index 3351eac=2E=
=2Ec6b02807 100644
--- a/tests/unit_tests/openvpn/test_pkcs11=2Ec
+++ b/tes=
ts/unit_tests/openvpn/test_pkcs11=2Ec
@@ -33,6 +33,7 @@
 #include "cert_dat=
a=2Eh"
 #include "pkcs11=2Eh"
 #include "ssl=2Eh"
+#include "openssl_compat=
=2Eh"
 
 #include <setjmp=2Eh>
 #include <cmocka=2Eh>
@@ -50,10 +51,10 @@
 =
void
 crypto_print_openssl_errors(const unsigned int flags)
 {
-    unsigne=
d long e;
+    openssl_err_t e;
     while ((e =3D ERR_get_error()))
     {=

-        msg(flags, "OpenSSL error %lu: %s", e, ERR_error_string(e, NULL))=
;
+        msg(flags, "OpenSSL error %zu: %s", (size_t)e, ERR_error_string(=
e, NULL));
     }
 }
 #endif
@@ -183,7 +184,7 @@
 static void
 sha1_fingerp=
rint(X509 *x509, uint8_t *hash, int capacity)
 {
-    assert_true(capacity =
>=3D EVP_MD_size(EVP_sha1()));
+    assert_true(capacity >=3D (int)EVP_MD_s=
ize(EVP_sha1()));
     assert_int_equal(X509_digest(x509, EVP_sha1(), hash,=
 NULL), 1);
 }
 

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openv=
pn/+/2391?usp=3Demail
To unsubscribe, or for help writing mail filters, vis=
it https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType:=
 newchange
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: =
Id7bb50f7cdced3a73b930b124381405e59dbfbad
Gerrit-Change-Number: 2391
Gerrit=
-PatchSet: 1
Gerrit-Owner: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerr=
it-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-d=
evel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwa=
be <arne-openvpn@rfc2549=2Eorg>

--1j5uXYYdVjQ=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Frank Lichtenheld would like =
Arne Schwabe to <strong>review</strong> this change=2E
</p><p><a href=3D"ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2391?usp=3Demail">View Change</a><=
/p><pre class=3D"blocks" style=3D"font-family: monospace,monospace; white-s=
pace: pre-wrap;">test_pkcs11: Avoid sign conversion warnings with OpenSSL f=
orks<br><br>- Use openssl_err_t=2E For printf just use a big type that shou=
ld<br>  cover all the variants instead of adding a dedicated format<br>  de=
fine=2E<br>- Cast return value of EVP_MD_size like we do everwhere else<br>=
  already=2E<br><br>Change-Id: Id7bb50f7cdced3a73b930b124381405e59dbfbad<br=
>Signed-off-by: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt;<br>---<br=
>M tests/unit_tests/openvpn/test_pkcs11=2Ec<br>1 file changed, 4 insertions=
(+), 3 deletions(-)<br><br></pre><pre class=3D"blocks" style=3D"font-family=
: monospace,monospace; white-space: pre-wrap;">git pull ssh://gerrit=2Eopen=
vpn=2Enet:29418/openvpn refs/changes/91/2391/1</pre><pre style=3D"font-fami=
ly: monospace,monospace; white-space: pre-wrap;"><span>diff --git a/tests/u=
nit_tests/openvpn/test_pkcs11=2Ec b/tests/unit_tests/openvpn/test_pkcs11=2E=
c</span><br><span>index 3351eac=2E=2Ec6b02807 100644</span><br><span>--- a/=
tests/unit_tests/openvpn/test_pkcs11=2Ec</span><br><span>+++ b/tests/unit_t=
ests/openvpn/test_pkcs11=2Ec</span><br><span>@@ -33,6 +33,7 @@</span><br><s=
pan> #include &quot;cert_data=2Eh&quot;</span><br><span> #include &quot;pkc=
s11=2Eh&quot;</span><br><span> #include &quot;ssl=2Eh&quot;</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+#include &quot;openssl_compat=2Eh&q=
uot;</span><br><span> </span><br><span> #include &lt;setjmp=2Eh&gt;</span><=
br><span> #include &lt;cmocka=2Eh&gt;</span><br><span>@@ -50,10 +51,10 @@</=
span><br><span> void</span><br><span> crypto_print_openssl_errors(const uns=
igned int flags)</span><br><span> {</span><br><span style=3D"color: hsl(0, =
100%, 40%);">-    unsigned long e;</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    openssl_err_t e;</span><br><span>     while ((e =3D ERR_=
get_error()))</span><br><span>     {</span><br><span style=3D"color: hsl(0,=
 100%, 40%);">-        msg(flags, &quot;OpenSSL error %lu: %s&quot;, e, ERR=
_error_string(e, NULL));</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+        msg(flags, &quot;OpenSSL error %zu: %s&quot;, (size_t)e, ERR_e=
rror_string(e, NULL));</span><br><span>     }</span><br><span> }</span><br>=
<span> #endif</span><br><span>@@ -183,7 +184,7 @@</span><br><span> static v=
oid</span><br><span> sha1_fingerprint(X509 *x509, uint8_t *hash, int capaci=
ty)</span><br><span> {</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-    assert_true(capacity &gt;=3D EVP_MD_size(EVP_sha1()));</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    assert_true(capacity &gt;=3D (i=
nt)EVP_MD_size(EVP_sha1()));</span><br><span>     assert_int_equal(X509_dig=
est(x509, EVP_sha1(), hash, NULL), 1);</span><br><span> }</span><br></pre><=
p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2391=
?usp=3Demail">change 2391</a>=2E To unsubscribe, or for help writing mail f=
ilters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demai=
l">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailM=
essage"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/=
ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c=
/openvpn/+/2391?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Chang=
e"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: newchang=
e </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div s=
tyle=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:n=
one"> Gerrit-Change-Id: Id7bb50f7cdced3a73b930b124381405e59dbfbad </div>
<d=
iv style=3D"display:none"> Gerrit-Change-Number: 2391 </div>
<div style=3D"=
display:none"> Gerrit-PatchSet: 1 </div>
<div style=3D"display:none"> Gerri=
t-Owner: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div styl=
e=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=
=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt=
;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:n=
one"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </d=
iv>

</body></html>
--1j5uXYYdVjQ=--


--===============0205558673953514568==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============0205558673953514568==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============0205558673953514568==--

