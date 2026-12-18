Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F026606A32D
	for <openvpn-devel@archiver.kernel.org>; Fri, 18 Dec 2026 14:12:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=nGQr8Iar;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=S2JB7a+e;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=ihZlDxFL;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=YmaOnAeS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xmjzwJDZ4NzkGj+dMP6h2bw9XPjkQr2rCPIi0bCpj10=; b=nGQr8Iar9x4HO/zyGbx1OnC10l
	hbHiAquaKL0JHeqprDgDLRZxj2O3h12/v7BvjPb9StXKD9EP3pvevBZ3DN6cXNSYGfq76s8iTwD2X
	cCS259ZdvqxgdDbDXUONOyFRb5p+Vlj40AqNUtLhks0aWUq5bayqWuuOEPFkueLRQcD4=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xeYgt-000000006JZ-0tod;
	Fri, 18 Dec 2026 14:12:11 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xeYgs-000000006JT-0HRe
 for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 14:12:10 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=cocFXzIy3Ch7eC5ZcTpNgI9I8xcTQ8HJE4rNuzbaw9Q=; b=S2JB7a+ej6Nm1mAoL+VUAFzLIA
 ukVYrXFn9mUxcRcCBDJbEfKNx1UFjYBBzxzjccBpqmw2dlC597JSZwJSWAw6gIQuYwPTe9XTy7cqM
 xCqbOOhxcx0jFsqW1mmHHu1ujNw1TWfdWWdPCv5TzuPNP8cYLRadERt06461ZSyhy4gA=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=cocFXzIy3Ch7eC5ZcTpNgI9I8xcTQ8HJE4rNuzbaw9Q=; b=ihZlDxFL8ENqqVBFlG4mep9Rr/
 YB0Z325FOV7wDVnhKL3n0EqDgoMVLSaWtIUdQ6Trx8M82XHiWXcc+jmF7YdIVMWIVlTvGTgXlvC0r
 8zLsBh8HtH6XbtFD24mrwOIs30KSPXTeL0DAy+V+FKzvd9bRl1X8w4/S6MCgP0vP/Jrc=;
Received: from mail-wr1-f52.google.com ([209.85.221.52])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xeYgr-0000000080K-1gat for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 14:12:10 +0000
Received: by mail-wr1-f52.google.com with SMTP id
 ffacd0b85a97d-4cf418d85bbso1310865f8f.2
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 18 Dec 2026 06:12:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797603123; x=1798207923; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=cocFXzIy3Ch7eC5ZcTpNgI9I8xcTQ8HJE4rNuzbaw9Q=;
 b=YmaOnAeSDDLqfWokPnt3yBO9xR6b0/n4INbvyswF1ze9j16WqPKExSyoRsWKmio1El
 E1UJvHdGQw7cW0Xn+lnjJFpmGOh4D4y9kSFmpu0xgmJCWVOdTybKSrcQ+uPBIc5s4Hw2
 5EVWNcqNpqfImVioB4DXCLqzUb6b7UgbLE6MUPgNj8sfsGd+YiFiHyJ3Rsw0e9Q+v7/B
 ORtm7hpDc0hAMzecvus/Lwy+1ab5qtYx04Vjz9zCfLbbnsuKAb0o5wr4sdXhh/rOgriF
 q2qzz+w77zhrvZff0gX896jyv1jgkneyVXgBLStyeRctxg3O+9Oo8+jYasGAwvpaVkGC
 6QTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797603123; x=1798207923;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=cocFXzIy3Ch7eC5ZcTpNgI9I8xcTQ8HJE4rNuzbaw9Q=;
 b=ftIOgMsNe/H2pdSVaWK+0sSkotbA4k8iU0xGLMJjvIS3fMsXcOWbbMoiyIQH3fCl6V
 Ymr8tKZlZNejXujn27GWrg/I9uxEB9KhpX5YBeNJQEnE+rX88NAp27ixMtEfmE4dnoM9
 2KF0gGR+pabn2ooktAFa5dMrCR28m318W66BruVuMJM5DN4tnxBw2QU6uDfgJx6NkdH5
 VF98mUaDGWZgE3RDYmBiLpOk/IjhhpmgOvGUydGhmEBZ5ysduFIgQ+MZd0Q2tNTvAPrr
 9MSbmotIxpgUjvZsVxPgbOC+T+sVQGO+49BSj28Q3y68jYUVaQwSsWrj4kH6+LV3gnA1
 dpFg==
X-Forwarded-Encrypted: i=1;
 AL+hErFitY6VpMxxo8zX6MgSE9MIcsa40zFTvPs0h9yOhAf2Hy0T7kjQkSDuWZAyiuorIpyCnE3oSN7HZiwQcHVK@lists.sourceforge.net
X-Gm-Message-State: AB4q+uGL+8PW9KEM4Cap9naIXwkQ1rVS4IoJ3/OUXX/U2RU0KZ4Fbmsr
 /4GNMAO3H0PRJQFDEB4NqTJjlajf/2hnYlQSODOcUgYg5iM+l/svn7FGQlNtNY/Jfw4ezjuLHDY
 2p2Bms1UzxbgNPDJN7M6oBJIKxdlAzc2ljAkaKRMevWEvBwrSJVfV3lO6ACI9+BdX2EGY834pyW
 xM5DKNMw==
X-Gm-Gg: AZFdTZehyN4vSvR6F/Dun2x1SS5OKluII/qBBUQOSA1EJ9GOCDUmU1sBf9IPvnTb07s
 5N2UijAZzkC5ZgbUO5Z+lGM2ezIo+6JRA4y4Eol/gNGkv8WtQQ1FvDs8xMlfP7IAMt8vlz7j0CU
 9UFXe0fHeeu7HlSSeC2XD3OYXGgGgzowmPjv9ou+WIArD8Xr/gi7IbloMup1L99N7yIqjdA03MM
 m8mh++zNpLDYkircaub4/SKrOKRxMhyX9UtipVst7i5xusBsJqfVPgUxFjIGRMZ+MPdUOmKDzRs
 ozaNdDxU/OsA2cIyhaW6NW4clbu3EsA1JMPj6TwqRwp1SsVJwHnmL8112L/v2nQjgFfPQ6L6AkH
 6ECTLSaEsdDVukEQHa6+TTdBTqX+guOh+9dz6w/FsSVKsKjJgT6mp0wyd7BoAJZq3OXx4FjrnQq
 phsQeMfu9QaRs4XWybsM2jEI3dNrQjAkhxkd1QQVnPJLLsGUD8TCAEtMir9zuUkh2Cdk/I1LgwI
 Qlu9DhsQL0asWI7kw6caLblz8WgMeI45zNOZymmGMXMx1IFXr5M/viv5+mpBwEg/Lde///qAzgK
 YO63WVQVrVigbihm1DvnhepzNPMvD89bvmF+Y2AuFUcMwFX6hgAPtajGKbbB1UlKutMxMjA8tbj
 C4HmvkBfMl7MLmu2jyiS+3IuQFhKapvwUOc0dizAzjTjsYeU8v7pecdMe3gH2guMJQr0QDtV3wO
 KOoZUTQEYEewvz3IUpOPKO8YFMUWyCupHyfvpikA==
X-Received: by 2002:a05:600c:5252:b0:4bd:83e3:2db4 with SMTP id
 5b1f17b1804b1-4bda5f5c76cmr40133875e9.18.1797603122572; 
 Fri, 18 Dec 2026 06:12:02 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8977c55dsm288940445e9.3.2026.12.18.06.12.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 06:12:02 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 18 Dec 2026 14:12:01 +0000
To: Max Fillinger <max@max-fillinger.net>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: merged
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I96aa3a680b3acdf53b28ee379a99570329650e35
X-Gerrit-Change-Number: 2442
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2442?usp=email>
X-Gerrit-Commit: 16111c423adba386a550d3f791d784c8da8fb8ef
In-Reply-To: <gerrit.1797424618000.I96aa3a680b3acdf53b28ee379a99570329650e35@gerrit.openvpn.net>
References: <gerrit.1797424618000.I96aa3a680b3acdf53b28ee379a99570329650e35@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3NDI0NjE4MDAwLkk5NmFhM2E2ODBiM2FjZGY1M2IyOGVlMzc5YTk5NTcwMzI5NjUwZTM1QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <0d27f9b4b28cb7e42ae830eb9793109dacf42879-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xeYgr-0000000080K-1gat
Subject: [Openvpn-devel] [S] Change in openvpn[master]: Fix --show-tls
 output with Mbed TLS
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
Reply-To: gert@greenie.muc.de, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, max@max-fillinger.net
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============2442579462362628794=="
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2442579462362628794==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="X0QKfFPg+yo="; charset=UTF-8

--X0QKfFPg+yo=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has submitted this change=2E ( https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2442?usp=3Demail )

Change subject: Fix --show-tls output with =
Mbed TLS
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

Fix =
--show-tls output with Mbed TLS

Change-Id: I96aa3a680b3acdf53b28ee379a9957=
0329650e35
Signed-off-by: Max Fillinger <maximilian=2Efillinger@sentyron=2E=
com>
Acked-by: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit URL: https:=
//gerrit=2Eopenvpn=2Enet/c/openvpn/+/2442
Message-Id: <20261218135502=2E233=
56-1-gert@greenie=2Emuc=2Ede>
URL: https://lore=2Ekernel=2Eorg/openvpn-deve=
l/20261218135502=2E23356-1-gert@greenie=2Emuc=2Ede
Signed-off-by: Gert Doer=
ing <gert@greenie=2Emuc=2Ede>
---
M src/openvpn/ssl_mbedtls=2Ec
1 file chan=
ged, 23 insertions(+), 8 deletions(-)




diff --git a/src/openvpn/ssl_mbed=
tls=2Ec b/src/openvpn/ssl_mbedtls=2Ec
index dbc1b9d=2E=2Eb679fb7 100644
---=
 a/src/openvpn/ssl_mbedtls=2Ec
+++ b/src/openvpn/ssl_mbedtls=2Ec
@@ -1204,1=
1 +1204,6 @@
 void
 show_available_tls_ciphers_list(const char *cipher_list=
, const char *tls_cert_profile, bool tls13)
 {
-    if (tls13)
-    {
-    =
    /* mbed TLS has no TLS 1=2E3 support currently */
-        return;
-   =
 }
     struct tls_root_ctx tls_ctx;
     const int *ciphers =3D mbedtls_ss=
l_list_ciphersuites();
 
@@ -1221,10 +1216,30 @@
         ciphers =3D tls_c=
tx=2Eallowed_ciphers;
     }
 
-    while (*ciphers !=3D 0)
+    const char=
 *tls13_prefix =3D "TLS1-3";
+    if (tls13)
     {
-        printf("%s\n",=
 mbedtls_ssl_get_ciphersuite_name(*ciphers));
-        ciphers++;
+        =
while (*ciphers !=3D 0)
+        {
+            const char *ciphersuite_nam=
e =3D mbedtls_ssl_get_ciphersuite_name(*ciphers);
+            if (strncmp(=
ciphersuite_name, tls13_prefix, strlen(tls13_prefix)) =3D=3D 0)
+          =
  {
+                printf("%s\n", ciphersuite_name);
+            }
+    =
        ciphers++;
+        }
+    }
+    else
+    {
+        while (*ciph=
ers !=3D 0)
+        {
+            const char *ciphersuite_name =3D mbedtl=
s_ssl_get_ciphersuite_name(*ciphers);
+            if (strncmp(ciphersuite_=
name, tls13_prefix, strlen(tls13_prefix)) !=3D 0)
+            {
+         =
       printf("%s\n", ciphersuite_name);
+            }
+            cipher=
s++;
+        }
     }
     tls_ctx_free(&tls_ctx);
 }

-- 
To view, visit =
https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2442?usp=3Demail
To unsubscribe,=
 or for help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/set=
tings?usp=3Demail

Gerrit-MessageType: merged
Gerrit-Project: openvpn
Gerri=
t-Branch: master
Gerrit-Change-Id: I96aa3a680b3acdf53b28ee379a99570329650e3=
5
Gerrit-Change-Number: 2442
Gerrit-PatchSet: 2
Gerrit-Owner: Max Fillinger=
 <max@max-fillinger=2Enet>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2=
549=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Ene=
t>

--X0QKfFPg+yo=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>submitted</strong> this change=2E</p><p><a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2442?usp=3Demail">View Change</a></p><div style=3D"w=
hite-space:pre-wrap"></div><pre class=3D"blocks" style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;">Fix --show-tls output with Mbed TL=
S<br><br>Change-Id: I96aa3a680b3acdf53b28ee379a99570329650e35<br>Signed-off=
-by: Max Fillinger &lt;maximilian=2Efillinger@sentyron=2Ecom&gt;<br>Acked-b=
y: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt;<br>Gerrit URL: https://g=
errit=2Eopenvpn=2Enet/c/openvpn/+/2442<br>Message-Id: &lt;20261218135502=2E=
23356-1-gert@greenie=2Emuc=2Ede&gt;<br>URL: https://lore=2Ekernel=2Eorg/ope=
nvpn-devel/20261218135502=2E23356-1-gert@greenie=2Emuc=2Ede<br>Signed-off-b=
y: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>---<br>M src/openvpn/ssl=
_mbedtls=2Ec<br>1 file changed, 23 insertions(+), 8 deletions(-)<br><br></p=
re>
<pre style=3D"font-family: monospace,monospace; white-space: pre-wrap;"=
><span>diff --git a/src/openvpn/ssl_mbedtls=2Ec b/src/openvpn/ssl_mbedtls=
=2Ec</span><br><span>index dbc1b9d=2E=2Eb679fb7 100644</span><br><span>--- =
a/src/openvpn/ssl_mbedtls=2Ec</span><br><span>+++ b/src/openvpn/ssl_mbedtls=
=2Ec</span><br><span>@@ -1204,11 +1204,6 @@</span><br><span> void</span><br=
><span> show_available_tls_ciphers_list(const char *cipher_list, const char=
 *tls_cert_profile, bool tls13)</span><br><span> {</span><br><span style=3D=
"color: hsl(0, 100%, 40%);">-    if (tls13)</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-    {</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-        /* mbed TLS has no TLS 1=2E3 support currently */</span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-        return;</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-    }</span><br><span>     struct tls_r=
oot_ctx tls_ctx;</span><br><span>     const int *ciphers =3D mbedtls_ssl_li=
st_ciphersuites();</span><br><span> </span><br><span>@@ -1221,10 +1216,30 @=
@</span><br><span>         ciphers =3D tls_ctx=2Eallowed_ciphers;</span><br=
><span>     }</span><br><span> </span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-    while (*ciphers !=3D 0)</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    const char *tls13_prefix =3D &quot;TLS1-3&quot;;</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (tls13)</span><br=
><span>     {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        =
printf(&quot;%s\n&quot;, mbedtls_ssl_get_ciphersuite_name(*ciphers));</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-        ciphers++;</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+        while (*ciphers !=3D=
 0)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        {</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+            const char *ci=
phersuite_name =3D mbedtls_ssl_get_ciphersuite_name(*ciphers);</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+            if (strncmp(ciphersu=
ite_name, tls13_prefix, strlen(tls13_prefix)) =3D=3D 0)</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+            {</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+                printf(&quot;%s\n&quot;, ciph=
ersuite_name);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
       }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+           =
 ciphers++;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    else</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+        while (*ciphers !=3D 0)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+            const char *ciphersuite_name =3D mbedtl=
s_ssl_get_ciphersuite_name(*ciphers);</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+            if (strncmp(ciphersuite_name, tls13_prefix, s=
trlen(tls13_prefix)) !=3D 0)</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+            {</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+                printf(&quot;%s\n&quot;, ciphersuite_name);</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+            }</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+            ciphers++;</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span>     }</s=
pan><br><span>     tls_ctx_free(&amp;tls_ctx);</span><br><span> }</span><br=
></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvp=
n/+/2442?usp=3Demail">change 2442</a>=2E To unsubscribe, or for help writin=
g mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?us=
p=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eor=
g/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://schem=
a=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2442?usp=3Demail"/><meta itemprop=3D"name" content=3D"Vi=
ew Change"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: =
merged </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<=
div style=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"disp=
lay:none"> Gerrit-Change-Id: I96aa3a680b3acdf53b28ee379a99570329650e35 </di=
v>
<div style=3D"display:none"> Gerrit-Change-Number: 2442 </div>
<div styl=
e=3D"display:none"> Gerrit-PatchSet: 2 </div>
<div style=3D"display:none"> =
Gerrit-Owner: Max Fillinger &lt;max@max-fillinger=2Enet&gt; </div>
<div sty=
le=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=
=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt=
;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>

</body></html>
--X0QKfFPg+yo=--


--===============2442579462362628794==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============2442579462362628794==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============2442579462362628794==--

