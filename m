Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F5F6606A325
	for <openvpn-devel@archiver.kernel.org>; Sun, 29 Nov 2026 17:11:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=aM6lgSkw;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=RMSGdFdL;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=RNgdKkAJ;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=Z9QmSUzC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=14IcuC+QsPjXXv2i1J3ARpL9lwzBaS7cbBYDlE1HOyc=; b=aM6lgSkwLe4EXtCT+O/nLgUjFo
	b43uNCFHhHf3Xddrycqo4TH7NkbsVST+mZ8GmvVdugPxvbGZzSEG78Jhd9kcmOUHWI4Jx4wgfvMRM
	ZQw+bw8LRpGhgbFFUVOIvxkyscf9psfFplB/2E9IL0ILLd0nMjhSw49c+ubDdvKdcg/8=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xXiR8-000000003At-1BQx;
	Sun, 29 Nov 2026 17:11:38 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xXiR6-000000003Al-055T
 for openvpn-devel@lists.sourceforge.net;
 Sun, 29 Nov 2026 17:11:36 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=fJ7ru7PhnZNAidh5crE5gK7JwMZihK+vCE4QewXzYTw=; b=RMSGdFdLknNX5iXuBIq0mDIwJb
 ycpj47stjEnQKkc/0vNN3yqIFEyJbC2/C6tNwPyXMMDWSmNKHdbGiA/z34vJLNfZa3ZPC+UQ1wd18
 Fqp1nR2GghHsufikHeTgce/Qwsw/dIcT5/CStIhN2FbHWM0KrrMfx2pApP2k+H+f3eZ4=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=fJ7ru7PhnZNAidh5crE5gK7JwMZihK+vCE4QewXzYTw=; b=RNgdKkAJCHL5x72Fx26ikM/8yl
 eW3EE4grEHxMkDLc56Qn3qjAcdbX5ocYvr36ZSXB1BYMm5OOW0BNzPzuBv4EUoL+EbxC23mRsWX0W
 FW/PkoQujMssRg7/wFptudnORymVAObt5pKlqJbyLTRoYEtukYjpskS56A2GIH9jETbw=;
Received: from mail-wr1-f41.google.com ([209.85.221.41])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xXiR5-000000003tH-0Tys for openvpn-devel@lists.sourceforge.net;
 Sun, 29 Nov 2026 17:11:35 +0000
Received: by mail-wr1-f41.google.com with SMTP id
 ffacd0b85a97d-4c3f0acc1easo354266f8f.0
 for <openvpn-devel@lists.sourceforge.net>;
 Sun, 29 Nov 2026 09:11:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1795972288; x=1796577088; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=fJ7ru7PhnZNAidh5crE5gK7JwMZihK+vCE4QewXzYTw=;
 b=Z9QmSUzCC8VXWFJWLhvrIqRsPRSubkpSgKdf3ggE9mnce0NgK9PmsHhRyxb9UWI7V7
 3AVSHq8yqS7gIT1DqKBiDvWnWRkvjy4DBzMhb9fFRUnRXddtqWeDajBY7jZWFmZq91Oj
 3k5pP79BnwfMvaV/r2SYZ/6PlZD28kuDzodMgbjn3Lrh12mfdSPUArOBSKravHCitIsg
 +otQ1+I4jCBPdl8zGRBTlia+Y1oYkko0dRNXLLKuUPNP6cpwDORgEn81z9D/01ZU4M21
 gSE/8h5ZrZMwcqHlMLaY+5S357QX4J2cOFnkGd3P0xlw55ey4mfwlYBbqk3cStwz8/Kv
 jKEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795972288; x=1796577088;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=fJ7ru7PhnZNAidh5crE5gK7JwMZihK+vCE4QewXzYTw=;
 b=2jV6GNVrxDhdTd/xhsnw/xte1vPr6C1yUzYI3/92nGHVYgyfVhytPgQUi+Si3r+hb4
 GzXKyxqiOMQIvuegbAhQi4WtFHqtfiJZRim/Yb5/jbSCyTPeeMBN4PN0AlD1qerdSEif
 CpMOeWJNpuLU9FPDIA/16IBJ90vm6ovOPd+prmcuJoibrQAexPG3qANG/5e4hpEUC5Rr
 gaRb+KIJbJakrZ2WBuxzT8w/JjwyEvnIb2clY6h5cPeTCRyPHlQTdDFPMM7PcMjWYpCv
 /mfiTfj/zqVTY1RpK/1uovDrqNJjaLPw/ua/2LUaS5Bcuz+aRqiw9X7Wo9td//Sxg0iu
 tDTg==
X-Forwarded-Encrypted: i=1;
 AL+hErFHzH85Ic4SpUNvbpdgS2Yp7bEW/EKN4IPqWKB+KIJKspVr8BLJKEIiOelZ5XWLHM3xC5sFlBt2VoAGQMcq@lists.sourceforge.net
X-Gm-Message-State: APuU4Z/8KBaaq3+ul1aqFQn9PfTBWuKx2gK1aFuYnE2Zih18O5vBUzl+
 +a5UOV/dCJJYEZNlwVGasWobyx1LgQSNd3YVlX2D62XjbrJHbAoOEbKdXuWz7KypL4FtMoo0ZQ1
 l1TYHxEA2lw1qpnGYG4wuCQ9Vz7p7+AyEwumCvLA/wI0LTIKMhbd3A/BGoZXEFF/G9QZ/K07Q13
 Xl71jCGQ==
X-Gm-Gg: AZFdTZeXTjrvAMAfTmuadtXytx2PhPNKIM21VPmeVLNZucwMebZnXYINgX71wMAkdrm
 4F7Q9YDf19Qy7zTldXbV+OkEaW/itkDtJpBSO8QdZonvLzXHPZ2r5kcjLvdLWwuQ8jb+97n5U7d
 t5TvOJiPoLwgb2W7hVCs0VcK4HqKNmzMqz7IvcbbJhJ2x1Ha4+t6jjqisGOLYVmjTJqN8WY3vD6
 zR06nVpyRW+3d/dpogy3WKY17Q7BQ9LXPnLUPKuO/Xwd4cjIfcwFOM8n117uLfYsH6cprHTciBf
 34DvG5WbrLd1nMXu348vGiJaT8jZoSbiuuwHlI2DeV84TNJedqw4KcRUpTuXu2bn1BdMhf0gM1z
 9ZJt3wDK6uN2WEUrpKgDHPgslptPgv3cPA0R6swKYte8dWANnCQstwMf3iTbIOhnV4K4DNP43DS
 dRtNQMXIpEDfDsIZZCjr71CrubSKMSYf58TxiXZ2cvrE/lfInDaUW1JRrllYx1zXJ6TJaPCGJQe
 sdxUVYBTcpvUuwaBdxH4CThNg7tcqJGd7pXDMH5fCfePhQjvWaLrJ9UBbHw+IVsqX4ibid5eekq
 ZoWzMQtD2W4dKPCeagDoxRUGzYIWsB6QPeqbRI+pcp1gQ126J53NAoRJy894SOBMpnBPFCEquyL
 lKO8bN3jvtjqEGP9McXSQahKnMmVoM2rSITXT0A91eG73ouhA2FDppKVtCu4Xs97p3YVwba/wUq
 bjD0tDFcnxhD2xTLnmDjfOWQPBLfhFd01jxSPT
X-Received: by 2002:a5d:59c3:0:b0:491:632f:2c8f with SMTP id
 ffacd0b85a97d-4aa4e01e2e6mr74675132f8f.2.1795972288338; 
 Sun, 29 Nov 2026 09:11:28 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4b1ed8b6a05sm37036020f8f.43.2026.11.29.09.11.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 09:11:28 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sun, 29 Nov 2026 17:11:27 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: merged
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I7aa7e2f15d63e8e5dc2449c46db075e179627ced
X-Gerrit-Change-Number: 2364
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2364?usp=email>
X-Gerrit-Commit: 3d29d28b0578daad8f2adf5dfb5d8d138e31bc3a
In-Reply-To: <gerrit.1795791606000.I7aa7e2f15d63e8e5dc2449c46db075e179627ced@gerrit.openvpn.net>
References: <gerrit.1795791606000.I7aa7e2f15d63e8e5dc2449c46db075e179627ced@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk1NzkxNjA2MDAwLkk3YWE3ZTJmMTVkNjNlOGU1ZGMyNDQ5YzQ2ZGIwNzVlMTc5NjI3Y2VkQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <bd4ea0dcce90ad5fdc82c8d73b2d42db9f2fd1e1-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xXiR5-000000003tH-0Tys
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: pkcs11_openssl:
 free the BIO in pkcs11_certificate_serial()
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
Reply-To: gert@greenie.muc.de, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net, frank@lichtenheld.com
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============7612543433442474323=="
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7612543433442474323==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="b8Bn0v+bqrA="; charset=UTF-8

--b8Bn0v+bqrA=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has submitted this change=2E ( https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2364?usp=3Demail )

Change subject: pkcs11_openssl: free the BI=
O in pkcs11_certificate_serial()
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E

pkcs11_openssl: free the BIO in pkcs11_certificate_seri=
al()

The memory BIO holding the serial number was never freed, leaking it
=
for every certificate listed by --show-pkcs11-ids=2E

Change-Id: I7aa7e2f15=
d63e8e5dc2449c46db075e179627ced
Signed-off-by: Razvan Cojocaru <razvanc@mai=
lbox=2Eorg>
Acked-by: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit UR=
L: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2364
Message-Id: <20261127181=
217=2E25083-1-gert@greenie=2Emuc=2Ede>
URL: https://www=2Email-archive=2Eco=
m/openvpn-devel@lists=2Esourceforge=2Enet/msg42094=2Ehtml
Signed-off-by: Ge=
rt Doering <gert@greenie=2Emuc=2Ede>
---
M src/openvpn/pkcs11_openssl=2Ec
1=
 file changed, 1 insertion(+), 0 deletions(-)




diff --git a/src/openvpn/=
pkcs11_openssl=2Ec b/src/openvpn/pkcs11_openssl=2Ec
index c5974fce=2E=2Eebf=
13f5 100644
--- a/src/openvpn/pkcs11_openssl=2Ec
+++ b/src/openvpn/pkcs11_o=
penssl=2Ec
@@ -442,6 +442,7 @@
     ret =3D 0;
 
 cleanup:
+    BIO_free(bi=
o);
     X509_free(x509);
     x509 =3D NULL;
 

-- 
To view, visit https:/=
/gerrit=2Eopenvpn=2Enet/c/openvpn/+/2364?usp=3Demail
To unsubscribe, or for=
 help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?u=
sp=3Demail

Gerrit-MessageType: merged
Gerrit-Project: openvpn
Gerrit-Branc=
h: master
Gerrit-Change-Id: I7aa7e2f15d63e8e5dc2449c46db075e179627ced
Gerri=
t-Change-Number: 2364
Gerrit-PatchSet: 2
Gerrit-Owner: R=C4=83zvan Cojocaru=
 <razvanc@mailbox=2Eorg>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc254=
9=2Eorg>
Gerrit-Reviewer: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerri=
t-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>

--b8Bn0v+bqrA=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>submitted</strong> this change=2E</p><p><a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2364?usp=3Demail">View Change</a></p><div style=3D"w=
hite-space:pre-wrap"></div><pre class=3D"blocks" style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;">pkcs11_openssl: free the BIO in pk=
cs11_certificate_serial()<br><br>The memory BIO holding the serial number w=
as never freed, leaking it<br>for every certificate listed by --show-pkcs11=
-ids=2E<br><br>Change-Id: I7aa7e2f15d63e8e5dc2449c46db075e179627ced<br>Sign=
ed-off-by: Razvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt;<br>Acked-by: Frank=
 Lichtenheld &lt;frank@lichtenheld=2Ecom&gt;<br>Gerrit URL: https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2364<br>Message-Id: &lt;20261127181217=2E25083=
-1-gert@greenie=2Emuc=2Ede&gt;<br>URL: https://www=2Email-archive=2Ecom/ope=
nvpn-devel@lists=2Esourceforge=2Enet/msg42094=2Ehtml<br>Signed-off-by: Gert=
 Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>---<br>M src/openvpn/pkcs11_ope=
nssl=2Ec<br>1 file changed, 1 insertion(+), 0 deletions(-)<br><br></pre>
<p=
re style=3D"font-family: monospace,monospace; white-space: pre-wrap;"><span=
>diff --git a/src/openvpn/pkcs11_openssl=2Ec b/src/openvpn/pkcs11_openssl=
=2Ec</span><br><span>index c5974fce=2E=2Eebf13f5 100644</span><br><span>---=
 a/src/openvpn/pkcs11_openssl=2Ec</span><br><span>+++ b/src/openvpn/pkcs11_=
openssl=2Ec</span><br><span>@@ -442,6 +442,7 @@</span><br><span>     ret =
=3D 0;</span><br><span> </span><br><span> cleanup:</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    BIO_free(bio);</span><br><span>     X509=
_free(x509);</span><br><span>     x509 =3D NULL;</span><br></pre><p>To view=
, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2364?usp=3Dem=
ail">change 2364</a>=2E To unsubscribe, or for help writing mail filters, v=
isit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settin=
gs</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><=
div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewActio=
n"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/=
+/2364?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div=
></div>

<div style=3D"display:none"> Gerrit-MessageType: merged </div>
<di=
v style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"disp=
lay:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit=
-Change-Id: I7aa7e2f15d63e8e5dc2449c46db075e179627ced </div>
<div style=3D"=
display:none"> Gerrit-Change-Number: 2364 </div>
<div style=3D"display:none=
"> Gerrit-PatchSet: 2 </div>
<div style=3D"display:none"> Gerrit-Owner: R=
=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"disp=
lay:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt;=
 </div>
<div style=3D"display:none"> Gerrit-Reviewer: Frank Lichtenheld &lt=
;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-CC:=
 openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>

</bo=
dy></html>
--b8Bn0v+bqrA=--


--===============7612543433442474323==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============7612543433442474323==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============7612543433442474323==--

