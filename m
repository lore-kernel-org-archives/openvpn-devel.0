Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C660606A31D
	for <openvpn-devel@archiver.kernel.org>; Mon, 14 Dec 2026 11:57:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=eyRfTg/k;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=gCKqp9Wu;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=XHNh6pQu;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=X0H+B2XQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=76eoNp7iW9iUfG6Jg2PoGMYjEjxpNkuMZV6SGrJHYXA=; b=eyRfTg/kTm13dmJOJLtV+BOH7O
	TY/4LyFcQdgxHFp4kuygnVtvhAasFwSnfOL/C8ySM344D8oSZgnzBkYWGg6DyW9RNbd77HWAYBDFL
	lYx/btyIWU6IA6honyzKuWN+KpqUr1wOReUTt+KujW5IQCkjstw1eKFsQoMVlx9AnfPo=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xd4fx-000000002lK-1Mfo;
	Mon, 14 Dec 2026 11:57:05 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xd4fv-000000002l6-321W
 for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 11:57:03 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=ncEVfw+MhuH5ZO8+EgyhF2GlmVwR2cqSZ7UoVrCuUBI=; b=gCKqp9WuzHSySgoAOGEciW9pdz
 3ZbhWZGQuBBUlFDfnCRlkJkc9Xxee87oPAEOnc//9SUBcRkXB0vx6SaFBwgojb9Uzzd/LL7IBvdcZ
 shgeiT8IWywz2sZx6kWGftX2AzRxyOeLj9n4u2qgw+RkmB9vN8+1P7iu9QOqc1YuVEiU=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=ncEVfw+MhuH5ZO8+EgyhF2GlmVwR2cqSZ7UoVrCuUBI=; b=XHNh6pQuorreXDVEdTWRFFEPxE
 Z5k+3vlkkpMDl5DiX2NwG4ojhQWTj6whE0Q/v981iJ+smnjGhvyGxC7DtWOZiP4bdb03HqDFgy4K3
 68q+hTp7wLcAseIOC44KaPaO5969sfcHbcmVx8uj6M/R5z48dLJ5fQlBItHsax1zbWU4=;
Received: from mail-wm1-f44.google.com ([209.85.128.44])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xd4fu-000000007ee-4388 for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 11:57:03 +0000
Received: by mail-wm1-f44.google.com with SMTP id
 5b1f17b1804b1-4bc2f602ac1so20352965e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 14 Dec 2026 03:57:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797249416; x=1797854216; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=ncEVfw+MhuH5ZO8+EgyhF2GlmVwR2cqSZ7UoVrCuUBI=;
 b=X0H+B2XQBnEIWwRWex7znSQFLjUbtryGUBYLxnY9+THtNxBdjM7mIT8Sn0kCOpv5Jl
 4+ZXDW/VT5qJZTO/24W9un60cex72vzMLAprKaOhoWw4hH+YWjvH1ER3+NraOtVoXb4t
 yCyreJ7kuaxKtI6bUtJGt4mgttY21w2rDBEdn03ARm4kHN5/kQ6dx8pvuooM0cIEwnKi
 vwC54mbq7W0ZAvaXuvO+oU6Mn4BM/NgDgft04HTID3JUI/Qz2lW0AKyJZwTY04yLOlRG
 y0lkauDgtkPCrlLeQ5VGa60tX8NkmaDbt2bonV53gL8ejgJhalxLrcUm/8HoaV1dGnaG
 Yccg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797249416; x=1797854216;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=ncEVfw+MhuH5ZO8+EgyhF2GlmVwR2cqSZ7UoVrCuUBI=;
 b=B5o1Eh5KoQOgeA8jhVwVWDpqzNUR4OVpOT3sldxZ5rLkMoyH+9wXdiWpEaJh8Cq7Ut
 6qjz+6LwgsG6mXrHblPSBcHsP8aDZP8uxrqmHazkcW1jIYFw4RPYuNmJpnAEKdn5SlhA
 RGOh8twExJFGlLfVua3SQtOMPevxpOTa6VHgVWj4uwBVvBYmhjMNpU19yEvG5pe87cBO
 mfN9iTO02ulYGoY144fH5qp2e/bDwWmYemMF8S03WMhUGfpqZ+7htsVT69UK9aPwbkdn
 a+Y7DRbruJgQnGhovfiX0hLZMzf+aPv64qJ/s0DAV9DwEaTla5HRUXv5TVFf9AHgmWjp
 LelQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGRWdxflDb1/ZVuTX0vIo8wQlsFZCHYJ+OLa8IaFIUXOqihTh052RoJySGq41yUPVZ4TPKTGcM1drdHJtXj@lists.sourceforge.net
X-Gm-Message-State: APuU4Z8UOpV67YeYACtiVD8/JUkxMcafhOY5sgfRtkaTyCU6JyTgDd84
 84TlhUygowNDOt1qFW4FjueNegj590oa8dB4gjuCVDIML5CY+lZlqUyjLzlkYkQDex5zKxVNuhV
 dOqAKiWG2ffgCdA888vBX9sE31L1cUyyqH7yOTj0KteNqoiiGqrMqa5pDWkGXtuTb9puh
X-Gm-Gg: AZFdTZcQ80YWnoFfM5uSR9cpVke7kDL0JHnAylJCc6An+Y0FoHC3o2GMPWn2BmGny7S
 P4RQOs4XDQrWX4Bt/z5QeX9F97WtMmdesLJyO5HSNHxGulIw0UvIHMYIKaOJU//Ow3df/Hyp/F0
 lyOpgWLWaSJ2unEqbnvt9rBJPZ0xoyxl/fsUx/+aKKaiSrLCzjMVRKghpg5f3Bn2ggG8Cx+ZPBp
 IA7eVIweWzW4TtzOdddrAYImoBTIqqxQFvOmihPG//PM6ScPOZoIOIQUcQ9XE4f16A9YT1Rk7qZ
 nRSnbLLBdOU5Yf1PwJQq5CtD9pLHCnfabSyPZEE6uko2Mip1Y0u0G/6sYXw6j85KncKxUxgyMBb
 8/JjWPhUYb2SZrr3ZCH6BW6XyEe4alMl8CxrCYuZjoJzu4ict6t7Us5ya4EZceELmiKWpOKg6ra
 shf8wDcc3FHIh30AQQ9TlIKn/hXoZLp1Y4VkMvdcq3xe4IO8odyHNgjsTMseFp7upMe5yrEE406
 Gg23JUrwGasawImJ0mReAuDmpKghntBG1iDv4nu1aoGpFzH/CRlK/kunT02NMMkQIN/bi/OYsCh
 js+NYz5P865onmQR3bzYgi1AgcnhN4fWy7YcpiKDxjXIekEE63wRbu5ZcibLFa5XH4sWE4iLJ0G
 fDuizQTQvIKK9nGFIgoiJ3ZmD2alzPHqRsBjpdMJjh1uSjyv0EBMio8aznPEmoOzImWdaWX56rA
 Ox39Is+BuxfiNMsz/Vt4l5HItn7NqPbHJmeubDwg==
X-Received: by 2002:a05:600c:3b18:b0:4bc:1dce:fa57 with SMTP id
 5b1f17b1804b1-4bc368dfd3cmr109427545e9.35.1797249416203; 
 Mon, 14 Dec 2026 03:56:56 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc2a4d8dacsm234537195e9.15.2026.12.14.03.56.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 03:56:55 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 14 Dec 2026 11:56:55 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: merged
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: If07a7b12da44aadd377cf134579098bd5933e7d9
X-Gerrit-Change-Number: 2413
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2413?usp=email>
X-Gerrit-Commit: 1532eff45863b790c220ecfc290aa09803cb98a9
In-Reply-To: <gerrit.1796646740000.If07a7b12da44aadd377cf134579098bd5933e7d9@gerrit.openvpn.net>
References: <gerrit.1796646740000.If07a7b12da44aadd377cf134579098bd5933e7d9@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2NjQ2NzQwMDAwLklmMDdhN2IxMmRhNDRhYWRkMzc3Y2YxMzQ1NzkwOThiZDU5MzNlN2Q5QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <80a7d55d89624c57ecdb70f466f2c52db1d75eb7-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xd4fu-000000007ee-4388
Subject: [Openvpn-devel] [S] Change in openvpn[master]: status: don't stop
 writing after a line that is too long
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
 openvpn-devel@lists.sourceforge.net
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============4925594428692330578=="
X-Spam-Status: No, score=-14.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============4925594428692330578==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="9YAIujito6w="; charset=UTF-8

--9YAIujito6w=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has submitted this change=2E ( https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2413?usp=3Demail )

Change subject: status: don't stop writing =
after a line that is too long
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E

status: don't stop writing after a line that is too long

=
status_printf() sets so->errors when a line does not fit in 512 bytes,
and =
then skips every later line=2E The --status file's status_output
lives unti=
l restart, so on a PKCS#11 build a client with a long username
leaves the f=
ile empty from then on=2E For management status, the rest of
the output, in=
cluding END, is lost=2E

Skip only the long line, and warn the first time=
=2E A new truncated flag
makes status_close() still report it=2E Write erro=
rs stay sticky, so a
short write is never followed by more output=2E

Broke=
n since 6cd276ba ("status_printf function will now set error flag
on output=
 truncation or failure of write() to write the expected number
of bytes=2E"=
)=2E

Change-Id: If07a7b12da44aadd377cf134579098bd5933e7d9
Signed-off-by: R=
azvan Cojocaru <razvanc@mailbox=2Eorg>
Acked-by: Gert Doering <gert@greenie=
=2Emuc=2Ede>
Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2413
Me=
ssage-Id: <20261214100927=2E27372-1-gert@greenie=2Emuc=2Ede>
URL: https://w=
ww=2Email-archive=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/msg42667=2E=
html
Signed-off-by: Gert Doering <gert@greenie=2Emuc=2Ede>
---
M src/openvp=
n/status=2Ec
M src/openvpn/status=2Eh
2 files changed, 9 insertions(+), 2 d=
eletions(-)




diff --git a/src/openvpn/status=2Ec b/src/openvpn/status=2E=
c
index 0a3fc019=2E=2E4912f87 100644
--- a/src/openvpn/status=2Ec
+++ b/src=
/openvpn/status=2Ec
@@ -189,7 +189,7 @@
     bool ret =3D true;
     if (so=
)
     {
-        if (so->errors)
+        if (so->errors || so->truncated)=

         {
             ret =3D false;
         }
@@ -233,7 +233,13 @@
 
 =
        if (stat < 0 || stat >=3D STATUS_PRINTF_MAXLEN)
         {
-       =
     so->errors =3D true;
+            if (!so->truncated)
+            {
+=
                msg(M_WARN, "WARNING: skipping status lines longer than %d =
characters",
+                    STATUS_PRINTF_MAXLEN - 1);
+            }=

+            so->truncated =3D true;
+            return;
         }
 
   =
      if (so->msglevel >=3D 0 && !so->errors)
diff --git a/src/openvpn/stat=
us=2Eh b/src/openvpn/status=2Eh
index 4c01d75=2E=2Eb96b14b 100644
--- a/src=
/openvpn/status=2Eh
+++ b/src/openvpn/status=2Eh
@@ -62,6 +62,7 @@
     str=
uct event_timeout et;
 
     bool errors;
+    bool truncated; /* a line wa=
s too long and skipped */
 };
 
 struct status_output *status_open(const ch=
ar *filename, const int refresh_freq, const int msglevel,

-- 
To view, vis=
it https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2413?usp=3Demail
To unsubscri=
be, or for help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/=
settings?usp=3Demail

Gerrit-MessageType: merged
Gerrit-Project: openvpn
Ge=
rrit-Branch: master
Gerrit-Change-Id: If07a7b12da44aadd377cf134579098bd5933=
e7d9
Gerrit-Change-Number: 2413
Gerrit-PatchSet: 2
Gerrit-Owner: R=C4=83zva=
n Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Reviewer: Arne Schwabe <arne-open=
vpn@rfc2549=2Eorg>
Gerrit-Reviewer: Gert Doering <gert@greenie=2Emuc=2Ede>
=
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>

--9YAIujito6w=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>submitted</strong> this change=2E</p><p><a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2413?usp=3Demail">View Change</a></p><div style=3D"w=
hite-space:pre-wrap"></div><pre class=3D"blocks" style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;">status: don&#39;t stop writing aft=
er a line that is too long<br><br>status_printf() sets so-&gt;errors when a=
 line does not fit in 512 bytes,<br>and then skips every later line=2E The =
--status file&#39;s status_output<br>lives until restart, so on a PKCS#11 b=
uild a client with a long username<br>leaves the file empty from then on=2E=
 For management status, the rest of<br>the output, including END, is lost=
=2E<br><br>Skip only the long line, and warn the first time=2E A new trunca=
ted flag<br>makes status_close() still report it=2E Write errors stay stick=
y, so a<br>short write is never followed by more output=2E<br><br>Broken si=
nce 6cd276ba (&quot;status_printf function will now set error flag<br>on ou=
tput truncation or failure of write() to write the expected number<br>of by=
tes=2E&quot;)=2E<br><br>Change-Id: If07a7b12da44aadd377cf134579098bd5933e7d=
9<br>Signed-off-by: Razvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt;<br>Acked-=
by: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>Gerrit URL: https://ger=
rit=2Eopenvpn=2Enet/c/openvpn/+/2413<br>Message-Id: &lt;20261214100927=2E27=
372-1-gert@greenie=2Emuc=2Ede&gt;<br>URL: https://www=2Email-archive=2Ecom/=
openvpn-devel@lists=2Esourceforge=2Enet/msg42667=2Ehtml<br>Signed-off-by: G=
ert Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>---<br>M src/openvpn/status=
=2Ec<br>M src/openvpn/status=2Eh<br>2 files changed, 9 insertions(+), 2 del=
etions(-)<br><br></pre>
<pre style=3D"font-family: monospace,monospace; whi=
te-space: pre-wrap;"><span>diff --git a/src/openvpn/status=2Ec b/src/openvp=
n/status=2Ec</span><br><span>index 0a3fc019=2E=2E4912f87 100644</span><br><=
span>--- a/src/openvpn/status=2Ec</span><br><span>+++ b/src/openvpn/status=
=2Ec</span><br><span>@@ -189,7 +189,7 @@</span><br><span>     bool ret =3D =
true;</span><br><span>     if (so)</span><br><span>     {</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-        if (so-&gt;errors)</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+        if (so-&gt;errors || so-=
&gt;truncated)</span><br><span>         {</span><br><span>             ret =
=3D false;</span><br><span>         }</span><br><span>@@ -233,7 +233,13 @@<=
/span><br><span> </span><br><span>         if (stat &lt; 0 || stat &gt;=3D =
STATUS_PRINTF_MAXLEN)</span><br><span>         {</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-            so-&gt;errors =3D true;</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+            if (!so-&gt;truncate=
d)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            {</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+                msg(M_W=
ARN, &quot;WARNING: skipping status lines longer than %d characters&quot;,<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+                    =
STATUS_PRINTF_MAXLEN - 1);</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+            }</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+            so-&gt;truncated =3D true;</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+            return;</span><br><span>         }</span><b=
r><span> </span><br><span>         if (so-&gt;msglevel &gt;=3D 0 &amp;&amp;=
 !so-&gt;errors)</span><br><span>diff --git a/src/openvpn/status=2Eh b/src/=
openvpn/status=2Eh</span><br><span>index 4c01d75=2E=2Eb96b14b 100644</span>=
<br><span>--- a/src/openvpn/status=2Eh</span><br><span>+++ b/src/openvpn/st=
atus=2Eh</span><br><span>@@ -62,6 +62,7 @@</span><br><span>     struct even=
t_timeout et;</span><br><span> </span><br><span>     bool errors;</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    bool truncated; /* a line=
 was too long and skipped */</span><br><span> };</span><br><span> </span><b=
r><span> struct status_output *status_open(const char *filename, const int =
refresh_freq, const int msglevel,</span><br></pre><p>To view, visit <a href=
=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2413?usp=3Demail">change 241=
3</a>=2E To unsubscribe, or for help writing mail filters, visit <a href=3D=
"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><d=
iv itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope i=
temprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itempr=
op=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2413?usp=3Dem=
ail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<div s=
tyle=3D"display:none"> Gerrit-MessageType: merged </div>
<div style=3D"disp=
lay:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Gerr=
it-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: If0=
7a7b12da44aadd377cf134579098bd5933e7d9 </div>
<div style=3D"display:none"> =
Gerrit-Change-Number: 2413 </div>
<div style=3D"display:none"> Gerrit-Patch=
Set: 2 </div>
<div style=3D"display:none"> Gerrit-Owner: R=C4=83zvan Cojoca=
ru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit=
-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div styl=
e=3D"display:none"> Gerrit-Reviewer: Gert Doering &lt;gert@greenie=2Emuc=2E=
de&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;ope=
nvpn-devel@lists=2Esourceforge=2Enet&gt; </div>

</body></html>
--9YAIujito6w=--


--===============4925594428692330578==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============4925594428692330578==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============4925594428692330578==--

