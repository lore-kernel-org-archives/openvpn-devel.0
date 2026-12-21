Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9720606A31A
	for <openvpn-devel@archiver.kernel.org>; Mon, 21 Dec 2026 19:39:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=HwL+cvFx;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=hKEOeDlV;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=VUikanh+;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=aHlo+Cub
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/moaLJJDy1XseKjLYMDnT2amzMMUqAicZqyWsNA+NSo=; b=HwL+cvFxnJo4b9V5yWkqT7pRgQ
	JF83QWYka/fs+b85dP1qR609DJ/15egui46fZ1mtds6glzg972faMMmZSEJV5cMOEhKqUzD77vGBe
	pJGiw8kOYRUI1lMEOD7NjGA2jQyqGvfqveLS3z7P+iadLmDB7pmi+YJkwmVC10KpDvqo=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xfjEh-000000005le-2i2n;
	Mon, 21 Dec 2026 19:39:55 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xfjEg-000000005lW-06Ql
 for openvpn-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 19:39:54 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=DcyOqtMtGY6QsAQ0xdsP1KOuRmRojlR/OFleXxpd5B4=; b=hKEOeDlVbzI6RuqosjqFXVHEIN
 O9OhiClCJfIFt2WE3hE/xBYzQOEmo/bTHG50lLGuGWlaXgx08gc/sJnzGb6BXif3Dwd0+f8c/DO9b
 YTb49tJSf5kWcsrUaIPrII5h5W2bkCTpJs5i7S97jpJdbGC6dRMZFF1blJLacJMzLCRg=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=DcyOqtMtGY6QsAQ0xdsP1KOuRmRojlR/OFleXxpd5B4=; b=VUikanh+4qwyly0JhFIUFz/yuC
 E5NmVszF2PTwOcipTOq5tFvDO2hPJq0/om6M2gwbCF5VyerKQ5tE1VJ8LmqgfvthWkREq6EVfblEw
 Yyn1pdTVzMpQcKsApVUgGSN2Vc64c2nhgFjcmhC0rGM5UoHyuuOU/DSaXuXLWVzSDOWE=;
Received: from mail-wr1-f45.google.com ([209.85.221.45])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xfjEW-0000000056e-28Oo for openvpn-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 19:39:53 +0000
Received: by mail-wr1-f45.google.com with SMTP id
 ffacd0b85a97d-4ec2f1f8ebcso1272f8f.1
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 21 Dec 2026 11:39:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797881978; x=1798486778; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=DcyOqtMtGY6QsAQ0xdsP1KOuRmRojlR/OFleXxpd5B4=;
 b=aHlo+CubBhavGB/66N0PLx6mWntQ/gIWECAEt89LXGRmD7CXuqX89mBYYGMxVqEDpa
 zcCnCSTT8iaag+jPh2bH9gpwg5qFNvYhDWE/1aoipzO1yje9tRGokv1xjUQF5kM1OQvl
 DPPxtD/n1ICkwRVW9egkXMjq9K0zFMHEO0Jb8pYOZ3HGJ0/WYT3hSsOJsIqX6NSYVu+c
 I9RLOpsqlMN4IULapFZS2M8zvCG8prDtcdHUL2NViIdPTOKAiGt0ixQH9zdy8M0u79Sv
 2Ug4l37t9Zs7+fmQh2rWaBWVkjg1FCcdB0dw5ZM2J7riExAblrMtXkSmmIvKJHGW58kC
 t31Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797881978; x=1798486778;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=DcyOqtMtGY6QsAQ0xdsP1KOuRmRojlR/OFleXxpd5B4=;
 b=bfJiCZC9lClonKnNQfDPIfqeYa2klj0XTi4Dt65fY1W9bPeLh9AhiCvwgLs8z94PTM
 2un3VzqerTCfGxs/ImM0Eo3CusJERtz2xdYb2tRxRq5w6HOLY/UQVem/GYizYy/nkrNa
 zJf6h+PXW7YwFg70hCADPseoaocYw5eNN3huN9b9jSI46hzc/v0ecRTt8P0jymGEsW/j
 UMLjZd6Z81bECojYW6u1vrMVEnlOlwlhg/yRIuR7sfQq87uChwwB5lJ7iUyIZ/NnpNRo
 Z53OuxIHxhJcTk5qQNgtFeRk1TsbtPRdNsDV/palG6AxM5/yt2mgD/jRO+b3qiy5z7/C
 qJhQ==
X-Gm-Message-State: AB4q+uHZEnWcItSN9HkubWymsQnV2A2HW4Bm1O/6qNKwkO9GndRElERG
 KIuHQ8jpD1aDA3i65I/bLsDy8l2BjUvAMIkGII64f0k66o8VzStyO0wihaIMta6K5nbguPcIqLS
 FMfBTy/XYk9yj3XSY5ZMQQmNjDCjNCy4W8MEoCbRL/oYFOSMooxBNnAg18kgntRDujAPa
X-Gm-Gg: AZFdTZchzlJ9P3bcCcduSem5UjWc+aP0EUGkPUTZDhXfapR5AnvRQidMuTtUFFArHlh
 HFfXTH9gH9lmfEfkNZv/pe7/gkUe7BWY7I1DJ/0vX7uNx/NAbelcavNVN6G48hRaIWihblXnWuz
 qOoj+dYsguqpqckBBrYJnuW/MrcW8+zJcjylP39RPtlnwa9NVfReCRdYk2zTi3R4mDYichIRj64
 FUWLuHHSje0goVTMelV83EWQB2IrPTB43Uh94bZjC5kdqsvGHCc27G22+6zATsJgNwLJ24g5v/B
 ZBnu0mnV1qxdPdEhkibT/+mUnA7b9Mpn5UIwpA0AYKEx9P2A6WpSBJfTjloOdMqXK4OKssiy+CI
 dM8eNs/48DtcGbX2rNoxw/fVkj82JkUZGxcMllIFMMvuj/HwMa6+gvF7ph89LFrP4SL5Rhcs2au
 lnjngNwypnhGnzYWj5DYl5XKT7jzmhucUQBDkCjZBZzPqa7/3vc2R/0PDOjlHfyEtklyz1BBnf5
 parlCFxxpEUSyXgpxxwth5m1+FRyoTzPSvfz1dDO25Em9zxG5v6RczBn0/4hXH71xhwltmSxMTQ
 fnbjeaZk9TPA8tr1kBZ13fD08xCaJfPQwO6yTAKNL5wX99iRHhnIYdrC0FXAvN3SaDKcWM4bzpK
 fWH28RwUlabPPr1lNxtZt+4oqWwsd6FTPS23iOz96Y2yy3w30FDmGO6DhpJium2jxBqRhxf6igd
 YaHxpZMMbFFbvfdscMeayqIqCqzD326cqpS01rrQ==
X-Received: by 2002:a5d:5f46:0:b0:4ef:f799:cec0 with SMTP id
 ffacd0b85a97d-4eff799d0f1mr1932176f8f.12.1797881977189; 
 Mon, 21 Dec 2026 11:39:37 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef133a58cesm19416653f8f.17.2026.12.21.11.39.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 11:39:36 -0800 (PST)
X-Google-Original-From: "Lev Stipakov (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 21 Dec 2026 19:39:35 +0000
To: Ralf Lici <ralf@mandelbit.com>, Steffan Karger <steffan@karger.me>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 41
X-Gerrit-Change-Id: I5a7e9e13b9f9548b7ff717daae2b4a9cde3c06f2
X-Gerrit-Change-Number: 1747
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/1747?usp=email>
X-Gerrit-Commit: 3b803ab767fa642122e26ca6aacc3e9668aa5833
In-Reply-To: <gerrit.1782719911000.I5a7e9e13b9f9548b7ff717daae2b4a9cde3c06f2@gerrit.openvpn.net>
References: <gerrit.1782719911000.I5a7e9e13b9f9548b7ff717daae2b4a9cde3c06f2@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzgyNzE5OTExMDAwLkk1YTdlOWUxM2I5Zjk1NDhiN2ZmNzE3ZGFhZTJiNGE5Y2RlM2MwNmYyQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <ba15397e6fb35c1df451bcabb8c8783d98ca7088-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xfjEW-0000000056e-28Oo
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
Content-Type: multipart/mixed; boundary="===============8247071947176381935=="
X-Spam-Status: No, score=-14.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,
	SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============8247071947176381935==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="PN9MPcVfoa4="; charset=UTF-8

--PN9MPcVfoa4=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Ralf Lici, Steffan Karg=
er=2E

Hello Arne Schwabe, Ralf Lici, Steffan Karger, 

I'd like you to ree=
xamine a change=2E Please visit

    https://gerrit=2Eopenvpn=2Enet/c/openv=
pn/+/1747?usp=3Demail

to look at the new patch set (#41)=2E

The following=
 approvals got outdated and were removed:
Code-Review-1 by Steffan Karger

=

Change subject: probe: Add --server-probe to order client remotes by probe=

=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

probe: Add=
 --server-probe to order client remotes by probe

With --server-probe, a cl=
ient sends a probe request to its UDP remotes
before the first connection a=
nd reorders the connection list by the
replies, so the best server is tried=
 first=2E Off by default=2E

The probe phase lives in probe_client=2Ec behi=
nd one call from init=2Ec=2E
Each remote is probed at its first resolved ad=
dress, from one UDP socket
per address family with the connection socket's =
options (--bind-dev,
--mark, socket flags, buffer sizes)=2E Entries that re=
solve to the same
address and port share one probe and its reply=2E

A repl=
y is accepted only from the probed address and port, and only if
it echoes =
that probe's request_id, which is random per probe=2E The probes
set probe_=
only, as the client never continues a handshake from a reply=2E

probe_repl=
y_from_packet() goes into ssl_pkt=2Ec with the other packet
framing, and th=
e reply checks into probe_reply_answers() in probe=2Ec, so
both can be unit=
 tested=2E

--server-probe is rejected with --tls-server=2E Probing is skip=
ped while
any UDP remote uses --tls-auth, --tls-crypt or --tls-crypt-v2, un=
til the
probes are wrapped, and with --ip-remote-hint or --remote-random-ho=
stname=2E

One wave carries at most 32 probes, 5 ms apart=2E We wait for th=
e first
reply, then listen until 50 ms after it, or after the last probe if=
 that
was sent later=2E The whole run never takes more than half a second=
=2E On
Windows the run asks for a 1 ms timer resolution, as the default ~15=
=2E6 ms
tick is coarser than both intervals; CMake now links winmm for that=
, as
autotools already did=2E

A connection list is probed once, also when =
no server answered:
reconnects and SIGUSR1 keep the probed order, a SIGHUP =
probes the
reloaded list again=2E

Small helpers: openvpn_fd_isset() in fdm=
isc=2Eh, the counterpart of
openvpn_fd_set() without a sign conversion, and=
 protect_fd_nonlocal() is
exported so the probe sockets on Android stay out=
 of the tunnel=2E

Left for follow-ups: binding the probe sockets like a lo=
cally bound
connection socket (until then probing is skipped if any remote =
binds),
round-trip time and the latency margin, control-channel wrapping, a=

second wave for remotes beyond the first, and continuing the handshake
fro=
m the CONTROL_V2 replies without HARD_RESETs=2E

Change-Id: I5a7e9e13b9f954=
8b7ff717daae2b4a9cde3c06f2
Signed-off-by: Lev Stipakov <lev@openvpn=2Enet>
=
---
M CMakeLists=2Etxt
M doc/man-sections/client-options=2Erst
M src/openvp=
n/Makefile=2Eam
M src/openvpn/fdmisc=2Eh
M src/openvpn/init=2Ec
M src/openv=
pn/options=2Ec
M src/openvpn/options=2Eh
M src/openvpn/probe=2Ec
M src/open=
vpn/probe=2Eh
A src/openvpn/probe_client=2Ec
A src/openvpn/probe_client=2Eh=

M src/openvpn/socket=2Ec
M src/openvpn/socket=2Eh
M src/openvpn/ssl_pkt=2E=
c
M src/openvpn/ssl_pkt=2Eh
M tests/unit_tests/openvpn/test_pkt=2Ec
M tests=
/unit_tests/openvpn/test_probe=2Ec
M tests/unit_tests/openvpn/test_probe=2E=
h
18 files changed, 907 insertions(+), 2 deletions(-)


  git pull ssh://ge=
rrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/47/1747/41

diff --git a/CM=
akeLists=2Etxt b/CMakeLists=2Etxt
index d9a0369=2E=2Ec72ac6c 100644
--- a/C=
MakeLists=2Etxt
+++ b/CMakeLists=2Etxt
@@ -350,7 +350,8 @@
         if (WIN=
32)
             target_link_libraries(${target} PUBLIC
                 ws=
2_32=2Elib crypt32=2Elib fwpuclnt=2Elib iphlpapi=2Elib
-                win=
inet=2Elib setupapi=2Elib rpcrt4=2Elib wtsapi32=2Elib ncrypt=2Elib bcrypt=
=2Elib)
+                wininet=2Elib setupapi=2Elib rpcrt4=2Elib wtsapi32=
=2Elib ncrypt=2Elib bcrypt=2Elib
+                winmm=2Elib)
         end=
if ()
 
     endif ()
@@ -573,6 +574,8 @@
     src/openvpn/pool=2Eh
     sr=
c/openvpn/probe=2Ec
     src/openvpn/probe=2Eh
+    src/openvpn/probe_clien=
t=2Ec
+    src/openvpn/probe_client=2Eh
     src/openvpn/proto=2Ec
     src=
/openvpn/proto=2Eh
     src/openvpn/proxy=2Ec
diff --git a/doc/man-sections=
/client-options=2Erst b/doc/man-sections/client-options=2Erst
index 16309f9=
=2E=2E4960308 100644
--- a/doc/man-sections/client-options=2Erst
+++ b/doc/=
man-sections/client-options=2Erst
@@ -601,6 +601,37 @@
   seconds for a res=
ponse before trying the next server=2E The default value
   is :code:`120`=
=2E This timeout includes proxy and TCP connect timeouts=2E
 
+--server-pro=
be
+  Before the first connection attempt, probe the configured UDP remotes=

+  out-of-band and reorder the connection list based on the replies=2E
+
+=
  A small probe message is sent to the first resolved address of each UDP
+=
  remote, and each answering server replies with its advertised priority
+ =
 and weight=2E Servers that answered are tried before those that did not,
+=
  grouped by priority (lowest first); within a priority group, servers are
=
+  picked by weighted-random selection, as in DNS SRV records=2E All other
=
+  remotes, including TCP ones and those behind a SOCKS proxy, follow in
+ =
 their configured order=2E A reply counts only if it comes from the address=

+  and port the probe went to=2E
+
+  No remote is probed if any UDP remot=
e uses control-channel wrapping
+  (``--tls-auth``, ``--tls-crypt`` or ``--=
tls-crypt-v2``), which the probe
+  does not support yet, or binds a local =
address (``--local``,
+  ``--lport``, ``--bind``, or by default without ``-=
-client``, ``--pull``
+  or ``--nobind``), nor with ``--ip-remote-hint`` or=

+  ``--remote-random-hostname``=2E
+
+  At most 32 addresses are probed; f=
urther remotes are not=2E The probes go
+  out 5 ms apart=2E Replies are co=
llected until 50 ms after the first reply,
+  or after the final probe if t=
hat was sent later, so probing usually
+  delays the first connection attem=
pt by the time needed to resolve each
+  remote plus a few tens of millisec=
onds=2E Without any reply, it waits half
+  a second; the probing itself ne=
ver takes longer=2E Probing runs once per
+  configuration, before its firs=
t connection: reconnects and SIGUSR1
+  restarts keep the probed order, als=
o when nothing could be probed or no
+  server answered, and a SIGHUP probe=
s again=2E Ordering by probe replaces
+  any order that ``--remote-random``=
 produced=2E
+
 --static-challenge args
   Enable static challenge/response=
 protocol
 
diff --git a/src/openvpn/Makefile=2Eam b/src/openvpn/Makefile=
=2Eam
index 4c8edea=2E=2E1477e11 100644
--- a/src/openvpn/Makefile=2Eam
+++=
 b/src/openvpn/Makefile=2Eam
@@ -122,6 +122,7 @@
 	plugin=2Ec plugin=2Eh \
=
 	pool=2Ec pool=2Eh \
 	probe=2Ec probe=2Eh \
+	probe_client=2Ec probe_clie=
nt=2Eh \
 	proto=2Ec proto=2Eh \
 	proxy=2Ec proxy=2Eh \
 	ps=2Ec ps=2Eh \
=
diff --git a/src/openvpn/fdmisc=2Eh b/src/openvpn/fdmisc=2Eh
index 732427b=
=2E=2Eb5079bc 100644
--- a/src/openvpn/fdmisc=2Eh
+++ b/src/openvpn/fdmisc=
=2Eh
@@ -48,6 +48,18 @@
     FD_SET(fd, setp);
 #endif
 }
+
+/* FD_ISSET() =
for an fd that was added with openvpn_fd_set() */
+static inline bool
+open=
vpn_fd_isset(socket_descriptor_t fd, const fd_set *setp)
+{
+#ifndef _WIN32=

+    return FD_ISSET((unsigned int)fd, setp); /* see openvpn_fd_set() */
+=
#else
+    return FD_ISSET(fd, setp);
+#endif
+}
+
 #undef FD_SET /* preven=
t direct use of FD_SET() */
 
 #endif        /* FD_MISC_H */
diff --git a/s=
rc/openvpn/init=2Ec b/src/openvpn/init=2Ec
index 49fcaf6=2E=2E18ca9a4 10064=
4
--- a/src/openvpn/init=2Ec
+++ b/src/openvpn/init=2Ec
@@ -47,6 +47,7 @@
 =
#include "ssl_ncp=2Eh"
 #include "tls_crypt=2Eh"
 #include "forward=2Eh"
+#=
include "probe_client=2Eh"
 #include "auth_token=2Eh"
 #include "mss=2Eh"
 =
#include "mudp=2Eh"
@@ -4392,6 +4393,14 @@
         }
     }
 
+    /* Prob=
e configured remotes and reorder them best-first (--server-probe);
+     * =
no-op otherwise=2E Must run before next_connection_entry() picks a remote=
=2E */
+    client_probe_and_order_remotes(c);
+    if (IS_SIG(c))
+    {
+=
        goto sig;
+    }
+
     /* Resets all values to the initial values =
from the config where needed */
     pre_connect_restore(&c->options, &c->c=
2=2Egc);
 
diff --git a/src/openvpn/options=2Ec b/src/openvpn/options=2Ec
i=
ndex 48e8333=2E=2E926c168 100644
--- a/src/openvpn/options=2Ec
+++ b/src/op=
envpn/options=2Ec
@@ -159,6 +159,8 @@
     "                      udp6, tcp=
6-server, tcp6-client\n"
     "--proto-force p : only consider protocol p i=
n list of connection profiles=2E\n"
     "                  p =3D udp or tc=
p\n"
+    "--server-probe  : For client, probe the UDP remotes before conne=
cting and\n"
+    "                  try them best-first=2E\n"
     "--conn=
ect-retry n [m] : For client, number of seconds to wait between\n"
     "  =
                connection retries (default=3D%d)=2E On repeated retries\n"=

     "                  the wait time is exponentially increased to a maxi=
mum of m\n"
@@ -1994,6 +1996,11 @@
         msg(M_USAGE, "OpenVPN configura=
tion must use either --tls-server or --tls-client");
     }
 
+    if (opti=
ons->tls_server && options->server_probe)
+    {
+        msg(M_USAGE, "--s=
erver-probe can only be used with --tls-client or --client");
+    }
+
    =
 if (options->ssl_flags & (SSLF_CLIENT_CERT_NOT_REQUIRED | SSLF_CLIENT_CERT=
_OPTIONAL))
     {
         msg(M_WARN, "WARNING: POTENTIALLY DANGEROUS OPT=
ION "
@@ -4936,6 +4943,11 @@
         VERIFY_PERMISSION(OPT_P_GENERAL);
   =
      options->mtu_test =3D true;
     }
+    else if (streq(p[0], "server-=
probe") && !p[1])
+    {
+        VERIFY_PERMISSION(OPT_P_GENERAL);
+      =
  options->server_probe =3D true;
+    }
     else if (streq(p[0], "nice") =
&& p[1] && !p[2])
     {
         VERIFY_PERMISSION(OPT_P_NICE);
diff --git=
 a/src/openvpn/options=2Eh b/src/openvpn/options=2Eh
index 0112c5f=2E=2E466=
b79b 100644
--- a/src/openvpn/options=2Eh
+++ b/src/openvpn/options=2Eh
@@ =
-204,6 +204,7 @@
     int len;
     int current;
     struct connection_ent=
ry **array;
+    bool probed; /* --server-probe has seen this list */
 };
 =

 struct remote_list
@@ -341,6 +342,8 @@
 
     bool mtu_test;
 
+    bool =
server_probe; /* client: probe remotes (--server-probe) and connect best-fi=
rst */
+
     bool mlock;
 
     int keepalive_ping; /* a proxy for ping/pi=
ng-restart */
diff --git a/src/openvpn/probe=2Ec b/src/openvpn/probe=2Ec
in=
dex 138853d=2E=2E10d5f5b 100644
--- a/src/openvpn/probe=2Ec
+++ b/src/openv=
pn/probe=2Ec
@@ -29,6 +29,7 @@
 #include "probe=2Eh"
 #include "control_msg=
=2Eh"
 #include "integer=2Eh"
+#include "socket_util=2Eh"
 
 bool
 probe_re=
quest_write(struct buffer *buf, const struct probe_request *r)
@@ -163,6 +1=
64,13 @@
     return diff <=3D window_secs;
 }
 
+bool
+probe_reply_answers=
(const struct probe_reply *reply, const struct openvpn_sockaddr *from,
+   =
                 uint64_t request_id, const struct openvpn_sockaddr *dest)
=
+{
+    return reply->request_id =3D=3D request_id && addr_port_match(from,=
 dest);
+}
+
 enum probe_verdict
 probe_request_check(struct buffer *payloa=
d, uint64_t now, uint64_t window_secs,
                     struct probe_re=
quest *req)
diff --git a/src/openvpn/probe=2Eh b/src/openvpn/probe=2Eh
inde=
x aa3f434=2E=2Eccfebea 100644
--- a/src/openvpn/probe=2Eh
+++ b/src/openvpn=
/probe=2Eh
@@ -188,6 +188,21 @@
  * budget the server keeps for stale reque=
sts=2E */
 #define PROBE_TIMESTAMP_WINDOW 60
 
+struct openvpn_sockaddr;
+
=
+/**
+ * Does a reply answer a probe? It must echo the probe's request_id a=
nd come
+ * from the address and port the probe went to=2E
+ *
+ * @param r=
eply       the received probe reply
+ * @param from        where the reply =
came from
+ * @param request_id  the probe's request_id
+ * @param dest    =
    where the probe went
+ * @return true if the reply answers that probe
+=
 */
+bool probe_reply_answers(const struct probe_reply *reply, const struct=
 openvpn_sockaddr *from,
+                         uint64_t request_id, con=
st struct openvpn_sockaddr *dest);
+
 /** what probe_request_check() made o=
f a received message */
 enum probe_verdict
 {
diff --git a/src/openvpn/pro=
be_client=2Ec b/src/openvpn/probe_client=2Ec
new file mode 100644
index 000=
0000=2E=2Ef65a9f7
--- /dev/null
+++ b/src/openvpn/probe_client=2Ec
@@ -0,0 =
+1,625 @@
+/*
+ *  OpenVPN -- An application to securely tunnel IP networks=

+ *             over a single TCP/UDP port, with support for SSL/TLS-based=

+ *             session authentication and key exchange,
+ *             p=
acket encryption, packet authentication, and
+ *             packet compres=
sion=2E
+ *
+ *  Copyright (C) 2002-2026 OpenVPN Inc <sales@openvpn=2Enet>
=
+ *
+ *  This program is free software; you can redistribute it and/or modi=
fy
+ *  it under the terms of the GNU General Public License version 2
+ * =
 as published by the Free Software Foundation=2E
+ *
+ *  This program is d=
istributed in the hope that it will be useful,
+ *  but WITHOUT ANY WARRANT=
Y; without even the implied warranty of
+ *  MERCHANTABILITY or FITNESS FOR=
 A PARTICULAR PURPOSE=2E  See the
+ *  GNU General Public License for more =
details=2E
+ *
+ *  You should have received a copy of the GNU General Publ=
ic License along
+ *  with this program; if not, see <https://www=2Egnu=2Eo=
rg/licenses/>=2E
+ */
+
+#ifdef HAVE_CONFIG_H
+#include "config=2Eh"
+#endi=
f
+
+#include "syshead=2Eh"
+
+#ifdef _WIN32
+#include <timeapi=2Eh> /* tim=
eBeginPeriod() */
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
obe phase, however the cut-off below falls=2E It is
+ * also how long we wa=
it when no remote answers=2E */
+#define PROBE_WINDOW_MS 500
+
+/* Gap betw=
een two consecutive probe transmissions=2E Probes go out spread rather
+ * =
than back to back, so a long remote list does not arrive at the first hop a=
s
+ * one burst=2E The gap is not idle: replies are collected during it=2E =
*/
+#define PROBE_SPACING_MS 5
+
+/* How long we keep listening after the f=
irst reply, or after the final probe
+ * sent if that came later=2E Until t=
he first reply we wait for one, up to the
+ * window; after it the other re=
motes get this long to be comparable=2E */
+#define PROBE_CUTOFF_MS 50
+
+/=
* Most probes sent in one wave=2E Remotes beyond it are not probed and keep=

+ * their configured order behind the ones that answered=2E */
+#define PR=
OBE_WAVE_MAX 32
+
+/* One probe socket per address family in use=2E */
+#de=
fine PROBE_AF_V4    0
+#define PROBE_AF_V6    1
+#define PROBE_AF_COUNT 2
+=

+/* [opcode | key_id] [client session id] [probe request TLV] */
+#define =
PROBE_PACKET_LEN (1 + SID_SIZE + CTRL_MSG_TLV_HEADER_LEN + PROBE_REQUEST_LE=
N)
+
+/* One probe, to an address and port=2E Connection entries that resol=
ve to the
+ * same address and port share it=2E */
+struct probe
+{
+    st=
ruct openvpn_sockaddr dest;
+    socklen_t destlen;
+    bool sent;
+    bo=
ol answered;
+    uint64_t request_id; /* random, so a reply cannot be forg=
ed without having
+                          * seen the probe */
+    struc=
t probe_reply reply;
+};
+
+struct probe_run
+{
+    socket_descriptor_t sd=
[PROBE_AF_COUNT]; /* SOCKET_UNDEFINED if that AF is unavailable */
+    str=
uct probe *probes;
+    int n_probes;
+    int pending; /* probes sent and =
not answered yet */
+    struct session_id client_sid;
+    struct probe_re=
quest req;
+    uint8_t packet[PROBE_PACKET_LEN];
+    struct timeval last_=
send;   /* when the most recent probe went out */
+    struct timeval first=
_reply; /* arrival of the first reply */
+    bool got_reply;             /=
* first_reply is set */
+    struct timeval window_end;  /* ceiling for the=
 whole run */
+};
+
+/* Windows waits in ~15=2E6 ms ticks by default, coars=
er than the 5 ms spacing
+ * and the 50 ms cut-off (32 gaps would take the =
whole window), so ask for 1 ms
+ * during the run=2E Returns whether it was=
 raised, for
+ * probe_timer_resolution_end()=2E */
+static bool
+probe_tim=
er_resolution_begin(void)
+{
+#ifdef _WIN32
+    return timeBeginPeriod(1) =
=3D=3D TIMERR_NOERROR;
+#else
+    return false;
+#endif
+}
+
+static void
=
+probe_timer_resolution_end(bool raised)
+{
+#ifdef _WIN32
+    if (raised)=

+    {
+        timeEndPeriod(1);
+    }
+#else
+    (void)raised;
+#endif=

+}
+
+/* dest =3D base + ms */
+static void
+probe_tv_add_ms(struct timeva=
l *dest, const struct timeval *base, long ms)
+{
+    dest->tv_sec =3D base=
->tv_sec + ms / 1000;
+    dest->tv_usec =3D base->tv_usec + (ms % 1000) * =
1000;
+    if (dest->tv_usec >=3D 1000000)
+    {
+        dest->tv_sec +=
=3D 1;
+        dest->tv_usec -=3D 1000000;
+    }
+}
+
+/* Is a strictly b=
efore b? */
+static bool
+probe_tv_before(const struct timeval *a, const st=
ruct timeval *b)
+{
+    return (a->tv_sec !=3D b->tv_sec) ? (a->tv_sec < b=
->tv_sec) : (a->tv_usec < b->tv_usec);
+}
+
+/* af is an int so callers can=
 pass addrinfo::ai_family without a narrowing
+ * conversion=2E */
+static =
int
+probe_af_index(int af)
+{
+    return (af =3D=3D AF_INET6) ? PROBE_AF_=
V6 : PROBE_AF_V4;
+}
+
+/* Can this entry be probed? Only a direct UDP remo=
te can answer=2E CE_DISABLED
+ * entries are skipped by next_connection_ent=
ry(), so probing them would rank a
+ * remote we are never going to use=2E =
*/
+static bool
+probe_eligible(const struct connection_entry *ce)
+{
+    =
return ce->remote && proto_is_udp(ce->proto) && !ce->socks_proxy_server
+  =
         && !(ce->flags & CE_DISABLED);
+}
+
+/* Send probe p, under a fres=
h random request_id=2E The packet is the
+ * plaintext
+ *   [opcode | key_=
id=3D0] [client session id] [probe request TLV]
+ * that tls_wrap_control_v=
2_standalone() builds on the server, minus the
+ * control-channel wrapping=
, which is a follow-up=2E */
+static bool
+probe_send(struct probe_run *run=
, struct probe *p)
+{
+    const socket_descriptor_t sd =3D run->sd[probe_a=
f_index(p->dest=2Eaddr=2Esa=2Esa_family)];
+    if (sd =3D=3D SOCKET_UNDEFI=
NED)
+    {
+        return false; /* family not probed, see probe_sockets_=
open() */
+    }
+
+    struct buffer probe;
+    buf_set_write(&probe, run=
->packet, sizeof(run->packet));
+    if (!rand_bytes((uint8_t *)&p->request=
_id, sizeof(p->request_id)))
+    {
+        msg(D_LOW, "server-probe: no r=
andomness available for a probe");
+        return false;
+    }
+    run->=
req=2Erequest_id =3D p->request_id;
+    if (!buf_write_u8(&probe, (uint8_t=
)(P_CONTROL_V2 << P_OPCODE_SHIFT))
+        || !session_id_write(&run->clie=
nt_sid, &probe) || !probe_request_write(&probe, &run->req))
+    {
+       =
 msg(D_LOW, "server-probe: could not build a probe");
+        return false=
;
+    }
+    ASSERT(BLEN(&probe) =3D=3D (int)PROBE_PACKET_LEN);
+
+    if =
(sendto(sd, (const char *)BPTR(&probe), PROBE_PACKET_LEN, 0,
+             =
  (const struct sockaddr *)&p->dest, p->destlen)
+        < 0)
+    {
+    =
    msg(D_LOW | M_ERRNO, "server-probe: probe send failed");
+        retur=
n false;
+    }
+    openvpn_gettimeofday(&run->last_send, NULL);
+    p->s=
ent =3D true;
+    run->pending++;
+    return true;
+}
+
+/* Return the pr=
obe to addr, adding one if there is none yet, or NULL if the
+ * wave is fu=
ll=2E */
+static struct probe *
+probe_add(struct probe_run *run, const str=
uct sockaddr *addr, socklen_t addrlen)
+{
+    struct openvpn_sockaddr dest=
;
+    CLEAR(dest);
+    memcpy(&dest, addr, (size_t)addrlen);
+    for (in=
t k =3D 0; k < run->n_probes; k++)
+    {
+        if (addr_port_match(&run=
->probes[k]=2Edest, &dest))
+        {
+            return &run->probes[k];=

+        }
+    }
+    if (run->n_probes =3D=3D PROBE_WAVE_MAX)
+    {
+  =
      return NULL;
+    }
+    struct probe *p =3D &run->probes[run->n_prob=
es++];
+    *p =3D (struct probe){ =2Edest =3D dest, =2Edestlen =3D addrlen=
 };
+    return p;
+}
+
+/* Open a probe socket for each address family in =
use, with the socket options
+ * of the connection socket=2E Returns the nu=
mber of sockets opened=2E */
+static int
+probe_sockets_open(struct probe_r=
un *run, const bool need[PROBE_AF_COUNT], const struct options *o)
+{
+    =
static const int families[PROBE_AF_COUNT] =3D { AF_INET, AF_INET6 };
+    c=
onst struct socket_buffer_size sbs =3D { =2Ercvbuf =3D o->rcvbuf, =2Esndbuf=
 =3D o->sndbuf };
+    int opened =3D 0;
+
+    for (int i =3D 0; i < PROBE=
_AF_COUNT; i++)
+    {
+        if (!need[i])
+        {
+            conti=
nue;
+        }
+        run->sd[i] =3D create_socket_udp_configured((sa_fa=
mily_t)families[i], o->sockflags, &sbs,
+                                  =
                o->mark, o->bind_dev, NULL, false, true);
+        if (run-=
>sd[i] =3D=3D SOCKET_UNDEFINED)
+        {
+            msg(D_LOW, "server-=
probe: no usable %s socket, not probing %s remotes",
+                addr_=
family_name(families[i]), addr_family_name(families[i]));
+            cont=
inue;
+        }
+        /* select() can report a datagram that is then dr=
opped, e=2Eg=2E for a bad
+         * checksum, so a blocking recvfrom() co=
uld wait past the deadline=2E */
+        set_nonblock(run->sd[i]);
+#ifdef=
 TARGET_ANDROID
+        /* Keep the probes out of the tunnel=2E Done befor=
e the wave is timed,
+         * as the call waits for the GUI=2E A local p=
eer is not protected, so
+         * pass a non-local one=2E */
+        fo=
r (int k =3D 0; k < run->n_probes; k++)
+        {
+            const struc=
t sockaddr *sa =3D &run->probes[k]=2Edest=2Eaddr=2Esa;
+            if (pro=
be_af_index(sa->sa_family) =3D=3D i && !addr_local(sa))
+            {
+   =
             protect_fd_nonlocal(run->sd[i], sa);
+                break;
+=
            }
+        }
+#endif
+        opened++;
+    }
+    return open=
ed;
+}
+
+static void
+probe_sockets_close(struct probe_run *run)
+{
+    f=
or (int i =3D 0; i < PROBE_AF_COUNT; i++)
+    {
+        if (run->sd[i] !=
=3D SOCKET_UNDEFINED)
+        {
+            openvpn_close_socket(run->sd[=
i]);
+            run->sd[i] =3D SOCKET_UNDEFINED;
+        }
+    }
+}
+
+=
/* Record a received datagram if it answers one of our probes, from the add=
ress
+ * and port that probe went to=2E */
+static void
+probe_handle_reply=
(struct probe_run *run, const uint8_t *data, int len,
+                   c=
onst struct openvpn_sockaddr *from)
+{
+    struct buffer buf;
+    buf_set=
_read(&buf, data, (size_t)len);
+    struct probe_reply reply;
+    if (!pr=
obe_reply_from_packet(&buf, &reply))
+    {
+        return;
+    }
+
+    =
for (int k =3D 0; k < run->n_probes; k++)
+    {
+        struct probe *p =
=3D &run->probes[k];
+        if (p->sent && !p->answered && probe_reply_an=
swers(&reply, from, p->request_id, &p->dest))
+        {
+            p->an=
swered =3D true;
+            p->reply =3D reply;
+            run->pending=
--;
+            if (!run->got_reply)
+            {
+                openv=
pn_gettimeofday(&run->first_reply, NULL);
+                run->got_reply =
=3D true;
+            }
+            return;
+        }
+    }
+}
+
+/* Re=
ceive replies until deadline=2E With final, also return once no probe is
+ =
* pending, or once the first reply arrives, as it moves the cut-off=2E */
+=
static void
+probe_receive_until(struct probe_run *run, const struct timeva=
l *deadline, bool final)
+{
+    const bool had_reply =3D run->got_reply;
+=
    while (!final || (run->pending > 0 && run->got_reply =3D=3D had_reply))=

+    {
+        struct timeval tnow, timeout;
+        openvpn_gettimeofda=
y(&tnow, NULL);
+        if (!probe_tv_before(&tnow, deadline))
+        {
=
+            return;
+        }
+        tv_delta(&timeout, &tnow, deadline=
);
+
+        fd_set readfds;
+        FD_ZERO(&readfds);
+        socket_d=
escriptor_t maxsd =3D 0;
+        for (int i =3D 0; i < PROBE_AF_COUNT; i++=
)
+        {
+            if (run->sd[i] !=3D SOCKET_UNDEFINED)
+          =
  {
+                openvpn_fd_set(run->sd[i], &readfds);
+               =
 if (run->sd[i] > maxsd)
+                {
+                    maxsd =3D =
run->sd[i];
+                }
+            }
+        }
+        const int=
 ready =3D openvpn_select(maxsd + 1, &readfds, NULL, NULL, &timeout);
+    =
    if (ready < 0 && openvpn_errno() =3D=3D EINTR)
+        {
+            =
continue; /* a signal we do not act on, e=2Eg=2E SIGUSR2 */
+        }
+   =
     if (ready <=3D 0)
+        {
+            return; /* deadline reached,=
 or error */
+        }
+
+        for (int i =3D 0; i < PROBE_AF_COUNT; i+=
+)
+        {
+            if (run->sd[i] =3D=3D SOCKET_UNDEFINED || !openv=
pn_fd_isset(run->sd[i], &readfds))
+            {
+                continue=
;
+            }
+            /* A reply may carry TLVs we do not know yet =
and must skip, so take
+             * up to a control channel packet=2E On=
e byte more tells a longer,
+             * truncated datagram apart, which=
 we cannot read and drop=2E */
+            uint8_t data[TLS_CHANNEL_BUF_SI=
ZE + 1];
+            struct openvpn_sockaddr from;
+            CLEAR(from=
);
+            socklen_t fromlen =3D sizeof(from);
+            int len =
=3D (int)recvfrom(run->sd[i], (char *)data, (int)sizeof(data), 0,
+        =
                            (struct sockaddr *)&from, &fromlen);
+         =
   if (len > 0 && len <=3D TLS_CHANNEL_BUF_SIZE)
+            {
+          =
      probe_handle_reply(run, data, len, &from);
+            }
+        }
=
+    }
+}
+
+/* Send one wave of probes PROBE_SPACING_MS apart, collecting =
replies in the
+ * gaps=2E Then wait for the first reply, up to the window,=
 and listen on until
+ * PROBE_CUTOFF_MS after it, or after the final probe=
 if that came later=2E */
+static void
+probe_wave(struct probe_run *run, c=
onst struct signal_info *sig)
+{
+    for (int k =3D 0; k < run->n_probes &=
& !sig->signal_received; k++)
+    {
+        if (!probe_send(run, &run->pr=
obes[k]))
+        {
+            continue;
+        }
+
+        struct ti=
meval gap_end;
+        probe_tv_add_ms(&gap_end, &run->last_send, PROBE_SP=
ACING_MS);
+        if (probe_tv_before(&run->window_end, &gap_end))
+     =
   {
+            gap_end =3D run->window_end;
+        }
+        probe_re=
ceive_until(run, &gap_end, false);
+    }
+
+    /* Before a reply the dead=
line is the window's end; the first reply
+     * shortens it, so compute i=
t again then=2E */
+    while (run->pending > 0 && !sig->signal_received)
+=
    {
+        struct timeval deadline =3D run->window_end;
+        if (ru=
n->got_reply)
+        {
+            const struct timeval *anchor =3D &run=
->last_send;
+            if (probe_tv_before(anchor, &run->first_reply))
+=
            {
+                anchor =3D &run->first_reply;
+            }=

+            probe_tv_add_ms(&deadline, anchor, PROBE_CUTOFF_MS);
+       =
     if (probe_tv_before(&run->window_end, &deadline))
+            {
+    =
            deadline =3D run->window_end;
+            }
+        }
+      =
  const bool had_reply =3D run->got_reply;
+        probe_receive_until(run=
, &deadline, true);
+        if (run->got_reply =3D=3D had_reply)
+        =
{
+            break;
+        }
+    }
+}
+
+/* Permute the connection lis=
t so entries appear in ranked order=2E */
+static void
+probe_apply_order(s=
truct connection_list *l, const struct probe_result *ranked,
+             =
     struct gc_arena *gc)
+{
+    struct connection_entry **reordered =3D g=
c_malloc(sizeof(*reordered) * (size_t)l->len, false, gc);
+    for (int i =
=3D 0; i < l->len; i++)
+    {
+        reordered[i] =3D l->array[ranked[i]=
=2Eindex];
+    }
+    memcpy(l->array, reordered, sizeof(*l->array) * (siz=
e_t)l->len);
+}
+
+void
+client_probe_and_order_remotes(struct context *c)
=
+{
+    /* Probe once per connection list, before its first connection atte=
mpt:
+     * reconnects keep the probed order, a reloaded config is probed =
again=2E
+     * With --ip-remote-hint every entry connects to the same add=
ress, and with
+     * --remote-random-hostname not to the one we would res=
olve=2E */
+    struct connection_list *l =3D c->options=2Econnection_list;=

+    if (!c->options=2Eserver_probe || !l || l->probed || l->len <=3D 1 ||=
 c->options=2Eip_remote_hint
+        || (c->options=2Esockflags & SF_HOST_=
RANDOMIZE))
+    {
+        return;
+    }
+
+    /* The probe sockets are =
not bound to a local address yet, so a remote whose
+     * connection sock=
et is would be probed from a different source=2E The probes
+     * are not=
 wrapped yet either, and must not go out in plaintext where the
+     * con=
nection is wrapped=2E */
+    for (int i =3D 0; i < l->len; i++)
+    {
+  =
      const struct connection_entry *ce =3D l->array[i];
+        if (!prob=
e_eligible(ce))
+        {
+            continue;
+        }
+        if (c=
e->bind_local)
+        {
+            l->probed =3D true;
+            msg=
(M_INFO, "server-probe: %s:%s binds a local address (--local, --lport, --bi=
nd,"
+                        " or no --client/--pull/--nobind); not probin=
g, using configured order",
+                ce->remote, ce->remote_port);
=
+            return;
+        }
+        if (ce->tls_auth_file || ce->tls_c=
rypt_file || ce->tls_crypt_v2_file)
+        {
+            l->probed =3D t=
rue;
+            msg(M_INFO, "server-probe: %s:%s uses --tls-auth, --tls-c=
rypt or --tls-crypt-v2;"
+                        " not probing, using conf=
igured order",
+                ce->remote, ce->remote_port);
+            =
return;
+        }
+    }
+
+    struct gc_arena gc =3D gc_new();
+    stru=
ct probe_run run =3D { =2Esd =3D { SOCKET_UNDEFINED, SOCKET_UNDEFINED } };
=
+    run=2Eprobes =3D gc_malloc(sizeof(*run=2Eprobes) * (size_t)l->len, tru=
e, &gc);
+    struct probe **probe_of =3D gc_malloc(sizeof(*probe_of) * (si=
ze_t)l->len, true, &gc);
+    struct probe_result *results =3D gc_malloc(si=
zeof(*results) * (size_t)l->len, true, &gc);
+
+    /* Resolve every remote=
 first, so only the address families in use get a
+     * probe socket=2E c=
e->af honours a udp4/udp6 remote, as the connection does=2E */
+    bool ne=
ed_af[PROBE_AF_COUNT] =3D { false, false };
+    int beyond =3D 0; /* entri=
es not probed, as the wave is full */
+    for (int i =3D 0; i < l->len; i+=
+)
+    {
+        results[i]=2Eindex =3D i;
+
+        const struct connec=
tion_entry *ce =3D l->array[i];
+        if (!probe_eligible(ce) || c->sig-=
>signal_received)
+        {
+            continue;
+        }
+        /* =
with --preresolve the address is already in the cache */
+        const uns=
igned int flags =3D GETADDR_RESOLVE | GETADDR_TRY_ONCE | GETADDR_DATAGRAM;
=
+        struct addrinfo *ai =3D NULL;
+        const bool cached =3D get_c=
ached_dns_entry(c->c1=2Edns_cache, ce->remote, ce->remote_port,
+          =
                                       ce->af, flags, &ai)
+               =
             =3D=3D 0;
+        if (!cached
+            && (openvpn_getadd=
rinfo(flags, ce->remote, ce->remote_port, 0, c->sig, ce->af, &ai) !=3D 0
+ =
               || !ai))
+        {
+            msg(D_LOW, "server-probe: %=
s:%s: could not resolve", ce->remote, ce->remote_port);
+            contin=
ue;
+        }
+        /* the first address, as getaddrinfo() ordered them=
 */
+        if (ai->ai_family =3D=3D AF_INET || ai->ai_family =3D=3D AF_IN=
ET6)
+        {
+            probe_of[i] =3D probe_add(&run, ai->ai_addr, (=
socklen_t)ai->ai_addrlen);
+            need_af[probe_af_index(ai->ai_famil=
y)] |=3D probe_of[i] !=3D NULL;
+            beyond +=3D probe_of[i] =3D=3D=
 NULL;
+        }
+        if (!cached)
+        {
+            freeaddrinf=
o(ai);
+        }
+    }
+
+    /* All probes carry the same session id and=
 timestamp, taken after
+     * resolution so a slow resolver cannot make i=
t stale; only the request_id
+     * differs=2E We never continue a handsha=
ke from a reply, so ask for a probe
+     * only: the server then answers c=
onnect_lifetime 0, and it does not mean
+     * the connection is refused=
=2E */
+    update_time();
+    session_id_random(&run=2Eclient_sid);
+    =
run=2Ereq =3D (struct probe_request){ =2Etimestamp =3D (uint64_t)now,
+    =
                                  =2Eflags =3D PROBE_REQUEST_FLAG_PROBE_ONL=
Y };
+
+    if (c->sig->signal_received)
+    {
+        gc_free(&gc);
+   =
     return; /* probe again after the restart */
+    }
+    if (probe_sock=
ets_open(&run, need_af, &c->options) =3D=3D 0)
+    {
+        l->probed =
=3D true;
+        msg(M_INFO, "server-probe: nothing to probe; using confi=
gured order");
+        gc_free(&gc);
+        return;
+    }
+
+    struct=
 timeval start;
+    openvpn_gettimeofday(&start, NULL);
+    probe_tv_add_=
ms(&run=2Ewindow_end, &start, PROBE_WINDOW_MS);
+
+    const bool timer_rai=
sed =3D probe_timer_resolution_begin();
+    probe_wave(&run, c->sig);
+   =
 probe_timer_resolution_end(timer_raised);
+    probe_sockets_close(&run);
=
+    if (c->sig->signal_received)
+    {
+        gc_free(&gc);
+        re=
turn; /* probe again after the restart */
+    }
+    l->probed =3D true;
+=

+    /* Credit each entry with its probe's outcome and log it, while resul=
ts[i]
+     * still maps to array[i]=2E */
+    int probed =3D 0, responded=
 =3D 0, unprobed =3D 0;
+    for (int i =3D 0; i < l->len; i++)
+    {
+   =
     const struct connection_entry *ce =3D l->array[i];
+        const stru=
ct probe *p =3D probe_of[i];
+        if (!p)
+        {
+            conti=
nue;
+        }
+        if (!p->sent)
+        {
+            unprobed++;
=
+            continue;
+        }
+        probed++;
+        if (p->answer=
ed)
+        {
+            results[i]=2Eresponded =3D true;
+            r=
esults[i]=2Ereply =3D p->reply;
+            responded++;
+            msg(=
D_LOW, "server-probe: %s:%s answered (priority %d, weight %d)", ce->remote,=

+                ce->remote_port, p->reply=2Epriority, p->reply=2Eweight);=

+        }
+        else
+        {
+            msg(D_LOW, "server-probe:=
 %s:%s did not answer", ce->remote, ce->remote_port);
+        }
+    }
+  =
  if (unprobed || beyond)
+    {
+        msg(D_LOW, "server-probe: %d remo=
te(s) not probed (no usable socket, or beyond %d probes)",
+            unp=
robed + beyond, PROBE_WAVE_MAX);
+    }
+
+    /* Rank best-first and reord=
er the connection list accordingly=2E Without a
+     * round-trip time eve=
ry responder is a candidate, so the margin is moot=2E */
+    probe_rank_re=
sults(results, l->len, -1, get_random);
+    probe_apply_order(l, results, =
&gc);
+
+    msg(M_INFO, "server-probe: %d of %d probed remote(s) answered;=
 %s", responded, probed,
+        responded ? "connecting best-first" : "ke=
eping the configured order");
+    for (int i =3D 0; i < l->len; i++)
+    =
{
+        msg(D_LOW, "server-probe:   %d=2E %s:%s", i + 1, l->array[i]->re=
mote,
+            l->array[i]->remote_port);
+    }
+
+    gc_free(&gc);
+=
}
diff --git a/src/openvpn/probe_client=2Eh b/src/openvpn/probe_client=2Eh
=
new file mode 100644
index 0000000=2E=2Ec2c40f6
--- /dev/null
+++ b/src/ope=
nvpn/probe_client=2Eh
@@ -0,0 +1,44 @@
+/*
+ *  OpenVPN -- An application t=
o securely tunnel IP networks
+ *             over a single TCP/UDP port, w=
ith support for SSL/TLS-based
+ *             session authentication and ke=
y exchange,
+ *             packet encryption, packet authentication, and
+=
 *             packet compression=2E
+ *
+ *  Copyright (C) 2002-2026 OpenV=
PN Inc <sales@openvpn=2Enet>
+ *
+ *  This program is free software; you ca=
n redistribute it and/or modify
+ *  it under the terms of the GNU General =
Public License version 2
+ *  as published by the Free Software Foundation=
=2E
+ *
+ *  This program is distributed in the hope that it will be useful=
,
+ *  but WITHOUT ANY WARRANTY; without even the implied warranty of
+ *  =
MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE=2E  See the
+ *  GNU Ge=
neral Public License for more details=2E
+ *
+ *  You should have received =
a copy of the GNU General Public License along
+ *  with this program; if n=
ot, see <https://www=2Egnu=2Eorg/licenses/>=2E
+ */
+
+/**
+ * @file
+ * Cl=
ient-side server-probe phase: before connecting, optionally probe the
+ * c=
onfigured UDP remotes with a P_CONTROL_V2 probe request and order them
+ * =
best-first, so the connection loop tries the most suitable server first=2E
=
+ */
+
+#ifndef PROBE_CLIENT_H
+#define PROBE_CLIENT_H
+
+struct context;
+=

+/**
+ * Probe the configured UDP remotes and reorder the connection list =
best-first=2E
+ *
+ * Does nothing unless --server-probe is enabled=2E On a=
ny failure (or if no
+ * server answers), the configured remote order is le=
ft unchanged and the
+ * normal connection sequence proceeds=2E
+ */
+void =
client_probe_and_order_remotes(struct context *c);
+
+#endif /* PROBE_CLIEN=
T_H */
diff --git a/src/openvpn/socket=2Ec b/src/openvpn/socket=2Ec
index 2=
7b4236=2E=2Ee9f129f 100644
--- a/src/openvpn/socket=2Ec
+++ b/src/openvpn/s=
ocket=2Ec
@@ -374,7 +374,7 @@
 }
 
 #ifdef TARGET_ANDROID
-static void
+voi=
d
 protect_fd_nonlocal(int fd, const struct sockaddr *addr)
 {
     if (!ma=
nagement)
diff --git a/src/openvpn/socket=2Eh b/src/openvpn/socket=2Eh
inde=
x cc9519b=2E=2E75f8191 100644
--- a/src/openvpn/socket=2Eh
+++ b/src/openvp=
n/socket=2Eh
@@ -373,6 +373,12 @@
 void sd_close(socket_descriptor_t *sd);
=
 #endif
 
+#ifdef TARGET_ANDROID
+/* Hand fd to the VPNService API to keep =
it out of the tunnel; a no-op for a
+ * local addr=2E */
+void protect_fd_n=
onlocal(int fd, const struct sockaddr *addr);
+#endif
+
 void bad_address_l=
ength(int actual, int expected);
 
 /* IPV4_INVALID_ADDR: returned by link_=
socket_current_remote()
diff --git a/src/openvpn/ssl_pkt=2Ec b/src/openvpn/=
ssl_pkt=2Ec
index 80e365e=2E=2E1c29849 100644
--- a/src/openvpn/ssl_pkt=2Ec=

+++ b/src/openvpn/ssl_pkt=2Ec
@@ -34,6 +34,7 @@
 #include "siphash=2Eh"
 #=
include "tls_crypt=2Eh"
 #include "control_msg=2Eh"
+#include "probe=2Eh"
 =

 /*
  * Dependent on hmac size, opcode size, and session_id size=2E
@@ -47=
8,6 +479,14 @@
     return buf;
 }
 
+bool
+probe_reply_from_packet(struct =
buffer *packet, struct probe_reply *reply)
+{
+    /* [opcode | key_id] [se=
rver session id] [TLVs] */
+    return BLEN(packet) >=3D 1 + (int)SID_SIZE =
&& (*BPTR(packet) >> P_OPCODE_SHIFT) =3D=3D P_CONTROL_V2
+           && buf=
_advance(packet, 1 + SID_SIZE) && probe_reply_find(packet, reply);
+}
+
 st=
ruct session_id
 calculate_session_id_hmac(struct session_id client_sid, co=
nst struct openvpn_sockaddr *from,
                           const uint8_t=
 *key, int handwindow, int offset)
diff --git a/src/openvpn/ssl_pkt=2Eh b/s=
rc/openvpn/ssl_pkt=2Eh
index d5973691=2E=2E6965def 100644
--- a/src/openvpn=
/ssl_pkt=2Eh
+++ b/src/openvpn/ssl_pkt=2Eh
@@ -277,6 +277,19 @@
           =
                                   const struct session_id *own_sid,
      =
                                        const struct buffer *payload);
 
+s=
truct probe_reply;
+
+/**
+ * Read the probe reply from a received datagram=
: a P_CONTROL_V2 packet holding
+ * one=2E Which probe it answers, by reque=
st_id and source address and port, is
+ * for the caller to check=2E
+ *
+ =
* @param packet   the datagram; consumed as it is read
+ * @param reply    =
filled with the probe reply on success
+ * @return true if the datagram is =
a well-formed probe reply
+ */
+bool probe_reply_from_packet(struct buffer =
*packet, struct probe_reply *reply);
+
 
 /**
  * Extracts a control channe=
l message from buf and adjusts the size of
diff --git a/tests/unit_tests/op=
envpn/test_pkt=2Ec b/tests/unit_tests/openvpn/test_pkt=2Ec
index 2d95065=2E=
=2Ebda992a 100644
--- a/tests/unit_tests/openvpn/test_pkt=2Ec
+++ b/tests/u=
nit_tests/openvpn/test_pkt=2Ec
@@ -898,6 +898,51 @@
     free_tas(&tas_serv=
er);
 }
 
+/* A reply packet as a server sends it: [opcode | key_id] [sessi=
on id] [reply TLV]=2E */
+static struct buffer
+reply_packet(uint8_t opcode=
, uint64_t request_id, struct gc_arena *gc)
+{
+    struct buffer buf =3D a=
lloc_buf_gc(128, gc);
+    const struct session_id sid =3D { { 1, 2, 3, 4, =
5, 6, 7, 8 } };
+    const struct probe_reply reply =3D { =2Erequest_id =3D=
 request_id, =2Epriority =3D 3 };
+    assert_true(buf_write_u8(&buf, (uint=
8_t)(opcode << P_OPCODE_SHIFT)));
+    assert_true(session_id_write(&sid, &=
buf));
+    assert_true(probe_reply_write(&buf, &reply));
+    return buf;
=
+}
+
+/* A reply packet is read with its request_id and values=2E */
+stati=
c void
+test_probe_reply_from_packet(void **ut_state)
+{
+    struct gc_are=
na gc =3D gc_new();
+    struct probe_reply out =3D { 0 };
+
+    struct bu=
ffer buf =3D reply_packet(P_CONTROL_V2, 1003, &gc);
+    assert_true(probe_=
reply_from_packet(&buf, &out));
+    assert_true(out=2Erequest_id =3D=3D 10=
03);
+    assert_int_equal(out=2Epriority, 3);
+
+    gc_free(&gc);
+}
+
+/=
* Another opcode, or a packet too short for a session id, is no probe reply=
=2E */
+static void
+test_probe_reply_from_packet_rejects(void **ut_state)
=
+{
+    struct gc_arena gc =3D gc_new();
+    struct probe_reply out =3D { =
0 };
+
+    struct buffer buf =3D reply_packet(P_CONTROL_V1, 1000, &gc);
+ =
   assert_false(probe_reply_from_packet(&buf, &out));
+
+    buf =3D reply_=
packet(P_CONTROL_V2, 1000, &gc);
+    buf=2Elen =3D (int)SID_SIZE; /* opcod=
e and all but one session id byte */
+    assert_false(probe_reply_from_pac=
ket(&buf, &out));
+
+    gc_free(&gc);
+}
+
 static void
 test_extract_cont=
rol_message(void **ut_state)
 {
@@ -953,6 +998,8 @@
         cmocka_unit_te=
st(test_control_v2_standalone_plain),
         cmocka_unit_test(test_contro=
l_v2_standalone_tls_auth),
         cmocka_unit_test(test_control_v2_standa=
lone_tls_crypt),
+        cmocka_unit_test(test_probe_reply_from_packet),
+=
        cmocka_unit_test(test_probe_reply_from_packet_rejects),
         cm=
ocka_unit_test(test_extract_control_message),
         cmocka_unit_test(tes=
t_tlv_write_u16_wire_format),
         cmocka_unit_test(test_tlv_header_rou=
ndtrip),
@@ -987,6 +1034,8 @@
         cmocka_unit_test(test_probe_reply_fi=
nd_rejects_unknown_mandatory),
         cmocka_unit_test(test_probe_reply_f=
ind_missing),
         cmocka_unit_test(test_probe_reply_find_request_tlv),=

+        cmocka_unit_test(test_probe_reply_answers),
+        cmocka_unit_=
test(test_probe_reply_answers_v6),
         cmocka_unit_test(test_rank_resp=
onder_before_nonresponder),
         cmocka_unit_test(test_rank_by_priority=
),
         cmocka_unit_test(test_rank_candidate_band),
diff --git a/tests/=
unit_tests/openvpn/test_probe=2Ec b/tests/unit_tests/openvpn/test_probe=2Ec=

index 594132a=2E=2Ee0429f4 100644
--- a/tests/unit_tests/openvpn/test_prob=
e=2Ec
+++ b/tests/unit_tests/openvpn/test_probe=2Ec
@@ -32,6 +32,7 @@
 #inc=
lude <cmocka=2Eh>
 
 #include "control_msg=2Eh"
+#include "socket_util=2Eh"=

 #include "probe=2Eh"
 #include "test_common=2Eh"
 #include "test_probe=2E=
h"
@@ -719,6 +720,66 @@
     assert_int_equal(r[2]=2Eindex, 1);
 }
 
+stati=
c struct openvpn_sockaddr
+sockaddr_v4(const char *ip, uint16_t port)
+{
+ =
   struct openvpn_sockaddr a;
+    CLEAR(a);
+    a=2Eaddr=2Ein4=2Esin_fami=
ly =3D AF_INET;
+    a=2Eaddr=2Ein4=2Esin_port =3D htons(port);
+    assert=
_int_equal(inet_pton(AF_INET, ip, &a=2Eaddr=2Ein4=2Esin_addr), 1);
+    ret=
urn a;
+}
+
+static struct openvpn_sockaddr
+sockaddr_v6(const char *ip, ui=
nt16_t port)
+{
+    struct openvpn_sockaddr a;
+    CLEAR(a);
+    a=2Eadd=
r=2Ein6=2Esin6_family =3D AF_INET6;
+    a=2Eaddr=2Ein6=2Esin6_port =3D hto=
ns(port);
+    assert_int_equal(inet_pton(AF_INET6, ip, &a=2Eaddr=2Ein6=2Es=
in6_addr), 1);
+    return a;
+}
+
+/* A reply counts only with the probe's=
 request_id, from the address and port
+ * the probe went to=2E */
+void
+t=
est_probe_reply_answers(void **state)
+{
+    const struct probe_reply repl=
y =3D { =2Erequest_id =3D 0x1122334455667788 };
+    const struct openvpn_s=
ockaddr dest =3D sockaddr_v4("192=2E0=2E2=2E1", 1194);
+
+    struct openvp=
n_sockaddr from =3D dest;
+    assert_true(probe_reply_answers(&reply, &fro=
m, 0x1122334455667788, &dest));
+    assert_false(probe_reply_answers(&repl=
y, &from, 0x1122334455667789, &dest));
+
+    from =3D sockaddr_v4("192=2E0=
=2E2=2E1", 1195);
+    assert_false(probe_reply_answers(&reply, &from, 0x11=
22334455667788, &dest));
+
+    from =3D sockaddr_v4("192=2E0=2E2=2E2", 119=
4);
+    assert_false(probe_reply_answers(&reply, &from, 0x1122334455667788=
, &dest));
+
+    from =3D sockaddr_v6("::ffff:192=2E0=2E2=2E1", 1194);
+  =
  assert_false(probe_reply_answers(&reply, &from, 0x1122334455667788, &dest=
));
+}
+
+void
+test_probe_reply_answers_v6(void **state)
+{
+    const str=
uct probe_reply reply =3D { =2Erequest_id =3D 42 };
+    const struct openv=
pn_sockaddr dest =3D sockaddr_v6("2001:db8::1", 1194);
+
+    struct openvp=
n_sockaddr from =3D sockaddr_v6("2001:db8::1", 1194);
+    assert_true(prob=
e_reply_answers(&reply, &from, 42, &dest));
+
+    from =3D sockaddr_v6("20=
01:db8::2", 1194);
+    assert_false(probe_reply_answers(&reply, &from, 42,=
 &dest));
+
+    from =3D sockaddr_v6("2001:db8::1", 1195);
+    assert_fal=
se(probe_reply_answers(&reply, &from, 42, &dest));
+}
+
 /* Responders rank=
 ahead of non-responders regardless of index order=2E */
 void
 test_rank_r=
esponder_before_nonresponder(void **state)
diff --git a/tests/unit_tests/op=
envpn/test_probe=2Eh b/tests/unit_tests/openvpn/test_probe=2Eh
index 8859ed=
e=2E=2E8558dc6 100644
--- a/tests/unit_tests/openvpn/test_probe=2Eh
+++ b/t=
ests/unit_tests/openvpn/test_probe=2Eh
@@ -78,6 +78,10 @@
 
 void test_prob=
e_reply_find_request_tlv(void **state);
 
+void test_probe_reply_answers(vo=
id **state);
+
+void test_probe_reply_answers_v6(void **state);
+
 void tes=
t_rank_responder_before_nonresponder(void **state);
 
 void test_rank_by_pr=
iority(void **state);

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/=
openvpn/+/1747?usp=3Demail
To unsubscribe, or for help writing mail filters=
, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-Message=
Type: newpatchset
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Chan=
ge-Id: I5a7e9e13b9f9548b7ff717daae2b4a9cde3c06f2
Gerrit-Change-Number: 1747=

Gerrit-PatchSet: 41
Gerrit-Owner: Lev Stipakov <lstipakov@gmail=2Ecom>
Ger=
rit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Ra=
lf Lici <ralf@mandelbit=2Ecom>
Gerrit-Reviewer: Steffan Karger <steffan@kar=
ger=2Eme>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet=
>
Gerrit-Attention: Ralf Lici <ralf@mandelbit=2Ecom>
Gerrit-Attention: Stef=
fan Karger <steffan@karger=2Eme>
Gerrit-Attention: Arne Schwabe <arne-openv=
pn@rfc2549=2Eorg>

--PN9MPcVfoa4=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Ralf Lici, Steffan Karger=2E </p>
<p>Le=
v Stipakov <strong>uploaded patch set #41</strong> to this change=2E</p><p>=
<a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747?usp=3Demail">Vie=
w Change</a></p><p>The following approvals got outdated and were removed:
C=
ode-Review-1 by Steffan Karger</p><pre class=3D"blocks" style=3D"font-famil=
y: monospace,monospace; white-space: pre-wrap;">probe: Add --server-probe t=
o order client remotes by probe<br><br>With --server-probe, a client sends =
a probe request to its UDP remotes<br>before the first connection and reord=
ers the connection list by the<br>replies, so the best server is tried firs=
t=2E Off by default=2E<br><br>The probe phase lives in probe_client=2Ec beh=
ind one call from init=2Ec=2E<br>Each remote is probed at its first resolve=
d address, from one UDP socket<br>per address family with the connection so=
cket&#39;s options (--bind-dev,<br>--mark, socket flags, buffer sizes)=2E E=
ntries that resolve to the same<br>address and port share one probe and its=
 reply=2E<br><br>A reply is accepted only from the probed address and port,=
 and only if<br>it echoes that probe&#39;s request_id, which is random per =
probe=2E The probes<br>set probe_only, as the client never continues a hand=
shake from a reply=2E<br><br>probe_reply_from_packet() goes into ssl_pkt=2E=
c with the other packet<br>framing, and the reply checks into probe_reply_a=
nswers() in probe=2Ec, so<br>both can be unit tested=2E<br><br>--server-pro=
be is rejected with --tls-server=2E Probing is skipped while<br>any UDP rem=
ote uses --tls-auth, --tls-crypt or --tls-crypt-v2, until the<br>probes are=
 wrapped, and with --ip-remote-hint or --remote-random-hostname=2E<br><br>O=
ne wave carries at most 32 probes, 5 ms apart=2E We wait for the first<br>r=
eply, then listen until 50 ms after it, or after the last probe if that<br>=
was sent later=2E The whole run never takes more than half a second=2E On<b=
r>Windows the run asks for a 1 ms timer resolution, as the default ~15=2E6 =
ms<br>tick is coarser than both intervals; CMake now links winmm for that, =
as<br>autotools already did=2E<br><br>A connection list is probed once, als=
o when no server answered:<br>reconnects and SIGUSR1 keep the probed order,=
 a SIGHUP probes the<br>reloaded list again=2E<br><br>Small helpers: openvp=
n_fd_isset() in fdmisc=2Eh, the counterpart of<br>openvpn_fd_set() without =
a sign conversion, and protect_fd_nonlocal() is<br>exported so the probe so=
ckets on Android stay out of the tunnel=2E<br><br>Left for follow-ups: bind=
ing the probe sockets like a locally bound<br>connection socket (until then=
 probing is skipped if any remote binds),<br>round-trip time and the latenc=
y margin, control-channel wrapping, a<br>second wave for remotes beyond the=
 first, and continuing the handshake<br>from the CONTROL_V2 replies without=
 HARD_RESETs=2E<br><br>Change-Id: I5a7e9e13b9f9548b7ff717daae2b4a9cde3c06f2=
<br>Signed-off-by: Lev Stipakov &lt;lev@openvpn=2Enet&gt;<br>---<br>M CMake=
Lists=2Etxt<br>M doc/man-sections/client-options=2Erst<br>M src/openvpn/Mak=
efile=2Eam<br>M src/openvpn/fdmisc=2Eh<br>M src/openvpn/init=2Ec<br>M src/o=
penvpn/options=2Ec<br>M src/openvpn/options=2Eh<br>M src/openvpn/probe=2Ec<=
br>M src/openvpn/probe=2Eh<br>A src/openvpn/probe_client=2Ec<br>A src/openv=
pn/probe_client=2Eh<br>M src/openvpn/socket=2Ec<br>M src/openvpn/socket=2Eh=
<br>M src/openvpn/ssl_pkt=2Ec<br>M src/openvpn/ssl_pkt=2Eh<br>M tests/unit_=
tests/openvpn/test_pkt=2Ec<br>M tests/unit_tests/openvpn/test_probe=2Ec<br>=
M tests/unit_tests/openvpn/test_probe=2Eh<br>18 files changed, 907 insertio=
ns(+), 2 deletions(-)<br><br></pre><pre class=3D"blocks" style=3D"font-fami=
ly: monospace,monospace; white-space: pre-wrap;">git pull ssh://gerrit=2Eop=
envpn=2Enet:29418/openvpn refs/changes/47/1747/41</pre><pre style=3D"font-f=
amily: monospace,monospace; white-space: pre-wrap;"><span>diff --git a/CMak=
eLists=2Etxt b/CMakeLists=2Etxt</span><br><span>index d9a0369=2E=2Ec72ac6c =
100644</span><br><span>--- a/CMakeLists=2Etxt</span><br><span>+++ b/CMakeLi=
sts=2Etxt</span><br><span>@@ -350,7 +350,8 @@</span><br><span>         if (=
WIN32)</span><br><span>             target_link_libraries(${target} PUBLIC<=
/span><br><span>                 ws2_32=2Elib crypt32=2Elib fwpuclnt=2Elib =
iphlpapi=2Elib</span><br><span style=3D"color: hsl(0, 100%, 40%);">-       =
         wininet=2Elib setupapi=2Elib rpcrt4=2Elib wtsapi32=2Elib ncrypt=2E=
lib bcrypt=2Elib)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
              wininet=2Elib setupapi=2Elib rpcrt4=2Elib wtsapi32=2Elib ncry=
pt=2Elib bcrypt=2Elib</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+                winmm=2Elib)</span><br><span>         endif ()</span><br>=
<span> </span><br><span>     endif ()</span><br><span>@@ -573,6 +574,8 @@</=
span><br><span>     src/openvpn/pool=2Eh</span><br><span>     src/openvpn/p=
robe=2Ec</span><br><span>     src/openvpn/probe=2Eh</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    src/openvpn/probe_client=2Ec</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    src/openvpn/probe_client=
=2Eh</span><br><span>     src/openvpn/proto=2Ec</span><br><span>     src/op=
envpn/proto=2Eh</span><br><span>     src/openvpn/proxy=2Ec</span><br><span>=
diff --git a/doc/man-sections/client-options=2Erst b/doc/man-sections/clien=
t-options=2Erst</span><br><span>index 16309f9=2E=2E4960308 100644</span><br=
><span>--- a/doc/man-sections/client-options=2Erst</span><br><span>+++ b/do=
c/man-sections/client-options=2Erst</span><br><span>@@ -601,6 +601,37 @@</s=
pan><br><span>   seconds for a response before trying the next server=2E Th=
e default value</span><br><span>   is :code:`120`=2E This timeout includes =
proxy and TCP connect timeouts=2E</span><br><span> </span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+--server-probe</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+  Before the first connection attempt, probe t=
he configured UDP remotes</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+  out-of-band and reorder the connection list based on the replies=2E=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+  A small probe message is sent to the=
 first resolved address of each UDP</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+  remote, and each answering server replies with its advert=
ised priority</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  and =
weight=2E Servers that answered are tried before those that did not,</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+  grouped by priority (low=
est first); within a priority group, servers are</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+  picked by weighted-random selection, as in D=
NS SRV records=2E All other</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+  remotes, including TCP ones and those behind a SOCKS proxy, follo=
w in</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  their configu=
red order=2E A reply counts only if it comes from the address</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+  and port the probe went to=2E</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+  No remote is probed if any UDP remote =
uses control-channel wrapping</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+  (``--tls-auth``, ``--tls-crypt`` or ``--tls-crypt-v2``), which =
the probe</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  does not=
 support yet, or binds a local address (``--local``,</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+  ``--lport``, ``--bind``, or by default =
without ``--client``, ``--pull``</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+  or ``--nobind``), nor with ``--ip-remote-hint`` or</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+  ``--remote-random-hostname`=
`=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+  At most 32 addresses are probed;=
 further remotes are not=2E The probes go</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+  out 5 ms apart=2E Replies are collected until 50 ms=
 after the first reply,</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+  or after the final probe if that was sent later, so probing usually</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+  delays the first co=
nnection attempt by the time needed to resolve each</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+  remote plus a few tens of milliseconds=
=2E Without any reply, it waits half</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+  a second; the probing itself never takes longer=2E Probi=
ng runs once per</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  c=
onfiguration, before its first connection: reconnects and SIGUSR1</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+  restarts keep the probed or=
der, also when nothing could be probed or no</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+  server answered, and a SIGHUP probes again=2E Or=
dering by probe replaces</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+  any order that ``--remote-random`` produced=2E</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span> --static-challenge args=
</span><br><span>   Enable static challenge/response protocol</span><br><sp=
an> </span><br><span>diff --git a/src/openvpn/Makefile=2Eam b/src/openvpn/M=
akefile=2Eam</span><br><span>index 4c8edea=2E=2E1477e11 100644</span><br><s=
pan>--- a/src/openvpn/Makefile=2Eam</span><br><span>+++ b/src/openvpn/Makef=
ile=2Eam</span><br><span>@@ -122,6 +122,7 @@</span><br><span> 	plugin=2Ec p=
lugin=2Eh \</span><br><span> 	pool=2Ec pool=2Eh \</span><br><span> 	probe=
=2Ec probe=2Eh \</span><br><span style=3D"color: hsl(120, 100%, 40%);">+	pr=
obe_client=2Ec probe_client=2Eh \</span><br><span> 	proto=2Ec proto=2Eh \</=
span><br><span> 	proxy=2Ec proxy=2Eh \</span><br><span> 	ps=2Ec ps=2Eh \</s=
pan><br><span>diff --git a/src/openvpn/fdmisc=2Eh b/src/openvpn/fdmisc=2Eh<=
/span><br><span>index 732427b=2E=2Eb5079bc 100644</span><br><span>--- a/src=
/openvpn/fdmisc=2Eh</span><br><span>+++ b/src/openvpn/fdmisc=2Eh</span><br>=
<span>@@ -48,6 +48,18 @@</span><br><span>     FD_SET(fd, setp);</span><br><=
span> #endif</span><br><span> }</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* FD_I=
SSET() for an fd that was added with openvpn_fd_set() */</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+static inline bool</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+openvpn_fd_isset(socket_descriptor_t fd=
, const fd_set *setp)</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#ifndef _WIN32</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    return FD_ISSET((=
unsigned int)fd, setp); /* see openvpn_fd_set() */</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+#else</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    return FD_ISSET(fd, setp);</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+#endif</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</s=
pan><br><span> #undef FD_SET /* prevent direct use of FD_SET() */</span><br=
><span> </span><br><span> #endif        /* FD_MISC_H */</span><br><span>dif=
f --git a/src/openvpn/init=2Ec b/src/openvpn/init=2Ec</span><br><span>index=
 49fcaf6=2E=2E18ca9a4 100644</span><br><span>--- a/src/openvpn/init=2Ec</sp=
an><br><span>+++ b/src/openvpn/init=2Ec</span><br><span>@@ -47,6 +47,7 @@</=
span><br><span> #include &quot;ssl_ncp=2Eh&quot;</span><br><span> #include =
&quot;tls_crypt=2Eh&quot;</span><br><span> #include &quot;forward=2Eh&quot;=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#include &quot;prob=
e_client=2Eh&quot;</span><br><span> #include &quot;auth_token=2Eh&quot;</sp=
an><br><span> #include &quot;mss=2Eh&quot;</span><br><span> #include &quot;=
mudp=2Eh&quot;</span><br><span>@@ -4392,6 +4393,14 @@</span><br><span>     =
    }</span><br><span>     }</span><br><span> </span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    /* Probe configured remotes and reorder them=
 best-first (--server-probe);</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+     * no-op otherwise=2E Must run before next_connection_entry()=
 picks a remote=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    client_probe_and_order_remotes(c);</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    if (IS_SIG(c))</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+        goto sig;</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br=
><span>     /* Resets all values to the initial values from the config wher=
e needed */</span><br><span>     pre_connect_restore(&amp;c-&gt;options, &a=
mp;c-&gt;c2=2Egc);</span><br><span> </span><br><span>diff --git a/src/openv=
pn/options=2Ec b/src/openvpn/options=2Ec</span><br><span>index 48e8333=2E=
=2E926c168 100644</span><br><span>--- a/src/openvpn/options=2Ec</span><br><=
span>+++ b/src/openvpn/options=2Ec</span><br><span>@@ -159,6 +159,8 @@</spa=
n><br><span>     &quot;                      udp6, tcp6-server, tcp6-client=
\n&quot;</span><br><span>     &quot;--proto-force p : only consider protoco=
l p in list of connection profiles=2E\n&quot;</span><br><span>     &quot;  =
                p =3D udp or tcp\n&quot;</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    &quot;--server-probe  : For client, probe the UDP =
remotes before connecting and\n&quot;</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    &quot;                  try them best-first=2E\n&quot=
;</span><br><span>     &quot;--connect-retry n [m] : For client, number of =
seconds to wait between\n&quot;</span><br><span>     &quot;                =
  connection retries (default=3D%d)=2E On repeated retries\n&quot;</span><b=
r><span>     &quot;                  the wait time is exponentially increas=
ed to a maximum of m\n&quot;</span><br><span>@@ -1994,6 +1996,11 @@</span><=
br><span>         msg(M_USAGE, &quot;OpenVPN configuration must use either =
--tls-server or --tls-client&quot;);</span><br><span>     }</span><br><span=
> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (options-&=
gt;tls_server &amp;&amp; options-&gt;server_probe)</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+        msg(M_USAGE, &quot;--server-probe can only be used=
 with --tls-client or --client&quot;);</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+</span><br><span>     if (options-&gt;ssl_flags &amp; (SSLF_CLIENT_CER=
T_NOT_REQUIRED | SSLF_CLIENT_CERT_OPTIONAL))</span><br><span>     {</span><=
br><span>         msg(M_WARN, &quot;WARNING: POTENTIALLY DANGEROUS OPTION &=
quot;</span><br><span>@@ -4936,6 +4943,11 @@</span><br><span>         VERIF=
Y_PERMISSION(OPT_P_GENERAL);</span><br><span>         options-&gt;mtu_test =
=3D true;</span><br><span>     }</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    else if (streq(p[0], &quot;server-probe&quot;) &amp;&amp; =
!p[1])</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+        VERIFY_PERMISSION(O=
PT_P_GENERAL);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
   options-&gt;server_probe =3D true;</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    }</span><br><span>     else if (streq(p[0], &quot;nic=
e&quot;) &amp;&amp; p[1] &amp;&amp; !p[2])</span><br><span>     {</span><br=
><span>         VERIFY_PERMISSION(OPT_P_NICE);</span><br><span>diff --git a=
/src/openvpn/options=2Eh b/src/openvpn/options=2Eh</span><br><span>index 01=
12c5f=2E=2E466b79b 100644</span><br><span>--- a/src/openvpn/options=2Eh</sp=
an><br><span>+++ b/src/openvpn/options=2Eh</span><br><span>@@ -204,6 +204,7=
 @@</span><br><span>     int len;</span><br><span>     int current;</span><=
br><span>     struct connection_entry **array;</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    bool probed; /* --server-probe has seen this=
 list */</span><br><span> };</span><br><span> </span><br><span> struct remo=
te_list</span><br><span>@@ -341,6 +342,8 @@</span><br><span> </span><br><sp=
an>     bool mtu_test;</span><br><span> </span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    bool server_probe; /* client: probe remotes (--ser=
ver-probe) and connect best-first */</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+</span><br><span>     bool mlock;</span><br><span> </span>=
<br><span>     int keepalive_ping; /* a proxy for ping/ping-restart */</spa=
n><br><span>diff --git a/src/openvpn/probe=2Ec b/src/openvpn/probe=2Ec</spa=
n><br><span>index 138853d=2E=2E10d5f5b 100644</span><br><span>--- a/src/ope=
nvpn/probe=2Ec</span><br><span>+++ b/src/openvpn/probe=2Ec</span><br><span>=
@@ -29,6 +29,7 @@</span><br><span> #include &quot;probe=2Eh&quot;</span><br=
><span> #include &quot;control_msg=2Eh&quot;</span><br><span> #include &quo=
t;integer=2Eh&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
#include &quot;socket_util=2Eh&quot;</span><br><span> </span><br><span> boo=
l</span><br><span> probe_request_write(struct buffer *buf, const struct pro=
be_request *r)</span><br><span>@@ -163,6 +164,13 @@</span><br><span>     re=
turn diff &lt;=3D window_secs;</span><br><span> }</span><br><span> </span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+bool</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+probe_reply_answers(const struct probe_re=
ply *reply, const struct openvpn_sockaddr *from,</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+                    uint64_t request_id, const=
 struct openvpn_sockaddr *dest)</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    re=
turn reply-&gt;request_id =3D=3D request_id &amp;&amp; addr_port_match(from=
, dest);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span> enum probe_=
verdict</span><br><span> probe_request_check(struct buffer *payload, uint64=
_t now, uint64_t window_secs,</span><br><span>                     struct p=
robe_request *req)</span><br><span>diff --git a/src/openvpn/probe=2Eh b/src=
/openvpn/probe=2Eh</span><br><span>index aa3f434=2E=2Eccfebea 100644</span>=
<br><span>--- a/src/openvpn/probe=2Eh</span><br><span>+++ b/src/openvpn/pro=
be=2Eh</span><br><span>@@ -188,6 +188,21 @@</span><br><span>  * budget the =
server keeps for stale requests=2E */</span><br><span> #define PROBE_TIMEST=
AMP_WINDOW 60</span><br><span> </span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+struct openvpn_sockaddr;</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/*=
*</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * Does a reply an=
swer a probe? It must echo the probe&#39;s request_id and come</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+ * from the address and port the=
 probe went to=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * @param reply    =
   the received probe reply</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+ * @param from        where the reply came from</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+ * @param request_id  the probe&#39;s r=
equest_id</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * @param =
dest        where the probe went</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+ * @return true if the reply answers that probe</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+ */</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+bool probe_reply_answers(const struct probe_reply =
*reply, const struct openvpn_sockaddr *from,</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+                         uint64_t request_id, cons=
t struct openvpn_sockaddr *dest);</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+</span><br><span> /** what probe_request_check() made of a re=
ceived message */</span><br><span> enum probe_verdict</span><br><span> {</s=
pan><br><span>diff --git a/src/openvpn/probe_client=2Ec b/src/openvpn/probe=
_client=2Ec</span><br><span>new file mode 100644</span><br><span>index 0000=
000=2E=2Ef65a9f7</span><br><span>--- /dev/null</span><br><span>+++ b/src/op=
envpn/probe_client=2Ec</span><br><span>@@ -0,0 +1,625 @@</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+/*</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+ *  OpenVPN -- An application to securely tunnel IP net=
works</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *            =
 over a single TCP/UDP port, with support for SSL/TLS-based</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+ *             session authenticati=
on and key exchange,</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+ *             packet encryption, packet authentication, and</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+ *             packet compression=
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
sl(120, 100%, 40%);">+#include &lt;timeapi=2Eh&gt; /* timeBeginPeriod() */<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+#include &quot;probe_client=2Eh&quot;</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+#include &quot;openvpn=2Eh&quot;</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+#include &quot;probe=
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
alls=2E It is</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * als=
o how long we wait when no remote answers=2E */</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+#define PROBE_WINDOW_MS 500</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+/* Gap between two consecutive probe transmissions=2E Prob=
es go out spread rather</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+ * than back to back, so a long remote list does not arrive at the firs=
t hop as</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * one burs=
t=2E The gap is not idle: replies are collected during it=2E */</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+#define PROBE_SPACING_MS 5</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+/* How long we keep listening after the f=
irst reply, or after the final probe</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+ * sent if that came later=2E Until the first reply we wai=
t for one, up to the</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+ * window; after it the other remotes get this long to be comparable=2E */=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#define PROBE_CUTOF=
F_MS 50</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+/* Most probes sent in one wave=
=2E Remotes beyond it are not probed and keep</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+ * their configured order behind the ones that an=
swered=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#define=
 PROBE_WAVE_MAX 32</span><br><span style=3D"color: hsl(120, 100%, 40%);">+<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* One probe socket =
per address family in use=2E */</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+#define PROBE_AF_V4    0</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+#define PROBE_AF_V6    1</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+#define PROBE_AF_COUNT 2</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+/* [opcode | key_id] [client session id] [probe request TLV] */</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+#define PROBE_PACKET_LE=
N (1 + SID_SIZE + CTRL_MSG_TLV_HEADER_LEN + PROBE_REQUEST_LEN)</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+/* One probe, to an address and port=2E Connection =
entries that resolve to the</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+ * same address and port share it=2E */</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+struct probe</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    struct openvpn_sockaddr dest;</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    socklen_t destlen;</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    bool sent;</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    bool answered;</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    uint64_t request_id; /* random, so a reply cannot be forg=
ed without having</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
                        * seen the probe */</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    struct probe_reply reply;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+};</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+st=
ruct probe_run</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    socket_descriptor_t=
 sd[PROBE_AF_COUNT]; /* SOCKET_UNDEFINED if that AF is unavailable */</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct probe *probes;=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    int n_probes;</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    int pending; /* p=
robes sent and not answered yet */</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    struct session_id client_sid;</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    struct probe_request req;</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    uint8_t packet[PROBE_PACKET_LEN]=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct timeval=
 last_send;   /* when the most recent probe went out */</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    struct timeval first_reply; /* arri=
val of the first reply */</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    bool got_reply;             /* first_reply is set */</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    struct timeval window_end;  =
/* ceiling for the whole run */</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+};</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+/* Windows waits in ~15=
=2E6 ms ticks by default, coarser than the 5 ms spacing</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+ * and the 50 ms cut-off (32 gaps would=
 take the whole window), so ask for 1 ms</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+ * during the run=2E Returns whether it was raised, fo=
r</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * probe_timer_res=
olution_end()=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
static bool</span><br><span style=3D"color: hsl(120, 100%, 40%);">+probe_ti=
mer_resolution_begin(void)</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#ifdef _WIN=
32</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    return timeBe=
ginPeriod(1) =3D=3D TIMERR_NOERROR;</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+#else</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    return false;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
#endif</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+static void</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+probe_timer_resolution_end(bool raised)</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+#ifdef _WIN32</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    if (raised)</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
   timeEndPeriod(1);</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#else</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    (void)raised;</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* =
dest =3D base + ms */</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+static void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+probe_=
tv_add_ms(struct timeval *dest, const struct timeval *base, long ms)</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    dest-&gt;tv_sec =3D base-&gt;tv_sec + ms=
 / 1000;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    dest-&g=
t;tv_usec =3D base-&gt;tv_usec + (ms % 1000) * 1000;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    if (dest-&gt;tv_usec &gt;=3D 1000000)=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+        dest-&gt;tv_sec +=3D 1;</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+        dest-&gt;tv_u=
sec -=3D 1000000;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+/* Is a strictly before b? */</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+static bool</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+probe_tv_before(const struct timeval *a, const st=
ruct timeval *b)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    return (a-&gt;tv_=
sec !=3D b-&gt;tv_sec) ? (a-&gt;tv_sec &lt; b-&gt;tv_sec) : (a-&gt;tv_usec =
&lt; b-&gt;tv_usec);</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+/* af is an int so callers can pass =
addrinfo::ai_family without a narrowing</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+ * conversion=2E */</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+static int</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+probe_af_index(int af)</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
return (af =3D=3D AF_INET6) ? PROBE_AF_V6 : PROBE_AF_V4;</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
/* Can this entry be probed? Only a direct UDP remote can answer=2E CE_DISA=
BLED</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * entries are =
skipped by next_connection_entry(), so probing them would rank a</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+ * remote we are never going t=
o use=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static b=
ool</span><br><span style=3D"color: hsl(120, 100%, 40%);">+probe_eligible(c=
onst struct connection_entry *ce)</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
return ce-&gt;remote &amp;&amp; proto_is_udp(ce-&gt;proto) &amp;&amp; !ce-&=
gt;socks_proxy_server</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+           &amp;&amp; !(ce-&gt;flags &amp; CE_DISABLED);</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+/* Send probe p, under a fresh random request_id=2E The packet is the</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+ * plaintext</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+ *   [opcode | key_id=3D0] [cl=
ient session id] [probe request TLV]</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+ * that tls_wrap_control_v2_standalone() builds on the ser=
ver, minus the</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * co=
ntrol-channel wrapping, which is a follow-up=2E */</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+static bool</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+probe_send(struct probe_run *run, struct probe *p)</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    const socket_descriptor_t sd =3D ru=
n-&gt;sd[probe_af_index(p-&gt;dest=2Eaddr=2Esa=2Esa_family)];</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    if (sd =3D=3D SOCKET_UNDEFINE=
D)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+        return false; /* family=
 not probed, see probe_sockets_open() */</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct b=
uffer probe;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    buf=
_set_write(&amp;probe, run-&gt;packet, sizeof(run-&gt;packet));</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    if (!rand_bytes((uint8_t *)=
&amp;p-&gt;request_id, sizeof(p-&gt;request_id)))</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+        msg(D_LOW, &quot;server-probe: no randomness availa=
ble for a probe&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+        return false;</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    run-=
&gt;req=2Erequest_id =3D p-&gt;request_id;</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    if (!buf_write_u8(&amp;probe, (uint8_t)(P_CONTRO=
L_V2 &lt;&lt; P_OPCODE_SHIFT))</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+        || !session_id_write(&amp;run-&gt;client_sid, &amp;probe=
) || !probe_request_write(&amp;probe, &amp;run-&gt;req))</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+        msg(D_LOW, &quot;server-probe: could not bui=
ld a probe&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
       return false;</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    ASSERT(BL=
EN(&amp;probe) =3D=3D (int)PROBE_PACKET_LEN);</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    if (sendto(sd, (const char *)BPTR(&amp;probe), PROBE_PACKET_LEN,=
 0,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+               (=
const struct sockaddr *)&amp;p-&gt;dest, p-&gt;destlen)</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+        &lt; 0)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+        msg(D_LOW | M_ERRNO, &quot;server-probe: probe =
send failed&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
        return false;</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    openvpn_=
gettimeofday(&amp;run-&gt;last_send, NULL);</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    p-&gt;sent =3D true;</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    run-&gt;pending++;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    return true;</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* Ret=
urn the probe to addr, adding one if there is none yet, or NULL if the</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+ * wave is full=2E */</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+static struct probe *<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+probe_add(struct pro=
be_run *run, const struct sockaddr *addr, socklen_t addrlen)</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    struct openvpn_sockaddr dest;</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    CLEAR(dest);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    memcpy(&amp;dest, addr, (size_t)addrl=
en);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    for (int k =
=3D 0; k &lt; run-&gt;n_probes; k++)</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+        if (addr_port_match(&amp;run-&gt;probes[k]=2Edest, &amp;dest))</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+            return &amp;run-&gt=
;probes[k];</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    if (run-&gt;n_probes =3D=3D =
PROBE_WAVE_MAX)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        return NUL=
L;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    struct probe *p =3D &amp;ru=
n-&gt;probes[run-&gt;n_probes++];</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    *p =3D (struct probe){ =2Edest =3D dest, =2Edestlen =3D a=
ddrlen };</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    return=
 p;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+/* Open a probe socket for each address family in use=
, with the socket options</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+ * of the connection socket=2E Returns the number of sockets opened=
=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static int</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+probe_sockets_open(str=
uct probe_run *run, const bool need[PROBE_AF_COUNT], const struct options *=
o)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    static const int families[PROBE=
_AF_COUNT] =3D { AF_INET, AF_INET6 };</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    const struct socket_buffer_size sbs =3D { =2Ercvbuf =
=3D o-&gt;rcvbuf, =2Esndbuf =3D o-&gt;sndbuf };</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    int opened =3D 0;</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    for (int i =3D 0; i &lt; PROBE_AF_COUNT; i++)</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+        if (!need[i])</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+            continue;</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+        }</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+        run-&gt;sd[i] =3D create_socket_udp_configured((sa_famil=
y_t)families[i], o-&gt;sockflags, &amp;sbs,</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+                                                  o=
-&gt;mark, o-&gt;bind_dev, NULL, false, true);</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+        if (run-&gt;sd[i] =3D=3D SOCKET_UNDEFINE=
D)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        {</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+            msg(D_LOW, &quo=
t;server-probe: no usable %s socket, not probing %s remotes&quot;,</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+                addr_family_=
name(families[i]), addr_family_name(families[i]));</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+            continue;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+        /* select() can report a datagram that is t=
hen dropped, e=2Eg=2E for a bad</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+         * checksum, so a blocking recvfrom() could wait past t=
he deadline=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
      set_nonblock(run-&gt;sd[i]);</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+#ifdef TARGET_ANDROID</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+        /* Keep the probes out of the tunnel=2E Done befor=
e the wave is timed,</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+         * as the call waits for the GUI=2E A local peer is not protected,=
 so</span><br><span style=3D"color: hsl(120, 100%, 40%);">+         * pass =
a non-local one=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+        for (int k =3D 0; k &lt; run-&gt;n_probes; k++)</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+            const struct sockaddr *sa =3D &amp;=
run-&gt;probes[k]=2Edest=2Eaddr=2Esa;</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+            if (probe_af_index(sa-&gt;sa_family) =3D=3D i=
 &amp;&amp; !addr_local(sa))</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+            {</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+                protect_fd_nonlocal(run-&gt;sd[i], sa);</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+                break;</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+            }</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+#endif</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+        opened++;</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 return opened;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+static void</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+probe_sockets_close(struct probe_run *run)</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    for (int i =3D 0; i &lt; PROBE_AF_COUNT;=
 i++)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+        if (run-&gt;sd[i] !=
=3D SOCKET_UNDEFINED)</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+        {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
    openvpn_close_socket(run-&gt;sd[i]);</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+            run-&gt;sd[i] =3D SOCKET_UNDEFINED;</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* Record a =
received datagram if it answers one of our probes, from the address</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+ * and port that probe went=
 to=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static voi=
d</span><br><span style=3D"color: hsl(120, 100%, 40%);">+probe_handle_reply=
(struct probe_run *run, const uint8_t *data, int len,</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+                   const struct openvpn_s=
ockaddr *from)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct buffer buf;<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    buf_set_read(&am=
p;buf, data, (size_t)len);</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    struct probe_reply reply;</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    if (!probe_reply_from_packet(&amp;buf, &amp;reply))</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+        return;</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    for (int k =3D 0; k &lt; run-&gt;n_probes; k++)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+        struct probe *p =3D &amp;run-&gt;probes[k];</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+        if (p-&gt;sent =
&amp;&amp; !p-&gt;answered &amp;&amp; probe_reply_answers(&amp;reply, from,=
 p-&gt;request_id, &amp;p-&gt;dest))</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+        {</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+            p-&gt;answered =3D true;</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+            p-&gt;reply =3D reply;</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+            run-&gt;pending--;</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+            if (!run-&gt;=
got_reply)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+         =
   {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+               =
 openvpn_gettimeofday(&amp;run-&gt;first_reply, NULL);</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+                run-&gt;got_reply =3D tr=
ue;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            }</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+            return;</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* Recei=
ve replies until deadline=2E With final, also return once no probe is</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+ * pending, or once the f=
irst reply arrives, as it moves the cut-off=2E */</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+static void</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+probe_receive_until(struct probe_run *run, const stru=
ct timeval *deadline, bool final)</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
const bool had_reply =3D run-&gt;got_reply;</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    while (!final || (run-&gt;pending &gt; 0 &amp;&=
amp; run-&gt;got_reply =3D=3D had_reply))</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+        struct timeval tnow, timeout;</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+        openvpn_gettimeofday(&amp;tnow, NULL);</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+        if (!probe_tv_=
before(&amp;tnow, deadline))</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+        {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
           return;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
       }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        tv_=
delta(&amp;timeout, &amp;tnow, deadline);</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+        fd_set readfds;</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+        FD_ZERO(&amp;readfds);</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+        socket_descriptor_t maxsd =3D 0;</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+        for (int i =3D 0; i &lt; PRO=
BE_AF_COUNT; i++)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
      {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            =
if (run-&gt;sd[i] !=3D SOCKET_UNDEFINED)</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+            {</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+                openvpn_fd_set(run-&gt;sd[i], &amp;readfds);=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+                if =
(run-&gt;sd[i] &gt; maxsd)</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+                {</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+                    maxsd =3D run-&gt;sd[i];</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+                }</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+            }</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+        }</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+        const int ready =3D openvpn_select(maxsd + 1, &amp;read=
fds, NULL, NULL, &amp;timeout);</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+        if (ready &lt; 0 &amp;&amp; openvpn_errno() =3D=3D EINT=
R)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        {</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+            continue; /* a =
signal we do not act on, e=2Eg=2E SIGUSR2 */</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+        if (ready &lt;=3D 0)</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+        {</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+            return; /* deadline reached, or error */</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+        for (int i =3D 0; i &lt; PROBE_AF_COUNT; i++)</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+            if (run-&gt;sd[i] =3D=
=3D SOCKET_UNDEFINED || !openvpn_fd_isset(run-&gt;sd[i], &amp;readfds))</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+            {</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+                continue;</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+            }</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+            /* A reply may ca=
rry TLVs we do not know yet and must skip, so take</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+             * up to a control channel packe=
t=2E One byte more tells a longer,</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+             * truncated datagram apart, which we cannot rea=
d and drop=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
         uint8_t data[TLS_CHANNEL_BUF_SIZE + 1];</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+            struct openvpn_sockaddr from;</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+            CLEAR(from);=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            socklen=
_t fromlen =3D sizeof(from);</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+            int len =3D (int)recvfrom(run-&gt;sd[i], (char *)data,=
 (int)sizeof(data), 0,</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+                                    (struct sockaddr *)&amp;from, &amp;f=
romlen);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+           =
 if (len &gt; 0 &amp;&amp; len &lt;=3D TLS_CHANNEL_BUF_SIZE)</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+            {</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+                probe_handle_reply(run, =
data, len, &amp;from);</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+            }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
     }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+/* Send one wave of probes PROBE_SPACING_MS apart, collecting re=
plies in the</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * gaps=
=2E Then wait for the first reply, up to the window, and listen on until</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+ * PROBE_CUTOFF_MS aft=
er it, or after the final probe if that came later=2E */</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+static void</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+probe_wave(struct probe_run *run, const struct=
 signal_info *sig)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    for (int k =3D =
0; k &lt; run-&gt;n_probes &amp;&amp; !sig-&gt;signal_received; k++)</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+        if (!probe_send(run, &amp;run-&g=
t;probes[k]))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
  {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            cont=
inue;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        struct timeval gap_end;</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+        probe_tv_add_ms(&amp;=
gap_end, &amp;run-&gt;last_send, PROBE_SPACING_MS);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        if (probe_tv_before(&amp;run-&gt;=
window_end, &amp;gap_end))</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+        {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
         gap_end =3D run-&gt;window_end;</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+        }</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+        probe_receive_until(run, &amp;gap_end, false);</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    /* Before a reply the deadline is the window&#39;s end; =
the first reply</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
 * shortens it, so compute it again then=2E */</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    while (run-&gt;pending &gt; 0 &amp;&amp; !si=
g-&gt;signal_received)</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        str=
uct timeval deadline =3D run-&gt;window_end;</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+        if (run-&gt;got_reply)</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+            const struct timeval *anchor =3D &amp=
;run-&gt;last_send;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
            if (probe_tv_before(anchor, &amp;run-&gt;first_reply))</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+            {</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+                anchor =3D &amp;ru=
n-&gt;first_reply;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
           }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
     probe_tv_add_ms(&amp;deadline, anchor, PROBE_CUTOFF_MS);</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+            if (probe_tv_before(&=
amp;run-&gt;window_end, &amp;deadline))</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+            {</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+                deadline =3D run-&gt;window_end;</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+            }</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+        const bool had_reply =3D run-&gt;got_rep=
ly;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        probe_re=
ceive_until(run, &amp;deadline, true);</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+        if (run-&gt;got_reply =3D=3D had_reply)</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+            break;</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+/* Permute the connection=
 list so entries appear in ranked order=2E */</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+static void</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+probe_apply_order(struct connection_list *l, const struct=
 probe_result *ranked,</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+                  struct gc_arena *gc)</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    struct connection_entry **reordered =3D gc_malloc(sizeof(*reordered=
) * (size_t)l-&gt;len, false, gc);</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    for (int i =3D 0; i &lt; l-&gt;len; i++)</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+        reordered[i] =3D l-&gt;array[ranked[i]=2E=
index];</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    memcpy(l-&gt;array, re=
ordered, sizeof(*l-&gt;array) * (size_t)l-&gt;len);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+voi=
d</span><br><span style=3D"color: hsl(120, 100%, 40%);">+client_probe_and_o=
rder_remotes(struct context *c)</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /*=
 Probe once per connection list, before its first connection attempt:</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+     * reconnects keep th=
e probed order, a reloaded config is probed again=2E</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+     * With --ip-remote-hint every entry =
connects to the same address, and with</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+     * --remote-random-hostname not to the one we would =
resolve=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    st=
ruct connection_list *l =3D c-&gt;options=2Econnection_list;</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    if (!c-&gt;options=2Eserver_pr=
obe || !l || l-&gt;probed || l-&gt;len &lt;=3D 1 || c-&gt;options=2Eip_remo=
te_hint</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        || (=
c-&gt;options=2Esockflags &amp; SF_HOST_RANDOMIZE))</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+        return;</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* The probe =
sockets are not bound to a local address yet, so a remote whose</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+     * connection socket is wou=
ld be probed from a different source=2E The probes</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+     * are not wrapped yet either, and must =
not go out in plaintext where the</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+     * connection is wrapped=2E */</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    for (int i =3D 0; i &lt; l-&gt;len; i++)</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+        const struct connection_ent=
ry *ce =3D l-&gt;array[i];</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+        if (!probe_eligible(ce))</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+        {</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+            continue;</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+        }</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+        if (ce-&gt;bind_local)</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+        {</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+            l-&gt;probed =3D true;</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+            msg(M_INFO, &quot;server-probe: %s:%s binds a=
 local address (--local, --lport, --bind,&quot;</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+                        &quot; or no --client/-=
-pull/--nobind); not probing, using configured order&quot;,</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+                ce-&gt;remote, ce-&=
gt;remote_port);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
         return;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
     }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        if (c=
e-&gt;tls_auth_file || ce-&gt;tls_crypt_file || ce-&gt;tls_crypt_v2_file)</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+            l-&gt;probed =3D tr=
ue;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            msg(=
M_INFO, &quot;server-probe: %s:%s uses --tls-auth, --tls-crypt or --tls-cry=
pt-v2;&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
                 &quot; not probing, using configured order&quot;,</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+                ce-&gt;remot=
e, ce-&gt;remote_port);</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+            return;</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+        }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    struct gc_arena gc =3D gc_new();</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct probe_run r=
un =3D { =2Esd =3D { SOCKET_UNDEFINED, SOCKET_UNDEFINED } };</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    run=2Eprobes =3D gc_malloc(siz=
eof(*run=2Eprobes) * (size_t)l-&gt;len, true, &amp;gc);</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    struct probe **probe_of =3D gc_mall=
oc(sizeof(*probe_of) * (size_t)l-&gt;len, true, &amp;gc);</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    struct probe_result *results =3D =
gc_malloc(sizeof(*results) * (size_t)l-&gt;len, true, &amp;gc);</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    /* Resolve every remote first, so only the add=
ress families in use get a</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+     * probe socket=2E ce-&gt;af honours a udp4/udp6 remote, as the =
connection does=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    bool need_af[PROBE_AF_COUNT] =3D { false, false };</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    int beyond =3D 0; /* entries not p=
robed, as the wave is full */</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    for (int i =3D 0; i &lt; l-&gt;len; i++)</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+        results[i]=2Eindex =3D i;</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+        const struct connection_entry *ce =3D l-&gt;array[i=
];</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        if (!prob=
e_eligible(ce) || c-&gt;sig-&gt;signal_received)</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+            continue;</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+        }</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+        /* with --preresolve the address is already in the cache=
 */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        const un=
signed int flags =3D GETADDR_RESOLVE | GETADDR_TRY_ONCE | GETADDR_DATAGRAM;=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        struct addr=
info *ai =3D NULL;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
       const bool cached =3D get_cached_dns_entry(c-&gt;c1=2Edns_cache, ce-=
&gt;remote, ce-&gt;remote_port,</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+                                                 ce-&gt;af, fla=
gs, &amp;ai)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
                     =3D=3D 0;</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+        if (!cached</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+            &amp;&amp; (openvpn_getaddrinfo(flags, ce-&gt;remote=
, ce-&gt;remote_port, 0, c-&gt;sig, ce-&gt;af, &amp;ai) !=3D 0</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+                || !ai))</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+            msg(D_LOW, &quot;server-p=
robe: %s:%s: could not resolve&quot;, ce-&gt;remote, ce-&gt;remote_port);</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+            continue;=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+        /* the first address,=
 as getaddrinfo() ordered them */</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+        if (ai-&gt;ai_family =3D=3D AF_INET || ai-&gt;ai_fami=
ly =3D=3D AF_INET6)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
        {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+          =
  probe_of[i] =3D probe_add(&amp;run, ai-&gt;ai_addr, (socklen_t)ai-&gt;ai_=
addrlen);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+          =
  need_af[probe_af_index(ai-&gt;ai_family)] |=3D probe_of[i] !=3D NULL;</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+            beyond +=3D=
 probe_of[i] =3D=3D NULL;</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+        }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
    if (!cached)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
     {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            f=
reeaddrinfo(ai);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
     }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    /* All probes carry the same session id an=
d timestamp, taken after</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+     * resolution so a slow resolver cannot make it stale; only the re=
quest_id</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     * diff=
ers=2E We never continue a handshake from a reply, so ask for a probe</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+     * only: the server t=
hen answers connect_lifetime 0, and it does not mean</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+     * the connection is refused=2E */</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    update_time();</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    session_id_random(&=
amp;run=2Eclient_sid);</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    run=2Ereq =3D (struct probe_request){ =2Etimestamp =3D (uint64_t)now=
,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+                  =
                    =2Eflags =3D PROBE_REQUEST_FLAG_PROBE_ONLY };</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    if (c-&gt;sig-&gt;signal_received)</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        gc_free(&amp;gc);</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+        return; /* probe again afte=
r the restart */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (probe_soc=
kets_open(&amp;run, need_af, &amp;c-&gt;options) =3D=3D 0)</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+        l-&gt;probed =3D true;</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+        msg(M_INFO, &quot;server-probe:=
 nothing to probe; using configured order&quot;);</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+        gc_free(&amp;gc);</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+        return;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    struct timeval start;</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    openvpn_gettimeofday(&amp;start, NULL);</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    probe_tv_add_ms(&amp;run=2Ewindow_end, &=
amp;start, PROBE_WINDOW_MS);</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    const =
bool timer_raised =3D probe_timer_resolution_begin();</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    probe_wave(&amp;run, c-&gt;sig);</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    probe_timer_resoluti=
on_end(timer_raised);</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    probe_sockets_close(&amp;run);</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    if (c-&gt;sig-&gt;signal_received)</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+        gc_free(&amp;gc);</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+        return; /* probe again after the restar=
t */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    l-&gt;probed =3D true;</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    /* Credit each entry with its probe&#=
39;s outcome and log it, while results[i]</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+     * still maps to array[i]=2E */</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    int probed =3D 0, responded =3D 0=
, unprobed =3D 0;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  for (int i =3D 0; i &lt; l-&gt;len; i++)</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+        const struct connection_entry *ce =3D l-&gt;array[i];</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+        const struct pro=
be *p =3D probe_of[i];</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+        if (!p)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
       {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+           =
 continue;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        }=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        if (!p-&gt;=
sent)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        {</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+            unprobed++;<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+            continue=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+        probed++;</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+        if (p-&gt;answered)</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+            results[i]=2Erespond=
ed =3D true;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
     results[i]=2Ereply =3D p-&gt;reply;</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+            responded++;</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+            msg(D_LOW, &quot;server-probe: %s:%s =
answered (priority %d, weight %d)&quot;, ce-&gt;remote,</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+                ce-&gt;remote_port, p-&=
gt;reply=2Epriority, p-&gt;reply=2Eweight);</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+        }</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+        else</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+        {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
         msg(D_LOW, &quot;server-probe: %s:%s did not answer&quot;, ce-&gt;=
remote, ce-&gt;remote_port);</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+        }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (unprobe=
d || beyond)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+        msg(D_LOW, &q=
uot;server-probe: %d remote(s) not probed (no usable socket, or beyond %d p=
robes)&quot;,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
      unprobed + beyond, PROBE_WAVE_MAX);</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* Rank=
 best-first and reorder the connection list accordingly=2E Without a</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+     * round-trip time eve=
ry responder is a candidate, so the margin is moot=2E */</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    probe_rank_results(results, l-&gt;=
len, -1, get_random);</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    probe_apply_order(l, results, &amp;gc);</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    msg(M_INFO, &quot;server-probe: %d of %d probed remote(s) answer=
ed; %s&quot;, responded, probed,</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+        responded ? &quot;connecting best-first&quot; : &quot;=
keeping the configured order&quot;);</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    for (int i =3D 0; i &lt; l-&gt;len; i++)</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+        msg(D_LOW, &quot;server-probe:   %d=2E =
%s:%s&quot;, i + 1, l-&gt;array[i]-&gt;remote,</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+            l-&gt;array[i]-&gt;remote_port);</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    gc_free(&amp;gc);</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+}</span><br><span>diff --git a/src/openvpn/probe_clien=
t=2Eh b/src/openvpn/probe_client=2Eh</span><br><span>new file mode 100644</=
span><br><span>index 0000000=2E=2Ec2c40f6</span><br><span>--- /dev/null</sp=
an><br><span>+++ b/src/openvpn/probe_client=2Eh</span><br><span>@@ -0,0 +1,=
44 @@</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/*</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+ *  OpenVPN -- An application t=
o securely tunnel IP networks</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+ *             over a single TCP/UDP port, with support for SSL/T=
LS-based</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *         =
    session authentication and key exchange,</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+ *             packet encryption, packet authentic=
ation, and</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *       =
      packet compression=2E</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+ *</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  Copyr=
ight (C) 2002-2026 OpenVPN Inc &lt;sales@openvpn=2Enet&gt;</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+ *  This program is free software; you can redistribu=
te it and/or modify</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
 *  it under the terms of the GNU General Public License version 2</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+ *  as published by the Free=
 Software Foundation=2E</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+ *</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  This prog=
ram is distributed in the hope that it will be useful,</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+ *  but WITHOUT ANY WARRANTY; without ev=
en the implied warranty of</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+ *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE=2E  See the<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  GNU General Publ=
ic License for more details=2E</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+ *</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  Yo=
u should have received a copy of the GNU General Public License along</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  with this program; if=
 not, see &lt;https://www=2Egnu=2Eorg/licenses/&gt;=2E</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+ */</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
/**</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * @file</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+ * Client-side server-probe=
 phase: before connecting, optionally probe the</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+ * configured UDP remotes with a P_CONTROL_V2 p=
robe request and order them</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+ * best-first, so the connection loop tries the most suitable serve=
r first=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ */</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+#ifndef PROBE_CLIENT_H</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+#define PROBE_CLIENT_H</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+struct context;</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/**</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * Probe the configur=
ed UDP remotes and reorder the connection list best-first=2E</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+ * Does nothing unless --server-probe is enabled=2E=
 On any failure (or if no</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+ * server answers), the configured remote order is left unchanged and=
 the</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * normal conne=
ction sequence proceeds=2E</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+ */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+void clie=
nt_probe_and_order_remotes(struct context *c);</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+#endif /* PROBE_CLIENT_H */</span><br><span>diff --git a/src/openvp=
n/socket=2Ec b/src/openvpn/socket=2Ec</span><br><span>index 27b4236=2E=2Ee9=
f129f 100644</span><br><span>--- a/src/openvpn/socket=2Ec</span><br><span>+=
++ b/src/openvpn/socket=2Ec</span><br><span>@@ -374,7 +374,7 @@</span><br><=
span> }</span><br><span> </span><br><span> #ifdef TARGET_ANDROID</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-static void</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+void</span><br><span> protect_fd_nonloca=
l(int fd, const struct sockaddr *addr)</span><br><span> {</span><br><span> =
    if (!management)</span><br><span>diff --git a/src/openvpn/socket=2Eh b/=
src/openvpn/socket=2Eh</span><br><span>index cc9519b=2E=2E75f8191 100644</s=
pan><br><span>--- a/src/openvpn/socket=2Eh</span><br><span>+++ b/src/openvp=
n/socket=2Eh</span><br><span>@@ -373,6 +373,12 @@</span><br><span> void sd_=
close(socket_descriptor_t *sd);</span><br><span> #endif</span><br><span> </=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+#ifdef TARGET_ANDROID=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* Hand fd to the V=
PNService API to keep it out of the tunnel; a no-op for a</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+ * local addr=2E */</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+void protect_fd_nonlocal(int fd, cons=
t struct sockaddr *addr);</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+#endif</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span>=
<br><span> void bad_address_length(int actual, int expected);</span><br><sp=
an> </span><br><span> /* IPV4_INVALID_ADDR: returned by link_socket_current=
_remote()</span><br><span>diff --git a/src/openvpn/ssl_pkt=2Ec b/src/openvp=
n/ssl_pkt=2Ec</span><br><span>index 80e365e=2E=2E1c29849 100644</span><br><=
span>--- a/src/openvpn/ssl_pkt=2Ec</span><br><span>+++ b/src/openvpn/ssl_pk=
t=2Ec</span><br><span>@@ -34,6 +34,7 @@</span><br><span> #include &quot;sip=
hash=2Eh&quot;</span><br><span> #include &quot;tls_crypt=2Eh&quot;</span><b=
r><span> #include &quot;control_msg=2Eh&quot;</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+#include &quot;probe=2Eh&quot;</span><br><span> <=
/span><br><span> /*</span><br><span>  * Dependent on hmac size, opcode size=
, and session_id size=2E</span><br><span>@@ -478,6 +479,14 @@</span><br><sp=
an>     return buf;</span><br><span> }</span><br><span> </span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+bool</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+probe_reply_from_packet(struct buffer *packet, struct=
 probe_reply *reply)</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* [opcode | =
key_id] [server session id] [TLVs] */</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    return BLEN(packet) &gt;=3D 1 + (int)SID_SIZE &amp;&a=
mp; (*BPTR(packet) &gt;&gt; P_OPCODE_SHIFT) =3D=3D P_CONTROL_V2</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+           &amp;&amp; buf_advan=
ce(packet, 1 + SID_SIZE) &amp;&amp; probe_reply_find(packet, reply);</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+</span><br><span> struct session_id</span><b=
r><span> calculate_session_id_hmac(struct session_id client_sid, const stru=
ct openvpn_sockaddr *from,</span><br><span>                           const=
 uint8_t *key, int handwindow, int offset)</span><br><span>diff --git a/src=
/openvpn/ssl_pkt=2Eh b/src/openvpn/ssl_pkt=2Eh</span><br><span>index d59736=
91=2E=2E6965def 100644</span><br><span>--- a/src/openvpn/ssl_pkt=2Eh</span>=
<br><span>+++ b/src/openvpn/ssl_pkt=2Eh</span><br><span>@@ -277,6 +277,19 @=
@</span><br><span>                                              const struc=
t session_id *own_sid,</span><br><span>                                    =
          const struct buffer *payload);</span><br><span> </span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+struct probe_reply;</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+/**</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+ * Read the probe reply from a received datagram: a P_CONTROL_V2 packet=
 holding</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * one=2E W=
hich probe it answers, by request_id and source address and port, is</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+ * for the caller to check=
=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+ * @param packet   the datagram; =
consumed as it is read</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+ * @param reply    filled with the probe reply on success</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+ * @return true if the datagram is=
 a well-formed probe reply</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+ */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+bool prob=
e_reply_from_packet(struct buffer *packet, struct probe_reply *reply);</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span> </span=
><br><span> /**</span><br><span>  * Extracts a control channel message from=
 buf and adjusts the size of</span><br><span>diff --git a/tests/unit_tests/=
openvpn/test_pkt=2Ec b/tests/unit_tests/openvpn/test_pkt=2Ec</span><br><spa=
n>index 2d95065=2E=2Ebda992a 100644</span><br><span>--- a/tests/unit_tests/=
openvpn/test_pkt=2Ec</span><br><span>+++ b/tests/unit_tests/openvpn/test_pk=
t=2Ec</span><br><span>@@ -898,6 +898,51 @@</span><br><span>     free_tas(&a=
mp;tas_server);</span><br><span> }</span><br><span> </span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+/* A reply packet as a server sends it: [=
opcode | key_id] [session id] [reply TLV]=2E */</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+static struct buffer</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+reply_packet(uint8_t opcode, uint64_t request_=
id, struct gc_arena *gc)</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct bu=
ffer buf =3D alloc_buf_gc(128, gc);</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    const struct session_id sid =3D { { 1, 2, 3, 4, 5, 6, 7=
, 8 } };</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    const s=
truct probe_reply reply =3D { =2Erequest_id =3D request_id, =2Epriority =3D=
 3 };</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_tru=
e(buf_write_u8(&amp;buf, (uint8_t)(opcode &lt;&lt; P_OPCODE_SHIFT)));</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_true(session_i=
d_write(&amp;sid, &amp;buf));</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    assert_true(probe_reply_write(&amp;buf, &amp;reply));</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    return buf;</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+/* A reply packet is read with its request_id and values=2E */</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+static void</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+test_probe_reply_from_packet(void=
 **ut_state)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct gc_arena gc =
=3D gc_new();</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    st=
ruct probe_reply out =3D { 0 };</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    str=
uct buffer buf =3D reply_packet(P_CONTROL_V2, 1003, &amp;gc);</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    assert_true(probe_reply_from_=
packet(&amp;buf, &amp;out));</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    assert_true(out=2Erequest_id =3D=3D 1003);</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(out=2Epriority, 3)=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    gc_free(&amp;gc);</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+/* Another opcode, or a packet too short for a session id, is no probe r=
eply=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static vo=
id</span><br><span style=3D"color: hsl(120, 100%, 40%);">+test_probe_reply_=
from_packet_rejects(void **ut_state)</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   struct gc_arena gc =3D gc_new();</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    struct probe_reply out =3D { 0 };</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    struct buffer buf =3D reply_packet(P_CONTROL_V1, 1000, &=
amp;gc);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_=
false(probe_reply_from_packet(&amp;buf, &amp;out));</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    buf =3D reply_packet(P_CONTROL_V2, 1000, &amp;gc);</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    buf=2Elen =3D (int)SI=
D_SIZE; /* opcode and all but one session id byte */</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    assert_false(probe_reply_from_packet(=
&amp;buf, &amp;out));</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    gc_free(&amp;=
gc);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+</span><br><span> static void</sp=
an><br><span> test_extract_control_message(void **ut_state)</span><br><span=
> {</span><br><span>@@ -953,6 +998,8 @@</span><br><span>         cmocka_uni=
t_test(test_control_v2_standalone_plain),</span><br><span>         cmocka_u=
nit_test(test_control_v2_standalone_tls_auth),</span><br><span>         cmo=
cka_unit_test(test_control_v2_standalone_tls_crypt),</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        cmocka_unit_test(test_probe_reply=
_from_packet),</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
   cmocka_unit_test(test_probe_reply_from_packet_rejects),</span><br><span>=
         cmocka_unit_test(test_extract_control_message),</span><br><span>  =
       cmocka_unit_test(test_tlv_write_u16_wire_format),</span><br><span>  =
       cmocka_unit_test(test_tlv_header_roundtrip),</span><br><span>@@ -987=
,6 +1034,8 @@</span><br><span>         cmocka_unit_test(test_probe_reply_fi=
nd_rejects_unknown_mandatory),</span><br><span>         cmocka_unit_test(te=
st_probe_reply_find_missing),</span><br><span>         cmocka_unit_test(tes=
t_probe_reply_find_request_tlv),</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+        cmocka_unit_test(test_probe_reply_answers),</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+        cmocka_unit_test(test_=
probe_reply_answers_v6),</span><br><span>         cmocka_unit_test(test_ran=
k_responder_before_nonresponder),</span><br><span>         cmocka_unit_test=
(test_rank_by_priority),</span><br><span>         cmocka_unit_test(test_ran=
k_candidate_band),</span><br><span>diff --git a/tests/unit_tests/openvpn/te=
st_probe=2Ec b/tests/unit_tests/openvpn/test_probe=2Ec</span><br><span>inde=
x 594132a=2E=2Ee0429f4 100644</span><br><span>--- a/tests/unit_tests/openvp=
n/test_probe=2Ec</span><br><span>+++ b/tests/unit_tests/openvpn/test_probe=
=2Ec</span><br><span>@@ -32,6 +32,7 @@</span><br><span> #include &lt;cmocka=
=2Eh&gt;</span><br><span> </span><br><span> #include &quot;control_msg=2Eh&=
quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#include &quot=
;socket_util=2Eh&quot;</span><br><span> #include &quot;probe=2Eh&quot;</spa=
n><br><span> #include &quot;test_common=2Eh&quot;</span><br><span> #include=
 &quot;test_probe=2Eh&quot;</span><br><span>@@ -719,6 +720,66 @@</span><br>=
<span>     assert_int_equal(r[2]=2Eindex, 1);</span><br><span> }</span><br>=
<span> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+static struc=
t openvpn_sockaddr</span><br><span style=3D"color: hsl(120, 100%, 40%);">+s=
ockaddr_v4(const char *ip, uint16_t port)</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    struct openvpn_sockaddr a;</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    CLEAR(a);</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    a=2Eaddr=2Ein4=2Esin_family =3D AF_INET;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    a=2Eaddr=2Ein4=2Esin_port =3D htons(p=
ort);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int=
_equal(inet_pton(AF_INET, ip, &amp;a=2Eaddr=2Ein4=2Esin_addr), 1);</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    return a;</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+static struct openvpn_sockaddr</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+sockaddr_v6(const char *ip, uint16_t port)</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    struct openvpn_sockaddr a;</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    CLEAR(a);</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    a=2Eaddr=2Ein6=2Esin6_family =3D AF_INET6;</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    a=2Eaddr=2Ein6=2Esi=
n6_port =3D htons(port);</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    assert_int_equal(inet_pton(AF_INET6, ip, &amp;a=2Eaddr=2Ein6=2Esin=
6_addr), 1);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    ret=
urn a;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+/* A reply counts only with the probe&#39;s reques=
t_id, from the address and port</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+ * the probe went to=2E */</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+void</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+test_probe_reply_answers(void **state)</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    const struct probe_reply reply =3D { =2Erequest_id =3D 0x112233445=
5667788 };</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    const=
 struct openvpn_sockaddr dest =3D sockaddr_v4(&quot;192=2E0=2E2=2E1&quot;, =
1194);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    struct openvpn_sockaddr from=
 =3D dest;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    asser=
t_true(probe_reply_answers(&amp;reply, &amp;from, 0x1122334455667788, &amp;=
dest));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_f=
alse(probe_reply_answers(&amp;reply, &amp;from, 0x1122334455667789, &amp;de=
st));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    from =3D sockaddr_v4(&quot;19=
2=2E0=2E2=2E1&quot;, 1195);</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    assert_false(probe_reply_answers(&amp;reply, &amp;from, 0x11223=
34455667788, &amp;dest));</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    from =3D =
sockaddr_v4(&quot;192=2E0=2E2=2E2&quot;, 1194);</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    assert_false(probe_reply_answers(&amp;reply=
, &amp;from, 0x1122334455667788, &amp;dest));</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    from =3D sockaddr_v6(&quot;::ffff:192=2E0=2E2=2E1&quot;, 1194);<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_false(pro=
be_reply_answers(&amp;reply, &amp;from, 0x1122334455667788, &amp;dest));</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+void</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+test_probe_reply_answers_v6(void **state)</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    const struct probe_reply reply =3D { =2Erequest_id =3D 42 };</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    const struct openvpn_=
sockaddr dest =3D sockaddr_v6(&quot;2001:db8::1&quot;, 1194);</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    struct openvpn_sockaddr from =3D sockaddr_v6(&qu=
ot;2001:db8::1&quot;, 1194);</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    assert_true(probe_reply_answers(&amp;reply, &amp;from, 42, &am=
p;dest));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    from =3D sockaddr_v6(&quo=
t;2001:db8::2&quot;, 1194);</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    assert_false(probe_reply_answers(&amp;reply, &amp;from, 42, &am=
p;dest));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    from =3D sockaddr_v6(&quo=
t;2001:db8::1&quot;, 1195);</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    assert_false(probe_reply_answers(&amp;reply, &amp;from, 42, &am=
p;dest));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span> /* Respond=
ers rank ahead of non-responders regardless of index order=2E */</span><br>=
<span> void</span><br><span> test_rank_responder_before_nonresponder(void *=
*state)</span><br><span>diff --git a/tests/unit_tests/openvpn/test_probe=2E=
h b/tests/unit_tests/openvpn/test_probe=2Eh</span><br><span>index 8859ede=
=2E=2E8558dc6 100644</span><br><span>--- a/tests/unit_tests/openvpn/test_pr=
obe=2Eh</span><br><span>+++ b/tests/unit_tests/openvpn/test_probe=2Eh</span=
><br><span>@@ -78,6 +78,10 @@</span><br><span> </span><br><span> void test_=
probe_reply_find_request_tlv(void **state);</span><br><span> </span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+void test_probe_reply_answers(voi=
d **state);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+void test_probe_reply_answe=
rs_v6(void **state);</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+</span><br><span> void test_rank_responder_before_nonresponder(void **stat=
e);</span><br><span> </span><br><span> void test_rank_by_priority(void **st=
ate);</span><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/1747?usp=3Demail">change 1747</a>=2E To unsubscribe, or =
for help writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2E=
net/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"htt=
p://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=
=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://=
gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747?usp=3Demail"/><meta itemprop=3D"nam=
e" content=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerr=
it-MessageType: newpatchset </div>
<div style=3D"display:none"> Gerrit-Proj=
ect: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master </di=
v>
<div style=3D"display:none"> Gerrit-Change-Id: I5a7e9e13b9f9548b7ff717da=
ae2b4a9cde3c06f2 </div>
<div style=3D"display:none"> Gerrit-Change-Number: =
1747 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 41 </div>
<div st=
yle=3D"display:none"> Gerrit-Owner: Lev Stipakov &lt;lstipakov@gmail=2Ecom&=
gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;a=
rne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Re=
viewer: Ralf Lici &lt;ralf@mandelbit=2Ecom&gt; </div>
<div style=3D"display=
:none"> Gerrit-Reviewer: Steffan Karger &lt;steffan@karger=2Eme&gt; </div>
=
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lis=
ts=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Atten=
tion: Ralf Lici &lt;ralf@mandelbit=2Ecom&gt; </div>
<div style=3D"display:n=
one"> Gerrit-Attention: Steffan Karger &lt;steffan@karger=2Eme&gt; </div>
<=
div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn=
@rfc2549=2Eorg&gt; </div>

</body></html>
--PN9MPcVfoa4=--


--===============8247071947176381935==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============8247071947176381935==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============8247071947176381935==--

