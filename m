Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB5B0606A327
	for <openvpn-devel@archiver.kernel.org>; Sun, 13 Dec 2026 16:44:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=j7ReCwtv;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=V2DurFwN;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=C/Sz2xQt;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=XxTNDsnO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=0oGydsv2gU2Cv5w9ruObQ9TBbuQCsG+AojHTPw8sPy4=; b=j7ReCwtvoDzFVdhMasfPA6mfC1
	xaF96mRizdoN+awbXvgFN+WEt+8vNkHbAs8XdXReP60sD6fRcYwtQgaXtZp6n+D6a1oOYHyZZ+Fbc
	CVqjuc0ClFQvJ9QI4ro8PIjWT3k16MtuLQJmPjUBKE9w0P8P13jrd8QT31L0Y6oHKvcI=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xcmgX-000000004jM-1vyw;
	Sun, 13 Dec 2026 16:44:29 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xcmgW-000000004jF-09PM
 for openvpn-devel@lists.sourceforge.net;
 Sun, 13 Dec 2026 16:44:28 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=O2CgPUw0UFJCUg0M5jtgWTXlGih0/TWiC505jXOnMc0=; b=V2DurFwNhsby/IU4vJ+3hJm3YR
 c8SVrxKh9tsib9myVNuvUxWrVuE6xm0C7eDBMhRGzIg06WYg1w++u27gprK5+9YGG/d8FdANGGBSU
 idPqmgiXIzQCqUfl8uV1Te/5C89M0rjT41s7+AJ6sbz3w/xmdUvbxDOXAflPj0OHTxY8=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=O2CgPUw0UFJCUg0M5jtgWTXlGih0/TWiC505jXOnMc0=; b=C/Sz2xQtsnIyCC2dm8ErXH0yZ+
 LbWW5Iu6dHkchb3FgtKan8/064RovRJng9Or1dlqnqUSa6PMp2PucFVcbsP7EpF3eXmEFEco2BCjY
 NOP3S93tS2cMCddPYbibOlSpU1+TUZQ3RQiQD1DqDV8Z/TgTEJ6W3iJ8pgF37Zc1X04A=;
Received: from mail-wr1-f47.google.com ([209.85.221.47])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xcmgV-000000004sS-09J1 for openvpn-devel@lists.sourceforge.net;
 Sun, 13 Dec 2026 16:44:27 +0000
Received: by mail-wr1-f47.google.com with SMTP id
 ffacd0b85a97d-4a357b1c649so1316871f8f.3
 for <openvpn-devel@lists.sourceforge.net>;
 Sun, 13 Dec 2026 08:44:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797180260; x=1797785060; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=O2CgPUw0UFJCUg0M5jtgWTXlGih0/TWiC505jXOnMc0=;
 b=XxTNDsnOCa9wWoTS3YU4kgCGccipcAi6xHlnHpgImlz2I7CtEsHGRx9hlGyJyCOLtI
 sPf/lyWKRlDc0QYZ0Mk2hIFl/4j6CsQtoiVC9XXn2KZeOulP/zSqRBOmlOoJoAywLfbZ
 xBL+yoVjt8IGjMlHTXArR4jk+P3/V4ZFW7HW/k79APiG3ffwvth60gqb3EeApuBBQyYn
 KObnFz9hWcjjWIiFoyNL5otvtqRUaoqfuBzGuy4YD36D8W0Kfs6biC52LIk2E364VMEM
 eJa9VJs/4GpxOxS38pbqf3AMCVdpBQCFJ8cDfgzlz9uXN8Tlv6l8c4j3O658QeXnH3ju
 0zkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797180260; x=1797785060;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=O2CgPUw0UFJCUg0M5jtgWTXlGih0/TWiC505jXOnMc0=;
 b=MdcIklc0ao6z7+sPaloetwZn9zDO/PVq5H6CvUAsqy87Nz5Rt+26lCF4VN3Hc7uvim
 GsVmcUEByc9AsFz7MYpYqUpWP9VG4p/oKiIlZZRfRNxmxZtNEgUSxLDCcULJA3xhV7Xm
 vXJKL+m5BXbWS8W7UDNKK/DpJcCiSrnXl/NZwuczVW6tNf6hWyvoHuIgyxjvG+tTCRXv
 8piBsKFII1ePo8p8zj4ps5CK5oGNQyT/dVvuRXFicY9fCLbp1CVf83dcUGq5ewsKes4C
 wLhUbuV/f6Onz0QWvgAm7pvMUAcAgtUKKU7anCa7YQHt/zYLN63W4Sv8wuZJbDK/BeE9
 m84g==
X-Forwarded-Encrypted: i=1;
 AL+hErFRRskaA16aXnEo5xN4gZKiWByz7VmuBdFPxFsakXxRxsj6iwdRVgr78NqO8U991n81BhKy+8aQ0uhYT/2e@lists.sourceforge.net
X-Gm-Message-State: AB4q+uHogHxDjjTqof6Cw20x8rQmIRChaQ3qs5Vx82/hHiPYNNUsl//Q
 7CnmXngiVITcRFmKs2Tyx9Mn+AIBF5Sf2RNq21SROdGVlpEL0u6k34MZVjQLe4DkwnJBnh8h+Rm
 6gMKJoD0xpCq5+NUUJRCyQt6wJL8lgLkh0fHFonrbPBPAW2kLjeZLEKH2C+mwQu+X2o0KC7S/6S
 I8mI0qQg==
X-Gm-Gg: AZFdTZc80o7OKdVAIsRMYkW3z2ZZP47iEB+j80qMo9SvbQzxnpQIilH6xoypCVTxrSW
 3M23SsmRIglrZ3fGXNxw5QTNsnYY3KvorqfS6fZdmwzIWplO7PCTfaWr/iXyNw7DItOtZP2294R
 gwRIrh4MDt2v+PePxCw3aJ/XAK+Go+v/kJlBK3Vba63+43q4BoKQGSCvg1atRCzeT2Bt/J9vC/W
 ESzfV2XpoOMZRxBLuA1fgahEhBpRQp8Rtlja0Oxm5BLPAAsyiBvnTKFaPWjwz7jcMJmF61xqCdg
 bJUBKwa5+DctLLKoJWYTU0toGT032KHEmOy6m/NH4GPmyt7l0IKVIicS0HUiSDw9Q9E2zQlaoXE
 jd2/oUsUd52jVLdLJr/cO5bznk44bNPJrqvigPgb4wSMyAVLGH7Ji+ng3CF/ReIvbeboxOB1QV7
 ldnCRp4F/AC/tlzEUThjyQTYXxbNubcN2G4Y+Vy7GoQdn3zHoO2BxJl9qFAPIqepVuJxAPMGE+S
 bjregjdYnef6aYeI197DeEnaw9byL5T5jTfz2T0/BsbMd/ZC2NkqDlfG8sPzYKL5w/SX3G3pLrj
 EuF1blxSQ+o4jJTCygYCNp0u/Y+t7VuWTFWShOt+ExWKCI2tAOqi/Rs1mqSqulNe3IIj7ocMqZF
 6hNtzGr3T5fOf07OdgB/Fmmdbb6AtdGw6edAD1Hhao92ZIXtSobNO6daTUsry/w6B7k/YMioTws
 q/Ln60mmv1ZiZGqTA8DSlL10jGdUyZ+ltsPcAs3nd2bZkmnK7xJl52NRGgZw==
X-Received: by 2002:a5d:584e:0:b0:48e:bf0:30f with SMTP id
 ffacd0b85a97d-4e4e7bd3734mr8574982f8f.34.1797180260316; 
 Sun, 13 Dec 2026 08:44:20 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e64d64600dsm5328831f8f.56.2026.12.13.08.44.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Dec 2026 08:44:20 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sun, 13 Dec 2026 16:44:19 +0000
To: Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: merged
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: I0b6b511695ffe5064f97bb736ed998e2d2e342af
X-Gerrit-Change-Number: 2419
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2419?usp=email>
X-Gerrit-Commit: ee07bb27918ee73ae4c0006cb35965a77948a8a3
In-Reply-To: <gerrit.1796940890000.I0b6b511695ffe5064f97bb736ed998e2d2e342af@gerrit.openvpn.net>
References: <gerrit.1796940890000.I0b6b511695ffe5064f97bb736ed998e2d2e342af@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2OTQwODkwMDAwLkkwYjZiNTExNjk1ZmZlNTA2NGY5N2JiNzM2ZWQ5OThlMmQyZTM0MmFmQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <aebedbfd51ab14a0f19ac790425db5dd6ebfa098-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xcmgV-000000004sS-09J1
Subject: [Openvpn-devel] [S] Change in openvpn[master]: platform: Fix
 various sign conversion warnings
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
 openvpn-devel@lists.sourceforge.net, frank@lichtenheld.com
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============4006960416394433907=="
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============4006960416394433907==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="BCIjBMGbG7Y="; charset=UTF-8

--BCIjBMGbG7Y=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has submitted this change=2E ( https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2419?usp=3Demail )

Change subject: platform: Fix various sign =
conversion warnings
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E

platform: Fix various sign conversion warnings

- Fix flags type in=
 platform_gen_path
- Fix mode type for platform_open
- Explicitly cast time=
val members in
  platform_sleep_milliseconds

Change-Id: I0b6b511695ffe5064=
f97bb736ed998e2d2e342af
Signed-off-by: Frank Lichtenheld <frank@lichtenheld=
=2Ecom>
Acked-by: Razvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit URL: https=
://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2419
Message-Id: <20261211152636=2E20=
576-1-gert@greenie=2Emuc=2Ede>
URL: https://www=2Email-archive=2Ecom/openvp=
n-devel@lists=2Esourceforge=2Enet/msg42645=2Ehtml
Signed-off-by: Gert Doeri=
ng <gert@greenie=2Emuc=2Ede>
---
M src/openvpn/platform=2Ec
M src/openvpn/p=
latform=2Eh
2 files changed, 16 insertions(+), 17 deletions(-)




diff --g=
it a/src/openvpn/platform=2Ec b/src/openvpn/platform=2Ec
index e10161f=2E=
=2Ee76be7b 100644
--- a/src/openvpn/platform=2Ec
+++ b/src/openvpn/platform=
=2Ec
@@ -33,6 +33,7 @@
 #include "crypto=2Eh"
 #include "error=2Eh"
 #inclu=
de "misc=2Eh"
+#include "otime=2Eh"
 #include "win32=2Eh"
 
 #include "memd=
bg=2Eh"
@@ -76,11 +77,6 @@
 
 /* Get/Set UID of process */
 
-#if defined(_=
_GNUC__) || defined(__clang__)
-#pragma GCC diagnostic push
-#pragma GCC di=
agnostic ignored "-Wsign-conversion"
-#endif
-
 bool
 platform_user_get(con=
st char *username, struct platform_state_user *state)
 {
@@ -481,8 +477,8 @=
@
     Sleep(n);
 #else
     struct timeval tv;
-    tv=2Etv_sec =3D n / 10=
00;
-    tv=2Etv_usec =3D (n % 1000) * 1000;
+    tv=2Etv_sec =3D (tv_sec_t=
)(n / 1000);
+    tv=2Etv_usec =3D (tv_usec_t)((n % 1000) * 1000);
     sel=
ect(0, NULL, NULL, NULL, &tv);
 #endif
 }
@@ -515,7 +511,7 @@
 }
 
 int
-pl=
atform_open(const char *path, int flags, int mode)
+platform_open(const cha=
r *path, int flags, platform_mode_t mode)
 {
 #ifdef _WIN32
     struct gc_=
arena gc =3D gc_new();
@@ -622,11 +618,13 @@
 platform_gen_path(const char =
*directory, const char *filename, struct gc_arena *gc)
 {
 #ifdef _WIN32
- =
   const int CC_PATH_RESERVED =3D CC_LESS_THAN | CC_GREATER_THAN | CC_COLON=
 | CC_DOUBLE_QUOTE
-                                 | CC_SLASH | CC_BACKSL=
ASH | CC_PIPE | CC_QUESTION_MARK
-                                 | CC_AST=
ERISK;
+    const unsigned int CC_PATH_RESERVED =3D CC_LESS_THAN | CC_GREAT=
ER_THAN
+                                          | CC_COLON | CC_DOUBLE_Q=
UOTE
+                                          | CC_SLASH | CC_BACKSLASH
+=
                                          | CC_PIPE | CC_QUESTION_MARK
+   =
                                       | CC_ASTERISK;
 #else
-    const int=
 CC_PATH_RESERVED =3D CC_SLASH;
+    const unsigned int CC_PATH_RESERVED =
=3D CC_SLASH;
 #endif
 
     if (!gc)
@@ -663,10 +661,6 @@
     }
 }
 
-#if=
 defined(__GNUC__) || defined(__clang__)
-#pragma GCC diagnostic pop
-#endi=
f
-
 bool
 platform_absolute_pathname(const char *pathname)
 {
diff --git a=
/src/openvpn/platform=2Eh b/src/openvpn/platform=2Eh
index 784427bb=2E=2E22=
3fb4c 100644
--- a/src/openvpn/platform=2Eh
+++ b/src/openvpn/platform=2Eh
=
@@ -112,7 +112,12 @@
 
 FILE *platform_fopen(const char *path, const char *=
mode);
 
-int platform_open(const char *path, int flags, int mode);
+#ifdef=
 _WIN32
+typedef int platform_mode_t;
+#else
+typedef mode_t platform_mode_=
t;
+#endif
+int platform_open(const char *path, int flags, platform_mode_t =
mode);
 
 #ifdef _WIN32
 typedef struct _stat platform_stat_t;

-- 
To view=
, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2419?usp=3Demail
To unsu=
bscribe, or for help writing mail filters, visit https://gerrit=2Eopenvpn=
=2Enet/settings?usp=3Demail

Gerrit-MessageType: merged
Gerrit-Project: ope=
nvpn
Gerrit-Branch: master
Gerrit-Change-Id: I0b6b511695ffe5064f97bb736ed99=
8e2d2e342af
Gerrit-Change-Number: 2419
Gerrit-PatchSet: 3
Gerrit-Owner: Fra=
nk Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arn=
e-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mai=
lbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2En=
et>

--BCIjBMGbG7Y=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>submitted</strong> this change=2E</p><p><a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2419?usp=3Demail">View Change</a></p><div style=3D"w=
hite-space:pre-wrap"></div><pre class=3D"blocks" style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;">platform: Fix various sign convers=
ion warnings<br><br>- Fix flags type in platform_gen_path<br>- Fix mode typ=
e for platform_open<br>- Explicitly cast timeval members in<br>  platform_s=
leep_milliseconds<br><br>Change-Id: I0b6b511695ffe5064f97bb736ed998e2d2e342=
af<br>Signed-off-by: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt;<br>A=
cked-by: Razvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt;<br>Gerrit URL: https=
://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2419<br>Message-Id: &lt;2026121115263=
6=2E20576-1-gert@greenie=2Emuc=2Ede&gt;<br>URL: https://www=2Email-archive=
=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/msg42645=2Ehtml<br>Signed-of=
f-by: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>---<br>M src/openvpn/=
platform=2Ec<br>M src/openvpn/platform=2Eh<br>2 files changed, 16 insertion=
s(+), 17 deletions(-)<br><br></pre>
<pre style=3D"font-family: monospace,mo=
nospace; white-space: pre-wrap;"><span>diff --git a/src/openvpn/platform=2E=
c b/src/openvpn/platform=2Ec</span><br><span>index e10161f=2E=2Ee76be7b 100=
644</span><br><span>--- a/src/openvpn/platform=2Ec</span><br><span>+++ b/sr=
c/openvpn/platform=2Ec</span><br><span>@@ -33,6 +33,7 @@</span><br><span> #=
include &quot;crypto=2Eh&quot;</span><br><span> #include &quot;error=2Eh&qu=
ot;</span><br><span> #include &quot;misc=2Eh&quot;</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+#include &quot;otime=2Eh&quot;</span><br><sp=
an> #include &quot;win32=2Eh&quot;</span><br><span> </span><br><span> #incl=
ude &quot;memdbg=2Eh&quot;</span><br><span>@@ -76,11 +77,6 @@</span><br><sp=
an> </span><br><span> /* Get/Set UID of process */</span><br><span> </span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-#if defined(__GNUC__) || def=
ined(__clang__)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#pragm=
a GCC diagnostic push</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
#pragma GCC diagnostic ignored &quot;-Wsign-conversion&quot;</span><br><spa=
n style=3D"color: hsl(0, 100%, 40%);">-#endif</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-</span><br><span> bool</span><br><span> platform_us=
er_get(const char *username, struct platform_state_user *state)</span><br><=
span> {</span><br><span>@@ -481,8 +477,8 @@</span><br><span>     Sleep(n);<=
/span><br><span> #else</span><br><span>     struct timeval tv;</span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">-    tv=2Etv_sec =3D n / 1000;</spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">-    tv=2Etv_usec =3D (n % =
1000) * 1000;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    tv=
=2Etv_sec =3D (tv_sec_t)(n / 1000);</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    tv=2Etv_usec =3D (tv_usec_t)((n % 1000) * 1000);</span>=
<br><span>     select(0, NULL, NULL, NULL, &amp;tv);</span><br><span> #endi=
f</span><br><span> }</span><br><span>@@ -515,7 +511,7 @@</span><br><span> }=
</span><br><span> </span><br><span> int</span><br><span style=3D"color: hsl=
(0, 100%, 40%);">-platform_open(const char *path, int flags, int mode)</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+platform_open(const char=
 *path, int flags, platform_mode_t mode)</span><br><span> {</span><br><span=
> #ifdef _WIN32</span><br><span>     struct gc_arena gc =3D gc_new();</span=
><br><span>@@ -622,11 +618,13 @@</span><br><span> platform_gen_path(const c=
har *directory, const char *filename, struct gc_arena *gc)</span><br><span>=
 {</span><br><span> #ifdef _WIN32</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-    const int CC_PATH_RESERVED =3D CC_LESS_THAN | CC_GREATER_TH=
AN | CC_COLON | CC_DOUBLE_QUOTE</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-                                 | CC_SLASH | CC_BACKSLASH | CC_P=
IPE | CC_QUESTION_MARK</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-                                 | CC_ASTERISK;</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    const unsigned int CC_PATH_RESERVED =3D CC=
_LESS_THAN | CC_GREATER_THAN</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+                                          | CC_COLON | CC_DOUBLE_Q=
UOTE</span><br><span style=3D"color: hsl(120, 100%, 40%);">+               =
                           | CC_SLASH | CC_BACKSLASH</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+                                         =
 | CC_PIPE | CC_QUESTION_MARK</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+                                          | CC_ASTERISK;</span><b=
r><span> #else</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    con=
st int CC_PATH_RESERVED =3D CC_SLASH;</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    const unsigned int CC_PATH_RESERVED =3D CC_SLASH;</sp=
an><br><span> #endif</span><br><span> </span><br><span>     if (!gc)</span>=
<br><span>@@ -663,10 +661,6 @@</span><br><span>     }</span><br><span> }</s=
pan><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-#if de=
fined(__GNUC__) || defined(__clang__)</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-#pragma GCC diagnostic pop</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-#endif</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-</span><br><span> bool</span><br><span> platform_absolute_pathname(co=
nst char *pathname)</span><br><span> {</span><br><span>diff --git a/src/ope=
nvpn/platform=2Eh b/src/openvpn/platform=2Eh</span><br><span>index 784427bb=
=2E=2E223fb4c 100644</span><br><span>--- a/src/openvpn/platform=2Eh</span><=
br><span>+++ b/src/openvpn/platform=2Eh</span><br><span>@@ -112,7 +112,12 @=
@</span><br><span> </span><br><span> FILE *platform_fopen(const char *path,=
 const char *mode);</span><br><span> </span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-int platform_open(const char *path, int flags, int mode);</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+#ifdef _WIN32</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+typedef int platform_mode_t=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#else</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+typedef mode_t platform_mode_t;<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+int platform_open(const char *pat=
h, int flags, platform_mode_t mode);</span><br><span> </span><br><span> #if=
def _WIN32</span><br><span> typedef struct _stat platform_stat_t;</span><br=
></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvp=
n/+/2419?usp=3Demail">change 2419</a>=2E To unsubscribe, or for help writin=
g mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?us=
p=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eor=
g/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://schem=
a=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2419?usp=3Demail"/><meta itemprop=3D"name" content=3D"Vi=
ew Change"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: =
merged </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<=
div style=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"disp=
lay:none"> Gerrit-Change-Id: I0b6b511695ffe5064f97bb736ed998e2d2e342af </di=
v>
<div style=3D"display:none"> Gerrit-Change-Number: 2419 </div>
<div styl=
e=3D"display:none"> Gerrit-PatchSet: 3 </div>
<div style=3D"display:none"> =
Gerrit-Owner: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div=
 style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc=
2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: R=C4=83=
zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:no=
ne"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&g=
t; </div>

</body></html>
--BCIjBMGbG7Y=--


--===============4006960416394433907==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============4006960416394433907==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============4006960416394433907==--

