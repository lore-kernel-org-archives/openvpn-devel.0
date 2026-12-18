Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1274A606A32D
	for <openvpn-devel@archiver.kernel.org>; Fri, 18 Dec 2026 14:12:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=ZK+a037+;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=V7Cd5R2M;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Km8DQIuD;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=byF31gji
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=t0pD4Zy0x9fgWRBkLs7U5g+/xFEiEFr7KVp1tqMy2h8=; b=ZK+a037+h08QNgQGtr9nDwkIGd
	ftVlCX3SzPM/k3Img8ySg5Xs919iyQFYFw2ce7JoghgRbG1U3iKd4gMLDvuDnwNHez+PWkoN0DbFc
	Yh3X7r2qA3bsvNQgGIof/gp3Dap8Io7H9cEpjDt18i3e/86o+UwnebNkQejpzsEQnaoE=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xeYgt-000000007N9-3CZc;
	Fri, 18 Dec 2026 14:12:11 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xeYgr-000000007N1-2Gki
 for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 14:12:09 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=FGhsEIBTIgkcOQ4KlkeIZcw3GbqaQB1GV8Oj3CuNKyQ=; b=V7Cd5R2MLmxmNSZh2zXHgjUl32
 oj6tZXLjh5KDzxx+a076sC4FN4Krp+X6kVTUeEhz7dzA7VyPcN0f/90BfQHjRYzIdzXF0u+P+U4RF
 PX8HTEKuPVTArEHqAdDdm1pYCVPLdDyhoR/5HPNsjDKIJvOXEZMTBY7Qs5KLEO6jta00=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=FGhsEIBTIgkcOQ4KlkeIZcw3GbqaQB1GV8Oj3CuNKyQ=; b=Km8DQIuDpEUOCVPpIYbB7Hu/9K
 uCdtx6Glqn8H2msm531UVRwo4pLWer1wK8C136wtQNWLAu/x9WRHbVC9CkS35Et0U7dRcYx+wjcvL
 ozUpWoSLzogc+d6BjWCnt2xv6bsm1PtfAVGjXWnCjOyp73TpXMEFE9U2vBFKVut5+Q6k=;
Received: from mail-wm1-f54.google.com ([209.85.128.54])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xeYgq-000000005os-36TL for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 14:12:09 +0000
Received: by mail-wm1-f54.google.com with SMTP id
 5b1f17b1804b1-4bd8159a322so15103805e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 18 Dec 2026 06:12:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797603122; x=1798207922; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=FGhsEIBTIgkcOQ4KlkeIZcw3GbqaQB1GV8Oj3CuNKyQ=;
 b=byF31gjiAA8xBlgzemGd6h3euMHszevf5yO+VHGg+jJA0dB3d++bNkOLVK89eiVlnj
 poWE2j9fUJRAO95ump0piPE0+rwhidP6C/r7jh0aVGuagcsS7z3FaJef+l6tBsk3BRoO
 nVze0s83+n3B8GAJ9UNzVR7Wd2e3PQM6roHJl3zUO5aPOdurZoxKgKLXegEaHQWKL3f4
 U14HNcN8oDEOPQbygxvtdJ0+bsK8FBY0JyWdzSZy8Q46A4UfIBtPepx58NiaGHJ4Fg6o
 kF/S7xNHdvkvewoXQzZVZzuMyPig7IzY2Dq2vz+ACzLlm9bBsha69xwc946FZlhdSeVT
 H4Xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797603122; x=1798207922;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=FGhsEIBTIgkcOQ4KlkeIZcw3GbqaQB1GV8Oj3CuNKyQ=;
 b=MbeZdg7eSKh9cTWkXkJEQkW/SeTSmf4LEAJEs7AjZI0l/QmBBmcRgl4yC39KBdgXww
 xtUpnMOE1Yr3y9KXDYVnDipggE2RPIiEQegOz3RsgnfkMLHElxu92roHrAxwr0AuRtGW
 SMzq64fHCLwBcJ2g7AMQuYur+ii8RQGoCz1aZNdWkRo5wfwuSdEVXSU/VeCpzUarE0G0
 cdfNYeATUhXlwlUd/BzCw2zcnn+ngbbx2PisN45eR6HePop4tXhpnxrD+DTv8pQRTpHQ
 tu5ArTbYjjS/+9inNXcIDJ29aF/CejzXX9p1wbT9Z2SBMJa5AVbgXO39shogmiRl+Q0V
 sdxA==
X-Gm-Message-State: AB4q+uFNiZruTITc8zrNVXL1OwhGDRGRWOApoAs7ORTswQC1qi0aAtEt
 zh2kaxdJahAFjScHz37SaIrPRMrKk9o0Kz3A1uphcqugztOByHj9RX61f84NGCmRaj2uYIiiSty
 /GhziaQlZex8laRK5E8i1iNbyM8mnQIrVYLWu+AtQmqVuyIrzOzwk8F2tyVH//syz6Kec
X-Gm-Gg: AZFdTZfC08tqvuFwyxTJSsBVUBD9UybBNaJWDmaNZDR1H9m9BrevGztVKM8JVQkff+G
 +FeLbbwvoYi1a6AU1eCUyrhahlfAzeWJidt14awQ99U5doitsgZsMkhoGcTXjdW0RTRE17I1xyx
 T/B6KXlowkT2ZFETYLIVsexybw0IRctraRWhDPTcC2PdD0Wf0TEStJv4zg2ZMHRFjhswzY11d8Y
 Mj1FvDBHWx16xrsjd344R3wvB00BmuxvMdXcudJmQ+05IDA8UcmtzRyeGQ3O/IRpcrM1Uie5xl7
 eDyWylJqjP8szqanTqyJpvg4TcFAt1vASp/RFbT1X6zyNYNmn2WBX+fZCB2Wn2yDPcNYJXtmC/7
 btrS6IySfXwm2WIQtp0FnYcSBteDW6drlOoduRzj7L/ih/9OFg0ZhOncXjyd2J2YKZ80co5ft3o
 U4TABa1h03UEod8ar0bPnwBF6SoK5MVPu83osNvp5Lg5+8ncxOl8T9d11PUDsuUdHtEa/gCDeFZ
 bKktLmXRGkH9/2zfQoeViELOaUJ8QLkEi5ir0slw7G8pDc8FNDCyLWTK6Y+OJzX8MRkcjrSesGe
 TTaza/AmUum7uOSWbWD4c+a4SpI0tcsXKvE2mRg74zFURZN3xrjrapE9WgNCvePOWQ6chtyT/f4
 rUoyJYJPwhD3ndGJRhzNpB/5e0j18JNYh7VPzL5Ve3415rJ4Iykb4jjoWZOD5NNv5V43WxANikd
 Sl099ngu9Dxd9tH/OzSswDbZcC9iHEJvOiYQIenw==
X-Received: by 2002:a05:600c:3f14:b0:4bc:2f60:29e4 with SMTP id
 5b1f17b1804b1-4bd9e0ec4a3mr98693895e9.34.1797603121683; 
 Fri, 18 Dec 2026 06:12:01 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd89790912sm323839335e9.7.2026.12.18.06.12.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 06:12:01 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 18 Dec 2026 14:12:00 +0000
To: Max Fillinger <max@max-fillinger.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I96aa3a680b3acdf53b28ee379a99570329650e35
X-Gerrit-Change-Number: 2442
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2442?usp=email>
X-Gerrit-Commit: 16111c423adba386a550d3f791d784c8da8fb8ef
In-Reply-To: <gerrit.1797424618000.I96aa3a680b3acdf53b28ee379a99570329650e35@gerrit.openvpn.net>
References: <gerrit.1797424618000.I96aa3a680b3acdf53b28ee379a99570329650e35@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3NDI0NjE4MDAwLkk5NmFhM2E2ODBiM2FjZGY1M2IyOGVlMzc5YTk5NTcwMzI5NjUwZTM1QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <0d27f9b4b28cb7e42ae830eb9793109dacf42879-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xeYgq-000000005os-36TL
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
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============9086432214950081990=="
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============9086432214950081990==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="yb1lvnvrnuk="; charset=UTF-8

--yb1lvnvrnuk=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has uploaded a new patch set (#2) to the change originally cre=
ated by Max Fillinger=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2442?=
usp=3Demail )

The following approvals got outdated and were removed:
Code-=
Review+2 by Arne Schwabe


Change subject: Fix --show-tls output with Mbed =
TLS
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

Fix --s=
how-tls output with Mbed TLS

Change-Id: I96aa3a680b3acdf53b28ee379a9957032=
9650e35
Signed-off-by: Max Fillinger <maximilian=2Efillinger@sentyron=2Ecom=
>
Acked-by: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit URL: https://g=
errit=2Eopenvpn=2Enet/c/openvpn/+/2442
Message-Id: <20261218135502=2E23356-=
1-gert@greenie=2Emuc=2Ede>
URL: https://lore=2Ekernel=2Eorg/openvpn-devel/2=
0261218135502=2E23356-1-gert@greenie=2Emuc=2Ede
Signed-off-by: Gert Doering=
 <gert@greenie=2Emuc=2Ede>
---
M src/openvpn/ssl_mbedtls=2Ec
1 file changed=
, 23 insertions(+), 8 deletions(-)


  git pull ssh://gerrit=2Eopenvpn=2Ene=
t:29418/openvpn refs/changes/42/2442/2

diff --git a/src/openvpn/ssl_mbedtl=
s=2Ec b/src/openvpn/ssl_mbedtls=2Ec
index dbc1b9d=2E=2Eb679fb7 100644
--- a=
/src/openvpn/ssl_mbedtls=2Ec
+++ b/src/openvpn/ssl_mbedtls=2Ec
@@ -1204,11 =
+1204,6 @@
 void
 show_available_tls_ciphers_list(const char *cipher_list, =
const char *tls_cert_profile, bool tls13)
 {
-    if (tls13)
-    {
-      =
  /* mbed TLS has no TLS 1=2E3 support currently */
-        return;
-    }=

     struct tls_root_ctx tls_ctx;
     const int *ciphers =3D mbedtls_ssl_=
list_ciphersuites();
 
@@ -1221,10 +1216,30 @@
         ciphers =3D tls_ctx=
=2Eallowed_ciphers;
     }
 
-    while (*ciphers !=3D 0)
+    const char *=
tls13_prefix =3D "TLS1-3";
+    if (tls13)
     {
-        printf("%s\n", m=
bedtls_ssl_get_ciphersuite_name(*ciphers));
-        ciphers++;
+        wh=
ile (*ciphers !=3D 0)
+        {
+            const char *ciphersuite_name =
=3D mbedtls_ssl_get_ciphersuite_name(*ciphers);
+            if (strncmp(ci=
phersuite_name, tls13_prefix, strlen(tls13_prefix)) =3D=3D 0)
+            =
{
+                printf("%s\n", ciphersuite_name);
+            }
+      =
      ciphers++;
+        }
+    }
+    else
+    {
+        while (*cipher=
s !=3D 0)
+        {
+            const char *ciphersuite_name =3D mbedtls_=
ssl_get_ciphersuite_name(*ciphers);
+            if (strncmp(ciphersuite_na=
me, tls13_prefix, strlen(tls13_prefix)) !=3D 0)
+            {
+           =
     printf("%s\n", ciphersuite_name);
+            }
+            ciphers+=
+;
+        }
     }
     tls_ctx_free(&tls_ctx);
 }

-- 
To view, visit ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2442?usp=3Demail
To unsubscribe, o=
r for help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/setti=
ngs?usp=3Demail

Gerrit-MessageType: newpatchset
Gerrit-Project: openvpn
Ge=
rrit-Branch: master
Gerrit-Change-Id: I96aa3a680b3acdf53b28ee379a9957032965=
0e35
Gerrit-Change-Number: 2442
Gerrit-PatchSet: 2
Gerrit-Owner: Max Fillin=
ger <max@max-fillinger=2Enet>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@r=
fc2549=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=
=2Enet>

--yb1lvnvrnuk=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>uploaded patch set #2</strong> to the change originally created by Max =
Fillinger=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/24=
42?usp=3Demail">View Change</a></p><p>The following approvals got outdated =
and were removed:
Code-Review+2 by Arne Schwabe</p><pre class=3D"blocks" st=
yle=3D"font-family: monospace,monospace; white-space: pre-wrap;">Fix --show=
-tls output with Mbed TLS<br><br>Change-Id: I96aa3a680b3acdf53b28ee379a9957=
0329650e35<br>Signed-off-by: Max Fillinger &lt;maximilian=2Efillinger@senty=
ron=2Ecom&gt;<br>Acked-by: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt;<=
br>Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2442<br>Message-I=
d: &lt;20261218135502=2E23356-1-gert@greenie=2Emuc=2Ede&gt;<br>URL: https:/=
/lore=2Ekernel=2Eorg/openvpn-devel/20261218135502=2E23356-1-gert@greenie=2E=
muc=2Ede<br>Signed-off-by: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>=
---<br>M src/openvpn/ssl_mbedtls=2Ec<br>1 file changed, 23 insertions(+), 8=
 deletions(-)<br><br></pre><pre class=3D"blocks" style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2E=
net:29418/openvpn refs/changes/42/2442/2</pre><pre style=3D"font-family: mo=
nospace,monospace; white-space: pre-wrap;"><span>diff --git a/src/openvpn/s=
sl_mbedtls=2Ec b/src/openvpn/ssl_mbedtls=2Ec</span><br><span>index dbc1b9d=
=2E=2Eb679fb7 100644</span><br><span>--- a/src/openvpn/ssl_mbedtls=2Ec</spa=
n><br><span>+++ b/src/openvpn/ssl_mbedtls=2Ec</span><br><span>@@ -1204,11 +=
1204,6 @@</span><br><span> void</span><br><span> show_available_tls_ciphers=
_list(const char *cipher_list, const char *tls_cert_profile, bool tls13)</s=
pan><br><span> {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    i=
f (tls13)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    {</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-        /* mbed TLS has no T=
LS 1=2E3 support currently */</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-        return;</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-    }</span><br><span>     struct tls_root_ctx tls_ctx;</span><br><span> =
    const int *ciphers =3D mbedtls_ssl_list_ciphersuites();</span><br><span=
> </span><br><span>@@ -1221,10 +1216,30 @@</span><br><span>         ciphers=
 =3D tls_ctx=2Eallowed_ciphers;</span><br><span>     }</span><br><span> </s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">-    while (*ciphers !=3D=
 0)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    const char *=
tls13_prefix =3D &quot;TLS1-3&quot;;</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    if (tls13)</span><br><span>     {</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-        printf(&quot;%s\n&quot;, mbedtls_s=
sl_get_ciphersuite_name(*ciphers));</span><br><span style=3D"color: hsl(0, =
100%, 40%);">-        ciphers++;</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+        while (*ciphers !=3D 0)</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+            const char *ciphersuite_name =3D mbedtls_ssl_get=
_ciphersuite_name(*ciphers);</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+            if (strncmp(ciphersuite_name, tls13_prefix, strlen(tls=
13_prefix)) =3D=3D 0)</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+            {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
            printf(&quot;%s\n&quot;, ciphersuite_name);</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+            }</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+            ciphers++;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    else</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        while (=
*ciphers !=3D 0)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
     {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            c=
onst char *ciphersuite_name =3D mbedtls_ssl_get_ciphersuite_name(*ciphers);=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            if (str=
ncmp(ciphersuite_name, tls13_prefix, strlen(tls13_prefix)) !=3D 0)</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+            {</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+                printf(&quot;%s\n&=
quot;, ciphersuite_name);</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+            }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
            ciphers++;</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+        }</span><br><span>     }</span><br><span>     tls_ctx_free(&amp;=
tls_ctx);</span><br><span> }</span><br></pre><p>To view, visit <a href=3D"h=
ttps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2442?usp=3Demail">change 2442</a>=
=2E To unsubscribe, or for help writing mail filters, visit <a href=3D"http=
s://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div it=
emscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itempr=
op=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D=
"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2442?usp=3Demail"/=
><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<div style=
=3D"display:none"> Gerrit-MessageType: newpatchset </div>
<div style=3D"dis=
play:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Ger=
rit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: I9=
6aa3a680b3acdf53b28ee379a99570329650e35 </div>
<div style=3D"display:none">=
 Gerrit-Change-Number: 2442 </div>
<div style=3D"display:none"> Gerrit-Patc=
hSet: 2 </div>
<div style=3D"display:none"> Gerrit-Owner: Max Fillinger &lt=
;max@max-fillinger=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Rev=
iewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D=
"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourcefo=
rge=2Enet&gt; </div>

</body></html>
--yb1lvnvrnuk=--


--===============9086432214950081990==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============9086432214950081990==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============9086432214950081990==--

