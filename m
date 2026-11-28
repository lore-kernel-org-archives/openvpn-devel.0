Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CF6B606A329
	for <openvpn-devel@archiver.kernel.org>; Sat, 28 Nov 2026 21:52:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=LknI/6SK;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=moZveD4J;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=BJIJqFve;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=d0IKnum3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=HoatXf64f35w/OzKHrVhF/AXhNQcOr+IPp0jJ1ob6PI=; b=LknI/6SK3714oYN8dxA8r946mz
	vmORjuq4D9EawMrMYMRppRPsdErrLS+MR31mirvNX3sWq711m83khs43eKY8XkR30Dfq5WbW0prhD
	xy1sjZvIJs5qSwcReYHcAc9hxctcPlyMLIBHCYwutJ2v3Z6uWf3xoNogVewug5BJn6Bg=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xXQLr-000000002pw-0WRj;
	Sat, 28 Nov 2026 21:52:59 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xXQLp-000000002pg-1muX
 for openvpn-devel@lists.sourceforge.net;
 Sat, 28 Nov 2026 21:52:57 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=tOUI84OMuFnGBGJJLt2rvlGlCGwCruH9RfHMX5c7wTM=; b=moZveD4J3V8x248oPnQ/Ud2wiH
 NdhJjNeiPdxY1ZBliZA8/i9TrKIHCkklGJyXr8H9KdAYSp/7oejtPbSdh8akZkh4Ov/pZjcIIzf9C
 19ythHJyrooUYpGBjkLNkLwC/EruJRjic4ksdRVrTw8MxCVfPV6/DyeBegkFyBQoriFk=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=tOUI84OMuFnGBGJJLt2rvlGlCGwCruH9RfHMX5c7wTM=; b=BJIJqFveavlgDHzkF4R3PfOBzc
 fbF3CctTx5cTmNpDd7ltK/U6y7hyJ18uMTzbJi0gLlNNICzhtgwZtWQ+xOoZVXPq7+XziLG4KH9vC
 biCsIdJcS8Q2yrSd3neYYZKrxOzk8xdyd2pxevEwvkST+sl12H7tdx40RrsK2HyCh/M4=;
Received: from mail-wr1-f47.google.com ([209.85.221.47])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xXQLh-000000003rM-3TQF for openvpn-devel@lists.sourceforge.net;
 Sat, 28 Nov 2026 21:52:57 +0000
Received: by mail-wr1-f47.google.com with SMTP id
 ffacd0b85a97d-490d59c3edaso6217493f8f.1
 for <openvpn-devel@lists.sourceforge.net>;
 Sat, 28 Nov 2026 13:52:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1795902763; x=1796507563; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=tOUI84OMuFnGBGJJLt2rvlGlCGwCruH9RfHMX5c7wTM=;
 b=d0IKnum3NuyGxgZzr9sRnWetSDwwAebilIpISgpLAZSjqAvv2wVDFvjvTyxFVTXpkM
 6/KgISaLYK0xTw8RRAh6EXFBf4iGgeJ901Bau0Pc8TnKpvKHdz2M5yYPSEFB7ULQWZLJ
 NEq+zDCfm3IxOoposMfBPaOH24IIC3Xnz0J6RKeeyre62s8FLKIGEjQMRujgP7sDH+QW
 PCNHMh4AJHAMbkywN1b+HuuOmnoGOhmw/Dg/iE5A8w2GhtAL6eUVT20mUAUQ3hUUK7M5
 M5m82/gqCoxMoUT6ljkS7OVaQPXEjbQwblZoJFCJFczicwtfy6OHPMVaWnFtcdERpCEf
 5gLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795902763; x=1796507563;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=tOUI84OMuFnGBGJJLt2rvlGlCGwCruH9RfHMX5c7wTM=;
 b=KHBF9X8e25E98hBS+qiJXMg5Pkt+hmdjgFszG1DXsX5p61qwU4CbEOFHdpfC+HF4VC
 /sGtHhjBqyz9adPA2KKxcmLXaIzUUf4kPbBOViFDUjk3L/tXDDV9GQ/VIBaOvzH74WQl
 9iPdFAfM/lDRe/MjsaX/yv+ZDutMsZYl8ZOqPZ+KG0dSu4J4O8SSFZgrbtY+mi5pjg+k
 qQp7CiCNPzte/5fQbERJInnojktULexEc/OXTg3AniRwSqQ3aTO+Y24DxJr+l/fyMRwq
 VmOYDB2rGwa8iefwwwPOo5KEtIhbL2wAHYfmfUmmIH3j3d1vBNO0HSF77HoxK4rFKjGW
 nVqQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHrsjT5DehgjKYmjbabD7mNvaairr3TvQYUv7K4lhB0pdhGO5bUlU2nZSWb0DJr5JUPGIaippLJ9zVHjyCC@lists.sourceforge.net
X-Gm-Message-State: APuU4Z/bpK6z8xvpACxGX2nJiBxw33n7YQ1ky5CwHsJrLGq9Q4C5Ws1e
 slV+ViqSmcagpoHbcDhtaYiFz5YvElIqNx2XPUabcdVciYP3IzN6Es5s5Xcf2ABHblBCHQh7FXE
 023zfWsricGoH34juTXcVpU4h7W7O89iXXxkPI4bcmRojMcga2KFxu1h96YhdYASlg+Ek
X-Gm-Gg: AZFdTZdqlNv4HS5akBZP/Qv7IckhytbOK0eQoWe1eF0sQJJPOGk5p+1brdIUDNT3uf2
 VI5HUdXF3qZPOTI+0dHgmjVbU7BynDoTaTJtZ4MTvt11H/tSZmSDoAhOUvbHXfNmct+qVyHLH6J
 3YduSY/SXY7mfPLekHlL3UbQ62x4dmB2Wlj6z5PYpjq2JiGDWkRPxjfB0scLaAAYmTnuJh14Mw5
 g8bCK4V9VjdAwiNB5sOVHiZZgqVgIPlQRwsAEnlIQsHVmPPMJXqPVB1XFUPWOlrIYTyLp2UNm1C
 A60xNv8pIEVYNsM9zPwPxwpQR9nPYC+Bfly3G3Pk+z1aFggBMqUJzzQ8dJcr7bVh2q9UOB3kDau
 mzSP58YCwwnBL8s3L47UQ7HCH903EXfGuAN9ZySib4UGtUQ5GmwAJIfSSMfNx95PdMjwe9h6uYd
 tmBiOWofUNk8YVHguPCGTFT8cGCuqgC2oDZApEjKE1gdU5n/JKnqaS7oqcy7zA2JS9+OU4rRZ04
 vynLnabxEuZD8b+ufjEh4ZyPuVjSxPvJT1592DCTP/lPEvIU1VmCz42oKK/DV19TyzDnPLjZ7hO
 WtJzZBnLhm3rJw9DQADQN1dHMeC3Y7i81agCu8lZtp1zZI68qNnnFNUaqDrvHOUnjhhmDBeLddA
 KkXSHIfm3tXPkFbbHfJtNL4oeR/g9m4iSMVAYfV7wmvhXbiXrd5a2aCu697UDkbp9Jv2Z+cvi0t
 TK3jRCbds7EROdH/RywYlIFISz5mpbyj5rmivWMA==
X-Received: by 2002:a05:6000:230e:b0:491:eb12:e151 with SMTP id
 ffacd0b85a97d-4aa4e01e2dbmr77427668f8f.4.1795902762815; 
 Sat, 28 Nov 2026 13:52:42 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6a68048esm57837043f8f.29.2026.11.28.13.52.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 28 Nov 2026 13:52:42 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sat, 28 Nov 2026 21:52:42 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: merged
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I08a26d39f0e7c2fa910bcba574b34d29c8bb8aed
X-Gerrit-Change-Number: 2365
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2365?usp=email>
X-Gerrit-Commit: 97a1fdca341b2e6ae38cb20a1b2694209fe8b794
In-Reply-To: <gerrit.1795883372000.I08a26d39f0e7c2fa910bcba574b34d29c8bb8aed@gerrit.openvpn.net>
References: <gerrit.1795883372000.I08a26d39f0e7c2fa910bcba574b34d29c8bb8aed@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk1ODgzMzcyMDAwLkkwOGEyNmQzOWYwZTdjMmZhOTEwYmNiYTU3NGIzNGQyOWM4YmI4YWVkQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <864e1bda83a70a4cd91c2ca9c1495fef56214256-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xXQLh-000000003rM-3TQF
Subject: [Openvpn-devel] [XL] Change in openvpn[master]: Remove the obsolete
 debug/ valgrind helpers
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
Content-Type: multipart/mixed; boundary="===============0890840845889083923=="
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============0890840845889083923==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="b4QcNwxxmXg="; charset=UTF-8

--b4QcNwxxmXg=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has submitted this change=2E ( https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2365?usp=3Demail )

Change subject: Remove the obsolete debug/ =
valgrind helpers
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E

Remove the obsolete debug/ valgrind helpers

doval has been broken sin=
ce commit 34cb9132 ("build: standard directory
layout") moved it into debug=
/: it looks up valgrind-suppress and the
openvpn binary relative to debug/,=
 where neither exists=2E
valgrind-suppress was last updated in commit 3710e=
66e ("updated
valgrind-suppress for OpenSSL 0=2E9=2E8") and only matches gl=
ibc 2=2E5
objects=2E dovalns is a generic valgrind wrapper=2E

Drop the dir=
ectory, its EXTRA_DIST entry and the memdbg=2Eh references
to the suppressi=
ons file=2E

Change-Id: I08a26d39f0e7c2fa910bcba574b34d29c8bb8aed
Signed-of=
f-by: Razvan Cojocaru <razvanc@mailbox=2Eorg>
Acked-by: Gert Doering <gert@=
greenie=2Emuc=2Ede>
Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/=
2365
Message-Id: <20261128163241=2E32170-1-gert@greenie=2Emuc=2Ede>
URL: ht=
tps://lore=2Ekernel=2Eorg/openvpn-devel/20261128163241=2E32170-1-gert@green=
ie=2Emuc=2Ede
Signed-off-by: Gert Doering <gert@greenie=2Emuc=2Ede>
---
M M=
akefile=2Eam
D debug/doval
D debug/dovalns
D debug/valgrind-suppress
M src/=
openvpn/memdbg=2Eh
5 files changed, 3 insertions(+), 1,197 deletions(-)



=

diff --git a/Makefile=2Eam b/Makefile=2Eam
index d3910ed=2E=2Ea8afa8e 1006=
44
--- a/Makefile=2Eam
+++ b/Makefile=2Eam
@@ -42,7 +42,6 @@
 
 EXTRA_DIST =
=3D \
 	contrib \
-	debug \
 	ltrc=2Einc \
 	CMakeLists=2Etxt \
 	CMakePres=
ets=2Ejson \
diff --git a/debug/doval b/debug/doval
deleted file mode 10075=
5
index e215510=2E=2E0000000
--- a/debug/doval
+++ /dev/null
@@ -1,4 +0,0 @=
@
-#!/bin/bash
-PROGDIR=3D`dirname $0`
-unset LD_LIBRARY_PATH
-valgrind --t=
ool=3Dmemcheck --error-limit=3Dno --suppressions=3D$PROGDIR/debug/valgrind-=
suppress --gen-suppressions=3Dall --leak-check=3Dfull --show-reachable=3Dye=
s --num-callers=3D32 $PROGDIR/openvpn "$@"
diff --git a/debug/dovalns b/deb=
ug/dovalns
deleted file mode 100755
index 482ae3f=2E=2E0000000
--- a/debug/=
dovalns
+++ /dev/null
@@ -1,2 +0,0 @@
-#!/bin/bash
-valgrind --tool=3Dmemch=
eck --error-limit=3Dno --gen-suppressions=3Dall --leak-check=3Dfull --show-=
reachable=3Dyes --num-callers=3D32 $*
diff --git a/debug/valgrind-suppress =
b/debug/valgrind-suppress
deleted file mode 100644
index d7de12f=2E=2E00000=
00
--- a/debug/valgrind-suppress
+++ /dev/null
@@ -1,1182 +0,0 @@
-{
-   <i=
nsert a suppression name here>
-   Memcheck:Addr8
-   obj:/lib/ld-2=2E5=2Es=
o
-   obj:/lib/ld-2=2E5=2Eso
-   obj:/lib/ld-2=2E5=2Eso
-   obj:/lib/ld-2=
=2E5=2Eso
-   obj:/lib/ld-2=2E5=2Eso
-   obj:/lib/ld-2=2E5=2Eso
-   obj:/li=
b/ld-2=2E5=2Eso
-   obj:/lib/ld-2=2E5=2Eso
-   obj:/lib/ld-2=2E5=2Eso
-   o=
bj:/lib/ld-2=2E5=2Eso
-   obj:/lib/libc-2=2E5=2Eso
-   obj:/lib/ld-2=2E5=2E=
so
-   fun:__libc_dlopen_mode
-   fun:__nss_lookup_function
-   obj:/lib/li=
bc-2=2E5=2Eso
-   fun:getgrnam_r
-   fun:getgrnam
-   fun:get_group
-   fun=
:do_init_first_time
-   fun:init_instance
-   fun:init_instance_handle_sign=
als
-   fun:tunnel_server_tcp
-   fun:main
-}
-
-{
-   <insert a suppressio=
n name here>
-   Memcheck:Addr8
-   obj:/lib/ld-2=2E5=2Eso
-   obj:/lib/ld-=
2=2E5=2Eso
-   obj:/lib/ld-2=2E5=2Eso
-   obj:/lib/ld-2=2E5=2Eso
-   obj:/l=
ib/ld-2=2E5=2Eso
-   obj:/lib/ld-2=2E5=2Eso
-   obj:/lib/ld-2=2E5=2Eso
-   =
obj:/lib/ld-2=2E5=2Eso
-   obj:/lib/ld-2=2E5=2Eso
-   obj:/lib/ld-2=2E5=2Es=
o
-   obj:/lib/libc-2=2E5=2Eso
-   obj:/lib/ld-2=2E5=2Eso
-   fun:__libc_dl=
open_mode
-   fun:__nss_lookup_function
-   obj:/lib/libc-2=2E5=2Eso
-   fu=
n:getgrnam_r
-   fun:getgrnam
-   fun:get_group
-   fun:do_init_first_time
=
-   fun:init_instance
-   fun:init_instance_handle_signals
-   fun:tunnel_s=
erver_udp
-   fun:main
-}
-
-{
-   <insert a suppression name here>
-   Mem=
check:Addr8
-   obj:/lib/ld-2=2E5=2Eso
-   obj:/lib/ld-2=2E5=2Eso
-   obj:/=
lib/ld-2=2E5=2Eso
-   obj:/lib/ld-2=2E5=2Eso
-   obj:/lib/ld-2=2E5=2Eso
-  =
 obj:/lib/ld-2=2E5=2Eso
-   obj:/lib/ld-2=2E5=2Eso
-   obj:/lib/ld-2=2E5=2E=
so
-   obj:/lib/ld-2=2E5=2Eso
-   obj:/lib/ld-2=2E5=2Eso
-   obj:/lib/libc-=
2=2E5=2Eso
-   obj:/lib/ld-2=2E5=2Eso
-   fun:__libc_dlopen_mode
-   fun:__=
nss_lookup_function
-   obj:/lib/libc-2=2E5=2Eso
-   fun:getpwnam_r
-   fun=
:getpwnam
-   fun:get_user
-   fun:management_open
-   fun:open_management
=
-   fun:main
-}
-
-{
-   <insert a suppression name here>
-   Memcheck:Addr=
8
-   obj:/lib/ld-2=2E5=2Eso
-   obj:/lib/ld-2=2E5=2Eso
-   obj:/lib/ld-2=
=2E5=2Eso
-   obj:/lib/ld-2=2E5=2Eso
-   obj:/lib/ld-2=2E5=2Eso
-   obj:/li=
b/ld-2=2E5=2Eso
-   obj:/lib/ld-2=2E5=2Eso
-   obj:/lib/libc-2=2E5=2Eso
-  =
 obj:/lib/ld-2=2E5=2Eso
-   fun:__libc_dlopen_mode
-   fun:__nss_lookup_fun=
ction
-   fun:__nss_next
-   fun:gethostbyname_r
-   fun:gethostbyname
-   =
fun:getaddr
-   fun:resolve_remote
-   fun:link_socket_init_phase1
-   fun:=
init_instance
-   fun:init_instance_handle_signals
-   fun:main
-}
-
-{
-  =
 <insert a suppression name here>
-   Memcheck:Addr8
-   obj:/lib/ld-2=2E5=
=2Eso
-   obj:/lib/ld-2=2E5=2Eso
-   obj:/lib/ld-2=2E5=2Eso
-   obj:/lib/ld=
-2=2E5=2Eso
-   obj:/lib/ld-2=2E5=2Eso
-   obj:/lib/ld-2=2E5=2Eso
-   obj:/=
lib/ld-2=2E5=2Eso
-   obj:/lib/libc-2=2E5=2Eso
-   obj:/lib/ld-2=2E5=2Eso
-=
   fun:__libc_dlopen_mode
-   fun:__nss_lookup_function
-   obj:/lib/libc-2=
=2E5=2Eso
-   fun:gethostbyname_r
-   fun:gethostbyname
-   fun:getaddr
-  =
 fun:resolve_remote
-   fun:link_socket_init_phase1
-   fun:init_instance
-=
   fun:init_instance_handle_signals
-   fun:main
-}
-
-{
-   <insert a supp=
ression name here>
-   Memcheck:Addr8
-   obj:/lib/ld-2=2E5=2Eso
-   obj:/l=
ib/ld-2=2E5=2Eso
-   obj:/lib/ld-2=2E5=2Eso
-   obj:/lib/ld-2=2E5=2Eso
-   =
obj:/lib/ld-2=2E5=2Eso
-   obj:/lib/ld-2=2E5=2Eso
-   obj:/lib/ld-2=2E5=2Es=
o
-   obj:/lib/libdl-2=2E5=2Eso
-   obj:/lib/ld-2=2E5=2Eso
-   obj:/lib/lib=
dl-2=2E5=2Eso
-   fun:dlopen
-   fun:plugin_list_init
-   fun:init_plugins
=
-   fun:main
-}
-
-{
-   <insert a suppression name here>
-   Memcheck:Addr=
8
-   obj:/lib/ld-2=2E5=2Eso
-   obj:/lib/ld-2=2E5=2Eso
-   obj:/lib/ld-2=
=2E5=2Eso
-   obj:/lib/ld-2=2E5=2Eso
-   obj:/lib/ld-2=2E5=2Eso
-   obj:/li=
b/ld-2=2E5=2Eso
-   obj:/lib/libdl-2=2E5=2Eso
-   obj:/lib/ld-2=2E5=2Eso
- =
  obj:/lib/libdl-2=2E5=2Eso
-   fun:dlopen
-   fun:plugin_list_init
-   fun=
:init_plugins
-   fun:main
-}
-
-{
-   <insert a suppression name here>
-  =
 Memcheck:Addr8
-   obj:/lib/ld-2=2E5=2Eso
-   obj:/lib/ld-2=2E5=2Eso
-   o=
bj:/lib/ld-2=2E5=2Eso
-   obj:/lib/ld-2=2E5=2Eso
-   obj:/lib/libc-2=2E5=2E=
so
-   obj:/lib/libdl-2=2E5=2Eso
-   obj:/lib/ld-2=2E5=2Eso
-   obj:/lib/li=
bdl-2=2E5=2Eso
-   fun:dlsym
-   fun:libdl_resolve_symbol
-   fun:plugin_li=
st_init
-   fun:init_plugins
-   fun:main
-}
-
-{
-   <insert a suppression=
 name here>
-   Memcheck:Addr8
-   obj:/lib/ld-2=2E5=2Eso
-   obj:/lib/ld-2=
=2E5=2Eso
-   obj:/lib/ld-2=2E5=2Eso
-   obj:/lib/ld-2=2E5=2Eso
-   obj:/li=
b/libdl-2=2E5=2Eso
-   obj:/lib/ld-2=2E5=2Eso
-   obj:/lib/libdl-2=2E5=2Eso=

-   fun:dlopen
-   fun:plugin_list_init
-   fun:init_plugins
-   fun:main
=
-}
-
-{
-   <insert a suppression name here>
-   Memcheck:Addr8
-   obj:/li=
b/ld-2=2E7=2Eso
-   obj:/lib/ld-2=2E7=2Eso
-   obj:/lib/ld-2=2E7=2Eso
-   o=
bj:/lib/ld-2=2E7=2Eso
-   obj:/lib/ld-2=2E7=2Eso
-   obj:/lib/ld-2=2E7=2Eso=

-   obj:/lib/ld-2=2E7=2Eso
-   obj:/lib/ld-2=2E7=2Eso
-   obj:/lib/ld-2=2E=
7=2Eso
-   obj:/lib/ld-2=2E7=2Eso
-   obj:/lib/libc-2=2E7=2Eso
-   obj:/lib=
/ld-2=2E7=2Eso
-   fun:__libc_dlopen_mode
-   fun:__nss_lookup_function
-  =
 obj:/lib/libc-2=2E7=2Eso
-   fun:getgrnam_r
-   fun:getgrnam
-   fun:get_g=
roup
-   fun:do_init_first_time
-   fun:init_instance
-   fun:init_instance=
_handle_signals
-   fun:tunnel_server_tcp
-   fun:main
-}
-
-{
-   <insert =
a suppression name here>
-   Memcheck:Addr8
-   obj:/lib/ld-2=2E7=2Eso
-   =
obj:/lib/ld-2=2E7=2Eso
-   obj:/lib/ld-2=2E7=2Eso
-   obj:/lib/ld-2=2E7=2Es=
o
-   obj:/lib/ld-2=2E7=2Eso
-   obj:/lib/ld-2=2E7=2Eso
-   obj:/lib/ld-2=
=2E7=2Eso
-   obj:/lib/ld-2=2E7=2Eso
-   obj:/lib/ld-2=2E7=2Eso
-   obj:/li=
b/ld-2=2E7=2Eso
-   obj:/lib/libc-2=2E7=2Eso
-   obj:/lib/ld-2=2E7=2Eso
-  =
 fun:__libc_dlopen_mode
-   fun:__nss_lookup_function
-   obj:/lib/libc-2=
=2E7=2Eso
-   fun:getgrnam_r
-   fun:getgrnam
-   fun:get_group
-   fun:do_=
init_first_time
-   fun:init_instance
-   fun:init_instance_handle_signals
=
-   fun:tunnel_server_udp
-   fun:main
-}
-
-{
-   <insert a suppression na=
me here>
-   Memcheck:Addr8
-   obj:/lib/ld-2=2E7=2Eso
-   obj:/lib/ld-2=2E=
7=2Eso
-   obj:/lib/ld-2=2E7=2Eso
-   obj:/lib/ld-2=2E7=2Eso
-   obj:/lib/l=
d-2=2E7=2Eso
-   obj:/lib/ld-2=2E7=2Eso
-   obj:/lib/ld-2=2E7=2Eso
-   obj:=
/lib/ld-2=2E7=2Eso
-   obj:/lib/ld-2=2E7=2Eso
-   obj:/lib/ld-2=2E7=2Eso
- =
  obj:/lib/libc-2=2E7=2Eso
-   obj:/lib/ld-2=2E7=2Eso
-   fun:__libc_dlopen=
_mode
-   fun:__nss_lookup_function
-   obj:/lib/libc-2=2E7=2Eso
-   fun:ge=
tgrnam_r
-   fun:getgrnam
-   fun:get_group
-   fun:management_open
-   fun=
:open_management
-   fun:main
-}
-
-{
-   <insert a suppression name here>
=
-   Memcheck:Addr8
-   obj:/lib/ld-2=2E7=2Eso
-   obj:/lib/ld-2=2E7=2Eso
- =
  obj:/lib/ld-2=2E7=2Eso
-   obj:/lib/ld-2=2E7=2Eso
-   obj:/lib/ld-2=2E7=
=2Eso
-   obj:/lib/ld-2=2E7=2Eso
-   obj:/lib/ld-2=2E7=2Eso
-   obj:/lib/ld=
-2=2E7=2Eso
-   obj:/lib/ld-2=2E7=2Eso
-   obj:/lib/ld-2=2E7=2Eso
-   obj:/=
lib/libc-2=2E7=2Eso
-   obj:/lib/ld-2=2E7=2Eso
-   fun:__libc_dlopen_mode
-=
   fun:__nss_lookup_function
-   obj:/lib/libc-2=2E7=2Eso
-   fun:getpwnam_=
r
-   fun:getpwnam
-   fun:get_user
-   fun:management_open
-   fun:open_ma=
nagement
-   fun:main
-}
-
-{
-   <insert a suppression name here>
-   Memc=
heck:Cond
-   fun:BN_div
-   fun:BN_MONT_CTX_set
-   fun:BN_MONT_CTX_set_lo=
cked
-   obj:/usr/lib/libcrypto=2Eso=2E0=2E9=2E8
-   fun:RSA_verify
-   fun=
:EVP_VerifyFinal
-   fun:ASN1_item_verify
-   obj:/usr/lib/libcrypto=2Eso=
=2E0=2E9=2E8
-   fun:X509_verify_cert
-   fun:ssl_verify_cert_chain
-   fun=
:ssl3_get_client_certificate
-   fun:ssl3_accept
-   fun:ssl3_read_bytes
- =
  fun:ssl3_read
-   obj:/usr/lib/libssl=2Eso=2E0=2E9=2E8
-   fun:BIO_read
-=
   fun:bio_read
-   fun:tls_process
-   fun:tls_multi_process
-   fun:check=
_tls_dowork
-   fun:pre_select
-   fun:multi_process_post
-   fun:multi_pro=
cess_incoming_link
-   fun:multi_tcp_action
-}
-
-{
-   <insert a suppressi=
on name here>
-   Memcheck:Cond
-   fun:BN_div
-   fun:BN_MONT_CTX_set
-   =
fun:BN_MONT_CTX_set_locked
-   obj:/usr/lib/libcrypto=2Eso=2E0=2E9=2E8
-   =
fun:ssl3_ctx_ctrl
-   fun:init_ssl
-   fun:init_instance
-   fun:init_insta=
nce_handle_signals
-   fun:tunnel_server_tcp
-   fun:main
-}
-
-{
-   <inse=
rt a suppression name here>
-   Memcheck:Cond
-   fun:BN_div
-   fun:BN_MON=
T_CTX_set
-   fun:BN_MONT_CTX_set_locked
-   obj:/usr/lib/libcrypto=2Eso=2E=
0=2E9=2E8
-   fun:ssl3_ctx_ctrl
-   fun:init_ssl
-   fun:init_instance
-   =
fun:init_instance_handle_signals
-   fun:tunnel_server_udp
-   fun:main
-}
=
-
-{
-   <insert a suppression name here>
-   Memcheck:Cond
-   fun:BN_div
=
-   fun:BN_MONT_CTX_set
-   fun:BN_MONT_CTX_set_locked
-   obj:/usr/lib/lib=
crypto=2Eso=2E0=2E9=2E8
-   obj:/usr/lib/libcrypto=2Eso=2E0=2E9=2E8
-   fun=
:RSA_sign
-   fun:ssl3_send_server_key_exchange
-   fun:ssl3_accept
-   fun=
:ssl3_read_bytes
-   fun:ssl3_read
-   obj:/usr/lib/libssl=2Eso=2E0=2E9=2E8=

-   fun:BIO_read
-   fun:bio_read
-   fun:tls_process
-   fun:tls_multi_pr=
ocess
-   fun:check_tls_dowork
-   fun:pre_select
-   fun:multi_process_pos=
t
-   fun:multi_process_incoming_link
-   fun:multi_tcp_action
-   fun:tunn=
el_server_tcp
-   fun:main
-}
-
-{
-   <insert a suppression name here>
-  =
 Memcheck:Cond
-   fun:BN_div
-   fun:BN_MONT_CTX_set
-   fun:BN_mod_exp_mo=
nt
-   fun:BN_BLINDING_create_param
-   fun:RSA_setup_blinding
-   obj:/usr=
/lib/libcrypto=2Eso=2E0=2E9=2E8
-   obj:/usr/lib/libcrypto=2Eso=2E0=2E9=2E8=

-   fun:RSA_sign
-   fun:ssl3_send_server_key_exchange
-   fun:ssl3_accept=

-   fun:ssl3_read_bytes
-   fun:ssl3_read
-   obj:/usr/lib/libssl=2Eso=2E0=
=2E9=2E8
-   fun:BIO_read
-   fun:bio_read
-   fun:tls_process
-   fun:tls_=
multi_process
-   fun:check_tls_dowork
-   fun:pre_select
-   fun:multi_pro=
cess_post
-   fun:multi_process_incoming_link
-   fun:multi_tcp_action
-   =
fun:tunnel_server_tcp
-   fun:main
-}
-
-{
-   <insert a suppression name h=
ere>
-   Memcheck:Cond
-   fun:BN_div
-   fun:BN_nnmod
-   fun:BN_mod_inver=
se
-   fun:BN_MONT_CTX_set
-   fun:BN_MONT_CTX_set_locked
-   obj:/usr/lib/=
libcrypto=2Eso=2E0=2E9=2E8
-   fun:ssl3_ctx_ctrl
-   fun:init_ssl
-   fun:i=
nit_instance
-   fun:init_instance_handle_signals
-   fun:tunnel_server_tcp=

-   fun:main
-}
-
-{
-   <insert a suppression name here>
-   Memcheck:Con=
d
-   fun:BN_div
-   fun:BN_nnmod
-   fun:BN_mod_inverse
-   fun:BN_MONT_CT=
X_set
-   fun:BN_MONT_CTX_set_locked
-   obj:/usr/lib/libcrypto=2Eso=2E0=2E=
9=2E8
-   fun:ssl3_ctx_ctrl
-   fun:init_ssl
-   fun:init_instance
-   fun:=
init_instance_handle_signals
-   fun:tunnel_server_udp
-   fun:main
-}
-
-{=

-   <insert a suppression name here>
-   Memcheck:Cond
-   fun:BN_mod_inve=
rse
-   fun:BN_MONT_CTX_set
-   fun:BN_MONT_CTX_set_locked
-   obj:/usr/lib=
/libcrypto=2Eso=2E0=2E9=2E8
-   fun:RSA_verify
-   fun:EVP_VerifyFinal
-   =
fun:ASN1_item_verify
-   obj:/usr/lib/libcrypto=2Eso=2E0=2E9=2E8
-   fun:X5=
09_verify_cert
-   fun:ssl_verify_cert_chain
-   fun:ssl3_get_client_certif=
icate
-   fun:ssl3_accept
-   fun:ssl3_read_bytes
-   fun:ssl3_read
-   obj=
:/usr/lib/libssl=2Eso=2E0=2E9=2E8
-   fun:BIO_read
-   fun:bio_read
-   fun=
:tls_process
-   fun:tls_multi_process
-   fun:check_tls_dowork
-   fun:pre=
_select
-   fun:multi_process_post
-   fun:multi_process_incoming_link
-   =
fun:multi_tcp_action
-}
-
-{
-   <insert a suppression name here>
-   Memch=
eck:Cond
-   fun:BN_mod_inverse
-   fun:BN_MONT_CTX_set
-   fun:BN_MONT_CTX=
_set_locked
-   obj:/usr/lib/libcrypto=2Eso=2E0=2E9=2E8
-   fun:ssl3_ctx_ct=
rl
-   fun:init_ssl
-   fun:init_instance
-   fun:init_instance_handle_sign=
als
-   fun:tunnel_server_tcp
-   fun:main
-}
-
-{
-   <insert a suppressio=
n name here>
-   Memcheck:Cond
-   fun:BN_mod_inverse
-   fun:BN_MONT_CTX_s=
et
-   fun:BN_MONT_CTX_set_locked
-   obj:/usr/lib/libcrypto=2Eso=2E0=2E9=
=2E8
-   fun:ssl3_ctx_ctrl
-   fun:init_ssl
-   fun:init_instance
-   fun:i=
nit_instance_handle_signals
-   fun:tunnel_server_udp
-   fun:main
-}
-
-{
=
-   <insert a suppression name here>
-   Memcheck:Cond
-   fun:BN_mod_inver=
se
-   fun:BN_MONT_CTX_set
-   fun:BN_MONT_CTX_set_locked
-   obj:/usr/lib/=
libcrypto=2Eso=2E0=2E9=2E8
-   obj:/usr/lib/libcrypto=2Eso=2E0=2E9=2E8
-   =
fun:RSA_sign
-   fun:ssl3_send_server_key_exchange
-   fun:ssl3_accept
-   =
fun:ssl3_read_bytes
-   fun:ssl3_read
-   obj:/usr/lib/libssl=2Eso=2E0=2E9=
=2E8
-   fun:BIO_read
-   fun:bio_read
-   fun:tls_process
-   fun:tls_mult=
i_process
-   fun:check_tls_dowork
-   fun:pre_select
-   fun:multi_process=
_post
-   fun:multi_process_incoming_link
-   fun:multi_tcp_action
-   fun:=
tunnel_server_tcp
-   fun:main
-}
-
-{
-   <insert a suppression name here>=

-   Memcheck:Cond
-   fun:BN_mod_inverse
-   fun:BN_MONT_CTX_set
-   fun:B=
N_mod_exp_mont
-   fun:BN_BLINDING_create_param
-   fun:RSA_setup_blinding
=
-   obj:/usr/lib/libcrypto=2Eso=2E0=2E9=2E8
-   obj:/usr/lib/libcrypto=2Eso=
=2E0=2E9=2E8
-   fun:RSA_sign
-   fun:ssl3_send_server_key_exchange
-   fun=
:ssl3_accept
-   fun:ssl3_read_bytes
-   fun:ssl3_read
-   obj:/usr/lib/lib=
ssl=2Eso=2E0=2E9=2E8
-   fun:BIO_read
-   fun:bio_read
-   fun:tls_process
=
-   fun:tls_multi_process
-   fun:check_tls_dowork
-   fun:pre_select
-   f=
un:multi_process_post
-   fun:multi_process_incoming_link
-   fun:multi_tcp=
_action
-   fun:tunnel_server_tcp
-   fun:main
-}
-
-{
-   <insert a suppre=
ssion name here>
-   Memcheck:Cond
-   obj:/lib/ld-2=2E5=2Eso
-   obj:/lib/=
ld-2=2E5=2Eso
-   obj:/lib/ld-2=2E5=2Eso
-   obj:/lib/ld-2=2E5=2Eso
-   obj=
:/lib/ld-2=2E5=2Eso
-   obj:*
-   obj:*
-   obj:*
-}
-
-{
-   <insert a sup=
pression name here>
-   Memcheck:Cond
-   obj:/lib/ld-2=2E5=2Eso
-   obj:/l=
ib/ld-2=2E5=2Eso
-   obj:/lib/ld-2=2E5=2Eso
-   obj:/lib/ld-2=2E5=2Eso
-   =
obj:/lib/ld-2=2E5=2Eso
-   obj:/lib/ld-2=2E5=2Eso
-   obj:/lib/ld-2=2E5=2Es=
o
-   obj:/lib/libc-2=2E5=2Eso
-   obj:/lib/ld-2=2E5=2Eso
-   fun:__libc_dl=
open_mode
-   fun:__nss_lookup_function
-   fun:__nss_next
-   fun:gethostb=
yname_r
-   fun:gethostbyname
-   fun:getaddr
-   fun:resolve_remote
-   fu=
n:link_socket_init_phase1
-   fun:init_instance
-   fun:init_instance_handl=
e_signals
-   fun:main
-}
-
-{
-   <insert a suppression name here>
-   Mem=
check:Cond
-   obj:/lib/ld-2=2E5=2Eso
-   obj:/lib/ld-2=2E5=2Eso
-   obj:/l=
ib/ld-2=2E5=2Eso
-   obj:/lib/ld-2=2E5=2Eso
-   obj:/lib/ld-2=2E5=2Eso
-   =
obj:/lib/ld-2=2E5=2Eso
-   obj:/lib/ld-2=2E5=2Eso
-   obj:/lib/libc-2=2E5=
=2Eso
-   obj:/lib/ld-2=2E5=2Eso
-   fun:__libc_dlopen_mode
-   fun:__nss_l=
ookup_function
-   obj:/lib/libc-2=2E5=2Eso
-   fun:getgrnam_r
-   fun:getg=
rnam
-   fun:get_group
-   fun:do_init_first_time
-   fun:init_instance
-  =
 fun:init_instance_handle_signals
-   fun:tunnel_server_tcp
-   fun:main
-}=

-
-{
-   <insert a suppression name here>
-   Memcheck:Cond
-   obj:/lib/l=
d-2=2E5=2Eso
-   obj:/lib/ld-2=2E5=2Eso
-   obj:/lib/ld-2=2E5=2Eso
-   obj:=
/lib/ld-2=2E5=2Eso
-   obj:/lib/ld-2=2E5=2Eso
-   obj:/lib/ld-2=2E5=2Eso
- =
  obj:/lib/ld-2=2E5=2Eso
-   obj:/lib/libc-2=2E5=2Eso
-   obj:/lib/ld-2=2E5=
=2Eso
-   fun:__libc_dlopen_mode
-   fun:__nss_lookup_function
-   obj:/lib=
/libc-2=2E5=2Eso
-   fun:gethostbyname_r
-   fun:gethostbyname
-   fun:geta=
ddr
-   fun:resolve_remote
-   fun:link_socket_init_phase1
-   fun:init_ins=
tance
-   fun:init_instance_handle_signals
-   fun:main
-}
-
-{
-   <insert=
 a suppression name here>
-   Memcheck:Cond
-   obj:/lib/ld-2=2E5=2Eso
-   =
obj:/lib/ld-2=2E5=2Eso
-   obj:/lib/ld-2=2E5=2Eso
-   obj:/lib/ld-2=2E5=2Es=
o
-   obj:/lib/ld-2=2E5=2Eso
-   obj:/lib/libc-2=2E5=2Eso
-   obj:/lib/ld-2=
=2E5=2Eso
-   fun:__libc_dlopen_mode
-   fun:__nss_lookup_function
-   fun:=
__nss_next
-   fun:gethostbyname_r
-   fun:gethostbyname
-   fun:getaddr
- =
  fun:resolve_remote
-   fun:link_socket_init_phase1
-   fun:init_instance
=
-   fun:init_instance_handle_signals
-   fun:main
-}
-
-{
-   <insert a sup=
pression name here>
-   Memcheck:Cond
-   obj:/lib/ld-2=2E5=2Eso
-   obj:/l=
ib/ld-2=2E5=2Eso
-   obj:/lib/ld-2=2E5=2Eso
-   obj:/lib/ld-2=2E5=2Eso
-   =
obj:/lib/ld-2=2E5=2Eso
-   obj:/lib/libc-2=2E5=2Eso
-   obj:/lib/ld-2=2E5=
=2Eso
-   fun:__libc_dlopen_mode
-   fun:__nss_lookup_function
-   obj:/lib=
/libc-2=2E5=2Eso
-   fun:getgrnam_r
-   fun:getgrnam
-   fun:get_group
-   =
fun:do_init_first_time
-   fun:init_instance
-   fun:init_instance_handle_s=
ignals
-   fun:tunnel_server_tcp
-   fun:main
-}
-
-{
-   <insert a suppres=
sion name here>
-   Memcheck:Cond
-   obj:/lib/ld-2=2E5=2Eso
-   obj:/lib/l=
d-2=2E5=2Eso
-   obj:/lib/ld-2=2E5=2Eso
-   obj:/lib/ld-2=2E5=2Eso
-   obj:=
/lib/ld-2=2E5=2Eso
-   obj:/lib/libc-2=2E5=2Eso
-   obj:/lib/ld-2=2E5=2Eso
=
-   fun:__libc_dlopen_mode
-   fun:__nss_lookup_function
-   obj:/lib/libc-=
2=2E5=2Eso
-   fun:gethostbyname_r
-   fun:gethostbyname
-   fun:getaddr
- =
  fun:resolve_remote
-   fun:link_socket_init_phase1
-   fun:init_instance
=
-   fun:init_instance_handle_signals
-   fun:main
-}
-
-{
-   <insert a sup=
pression name here>
-   Memcheck:Cond
-   obj:/lib/ld-2=2E5=2Eso
-   obj:/l=
ib/ld-2=2E5=2Eso
-   obj:/lib/ld-2=2E5=2Eso
-   obj:/lib/ld-2=2E5=2Eso
-   =
obj:/lib/libc-2=2E5=2Eso
-   obj:/lib/ld-2=2E5=2Eso
-   fun:__libc_dlopen_m=
ode
-   fun:__nss_lookup_function
-   fun:__nss_next
-   fun:gethostbyname_=
r
-   fun:gethostbyname
-   fun:getaddr
-   fun:resolve_remote
-   fun:link=
_socket_init_phase1
-   fun:init_instance
-   fun:init_instance_handle_sign=
als
-   fun:main
-}
-
-{
-   <insert a suppression name here>
-   Memcheck:=
Cond
-   obj:/lib/ld-2=2E5=2Eso
-   obj:/lib/ld-2=2E5=2Eso
-   obj:/lib/ld-=
2=2E5=2Eso
-   obj:/lib/ld-2=2E5=2Eso
-   obj:/lib/libc-2=2E5=2Eso
-   obj:=
/lib/ld-2=2E5=2Eso
-   fun:__libc_dlopen_mode
-   fun:__nss_lookup_function=

-   obj:/lib/libc-2=2E5=2Eso
-   fun:getgrnam_r
-   fun:getgrnam
-   fun:g=
et_group
-   fun:do_init_first_time
-   fun:init_instance
-   fun:init_inst=
ance_handle_signals
-   fun:tunnel_server_tcp
-   fun:main
-}
-
-{
-   <ins=
ert a suppression name here>
-   Memcheck:Cond
-   obj:/lib/ld-2=2E5=2Eso
-=
   obj:/lib/ld-2=2E5=2Eso
-   obj:/lib/ld-2=2E5=2Eso
-   obj:/lib/ld-2=2E5=
=2Eso
-   obj:/lib/libc-2=2E5=2Eso
-   obj:/lib/ld-2=2E5=2Eso
-   fun:__lib=
c_dlopen_mode
-   fun:__nss_lookup_function
-   obj:/lib/libc-2=2E5=2Eso
- =
  fun:getgrnam_r
-   fun:getgrnam
-   fun:get_group
-   fun:do_init_first_t=
ime
-   fun:init_instance
-   fun:init_instance_handle_signals
-   fun:tunn=
el_server_udp
-   fun:main
-}
-
-{
-   <insert a suppression name here>
-  =
 Memcheck:Cond
-   obj:/lib/ld-2=2E5=2Eso
-   obj:/lib/ld-2=2E5=2Eso
-   ob=
j:/lib/ld-2=2E5=2Eso
-   obj:/lib/ld-2=2E5=2Eso
-   obj:/lib/libc-2=2E5=2Es=
o
-   obj:/lib/ld-2=2E5=2Eso
-   fun:__libc_dlopen_mode
-   fun:__nss_looku=
p_function
-   obj:/lib/libc-2=2E5=2Eso
-   fun:gethostbyname_r
-   fun:get=
hostbyname
-   fun:getaddr
-   fun:resolve_remote
-   fun:link_socket_init_=
phase1
-   fun:init_instance
-   fun:init_instance_handle_signals
-   fun:m=
ain
-}
-
-{
-   <insert a suppression name here>
-   Memcheck:Cond
-   obj:=
/lib/ld-2=2E5=2Eso
-   obj:/lib/ld-2=2E5=2Eso
-   obj:/lib/ld-2=2E5=2Eso
- =
  obj:/lib/ld-2=2E5=2Eso
-   obj:/lib/libc-2=2E5=2Eso
-   obj:/lib/ld-2=2E5=
=2Eso
-   fun:__libc_dlopen_mode
-   fun:__nss_lookup_function
-   obj:/lib=
/libc-2=2E5=2Eso
-   fun:getpwnam_r
-   fun:getpwnam
-   fun:get_user
-   f=
un:management_open
-   fun:open_management
-   fun:main
-}
-
-{
-   <insert=
 a suppression name here>
-   Memcheck:Cond
-   obj:/lib/ld-2=2E5=2Eso
-   =
obj:/lib/ld-2=2E5=2Eso
-   obj:/lib/ld-2=2E5=2Eso
-   obj:/lib/ld-2=2E5=2Es=
o
-   obj:/lib/libc-2=2E5=2Eso
-   obj:/lib/libdl-2=2E5=2Eso
-   obj:/lib/l=
d-2=2E5=2Eso
-   obj:/lib/libdl-2=2E5=2Eso
-   fun:dlsym
-   fun:libdl_reso=
lve_symbol
-   fun:plugin_list_init
-   fun:init_plugins
-   fun:main
-}
-
=
-{
-   <insert a suppression name here>
-   Memcheck:Cond
-   obj:/lib/ld-2=
=2E5=2Eso
-   obj:/lib/ld-2=2E5=2Eso
-   obj:/lib/ld-2=2E5=2Eso
-   obj:/li=
b/ld-2=2E5=2Eso
-   obj:/lib/libdl-2=2E5=2Eso
-   obj:/lib/ld-2=2E5=2Eso
- =
  obj:/lib/libdl-2=2E5=2Eso
-   fun:dlopen
-   fun:plugin_list_init
-   fun=
:init_plugins
-   fun:main
-}
-
-{
-   <insert a suppression name here>
-  =
 Memcheck:Leak
-   fun:malloc
-   fun:CRYPTO_malloc
-   fun:sk_new
-   obj:=
/usr/lib/libssl=2Eso=2E0=2E9=2E8
-   fun:SSL_COMP_get_compression_methods
-=
   fun:SSL_library_init
-   fun:init_ssl_lib
-   fun:init_static
-   fun:ma=
in
-}
-
-{
-   <insert a suppression name here>
-   Memcheck:Leak
-   fun:m=
alloc
-   fun:__nss_lookup_function
-   obj:*
-   obj:*
-   fun:getgrnam_r
=
-   fun:getgrnam
-   fun:get_group
-   fun:do_init_first_time
-   fun:init_=
instance
-   fun:init_instance_handle_signals
-   fun:main
-}
-
-{
-   <ins=
ert a suppression name here>
-   Memcheck:Leak
-   fun:malloc
-   fun:__nss=
_lookup_function
-   obj:*
-   obj:*
-   fun:getgrnam_r
-   fun:getgrnam
- =
  fun:get_group
-   fun:do_init_first_time
-   fun:init_instance
-   fun:in=
it_instance_handle_signals
-   fun:tunnel_server_tcp
-   fun:main
-}
-
-{
-=
   <insert a suppression name here>
-   Memcheck:Leak
-   fun:malloc
-   fu=
n:__nss_lookup_function
-   obj:*
-   obj:*
-   fun:getgrnam_r
-   fun:getg=
rnam
-   fun:get_group
-   fun:do_init_first_time
-   fun:init_instance
-  =
 fun:init_instance_handle_signals
-   fun:tunnel_server_udp
-   fun:main
-}=

-
-{
-   <insert a suppression name here>
-   Memcheck:Leak
-   fun:malloc=

-   fun:__nss_lookup_function
-   obj:*
-   obj:*
-   fun:getpwnam_r
-   f=
un:getpwnam
-   fun:get_user
-   fun:management_open
-   fun:open_managemen=
t
-   fun:main
-}
-
-{
-   <insert a suppression name here>
-   Memcheck:Le=
ak
-   fun:malloc
-   fun:getdelim
-   fun:getpass
-   fun:get_console_inpu=
t
-   fun:get_user_pass
-   fun:context_init_1
-   fun:main
-}
-
-{
-   <in=
sert a suppression name here>
-   Memcheck:Leak
-   fun:malloc
-   fun:tsea=
rch
-   fun:__nss_lookup_function
-   obj:*
-   obj:*
-   fun:getgrnam_r
- =
  fun:getgrnam
-   fun:get_group
-   fun:do_init_first_time
-   fun:init_in=
stance
-   fun:init_instance_handle_signals
-   fun:main
-}
-
-{
-   <inser=
t a suppression name here>
-   Memcheck:Leak
-   fun:malloc
-   fun:tsearch=

-   fun:__nss_lookup_function
-   obj:*
-   obj:*
-   fun:getgrnam_r
-   f=
un:getgrnam
-   fun:get_group
-   fun:do_init_first_time
-   fun:init_insta=
nce
-   fun:init_instance_handle_signals
-   fun:tunnel_server_tcp
-   fun:=
main
-}
-
-{
-   <insert a suppression name here>
-   Memcheck:Leak
-   fun=
:malloc
-   fun:tsearch
-   fun:__nss_lookup_function
-   obj:*
-   obj:*
-=
   fun:getgrnam_r
-   fun:getgrnam
-   fun:get_group
-   fun:do_init_first_=
time
-   fun:init_instance
-   fun:init_instance_handle_signals
-   fun:tun=
nel_server_udp
-   fun:main
-}
-
-{
-   <insert a suppression name here>
- =
  Memcheck:Leak
-   fun:malloc
-   fun:tsearch
-   fun:__nss_lookup_functio=
n
-   obj:*
-   obj:*
-   fun:getgrnam_r
-   fun:getgrnam
-   fun:get_group=

-   fun:management_open
-   fun:open_management
-   fun:main
-}
-
-{
-   <=
insert a suppression name here>
-   Memcheck:Leak
-   fun:malloc
-   fun:ts=
earch
-   fun:__nss_lookup_function
-   obj:*
-   obj:*
-   fun:getpwnam_r
=
-   fun:getpwnam
-   fun:get_user
-   fun:management_open
-   fun:open_mana=
gement
-   fun:main
-}
-
-{
-   <insert a suppression name here>
-   Memche=
ck:Leak
-   fun:malloc
-   obj:/lib/libc-2=2E5=2Eso
-   fun:__nss_database_=
lookup
-   obj:*
-   obj:*
-   fun:getgrnam_r
-   fun:getgrnam
-   fun:get_=
group
-   fun:do_init_first_time
-   fun:init_instance
-   fun:init_instanc=
e_handle_signals
-   fun:main
-}
-
-{
-   <insert a suppression name here>
=
-   Memcheck:Leak
-   fun:malloc
-   obj:/lib/libc-2=2E5=2Eso
-   fun:__nss=
_database_lookup
-   obj:*
-   obj:*
-   fun:getgrnam_r
-   fun:getgrnam
- =
  fun:get_group
-   fun:do_init_first_time
-   fun:init_instance
-   fun:in=
it_instance_handle_signals
-   fun:tunnel_server_tcp
-   fun:main
-}
-
-{
-=
   <insert a suppression name here>
-   Memcheck:Leak
-   fun:malloc
-   ob=
j:/lib/libc-2=2E5=2Eso
-   fun:__nss_database_lookup
-   obj:*
-   obj:*
- =
  fun:getgrnam_r
-   fun:getgrnam
-   fun:get_group
-   fun:do_init_first_t=
ime
-   fun:init_instance
-   fun:init_instance_handle_signals
-   fun:tunn=
el_server_udp
-   fun:main
-}
-
-{
-   <insert a suppression name here>
-  =
 Memcheck:Leak
-   fun:malloc
-   obj:/lib/libc-2=2E5=2Eso
-   fun:__nss_da=
tabase_lookup
-   obj:*
-   obj:*
-   fun:getpwnam_r
-   fun:getpwnam
-   f=
un:get_user
-   fun:management_open
-   fun:open_management
-   fun:main
-}=

-
-{
-   <insert a suppression name here>
-   Memcheck:Leak
-   fun:malloc=

-   obj:/lib/libc-2=2E7=2Eso
-   fun:__nss_database_lookup
-   obj:*
-   o=
bj:*
-   fun:getgrnam_r
-   fun:getgrnam
-   fun:get_group
-   fun:do_init_=
first_time
-   fun:init_instance
-   fun:init_instance_handle_signals
-   f=
un:tunnel_server_tcp
-   fun:main
-}
-
-{
-   <insert a suppression name he=
re>
-   Memcheck:Leak
-   fun:malloc
-   obj:/lib/libc-2=2E7=2Eso
-   fun:_=
_nss_database_lookup
-   obj:*
-   obj:*
-   fun:getgrnam_r
-   fun:getgrna=
m
-   fun:get_group
-   fun:do_init_first_time
-   fun:init_instance
-   fu=
n:init_instance_handle_signals
-   fun:tunnel_server_udp
-   fun:main
-}
-
=
-{
-   <insert a suppression name here>
-   Memcheck:Leak
-   fun:malloc
- =
  obj:/lib/libc-2=2E7=2Eso
-   fun:__nss_database_lookup
-   obj:*
-   obj:=
*
-   fun:getpwnam_r
-   fun:getpwnam
-   fun:get_user
-   fun:management_o=
pen
-   fun:open_management
-   fun:main
-}
-
-{
-   <insert a suppression =
name here>
-   Memcheck:Cond
-   fun:BN_mod_inverse
-}
-
-{
-   <insert a s=
uppression name here>
-   Memcheck:Cond
-   fun:BN_div
-}
diff --git a/src/=
openvpn/memdbg=2Eh b/src/openvpn/memdbg=2Eh
index 1f94582=2E=2E62c75ec 1006=
44
--- a/src/openvpn/memdbg=2Eh
+++ b/src/openvpn/memdbg=2Eh
@@ -26,20 +26,=
15 @@
 /*
  * Valgrind debugging support=2E
  *
- * Valgrind is a great too=
l for debugging memory issues,
- * though it seems to generate a lot of war=
nings in OpenSSL
- * about uninitialized data=2E To silence these warnings,=

- * I've put together a suppressions file
- * in debug/valgrind-suppress=
=2E
+ * Valgrind is a great tool for debugging memory issues=2E
  *
- * Als=
o, grep for VALGRIND_MAKE_READABLE in the OpenVPN source=2E
+ * Grep for VA=
LGRIND_MAKE_READABLE in the OpenVPN source=2E
  * Because valgrind thinks t=
hat some of the data passed from
  * OpenSSL back to OpenVPN is tainted due=
 to being sourced
  * from uninitialized data, we need to untaint it before=
 use --
  * otherwise we will get a lot of useless warnings=2E
  *
- *   va=
lgrind --tool=3Dmemcheck --error-limit=3Dno --suppressions=3Ddebug/valgrind=
-suppress
- * --gen-suppressions=3Dyes =2E/openvpn =2E=2E=2E
+ *   valgrind=
 --tool=3Dmemcheck --error-limit=3Dno --gen-suppressions=3Dyes =2E/openvpn =
=2E=2E=2E
  */
 
 #ifdef USE_VALGRIND

-- 
To view, visit https://gerrit=2E=
openvpn=2Enet/c/openvpn/+/2365?usp=3Demail
To unsubscribe, or for help writ=
ing mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail=


Gerrit-MessageType: merged
Gerrit-Project: openvpn
Gerrit-Branch: master
=
Gerrit-Change-Id: I08a26d39f0e7c2fa910bcba574b34d29c8bb8aed
Gerrit-Change-N=
umber: 2365
Gerrit-PatchSet: 2
Gerrit-Owner: R=C4=83zvan Cojocaru <razvanc@=
mailbox=2Eorg>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
G=
errit-Reviewer: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit-CC: openvpn-d=
evel <openvpn-devel@lists=2Esourceforge=2Enet>

--b4QcNwxxmXg=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>submitted</strong> this change=2E</p><p><a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2365?usp=3Demail">View Change</a></p><div style=3D"w=
hite-space:pre-wrap"></div><pre class=3D"blocks" style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;">Remove the obsolete debug/ valgrin=
d helpers<br><br>doval has been broken since commit 34cb9132 (&quot;build: =
standard directory<br>layout&quot;) moved it into debug/: it looks up valgr=
ind-suppress and the<br>openvpn binary relative to debug/, where neither ex=
ists=2E<br>valgrind-suppress was last updated in commit 3710e66e (&quot;upd=
ated<br>valgrind-suppress for OpenSSL 0=2E9=2E8&quot;) and only matches gli=
bc 2=2E5<br>objects=2E dovalns is a generic valgrind wrapper=2E<br><br>Drop=
 the directory, its EXTRA_DIST entry and the memdbg=2Eh references<br>to th=
e suppressions file=2E<br><br>Change-Id: I08a26d39f0e7c2fa910bcba574b34d29c=
8bb8aed<br>Signed-off-by: Razvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt;<br>=
Acked-by: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>Gerrit URL: https=
://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2365<br>Message-Id: &lt;2026112816324=
1=2E32170-1-gert@greenie=2Emuc=2Ede&gt;<br>URL: https://lore=2Ekernel=2Eorg=
/openvpn-devel/20261128163241=2E32170-1-gert@greenie=2Emuc=2Ede<br>Signed-o=
ff-by: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>---<br>M Makefile=2E=
am<br>D debug/doval<br>D debug/dovalns<br>D debug/valgrind-suppress<br>M sr=
c/openvpn/memdbg=2Eh<br>5 files changed, 3 insertions(+), 1,197 deletions(-=
)<br><br></pre>
<pre style=3D"font-family: monospace,monospace; white-space=
: pre-wrap;"><span>diff --git a/Makefile=2Eam b/Makefile=2Eam</span><br><sp=
an>index d3910ed=2E=2Ea8afa8e 100644</span><br><span>--- a/Makefile=2Eam</s=
pan><br><span>+++ b/Makefile=2Eam</span><br><span>@@ -42,7 +42,6 @@</span><=
br><span> </span><br><span> EXTRA_DIST =3D \</span><br><span> 	contrib \</s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">-	debug \</span><br><span=
> 	ltrc=2Einc \</span><br><span> 	CMakeLists=2Etxt \</span><br><span> 	CMak=
ePresets=2Ejson \</span><br><span>diff --git a/debug/doval b/debug/doval</s=
pan><br><span>deleted file mode 100755</span><br><span>index e215510=2E=2E0=
000000</span><br><span>--- a/debug/doval</span><br><span>+++ /dev/null</spa=
n><br><span>@@ -1,4 +0,0 @@</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-#!/bin/bash</span><br><span style=3D"color: hsl(0, 100%, 40%);">-PROG=
DIR=3D`dirname $0`</span><br><span style=3D"color: hsl(0, 100%, 40%);">-uns=
et LD_LIBRARY_PATH</span><br><span style=3D"color: hsl(0, 100%, 40%);">-val=
grind --tool=3Dmemcheck --error-limit=3Dno --suppressions=3D$PROGDIR/debug/=
valgrind-suppress --gen-suppressions=3Dall --leak-check=3Dfull --show-reach=
able=3Dyes --num-callers=3D32 $PROGDIR/openvpn &quot;$@&quot;</span><br><sp=
an>diff --git a/debug/dovalns b/debug/dovalns</span><br><span>deleted file =
mode 100755</span><br><span>index 482ae3f=2E=2E0000000</span><br><span>--- =
a/debug/dovalns</span><br><span>+++ /dev/null</span><br><span>@@ -1,2 +0,0 =
@@</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#!/bin/bash</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-valgrind --tool=3Dmemcheck --=
error-limit=3Dno --gen-suppressions=3Dall --leak-check=3Dfull --show-reacha=
ble=3Dyes --num-callers=3D32 $*</span><br><span>diff --git a/debug/valgrind=
-suppress b/debug/valgrind-suppress</span><br><span>deleted file mode 10064=
4</span><br><span>index d7de12f=2E=2E0000000</span><br><span>--- a/debug/va=
lgrind-suppress</span><br><span>+++ /dev/null</span><br><span>@@ -1,1182 +0=
,0 @@</span><br><span style=3D"color: hsl(0, 100%, 40%);">-{</span><br><spa=
n style=3D"color: hsl(0, 100%, 40%);">-   &lt;insert a suppression name her=
e&gt;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   Memcheck:Addr=
8</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=
=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=
=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/=
ld-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/=
lib/ld-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   o=
bj:/lib/ld-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
   obj:/lib/ld-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-   obj:/lib/ld-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-   obj:/lib/libc-2=2E5=2Eso</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-   fun:__libc_dlopen_mode</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-   fun:__nss_lookup_function</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/libc-2=2E5=2Eso</spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:getgrnam_r</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-   fun:getgrnam</span><br><spa=
n style=3D"color: hsl(0, 100%, 40%);">-   fun:get_group</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-   fun:do_init_first_time</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-   fun:init_instance</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-   fun:init_instance_handle_signals</s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:tunnel_server_tcp=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:main</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-}</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-{</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   &lt;insert a s=
uppression name here&gt;</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-   Memcheck:Addr8</span><br><span style=3D"color: hsl(0, 100%, 40%);">- =
  obj:/lib/ld-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-   obj:/lib/ld-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><span style=3D"color: hsl(0,=
 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/libc-2=2E5=2Eso</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:__libc_dlopen_mode=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:__nss_lookup_f=
unction</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/li=
bc-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:g=
etgrnam_r</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:getgr=
nam</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:get_group</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:do_init_first_ti=
me</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:init_instanc=
e</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:init_instance=
_handle_signals</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun=
:tunnel_server_udp</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   =
fun:main</span><br><span style=3D"color: hsl(0, 100%, 40%);">-}</span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-{</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-   &lt;insert a suppression name here&gt;</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-   Memcheck:Addr8</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><span style=3D=
"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=
=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/libc=
-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/li=
b/ld-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun=
:__libc_dlopen_mode</span><br><span style=3D"color: hsl(0, 100%, 40%);">-  =
 fun:__nss_lookup_function</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-   obj:/lib/libc-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-   fun:getpwnam_r</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-   fun:getpwnam</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-   fun:get_user</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fu=
n:management_open</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   f=
un:open_management</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   =
fun:main</span><br><span style=3D"color: hsl(0, 100%, 40%);">-}</span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-{</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-   &lt;insert a suppression name here&gt;</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-   Memcheck:Addr8</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><span style=3D=
"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/libc-2=2E5=2Eso</s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Es=
o</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:__libc_dlopen=
_mode</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:__nss_loo=
kup_function</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:__=
nss_next</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:gethos=
tbyname_r</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:getho=
stbyname</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:getadd=
r</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:resolve_remot=
e</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:link_socket_i=
nit_phase1</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:init=
_instance</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:init_=
instance_handle_signals</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-   fun:main</span><br><span style=3D"color: hsl(0, 100%, 40%);">-}</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-{</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-   &lt;insert a suppression name here&gt;</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-   Memcheck:Addr8</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/libc-2=2E5=
=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=
=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:__lib=
c_dlopen_mode</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:_=
_nss_lookup_function</span><br><span style=3D"color: hsl(0, 100%, 40%);">- =
  obj:/lib/libc-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-   fun:gethostbyname_r</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-   fun:gethostbyname</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-   fun:getaddr</span><br><span style=3D"color: hsl(0, 100%, 40%);">-  =
 fun:resolve_remote</span><br><span style=3D"color: hsl(0, 100%, 40%);">-  =
 fun:link_socket_init_phase1</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-   fun:init_instance</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-   fun:init_instance_handle_signals</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-   fun:main</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-}</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-{</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-   &lt;insert a suppression name here&gt;</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-   Memcheck:Addr8</span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2E=
so</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E=
5=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-=
2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib=
/ld-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:=
/lib/libdl-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
   obj:/lib/ld-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-   obj:/lib/libdl-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-   fun:dlopen</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-   fun:plugin_list_init</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-   fun:init_plugins</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-   fun:main</span><br><span style=3D"color: hsl(0, 100%, 40%);">-}</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-{</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-   &lt;insert a suppression name here&gt;</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-   Memcheck:Addr8</span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/libdl-2=2E5=2Es=
o</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=
=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/libd=
l-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:dl=
open</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:plugin_lis=
t_init</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:init_plu=
gins</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:main</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-}</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-{</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   &lt;insert=
 a suppression name here&gt;</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-   Memcheck:Addr8</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-   obj:/lib/ld-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><span style=3D"color: hsl(0,=
 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-   obj:/lib/libc-2=2E5=2Eso</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-   obj:/lib/libdl-2=2E5=2Eso</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/libdl-2=2E5=2Eso</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-   fun:dlsym</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-   fun:libdl_resolve_symbol</span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-   fun:plugin_list_init</span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-   fun:init_plugins</span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-   fun:main</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-}</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%);">-{</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-   &lt;insert a suppression n=
ame here&gt;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   Memche=
ck:Addr8</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/l=
d-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/l=
ib/ld-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   ob=
j:/lib/ld-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">- =
  obj:/lib/ld-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-   obj:/lib/libdl-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, =
100%, 40%);">-   obj:/lib/libdl-2=2E5=2Eso</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-   fun:dlopen</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-   fun:plugin_list_init</span><br><span style=3D"color: hsl(0,=
 100%, 40%);">-   fun:init_plugins</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-   fun:main</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-}</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-{</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-   &lt;insert a suppression name here&gt;</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-   Memcheck:Addr8</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E7=2Eso</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E7=2Eso</span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E7=2Eso</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E7=2Eso</spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E7=2Eso<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E7=
=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=
=2E7=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/=
ld-2=2E7=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/=
lib/ld-2=2E7=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   o=
bj:/lib/ld-2=2E7=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
   obj:/lib/libc-2=2E7=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-   obj:/lib/ld-2=2E7=2Eso</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-   fun:__libc_dlopen_mode</span><br><span style=3D"color: hsl(0, =
100%, 40%);">-   fun:__nss_lookup_function</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-   obj:/lib/libc-2=2E7=2Eso</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-   fun:getgrnam_r</span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-   fun:getgrnam</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-   fun:get_group</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-   fun:do_init_first_time</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-   fun:init_instance</span><br><span style=3D"color: hsl(0,=
 100%, 40%);">-   fun:init_instance_handle_signals</span><br><span style=3D=
"color: hsl(0, 100%, 40%);">-   fun:tunnel_server_tcp</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-   fun:main</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-}</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-</span><br><span style=3D"color: hsl(0, 100%, 40%);">-{</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-   &lt;insert a suppression name here&g=
t;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   Memcheck:Addr8</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E7=2E=
so</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E=
7=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-=
2=2E7=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib=
/ld-2=2E7=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:=
/lib/ld-2=2E7=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   =
obj:/lib/ld-2=2E7=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-   obj:/lib/ld-2=2E7=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-   obj:/lib/ld-2=2E7=2Eso</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-   obj:/lib/ld-2=2E7=2Eso</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-   obj:/lib/ld-2=2E7=2Eso</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-   obj:/lib/libc-2=2E7=2Eso</span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E7=2Eso</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-   fun:__libc_dlopen_mode</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-   fun:__nss_lookup_function</span><br><spa=
n style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/libc-2=2E7=2Eso</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-   fun:getgrnam_r</span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">-   fun:getgrnam</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-   fun:get_group</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-   fun:do_init_first_time</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-   fun:init_instance</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-   fun:init_instance_handle_signals</spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:tunnel_server_udp</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:main</span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-}</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-{</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   &lt;insert a sup=
pression name here&gt;</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-   Memcheck:Addr8</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   =
obj:/lib/ld-2=2E7=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-   obj:/lib/ld-2=2E7=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-   obj:/lib/ld-2=2E7=2Eso</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-   obj:/lib/ld-2=2E7=2Eso</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-   obj:/lib/ld-2=2E7=2Eso</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-   obj:/lib/ld-2=2E7=2Eso</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E7=2Eso</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E7=2Eso</span><br><span style=3D=
"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E7=2Eso</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E7=2Eso</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/libc-2=2E7=2Eso</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E7=2Eso</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:__libc_dlopen_mode</s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:__nss_lookup_func=
tion</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/libc-=
2=2E7=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:getg=
rnam_r</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:getgrnam=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:get_group</spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:management_open</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:open_management</s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:main</span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">-}</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
{</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   &lt;insert a supp=
ression name here&gt;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
   Memcheck:Addr8</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   o=
bj:/lib/ld-2=2E7=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
   obj:/lib/ld-2=2E7=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-   obj:/lib/ld-2=2E7=2Eso</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-   obj:/lib/ld-2=2E7=2Eso</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-   obj:/lib/ld-2=2E7=2Eso</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-   obj:/lib/ld-2=2E7=2Eso</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-   obj:/lib/ld-2=2E7=2Eso</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E7=2Eso</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E7=2Eso</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E7=2Eso</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/libc-2=2E7=2Eso</span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E7=2Eso</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:__libc_dlopen_mode</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:__nss_lookup_funct=
ion</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/libc-2=
=2E7=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:getpw=
nam_r</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:getpwnam<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:get_user</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:management_open</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:open_management</spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:main</span><br><spa=
n style=3D"color: hsl(0, 100%, 40%);">-}</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%);">-{<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-   &lt;insert a suppre=
ssion name here&gt;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-  =
 Memcheck:Cond</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:=
BN_div</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:BN_MONT_=
CTX_set</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:BN_MONT=
_CTX_set_locked</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj=
:/usr/lib/libcrypto=2Eso=2E0=2E9=2E8</span><br><span style=3D"color: hsl(0,=
 100%, 40%);">-   fun:RSA_verify</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-   fun:EVP_VerifyFinal</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-   fun:ASN1_item_verify</span><br><span style=3D"color: hsl(0, =
100%, 40%);">-   obj:/usr/lib/libcrypto=2Eso=2E0=2E9=2E8</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-   fun:X509_verify_cert</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-   fun:ssl_verify_cert_chain</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-   fun:ssl3_get_client_certific=
ate</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:ssl3_accept=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:ssl3_read_byte=
s</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:ssl3_read</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/usr/lib/libssl=2E=
so=2E0=2E9=2E8</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:=
BIO_read</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:bio_re=
ad</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:tls_process<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:tls_multi_proce=
ss</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:check_tls_do=
work</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:pre_select=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:multi_process_=
post</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:multi_proc=
ess_incoming_link</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   f=
un:multi_tcp_action</span><br><span style=3D"color: hsl(0, 100%, 40%);">-}<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-{</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-   &lt;insert a suppression name here&gt;</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-   Memcheck:Cond</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-   fun:BN_div</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-   fun:BN_MONT_CTX_set</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-   fun:BN_MONT_CTX_set_locked</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-   obj:/usr/lib/libcrypto=2Eso=2E0=2E9=2E8</spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:ssl3_ctx_ctrl</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:init_ssl</span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-   fun:init_instance</span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">-   fun:init_instance_handle_signal=
s</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:tunnel_server=
_tcp</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:main</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-}</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-{</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   &lt;insert=
 a suppression name here&gt;</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-   Memcheck:Cond</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-   fun:BN_div</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun=
:BN_MONT_CTX_set</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fu=
n:BN_MONT_CTX_set_locked</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-   obj:/usr/lib/libcrypto=2Eso=2E0=2E9=2E8</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-   fun:ssl3_ctx_ctrl</span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-   fun:init_ssl</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-   fun:init_instance</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-   fun:init_instance_handle_signals</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-   fun:tunnel_server_udp</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-   fun:main</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-}</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-</span><br><span style=3D"color: hsl(0, 100%, 40%);">-{</span><br><spa=
n style=3D"color: hsl(0, 100%, 40%);">-   &lt;insert a suppression name her=
e&gt;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   Memcheck:Cond=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:BN_div</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:BN_MONT_CTX_set</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:BN_MONT_CTX_set_locke=
d</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/usr/lib/libc=
rypto=2Eso=2E0=2E9=2E8</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-   obj:/usr/lib/libcrypto=2Eso=2E0=2E9=2E8</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-   fun:RSA_sign</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-   fun:ssl3_send_server_key_exchange</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-   fun:ssl3_accept</span><br><span style=3D=
"color: hsl(0, 100%, 40%);">-   fun:ssl3_read_bytes</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-   fun:ssl3_read</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-   obj:/usr/lib/libssl=2Eso=2E0=2E9=2E8</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-   fun:BIO_read</span><br><spa=
n style=3D"color: hsl(0, 100%, 40%);">-   fun:bio_read</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-   fun:tls_process</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-   fun:tls_multi_process</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-   fun:check_tls_dowork</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-   fun:pre_select</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-   fun:multi_process_post</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-   fun:multi_process_incoming_link</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:multi_tcp_action</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:tunnel_server_tc=
p</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:main</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-}</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-{</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   &lt;insert a =
suppression name here&gt;</span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-   Memcheck:Cond</span><br><span style=3D"color: hsl(0, 100%, 40%);">- =
  fun:BN_div</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:BN=
_MONT_CTX_set</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:B=
N_mod_exp_mont</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:=
BN_BLINDING_create_param</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-   fun:RSA_setup_blinding</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-   obj:/usr/lib/libcrypto=2Eso=2E0=2E9=2E8</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-   obj:/usr/lib/libcrypto=2Eso=2E0=2E9=2E8</spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:RSA_sign</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-   fun:ssl3_send_server_key_exch=
ange</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:ssl3_accep=
t</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:ssl3_read_byt=
es</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:ssl3_read</s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/usr/lib/libssl=
=2Eso=2E0=2E9=2E8</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   f=
un:BIO_read</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:bio=
_read</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:tls_proce=
ss</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:tls_multi_pr=
ocess</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:check_tls=
_dowork</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:pre_sel=
ect</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:multi_proce=
ss_post</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:multi_p=
rocess_incoming_link</span><br><span style=3D"color: hsl(0, 100%, 40%);">- =
  fun:multi_tcp_action</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-   fun:tunnel_server_tcp</span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-   fun:main</span><br><span style=3D"color: hsl(0, 100%, 40%);">-}</spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-{</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-   &lt;insert a suppression name here&gt;</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-   Memcheck:Cond</span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-   fun:BN_div</span><br><span style=3D"color: hsl(0,=
 100%, 40%);">-   fun:BN_nnmod</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-   fun:BN_mod_inverse</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-   fun:BN_MONT_CTX_set</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-   fun:BN_MONT_CTX_set_locked</span><br><span style=3D"color: hsl=
(0, 100%, 40%);">-   obj:/usr/lib/libcrypto=2Eso=2E0=2E9=2E8</span><br><spa=
n style=3D"color: hsl(0, 100%, 40%);">-   fun:ssl3_ctx_ctrl</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-   fun:init_ssl</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-   fun:init_instance</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-   fun:init_instance_handle_signals</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:tunnel_server_tcp</spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:main</span><br><spa=
n style=3D"color: hsl(0, 100%, 40%);">-}</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%);">-{<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-   &lt;insert a suppre=
ssion name here&gt;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-  =
 Memcheck:Cond</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:=
BN_div</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:BN_nnmod=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:BN_mod_inverse=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:BN_MONT_CTX_se=
t</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:BN_MONT_CTX_s=
et_locked</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/usr/=
lib/libcrypto=2Eso=2E0=2E9=2E8</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-   fun:ssl3_ctx_ctrl</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-   fun:init_ssl</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-   fun:init_instance</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-   fun:init_instance_handle_signals</span><br><span style=3D"color: hsl(0,=
 100%, 40%);">-   fun:tunnel_server_udp</span><br><span style=3D"color: hsl=
(0, 100%, 40%);">-   fun:main</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-}</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-{</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-   &lt;insert a suppression name here&gt;</span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-   Memcheck:Cond</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-   fun:BN_mod_inverse</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-   fun:BN_MONT_CTX_set</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-   fun:BN_MONT_CTX_set_locked</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/usr/lib/libcrypto=2Es=
o=2E0=2E9=2E8</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:R=
SA_verify</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:EVP_V=
erifyFinal</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:ASN1=
_item_verify</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/u=
sr/lib/libcrypto=2Eso=2E0=2E9=2E8</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-   fun:X509_verify_cert</span><br><span style=3D"color: hsl(0, =
100%, 40%);">-   fun:ssl_verify_cert_chain</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-   fun:ssl3_get_client_certificate</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-   fun:ssl3_accept</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-   fun:ssl3_read_bytes</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-   fun:ssl3_read</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-   obj:/usr/lib/libssl=2Eso=2E0=2E9=2E8</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:BIO_read</span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-   fun:bio_read</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-   fun:tls_process</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-   fun:tls_multi_process</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-   fun:check_tls_dowork</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-   fun:pre_select</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-   fun:multi_process_post</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-   fun:multi_process_incoming_link</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:multi_tcp_action</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-}</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-{</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   &lt;in=
sert a suppression name here&gt;</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-   Memcheck:Cond</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-   fun:BN_mod_inverse</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-   fun:BN_MONT_CTX_set</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-   fun:BN_MONT_CTX_set_locked</span><br><span style=3D"color: hsl(0,=
 100%, 40%);">-   obj:/usr/lib/libcrypto=2Eso=2E0=2E9=2E8</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-   fun:ssl3_ctx_ctrl</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-   fun:init_ssl</span><br><span style=3D=
"color: hsl(0, 100%, 40%);">-   fun:init_instance</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-   fun:init_instance_handle_signals</span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-   fun:tunnel_server_tcp</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-   fun:main</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-}</span><br><span style=3D"color: hsl(0,=
 100%, 40%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%);">-{</spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">-   &lt;insert a suppressio=
n name here&gt;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   Mem=
check:Cond</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:BN_m=
od_inverse</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:BN_M=
ONT_CTX_set</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:BN_=
MONT_CTX_set_locked</span><br><span style=3D"color: hsl(0, 100%, 40%);">-  =
 obj:/usr/lib/libcrypto=2Eso=2E0=2E9=2E8</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-   fun:ssl3_ctx_ctrl</span><br><span style=3D"color: hsl=
(0, 100%, 40%);">-   fun:init_ssl</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-   fun:init_instance</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-   fun:init_instance_handle_signals</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-   fun:tunnel_server_udp</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-   fun:main</span><br><span style=3D"color: hsl=
(0, 100%, 40%);">-}</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-{</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-   &lt;insert a suppression name here&gt;</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-   Memcheck:Cond</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:BN_mod_inverse</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:BN_MONT_CTX_set</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:BN_MONT_CTX_set_lock=
ed</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/usr/lib/lib=
crypto=2Eso=2E0=2E9=2E8</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-   obj:/usr/lib/libcrypto=2Eso=2E0=2E9=2E8</span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-   fun:RSA_sign</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-   fun:ssl3_send_server_key_exchange</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-   fun:ssl3_accept</span><br><span style=3D=
"color: hsl(0, 100%, 40%);">-   fun:ssl3_read_bytes</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-   fun:ssl3_read</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-   obj:/usr/lib/libssl=2Eso=2E0=2E9=2E8</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-   fun:BIO_read</span><br><spa=
n style=3D"color: hsl(0, 100%, 40%);">-   fun:bio_read</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-   fun:tls_process</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-   fun:tls_multi_process</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-   fun:check_tls_dowork</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-   fun:pre_select</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-   fun:multi_process_post</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-   fun:multi_process_incoming_link</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:multi_tcp_action</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:tunnel_server_tc=
p</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:main</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-}</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-{</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   &lt;insert a =
suppression name here&gt;</span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-   Memcheck:Cond</span><br><span style=3D"color: hsl(0, 100%, 40%);">- =
  fun:BN_mod_inverse</span><br><span style=3D"color: hsl(0, 100%, 40%);">- =
  fun:BN_MONT_CTX_set</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
   fun:BN_mod_exp_mont</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-   fun:BN_BLINDING_create_param</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-   fun:RSA_setup_blinding</span><br><span style=3D"color: hsl(0,=
 100%, 40%);">-   obj:/usr/lib/libcrypto=2Eso=2E0=2E9=2E8</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-   obj:/usr/lib/libcrypto=2Eso=2E0=2E9=
=2E8</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:RSA_sign</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:ssl3_send_server=
_key_exchange</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:s=
sl3_accept</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:ssl3=
_read_bytes</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:ssl=
3_read</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/usr/lib=
/libssl=2Eso=2E0=2E9=2E8</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-   fun:BIO_read</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   =
fun:bio_read</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:tl=
s_process</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:tls_m=
ulti_process</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:ch=
eck_tls_dowork</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:=
pre_select</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:mult=
i_process_post</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:=
multi_process_incoming_link</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-   fun:multi_tcp_action</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-   fun:tunnel_server_tcp</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-   fun:main</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-}</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-{</span><br><span style=3D"color: hsl(0,=
 100%, 40%);">-   &lt;insert a suppression name here&gt;</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-   Memcheck:Cond</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:*</span><br><spa=
n style=3D"color: hsl(0, 100%, 40%);">-   obj:*</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-   obj:*</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-}</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-{</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-   &lt;insert a suppression name here&gt;</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-   Memcheck:Cond</span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=
=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=
=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/=
ld-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/=
lib/ld-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   o=
bj:/lib/libc-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-   obj:/lib/ld-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-   fun:__libc_dlopen_mode</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-   fun:__nss_lookup_function</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-   fun:__nss_next</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-   fun:gethostbyname_r</span><br><span style=3D"color: hsl(0, =
100%, 40%);">-   fun:gethostbyname</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-   fun:getaddr</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-   fun:resolve_remote</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-   fun:link_socket_init_phase1</span><br><span style=3D"color: hsl(0,=
 100%, 40%);">-   fun:init_instance</span><br><span style=3D"color: hsl(0, =
100%, 40%);">-   fun:init_instance_handle_signals</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-   fun:main</span><br><span style=3D"color: hsl=
(0, 100%, 40%);">-}</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-{</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-   &lt;insert a suppression name here&gt;</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-   Memcheck:Cond</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Es=
o</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=
=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=
=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/=
ld-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/=
lib/ld-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   o=
bj:/lib/ld-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
   obj:/lib/libc-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-   fun:__libc_dlopen_mode</span><br><span style=3D"color: hsl(0, =
100%, 40%);">-   fun:__nss_lookup_function</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-   obj:/lib/libc-2=2E5=2Eso</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-   fun:getgrnam_r</span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-   fun:getgrnam</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-   fun:get_group</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-   fun:do_init_first_time</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-   fun:init_instance</span><br><span style=3D"color: hsl(0,=
 100%, 40%);">-   fun:init_instance_handle_signals</span><br><span style=3D=
"color: hsl(0, 100%, 40%);">-   fun:tunnel_server_tcp</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-   fun:main</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-}</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-</span><br><span style=3D"color: hsl(0, 100%, 40%);">-{</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-   &lt;insert a suppression name here&g=
t;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   Memcheck:Cond</s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Es=
o</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=
=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=
=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/=
ld-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/=
lib/ld-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   o=
bj:/lib/ld-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
   obj:/lib/ld-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-   obj:/lib/libc-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, =
100%, 40%);">-   fun:__libc_dlopen_mode</span><br><span style=3D"color: hsl=
(0, 100%, 40%);">-   fun:__nss_lookup_function</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-   obj:/lib/libc-2=2E5=2Eso</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-   fun:gethostbyname_r</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-   fun:gethostbyname</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-   fun:getaddr</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-   fun:resolve_remote</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-   fun:link_socket_init_phase1</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-   fun:init_instance</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-   fun:init_instance_handle_signals</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:main</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-}</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%);">-{</s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">-   &lt;insert a suppress=
ion name here&gt;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   M=
emcheck:Cond</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/l=
ib/ld-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   ob=
j:/lib/ld-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">- =
  obj:/lib/ld-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-   obj:/lib/ld-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-   obj:/lib/libc-2=2E5=2Eso</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-   fun:__libc_dlopen_mode</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-   fun:__nss_lookup_function</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-   fun:__nss_next</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-   fun:gethostbyname_r</span><br><span style=3D=
"color: hsl(0, 100%, 40%);">-   fun:gethostbyname</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-   fun:getaddr</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-   fun:resolve_remote</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-   fun:link_socket_init_phase1</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-   fun:init_instance</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-   fun:init_instance_handle_signals</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:main</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-}</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%);">-{</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-   &lt;insert a suppressi=
on name here&gt;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   Me=
mcheck:Cond</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/li=
b/ld-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj=
:/lib/ld-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">-  =
 obj:/lib/ld-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-   obj:/lib/ld-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-   obj:/lib/libc-2=2E5=2Eso</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-   fun:__libc_dlopen_mode</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-   fun:__nss_lookup_function</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/libc-2=2E5=2Eso</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-   fun:getgrnam_r</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-   fun:getgrnam</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-   fun:get_group</span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-   fun:do_init_first_time</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-   fun:init_instance</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-   fun:init_instance_handle_signals</span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-   fun:tunnel_server_tcp</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-   fun:main</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-}</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%);">-{</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-   &lt;insert a suppression =
name here&gt;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   Memch=
eck:Cond</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/l=
d-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/l=
ib/ld-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   ob=
j:/lib/ld-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">- =
  obj:/lib/ld-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-   obj:/lib/ld-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-   obj:/lib/libc-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-   fun:__libc_dlopen_mode</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-   fun:__nss_lookup_function</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-   obj:/lib/libc-2=2E5=2Eso</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-   fun:gethostbyname_r</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-   fun:gethostbyname</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-   fun:getaddr</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-   fun:resolve_remote</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-   fun:link_socket_init_phase1</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-   fun:init_instance</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-   fun:init_instance_handle_signals</spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:main</span><br><spa=
n style=3D"color: hsl(0, 100%, 40%);">-}</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%);">-{<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-   &lt;insert a suppre=
ssion name here&gt;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-  =
 Memcheck:Cond</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:=
/lib/ld-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   =
obj:/lib/ld-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-   obj:/lib/ld-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-   obj:/lib/ld-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-   obj:/lib/libc-2=2E5=2Eso</span><br><span style=3D"color: hsl(0,=
 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-   fun:__libc_dlopen_mode</span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-   fun:__nss_lookup_function</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-   fun:__nss_next</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-   fun:gethostbyname_r</span><br><span style=3D=
"color: hsl(0, 100%, 40%);">-   fun:gethostbyname</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-   fun:getaddr</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-   fun:resolve_remote</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-   fun:link_socket_init_phase1</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-   fun:init_instance</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-   fun:init_instance_handle_signals</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:main</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-}</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%);">-{</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-   &lt;insert a suppressi=
on name here&gt;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   Me=
mcheck:Cond</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/li=
b/ld-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj=
:/lib/ld-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">-  =
 obj:/lib/ld-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-   obj:/lib/ld-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-   obj:/lib/libc-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-   fun:__libc_dlopen_mode</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-   fun:__nss_lookup_function</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-   obj:/lib/libc-2=2E5=2Eso</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-   fun:getgrnam_r</span><br><span style=3D=
"color: hsl(0, 100%, 40%);">-   fun:getgrnam</span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-   fun:get_group</span><br><span style=3D"color: hsl=
(0, 100%, 40%);">-   fun:do_init_first_time</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-   fun:init_instance</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-   fun:init_instance_handle_signals</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-   fun:tunnel_server_tcp</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-   fun:main</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-}</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%);">-{</span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-   &lt;insert a suppression name =
here&gt;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   Memcheck:C=
ond</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=
=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/=
ld-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/=
lib/ld-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   o=
bj:/lib/ld-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
   obj:/lib/libc-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-   fun:__libc_dlopen_mode</span><br><span style=3D"color: hsl(0, =
100%, 40%);">-   fun:__nss_lookup_function</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-   obj:/lib/libc-2=2E5=2Eso</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-   fun:getgrnam_r</span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-   fun:getgrnam</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-   fun:get_group</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-   fun:do_init_first_time</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-   fun:init_instance</span><br><span style=3D"color: hsl(0,=
 100%, 40%);">-   fun:init_instance_handle_signals</span><br><span style=3D=
"color: hsl(0, 100%, 40%);">-   fun:tunnel_server_udp</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-   fun:main</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-}</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-</span><br><span style=3D"color: hsl(0, 100%, 40%);">-{</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-   &lt;insert a suppression name here&g=
t;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   Memcheck:Cond</s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Es=
o</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=
=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=
=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/=
ld-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/=
lib/libc-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">-  =
 obj:/lib/ld-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-   fun:__libc_dlopen_mode</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-   fun:__nss_lookup_function</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-   obj:/lib/libc-2=2E5=2Eso</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-   fun:gethostbyname_r</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-   fun:gethostbyname</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-   fun:getaddr</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-   fun:resolve_remote</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-   fun:link_socket_init_phase1</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-   fun:init_instance</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-   fun:init_instance_handle_signals</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-   fun:main</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-}</span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-</span><br><span style=3D"color: hsl(0, 100%, 40%);">-{</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-   &lt;insert a suppression name here=
&gt;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   Memcheck:Cond<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=
=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=
=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/=
ld-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/=
lib/ld-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   o=
bj:/lib/libc-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-   obj:/lib/ld-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-   fun:__libc_dlopen_mode</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-   fun:__nss_lookup_function</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-   obj:/lib/libc-2=2E5=2Eso</span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-   fun:getpwnam_r</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-   fun:getpwnam</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-   fun:get_user</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-   fun:management_open</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-   fun:open_management</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-   fun:main</span><br><span style=3D"color: hsl(0, 100%, 40%);">-}=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-{</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-   &lt;insert a suppression name here&gt;</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-   Memcheck:Cond</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/libc-2=2E5=2Eso</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/libdl-2=2E5=
=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=
=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/=
libdl-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fu=
n:dlsym</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:libdl_r=
esolve_symbol</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:p=
lugin_list_init</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun=
:init_plugins</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:m=
ain</span><br><span style=3D"color: hsl(0, 100%, 40%);">-}</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-{</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   &=
lt;insert a suppression name here&gt;</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-   Memcheck:Cond</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><span style=3D"color: hsl(0,=
 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-   obj:/lib/libdl-2=2E5=2Eso</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/libdl-2=2E5=2Eso</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-   fun:dlopen</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-   fun:plugin_list_init</span><br><spa=
n style=3D"color: hsl(0, 100%, 40%);">-   fun:init_plugins</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-   fun:main</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-}</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%);">-{</span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">-   &lt;insert a suppression name h=
ere&gt;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   Memcheck:Le=
ak</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:malloc</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:CRYPTO_malloc</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:sk_new</span><br><spa=
n style=3D"color: hsl(0, 100%, 40%);">-   obj:/usr/lib/libssl=2Eso=2E0=2E9=
=2E8</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:SSL_COMP_g=
et_compression_methods</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-   fun:SSL_library_init</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-   fun:init_ssl_lib</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-   fun:init_static</span><br><span style=3D"color: hsl(0, 100%, 40%);">-  =
 fun:main</span><br><span style=3D"color: hsl(0, 100%, 40%);">-}</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-{</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-   &lt;insert a suppression name here&gt;</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-   Memcheck:Leak</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-   fun:malloc</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-   fun:__nss_lookup_function</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-   obj:*</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-   obj:*</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:get=
grnam_r</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:getgrna=
m</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:get_group</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:do_init_first_time=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:init_instance<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:init_instance_h=
andle_signals</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:m=
ain</span><br><span style=3D"color: hsl(0, 100%, 40%);">-}</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-{</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   &=
lt;insert a suppression name here&gt;</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-   Memcheck:Leak</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-   fun:malloc</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-   fun:__nss_lookup_function</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-   obj:*</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   =
obj:*</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:getgrnam_=
r</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:getgrnam</spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:get_group</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-   fun:do_init_first_time</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:init_instance</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:init_instance_handle_=
signals</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:tunnel_=
server_tcp</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:main=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-}</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-{</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   &lt;=
insert a suppression name here&gt;</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-   Memcheck:Leak</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-   fun:malloc</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
   fun:__nss_lookup_function</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-   obj:*</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj=
:*</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:getgrnam_r</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:getgrnam</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:get_group</span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">-   fun:do_init_first_time</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-   fun:init_instance</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-   fun:init_instance_handle_sig=
nals</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:tunnel_ser=
ver_udp</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:main</s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">-}</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-{</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   &lt;in=
sert a suppression name here&gt;</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-   Memcheck:Leak</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-   fun:malloc</span><br><span style=3D"color: hsl(0, 100%, 40%);">-  =
 fun:__nss_lookup_function</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-   obj:*</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:*=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:getpwnam_r</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:getpwnam</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-   fun:get_user</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-   fun:management_open</span><br><spa=
n style=3D"color: hsl(0, 100%, 40%);">-   fun:open_management</span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-   fun:main</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-}</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%);">-{</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-   &lt;insert a suppression n=
ame here&gt;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   Memche=
ck:Leak</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:malloc<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:getdelim</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:getpass</span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-   fun:get_console_input</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-   fun:get_user_pass</span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-   fun:context_init_1</span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-   fun:main</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-}</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%);">-{</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-   &lt;insert a suppression n=
ame here&gt;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   Memche=
ck:Leak</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:malloc<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:tsearch</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:__nss_lookup_function<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:*</span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-   obj:*</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-   fun:getgrnam_r</span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-   fun:getgrnam</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-   fun:get_group</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-   fun:do_init_first_time</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-   fun:init_instance</span><br><span style=3D"color: hsl(0,=
 100%, 40%);">-   fun:init_instance_handle_signals</span><br><span style=3D=
"color: hsl(0, 100%, 40%);">-   fun:main</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-}</span><br><span style=3D"color: hsl(0, 100%, 40%);">-<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-{</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-   &lt;insert a suppression name here&gt;<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-   Memcheck:Leak</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:malloc</span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-   fun:tsearch</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-   fun:__nss_lookup_function</span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-   obj:*</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-   obj:*</span><br><span style=3D"color: hsl(0, =
100%, 40%);">-   fun:getgrnam_r</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-   fun:getgrnam</span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-   fun:get_group</span><br><span style=3D"color: hsl(0, 100%, 40%);">- =
  fun:do_init_first_time</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-   fun:init_instance</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-   fun:init_instance_handle_signals</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-   fun:tunnel_server_tcp</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-   fun:main</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-}</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-{</span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-   &lt;insert a suppression name here&gt;</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-   Memcheck:Leak</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-   fun:malloc</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-   fun:tsearch</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-   fun:__nss_lookup_function</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-   obj:*</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-   obj:*</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-   fun:getgrnam_r</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-   fun:getgrnam</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   f=
un:get_group</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:do=
_init_first_time</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fu=
n:init_instance</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun=
:init_instance_handle_signals</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-   fun:tunnel_server_udp</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-   fun:main</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-}</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-{</span><br><span style=3D"color: hsl(0,=
 100%, 40%);">-   &lt;insert a suppression name here&gt;</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-   Memcheck:Leak</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-   fun:malloc</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-   fun:tsearch</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-   fun:__nss_lookup_function</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-   obj:*</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-   obj:*</span><br><span style=3D"color: hsl(0, 100%, 40%);">-  =
 fun:getgrnam_r</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun=
:getgrnam</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:get_g=
roup</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:management=
_open</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:open_mana=
gement</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:main</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-}</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-{</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   &lt;in=
sert a suppression name here&gt;</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-   Memcheck:Leak</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-   fun:malloc</span><br><span style=3D"color: hsl(0, 100%, 40%);">-  =
 fun:tsearch</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:__=
nss_lookup_function</span><br><span style=3D"color: hsl(0, 100%, 40%);">-  =
 obj:*</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:*</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:getpwnam_r</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-   fun:getpwnam</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-   fun:get_user</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-   fun:management_open</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-   fun:open_management</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-   fun:main</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-}</span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-</span><br><span style=3D"color: hsl(0, 100%, 40%);">-{</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-   &lt;insert a suppression name here=
&gt;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   Memcheck:Leak<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:malloc</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/libc-2=2E5=2Eso</s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:__nss_database_lo=
okup</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:*</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-   obj:*</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-   fun:getgrnam_r</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-   fun:getgrnam</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-   fun:get_group</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-   fun:do_init_first_time</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-   fun:init_instance</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-   fun:init_instance_handle_signals</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-   fun:main</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-}</span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-</span><br><span style=3D"color: hsl(0, 100%, 40%);">-{</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-   &lt;insert a suppression name here=
&gt;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   Memcheck:Leak<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:malloc</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/libc-2=2E5=2Eso</s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:__nss_database_lo=
okup</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:*</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-   obj:*</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-   fun:getgrnam_r</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-   fun:getgrnam</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-   fun:get_group</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-   fun:do_init_first_time</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-   fun:init_instance</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-   fun:init_instance_handle_signals</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-   fun:tunnel_server_tcp</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-   fun:main</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-}</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%);">-{</span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">-   &lt;insert a suppression name h=
ere&gt;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   Memcheck:Le=
ak</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:malloc</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/libc-2=2E5=2Eso=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:__nss_database=
_lookup</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:*</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:*</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-   fun:getgrnam_r</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-   fun:getgrnam</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-   fun:get_group</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-   fun:do_init_first_time</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-   fun:init_instance</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-   fun:init_instance_handle_signals</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-   fun:tunnel_server_udp</span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">-   fun:main</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-}</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%);">-{</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-   &lt;insert a suppression n=
ame here&gt;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   Memche=
ck:Leak</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:malloc<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/libc-2=2E5=
=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:__nss_dat=
abase_lookup</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:*<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:*</span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-   fun:getpwnam_r</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-   fun:getpwnam</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-   fun:get_user</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-   fun:management_open</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-   fun:open_management</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-   fun:main</span><br><span style=3D"color: hsl=
(0, 100%, 40%);">-}</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-{</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-   &lt;insert a suppression name here&gt;</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-   Memcheck:Leak</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:malloc</span><br><spa=
n style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/libc-2=2E7=2Eso</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-   fun:__nss_database_lookup</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:*</span><br><spa=
n style=3D"color: hsl(0, 100%, 40%);">-   obj:*</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-   fun:getgrnam_r</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-   fun:getgrnam</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-   fun:get_group</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-   fun:do_init_first_time</span><br><span style=3D"color: hsl(0,=
 100%, 40%);">-   fun:init_instance</span><br><span style=3D"color: hsl(0, =
100%, 40%);">-   fun:init_instance_handle_signals</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-   fun:tunnel_server_tcp</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-   fun:main</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-}</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-</span><br><span style=3D"color: hsl(0, 100%, 40%);">-{</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-   &lt;insert a suppression name here&g=
t;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   Memcheck:Leak</s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:malloc</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/libc-2=2E7=2Eso</spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:__nss_database_look=
up</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:*</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-   obj:*</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-   fun:getgrnam_r</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-   fun:getgrnam</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-   fun:get_group</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-   fun:do_init_first_time</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-   fun:init_instance</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-   fun:init_instance_handle_signals</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-   fun:tunnel_server_udp</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-   fun:main</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-}</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%);">-{</span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">-   &lt;insert a suppression name h=
ere&gt;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   Memcheck:Le=
ak</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:malloc</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/libc-2=2E7=2Eso=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:__nss_database=
_lookup</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:*</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:*</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-   fun:getpwnam_r</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-   fun:getpwnam</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-   fun:get_user</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-   fun:management_open</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-   fun:open_management</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-   fun:main</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-}</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-{</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-   &lt;insert a suppression name here&gt;</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-   Memcheck:Cond</span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">-   fun:BN_mod_inverse</span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">-}</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
{</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   &lt;insert a supp=
ression name here&gt;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
   Memcheck:Cond</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fu=
n:BN_div</span><br><span style=3D"color: hsl(0, 100%, 40%);">-}</span><br><=
span>diff --git a/src/openvpn/memdbg=2Eh b/src/openvpn/memdbg=2Eh</span><br=
><span>index 1f94582=2E=2E62c75ec 100644</span><br><span>--- a/src/openvpn/=
memdbg=2Eh</span><br><span>+++ b/src/openvpn/memdbg=2Eh</span><br><span>@@ =
-26,20 +26,15 @@</span><br><span> /*</span><br><span>  * Valgrind debugging=
 support=2E</span><br><span>  *</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">- * Valgrind is a great tool for debugging memory issues,</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">- * though it seems to generate=
 a lot of warnings in OpenSSL</span><br><span style=3D"color: hsl(0, 100%, =
40%);">- * about uninitialized data=2E To silence these warnings,</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">- * I&#39;ve put together a supp=
ressions file</span><br><span style=3D"color: hsl(0, 100%, 40%);">- * in de=
bug/valgrind-suppress=2E</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+ * Valgrind is a great tool for debugging memory issues=2E</span><br><=
span>  *</span><br><span style=3D"color: hsl(0, 100%, 40%);">- * Also, grep=
 for VALGRIND_MAKE_READABLE in the OpenVPN source=2E</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+ * Grep for VALGRIND_MAKE_READABLE in the=
 OpenVPN source=2E</span><br><span>  * Because valgrind thinks that some of=
 the data passed from</span><br><span>  * OpenSSL back to OpenVPN is tainte=
d due to being sourced</span><br><span>  * from uninitialized data, we need=
 to untaint it before use --</span><br><span>  * otherwise we will get a lo=
t of useless warnings=2E</span><br><span>  *</span><br><span style=3D"color=
: hsl(0, 100%, 40%);">- *   valgrind --tool=3Dmemcheck --error-limit=3Dno -=
-suppressions=3Ddebug/valgrind-suppress</span><br><span style=3D"color: hsl=
(0, 100%, 40%);">- * --gen-suppressions=3Dyes =2E/openvpn =2E=2E=2E</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+ *   valgrind --tool=3Dmemc=
heck --error-limit=3Dno --gen-suppressions=3Dyes =2E/openvpn =2E=2E=2E</spa=
n><br><span>  */</span><br><span> </span><br><span> #ifdef USE_VALGRIND</sp=
an><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/=
openvpn/+/2365?usp=3Demail">change 2365</a>=2E To unsubscribe, or for help =
writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/setti=
ngs?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schem=
a=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http:/=
/schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eo=
penvpn=2Enet/c/openvpn/+/2365?usp=3Demail"/><meta itemprop=3D"name" content=
=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-Message=
Type: merged </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </=
div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div style=
=3D"display:none"> Gerrit-Change-Id: I08a26d39f0e7c2fa910bcba574b34d29c8bb8=
aed </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2365 </div>
<=
div style=3D"display:none"> Gerrit-PatchSet: 2 </div>
<div style=3D"display=
:none"> Gerrit-Owner: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </=
div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-op=
envpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer=
: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div style=3D"display=
:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Ene=
t&gt; </div>

</body></html>
--b4QcNwxxmXg=--


--===============0890840845889083923==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============0890840845889083923==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============0890840845889083923==--

