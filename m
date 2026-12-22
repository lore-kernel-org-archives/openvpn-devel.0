Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0737606A31A
	for <openvpn-devel@archiver.kernel.org>; Tue, 22 Dec 2026 15:24:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=ZyLWM8+u;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=EyQW2TNG;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=X4YNSSfV;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=KFkiEAha
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=QoSQmRSR6c74aBeiewLiaAvYrDwa+r9rpyBd1JzSjnM=; b=ZyLWM8+u8GpnD8Wnm1LkcJVX5p
	trEigE4Ya1Wt2aXPJxbzCEErEMq4atHfEg3lPOd/HlquQH8uSw46pdxLZrUgBiLfa9I67ZPix0rv1
	OJjdQorX1u47u8Eqw4fzuZbluQH5+hV15Lg+6oLTGd4NbrV8cnNGojm2wS3ScrlksWI8=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xg1j6-000000006On-1XbO;
	Tue, 22 Dec 2026 15:24:32 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xg1j4-000000006Of-0PxI
 for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 15:24:30 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=nWLLjLVToCtZjPK2rFPrhCO56f7K39/457Mwb4TL3bY=; b=EyQW2TNGnr0PPpzxVHrOm06XGd
 hgMNgR1pLTJG+XLaTQCr68EAhZ8kNqxQDmyqyIZuFBZa46y+MGEzxYw32MxQGzhRblP0c5oNgdR6G
 jampiBti7r5tPbQWeMrAGUdfTUu6Fl7DVZQm+a+fbzH+iXzrEByXr//qacTOjS0Q2NaY=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=nWLLjLVToCtZjPK2rFPrhCO56f7K39/457Mwb4TL3bY=; b=X4YNSSfVsYolsLCm2AyEK15B8K
 XOzEcVdhNGJ5vKQ9BWxselpjduMofAw/STwpQ+sW2KnBF6t3ZofHGNcp/WCdrl3EcMymVV9zTqnoT
 2YkcTVNGnd1g6A+IPr5AMhmD/CE7+Q64ImNFC9HIHUlnQGYKSbdLzlsZaJJSSr4AfL84=;
Received: from mail-wr1-f45.google.com ([209.85.221.45])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xg1ir-000000005yH-4AMx for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 15:24:30 +0000
Received: by mail-wr1-f45.google.com with SMTP id
 ffacd0b85a97d-4f10ba7c9beso494615f8f.0
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 22 Dec 2026 07:24:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797953051; x=1798557851; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=nWLLjLVToCtZjPK2rFPrhCO56f7K39/457Mwb4TL3bY=;
 b=KFkiEAha0GhFv2vqzwWhvIHAUZPSEFV3rqoNbVM745kW6IUnSOsv7rKQXhIe55d5Se
 Za8L5E2PZH6IkVBDpOF5afB08S/cAjCaeyeNUFfDeM/WDtUdmfyvgGn20+HUefNjc4vi
 iWmfQUVwHNkXGzyMz0wHNGmHYxSYhlGhCxK8abEw1KmZ5KUj0Va3MILeZLvmMu94mHeh
 Bd2pvUOTatcpt4d/6AEU1i+SNvwpW7Wnk3AvJkh2/pQ/4SmpSJJNqzVZihEPkMFnZnq/
 71l8BpLBtxX3Io93n/GvhFz9VXf+Lbg5k2ExMS0ak25a3KDVRUvHC1cB5HM8E/YZelnc
 G14g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797953051; x=1798557851;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=nWLLjLVToCtZjPK2rFPrhCO56f7K39/457Mwb4TL3bY=;
 b=bR9lqKOtQvspq8NdOT1GkBAQcvTgn5L/lw2ZiEssLSLsUflTH1V/Jq27zH1JoaRuaQ
 AoElv/yDa6jV1tTslgqbLwIxh7szTds+O5Ijiop9wntWIYqT1oUsLJ44rYyYpqbddGJX
 F8rbnHFdV56x0v05DcFgs1o55/3ioyDsd3IHnQNrs6+diw7JCuvZ5M+pKsmHhJ50q2pF
 uHTpRTBHD7cjGm+g58+VIPWyXS8dC1IgH8RAVZiIhmh4xSsKiSsrNctIbWzrKyxx8JG6
 Z527q3uPPlgVYM7X67ydtOOKN6g92TGxGK3nN4qjnwM3kQQNCXsiPEQsTj43ZvbQilhi
 S/Aw==
X-Gm-Message-State: AB4q+uElIoR6JpVGZM9kUd/fB4koO4i2vNqW61E4iLa2ObVC3LZNXo78
 SeprUEzFqo0Cer2YQUU95DETELW4MgzYbEp7d/XTlK601EyVdp63mgufO7CgmmVBnsAYxVSZfBd
 h2Czs8kOLHSYQLw5mdBxFd2WaARS/Ht39Bhd7zCUhzwpTarjKLi/e9N0wYPQZKdxWRmFT9ErlCw
 6Nqhen/g==
X-Gm-Gg: AZFdTZeEgG1GDXtI1SSDRqCLCZOkgfR5KyoirIVGejAbU/nD7+xey+4KaOZFH30CTxe
 +w2Z8T5yE+3bI+YNSluZaV7rG1FH/X977/HCZAlz/NlZKCOpmtuPI/1VTOyJNJObU9AEW73Y0dJ
 aQnt3sz9pvK4qfvrnaa+MC6+3HLQ6O2vte1TLFxUa5DznB9gKrC6A1t/lW8YEiYF+vkdpcJsTLt
 4yYuajtmXrm57CBNesf+otcc5OwubeUbGfpGFykielUfYiNQzdnSc6SoAEbcHxmEUzi8WV5R9RB
 CfVdACiVDhP6snVK9bV0vrsar6B+dBssq+8Q+lHQkpwYh9cTrHzHDVWAhd4MKs7rWrUsrL6bv6m
 tFhdrGnCeaUczjalqottnjuYcYncuznaPYzS9PI2UT7ITCH9ajuN4LtloCrY8CQbA1ddHHNJd3f
 p3BKLpPNEaOGFHNLEsPJop0wzQvaewRMdmKjPdyIBXsNq+DEKKctLcbzlI+wQyCQ9yi74VttmqG
 zX4WEIpQvtWzzrtFAW1uUby0Gh6iJGdD+kP85gRkE33TUv+dNP5zVMfY4UBlu8SQqI/1n6l5ktW
 8dFmLUiTFp1SwAI1kjQtlRxHpWl9VkIEzgVxDiLJuY+HTs3NBgevPg0YB1VHzLAsxR22m31Z0rI
 U+E8/yuEWkcyBofZzlxUvkq/gL/LQY+vtCX6/FzUrfJSdnNLrlE3eiubF7BY710nhYxkgUwZgod
 IKGy30Yq3wQ7X8Il+GQkm5OK1wmqG+TRdQ85CIWMPqqS6KANqV/mK8vx/vq7w=
X-Received: by 2002:a5d:5d11:0:b0:4ef:9d48:1163 with SMTP id
 ffacd0b85a97d-4f00deef711mr4757715f8f.41.1797953050003; 
 Tue, 22 Dec 2026 07:24:10 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eeddd150dasm19856234f8f.2.2026.12.22.07.24.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 07:24:09 -0800 (PST)
X-Google-Original-From: "Frank Lichtenheld (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 22 Dec 2026 15:24:08 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I58edd336b1e188c82483bb1ae09480c7095378c8
X-Gerrit-Change-Number: 2452
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2452?usp=email>
X-Gerrit-Commit: 27bbd447512e4c11b3a5d5788f8f7b701d432177
In-Reply-To: <gerrit.1797855167000.I58edd336b1e188c82483bb1ae09480c7095378c8@gerrit.openvpn.net>
References: <gerrit.1797855167000.I58edd336b1e188c82483bb1ae09480c7095378c8@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3ODU1MTY3MDAwLkk1OGVkZDMzNmIxZTE4OGM4MjQ4M2JiMWFlMDk0ODBjNzA5NTM3OGM4QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <75de4d8416a092864f42314533e55396c378ea98-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xg1ir-000000005yH-4AMx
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
Content-Type: multipart/mixed; boundary="===============1786035119294695402=="
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,
	SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1786035119294695402==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="dRLgF+RLGPQ="; charset=UTF-8

--dRLgF+RLGPQ=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Frank Lichtenheld=2E

H=
ello Arne Schwabe, 

I'd like you to reexamine a change=2E Please visit

  =
  https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2452?usp=3Demail

to look at t=
he new patch set (#2)=2E

The following approvals got outdated and were rem=
oved:
Code-Review-1 by Frank Lichtenheld


Change subject: Add optional Lan=
dlock filesystem sandbox (--sandbox landlock)
=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

Add optional Landlock filesystem sandbox=
 (--sandbox landlock)

Add a new option, --sandbox landlock, that uses Land=
lock (Linux 5=2E13+)
to restrict filesystem access after initialization to =
the files OpenVPN
still needs=2E It is applied once in do_uid_gid_chroot(),=
 after --user,
--group, --chroot and --setcon, so it covers the same window=
 as the
privilege drop and stays in effect across SIGUSR1 and SIGHUP restar=
ts=2E

The allowlist is derived from the options in use: the config file, T=
LS
files, the CRL, credential files, --client-config-dir, the --status and
=
--ifconfig-pool-persist files and --tmp-dir, plus the system files
needed f=
or name resolution, time zones, loading shared libraries and
reopening the =
tun device=2E Everything else becomes inaccessible,
including executing any=
 program=2E Inline files are not included=2E

Files named by options are co=
mmonly replaced by rename (a renewed CRL,
a config file saved by an editor)=
, and Landlock rules are bound to
inodes=2E A rule for the file alone would=
 break CRL reloads after every
renewal and SIGHUP after every config edit, =
so read access is granted
to the directory holding each such file instead, =
except for files that
live directly in / or /etc=2E

Following OpenSSH, the=
 code is split into a rule list with abstract
access flags and a backend th=
at applies it, and the option takes the
backend name, so that other mechani=
sms (e=2Eg=2E on macOS) can be added
later without new options=2E As Landlo=
ck is the only backend so far, the
rule list is only built on Linux=2E Also=
 like OpenSSH's monitor, work that
needs privileges stays outside the sandb=
ox: with --sandbox the existing
dns-updown runner is always used, and it is=
 started before privileges
are dropped, so DNS settings can still be applie=
d and reverted=2E

Restrictions in this first step:

 - --sandbox is refuse=
d together with --script-security 2 or higher and
   with --plugin, as thos=
e would run inside the sandbox with
   no_new_privs set, which breaks setui=
d helpers such as sudo
 - it is refused in --enable-iproute2 builds, which =
execute ip(8)
 - a kernel without Landlock support is a fatal error rather =
than a
   warning, since the user explicitly asked for the sandbox

New uni=
t tests in the test_misc driver cover parsing the --sandbox
argument, build=
ing the rule list from options, and applying a real
Landlock ruleset in a f=
orked child, checking allowed and denied reads,
writes, file creation, exec=
ution, and files replaced by rename=2E The
Landlock part is skipped on kern=
els without Landlock support=2E

Assisted-by: Claude Code:claude-opus-5-5
C=
hange-Id: I58edd336b1e188c82483bb1ae09480c7095378c8
Signed-off-by: Robson P=
ereira <robsonapwork@gmail=2Ecom>
---
M CMakeLists=2Etxt
M Changes=2Emd
M c=
onfig=2Eh=2Ecmake=2Ein
M configure=2Eac
M doc/man-sections/generic-options=
=2Erst
M src/openvpn/Makefile=2Eam
M src/openvpn/dns=2Ec
M src/openvpn/dns=
=2Eh
M src/openvpn/init=2Ec
M src/openvpn/options=2Ec
M src/openvpn/options=
=2Eh
A src/openvpn/sandbox=2Ec
A src/openvpn/sandbox=2Eh
M tests/unit_tests=
/openvpn/Makefile=2Eam
M tests/unit_tests/openvpn/test_misc=2Ec
A tests/uni=
t_tests/openvpn/test_sandbox=2Ec
A tests/unit_tests/openvpn/test_sandbox=2E=
h
17 files changed, 1,389 insertions(+), 3 deletions(-)


  git pull ssh://=
gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/52/2452/2

diff --git a/C=
MakeLists=2Etxt b/CMakeLists=2Etxt
index 97aa81b=2E=2E2f6e354 100644
--- a/=
CMakeLists=2Etxt
+++ b/CMakeLists=2Etxt
@@ -294,6 +294,7 @@
 check_include_=
files("${NETEXTRA};resolv=2Eh" HAVE_RESOLV_H)
 check_include_files(sys/ioct=
l=2Eh HAVE_SYS_IOCTL_H)
 check_include_files(sys/inotify=2Eh HAVE_SYS_INOTI=
FY_H)
+check_include_files(linux/landlock=2Eh HAVE_LINUX_LANDLOCK_H)
 check=
_include_files("${NETEXTRA};sys/uio=2Eh" HAVE_SYS_UIO_H)
 check_include_fil=
es(sys/un=2Eh HAVE_SYS_UN_H)
 check_include_files(sys/wait=2Eh HAVE_SYS_WAI=
T_H)
@@ -601,6 +602,8 @@
     src/openvpn/route=2Eh
     src/openvpn/run_co=
mmand=2Ec
     src/openvpn/run_command=2Eh
+    src/openvpn/sandbox=2Ec
+  =
  src/openvpn/sandbox=2Eh
     src/openvpn/schedule=2Ec
     src/openvpn/sc=
hedule=2Eh
     src/openvpn/session_id=2Ec
@@ -875,9 +878,11 @@
 
     targ=
et_sources(test_misc PRIVATE
         tests/unit_tests/openvpn/mock_get_ran=
dom=2Ec
+        tests/unit_tests/openvpn/test_sandbox=2Ec
         tests/u=
nit_tests/openvpn/test_schedule=2Ec
         src/openvpn/options_util=2Ec
 =
        src/openvpn/otime=2Ec
+        src/openvpn/sandbox=2Ec
         src=
/openvpn/ssl_util=2Ec
         src/openvpn/list=2Ec
         src/openvpn/se=
ssion_id=2Ec
diff --git a/Changes=2Emd b/Changes=2Emd
index a2f2a69=2E=2E14=
4dae1 100644
--- a/Changes=2Emd
+++ b/Changes=2Emd
@@ -1,5 +1,14 @@
 # Over=
view of changes in 2=2E8
 
+## New features
+
+* **Optional filesystem sand=
box on Linux (`--sandbox landlock`)**
+
+  The new `--sandbox landlock` opt=
ion uses Landlock to restrict OpenVPN,
+  after initialization, to the file=
s it still needs=2E The list of files is
+  derived from the options in use=
=2E It cannot be combined with user-defined
+  scripts or plugins yet=2E Se=
e `--sandbox` in the manual for details=2E
+
 ## User-visible Changes
 
 * =
**Parsing Distinguished Names in certificates**
diff --git a/config=2Eh=2Ec=
make=2Ein b/config=2Eh=2Ecmake=2Ein
index aa21532=2E=2Ea102851 100644
--- a=
/config=2Eh=2Ecmake=2Ein
+++ b/config=2Eh=2Ecmake=2Ein
@@ -291,6 +291,9 @@
=
 /* Define to 1 if you have the <sys/inotify=2Eh> header file=2E */
 #cmake=
define HAVE_SYS_INOTIFY_H
 
+/* Define to 1 if you have the <linux/landlock=
=2Eh> header file=2E */
+#cmakedefine HAVE_LINUX_LANDLOCK_H
+
 /* Define to=
 1 if you have the <sys/ioctl=2Eh> header file=2E */
 #cmakedefine HAVE_SYS=
_IOCTL_H
 
diff --git a/configure=2Eac b/configure=2Eac
index 803498d=2E=2E=
5b026e1 100644
--- a/configure=2Eac
+++ b/configure=2Eac
@@ -619,6 +619,7 @=
@
 	],
 	[have_tap_header=3D"yes"]
 )
+AC_CHECK_HEADERS([linux/landlock=2Eh=
])
 CFLAGS=3D"${old_CFLAGS}"
 test "${have_tap_header}" =3D "yes" || AC_MSG=
_ERROR([no tap header could be found])
 
diff --git a/doc/man-sections/gene=
ric-options=2Erst b/doc/man-sections/generic-options=2Erst
index 17e4372=2E=
=2E18d7dc9 100644
--- a/doc/man-sections/generic-options=2Erst
+++ b/doc/ma=
n-sections/generic-options=2Erst
@@ -339,6 +339,70 @@
   Please note the si=
ngle quote marks and the escaping of the backslashes
   (``\\``) and the sp=
ace character=2E
 
+--sandbox type
+  Restrict OpenVPN after initialization=
 so that it can only access the
+  files it still needs=2E ``type`` selects=
 the mechanism=2E The only type
+  supported so far is ``landlock``, which =
needs Linux 5=2E13 or later with
+  Landlock enabled (see the ``lsm=3D`` ke=
rnel parameter)=2E
+
+  The sandbox is applied once, at the same point as `=
`--user``,
+  ``--group``, ``--chroot`` and ``--setcon``: after initializat=
ion, or
+  after the first successful connection with ``--client``, ``--pul=
l`` or
+  ``--up-delay``=2E It stays in effect for the lifetime of the proc=
ess,
+  including ``SIGUSR1`` and ``SIGHUP`` restarts, and is inherited by =
child
+  processes=2E If the sandbox cannot be applied, for example because=
 the
+  kernel lacks Landlock support, OpenVPN exits instead of continuing
=
+  without it=2E
+
+  The files that remain accessible are derived from the=
 options in use:
+
+  - read: the configuration file, ``--ca``, ``--capath`=
`, ``--cert``,
+    ``--extra-certs``, ``--key``, ``--pkcs12``, ``--dh``, `=
`--askpass``,
+    ``--tls-auth``, ``--tls-crypt``, ``--tls-crypt-v2``, ``-=
-crl-verify``,
+    ``--auth-user-pass``, ``--auth-gen-token-secret``, the =
``--management``
+    password file, proxy credential files and ``--client-=
config-dir``=2E
+    Files given inline or as ``stdin`` are read only once =
and are not
+    included=2E
+
+    Because such files are often updated by=
 replacing them with a new
+    file (a renewed CRL, a certificate renewed =
before ``SIGHUP``, or a
+    configuration file saved by an editor), read a=
ccess is granted to the
+    directory containing each file, including ever=
ything below it, rather
+    than to the file alone=2E Files located direct=
ly in ``/`` or ``/etc``
+    are the exception: only the file itself is acc=
essible=2E Keeping
+    OpenVPN's files in a directory of their own, such a=
s
+    ``/etc/openvpn/server``, keeps this access narrow=2E
+  - read and w=
rite: ``--status`` and ``--ifconfig-pool-persist``=2E
+  - create and remov=
e files in: ``--tmp-dir``, ``--tls-export-cert`` and
+    the ``--port-shar=
e`` journal directory=2E
+  - system files: those needed for name resolutio=
n (``/etc/resolv=2Econf``,
+    ``/etc/hosts``, ``/etc/nsswitch=2Econf``, `=
`/etc/gai=2Econf``,
+    ``/etc/host=2Econf``, ``/etc/services``), time zon=
e data, shared
+    libraries, ``/dev/null``, ``/dev/random``, ``/dev/urand=
om``,
+    ``/dev/net/tun`` and ``/sys/module/ovpn`` (checked for DCO suppo=
rt)=2E
+
+  Nothing else can be read, written or executed=2E Files that wer=
e already
+  open when the sandbox was applied, such as the ``--log`` file,=
 remain
+  usable=2E With ``--chroot``, paths are resolved inside the chroo=
t=2E
+
+  Limitations:
+
+  - ``--sandbox`` cannot be combined with ``--scr=
ipt-security 2`` or
+    higher, or with ``--plugin``=2E The default ``--dn=
s-updown`` command
+    still works: it is run by a helper process that is =
started before the
+    sandbox is applied and keeps the original privilege=
s=2E
+  - ``SIGHUP`` re-reads the configuration file, but only files that w=
ere
+    accessible when the sandbox was applied can be opened=2E Configura=
tion
+    changes that refer to files in other directories need a full rest=
art=2E
+  - If ``/etc/resolv=2Econf`` or ``/etc/hosts`` is replaced by a ne=
w file
+    while OpenVPN runs, the new file cannot be read=2E When the fil=
e is a
+    symbolic link to a file outside ``/etc``, as with systemd-resol=
ved,
+    the directory holding that file is made readable instead, so such=

+    updates are picked up=2E
+  - Interactive prompts after initializatio=
n (e=2Eg=2E ``--auth-retry
+    interact``) can use the standard input that=
 is already open, but
+    ``/dev/tty`` is not accessible=2E
+
 --setcon co=
ntext
   Apply SELinux ``context`` after initialization=2E This essentially=

   provides the ability to restrict OpenVPN's rights to only network I/O
d=
iff --git a/src/openvpn/Makefile=2Eam b/src/openvpn/Makefile=2Eam
index 4c8=
edea=2E=2Ea4e5d38 100644
--- a/src/openvpn/Makefile=2Eam
+++ b/src/openvpn/=
Makefile=2Eam
@@ -133,6 +133,7 @@
 	resolve=2Ec resolve=2Eh \
 	route=2Ec r=
oute=2Eh \
 	run_command=2Ec run_command=2Eh \
+	sandbox=2Ec sandbox=2Eh \
=
 	schedule=2Ec schedule=2Eh \
 	session_id=2Ec session_id=2Eh \
 	shaper=2E=
c shaper=2Eh \
diff --git a/src/openvpn/dns=2Ec b/src/openvpn/dns=2Ec
index=
 1467aae=2E=2Eaf72b7b 100644
--- a/src/openvpn/dns=2Ec
+++ b/src/openvpn/dn=
s=2Ec
@@ -1016,6 +1016,15 @@
     msg(M_INFO, "dns %s command exited with s=
tatus %d", up ? "up" : "down", status);
 }
 
+void
+dns_updown_runner_start=
(struct options *o, struct dns_updown_runner_info *duri)
+{
+    if (o->dns=
_options=2Eupdown && duri->required && duri->pid < 1)
+    {
+        run_u=
pdown_runner(o, duri);
+    }
+}
+
 #endif /* _WIN32 */
 
 void
diff --git =
a/src/openvpn/dns=2Eh b/src/openvpn/dns=2Eh
index 2c20b0e=2E=2Eadd8d46 1006=
44
--- a/src/openvpn/dns=2Eh
+++ b/src/openvpn/dns=2Eh
@@ -202,6 +202,19 @@=

 void run_dns_up_down(bool up, struct options *o, const struct tuntap *tt,=

                      struct dns_updown_runner_info *duri);
 
+#if !define=
d(_WIN32)
+/**
+ * Start the privileged dns-updown runner process now, if o=
ne is required
+ * and not running yet=2E  Used before the process drops pr=
ivileges or enters
+ * a sandbox, so that the runner keeps the rights it ne=
eds to apply and
+ * revert DNS settings for the lifetime of the process=2E=

+ *
+ * @param   o           Pointer to the program options
+ * @param   d=
uri        Pointer to the updown runner info struct
+ */
+void dns_updown_r=
unner_start(struct options *o, struct dns_updown_runner_info *duri);
+#endi=
f
+
 /**
  * Prints configured DNS options=2E
  *
diff --git a/src/openvpn/=
init=2Ec b/src/openvpn/init=2Ec
index fdb26ab=2E=2Ea70a85c 100644
--- a/src=
/openvpn/init=2Ec
+++ b/src/openvpn/init=2Ec
@@ -1141,6 +1141,16 @@
 
     =
if (c0 && !c0->uid_gid_chroot_set)
     {
+#if !defined(_WIN32)
+        /*=
 Start the privileged dns-updown runner before giving up any
+         * ri=
ghts, so that DNS settings can be reverted later even from
+         * insi=
de the sandbox=2E */
+        if (no_delay && c->options=2Esandbox !=3D SAN=
DBOX_NONE)
+        {
+            dns_updown_runner_start(&c->options, &c-=
>persist=2Eduri);
+        }
+#endif
+
         /* chroot if requested */
 =
        if (c->options=2Echroot_dir)
         {
@@ -1195,6 +1205,20 @@
    =
     }
 #endif
 
+        /* Restrict filesystem access last, so that it co=
vers the same
+         * window as the privilege drop and paths resolve in=
side a chroot=2E */
+        if (c->options=2Esandbox !=3D SANDBOX_NONE)
+ =
       {
+            if (no_delay)
+            {
+                sandbox=
_apply(&c->options);
+            }
+            else if (c->first_time)
+ =
           {
+                msg(M_INFO, "NOTE: sandbox %s", why_not);
+  =
          }
+        }
+
         /* Privileges are going to be dropped by =
now (if requested), be sure
          * to prevent any future privilege dro=
pping attempts from now on=2E
          */
@@ -3779,8 +3803,10 @@
 
       =
  c0->uid_gid_specified =3D user_defined || group_defined;
 
-        /* fo=
rk the dns script runner to preserve root? */
-        c->persist=2Eduri=2E=
required =3D user_defined;
+        /* fork the dns script runner to preser=
ve root? With --sandbox it
+         * is always needed, as the sandboxed p=
rocess cannot run the
+         * dns-updown command itself=2E */
+        =
c->persist=2Eduri=2Erequired =3D user_defined || c->options=2Esandbox !=3D =
SANDBOX_NONE;
 
         /* perform postponed chdir if --daemon */
        =
 if (c->did_we_daemonize && c->options=2Ecd_dir =3D=3D NULL)
diff --git a/s=
rc/openvpn/options=2Ec b/src/openvpn/options=2Ec
index 68d8062=2E=2E0bb5031=
 100644
--- a/src/openvpn/options=2Ec
+++ b/src/openvpn/options=2Ec
@@ -354=
,6 +354,8 @@
 #ifdef ENABLE_SELINUX
     "--setcon context: Apply this SELi=
nux context after initialization=2E\n"
 #endif
+    "--sandbox type  : Rest=
rict filesystem access after initialization to the\n"
+    "               =
   files OpenVPN still needs=2E type: landlock (Linux)\n"
     "--cd dir   =
     : Change to this directory before initialization=2E\n"
     "--daemon =
[name] : Become a daemon after initialization=2E\n"
     "                 =
 The optional 'name' parameter will be passed\n"
@@ -2559,6 +2561,27 @@
   =
          o->handshake_window, o->tls_timeout);
     }
 
+    if (o->sandbo=
x !=3D SANDBOX_NONE)
+    {
+        /* User scripts and plugins would run =
inside the sandbox, and with
+         * no_new_privs set setuid helpers li=
ke sudo stop working=2E Refuse
+         * the combination instead of faili=
ng later at runtime=2E */
+        if (script_security() >=3D SSEC_SCRIPTS)=

+        {
+            msg(M_USAGE, "--sandbox cannot be combined with --=
script-security 2 or higher; "
+                         "user-defined scri=
pts are not supported in the sandbox yet");
+        }
+        if (o->plug=
in_list)
+        {
+            msg(M_USAGE, "--sandbox cannot be combined=
 with --plugin");
+        }
+#ifdef ENABLE_IPROUTE
+        msg(M_USAGE, "=
--sandbox is not supported by builds that use the iproute2 binary "
+      =
               "(--enable-iproute2), as route and address changes on restar=
t "
+                     "need to execute it");
+#endif
+    }
+
     if (=
dco_enabled(o))
     {
         if (o->enable_c2c)
@@ -4665,6 +4688,25 @@
 =
        VERIFY_PERMISSION(OPT_P_GENERAL);
         options->chroot_dir =3D =
p[1];
     }
+    else if (streq(p[0], "sandbox") && p[1] && !p[2])
+    {
=
+        enum sandbox_type type;
+
+        VERIFY_PERMISSION(OPT_P_GENERAL=
);
+        if (!sandbox_parse_type(p[1], &type))
+        {
+            m=
sg(msglevel, "--sandbox: unknown sandbox type '%s', supported types: landlo=
ck",
+                p[1]);
+            goto err;
+        }
+        if =
(!sandbox_type_supported(type))
+        {
+            msg(msglevel, "--sa=
ndbox %s is not supported on this platform or by this build",
+            =
    p[1]);
+            goto err;
+        }
+        options->sandbox =3D =
type;
+    }
     else if (streq(p[0], "cd") && p[1] && !p[2])
     {
     =
    VERIFY_PERMISSION(OPT_P_GENERAL);
diff --git a/src/openvpn/options=2Eh =
b/src/openvpn/options=2Eh
index 0112c5f=2E=2E7701efa 100644
--- a/src/openv=
pn/options=2Eh
+++ b/src/openvpn/options=2Eh
@@ -42,6 +42,7 @@
 #include "c=
linat=2Eh"
 #include "crypto_backend=2Eh"
 #include "dns=2Eh"
+#include "sa=
ndbox=2Eh"
 
 
 /*
@@ -382,6 +383,7 @@
     const char *groupname;
     con=
st char *chroot_dir;
     const char *cd_dir;
+    enum sandbox_type sandbo=
x;
 #ifdef ENABLE_SELINUX
     char *selinux_context;
 #endif
diff --git a/=
src/openvpn/sandbox=2Ec b/src/openvpn/sandbox=2Ec
new file mode 100644
inde=
x 0000000=2E=2Ed2316ad
--- /dev/null
+++ b/src/openvpn/sandbox=2Ec
@@ -0,0 =
+1,569 @@
+/*
+ *  OpenVPN -- An application to securely tunnel IP networks=

+ *             over a single TCP/UDP port, with support for SSL/TLS-based=

+ *             session authentication and key exchange,
+ *             p=
acket encryption, packet authentication, and
+ *             packet compres=
sion=2E
+ *
+ *  Copyright (C) 2026 Robson Pereira <robsonapwork@gmail=2Eco=
m>
+ *
+ *  This program is free software; you can redistribute it and/or m=
odify
+ *  it under the terms of the GNU General Public License version 2
+=
 *  as published by the Free Software Foundation=2E
+ *
+ *  This program i=
s distributed in the hope that it will be useful,
+ *  but WITHOUT ANY WARR=
ANTY; without even the implied warranty of
+ *  MERCHANTABILITY or FITNESS =
FOR A PARTICULAR PURPOSE=2E  See the
+ *  GNU General Public License for mo=
re details=2E
+ *
+ *  You should have received a copy of the GNU General P=
ublic License along
+ *  with this program; if not, see <https://www=2Egnu=
=2Eorg/licenses/>=2E
+ */
+
+#ifdef HAVE_CONFIG_H
+#include "config=2Eh"
+#=
endif
+
+#include "syshead=2Eh"
+
+#include "sandbox=2Eh"
+#include "buffer=
=2Eh"
+#include "options=2Eh"
+#include "platform=2Eh"
+
+#include "memdbg=
=2Eh"
+
+#if defined(TARGET_LINUX) && defined(HAVE_LINUX_LANDLOCK_H)
+#incl=
ude <linux/landlock=2Eh>
+#include <sys/prctl=2Eh>
+#include <sys/syscall=
=2Eh>
+#if defined(__NR_landlock_create_ruleset) && defined(__NR_landlock_a=
dd_rule) \
+    && defined(__NR_landlock_restrict_self)
+#define HAVE_LANDL=
OCK 1
+#endif
+#endif
+
+bool
+sandbox_parse_type(const char *name, enum sa=
ndbox_type *type)
+{
+    if (streq(name, "landlock"))
+    {
+        *typ=
e =3D SANDBOX_LANDLOCK;
+        return true;
+    }
+    return false;
+}
=
+
+const char *
+sandbox_type_name(enum sandbox_type type)
+{
+    switch (=
type)
+    {
+        case SANDBOX_LANDLOCK:
+            return "landlock"=
;
+
+        case SANDBOX_NONE:
+        default:
+            return "none=
";
+    }
+}
+
+bool
+sandbox_type_supported(enum sandbox_type type)
+{
+  =
  switch (type)
+    {
+        case SANDBOX_NONE:
+            return true=
;
+
+        case SANDBOX_LANDLOCK:
+#ifdef HAVE_LANDLOCK
+            retu=
rn true;
+#else
+            return false;
+#endif
+
+        default:
+   =
         return false;
+    }
+}
+
+#ifdef TARGET_LINUX
+
+struct sandbox_r=
ules
+sandbox_rules_new(void)
+{
+    struct sandbox_rules rules =3D { =2Eg=
c =3D gc_new() };
+    return rules;
+}
+
+void
+sandbox_rules_free(struct =
sandbox_rules *rules)
+{
+    gc_free(&rules->gc);
+    rules->rules =3D NU=
LL;
+    rules->len =3D 0;
+    rules->capacity =3D 0;
+}
+
+void
+sandbox_=
rules_add(struct sandbox_rules *rules, const char *path, unsigned int flags=
)
+{
+    if (!path)
+    {
+        return;
+    }
+
+    if (rules->len =
=3D=3D rules->capacity)
+    {
+        size_t capacity =3D rules->capacity=
 ? rules->capacity * 2 : 32;
+        struct sandbox_rule *grown =3D gc_mal=
loc(capacity * sizeof(*grown), true, &rules->gc);
+        if (rules->len)
=
+        {
+            memcpy(grown, rules->rules, rules->len * sizeof(*gr=
own));
+        }
+        rules->rules =3D grown;
+        rules->capacity=
 =3D capacity;
+    }
+
+    rules->rules[rules->len]=2Epath =3D path;
+   =
 rules->rules[rules->len]=2Eflags =3D flags;
+    rules->len++;
+}
+
+/**
+=
 * Add a file named by an option, unless it was given inline or as "stdin"
=
+ * (both are read once at startup and never again)=2E
+ */
+static void
+a=
dd_option_file(struct sandbox_rules *rules, const char *file, bool is_inlin=
e,
+                unsigned int flags)
+{
+    if (file && !is_inline && !=
streq(file, "stdin"))
+    {
+        sandbox_rules_add(rules, file, flags)=
;
+    }
+}
+
+static void
+add_connection_entry(struct sandbox_rules *rule=
s, const struct connection_entry *ce)
+{
+    /* tls-auth/tls-crypt keys ar=
e read again on SIGHUP */
+    add_option_file(rules, ce->tls_auth_file, ce=
->tls_auth_file_inline, SANDBOX_OPTION_FILE);
+    add_option_file(rules, c=
e->tls_crypt_file, ce->tls_crypt_file_inline, SANDBOX_OPTION_FILE);
+    ad=
d_option_file(rules, ce->tls_crypt_v2_file, ce->tls_crypt_v2_file_inline, S=
ANDBOX_OPTION_FILE);
+
+    /* proxy credentials are read on every (re)conn=
ect */
+    if (ce->http_proxy_options)
+    {
+        const struct http_p=
roxy_options *hpo =3D ce->http_proxy_options;
+        add_option_file(rule=
s, hpo->auth_file, false, SANDBOX_OPTION_FILE);
+        add_option_file(ru=
les, hpo->auth_file_up, hpo->inline_creds, SANDBOX_OPTION_FILE);
+    }
+  =
  add_option_file(rules, ce->socks_proxy_authfile, false, SANDBOX_OPTION_FI=
LE);
+}
+
+/**
+ * System files and device nodes OpenVPN or the C library m=
ay open after
+ * initialization=2E  Shared libraries are readable so that =
NSS modules and
+ * OpenSSL providers can still be loaded on first use=2E
+=
 */
+static const struct sandbox_rule linux_system_rules[] =3D {
+    /* na=
me resolution, needed to re-resolve --remote on reconnect */
+    { "/etc/r=
esolv=2Econf", SANDBOX_READ | SANDBOX_REPLACEABLE },
+    { "/etc/hosts", S=
ANDBOX_READ | SANDBOX_REPLACEABLE },
+    { "/etc/nsswitch=2Econf", SANDBOX=
_READ },
+    { "/etc/host=2Econf", SANDBOX_READ },
+    { "/etc/gai=2Econf=
", SANDBOX_READ },
+    { "/etc/services", SANDBOX_READ },
+    /* time zon=
e, for log timestamps */
+    { "/etc/localtime", SANDBOX_READ },
+    { "/=
usr/share/zoneinfo", SANDBOX_READ },
+    /* dynamic loader and libraries *=
/
+    { "/etc/ld=2Eso=2Ecache", SANDBOX_READ },
+    { "/lib", SANDBOX_REA=
D },
+    { "/lib64", SANDBOX_READ },
+    { "/usr/lib", SANDBOX_READ },
+ =
   { "/usr/lib64", SANDBOX_READ },
+    /* device nodes; the tun device is =
reopened on restarts without
+     * --persist-tun when running as root=2E =
 /dev/tty is deliberately not
+     * included, as write and ioctl access t=
o the controlling terminal
+     * would allow input injection (TIOCSTI) ou=
tside the sandbox=2E */
+    { "/dev/null", SANDBOX_DEVICE },
+    { "/dev/=
random", SANDBOX_READ },
+    { "/dev/urandom", SANDBOX_READ },
+    { "/de=
v/net/tun", SANDBOX_DEVICE },
+    /* checked by DCO when options are re-ev=
aluated on SIGHUP */
+    { "/sys/module/ovpn", SANDBOX_READ },
+};
+
+void=

+sandbox_build_rules(const struct options *o, struct sandbox_rules *rules)=

+{
+    /* SIGHUP re-reads the configuration file */
+    add_option_file(=
rules, o->config, false, SANDBOX_OPTION_FILE);
+
+    /* TLS material, read=
 again on SIGHUP */
+    add_option_file(rules, o->ca_file, o->ca_file_inli=
ne, SANDBOX_OPTION_FILE);
+    add_option_file(rules, o->ca_path, false, SA=
NDBOX_OPTION_FILE);
+    add_option_file(rules, o->dh_file, o->dh_file_inli=
ne, SANDBOX_OPTION_FILE);
+    add_option_file(rules, o->cert_file, o->cert=
_file_inline, SANDBOX_OPTION_FILE);
+    add_option_file(rules, o->extra_ce=
rts_file, o->extra_certs_file_inline, SANDBOX_OPTION_FILE);
+    add_option=
_file(rules, o->priv_key_file, o->priv_key_file_inline, SANDBOX_OPTION_FILE=
);
+    add_option_file(rules, o->pkcs12_file, o->pkcs12_file_inline, SANDB=
OX_OPTION_FILE);
+    add_option_file(rules, o->key_pass_file, false, SANDB=
OX_OPTION_FILE);
+    add_option_file(rules, o->tls_auth_file, o->tls_auth_=
file_inline, SANDBOX_OPTION_FILE);
+    add_option_file(rules, o->tls_crypt=
_file, o->tls_crypt_file_inline, SANDBOX_OPTION_FILE);
+    add_option_file=
(rules, o->tls_crypt_v2_file, o->tls_crypt_v2_file_inline, SANDBOX_OPTION_F=
ILE);
+
+    /* the CRL file (or directory with --crl-verify dir) is checke=
d for
+     * changes and reloaded during TLS handshakes */
+    add_option=
_file(rules, o->crl_file, o->crl_file_inline, SANDBOX_OPTION_FILE);
+
+    =
/* credentials read on every (re)connect or restart */
+    add_option_file=
(rules, o->auth_user_pass_file, o->auth_user_pass_file_inline, SANDBOX_OPTI=
ON_FILE);
+    add_option_file(rules, o->auth_token_secret_file, o->auth_to=
ken_secret_file_inline,
+                    SANDBOX_OPTION_FILE);
+#ifdef =
ENABLE_MANAGEMENT
+    add_option_file(rules, o->management_user_pass, fals=
e, SANDBOX_OPTION_FILE);
+#endif
+
+    if (o->connection_list)
+    {
+   =
     for (int i =3D 0; i < o->connection_list->len; ++i)
+        {
+      =
      add_connection_entry(rules, o->connection_list->array[i]);
+        }=

+    }
+    else
+    {
+        add_connection_entry(rules, &o->ce);
+   =
 }
+
+    /* server: per-client configuration files are read on each connec=
t */
+    add_option_file(rules, o->client_config_dir, false, SANDBOX_OPTIO=
N_FILE);
+
+    /* files rewritten periodically, and recreated on SIGHUP */=

+    add_option_file(rules, o->status_file, false, SANDBOX_READ | SANDBOX_=
WRITE);
+    add_option_file(rules, o->ifconfig_pool_persist_filename, fals=
e,
+                    SANDBOX_READ | SANDBOX_WRITE);
+
+    /* directorie=
s in which OpenVPN creates and removes files */
+    add_option_file(rules,=
 o->tmp_dir, false, SANDBOX_CREATE);
+    add_option_file(rules, o->tls_exp=
ort_peer_cert_dir, false, SANDBOX_CREATE);
+#if PORT_SHARE
+    add_option_=
file(rules, o->port_share_journal_dir, false, SANDBOX_CREATE);
+#endif
+
+ =
   for (size_t i =3D 0; i < SIZE(linux_system_rules); ++i)
+    {
+        =
sandbox_rules_add(rules, linux_system_rules[i]=2Epath, linux_system_rules[i=
]=2Eflags);
+    }
+}
+
+#ifdef HAVE_LANDLOCK
+
+/*
+ * Access rights added=
 after Landlock ABI 1=2E  Their values are part of the
+ * kernel ABI, so d=
efine them when building with older kernel headers; the
+ * ABI version rep=
orted by the running kernel decides which are used=2E
+ */
+#ifndef LANDLOC=
K_ACCESS_FS_REFER
+#define LANDLOCK_ACCESS_FS_REFER (1ULL << 13)
+#endif
+#=
ifndef LANDLOCK_ACCESS_FS_TRUNCATE
+#define LANDLOCK_ACCESS_FS_TRUNCATE (1U=
LL << 14)
+#endif
+#ifndef LANDLOCK_ACCESS_FS_IOCTL_DEV
+#define LANDLOCK_A=
CCESS_FS_IOCTL_DEV (1ULL << 15)
+#endif
+
+static inline int
+landlock_crea=
te_ruleset(const struct landlock_ruleset_attr *attr, size_t size, uint32_t =
flags)
+{
+    return (int)syscall(__NR_landlock_create_ruleset, attr, size=
, flags);
+}
+
+static inline int
+landlock_add_rule(int ruleset_fd, enum l=
andlock_rule_type type, const void *attr,
+                  uint32_t flags=
)
+{
+    return (int)syscall(__NR_landlock_add_rule, ruleset_fd, type, att=
r, flags);
+}
+
+static inline int
+landlock_restrict_self(int ruleset_fd, =
uint32_t flags)
+{
+    return (int)syscall(__NR_landlock_restrict_self, ru=
leset_fd, flags);
+}
+
+/**
+ * All filesystem rights known to the given La=
ndlock ABI version=2E  Handling
+ * every right we know of means anything n=
ot explicitly allowed is denied=2E
+ */
+static uint64_t
+landlock_handled_=
fs(int abi)
+{
+    uint64_t access =3D LANDLOCK_ACCESS_FS_EXECUTE | LANDLO=
CK_ACCESS_FS_WRITE_FILE
+                      | LANDLOCK_ACCESS_FS_READ_FI=
LE | LANDLOCK_ACCESS_FS_READ_DIR
+                      | LANDLOCK_ACCESS_F=
S_REMOVE_DIR | LANDLOCK_ACCESS_FS_REMOVE_FILE
+                      | LAND=
LOCK_ACCESS_FS_MAKE_CHAR | LANDLOCK_ACCESS_FS_MAKE_DIR
+                   =
   | LANDLOCK_ACCESS_FS_MAKE_REG | LANDLOCK_ACCESS_FS_MAKE_SOCK
+          =
            | LANDLOCK_ACCESS_FS_MAKE_FIFO | LANDLOCK_ACCESS_FS_MAKE_BLOCK
=
+                      | LANDLOCK_ACCESS_FS_MAKE_SYM;
+    if (abi >=3D 2)
=
+    {
+        access |=3D LANDLOCK_ACCESS_FS_REFER;
+    }
+    if (abi >=
=3D 3)
+    {
+        access |=3D LANDLOCK_ACCESS_FS_TRUNCATE;
+    }
+   =
 if (abi >=3D 5)
+    {
+        access |=3D LANDLOCK_ACCESS_FS_IOCTL_DEV;
=
+    }
+    return access;
+}
+
+/** Rights that Landlock accepts on a rule=
 for a non-directory */
+static uint64_t
+landlock_file_rights(void)
+{
+  =
  return LANDLOCK_ACCESS_FS_EXECUTE | LANDLOCK_ACCESS_FS_WRITE_FILE
+      =
     | LANDLOCK_ACCESS_FS_READ_FILE | LANDLOCK_ACCESS_FS_TRUNCATE
+        =
   | LANDLOCK_ACCESS_FS_IOCTL_DEV;
+}
+
+/** Map abstract sandbox flags to =
Landlock filesystem rights */
+static uint64_t
+landlock_rights(unsigned in=
t flags)
+{
+    uint64_t access =3D 0;
+
+    if (flags & SANDBOX_READ)
+ =
   {
+        access |=3D LANDLOCK_ACCESS_FS_READ_FILE | LANDLOCK_ACCESS_FS=
_READ_DIR;
+    }
+    if (flags & SANDBOX_WRITE)
+    {
+        access |=
=3D LANDLOCK_ACCESS_FS_WRITE_FILE | LANDLOCK_ACCESS_FS_TRUNCATE;
+    }
+  =
  if (flags & SANDBOX_CREATE)
+    {
+        access |=3D LANDLOCK_ACCESS_F=
S_READ_FILE | LANDLOCK_ACCESS_FS_READ_DIR
+                  | LANDLOCK_ACC=
ESS_FS_WRITE_FILE | LANDLOCK_ACCESS_FS_TRUNCATE
+                  | LANDLO=
CK_ACCESS_FS_MAKE_REG | LANDLOCK_ACCESS_FS_REMOVE_FILE;
+    }
+    if (fla=
gs & SANDBOX_DEVICE)
+    {
+        access |=3D LANDLOCK_ACCESS_FS_READ_FI=
LE | LANDLOCK_ACCESS_FS_WRITE_FILE
+                  | LANDLOCK_ACCESS_FS_=
TRUNCATE | LANDLOCK_ACCESS_FS_IOCTL_DEV;
+    }
+    return access;
+}
+
+/=
**
+ * For a file that may be replaced by rename, return the directory that=

+ * holds the real file (after resolving symbolic links), unless that is
+=
 * / or /etc; otherwise return \c path=2E
+ */
+static const char *
+replac=
eable_target(const char *path, char *buf, size_t size)
+{
+    char real[PA=
TH_MAX];
+    if (!realpath(path, real))
+    {
+        return path;
+    =
}
+    char *slash =3D strrchr(real, '/');
+    if (!slash || slash =3D=3D =
real)
+    {
+        return path;
+    }
+    *slash =3D '\0';
+    size_t=
 len =3D strlen(real);
+    if (streq(real, "/etc") || len >=3D size)
+    =
{
+        return path;
+    }
+    memcpy(buf, real, len + 1);
+    return=
 buf;
+}
+
+/**
+ * Open \c path with O_PATH and stat it=2E  Return the des=
criptor, or -1
+ * after logging why the path is skipped=2E
+ */
+static in=
t
+open_rule_path(const char *path, struct stat *st)
+{
+    int fd =3D pla=
tform_open(path, O_PATH | O_CLOEXEC, 0);
+    if (fd < 0)
+    {
+        m=
sg(D_LOW | M_ERRNO, "Sandbox: skipping '%s'", path);
+        return -1;
+ =
   }
+    if (fstat(fd, st) !=3D 0)
+    {
+        msg(D_LOW | M_ERRNO, "S=
andbox: skipping '%s'", path);
+        close(fd);
+        return -1;
+   =
 }
+    return fd;
+}
+
+/** Add one rule to the ruleset, return true if it=
 was added */
+static bool
+landlock_add_path(int ruleset_fd, const struct =
sandbox_rule *rule, uint64_t handled)
+{
+    char dirbuf[PATH_MAX];
+    c=
onst char *path =3D rule->path;
+    struct stat st;
+
+    int fd =3D open=
_rule_path(path, &st);
+    if (fd < 0)
+    {
+        return false;
+    =
}
+
+    /* only files can be replaced; a directory rule already covers new=
 files */
+    if ((rule->flags & SANDBOX_REPLACEABLE) && !S_ISDIR(st=2Est_=
mode))
+    {
+        const char *dir =3D replaceable_target(path, dirbuf,=
 sizeof(dirbuf));
+        if (dir !=3D path)
+        {
+            close=
(fd);
+            path =3D dir;
+            fd =3D open_rule_path(path, &=
st);
+            if (fd < 0)
+            {
+                return false;=

+            }
+        }
+    }
+
+    struct landlock_path_beneath_attr =
attr =3D {
+        =2Eallowed_access =3D landlock_rights(rule->flags) & ha=
ndled,
+        =2Eparent_fd =3D fd,
+    };
+    if (!S_ISDIR(st=2Est_mode=
))
+    {
+        attr=2Eallowed_access &=3D landlock_file_rights();
+    =
}
+
+    bool added =3D false;
+    if (attr=2Eallowed_access =3D=3D 0)
+  =
  {
+        msg(D_LOW, "Sandbox: skipping '%s': no applicable access right=
s", path);
+    }
+    else if (landlock_add_rule(ruleset_fd, LANDLOCK_RULE=
_PATH_BENEATH, &attr, 0) !=3D 0)
+    {
+        msg(D_LOW | M_ERRNO, "Sand=
box: skipping '%s': adding Landlock rule failed", path);
+    }
+    else
+=
    {
+        msg(D_LOW, "Sandbox: allowing '%s' (flags 0x%x)", path, rule=
->flags);
+        added =3D true;
+    }
+
+    close(fd);
+    return add=
ed;
+}
+
+int
+sandbox_landlock_restrict(const struct sandbox_rules *rules,=
 msglvl_t msglevel)
+{
+    int abi =3D landlock_create_ruleset(NULL, 0, LA=
NDLOCK_CREATE_RULESET_VERSION);
+    if (abi < 0)
+    {
+        msg(msgle=
vel | M_ERRNO, "Sandbox: Landlock is not available in the running kernel, "=

+                                "it needs Linux 5=2E13 or later with Land=
lock enabled "
+                                "(see the lsm=3D kernel par=
ameter)");
+        return -1;
+    }
+
+    const uint64_t handled =3D lan=
dlock_handled_fs(abi);
+    struct landlock_ruleset_attr ruleset_attr =3D {=

+        =2Ehandled_access_fs =3D handled,
+    };
+
+    int ruleset_fd =
=3D landlock_create_ruleset(&ruleset_attr, sizeof(ruleset_attr), 0);
+    i=
f (ruleset_fd < 0)
+    {
+        msg(msglevel | M_ERRNO, "Sandbox: creati=
ng Landlock ruleset failed");
+        return -1;
+    }
+
+    size_t adde=
d =3D 0;
+    for (size_t i =3D 0; i < rules->len; ++i)
+    {
+        if =
(landlock_add_path(ruleset_fd, &rules->rules[i], handled))
+        {
+    =
        added++;
+        }
+    }
+
+    /* required for an unprivileged p=
rocess; also stops any child from
+     * regaining privileges through setu=
id binaries */
+    if (prctl(PR_SET_NO_NEW_PRIVS, 1, 0, 0, 0) !=3D 0)
+   =
 {
+        msg(msglevel | M_ERRNO, "Sandbox: prctl(PR_SET_NO_NEW_PRIVS) fa=
iled");
+        close(ruleset_fd);
+        return -1;
+    }
+
+    if (l=
andlock_restrict_self(ruleset_fd, 0) !=3D 0)
+    {
+        msg(msglevel |=
 M_ERRNO, "Sandbox: applying Landlock ruleset failed");
+        close(rule=
set_fd);
+        return -1;
+    }
+
+    close(ruleset_fd);
+    msg(D_LO=
W, "Sandbox: %zu of %zu Landlock rules added", added, rules->len);
+    ret=
urn abi;
+}
+
+#else  /* ifdef HAVE_LANDLOCK */
+
+int
+sandbox_landlock_re=
strict(const struct sandbox_rules *rules, msglvl_t msglevel)
+{
+    (void)=
rules;
+    msg(msglevel, "Sandbox: Landlock is not supported by this build=
 of OpenVPN");
+    return -1;
+}
+
+#endif /* ifdef HAVE_LANDLOCK */
+
+#e=
ndif /* ifdef TARGET_LINUX */
+
+void
+sandbox_apply(const struct options *=
o)
+{
+    switch (o->sandbox)
+    {
+        case SANDBOX_NONE:
+        =
    break;
+
+#ifdef HAVE_LANDLOCK
+        case SANDBOX_LANDLOCK:
+       =
 {
+            struct sandbox_rules rules =3D sandbox_rules_new();
+      =
      sandbox_build_rules(o, &rules);
+            int abi =3D sandbox_land=
lock_restrict(&rules, M_FATAL);
+            msg(M_INFO, "Sandbox: Landlock=
 (ABI v%d) applied, filesystem access is "
+                        "now li=
mited to the files OpenVPN needs",
+                abi);
+            sand=
box_rules_free(&rules);
+            break;
+        }
+#endif
+
+        d=
efault:
+            msg(M_FATAL, "Sandbox: '%s' is not supported by this b=
uild of OpenVPN",
+                sandbox_type_name(o->sandbox));
+       =
     break;
+    }
+}
diff --git a/src/openvpn/sandbox=2Eh b/src/openvpn/sa=
ndbox=2Eh
new file mode 100644
index 0000000=2E=2E12cf83c
--- /dev/null
+++=
 b/src/openvpn/sandbox=2Eh
@@ -0,0 +1,172 @@
+/*
+ *  OpenVPN -- An applica=
tion to securely tunnel IP networks
+ *             over a single TCP/UDP p=
ort, with support for SSL/TLS-based
+ *             session authentication =
and key exchange,
+ *             packet encryption, packet authentication,=
 and
+ *             packet compression=2E
+ *
+ *  Copyright (C) 2026 Robs=
on Pereira <robsonapwork@gmail=2Ecom>
+ *
+ *  This program is free softwar=
e; you can redistribute it and/or modify
+ *  it under the terms of the GNU=
 General Public License version 2
+ *  as published by the Free Software Fo=
undation=2E
+ *
+ *  This program is distributed in the hope that it will b=
e useful,
+ *  but WITHOUT ANY WARRANTY; without even the implied warranty =
of
+ *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE=2E  See the
+ *=
  GNU General Public License for more details=2E
+ *
+ *  You should have r=
eceived a copy of the GNU General Public License along
+ *  with this progr=
am; if not, see <https://www=2Egnu=2Eorg/licenses/>=2E
+ */
+
+/**
+ * @fil=
e
+ * Optional process sandbox (\c --sandbox), applied once after initializ=
ation=2E
+ *
+ * The sandbox is split into two layers:
+ *
+ *  - A platfor=
m independent list of filesystem rules (path + abstract
+ *    access flags=
) that is derived from the options in use=2E  This is what
+ *    OpenVPN m=
ay still need to touch after initialization, e=2Eg=2E to reload
+ *    a CR=
L, re-read keys on SIGUSR1 or rewrite the status file=2E
+ *
+ *  - A backe=
nd that turns this list into an OS specific restriction=2E  The
+ *    only=
 backend so far is Landlock on Linux; others (e=2Eg=2E macOS) can be
+ *   =
 added as further values of enum sandbox_type without new options=2E
+ */
+=

+#ifndef SANDBOX_H
+#define SANDBOX_H
+
+#include <stdbool=2Eh>
+
+#includ=
e "buffer=2Eh"
+#include "error=2Eh"
+
+/* options=2Eh includes this header=
 for enum sandbox_type */
+struct options;
+
+/** Sandbox backends selectab=
le with --sandbox */
+enum sandbox_type
+{
+    SANDBOX_NONE =3D 0,
+    SA=
NDBOX_LANDLOCK,
+};
+
+/**
+ * Parse the argument of --sandbox=2E
+ *
+ * @=
param name  the backend name given by the user
+ * @param type  set to the =
matching backend on success
+ * @return      true if \c name is a backend k=
nown to OpenVPN, even if it is
+ *              not available in this build=
 (see sandbox_type_supported())
+ */
+bool sandbox_parse_type(const char *n=
ame, enum sandbox_type *type);
+
+/** Return the --sandbox argument for a b=
ackend, for logging */
+const char *sandbox_type_name(enum sandbox_type typ=
e);
+
+/** Return whether this build can apply the given backend */
+bool s=
andbox_type_supported(enum sandbox_type type);
+
+/**
+ * Apply the sandbox=
 selected with --sandbox, if any=2E  Called once, after
+ * the user/group =
drop, chroot and SELinux context switch=2E  Any failure is
+ * fatal: the u=
ser explicitly asked for the sandbox, so OpenVPN must not
+ * continue with=
out it=2E
+ *
+ * @param o  the options in use
+ */
+void sandbox_apply(con=
st struct options *o);
+
+/*
+ * The rule list is only used by the Landlock=
 backend so far, so it is
+ * only built on Linux=2E  The flags are kept ab=
stract so that the list can
+ * serve other backends once they are added=2E=

+ */
+#ifdef TARGET_LINUX
+
+/* Abstract access flags of a sandbox rule */=

+
+/** Read the file, or read all files and list all directories below it =
*/
+#define SANDBOX_READ        (1u << 0)
+/** Write to (and truncate) the =
file, or any existing file below it */
+#define SANDBOX_WRITE       (1u << =
1)
+/** Create, write and remove regular files below this directory */
+#de=
fine SANDBOX_CREATE      (1u << 2)
+/** Read, write and ioctl() on this dev=
ice node */
+#define SANDBOX_DEVICE      (1u << 3)
+/**
+ * The file may be=
 replaced by a new one (rename) rather than rewritten in
+ * place, e=2Eg=
=2E a renewed CRL, a configuration file saved by an editor, or
+ * /etc/res=
olv=2Econf managed by systemd-resolved=2E  Landlock rules are bound
+ * to =
inodes, so a rule for the file itself would not cover its successor=2E
+ * =
Grant the access to the directory holding the real file instead, unless
+ *=
 that directory is / or /etc=2E  Has no effect on directories=2E
+ */
+#def=
ine SANDBOX_REPLACEABLE (1u << 4)
+
+/**
+ * Access for files named by opti=
ons=2E  They are commonly updated by
+ * writing a new file and renaming it=
 over the old one: a renewed CRL,
+ * certificates renewed before a SIGHUP,=
 or the configuration file saved
+ * by an editor=2E
+ */
+#define SANDBOX_=
OPTION_FILE (SANDBOX_READ | SANDBOX_REPLACEABLE)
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
+/** A growable list of sandbox rules */=

+struct sandbox_rules
+{
+    struct sandbox_rule *rules;
+    size_t len;=

+    size_t capacity;
+    struct gc_arena gc; /**< holds the rule array, =
not the paths */
+};
+
+/** Return an empty rule list; release it with sand=
box_rules_free() */
+struct sandbox_rules sandbox_rules_new(void);
+
+/** F=
ree a rule list=2E  The paths are not owned by the list=2E */
+void sandbox=
_rules_free(struct sandbox_rules *rules);
+
+/**
+ * Append a rule to a rul=
e list=2E  NULL paths are ignored=2E  The path is
+ * not copied and must s=
tay valid as long as the list is used=2E
+ */
+void sandbox_rules_add(struc=
t sandbox_rules *rules, const char *path, unsigned int flags);
+
+/**
+ * B=
uild the list of filesystem rules needed after initialization for the
+ * g=
iven options: files OpenVPN re-reads or rewrites, plus the system files
+ *=
 needed for name resolution, time zones and device nodes=2E
+ *
+ * Inline =
files and unset options are skipped=2E  Paths are not checked for
+ * exist=
ence here; missing paths are skipped when the sandbox is applied=2E
+ *
+ *=
 @param o      the options in use
+ * @param rules  the list to append to
+=
 */
+void sandbox_build_rules(const struct options *o, struct sandbox_rules=
 *rules);
+
+/**
+ * Restrict the calling process with the Landlock backend=
 so that only the
+ * given rules apply=2E  This is irreversible and inheri=
ted by child processes=2E
+ *
+ * @param rules     the rules to allow
+ * @=
param msglevel  message level used for failures
+ * @return          the La=
ndlock ABI version used (>=3D 1) on success, or
+ *                  -1 on =
failure, after logging at \c msglevel
+ */
+int sandbox_landlock_restrict(c=
onst struct sandbox_rules *rules, msglvl_t msglevel);
+
+#endif /* ifdef TA=
RGET_LINUX */
+
+#endif /* SANDBOX_H */
diff --git a/tests/unit_tests/openv=
pn/Makefile=2Eam b/tests/unit_tests/openvpn/Makefile=2Eam
index de498d2=2E=
=2E9e13c33 100644
--- a/tests/unit_tests/openvpn/Makefile=2Eam
+++ b/tests/=
unit_tests/openvpn/Makefile=2Eam
@@ -405,6 +405,7 @@
 misc_testdriver_LDFLA=
GS =3D @TEST_LDFLAGS@
 
 misc_testdriver_SOURCES =3D test_misc=2Ec \
+	test=
_sandbox=2Ec test_sandbox=2Eh \
 	test_schedule=2Ec test_schedule=2Eh \
 	m=
ock_msg=2Ec test_common=2Eh  \
 	mock_get_random=2Ec \
@@ -416,6 +417,7 @@
=
 	$(top_srcdir)/src/openvpn/platform=2Ec \
 	$(top_srcdir)/src/openvpn/list=
=2Ec \
 	$(top_srcdir)/src/openvpn/otime=2Ec \
+	$(top_srcdir)/src/openvpn/=
sandbox=2Ec \
 	$(top_srcdir)/src/openvpn/schedule=2Ec \
 	$(top_srcdir)/sr=
c/openvpn/siphash=2Ec \
 	$(top_srcdir)/src/openvpn/siphash_reference=2Ec \=

diff --git a/tests/unit_tests/openvpn/test_misc=2Ec b/tests/unit_tests/ope=
nvpn/test_misc=2Ec
index aea40f0=2E=2E66eba94 100644
--- a/tests/unit_tests=
/openvpn/test_misc=2Ec
+++ b/tests/unit_tests/openvpn/test_misc=2Ec
@@ -45,=
6 +45,7 @@
 #include "win32-util=2Eh"
 #endif
 #include "test_schedule=2Eh"=

+#include "test_sandbox=2Eh"
 
 static void
 test_compat_lzo_string(void *=
*state)
@@ -561,7 +562,16 @@
     cmocka_unit_test(test_list),
     cmocka_=
unit_test(test_atoi_variants),
     cmocka_unit_test(schedule_test),
-    c=
mocka_unit_test(test_sid_hash_list)
+    cmocka_unit_test(test_sid_hash_lis=
t),
+    cmocka_unit_test(test_sandbox_parse_type),
+#ifdef TARGET_LINUX
+ =
   cmocka_unit_test(test_sandbox_rules_add_grows),
+    cmocka_unit_test(te=
st_sandbox_build_rules_from_options),
+    cmocka_unit_test(test_sandbox_bu=
ild_rules_single_entry),
+#ifdef HAVE_LINUX_LANDLOCK_H
+    cmocka_unit_tes=
t(test_sandbox_landlock_enforced),
+#endif
+#endif
 };
 
 int
diff --git a/=
tests/unit_tests/openvpn/test_sandbox=2Ec b/tests/unit_tests/openvpn/test_s=
andbox=2Ec
new file mode 100644
index 0000000=2E=2E5574c4a
--- /dev/null
++=
+ b/tests/unit_tests/openvpn/test_sandbox=2Ec
@@ -0,0 +1,415 @@
+/*
+ *  Op=
enVPN -- An application to securely tunnel IP networks
+ *             over=
 a single UDP port, with support for SSL/TLS-based
+ *             session =
authentication and key exchange,
+ *             packet encryption, packet =
authentication, and
+ *             packet compression=2E
+ *
+ *  Copyrigh=
t (C) 2026 Robson Pereira <robsonapwork@gmail=2Ecom>
+ *
+ *  This program =
is free software; you can redistribute it and/or modify
+ *  it under the t=
erms of the GNU General Public License version 2
+ *  as published by the F=
ree Software Foundation=2E
+ *
+ *  This program is distributed in the hope=
 that it will be useful,
+ *  but WITHOUT ANY WARRANTY; without even the im=
plied warranty of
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
+#ifdef HAVE_CONFIG_H
+#include "config=2Eh"
+#endif
+
+#include "syshea=
d=2Eh"
+
+#include <stdio=2Eh>
+#include <stdlib=2Eh>
+#include <stdarg=2Eh=
>
+#include <string=2Eh>
+#include <setjmp=2Eh>
+#include <cmocka=2Eh>
+
+#=
include "options=2Eh"
+#include "platform=2Eh"
+#include "sandbox=2Eh"
+#in=
clude "test_sandbox=2Eh"
+
+#ifdef TARGET_LINUX
+#include <sys/wait=2Eh>
+#=
endif
+
+void
+test_sandbox_parse_type(void **state)
+{
+    enum sandbox_t=
ype type =3D SANDBOX_NONE;
+
+    assert_true(sandbox_parse_type("landlock"=
, &type));
+    assert_int_equal(type, SANDBOX_LANDLOCK);
+    assert_strin=
g_equal(sandbox_type_name(type), "landlock");
+
+    type =3D SANDBOX_NONE;=

+    assert_false(sandbox_parse_type("Landlock", &type));
+    assert_fals=
e(sandbox_parse_type("seccomp", &type));
+    assert_false(sandbox_parse_ty=
pe("", &type));
+    assert_int_equal(type, SANDBOX_NONE);
+
+    assert_tr=
ue(sandbox_type_supported(SANDBOX_NONE));
+#if defined(TARGET_LINUX) && def=
ined(HAVE_LINUX_LANDLOCK_H)
+    assert_true(sandbox_type_supported(SANDBOX=
_LANDLOCK));
+#else
+    assert_false(sandbox_type_supported(SANDBOX_LANDLO=
CK));
+#endif
+}
+
+#ifdef TARGET_LINUX
+
+/* Return the flags of the first=
 rule for path, or -1 if there is none */
+static int
+rule_flags(const str=
uct sandbox_rules *rules, const char *path)
+{
+    for (size_t i =3D 0; i =
< rules->len; ++i)
+    {
+        if (streq(rules->rules[i]=2Epath, path))=

+        {
+            return (int)rules->rules[i]=2Eflags;
+        }
+ =
   }
+    return -1;
+}
+
+void
+test_sandbox_rules_add_grows(void **state)=

+{
+    struct sandbox_rules rules =3D sandbox_rules_new();
+    char name=
s[100][16];
+
+    for (unsigned int i =3D 0; i < 100; ++i)
+    {
+       =
 snprintf(names[i], sizeof(names[i]), "/path/%u", i);
+        sandbox_rule=
s_add(&rules, names[i], i);
+    }
+    /* NULL paths are ignored */
+    s=
andbox_rules_add(&rules, NULL, SANDBOX_READ);
+
+    assert_int_equal(rules=
=2Elen, 100);
+    for (unsigned int i =3D 0; i < 100; ++i)
+    {
+       =
 assert_string_equal(rules=2Erules[i]=2Epath, names[i]);
+        assert_in=
t_equal(rules=2Erules[i]=2Eflags, i);
+    }
+
+    sandbox_rules_free(&rul=
es);
+    assert_null(rules=2Erules);
+    assert_int_equal(rules=2Elen, 0)=
;
+}
+
+void
+test_sandbox_build_rules_from_options(void **state)
+{
+    s=
truct options o;
+    struct connection_entry ce1, ce2;
+    struct connect=
ion_entry *entries[2] =3D { &ce1, &ce2 };
+    struct connection_list list =
=3D { =2Ecapacity =3D 2, =2Elen =3D 2, =2Earray =3D entries };
+    struct =
http_proxy_options hpo;
+    struct sandbox_rules rules =3D sandbox_rules_n=
ew();
+
+    CLEAR(o);
+    CLEAR(ce1);
+    CLEAR(ce2);
+    CLEAR(hpo);
+=

+    o=2Econfig =3D "/etc/openvpn/server=2Econf";
+    o=2Eca_file =3D "/e=
tc/openvpn/ca=2Ecrt";
+    o=2Ecert_file =3D "/etc/openvpn/server=2Ecrt";
+=
    o=2Epriv_key_file =3D "-----BEGIN PRIVATE KEY-----";
+    o=2Epriv_key_=
file_inline =3D true;
+    o=2Ecrl_file =3D "/etc/openvpn/crl=2Epem";
+    =
o=2Eauth_user_pass_file =3D "stdin";
+    o=2Estatus_file =3D "/run/openvpn=
/status=2Elog";
+    o=2Eifconfig_pool_persist_filename =3D "/var/lib/openv=
pn/ipp=2Etxt";
+    o=2Eclient_config_dir =3D "/etc/openvpn/ccd";
+    o=2E=
tmp_dir =3D "/run/openvpn/tmp";
+
+    ce1=2Etls_crypt_file =3D "/etc/openv=
pn/tc=2Ekey";
+    ce2=2Etls_auth_file =3D "inline tls-auth key";
+    ce2=
=2Etls_auth_file_inline =3D true;
+    ce2=2Ehttp_proxy_options =3D &hpo;
+=
    hpo=2Eauth_file =3D "/etc/openvpn/proxy-auth";
+    hpo=2Eauth_file_up =
=3D "user\npass";
+    hpo=2Einline_creds =3D true;
+    ce2=2Esocks_proxy_=
authfile =3D "/etc/openvpn/socks-auth";
+    o=2Econnection_list =3D &list;=

+
+    sandbox_build_rules(&o, &rules);
+
+    assert_int_equal(rule_flags=
(&rules, "/etc/openvpn/server=2Econf"), SANDBOX_OPTION_FILE);
+    assert_i=
nt_equal(rule_flags(&rules, "/etc/openvpn/ca=2Ecrt"), SANDBOX_OPTION_FILE);=

+    assert_int_equal(rule_flags(&rules, "/etc/openvpn/server=2Ecrt"), SAN=
DBOX_OPTION_FILE);
+    assert_int_equal(rule_flags(&rules, "/etc/openvpn/c=
rl=2Epem"), SANDBOX_OPTION_FILE);
+    assert_int_equal(rule_flags(&rules, =
"/etc/openvpn/ccd"), SANDBOX_OPTION_FILE);
+    assert_int_equal(rule_flags=
(&rules, "/etc/openvpn/tc=2Ekey"), SANDBOX_OPTION_FILE);
+    assert_int_eq=
ual(rule_flags(&rules, "/etc/openvpn/proxy-auth"), SANDBOX_OPTION_FILE);
+ =
   assert_int_equal(rule_flags(&rules, "/etc/openvpn/socks-auth"), SANDBOX_=
OPTION_FILE);
+    assert_int_equal(rule_flags(&rules, "/run/openvpn/status=
=2Elog"),
+                     SANDBOX_READ | SANDBOX_WRITE);
+    assert_=
int_equal(rule_flags(&rules, "/var/lib/openvpn/ipp=2Etxt"),
+              =
       SANDBOX_READ | SANDBOX_WRITE);
+    assert_int_equal(rule_flags(&rul=
es, "/run/openvpn/tmp"), SANDBOX_CREATE);
+
+    /* inline material and std=
in are never re-read, so never allowed */
+    assert_int_equal(rule_flags(=
&rules, "-----BEGIN PRIVATE KEY-----"), -1);
+    assert_int_equal(rule_fla=
gs(&rules, "inline tls-auth key"), -1);
+    assert_int_equal(rule_flags(&r=
ules, "user\npass"), -1);
+    assert_int_equal(rule_flags(&rules, "stdin")=
, -1);
+
+    for (size_t i =3D 0; i < rules=2Elen; ++i)
+    {
+        as=
sert_non_null(rules=2Erules[i]=2Epath);
+    }
+
+    assert_int_equal(rule=
_flags(&rules, "/etc/resolv=2Econf"),
+                     SANDBOX_READ | =
SANDBOX_REPLACEABLE);
+    assert_int_equal(rule_flags(&rules, "/dev/net/tu=
n"), SANDBOX_DEVICE);
+    /* the controlling terminal must never be writab=
le (TIOCSTI) */
+    assert_int_equal(rule_flags(&rules, "/dev/tty"), -1);
=
+
+    sandbox_rules_free(&rules);
+}
+
+/* Without a connection list, the =
single connection entry is used */
+void
+test_sandbox_build_rules_single_e=
ntry(void **state)
+{
+    struct options o;
+    struct sandbox_rules rule=
s =3D sandbox_rules_new();
+
+    CLEAR(o);
+    o=2Ece=2Etls_crypt_v2_file=
 =3D "/etc/openvpn/client-tc2=2Ekey";
+    sandbox_build_rules(&o, &rules);=

+
+    assert_int_equal(rule_flags(&rules, "/etc/openvpn/client-tc2=2Ekey"=
), SANDBOX_OPTION_FILE);
+    sandbox_rules_free(&rules);
+}
+
+#ifdef HAVE=
_LINUX_LANDLOCK_H
+
+#define CHILD_SKIP 77
+
+static char tmpdir[64];
+
+st=
atic void
+make_path(char *buf, size_t size, const char *name)
+{
+    snpr=
intf(buf, size, "%s/%s", tmpdir, name);
+}
+
+static void
+write_file(const=
 char *path, const char *content)
+{
+    FILE *fp =3D platform_fopen(path,=
 "w");
+    assert_non_null(fp);
+    assert_true(fputs(content, fp) >=3D 0=
);
+    int ret =3D fclose(fp);
+    assert_int_equal(ret, 0);
+}
+
+/* Ret=
urn 0 if open succeeds, otherwise errno */
+static int
+try_open(const char=
 *path, int flags)
+{
+    int fd =3D open(path, flags, 0600);
+    if (fd =
< 0)
+    {
+        return errno;
+    }
+    close(fd);
+    return 0;
+}=

+
+#define CHILD_CHECK(cond)                                              =
              \
+    do                                                    =
                           \
+    {                                        =
                                        \
+        if (!(cond))            =
                                                     \
+        {          =
                                                                  \
+      =
      fprintf(stderr, "child check failed at line %d: %s\n", __LINE__, #con=
d); \
+            _exit(1);                                               =
                 \
+        }                                              =
                              \
+    } while (0)
+
+/*
+ * Runs in a forked=
 child: restrict to the test rules, then check that
+ * exactly the allowed=
 access works=2E  The parent replaces a file between
+ * the two pipe hands=
hakes to exercise SANDBOX_REPLACEABLE=2E
+ */
+static void
+landlock_child(=
int to_parent, int from_parent)
+{
+    struct sandbox_rules rules =3D sand=
box_rules_new();
+    char allowed[128], denied[128], rwdir[128], newfile[1=
28], outside[128], status[128];
+    char link[128], realfile[128], conf[12=
8];
+    char c =3D 'x';
+
+    make_path(allowed, sizeof(allowed), "allowe=
d=2Etxt");
+    make_path(denied, sizeof(denied), "denied=2Etxt");
+    mak=
e_path(rwdir, sizeof(rwdir), "rw");
+    make_path(newfile, sizeof(newfile)=
, "rw/new=2Etxt");
+    make_path(outside, sizeof(outside), "outside=2Etxt"=
);
+    make_path(status, sizeof(status), "status=2Etxt");
+    make_path(l=
ink, sizeof(link), "link=2Econf");
+    make_path(realfile, sizeof(realfile=
), "real/resolv=2Econf");
+    make_path(conf, sizeof(conf), "conf/server=
=2Econf");
+
+    sandbox_rules_add(&rules, allowed, SANDBOX_READ);
+    sa=
ndbox_rules_add(&rules, conf, SANDBOX_OPTION_FILE);
+    sandbox_rules_add(=
&rules, status, SANDBOX_READ | SANDBOX_WRITE);
+    sandbox_rules_add(&rule=
s, rwdir, SANDBOX_CREATE);
+    sandbox_rules_add(&rules, link, SANDBOX_REA=
D | SANDBOX_REPLACEABLE);
+    sandbox_rules_add(&rules, "/nonexistent/path=
/is/skipped", SANDBOX_READ);
+
+    if (sandbox_landlock_restrict(&rules, M=
_WARN) < 0)
+    {
+        _exit(CHILD_SKIP);
+    }
+
+    /* read-only f=
ile: read yes, write no */
+    CHILD_CHECK(try_open(allowed, O_RDONLY) =3D=
=3D 0);
+    CHILD_CHECK(try_open(allowed, O_WRONLY) =3D=3D EACCES);
+
+   =
 /* status-like file: read, write and truncate */
+    CHILD_CHECK(try_open=
(status, O_RDWR | O_TRUNC) =3D=3D 0);
+
+    /* anything not listed is deni=
ed, including creating new files */
+    CHILD_CHECK(try_open(denied, O_RDO=
NLY) =3D=3D EACCES);
+    CHILD_CHECK(try_open(outside, O_WRONLY | O_CREAT)=
 =3D=3D EACCES);
+    CHILD_CHECK(try_open("/etc/passwd", O_RDONLY) =3D=3D =
EACCES);
+
+    /* create and remove files in a SANDBOX_CREATE directory */=

+    CHILD_CHECK(try_open(newfile, O_WRONLY | O_CREAT) =3D=3D 0);
+    CHI=
LD_CHECK(unlink(newfile) =3D=3D 0);
+    CHILD_CHECK(mkdir(newfile, 0700) !=
=3D 0 && errno =3D=3D EACCES);
+
+    /* executing anything is denied; if t=
he exec did succeed, the shell
+     * exits with 3 and the parent sees the=
 failure */
+    execl("/bin/sh", "sh", "-c", "exit 3", (char *)NULL);
+   =
 CHILD_CHECK(errno =3D=3D EACCES);
+
+    /* replaceable files (a symlink t=
o a file, and a plain file) stay
+     * readable, but not writable, after =
being replaced by rename */
+    CHILD_CHECK(try_open(link, O_RDONLY) =3D=
=3D 0);
+    CHILD_CHECK(try_open(conf, O_RDONLY) =3D=3D 0);
+    CHILD_CHE=
CK(write(to_parent, &c, 1) =3D=3D 1);
+    CHILD_CHECK(read(from_parent, &c=
, 1) =3D=3D 1);
+    CHILD_CHECK(try_open(link, O_RDONLY) =3D=3D 0);
+    C=
HILD_CHECK(try_open(realfile, O_WRONLY) =3D=3D EACCES);
+    CHILD_CHECK(tr=
y_open(conf, O_RDONLY) =3D=3D 0);
+    CHILD_CHECK(try_open(conf, O_WRONLY)=
 =3D=3D EACCES);
+
+    sandbox_rules_free(&rules);
+    _exit(0);
+}
+
+vo=
id
+test_sandbox_landlock_enforced(void **state)
+{
+    char path[128], pa=
th2[128];
+    int to_parent[2], from_parent[2];
+    char c;
+
+    if (!s=
andbox_type_supported(SANDBOX_LANDLOCK))
+    {
+        skip();
+    }
+
+=
    strcpy(tmpdir, "/tmp/ovpn-sandbox-XXXXXX");
+    assert_non_null(mkdtem=
p(tmpdir));
+
+    make_path(path, sizeof(path), "allowed=2Etxt");
+    wri=
te_file(path, "allowed\n");
+    make_path(path, sizeof(path), "denied=2Etx=
t");
+    write_file(path, "denied\n");
+    make_path(path, sizeof(path), =
"status=2Etxt");
+    write_file(path, "status\n");
+    make_path(path, si=
zeof(path), "rw");
+    assert_int_equal(mkdir(path, 0700), 0);
+    make_p=
ath(path, sizeof(path), "real");
+    assert_int_equal(mkdir(path, 0700), 0=
);
+    make_path(path, sizeof(path), "real/resolv=2Econf");
+    write_fil=
e(path, "nameserver 192=2E0=2E2=2E1\n");
+    make_path(path2, sizeof(path2=
), "link=2Econf");
+    assert_int_equal(symlink(path, path2), 0);
+    mak=
e_path(path, sizeof(path), "conf");
+    assert_int_equal(mkdir(path, 0700)=
, 0);
+    make_path(path, sizeof(path), "conf/server=2Econf");
+    write_=
file(path, "verb 3\n");
+
+    assert_int_equal(pipe(to_parent), 0);
+    a=
ssert_int_equal(pipe(from_parent), 0);
+
+    pid_t pid =3D fork();
+    as=
sert_true(pid >=3D 0);
+    if (pid =3D=3D 0)
+    {
+        close(to_pare=
nt[0]);
+        close(from_parent[1]);
+        landlock_child(to_parent[1=
], from_parent[0]);
+    }
+
+    /* close our copies of the child's ends, =
so that a read returns EOF
+     * instead of blocking if the child exits e=
arly */
+    close(to_parent[1]);
+    close(from_parent[0]);
+
+    /* rep=
lace real/resolv=2Econf with a new inode, like systemd-resolved */
+    int=
 replaced =3D 0;
+    if (read(to_parent[0], &c, 1) =3D=3D 1)
+    {
+     =
   make_path(path, sizeof(path), "real/resolv=2Econf=2Enew");
+        writ=
e_file(path, "nameserver 192=2E0=2E2=2E2\n");
+        make_path(path2, siz=
eof(path2), "real/resolv=2Econf");
+        replaced =3D rename(path, path2=
) =3D=3D 0;
+
+        /* and the config file, like an editor or sed -i wou=
ld */
+        make_path(path, sizeof(path), "conf/server=2Econf=2Enew");
+=
        write_file(path, "verb 4\n");
+        make_path(path2, sizeof(path=
2), "conf/server=2Econf");
+        replaced =3D replaced && rename(path, p=
ath2) =3D=3D 0;
+        assert_int_equal(write(from_parent[1], &c, 1), 1);=

+    }
+
+    int status;
+    close(from_parent[1]);
+    assert_int_equa=
l(waitpid(pid, &status, 0), pid);
+    close(to_parent[0]);
+
+    /* clean=
 up */
+    const char *files[] =3D { "allowed=2Etxt", "denied=2Etxt", "sta=
tus=2Etxt", "link=2Econf",
+                            "real/resolv=2Econf=
", "rw/new=2Etxt", "conf/server=2Econf" };
+    for (size_t i =3D 0; i < SI=
ZE(files); ++i)
+    {
+        make_path(path, sizeof(path), files[i]);
+ =
       unlink(path);
+    }
+    make_path(path, sizeof(path), "real");
+  =
  rmdir(path);
+    make_path(path, sizeof(path), "conf");
+    rmdir(path)=
;
+    make_path(path, sizeof(path), "rw");
+    rmdir(path);
+    rmdir(tm=
pdir);
+
+    assert_true(WIFEXITED(status));
+    if (WEXITSTATUS(status) =
=3D=3D CHILD_SKIP)
+    {
+        /* kernel without Landlock support */
+ =
       skip();
+    }
+    assert_int_equal(WEXITSTATUS(status), 0);
+    a=
ssert_true(replaced);
+}
+#endif /* ifdef HAVE_LINUX_LANDLOCK_H */
+
+#endi=
f /* ifdef TARGET_LINUX */
diff --git a/tests/unit_tests/openvpn/test_sandb=
ox=2Eh b/tests/unit_tests/openvpn/test_sandbox=2Eh
new file mode 100644
ind=
ex 0000000=2E=2Eb09650c
--- /dev/null
+++ b/tests/unit_tests/openvpn/test_s=
andbox=2Eh
@@ -0,0 +1,43 @@
+/*
+ *  OpenVPN -- An application to securely =
tunnel IP networks
+ *             over a single UDP port, with support for=
 SSL/TLS-based
+ *             session authentication and key exchange,
+ *=
             packet encryption, packet authentication, and
+ *             =
packet compression=2E
+ *
+ *  Copyright (C) 2026 Robson Pereira <robsonapw=
ork@gmail=2Ecom>
+ *
+ *  This program is free software; you can redistribu=
te it and/or modify
+ *  it under the terms of the GNU General Public Licen=
se version 2
+ *  as published by the Free Software Foundation=2E
+ *
+ *  =
This program is distributed in the hope that it will be useful,
+ *  but WI=
THOUT ANY WARRANTY; without even the implied warranty of
+ *  MERCHANTABILI=
TY or FITNESS FOR A PARTICULAR PURPOSE=2E  See the
+ *  GNU General Public =
License for more details=2E
+ *
+ *  You should have received a copy of the=
 GNU General Public License along
+ *  with this program; if not, see <http=
s://www=2Egnu=2Eorg/licenses/>=2E
+ */
+
+#ifndef TEST_SANDBOX_H
+#define T=
EST_SANDBOX_H
+
+/* --sandbox tests, run by the test_misc driver */
+
+void=
 test_sandbox_parse_type(void **state);
+
+#ifdef TARGET_LINUX
+void test_s=
andbox_rules_add_grows(void **state);
+
+void test_sandbox_build_rules_from=
_options(void **state);
+
+void test_sandbox_build_rules_single_entry(void =
**state);
+
+#ifdef HAVE_LINUX_LANDLOCK_H
+void test_sandbox_landlock_enfor=
ced(void **state);
+
+#endif
+#endif /* ifdef TARGET_LINUX */
+
+#endif /* =
TEST_SANDBOX_H */

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/open=
vpn/+/2452?usp=3Demail
To unsubscribe, or for help writing mail filters, vi=
sit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType=
: newpatchset
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-I=
d: I58edd336b1e188c82483bb1ae09480c7095378c8
Gerrit-Change-Number: 2452
Ger=
rit-PatchSet: 2
Gerrit-Owner: Frank Lichtenheld <frank@lichtenheld=2Ecom>
G=
errit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: =
Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-CC: openvpn-devel <openv=
pn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-op=
envpn@rfc2549=2Eorg>
Gerrit-Attention: Frank Lichtenheld <frank@lichtenheld=
=2Ecom>

--dRLgF+RLGPQ=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Frank Lichtenheld=2E </p>
<p>Frank Lich=
tenheld <strong>uploaded patch set #2</strong> to this change=2E</p><p><a h=
ref=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2452?usp=3Demail">View Ch=
ange</a></p><p>The following approvals got outdated and were removed:
Code-=
Review-1 by Frank Lichtenheld</p><pre class=3D"blocks" style=3D"font-family=
: monospace,monospace; white-space: pre-wrap;">Add optional Landlock filesy=
stem sandbox (--sandbox landlock)<br><br>Add a new option, --sandbox landlo=
ck, that uses Landlock (Linux 5=2E13+)<br>to restrict filesystem access aft=
er initialization to the files OpenVPN<br>still needs=2E It is applied once=
 in do_uid_gid_chroot(), after --user,<br>--group, --chroot and --setcon, s=
o it covers the same window as the<br>privilege drop and stays in effect ac=
ross SIGUSR1 and SIGHUP restarts=2E<br><br>The allowlist is derived from th=
e options in use: the config file, TLS<br>files, the CRL, credential files,=
 --client-config-dir, the --status and<br>--ifconfig-pool-persist files and=
 --tmp-dir, plus the system files<br>needed for name resolution, time zones=
, loading shared libraries and<br>reopening the tun device=2E Everything el=
se becomes inaccessible,<br>including executing any program=2E Inline files=
 are not included=2E<br><br>Files named by options are commonly replaced by=
 rename (a renewed CRL,<br>a config file saved by an editor), and Landlock =
rules are bound to<br>inodes=2E A rule for the file alone would break CRL r=
eloads after every<br>renewal and SIGHUP after every config edit, so read a=
ccess is granted<br>to the directory holding each such file instead, except=
 for files that<br>live directly in / or /etc=2E<br><br>Following OpenSSH, =
the code is split into a rule list with abstract<br>access flags and a back=
end that applies it, and the option takes the<br>backend name, so that othe=
r mechanisms (e=2Eg=2E on macOS) can be added<br>later without new options=
=2E As Landlock is the only backend so far, the<br>rule list is only built =
on Linux=2E Also like OpenSSH&#39;s monitor, work that<br>needs privileges =
stays outside the sandbox: with --sandbox the existing<br>dns-updown runner=
 is always used, and it is started before privileges<br>are dropped, so DNS=
 settings can still be applied and reverted=2E<br><br>Restrictions in this =
first step:<br><br> - --sandbox is refused together with --script-security =
2 or higher and<br>   with --plugin, as those would run inside the sandbox =
with<br>   no_new_privs set, which breaks setuid helpers such as sudo<br> -=
 it is refused in --enable-iproute2 builds, which execute ip(8)<br> - a ker=
nel without Landlock support is a fatal error rather than a<br>   warning, =
since the user explicitly asked for the sandbox<br><br>New unit tests in th=
e test_misc driver cover parsing the --sandbox<br>argument, building the ru=
le list from options, and applying a real<br>Landlock ruleset in a forked c=
hild, checking allowed and denied reads,<br>writes, file creation, executio=
n, and files replaced by rename=2E The<br>Landlock part is skipped on kerne=
ls without Landlock support=2E<br><br>Assisted-by: Claude Code:claude-opus-=
5-5<br>Change-Id: I58edd336b1e188c82483bb1ae09480c7095378c8<br>Signed-off-b=
y: Robson Pereira &lt;robsonapwork@gmail=2Ecom&gt;<br>---<br>M CMakeLists=
=2Etxt<br>M Changes=2Emd<br>M config=2Eh=2Ecmake=2Ein<br>M configure=2Eac<b=
r>M doc/man-sections/generic-options=2Erst<br>M src/openvpn/Makefile=2Eam<b=
r>M src/openvpn/dns=2Ec<br>M src/openvpn/dns=2Eh<br>M src/openvpn/init=2Ec<=
br>M src/openvpn/options=2Ec<br>M src/openvpn/options=2Eh<br>A src/openvpn/=
sandbox=2Ec<br>A src/openvpn/sandbox=2Eh<br>M tests/unit_tests/openvpn/Make=
file=2Eam<br>M tests/unit_tests/openvpn/test_misc=2Ec<br>A tests/unit_tests=
/openvpn/test_sandbox=2Ec<br>A tests/unit_tests/openvpn/test_sandbox=2Eh<br=
>17 files changed, 1,389 insertions(+), 3 deletions(-)<br><br></pre><pre cl=
ass=3D"blocks" style=3D"font-family: monospace,monospace; white-space: pre-=
wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/52/=
2452/2</pre><pre style=3D"font-family: monospace,monospace; white-space: pr=
e-wrap;"><span>diff --git a/CMakeLists=2Etxt b/CMakeLists=2Etxt</span><br><=
span>index 97aa81b=2E=2E2f6e354 100644</span><br><span>--- a/CMakeLists=2Et=
xt</span><br><span>+++ b/CMakeLists=2Etxt</span><br><span>@@ -294,6 +294,7 =
@@</span><br><span> check_include_files(&quot;${NETEXTRA};resolv=2Eh&quot; =
HAVE_RESOLV_H)</span><br><span> check_include_files(sys/ioctl=2Eh HAVE_SYS_=
IOCTL_H)</span><br><span> check_include_files(sys/inotify=2Eh HAVE_SYS_INOT=
IFY_H)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+check_include=
_files(linux/landlock=2Eh HAVE_LINUX_LANDLOCK_H)</span><br><span> check_inc=
lude_files(&quot;${NETEXTRA};sys/uio=2Eh&quot; HAVE_SYS_UIO_H)</span><br><s=
pan> check_include_files(sys/un=2Eh HAVE_SYS_UN_H)</span><br><span> check_i=
nclude_files(sys/wait=2Eh HAVE_SYS_WAIT_H)</span><br><span>@@ -601,6 +602,8=
 @@</span><br><span>     src/openvpn/route=2Eh</span><br><span>     src/ope=
nvpn/run_command=2Ec</span><br><span>     src/openvpn/run_command=2Eh</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    src/openvpn/sandbox=
=2Ec</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    src/openvpn=
/sandbox=2Eh</span><br><span>     src/openvpn/schedule=2Ec</span><br><span>=
     src/openvpn/schedule=2Eh</span><br><span>     src/openvpn/session_id=
=2Ec</span><br><span>@@ -875,9 +878,11 @@</span><br><span> </span><br><span=
>     target_sources(test_misc PRIVATE</span><br><span>         tests/unit_=
tests/openvpn/mock_get_random=2Ec</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+        tests/unit_tests/openvpn/test_sandbox=2Ec</span><br><=
span>         tests/unit_tests/openvpn/test_schedule=2Ec</span><br><span>  =
       src/openvpn/options_util=2Ec</span><br><span>         src/openvpn/ot=
ime=2Ec</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        src/=
openvpn/sandbox=2Ec</span><br><span>         src/openvpn/ssl_util=2Ec</span=
><br><span>         src/openvpn/list=2Ec</span><br><span>         src/openv=
pn/session_id=2Ec</span><br><span>diff --git a/Changes=2Emd b/Changes=2Emd<=
/span><br><span>index a2f2a69=2E=2E144dae1 100644</span><br><span>--- a/Cha=
nges=2Emd</span><br><span>+++ b/Changes=2Emd</span><br><span>@@ -1,5 +1,14 =
@@</span><br><span> # Overview of changes in 2=2E8</span><br><span> </span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+## New features</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+* **Optional filesystem sandbox on Linux (`--sand=
box landlock`)**</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+  The new `--sandbox l=
andlock` option uses Landlock to restrict OpenVPN,</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+  after initialization, to the files it stil=
l needs=2E The list of files is</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+  derived from the options in use=2E It cannot be combined with=
 user-defined</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  scri=
pts or plugins yet=2E See `--sandbox` in the manual for details=2E</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span> ## User-vi=
sible Changes</span><br><span> </span><br><span> * **Parsing Distinguished =
Names in certificates**</span><br><span>diff --git a/config=2Eh=2Ecmake=2Ei=
n b/config=2Eh=2Ecmake=2Ein</span><br><span>index aa21532=2E=2Ea102851 1006=
44</span><br><span>--- a/config=2Eh=2Ecmake=2Ein</span><br><span>+++ b/conf=
ig=2Eh=2Ecmake=2Ein</span><br><span>@@ -291,6 +291,9 @@</span><br><span> /*=
 Define to 1 if you have the &lt;sys/inotify=2Eh&gt; header file=2E */</spa=
n><br><span> #cmakedefine HAVE_SYS_INOTIFY_H</span><br><span> </span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+/* Define to 1 if you have the &=
lt;linux/landlock=2Eh&gt; header file=2E */</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+#cmakedefine HAVE_LINUX_LANDLOCK_H</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+</span><br><span> /* Define to 1 if =
you have the &lt;sys/ioctl=2Eh&gt; header file=2E */</span><br><span> #cmak=
edefine HAVE_SYS_IOCTL_H</span><br><span> </span><br><span>diff --git a/con=
figure=2Eac b/configure=2Eac</span><br><span>index 803498d=2E=2E5b026e1 100=
644</span><br><span>--- a/configure=2Eac</span><br><span>+++ b/configure=2E=
ac</span><br><span>@@ -619,6 +619,7 @@</span><br><span> 	],</span><br><span=
> 	[have_tap_header=3D&quot;yes&quot;]</span><br><span> )</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+AC_CHECK_HEADERS([linux/landlock=2Eh]=
)</span><br><span> CFLAGS=3D&quot;${old_CFLAGS}&quot;</span><br><span> test=
 &quot;${have_tap_header}&quot; =3D &quot;yes&quot; || AC_MSG_ERROR([no tap=
 header could be found])</span><br><span> </span><br><span>diff --git a/doc=
/man-sections/generic-options=2Erst b/doc/man-sections/generic-options=2Ers=
t</span><br><span>index 17e4372=2E=2E18d7dc9 100644</span><br><span>--- a/d=
oc/man-sections/generic-options=2Erst</span><br><span>+++ b/doc/man-section=
s/generic-options=2Erst</span><br><span>@@ -339,6 +339,70 @@</span><br><spa=
n>   Please note the single quote marks and the escaping of the backslashes=
</span><br><span>   (``\\``) and the space character=2E</span><br><span> </=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+--sandbox type</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+  Restrict OpenVPN after i=
nitialization so that it can only access the</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+  files it still needs=2E ``type`` selects the mec=
hanism=2E The only type</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+  supported so far is ``landlock``, which needs Linux 5=2E13 or later w=
ith</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  Landlock enabl=
ed (see the ``lsm=3D`` kernel parameter)=2E</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+  The sandbox is applied once, at the same point as ``--user``,</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+  ``--group``, ``--chroot`=
` and ``--setcon``: after initialization, or</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+  after the first successful connection with ``--c=
lient``, ``--pull`` or</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+  ``--up-delay``=2E It stays in effect for the lifetime of the process,<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+  including ``SIGUSR=
1`` and ``SIGHUP`` restarts, and is inherited by child</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+  processes=2E If the sandbox cannot be =
applied, for example because the</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+  kernel lacks Landlock support, OpenVPN exits instead of cont=
inuing</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  without it=
=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+  The files that remain accessible =
are derived from the options in use:</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
- read: the configuration file, ``--ca``, ``--capath``, ``--cert``,</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    ``--extra-certs``, ``--=
key``, ``--pkcs12``, ``--dh``, ``--askpass``,</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    ``--tls-auth``, ``--tls-crypt``, ``--tls-cryp=
t-v2``, ``--crl-verify``,</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    ``--auth-user-pass``, ``--auth-gen-token-secret``, the ``--manage=
ment``</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    password =
file, proxy credential files and ``--client-config-dir``=2E</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    Files given inline or as ``stdi=
n`` are read only once and are not</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    included=2E</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    Beca=
use such files are often updated by replacing them with a new</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    file (a renewed CRL, a certif=
icate renewed before ``SIGHUP``, or a</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    configuration file saved by an editor), read access i=
s granted to the</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 directory containing each file, including everything below it, rather</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    than to the file alo=
ne=2E Files located directly in ``/`` or ``/etc``</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    are the exception: only the file itself i=
s accessible=2E Keeping</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    OpenVPN&#39;s files in a directory of their own, such as</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    ``/etc/openvpn/server``, k=
eeps this access narrow=2E</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+  - read and write: ``--status`` and ``--ifconfig-pool-persist``=2E<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+  - create and remov=
e files in: ``--tmp-dir``, ``--tls-export-cert`` and</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    the ``--port-share`` journal director=
y=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  - system file=
s: those needed for name resolution (``/etc/resolv=2Econf``,</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    ``/etc/hosts``, ``/etc/nsswitc=
h=2Econf``, ``/etc/gai=2Econf``,</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    ``/etc/host=2Econf``, ``/etc/services``), time zone data, =
shared</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    libraries=
, ``/dev/null``, ``/dev/random``, ``/dev/urandom``,</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    ``/dev/net/tun`` and ``/sys/module/ov=
pn`` (checked for DCO support)=2E</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  Not=
hing else can be read, written or executed=2E Files that were already</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+  open when the sandbox w=
as applied, such as the ``--log`` file, remain</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+  usable=2E With ``--chroot``, paths are resolve=
d inside the chroot=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  Limitations:</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+  - ``--sandbox`` cannot be combined wit=
h ``--script-security 2`` or</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    higher, or with ``--plugin``=2E The default ``--dns-updown`` c=
ommand</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    still wor=
ks: it is run by a helper process that is started before the</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    sandbox is applied and keeps t=
he original privileges=2E</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+  - ``SIGHUP`` re-reads the configuration file, but only files that w=
ere</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    accessible w=
hen the sandbox was applied can be opened=2E Configuration</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    changes that refer to files in o=
ther directories need a full restart=2E</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+  - If ``/etc/resolv=2Econf`` or ``/etc/hosts`` is repl=
aced by a new file</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   while OpenVPN runs, the new file cannot be read=2E When the file is a</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    symbolic link to a=
 file outside ``/etc``, as with systemd-resolved,</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    the directory holding that file is made r=
eadable instead, so such</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    updates are picked up=2E</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+  - Interactive prompts after initialization (e=2Eg=2E ``--au=
th-retry</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    interac=
t``) can use the standard input that is already open, but</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    ``/dev/tty`` is not accessible=2E=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span> -=
-setcon context</span><br><span>   Apply SELinux ``context`` after initiali=
zation=2E This essentially</span><br><span>   provides the ability to restr=
ict OpenVPN&#39;s rights to only network I/O</span><br><span>diff --git a/s=
rc/openvpn/Makefile=2Eam b/src/openvpn/Makefile=2Eam</span><br><span>index =
4c8edea=2E=2Ea4e5d38 100644</span><br><span>--- a/src/openvpn/Makefile=2Eam=
</span><br><span>+++ b/src/openvpn/Makefile=2Eam</span><br><span>@@ -133,6 =
+133,7 @@</span><br><span> 	resolve=2Ec resolve=2Eh \</span><br><span> 	rou=
te=2Ec route=2Eh \</span><br><span> 	run_command=2Ec run_command=2Eh \</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+	sandbox=2Ec sandbox=2Eh=
 \</span><br><span> 	schedule=2Ec schedule=2Eh \</span><br><span> 	session_=
id=2Ec session_id=2Eh \</span><br><span> 	shaper=2Ec shaper=2Eh \</span><br=
><span>diff --git a/src/openvpn/dns=2Ec b/src/openvpn/dns=2Ec</span><br><sp=
an>index 1467aae=2E=2Eaf72b7b 100644</span><br><span>--- a/src/openvpn/dns=
=2Ec</span><br><span>+++ b/src/openvpn/dns=2Ec</span><br><span>@@ -1016,6 +=
1016,15 @@</span><br><span>     msg(M_INFO, &quot;dns %s command exited wit=
h status %d&quot;, up ? &quot;up&quot; : &quot;down&quot;, status);</span><=
br><span> }</span><br><span> </span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+dns_u=
pdown_runner_start(struct options *o, struct dns_updown_runner_info *duri)<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    if (o-&gt;dns_options=2Eupdown &am=
p;&amp; duri-&gt;required &amp;&amp; duri-&gt;pid &lt; 1)</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+        run_updown_runner(o, duri);</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+</span><br><span> #endif /* _WIN32 */</span><br><span> </span><br><=
span> void</span><br><span>diff --git a/src/openvpn/dns=2Eh b/src/openvpn/d=
ns=2Eh</span><br><span>index 2c20b0e=2E=2Eadd8d46 100644</span><br><span>--=
- a/src/openvpn/dns=2Eh</span><br><span>+++ b/src/openvpn/dns=2Eh</span><br=
><span>@@ -202,6 +202,19 @@</span><br><span> void run_dns_up_down(bool up, =
struct options *o, const struct tuntap *tt,</span><br><span>               =
       struct dns_updown_runner_info *duri);</span><br><span> </span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+#if !defined(_WIN32)</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+/**</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+ * Start the privileged dns-updown runner proce=
ss now, if one is required</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+ * and not running yet=2E  Used before the process drops privileges =
or enters</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * a sandb=
ox, so that the runner keeps the rights it needs to apply and</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+ * revert DNS settings for the li=
fetime of the process=2E</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+ *</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * @param   =
o           Pointer to the program options</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+ * @param   duri        Pointer to the updown runner=
 info struct</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ */</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+void dns_updown_runner_=
start(struct options *o, struct dns_updown_runner_info *duri);</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+</span><br><span> /**</span><br><span>  * Pri=
nts configured DNS options=2E</span><br><span>  *</span><br><span>diff --gi=
t a/src/openvpn/init=2Ec b/src/openvpn/init=2Ec</span><br><span>index fdb26=
ab=2E=2Ea70a85c 100644</span><br><span>--- a/src/openvpn/init=2Ec</span><br=
><span>+++ b/src/openvpn/init=2Ec</span><br><span>@@ -1141,6 +1141,16 @@</s=
pan><br><span> </span><br><span>     if (c0 &amp;&amp; !c0-&gt;uid_gid_chro=
ot_set)</span><br><span>     {</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+#if !defined(_WIN32)</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+        /* Start the privileged dns-updown runner before giving=
 up any</span><br><span style=3D"color: hsl(120, 100%, 40%);">+         * r=
ights, so that DNS settings can be reverted later even from</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+         * inside the sandbox=2E */=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        if (no_dela=
y &amp;&amp; c-&gt;options=2Esandbox !=3D SANDBOX_NONE)</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+            dns_updown_runner_start(&amp;c-&gt;op=
tions, &amp;c-&gt;persist=2Eduri);</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+        }</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+#endif</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><=
br><span>         /* chroot if requested */</span><br><span>         if (c-=
&gt;options=2Echroot_dir)</span><br><span>         {</span><br><span>@@ -11=
95,6 +1205,20 @@</span><br><span>         }</span><br><span> #endif</span><=
br><span> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+        /=
* Restrict filesystem access last, so that it covers the same</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+         * window as the privileg=
e drop and paths resolve inside a chroot=2E */</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+        if (c-&gt;options=2Esandbox !=3D SANDBOX=
_NONE)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        {</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+            if (no_dela=
y)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            {</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+                sandbox=
_apply(&amp;c-&gt;options);</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+            }</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+            else if (c-&gt;first_time)</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+            {</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+                msg(M_INFO, &quot;NOTE: sandbox %s&quot;, wh=
y_not);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            =
}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span>         /*=
 Privileges are going to be dropped by now (if requested), be sure</span><b=
r><span>          * to prevent any future privilege dropping attempts from =
now on=2E</span><br><span>          */</span><br><span>@@ -3779,8 +3803,10 =
@@</span><br><span> </span><br><span>         c0-&gt;uid_gid_specified =3D =
user_defined || group_defined;</span><br><span> </span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-        /* fork the dns script runner to preserv=
e root? */</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        c-&=
gt;persist=2Eduri=2Erequired =3D user_defined;</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+        /* fork the dns script runner to preserv=
e root? With --sandbox it</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+         * is always needed, as the sandboxed process cannot run the<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+         * dns-updow=
n command itself=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+        c-&gt;persist=2Eduri=2Erequired =3D user_defined || c-&gt;option=
s=2Esandbox !=3D SANDBOX_NONE;</span><br><span> </span><br><span>         /=
* perform postponed chdir if --daemon */</span><br><span>         if (c-&gt=
;did_we_daemonize &amp;&amp; c-&gt;options=2Ecd_dir =3D=3D NULL)</span><br>=
<span>diff --git a/src/openvpn/options=2Ec b/src/openvpn/options=2Ec</span>=
<br><span>index 68d8062=2E=2E0bb5031 100644</span><br><span>--- a/src/openv=
pn/options=2Ec</span><br><span>+++ b/src/openvpn/options=2Ec</span><br><spa=
n>@@ -354,6 +354,8 @@</span><br><span> #ifdef ENABLE_SELINUX</span><br><spa=
n>     &quot;--setcon context: Apply this SELinux context after initializat=
ion=2E\n&quot;</span><br><span> #endif</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    &quot;--sandbox type  : Restrict filesystem access a=
fter initialization to the\n&quot;</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    &quot;                  files OpenVPN still needs=2E typ=
e: landlock (Linux)\n&quot;</span><br><span>     &quot;--cd dir        : Ch=
ange to this directory before initialization=2E\n&quot;</span><br><span>   =
  &quot;--daemon [name] : Become a daemon after initialization=2E\n&quot;</=
span><br><span>     &quot;                  The optional &#39;name&#39; par=
ameter will be passed\n&quot;</span><br><span>@@ -2559,6 +2561,27 @@</span>=
<br><span>             o-&gt;handshake_window, o-&gt;tls_timeout);</span><b=
r><span>     }</span><br><span> </span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    if (o-&gt;sandbox !=3D SANDBOX_NONE)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+        /* User scripts and plugins would run inside th=
e sandbox, and with</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
         * no_new_privs set setuid helpers like sudo stop working=2E Refuse=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+         * the comb=
ination instead of failing later at runtime=2E */</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+        if (script_security() &gt;=3D SSEC_SC=
RIPTS)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        {</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+            msg(M_USAGE=
, &quot;--sandbox cannot be combined with --script-security 2 or higher; &q=
uot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+               =
          &quot;user-defined scripts are not supported in the sandbox yet&q=
uot;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+        if (o-&gt;plugi=
n_list)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        {</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+            msg(M_USAG=
E, &quot;--sandbox cannot be combined with --plugin&quot;);</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+#ifdef ENABLE_IPROUTE</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        msg(M_USAGE, &quot;--sandbox is n=
ot supported by builds that use the iproute2 binary &quot;</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+                     &quot;(--enable=
-iproute2), as route and address changes on restart &quot;</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+                     &quot;need to e=
xecute it&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#e=
ndif</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span>     if (dco=
_enabled(o))</span><br><span>     {</span><br><span>         if (o-&gt;enab=
le_c2c)</span><br><span>@@ -4665,6 +4688,25 @@</span><br><span>         VER=
IFY_PERMISSION(OPT_P_GENERAL);</span><br><span>         options-&gt;chroot_=
dir =3D p[1];</span><br><span>     }</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    else if (streq(p[0], &quot;sandbox&quot;) &amp;&amp; p=
[1] &amp;&amp; !p[2])</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        enum=
 sandbox_type type;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        VERIFY_PERM=
ISSION(OPT_P_GENERAL);</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+        if (!sandbox_parse_type(p[1], &amp;type))</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+            msg(msglevel, &quot;--sandbox: unknown =
sandbox type &#39;%s&#39;, supported types: landlock&quot;,</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+                p[1]);</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+            goto err;</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+        if (!sandbox_type_supported(type=
))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        {</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+            msg(msglevel, &=
quot;--sandbox %s is not supported on this platform or by this build&quot;,=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+                p[1=
]);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            goto=
 err;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+        options-&gt;sand=
box =3D type;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }<=
/span><br><span>     else if (streq(p[0], &quot;cd&quot;) &amp;&amp; p[1] &=
amp;&amp; !p[2])</span><br><span>     {</span><br><span>         VERIFY_PER=
MISSION(OPT_P_GENERAL);</span><br><span>diff --git a/src/openvpn/options=2E=
h b/src/openvpn/options=2Eh</span><br><span>index 0112c5f=2E=2E7701efa 1006=
44</span><br><span>--- a/src/openvpn/options=2Eh</span><br><span>+++ b/src/=
openvpn/options=2Eh</span><br><span>@@ -42,6 +42,7 @@</span><br><span> #inc=
lude &quot;clinat=2Eh&quot;</span><br><span> #include &quot;crypto_backend=
=2Eh&quot;</span><br><span> #include &quot;dns=2Eh&quot;</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+#include &quot;sandbox=2Eh&quot;</span=
><br><span> </span><br><span> </span><br><span> /*</span><br><span>@@ -382,=
6 +383,7 @@</span><br><span>     const char *groupname;</span><br><span>   =
  const char *chroot_dir;</span><br><span>     const char *cd_dir;</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    enum sandbox_type sandbo=
x;</span><br><span> #ifdef ENABLE_SELINUX</span><br><span>     char *selinu=
x_context;</span><br><span> #endif</span><br><span>diff --git a/src/openvpn=
/sandbox=2Ec b/src/openvpn/sandbox=2Ec</span><br><span>new file mode 100644=
</span><br><span>index 0000000=2E=2Ed2316ad</span><br><span>--- /dev/null</=
span><br><span>+++ b/src/openvpn/sandbox=2Ec</span><br><span>@@ -0,0 +1,569=
 @@</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/*</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+ *  OpenVPN -- An application to =
securely tunnel IP networks</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+ *             over a single TCP/UDP port, with support for SSL/TLS=
-based</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *           =
  session authentication and key exchange,</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+ *             packet encryption, packet authenticat=
ion, and</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *         =
    packet compression=2E</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+ *</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  Copyrig=
ht (C) 2026 Robson Pereira &lt;robsonapwork@gmail=2Ecom&gt;</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+ *  This program is free software; you can redistrib=
ute it and/or modify</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+ *  it under the terms of the GNU General Public License version 2</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+ *  as published by the Fre=
e Software Foundation=2E</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+ *</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  This pro=
gram is distributed in the hope that it will be useful,</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+ *  but WITHOUT ANY WARRANTY; without e=
ven the implied warranty of</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+ *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE=2E  See the=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  GNU General Pub=
lic License for more details=2E</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+ *</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  Y=
ou should have received a copy of the GNU General Public License along</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  with this program; i=
f not, see &lt;https://www=2Egnu=2Eorg/licenses/&gt;=2E</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+ */</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+#ifdef HAVE_CONFIG_H</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+#include &quot;config=2Eh&quot;</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+#endif</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#include &quot;sys=
head=2Eh&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+#include &quot;sandbox=
=2Eh&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#include =
&quot;buffer=2Eh&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+#include &quot;options=2Eh&quot;</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+#include &quot;platform=2Eh&quot;</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+#include &quot;memdbg=2Eh&quot;</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+#if defined(TARGET_LINUX) &amp;&amp; defined(HAVE_LINUX_LANDLOCK_H)</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+#include &lt;linux/land=
lock=2Eh&gt;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#includ=
e &lt;sys/prctl=2Eh&gt;</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+#include &lt;sys/syscall=2Eh&gt;</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+#if defined(__NR_landlock_create_ruleset) &amp;&amp; defin=
ed(__NR_landlock_add_rule) \</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    &amp;&amp; defined(__NR_landlock_restrict_self)</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+#define HAVE_LANDLOCK 1</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+bool</span><br><span style=3D"color: hsl(120, 100%, 40%);">+sandbox_parse=
_type(const char *name, enum sandbox_type *type)</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    if (streq(name, &quot;landlock&quot;))</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+        *type =3D SANDBOX_LANDLOCK;</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+        return true;</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    return false;</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+const char *</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+sandbox_type_name(enum =
sandbox_type type)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    switch (type)</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+        case SANDBOX_LANDLOCK:</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+            return &quot=
;landlock&quot;;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+        case SANDBOX_N=
ONE:</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        default=
:</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            return=
 &quot;none&quot;;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+bool</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+sandbox_type_supported(enum sandbox_type type)</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    switch (type)</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+        case SANDBOX_NONE:</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+            return true;</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
  case SANDBOX_LANDLOCK:</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+#ifdef HAVE_LANDLOCK</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+            return true;</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+#else</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
         return false;</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+#endif</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+        default:</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+            return false;</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#i=
fdef TARGET_LINUX</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+struct sandbox_rules<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+sandbox_rules_new(vo=
id)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    struct sandbox_rules rules =3D=
 { =2Egc =3D gc_new() };</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    return rules;</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+void</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+sandbox_rules_free(struct sandbox_rules *rules)</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    gc_free(&amp;rules-&gt;gc);</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    rules-&gt;rules =3D NUL=
L;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    rules-&gt;len=
 =3D 0;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    rules-&g=
t;capacity =3D 0;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+void</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+sandbox_rules_add(struct sandbox_rules *rules, const c=
har *path, unsigned int flags)</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if =
(!path)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+        return;</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    if (rules-&gt;len =3D=3D rules-&gt;capacity)</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+        size_t capacity =3D rules-&gt;capacity ?=
 rules-&gt;capacity * 2 : 32;</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+        struct sandbox_rule *grown =3D gc_malloc(capacity * sizeo=
f(*grown), true, &amp;rules-&gt;gc);</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+        if (rules-&gt;len)</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+        {</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+            memcpy(grown, rules-&gt;rules, rules-&gt;len * si=
zeof(*grown));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
   }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        rules-&=
gt;rules =3D grown;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
        rules-&gt;capacity =3D capacity;</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    rules-&g=
t;rules[rules-&gt;len]=2Epath =3D path;</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    rules-&gt;rules[rules-&gt;len]=2Eflags =3D flags;</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    rules-&gt;len++;<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+/**</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+ * Add a file named by an option, unless it was given inline or as &quot;=
stdin&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * (both=
 are read once at startup and never again)=2E</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+ */</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+static void</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+add_option_file(struct sandbox_rules *rules, const char *file, bool is_in=
line,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+              =
  unsigned int flags)</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (file &am=
p;&amp; !is_inline &amp;&amp; !streq(file, &quot;stdin&quot;))</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+        sandbox_rules_add(rules, file, flags);=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+static void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+add=
_connection_entry(struct sandbox_rules *rules, const struct connection_entr=
y *ce)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    /* tls-auth/tls-crypt keys =
are read again on SIGHUP */</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    add_option_file(rules, ce-&gt;tls_auth_file, ce-&gt;tls_auth_fi=
le_inline, SANDBOX_OPTION_FILE);</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    add_option_file(rules, ce-&gt;tls_crypt_file, ce-&gt;tls_c=
rypt_file_inline, SANDBOX_OPTION_FILE);</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    add_option_file(rules, ce-&gt;tls_crypt_v2_file, ce=
-&gt;tls_crypt_v2_file_inline, SANDBOX_OPTION_FILE);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    /* proxy credentials are read on every (re)connect */</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (ce-&gt;http_pr=
oxy_options)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+        const struct =
http_proxy_options *hpo =3D ce-&gt;http_proxy_options;</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+        add_option_file(rules, hpo-&gt;a=
uth_file, false, SANDBOX_OPTION_FILE);</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+        add_option_file(rules, hpo-&gt;auth_file_up, hpo=
-&gt;inline_creds, SANDBOX_OPTION_FILE);</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    add_option_file(rules, ce-&gt;socks_proxy_authfile, false, SANDB=
OX_OPTION_FILE);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+/**</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+ * System files and device nodes OpenVPN or the C librar=
y may open after</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * =
initialization=2E  Shared libraries are readable so that NSS modules and</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+ * OpenSSL providers c=
an still be loaded on first use=2E</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+ */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+s=
tatic const struct sandbox_rule linux_system_rules[] =3D {</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    /* name resolution, needed to re=
-resolve --remote on reconnect */</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    { &quot;/etc/resolv=2Econf&quot;, SANDBOX_READ | SANDBOX_=
REPLACEABLE },</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {=
 &quot;/etc/hosts&quot;, SANDBOX_READ | SANDBOX_REPLACEABLE },</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    { &quot;/etc/nsswitch=2Econf=
&quot;, SANDBOX_READ },</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    { &quot;/etc/host=2Econf&quot;, SANDBOX_READ },</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    { &quot;/etc/gai=2Econf&quot;, SAND=
BOX_READ },</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    { &q=
uot;/etc/services&quot;, SANDBOX_READ },</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    /* time zone, for log timestamps */</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    { &quot;/etc/localtime&quot;, =
SANDBOX_READ },</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
{ &quot;/usr/share/zoneinfo&quot;, SANDBOX_READ },</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    /* dynamic loader and libraries */</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    { &quot;/etc/ld=2Eso=
=2Ecache&quot;, SANDBOX_READ },</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    { &quot;/lib&quot;, SANDBOX_READ },</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    { &quot;/lib64&quot;, SANDBOX_READ },=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    { &quot;/usr/li=
b&quot;, SANDBOX_READ },</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    { &quot;/usr/lib64&quot;, SANDBOX_READ },</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    /* device nodes; the tun device is reope=
ned on restarts without</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+     * --persist-tun when running as root=2E  /dev/tty is deliberately =
not</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     * included,=
 as write and ioctl access to the controlling terminal</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+     * would allow input injection (TIOC=
STI) outside the sandbox=2E */</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    { &quot;/dev/null&quot;, SANDBOX_DEVICE },</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    { &quot;/dev/random&quot;, SANDBO=
X_READ },</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    { &quo=
t;/dev/urandom&quot;, SANDBOX_READ },</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    { &quot;/dev/net/tun&quot;, SANDBOX_DEVICE },</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    /* checked by DCO when =
options are re-evaluated on SIGHUP */</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    { &quot;/sys/module/ovpn&quot;, SANDBOX_READ },</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+};</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
sandbox_build_rules(const struct options *o, struct sandbox_rules *rules)</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    /* SIGHUP re-reads the configuratio=
n file */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    add_op=
tion_file(rules, o-&gt;config, false, SANDBOX_OPTION_FILE);</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    /* TLS material, read again on SIGHUP */</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    add_option_file(rules, o-=
&gt;ca_file, o-&gt;ca_file_inline, SANDBOX_OPTION_FILE);</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    add_option_file(rules, o-&gt;ca_pa=
th, false, SANDBOX_OPTION_FILE);</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    add_option_file(rules, o-&gt;dh_file, o-&gt;dh_file_inline=
, SANDBOX_OPTION_FILE);</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    add_option_file(rules, o-&gt;cert_file, o-&gt;cert_file_inline, SAN=
DBOX_OPTION_FILE);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   add_option_file(rules, o-&gt;extra_certs_file, o-&gt;extra_certs_file_in=
line, SANDBOX_OPTION_FILE);</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    add_option_file(rules, o-&gt;priv_key_file, o-&gt;priv_key_file=
_inline, SANDBOX_OPTION_FILE);</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    add_option_file(rules, o-&gt;pkcs12_file, o-&gt;pkcs12_file_=
inline, SANDBOX_OPTION_FILE);</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    add_option_file(rules, o-&gt;key_pass_file, false, SANDBOX_OP=
TION_FILE);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    add_=
option_file(rules, o-&gt;tls_auth_file, o-&gt;tls_auth_file_inline, SANDBOX=
_OPTION_FILE);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    a=
dd_option_file(rules, o-&gt;tls_crypt_file, o-&gt;tls_crypt_file_inline, SA=
NDBOX_OPTION_FILE);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    add_option_file(rules, o-&gt;tls_crypt_v2_file, o-&gt;tls_crypt_v2_file=
_inline, SANDBOX_OPTION_FILE);</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* t=
he CRL file (or directory with --crl-verify dir) is checked for</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+     * changes and reloaded dur=
ing TLS handshakes */</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    add_option_file(rules, o-&gt;crl_file, o-&gt;crl_file_inline, SANDBOX=
_OPTION_FILE);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* credentials read =
on every (re)connect or restart */</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    add_option_file(rules, o-&gt;auth_user_pass_file, o-&gt;=
auth_user_pass_file_inline, SANDBOX_OPTION_FILE);</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    add_option_file(rules, o-&gt;auth_token_s=
ecret_file, o-&gt;auth_token_secret_file_inline,</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+                    SANDBOX_OPTION_FILE);</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+#ifdef ENABLE_MANAGEMENT=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    add_option_file=
(rules, o-&gt;management_user_pass, false, SANDBOX_OPTION_FILE);</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    if (o-&gt;connection_list)</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+        for (int i =3D 0; i &lt; o-&gt;connection_list-&gt;len;=
 ++i)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        {</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+            add_connecti=
on_entry(rules, o-&gt;connection_list-&gt;array[i]);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    else</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        add_con=
nection_entry(rules, &amp;o-&gt;ce);</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* server: p=
er-client configuration files are read on each connect */</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    add_option_file(rules, o-&gt;clie=
nt_config_dir, false, SANDBOX_OPTION_FILE);</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    /* files rewritten periodically, and recreated on SIGHUP */</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    add_option_file(rules,=
 o-&gt;status_file, false, SANDBOX_READ | SANDBOX_WRITE);</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    add_option_file(rules, o-&gt;ifco=
nfig_pool_persist_filename, false,</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+                    SANDBOX_READ | SANDBOX_WRITE);</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    /* directories in which OpenVPN creates and =
removes files */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 add_option_file(rules, o-&gt;tmp_dir, false, SANDBOX_CREATE);</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    add_option_file(rules, o-&gt=
;tls_export_peer_cert_dir, false, SANDBOX_CREATE);</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+#if PORT_SHARE</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    add_option_file(rules, o-&gt;port_share_journ=
al_dir, false, SANDBOX_CREATE);</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+#endif</span><br><span style=3D"color: hsl(120, 100%, 40%);">+<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    for (size_t i =
=3D 0; i &lt; SIZE(linux_system_rules); ++i)</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+        sandbox_rules_add(rules, linux_system_rules[i]=2Epath, l=
inux_system_rules[i]=2Eflags);</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+#ifdef HAVE_LANDLOCK</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+/*</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
 * Access rights added after Landlock ABI 1=2E  Their values are part of th=
e</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * kernel ABI, so =
define them when building with older kernel headers; the</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+ * ABI version reported by the running=
 kernel decides which are used=2E</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+ */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#i=
fndef LANDLOCK_ACCESS_FS_REFER</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+#define LANDLOCK_ACCESS_FS_REFER (1ULL &lt;&lt; 13)</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+#ifndef LANDLOCK_ACCESS_FS_TRUNCATE</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+#define LANDLOCK_ACCESS_FS_TR=
UNCATE (1ULL &lt;&lt; 14)</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+#endif</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#ifndef=
 LANDLOCK_ACCESS_FS_IOCTL_DEV</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+#define LANDLOCK_ACCESS_FS_IOCTL_DEV (1ULL &lt;&lt; 15)</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+static inline int</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+landlock_create_ruleset(const struct landlock_ruleset_attr *at=
tr, size_t size, uint32_t flags)</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    r=
eturn (int)syscall(__NR_landlock_create_ruleset, attr, size, flags);</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+static inline int</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+landlock_add_rule(int ruleset_fd, enum landlock_rule_type type, c=
onst void *attr,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
               uint32_t flags)</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    ret=
urn (int)syscall(__NR_landlock_add_rule, ruleset_fd, type, attr, flags);</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+static inline int</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+landlock_restrict_self(int ruleset_fd, uint32_t flags)</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    return (int)syscall(__NR_landlock_restri=
ct_self, ruleset_fd, flags);</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+/**</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+ * All filesystem rights known to the given =
Landlock ABI version=2E  Handling</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+ * every right we know of means anything not explicitly allow=
ed is denied=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ */<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+static uint64_t</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+landlock_handled_fs(int =
abi)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    uint64_t access =3D LANDLOCK_=
ACCESS_FS_EXECUTE | LANDLOCK_ACCESS_FS_WRITE_FILE</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+                      | LANDLOCK_ACCESS_FS_RE=
AD_FILE | LANDLOCK_ACCESS_FS_READ_DIR</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+                      | LANDLOCK_ACCESS_FS_REMOVE_DIR | L=
ANDLOCK_ACCESS_FS_REMOVE_FILE</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+                      | LANDLOCK_ACCESS_FS_MAKE_CHAR | LANDLOCK_A=
CCESS_FS_MAKE_DIR</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
                    | LANDLOCK_ACCESS_FS_MAKE_REG | LANDLOCK_ACCESS_FS_MAKE=
_SOCK</span><br><span style=3D"color: hsl(120, 100%, 40%);">+              =
        | LANDLOCK_ACCESS_FS_MAKE_FIFO | LANDLOCK_ACCESS_FS_MAKE_BLOCK</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+                      | =
LANDLOCK_ACCESS_FS_MAKE_SYM;</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    if (abi &gt;=3D 2)</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
      access |=3D LANDLOCK_ACCESS_FS_REFER;</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    if (abi &gt;=3D 3)</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
       access |=3D LANDLOCK_ACCESS_FS_TRUNCATE;</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    if (abi &gt;=3D 5)</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+        access |=3D LANDLOCK_ACCESS_FS_IOCTL_DEV;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    return access;</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/** Rights that La=
ndlock accepts on a rule for a non-directory */</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+static uint64_t</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+landlock_file_rights(void)</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    return LANDLOCK_ACCESS_FS_EXECUTE | LANDLOCK_ACCESS_FS_WRI=
TE_FILE</span><br><span style=3D"color: hsl(120, 100%, 40%);">+           |=
 LANDLOCK_ACCESS_FS_READ_FILE | LANDLOCK_ACCESS_FS_TRUNCATE</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+           | LANDLOCK_ACCESS_FS_IOC=
TL_DEV;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+/** Map abstract sandbox flags to Landlock filesy=
stem rights */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+stati=
c uint64_t</span><br><span style=3D"color: hsl(120, 100%, 40%);">+landlock_=
rights(unsigned int flags)</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    uint64_=
t access =3D 0;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (flags &amp; SAN=
DBOX_READ)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+        access |=3D LAN=
DLOCK_ACCESS_FS_READ_FILE | LANDLOCK_ACCESS_FS_READ_DIR;</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    if (flags &amp; SANDBOX_WRITE)</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+        access |=3D LANDLOCK_ACCESS_FS_WRITE_FILE |=
 LANDLOCK_ACCESS_FS_TRUNCATE;</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
if (flags &amp; SANDBOX_CREATE)</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
      access |=3D LANDLOCK_ACCESS_FS_READ_FILE | LANDLOCK_ACCESS_FS_READ_DI=
R</span><br><span style=3D"color: hsl(120, 100%, 40%);">+                  =
| LANDLOCK_ACCESS_FS_WRITE_FILE | LANDLOCK_ACCESS_FS_TRUNCATE</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+                  | LANDLOCK_ACCE=
SS_FS_MAKE_REG | LANDLOCK_ACCESS_FS_REMOVE_FILE;</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    if (flags &amp; SANDBOX_DEVICE)</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+        access |=3D LANDLOCK_ACCESS_FS_READ_FILE | LANDLOC=
K_ACCESS_FS_WRITE_FILE</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+                  | LANDLOCK_ACCESS_FS_TRUNCATE | LANDLOCK_ACCESS_FS_IOC=
TL_DEV;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    return access;</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+/**</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * Fo=
r a file that may be replaced by rename, return the directory that</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+ * holds the real file (afte=
r resolving symbolic links), unless that is</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+ * / or /etc; otherwise return \c path=2E</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+ */</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+static const char *</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+replaceable_target(const char *path, char *bu=
f, size_t size)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    char real[PATH_MAX=
];</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (!realpath=
(path, real))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+        return path;=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    char *slash =3D strrchr(real,=
 &#39;/&#39;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    i=
f (!slash || slash =3D=3D real)</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
      return path;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    *slash =3D =
&#39;\0&#39;;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    si=
ze_t len =3D strlen(real);</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    if (streq(real, &quot;/etc&quot;) || len &gt;=3D size)</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        return path;</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    memcpy(buf, real, len + 1);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    return buf;</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/**</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+ * Open \c path with O_=
PATH and stat it=2E  Return the descriptor, or -1</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+ * after logging why the path is skipped=2E</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+ */</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+static int</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+open_rule_path(const char *path, struct stat *=
st)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    int fd =3D platform_open(path,=
 O_PATH | O_CLOEXEC, 0);</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    if (fd &lt; 0)</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        ms=
g(D_LOW | M_ERRNO, &quot;Sandbox: skipping &#39;%s&#39;&quot;, path);</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+        return -1;</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    if (fstat(fd, st) !=3D 0)</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+        msg(D_LOW | M_ERRNO, &quot;Sandbox: =
skipping &#39;%s&#39;&quot;, path);</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+        close(fd);</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+        return -1;</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    return fd;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+/** Add one rule to the ruleset, return t=
rue if it was added */</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+static bool</span><br><span style=3D"color: hsl(120, 100%, 40%);">+landl=
ock_add_path(int ruleset_fd, const struct sandbox_rule *rule, uint64_t hand=
led)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    char dirbuf[PATH_MAX];</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    const char *path =3D r=
ule-&gt;path;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    st=
ruct stat st;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    int fd =3D open_rule_=
path(path, &amp;st);</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    if (fd &lt; 0)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        return=
 false;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    /* only files can be replaced; a director=
y rule already covers new files */</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    if ((rule-&gt;flags &amp; SANDBOX_REPLACEABLE) &amp;&amp=
; !S_ISDIR(st=2Est_mode))</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
const char *dir =3D replaceable_target(path, dirbuf, sizeof(dirbuf));</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+        if (dir !=3D path=
)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        {</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+            close(fd);</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+            path =3D dir;=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            fd =3D =
open_rule_path(path, &amp;st);</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+            if (fd &lt; 0)</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+            {</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+                return false;</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+            }</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+        }</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    struct landlock_path_be=
neath_attr attr =3D {</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+        =2Eallowed_access =3D landlock_rights(rule-&gt;flags) &amp; handl=
ed,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =2Eparen=
t_fd =3D fd,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    };<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (!S_ISDIR(st=
=2Est_mode))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+        attr=2Eallowe=
d_access &amp;=3D landlock_file_rights();</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    bool ad=
ded =3D false;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    i=
f (attr=2Eallowed_access =3D=3D 0)</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+        msg(D_LOW, &quot;Sandbox: skipping &#39;%s&#39;: no applicable acc=
ess rights&quot;, path);</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    else =
if (landlock_add_rule(ruleset_fd, LANDLOCK_RULE_PATH_BENEATH, &amp;attr, 0)=
 !=3D 0)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+        msg(D_LOW | M_ERR=
NO, &quot;Sandbox: skipping &#39;%s&#39;: adding Landlock rule failed&quot;=
, path);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    else</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+        msg(D_LOW, &quot;Sandbox: allowing &#39;%s=
&#39; (flags 0x%x)&quot;, path, rule-&gt;flags);</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+        added =3D true;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    close(fd);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
return added;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+int</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+sandbox_landlock_restrict(const struct sandbox_rules *rul=
es, msglvl_t msglevel)</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    int abi =3D=
 landlock_create_ruleset(NULL, 0, LANDLOCK_CREATE_RULESET_VERSION);</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    if (abi &lt; 0)</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        msg(msglevel | M_ERRNO, &quot;San=
dbox: Landlock is not available in the running kernel, &quot;</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+                                &=
quot;it needs Linux 5=2E13 or later with Landlock enabled &quot;</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+                              =
  &quot;(see the lsm=3D kernel parameter)&quot;);</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+        return -1;</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
const uint64_t handled =3D landlock_handled_fs(abi);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    struct landlock_ruleset_attr ruleset_=
attr =3D {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
=2Ehandled_access_fs =3D handled,</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    };</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    int ruleset_fd=
 =3D landlock_create_ruleset(&amp;ruleset_attr, sizeof(ruleset_attr), 0);</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (ruleset_fd &l=
t; 0)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+        msg(msglevel | M_ERR=
NO, &quot;Sandbox: creating Landlock ruleset failed&quot;);</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+        return -1;</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    size_t added =3D 0;</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    for (size_t i =3D 0; i &lt; rules-&gt;len; ++i)</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+        if (landlock_add_path(ruleset_fd, &amp;=
rules-&gt;rules[i], handled))</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+        {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
            added++;</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+        }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    /* required for an unprivileged proce=
ss; also stops any child from</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+     * regaining privileges through setuid binaries */</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    if (prctl(PR_SET_NO_NEW_PR=
IVS, 1, 0, 0, 0) !=3D 0)</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        m=
sg(msglevel | M_ERRNO, &quot;Sandbox: prctl(PR_SET_NO_NEW_PRIVS) failed&quo=
t;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        close(r=
uleset_fd);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
return -1;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    if (landlock_restrict_self(ruleset_fd=
, 0) !=3D 0)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+        msg(msglevel =
| M_ERRNO, &quot;Sandbox: applying Landlock ruleset failed&quot;);</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+        close(ruleset_fd);</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+        return -1;</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    close(ruleset_fd);</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    msg(D_LOW, &quot;Sandbox: %zu of %zu Landlock ru=
les added&quot;, added, rules-&gt;len);</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    return abi;</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+#else  /* ifdef HAVE_=
LANDLOCK */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+int</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+sandbox_landlock_restrict(const struct sa=
ndbox_rules *rules, msglvl_t msglevel)</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    (void)rules;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  msg(msglevel, &quot;Sandbox: Landlock is not supported by this build of O=
penVPN&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    r=
eturn -1;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+#endif /* ifdef HAVE_LANDLOCK */</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+#endif /* ifdef TARGET_LINUX */</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
sandbox_apply(const struct options *o)</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    switch (o-&gt;sandbox)</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
  case SANDBOX_NONE:</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+            break;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#ifdef HAVE_LANDLOC=
K</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        case SANDB=
OX_LANDLOCK:</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
 {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            struc=
t sandbox_rules rules =3D sandbox_rules_new();</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+            sandbox_build_rules(o, &amp;rules);<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+            int abi =
=3D sandbox_landlock_restrict(&amp;rules, M_FATAL);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+            msg(M_INFO, &quot;Sandbox: La=
ndlock (ABI v%d) applied, filesystem access is &quot;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+                        &quot;now limited=
 to the files OpenVPN needs&quot;,</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+                abi);</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+            sandbox_rules_free(&amp;rules);</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+            break;</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+#endif</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
      default:</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
       msg(M_FATAL, &quot;Sandbox: &#39;%s&#39; is not supported by this bu=
ild of OpenVPN&quot;,</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+                sandbox_type_name(o-&gt;sandbox));</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+            break;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+}</span><br><span>diff --git a/src/openvpn/sandbox=2Eh =
b/src/openvpn/sandbox=2Eh</span><br><span>new file mode 100644</span><br><s=
pan>index 0000000=2E=2E12cf83c</span><br><span>--- /dev/null</span><br><spa=
n>+++ b/src/openvpn/sandbox=2Eh</span><br><span>@@ -0,0 +1,172 @@</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+/*</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+ *  OpenVPN -- An application to securely tunn=
el IP networks</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *   =
          over a single TCP/UDP port, with support for SSL/TLS-based</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+ *             session aut=
hentication and key exchange,</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+ *             packet encryption, packet authentication, and</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+ *             packet co=
mpression=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  Copyright (C) 2026 R=
obson Pereira &lt;robsonapwork@gmail=2Ecom&gt;</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+ *  This program is free software; you can redistribute it and/or=
 modify</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  it under=
 the terms of the GNU General Public License version 2</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+ *  as published by the Free Software Fo=
undation=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  This program is distr=
ibuted in the hope that it will be useful,</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+ *  but WITHOUT ANY WARRANTY; without even the impli=
ed warranty of</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  M=
ERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE=2E  See the</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+ *  GNU General Public License f=
or more details=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
*</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  You should hav=
e received a copy of the GNU General Public License along</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+ *  with this program; if not, see &l=
t;https://www=2Egnu=2Eorg/licenses/&gt;=2E</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+ */</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/**</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+ * @file</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+ * Optional process sandbox (\c --sandb=
ox), applied once after initialization=2E</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+ *</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+ * The sandbox is split into two layers:</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+ *  - A platform independent list of filesystem rules (path + abst=
ract</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *    access fl=
ags) that is derived from the options in use=2E  This is what</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+ *    OpenVPN may still need to t=
ouch after initialization, e=2Eg=2E to reload</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+ *    a CRL, re-read keys on SIGUSR1 or rewrite t=
he status file=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  - A backend tha=
t turns this list into an OS specific restriction=2E  The</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+ *    only backend so far is Landlock=
 on Linux; others (e=2Eg=2E macOS) can be</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+ *    added as further values of enum sandbox_type wi=
thout new options=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+ */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+#ifndef SANDBOX_H</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+#define SANDBOX_H</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+#include &lt;stdbool=2Eh&gt;</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+#include &quot;buffer=2Eh&quot;</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+#include &quot;error=2Eh&quot;</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+/* options=2Eh includes this header for enum sandbox_type */</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+struct options;</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+/** Sandbox backends selectable with --sandbo=
x */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+enum sandbox_ty=
pe</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    SANDBOX_NONE =3D 0,</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    SANDBOX_LANDLOCK,</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+};</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+/**</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * Par=
se the argument of --sandbox=2E</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+ *</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * @p=
aram name  the backend name given by the user</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+ * @param type  set to the matching backend on su=
ccess</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * @return    =
  true if \c name is a backend known to OpenVPN, even if it is</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+ *              not available in=
 this build (see sandbox_type_supported())</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+ */</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+bool sandbox_parse_type(const char *name, enum sandbox_type *type);<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+/** Return the --sandbox argument for a=
 backend, for logging */</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+const char *sandbox_type_name(enum sandbox_type type);</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+/** Return whether this build can apply the given back=
end */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+bool sandbox_=
type_supported(enum sandbox_type type);</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+/**</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * Apply the sa=
ndbox selected with --sandbox, if any=2E  Called once, after</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+ * the user/group drop, chroot and=
 SELinux context switch=2E  Any failure is</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+ * fatal: the user explicitly asked for the sandbox,=
 so OpenVPN must not</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+ * continue without it=2E</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+ *</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * @param =
o  the options in use</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+ */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+void sandbox_a=
pply(const struct options *o);</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/*</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+ * The rule list is only =
used by the Landlock backend so far, so it is</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+ * only built on Linux=2E  The flags are kept abs=
tract so that the list can</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+ * serve other backends once they are added=2E</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+ */</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+#ifdef TARGET_LINUX</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/=
* Abstract access flags of a sandbox rule */</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+/** Read the file, or read all files and list all directories below i=
t */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#define SANDBOX=
_READ        (1u &lt;&lt; 0)</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+/** Write to (and truncate) the file, or any existing file below i=
t */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#define SANDBOX=
_WRITE       (1u &lt;&lt; 1)</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+/** Create, write and remove regular files below this directory */=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#define SANDBOX_CRE=
ATE      (1u &lt;&lt; 2)</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+/** Read, write and ioctl() on this device node */</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+#define SANDBOX_DEVICE      (1u &lt;&lt=
; 3)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/**</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+ * The file may be replaced by =
a new one (rename) rather than rewritten in</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+ * place, e=2Eg=2E a renewed CRL, a configuration f=
ile saved by an editor, or</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+ * /etc/resolv=2Econf managed by systemd-resolved=2E  Landlock rules=
 are bound</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * to ino=
des, so a rule for the file itself would not cover its successor=2E</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+ * Grant the access to the =
directory holding the real file instead, unless</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+ * that directory is / or /etc=2E  Has no effec=
t on directories=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
 */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#define SANDBOX_=
REPLACEABLE (1u &lt;&lt; 4)</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/**</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+ * Access for files named b=
y options=2E  They are commonly updated by</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+ * writing a new file and renaming it over the old o=
ne: a renewed CRL,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
* certificates renewed before a SIGHUP, or the configuration file saved</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+ * by an editor=2E</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+ */</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+#define SANDBOX_OPTION_FILE (SANDBOX_REA=
D | SANDBOX_REPLACEABLE)</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/** One path t=
he sandboxed process may still access */</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+struct sandbox_rule</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    const char *path;</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    unsigned int flags;</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+};</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+/** A growable list of sand=
box rules */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+struct =
sandbox_rules</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct sandbox_rule =
*rules;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    size_t l=
en;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    size_t capac=
ity;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct gc_a=
rena gc; /**&lt; holds the rule array, not the paths */</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+};</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
/** Return an empty rule list; release it with sandbox_rules_free() */</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+struct sandbox_rules san=
dbox_rules_new(void);</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/** Free a rule l=
ist=2E  The paths are not owned by the list=2E */</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+void sandbox_rules_free(struct sandbox_rules =
*rules);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+/**</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+ * Append a rule to a rule list=2E  NULL paths=
 are ignored=2E  The path is</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+ * not copied and must stay valid as long as the list is used=2E</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+ */</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+void sandbox_rules_add(struct sandbox=
_rules *rules, const char *path, unsigned int flags);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+/**</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
* Build the list of filesystem rules needed after initialization for the</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+ * given options: file=
s OpenVPN re-reads or rewrites, plus the system files</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+ * needed for name resolution, time zones=
 and device nodes=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+ *</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * Inline files =
and unset options are skipped=2E  Paths are not checked for</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+ * existence here; missing paths ar=
e skipped when the sandbox is applied=2E</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+ *</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+ * @param o      the options in use</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+ * @param rules  the list to append to</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+ */</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+void sandbox_build_rules(const struct options *o, st=
ruct sandbox_rules *rules);</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/**</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+ * Restrict the calling pro=
cess with the Landlock backend so that only the</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+ * given rules apply=2E  This is irreversible a=
nd inherited by child processes=2E</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+ *</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *=
 @param rules     the rules to allow</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+ * @param msglevel  message level used for failures</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+ * @return          the La=
ndlock ABI version used (&gt;=3D 1) on success, or</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+ *                  -1 on failure, after log=
ging at \c msglevel</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
 */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+int sandbox_land=
lock_restrict(const struct sandbox_rules *rules, msglvl_t msglevel);</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+#endif /* ifdef TARGET_LINUX */</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+#endif /* SANDBOX_H */</span><br><span>diff --git a/=
tests/unit_tests/openvpn/Makefile=2Eam b/tests/unit_tests/openvpn/Makefile=
=2Eam</span><br><span>index de498d2=2E=2E9e13c33 100644</span><br><span>---=
 a/tests/unit_tests/openvpn/Makefile=2Eam</span><br><span>+++ b/tests/unit_=
tests/openvpn/Makefile=2Eam</span><br><span>@@ -405,6 +405,7 @@</span><br><=
span> misc_testdriver_LDFLAGS =3D @TEST_LDFLAGS@</span><br><span> </span><b=
r><span> misc_testdriver_SOURCES =3D test_misc=2Ec \</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+	test_sandbox=2Ec test_sandbox=2Eh \</spa=
n><br><span> 	test_schedule=2Ec test_schedule=2Eh \</span><br><span> 	mock_=
msg=2Ec test_common=2Eh  \</span><br><span> 	mock_get_random=2Ec \</span><b=
r><span>@@ -416,6 +417,7 @@</span><br><span> 	$(top_srcdir)/src/openvpn/pla=
tform=2Ec \</span><br><span> 	$(top_srcdir)/src/openvpn/list=2Ec \</span><b=
r><span> 	$(top_srcdir)/src/openvpn/otime=2Ec \</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+	$(top_srcdir)/src/openvpn/sandbox=2Ec \</span>=
<br><span> 	$(top_srcdir)/src/openvpn/schedule=2Ec \</span><br><span> 	$(to=
p_srcdir)/src/openvpn/siphash=2Ec \</span><br><span> 	$(top_srcdir)/src/ope=
nvpn/siphash_reference=2Ec \</span><br><span>diff --git a/tests/unit_tests/=
openvpn/test_misc=2Ec b/tests/unit_tests/openvpn/test_misc=2Ec</span><br><s=
pan>index aea40f0=2E=2E66eba94 100644</span><br><span>--- a/tests/unit_test=
s/openvpn/test_misc=2Ec</span><br><span>+++ b/tests/unit_tests/openvpn/test=
_misc=2Ec</span><br><span>@@ -45,6 +45,7 @@</span><br><span> #include &quot=
;win32-util=2Eh&quot;</span><br><span> #endif</span><br><span> #include &qu=
ot;test_schedule=2Eh&quot;</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+#include &quot;test_sandbox=2Eh&quot;</span><br><span> </span><br><s=
pan> static void</span><br><span> test_compat_lzo_string(void **state)</spa=
n><br><span>@@ -561,7 +562,16 @@</span><br><span>     cmocka_unit_test(test=
_list),</span><br><span>     cmocka_unit_test(test_atoi_variants),</span><b=
r><span>     cmocka_unit_test(schedule_test),</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-    cmocka_unit_test(test_sid_hash_list)</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    cmocka_unit_test(test_sid_=
hash_list),</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    cmoc=
ka_unit_test(test_sandbox_parse_type),</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+#ifdef TARGET_LINUX</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    cmocka_unit_test(test_sandbox_rules_add_grows),</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    cmocka_unit_test(tes=
t_sandbox_build_rules_from_options),</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    cmocka_unit_test(test_sandbox_build_rules_single_entry=
),</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#ifdef HAVE_LINUX=
_LANDLOCK_H</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    cmoc=
ka_unit_test(test_sandbox_landlock_enforced),</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+#endif</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+#endif</span><br><span> };</span><br><span> </span><br><span> =
int</span><br><span>diff --git a/tests/unit_tests/openvpn/test_sandbox=2Ec =
b/tests/unit_tests/openvpn/test_sandbox=2Ec</span><br><span>new file mode 1=
00644</span><br><span>index 0000000=2E=2E5574c4a</span><br><span>--- /dev/n=
ull</span><br><span>+++ b/tests/unit_tests/openvpn/test_sandbox=2Ec</span><=
br><span>@@ -0,0 +1,415 @@</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+/*</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  OpenVP=
N -- An application to securely tunnel IP networks</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+ *             over a single UDP port, with =
support for SSL/TLS-based</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+ *             session authentication and key exchange,</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+ *             packet encryption,=
 packet authentication, and</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+ *             packet compression=2E</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+ *  Copyright (C) 2026 Robson Pereira &lt;robsonapwork@gmail=2Ecom&=
gt;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+ *  This program is free software=
; you can redistribute it and/or modify</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+ *  it under the terms of the GNU General Public Licens=
e version 2</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  as p=
ublished by the Free Software Foundation=2E</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+ *</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+ *  This program is distributed in the hope that it will be useful,<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  but WITHOUT ANY =
WARRANTY; without even the implied warranty of</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+ *  MERCHANTABILITY or FITNESS FOR A PARTICULAR =
PURPOSE=2E  See the</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
 *  GNU General Public License for more details=2E</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+ *  You should have received a copy of the GNU General Public=
 License along</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  w=
ith this program; if not, see &lt;https://www=2Egnu=2Eorg/licenses/&gt;=2E<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+ */</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+#ifdef HAVE_CONFIG_H</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+#include &quot;config=2Eh&quot;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+#include &quot;syshead=2Eh&quot;</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#inc=
lude &lt;stdio=2Eh&gt;</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+#include &lt;stdlib=2Eh&gt;</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+#include &lt;stdarg=2Eh&gt;</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+#include &lt;string=2Eh&gt;</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+#include &lt;setjmp=2Eh&gt;</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+#include &lt;cmocka=2Eh&gt;</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+#include &quot;options=2Eh&quot;</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+#include &quot;platform=2Eh&quot;</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+#include &quot;sandbox=
=2Eh&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#include =
&quot;test_sandbox=2Eh&quot;</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#ifdef TAR=
GET_LINUX</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#include &=
lt;sys/wait=2Eh&gt;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
#endif</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+void</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+test_sandbox_parse_type(void **state)</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    enum sandbox_type type =3D SANDBOX_NONE;</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    assert_true(sandbox_parse_type(&quot;=
landlock&quot;, &amp;type));</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    assert_int_equal(type, SANDBOX_LANDLOCK);</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    assert_string_equal(sandbox_type_nam=
e(type), &quot;landlock&quot;);</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    typ=
e =3D SANDBOX_NONE;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    assert_false(sandbox_parse_type(&quot;Landlock&quot;, &amp;type));</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_false(sandbox=
_parse_type(&quot;seccomp&quot;, &amp;type));</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    assert_false(sandbox_parse_type(&quot;&quot;,=
 &amp;type));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    as=
sert_int_equal(type, SANDBOX_NONE);</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 assert_true(sandbox_type_supported(SANDBOX_NONE));</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+#if defined(TARGET_LINUX) &amp;&amp; defi=
ned(HAVE_LINUX_LANDLOCK_H)</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    assert_true(sandbox_type_supported(SANDBOX_LANDLOCK));</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+#else</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    assert_false(sandbox_type_supported(S=
ANDBOX_LANDLOCK));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#=
endif</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+#ifdef TARGET_LINUX</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+/* Return the flags of the first rule for path, or -1 if there is none=
 */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static int</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+rule_flags(const struct s=
andbox_rules *rules, const char *path)</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    for (size_t i =3D 0; i &lt; rules-&gt;len; ++i)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+        if (streq(rules-&gt;rules[i]=2Epath, path))</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+            return (int)rules-&gt=
;rules[i]=2Eflags;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
       }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    return -1;</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+test_sa=
ndbox_rules_add_grows(void **state)</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  struct sandbox_rules rules =3D sandbox_rules_new();</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    char names[100][16];</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    for (unsigned int i =3D 0; i &lt; 100; ++i)</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        snprintf(names[i], sizeof(names[i=
]), &quot;/path/%u&quot;, i);</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+        sandbox_rules_add(&amp;rules, names[i], i);</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    /* NULL paths are ignored */</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    sandbox_rules_add(&amp;rules, =
NULL, SANDBOX_READ);</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equ=
al(rules=2Elen, 100);</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    for (unsigned int i =3D 0; i &lt; 100; ++i)</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+        assert_string_equal(rules=2Erules[i]=2Epath, names[=
i]);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        assert_=
int_equal(rules=2Erules[i]=2Eflags, i);</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    sandbox_r=
ules_free(&amp;rules);</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    assert_null(rules=2Erules);</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    assert_int_equal(rules=2Elen, 0);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+voi=
d</span><br><span style=3D"color: hsl(120, 100%, 40%);">+test_sandbox_build=
_rules_from_options(void **state)</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
struct options o;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  struct connection_entry ce1, ce2;</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    struct connection_entry *entries[2] =3D { &amp;ce1, &am=
p;ce2 };</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct =
connection_list list =3D { =2Ecapacity =3D 2, =2Elen =3D 2, =2Earray =3D en=
tries };</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct =
http_proxy_options hpo;</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    struct sandbox_rules rules =3D sandbox_rules_new();</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    CLEAR(o);</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    CLEAR(ce1);</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    CLEAR(ce2);</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    CLEAR(hpo);</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    o=2Econfig =
=3D &quot;/etc/openvpn/server=2Econf&quot;;</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    o=2Eca_file =3D &quot;/etc/openvpn/ca=2Ecrt&quo=
t;;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    o=2Ecert_fil=
e =3D &quot;/etc/openvpn/server=2Ecrt&quot;;</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    o=2Epriv_key_file =3D &quot;-----BEGIN PRIVATE=
 KEY-----&quot;;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 o=2Epriv_key_file_inline =3D true;</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    o=2Ecrl_file =3D &quot;/etc/openvpn/crl=2Epem&quot;;</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    o=2Eauth_user_pass=
_file =3D &quot;stdin&quot;;</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    o=2Estatus_file =3D &quot;/run/openvpn/status=2Elog&quot;;</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    o=2Eifconfig_pool_p=
ersist_filename =3D &quot;/var/lib/openvpn/ipp=2Etxt&quot;;</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    o=2Eclient_config_dir =3D &quot=
;/etc/openvpn/ccd&quot;;</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    o=2Etmp_dir =3D &quot;/run/openvpn/tmp&quot;;</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    ce1=2Etls_crypt_file =3D &quot;/etc/openvpn/tc=2Ekey&qu=
ot;;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    ce2=2Etls_a=
uth_file =3D &quot;inline tls-auth key&quot;;</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    ce2=2Etls_auth_file_inline =3D true;</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    ce2=2Ehttp_proxy_options=
 =3D &amp;hpo;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    h=
po=2Eauth_file =3D &quot;/etc/openvpn/proxy-auth&quot;;</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    hpo=2Eauth_file_up =3D &quot;user\n=
pass&quot;;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    hpo=
=2Einline_creds =3D true;</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    ce2=2Esocks_proxy_authfile =3D &quot;/etc/openvpn/socks-auth&quot=
;;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    o=2Econnectio=
n_list =3D &amp;list;</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    sandbox_build=
_rules(&amp;o, &amp;rules);</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_=
int_equal(rule_flags(&amp;rules, &quot;/etc/openvpn/server=2Econf&quot;), S=
ANDBOX_OPTION_FILE);</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    assert_int_equal(rule_flags(&amp;rules, &quot;/etc/openvpn/ca=2Ecrt&qu=
ot;), SANDBOX_OPTION_FILE);</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    assert_int_equal(rule_flags(&amp;rules, &quot;/etc/openvpn/serv=
er=2Ecrt&quot;), SANDBOX_OPTION_FILE);</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    assert_int_equal(rule_flags(&amp;rules, &quot;/etc/o=
penvpn/crl=2Epem&quot;), SANDBOX_OPTION_FILE);</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    assert_int_equal(rule_flags(&amp;rules, &quo=
t;/etc/openvpn/ccd&quot;), SANDBOX_OPTION_FILE);</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    assert_int_equal(rule_flags(&amp;rules, &q=
uot;/etc/openvpn/tc=2Ekey&quot;), SANDBOX_OPTION_FILE);</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(rule_flags(&amp;ru=
les, &quot;/etc/openvpn/proxy-auth&quot;), SANDBOX_OPTION_FILE);</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(rule_flag=
s(&amp;rules, &quot;/etc/openvpn/socks-auth&quot;), SANDBOX_OPTION_FILE);</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(=
rule_flags(&amp;rules, &quot;/run/openvpn/status=2Elog&quot;),</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+                     SANDBOX_REA=
D | SANDBOX_WRITE);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    assert_int_equal(rule_flags(&amp;rules, &quot;/var/lib/openvpn/ipp=2Etx=
t&quot;),</span><br><span style=3D"color: hsl(120, 100%, 40%);">+          =
           SANDBOX_READ | SANDBOX_WRITE);</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    assert_int_equal(rule_flags(&amp;rules, &quot;/ru=
n/openvpn/tmp&quot;), SANDBOX_CREATE);</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    /* inline material and stdin are never re-read, so never allowed */</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(ru=
le_flags(&amp;rules, &quot;-----BEGIN PRIVATE KEY-----&quot;), -1);</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(rule_f=
lags(&amp;rules, &quot;inline tls-auth key&quot;), -1);</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(rule_flags(&amp;ru=
les, &quot;user\npass&quot;), -1);</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    assert_int_equal(rule_flags(&amp;rules, &quot;stdin&quot=
;), -1);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    for (size_t i =3D 0; i &lt=
; rules=2Elen; ++i)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        assert=
_non_null(rules=2Erules[i]=2Epath);</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_eq=
ual(rule_flags(&amp;rules, &quot;/etc/resolv=2Econf&quot;),</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+                     SANDBOX_READ |=
 SANDBOX_REPLACEABLE);</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    assert_int_equal(rule_flags(&amp;rules, &quot;/dev/net/tun&quot;), S=
ANDBOX_DEVICE);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
/* the controlling terminal must never be writable (TIOCSTI) */</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(rule_flags=
(&amp;rules, &quot;/dev/tty&quot;), -1);</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    sandbox_rules_free(&amp;rules);</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* Without a connec=
tion list, the single connection entry is used */</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+void</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+test_sandbox_build_rules_single_entry(void **state)</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    struct options o;</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    struct sandbox_rules rules =3D sandbox_r=
ules_new();</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    CLEAR(o);</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    o=2Ece=2Etls_crypt_v2_file =
=3D &quot;/etc/openvpn/client-tc2=2Ekey&quot;;</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    sandbox_build_rules(&amp;o, &amp;rules);</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(rule_flags(&amp;rule=
s, &quot;/etc/openvpn/client-tc2=2Ekey&quot;), SANDBOX_OPTION_FILE);</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    sandbox_rules_free(&am=
p;rules);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+#ifdef HAVE_LINUX_LANDLOCK_H</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+#define CHILD_SKIP 77</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+static char tmpdir[64];</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static void</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+make_path(char *buf, s=
ize_t size, const char *name)</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    snpr=
intf(buf, size, &quot;%s/%s&quot;, tmpdir, name);</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static =
void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+write_file(cons=
t char *path, const char *content)</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 FILE *fp =3D platform_fopen(path, &quot;w&quot;);</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    assert_non_null(fp);</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    assert_true(fputs(content, fp) &gt;=
=3D 0);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    int ret =
=3D fclose(fp);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
assert_int_equal(ret, 0);</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+/* Return 0 if open succeeds, o=
therwise errno */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+st=
atic int</span><br><span style=3D"color: hsl(120, 100%, 40%);">+try_open(co=
nst char *path, int flags)</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    int fd =
=3D open(path, flags, 0600);</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    if (fd &lt; 0)</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
  return errno;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    close(fd);</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    return 0;</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+#define CHILD_CHECK(cond)                                         =
                   \</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    do                                                                    =
           \</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {  =
                                                                           =
   \</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        if (!(c=
ond))                                                                 \</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+        {              =
                                                              \</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+            fprintf(stderr, &qu=
ot;child check failed at line %d: %s\n&quot;, __LINE__, #cond); \</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+            _exit(1);        =
                                                        \</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+        }                            =
                                                \</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    } while (0)</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+/*</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * Runs in=
 a forked child: restrict to the test rules, then check that</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+ * exactly the allowed access work=
s=2E  The parent replaces a file between</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+ * the two pipe handshakes to exercise SANDBOX_REPLACE=
ABLE=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ */</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+static void</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+landlock_child(int to_parent, int fr=
om_parent)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    struct sandbox_rules ru=
les =3D sandbox_rules_new();</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    char allowed[128], denied[128], rwdir[128], newfile[128], outs=
ide[128], status[128];</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    char link[128], realfile[128], conf[128];</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    char c =3D &#39;x&#39;;</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    make_path(allowed, sizeof(allowed), &quot;allowed=2Et=
xt&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    make_=
path(denied, sizeof(denied), &quot;denied=2Etxt&quot;);</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    make_path(rwdir, sizeof(rwdir), &qu=
ot;rw&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    ma=
ke_path(newfile, sizeof(newfile), &quot;rw/new=2Etxt&quot;);</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    make_path(outside, sizeof(outs=
ide), &quot;outside=2Etxt&quot;);</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    make_path(status, sizeof(status), &quot;status=2Etxt&quot=
;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    make_path(li=
nk, sizeof(link), &quot;link=2Econf&quot;);</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    make_path(realfile, sizeof(realfile), &quot;rea=
l/resolv=2Econf&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    make_path(conf, sizeof(conf), &quot;conf/server=2Econf&quot;);</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    sandbox_rules_add(&amp;rules, allowed=
, SANDBOX_READ);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 sandbox_rules_add(&amp;rules, conf, SANDBOX_OPTION_FILE);</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    sandbox_rules_add(&amp;rules, st=
atus, SANDBOX_READ | SANDBOX_WRITE);</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    sandbox_rules_add(&amp;rules, rwdir, SANDBOX_CREATE);<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    sandbox_rules_ad=
d(&amp;rules, link, SANDBOX_READ | SANDBOX_REPLACEABLE);</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    sandbox_rules_add(&amp;rules, &quo=
t;/nonexistent/path/is/skipped&quot;, SANDBOX_READ);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    if (sandbox_landlock_restrict(&amp;rules, M_WARN) &lt; 0=
)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+        _exit(CHILD_SKIP);</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    /* read-only file: read yes, write no */</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    CHILD_CHECK(try_open(allowed,=
 O_RDONLY) =3D=3D 0);</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    CHILD_CHECK(try_open(allowed, O_WRONLY) =3D=3D EACCES);</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    /* status-like file: read, write and truncate */=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    CHILD_CHECK(try=
_open(status, O_RDWR | O_TRUNC) =3D=3D 0);</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    /* anything not listed is denied, including creating new files */</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    CHILD_CHECK(try_o=
pen(denied, O_RDONLY) =3D=3D EACCES);</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    CHILD_CHECK(try_open(outside, O_WRONLY | O_CREAT) =3D=
=3D EACCES);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    CHI=
LD_CHECK(try_open(&quot;/etc/passwd&quot;, O_RDONLY) =3D=3D EACCES);</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    /* create and remove files in a SANDBOX_C=
REATE directory */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   CHILD_CHECK(try_open(newfile, O_WRONLY | O_CREAT) =3D=3D 0);</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    CHILD_CHECK(unlink(newfile)=
 =3D=3D 0);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    CHIL=
D_CHECK(mkdir(newfile, 0700) !=3D 0 &amp;&amp; errno =3D=3D EACCES);</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    /* executing anything is denied; if the e=
xec did succeed, the shell</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+     * exits with 3 and the parent sees the failure */</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    execl(&quot;/bin/sh&quot;, &q=
uot;sh&quot;, &quot;-c&quot;, &quot;exit 3&quot;, (char *)NULL);</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    CHILD_CHECK(errno =3D=3D E=
ACCES);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    /* replaceable files (a sym=
link to a file, and a plain file) stay</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+     * readable, but not writable, after being replaced =
by rename */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    CHI=
LD_CHECK(try_open(link, O_RDONLY) =3D=3D 0);</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    CHILD_CHECK(try_open(conf, O_RDONLY) =3D=3D 0)=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    CHILD_CHECK(wr=
ite(to_parent, &amp;c, 1) =3D=3D 1);</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    CHILD_CHECK(read(from_parent, &amp;c, 1) =3D=3D 1);</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    CHILD_CHECK(try_op=
en(link, O_RDONLY) =3D=3D 0);</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    CHILD_CHECK(try_open(realfile, O_WRONLY) =3D=3D EACCES);</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    CHILD_CHECK(try_open=
(conf, O_RDONLY) =3D=3D 0);</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    CHILD_CHECK(try_open(conf, O_WRONLY) =3D=3D EACCES);</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    sandbox_rules_free(&amp;rules);</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    _exit(0);</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+v=
oid</span><br><span style=3D"color: hsl(120, 100%, 40%);">+test_sandbox_lan=
dlock_enforced(void **state)</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    char =
path[128], path2[128];</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    int to_parent[2], from_parent[2];</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    char c;</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if=
 (!sandbox_type_supported(SANDBOX_LANDLOCK))</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+        skip();</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    strcpy(tmpdir, &quot;/=
tmp/ovpn-sandbox-XXXXXX&quot;);</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    assert_non_null(mkdtemp(tmpdir));</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    make_path(path, sizeof(path), &quot;allowed=2Etxt&quot;);</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    write_file(path, &=
quot;allowed\n&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    make_path(path, sizeof(path), &quot;denied=2Etxt&quot;);</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    write_file(path, &quot;deni=
ed\n&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    mak=
e_path(path, sizeof(path), &quot;status=2Etxt&quot;);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    write_file(path, &quot;status\n&quot;=
);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    make_path(pat=
h, sizeof(path), &quot;rw&quot;);</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    assert_int_equal(mkdir(path, 0700), 0);</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    make_path(path, sizeof(path), &qu=
ot;real&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
assert_int_equal(mkdir(path, 0700), 0);</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    make_path(path, sizeof(path), &quot;real/resolv=2Ec=
onf&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    writ=
e_file(path, &quot;nameserver 192=2E0=2E2=2E1\n&quot;);</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    make_path(path2, sizeof(path2), &qu=
ot;link=2Econf&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    assert_int_equal(symlink(path, path2), 0);</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    make_path(path, sizeof(path), &quot;conf&=
quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_i=
nt_equal(mkdir(path, 0700), 0);</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    make_path(path, sizeof(path), &quot;conf/server=2Econf&quot=
;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    write_file(p=
ath, &quot;verb 3\n&quot;);</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_=
int_equal(pipe(to_parent), 0);</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    assert_int_equal(pipe(from_parent), 0);</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    pid_t pid =3D fork();</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    assert_true(pid &gt;=3D 0);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    if (pid =3D=3D 0)</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+        close(to_parent[0]);</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+        close(from_parent[1]);</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+        landlock_child(to_parent[=
1], from_parent[0]);</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    /* close our copies of the c=
hild&#39;s ends, so that a read returns EOF</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+     * instead of blocking if the child exits early=
 */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    close(to_par=
ent[1]);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    close(f=
rom_parent[0]);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* replace real/res=
olv=2Econf with a new inode, like systemd-resolved */</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    int replaced =3D 0;</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    if (read(to_parent[0], &amp;c, 1)=
 =3D=3D 1)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+        make_path(path,=
 sizeof(path), &quot;real/resolv=2Econf=2Enew&quot;);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        write_file(path, &quot;nameserver=
 192=2E0=2E2=2E2\n&quot;);</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+        make_path(path2, sizeof(path2), &quot;real/resolv=2Econf&quo=
t;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        replace=
d =3D rename(path, path2) =3D=3D 0;</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
     /* and the config file, like an editor or sed -i would */</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+        make_path(path, sizeof(p=
ath), &quot;conf/server=2Econf=2Enew&quot;);</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+        write_file(path, &quot;verb 4\n&quot;);</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+        make_path(path=
2, sizeof(path2), &quot;conf/server=2Econf&quot;);</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+        replaced =3D replaced &amp;&amp; ren=
ame(path, path2) =3D=3D 0;</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+        assert_int_equal(write(from_parent[1], &amp;c, 1), 1);</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    int status;</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    close(from_parent[1]);</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    assert_int_equal(waitpid(pid, &amp;status, 0), pid)=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    close(to_paren=
t[0]);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    /* clean up */</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    const char *files[] =3D { &qu=
ot;allowed=2Etxt&quot;, &quot;denied=2Etxt&quot;, &quot;status=2Etxt&quot;,=
 &quot;link=2Econf&quot;,</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+                            &quot;real/resolv=2Econf&quot;, &quot;rw/=
new=2Etxt&quot;, &quot;conf/server=2Econf&quot; };</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    for (size_t i =3D 0; i &lt; SIZE(files);=
 ++i)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+        make_path(path, size=
of(path), files[i]);</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+        unlink(path);</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    make_pa=
th(path, sizeof(path), &quot;real&quot;);</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    rmdir(path);</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    make_path(path, sizeof(path), &quot;conf&quot;);</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    rmdir(path);</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    make_path(path, sizeof=
(path), &quot;rw&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    rmdir(path);</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    rmdir(tmpdir);</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_true(WI=
FEXITED(status));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  if (WEXITSTATUS(status) =3D=3D CHILD_SKIP)</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+        /* kernel without Landlock support */</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+        skip();</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    assert_int_equal(WEXITSTATUS(status), 0);</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    assert_true(replaced);</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+#endif /* ifdef HAVE_LINUX_LANDLOCK_H */=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+#endif /* ifdef TARGET_LINUX */</span>=
<br><span>diff --git a/tests/unit_tests/openvpn/test_sandbox=2Eh b/tests/un=
it_tests/openvpn/test_sandbox=2Eh</span><br><span>new file mode 100644</spa=
n><br><span>index 0000000=2E=2Eb09650c</span><br><span>--- /dev/null</span>=
<br><span>+++ b/tests/unit_tests/openvpn/test_sandbox=2Eh</span><br><span>@=
@ -0,0 +1,43 @@</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/*</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  OpenVPN -- An app=
lication to securely tunnel IP networks</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+ *             over a single UDP port, with support for=
 SSL/TLS-based</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *   =
          session authentication and key exchange,</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+ *             packet encryption, packet aut=
hentication, and</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * =
            packet compression=2E</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+ *</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * =
 Copyright (C) 2026 Robson Pereira &lt;robsonapwork@gmail=2Ecom&gt;</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+ *  This program is free software; you can r=
edistribute it and/or modify</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+ *  it under the terms of the GNU General Public License version 2=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  as published by=
 the Free Software Foundation=2E</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+ *</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  =
This program is distributed in the hope that it will be useful,</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+ *  but WITHOUT ANY WARRANTY; w=
ithout even the implied warranty of</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+ *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE=2E =
 See the</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  GNU Gen=
eral Public License for more details=2E</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+ *</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+ *  You should have received a copy of the GNU General Public License al=
ong</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  with this pr=
ogram; if not, see &lt;https://www=2Egnu=2Eorg/licenses/&gt;=2E</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+ */</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+#ifndef TEST_SANDBOX_H</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+#define TEST_SANDBOX_H</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* -=
-sandbox tests, run by the test_misc driver */</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+void test_sandbox_parse_type(void **state);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+#ifdef TARGET_LINUX</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+void test_sandbox_rules_add_grows(void **state);</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+void test_sandbox_build_rules_from_options(void **=
state);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+void test_sandbox_build_rules_s=
ingle_entry(void **state);</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#ifdef HAVE_=
LINUX_LANDLOCK_H</span><br><span style=3D"color: hsl(120, 100%, 40%);">+voi=
d test_sandbox_landlock_enforced(void **state);</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+#endif</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#end=
if /* ifdef TARGET_LINUX */</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#endif /* T=
EST_SANDBOX_H */</span><br></pre><p>To view, visit <a href=3D"https://gerri=
t=2Eopenvpn=2Enet/c/openvpn/+/2452?usp=3Demail">change 2452</a>=2E To unsub=
scribe, or for help writing mail filters, visit <a href=3D"https://gerrit=
=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope it=
emtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"acti=
on" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=
=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2452?usp=3Demail"/><meta ite=
mprop=3D"name" content=3D"View Change"/></div></div>

<div style=3D"display=
:none"> Gerrit-MessageType: newpatchset </div>
<div style=3D"display:none">=
 Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch:=
 master </div>
<div style=3D"display:none"> Gerrit-Change-Id: I58edd336b1e1=
88c82483bb1ae09480c7095378c8 </div>
<div style=3D"display:none"> Gerrit-Cha=
nge-Number: 2452 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 2 </d=
iv>
<div style=3D"display:none"> Gerrit-Owner: Frank Lichtenheld &lt;frank@=
lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: =
Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"displa=
y:none"> Gerrit-Reviewer: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt;=
 </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-d=
evel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerr=
it-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div s=
tyle=3D"display:none"> Gerrit-Attention: Frank Lichtenheld &lt;frank@lichte=
nheld=2Ecom&gt; </div>

</body></html>
--dRLgF+RLGPQ=--


--===============1786035119294695402==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============1786035119294695402==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============1786035119294695402==--

