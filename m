Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3ADEA606A31A
	for <openvpn-devel@archiver.kernel.org>; Sat, 26 Dec 2026 12:28:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=IZTJWJZe;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=DJnLBrA2;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=kie2Czao;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=HlJbrSoE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=nG3oxQ8j0sLjJRM2T0XazKWn3W2fS9BMEriEUr3Cwhs=; b=IZTJWJZeqTJNMTKJIaoyRTszDp
	b2EcYMIXcd9LJmReNP/8MNBG7n+duJFU7hKV4TaYyxI6pvNtkvKdf/GlLSr4LNblgLDZ/lGRLpJ0Z
	yc//tG5jnOMMmitu2/IPsOev9zhe56p+ndVGALW+A8N0A73D9/35w+G4sHgmVUDPIa+g=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xhQtF-000000005N6-3tMA;
	Sat, 26 Dec 2026 12:28:49 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xhQtE-000000005Mp-0E2P
 for openvpn-devel@lists.sourceforge.net;
 Sat, 26 Dec 2026 12:28:48 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=XCUvMjoedpE+EDfh6VpIi3RDfm55aFVgPRRlwBBTaWU=; b=DJnLBrA2gloSvxeCSmmu0J/nzV
 i5SsC2sSsedqgDan4xq2D56J5CaGgX4S9D05nBKhNlhUgZsIGH3uIdHUFOcUs01zjcmbHY97pzvmi
 WMUCCYl8IeUKrwl/18dJ9rUkGsE0tV8LVivycOOQDS20hSuNrRznaFzdolRdbTwU5RYM=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=XCUvMjoedpE+EDfh6VpIi3RDfm55aFVgPRRlwBBTaWU=; b=kie2CzaoX9ZihslqBeyRKCbj6D
 AYu2GwperLDcsV5752sCXTJhSymhQKte1Ee2B+a24kEpFDQMdCfvO419Bo1YNNzR8wZcMEs0c4hE1
 I7nNbeUPfArwSBpMC1BbxdAmyTNTTkiKBKWh8Gikli3DzS6gMglxSq4P9D8HOVtxotKA=;
Received: from mail-wr1-f45.google.com ([209.85.221.45])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xhQtC-000000003mg-2yND for openvpn-devel@lists.sourceforge.net;
 Sat, 26 Dec 2026 12:28:47 +0000
Received: by mail-wr1-f45.google.com with SMTP id
 ffacd0b85a97d-4eff4679153so3312121f8f.2
 for <openvpn-devel@lists.sourceforge.net>;
 Sat, 26 Dec 2026 04:28:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798288120; x=1798892920; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=XCUvMjoedpE+EDfh6VpIi3RDfm55aFVgPRRlwBBTaWU=;
 b=HlJbrSoEzhRwt/yqFdY7RCxh5DK8Lknln2luQnk6MykkHACgNZvTuedabUFW5dsH/e
 /kOkhiNuPtLb4mdWtor8tMl1KIhi53CZIIND1c2eKU08qhVAnh1DnFR7ru9Wrjnp937r
 BAXTwe7JYPaCvbO9wZPtdI+W92SrjgCW9Dq8JluMso8jG+JmRyOSZPIW+HcLiCEaOgQA
 C8UbxOHRdwjzzAOQRGzP8VNV6wvJvWmL/65lUZp4ReVP8MnBuqbM7h0yiWD7JGFYfu26
 P8BpKkBQVlSfJmbD/TLbaa271gyL+LdgNigJofvBgOujP2nEeRCkR+ob4BS8GFCZmRn/
 J/3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798288120; x=1798892920;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=XCUvMjoedpE+EDfh6VpIi3RDfm55aFVgPRRlwBBTaWU=;
 b=UztcnmjX45SzsEEfTIkC5ip/99tVo7JPpUU82mGT00ZGWrxh245thOYm4s0oftS6+R
 smnuQe1kXAvoEVRdjC3YqpsW7p0ik/TerkgGaKa/m92ltYspflDo0CFxXCwK3gbECkvi
 VkXulTMOi1+Q3/akntlhdjrWNoOoLWlCpn5FDiHB5mieydxQSY5RzkXvnEWHc9lU7w/P
 3JYcOQTg+Mb2GgYqAxnBanzE90y13kI538sbKPmZ+GQNkpNUoxk9+15ZmeJeIc7zIOhN
 WP9MzrMxk+NRIK7NHAxJMAskKb+PKkgpol0w99nmvmTCeH68Fbm1WJld2MJWA+TeBTxv
 2rPw==
X-Gm-Message-State: AB4q+uFZ198FOX8evEwi66h89+6YaR+gCIBFkIQ7EGw1dSkmBVd6LJbE
 BTzf6DE8pBdG54Qs70bV4pXpPinQDWpZGRMrYCtqJvl7W/bKpUg+bIE2vz2RQw//D5ON6t6VUlN
 5y667DDwvrrfyy50RM2deUuUTzoNvtzgC3FaIsfqWoxB8s+1ryA+bFd+fMCT4Bd5lpm/6YWzxaN
 B5t7i84Q==
X-Gm-Gg: AZFdTZen1IW1wmDZXGzryNSeapKoKcnfmbr2gep7Rq5EKkHvG1XpTaEhaoyXtOfCeTG
 vvkHFwFrhfe+MizL/dvAP6r62l4kZ8F3nXrZE9Djk2zCpAod9DvF9sWChhSCsT15/KG5lt7IPIk
 QWTGbfRhHrI2/hyukq5R5gT1bNBNOCs6sEd3onWg3YG7ZFxuoP7Ly3afGgjUUt1xrfOeeu9xEVU
 vZ9iSNcUD4bPxwuj66fFeVTsHe0JmLBvWCZr551IBOwxl0QTB1agzGkq4gsIsT0RGxUnIloZ+J4
 u7nvdWhB6BvdU0q4jYKFEJApSO29K37FshpuHdjVRBgJcA5mowE1AIfBLE0AybpM8CQag1r7f61
 KjMXV3/R2ZAlZQo1EngYsV6MGZg5TMZqRB85dme1MEnLCVn5uuDx62FXoR6RzhX52iyGApM2YFm
 PPbRLVUrHljo/IEYOw4DQFGq3SG5Ds2aiTMzXgYEiWnR6sMU2xgaPVFBR4hbazRzVs8DjAS85kR
 byU4IlOB8cmElV8NkadeQo0GUV1OF6ZOnPNrGOxW3edW2GxxAD/qRARRehSL0hgAzTclOgfI49Y
 ra/+S98wn2lyBKUewFygFygInHgrmdek6gCXg7gFf0u7ebJd63M5+dzdmdq6S0LNDDJRL/4ALkV
 u8aCKvFo9koE4EaX9vCHQEtn6o0guG2uk4Rg26gA4cfdTxf8CcBmoTV1WLPUocy/mSijz0mbdQS
 gGMDBaEM5rc+6Bh04RuXvh3F2zL6tUZdrvuWIx0g==
X-Received: by 2002:a05:600c:3b01:b0:4bd:8f32:ac1a with SMTP id
 5b1f17b1804b1-4bdcf8c75bfmr241120615e9.13.1798288120011; 
 Sat, 26 Dec 2026 04:28:40 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae2f95dcsm574068485e9.7.2026.12.26.04.28.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 04:28:39 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?Camilo_Andr=C3=A9s_Mendoza_Pava_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sat, 26 Dec 2026 12:28:39 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I204ff1bae076f7388409fc3fe5de239deb310f42
X-Gerrit-Change-Number: 2488
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2488?usp=email>
X-Gerrit-Commit: 6d5e9d52bceffbabfc027f8b8a06b4ce7e995e84
References: <gerrit.1798288118000.I204ff1bae076f7388409fc3fe5de239deb310f42@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4Mjg4MTE4MDAwLkkyMDRmZjFiYWUwNzZmNzM4ODQwOWZjM2ZlNWRlMjM5ZGViMzEwZjQyQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <bfe30350b7fc4bb41e82730d8cb9800eb708d3c1-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xhQtC-000000003mg-2yND
Subject: [Openvpn-devel] [M] Change in openvpn[master]: push: only accept
 complete numbers for timeouts sent by the server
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
Content-Type: multipart/mixed; boundary="===============0922576886173930220=="
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============0922576886173930220==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="dZP/WhshDkY="; charset=UTF-8

--dZP/WhshDkY=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2488?usp=3Demail

to review the following change=2E
=


Change subject: push: only accept complete numbers for timeouts sent by t=
he server
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

p=
ush: only accept complete numbers for timeouts sent by the server

The "tim=
eout" of AUTH_PENDING and the "backoff" of AUTH_FAILED,TEMP
were read with =
sscanf(), which stops at the first character that does
not fit and does not=
 report numbers that are too large=2E "backoff
42abc" was used as 42 and "t=
imeout -60" became 4294967236, which then
was reduced to the longest time t=
hat the client is willing to wait=2E

Parse the backoff with atoi_constrain=
ed()=2E As before, an invalid
backoff is logged and ignored, and the flags =
after it are still used=2E

Move the parsing of the timeout to parse_auth_p=
ending_timeout() in
options_util=2Ec, next to parse_auth_failed_temp(), so =
that it can be
tested, and use positive_atoll() for it=2E The client limits=
 the timeout
anyway, so a number that is larger than an unsigned int is cap=
ped and
not refused=2E An invalid timeout is logged and ignored, which leav=
es
the default of --hand-window=2E

Neither case ends the connection attemp=
t=2E The backoff is written by
the administrator of the server, e=2Eg=2E in=
 a script: "backoff 42 " with
a space at the end was accepted before and is=
 now ignored, so the
client uses its own delay=2E

Tested with a client and=
 a server that sends chosen values: 5 of 14
checks failed before, none with=
 the change=2E

Assisted-by: Claude Code:claude-opus-5-6
Change-Id: I204ff1=
bae076f7388409fc3fe5de239deb310f42
Signed-off-by: Camilo Andr=C3=A9s Mendoz=
a Pava <camilomendoza=2Edev@outlook=2Ecom>
Co-Authored-By: Claude Opus 5=2E=
6 <noreply@anthropic=2Ecom>
Claude-Session: https://claude=2Eai/code/sessio=
n_0194Lx4Qj2w4EgeFxwakRVsr
---
M src/openvpn/options_util=2Ec
M src/openvpn=
/options_util=2Eh
M src/openvpn/push=2Ec
M tests/unit_tests/openvpn/test_mi=
sc=2Ec
4 files changed, 86 insertions(+), 3 deletions(-)



  git pull ssh:=
//gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/88/2488/1

diff --git a=
/src/openvpn/options_util=2Ec b/src/openvpn/options_util=2Ec
index eb1e864=
=2E=2E4f6f50a 100644
--- a/src/openvpn/options_util=2Ec
+++ b/src/openvpn/o=
ptions_util=2Ec
@@ -54,9 +54,9 @@
         {
             if (!strncmp(toke=
n, "backoff ", strlen("backoff ")))
             {
-                if (ssc=
anf(token, "backoff %d", &o->server_backoff_time) !=3D 1)
+                =
if (!atoi_constrained(token + strlen("backoff "), &o->server_backoff_time,
=
+                                      "AUTH_FAIL,TEMP backoff", 0, INT_MAX=
, D_PUSH))
                 {
-                    msg(D_PUSH, "invalid AUT=
H_FAIL,TEMP flag: %s", token);
                     o->server_backoff_time =
=3D 0;
                 }
             }
@@ -102,6 +102,22 @@
 }
 
 bool
+p=
arse_auth_pending_timeout(const char *keyword, unsigned int *timeout)
+{
+ =
   const char *prefix =3D "timeout ";
+    int64_t value;
+
+    if (strncm=
p(keyword, prefix, strlen(prefix)) !=3D 0
+        || !positive_atoll(keywo=
rd + strlen(prefix), &value, "AUTH_PENDING timeout", D_PUSH))
+    {
+     =
   return false;
+    }
+
+    *timeout =3D (value > UINT_MAX) ? UINT_MAX :=
 (unsigned int)value;
+    return true;
+}
+
+bool
 valid_integer(const cha=
r *str, bool positive)
 {
     char *endptr;
diff --git a/src/openvpn/optio=
ns_util=2Eh b/src/openvpn/options_util=2Eh
index e9c037d=2E=2E2ea7d2fe 1006=
44
--- a/src/openvpn/options_util=2Eh
+++ b/src/openvpn/options_util=2Eh
@@=
 -28,6 +28,19 @@
 
 const char *parse_auth_failed_temp(struct options *o, c=
onst char *reason);
 
+/**
+ * Parses the "timeout" keyword of an AUTH_PEND=
ING message=2E
+ *
+ * A number that does not fit into an unsigned int is r=
eplaced by UINT_MAX, the
+ * caller limits the timeout anyway=2E
+ *
+ * @p=
aram keyword   a single keyword of the message, e=2Eg=2E "timeout 60"
+ * @=
param timeout   set to the timeout in seconds, not changed on error
+ *
+ *=
 @return \c true if the keyword is a valid timeout, \c false otherwise
+ */=

+bool parse_auth_pending_timeout(const char *keyword, unsigned int *timeou=
t);
+
 
 /** Checks if the string is a valid integer by checking if it can =
be
  *  converted to an integer */
diff --git a/src/openvpn/push=2Ec b/src/=
openvpn/push=2Ec
index 99cf4e0=2E=2E76037a2 100644
--- a/src/openvpn/push=
=2Ec
+++ b/src/openvpn/push=2Ec
@@ -380,7 +380,7 @@
 
     while (buf_parse=
(&buf, ',', line, sizeof(line)))
     {
-        if (sscanf(line, "timeout =
%u", server_timeout) !=3D 1)
+        if (!parse_auth_pending_timeout(line,=
 server_timeout))
         {
             msg(D_PUSH, "ignoring AUTH_PENDIN=
G parameter: %s", line);
         }
diff --git a/tests/unit_tests/openvpn/t=
est_misc=2Ec b/tests/unit_tests/openvpn/test_misc=2Ec
index 854362a=2E=2E31=
01052 100644
--- a/tests/unit_tests/openvpn/test_misc=2Ec
+++ b/tests/unit_=
tests/openvpn/test_misc=2Ec
@@ -123,6 +123,58 @@
     assert_int_equal(o=2E=
server_backoff_time, 77);
 }
 
+static void
+test_auth_fail_temp_invalid_ba=
ckoff(void **state)
+{
+    const char *invalid[] =3D {
+        "[backoff =
42abc,advance no]", "[backoff abc,advance no]", "[backoff -42,advance no]",=

+        "[backoff ,advance no]", "[backoff 4294967338,advance no]" /* 2**=
32 + 42 */
+    };
+
+    for (size_t i =3D 0; i < SIZE(invalid); i++)
+   =
 {
+        struct options o;
+        CLEAR(o);
+        o=2Eserver_backof=
f_time =3D 23;
+
+        /* the invalid flag is ignored, the flag after it=
 is still used */
+        parse_auth_failed_temp(&o, invalid[i]);
+       =
 assert_int_equal(o=2Eserver_backoff_time, 0);
+        assert_true(o=2Eno_=
advance);
+    }
+
+    struct options o;
+    CLEAR(o);
+    parse_auth_fa=
iled_temp(&o, "[backoff 2147483647]");
+    assert_int_equal(o=2Eserver_bac=
koff_time, INT_MAX);
+}
+
+static void
+test_auth_pending_timeout(void **st=
ate)
+{
+    unsigned int timeout =3D 23;
+
+    assert_true(parse_auth_pen=
ding_timeout("timeout 60", &timeout));
+    assert_int_equal(timeout, 60);
=
+    assert_true(parse_auth_pending_timeout("timeout 0", &timeout));
+    a=
ssert_int_equal(timeout, 0);
+    assert_true(parse_auth_pending_timeout("t=
imeout 4294967295", &timeout));
+    assert_int_equal(timeout, UINT_MAX);
+=
    /* 2**32 + 60, larger than unsigned int */
+    assert_true(parse_auth_=
pending_timeout("timeout 4294967356", &timeout));
+    assert_int_equal(tim=
eout, UINT_MAX);
+
+    const char *invalid[] =3D { "timeout 60abc", "timeo=
ut abc", "timeout -60", "timeout ", "timeout",
+                           =
   "timeout60", "timeout 60 70", "foo 60", "" };
+
+    for (size_t i =3D 0=
; i < SIZE(invalid); i++)
+    {
+        timeout =3D 23;
+        assert_f=
alse(parse_auth_pending_timeout(invalid[i], &timeout));
+        assert_int=
_equal(timeout, 23);
+    }
+}
+
 
 struct word
 {
@@ -586,6 +638,8 @@
    =
 cmocka_unit_test(test_auth_fail_temp_no_flags),
     cmocka_unit_test(test=
_auth_fail_temp_flags),
     cmocka_unit_test(test_auth_fail_temp_flags_msg=
),
+    cmocka_unit_test(test_auth_fail_temp_invalid_backoff),
+    cmocka_=
unit_test(test_auth_pending_timeout),
     cmocka_unit_test(test_list),
   =
  cmocka_unit_test(test_atoi_variants),
     cmocka_unit_test(schedule_test=
),

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2488?usp=
=3Demail
To unsubscribe, or for help writing mail filters, visit https://ge=
rrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: newchange
Ge=
rrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I204ff1bae076=
f7388409fc3fe5de239deb310f42
Gerrit-Change-Number: 2488
Gerrit-PatchSet: 1
=
Gerrit-Owner: Camilo Andr=C3=A9s Mendoza Pava <camilomendoza=2Edev@outlook=
=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-C=
C: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention=
: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>

--dZP/WhshDkY=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Camilo Andr=C3=A9s Mendoza Pa=
va would like Arne Schwabe to <strong>review</strong> this change=2E
</p><p=
><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2488?usp=3Demail">Vi=
ew Change</a></p><pre class=3D"blocks" style=3D"font-family: monospace,mono=
space; white-space: pre-wrap;">push: only accept complete numbers for timeo=
uts sent by the server<br><br>The &quot;timeout&quot; of AUTH_PENDING and t=
he &quot;backoff&quot; of AUTH_FAILED,TEMP<br>were read with sscanf(), whic=
h stops at the first character that does<br>not fit and does not report num=
bers that are too large=2E &quot;backoff<br>42abc&quot; was used as 42 and =
&quot;timeout -60&quot; became 4294967236, which then<br>was reduced to the=
 longest time that the client is willing to wait=2E<br><br>Parse the backof=
f with atoi_constrained()=2E As before, an invalid<br>backoff is logged and=
 ignored, and the flags after it are still used=2E<br><br>Move the parsing =
of the timeout to parse_auth_pending_timeout() in<br>options_util=2Ec, next=
 to parse_auth_failed_temp(), so that it can be<br>tested, and use positive=
_atoll() for it=2E The client limits the timeout<br>anyway, so a number tha=
t is larger than an unsigned int is capped and<br>not refused=2E An invalid=
 timeout is logged and ignored, which leaves<br>the default of --hand-windo=
w=2E<br><br>Neither case ends the connection attempt=2E The backoff is writ=
ten by<br>the administrator of the server, e=2Eg=2E in a script: &quot;back=
off 42 &quot; with<br>a space at the end was accepted before and is now ign=
ored, so the<br>client uses its own delay=2E<br><br>Tested with a client an=
d a server that sends chosen values: 5 of 14<br>checks failed before, none =
with the change=2E<br><br>Assisted-by: Claude Code:claude-opus-5-6<br>Chang=
e-Id: I204ff1bae076f7388409fc3fe5de239deb310f42<br>Signed-off-by: Camilo An=
dr=C3=A9s Mendoza Pava &lt;camilomendoza=2Edev@outlook=2Ecom&gt;<br>Co-Auth=
ored-By: Claude Opus 5=2E6 &lt;noreply@anthropic=2Ecom&gt;<br>Claude-Sessio=
n: https://claude=2Eai/code/session_0194Lx4Qj2w4EgeFxwakRVsr<br>---<br>M sr=
c/openvpn/options_util=2Ec<br>M src/openvpn/options_util=2Eh<br>M src/openv=
pn/push=2Ec<br>M tests/unit_tests/openvpn/test_misc=2Ec<br>4 files changed,=
 86 insertions(+), 3 deletions(-)<br><br></pre><pre class=3D"blocks" style=
=3D"font-family: monospace,monospace; white-space: pre-wrap;">git pull ssh:=
//gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/88/2488/1</pre><pre sty=
le=3D"font-family: monospace,monospace; white-space: pre-wrap;"><span>diff =
--git a/src/openvpn/options_util=2Ec b/src/openvpn/options_util=2Ec</span><=
br><span>index eb1e864=2E=2E4f6f50a 100644</span><br><span>--- a/src/openvp=
n/options_util=2Ec</span><br><span>+++ b/src/openvpn/options_util=2Ec</span=
><br><span>@@ -54,9 +54,9 @@</span><br><span>         {</span><br><span>   =
          if (!strncmp(token, &quot;backoff &quot;, strlen(&quot;backoff &q=
uot;)))</span><br><span>             {</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-                if (sscanf(token, &quot;backoff %d&quot;, =
&amp;o-&gt;server_backoff_time) !=3D 1)</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+                if (!atoi_constrained(token + strlen(&q=
uot;backoff &quot;), &amp;o-&gt;server_backoff_time,</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+                                      &qu=
ot;AUTH_FAIL,TEMP backoff&quot;, 0, INT_MAX, D_PUSH))</span><br><span>     =
            {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        =
            msg(D_PUSH, &quot;invalid AUTH_FAIL,TEMP flag: %s&quot;, token)=
;</span><br><span>                     o-&gt;server_backoff_time =3D 0;</sp=
an><br><span>                 }</span><br><span>             }</span><br><s=
pan>@@ -102,6 +102,22 @@</span><br><span> }</span><br><span> </span><br><sp=
an> bool</span><br><span style=3D"color: hsl(120, 100%, 40%);">+parse_auth_=
pending_timeout(const char *keyword, unsigned int *timeout)</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    const char *prefix =3D &quot;timeout &quot;;</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    int64_t value;</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    if (strncmp(keyword, prefix, strlen(pref=
ix)) !=3D 0</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
|| !positive_atoll(keyword + strlen(prefix), &amp;value, &quot;AUTH_PENDING=
 timeout&quot;, D_PUSH))</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        r=
eturn false;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    *timeout =3D (value &gt; UINT_MAX) ?=
 UINT_MAX : (unsigned int)value;</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    return true;</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+bool</span><br><span> valid=
_integer(const char *str, bool positive)</span><br><span> {</span><br><span=
>     char *endptr;</span><br><span>diff --git a/src/openvpn/options_util=
=2Eh b/src/openvpn/options_util=2Eh</span><br><span>index e9c037d=2E=2E2ea7=
d2fe 100644</span><br><span>--- a/src/openvpn/options_util=2Eh</span><br><s=
pan>+++ b/src/openvpn/options_util=2Eh</span><br><span>@@ -28,6 +28,19 @@</=
span><br><span> </span><br><span> const char *parse_auth_failed_temp(struct=
 options *o, const char *reason);</span><br><span> </span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+/**</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+ * Parses the &quot;timeout&quot; keyword of an AUTH_PEND=
ING message=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+ * A number that does =
not fit into an unsigned int is replaced by UINT_MAX, the</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+ * caller limits the timeout anyway=
=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+ * @param keyword   a single keyw=
ord of the message, e=2Eg=2E &quot;timeout 60&quot;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+ * @param timeout   set to the timeout in=
 seconds, not changed on error</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+ *</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * @re=
turn \c true if the keyword is a valid timeout, \c false otherwise</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+ */</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+bool parse_auth_pending_timeout(const char *=
keyword, unsigned int *timeout);</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+</span><br><span> </span><br><span> /** Checks if the string i=
s a valid integer by checking if it can be</span><br><span>  *  converted t=
o an integer */</span><br><span>diff --git a/src/openvpn/push=2Ec b/src/ope=
nvpn/push=2Ec</span><br><span>index 99cf4e0=2E=2E76037a2 100644</span><br><=
span>--- a/src/openvpn/push=2Ec</span><br><span>+++ b/src/openvpn/push=2Ec<=
/span><br><span>@@ -380,7 +380,7 @@</span><br><span> </span><br><span>     =
while (buf_parse(&amp;buf, &#39;,&#39;, line, sizeof(line)))</span><br><spa=
n>     {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        if (s=
scanf(line, &quot;timeout %u&quot;, server_timeout) !=3D 1)</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+        if (!parse_auth_pending_tim=
eout(line, server_timeout))</span><br><span>         {</span><br><span>    =
         msg(D_PUSH, &quot;ignoring AUTH_PENDING parameter: %s&quot;, line)=
;</span><br><span>         }</span><br><span>diff --git a/tests/unit_tests/=
openvpn/test_misc=2Ec b/tests/unit_tests/openvpn/test_misc=2Ec</span><br><s=
pan>index 854362a=2E=2E3101052 100644</span><br><span>--- a/tests/unit_test=
s/openvpn/test_misc=2Ec</span><br><span>+++ b/tests/unit_tests/openvpn/test=
_misc=2Ec</span><br><span>@@ -123,6 +123,58 @@</span><br><span>     assert_=
int_equal(o=2Eserver_backoff_time, 77);</span><br><span> }</span><br><span>=
 </span><br><span style=3D"color: hsl(120, 100%, 40%);">+static void</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+test_auth_fail_temp_invali=
d_backoff(void **state)</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    const char=
 *invalid[] =3D {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
      &quot;[backoff 42abc,advance no]&quot;, &quot;[backoff abc,advance no=
]&quot;, &quot;[backoff -42,advance no]&quot;,</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+        &quot;[backoff ,advance no]&quot;, &quot=
;[backoff 4294967338,advance no]&quot; /* 2**32 + 42 */</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    };</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    for (size_t i =3D 0; i &lt; SIZE(invalid); i++)</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+        struct options o;</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+        CLEAR(o);</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+        o=2Eserver_backoff_time =3D 23;</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+        /* the invalid flag is ignored, the flag=
 after it is still used */</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+        parse_auth_failed_temp(&amp;o, invalid[i]);</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+        assert_int_equal(o=2Eserver_=
backoff_time, 0);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
      assert_true(o=2Eno_advance);</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct options=
 o;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    CLEAR(o);</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    parse_auth_failed_=
temp(&amp;o, &quot;[backoff 2147483647]&quot;);</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    assert_int_equal(o=2Eserver_backoff_time, I=
NT_MAX);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+static void</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+test_auth_pending_timeout(void **state)</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    unsigned int timeout =3D 23;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    assert_true(parse_auth_pending_timeout(&quot;timeout 60&=
quot;, &amp;timeout));</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    assert_int_equal(timeout, 60);</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    assert_true(parse_auth_pending_timeout(&quot;timeout =
0&quot;, &amp;timeout));</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    assert_int_equal(timeout, 0);</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    assert_true(parse_auth_pending_timeout(&quot;timeout=
 4294967295&quot;, &amp;timeout));</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    assert_int_equal(timeout, UINT_MAX);</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    /* 2**32 + 60, larger than unsigned=
 int */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_t=
rue(parse_auth_pending_timeout(&quot;timeout 4294967356&quot;, &amp;timeout=
));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_e=
qual(timeout, UINT_MAX);</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    const char=
 *invalid[] =3D { &quot;timeout 60abc&quot;, &quot;timeout abc&quot;, &quot=
;timeout -60&quot;, &quot;timeout &quot;, &quot;timeout&quot;,</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+                              &q=
uot;timeout60&quot;, &quot;timeout 60 70&quot;, &quot;foo 60&quot;, &quot;&=
quot; };</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    for (size_t i =3D 0; i &lt=
; SIZE(invalid); i++)</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        time=
out =3D 23;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
assert_false(parse_auth_pending_timeout(invalid[i], &amp;timeout));</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+        assert_int_equal(ti=
meout, 23);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+</span><br><span> </span><br><span> stru=
ct word</span><br><span> {</span><br><span>@@ -586,6 +638,8 @@</span><br><s=
pan>     cmocka_unit_test(test_auth_fail_temp_no_flags),</span><br><span>  =
   cmocka_unit_test(test_auth_fail_temp_flags),</span><br><span>     cmocka=
_unit_test(test_auth_fail_temp_flags_msg),</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    cmocka_unit_test(test_auth_fail_temp_invalid_bac=
koff),</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    cmocka_un=
it_test(test_auth_pending_timeout),</span><br><span>     cmocka_unit_test(t=
est_list),</span><br><span>     cmocka_unit_test(test_atoi_variants),</span=
><br><span>     cmocka_unit_test(schedule_test),</span><br></pre><p>To view=
, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2488?usp=3Dem=
ail">change 2488</a>=2E To unsubscribe, or for help writing mail filters, v=
isit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settin=
gs</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><=
div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewActio=
n"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/=
+/2488?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div=
></div>

<div style=3D"display:none"> Gerrit-MessageType: newchange </div>
=
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"d=
isplay:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Ger=
rit-Change-Id: I204ff1bae076f7388409fc3fe5de239deb310f42 </div>
<div style=
=3D"display:none"> Gerrit-Change-Number: 2488 </div>
<div style=3D"display:=
none"> Gerrit-PatchSet: 1 </div>
<div style=3D"display:none"> Gerrit-Owner:=
 Camilo Andr=C3=A9s Mendoza Pava &lt;camilomendoza=2Edev@outlook=2Ecom&gt; =
</div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-=
openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: op=
envpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div sty=
le=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc254=
9=2Eorg&gt; </div>

</body></html>
--dZP/WhshDkY=--


--===============0922576886173930220==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============0922576886173930220==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============0922576886173930220==--

