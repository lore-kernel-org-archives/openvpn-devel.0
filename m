Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3734D606A322
	for <openvpn-devel@archiver.kernel.org>; Thu,  3 Dec 2026 15:43:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Kh21myTa;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=WrFL2IKW;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=eUQyo/xg;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=Z4G1GWfK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ovhc6Vdr+K8XjHI8mE7TzmoOEc+myCR9TaqoBkWwZpU=; b=Kh21myTaqRKpi5flHxexYBjqHE
	g3JD0H3W8fBCYA1MQftykDlHWuEIk7+F8WUUppLzJEsr/SsT89lQNp8+sleWi8SXe2xvb4WOQuEXI
	PoOeZWrFA/gyoxw2alj39wzomBRFcPjoAe6bMMABhcrqqyt9iMu44PoXfaK/8Nug5FaE=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xZ8xt-0000000073T-1hho;
	Thu, 03 Dec 2026 15:43:21 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xZ8xs-0000000073L-1Jbm
 for openvpn-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 15:43:20 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=wYFykL3WIl0uHGj8bzTWS/w1d5iHnhheuOJ7ZCSNbow=; b=WrFL2IKWETfuzASEBuhZt19ca7
 LOY4v63XQpUmiQDKLe0b/7sYyhQQsWX7fbtu5YRzJZV03RtcVRnh0F7EYPDUlRrQuoW7qEWVYpIdO
 4NlgfyyGGkZqesePZ7UfL+eIbWEpeAJODGJZVs1te0jVRsDFfDtknKeXpybQAwF5zKZk=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=wYFykL3WIl0uHGj8bzTWS/w1d5iHnhheuOJ7ZCSNbow=; b=eUQyo/xgTOEYW0OKsNDUn80Uw+
 x9WkMHd/sitR3RD4zH25ssSi5AEE0bZ7T+o3RcVTeJtb6MLSlWRDqLoElE/R2LAr8cUNDFpltAQUO
 gBCXGbD3DWUN3UkJj/8rt8Fcsy851zyVsMPr30ovQMMvfxpaK7QShXnDqZA/KGrHoKo0=;
Received: from mail-wr1-f42.google.com ([209.85.221.42])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xZ8xq-000000002kx-2zXu for openvpn-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 15:43:20 +0000
Received: by mail-wr1-f42.google.com with SMTP id
 ffacd0b85a97d-491971ac844so12621339f8f.2
 for <openvpn-devel@lists.sourceforge.net>;
 Thu, 03 Dec 2026 07:43:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796312592; x=1796917392; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=wYFykL3WIl0uHGj8bzTWS/w1d5iHnhheuOJ7ZCSNbow=;
 b=Z4G1GWfKpdRjBdG7z0BOXDQaPWpC14Zs9qr9sQCGqzGfWopULSJajvxltLXxB5Cb6b
 aF6EwTdUt5StmD92T4ExryoyoRN/9M73Gz4TV1Ax4dsdDbnb1YHZu27t8mdU4uBMnExM
 WM6U01jyTIvO0c1xdfgfF6Ey+nDOpzCMhSdKMV2DkPgvKrpg5sLWk0aFdPkM9jHHfP1w
 SgigeKjXFzKoBZ2iV5oh8i1UkdD/bAaxX4qMLWt/RKXKN9UKJwD2YLpENKxacJ4NZwb4
 6n+ojTz+K1FN6U6m+iBUoP0f43G8s0i4giJZF6LE1nxihPRL0YSG5BzVLLxr9xkCscBr
 yn6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796312592; x=1796917392;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=wYFykL3WIl0uHGj8bzTWS/w1d5iHnhheuOJ7ZCSNbow=;
 b=cnkhTBJ2RXaYcBgLIspmrjQD0PI14SiLXMGy2+DRX2TL2dEtrof+/QBSHrqTwfPozb
 dQIkn7wcA3/sKG09G4e2K+3lLaJdAtI0O7oO6hcho/8qqdXLitfFuvR2gAMLhQ68o7+t
 BhXa31X0dF13uS5jJoHqXvAVX6oFtViMnE5py5qqcpf0v+76AHIjaeOdlQgj3WcYVu3V
 ugLIybeB8q137kqKddZBDzhOyWWP3qKbRkUF2CHe5ri4oTp1TjGLT5sWKdqzDyeBXvgr
 ZbN7laKd5Pcq/4/h0E+udZSle1Br2hSryFViGC+s2yLpWdcWUMLLiUvAxjerPHsCUkbK
 MSsw==
X-Gm-Message-State: APuU4Z8zKi0nYob1fM4a6DBBEsd/XHY7H5VqoxP1/l2Mfvje+DuU9Ew6
 BWqwoKDJXxCBpMURjjXhmhomUHNnFe+KcrRtguNsOd+gKaTHxwSbJnM7OPt+z8ZRBLQfMd/RkKf
 wLALKcoIvh6Pb8vmbpG9DCFKwWw+x2nfKK9u0HiWJUZZGxKDouBRlPXx+ypbgpkHpNvQ/
X-Gm-Gg: AZFdTZelhGkBIdRLL/MOwLCJk7WhYYstiW7khSLl1AkHquu07xiyublzYU+t3kEe7kJ
 ExBLVUo/MDFGoRKLRKI9z/J0vYTr381MtkuqzT18QYsAqaKYuyWjNizgzltSiI++eBf5KHHvR0D
 TJLoR/tKdfi1KgY7hRtUEsCATMZjtsLY6ZRP2luhSWUmOWEu3hKhFDgdy1pYbt4ka/lZCxtz+B9
 bM9pDLwwvm9CPgfZY7w7hmfBcDFQHZSR2HfapFMOW7hxMzLu9saeGomWIKu9u6nWIGK98XZQtKd
 /EIkMAOX7QkWZw7LLumFhaNvoKGs8PloDIIGGcJfVC0JAEDLVqauTCgNGb2MYw7t49mevB8zHZG
 56J5QlTFiMGLzlNjrRBRvjamKkAKUZGp4Wdnjwc8jzNoEUp0fDfGderYf0flHX/99zh4JBD8X1l
 Zw0rwLb9ANVndnRet1Lllz0umpeI1QF5YfPfNU3dISzGPKnrDUMrzUjYoSaYtcUv7D34R/FWEjh
 IL2v/Xsy0MhAh03mSRlO5Ez5HPtI7K0pJWck6kHWiQACODmC3rI+NZcCjVNU6dyqIESEF/DHvLc
 9CVAk8G5YerlgmqCQxjMOiQ5zxqdnuDpK3q12whNTvmM94VygjS2IFMfDXJAJRL64Lyk6ge+mAD
 4/ifAIMb/41ODfW4dhyEqOD5mAP+9p0OAhduUJaHfIZnjrUn1pwJRwzBoiOrWy+snT5bxtNo1kV
 t3UhUraOTLt6ThzQ==
X-Received: by 2002:a5d:64cc:0:b0:4b6:28a0:2b2c with SMTP id
 ffacd0b85a97d-4b628a02b39mr62833484f8f.21.1796312591948; 
 Thu, 03 Dec 2026 07:43:11 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab9cf005f2sm71362111f8f.45.2026.12.03.07.43.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 07:43:11 -0800 (PST)
X-Google-Original-From: "Frank Lichtenheld (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Thu, 3 Dec 2026 15:43:10 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: Ic4a2611bcd77f2c00fe9176ea034996cd35f7988
X-Gerrit-Change-Number: 2406
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2406?usp=email>
X-Gerrit-Commit: 83a0e305369754ffe4d100230ab03534f89cfaef
In-Reply-To: <gerrit.1796309718000.Ic4a2611bcd77f2c00fe9176ea034996cd35f7988@gerrit.openvpn.net>
References: <gerrit.1796309718000.Ic4a2611bcd77f2c00fe9176ea034996cd35f7988@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MzA5NzE4MDAwLkljNGEyNjExYmNkNzdmMmMwMGZlOTE3NmVhMDM0OTk2Y2QzNWY3OTg4QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <28d4f26e61eea27ec61f2c0a4ec5c53be9650c6d-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xZ8xq-000000002kx-2zXu
Subject: [Openvpn-devel] [S] Change in openvpn[release/2.6]: openssl_compat:
 Add X509_get0_serialNumber for OpenSSL 1.0.2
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
Content-Type: multipart/mixed; boundary="===============1683732879927565322=="
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1683732879927565322==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="2XU9ntAxhGU="; charset=UTF-8

--2XU9ntAxhGU=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe, =


I'd like you to reexamine a change=2E Please visit

    https://gerrit=2E=
openvpn=2Enet/c/openvpn/+/2406?usp=3Demail

to look at the new patch set (#=
2)=2E


Change subject: openssl_compat: Add X509_get0_serialNumber for Open=
SSL 1=2E0=2E2
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=


openssl_compat: Add X509_get0_serialNumber for OpenSSL 1=2E0=2E2

Usage i=
ntroduced in commit
a384115456c190ec7c7ec5cdfae1624d6d196f31
("Reject certi=
ficates with too large serial numbers")=2E

Change-Id: Ic4a2611bcd77f2c00fe=
9176ea034996cd35f7988
Signed-off-by: Frank Lichtenheld <frank@lichtenheld=
=2Ecom>
---
M src/openvpn/openssl_compat=2Eh
1 file changed, 12 insertions(=
+), 0 deletions(-)


  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn =
refs/changes/06/2406/2

diff --git a/src/openvpn/openssl_compat=2Eh b/src/o=
penvpn/openssl_compat=2Eh
index 03ece13=2E=2E42cd999 100644
--- a/src/openv=
pn/openssl_compat=2Eh
+++ b/src/openvpn/openssl_compat=2Eh
@@ -208,6 +208,1=
8 @@
 }
 
 /**
+ * Get the serial number from a X509 certificate
+ *
+ * @p=
aram x                  X509 certificate
+ * @return                   The =
certificate serial number
+ */
+static inline const ASN1_INTEGER *
+X509_ge=
t0_serialNumber(const X509 *x)
+{
+    return (const ASN1_INTEGER *)X509_ge=
t_serialNumber((X509 *)x);
+}
+
+/**
  * Fetch the X509 object stack from t=
he X509 store
  *
  * @param store              X509 object store

-- 
To v=
iew, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2406?usp=3Demail
To u=
nsubscribe, or for help writing mail filters, visit https://gerrit=2Eopenvp=
n=2Enet/settings?usp=3Demail

Gerrit-MessageType: newpatchset
Gerrit-Projec=
t: openvpn
Gerrit-Branch: release/2=2E6
Gerrit-Change-Id: Ic4a2611bcd77f2c0=
0fe9176ea034996cd35f7988
Gerrit-Change-Number: 2406
Gerrit-PatchSet: 2
Gerr=
it-Owner: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: Arne=
 Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-dev=
el@lists=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@=
rfc2549=2Eorg>

--2XU9ntAxhGU=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Frank Lichtenheld <strong>upl=
oaded patch set #2</strong> to this change=2E</p><p><a href=3D"https://gerr=
it=2Eopenvpn=2Enet/c/openvpn/+/2406?usp=3Demail">View Change</a></p><pre cl=
ass=3D"blocks" style=3D"font-family: monospace,monospace; white-space: pre-=
wrap;">openssl_compat: Add X509_get0_serialNumber for OpenSSL 1=2E0=2E2<br>=
<br>Usage introduced in commit<br>a384115456c190ec7c7ec5cdfae1624d6d196f31<=
br>(&quot;Reject certificates with too large serial numbers&quot;)=2E<br><b=
r>Change-Id: Ic4a2611bcd77f2c00fe9176ea034996cd35f7988<br>Signed-off-by: Fr=
ank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt;<br>---<br>M src/openvpn/ope=
nssl_compat=2Eh<br>1 file changed, 12 insertions(+), 0 deletions(-)<br><br>=
</pre><pre class=3D"blocks" style=3D"font-family: monospace,monospace; whit=
e-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn ref=
s/changes/06/2406/2</pre><pre style=3D"font-family: monospace,monospace; wh=
ite-space: pre-wrap;"><span>diff --git a/src/openvpn/openssl_compat=2Eh b/s=
rc/openvpn/openssl_compat=2Eh</span><br><span>index 03ece13=2E=2E42cd999 10=
0644</span><br><span>--- a/src/openvpn/openssl_compat=2Eh</span><br><span>+=
++ b/src/openvpn/openssl_compat=2Eh</span><br><span>@@ -208,6 +208,18 @@</s=
pan><br><span> }</span><br><span> </span><br><span> /**</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+ * Get the serial number from a X509 ce=
rtificate</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+ * @param x                =
  X509 certificate</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
* @return                   The certificate serial number</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+ */</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+static inline const ASN1_INTEGER *</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+X509_get0_serialNumber(const X509 *x)<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    return (const ASN1_INTEGER *)X509_=
get_serialNumber((X509 *)x);</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+/**</span><br><span>  * Fetc=
h the X509 object stack from the X509 store</span><br><span>  *</span><br><=
span>  * @param store              X509 object store</span><br></pre><p>To =
view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2406?usp=
=3Demail">change 2406</a>=2E To unsubscribe, or for help writing mail filte=
rs, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">s=
ettings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessa=
ge"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/View=
Action"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/ope=
nvpn/+/2406?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/>=
</div></div>

<div style=3D"display:none"> Gerrit-MessageType: newpatchset =
</div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div sty=
le=3D"display:none"> Gerrit-Branch: release/2=2E6 </div>
<div style=3D"disp=
lay:none"> Gerrit-Change-Id: Ic4a2611bcd77f2c00fe9176ea034996cd35f7988 </di=
v>
<div style=3D"display:none"> Gerrit-Change-Number: 2406 </div>
<div styl=
e=3D"display:none"> Gerrit-PatchSet: 2 </div>
<div style=3D"display:none"> =
Gerrit-Owner: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div=
 style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc=
2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel=
 &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"displ=
ay:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt;=
 </div>

</body></html>
--2XU9ntAxhGU=--


--===============1683732879927565322==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============1683732879927565322==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============1683732879927565322==--

