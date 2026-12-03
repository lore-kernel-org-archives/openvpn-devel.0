Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23438606A322
	for <openvpn-devel@archiver.kernel.org>; Thu,  3 Dec 2026 14:55:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Qxsd1GxF;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=bBO8ZA2C;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=i0KDg8Ba;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=Fk4gkHW0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=dQghAS4kCGTYaKH+aCZ7tpPaWMxXPQj4fSeHz3I76qc=; b=Qxsd1GxFWjsdPTaq95Q+v+Xqg0
	lhKE+WT19Dkb8r35o1X5ztufB9KBChfr7PTLIAPASMQ5BXOJ4kJE9AsH/lCohHMNLAwK8YkW4Is8y
	YEgzswUUgf+aYj/qZ6X0w6d1ZR21d6Jwu2ovX0X5kTWUZwVffgf0bAxFSLeBsyM6DmdA=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xZ8Db-000000004mx-0vtq;
	Thu, 03 Dec 2026 14:55:31 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xZ8DZ-000000004mq-3I1C
 for openvpn-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 14:55:29 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=hyhW1p/yPCpVR6WoE2LGmusHiHXE5rmpkvmQkAePzGc=; b=bBO8ZA2CfJvsJrZ/3SF+xrtF1u
 PLewzSj3WhP7ZZOFRjEI4RVRIw/SJHL63EcBMUt+q0XKMJolJZVl6V76ODhzTdpN4pA7YmI/dVzWd
 x1vz8czePwvfZb7RZgsq+ubhDIRd010oEgbxTiF9u9Z2uoUVEDv0A8Q2buYGESiYj7A0=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=hyhW1p/yPCpVR6WoE2LGmusHiHXE5rmpkvmQkAePzGc=; b=i0KDg8BaszOdrP/K6mNx8vhDHy
 zuLSzCd7CdgKiVMUVZFUSRsxF7XMzdf9iDn81GxotPbSDCs+QMg4kPnfqAGfqE6WSY8zDnE9nIszb
 F/iqNcTywiuwOAC4TcziWP18vtxX74+1TDWFJpFfDBLhpaG2RofcQvh+O/cCZTGr+rlw=;
Received: from mail-wr1-f41.google.com ([209.85.221.41])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xZ8DX-000000001b6-3MPF for openvpn-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 14:55:29 +0000
Received: by mail-wr1-f41.google.com with SMTP id
 ffacd0b85a97d-4ac08f4a0b2so10231123f8f.3
 for <openvpn-devel@lists.sourceforge.net>;
 Thu, 03 Dec 2026 06:55:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796309721; x=1796914521; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=hyhW1p/yPCpVR6WoE2LGmusHiHXE5rmpkvmQkAePzGc=;
 b=Fk4gkHW0u0AA9v3zfBvs6TvR6jiwNnqjlVRaEfqx20Z1TIRbLJZvUcEDcKGgRUq3rG
 NO7S2pZ6CK9BLUP1fXOxQjls4iRTUYOQXywex1DFzHfGiUe7AanWMjXInRUcH1fZgRHy
 u70z/TQLatjBR5Uiimbar7M0JZ9RU52tm9w8ZiH3fUFEESdfbRpb6yXd+u5RkSZN9SCp
 tLabaxt0clo91kyP218+7yTB+M4RaSqFbPU2sERBb9GYGiIQ3HZykDYdF4U/dahNEToX
 yHaoaE4q5at5Xs5O50Xa7Wyejw74O/cu5eRr502xJlncxBoOn4pm/l5onlyZM2d0JuqM
 O4pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796309721; x=1796914521;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=hyhW1p/yPCpVR6WoE2LGmusHiHXE5rmpkvmQkAePzGc=;
 b=RBIn3jKx0L/CFO4Z5merhT6Zs+w5AXDxi/FloeZHxcxlTspb06++3UqKErLq4pdTBr
 +5MFimsazJf0Sj3wPnnnbxOQa0AhM/1n1yUq8ImmR5uN5WdSp29RlwMnnmq8WLc2PFD2
 pSdQltdtmsze/p0Ye3mKhjN8PtngiAJ1cOgpWxuqp/1VPw+in5AB/Nf7f5W8B3go55NW
 1Pgdu7691kpn0YY3WjD3HrzZv5EAzfoHtg8x0NEU0CkXIf1/9vLHfwtG4ne+D2orh+lJ
 /DynqFv7AWFgqQPpOT6004fJIT8zCUl11B1tErBvFEUogSHzsrgAOxtBmE3nVrfUxbcK
 kEWQ==
X-Gm-Message-State: APuU4Z+hKSlaO+Em/x7dJTDCHXnfZPC1M7w22WSns+F2FESSa4Qhfqi5
 GP71PSpEhQR9OwS/fTsBKQ4xB45QKDw2kakb137qfdiWqnwJy6GftfGeVJN7RlCbgAJkpMbrm4R
 nrWamwO2YTXxFyYmvV8xHYZYNd7QYulPR7NR0Tbq3oR/d6icYSnaeS4+BMrQssD5kT5FNZP7bt9
 i+zIkFGQ==
X-Gm-Gg: AZFdTZc8gUBkkWxCz+AYEbU8DN/stgqE43ABq4aUMlIZLYx3j3SquCFZ6gzas/A2DcE
 6SuA4lBLKHqYlQr1O6Kt+hznhPpZuZisHPfwUVniyXImIsU0LNHfVMmjg7/0QRdsX1SU/GN4dDq
 3teQnqlOa4YwRdwbND+CGIol2cR9nvmsOrjo5YoqbvfSHbn/4AnpwhnNE51FXxpJf0HKNIGw0qn
 XqclySYWzEpDhhqcbA4UXf6UfW7aCEdQxpZRgyu68HxGVaQw2lKYxnN586K/S8wwfwPxQcpb4ZC
 /P4WoudoTKqx850aDB53CMKgGzKZFfSLfOpAWZ9O0rQj/GgWpJiEncQqfcXIw2OsbA9Dyopurm5
 AmiXCuVbvZdjsWw/SQ0t2C7YV2/JXu7Y7j2TVak8mlra+icb2/N6ItXtH+97HYa4GT0I3B3StqM
 ifSdygNvBqSDG+tSXCZKn1/IvbJnyK76iI29Eth/GVJbZNXbtF4NpRfIT8C9t8VeI5q/VW8ZEvt
 Rn7o0bNwa+CqTE1jBLzlvK+xPuzfOKejfhthTcX8sZA175wmEm7SAZ4M7wPyDVUafWLMK+Sj0/1
 9rbrobBdr+XhOQtPkkGIIYBHZLLmFjYFSe3BlcgDUHuunlmUIjrcRiEXvWUJtF9OkJmUPPQo5BS
 nNQViOYZ+cBraEouO/lFLwHKfcWxjAhrYerGfL0F0uc9YVFzyj727aMqgtgJC8BXUAM2xxI42/C
 B0MMMegQBwSs5IVg==
X-Received: by 2002:a05:6000:4b1c:b0:48e:5550:c64c with SMTP id
 ffacd0b85a97d-4abb0c5d67bmr87320659f8f.14.1796309721011; 
 Thu, 03 Dec 2026 06:55:21 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6a67f204sm106304734f8f.21.2026.12.03.06.55.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 06:55:20 -0800 (PST)
X-Google-Original-From: "Frank Lichtenheld (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Thu, 3 Dec 2026 14:55:20 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: Ic4a2611bcd77f2c00fe9176ea034996cd35f7988
X-Gerrit-Change-Number: 2406
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2406?usp=email>
X-Gerrit-Commit: 3a26f80d7ae9d21a81cf0e734b0f1faa419ebdf4
References: <gerrit.1796309718000.Ic4a2611bcd77f2c00fe9176ea034996cd35f7988@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MzA5NzE4MDAwLkljNGEyNjExYmNkNzdmMmMwMGZlOTE3NmVhMDM0OTk2Y2QzNWY3OTg4QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <d99df81eba91b303b95d5b14e95de30f0da63c59-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xZ8DX-000000001b6-3MPF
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
Content-Type: multipart/mixed; boundary="===============7709631875011581496=="
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7709631875011581496==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="flf15wDZwXU="; charset=UTF-8

--flf15wDZwXU=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2406?usp=3Demail

to review the following change=2E
=


Change subject: openssl_compat: Add X509_get0_serialNumber for OpenSSL 1=
=2E0=2E2
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

open=
ssl_compat: Add X509_get0_serialNumber for OpenSSL 1=2E0=2E2

Usage introdu=
ced in commit
a384115456c190ec7c7ec5cdfae1624d6d196f31
("Reject certificate=
s with too large serial numbers")=2E

Change-Id: Ic4a2611bcd77f2c00fe9176ea=
034996cd35f7988
Signed-off-by: Frank Lichtenheld <frank@lichtenheld=2Ecom>
=
---
M src/openvpn/openssl_compat=2Eh
1 file changed, 12 insertions(+), 0 de=
letions(-)



  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/ch=
anges/06/2406/1

diff --git a/src/openvpn/openssl_compat=2Eh b/src/openvpn/=
openssl_compat=2Eh
index 03ece13=2E=2E8f2e7a8 100644
--- a/src/openvpn/open=
ssl_compat=2Eh
+++ b/src/openvpn/openssl_compat=2Eh
@@ -208,6 +208,18 @@
 }=

 
 /**
+ * Get the serial number from a X509 certificate
+ *
+ * @param x =
                 X509 certificate
+ * @return                   The certifi=
cate serial number
+ */
+static inline const ASN1_INTEGER*
+X509_get0_seria=
lNumber(const X509 *x)
+{
+    return (const ASN1_INTEGER*)X509_get_serialN=
umber((X509*)x);
+}
+
+/**
  * Fetch the X509 object stack from the X509 st=
ore
  *
  * @param store              X509 object store

-- 
To view, visit=
 https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2406?usp=3Demail
To unsubscribe=
, or for help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/se=
ttings?usp=3Demail

Gerrit-MessageType: newchange
Gerrit-Project: openvpn
G=
errit-Branch: release/2=2E6
Gerrit-Change-Id: Ic4a2611bcd77f2c00fe9176ea034=
996cd35f7988
Gerrit-Change-Number: 2406
Gerrit-PatchSet: 1
Gerrit-Owner: Fr=
ank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: Arne Schwabe <ar=
ne-openvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Es=
ourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eor=
g>

--flf15wDZwXU=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Frank Lichtenheld would like =
Arne Schwabe to <strong>review</strong> this change=2E
</p><p><a href=3D"ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2406?usp=3Demail">View Change</a><=
/p><pre class=3D"blocks" style=3D"font-family: monospace,monospace; white-s=
pace: pre-wrap;">openssl_compat: Add X509_get0_serialNumber for OpenSSL 1=
=2E0=2E2<br><br>Usage introduced in commit<br>a384115456c190ec7c7ec5cdfae16=
24d6d196f31<br>(&quot;Reject certificates with too large serial numbers&quo=
t;)=2E<br><br>Change-Id: Ic4a2611bcd77f2c00fe9176ea034996cd35f7988<br>Signe=
d-off-by: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt;<br>---<br>M src=
/openvpn/openssl_compat=2Eh<br>1 file changed, 12 insertions(+), 0 deletion=
s(-)<br><br></pre><pre class=3D"blocks" style=3D"font-family: monospace,mon=
ospace; white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418=
/openvpn refs/changes/06/2406/1</pre><pre style=3D"font-family: monospace,m=
onospace; white-space: pre-wrap;"><span>diff --git a/src/openvpn/openssl_co=
mpat=2Eh b/src/openvpn/openssl_compat=2Eh</span><br><span>index 03ece13=2E=
=2E8f2e7a8 100644</span><br><span>--- a/src/openvpn/openssl_compat=2Eh</spa=
n><br><span>+++ b/src/openvpn/openssl_compat=2Eh</span><br><span>@@ -208,6 =
+208,18 @@</span><br><span> }</span><br><span> </span><br><span> /**</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+ * Get the serial number f=
rom a X509 certificate</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+ *</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * @param x   =
               X509 certificate</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+ * @return                   The certificate serial number</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+ */</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+static inline const ASN1_INTEGER*</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+X509_get0_serialNumber(con=
st X509 *x)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    return (const ASN1_INT=
EGER*)X509_get_serialNumber((X509*)x);</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/**</span><br><spa=
n>  * Fetch the X509 object stack from the X509 store</span><br><span>  *</=
span><br><span>  * @param store              X509 object store</span><br></=
pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+=
/2406?usp=3Demail">change 2406</a>=2E To unsubscribe, or for help writing m=
ail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=
=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg=
/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=
=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2406?usp=3Demail"/><meta itemprop=3D"name" content=3D"Vi=
ew Change"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: =
newchange </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div=
>
<div style=3D"display:none"> Gerrit-Branch: release/2=2E6 </div>
<div sty=
le=3D"display:none"> Gerrit-Change-Id: Ic4a2611bcd77f2c00fe9176ea034996cd35=
f7988 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2406 </div>=

<div style=3D"display:none"> Gerrit-PatchSet: 1 </div>
<div style=3D"displ=
ay:none"> Gerrit-Owner: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; <=
/div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-o=
penvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: ope=
nvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div styl=
e=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=
=2Eorg&gt; </div>

</body></html>
--flf15wDZwXU=--


--===============7709631875011581496==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============7709631875011581496==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============7709631875011581496==--

