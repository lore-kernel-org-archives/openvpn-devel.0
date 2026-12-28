Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45DB3606A683
	for <openvpn-devel@archiver.kernel.org>; Mon, 28 Dec 2026 19:51:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=bOCZxzJJ;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Z1fmQsma;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=YtIE8if0;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=CQoK5Pq4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3rfjgzJcf9Mp8hNunIwGUnZ8KBsB0PB1isFExX9EVio=; b=bOCZxzJJvZuNd28pCtAgHDFIAS
	2NpyRNWRipLHGzJR8YB5WT2tPY0qs66SWSH6KTo0iviXqNqE9uy24XuHGly6D4XmPZGqAYL/Zv3uW
	M1oa7t2Rn8lBrYzi056awjSh9HcZQB0GHiRucoIIEZpSFU/4i+Q6uHA77C6ltadpCZJQ=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xiGkx-000000001Su-11EQ;
	Mon, 28 Dec 2026 19:51:43 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xiGkv-000000001Sl-29FT
 for openvpn-devel@lists.sourceforge.net;
 Mon, 28 Dec 2026 19:51:41 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=WiIbGwU8H9Dv1MS+RrW9U4KAIztiU7a62GYzzcm1bhc=; b=Z1fmQsmaAJbNOF30RynDOadjIm
 yu6JV+Ns/mpxbKaTcvwEvzuiYkoJoklnNS3Hv13G6LQFbCHwbRThEK3mGZiqiJOHdy/rVZi9EyXXI
 oHJJfjcEBR3waT3wvnYXL04DZk7vfbqX7i+BUdWluuocOa44fWHZZaUdiBzvfCDq0ch4=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=WiIbGwU8H9Dv1MS+RrW9U4KAIztiU7a62GYzzcm1bhc=; b=YtIE8if05/3XmSqbVjiu0iGXac
 WqtgjZouRDnvkcd8OGOr2OtUIz+J7d9tqHchaq8Y54nBLDRRdQ6BRs4kMOiVcGzo1WauiF07VVDhr
 GLthI8rcDeyRGyV/4ecx/EF44o87l722/5P0QRVrhHYNqpJCAQCvuaZN/Wems9wMLEZk=;
Received: from mail-wr1-f47.google.com ([209.85.221.47])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xiGkp-000000002oF-2giU for openvpn-devel@lists.sourceforge.net;
 Mon, 28 Dec 2026 19:51:41 +0000
Received: by mail-wr1-f47.google.com with SMTP id
 ffacd0b85a97d-4f157907a7dso1474189f8f.2
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 28 Dec 2026 11:51:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798487489; x=1799092289; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=WiIbGwU8H9Dv1MS+RrW9U4KAIztiU7a62GYzzcm1bhc=;
 b=CQoK5Pq4byfUwIodGNcmEnHk5yvie3s4K0P02qgqwFduoUIYyCDtMmyLCv9Pm8DYyP
 Uwo20u+YnyAfpNvBLoDErHv6JMnPm2JpbuuMqk5bAnGwzNIi6Dzxmi5vT7Wz8bZPPei0
 Hqh4In79JsJWdDIk1GhR3cMH67iAR5nY106WZn7nX/zRaBATvTv1o1Q21RnBi85iwIrK
 Gtjb1O44GUhzgJ+HcuoQ5cBBMR5LN8PblYUp/bGvzeaf1SAh8/vcOgidFrq9CWcSQ+EO
 yEwesJHDFZOs6pmxfeXsVkD2xgOdGlzbtPSAdd7ENtraA5mG3jbYeO6T+bmCu4A2926r
 9Ahw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798487489; x=1799092289;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=WiIbGwU8H9Dv1MS+RrW9U4KAIztiU7a62GYzzcm1bhc=;
 b=xKMGhRtpGM4+3HWcOf/4jjk+eAHJt7dvWNp2wcr0DJC/TIbK63k5SaKrD0Q4lnjVZt
 I0vLCDp799COI0vjscLA/FpQt6WT9/o4R3PucQBe/s/x32IJBOYXRcBLDgOYT8N3crOs
 sdZntk4xASar7W/edVOGNLsPT77FbnYKk0nVSkYocknDWol71JHStbDG/JmM4bPfZ9Kf
 CRbdb7XJaVFrOIK/8mRBM2YmJjTiGPPUxxgQEi6Qd/dRnjjSeXjK4mdXurArKIzDYa+l
 Yo/D2jVSEnCn106eNRjhOkC0F/85LmtC+Fqt6c3W58rh9DLX+ydj8YES5aHlwaXeokzv
 bOYA==
X-Forwarded-Encrypted: i=1;
 AL+hErHywoCzV6qXJJtTJ7atfA/40U4xOzt+v5K1xbNCp3eVbNKWkrlCioeBmfGMujOwEenrZGZcBOKyzbnN+7v1@lists.sourceforge.net
X-Gm-Message-State: AB4q+uEx/Ah/B+FzbX3gbdn65SSEOHGPRPD7H+NlAkp8lWi6tVh+kR7/
 VzDJF8y8x0QsVVZk8g0wtsTRBuJlwM0J/Yn5pbYuBqbol4uGcD35BxYEiJgczPeoO5V49UZJv0L
 xYyyE/SS5s1pP6HoYNhe6Typxm24IzCrW0as8BGXz8nF8vnkItPiUmhbsIXcVCCrAgz7D3yEgYz
 0kknqEQg==
X-Gm-Gg: AZFdTZfZFXjdcWYWQvqEPzWKUZ7yeGWevHSkFzLdDnK0hMrT9Nmn84mcIwM2vTffltS
 eGQYhLDCOVwqoE7JYiDuz8iAsAC1+yPDJOPIn6uDWL3M2Y5iZUW+D+pnMr3WsAGraRRb3/XDLWC
 MRYLERJhMsLdJO8cOCeEYU81aotbg/Wxp2cXASuP6tVCBSKE5F7Pce8UMp3WBQ+DjY2c3zovKn+
 Fm5d8yd+LolEUbXLiMxbk0prnb/+ZKnhEIcYfHx4n7aqH379sGZcUAmmTcdlHATmEy7r01LPzOv
 gWNd9yIu0upMbHaVmpGFVlhLcqqEi6RuBlgYkP9pOmUPALTPj7YxLgMQo4KLtc+BnpZfJtSsni8
 oDk/92z2wWdUncAH7GxBI1xU7ETAuqN+YgaR3pocYVNeiCJsTJjPpjFxxzkQZFg3ekVEZZgY1SY
 4d9dE+3wQISll+9+GMZyl44FksDX4Y0gqLE0mb2o4RSS0T6ha9MLsyOAymBy0dcPE9Z0IDJLaHO
 gJbP3yicZyou9vwQb+0oT1Aen07QTEtUD0wwLhEnngrN03lw66Qg6L+Ccu0A7FEFYXKvCNeBBDG
 LwK8p6/uxdWOxccvKZXEKYxX8Yf1jFOMuucwvHkxlWrP8haVF50yvVQZ/CiYjszIm9M1rqK2QBs
 TV7YT/zG/Xq8DGsvi/Z4OUhKqulnm2GQnRi3EiT9KMpZMZohjNvhMX+ayEHFx/QuCoIISPr6z6n
 6X0iT/JTmD2Qolci2L6c6MXlswydlSjiWZ5snFWhU=
X-Received: by 2002:a05:6000:420a:b0:4f1:3de3:37ee with SMTP id
 ffacd0b85a97d-4f13de33800mr25252342f8f.47.1798487488289; 
 Mon, 28 Dec 2026 11:51:28 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef44748f1dsm57265248f8f.21.2026.12.28.11.51.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Dec 2026 11:51:27 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 28 Dec 2026 19:51:27 +0000
To: Lev Stipakov <lstipakov@gmail.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: merged
X-Gerrit-PatchSet: 45
X-Gerrit-Change-Id: I5a7e9e13b9f9548b7ff717daae2b4a9cde3c06f2
X-Gerrit-Change-Number: 1747
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/1747?usp=email>
X-Gerrit-Commit: 0271d43bac8ddcac9a3fdf0c58350122250bdbcb
In-Reply-To: <gerrit.1782719911000.I5a7e9e13b9f9548b7ff717daae2b4a9cde3c06f2@gerrit.openvpn.net>
References: <gerrit.1782719911000.I5a7e9e13b9f9548b7ff717daae2b4a9cde3c06f2@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzgyNzE5OTExMDAwLkk1YTdlOWUxM2I5Zjk1NDhiN2ZmNzE3ZGFhZTJiNGE5Y2RlM2MwNmYyQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <45f4042905f6ac078fe9619aabb5377b7cc7cb9b-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xiGkp-000000002oF-2giU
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
From: "Gert Doering \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: gert@greenie.muc.de, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, ralf@mandelbit.com, steffan@karger.me,
 lstipakov@gmail.com
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============3403778164588194670=="
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,
	SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3403778164588194670==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="jVxoF0www3Q="; charset=UTF-8

--jVxoF0www3Q=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has submitted this change=2E ( https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/1747?usp=3Demail )

Change subject: probe: Add --server-probe t=
o order client remotes by probe
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E

probe: Add --server-probe to order client remotes by pr=
obe

With --server-probe, a client sends a probe request to its UDP remotes=

before the first connection and reorders the connection list by the
replie=
s, so the best server is tried first=2E Off by default=2E

The probe phase =
lives in probe_client=2Ec behind one call from init=2Ec=2E
Each remote is p=
robed at its first resolved address, from one UDP socket
per address family=
 with the connection socket's options (--bind-dev,
--mark, socket flags, bu=
ffer sizes)=2E Entries that resolve to the same
address and port share one =
probe and its reply=2E

A reply is accepted only from the probed address an=
d port, and only if
it echoes that probe's request_id, which is random per =
probe=2E The probes
set probe_only, as the client never continues a handsha=
ke from a reply=2E

probe_reply_from_packet() goes into ssl_pkt=2Ec with th=
e other packet
framing, and the reply checks into probe_reply_answers() in =
probe=2Ec, so
both can be unit tested=2E

--server-probe is rejected with -=
-tls-server=2E Probing is skipped while
any UDP remote uses --tls-auth, --t=
ls-crypt or --tls-crypt-v2, until the
probes are wrapped, and with --ip-rem=
ote-hint or --remote-random-hostname=2E

One wave carries at most 32 probes=
, 5 ms apart=2E We wait for the first
reply, then listen until 50 ms after =
it, or after the last probe if that
was sent later=2E The whole run never t=
akes more than half a second=2E On
Windows the run asks for a 1 ms timer re=
solution, as the default ~15=2E6 ms
tick is coarser than both intervals; CM=
ake now links winmm for that, as
autotools already did=2E

A connection lis=
t is probed once, also when no server answered:
reconnects and SIGUSR1 keep=
 the probed order, a SIGHUP probes the
reloaded list again=2E

Small helper=
s: openvpn_fd_isset() in fdmisc=2Eh, the counterpart of
openvpn_fd_set() wi=
thout a sign conversion, and protect_fd_nonlocal() is
exported so the probe=
 sockets on Android stay out of the tunnel=2E

probe=2Ec now sees the globa=
l now through socket_util=2Eh, so the arguments
of that name become now_sec=
s=2E

Left for follow-ups: binding the probe sockets like a locally bound
c=
onnection socket (until then probing is skipped if any remote binds),
round=
-trip time and the latency margin, control-channel wrapping, a
second wave =
for remotes beyond the first, and continuing the handshake
from the CONTROL=
_V2 replies without HARD_RESETs=2E

Change-Id: I5a7e9e13b9f9548b7ff717daae2=
b4a9cde3c06f2
Signed-off-by: Lev Stipakov <lev@openvpn=2Enet>
Acked-by: Ste=
ffan Karger <steffan@karger=2Eme>
Gerrit URL: https://gerrit=2Eopenvpn=2Ene=
t/c/openvpn/+/1747
Message-Id: <20261223122941=2E6316-1-gert@greenie=2Emuc=
=2Ede>
URL: https://www=2Email-archive=2Ecom/openvpn-devel@lists=2Esourcefo=
rge=2Enet/msg42900=2Ehtml
Signed-off-by: Gert Doering <gert@greenie=2Emuc=
=2Ede>
---
M CMakeLists=2Etxt
M doc/man-sections/client-options=2Erst
M src=
/openvpn/Makefile=2Eam
M src/openvpn/fdmisc=2Eh
M src/openvpn/init=2Ec
M sr=
c/openvpn/options=2Ec
M src/openvpn/options=2Eh
M src/openvpn/probe=2Ec
M s=
rc/openvpn/probe=2Eh
A src/openvpn/probe_client=2Ec
A src/openvpn/probe_cli=
ent=2Eh
M src/openvpn/socket=2Ec
M src/openvpn/socket=2Eh
M src/openvpn/ssl=
_pkt=2Ec
M src/openvpn/ssl_pkt=2Eh
M tests/unit_tests/openvpn/test_pkt=2Ec
=
M tests/unit_tests/openvpn/test_probe=2Ec
M tests/unit_tests/openvpn/test_p=
robe=2Eh
18 files changed, 930 insertions(+), 25 deletions(-)




diff --gi=
t a/CMakeLists=2Etxt b/CMakeLists=2Etxt
index 97aa81b=2E=2E81d100c 100644
-=
-- a/CMakeLists=2Etxt
+++ b/CMakeLists=2Etxt
@@ -358,7 +358,8 @@
         i=
f (WIN32)
             target_link_libraries(${target} PUBLIC
             =
    ws2_32=2Elib crypt32=2Elib fwpuclnt=2Elib iphlpapi=2Elib
-             =
   wininet=2Elib setupapi=2Elib rpcrt4=2Elib wtsapi32=2Elib ncrypt=2Elib bc=
rypt=2Elib)
+                wininet=2Elib setupapi=2Elib rpcrt4=2Elib wtsa=
pi32=2Elib ncrypt=2Elib bcrypt=2Elib
+                winmm=2Elib)
        =
 endif ()
 
     endif ()
@@ -581,6 +582,8 @@
     src/openvpn/pool=2Eh
   =
  src/openvpn/probe=2Ec
     src/openvpn/probe=2Eh
+    src/openvpn/probe_c=
lient=2Ec
+    src/openvpn/probe_client=2Eh
     src/openvpn/proto=2Ec
    =
 src/openvpn/proto=2Eh
     src/openvpn/proxy=2Ec
diff --git a/doc/man-sect=
ions/client-options=2Erst b/doc/man-sections/client-options=2Erst
index 163=
09f9=2E=2E4960308 100644
--- a/doc/man-sections/client-options=2Erst
+++ b/=
doc/man-sections/client-options=2Erst
@@ -601,6 +601,37 @@
   seconds for a=
 response before trying the next server=2E The default value
   is :code:`1=
20`=2E This timeout includes proxy and TCP connect timeouts=2E
 
+--server-=
probe
+  Before the first connection attempt, probe the configured UDP remo=
tes
+  out-of-band and reorder the connection list based on the replies=2E
=
+
+  A small probe message is sent to the first resolved address of each UD=
P
+  remote, and each answering server replies with its advertised priority=

+  and weight=2E Servers that answered are tried before those that did not=
,
+  grouped by priority (lowest first); within a priority group, servers a=
re
+  picked by weighted-random selection, as in DNS SRV records=2E All oth=
er
+  remotes, including TCP ones and those behind a SOCKS proxy, follow in=

+  their configured order=2E A reply counts only if it comes from the addr=
ess
+  and port the probe went to=2E
+
+  No remote is probed if any UDP re=
mote uses control-channel wrapping
+  (``--tls-auth``, ``--tls-crypt`` or `=
`--tls-crypt-v2``), which the probe
+  does not support yet, or binds a loc=
al address (``--local``,
+  ``--lport``, ``--bind``, or by default without =
``--client``, ``--pull``
+  or ``--nobind``), nor with ``--ip-remote-hint``=
 or
+  ``--remote-random-hostname``=2E
+
+  At most 32 addresses are probed=
; further remotes are not=2E The probes go
+  out 5 ms apart=2E Replies are=
 collected until 50 ms after the first reply,
+  or after the final probe i=
f that was sent later, so probing usually
+  delays the first connection at=
tempt by the time needed to resolve each
+  remote plus a few tens of milli=
seconds=2E Without any reply, it waits half
+  a second; the probing itself=
 never takes longer=2E Probing runs once per
+  configuration, before its f=
irst connection: reconnects and SIGUSR1
+  restarts keep the probed order, =
also when nothing could be probed or no
+  server answered, and a SIGHUP pr=
obes again=2E Ordering by probe replaces
+  any order that ``--remote-rando=
m`` produced=2E
+
 --static-challenge args
   Enable static challenge/respo=
nse protocol
 
diff --git a/src/openvpn/Makefile=2Eam b/src/openvpn/Makefil=
e=2Eam
index 4c8edea=2E=2E1477e11 100644
--- a/src/openvpn/Makefile=2Eam
++=
+ b/src/openvpn/Makefile=2Eam
@@ -122,6 +122,7 @@
 	plugin=2Ec plugin=2Eh \=

 	pool=2Ec pool=2Eh \
 	probe=2Ec probe=2Eh \
+	probe_client=2Ec probe_cli=
ent=2Eh \
 	proto=2Ec proto=2Eh \
 	proxy=2Ec proxy=2Eh \
 	ps=2Ec ps=2Eh \=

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
index 44137ec=2E=2E4737ec4 10064=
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
@@ -4370,6 +4371,14 @@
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
ndex fb71d92=2E=2E01e48ff 100644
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
@@ -4944,6 +4951,11 @@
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
dex 138853d=2E=2Ed4b3002 100644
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
@@ -155,23 +=
156,30 @@
 }
 
 bool
-probe_timestamp_in_window(uint64_t probe_ts, uint64_t=
 now, uint64_t window_secs)
+probe_timestamp_in_window(uint64_t probe_ts, u=
int64_t now_secs, uint64_t window_secs)
 {
     /* both clocks are unsigned=
 and either may be ahead, so subtract the
      * smaller from the larger r=
ather than letting the difference wrap */
-    uint64_t diff =3D (now > pro=
be_ts) ? (now - probe_ts) : (probe_ts - now);
+    uint64_t diff =3D (now_s=
ecs > probe_ts) ? (now_secs - probe_ts) : (probe_ts - now_secs);
     retur=
n diff <=3D window_secs;
 }
 
+bool
+probe_reply_answers(const struct probe=
_reply *reply, const struct openvpn_sockaddr *from,
+                    ui=
nt64_t request_id, const struct openvpn_sockaddr *dest)
+{
+    return repl=
y->request_id =3D=3D request_id && addr_port_match(from, dest);
+}
+
 enum =
probe_verdict
-probe_request_check(struct buffer *payload, uint64_t now, ui=
nt64_t window_secs,
+probe_request_check(struct buffer *payload, uint64_t n=
ow_secs, uint64_t window_secs,
                     struct probe_request *r=
eq)
 {
     if (!probe_request_find(payload, req))
     {
         return P=
ROBE_INVALID;
     }
-    return probe_timestamp_in_window(req->timestamp, =
now, window_secs) ? PROBE_OK : PROBE_STALE;
+    return probe_timestamp_in_=
window(req->timestamp, now_secs, window_secs) ? PROBE_OK : PROBE_STALE;
 }
=
 
 /* Base ordering: responders before non-responders, then by priority (lo=
wer
diff --git a/src/openvpn/probe=2Eh b/src/openvpn/probe=2Eh
index aa3f43=
4=2E=2E8c065f19 100644
--- a/src/openvpn/probe=2Eh
+++ b/src/openvpn/probe=
=2Eh
@@ -175,11 +175,11 @@
  * proper clock synchronisation, so it cannot b=
e tight=2E
  *
  * @param probe_ts     the timestamp from the probe request=
, UNIX seconds
- * @param now          the current time, UNIX seconds
+ * @=
param now_secs     the current time, UNIX seconds
  * @param window_secs  t=
he largest difference allowed, in either direction
- * @return true if prob=
e_ts and now are no more than window_secs apart
+ * @return true if probe_t=
s and now_secs are no more than window_secs apart
  */
-bool probe_timestam=
p_in_window(uint64_t probe_ts, uint64_t now, uint64_t window_secs);
+bool p=
robe_timestamp_in_window(uint64_t probe_ts, uint64_t now_secs, uint64_t win=
dow_secs);
 
 /* How far a probe request's timestamp may be from ours for t=
he request to
  * count as current=2E The protocol leaves this to the serve=
r and gives 10
@@ -188,6 +188,21 @@
  * budget the server keeps for stale r=
equests=2E */
 #define PROBE_TIMESTAMP_WINDOW 60
 
+struct openvpn_sockaddr=
;
+
+/**
+ * Does a reply answer a probe? It must echo the probe's request_=
id and come
+ * from the address and port the probe went to=2E
+ *
+ * @par=
am reply       the received probe reply
+ * @param from        where the re=
ply came from
+ * @param request_id  the probe's request_id
+ * @param dest=
        where the probe went
+ * @return true if the reply answers that pro=
be
+ */
+bool probe_reply_answers(const struct probe_reply *reply, const st=
ruct openvpn_sockaddr *from,
+                         uint64_t request_id,=
 const struct openvpn_sockaddr *dest);
+
 /** what probe_request_check() ma=
de of a received message */
 enum probe_verdict
 {
@@ -207,13 +222,13 @@
  =
* do instead is left to the caller, which also builds the reply=2E
  *
  * =
@param payload      the message payload, consumed as it is read
- * @param =
now          the current time, UNIX seconds
+ * @param now_secs     the cur=
rent time, UNIX seconds
  * @param window_secs  the largest difference allo=
wed, in either direction
  * @param req          filled with the probe requ=
est unless the verdict is
  *                     PROBE_INVALID, so that a =
reply can echo its request_id
  * @return what the payload turned out to be=

  */
-enum probe_verdict probe_request_check(struct buffer *payload, uint6=
4_t now, uint64_t window_secs,
+enum probe_verdict probe_request_check(stru=
ct buffer *payload, uint64_t now_secs, uint64_t window_secs,
              =
                          struct probe_request *req);
 
 /**
diff --git a/s=
rc/openvpn/probe_client=2Ec b/src/openvpn/probe_client=2Ec
new file mode 10=
0644
index 0000000=2E=2Ef65a9f7
--- /dev/null
+++ b/src/openvpn/probe_clien=
t=2Ec
@@ -0,0 +1,625 @@
+/*
+ *  OpenVPN -- An application to securely tunn=
el IP networks
+ *             over a single TCP/UDP port, with support for=
 SSL/TLS-based
+ *             session authentication and key exchange,
+ *=
             packet encryption, packet authentication, and
+ *             =
packet compression=2E
+ *
+ *  Copyright (C) 2002-2026 OpenVPN Inc <sales@o=
penvpn=2Enet>
+ *
+ *  This program is free software; you can redistribute =
it and/or modify
+ *  it under the terms of the GNU General Public License =
version 2
+ *  as published by the Free Software Foundation=2E
+ *
+ *  Thi=
s program is distributed in the hope that it will be useful,
+ *  but WITHO=
UT ANY WARRANTY; without even the implied warranty of
+ *  MERCHANTABILITY =
or FITNESS FOR A PARTICULAR PURPOSE=2E  See the
+ *  GNU General Public Lic=
ense for more details=2E
+ *
+ *  You should have received a copy of the GN=
U General Public License along
+ *  with this program; if not, see <https:/=
/www=2Egnu=2Eorg/licenses/>=2E
+ */
+
+#ifdef HAVE_CONFIG_H
+#include "conf=
ig=2Eh"
+#endif
+
+#include "syshead=2Eh"
+
+#ifdef _WIN32
+#include <timea=
pi=2Eh> /* timeBeginPeriod() */
+#endif
+
+#include "probe_client=2Eh"
+#in=
clude "openvpn=2Eh"
+#include "probe=2Eh"
+#include "ssl_pkt=2Eh"
+#include=
 "session_id=2Eh"
+#include "socket=2Eh"
+#include "socket_util=2Eh"
+#incl=
ude "resolve=2Eh"
+#include "otime=2Eh"
+#include "fdmisc=2Eh"
+#include "c=
rypto=2Eh"
+#include "error=2Eh"
+
+#include "memdbg=2Eh"
+
+/* Ceiling on =
the whole probe phase, however the cut-off below falls=2E It is
+ * also ho=
w long we wait when no remote answers=2E */
+#define PROBE_WINDOW_MS 500
+
=
+/* Gap between two consecutive probe transmissions=2E Probes go out spread=
 rather
+ * than back to back, so a long remote list does not arrive at the=
 first hop as
+ * one burst=2E The gap is not idle: replies are collected d=
uring it=2E */
+#define PROBE_SPACING_MS 5
+
+/* How long we keep listening=
 after the first reply, or after the final probe
+ * sent if that came late=
r=2E Until the first reply we wait for one, up to the
+ * window; after it =
the other remotes get this long to be comparable=2E */
+#define PROBE_CUTOF=
F_MS 50
+
+/* Most probes sent in one wave=2E Remotes beyond it are not pro=
bed and keep
+ * their configured order behind the ones that answered=2E */=

+#define PROBE_WAVE_MAX 32
+
+/* One probe socket per address family in us=
e=2E */
+#define PROBE_AF_V4    0
+#define PROBE_AF_V6    1
+#define PROBE_=
AF_COUNT 2
+
+/* [opcode | key_id] [client session id] [probe request TLV] =
*/
+#define PROBE_PACKET_LEN (1 + SID_SIZE + CTRL_MSG_TLV_HEADER_LEN + PROB=
E_REQUEST_LEN)
+
+/* One probe, to an address and port=2E Connection entrie=
s that resolve to the
+ * same address and port share it=2E */
+struct prob=
e
+{
+    struct openvpn_sockaddr dest;
+    socklen_t destlen;
+    bool s=
ent;
+    bool answered;
+    uint64_t request_id; /* random, so a reply ca=
nnot be forged without having
+                          * seen the probe *=
/
+    struct probe_reply reply;
+};
+
+struct probe_run
+{
+    socket_des=
criptor_t sd[PROBE_AF_COUNT]; /* SOCKET_UNDEFINED if that AF is unavailable=
 */
+    struct probe *probes;
+    int n_probes;
+    int pending; /* prob=
es sent and not answered yet */
+    struct session_id client_sid;
+    str=
uct probe_request req;
+    uint8_t packet[PROBE_PACKET_LEN];
+    struct t=
imeval last_send;   /* when the most recent probe went out */
+    struct t=
imeval first_reply; /* arrival of the first reply */
+    bool got_reply;  =
           /* first_reply is set */
+    struct timeval window_end;  /* cei=
ling for the whole run */
+};
+
+/* Windows waits in ~15=2E6 ms ticks by de=
fault, coarser than the 5 ms spacing
+ * and the 50 ms cut-off (32 gaps wou=
ld take the whole window), so ask for 1 ms
+ * during the run=2E Returns wh=
ether it was raised, for
+ * probe_timer_resolution_end()=2E */
+static boo=
l
+probe_timer_resolution_begin(void)
+{
+#ifdef _WIN32
+    return timeBeg=
inPeriod(1) =3D=3D TIMERR_NOERROR;
+#else
+    return false;
+#endif
+}
+
+=
static void
+probe_timer_resolution_end(bool raised)
+{
+#ifdef _WIN32
+   =
 if (raised)
+    {
+        timeEndPeriod(1);
+    }
+#else
+    (void)rai=
sed;
+#endif
+}
+
+/* dest =3D base + ms */
+static void
+probe_tv_add_ms(s=
truct timeval *dest, const struct timeval *base, long ms)
+{
+    dest->tv_=
sec =3D base->tv_sec + ms / 1000;
+    dest->tv_usec =3D base->tv_usec + (m=
s % 1000) * 1000;
+    if (dest->tv_usec >=3D 1000000)
+    {
+        dest=
->tv_sec +=3D 1;
+        dest->tv_usec -=3D 1000000;
+    }
+}
+
+/* Is a =
strictly before b? */
+static bool
+probe_tv_before(const struct timeval *a=
, const struct timeval *b)
+{
+    return (a->tv_sec !=3D b->tv_sec) ? (a->=
tv_sec < b->tv_sec) : (a->tv_usec < b->tv_usec);
+}
+
+/* af is an int so c=
allers can pass addrinfo::ai_family without a narrowing
+ * conversion=2E *=
/
+static int
+probe_af_index(int af)
+{
+    return (af =3D=3D AF_INET6) ?=
 PROBE_AF_V6 : PROBE_AF_V4;
+}
+
+/* Can this entry be probed? Only a direc=
t UDP remote can answer=2E CE_DISABLED
+ * entries are skipped by next_conn=
ection_entry(), so probing them would rank a
+ * remote we are never going =
to use=2E */
+static bool
+probe_eligible(const struct connection_entry *ce=
)
+{
+    return ce->remote && proto_is_udp(ce->proto) && !ce->socks_proxy_=
server
+           && !(ce->flags & CE_DISABLED);
+}
+
+/* Send probe p, un=
der a fresh random request_id=2E The packet is the
+ * plaintext
+ *   [opc=
ode | key_id=3D0] [client session id] [probe request TLV]
+ * that tls_wrap=
_control_v2_standalone() builds on the server, minus the
+ * control-channe=
l wrapping, which is a follow-up=2E */
+static bool
+probe_send(struct prob=
e_run *run, struct probe *p)
+{
+    const socket_descriptor_t sd =3D run->=
sd[probe_af_index(p->dest=2Eaddr=2Esa=2Esa_family)];
+    if (sd =3D=3D SOC=
KET_UNDEFINED)
+    {
+        return false; /* family not probed, see prob=
e_sockets_open() */
+    }
+
+    struct buffer probe;
+    buf_set_write(&=
probe, run->packet, sizeof(run->packet));
+    if (!rand_bytes((uint8_t *)&=
p->request_id, sizeof(p->request_id)))
+    {
+        msg(D_LOW, "server-p=
robe: no randomness available for a probe");
+        return false;
+    }
=
+    run->req=2Erequest_id =3D p->request_id;
+    if (!buf_write_u8(&probe=
, (uint8_t)(P_CONTROL_V2 << P_OPCODE_SHIFT))
+        || !session_id_write(=
&run->client_sid, &probe) || !probe_request_write(&probe, &run->req))
+    =
{
+        msg(D_LOW, "server-probe: could not build a probe");
+        re=
turn false;
+    }
+    ASSERT(BLEN(&probe) =3D=3D (int)PROBE_PACKET_LEN);
=
+
+    if (sendto(sd, (const char *)BPTR(&probe), PROBE_PACKET_LEN, 0,
+   =
            (const struct sockaddr *)&p->dest, p->destlen)
+        < 0)
+ =
   {
+        msg(D_LOW | M_ERRNO, "server-probe: probe send failed");
+   =
     return false;
+    }
+    openvpn_gettimeofday(&run->last_send, NULL);=

+    p->sent =3D true;
+    run->pending++;
+    return true;
+}
+
+/* Ret=
urn the probe to addr, adding one if there is none yet, or NULL if the
+ * =
wave is full=2E */
+static struct probe *
+probe_add(struct probe_run *run,=
 const struct sockaddr *addr, socklen_t addrlen)
+{
+    struct openvpn_soc=
kaddr dest;
+    CLEAR(dest);
+    memcpy(&dest, addr, (size_t)addrlen);
+ =
   for (int k =3D 0; k < run->n_probes; k++)
+    {
+        if (addr_port_=
match(&run->probes[k]=2Edest, &dest))
+        {
+            return &run->=
probes[k];
+        }
+    }
+    if (run->n_probes =3D=3D PROBE_WAVE_MAX)
=
+    {
+        return NULL;
+    }
+    struct probe *p =3D &run->probes[r=
un->n_probes++];
+    *p =3D (struct probe){ =2Edest =3D dest, =2Edestlen =
=3D addrlen };
+    return p;
+}
+
+/* Open a probe socket for each address=
 family in use, with the socket options
+ * of the connection socket=2E Ret=
urns the number of sockets opened=2E */
+static int
+probe_sockets_open(str=
uct probe_run *run, const bool need[PROBE_AF_COUNT], const struct options *=
o)
+{
+    static const int families[PROBE_AF_COUNT] =3D { AF_INET, AF_INET=
6 };
+    const struct socket_buffer_size sbs =3D { =2Ercvbuf =3D o->rcvbuf=
, =2Esndbuf =3D o->sndbuf };
+    int opened =3D 0;
+
+    for (int i =3D 0=
; i < PROBE_AF_COUNT; i++)
+    {
+        if (!need[i])
+        {
+      =
      continue;
+        }
+        run->sd[i] =3D create_socket_udp_config=
ured((sa_family_t)families[i], o->sockflags, &sbs,
+                       =
                           o->mark, o->bind_dev, NULL, false, true);
+     =
   if (run->sd[i] =3D=3D SOCKET_UNDEFINED)
+        {
+            msg(D_LO=
W, "server-probe: no usable %s socket, not probing %s remotes",
+          =
      addr_family_name(families[i]), addr_family_name(families[i]));
+     =
       continue;
+        }
+        /* select() can report a datagram that=
 is then dropped, e=2Eg=2E for a bad
+         * checksum, so a blocking re=
cvfrom() could wait past the deadline=2E */
+        set_nonblock(run->sd[i=
]);
+#ifdef TARGET_ANDROID
+        /* Keep the probes out of the tunnel=2E=
 Done before the wave is timed,
+         * as the call waits for the GUI=
=2E A local peer is not protected, so
+         * pass a non-local one=2E *=
/
+        for (int k =3D 0; k < run->n_probes; k++)
+        {
+          =
  const struct sockaddr *sa =3D &run->probes[k]=2Edest=2Eaddr=2Esa;
+      =
      if (probe_af_index(sa->sa_family) =3D=3D i && !addr_local(sa))
+     =
       {
+                protect_fd_nonlocal(run->sd[i], sa);
+           =
     break;
+            }
+        }
+#endif
+        opened++;
+    }
+  =
  return opened;
+}
+
+static void
+probe_sockets_close(struct probe_run *r=
un)
+{
+    for (int i =3D 0; i < PROBE_AF_COUNT; i++)
+    {
+        if (=
run->sd[i] !=3D SOCKET_UNDEFINED)
+        {
+            openvpn_close_soc=
ket(run->sd[i]);
+            run->sd[i] =3D SOCKET_UNDEFINED;
+        }
+=
    }
+}
+
+/* Record a received datagram if it answers one of our probes, =
from the address
+ * and port that probe went to=2E */
+static void
+probe_=
handle_reply(struct probe_run *run, const uint8_t *data, int len,
+        =
           const struct openvpn_sockaddr *from)
+{
+    struct buffer buf;
=
+    buf_set_read(&buf, data, (size_t)len);
+    struct probe_reply reply;
=
+    if (!probe_reply_from_packet(&buf, &reply))
+    {
+        return;
+ =
   }
+
+    for (int k =3D 0; k < run->n_probes; k++)
+    {
+        struc=
t probe *p =3D &run->probes[k];
+        if (p->sent && !p->answered && pro=
be_reply_answers(&reply, from, p->request_id, &p->dest))
+        {
+      =
      p->answered =3D true;
+            p->reply =3D reply;
+            r=
un->pending--;
+            if (!run->got_reply)
+            {
+          =
      openvpn_gettimeofday(&run->first_reply, NULL);
+                run->=
got_reply =3D true;
+            }
+            return;
+        }
+    }
+=
}
+
+/* Receive replies until deadline=2E With final, also return once no p=
robe is
+ * pending, or once the first reply arrives, as it moves the cut-o=
ff=2E */
+static void
+probe_receive_until(struct probe_run *run, const str=
uct timeval *deadline, bool final)
+{
+    const bool had_reply =3D run->go=
t_reply;
+    while (!final || (run->pending > 0 && run->got_reply =3D=3D h=
ad_reply))
+    {
+        struct timeval tnow, timeout;
+        openvpn_g=
ettimeofday(&tnow, NULL);
+        if (!probe_tv_before(&tnow, deadline))
+=
        {
+            return;
+        }
+        tv_delta(&timeout, &tnow=
, deadline);
+
+        fd_set readfds;
+        FD_ZERO(&readfds);
+      =
  socket_descriptor_t maxsd =3D 0;
+        for (int i =3D 0; i < PROBE_AF_=
COUNT; i++)
+        {
+            if (run->sd[i] !=3D SOCKET_UNDEFINED)
+=
            {
+                openvpn_fd_set(run->sd[i], &readfds);
+     =
           if (run->sd[i] > maxsd)
+                {
+                    =
maxsd =3D run->sd[i];
+                }
+            }
+        }
+       =
 const int ready =3D openvpn_select(maxsd + 1, &readfds, NULL, NULL, &timeo=
ut);
+        if (ready < 0 && openvpn_errno() =3D=3D EINTR)
+        {
+  =
          continue; /* a signal we do not act on, e=2Eg=2E SIGUSR2 */
+    =
    }
+        if (ready <=3D 0)
+        {
+            return; /* deadlin=
e reached, or error */
+        }
+
+        for (int i =3D 0; i < PROBE_AF=
_COUNT; i++)
+        {
+            if (run->sd[i] =3D=3D SOCKET_UNDEFINED=
 || !openvpn_fd_isset(run->sd[i], &readfds))
+            {
+              =
  continue;
+            }
+            /* A reply may carry TLVs we do not=
 know yet and must skip, so take
+             * up to a control channel pa=
cket=2E One byte more tells a longer,
+             * truncated datagram ap=
art, which we cannot read and drop=2E */
+            uint8_t data[TLS_CHAN=
NEL_BUF_SIZE + 1];
+            struct openvpn_sockaddr from;
+            =
CLEAR(from);
+            socklen_t fromlen =3D sizeof(from);
+            =
int len =3D (int)recvfrom(run->sd[i], (char *)data, (int)sizeof(data), 0,
+=
                                    (struct sockaddr *)&from, &fromlen);
+ =
           if (len > 0 && len <=3D TLS_CHANNEL_BUF_SIZE)
+            {
+  =
              probe_handle_reply(run, data, len, &from);
+            }
+  =
      }
+    }
+}
+
+/* Send one wave of probes PROBE_SPACING_MS apart, col=
lecting replies in the
+ * gaps=2E Then wait for the first reply, up to the=
 window, and listen on until
+ * PROBE_CUTOFF_MS after it, or after the fin=
al probe if that came later=2E */
+static void
+probe_wave(struct probe_run=
 *run, const struct signal_info *sig)
+{
+    for (int k =3D 0; k < run->n_=
probes && !sig->signal_received; k++)
+    {
+        if (!probe_send(run, =
&run->probes[k]))
+        {
+            continue;
+        }
+
+        s=
truct timeval gap_end;
+        probe_tv_add_ms(&gap_end, &run->last_send, =
PROBE_SPACING_MS);
+        if (probe_tv_before(&run->window_end, &gap_end)=
)
+        {
+            gap_end =3D run->window_end;
+        }
+        =
probe_receive_until(run, &gap_end, false);
+    }
+
+    /* Before a reply =
the deadline is the window's end; the first reply
+     * shortens it, so c=
ompute it again then=2E */
+    while (run->pending > 0 && !sig->signal_rec=
eived)
+    {
+        struct timeval deadline =3D run->window_end;
+      =
  if (run->got_reply)
+        {
+            const struct timeval *anchor =
=3D &run->last_send;
+            if (probe_tv_before(anchor, &run->first_r=
eply))
+            {
+                anchor =3D &run->first_reply;
+     =
       }
+            probe_tv_add_ms(&deadline, anchor, PROBE_CUTOFF_MS);
=
+            if (probe_tv_before(&run->window_end, &deadline))
+           =
 {
+                deadline =3D run->window_end;
+            }
+        }=

+        const bool had_reply =3D run->got_reply;
+        probe_receive_u=
ntil(run, &deadline, true);
+        if (run->got_reply =3D=3D had_reply)
+=
        {
+            break;
+        }
+    }
+}
+
+/* Permute the connec=
tion list so entries appear in ranked order=2E */
+static void
+probe_apply=
_order(struct connection_list *l, const struct probe_result *ranked,
+     =
             struct gc_arena *gc)
+{
+    struct connection_entry **reorder=
ed =3D gc_malloc(sizeof(*reordered) * (size_t)l->len, false, gc);
+    for =
(int i =3D 0; i < l->len; i++)
+    {
+        reordered[i] =3D l->array[ra=
nked[i]=2Eindex];
+    }
+    memcpy(l->array, reordered, sizeof(*l->array)=
 * (size_t)l->len);
+}
+
+void
+client_probe_and_order_remotes(struct conte=
xt *c)
+{
+    /* Probe once per connection list, before its first connecti=
on attempt:
+     * reconnects keep the probed order, a reloaded config is =
probed again=2E
+     * With --ip-remote-hint every entry connects to the s=
ame address, and with
+     * --remote-random-hostname not to the one we wo=
uld resolve=2E */
+    struct connection_list *l =3D c->options=2Econnectio=
n_list;
+    if (!c->options=2Eserver_probe || !l || l->probed || l->len <=
=3D 1 || c->options=2Eip_remote_hint
+        || (c->options=2Esockflags & =
SF_HOST_RANDOMIZE))
+    {
+        return;
+    }
+
+    /* The probe sock=
ets are not bound to a local address yet, so a remote whose
+     * connect=
ion socket is would be probed from a different source=2E The probes
+     *=
 are not wrapped yet either, and must not go out in plaintext where the
+  =
   * connection is wrapped=2E */
+    for (int i =3D 0; i < l->len; i++)
+ =
   {
+        const struct connection_entry *ce =3D l->array[i];
+        i=
f (!probe_eligible(ce))
+        {
+            continue;
+        }
+     =
   if (ce->bind_local)
+        {
+            l->probed =3D true;
+       =
     msg(M_INFO, "server-probe: %s:%s binds a local address (--local, --lpo=
rt, --bind,"
+                        " or no --client/--pull/--nobind); no=
t probing, using configured order",
+                ce->remote, ce->remote=
_port);
+            return;
+        }
+        if (ce->tls_auth_file || c=
e->tls_crypt_file || ce->tls_crypt_v2_file)
+        {
+            l->prob=
ed =3D true;
+            msg(M_INFO, "server-probe: %s:%s uses --tls-auth,=
 --tls-crypt or --tls-crypt-v2;"
+                        " not probing, us=
ing configured order",
+                ce->remote, ce->remote_port);
+    =
        return;
+        }
+    }
+
+    struct gc_arena gc =3D gc_new();
+=
    struct probe_run run =3D { =2Esd =3D { SOCKET_UNDEFINED, SOCKET_UNDEFIN=
ED } };
+    run=2Eprobes =3D gc_malloc(sizeof(*run=2Eprobes) * (size_t)l->=
len, true, &gc);
+    struct probe **probe_of =3D gc_malloc(sizeof(*probe_o=
f) * (size_t)l->len, true, &gc);
+    struct probe_result *results =3D gc_m=
alloc(sizeof(*results) * (size_t)l->len, true, &gc);
+
+    /* Resolve ever=
y remote first, so only the address families in use get a
+     * probe soc=
ket=2E ce->af honours a udp4/udp6 remote, as the connection does=2E */
+   =
 bool need_af[PROBE_AF_COUNT] =3D { false, false };
+    int beyond =3D 0; =
/* entries not probed, as the wave is full */
+    for (int i =3D 0; i < l-=
>len; i++)
+    {
+        results[i]=2Eindex =3D i;
+
+        const struc=
t connection_entry *ce =3D l->array[i];
+        if (!probe_eligible(ce) ||=
 c->sig->signal_received)
+        {
+            continue;
+        }
+   =
     /* with --preresolve the address is already in the cache */
+        c=
onst unsigned int flags =3D GETADDR_RESOLVE | GETADDR_TRY_ONCE | GETADDR_DA=
TAGRAM;
+        struct addrinfo *ai =3D NULL;
+        const bool cached =
=3D get_cached_dns_entry(c->c1=2Edns_cache, ce->remote, ce->remote_port,
+ =
                                                ce->af, flags, &ai)
+      =
                      =3D=3D 0;
+        if (!cached
+            && (openv=
pn_getaddrinfo(flags, ce->remote, ce->remote_port, 0, c->sig, ce->af, &ai) =
!=3D 0
+                || !ai))
+        {
+            msg(D_LOW, "server=
-probe: %s:%s: could not resolve", ce->remote, ce->remote_port);
+         =
   continue;
+        }
+        /* the first address, as getaddrinfo() ord=
ered them */
+        if (ai->ai_family =3D=3D AF_INET || ai->ai_family =3D=
=3D AF_INET6)
+        {
+            probe_of[i] =3D probe_add(&run, ai->a=
i_addr, (socklen_t)ai->ai_addrlen);
+            need_af[probe_af_index(ai-=
>ai_family)] |=3D probe_of[i] !=3D NULL;
+            beyond +=3D probe_of[=
i] =3D=3D NULL;
+        }
+        if (!cached)
+        {
+            fr=
eeaddrinfo(ai);
+        }
+    }
+
+    /* All probes carry the same sessi=
on id and timestamp, taken after
+     * resolution so a slow resolver cann=
ot make it stale; only the request_id
+     * differs=2E We never continue =
a handshake from a reply, so ask for a probe
+     * only: the server then =
answers connect_lifetime 0, and it does not mean
+     * the connection is =
refused=2E */
+    update_time();
+    session_id_random(&run=2Eclient_sid)=
;
+    run=2Ereq =3D (struct probe_request){ =2Etimestamp =3D (uint64_t)now=
,
+                                      =2Eflags =3D PROBE_REQUEST_FLAG_PR=
OBE_ONLY };
+
+    if (c->sig->signal_received)
+    {
+        gc_free(&gc=
);
+        return; /* probe again after the restart */
+    }
+    if (pro=
be_sockets_open(&run, need_af, &c->options) =3D=3D 0)
+    {
+        l->pr=
obed =3D true;
+        msg(M_INFO, "server-probe: nothing to probe; using =
configured order");
+        gc_free(&gc);
+        return;
+    }
+
+    s=
truct timeval start;
+    openvpn_gettimeofday(&start, NULL);
+    probe_tv=
_add_ms(&run=2Ewindow_end, &start, PROBE_WINDOW_MS);
+
+    const bool time=
r_raised =3D probe_timer_resolution_begin();
+    probe_wave(&run, c->sig);=

+    probe_timer_resolution_end(timer_raised);
+    probe_sockets_close(&r=
un);
+    if (c->sig->signal_received)
+    {
+        gc_free(&gc);
+     =
   return; /* probe again after the restart */
+    }
+    l->probed =3D tr=
ue;
+
+    /* Credit each entry with its probe's outcome and log it, while =
results[i]
+     * still maps to array[i]=2E */
+    int probed =3D 0, resp=
onded =3D 0, unprobed =3D 0;
+    for (int i =3D 0; i < l->len; i++)
+    {=

+        const struct connection_entry *ce =3D l->array[i];
+        const=
 struct probe *p =3D probe_of[i];
+        if (!p)
+        {
+            =
continue;
+        }
+        if (!p->sent)
+        {
+            unprobe=
d++;
+            continue;
+        }
+        probed++;
+        if (p->a=
nswered)
+        {
+            results[i]=2Eresponded =3D true;
+        =
    results[i]=2Ereply =3D p->reply;
+            responded++;
+           =
 msg(D_LOW, "server-probe: %s:%s answered (priority %d, weight %d)", ce->re=
mote,
+                ce->remote_port, p->reply=2Epriority, p->reply=2Ewei=
ght);
+        }
+        else
+        {
+            msg(D_LOW, "server-p=
robe: %s:%s did not answer", ce->remote, ce->remote_port);
+        }
+    =
}
+    if (unprobed || beyond)
+    {
+        msg(D_LOW, "server-probe: %d=
 remote(s) not probed (no usable socket, or beyond %d probes)",
+          =
  unprobed + beyond, PROBE_WAVE_MAX);
+    }
+
+    /* Rank best-first and =
reorder the connection list accordingly=2E Without a
+     * round-trip tim=
e every responder is a candidate, so the margin is moot=2E */
+    probe_ra=
nk_results(results, l->len, -1, get_random);
+    probe_apply_order(l, resu=
lts, &gc);
+
+    msg(M_INFO, "server-probe: %d of %d probed remote(s) answ=
ered; %s", responded, probed,
+        responded ? "connecting best-first" =
: "keeping the configured order");
+    for (int i =3D 0; i < l->len; i++)
=
+    {
+        msg(D_LOW, "server-probe:   %d=2E %s:%s", i + 1, l->array[i=
]->remote,
+            l->array[i]->remote_port);
+    }
+
+    gc_free(&g=
c);
+}
diff --git a/src/openvpn/probe_client=2Eh b/src/openvpn/probe_client=
=2Eh
new file mode 100644
index 0000000=2E=2Ec2c40f6
--- /dev/null
+++ b/sr=
c/openvpn/probe_client=2Eh
@@ -0,0 +1,44 @@
+/*
+ *  OpenVPN -- An applicat=
ion to securely tunnel IP networks
+ *             over a single TCP/UDP po=
rt, with support for SSL/TLS-based
+ *             session authentication a=
nd key exchange,
+ *             packet encryption, packet authentication, =
and
+ *             packet compression=2E
+ *
+ *  Copyright (C) 2002-2026 =
OpenVPN Inc <sales@openvpn=2Enet>
+ *
+ *  This program is free software; y=
ou can redistribute it and/or modify
+ *  it under the terms of the GNU Gen=
eral Public License version 2
+ *  as published by the Free Software Founda=
tion=2E
+ *
+ *  This program is distributed in the hope that it will be us=
eful,
+ *  but WITHOUT ANY WARRANTY; without even the implied warranty of
+=
 *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE=2E  See the
+ *  GN=
U General Public License for more details=2E
+ *
+ *  You should have recei=
ved a copy of the GNU General Public License along
+ *  with this program; =
if not, see <https://www=2Egnu=2Eorg/licenses/>=2E
+ */
+
+/**
+ * @file
+ =
* Client-side server-probe phase: before connecting, optionally probe the
+=
 * configured UDP remotes with a P_CONTROL_V2 probe request and order them
=
+ * best-first, so the connection loop tries the most suitable server first=
=2E
+ */
+
+#ifndef PROBE_CLIENT_H
+#define PROBE_CLIENT_H
+
+struct contex=
t;
+
+/**
+ * Probe the configured UDP remotes and reorder the connection l=
ist best-first=2E
+ *
+ * Does nothing unless --server-probe is enabled=2E =
On any failure (or if no
+ * server answers), the configured remote order i=
s left unchanged and the
+ * normal connection sequence proceeds=2E
+ */
+v=
oid client_probe_and_order_remotes(struct context *c);
+
+#endif /* PROBE_C=
LIENT_H */
diff --git a/src/openvpn/socket=2Ec b/src/openvpn/socket=2Ec
ind=
ex 52b739e=2E=2E9d07e3e 100644
--- a/src/openvpn/socket=2Ec
+++ b/src/openv=
pn/socket=2Ec
@@ -374,7 +374,7 @@
 }
 
 #ifdef TARGET_ANDROID
-static void
=
+void
 protect_fd_nonlocal(int fd, const struct sockaddr *addr)
 {
     if =
(!management)
diff --git a/src/openvpn/socket=2Eh b/src/openvpn/socket=2Eh
=
index cc9519b=2E=2E75f8191 100644
--- a/src/openvpn/socket=2Eh
+++ b/src/op=
envpn/socket=2Eh
@@ -373,6 +373,12 @@
 void sd_close(socket_descriptor_t *s=
d);
 #endif
 
+#ifdef TARGET_ANDROID
+/* Hand fd to the VPNService API to k=
eep it out of the tunnel; a no-op for a
+ * local addr=2E */
+void protect_=
fd_nonlocal(int fd, const struct sockaddr *addr);
+#endif
+
 void bad_addre=
ss_length(int actual, int expected);
 
 /* IPV4_INVALID_ADDR: returned by l=
ink_socket_current_remote()
diff --git a/src/openvpn/ssl_pkt=2Ec b/src/open=
vpn/ssl_pkt=2Ec
index 2949b2e=2E=2E36f03f2 100644
--- a/src/openvpn/ssl_pkt=
=2Ec
+++ b/src/openvpn/ssl_pkt=2Ec
@@ -34,6 +34,7 @@
 #include "siphash=2Eh=
"
 #include "tls_crypt=2Eh"
 #include "control_msg=2Eh"
+#include "probe=2E=
h"
 
 /*
  * Dependent on hmac size, opcode size, and session_id size=2E
@@=
 -488,6 +489,14 @@
     return buf;
 }
 
+bool
+probe_reply_from_packet(str=
uct buffer *packet, struct probe_reply *reply)
+{
+    /* [opcode | key_id]=
 [server session id] [TLVs] */
+    return BLEN(packet) >=3D 1 + (int)SID_S=
IZE && (*BPTR(packet) >> P_OPCODE_SHIFT) =3D=3D P_CONTROL_V2
+           &&=
 buf_advance(packet, 1 + SID_SIZE) && probe_reply_find(packet, reply);
+}
+=

 struct session_id
 calculate_session_id_hmac(struct session_id client_sid=
, const struct openvpn_sockaddr *from,
                           const uin=
t8_t *key, int handwindow, int offset)
diff --git a/src/openvpn/ssl_pkt=2Eh=
 b/src/openvpn/ssl_pkt=2Eh
index 4390b3f=2E=2Efd99325 100644
--- a/src/open=
vpn/ssl_pkt=2Eh
+++ b/src/openvpn/ssl_pkt=2Eh
@@ -296,6 +296,19 @@
        =
                                      const struct session_id *own_sid,
   =
                                           const struct buffer *payload);
 =

+struct probe_reply;
+
+/**
+ * Read the probe reply from a received datag=
ram: a P_CONTROL_V2 packet holding
+ * one=2E Which probe it answers, by re=
quest_id and source address and port, is
+ * for the caller to check=2E
+ *=

+ * @param packet   the datagram; consumed as it is read
+ * @param reply =
   filled with the probe reply on success
+ * @return true if the datagram =
is a well-formed probe reply
+ */
+bool probe_reply_from_packet(struct buff=
er *packet, struct probe_reply *reply);
+
 
 /**
  * Extracts a control cha=
nnel message from buf and adjusts the size of
diff --git a/tests/unit_tests=
/openvpn/test_pkt=2Ec b/tests/unit_tests/openvpn/test_pkt=2Ec
index 9b12bdb=
=2E=2E23f28b2 100644
--- a/tests/unit_tests/openvpn/test_pkt=2Ec
+++ b/test=
s/unit_tests/openvpn/test_pkt=2Ec
@@ -1000,6 +1000,51 @@
     free_tas(&tas=
_server);
 }
 
+/* A reply packet as a server sends it: [opcode | key_id] [=
session id] [reply TLV]=2E */
+static struct buffer
+reply_packet(uint8_t o=
pcode, uint64_t request_id, struct gc_arena *gc)
+{
+    struct buffer buf =
=3D alloc_buf_gc(128, gc);
+    const struct session_id sid =3D { { 1, 2, 3=
, 4, 5, 6, 7, 8 } };
+    const struct probe_reply reply =3D { =2Erequest_i=
d =3D request_id, =2Epriority =3D 3 };
+    assert_true(buf_write_u8(&buf, =
(uint8_t)(opcode << P_OPCODE_SHIFT)));
+    assert_true(session_id_write(&s=
id, &buf));
+    assert_true(probe_reply_write(&buf, &reply));
+    return =
buf;
+}
+
+/* A reply packet is read with its request_id and values=2E */
+=
static void
+test_probe_reply_from_packet(void **ut_state)
+{
+    struct g=
c_arena gc =3D gc_new();
+    struct probe_reply out =3D { 0 };
+
+    stru=
ct buffer buf =3D reply_packet(P_CONTROL_V2, 1003, &gc);
+    assert_true(p=
robe_reply_from_packet(&buf, &out));
+    assert_true(out=2Erequest_id =3D=
=3D 1003);
+    assert_int_equal(out=2Epriority, 3);
+
+    gc_free(&gc);
+=
}
+
+/* Another opcode, or a packet too short for a session id, is no probe=
 reply=2E */
+static void
+test_probe_reply_from_packet_rejects(void **ut_s=
tate)
+{
+    struct gc_arena gc =3D gc_new();
+    struct probe_reply out =
=3D { 0 };
+
+    struct buffer buf =3D reply_packet(P_CONTROL_V1, 1000, &g=
c);
+    assert_false(probe_reply_from_packet(&buf, &out));
+
+    buf =3D =
reply_packet(P_CONTROL_V2, 1000, &gc);
+    buf=2Elen =3D (int)SID_SIZE; /*=
 opcode and all but one session id byte */
+    assert_false(probe_reply_fr=
om_packet(&buf, &out));
+
+    gc_free(&gc);
+}
+
 static void
 test_extrac=
t_control_message(void **ut_state)
 {
@@ -1056,6 +1101,8 @@
         cmocka=
_unit_test(test_control_v2_standalone_tls_auth),
         cmocka_unit_test(=
test_control_v2_standalone_tls_crypt),
         cmocka_unit_test(test_write=
_control_auth_out_buf),
+        cmocka_unit_test(test_probe_reply_from_pac=
ket),
+        cmocka_unit_test(test_probe_reply_from_packet_rejects),
    =
     cmocka_unit_test(test_extract_control_message),
         cmocka_unit_t=
est(test_tlv_write_u16_wire_format),
         cmocka_unit_test(test_tlv_hea=
der_roundtrip),
@@ -1090,6 +1137,8 @@
         cmocka_unit_test(test_probe_=
reply_find_rejects_unknown_mandatory),
         cmocka_unit_test(test_probe=
_reply_find_missing),
         cmocka_unit_test(test_probe_reply_find_reque=
st_tlv),
+        cmocka_unit_test(test_probe_reply_answers),
+        cmoc=
ka_unit_test(test_probe_reply_answers_v6),
         cmocka_unit_test(test_r=
ank_responder_before_nonresponder),
         cmocka_unit_test(test_rank_by_=
priority),
         cmocka_unit_test(test_rank_candidate_band),
diff --git =
a/tests/unit_tests/openvpn/test_probe=2Ec b/tests/unit_tests/openvpn/test_p=
robe=2Ec
index 594132a=2E=2Eadc4cb5 100644
--- a/tests/unit_tests/openvpn/t=
est_probe=2Ec
+++ b/tests/unit_tests/openvpn/test_probe=2Ec
@@ -32,6 +32,7 =
@@
 #include <cmocka=2Eh>
 
 #include "control_msg=2Eh"
+#include "socket_u=
til=2Eh"
 #include "probe=2Eh"
 #include "test_common=2Eh"
 #include "test_=
probe=2Eh"
@@ -505,19 +506,19 @@
 void
 test_probe_timestamp_in_window(void=
 **state)
 {
-    const uint64_t now =3D 1000000;
+    const uint64_t now_s=
ecs =3D 1000000;
     const uint64_t window =3D 30;
 
-    assert_true(prob=
e_timestamp_in_window(now, now, window));
-    assert_true(probe_timestamp_=
in_window(now - window, now, window));
-    assert_true(probe_timestamp_in_=
window(now + window, now, window));
-    assert_false(probe_timestamp_in_wi=
ndow(now - window - 1, now, window));
-    assert_false(probe_timestamp_in_=
window(now + window + 1, now, window));
+    assert_true(probe_timestamp_in=
_window(now_secs, now_secs, window));
+    assert_true(probe_timestamp_in_w=
indow(now_secs - window, now_secs, window));
+    assert_true(probe_timesta=
mp_in_window(now_secs + window, now_secs, window));
+    assert_false(probe=
_timestamp_in_window(now_secs - window - 1, now_secs, window));
+    assert=
_false(probe_timestamp_in_window(now_secs + window + 1, now_secs, window));=

 
     /* a timestamp of 0, and one near the end of the range, must not wr=
ap into
      * the window */
-    assert_false(probe_timestamp_in_window(0=
, now, window));
-    assert_false(probe_timestamp_in_window(UINT64_MAX, no=
w, window));
+    assert_false(probe_timestamp_in_window(0, now_secs, windo=
w));
+    assert_false(probe_timestamp_in_window(UINT64_MAX, now_secs, wind=
ow));
 }
 
 /* A well-formed request with a timestamp inside the window=2E =
*/
@@ -527,12 +528,12 @@
     struct gc_arena gc =3D gc_new();
     struct =
buffer buf =3D alloc_buf_gc(128, &gc);
 
-    const uint64_t now =3D 100000=
0;
-    const struct probe_request in =3D { =2Erequest_id =3D 1, =2Etimesta=
mp =3D now };
+    const uint64_t now_secs =3D 1000000;
+    const struct p=
robe_request in =3D { =2Erequest_id =3D 1, =2Etimestamp =3D now_secs };
   =
  assert_true(probe_request_write(&buf, &in));
 
     struct probe_request =
req =3D { 0 };
-    assert_int_equal(probe_request_check(&buf, now, 30, &re=
q), PROBE_OK);
+    assert_int_equal(probe_request_check(&buf, now_secs, 30=
, &req), PROBE_OK);
     assert_true(req=2Erequest_id =3D=3D 1);
 
     gc_=
free(&gc);
@@ -546,12 +547,12 @@
     struct gc_arena gc =3D gc_new();
    =
 struct buffer buf =3D alloc_buf_gc(128, &gc);
 
-    const uint64_t now =
=3D 1000000;
-    const struct probe_request in =3D { =2Erequest_id =3D 7, =
=2Etimestamp =3D now - 1000 };
+    const uint64_t now_secs =3D 1000000;
+ =
   const struct probe_request in =3D { =2Erequest_id =3D 7, =2Etimestamp =
=3D now_secs - 1000 };
     assert_true(probe_request_write(&buf, &in));
 
=
     struct probe_request req =3D { 0 };
-    assert_int_equal(probe_reques=
t_check(&buf, now, 30, &req), PROBE_STALE);
+    assert_int_equal(probe_req=
uest_check(&buf, now_secs, 30, &req), PROBE_STALE);
     assert_true(req=2E=
request_id =3D=3D 7);
 
     gc_free(&gc);
@@ -719,6 +720,66 @@
     assert=
_int_equal(r[2]=2Eindex, 1);
 }
 
+static struct openvpn_sockaddr
+sockaddr=
_v4(const char *ip, uint16_t port)
+{
+    struct openvpn_sockaddr a;
+    =
CLEAR(a);
+    a=2Eaddr=2Ein4=2Esin_family =3D AF_INET;
+    a=2Eaddr=2Ein4=
=2Esin_port =3D htons(port);
+    assert_int_equal(inet_pton(AF_INET, ip, &=
a=2Eaddr=2Ein4=2Esin_addr), 1);
+    return a;
+}
+
+static struct openvpn_=
sockaddr
+sockaddr_v6(const char *ip, uint16_t port)
+{
+    struct openvpn=
_sockaddr a;
+    CLEAR(a);
+    a=2Eaddr=2Ein6=2Esin6_family =3D AF_INET6;=

+    a=2Eaddr=2Ein6=2Esin6_port =3D htons(port);
+    assert_int_equal(ine=
t_pton(AF_INET6, ip, &a=2Eaddr=2Ein6=2Esin6_addr), 1);
+    return a;
+}
+
=
+/* A reply counts only with the probe's request_id, from the address and p=
ort
+ * the probe went to=2E */
+void
+test_probe_reply_answers(void **stat=
e)
+{
+    const struct probe_reply reply =3D { =2Erequest_id =3D 0x1122334=
455667788 };
+    const struct openvpn_sockaddr dest =3D sockaddr_v4("192=
=2E0=2E2=2E1", 1194);
+
+    struct openvpn_sockaddr from =3D dest;
+    as=
sert_true(probe_reply_answers(&reply, &from, 0x1122334455667788, &dest));
+=
    assert_false(probe_reply_answers(&reply, &from, 0x1122334455667789, &de=
st));
+
+    from =3D sockaddr_v4("192=2E0=2E2=2E1", 1195);
+    assert_fal=
se(probe_reply_answers(&reply, &from, 0x1122334455667788, &dest));
+
+    f=
rom =3D sockaddr_v4("192=2E0=2E2=2E2", 1194);
+    assert_false(probe_reply=
_answers(&reply, &from, 0x1122334455667788, &dest));
+
+    from =3D sockad=
dr_v6("::ffff:192=2E0=2E2=2E1", 1194);
+    assert_false(probe_reply_answer=
s(&reply, &from, 0x1122334455667788, &dest));
+}
+
+void
+test_probe_reply_=
answers_v6(void **state)
+{
+    const struct probe_reply reply =3D { =2Ere=
quest_id =3D 42 };
+    const struct openvpn_sockaddr dest =3D sockaddr_v6(=
"2001:db8::1", 1194);
+
+    struct openvpn_sockaddr from =3D sockaddr_v6("=
2001:db8::1", 1194);
+    assert_true(probe_reply_answers(&reply, &from, 42=
, &dest));
+
+    from =3D sockaddr_v6("2001:db8::2", 1194);
+    assert_fa=
lse(probe_reply_answers(&reply, &from, 42, &dest));
+
+    from =3D sockadd=
r_v6("2001:db8::1", 1195);
+    assert_false(probe_reply_answers(&reply, &f=
rom, 42, &dest));
+}
+
 /* Responders rank ahead of non-responders regardle=
ss of index order=2E */
 void
 test_rank_responder_before_nonresponder(void=
 **state)
diff --git a/tests/unit_tests/openvpn/test_probe=2Eh b/tests/unit=
_tests/openvpn/test_probe=2Eh
index 8859ede=2E=2E8558dc6 100644
--- a/tests=
/unit_tests/openvpn/test_probe=2Eh
+++ b/tests/unit_tests/openvpn/test_prob=
e=2Eh
@@ -78,6 +78,10 @@
 
 void test_probe_reply_find_request_tlv(void **s=
tate);
 
+void test_probe_reply_answers(void **state);
+
+void test_probe_r=
eply_answers_v6(void **state);
+
 void test_rank_responder_before_nonrespon=
der(void **state);
 
 void test_rank_by_priority(void **state);

-- 
To vie=
w, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747?usp=3Demail
To uns=
ubscribe, or for help writing mail filters, visit https://gerrit=2Eopenvpn=
=2Enet/settings?usp=3Demail

Gerrit-MessageType: merged
Gerrit-Project: ope=
nvpn
Gerrit-Branch: master
Gerrit-Change-Id: I5a7e9e13b9f9548b7ff717daae2b4=
a9cde3c06f2
Gerrit-Change-Number: 1747
Gerrit-PatchSet: 45
Gerrit-Owner: Le=
v Stipakov <lstipakov@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-open=
vpn@rfc2549=2Eorg>
Gerrit-Reviewer: Ralf Lici <ralf@mandelbit=2Ecom>
Gerrit=
-Reviewer: Steffan Karger <steffan@karger=2Eme>
Gerrit-CC: openvpn-devel <o=
penvpn-devel@lists=2Esourceforge=2Enet>

--jVxoF0www3Q=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>submitted</strong> this change=2E</p><p><a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/1747?usp=3Demail">View Change</a></p><div style=3D"w=
hite-space:pre-wrap"></div><pre class=3D"blocks" style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;">probe: Add --server-probe to order=
 client remotes by probe<br><br>With --server-probe, a client sends a probe=
 request to its UDP remotes<br>before the first connection and reorders the=
 connection list by the<br>replies, so the best server is tried first=2E Of=
f by default=2E<br><br>The probe phase lives in probe_client=2Ec behind one=
 call from init=2Ec=2E<br>Each remote is probed at its first resolved addre=
ss, from one UDP socket<br>per address family with the connection socket&#3=
9;s options (--bind-dev,<br>--mark, socket flags, buffer sizes)=2E Entries =
that resolve to the same<br>address and port share one probe and its reply=
=2E<br><br>A reply is accepted only from the probed address and port, and o=
nly if<br>it echoes that probe&#39;s request_id, which is random per probe=
=2E The probes<br>set probe_only, as the client never continues a handshake=
 from a reply=2E<br><br>probe_reply_from_packet() goes into ssl_pkt=2Ec wit=
h the other packet<br>framing, and the reply checks into probe_reply_answer=
s() in probe=2Ec, so<br>both can be unit tested=2E<br><br>--server-probe is=
 rejected with --tls-server=2E Probing is skipped while<br>any UDP remote u=
ses --tls-auth, --tls-crypt or --tls-crypt-v2, until the<br>probes are wrap=
ped, and with --ip-remote-hint or --remote-random-hostname=2E<br><br>One wa=
ve carries at most 32 probes, 5 ms apart=2E We wait for the first<br>reply,=
 then listen until 50 ms after it, or after the last probe if that<br>was s=
ent later=2E The whole run never takes more than half a second=2E On<br>Win=
dows the run asks for a 1 ms timer resolution, as the default ~15=2E6 ms<br=
>tick is coarser than both intervals; CMake now links winmm for that, as<br=
>autotools already did=2E<br><br>A connection list is probed once, also whe=
n no server answered:<br>reconnects and SIGUSR1 keep the probed order, a SI=
GHUP probes the<br>reloaded list again=2E<br><br>Small helpers: openvpn_fd_=
isset() in fdmisc=2Eh, the counterpart of<br>openvpn_fd_set() without a sig=
n conversion, and protect_fd_nonlocal() is<br>exported so the probe sockets=
 on Android stay out of the tunnel=2E<br><br>probe=2Ec now sees the global =
now through socket_util=2Eh, so the arguments<br>of that name become now_se=
cs=2E<br><br>Left for follow-ups: binding the probe sockets like a locally =
bound<br>connection socket (until then probing is skipped if any remote bin=
ds),<br>round-trip time and the latency margin, control-channel wrapping, a=
<br>second wave for remotes beyond the first, and continuing the handshake<=
br>from the CONTROL_V2 replies without HARD_RESETs=2E<br><br>Change-Id: I5a=
7e9e13b9f9548b7ff717daae2b4a9cde3c06f2<br>Signed-off-by: Lev Stipakov &lt;l=
ev@openvpn=2Enet&gt;<br>Acked-by: Steffan Karger &lt;steffan@karger=2Eme&gt=
;<br>Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747<br>Message=
-Id: &lt;20261223122941=2E6316-1-gert@greenie=2Emuc=2Ede&gt;<br>URL: https:=
//www=2Email-archive=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/msg42900=
=2Ehtml<br>Signed-off-by: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>-=
--<br>M CMakeLists=2Etxt<br>M doc/man-sections/client-options=2Erst<br>M sr=
c/openvpn/Makefile=2Eam<br>M src/openvpn/fdmisc=2Eh<br>M src/openvpn/init=
=2Ec<br>M src/openvpn/options=2Ec<br>M src/openvpn/options=2Eh<br>M src/ope=
nvpn/probe=2Ec<br>M src/openvpn/probe=2Eh<br>A src/openvpn/probe_client=2Ec=
<br>A src/openvpn/probe_client=2Eh<br>M src/openvpn/socket=2Ec<br>M src/ope=
nvpn/socket=2Eh<br>M src/openvpn/ssl_pkt=2Ec<br>M src/openvpn/ssl_pkt=2Eh<b=
r>M tests/unit_tests/openvpn/test_pkt=2Ec<br>M tests/unit_tests/openvpn/tes=
t_probe=2Ec<br>M tests/unit_tests/openvpn/test_probe=2Eh<br>18 files change=
d, 930 insertions(+), 25 deletions(-)<br><br></pre>
<pre style=3D"font-fami=
ly: monospace,monospace; white-space: pre-wrap;"><span>diff --git a/CMakeLi=
sts=2Etxt b/CMakeLists=2Etxt</span><br><span>index 97aa81b=2E=2E81d100c 100=
644</span><br><span>--- a/CMakeLists=2Etxt</span><br><span>+++ b/CMakeLists=
=2Etxt</span><br><span>@@ -358,7 +358,8 @@</span><br><span>         if (WIN=
32)</span><br><span>             target_link_libraries(${target} PUBLIC</sp=
an><br><span>                 ws2_32=2Elib crypt32=2Elib fwpuclnt=2Elib iph=
lpapi=2Elib</span><br><span style=3D"color: hsl(0, 100%, 40%);">-          =
      wininet=2Elib setupapi=2Elib rpcrt4=2Elib wtsapi32=2Elib ncrypt=2Elib=
 bcrypt=2Elib)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
           wininet=2Elib setupapi=2Elib rpcrt4=2Elib wtsapi32=2Elib ncrypt=
=2Elib bcrypt=2Elib</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
                winmm=2Elib)</span><br><span>         endif ()</span><br><s=
pan> </span><br><span>     endif ()</span><br><span>@@ -581,6 +582,8 @@</sp=
an><br><span>     src/openvpn/pool=2Eh</span><br><span>     src/openvpn/pro=
be=2Ec</span><br><span>     src/openvpn/probe=2Eh</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    src/openvpn/probe_client=2Ec</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    src/openvpn/probe_client=2Eh=
</span><br><span>     src/openvpn/proto=2Ec</span><br><span>     src/openvp=
n/proto=2Eh</span><br><span>     src/openvpn/proxy=2Ec</span><br><span>diff=
 --git a/doc/man-sections/client-options=2Erst b/doc/man-sections/client-op=
tions=2Erst</span><br><span>index 16309f9=2E=2E4960308 100644</span><br><sp=
an>--- a/doc/man-sections/client-options=2Erst</span><br><span>+++ b/doc/ma=
n-sections/client-options=2Erst</span><br><span>@@ -601,6 +601,37 @@</span>=
<br><span>   seconds for a response before trying the next server=2E The de=
fault value</span><br><span>   is :code:`120`=2E This timeout includes prox=
y and TCP connect timeouts=2E</span><br><span> </span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+--server-probe</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+  Before the first connection attempt, probe the con=
figured UDP remotes</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
  out-of-band and reorder the connection list based on the replies=2E</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+  A small probe message is sent to the first=
 resolved address of each UDP</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+  remote, and each answering server replies with its advertised p=
riority</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  and weight=
=2E Servers that answered are tried before those that did not,</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+  grouped by priority (lowest fi=
rst); within a priority group, servers are</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+  picked by weighted-random selection, as in DNS SRV=
 records=2E All other</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+  remotes, including TCP ones and those behind a SOCKS proxy, follow in</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+  their configured or=
der=2E A reply counts only if it comes from the address</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+  and port the probe went to=2E</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+  No remote is probed if any UDP remote uses c=
ontrol-channel wrapping</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+  (``--tls-auth``, ``--tls-crypt`` or ``--tls-crypt-v2``), which the pr=
obe</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  does not suppo=
rt yet, or binds a local address (``--local``,</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+  ``--lport``, ``--bind``, or by default without=
 ``--client``, ``--pull``</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+  or ``--nobind``), nor with ``--ip-remote-hint`` or</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+  ``--remote-random-hostname``=2E</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+  At most 32 addresses are probed; furthe=
r remotes are not=2E The probes go</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+  out 5 ms apart=2E Replies are collected until 50 ms after =
the first reply,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  o=
r after the final probe if that was sent later, so probing usually</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+  delays the first connectio=
n attempt by the time needed to resolve each</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+  remote plus a few tens of milliseconds=2E Withou=
t any reply, it waits half</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+  a second; the probing itself never takes longer=2E Probing runs on=
ce per</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  configurati=
on, before its first connection: reconnects and SIGUSR1</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+  restarts keep the probed order, also =
when nothing could be probed or no</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+  server answered, and a SIGHUP probes again=2E Ordering by =
probe replaces</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  any=
 order that ``--remote-random`` produced=2E</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+</span><br><span> --static-challenge args</span><br=
><span>   Enable static challenge/response protocol</span><br><span> </span=
><br><span>diff --git a/src/openvpn/Makefile=2Eam b/src/openvpn/Makefile=2E=
am</span><br><span>index 4c8edea=2E=2E1477e11 100644</span><br><span>--- a/=
src/openvpn/Makefile=2Eam</span><br><span>+++ b/src/openvpn/Makefile=2Eam</=
span><br><span>@@ -122,6 +122,7 @@</span><br><span> 	plugin=2Ec plugin=2Eh =
\</span><br><span> 	pool=2Ec pool=2Eh \</span><br><span> 	probe=2Ec probe=
=2Eh \</span><br><span style=3D"color: hsl(120, 100%, 40%);">+	probe_client=
=2Ec probe_client=2Eh \</span><br><span> 	proto=2Ec proto=2Eh \</span><br><=
span> 	proxy=2Ec proxy=2Eh \</span><br><span> 	ps=2Ec ps=2Eh \</span><br><s=
pan>diff --git a/src/openvpn/fdmisc=2Eh b/src/openvpn/fdmisc=2Eh</span><br>=
<span>index 732427b=2E=2Eb5079bc 100644</span><br><span>--- a/src/openvpn/f=
dmisc=2Eh</span><br><span>+++ b/src/openvpn/fdmisc=2Eh</span><br><span>@@ -=
48,6 +48,18 @@</span><br><span>     FD_SET(fd, setp);</span><br><span> #end=
if</span><br><span> }</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* FD_ISSET() for=
 an fd that was added with openvpn_fd_set() */</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+static inline bool</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+openvpn_fd_isset(socket_descriptor_t fd, const fd=
_set *setp)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+#ifndef _WIN32</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    return FD_ISSET((unsigned i=
nt)fd, setp); /* see openvpn_fd_set() */</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+#else</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    return FD_ISSET(fd, setp);</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+#endif</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><s=
pan> #undef FD_SET /* prevent direct use of FD_SET() */</span><br><span> </=
span><br><span> #endif        /* FD_MISC_H */</span><br><span>diff --git a/=
src/openvpn/init=2Ec b/src/openvpn/init=2Ec</span><br><span>index 44137ec=
=2E=2E4737ec4 100644</span><br><span>--- a/src/openvpn/init=2Ec</span><br><=
span>+++ b/src/openvpn/init=2Ec</span><br><span>@@ -47,6 +47,7 @@</span><br=
><span> #include &quot;ssl_ncp=2Eh&quot;</span><br><span> #include &quot;tl=
s_crypt=2Eh&quot;</span><br><span> #include &quot;forward=2Eh&quot;</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+#include &quot;probe_client=
=2Eh&quot;</span><br><span> #include &quot;auth_token=2Eh&quot;</span><br><=
span> #include &quot;mss=2Eh&quot;</span><br><span> #include &quot;mudp=2Eh=
&quot;</span><br><span>@@ -4370,6 +4371,14 @@</span><br><span>         }</s=
pan><br><span>     }</span><br><span> </span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    /* Probe configured remotes and reorder them best-fi=
rst (--server-probe);</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+     * no-op otherwise=2E Must run before next_connection_entry() picks a=
 remote=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    cl=
ient_probe_and_order_remotes(c);</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    if (IS_SIG(c))</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
      goto sig;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span> =
    /* Resets all values to the initial values from the config where needed=
 */</span><br><span>     pre_connect_restore(&amp;c-&gt;options, &amp;c-&gt=
;c2=2Egc);</span><br><span> </span><br><span>diff --git a/src/openvpn/optio=
ns=2Ec b/src/openvpn/options=2Ec</span><br><span>index fb71d92=2E=2E01e48ff=
 100644</span><br><span>--- a/src/openvpn/options=2Ec</span><br><span>+++ b=
/src/openvpn/options=2Ec</span><br><span>@@ -159,6 +159,8 @@</span><br><spa=
n>     &quot;                      udp6, tcp6-server, tcp6-client\n&quot;</=
span><br><span>     &quot;--proto-force p : only consider protocol p in lis=
t of connection profiles=2E\n&quot;</span><br><span>     &quot;            =
      p =3D udp or tcp\n&quot;</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    &quot;--server-probe  : For client, probe the UDP remotes be=
fore connecting and\n&quot;</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    &quot;                  try them best-first=2E\n&quot;</span><b=
r><span>     &quot;--connect-retry n [m] : For client, number of seconds to=
 wait between\n&quot;</span><br><span>     &quot;                  connecti=
on retries (default=3D%d)=2E On repeated retries\n&quot;</span><br><span>  =
   &quot;                  the wait time is exponentially increased to a ma=
ximum of m\n&quot;</span><br><span>@@ -1994,6 +1996,11 @@</span><br><span> =
        msg(M_USAGE, &quot;OpenVPN configuration must use either --tls-serv=
er or --tls-client&quot;);</span><br><span>     }</span><br><span> </span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    if (options-&gt;tls_ser=
ver &amp;&amp; options-&gt;server_probe)</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+        msg(M_USAGE, &quot;--server-probe can only be used with --tl=
s-client or --client&quot;);</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</spa=
n><br><span>     if (options-&gt;ssl_flags &amp; (SSLF_CLIENT_CERT_NOT_REQU=
IRED | SSLF_CLIENT_CERT_OPTIONAL))</span><br><span>     {</span><br><span> =
        msg(M_WARN, &quot;WARNING: POTENTIALLY DANGEROUS OPTION &quot;</spa=
n><br><span>@@ -4944,6 +4951,11 @@</span><br><span>         VERIFY_PERMISSI=
ON(OPT_P_GENERAL);</span><br><span>         options-&gt;mtu_test =3D true;<=
/span><br><span>     }</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    else if (streq(p[0], &quot;server-probe&quot;) &amp;&amp; !p[1])</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+        VERIFY_PERMISSION(OPT_P_GENER=
AL);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        options=
-&gt;server_probe =3D true;</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    }</span><br><span>     else if (streq(p[0], &quot;nice&quot;) &=
amp;&amp; p[1] &amp;&amp; !p[2])</span><br><span>     {</span><br><span>   =
      VERIFY_PERMISSION(OPT_P_NICE);</span><br><span>diff --git a/src/openv=
pn/options=2Eh b/src/openvpn/options=2Eh</span><br><span>index 0112c5f=2E=
=2E466b79b 100644</span><br><span>--- a/src/openvpn/options=2Eh</span><br><=
span>+++ b/src/openvpn/options=2Eh</span><br><span>@@ -204,6 +204,7 @@</spa=
n><br><span>     int len;</span><br><span>     int current;</span><br><span=
>     struct connection_entry **array;</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    bool probed; /* --server-probe has seen this list */=
</span><br><span> };</span><br><span> </span><br><span> struct remote_list<=
/span><br><span>@@ -341,6 +342,8 @@</span><br><span> </span><br><span>     =
bool mtu_test;</span><br><span> </span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    bool server_probe; /* client: probe remotes (--server-prob=
e) and connect best-first */</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+</span><br><span>     bool mlock;</span><br><span> </span><br><spa=
n>     int keepalive_ping; /* a proxy for ping/ping-restart */</span><br><s=
pan>diff --git a/src/openvpn/probe=2Ec b/src/openvpn/probe=2Ec</span><br><s=
pan>index 138853d=2E=2Ed4b3002 100644</span><br><span>--- a/src/openvpn/pro=
be=2Ec</span><br><span>+++ b/src/openvpn/probe=2Ec</span><br><span>@@ -29,6=
 +29,7 @@</span><br><span> #include &quot;probe=2Eh&quot;</span><br><span> =
#include &quot;control_msg=2Eh&quot;</span><br><span> #include &quot;intege=
r=2Eh&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#include=
 &quot;socket_util=2Eh&quot;</span><br><span> </span><br><span> bool</span>=
<br><span> probe_request_write(struct buffer *buf, const struct probe_reque=
st *r)</span><br><span>@@ -155,23 +156,30 @@</span><br><span> }</span><br><=
span> </span><br><span> bool</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-probe_timestamp_in_window(uint64_t probe_ts, uint64_t now, uint64_t =
window_secs)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+probe_t=
imestamp_in_window(uint64_t probe_ts, uint64_t now_secs, uint64_t window_se=
cs)</span><br><span> {</span><br><span>     /* both clocks are unsigned and=
 either may be ahead, so subtract the</span><br><span>      * smaller from =
the larger rather than letting the difference wrap */</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-    uint64_t diff =3D (now &gt; probe_ts) ?=
 (now - probe_ts) : (probe_ts - now);</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    uint64_t diff =3D (now_secs &gt; probe_ts) ? (now_sec=
s - probe_ts) : (probe_ts - now_secs);</span><br><span>     return diff &lt=
;=3D window_secs;</span><br><span> }</span><br><span> </span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+bool</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+probe_reply_answers(const struct probe_reply *reply, co=
nst struct openvpn_sockaddr *from,</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+                    uint64_t request_id, const struct openvp=
n_sockaddr *dest)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    return reply-&gt=
;request_id =3D=3D request_id &amp;&amp; addr_port_match(from, dest);</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span> enum probe_verdict</spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">-probe_request_check(struct=
 buffer *payload, uint64_t now, uint64_t window_secs,</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+probe_request_check(struct buffer *payloa=
d, uint64_t now_secs, uint64_t window_secs,</span><br><span>               =
      struct probe_request *req)</span><br><span> {</span><br><span>     if=
 (!probe_request_find(payload, req))</span><br><span>     {</span><br><span=
>         return PROBE_INVALID;</span><br><span>     }</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-    return probe_timestamp_in_window(req-&=
gt;timestamp, now, window_secs) ? PROBE_OK : PROBE_STALE;</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    return probe_timestamp_in_window(=
req-&gt;timestamp, now_secs, window_secs) ? PROBE_OK : PROBE_STALE;</span><=
br><span> }</span><br><span> </span><br><span> /* Base ordering: responders=
 before non-responders, then by priority (lower</span><br><span>diff --git =
a/src/openvpn/probe=2Eh b/src/openvpn/probe=2Eh</span><br><span>index aa3f4=
34=2E=2E8c065f19 100644</span><br><span>--- a/src/openvpn/probe=2Eh</span><=
br><span>+++ b/src/openvpn/probe=2Eh</span><br><span>@@ -175,11 +175,11 @@<=
/span><br><span>  * proper clock synchronisation, so it cannot be tight=2E<=
/span><br><span>  *</span><br><span>  * @param probe_ts     the timestamp f=
rom the probe request, UNIX seconds</span><br><span style=3D"color: hsl(0, =
100%, 40%);">- * @param now          the current time, UNIX seconds</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+ * @param now_secs     the =
current time, UNIX seconds</span><br><span>  * @param window_secs  the larg=
est difference allowed, in either direction</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">- * @return true if probe_ts and now are no more than =
window_secs apart</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *=
 @return true if probe_ts and now_secs are no more than window_secs apart</=
span><br><span>  */</span><br><span style=3D"color: hsl(0, 100%, 40%);">-bo=
ol probe_timestamp_in_window(uint64_t probe_ts, uint64_t now, uint64_t wind=
ow_secs);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+bool probe=
_timestamp_in_window(uint64_t probe_ts, uint64_t now_secs, uint64_t window_=
secs);</span><br><span> </span><br><span> /* How far a probe request&#39;s =
timestamp may be from ours for the request to</span><br><span>  * count as =
current=2E The protocol leaves this to the server and gives 10</span><br><s=
pan>@@ -188,6 +188,21 @@</span><br><span>  * budget the server keeps for st=
ale requests=2E */</span><br><span> #define PROBE_TIMESTAMP_WINDOW 60</span=
><br><span> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+struct =
openvpn_sockaddr;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+/**</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+ * Does a reply answer a probe? It mu=
st echo the probe&#39;s request_id and come</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+ * from the address and port the probe went to=2E</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+ * @param reply       the received pro=
be reply</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * @param f=
rom        where the reply came from</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+ * @param request_id  the probe&#39;s request_id</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+ * @param dest        where t=
he probe went</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * @re=
turn true if the reply answers that probe</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+ */</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+bool probe_reply_answers(const struct probe_reply *reply, const struc=
t openvpn_sockaddr *from,</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+                         uint64_t request_id, const struct openvpn_so=
ckaddr *dest);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</spa=
n><br><span> /** what probe_request_check() made of a received message */</=
span><br><span> enum probe_verdict</span><br><span> {</span><br><span>@@ -2=
07,13 +222,13 @@</span><br><span>  * do instead is left to the caller, whic=
h also builds the reply=2E</span><br><span>  *</span><br><span>  * @param p=
ayload      the message payload, consumed as it is read</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">- * @param now          the current time, =
UNIX seconds</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * @par=
am now_secs     the current time, UNIX seconds</span><br><span>  * @param w=
indow_secs  the largest difference allowed, in either direction</span><br><=
span>  * @param req          filled with the probe request unless the verdi=
ct is</span><br><span>  *                     PROBE_INVALID, so that a repl=
y can echo its request_id</span><br><span>  * @return what the payload turn=
ed out to be</span><br><span>  */</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-enum probe_verdict probe_request_check(struct buffer *payload, =
uint64_t now, uint64_t window_secs,</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+enum probe_verdict probe_request_check(struct buffer *paylo=
ad, uint64_t now_secs, uint64_t window_secs,</span><br><span>              =
                          struct probe_request *req);</span><br><span> </sp=
an><br><span> /**</span><br><span>diff --git a/src/openvpn/probe_client=2Ec=
 b/src/openvpn/probe_client=2Ec</span><br><span>new file mode 100644</span>=
<br><span>index 0000000=2E=2Ef65a9f7</span><br><span>--- /dev/null</span><b=
r><span>+++ b/src/openvpn/probe_client=2Ec</span><br><span>@@ -0,0 +1,625 @=
@</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/*</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+ *  OpenVPN -- An application to se=
curely tunnel IP networks</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+ *             over a single TCP/UDP port, with support for SSL/TLS-b=
ased</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *             =
session authentication and key exchange,</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+ *             packet encryption, packet authenticatio=
n, and</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *           =
  packet compression=2E</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+ *</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  Copyright=
 (C) 2002-2026 OpenVPN Inc &lt;sales@openvpn=2Enet&gt;</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+ *  This program is free software; you can redistribute i=
t and/or modify</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  =
it under the terms of the GNU General Public License version 2</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+ *  as published by the Free Sof=
tware Foundation=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
 *</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  This program =
is distributed in the hope that it will be useful,</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+ *  but WITHOUT ANY WARRANTY; without even t=
he implied warranty of</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+ *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE=2E  See the</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  GNU General Public L=
icense for more details=2E</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+ *</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  You sh=
ould have received a copy of the GNU General Public License along</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+ *  with this program; if not=
, see &lt;https://www=2Egnu=2Eorg/licenses/&gt;=2E</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+ */</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#ifd=
ef HAVE_CONFIG_H</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#in=
clude &quot;config=2Eh&quot;</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+#endif</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+#include &quot;syshead=
=2Eh&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+#ifdef _WIN32</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+#include &lt;timeapi=2Eh&gt; /* ti=
meBeginPeriod() */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#=
endif</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+#include &quot;probe_client=2Eh&q=
uot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#include &quot;=
openvpn=2Eh&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#i=
nclude &quot;probe=2Eh&quot;</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+#include &quot;ssl_pkt=2Eh&quot;</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+#include &quot;session_id=2Eh&quot;</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+#include &quot;socket=2Eh&quot;</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+#include &quot;socket_uti=
l=2Eh&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#include=
 &quot;resolve=2Eh&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+#include &quot;otime=2Eh&quot;</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+#include &quot;fdmisc=2Eh&quot;</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+#include &quot;crypto=2Eh&quot;</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+#include &quot;error=2Eh&quot;</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+#include &quot;memdbg=2Eh&quot;</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+/* Ceiling on the whole probe phase, however the=
 cut-off below falls=2E It is</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+ * also how long we wait when no remote answers=2E */</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+#define PROBE_WINDOW_MS 500</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+/* Gap between two consecutive probe tran=
smissions=2E Probes go out spread rather</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+ * than back to back, so a long remote list does not a=
rrive at the first hop as</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+ * one burst=2E The gap is not idle: replies are collected during it=
=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#define PROBE=
_SPACING_MS 5</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+/* How long we keep liste=
ning after the first reply, or after the final probe</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+ * sent if that came later=2E Until the f=
irst reply we wait for one, up to the</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+ * window; after it the other remotes get this long to be=
 comparable=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#d=
efine PROBE_CUTOFF_MS 50</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* Most probes=
 sent in one wave=2E Remotes beyond it are not probed and keep</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+ * their configured order behind=
 the ones that answered=2E */</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+#define PROBE_WAVE_MAX 32</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* =
One probe socket per address family in use=2E */</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+#define PROBE_AF_V4    0</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+#define PROBE_AF_V6    1</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+#define PROBE_AF_COUNT 2</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+/* [opcode | key_id] [client session id] [probe re=
quest TLV] */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#defin=
e PROBE_PACKET_LEN (1 + SID_SIZE + CTRL_MSG_TLV_HEADER_LEN + PROBE_REQUEST_=
LEN)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+/* One probe, to an address and po=
rt=2E Connection entries that resolve to the</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+ * same address and port share it=2E */</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+struct probe</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    struct openvpn_sockaddr dest;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    socklen_t destlen;</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    bool sent;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    bool answered;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    uint64_t request_id; /* random, so a =
reply cannot be forged without having</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+                          * seen the probe */</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    struct probe_reply reply;</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+};</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+struct probe_run</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 socket_descriptor_t sd[PROBE_AF_COUNT]; /* SOCKET_UNDEFINED if that AF is =
unavailable */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    s=
truct probe *probes;</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    int n_probes;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   int pending; /* probes sent and not answered yet */</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    struct session_id client_sid;</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    struct probe_request r=
eq;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    uint8_t pack=
et[PROBE_PACKET_LEN];</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    struct timeval last_send;   /* when the most recent probe went out */=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct timeval =
first_reply; /* arrival of the first reply */</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    bool got_reply;             /* first_reply is=
 set */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct t=
imeval window_end;  /* ceiling for the whole run */</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+};</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/*=
 Windows waits in ~15=2E6 ms ticks by default, coarser than the 5 ms spacin=
g</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * and the 50 ms c=
ut-off (32 gaps would take the whole window), so ask for 1 ms</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+ * during the run=2E Returns whet=
her it was raised, for</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+ * probe_timer_resolution_end()=2E */</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+static bool</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+probe_timer_resolution_begin(void)</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+#ifdef _WIN32</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    return timeBeginPeriod(1) =3D=3D TIMERR_NOERROR;</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+#else</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    return false;</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+#endif</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+static void</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+probe_timer_resolution_end(bool raise=
d)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+#ifdef _WIN32</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    if (raised)</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+        timeEndPeriod(1);</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+#else</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    (v=
oid)raised;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#endif</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+/* dest =3D base + ms */</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+static void</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+probe_tv_add_ms(struct timeval *dest, const struct timeval *b=
ase, long ms)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    dest-&gt;tv_sec =3D =
base-&gt;tv_sec + ms / 1000;</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    dest-&gt;tv_usec =3D base-&gt;tv_usec + (ms % 1000) * 1000;</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (dest-&gt;tv_us=
ec &gt;=3D 1000000)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        dest-&=
gt;tv_sec +=3D 1;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
      dest-&gt;tv_usec -=3D 1000000;</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+/* Is a strictly before b? */</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+static bool</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+probe_tv_before(const struct tim=
eval *a, const struct timeval *b)</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
return (a-&gt;tv_sec !=3D b-&gt;tv_sec) ? (a-&gt;tv_sec &lt; b-&gt;tv_sec) =
: (a-&gt;tv_usec &lt; b-&gt;tv_usec);</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* af is an int so =
callers can pass addrinfo::ai_family without a narrowing</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+ * conversion=2E */</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+static int</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+probe_af_index(int af)</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    return (af =3D=3D AF_INET6) ? PROBE_AF_V6 : PROBE_AF_V4;</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+/* Can this entry be probed? Only a direct UDP remote can =
answer=2E CE_DISABLED</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+ * entries are skipped by next_connection_entry(), so probing them would =
rank a</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * remote we =
are never going to use=2E */</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+static bool</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+probe_eligible(const struct connection_entry *ce)</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    return ce-&gt;remote &amp;&amp; proto_is_udp(ce-&gt;proto)=
 &amp;&amp; !ce-&gt;socks_proxy_server</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+           &amp;&amp; !(ce-&gt;flags &amp; CE_DISABLED);=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+/* Send probe p, under a fresh random request_id=2E The =
packet is the</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * pla=
intext</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *   [opcode =
| key_id=3D0] [client session id] [probe request TLV]</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+ * that tls_wrap_control_v2_standalone() =
builds on the server, minus the</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+ * control-channel wrapping, which is a follow-up=2E */</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+static bool</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+probe_send(struct probe_run *run, s=
truct probe *p)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    const socket_descr=
iptor_t sd =3D run-&gt;sd[probe_af_index(p-&gt;dest=2Eaddr=2Esa=2Esa_family=
)];</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (sd =3D=
=3D SOCKET_UNDEFINED)</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        retu=
rn false; /* family not probed, see probe_sockets_open() */</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    struct buffer probe;</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    buf_set_write(&amp;probe, run-&gt;packet, sizeof(run-&gt;pa=
cket));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (!ran=
d_bytes((uint8_t *)&amp;p-&gt;request_id, sizeof(p-&gt;request_id)))</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+        msg(D_LOW, &quot;server-probe: n=
o randomness available for a probe&quot;);</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+        return false;</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    run-&gt;req=2Erequest_id =3D p-&gt;request_id;</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    if (!buf_write_u8(&amp;probe,=
 (uint8_t)(P_CONTROL_V2 &lt;&lt; P_OPCODE_SHIFT))</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+        || !session_id_write(&amp;run-&gt;cli=
ent_sid, &amp;probe) || !probe_request_write(&amp;probe, &amp;run-&gt;req))=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+        msg(D_LOW, &quot;server-p=
robe: could not build a probe&quot;);</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+        return false;</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    ASSERT(BLEN(&amp;probe) =3D=3D (int)PROBE_PACKET_LEN);</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    if (sendto(sd, (const char *)BPTR(&amp;probe)=
, PROBE_PACKET_LEN, 0,</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+               (const struct sockaddr *)&amp;p-&gt;dest, p-&gt;destlen)<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+        &lt; 0)</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+        msg(D_LOW | M_ERRNO, &quot;ser=
ver-probe: probe send failed&quot;);</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+        return false;</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    openvpn_gettimeofday(&amp;run-&gt;last_send, NULL);</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    p-&gt;sent =3D true;</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    run-&gt;pending++;</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    return true;</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+/* Return the probe to addr, adding one if there is none yet, or N=
ULL if the</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * wave i=
s full=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static =
struct probe *</span><br><span style=3D"color: hsl(120, 100%, 40%);">+probe=
_add(struct probe_run *run, const struct sockaddr *addr, socklen_t addrlen)=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    struct openvpn_sockaddr dest;</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    CLEAR(dest);</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    memcpy(&amp;dest, addr=
, (size_t)addrlen);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    for (int k =3D 0; k &lt; run-&gt;n_probes; k++)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+        if (addr_port_match(&amp;run-&gt;probes[k]=2Ede=
st, &amp;dest))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            re=
turn &amp;run-&gt;probes[k];</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+        }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (run-&gt=
;n_probes =3D=3D PROBE_WAVE_MAX)</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
       return NULL;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct pro=
be *p =3D &amp;run-&gt;probes[run-&gt;n_probes++];</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    *p =3D (struct probe){ =2Edest =3D dest,=
 =2Edestlen =3D addrlen };</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    return p;</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+/* Open a probe socket for each addr=
ess family in use, with the socket options</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+ * of the connection socket=2E Returns the number of=
 sockets opened=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+static int</span><br><span style=3D"color: hsl(120, 100%, 40%);">+probe_s=
ockets_open(struct probe_run *run, const bool need[PROBE_AF_COUNT], const s=
truct options *o)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    static const int=
 families[PROBE_AF_COUNT] =3D { AF_INET, AF_INET6 };</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    const struct socket_buffer_size sbs =
=3D { =2Ercvbuf =3D o-&gt;rcvbuf, =2Esndbuf =3D o-&gt;sndbuf };</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    int opened =3D 0;</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    for (int i =3D 0; i &lt; PROBE_AF_COUNT; i++=
)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+        if (!need[i])</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+            continue;</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+        run-&gt;sd[i] =3D create_socket_udp_conf=
igured((sa_family_t)families[i], o-&gt;sockflags, &amp;sbs,</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+                                   =
               o-&gt;mark, o-&gt;bind_dev, NULL, false, true);</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+        if (run-&gt;sd[i] =3D=3D=
 SOCKET_UNDEFINED)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
       {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+           =
 msg(D_LOW, &quot;server-probe: no usable %s socket, not probing %s remotes=
&quot;,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            =
    addr_family_name(families[i]), addr_family_name(families[i]));</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+            continue;</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+        /* select() can report a dat=
agram that is then dropped, e=2Eg=2E for a bad</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+         * checksum, so a blocking recvfrom() co=
uld wait past the deadline=2E */</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+        set_nonblock(run-&gt;sd[i]);</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+#ifdef TARGET_ANDROID</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        /* Keep the probes out of the tun=
nel=2E Done before the wave is timed,</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+         * as the call waits for the GUI=2E A local peer =
is not protected, so</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+         * pass a non-local one=2E */</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+        for (int k =3D 0; k &lt; run-&gt;n_probes; k++)<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+        {</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+            const struct socka=
ddr *sa =3D &amp;run-&gt;probes[k]=2Edest=2Eaddr=2Esa;</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+            if (probe_af_index(sa-&gt;sa=
_family) =3D=3D i &amp;&amp; !addr_local(sa))</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+            {</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+                protect_fd_nonlocal(run-&gt;sd[i], sa);=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+                bre=
ak;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            }</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+        opened++;</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    return opened;</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+static void</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+probe_sockets_close(struct probe=
_run *run)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    for (int i =3D 0; i &lt=
; PROBE_AF_COUNT; i++)</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        if =
(run-&gt;sd[i] !=3D SOCKET_UNDEFINED)</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+        {</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+            openvpn_close_socket(run-&gt;sd[i]);</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+            run-&gt;sd[i] =3D SOCKET_U=
NDEFINED;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        }<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+/* Record a received datagram if it answers one of our probes, from the=
 address</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * and port=
 that probe went to=2E */</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+static void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+pr=
obe_handle_reply(struct probe_run *run, const uint8_t *data, int len,</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+                   const =
struct openvpn_sockaddr *from)</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    str=
uct buffer buf;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
buf_set_read(&amp;buf, data, (size_t)len);</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    struct probe_reply reply;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    if (!probe_reply_from_packet(&amp;buf=
, &amp;reply))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        return;</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    for (int k =3D 0; k &lt; run-&gt;n_probes; k++)</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+        struct probe *p =3D &amp;run-&=
gt;probes[k];</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
  if (p-&gt;sent &amp;&amp; !p-&gt;answered &amp;&amp; probe_reply_answers(=
&amp;reply, from, p-&gt;request_id, &amp;p-&gt;dest))</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+            p-&gt;answered =3D true;</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+            p-&gt;reply =3D reply;=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            run-&gt=
;pending--;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
    if (!run-&gt;got_reply)</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+            {</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+                openvpn_gettimeofday(&amp;run-&gt;first_reply, NULL);</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+                run-&gt=
;got_reply =3D true;</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+            }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
       return;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
   }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+/* Receive replies until deadline=2E With final, also return once =
no probe is</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * pendi=
ng, or once the first reply arrives, as it moves the cut-off=2E */</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+static void</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+probe_receive_until(struct probe_run=
 *run, const struct timeval *deadline, bool final)</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    const bool had_reply =3D run-&gt;got_reply;</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    while (!final || (run-&gt;pend=
ing &gt; 0 &amp;&amp; run-&gt;got_reply =3D=3D had_reply))</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+        struct timeval tnow, timeout;</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+        openvpn_gettimeofday(&am=
p;tnow, NULL);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
   if (!probe_tv_before(&amp;tnow, deadline))</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+            return;</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+        }</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+        tv_delta(&amp;timeout, &amp;tnow, deadline);</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+        fd_set readfds;</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+        FD_ZERO(&amp;readfds);</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+        socket_descriptor_t maxsd =3D 0;=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        for (int i =
=3D 0; i &lt; PROBE_AF_COUNT; i++)</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+        {</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+            if (run-&gt;sd[i] !=3D SOCKET_UNDEFINED)</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+            {</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+                openvpn_fd_set(run-&gt;sd=
[i], &amp;readfds);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
                if (run-&gt;sd[i] &gt; maxsd)</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+                {</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+                    maxsd =3D run-&gt;sd[i];</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+                }</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+            }</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+        const int ready =3D openvpn_select(m=
axsd + 1, &amp;readfds, NULL, NULL, &amp;timeout);</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+        if (ready &lt; 0 &amp;&amp; openvpn_=
errno() =3D=3D EINTR)</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+        {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
    continue; /* a signal we do not act on, e=2Eg=2E SIGUSR2 */</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        if (ready &lt;=3D 0)</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+            return; /* deadline reached, =
or error */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+        for (int i =3D 0; i &lt; PROB=
E_AF_COUNT; i++)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
     {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            i=
f (run-&gt;sd[i] =3D=3D SOCKET_UNDEFINED || !openvpn_fd_isset(run-&gt;sd[i]=
, &amp;readfds))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
         {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+         =
       continue;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
         }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+         =
   /* A reply may carry TLVs we do not know yet and must skip, so take</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+             * up to a c=
ontrol channel packet=2E One byte more tells a longer,</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+             * truncated datagram apart,=
 which we cannot read and drop=2E */</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+            uint8_t data[TLS_CHANNEL_BUF_SIZE + 1];</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+            struct openvpn=
_sockaddr from;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
        CLEAR(from);</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+            socklen_t fromlen =3D sizeof(from);</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+            int len =3D (int)recvfrom(run-&gt;=
sd[i], (char *)data, (int)sizeof(data), 0,</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+                                    (struct sockaddr=
 *)&amp;from, &amp;fromlen);</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+            if (len &gt; 0 &amp;&amp; len &lt;=3D TLS_CHANNEL_BUF_=
SIZE)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            {<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+                prob=
e_handle_reply(run, data, len, &amp;from);</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+            }</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+        }</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+/* Send one wave of probes PROBE_SPACING_MS =
apart, collecting replies in the</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+ * gaps=2E Then wait for the first reply, up to the window, an=
d listen on until</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *=
 PROBE_CUTOFF_MS after it, or after the final probe if that came later=2E *=
/</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static void</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+probe_wave(struct probe_ru=
n *run, const struct signal_info *sig)</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    for (int k =3D 0; k &lt; run-&gt;n_probes &amp;&amp; !sig-&gt;signal_r=
eceived; k++)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+        if (!probe_s=
end(run, &amp;run-&gt;probes[k]))</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+        {</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+            continue;</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+        }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+        struct timeval =
gap_end;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        pro=
be_tv_add_ms(&amp;gap_end, &amp;run-&gt;last_send, PROBE_SPACING_MS);</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+        if (probe_tv_befo=
re(&amp;run-&gt;window_end, &amp;gap_end))</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+        {</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+            gap_end =3D run-&gt;window_end;</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+        probe_receive_until(run, &amp;gap_end, f=
alse);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    /* Before a reply the deadline is the wind=
ow&#39;s end; the first reply</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+     * shortens it, so compute it again then=2E */</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    while (run-&gt;pending &gt; 0 =
&amp;&amp; !sig-&gt;signal_received)</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+        struct timeval deadline =3D run-&gt;window_end;</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+        if (run-&gt;got_reply)</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+            const struct timeval *a=
nchor =3D &amp;run-&gt;last_send;</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+            if (probe_tv_before(anchor, &amp;run-&gt;first_re=
ply))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            {<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+                anch=
or =3D &amp;run-&gt;first_reply;</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+            }</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+            probe_tv_add_ms(&amp;deadline, anchor, PROBE_CUTOFF_MS);=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            if (pro=
be_tv_before(&amp;run-&gt;window_end, &amp;deadline))</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+            {</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+                deadline =3D run-&gt;window_end=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            }</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+        const bool had_reply =3D r=
un-&gt;got_reply;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
      probe_receive_until(run, &amp;deadline, true);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        if (run-&gt;got_reply =3D=3D had_=
reply)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        {</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+            break;</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* Permute=
 the connection list so entries appear in ranked order=2E */</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+static void</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+probe_apply_order(struct connection_list =
*l, const struct probe_result *ranked,</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+                  struct gc_arena *gc)</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    struct connection_entry **reordered =3D gc_malloc(s=
izeof(*reordered) * (size_t)l-&gt;len, false, gc);</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    for (int i =3D 0; i &lt; l-&gt;len; i++)=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+        reordered[i] =3D l-&gt;ar=
ray[ranked[i]=2Eindex];</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    memcpy=
(l-&gt;array, reordered, sizeof(*l-&gt;array) * (size_t)l-&gt;len);</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+clie=
nt_probe_and_order_remotes(struct context *c)</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    /* Probe once per connection list, before its first connection =
attempt:</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     * reco=
nnects keep the probed order, a reloaded config is probed again=2E</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+     * With --ip-remote-hint=
 every entry connects to the same address, and with</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+     * --remote-random-hostname not to th=
e one we would resolve=2E */</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    struct connection_list *l =3D c-&gt;options=2Econnection_list;=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (!c-&gt;opti=
ons=2Eserver_probe || !l || l-&gt;probed || l-&gt;len &lt;=3D 1 || c-&gt;op=
tions=2Eip_remote_hint</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+        || (c-&gt;options=2Esockflags &amp; SF_HOST_RANDOMIZE))</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        return;</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 /* The probe sockets are not bound to a local address yet, so a remote who=
se</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     * connection=
 socket is would be probed from a different source=2E The probes</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+     * are not wrapped yet eit=
her, and must not go out in plaintext where the</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+     * connection is wrapped=2E */</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    for (int i =3D 0; i &lt; l-&=
gt;len; i++)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+        const struct =
connection_entry *ce =3D l-&gt;array[i];</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+        if (!probe_eligible(ce))</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+            continue;</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+        if (ce-&gt;bind_local)</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+            l-&gt;probed =3D true;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+            msg(M_INFO, &quot;server-prob=
e: %s:%s binds a local address (--local, --lport, --bind,&quot;</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+                        &quot; =
or no --client/--pull/--nobind); not probing, using configured order&quot;,=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+                ce-=
&gt;remote, ce-&gt;remote_port);</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+            return;</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+        }</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+        if (ce-&gt;tls_auth_file || ce-&gt;tls_crypt_file || ce-&gt;tls_=
crypt_v2_file)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
   {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            l-&=
gt;probed =3D true;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
            msg(M_INFO, &quot;server-probe: %s:%s uses --tls-auth, --tls-cr=
ypt or --tls-crypt-v2;&quot;</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+                        &quot; not probing, using configured order=
&quot;,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            =
    ce-&gt;remote, ce-&gt;remote_port);</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+            return;</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+        }</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct gc_arena gc =
=3D gc_new();</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    st=
ruct probe_run run =3D { =2Esd =3D { SOCKET_UNDEFINED, SOCKET_UNDEFINED } }=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    run=2Eprobes =
=3D gc_malloc(sizeof(*run=2Eprobes) * (size_t)l-&gt;len, true, &amp;gc);</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct probe **pro=
be_of =3D gc_malloc(sizeof(*probe_of) * (size_t)l-&gt;len, true, &amp;gc);<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct probe_res=
ult *results =3D gc_malloc(sizeof(*results) * (size_t)l-&gt;len, true, &amp=
;gc);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    /* Resolve every remote first=
, so only the address families in use get a</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+     * probe socket=2E ce-&gt;af honours a udp4/udp=
6 remote, as the connection does=2E */</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    bool need_af[PROBE_AF_COUNT] =3D { false, false };</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    int beyond =3D 0;=
 /* entries not probed, as the wave is full */</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    for (int i =3D 0; i &lt; l-&gt;len; i++)</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+        results[i]=2Eindex =3D i;</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        const struct connection_entry *ce=
 =3D l-&gt;array[i];</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+        if (!probe_eligible(ce) || c-&gt;sig-&gt;signal_received)</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+            continue;</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+        /* with --preresolve the address is al=
ready in the cache */</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+        const unsigned int flags =3D GETADDR_RESOLVE | GETADDR_TRY_ONCE |=
 GETADDR_DATAGRAM;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
       struct addrinfo *ai =3D NULL;</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+        const bool cached =3D get_cached_dns_entry(c-&gt;c=
1=2Edns_cache, ce-&gt;remote, ce-&gt;remote_port,</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+                                             =
    ce-&gt;af, flags, &amp;ai)</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+                            =3D=3D 0;</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+        if (!cached</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+            &amp;&amp; (openvpn_getaddrinfo(fl=
ags, ce-&gt;remote, ce-&gt;remote_port, 0, c-&gt;sig, ce-&gt;af, &amp;ai) !=
=3D 0</span><br><span style=3D"color: hsl(120, 100%, 40%);">+              =
  || !ai))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        {=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            msg(D_L=
OW, &quot;server-probe: %s:%s: could not resolve&quot;, ce-&gt;remote, ce-&=
gt;remote_port);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
         continue;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
       }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        /* =
the first address, as getaddrinfo() ordered them */</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        if (ai-&gt;ai_family =3D=3D AF_IN=
ET || ai-&gt;ai_family =3D=3D AF_INET6)</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+        {</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+            probe_of[i] =3D probe_add(&amp;run, ai-&gt;ai_addr, (=
socklen_t)ai-&gt;ai_addrlen);</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+            need_af[probe_af_index(ai-&gt;ai_family)] |=3D probe_=
of[i] !=3D NULL;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
         beyond +=3D probe_of[i] =3D=3D NULL;</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+        if (!cached)</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+        {</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+            freeaddrinfo(ai);</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+        }</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    /* All probes carry th=
e same session id and timestamp, taken after</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+     * resolution so a slow resolver cannot make i=
t stale; only the request_id</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+     * differs=2E We never continue a handshake from a reply, so a=
sk for a probe</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
* only: the server then answers connect_lifetime 0, and it does not mean</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+     * the connection =
is refused=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 update_time();</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
session_id_random(&amp;run=2Eclient_sid);</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    run=2Ereq =3D (struct probe_request){ =2Etimestam=
p =3D (uint64_t)now,</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+                                      =2Eflags =3D PROBE_REQUEST_FLAG_PROB=
E_ONLY };</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    if (c-&gt;sig-&gt;signal_=
received)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+        gc_free(&amp;gc)=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        return; /*=
 probe again after the restart */</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    if (probe_sockets_open(&amp;run, need_af, &amp;c-&gt;options) =3D=3D 0)=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+        l-&gt;probed =3D true;</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+        msg(M_INFO, &q=
uot;server-probe: nothing to probe; using configured order&quot;);</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+        gc_free(&amp;gc);</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+        return;</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    struct timeval start;</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    openvpn_gettimeofday(&amp;start, NULL);</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    probe_tv_add_ms(&amp;run=
=2Ewindow_end, &amp;start, PROBE_WINDOW_MS);</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    const bool timer_raised =3D probe_timer_resolution_begin();</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    probe_wave(&amp;run, =
c-&gt;sig);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    prob=
e_timer_resolution_end(timer_raised);</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    probe_sockets_close(&amp;run);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    if (c-&gt;sig-&gt;signal_received)</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+        gc_free(&amp;gc);</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+        return; /* probe again=
 after the restart */</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    l-&gt;pr=
obed =3D true;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* Credit each entry=
 with its probe&#39;s outcome and log it, while results[i]</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+     * still maps to array[i]=2E */<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    int probed =3D 0=
, responded =3D 0, unprobed =3D 0;</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    for (int i =3D 0; i &lt; l-&gt;len; i++)</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+        const struct connection_entry *ce =3D l-&=
gt;array[i];</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
 const struct probe *p =3D probe_of[i];</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+        if (!p)</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+        {</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+            continue;</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+        }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
      if (!p-&gt;sent)</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+        {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
     unprobed++;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
         continue;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
       }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        pro=
bed++;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        if (p=
-&gt;answered)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
   {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            res=
ults[i]=2Eresponded =3D true;</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+            results[i]=2Ereply =3D p-&gt;reply;</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+            responded++;</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+            msg(D_LOW, &quot;ser=
ver-probe: %s:%s answered (priority %d, weight %d)&quot;, ce-&gt;remote,</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+                ce-&gt=
;remote_port, p-&gt;reply=2Epriority, p-&gt;reply=2Eweight);</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+        else</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+        {</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+            msg(D_LOW, &quot;server-probe: %s:%s did not answ=
er&quot;, ce-&gt;remote, ce-&gt;remote_port);</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    if (unprobed || beyond)</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
    msg(D_LOW, &quot;server-probe: %d remote(s) not probed (no usable socke=
t, or beyond %d probes)&quot;,</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+            unprobed + beyond, PROBE_WAVE_MAX);</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    /* Rank best-first and reorder the connection list accordingly=2E=
 Without a</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     * ro=
und-trip time every responder is a candidate, so the margin is moot=2E */</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    probe_rank_result=
s(results, l-&gt;len, -1, get_random);</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    probe_apply_order(l, results, &amp;gc);</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    msg(M_INFO, &quot;server-probe: %d of %d probed=
 remote(s) answered; %s&quot;, responded, probed,</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+        responded ? &quot;connecting best-fir=
st&quot; : &quot;keeping the configured order&quot;);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    for (int i =3D 0; i &lt; l-&gt;len; i=
++)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+        msg(D_LOW, &quot;serve=
r-probe:   %d=2E %s:%s&quot;, i + 1, l-&gt;array[i]-&gt;remote,</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+            l-&gt;array[i]-&gt;=
remote_port);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    gc_free(&amp;gc);</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+}</span><br><span>diff --git a/src/op=
envpn/probe_client=2Eh b/src/openvpn/probe_client=2Eh</span><br><span>new f=
ile mode 100644</span><br><span>index 0000000=2E=2Ec2c40f6</span><br><span>=
--- /dev/null</span><br><span>+++ b/src/openvpn/probe_client=2Eh</span><br>=
<span>@@ -0,0 +1,44 @@</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+/*</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  OpenVPN --=
 An application to securely tunnel IP networks</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+ *             over a single TCP/UDP port, with =
support for SSL/TLS-based</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+ *             session authentication and key exchange,</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+ *             packet encryption,=
 packet authentication, and</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+ *             packet compression=2E</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+ *  Copyright (C) 2002-2026 OpenVPN Inc &lt;sales@openvpn=2Enet&gt;=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+ *  This program is free software; y=
ou can redistribute it and/or modify</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+ *  it under the terms of the GNU General Public License v=
ersion 2</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  as publ=
ished by the Free Software Foundation=2E</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+ *</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+ *  This program is distributed in the hope that it will be useful,</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  but WITHOUT ANY WAR=
RANTY; without even the implied warranty of</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+ *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PUR=
POSE=2E  See the</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * =
 GNU General Public License for more details=2E</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+ *  You should have received a copy of the GNU General Public Li=
cense along</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  with=
 this program; if not, see &lt;https://www=2Egnu=2Eorg/licenses/&gt;=2E</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+ */</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+/**</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+ * @file</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * Client-=
side server-probe phase: before connecting, optionally probe the</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+ * configured UDP remotes with=
 a P_CONTROL_V2 probe request and order them</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+ * best-first, so the connection loop tries the mo=
st suitable server first=2E</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+ */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+#ifndef PROBE_CLIENT_H</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+#define PROBE_CLIENT_H</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+struct context;</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+/**</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * P=
robe the configured UDP remotes and reorder the connection list best-first=
=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+ * Does nothing unless --server-p=
robe is enabled=2E On any failure (or if no</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+ * server answers), the configured remote order is =
left unchanged and the</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+ * normal connection sequence proceeds=2E</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+ */</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+void client_probe_and_order_remotes(struct context *c);</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+#endif /* PROBE_CLIENT_H */</span><br><span>diff =
--git a/src/openvpn/socket=2Ec b/src/openvpn/socket=2Ec</span><br><span>ind=
ex 52b739e=2E=2E9d07e3e 100644</span><br><span>--- a/src/openvpn/socket=2Ec=
</span><br><span>+++ b/src/openvpn/socket=2Ec</span><br><span>@@ -374,7 +37=
4,7 @@</span><br><span> }</span><br><span> </span><br><span> #ifdef TARGET_=
ANDROID</span><br><span style=3D"color: hsl(0, 100%, 40%);">-static void</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+void</span><br><span> =
protect_fd_nonlocal(int fd, const struct sockaddr *addr)</span><br><span> {=
</span><br><span>     if (!management)</span><br><span>diff --git a/src/ope=
nvpn/socket=2Eh b/src/openvpn/socket=2Eh</span><br><span>index cc9519b=2E=
=2E75f8191 100644</span><br><span>--- a/src/openvpn/socket=2Eh</span><br><s=
pan>+++ b/src/openvpn/socket=2Eh</span><br><span>@@ -373,6 +373,12 @@</span=
><br><span> void sd_close(socket_descriptor_t *sd);</span><br><span> #endif=
</span><br><span> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+#=
ifdef TARGET_ANDROID</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+/* Hand fd to the VPNService API to keep it out of the tunnel; a no-op for=
 a</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * local addr=2E =
*/</span><br><span style=3D"color: hsl(120, 100%, 40%);">+void protect_fd_n=
onlocal(int fd, const struct sockaddr *addr);</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+#endif</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+</span><br><span> void bad_address_length(int actual, int expe=
cted);</span><br><span> </span><br><span> /* IPV4_INVALID_ADDR: returned by=
 link_socket_current_remote()</span><br><span>diff --git a/src/openvpn/ssl_=
pkt=2Ec b/src/openvpn/ssl_pkt=2Ec</span><br><span>index 2949b2e=2E=2E36f03f=
2 100644</span><br><span>--- a/src/openvpn/ssl_pkt=2Ec</span><br><span>+++ =
b/src/openvpn/ssl_pkt=2Ec</span><br><span>@@ -34,6 +34,7 @@</span><br><span=
> #include &quot;siphash=2Eh&quot;</span><br><span> #include &quot;tls_cryp=
t=2Eh&quot;</span><br><span> #include &quot;control_msg=2Eh&quot;</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+#include &quot;probe=2Eh&quot=
;</span><br><span> </span><br><span> /*</span><br><span>  * Dependent on hm=
ac size, opcode size, and session_id size=2E</span><br><span>@@ -488,6 +489=
,14 @@</span><br><span>     return buf;</span><br><span> }</span><br><span>=
 </span><br><span style=3D"color: hsl(120, 100%, 40%);">+bool</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+probe_reply_from_packet(struct bu=
ffer *packet, struct probe_reply *reply)</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    /* [opcode | key_id] [server session id] [TLVs] */</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    return BLEN(packet) &gt;=3D 1 + (=
int)SID_SIZE &amp;&amp; (*BPTR(packet) &gt;&gt; P_OPCODE_SHIFT) =3D=3D P_CO=
NTROL_V2</span><br><span style=3D"color: hsl(120, 100%, 40%);">+           =
&amp;&amp; buf_advance(packet, 1 + SID_SIZE) &amp;&amp; probe_reply_find(pa=
cket, reply);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span> struct=
 session_id</span><br><span> calculate_session_id_hmac(struct session_id cl=
ient_sid, const struct openvpn_sockaddr *from,</span><br><span>            =
               const uint8_t *key, int handwindow, int offset)</span><br><s=
pan>diff --git a/src/openvpn/ssl_pkt=2Eh b/src/openvpn/ssl_pkt=2Eh</span><b=
r><span>index 4390b3f=2E=2Efd99325 100644</span><br><span>--- a/src/openvpn=
/ssl_pkt=2Eh</span><br><span>+++ b/src/openvpn/ssl_pkt=2Eh</span><br><span>=
@@ -296,6 +296,19 @@</span><br><span>                                      =
        const struct session_id *own_sid,</span><br><span>                 =
                             const struct buffer *payload);</span><br><span=
> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+struct probe_repl=
y;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+/**</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+ * Read the probe reply from a received datagram: a =
P_CONTROL_V2 packet holding</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+ * one=2E Which probe it answers, by request_id and source address =
and port, is</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * for =
the caller to check=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+ *</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * @param pack=
et   the datagram; consumed as it is read</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+ * @param reply    filled with the probe reply on suc=
cess</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * @return true=
 if the datagram is a well-formed probe reply</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+ */</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+bool probe_reply_from_packet(struct buffer *packet, struct probe_=
reply *reply);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</spa=
n><br><span> </span><br><span> /**</span><br><span>  * Extracts a control c=
hannel message from buf and adjusts the size of</span><br><span>diff --git =
a/tests/unit_tests/openvpn/test_pkt=2Ec b/tests/unit_tests/openvpn/test_pkt=
=2Ec</span><br><span>index 9b12bdb=2E=2E23f28b2 100644</span><br><span>--- =
a/tests/unit_tests/openvpn/test_pkt=2Ec</span><br><span>+++ b/tests/unit_te=
sts/openvpn/test_pkt=2Ec</span><br><span>@@ -1000,6 +1000,51 @@</span><br><=
span>     free_tas(&amp;tas_server);</span><br><span> }</span><br><span> </=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* A reply packet as =
a server sends it: [opcode | key_id] [session id] [reply TLV]=2E */</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+static struct buffer</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+reply_packet(uint8_t opcod=
e, uint64_t request_id, struct gc_arena *gc)</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    struct buffer buf =3D alloc_buf_gc(128, gc);</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    const struct session_id sid =3D { {=
 1, 2, 3, 4, 5, 6, 7, 8 } };</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    const struct probe_reply reply =3D { =2Erequest_id =3D request=
_id, =2Epriority =3D 3 };</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    assert_true(buf_write_u8(&amp;buf, (uint8_t)(opcode &lt;&lt; P_OP=
CODE_SHIFT)));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    a=
ssert_true(session_id_write(&amp;sid, &amp;buf));</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    assert_true(probe_reply_write(&amp;buf, &=
amp;reply));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    ret=
urn buf;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+/* A reply packet is read with its request_id an=
d values=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+stati=
c void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+test_probe_re=
ply_from_packet(void **ut_state)</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    s=
truct gc_arena gc =3D gc_new();</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    struct probe_reply out =3D { 0 };</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    struct buffer buf =3D reply_packet(P_CONTROL_V2, 1003, &amp;=
gc);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_true=
(probe_reply_from_packet(&amp;buf, &amp;out));</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    assert_true(out=2Erequest_id =3D=3D 1003);</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(=
out=2Epriority, 3);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    gc_free(&amp;gc=
);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+/* Another opcode, or a packet too short for a session=
 id, is no probe reply=2E */</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+static void</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+test_probe_reply_from_packet_rejects(void **ut_state)</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    struct gc_arena gc =3D gc_new();</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    struct probe_reply out =3D { 0 };</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    struct buffer buf =3D reply_packet(P_=
CONTROL_V1, 1000, &amp;gc);</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    assert_false(probe_reply_from_packet(&amp;buf, &amp;out));</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    buf =3D reply_packet(P_CONTROL_V2, 10=
00, &amp;gc);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    bu=
f=2Elen =3D (int)SID_SIZE; /* opcode and all but one session id byte */</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_false(probe_=
reply_from_packet(&amp;buf, &amp;out));</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    gc_free(&amp;gc);</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><spa=
n> static void</span><br><span> test_extract_control_message(void **ut_stat=
e)</span><br><span> {</span><br><span>@@ -1056,6 +1101,8 @@</span><br><span=
>         cmocka_unit_test(test_control_v2_standalone_tls_auth),</span><br>=
<span>         cmocka_unit_test(test_control_v2_standalone_tls_crypt),</spa=
n><br><span>         cmocka_unit_test(test_write_control_auth_out_buf),</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+        cmocka_unit_tes=
t(test_probe_reply_from_packet),</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+        cmocka_unit_test(test_probe_reply_from_packet_rejects)=
,</span><br><span>         cmocka_unit_test(test_extract_control_message),<=
/span><br><span>         cmocka_unit_test(test_tlv_write_u16_wire_format),<=
/span><br><span>         cmocka_unit_test(test_tlv_header_roundtrip),</span=
><br><span>@@ -1090,6 +1137,8 @@</span><br><span>         cmocka_unit_test(=
test_probe_reply_find_rejects_unknown_mandatory),</span><br><span>         =
cmocka_unit_test(test_probe_reply_find_missing),</span><br><span>         c=
mocka_unit_test(test_probe_reply_find_request_tlv),</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        cmocka_unit_test(test_probe_reply=
_answers),</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        c=
mocka_unit_test(test_probe_reply_answers_v6),</span><br><span>         cmoc=
ka_unit_test(test_rank_responder_before_nonresponder),</span><br><span>    =
     cmocka_unit_test(test_rank_by_priority),</span><br><span>         cmoc=
ka_unit_test(test_rank_candidate_band),</span><br><span>diff --git a/tests/=
unit_tests/openvpn/test_probe=2Ec b/tests/unit_tests/openvpn/test_probe=2Ec=
</span><br><span>index 594132a=2E=2Eadc4cb5 100644</span><br><span>--- a/te=
sts/unit_tests/openvpn/test_probe=2Ec</span><br><span>+++ b/tests/unit_test=
s/openvpn/test_probe=2Ec</span><br><span>@@ -32,6 +32,7 @@</span><br><span>=
 #include &lt;cmocka=2Eh&gt;</span><br><span> </span><br><span> #include &q=
uot;control_msg=2Eh&quot;</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+#include &quot;socket_util=2Eh&quot;</span><br><span> #include &quot;=
probe=2Eh&quot;</span><br><span> #include &quot;test_common=2Eh&quot;</span=
><br><span> #include &quot;test_probe=2Eh&quot;</span><br><span>@@ -505,19 =
+506,19 @@</span><br><span> void</span><br><span> test_probe_timestamp_in_w=
indow(void **state)</span><br><span> {</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-    const uint64_t now =3D 1000000;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    const uint64_t now_secs =3D 1000000;<=
/span><br><span>     const uint64_t window =3D 30;</span><br><span> </span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-    assert_true(probe_timest=
amp_in_window(now, now, window));</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-    assert_true(probe_timestamp_in_window(now - window, now, wi=
ndow));</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    assert_tru=
e(probe_timestamp_in_window(now + window, now, window));</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-    assert_false(probe_timestamp_in_wind=
ow(now - window - 1, now, window));</span><br><span style=3D"color: hsl(0, =
100%, 40%);">-    assert_false(probe_timestamp_in_window(now + window + 1, =
now, window));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    a=
ssert_true(probe_timestamp_in_window(now_secs, now_secs, window));</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    assert_true(probe_timest=
amp_in_window(now_secs - window, now_secs, window));</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    assert_true(probe_timestamp_in_window=
(now_secs + window, now_secs, window));</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    assert_false(probe_timestamp_in_window(now_secs - w=
indow - 1, now_secs, window));</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    assert_false(probe_timestamp_in_window(now_secs + window + 1=
, now_secs, window));</span><br><span> </span><br><span>     /* a timestamp=
 of 0, and one near the end of the range, must not wrap into</span><br><spa=
n>      * the window */</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-    assert_false(probe_timestamp_in_window(0, now, window));</span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">-    assert_false(probe_timestamp_i=
n_window(UINT64_MAX, now, window));</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    assert_false(probe_timestamp_in_window(0, now_secs, win=
dow));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_fa=
lse(probe_timestamp_in_window(UINT64_MAX, now_secs, window));</span><br><sp=
an> }</span><br><span> </span><br><span> /* A well-formed request with a ti=
mestamp inside the window=2E */</span><br><span>@@ -527,12 +528,12 @@</span=
><br><span>     struct gc_arena gc =3D gc_new();</span><br><span>     struc=
t buffer buf =3D alloc_buf_gc(128, &amp;gc);</span><br><span> </span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">-    const uint64_t now =3D 1000000=
;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    const struct pro=
be_request in =3D { =2Erequest_id =3D 1, =2Etimestamp =3D now };</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    const uint64_t now_secs =
=3D 1000000;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    con=
st struct probe_request in =3D { =2Erequest_id =3D 1, =2Etimestamp =3D now_=
secs };</span><br><span>     assert_true(probe_request_write(&amp;buf, &amp=
;in));</span><br><span> </span><br><span>     struct probe_request req =3D =
{ 0 };</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    assert_int_=
equal(probe_request_check(&amp;buf, now, 30, &amp;req), PROBE_OK);</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(probe_r=
equest_check(&amp;buf, now_secs, 30, &amp;req), PROBE_OK);</span><br><span>=
     assert_true(req=2Erequest_id =3D=3D 1);</span><br><span> </span><br><s=
pan>     gc_free(&amp;gc);</span><br><span>@@ -546,12 +547,12 @@</span><br>=
<span>     struct gc_arena gc =3D gc_new();</span><br><span>     struct buf=
fer buf =3D alloc_buf_gc(128, &amp;gc);</span><br><span> </span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-    const uint64_t now =3D 1000000;</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-    const struct probe_re=
quest in =3D { =2Erequest_id =3D 7, =2Etimestamp =3D now - 1000 };</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    const uint64_t now_secs =
=3D 1000000;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    con=
st struct probe_request in =3D { =2Erequest_id =3D 7, =2Etimestamp =3D now_=
secs - 1000 };</span><br><span>     assert_true(probe_request_write(&amp;bu=
f, &amp;in));</span><br><span> </span><br><span>     struct probe_request r=
eq =3D { 0 };</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    asse=
rt_int_equal(probe_request_check(&amp;buf, now, 30, &amp;req), PROBE_STALE)=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equ=
al(probe_request_check(&amp;buf, now_secs, 30, &amp;req), PROBE_STALE);</sp=
an><br><span>     assert_true(req=2Erequest_id =3D=3D 7);</span><br><span> =
</span><br><span>     gc_free(&amp;gc);</span><br><span>@@ -719,6 +720,66 @=
@</span><br><span>     assert_int_equal(r[2]=2Eindex, 1);</span><br><span> =
}</span><br><span> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
static struct openvpn_sockaddr</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+sockaddr_v4(const char *ip, uint16_t port)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    struct openvpn_sockaddr a;</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    CLEAR(a);</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    a=2Eaddr=2Ein4=2Esin_family =3D AF_INET;</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    a=2Eaddr=2Ein4=2Esin_port=
 =3D htons(port);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  assert_int_equal(inet_pton(AF_INET, ip, &amp;a=2Eaddr=2Ein4=2Esin_addr), =
1);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    return a;</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+static struct openvpn_sockaddr</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+sockaddr_v6(const char *ip, uint16_t port)</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    struct openvpn_sockaddr a;</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    CLEAR(a);</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    a=2Eaddr=2Ein6=2Esin6_family =3D=
 AF_INET6;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    a=2Ea=
ddr=2Ein6=2Esin6_port =3D htons(port);</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    assert_int_equal(inet_pton(AF_INET6, ip, &amp;a=2Ead=
dr=2Ein6=2Esin6_addr), 1);</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    return a;</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+/* A reply counts only with the prob=
e&#39;s request_id, from the address and port</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+ * the probe went to=2E */</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+void</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+test_probe_reply_answers(void **state)</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    const struct probe_reply reply =3D { =2Erequest_id =
=3D 0x1122334455667788 };</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    const struct openvpn_sockaddr dest =3D sockaddr_v4(&quot;192=2E0=
=2E2=2E1&quot;, 1194);</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct openv=
pn_sockaddr from =3D dest;</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    assert_true(probe_reply_answers(&amp;reply, &amp;from, 0x1122334=
455667788, &amp;dest));</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    assert_false(probe_reply_answers(&amp;reply, &amp;from, 0x112233445=
5667789, &amp;dest));</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    from =3D sock=
addr_v4(&quot;192=2E0=2E2=2E1&quot;, 1195);</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    assert_false(probe_reply_answers(&amp;reply, &a=
mp;from, 0x1122334455667788, &amp;dest));</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    from =3D sockaddr_v4(&quot;192=2E0=2E2=2E2&quot;, 1194);</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    assert_false(probe_reply_an=
swers(&amp;reply, &amp;from, 0x1122334455667788, &amp;dest));</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    from =3D sockaddr_v6(&quot;::ffff:192=2E0=2E2=2E=
1&quot;, 1194);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
assert_false(probe_reply_answers(&amp;reply, &amp;from, 0x1122334455667788,=
 &amp;dest));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+void</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+test_probe_reply_answers_v6(void **state)</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    const struct probe_reply reply =3D { =2Erequest_=
id =3D 42 };</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    con=
st struct openvpn_sockaddr dest =3D sockaddr_v6(&quot;2001:db8::1&quot;, 11=
94);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    struct openvpn_sockaddr from =
=3D sockaddr_v6(&quot;2001:db8::1&quot;, 1194);</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    assert_true(probe_reply_answers(&amp;reply,=
 &amp;from, 42, &amp;dest));</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    from =
=3D sockaddr_v6(&quot;2001:db8::2&quot;, 1194);</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    assert_false(probe_reply_answers(&amp;reply=
, &amp;from, 42, &amp;dest));</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    from =
=3D sockaddr_v6(&quot;2001:db8::1&quot;, 1195);</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    assert_false(probe_reply_answers(&amp;reply=
, &amp;from, 42, &amp;dest));</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><=
br><span> /* Responders rank ahead of non-responders regardless of index or=
der=2E */</span><br><span> void</span><br><span> test_rank_responder_before=
_nonresponder(void **state)</span><br><span>diff --git a/tests/unit_tests/o=
penvpn/test_probe=2Eh b/tests/unit_tests/openvpn/test_probe=2Eh</span><br><=
span>index 8859ede=2E=2E8558dc6 100644</span><br><span>--- a/tests/unit_tes=
ts/openvpn/test_probe=2Eh</span><br><span>+++ b/tests/unit_tests/openvpn/te=
st_probe=2Eh</span><br><span>@@ -78,6 +78,10 @@</span><br><span> </span><br=
><span> void test_probe_reply_find_request_tlv(void **state);</span><br><sp=
an> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+void test_probe=
_reply_answers(void **state);</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+void test=
_probe_reply_answers_v6(void **state);</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+</span><br><span> void test_rank_responder_before_nonres=
ponder(void **state);</span><br><span> </span><br><span> void test_rank_by_=
priority(void **state);</span><br></pre><p>To view, visit <a href=3D"https:=
//gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747?usp=3Demail">change 1747</a>=2E T=
o unsubscribe, or for help writing mail filters, visit <a href=3D"https://g=
errit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemsco=
pe itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D=
"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url"=
 href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747?usp=3Demail"/><met=
a itemprop=3D"name" content=3D"View Change"/></div></div>

<div style=3D"di=
splay:none"> Gerrit-MessageType: merged </div>
<div style=3D"display:none">=
 Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch:=
 master </div>
<div style=3D"display:none"> Gerrit-Change-Id: I5a7e9e13b9f9=
548b7ff717daae2b4a9cde3c06f2 </div>
<div style=3D"display:none"> Gerrit-Cha=
nge-Number: 1747 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 45 </=
div>
<div style=3D"display:none"> Gerrit-Owner: Lev Stipakov &lt;lstipakov@=
gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne S=
chwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none=
"> Gerrit-Reviewer: Ralf Lici &lt;ralf@mandelbit=2Ecom&gt; </div>
<div styl=
e=3D"display:none"> Gerrit-Reviewer: Steffan Karger &lt;steffan@karger=2Eme=
&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openv=
pn-devel@lists=2Esourceforge=2Enet&gt; </div>

</body></html>
--jVxoF0www3Q=--


--===============3403778164588194670==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============3403778164588194670==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============3403778164588194670==--

