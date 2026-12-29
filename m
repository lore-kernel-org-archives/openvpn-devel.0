Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8131606A31F
	for <openvpn-devel@archiver.kernel.org>; Tue, 29 Dec 2026 22:35:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Ac9LupdX;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=B4kqRwzi;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=i9kYOdmE;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=X4WDNekO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=BZuAZ+0a+iKXhbhDnv/0fSc5Ea79prr1pKHUY0hMcGU=; b=Ac9LupdX/o70s7I3lVlkab1Ha1
	qDT3UOLl9mPc5eDlXoH0LOZyGUxcKsk9YUe49oH6Nn4bNa6G175sLFQ1yyeWSiURDJ0PxwltItsx2
	p/aNLjn4KB69lsVaRG2dOS8PYivte29G6UcaHhHrHD4+dXBbEmNNvc6wux8GWOQuCdJo=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xifme-000000007wQ-0ePe;
	Tue, 29 Dec 2026 22:35:08 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xifmc-000000007wH-3BFY
 for openvpn-devel@lists.sourceforge.net;
 Tue, 29 Dec 2026 22:35:06 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=2m8vqbnhmnxsl5KxKnTjhhlYRQ6DMZeGnk8X8CRl0T8=; b=B4kqRwziVUDDF1mwPJX8el6gsy
 kPaEw34T1jbnuU05gMZpN7NW5tUDqvv0OcBf08EV2aWUtnccWEEiG1CEPQFe+Xy1cMhj4RdM7LbiV
 GhfC/Pj6u6q6QtDh8PGf6uuVMFF6GLBn0MU53p1Y83LTRTlG7j1ipQLl7MHKVbGQ5IdA=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=2m8vqbnhmnxsl5KxKnTjhhlYRQ6DMZeGnk8X8CRl0T8=; b=i9kYOdmE3r7jd+92IL+mI+pZGX
 HKVKWAv9sTNdpYm3c7UU4gWMKulokYJaOhGHT/5+TQbA8yB/gSh4h//EEk6kLQRQ5Hd6xNpmXlofe
 ZoWEd5h/DRy+KXhtCU5TwojQH9oD2PM4ryuWEKF7elcSGwIbv4vYFF9BiBlhPbT8r67c=;
Received: from mail-wr1-f46.google.com ([209.85.221.46])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xifmb-000000007tL-1YA6 for openvpn-devel@lists.sourceforge.net;
 Tue, 29 Dec 2026 22:35:06 +0000
Received: by mail-wr1-f46.google.com with SMTP id
 ffacd0b85a97d-4ef905a69b2so4224056f8f.1
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 29 Dec 2026 14:35:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798583699; x=1799188499; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=2m8vqbnhmnxsl5KxKnTjhhlYRQ6DMZeGnk8X8CRl0T8=;
 b=X4WDNekOrX4yCUVv7X1LH63H/OYjdL6DgCdJ/SASV+QHHhPSFCb/8ar7dUqs4Oz3m5
 wwU+ETbdhzLqvtNNDb18fG7l5LMiOV+HzNN4HMjRlsltTJ001h0NUJRpu4hJVZ+uG/kX
 I4WWdta2efEdGAVYdwy5ngQcswFeQucmnLqW4ECvI0jjKg2KjapR6OqXoC7piT2Mps5T
 uuXQKvr7eyT9OchOpFFdly0EjuBQCbh+yIQYxc/UDYQcsQHsSXqiQzBlHf1giuPH68Bm
 X1ThS8ez7m1J//NYnDaCzA6/ubLA/17hHJEBYZE75DdOcwx5iKOu3rIOAkXnCHGTjY8U
 eE3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798583699; x=1799188499;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=2m8vqbnhmnxsl5KxKnTjhhlYRQ6DMZeGnk8X8CRl0T8=;
 b=Kult3jlkzQyphXu09peuR2aOp9dGl3X9c8mIDGKnoAjLJSMOBMJVqSc5e2HuZLPcuA
 z7CI9ilk/BZlPwnipwJ1/1Lk7u1Q141i+2DYNOl4z8gh3VNsntiTrN7Z9VmPz4X/Y7C4
 R9ov7Cu4sQlFuPqtZjXN5BtnE1bgjRNxf8BehXMdOXz/IrFuvpRZgm4vLmY+HaJ3dGBd
 vlrnXv1jy4pV/N1Fp7NaLFoyJR8ZyF36DehJHf71y6VCG0U7nFHjQ5BTcBZ2iGCEnwx0
 vQYdKNjy+TQb7s9YBrYZ0EgYd2X4hfzCGyLTMSfqbHFMoRgUrWmCMKTbxpsL0ogyBgCV
 loPA==
X-Gm-Message-State: AB4q+uFDHFkmwRVfZQanZAvkwxw/TIl6KIjorC5YjtoIfQHXJsRuM536
 T0ZXnIYG1XBv155KaYYcheB7WZlWepJ9TY5ZpbB/xfzfclboP83AJq15SB2hCmLwawpLfYSJTQw
 iF702aDyvC6+/LNHJfZ6MNVMweZTYD9L8XgasVzKhWGZimVNNp90B8/CRqIzVcw0gLE8WagaYcE
 UTKW3baQ==
X-Gm-Gg: AZFdTZcNq+vUNOt0TAwnNZeGpyc4MkFzKk/tMdDs2pP8mGrHV+bYZUjl9/9PMEqzdtR
 DLQiYVZZYcHrYOZNTyTejMtLcOGMvWANZBUPbqIlojWzifuvPuCb88BcC1db66SzMasDY1tI2yZ
 pPRt4RJg/NKR/1V5Kr2kjZRXvYly43yw+kBAVWVBjo9Bzl872uDEDfbDK9XSW0aWuGPYuCp5p0X
 gquKdqqCyMPvusT2Fdf16TdxCmWmdXlJyj1M58ngFBvBCk9UtA/3LPRMiDJEJO1pLz5rjGznBsg
 4jnqtw6j9L1XaNbK5dOD5pRTtDNjy+L+7rTArK76h6EHD4HCaIdIalDFvhxVT0iqrlaOzu99plQ
 vyNzGHm1FDGXtcTjGIlCAYZz6SXMGGq3Ce9yIr0/UGsaUaEXlmj2IMi9meEbntXdA9o3LJ0pdqO
 5j75FH45XoMxMciodG4hghccuS7zP5RiWnBYXove9Lc/iFP7qvu6WjpikodUM9VW6sI2vOqBz5h
 7/dh9SsEwuvLyHAa7w+XA+4kIdrOD4zQkHdcuQFwV02wenyntmyMzXR5qvsRHDRSMn3VIiieH8E
 mBiB/AnlTjDVd2scKpJsIa/BJAuloSfDxrZWtKtgMvPtDkBosEYYDUG+A92fLYnEZQJzand5nrA
 /cxhL5NH6ziSnses5Yyaz0zmlMpIR05I76zRMt7mju6nswU70EdXNLFQ2pvl8SUxFNW1V75aoqa
 fTcbx6mqb+9oE3WV5IXgjyatlCWTXFKrrThagbQA==
X-Received: by 2002:a05:600c:e554:b0:4bd:ccde:eb3f with SMTP id
 5b1f17b1804b1-4bdcf8b8a85mr339991405e9.30.1798583698591; 
 Tue, 29 Dec 2026 14:34:58 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4effa7a9f11sm47206869f8f.15.2026.12.29.14.34.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 14:34:58 -0800 (PST)
X-Google-Original-From: "Hansaem Wi (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 29 Dec 2026 22:34:57 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: Ide614435b233911582577eedb5e8a53ceb5850d3
X-Gerrit-Change-Number: 2505
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2505?usp=email>
X-Gerrit-Commit: 042006c314b45d5c648ab3fedba8513611f03863
References: <gerrit.1798583696000.Ide614435b233911582577eedb5e8a53ceb5850d3@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4NTgzNjk2MDAwLklkZTYxNDQzNWIyMzM5MTE1ODI1NzdlZWRiNWU4YTUzY2ViNTg1MGQzQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <2dc7a778976b0ef8567ac08590cdea55de9b007a-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xifmb-000000007tL-1YA6
Subject: [Openvpn-devel] [S] Change in openvpn[master]: options: constrain a
 pushed route metric to a non-negative integer
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Hansaem Wi \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: hansaemw@gmail.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Hansaem Wi \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============5181554178005113286=="
X-Spam-Status: No, score=-14.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============5181554178005113286==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="V7mErbSwpnU="; charset=UTF-8

--V7mErbSwpnU=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2505?usp=3Demail

to review the following change=2E
=


Change subject: options: constrain a pushed route metric to a non-negativ=
e integer
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

o=
ptions: constrain a pushed route metric to a non-negative integer

A route =
metric comes from the server, through "route" and "route-ipv6"
in a push re=
ply=2E init_route() and init_route_ipv6() read it with atoi(),
which report=
s no error for a string that does not fit an int: the value
is taken modulo=
 2^32 and stored=2E The "< 0" check that follows catches
the half of those =
that land on a negative number and misses the rest=2E

Measured with a serv=
er and a client of this tree talking over loopback,
--dev null and --route-=
noexec, with the stored metric printed from
init_route(); three runs of eac=
h case:

  pushed metric   stored before    route taken
  42              4=
2               yes
  2147483647      2147483647       yes
  2147483648    =
  -2147483648      no, "must be >=3D 0"
  4294967296      0                =
yes, with a metric of 0

Same results for route-ipv6=2E The last line is th=
e one that matters: the
client installs a route with a metric the server di=
d not ask for, and
nothing reports it=2E

valid_integer() is already in opt=
ions_util=2Ec and already used for pushed
values elsewhere=2E It rejects tr=
ailing garbage and anything outside the
int range instead of wrapping it=2E=
 The message now says what is actually
required, since "must be >=3D 0" doe=
s not describe "4294967296"=2E

With this change the same 24 runs turn down=
 2147483648 and 4294967296 in
all three iterations of both families, accept=
 42 and 2147483647, and the
tunnel still comes up in all of them=2E

networ=
king_testdriver builds route=2Ec, so it needs options_util=2Ec for
valid_in=
teger(); without that line it does not link=2E

The route parsing path has =
no unit test harness to extend here:
test_route=2Ec covers the pure helpers=
, and init_route_ipv6_list() opens a
netlink socket, so the loopback pair a=
bove is the check=2E

Change-Id: Ide614435b233911582577eedb5e8a53ceb5850d3
=
Signed-off-by: Hansaem Wi <hansaemw@gmail=2Ecom>
Assisted-by: Claude Code:c=
laude-opus-5
---
M src/openvpn/route=2Ec
M tests/unit_tests/openvpn/Makefil=
e=2Eam
2 files changed, 12 insertions(+), 6 deletions(-)



  git pull ssh:=
//gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/05/2505/1

diff --git a=
/src/openvpn/route=2Ec b/src/openvpn/route=2Ec
index f77d55a=2E=2Ee8da1d4 1=
00644
--- a/src/openvpn/route=2Ec
+++ b/src/openvpn/route=2Ec
@@ -42,6 +42,=
7 @@
 #include "options=2Eh"
 #include "networking=2Eh"
 #include "integer=
=2Eh"
+#include "options_util=2Eh"
 #include "resolve=2Eh"
 
 #include "mem=
dbg=2Eh"
@@ -398,13 +399,15 @@
     r->metric =3D 0;
     if (is_route_parm=
_defined(ro->metric))
     {
-        r->metric =3D atoi(ro->metric);
-    =
    if (r->metric < 0)
+        if (!valid_integer(ro->metric, true))
     =
    {
-            msg(M_WARN, PACKAGE_NAME " ROUTE: route metric for netwo=
rk %s (%s) must be >=3D 0",
+            msg(M_WARN,
+                PACKA=
GE_NAME " ROUTE: route metric for network %s (%s) must be a"
+             =
                " non-negative integer",
                 ro->network, ro->=
metric);
             goto fail;
         }
+        r->metric =3D atoi(ro-=
>metric);
         r->flags |=3D RT_METRIC_DEFINED;
     }
     else if (rl=
->spec=2Eflags & RTSA_DEFAULT_METRIC)
@@ -455,13 +458,15 @@
     r6->metric=
 =3D -1;
     if (is_route_parm_defined(r6o->metric))
     {
-        r6->m=
etric =3D atoi(r6o->metric);
-        if (r6->metric < 0)
+        if (!val=
id_integer(r6o->metric, true))
         {
-            msg(M_WARN, PACKAGE_=
NAME " ROUTE: route metric for network %s (%s) must be >=3D 0",
+          =
  msg(M_WARN,
+                PACKAGE_NAME " ROUTE: route metric for netwo=
rk %s (%s) must be a"
+                             " non-negative integer"=
,
                 r6o->prefix, r6o->metric);
             goto fail;
     =
    }
+        r6->metric =3D atoi(r6o->metric);
         r6->flags |=3D RT=
_METRIC_DEFINED;
     }
     else if (rl6->spec_flags & RTSA_DEFAULT_METRIC=
)
diff --git a/tests/unit_tests/openvpn/Makefile=2Eam b/tests/unit_tests/op=
envpn/Makefile=2Eam
index de498d2=2E=2E8c8e32b 100644
--- a/tests/unit_test=
s/openvpn/Makefile=2Eam
+++ b/tests/unit_tests/openvpn/Makefile=2Eam
@@ -23=
5,6 +235,7 @@
 	mock_management=2Ec \
 	$(top_srcdir)/src/compat/compat-str=
lcpy=2Ec \
 	$(top_srcdir)/src/openvpn/networking_sitnl=2Ec \
+	$(top_srcdi=
r)/src/openvpn/options_util=2Ec \
 	$(top_srcdir)/src/openvpn/route=2Ec \
 =
	$(top_srcdir)/src/openvpn/env_set=2Ec \
 	$(top_srcdir)/src/openvpn/run_co=
mmand=2Ec \

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/=
2505?usp=3Demail
To unsubscribe, or for help writing mail filters, visit ht=
tps://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: newc=
hange
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Ide61=
4435b233911582577eedb5e8a53ceb5850d3
Gerrit-Change-Number: 2505
Gerrit-Patc=
hSet: 1
Gerrit-Owner: Hansaem Wi <hansaemw@gmail=2Ecom>
Gerrit-Reviewer: Ar=
ne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-d=
evel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvp=
n@rfc2549=2Eorg>

--V7mErbSwpnU=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Hansaem Wi would like Arne Sc=
hwabe to <strong>review</strong> this change=2E
</p><p><a href=3D"https://g=
errit=2Eopenvpn=2Enet/c/openvpn/+/2505?usp=3Demail">View Change</a></p><pre=
 class=3D"blocks" style=3D"font-family: monospace,monospace; white-space: p=
re-wrap;">options: constrain a pushed route metric to a non-negative intege=
r<br><br>A route metric comes from the server, through &quot;route&quot; an=
d &quot;route-ipv6&quot;<br>in a push reply=2E init_route() and init_route_=
ipv6() read it with atoi(),<br>which reports no error for a string that doe=
s not fit an int: the value<br>is taken modulo 2^32 and stored=2E The &quot=
;&lt; 0&quot; check that follows catches<br>the half of those that land on =
a negative number and misses the rest=2E<br><br>Measured with a server and =
a client of this tree talking over loopback,<br>--dev null and --route-noex=
ec, with the stored metric printed from<br>init_route(); three runs of each=
 case:<br><br>  pushed metric   stored before    route taken<br>  42       =
       42               yes<br>  2147483647      2147483647       yes<br>  =
2147483648      -2147483648      no, &quot;must be &gt;=3D 0&quot;<br>  429=
4967296      0                yes, with a metric of 0<br><br>Same results f=
or route-ipv6=2E The last line is the one that matters: the<br>client insta=
lls a route with a metric the server did not ask for, and<br>nothing report=
s it=2E<br><br>valid_integer() is already in options_util=2Ec and already u=
sed for pushed<br>values elsewhere=2E It rejects trailing garbage and anyth=
ing outside the<br>int range instead of wrapping it=2E The message now says=
 what is actually<br>required, since &quot;must be &gt;=3D 0&quot; does not=
 describe &quot;4294967296&quot;=2E<br><br>With this change the same 24 run=
s turn down 2147483648 and 4294967296 in<br>all three iterations of both fa=
milies, accept 42 and 2147483647, and the<br>tunnel still comes up in all o=
f them=2E<br><br>networking_testdriver builds route=2Ec, so it needs option=
s_util=2Ec for<br>valid_integer(); without that line it does not link=2E<br=
><br>The route parsing path has no unit test harness to extend here:<br>tes=
t_route=2Ec covers the pure helpers, and init_route_ipv6_list() opens a<br>=
netlink socket, so the loopback pair above is the check=2E<br><br>Change-Id=
: Ide614435b233911582577eedb5e8a53ceb5850d3<br>Signed-off-by: Hansaem Wi &l=
t;hansaemw@gmail=2Ecom&gt;<br>Assisted-by: Claude Code:claude-opus-5<br>---=
<br>M src/openvpn/route=2Ec<br>M tests/unit_tests/openvpn/Makefile=2Eam<br>=
2 files changed, 12 insertions(+), 6 deletions(-)<br><br></pre><pre class=
=3D"blocks" style=3D"font-family: monospace,monospace; white-space: pre-wra=
p;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/05/250=
5/1</pre><pre style=3D"font-family: monospace,monospace; white-space: pre-w=
rap;"><span>diff --git a/src/openvpn/route=2Ec b/src/openvpn/route=2Ec</spa=
n><br><span>index f77d55a=2E=2Ee8da1d4 100644</span><br><span>--- a/src/ope=
nvpn/route=2Ec</span><br><span>+++ b/src/openvpn/route=2Ec</span><br><span>=
@@ -42,6 +42,7 @@</span><br><span> #include &quot;options=2Eh&quot;</span><=
br><span> #include &quot;networking=2Eh&quot;</span><br><span> #include &qu=
ot;integer=2Eh&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+#include &quot;options_util=2Eh&quot;</span><br><span> #include &quot;reso=
lve=2Eh&quot;</span><br><span> </span><br><span> #include &quot;memdbg=2Eh&=
quot;</span><br><span>@@ -398,13 +399,15 @@</span><br><span>     r-&gt;metr=
ic =3D 0;</span><br><span>     if (is_route_parm_defined(ro-&gt;metric))</s=
pan><br><span>     {</span><br><span style=3D"color: hsl(0, 100%, 40%);">- =
       r-&gt;metric =3D atoi(ro-&gt;metric);</span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-        if (r-&gt;metric &lt; 0)</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+        if (!valid_integer(ro-&gt;metri=
c, true))</span><br><span>         {</span><br><span style=3D"color: hsl(0,=
 100%, 40%);">-            msg(M_WARN, PACKAGE_NAME &quot; ROUTE: route met=
ric for network %s (%s) must be &gt;=3D 0&quot;,</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+            msg(M_WARN,</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+                PACKAGE_NAME &quot; ROUTE=
: route metric for network %s (%s) must be a&quot;</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+                             &quot; non-nega=
tive integer&quot;,</span><br><span>                 ro-&gt;network, ro-&gt=
;metric);</span><br><span>             goto fail;</span><br><span>         =
}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        r-&gt;metr=
ic =3D atoi(ro-&gt;metric);</span><br><span>         r-&gt;flags |=3D RT_ME=
TRIC_DEFINED;</span><br><span>     }</span><br><span>     else if (rl-&gt;s=
pec=2Eflags &amp; RTSA_DEFAULT_METRIC)</span><br><span>@@ -455,13 +458,15 @=
@</span><br><span>     r6-&gt;metric =3D -1;</span><br><span>     if (is_ro=
ute_parm_defined(r6o-&gt;metric))</span><br><span>     {</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-        r6-&gt;metric =3D atoi(r6o-&gt;m=
etric);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        if (r6=
-&gt;metric &lt; 0)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
        if (!valid_integer(r6o-&gt;metric, true))</span><br><span>         =
{</span><br><span style=3D"color: hsl(0, 100%, 40%);">-            msg(M_WA=
RN, PACKAGE_NAME &quot; ROUTE: route metric for network %s (%s) must be &gt=
;=3D 0&quot;,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
      msg(M_WARN,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
              PACKAGE_NAME &quot; ROUTE: route metric for network %s (%s) m=
ust be a&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
                        &quot; non-negative integer&quot;,</span><br><span>=
                 r6o-&gt;prefix, r6o-&gt;metric);</span><br><span>         =
    goto fail;</span><br><span>         }</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+        r6-&gt;metric =3D atoi(r6o-&gt;metric);</span=
><br><span>         r6-&gt;flags |=3D RT_METRIC_DEFINED;</span><br><span>  =
   }</span><br><span>     else if (rl6-&gt;spec_flags &amp; RTSA_DEFAULT_ME=
TRIC)</span><br><span>diff --git a/tests/unit_tests/openvpn/Makefile=2Eam b=
/tests/unit_tests/openvpn/Makefile=2Eam</span><br><span>index de498d2=2E=2E=
8c8e32b 100644</span><br><span>--- a/tests/unit_tests/openvpn/Makefile=2Eam=
</span><br><span>+++ b/tests/unit_tests/openvpn/Makefile=2Eam</span><br><sp=
an>@@ -235,6 +235,7 @@</span><br><span> 	mock_management=2Ec \</span><br><s=
pan> 	$(top_srcdir)/src/compat/compat-strlcpy=2Ec \</span><br><span> 	$(top=
_srcdir)/src/openvpn/networking_sitnl=2Ec \</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+	$(top_srcdir)/src/openvpn/options_util=2Ec \</span=
><br><span> 	$(top_srcdir)/src/openvpn/route=2Ec \</span><br><span> 	$(top_=
srcdir)/src/openvpn/env_set=2Ec \</span><br><span> 	$(top_srcdir)/src/openv=
pn/run_command=2Ec \</span><br></pre><p>To view, visit <a href=3D"https://g=
errit=2Eopenvpn=2Enet/c/openvpn/+/2505?usp=3Demail">change 2505</a>=2E To u=
nsubscribe, or for help writing mail filters, visit <a href=3D"https://gerr=
it=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope =
itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"ac=
tion" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" hr=
ef=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2505?usp=3Demail"/><meta i=
temprop=3D"name" content=3D"View Change"/></div></div>

<div style=3D"displ=
ay:none"> Gerrit-MessageType: newchange </div>
<div style=3D"display:none">=
 Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch:=
 master </div>
<div style=3D"display:none"> Gerrit-Change-Id: Ide614435b233=
911582577eedb5e8a53ceb5850d3 </div>
<div style=3D"display:none"> Gerrit-Cha=
nge-Number: 2505 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 1 </d=
iv>
<div style=3D"display:none"> Gerrit-Owner: Hansaem Wi &lt;hansaemw@gmai=
l=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwa=
be &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> G=
errit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </d=
iv>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-op=
envpn@rfc2549=2Eorg&gt; </div>

</body></html>
--V7mErbSwpnU=--


--===============5181554178005113286==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============5181554178005113286==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============5181554178005113286==--

