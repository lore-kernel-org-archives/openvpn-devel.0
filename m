Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D502B606A325
	for <openvpn-devel@archiver.kernel.org>; Thu, 10 Dec 2026 12:15:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=i1hs//DO;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=kjJcbr3Z;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=G9ojOzwP;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=QmNSPVVF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=iuI6y910DAZBz8r4N6jwWnK0Dy13rDzdwYyTR786PhY=; b=i1hs//DOeAm9n6AqSJtaR20YpM
	5spuv1lwUglE/GXXGUrYaCjN+1g+S+0OapqhACKcjx7y9Jlz4jM/xrwfaV+/VhRegJQL5ri29oI74
	binUl59Ksy0C+7OLUW8A2rlk2W3PX90ZqfdZ2W9kTvjIHEd+VnWmaQGlqvug8HdVxYDU=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xbd3y-000000003Wa-2rsf;
	Thu, 10 Dec 2026 12:15:54 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xbd3x-000000003WR-3ALL
 for openvpn-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 12:15:53 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Y9YhiW6osE/kV4ihFsnS3rNj81KfY/NFp1055MGak2o=; b=kjJcbr3ZUnF2j3rVP7GNfJ8cPF
 YjmqGcVnWuGQ4Kzr2kI6aX1AXNw1fz2V3q6Vvw0EOls/x/wUVh11LR7hALJkio44dmM+qFp02K2kQ
 GXq5iTcIOxUn5mVbgpUX0xE4HYUGXEEGgNBHPXPxVEmwvLbji1ezyu1jLWqhEluKByws=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Y9YhiW6osE/kV4ihFsnS3rNj81KfY/NFp1055MGak2o=; b=G9ojOzwPLcFaacFh3EaibmEJ0z
 xfqur2EXxz5l6OFrWoiNNUXOVtSc/3mg96C/8XYInR91vAQRbKlh+UTxW9L3F4B05yYyI6drIMjCD
 jgzc6ndJQbAoFGMJhILvOJl9sKYCpG8M1vbW95XBQNzaxiqMNtlv161PrSFHdu3oSJ4I=;
Received: from mail-wm1-f48.google.com ([209.85.128.48])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xbd3r-000000006cC-3aJL for openvpn-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 12:15:52 +0000
Received: by mail-wm1-f48.google.com with SMTP id
 5b1f17b1804b1-4bc1e2f1123so6063075e9.3
 for <openvpn-devel@lists.sourceforge.net>;
 Thu, 10 Dec 2026 04:15:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796904941; x=1797509741; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=Y9YhiW6osE/kV4ihFsnS3rNj81KfY/NFp1055MGak2o=;
 b=QmNSPVVFYdN8H2hF+dXGKxWfdD83tiXfsbOp1rJNIGXRTXdEHR7wI1NG+fuoWoTfVa
 EgyPDMMgp7yaHvGIsD0bHaI5LXdfJDxPwNkGEI1OVhrWqAzWTPhVYXeUITPV+xlqkOe8
 x1YVWnirF2wq/5Ln5BnLYwDtUSKr5DxJuJOfETtFnRyExBm+wfbxvzzP8AW4/Y4txPEy
 FcGGes+wZyqh1nhvaiQAptTPYpy+P68X+QMRN9yQFj/e/LvguwTJeUzlHNbnRmQlf3m1
 OIaY3zp0z+Nrbpu48LCCnXC7z9hrBEfL0TVmgyJGLZUINImTHXpHPXuq8nA6hRMsvtyN
 lZUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796904941; x=1797509741;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=Y9YhiW6osE/kV4ihFsnS3rNj81KfY/NFp1055MGak2o=;
 b=YvcJRGuvnaDpNokhoSXEH3wnjKYnr0ZFkenm59pS6ShaRcMVtnZR901xTgWWYUJE2D
 uEpNvNgJPXbsQfR7SbW0cz2BAK1J77oegBhcARV/NPOC0LAMJSvKf6UpXKAHCVLSOzYG
 LFupXJJRDqShO5BhM5d5f7j7sl0vnSaGUS9Vzm5oQ+pUFYDZj1z7Z7ZJJ/lKM6d9UQKo
 nw46hBqydyC45MaeM1sMF6tsDeAYhqqU5TB+Dzjjb97Kc10tDn6kK/6f8QahkFZkFPQk
 VIdOeUO4iz1BXeVLphMMFuWyOjfM4EpN+Vb/8LYUU7MraTu/Vj5RvfaDuDy65LGBA9TV
 oP6Q==
X-Gm-Message-State: APuU4Z+Ag7aCpZiib8dmC73auPG9qX6IoeccLIdKd6ZispsMriyC3E6d
 Vaxmw2p6Ve3XSFYz24yVAB6dIsURepWUtp7vVntqHT8UZ1AUT+WGaHa8qMKSz0jECIs8XfnKdCF
 4k84bXvhJs03VW9md2/qj0q450GEAhCnLO+T/VKKARmVa5IMlMeXTssJ8iCm7ZD56Y1qI5ZjL+l
 oaM3bAPA==
X-Gm-Gg: AZFdTZdmwxzinPrZUvoywnkJkYrzmQsl4gr6DVYsh+iHHef19bg0uV6Fqh7o3ovcjNH
 i9Mk5o7MxbqxAUcAjMByT+rovc8Xb10TklvZe7HTk4IYpvjJoZiQyW82RBONWfXTEGnOdxcfPsa
 TAa2nwebXtwHenMG4JHkpfKOjHz/fYRHHoq1jAOtvsAPhSmlp0WIo7T6OXOW/2HRfQPCTqgnk5r
 nz0qZFlbwSSFaXx1Bi04MezMzRZlF8clfjB9cLmbNd3IHwM9CWlikH14g8gN8BdQiWGE/s3ckEX
 SgDzLt6Oank1N3uliEjM9H3GnXsnpKIXeqHq48FE2ohoHznRPMpJ/lr/DtwV0ZZzrLnn6weP9jS
 bIe3V+zvHm6KwF8nPaq3tQL8P5xSGFEtjU+2vVghzk+tk/4MkFl9XHR3OANY+H29Gv+fpCeY/cc
 GE7oTNEAd7FPe5e67a68WwWEFwupnjAOoz0hYvfdZuKynCv1N2jgLrBKCuzdU9uwVtuxjPJrFdV
 ru1fUa3ux0AnbZLUpjlDNPc3EoQfaKf/2zLA5tnZFoNhtI2l8nkRYfttfq3sJHCs4ONniM7fKoK
 BtAt1bJ9xvmWgTIkyarLCggBrw+u898atVHV08uPaj6yrjIgMAjjDPjhhs7+E9N/786y4c+Pf0G
 HHqSuHPYEVJ0yMCmTmG7+fFMb/IELY144c88sOnXoj71ZSblS2sfkPHNRuRo/eV9xcWpkbauCSz
 r0PEUk+zdksq7jBDJLOWQplKTA5WOSdcbGx4lX
X-Received: by 2002:a05:600c:8184:b0:4bb:d46d:a400 with SMTP id
 5b1f17b1804b1-4bc0ed277d4mr101814015e9.25.1796904940528; 
 Thu, 10 Dec 2026 04:15:40 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc1a02e38bsm54913915e9.12.2026.12.10.04.15.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 04:15:40 -0800 (PST)
X-Google-Original-From: "Lev Stipakov (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Thu, 10 Dec 2026 12:15:35 +0000
To: Ralf Lici <ralf@mandelbit.com>, Steffan Karger <steffan@karger.me>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 34
X-Gerrit-Change-Id: I5a7e9e13b9f9548b7ff717daae2b4a9cde3c06f2
X-Gerrit-Change-Number: 1747
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/1747?usp=email>
X-Gerrit-Commit: 77beced1ab90ca6997012e87db0728af0e7c39ae
In-Reply-To: <gerrit.1782719911000.I5a7e9e13b9f9548b7ff717daae2b4a9cde3c06f2@gerrit.openvpn.net>
References: <gerrit.1782719911000.I5a7e9e13b9f9548b7ff717daae2b4a9cde3c06f2@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzgyNzE5OTExMDAwLkk1YTdlOWUxM2I5Zjk1NDhiN2ZmNzE3ZGFhZTJiNGE5Y2RlM2MwNmYyQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <92f7618838139a403afce0dd9ddbc00d69cb291d-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xbd3r-000000006cC-3aJL
Subject: [Openvpn-devel] [L] Change in openvpn[master]: probe: Add
 --server-probe to order client remotes by probe
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Lev Stipakov \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: lstipakov@gmail.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, ralf@mandelbit.com, steffan@karger.me
Cc: "Lev Stipakov \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============6636924484402915834=="
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============6636924484402915834==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="Tts9nn3Iemc="; charset=UTF-8

--Tts9nn3Iemc=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Lev Stipakov, Ralf Lici=
, Steffan Karger=2E

Hello Arne Schwabe, Ralf Lici, Steffan Karger, 

I'd l=
ike you to reexamine a change=2E Please visit

    https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/1747?usp=3Demail

to look at the new patch set (#34)=2E
=

The following approvals got outdated and were removed:
Code-Review-1 by St=
effan Karger


Change subject: probe: Add --server-probe to order client re=
motes by probe
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=


probe: Add --server-probe to order client remotes by probe

With --server=
-probe, before connecting a client sends a probe request to
its UDP remotes=
, collects the probe replies, and reorders the connection
list so the best-=
responding server is tried first=2E The option is off by
default=2E

The pr=
obe phase is self-contained in probe_client=2Ec behind a single call
from i=
nit=2Ec (before next_connection_entry())=2E Each remote is probed at
its fi=
rst resolved address, from one UDP socket per address family in
use with th=
e socket options of the connection socket (--bind-dev,
--mark, buffer sizes=
)=2E An address several entries resolve to is probed
once and its reply cre=
dited to each of them=2E

A reply is accepted only from the address its pro=
be went to, and only
if it echoes that probe's request_id=2E Each probe get=
s a fresh random
request_id, so a spoofed reply cannot guess one, not even =
after seeing
another probe=2E probe_reply_from_packet() reads the reply in =
probe=2Ec,
where it is unit tested; replies may be up to a control channel =
packet
long, so that TLVs added later can be skipped=2E

The client never c=
ontinues a handshake from a reply, so the probes set
probe_only and the ser=
ver answers connect_lifetime 0=2E

One wave carries at most 32 probes, 5 ms=
 apart, and replies are
collected in the gaps=2E We stop listening 50 ms af=
ter whichever came
last, the final probe sent or the first reply received: =
a first reply
says the servers are answering, so the rest get that long to =
be
comparable, while with no reply at all we give up soon after the last
se=
nd=2E One second caps the whole phase=2E

Both intervals are shorter than t=
he ~15=2E6 ms tick Windows schedules on
by default, which would round every=
 wait up to that tick: measured over
ten remotes, the phase took 406-454 ms=
 instead of the 219 ms the
intervals describe=2E So the run asks for a 1 ms=
 timer resolution and
gives it back when it is done=2E

Left for follow-ups=
: binding the probe sockets like a connection socket
that binds locally (pr=
obing is skipped for such remotes until then),
round-trip time and the late=
ncy margin, control-channel wrapping (the
probe only works against a server=
 without tls-auth/tls-crypt for now),
and the second wave and family retry =
for remotes beyond the first wave=2E

Change-Id: I5a7e9e13b9f9548b7ff717daa=
e2b4a9cde3c06f2
Signed-off-by: Lev Stipakov <lev@openvpn=2Enet>
---
M CMake=
Lists=2Etxt
M doc/man-sections/client-options=2Erst
M src/openvpn/Makefile=
=2Eam
M src/openvpn/init=2Ec
M src/openvpn/options=2Ec
M src/openvpn/option=
s=2Eh
M src/openvpn/probe=2Ec
M src/openvpn/probe=2Eh
A src/openvpn/probe_c=
lient=2Ec
A src/openvpn/probe_client=2Eh
M tests/unit_tests/openvpn/test_pk=
t=2Ec
M tests/unit_tests/openvpn/test_probe=2Ec
M tests/unit_tests/openvpn/=
test_probe=2Eh
13 files changed, 716 insertions(+), 1 deletion(-)


  git p=
ull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/47/1747/34

dif=
f --git a/CMakeLists=2Etxt b/CMakeLists=2Etxt
index d9a0369=2E=2Ec72ac6c 10=
0644
--- a/CMakeLists=2Etxt
+++ b/CMakeLists=2Etxt
@@ -350,7 +350,8 @@
    =
     if (WIN32)
             target_link_libraries(${target} PUBLIC
       =
          ws2_32=2Elib crypt32=2Elib fwpuclnt=2Elib iphlpapi=2Elib
-       =
         wininet=2Elib setupapi=2Elib rpcrt4=2Elib wtsapi32=2Elib ncrypt=2E=
lib bcrypt=2Elib)
+                wininet=2Elib setupapi=2Elib rpcrt4=2Eli=
b wtsapi32=2Elib ncrypt=2Elib bcrypt=2Elib
+                winmm=2Elib)
  =
       endif ()
 
     endif ()
@@ -573,6 +574,8 @@
     src/openvpn/pool=
=2Eh
     src/openvpn/probe=2Ec
     src/openvpn/probe=2Eh
+    src/openvpn=
/probe_client=2Ec
+    src/openvpn/probe_client=2Eh
     src/openvpn/proto=
=2Ec
     src/openvpn/proto=2Eh
     src/openvpn/proxy=2Ec
diff --git a/doc=
/man-sections/client-options=2Erst b/doc/man-sections/client-options=2Erst
=
index 16309f9=2E=2Eeb10407 100644
--- a/doc/man-sections/client-options=2Er=
st
+++ b/doc/man-sections/client-options=2Erst
@@ -601,6 +601,32 @@
   seco=
nds for a response before trying the next server=2E The default value
   is=
 :code:`120`=2E This timeout includes proxy and TCP connect timeouts=2E
 
+=
--server-probe
+  Before the first connection attempt, probe the configured=
 UDP remotes
+  out-of-band and reorder the connection list based on the re=
plies=2E
+
+  A small probe message is sent to the first resolved address o=
f each UDP
+  remote, and each answering server replies with its advertised=
 priority
+  and weight=2E Servers that answered are tried before those tha=
t did not,
+  grouped by priority (lowest first); within a priority group, =
servers are
+  picked by weighted-random selection, as in DNS SRV records=
=2E All other
+  remotes, including TCP ones and those behind a SOCKS proxy=
, follow in
+  their configured order=2E
+
+  The probe is currently sent w=
ithout control-channel wrapping, so it only
+  works against a server confi=
gured without ``--tls-auth``,
+  ``--tls-crypt`` or ``--tls-crypt-v2``=2E P=
robing is skipped when a remote
+  binds a local address (``--local``, ``--=
lport``, ``--bind``)=2E
+
+  At most 32 addresses are probed; further remot=
es are not=2E The probes go
+  out 5 ms apart and replies are collected unt=
il 50 ms after whichever came
+  last, the final probe sent or the first re=
ply received, so probing
+  usually delays the first connection attempt by =
the time needed to
+  resolve each remote plus a few tens of milliseconds, =
and never by more
+  than one second=2E Probing runs once per process; a re=
connect or a SIGUSR1
+  restart does not probe again=2E Ordering by probe r=
eplaces any order that
+  ``--remote-random`` produced=2E
+
 --static-chall=
enge args
   Enable static challenge/response protocol
 
diff --git a/src/o=
penvpn/Makefile=2Eam b/src/openvpn/Makefile=2Eam
index 4c8edea=2E=2E1477e11=
 100644
--- a/src/openvpn/Makefile=2Eam
+++ b/src/openvpn/Makefile=2Eam
@@ =
-122,6 +122,7 @@
 	plugin=2Ec plugin=2Eh \
 	pool=2Ec pool=2Eh \
 	probe=2E=
c probe=2Eh \
+	probe_client=2Ec probe_client=2Eh \
 	proto=2Ec proto=2Eh \=

 	proxy=2Ec proxy=2Eh \
 	ps=2Ec ps=2Eh \
diff --git a/src/openvpn/init=2E=
c b/src/openvpn/init=2Ec
index 49fcaf6=2E=2Ef19c14c 100644
--- a/src/openvp=
n/init=2Ec
+++ b/src/openvpn/init=2Ec
@@ -47,6 +47,7 @@
 #include "ssl_ncp=
=2Eh"
 #include "tls_crypt=2Eh"
 #include "forward=2Eh"
+#include "probe_cl=
ient=2Eh"
 #include "auth_token=2Eh"
 #include "mss=2Eh"
 #include "mudp=2E=
h"
@@ -4392,6 +4393,10 @@
         }
     }
 
+    /* Probe configured remo=
tes and reorder them best-first (--server-probe);
+     * no-op otherwise=
=2E Must run before next_connection_entry() picks a remote=2E */
+    clien=
t_probe_and_order_remotes(c);
+
     /* Resets all values to the initial va=
lues from the config where needed */
     pre_connect_restore(&c->options, =
&c->c2=2Egc);
 
diff --git a/src/openvpn/options=2Ec b/src/openvpn/options=
=2Ec
index f3abd59=2E=2Efd5a76f 100644
--- a/src/openvpn/options=2Ec
+++ b/=
src/openvpn/options=2Ec
@@ -159,6 +159,8 @@
     "                      udp=
6, tcp6-server, tcp6-client\n"
     "--proto-force p : only consider protoc=
ol p in list of connection profiles=2E\n"
     "                  p =3D udp=
 or tcp\n"
+    "--server-probe  : For client, probe the UDP remotes before=
 connecting and\n"
+    "                  try them best-first=2E\n"
     "=
--connect-retry n [m] : For client, number of seconds to wait between\n"
  =
   "                  connection retries (default=3D%d)=2E On repeated retr=
ies\n"
     "                  the wait time is exponentially increased to =
a maximum of m\n"
@@ -4935,6 +4937,11 @@
         VERIFY_PERMISSION(OPT_P_G=
ENERAL);
         options->mtu_test =3D true;
     }
+    else if (streq(p[=
0], "server-probe") && !p[1])
+    {
+        VERIFY_PERMISSION(OPT_P_GENER=
AL);
+        options->server_probe =3D true;
+    }
     else if (streq(p[=
0], "nice") && p[1] && !p[2])
     {
         VERIFY_PERMISSION(OPT_P_NICE)=
;
diff --git a/src/openvpn/options=2Eh b/src/openvpn/options=2Eh
index 0112=
c5f=2E=2E0306a6c 100644
--- a/src/openvpn/options=2Eh
+++ b/src/openvpn/opt=
ions=2Eh
@@ -341,6 +341,8 @@
 
     bool mtu_test;
 
+    bool server_probe=
; /* client: probe remotes (--server-probe) and connect best-first */
+
   =
  bool mlock;
 
     int keepalive_ping; /* a proxy for ping/ping-restart *=
/
diff --git a/src/openvpn/probe=2Ec b/src/openvpn/probe=2Ec
index a410adf=
=2E=2Edbf957e 100644
--- a/src/openvpn/probe=2Ec
+++ b/src/openvpn/probe=2E=
c
@@ -29,6 +29,8 @@
 #include "probe=2Eh"
 #include "control_msg=2Eh"
 #inc=
lude "integer=2Eh"
+#include "ssl_pkt=2Eh"
+#include "session_id=2Eh"
 
 bo=
ol
 probe_request_write(struct buffer *buf, const struct probe_request *r)
=
@@ -155,6 +157,14 @@
 }
 
 bool
+probe_reply_from_packet(struct buffer *pac=
ket, struct probe_reply *reply)
+{
+    /* [opcode | key_id] [server sessio=
n id] [TLVs] */
+    return BLEN(packet) >=3D 1 + (int)SID_SIZE && (*BPTR(p=
acket) >> P_OPCODE_SHIFT) =3D=3D P_CONTROL_V2
+           && buf_advance(pa=
cket, 1 + SID_SIZE) && probe_reply_find(packet, reply);
+}
+
+bool
 probe_t=
imestamp_in_window(uint64_t probe_ts, uint64_t now, uint64_t window_secs)
 =
{
     /* both clocks are unsigned and either may be ahead, so subtract the=

diff --git a/src/openvpn/probe=2Eh b/src/openvpn/probe=2Eh
index b5b10dd=
=2E=2Ed0555df 100644
--- a/src/openvpn/probe=2Eh
+++ b/src/openvpn/probe=2E=
h
@@ -167,6 +167,17 @@
 bool probe_reply_find(struct buffer *payload, struc=
t probe_reply *reply);
 
 /**
+ * Read the probe reply from a received data=
gram: a P_CONTROL_V2 packet holding
+ * one=2E Which probe it answers, by r=
equest_id and source address, is for the
+ * caller to check=2E
+ *
+ * @pa=
ram packet   the datagram; consumed as it is read
+ * @param reply    fille=
d with the probe reply on success
+ * @return true if the datagram is a wel=
l-formed probe reply
+ */
+bool probe_reply_from_packet(struct buffer *pack=
et, struct probe_reply *reply);
+
+/**
  * Is the timestamp of a probe requ=
est close enough to our own clock?
  *
  * This is how a server bounds the =
age of the requests it answers, and with it
diff --git a/src/openvpn/probe_=
client=2Ec b/src/openvpn/probe_client=2Ec
new file mode 100644
index 000000=
0=2E=2Eaf90299
--- /dev/null
+++ b/src/openvpn/probe_client=2Ec
@@ -0,0 +1,=
555 @@
+/*
+ *  OpenVPN -- An application to securely tunnel IP networks
+ =
*             over a single TCP/UDP port, with support for SSL/TLS-based
+ =
*             session authentication and key exchange,
+ *             pack=
et encryption, packet authentication, and
+ *             packet compressio=
n=2E
+ *
+ *  Copyright (C) 2002-2026 OpenVPN Inc <sales@openvpn=2Enet>
+ *=

+ *  This program is free software; you can redistribute it and/or modify
=
+ *  it under the terms of the GNU General Public License version 2
+ *  as=
 published by the Free Software Foundation=2E
+ *
+ *  This program is dist=
ributed in the hope that it will be useful,
+ *  but WITHOUT ANY WARRANTY; =
without even the implied warranty of
+ *  MERCHANTABILITY or FITNESS FOR A =
PARTICULAR PURPOSE=2E  See the
+ *  GNU General Public License for more det=
ails=2E
+ *
+ *  You should have received a copy of the GNU General Public =
License along
+ *  with this program; if not, see <https://www=2Egnu=2Eorg/=
licenses/>=2E
+ */
+
+#ifdef HAVE_CONFIG_H
+#include "config=2Eh"
+#endif
+=

+#include "syshead=2Eh"
+
+#ifdef _WIN32
+#include <mmsystem=2Eh> /* timeB=
eginPeriod() */
+#endif
+
+#include "probe_client=2Eh"
+#include "openvpn=
=2Eh"
+#include "probe=2Eh"
+#include "ssl_pkt=2Eh"
+#include "session_id=
=2Eh"
+#include "socket=2Eh"
+#include "socket_util=2Eh"
+#include "resolve=
=2Eh"
+#include "otime=2Eh"
+#include "fdmisc=2Eh"
+#include "crypto=2Eh"
+=
#include "error=2Eh"
+
+#include "memdbg=2Eh"
+
+/* Ceiling on the whole pr=
obe phase, however the cut-off below falls=2E */
+#define PROBE_WINDOW_MS 1=
000
+
+/* Gap between two consecutive probe transmissions=2E Probes go out =
spread rather
+ * than back to back, so a long remote list does not arrive =
at the first hop as
+ * one burst=2E The gap is not idle: replies are colle=
cted during it=2E */
+#define PROBE_SPACING_MS 5
+
+/* How long we keep lis=
tening after whichever came last, the final probe sent or
+ * the first rep=
ly received=2E The first reply tells us that servers are
+ * answering, so =
the rest get that long to be comparable; with none we stop soon
+ * after t=
he last send instead of waiting out the window=2E */
+#define PROBE_CUTOFF_=
MS 50
+
+/* Most probes sent in one wave=2E Remotes beyond it are not probe=
d and keep
+ * their configured order behind the ones that answered=2E */
+=
#define PROBE_WAVE_MAX 32
+
+/* One probe socket per address family in use=
=2E */
+#define PROBE_AF_V4    0
+#define PROBE_AF_V6    1
+#define PROBE_A=
F_COUNT 2
+
+/* [opcode | key_id] [client session id] [probe request TLV] *=
/
+#define PROBE_PACKET_LEN (1 + SID_SIZE + CTRL_MSG_TLV_HEADER_LEN + PROBE=
_REQUEST_LEN)
+
+/* Where the client probes one connection entry=2E */
+str=
uct probe_target
+{
+    struct openvpn_sockaddr dest;
+    socklen_t destl=
en;   /* 0: not resolved, not probed */
+    bool sent;           /* probed=
, by its own probe or one to the same address */
+    uint64_t request_id; =
/* of that probe; random, so a reply cannot be forged
+                    =
      * without having seen the probe */
+};
+
+struct probe_run
+{
+    so=
cket_descriptor_t sd[PROBE_AF_COUNT]; /* SOCKET_UNDEFINED if that AF is una=
vailable */
+    struct session_id client_sid;
+    struct probe_request re=
q;
+    uint8_t packet[PROBE_PACKET_LEN];
+    struct timeval last_send;   =
       /* when the most recent probe went out */
+    struct timeval first_=
reply;        /* arrival of the first reply, or cleared */
+    struct time=
val window_end;         /* ceiling for the whole run */
+#ifdef TARGET_ANDR=
OID
+    bool fd_protected[PROBE_AF_COUNT]; /* VPNService protect(), once p=
er socket */
+#endif
+};
+
+/* Windows schedules on a ~15=2E6 ms tick by de=
fault, so a wait of 5 or 50 ms
+ * returns after ~15=2E6 ms and both the sp=
acing and the cut-off would be fiction=2E
+ * Ask for 1 ms for the probe ru=
n and give it back afterwards: the resolution
+ * costs power while it is r=
aised, and a run is over in well under a second=2E
+ * Elsewhere select() a=
lready waits in microseconds=2E Returns whether the
+ * resolution was rais=
ed, for probe_timer_resolution_end()=2E */
+static bool
+probe_timer_resolu=
tion_begin(void)
+{
+#ifdef _WIN32
+    return timeBeginPeriod(1) =3D=3D TI=
MERR_NOERROR;
+#else
+    return false;
+#endif
+}
+
+static void
+probe_ti=
mer_resolution_end(bool raised)
+{
+#ifdef _WIN32
+    if (raised)
+    {
+=
        timeEndPeriod(1);
+    }
+#else
+    (void)raised;
+#endif
+}
+
+/*=
 dest =3D base + ms */
+static void
+probe_tv_add_ms(struct timeval *dest, =
const struct timeval *base, long ms)
+{
+    dest->tv_sec =3D base->tv_sec =
+ ms / 1000;
+    dest->tv_usec =3D base->tv_usec + (ms % 1000) * 1000;
+  =
  if (dest->tv_usec >=3D 1000000)
+    {
+        dest->tv_sec +=3D 1;
+   =
     dest->tv_usec -=3D 1000000;
+    }
+}
+
+/* Is a strictly before b? */=

+static bool
+probe_tv_before(const struct timeval *a, const struct timeva=
l *b)
+{
+    return (a->tv_sec !=3D b->tv_sec) ? (a->tv_sec < b->tv_sec) :=
 (a->tv_usec < b->tv_usec);
+}
+
+/* af is an int so callers can pass addri=
nfo::ai_family without a narrowing
+ * conversion=2E */
+static int
+probe_=
af_index(int af)
+{
+    return (af =3D=3D AF_INET6) ? PROBE_AF_V6 : PROBE_=
AF_V4;
+}
+
+/* Can this entry be probed? Only a direct UDP remote can answ=
er=2E CE_DISABLED
+ * entries are skipped by next_connection_entry(), so pr=
obing them would rank a
+ * remote we are never going to use=2E */
+static =
bool
+probe_eligible(const struct connection_entry *ce)
+{
+    return ce->=
remote && proto_is_udp(ce->proto) && !ce->socks_proxy_server
+           &&=
 !(ce->flags & CE_DISABLED);
+}
+
+/* Send t its probe, under a fresh rando=
m request_id=2E The packet is the
+ * plaintext
+ *   [opcode | key_id=3D0]=
 [client session id] [probe request TLV]
+ * that tls_wrap_control_v2_stand=
alone() builds on the server, minus the
+ * control-channel wrapping, which=
 is a follow-up=2E */
+static bool
+probe_send(struct probe_run *run, struc=
t probe_target *t)
+{
+    const int af =3D probe_af_index(t->dest=2Eaddr=
=2Esa=2Esa_family);
+    const socket_descriptor_t sd =3D run->sd[af];
+   =
 if (sd =3D=3D SOCKET_UNDEFINED)
+    {
+        return false; /* family no=
t probed, see probe_sockets_open() */
+    }
+#ifdef TARGET_ANDROID
+    /*=
 Keep the probe out of an active tunnel, as the connection socket is=2E
+  =
   * protect_fd_nonlocal() declines a local peer, so only a non-local one
+=
     * actually protects the socket and may latch the flag=2E */
+    if (!=
run->fd_protected[af] && !addr_local(&t->dest=2Eaddr=2Esa))
+    {
+       =
 protect_fd_nonlocal(sd, &t->dest=2Eaddr=2Esa);
+        run->fd_protected[=
af] =3D true;
+    }
+#endif
+
+    struct buffer probe;
+    buf_set_write=
(&probe, run->packet, sizeof(run->packet));
+    if (!rand_bytes((uint8_t *=
)&t->request_id, sizeof(t->request_id)))
+    {
+        msg(D_LOW, "server=
-probe: no randomness available for a probe");
+        return false;
+    =
}
+    run->req=2Erequest_id =3D t->request_id;
+    /* the packet is fixed=
-size, so its length is the constant PROBE_PACKET_LEN */
+    if (!buf_writ=
e_u8(&probe, (uint8_t)(P_CONTROL_V2 << P_OPCODE_SHIFT))
+        || !sessio=
n_id_write(&run->client_sid, &probe) || !probe_request_write(&probe, &run->=
req)
+        || BLEN(&probe) !=3D (int)PROBE_PACKET_LEN
+        || sendto=
(sd, (const char *)BPTR(&probe), PROBE_PACKET_LEN, 0,
+                  (c=
onst struct sockaddr *)&t->dest, t->destlen)
+               < 0)
+    {
+ =
       msg(D_LOW, "server-probe: probe send failed");
+        return false=
;
+    }
+    openvpn_gettimeofday(&run->last_send, NULL);
+    return true=
;
+}
+
+/* Open a probe socket for each address family in use, with the soc=
ket options
+ * of the connection socket=2E Returns the number of sockets o=
pened=2E */
+static int
+probe_sockets_open(struct probe_run *run, const bo=
ol need[PROBE_AF_COUNT], const struct options *o)
+{
+    static const int =
families[PROBE_AF_COUNT] =3D { AF_INET, AF_INET6 };
+    const struct socke=
t_buffer_size sbs =3D { =2Ercvbuf =3D o->rcvbuf, =2Esndbuf =3D o->sndbuf };=

+    int opened =3D 0;
+
+    for (int i =3D 0; i < PROBE_AF_COUNT; i++)
+=
    {
+        if (!need[i])
+        {
+            continue;
+        }
+=
        run->sd[i] =3D create_socket_udp_configured((sa_family_t)families[i=
], o->sockflags, &sbs,
+                                                  o=
->mark, o->bind_dev, NULL, false, true);
+        if (run->sd[i] =3D=3D SOC=
KET_UNDEFINED)
+        {
+            msg(D_LOW, "server-probe: no usable =
%s socket, not probing %s remotes",
+                addr_family_name(famil=
ies[i]), addr_family_name(families[i]));
+            continue;
+        }
=
+        opened++;
+    }
+    return opened;
+}
+
+static void
+probe_sock=
ets_close(struct probe_run *run)
+{
+    for (int i =3D 0; i < PROBE_AF_COU=
NT; i++)
+    {
+        if (run->sd[i] !=3D SOCKET_UNDEFINED)
+        {
+=
            openvpn_close_socket(run->sd[i]);
+            run->sd[i] =3D S=
OCKET_UNDEFINED;
+        }
+    }
+}
+
+/* Record a received datagram if i=
t answers one of our probes from the address
+ * that probe went to=2E Seve=
ral entries can resolve to that address; each takes
+ * the reply=2E Return=
s how many entries it answered=2E */
+static int
+probe_handle_reply(struct=
 probe_run *run, const uint8_t *data, int len,
+                   const st=
ruct openvpn_sockaddr *from, const struct probe_target *targets,
+         =
          struct probe_result *results, int n)
+{
+    struct buffer buf;
+=
    buf_set_read(&buf, data, (size_t)len);
+    struct probe_reply reply;
+=
    if (!probe_reply_from_packet(&buf, &reply))
+    {
+        return 0;
+=
    }
+
+    /* Entries sharing a probe carry its request_id, so they all m=
atch=2E */
+    int answered =3D 0;
+    for (int j =3D 0; j < n; j++)
+   =
 {
+        if (targets[j]=2Esent && !results[j]=2Eresponded && targets[j]=
=2Erequest_id =3D=3D reply=2Erequest_id
+            && addr_port_match(fro=
m, &targets[j]=2Edest))
+        {
+            results[j]=2Eresponded =3D =
true;
+            results[j]=2Ereply =3D reply;
+            answered++;
+=
        }
+    }
+    if (answered && !tv_defined(&run->first_reply))
+    =
{
+        openvpn_gettimeofday(&run->first_reply, NULL);
+    }
+    retur=
n answered;
+}
+
+/* Receive replies until deadline, counting down *pending=
, the entries still
+ * waiting for an answer=2E With stop_when_done, also =
return once it reaches 0=2E */
+static void
+probe_receive_until(struct pro=
be_run *run, const struct timeval *deadline,
+                    const str=
uct probe_target *targets, struct probe_result *results, int n,
+          =
          int *pending, bool stop_when_done)
+{
+    while (!stop_when_done=
 || *pending > 0)
+    {
+        struct timeval tnow, timeout;
+        op=
envpn_gettimeofday(&tnow, NULL);
+        if (!probe_tv_before(&tnow, deadl=
ine))
+        {
+            return;
+        }
+        tv_delta(&timeout=
, &tnow, deadline);
+
+        fd_set readfds;
+        FD_ZERO(&readfds);
=
+        socket_descriptor_t maxsd =3D 0;
+        for (int i =3D 0; i < PR=
OBE_AF_COUNT; i++)
+        {
+            if (run->sd[i] !=3D SOCKET_UNDEF=
INED)
+            {
+                openvpn_fd_set(run->sd[i], &readfds);=

+                if (run->sd[i] > maxsd)
+                {
+             =
       maxsd =3D run->sd[i];
+                }
+            }
+        }
+=
        if (openvpn_select(maxsd + 1, &readfds, NULL, NULL, &timeout) <=3D =
0)
+        {
+            return; /* deadline reached, or error */
+      =
  }
+
+        for (int i =3D 0; i < PROBE_AF_COUNT; i++)
+        {
+     =
       if (run->sd[i] =3D=3D SOCKET_UNDEFINED || !FD_ISSET(run->sd[i], &rea=
dfds))
+            {
+                continue;
+            }
+          =
  /* A reply may carry TLVs we do not know yet and must skip, so take
+    =
         * up to a control channel packet=2E One byte more tells a longer,
=
+             * truncated datagram apart, which we cannot read and drop=2E =
*/
+            uint8_t data[TLS_CHANNEL_BUF_SIZE + 1];
+            struct=
 openvpn_sockaddr from;
+            socklen_t fromlen =3D sizeof(from);
+ =
           int len =3D (int)recvfrom(run->sd[i], (char *)data, (int)sizeof(=
data), 0,
+                                    (struct sockaddr *)&from, &f=
romlen);
+            if (len > 0 && len <=3D TLS_CHANNEL_BUF_SIZE)
+      =
      {
+                *pending -=3D probe_handle_reply(run, data, len, &=
from, targets, results, n);
+            }
+        }
+    }
+}
+
+/* Send =
one wave of probes PROBE_SPACING_MS apart, collecting replies in the
+ * ga=
ps, then listen until PROBE_CUTOFF_MS after whichever came last, the final
=
+ * probe sent or the first reply received, never past the window=2E */
+st=
atic void
+probe_wave(struct probe_run *run, struct probe_target *targets, =
struct probe_result *results, int n,
+           const struct signal_info *=
sig)
+{
+    int probes =3D 0;
+    int pending =3D 0;
+    for (int i =3D =
0; i < n && !sig->signal_received; i++)
+    {
+        if (targets[i]=2Ede=
stlen =3D=3D 0)
+        {
+            continue;
+        }
+        /* An=
 address several entries resolve to is probed once; the others
+         * =
share its probe and its reply, which may already be in=2E */
+        int o=
wner =3D -1;
+        for (int j =3D 0; j < i && owner < 0; j++)
+        {=

+            owner =3D (targets[j]=2Esent && addr_port_match(&targets[j]=
=2Edest, &targets[i]=2Edest)) ? j : -1;
+        }
+        if (owner >=3D =
0)
+        {
+            targets[i]=2Esent =3D true;
+            targets=
[i]=2Erequest_id =3D targets[owner]=2Erequest_id;
+            results[i]=
=2Eresponded =3D results[owner]=2Eresponded;
+            results[i]=2Erepl=
y =3D results[owner]=2Ereply;
+            pending +=3D results[i]=2Erespon=
ded ? 0 : 1;
+            continue;
+        }
+        if (probes =3D=3D P=
ROBE_WAVE_MAX || !probe_send(run, &targets[i]))
+        {
+            con=
tinue;
+        }
+        probes++;
+        targets[i]=2Esent =3D true;
+=
        pending++;
+
+        struct timeval gap_end;
+        probe_tv_add=
_ms(&gap_end, &run->last_send, PROBE_SPACING_MS);
+        if (probe_tv_bef=
ore(&run->window_end, &gap_end))
+        {
+            gap_end =3D run->w=
indow_end;
+        }
+        probe_receive_until(run, &gap_end, targets, =
results, n, &pending, false);
+    }
+
+    /* The first reply moves the cu=
t-off out while we are listening, so it is
+     * recomputed after every r=
eturn=2E */
+    while (pending > 0 && !sig->signal_received)
+    {
+     =
   const struct timeval *anchor =3D &run->last_send;
+        if (tv_define=
d(&run->first_reply) && probe_tv_before(anchor, &run->first_reply))
+      =
  {
+            anchor =3D &run->first_reply;
+        }
+        struct t=
imeval deadline, tnow;
+        probe_tv_add_ms(&deadline, anchor, PROBE_CU=
TOFF_MS);
+        if (probe_tv_before(&run->window_end, &deadline))
+     =
   {
+            deadline =3D run->window_end;
+        }
+        openvpn=
_gettimeofday(&tnow, NULL);
+        if (!probe_tv_before(&tnow, &deadline)=
)
+        {
+            break;
+        }
+        probe_receive_until(ru=
n, &deadline, targets, results, n, &pending, true);
+    }
+}
+
+/* Permute=
 the connection list so entries appear in ranked order=2E */
+static void
+=
probe_apply_order(struct connection_list *l, const struct probe_result *ran=
ked,
+                  struct gc_arena *gc)
+{
+    struct connection_entr=
y **reordered =3D gc_malloc(sizeof(*reordered) * (size_t)l->len, false, gc)=
;
+    for (int i =3D 0; i < l->len; i++)
+    {
+        reordered[i] =3D =
l->array[ranked[i]=2Eindex];
+    }
+    memcpy(l->array, reordered, sizeof=
(*l->array) * (size_t)l->len);
+}
+
+void
+client_probe_and_order_remotes(s=
truct context *c)
+{
+    /* Probe only once, before the first connection a=
ttempt=2E */
+    if (!c->options=2Eserver_probe || !c->first_time)
+    {
=
+        return;
+    }
+
+    struct connection_list *l =3D c->options=2Ec=
onnection_list;
+    if (!l || l->len <=3D 1)
+    {
+        return; /* no=
thing to choose between */
+    }
+
+    /* The probe sockets are not bound=
 to a local address yet, so a remote whose
+     * connection socket is wou=
ld be probed from a different source=2E */
+    for (int i =3D 0; i < l->le=
n; i++)
+    {
+        const struct connection_entry *ce =3D l->array[i];
=
+        if (probe_eligible(ce) && ce->bind_local)
+        {
+            =
msg(D_LOW, "server-probe: %s:%s binds a local address (--local, --lport, --=
bind);"
+                       " not probing, using configured order",
+  =
              ce->remote, ce->remote_port);
+            return;
+        }=

+    }
+
+    struct gc_arena gc =3D gc_new();
+    struct probe_run run =
=3D { =2Esd =3D { SOCKET_UNDEFINED, SOCKET_UNDEFINED } };
+    struct probe=
_target *targets =3D gc_malloc(sizeof(*targets) * (size_t)l->len, true, &gc=
);
+    struct probe_result *results =3D gc_malloc(sizeof(*results) * (size=
_t)l->len, true, &gc);
+
+    /* All probes carry the same session id and t=
imestamp; only the request_id
+     * differs=2E We never continue a handsh=
ake from a reply, so ask for a probe
+     * only: the server then answers =
connect_lifetime 0, and it does not mean
+     * the connection is refused=
=2E */
+    session_id_random(&run=2Eclient_sid);
+    run=2Ereq =3D (struc=
t probe_request){ =2Etimestamp =3D (uint64_t)now,
+                        =
              =2Eflags =3D PROBE_REQUEST_FLAG_PROBE_ONLY };
+
+    /* Resol=
ve every remote first, so only the address families in use get a
+     * pr=
obe socket=2E ce->af honours a udp4/udp6 remote, as the connection does=2E =
*/
+    bool need_af[PROBE_AF_COUNT] =3D { false, false };
+    for (int i =
=3D 0; i < l->len; i++)
+    {
+        results[i]=2Eindex =3D i;
+
+      =
  const struct connection_entry *ce =3D l->array[i];
+        if (!probe_el=
igible(ce))
+        {
+            continue;
+        }
+        struct ad=
drinfo *ai =3D NULL;
+        int status =3D openvpn_getaddrinfo(GETADDR_RE=
SOLVE | GETADDR_TRY_ONCE | GETADDR_DATAGRAM,
+                             =
            ce->remote, ce->remote_port, 0, NULL, ce->af, &ai);
+        if=
 (status !=3D 0 || !ai)
+        {
+            msg(D_LOW, "server-probe: %=
s:%s: could not resolve", ce->remote, ce->remote_port);
+            contin=
ue;
+        }
+        /* the first address, as getaddrinfo() ordered them=
 */
+        memcpy(&targets[i]=2Edest, ai->ai_addr, ai->ai_addrlen);
+    =
    targets[i]=2Edestlen =3D (socklen_t)ai->ai_addrlen;
+        need_af[pr=
obe_af_index(ai->ai_family)] =3D true;
+        freeaddrinfo(ai);
+    }
+
=
+    if (probe_sockets_open(&run, need_af, &c->options) =3D=3D 0)
+    {
+ =
       msg(D_LOW, "server-probe: nothing to probe; using configured order")=
;
+        gc_free(&gc);
+        return;
+    }
+
+    struct timeval star=
t;
+    openvpn_gettimeofday(&start, NULL);
+    probe_tv_add_ms(&run=2Ewin=
dow_end, &start, PROBE_WINDOW_MS);
+
+    const bool timer_raised =3D probe=
_timer_resolution_begin();
+    probe_wave(&run, targets, results, l->len, =
c->sig);
+    probe_timer_resolution_end(timer_raised);
+    probe_sockets_=
close(&run);
+
+    /* Log each remote's outcome while results[i] still map=
s to array[i]=2E */
+    int probed =3D 0, responded =3D 0, unprobed =3D 0;=

+    for (int i =3D 0; i < l->len; i++)
+    {
+        const struct conne=
ction_entry *ce =3D l->array[i];
+        if (results[i]=2Eresponded)
+    =
    {
+            responded++;
+            msg(D_LOW, "server-probe: %s:%=
s answered (priority %d, weight %d)", ce->remote,
+                ce->remo=
te_port, results[i]=2Ereply=2Epriority, results[i]=2Ereply=2Eweight);
+    =
    }
+        else if (targets[i]=2Esent)
+        {
+            msg(D_LO=
W, "server-probe: %s:%s did not answer", ce->remote, ce->remote_port);
+   =
     }
+        probed +=3D targets[i]=2Esent ? 1 : 0;
+        unprobed +=
=3D (targets[i]=2Edestlen && !targets[i]=2Esent) ? 1 : 0;
+    }
+    if (u=
nprobed)
+    {
+        msg(D_LOW, "server-probe: %d remote(s) not probed =
(at most %d probes)", unprobed,
+            PROBE_WAVE_MAX);
+    }
+
+   =
 /* Rank best-first and reorder the connection list accordingly=2E Without =
a
+     * round-trip time every responder is a candidate, so the margin is =
moot=2E */
+    probe_rank_results(results, l->len, -1, get_random);
+    p=
robe_apply_order(l, results, &gc);
+
+    msg(M_INFO, "server-probe: %d of =
%d probed remote(s) answered; connecting best-first",
+        responded, p=
robed);
+    for (int i =3D 0; i < l->len; i++)
+    {
+        msg(D_LOW, =
"server-probe:   %d=2E %s:%s", i + 1, l->array[i]->remote,
+            l->=
array[i]->remote_port);
+    }
+
+    gc_free(&gc);
+}
diff --git a/src/ope=
nvpn/probe_client=2Eh b/src/openvpn/probe_client=2Eh
new file mode 100644
i=
ndex 0000000=2E=2E293dae1
--- /dev/null
+++ b/src/openvpn/probe_client=2Eh
=
@@ -0,0 +1,44 @@
+/*
+ *  OpenVPN -- An application to securely tunnel IP n=
etworks
+ *             over a single TCP/UDP port, with support for SSL/TL=
S-based
+ *             session authentication and key exchange,
+ *       =
      packet encryption, packet authentication, and
+ *             packet =
compression=2E
+ *
+ *  Copyright (C) 2002-2026 OpenVPN Inc <sales@openvpn=
=2Enet>
+ *
+ *  This program is free software; you can redistribute it and=
/or modify
+ *  it under the terms of the GNU General Public License versio=
n 2
+ *  as published by the Free Software Foundation=2E
+ *
+ *  This prog=
ram is distributed in the hope that it will be useful,
+ *  but WITHOUT ANY=
 WARRANTY; without even the implied warranty of
+ *  MERCHANTABILITY or FIT=
NESS FOR A PARTICULAR PURPOSE=2E  See the
+ *  GNU General Public License f=
or more details=2E
+ *
+ *  You should have received a copy of the GNU Gene=
ral Public License along
+ *  with this program; if not, see <https://www=
=2Egnu=2Eorg/licenses/>=2E
+ */
+
+/**
+ * @file
+ * Client-side server-pro=
be phase: before connecting, optionally probe the
+ * configured remotes wi=
th a P_CONTROL_V2 probe request and order them
+ * best-first, so the conne=
ction loop tries the most suitable server first=2E
+ */
+
+#ifndef PROBE_CL=
IENT_H
+#define PROBE_CLIENT_H
+
+struct context;
+
+/**
+ * Probe all conf=
igured remotes and reorder the connection list best-first=2E
+ *
+ * Does n=
othing unless --server-probe is enabled=2E On any failure (or if no
+ * ser=
ver answers), the configured remote order is left unchanged and the
+ * nor=
mal connection sequence proceeds=2E
+ */
+void client_probe_and_order_remot=
es(struct context *c);
+
+#endif /* PROBE_CLIENT_H */
diff --git a/tests/un=
it_tests/openvpn/test_pkt=2Ec b/tests/unit_tests/openvpn/test_pkt=2Ec
index=
 2d95065=2E=2E8b5bc22 100644
--- a/tests/unit_tests/openvpn/test_pkt=2Ec
++=
+ b/tests/unit_tests/openvpn/test_pkt=2Ec
@@ -987,6 +987,8 @@
         cmoc=
ka_unit_test(test_probe_reply_find_rejects_unknown_mandatory),
         cmo=
cka_unit_test(test_probe_reply_find_missing),
         cmocka_unit_test(tes=
t_probe_reply_find_request_tlv),
+        cmocka_unit_test(test_probe_reply=
_from_packet),
+        cmocka_unit_test(test_probe_reply_from_packet_rejec=
ts),
         cmocka_unit_test(test_rank_responder_before_nonresponder),
  =
       cmocka_unit_test(test_rank_by_priority),
         cmocka_unit_test(t=
est_rank_candidate_band),
diff --git a/tests/unit_tests/openvpn/test_probe=
=2Ec b/tests/unit_tests/openvpn/test_probe=2Ec
index 594132a=2E=2E104f72f7 =
100644
--- a/tests/unit_tests/openvpn/test_probe=2Ec
+++ b/tests/unit_tests=
/openvpn/test_probe=2Ec
@@ -33,6 +33,8 @@
 
 #include "control_msg=2Eh"
 #i=
nclude "probe=2Eh"
+#include "ssl_pkt=2Eh"
+#include "session_id=2Eh"
 #inc=
lude "test_common=2Eh"
 #include "test_probe=2Eh"
 
@@ -682,6 +684,51 @@
  =
   gc_free(&gc);
 }
 
+/* A reply packet as a server sends it: [opcode | ke=
y_id] [session id] [reply TLV]=2E */
+static struct buffer
+reply_packet(ui=
nt8_t opcode, uint64_t request_id, struct gc_arena *gc)
+{
+    struct buff=
er buf =3D alloc_buf_gc(128, gc);
+    const struct session_id sid =3D { { =
1, 2, 3, 4, 5, 6, 7, 8 } };
+    const struct probe_reply reply =3D { =2Ere=
quest_id =3D request_id, =2Epriority =3D 3 };
+    assert_true(buf_write_u8=
(&buf, (uint8_t)(opcode << P_OPCODE_SHIFT)));
+    assert_true(session_id_w=
rite(&sid, &buf));
+    assert_true(probe_reply_write(&buf, &reply));
+    =
return buf;
+}
+
+/* A reply packet is read with its request_id and values=
=2E */
+void
+test_probe_reply_from_packet(void **state)
+{
+    struct gc_=
arena gc =3D gc_new();
+    struct probe_reply out =3D { 0 };
+
+    struct=
 buffer buf =3D reply_packet(P_CONTROL_V2, 1003, &gc);
+    assert_true(pro=
be_reply_from_packet(&buf, &out));
+    assert_true(out=2Erequest_id =3D=3D=
 1003);
+    assert_int_equal(out=2Epriority, 3);
+
+    gc_free(&gc);
+}
+=

+/* Another opcode, or a packet too short for a session id, is no probe re=
ply=2E */
+void
+test_probe_reply_from_packet_rejects(void **state)
+{
+   =
 struct gc_arena gc =3D gc_new();
+    struct probe_reply out =3D { 0 };
+
=
+    struct buffer buf =3D reply_packet(P_CONTROL_V1, 1000, &gc);
+    asse=
rt_false(probe_reply_from_packet(&buf, &out));
+
+    buf =3D reply_packet(=
P_CONTROL_V2, 1000, &gc);
+    buf=2Elen =3D (int)SID_SIZE; /* opcode and a=
ll but one session id byte */
+    assert_false(probe_reply_from_packet(&bu=
f, &out));
+
+    gc_free(&gc);
+}
+
 /* Deterministic RNG stubs for the we=
ighted-selection ordering=2E rank_rng_zero
  * makes the weighted draw alwa=
ys pick the first remaining candidate, preserving
  * order; rank_rng_fixed=
 returns a value we set to land in a chosen weight slice=2E */
diff --git a=
/tests/unit_tests/openvpn/test_probe=2Eh b/tests/unit_tests/openvpn/test_pr=
obe=2Eh
index 8859ede=2E=2E730b7b9 100644
--- a/tests/unit_tests/openvpn/te=
st_probe=2Eh
+++ b/tests/unit_tests/openvpn/test_probe=2Eh
@@ -77,6 +77,8 @=
@
 void test_probe_reply_find_missing(void **state);
 
 void test_probe_rep=
ly_find_request_tlv(void **state);
+void test_probe_reply_from_packet(void =
**state);
+void test_probe_reply_from_packet_rejects(void **state);
 
 void=
 test_rank_responder_before_nonresponder(void **state);
 

-- 
To view, vis=
it https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747?usp=3Demail
To unsubscri=
be, or for help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/=
settings?usp=3Demail

Gerrit-MessageType: newpatchset
Gerrit-Project: openv=
pn
Gerrit-Branch: master
Gerrit-Change-Id: I5a7e9e13b9f9548b7ff717daae2b4a9=
cde3c06f2
Gerrit-Change-Number: 1747
Gerrit-PatchSet: 34
Gerrit-Owner: Lev =
Stipakov <lstipakov@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvp=
n@rfc2549=2Eorg>
Gerrit-Reviewer: Ralf Lici <ralf@mandelbit=2Ecom>
Gerrit-R=
eviewer: Steffan Karger <steffan@karger=2Eme>
Gerrit-CC: openvpn-devel <ope=
nvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Ralf Lici <ralf@man=
delbit=2Ecom>
Gerrit-Attention: Lev Stipakov <lstipakov@gmail=2Ecom>
Gerrit=
-Attention: Steffan Karger <steffan@karger=2Eme>
Gerrit-Attention: Arne Sch=
wabe <arne-openvpn@rfc2549=2Eorg>

--Tts9nn3Iemc=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Lev Stipakov, Ralf Lici, Steffan Karger=
=2E </p>
<p>Lev Stipakov <strong>uploaded patch set #34</strong> to this ch=
ange=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747?us=
p=3Demail">View Change</a></p><p>The following approvals got outdated and w=
ere removed:
Code-Review-1 by Steffan Karger</p><pre class=3D"blocks" style=
=3D"font-family: monospace,monospace; white-space: pre-wrap;">probe: Add --=
server-probe to order client remotes by probe<br><br>With --server-probe, b=
efore connecting a client sends a probe request to<br>its UDP remotes, coll=
ects the probe replies, and reorders the connection<br>list so the best-res=
ponding server is tried first=2E The option is off by<br>default=2E<br><br>=
The probe phase is self-contained in probe_client=2Ec behind a single call<=
br>from init=2Ec (before next_connection_entry())=2E Each remote is probed =
at<br>its first resolved address, from one UDP socket per address family in=
<br>use with the socket options of the connection socket (--bind-dev,<br>--=
mark, buffer sizes)=2E An address several entries resolve to is probed<br>o=
nce and its reply credited to each of them=2E<br><br>A reply is accepted on=
ly from the address its probe went to, and only<br>if it echoes that probe&=
#39;s request_id=2E Each probe gets a fresh random<br>request_id, so a spoo=
fed reply cannot guess one, not even after seeing<br>another probe=2E probe=
_reply_from_packet() reads the reply in probe=2Ec,<br>where it is unit test=
ed; replies may be up to a control channel packet<br>long, so that TLVs add=
ed later can be skipped=2E<br><br>The client never continues a handshake fr=
om a reply, so the probes set<br>probe_only and the server answers connect_=
lifetime 0=2E<br><br>One wave carries at most 32 probes, 5 ms apart, and re=
plies are<br>collected in the gaps=2E We stop listening 50 ms after whichev=
er came<br>last, the final probe sent or the first reply received: a first =
reply<br>says the servers are answering, so the rest get that long to be<br=
>comparable, while with no reply at all we give up soon after the last<br>s=
end=2E One second caps the whole phase=2E<br><br>Both intervals are shorter=
 than the ~15=2E6 ms tick Windows schedules on<br>by default, which would r=
ound every wait up to that tick: measured over<br>ten remotes, the phase to=
ok 406-454 ms instead of the 219 ms the<br>intervals describe=2E So the run=
 asks for a 1 ms timer resolution and<br>gives it back when it is done=2E<b=
r><br>Left for follow-ups: binding the probe sockets like a connection sock=
et<br>that binds locally (probing is skipped for such remotes until then),<=
br>round-trip time and the latency margin, control-channel wrapping (the<br=
>probe only works against a server without tls-auth/tls-crypt for now),<br>=
and the second wave and family retry for remotes beyond the first wave=2E<b=
r><br>Change-Id: I5a7e9e13b9f9548b7ff717daae2b4a9cde3c06f2<br>Signed-off-by=
: Lev Stipakov &lt;lev@openvpn=2Enet&gt;<br>---<br>M CMakeLists=2Etxt<br>M =
doc/man-sections/client-options=2Erst<br>M src/openvpn/Makefile=2Eam<br>M s=
rc/openvpn/init=2Ec<br>M src/openvpn/options=2Ec<br>M src/openvpn/options=
=2Eh<br>M src/openvpn/probe=2Ec<br>M src/openvpn/probe=2Eh<br>A src/openvpn=
/probe_client=2Ec<br>A src/openvpn/probe_client=2Eh<br>M tests/unit_tests/o=
penvpn/test_pkt=2Ec<br>M tests/unit_tests/openvpn/test_probe=2Ec<br>M tests=
/unit_tests/openvpn/test_probe=2Eh<br>13 files changed, 716 insertions(+), =
1 deletion(-)<br><br></pre><pre class=3D"blocks" style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2E=
net:29418/openvpn refs/changes/47/1747/34</pre><pre style=3D"font-family: m=
onospace,monospace; white-space: pre-wrap;"><span>diff --git a/CMakeLists=
=2Etxt b/CMakeLists=2Etxt</span><br><span>index d9a0369=2E=2Ec72ac6c 100644=
</span><br><span>--- a/CMakeLists=2Etxt</span><br><span>+++ b/CMakeLists=2E=
txt</span><br><span>@@ -350,7 +350,8 @@</span><br><span>         if (WIN32)=
</span><br><span>             target_link_libraries(${target} PUBLIC</span>=
<br><span>                 ws2_32=2Elib crypt32=2Elib fwpuclnt=2Elib iphlpa=
pi=2Elib</span><br><span style=3D"color: hsl(0, 100%, 40%);">-             =
   wininet=2Elib setupapi=2Elib rpcrt4=2Elib wtsapi32=2Elib ncrypt=2Elib bc=
rypt=2Elib)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
        wininet=2Elib setupapi=2Elib rpcrt4=2Elib wtsapi32=2Elib ncrypt=2El=
ib bcrypt=2Elib</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
            winmm=2Elib)</span><br><span>         endif ()</span><br><span>=
 </span><br><span>     endif ()</span><br><span>@@ -573,6 +574,8 @@</span><=
br><span>     src/openvpn/pool=2Eh</span><br><span>     src/openvpn/probe=
=2Ec</span><br><span>     src/openvpn/probe=2Eh</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    src/openvpn/probe_client=2Ec</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    src/openvpn/probe_client=2Eh</=
span><br><span>     src/openvpn/proto=2Ec</span><br><span>     src/openvpn/=
proto=2Eh</span><br><span>     src/openvpn/proxy=2Ec</span><br><span>diff -=
-git a/doc/man-sections/client-options=2Erst b/doc/man-sections/client-opti=
ons=2Erst</span><br><span>index 16309f9=2E=2Eeb10407 100644</span><br><span=
>--- a/doc/man-sections/client-options=2Erst</span><br><span>+++ b/doc/man-=
sections/client-options=2Erst</span><br><span>@@ -601,6 +601,32 @@</span><b=
r><span>   seconds for a response before trying the next server=2E The defa=
ult value</span><br><span>   is :code:`120`=2E This timeout includes proxy =
and TCP connect timeouts=2E</span><br><span> </span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+--server-probe</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+  Before the first connection attempt, probe the confi=
gured UDP remotes</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
out-of-band and reorder the connection list based on the replies=2E</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+  A small probe message is sent to the first r=
esolved address of each UDP</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+  remote, and each answering server replies with its advertised pri=
ority</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  and weight=
=2E Servers that answered are tried before those that did not,</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+  grouped by priority (lowest fi=
rst); within a priority group, servers are</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+  picked by weighted-random selection, as in DNS SRV=
 records=2E All other</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+  remotes, including TCP ones and those behind a SOCKS proxy, follow in</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+  their configured or=
der=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+  The probe is currently sent wi=
thout control-channel wrapping, so it only</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+  works against a server configured without ``--tls-=
auth``,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  ``--tls-cr=
ypt`` or ``--tls-crypt-v2``=2E Probing is skipped when a remote</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+  binds a local address (``--lo=
cal``, ``--lport``, ``--bind``)=2E</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  At=
 most 32 addresses are probed; further remotes are not=2E The probes go</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+  out 5 ms apart and re=
plies are collected until 50 ms after whichever came</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+  last, the final probe sent or the first=
 reply received, so probing</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+  usually delays the first connection attempt by the time needed to=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  resolve each remo=
te plus a few tens of milliseconds, and never by more</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+  than one second=2E Probing runs once pe=
r process; a reconnect or a SIGUSR1</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+  restart does not probe again=2E Ordering by probe replace=
s any order that</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  `=
`--remote-random`` produced=2E</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+</span><br><span> --static-challenge args</span><br><span>   Ena=
ble static challenge/response protocol</span><br><span> </span><br><span>di=
ff --git a/src/openvpn/Makefile=2Eam b/src/openvpn/Makefile=2Eam</span><br>=
<span>index 4c8edea=2E=2E1477e11 100644</span><br><span>--- a/src/openvpn/M=
akefile=2Eam</span><br><span>+++ b/src/openvpn/Makefile=2Eam</span><br><spa=
n>@@ -122,6 +122,7 @@</span><br><span> 	plugin=2Ec plugin=2Eh \</span><br><=
span> 	pool=2Ec pool=2Eh \</span><br><span> 	probe=2Ec probe=2Eh \</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+	probe_client=2Ec probe_clie=
nt=2Eh \</span><br><span> 	proto=2Ec proto=2Eh \</span><br><span> 	proxy=2E=
c proxy=2Eh \</span><br><span> 	ps=2Ec ps=2Eh \</span><br><span>diff --git =
a/src/openvpn/init=2Ec b/src/openvpn/init=2Ec</span><br><span>index 49fcaf6=
=2E=2Ef19c14c 100644</span><br><span>--- a/src/openvpn/init=2Ec</span><br><=
span>+++ b/src/openvpn/init=2Ec</span><br><span>@@ -47,6 +47,7 @@</span><br=
><span> #include &quot;ssl_ncp=2Eh&quot;</span><br><span> #include &quot;tl=
s_crypt=2Eh&quot;</span><br><span> #include &quot;forward=2Eh&quot;</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+#include &quot;probe_client=
=2Eh&quot;</span><br><span> #include &quot;auth_token=2Eh&quot;</span><br><=
span> #include &quot;mss=2Eh&quot;</span><br><span> #include &quot;mudp=2Eh=
&quot;</span><br><span>@@ -4392,6 +4393,10 @@</span><br><span>         }</s=
pan><br><span>     }</span><br><span> </span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    /* Probe configured remotes and reorder them best-fi=
rst (--server-probe);</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+     * no-op otherwise=2E Must run before next_connection_entry() picks a=
 remote=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    cl=
ient_probe_and_order_remotes(c);</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+</span><br><span>     /* Resets all values to the initial valu=
es from the config where needed */</span><br><span>     pre_connect_restore=
(&amp;c-&gt;options, &amp;c-&gt;c2=2Egc);</span><br><span> </span><br><span=
>diff --git a/src/openvpn/options=2Ec b/src/openvpn/options=2Ec</span><br><=
span>index f3abd59=2E=2Efd5a76f 100644</span><br><span>--- a/src/openvpn/op=
tions=2Ec</span><br><span>+++ b/src/openvpn/options=2Ec</span><br><span>@@ =
-159,6 +159,8 @@</span><br><span>     &quot;                      udp6, tcp=
6-server, tcp6-client\n&quot;</span><br><span>     &quot;--proto-force p : =
only consider protocol p in list of connection profiles=2E\n&quot;</span><b=
r><span>     &quot;                  p =3D udp or tcp\n&quot;</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    &quot;--server-probe  : For c=
lient, probe the UDP remotes before connecting and\n&quot;</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    &quot;                  try them=
 best-first=2E\n&quot;</span><br><span>     &quot;--connect-retry n [m] : F=
or client, number of seconds to wait between\n&quot;</span><br><span>     &=
quot;                  connection retries (default=3D%d)=2E On repeated ret=
ries\n&quot;</span><br><span>     &quot;                  the wait time is =
exponentially increased to a maximum of m\n&quot;</span><br><span>@@ -4935,=
6 +4937,11 @@</span><br><span>         VERIFY_PERMISSION(OPT_P_GENERAL);</s=
pan><br><span>         options-&gt;mtu_test =3D true;</span><br><span>     =
}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    else if (streq=
(p[0], &quot;server-probe&quot;) &amp;&amp; !p[1])</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+        VERIFY_PERMISSION(OPT_P_GENERAL);</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+        options-&gt;server_probe =3D=
 true;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><=
br><span>     else if (streq(p[0], &quot;nice&quot;) &amp;&amp; p[1] &amp;&=
amp; !p[2])</span><br><span>     {</span><br><span>         VERIFY_PERMISSI=
ON(OPT_P_NICE);</span><br><span>diff --git a/src/openvpn/options=2Eh b/src/=
openvpn/options=2Eh</span><br><span>index 0112c5f=2E=2E0306a6c 100644</span=
><br><span>--- a/src/openvpn/options=2Eh</span><br><span>+++ b/src/openvpn/=
options=2Eh</span><br><span>@@ -341,6 +341,8 @@</span><br><span> </span><br=
><span>     bool mtu_test;</span><br><span> </span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    bool server_probe; /* client: probe remotes (-=
-server-probe) and connect best-first */</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+</span><br><span>     bool mlock;</span><br><span> </s=
pan><br><span>     int keepalive_ping; /* a proxy for ping/ping-restart */<=
/span><br><span>diff --git a/src/openvpn/probe=2Ec b/src/openvpn/probe=2Ec<=
/span><br><span>index a410adf=2E=2Edbf957e 100644</span><br><span>--- a/src=
/openvpn/probe=2Ec</span><br><span>+++ b/src/openvpn/probe=2Ec</span><br><s=
pan>@@ -29,6 +29,8 @@</span><br><span> #include &quot;probe=2Eh&quot;</span=
><br><span> #include &quot;control_msg=2Eh&quot;</span><br><span> #include =
&quot;integer=2Eh&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+#include &quot;ssl_pkt=2Eh&quot;</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+#include &quot;session_id=2Eh&quot;</span><br><span> </spa=
n><br><span> bool</span><br><span> probe_request_write(struct buffer *buf, =
const struct probe_request *r)</span><br><span>@@ -155,6 +157,14 @@</span><=
br><span> }</span><br><span> </span><br><span> bool</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+probe_reply_from_packet(struct buffer *pa=
cket, struct probe_reply *reply)</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /=
* [opcode | key_id] [server session id] [TLVs] */</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    return BLEN(packet) &gt;=3D 1 + (int)SID_=
SIZE &amp;&amp; (*BPTR(packet) &gt;&gt; P_OPCODE_SHIFT) =3D=3D P_CONTROL_V2=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+           &amp;&am=
p; buf_advance(packet, 1 + SID_SIZE) &amp;&amp; probe_reply_find(packet, re=
ply);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+bool</span><br><span> probe_timestamp_in_window(uin=
t64_t probe_ts, uint64_t now, uint64_t window_secs)</span><br><span> {</spa=
n><br><span>     /* both clocks are unsigned and either may be ahead, so su=
btract the</span><br><span>diff --git a/src/openvpn/probe=2Eh b/src/openvpn=
/probe=2Eh</span><br><span>index b5b10dd=2E=2Ed0555df 100644</span><br><spa=
n>--- a/src/openvpn/probe=2Eh</span><br><span>+++ b/src/openvpn/probe=2Eh</=
span><br><span>@@ -167,6 +167,17 @@</span><br><span> bool probe_reply_find(=
struct buffer *payload, struct probe_reply *reply);</span><br><span> </span=
><br><span> /**</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * R=
ead the probe reply from a received datagram: a P_CONTROL_V2 packet holding=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * one=2E Which pro=
be it answers, by request_id and source address, is for the</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+ * caller to check=2E</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+ * @param packet   the datagram; consumed as it is=
 read</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * @param repl=
y    filled with the probe reply on success</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+ * @return true if the datagram is a well-formed pr=
obe reply</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ */</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+bool probe_reply_from_pack=
et(struct buffer *packet, struct probe_reply *reply);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+/**</span><br><span>  * Is the timestamp of a probe request =
close enough to our own clock?</span><br><span>  *</span><br><span>  * This=
 is how a server bounds the age of the requests it answers, and with it</sp=
an><br><span>diff --git a/src/openvpn/probe_client=2Ec b/src/openvpn/probe_=
client=2Ec</span><br><span>new file mode 100644</span><br><span>index 00000=
00=2E=2Eaf90299</span><br><span>--- /dev/null</span><br><span>+++ b/src/ope=
nvpn/probe_client=2Ec</span><br><span>@@ -0,0 +1,555 @@</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+/*</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+ *  OpenVPN -- An application to securely tunnel IP netw=
orks</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *             =
over a single TCP/UDP port, with support for SSL/TLS-based</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+ *             session authenticatio=
n and key exchange,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
 *             packet encryption, packet authentication, and</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+ *             packet compression=
=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+ *  Copyright (C) 2002-2026 OpenV=
PN Inc &lt;sales@openvpn=2Enet&gt;</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+ *</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *=
  This program is free software; you can redistribute it and/or modify</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  it under the terms o=
f the GNU General Public License version 2</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+ *  as published by the Free Software Foundation=2E<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+ *  This program is distributed in th=
e hope that it will be useful,</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+ *  but WITHOUT ANY WARRANTY; without even the implied warranty =
of</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  MERCHANTABILI=
TY or FITNESS FOR A PARTICULAR PURPOSE=2E  See the</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+ *  GNU General Public License for more deta=
ils=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+ *  You should have received a=
 copy of the GNU General Public License along</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+ *  with this program; if not, see &lt;https://ww=
w=2Egnu=2Eorg/licenses/&gt;=2E</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+ */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+#ifdef HAVE_CONFIG_H</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+#include &quot;config=
=2Eh&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#endif</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+#include &quot;syshead=2Eh&quot;</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+#ifdef _WIN32</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+#include &lt;mmsystem=2Eh&gt; /* timeBeginPeriod() */=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+#include &quot;probe_client=2Eh&quot;</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+#include &quot;openvpn=2Eh&quot;<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+#include &quot;probe=
=2Eh&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#include =
&quot;ssl_pkt=2Eh&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+#include &quot;session_id=2Eh&quot;</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+#include &quot;socket=2Eh&quot;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+#include &quot;socket_util=2Eh&quot;</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+#include &quot;resolve=
=2Eh&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#include =
&quot;otime=2Eh&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+#include &quot;fdmisc=2Eh&quot;</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+#include &quot;crypto=2Eh&quot;</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+#include &quot;error=2Eh&quot;</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+#include &quot;memdbg=2Eh&quot;</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+/* Ceiling on the whole probe phase, however the cut-off below f=
alls=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#define P=
ROBE_WINDOW_MS 1000</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* Gap between two =
consecutive probe transmissions=2E Probes go out spread rather</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+ * than back to back, so a long =
remote list does not arrive at the first hop as</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+ * one burst=2E The gap is not idle: replies ar=
e collected during it=2E */</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+#define PROBE_SPACING_MS 5</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* H=
ow long we keep listening after whichever came last, the final probe sent o=
r</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * the first reply=
 received=2E The first reply tells us that servers are</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+ * answering, so the rest get that long =
to be comparable; with none we stop soon</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+ * after the last send instead of waiting out the wind=
ow=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#define PRO=
BE_CUTOFF_MS 50</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+/* Most probes sent in =
one wave=2E Remotes beyond it are not probed and keep</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+ * their configured order behind the ones=
 that answered=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+#define PROBE_WAVE_MAX 32</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* One probe=
 socket per address family in use=2E */</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+#define PROBE_AF_V4    0</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+#define PROBE_AF_V6    1</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+#define PROBE_AF_COUNT 2</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+/* [opcode | key_id] [client session id] [probe request TLV=
] */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#define PROBE_P=
ACKET_LEN (1 + SID_SIZE + CTRL_MSG_TLV_HEADER_LEN + PROBE_REQUEST_LEN)</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+/* Where the client probes one connection=
 entry=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+struct =
probe_target</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct openvpn_sockad=
dr dest;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    socklen=
_t destlen;   /* 0: not resolved, not probed */</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    bool sent;           /* probed, by its own =
probe or one to the same address */</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    uint64_t request_id; /* of that probe; random, so a rep=
ly cannot be forged</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
                          * without having seen the probe */</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+};</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+struct probe_run</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    socket_descr=
iptor_t sd[PROBE_AF_COUNT]; /* SOCKET_UNDEFINED if that AF is unavailable *=
/</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct session=
_id client_sid;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
struct probe_request req;</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    uint8_t packet[PROBE_PACKET_LEN];</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    struct timeval last_send;          /* when the =
most recent probe went out */</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    struct timeval first_reply;        /* arrival of the first re=
ply, or cleared */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   struct timeval window_end;         /* ceiling for the whole run */</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+#ifdef TARGET_ANDROID</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    bool fd_protected[P=
ROBE_AF_COUNT]; /* VPNService protect(), once per socket */</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+};</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* Window=
s schedules on a ~15=2E6 ms tick by default, so a wait of 5 or 50 ms</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+ * returns after ~15=2E6 m=
s and both the spacing and the cut-off would be fiction=2E</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+ * Ask for 1 ms for the probe run an=
d give it back afterwards: the resolution</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+ * costs power while it is raised, and a run is over =
in well under a second=2E</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+ * Elsewhere select() already waits in microseconds=2E Returns whethe=
r the</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * resolution =
was raised, for probe_timer_resolution_end()=2E */</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+static bool</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+probe_timer_resolution_begin(void)</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+#ifdef _WIN32</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    return timeBeginPeriod(1) =3D=3D TIMERR_NOERROR;</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+#else</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    return false;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static void</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+probe_timer_resolution_e=
nd(bool raised)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+#ifdef _WIN32</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    if (raised)</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+        timeEndPeriod(1);</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+#else</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    (void)raised;</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+#endif</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+/* dest =3D base + ms */</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+static void</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+probe_tv_add_ms(struct timeval *dest, const stru=
ct timeval *base, long ms)</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    dest-&g=
t;tv_sec =3D base-&gt;tv_sec + ms / 1000;</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    dest-&gt;tv_usec =3D base-&gt;tv_usec + (ms % 100=
0) * 1000;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (d=
est-&gt;tv_usec &gt;=3D 1000000)</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
       dest-&gt;tv_sec +=3D 1;</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+        dest-&gt;tv_usec -=3D 1000000;</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* Is a strictly befo=
re b? */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static bool=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+probe_tv_before(con=
st struct timeval *a, const struct timeval *b)</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    return (a-&gt;tv_sec !=3D b-&gt;tv_sec) ? (a-&gt;tv_sec &lt; b=
-&gt;tv_sec) : (a-&gt;tv_usec &lt; b-&gt;tv_usec);</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* af =
is an int so callers can pass addrinfo::ai_family without a narrowing</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+ * conversion=2E */</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+static int</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+probe_af_index(int af)</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    return (af =3D=3D AF_INET6) ? PROBE_AF_V6 : P=
ROBE_AF_V4;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+/* Can this entry be probed? Only a direct UD=
P remote can answer=2E CE_DISABLED</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+ * entries are skipped by next_connection_entry(), so probin=
g them would rank a</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
 * remote we are never going to use=2E */</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+static bool</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+probe_eligible(const struct connection_entry *ce)</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    return ce-&gt;remote &amp;&amp; proto_is_udp(=
ce-&gt;proto) &amp;&amp; !ce-&gt;socks_proxy_server</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+           &amp;&amp; !(ce-&gt;flags &amp=
; CE_DISABLED);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+/* Send t its probe, under a fresh random=
 request_id=2E The packet is the</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+ * plaintext</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+ *   [opcode | key_id=3D0] [client session id] [probe request TLV]</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+ * that tls_wrap_contr=
ol_v2_standalone() builds on the server, minus the</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+ * control-channel wrapping, which is a foll=
ow-up=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static b=
ool</span><br><span style=3D"color: hsl(120, 100%, 40%);">+probe_send(struc=
t probe_run *run, struct probe_target *t)</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    const int af =3D probe_af_index(t-&gt;dest=2Eaddr=2Esa=2Esa_family)=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    const socket_d=
escriptor_t sd =3D run-&gt;sd[af];</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    if (sd =3D=3D SOCKET_UNDEFINED)</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+        return false; /* family not probed, see probe_sock=
ets_open() */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+#ifdef TARGET_ANDROI=
D</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* Keep the pr=
obe out of an active tunnel, as the connection socket is=2E</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+     * protect_fd_nonlocal() declin=
es a local peer, so only a non-local one</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+     * actually protects the socket and may latch the =
flag=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (!=
run-&gt;fd_protected[af] &amp;&amp; !addr_local(&amp;t-&gt;dest=2Eaddr=2Esa=
))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+        protect_fd_nonlocal(sd,=
 &amp;t-&gt;dest=2Eaddr=2Esa);</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+        run-&gt;fd_protected[af] =3D true;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+#endif</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct b=
uffer probe;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    buf=
_set_write(&amp;probe, run-&gt;packet, sizeof(run-&gt;packet));</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    if (!rand_bytes((uint8_t *)=
&amp;t-&gt;request_id, sizeof(t-&gt;request_id)))</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+        msg(D_LOW, &quot;server-probe: no randomness availa=
ble for a probe&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+        return false;</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    run-=
&gt;req=2Erequest_id =3D t-&gt;request_id;</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    /* the packet is fixed-size, so its length is th=
e constant PROBE_PACKET_LEN */</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    if (!buf_write_u8(&amp;probe, (uint8_t)(P_CONTROL_V2 &lt;&lt=
; P_OPCODE_SHIFT))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
       || !session_id_write(&amp;run-&gt;client_sid, &amp;probe) || !probe_=
request_write(&amp;probe, &amp;run-&gt;req)</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+        || BLEN(&amp;probe) !=3D (int)PROBE_PACKET_=
LEN</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        || sendt=
o(sd, (const char *)BPTR(&amp;probe), PROBE_PACKET_LEN, 0,</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+                  (const struct sock=
addr *)&amp;t-&gt;dest, t-&gt;destlen)</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+               &lt; 0)</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+        msg(D_LOW, &quot;server-probe: probe send failed&quot;);</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+        return false;<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    openvpn_gettimeofday(&amp;run-=
&gt;last_send, NULL);</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    return true;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+/* Open a probe socket for each addres=
s family in use, with the socket options</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+ * of the connection socket=2E Returns the number of s=
ockets opened=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
static int</span><br><span style=3D"color: hsl(120, 100%, 40%);">+probe_soc=
kets_open(struct probe_run *run, const bool need[PROBE_AF_COUNT], const str=
uct options *o)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    static const int f=
amilies[PROBE_AF_COUNT] =3D { AF_INET, AF_INET6 };</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    const struct socket_buffer_size sbs =3D =
{ =2Ercvbuf =3D o-&gt;rcvbuf, =2Esndbuf =3D o-&gt;sndbuf };</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    int opened =3D 0;</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    for (int i =3D 0; i &lt; PROBE_AF_COUNT; i++)</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+        if (!need[i])</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+            continue;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+        run-&gt;sd[i] =3D create_socket_udp_configu=
red((sa_family_t)families[i], o-&gt;sockflags, &amp;sbs,</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+                                      =
            o-&gt;mark, o-&gt;bind_dev, NULL, false, true);</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+        if (run-&gt;sd[i] =3D=3D SO=
CKET_UNDEFINED)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            ms=
g(D_LOW, &quot;server-probe: no usable %s socket, not probing %s remotes&qu=
ot;,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+               =
 addr_family_name(families[i]), addr_family_name(families[i]));</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+            continue;</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+        opened++;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    return opened;</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static void</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+probe_sockets_close(struct=
 probe_run *run)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    for (int i =3D 0;=
 i &lt; PROBE_AF_COUNT; i++)</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
   if (run-&gt;sd[i] !=3D SOCKET_UNDEFINED)</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+        {</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+            openvpn_close_socket(run-&gt;sd[i]);</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+            run-&gt;sd[i] =3D SO=
CKET_UNDEFINED;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+/* Record a received datagram if it answers one of our probes fro=
m the address</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * tha=
t probe went to=2E Several entries can resolve to that address; each takes<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * the reply=2E Retu=
rns how many entries it answered=2E */</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+static int</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+probe_handle_reply(struct probe_run *run, const uint8_t *data, in=
t len,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+             =
      const struct openvpn_sockaddr *from, const struct probe_target *targe=
ts,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+                =
   struct probe_result *results, int n)</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    struct buffer buf;</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    buf_set_read(&amp;buf, data, (size_t)len);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    struct probe_reply reply;</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    if (!probe_reply_from_packe=
t(&amp;buf, &amp;reply))</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        r=
eturn 0;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    /* Entries sharing a probe carry its req=
uest_id, so they all match=2E */</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    int answered =3D 0;</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    for (int j =3D 0; j &lt; n; j++)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+        if (targets[j]=2Esent &amp;&amp; !results[j]=2E=
responded &amp;&amp; targets[j]=2Erequest_id =3D=3D reply=2Erequest_id</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+            &amp;&amp; a=
ddr_port_match(from, &amp;targets[j]=2Edest))</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+            results[j]=2Eresponded =3D true;</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+            results[j]=2Ereply =3D=
 reply;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            =
answered++;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    if (answered &amp;&amp; !tv_=
defined(&amp;run-&gt;first_reply))</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+        openvpn_gettimeofday(&amp;run-&gt;first_reply, NULL);</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    return answered;</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* Rece=
ive replies until deadline, counting down *pending, the entries still</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+ * waiting for an answer=
=2E With stop_when_done, also return once it reaches 0=2E */</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+static void</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+probe_receive_until(struct probe_run *run=
, const struct timeval *deadline,</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+                    const struct probe_target *targets, struc=
t probe_result *results, int n,</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+                    int *pending, bool stop_when_done)</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    while (!stop_when_done || *pending &gt; 0)=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+        struct timeval tnow, time=
out;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        openvpn=
_gettimeofday(&amp;tnow, NULL);</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+        if (!probe_tv_before(&amp;tnow, deadline))</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+            return;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+        tv_delta(&amp;timeout, &amp;tnow, deadline)=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+        fd_set readfds;</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+        FD_ZERO(&amp;readfds);</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+        socket_descrip=
tor_t maxsd =3D 0;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
       for (int i =3D 0; i &lt; PROBE_AF_COUNT; i++)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+            if (run-&gt;sd[i] !=3D SOCKET_UNDEFINED=
)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            {</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+                openvpn_=
fd_set(run-&gt;sd[i], &amp;readfds);</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+                if (run-&gt;sd[i] &gt; maxsd)</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+                {</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+                    maxsd =3D run-=
&gt;sd[i];</span><br><span style=3D"color: hsl(120, 100%, 40%);">+         =
       }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+           =
 }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+        if (openvpn_select(=
maxsd + 1, &amp;readfds, NULL, NULL, &amp;timeout) &lt;=3D 0)</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+            return; /* deadline reached, =
or error */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+        for (int i =3D 0; i &lt; PROB=
E_AF_COUNT; i++)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
     {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            i=
f (run-&gt;sd[i] =3D=3D SOCKET_UNDEFINED || !FD_ISSET(run-&gt;sd[i], &amp;r=
eadfds))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+           =
 {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+                c=
ontinue;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+           =
 }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            /* A =
reply may carry TLVs we do not know yet and must skip, so take</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+             * up to a control c=
hannel packet=2E One byte more tells a longer,</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+             * truncated datagram apart, which w=
e cannot read and drop=2E */</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+            uint8_t data[TLS_CHANNEL_BUF_SIZE + 1];</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+            struct openvpn_sockadd=
r from;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            =
socklen_t fromlen =3D sizeof(from);</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+            int len =3D (int)recvfrom(run-&gt;sd[i], (char =
*)data, (int)sizeof(data), 0,</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+                                    (struct sockaddr *)&amp;from,=
 &amp;fromlen);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
        if (len &gt; 0 &amp;&amp; len &lt;=3D TLS_CHANNEL_BUF_SIZE)</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+            {</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+                *pending -=3D pro=
be_handle_reply(run, data, len, &amp;from, targets, results, n);</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+            }</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+/* Send one wave of pr=
obes PROBE_SPACING_MS apart, collecting replies in the</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+ * gaps, then listen until PROBE_CUTOFF_=
MS after whichever came last, the final</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+ * probe sent or the first reply received, never past t=
he window=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+stat=
ic void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+probe_wave(s=
truct probe_run *run, struct probe_target *targets, struct probe_result *re=
sults, int n,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
     const struct signal_info *sig)</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  int probes =3D 0;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    int pending =3D 0;</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    for (int i =3D 0; i &lt; n &amp;&amp; !sig-&gt;signal_received; i++)=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+        if (targets[i]=2Edestlen =
=3D=3D 0)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        {<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+            continue=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+        /* An address severa=
l entries resolve to is probed once; the others</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+         * share its probe and its reply, which=
 may already be in=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+        int owner =3D -1;</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+        for (int j =3D 0; j &lt; i &amp;&amp; owner &lt; 0; j++)=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        {</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+            owner =3D (target=
s[j]=2Esent &amp;&amp; addr_port_match(&amp;targets[j]=2Edest, &amp;targets=
[i]=2Edest)) ? j : -1;</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+        }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
 if (owner &gt;=3D 0)</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+        {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
    targets[i]=2Esent =3D true;</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+            targets[i]=2Erequest_id =3D targets[owner]=2Ereques=
t_id;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            re=
sults[i]=2Eresponded =3D results[owner]=2Eresponded;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+            results[i]=2Ereply =3D result=
s[owner]=2Ereply;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
          pending +=3D results[i]=2Eresponded ? 0 : 1;</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+            continue;</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+        if (probes =3D=3D PROBE_WAVE_MAX || !pro=
be_send(run, &amp;targets[i]))</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+        {</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+            continue;</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+        }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
 probes++;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        t=
argets[i]=2Esent =3D true;</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+        pending++;</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        struc=
t timeval gap_end;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
       probe_tv_add_ms(&amp;gap_end, &amp;run-&gt;last_send, PROBE_SPACING_=
MS);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        if (pro=
be_tv_before(&amp;run-&gt;window_end, &amp;gap_end))</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+            gap_end =3D run-&gt;window_end;</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+        probe_receive_until(run, &amp=
;gap_end, targets, results, n, &amp;pending, false);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    /* The first reply moves the cut-off out while we are listening, so it=
 is</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     * recompute=
d after every return=2E */</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    while (pending &gt; 0 &amp;&amp; !sig-&gt;signal_received)</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+        const struct timeval *anchor =
=3D &amp;run-&gt;last_send;</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+        if (tv_defined(&amp;run-&gt;first_reply) &amp;&amp; probe_t=
v_before(anchor, &amp;run-&gt;first_reply))</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+        {</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+            anchor =3D &amp;run-&gt;first_reply;</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        struct timeval deadline, tnow;</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+        probe_tv_add_m=
s(&amp;deadline, anchor, PROBE_CUTOFF_MS);</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+        if (probe_tv_before(&amp;run-&gt;window_end,=
 &amp;deadline))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
     {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            d=
eadline =3D run-&gt;window_end;</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+        }</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+        openvpn_gettimeofday(&amp;tnow, NULL);</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+        if (!probe_tv_before(&amp;tnow, &amp;d=
eadline))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        {<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+            break;</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+        probe_receive_until(run=
, &amp;deadline, targets, results, n, &amp;pending, true);</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* Permute t=
he connection list so entries appear in ranked order=2E */</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+static void</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+probe_apply_order(struct connection_list *l,=
 const struct probe_result *ranked,</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+                  struct gc_arena *gc)</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    struct connection_entry **reordered =3D gc_malloc(size=
of(*reordered) * (size_t)l-&gt;len, false, gc);</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    for (int i =3D 0; i &lt; l-&gt;len; i++)</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+        reordered[i] =3D l-&gt;array=
[ranked[i]=2Eindex];</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    memcpy(l-=
&gt;array, reordered, sizeof(*l-&gt;array) * (size_t)l-&gt;len);</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+client_=
probe_and_order_remotes(struct context *c)</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    /* Probe only once, before the first connection attempt=2E */</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (!c-&gt;options=
=2Eserver_probe || !c-&gt;first_time)</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+        return;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    struct connection_list *l =3D=
 c-&gt;options=2Econnection_list;</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    if (!l || l-&gt;len &lt;=3D 1)</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+        return; /* nothing to choose between */</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    /* The probe sockets are not bound to a local address yet, so=
 a remote whose</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
 * connection socket is would be probed from a different source=2E */</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    for (int i =3D 0; i &=
lt; l-&gt;len; i++)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        const =
struct connection_entry *ce =3D l-&gt;array[i];</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+        if (probe_eligible(ce) &amp;&amp; ce-&g=
t;bind_local)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
  {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            msg(=
D_LOW, &quot;server-probe: %s:%s binds a local address (--local, --lport, -=
-bind);&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
                 &quot; not probing, using configured order&quot;,</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+                ce-&gt;remot=
e, ce-&gt;remote_port);</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+            return;</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+        }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    struct gc_arena gc =3D gc_new();</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct probe_run r=
un =3D { =2Esd =3D { SOCKET_UNDEFINED, SOCKET_UNDEFINED } };</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    struct probe_target *targets =
=3D gc_malloc(sizeof(*targets) * (size_t)l-&gt;len, true, &amp;gc);</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    struct probe_result *re=
sults =3D gc_malloc(sizeof(*results) * (size_t)l-&gt;len, true, &amp;gc);</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    /* All probes carry the same session=
 id and timestamp; only the request_id</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+     * differs=2E We never continue a handshake from a r=
eply, so ask for a probe</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+     * only: the server then answers connect_lifetime 0, and it does n=
ot mean</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     * the c=
onnection is refused=2E */</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    session_id_random(&amp;run=2Eclient_sid);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    run=2Ereq =3D (struct probe_request){=
 =2Etimestamp =3D (uint64_t)now,</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+                                      =2Eflags =3D PROBE_REQUE=
ST_FLAG_PROBE_ONLY };</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* Resolve ev=
ery remote first, so only the address families in use get a</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+     * probe socket=2E ce-&gt;af ho=
nours a udp4/udp6 remote, as the connection does=2E */</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    bool need_af[PROBE_AF_COUNT] =3D { f=
alse, false };</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    f=
or (int i =3D 0; i &lt; l-&gt;len; i++)</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+        results[i]=2Eindex =3D i;</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+        const struct connection_entry *ce =3D l-&gt;array[i];</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+        if (!probe_eligible(ce))=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        {</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+            continue;</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+        struct addrinfo *ai =3D NULL;=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        int status =
=3D openvpn_getaddrinfo(GETADDR_RESOLVE | GETADDR_TRY_ONCE | GETADDR_DATAGR=
AM,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+                =
                         ce-&gt;remote, ce-&gt;remote_port, 0, NULL, ce-&gt=
;af, &amp;ai);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
   if (status !=3D 0 || !ai)</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+        {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
           msg(D_LOW, &quot;server-probe: %s:%s: could not resolve&quot;, c=
e-&gt;remote, ce-&gt;remote_port);</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+            continue;</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+        }</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+        /* the first address, as getaddrinfo() ordered them */</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+        memcpy(&amp;targe=
ts[i]=2Edest, ai-&gt;ai_addr, ai-&gt;ai_addrlen);</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+        targets[i]=2Edestlen =3D (socklen_t)a=
i-&gt;ai_addrlen;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
      need_af[probe_af_index(ai-&gt;ai_family)] =3D true;</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+        freeaddrinfo(ai);</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    if (probe_sockets_open(&amp;run, need_af, &amp;c-&gt;options=
) =3D=3D 0)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+        msg(D_LOW, &qu=
ot;server-probe: nothing to probe; using configured order&quot;);</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+        gc_free(&amp;gc);</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+        return;</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    struct timeval start;</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    openvpn_gettimeofday(&amp;start, NULL);</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    probe_tv_add_ms(&amp;run=
=2Ewindow_end, &amp;start, PROBE_WINDOW_MS);</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    const bool timer_raised =3D probe_timer_resolution_begin();</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    probe_wave(&amp;run, =
targets, results, l-&gt;len, c-&gt;sig);</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    probe_timer_resolution_end(timer_raised);</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    probe_sockets_close(&amp=
;run);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    /* Log each remote&#39;s out=
come while results[i] still maps to array[i]=2E */</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    int probed =3D 0, responded =3D 0, unpro=
bed =3D 0;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    for (=
int i =3D 0; i &lt; l-&gt;len; i++)</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+        const struct connection_entry *ce =3D l-&gt;array[i];</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+        if (results[i]=2Erespon=
ded)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        {</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+            responded++;<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+            msg(D_LO=
W, &quot;server-probe: %s:%s answered (priority %d, weight %d)&quot;, ce-&g=
t;remote,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+          =
      ce-&gt;remote_port, results[i]=2Ereply=2Epriority, results[i]=2Ereply=
=2Eweight);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        else if (t=
argets[i]=2Esent)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
      {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            =
msg(D_LOW, &quot;server-probe: %s:%s did not answer&quot;, ce-&gt;remote, c=
e-&gt;remote_port);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
        }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        pr=
obed +=3D targets[i]=2Esent ? 1 : 0;</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+        unprobed +=3D (targets[i]=2Edestlen &amp;&amp; !ta=
rgets[i]=2Esent) ? 1 : 0;</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (=
unprobed)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+        msg(D_LOW, &quot=
;server-probe: %d remote(s) not probed (at most %d probes)&quot;, unprobed,=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            PROBE_W=
AVE_MAX);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    /* Rank best-first and reorder the co=
nnection list accordingly=2E Without a</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+     * round-trip time every responder is a candidate, s=
o the margin is moot=2E */</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    probe_rank_results(results, l-&gt;len, -1, get_random);</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    probe_apply_order(l, res=
ults, &amp;gc);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    msg(M_INFO, &quot;s=
erver-probe: %d of %d probed remote(s) answered; connecting best-first&quot=
;,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        responded=
, probed);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    for (=
int i =3D 0; i &lt; l-&gt;len; i++)</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+        msg(D_LOW, &quot;server-probe:   %d=2E %s:%s&quot;, i + 1, l-&gt;=
array[i]-&gt;remote,</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+            l-&gt;array[i]-&gt;remote_port);</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    gc_=
free(&amp;gc);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</sp=
an><br><span>diff --git a/src/openvpn/probe_client=2Eh b/src/openvpn/probe_=
client=2Eh</span><br><span>new file mode 100644</span><br><span>index 00000=
00=2E=2E293dae1</span><br><span>--- /dev/null</span><br><span>+++ b/src/ope=
nvpn/probe_client=2Eh</span><br><span>@@ -0,0 +1,44 @@</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+/*</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+ *  OpenVPN -- An application to securely tunnel IP netwo=
rks</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *             o=
ver a single TCP/UDP port, with support for SSL/TLS-based</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+ *             session authentication=
 and key exchange,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
*             packet encryption, packet authentication, and</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+ *             packet compression=
=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+ *  Copyright (C) 2002-2026 OpenV=
PN Inc &lt;sales@openvpn=2Enet&gt;</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+ *</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *=
  This program is free software; you can redistribute it and/or modify</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  it under the terms o=
f the GNU General Public License version 2</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+ *  as published by the Free Software Foundation=2E<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+ *  This program is distributed in th=
e hope that it will be useful,</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+ *  but WITHOUT ANY WARRANTY; without even the implied warranty =
of</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  MERCHANTABILI=
TY or FITNESS FOR A PARTICULAR PURPOSE=2E  See the</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+ *  GNU General Public License for more deta=
ils=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+ *  You should have received a=
 copy of the GNU General Public License along</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+ *  with this program; if not, see &lt;https://ww=
w=2Egnu=2Eorg/licenses/&gt;=2E</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+ */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+/**</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+ * @file</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+ * Client-side server-probe phase: before connectin=
g, optionally probe the</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+ * configured remotes with a P_CONTROL_V2 probe request and order them<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * best-first, so th=
e connection loop tries the most suitable server first=2E</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+ */</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+#ifndef PROBE_CLIENT_H</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+#define PROBE_CLIENT_H</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+struct con=
text;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+/**</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+ * Probe all configured remotes and reorder the c=
onnection list best-first=2E</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+ *</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * Does =
nothing unless --server-probe is enabled=2E On any failure (or if no</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+ * server answers), the co=
nfigured remote order is left unchanged and the</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+ * normal connection sequence proceeds=2E</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+ */</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+void client_probe_and_order_remotes(struc=
t context *c);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+#endif /* PROBE_CLIENT_H=
 */</span><br><span>diff --git a/tests/unit_tests/openvpn/test_pkt=2Ec b/te=
sts/unit_tests/openvpn/test_pkt=2Ec</span><br><span>index 2d95065=2E=2E8b5b=
c22 100644</span><br><span>--- a/tests/unit_tests/openvpn/test_pkt=2Ec</spa=
n><br><span>+++ b/tests/unit_tests/openvpn/test_pkt=2Ec</span><br><span>@@ =
-987,6 +987,8 @@</span><br><span>         cmocka_unit_test(test_probe_reply=
_find_rejects_unknown_mandatory),</span><br><span>         cmocka_unit_test=
(test_probe_reply_find_missing),</span><br><span>         cmocka_unit_test(=
test_probe_reply_find_request_tlv),</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+        cmocka_unit_test(test_probe_reply_from_packet),</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+        cmocka_unit_tes=
t(test_probe_reply_from_packet_rejects),</span><br><span>         cmocka_un=
it_test(test_rank_responder_before_nonresponder),</span><br><span>         =
cmocka_unit_test(test_rank_by_priority),</span><br><span>         cmocka_un=
it_test(test_rank_candidate_band),</span><br><span>diff --git a/tests/unit_=
tests/openvpn/test_probe=2Ec b/tests/unit_tests/openvpn/test_probe=2Ec</spa=
n><br><span>index 594132a=2E=2E104f72f7 100644</span><br><span>--- a/tests/=
unit_tests/openvpn/test_probe=2Ec</span><br><span>+++ b/tests/unit_tests/op=
envpn/test_probe=2Ec</span><br><span>@@ -33,6 +33,8 @@</span><br><span> </s=
pan><br><span> #include &quot;control_msg=2Eh&quot;</span><br><span> #inclu=
de &quot;probe=2Eh&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+#include &quot;ssl_pkt=2Eh&quot;</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+#include &quot;session_id=2Eh&quot;</span><br><span> #inc=
lude &quot;test_common=2Eh&quot;</span><br><span> #include &quot;test_probe=
=2Eh&quot;</span><br><span> </span><br><span>@@ -682,6 +684,51 @@</span><br=
><span>     gc_free(&amp;gc);</span><br><span> }</span><br><span> </span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+/* A reply packet as a serve=
r sends it: [opcode | key_id] [session id] [reply TLV]=2E */</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+static struct buffer</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+reply_packet(uint8_t opcode, uint=
64_t request_id, struct gc_arena *gc)</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    struct buffer buf =3D alloc_buf_gc(128, gc);</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    const struct session_id sid =3D { { 1, 2, =
3, 4, 5, 6, 7, 8 } };</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    const struct probe_reply reply =3D { =2Erequest_id =3D request_id, =
=2Epriority =3D 3 };</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    assert_true(buf_write_u8(&amp;buf, (uint8_t)(opcode &lt;&lt; P_OPCODE_=
SHIFT)));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert=
_true(session_id_write(&amp;sid, &amp;buf));</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    assert_true(probe_reply_write(&amp;buf, &amp;r=
eply));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    return b=
uf;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+/* A reply packet is read with its request_id and val=
ues=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+void</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+test_probe_reply_from_pac=
ket(void **state)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct gc_arena =
gc =3D gc_new();</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 struct probe_reply out =3D { 0 };</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
struct buffer buf =3D reply_packet(P_CONTROL_V2, 1003, &amp;gc);</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    assert_true(probe_reply_fr=
om_packet(&amp;buf, &amp;out));</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    assert_true(out=2Erequest_id =3D=3D 1003);</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(out=2Epriority,=
 3);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    gc_free(&amp;gc);</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+/* Another opcode, or a packet too short for a session id, is no prob=
e reply=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+void</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+test_probe_reply_from=
_packet_rejects(void **state)</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    stru=
ct gc_arena gc =3D gc_new();</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    struct probe_reply out =3D { 0 };</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    struct buffer buf =3D reply_packet(P_CONTROL_V1, 1000, &amp;gc)=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_false(p=
robe_reply_from_packet(&amp;buf, &amp;out));</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    buf =3D reply_packet(P_CONTROL_V2, 1000, &amp;gc);</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    buf=2Elen =3D (int)SID_SIZE; /=
* opcode and all but one session id byte */</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    assert_false(probe_reply_from_packet(&amp;buf, =
&amp;out));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    gc_free(&amp;gc);</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span> /* Deterministic RNG st=
ubs for the weighted-selection ordering=2E rank_rng_zero</span><br><span>  =
* makes the weighted draw always pick the first remaining candidate, preser=
ving</span><br><span>  * order; rank_rng_fixed returns a value we set to la=
nd in a chosen weight slice=2E */</span><br><span>diff --git a/tests/unit_t=
ests/openvpn/test_probe=2Eh b/tests/unit_tests/openvpn/test_probe=2Eh</span=
><br><span>index 8859ede=2E=2E730b7b9 100644</span><br><span>--- a/tests/un=
it_tests/openvpn/test_probe=2Eh</span><br><span>+++ b/tests/unit_tests/open=
vpn/test_probe=2Eh</span><br><span>@@ -77,6 +77,8 @@</span><br><span> void =
test_probe_reply_find_missing(void **state);</span><br><span> </span><br><s=
pan> void test_probe_reply_find_request_tlv(void **state);</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+void test_probe_reply_from_packet(vo=
id **state);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+void te=
st_probe_reply_from_packet_rejects(void **state);</span><br><span> </span><=
br><span> void test_rank_responder_before_nonresponder(void **state);</span=
><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/op=
envpn/+/1747?usp=3Demail">change 1747</a>=2E To unsubscribe, or for help wr=
iting mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/setting=
s?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=
=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://=
schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eop=
envpn=2Enet/c/openvpn/+/1747?usp=3Demail"/><meta itemprop=3D"name" content=
=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-Message=
Type: newpatchset </div>
<div style=3D"display:none"> Gerrit-Project: openv=
pn </div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div st=
yle=3D"display:none"> Gerrit-Change-Id: I5a7e9e13b9f9548b7ff717daae2b4a9cde=
3c06f2 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 1747 </div=
>
<div style=3D"display:none"> Gerrit-PatchSet: 34 </div>
<div style=3D"dis=
play:none"> Gerrit-Owner: Lev Stipakov &lt;lstipakov@gmail=2Ecom&gt; </div>=

<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvp=
n@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Ra=
lf Lici &lt;ralf@mandelbit=2Ecom&gt; </div>
<div style=3D"display:none"> Ge=
rrit-Reviewer: Steffan Karger &lt;steffan@karger=2Eme&gt; </div>
<div style=
=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourc=
eforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Ralf=
 Lici &lt;ralf@mandelbit=2Ecom&gt; </div>
<div style=3D"display:none"> Gerr=
it-Attention: Lev Stipakov &lt;lstipakov@gmail=2Ecom&gt; </div>
<div style=
=3D"display:none"> Gerrit-Attention: Steffan Karger &lt;steffan@karger=2Eme=
&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt=
;arne-openvpn@rfc2549=2Eorg&gt; </div>

</body></html>
--Tts9nn3Iemc=--


--===============6636924484402915834==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============6636924484402915834==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============6636924484402915834==--

