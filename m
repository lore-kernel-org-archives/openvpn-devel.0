Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 845DD606A31C
	for <openvpn-devel@archiver.kernel.org>; Sun, 29 Nov 2026 14:56:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Z1ohQPPo;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=X4WF6ceL;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=R6lfCttf;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=C3ej8MgZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=8Qee8moaJY2tyiB5U15QxlArPEPdIf3gWI5bWz7+YYU=; b=Z1ohQPPou9LEbWLhyDC4sdRlZ2
	sHfsFry8omAnxmRxal9ouyAg3QD01fbg136ApQiHzGZ1uzG21r9DV6DzJPWCwC7wCKThKkxj20WHV
	bdvQaw2FKqL+yxllT4cS6tvpRGy5oTERzPkwYSsWpvA2VBUd7kt9x7RApYg0jlZeL2G4=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xXgKe-000000007pl-18Ms;
	Sun, 29 Nov 2026 14:56:48 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xXgKc-000000007pS-0lQg
 for openvpn-devel@lists.sourceforge.net;
 Sun, 29 Nov 2026 14:56:46 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=2EhvVwgraF6K9l6yyRzy//OhNjYLQDcidt5t2Mk3cQw=; b=X4WF6ceLJIHk/j8Vmng3vNFlZF
 bs6G1H4FGeIFDfCVKb/HPUH7kh25/obBhlCJfHjk1VZqDm/hOYj9PSTb3nnRPa4bZ6jXrs8u/HXdw
 fvRg3lxTbmRB1csKvpyZLKGInUcJeTg9GGik4s95GUMwr4k/4R/4v/hdLYZCj4W2mOXM=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=2EhvVwgraF6K9l6yyRzy//OhNjYLQDcidt5t2Mk3cQw=; b=R6lfCttfzZZ8rypw1mRwEVZigT
 RbtUxH2xwDVBUd/Sh6i5E47BN6xXndCENHdo0Ca9KrbGY7d4EWLol5EMFQW8oOD/lWJi93Mvjv2P9
 A704HHmTW/I6rWYN6auxCbLMZxK0fRZbIrN1oUVB2i7f/rZ+V7xx3E+S17OyLZDvTUys=;
Received: from mail-wm1-f50.google.com ([209.85.128.50])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xXgKa-000000001av-2TnB for openvpn-devel@lists.sourceforge.net;
 Sun, 29 Nov 2026 14:56:46 +0000
Received: by mail-wm1-f50.google.com with SMTP id
 5b1f17b1804b1-4bb6886d30aso91741685e9.3
 for <openvpn-devel@lists.sourceforge.net>;
 Sun, 29 Nov 2026 06:56:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1795964198; x=1796568998; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=2EhvVwgraF6K9l6yyRzy//OhNjYLQDcidt5t2Mk3cQw=;
 b=C3ej8MgZcLJ6mweOn3b/RNH9EJfjBluZXUS6SJrz8spZhlYMPromuEo6x+8N2Ikvi7
 tjfz0Bb1TsUxSSWLGeXC9r2dVBUFsQ2N/gihcCd4gt0L3QPOpS/T6U5/eNtbjUD+93zj
 zLTA1R6oBXd7TCid0dSbuJPpR+U9jVMzAWRtOFCVjPDPzVYy5IBEMglfu1A4AfJD2GpX
 P9JmOir6ah/pymxAnJq0hVBVIXgb8G0UWU5TuxMchWZLe87+2we27nPqSdSjOqhE+3YS
 +EjhlgqdNBhLEFBj/eLiVHLunIoEEkadg2ozj80eMrkrmGbAz1rNk24hmMyASpCWkIq5
 SGKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795964198; x=1796568998;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=2EhvVwgraF6K9l6yyRzy//OhNjYLQDcidt5t2Mk3cQw=;
 b=ktc4MHwC6Q3uGn8N3jqVqF0mqb74DyGKcwi7o2/QJaaYYq8tAPy0LARfNx1oaQANOq
 1D83LxQ0EwWKG/MxZiQI2jHfJEvdrGl+Om39+IgsVsVqgAGo9yJm6YcIQw4G4X3nYE5r
 ABe/ppc8jGJTOccruZ2DmHZOPZuNuanPDNg7wRD2J17z5f4BxFYJmTQZ1rRhkm40rBEf
 abmfCGgmAJ7xPuK5XXO/pCJemGJOJV8rb11RZVZzplt/xq+UAoOk8JQ1wDVckKgQYs2O
 kX/JEN0TQGhhXyRp7JYzQOM4gjD5FLcG89KWi9051nbCXlciizIx1IL69cTu4Cy4cEIx
 sSNw==
X-Gm-Message-State: APuU4Z8pS5qF6dTPaHMJle8v0FZCcMETl6POsnGFf56rs/ykov7ZvMlz
 gTIXag7idcDQY/9Pnesdnd5Mvb/8kwavOCX5ySI1cE0/nDsiTX//c/s54OOLwupVDukqnYNHeq3
 hgdFUlgST/zAnwwnbNI1Yws5wTMLpzSSTxbcsEy6CUEcHAyLWtmoAF7XXLbpxIZMUrNkliXFX/B
 O4qEl+qg==
X-Gm-Gg: AZFdTZde5aUUjeAxChVByHuEhUHGQqF07AAEx2uyNb0xmjSBr3gzEsA5tZzlm6n1q1Q
 y92jpOydJXJKc4+C5+UhecO9omLJHhAn1Hm7wifUYs1R6IEYIrD7Bsk6RrtgwW1564knfvI0ws5
 lPncAf3LefAkFYPyuwhxN4quUORqjpX/VWqaPppfJqjSJKFLJI+U3/NHpSUWz9v0ymq0n9NOVff
 vWRO51xrsE8aEsqWBe5KUa4VhH6uf0YCELiBgKiXAAMVyhQ7RaKiB1lFmnSv1xjRjoWGh3TZiO7
 B28WmyVX/eBTasMG1X0r4vJA5yDa+rys/IG/POdrDdoTKqQ4SzjBKuriwyCdaJyNiFwjeO9xmxQ
 g7pfyRojaMGdJ4PvyMnBWrXOh+Oqb5XqQmICTpX/RDFcWmjO93yL4l0ZQ2C948Zcq22fiLVFLuT
 Qjr4UMDV3WHUH+mbielHOIrgGFwb5g4TvXOhqKyWFkGhXXVr/wGlPPu821IRVFTzbweV4Yzz1+n
 2ebUGCV4PG6/Bamxp6J4uXdBSr+b8w0/AFSf+OAwYEcz3uCwqm38dHYJJOSKOKy3mPqmYncF+D9
 IagfHAwllrZmXTylpxiz917qkyw8zmkixZsQ78vqM8k3mv24cHgK+qS7445F9dHMJeIEGLU1oaI
 SNPg/womDISl3h/UW32elwEkSjwcUjqNFjNW94SU8unissfNIly27Qm49P5mwnEb1WaVLZi1u0F
 2nU5h6Sp8GEp2QGcI=
X-Received: by 2002:a05:600c:19d0:b0:4bb:ac6c:de67 with SMTP id
 5b1f17b1804b1-4bbac6ce1aemr228264675e9.14.1795964197718; 
 Sun, 29 Nov 2026 06:56:37 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb906d6a13sm507796055e9.3.2026.11.29.06.56.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 06:56:37 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sun, 29 Nov 2026 14:56:37 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I459bcd0193347698b274b0d79b8f187289d4589b
X-Gerrit-Change-Number: 2369
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2369?usp=email>
X-Gerrit-Commit: 276959f7d64e8f8e3fbaef4dacbfd2aeb9bb9524
References: <gerrit.1795964195000.I459bcd0193347698b274b0d79b8f187289d4589b@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk1OTY0MTk1MDAwLkk0NTliY2QwMTkzMzQ3Njk4YjI3NGIwZDc5YjhmMTg3Mjg5ZDQ1ODliQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <5d26d028fbe0ba865092602f9cc0c481a6bd7a40-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xXgKa-000000001av-2TnB
Subject: [Openvpn-devel] [S] Change in openvpn[master]: mroute: remove
 leftovers of the PF removal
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
Content-Type: multipart/mixed; boundary="===============7467474145211542032=="
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7467474145211542032==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="JdLoJytWbiE="; charset=UTF-8

--JdLoJytWbiE=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2369?usp=3Demail

to review the following change=2E
=


Change subject: mroute: remove leftovers of the PF removal
=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

mroute: remove leftovers =
of the PF removal

Commit 1308ccec ("Remove support for PF (Packet Filter)"=
) removed the
last users of the MROUTE_SEC_* flags, the code setting MR_ARP=
 and all
callers passing MAPF_SHOW_ARP=2E Drop them and the "ARP/" branch i=
n
mroute_addr_print_ex() that could no longer be reached=2E

Change-Id: I45=
9bcd0193347698b274b0d79b8f187289d4589b
Signed-off-by: Razvan Cojocaru <razv=
anc@mailbox=2Eorg>
---
M src/openvpn/mroute=2Ec
M src/openvpn/mroute=2Eh
2 =
files changed, 0 insertions(+), 15 deletions(-)



  git pull ssh://gerrit=
=2Eopenvpn=2Enet:29418/openvpn refs/changes/69/2369/1

diff --git a/src/ope=
nvpn/mroute=2Ec b/src/openvpn/mroute=2Ec
index 261d25a=2E=2Ef102071 100644
=
--- a/src/openvpn/mroute=2Ec
+++ b/src/openvpn/mroute=2Ec
@@ -392,10 +392,6=
 @@
 
             case MR_ADDR_IPV4:
             {
-                if ((=
flags & MAPF_SHOW_ARP) && (maddr=2Etype & MR_ARP))
-                {
-    =
                buf_printf(&out, "ARP/");
-                }
              =
   if (maddr=2Etype & MR_WITH_PROTO)
                 {
                   =
  buf_printf(&out, "%s:", proto2ascii(maddr=2Eproto, AF_INET, false));
diff=
 --git a/src/openvpn/mroute=2Eh b/src/openvpn/mroute=2Eh
index 9d61b22=2E=
=2E802c04b 100644
--- a/src/openvpn/mroute=2Eh
+++ b/src/openvpn/mroute=2Eh=

@@ -40,13 +40,6 @@
 #define MROUTE_EXTRACT_MCAST     (1 << 2)
 #define MRO=
UTE_EXTRACT_IGMP      (1 << 3)
 
-#define MROUTE_SEC_EXTRACT_SUCCEEDED (1 <=
< (0 + MROUTE_SEC_SHIFT))
-#define MROUTE_SEC_EXTRACT_BCAST     (1 << (1 + =
MROUTE_SEC_SHIFT))
-#define MROUTE_SEC_EXTRACT_MCAST     (1 << (2 + MROUTE_=
SEC_SHIFT))
-#define MROUTE_SEC_EXTRACT_IGMP      (1 << (3 + MROUTE_SEC_SHI=
FT))
-
-#define MROUTE_SEC_SHIFT 4
-
 /*
  * Choose the largest address pos=
sible with
  * any of our supported types, which is IPv6
@@ -69,9 +62,6 @@
=
 /* Address type mask indicating that netbits is part of address */
 #defin=
e MR_WITH_NETBITS 8
 
-/* Indicates than IPv4 addr was extracted from ARP p=
acket */
-#define MR_ARP 16
-
 /* Address type mask indicating that proto #=
 is part of address */
 #define MR_WITH_PROTO 32
 
@@ -154,7 +144,6 @@
 
 #=
define MAPF_SUBNET            (1 << 0)
 #define MAPF_IA_EMPTY_IF_UNDEF (1 <=
< 1)
-#define MAPF_SHOW_ARP          (1 << 2)
 #define MAPF_SHOW_FAMILY    =
   (1 << 3)
 const char *mroute_addr_print_ex(const struct mroute_addr *ma,=
 const unsigned int flags,
                                  struct gc_aren=
a *gc);

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2369=
?usp=3Demail
To unsubscribe, or for help writing mail filters, visit https:=
//gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: newchang=
e
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I459bcd01=
93347698b274b0d79b8f187289d4589b
Gerrit-Change-Number: 2369
Gerrit-PatchSet=
: 1
Gerrit-Owner: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Revie=
wer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <op=
envpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne=
-openvpn@rfc2549=2Eorg>

--JdLoJytWbiE=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>R=C4=83zvan Cojocaru would li=
ke Arne Schwabe to <strong>review</strong> this change=2E
</p><p><a href=3D=
"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2369?usp=3Demail">View Change</=
a></p><pre class=3D"blocks" style=3D"font-family: monospace,monospace; whit=
e-space: pre-wrap;">mroute: remove leftovers of the PF removal<br><br>Commi=
t 1308ccec (&quot;Remove support for PF (Packet Filter)&quot;) removed the<=
br>last users of the MROUTE_SEC_* flags, the code setting MR_ARP and all<br=
>callers passing MAPF_SHOW_ARP=2E Drop them and the &quot;ARP/&quot; branch=
 in<br>mroute_addr_print_ex() that could no longer be reached=2E<br><br>Cha=
nge-Id: I459bcd0193347698b274b0d79b8f187289d4589b<br>Signed-off-by: Razvan =
Cojocaru &lt;razvanc@mailbox=2Eorg&gt;<br>---<br>M src/openvpn/mroute=2Ec<b=
r>M src/openvpn/mroute=2Eh<br>2 files changed, 0 insertions(+), 15 deletion=
s(-)<br><br></pre><pre class=3D"blocks" style=3D"font-family: monospace,mon=
ospace; white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418=
/openvpn refs/changes/69/2369/1</pre><pre style=3D"font-family: monospace,m=
onospace; white-space: pre-wrap;"><span>diff --git a/src/openvpn/mroute=2Ec=
 b/src/openvpn/mroute=2Ec</span><br><span>index 261d25a=2E=2Ef102071 100644=
</span><br><span>--- a/src/openvpn/mroute=2Ec</span><br><span>+++ b/src/ope=
nvpn/mroute=2Ec</span><br><span>@@ -392,10 +392,6 @@</span><br><span> </spa=
n><br><span>             case MR_ADDR_IPV4:</span><br><span>             {<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-                if ((f=
lags &amp; MAPF_SHOW_ARP) &amp;&amp; (maddr=2Etype &amp; MR_ARP))</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-                {</span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-                    buf_printf(&amp=
;out, &quot;ARP/&quot;);</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-                }</span><br><span>                 if (maddr=2Etype &amp=
; MR_WITH_PROTO)</span><br><span>                 {</span><br><span>       =
              buf_printf(&amp;out, &quot;%s:&quot;, proto2ascii(maddr=2Epro=
to, AF_INET, false));</span><br><span>diff --git a/src/openvpn/mroute=2Eh b=
/src/openvpn/mroute=2Eh</span><br><span>index 9d61b22=2E=2E802c04b 100644</=
span><br><span>--- a/src/openvpn/mroute=2Eh</span><br><span>+++ b/src/openv=
pn/mroute=2Eh</span><br><span>@@ -40,13 +40,6 @@</span><br><span> #define M=
ROUTE_EXTRACT_MCAST     (1 &lt;&lt; 2)</span><br><span> #define MROUTE_EXTR=
ACT_IGMP      (1 &lt;&lt; 3)</span><br><span> </span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-#define MROUTE_SEC_EXTRACT_SUCCEEDED (1 &lt;&lt; (=
0 + MROUTE_SEC_SHIFT))</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-#define MROUTE_SEC_EXTRACT_BCAST     (1 &lt;&lt; (1 + MROUTE_SEC_SHIFT))</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-#define MROUTE_SEC_EXTR=
ACT_MCAST     (1 &lt;&lt; (2 + MROUTE_SEC_SHIFT))</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-#define MROUTE_SEC_EXTRACT_IGMP      (1 &lt;&lt=
; (3 + MROUTE_SEC_SHIFT))</span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#define MROUTE_SE=
C_SHIFT 4</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><=
span> /*</span><br><span>  * Choose the largest address possible with</span=
><br><span>  * any of our supported types, which is IPv6</span><br><span>@@=
 -69,9 +62,6 @@</span><br><span> /* Address type mask indicating that netbi=
ts is part of address */</span><br><span> #define MR_WITH_NETBITS 8</span><=
br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-/* Indicate=
s than IPv4 addr was extracted from ARP packet */</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-#define MR_ARP 16</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-</span><br><span> /* Address type mask indicating t=
hat proto # is part of address */</span><br><span> #define MR_WITH_PROTO 32=
</span><br><span> </span><br><span>@@ -154,7 +144,6 @@</span><br><span> </s=
pan><br><span> #define MAPF_SUBNET            (1 &lt;&lt; 0)</span><br><spa=
n> #define MAPF_IA_EMPTY_IF_UNDEF (1 &lt;&lt; 1)</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-#define MAPF_SHOW_ARP          (1 &lt;&lt; 2)</s=
pan><br><span> #define MAPF_SHOW_FAMILY       (1 &lt;&lt; 3)</span><br><spa=
n> const char *mroute_addr_print_ex(const struct mroute_addr *ma, const uns=
igned int flags,</span><br><span>                                  struct g=
c_arena *gc);</span><br></pre><p>To view, visit <a href=3D"https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2369?usp=3Demail">change 2369</a>=2E To unsubs=
cribe, or for help writing mail filters, visit <a href=3D"https://gerrit=2E=
openvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemt=
ype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action"=
 itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D=
"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2369?usp=3Demail"/><meta itempr=
op=3D"name" content=3D"View Change"/></div></div>

<div style=3D"display:no=
ne"> Gerrit-MessageType: newchange </div>
<div style=3D"display:none"> Gerr=
it-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: mast=
er </div>
<div style=3D"display:none"> Gerrit-Change-Id: I459bcd0193347698b=
274b0d79b8f187289d4589b </div>
<div style=3D"display:none"> Gerrit-Change-N=
umber: 2369 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 1 </div>
<=
div style=3D"display:none"> Gerrit-Owner: R=C4=83zvan Cojocaru &lt;razvanc@=
mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne=
 Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:no=
ne"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&g=
t; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;a=
rne-openvpn@rfc2549=2Eorg&gt; </div>

</body></html>
--JdLoJytWbiE=--


--===============7467474145211542032==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============7467474145211542032==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============7467474145211542032==--

