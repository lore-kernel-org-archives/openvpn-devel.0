Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE982606A31A
	for <openvpn-devel@archiver.kernel.org>; Sat, 26 Dec 2026 12:28:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Ghp1w6qA;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=iXAncss6;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=hXzTES9h;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=Qk4KABiu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=TXO03+7JmwzRtaB2/oNqIPxn8LceOLw68Icxu42MVok=; b=Ghp1w6qAJjnpaPSnm/bepSycyX
	MvQSTBzyXplO2cOEq3h6Di7QTIA+O9Jxy/gCtgaKWKXuGmCwESFf1+3vGj0H0Rho3V7QRls9WkT4x
	AFIFoVf1eUmLj7NYdIRLYMLCcLwF+OqfIWiRUqupPK+jZM1ZsbVo9O5KlOQ+6MYLwceU=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xhQt5-000000006jy-2Qw1;
	Sat, 26 Dec 2026 12:28:39 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xhQt3-000000006jq-345K
 for openvpn-devel@lists.sourceforge.net;
 Sat, 26 Dec 2026 12:28:37 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=e51VMRkiq2nYSRrVbVnNucj5DyPUanmQynvk4yZF3Cs=; b=iXAncss6MS1iH9J0GyGCW9Qsvc
 3shxIP9OasBs12TM1TGqwESAZ8lVCY6CL06ChO2DGdTPe/p2XPmmYVhGS7mt+MxXoaNWJauLMPXdZ
 f4SK1IwEfdjOVHtOUkudPj0lc2qKuEQ4wl5PkQzGJ52ybl7QkRdtoYWC8NZHOhdx/xiw=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=e51VMRkiq2nYSRrVbVnNucj5DyPUanmQynvk4yZF3Cs=; b=hXzTES9hc1JgU4dLrgMtdPdFaq
 h+BsmhB5oue9eOGq9x1P5gT2dIIU4ISMX8N6lwBTY55ZB3fKDAKtsm79U9hKEQwS/is06wgIZiabX
 xKn6i+vATK7DHhzoDS5QxYcI7E5vOibuoB9MQY6hHDCMJ7FY85WJgiq2MzfNz2flEI1s=;
Received: from mail-wm1-f46.google.com ([209.85.128.46])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xhQt2-000000006bm-3UDa for openvpn-devel@lists.sourceforge.net;
 Sat, 26 Dec 2026 12:28:37 +0000
Received: by mail-wm1-f46.google.com with SMTP id
 5b1f17b1804b1-4bdc46187d0so27503535e9.3
 for <openvpn-devel@lists.sourceforge.net>;
 Sat, 26 Dec 2026 04:28:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798288110; x=1798892910; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=e51VMRkiq2nYSRrVbVnNucj5DyPUanmQynvk4yZF3Cs=;
 b=Qk4KABiu2Wyw5pqFc58XjgqcD4YWxj0+/BsSfwN14zD6Mr79SkcEHn/lGDd5vIj1pj
 vp4dfGHzNaZ0cSWzmaAvccvSTpUzNeYXeoZri780GucBden10qFgVDSnipn0x0NqoU3V
 rvLEidb/LGvkl+K7CKFw4Ukivhan+etiTb0NuhBT3oJQpOZR8zhgd73ctYLo+kImFyxW
 3dBukO1kELqB1nTWZSWBnjqviHhGlc2m56gnWObUNXs4LZ1VoRm9bNjxeUboUL2IrNfa
 VpOkht5OABCIcBbiNVDTO7Fet+y6vg0c1p4O+YXbFmjbkFJbhW3ErV2ExL/JV+8VDeuQ
 C62w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798288110; x=1798892910;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=e51VMRkiq2nYSRrVbVnNucj5DyPUanmQynvk4yZF3Cs=;
 b=DS8W7S0dmHwT+b62jRNDf4nXgpDbImhK0pUAvsNEe10C8XgvN20rlhXwrxrM2/4GK4
 3drFH/Nv40Wgl0XFyuCbBaKUsYHZHj4D3vmS52Yb5AdAzRA/uYuveTwwwYij16zy67Yz
 u3hKhXyoH0BcYzO6j1HgNLW25NeIKrlX/1h+JgZTD5zZNJhT6ZO/oVuMNmt3KSh0jizS
 B2NN5vY5Zqqyz08zBUmoOGO/wjAOwXavDVGoy+JKW9WsLs2il/g0jS7LIF+nUedV8ocF
 fPSb56N0L5YfwhiYsOsnf3AZwGNsvuXu1ON2BrdMf+ZqrgeSzbGTySIA3nn8Btnq4RZD
 WZew==
X-Gm-Message-State: AB4q+uH3RAmr0oZONzfdwVT1lv4MZXZraniT2a67Z0F4vJQvoLU4Yu5H
 MGcX1rjJlSS3qMLZ9XGCEadRHJqok2d6lXZC0RLPzFqdHmKv4TwLEPVGpTPW60xPEAtW/UPzvdq
 xn1mXotQA0iZMwWi/xlUj8bMEpm6r4LSHxlXrQ/cNJaibg4jrxX8riMm4DS47jZ9Ns011oA2v7c
 k4MVCQEg==
X-Gm-Gg: AZFdTZem6Oas3k/URI4PYd0dLaZn4fUEsXv98jwO9sh/fLZSTsk5IFvARrlCUzwk5Kz
 BzIEZ3d1V2BgdHvlBkeSbn6ERpDDKodn7zmBnMX6q/i5cAe71DC+OKehZosQBjG0+51XuU9b3GX
 XGJzTS4rZIX0aTFJFY6bopcTrsvxRNKdn+CdMvVXdPUCsLEV4XM999waiA+erU+7HEoerltUTxH
 Lrz+/Fr4j3Pk7Ra3M3tNIyvT2cnmBjnwXAzbxrUj3+l5kGrMFXJROcVRPYviRuXdOTOJjClViLO
 yLeMk35Hefb8yTVmK8YSLDb2kJdCPlIlH89hN/fTbdGcUOga6oCIIPcwWBeSvRW+JinzM/0LoFH
 LMo3VPK7QX3x8yPmy26KeI94lqf2CvAeE32v/bBEe8O/yiThpwHwxFgwIVFE23L22rh7WDTtgxV
 8ZGp89kdbsE5Yx2R/bJdWUXfr9gACljdRjko2DSksVtVFZms09riaEG3P69hSI8txjVLye3Yg6B
 F1TjX16GH5FUxdT+tlJQC67xLTrOM6Eci+rxVG7UcxaWaJQNFVxXF7z3HlAWiCD51z/2I5gEyON
 YNIVqX74UZe571K0ePKOS2LiG3LASk1BtAsvTCuqmkj/GM0S9P9LEied5ILrfNXD7SOHoT7uuAc
 0IUgmXQ8F2CAoDxcMvS3tHg5wXoX2cF94MxlYU6dPRgNPTJEiXGoC4l14ZyUq8Jt1TqdtM4qse5
 uxvFchbjs1q5TN5+Lu7n+hEH6Sk6ECteC4222seg==
X-Received: by 2002:a05:600c:3acf:b0:4bd:8956:753a with SMTP id
 5b1f17b1804b1-4bdcf8b091emr245235775e9.24.1798288110059; 
 Sat, 26 Dec 2026 04:28:30 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bda4ad3e6esm421927695e9.2.2026.12.26.04.28.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 04:28:29 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?Camilo_Andr=C3=A9s_Mendoza_Pava_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sat, 26 Dec 2026 12:28:29 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I790bfacc1e25133a3979d08e620176a9975836e2
X-Gerrit-Change-Number: 2486
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2486?usp=email>
X-Gerrit-Commit: 44ad53fdb6ae4307125914b285d25f56953b9c4c
References: <gerrit.1798288108000.I790bfacc1e25133a3979d08e620176a9975836e2@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4Mjg4MTA4MDAwLkk3OTBiZmFjYzFlMjUxMzNhMzk3OWQwOGU2MjAxNzZhOTk3NTgzNmUyQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <4c06dc88575f65aaada19c0aa85d2a70a34b2326-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xhQt2-000000006bm-3UDa
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: manage: only accept
 complete numbers as CID, KID and TIMEOUT
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: =?UTF-8?Q?Camilo_Andr=C3=A9s_Mendoza_Pava_=28Code_Review=29?= via
 Openvpn-devel <openvpn-devel@lists.sourceforge.net>
Reply-To: camilomendoza.dev@outlook.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net
Cc: =?UTF-8?Q?Camilo_Andr=C3=A9s_Mendoza_Pava_=28Code_Review=29?=
 <gerrit@openvpn.net>, openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============1241528087279131531=="
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1241528087279131531==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="qKtO5bTMOg8="; charset=UTF-8

--qKtO5bTMOg8=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2486?usp=3Demail

to review the following change=2E
=


Change subject: manage: only accept complete numbers as CID, KID and TIME=
OUT
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

manage:=
 only accept complete numbers as CID, KID and TIMEOUT

The management comma=
nds that act on a client (client-auth,
client-auth-nt, client-deny, client-=
kill, client-pending-auth,
client-acc-msg and push-update-cid) read the cli=
ent ID, the key ID and
the timeout with sscanf()=2E It stops at the first c=
haracter that does
not fit and does not report numbers that are too large=
=2E "client-kill
12abc" was applied to client 12 and, with glibc on 64 bit,=
 the key ID
4294967296 was used as 0=2E

Use positive_atoll() and check tha=
t the result fits into the type=2E The
answer on the management interface i=
s the one that was already sent
for other input that cannot be parsed, e=2E=
g=2E "ERROR: cannot parse CID"=2E
Negative numbers, which sscanf() converte=
d to large positive ones, get
this answer too=2E

As before, if client-auth=
 or client-acc-msg is refused, the lines
after it are read as commands=2E

=
Tested with a server and real clients: 10 of 16 checks failed before,
becau=
se the command with a malformed number was carried out, and none
with the c=
hange=2E

Assisted-by: Claude Code:claude-opus-5-6
Change-Id: I790bfacc1e25=
133a3979d08e620176a9975836e2
Signed-off-by: Camilo Andr=C3=A9s Mendoza Pava=
 <camilomendoza=2Edev@outlook=2Ecom>
Co-Authored-By: Claude Opus 5=2E6 <nor=
eply@anthropic=2Ecom>
Claude-Session: https://claude=2Eai/code/session_0194=
Lx4Qj2w4EgeFxwakRVsr
---
M src/openvpn/manage=2Ec
1 file changed, 7 inserti=
ons(+), 2 deletions(-)



  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/ope=
nvpn refs/changes/86/2486/1

diff --git a/src/openvpn/manage=2Ec b/src/open=
vpn/manage=2Ec
index 36c2172=2E=2E135aab6 100644
--- a/src/openvpn/manage=
=2Ec
+++ b/src/openvpn/manage=2Ec
@@ -31,6 +31,7 @@
 #include "error=2Eh"
 =
#include "fdmisc=2Eh"
 #include "options=2Eh"
+#include "options_util=2Eh"
=
 #include "base64=2Eh"
 #include "sig=2Eh"
 #include "event=2Eh"
@@ -1231,8=
 +1232,10 @@
 static bool
 parse_cid(const char *str, unsigned long *cid)
 =
{
-    if (sscanf(str, "%lu", cid) =3D=3D 1)
+    int64_t value;
+    if (p=
ositive_atoll(str, &value, "CID", D_MANAGEMENT) && (uint64_t)value <=3D ULO=
NG_MAX)
     {
+        *cid =3D (unsigned long)value;
         return true=
;
     }
     else
@@ -1245,8 +1248,10 @@
 static bool
 parse_uint(const ch=
ar *str, const char *what, unsigned int *uint)
 {
-    if (sscanf(str, "%u"=
, uint) =3D=3D 1)
+    int64_t value;
+    if (positive_atoll(str, &value, =
what, D_MANAGEMENT) && value <=3D UINT_MAX)
     {
+        *uint =3D (unsi=
gned int)value;
         return true;
     }
     else

-- 
To view, visit =
https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2486?usp=3Demail
To unsubscribe,=
 or for help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/set=
tings?usp=3Demail

Gerrit-MessageType: newchange
Gerrit-Project: openvpn
Ge=
rrit-Branch: master
Gerrit-Change-Id: I790bfacc1e25133a3979d08e620176a99758=
36e2
Gerrit-Change-Number: 2486
Gerrit-PatchSet: 1
Gerrit-Owner: Camilo And=
r=C3=A9s Mendoza Pava <camilomendoza=2Edev@outlook=2Ecom>
Gerrit-Reviewer: =
Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <openvpn=
-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-open=
vpn@rfc2549=2Eorg>

--qKtO5bTMOg8=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Camilo Andr=C3=A9s Mendoza Pa=
va would like Arne Schwabe to <strong>review</strong> this change=2E
</p><p=
><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2486?usp=3Demail">Vi=
ew Change</a></p><pre class=3D"blocks" style=3D"font-family: monospace,mono=
space; white-space: pre-wrap;">manage: only accept complete numbers as CID,=
 KID and TIMEOUT<br><br>The management commands that act on a client (clien=
t-auth,<br>client-auth-nt, client-deny, client-kill, client-pending-auth,<b=
r>client-acc-msg and push-update-cid) read the client ID, the key ID and<br=
>the timeout with sscanf()=2E It stops at the first character that does<br>=
not fit and does not report numbers that are too large=2E &quot;client-kill=
<br>12abc&quot; was applied to client 12 and, with glibc on 64 bit, the key=
 ID<br>4294967296 was used as 0=2E<br><br>Use positive_atoll() and check th=
at the result fits into the type=2E The<br>answer on the management interfa=
ce is the one that was already sent<br>for other input that cannot be parse=
d, e=2Eg=2E &quot;ERROR: cannot parse CID&quot;=2E<br>Negative numbers, whi=
ch sscanf() converted to large positive ones, get<br>this answer too=2E<br>=
<br>As before, if client-auth or client-acc-msg is refused, the lines<br>af=
ter it are read as commands=2E<br><br>Tested with a server and real clients=
: 10 of 16 checks failed before,<br>because the command with a malformed nu=
mber was carried out, and none<br>with the change=2E<br><br>Assisted-by: Cl=
aude Code:claude-opus-5-6<br>Change-Id: I790bfacc1e25133a3979d08e620176a997=
5836e2<br>Signed-off-by: Camilo Andr=C3=A9s Mendoza Pava &lt;camilomendoza=
=2Edev@outlook=2Ecom&gt;<br>Co-Authored-By: Claude Opus 5=2E6 &lt;noreply@a=
nthropic=2Ecom&gt;<br>Claude-Session: https://claude=2Eai/code/session_0194=
Lx4Qj2w4EgeFxwakRVsr<br>---<br>M src/openvpn/manage=2Ec<br>1 file changed, =
7 insertions(+), 2 deletions(-)<br><br></pre><pre class=3D"blocks" style=3D=
"font-family: monospace,monospace; white-space: pre-wrap;">git pull ssh://g=
errit=2Eopenvpn=2Enet:29418/openvpn refs/changes/86/2486/1</pre><pre style=
=3D"font-family: monospace,monospace; white-space: pre-wrap;"><span>diff --=
git a/src/openvpn/manage=2Ec b/src/openvpn/manage=2Ec</span><br><span>index=
 36c2172=2E=2E135aab6 100644</span><br><span>--- a/src/openvpn/manage=2Ec</=
span><br><span>+++ b/src/openvpn/manage=2Ec</span><br><span>@@ -31,6 +31,7 =
@@</span><br><span> #include &quot;error=2Eh&quot;</span><br><span> #includ=
e &quot;fdmisc=2Eh&quot;</span><br><span> #include &quot;options=2Eh&quot;<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+#include &quot;optio=
ns_util=2Eh&quot;</span><br><span> #include &quot;base64=2Eh&quot;</span><b=
r><span> #include &quot;sig=2Eh&quot;</span><br><span> #include &quot;event=
=2Eh&quot;</span><br><span>@@ -1231,8 +1232,10 @@</span><br><span> static b=
ool</span><br><span> parse_cid(const char *str, unsigned long *cid)</span><=
br><span> {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    if (ss=
canf(str, &quot;%lu&quot;, cid) =3D=3D 1)</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    int64_t value;</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    if (positive_atoll(str, &amp;value, &quot;CID&quot=
;, D_MANAGEMENT) &amp;&amp; (uint64_t)value &lt;=3D ULONG_MAX)</span><br><s=
pan>     {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        *=
cid =3D (unsigned long)value;</span><br><span>         return true;</span><=
br><span>     }</span><br><span>     else</span><br><span>@@ -1245,8 +1248,=
10 @@</span><br><span> static bool</span><br><span> parse_uint(const char *=
str, const char *what, unsigned int *uint)</span><br><span> {</span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-    if (sscanf(str, &quot;%u&quot;,=
 uint) =3D=3D 1)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 int64_t value;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
if (positive_atoll(str, &amp;value, what, D_MANAGEMENT) &amp;&amp; value &l=
t;=3D UINT_MAX)</span><br><span>     {</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+        *uint =3D (unsigned int)value;</span><br><span> =
        return true;</span><br><span>     }</span><br><span>     else</span=
><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/op=
envpn/+/2486?usp=3Demail">change 2486</a>=2E To unsubscribe, or for help wr=
iting mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/setting=
s?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=
=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://=
schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eop=
envpn=2Enet/c/openvpn/+/2486?usp=3Demail"/><meta itemprop=3D"name" content=
=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-Message=
Type: newchange </div>
<div style=3D"display:none"> Gerrit-Project: openvpn=
 </div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div styl=
e=3D"display:none"> Gerrit-Change-Id: I790bfacc1e25133a3979d08e620176a99758=
36e2 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2486 </div>
=
<div style=3D"display:none"> Gerrit-PatchSet: 1 </div>
<div style=3D"displa=
y:none"> Gerrit-Owner: Camilo Andr=C3=A9s Mendoza Pava &lt;camilomendoza=2E=
dev@outlook=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: =
Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"displa=
y:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2En=
et&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &=
lt;arne-openvpn@rfc2549=2Eorg&gt; </div>

</body></html>
--qKtO5bTMOg8=--


--===============1241528087279131531==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============1241528087279131531==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============1241528087279131531==--

