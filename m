Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6DED606A331
	for <openvpn-devel@archiver.kernel.org>; Sun, 29 Nov 2026 17:11:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=fHRr0XCC;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=ljZJH/ZQ;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=iBqRpbQ7;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=Z9x4bngx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=n1aX89NOojuy3ksJoi6+CcFy7MRCk0EucvGqFi9Y+Eg=; b=fHRr0XCC/2rZdoDWoXIQ2fj0Rg
	mQeqoTJ4Xvr10RtBa2ujRxnwbz5SPTC9onXezezoG+jmFLRs2csqsKgxBLiw/+Pjh/S26DNdIAaTq
	aUBylDW68+DhNoaaqzh+Kp4G/FET2jb+67jpp1a3nSkOtArP1tHefFoX1xq1yDnc44Sk=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xXiR7-0000000064E-1zL7;
	Sun, 29 Nov 2026 17:11:37 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xXiR5-00000000646-1G93
 for openvpn-devel@lists.sourceforge.net;
 Sun, 29 Nov 2026 17:11:35 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=YbuIIqrkVKKNilepw6++oOf+KeucjuwTYW66k/ThVmk=; b=ljZJH/ZQbzNWZPH7LxjWaQutNv
 IjiqLcr9ZUWTzi2NPmgrPfmOskB2EbL7dxeZpsDCiHGQQQG17ZRoWUssBtnHaxA9KJSV3uHvfv390
 EuLb8oRzVo+QNL13ZXV43znJE7P+qXnmMiZDuqmC6jVZ4wFJ6Tq3+/y/JaNxMmDx+ggY=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=YbuIIqrkVKKNilepw6++oOf+KeucjuwTYW66k/ThVmk=; b=iBqRpbQ7aDIAoeCB/7KZdh6Mvq
 +JbMPSinUsNRA5/0H/NI/lIY0ZzzlDemD5ZBkp8xTP5AswuHT8T+qIVZakrD13rCKKsvu29Ug0Myx
 IlIFDMvxCnRt+nJYh7IYAs2YdItvuWY/swtWg8ArtFr//zbTZnVniYKqT/PKAxscBVHI=;
Received: from mail-wm1-f48.google.com ([209.85.128.48])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xXiR4-000000004XU-1z6y for openvpn-devel@lists.sourceforge.net;
 Sun, 29 Nov 2026 17:11:35 +0000
Received: by mail-wm1-f48.google.com with SMTP id
 5b1f17b1804b1-4a3517554f7so87135915e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Sun, 29 Nov 2026 09:11:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1795972288; x=1796577088; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=YbuIIqrkVKKNilepw6++oOf+KeucjuwTYW66k/ThVmk=;
 b=Z9x4bngxqrmUaBJbBbAtSwlDFVPjN/4x8rrcct1rAAqk25/ZCFWMLjvCuV9/JAMaEW
 sYTY2FfkJe9VmHUWq3nRWqtrY8jq0PQkW6Mf4qeoXag7p3Hh8XdQ/tkM1HLy6PO2COsm
 IADfB6tOYDgkl4le7KIhE2KId4CbMoK0pZvKnqZGGiz4YDbePdewBIrkeD+c9oUvG9FX
 Hf2OMGu17KW2FZHvezMxT6S8zXcPRgS76mUiZ0VYksBUUEGMF2lAym5P6aUzNeYAOoe3
 Uf9ulTVGhIuJGy3j5JfGQPSLvF2wWmYjYhP7U9AQzCOtvc83ioq31cnGCTHYcrRtkE+e
 EuRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795972288; x=1796577088;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=YbuIIqrkVKKNilepw6++oOf+KeucjuwTYW66k/ThVmk=;
 b=C1R0xPQd/hBk9NrOe8UhCwd14tCR24neovjVNb7zgRhdinpkQtEcfk2lleeza03nZx
 Bnx70M8pl5jcUqSykNRWuaY9EZje1iYPemtEDr3ZYHSqw3tuUfKEYxXsBGAJ5j70PNdG
 OhLLTcgUy7n/SiXZfOYtg950hzk6+Hg05GHBzANO0HuFfSWwnuRFOsVSB/BTqcBvkOsz
 h1hbZGjvN66JL1WmLTqkG/VM8L//Uwe44a/KguwlmDH3TIlLrWg1+K7QOtkEuelJ7Wl3
 VPF/LmyZYYe0+Dvsoq8qjEVQL+6dANep8yZUmDXhHOUvquHgBO0klE7RAmuwxOXwhf7M
 2T8A==
X-Gm-Message-State: APuU4Z8hw/8bWPU81WpY+cSDwbOz9GRCv10EMUKs0ceN+g+eJD6xS957
 04sQaMdFVfKjYKSSDuNm11/IK/H764s6lpJ4Ea0/RIju/1jUztKfqh+iPm5/LhcFUiNN45yxGkO
 yEaeuwmJMIp/DZs1DNfCNJDdbdzgfYoeH0AMpI6yuALMUq51badcNV29RNPHTa9weNYUU
X-Gm-Gg: AZFdTZeAK87At2h5dKCRPQmq5X3XupDFt/FZFOwJL/+Vh8hqam60KROYK9bwZlYEVGv
 8CDob2SBDA3vG/t6u0e3oP6Xj9PtIPyfBlAQIjgT//cTAO2qe8HKLd/9pXHrcKuXceqVzkEB2rT
 WRszapnvcSBrI+zmFbtPpWiPem+/9MQorTV5XOUbKJlGjNOckS2OqRlB83r2wBJTK0YWWxOA2Zu
 4Pm+Aq1Kmo2QiwrwwUHYiE58cex9cVV1iv+73MfaJNmshoqrRU4p+QJB9WYRV9RnFUQMM6AH9Lf
 YMF6oeSuJRvNoPb7mvCNXvx4yzFV6s8vJ4Lge2I8TrjLzrHcn+k3kMcQY8vjeBeQIHg/aKMx1Xg
 HpyAAqckkAHLTfdXCrhYBdEgWw21VSCZRThuTrrJFDXLHXY9ovJ+zC9EQRvg/NDZxmqXxfRY+5a
 S6bIUVdM7bAnP606YjzMCCQ0cb4wcuM6lVl6d6n9mjgQXWeiBDtCKhd0cRufCe9isIbN0HcaY0/
 VbetdArEyuV0v9+TceSADYtKbWIGXW1W++cJ4Tinsa1vXR3WpImnUAo7QgIfRvvzR+o617YY9y6
 FFY9E04i/ZvAwM8dasPz3hIS1KvcuFIJfMQ1PswTbVLWqgmRjtAM+6ZxAfjmzZ5MzY2gZ4gXUbU
 /5gEU0AiWMzMImoXYV3xbr4rkGk5XWr6ZMcikJVzbQwkMvP7G+NvW6YAbtOjEEYWKn1GNJ0oPAq
 5KBHbpQBlVbp/A0Uc=
X-Received: by 2002:a05:600c:4584:b0:4b8:4af2:88b3 with SMTP id
 5b1f17b1804b1-4bb88817aa2mr638214005e9.22.1795972287502; 
 Sun, 29 Nov 2026 09:11:27 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb884b39b6sm800836665e9.12.2026.11.29.09.11.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 09:11:27 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sun, 29 Nov 2026 17:11:26 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>,
 Arne Schwabe <arne-openvpn@rfc2549.org>,
 Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I7aa7e2f15d63e8e5dc2449c46db075e179627ced
X-Gerrit-Change-Number: 2364
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2364?usp=email>
X-Gerrit-Commit: 3d29d28b0578daad8f2adf5dfb5d8d138e31bc3a
In-Reply-To: <gerrit.1795791606000.I7aa7e2f15d63e8e5dc2449c46db075e179627ced@gerrit.openvpn.net>
References: <gerrit.1795791606000.I7aa7e2f15d63e8e5dc2449c46db075e179627ced@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk1NzkxNjA2MDAwLkk3YWE3ZTJmMTVkNjNlOGU1ZGMyNDQ5YzQ2ZGIwNzVlMTc5NjI3Y2VkQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <bd4ea0dcce90ad5fdc82c8d73b2d42db9f2fd1e1-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xXiR4-000000004XU-1z6y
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
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============3528691859731314627=="
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3528691859731314627==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="0R/1EkGM3NI="; charset=UTF-8

--0R/1EkGM3NI=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has uploaded a new patch set (#2) to the change originally cre=
ated by R=C4=83zvan Cojocaru=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/=
+/2364?usp=3Demail )

The following approvals got outdated and were removed=
:
Code-Review+2 by Frank Lichtenheld


Change subject: pkcs11_openssl: free=
 the BIO in pkcs11_certificate_serial()
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E

pkcs11_openssl: free the BIO in pkcs11_certifi=
cate_serial()

The memory BIO holding the serial number was never freed, le=
aking it
for every certificate listed by --show-pkcs11-ids=2E

Change-Id: I=
7aa7e2f15d63e8e5dc2449c46db075e179627ced
Signed-off-by: Razvan Cojocaru <ra=
zvanc@mailbox=2Eorg>
Acked-by: Frank Lichtenheld <frank@lichtenheld=2Ecom>
=
Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2364
Message-Id: <20=
261127181217=2E25083-1-gert@greenie=2Emuc=2Ede>
URL: https://www=2Email-arc=
hive=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/msg42094=2Ehtml
Signed-o=
ff-by: Gert Doering <gert@greenie=2Emuc=2Ede>
---
M src/openvpn/pkcs11_open=
ssl=2Ec
1 file changed, 1 insertion(+), 0 deletions(-)


  git pull ssh://g=
errit=2Eopenvpn=2Enet:29418/openvpn refs/changes/64/2364/2

diff --git a/sr=
c/openvpn/pkcs11_openssl=2Ec b/src/openvpn/pkcs11_openssl=2Ec
index c5974fc=
e=2E=2Eebf13f5 100644
--- a/src/openvpn/pkcs11_openssl=2Ec
+++ b/src/openvp=
n/pkcs11_openssl=2Ec
@@ -442,6 +442,7 @@
     ret =3D 0;
 
 cleanup:
+    B=
IO_free(bio);
     X509_free(x509);
     x509 =3D NULL;
 

-- 
To view, vis=
it https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2364?usp=3Demail
To unsubscri=
be, or for help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/=
settings?usp=3Demail

Gerrit-MessageType: newpatchset
Gerrit-Project: openv=
pn
Gerrit-Branch: master
Gerrit-Change-Id: I7aa7e2f15d63e8e5dc2449c46db075e=
179627ced
Gerrit-Change-Number: 2364
Gerrit-PatchSet: 2
Gerrit-Owner: R=C4=
=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Reviewer: Arne Schwabe <arn=
e-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Frank Lichtenheld <frank@lichtenh=
eld=2Ecom>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Ene=
t>

--0R/1EkGM3NI=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>uploaded patch set #2</strong> to the change originally created by R=C4=
=83zvan Cojocaru=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openv=
pn/+/2364?usp=3Demail">View Change</a></p><p>The following approvals got ou=
tdated and were removed:
Code-Review+2 by Frank Lichtenheld</p><pre class=
=3D"blocks" style=3D"font-family: monospace,monospace; white-space: pre-wra=
p;">pkcs11_openssl: free the BIO in pkcs11_certificate_serial()<br><br>The =
memory BIO holding the serial number was never freed, leaking it<br>for eve=
ry certificate listed by --show-pkcs11-ids=2E<br><br>Change-Id: I7aa7e2f15d=
63e8e5dc2449c46db075e179627ced<br>Signed-off-by: Razvan Cojocaru &lt;razvan=
c@mailbox=2Eorg&gt;<br>Acked-by: Frank Lichtenheld &lt;frank@lichtenheld=2E=
com&gt;<br>Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2364<br>M=
essage-Id: &lt;20261127181217=2E25083-1-gert@greenie=2Emuc=2Ede&gt;<br>URL:=
 https://www=2Email-archive=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/m=
sg42094=2Ehtml<br>Signed-off-by: Gert Doering &lt;gert@greenie=2Emuc=2Ede&g=
t;<br>---<br>M src/openvpn/pkcs11_openssl=2Ec<br>1 file changed, 1 insertio=
n(+), 0 deletions(-)<br><br></pre><pre class=3D"blocks" style=3D"font-famil=
y: monospace,monospace; white-space: pre-wrap;">git pull ssh://gerrit=2Eope=
nvpn=2Enet:29418/openvpn refs/changes/64/2364/2</pre><pre style=3D"font-fam=
ily: monospace,monospace; white-space: pre-wrap;"><span>diff --git a/src/op=
envpn/pkcs11_openssl=2Ec b/src/openvpn/pkcs11_openssl=2Ec</span><br><span>i=
ndex c5974fce=2E=2Eebf13f5 100644</span><br><span>--- a/src/openvpn/pkcs11_=
openssl=2Ec</span><br><span>+++ b/src/openvpn/pkcs11_openssl=2Ec</span><br>=
<span>@@ -442,6 +442,7 @@</span><br><span>     ret =3D 0;</span><br><span> =
</span><br><span> cleanup:</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    BIO_free(bio);</span><br><span>     X509_free(x509);</span><br><=
span>     x509 =3D NULL;</span><br></pre><p>To view, visit <a href=3D"https=
://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2364?usp=3Demail">change 2364</a>=2E =
To unsubscribe, or for help writing mail filters, visit <a href=3D"https://=
gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemsc=
ope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=
=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"u=
rl" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2364?usp=3Demail"/><=
meta itemprop=3D"name" content=3D"View Change"/></div></div>

<div style=3D=
"display:none"> Gerrit-MessageType: newpatchset </div>
<div style=3D"displa=
y:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Gerrit=
-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: I7aa7=
e2f15d63e8e5dc2449c46db075e179627ced </div>
<div style=3D"display:none"> Ge=
rrit-Change-Number: 2364 </div>
<div style=3D"display:none"> Gerrit-PatchSe=
t: 2 </div>
<div style=3D"display:none"> Gerrit-Owner: R=C4=83zvan Cojocaru=
 &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-R=
eviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=
=3D"display:none"> Gerrit-Reviewer: Frank Lichtenheld &lt;frank@lichtenheld=
=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt=
;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>

</body></html>
--0R/1EkGM3NI=--


--===============3528691859731314627==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============3528691859731314627==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============3528691859731314627==--

