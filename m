Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40519606A321
	for <openvpn-devel@archiver.kernel.org>; Wed, 16 Dec 2026 12:37:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=C2RukOmX;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=GbI8dDAI;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=La1BmfVb;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=K7yiLe+W
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=85DcZKFyWm/flATygPdSXMiCxiUwQpxlBVbT/H525D0=; b=C2RukOmXDFqDHZyLf6bAvfAA0O
	Ok/N04xtDhi6GjlLTbQK4Gm8BdgE2qRuwuYazKRUVvbUlYa3ghpGAyHXZC/P0xjPYWpe0oSygxjiX
	mR6dwARVGjd4c8sFSA2qJ9gBFFChrpfCTyL0WIdZl2SrrQ0tNaprvUiKUsQM49r6PseI=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xdoG9-000000001No-2gMS;
	Wed, 16 Dec 2026 12:37:29 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xdoFs-000000001NW-1TIQ
 for openvpn-devel@lists.sourceforge.net;
 Wed, 16 Dec 2026 12:37:12 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=SNBPaJlUhltoawDrx5BP9z2J+7kyP9oZpAoRjYFhFUA=; b=GbI8dDAIG0aS5MhwQdcxwtS3XF
 6zNvDZ9F0ZSYHskknE603cE/R7XKlBtWy4zBx1iiahDrrPiuMXvW6Zg9Ay6SRMsKbR5v7hT26jLRG
 GPopiuGolXumSl35Bs8uoDQfI0u1L9NQ7mIJBXMPJq6A4lMsqO3fpH7n+HVTg8icPauI=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=SNBPaJlUhltoawDrx5BP9z2J+7kyP9oZpAoRjYFhFUA=; b=La1BmfVb9Hs4ls3AVj2HuR4HE3
 p4fq6gKAhKyiSMyp569aNQ9YXCcVtymRV3Cvqy2IcsQIi70JMk1bVSCXLLzyhst54TdXBQezrS3o6
 LXpxObe0oFosDXmm8/GGr2ZQSG/lm2f9wdCGPMCZk6UbBFUmjA+RiPTezuHceqoEYvsA=;
Received: from mail-wr1-f52.google.com ([209.85.221.52])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xdoFn-000000006Oh-1213 for openvpn-devel@lists.sourceforge.net;
 Wed, 16 Dec 2026 12:37:09 +0000
Received: by mail-wr1-f52.google.com with SMTP id
 ffacd0b85a97d-4ac109a8a12so1424044f8f.3
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 16 Dec 2026 04:37:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797424621; x=1798029421; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=SNBPaJlUhltoawDrx5BP9z2J+7kyP9oZpAoRjYFhFUA=;
 b=K7yiLe+WwI93PZIDQpiQoDVVmvEhnLKHngOwAUqwDABoYrndE4BhmKkoeuJBomJT3K
 pghczzY/5cgArfiaBzZqmCdIWgiQyPO90zpXMyV9WleMAjQiYqagPSRp76jxxTJD0ToR
 YR81q0ugjndZob4shvZgpJM7+ktWslnsxMLyy6ITx1UrknZt09W5FlsDT48nJ2cPWNqj
 GgLQX4ePZr6VffqLb9s0jm1ErrVzmmu1M6BsQ3AR7/nk3xFoka7HPLkQrseXT3dCYekD
 z2OvPSo9sjGJXMhU4q0LMW8tM7gUk/EcfpYAj+QU+MDz9Qm6kRByHAuIruzpMtCpN3fk
 RJqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797424621; x=1798029421;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=SNBPaJlUhltoawDrx5BP9z2J+7kyP9oZpAoRjYFhFUA=;
 b=PJLuSvpB3TgP/5hXbLuvsS2nxbUGa6welIqe/o/h72SbWudg4qRGM+fXM37Z/7UCma
 Xac0UVL5ShyGbMhTBR4b0lUfgrXOtQ58H0HiN/ogtZ3vndndRvKV7uCrQ4oPqrcgaoAy
 8/OgzriIA4e1Y8JuR5ALsJ8079Y4pzfYkzjHd6eFJp+XXkfGfeTMWcsTNOzze3Rt2Ufv
 8aFnrekUpIGQAtrje0QJhB0rvZb6KB3UQzwf2Hc7wW3Sp3d73xwUkLDOuUidtl+RR3s/
 gOzE3hBnWW0vK6rFkAoSkL+mwngvg7E6xqReMAVlnY52BzcW1ptfSmBDdcxTUHbFPEH7
 ptSA==
X-Gm-Message-State: AB4q+uHPiJhj3265U7gPytCeeSAxuRfpObhEYPC1sL2H18GOxuymwAAR
 qS8peGGjxXhBY6MgxxXIc7lpQe7nMdIXKsuh5pr84U3kRc5rSBDTry1rs5N7f1V869gPWX03Lec
 UsZ7zpLeOrHJaLGsKuApS/D8y1+ebOrVNFci4uqs2dX00OmMVBcxlFTMCPMln/70nFG6V98TvoH
 /lAB3yqQ==
X-Gm-Gg: AZFdTZeyAiP8/SaBAjirf/aSOneMe93hD6nKTqe10dt74UKoWp5Jk75fUxAO08M/Dzo
 t84W4tPkXxVlQRBCaGD6/nF2SABiz+3llOUfphyN1xOYFO0f96HSejLfplnxtI1aTyi2vBUSuPo
 sl1zNoPcib9FivAOGW+vEncWo15tem/yMeWXWxCHsOw5kSyQbnApzVryNpL5IfDHB/bOHplEb79
 02ZrJ9+F8uisUg6bTgTcxgYX7+NcXUQTmYLvgIr+aRn5Fj4ttabySpAF55BIWlR3LL5viJ9LukJ
 /wMLlJXXX3nWi+4bVz3Z3RAP8nBzw+edqQOQEVmjK8WTJ3H+RCl/+GL6hBHGbVhQOplDcFq0XT9
 XxScLORjetPGjW0ejZsRxpC7ik2kon0dtN0vShWJGGoMKzfCgnp/ouPsQxpUlhhF0xZEXn1br46
 3CXxBU4ZMN0nBfyktDtbtMJ/D2OZKHJHZ6MCn+5Qh9i3oPrC5iO5ttFrY1bcrWJCID7VxE/OeSm
 WC6UFoB+dWFhXrwKQMXVN2dw+gSXtcjZNt3G9XdCxKweJcjvCEmeR9HrigsLAnG0+d0AkbSwfMU
 1YCJ235hgSoySz46YoDApv2SO/TQy75onLqb17c3xlrSEU4deL8LdzpIk0n38QUtotSJMhBM7dI
 Fe6mku8LkXtTtd5Pokb0qXuKLh3REEuy+XYw3rjzBLZ5bh86CAOhntdVgC1krrR3q5YtpE1w1mU
 ESNLhFOEwD1NR+a5G4qeHxV/SjUZv5I6A9nY9oeGXA6RNmySyf69wMYgR2uLc=
X-Received: by 2002:a05:600c:64c7:b0:4bb:76d9:f81a with SMTP id
 5b1f17b1804b1-4bd92e5213fmr50327925e9.34.1797424620424; 
 Wed, 16 Dec 2026 04:37:00 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd92876c72sm54062785e9.2.2026.12.16.04.37.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 04:37:00 -0800 (PST)
X-Google-Original-From: "Max Fillinger (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 16 Dec 2026 12:36:59 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I96aa3a680b3acdf53b28ee379a99570329650e35
X-Gerrit-Change-Number: 2442
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2442?usp=email>
X-Gerrit-Commit: 3f957a7326bfe7248593fe0cb7b0dd1d6e1045af
References: <gerrit.1797424618000.I96aa3a680b3acdf53b28ee379a99570329650e35@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3NDI0NjE4MDAwLkk5NmFhM2E2ODBiM2FjZGY1M2IyOGVlMzc5YTk5NTcwMzI5NjUwZTM1QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <4eb31824792562a81bb1cad89e67975d62381bd7-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xdoFn-000000006Oh-1213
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
From: "Max Fillinger \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: max@max-fillinger.net, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Max Fillinger \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============2403878714520912927=="
X-Spam-Status: No, score=-14.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2403878714520912927==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="GN+OczZZjIo="; charset=UTF-8

--GN+OczZZjIo=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2442?usp=3Demail

to review the following change=2E
=


Change subject: Fix --show-tls output with Mbed TLS
=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

Fix --show-tls output with Mbed TL=
S

Change-Id: I96aa3a680b3acdf53b28ee379a99570329650e35
Signed-off-by: Max =
Fillinger <maximilian=2Efillinger@sentyron=2Ecom>
---
M src/openvpn/ssl_mbe=
dtls=2Ec
1 file changed, 23 insertions(+), 8 deletions(-)



  git pull ssh=
://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/42/2442/1

diff --git =
a/src/openvpn/ssl_mbedtls=2Ec b/src/openvpn/ssl_mbedtls=2Ec
index dbc1b9d=
=2E=2Eb679fb7 100644
--- a/src/openvpn/ssl_mbedtls=2Ec
+++ b/src/openvpn/ss=
l_mbedtls=2Ec
@@ -1204,11 +1204,6 @@
 void
 show_available_tls_ciphers_list=
(const char *cipher_list, const char *tls_cert_profile, bool tls13)
 {
-   =
 if (tls13)
-    {
-        /* mbed TLS has no TLS 1=2E3 support currently =
*/
-        return;
-    }
     struct tls_root_ctx tls_ctx;
     const int=
 *ciphers =3D mbedtls_ssl_list_ciphersuites();
 
@@ -1221,10 +1216,30 @@
  =
       ciphers =3D tls_ctx=2Eallowed_ciphers;
     }
 
-    while (*ciphers=
 !=3D 0)
+    const char *tls13_prefix =3D "TLS1-3";
+    if (tls13)
     {=

-        printf("%s\n", mbedtls_ssl_get_ciphersuite_name(*ciphers));
-    =
    ciphers++;
+        while (*ciphers !=3D 0)
+        {
+            con=
st char *ciphersuite_name =3D mbedtls_ssl_get_ciphersuite_name(*ciphers);
+=
            if (strncmp(ciphersuite_name, tls13_prefix, strlen(tls13_prefix=
)) =3D=3D 0)
+            {
+                printf("%s\n", ciphersuite_nam=
e);
+            }
+            ciphers++;
+        }
+    }
+    else
+   =
 {
+        while (*ciphers !=3D 0)
+        {
+            const char *cip=
hersuite_name =3D mbedtls_ssl_get_ciphersuite_name(*ciphers);
+            =
if (strncmp(ciphersuite_name, tls13_prefix, strlen(tls13_prefix)) !=3D 0)
+=
            {
+                printf("%s\n", ciphersuite_name);
+         =
   }
+            ciphers++;
+        }
     }
     tls_ctx_free(&tls_ctx);=

 }

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2442?usp=
=3Demail
To unsubscribe, or for help writing mail filters, visit https://ge=
rrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: newchange
Ge=
rrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I96aa3a680b3a=
cdf53b28ee379a99570329650e35
Gerrit-Change-Number: 2442
Gerrit-PatchSet: 1
=
Gerrit-Owner: Max Fillinger <max@max-fillinger=2Enet>
Gerrit-Reviewer: Arne=
 Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-dev=
el@lists=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@=
rfc2549=2Eorg>

--GN+OczZZjIo=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Max Fillinger would like Arne=
 Schwabe to <strong>review</strong> this change=2E
</p><p><a href=3D"https:=
//gerrit=2Eopenvpn=2Enet/c/openvpn/+/2442?usp=3Demail">View Change</a></p><=
pre class=3D"blocks" style=3D"font-family: monospace,monospace; white-space=
: pre-wrap;">Fix --show-tls output with Mbed TLS<br><br>Change-Id: I96aa3a6=
80b3acdf53b28ee379a99570329650e35<br>Signed-off-by: Max Fillinger &lt;maxim=
ilian=2Efillinger@sentyron=2Ecom&gt;<br>---<br>M src/openvpn/ssl_mbedtls=2E=
c<br>1 file changed, 23 insertions(+), 8 deletions(-)<br><br></pre><pre cla=
ss=3D"blocks" style=3D"font-family: monospace,monospace; white-space: pre-w=
rap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/42/2=
442/1</pre><pre style=3D"font-family: monospace,monospace; white-space: pre=
-wrap;"><span>diff --git a/src/openvpn/ssl_mbedtls=2Ec b/src/openvpn/ssl_mb=
edtls=2Ec</span><br><span>index dbc1b9d=2E=2Eb679fb7 100644</span><br><span=
>--- a/src/openvpn/ssl_mbedtls=2Ec</span><br><span>+++ b/src/openvpn/ssl_mb=
edtls=2Ec</span><br><span>@@ -1204,11 +1204,6 @@</span><br><span> void</spa=
n><br><span> show_available_tls_ciphers_list(const char *cipher_list, const=
 char *tls_cert_profile, bool tls13)</span><br><span> {</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-    if (tls13)</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-    {</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-        /* mbed TLS has no TLS 1=2E3 support currently */</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-        return;</span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">-    }</span><br><span>     struct =
tls_root_ctx tls_ctx;</span><br><span>     const int *ciphers =3D mbedtls_s=
sl_list_ciphersuites();</span><br><span> </span><br><span>@@ -1221,10 +1216=
,30 @@</span><br><span>         ciphers =3D tls_ctx=2Eallowed_ciphers;</spa=
n><br><span>     }</span><br><span> </span><br><span style=3D"color: hsl(0,=
 100%, 40%);">-    while (*ciphers !=3D 0)</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    const char *tls13_prefix =3D &quot;TLS1-3&quot;;=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (tls13)</spa=
n><br><span>     {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   =
     printf(&quot;%s\n&quot;, mbedtls_ssl_get_ciphersuite_name(*ciphers));<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-        ciphers++;</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+        while (*ciphers=
 !=3D 0)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        {</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+            const cha=
r *ciphersuite_name =3D mbedtls_ssl_get_ciphersuite_name(*ciphers);</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+            if (strncmp(cip=
hersuite_name, tls13_prefix, strlen(tls13_prefix)) =3D=3D 0)</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+            {</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+                printf(&quot;%s\n&quot;,=
 ciphersuite_name);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
            }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
      ciphers++;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
     }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    else</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+        while (*ciphers !=3D 0)</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+            const char *ciphersuite_name =3D mbedt=
ls_ssl_get_ciphersuite_name(*ciphers);</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+            if (strncmp(ciphersuite_name, tls13_prefix, =
strlen(tls13_prefix)) !=3D 0)</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+            {</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+                printf(&quot;%s\n&quot;, ciphersuite_name);</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+            }</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+            ciphers++;</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span>     }</=
span><br><span>     tls_ctx_free(&amp;tls_ctx);</span><br><span> }</span><b=
r></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openv=
pn/+/2442?usp=3Demail">change 2442</a>=2E To unsubscribe, or for help writi=
ng mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?u=
sp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eo=
rg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://sche=
ma=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvp=
n=2Enet/c/openvpn/+/2442?usp=3Demail"/><meta itemprop=3D"name" content=3D"V=
iew Change"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType:=
 newchange </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </di=
v>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"=
display:none"> Gerrit-Change-Id: I96aa3a680b3acdf53b28ee379a99570329650e35 =
</div>
<div style=3D"display:none"> Gerrit-Change-Number: 2442 </div>
<div =
style=3D"display:none"> Gerrit-PatchSet: 1 </div>
<div style=3D"display:non=
e"> Gerrit-Owner: Max Fillinger &lt;max@max-fillinger=2Enet&gt; </div>
<div=
 style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc=
2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel=
 &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"displ=
ay:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt;=
 </div>

</body></html>
--GN+OczZZjIo=--


--===============2403878714520912927==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============2403878714520912927==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============2403878714520912927==--

