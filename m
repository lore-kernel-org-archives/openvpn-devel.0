Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 705FD606A326
	for <openvpn-devel@archiver.kernel.org>; Sat, 28 Nov 2026 21:52:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=dgeHM9ot;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Cgk/PzMU;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=UbtgLVPU;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=YWvbIf5L
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=bHpu8sOGMOM5bwW8MYJ8y/gHMFPfBP6cQ1Hvf7IPmX8=; b=dgeHM9ot67jLYc8RcWoN77WKOr
	ocC+zbfHu7zN/somgwyydfdwmpCEwYNBGauVe25nL+PvwgL4oWr4tLqCfBCWjDswsGEE1HGkS7P12
	LRZKtFP7JVk6SjrBAo+8y593XjZJnYnssRpByAYtxok1BxQuyEuuAyy3tcc73mcMqTF8=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xXQLn-000000000jy-4BFX;
	Sat, 28 Nov 2026 21:52:56 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xXQLm-000000000jr-0Vye
 for openvpn-devel@lists.sourceforge.net;
 Sat, 28 Nov 2026 21:52:54 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=mwJYkSEjHovQnIYeVYclaJogMl8qj02uuANjNc4+EwY=; b=Cgk/PzMUVbEkXbfIsV73fMvST9
 ty4Aek4KrN8Di33Zw0ryQan05BZASW1uG4Fjl7KcTEyHdLVM/E+EgslDbgOAdSnzMjukGVjn0GA+V
 vQk82VvoEtCe7y3r1S9BxxsNiMNkY/FKYU/0QyGU+whE2XCsl5mFzxU3Y8rF18hru76s=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=mwJYkSEjHovQnIYeVYclaJogMl8qj02uuANjNc4+EwY=; b=UbtgLVPUiBoKSuYfQeTf91LJnG
 G9Fwjx5lUOC6bx562D+KOTWju7uCaS2SlaWZBydhd/GwyWGRt92ID8600EGc8np0Z2176VXAfhCX7
 nvIfODh3HD9nBRdj48wihcUuMuILrE6yxgvJUYK3NB0epshpEsFLUR++c+AOKZ0Bgiq8=;
Received: from mail-wr1-f48.google.com ([209.85.221.48])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xXQLh-000000004yy-1tw2 for openvpn-devel@lists.sourceforge.net;
 Sat, 28 Nov 2026 21:52:54 +0000
Received: by mail-wr1-f48.google.com with SMTP id
 ffacd0b85a97d-491971ac844so8060147f8f.2
 for <openvpn-devel@lists.sourceforge.net>;
 Sat, 28 Nov 2026 13:52:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1795902763; x=1796507563; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=mwJYkSEjHovQnIYeVYclaJogMl8qj02uuANjNc4+EwY=;
 b=YWvbIf5LyBQSq4jFcsH2xfWvdXg+r8aVEUSGmhFN1Ge73Zu9VV6O759elhSdrLjBS7
 p0a90s2/70flhQp+UGpe28wlNBOUTn5yZQjfI7CqWaifbpc7dk6eNPjshVJt27yp+bDA
 xQfQ/FG0VWdv8sIlm4NPNL2omCrbW1MaiqLv5EXAFw6OGEcoGOSYl1VmrSOxW2QGjeGK
 Ln9HsVetaStvYQrZbfaVpFdwn+mCuONNhl9H2GYw8N46loAxS2MMfWEvw27IfryT8NTw
 I9xLhNX4EJ6wFlhSFchPXlHZM0z8nKPBH6H9beazrrssqauGl3vd6l1ARVmjZSuPm5at
 xwpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795902763; x=1796507563;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=mwJYkSEjHovQnIYeVYclaJogMl8qj02uuANjNc4+EwY=;
 b=wFKqpI7gPv6bKPkCA7M3SNpcQcNAUZaw7bgjZmblm/y8MTa8De7ngWku2E6OkvtmwR
 FhfSCimr09n5QkyxkC1MYigAZ3vuoODxtnin0XwotalOGnW19yLLCLoaNZK2dmveFNkl
 y/NsE7Bv4yala9Cklz1cKz/s//icMmAunEOxT1I7BWDd1zAg2X9vBkx1NtBf5jImLaAn
 aIf2d8/IFGveVK+ivaLlgOvUF6eGdi8zcpM6ZO0xFCcYtPutH4JHPxRb7ZG13w8NtAcb
 lBXaewyK5rxuQpA3+XB6ztgkqRWc9fUQZIHvUnCelMwEd5ocuz829qdN5wULl4w0dLew
 z4LQ==
X-Gm-Message-State: APuU4Z+pbtn6pxGklMcvBd+ouwnSU4V+tusDIVGdd52TPYPm5zfgEl4S
 dIZVwlxUNjgxwMIam9bNgXQWU9X1pljQJgT2zL3+iEQu1y/x4XiQ0AVDUyvhPh6ow1g4kshNuWi
 QTzYafCfRR/koNV/d2jdPLy8/mkf7h2jxKobSVsvp/cTRLWxJ0xu1IZOHZtySTtQCTAhDn0efSi
 YaVCpBgg==
X-Gm-Gg: AZFdTZdLjF3JJE/6UvLEcbHWd753N/0XaY7ZGpUqZH2pBuN+L1l6WirbmJ2QRQJ5TiL
 v6+FUu8QGal0w+x2S1QYN8OWoNO8+5p3MRVY1QAmFhNlXtD7xuXH+Fns8OukvbSw3sJGPVIt7gl
 Zh82rvrJgAc1yO81xZpXZNR3aY/AMmo86YJvlyRhVKvo1b5TCWJ1aLQKmIZ0sIx/Zm1+KYbikyP
 I/n7J0uVUqysb9nZyo7tKs4I+rCT2xbxgN0tp61f1l7OB7bGj0n+9gpD9+wwk76UBXNh46BNbRK
 Q/rCfwkM2BLVPvp9uxw9Z1pcdT8WU2XDQKjLY/mKNix1lwQAijQnT/pgcl/ts48D/CLJ/NW1flH
 QZ+lrpB4Y0l/e8ogopaHCuGFu1kBMqCkoQJ1I1knqUD5FA9Nxo2GEbUqZn6enmmeJorKIaMXxL8
 fAgzMG0zjZC3TRFNWLt9rKHpS1zHNgFxRZKrFxbZLA0C6oK1yjbP9P7QDzq4pBkva7yT6ALH7Ik
 0MLzmQb3EiJynh7In1cavR6tl4VeDzAzQ6dk7YTISKIEvmWJtE6apR8h4ylGR0WzrFsuqMZAzfI
 pc7r684Oo+IM8rOt2Oa8/ssMHZUREFTGDlsgm9YJ80o5LOaOvVrhNIdHUMKROFO6oG27TK7SmA5
 ADPWSg/GnIWEbOgVkp4vM9Y+OlXAOP8BxAg2H9GRiXuJHl27wKrooJyM7/8/hWaYMdG7SxGDVv2
 i2MqF+T3SSu4kYu+s=
X-Received: by 2002:a5d:5d10:0:b0:4a7:f82a:7f6d with SMTP id
 ffacd0b85a97d-4abaa9769demr60685040f8f.6.1795902761947; 
 Sat, 28 Nov 2026 13:52:41 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab658e2d55sm54668796f8f.5.2026.11.28.13.52.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 28 Nov 2026 13:52:41 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sat, 28 Nov 2026 21:52:39 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I08a26d39f0e7c2fa910bcba574b34d29c8bb8aed
X-Gerrit-Change-Number: 2365
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2365?usp=email>
X-Gerrit-Commit: 97a1fdca341b2e6ae38cb20a1b2694209fe8b794
In-Reply-To: <gerrit.1795883372000.I08a26d39f0e7c2fa910bcba574b34d29c8bb8aed@gerrit.openvpn.net>
References: <gerrit.1795883372000.I08a26d39f0e7c2fa910bcba574b34d29c8bb8aed@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk1ODgzMzcyMDAwLkkwOGEyNmQzOWYwZTdjMmZhOTEwYmNiYTU3NGIzNGQyOWM4YmI4YWVkQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <864e1bda83a70a4cd91c2ca9c1495fef56214256-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xXQLh-000000004yy-1tw2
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
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============2656990761439479060=="
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2656990761439479060==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="cGfqoaIbFuA="; charset=UTF-8

--cGfqoaIbFuA=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has uploaded a new patch set (#2) to the change originally cre=
ated by R=C4=83zvan Cojocaru=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/=
+/2365?usp=3Demail )

The following approvals got outdated and were removed=
:
Code-Review+2 by Gert Doering


Change subject: Remove the obsolete debug=
/ valgrind helpers
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E

Remove the obsolete debug/ valgrind helpers

doval has been broken =
since commit 34cb9132 ("build: standard directory
layout") moved it into de=
bug/: it looks up valgrind-suppress and the
openvpn binary relative to debu=
g/, where neither exists=2E
valgrind-suppress was last updated in commit 37=
10e66e ("updated
valgrind-suppress for OpenSSL 0=2E9=2E8") and only matches=
 glibc 2=2E5
objects=2E dovalns is a generic valgrind wrapper=2E

Drop the =
directory, its EXTRA_DIST entry and the memdbg=2Eh references
to the suppre=
ssions file=2E

Change-Id: I08a26d39f0e7c2fa910bcba574b34d29c8bb8aed
Signed=
-off-by: Razvan Cojocaru <razvanc@mailbox=2Eorg>
Acked-by: Gert Doering <ge=
rt@greenie=2Emuc=2Ede>
Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn=
/+/2365
Message-Id: <20261128163241=2E32170-1-gert@greenie=2Emuc=2Ede>
URL:=
 https://lore=2Ekernel=2Eorg/openvpn-devel/20261128163241=2E32170-1-gert@gr=
eenie=2Emuc=2Ede
Signed-off-by: Gert Doering <gert@greenie=2Emuc=2Ede>
---
=
M Makefile=2Eam
D debug/doval
D debug/dovalns
D debug/valgrind-suppress
M s=
rc/openvpn/memdbg=2Eh
5 files changed, 3 insertions(+), 1,197 deletions(-)
=


  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/65/236=
5/2

diff --git a/Makefile=2Eam b/Makefile=2Eam
index d3910ed=2E=2Ea8afa8e =
100644
--- a/Makefile=2Eam
+++ b/Makefile=2Eam
@@ -42,7 +42,6 @@
 
 EXTRA_D=
IST =3D \
 	contrib \
-	debug \
 	ltrc=2Einc \
 	CMakeLists=2Etxt \
 	CMake=
Presets=2Ejson \
diff --git a/debug/doval b/debug/doval
deleted file mode 1=
00755
index e215510=2E=2E0000000
--- a/debug/doval
+++ /dev/null
@@ -1,4 +0=
,0 @@
-#!/bin/bash
-PROGDIR=3D`dirname $0`
-unset LD_LIBRARY_PATH
-valgrind=
 --tool=3Dmemcheck --error-limit=3Dno --suppressions=3D$PROGDIR/debug/valgr=
ind-suppress --gen-suppressions=3Dall --leak-check=3Dfull --show-reachable=
=3Dyes --num-callers=3D32 $PROGDIR/openvpn "$@"
diff --git a/debug/dovalns =
b/debug/dovalns
deleted file mode 100755
index 482ae3f=2E=2E0000000
--- a/d=
ebug/dovalns
+++ /dev/null
@@ -1,2 +0,0 @@
-#!/bin/bash
-valgrind --tool=3D=
memcheck --error-limit=3Dno --gen-suppressions=3Dall --leak-check=3Dfull --=
show-reachable=3Dyes --num-callers=3D32 $*
diff --git a/debug/valgrind-supp=
ress b/debug/valgrind-suppress
deleted file mode 100644
index d7de12f=2E=2E=
0000000
--- a/debug/valgrind-suppress
+++ /dev/null
@@ -1,1182 +0,0 @@
-{
-=
   <insert a suppression name here>
-   Memcheck:Addr8
-   obj:/lib/ld-2=2E=
5=2Eso
-   obj:/lib/ld-2=2E5=2Eso
-   obj:/lib/ld-2=2E5=2Eso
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
-   Memcheck:Addr8
-   obj:/lib/ld-2=2E5=2Eso
-   obj:/lib/=
ld-2=2E5=2Eso
-   obj:/lib/ld-2=2E5=2Eso
-   obj:/lib/ld-2=2E5=2Eso
-   obj=
:/lib/ld-2=2E5=2Eso
-   obj:/lib/ld-2=2E5=2Eso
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
 Memcheck:Addr8
-   obj:/lib/ld-2=2E5=2Eso
-   obj:/lib/ld-2=2E5=2Eso
-   o=
bj:/lib/ld-2=2E5=2Eso
-   obj:/lib/ld-2=2E5=2Eso
-   obj:/lib/ld-2=2E5=2Eso=

-   obj:/lib/ld-2=2E5=2Eso
-   obj:/lib/ld-2=2E5=2Eso
-   obj:/lib/ld-2=2E=
5=2Eso
-   obj:/lib/ld-2=2E5=2Eso
-   obj:/lib/ld-2=2E5=2Eso
-   obj:/lib/l=
ibc-2=2E5=2Eso
-   obj:/lib/ld-2=2E5=2Eso
-   fun:__libc_dlopen_mode
-   fu=
n:__nss_lookup_function
-   obj:/lib/libc-2=2E5=2Eso
-   fun:getpwnam_r
-  =
 fun:getpwnam
-   fun:get_user
-   fun:management_open
-   fun:open_managem=
ent
-   fun:main
-}
-
-{
-   <insert a suppression name here>
-   Memcheck:=
Addr8
-   obj:/lib/ld-2=2E5=2Eso
-   obj:/lib/ld-2=2E5=2Eso
-   obj:/lib/ld=
-2=2E5=2Eso
-   obj:/lib/ld-2=2E5=2Eso
-   obj:/lib/ld-2=2E5=2Eso
-   obj:/=
lib/ld-2=2E5=2Eso
-   obj:/lib/ld-2=2E5=2Eso
-   obj:/lib/libc-2=2E5=2Eso
-=
   obj:/lib/ld-2=2E5=2Eso
-   fun:__libc_dlopen_mode
-   fun:__nss_lookup_f=
unction
-   fun:__nss_next
-   fun:gethostbyname_r
-   fun:gethostbyname
- =
  fun:getaddr
-   fun:resolve_remote
-   fun:link_socket_init_phase1
-   fu=
n:init_instance
-   fun:init_instance_handle_signals
-   fun:main
-}
-
-{
-=
   <insert a suppression name here>
-   Memcheck:Addr8
-   obj:/lib/ld-2=2E=
5=2Eso
-   obj:/lib/ld-2=2E5=2Eso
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
-   Memcheck:Addr8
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
-   obj:/lib/libdl-2=2E5=2Eso
-   obj:/lib/ld-2=2E5=2Eso
-   obj:/lib/li=
bdl-2=2E5=2Eso
-   fun:dlopen
-   fun:plugin_list_init
-   fun:init_plugins=

-   fun:main
-}
-
-{
-   <insert a suppression name here>
-   Memcheck:Add=
r8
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


Gerrit-MessageType: newpatchset
Gerrit-Project: openvpn
Gerrit-Branch: ma=
ster
Gerrit-Change-Id: I08a26d39f0e7c2fa910bcba574b34d29c8bb8aed
Gerrit-Cha=
nge-Number: 2365
Gerrit-PatchSet: 2
Gerrit-Owner: R=C4=83zvan Cojocaru <raz=
vanc@mailbox=2Eorg>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eo=
rg>
Gerrit-Reviewer: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit-CC: open=
vpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>

--cGfqoaIbFuA=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>uploaded patch set #2</strong> to the change originally created by R=C4=
=83zvan Cojocaru=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openv=
pn/+/2365?usp=3Demail">View Change</a></p><p>The following approvals got ou=
tdated and were removed:
Code-Review+2 by Gert Doering</p><pre class=3D"blo=
cks" style=3D"font-family: monospace,monospace; white-space: pre-wrap;">Rem=
ove the obsolete debug/ valgrind helpers<br><br>doval has been broken since=
 commit 34cb9132 (&quot;build: standard directory<br>layout&quot;) moved it=
 into debug/: it looks up valgrind-suppress and the<br>openvpn binary relat=
ive to debug/, where neither exists=2E<br>valgrind-suppress was last update=
d in commit 3710e66e (&quot;updated<br>valgrind-suppress for OpenSSL 0=2E9=
=2E8&quot;) and only matches glibc 2=2E5<br>objects=2E dovalns is a generic=
 valgrind wrapper=2E<br><br>Drop the directory, its EXTRA_DIST entry and th=
e memdbg=2Eh references<br>to the suppressions file=2E<br><br>Change-Id: I0=
8a26d39f0e7c2fa910bcba574b34d29c8bb8aed<br>Signed-off-by: Razvan Cojocaru &=
lt;razvanc@mailbox=2Eorg&gt;<br>Acked-by: Gert Doering &lt;gert@greenie=2Em=
uc=2Ede&gt;<br>Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2365<=
br>Message-Id: &lt;20261128163241=2E32170-1-gert@greenie=2Emuc=2Ede&gt;<br>=
URL: https://lore=2Ekernel=2Eorg/openvpn-devel/20261128163241=2E32170-1-ger=
t@greenie=2Emuc=2Ede<br>Signed-off-by: Gert Doering &lt;gert@greenie=2Emuc=
=2Ede&gt;<br>---<br>M Makefile=2Eam<br>D debug/doval<br>D debug/dovalns<br>=
D debug/valgrind-suppress<br>M src/openvpn/memdbg=2Eh<br>5 files changed, 3=
 insertions(+), 1,197 deletions(-)<br><br></pre><pre class=3D"blocks" style=
=3D"font-family: monospace,monospace; white-space: pre-wrap;">git pull ssh:=
//gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/65/2365/2</pre><pre sty=
le=3D"font-family: monospace,monospace; white-space: pre-wrap;"><span>diff =
--git a/Makefile=2Eam b/Makefile=2Eam</span><br><span>index d3910ed=2E=2Ea8=
afa8e 100644</span><br><span>--- a/Makefile=2Eam</span><br><span>+++ b/Make=
file=2Eam</span><br><span>@@ -42,7 +42,6 @@</span><br><span> </span><br><sp=
an> EXTRA_DIST =3D \</span><br><span> 	contrib \</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-	debug \</span><br><span> 	ltrc=2Einc \</span><b=
r><span> 	CMakeLists=2Etxt \</span><br><span> 	CMakePresets=2Ejson \</span>=
<br><span>diff --git a/debug/doval b/debug/doval</span><br><span>deleted fi=
le mode 100755</span><br><span>index e215510=2E=2E0000000</span><br><span>-=
-- a/debug/doval</span><br><span>+++ /dev/null</span><br><span>@@ -1,4 +0,0=
 @@</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#!/bin/bash</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-PROGDIR=3D`dirname $0`</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-unset LD_LIBRARY_PATH</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-valgrind --tool=3Dmemcheck =
--error-limit=3Dno --suppressions=3D$PROGDIR/debug/valgrind-suppress --gen-=
suppressions=3Dall --leak-check=3Dfull --show-reachable=3Dyes --num-callers=
=3D32 $PROGDIR/openvpn &quot;$@&quot;</span><br><span>diff --git a/debug/do=
valns b/debug/dovalns</span><br><span>deleted file mode 100755</span><br><s=
pan>index 482ae3f=2E=2E0000000</span><br><span>--- a/debug/dovalns</span><b=
r><span>+++ /dev/null</span><br><span>@@ -1,2 +0,0 @@</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-#!/bin/bash</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-valgrind --tool=3Dmemcheck --error-limit=3Dno --gen-s=
uppressions=3Dall --leak-check=3Dfull --show-reachable=3Dyes --num-callers=
=3D32 $*</span><br><span>diff --git a/debug/valgrind-suppress b/debug/valgr=
ind-suppress</span><br><span>deleted file mode 100644</span><br><span>index=
 d7de12f=2E=2E0000000</span><br><span>--- a/debug/valgrind-suppress</span><=
br><span>+++ /dev/null</span><br><span>@@ -1,1182 +0,0 @@</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-{</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-   &lt;insert a suppression name here&gt;</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-   Memcheck:Addr8</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2E=
so</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E=
5=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-=
2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib=
/ld-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:=
/lib/ld-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   =
obj:/lib/libc-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-   obj:/lib/ld-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-   fun:__libc_dlopen_mode</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-   fun:__nss_lookup_function</span><br><span style=3D"color: hsl=
(0, 100%, 40%);">-   obj:/lib/libc-2=2E5=2Eso</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-   fun:getgrnam_r</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-   fun:getgrnam</span><br><span style=3D"color: hsl(0, =
100%, 40%);">-   fun:get_group</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-   fun:do_init_first_time</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-   fun:init_instance</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-   fun:init_instance_handle_signals</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-   fun:tunnel_server_tcp</span><br><span style=3D=
"color: hsl(0, 100%, 40%);">-   fun:main</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-}</span><br><span style=3D"color: hsl(0, 100%, 40%);">-<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-{</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-   &lt;insert a suppression name here&gt;<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-   Memcheck:Addr8</spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=
=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=
=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/=
ld-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/=
lib/ld-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   o=
bj:/lib/ld-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
   obj:/lib/ld-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-   obj:/lib/ld-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-   obj:/lib/libc-2=2E5=2Eso</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-   fun:__libc_dlopen_mode</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-   fun:__nss_lookup_function</span><br><spa=
n style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/libc-2=2E5=2Eso</span><b=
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
obj:/lib/ld-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-   obj:/lib/ld-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-   obj:/lib/ld-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><span style=3D=
"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/libc-2=2E5=2Eso</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:__libc_dlopen_mode</s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:__nss_lookup_func=
tion</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/libc-=
2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:getp=
wnam_r</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:getpwnam=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:get_user</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:management_open</spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:open_management</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:main</span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-}</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%);">-{=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   &lt;insert a suppr=
ession name here&gt;</span><br><span style=3D"color: hsl(0, 100%, 40%);">- =
  Memcheck:Addr8</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   ob=
j:/lib/ld-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">- =
  obj:/lib/ld-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-   obj:/lib/ld-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><span style=3D"color: hsl(0,=
 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-   obj:/lib/libc-2=2E5=2Eso</span><br><span style=3D=
"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-   fun:__libc_dlopen_mode</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-   fun:__nss_lookup_function</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-   fun:__nss_next</span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-   fun:gethostbyname_r</span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">-   fun:gethostbyname</span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-   fun:getaddr</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-   fun:resolve_remote</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-   fun:link_socket_init_phase1</span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-   fun:init_instance</span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">-   fun:init_instance_handle_signal=
s</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:main</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-}</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-{</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   &lt;insert a =
suppression name here&gt;</span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-   Memcheck:Addr8</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
   obj:/lib/ld-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-   obj:/lib/ld-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-   obj:/lib/libc-2=2E5=2Eso</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-   fun:__libc_dlopen_mode</span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-   fun:__nss_lookup_function</spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/libc-2=2E5=2Es=
o</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:gethostbyname=
_r</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:gethostbynam=
e</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:getaddr</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:resolve_remote</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:link_socket_init_pha=
se1</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:init_instan=
ce</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:init_instanc=
e_handle_signals</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fu=
n:main</span><br><span style=3D"color: hsl(0, 100%, 40%);">-}</span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-{</span><br><span style=3D"color: hsl(0, 100%, 40%);">- =
  &lt;insert a suppression name here&gt;</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-   Memcheck:Addr8</span><br><span style=3D"color: hsl(0,=
 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/libdl-2=2E5=2Eso</s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Es=
o</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/libdl-2=
=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:dlope=
n</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:plugin_list_i=
nit</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:init_plugin=
s</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:main</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-}</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-{</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   &lt;insert a =
suppression name here&gt;</span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-   Memcheck:Addr8</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
   obj:/lib/ld-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-   obj:/lib/ld-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-   obj:/lib/libdl-2=2E5=2Eso</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/libdl-2=2E5=2Eso</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-   fun:dlopen</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-   fun:plugin_list_init</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-   fun:init_plugins</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-   fun:main</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-}</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-</span><br><span style=3D"color: hsl(0, 100%, 40%);">-{</span><br><spa=
n style=3D"color: hsl(0, 100%, 40%);">-   &lt;insert a suppression name her=
e&gt;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   Memcheck:Addr=
8</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=
=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=
=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/=
ld-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/=
lib/ld-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   o=
bj:/lib/libc-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-   obj:/lib/libdl-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-   obj:/lib/libdl-2=2E5=2Eso</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-   fun:dlsym</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-   fun:libdl_resolve_symbol</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-   fun:plugin_list_init</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-   fun:init_plugins</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-   fun:main</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-}</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">-{</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-   &lt;insert a suppression name here&gt;</span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">-   Memcheck:Addr8</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/libdl-2=2E=
5=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-=
2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib=
/libdl-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   f=
un:dlopen</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:plugi=
n_list_init</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:ini=
t_plugins</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:main<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-}</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-{</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   &lt;i=
nsert a suppression name here&gt;</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-   Memcheck:Addr8</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-   obj:/lib/ld-2=2E7=2Eso</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-   obj:/lib/ld-2=2E7=2Eso</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-   obj:/lib/ld-2=2E7=2Eso</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-   obj:/lib/ld-2=2E7=2Eso</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E7=2Eso</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E7=2Eso</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E7=2Eso</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E7=2Eso</span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E7=2Eso</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E7=2Eso</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/libc-2=2E7=2Eso=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E7=
=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:__libc_dl=
open_mode</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:__nss=
_lookup_function</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   ob=
j:/lib/libc-2=2E7=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-   fun:getgrnam_r</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   =
fun:getgrnam</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:ge=
t_group</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:do_init=
_first_time</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:ini=
t_instance</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:init=
_instance_handle_signals</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-   fun:tunnel_server_tcp</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-   fun:main</span><br><span style=3D"color: hsl(0, 100%, 40%);">-}</s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-{</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-   &lt;insert a suppression name here&gt;</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-   Memcheck:Addr8</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E7=2Eso</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E7=2Eso</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E7=2Eso</span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E7=2Eso</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E7=2Eso</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E7=2Eso</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E7=2E=
so</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E=
7=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-=
2=2E7=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib=
/ld-2=2E7=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:=
/lib/libc-2=2E7=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">- =
  obj:/lib/ld-2=2E7=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-   fun:__libc_dlopen_mode</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-   fun:__nss_lookup_function</span><br><span style=3D"color: hsl(0, =
100%, 40%);">-   obj:/lib/libc-2=2E7=2Eso</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-   fun:getgrnam_r</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-   fun:getgrnam</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-   fun:get_group</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-   fun:do_init_first_time</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-   fun:init_instance</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-   fun:init_instance_handle_signals</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-   fun:tunnel_server_udp</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-   fun:main</span><br><span style=3D"color: hsl(0,=
 100%, 40%);">-}</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">-{</span><br><span style=3D=
"color: hsl(0, 100%, 40%);">-   &lt;insert a suppression name here&gt;</spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">-   Memcheck:Addr8</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E7=2Eso</spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E7=2Eso<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E7=
=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=
=2E7=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/=
ld-2=2E7=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/=
lib/ld-2=2E7=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   o=
bj:/lib/ld-2=2E7=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
   obj:/lib/ld-2=2E7=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-   obj:/lib/ld-2=2E7=2Eso</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-   obj:/lib/ld-2=2E7=2Eso</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-   obj:/lib/libc-2=2E7=2Eso</span><br><span style=3D"color: hsl=
(0, 100%, 40%);">-   obj:/lib/ld-2=2E7=2Eso</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-   fun:__libc_dlopen_mode</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-   fun:__nss_lookup_function</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/libc-2=2E7=2Eso</span><br><spa=
n style=3D"color: hsl(0, 100%, 40%);">-   fun:getgrnam_r</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-   fun:getgrnam</span><br><span style=3D=
"color: hsl(0, 100%, 40%);">-   fun:get_group</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-   fun:management_open</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-   fun:open_management</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-   fun:main</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-}</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-{</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-   &lt;insert a suppression name here&gt;</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-   Memcheck:Addr8</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E7=2Eso</=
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
00%, 40%);">-   obj:/lib/libc-2=2E7=2Eso</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-   obj:/lib/ld-2=2E7=2Eso</span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-   fun:__libc_dlopen_mode</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-   fun:__nss_lookup_function</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/libc-2=2E7=2Eso</span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-   fun:getpwnam_r</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-   fun:getpwnam</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-   fun:get_user</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-   fun:management_open</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-   fun:open_management</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-   fun:main</span><br><span style=3D"color: hsl=
(0, 100%, 40%);">-}</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-{</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-   &lt;insert a suppression name here&gt;</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-   Memcheck:Cond</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:BN_div</span><br><spa=
n style=3D"color: hsl(0, 100%, 40%);">-   fun:BN_MONT_CTX_set</span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-   fun:BN_MONT_CTX_set_locked</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/usr/lib/libcrypto=
=2Eso=2E0=2E9=2E8</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   f=
un:RSA_verify</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:E=
VP_VerifyFinal</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:=
ASN1_item_verify</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   ob=
j:/usr/lib/libcrypto=2Eso=2E0=2E9=2E8</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-   fun:X509_verify_cert</span><br><span style=3D"color: hsl=
(0, 100%, 40%);">-   fun:ssl_verify_cert_chain</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-   fun:ssl3_get_client_certificate</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-   fun:ssl3_accept</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-   fun:ssl3_read_bytes</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-   fun:ssl3_read</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-   obj:/usr/lib/libssl=2Eso=2E0=2E9=2E8</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:BIO_read</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-   fun:bio_read</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-   fun:tls_process</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-   fun:tls_multi_process</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-   fun:check_tls_dowork</span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-   fun:pre_select</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-   fun:multi_process_post</span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-   fun:multi_process_incoming_link<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:multi_tcp_actio=
n</span><br><span style=3D"color: hsl(0, 100%, 40%);">-}</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=3D"color: hsl(0, =
100%, 40%);">-{</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   &lt=
;insert a suppression name here&gt;</span><br><span style=3D"color: hsl(0, =
100%, 40%);">-   Memcheck:Cond</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-   fun:BN_div</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-   fun:BN_MONT_CTX_set</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-   fun:BN_MONT_CTX_set_locked</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-   obj:/usr/lib/libcrypto=2Eso=2E0=2E9=2E8</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-   fun:ssl3_ctx_ctrl</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-   fun:init_ssl</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-   fun:init_instance</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-   fun:init_instance_handle_signals</span><br><spa=
n style=3D"color: hsl(0, 100%, 40%);">-   fun:tunnel_server_tcp</span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-   fun:main</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-}</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%);">-{</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-   &lt;insert a suppression n=
ame here&gt;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   Memche=
ck:Cond</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:BN_div<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:BN_MONT_CTX_set=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:BN_MONT_CTX_se=
t_locked</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/usr/l=
ib/libcrypto=2Eso=2E0=2E9=2E8</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-   fun:ssl3_ctx_ctrl</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-   fun:init_ssl</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-   fun:init_instance</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
   fun:init_instance_handle_signals</span><br><span style=3D"color: hsl(0, =
100%, 40%);">-   fun:tunnel_server_udp</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-   fun:main</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-}</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">-{</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-   &lt;insert a suppression name here&gt;</span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">-   Memcheck:Cond</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-   fun:BN_div</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-   fun:BN_MONT_CTX_set</span><br><span style=3D=
"color: hsl(0, 100%, 40%);">-   fun:BN_MONT_CTX_set_locked</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-   obj:/usr/lib/libcrypto=2Eso=2E0=2E9=
=2E8</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/usr/lib/l=
ibcrypto=2Eso=2E0=2E9=2E8</span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-   fun:RSA_sign</span><br><span style=3D"color: hsl(0, 100%, 40%);">-  =
 fun:ssl3_send_server_key_exchange</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-   fun:ssl3_accept</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-   fun:ssl3_read_bytes</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-   fun:ssl3_read</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-   obj:/usr/lib/libssl=2Eso=2E0=2E9=2E8</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-   fun:BIO_read</span><br><span style=3D"color: hsl=
(0, 100%, 40%);">-   fun:bio_read</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-   fun:tls_process</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-   fun:tls_multi_process</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-   fun:check_tls_dowork</span><br><span style=3D"color: hsl(0, =
100%, 40%);">-   fun:pre_select</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-   fun:multi_process_post</span><br><span style=3D"color: hsl(0, =
100%, 40%);">-   fun:multi_process_incoming_link</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-   fun:multi_tcp_action</span><br><span style=3D=
"color: hsl(0, 100%, 40%);">-   fun:tunnel_server_tcp</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-   fun:main</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-}</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-</span><br><span style=3D"color: hsl(0, 100%, 40%);">-{</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-   &lt;insert a suppression name here&g=
t;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   Memcheck:Cond</s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:BN_div</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-   fun:BN_MONT_CTX_set</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-   fun:BN_mod_exp_mont</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-   fun:BN_BLINDING_create_para=
m</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:RSA_setup_bli=
nding</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/usr/lib/=
libcrypto=2Eso=2E0=2E9=2E8</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-   obj:/usr/lib/libcrypto=2Eso=2E0=2E9=2E8</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-   fun:RSA_sign</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-   fun:ssl3_send_server_key_exchange</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-   fun:ssl3_accept</span><br><span style=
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
span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:tunnel_server_tc=
p</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:main</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-}</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-{</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   &lt;insert a =
suppression name here&gt;</span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-   Memcheck:Cond</span><br><span style=3D"color: hsl(0, 100%, 40%);">- =
  fun:BN_div</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:BN=
_nnmod</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:BN_mod_i=
nverse</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:BN_MONT_=
CTX_set</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:BN_MONT=
_CTX_set_locked</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj=
:/usr/lib/libcrypto=2Eso=2E0=2E9=2E8</span><br><span style=3D"color: hsl(0,=
 100%, 40%);">-   fun:ssl3_ctx_ctrl</span><br><span style=3D"color: hsl(0, =
100%, 40%);">-   fun:init_ssl</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-   fun:init_instance</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-   fun:init_instance_handle_signals</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-   fun:tunnel_server_tcp</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-   fun:main</span><br><span style=3D"color: hsl(0, =
100%, 40%);">-}</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-{</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-   &lt;insert a suppression name here&gt;</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-   Memcheck:Cond</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-   fun:BN_div</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-   fun:BN_nnmod</span><br><span style=3D=
"color: hsl(0, 100%, 40%);">-   fun:BN_mod_inverse</span><br><span style=3D=
"color: hsl(0, 100%, 40%);">-   fun:BN_MONT_CTX_set</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-   fun:BN_MONT_CTX_set_locked</span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-   obj:/usr/lib/libcrypto=2Eso=2E0=
=2E9=2E8</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:ssl3_c=
tx_ctrl</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:init_ss=
l</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:init_instance=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:init_instance_=
handle_signals</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:=
tunnel_server_udp</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   f=
un:main</span><br><span style=3D"color: hsl(0, 100%, 40%);">-}</span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-{</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
   &lt;insert a suppression name here&gt;</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-   Memcheck:Cond</span><br><span style=3D"color: hsl(0,=
 100%, 40%);">-   fun:BN_mod_inverse</span><br><span style=3D"color: hsl(0,=
 100%, 40%);">-   fun:BN_MONT_CTX_set</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-   fun:BN_MONT_CTX_set_locked</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-   obj:/usr/lib/libcrypto=2Eso=2E0=2E9=2E8</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-   fun:RSA_verify</span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">-   fun:EVP_VerifyFinal</span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-   fun:ASN1_item_verify</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/usr/lib/libcrypto=2Eso=
=2E0=2E9=2E8</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:X5=
09_verify_cert</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:=
ssl_verify_cert_chain</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
   fun:ssl3_get_client_certificate</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-   fun:ssl3_accept</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-   fun:ssl3_read_bytes</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-   fun:ssl3_read</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-   obj:/usr/lib/libssl=2Eso=2E0=2E9=2E8</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-   fun:BIO_read</span><br><span style=3D"color: hsl=
(0, 100%, 40%);">-   fun:bio_read</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-   fun:tls_process</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-   fun:tls_multi_process</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-   fun:check_tls_dowork</span><br><span style=3D"color: hsl(0, =
100%, 40%);">-   fun:pre_select</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-   fun:multi_process_post</span><br><span style=3D"color: hsl(0, =
100%, 40%);">-   fun:multi_process_incoming_link</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-   fun:multi_tcp_action</span><br><span style=3D=
"color: hsl(0, 100%, 40%);">-}</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%);">-{</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-   &lt;insert a suppression name=
 here&gt;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   Memcheck:=
Cond</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:BN_mod_inv=
erse</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:BN_MONT_CT=
X_set</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:BN_MONT_C=
TX_set_locked</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/=
usr/lib/libcrypto=2Eso=2E0=2E9=2E8</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-   fun:ssl3_ctx_ctrl</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-   fun:init_ssl</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-   fun:init_instance</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-   fun:init_instance_handle_signals</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-   fun:tunnel_server_tcp</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-   fun:main</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-}</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-{</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-   &lt;insert a suppression name here&gt;</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-   Memcheck:Cond</span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">-   fun:BN_mod_inverse</span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">-   fun:BN_MONT_CTX_set</span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-   fun:BN_MONT_CTX_set_locked</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/usr/lib/libcrypto=
=2Eso=2E0=2E9=2E8</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   f=
un:ssl3_ctx_ctrl</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fu=
n:init_ssl</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:init=
_instance</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:init_=
instance_handle_signals</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-   fun:tunnel_server_udp</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-   fun:main</span><br><span style=3D"color: hsl(0, 100%, 40%);">-}</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=3D=
"color: hsl(0, 100%, 40%);">-{</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-   &lt;insert a suppression name here&gt;</span><br><span style=3D=
"color: hsl(0, 100%, 40%);">-   Memcheck:Cond</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-   fun:BN_mod_inverse</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-   fun:BN_MONT_CTX_set</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-   fun:BN_MONT_CTX_set_locked</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-   obj:/usr/lib/libcrypto=2Eso=2E0=2E9=2E8=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/usr/lib/libcr=
ypto=2Eso=2E0=2E9=2E8</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
   fun:RSA_sign</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun=
:ssl3_send_server_key_exchange</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-   fun:ssl3_accept</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-   fun:ssl3_read_bytes</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-   fun:ssl3_read</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-   obj:/usr/lib/libssl=2Eso=2E0=2E9=2E8</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-   fun:BIO_read</span><br><span style=3D"color: hsl(0, =
100%, 40%);">-   fun:bio_read</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-   fun:tls_process</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-   fun:tls_multi_process</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-   fun:check_tls_dowork</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-   fun:pre_select</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-   fun:multi_process_post</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-   fun:multi_process_incoming_link</span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-   fun:multi_tcp_action</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-   fun:tunnel_server_tcp</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-   fun:main</span><br><span style=3D"color: hsl=
(0, 100%, 40%);">-}</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-{</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-   &lt;insert a suppression name here&gt;</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-   Memcheck:Cond</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:BN_mod_inverse</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:BN_MONT_CTX_set</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:BN_mod_exp_mont</spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:BN_BLINDING_create_=
param</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:RSA_setup=
_blinding</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/usr/=
lib/libcrypto=2Eso=2E0=2E9=2E8</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-   obj:/usr/lib/libcrypto=2Eso=2E0=2E9=2E8</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-   fun:RSA_sign</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-   fun:ssl3_send_server_key_exchange</span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">-   fun:ssl3_accept</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-   fun:ssl3_read_bytes</span><br><spa=
n style=3D"color: hsl(0, 100%, 40%);">-   fun:ssl3_read</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-   obj:/usr/lib/libssl=2Eso=2E0=2E9=2E8</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:BIO_read</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:bio_read</span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-   fun:tls_process</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-   fun:tls_multi_process</span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-   fun:check_tls_dowork</span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-   fun:pre_select</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-   fun:multi_process_post</span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-   fun:multi_process_incoming_lin=
k</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:multi_tcp_act=
ion</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:tunnel_serv=
er_tcp</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:main</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-}</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-{</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   &lt;in=
sert a suppression name here&gt;</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-   Memcheck:Cond</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, =
100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><span style=3D"color: hsl=
(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-   obj:*</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-   obj:*</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
   obj:*</span><br><span style=3D"color: hsl(0, 100%, 40%);">-}</span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-{</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-   &lt;insert a suppression name here&gt;</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-   Memcheck:Cond</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/libc-2=2E5=2Eso</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:__libc_dlopen_=
mode</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:__nss_look=
up_function</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:__n=
ss_next</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:gethost=
byname_r</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:gethos=
tbyname</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:getaddr=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:resolve_remote=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:link_socket_in=
it_phase1</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:init_=
instance</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:init_i=
nstance_handle_signals</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-   fun:main</span><br><span style=3D"color: hsl(0, 100%, 40%);">-}</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-{</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-   &lt;insert a suppression name here&gt;</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-   Memcheck:Cond</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/libc-2=2E5=2Eso=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=
=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:__libc_dl=
open_mode</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:__nss=
_lookup_function</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   ob=
j:/lib/libc-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-   fun:getgrnam_r</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   =
fun:getgrnam</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:ge=
t_group</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:do_init=
_first_time</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:ini=
t_instance</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:init=
_instance_handle_signals</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-   fun:tunnel_server_tcp</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-   fun:main</span><br><span style=3D"color: hsl(0, 100%, 40%);">-}</s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-{</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-   &lt;insert a suppression name here&gt;</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-   Memcheck:Cond</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2E=
so</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/libc-2=
=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/=
ld-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:_=
_libc_dlopen_mode</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   f=
un:__nss_lookup_function</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-   obj:/lib/libc-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-   fun:gethostbyname_r</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-   fun:gethostbyname</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-   fun:getaddr</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-   fun:resolve_remote</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-   fun:link_socket_init_phase1</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-   fun:init_instance</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-   fun:init_instance_handle_signals</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-   fun:main</span><br><span style=3D"color: hsl(0, =
100%, 40%);">-}</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-{</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-   &lt;insert a suppression name here&gt;</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-   Memcheck:Cond</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Es=
o</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=
=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=
=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/=
libc-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj=
:/lib/ld-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">-  =
 fun:__libc_dlopen_mode</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-   fun:__nss_lookup_function</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-   fun:__nss_next</span><br><span style=3D"color: hsl(0, 100%, 40%=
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
><span style=3D"color: hsl(0, 100%, 40%);">-   Memcheck:Cond</span><br><spa=
n style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Es=
o</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=
=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/libc=
-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/li=
b/ld-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun=
:__libc_dlopen_mode</span><br><span style=3D"color: hsl(0, 100%, 40%);">-  =
 fun:__nss_lookup_function</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-   obj:/lib/libc-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-   fun:getgrnam_r</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-   fun:getgrnam</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-   fun:get_group</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   f=
un:do_init_first_time</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
   fun:init_instance</span><br><span style=3D"color: hsl(0, 100%, 40%);">- =
  fun:init_instance_handle_signals</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-   fun:tunnel_server_tcp</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-   fun:main</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-}</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-{</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-   &lt;insert a suppression name here&gt;</span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-   Memcheck:Cond</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><spa=
n style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Es=
o</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/libc-2=
=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/=
ld-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:_=
_libc_dlopen_mode</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   f=
un:__nss_lookup_function</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-   obj:/lib/libc-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-   fun:gethostbyname_r</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-   fun:gethostbyname</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-   fun:getaddr</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-   fun:resolve_remote</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-   fun:link_socket_init_phase1</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-   fun:init_instance</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-   fun:init_instance_handle_signals</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-   fun:main</span><br><span style=3D"color: hsl(0, =
100%, 40%);">-}</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-{</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-   &lt;insert a suppression name here&gt;</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-   Memcheck:Cond</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Es=
o</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=
=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/libc=
-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/li=
b/ld-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun=
:__libc_dlopen_mode</span><br><span style=3D"color: hsl(0, 100%, 40%);">-  =
 fun:__nss_lookup_function</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-   fun:__nss_next</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-   fun:gethostbyname_r</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-   fun:gethostbyname</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-   fun:getaddr</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun=
:resolve_remote</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun=
:link_socket_init_phase1</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-   fun:init_instance</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-   fun:init_instance_handle_signals</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-   fun:main</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-}</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-{</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-   &lt;insert a suppression name here&gt;</span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-   Memcheck:Cond</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><spa=
n style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/libc-2=2E5=
=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=
=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:__lib=
c_dlopen_mode</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:_=
_nss_lookup_function</span><br><span style=3D"color: hsl(0, 100%, 40%);">- =
  obj:/lib/libc-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-   fun:getgrnam_r</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-   fun:getgrnam</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fu=
n:get_group</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:do_=
init_first_time</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun=
:init_instance</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:=
init_instance_handle_signals</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-   fun:tunnel_server_tcp</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-   fun:main</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
}</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-{</span><br><span style=3D"color: hsl(0, =
100%, 40%);">-   &lt;insert a suppression name here&gt;</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-   Memcheck:Cond</span><br><span style=3D=
"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/libc-2=2E5=2Eso</s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Es=
o</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:__libc_dlopen=
_mode</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:__nss_loo=
kup_function</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/l=
ib/libc-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   =
fun:getgrnam_r</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:=
getgrnam</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:get_gr=
oup</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:do_init_fir=
st_time</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:init_in=
stance</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:init_ins=
tance_handle_signals</span><br><span style=3D"color: hsl(0, 100%, 40%);">- =
  fun:tunnel_server_udp</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-   fun:main</span><br><span style=3D"color: hsl(0, 100%, 40%);">-}</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-{</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-   &lt;insert a suppression name here&gt;</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-   Memcheck:Cond</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><span style=3D=
"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/libc-2=2E5=2Eso</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:__libc_dlopen_mode</s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:__nss_lookup_func=
tion</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/libc-=
2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:geth=
ostbyname_r</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:get=
hostbyname</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:geta=
ddr</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:resolve_rem=
ote</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:link_socket=
_init_phase1</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:in=
it_instance</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:ini=
t_instance_handle_signals</span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-   fun:main</span><br><span style=3D"color: hsl(0, 100%, 40%);">-}</spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-{</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-   &lt;insert a suppression name here&gt;</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-   Memcheck:Cond</span><br><span style=3D"color=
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
etpwnam_r</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:getpw=
nam</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:get_user</s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:management_open</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:open_management<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:main</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-}</span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-{</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   &lt;insert a su=
ppression name here&gt;</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-   Memcheck:Cond</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   =
obj:/lib/ld-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-   obj:/lib/ld-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-   obj:/lib/ld-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-   obj:/lib/libc-2=2E5=2Eso</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-   obj:/lib/libdl-2=2E5=2Eso</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-   obj:/lib/libdl-2=2E5=2Eso</span><br><spa=
n style=3D"color: hsl(0, 100%, 40%);">-   fun:dlsym</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-   fun:libdl_resolve_symbol</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-   fun:plugin_list_init</span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-   fun:init_plugins</span><br><span=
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
   obj:/lib/libdl-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-   obj:/lib/ld-2=2E5=2Eso</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-   obj:/lib/libdl-2=2E5=2Eso</span><br><span style=3D"color: hsl=
(0, 100%, 40%);">-   fun:dlopen</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-   fun:plugin_list_init</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-   fun:init_plugins</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-   fun:main</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
}</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-{</span><br><span style=3D"color: hsl(0, =
100%, 40%);">-   &lt;insert a suppression name here&gt;</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-   Memcheck:Leak</span><br><span style=3D=
"color: hsl(0, 100%, 40%);">-   fun:malloc</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-   fun:CRYPTO_malloc</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-   fun:sk_new</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-   obj:/usr/lib/libssl=2Eso=2E0=2E9=2E8</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-   fun:SSL_COMP_get_compression_methods</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:SSL_library_init</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:init_ssl_lib</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:init_static</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:main</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-}</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%);">-{</s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">-   &lt;insert a suppress=
ion name here&gt;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   M=
emcheck:Leak</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:ma=
lloc</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:__nss_look=
up_function</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:*</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:*</span><br><spa=
n style=3D"color: hsl(0, 100%, 40%);">-   fun:getgrnam_r</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-   fun:getgrnam</span><br><span style=3D=
"color: hsl(0, 100%, 40%);">-   fun:get_group</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-   fun:do_init_first_time</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-   fun:init_instance</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-   fun:init_instance_handle_signals</span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">-   fun:main</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-}</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%);">-{</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-   &lt;insert a suppression n=
ame here&gt;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   Memche=
ck:Leak</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:malloc<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:__nss_lookup_fu=
nction</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:*</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:*</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-   fun:getgrnam_r</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-   fun:getgrnam</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-   fun:get_group</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-   fun:do_init_first_time</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-   fun:init_instance</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-   fun:init_instance_handle_signals</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-   fun:tunnel_server_tcp</span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">-   fun:main</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-}</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%);">-{</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-   &lt;insert a suppression n=
ame here&gt;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   Memche=
ck:Leak</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:malloc<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:__nss_lookup_fu=
nction</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:*</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:*</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-   fun:getgrnam_r</span><br><span style=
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
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:__nss_lookup_fu=
nction</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:*</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:*</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-   fun:getpwnam_r</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-   fun:getpwnam</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-   fun:get_user</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-   fun:management_open</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-   fun:open_management</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-   fun:main</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-}</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-{</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-   &lt;insert a suppression name here&gt;</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-   Memcheck:Leak</span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">-   fun:malloc</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-   fun:getdelim</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-   fun:getpass</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-   fun:get_console_input</span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-   fun:get_user_pass</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-   fun:context_init_1</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-   fun:main</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-}</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-{</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-   &lt;insert a suppression name here&gt;</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-   Memcheck:Leak</span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">-   fun:malloc</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-   fun:tsearch</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-   fun:__nss_lookup_function</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-   obj:*</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-   obj:*</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-   fun:getgrnam_r</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-   fun:getgrnam</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   =
fun:get_group</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:d=
o_init_first_time</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   f=
un:init_instance</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fu=
n:init_instance_handle_signals</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-   fun:main</span><br><span style=3D"color: hsl(0, 100%, 40%);">-}=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-{</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-   &lt;insert a suppression name here&gt;</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-   Memcheck:Leak</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-   fun:malloc</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-   fun:tsearch</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-   fun:__nss_lookup_function</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-   obj:*</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-   obj:*</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun=
:getgrnam_r</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:get=
grnam</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:get_group=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:do_init_first_=
time</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:init_insta=
nce</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:init_instan=
ce_handle_signals</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   f=
un:tunnel_server_tcp</span><br><span style=3D"color: hsl(0, 100%, 40%);">- =
  fun:main</span><br><span style=3D"color: hsl(0, 100%, 40%);">-}</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-{</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-   &lt;insert a suppression name here&gt;</span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-   Memcheck:Leak</span><br><span style=3D"color: hsl=
(0, 100%, 40%);">-   fun:malloc</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-   fun:tsearch</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-   fun:__nss_lookup_function</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-   obj:*</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   =
obj:*</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:getgrnam_=
r</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:getgrnam</spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:get_group</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-   fun:do_init_first_time</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:init_instance</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:init_instance_handle_=
signals</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:tunnel_=
server_udp</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:main=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-}</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-{</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   &lt;=
insert a suppression name here&gt;</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-   Memcheck:Leak</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-   fun:malloc</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
   fun:tsearch</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:=
__nss_lookup_function</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
   obj:*</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:*</spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:getgrnam_r</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-   fun:getgrnam</span><br><spa=
n style=3D"color: hsl(0, 100%, 40%);">-   fun:get_group</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-   fun:management_open</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-   fun:open_management</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-   fun:main</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-}</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%);">-{</span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-   &lt;insert a suppression name he=
re&gt;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   Memcheck:Lea=
k</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:malloc</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:tsearch</span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-   fun:__nss_lookup_function</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-   obj:*</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-   obj:*</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-   fun:getpwnam_r</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-   fun:getpwnam</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-   fun:get_user</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-   fun:management_open</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-   fun:open_management</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-   fun:main</span><br><span style=3D"color: hsl(0, 100%, 40%);">-}</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-{</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-   &lt;insert a suppression name here&gt;</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-   Memcheck:Leak</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-   fun:malloc</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-   obj:/lib/libc-2=2E5=2Eso</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-   fun:__nss_database_lookup</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-   obj:*</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-   obj:*</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-   fun:getgrnam_r</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-   fun:getgrnam</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   f=
un:get_group</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:do=
_init_first_time</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fu=
n:init_instance</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun=
:init_instance_handle_signals</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-   fun:main</span><br><span style=3D"color: hsl(0, 100%, 40%);">-}<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-{</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-   &lt;insert a suppression name here&gt;</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-   Memcheck:Leak</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-   fun:malloc</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-   obj:/lib/libc-2=2E5=2Eso</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-   fun:__nss_database_lookup</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-   obj:*</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-   obj:*</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-   fun:getgrnam_r</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-   fun:getgrnam</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   f=
un:get_group</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:do=
_init_first_time</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fu=
n:init_instance</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun=
:init_instance_handle_signals</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-   fun:tunnel_server_tcp</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-   fun:main</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-}</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-{</span><br><span style=3D"color: hsl(0,=
 100%, 40%);">-   &lt;insert a suppression name here&gt;</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-   Memcheck:Leak</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-   fun:malloc</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-   obj:/lib/libc-2=2E5=2Eso</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-   fun:__nss_database_lookup</span><br><spa=
n style=3D"color: hsl(0, 100%, 40%);">-   obj:*</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-   obj:*</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-   fun:getgrnam_r</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-   fun:getgrnam</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-   fun:get_group</span><br><span style=3D"color: hsl(0, 100%, 40%);">-  =
 fun:do_init_first_time</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-   fun:init_instance</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-   fun:init_instance_handle_signals</span><br><span style=3D"color: hsl(0,=
 100%, 40%);">-   fun:tunnel_server_udp</span><br><span style=3D"color: hsl=
(0, 100%, 40%);">-   fun:main</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-}</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-{</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-   &lt;insert a suppression name here&gt;</span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-   Memcheck:Leak</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-   fun:malloc</span><br><span style=3D=
"color: hsl(0, 100%, 40%);">-   obj:/lib/libc-2=2E5=2Eso</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-   fun:__nss_database_lookup</span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-   obj:*</span><br><span style=3D=
"color: hsl(0, 100%, 40%);">-   obj:*</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-   fun:getpwnam_r</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-   fun:getpwnam</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-   fun:get_user</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
   fun:management_open</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-   fun:open_management</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-   fun:main</span><br><span style=3D"color: hsl(0, 100%, 40%);">-}</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-{</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-   &lt;insert a suppression name here&gt;</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-   Memcheck:Leak</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-   fun:malloc</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-   obj:/lib/libc-2=2E7=2Eso</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-   fun:__nss_database_lookup</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-   obj:*</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-   obj:*</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
   fun:getgrnam_r</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   f=
un:getgrnam</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:get=
_group</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:do_init_=
first_time</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:init=
_instance</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:init_=
instance_handle_signals</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-   fun:tunnel_server_tcp</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-   fun:main</span><br><span style=3D"color: hsl(0, 100%, 40%);">-}</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=3D=
"color: hsl(0, 100%, 40%);">-{</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-   &lt;insert a suppression name here&gt;</span><br><span style=3D=
"color: hsl(0, 100%, 40%);">-   Memcheck:Leak</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-   fun:malloc</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-   obj:/lib/libc-2=2E7=2Eso</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-   fun:__nss_database_lookup</span><br><span style=3D=
"color: hsl(0, 100%, 40%);">-   obj:*</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-   obj:*</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-   fun:getgrnam_r</span><br><span style=3D"color: hsl(0, 100%, 40%);">- =
  fun:getgrnam</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:=
get_group</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:do_in=
it_first_time</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:i=
nit_instance</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:in=
it_instance_handle_signals</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-   fun:tunnel_server_udp</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-   fun:main</span><br><span style=3D"color: hsl(0, 100%, 40%);">-}<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-{</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-   &lt;insert a suppression name here&gt;</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-   Memcheck:Leak</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-   fun:malloc</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-   obj:/lib/libc-2=2E7=2Eso</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-   fun:__nss_database_lookup</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-   obj:*</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-   obj:*</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-   fun:getpwnam_r</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-   fun:getpwnam</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   f=
un:get_user</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:man=
agement_open</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:op=
en_management</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   fun:m=
ain</span><br><span style=3D"color: hsl(0, 100%, 40%);">-}</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-{</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   &=
lt;insert a suppression name here&gt;</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-   Memcheck:Cond</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-   fun:BN_mod_inverse</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-}</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-{</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-   &lt;insert a suppression name here&gt;</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-   Memcheck:Cond</span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-   fun:BN_div</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-}</span><br><span>diff --git a/src/openvpn/=
memdbg=2Eh b/src/openvpn/memdbg=2Eh</span><br><span>index 1f94582=2E=2E62c7=
5ec 100644</span><br><span>--- a/src/openvpn/memdbg=2Eh</span><br><span>+++=
 b/src/openvpn/memdbg=2Eh</span><br><span>@@ -26,20 +26,15 @@</span><br><sp=
an> /*</span><br><span>  * Valgrind debugging support=2E</span><br><span>  =
*</span><br><span style=3D"color: hsl(0, 100%, 40%);">- * Valgrind is a gre=
at tool for debugging memory issues,</span><br><span style=3D"color: hsl(0,=
 100%, 40%);">- * though it seems to generate a lot of warnings in OpenSSL<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">- * about uninitialized=
 data=2E To silence these warnings,</span><br><span style=3D"color: hsl(0, =
100%, 40%);">- * I&#39;ve put together a suppressions file</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">- * in debug/valgrind-suppress=2E</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+ * Valgrind is a great to=
ol for debugging memory issues=2E</span><br><span>  *</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">- * Also, grep for VALGRIND_MAKE_READABLE in=
 the OpenVPN source=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+ * Grep for VALGRIND_MAKE_READABLE in the OpenVPN source=2E</span><br><s=
pan>  * Because valgrind thinks that some of the data passed from</span><br=
><span>  * OpenSSL back to OpenVPN is tainted due to being sourced</span><b=
r><span>  * from uninitialized data, we need to untaint it before use --</s=
pan><br><span>  * otherwise we will get a lot of useless warnings=2E</span>=
<br><span>  *</span><br><span style=3D"color: hsl(0, 100%, 40%);">- *   val=
grind --tool=3Dmemcheck --error-limit=3Dno --suppressions=3Ddebug/valgrind-=
suppress</span><br><span style=3D"color: hsl(0, 100%, 40%);">- * --gen-supp=
ressions=3Dyes =2E/openvpn =2E=2E=2E</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+ *   valgrind --tool=3Dmemcheck --error-limit=3Dno --gen-s=
uppressions=3Dyes =2E/openvpn =2E=2E=2E</span><br><span>  */</span><br><spa=
n> </span><br><span> #ifdef USE_VALGRIND</span><br></pre><p>To view, visit =
<a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2365?usp=3Demail">cha=
nge 2365</a>=2E To unsubscribe, or for help writing mail filters, visit <a =
href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=
=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div it=
emscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><li=
nk itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2365=
?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div=
>

<div style=3D"display:none"> Gerrit-MessageType: newpatchset </div>
<div=
 style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"displ=
ay:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-=
Change-Id: I08a26d39f0e7c2fa910bcba574b34d29c8bb8aed </div>
<div style=3D"d=
isplay:none"> Gerrit-Change-Number: 2365 </div>
<div style=3D"display:none"=
> Gerrit-PatchSet: 2 </div>
<div style=3D"display:none"> Gerrit-Owner: R=C4=
=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display=
:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </=
div>
<div style=3D"display:none"> Gerrit-Reviewer: Gert Doering &lt;gert@gr=
eenie=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn=
-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>

</body></htm=
l>
--cGfqoaIbFuA=--


--===============2656990761439479060==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============2656990761439479060==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============2656990761439479060==--

