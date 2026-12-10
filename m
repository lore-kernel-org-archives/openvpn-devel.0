Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23096606A325
	for <openvpn-devel@archiver.kernel.org>; Thu, 10 Dec 2026 22:15:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=hbNcKFQm;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=B3rf5h8k;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=MPVtQJhw;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=b4nd6zP2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=Gm6TfpRU3hfVnuUTIJrEKeg/av32BFoyhRSRBQu7ktk=; b=hbNcKFQm0fYWe3LbJXkETmdva9
	jiRdk4Igg6/+buK5YZz/KRMUYGVqE1PpxYKF0tr7YPF1WtpAvIByn+t55A+mbY/5Ri2RmGJ76g1np
	bYeEny4iDmYMBYzjbRvoldJezet3Lr3kksnwtgd4iWYBgjLPWD5UK8NHK8U01x2ZLTRo=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xbmPq-000000008TK-3Lzw;
	Thu, 10 Dec 2026 22:15:06 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xbmPo-000000008TD-2Uky
 for openvpn-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 22:15:04 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Wk3Z3W0ZLFoQ4eqLYXz4A10rVPxM8knpKxULlYqltqk=; b=B3rf5h8kTJAm9dIvZWoA4I4uD4
 CB3uExhsD6upk9KCk+spw2Id8hmBs9FIepJnEK+A2MOaOpot2GB5tmYdJa2jzwLPIzPg/kGo76PS0
 yg35h1/p76eFJsq1MWnunBu18mkc2olj3K7gwDq6NnCMH7APzWOEPNL7VTxX5oIdQAGc=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Wk3Z3W0ZLFoQ4eqLYXz4A10rVPxM8knpKxULlYqltqk=; b=MPVtQJhwkfyrqUTuvKX4z4YC1K
 OCo8L41EnPtstanGHkF0YGmKSg4pJC7HYJnhBLV+9gk7r80mTpgZ4RO9iomAK/npHvKCkFoMF1VG0
 0vhFwCrlCp5T9idhwg8H9KHWZIkrcG2tPaKN48fbUdVHdDK46Pn1BUmasrbWVZhfbMgw=;
Received: from mail-wr1-f53.google.com ([209.85.221.53])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xbmPn-000000007Wq-09xH for openvpn-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 22:15:04 +0000
Received: by mail-wr1-f53.google.com with SMTP id
 ffacd0b85a97d-4b52fcb410dso1033965f8f.1
 for <openvpn-devel@lists.sourceforge.net>;
 Thu, 10 Dec 2026 14:15:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796940896; x=1797545696; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=Wk3Z3W0ZLFoQ4eqLYXz4A10rVPxM8knpKxULlYqltqk=;
 b=b4nd6zP2ci25kipU2SILl+L0zmFGzb9IzEPyG8bHiDiFij/ybG8sgbFKIqa7Al4yDB
 dK10l7shyjKz26Lt8G6LgeSXGrUButbgO3dOJA1rBZd+6YTmsi9u7oz2JK8I7y0ryS+t
 ibX4Umocl8AMyEl3F71ytG+RRIKX4dH2Q5K55FBx9WAgsEkmHLc/O6RBlAkaqbXCdE3u
 +Pn+iH19RaAKjpmZ8hVDBy4WFwOp6OiIo+pTs9FGfUwHWc9LYk1hjRR5sRo1osdC6U6m
 XtoQhG5zQPGgmB8lKUKtNIKOWaLh/tFjyoX7E3VUuWPR4hilqm1qjE1oNP/NDyvoR3Qz
 cMCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796940896; x=1797545696;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Wk3Z3W0ZLFoQ4eqLYXz4A10rVPxM8knpKxULlYqltqk=;
 b=hxe7Bm4vl7Si+b1HZBW0bCpIT1yvaoQKa8gZAE6VjAvP/qtPv6oNWFv4K093ZrnDof
 oEvPvmGTIC+IwTshk0mDSIVCA3Q5CsX+Pp17gRXoD82qc8MZWjpE7lLnS5IJiK3DmJ22
 0Sv/vEtgMjhJeyhTSc4VYv79FdEWmQU1sifoUNTV5FlhNSCfGKpkaE0EIIbe3mAuu10f
 3JA3ECfZOAhfYMbWtHzNpqF5nE6Z+K/ohFc4bjv5Y2qVcrg622YOjV3pV5KgkqTQe1nT
 2q+3lCDQ2iLIKYWL6znMHl5pzMZj+5gQJMYGoNiGwAhu0sE39nMJoe6gPeVzqDMrszd4
 Onwg==
X-Gm-Message-State: APuU4Z+TEgUROFSGGbYm/Ib9SN2qpHaltnLuYDGkTHq5qZ1h1FQw9UAQ
 vzAR7qXoMxiGy3hoSMhIiB39K93moad9vPsGm3DUZoNWzBKfvkOcgE0eo0BKcevLJzXOcAxuNrq
 /tgf8gA9cvtZ501PrnXCeYyob4nZGhamHotikXijRgN1yFxnTMKVZ64DXY0RsYKFP+2XFD/c+wN
 oSKYnHoQ==
X-Gm-Gg: AZFdTZeAkJ8YooYzWD0QMX7WTBhZUoPgenyugmWb0JKQr/Nbj2Z81C26ZxwVttFw8fp
 D/Flue5uyQeuapF7KJTGPiOXBIPfLQT8MQRg77P5MVXyFdPWbMGY3gGtge43spHqx/4pQ8IRCBJ
 qY6XREvaFT/gqa0oJF/x6B0Gt+MuoxzKT088k5tzKFoGjOZgrNLXOwZxhuBggElbx0M1dT/Svub
 mGycSJ1LVckoFv6ruUIteePP5/1mvFTNjJ5aE6bPDvsvosmq8VKEY+vxAmJpJoinzcWE7ve4usQ
 IHAddOJsNEihVV48Va7RGqT8zeYBwvAXjeRrl2aTm+fRxyDWoXtkzUomJPvLMwZyswaGcox+CXz
 QHPQPq5YDzaPAAdkIobpdC4e2pt5R1JN1LwpPhlb4dt5b5KPXyHISJ+9dL7CCh/oh1efE2zmUzs
 Dgjk+Pv2DWauOnyjIJiaiecjI0A1tFZ+gV9/qXapYc2WGFOgfAGTotMoGs9HdSRNNbBPfOUllA3
 l6vSgqGZtwaDX25TkLz6MftADnBbmJIaYejJiJL6bn6nKYQbN5/CCACRpMDbqtG0HzweFtTuM0O
 Ysixe0m8xueyUL8HpXePlFDPb+t53HMxUPb2dZYjT/kd99yRO7D2VDniZEpTkbsXaDgcLBh/QQ+
 gk72EyQZIAV/2YcbmMRGDNypJ5BMPA08RLQoj502V2+fsz7MLf+7jfjSHf46q+oyY8qo3Lqgduk
 uENulvQtul3QaHVh0=
X-Received: by 2002:a05:600c:5cb:b0:4bc:1c8b:64b5 with SMTP id
 5b1f17b1804b1-4bc28324e0cmr6828305e9.3.1796940896393; 
 Thu, 10 Dec 2026 14:14:56 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e342fc23f8sm1178633f8f.51.2026.12.10.14.14.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 14:14:56 -0800 (PST)
X-Google-Original-From: "Frank Lichtenheld (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Thu, 10 Dec 2026 22:14:55 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I0b6b511695ffe5064f97bb736ed998e2d2e342af
X-Gerrit-Change-Number: 2419
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2419?usp=email>
X-Gerrit-Commit: 22c6ce88738f057c04176eadb8117eee0c03f876
References: <gerrit.1796940890000.I0b6b511695ffe5064f97bb736ed998e2d2e342af@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2OTQwODkwMDAwLkkwYjZiNTExNjk1ZmZlNTA2NGY5N2JiNzM2ZWQ5OThlMmQyZTM0MmFmQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <e443ac5b96d5be71136517b46a097914c4e337ab-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xbmPn-000000007Wq-09xH
Subject: [Openvpn-devel] [S] Change in openvpn[master]: platform: Fix flags
 type in platform_gen_path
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
Content-Type: multipart/mixed; boundary="===============5349636666137112237=="
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============5349636666137112237==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="HLgTSsGxWJA="; charset=UTF-8

--HLgTSsGxWJA=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2419?usp=3Demail

to review the following change=2E
=


Change subject: platform: Fix flags type in platform_gen_path
=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

platform: Fix flags ty=
pe in platform_gen_path

To avoid sign conversion warnings=2E

Change-Id: I=
0b6b511695ffe5064f97bb736ed998e2d2e342af
Signed-off-by: Frank Lichtenheld <=
frank@lichtenheld=2Ecom>
---
M src/openvpn/platform=2Ec
1 file changed, 6 i=
nsertions(+), 13 deletions(-)



  git pull ssh://gerrit=2Eopenvpn=2Enet:29=
418/openvpn refs/changes/19/2419/1

diff --git a/src/openvpn/platform=2Ec b=
/src/openvpn/platform=2Ec
index e10161f=2E=2E9b15762 100644
--- a/src/openv=
pn/platform=2Ec
+++ b/src/openvpn/platform=2Ec
@@ -76,11 +76,6 @@
 
 /* Get=
/Set UID of process */
 
-#if defined(__GNUC__) || defined(__clang__)
-#pra=
gma GCC diagnostic push
-#pragma GCC diagnostic ignored "-Wsign-conversion"=

-#endif
-
 bool
 platform_user_get(const char *username, struct platform_s=
tate_user *state)
 {
@@ -622,11 +617,13 @@
 platform_gen_path(const char *d=
irectory, const char *filename, struct gc_arena *gc)
 {
 #ifdef _WIN32
-   =
 const int CC_PATH_RESERVED =3D CC_LESS_THAN | CC_GREATER_THAN | CC_COLON |=
 CC_DOUBLE_QUOTE
-                                 | CC_SLASH | CC_BACKSLAS=
H | CC_PIPE | CC_QUESTION_MARK
-                                 | CC_ASTER=
ISK;
+    const unsigned int CC_PATH_RESERVED =3D CC_LESS_THAN | CC_GREATER=
_THAN
+                                          | CC_COLON | CC_DOUBLE_QUO=
TE
+                                          | CC_SLASH | CC_BACKSLASH
+  =
                                        | CC_PIPE | CC_QUESTION_MARK
+     =
                                     | CC_ASTERISK;
 #else
-    const int C=
C_PATH_RESERVED =3D CC_SLASH;
+    const unsigned int CC_PATH_RESERVED =3D =
CC_SLASH;
 #endif
 
     if (!gc)
@@ -663,10 +660,6 @@
     }
 }
 
-#if def=
ined(__GNUC__) || defined(__clang__)
-#pragma GCC diagnostic pop
-#endif
-
=
 bool
 platform_absolute_pathname(const char *pathname)
 {

-- 
To view, vi=
sit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2419?usp=3Demail
To unsubscr=
ibe, or for help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet=
/settings?usp=3Demail

Gerrit-MessageType: newchange
Gerrit-Project: openvp=
n
Gerrit-Branch: master
Gerrit-Change-Id: I0b6b511695ffe5064f97bb736ed998e2=
d2e342af
Gerrit-Change-Number: 2419
Gerrit-PatchSet: 1
Gerrit-Owner: Frank =
Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-o=
penvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourc=
eforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>

--HLgTSsGxWJA=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Frank Lichtenheld would like =
Arne Schwabe to <strong>review</strong> this change=2E
</p><p><a href=3D"ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2419?usp=3Demail">View Change</a><=
/p><pre class=3D"blocks" style=3D"font-family: monospace,monospace; white-s=
pace: pre-wrap;">platform: Fix flags type in platform_gen_path<br><br>To av=
oid sign conversion warnings=2E<br><br>Change-Id: I0b6b511695ffe5064f97bb73=
6ed998e2d2e342af<br>Signed-off-by: Frank Lichtenheld &lt;frank@lichtenheld=
=2Ecom&gt;<br>---<br>M src/openvpn/platform=2Ec<br>1 file changed, 6 insert=
ions(+), 13 deletions(-)<br><br></pre><pre class=3D"blocks" style=3D"font-f=
amily: monospace,monospace; white-space: pre-wrap;">git pull ssh://gerrit=
=2Eopenvpn=2Enet:29418/openvpn refs/changes/19/2419/1</pre><pre style=3D"fo=
nt-family: monospace,monospace; white-space: pre-wrap;"><span>diff --git a/=
src/openvpn/platform=2Ec b/src/openvpn/platform=2Ec</span><br><span>index e=
10161f=2E=2E9b15762 100644</span><br><span>--- a/src/openvpn/platform=2Ec</=
span><br><span>+++ b/src/openvpn/platform=2Ec</span><br><span>@@ -76,11 +76=
,6 @@</span><br><span> </span><br><span> /* Get/Set UID of process */</span=
><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-#if defin=
ed(__GNUC__) || defined(__clang__)</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-#pragma GCC diagnostic push</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-#pragma GCC diagnostic ignored &quot;-Wsign-conversion&q=
uot;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#endif</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span> bool</span><br=
><span> platform_user_get(const char *username, struct platform_state_user =
*state)</span><br><span> {</span><br><span>@@ -622,11 +617,13 @@</span><br>=
<span> platform_gen_path(const char *directory, const char *filename, struc=
t gc_arena *gc)</span><br><span> {</span><br><span> #ifdef _WIN32</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-    const int CC_PATH_RESERVED =
=3D CC_LESS_THAN | CC_GREATER_THAN | CC_COLON | CC_DOUBLE_QUOTE</span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-                                 =
| CC_SLASH | CC_BACKSLASH | CC_PIPE | CC_QUESTION_MARK</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-                                 | CC_ASTE=
RISK;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    const unsi=
gned int CC_PATH_RESERVED =3D CC_LESS_THAN | CC_GREATER_THAN</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+                                  =
        | CC_COLON | CC_DOUBLE_QUOTE</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+                                          | CC_SLASH | CC_=
BACKSLASH</span><br><span style=3D"color: hsl(120, 100%, 40%);">+          =
                                | CC_PIPE | CC_QUESTION_MARK</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+                                  =
        | CC_ASTERISK;</span><br><span> #else</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-    const int CC_PATH_RESERVED =3D CC_SLASH;</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    const unsigned int CC_=
PATH_RESERVED =3D CC_SLASH;</span><br><span> #endif</span><br><span> </span=
><br><span>     if (!gc)</span><br><span>@@ -663,10 +660,6 @@</span><br><sp=
an>     }</span><br><span> }</span><br><span> </span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-#if defined(__GNUC__) || defined(__clang__)</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-#pragma GCC diagnostic pop</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-#endif</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-</span><br><span> bool</span><br><span=
> platform_absolute_pathname(const char *pathname)</span><br><span> {</span=
><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/op=
envpn/+/2419?usp=3Demail">change 2419</a>=2E To unsubscribe, or for help wr=
iting mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/setting=
s?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=
=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://=
schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eop=
envpn=2Enet/c/openvpn/+/2419?usp=3Demail"/><meta itemprop=3D"name" content=
=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-Message=
Type: newchange </div>
<div style=3D"display:none"> Gerrit-Project: openvpn=
 </div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div styl=
e=3D"display:none"> Gerrit-Change-Id: I0b6b511695ffe5064f97bb736ed998e2d2e3=
42af </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2419 </div>
=
<div style=3D"display:none"> Gerrit-PatchSet: 1 </div>
<div style=3D"displa=
y:none"> Gerrit-Owner: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </=
div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-op=
envpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: open=
vpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=
=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=
=2Eorg&gt; </div>

</body></html>
--HLgTSsGxWJA=--


--===============5349636666137112237==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============5349636666137112237==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============5349636666137112237==--

