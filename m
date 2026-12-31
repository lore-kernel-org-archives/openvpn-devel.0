Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71B89606A31F
	for <openvpn-devel@archiver.kernel.org>; Thu, 31 Dec 2026 17:16:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=jyP0Rz6O;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=QwAb7Ano;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Y2v0eeNo;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=A7UbsDQD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=GlZX6+3kdZ4XJxru6o7Cy1ro0LPTc14ieEuE1a48Xsc=; b=jyP0Rz6OL6yBrXeDbxO4hfN3Wo
	NxXyk8xDs/+hSMrLCurh9NVDbGLvGl0Ahtgs/BJeVhwHb8tz2zXuPzuSd1hHURVl+k6+A5KvzeGzc
	OcAskZuxsAOrV6aOAzY4w+Md+JcmRDwYd0tyE0njFcyOAyTDti4mh2u6ZgnB6ILR9bls=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xjJlO-000000004HL-3dut;
	Thu, 31 Dec 2026 17:16:30 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xjJlO-000000004HF-0MRG
 for openvpn-devel@lists.sourceforge.net;
 Thu, 31 Dec 2026 17:16:30 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=p2VoNKq0jUOLa5pIk+svjwxxtgwE3MnhR1/wYqqBvJA=; b=QwAb7AnourCd6l2jqyBNtRJ4m+
 tWtkVI+MHJNA60tbnT3KHDT2wDpxoLwNKw+WrJKwHO81OrcDJgXQWfLlpY0xF45qcS9TnVOGYkq4w
 Se1xrnIDK9xyoLQjKS3GRkjdDPfPF3DV6HO0KCJVMPOBd3HVtQdeGpvBU1QoeqvyUihM=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=p2VoNKq0jUOLa5pIk+svjwxxtgwE3MnhR1/wYqqBvJA=; b=Y2v0eeNoZ6j5pnjecO8mk5hwQ0
 HgNTMSXNFt1MVQ8zwJWDLtjHDw6PuV2PyWyBJPTFyVP41WmEQA/xAzTIK0CfmjFwiYYv22ck/qYSJ
 lnGvNX1KsyFio0q8CkjzV7A87Ds2nhBrqtiN5xjzd/L5TDz5VsNC5iK13h8esBEIhhL0=;
Received: from mail-wr1-f52.google.com ([209.85.221.52])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xjJlL-000000004TA-0m6V for openvpn-devel@lists.sourceforge.net;
 Thu, 31 Dec 2026 17:16:30 +0000
Received: by mail-wr1-f52.google.com with SMTP id
 ffacd0b85a97d-4f16819c856so3091298f8f.1
 for <openvpn-devel@lists.sourceforge.net>;
 Thu, 31 Dec 2026 09:16:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798737380; x=1799342180; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=p2VoNKq0jUOLa5pIk+svjwxxtgwE3MnhR1/wYqqBvJA=;
 b=A7UbsDQDm5aYKppTZkAS+6Jiezxiqa6EYgNz8kHOdAdCWWRJFJVshLlmI8Nuf0euzW
 A/hXnIuHO//AsHywqDBiC0gVzgyKIco/XhXOQNd+WSPH4vD7CMdpfe+xZGgvt1/K4INC
 rv6IEgBhw/AHrSl+oCZy6EHmMSZvnqAveJ4O3YIqCbQ6zuVyt0QdRJUuR7wxDlAg+oin
 e0Yj2jcXwNd+HWtVPTzPjtFaBEFPlZe1ZsPQT8xqWMVygiDzO6HftGSEYf2S7a8aEnwP
 pAUwdzti/2xYyPwYR635olH5cCB814HM6rwwsiBqnOQJKsgFHS8MpiYuXM3BqhriFQaV
 kpbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798737380; x=1799342180;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=p2VoNKq0jUOLa5pIk+svjwxxtgwE3MnhR1/wYqqBvJA=;
 b=tL1vESWurWLeDgvsmZDhCbtXOImDOKRF0R+BSuZLxjkWdxAxy/I2Gj+/PO9Sd8Vrha
 yGIOwQeqVa5dBSt2Wh6zqkyeoAY+a6CNTcojyMy81PYvyj92WSqKa4VWmxyXAszxjMLU
 EMXBaZAA4MSKjWGJgtZBamQvrO8+68+mTI+EYqIJAw8Kk7GCe24Axg0UOKqvVdDReKzh
 oobEkWFkbXEuzbTfIeMnSicM7usJ6N2JWi0fSf6z38y4TevVw+47UBWeKo2wjar9X6G0
 LtuQDBmQRE6VQGFBikdgjFfR0D+akeghHs6gZai1WMVsGMyXzZC96/a4p8VP84xG490q
 7Kiw==
X-Gm-Message-State: AB4q+uE3KRMHLdllkqdKU1GxOMIEHXgBov9yRdpFbI0UPZZprqdLHmc6
 O42mwPgMI75yKyFOKc6iaaqT8cAIcoeMsHMAnhwpvjcrg8g77ze2Fv0XaF4Ia4trqy4OihDPtB1
 rRO6z3FVQjvmsTshUKx2tLIwlRL4/QAKW6ViTT5TSj1Rxj/poTB5f14uJjQt3Z8G6z+//oGBMPY
 qPQQTnQQ==
X-Gm-Gg: AZFdTZfRdxHAYGoDlff1H+R6G5NNYXGadMOBDxEYmHy7LNWh6RuYnfUA5G7fEQ5K8+7
 ZBdCKAsg6dJizSqPwcmdoJz8iVUZZbWk84eUx+IiAf8LjVUGEVxX2FTwuXEjyjEc+cNgc8m/YXT
 tbKE9yn7YR+MUup/kEz7Aa1u0na54oo1ypqDnYynZIqziQycCWW5s+exobAxrlt1J8dUrgYiXRu
 36/UBu306vD9xDXLapBud5de9uiNn8O5mraOGDF66ePvmbjGmstotmScNhc7pZcOebHOKOHkes1
 I947qfc0vB+ypcsaYMbkKdE5duLlSHtzxpOiejEQyRKaevt/Tfx4tOH6OHrhoTxab+3y6/+IxkR
 eEg/v4RjpNnt8LFnXF3g2ATsGdF0KYJTfc6MPaQ6MFBVp8hM7JBtusJXoeTg/TvvCYsR46tl0f8
 OfYIT5t4/49IuiHBpM9vcJni7zlUEhydWOJP4ipYCWdZaUExkmOWa8GLG7aZpWZAJWQ4vMNCwBV
 sxFsQPcWxrkwmPWdrIBMvF54MM1qphxKPQc2NAavL7cQqZ9EF2NCl65792a7jWAXwp3QI6XX4xX
 y574GOPppuEGaNA/MEBhR2D4ed6Nr6Mqf1D7az85DtkqX/148rts6+3IA6OLMc2tql4cqk4szJP
 YP2BoUPeYxf7TQ+9+F7cZFPT7tzKT9AvJtX0oYVYaNPIwhdev0Xc/dy6lE+UL8gsOZ4RhR0nFT8
 rR8E68YVUvHFgXcQA25PPYrI2C/b3hV9po2wxDNg==
X-Received: by 2002:a05:6000:40e1:b0:4ef:dfb5:d65b with SMTP id
 ffacd0b85a97d-4effe8b93cemr48230767f8f.4.1798737380354; 
 Thu, 31 Dec 2026 09:16:20 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f0e76c8086sm54895354f8f.55.2026.12.31.09.16.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 09:16:20 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Thu, 31 Dec 2026 17:16:19 +0000
To: Steffan Karger <steffan@karger.me>,
 =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: Iaecddaa5e7a16e3058f77d8d9417c2caae468168
X-Gerrit-Change-Number: 2511
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2511?usp=email>
X-Gerrit-Commit: cc46e0121fc9f18d962aac9f6d726146113b303f
In-Reply-To: <gerrit.1798630336000.Iaecddaa5e7a16e3058f77d8d9417c2caae468168@gerrit.openvpn.net>
References: <gerrit.1798630336000.Iaecddaa5e7a16e3058f77d8d9417c2caae468168@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4NjMwMzM2MDAwLklhZWNkZGFhNWU3YTE2ZTMwNThmNzdkOGQ5NDE3YzJjYWFlNDY4MTY4QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <97ddead4665d43a64de99c9971041fd3a3c0b449-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xjJlL-000000004TA-0m6V
Subject: [Openvpn-devel] [S] Change in openvpn[master]: tls-crypt-v2:
 default to force-cookie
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
 openvpn-devel@lists.sourceforge.net, steffan@karger.me
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============1126286159914314170=="
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1126286159914314170==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="i0+q/DUYkpU="; charset=UTF-8

--i0+q/DUYkpU=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has uploaded a new patch set (#3) to the change originally cre=
ated by Steffan Karger=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2511=
?usp=3Demail )

The following approvals got outdated and were removed:
Code=
-Review+1 by R=C4=83zvan Cojocaru, Code-Review+2 by Arne Schwabe


Change s=
ubject: tls-crypt-v2: default to force-cookie
=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

tls-crypt-v2: default to force-cookie

T=
o support tls-crypt-v2 clients that can't resend their wrapped client
key, =
a UDP server has to create state for the first packet it receives
from such=
 a client=2E That enables state exhaustion attacks, which the
cookie based =
handshake was designed to prevent=2E When we introduced that
handshake in 2=
=2E6, we chose to accept older clients by default to not
break existing set=
ups=2E

By now, all supported releases do support the cookie based handshak=
e=2E So
switch to the secure default, and require users that still need to
=
support 2=2E5 and older clients to explicitly set allow-noncookie, or to
se=
t compat-mode to 2=2E5=2Ex or lower=2E

Refused clients will just see their=
 connection attempts time out=2E To
help admins figure out why, log refused=
 connection attempts at verb 3
instead of verb 7=2E The connect-freq-initia=
l limit prevents this from
flooding the log=2E

This only changes the behav=
iour of UDP servers=2E TCP servers do not use
the cookie based handshake, a=
nd still accept older clients=2E

Change-Id: Iaecddaa5e7a16e3058f77d8d9417c=
2caae468168
Signed-off-by: Steffan Karger <steffan@karger=2Eme>
Acked-by: A=
rne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit URL: https://gerrit=2Eopenv=
pn=2Enet/c/openvpn/+/2511
Message-Id: <20261230214133=2E9597-1-gert@greenie=
=2Emuc=2Ede>
URL: https://lore=2Ekernel=2Eorg/openvpn-devel/20261230214133=
=2E9597-1-gert@greenie=2Emuc=2Ede
Signed-off-by: Gert Doering <gert@greenie=
=2Emuc=2Ede>
---
M Changes=2Emd
M doc/man-sections/generic-options=2Erst
M =
doc/man-sections/tls-options=2Erst
M src/openvpn/mudp=2Ec
M src/openvpn/opt=
ions=2Ec
M src/openvpn/options=2Eh
6 files changed, 26 insertions(+), 5 del=
etions(-)


  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/chan=
ges/11/2511/3

diff --git a/Changes=2Emd b/Changes=2Emd
index a2f2a69=2E=2E=
627a7a4 100644
--- a/Changes=2Emd
+++ b/Changes=2Emd
@@ -57,6 +57,13 @@
   =
command sources `dns_vars_file`, you can remove that, the variable is no
  =
 longer set=2E
 
+* **`--tls-crypt-v2` now defaults to `force-cookie`**
+
+=
  UDP servers using `--tls-crypt-v2` no longer accept tls-crypt-v2 clients =
that
+  do not support the cookie based handshake, i=2Ee=2E OpenVPN 2=2E5 a=
nd older=2E Use
+  `--tls-crypt-v2 keyfile allow-noncookie` or `--compat-mo=
de 2=2E5=2E0` if you still
+  need to support such clients=2E
+
 ## Maintai=
ner-visible changes
 
 - The configure-time option `--enable-debug` is no l=
onger  available
diff --git a/doc/man-sections/generic-options=2Erst b/doc/=
man-sections/generic-options=2Erst
index 17e4372=2E=2Eadd4e68 100644
--- a/=
doc/man-sections/generic-options=2Erst
+++ b/doc/man-sections/generic-optio=
ns=2Erst
@@ -70,6 +70,8 @@
 
   - 2=2E5=2Ex or lower: ``--allow-compression=
 asym`` is automatically added
     to the configuration if no other compre=
ssion options are present=2E
+  - 2=2E5=2Ex or lower: ``allow-noncookie`` i=
s added to ``--tls-crypt-v2`` when
+    ``force-cookie`` is not explicitly =
set=2E
   - 2=2E4=2Ex or lower: The cipher in ``--cipher`` is appended to
 =
    ``--data-ciphers``=2E
   - 2=2E3=2Ex or lower: ``--data-ciphers-fallbac=
k`` is automatically added with
diff --git a/doc/man-sections/tls-options=
=2Erst b/doc/man-sections/tls-options=2Erst
index 3aa710c=2E=2Ed2eef26 1006=
44
--- a/doc/man-sections/tls-options=2Erst
+++ b/doc/man-sections/tls-opti=
ons=2Erst
@@ -551,8 +551,9 @@
   clients that support a cookie based statel=
ess three way handshake that
   avoids replay attacks and state exhaustion =
on the server side (OpenVPN
   2=2E6 and later)=2E The option :code:`allow-=
noncookie` explicitly allows
-  older tls-crypt-v2 clients=2E The default i=
s (currently)
-  :code:`allow-noncookie`=2E
+  older tls-crypt-v2 clients=
=2E The default is :code:`force-cookie` (since
+  OpenVPN 2=2E8, :code:`all=
ow-noncookie` before that), unless
+  ``--compat-mode`` is set to 2=2E5=2Ex=
 or lower=2E
 
 --tls-crypt-v2-verify cmd
   Run command ``cmd`` to verify =
the metadata of the client-specific
diff --git a/src/openvpn/mudp=2Ec b/src=
/openvpn/mudp=2Ec
index 783daf0=2E=2E4a1575a 100644
--- a/src/openvpn/mudp=
=2Ec
+++ b/src/openvpn/mudp=2Ec
@@ -193,13 +193,13 @@
         {
          =
   /* For tls-crypt-v2 we need to keep the state of the first packet
      =
        * to store the unwrapped key if the client doesn't support resendin=
g
-             * the wrapped key=2E Unless the user specifically disallowe=
d
-             * compatibility with such clients to avoid state exhaustion=
 */
+             * the wrapped key=2E To avoid state exhaustion, only do s=
o if the
+             * user explicitly allowed such clients */
          =
   if (tas->tls_wrap=2Eopt=2Eflags & CO_FORCE_TLSCRYPTV2_COOKIE)
          =
   {
                 struct gc_arena gc =3D gc_new();
                 con=
st char *peer =3D print_link_socket_actual(&m->top=2Ec2=2Efrom, &gc);
-    =
            msg(D_MULTI_DEBUG,
+                msg(D_MULTI_LOW,
          =
           "tls-crypt-v2 force-cookie is enabled, "
                     "i=
gnoring connection attempt from old client (%s)",
                     peer=
);
diff --git a/src/openvpn/options=2Ec b/src/openvpn/options=2Ec
index 01e=
48ff=2E=2Ea0b6f72 100644
--- a/src/openvpn/options=2Ec
+++ b/src/openvpn/op=
tions=2Ec
@@ -833,6 +833,8 @@
     o->ce=2Emssfix =3D 0;
     o->ce=2Emssfi=
x_default =3D true;
     o->ce=2Emssfix_encap =3D true;
+    o->ce=2Etls_cr=
ypt_v2_force_cookie =3D true;
+    o->ce=2Etls_crypt_v2_force_cookie_defaul=
t =3D true;
     o->route_default_table_id =3D NET_ROUTE_TABLE_DEFAULT;
   =
  o->route_delay_window =3D 30;
     o->resolve_retry_seconds =3D RESOLV_RE=
TRY_INFINITE;
@@ -2705,6 +2707,12 @@
         append_cipher_to_ncp_list(o, =
o->ciphername);
     }
 
+    /* Versions < 2=2E6=2E0 do not support the tl=
s-crypt-v2 cookie handshake */
+    if (o->ce=2Etls_crypt_v2_force_cookie_d=
efault && need_compatibility_before(o, 20600))
+    {
+        o->ce=2Etls_=
crypt_v2_force_cookie =3D false;
+    }
+
 #ifdef USE_COMP
     /* Compress=
ion is deprecated and we do not want to announce support for it
      * by =
default anymore, additionally DCO breaks with compression=2E
@@ -7597,10 +7=
605,12 @@
         if (p[2] && streq(p[2], "force-cookie"))
         {
    =
         options->ce=2Etls_crypt_v2_force_cookie =3D true;
+            opt=
ions->ce=2Etls_crypt_v2_force_cookie_default =3D false;
         }
        =
 else if (p[2] && streq(p[2], "allow-noncookie"))
         {
             o=
ptions->ce=2Etls_crypt_v2_force_cookie =3D false;
+            options->ce=
=2Etls_crypt_v2_force_cookie_default =3D false;
         }
         else if=
 (p[2])
         {
diff --git a/src/openvpn/options=2Eh b/src/openvpn/optio=
ns=2Eh
index 466b79b=2E=2E994d85f 100644
--- a/src/openvpn/options=2Eh
+++ =
b/src/openvpn/options=2Eh
@@ -179,6 +179,7 @@
 
     /* Allow only client t=
hat support resending the wrapped client key */
     bool tls_crypt_v2_forc=
e_cookie;
+    bool tls_crypt_v2_force_cookie_default; /* true if not expli=
citly set */
 };
 
 struct remote_entry

-- 
To view, visit https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2511?usp=3Demail
To unsubscribe, or for help w=
riting mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Dem=
ail

Gerrit-MessageType: newpatchset
Gerrit-Project: openvpn
Gerrit-Branch:=
 master
Gerrit-Change-Id: Iaecddaa5e7a16e3058f77d8d9417c2caae468168
Gerrit-=
Change-Number: 2511
Gerrit-PatchSet: 3
Gerrit-Owner: Steffan Karger <steffa=
n@karger=2Eme>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
G=
errit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-CC: ope=
nvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>

--i0+q/DUYkpU=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>uploaded patch set #3</strong> to the change originally created by Stef=
fan Karger=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2=
511?usp=3Demail">View Change</a></p><p>The following approvals got outdated=
 and were removed:
Code-Review+1 by R=C4=83zvan Cojocaru, Code-Review+2 by =
Arne Schwabe</p><pre class=3D"blocks" style=3D"font-family: monospace,monos=
pace; white-space: pre-wrap;">tls-crypt-v2: default to force-cookie<br><br>=
To support tls-crypt-v2 clients that can&#39;t resend their wrapped client<=
br>key, a UDP server has to create state for the first packet it receives<b=
r>from such a client=2E That enables state exhaustion attacks, which the<br=
>cookie based handshake was designed to prevent=2E When we introduced that<=
br>handshake in 2=2E6, we chose to accept older clients by default to not<b=
r>break existing setups=2E<br><br>By now, all supported releases do support=
 the cookie based handshake=2E So<br>switch to the secure default, and requ=
ire users that still need to<br>support 2=2E5 and older clients to explicit=
ly set allow-noncookie, or to<br>set compat-mode to 2=2E5=2Ex or lower=2E<b=
r><br>Refused clients will just see their connection attempts time out=2E T=
o<br>help admins figure out why, log refused connection attempts at verb 3<=
br>instead of verb 7=2E The connect-freq-initial limit prevents this from<b=
r>flooding the log=2E<br><br>This only changes the behaviour of UDP servers=
=2E TCP servers do not use<br>the cookie based handshake, and still accept =
older clients=2E<br><br>Change-Id: Iaecddaa5e7a16e3058f77d8d9417c2caae46816=
8<br>Signed-off-by: Steffan Karger &lt;steffan@karger=2Eme&gt;<br>Acked-by:=
 Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt;<br>Gerrit URL: https://ger=
rit=2Eopenvpn=2Enet/c/openvpn/+/2511<br>Message-Id: &lt;20261230214133=2E95=
97-1-gert@greenie=2Emuc=2Ede&gt;<br>URL: https://lore=2Ekernel=2Eorg/openvp=
n-devel/20261230214133=2E9597-1-gert@greenie=2Emuc=2Ede<br>Signed-off-by: G=
ert Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>---<br>M Changes=2Emd<br>M d=
oc/man-sections/generic-options=2Erst<br>M doc/man-sections/tls-options=2Er=
st<br>M src/openvpn/mudp=2Ec<br>M src/openvpn/options=2Ec<br>M src/openvpn/=
options=2Eh<br>6 files changed, 26 insertions(+), 5 deletions(-)<br><br></p=
re><pre class=3D"blocks" style=3D"font-family: monospace,monospace; white-s=
pace: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/c=
hanges/11/2511/3</pre><pre style=3D"font-family: monospace,monospace; white=
-space: pre-wrap;"><span>diff --git a/Changes=2Emd b/Changes=2Emd</span><br=
><span>index a2f2a69=2E=2E627a7a4 100644</span><br><span>--- a/Changes=2Emd=
</span><br><span>+++ b/Changes=2Emd</span><br><span>@@ -57,6 +57,13 @@</spa=
n><br><span>   command sources `dns_vars_file`, you can remove that, the va=
riable is no</span><br><span>   longer set=2E</span><br><span> </span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+* **`--tls-crypt-v2` now defaul=
ts to `force-cookie`**</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  UDP servers us=
ing `--tls-crypt-v2` no longer accept tls-crypt-v2 clients that</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+  do not support the cookie bas=
ed handshake, i=2Ee=2E OpenVPN 2=2E5 and older=2E Use</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+  `--tls-crypt-v2 keyfile allow-noncookie=
` or `--compat-mode 2=2E5=2E0` if you still</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+  need to support such clients=2E</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+</span><br><span> ## Maintainer-visib=
le changes</span><br><span> </span><br><span> - The configure-time option `=
--enable-debug` is no longer  available</span><br><span>diff --git a/doc/ma=
n-sections/generic-options=2Erst b/doc/man-sections/generic-options=2Erst</=
span><br><span>index 17e4372=2E=2Eadd4e68 100644</span><br><span>--- a/doc/=
man-sections/generic-options=2Erst</span><br><span>+++ b/doc/man-sections/g=
eneric-options=2Erst</span><br><span>@@ -70,6 +70,8 @@</span><br><span> </s=
pan><br><span>   - 2=2E5=2Ex or lower: ``--allow-compression asym`` is auto=
matically added</span><br><span>     to the configuration if no other compr=
ession options are present=2E</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+  - 2=2E5=2Ex or lower: ``allow-noncookie`` is added to ``--tls-c=
rypt-v2`` when</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    `=
`force-cookie`` is not explicitly set=2E</span><br><span>   - 2=2E4=2Ex or =
lower: The cipher in ``--cipher`` is appended to</span><br><span>     ``--d=
ata-ciphers``=2E</span><br><span>   - 2=2E3=2Ex or lower: ``--data-ciphers-=
fallback`` is automatically added with</span><br><span>diff --git a/doc/man=
-sections/tls-options=2Erst b/doc/man-sections/tls-options=2Erst</span><br>=
<span>index 3aa710c=2E=2Ed2eef26 100644</span><br><span>--- a/doc/man-secti=
ons/tls-options=2Erst</span><br><span>+++ b/doc/man-sections/tls-options=2E=
rst</span><br><span>@@ -551,8 +551,9 @@</span><br><span>   clients that sup=
port a cookie based stateless three way handshake that</span><br><span>   a=
voids replay attacks and state exhaustion on the server side (OpenVPN</span=
><br><span>   2=2E6 and later)=2E The option :code:`allow-noncookie` explic=
itly allows</span><br><span style=3D"color: hsl(0, 100%, 40%);">-  older tl=
s-crypt-v2 clients=2E The default is (currently)</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-  :code:`allow-noncookie`=2E</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+  older tls-crypt-v2 clients=2E The def=
ault is :code:`force-cookie` (since</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+  OpenVPN 2=2E8, :code:`allow-noncookie` before that), unle=
ss</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  ``--compat-mode=
`` is set to 2=2E5=2Ex or lower=2E</span><br><span> </span><br><span> --tls=
-crypt-v2-verify cmd</span><br><span>   Run command ``cmd`` to verify the m=
etadata of the client-specific</span><br><span>diff --git a/src/openvpn/mud=
p=2Ec b/src/openvpn/mudp=2Ec</span><br><span>index 783daf0=2E=2E4a1575a 100=
644</span><br><span>--- a/src/openvpn/mudp=2Ec</span><br><span>+++ b/src/op=
envpn/mudp=2Ec</span><br><span>@@ -193,13 +193,13 @@</span><br><span>      =
   {</span><br><span>             /* For tls-crypt-v2 we need to keep the s=
tate of the first packet</span><br><span>              * to store the unwra=
pped key if the client doesn&#39;t support resending</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-             * the wrapped key=2E Unless th=
e user specifically disallowed</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-             * compatibility with such clients to avoid state exha=
ustion */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+          =
   * the wrapped key=2E To avoid state exhaustion, only do so if the</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+             * user explic=
itly allowed such clients */</span><br><span>             if (tas-&gt;tls_w=
rap=2Eopt=2Eflags &amp; CO_FORCE_TLSCRYPTV2_COOKIE)</span><br><span>       =
      {</span><br><span>                 struct gc_arena gc =3D gc_new();</=
span><br><span>                 const char *peer =3D print_link_socket_actu=
al(&amp;m-&gt;top=2Ec2=2Efrom, &amp;gc);</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-                msg(D_MULTI_DEBUG,</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+                msg(D_MULTI_LOW,</span><b=
r><span>                     &quot;tls-crypt-v2 force-cookie is enabled, &q=
uot;</span><br><span>                     &quot;ignoring connection attempt=
 from old client (%s)&quot;,</span><br><span>                     peer);</s=
pan><br><span>diff --git a/src/openvpn/options=2Ec b/src/openvpn/options=2E=
c</span><br><span>index 01e48ff=2E=2Ea0b6f72 100644</span><br><span>--- a/s=
rc/openvpn/options=2Ec</span><br><span>+++ b/src/openvpn/options=2Ec</span>=
<br><span>@@ -833,6 +833,8 @@</span><br><span>     o-&gt;ce=2Emssfix =3D 0;=
</span><br><span>     o-&gt;ce=2Emssfix_default =3D true;</span><br><span> =
    o-&gt;ce=2Emssfix_encap =3D true;</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    o-&gt;ce=2Etls_crypt_v2_force_cookie =3D true;</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    o-&gt;ce=2Etls_crypt_v=
2_force_cookie_default =3D true;</span><br><span>     o-&gt;route_default_t=
able_id =3D NET_ROUTE_TABLE_DEFAULT;</span><br><span>     o-&gt;route_delay=
_window =3D 30;</span><br><span>     o-&gt;resolve_retry_seconds =3D RESOLV=
_RETRY_INFINITE;</span><br><span>@@ -2705,6 +2707,12 @@</span><br><span>   =
      append_cipher_to_ncp_list(o, o-&gt;ciphername);</span><br><span>     =
}</span><br><span> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    /* Versions &lt; 2=2E6=2E0 do not support the tls-crypt-v2 cookie hands=
hake */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (o-&g=
t;ce=2Etls_crypt_v2_force_cookie_default &amp;&amp; need_compatibility_befo=
re(o, 20600))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+        o-&gt;ce=2Et=
ls_crypt_v2_force_cookie =3D false;</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+</span><br><span> #ifdef USE_COMP</span><br><span>     /* Compression is =
deprecated and we do not want to announce support for it</span><br><span>  =
    * by default anymore, additionally DCO breaks with compression=2E</span=
><br><span>@@ -7597,10 +7605,12 @@</span><br><span>         if (p[2] &amp;&=
amp; streq(p[2], &quot;force-cookie&quot;))</span><br><span>         {</spa=
n><br><span>             options-&gt;ce=2Etls_crypt_v2_force_cookie =3D tru=
e;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            optio=
ns-&gt;ce=2Etls_crypt_v2_force_cookie_default =3D false;</span><br><span>  =
       }</span><br><span>         else if (p[2] &amp;&amp; streq(p[2], &quo=
t;allow-noncookie&quot;))</span><br><span>         {</span><br><span>      =
       options-&gt;ce=2Etls_crypt_v2_force_cookie =3D false;</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+            options-&gt;ce=2Etls_c=
rypt_v2_force_cookie_default =3D false;</span><br><span>         }</span><b=
r><span>         else if (p[2])</span><br><span>         {</span><br><span>=
diff --git a/src/openvpn/options=2Eh b/src/openvpn/options=2Eh</span><br><s=
pan>index 466b79b=2E=2E994d85f 100644</span><br><span>--- a/src/openvpn/opt=
ions=2Eh</span><br><span>+++ b/src/openvpn/options=2Eh</span><br><span>@@ -=
179,6 +179,7 @@</span><br><span> </span><br><span>     /* Allow only client=
 that support resending the wrapped client key */</span><br><span>     bool=
 tls_crypt_v2_force_cookie;</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    bool tls_crypt_v2_force_cookie_default; /* true if not explicit=
ly set */</span><br><span> };</span><br><span> </span><br><span> struct rem=
ote_entry</span><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2511?usp=3Demail">change 2511</a>=2E To unsubscribe,=
 or for help writing mail filters, visit <a href=3D"https://gerrit=2Eopenvp=
n=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D=
"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemt=
ype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https=
://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2511?usp=3Demail"/><meta itemprop=3D"=
name" content=3D"View Change"/></div></div>

<div style=3D"display:none"> G=
errit-MessageType: newpatchset </div>
<div style=3D"display:none"> Gerrit-P=
roject: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master <=
/div>
<div style=3D"display:none"> Gerrit-Change-Id: Iaecddaa5e7a16e3058f77=
d8d9417c2caae468168 </div>
<div style=3D"display:none"> Gerrit-Change-Numbe=
r: 2511 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 3 </div>
<div =
style=3D"display:none"> Gerrit-Owner: Steffan Karger &lt;steffan@karger=2Em=
e&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt=
;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-=
Reviewer: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div st=
yle=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Eso=
urceforge=2Enet&gt; </div>

</body></html>
--i0+q/DUYkpU=--


--===============1126286159914314170==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============1126286159914314170==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============1126286159914314170==--

