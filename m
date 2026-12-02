Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3EC2606A323
	for <openvpn-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:06:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=ZtTw6iyG;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=U7CWO8l8;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=ZsGQAxU+;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=Jn8YIpSj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=Nos0KgSNOyLun0X3DSiIu3ZUzBFs7G0L0v1mxB00kaA=; b=ZtTw6iyG9FjOJATd3FoOeqr1tR
	4YChCwbdN6VhkScafVfPlBxvDDmvTOMykaw1POdW3DdSWPEvyTXn6yzMJWeuVuPNr7Vt2ydnj3RCJ
	NYDJ8K6DUYZpGAP+Ev1ISVp0H1R5nkKfiXl0m3rUGm/bqGDNtaTZRLWixnpNCaJEu8Eg=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xYhEY-000000003ex-44XO;
	Wed, 02 Dec 2026 10:06:42 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xYhEX-000000003er-1jKW
 for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 10:06:41 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=EugUSabMbKlVH6mE9LdymEiLv2HypgAmBJIGF9WUv4w=; b=U7CWO8l8ZEow0Te1HT6Uvn/Y4r
 bRG5Ph6bwmJjDkPKo8CRiFOOUiXBuVIFatZ5+Sc9qhtu3kwatU1tCLqW6d4WXXGkKrEfR4ZBfBrAF
 HaWpwzZyZRMYl8HMSoVQJZ53WHGgsFnpZjWECLVTMBPM5mtiehgTwTzpbS2X7WQ5n6Ng=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=EugUSabMbKlVH6mE9LdymEiLv2HypgAmBJIGF9WUv4w=; b=ZsGQAxU+EBAGpMDkybRmchzTyR
 JlylsVPIZeoJl4mpdDijb6P0yTdWfyrbvsqOfwKMSGYgJM7gZ0p0d4Z7oA+rd22iytHDHQ2bzobL4
 PccGhdaebKlsajpOkFly8e6MuVYNHkkJwXQqAuzEHBR7Yn4Y2aoVpgbVyiyPmf6Yrt4E=;
Received: from mail-wm1-f41.google.com ([209.85.128.41])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xYhEV-000000006KV-0dvH for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 10:06:41 +0000
Received: by mail-wm1-f41.google.com with SMTP id
 5b1f17b1804b1-4a2153c8525so103123305e9.3
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 02 Dec 2026 02:06:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796205992; x=1796810792; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=EugUSabMbKlVH6mE9LdymEiLv2HypgAmBJIGF9WUv4w=;
 b=Jn8YIpSjvBGqYplh8F+BNxPT3oeC7sIjep7JBW+UHSE52L3THBkMxYPXsvhvHkhicF
 ljJ2t6oc+dmw4NJP+z+dguOMzpdr2CQGwari4+EzSP0CksRV7QDVBHgXw4T8G0Q5/Rg3
 uiVsryNrgf3Z8trCXCqUDni6kVodgjOLyCR+PUJwH/eDPOTLbwhvfNkkEIW3CmBrY9MJ
 grjN4rZLWoPqVtF3EAIZWAW5yQzpNOF8ipL+ijH2YL8C8UgYCc9edRoLSEEWsphD42ps
 k6gxt5Pfg/rwSE9+JVajw+G5j/C2u7rkI74yIJr6zGi1jBrGhsgYfrULLSDq1R1YP4S4
 GIwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796205992; x=1796810792;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=EugUSabMbKlVH6mE9LdymEiLv2HypgAmBJIGF9WUv4w=;
 b=qErL3vLpcW3vHgj9pa58JNhapm8IL2zs6YcaoE1Mo5YhXVqY1aHTmB/ytszj8R/PKk
 740A6nZeGjvFTL58SfUQErf5GfFMdz/l4ep2ejmWJrZKe/VXwrxpv7Qd4+9dGENEusqL
 N0LjKSt1JPSyhcQHKYAcf1HYqaw8rOPW4TQ8NgRPO/OOTw8cZOdCp4v8f02l3BzxdRiT
 qJjxjyaohXHsiVjFN5xG6jC06/wcHq+fAjURDpq8UMjVyj5zAjktx1VypvmHmIx9NkGD
 1LSV1a18H9vzh7WxjR9yuWWiE4ah1kF519dzE0ZCW6vBUT8bnrrsKjdyTj0Hv2cU+dqj
 PSNg==
X-Gm-Message-State: APuU4Z+DSusbHARYYilbLbFEVoqax5IB1BDSpn+Qz2YF5AdVnFeFLrNW
 UlrujY4ThYD0s7gmyAV+L5SdazkRf61OdrCMN4VjT0R3uHYdBv1TtjSU3sAlugvw91j0FsueLZU
 NvpDFO2oK4WK3BtykBPB8xdQDi9Hqa8DSQMjBRYe09pKPx/GEmNWG1rPmxYibo0KoBH9BClhsq4
 Do//a5+A==
X-Gm-Gg: AZFdTZdQ3EtaqJnmxH2GGdXRYpybemeM2ItoLD7hmVgiSXksVCmcGeEMB/h0PvD/eRc
 FRm+nDsQXvMT+s4ym/SVx9HWSrwJPZIXwO9plUrCgZhPxSpiWpapPXnQU49t87Fkrfu4BHpXwE6
 11rlvaUTY+wp9htcvOTWiM8zeZ2qsUBmsVU0X0liTUzYRWIHnYSEWSH0dUz1gCPorWRWrJ2XMGd
 NVmgQKOk+LzumvVNwgXdBC0uwD/3QdsZFaRjoG4UfAJ/GNiyObRuR0tb1L8HjyMOF+Htt+u9nrs
 zzD2MA0yFZg84yjbXWxLcYzQwHTmakus3aYimSEwGt9Dbfwp3JnAQzF5pb28GYzTPoFB1wy0zMp
 78FwV3eZD8ubd64j69DL+KXbBGcoIwecl9J5QXmvNP/3TwWcYAET766HQm0Cit5KvDHOKGIrTvX
 lAbCsF2kKLPjXu6E3P73NvI05I/0wya7EoMO3ZbijKp6+olnpkdbr7vu9CpBlbmJhv5+s+C409F
 fziGqIyIVSoqxCkcxM13iZf4BpY0/2hqku6NY/W1cJJiXxdx8Hfw2b2r0P/uOaSIJPTkMZGXMoV
 gqnkZAWiBsd1UubEe6OmkAyjmnSrIWe2oSpfW9w3nnjEfVLetkHCgboshvQjlAE44/ry3gP6wI7
 4NFVLvlmwuWJ96t91G1XQTb1pv2AaRNUV+XzIByzkMehC7EmNlW4ZyMgaBnEYnRFF8gyfWITQ8K
 4kKGBSp8KSESS+Eg==
X-Received: by 2002:a05:600c:19d4:b0:4a1:f377:5c6c with SMTP id
 5b1f17b1804b1-4bb8880ac6amr786827685e9.10.1796205992270; 
 Wed, 02 Dec 2026 02:06:32 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6b9add26sm76527170f8f.44.2026.12.02.02.06.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 02:06:31 -0800 (PST)
X-Google-Original-From: "Max Fillinger (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 2 Dec 2026 10:06:31 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I24d3e80182e4121b3d84c3bdc07d3172f872da8f
X-Gerrit-Change-Number: 2389
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2389?usp=email>
X-Gerrit-Commit: dfbe10566e0197ee8bc43dbd615363294dd51037
References: <gerrit.1796205990000.I24d3e80182e4121b3d84c3bdc07d3172f872da8f@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MjA1OTkwMDAwLkkyNGQzZTgwMTgyZTQxMjFiM2Q4NGMzYmRjMDdkMzE3MmY4NzJkYThmQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <1a71a775c69ee764b94f09e74e224e62acc7a8b7-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xYhEV-000000006KV-0dvH
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: Add cast to
 BN_num_bytes return value for AWS-LC
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Max Fillinger \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: max@max-fillinger.net, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Max Fillinger \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============1428263447252685668=="
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1428263447252685668==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="yZEgb3ZHmFY="; charset=UTF-8

--yZEgb3ZHmFY=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2389?usp=3Demail

to review the following change=2E
=


Change subject: Add cast to BN_num_bytes return value for AWS-LC
=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

Add cast to BN_num_=
bytes return value for AWS-LC

The return value of BN_num_bytes is int in O=
penSSL but unsigned int in
AWS-LC=2E This caused a compiler warning, and ca=
uses builds with
-Werror=3Dsign-conversion to fail=2E This commit casts the=
 return value to
unsigned int=2E

Change-Id: I24d3e80182e4121b3d84c3bdc07d3=
172f872da8f
Signed-off-by: Max Fillinger <maximilian=2Efillinger@sentyron=
=2Ecom>
---
M src/openvpn/ssl_verify_openssl=2Ec
1 file changed, 5 insertio=
ns(+), 1 deletion(-)



  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openv=
pn refs/changes/89/2389/1

diff --git a/src/openvpn/ssl_verify_openssl=2Ec =
b/src/openvpn/ssl_verify_openssl=2Ec
index ee29691=2E=2Eab3c872 100644
--- =
a/src/openvpn/ssl_verify_openssl=2Ec
+++ b/src/openvpn/ssl_verify_openssl=
=2Ec
@@ -61,7 +61,11 @@
     BIGNUM *bn_serial =3D ASN1_INTEGER_to_BN(asn1_=
i, NULL);
     if (bn_serial !=3D NULL)
     {
-        int size =3D BN_num=
_bytes(bn_serial);
+        /* Cast the return value of BN_num_bytes to uns=
igned int because it is
+         * int in OpenSSL and unsigend int in AWS-=
LC=2E The return value of
+         * BN_num_bytes should never be negative=
, and if it is, the cast will
+         * turn it into an unacceptably larg=
e value which will fail this check=2E */
+        unsigned int size =3D (un=
signed int)BN_num_bytes(bn_serial);
         size_ok =3D size <=3D MAX_SERI=
AL_SIZE;
     }
     BN_free(bn_serial);

-- 
To view, visit https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2389?usp=3Demail
To unsubscribe, or for help w=
riting mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Dem=
ail

Gerrit-MessageType: newchange
Gerrit-Project: openvpn
Gerrit-Branch: m=
aster
Gerrit-Change-Id: I24d3e80182e4121b3d84c3bdc07d3172f872da8f
Gerrit-Ch=
ange-Number: 2389
Gerrit-PatchSet: 1
Gerrit-Owner: Max Fillinger <max@max-f=
illinger=2Enet>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
=
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-A=
ttention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>

--yZEgb3ZHmFY=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Max Fillinger would like Arne=
 Schwabe to <strong>review</strong> this change=2E
</p><p><a href=3D"https:=
//gerrit=2Eopenvpn=2Enet/c/openvpn/+/2389?usp=3Demail">View Change</a></p><=
pre class=3D"blocks" style=3D"font-family: monospace,monospace; white-space=
: pre-wrap;">Add cast to BN_num_bytes return value for AWS-LC<br><br>The re=
turn value of BN_num_bytes is int in OpenSSL but unsigned int in<br>AWS-LC=
=2E This caused a compiler warning, and causes builds with<br>-Werror=3Dsig=
n-conversion to fail=2E This commit casts the return value to<br>unsigned i=
nt=2E<br><br>Change-Id: I24d3e80182e4121b3d84c3bdc07d3172f872da8f<br>Signed=
-off-by: Max Fillinger &lt;maximilian=2Efillinger@sentyron=2Ecom&gt;<br>---=
<br>M src/openvpn/ssl_verify_openssl=2Ec<br>1 file changed, 5 insertions(+)=
, 1 deletion(-)<br><br></pre><pre class=3D"blocks" style=3D"font-family: mo=
nospace,monospace; white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=
=2Enet:29418/openvpn refs/changes/89/2389/1</pre><pre style=3D"font-family:=
 monospace,monospace; white-space: pre-wrap;"><span>diff --git a/src/openvp=
n/ssl_verify_openssl=2Ec b/src/openvpn/ssl_verify_openssl=2Ec</span><br><sp=
an>index ee29691=2E=2Eab3c872 100644</span><br><span>--- a/src/openvpn/ssl_=
verify_openssl=2Ec</span><br><span>+++ b/src/openvpn/ssl_verify_openssl=2Ec=
</span><br><span>@@ -61,7 +61,11 @@</span><br><span>     BIGNUM *bn_serial =
=3D ASN1_INTEGER_to_BN(asn1_i, NULL);</span><br><span>     if (bn_serial !=
=3D NULL)</span><br><span>     {</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-        int size =3D BN_num_bytes(bn_serial);</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+        /* Cast the return value of BN=
_num_bytes to unsigned int because it is</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+         * int in OpenSSL and unsigend int in AWS-LC=
=2E The return value of</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+         * BN_num_bytes should never be negative, and if it is, the cas=
t will</span><br><span style=3D"color: hsl(120, 100%, 40%);">+         * tu=
rn it into an unacceptably large value which will fail this check=2E */</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+        unsigned int si=
ze =3D (unsigned int)BN_num_bytes(bn_serial);</span><br><span>         size=
_ok =3D size &lt;=3D MAX_SERIAL_SIZE;</span><br><span>     }</span><br><spa=
n>     BN_free(bn_serial);</span><br></pre><p>To view, visit <a href=3D"htt=
ps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2389?usp=3Demail">change 2389</a>=
=2E To unsubscribe, or for help writing mail filters, visit <a href=3D"http=
s://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div it=
emscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itempr=
op=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D=
"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2389?usp=3Demail"/=
><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<div style=
=3D"display:none"> Gerrit-MessageType: newchange </div>
<div style=3D"displ=
ay:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Gerri=
t-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: I24d=
3e80182e4121b3d84c3bdc07d3172f872da8f </div>
<div style=3D"display:none"> G=
errit-Change-Number: 2389 </div>
<div style=3D"display:none"> Gerrit-PatchS=
et: 1 </div>
<div style=3D"display:none"> Gerrit-Owner: Max Fillinger &lt;m=
ax@max-fillinger=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Revie=
wer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"d=
isplay:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforg=
e=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schw=
abe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>

</body></html>
--yZEgb3ZHmFY=--


--===============1428263447252685668==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============1428263447252685668==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============1428263447252685668==--

