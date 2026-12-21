Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF9BA606A33A
	for <openvpn-devel@archiver.kernel.org>; Mon, 21 Dec 2026 13:51:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=UZBbm7JH;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=FAdDp//s;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=OYQ8pezG;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=MzQj0/vn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=TzAkyCBSfltM/izQkDTbMrHrtvoCaGxcNs6FwHIkjXI=; b=UZBbm7JH0gktD2hVHOFCVDX7fu
	IIpk4iWMhaiyBn6NnPUULf/Ps7oaDpNjtaIE/2v/+nUvC69OOnuQip9rRJ2gjVS+D9+Rcaz2D85Ua
	QzQ0h+rxVLIIFzd9YHRl2z3DUHX6kOasFJs0kUFyYMYF/rmrjOOKlHJCzByRBI6MpQ4s=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xfdnE-000000001qq-2JaT;
	Mon, 21 Dec 2026 13:51:12 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xfdnA-000000001qh-1mZa
 for openvpn-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 13:51:08 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=suz2oo8T/tB3MnnipX//mRV/u50Va5Ku9XAEe2+iais=; b=FAdDp//sJa7PckmDrLtEJLXc+1
 uA1N4wMqOkh6KD7tDJzMmP112dn0V20vWsLZlNBY23rLRIWQuPNWxhHlT1F/X6Xh3hQbXaJGVpzTG
 kmM5qCnd89SfioC6+QkqS0+V4QRt5QRZzv2COibTfvv73YePcB6L8H04Qwyr7IcANZ4g=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=suz2oo8T/tB3MnnipX//mRV/u50Va5Ku9XAEe2+iais=; b=OYQ8pezGnpAFieT1+LgTyOG1Rl
 fjUwlv8gx7u4nqyG6s71IivksUCm9Dai5Yld4K6rhL4nNYHcy0DZrVCun+CgOdUKvXU1m2n5NqPtm
 QCllvN9bGH5EnUwB0KYyrf/n4UClGnEqksBUgTIkr3dvAOVgiNwwGgX4KkXeFmOZsPQ0=;
Received: from mail-wm1-f48.google.com ([209.85.128.48])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xfdn8-000000003Nv-2IML for openvpn-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 13:51:08 +0000
Received: by mail-wm1-f48.google.com with SMTP id
 5b1f17b1804b1-4bd85564de9so34009015e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 21 Dec 2026 05:51:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797861060; x=1798465860; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=suz2oo8T/tB3MnnipX//mRV/u50Va5Ku9XAEe2+iais=;
 b=MzQj0/vnU4NKSzOVCZCsD76kKYpOQAKsoqpsX3x/xdDlWOYpyzqzJkKA6X5gr2pxFZ
 yuQRb5tFJUwDtdvzO2qfHJAEOdE0OKDUT3d7l9uR/Ety47cKabHO7Hty3nvFqxTq21n2
 th7AIE8py+SAAP+2mn2YKloT0JsTHv9jMHSUyykiGMMyzkZd7aYxvNpdudg7A55G//5H
 XQ9Qh4QCZzJi55jjCQ9WKB5XNKflxCnK/7Fa/WD6jEeQcP51v1EoXskbxh/0hZmnJ1Cr
 Q3xiLP4V5RH2Yri7/ILLfYI5rjdQHAOpNCGXxV1YA+iACQm0sMnZfLP8QMLcgqO8IR0y
 2Wig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797861060; x=1798465860;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=suz2oo8T/tB3MnnipX//mRV/u50Va5Ku9XAEe2+iais=;
 b=AutOR6fvFN/M04mW9NOj3p5kEfW1E/uoqAQvAnTw3kbjbqXILk99NIDRqXayfTVRx6
 GjZNCRFP9HadueOMImWArT1Fqx73mcn4N6PeTHrEH562GCV1wblxmEvQK3zmqeNio0l2
 jgn+F+rglO2FMDTNk1zXUB+WEO41cPc4unmeEq6ttnQMoo9qZYSo8OOQom3HYOM5upHN
 9n/l/VT/1CknDozl0isPe25fALf4mJV4HGM2OUZi/ju3HHfTrV0Qub/JLfHcK8ZBOQYL
 5Mz5KJGnYX5D0XE5WMNU1T0ElVPdZPRd2O075xp+C/L0KY5KWyqUS2N21POSYjQ6F+O+
 svHA==
X-Gm-Message-State: AB4q+uFEHSnNcr+dARJ2hZS8UYP6CzxUCd8VrmPe66mC8ybjk7iiQbfB
 K2KRBwJs5Vyvhul3DfOZZ+TCRG9MgRAnlet5O6pvjvpriaGI65/ZDHuLvyvGS7dMa+dDI/lqTjt
 NfArY1E/vcS226QDgkAVSn2bdR682Igpoi1x1k9MRVk/LIOH/tV6AOZVXjME7RrGuApzgZYthTq
 YwzOPkgQ==
X-Gm-Gg: AZFdTZdYHNp04TUYbah2zGgzLfMGO2i9wnAgcWwLoN0FPmqcXkX+S7Q7xiEVZojPLi9
 vNnFi5TE0ZorcT2Zb+P1oGcvj2b5mrVGBl7DNYbZd5UDPu+vqcY5m4o/pJ8mskWM8T8AwY08xSw
 P91schNF29eWhUDtgrVDHvQIhQkpI8tba5g2zwxQ3BZtW+9akA35S3EGeiX3H5kf8jozZ3Dt6MB
 h5IthKoV7sXUlRj8MDN21NK5OCYAWY/FAkWSgn4tPecyVVlfFkI+xvGDlB5OpPh/MUWPxDulZK5
 /YsJ9RtKv1PuKjx4W6gt13Ng0wzLcKjRJoVOh7/E3/MckgKjIFhubQEm/oxgIxmhxSVechVkvwD
 JaZbUSEiFS3hvQ084xDagvjZGkQjzBZ2vp14+ACuQC3xsAk8Ve3BKxN5jiTcgVbpP1+lrzSV0+l
 z/+Lx26ofXeYn8UsUNtJOkdUhmP1Ek/UlJTkkN08119UayrGQulGMXMiUi7mQ1e43olvmj4UDUN
 FLdBPTQpJuw+edHb0GBGA02DfrvicX9Utt1Oz8At9A5bm367Mj8MB3btP0PSZucqr+u5aLcXX/6
 TyLOTiDcXr9yShv9P7joAIgYK3XmUDTg3lhAQ6YSQNn2RhWX3F9uodITWlK3wTxeNYJx4wMFSBP
 50jW8FhReAhmXcsfgz1lmZkxOmjYKC0G34N6p5MLplPSOsrJzTIuMgyOCK6LdqMY6Xohy3OfZ08
 KbeEECpvwGVDIe/UDg59xOl6Mi/lCRTe31+oVUKg==
X-Received: by 2002:a05:600c:4689:b0:4bd:97e8:ff39 with SMTP id
 5b1f17b1804b1-4bdb256f886mr126786655e9.27.1797861059815; 
 Mon, 21 Dec 2026 05:50:59 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae2f8c51sm217081765e9.6.2026.12.21.05.50.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 05:50:59 -0800 (PST)
X-Google-Original-From: "Frank Lichtenheld (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 21 Dec 2026 13:50:59 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: Ia5c656b8a7dd103252474061be0244483fad8e93
X-Gerrit-Change-Number: 2456
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2456?usp=email>
X-Gerrit-Commit: f47bd332a331144d831b17dcbfbd53f471a6afae
References: <gerrit.1797861053000.Ia5c656b8a7dd103252474061be0244483fad8e93@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3ODYxMDUzMDAwLklhNWM2NTZiOGE3ZGQxMDMyNTI0NzQwNjFiZTAyNDQ0ODNmYWQ4ZTkzQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <7c3e232b29cd500c2b72f2510488613d76f6ce92-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xfdn8-000000003Nv-2IML
Subject: [Openvpn-devel] [S] Change in openvpn[master]: socks: Fix
 sign-conversion warning in recv_socks_reply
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
Content-Type: multipart/mixed; boundary="===============3056707503179227174=="
X-Spam-Status: No, score=-14.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3056707503179227174==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="IWazA0aUm8I="; charset=UTF-8

--IWazA0aUm8I=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2456?usp=3Demail

to review the following change=2E
=


Change subject: socks: Fix sign-conversion warning in recv_socks_reply
=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

socks: Fix si=
gn-conversion warning in recv_socks_reply

Make the buffer the same type as=
 the content we
put in=2E

Change-Id: Ia5c656b8a7dd103252474061be0244483fad=
8e93
Signed-off-by: Frank Lichtenheld <frank@lichtenheld=2Ecom>
---
M src/o=
penvpn/socks=2Ec
1 file changed, 1 insertion(+), 10 deletions(-)



  git p=
ull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/56/2456/1

diff=
 --git a/src/openvpn/socks=2Ec b/src/openvpn/socks=2Ec
index 51e3a1e=2E=2E3=
6d397c 100644
--- a/src/openvpn/socks=2Ec
+++ b/src/openvpn/socks=2Ec
@@ -2=
26,11 +226,6 @@
     return true;
 }
 
-#if defined(__GNUC__) || defined(__=
clang__)
-#pragma GCC diagnostic push
-#pragma GCC diagnostic ignored "-Wsi=
gn-conversion"
-#endif
-
 static bool
 recv_socks_reply(socket_descriptor_t=
 sd, struct openvpn_sockaddr *addr,
                  const struct event_ti=
meout *server_poll_timeout, volatile int *signal_received)
@@ -238,7 +233,7=
 @@
     uint8_t atyp =3D 0;
     int alen =3D 0;
     int len =3D 0;
-    =
char buf[270]; /* 4 + alen(max 256) + 2 */
+    uint8_t buf[270]; /* 4 + al=
en(max 256) + 2 */
 
     if (addr !=3D NULL)
     {
@@ -315,10 +310,6 @@
 =
    return true;
 }
 
-#if defined(__GNUC__) || defined(__clang__)
-#pragma=
 GCC diagnostic pop
-#endif
-
 static int
 port_from_servname(const char *s=
ervname)
 {

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/=
2456?usp=3Demail
To unsubscribe, or for help writing mail filters, visit ht=
tps://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: newc=
hange
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Ia5c6=
56b8a7dd103252474061be0244483fad8e93
Gerrit-Change-Number: 2456
Gerrit-Patc=
hSet: 1
Gerrit-Owner: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Re=
viewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel =
<openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <a=
rne-openvpn@rfc2549=2Eorg>

--IWazA0aUm8I=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Frank Lichtenheld would like =
Arne Schwabe to <strong>review</strong> this change=2E
</p><p><a href=3D"ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2456?usp=3Demail">View Change</a><=
/p><pre class=3D"blocks" style=3D"font-family: monospace,monospace; white-s=
pace: pre-wrap;">socks: Fix sign-conversion warning in recv_socks_reply<br>=
<br>Make the buffer the same type as the content we<br>put in=2E<br><br>Cha=
nge-Id: Ia5c656b8a7dd103252474061be0244483fad8e93<br>Signed-off-by: Frank L=
ichtenheld &lt;frank@lichtenheld=2Ecom&gt;<br>---<br>M src/openvpn/socks=2E=
c<br>1 file changed, 1 insertion(+), 10 deletions(-)<br><br></pre><pre clas=
s=3D"blocks" style=3D"font-family: monospace,monospace; white-space: pre-wr=
ap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/56/24=
56/1</pre><pre style=3D"font-family: monospace,monospace; white-space: pre-=
wrap;"><span>diff --git a/src/openvpn/socks=2Ec b/src/openvpn/socks=2Ec</sp=
an><br><span>index 51e3a1e=2E=2E36d397c 100644</span><br><span>--- a/src/op=
envpn/socks=2Ec</span><br><span>+++ b/src/openvpn/socks=2Ec</span><br><span=
>@@ -226,11 +226,6 @@</span><br><span>     return true;</span><br><span> }<=
/span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-#if =
defined(__GNUC__) || defined(__clang__)</span><br><span style=3D"color: hsl=
(0, 100%, 40%);">-#pragma GCC diagnostic push</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-#pragma GCC diagnostic ignored &quot;-Wsign-convers=
ion&quot;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#endif</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span> static bo=
ol</span><br><span> recv_socks_reply(socket_descriptor_t sd, struct openvpn=
_sockaddr *addr,</span><br><span>                  const struct event_timeo=
ut *server_poll_timeout, volatile int *signal_received)</span><br><span>@@ =
-238,7 +233,7 @@</span><br><span>     uint8_t atyp =3D 0;</span><br><span> =
    int alen =3D 0;</span><br><span>     int len =3D 0;</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-    char buf[270]; /* 4 + alen(max 256) +=
 2 */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    uint8_t bu=
f[270]; /* 4 + alen(max 256) + 2 */</span><br><span> </span><br><span>     =
if (addr !=3D NULL)</span><br><span>     {</span><br><span>@@ -315,10 +310,=
6 @@</span><br><span>     return true;</span><br><span> }</span><br><span> =
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#if defined(__GNUC__)=
 || defined(__clang__)</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-#pragma GCC diagnostic pop</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-#endif</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><b=
r><span> static int</span><br><span> port_from_servname(const char *servnam=
e)</span><br><span> {</span><br></pre><p>To view, visit <a href=3D"https://=
gerrit=2Eopenvpn=2Enet/c/openvpn/+/2456?usp=3Demail">change 2456</a>=2E To =
unsubscribe, or for help writing mail filters, visit <a href=3D"https://ger=
rit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope=
 itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"a=
ction" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" h=
ref=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2456?usp=3Demail"/><meta =
itemprop=3D"name" content=3D"View Change"/></div></div>

<div style=3D"disp=
lay:none"> Gerrit-MessageType: newchange </div>
<div style=3D"display:none"=
> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch=
: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: Ia5c656b8a7d=
d103252474061be0244483fad8e93 </div>
<div style=3D"display:none"> Gerrit-Ch=
ange-Number: 2456 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 1 </=
div>
<div style=3D"display:none"> Gerrit-Owner: Frank Lichtenheld &lt;frank=
@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer:=
 Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"displ=
ay:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2E=
net&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe =
&lt;arne-openvpn@rfc2549=2Eorg&gt; </div>

</body></html>
--IWazA0aUm8I=--


--===============3056707503179227174==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============3056707503179227174==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============3056707503179227174==--

