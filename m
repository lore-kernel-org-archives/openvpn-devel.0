Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA48C606A335
	for <openvpn-devel@archiver.kernel.org>; Thu,  3 Dec 2026 08:06:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=NpGmyafP;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=XZ1bCpNd;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Efe+ruo1;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=NW0mm5wk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=jOWM+XaDeMcHhauYrr1grMIU3EO9AZV56iE8STBsVfY=; b=NpGmyafPCHDSiyw+WLX5DcF5yg
	rN38Ns9UXqSP+QKbhrdqNvYN2CZ7FhXflBYNDxZf/g5xiE9+YCBM/at04AsX3sGxx/Sud4eXRP2iT
	tZ4aL5X0i1xyrIFrCW/XICb1lOjjs1GEQ+vtvKgqwWEsiITPtopHh56BuX0GmDAtObMc=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xZ1pi-000000003Ct-36MG;
	Thu, 03 Dec 2026 08:06:26 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xZ1ph-000000003Aj-16v4
 for openvpn-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 08:06:25 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=qgXfXJKmS1FBMzwUgM/RuWlMsBL+u2cvBjgyR1+ZTEc=; b=XZ1bCpNdarKF1FqMRgnh5NUuwr
 LnaW2/GhjV7Eh/91HL86pWUCkshXyphZrqaR6G0v6Zw/1mVjabxJSTv0Kv4l9EhXPDpYAlqMLFvpk
 xKCfN6jamC94Lubv1qlNPRhZ4ReG3tRrQqn/+ZZ41ASa+kyQIDnmCX8tzukJPZxkNkfI=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=qgXfXJKmS1FBMzwUgM/RuWlMsBL+u2cvBjgyR1+ZTEc=; b=Efe+ruo1sB/GpYHlLjs7ATKsdh
 IB5L/iVKqCPFcTvR5S8tW5GaWKI/khFxscGaGRnULQnHoTxxnKmXGH4C3G1R8kBlgGfftHGRfEQdy
 e1+luB1/SNH5BuqtVUApe7431GF0ZqqB+IESRF8g/eWgtqw0leasCKoxsoWscf371mnE=;
Received: from mail-wr1-f46.google.com ([209.85.221.46])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xZ1pc-000000005lO-0hHQ for openvpn-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 08:06:25 +0000
Received: by mail-wr1-f46.google.com with SMTP id
 ffacd0b85a97d-4aa5833c263so13318754f8f.2
 for <openvpn-devel@lists.sourceforge.net>;
 Thu, 03 Dec 2026 00:06:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796285173; x=1796889973; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=qgXfXJKmS1FBMzwUgM/RuWlMsBL+u2cvBjgyR1+ZTEc=;
 b=NW0mm5wkgBb9Z0Q+vCJ5mdZwZSVpZyUNQQq+rzIYSFetLfBl+0S6P9yuEMf8MyPxQd
 A/gr+0tWgE4soqKpXOcOnF/pTZj8fiYnU5tferYTdn/nVeR4JpVqxvTMXSN4xX/KJRkx
 YCQj7p89z+oD+EsFZJaJ8bc0LcyWNzzq+NuRz7YH/u48lseANOqhp/1CaZ/gBhJJoZFM
 N7ZcZ1j/LgoT+u00LenFmDhrBpZe68/lVz92FQSINpMZWRevOXd9uRLn7cwFdqoWIB+0
 CMLvj9BChbTzyQM26ycLbJ14Uq+1lmH9PSlOFLqNnhEz9a1lKixF+w2kmC4J5Y+njJ8b
 wQSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796285173; x=1796889973;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=qgXfXJKmS1FBMzwUgM/RuWlMsBL+u2cvBjgyR1+ZTEc=;
 b=L6m0qCXOgI9jTlWwEVx23hckKb5ah31LppqZCeUfcoKvhB2vBn59s2fUne3PNBEXHg
 Ae3kpceu3zDksv/X/2I9mFQFsQfMeulcUlYpDRJga1F869iEof00F041gerTN1x33/ef
 kBLzS4PM2mqP5qG+tIbsi7K4fsa2aoSuSeOSR2M72nLML4GqpWpsbKOmxGJR8KKEVxmU
 mFjBxUTKRt+Px2RPQlWe1If8JAdEYgWJfO6q7r7ljISnFyh35u4WHwewDl+TV64svvn3
 4U62EuVBsmbNl0giU7vHo9HaZiecvcHoFEhjiA/T8Z8u1DsTTCef1ViYkAujTKMByyWY
 EOgw==
X-Gm-Message-State: APuU4Z+4jYeZ3kvUcJ/aSJLLiZ1jy179bIEyuqX1GIET7un24n9eYpHy
 w5lB5p3Bvv2GI1y5/pHD6Xs85QRAdZuJP2GLZuFYV3aeNvLfYsTEXKl3eby6slFBpkyMebERH4U
 qf4WrEkMLthHC55F0vz0tK7/DLuMGXSzb5FKv0/XFJbfWwhojHzw+UdhQXMrGFrtEFMU+RZwTKz
 EuamRB4Q==
X-Gm-Gg: AZFdTZdnlAMmRcNp3Yl4dF9OnyfgIboqTJuU3SczOEyxFCHDFiNoM/J+ukGXf0cmCsl
 csFoKkd7kFpVC2mrH8pWzMmCJUkKpzcdTiTZcmj7uyDjF0W/MztCuhOGltI8MWhcYp+DSpAILRM
 R1w0eYHX7wf/QEehcTT/W+MKhkiP78pTNALQe69UZaUepw6kc/PeAajbuIam7J4qT55HqHLcyhS
 MRGD2WMDswPTITXAUYrvi8JpQ5Owo2aVBovPPk1YzrNVePQGIatn6kw7Kx+v2HpFM8E9QBlCQUr
 XKm8nt+vIJZwZo1jV6aRZAed7TrR/AMlBCnu8dwD1gWEWNnM7YtLlx9cQEkjoKoEtLNPrr3sqdt
 u6KPQLDac9umWxr0E3fm3woerYl4Y9+xlqsapoyrJiMM6vOX4L/ltsbFGbbqCaJ4VwvnphM58Bf
 FA7m9a9ZIYRtfIp56zek+aR8awt8hmdP4G6LTvH8GWRugV2GYP5HCgwte8TkIw+rE9W8XSs4rV3
 GJ26/xZGQhh3UtGT7DCEUQ4nFWxIT5V0Rw5WnrAWGSr7HE2T7Mgqxdk+7qSrZJIVosppxY3/EsT
 QM1rtN+G+HOurPI9ihEJe1B5OwbxhfAX4btvsiA6JsnVh+JTHm0226+s/JrI/X4nqBzC12Af33Y
 JsmJWPaLSH2giCTLI3za/+dmcKFZdFNfEyoulgV5IaG82GXCDWnRWY7LMVFCyRx1+UJ4rX7alS7
 Wfcv0c7KzpAGi1Pw==
X-Received: by 2002:a05:600c:8184:b0:4a3:5a7b:6002 with SMTP id
 5b1f17b1804b1-4bb8881e969mr818234945e9.28.1796285173409; 
 Thu, 03 Dec 2026 00:06:13 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb906cdcc1sm762051145e9.2.2026.12.03.00.06.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 00:06:13 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Thu, 3 Dec 2026 08:06:12 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I3d75dd5bb79eb2b76c9a14520be6deffe311e1f5
X-Gerrit-Change-Number: 2400
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2400?usp=email>
X-Gerrit-Commit: a7034787600194a89b0ef392f4d75e4956692c65
References: <gerrit.1796285169000.I3d75dd5bb79eb2b76c9a14520be6deffe311e1f5@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2Mjg1MTY5MDAwLkkzZDc1ZGQ1YmI3OWViMmI3NmM5YTE0NTIwYmU2ZGVmZmUzMTFlMWY1QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <c1e00c225a3a25f6b71aa84f77f6509f9847cef5-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xZ1pc-000000005lO-0hHQ
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: crypto_mbedtls:
 don't crash in the TLS 1.0 PRF without MD5 or SHA1
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= via Openvpn-devel
 <openvpn-devel@lists.sourceforge.net>
Reply-To: razvanc@mailbox.org, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net
Cc: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============2510969099825324116=="
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2510969099825324116==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="ePyb28lPngA="; charset=UTF-8

--ePyb28lPngA=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2400?usp=3Demail

to review the following change=2E
=


Change subject: crypto_mbedtls: don't crash in the TLS 1=2E0 PRF without =
MD5 or SHA1
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

c=
rypto_mbedtls: don't crash in the TLS 1=2E0 PRF without MD5 or SHA1

md_inf=
o_table only has the MD5 and SHA1 entries if the crypto library
was built w=
ith them=2E Without them md_get() returns NULL, and the PRF
check that opti=
ons_process_mutate_prf() runs at startup crashed in
tls1_P_hash()=2E

Retur=
n false instead, so OpenVPN falls back to the existing "PRF not
supported" =
handling=2E

Change-Id: I3d75dd5bb79eb2b76c9a14520be6deffe311e1f5
Signed-of=
f-by: Razvan Cojocaru <razvanc@mailbox=2Eorg>
---
M src/openvpn/crypto_mbed=
tls=2Ec
1 file changed, 2 insertions(+), 1 deletion(-)



  git pull ssh://=
gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/00/2400/1

diff --git a/s=
rc/openvpn/crypto_mbedtls=2Ec b/src/openvpn/crypto_mbedtls=2Ec
index 58c1fd=
2=2E=2E0a645d6 100644
--- a/src/openvpn/crypto_mbedtls=2Ec
+++ b/src/openvp=
n/crypto_mbedtls=2Ec
@@ -926,7 +926,8 @@
     const md_info_t *md5 =3D md_g=
et("MD5");
     const md_info_t *sha1 =3D md_get("SHA1");
 
-    if (label_=
len > (size_t)INT_MAX)
+    /* NULL if the crypto library was built without=
 MD5 or SHA1 */
+    if (!md5 || !sha1 || label_len > (size_t)INT_MAX)
    =
 {
         return false;
     }

-- 
To view, visit https://gerrit=2Eopenv=
pn=2Enet/c/openvpn/+/2400?usp=3Demail
To unsubscribe, or for help writing m=
ail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Ger=
rit-MessageType: newchange
Gerrit-Project: openvpn
Gerrit-Branch: master
Ge=
rrit-Change-Id: I3d75dd5bb79eb2b76c9a14520be6deffe311e1f5
Gerrit-Change-Num=
ber: 2400
Gerrit-PatchSet: 1
Gerrit-Owner: R=C4=83zvan Cojocaru <razvanc@ma=
ilbox=2Eorg>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Ger=
rit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Atte=
ntion: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>

--ePyb28lPngA=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>R=C4=83zvan Cojocaru would li=
ke Arne Schwabe to <strong>review</strong> this change=2E
</p><p><a href=3D=
"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2400?usp=3Demail">View Change</=
a></p><pre class=3D"blocks" style=3D"font-family: monospace,monospace; whit=
e-space: pre-wrap;">crypto_mbedtls: don&#39;t crash in the TLS 1=2E0 PRF wi=
thout MD5 or SHA1<br><br>md_info_table only has the MD5 and SHA1 entries if=
 the crypto library<br>was built with them=2E Without them md_get() returns=
 NULL, and the PRF<br>check that options_process_mutate_prf() runs at start=
up crashed in<br>tls1_P_hash()=2E<br><br>Return false instead, so OpenVPN f=
alls back to the existing &quot;PRF not<br>supported&quot; handling=2E<br><=
br>Change-Id: I3d75dd5bb79eb2b76c9a14520be6deffe311e1f5<br>Signed-off-by: R=
azvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt;<br>---<br>M src/openvpn/crypto=
_mbedtls=2Ec<br>1 file changed, 2 insertions(+), 1 deletion(-)<br><br></pre=
><pre class=3D"blocks" style=3D"font-family: monospace,monospace; white-spa=
ce: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/cha=
nges/00/2400/1</pre><pre style=3D"font-family: monospace,monospace; white-s=
pace: pre-wrap;"><span>diff --git a/src/openvpn/crypto_mbedtls=2Ec b/src/op=
envpn/crypto_mbedtls=2Ec</span><br><span>index 58c1fd2=2E=2E0a645d6 100644<=
/span><br><span>--- a/src/openvpn/crypto_mbedtls=2Ec</span><br><span>+++ b/=
src/openvpn/crypto_mbedtls=2Ec</span><br><span>@@ -926,7 +926,8 @@</span><b=
r><span>     const md_info_t *md5 =3D md_get(&quot;MD5&quot;);</span><br><s=
pan>     const md_info_t *sha1 =3D md_get(&quot;SHA1&quot;);</span><br><spa=
n> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-    if (label_len =
&gt; (size_t)INT_MAX)</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    /* NULL if the crypto library was built without MD5 or SHA1 */</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    if (!md5 || !sha1 || l=
abel_len &gt; (size_t)INT_MAX)</span><br><span>     {</span><br><span>     =
    return false;</span><br><span>     }</span><br></pre><p>To view, visit =
<a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2400?usp=3Demail">cha=
nge 2400</a>=2E To unsubscribe, or for help writing mail filters, visit <a =
href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=
=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div it=
emscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><li=
nk itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2400=
?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div=
>

<div style=3D"display:none"> Gerrit-MessageType: newchange </div>
<div s=
tyle=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display=
:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Ch=
ange-Id: I3d75dd5bb79eb2b76c9a14520be6deffe311e1f5 </div>
<div style=3D"dis=
play:none"> Gerrit-Change-Number: 2400 </div>
<div style=3D"display:none"> =
Gerrit-PatchSet: 1 </div>
<div style=3D"display:none"> Gerrit-Owner: R=C4=
=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display=
:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </=
div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-deve=
l@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-=
Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>

</body><=
/html>
--ePyb28lPngA=--


--===============2510969099825324116==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============2510969099825324116==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============2510969099825324116==--

