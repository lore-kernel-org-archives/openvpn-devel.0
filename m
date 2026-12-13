Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86DD8606A31D
	for <openvpn-devel@archiver.kernel.org>; Sun, 13 Dec 2026 16:44:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=kOGdE3Ft;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=IPCK0W9p;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=FTyTvwUX;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=MDgWku61
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Uj2heI9qdIUNPy410H3PS8YX6n2L+pgnII+T6qcT5UI=; b=kOGdE3Ft+LskrDPK+06FvPBhji
	mvv8oj5ypldyKLg7x91Q2xYuhfUcxHCV0QAk+yfVZTbJfWFy+eNAR2IieCIyv1YNUjVjvghdxXCac
	+xCGrCm5sIQUJhdQUBZ1WDgUrAYPzqplK7dxyBGEKKP9IdkNUjffLyAFu7nJzeFQ7biY=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xcmgX-0000000026m-02s6;
	Sun, 13 Dec 2026 16:44:29 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xcmgV-0000000026X-1BLd
 for openvpn-devel@lists.sourceforge.net;
 Sun, 13 Dec 2026 16:44:27 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=revJqMWrlIgRDBzkOO7BqRAC2OEnlCdSmvkq5uhOAb8=; b=IPCK0W9psNWwq1PIYcHUX0/gEk
 l/9+5z7Cxrs/sPbfK5mnB4bJSicg6KIfvMKabJEBj1zq0aaS5d/oLrMfCrJIpAeKYbVPWSf5xrfhE
 /6c49KVyvlDi4G+tzKU7NqKOtloxHYAMybEoZH3EOcHwnWj29ZQ+OLR9wNh8z5qP1mvg=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=revJqMWrlIgRDBzkOO7BqRAC2OEnlCdSmvkq5uhOAb8=; b=FTyTvwUXmK262vRW0SVaXwg5cx
 KH4gOKPALOfqP9A9U8f4kcGAZW2DiDCKuL9MsmsLi8Nl+56/IrtIMlUjWBG/IBdgnGrfs8mCe4ZWO
 CDMJmdDZk8x9BPxinfcdzGqKVK2TiZJtnqq2jNjJGfhO7iqqKdivKDAqao8BZn43fFuI=;
Received: from mail-wm1-f42.google.com ([209.85.128.42])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xcmgU-000000004sQ-1RwF for openvpn-devel@lists.sourceforge.net;
 Sun, 13 Dec 2026 16:44:27 +0000
Received: by mail-wm1-f42.google.com with SMTP id
 5b1f17b1804b1-4bc254f61cdso22060445e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Sun, 13 Dec 2026 08:44:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797180260; x=1797785060; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=revJqMWrlIgRDBzkOO7BqRAC2OEnlCdSmvkq5uhOAb8=;
 b=MDgWku617G3c8eoYin2tRR9XgicBXSBijW73LDIpvjvR9rvLIufsBZyBW1LQNhipGU
 4E3MFvtQI2CXS1cayZHN7znW/EzNqeM0IOK39zxdEhCITUjKEUwg6LOzULGyHall1aTP
 /FqUK6mz34LZbKbc1RbXABsfOK4lBlqknRqTDQvIrlrL/kr4AQgr+gwprV8TnyzxXZqB
 ydHMQN/3zclMkBo2BcMUEd3A/q99fYtz8dqM0b2FL96v9+eUwU224lh1CzKQIU8ul2Zi
 KxTyqL7aCGjX0IuuWnrCHE1EaZXwRmmMW+k2T9p4pUVTAxvdCw2t/YDgJQEazpLp8/vR
 E/2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797180260; x=1797785060;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=revJqMWrlIgRDBzkOO7BqRAC2OEnlCdSmvkq5uhOAb8=;
 b=kOvIV3CTVfvHuWdK8D/8gkoRszxduyFb2uH5m5qhQHin2VdPapmtMj+6eVMY2QlJc9
 4kFw2Wal83PPgZb4XzC3V3zJwpdO/d6m8OqedXSk50DlOtRQnWn8ZCV1AuS4Fd92xFz2
 iaYA2RlJzUhjhBuoKzeus8XOBN97nGAwc7Z3vLYzOQitBjJ3+8UfLDuc8LvS7jDkCzVl
 2HFppJ++JK/i2ifEkABdt3v3Nj4wOrCSIslqs8nIKP24MJETFTzbhKbrpr1t02325EBj
 rlJM5Lobno8rYKIC6j7HBbIN02Ix5bW+QIzjUDMDUuW1Ou4YDTylT0dXfYQsYeHRb1x1
 ybZQ==
X-Gm-Message-State: APuU4Z/EGG1/H6J4trGxDlGfBQem9uEOZokiCnkYM5MSZ+vRZnFzHELN
 RbrO9E1HOE1NVcNLPh+1IY1r9v/omwPAyg3nhgTQenikwNcMU8YETCrmoryZVWQnnrGjt+eo3Kj
 c50wavTFzlEs4UoflGk57b3Qov/BGk0G9R6HpWFbsW2JQjFq9sddyfyQUSVdxrFSDBxfonb9+p0
 nsoM7txg==
X-Gm-Gg: AZFdTZe8ZIRSpdwHcZmDuVVy0f+vupSsYTm1Z0BamDfus6Df4wG2e/EmjItlPxeUfYc
 URZYkTNJGBXUrddlukEwYiDxzytfN3b9+b7QiT97i749pNN1QPr8+oO6uGew7XPi09J0mKsfTCE
 EopYYywgXqgp5p84UTp5hGV2Zbdj/wsM+KCZzC2ubQvZExLEBzyBO/GBPT770ejjTYh9ZBSeSRl
 T2jtdz7RmqWf/w6pTP487jInToG8veJGMjmUzkX6nRz4kMZ0y9p3rDeeneqpRx8eH7rInCImg/u
 +O4eeKfF/e1KrgcG6okRBBlodA4cTlRQlX1H5UcnYF4A6ja1ZDOxqhzH1YKvyHY4IxrfHNhAAyP
 85DZ1CMQulQJ6w02mdatctUEVx1ciFYwYwTPkLATI3Pr1Ep0M1r55Xy58kf0nOoXEM7jdbWtISV
 ZOWVzXJMaFMDOCyS9CMD4ejWSmRHjwdLzcIpeDt1PWapRLAA2S0ighkW1xCKA36mtXK5JwI/4te
 EA68P+8fIcvzkhP1dNgkeWpHM9EAByOBNHgiWJzRaxqSHsdkj926+iDyLpfzr21YqHY67q4a91+
 xPIppKofScv/JTyWQtFSpJrI8Gzz/pqoJSEW9E9RFFImm8ipFHr6Xsif1bmn7advNwfgMzhZppA
 XdHxE4+0wGGMcgwA/wDx/8jlq417eF28XDUupzNlZ7WB0/ILI/eMQIwK0U3FLk4RmEqIej9ueNo
 KYl23rxMYcOGveMHBkkYhU7M2MTWKsaoLTaMNCtyQESmA4iLL4LBsYKPCUpDM=
X-Received: by 2002:a05:600c:3544:b0:4bb:5f95:c014 with SMTP id
 5b1f17b1804b1-4bc34d681dfmr83799635e9.19.1797180259595; 
 Sun, 13 Dec 2026 08:44:19 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc2a774a88sm213948745e9.5.2026.12.13.08.44.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Dec 2026 08:44:19 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sun, 13 Dec 2026 16:44:17 +0000
To: Frank Lichtenheld <frank@lichtenheld.com>,
 =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: I0b6b511695ffe5064f97bb736ed998e2d2e342af
X-Gerrit-Change-Number: 2419
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2419?usp=email>
X-Gerrit-Commit: ee07bb27918ee73ae4c0006cb35965a77948a8a3
In-Reply-To: <gerrit.1796940890000.I0b6b511695ffe5064f97bb736ed998e2d2e342af@gerrit.openvpn.net>
References: <gerrit.1796940890000.I0b6b511695ffe5064f97bb736ed998e2d2e342af@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2OTQwODkwMDAwLkkwYjZiNTExNjk1ZmZlNTA2NGY5N2JiNzM2ZWQ5OThlMmQyZTM0MmFmQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <aebedbfd51ab14a0f19ac790425db5dd6ebfa098-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xcmgU-000000004sQ-1RwF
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
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============2919442855661731520=="
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2919442855661731520==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="lNsP/hoNO4I="; charset=UTF-8

--lNsP/hoNO4I=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has uploaded a new patch set (#3) to the change originally cre=
ated by Frank Lichtenheld=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2=
419?usp=3Demail )

The following approvals got outdated and were removed:
C=
ode-Review+2 by R=C4=83zvan Cojocaru


Change subject: platform: Fix variou=
s sign conversion warnings
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E

platform: Fix various sign conversion warnings

- Fix flags t=
ype in platform_gen_path
- Fix mode type for platform_open
- Explicitly cas=
t timeval members in
  platform_sleep_milliseconds

Change-Id: I0b6b511695f=
fe5064f97bb736ed998e2d2e342af
Signed-off-by: Frank Lichtenheld <frank@licht=
enheld=2Ecom>
Acked-by: Razvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit URL:=
 https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2419
Message-Id: <2026121115263=
6=2E20576-1-gert@greenie=2Emuc=2Ede>
URL: https://www=2Email-archive=2Ecom/=
openvpn-devel@lists=2Esourceforge=2Enet/msg42645=2Ehtml
Signed-off-by: Gert=
 Doering <gert@greenie=2Emuc=2Ede>
---
M src/openvpn/platform=2Ec
M src/ope=
nvpn/platform=2Eh
2 files changed, 16 insertions(+), 17 deletions(-)


  gi=
t pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/19/2419/3

d=
iff --git a/src/openvpn/platform=2Ec b/src/openvpn/platform=2Ec
index e1016=
1f=2E=2Ee76be7b 100644
--- a/src/openvpn/platform=2Ec
+++ b/src/openvpn/pla=
tform=2Ec
@@ -33,6 +33,7 @@
 #include "crypto=2Eh"
 #include "error=2Eh"
 #=
include "misc=2Eh"
+#include "otime=2Eh"
 #include "win32=2Eh"
 
 #include =
"memdbg=2Eh"
@@ -76,11 +77,6 @@
 
 /* Get/Set UID of process */
 
-#if defi=
ned(__GNUC__) || defined(__clang__)
-#pragma GCC diagnostic push
-#pragma G=
CC diagnostic ignored "-Wsign-conversion"
-#endif
-
 bool
 platform_user_ge=
t(const char *username, struct platform_state_user *state)
 {
@@ -481,8 +47=
7,8 @@
     Sleep(n);
 #else
     struct timeval tv;
-    tv=2Etv_sec =3D n=
 / 1000;
-    tv=2Etv_usec =3D (n % 1000) * 1000;
+    tv=2Etv_sec =3D (tv_=
sec_t)(n / 1000);
+    tv=2Etv_usec =3D (tv_usec_t)((n % 1000) * 1000);
   =
  select(0, NULL, NULL, NULL, &tv);
 #endif
 }
@@ -515,7 +511,7 @@
 }
 
 in=
t
-platform_open(const char *path, int flags, int mode)
+platform_open(cons=
t char *path, int flags, platform_mode_t mode)
 {
 #ifdef _WIN32
     struc=
t gc_arena gc =3D gc_new();
@@ -622,11 +618,13 @@
 platform_gen_path(const =
char *directory, const char *filename, struct gc_arena *gc)
 {
 #ifdef _WIN=
32
-    const int CC_PATH_RESERVED =3D CC_LESS_THAN | CC_GREATER_THAN | CC_=
COLON | CC_DOUBLE_QUOTE
-                                 | CC_SLASH | CC_B=
ACKSLASH | CC_PIPE | CC_QUESTION_MARK
-                                 | C=
C_ASTERISK;
+    const unsigned int CC_PATH_RESERVED =3D CC_LESS_THAN | CC_=
GREATER_THAN
+                                          | CC_COLON | CC_DOU=
BLE_QUOTE
+                                          | CC_SLASH | CC_BACKSL=
ASH
+                                          | CC_PIPE | CC_QUESTION_MARK=

+                                          | CC_ASTERISK;
 #else
-    cons=
t int CC_PATH_RESERVED =3D CC_SLASH;
+    const unsigned int CC_PATH_RESERV=
ED =3D CC_SLASH;
 #endif
 
     if (!gc)
@@ -663,10 +661,6 @@
     }
 }
 
-=
#if defined(__GNUC__) || defined(__clang__)
-#pragma GCC diagnostic pop
-#e=
ndif
-
 bool
 platform_absolute_pathname(const char *pathname)
 {
diff --gi=
t a/src/openvpn/platform=2Eh b/src/openvpn/platform=2Eh
index 784427bb=2E=
=2E223fb4c 100644
--- a/src/openvpn/platform=2Eh
+++ b/src/openvpn/platform=
=2Eh
@@ -112,7 +112,12 @@
 
 FILE *platform_fopen(const char *path, const c=
har *mode);
 
-int platform_open(const char *path, int flags, int mode);
+#=
ifdef _WIN32
+typedef int platform_mode_t;
+#else
+typedef mode_t platform_=
mode_t;
+#endif
+int platform_open(const char *path, int flags, platform_mo=
de_t mode);
 
 #ifdef _WIN32
 typedef struct _stat platform_stat_t;

-- 
To=
 view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2419?usp=3Demail
To=
 unsubscribe, or for help writing mail filters, visit https://gerrit=2Eopen=
vpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: newpatchset
Gerrit-Proj=
ect: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I0b6b511695ffe5064f97b=
b736ed998e2d2e342af
Gerrit-Change-Number: 2419
Gerrit-PatchSet: 3
Gerrit-Ow=
ner: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: Arne Schw=
abe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <raz=
vanc@mailbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourcef=
orge=2Enet>

--lNsP/hoNO4I=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>uploaded patch set #3</strong> to the change originally created by Fran=
k Lichtenheld=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/=
+/2419?usp=3Demail">View Change</a></p><p>The following approvals got outda=
ted and were removed:
Code-Review+2 by R=C4=83zvan Cojocaru</p><pre class=
=3D"blocks" style=3D"font-family: monospace,monospace; white-space: pre-wra=
p;">platform: Fix various sign conversion warnings<br><br>- Fix flags type =
in platform_gen_path<br>- Fix mode type for platform_open<br>- Explicitly c=
ast timeval members in<br>  platform_sleep_milliseconds<br><br>Change-Id: I=
0b6b511695ffe5064f97bb736ed998e2d2e342af<br>Signed-off-by: Frank Lichtenhel=
d &lt;frank@lichtenheld=2Ecom&gt;<br>Acked-by: Razvan Cojocaru &lt;razvanc@=
mailbox=2Eorg&gt;<br>Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+=
/2419<br>Message-Id: &lt;20261211152636=2E20576-1-gert@greenie=2Emuc=2Ede&g=
t;<br>URL: https://www=2Email-archive=2Ecom/openvpn-devel@lists=2Esourcefor=
ge=2Enet/msg42645=2Ehtml<br>Signed-off-by: Gert Doering &lt;gert@greenie=2E=
muc=2Ede&gt;<br>---<br>M src/openvpn/platform=2Ec<br>M src/openvpn/platform=
=2Eh<br>2 files changed, 16 insertions(+), 17 deletions(-)<br><br></pre><pr=
e class=3D"blocks" style=3D"font-family: monospace,monospace; white-space: =
pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes=
/19/2419/3</pre><pre style=3D"font-family: monospace,monospace; white-space=
: pre-wrap;"><span>diff --git a/src/openvpn/platform=2Ec b/src/openvpn/plat=
form=2Ec</span><br><span>index e10161f=2E=2Ee76be7b 100644</span><br><span>=
--- a/src/openvpn/platform=2Ec</span><br><span>+++ b/src/openvpn/platform=
=2Ec</span><br><span>@@ -33,6 +33,7 @@</span><br><span> #include &quot;cryp=
to=2Eh&quot;</span><br><span> #include &quot;error=2Eh&quot;</span><br><spa=
n> #include &quot;misc=2Eh&quot;</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+#include &quot;otime=2Eh&quot;</span><br><span> #include &quot=
;win32=2Eh&quot;</span><br><span> </span><br><span> #include &quot;memdbg=
=2Eh&quot;</span><br><span>@@ -76,11 +77,6 @@</span><br><span> </span><br><=
span> /* Get/Set UID of process */</span><br><span> </span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-#if defined(__GNUC__) || defined(__clang__)=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#pragma GCC diagnosti=
c push</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#pragma GCC dia=
gnostic ignored &quot;-Wsign-conversion&quot;</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-#endif</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-</span><br><span> bool</span><br><span> platform_user_get(const ch=
ar *username, struct platform_state_user *state)</span><br><span> {</span><=
br><span>@@ -481,8 +477,8 @@</span><br><span>     Sleep(n);</span><br><span=
> #else</span><br><span>     struct timeval tv;</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-    tv=2Etv_sec =3D n / 1000;</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-    tv=2Etv_usec =3D (n % 1000) * 1000;</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    tv=2Etv_sec =3D (=
tv_sec_t)(n / 1000);</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    tv=2Etv_usec =3D (tv_usec_t)((n % 1000) * 1000);</span><br><span>     =
select(0, NULL, NULL, NULL, &amp;tv);</span><br><span> #endif</span><br><sp=
an> }</span><br><span>@@ -515,7 +511,7 @@</span><br><span> }</span><br><spa=
n> </span><br><span> int</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-platform_open(const char *path, int flags, int mode)</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+platform_open(const char *path, int fla=
gs, platform_mode_t mode)</span><br><span> {</span><br><span> #ifdef _WIN32=
</span><br><span>     struct gc_arena gc =3D gc_new();</span><br><span>@@ -=
622,11 +618,13 @@</span><br><span> platform_gen_path(const char *directory,=
 const char *filename, struct gc_arena *gc)</span><br><span> {</span><br><s=
pan> #ifdef _WIN32</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   =
 const int CC_PATH_RESERVED =3D CC_LESS_THAN | CC_GREATER_THAN | CC_COLON |=
 CC_DOUBLE_QUOTE</span><br><span style=3D"color: hsl(0, 100%, 40%);">-     =
                            | CC_SLASH | CC_BACKSLASH | CC_PIPE | CC_QUESTI=
ON_MARK</span><br><span style=3D"color: hsl(0, 100%, 40%);">-              =
                   | CC_ASTERISK;</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    const unsigned int CC_PATH_RESERVED =3D CC_LESS_THAN | CC=
_GREATER_THAN</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
                                    | CC_COLON | CC_DOUBLE_QUOTE</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+                              =
            | CC_SLASH | CC_BACKSLASH</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+                                          | CC_PIPE | CC_=
QUESTION_MARK</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
                                    | CC_ASTERISK;</span><br><span> #else</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-    const int CC_PATH_R=
ESERVED =3D CC_SLASH;</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    const unsigned int CC_PATH_RESERVED =3D CC_SLASH;</span><br><span> #e=
ndif</span><br><span> </span><br><span>     if (!gc)</span><br><span>@@ -66=
3,10 +661,6 @@</span><br><span>     }</span><br><span> }</span><br><span> <=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-#if defined(__GNUC__) =
|| defined(__clang__)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
#pragma GCC diagnostic pop</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-#endif</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br=
><span> bool</span><br><span> platform_absolute_pathname(const char *pathna=
me)</span><br><span> {</span><br><span>diff --git a/src/openvpn/platform=2E=
h b/src/openvpn/platform=2Eh</span><br><span>index 784427bb=2E=2E223fb4c 10=
0644</span><br><span>--- a/src/openvpn/platform=2Eh</span><br><span>+++ b/s=
rc/openvpn/platform=2Eh</span><br><span>@@ -112,7 +112,12 @@</span><br><spa=
n> </span><br><span> FILE *platform_fopen(const char *path, const char *mod=
e);</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
int platform_open(const char *path, int flags, int mode);</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+#ifdef _WIN32</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+typedef int platform_mode_t;</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+#else</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+typedef mode_t platform_mode_t;</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+int platform_open(const char *path, int flags, =
platform_mode_t mode);</span><br><span> </span><br><span> #ifdef _WIN32</sp=
an><br><span> typedef struct _stat platform_stat_t;</span><br></pre><p>To v=
iew, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2419?usp=
=3Demail">change 2419</a>=2E To unsubscribe, or for help writing mail filte=
rs, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">s=
ettings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessa=
ge"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/View=
Action"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/ope=
nvpn/+/2419?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/>=
</div></div>

<div style=3D"display:none"> Gerrit-MessageType: newpatchset =
</div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div sty=
le=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:non=
e"> Gerrit-Change-Id: I0b6b511695ffe5064f97bb736ed998e2d2e342af </div>
<div=
 style=3D"display:none"> Gerrit-Change-Number: 2419 </div>
<div style=3D"di=
splay:none"> Gerrit-PatchSet: 3 </div>
<div style=3D"display:none"> Gerrit-=
Owner: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=
=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=
=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan=
 Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none">=
 Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; <=
/div>

</body></html>
--lNsP/hoNO4I=--


--===============2919442855661731520==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============2919442855661731520==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============2919442855661731520==--

