Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E9D7606A31A
	for <openvpn-devel@archiver.kernel.org>; Tue, 22 Dec 2026 17:07:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=O21XRisi;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=jA1nxV9T;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=IzGb5AxW;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=XWgvYrMf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9o52lpna6CxrG+nPJMTYYk1C4MfMRfEY794yXbWP9gI=; b=O21XRisi3HScKg9lS14cZB1z5X
	WHxEFs0Z/qTxbMEEft6xJXqO/7nwfgsJf5mD5q0ETnxgI2WaW3FAgoh0uaQJCI7wji+oN5OkAppFj
	Tfh/zm2gXhVGCKm/UyJindro7+h9PovML9dXsd3ylT/CWxzUuAQKpUbI4rmY3jLrZztE=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xg3KR-0000000084J-49Ry;
	Tue, 22 Dec 2026 17:07:12 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xg3KP-0000000084A-0Sxa
 for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 17:07:09 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=7f+GVYsK8DHsU0R4a/U6Za0z081iixLIhYD1bAAAUj4=; b=jA1nxV9TTnDgo6xThiDa8il/rC
 Ec4Mpahfi8ihyRRaMUOajz4lpLvxCMmv6gYWlbRBqt9nBQNERM3lXBljJiSs8pLKSZVsp2YVDJFiX
 IZtq684NtYKgTpsmMMrMdM4uvA0eqx/zui/3YWX7hYGdvmDo8LBgeQoRG49ACmSrPhKk=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=7f+GVYsK8DHsU0R4a/U6Za0z081iixLIhYD1bAAAUj4=; b=IzGb5AxWx0b738RVbD81OcipWQ
 W7QjrFPv38eBUz154u0G6/cISzxo5dQDqIiJsLC9oRbTGHTJIcKQY8G7Yzp1Zys+vJejv5hDML2+4
 h28/H7PSVj77d1pY46ungtUD/FIw3gIl7+eBKZBY/Vs2Ep63scAa+yaO7fM2UUZ1LS7I=;
Received: from mail-wm1-f52.google.com ([209.85.128.52])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xg3KC-0000000005x-123F for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 17:07:07 +0000
Received: by mail-wm1-f52.google.com with SMTP id
 5b1f17b1804b1-4a2000d5fb1so5896905e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 22 Dec 2026 09:06:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797959210; x=1798564010; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=7f+GVYsK8DHsU0R4a/U6Za0z081iixLIhYD1bAAAUj4=;
 b=XWgvYrMfElOsTfOLzQcgKhKDwEYMeVUtKwnx43rVYDIZNOeAycZbU1kWjiSYwl+B9O
 9mI/XE1aTRINrxGnoT+77r0TqPU4DNenCVeMgMq8/idb6Tp+IcdnoCpbLvRwSwjW2K6q
 E6I54Y4dkxEyqb94p/Xv8lfU1rB8KZEjcfCYZvhkSKI9YUdFkY2mfZV9xHS3wNJrwq7z
 UfqLNS8oU26bUWauYI5aZyjonhrJPGEOJ7EKiW0NwRUU9oRWD+f6rVaspPilgyjeYKac
 yjATQuJeCY72liUWwW5PUWq48TqFCV9rjT1yCbCnxObixS+suqYTdJZy0zkBceoPzTEJ
 W1PA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797959210; x=1798564010;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=7f+GVYsK8DHsU0R4a/U6Za0z081iixLIhYD1bAAAUj4=;
 b=Pu8EmmhiOWJzEzT3FjgnnlTOrRUVTDKI8ac+v7zfJZIDi7tO5EYeLFJcJ336x9rKtb
 Zo+PtZsX+x2P3o47a6c62S4ib5jXCngGeKUutKdp+DH7MU3at8OvdsJZRKrdneKGOdjD
 AgtJYP3Ip6exbj0g5Ns6ZnhRu233HijUfTB9pG4MUO4nq0yQmb5ptcnyr9KNsd7FG9M6
 XP1avZCtICdyO2GCx5IopFTgWY6joEiIC1wFSQCQ8Xjik9BRvPT2K/TlmAHDZ+tN0SFs
 wa9twJSG72zSRl8IF+jfvq7wsmtLiK3DZU4kDiNBmT/O8XkxoXv3qlaYhroT4m2PRZPm
 sf6A==
X-Gm-Message-State: AB4q+uGDL+rBK19NZYt7Vnea/woalfoNzO7HkhAtfIIP9+UPMvS5XqKg
 iFUt9mhtueElaS7Iafta/hnKJTk/hNEAc6x8tai3WPYrg4j5XSbSzIvmcQShSCAEtz34gcuoxfb
 1jQztXuuHvKIFNMKFCMTdemlA5el2tXduKVLoC9mUKt4bbtepN96Fe0/6nXpwABnMDNGB
X-Gm-Gg: AZFdTZcKPQkeoPnG3qNvaQkzEry/utunoH0vY56yIE3LXqw6IPufYCLVOkccwP05ys+
 nitnOHsCMT+9dN7W/PctYZEEvq7BxOQELb5InYOjUOMWBht1BGcMR+1DhhOLzOUUwU4N5Bgkd7Q
 LAomJHgIniStuxpPO5MY11Z4+m90FcL5V/C1JfjwwKsyXFo5rQuscwR6OMMmxD9dTzE6xnT/8Tk
 AsrG2qnw+HrjoTTbB/lC7oLEiTmD63zIcdgIAXQhjDuS/vf5wzXMFM+nkmVnDowSSWKEC6Uk/L7
 vUMM1dkpzr7NG3sZ4P9yEXZgB3QhVLCYghYgIDvpsWRsgHgwdR8QbXW/WooDJNN+iu9nTuG6GJz
 QQdF8OMs92HKJizOToQZ4q6+pnwcHerpeupS1XFakd2/V0EhVYEIlC+qvLL2DMSmtFeM7uI/72R
 EYyhKrWy8psTNMZJmC7Aj/FB4aTJJPdMuv1PddpWfcHYY25I0E8GDBaky7FMXaDwlpkWKkSdVrH
 LHVpejzcUKjSUMY7KkVRIqakK3kgEyjlabuGBpRiXazIiJ3UnDmvbKBslzCPs4hAbSy8gJTfvcf
 FoQHrCyZyQ9XzOseecNsCDMp/1/Y+s1kqSVK49MG1vtDTzhBfjLvZKuPmSj4cXTeLCr5qZm/iuu
 dhPM3bflBrdb90FSt07pLD4vYSgrhBrT7b+sJhN4qYDwIU0so9jcPPWU9sFl6iEwSgp4L1HFQ0v
 hsicy288sy7x5eAkcvBDfs7cw8/fUwEewx3jGbmA==
X-Received: by 2002:a05:600c:4e41:b0:4bd:8bd5:f38a with SMTP id
 5b1f17b1804b1-4bdcf892644mr49348265e9.10.1797959208994; 
 Tue, 22 Dec 2026 09:06:48 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb0dd40a5sm260523665e9.1.2026.12.22.09.06.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 09:06:48 -0800 (PST)
X-Google-Original-From: "Lev Stipakov (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 22 Dec 2026 17:06:45 +0000
To: Ralf Lici <ralf@mandelbit.com>, Steffan Karger <steffan@karger.me>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 43
X-Gerrit-Change-Id: I5a7e9e13b9f9548b7ff717daae2b4a9cde3c06f2
X-Gerrit-Change-Number: 1747
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/1747?usp=email>
X-Gerrit-Commit: a50eb9f97aea959c71a23203c89ece1cf3e9e09d
In-Reply-To: <gerrit.1782719911000.I5a7e9e13b9f9548b7ff717daae2b4a9cde3c06f2@gerrit.openvpn.net>
References: <gerrit.1782719911000.I5a7e9e13b9f9548b7ff717daae2b4a9cde3c06f2@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzgyNzE5OTExMDAwLkk1YTdlOWUxM2I5Zjk1NDhiN2ZmNzE3ZGFhZTJiNGE5Y2RlM2MwNmYyQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <47014a30918cda99113636097460ddceee6e571e-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xg3KC-0000000005x-123F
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
Content-Type: multipart/mixed; boundary="===============8333221599709564351=="
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,
	SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============8333221599709564351==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="Jl60ARsGUmE="; charset=UTF-8

--Jl60ARsGUmE=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Ralf Lici, Steffan Karg=
er=2E

Hello Arne Schwabe, Ralf Lici, Steffan Karger, 

I'd like you to ree=
xamine a change=2E Please visit

    https://gerrit=2Eopenvpn=2Enet/c/openv=
pn/+/1747?usp=3Demail

to look at the new patch set (#43)=2E


Change subje=
ct: probe: Add --server-probe to order client remotes by probe
=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

probe: Add --server-probe=
 to order client remotes by probe

With --server-probe, a client sends a pr=
obe request to its UDP remotes
before the first connection and reorders the=
 connection list by the
replies, so the best server is tried first=2E Off b=
y default=2E

The probe phase lives in probe_client=2Ec behind one call fro=
m init=2Ec=2E
Each remote is probed at its first resolved address, from one=
 UDP socket
per address family with the connection socket's options (--bind=
-dev,
--mark, socket flags, buffer sizes)=2E Entries that resolve to the sa=
me
address and port share one probe and its reply=2E

A reply is accepted o=
nly from the probed address and port, and only if
it echoes that probe's re=
quest_id, which is random per probe=2E The probes
set probe_only, as the cl=
ient never continues a handshake from a reply=2E

probe_reply_from_packet()=
 goes into ssl_pkt=2Ec with the other packet
framing, and the reply checks =
into probe_reply_answers() in probe=2Ec, so
both can be unit tested=2E

--s=
erver-probe is rejected with --tls-server=2E Probing is skipped while
any U=
DP remote uses --tls-auth, --tls-crypt or --tls-crypt-v2, until the
probes =
are wrapped, and with --ip-remote-hint or --remote-random-hostname=2E

One =
wave carries at most 32 probes, 5 ms apart=2E We wait for the first
reply, =
then listen until 50 ms after it, or after the last probe if that
was sent =
later=2E The whole run never takes more than half a second=2E On
Windows th=
e run asks for a 1 ms timer resolution, as the default ~15=2E6 ms
tick is c=
oarser than both intervals; CMake now links winmm for that, as
autotools al=
ready did=2E

A connection list is probed once, also when no server answere=
d:
reconnects and SIGUSR1 keep the probed order, a SIGHUP probes the
reload=
ed list again=2E

Small helpers: openvpn_fd_isset() in fdmisc=2Eh, the coun=
terpart of
openvpn_fd_set() without a sign conversion, and protect_fd_nonlo=
cal() is
exported so the probe sockets on Android stay out of the tunnel=2E=


probe=2Ec now sees the global now through socket_util=2Eh, so the argumen=
ts
of that name become now_secs=2E

Left for follow-ups: binding the probe =
sockets like a locally bound
connection socket (until then probing is skipp=
ed if any remote binds),
round-trip time and the latency margin, control-ch=
annel wrapping, a
second wave for remotes beyond the first, and continuing =
the handshake
from the CONTROL_V2 replies without HARD_RESETs=2E

Change-Id=
: I5a7e9e13b9f9548b7ff717daae2b4a9cde3c06f2
Signed-off-by: Lev Stipakov <le=
v@openvpn=2Enet>
---
M CMakeLists=2Etxt
M doc/man-sections/client-options=
=2Erst
M src/openvpn/Makefile=2Eam
M src/openvpn/fdmisc=2Eh
M src/openvpn/i=
nit=2Ec
M src/openvpn/options=2Ec
M src/openvpn/options=2Eh
M src/openvpn/p=
robe=2Ec
M src/openvpn/probe=2Eh
A src/openvpn/probe_client=2Ec
A src/openv=
pn/probe_client=2Eh
M src/openvpn/socket=2Ec
M src/openvpn/socket=2Eh
M src=
/openvpn/ssl_pkt=2Ec
M src/openvpn/ssl_pkt=2Eh
M tests/unit_tests/openvpn/t=
est_pkt=2Ec
M tests/unit_tests/openvpn/test_probe=2Ec
M tests/unit_tests/op=
envpn/test_probe=2Eh
18 files changed, 930 insertions(+), 25 deletions(-)

=

  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/47/1747=
/43

diff --git a/CMakeLists=2Etxt b/CMakeLists=2Etxt
index 97aa81b=2E=2E81=
d100c 100644
--- a/CMakeLists=2Etxt
+++ b/CMakeLists=2Etxt
@@ -358,7 +358,8=
 @@
         if (WIN32)
             target_link_libraries(${target} PUBLIC=

                 ws2_32=2Elib crypt32=2Elib fwpuclnt=2Elib iphlpapi=2Elib
=
-                wininet=2Elib setupapi=2Elib rpcrt4=2Elib wtsapi32=2Elib n=
crypt=2Elib bcrypt=2Elib)
+                wininet=2Elib setupapi=2Elib rpc=
rt4=2Elib wtsapi32=2Elib ncrypt=2Elib bcrypt=2Elib
+                winmm=
=2Elib)
         endif ()
 
     endif ()
@@ -581,6 +582,8 @@
     src/open=
vpn/pool=2Eh
     src/openvpn/probe=2Ec
     src/openvpn/probe=2Eh
+    src=
/openvpn/probe_client=2Ec
+    src/openvpn/probe_client=2Eh
     src/openvp=
n/proto=2Ec
     src/openvpn/proto=2Eh
     src/openvpn/proxy=2Ec
diff --gi=
t a/doc/man-sections/client-options=2Erst b/doc/man-sections/client-options=
=2Erst
index 16309f9=2E=2E4960308 100644
--- a/doc/man-sections/client-opti=
ons=2Erst
+++ b/doc/man-sections/client-options=2Erst
@@ -601,6 +601,37 @@
=
   seconds for a response before trying the next server=2E The default valu=
e
   is :code:`120`=2E This timeout includes proxy and TCP connect timeouts=
=2E
 
+--server-probe
+  Before the first connection attempt, probe the con=
figured UDP remotes
+  out-of-band and reorder the connection list based on=
 the replies=2E
+
+  A small probe message is sent to the first resolved ad=
dress of each UDP
+  remote, and each answering server replies with its adv=
ertised priority
+  and weight=2E Servers that answered are tried before th=
ose that did not,
+  grouped by priority (lowest first); within a priority =
group, servers are
+  picked by weighted-random selection, as in DNS SRV re=
cords=2E All other
+  remotes, including TCP ones and those behind a SOCKS =
proxy, follow in
+  their configured order=2E A reply counts only if it com=
es from the address
+  and port the probe went to=2E
+
+  No remote is prob=
ed if any UDP remote uses control-channel wrapping
+  (``--tls-auth``, ``--=
tls-crypt`` or ``--tls-crypt-v2``), which the probe
+  does not support yet=
, or binds a local address (``--local``,
+  ``--lport``, ``--bind``, or by =
default without ``--client``, ``--pull``
+  or ``--nobind``), nor with ``--=
ip-remote-hint`` or
+  ``--remote-random-hostname``=2E
+
+  At most 32 addr=
esses are probed; further remotes are not=2E The probes go
+  out 5 ms apar=
t=2E Replies are collected until 50 ms after the first reply,
+  or after t=
he final probe if that was sent later, so probing usually
+  delays the fir=
st connection attempt by the time needed to resolve each
+  remote plus a f=
ew tens of milliseconds=2E Without any reply, it waits half
+  a second; th=
e probing itself never takes longer=2E Probing runs once per
+  configurati=
on, before its first connection: reconnects and SIGUSR1
+  restarts keep th=
e probed order, also when nothing could be probed or no
+  server answered,=
 and a SIGHUP probes again=2E Ordering by probe replaces
+  any order that =
``--remote-random`` produced=2E
+
 --static-challenge args
   Enable static=
 challenge/response protocol
 
diff --git a/src/openvpn/Makefile=2Eam b/src=
/openvpn/Makefile=2Eam
index 4c8edea=2E=2E1477e11 100644
--- a/src/openvpn/=
Makefile=2Eam
+++ b/src/openvpn/Makefile=2Eam
@@ -122,6 +122,7 @@
 	plugin=
=2Ec plugin=2Eh \
 	pool=2Ec pool=2Eh \
 	probe=2Ec probe=2Eh \
+	probe_cli=
ent=2Ec probe_client=2Eh \
 	proto=2Ec proto=2Eh \
 	proxy=2Ec proxy=2Eh \
=
 	ps=2Ec ps=2Eh \
diff --git a/src/openvpn/fdmisc=2Eh b/src/openvpn/fdmisc=
=2Eh
index 732427b=2E=2Eb5079bc 100644
--- a/src/openvpn/fdmisc=2Eh
+++ b/s=
rc/openvpn/fdmisc=2Eh
@@ -48,6 +48,18 @@
     FD_SET(fd, setp);
 #endif
 }
=
+
+/* FD_ISSET() for an fd that was added with openvpn_fd_set() */
+static =
inline bool
+openvpn_fd_isset(socket_descriptor_t fd, const fd_set *setp)
+=
{
+#ifndef _WIN32
+    return FD_ISSET((unsigned int)fd, setp); /* see open=
vpn_fd_set() */
+#else
+    return FD_ISSET(fd, setp);
+#endif
+}
+
 #undef=
 FD_SET /* prevent direct use of FD_SET() */
 
 #endif        /* FD_MISC_H =
*/
diff --git a/src/openvpn/init=2Ec b/src/openvpn/init=2Ec
index fdb26ab=
=2E=2E82bf105 100644
--- a/src/openvpn/init=2Ec
+++ b/src/openvpn/init=2Ec
=
@@ -47,6 +47,7 @@
 #include "ssl_ncp=2Eh"
 #include "tls_crypt=2Eh"
 #inclu=
de "forward=2Eh"
+#include "probe_client=2Eh"
 #include "auth_token=2Eh"
 #=
include "mss=2Eh"
 #include "mudp=2Eh"
@@ -4379,6 +4380,14 @@
         }
  =
   }
 
+    /* Probe configured remotes and reorder them best-first (--serv=
er-probe);
+     * no-op otherwise=2E Must run before next_connection_entry=
() picks a remote=2E */
+    client_probe_and_order_remotes(c);
+    if (IS=
_SIG(c))
+    {
+        goto sig;
+    }
+
     /* Resets all values to th=
e initial values from the config where needed */
     pre_connect_restore(&=
c->options, &c->c2=2Egc);
 
diff --git a/src/openvpn/options=2Ec b/src/open=
vpn/options=2Ec
index 68d8062=2E=2E060288e 100644
--- a/src/openvpn/options=
=2Ec
+++ b/src/openvpn/options=2Ec
@@ -159,6 +159,8 @@
     "              =
        udp6, tcp6-server, tcp6-client\n"
     "--proto-force p : only cons=
ider protocol p in list of connection profiles=2E\n"
     "                =
  p =3D udp or tcp\n"
+    "--server-probe  : For client, probe the UDP rem=
otes before connecting and\n"
+    "                  try them best-first=
=2E\n"
     "--connect-retry n [m] : For client, number of seconds to wait =
between\n"
     "                  connection retries (default=3D%d)=2E On =
repeated retries\n"
     "                  the wait time is exponentially =
increased to a maximum of m\n"
@@ -1994,6 +1996,11 @@
         msg(M_USAGE,=
 "OpenVPN configuration must use either --tls-server or --tls-client");
   =
  }
 
+    if (options->tls_server && options->server_probe)
+    {
+      =
  msg(M_USAGE, "--server-probe can only be used with --tls-client or --clie=
nt");
+    }
+
     if (options->ssl_flags & (SSLF_CLIENT_CERT_NOT_REQUIRED=
 | SSLF_CLIENT_CERT_OPTIONAL))
     {
         msg(M_WARN, "WARNING: POTENT=
IALLY DANGEROUS OPTION "
@@ -4944,6 +4951,11 @@
         VERIFY_PERMISSION(=
OPT_P_GENERAL);
         options->mtu_test =3D true;
     }
+    else if (s=
treq(p[0], "server-probe") && !p[1])
+    {
+        VERIFY_PERMISSION(OPT_=
P_GENERAL);
+        options->server_probe =3D true;
+    }
     else if (s=
treq(p[0], "nice") && p[1] && !p[2])
     {
         VERIFY_PERMISSION(OPT_=
P_NICE);
diff --git a/src/openvpn/options=2Eh b/src/openvpn/options=2Eh
ind=
ex 0112c5f=2E=2E466b79b 100644
--- a/src/openvpn/options=2Eh
+++ b/src/open=
vpn/options=2Eh
@@ -204,6 +204,7 @@
     int len;
     int current;
     st=
ruct connection_entry **array;
+    bool probed; /* --server-probe has seen=
 this list */
 };
 
 struct remote_list
@@ -341,6 +342,8 @@
 
     bool mtu=
_test;
 
+    bool server_probe; /* client: probe remotes (--server-probe) =
and connect best-first */
+
     bool mlock;
 
     int keepalive_ping; /* =
a proxy for ping/ping-restart */
diff --git a/src/openvpn/probe=2Ec b/src/o=
penvpn/probe=2Ec
index 138853d=2E=2Ed4b3002 100644
--- a/src/openvpn/probe=
=2Ec
+++ b/src/openvpn/probe=2Ec
@@ -29,6 +29,7 @@
 #include "probe=2Eh"
 #=
include "control_msg=2Eh"
 #include "integer=2Eh"
+#include "socket_util=2E=
h"
 
 bool
 probe_request_write(struct buffer *buf, const struct probe_requ=
est *r)
@@ -155,23 +156,30 @@
 }
 
 bool
-probe_timestamp_in_window(uint64_=
t probe_ts, uint64_t now, uint64_t window_secs)
+probe_timestamp_in_window(=
uint64_t probe_ts, uint64_t now_secs, uint64_t window_secs)
 {
     /* both=
 clocks are unsigned and either may be ahead, so subtract the
      * small=
er from the larger rather than letting the difference wrap */
-    uint64_t=
 diff =3D (now > probe_ts) ? (now - probe_ts) : (probe_ts - now);
+    uint=
64_t diff =3D (now_secs > probe_ts) ? (now_secs - probe_ts) : (probe_ts - n=
ow_secs);
     return diff <=3D window_secs;
 }
 
+bool
+probe_reply_answer=
s(const struct probe_reply *reply, const struct openvpn_sockaddr *from,
+  =
                  uint64_t request_id, const struct openvpn_sockaddr *dest)=

+{
+    return reply->request_id =3D=3D request_id && addr_port_match(from=
, dest);
+}
+
 enum probe_verdict
-probe_request_check(struct buffer *paylo=
ad, uint64_t now, uint64_t window_secs,
+probe_request_check(struct buffer =
*payload, uint64_t now_secs, uint64_t window_secs,
                     str=
uct probe_request *req)
 {
     if (!probe_request_find(payload, req))
    =
 {
         return PROBE_INVALID;
     }
-    return probe_timestamp_in_win=
dow(req->timestamp, now, window_secs) ? PROBE_OK : PROBE_STALE;
+    return=
 probe_timestamp_in_window(req->timestamp, now_secs, window_secs) ? PROBE_O=
K : PROBE_STALE;
 }
 
 /* Base ordering: responders before non-responders, =
then by priority (lower
diff --git a/src/openvpn/probe=2Eh b/src/openvpn/pr=
obe=2Eh
index aa3f434=2E=2E8c065f19 100644
--- a/src/openvpn/probe=2Eh
+++ =
b/src/openvpn/probe=2Eh
@@ -175,11 +175,11 @@
  * proper clock synchronisat=
ion, so it cannot be tight=2E
  *
  * @param probe_ts     the timestamp fro=
m the probe request, UNIX seconds
- * @param now          the current time,=
 UNIX seconds
+ * @param now_secs     the current time, UNIX seconds
  * @p=
aram window_secs  the largest difference allowed, in either direction
- * @=
return true if probe_ts and now are no more than window_secs apart
+ * @ret=
urn true if probe_ts and now_secs are no more than window_secs apart
  */
-=
bool probe_timestamp_in_window(uint64_t probe_ts, uint64_t now, uint64_t wi=
ndow_secs);
+bool probe_timestamp_in_window(uint64_t probe_ts, uint64_t now=
_secs, uint64_t window_secs);
 
 /* How far a probe request's timestamp may=
 be from ours for the request to
  * count as current=2E The protocol leave=
s this to the server and gives 10
@@ -188,6 +188,21 @@
  * budget the serve=
r keeps for stale requests=2E */
 #define PROBE_TIMESTAMP_WINDOW 60
 
+stru=
ct openvpn_sockaddr;
+
+/**
+ * Does a reply answer a probe? It must echo t=
he probe's request_id and come
+ * from the address and port the probe went=
 to=2E
+ *
+ * @param reply       the received probe reply
+ * @param from =
       where the reply came from
+ * @param request_id  the probe's request=
_id
+ * @param dest        where the probe went
+ * @return true if the rep=
ly answers that probe
+ */
+bool probe_reply_answers(const struct probe_rep=
ly *reply, const struct openvpn_sockaddr *from,
+                         u=
int64_t request_id, const struct openvpn_sockaddr *dest);
+
 /** what probe=
_request_check() made of a received message */
 enum probe_verdict
 {
@@ -2=
07,13 +222,13 @@
  * do instead is left to the caller, which also builds th=
e reply=2E
  *
  * @param payload      the message payload, consumed as it =
is read
- * @param now          the current time, UNIX seconds
+ * @param n=
ow_secs     the current time, UNIX seconds
  * @param window_secs  the larg=
est difference allowed, in either direction
  * @param req          filled =
with the probe request unless the verdict is
  *                     PROBE_=
INVALID, so that a reply can echo its request_id
  * @return what the paylo=
ad turned out to be
  */
-enum probe_verdict probe_request_check(struct buf=
fer *payload, uint64_t now, uint64_t window_secs,
+enum probe_verdict probe=
_request_check(struct buffer *payload, uint64_t now_secs, uint64_t window_s=
ecs,
                                        struct probe_request *req);
 
=
 /**
diff --git a/src/openvpn/probe_client=2Ec b/src/openvpn/probe_client=
=2Ec
new file mode 100644
index 0000000=2E=2Ef65a9f7
--- /dev/null
+++ b/sr=
c/openvpn/probe_client=2Ec
@@ -0,0 +1,625 @@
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
+ *  Copyright (C) 2002-2026=
 OpenVPN Inc <sales@openvpn=2Enet>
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
+#ifdef _W=
IN32
+#include <timeapi=2Eh> /* timeBeginPeriod() */
+#endif
+
+#include "p=
robe_client=2Eh"
+#include "openvpn=2Eh"
+#include "probe=2Eh"
+#include "s=
sl_pkt=2Eh"
+#include "session_id=2Eh"
+#include "socket=2Eh"
+#include "so=
cket_util=2Eh"
+#include "resolve=2Eh"
+#include "otime=2Eh"
+#include "fdm=
isc=2Eh"
+#include "crypto=2Eh"
+#include "error=2Eh"
+
+#include "memdbg=
=2Eh"
+
+/* Ceiling on the whole probe phase, however the cut-off below fal=
ls=2E It is
+ * also how long we wait when no remote answers=2E */
+#define=
 PROBE_WINDOW_MS 500
+
+/* Gap between two consecutive probe transmissions=
=2E Probes go out spread rather
+ * than back to back, so a long remote lis=
t does not arrive at the first hop as
+ * one burst=2E The gap is not idle:=
 replies are collected during it=2E */
+#define PROBE_SPACING_MS 5
+
+/* Ho=
w long we keep listening after the first reply, or after the final probe
+ =
* sent if that came later=2E Until the first reply we wait for one, up to t=
he
+ * window; after it the other remotes get this long to be comparable=2E=
 */
+#define PROBE_CUTOFF_MS 50
+
+/* Most probes sent in one wave=2E Remot=
es beyond it are not probed and keep
+ * their configured order behind the =
ones that answered=2E */
+#define PROBE_WAVE_MAX 32
+
+/* One probe socket =
per address family in use=2E */
+#define PROBE_AF_V4    0
+#define PROBE_AF=
_V6    1
+#define PROBE_AF_COUNT 2
+
+/* [opcode | key_id] [client session =
id] [probe request TLV] */
+#define PROBE_PACKET_LEN (1 + SID_SIZE + CTRL_M=
SG_TLV_HEADER_LEN + PROBE_REQUEST_LEN)
+
+/* One probe, to an address and p=
ort=2E Connection entries that resolve to the
+ * same address and port sha=
re it=2E */
+struct probe
+{
+    struct openvpn_sockaddr dest;
+    sockle=
n_t destlen;
+    bool sent;
+    bool answered;
+    uint64_t request_id; =
/* random, so a reply cannot be forged without having
+                    =
      * seen the probe */
+    struct probe_reply reply;
+};
+
+struct prob=
e_run
+{
+    socket_descriptor_t sd[PROBE_AF_COUNT]; /* SOCKET_UNDEFINED i=
f that AF is unavailable */
+    struct probe *probes;
+    int n_probes;
+=
    int pending; /* probes sent and not answered yet */
+    struct session=
_id client_sid;
+    struct probe_request req;
+    uint8_t packet[PROBE_PA=
CKET_LEN];
+    struct timeval last_send;   /* when the most recent probe w=
ent out */
+    struct timeval first_reply; /* arrival of the first reply *=
/
+    bool got_reply;             /* first_reply is set */
+    struct tim=
eval window_end;  /* ceiling for the whole run */
+};
+
+/* Windows waits i=
n ~15=2E6 ms ticks by default, coarser than the 5 ms spacing
+ * and the 50=
 ms cut-off (32 gaps would take the whole window), so ask for 1 ms
+ * duri=
ng the run=2E Returns whether it was raised, for
+ * probe_timer_resolution=
_end()=2E */
+static bool
+probe_timer_resolution_begin(void)
+{
+#ifdef _W=
IN32
+    return timeBeginPeriod(1) =3D=3D TIMERR_NOERROR;
+#else
+    retu=
rn false;
+#endif
+}
+
+static void
+probe_timer_resolution_end(bool raised=
)
+{
+#ifdef _WIN32
+    if (raised)
+    {
+        timeEndPeriod(1);
+   =
 }
+#else
+    (void)raised;
+#endif
+}
+
+/* dest =3D base + ms */
+static=
 void
+probe_tv_add_ms(struct timeval *dest, const struct timeval *base, lo=
ng ms)
+{
+    dest->tv_sec =3D base->tv_sec + ms / 1000;
+    dest->tv_use=
c =3D base->tv_usec + (ms % 1000) * 1000;
+    if (dest->tv_usec >=3D 10000=
00)
+    {
+        dest->tv_sec +=3D 1;
+        dest->tv_usec -=3D 100000=
0;
+    }
+}
+
+/* Is a strictly before b? */
+static bool
+probe_tv_before=
(const struct timeval *a, const struct timeval *b)
+{
+    return (a->tv_se=
c !=3D b->tv_sec) ? (a->tv_sec < b->tv_sec) : (a->tv_usec < b->tv_usec);
+}=

+
+/* af is an int so callers can pass addrinfo::ai_family without a narro=
wing
+ * conversion=2E */
+static int
+probe_af_index(int af)
+{
+    retur=
n (af =3D=3D AF_INET6) ? PROBE_AF_V6 : PROBE_AF_V4;
+}
+
+/* Can this entry=
 be probed? Only a direct UDP remote can answer=2E CE_DISABLED
+ * entries =
are skipped by next_connection_entry(), so probing them would rank a
+ * re=
mote we are never going to use=2E */
+static bool
+probe_eligible(const str=
uct connection_entry *ce)
+{
+    return ce->remote && proto_is_udp(ce->pro=
to) && !ce->socks_proxy_server
+           && !(ce->flags & CE_DISABLED);
+=
}
+
+/* Send probe p, under a fresh random request_id=2E The packet is the
=
+ * plaintext
+ *   [opcode | key_id=3D0] [client session id] [probe reques=
t TLV]
+ * that tls_wrap_control_v2_standalone() builds on the server, minu=
s the
+ * control-channel wrapping, which is a follow-up=2E */
+static bool=

+probe_send(struct probe_run *run, struct probe *p)
+{
+    const socket_d=
escriptor_t sd =3D run->sd[probe_af_index(p->dest=2Eaddr=2Esa=2Esa_family)]=
;
+    if (sd =3D=3D SOCKET_UNDEFINED)
+    {
+        return false; /* fam=
ily not probed, see probe_sockets_open() */
+    }
+
+    struct buffer pro=
be;
+    buf_set_write(&probe, run->packet, sizeof(run->packet));
+    if (=
!rand_bytes((uint8_t *)&p->request_id, sizeof(p->request_id)))
+    {
+    =
    msg(D_LOW, "server-probe: no randomness available for a probe");
+     =
   return false;
+    }
+    run->req=2Erequest_id =3D p->request_id;
+    =
if (!buf_write_u8(&probe, (uint8_t)(P_CONTROL_V2 << P_OPCODE_SHIFT))
+     =
   || !session_id_write(&run->client_sid, &probe) || !probe_request_write(&=
probe, &run->req))
+    {
+        msg(D_LOW, "server-probe: could not buil=
d a probe");
+        return false;
+    }
+    ASSERT(BLEN(&probe) =3D=3D =
(int)PROBE_PACKET_LEN);
+
+    if (sendto(sd, (const char *)BPTR(&probe), P=
ROBE_PACKET_LEN, 0,
+               (const struct sockaddr *)&p->dest, p->d=
estlen)
+        < 0)
+    {
+        msg(D_LOW | M_ERRNO, "server-probe: p=
robe send failed");
+        return false;
+    }
+    openvpn_gettimeofday=
(&run->last_send, NULL);
+    p->sent =3D true;
+    run->pending++;
+    r=
eturn true;
+}
+
+/* Return the probe to addr, adding one if there is none =
yet, or NULL if the
+ * wave is full=2E */
+static struct probe *
+probe_ad=
d(struct probe_run *run, const struct sockaddr *addr, socklen_t addrlen)
+{=

+    struct openvpn_sockaddr dest;
+    CLEAR(dest);
+    memcpy(&dest, ad=
dr, (size_t)addrlen);
+    for (int k =3D 0; k < run->n_probes; k++)
+    {=

+        if (addr_port_match(&run->probes[k]=2Edest, &dest))
+        {
+ =
           return &run->probes[k];
+        }
+    }
+    if (run->n_probes=
 =3D=3D PROBE_WAVE_MAX)
+    {
+        return NULL;
+    }
+    struct pro=
be *p =3D &run->probes[run->n_probes++];
+    *p =3D (struct probe){ =2Edes=
t =3D dest, =2Edestlen =3D addrlen };
+    return p;
+}
+
+/* Open a probe =
socket for each address family in use, with the socket options
+ * of the c=
onnection socket=2E Returns the number of sockets opened=2E */
+static int
=
+probe_sockets_open(struct probe_run *run, const bool need[PROBE_AF_COUNT],=
 const struct options *o)
+{
+    static const int families[PROBE_AF_COUNT]=
 =3D { AF_INET, AF_INET6 };
+    const struct socket_buffer_size sbs =3D { =
=2Ercvbuf =3D o->rcvbuf, =2Esndbuf =3D o->sndbuf };
+    int opened =3D 0;
=
+
+    for (int i =3D 0; i < PROBE_AF_COUNT; i++)
+    {
+        if (!need=
[i])
+        {
+            continue;
+        }
+        run->sd[i] =3D c=
reate_socket_udp_configured((sa_family_t)families[i], o->sockflags, &sbs,
+=
                                                  o->mark, o->bind_dev, NUL=
L, false, true);
+        if (run->sd[i] =3D=3D SOCKET_UNDEFINED)
+        =
{
+            msg(D_LOW, "server-probe: no usable %s socket, not probing %=
s remotes",
+                addr_family_name(families[i]), addr_family_nam=
e(families[i]));
+            continue;
+        }
+        /* select() can=
 report a datagram that is then dropped, e=2Eg=2E for a bad
+         * che=
cksum, so a blocking recvfrom() could wait past the deadline=2E */
+       =
 set_nonblock(run->sd[i]);
+#ifdef TARGET_ANDROID
+        /* Keep the prob=
es out of the tunnel=2E Done before the wave is timed,
+         * as the c=
all waits for the GUI=2E A local peer is not protected, so
+         * pass=
 a non-local one=2E */
+        for (int k =3D 0; k < run->n_probes; k++)
+=
        {
+            const struct sockaddr *sa =3D &run->probes[k]=2Edest=
=2Eaddr=2Esa;
+            if (probe_af_index(sa->sa_family) =3D=3D i && !a=
ddr_local(sa))
+            {
+                protect_fd_nonlocal(run->sd[=
i], sa);
+                break;
+            }
+        }
+#endif
+       =
 opened++;
+    }
+    return opened;
+}
+
+static void
+probe_sockets_clos=
e(struct probe_run *run)
+{
+    for (int i =3D 0; i < PROBE_AF_COUNT; i++)=

+    {
+        if (run->sd[i] !=3D SOCKET_UNDEFINED)
+        {
+        =
    openvpn_close_socket(run->sd[i]);
+            run->sd[i] =3D SOCKET_UN=
DEFINED;
+        }
+    }
+}
+
+/* Record a received datagram if it answer=
s one of our probes, from the address
+ * and port that probe went to=2E */=

+static void
+probe_handle_reply(struct probe_run *run, const uint8_t *dat=
a, int len,
+                   const struct openvpn_sockaddr *from)
+{
+  =
  struct buffer buf;
+    buf_set_read(&buf, data, (size_t)len);
+    struc=
t probe_reply reply;
+    if (!probe_reply_from_packet(&buf, &reply))
+    =
{
+        return;
+    }
+
+    for (int k =3D 0; k < run->n_probes; k++)
=
+    {
+        struct probe *p =3D &run->probes[k];
+        if (p->sent &=
& !p->answered && probe_reply_answers(&reply, from, p->request_id, &p->dest=
))
+        {
+            p->answered =3D true;
+            p->reply =3D =
reply;
+            run->pending--;
+            if (!run->got_reply)
+    =
        {
+                openvpn_gettimeofday(&run->first_reply, NULL);
+=
                run->got_reply =3D true;
+            }
+            return=
;
+        }
+    }
+}
+
+/* Receive replies until deadline=2E With final, =
also return once no probe is
+ * pending, or once the first reply arrives, =
as it moves the cut-off=2E */
+static void
+probe_receive_until(struct prob=
e_run *run, const struct timeval *deadline, bool final)
+{
+    const bool =
had_reply =3D run->got_reply;
+    while (!final || (run->pending > 0 && ru=
n->got_reply =3D=3D had_reply))
+    {
+        struct timeval tnow, timeou=
t;
+        openvpn_gettimeofday(&tnow, NULL);
+        if (!probe_tv_befor=
e(&tnow, deadline))
+        {
+            return;
+        }
+        tv_=
delta(&timeout, &tnow, deadline);
+
+        fd_set readfds;
+        FD_ZE=
RO(&readfds);
+        socket_descriptor_t maxsd =3D 0;
+        for (int i=
 =3D 0; i < PROBE_AF_COUNT; i++)
+        {
+            if (run->sd[i] !=
=3D SOCKET_UNDEFINED)
+            {
+                openvpn_fd_set(run->s=
d[i], &readfds);
+                if (run->sd[i] > maxsd)
+                =
{
+                    maxsd =3D run->sd[i];
+                }
+          =
  }
+        }
+        const int ready =3D openvpn_select(maxsd + 1, &read=
fds, NULL, NULL, &timeout);
+        if (ready < 0 && openvpn_errno() =3D=
=3D EINTR)
+        {
+            continue; /* a signal we do not act on, =
e=2Eg=2E SIGUSR2 */
+        }
+        if (ready <=3D 0)
+        {
+     =
       return; /* deadline reached, or error */
+        }
+
+        for (=
int i =3D 0; i < PROBE_AF_COUNT; i++)
+        {
+            if (run->sd[i=
] =3D=3D SOCKET_UNDEFINED || !openvpn_fd_isset(run->sd[i], &readfds))
+    =
        {
+                continue;
+            }
+            /* A reply=
 may carry TLVs we do not know yet and must skip, so take
+             * u=
p to a control channel packet=2E One byte more tells a longer,
+           =
  * truncated datagram apart, which we cannot read and drop=2E */
+        =
    uint8_t data[TLS_CHANNEL_BUF_SIZE + 1];
+            struct openvpn_soc=
kaddr from;
+            CLEAR(from);
+            socklen_t fromlen =3D si=
zeof(from);
+            int len =3D (int)recvfrom(run->sd[i], (char *)data=
, (int)sizeof(data), 0,
+                                    (struct sockad=
dr *)&from, &fromlen);
+            if (len > 0 && len <=3D TLS_CHANNEL_BUF=
_SIZE)
+            {
+                probe_handle_reply(run, data, len, &=
from);
+            }
+        }
+    }
+}
+
+/* Send one wave of probes PR=
OBE_SPACING_MS apart, collecting replies in the
+ * gaps=2E Then wait for t=
he first reply, up to the window, and listen on until
+ * PROBE_CUTOFF_MS a=
fter it, or after the final probe if that came later=2E */
+static void
+pr=
obe_wave(struct probe_run *run, const struct signal_info *sig)
+{
+    for =
(int k =3D 0; k < run->n_probes && !sig->signal_received; k++)
+    {
+    =
    if (!probe_send(run, &run->probes[k]))
+        {
+            continue=
;
+        }
+
+        struct timeval gap_end;
+        probe_tv_add_ms(&g=
ap_end, &run->last_send, PROBE_SPACING_MS);
+        if (probe_tv_before(&r=
un->window_end, &gap_end))
+        {
+            gap_end =3D run->window_=
end;
+        }
+        probe_receive_until(run, &gap_end, false);
+    }
=
+
+    /* Before a reply the deadline is the window's end; the first reply
=
+     * shortens it, so compute it again then=2E */
+    while (run->pendin=
g > 0 && !sig->signal_received)
+    {
+        struct timeval deadline =3D=
 run->window_end;
+        if (run->got_reply)
+        {
+            cons=
t struct timeval *anchor =3D &run->last_send;
+            if (probe_tv_bef=
ore(anchor, &run->first_reply))
+            {
+                anchor =3D =
&run->first_reply;
+            }
+            probe_tv_add_ms(&deadline, a=
nchor, PROBE_CUTOFF_MS);
+            if (probe_tv_before(&run->window_end,=
 &deadline))
+            {
+                deadline =3D run->window_end;
=
+            }
+        }
+        const bool had_reply =3D run->got_reply;=

+        probe_receive_until(run, &deadline, true);
+        if (run->got_=
reply =3D=3D had_reply)
+        {
+            break;
+        }
+    }
+}=

+
+/* Permute the connection list so entries appear in ranked order=2E */
=
+static void
+probe_apply_order(struct connection_list *l, const struct pro=
be_result *ranked,
+                  struct gc_arena *gc)
+{
+    struct c=
onnection_entry **reordered =3D gc_malloc(sizeof(*reordered) * (size_t)l->l=
en, false, gc);
+    for (int i =3D 0; i < l->len; i++)
+    {
+        reo=
rdered[i] =3D l->array[ranked[i]=2Eindex];
+    }
+    memcpy(l->array, reo=
rdered, sizeof(*l->array) * (size_t)l->len);
+}
+
+void
+client_probe_and_o=
rder_remotes(struct context *c)
+{
+    /* Probe once per connection list, =
before its first connection attempt:
+     * reconnects keep the probed ord=
er, a reloaded config is probed again=2E
+     * With --ip-remote-hint ever=
y entry connects to the same address, and with
+     * --remote-random-host=
name not to the one we would resolve=2E */
+    struct connection_list *l =
=3D c->options=2Econnection_list;
+    if (!c->options=2Eserver_probe || !l=
 || l->probed || l->len <=3D 1 || c->options=2Eip_remote_hint
+        || (=
c->options=2Esockflags & SF_HOST_RANDOMIZE))
+    {
+        return;
+    }=

+
+    /* The probe sockets are not bound to a local address yet, so a rem=
ote whose
+     * connection socket is would be probed from a different sou=
rce=2E The probes
+     * are not wrapped yet either, and must not go out i=
n plaintext where the
+     * connection is wrapped=2E */
+    for (int i =
=3D 0; i < l->len; i++)
+    {
+        const struct connection_entry *ce =
=3D l->array[i];
+        if (!probe_eligible(ce))
+        {
+            =
continue;
+        }
+        if (ce->bind_local)
+        {
+            l=
->probed =3D true;
+            msg(M_INFO, "server-probe: %s:%s binds a lo=
cal address (--local, --lport, --bind,"
+                        " or no --=
client/--pull/--nobind); not probing, using configured order",
+           =
     ce->remote, ce->remote_port);
+            return;
+        }
+       =
 if (ce->tls_auth_file || ce->tls_crypt_file || ce->tls_crypt_v2_file)
+   =
     {
+            l->probed =3D true;
+            msg(M_INFO, "server-pr=
obe: %s:%s uses --tls-auth, --tls-crypt or --tls-crypt-v2;"
+              =
          " not probing, using configured order",
+                ce->remo=
te, ce->remote_port);
+            return;
+        }
+    }
+
+    struct =
gc_arena gc =3D gc_new();
+    struct probe_run run =3D { =2Esd =3D { SOCKE=
T_UNDEFINED, SOCKET_UNDEFINED } };
+    run=2Eprobes =3D gc_malloc(sizeof(*=
run=2Eprobes) * (size_t)l->len, true, &gc);
+    struct probe **probe_of =
=3D gc_malloc(sizeof(*probe_of) * (size_t)l->len, true, &gc);
+    struct p=
robe_result *results =3D gc_malloc(sizeof(*results) * (size_t)l->len, true,=
 &gc);
+
+    /* Resolve every remote first, so only the address families i=
n use get a
+     * probe socket=2E ce->af honours a udp4/udp6 remote, as t=
he connection does=2E */
+    bool need_af[PROBE_AF_COUNT] =3D { false, fal=
se };
+    int beyond =3D 0; /* entries not probed, as the wave is full */
=
+    for (int i =3D 0; i < l->len; i++)
+    {
+        results[i]=2Eindex =
=3D i;
+
+        const struct connection_entry *ce =3D l->array[i];
+     =
   if (!probe_eligible(ce) || c->sig->signal_received)
+        {
+        =
    continue;
+        }
+        /* with --preresolve the address is alrea=
dy in the cache */
+        const unsigned int flags =3D GETADDR_RESOLVE | =
GETADDR_TRY_ONCE | GETADDR_DATAGRAM;
+        struct addrinfo *ai =3D NULL;=

+        const bool cached =3D get_cached_dns_entry(c->c1=2Edns_cache, ce-=
>remote, ce->remote_port,
+                                                =
 ce->af, flags, &ai)
+                            =3D=3D 0;
+        if (!c=
ached
+            && (openvpn_getaddrinfo(flags, ce->remote, ce->remote_po=
rt, 0, c->sig, ce->af, &ai) !=3D 0
+                || !ai))
+        {
+  =
          msg(D_LOW, "server-probe: %s:%s: could not resolve", ce->remote, =
ce->remote_port);
+            continue;
+        }
+        /* the first a=
ddress, as getaddrinfo() ordered them */
+        if (ai->ai_family =3D=3D =
AF_INET || ai->ai_family =3D=3D AF_INET6)
+        {
+            probe_of[=
i] =3D probe_add(&run, ai->ai_addr, (socklen_t)ai->ai_addrlen);
+          =
  need_af[probe_af_index(ai->ai_family)] |=3D probe_of[i] !=3D NULL;
+     =
       beyond +=3D probe_of[i] =3D=3D NULL;
+        }
+        if (!cached=
)
+        {
+            freeaddrinfo(ai);
+        }
+    }
+
+    /* All=
 probes carry the same session id and timestamp, taken after
+     * resolu=
tion so a slow resolver cannot make it stale; only the request_id
+     * d=
iffers=2E We never continue a handshake from a reply, so ask for a probe
+ =
    * only: the server then answers connect_lifetime 0, and it does not mea=
n
+     * the connection is refused=2E */
+    update_time();
+    session_=
id_random(&run=2Eclient_sid);
+    run=2Ereq =3D (struct probe_request){ =
=2Etimestamp =3D (uint64_t)now,
+                                      =2Ef=
lags =3D PROBE_REQUEST_FLAG_PROBE_ONLY };
+
+    if (c->sig->signal_receive=
d)
+    {
+        gc_free(&gc);
+        return; /* probe again after the =
restart */
+    }
+    if (probe_sockets_open(&run, need_af, &c->options) =
=3D=3D 0)
+    {
+        l->probed =3D true;
+        msg(M_INFO, "server-=
probe: nothing to probe; using configured order");
+        gc_free(&gc);
+=
        return;
+    }
+
+    struct timeval start;
+    openvpn_gettimeofd=
ay(&start, NULL);
+    probe_tv_add_ms(&run=2Ewindow_end, &start, PROBE_WIN=
DOW_MS);
+
+    const bool timer_raised =3D probe_timer_resolution_begin();=

+    probe_wave(&run, c->sig);
+    probe_timer_resolution_end(timer_raise=
d);
+    probe_sockets_close(&run);
+    if (c->sig->signal_received)
+    =
{
+        gc_free(&gc);
+        return; /* probe again after the restart =
*/
+    }
+    l->probed =3D true;
+
+    /* Credit each entry with its pro=
be's outcome and log it, while results[i]
+     * still maps to array[i]=2E=
 */
+    int probed =3D 0, responded =3D 0, unprobed =3D 0;
+    for (int i=
 =3D 0; i < l->len; i++)
+    {
+        const struct connection_entry *ce =
=3D l->array[i];
+        const struct probe *p =3D probe_of[i];
+        i=
f (!p)
+        {
+            continue;
+        }
+        if (!p->sent)
=
+        {
+            unprobed++;
+            continue;
+        }
+    =
    probed++;
+        if (p->answered)
+        {
+            results[i]=
=2Eresponded =3D true;
+            results[i]=2Ereply =3D p->reply;
+     =
       responded++;
+            msg(D_LOW, "server-probe: %s:%s answered (=
priority %d, weight %d)", ce->remote,
+                ce->remote_port, p->=
reply=2Epriority, p->reply=2Eweight);
+        }
+        else
+        {
+=
            msg(D_LOW, "server-probe: %s:%s did not answer", ce->remote, ce=
->remote_port);
+        }
+    }
+    if (unprobed || beyond)
+    {
+    =
    msg(D_LOW, "server-probe: %d remote(s) not probed (no usable socket, or=
 beyond %d probes)",
+            unprobed + beyond, PROBE_WAVE_MAX);
+    =
}
+
+    /* Rank best-first and reorder the connection list accordingly=2E =
Without a
+     * round-trip time every responder is a candidate, so the ma=
rgin is moot=2E */
+    probe_rank_results(results, l->len, -1, get_random)=
;
+    probe_apply_order(l, results, &gc);
+
+    msg(M_INFO, "server-probe=
: %d of %d probed remote(s) answered; %s", responded, probed,
+        resp=
onded ? "connecting best-first" : "keeping the configured order");
+    for=
 (int i =3D 0; i < l->len; i++)
+    {
+        msg(D_LOW, "server-probe:  =
 %d=2E %s:%s", i + 1, l->array[i]->remote,
+            l->array[i]->remote=
_port);
+    }
+
+    gc_free(&gc);
+}
diff --git a/src/openvpn/probe_clien=
t=2Eh b/src/openvpn/probe_client=2Eh
new file mode 100644
index 0000000=2E=
=2Ec2c40f6
--- /dev/null
+++ b/src/openvpn/probe_client=2Eh
@@ -0,0 +1,44 @=
@
+/*
+ *  OpenVPN -- An application to securely tunnel IP networks
+ *    =
         over a single TCP/UDP port, with support for SSL/TLS-based
+ *    =
         session authentication and key exchange,
+ *             packet en=
cryption, packet authentication, and
+ *             packet compression=2E
=
+ *
+ *  Copyright (C) 2002-2026 OpenVPN Inc <sales@openvpn=2Enet>
+ *
+ * =
 This program is free software; you can redistribute it and/or modify
+ *  =
it under the terms of the GNU General Public License version 2
+ *  as publ=
ished by the Free Software Foundation=2E
+ *
+ *  This program is distribut=
ed in the hope that it will be useful,
+ *  but WITHOUT ANY WARRANTY; witho=
ut even the implied warranty of
+ *  MERCHANTABILITY or FITNESS FOR A PARTI=
CULAR PURPOSE=2E  See the
+ *  GNU General Public License for more details=
=2E
+ *
+ *  You should have received a copy of the GNU General Public Lice=
nse along
+ *  with this program; if not, see <https://www=2Egnu=2Eorg/lice=
nses/>=2E
+ */
+
+/**
+ * @file
+ * Client-side server-probe phase: before =
connecting, optionally probe the
+ * configured UDP remotes with a P_CONTRO=
L_V2 probe request and order them
+ * best-first, so the connection loop tr=
ies the most suitable server first=2E
+ */
+
+#ifndef PROBE_CLIENT_H
+#defi=
ne PROBE_CLIENT_H
+
+struct context;
+
+/**
+ * Probe the configured UDP re=
motes and reorder the connection list best-first=2E
+ *
+ * Does nothing un=
less --server-probe is enabled=2E On any failure (or if no
+ * server answe=
rs), the configured remote order is left unchanged and the
+ * normal conne=
ction sequence proceeds=2E
+ */
+void client_probe_and_order_remotes(struct=
 context *c);
+
+#endif /* PROBE_CLIENT_H */
diff --git a/src/openvpn/socke=
t=2Ec b/src/openvpn/socket=2Ec
index 27b4236=2E=2Ee9f129f 100644
--- a/src/=
openvpn/socket=2Ec
+++ b/src/openvpn/socket=2Ec
@@ -374,7 +374,7 @@
 }
 
 #=
ifdef TARGET_ANDROID
-static void
+void
 protect_fd_nonlocal(int fd, const =
struct sockaddr *addr)
 {
     if (!management)
diff --git a/src/openvpn/so=
cket=2Eh b/src/openvpn/socket=2Eh
index cc9519b=2E=2E75f8191 100644
--- a/s=
rc/openvpn/socket=2Eh
+++ b/src/openvpn/socket=2Eh
@@ -373,6 +373,12 @@
 vo=
id sd_close(socket_descriptor_t *sd);
 #endif
 
+#ifdef TARGET_ANDROID
+/* =
Hand fd to the VPNService API to keep it out of the tunnel; a no-op for a
+=
 * local addr=2E */
+void protect_fd_nonlocal(int fd, const struct sockaddr=
 *addr);
+#endif
+
 void bad_address_length(int actual, int expected);
 
 /=
* IPV4_INVALID_ADDR: returned by link_socket_current_remote()
diff --git a/=
src/openvpn/ssl_pkt=2Ec b/src/openvpn/ssl_pkt=2Ec
index 2949b2e=2E=2E36f03f=
2 100644
--- a/src/openvpn/ssl_pkt=2Ec
+++ b/src/openvpn/ssl_pkt=2Ec
@@ -34=
,6 +34,7 @@
 #include "siphash=2Eh"
 #include "tls_crypt=2Eh"
 #include "co=
ntrol_msg=2Eh"
+#include "probe=2Eh"
 
 /*
  * Dependent on hmac size, opco=
de size, and session_id size=2E
@@ -488,6 +489,14 @@
     return buf;
 }
 
=
+bool
+probe_reply_from_packet(struct buffer *packet, struct probe_reply *r=
eply)
+{
+    /* [opcode | key_id] [server session id] [TLVs] */
+    retur=
n BLEN(packet) >=3D 1 + (int)SID_SIZE && (*BPTR(packet) >> P_OPCODE_SHIFT) =
=3D=3D P_CONTROL_V2
+           && buf_advance(packet, 1 + SID_SIZE) && pro=
be_reply_find(packet, reply);
+}
+
 struct session_id
 calculate_session_id=
_hmac(struct session_id client_sid, const struct openvpn_sockaddr *from,
  =
                         const uint8_t *key, int handwindow, int offset)
di=
ff --git a/src/openvpn/ssl_pkt=2Eh b/src/openvpn/ssl_pkt=2Eh
index 4390b3f=
=2E=2Efd99325 100644
--- a/src/openvpn/ssl_pkt=2Eh
+++ b/src/openvpn/ssl_pk=
t=2Eh
@@ -296,6 +296,19 @@
                                              co=
nst struct session_id *own_sid,
                                           =
   const struct buffer *payload);
 
+struct probe_reply;
+
+/**
+ * Read th=
e probe reply from a received datagram: a P_CONTROL_V2 packet holding
+ * o=
ne=2E Which probe it answers, by request_id and source address and port, is=

+ * for the caller to check=2E
+ *
+ * @param packet   the datagram; consu=
med as it is read
+ * @param reply    filled with the probe reply on succes=
s
+ * @return true if the datagram is a well-formed probe reply
+ */
+bool =
probe_reply_from_packet(struct buffer *packet, struct probe_reply *reply);
=
+
 
 /**
  * Extracts a control channel message from buf and adjusts the si=
ze of
diff --git a/tests/unit_tests/openvpn/test_pkt=2Ec b/tests/unit_tests=
/openvpn/test_pkt=2Ec
index 9b12bdb=2E=2E23f28b2 100644
--- a/tests/unit_te=
sts/openvpn/test_pkt=2Ec
+++ b/tests/unit_tests/openvpn/test_pkt=2Ec
@@ -10=
00,6 +1000,51 @@
     free_tas(&tas_server);
 }
 
+/* A reply packet as a s=
erver sends it: [opcode | key_id] [session id] [reply TLV]=2E */
+static st=
ruct buffer
+reply_packet(uint8_t opcode, uint64_t request_id, struct gc_ar=
ena *gc)
+{
+    struct buffer buf =3D alloc_buf_gc(128, gc);
+    const st=
ruct session_id sid =3D { { 1, 2, 3, 4, 5, 6, 7, 8 } };
+    const struct p=
robe_reply reply =3D { =2Erequest_id =3D request_id, =2Epriority =3D 3 };
+=
    assert_true(buf_write_u8(&buf, (uint8_t)(opcode << P_OPCODE_SHIFT)));
+=
    assert_true(session_id_write(&sid, &buf));
+    assert_true(probe_reply=
_write(&buf, &reply));
+    return buf;
+}
+
+/* A reply packet is read wit=
h its request_id and values=2E */
+static void
+test_probe_reply_from_packe=
t(void **ut_state)
+{
+    struct gc_arena gc =3D gc_new();
+    struct pro=
be_reply out =3D { 0 };
+
+    struct buffer buf =3D reply_packet(P_CONTROL=
_V2, 1003, &gc);
+    assert_true(probe_reply_from_packet(&buf, &out));
+  =
  assert_true(out=2Erequest_id =3D=3D 1003);
+    assert_int_equal(out=2Epr=
iority, 3);
+
+    gc_free(&gc);
+}
+
+/* Another opcode, or a packet too s=
hort for a session id, is no probe reply=2E */
+static void
+test_probe_rep=
ly_from_packet_rejects(void **ut_state)
+{
+    struct gc_arena gc =3D gc_n=
ew();
+    struct probe_reply out =3D { 0 };
+
+    struct buffer buf =3D r=
eply_packet(P_CONTROL_V1, 1000, &gc);
+    assert_false(probe_reply_from_pa=
cket(&buf, &out));
+
+    buf =3D reply_packet(P_CONTROL_V2, 1000, &gc);
+ =
   buf=2Elen =3D (int)SID_SIZE; /* opcode and all but one session id byte *=
/
+    assert_false(probe_reply_from_packet(&buf, &out));
+
+    gc_free(&g=
c);
+}
+
 static void
 test_extract_control_message(void **ut_state)
 {
@@ =
-1056,6 +1101,8 @@
         cmocka_unit_test(test_control_v2_standalone_tls=
_auth),
         cmocka_unit_test(test_control_v2_standalone_tls_crypt),
  =
       cmocka_unit_test(test_write_control_auth_out_buf),
+        cmocka_u=
nit_test(test_probe_reply_from_packet),
+        cmocka_unit_test(test_prob=
e_reply_from_packet_rejects),
         cmocka_unit_test(test_extract_contro=
l_message),
         cmocka_unit_test(test_tlv_write_u16_wire_format),
    =
     cmocka_unit_test(test_tlv_header_roundtrip),
@@ -1090,6 +1137,8 @@
   =
      cmocka_unit_test(test_probe_reply_find_rejects_unknown_mandatory),
  =
       cmocka_unit_test(test_probe_reply_find_missing),
         cmocka_uni=
t_test(test_probe_reply_find_request_tlv),
+        cmocka_unit_test(test_p=
robe_reply_answers),
+        cmocka_unit_test(test_probe_reply_answers_v6)=
,
         cmocka_unit_test(test_rank_responder_before_nonresponder),
     =
    cmocka_unit_test(test_rank_by_priority),
         cmocka_unit_test(test=
_rank_candidate_band),
diff --git a/tests/unit_tests/openvpn/test_probe=2Ec=
 b/tests/unit_tests/openvpn/test_probe=2Ec
index 594132a=2E=2Eadc4cb5 10064=
4
--- a/tests/unit_tests/openvpn/test_probe=2Ec
+++ b/tests/unit_tests/open=
vpn/test_probe=2Ec
@@ -32,6 +32,7 @@
 #include <cmocka=2Eh>
 
 #include "co=
ntrol_msg=2Eh"
+#include "socket_util=2Eh"
 #include "probe=2Eh"
 #include =
"test_common=2Eh"
 #include "test_probe=2Eh"
@@ -505,19 +506,19 @@
 void
 t=
est_probe_timestamp_in_window(void **state)
 {
-    const uint64_t now =3D =
1000000;
+    const uint64_t now_secs =3D 1000000;
     const uint64_t wind=
ow =3D 30;
 
-    assert_true(probe_timestamp_in_window(now, now, window));=

-    assert_true(probe_timestamp_in_window(now - window, now, window));
- =
   assert_true(probe_timestamp_in_window(now + window, now, window));
-    =
assert_false(probe_timestamp_in_window(now - window - 1, now, window));
-  =
  assert_false(probe_timestamp_in_window(now + window + 1, now, window));
+=
    assert_true(probe_timestamp_in_window(now_secs, now_secs, window));
+  =
  assert_true(probe_timestamp_in_window(now_secs - window, now_secs, window=
));
+    assert_true(probe_timestamp_in_window(now_secs + window, now_secs,=
 window));
+    assert_false(probe_timestamp_in_window(now_secs - window - =
1, now_secs, window));
+    assert_false(probe_timestamp_in_window(now_secs=
 + window + 1, now_secs, window));
 
     /* a timestamp of 0, and one near=
 the end of the range, must not wrap into
      * the window */
-    assert=
_false(probe_timestamp_in_window(0, now, window));
-    assert_false(probe_=
timestamp_in_window(UINT64_MAX, now, window));
+    assert_false(probe_time=
stamp_in_window(0, now_secs, window));
+    assert_false(probe_timestamp_in=
_window(UINT64_MAX, now_secs, window));
 }
 
 /* A well-formed request with=
 a timestamp inside the window=2E */
@@ -527,12 +528,12 @@
     struct gc_a=
rena gc =3D gc_new();
     struct buffer buf =3D alloc_buf_gc(128, &gc);
 
=
-    const uint64_t now =3D 1000000;
-    const struct probe_request in =3D=
 { =2Erequest_id =3D 1, =2Etimestamp =3D now };
+    const uint64_t now_sec=
s =3D 1000000;
+    const struct probe_request in =3D { =2Erequest_id =3D 1=
, =2Etimestamp =3D now_secs };
     assert_true(probe_request_write(&buf, &=
in));
 
     struct probe_request req =3D { 0 };
-    assert_int_equal(prob=
e_request_check(&buf, now, 30, &req), PROBE_OK);
+    assert_int_equal(prob=
e_request_check(&buf, now_secs, 30, &req), PROBE_OK);
     assert_true(req=
=2Erequest_id =3D=3D 1);
 
     gc_free(&gc);
@@ -546,12 +547,12 @@
     st=
ruct gc_arena gc =3D gc_new();
     struct buffer buf =3D alloc_buf_gc(128,=
 &gc);
 
-    const uint64_t now =3D 1000000;
-    const struct probe_reque=
st in =3D { =2Erequest_id =3D 7, =2Etimestamp =3D now - 1000 };
+    const =
uint64_t now_secs =3D 1000000;
+    const struct probe_request in =3D { =2E=
request_id =3D 7, =2Etimestamp =3D now_secs - 1000 };
     assert_true(prob=
e_request_write(&buf, &in));
 
     struct probe_request req =3D { 0 };
-  =
  assert_int_equal(probe_request_check(&buf, now, 30, &req), PROBE_STALE);
=
+    assert_int_equal(probe_request_check(&buf, now_secs, 30, &req), PROBE_=
STALE);
     assert_true(req=2Erequest_id =3D=3D 7);
 
     gc_free(&gc);
@=
@ -719,6 +720,66 @@
     assert_int_equal(r[2]=2Eindex, 1);
 }
 
+static st=
ruct openvpn_sockaddr
+sockaddr_v4(const char *ip, uint16_t port)
+{
+    s=
truct openvpn_sockaddr a;
+    CLEAR(a);
+    a=2Eaddr=2Ein4=2Esin_family =
=3D AF_INET;
+    a=2Eaddr=2Ein4=2Esin_port =3D htons(port);
+    assert_in=
t_equal(inet_pton(AF_INET, ip, &a=2Eaddr=2Ein4=2Esin_addr), 1);
+    return=
 a;
+}
+
+static struct openvpn_sockaddr
+sockaddr_v6(const char *ip, uint1=
6_t port)
+{
+    struct openvpn_sockaddr a;
+    CLEAR(a);
+    a=2Eaddr=
=2Ein6=2Esin6_family =3D AF_INET6;
+    a=2Eaddr=2Ein6=2Esin6_port =3D hton=
s(port);
+    assert_int_equal(inet_pton(AF_INET6, ip, &a=2Eaddr=2Ein6=2Esi=
n6_addr), 1);
+    return a;
+}
+
+/* A reply counts only with the probe's =
request_id, from the address and port
+ * the probe went to=2E */
+void
+te=
st_probe_reply_answers(void **state)
+{
+    const struct probe_reply reply=
 =3D { =2Erequest_id =3D 0x1122334455667788 };
+    const struct openvpn_so=
ckaddr dest =3D sockaddr_v4("192=2E0=2E2=2E1", 1194);
+
+    struct openvpn=
_sockaddr from =3D dest;
+    assert_true(probe_reply_answers(&reply, &from=
, 0x1122334455667788, &dest));
+    assert_false(probe_reply_answers(&reply=
, &from, 0x1122334455667789, &dest));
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

Gerrit-PatchSet: 43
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

--Jl60ARsGUmE=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Ralf Lici, Steffan Karger=2E </p>
<p>Le=
v Stipakov <strong>uploaded patch set #43</strong> to this change=2E</p><p>=
<a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747?usp=3Demail">Vie=
w Change</a></p><pre class=3D"blocks" style=3D"font-family: monospace,monos=
pace; white-space: pre-wrap;">probe: Add --server-probe to order client rem=
otes by probe<br><br>With --server-probe, a client sends a probe request to=
 its UDP remotes<br>before the first connection and reorders the connection=
 list by the<br>replies, so the best server is tried first=2E Off by defaul=
t=2E<br><br>The probe phase lives in probe_client=2Ec behind one call from =
init=2Ec=2E<br>Each remote is probed at its first resolved address, from on=
e UDP socket<br>per address family with the connection socket&#39;s options=
 (--bind-dev,<br>--mark, socket flags, buffer sizes)=2E Entries that resolv=
e to the same<br>address and port share one probe and its reply=2E<br><br>A=
 reply is accepted only from the probed address and port, and only if<br>it=
 echoes that probe&#39;s request_id, which is random per probe=2E The probe=
s<br>set probe_only, as the client never continues a handshake from a reply=
=2E<br><br>probe_reply_from_packet() goes into ssl_pkt=2Ec with the other p=
acket<br>framing, and the reply checks into probe_reply_answers() in probe=
=2Ec, so<br>both can be unit tested=2E<br><br>--server-probe is rejected wi=
th --tls-server=2E Probing is skipped while<br>any UDP remote uses --tls-au=
th, --tls-crypt or --tls-crypt-v2, until the<br>probes are wrapped, and wit=
h --ip-remote-hint or --remote-random-hostname=2E<br><br>One wave carries a=
t most 32 probes, 5 ms apart=2E We wait for the first<br>reply, then listen=
 until 50 ms after it, or after the last probe if that<br>was sent later=2E=
 The whole run never takes more than half a second=2E On<br>Windows the run=
 asks for a 1 ms timer resolution, as the default ~15=2E6 ms<br>tick is coa=
rser than both intervals; CMake now links winmm for that, as<br>autotools a=
lready did=2E<br><br>A connection list is probed once, also when no server =
answered:<br>reconnects and SIGUSR1 keep the probed order, a SIGHUP probes =
the<br>reloaded list again=2E<br><br>Small helpers: openvpn_fd_isset() in f=
dmisc=2Eh, the counterpart of<br>openvpn_fd_set() without a sign conversion=
, and protect_fd_nonlocal() is<br>exported so the probe sockets on Android =
stay out of the tunnel=2E<br><br>probe=2Ec now sees the global now through =
socket_util=2Eh, so the arguments<br>of that name become now_secs=2E<br><br=
>Left for follow-ups: binding the probe sockets like a locally bound<br>con=
nection socket (until then probing is skipped if any remote binds),<br>roun=
d-trip time and the latency margin, control-channel wrapping, a<br>second w=
ave for remotes beyond the first, and continuing the handshake<br>from the =
CONTROL_V2 replies without HARD_RESETs=2E<br><br>Change-Id: I5a7e9e13b9f954=
8b7ff717daae2b4a9cde3c06f2<br>Signed-off-by: Lev Stipakov &lt;lev@openvpn=
=2Enet&gt;<br>---<br>M CMakeLists=2Etxt<br>M doc/man-sections/client-option=
s=2Erst<br>M src/openvpn/Makefile=2Eam<br>M src/openvpn/fdmisc=2Eh<br>M src=
/openvpn/init=2Ec<br>M src/openvpn/options=2Ec<br>M src/openvpn/options=2Eh=
<br>M src/openvpn/probe=2Ec<br>M src/openvpn/probe=2Eh<br>A src/openvpn/pro=
be_client=2Ec<br>A src/openvpn/probe_client=2Eh<br>M src/openvpn/socket=2Ec=
<br>M src/openvpn/socket=2Eh<br>M src/openvpn/ssl_pkt=2Ec<br>M src/openvpn/=
ssl_pkt=2Eh<br>M tests/unit_tests/openvpn/test_pkt=2Ec<br>M tests/unit_test=
s/openvpn/test_probe=2Ec<br>M tests/unit_tests/openvpn/test_probe=2Eh<br>18=
 files changed, 930 insertions(+), 25 deletions(-)<br><br></pre><pre class=
=3D"blocks" style=3D"font-family: monospace,monospace; white-space: pre-wra=
p;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/47/174=
7/43</pre><pre style=3D"font-family: monospace,monospace; white-space: pre-=
wrap;"><span>diff --git a/CMakeLists=2Etxt b/CMakeLists=2Etxt</span><br><sp=
an>index 97aa81b=2E=2E81d100c 100644</span><br><span>--- a/CMakeLists=2Etxt=
</span><br><span>+++ b/CMakeLists=2Etxt</span><br><span>@@ -358,7 +358,8 @@=
</span><br><span>         if (WIN32)</span><br><span>             target_li=
nk_libraries(${target} PUBLIC</span><br><span>                 ws2_32=2Elib=
 crypt32=2Elib fwpuclnt=2Elib iphlpapi=2Elib</span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-                wininet=2Elib setupapi=2Elib rpcrt4=
=2Elib wtsapi32=2Elib ncrypt=2Elib bcrypt=2Elib)</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+                wininet=2Elib setupapi=2Elib r=
pcrt4=2Elib wtsapi32=2Elib ncrypt=2Elib bcrypt=2Elib</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+                winmm=2Elib)</span><br><s=
pan>         endif ()</span><br><span> </span><br><span>     endif ()</span=
><br><span>@@ -581,6 +582,8 @@</span><br><span>     src/openvpn/pool=2Eh</s=
pan><br><span>     src/openvpn/probe=2Ec</span><br><span>     src/openvpn/p=
robe=2Eh</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    src/ope=
nvpn/probe_client=2Ec</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    src/openvpn/probe_client=2Eh</span><br><span>     src/openvpn/proto=
=2Ec</span><br><span>     src/openvpn/proto=2Eh</span><br><span>     src/op=
envpn/proxy=2Ec</span><br><span>diff --git a/doc/man-sections/client-option=
s=2Erst b/doc/man-sections/client-options=2Erst</span><br><span>index 16309=
f9=2E=2E4960308 100644</span><br><span>--- a/doc/man-sections/client-option=
s=2Erst</span><br><span>+++ b/doc/man-sections/client-options=2Erst</span><=
br><span>@@ -601,6 +601,37 @@</span><br><span>   seconds for a response bef=
ore trying the next server=2E The default value</span><br><span>   is :code=
:`120`=2E This timeout includes proxy and TCP connect timeouts=2E</span><br=
><span> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+--server-pr=
obe</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  Before the fir=
st connection attempt, probe the configured UDP remotes</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+  out-of-band and reorder the connectio=
n list based on the replies=2E</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  A smal=
l probe message is sent to the first resolved address of each UDP</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+  remote, and each answering =
server replies with its advertised priority</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+  and weight=2E Servers that answered are tried bef=
ore those that did not,</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+  grouped by priority (lowest first); within a priority group, servers =
are</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  picked by weig=
hted-random selection, as in DNS SRV records=2E All other</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+  remotes, including TCP ones and tho=
se behind a SOCKS proxy, follow in</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+  their configured order=2E A reply counts only if it comes =
from the address</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  a=
nd port the probe went to=2E</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  No remot=
e is probed if any UDP remote uses control-channel wrapping</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+  (``--tls-auth``, ``--tls-crypt`` =
or ``--tls-crypt-v2``), which the probe</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+  does not support yet, or binds a local address (``--l=
ocal``,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  ``--lport`=
`, ``--bind``, or by default without ``--client``, ``--pull``</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+  or ``--nobind``), nor with ``--=
ip-remote-hint`` or</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
  ``--remote-random-hostname``=2E</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  At =
most 32 addresses are probed; further remotes are not=2E The probes go</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+  out 5 ms apart=2E Repl=
ies are collected until 50 ms after the first reply,</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+  or after the final probe if that was se=
nt later, so probing usually</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+  delays the first connection attempt by the time needed to resolv=
e each</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  remote plus=
 a few tens of milliseconds=2E Without any reply, it waits half</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+  a second; the probing itself =
never takes longer=2E Probing runs once per</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+  configuration, before its first connection: recon=
nects and SIGUSR1</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
restarts keep the probed order, also when nothing could be probed or no</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+  server answered, and =
a SIGHUP probes again=2E Ordering by probe replaces</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+  any order that ``--remote-random`` prod=
uced=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><=
span> --static-challenge args</span><br><span>   Enable static challenge/re=
sponse protocol</span><br><span> </span><br><span>diff --git a/src/openvpn/=
Makefile=2Eam b/src/openvpn/Makefile=2Eam</span><br><span>index 4c8edea=2E=
=2E1477e11 100644</span><br><span>--- a/src/openvpn/Makefile=2Eam</span><br=
><span>+++ b/src/openvpn/Makefile=2Eam</span><br><span>@@ -122,6 +122,7 @@<=
/span><br><span> 	plugin=2Ec plugin=2Eh \</span><br><span> 	pool=2Ec pool=
=2Eh \</span><br><span> 	probe=2Ec probe=2Eh \</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+	probe_client=2Ec probe_client=2Eh \</span><br><=
span> 	proto=2Ec proto=2Eh \</span><br><span> 	proxy=2Ec proxy=2Eh \</span>=
<br><span> 	ps=2Ec ps=2Eh \</span><br><span>diff --git a/src/openvpn/fdmisc=
=2Eh b/src/openvpn/fdmisc=2Eh</span><br><span>index 732427b=2E=2Eb5079bc 10=
0644</span><br><span>--- a/src/openvpn/fdmisc=2Eh</span><br><span>+++ b/src=
/openvpn/fdmisc=2Eh</span><br><span>@@ -48,6 +48,18 @@</span><br><span>    =
 FD_SET(fd, setp);</span><br><span> #endif</span><br><span> }</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+/* FD_ISSET() for an fd that was added with openvpn_=
fd_set() */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static i=
nline bool</span><br><span style=3D"color: hsl(120, 100%, 40%);">+openvpn_f=
d_isset(socket_descriptor_t fd, const fd_set *setp)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+#ifndef _WIN32</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    return FD_ISSET((unsigned int)fd, setp); /* see openvpn_fd_s=
et() */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#else</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    return FD_ISSET(fd, se=
tp);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#endif</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+</span><br><span> #undef FD_SET /* prevent dir=
ect use of FD_SET() */</span><br><span> </span><br><span> #endif        /* =
FD_MISC_H */</span><br><span>diff --git a/src/openvpn/init=2Ec b/src/openvp=
n/init=2Ec</span><br><span>index fdb26ab=2E=2E82bf105 100644</span><br><spa=
n>--- a/src/openvpn/init=2Ec</span><br><span>+++ b/src/openvpn/init=2Ec</sp=
an><br><span>@@ -47,6 +47,7 @@</span><br><span> #include &quot;ssl_ncp=2Eh&=
quot;</span><br><span> #include &quot;tls_crypt=2Eh&quot;</span><br><span> =
#include &quot;forward=2Eh&quot;</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+#include &quot;probe_client=2Eh&quot;</span><br><span> #includ=
e &quot;auth_token=2Eh&quot;</span><br><span> #include &quot;mss=2Eh&quot;<=
/span><br><span> #include &quot;mudp=2Eh&quot;</span><br><span>@@ -4379,6 +=
4380,14 @@</span><br><span>         }</span><br><span>     }</span><br><spa=
n> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* Probe con=
figured remotes and reorder them best-first (--server-probe);</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+     * no-op otherwise=2E Must ru=
n before next_connection_entry() picks a remote=2E */</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    client_probe_and_order_remotes(c);</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (IS_SIG(c))</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+        goto sig;</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+</span><br><span>     /* Resets all values to the ini=
tial values from the config where needed */</span><br><span>     pre_connec=
t_restore(&amp;c-&gt;options, &amp;c-&gt;c2=2Egc);</span><br><span> </span>=
<br><span>diff --git a/src/openvpn/options=2Ec b/src/openvpn/options=2Ec</s=
pan><br><span>index 68d8062=2E=2E060288e 100644</span><br><span>--- a/src/o=
penvpn/options=2Ec</span><br><span>+++ b/src/openvpn/options=2Ec</span><br>=
<span>@@ -159,6 +159,8 @@</span><br><span>     &quot;                      =
udp6, tcp6-server, tcp6-client\n&quot;</span><br><span>     &quot;--proto-f=
orce p : only consider protocol p in list of connection profiles=2E\n&quot;=
</span><br><span>     &quot;                  p =3D udp or tcp\n&quot;</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    &quot;--server-probe=
  : For client, probe the UDP remotes before connecting and\n&quot;</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    &quot;                 =
 try them best-first=2E\n&quot;</span><br><span>     &quot;--connect-retry =
n [m] : For client, number of seconds to wait between\n&quot;</span><br><sp=
an>     &quot;                  connection retries (default=3D%d)=2E On rep=
eated retries\n&quot;</span><br><span>     &quot;                  the wait=
 time is exponentially increased to a maximum of m\n&quot;</span><br><span>=
@@ -1994,6 +1996,11 @@</span><br><span>         msg(M_USAGE, &quot;OpenVPN =
configuration must use either --tls-server or --tls-client&quot;);</span><b=
r><span>     }</span><br><span> </span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    if (options-&gt;tls_server &amp;&amp; options-&gt;server_p=
robe)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+        msg(M_USAGE, &quot;-=
-server-probe can only be used with --tls-client or --client&quot;);</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+</span><br><span>     if (options-&gt;ss=
l_flags &amp; (SSLF_CLIENT_CERT_NOT_REQUIRED | SSLF_CLIENT_CERT_OPTIONAL))<=
/span><br><span>     {</span><br><span>         msg(M_WARN, &quot;WARNING: =
POTENTIALLY DANGEROUS OPTION &quot;</span><br><span>@@ -4944,6 +4951,11 @@<=
/span><br><span>         VERIFY_PERMISSION(OPT_P_GENERAL);</span><br><span>=
         options-&gt;mtu_test =3D true;</span><br><span>     }</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    else if (streq(p[0], &quot;s=
erver-probe&quot;) &amp;&amp; !p[1])</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+        VERIFY_PERMISSION(OPT_P_GENERAL);</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+        options-&gt;server_probe =3D true;</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span>     =
else if (streq(p[0], &quot;nice&quot;) &amp;&amp; p[1] &amp;&amp; !p[2])</s=
pan><br><span>     {</span><br><span>         VERIFY_PERMISSION(OPT_P_NICE)=
;</span><br><span>diff --git a/src/openvpn/options=2Eh b/src/openvpn/option=
s=2Eh</span><br><span>index 0112c5f=2E=2E466b79b 100644</span><br><span>---=
 a/src/openvpn/options=2Eh</span><br><span>+++ b/src/openvpn/options=2Eh</s=
pan><br><span>@@ -204,6 +204,7 @@</span><br><span>     int len;</span><br><=
span>     int current;</span><br><span>     struct connection_entry **array=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    bool probed; /=
* --server-probe has seen this list */</span><br><span> };</span><br><span>=
 </span><br><span> struct remote_list</span><br><span>@@ -341,6 +342,8 @@</=
span><br><span> </span><br><span>     bool mtu_test;</span><br><span> </spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    bool server_probe; /=
* client: probe remotes (--server-probe) and connect best-first */</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span>     bool m=
lock;</span><br><span> </span><br><span>     int keepalive_ping; /* a proxy=
 for ping/ping-restart */</span><br><span>diff --git a/src/openvpn/probe=2E=
c b/src/openvpn/probe=2Ec</span><br><span>index 138853d=2E=2Ed4b3002 100644=
</span><br><span>--- a/src/openvpn/probe=2Ec</span><br><span>+++ b/src/open=
vpn/probe=2Ec</span><br><span>@@ -29,6 +29,7 @@</span><br><span> #include &=
quot;probe=2Eh&quot;</span><br><span> #include &quot;control_msg=2Eh&quot;<=
/span><br><span> #include &quot;integer=2Eh&quot;</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+#include &quot;socket_util=2Eh&quot;</span><b=
r><span> </span><br><span> bool</span><br><span> probe_request_write(struct=
 buffer *buf, const struct probe_request *r)</span><br><span>@@ -155,23 +15=
6,30 @@</span><br><span> }</span><br><span> </span><br><span> bool</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-probe_timestamp_in_window(uint=
64_t probe_ts, uint64_t now, uint64_t window_secs)</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+probe_timestamp_in_window(uint64_t probe_ts,=
 uint64_t now_secs, uint64_t window_secs)</span><br><span> {</span><br><spa=
n>     /* both clocks are unsigned and either may be ahead, so subtract the=
</span><br><span>      * smaller from the larger rather than letting the di=
fference wrap */</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    u=
int64_t diff =3D (now &gt; probe_ts) ? (now - probe_ts) : (probe_ts - now);=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    uint64_t diff =
=3D (now_secs &gt; probe_ts) ? (now_secs - probe_ts) : (probe_ts - now_secs=
);</span><br><span>     return diff &lt;=3D window_secs;</span><br><span> }=
</span><br><span> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+b=
ool</span><br><span style=3D"color: hsl(120, 100%, 40%);">+probe_reply_answ=
ers(const struct probe_reply *reply, const struct openvpn_sockaddr *from,</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+                    u=
int64_t request_id, const struct openvpn_sockaddr *dest)</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    return reply-&gt;request_id =3D=3D request_id &amp;&=
amp; addr_port_match(from, dest);</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</sp=
an><br><span> enum probe_verdict</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-probe_request_check(struct buffer *payload, uint64_t now, uint64=
_t window_secs,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+prob=
e_request_check(struct buffer *payload, uint64_t now_secs, uint64_t window_=
secs,</span><br><span>                     struct probe_request *req)</span=
><br><span> {</span><br><span>     if (!probe_request_find(payload, req))</=
span><br><span>     {</span><br><span>         return PROBE_INVALID;</span>=
<br><span>     }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    r=
eturn probe_timestamp_in_window(req-&gt;timestamp, now, window_secs) ? PROB=
E_OK : PROBE_STALE;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    return probe_timestamp_in_window(req-&gt;timestamp, now_secs, window_se=
cs) ? PROBE_OK : PROBE_STALE;</span><br><span> }</span><br><span> </span><b=
r><span> /* Base ordering: responders before non-responders, then by priori=
ty (lower</span><br><span>diff --git a/src/openvpn/probe=2Eh b/src/openvpn/=
probe=2Eh</span><br><span>index aa3f434=2E=2E8c065f19 100644</span><br><spa=
n>--- a/src/openvpn/probe=2Eh</span><br><span>+++ b/src/openvpn/probe=2Eh</=
span><br><span>@@ -175,11 +175,11 @@</span><br><span>  * proper clock synch=
ronisation, so it cannot be tight=2E</span><br><span>  *</span><br><span>  =
* @param probe_ts     the timestamp from the probe request, UNIX seconds</s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">- * @param now          t=
he current time, UNIX seconds</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+ * @param now_secs     the current time, UNIX seconds</span><br><=
span>  * @param window_secs  the largest difference allowed, in either dire=
ction</span><br><span style=3D"color: hsl(0, 100%, 40%);">- * @return true =
if probe_ts and now are no more than window_secs apart</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+ * @return true if probe_ts and now_secs=
 are no more than window_secs apart</span><br><span>  */</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-bool probe_timestamp_in_window(uint64_t =
probe_ts, uint64_t now, uint64_t window_secs);</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+bool probe_timestamp_in_window(uint64_t probe_ts=
, uint64_t now_secs, uint64_t window_secs);</span><br><span> </span><br><sp=
an> /* How far a probe request&#39;s timestamp may be from ours for the req=
uest to</span><br><span>  * count as current=2E The protocol leaves this to=
 the server and gives 10</span><br><span>@@ -188,6 +188,21 @@</span><br><sp=
an>  * budget the server keeps for stale requests=2E */</span><br><span> #d=
efine PROBE_TIMESTAMP_WINDOW 60</span><br><span> </span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+struct openvpn_sockaddr;</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+/**</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
 * Does a reply answer a probe? It must echo the probe&#39;s request_id and=
 come</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * from the ad=
dress and port the probe went to=2E</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+ *</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
* @param reply       the received probe reply</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+ * @param from        where the reply came from</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * @param request_id =
 the probe&#39;s request_id</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+ * @param dest        where the probe went</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+ * @return true if the reply answers that pr=
obe</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ */</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+bool probe_reply_answers(const s=
truct probe_reply *reply, const struct openvpn_sockaddr *from,</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+                         uint64_=
t request_id, const struct openvpn_sockaddr *dest);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span> /** what probe_request_=
check() made of a received message */</span><br><span> enum probe_verdict</=
span><br><span> {</span><br><span>@@ -207,13 +222,13 @@</span><br><span>  *=
 do instead is left to the caller, which also builds the reply=2E</span><br=
><span>  *</span><br><span>  * @param payload      the message payload, con=
sumed as it is read</span><br><span style=3D"color: hsl(0, 100%, 40%);">- *=
 @param now          the current time, UNIX seconds</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+ * @param now_secs     the current time, =
UNIX seconds</span><br><span>  * @param window_secs  the largest difference=
 allowed, in either direction</span><br><span>  * @param req          fille=
d with the probe request unless the verdict is</span><br><span>  *         =
            PROBE_INVALID, so that a reply can echo its request_id</span><b=
r><span>  * @return what the payload turned out to be</span><br><span>  */<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-enum probe_verdict pro=
be_request_check(struct buffer *payload, uint64_t now, uint64_t window_secs=
,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+enum probe_verdict=
 probe_request_check(struct buffer *payload, uint64_t now_secs, uint64_t wi=
ndow_secs,</span><br><span>                                        struct p=
robe_request *req);</span><br><span> </span><br><span> /**</span><br><span>=
diff --git a/src/openvpn/probe_client=2Ec b/src/openvpn/probe_client=2Ec</s=
pan><br><span>new file mode 100644</span><br><span>index 0000000=2E=2Ef65a9=
f7</span><br><span>--- /dev/null</span><br><span>+++ b/src/openvpn/probe_cl=
ient=2Ec</span><br><span>@@ -0,0 +1,625 @@</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+/*</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+ *  OpenVPN -- An application to securely tunnel IP networks</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+ *             over a single=
 TCP/UDP port, with support for SSL/TLS-based</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+ *             session authentication and key exc=
hange,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *           =
  packet encryption, packet authentication, and</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+ *             packet compression=2E</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+ *  Copyright (C) 2002-2026 OpenVPN Inc &lt;sal=
es@openvpn=2Enet&gt;</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+ *</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  This program=
 is free software; you can redistribute it and/or modify</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+ *  it under the terms of the GNU Gene=
ral Public License version 2</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+ *  as published by the Free Software Foundation=2E</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+ *  This program is distributed in the hope that it=
 will be useful,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * =
 but WITHOUT ANY WARRANTY; without even the implied warranty of</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+ *  MERCHANTABILITY or FITNESS =
FOR A PARTICULAR PURPOSE=2E  See the</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+ *  GNU General Public License for more details=2E</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+ *  You should have received a copy of the G=
NU General Public License along</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+ *  with this program; if not, see &lt;https://www=2Egnu=2Eorg/=
licenses/&gt;=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ */=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+#ifdef HAVE_CONFIG_H</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+#include &quot;config=2Eh&quot;</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+#include &quot;syshead=2Eh&quot;</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+#ifdef _WIN32</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+#include &lt;timeapi=2Eh&gt; /* timeBeginPeriod() */</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+#include &quot;probe_client=2Eh&quot;</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+#include &quot;openvpn=2Eh&quot;</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+#include &quot;probe=2Eh&quot;</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+#include &quot;ssl_pkt=2Eh=
&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#include &quo=
t;session_id=2Eh&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+#include &quot;socket=2Eh&quot;</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+#include &quot;socket_util=2Eh&quot;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+#include &quot;resolve=2Eh&quot;</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+#include &quot;otime=2Eh&quo=
t;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#include &quot;fd=
misc=2Eh&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#incl=
ude &quot;crypto=2Eh&quot;</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+#include &quot;error=2Eh&quot;</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#=
include &quot;memdbg=2Eh&quot;</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* Ceili=
ng on the whole probe phase, however the cut-off below falls=2E It is</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+ * also how long we wait =
when no remote answers=2E */</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+#define PROBE_WINDOW_MS 500</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/*=
 Gap between two consecutive probe transmissions=2E Probes go out spread ra=
ther</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * than back to=
 back, so a long remote list does not arrive at the first hop as</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+ * one burst=2E The gap is not=
 idle: replies are collected during it=2E */</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+#define PROBE_SPACING_MS 5</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+/* How long we keep listening after the first reply, or afte=
r the final probe</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *=
 sent if that came later=2E Until the first reply we wait for one, up to th=
e</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * window; after i=
t the other remotes get this long to be comparable=2E */</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+#define PROBE_CUTOFF_MS 50</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+/* Most probes sent in one wave=2E Remotes beyond =
it are not probed and keep</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+ * their configured order behind the ones that answered=2E */</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+#define PROBE_WAVE_MAX 32<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+/* One probe socket per address family =
in use=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#define=
 PROBE_AF_V4    0</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#d=
efine PROBE_AF_V6    1</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+#define PROBE_AF_COUNT 2</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* [opcode =
| key_id] [client session id] [probe request TLV] */</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+#define PROBE_PACKET_LEN (1 + SID_SIZE + =
CTRL_MSG_TLV_HEADER_LEN + PROBE_REQUEST_LEN)</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+/* One probe, to an address and port=2E Connection entries that resol=
ve to the</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * same ad=
dress and port share it=2E */</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+struct probe</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct open=
vpn_sockaddr dest;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   socklen_t destlen;</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    bool sent;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 bool answered;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
uint64_t request_id; /* random, so a reply cannot be forged without having<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+                    =
      * seen the probe */</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    struct probe_reply reply;</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+};</span><br><span style=3D"color: hsl(120, 100%, 40%);">+<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+struct probe_run</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    socket_descriptor_t sd[PROBE_AF_COUNT=
]; /* SOCKET_UNDEFINED if that AF is unavailable */</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    struct probe *probes;</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    int n_probes;</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    int pending; /* probes sent and n=
ot answered yet */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   struct session_id client_sid;</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    struct probe_request req;</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    uint8_t packet[PROBE_PACKET_LEN];</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    struct timeval last_send;   /*=
 when the most recent probe went out */</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    struct timeval first_reply; /* arrival of the first=
 reply */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    bool g=
ot_reply;             /* first_reply is set */</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    struct timeval window_end;  /* ceiling for t=
he whole run */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+};</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+/* Windows waits in ~15=2E6 ms ticks by =
default, coarser than the 5 ms spacing</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+ * and the 50 ms cut-off (32 gaps would take the whole w=
indow), so ask for 1 ms</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+ * during the run=2E Returns whether it was raised, for</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+ * probe_timer_resolution_end()=2E =
*/</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static bool</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+probe_timer_resolution_be=
gin(void)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+#ifdef _WIN32</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    return timeBeginPeriod(1) =3D=
=3D TIMERR_NOERROR;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
#else</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    return fal=
se;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#endif</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+static void</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+probe_timer_resolution_end(bool raised)</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+#ifdef _WIN32</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 if (raised)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+        timeEndPeriod=
(1);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+#else</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    (void)raised;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* dest =3D base=
 + ms */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static void=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+probe_tv_add_ms(str=
uct timeval *dest, const struct timeval *base, long ms)</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    dest-&gt;tv_sec =3D base-&gt;tv_sec + ms / 1000;</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    dest-&gt;tv_usec =3D=
 base-&gt;tv_usec + (ms % 1000) * 1000;</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    if (dest-&gt;tv_usec &gt;=3D 1000000)</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+        dest-&gt;tv_sec +=3D 1;</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+        dest-&gt;tv_usec -=3D 10000=
00;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+/* Is a strictly before b? */</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+static bool</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+probe_tv_before(const struct timeval *a, const struct timeval *b)=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    return (a-&gt;tv_sec !=3D b-&gt;t=
v_sec) ? (a-&gt;tv_sec &lt; b-&gt;tv_sec) : (a-&gt;tv_usec &lt; b-&gt;tv_us=
ec);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+/* af is an int so callers can pass addrinfo::ai_fam=
ily without a narrowing</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+ * conversion=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+static int</span><br><span style=3D"color: hsl(120, 100%, 40%);">+probe=
_af_index(int af)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    return (af =3D=
=3D AF_INET6) ? PROBE_AF_V6 : PROBE_AF_V4;</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* Can this en=
try be probed? Only a direct UDP remote can answer=2E CE_DISABLED</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+ * entries are skipped by nex=
t_connection_entry(), so probing them would rank a</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+ * remote we are never going to use=2E */</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+static bool</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+probe_eligible(const struct co=
nnection_entry *ce)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    return ce-&gt;=
remote &amp;&amp; proto_is_udp(ce-&gt;proto) &amp;&amp; !ce-&gt;socks_proxy=
_server</span><br><span style=3D"color: hsl(120, 100%, 40%);">+           &=
amp;&amp; !(ce-&gt;flags &amp; CE_DISABLED);</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* Send prob=
e p, under a fresh random request_id=2E The packet is the</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+ * plaintext</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+ *   [opcode | key_id=3D0] [client session i=
d] [probe request TLV]</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+ * that tls_wrap_control_v2_standalone() builds on the server, minus the=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * control-channel =
wrapping, which is a follow-up=2E */</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+static bool</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+probe_send(struct probe_run *run, struct probe *p)</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    const socket_descriptor_t sd =3D run-&gt;sd[probe=
_af_index(p-&gt;dest=2Eaddr=2Esa=2Esa_family)];</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    if (sd =3D=3D SOCKET_UNDEFINED)</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+        return false; /* family not probed, s=
ee probe_sockets_open() */</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    struct buffer probe;</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    buf_set_write(&am=
p;probe, run-&gt;packet, sizeof(run-&gt;packet));</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    if (!rand_bytes((uint8_t *)&amp;p-&gt;req=
uest_id, sizeof(p-&gt;request_id)))</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+        msg(D_LOW, &quot;server-probe: no randomness available for a prob=
e&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        re=
turn false;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    run-&gt;req=2Erequ=
est_id =3D p-&gt;request_id;</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    if (!buf_write_u8(&amp;probe, (uint8_t)(P_CONTROL_V2 &lt;&lt; =
P_OPCODE_SHIFT))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
     || !session_id_write(&amp;run-&gt;client_sid, &amp;probe) || !probe_re=
quest_write(&amp;probe, &amp;run-&gt;req))</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+        msg(D_LOW, &quot;server-probe: could not build a probe&quo=
t;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        return =
false;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    ASSERT(BLEN(&amp;probe)=
 =3D=3D (int)PROBE_PACKET_LEN);</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if =
(sendto(sd, (const char *)BPTR(&amp;probe), PROBE_PACKET_LEN, 0,</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+               (const struct s=
ockaddr *)&amp;p-&gt;dest, p-&gt;destlen)</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+        &lt; 0)</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+        msg(D_LOW | M_ERRNO, &quot;server-probe: probe send failed&quot=
;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        return f=
alse;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    openvpn_gettimeofday(&am=
p;run-&gt;last_send, NULL);</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    p-&gt;sent =3D true;</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    run-&gt;pending++;</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    return true;</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+/* Return the probe to a=
ddr, adding one if there is none yet, or NULL if the</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+ * wave is full=2E */</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+static struct probe *</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+probe_add(struct probe_run *run, cons=
t struct sockaddr *addr, socklen_t addrlen)</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    struct openvpn_sockaddr dest;</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    CLEAR(dest);</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    memcpy(&amp;dest, addr, (size_t)addrlen);</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    for (int k =3D 0; k &lt; run=
-&gt;n_probes; k++)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        if (ad=
dr_port_match(&amp;run-&gt;probes[k]=2Edest, &amp;dest))</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+            return &amp;run-&gt;probes[k];</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    if (run-&gt;n_probes =3D=3D PROBE_WAVE_MAX)</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+        return NULL;</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    struct probe *p =3D &amp;run-&gt;probes[run-=
&gt;n_probes++];</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 *p =3D (struct probe){ =2Edest =3D dest, =2Edestlen =3D addrlen };</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    return p;</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+/* Open a probe socket for each address family in use, with the socket=
 options</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * of the c=
onnection socket=2E Returns the number of sockets opened=2E */</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+static int</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+probe_sockets_open(struct probe_run *run,=
 const bool need[PROBE_AF_COUNT], const struct options *o)</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    static const int families[PROBE_AF_COUNT] =3D { AF=
_INET, AF_INET6 };</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   const struct socket_buffer_size sbs =3D { =2Ercvbuf =3D o-&gt;rcvbuf, =
=2Esndbuf =3D o-&gt;sndbuf };</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    int opened =3D 0;</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    for=
 (int i =3D 0; i &lt; PROBE_AF_COUNT; i++)</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+        if (!need[i])</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+        {</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+            continue;</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+        }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
 run-&gt;sd[i] =3D create_socket_udp_configured((sa_family_t)families[i], o=
-&gt;sockflags, &amp;sbs,</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+                                                  o-&gt;mark, o-&gt;b=
ind_dev, NULL, false, true);</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+        if (run-&gt;sd[i] =3D=3D SOCKET_UNDEFINED)</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+            msg(D_LOW, &quot;server-probe: no=
 usable %s socket, not probing %s remotes&quot;,</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+                addr_family_name(families[i]),=
 addr_family_name(families[i]));</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+            continue;</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+        }</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+        /* select() can report a datagram that is then dropped, e=2Eg=
=2E for a bad</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
   * checksum, so a blocking recvfrom() could wait past the deadline=2E */<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+        set_nonblock=
(run-&gt;sd[i]);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#if=
def TARGET_ANDROID</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
       /* Keep the probes out of the tunnel=2E Done before the wave is time=
d,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+         * as the=
 call waits for the GUI=2E A local peer is not protected, so</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+         * pass a non-local one=2E=
 */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        for (int=
 k =3D 0; k &lt; run-&gt;n_probes; k++)</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+        {</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+            const struct sockaddr *sa =3D &amp;run-&gt;probes[k]=
=2Edest=2Eaddr=2Esa;</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+            if (probe_af_index(sa-&gt;sa_family) =3D=3D i &amp;&amp; !addr=
_local(sa))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+              =
  protect_fd_nonlocal(run-&gt;sd[i], sa);</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+                break;</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+            }</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+        }</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+#endif</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
    opened++;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    return opened;</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+static void</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+probe_sockets_close(struct probe_run *run)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    for (int i =3D 0; i &lt; PROBE_AF_COUNT; i++)</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        if (run-&gt;sd[i] !=3D SOCKET_UND=
EFINED)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        {</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+            openvpn_cl=
ose_socket(run-&gt;sd[i]);</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+            run-&gt;sd[i] =3D SOCKET_UNDEFINED;</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+/* Record a received datag=
ram if it answers one of our probes, from the address</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+ * and port that probe went to=2E */</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+static void</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+probe_handle_reply(struct probe_=
run *run, const uint8_t *data, int len,</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+                   const struct openvpn_sockaddr *from)=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    struct buffer buf;</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    buf_set_read(&amp;buf, data, (=
size_t)len);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    str=
uct probe_reply reply;</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    if (!probe_reply_from_packet(&amp;buf, &amp;reply))</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+        return;</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    for (int=
 k =3D 0; k &lt; run-&gt;n_probes; k++)</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+        struct probe *p =3D &amp;run-&gt;probes[k];</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+        if (p-&gt;sent &amp;&amp; !p-=
&gt;answered &amp;&amp; probe_reply_answers(&amp;reply, from, p-&gt;request=
_id, &amp;p-&gt;dest))</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+        {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
     p-&gt;answered =3D true;</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+            p-&gt;reply =3D reply;</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+            run-&gt;pending--;</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+            if (!run-&gt;got_reply)</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+            {</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+                openvpn_getti=
meofday(&amp;run-&gt;first_reply, NULL);</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+                run-&gt;got_reply =3D true;</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+            }</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+            return;</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+/* Receive replies unt=
il deadline=2E With final, also return once no probe is</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+ * pending, or once the first reply arr=
ives, as it moves the cut-off=2E */</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+static void</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+probe_receive_until(struct probe_run *run, const struct timeval *de=
adline, bool final)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    const bool had=
_reply =3D run-&gt;got_reply;</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    while (!final || (run-&gt;pending &gt; 0 &amp;&amp; run-&gt;g=
ot_reply =3D=3D had_reply))</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
  struct timeval tnow, timeout;</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+        openvpn_gettimeofday(&amp;tnow, NULL);</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+        if (!probe_tv_before(&amp;tn=
ow, deadline))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
   {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            ret=
urn;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+        tv_delta(&amp;tim=
eout, &amp;tnow, deadline);</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        fd_=
set readfds;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
 FD_ZERO(&amp;readfds);</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+        socket_descriptor_t maxsd =3D 0;</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+        for (int i =3D 0; i &lt; PROBE_AF_COUNT; i=
++)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        {</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+            if (run-&gt;sd=
[i] !=3D SOCKET_UNDEFINED)</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+            {</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+                openvpn_fd_set(run-&gt;sd[i], &amp;readfds);</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+                if (run-&gt;sd[i]=
 &gt; maxsd)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
         {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+         =
           maxsd =3D run-&gt;sd[i];</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+                }</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+            }</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+        }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
      const int ready =3D openvpn_select(maxsd + 1, &amp;readfds, NULL, NUL=
L, &amp;timeout);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
      if (ready &lt; 0 &amp;&amp; openvpn_errno() =3D=3D EINTR)</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+            continue; /* a signal we do n=
ot act on, e=2Eg=2E SIGUSR2 */</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+        }</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+        if (ready &lt;=3D 0)</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+        {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
            return; /* deadline reached, or error */</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+        for (int i =3D 0; i &lt; PROBE_AF_COUNT; i++)</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+            if (run-&gt;sd[i] =3D=3D SOCKET_UN=
DEFINED || !openvpn_fd_isset(run-&gt;sd[i], &amp;readfds))</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+            {</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+                continue;</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+            }</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+            /* A reply may carry TLVs we =
do not know yet and must skip, so take</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+             * up to a control channel packet=2E One byt=
e more tells a longer,</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+             * truncated datagram apart, which we cannot read and drop=
=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            u=
int8_t data[TLS_CHANNEL_BUF_SIZE + 1];</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+            struct openvpn_sockaddr from;</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+            CLEAR(from);</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+            socklen_t fromlen=
 =3D sizeof(from);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
           int len =3D (int)recvfrom(run-&gt;sd[i], (char *)data, (int)size=
of(data), 0,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
                             (struct sockaddr *)&amp;from, &amp;fromlen);</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+            if (len &=
gt; 0 &amp;&amp; len &lt;=3D TLS_CHANNEL_BUF_SIZE)</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+            {</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+                probe_handle_reply(run, data, len,=
 &amp;from);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
     }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+/* Send one wave of probes PROBE_SPACING_MS apart, collecting replies in t=
he</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * gaps=2E Then w=
ait for the first reply, up to the window, and listen on until</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+ * PROBE_CUTOFF_MS after it, or =
after the final probe if that came later=2E */</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+static void</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+probe_wave(struct probe_run *run, const struct signal_in=
fo *sig)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    for (int k =3D 0; k &lt; =
run-&gt;n_probes &amp;&amp; !sig-&gt;signal_received; k++)</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+        if (!probe_send(run, &amp;run-&gt;probes[k=
]))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        {</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+            continue;</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+        struct timeval gap_end;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        probe_tv_add_ms(&amp;gap_end, &am=
p;run-&gt;last_send, PROBE_SPACING_MS);</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+        if (probe_tv_before(&amp;run-&gt;window_end, &a=
mp;gap_end))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
 {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            gap_e=
nd =3D run-&gt;window_end;</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+        }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
     probe_receive_until(run, &amp;gap_end, false);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    /* Before a reply the deadline is the window&#39;s end; the first repl=
y</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     * shortens it=
, so compute it again then=2E */</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    while (run-&gt;pending &gt; 0 &amp;&amp; !sig-&gt;signal_r=
eceived)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+        struct timeval de=
adline =3D run-&gt;window_end;</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+        if (run-&gt;got_reply)</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+        {</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+            const struct timeval *anchor =3D &amp;run-&gt;last_=
send;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            if=
 (probe_tv_before(anchor, &amp;run-&gt;first_reply))</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+            {</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+                anchor =3D &amp;run-&gt;first_r=
eply;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            }<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+            probe_tv=
_add_ms(&amp;deadline, anchor, PROBE_CUTOFF_MS);</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+            if (probe_tv_before(&amp;run-&gt;w=
indow_end, &amp;deadline))</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+            {</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+                deadline =3D run-&gt;window_end;</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+            }</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+        }</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+        const bool had_reply =3D run-&gt;got_reply;</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+        probe_receive_until(r=
un, &amp;deadline, true);</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+        if (run-&gt;got_reply =3D=3D had_reply)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+            break;</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+        }</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+/* Permute the connection list so entr=
ies appear in ranked order=2E */</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+static void</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+probe_apply_order(struct connection_list *l, const struct probe_result=
 *ranked,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+          =
        struct gc_arena *gc)</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struc=
t connection_entry **reordered =3D gc_malloc(sizeof(*reordered) * (size_t)l=
-&gt;len, false, gc);</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    for (int i =3D 0; i &lt; l-&gt;len; i++)</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+        reordered[i] =3D l-&gt;array[ranked[i]=2Eindex];</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    memcpy(l-&gt;array, reordered, size=
of(*l-&gt;array) * (size_t)l-&gt;len);</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+void</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+client_probe_and_order_remotes(st=
ruct context *c)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* Probe once per=
 connection list, before its first connection attempt:</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+     * reconnects keep the probed order,=
 a reloaded config is probed again=2E</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+     * With --ip-remote-hint every entry connects to the =
same address, and with</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+     * --remote-random-hostname not to the one we would resolve=2E */</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct connection_=
list *l =3D c-&gt;options=2Econnection_list;</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    if (!c-&gt;options=2Eserver_probe || !l || l-&=
gt;probed || l-&gt;len &lt;=3D 1 || c-&gt;options=2Eip_remote_hint</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+        || (c-&gt;options=2E=
sockflags &amp; SF_HOST_RANDOMIZE))</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+        return;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    /* The probe sockets are not bo=
und to a local address yet, so a remote whose</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+     * connection socket is would be probed from =
a different source=2E The probes</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+     * are not wrapped yet either, and must not go out in plai=
ntext where the</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
 * connection is wrapped=2E */</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    for (int i =3D 0; i &lt; l-&gt;len; i++)</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+        const struct connection_entry *ce =3D l-&gt;a=
rray[i];</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        if =
(!probe_eligible(ce))</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+        {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
    continue;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
  }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        if (ce-&=
gt;bind_local)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
   {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            l-&=
gt;probed =3D true;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
            msg(M_INFO, &quot;server-probe: %s:%s binds a local address (--=
local, --lport, --bind,&quot;</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+                        &quot; or no --client/--pull/--nobind); n=
ot probing, using configured order&quot;,</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+                ce-&gt;remote, ce-&gt;remote_port);</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+            return;</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+        if (ce-&gt;tls_auth_fil=
e || ce-&gt;tls_crypt_file || ce-&gt;tls_crypt_v2_file)</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+            l-&gt;probed =3D true;</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+            msg(M_INFO, &quot;serv=
er-probe: %s:%s uses --tls-auth, --tls-crypt or --tls-crypt-v2;&quot;</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+                        &=
quot; not probing, using configured order&quot;,</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+                ce-&gt;remote, ce-&gt;remote_p=
ort);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            re=
turn;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    struct gc_arena gc =3D gc_new();</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    struct probe_run run =3D { =2Esd =3D=
 { SOCKET_UNDEFINED, SOCKET_UNDEFINED } };</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    run=2Eprobes =3D gc_malloc(sizeof(*run=2Eprobes)=
 * (size_t)l-&gt;len, true, &amp;gc);</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    struct probe **probe_of =3D gc_malloc(sizeof(*probe_o=
f) * (size_t)l-&gt;len, true, &amp;gc);</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    struct probe_result *results =3D gc_malloc(sizeof(*=
results) * (size_t)l-&gt;len, true, &amp;gc);</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    /* Resolve every remote first, so only the address families in u=
se get a</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     * prob=
e socket=2E ce-&gt;af honours a udp4/udp6 remote, as the connection does=2E=
 */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    bool need_af=
[PROBE_AF_COUNT] =3D { false, false };</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    int beyond =3D 0; /* entries not probed, as the wave=
 is full */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    for =
(int i =3D 0; i &lt; l-&gt;len; i++)</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+        results[i]=2Eindex =3D i;</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
      const struct connection_entry *ce =3D l-&gt;array[i];</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+        if (!probe_eligible(ce) || =
c-&gt;sig-&gt;signal_received)</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+        {</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+            continue;</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+        }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
 /* with --preresolve the address is already in the cache */</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+        const unsigned int flags =
=3D GETADDR_RESOLVE | GETADDR_TRY_ONCE | GETADDR_DATAGRAM;</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+        struct addrinfo *ai =3D NULL=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        const bool=
 cached =3D get_cached_dns_entry(c-&gt;c1=2Edns_cache, ce-&gt;remote, ce-&g=
t;remote_port,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
                                            ce-&gt;af, flags, &amp;ai)</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+                        =
    =3D=3D 0;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
  if (!cached</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
      &amp;&amp; (openvpn_getaddrinfo(flags, ce-&gt;remote, ce-&gt;remote_p=
ort, 0, c-&gt;sig, ce-&gt;af, &amp;ai) !=3D 0</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+                || !ai))</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+            msg(D_LOW, &quot;server-probe: %s:%s: coul=
d not resolve&quot;, ce-&gt;remote, ce-&gt;remote_port);</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+            continue;</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+        /* the first address, as getaddrinfo()=
 ordered them */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
     if (ai-&gt;ai_family =3D=3D AF_INET || ai-&gt;ai_family =3D=3D AF_INET=
6)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        {</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+            probe_of[i] =3D=
 probe_add(&amp;run, ai-&gt;ai_addr, (socklen_t)ai-&gt;ai_addrlen);</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+            need_af[probe_a=
f_index(ai-&gt;ai_family)] |=3D probe_of[i] !=3D NULL;</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+            beyond +=3D probe_of[i] =3D=
=3D NULL;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        }<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+        if (!cached)=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        {</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+            freeaddrinfo(ai);=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    /* All probes carry the same session id and timestamp, t=
aken after</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     * re=
solution so a slow resolver cannot make it stale; only the request_id</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+     * differs=2E We neve=
r continue a handshake from a reply, so ask for a probe</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+     * only: the server then answers co=
nnect_lifetime 0, and it does not mean</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+     * the connection is refused=2E */</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    update_time();</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    session_id_random(&amp;run=2Eclien=
t_sid);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    run=2Ere=
q =3D (struct probe_request){ =2Etimestamp =3D (uint64_t)now,</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+                                 =
     =2Eflags =3D PROBE_REQUEST_FLAG_PROBE_ONLY };</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    if (c-&gt;sig-&gt;signal_received)</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+        gc_free(&amp;gc);</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+        return; /* probe again after the restart */<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    if (probe_sockets_open(&amp;ru=
n, need_af, &amp;c-&gt;options) =3D=3D 0)</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+        l-&gt;probed =3D true;</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+        msg(M_INFO, &quot;server-probe: nothing to probe=
; using configured order&quot;);</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+        gc_free(&amp;gc);</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+        return;</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct timeval=
 start;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    openvpn_=
gettimeofday(&amp;start, NULL);</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    probe_tv_add_ms(&amp;run=2Ewindow_end, &amp;start, PROBE_WI=
NDOW_MS);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    const bool timer_raised =
=3D probe_timer_resolution_begin();</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    probe_wave(&amp;run, c-&gt;sig);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    probe_timer_resolution_end(timer_rais=
ed);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    probe_socke=
ts_close(&amp;run);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    if (c-&gt;sig-&gt;signal_received)</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+        gc_free(&amp;gc);</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+        return; /* probe again after the restart */</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    l-&gt;probed =3D true;</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    /* Credit each entry with its probe&#39;s outcome and =
log it, while results[i]</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+     * still maps to array[i]=2E */</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    int probed =3D 0, responded =3D 0, unprobed =3D 0;=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    for (int i =3D =
0; i &lt; l-&gt;len; i++)</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
const struct connection_entry *ce =3D l-&gt;array[i];</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        const struct probe *p =3D probe_o=
f[i];</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        if (!p=
)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        {</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+            continue;</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+        if (!p-&gt;sent)</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+            unprobed++;</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+            continue;</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+        probed++;</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+        if (p-&gt;answered)</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+            results[i]=2Eresponded =3D true;</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+            results[i]=
=2Ereply =3D p-&gt;reply;</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+            responded++;</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+            msg(D_LOW, &quot;server-probe: %s:%s answered (prior=
ity %d, weight %d)&quot;, ce-&gt;remote,</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+                ce-&gt;remote_port, p-&gt;reply=2Eprio=
rity, p-&gt;reply=2Eweight);</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+        }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
       else</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            msg(D_=
LOW, &quot;server-probe: %s:%s did not answer&quot;, ce-&gt;remote, ce-&gt;=
remote_port);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
  }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    if (unprobed || beyond)</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+        msg(D_LOW, &quot;server-prob=
e: %d remote(s) not probed (no usable socket, or beyond %d probes)&quot;,</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+            unprobed =
+ beyond, PROBE_WAVE_MAX);</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    /* Rank best-first and=
 reorder the connection list accordingly=2E Without a</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+     * round-trip time every responder is=
 a candidate, so the margin is moot=2E */</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    probe_rank_results(results, l-&gt;len, -1, get_ra=
ndom);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    probe_app=
ly_order(l, results, &amp;gc);</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    msg(=
M_INFO, &quot;server-probe: %d of %d probed remote(s) answered; %s&quot;, r=
esponded, probed,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
      responded ? &quot;connecting best-first&quot; : &quot;keeping the con=
figured order&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    for (int i =3D 0; i &lt; l-&gt;len; i++)</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+        msg(D_LOW, &quot;server-probe:   %d=2E %s:%s&quot;, i =
+ 1, l-&gt;array[i]-&gt;remote,</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+            l-&gt;array[i]-&gt;remote_port);</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    gc_free(&amp;gc);</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+}</span><br><span>diff --git a/src/openvpn/probe_client=2Eh b/src/ope=
nvpn/probe_client=2Eh</span><br><span>new file mode 100644</span><br><span>=
index 0000000=2E=2Ec2c40f6</span><br><span>--- /dev/null</span><br><span>++=
+ b/src/openvpn/probe_client=2Eh</span><br><span>@@ -0,0 +1,44 @@</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+/*</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+ *  OpenVPN -- An application to securely tunn=
el IP networks</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *   =
          over a single TCP/UDP port, with support for SSL/TLS-based</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+ *             session aut=
hentication and key exchange,</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+ *             packet encryption, packet authentication, and</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+ *             packet co=
mpression=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  Copyright (C) 2002-2=
026 OpenVPN Inc &lt;sales@openvpn=2Enet&gt;</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+ *</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+ *  This program is free software; you can redistribute it and/or mo=
dify</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  it under th=
e terms of the GNU General Public License version 2</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+ *  as published by the Free Software Fou=
ndation=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+ *  This program is distri=
buted in the hope that it will be useful,</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+ *  but WITHOUT ANY WARRANTY; without even the implie=
d warranty of</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  ME=
RCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE=2E  See the</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+ *  GNU General Public License fo=
r more details=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  You should have=
 received a copy of the GNU General Public License along</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+ *  with this program; if not, see &lt=
;https://www=2Egnu=2Eorg/licenses/&gt;=2E</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+ */</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/**</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+ * @file</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+ * Client-side server-probe phase: befor=
e connecting, optionally probe the</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+ * configured UDP remotes with a P_CONTROL_V2 probe request =
and order them</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * be=
st-first, so the connection loop tries the most suitable server first=2E</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+ */</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+#ifndef PROBE_CLIENT_H</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+#define PROBE_CLIENT_H</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+struct context;</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/**</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+ * Probe the configured UDP remote=
s and reorder the connection list best-first=2E</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+ * Does nothing unless --server-probe is enabled=2E On any failu=
re (or if no</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * serv=
er answers), the configured remote order is left unchanged and the</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+ * normal connection sequenc=
e proceeds=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ */</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+void client_probe_and_=
order_remotes(struct context *c);</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#endi=
f /* PROBE_CLIENT_H */</span><br><span>diff --git a/src/openvpn/socket=2Ec =
b/src/openvpn/socket=2Ec</span><br><span>index 27b4236=2E=2Ee9f129f 100644<=
/span><br><span>--- a/src/openvpn/socket=2Ec</span><br><span>+++ b/src/open=
vpn/socket=2Ec</span><br><span>@@ -374,7 +374,7 @@</span><br><span> }</span=
><br><span> </span><br><span> #ifdef TARGET_ANDROID</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-static void</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+void</span><br><span> protect_fd_nonlocal(int fd, c=
onst struct sockaddr *addr)</span><br><span> {</span><br><span>     if (!ma=
nagement)</span><br><span>diff --git a/src/openvpn/socket=2Eh b/src/openvpn=
/socket=2Eh</span><br><span>index cc9519b=2E=2E75f8191 100644</span><br><sp=
an>--- a/src/openvpn/socket=2Eh</span><br><span>+++ b/src/openvpn/socket=2E=
h</span><br><span>@@ -373,6 +373,12 @@</span><br><span> void sd_close(socke=
t_descriptor_t *sd);</span><br><span> #endif</span><br><span> </span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+#ifdef TARGET_ANDROID</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+/* Hand fd to the VPNService A=
PI to keep it out of the tunnel; a no-op for a</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+ * local addr=2E */</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+void protect_fd_nonlocal(int fd, const struct so=
ckaddr *addr);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#endi=
f</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span> =
void bad_address_length(int actual, int expected);</span><br><span> </span>=
<br><span> /* IPV4_INVALID_ADDR: returned by link_socket_current_remote()</=
span><br><span>diff --git a/src/openvpn/ssl_pkt=2Ec b/src/openvpn/ssl_pkt=
=2Ec</span><br><span>index 2949b2e=2E=2E36f03f2 100644</span><br><span>--- =
a/src/openvpn/ssl_pkt=2Ec</span><br><span>+++ b/src/openvpn/ssl_pkt=2Ec</sp=
an><br><span>@@ -34,6 +34,7 @@</span><br><span> #include &quot;siphash=2Eh&=
quot;</span><br><span> #include &quot;tls_crypt=2Eh&quot;</span><br><span> =
#include &quot;control_msg=2Eh&quot;</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+#include &quot;probe=2Eh&quot;</span><br><span> </span><br=
><span> /*</span><br><span>  * Dependent on hmac size, opcode size, and ses=
sion_id size=2E</span><br><span>@@ -488,6 +489,14 @@</span><br><span>     r=
eturn buf;</span><br><span> }</span><br><span> </span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+bool</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+probe_reply_from_packet(struct buffer *packet, struct probe_re=
ply *reply)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    /* [opcode | key_id] [=
server session id] [TLVs] */</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    return BLEN(packet) &gt;=3D 1 + (int)SID_SIZE &amp;&amp; (*BPT=
R(packet) &gt;&gt; P_OPCODE_SHIFT) =3D=3D P_CONTROL_V2</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+           &amp;&amp; buf_advance(packet=
, 1 + SID_SIZE) &amp;&amp; probe_reply_find(packet, reply);</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+</span><br><span> struct session_id</span><br><span> =
calculate_session_id_hmac(struct session_id client_sid, const struct openvp=
n_sockaddr *from,</span><br><span>                           const uint8_t =
*key, int handwindow, int offset)</span><br><span>diff --git a/src/openvpn/=
ssl_pkt=2Eh b/src/openvpn/ssl_pkt=2Eh</span><br><span>index 4390b3f=2E=2Efd=
99325 100644</span><br><span>--- a/src/openvpn/ssl_pkt=2Eh</span><br><span>=
+++ b/src/openvpn/ssl_pkt=2Eh</span><br><span>@@ -296,6 +296,19 @@</span><b=
r><span>                                              const struct session_=
id *own_sid,</span><br><span>                                              =
const struct buffer *payload);</span><br><span> </span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+struct probe_reply;</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+/**</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * Rea=
d the probe reply from a received datagram: a P_CONTROL_V2 packet holding</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * one=2E Which probe=
 it answers, by request_id and source address and port, is</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+ * for the caller to check=2E</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+ * @param packet   the datagram; consumed=
 as it is read</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * @p=
aram reply    filled with the probe reply on success</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+ * @return true if the datagram is a well=
-formed probe reply</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
 */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+bool probe_reply=
_from_packet(struct buffer *packet, struct probe_reply *reply);</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span> </span><br><s=
pan> /**</span><br><span>  * Extracts a control channel message from buf an=
d adjusts the size of</span><br><span>diff --git a/tests/unit_tests/openvpn=
/test_pkt=2Ec b/tests/unit_tests/openvpn/test_pkt=2Ec</span><br><span>index=
 9b12bdb=2E=2E23f28b2 100644</span><br><span>--- a/tests/unit_tests/openvpn=
/test_pkt=2Ec</span><br><span>+++ b/tests/unit_tests/openvpn/test_pkt=2Ec</=
span><br><span>@@ -1000,6 +1000,51 @@</span><br><span>     free_tas(&amp;ta=
s_server);</span><br><span> }</span><br><span> </span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+/* A reply packet as a server sends it: [opcode=
 | key_id] [session id] [reply TLV]=2E */</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+static struct buffer</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+reply_packet(uint8_t opcode, uint64_t request_id, st=
ruct gc_arena *gc)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct buffer b=
uf =3D alloc_buf_gc(128, gc);</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    const struct session_id sid =3D { { 1, 2, 3, 4, 5, 6, 7, 8 } =
};</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    const struct =
probe_reply reply =3D { =2Erequest_id =3D request_id, =2Epriority =3D 3 };<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_true(buf_=
write_u8(&amp;buf, (uint8_t)(opcode &lt;&lt; P_OPCODE_SHIFT)));</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    assert_true(session_id_writ=
e(&amp;sid, &amp;buf));</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    assert_true(probe_reply_write(&amp;buf, &amp;reply));</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    return buf;</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+/* A reply packet is read with its request_id and values=2E */</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+static void</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+test_probe_reply_from_packet(void **ut_=
state)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    struct gc_arena gc =3D gc_n=
ew();</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct pro=
be_reply out =3D { 0 };</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct buff=
er buf =3D reply_packet(P_CONTROL_V2, 1003, &amp;gc);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    assert_true(probe_reply_from_packet(&=
amp;buf, &amp;out));</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    assert_true(out=2Erequest_id =3D=3D 1003);</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    assert_int_equal(out=2Epriority, 3);</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    gc_free(&amp;gc);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* =
Another opcode, or a packet too short for a session id, is no probe reply=
=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static void</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+test_probe_reply_from=
_packet_rejects(void **ut_state)</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    s=
truct gc_arena gc =3D gc_new();</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    struct probe_reply out =3D { 0 };</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    struct buffer buf =3D reply_packet(P_CONTROL_V1, 1000, &amp;=
gc);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_fals=
e(probe_reply_from_packet(&amp;buf, &amp;out));</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    buf =3D reply_packet(P_CONTROL_V2, 1000, &amp;gc);</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    buf=2Elen =3D (int)SID_SIZE=
; /* opcode and all but one session id byte */</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    assert_false(probe_reply_from_packet(&amp;bu=
f, &amp;out));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    gc_free(&amp;gc);</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+</span><br><span> static void</span><br>=
<span> test_extract_control_message(void **ut_state)</span><br><span> {</sp=
an><br><span>@@ -1056,6 +1101,8 @@</span><br><span>         cmocka_unit_tes=
t(test_control_v2_standalone_tls_auth),</span><br><span>         cmocka_uni=
t_test(test_control_v2_standalone_tls_crypt),</span><br><span>         cmoc=
ka_unit_test(test_write_control_auth_out_buf),</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+        cmocka_unit_test(test_probe_reply_from_p=
acket),</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        cmoc=
ka_unit_test(test_probe_reply_from_packet_rejects),</span><br><span>       =
  cmocka_unit_test(test_extract_control_message),</span><br><span>         =
cmocka_unit_test(test_tlv_write_u16_wire_format),</span><br><span>         =
cmocka_unit_test(test_tlv_header_roundtrip),</span><br><span>@@ -1090,6 +11=
37,8 @@</span><br><span>         cmocka_unit_test(test_probe_reply_find_rej=
ects_unknown_mandatory),</span><br><span>         cmocka_unit_test(test_pro=
be_reply_find_missing),</span><br><span>         cmocka_unit_test(test_prob=
e_reply_find_request_tlv),</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+        cmocka_unit_test(test_probe_reply_answers),</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+        cmocka_unit_test(test_probe_=
reply_answers_v6),</span><br><span>         cmocka_unit_test(test_rank_resp=
onder_before_nonresponder),</span><br><span>         cmocka_unit_test(test_=
rank_by_priority),</span><br><span>         cmocka_unit_test(test_rank_cand=
idate_band),</span><br><span>diff --git a/tests/unit_tests/openvpn/test_pro=
be=2Ec b/tests/unit_tests/openvpn/test_probe=2Ec</span><br><span>index 5941=
32a=2E=2Eadc4cb5 100644</span><br><span>--- a/tests/unit_tests/openvpn/test=
_probe=2Ec</span><br><span>+++ b/tests/unit_tests/openvpn/test_probe=2Ec</s=
pan><br><span>@@ -32,6 +32,7 @@</span><br><span> #include &lt;cmocka=2Eh&gt=
;</span><br><span> </span><br><span> #include &quot;control_msg=2Eh&quot;</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+#include &quot;socket=
_util=2Eh&quot;</span><br><span> #include &quot;probe=2Eh&quot;</span><br><=
span> #include &quot;test_common=2Eh&quot;</span><br><span> #include &quot;=
test_probe=2Eh&quot;</span><br><span>@@ -505,19 +506,19 @@</span><br><span>=
 void</span><br><span> test_probe_timestamp_in_window(void **state)</span><=
br><span> {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    const =
uint64_t now =3D 1000000;</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    const uint64_t now_secs =3D 1000000;</span><br><span>     const u=
int64_t window =3D 30;</span><br><span> </span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-    assert_true(probe_timestamp_in_window(now, now, wind=
ow));</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    assert_true(=
probe_timestamp_in_window(now - window, now, window));</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-    assert_true(probe_timestamp_in_window(=
now + window, now, window));</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-    assert_false(probe_timestamp_in_window(now - window - 1, now, wi=
ndow));</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    assert_fal=
se(probe_timestamp_in_window(now + window + 1, now, window));</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    assert_true(probe_timestamp_i=
n_window(now_secs, now_secs, window));</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    assert_true(probe_timestamp_in_window(now_secs - win=
dow, now_secs, window));</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    assert_true(probe_timestamp_in_window(now_secs + window, now_secs,=
 window));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    asser=
t_false(probe_timestamp_in_window(now_secs - window - 1, now_secs, window))=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_false(p=
robe_timestamp_in_window(now_secs + window + 1, now_secs, window));</span><=
br><span> </span><br><span>     /* a timestamp of 0, and one near the end o=
f the range, must not wrap into</span><br><span>      * the window */</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-    assert_false(probe_time=
stamp_in_window(0, now, window));</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-    assert_false(probe_timestamp_in_window(UINT64_MAX, now, win=
dow));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_fa=
lse(probe_timestamp_in_window(0, now_secs, window));</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    assert_false(probe_timestamp_in_windo=
w(UINT64_MAX, now_secs, window));</span><br><span> }</span><br><span> </spa=
n><br><span> /* A well-formed request with a timestamp inside the window=2E=
 */</span><br><span>@@ -527,12 +528,12 @@</span><br><span>     struct gc_ar=
ena gc =3D gc_new();</span><br><span>     struct buffer buf =3D alloc_buf_g=
c(128, &amp;gc);</span><br><span> </span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-    const uint64_t now =3D 1000000;</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-    const struct probe_request in =3D { =2Ereque=
st_id =3D 1, =2Etimestamp =3D now };</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    const uint64_t now_secs =3D 1000000;</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    const struct probe_request in =3D=
 { =2Erequest_id =3D 1, =2Etimestamp =3D now_secs };</span><br><span>     a=
ssert_true(probe_request_write(&amp;buf, &amp;in));</span><br><span> </span=
><br><span>     struct probe_request req =3D { 0 };</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-    assert_int_equal(probe_request_check(&a=
mp;buf, now, 30, &amp;req), PROBE_OK);</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    assert_int_equal(probe_request_check(&amp;buf, now_s=
ecs, 30, &amp;req), PROBE_OK);</span><br><span>     assert_true(req=2Ereque=
st_id =3D=3D 1);</span><br><span> </span><br><span>     gc_free(&amp;gc);</=
span><br><span>@@ -546,12 +547,12 @@</span><br><span>     struct gc_arena g=
c =3D gc_new();</span><br><span>     struct buffer buf =3D alloc_buf_gc(128=
, &amp;gc);</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, =
40%);">-    const uint64_t now =3D 1000000;</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-    const struct probe_request in =3D { =2Erequest_id=
 =3D 7, =2Etimestamp =3D now - 1000 };</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    const uint64_t now_secs =3D 1000000;</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    const struct probe_request in =
=3D { =2Erequest_id =3D 7, =2Etimestamp =3D now_secs - 1000 };</span><br><s=
pan>     assert_true(probe_request_write(&amp;buf, &amp;in));</span><br><sp=
an> </span><br><span>     struct probe_request req =3D { 0 };</span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-    assert_int_equal(probe_request_=
check(&amp;buf, now, 30, &amp;req), PROBE_STALE);</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    assert_int_equal(probe_request_check(&amp=
;buf, now_secs, 30, &amp;req), PROBE_STALE);</span><br><span>     assert_tr=
ue(req=2Erequest_id =3D=3D 7);</span><br><span> </span><br><span>     gc_fr=
ee(&amp;gc);</span><br><span>@@ -719,6 +720,66 @@</span><br><span>     asse=
rt_int_equal(r[2]=2Eindex, 1);</span><br><span> }</span><br><span> </span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+static struct openvpn_socka=
ddr</span><br><span style=3D"color: hsl(120, 100%, 40%);">+sockaddr_v4(cons=
t char *ip, uint16_t port)</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct =
openvpn_sockaddr a;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    CLEAR(a);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    a=
=2Eaddr=2Ein4=2Esin_family =3D AF_INET;</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    a=2Eaddr=2Ein4=2Esin_port =3D htons(port);</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(inet_pt=
on(AF_INET, ip, &amp;a=2Eaddr=2Ein4=2Esin_addr), 1);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    return a;</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static st=
ruct openvpn_sockaddr</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+sockaddr_v6(const char *ip, uint16_t port)</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    struct openvpn_sockaddr a;</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    CLEAR(a);</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    a=2Eaddr=2Ein6=2Esin6_family =3D AF_INET6;</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    a=2Eaddr=2Ein6=2Esin6_port =3D h=
tons(port);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    asse=
rt_int_equal(inet_pton(AF_INET6, ip, &amp;a=2Eaddr=2Ein6=2Esin6_addr), 1);<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    return a;</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+/* A reply counts only with the probe&#39;s request_id, from th=
e address and port</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
* the probe went to=2E */</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+test_prob=
e_reply_answers(void **state)</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    cons=
t struct probe_reply reply =3D { =2Erequest_id =3D 0x1122334455667788 };</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    const struct openv=
pn_sockaddr dest =3D sockaddr_v4(&quot;192=2E0=2E2=2E1&quot;, 1194);</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    struct openvpn_sockaddr from =3D dest;</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_true(probe_=
reply_answers(&amp;reply, &amp;from, 0x1122334455667788, &amp;dest));</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_false(probe_re=
ply_answers(&amp;reply, &amp;from, 0x1122334455667789, &amp;dest));</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    from =3D sockaddr_v4(&quot;192=2E0=2E2=2E1=
&quot;, 1195);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    a=
ssert_false(probe_reply_answers(&amp;reply, &amp;from, 0x1122334455667788, =
&amp;dest));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    from =3D sockaddr_v4(&=
quot;192=2E0=2E2=2E2&quot;, 1194);</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    assert_false(probe_reply_answers(&amp;reply, &amp;from, =
0x1122334455667788, &amp;dest));</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    fr=
om =3D sockaddr_v6(&quot;::ffff:192=2E0=2E2=2E1&quot;, 1194);</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    assert_false(probe_reply_answ=
ers(&amp;reply, &amp;from, 0x1122334455667788, &amp;dest));</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+test_probe_r=
eply_answers_v6(void **state)</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    cons=
t struct probe_reply reply =3D { =2Erequest_id =3D 42 };</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    const struct openvpn_sockaddr dest=
 =3D sockaddr_v6(&quot;2001:db8::1&quot;, 1194);</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    struct openvpn_sockaddr from =3D sockaddr_v6(&quot;2001:db8::=
1&quot;, 1194);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
assert_true(probe_reply_answers(&amp;reply, &amp;from, 42, &amp;dest));</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    from =3D sockaddr_v6(&quot;2001:db8::=
2&quot;, 1194);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
assert_false(probe_reply_answers(&amp;reply, &amp;from, 42, &amp;dest));</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    from =3D sockaddr_v6(&quot;2001:db8::=
1&quot;, 1195);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
assert_false(probe_reply_answers(&amp;reply, &amp;from, 42, &amp;dest));</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+</span><br><span> /* Responders rank ahe=
ad of non-responders regardless of index order=2E */</span><br><span> void<=
/span><br><span> test_rank_responder_before_nonresponder(void **state)</spa=
n><br><span>diff --git a/tests/unit_tests/openvpn/test_probe=2Eh b/tests/un=
it_tests/openvpn/test_probe=2Eh</span><br><span>index 8859ede=2E=2E8558dc6 =
100644</span><br><span>--- a/tests/unit_tests/openvpn/test_probe=2Eh</span>=
<br><span>+++ b/tests/unit_tests/openvpn/test_probe=2Eh</span><br><span>@@ =
-78,6 +78,10 @@</span><br><span> </span><br><span> void test_probe_reply_fi=
nd_request_tlv(void **state);</span><br><span> </span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+void test_probe_reply_answers(void **state);</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+void test_probe_reply_answers_v6(void **s=
tate);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><s=
pan> void test_rank_responder_before_nonresponder(void **state);</span><br>=
<span> </span><br><span> void test_rank_by_priority(void **state);</span><b=
r></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openv=
pn/+/1747?usp=3Demail">change 1747</a>=2E To unsubscribe, or for help writi=
ng mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?u=
sp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eo=
rg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://sche=
ma=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvp=
n=2Enet/c/openvpn/+/1747?usp=3Demail"/><meta itemprop=3D"name" content=3D"V=
iew Change"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType:=
 newpatchset </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </=
div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div style=
=3D"display:none"> Gerrit-Change-Id: I5a7e9e13b9f9548b7ff717daae2b4a9cde3c0=
6f2 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 1747 </div>
<=
div style=3D"display:none"> Gerrit-PatchSet: 43 </div>
<div style=3D"displa=
y:none"> Gerrit-Owner: Lev Stipakov &lt;lstipakov@gmail=2Ecom&gt; </div>
<d=
iv style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@r=
fc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Ralf =
Lici &lt;ralf@mandelbit=2Ecom&gt; </div>
<div style=3D"display:none"> Gerri=
t-Reviewer: Steffan Karger &lt;steffan@karger=2Eme&gt; </div>
<div style=3D=
"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourcefo=
rge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Ralf Li=
ci &lt;ralf@mandelbit=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-=
Attention: Steffan Karger &lt;steffan@karger=2Eme&gt; </div>
<div style=3D"=
display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eor=
g&gt; </div>

</body></html>
--Jl60ARsGUmE=--


--===============8333221599709564351==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============8333221599709564351==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============8333221599709564351==--

