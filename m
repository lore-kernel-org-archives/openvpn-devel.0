Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EA3B606A31D
	for <openvpn-devel@archiver.kernel.org>; Tue, 15 Dec 2026 17:36:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=CFgSqdMx;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Cz302p4D;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=EKupUVJ2;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=e0v66HAl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=Sb4RbD75ORbwak5MJqlxNsr518+MmnLMMSghSGjzcl0=; b=CFgSqdMxyEJaTofP6iva3OOdD9
	brffFAP/DpU4bciEyFZNpKGgI8kSto7K3GrgHfUu3Ko3/dZoUZOFZF6tY5hr78WjeSlnKEIGLoL5P
	gyJ2UBpQEeryPFPjWv5gWBRdNPexv7HcC3HbLuWacR2itJxJXDbQVYx9gBzAj9AUGckA=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xdWSI-0000000029R-2I2L;
	Tue, 15 Dec 2026 17:36:50 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xdWSG-0000000029L-3Nvt
 for openvpn-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 17:36:48 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=rooaWXpWLhAU3jL/4+cd2RiwPPcSp2xNh1dQP+A/En0=; b=Cz302p4DjwgUSTR/7bD8vBtblF
 XeBb3aFsxvHqT5aErEcZDZ52OwMcIEJbUvZqyXAF+PffyNKLjsmXmcxQQWllQmMHw9GJuez1fHz0S
 FzT5kzo3Q4Z6i7MMG5pgeuOvW9RH51FjPAY9xRXbN4IV6BallAwmonRJdRMxDJ4TItSk=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=rooaWXpWLhAU3jL/4+cd2RiwPPcSp2xNh1dQP+A/En0=; b=EKupUVJ26NVbXVDxFROZs+7NsJ
 CGHGJSOGYNoXK9wXYvofzNHibgyvcCQPsnndBLV+wwC2OslZufqoCl+ZY0MCmgy0ryslA+OHAYlwh
 ACwI6+KtLkKymmozQUS6HH1N7RD3GuSUj6h42kfA3HqcCQ+gMnOuw5s+TVUiowQhLq+w=;
Received: from mail-wr1-f49.google.com ([209.85.221.49])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xdWSC-000000006ph-2alq for openvpn-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 17:36:48 +0000
Received: by mail-wr1-f49.google.com with SMTP id
 ffacd0b85a97d-498f5fa5103so687020f8f.2
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 15 Dec 2026 09:36:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797356198; x=1797960998; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=rooaWXpWLhAU3jL/4+cd2RiwPPcSp2xNh1dQP+A/En0=;
 b=e0v66HAlrbPjKQ2oRp7c2PxLvAZElYspDqZVT7iXRa6Zzl7J5GQ60sIF8E0rGVmNms
 pPDBr1NfTXeWnJAzW0hN5q+eqxkh/P3EWXYY6sZm8W8PN13JEDXUAUGt4IsA/w5v1i1l
 t0bmL26sPtZ7cij3gbyrEjILFj2lB6D8R+287a/R6H3jtsdB9qHvVq9TpO1x8V57STZb
 qYbULOcaLHKPydQ3fgDaYsGF0ixq0WCnsB4O6C2CMs7oIlAOxUt/pLb5VO1f1j4ZBJMs
 ElSdgfpcAUi2KT9aSeg3qUaTfpid3Zor2SByGR3YKQhyRWWBIEVOVGC6vcXxQV1M/v8q
 zufQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797356198; x=1797960998;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=rooaWXpWLhAU3jL/4+cd2RiwPPcSp2xNh1dQP+A/En0=;
 b=wMYOgkCwndZxcVhYQjF0AWjknbD2rBRnMuEJ0xODqQI6HRX//+KaUNsfpg9TMFteGR
 /sa9+xuWqDwcxf5HB8Hw6Y4w/7Z85Mo1HPPbs124AvLLOhn/hVUn7wnNHpWt+2clqEJ/
 A5ZYKcsmRBpE7lFM5Rn8J8dmsK4sM8AjxAi5ypV62eGADk26t4M9R2r6SQxpjZln/pe4
 9uWPFciEAMk1VC6yR2kkm7FNl+p6KdaY/rf6P2rTtEF7R9aPppvMsqh7UEaRCCdjhrh3
 2RF+cU38xUzBOXggkGwF6J0KgzzpBuep8ZKc4tHP638WIeccuRNQV4WseiVnw1AN0WTP
 UBJQ==
X-Gm-Message-State: AB4q+uHJdxz0GTn7QMBkgNvF2VtDShWjQWQvotWp5z9Sl5uKqvbuGQ8h
 i06epDUzxRxwof7aWsrKDms2wMBOj011FBCn8QDbLfyj56i+gzcpSHEfsuvgavX1O89/8h3YItI
 kU2SHHNqcQmF0oIAaX+IZo5WI4eCUQTXk4Si+YtrKM8Rlpj0C5kGeNLbH3gtBaszvOtCL8GJ0Ae
 T7eKf0Aw==
X-Gm-Gg: AZFdTZcvpAGacD6XdaLvrKvtThr+v7aP8g3/qs/Rnt+0N+cVVN6VJMv8R9yIt7cH23t
 bLb0WzY7rwl70/mtFYwSq9kL7x3B+a/sP8eFMAibku32MvxX/t7knTnQqPB0C00gRZITF9ByUgf
 rT1ES92wo5Z1y9f8E5mFj6r5ptwghTJR0nr/OIEBHtSKzScJ7x46L3LuKdmJ0SQVh79krQX4Ytn
 zChm1/B8nTvko6VBxWTkq7veQUgvliiNjNI4MftpWPZS9lhIpKZrPd8d00azV9dTu2N37O86uhK
 jjfY0cxmmsCX5sj2Z0Mvg35/4HYo/UO1u4W42Cmi+INBeorR10dXFGklk3vcGtpj3awKz1T1+5T
 UHss9gD6u+D/hCl53WksPz90KbXRz0kIZidIzUe3itDhGRDJMCLDdED4Hle3MuTso5VPjhO72q9
 GRtbVTL4Cn0emv7qoiw0XYK6UFuSby5dsDbTpsjarHmJF5wfSziPIKisZ4nG7sQVPqsF/uu6d4u
 Yjn8VluCt/oZ/gLOEKdezPBCmwlnDI8YNyhKwtlAU+xNavVHJdG9u+mGRlxir/a1siSTawsWi8E
 U4gA0CjKEV4qUluj486rGZqPtIVfMTbAYhaUFJzyCdaJTUNu81hdduQBsxLdQ4EBeaNAtMxXFJo
 xSrcTlD0Av4IF+kmkBOCjFDQhZ9R/VOPsd6GkzNsCb9HOOXV6cuOtbuMpyBfQ16FqC1JfqkOTPT
 SFWJxWhtmWZ/FlPfOkhhRHb+rH07YpGXptVAzdrA==
X-Received: by 2002:a5d:5886:0:b0:4a7:790c:4a56 with SMTP id
 ffacd0b85a97d-4e55b35907amr19003152f8f.33.1797356197792; 
 Tue, 15 Dec 2026 09:36:37 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e95f295914sm4630597f8f.53.2026.12.15.09.36.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 09:36:37 -0800 (PST)
X-Google-Original-From: "Frank Lichtenheld (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 15 Dec 2026 17:36:37 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I62bbfc749fe3fcc8c1399c9e4efcbc16b07082aa
X-Gerrit-Change-Number: 2432
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2432?usp=email>
X-Gerrit-Commit: b4eb63c117258693e81bf107fd241a151a763651
References: <gerrit.1797356194000.I62bbfc749fe3fcc8c1399c9e4efcbc16b07082aa@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3MzU2MTk0MDAwLkk2MmJiZmM3NDlmZTNmY2M4YzEzOTljOWU0ZWZjYmMxNmIwNzA4MmFhQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <cd483f80cabe26fb872ee0caa2a58179fb2c4bb7-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xdWSC-000000006ph-2alq
Subject: [Openvpn-devel] [S] Change in openvpn[master]: openvpn: Avoid sign
 conversion warnings in wmain()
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
Content-Type: multipart/mixed; boundary="===============1880433120209200240=="
X-Spam-Status: No, score=-14.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1880433120209200240==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="xSwuUAkv11M="; charset=UTF-8

--xSwuUAkv11M=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2432?usp=3Demail

to review the following change=2E
=


Change subject: openvpn: Avoid sign conversion warnings in wmain()
=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

openvpn: Avoid sign=
 conversion warnings in wmain()

Nothing to be done but casting here=2E But=
 add some
error handling which was weirdly missing=2E

Change-Id: I62bbfc74=
9fe3fcc8c1399c9e4efcbc16b07082aa
Signed-off-by: Frank Lichtenheld <frank@li=
chtenheld=2Ecom>
---
M src/openvpn/openvpn=2Ec
1 file changed, 10 insertion=
s(+), 18 deletions(-)



  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/open=
vpn refs/changes/32/2432/1

diff --git a/src/openvpn/openvpn=2Ec b/src/open=
vpn/openvpn=2Ec
index d9a7c85=2E=2E94da727 100644
--- a/src/openvpn/openvpn=
=2Ec
+++ b/src/openvpn/openvpn=2Ec
@@ -352,17 +352,10 @@
 
 #ifdef _WIN32
 =

-#if defined(__GNUC__) || defined(__clang__)
-#pragma GCC diagnostic push
=
-#pragma GCC diagnostic ignored "-Wsign-conversion"
-#endif
-
 int
 wmain(i=
nt argc, wchar_t *wargv[])
 {
     char **argv;
-    int ret;
-    int i;
 =

     /* Initialize the message output, so that msg() can be used below */
=
     error_reset();
@@ -393,23 +386,26 @@
         return 1;
     }
 
-    =
if ((argv =3D calloc(argc + 1, sizeof(char *))) =3D=3D NULL)
+    if ((argv=
 =3D calloc((size_t)argc + 1, sizeof(char *))) =3D=3D NULL)
     {
        =
 LocalFree(wargv);
         return 1;
     }
 
-    for (i =3D 0; i < argc;=
 i++)
+    for (int i =3D 0; i < argc; i++)
     {
-        int n =3D WideC=
harToMultiByte(CP_UTF8, 0, wargv[i], -1, NULL, 0, NULL, NULL);
-        arg=
v[i] =3D malloc(n);
-        WideCharToMultiByte(CP_UTF8, 0, wargv[i], -1, =
argv[i], n, NULL, NULL);
+        int size =3D WideCharToMultiByte(CP_UTF8,=
 0, wargv[i], -1, NULL, 0, NULL, NULL);
+        argv[i] =3D malloc((size_t=
)size);
+        if (!WideCharToMultiByte(CP_UTF8, 0, wargv[i], -1, argv[i]=
, size, NULL, NULL))
+        {
+            msg(M_FATAL | M_ERRNO, "Failed=
 to convert command line to UTF-8=2E");
+        }
     }
     LocalFree(wa=
rgv);
 
-    ret =3D openvpn_main(argc, argv);
+    int ret =3D openvpn_mai=
n(argc, argv);
 
-    for (i =3D 0; i < argc; i++)
+    for (int i =3D 0; i=
 < argc; i++)
     {
         free(argv[i]);
     }
@@ -418,10 +414,6 @@
  =
   return ret;
 }
 
-#if defined(__GNUC__) || defined(__clang__)
-#pragma G=
CC diagnostic pop
-#endif
-
 #else  /* ifdef _WIN32 */
 int
 main(int argc,=
 char *argv[])

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn=
/+/2432?usp=3Demail
To unsubscribe, or for help writing mail filters, visit=
 https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: n=
ewchange
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I6=
2bbfc749fe3fcc8c1399c9e4efcbc16b07082aa
Gerrit-Change-Number: 2432
Gerrit-P=
atchSet: 1
Gerrit-Owner: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit=
-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-dev=
el <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe=
 <arne-openvpn@rfc2549=2Eorg>

--xSwuUAkv11M=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Frank Lichtenheld would like =
Arne Schwabe to <strong>review</strong> this change=2E
</p><p><a href=3D"ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2432?usp=3Demail">View Change</a><=
/p><pre class=3D"blocks" style=3D"font-family: monospace,monospace; white-s=
pace: pre-wrap;">openvpn: Avoid sign conversion warnings in wmain()<br><br>=
Nothing to be done but casting here=2E But add some<br>error handling which=
 was weirdly missing=2E<br><br>Change-Id: I62bbfc749fe3fcc8c1399c9e4efcbc16=
b07082aa<br>Signed-off-by: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt=
;<br>---<br>M src/openvpn/openvpn=2Ec<br>1 file changed, 10 insertions(+), =
18 deletions(-)<br><br></pre><pre class=3D"blocks" style=3D"font-family: mo=
nospace,monospace; white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=
=2Enet:29418/openvpn refs/changes/32/2432/1</pre><pre style=3D"font-family:=
 monospace,monospace; white-space: pre-wrap;"><span>diff --git a/src/openvp=
n/openvpn=2Ec b/src/openvpn/openvpn=2Ec</span><br><span>index d9a7c85=2E=2E=
94da727 100644</span><br><span>--- a/src/openvpn/openvpn=2Ec</span><br><spa=
n>+++ b/src/openvpn/openvpn=2Ec</span><br><span>@@ -352,17 +352,10 @@</span=
><br><span> </span><br><span> #ifdef _WIN32</span><br><span> </span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-#if defined(__GNUC__) || defined(__=
clang__)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#pragma GCC d=
iagnostic push</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#pragma=
 GCC diagnostic ignored &quot;-Wsign-conversion&quot;</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-#endif</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-</span><br><span> int</span><br><span> wmain(int argc, wch=
ar_t *wargv[])</span><br><span> {</span><br><span>     char **argv;</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-    int ret;</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-    int i;</span><br><span> </span><br=
><span>     /* Initialize the message output, so that msg() can be used bel=
ow */</span><br><span>     error_reset();</span><br><span>@@ -393,23 +386,2=
6 @@</span><br><span>         return 1;</span><br><span>     }</span><br><s=
pan> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-    if ((argv =
=3D calloc(argc + 1, sizeof(char *))) =3D=3D NULL)</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    if ((argv =3D calloc((size_t)argc + 1, s=
izeof(char *))) =3D=3D NULL)</span><br><span>     {</span><br><span>       =
  LocalFree(wargv);</span><br><span>         return 1;</span><br><span>    =
 }</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">- =
   for (i =3D 0; i &lt; argc; i++)</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    for (int i =3D 0; i &lt; argc; i++)</span><br><span>    =
 {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        int n =3D W=
ideCharToMultiByte(CP_UTF8, 0, wargv[i], -1, NULL, 0, NULL, NULL);</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-        argv[i] =3D malloc(n);=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        WideCharToMul=
tiByte(CP_UTF8, 0, wargv[i], -1, argv[i], n, NULL, NULL);</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+        int size =3D WideCharToMultiB=
yte(CP_UTF8, 0, wargv[i], -1, NULL, 0, NULL, NULL);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        argv[i] =3D malloc((size_t)size);=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        if (!WideCh=
arToMultiByte(CP_UTF8, 0, wargv[i], -1, argv[i], size, NULL, NULL))</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+            msg(M_FATAL | M_ERRNO, &q=
uot;Failed to convert command line to UTF-8=2E&quot;);</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span>     }</span><=
br><span>     LocalFree(wargv);</span><br><span> </span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-    ret =3D openvpn_main(argc, argv);</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    int ret =3D openvpn_main(=
argc, argv);</span><br><span> </span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-    for (i =3D 0; i &lt; argc; i++)</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    for (int i =3D 0; i &lt; argc; i++)</span><br>=
<span>     {</span><br><span>         free(argv[i]);</span><br><span>     }=
</span><br><span>@@ -418,10 +414,6 @@</span><br><span>     return ret;</spa=
n><br><span> }</span><br><span> </span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-#if defined(__GNUC__) || defined(__clang__)</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-#pragma GCC diagnostic pop</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-#endif</span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-</span><br><span> #else  /* ifdef _WIN32 */</span><b=
r><span> int</span><br><span> main(int argc, char *argv[])</span><br></pre>=
<p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/243=
2?usp=3Demail">change 2432</a>=2E To unsubscribe, or for help writing mail =
filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Dema=
il">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/Email=
Message"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg=
/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2432?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Chan=
ge"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: newchan=
ge </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div =
style=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:=
none"> Gerrit-Change-Id: I62bbfc749fe3fcc8c1399c9e4efcbc16b07082aa </div>
<=
div style=3D"display:none"> Gerrit-Change-Number: 2432 </div>
<div style=3D=
"display:none"> Gerrit-PatchSet: 1 </div>
<div style=3D"display:none"> Gerr=
it-Owner: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div sty=
le=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=
=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt=
;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:n=
one"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </d=
iv>

</body></html>
--xSwuUAkv11M=--


--===============1880433120209200240==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============1880433120209200240==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============1880433120209200240==--

