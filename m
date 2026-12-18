Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA269606A32E
	for <openvpn-devel@archiver.kernel.org>; Fri, 18 Dec 2026 09:10:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=NhRLZ03K;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=heG303VJ;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Ftshqqvq;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=NY+GXrVj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+GP7MatGLJ6FxgsJzRAuFyEIPD2Hsy15AdJSw+NMwrE=; b=NhRLZ03Ks9UioAnL8lKQMxxAe0
	KiCFMmwOeBM6jO/nW4iTyEZuOw5LYY1WkbWZJ+iscJRyIPdHmvifZ3Tnc3gTixSjv+uFwXPzYlDc1
	ODzoKDuYL7OoSFjBOdKCQRc4vCGEPwzS3tHSZ6UzbRADrMrPtT+76p1Anx+yrpmNjsxY=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xeTzA-0000000059B-2A4Z;
	Fri, 18 Dec 2026 09:10:44 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xeTz3-0000000058J-0MKg
 for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 09:10:37 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=NkcZXsqUrK8Gb/roXwxTFWzmIxJ12hMTIeEnFkp//Og=; b=heG303VJtWLqqWdao9DWYpKtpD
 JmHiCApo/Lhs5JU8DYggik8dPu4kKRRNSkn7/J0nm5UbVrXnfH1z8QOmxQsHQqZ62JCond8cGyzCN
 6RGbCa0gJtSf8t1YaUOmxrcbG83lVnw1JaiAFQHAZuGjWYkzYwKAa9hhDFrGvYZ71/Zs=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=NkcZXsqUrK8Gb/roXwxTFWzmIxJ12hMTIeEnFkp//Og=; b=FtshqqvqwknG8svpcTG7oeQGnm
 DXC7Kp9++tIyR+JoKBqyXAqgTHYUp/MlCs/KsutoDDSQylRnxwjR4+rixpkYEp03SlRp8IObCf8fv
 +bUD82HeWCCYNKvfLCZ3Opzh9YX+ymt9Jp37f8yqfShPlfXReZ6+aUnAkg+DsI/RNkYE=;
Received: from mail-wr1-f41.google.com ([209.85.221.41])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xeTz0-000000007fn-01Cg for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 09:10:35 +0000
Received: by mail-wr1-f41.google.com with SMTP id
 ffacd0b85a97d-4c4b8e58c9aso1165703f8f.0
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 18 Dec 2026 01:10:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797585027; x=1798189827; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=NkcZXsqUrK8Gb/roXwxTFWzmIxJ12hMTIeEnFkp//Og=;
 b=NY+GXrVjW27njB9gxlsKZUSjmLiofJh7dp+vSqBI1KLIVX0zQqFs3PvcH2OpUau7Uy
 gx53sbsnG4Xv1MzoZwBc6LVuEVXCEbrNWQjRKt5S57DS4DO+cAqkbKRMm/GKQNXcJNJd
 I7b+uGE9myR+IgXr8GVooa2d8kFvcz8gM+t71YarmUMxYq8b0KNbXxVREUyMCwnTseMb
 GhqeukOuIRrc75G/7HoS811OGLXB8V3SqNJdEH0O5Ef+NKMnSvY3jQCWTQWrVhgDRj5O
 XSZ1dKYc61DPnUcfCaSOmzsjF1V1yKn+YGwWJdeTK5/mIMQUMYwzTD/Z1jO5Rk+T9wvx
 Rw9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797585027; x=1798189827;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=NkcZXsqUrK8Gb/roXwxTFWzmIxJ12hMTIeEnFkp//Og=;
 b=qofMECulHF7srvQpzb111pTsmqF/Cr+mefwr9W+sBkKKBCND5rBY7aLV28mEpYSUnZ
 DuUh7UnCXE3PESEaKpY8pkmlAvAyE4v4FC931ZwD0Z/9uLPGpiiU3HK48TI82phUGTq2
 JVrT8GzT1qbU8x+gx6cD43AnG6IFCCcpC/pQcVUOOrrJrp5CBSGGjg0T5m9jYEDCF2ov
 16qbhH8bRy0x8XPPuA+FBBpSWtK8BqEDa+JWyQ9Q+/RkMG4qy/ifHObsQpjtuHpHGp83
 s+Zyavyj/d+8d/V3xiffuHnWbAcRzuxalMxNUuq/F9fIsyJKP5GhZrFmbOy9xT9fr2gj
 OCfg==
X-Forwarded-Encrypted: i=1;
 AL+hErHMRLuubl6taVpZFBQvEVNy6rG/S6mFf7jZFgi7ggHNFVWkCQ/JR3o7tffzx2CDdwrgQMRcn6o+JUPyWaGL@lists.sourceforge.net
X-Gm-Message-State: AB4q+uFCekv2QnEimSm6yf4IbNjVYyXqaPeDV63zZ5I8N3S3WzlEMNVX
 7fUWBXZIk5Dz07PhsKvo7ATl9dbvQdB9QLxbfwVDIZNJ0ypN+5Wecz636DhPGxMJVOzhAbb3BAH
 eXszlEaAV9DCKfsax7qyH0w1kkJo5LFwRXhaeG/O/55N5AnVttrgaAffV/wXzb7JFidvzUYmLt4
 oI3Y8nlA==
X-Gm-Gg: AZFdTZddRyb78Vgd2OLFS+N/WXdHrP4OzlH3RkJwrHbWwXa2JYn4gwPxy7weuKkAtQT
 X1xL/t+VmXy5AECUxB/L+j77FDtw+/GkaejidhfcjeGqrOrJuLsePh8/UemyV4mIaHOktzuTNnr
 VkqRHN1ZPZuplewvHAEuOk7dmsbxdCs0LJmFLQdpLe6m7+/uxG9QsmKki1klb+9jKUZnQfBsPiH
 zeTZVu9gOH0/Dcwz1/pxNdDQgEKH8KxzG7QclzwsFU3ObKE2PTykb1s9UiyddrexsShVoLuQqAQ
 7K5zR4oOBmIjtIjw1NJhbUSUdgUJNj+Y90W/AHj2c/qC3ZUg4mcAufT0hEtQkcxgAuL2GaDoFqg
 8vrtZD68pBuZV4AZrXpkylLg3nLOihP1/C1tem2Ll1Jpd0VL09iToN+3ostvEaiOs+VDZvr4EIt
 jFlwz4sst+1gfY4Tkf5fm1kCPVp1yZ1RuqJiQ4QR2Z8wQ3OGTLGEX1Ny/l7mBcld/j1gZ0hPh87
 xuS84tAX66nK0Jsuc0OqMBQIkod7a+mOMArVqtS4wXXMXSI2b5LrZtZ8Vxv1Wiy1WtBEE5gr8Fq
 auM88jwgdzXV2JdR8t+E6XDO5fVT0WtHLO8O82DsvfdFXsxROkraUwTXTAlDx4SymL79SFcJceO
 guXwSUAAGcMsiWbvMC54DlE1vVo50rzmDjCwVWKRd2LX363jstqfV/0E595GiCCk2Vhwr9Eqy8K
 ed36s5JlZsT3z2sYXdtvP9TkVp/jQ9clDet7dEGw==
X-Received: by 2002:a05:6000:4552:b0:4eb:34b:8db9 with SMTP id
 ffacd0b85a97d-4ec1c92beb3mr5530181f8f.13.1797585027189; 
 Fri, 18 Dec 2026 01:10:27 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eb6d1e21fbsm14079755f8f.47.2026.12.18.01.10.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 01:10:26 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 18 Dec 2026 09:10:25 +0000
To: Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: merged
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: Iacc6096b5765ecbbd2216f4639ad636b9923198d
X-Gerrit-Change-Number: 2444
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2444?usp=email>
X-Gerrit-Commit: 3234cf6fdae0eae55b35cd300ff692f16266fb9c
In-Reply-To: <gerrit.1797454241000.Iacc6096b5765ecbbd2216f4639ad636b9923198d@gerrit.openvpn.net>
References: <gerrit.1797454241000.Iacc6096b5765ecbbd2216f4639ad636b9923198d@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3NDU0MjQxMDAwLklhY2M2MDk2YjU3NjVlY2JiZDIyMTZmNDYzOWFkNjM2Yjk5MjMxOThkQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <9ae0e752e89ce3faf949885e241f1211d491bcb0-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xeTz0-000000007fn-01Cg
Subject: [Openvpn-devel] [S] Change in openvpn[master]: dns: Avoid sign
 conversion warning in dns_server_addr_parse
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
Content-Type: multipart/mixed; boundary="===============1840429828671600932=="
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1840429828671600932==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="4dgJp5afgbw="; charset=UTF-8

--4dgJp5afgbw=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has submitted this change=2E ( https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2444?usp=3Demail )

Change subject: dns: Avoid sign conversion =
warning in dns_server_addr_parse
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E

dns: Avoid sign conversion warning in dns_server_addr_p=
arse

We need to cast this at some point before memcpy=2E

Use last_colon i=
nstead of first_colon since the rest
of the code above it does=2E We can on=
ly reach this code
if they are identical so it doesn't change the behavior=
=2E

Change-Id: Iacc6096b5765ecbbd2216f4639ad636b9923198d
Signed-off-by: Fr=
ank Lichtenheld <frank@lichtenheld=2Ecom>
Acked-by: Razvan Cojocaru <razvan=
c@mailbox=2Eorg>
Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/244=
4
Message-Id: <20261216211107=2E610-1-gert@greenie=2Emuc=2Ede>
URL: https:/=
/www=2Email-archive=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/msg42749=
=2Ehtml
Signed-off-by: Gert Doering <gert@greenie=2Emuc=2Ede>
---
M src/ope=
nvpn/dns=2Ec
1 file changed, 2 insertions(+), 11 deletions(-)




diff --gi=
t a/src/openvpn/dns=2Ec b/src/openvpn/dns=2Ec
index 8c6fd97=2E=2E1467aae 10=
0644
--- a/src/openvpn/dns=2Ec
+++ b/src/openvpn/dns=2Ec
@@ -58,11 +58,6 @@=

     return true;
 }
 
-#if defined(__GNUC__) || defined(__clang__)
-#prag=
ma GCC diagnostic push
-#pragma GCC diagnostic ignored "-Wsign-conversion"
=
-#endif
-
 bool
 dns_server_addr_parse(struct dns_server *server, const cha=
r *addr)
 {
@@ -88,7 +83,7 @@
             {
                 return false;=

             }
-            copylen =3D first_colon - addr;
+            c=
opylen =3D (size_t)(last_colon - addr);
         }
         af =3D AF_INET;=

     }
@@ -103,7 +98,7 @@
             {
                 return false;
  =
           }
-            copylen =3D bracket - addr;
+            copylen =
=3D (size_t)(bracket - addr);
         }
         af =3D AF_INET6;
     }
@=
@ -149,10 +144,6 @@
     return true;
 }
 
-#if defined(__GNUC__) || define=
d(__clang__)
-#pragma GCC diagnostic pop
-#endif
-
 bool
 dns_domain_list_a=
ppend(struct dns_domain **entry, char **domains, struct gc_arena *gc)
 {

-=
- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2444?usp=3Dema=
il
To unsubscribe, or for help writing mail filters, visit https://gerrit=
=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: merged
Gerrit-Pr=
oject: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Iacc6096b5765ecbbd22=
16f4639ad636b9923198d
Gerrit-Change-Number: 2444
Gerrit-PatchSet: 2
Gerrit-=
Owner: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: Arne Sc=
hwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <r=
azvanc@mailbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourc=
eforge=2Enet>

--4dgJp5afgbw=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>submitted</strong> this change=2E</p><p><a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2444?usp=3Demail">View Change</a></p><div style=3D"w=
hite-space:pre-wrap"></div><pre class=3D"blocks" style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;">dns: Avoid sign conversion warning=
 in dns_server_addr_parse<br><br>We need to cast this at some point before =
memcpy=2E<br><br>Use last_colon instead of first_colon since the rest<br>of=
 the code above it does=2E We can only reach this code<br>if they are ident=
ical so it doesn&#39;t change the behavior=2E<br><br>Change-Id: Iacc6096b57=
65ecbbd2216f4639ad636b9923198d<br>Signed-off-by: Frank Lichtenheld &lt;fran=
k@lichtenheld=2Ecom&gt;<br>Acked-by: Razvan Cojocaru &lt;razvanc@mailbox=2E=
org&gt;<br>Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2444<br>M=
essage-Id: &lt;20261216211107=2E610-1-gert@greenie=2Emuc=2Ede&gt;<br>URL: h=
ttps://www=2Email-archive=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/msg=
42749=2Ehtml<br>Signed-off-by: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;=
<br>---<br>M src/openvpn/dns=2Ec<br>1 file changed, 2 insertions(+), 11 del=
etions(-)<br><br></pre>
<pre style=3D"font-family: monospace,monospace; whi=
te-space: pre-wrap;"><span>diff --git a/src/openvpn/dns=2Ec b/src/openvpn/d=
ns=2Ec</span><br><span>index 8c6fd97=2E=2E1467aae 100644</span><br><span>--=
- a/src/openvpn/dns=2Ec</span><br><span>+++ b/src/openvpn/dns=2Ec</span><br=
><span>@@ -58,11 +58,6 @@</span><br><span>     return true;</span><br><span=
> }</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
#if defined(__GNUC__) || defined(__clang__)</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-#pragma GCC diagnostic push</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-#pragma GCC diagnostic ignored &quot;-Wsign-con=
version&quot;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#endif</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span> bool<=
/span><br><span> dns_server_addr_parse(struct dns_server *server, const cha=
r *addr)</span><br><span> {</span><br><span>@@ -88,7 +83,7 @@</span><br><sp=
an>             {</span><br><span>                 return false;</span><br>=
<span>             }</span><br><span style=3D"color: hsl(0, 100%, 40%);">- =
           copylen =3D first_colon - addr;</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+            copylen =3D (size_t)(last_colon - addr);=
</span><br><span>         }</span><br><span>         af =3D AF_INET;</span>=
<br><span>     }</span><br><span>@@ -103,7 +98,7 @@</span><br><span>       =
      {</span><br><span>                 return false;</span><br><span>    =
         }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-           =
 copylen =3D bracket - addr;</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+            copylen =3D (size_t)(bracket - addr);</span><br><span>=
         }</span><br><span>         af =3D AF_INET6;</span><br><span>     }=
</span><br><span>@@ -149,10 +144,6 @@</span><br><span>     return true;</sp=
an><br><span> }</span><br><span> </span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-#if defined(__GNUC__) || defined(__clang__)</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-#pragma GCC diagnostic pop</span><br><spa=
n style=3D"color: hsl(0, 100%, 40%);">-#endif</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-</span><br><span> bool</span><br><span> dns_domain_=
list_append(struct dns_domain **entry, char **domains, struct gc_arena *gc)=
</span><br><span> {</span><br></pre><p>To view, visit <a href=3D"https://ge=
rrit=2Eopenvpn=2Enet/c/openvpn/+/2444?usp=3Demail">change 2444</a>=2E To un=
subscribe, or for help writing mail filters, visit <a href=3D"https://gerri=
t=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope i=
temtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"act=
ion" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" hre=
f=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2444?usp=3Demail"/><meta it=
emprop=3D"name" content=3D"View Change"/></div></div>

<div style=3D"displa=
y:none"> Gerrit-MessageType: merged </div>
<div style=3D"display:none"> Ger=
rit-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: mas=
ter </div>
<div style=3D"display:none"> Gerrit-Change-Id: Iacc6096b5765ecbb=
d2216f4639ad636b9923198d </div>
<div style=3D"display:none"> Gerrit-Change-=
Number: 2444 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 2 </div>
=
<div style=3D"display:none"> Gerrit-Owner: Frank Lichtenheld &lt;frank@lich=
tenheld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne=
 Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:no=
ne"> Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </=
div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-deve=
l@lists=2Esourceforge=2Enet&gt; </div>

</body></html>
--4dgJp5afgbw=--


--===============1840429828671600932==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============1840429828671600932==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============1840429828671600932==--

