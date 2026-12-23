Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16CF3606A31A
	for <openvpn-devel@archiver.kernel.org>; Wed, 23 Dec 2026 13:57:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=cORBjvIG;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Kybnjw8x;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=cxqZdtPm;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=bOB24nNe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=bu81PbY4KitjpMuyTUCHIg+oBJ3y6hNBfQBD0iZL4SI=; b=cORBjvIGxoRKsn0px0mez3nz5L
	5kD/Z2V8m7WJIrgy1JWXmZuC6RyWJy3e7FIxY8rRX/Xa/YdqUw7uHFTas5I0n6OawSjB5BZuW+RQD
	Jwpa/XDZzEbDZ6naOr5e/dr3br8Xa/Ty49+QB0w0MvFqOIEfSolWU8ZYqfAA4sZU7grA=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xgMpx-000000001k9-18mF;
	Wed, 23 Dec 2026 13:57:01 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xgMpw-000000001k3-020c
 for openvpn-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 13:57:00 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:Date:From
 :Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=p6Vr9+fG+DkhwF7bnr0t+BRHYOVUjKVLLbHheMvrFo4=; b=Kybnjw8xxFh8wk8EjwGxU5NpvJ
 2Zm2JAOFAHz5lzjeAM4ExOqLzuQoetBdRGH0G0U6tdVfkMz3hraqF7mGcHZeqc/rTSDDaWQVXL6Qk
 /ZzHq20TiQQJ5cvGG+QnAK+Z4VTCbKbUWdoKl6+XT6kyb1b/n6bNi3uU45CIFL4WVvlM=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:Date:From:Sender:To:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=p6Vr9+fG+DkhwF7bnr0t+BRHYOVUjKVLLbHheMvrFo4=; b=cxqZdtPmhxHV6brbaZgyrDNnIx
 Gwe0tFl3kD1LuxuyXgutD+CDECn4cCdx+WMJuWmueo8H+0efN4xDLfEMQoKPlNKWGzgTaIHsco8jz
 vmEr9v72o/LJrfySRSBcjgJMXzDk/VwpldCYq2UK20IdSy/N0L+HsyAsov5Jm03Go75c=;
Received: from mail-wr1-f48.google.com ([209.85.221.48])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xgMpv-000000005hl-0DjN for openvpn-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 13:56:59 +0000
Received: by mail-wr1-f48.google.com with SMTP id
 ffacd0b85a97d-4efcbe2087dso1180035f8f.3
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 23 Dec 2026 05:56:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798034212; x=1798639012; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :date:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=p6Vr9+fG+DkhwF7bnr0t+BRHYOVUjKVLLbHheMvrFo4=;
 b=bOB24nNe8OrP1Wj+Zh8BsqvBxaY8LJPDnTbdTB0CltHs4B92ZnDsKJpMOMnL2IQ+MS
 MFnmxvkN+KNJcDiwqejsz8k6/q0cGCHehQzrgdD8Kqdho7TijfLRaGMpFj2f5JiBj7L7
 LbQtpN5MWxbyl5BCamXXDmEd73nmsOP/vgp5XUohF2XVDwzIbVlLWnHAcFFWePUW/ByF
 OraaseeHsM+/CqfO68QpGEw/YOgLpe0hAXvZ02/8JF12xRTAiHN4mSgY/fOrNarkokD1
 P9XFwluygwJCnd4hycSL8HC5y+PzypiEqdNDls3tpVdEMM4/y21dRxUCsNT5xewuvrF/
 cBDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798034212; x=1798639012;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=p6Vr9+fG+DkhwF7bnr0t+BRHYOVUjKVLLbHheMvrFo4=;
 b=jLRj4gQiKXk4/6jMBSuNDUiuTS5lqZ/CW+0j929ow2FmVHVIEYyffro+UZH6VmdkWP
 /dNChoAc3Cs8OIBmbV5GbNYFlDWaaOLlG1yz8nECKLnpPXQ13Dn2Zr4VsevNHFRkUKWb
 t0/0+tMOhRAEM1ez4ONsFJZWcdcyCwHZEzbjAZj1ChQIZ0LPhyxy+2YoY8kznlhk15Km
 s8BmFTevsp1IcRWAdhCLZs3/+RXEOAxCHJVHRVykOKm3PIzF4I8ekMLZV3A7jIVXEIEI
 d6b+DpixpTa9HdOQi688uclwg4Wsk0ZYau/ftLk+PJcyZ03cV/RkB9y2GTpxGNorxiGg
 ESUQ==
X-Gm-Message-State: AB4q+uHroTFqnELdsHTaW/p9WkES1ERJ4H6C+pKtZHZMkmVhdCJXe4oD
 wvkw7RJJFSFCXF9AR1S/dZA79fCphyWAT15fMOzuAynVn8uW1M6gyIZYOAD2U9F07mxFWBZHLWT
 6ewzJ5MIvZJI4uFcyzDfqU8WEznmxQn+j/95Whg/61s05pQSSQBFNdvY6LTfGuzIUGaUyNLrJcI
 ytGD2slw==
X-Gm-Gg: AZFdTZdhmsKsyDgmpMz1uRpxzM/redwvYDhsTIxiKZ9397kcWvwRrz0Kw8WWcFSYIPt
 83u1qnVoLR8r4xdh7za4oMHKdtJMYdCvjjpqyam2HsyKwaewDgXFyVVMVfn1o/pz//uoELJazUz
 1WiQfWAK/zcK4dC+MUh4s1dL9Arg51H4570zWRmCzZGhaVDDktO72FCPuaUjtcNurMvFuNFsrRD
 oK1qS2AZTWGgs5OOWUn4dik7Y5SGy6gV8X6lsrakgpvcx+1YU5JtcPWugI++w18fleXRw3qpXTT
 25ewQkuJ6Vhqk4N3SoY6aHLVQktGioDmxiSA4QjdAVxPoPyAOQw/QHz4N9pKCAFTIz3pFSAnZIK
 Kbm6BZQdq6wvXZAc/yCpVXzszczqywL59ie/4Lc3btKRpx0pyWVDWlgc4Ei0ATfAfJg1cxycMWN
 OJTgruByrjrySMirpdyjcOVj31uarTSEgyzy3I4hvn+voar+WUBj4mw3rRiGNONd8wINRKmckBd
 /1e6znaf6Eguv8nabWu/hQKUvuJYJA6d6Y1AzOpJB9ojmYPPIy1AsfRYyIccGII/yZh7jMI6xld
 4pxi4GMQJBw4YwYzYit9j9f22ra/7gVo2Ijq9JqyEEsNi1UCz3V6B8qVoCCv5D7kxx5V6oxrr9p
 uvPz235EhrQyMmQvnNL+d1y5NvmMfc/Qtco15HnGoKSNdnZNj8hHCBsg4vhvAMOsiBsxZOq5mON
 uY5QkLqjYdiGYLhwCW4q37lVpm6i9D/EVNdDTKjSA=
X-Received: by 2002:a5d:5887:0:b0:4ed:218d:1ed1 with SMTP id
 ffacd0b85a97d-4effbcba58cmr10303552f8f.11.1798034212152; 
 Wed, 23 Dec 2026 05:56:52 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f13ddb8cb2sm6369392f8f.28.2026.12.23.05.56.51
 for <openvpn-devel@lists.sourceforge.net>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 05:56:51 -0800 (PST)
X-Google-Original-From: "Arne Schwabe (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 23 Dec 2026 13:56:51 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I3d668246c908d3fac645da3ba3a69d5c612a1ea4
X-Gerrit-Change-Number: 2472
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2472?usp=email>
X-Gerrit-Commit: 3e2d494dfce3f7b6080a9ad0f1ab99495a787488
References: <gerrit.1798034210000.I3d668246c908d3fac645da3ba3a69d5c612a1ea4@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4MDM0MjEwMDAwLkkzZDY2ODI0NmM5MDhkM2ZhYzY0NWRhM2JhM2E2OWQ1YzYxMmExZWE0QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <75cfe43b263a91ab1311bb68c5a13aa0413ca1c7-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.0 (+)
X-Headers-End: 1xgMpv-000000005hl-0DjN
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: Fix argv_printf
 parameters to correctly use unisgned for netbits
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
Content-Type: multipart/mixed; boundary="===============3266909288318401176=="
X-Spam-Status: No, score=-8.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MISSING_HEADERS,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3266909288318401176==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="a41Nlhx7yEY="; charset=UTF-8

--a41Nlhx7yEY=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Arne Schwabe has uploaded this change for review=2E ( https://gerrit=2Eopen=
vpn=2Enet/c/openvpn/+/2472?usp=3Demail )


Change subject: Fix argv_printf =
parameters to correctly use unisgned for netbits
=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

Fix argv_printf parameters to correct=
ly use unisgned for netbits

The new cppcheck correctly triggers warnings o=
n these parameters for
using %d instead %u for unsigned parameters=2E

Chan=
ge-Id: I3d668246c908d3fac645da3ba3a69d5c612a1ea4
---
M src/openvpn/route=2E=
c
1 file changed, 2 insertions(+), 2 deletions(-)



  git pull ssh://gerri=
t=2Eopenvpn=2Enet:29418/openvpn refs/changes/72/2472/1

diff --git a/src/op=
envpn/route=2Ec b/src/openvpn/route=2Ec
index 9836141=2E=2Efcf25d3 100644
-=
-- a/src/openvpn/route=2Ec
+++ b/src/openvpn/route=2Ec
@@ -1868,7 +1868,7 @=
@
 
 #elif defined(TARGET_DARWIN)
 
-    argv_printf(&argv, "%s add -inet6 =
%s -prefixlen %d", ROUTE_PATH, network, r6->netbits);
+    argv_printf(&arg=
v, "%s add -inet6 %s -prefixlen %u", ROUTE_PATH, network, r6->netbits);
 
 =
    if (gateway_needed)
     {
@@ -2169,7 +2169,7 @@
 
 #elif defined(TARGE=
T_DARWIN)
 
-    argv_printf(&argv, "%s delete -inet6 %s -prefixlen %d", RO=
UTE_PATH, network, r6->netbits);
+    argv_printf(&argv, "%s delete -inet6 =
%s -prefixlen %u", ROUTE_PATH, network, r6->netbits);
 
     if (gateway_ne=
eded)
     {

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+=
/2472?usp=3Demail
To unsubscribe, or for help writing mail filters, visit h=
ttps://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: new=
change
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I3d6=
68246c908d3fac645da3ba3a69d5c612a1ea4
Gerrit-Change-Number: 2472
Gerrit-Pat=
chSet: 1
Gerrit-Owner: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC:=
 openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>

--a41Nlhx7yEY=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Arne Schwabe has =
uploaded this change for <strong>review</strong>=2E</p><p><a href=3D"https:=
//gerrit=2Eopenvpn=2Enet/c/openvpn/+/2472?usp=3Demail">View Change</a></p><=
pre class=3D"blocks" style=3D"font-family: monospace,monospace; white-space=
: pre-wrap;">Fix argv_printf parameters to correctly use unisgned for netbi=
ts<br><br>The new cppcheck correctly triggers warnings on these parameters =
for<br>using %d instead %u for unsigned parameters=2E<br><br>Change-Id: I3d=
668246c908d3fac645da3ba3a69d5c612a1ea4<br>---<br>M src/openvpn/route=2Ec<br=
>1 file changed, 2 insertions(+), 2 deletions(-)<br><br></pre><pre class=3D=
"blocks" style=3D"font-family: monospace,monospace; white-space: pre-wrap;"=
>git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/72/2472/1=
</pre><pre style=3D"font-family: monospace,monospace; white-space: pre-wrap=
;"><span>diff --git a/src/openvpn/route=2Ec b/src/openvpn/route=2Ec</span><=
br><span>index 9836141=2E=2Efcf25d3 100644</span><br><span>--- a/src/openvp=
n/route=2Ec</span><br><span>+++ b/src/openvpn/route=2Ec</span><br><span>@@ =
-1868,7 +1868,7 @@</span><br><span> </span><br><span> #elif defined(TARGET_=
DARWIN)</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-    argv_printf(&amp;argv, &quot;%s add -inet6 %s -prefixlen %d&quot;, =
ROUTE_PATH, network, r6-&gt;netbits);</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    argv_printf(&amp;argv, &quot;%s add -inet6 %s -prefix=
len %u&quot;, ROUTE_PATH, network, r6-&gt;netbits);</span><br><span> </span=
><br><span>     if (gateway_needed)</span><br><span>     {</span><br><span>=
@@ -2169,7 +2169,7 @@</span><br><span> </span><br><span> #elif defined(TARG=
ET_DARWIN)</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-    argv_printf(&amp;argv, &quot;%s delete -inet6 %s -prefixlen %d&q=
uot;, ROUTE_PATH, network, r6-&gt;netbits);</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    argv_printf(&amp;argv, &quot;%s delete -inet6 %=
s -prefixlen %u&quot;, ROUTE_PATH, network, r6-&gt;netbits);</span><br><spa=
n> </span><br><span>     if (gateway_needed)</span><br><span>     {</span><=
br></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/open=
vpn/+/2472?usp=3Demail">change 2472</a>=2E To unsubscribe, or for help writ=
ing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?=
usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2E=
org/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://sch=
ema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenv=
pn=2Enet/c/openvpn/+/2472?usp=3Demail"/><meta itemprop=3D"name" content=3D"=
View Change"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType=
: newchange </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </d=
iv>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D=
"display:none"> Gerrit-Change-Id: I3d668246c908d3fac645da3ba3a69d5c612a1ea4=
 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2472 </div>
<div=
 style=3D"display:none"> Gerrit-PatchSet: 1 </div>
<div style=3D"display:no=
ne"> Gerrit-Owner: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<=
div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@list=
s=2Esourceforge=2Enet&gt; </div>

</body></html>
--a41Nlhx7yEY=--


--===============3266909288318401176==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============3266909288318401176==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============3266909288318401176==--

