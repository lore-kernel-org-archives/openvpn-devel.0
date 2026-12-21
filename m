Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8571606A333
	for <openvpn-devel@archiver.kernel.org>; Mon, 21 Dec 2026 12:13:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=SdUCh5f8;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=mUqbgKGU;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=XJmM5slw;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=DFKx3JIv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=3UFVlD1cTDKDfe/P7c7BRm4jG4lonTxwOs7ZABdwXCg=; b=SdUCh5f8xP4u4RSkcBsdnd2/lz
	kkEsfEsLuZ+6N1Sm75EpvSjumk9j/HG8q8plOd/JZJ+3BAfFKHYxZ0F5GfIi1nr+kJzmSpNKZwitc
	WG4kIum3U5u3UotB+mXwjcKXRCYMFdXdoYFoJGNVAPYzE3FKzWklXbn1/E1nV32FAgSQ=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xfcGP-000000005ji-3kXi;
	Mon, 21 Dec 2026 12:13:13 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xfcGN-000000005jW-21Dg
 for openvpn-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 12:13:11 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=0LtUdtwLzhz5ArTsHgO8tDp9OqK2EbIevHTgXALDqm0=; b=mUqbgKGUB44jWMMv0EnHsq+jqR
 6DlsUOt0HWsT5asz1uAjD1wyge8fduZMlvnaHfftil+jKM97gWwYEpK7hibiLkP2AudRzQebE5AYL
 j/zE5K+DK/qiJ3AWt9ksPig/Gv5AXaEb8v9tyfL29W0kBxpddff8CfLHCgD5FJsnBySc=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=0LtUdtwLzhz5ArTsHgO8tDp9OqK2EbIevHTgXALDqm0=; b=XJmM5slwK+8N4uZMPkWSxSoUzR
 g0WsxMK6hCYV8lWMCYqCh3qzk1fF9ymUGL1Z2pZSCYe3S7lrW2WlnoKtwCrlNIDOLVaYtbsxvlHUh
 58HWDnldZejSi5ok8IRFI7amEGXwoUlEa1erHdpoFlgg8z3YCo+jcL59bQ6X8koFLcWM=;
Received: from mail-wm1-f48.google.com ([209.85.128.48])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xfcG9-000000000J5-3L1i for openvpn-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 12:13:05 +0000
Received: by mail-wm1-f48.google.com with SMTP id
 5b1f17b1804b1-4bdc862b885so4357035e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 21 Dec 2026 04:12:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797855171; x=1798459971; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=0LtUdtwLzhz5ArTsHgO8tDp9OqK2EbIevHTgXALDqm0=;
 b=DFKx3JIvjKp1riv4loa2tA3aVySZnsKjvnKc03X2NzWbFVjGgoAz08JbcmghwkUabh
 bLcHalVRT+Db1FC/O1LJXGKvjk8ahbt+QlICgJUJSpVqE4iuEChJ5qsssUjEp81eXnoU
 34+MbARvXX0GwJKAvWIxZsYzMZFwE5glQZyyE8J6lbS+9m9+6Bf3pBPbIjULWElDmnr+
 EaKMY8qZHQP6pNp6TiLQ4yqoeV+0GIjqhC8ib81k2ndNR4LCacgvoABgf9Y1jhr+xUnT
 YrP8gO02BFJCjgumwsThc7Fw3S9awTGYvPCMExgcY8zRx/2IFLbLooI2Nv/GGGKjoFDR
 VxGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797855171; x=1798459971;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=0LtUdtwLzhz5ArTsHgO8tDp9OqK2EbIevHTgXALDqm0=;
 b=bbuTssVcjTmtAfU90+clf3rMmQWjWUt06yMMUD99SQDHoLrJNTur1Xyfo/19QgNojj
 ipTuiy4Y4kev5E2ccTOZhUKDMcBH/E8MVfeqe4/sxVy1up5nXuTYivKhr1EiQ5KwhOv/
 4lHcxYxkPaJDfdVI/IWsMruI2uJJpb1QU16+sCXbzgAPJhtrs2J+nvw+yuEtaiSxcG5A
 DrQA3Ctz0hUpQktHdxEHAjR4LqIcKwqnOvt6zm6IDhFLWE28/UNi7QFq6/p8hhG1yOrQ
 OYa+EATJdX96QGtGQd2G+7TmtyOfO1MmbNho6TzKtCy9aAbiTrx512YHC+giJyg3dzLe
 1RvA==
X-Gm-Message-State: AB4q+uE2n2dmIbFdLSVJRqL7b/FglixsWP0q9+VliFURIjGJUvt7xje1
 G3nfuzTT+B425nBUOpY1J8UPV5hj5X/79CNqyzbe6YWPyRE4dFAVT9gPSXYB/FSbK5gYLyec4vH
 GpeQt8Mv5NjirQFG/bBSpz+nfeIokoOIGsYx+JLt5+Hd8yP4nfDM6TOAwz6DdlyhSnVnuPXjOQv
 F8TyxrXg==
X-Gm-Gg: AZFdTZemGd5HExf8CWYPoEa/g0ZbGFRARYTEGKPOMEH0NZbyxgbBwkQrzmsiXEEOnqI
 2vNLaYcVIW+feX6VkVfAMm5jJO7c59GWt4iVk2hpaU63TrB9MomKQEusAVN9MVWAEkLF6mJEVM3
 dB1cdlPyHieGsRnY1ubFWwcjVY65PjGwb3OyRHg0UaeITPVq5sZvMtI73wkGxbIfKTPQox0tH2n
 RgYc032H9aPaY4M5Q7kcR3ArFcIQzBqAxaGk6CHZt1Tlc3ogFgFwl5/TMjq/PmuB8M4z/9NLC4k
 9nUU338vqZPl1T+7jhxLYux+N5LR4zhPa2GlK1Mezw4aXMAGH96Qoz+a3giJWhq6KNLgKRqdOSm
 FaWrhv6qsB2UMt/QKK5p9OqOFGHQdB4WN9K2F+u4PtajAp0AsHYm2ig+B3X0onrogyLIL4j71/B
 JdNTmWvWfIcTaJKScokrCu+jN1d9MR/hZtigaMrKUapD8tFDjfF0V+WhjxrE1ERrU9OgYKqRks8
 Exs0OWrlRhb0Uutr2PDaA49knKT9tykOsbx3nAzGaGG7r0qe1PqbHJRir+gxJc+Z3KaOhV39Fph
 NYkTBIShjjJ0xa1WblanH7BnIKQPKuZ7jNGQGjA6cghYzPOtAUnX/Z+aOzr+bEFHKqPOlmMlZ/J
 3JM0RCYEZBWtGqrwZMZ+VXbCt8Ztz1f3nU924BmTSJUAH2YuuQ7iDMyQt5H9+szigwS7IOfGSx8
 rRNOJZvGmm7ASXSnTFpvw2+435QOj0sj5URwHH//zU7QHAcroE+dbCna9sww0=
X-Received: by 2002:a05:600c:8587:b0:4bd:c1d2:ef13 with SMTP id
 5b1f17b1804b1-4bdc1d2f249mr39447065e9.22.1797855170242; 
 Mon, 21 Dec 2026 04:12:50 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eee0f4612fsm17560177f8f.9.2026.12.21.04.12.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 04:12:49 -0800 (PST)
X-Google-Original-From: "Frank Lichtenheld (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 21 Dec 2026 12:12:49 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I58edd336b1e188c82483bb1ae09480c7095378c8
X-Gerrit-Change-Number: 2452
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2452?usp=email>
X-Gerrit-Commit: 6be0daadd352bfd612b8aa94b98ca67d19f39920
References: <gerrit.1797855167000.I58edd336b1e188c82483bb1ae09480c7095378c8@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3ODU1MTY3MDAwLkk1OGVkZDMzNmIxZTE4OGM4MjQ4M2JiMWFlMDk0ODBjNzA5NTM3OGM4QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <d1044ef9f4eb420ca3ac0645b49888b4f061c612-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xfcG9-000000000J5-3L1i
Subject: [Openvpn-devel] [XL] Change in openvpn[master]: Add optional
 Landlock filesystem sandbox (--sandbox landlock)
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
Content-Type: multipart/mixed; boundary="===============2163005623105210536=="
X-Spam-Status: No, score=-14.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,
	SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2163005623105210536==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="II1UXPZwII8="; charset=UTF-8

--II1UXPZwII8=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2452?usp=3Demail

to review the following change=2E
=


Change subject: Add optional Landlock filesystem sandbox (--sandbox landl=
ock)
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

Add opt=
ional Landlock filesystem sandbox (--sandbox landlock)

Add a new option, -=
-sandbox landlock, that uses Landlock (Linux 5=2E13+)
to restrict filesyste=
m access after initialization to the files OpenVPN
still needs=2E It is app=
lied once in do_uid_gid_chroot(), after --user,
--group, --chroot and --set=
con, so it covers the same window as the
privilege drop and stays in effect=
 across SIGUSR1 and SIGHUP restarts=2E

The allowlist is derived from the o=
ptions in use: the config file, TLS
files, the CRL, credential files, --cli=
ent-config-dir, the --status and
--ifconfig-pool-persist files and --tmp-di=
r, plus the system files
needed for name resolution, time zones, loading sh=
ared libraries and
reopening the tun device=2E Everything else becomes inac=
cessible,
including executing any program=2E Inline files are not included=
=2E

Files named by options are commonly replaced by rename (a renewed CRL,=

a config file saved by an editor), and Landlock rules are bound to
inodes=
=2E A rule for the file alone would break CRL reloads after every
renewal a=
nd SIGHUP after every config edit, so read access is granted
to the directo=
ry holding each such file instead, except for files that
live directly in /=
 or /etc=2E

Following OpenSSH, the code is split into a platform independe=
nt rule
list and a backend that applies it, and the option takes the backen=
d
name, so that other mechanisms (e=2Eg=2E on macOS) can be added later
wit=
hout new options=2E Also like OpenSSH's monitor, work that needs
privileges=
 stays outside the sandbox: with --sandbox the existing
dns-updown runner i=
s always used, and it is started before privileges
are dropped, so DNS sett=
ings can still be applied and reverted=2E

Restrictions in this first step:=


 - --sandbox is refused together with --script-security 2 or higher and
 =
  with --plugin, as those would run inside the sandbox with
   no_new_privs=
 set, which breaks setuid helpers such as sudo
 - it is refused in --enable=
-iproute2 builds, which execute ip(8)
 - a kernel without Landlock support =
is a fatal error rather than a
   warning, since the user explicitly asked =
for the sandbox

A new unit test (test_sandbox) covers option parsing, buil=
ding the
rule list from options, and applying a real Landlock ruleset in a
=
forked child, checking allowed and denied reads, writes, file creation,
exe=
cution, and files replaced by rename=2E The Landlock part is skipped
on ker=
nels without Landlock support=2E

Co-Authored-By: Claude Opus 5=2E5 <norepl=
y@anthropic=2Ecom>
Change-Id: I58edd336b1e188c82483bb1ae09480c7095378c8
Sig=
ned-off-by: Robson Pereira <robsonapwork@gmail=2Ecom>
---
M CMakeLists=2Etx=
t
M Changes=2Emd
M config=2Eh=2Ecmake=2Ein
M configure=2Eac
M doc/man-secti=
ons/generic-options=2Erst
M src/openvpn/Makefile=2Eam
M src/openvpn/dns=2Ec=

M src/openvpn/dns=2Eh
M src/openvpn/init=2Ec
M src/openvpn/options=2Ec
M s=
rc/openvpn/options=2Eh
A src/openvpn/sandbox=2Ec
A src/openvpn/sandbox=2Eh
=
M tests/unit_tests/openvpn/Makefile=2Eam
A tests/unit_tests/openvpn/test_sa=
ndbox=2Ec
15 files changed, 1,356 insertions(+), 2 deletions(-)



  git pu=
ll ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/52/2452/1

diff =
--git a/CMakeLists=2Etxt b/CMakeLists=2Etxt
index b655d9a=2E=2E92a869d 1006=
44
--- a/CMakeLists=2Etxt
+++ b/CMakeLists=2Etxt
@@ -294,6 +294,7 @@
 check=
_include_files("${NETEXTRA};resolv=2Eh" HAVE_RESOLV_H)
 check_include_files=
(sys/ioctl=2Eh HAVE_SYS_IOCTL_H)
 check_include_files(sys/inotify=2Eh HAVE_=
SYS_INOTIFY_H)
+check_include_files(linux/landlock=2Eh HAVE_LINUX_LANDLOCK_=
H)
 check_include_files("${NETEXTRA};sys/uio=2Eh" HAVE_SYS_UIO_H)
 check_in=
clude_files(sys/un=2Eh HAVE_SYS_UN_H)
 check_include_files(sys/wait=2Eh HAV=
E_SYS_WAIT_H)
@@ -581,6 +582,8 @@
     src/openvpn/pool=2Eh
     src/openvp=
n/probe=2Ec
     src/openvpn/probe=2Eh
+    src/openvpn/sandbox=2Ec
+    sr=
c/openvpn/sandbox=2Eh
     src/openvpn/proto=2Ec
     src/openvpn/proto=2Eh=

     src/openvpn/proxy=2Ec
@@ -711,6 +714,7 @@
         "test_packet_id"
 =
        "test_pkt"
         "test_provider"
+        "test_sandbox"
       =
  "test_socket"
         "test_ssl"
         "test_user_pass"
@@ -949,6 +95=
3,12 @@
         )
 
     target_link_libraries(test_socket PUBLIC ${RESOLV=
_LIBRARIES})
+    target_sources(test_sandbox PRIVATE
+        tests/unit_t=
ests/openvpn/mock_get_random=2Ec
+        src/openvpn/buffer=2Ec
+        s=
rc/openvpn/sandbox=2Ec
+        )
+
     target_sources(test_socket PRIVATE=

         tests/unit_tests/openvpn/mock_get_random=2Ec
         tests/unit_=
tests/openvpn/mock_management=2Ec
diff --git a/Changes=2Emd b/Changes=2Emd
=
index a2f2a69=2E=2E144dae1 100644
--- a/Changes=2Emd
+++ b/Changes=2Emd
@@ =
-1,5 +1,14 @@
 # Overview of changes in 2=2E8
 
+## New features
+
+* **Opt=
ional filesystem sandbox on Linux (`--sandbox landlock`)**
+
+  The new `--=
sandbox landlock` option uses Landlock to restrict OpenVPN,
+  after initia=
lization, to the files it still needs=2E The list of files is
+  derived fr=
om the options in use=2E It cannot be combined with user-defined
+  scripts=
 or plugins yet=2E See `--sandbox` in the manual for details=2E
+
 ## User-=
visible Changes
 
 * **Parsing Distinguished Names in certificates**
diff -=
-git a/config=2Eh=2Ecmake=2Ein b/config=2Eh=2Ecmake=2Ein
index aa21532=2E=
=2Ea102851 100644
--- a/config=2Eh=2Ecmake=2Ein
+++ b/config=2Eh=2Ecmake=2E=
in
@@ -291,6 +291,9 @@
 /* Define to 1 if you have the <sys/inotify=2Eh> he=
ader file=2E */
 #cmakedefine HAVE_SYS_INOTIFY_H
 
+/* Define to 1 if you h=
ave the <linux/landlock=2Eh> header file=2E */
+#cmakedefine HAVE_LINUX_LAN=
DLOCK_H
+
 /* Define to 1 if you have the <sys/ioctl=2Eh> header file=2E */=

 #cmakedefine HAVE_SYS_IOCTL_H
 
diff --git a/configure=2Eac b/configure=
=2Eac
index 803498d=2E=2E5b026e1 100644
--- a/configure=2Eac
+++ b/configur=
e=2Eac
@@ -619,6 +619,7 @@
 	],
 	[have_tap_header=3D"yes"]
 )
+AC_CHECK_HE=
ADERS([linux/landlock=2Eh])
 CFLAGS=3D"${old_CFLAGS}"
 test "${have_tap_hea=
der}" =3D "yes" || AC_MSG_ERROR([no tap header could be found])
 
diff --gi=
t a/doc/man-sections/generic-options=2Erst b/doc/man-sections/generic-optio=
ns=2Erst
index 17e4372=2E=2E2babbf7 100644
--- a/doc/man-sections/generic-o=
ptions=2Erst
+++ b/doc/man-sections/generic-options=2Erst
@@ -339,6 +339,70=
 @@
   Please note the single quote marks and the escaping of the backslash=
es
   (``\\``) and the space character=2E
 
+--sandbox type
+  Restrict Ope=
nVPN after initialization so that it can only access the
+  files it still =
needs=2E ``type`` selects the mechanism=2E The only type
+  supported so fa=
r is ``landlock``, which needs Linux 5=2E13 or later with
+  Landlock enabl=
ed (see the ``lsm=3D`` kernel parameter)=2E
+
+  The sandbox is applied onc=
e, at the same point as ``--user``,
+  ``--group``, ``--chroot`` and ``--se=
tcon``: after initialization, or
+  after the first successful connection w=
ith ``--client``, ``--pull`` or
+  ``--up-delay``=2E It stays in effect for=
 the lifetime of the process,
+  including ``SIGUSR1`` and ``SIGHUP`` resta=
rts, and is inherited by child
+  processes=2E If the sandbox cannot be app=
lied, for example because the
+  kernel lacks Landlock support, OpenVPN exi=
ts instead of continuing
+  without it=2E
+
+  The files that remain access=
ible are derived from the options in use:
+
+  - read: the configuration fi=
le, ``--ca``, ``--capath``, ``--cert``,
+    ``--extra-certs``, ``--key``, =
``--pkcs12``, ``--dh``, ``--askpass``,
+    ``--tls-auth``, ``--tls-crypt``=
, ``--tls-crypt-v2``, ``--crl-verify``,
+    ``--auth-user-pass``, ``--auth=
-gen-token-secret``, the ``--management``
+    password file, proxy credent=
ial files and ``--client-config-dir``=2E
+    Files given inline or as ``st=
din`` are read only once and are not
+    included=2E
+
+    Because such f=
iles are often updated by replacing them with a new
+    file (a renewed CR=
L, a certificate renewed before ``SIGHUP``, or a
+    configuration file sa=
ved by an editor), read access is granted to the
+    directory containing =
each file, including everything below it, rather
+    than to the file alon=
e=2E Files located directly in ``/`` or ``/etc``
+    are the exception: on=
ly the file itself is accessible=2E Keeping
+    OpenVPN's files in a direc=
tory of their own, such as
+    ``/etc/openvpn/server``, keeps this access =
narrow=2E
+  - read and write: ``--status`` and ``--ifconfig-pool-persist``=
=2E
+  - create and remove files in: ``--tmp-dir``, ``--tls-export-cert`` a=
nd
+    the ``--port-share`` journal directory=2E
+  - system files: those =
needed for name resolution (``/etc/resolv=2Econf``,
+    ``/etc/hosts``, ``=
/etc/nsswitch=2Econf``, ``/etc/gai=2Econf``,
+    ``/etc/host=2Econf``, ``/=
etc/services``), time zone data, shared
+    libraries, ``/dev/null``, ``/d=
ev/random``, ``/dev/urandom`` and
+    ``/dev/net/tun``=2E
+
+  Nothing els=
e can be read, written or executed=2E Files that were already
+  open when =
the sandbox was applied, such as the ``--log`` file, remain
+  usable=2E Wi=
th ``--chroot``, paths are resolved inside the chroot=2E
+
+  Limitations:
=
+
+  - ``--sandbox`` cannot be combined with ``--script-security 2`` or
+  =
  higher, or with ``--plugin``=2E The default ``--dns-updown`` command
+   =
 still works: it is run by a helper process that is started before the
+   =
 sandbox is applied and keeps the original privileges=2E
+  - ``SIGHUP`` re=
-reads the configuration file, but only files that were
+    accessible whe=
n the sandbox was applied can be opened=2E Configuration
+    changes that =
refer to files in other directories need a full restart=2E
+  - If ``/etc/r=
esolv=2Econf`` or ``/etc/hosts`` is replaced by a new file
+    while OpenV=
PN runs, the new file cannot be read=2E When the file is a
+    symbolic li=
nk to a file outside ``/etc``, as with systemd-resolved,
+    the directory=
 holding that file is made readable instead, so such
+    updates are picke=
d up=2E
+  - Interactive prompts after initialization (e=2Eg=2E ``--auth-re=
try
+    interact``) can use the standard input that is already open, but
+=
    ``/dev/tty`` is not accessible=2E
+
 --setcon context
   Apply SELinux =
``context`` after initialization=2E This essentially
   provides the abilit=
y to restrict OpenVPN's rights to only network I/O
diff --git a/src/openvpn=
/Makefile=2Eam b/src/openvpn/Makefile=2Eam
index 4c8edea=2E=2Ebb68ae6 10064=
4
--- a/src/openvpn/Makefile=2Eam
+++ b/src/openvpn/Makefile=2Eam
@@ -127,6=
 +127,7 @@
 	ps=2Ec ps=2Eh \
 	push=2Ec push=2Eh \
 	push_util=2Ec \
+	sand=
box=2Ec sandbox=2Eh \
 	pushlist=2Eh \
 	reflect_filter=2Ec reflect_filter=
=2Eh \
 	reliable=2Ec reliable=2Eh \
diff --git a/src/openvpn/dns=2Ec b/src=
/openvpn/dns=2Ec
index 1467aae=2E=2Eaf72b7b 100644
--- a/src/openvpn/dns=2E=
c
+++ b/src/openvpn/dns=2Ec
@@ -1016,6 +1016,15 @@
     msg(M_INFO, "dns %s=
 command exited with status %d", up ? "up" : "down", status);
 }
 
+void
+d=
ns_updown_runner_start(struct options *o, struct dns_updown_runner_info *du=
ri)
+{
+    if (o->dns_options=2Eupdown && duri->required && duri->pid < 1)=

+    {
+        run_updown_runner(o, duri);
+    }
+}
+
 #endif /* _WIN32 =
*/
 
 void
diff --git a/src/openvpn/dns=2Eh b/src/openvpn/dns=2Eh
index 2c2=
0b0e=2E=2Eadd8d46 100644
--- a/src/openvpn/dns=2Eh
+++ b/src/openvpn/dns=2E=
h
@@ -202,6 +202,19 @@
 void run_dns_up_down(bool up, struct options *o, co=
nst struct tuntap *tt,
                      struct dns_updown_runner_info =
*duri);
 
+#if !defined(_WIN32)
+/**
+ * Start the privileged dns-updown ru=
nner process now, if one is required
+ * and not running yet=2E  Used befor=
e the process drops privileges or enters
+ * a sandbox, so that the runner =
keeps the rights it needs to apply and
+ * revert DNS settings for the life=
time of the process=2E
+ *
+ * @param   o           Pointer to the program =
options
+ * @param   duri        Pointer to the updown runner info struct
+=
 */
+void dns_updown_runner_start(struct options *o, struct dns_updown_runn=
er_info *duri);
+#endif
+
 /**
  * Prints configured DNS options=2E
  *
dif=
f --git a/src/openvpn/init=2Ec b/src/openvpn/init=2Ec
index 49fcaf6=2E=2E8e=
d09b3 100644
--- a/src/openvpn/init=2Ec
+++ b/src/openvpn/init=2Ec
@@ -1154=
,6 +1154,16 @@
 
     if (c0 && !c0->uid_gid_chroot_set)
     {
+#if !defin=
ed(_WIN32)
+        /* Start the privileged dns-updown runner before giving=
 up any
+         * rights, so that DNS settings can be reverted later even=
 from
+         * inside the sandbox=2E */
+        if (no_delay && c->opti=
ons=2Esandbox !=3D SANDBOX_NONE)
+        {
+            dns_updown_runner_=
start(&c->options, &c->persist=2Eduri);
+        }
+#endif
+
         /* ch=
root if requested */
         if (c->options=2Echroot_dir)
         {
@@ -1=
208,6 +1218,20 @@
         }
 #endif
 
+        /* Restrict filesystem acce=
ss last, so that it covers the same
+         * window as the privilege dro=
p and paths resolve inside a chroot=2E */
+        if (c->options=2Esandbox=
 !=3D SANDBOX_NONE)
+        {
+            if (no_delay)
+            {
+ =
               sandbox_apply(&c->options);
+            }
+            else=
 if (c->first_time)
+            {
+                msg(M_INFO, "NOTE: sand=
box %s", why_not);
+            }
+        }
+
         /* Privileges are g=
oing to be dropped by now (if requested), be sure
          * to prevent an=
y future privilege dropping attempts from now on=2E
          */
@@ -3792,8=
 +3816,10 @@
 
         c0->uid_gid_specified =3D user_defined || group_def=
ined;
 
-        /* fork the dns script runner to preserve root? */
-      =
  c->persist=2Eduri=2Erequired =3D user_defined;
+        /* fork the dns s=
cript runner to preserve root? With --sandbox it
+         * is always need=
ed, as the sandboxed process cannot run the
+         * dns-updown command =
itself=2E */
+        c->persist=2Eduri=2Erequired =3D user_defined || c->o=
ptions=2Esandbox !=3D SANDBOX_NONE;
 
         /* perform postponed chdir i=
f --daemon */
         if (c->did_we_daemonize && c->options=2Ecd_dir =3D=
=3D NULL)
diff --git a/src/openvpn/options=2Ec b/src/openvpn/options=2Ec
in=
dex 8d0169d=2E=2E105ad70 100644
--- a/src/openvpn/options=2Ec
+++ b/src/ope=
nvpn/options=2Ec
@@ -354,6 +354,8 @@
 #ifdef ENABLE_SELINUX
     "--setcon =
context: Apply this SELinux context after initialization=2E\n"
 #endif
+   =
 "--sandbox type  : Restrict filesystem access after initialization to the\=
n"
+    "                  files OpenVPN still needs=2E type: landlock (Lin=
ux)\n"
     "--cd dir        : Change to this directory before initializati=
on=2E\n"
     "--daemon [name] : Become a daemon after initialization=2E\n"=

     "                  The optional 'name' parameter will be passed\n"
@@=
 -2551,6 +2553,27 @@
 
     dns_options_verify(M_FATAL, &o->dns_options);
 =

+    if (o->sandbox !=3D SANDBOX_NONE)
+    {
+        /* User scripts and=
 plugins would run inside the sandbox, and with
+         * no_new_privs se=
t setuid helpers like sudo stop working=2E Refuse
+         * the combinati=
on instead of failing later at runtime=2E */
+        if (script_security()=
 >=3D SSEC_SCRIPTS)
+        {
+            msg(M_USAGE, "--sandbox cannot =
be combined with --script-security 2 or higher; "
+                        =
 "user-defined scripts are not supported in the sandbox yet");
+        }
+=
        if (o->plugin_list)
+        {
+            msg(M_USAGE, "--sandbox=
 cannot be combined with --plugin");
+        }
+#ifdef ENABLE_IPROUTE
+   =
     msg(M_USAGE, "--sandbox is not supported by builds that use the iprout=
e2 binary "
+                     "(--enable-iproute2), as route and addres=
s changes on restart "
+                     "need to execute it");
+#endif=

+    }
+
     if (dco_enabled(o))
     {
         if (o->enable_c2c)
@@ -4=
657,6 +4680,25 @@
         VERIFY_PERMISSION(OPT_P_GENERAL);
         optio=
ns->chroot_dir =3D p[1];
     }
+    else if (streq(p[0], "sandbox") && p[1=
] && !p[2])
+    {
+        enum sandbox_type type;
+
+        VERIFY_PERMI=
SSION(OPT_P_GENERAL);
+        if (!sandbox_parse_type(p[1], &type))
+     =
   {
+            msg(msglevel, "--sandbox: unknown sandbox type '%s', supp=
orted types: landlock",
+                p[1]);
+            goto err;
+   =
     }
+        if (!sandbox_type_supported(type))
+        {
+            =
msg(msglevel, "--sandbox %s is not supported on this platform or by this bu=
ild",
+                p[1]);
+            goto err;
+        }
+        op=
tions->sandbox =3D type;
+    }
     else if (streq(p[0], "cd") && p[1] && =
!p[2])
     {
         VERIFY_PERMISSION(OPT_P_GENERAL);
diff --git a/src/o=
penvpn/options=2Eh b/src/openvpn/options=2Eh
index 0112c5f=2E=2E7701efa 100=
644
--- a/src/openvpn/options=2Eh
+++ b/src/openvpn/options=2Eh
@@ -42,6 +4=
2,7 @@
 #include "clinat=2Eh"
 #include "crypto_backend=2Eh"
 #include "dns=
=2Eh"
+#include "sandbox=2Eh"
 
 
 /*
@@ -382,6 +383,7 @@
     const char *=
groupname;
     const char *chroot_dir;
     const char *cd_dir;
+    enum =
sandbox_type sandbox;
 #ifdef ENABLE_SELINUX
     char *selinux_context;
 #=
endif
diff --git a/src/openvpn/sandbox=2Ec b/src/openvpn/sandbox=2Ec
new fi=
le mode 100644
index 0000000=2E=2E9ead80e
--- /dev/null
+++ b/src/openvpn/s=
andbox=2Ec
@@ -0,0 +1,579 @@
+/*
+ *  OpenVPN -- An application to securely=
 tunnel IP networks
+ *             over a single TCP/UDP port, with suppor=
t for SSL/TLS-based
+ *             session authentication and key exchange=
,
+ *             packet encryption, packet authentication, and
+ *        =
     packet compression=2E
+ *
+ *  Copyright (C) 2026 Robson Pereira <robs=
onapwork@gmail=2Ecom>
+ *
+ *  This program is free software; you can redis=
tribute it and/or modify
+ *  it under the terms of the GNU General Public =
License version 2
+ *  as published by the Free Software Foundation=2E
+ *
=
+ *  This program is distributed in the hope that it will be useful,
+ *  b=
ut WITHOUT ANY WARRANTY; without even the implied warranty of
+ *  MERCHANT=
ABILITY or FITNESS FOR A PARTICULAR PURPOSE=2E  See the
+ *  GNU General Pu=
blic License for more details=2E
+ *
+ *  You should have received a copy o=
f the GNU General Public License along
+ *  with this program; if not, see =
<https://www=2Egnu=2Eorg/licenses/>=2E
+ */
+
+#ifdef HAVE_CONFIG_H
+#inclu=
de "config=2Eh"
+#endif
+
+#include "syshead=2Eh"
+
+#include "sandbox=2Eh"=

+#include "buffer=2Eh"
+#include "options=2Eh"
+
+#include "memdbg=2Eh"
+
=
+#if defined(TARGET_LINUX) && defined(HAVE_LINUX_LANDLOCK_H)
+#include <lin=
ux/landlock=2Eh>
+#include <sys/prctl=2Eh>
+#include <sys/syscall=2Eh>
+#if=
 defined(__NR_landlock_create_ruleset) && defined(__NR_landlock_add_rule) \=

+    && defined(__NR_landlock_restrict_self)
+#define HAVE_LANDLOCK 1
+#en=
dif
+#endif
+
+bool
+sandbox_parse_type(const char *name, enum sandbox_type=
 *type)
+{
+    if (streq(name, "landlock"))
+    {
+        *type =3D SAND=
BOX_LANDLOCK;
+        return true;
+    }
+    return false;
+}
+
+const c=
har *
+sandbox_type_name(enum sandbox_type type)
+{
+    switch (type)
+   =
 {
+        case SANDBOX_LANDLOCK:
+            return "landlock";
+
+     =
   case SANDBOX_NONE:
+        default:
+            return "none";
+    }
=
+}
+
+bool
+sandbox_type_supported(enum sandbox_type type)
+{
+    switch (=
type)
+    {
+        case SANDBOX_NONE:
+            return true;
+
+     =
   case SANDBOX_LANDLOCK:
+#ifdef HAVE_LANDLOCK
+            return true;
+=
#else
+            return false;
+#endif
+
+        default:
+            r=
eturn false;
+    }
+}
+
+void
+sandbox_rules_add(struct sandbox_rules *rul=
es, const char *path, unsigned int flags,
+                  struct gc_aren=
a *gc)
+{
+    if (!path)
+    {
+        return;
+    }
+
+    if (rules->=
len =3D=3D rules->capacity)
+    {
+        size_t capacity =3D rules->capa=
city ? rules->capacity * 2 : 32;
+        struct sandbox_rule *grown =3D gc=
_malloc(capacity * sizeof(*grown), true, gc);
+        if (rules->len)
+   =
     {
+            memcpy(grown, rules->rules, rules->len * sizeof(*grown)=
);
+        }
+        rules->rules =3D grown;
+        rules->capacity =3D=
 capacity;
+    }
+
+    rules->rules[rules->len]=2Epath =3D path;
+    rul=
es->rules[rules->len]=2Eflags =3D flags;
+    rules->len++;
+}
+
+/**
+ * R=
ead access for files named by options=2E  They are marked replaceable,
+ * =
because they are commonly updated by writing a new file and renaming it
+ *=
 over the old one: a renewed CRL, certificates renewed before a SIGHUP,
+ *=
 or the configuration file saved by an editor=2E
+ */
+#define OPTION_READ =
(SANDBOX_READ | SANDBOX_REPLACEABLE)
+
+/**
+ * Add a file named by an opti=
on, unless it was given inline or as "stdin"
+ * (both are read once at sta=
rtup and never again)=2E
+ */
+static void
+add_option_file(struct sandbox_=
rules *rules, const char *file, bool is_inline,
+                unsigned i=
nt flags, struct gc_arena *gc)
+{
+    if (file && !is_inline && !streq(fil=
e, "stdin"))
+    {
+        sandbox_rules_add(rules, file, flags, gc);
+  =
  }
+}
+
+static void
+add_connection_entry(struct sandbox_rules *rules, co=
nst struct connection_entry *ce,
+                     struct gc_arena *gc)=

+{
+    /* tls-auth/tls-crypt keys are read again on SIGHUP */
+    add_op=
tion_file(rules, ce->tls_auth_file, ce->tls_auth_file_inline, OPTION_READ, =
gc);
+    add_option_file(rules, ce->tls_crypt_file, ce->tls_crypt_file_inl=
ine, OPTION_READ, gc);
+    add_option_file(rules, ce->tls_crypt_v2_file, c=
e->tls_crypt_v2_file_inline, OPTION_READ,
+                    gc);
+
+    =
/* proxy credentials are read on every (re)connect */
+    if (ce->http_pro=
xy_options)
+    {
+        const struct http_proxy_options *hpo =3D ce->ht=
tp_proxy_options;
+        add_option_file(rules, hpo->auth_file, false, OP=
TION_READ, gc);
+        add_option_file(rules, hpo->auth_file_up, hpo->inl=
ine_creds, OPTION_READ, gc);
+    }
+    add_option_file(rules, ce->socks_p=
roxy_authfile, false, OPTION_READ, gc);
+}
+
+#ifdef TARGET_LINUX
+/**
+ * =
System files and device nodes OpenVPN or the C library may open after
+ * i=
nitialization=2E  Shared libraries are readable so that NSS modules and
+ *=
 OpenSSL providers can still be loaded on first use=2E
+ */
+static const s=
truct sandbox_rule linux_system_rules[] =3D {
+    /* name resolution, need=
ed to re-resolve --remote on reconnect */
+    { "/etc/resolv=2Econf", SAND=
BOX_READ | SANDBOX_REPLACEABLE },
+    { "/etc/hosts", SANDBOX_READ | SANDB=
OX_REPLACEABLE },
+    { "/etc/nsswitch=2Econf", SANDBOX_READ },
+    { "/e=
tc/host=2Econf", SANDBOX_READ },
+    { "/etc/gai=2Econf", SANDBOX_READ },
=
+    { "/etc/services", SANDBOX_READ },
+    /* time zone, for log timestam=
ps */
+    { "/etc/localtime", SANDBOX_READ },
+    { "/usr/share/zoneinfo"=
, SANDBOX_READ },
+    /* dynamic loader and libraries */
+    { "/etc/ld=
=2Eso=2Ecache", SANDBOX_READ },
+    { "/lib", SANDBOX_READ },
+    { "/lib=
64", SANDBOX_READ },
+    { "/usr/lib", SANDBOX_READ },
+    { "/usr/lib64"=
, SANDBOX_READ },
+    /* device nodes; the tun device is reopened on resta=
rts without
+     * --persist-tun when running as root=2E  /dev/tty is deli=
berately not
+     * included, as write and ioctl access to the controlling=
 terminal
+     * would allow input injection (TIOCSTI) outside the sandbox=
=2E */
+    { "/dev/null", SANDBOX_DEVICE },
+    { "/dev/random", SANDBOX_=
READ },
+    { "/dev/urandom", SANDBOX_READ },
+    { "/dev/net/tun", SANDB=
OX_DEVICE },
+    /* checked by DCO when options are re-evaluated on SIGHUP=
 */
+    { "/sys/module/ovpn", SANDBOX_READ },
+};
+#endif
+
+void
+sandbox=
_build_rules(const struct options *o, struct sandbox_rules *rules, struct g=
c_arena *gc)
+{
+    /* SIGHUP re-reads the configuration file */
+    add_=
option_file(rules, o->config, false, OPTION_READ, gc);
+
+    /* TLS materi=
al, read again on SIGHUP */
+    add_option_file(rules, o->ca_file, o->ca_f=
ile_inline, OPTION_READ, gc);
+    add_option_file(rules, o->ca_path, false=
, OPTION_READ, gc);
+    add_option_file(rules, o->dh_file, o->dh_file_inli=
ne, OPTION_READ, gc);
+    add_option_file(rules, o->cert_file, o->cert_fil=
e_inline, OPTION_READ, gc);
+    add_option_file(rules, o->extra_certs_file=
, o->extra_certs_file_inline, OPTION_READ, gc);
+    add_option_file(rules,=
 o->priv_key_file, o->priv_key_file_inline, OPTION_READ, gc);
+    add_opti=
on_file(rules, o->pkcs12_file, o->pkcs12_file_inline, OPTION_READ, gc);
+  =
  add_option_file(rules, o->key_pass_file, false, OPTION_READ, gc);
+    ad=
d_option_file(rules, o->tls_auth_file, o->tls_auth_file_inline, OPTION_READ=
, gc);
+    add_option_file(rules, o->tls_crypt_file, o->tls_crypt_file_inl=
ine, OPTION_READ, gc);
+    add_option_file(rules, o->tls_crypt_v2_file, o-=
>tls_crypt_v2_file_inline, OPTION_READ, gc);
+
+    /* the CRL file (or dir=
ectory with --crl-verify dir) is checked for
+     * changes and reloaded d=
uring TLS handshakes */
+    add_option_file(rules, o->crl_file, o->crl_fil=
e_inline, OPTION_READ, gc);
+
+    /* credentials read on every (re)connect=
 or restart */
+    add_option_file(rules, o->auth_user_pass_file, o->auth_=
user_pass_file_inline, OPTION_READ,
+                    gc);
+    add_opti=
on_file(rules, o->auth_token_secret_file, o->auth_token_secret_file_inline,=

+                    OPTION_READ, gc);
+#ifdef ENABLE_MANAGEMENT
+    add_=
option_file(rules, o->management_user_pass, false, OPTION_READ, gc);
+#endi=
f
+
+    if (o->connection_list)
+    {
+        for (int i =3D 0; i < o->c=
onnection_list->len; ++i)
+        {
+            add_connection_entry(rule=
s, o->connection_list->array[i], gc);
+        }
+    }
+    else
+    {
+ =
       add_connection_entry(rules, &o->ce, gc);
+    }
+
+    /* server: pe=
r-client configuration files are read on each connect */
+    add_option_fi=
le(rules, o->client_config_dir, false, OPTION_READ, gc);
+
+    /* files re=
written periodically, and recreated on SIGHUP */
+    add_option_file(rules=
, o->status_file, false, SANDBOX_READ | SANDBOX_WRITE, gc);
+    add_option=
_file(rules, o->ifconfig_pool_persist_filename, false,
+                   =
 SANDBOX_READ | SANDBOX_WRITE, gc);
+
+    /* directories in which OpenVPN =
creates and removes files */
+    add_option_file(rules, o->tmp_dir, false,=
 SANDBOX_CREATE, gc);
+    add_option_file(rules, o->tls_export_peer_cert_d=
ir, false, SANDBOX_CREATE, gc);
+#if PORT_SHARE
+    add_option_file(rules,=
 o->port_share_journal_dir, false, SANDBOX_CREATE, gc);
+#endif
+
+#ifdef T=
ARGET_LINUX
+    for (size_t i =3D 0; i < SIZE(linux_system_rules); ++i)
+ =
   {
+        sandbox_rules_add(rules, linux_system_rules[i]=2Epath, linux_=
system_rules[i]=2Eflags, gc);
+    }
+#endif
+}
+
+#ifdef HAVE_LANDLOCK
+
+=
static inline int
+landlock_create_ruleset(const struct landlock_ruleset_at=
tr *attr, size_t size, uint32_t flags)
+{
+    return (int)syscall(__NR_lan=
dlock_create_ruleset, attr, size, flags);
+}
+
+static inline int
+landlock=
_add_rule(int ruleset_fd, enum landlock_rule_type type, const void *attr,
+=
                  uint32_t flags)
+{
+    return (int)syscall(__NR_landlock=
_add_rule, ruleset_fd, type, attr, flags);
+}
+
+static inline int
+landloc=
k_restrict_self(int ruleset_fd, uint32_t flags)
+{
+    return (int)syscall=
(__NR_landlock_restrict_self, ruleset_fd, flags);
+}
+
+/**
+ * All filesys=
tem rights known to the given Landlock ABI version=2E  Handling
+ * every r=
ight we know of means anything not explicitly allowed is denied=2E
+ */
+st=
atic uint64_t
+landlock_handled_fs(int abi)
+{
+    uint64_t access =3D LAN=
DLOCK_ACCESS_FS_EXECUTE | LANDLOCK_ACCESS_FS_WRITE_FILE
+                  =
    | LANDLOCK_ACCESS_FS_READ_FILE | LANDLOCK_ACCESS_FS_READ_DIR
+         =
             | LANDLOCK_ACCESS_FS_REMOVE_DIR | LANDLOCK_ACCESS_FS_REMOVE_FI=
LE
+                      | LANDLOCK_ACCESS_FS_MAKE_CHAR | LANDLOCK_ACCESS_=
FS_MAKE_DIR
+                      | LANDLOCK_ACCESS_FS_MAKE_REG | LANDLOCK=
_ACCESS_FS_MAKE_SOCK
+                      | LANDLOCK_ACCESS_FS_MAKE_FIFO =
| LANDLOCK_ACCESS_FS_MAKE_BLOCK
+                      | LANDLOCK_ACCESS_FS=
_MAKE_SYM;
+#ifdef LANDLOCK_ACCESS_FS_REFER
+    if (abi >=3D 2)
+    {
+  =
      access |=3D LANDLOCK_ACCESS_FS_REFER;
+    }
+#endif
+#ifdef LANDLOCK=
_ACCESS_FS_TRUNCATE
+    if (abi >=3D 3)
+    {
+        access |=3D LANDLO=
CK_ACCESS_FS_TRUNCATE;
+    }
+#endif
+#ifdef LANDLOCK_ACCESS_FS_IOCTL_DEV
=
+    if (abi >=3D 5)
+    {
+        access |=3D LANDLOCK_ACCESS_FS_IOCTL_D=
EV;
+    }
+#endif
+    return access;
+}
+
+/** Rights that Landlock accep=
ts on a rule for a non-directory */
+static uint64_t
+landlock_file_rights(=
void)
+{
+    uint64_t access =3D LANDLOCK_ACCESS_FS_EXECUTE | LANDLOCK_ACC=
ESS_FS_WRITE_FILE
+                      | LANDLOCK_ACCESS_FS_READ_FILE;
+#=
ifdef LANDLOCK_ACCESS_FS_TRUNCATE
+    access |=3D LANDLOCK_ACCESS_FS_TRUNC=
ATE;
+#endif
+#ifdef LANDLOCK_ACCESS_FS_IOCTL_DEV
+    access |=3D LANDLOCK=
_ACCESS_FS_IOCTL_DEV;
+#endif
+    return access;
+}
+
+static uint64_t
+la=
ndlock_truncate(void)
+{
+#ifdef LANDLOCK_ACCESS_FS_TRUNCATE
+    return LA=
NDLOCK_ACCESS_FS_TRUNCATE;
+#else
+    return 0;
+#endif
+}
+
+/** Map abst=
ract sandbox flags to Landlock filesystem rights */
+static uint64_t
+landl=
ock_rights(unsigned int flags)
+{
+    uint64_t access =3D 0;
+
+    if (fl=
ags & SANDBOX_READ)
+    {
+        access |=3D LANDLOCK_ACCESS_FS_READ_FIL=
E | LANDLOCK_ACCESS_FS_READ_DIR;
+    }
+    if (flags & SANDBOX_WRITE)
+  =
  {
+        access |=3D LANDLOCK_ACCESS_FS_WRITE_FILE | landlock_truncate(=
);
+    }
+    if (flags & SANDBOX_CREATE)
+    {
+        access |=3D LAND=
LOCK_ACCESS_FS_READ_FILE | LANDLOCK_ACCESS_FS_READ_DIR
+                  |=
 LANDLOCK_ACCESS_FS_WRITE_FILE | landlock_truncate()
+                  | L=
ANDLOCK_ACCESS_FS_MAKE_REG | LANDLOCK_ACCESS_FS_REMOVE_FILE;
+    }
+    if=
 (flags & SANDBOX_DEVICE)
+    {
+        access |=3D LANDLOCK_ACCESS_FS_RE=
AD_FILE | LANDLOCK_ACCESS_FS_WRITE_FILE
+                  | landlock_trunc=
ate();
+#ifdef LANDLOCK_ACCESS_FS_IOCTL_DEV
+        access |=3D LANDLOCK_A=
CCESS_FS_IOCTL_DEV;
+#endif
+    }
+    return access;
+}
+
+/**
+ * For a =
file that may be replaced by rename, return the directory that
+ * holds th=
e real file (after resolving symbolic links), unless that is
+ * / or /etc;=
 otherwise return \c path=2E
+ */
+static const char *
+replaceable_target(=
const char *path, char *buf, size_t size)
+{
+    char real[PATH_MAX];
+   =
 if (!realpath(path, real))
+    {
+        return path;
+    }
+    char *=
slash =3D strrchr(real, '/');
+    if (!slash || slash =3D=3D real)
+    {
=
+        return path;
+    }
+    *slash =3D '\0';
+    size_t len =3D strl=
en(real);
+    if (streq(real, "/etc") || len >=3D size)
+    {
+        re=
turn path;
+    }
+    memcpy(buf, real, len + 1);
+    return buf;
+}
+
+/=
**
+ * Open \c path with O_PATH and stat it=2E  Return the descriptor, or -=
1
+ * after logging why the path is skipped=2E
+ */
+static int
+open_rule_=
path(const char *path, struct stat *st)
+{
+    int fd =3D open(path, O_PAT=
H | O_CLOEXEC);
+    if (fd < 0)
+    {
+        msg(D_LOW, "Sandbox: skipp=
ing '%s': %s", path, strerror(errno));
+        return -1;
+    }
+    if (=
fstat(fd, st) !=3D 0)
+    {
+        msg(D_LOW, "Sandbox: skipping '%s': %=
s", path, strerror(errno));
+        close(fd);
+        return -1;
+    }
=
+    return fd;
+}
+
+/** Add one rule to the ruleset, return true if it wa=
s added */
+static bool
+landlock_add_path(int ruleset_fd, const struct san=
dbox_rule *rule, uint64_t handled)
+{
+    char dirbuf[PATH_MAX];
+    cons=
t char *path =3D rule->path;
+    struct stat st;
+
+    int fd =3D open_ru=
le_path(path, &st);
+    if (fd < 0)
+    {
+        return false;
+    }
+=

+    /* only files can be replaced; a directory rule already covers new fi=
les */
+    if ((rule->flags & SANDBOX_REPLACEABLE) && !S_ISDIR(st=2Est_mod=
e))
+    {
+        const char *dir =3D replaceable_target(path, dirbuf, si=
zeof(dirbuf));
+        if (dir !=3D path)
+        {
+            close(fd=
);
+            path =3D dir;
+            fd =3D open_rule_path(path, &st)=
;
+            if (fd < 0)
+            {
+                return false;
+ =
           }
+        }
+    }
+
+    struct landlock_path_beneath_attr att=
r =3D {
+        =2Eallowed_access =3D landlock_rights(rule->flags) & handl=
ed,
+        =2Eparent_fd =3D fd,
+    };
+    if (!S_ISDIR(st=2Est_mode))
=
+    {
+        attr=2Eallowed_access &=3D landlock_file_rights();
+    }
+=

+    bool added =3D false;
+    if (attr=2Eallowed_access =3D=3D 0)
+    {=

+        msg(D_LOW, "Sandbox: skipping '%s': no applicable access rights",=
 path);
+    }
+    else if (landlock_add_rule(ruleset_fd, LANDLOCK_RULE_PA=
TH_BENEATH, &attr, 0) !=3D 0)
+    {
+        msg(D_LOW, "Sandbox: skipping=
 '%s': adding Landlock rule failed: %s", path,
+            strerror(errno)=
);
+    }
+    else
+    {
+        msg(D_LOW, "Sandbox: allowing '%s' (fla=
gs 0x%x)", path, rule->flags);
+        added =3D true;
+    }
+
+    close=
(fd);
+    return added;
+}
+
+int
+sandbox_landlock_restrict(const struct =
sandbox_rules *rules, msglvl_t msglevel)
+{
+    int abi =3D landlock_creat=
e_ruleset(NULL, 0, LANDLOCK_CREATE_RULESET_VERSION);
+    if (abi < 0)
+   =
 {
+        msg(msglevel, "Sandbox: Landlock is not available in the runnin=
g kernel (%s)=2E "
+                      "It needs Linux 5=2E13 or later w=
ith Landlock enabled, "
+                      "see the lsm=3D kernel param=
eter=2E",
+            strerror(errno));
+        return -1;
+    }
+
+    =
const uint64_t handled =3D landlock_handled_fs(abi);
+    struct landlock_r=
uleset_attr ruleset_attr =3D {
+        =2Ehandled_access_fs =3D handled,
+=
    };
+
+    int ruleset_fd =3D landlock_create_ruleset(&ruleset_attr, siz=
eof(ruleset_attr), 0);
+    if (ruleset_fd < 0)
+    {
+        msg(msgleve=
l, "Sandbox: creating Landlock ruleset failed: %s", strerror(errno));
+    =
    return -1;
+    }
+
+    size_t added =3D 0;
+    for (size_t i =3D 0; =
i < rules->len; ++i)
+    {
+        if (landlock_add_path(ruleset_fd, &rul=
es->rules[i], handled))
+        {
+            added++;
+        }
+    }
=
+
+    /* required for an unprivileged process; also stops any child from
+=
     * regaining privileges through setuid binaries */
+    if (prctl(PR_SE=
T_NO_NEW_PRIVS, 1, 0, 0, 0) !=3D 0)
+    {
+        msg(msglevel, "Sandbox:=
 prctl(PR_SET_NO_NEW_PRIVS) failed: %s", strerror(errno));
+        close(r=
uleset_fd);
+        return -1;
+    }
+
+    if (landlock_restrict_self(ru=
leset_fd, 0) !=3D 0)
+    {
+        msg(msglevel, "Sandbox: applying Landl=
ock ruleset failed: %s", strerror(errno));
+        close(ruleset_fd);
+   =
     return -1;
+    }
+
+    close(ruleset_fd);
+    msg(D_LOW, "Sandbox: =
%zu of %zu Landlock rules added", added, rules->len);
+    return abi;
+}
+=

+#else  /* ifdef HAVE_LANDLOCK */
+
+int
+sandbox_landlock_restrict(const =
struct sandbox_rules *rules, msglvl_t msglevel)
+{
+    (void)rules;
+    m=
sg(msglevel, "Sandbox: Landlock is not supported by this build of OpenVPN")=
;
+    return -1;
+}
+
+#endif /* ifdef HAVE_LANDLOCK */
+
+void
+sandbox_a=
pply(const struct options *o)
+{
+    if (o->sandbox =3D=3D SANDBOX_NONE)
+=
    {
+        return;
+    }
+
+    struct gc_arena gc =3D gc_new();
+    =
struct sandbox_rules rules =3D { 0 };
+    sandbox_build_rules(o, &rules, &=
gc);
+
+    switch (o->sandbox)
+    {
+        case SANDBOX_LANDLOCK:
+   =
     {
+            int abi =3D sandbox_landlock_restrict(&rules, M_FATAL);=

+            msg(M_INFO, "Sandbox: Landlock (ABI v%d) applied, filesystem =
access is "
+                        "now limited to the files OpenVPN need=
s",
+                abi);
+            break;
+        }
+
+        defaul=
t:
+            msg(M_FATAL, "Sandbox: '%s' is not supported by this build =
of OpenVPN",
+                sandbox_type_name(o->sandbox));
+            =
break;
+    }
+
+    gc_free(&gc);
+}
diff --git a/src/openvpn/sandbox=2Eh =
b/src/openvpn/sandbox=2Eh
new file mode 100644
index 0000000=2E=2E4be6de0
-=
-- /dev/null
+++ b/src/openvpn/sandbox=2Eh
@@ -0,0 +1,149 @@
+/*
+ *  OpenV=
PN -- An application to securely tunnel IP networks
+ *             over a =
single TCP/UDP port, with support for SSL/TLS-based
+ *             session=
 authentication and key exchange,
+ *             packet encryption, packet=
 authentication, and
+ *             packet compression=2E
+ *
+ *  Copyrig=
ht (C) 2026 Robson Pereira <robsonapwork@gmail=2Ecom>
+ *
+ *  This program=
 is free software; you can redistribute it and/or modify
+ *  it under the =
terms of the GNU General Public License version 2
+ *  as published by the =
Free Software Foundation=2E
+ *
+ *  This program is distributed in the hop=
e that it will be useful,
+ *  but WITHOUT ANY WARRANTY; without even the i=
mplied warranty of
+ *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE=
=2E  See the
+ *  GNU General Public License for more details=2E
+ *
+ *  Y=
ou should have received a copy of the GNU General Public License along
+ * =
 with this program; if not, see <https://www=2Egnu=2Eorg/licenses/>=2E
+ */=

+
+/**
+ * @file
+ * Optional process sandbox (\c --sandbox), applied once=
 after initialization=2E
+ *
+ * The sandbox is split into two layers:
+ *
=
+ *  - A platform independent list of filesystem rules (path + abstract
+ *=
    access flags) that is derived from the options in use=2E  This is what
=
+ *    OpenVPN may still need to touch after initialization, e=2Eg=2E to re=
load
+ *    a CRL, re-read keys on SIGUSR1 or rewrite the status file=2E
+ =
*
+ *  - A backend that turns this list into an OS specific restriction=2E =
 The
+ *    only backend so far is Landlock on Linux; others (e=2Eg=2E macO=
S) can be
+ *    added as further values of enum sandbox_type without new o=
ptions=2E
+ */
+
+#ifndef SANDBOX_H
+#define SANDBOX_H
+
+#include <stdbool=
=2Eh>
+
+#include "error=2Eh"
+
+struct options;
+struct gc_arena;
+
+/** S=
andbox backends selectable with --sandbox */
+enum sandbox_type
+{
+    SAN=
DBOX_NONE =3D 0,
+    SANDBOX_LANDLOCK,
+};
+
+/* Abstract access flags of =
a sandbox rule */
+
+/** Read the file, or read all files and list all dire=
ctories below it */
+#define SANDBOX_READ        (1u << 0)
+/** Write to (a=
nd truncate) the file, or any existing file below it */
+#define SANDBOX_WR=
ITE       (1u << 1)
+/** Create, write and remove regular files below this =
directory */
+#define SANDBOX_CREATE      (1u << 2)
+/** Read, write and io=
ctl() on this device node */
+#define SANDBOX_DEVICE      (1u << 3)
+/**
+ =
* The file may be replaced by a new one (rename) rather than rewritten in
+=
 * place, e=2Eg=2E a renewed CRL, a configuration file saved by an editor, =
or
+ * /etc/resolv=2Econf managed by systemd-resolved=2E  Landlock rules ar=
e bound
+ * to inodes, so a rule for the file itself would not cover its su=
ccessor=2E
+ * Grant the access to the directory holding the real file inst=
ead, unless
+ * that directory is / or /etc=2E  Has no effect on directorie=
s=2E
+ */
+#define SANDBOX_REPLACEABLE (1u << 4)
+
+/** One path the sandbo=
xed process may still access */
+struct sandbox_rule
+{
+    const char *pa=
th;
+    unsigned int flags;
+};
+
+/** A growable list of sandbox rules, a=
llocated from a gc_arena */
+struct sandbox_rules
+{
+    struct sandbox_ru=
le *rules;
+    size_t len;
+    size_t capacity;
+};
+
+/**
+ * Parse the =
argument of --sandbox=2E
+ *
+ * @param name  the backend name given by the=
 user
+ * @param type  set to the matching backend on success
+ * @return  =
    true if \c name is a backend known to OpenVPN, even if it is
+ *       =
       not available in this build (see sandbox_type_supported())
+ */
+boo=
l sandbox_parse_type(const char *name, enum sandbox_type *type);
+
+/** Ret=
urn the --sandbox argument for a backend, for logging */
+const char *sandb=
ox_type_name(enum sandbox_type type);
+
+/** Return whether this build can =
apply the given backend */
+bool sandbox_type_supported(enum sandbox_type t=
ype);
+
+/**
+ * Build the list of filesystem rules needed after initializa=
tion for the
+ * given options: files OpenVPN re-reads or rewrites, plus th=
e system files
+ * needed for name resolution, time zones and device nodes=
=2E
+ *
+ * Inline files and unset options are skipped=2E  Paths are not ch=
ecked for
+ * existence here; missing paths are skipped when the sandbox is=
 applied=2E
+ *
+ * @param o      the options in use
+ * @param rules  the =
list to append to
+ * @param gc     arena used for the list
+ */
+void sand=
box_build_rules(const struct options *o, struct sandbox_rules *rules,
+    =
                     struct gc_arena *gc);
+
+/**
+ * Append a rule to a ru=
le list=2E  NULL paths are ignored=2E
+ */
+void sandbox_rules_add(struct s=
andbox_rules *rules, const char *path, unsigned int flags,
+               =
        struct gc_arena *gc);
+
+/**
+ * Restrict the calling process with =
the Landlock backend so that only the
+ * given rules apply=2E  This is irr=
eversible and inherited by child processes=2E
+ *
+ * @param rules     the =
rules to allow
+ * @param msglevel  message level used for failures
+ * @re=
turn          the Landlock ABI version used (>=3D 1) on success, or
+ *    =
              -1 on failure, after logging at \c msglevel
+ */
+int sandbox=
_landlock_restrict(const struct sandbox_rules *rules, msglvl_t msglevel);
+=

+/**
+ * Apply the sandbox selected with --sandbox, if any=2E  Called once=
, after
+ * the user/group drop, chroot and SELinux context switch=2E  Any =
failure is
+ * fatal: the user explicitly asked for the sandbox, so OpenVPN=
 must not
+ * continue without it=2E
+ *
+ * @param o  the options in use
+=
 */
+void sandbox_apply(const struct options *o);
+
+#endif /* SANDBOX_H */=

diff --git a/tests/unit_tests/openvpn/Makefile=2Eam b/tests/unit_tests/ope=
nvpn/Makefile=2Eam
index de498d2=2E=2Edb17f25 100644
--- a/tests/unit_tests=
/openvpn/Makefile=2Eam
+++ b/tests/unit_tests/openvpn/Makefile=2Eam
@@ -19,=
6 +19,7 @@
 	pkt_testdriver \
 	provider_testdriver \
 	push_update_msg_tes=
tdriver \
+	sandbox_testdriver \
 	socket_testdriver \
 	ssl_testdriver \
 =
	user_pass_testdriver
@@ -398,6 +399,19 @@
 	$(top_srcdir)/src/openvpn/plat=
form=2Ec \
 	$(top_srcdir)/src/openvpn/mbuf=2Ec
 
+sandbox_testdriver_CFLAG=
S  =3D \
+	-I$(top_srcdir)/include -I$(top_srcdir)/src/compat -I$(top_srcdi=
r)/src/openvpn \
+	@TEST_CFLAGS@
+sandbox_testdriver_LDFLAGS =3D @TEST_LDFL=
AGS@
+sandbox_testdriver_SOURCES =3D test_sandbox=2Ec \
+	mock_msg=2Ec test=
_common=2Eh \
+	mock_get_random=2Ec \
+	$(top_srcdir)/src/compat/compat-str=
lcpy=2Ec \
+	$(top_srcdir)/src/openvpn/buffer=2Ec \
+	$(top_srcdir)/src/ope=
nvpn/platform=2Ec \
+	$(top_srcdir)/src/openvpn/win32-util=2Ec \
+	$(top_sr=
cdir)/src/openvpn/sandbox=2Ec
+
 misc_testdriver_CFLAGS  =3D \
 	-I$(top_sr=
cdir)/include -I$(top_srcdir)/src/compat -I$(top_srcdir)/src/openvpn \
 	-D=
SOURCEDIR=3D\"$(top_srcdir)\" @TEST_CFLAGS@
diff --git a/tests/unit_tests/o=
penvpn/test_sandbox=2Ec b/tests/unit_tests/openvpn/test_sandbox=2Ec
new fil=
e mode 100644
index 0000000=2E=2E1a5639e
--- /dev/null
+++ b/tests/unit_tes=
ts/openvpn/test_sandbox=2Ec
@@ -0,0 +1,432 @@
+/*
+ *  OpenVPN -- An applic=
ation to securely tunnel IP networks
+ *             over a single UDP port=
, with support for SSL/TLS-based
+ *             session authentication and=
 key exchange,
+ *             packet encryption, packet authentication, an=
d
+ *             packet compression=2E
+ *
+ *  Copyright (C) 2026 Robson =
Pereira <robsonapwork@gmail=2Ecom>
+ *
+ *  This program is free software; =
you can redistribute it and/or modify
+ *  it under the terms of the GNU Ge=
neral Public License version 2
+ *  as published by the Free Software Found=
ation=2E
+ *
+ *  This program is distributed in the hope that it will be u=
seful,
+ *  but WITHOUT ANY WARRANTY; without even the implied warranty of
=
+ *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE=2E  See the
+ *  G=
NU General Public License for more details=2E
+ *
+ *  You should have rece=
ived a copy of the GNU General Public License along
+ *  with this program;=
 if not, see <https://www=2Egnu=2Eorg/licenses/>=2E
+ */
+
+#ifdef HAVE_CON=
FIG_H
+#include "config=2Eh"
+#endif
+
+#include "syshead=2Eh"
+
+#include =
<stdio=2Eh>
+#include <stdlib=2Eh>
+#include <stdarg=2Eh>
+#include <string=
=2Eh>
+#include <setjmp=2Eh>
+#include <cmocka=2Eh>
+
+#include "options=2E=
h"
+#include "sandbox=2Eh"
+#include "test_common=2Eh"
+
+#ifndef _WIN32
+#=
include <sys/wait=2Eh>
+#endif
+
+/* files named by options are readable an=
d may be replaced by rename */
+#define OPTION_READ (SANDBOX_READ | SANDBOX=
_REPLACEABLE)
+
+/* Return the flags of the first rule for path, or -1 if t=
here is none */
+static int
+rule_flags(const struct sandbox_rules *rules, =
const char *path)
+{
+    for (size_t i =3D 0; i < rules->len; ++i)
+    {
=
+        if (streq(rules->rules[i]=2Epath, path))
+        {
+            r=
eturn (int)rules->rules[i]=2Eflags;
+        }
+    }
+    return -1;
+}
+
=
+static void
+test_parse_type(void **state)
+{
+    enum sandbox_type type =
=3D SANDBOX_NONE;
+
+    assert_true(sandbox_parse_type("landlock", &type))=
;
+    assert_int_equal(type, SANDBOX_LANDLOCK);
+    assert_string_equal(s=
andbox_type_name(type), "landlock");
+
+    type =3D SANDBOX_NONE;
+    ass=
ert_false(sandbox_parse_type("Landlock", &type));
+    assert_false(sandbox=
_parse_type("seccomp", &type));
+    assert_false(sandbox_parse_type("", &t=
ype));
+    assert_int_equal(type, SANDBOX_NONE);
+
+    assert_true(sandbo=
x_type_supported(SANDBOX_NONE));
+#if defined(TARGET_LINUX) && defined(HAVE=
_LINUX_LANDLOCK_H)
+    assert_true(sandbox_type_supported(SANDBOX_LANDLOCK=
));
+#else
+    assert_false(sandbox_type_supported(SANDBOX_LANDLOCK));
+#e=
ndif
+}
+
+static void
+test_rules_add_grows(void **state)
+{
+    struct g=
c_arena gc =3D gc_new();
+    struct sandbox_rules rules =3D { 0 };
+    ch=
ar names[100][16];
+
+    for (int i =3D 0; i < 100; ++i)
+    {
+        s=
nprintf(names[i], sizeof(names[i]), "/path/%d", i);
+        sandbox_rules_=
add(&rules, names[i], (unsigned int)i, &gc);
+    }
+    /* NULL paths are =
ignored */
+    sandbox_rules_add(&rules, NULL, SANDBOX_READ, &gc);
+
+    =
assert_int_equal(rules=2Elen, 100);
+    for (int i =3D 0; i < 100; ++i)
+ =
   {
+        assert_string_equal(rules=2Erules[i]=2Epath, names[i]);
+    =
    assert_int_equal(rules=2Erules[i]=2Eflags, i);
+    }
+    gc_free(&gc)=
;
+}
+
+static void
+test_build_rules_from_options(void **state)
+{
+    st=
ruct gc_arena gc =3D gc_new();
+    struct options o;
+    struct connectio=
n_entry ce1, ce2;
+    struct connection_entry *entries[2] =3D { &ce1, &ce2=
 };
+    struct connection_list list =3D { =2Ecapacity =3D 2, =2Elen =3D 2,=
 =2Earray =3D entries };
+    struct http_proxy_options hpo;
+    struct sa=
ndbox_rules rules =3D { 0 };
+
+    CLEAR(o);
+    CLEAR(ce1);
+    CLEAR(c=
e2);
+    CLEAR(hpo);
+
+    o=2Econfig =3D "/etc/openvpn/server=2Econf";
+=
    o=2Eca_file =3D "/etc/openvpn/ca=2Ecrt";
+    o=2Ecert_file =3D "/etc/o=
penvpn/server=2Ecrt";
+    o=2Epriv_key_file =3D "-----BEGIN PRIVATE KEY---=
--";
+    o=2Epriv_key_file_inline =3D true;
+    o=2Ecrl_file =3D "/etc/op=
envpn/crl=2Epem";
+    o=2Eauth_user_pass_file =3D "stdin";
+    o=2Estatus=
_file =3D "/run/openvpn/status=2Elog";
+    o=2Eifconfig_pool_persist_filen=
ame =3D "/var/lib/openvpn/ipp=2Etxt";
+    o=2Eclient_config_dir =3D "/etc/=
openvpn/ccd";
+    o=2Etmp_dir =3D "/run/openvpn/tmp";
+
+    ce1=2Etls_cry=
pt_file =3D "/etc/openvpn/tc=2Ekey";
+    ce2=2Etls_auth_file =3D "inline t=
ls-auth key";
+    ce2=2Etls_auth_file_inline =3D true;
+    ce2=2Ehttp_pro=
xy_options =3D &hpo;
+    hpo=2Eauth_file =3D "/etc/openvpn/proxy-auth";
+ =
   hpo=2Eauth_file_up =3D "user\npass";
+    hpo=2Einline_creds =3D true;
+=
    ce2=2Esocks_proxy_authfile =3D "/etc/openvpn/socks-auth";
+    o=2Econn=
ection_list =3D &list;
+
+    sandbox_build_rules(&o, &rules, &gc);
+
+    =
assert_int_equal(rule_flags(&rules, "/etc/openvpn/server=2Econf"), OPTION_R=
EAD);
+    assert_int_equal(rule_flags(&rules, "/etc/openvpn/ca=2Ecrt"), OP=
TION_READ);
+    assert_int_equal(rule_flags(&rules, "/etc/openvpn/server=
=2Ecrt"), OPTION_READ);
+    assert_int_equal(rule_flags(&rules, "/etc/open=
vpn/crl=2Epem"), OPTION_READ);
+    assert_int_equal(rule_flags(&rules, "/e=
tc/openvpn/ccd"), OPTION_READ);
+    assert_int_equal(rule_flags(&rules, "/=
etc/openvpn/tc=2Ekey"), OPTION_READ);
+    assert_int_equal(rule_flags(&rul=
es, "/etc/openvpn/proxy-auth"), OPTION_READ);
+    assert_int_equal(rule_fl=
ags(&rules, "/etc/openvpn/socks-auth"), OPTION_READ);
+    assert_int_equal=
(rule_flags(&rules, "/run/openvpn/status=2Elog"),
+                     SAN=
DBOX_READ | SANDBOX_WRITE);
+    assert_int_equal(rule_flags(&rules, "/var/=
lib/openvpn/ipp=2Etxt"),
+                     SANDBOX_READ | SANDBOX_WRITE=
);
+    assert_int_equal(rule_flags(&rules, "/run/openvpn/tmp"), SANDBOX_CR=
EATE);
+
+    /* inline material and stdin are never re-read, so never allo=
wed */
+    assert_int_equal(rule_flags(&rules, "-----BEGIN PRIVATE KEY----=
-"), -1);
+    assert_int_equal(rule_flags(&rules, "inline tls-auth key"), =
-1);
+    assert_int_equal(rule_flags(&rules, "user\npass"), -1);
+    asse=
rt_int_equal(rule_flags(&rules, "stdin"), -1);
+
+    for (size_t i =3D 0; =
i < rules=2Elen; ++i)
+    {
+        assert_non_null(rules=2Erules[i]=2Epa=
th);
+    }
+
+#ifdef TARGET_LINUX
+    assert_int_equal(rule_flags(&rules,=
 "/etc/resolv=2Econf"),
+                     SANDBOX_READ | SANDBOX_REPLAC=
EABLE);
+    assert_int_equal(rule_flags(&rules, "/dev/net/tun"), SANDBOX_D=
EVICE);
+    /* the controlling terminal must never be writable (TIOCSTI) *=
/
+    assert_int_equal(rule_flags(&rules, "/dev/tty"), -1);
+#endif
+
+   =
 gc_free(&gc);
+}
+
+/* Without a connection list, the single connection en=
try is used */
+static void
+test_build_rules_single_entry(void **state)
+{=

+    struct gc_arena gc =3D gc_new();
+    struct options o;
+    struct s=
andbox_rules rules =3D { 0 };
+
+    CLEAR(o);
+    o=2Ece=2Etls_crypt_v2_f=
ile =3D "/etc/openvpn/client-tc2=2Ekey";
+    sandbox_build_rules(&o, &rule=
s, &gc);
+
+    assert_int_equal(rule_flags(&rules, "/etc/openvpn/client-tc=
2=2Ekey"), OPTION_READ);
+    gc_free(&gc);
+}
+
+#if defined(TARGET_LINUX)=
 && defined(HAVE_LINUX_LANDLOCK_H)
+
+#define CHILD_SKIP 77
+
+static char =
tmpdir[64];
+
+static void
+make_path(char *buf, size_t size, const char *n=
ame)
+{
+    snprintf(buf, size, "%s/%s", tmpdir, name);
+}
+
+static void
=
+write_file(const char *path, const char *content)
+{
+    FILE *fp =3D fop=
en(path, "w");
+    assert_non_null(fp);
+    assert_int_equal(fputs(conten=
t, fp) >=3D 0, 1);
+    assert_int_equal(fclose(fp), 0);
+}
+
+/* Return 0 =
if open succeeds, otherwise errno */
+static int
+try_open(const char *path=
, int flags)
+{
+    int fd =3D open(path, flags, 0600);
+    if (fd < 0)
+=
    {
+        return errno;
+    }
+    close(fd);
+    return 0;
+}
+
+#d=
efine CHILD_CHECK(cond)                                                    =
        \
+    do                                                          =
                     \
+    {                                              =
                                  \
+        if (!(cond))                  =
                                               \
+        {                =
                                                            \
+            =
fprintf(stderr, "child check failed at line %d: %s\n", __LINE__, #cond); \
=
+            _exit(1);                                                     =
           \
+        }                                                    =
                        \
+    } while (0)
+
+/*
+ * Runs in a forked child=
: restrict to the test rules, then check that
+ * exactly the allowed acces=
s works=2E  The parent replaces a file between
+ * the two pipe handshakes =
to exercise SANDBOX_REPLACEABLE=2E
+ */
+static void
+landlock_child(int to=
_parent, int from_parent)
+{
+    struct gc_arena gc =3D gc_new();
+    str=
uct sandbox_rules rules =3D { 0 };
+    char allowed[128], denied[128], rwd=
ir[128], newfile[128], outside[128], status[128];
+    char link[128], real=
file[128], conf[128];
+    char c =3D 'x';
+
+    make_path(allowed, sizeof=
(allowed), "allowed=2Etxt");
+    make_path(denied, sizeof(denied), "denied=
=2Etxt");
+    make_path(rwdir, sizeof(rwdir), "rw");
+    make_path(newfil=
e, sizeof(newfile), "rw/new=2Etxt");
+    make_path(outside, sizeof(outside=
), "outside=2Etxt");
+    make_path(status, sizeof(status), "status=2Etxt")=
;
+    make_path(link, sizeof(link), "link=2Econf");
+    make_path(realfil=
e, sizeof(realfile), "real/resolv=2Econf");
+    make_path(conf, sizeof(con=
f), "conf/server=2Econf");
+
+    sandbox_rules_add(&rules, allowed, SANDBO=
X_READ, &gc);
+    sandbox_rules_add(&rules, conf, OPTION_READ, &gc);
+    =
sandbox_rules_add(&rules, status, SANDBOX_READ | SANDBOX_WRITE, &gc);
+    =
sandbox_rules_add(&rules, rwdir, SANDBOX_CREATE, &gc);
+    sandbox_rules_a=
dd(&rules, link, SANDBOX_READ | SANDBOX_REPLACEABLE, &gc);
+    sandbox_rul=
es_add(&rules, "/nonexistent/path/is/skipped", SANDBOX_READ, &gc);
+
+    i=
f (sandbox_landlock_restrict(&rules, M_WARN) < 0)
+    {
+        _exit(CHI=
LD_SKIP);
+    }
+
+    /* read-only file: read yes, write no */
+    CHILD=
_CHECK(try_open(allowed, O_RDONLY) =3D=3D 0);
+    CHILD_CHECK(try_open(all=
owed, O_WRONLY) =3D=3D EACCES);
+
+    /* status-like file: read, write and=
 truncate */
+    CHILD_CHECK(try_open(status, O_RDWR | O_TRUNC) =3D=3D 0);=

+
+    /* anything not listed is denied, including creating new files */
+=
    CHILD_CHECK(try_open(denied, O_RDONLY) =3D=3D EACCES);
+    CHILD_CHECK=
(try_open(outside, O_WRONLY | O_CREAT) =3D=3D EACCES);
+    CHILD_CHECK(try=
_open("/etc/passwd", O_RDONLY) =3D=3D EACCES);
+
+    /* create and remove =
files in a SANDBOX_CREATE directory */
+    CHILD_CHECK(try_open(newfile, O=
_WRONLY | O_CREAT) =3D=3D 0);
+    CHILD_CHECK(unlink(newfile) =3D=3D 0);
+=
    CHILD_CHECK(mkdir(newfile, 0700) !=3D 0 && errno =3D=3D EACCES);
+
+   =
 /* executing anything is denied; if the exec did succeed, the shell
+     =
* exits with 3 and the parent sees the failure */
+    execl("/bin/sh", "sh=
", "-c", "exit 3", (char *)NULL);
+    CHILD_CHECK(errno =3D=3D EACCES);
+
=
+    /* replaceable files (a symlink to a file, and a plain file) stay
+   =
  * readable, but not writable, after being replaced by rename */
+    CHIL=
D_CHECK(try_open(link, O_RDONLY) =3D=3D 0);
+    CHILD_CHECK(try_open(conf,=
 O_RDONLY) =3D=3D 0);
+    CHILD_CHECK(write(to_parent, &c, 1) =3D=3D 1);
+=
    CHILD_CHECK(read(from_parent, &c, 1) =3D=3D 1);
+    CHILD_CHECK(try_op=
en(link, O_RDONLY) =3D=3D 0);
+    CHILD_CHECK(try_open(realfile, O_WRONLY)=
 =3D=3D EACCES);
+    CHILD_CHECK(try_open(conf, O_RDONLY) =3D=3D 0);
+    =
CHILD_CHECK(try_open(conf, O_WRONLY) =3D=3D EACCES);
+
+    gc_free(&gc);
+=
    _exit(0);
+}
+
+static void
+test_landlock_enforced(void **state)
+{
+ =
   char path[128], path2[128];
+    int to_parent[2], from_parent[2];
+    =
char c;
+
+    if (!sandbox_type_supported(SANDBOX_LANDLOCK))
+    {
+     =
   skip();
+    }
+
+    strcpy(tmpdir, "/tmp/ovpn-sandbox-XXXXXX");
+    a=
ssert_non_null(mkdtemp(tmpdir));
+
+    make_path(path, sizeof(path), "allo=
wed=2Etxt");
+    write_file(path, "allowed\n");
+    make_path(path, sizeo=
f(path), "denied=2Etxt");
+    write_file(path, "denied\n");
+    make_path=
(path, sizeof(path), "status=2Etxt");
+    write_file(path, "status\n");
+ =
   make_path(path, sizeof(path), "rw");
+    assert_int_equal(mkdir(path, 0=
700), 0);
+    make_path(path, sizeof(path), "real");
+    assert_int_equal=
(mkdir(path, 0700), 0);
+    make_path(path, sizeof(path), "real/resolv=2Ec=
onf");
+    write_file(path, "nameserver 192=2E0=2E2=2E1\n");
+    make_pat=
h(path2, sizeof(path2), "link=2Econf");
+    assert_int_equal(symlink(path,=
 path2), 0);
+    make_path(path, sizeof(path), "conf");
+    assert_int_eq=
ual(mkdir(path, 0700), 0);
+    make_path(path, sizeof(path), "conf/server=
=2Econf");
+    write_file(path, "verb 3\n");
+
+    assert_int_equal(pipe(=
to_parent), 0);
+    assert_int_equal(pipe(from_parent), 0);
+
+    pid_t p=
id =3D fork();
+    assert_true(pid >=3D 0);
+    if (pid =3D=3D 0)
+    {
=
+        close(to_parent[0]);
+        close(from_parent[1]);
+        land=
lock_child(to_parent[1], from_parent[0]);
+    }
+
+    /* close our copies=
 of the child's ends, so that a read returns EOF
+     * instead of blockin=
g if the child exits early */
+    close(to_parent[1]);
+    close(from_par=
ent[0]);
+
+    /* replace real/resolv=2Econf with a new inode, like system=
d-resolved */
+    int replaced =3D 0;
+    if (read(to_parent[0], &c, 1) =
=3D=3D 1)
+    {
+        make_path(path, sizeof(path), "real/resolv=2Econf=
=2Enew");
+        write_file(path, "nameserver 192=2E0=2E2=2E2\n");
+     =
   make_path(path2, sizeof(path2), "real/resolv=2Econf");
+        replaced=
 =3D rename(path, path2) =3D=3D 0;
+
+        /* and the config file, like =
an editor or sed -i would */
+        make_path(path, sizeof(path), "conf/s=
erver=2Econf=2Enew");
+        write_file(path, "verb 4\n");
+        make_=
path(path2, sizeof(path2), "conf/server=2Econf");
+        replaced =3D rep=
laced && rename(path, path2) =3D=3D 0;
+        assert_int_equal(write(from=
_parent[1], &c, 1), 1);
+    }
+
+    int status;
+    close(from_parent[1]=
);
+    assert_int_equal(waitpid(pid, &status, 0), pid);
+    close(to_pare=
nt[0]);
+
+    /* clean up */
+    const char *files[] =3D { "allowed=2Etxt=
", "denied=2Etxt", "status=2Etxt", "link=2Econf",
+                        =
    "real/resolv=2Econf", "rw/new=2Etxt", "conf/server=2Econf" };
+    for =
(size_t i =3D 0; i < SIZE(files); ++i)
+    {
+        make_path(path, size=
of(path), files[i]);
+        unlink(path);
+    }
+    make_path(path, siz=
eof(path), "real");
+    rmdir(path);
+    make_path(path, sizeof(path), "c=
onf");
+    rmdir(path);
+    make_path(path, sizeof(path), "rw");
+    rmd=
ir(path);
+    rmdir(tmpdir);
+
+    assert_true(WIFEXITED(status));
+    i=
f (WEXITSTATUS(status) =3D=3D CHILD_SKIP)
+    {
+        /* kernel without=
 Landlock support */
+        skip();
+    }
+    assert_int_equal(WEXITSTA=
TUS(status), 0);
+    assert_true(replaced);
+}
+#endif /* if defined(TARGE=
T_LINUX) && defined(HAVE_LINUX_LANDLOCK_H) */
+
+const struct CMUnitTest sa=
ndbox_tests[] =3D {
+    cmocka_unit_test(test_parse_type),
+    cmocka_uni=
t_test(test_rules_add_grows),
+    cmocka_unit_test(test_build_rules_from_o=
ptions),
+    cmocka_unit_test(test_build_rules_single_entry),
+#if defined=
(TARGET_LINUX) && defined(HAVE_LINUX_LANDLOCK_H)
+    cmocka_unit_test(test=
_landlock_enforced),
+#endif
+};
+
+int
+main(void)
+{
+    openvpn_unit_te=
st_setup();
+    return cmocka_run_group_tests(sandbox_tests, NULL, NULL);
=
+}

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2452?usp=
=3Demail
To unsubscribe, or for help writing mail filters, visit https://ge=
rrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: newchange
Ge=
rrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I58edd336b1e1=
88c82483bb1ae09480c7095378c8
Gerrit-Change-Number: 2452
Gerrit-PatchSet: 1
=
Gerrit-Owner: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: =
Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <openvpn=
-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-open=
vpn@rfc2549=2Eorg>

--II1UXPZwII8=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Frank Lichtenheld would like =
Arne Schwabe to <strong>review</strong> this change=2E
</p><p><a href=3D"ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2452?usp=3Demail">View Change</a><=
/p><pre class=3D"blocks" style=3D"font-family: monospace,monospace; white-s=
pace: pre-wrap;">Add optional Landlock filesystem sandbox (--sandbox landlo=
ck)<br><br>Add a new option, --sandbox landlock, that uses Landlock (Linux =
5=2E13+)<br>to restrict filesystem access after initialization to the files=
 OpenVPN<br>still needs=2E It is applied once in do_uid_gid_chroot(), after=
 --user,<br>--group, --chroot and --setcon, so it covers the same window as=
 the<br>privilege drop and stays in effect across SIGUSR1 and SIGHUP restar=
ts=2E<br><br>The allowlist is derived from the options in use: the config f=
ile, TLS<br>files, the CRL, credential files, --client-config-dir, the --st=
atus and<br>--ifconfig-pool-persist files and --tmp-dir, plus the system fi=
les<br>needed for name resolution, time zones, loading shared libraries and=
<br>reopening the tun device=2E Everything else becomes inaccessible,<br>in=
cluding executing any program=2E Inline files are not included=2E<br><br>Fi=
les named by options are commonly replaced by rename (a renewed CRL,<br>a c=
onfig file saved by an editor), and Landlock rules are bound to<br>inodes=
=2E A rule for the file alone would break CRL reloads after every<br>renewa=
l and SIGHUP after every config edit, so read access is granted<br>to the d=
irectory holding each such file instead, except for files that<br>live dire=
ctly in / or /etc=2E<br><br>Following OpenSSH, the code is split into a pla=
tform independent rule<br>list and a backend that applies it, and the optio=
n takes the backend<br>name, so that other mechanisms (e=2Eg=2E on macOS) c=
an be added later<br>without new options=2E Also like OpenSSH&#39;s monitor=
, work that needs<br>privileges stays outside the sandbox: with --sandbox t=
he existing<br>dns-updown runner is always used, and it is started before p=
rivileges<br>are dropped, so DNS settings can still be applied and reverted=
=2E<br><br>Restrictions in this first step:<br><br> - --sandbox is refused =
together with --script-security 2 or higher and<br>   with --plugin, as tho=
se would run inside the sandbox with<br>   no_new_privs set, which breaks s=
etuid helpers such as sudo<br> - it is refused in --enable-iproute2 builds,=
 which execute ip(8)<br> - a kernel without Landlock support is a fatal err=
or rather than a<br>   warning, since the user explicitly asked for the san=
dbox<br><br>A new unit test (test_sandbox) covers option parsing, building =
the<br>rule list from options, and applying a real Landlock ruleset in a<br=
>forked child, checking allowed and denied reads, writes, file creation,<br=
>execution, and files replaced by rename=2E The Landlock part is skipped<br=
>on kernels without Landlock support=2E<br><br>Co-Authored-By: Claude Opus =
5=2E5 &lt;noreply@anthropic=2Ecom&gt;<br>Change-Id: I58edd336b1e188c82483bb=
1ae09480c7095378c8<br>Signed-off-by: Robson Pereira &lt;robsonapwork@gmail=
=2Ecom&gt;<br>---<br>M CMakeLists=2Etxt<br>M Changes=2Emd<br>M config=2Eh=
=2Ecmake=2Ein<br>M configure=2Eac<br>M doc/man-sections/generic-options=2Er=
st<br>M src/openvpn/Makefile=2Eam<br>M src/openvpn/dns=2Ec<br>M src/openvpn=
/dns=2Eh<br>M src/openvpn/init=2Ec<br>M src/openvpn/options=2Ec<br>M src/op=
envpn/options=2Eh<br>A src/openvpn/sandbox=2Ec<br>A src/openvpn/sandbox=2Eh=
<br>M tests/unit_tests/openvpn/Makefile=2Eam<br>A tests/unit_tests/openvpn/=
test_sandbox=2Ec<br>15 files changed, 1,356 insertions(+), 2 deletions(-)<b=
r><br></pre><pre class=3D"blocks" style=3D"font-family: monospace,monospace=
; white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openv=
pn refs/changes/52/2452/1</pre><pre style=3D"font-family: monospace,monospa=
ce; white-space: pre-wrap;"><span>diff --git a/CMakeLists=2Etxt b/CMakeList=
s=2Etxt</span><br><span>index b655d9a=2E=2E92a869d 100644</span><br><span>-=
-- a/CMakeLists=2Etxt</span><br><span>+++ b/CMakeLists=2Etxt</span><br><spa=
n>@@ -294,6 +294,7 @@</span><br><span> check_include_files(&quot;${NETEXTRA=
};resolv=2Eh&quot; HAVE_RESOLV_H)</span><br><span> check_include_files(sys/=
ioctl=2Eh HAVE_SYS_IOCTL_H)</span><br><span> check_include_files(sys/inotif=
y=2Eh HAVE_SYS_INOTIFY_H)</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+check_include_files(linux/landlock=2Eh HAVE_LINUX_LANDLOCK_H)</span><=
br><span> check_include_files(&quot;${NETEXTRA};sys/uio=2Eh&quot; HAVE_SYS_=
UIO_H)</span><br><span> check_include_files(sys/un=2Eh HAVE_SYS_UN_H)</span=
><br><span> check_include_files(sys/wait=2Eh HAVE_SYS_WAIT_H)</span><br><sp=
an>@@ -581,6 +582,8 @@</span><br><span>     src/openvpn/pool=2Eh</span><br>=
<span>     src/openvpn/probe=2Ec</span><br><span>     src/openvpn/probe=2Eh=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    src/openvpn/san=
dbox=2Ec</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    src/ope=
nvpn/sandbox=2Eh</span><br><span>     src/openvpn/proto=2Ec</span><br><span=
>     src/openvpn/proto=2Eh</span><br><span>     src/openvpn/proxy=2Ec</spa=
n><br><span>@@ -711,6 +714,7 @@</span><br><span>         &quot;test_packet_=
id&quot;</span><br><span>         &quot;test_pkt&quot;</span><br><span>    =
     &quot;test_provider&quot;</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+        &quot;test_sandbox&quot;</span><br><span>         &quot;=
test_socket&quot;</span><br><span>         &quot;test_ssl&quot;</span><br><=
span>         &quot;test_user_pass&quot;</span><br><span>@@ -949,6 +953,12 =
@@</span><br><span>         )</span><br><span> </span><br><span>     target=
_link_libraries(test_socket PUBLIC ${RESOLV_LIBRARIES})</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    target_sources(test_sandbox PRIVATE=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        tests/unit_=
tests/openvpn/mock_get_random=2Ec</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+        src/openvpn/buffer=2Ec</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+        src/openvpn/sandbox=2Ec</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+        )</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+</span><br><span>     target_sources(test_socket=
 PRIVATE</span><br><span>         tests/unit_tests/openvpn/mock_get_random=
=2Ec</span><br><span>         tests/unit_tests/openvpn/mock_management=2Ec<=
/span><br><span>diff --git a/Changes=2Emd b/Changes=2Emd</span><br><span>in=
dex a2f2a69=2E=2E144dae1 100644</span><br><span>--- a/Changes=2Emd</span><b=
r><span>+++ b/Changes=2Emd</span><br><span>@@ -1,5 +1,14 @@</span><br><span=
> # Overview of changes in 2=2E8</span><br><span> </span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+## New features</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+* **Optional filesystem sandbox on Linux (`--sandbox landlock`)**</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+  The new `--sandbox landlock` option us=
es Landlock to restrict OpenVPN,</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+  after initialization, to the files it still needs=2E The lis=
t of files is</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  deri=
ved from the options in use=2E It cannot be combined with user-defined</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+  scripts or plugins yet=
=2E See `--sandbox` in the manual for details=2E</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+</span><br><span> ## User-visible Changes</spa=
n><br><span> </span><br><span> * **Parsing Distinguished Names in certifica=
tes**</span><br><span>diff --git a/config=2Eh=2Ecmake=2Ein b/config=2Eh=2Ec=
make=2Ein</span><br><span>index aa21532=2E=2Ea102851 100644</span><br><span=
>--- a/config=2Eh=2Ecmake=2Ein</span><br><span>+++ b/config=2Eh=2Ecmake=2Ei=
n</span><br><span>@@ -291,6 +291,9 @@</span><br><span> /* Define to 1 if yo=
u have the &lt;sys/inotify=2Eh&gt; header file=2E */</span><br><span> #cmak=
edefine HAVE_SYS_INOTIFY_H</span><br><span> </span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+/* Define to 1 if you have the &lt;linux/landlock=
=2Eh&gt; header file=2E */</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+#cmakedefine HAVE_LINUX_LANDLOCK_H</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+</span><br><span> /* Define to 1 if you have the &lt;=
sys/ioctl=2Eh&gt; header file=2E */</span><br><span> #cmakedefine HAVE_SYS_=
IOCTL_H</span><br><span> </span><br><span>diff --git a/configure=2Eac b/con=
figure=2Eac</span><br><span>index 803498d=2E=2E5b026e1 100644</span><br><sp=
an>--- a/configure=2Eac</span><br><span>+++ b/configure=2Eac</span><br><spa=
n>@@ -619,6 +619,7 @@</span><br><span> 	],</span><br><span> 	[have_tap_head=
er=3D&quot;yes&quot;]</span><br><span> )</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+AC_CHECK_HEADERS([linux/landlock=2Eh])</span><br><span=
> CFLAGS=3D&quot;${old_CFLAGS}&quot;</span><br><span> test &quot;${have_tap=
_header}&quot; =3D &quot;yes&quot; || AC_MSG_ERROR([no tap header could be =
found])</span><br><span> </span><br><span>diff --git a/doc/man-sections/gen=
eric-options=2Erst b/doc/man-sections/generic-options=2Erst</span><br><span=
>index 17e4372=2E=2E2babbf7 100644</span><br><span>--- a/doc/man-sections/g=
eneric-options=2Erst</span><br><span>+++ b/doc/man-sections/generic-options=
=2Erst</span><br><span>@@ -339,6 +339,70 @@</span><br><span>   Please note =
the single quote marks and the escaping of the backslashes</span><br><span>=
   (``\\``) and the space character=2E</span><br><span> </span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+--sandbox type</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+  Restrict OpenVPN after initialization s=
o that it can only access the</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+  files it still needs=2E ``type`` selects the mechanism=2E The o=
nly type</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  supported=
 so far is ``landlock``, which needs Linux 5=2E13 or later with</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+  Landlock enabled (see the ``l=
sm=3D`` kernel parameter)=2E</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  The sand=
box is applied once, at the same point as ``--user``,</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+  ``--group``, ``--chroot`` and ``--setco=
n``: after initialization, or</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+  after the first successful connection with ``--client``, ``--pu=
ll`` or</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  ``--up-del=
ay``=2E It stays in effect for the lifetime of the process,</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+  including ``SIGUSR1`` and ``SIGHU=
P`` restarts, and is inherited by child</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+  processes=2E If the sandbox cannot be applied, for ex=
ample because the</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
kernel lacks Landlock support, OpenVPN exits instead of continuing</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+  without it=2E</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+  The files that remain accessible are derived from=
 the options in use:</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  - read: the conf=
iguration file, ``--ca``, ``--capath``, ``--cert``,</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    ``--extra-certs``, ``--key``, ``--pkc=
s12``, ``--dh``, ``--askpass``,</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    ``--tls-auth``, ``--tls-crypt``, ``--tls-crypt-v2``, ``--cr=
l-verify``,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    ``--=
auth-user-pass``, ``--auth-gen-token-secret``, the ``--management``</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    password file, proxy cr=
edential files and ``--client-config-dir``=2E</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    Files given inline or as ``stdin`` are read o=
nly once and are not</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    included=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    Because such files=
 are often updated by replacing them with a new</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    file (a renewed CRL, a certificate renewed =
before ``SIGHUP``, or a</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    configuration file saved by an editor), read access is granted to t=
he</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    directory con=
taining each file, including everything below it, rather</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    than to the file alone=2E Files lo=
cated directly in ``/`` or ``/etc``</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    are the exception: only the file itself is accessible=
=2E Keeping</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    Open=
VPN&#39;s files in a directory of their own, such as</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    ``/etc/openvpn/server``, keeps this a=
ccess narrow=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  - =
read and write: ``--status`` and ``--ifconfig-pool-persist``=2E</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+  - create and remove files in:=
 ``--tmp-dir``, ``--tls-export-cert`` and</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    the ``--port-share`` journal directory=2E</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+  - system files: those nee=
ded for name resolution (``/etc/resolv=2Econf``,</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    ``/etc/hosts``, ``/etc/nsswitch=2Econf``, =
``/etc/gai=2Econf``,</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    ``/etc/host=2Econf``, ``/etc/services``), time zone data, shared</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    libraries, ``/dev/nul=
l``, ``/dev/random``, ``/dev/urandom`` and</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    ``/dev/net/tun``=2E</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+  Nothing else can be read, written or executed=2E Files that were =
already</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  open when =
the sandbox was applied, such as the ``--log`` file, remain</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+  usable=2E With ``--chroot``, path=
s are resolved inside the chroot=2E</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  L=
imitations:</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+  - ``--sandbox`` cannot be=
 combined with ``--script-security 2`` or</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    higher, or with ``--plugin``=2E The default ``--d=
ns-updown`` command</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    still works: it is run by a helper process that is started before the</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    sandbox is applie=
d and keeps the original privileges=2E</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+  - ``SIGHUP`` re-reads the configuration file, but only=
 files that were</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 accessible when the sandbox was applied can be opened=2E Configuration</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    changes that refer =
to files in other directories need a full restart=2E</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+  - If ``/etc/resolv=2Econf`` or ``/etc/h=
osts`` is replaced by a new file</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    while OpenVPN runs, the new file cannot be read=2E When th=
e file is a</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    symb=
olic link to a file outside ``/etc``, as with systemd-resolved,</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    the directory holding that =
file is made readable instead, so such</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    updates are picked up=2E</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+  - Interactive prompts after initialization (e=
=2Eg=2E ``--auth-retry</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    interact``) can use the standard input that is already open, but</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    ``/dev/tty`` is not=
 accessible=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</spa=
n><br><span> --setcon context</span><br><span>   Apply SELinux ``context`` =
after initialization=2E This essentially</span><br><span>   provides the ab=
ility to restrict OpenVPN&#39;s rights to only network I/O</span><br><span>=
diff --git a/src/openvpn/Makefile=2Eam b/src/openvpn/Makefile=2Eam</span><b=
r><span>index 4c8edea=2E=2Ebb68ae6 100644</span><br><span>--- a/src/openvpn=
/Makefile=2Eam</span><br><span>+++ b/src/openvpn/Makefile=2Eam</span><br><s=
pan>@@ -127,6 +127,7 @@</span><br><span> 	ps=2Ec ps=2Eh \</span><br><span> =
	push=2Ec push=2Eh \</span><br><span> 	push_util=2Ec \</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+	sandbox=2Ec sandbox=2Eh \</span><br><sp=
an> 	pushlist=2Eh \</span><br><span> 	reflect_filter=2Ec reflect_filter=2Eh=
 \</span><br><span> 	reliable=2Ec reliable=2Eh \</span><br><span>diff --git=
 a/src/openvpn/dns=2Ec b/src/openvpn/dns=2Ec</span><br><span>index 1467aae=
=2E=2Eaf72b7b 100644</span><br><span>--- a/src/openvpn/dns=2Ec</span><br><s=
pan>+++ b/src/openvpn/dns=2Ec</span><br><span>@@ -1016,6 +1016,15 @@</span>=
<br><span>     msg(M_INFO, &quot;dns %s command exited with status %d&quot;=
, up ? &quot;up&quot; : &quot;down&quot;, status);</span><br><span> }</span=
><br><span> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+void</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+dns_updown_runner_star=
t(struct options *o, struct dns_updown_runner_info *duri)</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    if (o-&gt;dns_options=2Eupdown &amp;&amp; duri-&gt;=
required &amp;&amp; duri-&gt;pid &lt; 1)</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+        run_updown_runner(o, duri);</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><b=
r><span> #endif /* _WIN32 */</span><br><span> </span><br><span> void</span>=
<br><span>diff --git a/src/openvpn/dns=2Eh b/src/openvpn/dns=2Eh</span><br>=
<span>index 2c20b0e=2E=2Eadd8d46 100644</span><br><span>--- a/src/openvpn/d=
ns=2Eh</span><br><span>+++ b/src/openvpn/dns=2Eh</span><br><span>@@ -202,6 =
+202,19 @@</span><br><span> void run_dns_up_down(bool up, struct options *o=
, const struct tuntap *tt,</span><br><span>                      struct dns=
_updown_runner_info *duri);</span><br><span> </span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+#if !defined(_WIN32)</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+/**</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+ * Start the privileged dns-updown runner process now, if one is=
 required</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * and not=
 running yet=2E  Used before the process drops privileges or enters</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+ * a sandbox, so that the r=
unner keeps the rights it needs to apply and</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+ * revert DNS settings for the lifetime of the pro=
cess=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+ * @param   o           Point=
er to the program options</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+ * @param   duri        Pointer to the updown runner info struct</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+ */</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+void dns_updown_runner_start(struct opti=
ons *o, struct dns_updown_runner_info *duri);</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+#endif</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+</span><br><span> /**</span><br><span>  * Prints configured DN=
S options=2E</span><br><span>  *</span><br><span>diff --git a/src/openvpn/i=
nit=2Ec b/src/openvpn/init=2Ec</span><br><span>index 49fcaf6=2E=2E8ed09b3 1=
00644</span><br><span>--- a/src/openvpn/init=2Ec</span><br><span>+++ b/src/=
openvpn/init=2Ec</span><br><span>@@ -1154,6 +1154,16 @@</span><br><span> </=
span><br><span>     if (c0 &amp;&amp; !c0-&gt;uid_gid_chroot_set)</span><br=
><span>     {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#if !d=
efined(_WIN32)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
   /* Start the privileged dns-updown runner before giving up any</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+         * rights, so that DN=
S settings can be reverted later even from</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+         * inside the sandbox=2E */</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+        if (no_delay &amp;&amp; c-&g=
t;options=2Esandbox !=3D SANDBOX_NONE)</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+        {</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+            dns_updown_runner_start(&amp;c-&gt;options, &amp;c-&gt=
;persist=2Eduri);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
      }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#endif</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span>        =
 /* chroot if requested */</span><br><span>         if (c-&gt;options=2Echr=
oot_dir)</span><br><span>         {</span><br><span>@@ -1208,6 +1218,20 @@<=
/span><br><span>         }</span><br><span> #endif</span><br><span> </span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+        /* Restrict filesy=
stem access last, so that it covers the same</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+         * window as the privilege drop and paths =
resolve inside a chroot=2E */</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+        if (c-&gt;options=2Esandbox !=3D SANDBOX_NONE)</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+            if (no_delay)</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+            {</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+                sandbox_apply(&amp;c-&gt=
;options);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+         =
   }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            els=
e if (c-&gt;first_time)</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+            {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
              msg(M_INFO, &quot;NOTE: sandbox %s&quot;, why_not);</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+            }</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+</span><br><span>         /* Privileges are g=
oing to be dropped by now (if requested), be sure</span><br><span>         =
 * to prevent any future privilege dropping attempts from now on=2E</span><=
br><span>          */</span><br><span>@@ -3792,8 +3816,10 @@</span><br><spa=
n> </span><br><span>         c0-&gt;uid_gid_specified =3D user_defined || g=
roup_defined;</span><br><span> </span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-        /* fork the dns script runner to preserve root? */</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-        c-&gt;persist=2Eduri=
=2Erequired =3D user_defined;</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+        /* fork the dns script runner to preserve root? With --sa=
ndbox it</span><br><span style=3D"color: hsl(120, 100%, 40%);">+         * =
is always needed, as the sandboxed process cannot run the</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+         * dns-updown command itself=
=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        c-&gt=
;persist=2Eduri=2Erequired =3D user_defined || c-&gt;options=2Esandbox !=3D=
 SANDBOX_NONE;</span><br><span> </span><br><span>         /* perform postpo=
ned chdir if --daemon */</span><br><span>         if (c-&gt;did_we_daemoniz=
e &amp;&amp; c-&gt;options=2Ecd_dir =3D=3D NULL)</span><br><span>diff --git=
 a/src/openvpn/options=2Ec b/src/openvpn/options=2Ec</span><br><span>index =
8d0169d=2E=2E105ad70 100644</span><br><span>--- a/src/openvpn/options=2Ec</=
span><br><span>+++ b/src/openvpn/options=2Ec</span><br><span>@@ -354,6 +354=
,8 @@</span><br><span> #ifdef ENABLE_SELINUX</span><br><span>     &quot;--s=
etcon context: Apply this SELinux context after initialization=2E\n&quot;</=
span><br><span> #endif</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    &quot;--sandbox type  : Restrict filesystem access after initializat=
ion to the\n&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   &quot;                  files OpenVPN still needs=2E type: landlock (Lin=
ux)\n&quot;</span><br><span>     &quot;--cd dir        : Change to this dir=
ectory before initialization=2E\n&quot;</span><br><span>     &quot;--daemon=
 [name] : Become a daemon after initialization=2E\n&quot;</span><br><span> =
    &quot;                  The optional &#39;name&#39; parameter will be p=
assed\n&quot;</span><br><span>@@ -2551,6 +2553,27 @@</span><br><span> </spa=
n><br><span>     dns_options_verify(M_FATAL, &amp;o-&gt;dns_options);</span=
><br><span> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if =
(o-&gt;sandbox !=3D SANDBOX_NONE)</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
        /* User scripts and plugins would run inside the sandbox, and with<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+         * no_new_pr=
ivs set setuid helpers like sudo stop working=2E Refuse</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+         * the combination instead of f=
ailing later at runtime=2E */</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+        if (script_security() &gt;=3D SSEC_SCRIPTS)</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+            msg(M_USAGE, &quot;--sandbox =
cannot be combined with --script-security 2 or higher; &quot;</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+                         &quot;us=
er-defined scripts are not supported in the sandbox yet&quot;);</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        if (o-&gt;plugin_list)</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+            msg(M_USAGE, &quot;--sandbox=
 cannot be combined with --plugin&quot;);</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+        }</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+#ifdef ENABLE_IPROUTE</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+        msg(M_USAGE, &quot;--sandbox is not supported by buil=
ds that use the iproute2 binary &quot;</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+                     &quot;(--enable-iproute2), as route=
 and address changes on restart &quot;</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+                     &quot;need to execute it&quot;);</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+</span><br><span>     if (dco_enabled(o))</span><=
br><span>     {</span><br><span>         if (o-&gt;enable_c2c)</span><br><s=
pan>@@ -4657,6 +4680,25 @@</span><br><span>         VERIFY_PERMISSION(OPT_P=
_GENERAL);</span><br><span>         options-&gt;chroot_dir =3D p[1];</span>=
<br><span>     }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 else if (streq(p[0], &quot;sandbox&quot;) &amp;&amp; p[1] &amp;&amp; !p[2]=
)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+        enum sandbox_type type;<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+        VERIFY_PERMISSION(OPT_P_GENERAL=
);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        if (!sand=
box_parse_type(p[1], &amp;type))</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+        {</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+            msg(msglevel, &quot;--sandbox: unknown sandbox type &#39;%s&=
#39;, supported types: landlock&quot;,</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+                p[1]);</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+            goto err;</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+        }</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+        if (!sandbox_type_supported(type))</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+            msg(msglevel, &quot;--sandbox %s is =
not supported on this platform or by this build&quot;,</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+                p[1]);</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+            goto err;</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+        options-&gt;sandbox =3D type;</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span>     =
else if (streq(p[0], &quot;cd&quot;) &amp;&amp; p[1] &amp;&amp; !p[2])</spa=
n><br><span>     {</span><br><span>         VERIFY_PERMISSION(OPT_P_GENERAL=
);</span><br><span>diff --git a/src/openvpn/options=2Eh b/src/openvpn/optio=
ns=2Eh</span><br><span>index 0112c5f=2E=2E7701efa 100644</span><br><span>--=
- a/src/openvpn/options=2Eh</span><br><span>+++ b/src/openvpn/options=2Eh</=
span><br><span>@@ -42,6 +42,7 @@</span><br><span> #include &quot;clinat=2Eh=
&quot;</span><br><span> #include &quot;crypto_backend=2Eh&quot;</span><br><=
span> #include &quot;dns=2Eh&quot;</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+#include &quot;sandbox=2Eh&quot;</span><br><span> </span><br=
><span> </span><br><span> /*</span><br><span>@@ -382,6 +383,7 @@</span><br>=
<span>     const char *groupname;</span><br><span>     const char *chroot_d=
ir;</span><br><span>     const char *cd_dir;</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    enum sandbox_type sandbox;</span><br><span> #i=
fdef ENABLE_SELINUX</span><br><span>     char *selinux_context;</span><br><=
span> #endif</span><br><span>diff --git a/src/openvpn/sandbox=2Ec b/src/ope=
nvpn/sandbox=2Ec</span><br><span>new file mode 100644</span><br><span>index=
 0000000=2E=2E9ead80e</span><br><span>--- /dev/null</span><br><span>+++ b/s=
rc/openvpn/sandbox=2Ec</span><br><span>@@ -0,0 +1,579 @@</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+/*</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+ *  OpenVPN -- An application to securely tunnel IP net=
works</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *            =
 over a single TCP/UDP port, with support for SSL/TLS-based</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+ *             session authenticati=
on and key exchange,</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+ *             packet encryption, packet authentication, and</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+ *             packet compression=
=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+ *  Copyright (C) 2026 Robson Per=
eira &lt;robsonapwork@gmail=2Ecom&gt;</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+ *</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+ *  This program is free software; you can redistribute it and/or modify</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  it under the term=
s of the GNU General Public License version 2</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+ *  as published by the Free Software Foundation=
=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+ *  This program is distributed i=
n the hope that it will be useful,</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+ *  but WITHOUT ANY WARRANTY; without even the implied warra=
nty of</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  MERCHANTA=
BILITY or FITNESS FOR A PARTICULAR PURPOSE=2E  See the</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+ *  GNU General Public License for more =
details=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+ *  You should have receiv=
ed a copy of the GNU General Public License along</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+ *  with this program; if not, see &lt;https:=
//www=2Egnu=2Eorg/licenses/&gt;=2E</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+ */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+#ifdef HAVE_CONFIG_H=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#include &quot;conf=
ig=2Eh&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#endif<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+#include &quot;syshead=2Eh&quot;</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+#include &quot;sandbox=2Eh&quot;</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+#include &quot;buffer=2Eh&quot;<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+#include &quot;optio=
ns=2Eh&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+#include &quot;memdbg=2Eh&=
quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+#if defined(TARGET_LINUX) &amp;&a=
mp; defined(HAVE_LINUX_LANDLOCK_H)</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+#include &lt;linux/landlock=2Eh&gt;</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+#include &lt;sys/prctl=2Eh&gt;</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+#include &lt;sys/syscall=2Eh&gt;<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+#if defined(__NR_lan=
dlock_create_ruleset) &amp;&amp; defined(__NR_landlock_add_rule) \</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    &amp;&amp; defined(__NR_=
landlock_restrict_self)</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+#define HAVE_LANDLOCK 1</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+#endif</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#endi=
f</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+bool</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+sandbox_parse_type(const char *name, enum sandbox_ty=
pe *type)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    if (streq(name, &quot;la=
ndlock&quot;))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        *type =3D S=
ANDBOX_LANDLOCK;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
     return true;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    return false=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+const char *</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+sandbox_type_name(enum sandbox_type type)</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    switch (type)</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+        case SANDBOX_LANDLOCK:</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+            return &quot;landlock&quot;;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+        case SANDBOX_NONE:</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+        default:</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+            return &quot;none&quot;;</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+bool</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+sandbox_type_supported(enum sa=
ndbox_type type)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    switch (type)</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+        case SANDBOX_NONE:</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+            return true;</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+        case SANDBOX_LANDLOCK:</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+#ifdef HAVE_LANDLOCK</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+            return true;</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+#else</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+            return false;</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+        default:</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+            return false;</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+void</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+sandbox_rules_add(struct sandbox_rules *rules, const ch=
ar *path, unsigned int flags,</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+                  struct gc_arena *gc)</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    if (!path)</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
return;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    if (rules-&gt;len =3D=3D rules-&gt;capaci=
ty)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+        size_t capacity =3D ru=
les-&gt;capacity ? rules-&gt;capacity * 2 : 32;</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+        struct sandbox_rule *grown =3D gc_mallo=
c(capacity * sizeof(*grown), true, gc);</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+        if (rules-&gt;len)</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+            memcpy(grown, rules-&gt;rules, rules-&gt;len *=
 sizeof(*grown));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
      }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        rule=
s-&gt;rules =3D grown;</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+        rules-&gt;capacity =3D capacity;</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    rules=
-&gt;rules[rules-&gt;len]=2Epath =3D path;</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    rules-&gt;rules[rules-&gt;len]=2Eflags =3D flags=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    rules-&gt;len+=
+;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+/**</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+ * Read access for files named by options=2E  They are marked replacea=
ble,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * because they=
 are commonly updated by writing a new file and renaming it</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+ * over the old one: a renewed CRL,=
 certificates renewed before a SIGHUP,</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+ * or the configuration file saved by an editor=2E</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+ */</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+#define OPTION_READ (SANDBOX_READ | SANDB=
OX_REPLACEABLE)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+/**</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+ * Add a file named by an option, unles=
s it was given inline or as &quot;stdin&quot;</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+ * (both are read once at startup and never again=
)=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ */</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+static void</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+add_option_file(struct sandbox_rules *r=
ules, const char *file, bool is_inline,</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+                unsigned int flags, struct gc_arena *gc=
)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    if (file &amp;&amp; !is_inline &=
amp;&amp; !streq(file, &quot;stdin&quot;))</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+        sandbox_rules_add(rules, file, flags, gc);</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static void=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+add_connection_entr=
y(struct sandbox_rules *rules, const struct connection_entry *ce,</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+                     struct g=
c_arena *gc)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* tls-auth/tls-crypt=
 keys are read again on SIGHUP */</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    add_option_file(rules, ce-&gt;tls_auth_file, ce-&gt;tls_a=
uth_file_inline, OPTION_READ, gc);</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    add_option_file(rules, ce-&gt;tls_crypt_file, ce-&gt;tls=
_crypt_file_inline, OPTION_READ, gc);</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    add_option_file(rules, ce-&gt;tls_crypt_v2_file, ce-&=
gt;tls_crypt_v2_file_inline, OPTION_READ,</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+                    gc);</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    /* proxy credentials are read on every (re)connect */</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    if (ce-&gt;http_proxy_opt=
ions)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+        const struct http_pr=
oxy_options *hpo =3D ce-&gt;http_proxy_options;</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+        add_option_file(rules, hpo-&gt;auth_fil=
e, false, OPTION_READ, gc);</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+        add_option_file(rules, hpo-&gt;auth_file_up, hpo-&gt;inline=
_creds, OPTION_READ, gc);</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    add_=
option_file(rules, ce-&gt;socks_proxy_authfile, false, OPTION_READ, gc);</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+#ifdef TARGET_LINUX</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+/**</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
 * System files and device nodes OpenVPN or the C library may open after</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+ * initialization=2E  =
Shared libraries are readable so that NSS modules and</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+ * OpenSSL providers can still be loaded =
on first use=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ */<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+static const struct =
sandbox_rule linux_system_rules[] =3D {</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    /* name resolution, needed to re-resolve --remote o=
n reconnect */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {=
 &quot;/etc/resolv=2Econf&quot;, SANDBOX_READ | SANDBOX_REPLACEABLE },</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    { &quot;/etc/hosts&q=
uot;, SANDBOX_READ | SANDBOX_REPLACEABLE },</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    { &quot;/etc/nsswitch=2Econf&quot;, SANDBOX_REA=
D },</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    { &quot;/et=
c/host=2Econf&quot;, SANDBOX_READ },</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    { &quot;/etc/gai=2Econf&quot;, SANDBOX_READ },</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    { &quot;/etc/services&q=
uot;, SANDBOX_READ },</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    /* time zone, for log timestamps */</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    { &quot;/etc/localtime&quot;, SANDBOX_READ },</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    { &quot;/usr/share/=
zoneinfo&quot;, SANDBOX_READ },</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    /* dynamic loader and libraries */</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    { &quot;/etc/ld=2Eso=2Ecache&quot;, SAND=
BOX_READ },</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    { &q=
uot;/lib&quot;, SANDBOX_READ },</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    { &quot;/lib64&quot;, SANDBOX_READ },</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    { &quot;/usr/lib&quot;, SANDBOX_READ =
},</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    { &quot;/usr/=
lib64&quot;, SANDBOX_READ },</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    /* device nodes; the tun device is reopened on restarts withou=
t</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     * --persist-t=
un when running as root=2E  /dev/tty is deliberately not</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+     * included, as write and ioctl ac=
cess to the controlling terminal</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+     * would allow input injection (TIOCSTI) outside the sandb=
ox=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    { &quot=
;/dev/null&quot;, SANDBOX_DEVICE },</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    { &quot;/dev/random&quot;, SANDBOX_READ },</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    { &quot;/dev/urandom&quot;, =
SANDBOX_READ },</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
{ &quot;/dev/net/tun&quot;, SANDBOX_DEVICE },</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    /* checked by DCO when options are re-evaluat=
ed on SIGHUP */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
{ &quot;/sys/module/ovpn&quot;, SANDBOX_READ },</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+};</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+#endif</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+void</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+sandbox_build_rules(const struct opt=
ions *o, struct sandbox_rules *rules, struct gc_arena *gc)</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    /* SIGHUP re-reads the configuration file */</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    add_option_file(rules=
, o-&gt;config, false, OPTION_READ, gc);</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    /* TLS material, read again on SIGHUP */</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    add_option_file(rules, o-&gt;ca_file, o-&gt;=
ca_file_inline, OPTION_READ, gc);</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    add_option_file(rules, o-&gt;ca_path, false, OPTION_READ,=
 gc);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    add_option=
_file(rules, o-&gt;dh_file, o-&gt;dh_file_inline, OPTION_READ, gc);</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    add_option_file(rules, =
o-&gt;cert_file, o-&gt;cert_file_inline, OPTION_READ, gc);</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    add_option_file(rules, o-&gt;ext=
ra_certs_file, o-&gt;extra_certs_file_inline, OPTION_READ, gc);</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    add_option_file(rules, o-&g=
t;priv_key_file, o-&gt;priv_key_file_inline, OPTION_READ, gc);</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    add_option_file(rules, o-&gt=
;pkcs12_file, o-&gt;pkcs12_file_inline, OPTION_READ, gc);</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    add_option_file(rules, o-&gt;key_=
pass_file, false, OPTION_READ, gc);</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    add_option_file(rules, o-&gt;tls_auth_file, o-&gt;tls_a=
uth_file_inline, OPTION_READ, gc);</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    add_option_file(rules, o-&gt;tls_crypt_file, o-&gt;tls_c=
rypt_file_inline, OPTION_READ, gc);</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    add_option_file(rules, o-&gt;tls_crypt_v2_file, o-&gt;t=
ls_crypt_v2_file_inline, OPTION_READ, gc);</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    /* the CRL file (or directory with --crl-verify dir) is checked for=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     * changes and =
reloaded during TLS handshakes */</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    add_option_file(rules, o-&gt;crl_file, o-&gt;crl_file_inl=
ine, OPTION_READ, gc);</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* credentia=
ls read on every (re)connect or restart */</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    add_option_file(rules, o-&gt;auth_user_pass_file=
, o-&gt;auth_user_pass_file_inline, OPTION_READ,</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+                    gc);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    add_option_file(rules, o-&gt;auth_tok=
en_secret_file, o-&gt;auth_token_secret_file_inline,</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+                    OPTION_READ, gc);</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+#ifdef ENABLE_MANAGEMEN=
T</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    add_option_fil=
e(rules, o-&gt;management_user_pass, false, OPTION_READ, gc);</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    if (o-&gt;connection_list)</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+        for (int i =3D 0; i &lt; o-&gt;connection_list-&gt;len; ++i)=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        {</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+            add_connection_en=
try(rules, o-&gt;connection_list-&gt;array[i], gc);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    else</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        add_con=
nection_entry(rules, &amp;o-&gt;ce, gc);</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* serve=
r: per-client configuration files are read on each connect */</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    add_option_file(rules, o-&gt;=
client_config_dir, false, OPTION_READ, gc);</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    /* files rewritten periodically, and recreated on SIGHUP */</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    add_option_file(rules,=
 o-&gt;status_file, false, SANDBOX_READ | SANDBOX_WRITE, gc);</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    add_option_file(rules, o-&gt;=
ifconfig_pool_persist_filename, false,</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+                    SANDBOX_READ | SANDBOX_WRITE, gc);</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    /* directories in which OpenVPN crea=
tes and removes files */</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    add_option_file(rules, o-&gt;tmp_dir, false, SANDBOX_CREATE, gc);<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    add_option_file(=
rules, o-&gt;tls_export_peer_cert_dir, false, SANDBOX_CREATE, gc);</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+#if PORT_SHARE</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    add_option_file(rules, o-&gt;=
port_share_journal_dir, false, SANDBOX_CREATE, gc);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+#ifdef TARGET_LINUX</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    for (size_t i =3D 0; i &lt; SIZE(linux_system_rules); ++i)</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+        sandbox_rules_add(rules, linux_syste=
m_rules[i]=2Epath, linux_system_rules[i]=2Eflags, gc);</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+#endif</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+#ifdef HAVE_LANDLOCK</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+static inline int</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+landlock_create_ruleset(const struct landlock_rul=
eset_attr *attr, size_t size, uint32_t flags)</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    return (int)syscall(__NR_landlock_create_ruleset, attr, size, f=
lags);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+static inline int</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+landlock_add_rule(int ruleset_fd, enum landlock_rule=
_type type, const void *attr,</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+                  uint32_t flags)</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    return (int)syscall(__NR_landlock_add_rule, ruleset_fd, type, att=
r, flags);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+static inline int</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+landlock_restrict_self(int ruleset_fd, uint32_t =
flags)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    return (int)syscall(__NR_la=
ndlock_restrict_self, ruleset_fd, flags);</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/**</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+ * All filesystem rights known =
to the given Landlock ABI version=2E  Handling</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+ * every right we know of means anything not exp=
licitly allowed is denied=2E</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+ */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static =
uint64_t</span><br><span style=3D"color: hsl(120, 100%, 40%);">+landlock_ha=
ndled_fs(int abi)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    uint64_t access =
=3D LANDLOCK_ACCESS_FS_EXECUTE | LANDLOCK_ACCESS_FS_WRITE_FILE</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+                      | LANDLOCK=
_ACCESS_FS_READ_FILE | LANDLOCK_ACCESS_FS_READ_DIR</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+                      | LANDLOCK_ACCESS_FS_R=
EMOVE_DIR | LANDLOCK_ACCESS_FS_REMOVE_FILE</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+                      | LANDLOCK_ACCESS_FS_MAKE_CHAR=
 | LANDLOCK_ACCESS_FS_MAKE_DIR</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+                      | LANDLOCK_ACCESS_FS_MAKE_REG | LANDLOCK_A=
CCESS_FS_MAKE_SOCK</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
                     | LANDLOCK_ACCESS_FS_MAKE_FIFO | LANDLOCK_ACCESS_FS_MA=
KE_BLOCK</span><br><span style=3D"color: hsl(120, 100%, 40%);">+           =
           | LANDLOCK_ACCESS_FS_MAKE_SYM;</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+#ifdef LANDLOCK_ACCESS_FS_REFER</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    if (abi &gt;=3D 2)</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+        access |=3D LANDLOCK_ACCESS_FS_REFER;</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+#ifdef LANDLOCK_ACCESS_FS_TRUNCATE</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    if (abi &gt;=3D 3)</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+        access |=3D LANDLOCK_ACCESS_FS_TRUNCATE;<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+#ifdef LANDLOCK_ACCESS_FS_IOCTL_DEV</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    if (abi &gt;=3D 5)</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        access |=3D LANDLOCK_ACCESS_FS_IO=
CTL_DEV;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    return access;</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/=
** Rights that Landlock accepts on a rule for a non-directory */</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+static uint64_t</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+landlock_file_rights(void)</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    uint64_t access =3D LANDLOCK_ACCESS_FS_EX=
ECUTE | LANDLOCK_ACCESS_FS_WRITE_FILE</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+                      | LANDLOCK_ACCESS_FS_READ_FILE;</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+#ifdef LANDLOCK_ACCESS_=
FS_TRUNCATE</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    acce=
ss |=3D LANDLOCK_ACCESS_FS_TRUNCATE;</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+#endif</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+#ifdef LANDLOCK_ACCESS_FS_IOCTL_DEV</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    access |=3D LANDLOCK_ACCESS_FS_IOCTL_DEV;</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    return access;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+sta=
tic uint64_t</span><br><span style=3D"color: hsl(120, 100%, 40%);">+landloc=
k_truncate(void)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+#ifdef LANDLOCK_ACCES=
S_FS_TRUNCATE</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    re=
turn LANDLOCK_ACCESS_FS_TRUNCATE;</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+#else</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    return 0;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#endif=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+/** Map abstract sandbox flags to Landlock filesystem ri=
ghts */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static uint6=
4_t</span><br><span style=3D"color: hsl(120, 100%, 40%);">+landlock_rights(=
unsigned int flags)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    uint64_t acces=
s =3D 0;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    if (flags &amp; SANDBOX_RE=
AD)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+        access |=3D LANDLOCK_A=
CCESS_FS_READ_FILE | LANDLOCK_ACCESS_FS_READ_DIR;</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    if (flags &amp; SANDBOX_WRITE)</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+        access |=3D LANDLOCK_ACCESS_FS_WRITE_FILE | landlo=
ck_truncate();</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (flags &amp;=
 SANDBOX_CREATE)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        access |=
=3D LANDLOCK_ACCESS_FS_READ_FILE | LANDLOCK_ACCESS_FS_READ_DIR</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+                  | LANDLOCK_ACC=
ESS_FS_WRITE_FILE | landlock_truncate()</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+                  | LANDLOCK_ACCESS_FS_MAKE_REG | LANDL=
OCK_ACCESS_FS_REMOVE_FILE;</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if =
(flags &amp; SANDBOX_DEVICE)</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
   access |=3D LANDLOCK_ACCESS_FS_READ_FILE | LANDLOCK_ACCESS_FS_WRITE_FILE=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+                  |=
 landlock_truncate();</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+#ifdef LANDLOCK_ACCESS_FS_IOCTL_DEV</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+        access |=3D LANDLOCK_ACCESS_FS_IOCTL_DEV;</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    return access;</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/**</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+ * For a file that may be replace=
d by rename, return the directory that</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+ * holds the real file (after resolving symbolic links),=
 unless that is</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * /=
 or /etc; otherwise return \c path=2E</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+ */</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+static const char *</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+replaceable_target(const char *path, char *buf, size_t size)</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    char real[PATH_MAX];</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    if (!realpath(path, real))</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+        return path;</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    char *slash =3D strrchr(real, &#39;/&#39;);</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    if (!slash || slash =3D=3D re=
al)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+        return path;</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    *slash =3D &#39;\0&#39;;</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    size_t len =3D strlen(real);=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (streq(real,=
 &quot;/etc&quot;) || len &gt;=3D size)</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+        return path;</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    mem=
cpy(buf, real, len + 1);</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    return buf;</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+/**</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+ * Open \c path with O_PATH and stat it=2E  Return t=
he descriptor, or -1</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+ * after logging why the path is skipped=2E</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+ */</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+static int</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
open_rule_path(const char *path, struct stat *st)</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    int fd =3D open(path, O_PATH | O_CLOEXEC);</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    if (fd &lt; 0)</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+        msg(D_LOW, &quot;Sandbox: skipping &#39;%s&=
#39;: %s&quot;, path, strerror(errno));</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+        return -1;</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    if (fstat(fd, st) !=3D 0)</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+        msg(D_LOW, &quot;Sandbox: skipping &#39;%s&#39;: %s&quot;, path, s=
trerror(errno));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
     close(fd);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
    return -1;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    return fd;</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+/** Add one rule to the ruleset, return true if it was added=
 */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static bool</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+landlock_add_path(int ru=
leset_fd, const struct sandbox_rule *rule, uint64_t handled)</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    char dirbuf[PATH_MAX];</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    const char *path =3D rule-&gt;path;</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct stat st;</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    int fd =3D open_rule_path(path, &amp;st)=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (fd &lt; 0)=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+        return false;</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    /* only files can be replaced; a directory rule already cove=
rs new files */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
if ((rule-&gt;flags &amp; SANDBOX_REPLACEABLE) &amp;&amp; !S_ISDIR(st=2Est_=
mode))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+        const char *dir =3D=
 replaceable_target(path, dirbuf, sizeof(dirbuf));</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+        if (dir !=3D path)</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+            close(fd);</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+            path =3D dir;</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+            fd =3D open_rule_path(path=
, &amp;st);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
    if (fd &lt; 0)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
           {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
         return false;</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+            }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
     }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    struct landlock_path_beneath_attr attr =3D=
 {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =2Eallowe=
d_access =3D landlock_rights(rule-&gt;flags) &amp; handled,</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+        =2Eparent_fd =3D fd,</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    };</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    if (!S_ISDIR(st=2Est_mode))</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        attr=2Eallowed_access &amp;=3D la=
ndlock_file_rights();</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    bool added =3D false;</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (attr=2Eallowed_ac=
cess =3D=3D 0)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        msg(D_LOW, =
&quot;Sandbox: skipping &#39;%s&#39;: no applicable access rights&quot;, pa=
th);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    else if (landlock_add_rul=
e(ruleset_fd, LANDLOCK_RULE_PATH_BENEATH, &amp;attr, 0) !=3D 0)</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+        msg(D_LOW, &quot;Sandbox: skipping &#=
39;%s&#39;: adding Landlock rule failed: %s&quot;, path,</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+            strerror(errno));</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    else</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+        msg(D_LOW, &quot;Sandbox: allowing &#39;%s&#39; (flags 0x%=
x)&quot;, path, rule-&gt;flags);</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+        added =3D true;</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    close(fd);</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    return added;</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+int</span><br><span style=3D"color: hsl(120, 100%, 40%);">+s=
andbox_landlock_restrict(const struct sandbox_rules *rules, msglvl_t msglev=
el)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    int abi =3D landlock_create_ru=
leset(NULL, 0, LANDLOCK_CREATE_RULESET_VERSION);</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    if (abi &lt; 0)</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+        msg(msglevel, &quot;Sandbox: Landlock is not availab=
le in the running kernel (%s)=2E &quot;</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+                      &quot;It needs Linux 5=2E13 or la=
ter with Landlock enabled, &quot;</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+                      &quot;see the lsm=3D kernel parameter=
=2E&quot;,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+         =
   strerror(errno));</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+        return -1;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    const uint64_t handled =3D la=
ndlock_handled_fs(abi);</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    struct landlock_ruleset_attr ruleset_attr =3D {</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+        =2Ehandled_access_fs =3D handle=
d,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    };</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    int ruleset_fd =3D landlock_create_ruleset(&a=
mp;ruleset_attr, sizeof(ruleset_attr), 0);</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    if (ruleset_fd &lt; 0)</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+        msg(msglevel, &quot;Sandbox: creating Landlock rule=
set failed: %s&quot;, strerror(errno));</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+        return -1;</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    size_t add=
ed =3D 0;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    for (s=
ize_t i =3D 0; i &lt; rules-&gt;len; ++i)</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+        if (landlock_add_path(ruleset_fd, &amp;rules-&gt;rules[i], =
handled))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        {<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+            added++;=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    /* required for an unprivileged process; also stops any =
child from</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     * re=
gaining privileges through setuid binaries */</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    if (prctl(PR_SET_NO_NEW_PRIVS, 1, 0, 0, 0) !=
=3D 0)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+        msg(msglevel, &quot=
;Sandbox: prctl(PR_SET_NO_NEW_PRIVS) failed: %s&quot;, strerror(errno));</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+        close(ruleset_=
fd);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        return =
-1;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    if (landlock_restrict_self(ruleset_fd, 0) !=
=3D 0)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+        msg(msglevel, &quot=
;Sandbox: applying Landlock ruleset failed: %s&quot;, strerror(errno));</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+        close(ruleset_f=
d);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        return -=
1;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    close(ruleset_fd);</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    msg(D_LOW, &quot;Sandbox: %zu of %zu Landlo=
ck rules added&quot;, added, rules-&gt;len);</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    return abi;</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#else  /* ifdef =
HAVE_LANDLOCK */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+int</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+sandbox_landlock_restrict(const struct=
 sandbox_rules *rules, msglvl_t msglevel)</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    (void)rules;</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    msg(msglevel, &quot;Sandbox: Landlock is not supported by this build o=
f OpenVPN&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  return -1;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+#endif /* ifdef HAVE_LANDLOCK */</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+void</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+sandbox_apply(const struct options *o)</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    if (o-&gt;sandbox =3D=3D SANDBOX_NONE)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+        return;</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct gc_are=
na gc =3D gc_new();</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    struct sandbox_rules rules =3D { 0 };</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    sandbox_build_rules(o, &amp;rules, &amp;gc);</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    switch (o-&gt;sandbox)</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+        case SANDBOX_LANDLOCK:</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+            int abi =3D sandbox_landlock_restri=
ct(&amp;rules, M_FATAL);</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+            msg(M_INFO, &quot;Sandbox: Landlock (ABI v%d) applied, fil=
esystem access is &quot;</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+                        &quot;now limited to the files OpenVPN needs&q=
uot;,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+              =
  abi);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            =
break;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        default:</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+            msg(M_FATAL, &quot;Sandbox: &#39=
;%s&#39; is not supported by this build of OpenVPN&quot;,</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+                sandbox_type_name(o-&=
gt;sandbox));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
      break;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    gc_free(&amp;gc);</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+}</span><br><span>diff --git a/src/ope=
nvpn/sandbox=2Eh b/src/openvpn/sandbox=2Eh</span><br><span>new file mode 10=
0644</span><br><span>index 0000000=2E=2E4be6de0</span><br><span>--- /dev/nu=
ll</span><br><span>+++ b/src/openvpn/sandbox=2Eh</span><br><span>@@ -0,0 +1=
,149 @@</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/*</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+ *  OpenVPN -- An application=
 to securely tunnel IP networks</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+ *             over a single TCP/UDP port, with support for SSL=
/TLS-based</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *       =
      session authentication and key exchange,</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+ *             packet encryption, packet authent=
ication, and</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *     =
        packet compression=2E</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+ *</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  Cop=
yright (C) 2026 Robson Pereira &lt;robsonapwork@gmail=2Ecom&gt;</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+ *  This program is free software; you can redis=
tribute it and/or modify</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+ *  it under the terms of the GNU General Public License version 2</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  as published by the=
 Free Software Foundation=2E</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+ *</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  This=
 program is distributed in the hope that it will be useful,</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+ *  but WITHOUT ANY WARRANTY; witho=
ut even the implied warranty of</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+ *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE=2E  See=
 the</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  GNU General=
 Public License for more details=2E</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+ *</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
*  You should have received a copy of the GNU General Public License along<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  with this progra=
m; if not, see &lt;https://www=2Egnu=2Eorg/licenses/&gt;=2E</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+ */</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+/**</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * @file</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+ * Optional process sa=
ndbox (\c --sandbox), applied once after initialization=2E</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+ * The sandbox is split into two layers:</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+ *  - A platform independent list of filesystem r=
ules (path + abstract</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+ *    access flags) that is derived from the options in use=2E  This is w=
hat</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *    OpenVPN ma=
y still need to touch after initialization, e=2Eg=2E to reload</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+ *    a CRL, re-read keys on SIG=
USR1 or rewrite the status file=2E</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+ *</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *=
  - A backend that turns this list into an OS specific restriction=2E  The<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *    only backend s=
o far is Landlock on Linux; others (e=2Eg=2E macOS) can be</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+ *    added as further values of enu=
m sandbox_type without new options=2E</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+ */</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#ifndef SANDBOX_H=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#define SANDBOX_H</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+#include &lt;stdbool=2Eh&gt;</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+#include &quot;error=2Eh&quot;</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+struct options;</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+struct gc_arena;</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/** Sandb=
ox backends selectable with --sandbox */</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+enum sandbox_type</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    SANDBOX_NONE =3D 0,</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    SANDBOX_LANDLOCK,</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+};</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+/* Abstract access flags of a=
 sandbox rule */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+/** Read the file, or =
read all files and list all directories below it */</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+#define SANDBOX_READ        (1u &lt;&lt; =
0)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/** Write to (and=
 truncate) the file, or any existing file below it */</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+#define SANDBOX_WRITE       (1u &lt;&lt; =
1)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/** Create, write=
 and remove regular files below this directory */</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+#define SANDBOX_CREATE      (1u &lt;&lt; 2)</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+/** Read, write and i=
octl() on this device node */</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+#define SANDBOX_DEVICE      (1u &lt;&lt; 3)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+/**</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+ * The file may be replaced by a new one (rename) rather =
than rewritten in</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *=
 place, e=2Eg=2E a renewed CRL, a configuration file saved by an editor, or=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * /etc/resolv=2Eco=
nf managed by systemd-resolved=2E  Landlock rules are bound</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+ * to inodes, so a rule for the fil=
e itself would not cover its successor=2E</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+ * Grant the access to the directory holding the real=
 file instead, unless</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+ * that directory is / or /etc=2E  Has no effect on directories=2E</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+ */</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+#define SANDBOX_REPLACEABLE (1u &lt;&lt; =
4)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+/** One path the sandboxed process m=
ay still access */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+s=
truct sandbox_rule</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    const char *pat=
h;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    unsigned int =
flags;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+};</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+/** A growable list of sandbox rules, allocated f=
rom a gc_arena */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+st=
ruct sandbox_rules</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct sandbox_=
rule *rules;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    siz=
e_t len;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    size_t =
capacity;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+};</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+/**</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+ * Parse the argument of --sandbox=2E</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+ * @param name  the backend name given by the user</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+ * @param type  set to the mat=
ching backend on success</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+ * @return      true if \c name is a backend known to OpenVPN, even if=
 it is</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *           =
   not available in this build (see sandbox_type_supported())</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+ */</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+bool sandbox_parse_type(const char *name, enum sa=
ndbox_type *type);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+/** Return the --san=
dbox argument for a backend, for logging */</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+const char *sandbox_type_name(enum sandbox_type typ=
e);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+/** Return whether this build can a=
pply the given backend */</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+bool sandbox_type_supported(enum sandbox_type type);</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+/**</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+ * Build the list of filesystem rules needed after initialization for t=
he</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * given options:=
 files OpenVPN re-reads or rewrites, plus the system files</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+ * needed for name resolution, time =
zones and device nodes=2E</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+ *</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * Inline f=
iles and unset options are skipped=2E  Paths are not checked for</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+ * existence here; missing pat=
hs are skipped when the sandbox is applied=2E</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+ * @param o      the options in use</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+ * @param rules  the list to append to</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+ * @param gc     arena used for=
 the list</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ */</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+void sandbox_build_rules(c=
onst struct options *o, struct sandbox_rules *rules,</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+                         struct gc_arena =
*gc);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+/**</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+ * Append a rule to a rule list=2E  NULL paths ar=
e ignored=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ */</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+void sandbox_rules_add(=
struct sandbox_rules *rules, const char *path, unsigned int flags,</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+                       struc=
t gc_arena *gc);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+/**</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+ * Restrict the calling process with t=
he Landlock backend so that only the</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+ * given rules apply=2E  This is irreversible and inherite=
d by child processes=2E</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+ *</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * @param rul=
es     the rules to allow</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+ * @param msglevel  message level used for failures</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+ * @return          the Landlock ABI =
version used (&gt;=3D 1) on success, or</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+ *                  -1 on failure, after logging at \c =
msglevel</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ */</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+int sandbox_landlock_restri=
ct(const struct sandbox_rules *rules, msglvl_t msglevel);</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+/**</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+ * Apply the sandbox selected with --sandbox, if any=2E  Called once, af=
ter</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * the user/grou=
p drop, chroot and SELinux context switch=2E  Any failure is</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+ * fatal: the user explicitly aske=
d for the sandbox, so OpenVPN must not</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+ * continue without it=2E</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+ * @param o  the options in use</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+ */</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+void sandbox_apply(const struct options *o);</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+#endif /* SANDBOX_H */</span><br><span>diff --git a/tests/unit_te=
sts/openvpn/Makefile=2Eam b/tests/unit_tests/openvpn/Makefile=2Eam</span><b=
r><span>index de498d2=2E=2Edb17f25 100644</span><br><span>--- a/tests/unit_=
tests/openvpn/Makefile=2Eam</span><br><span>+++ b/tests/unit_tests/openvpn/=
Makefile=2Eam</span><br><span>@@ -19,6 +19,7 @@</span><br><span> 	pkt_testd=
river \</span><br><span> 	provider_testdriver \</span><br><span> 	push_upda=
te_msg_testdriver \</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
	sandbox_testdriver \</span><br><span> 	socket_testdriver \</span><br><span=
> 	ssl_testdriver \</span><br><span> 	user_pass_testdriver</span><br><span>=
@@ -398,6 +399,19 @@</span><br><span> 	$(top_srcdir)/src/openvpn/platform=
=2Ec \</span><br><span> 	$(top_srcdir)/src/openvpn/mbuf=2Ec</span><br><span=
> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+sandbox_testdrive=
r_CFLAGS  =3D \</span><br><span style=3D"color: hsl(120, 100%, 40%);">+	-I$=
(top_srcdir)/include -I$(top_srcdir)/src/compat -I$(top_srcdir)/src/openvpn=
 \</span><br><span style=3D"color: hsl(120, 100%, 40%);">+	@TEST_CFLAGS@</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+sandbox_testdriver_LDF=
LAGS =3D @TEST_LDFLAGS@</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+sandbox_testdriver_SOURCES =3D test_sandbox=2Ec \</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+	mock_msg=2Ec test_common=2Eh \</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+	mock_get_random=2Ec \</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+	$(top_srcdir)/src/compat/=
compat-strlcpy=2Ec \</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+	$(top_srcdir)/src/openvpn/buffer=2Ec \</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+	$(top_srcdir)/src/openvpn/platform=2Ec \</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+	$(top_srcdir)/src/openvpn/win32=
-util=2Ec \</span><br><span style=3D"color: hsl(120, 100%, 40%);">+	$(top_s=
rcdir)/src/openvpn/sandbox=2Ec</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+</span><br><span> misc_testdriver_CFLAGS  =3D \</span><br><span>=
 	-I$(top_srcdir)/include -I$(top_srcdir)/src/compat -I$(top_srcdir)/src/op=
envpn \</span><br><span> 	-DSOURCEDIR=3D\&quot;$(top_srcdir)\&quot; @TEST_C=
FLAGS@</span><br><span>diff --git a/tests/unit_tests/openvpn/test_sandbox=
=2Ec b/tests/unit_tests/openvpn/test_sandbox=2Ec</span><br><span>new file m=
ode 100644</span><br><span>index 0000000=2E=2E1a5639e</span><br><span>--- /=
dev/null</span><br><span>+++ b/tests/unit_tests/openvpn/test_sandbox=2Ec</s=
pan><br><span>@@ -0,0 +1,432 @@</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+/*</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  O=
penVPN -- An application to securely tunnel IP networks</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+ *             over a single UDP port, =
with support for SSL/TLS-based</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+ *             session authentication and key exchange,</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+ *             packet encryp=
tion, packet authentication, and</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+ *             packet compression=2E</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+ *  Copyright (C) 2026 Robson Pereira &lt;robsonapwork@gmail=
=2Ecom&gt;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+ *  This program is free s=
oftware; you can redistribute it and/or modify</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+ *  it under the terms of the GNU General Public=
 License version 2</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
*  as published by the Free Software Foundation=2E</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+ *  This program is distributed in the hope that it will be u=
seful,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  but WITHO=
UT ANY WARRANTY; without even the implied warranty of</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+ *  MERCHANTABILITY or FITNESS FOR A PART=
ICULAR PURPOSE=2E  See the</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+ *  GNU General Public License for more details=2E</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+ *  You should have received a copy of the GNU General=
 Public License along</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+ *  with this program; if not, see &lt;https://www=2Egnu=2Eorg/licenses/&=
gt;=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ */</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+#ifdef HAVE_CONFIG_H</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+#include &quot;config=2Eh&quot;</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+#include &quot;syshead=2Eh&quot;</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+#include &lt;stdio=2Eh&gt;</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+#include &lt;stdlib=2Eh&gt;</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+#include &lt;stdarg=2Eh&gt;</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+#include &lt;string=2Eh&gt;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+#include &lt;setjmp=2Eh&gt;</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+#include &lt;cmocka=2Eh&gt;</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+#include &quot;options=2Eh&quot;</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+#include &quot;sandbox=2Eh&quot=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#include &quot;tes=
t_common=2Eh&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+#ifndef _WIN32</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+#include &lt;sys/wait=2Eh=
&gt;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#endif</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+/* files named by options are readable and may =
be replaced by rename */</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+#define OPTION_READ (SANDBOX_READ | SANDBOX_REPLACEABLE)</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+/* Return the flags of the first rule for path, or -=
1 if there is none */</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+static int</span><br><span style=3D"color: hsl(120, 100%, 40%);">+rule_fl=
ags(const struct sandbox_rules *rules, const char *path)</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    for (size_t i =3D 0; i &lt; rules-&gt;len; ++i)</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+        if (streq(rules-&gt;rules[i]=
=2Epath, path))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            re=
turn (int)rules-&gt;rules[i]=2Eflags;</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+        }</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    re=
turn -1;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+static void</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+test_parse_type(void **state)</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    enum sandbox_type type =3D SANDBOX_NONE;</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    assert_true(sandbox_parse_type(&quot;landlock&quot;, &=
amp;type));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    asse=
rt_int_equal(type, SANDBOX_LANDLOCK);</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    assert_string_equal(sandbox_type_name(type), &quot;la=
ndlock&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    type =3D SANDBOX_NON=
E;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_false(=
sandbox_parse_type(&quot;Landlock&quot;, &amp;type));</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    assert_false(sandbox_parse_type(&quot=
;seccomp&quot;, &amp;type));</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    assert_false(sandbox_parse_type(&quot;&quot;, &amp;type));</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(ty=
pe, SANDBOX_NONE);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_true(sand=
box_type_supported(SANDBOX_NONE));</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+#if defined(TARGET_LINUX) &amp;&amp; defined(HAVE_LINUX_LAND=
LOCK_H)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_t=
rue(sandbox_type_supported(SANDBOX_LANDLOCK));</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+#else</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    assert_false(sandbox_type_supported(SANDBOX_LANDLOCK));</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+static void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+test_=
rules_add_grows(void **state)</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    stru=
ct gc_arena gc =3D gc_new();</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    struct sandbox_rules rules =3D { 0 };</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    char names[100][16];</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    for (int i =3D 0; i &lt; 100; ++i)</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+        snprintf(names[i], sizeof(names[i]), &quot;/p=
ath/%d&quot;, i);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
      sandbox_rules_add(&amp;rules, names[i], (unsigned int)i, &amp;gc);</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    /* NULL paths are ignored */</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    sandbox_rules_add(&=
amp;rules, NULL, SANDBOX_READ, &amp;gc);</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    assert_int_equal(rules=2Elen, 100);</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    for (int i =3D 0; i &lt; 100; ++i)</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+        assert_string_equal(rules=2Erules[i]=2Ep=
ath, names[i]);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
    assert_int_equal(rules=2Erules[i]=2Eflags, i);</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    gc_free(&amp;gc);</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static void</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+test_build_rules_from_opti=
ons(void **state)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct gc_arena =
gc =3D gc_new();</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 struct options o;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   struct connection_entry ce1, ce2;</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    struct connection_entry *entries[2] =3D { &amp;ce1, &a=
mp;ce2 };</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct=
 connection_list list =3D { =2Ecapacity =3D 2, =2Elen =3D 2, =2Earray =3D e=
ntries };</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct=
 http_proxy_options hpo;</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    struct sandbox_rules rules =3D { 0 };</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    CLEAR(o);</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    CLEAR(ce1);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  CLEAR(ce2);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    CL=
EAR(hpo);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    o=2Econfig =3D &quot;/etc=
/openvpn/server=2Econf&quot;;</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    o=2Eca_file =3D &quot;/etc/openvpn/ca=2Ecrt&quot;;</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    o=2Ecert_file =3D &quot;/e=
tc/openvpn/server=2Ecrt&quot;;</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    o=2Epriv_key_file =3D &quot;-----BEGIN PRIVATE KEY-----&quot=
;;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    o=2Epriv_key_=
file_inline =3D true;</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    o=2Ecrl_file =3D &quot;/etc/openvpn/crl=2Epem&quot;;</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    o=2Eauth_user_pass_file =3D &quo=
t;stdin&quot;;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    o=
=2Estatus_file =3D &quot;/run/openvpn/status=2Elog&quot;;</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    o=2Eifconfig_pool_persist_filenam=
e =3D &quot;/var/lib/openvpn/ipp=2Etxt&quot;;</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    o=2Eclient_config_dir =3D &quot;/etc/openvpn/=
ccd&quot;;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    o=2Et=
mp_dir =3D &quot;/run/openvpn/tmp&quot;;</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    ce1=2Etls_crypt_file =3D &quot;/etc/openvpn/tc=2Ekey&quot;;</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    ce2=2Etls_auth_file =3D &=
quot;inline tls-auth key&quot;;</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    ce2=2Etls_auth_file_inline =3D true;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    ce2=2Ehttp_proxy_options =3D &amp;hpo=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    hpo=2Eauth_fil=
e =3D &quot;/etc/openvpn/proxy-auth&quot;;</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    hpo=2Eauth_file_up =3D &quot;user\npass&quot;;</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    hpo=2Einline_cred=
s =3D true;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    ce2=
=2Esocks_proxy_authfile =3D &quot;/etc/openvpn/socks-auth&quot;;</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    o=2Econnection_list =3D &a=
mp;list;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    sandbox_build_rules(&amp;o=
, &amp;rules, &amp;gc);</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_=
equal(rule_flags(&amp;rules, &quot;/etc/openvpn/server=2Econf&quot;), OPTIO=
N_READ);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_=
int_equal(rule_flags(&amp;rules, &quot;/etc/openvpn/ca=2Ecrt&quot;), OPTION=
_READ);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_i=
nt_equal(rule_flags(&amp;rules, &quot;/etc/openvpn/server=2Ecrt&quot;), OPT=
ION_READ);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    asser=
t_int_equal(rule_flags(&amp;rules, &quot;/etc/openvpn/crl=2Epem&quot;), OPT=
ION_READ);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    asser=
t_int_equal(rule_flags(&amp;rules, &quot;/etc/openvpn/ccd&quot;), OPTION_RE=
AD);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_=
equal(rule_flags(&amp;rules, &quot;/etc/openvpn/tc=2Ekey&quot;), OPTION_REA=
D);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_e=
qual(rule_flags(&amp;rules, &quot;/etc/openvpn/proxy-auth&quot;), OPTION_RE=
AD);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_=
equal(rule_flags(&amp;rules, &quot;/etc/openvpn/socks-auth&quot;), OPTION_R=
EAD);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int=
_equal(rule_flags(&amp;rules, &quot;/run/openvpn/status=2Elog&quot;),</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+                     SAND=
BOX_READ | SANDBOX_WRITE);</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    assert_int_equal(rule_flags(&amp;rules, &quot;/var/lib/openvpn/i=
pp=2Etxt&quot;),</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
                  SANDBOX_READ | SANDBOX_WRITE);</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    assert_int_equal(rule_flags(&amp;rules, &q=
uot;/run/openvpn/tmp&quot;), SANDBOX_CREATE);</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    /* inline material and stdin are never re-read, so never allowed=
 */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_e=
qual(rule_flags(&amp;rules, &quot;-----BEGIN PRIVATE KEY-----&quot;), -1);<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal=
(rule_flags(&amp;rules, &quot;inline tls-auth key&quot;), -1);</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(rule_flags(=
&amp;rules, &quot;user\npass&quot;), -1);</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    assert_int_equal(rule_flags(&amp;rules, &quot;std=
in&quot;), -1);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    for (size_t i =3D 0=
; i &lt; rules=2Elen; ++i)</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
 assert_non_null(rules=2Erules[i]=2Epath);</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#ifdef TAR=
GET_LINUX</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert=
_int_equal(rule_flags(&amp;rules, &quot;/etc/resolv=2Econf&quot;),</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+                     SANDBOX=
_READ | SANDBOX_REPLACEABLE);</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    assert_int_equal(rule_flags(&amp;rules, &quot;/dev/net/tun&qu=
ot;), SANDBOX_DEVICE);</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    /* the controlling terminal must never be writable (TIOCSTI) */</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(rul=
e_flags(&amp;rules, &quot;/dev/tty&quot;), -1);</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+#endif</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
gc_free(&amp;gc);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+/* Without a connection list, the singl=
e connection entry is used */</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+static void</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+test_build_rules_single_entry(void **state)</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    struct gc_arena gc =3D gc_new();</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    struct options o;</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    struct sandbox_rules rules =3D { 0 };</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    CLEAR(o);</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    o=2Ece=2Etls_crypt_v2_file =3D &quot;/etc/openv=
pn/client-tc2=2Ekey&quot;;</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    sandbox_build_rules(&amp;o, &amp;rules, &amp;gc);</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    assert_int_equal(rule_flags(&amp;rules, &quot;/et=
c/openvpn/client-tc2=2Ekey&quot;), OPTION_READ);</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    gc_free(&amp;gc);</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#if de=
fined(TARGET_LINUX) &amp;&amp; defined(HAVE_LINUX_LANDLOCK_H)</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+#define CHILD_SKIP 77</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+static char tmpdir[64];</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static vo=
id</span><br><span style=3D"color: hsl(120, 100%, 40%);">+make_path(char *b=
uf, size_t size, const char *name)</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 snprintf(buf, size, &quot;%s/%s&quot;, tmpdir, name);</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+st=
atic void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+write_file=
(const char *path, const char *content)</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    FILE *fp =3D fopen(path, &quot;w&quot;);</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    assert_non_null(fp);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(fputs(content, fp) &=
gt;=3D 0, 1);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    as=
sert_int_equal(fclose(fp), 0);</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+/* Return 0 if open succee=
ds, otherwise errno */</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+static int</span><br><span style=3D"color: hsl(120, 100%, 40%);">+try_op=
en(const char *path, int flags)</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    in=
t fd =3D open(path, flags, 0600);</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    if (fd &lt; 0)</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
       return errno;</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    close(fd)=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    return 0;</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+#define CHILD_CHECK(cond)                                   =
                         \</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    do                                                              =
                 \</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   {                                                                       =
         \</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        i=
f (!(cond))                                                                =
 \</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        {        =
                                                                    \</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+            fprintf(stder=
r, &quot;child check failed at line %d: %s\n&quot;, __LINE__, #cond); \</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+            _exit(1);  =
                                                              \</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+        }                      =
                                                      \</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    } while (0)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+/*</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *=
 Runs in a forked child: restrict to the test rules, then check that</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+ * exactly the allowed acc=
ess works=2E  The parent replaces a file between</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+ * the two pipe handshakes to exercise SANDBOX=
_REPLACEABLE=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ */<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+static void</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+landlock_child(int to_parent=
, int from_parent)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct gc_arena=
 gc =3D gc_new();</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  struct sandbox_rules rules =3D { 0 };</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    char allowed[128], denied[128], rwdir[128], newfile=
[128], outside[128], status[128];</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    char link[128], realfile[128], conf[128];</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    char c =3D &#39;x&#39;;</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    make_path(allowed, sizeof(allowed), &quot;=
allowed=2Etxt&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    make_path(denied, sizeof(denied), &quot;denied=2Etxt&quot;);</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    make_path(rwdir, sizeof(=
rwdir), &quot;rw&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    make_path(newfile, sizeof(newfile), &quot;rw/new=2Etxt&quot;);</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    make_path(outside, =
sizeof(outside), &quot;outside=2Etxt&quot;);</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    make_path(status, sizeof(status), &quot;status=
=2Etxt&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    m=
ake_path(link, sizeof(link), &quot;link=2Econf&quot;);</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    make_path(realfile, sizeof(realfile)=
, &quot;real/resolv=2Econf&quot;);</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    make_path(conf, sizeof(conf), &quot;conf/server=2Econf&q=
uot;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    sandbox_rules_add(&amp;rules=
, allowed, SANDBOX_READ, &amp;gc);</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    sandbox_rules_add(&amp;rules, conf, OPTION_READ, &amp;gc=
);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    sandbox_rules=
_add(&amp;rules, status, SANDBOX_READ | SANDBOX_WRITE, &amp;gc);</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    sandbox_rules_add(&amp;rul=
es, rwdir, SANDBOX_CREATE, &amp;gc);</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    sandbox_rules_add(&amp;rules, link, SANDBOX_READ | SAN=
DBOX_REPLACEABLE, &amp;gc);</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    sandbox_rules_add(&amp;rules, &quot;/nonexistent/path/is/skippe=
d&quot;, SANDBOX_READ, &amp;gc);</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if=
 (sandbox_landlock_restrict(&amp;rules, M_WARN) &lt; 0)</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+        _exit(CHILD_SKIP);</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
/* read-only file: read yes, write no */</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    CHILD_CHECK(try_open(allowed, O_RDONLY) =3D=3D 0);=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    CHILD_CHECK(try=
_open(allowed, O_WRONLY) =3D=3D EACCES);</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    /* status-like file: read, write and truncate */</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    CHILD_CHECK(try_open(status, O_RDWR =
| O_TRUNC) =3D=3D 0);</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* anything n=
ot listed is denied, including creating new files */</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    CHILD_CHECK(try_open(denied, O_RDONLY=
) =3D=3D EACCES);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  CHILD_CHECK(try_open(outside, O_WRONLY | O_CREAT) =3D=3D EACCES);</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    CHILD_CHECK(try_open(&q=
uot;/etc/passwd&quot;, O_RDONLY) =3D=3D EACCES);</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    /* create and remove files in a SANDBOX_CREATE directory */</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    CHILD_CHECK(try_o=
pen(newfile, O_WRONLY | O_CREAT) =3D=3D 0);</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    CHILD_CHECK(unlink(newfile) =3D=3D 0);</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    CHILD_CHECK(mkdir(newfil=
e, 0700) !=3D 0 &amp;&amp; errno =3D=3D EACCES);</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    /* executing anything is denied; if the exec did succeed, the=
 shell</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     * exits =
with 3 and the parent sees the failure */</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    execl(&quot;/bin/sh&quot;, &quot;sh&quot;, &quot;=
-c&quot;, &quot;exit 3&quot;, (char *)NULL);</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    CHILD_CHECK(errno =3D=3D EACCES);</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    /* replaceable files (a symlink to a file, and =
a plain file) stay</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
    * readable, but not writable, after being replaced by rename */</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    CHILD_CHECK(try_open(li=
nk, O_RDONLY) =3D=3D 0);</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    CHILD_CHECK(try_open(conf, O_RDONLY) =3D=3D 0);</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    CHILD_CHECK(write(to_parent, &amp;=
c, 1) =3D=3D 1);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 CHILD_CHECK(read(from_parent, &amp;c, 1) =3D=3D 1);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    CHILD_CHECK(try_open(link, O_RDONLY) =
=3D=3D 0);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    CHILD=
_CHECK(try_open(realfile, O_WRONLY) =3D=3D EACCES);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    CHILD_CHECK(try_open(conf, O_RDONLY) =
=3D=3D 0);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    CHILD=
_CHECK(try_open(conf, O_WRONLY) =3D=3D EACCES);</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    gc_free(&amp;gc);</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    _exit(0);</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+static void</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+test_landlock_enforced(void **state)</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    char path[128], path2[128];</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    int to_parent[2], from_pa=
rent[2];</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    char c;=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    if (!sandbox_type_supported(SANDBO=
X_LANDLOCK))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+        skip();</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    strcpy(tmpdir, &quot;/tmp/ovpn-sandbox-XXXXXX&quot;);<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_non_null(=
mkdtemp(tmpdir));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    make_path(path, s=
izeof(path), &quot;allowed=2Etxt&quot;);</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    write_file(path, &quot;allowed\n&quot;);</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    make_path(path, sizeof(pa=
th), &quot;denied=2Etxt&quot;);</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    write_file(path, &quot;denied\n&quot;);</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    make_path(path, sizeof(path), &quot=
;status=2Etxt&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    write_file(path, &quot;status\n&quot;);</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    make_path(path, sizeof(path), &quot;rw&quot;)=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equ=
al(mkdir(path, 0700), 0);</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    make_path(path, sizeof(path), &quot;real&quot;);</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(mkdir(path, 070=
0), 0);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    make_pat=
h(path, sizeof(path), &quot;real/resolv=2Econf&quot;);</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    write_file(path, &quot;nameserver 19=
2=2E0=2E2=2E1\n&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    make_path(path2, sizeof(path2), &quot;link=2Econf&quot;);</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(symlink(=
path, path2), 0);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  make_path(path, sizeof(path), &quot;conf&quot;);</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    assert_int_equal(mkdir(path, 0700), 0);<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    make_path(path, =
sizeof(path), &quot;conf/server=2Econf&quot;);</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    write_file(path, &quot;verb 3\n&quot;);</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(pipe(to_parent), 0);=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equa=
l(pipe(from_parent), 0);</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    pid_t pid =
=3D fork();</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    asse=
rt_true(pid &gt;=3D 0);</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    if (pid =3D=3D 0)</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
close(to_parent[0]);</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+        close(from_parent[1]);</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+        landlock_child(to_parent[1], from_parent[0]);</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    /* close our copies of the child&#39;s ends, so that a r=
ead returns EOF</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
 * instead of blocking if the child exits early */</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    close(to_parent[1]);</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    close(from_parent[0]);</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    /* replace real/resolv=2Econf with a new inode,=
 like systemd-resolved */</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    int replaced =3D 0;</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    if (read(to_parent[0], &amp;c, 1) =3D=3D 1)</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+        make_path(path, sizeof(path), &quot;real/re=
solv=2Econf=2Enew&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+        write_file(path, &quot;nameserver 192=2E0=2E2=2E2\n&quot;);</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+        make_path(pat=
h2, sizeof(path2), &quot;real/resolv=2Econf&quot;);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        replaced =3D rename(path, path2) =
=3D=3D 0;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+        /* and the config fil=
e, like an editor or sed -i would */</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+        make_path(path, sizeof(path), &quot;conf/server=2E=
conf=2Enew&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
       write_file(path, &quot;verb 4\n&quot;);</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+        make_path(path2, sizeof(path2), &quot;co=
nf/server=2Econf&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+        replaced =3D replaced &amp;&amp; rename(path, path2) =3D=3D 0;=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        assert_int_=
equal(write(from_parent[1], &amp;c, 1), 1);</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    int s=
tatus;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    close(fro=
m_parent[1]);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    as=
sert_int_equal(waitpid(pid, &amp;status, 0), pid);</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    close(to_parent[0]);</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    /* clean up */</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    const char *files[] =3D { &quot;allowed=2Etxt&quot;, &q=
uot;denied=2Etxt&quot;, &quot;status=2Etxt&quot;, &quot;link=2Econf&quot;,<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+                    =
        &quot;real/resolv=2Econf&quot;, &quot;rw/new=2Etxt&quot;, &quot;con=
f/server=2Econf&quot; };</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    for (size_t i =3D 0; i &lt; SIZE(files); ++i)</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+        make_path(path, sizeof(path), files[i]);</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+        unlink(path);</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    make_path(path, sizeof(path), &qu=
ot;real&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
rmdir(path);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    mak=
e_path(path, sizeof(path), &quot;conf&quot;);</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    rmdir(path);</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    make_path(path, sizeof(path), &quot;rw&quot;);</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    rmdir(path);</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    rmdir(tmpdir);</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    assert_true(WIFEXITED(status));</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    if (WEXITSTATUS(status) =
=3D=3D CHILD_SKIP)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        /* kern=
el without Landlock support */</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+        skip();</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    ass=
ert_int_equal(WEXITSTATUS(status), 0);</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    assert_true(replaced);</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+#endif /* if defined(TARGET_LINUX) &amp;&amp; defined(HAVE_LINUX_LA=
NDLOCK_H) */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+const struct CMUnitTest sa=
ndbox_tests[] =3D {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    cmocka_unit_test(test_parse_type),</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    cmocka_unit_test(test_rules_add_grows),</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    cmocka_unit_test(test_build_=
rules_from_options),</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    cmocka_unit_test(test_build_rules_single_entry),</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+#if defined(TARGET_LINUX) &amp;&amp; defi=
ned(HAVE_LINUX_LANDLOCK_H)</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    cmocka_unit_test(test_landlock_enforced),</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+};</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+int</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+main(void)</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    openvpn_unit_test_setup();</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    return cmocka_run_group_tests(sandbox_tests=
, NULL, NULL);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</sp=
an><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/=
openvpn/+/2452?usp=3Demail">change 2452</a>=2E To unsubscribe, or for help =
writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/setti=
ngs?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schem=
a=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http:/=
/schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eo=
penvpn=2Enet/c/openvpn/+/2452?usp=3Demail"/><meta itemprop=3D"name" content=
=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-Message=
Type: newchange </div>
<div style=3D"display:none"> Gerrit-Project: openvpn=
 </div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div styl=
e=3D"display:none"> Gerrit-Change-Id: I58edd336b1e188c82483bb1ae09480c70953=
78c8 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2452 </div>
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
--II1UXPZwII8=--


--===============2163005623105210536==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============2163005623105210536==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============2163005623105210536==--

