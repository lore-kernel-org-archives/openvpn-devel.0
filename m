Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42CC5606A31F
	for <openvpn-devel@archiver.kernel.org>; Mon,  7 Dec 2026 13:20:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=VIMmDxy2;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=ceoLL3HO;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=PvG5Hts9;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=YI5/cCK+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=CfB3XNjhRZ/zJoRl1TDIiI5sdn52sZr7D20O30Rhn7U=; b=VIMmDxy2LsyPXMiifgGwGCSojC
	87MvsBo8SU6aI0hp9uBZmCslcIYvAvrAPqS8rYklWXRBwqA8RenKK4tZ2Bc4+sDY9I5s9cmLt3KUG
	yh8ip2x8OtRpwrq1k+P2LRz5OTohLhL3MGCw56NEmP7P6MQ3KrHsLPsqyjwpLPcOk3uc=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xaYeI-000000002ih-1qiS;
	Mon, 07 Dec 2026 13:20:58 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xaYeG-000000002iU-2f64
 for openvpn-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 13:20:56 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=KaE0mr7PyGcvIZEZIVo2jbu38cgL1FVhQp389g7NVFo=; b=ceoLL3HOljMkwgHQGCRGD2tbwZ
 4BEpaKu4DQSlsacgvM9AiHvJF6EFeHqr/VbRowl9+tIDWyW6SzzKtVEYkeOmKYx+BIXph8gk5p9LA
 Elf3HTuvAi3ctWYbLreHdg6qrFaQC++OzR2ZMq/26n22Q7Kttk7LfXMeuhRfc4ct9sHM=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=KaE0mr7PyGcvIZEZIVo2jbu38cgL1FVhQp389g7NVFo=; b=PvG5Hts9oRWm6l9Ti+6CM0Fz9P
 EZBaGg3NZPX/B4N/zsOlTLO71bE9dDVmKQFJpnwYg45CoPAiEkAA9UafRSHZUmgNWcZF87hBCgvQd
 Rex2lv0oWU68i+WYrd0srfS8tYyvSnWuc+tVLnz1kt0yLIMFQ4G92ZMogsHEhicpREGM=;
Received: from mail-wm1-f54.google.com ([209.85.128.54])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xaYe6-000000000da-2QW4 for openvpn-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 13:20:51 +0000
Received: by mail-wm1-f54.google.com with SMTP id
 5b1f17b1804b1-4bbd2c5931bso22058275e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 07 Dec 2026 05:20:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796649640; x=1797254440; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=KaE0mr7PyGcvIZEZIVo2jbu38cgL1FVhQp389g7NVFo=;
 b=YI5/cCK+XGYKV5EeJKFed8h5jdf6gXL9c9DC4EA1VxSqxIvSPwyBjvALLgmM+1ltqX
 txIXp5d3H9S+2p2SJZ2fWBbColmNTS8+ntI1q7IhDnKvJECZnnZTb0tA60AT0HkwhCmy
 CZiDl0LNWzXTjajRC9sy5twVVlW+5aXf1ZwoM088dCt+c3P5QCtRjrqcEL8J/MgtBRmz
 btQKcaaYBSUp9UpJ8dZ0d9O/8Bfg/sFwb9Cf2GIxSJ0XYj0A6d71uViGujzKTGDCydlW
 t7lbTwv0IAHLW+FuAl1KzWe8L24lkHvn8QKwU8GxhNNM1PaSCxm72D5CLATgHIlr4FIW
 uTKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796649640; x=1797254440;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=KaE0mr7PyGcvIZEZIVo2jbu38cgL1FVhQp389g7NVFo=;
 b=S/EWgcpRHnGyy7IyGEW3yaqEVbWnrxhG+AoxhnKvOvyp5kTqm1wMWwFCDdLYO+DEzo
 IdQoqCdV1Ef4HkCdR9ljOwN6pP0XLYjEQ5egrJCRU+sKe/7pMl7Zkm/n+8DNaAoQ+TKZ
 6hT8ObvzaMDSJLCdq5aLSdIA7J5R1Tk8+M3Vp7aYN+HScTnOPR5RX6eT4KNQwa0g1srD
 nthNhKZVEYy4SGFJErID+FihlPrfTXdrb+DMir9vE2a6XnsbOfzbxSofi4vX98nOjRIo
 OimZOGdqKwNgs2etYL8EHYp6Q6gneCV8dMYZEPiniADeKt8+vfGwVhtS+rQpnoIzW/Lu
 21ug==
X-Gm-Message-State: APuU4Z/Nsv8e2LZA8BPnqmBZ8lSRG4LVdhTYanshoiMm+GU/eKKKvsGR
 xQ4m4k5uoM6g02fJ8hqBpEE22lmFfrZQYYq4E+RFrhd212mvyqxB9uCZPRPPDvDSIrHM9pHQeut
 PMDBYL6R2wn1nuCnB1IsbzMMTrmvc3zrJSGcj9OJ47Vh2Ag/pecckFo1a08Ju4axLk39n
X-Gm-Gg: AZFdTZfqRKOf6ZQgXpI0Kvas35t9S7kha1KEWez1xKz8mA5BuWPUB2awagQq2iHiPlT
 cTST0J4h6YBr16vHqEpqESXE59HuRlA5B5kZU9hKzbJX0TF5xAEi7t5mwUWDowXKkQX2kkbB4o0
 mewESLt2doI6CysSfsaEqnxi7H67/S4Acaj3ewBxmdHxRM4rfvl6r2i5bVlZdTlp8JZG9Eh+C9A
 NhxJo3DwWz1JoQ4FNSzXQ5D9e1f9gWzpCwlnycrRwytHqG5gwn7p4tfWZjM/wuIvXmTygu/N3x1
 e7ZBj0U90X2wUaFN9ZJjdnMExE4vDvd2oN9BorDgO0opsrjEc5lSoXLOgXDKvlTIL5AUPOh8/y1
 FlxeJ5VO/nTZxEFzuWz5V2OnR/ZEY8sDna3nkDXRVQOEbiuRRsNLL3l4tLQxecUiTUTMn7tDWmG
 gDCVgsBzcao30uydFAVOpzU/VaPnba0zGXOs/ZsevGngb35ifvaSv12oNUMt0k5Gk7HZiPpRdHe
 kMPh3vHQyMoMzYaRJNIM9GA1ltNClBbv7HOcGRx2Od/5v2a4MVPz0SAt/bty10K7I8Y2e4AJYl+
 f8ltmQQavjpQ6N7aNeOSzY7Z9kzZ5m17ueqBWCGyWG6Y1NBBmhS10QaJHsR0qH4cI/kJu6yis68
 lZ+Imf3BT02u+H/uLVLUS6UcWMjvmjFM9MpMNciT3l8aqC8ZZcpdwUByGUQJ2kIDoFzkLFacNqc
 RdDigUCMndVKmYVg==
X-Received: by 2002:a05:600c:1d9b:b0:4bb:e7b4:31f0 with SMTP id
 5b1f17b1804b1-4bbeb60139amr211589575e9.0.1796649639127; 
 Mon, 07 Dec 2026 05:20:39 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d17435daf3sm23851257f8f.49.2026.12.07.05.20.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 05:20:38 -0800 (PST)
X-Google-Original-From: "Lev Stipakov (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 7 Dec 2026 13:20:25 +0000
To: Ralf Lici <ralf@mandelbit.com>,
	Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 32
X-Gerrit-Change-Id: I5a7e9e13b9f9548b7ff717daae2b4a9cde3c06f2
X-Gerrit-Change-Number: 1747
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/1747?usp=email>
X-Gerrit-Commit: 5f8aa563507b15a8559d8fc1b9d78b6f527c7a52
In-Reply-To: <gerrit.1782719911000.I5a7e9e13b9f9548b7ff717daae2b4a9cde3c06f2@gerrit.openvpn.net>
References: <gerrit.1782719911000.I5a7e9e13b9f9548b7ff717daae2b4a9cde3c06f2@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzgyNzE5OTExMDAwLkk1YTdlOWUxM2I5Zjk1NDhiN2ZmNzE3ZGFhZTJiNGE5Y2RlM2MwNmYyQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <4dbad33d6281f66ea591c9f1fa9084410cf2a309-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xaYe6-000000000da-2QW4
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
 openvpn-devel@lists.sourceforge.net, ralf@mandelbit.com
Cc: "Lev Stipakov \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============7233726012465003180=="
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7233726012465003180==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="/4kq0nVOGFo="; charset=UTF-8

--/4kq0nVOGFo=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Ralf Lici=2E

Hello Arn=
e Schwabe, Ralf Lici, 

I'd like you to reexamine a change=2E Please visit
=

    https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747?usp=3Demail

to look a=
t the new patch set (#32)=2E


Change subject: probe: Add --server-probe to=
 order client remotes by probe
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E

probe: Add --server-probe to order client remotes by pr=
obe

With --server-probe [max-latency-diff], before connecting a client sen=
ds
a probe request to all configured UDP remotes, collects the probe
replie=
s, and reorders the connection list so the best-responding server
is tried =
first=2E The option is off by default; its optional argument
overrides the =
margin the server advertises=2E

The probe phase is self-contained in probe=
_client=2Ec behind a single call
from init=2Ec (before next_connection_entr=
y())=2E It uses one UDP socket per
address family in use, set up and bound =
like the connection socket it
may later become (--local, --lport, --bind-de=
v, --mark)=2E A reply must
echo the request_id of a probe sent to its sourc=
e address, and is matched
to its remote by that address; request_ids count =
up from a random base,
so a spoofed reply cannot guess one=2E An address se=
veral entries resolve
to is probed once per round and its reply credited to=
 each of them=2E
Remotes resolve with their own udp4/udp6 family=2E

Probes=
 go out 5 ms apart rather than as one burst, and replies are
collected in t=
he gaps=2E We stop listening 50 ms after whichever came
last, the final pro=
be sent or the first reply received: a first reply
says the servers are ans=
wering, so the rest get that long to be
comparable, while with no reply at =
all we give up soon after the last
send instead of waiting out the window=
=2E One second caps the whole phase
however that falls=2E Unanswered probes=
 are resent once within it to ride
out packet loss; every transmission, a r=
esend included, carries a
request_id of its own=2E

Both of those intervals=
 are shorter than the ~15=2E6 ms tick Windows
schedules on by default, whic=
h would round every wait up to that tick
and make the spacing and the cut-o=
ff fiction: measured over ten remotes,
the phase took 406-454 ms instead of=
 the 219 ms the intervals describe=2E
So the run asks for a 1 ms timer reso=
lution and gives it back when it is
done -- it is a power cost while raised=
, and the run is over in well
under a second=2E Elsewhere select() already =
waits in microseconds=2E

The first remote that can be probed provides the =
socket settings;
probing is declined when another probed remote binds diffe=
rently, since
one socket set cannot represent both=2E Remotes behind a SOCK=
S proxy are
not probed, and an address family whose socket cannot be create=
d is
skipped rather than fatal=2E When both families are bound, the IPv6 pr=
obe
socket is v6-only so the two do not collide on the port=2E

Round-trip =
time is not measured yet, so every responder sits in the
candidate band and=
 max-latency-diff has no effect; that follows=2E For now
the probe is also =
sent unwrapped, so it only works against a server
without tls-auth/tls-cryp=
t (wrapping is a follow-up), and probing runs
once, before the first connec=
tion=2E

Change-Id: I5a7e9e13b9f9548b7ff717daae2b4a9cde3c06f2
Signed-off-by=
: Lev Stipakov <lev@openvpn=2Enet>
---
M CMakeLists=2Etxt
M doc/man-section=
s/client-options=2Erst
M src/openvpn/Makefile=2Eam
M src/openvpn/init=2Ec
M=
 src/openvpn/options=2Ec
M src/openvpn/options=2Eh
A src/openvpn/probe_clie=
nt=2Ec
A src/openvpn/probe_client=2Eh
8 files changed, 967 insertions(+), 1=
 deletion(-)


  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/c=
hanges/47/1747/32

diff --git a/CMakeLists=2Etxt b/CMakeLists=2Etxt
index d=
9a0369=2E=2Ec72ac6c 100644
--- a/CMakeLists=2Etxt
+++ b/CMakeLists=2Etxt
@@=
 -350,7 +350,8 @@
         if (WIN32)
             target_link_libraries(${=
target} PUBLIC
                 ws2_32=2Elib crypt32=2Elib fwpuclnt=2Elib i=
phlpapi=2Elib
-                wininet=2Elib setupapi=2Elib rpcrt4=2Elib wt=
sapi32=2Elib ncrypt=2Elib bcrypt=2Elib)
+                wininet=2Elib setu=
papi=2Elib rpcrt4=2Elib wtsapi32=2Elib ncrypt=2Elib bcrypt=2Elib
+         =
       winmm=2Elib)
         endif ()
 
     endif ()
@@ -573,6 +574,8 @@
 =
    src/openvpn/pool=2Eh
     src/openvpn/probe=2Ec
     src/openvpn/probe=
=2Eh
+    src/openvpn/probe_client=2Ec
+    src/openvpn/probe_client=2Eh
  =
   src/openvpn/proto=2Ec
     src/openvpn/proto=2Eh
     src/openvpn/proxy=
=2Ec
diff --git a/doc/man-sections/client-options=2Erst b/doc/man-sections/=
client-options=2Erst
index 16309f9=2E=2E2232160 100644
--- a/doc/man-sectio=
ns/client-options=2Erst
+++ b/doc/man-sections/client-options=2Erst
@@ -601=
,6 +601,49 @@
   seconds for a response before trying the next server=2E Th=
e default value
   is :code:`120`=2E This timeout includes proxy and TCP co=
nnect timeouts=2E
 
+--server-probe args
+  Before the first connection att=
empt, probe all configured UDP remotes
+  out-of-band and reorder the conne=
ction list based on the replies=2E
+
+  Valid syntaxes::
+
+     server-pro=
be
+     server-probe max-latency-diff
+
+  A small probe message is sent t=
o the first resolved address of every UDP
+  remote, and each answering ser=
ver replies with its advertised priority
+  and weight=2E Remotes are then =
reordered following DNS SRV (RFC 2782)
+  semantics: servers that answered =
are tried before those that did not,
+  grouped by priority (lowest first);=
 within a priority group, servers are
+  picked by weighted-random selectio=
n=2E Round-trip time is not yet measured,
+  so ``max-latency-diff`` has no=
 effect for now=2E
+
+  The probe is currently sent without control-channel=
 wrapping, so it only
+  works against a server configured without ``--tls-=
auth``,
+  ``--tls-crypt`` or ``--tls-crypt-v2``=2E
+
+  Only UDP remotes a=
re probed, and only when there are at least two
+  remotes; remotes reached=
 through a SOCKS proxy are not probed=2E The
+  probes are sent from one so=
cket per address family, set up like the
+  connection socket of the first =
remote that can be probed; all probed
+  remotes must therefore share its l=
ocal bind settings (``--local``,
+  ``--lport``, ``--bind``), otherwise pro=
bing is skipped and the
+  configured order is used=2E Remotes that answere=
d are tried first, in the
+  order described above; all other remotes, incl=
uding TCP ones, follow in
+  their configured order=2E Probing runs once pe=
r process, before the first
+  connection attempt; a reconnect or a SIGUSR1=
 restart does not probe again=2E
+
+  Probing delays the first connection a=
ttempt by the time needed to
+  resolve each remote plus, in the usual case=
, a few tens of milliseconds:
+  the probes go out 5 ms apart and replies a=
re collected until 50 ms after
+  whichever came last, the final probe sent=
 or the first reply received=2E
+  A run never takes more than one second=
=2E A server answers only a few
+  probes per period whose timestamp is far=
 from its own clock, so a client
+  whose clock is badly wrong may get no r=
eplies and then keeps the
+  configured order=2E Ordering by probe replaces=
 any order that
+  ``--remote-random`` produced=2E See ``--server-probe-rep=
ly`` for the
+  server side=2E
+
 --static-challenge args
   Enable static =
challenge/response protocol
 
diff --git a/src/openvpn/Makefile=2Eam b/src/=
openvpn/Makefile=2Eam
index 4c8edea=2E=2E1477e11 100644
--- a/src/openvpn/M=
akefile=2Eam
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
diff --git a/src/openvpn/init=2Ec b/src/openvpn/init=2Ec
=
index 49fcaf6=2E=2Ef19c14c 100644
--- a/src/openvpn/init=2Ec
+++ b/src/open=
vpn/init=2Ec
@@ -47,6 +47,7 @@
 #include "ssl_ncp=2Eh"
 #include "tls_crypt=
=2Eh"
 #include "forward=2Eh"
+#include "probe_client=2Eh"
 #include "auth_=
token=2Eh"
 #include "mss=2Eh"
 #include "mudp=2Eh"
@@ -4392,6 +4393,10 @@
=
         }
     }
 
+    /* Probe configured remotes and reorder them best-=
first (--server-probe);
+     * no-op otherwise=2E Must run before next_con=
nection_entry() picks a remote=2E */
+    client_probe_and_order_remotes(c)=
;
+
     /* Resets all values to the initial values from the config where n=
eeded */
     pre_connect_restore(&c->options, &c->c2=2Egc);
 
diff --git a=
/src/openvpn/options=2Ec b/src/openvpn/options=2Ec
index f3abd59=2E=2Eda8d1=
3e 100644
--- a/src/openvpn/options=2Ec
+++ b/src/openvpn/options=2Ec
@@ -1=
59,6 +159,9 @@
     "                      udp6, tcp6-server, tcp6-client\n=
"
     "--proto-force p : only consider protocol p in list of connection pr=
ofiles=2E\n"
     "                  p =3D udp or tcp\n"
+    "--server-pro=
be [n] : For client, probe all UDP remotes before connecting and\n"
+    " =
                 try them best-first; n overrides the latency margin (ms)\n=
"
+    "                  the server advertises=2E\n"
     "--connect-retry=
 n [m] : For client, number of seconds to wait between\n"
     "           =
       connection retries (default=3D%d)=2E On repeated retries\n"
     "  =
                the wait time is exponentially increased to a maximum of m\=
n"
@@ -813,6 +816,11 @@
     o->topology =3D TOP_UNDEF;
     o->ce=2Eproto =
=3D PROTO_UDP;
     o->ce=2Eaf =3D AF_UNSPEC;
+
+    /* The client latency =
margin is -1 =3D "not set": the client's value is
+     * authoritative whe=
n given, otherwise each server's advertised margin (or
+     * the built-in=
 default) applies=2E */
+    o->server_probe_latency_margin =3D -1;
     o-=
>ce=2Ebind_ipv6_only =3D false;
     o->ce=2Econnect_retry_seconds =3D 1;
 =
    o->ce=2Econnect_retry_seconds_max =3D 300;
@@ -4935,6 +4943,21 @@
     =
    VERIFY_PERMISSION(OPT_P_GENERAL);
         options->mtu_test =3D true;
=
     }
+    else if (streq(p[0], "server-probe") && !p[2])
+    {
+        =
VERIFY_PERMISSION(OPT_P_GENERAL);
+        options->server_probe =3D true;
=
+        if (p[1])
+        {
+            int margin =3D positive_atoi(p[1=
], msglevel);
+            if (margin > 0xffff)
+            {
+           =
     msg(msglevel, "--server-probe: max-latency-diff must be 0 to 65535 ms"=
);
+                goto err;
+            }
+            options->server_p=
robe_latency_margin =3D margin;
+        }
+    }
     else if (streq(p[0],=
 "nice") && p[1] && !p[2])
     {
         VERIFY_PERMISSION(OPT_P_NICE);
d=
iff --git a/src/openvpn/options=2Eh b/src/openvpn/options=2Eh
index 0112c5f=
=2E=2E18a7d7d 100644
--- a/src/openvpn/options=2Eh
+++ b/src/openvpn/option=
s=2Eh
@@ -341,6 +341,11 @@
 
     bool mtu_test;
 
+    bool server_probe; =
/* client: probe remotes (--server-probe) and connect best-first */
+    /*=
 client: default candidate-band margin in ms (--server-probe [max-latency-d=
iff]):
+     * servers within this RTT of the fastest are treated as equall=
y fast */
+    int server_probe_latency_margin;
+
     bool mlock;
 
     i=
nt keepalive_ping; /* a proxy for ping/ping-restart */
diff --git a/src/ope=
nvpn/probe_client=2Ec b/src/openvpn/probe_client=2Ec
new file mode 100644
i=
ndex 0000000=2E=2E19752eb
--- /dev/null
+++ b/src/openvpn/probe_client=2Ec
=
@@ -0,0 +1,842 @@
+/*
+ *  OpenVPN -- An application to securely tunnel IP =
networks
+ *             over a single TCP/UDP port, with support for SSL/T=
LS-based
+ *             session authentication and key exchange,
+ *      =
       packet encryption, packet authentication, and
+ *             packet=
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
+#ifdef HAVE_CONFIG_H
+#include "config=
=2Eh"
+#endif
+
+#include "syshead=2Eh"
+
+#ifdef _WIN32
+#include <mmsyste=
m=2Eh> /* timeBeginPeriod() */
+#endif
+
+#include "probe_client=2Eh"
+#inc=
lude "openvpn=2Eh"
+#include "probe=2Eh"
+#include "ssl_pkt=2Eh"
+#include =
"session_id=2Eh"
+#include "socket=2Eh"
+#include "socket_util=2Eh"
+#inclu=
de "resolve=2Eh"
+#include "otime=2Eh"
+#include "fdmisc=2Eh"
+#include "cr=
ypto=2Eh"
+#include "error=2Eh"
+
+#include "memdbg=2Eh"
+
+/* Ceiling on t=
he whole probe phase, however the cut-off below falls=2E */
+#define PROBE_=
WINDOW_MS 1000
+
+/* Gap between two consecutive probe transmissions=2E Pro=
bes go out spread rather
+ * than back to back, so a long remote list does =
not arrive at the first hop as
+ * one burst=2E The gap is not idle: replie=
s are collected during it=2E */
+#define PROBE_SPACING_MS 5
+
+/* How long =
we keep listening after whichever came last, the final probe sent or
+ * th=
e first reply received=2E The first reply tells us that servers are
+ * ans=
wering, so the rest get that long to be comparable; with none we stop soon
=
+ * after the last send instead of waiting out the window=2E */
+#define PR=
OBE_CUTOFF_MS 50
+
+/* Number of times an unanswered probe is resent within=
 the window, to ride out
+ * UDP packet loss=2E With this set to 1, each re=
mote is probed up to 2 times,
+ * which removes the single-packet-loss fals=
e negative; further retries give
+ * sharply diminishing returns for a low-=
stakes selection=2E */
+#define PROBE_RETRIES 1
+
+/* The probe uses one so=
cket per address family, each set up and bound like the
+ * connection sock=
et, so every remote is probed on a socket of its own family and
+ * the win=
ning remote's socket can be reused as its connection socket, presenting
+ *=
 the same source IP+port the server bound its handshake cookie to=2E */
+#d=
efine PROBE_AF_V4    0
+#define PROBE_AF_V6    1
+#define PROBE_AF_COUNT 2
=
+
+/* [opcode | key_id] [client session id] [probe request TLV] */
+#define=
 PROBE_PACKET_LEN (1 + SID_SIZE + CTRL_MSG_TLV_HEADER_LEN + PROBE_REQUEST_L=
EN)
+
+/* Where the client probed one connection entry=2E */
+struct probe_=
target
+{
+    struct openvpn_sockaddr dest;
+    socklen_t destlen;
+    b=
ool sent;
+};
+
+/* One probe request transmission=2E Its request_id is a p=
er-run random base plus
+ * its index in the list of transmissions, so a re=
ply's request_id leads
+ * straight to it=2E */
+struct probe_send
+{
+    =
struct openvpn_sockaddr dest;
+};
+
+struct probe_run
+{
+    socket_descri=
ptor_t sd[PROBE_AF_COUNT]; /* SOCKET_UNDEFINED if that AF is unavailable */=

+    /* Every probe sent, in order; a probe's request_id is id_base plus i=
ts
+     * index=2E An address several entries resolve to is probed once pe=
r round,
+     * and its reply is credited to each of them=2E */
+    struc=
t probe_send *sends;
+    int n_sends;
+    int max_sends;
+    int round_s=
tart;  /* first transmission of the current round */
+    uint64_t id_base;=
 /* random, so request_ids cannot be guessed */
+    /* What each probe is =
built from; only the request_id differs=2E */
+    struct session_id *clien=
t_sid;
+    struct probe_request req;
+    uint8_t packet[PROBE_PACKET_LEN]=
;  /* the probe being sent */
+    struct timeval last_send;          /* wh=
en the most recent probe went out */
+    struct timeval first_reply;      =
  /* arrival of the first reply, or cleared */
+    struct timeval window_e=
nd;         /* ceiling for the whole run */
+#ifdef TARGET_ANDROID
+    boo=
l fd_protected[PROBE_AF_COUNT]; /* VPNService protect(), once per socket */=

+#endif
+};
+
+/* Windows schedules on a ~15=2E6 ms tick by default, so a =
wait of 5 or 50 ms
+ * returns after ~15=2E6 ms and both the spacing and th=
e cut-off below would be
+ * fiction=2E Ask for 1 ms for the probe run and =
give it back afterwards: the
+ * resolution costs power while it is raised,=
 and a run is over in well under a
+ * second=2E Elsewhere select() already=
 waits in microseconds, so there is nothing
+ * to ask for=2E
+ *
+ * @retu=
rn whether the resolution was raised, to be passed back to
+ *         prob=
e_timer_resolution_end()
+ */
+static bool
+probe_timer_resolution_begin(vo=
id)
+{
+#ifdef _WIN32
+    return timeBeginPeriod(1) =3D=3D TIMERR_NOERROR;=

+#else
+    return false;
+#endif
+}
+
+static void
+probe_timer_resolutio=
n_end(bool raised)
+{
+#ifdef _WIN32
+    if (raised)
+    {
+        timeE=
ndPeriod(1);
+    }
+#else
+    (void)raised;
+#endif
+}
+
+/* dest =3D bas=
e + ms=2E Not tv_add(), which adds two timevals and would need the
+ * mill=
isecond value built into one first=2E */
+static void
+probe_tv_add_ms(stru=
ct timeval *dest, const struct timeval *base, long ms)
+{
+    dest->tv_sec=
 =3D base->tv_sec + ms / 1000;
+    dest->tv_usec =3D base->tv_usec + (ms %=
 1000) * 1000;
+    if (dest->tv_usec >=3D 1000000)
+    {
+        dest->t=
v_sec +=3D 1;
+        dest->tv_usec -=3D 1000000;
+    }
+}
+
+/* Is a str=
ictly before b? */
+static bool
+probe_tv_before(const struct timeval *a, c=
onst struct timeval *b)
+{
+    return (a->tv_sec !=3D b->tv_sec) ? (a->tv_=
sec < b->tv_sec) : (a->tv_usec < b->tv_usec);
+}
+
+/* af is an int (not sa=
_family_t) so callers can pass addrinfo::ai_family
+ * directly without a n=
arrowing conversion (-Werror=3Dconversion)=2E */
+static int
+probe_af_inde=
x(int af)
+{
+    return (af =3D=3D AF_INET6) ? PROBE_AF_V6 : PROBE_AF_V4;
=
+}
+
+/* Build a plaintext probe request packet with the given request_id:
=
+ *   [opcode | key_id=3D0] [client session id] [probe request TLV]
+ * Tha=
t is what tls_wrap_control_v2_standalone() builds on the server, minus the
=
+ * tls-auth/tls-crypt wrapping, which is a follow-up; until then the probe=
 only
+ * works against a server with no control-channel wrapping=2E The re=
sult points
+ * into run->packet: send it before building the next=2E */
+s=
tatic bool
+probe_build(struct probe_run *run, uint64_t request_id, struct =
buffer *probe)
+{
+    run->req=2Erequest_id =3D request_id;
+    buf_set_w=
rite(probe, run->packet, sizeof(run->packet));
+    uint8_t header =3D (uin=
t8_t)(P_CONTROL_V2 << P_OPCODE_SHIFT);
+    return buf_write_u8(probe, head=
er) && session_id_write(run->client_sid, probe)
+           && probe_reques=
t_write(probe, &run->req);
+}
+
+/* Was addr already probed in the current =
round? */
+static bool
+probe_sent_this_round(const struct probe_run *run, =
const struct openvpn_sockaddr *addr)
+{
+    for (int i =3D run->round_star=
t; i < run->n_sends; i++)
+    {
+        if (addr_port_match(&run->sends[i=
]=2Edest, addr))
+        {
+            return true;
+        }
+    }
+  =
  return false;
+}
+
+/* Send a probe with the next request_id to dest; fal=
se if it did not go out=2E */
+static bool
+probe_send_to(struct probe_run =
*run, socket_descriptor_t sd, const struct openvpn_sockaddr *dest,
+       =
       socklen_t destlen)
+{
+    ASSERT(run->n_sends < run->max_sends);
+ =
   struct buffer probe;
+    if (!probe_build(run, run->id_base + (uint64_t=
)run->n_sends, &probe)
+        || sendto(sd, (const char *)BPTR(&probe), (=
int)BLEN(&probe), 0,
+                  (const struct sockaddr *)dest, dest=
len)
+               < 0)
+    {
+        return false;
+    }
+    run->se=
nds[run->n_sends++]=2Edest =3D *dest;
+    openvpn_gettimeofday(&run->last_=
send, NULL);
+    return true;
+}
+
+/* The local address and port ce's con=
nection socket binds: its first --local,
+ * with --lport taking precedence=
 in client mode, as link_socket_init_phase1()
+ * picks them for socket 0=
=2E */
+static void
+probe_bind_target(const struct connection_entry *ce, c=
onst struct options *o, const char **host,
+                  const char **=
port)
+{
+    *host =3D NULL;
+    *port =3D ce->local_port;
+    if (ce->l=
ocal_list && ce->local_list->len)
+    {
+        *host =3D ce->local_list-=
>array[0]->local;
+        *port =3D ce->local_list->array[0]->port;
+    }=

+    if (o->mode =3D=3D MODE_POINT_TO_POINT && ce->local_port_defined)
+  =
  {
+        *port =3D ce->local_port;
+    }
+}
+
+/* Equal strings, or bo=
th absent=2E */
+static bool
+str_equal_or_both_null(const char *a, const c=
har *b)
+{
+    return (!a && !b) || (a && b && strcmp(a, b) =3D=3D 0);
+}
=
+
+/* Can this entry be probed at all? Only a direct UDP remote can answer =
and
+ * hand its socket to the connection=2E */
+static bool
+probe_eligibl=
e(const struct connection_entry *ce)
+{
+    /* CE_DISABLED entries are ski=
pped by next_connection_entry(), so probing
+     * them would rank a remot=
e we are never going to use=2E */
+    return ce->remote && proto_is_udp(ce=
->proto) && !ce->socks_proxy_server
+           && !(ce->flags & CE_DISABLE=
D);
+}
+
+/* Do a and b bind their connection socket the same way (--bind/-=
-nobind,
+ * --local, --lport, --bind ipv6only)? One probe socket set serve=
s all probed
+ * remotes, so each must agree with the first of them, whose =
socket is adopted=2E */
+static bool
+probe_same_bind(const struct connecti=
on_entry *a, const struct connection_entry *b,
+                const struc=
t options *o)
+{
+    if (a->bind_local !=3D b->bind_local)
+    {
+       =
 return false;
+    }
+    if (!a->bind_local)
+    {
+        return true;=

+    }
+    const char *host_a, *port_a, *host_b, *port_b;
+    probe_bind=
_target(a, o, &host_a, &port_a);
+    probe_bind_target(b, o, &host_b, &por=
t_b);
+    return a->bind_ipv6_only =3D=3D b->bind_ipv6_only && str_equal_o=
r_both_null(host_a, host_b)
+           && str_equal_or_both_null(port_a, p=
ort_b);
+}
+
+/* Resolve the local bind address of ce's connection socket; =
NULL with --nobind=2E
+ * Fatal on failure, like the link socket=2E */
+sta=
tic struct addrinfo *
+probe_bind_addrinfo(const struct connection_entry *c=
e, const struct options *o)
+{
+    if (!ce->bind_local)
+    {
+        re=
turn NULL;
+    }
+    const char *host, *port;
+    probe_bind_target(ce, =
o, &host, &port);
+
+    struct addrinfo *ai =3D NULL;
+    const unsigned =
int flags =3D GETADDR_RESOLVE | GETADDR_WARN_ON_SIGNAL | GETADDR_FATAL
+   =
                            | GETADDR_PASSIVE | GETADDR_DATAGRAM;
+    open=
vpn_getaddrinfo(flags, host, port, 0, NULL, AF_UNSPEC, &ai); /* fatal on fa=
ilure */
+    return ai;
+}
+
+/* Does the address list hold an entry of fa=
mily af? */
+static bool
+addrinfo_has_family(const struct addrinfo *ai, in=
t af)
+{
+    for (; ai; ai =3D ai->ai_next)
+    {
+        if (ai->ai_fam=
ily =3D=3D af)
+        {
+            return true;
+        }
+    }
+    =
return false;
+}
+
+/* Open the probe socket of each address family in use,=
 set up and bound exactly
+ * as the connection socket (create_socket_udp_c=
onfigured()), so the winner's
+ * socket can become that connection socket =
unchanged=2E A family with no --local
+ * address to bind is left SOCKET_UN=
DEFINED and its remotes are not probed, as the
+ * connection could not rea=
ch them either=2E Returns the number of sockets opened=2E */
+static int
+p=
robe_sockets_open(struct probe_run *run, const bool need[PROBE_AF_COUNT],
+=
                   struct addrinfo *bind_local, const struct connection_ent=
ry *ce,
+                   const struct options *o)
+{
+    static const i=
nt families[PROBE_AF_COUNT] =3D { AF_INET, AF_INET6 };
+    const struct so=
cket_buffer_size sbs =3D { =2Ercvbuf =3D o->rcvbuf, =2Esndbuf =3D o->sndbuf=
 };
+    int opened =3D 0;
+
+    for (int i =3D 0; i < PROBE_AF_COUNT; i++=
)
+    {
+        if (!need[i])
+        {
+            continue;
+        =
}
+        if (bind_local && !addrinfo_has_family(bind_local, families[i]))=

+        {
+            msg(D_LOW, "server-probe: no %s address to bind, n=
ot probing %s remotes",
+                addr_family_name(families[i]), add=
r_family_name(families[i]));
+            continue;
+        }
+        /* =
Both probe sockets bind the same port, and a dual-stack IPv6 wildcard
+    =
     * collides with the IPv4 one; the connection socket never has this
+  =
       * problem as it binds one family only=2E */
+        const bool v6on=
ly =3D ce->bind_ipv6_only
+                            || (bind_local && fa=
milies[i] =3D=3D AF_INET6
+                                && run->sd[PROBE=
_AF_V4] !=3D SOCKET_UNDEFINED);
+        run->sd[i] =3D create_socket_udp_c=
onfigured((sa_family_t)families[i], o->sockflags, &sbs,
+                  =
                                o->mark, o->bind_dev, bind_local, v6only, t=
rue);
+        if (run->sd[i] =3D=3D SOCKET_UNDEFINED)
+        {
+        =
    msg(D_LOW, "server-probe: no usable %s socket, not probing %s remotes",=

+                addr_family_name(families[i]), addr_family_name(families[=
i]));
+            continue;
+        }
+        opened++;
+    }
+    retu=
rn opened;
+}
+
+static void
+probe_sockets_close(struct probe_run *run)
+{=

+    for (int i =3D 0; i < PROBE_AF_COUNT; i++)
+    {
+        if (run->s=
d[i] !=3D SOCKET_UNDEFINED)
+        {
+            openvpn_close_socket(ru=
n->sd[i]);
+            run->sd[i] =3D SOCKET_UNDEFINED;
+        }
+    }
=
+}
+
+/* Find the next entry, from index start on, that was probed at from =
and has not
+ * answered yet=2E Several entries can resolve to the same add=
ress, so a reply is
+ * credited to each of them: call again with the retur=
ned index + 1 until it
+ * returns -1=2E */
+static int
+probe_next_target_=
at(const struct openvpn_sockaddr *from, const struct probe_target *targets,=

+                     const struct probe_result *results, int n, int start=
)
+{
+    for (int i =3D start; i < n; i++)
+    {
+        if (targets[i]=
=2Esent && !results[i]=2Eresponded && addr_port_match(from, &targets[i]=2Ed=
est))
+        {
+            return i;
+        }
+    }
+    return -1;
+=
}
+
+/* Parse one received datagram as a probe reply and, if valid and matc=
hing one
+ * of the probes we sent, record the reply in results=2E */
+stat=
ic void
+probe_handle_reply(struct probe_run *run, const uint8_t *data, int=
 len,
+                   const struct openvpn_sockaddr *from, const struct=
 probe_target *targets,
+                   struct probe_result *results, i=
nt n)
+{
+    /* Need at least the opcode byte and the session id=2E */
+  =
  if (len < 1 + (int)SID_SIZE || (data[0] >> P_OPCODE_SHIFT) !=3D P_CONTROL=
_V2)
+    {
+        return;
+    }
+
+    struct buffer buf;
+    buf_set_=
read(&buf, data, (size_t)len);
+    buf_advance(&buf, 1 + SID_SIZE); /* ski=
p opcode + server session id */
+
+    struct probe_reply reply;
+    if (!=
probe_reply_find(&buf, &reply))
+    {
+        return;
+    }
+
+    /* Th=
e reply must echo the request_id of a probe sent to the address it came
+  =
   * from; with a random id_base that also rejects spoofed replies=2E */
+ =
   const uint64_t index =3D reply=2Erequest_id - run->id_base;
+    if (ind=
ex >=3D (uint64_t)run->n_sends || !addr_port_match(from, &run->sends[index]=
=2Edest))
+    {
+        return;
+    }
+
+    /* Credit the reply to ever=
y still-unanswered remote probed at its source
+     * address: several ent=
ries can resolve to the same address, and each takes
+     * the first repl=
y for it=2E */
+    int i =3D probe_next_target_at(from, targets, results, =
n, 0);
+    while (i >=3D 0)
+    {
+        results[i]=2Eresponded =3D tru=
e;
+        results[i]=2Ereply =3D reply;
+
+        i =3D probe_next_targe=
t_at(from, targets, results, n, i + 1);
+    }
+
+    if (!tv_defined(&run-=
>first_reply))
+    {
+        openvpn_gettimeofday(&run->first_reply, NULL=
);
+    }
+}
+
+/* Count how many of the probes we sent have been answered =
so far=2E */
+static int
+probe_count_answered(const struct probe_target *t=
argets, const struct probe_result *results, int n)
+{
+    int answered =3D=
 0;
+    for (int i =3D 0; i < n; i++)
+    {
+        answered +=3D (targe=
ts[i]=2Esent && results[i]=2Eresponded) ? 1 : 0;
+    }
+    return answere=
d;
+}
+
+/* Receive replies until deadline, recording each that matches a p=
robe we sent=2E
+ * Returns true once all of the want probes have been answ=
ered=2E */
+static bool
+probe_receive_until(struct probe_run *run, const s=
truct timeval *deadline,
+                    const struct probe_target *ta=
rgets, struct probe_result *results, int n,
+                    int want)
=
+{
+    while (true)
+    {
+        struct timeval tnow, timeout;
+       =
 openvpn_gettimeofday(&tnow, NULL);
+        if (!probe_tv_before(&tnow, de=
adline))
+        {
+            return false; /* deadline reached */
+    =
    }
+        tv_delta(&timeout, &tnow, deadline);
+
+        fd_set readf=
ds;
+        FD_ZERO(&readfds);
+        socket_descriptor_t maxsd =3D 0;
+=
        for (int i =3D 0; i < PROBE_AF_COUNT; i++)
+        {
+            =
if (run->sd[i] !=3D SOCKET_UNDEFINED)
+            {
+                openv=
pn_fd_set(run->sd[i], &readfds);
+                if (run->sd[i] > maxsd)
+=
                {
+                    maxsd =3D run->sd[i];
+             =
   }
+            }
+        }
+        if (openvpn_select(maxsd + 1, &read=
fds, NULL, NULL, &timeout) <=3D 0)
+        {
+            return false; /*=
 deadline reached, or error */
+        }
+
+        for (int i =3D 0; i < =
PROBE_AF_COUNT; i++)
+        {
+            if (run->sd[i] =3D=3D SOCKET_U=
NDEFINED || !FD_ISSET(run->sd[i], &readfds))
+            {
+              =
  continue;
+            }
+            uint8_t data[256];
+            str=
uct openvpn_sockaddr from;
+            socklen_t fromlen =3D sizeof(from);=

+            int len =3D (int)recvfrom(run->sd[i], (char *)data, (int)size=
of(data), 0,
+                                    (struct sockaddr *)&from,=
 &fromlen);
+            if (len > 0)
+            {
+                probe=
_handle_reply(run, data, len, &from, targets, results, n);
+            }
+=
        }
+        if (probe_count_answered(targets, results, n) >=3D want)=

+        {
+            return true; /* every probe we sent has been answe=
red */
+        }
+    }
+}
+
+/* When we stop listening: PROBE_CUTOFF_MS a=
fter whichever came last, the final
+ * probe we sent or the first reply we=
 received, and never past the window=2E The
+ * first reply moves the cut-o=
ff out while we are still listening, which is why
+ * this is recomputed ra=
ther than fixed once=2E */
+static void
+probe_cutoff(const struct probe_ru=
n *run, struct timeval *deadline)
+{
+    const struct timeval *anchor =3D =
&run->last_send;
+    if (tv_defined(&run->first_reply) && probe_tv_before(=
anchor, &run->first_reply))
+    {
+        anchor =3D &run->first_reply;
+=
    }
+    probe_tv_add_ms(deadline, anchor, PROBE_CUTOFF_MS);
+    if (pro=
be_tv_before(&run->window_end, deadline))
+    {
+        *deadline =3D run=
->window_end;
+    }
+}
+
+/* How many entries we have probed, and so how m=
any answers we are waiting for=2E
+ * Entries that resolved to the same add=
ress share one probe and are all counted,
+ * because one reply answers all=
 of them=2E */
+static int
+probe_count_sent(const struct probe_target *tar=
gets, int n)
+{
+    int sent =3D 0;
+    for (int i =3D 0; i < n; i++)
+  =
  {
+        sent +=3D targets[i]=2Esent ? 1 : 0;
+    }
+    return sent;
=
+}
+
+/* Send one round of probes, PROBE_SPACING_MS apart, collecting repli=
es in the
+ * gaps=2E The first round probes every resolved target, a later=
 one only those
+ * still unanswered=2E */
+static void
+probe_send_round(s=
truct probe_run *run, struct probe_target *targets, struct probe_result *re=
sults,
+                 int n, bool first_round)
+{
+    run->round_start =
=3D run->n_sends;
+
+    for (int i =3D 0; i < n; i++)
+    {
+        cons=
t bool skip =3D first_round ? (targets[i]=2Edestlen =3D=3D 0)
+            =
                          : (!targets[i]=2Esent || results[i]=2Eresponded);=

+        if (skip)
+        {
+            continue;
+        }
+        i=
f (probe_sent_this_round(run, &targets[i]=2Edest))
+        {
+            =
/* another entry resolved to the same address and was probed just
+        =
     * now; this entry shares that probe and its reply */
+            targ=
ets[i]=2Esent =3D true;
+            continue;
+        }
+
+        const =
int af =3D probe_af_index(targets[i]=2Edest=2Eaddr=2Esa=2Esa_family);
+    =
    socket_descriptor_t sd =3D run->sd[af];
+        if (sd =3D=3D SOCKET_U=
NDEFINED)
+        {
+            continue; /* family not probed, see probe=
_sockets_open() */
+        }
+#ifdef TARGET_ANDROID
+        /* Keep the p=
robe out of an active tunnel, as the connection socket is=2E
+         * pr=
otect_fd_nonlocal() declines a local peer, so only a non-local one
+       =
  * actually protects the socket and may latch the flag=2E */
+        if (=
!run->fd_protected[af] && !addr_local(&targets[i]=2Edest=2Eaddr=2Esa))
+   =
     {
+            protect_fd_nonlocal(sd, &targets[i]=2Edest=2Eaddr=2Esa)=
;
+            run->fd_protected[af] =3D true;
+        }
+#endif
+        =
if (!probe_send_to(run, sd, &targets[i]=2Edest, targets[i]=2Edestlen))
+   =
     {
+            msg(D_LOW, "server-probe: probe send failed");
+       =
     continue;
+        }
+        targets[i]=2Esent =3D true;
+
+        /=
* Spread the sends, collecting whatever answers in the gap=2E */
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
probe_receive_until(run, &gap_end, targets, results, n, probe_count_sent(ta=
rgets, n));
+    }
+}
+
+/* Run the probe phase: a first round to every tar=
get, then listening until the
+ * cut-off, resending to whoever is still si=
lent up to PROBE_RETRIES times=2E */
+static int
+probe_collect(struct prob=
e_run *run, struct probe_target *targets, struct probe_result *results,
+  =
            int n, const struct signal_info *sig)
+{
+    probe_send_round(=
run, targets, results, n, true);
+
+    /* Every entry we probed owes us an=
 answer=2E A resend does not add to that:
+     * it asks the same entry ag=
ain=2E */
+    const int want =3D probe_count_sent(targets, n);
+    if (wa=
nt =3D=3D 0)
+    {
+        return 0;
+    }
+
+    for (int round =3D 0;;=
 round++)
+    {
+        /* Listen until the cut-off, which moves out if t=
he first reply arrives
+         * while we are waiting, so recompute it af=
ter every return=2E */
+        while (true)
+        {
+            struct=
 timeval deadline, tnow;
+            probe_cutoff(run, &deadline);
+      =
      openvpn_gettimeofday(&tnow, NULL);
+            if (!probe_tv_before(=
&tnow, &deadline))
+            {
+                break;
+            }
+ =
           if (probe_receive_until(run, &deadline, targets, results, n, wan=
t)
+                || sig->signal_received)
+            {
+              =
  return want; /* all answered, or we are being told to stop */
+          =
  }
+        }
+
+        struct timeval tnow;
+        openvpn_gettimeofda=
y(&tnow, NULL);
+        if (round >=3D PROBE_RETRIES || !probe_tv_before(&=
tnow, &run->window_end))
+        {
+            return want;
+        }
+ =
       probe_send_round(run, targets, results, n, false);
+    }
+}
+
+/* P=
ermute the connection list so entries appear in ranked order=2E */
+static =
void
+probe_apply_order(struct connection_list *l, const struct probe_resul=
t *ranked,
+                  struct gc_arena *gc)
+{
+    struct connectio=
n_entry **reordered =3D gc_malloc(sizeof(*reordered) * l->len, false, gc);
=
+    for (int i =3D 0; i < l->len; i++)
+    {
+        reordered[i] =3D l-=
>array[ranked[i]=2Eindex];
+    }
+    memcpy(l->array, reordered, sizeof(*=
l->array) * l->len);
+}
+
+void
+client_probe_and_order_remotes(struct cont=
ext *c)
+{
+    /* Probe only once, before the first connection attempt=2E =
*/
+    if (!c->options=2Eserver_probe || !c->first_time)
+    {
+        r=
eturn;
+    }
+
+    struct connection_list *l =3D c->options=2Econnection_=
list;
+    if (!l || l->len <=3D 1)
+    {
+        return; /* nothing to c=
hoose between */
+    }
+
+    struct gc_arena gc =3D gc_new();
+
+    /* A=
 single random session id is the sender session id of all our probes */
+  =
  struct session_id client_sid;
+    session_id_random(&client_sid);
+
+   =
 /* The probe sockets are set up like the connection socket of the first
+ =
    * remote we can probe, whose socket the winner adopts; probing cannot s=
erve
+     * remotes that bind differently=2E */
+    const struct connecti=
on_entry *tmpl =3D NULL;
+    for (int i =3D 0; i < l->len; i++)
+    {
+  =
      const struct connection_entry *ce =3D l->array[i];
+        if (!prob=
e_eligible(ce))
+        {
+            continue;
+        }
+        if (!=
tmpl)
+        {
+            tmpl =3D ce;
+            continue;
+        =
}
+        if (!probe_same_bind(tmpl, ce, &c->options))
+        {
+       =
     msg(D_LOW,
+                "server-probe: %s:%s binds differently fro=
m %s:%s;"
+                " not probing, using configured order",
+       =
         ce->remote, ce->remote_port, tmpl->remote, tmpl->remote_port);
+  =
          gc_free(&gc);
+            return;
+        }
+    }
+    if (!tm=
pl)
+    {
+        msg(D_LOW, "server-probe: no remote can be probed; usin=
g configured order");
+        gc_free(&gc);
+        return;
+    }
+
+   =
 struct probe_run run =3D { =2Esd =3D { SOCKET_UNDEFINED, SOCKET_UNDEFINED =
} };
+    struct probe_target *targets =3D gc_malloc(sizeof(*targets) * l->=
len, true, &gc);
+    struct probe_result *results =3D gc_malloc(sizeof(*re=
sults) * l->len, true, &gc);
+
+    /* Every probe carries the same session=
 id and timestamp; each transmission
+     * gets a request_id of its own, =
counting up from a random base so that a
+     * reply cannot be forged wit=
hout having seen the request=2E */
+    run=2Eclient_sid =3D &client_sid;
+=
    if (!rand_bytes((uint8_t *)&run=2Eid_base, sizeof(run=2Eid_base)))
+   =
 {
+        msg(D_LOW, "server-probe: no randomness available; using config=
ured order");
+        gc_free(&gc);
+        return;
+    }
+    run=2Ereq=
 =3D (struct probe_request){
+        =2Etimestamp =3D (uint64_t)now,
+    =
    =2Eflags =3D 0,
+    };
+
+    msg(D_LOW, "server-probe: probing %d rem=
ote(s), at most %d ms", l->len, PROBE_WINDOW_MS);
+
+    /* Resolve every r=
emote first, so only the address families actually in use
+     * get a pro=
be socket=2E */
+    bool need_af[PROBE_AF_COUNT] =3D { false, false };
+  =
  for (int i =3D 0; i < l->len; i++)
+    {
+        results[i]=2Eindex =3D=
 i;
+        results[i]=2Eresponded =3D false;
+
+        const struct conn=
ection_entry *ce =3D l->array[i];
+        if (!probe_eligible(ce))
+      =
  {
+            if (ce->remote)
+            {
+                msg(D_LOW,=
 "server-probe: %s:%s: skipping (not a direct UDP remote)", ce->remote,
+  =
                  ce->remote_port);
+            }
+            continue;
+=
        }
+
+        /* ce->af honours a udp4/udp6 remote, as the connectio=
n does */
+        struct addrinfo *ai =3D NULL;
+        int status =3D op=
envpn_getaddrinfo(GETADDR_RESOLVE | GETADDR_TRY_ONCE | GETADDR_DATAGRAM,
+ =
                                        ce->remote, ce->remote_port, 0, NUL=
L, ce->af, &ai);
+        if (status !=3D 0 || !ai)
+        {
+           =
 msg(D_LOW, "server-probe: %s:%s: could not resolve", ce->remote, ce->remot=
e_port);
+            continue;
+        }
+
+        /* Store the first re=
solved address natively (no IPv4-mapping); it is
+         * later probed o=
n its family's socket=2E */
+        memcpy(&targets[i]=2Edest, ai->ai_addr=
, ai->ai_addrlen);
+        targets[i]=2Edestlen =3D (socklen_t)ai->ai_addr=
len;
+        need_af[probe_af_index(ai->ai_family)] =3D true;
+        fre=
eaddrinfo(ai);
+    }
+
+    struct addrinfo *bind_local =3D probe_bind_add=
rinfo(tmpl, &c->options);
+    if (probe_sockets_open(&run, need_af, bind_l=
ocal, tmpl, &c->options) =3D=3D 0)
+    {
+        msg(D_LOW, "server-probe=
: nothing to probe; using configured order");
+        if (bind_local)
+   =
     {
+            freeaddrinfo(bind_local);
+        }
+        gc_free(&=
gc);
+        return;
+    }
+
+    /* Each round probes an address once=2E=
 */
+    run=2Emax_sends =3D l->len * (1 + PROBE_RETRIES);
+    run=2Esends=
 =3D gc_malloc(sizeof(*run=2Esends) * run=2Emax_sends, true, &gc);
+    str=
uct timeval start;
+    openvpn_gettimeofday(&start, NULL);
+    probe_tv_a=
dd_ms(&run=2Ewindow_end, &start, PROBE_WINDOW_MS);
+
+    const bool timer_=
raised =3D probe_timer_resolution_begin();
+    const int sent_count =3D pr=
obe_collect(&run, targets, results, l->len, c->sig);
+    probe_timer_resol=
ution_end(timer_raised);
+
+    probe_sockets_close(&run);
+    if (bind_lo=
cal)
+    {
+        freeaddrinfo(bind_local);
+    }
+
+    /* Log each re=
mote's outcome while results[i] still maps to array[i]=2E */
+    int respo=
nded =3D 0;
+    for (int i =3D 0; i < l->len; i++)
+    {
+        const s=
truct connection_entry *ce =3D l->array[i];
+        if (results[i]=2Erespo=
nded)
+        {
+            responded++;
+            msg(D_LOW, "server-=
probe: %s:%s answered (priority %d, weight %d)", ce->remote,
+             =
   ce->remote_port, results[i]=2Ereply=2Epriority, results[i]=2Ereply=2Ewei=
ght);
+        }
+        else if (targets[i]=2Esent)
+        {
+         =
   msg(D_LOW, "server-probe: %s:%s did not answer", ce->remote, ce->remote_=
port);
+        }
+    }
+
+    /* Rank best-first and reorder the connecti=
on list accordingly=2E */
+    probe_rank_results(results, l->len, c->optio=
ns=2Eserver_probe_latency_margin, get_random);
+    probe_apply_order(l, re=
sults, &gc);
+
+    msg(D_LOW, "server-probe: connecting in this order:");
=
+    for (int i =3D 0; i < l->len; i++)
+    {
+        msg(D_LOW, "server-=
probe:   %d=2E %s:%s", i + 1, l->array[i]->remote,
+            l->array[i]=
->remote_port);
+    }
+
+    msg(M_INFO, "server-probe: %d of %d probed re=
mote(s) answered; connecting best-first",
+        responded, sent_count);
=
+
+    gc_free(&gc);
+}
diff --git a/src/openvpn/probe_client=2Eh b/src/ope=
nvpn/probe_client=2Eh
new file mode 100644
index 0000000=2E=2E293dae1
--- /=
dev/null
+++ b/src/openvpn/probe_client=2Eh
@@ -0,0 +1,44 @@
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
ht (C) 2002-2026 OpenVPN Inc <sales@openvpn=2Enet>
+ *
+ *  This program is=
 free software; you can redistribute it and/or modify
+ *  it under the ter=
ms of the GNU General Public License version 2
+ *  as published by the Fre=
e Software Foundation=2E
+ *
+ *  This program is distributed in the hope t=
hat it will be useful,
+ *  but WITHOUT ANY WARRANTY; without even the impl=
ied warranty of
+ *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE=2E=
  See the
+ *  GNU General Public License for more details=2E
+ *
+ *  You =
should have received a copy of the GNU General Public License along
+ *  wi=
th this program; if not, see <https://www=2Egnu=2Eorg/licenses/>=2E
+ */
+
=
+/**
+ * @file
+ * Client-side server-probe phase: before connecting, optio=
nally probe the
+ * configured remotes with a P_CONTROL_V2 probe request an=
d order them
+ * best-first, so the connection loop tries the most suitable=
 server first=2E
+ */
+
+#ifndef PROBE_CLIENT_H
+#define PROBE_CLIENT_H
+
+=
struct context;
+
+/**
+ * Probe all configured remotes and reorder the con=
nection list best-first=2E
+ *
+ * Does nothing unless --server-probe is en=
abled=2E On any failure (or if no
+ * server answers), the configured remot=
e order is left unchanged and the
+ * normal connection sequence proceeds=
=2E
+ */
+void client_probe_and_order_remotes(struct context *c);
+
+#endif=
 /* PROBE_CLIENT_H */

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

Gerrit-PatchSet: 32
Gerrit-Owner: Lev Stipakov <lstipakov@gmail=2Ecom>
Ger=
rit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Ra=
lf Lici <ralf@mandelbit=2Ecom>
Gerrit-CC: openvpn-devel <openvpn-devel@list=
s=2Esourceforge=2Enet>
Gerrit-Attention: Ralf Lici <ralf@mandelbit=2Ecom>
G=
errit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>

--/4kq0nVOGFo=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Ralf Lici=2E </p>
<p>Lev Stipakov <stro=
ng>uploaded patch set #32</strong> to this change=2E</p><p><a href=3D"https=
://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747?usp=3Demail">View Change</a></p>=
<pre class=3D"blocks" style=3D"font-family: monospace,monospace; white-spac=
e: pre-wrap;">probe: Add --server-probe to order client remotes by probe<br=
><br>With --server-probe [max-latency-diff], before connecting a client sen=
ds<br>a probe request to all configured UDP remotes, collects the probe<br>=
replies, and reorders the connection list so the best-responding server<br>=
is tried first=2E The option is off by default; its optional argument<br>ov=
errides the margin the server advertises=2E<br><br>The probe phase is self-=
contained in probe_client=2Ec behind a single call<br>from init=2Ec (before=
 next_connection_entry())=2E It uses one UDP socket per<br>address family i=
n use, set up and bound like the connection socket it<br>may later become (=
--local, --lport, --bind-dev, --mark)=2E A reply must<br>echo the request_i=
d of a probe sent to its source address, and is matched<br>to its remote by=
 that address; request_ids count up from a random base,<br>so a spoofed rep=
ly cannot guess one=2E An address several entries resolve<br>to is probed o=
nce per round and its reply credited to each of them=2E<br>Remotes resolve =
with their own udp4/udp6 family=2E<br><br>Probes go out 5 ms apart rather t=
han as one burst, and replies are<br>collected in the gaps=2E We stop liste=
ning 50 ms after whichever came<br>last, the final probe sent or the first =
reply received: a first reply<br>says the servers are answering, so the res=
t get that long to be<br>comparable, while with no reply at all we give up =
soon after the last<br>send instead of waiting out the window=2E One second=
 caps the whole phase<br>however that falls=2E Unanswered probes are resent=
 once within it to ride<br>out packet loss; every transmission, a resend in=
cluded, carries a<br>request_id of its own=2E<br><br>Both of those interval=
s are shorter than the ~15=2E6 ms tick Windows<br>schedules on by default, =
which would round every wait up to that tick<br>and make the spacing and th=
e cut-off fiction: measured over ten remotes,<br>the phase took 406-454 ms =
instead of the 219 ms the intervals describe=2E<br>So the run asks for a 1 =
ms timer resolution and gives it back when it is<br>done -- it is a power c=
ost while raised, and the run is over in well<br>under a second=2E Elsewher=
e select() already waits in microseconds=2E<br><br>The first remote that ca=
n be probed provides the socket settings;<br>probing is declined when anoth=
er probed remote binds differently, since<br>one socket set cannot represen=
t both=2E Remotes behind a SOCKS proxy are<br>not probed, and an address fa=
mily whose socket cannot be created is<br>skipped rather than fatal=2E When=
 both families are bound, the IPv6 probe<br>socket is v6-only so the two do=
 not collide on the port=2E<br><br>Round-trip time is not measured yet, so =
every responder sits in the<br>candidate band and max-latency-diff has no e=
ffect; that follows=2E For now<br>the probe is also sent unwrapped, so it o=
nly works against a server<br>without tls-auth/tls-crypt (wrapping is a fol=
low-up), and probing runs<br>once, before the first connection=2E<br><br>Ch=
ange-Id: I5a7e9e13b9f9548b7ff717daae2b4a9cde3c06f2<br>Signed-off-by: Lev St=
ipakov &lt;lev@openvpn=2Enet&gt;<br>---<br>M CMakeLists=2Etxt<br>M doc/man-=
sections/client-options=2Erst<br>M src/openvpn/Makefile=2Eam<br>M src/openv=
pn/init=2Ec<br>M src/openvpn/options=2Ec<br>M src/openvpn/options=2Eh<br>A =
src/openvpn/probe_client=2Ec<br>A src/openvpn/probe_client=2Eh<br>8 files c=
hanged, 967 insertions(+), 1 deletion(-)<br><br></pre><pre class=3D"blocks"=
 style=3D"font-family: monospace,monospace; white-space: pre-wrap;">git pul=
l ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/47/1747/32</pre><=
pre style=3D"font-family: monospace,monospace; white-space: pre-wrap;"><spa=
n>diff --git a/CMakeLists=2Etxt b/CMakeLists=2Etxt</span><br><span>index d9=
a0369=2E=2Ec72ac6c 100644</span><br><span>--- a/CMakeLists=2Etxt</span><br>=
<span>+++ b/CMakeLists=2Etxt</span><br><span>@@ -350,7 +350,8 @@</span><br>=
<span>         if (WIN32)</span><br><span>             target_link_librarie=
s(${target} PUBLIC</span><br><span>                 ws2_32=2Elib crypt32=2E=
lib fwpuclnt=2Elib iphlpapi=2Elib</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-                wininet=2Elib setupapi=2Elib rpcrt4=2Elib wtsap=
i32=2Elib ncrypt=2Elib bcrypt=2Elib)</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+                wininet=2Elib setupapi=2Elib rpcrt4=2Elib =
wtsapi32=2Elib ncrypt=2Elib bcrypt=2Elib</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+                winmm=2Elib)</span><br><span>         =
endif ()</span><br><span> </span><br><span>     endif ()</span><br><span>@@=
 -573,6 +574,8 @@</span><br><span>     src/openvpn/pool=2Eh</span><br><span=
>     src/openvpn/probe=2Ec</span><br><span>     src/openvpn/probe=2Eh</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    src/openvpn/probe_cl=
ient=2Ec</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    src/ope=
nvpn/probe_client=2Eh</span><br><span>     src/openvpn/proto=2Ec</span><br>=
<span>     src/openvpn/proto=2Eh</span><br><span>     src/openvpn/proxy=2Ec=
</span><br><span>diff --git a/doc/man-sections/client-options=2Erst b/doc/m=
an-sections/client-options=2Erst</span><br><span>index 16309f9=2E=2E2232160=
 100644</span><br><span>--- a/doc/man-sections/client-options=2Erst</span><=
br><span>+++ b/doc/man-sections/client-options=2Erst</span><br><span>@@ -60=
1,6 +601,49 @@</span><br><span>   seconds for a response before trying the =
next server=2E The default value</span><br><span>   is :code:`120`=2E This =
timeout includes proxy and TCP connect timeouts=2E</span><br><span> </span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+--server-probe args</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+  Before the first connect=
ion attempt, probe all configured UDP remotes</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+  out-of-band and reorder the connection list bas=
ed on the replies=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  Valid syntaxes::=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+     server-probe</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+     server-probe max-latency-diff</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+  A small probe message is sent to the first=
 resolved address of every UDP</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+  remote, and each answering server replies with its advertised =
priority</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  and weigh=
t=2E Remotes are then reordered following DNS SRV (RFC 2782)</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+  semantics: servers that answered=
 are tried before those that did not,</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+  grouped by priority (lowest first); within a priority g=
roup, servers are</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
picked by weighted-random selection=2E Round-trip time is not yet measured,=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  so ``max-latency-=
diff`` has no effect for now=2E</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  The p=
robe is currently sent without control-channel wrapping, so it only</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+  works against a server co=
nfigured without ``--tls-auth``,</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+  ``--tls-crypt`` or ``--tls-crypt-v2``=2E</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+  Only UDP remotes are probed, and only when there are at =
least two</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  remotes;=
 remotes reached through a SOCKS proxy are not probed=2E The</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+  probes are sent from one socket =
per address family, set up like the</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+  connection socket of the first remote that can be probed;=
 all probed</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  remote=
s must therefore share its local bind settings (``--local``,</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+  ``--lport``, ``--bind``), otherw=
ise probing is skipped and the</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+  configured order is used=2E Remotes that answered are tried fi=
rst, in the</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  order =
described above; all other remotes, including TCP ones, follow in</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+  their configured order=2E P=
robing runs once per process, before the first</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+  connection attempt; a reconnect or a SIGUSR1 r=
estart does not probe again=2E</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  Probin=
g delays the first connection attempt by the time needed to</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+  resolve each remote plus, in the =
usual case, a few tens of milliseconds:</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+  the probes go out 5 ms apart and replies are collecte=
d until 50 ms after</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
  whichever came last, the final probe sent or the first reply received=2E<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+  A run never takes =
more than one second=2E A server answers only a few</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+  probes per period whose timestamp is fa=
r from its own clock, so a client</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+  whose clock is badly wrong may get no replies and then keep=
s the</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  configured o=
rder=2E Ordering by probe replaces any order that</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+  ``--remote-random`` produced=2E See ``--ser=
ver-probe-reply`` for the</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+  server side=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+</span><br><span> --static-challenge args</span><br><span>   Enable stat=
ic challenge/response protocol</span><br><span> </span><br><span>diff --git=
 a/src/openvpn/Makefile=2Eam b/src/openvpn/Makefile=2Eam</span><br><span>in=
dex 4c8edea=2E=2E1477e11 100644</span><br><span>--- a/src/openvpn/Makefile=
=2Eam</span><br><span>+++ b/src/openvpn/Makefile=2Eam</span><br><span>@@ -1=
22,6 +122,7 @@</span><br><span> 	plugin=2Ec plugin=2Eh \</span><br><span> 	=
pool=2Ec pool=2Eh \</span><br><span> 	probe=2Ec probe=2Eh \</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+	probe_client=2Ec probe_client=2Eh =
\</span><br><span> 	proto=2Ec proto=2Eh \</span><br><span> 	proxy=2Ec proxy=
=2Eh \</span><br><span> 	ps=2Ec ps=2Eh \</span><br><span>diff --git a/src/o=
penvpn/init=2Ec b/src/openvpn/init=2Ec</span><br><span>index 49fcaf6=2E=2Ef=
19c14c 100644</span><br><span>--- a/src/openvpn/init=2Ec</span><br><span>++=
+ b/src/openvpn/init=2Ec</span><br><span>@@ -47,6 +47,7 @@</span><br><span>=
 #include &quot;ssl_ncp=2Eh&quot;</span><br><span> #include &quot;tls_crypt=
=2Eh&quot;</span><br><span> #include &quot;forward=2Eh&quot;</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+#include &quot;probe_client=2Eh&qu=
ot;</span><br><span> #include &quot;auth_token=2Eh&quot;</span><br><span> #=
include &quot;mss=2Eh&quot;</span><br><span> #include &quot;mudp=2Eh&quot;<=
/span><br><span>@@ -4392,6 +4393,10 @@</span><br><span>         }</span><br=
><span>     }</span><br><span> </span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    /* Probe configured remotes and reorder them best-first (--=
server-probe);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
* no-op otherwise=2E Must run before next_connection_entry() picks a remote=
=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    client_pr=
obe_and_order_remotes(c);</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+</span><br><span>     /* Resets all values to the initial values from=
 the config where needed */</span><br><span>     pre_connect_restore(&amp;c=
-&gt;options, &amp;c-&gt;c2=2Egc);</span><br><span> </span><br><span>diff -=
-git a/src/openvpn/options=2Ec b/src/openvpn/options=2Ec</span><br><span>in=
dex f3abd59=2E=2Eda8d13e 100644</span><br><span>--- a/src/openvpn/options=
=2Ec</span><br><span>+++ b/src/openvpn/options=2Ec</span><br><span>@@ -159,=
6 +159,9 @@</span><br><span>     &quot;                      udp6, tcp6-ser=
ver, tcp6-client\n&quot;</span><br><span>     &quot;--proto-force p : only =
consider protocol p in list of connection profiles=2E\n&quot;</span><br><sp=
an>     &quot;                  p =3D udp or tcp\n&quot;</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    &quot;--server-probe [n] : For cli=
ent, probe all UDP remotes before connecting and\n&quot;</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    &quot;                  try them b=
est-first; n overrides the latency margin (ms)\n&quot;</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    &quot;                  the server a=
dvertises=2E\n&quot;</span><br><span>     &quot;--connect-retry n [m] : For=
 client, number of seconds to wait between\n&quot;</span><br><span>     &qu=
ot;                  connection retries (default=3D%d)=2E On repeated retri=
es\n&quot;</span><br><span>     &quot;                  the wait time is ex=
ponentially increased to a maximum of m\n&quot;</span><br><span>@@ -813,6 +=
816,11 @@</span><br><span>     o-&gt;topology =3D TOP_UNDEF;</span><br><spa=
n>     o-&gt;ce=2Eproto =3D PROTO_UDP;</span><br><span>     o-&gt;ce=2Eaf =
=3D AF_UNSPEC;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* The client latenc=
y margin is -1 =3D &quot;not set&quot;: the client&#39;s value is</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+     * authoritative when giv=
en, otherwise each server&#39;s advertised margin (or</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+     * the built-in default) applies=2E *=
/</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    o-&gt;server_p=
robe_latency_margin =3D -1;</span><br><span>     o-&gt;ce=2Ebind_ipv6_only =
=3D false;</span><br><span>     o-&gt;ce=2Econnect_retry_seconds =3D 1;</sp=
an><br><span>     o-&gt;ce=2Econnect_retry_seconds_max =3D 300;</span><br><=
span>@@ -4935,6 +4943,21 @@</span><br><span>         VERIFY_PERMISSION(OPT_=
P_GENERAL);</span><br><span>         options-&gt;mtu_test =3D true;</span><=
br><span>     }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
else if (streq(p[0], &quot;server-probe&quot;) &amp;&amp; !p[2])</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+        VERIFY_PERMISSION(OPT_P_GENERAL);</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+        options-&gt;se=
rver_probe =3D true;</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+        if (p[1])</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
       {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+           =
 int margin =3D positive_atoi(p[1], msglevel);</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+            if (margin &gt; 0xffff)</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+            {</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+                msg(msglevel, &quot;--=
server-probe: max-latency-diff must be 0 to 65535 ms&quot;);</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+                goto err;</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+            }</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+            options-&gt;server_pro=
be_latency_margin =3D margin;</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+        }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    }</span><br><span>     else if (streq(p[0], &quot;nice&quot;) &amp;&amp=
; p[1] &amp;&amp; !p[2])</span><br><span>     {</span><br><span>         VE=
RIFY_PERMISSION(OPT_P_NICE);</span><br><span>diff --git a/src/openvpn/optio=
ns=2Eh b/src/openvpn/options=2Eh</span><br><span>index 0112c5f=2E=2E18a7d7d=
 100644</span><br><span>--- a/src/openvpn/options=2Eh</span><br><span>+++ b=
/src/openvpn/options=2Eh</span><br><span>@@ -341,6 +341,11 @@</span><br><sp=
an> </span><br><span>     bool mtu_test;</span><br><span> </span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    bool server_probe; /* client: pr=
obe remotes (--server-probe) and connect best-first */</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    /* client: default candidate-band ma=
rgin in ms (--server-probe [max-latency-diff]):</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+     * servers within this RTT of the fastest a=
re treated as equally fast */</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    int server_probe_latency_margin;</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+</span><br><span>     bool mlock;</span><br><spa=
n> </span><br><span>     int keepalive_ping; /* a proxy for ping/ping-resta=
rt */</span><br><span>diff --git a/src/openvpn/probe_client=2Ec b/src/openv=
pn/probe_client=2Ec</span><br><span>new file mode 100644</span><br><span>in=
dex 0000000=2E=2E19752eb</span><br><span>--- /dev/null</span><br><span>+++ =
b/src/openvpn/probe_client=2Ec</span><br><span>@@ -0,0 +1,842 @@</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+/*</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+ *  OpenVPN -- An application to securely tunne=
l IP networks</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *    =
         over a single TCP/UDP port, with support for SSL/TLS-based</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+ *             session auth=
entication and key exchange,</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+ *             packet encryption, packet authentication, and</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+ *             packet com=
pression=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  Copyright (C) 2002-20=
26 OpenVPN Inc &lt;sales@openvpn=2Enet&gt;</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+ *</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+ *  This program is free software; you can redistribute it and/or mod=
ify</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  it under the=
 terms of the GNU General Public License version 2</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+ *  as published by the Free Software Founda=
tion=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+ *  This program is distribut=
ed in the hope that it will be useful,</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+ *  but WITHOUT ANY WARRANTY; without even the implied w=
arranty of</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  MERCH=
ANTABILITY or FITNESS FOR A PARTICULAR PURPOSE=2E  See the</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+ *  GNU General Public License for m=
ore details=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  You should have re=
ceived a copy of the GNU General Public License along</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+ *  with this program; if not, see &lt;ht=
tps://www=2Egnu=2Eorg/licenses/&gt;=2E</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+ */</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#ifdef HAVE_CONF=
IG_H</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#include &quot;=
config=2Eh&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#en=
dif</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+#include &quot;syshead=2Eh&quot;</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+#ifdef _WIN32</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+#include &lt;mmsystem=2Eh&gt; /* timeBeginPerio=
d() */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#endif</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+#include &quot;probe_client=2Eh&quot;</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+#include &quot;openvpn=2Eh&=
quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#include &quot=
;probe=2Eh&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#in=
clude &quot;ssl_pkt=2Eh&quot;</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+#include &quot;session_id=2Eh&quot;</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+#include &quot;socket=2Eh&quot;</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+#include &quot;socket_util=2Eh&quot;<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+#include &quot;resol=
ve=2Eh&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#includ=
e &quot;otime=2Eh&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+#include &quot;fdmisc=2Eh&quot;</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+#include &quot;crypto=2Eh&quot;</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+#include &quot;error=2Eh&quot;</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+#include &quot;memdbg=2Eh&quot;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+/* Ceiling on the whole probe phase, however the cut-off bel=
ow falls=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#defi=
ne PROBE_WINDOW_MS 1000</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* Gap between =
two consecutive probe transmissions=2E Probes go out spread rather</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+ * than back to back, so a l=
ong remote list does not arrive at the first hop as</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+ * one burst=2E The gap is not idle: repl=
ies are collected during it=2E */</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+#define PROBE_SPACING_MS 5</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+/* How long we keep listening after whichever came last, the final probe =
sent or</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * the first=
 reply received=2E The first reply tells us that servers are</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+ * answering, so the rest get that=
 long to be comparable; with none we stop soon</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+ * after the last send instead of waiting out th=
e window=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#defi=
ne PROBE_CUTOFF_MS 50</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* Number of time=
s an unanswered probe is resent within the window, to ride out</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+ * UDP packet loss=2E With this =
set to 1, each remote is probed up to 2 times,</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+ * which removes the single-packet-loss false ne=
gative; further retries give</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+ * sharply diminishing returns for a low-stakes selection=2E */</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+#define PROBE_RETRIES =
1</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+/* The probe uses one socket per addr=
ess family, each set up and bound like the</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+ * connection socket, so every remote is probed on a=
 socket of its own family and</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+ * the winning remote&#39;s socket can be reused as its connectio=
n socket, presenting</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+ * the same source IP+port the server bound its handshake cookie to=2E */<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+#define PROBE_AF_V4 =
   0</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#define PROBE_A=
F_V6    1</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#define PR=
OBE_AF_COUNT 2</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+/* [opcode | key_id] [cl=
ient session id] [probe request TLV] */</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+#define PROBE_PACKET_LEN (1 + SID_SIZE + CTRL_MSG_TLV_H=
EADER_LEN + PROBE_REQUEST_LEN)</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* Where=
 the client probed one connection entry=2E */</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+struct probe_target</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    struct openvpn_sockaddr dest;</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    socklen_t destlen;</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    bool sent;</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+};</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* One probe req=
uest transmission=2E Its request_id is a per-run random base plus</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+ * its index in the list of t=
ransmissions, so a reply&#39;s request_id leads</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+ * straight to it=2E */</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+struct probe_send</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    struct openvpn_sockaddr dest;</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+};</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+struct=
 probe_run</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    socket_descriptor_t sd[=
PROBE_AF_COUNT]; /* SOCKET_UNDEFINED if that AF is unavailable */</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    /* Every probe sent, in o=
rder; a probe&#39;s request_id is id_base plus its</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+     * index=2E An address several entries r=
esolve to is probed once per round,</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+     * and its reply is credited to each of them=2E */</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct probe_send *s=
ends;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    int n_send=
s;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    int max_sends=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    int round_star=
t;  /* first transmission of the current round */</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    uint64_t id_base; /* random, so request_i=
ds cannot be guessed */</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    /* What each probe is built from; only the request_id differs=2E */=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct session_=
id *client_sid;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
struct probe_request req;</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    uint8_t packet[PROBE_PACKET_LEN];  /* the probe being sent */</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct timeval last=
_send;          /* when the most recent probe went out */</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    struct timeval first_reply;      =
  /* arrival of the first reply, or cleared */</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    struct timeval window_end;         /* ceilin=
g for the whole run */</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+#ifdef TARGET_ANDROID</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    bool fd_protected[PROBE_AF_COUNT]; /* VPNService protect(), once p=
er socket */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#endif<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+};</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+/* Windows schedules on a ~15=2E6 ms tick by default, so=
 a wait of 5 or 50 ms</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+ * returns after ~15=2E6 ms and both the spacing and the cut-off below wo=
uld be</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * fiction=2E=
 Ask for 1 ms for the probe run and give it back afterwards: the</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+ * resolution costs power whil=
e it is raised, and a run is over in well under a</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+ * second=2E Elsewhere select() already waits=
 in microseconds, so there is nothing</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+ * to ask for=2E</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+ *</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *=
 @return whether the resolution was raised, to be passed back to</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+ *         probe_timer_resolut=
ion_end()</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ */</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+static bool</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+probe_timer_resolution_begin(void)=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+#ifdef _WIN32</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    return timeBeginPeriod(1) =3D=3D TIME=
RR_NOERROR;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#else</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    return false;</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+static void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+probe_t=
imer_resolution_end(bool raised)</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#ifde=
f _WIN32</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (rai=
sed)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+        timeEndPeriod(1);</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+#else</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    (void)raised;</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+#endif</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+/* dest =3D base + ms=2E Not=
 tv_add(), which adds two timevals and would need the</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+ * millisecond value built into one first=
=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static void</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+probe_tv_add_ms(struc=
t timeval *dest, const struct timeval *base, long ms)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    dest-&gt;tv_sec =3D base-&gt;tv_sec + ms / 1000;</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    dest-&gt;tv_usec =3D b=
ase-&gt;tv_usec + (ms % 1000) * 1000;</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    if (dest-&gt;tv_usec &gt;=3D 1000000)</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+        dest-&gt;tv_sec +=3D 1;</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+        dest-&gt;tv_usec -=3D 1000000=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+/* Is a strictly before b? */</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+static bool</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+probe_tv_before(const struct timeval *a, const struct timeval *b)</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    return (a-&gt;tv_sec !=3D b-&gt;tv_=
sec) ? (a-&gt;tv_sec &lt; b-&gt;tv_sec) : (a-&gt;tv_usec &lt; b-&gt;tv_usec=
);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+/* af is an int (not sa_family_t) so callers can pass =
addrinfo::ai_family</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
 * directly without a narrowing conversion (-Werror=3Dconversion)=2E */</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+static int</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+probe_af_index(int af)</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    return (af =3D=3D AF_INET6) ? PROBE_AF_V6 :=
 PROBE_AF_V4;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+/* Build a plaintext probe request packet=
 with the given request_id:</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+ *   [opcode | key_id=3D0] [client session id] [probe request TLV]<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * That is what tls_=
wrap_control_v2_standalone() builds on the server, minus the</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+ * tls-auth/tls-crypt wrapping, wh=
ich is a follow-up; until then the probe only</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+ * works against a server with no control-channel=
 wrapping=2E The result points</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+ * into run-&gt;packet: send it before building the next=2E */</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+static bool</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+probe_build(struct probe_run =
*run, uint64_t request_id, struct buffer *probe)</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    run-&gt;req=2Erequest_id =3D request_id;</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    buf_set_write(probe, run-&gt;packet=
, sizeof(run-&gt;packet));</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    uint8_t header =3D (uint8_t)(P_CONTROL_V2 &lt;&lt; P_OPCODE_SHIF=
T);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    return buf_w=
rite_u8(probe, header) &amp;&amp; session_id_write(run-&gt;client_sid, prob=
e)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+           &amp;&=
amp; probe_request_write(probe, &amp;run-&gt;req);</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* Was=
 addr already probed in the current round? */</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+static bool</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+probe_sent_this_round(const struct probe_run *run, const =
struct openvpn_sockaddr *addr)</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    for=
 (int i =3D run-&gt;round_start; i &lt; run-&gt;n_sends; i++)</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+        if (addr_port_match(&amp;run-&gt;sends[=
i]=2Edest, addr))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
      {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            =
return true;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
 }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    return false;</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+/* Send a probe with the next request_id to dest; false if it did not =
go out=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static =
bool</span><br><span style=3D"color: hsl(120, 100%, 40%);">+probe_send_to(s=
truct probe_run *run, socket_descriptor_t sd, const struct openvpn_sockaddr=
 *dest,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            =
  socklen_t destlen)</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    ASSERT(run-&g=
t;n_sends &lt; run-&gt;max_sends);</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    struct buffer probe;</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    if (!probe_build(run, run-&gt;id_base + (uint64_t)r=
un-&gt;n_sends, &amp;probe)</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+        || sendto(sd, (const char *)BPTR(&amp;probe), (int)BLEN(&am=
p;probe), 0,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
           (const struct sockaddr *)dest, destlen)</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+               &lt; 0)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+        return false;</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    run-&gt;sends[run-&gt;n_sends++]=2Edest =3D *dest;</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    openvpn_gettimeofday(&amp;ru=
n-&gt;last_send, NULL);</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    return true;</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+/* The local address and port ce&#39=
;s connection socket binds: its first --local,</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+ * with --lport taking precedence in client mode=
, as link_socket_init_phase1()</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+ * picks them for socket 0=2E */</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+static void</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+probe_bind_target(const struct connection_entry *ce, const =
struct options *o, const char **host,</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+                  const char **port)</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    *host =3D NULL;</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    *port =3D ce-&gt;local_port;</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    if (ce-&gt;local_list &amp;&amp; ce-&gt;l=
ocal_list-&gt;len)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        *host =
=3D ce-&gt;local_list-&gt;array[0]-&gt;local;</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+        *port =3D ce-&gt;local_list-&gt;array[0]-=
&gt;port;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (o-&gt;mode =3D=
=3D MODE_POINT_TO_POINT &amp;&amp; ce-&gt;local_port_defined)</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+        *port =3D ce-&gt;local_port;</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* Equ=
al strings, or both absent=2E */</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+static bool</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+str_equal_or_both_null(const char *a, const char *b)</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    return (!a &amp;&amp; !b) || (a &amp;&amp; b &amp;&=
amp; strcmp(a, b) =3D=3D 0);</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+/* Can this entry be probed =
at all? Only a direct UDP remote can answer and</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+ * hand its socket to the connection=2E */</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+static bool</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+probe_eligible(const struct conn=
ection_entry *ce)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* CE_DISABLED e=
ntries are skipped by next_connection_entry(), so probing</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+     * them would rank a remote we ar=
e never going to use=2E */</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    return ce-&gt;remote &amp;&amp; proto_is_udp(ce-&gt;proto) &amp;=
&amp; !ce-&gt;socks_proxy_server</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+           &amp;&amp; !(ce-&gt;flags &amp; CE_DISABLED);</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+/* Do a and b bind their connection socket the same way (--b=
ind/--nobind,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * --l=
ocal, --lport, --bind ipv6only)? One probe socket set serves all probed</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+ * remotes, so each mus=
t agree with the first of them, whose socket is adopted=2E */</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+static bool</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+probe_same_bind(const struct connection_e=
ntry *a, const struct connection_entry *b,</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+                const struct options *o)</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    if (a-&gt;bind_local !=3D b-&gt;bind_local)</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+        return false;</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    if (!a-&gt;bind_local)</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+        return true;</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    const char *host_a, *port_a, *host_b, *port_b;</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    probe_bind_target(a, o, &amp;hos=
t_a, &amp;port_a);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   probe_bind_target(b, o, &amp;host_b, &amp;port_b);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    return a-&gt;bind_ipv6_only =3D=3D b-=
&gt;bind_ipv6_only &amp;&amp; str_equal_or_both_null(host_a, host_b)</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+           &amp;&amp; str_=
equal_or_both_null(port_a, port_b);</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* Resolve the local =
bind address of ce&#39;s connection socket; NULL with --nobind=2E</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+ * Fatal on failure, like the=
 link socket=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+s=
tatic struct addrinfo *</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+probe_bind_addrinfo(const struct connection_entry *ce, const struct opt=
ions *o)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    if (!ce-&gt;bind_local)</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+        return NULL;</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    const char *host, *port;</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    probe_bind_target(ce, o, &amp;host,=
 &amp;port);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    struct addrinfo *ai =
=3D NULL;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    const =
unsigned int flags =3D GETADDR_RESOLVE | GETADDR_WARN_ON_SIGNAL | GETADDR_F=
ATAL</span><br><span style=3D"color: hsl(120, 100%, 40%);">+               =
                | GETADDR_PASSIVE | GETADDR_DATAGRAM;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    openvpn_getaddrinfo(flags, host, port=
, 0, NULL, AF_UNSPEC, &amp;ai); /* fatal on failure */</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    return ai;</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* Does=
 the address list hold an entry of family af? */</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+static bool</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+addrinfo_has_family(const struct addrinfo *ai, int af)=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    for (; ai; ai =3D ai-&gt;ai_next)=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+        if (ai-&gt;ai_family =3D=
=3D af)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        {</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+            return tru=
e;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    return false;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* =
Open the probe socket of each address family in use, set up and bound exact=
ly</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * as the connect=
ion socket (create_socket_udp_configured()), so the winner&#39;s</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+ * socket can become that conn=
ection socket unchanged=2E A family with no --local</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+ * address to bind is left SOCKET_UNDEFIN=
ED and its remotes are not probed, as the</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+ * connection could not reach them either=2E Returns =
the number of sockets opened=2E */</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+static int</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+probe_sockets_open(struct probe_run *run, const bool need[PROBE_AF_CO=
UNT],</span><br><span style=3D"color: hsl(120, 100%, 40%);">+              =
     struct addrinfo *bind_local, const struct connection_entry *ce,</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+                   const s=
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
or: hsl(120, 100%, 40%);">+        if (bind_local &amp;&amp; !addrinfo_has_=
family(bind_local, families[i]))</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+        {</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+            msg(D_LOW, &quot;server-probe: no %s address to bind, not pr=
obing %s remotes&quot;,</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+                addr_family_name(families[i]), addr_family_name(familie=
s[i]));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            =
continue;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        }<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+        /* Both prob=
e sockets bind the same port, and a dual-stack IPv6 wildcard</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+         * collides with the IPv4 =
one; the connection socket never has this</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+         * problem as it binds one family only=2E */<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+        const bool v=
6only =3D ce-&gt;bind_ipv6_only</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+                            || (bind_local &amp;&amp; families[=
i] =3D=3D AF_INET6</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
                               &amp;&amp; run-&gt;sd[PROBE_AF_V4] !=3D SOCK=
ET_UNDEFINED);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
   run-&gt;sd[i] =3D create_socket_udp_configured((sa_family_t)families[i],=
 o-&gt;sockflags, &amp;sbs,</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+                                                  o-&gt;mark, o-&gt=
;bind_dev, bind_local, v6only, true);</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+        if (run-&gt;sd[i] =3D=3D SOCKET_UNDEFINED)</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+            msg(D_LOW, &quot;server-=
probe: no usable %s socket, not probing %s remotes&quot;,</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+                addr_family_name(fami=
lies[i]), addr_family_name(families[i]));</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+            continue;</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+        }</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+        opened++;</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  return opened;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+static void</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+probe_sockets_close(struct probe_run *run)</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    for (int i =3D 0; i &lt; PROBE_AF_COU=
NT; i++)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+        if (run-&gt;sd[i]=
 !=3D SOCKET_UNDEFINED)</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+        {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
      openvpn_close_socket(run-&gt;sd[i]);</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+            run-&gt;sd[i] =3D SOCKET_UNDEFINED;</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* Find th=
e next entry, from index start on, that was probed at from and has not</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+ * answered yet=2E Sever=
al entries can resolve to the same address, so a reply is</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+ * credited to each of them: call aga=
in with the returned index + 1 until it</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+ * returns -1=2E */</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+static int</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+probe_next_target_at(const struct openvpn_sockaddr *from, const =
struct probe_target *targets,</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+                     const struct probe_result *results, int n, i=
nt start)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    for (int i =3D start; i =
&lt; n; i++)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+        if (targets[i=
]=2Esent &amp;&amp; !results[i]=2Eresponded &amp;&amp; addr_port_match(from=
, &amp;targets[i]=2Edest))</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+        {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
         return i;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
       }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    return -1;</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+/* Parse one received datagram as a probe reply and, if valid and m=
atching one</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * of th=
e probes we sent, record the reply in results=2E */</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+static void</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+probe_handle_reply(struct probe_run *run, const u=
int8_t *data, int len,</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+                   const struct openvpn_sockaddr *from, const struct pro=
be_target *targets,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
                   struct probe_result *results, int n)</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    /* Need at least the opcode byte and the session id=
=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (len &=
lt; 1 + (int)SID_SIZE || (data[0] &gt;&gt; P_OPCODE_SHIFT) !=3D P_CONTROL_V=
2)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+        return;</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    struct buffer buf;</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    buf_set_read(&amp;buf, data, (size_t)len);</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    buf_advance(&amp;buf, 1 + SID_SIZE=
); /* skip opcode + server session id */</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    struct probe_reply reply;</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    if (!probe_reply_find(&amp;buf, &amp;reply))</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+        return;</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* The=
 reply must echo the request_id of a probe sent to the address it came</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+     * from; with a rand=
om id_base that also rejects spoofed replies=2E */</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    const uint64_t index =3D reply=2Erequest=
_id - run-&gt;id_base;</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    if (index &gt;=3D (uint64_t)run-&gt;n_sends || !addr_port_match(from=
, &amp;run-&gt;sends[index]=2Edest))</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+        return;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    /* Credit the reply to every s=
till-unanswered remote probed at its source</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+     * address: several entries can resolve to the =
same address, and each takes</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+     * the first reply for it=2E */</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    int i =3D probe_next_target_at(from, targets, =
results, n, 0);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
while (i &gt;=3D 0)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        result=
s[i]=2Eresponded =3D true;</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+        results[i]=2Ereply =3D reply;</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+        i =3D probe_next_target_at(from, targets, results, n, i + 1);=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    if (!tv_defined(&amp;run-&gt;first_reply))</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+        openvpn_gettimeofday(&amp;run-&=
gt;first_reply, NULL);</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+/* Count how many of the probes we sent have bee=
n answered so far=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+static int</span><br><span style=3D"color: hsl(120, 100%, 40%);">+probe=
_count_answered(const struct probe_target *targets, const struct probe_resu=
lt *results, int n)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    int answered =
=3D 0;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    for (int =
i =3D 0; i &lt; n; i++)</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        an=
swered +=3D (targets[i]=2Esent &amp;&amp; results[i]=2Eresponded) ? 1 : 0;<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    return answered;</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+/* Receive replies until deadline, recording each that matches a probe=
 we sent=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * Retur=
ns true once all of the want probes have been answered=2E */</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+static bool</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+probe_receive_until(struct probe_run *run=
, const struct timeval *deadline,</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+                    const struct probe_target *targets, struc=
t probe_result *results, int n,</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+                    int want)</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    while (true)</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        struc=
t timeval tnow, timeout;</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+        openvpn_gettimeofday(&amp;tnow, NULL);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        if (!probe_tv_before(&amp;tnow, d=
eadline))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        {<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+            return f=
alse; /* deadline reached */</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+        }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
       tv_delta(&amp;timeout, &amp;tnow, deadline);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+        fd_set readfds;</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+        FD_ZERO(&amp;readfds);</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+        socket_descriptor_t maxsd =3D 0;</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+        for (int i =3D 0=
; i &lt; PROBE_AF_COUNT; i++)</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+        {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
            if (run-&gt;sd[i] !=3D SOCKET_UNDEFINED)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+            {</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+                openvpn_fd_set(run-&gt;sd[i], &=
amp;readfds);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
          if (run-&gt;sd[i] &gt; maxsd)</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+                {</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+                    maxsd =3D run-&gt;sd[i];</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+                }</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+            }</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+        if (openvpn_select(maxsd + 1, &amp;readfds=
, NULL, NULL, &amp;timeout) &lt;=3D 0)</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+        {</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+            return false; /* deadline reached, or error */</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+        for (int i =3D 0; i &lt; PROBE_AF_COUNT; i++)</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+            if (run-&gt;sd[i] =
=3D=3D SOCKET_UNDEFINED || !FD_ISSET(run-&gt;sd[i], &amp;readfds))</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+            {</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+                continue;</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+            }</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+            uint8_t data[256];</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+            struct open=
vpn_sockaddr from;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
           socklen_t fromlen =3D sizeof(from);</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+            int len =3D (int)recvfrom(run-&gt;sd=
[i], (char *)data, (int)sizeof(data), 0,</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+                                    (struct sockaddr *=
)&amp;from, &amp;fromlen);</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+            if (len &gt; 0)</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+            {</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+                probe_handle_reply(run, data, len, &amp;from, targ=
ets, results, n);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
          }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        if (probe_=
count_answered(targets, results, n) &gt;=3D want)</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+            return true; /* every probe we sent has bee=
n answered */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
  }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+/* When we stop listening: PROBE_CUTOFF_MS after whichever came las=
t, the final</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * prob=
e we sent or the first reply we received, and never past the window=2E The<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * first reply moves=
 the cut-off out while we are still listening, which is why</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+ * this is recomputed rather than f=
ixed once=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+stat=
ic void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+probe_cutoff=
(const struct probe_run *run, struct timeval *deadline)</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    const struct timeval *anchor =3D &amp;run-&gt;last_se=
nd;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (tv_defin=
ed(&amp;run-&gt;first_reply) &amp;&amp; probe_tv_before(anchor, &amp;run-&g=
t;first_reply))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        anchor =3D=
 &amp;run-&gt;first_reply;</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    pro=
be_tv_add_ms(deadline, anchor, PROBE_CUTOFF_MS);</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    if (probe_tv_before(&amp;run-&gt;window_en=
d, deadline))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+        *deadline =
=3D run-&gt;window_end;</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+/* How many entries we have probed, and so how =
many answers we are waiting for=2E</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+ * Entries that resolved to the same address share one probe=
 and are all counted,</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+ * because one reply answers all of them=2E */</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+static int</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+probe_count_sent(const struct probe_target *targets, in=
t n)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    int sent =3D 0;</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    for (int i =3D 0; i &lt; n; i=
++)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+        sent +=3D targets[i]=
=2Esent ? 1 : 0;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    return sent;<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+/* Send one round of probes, PROBE_SPACING_MS apart, coll=
ecting replies in the</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+ * gaps=2E The first round probes every resolved target, a later one only=
 those</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * still unan=
swered=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static =
void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+probe_send_roun=
d(struct probe_run *run, struct probe_target *targets, struct probe_result =
*results,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+          =
       int n, bool first_round)</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    ru=
n-&gt;round_start =3D run-&gt;n_sends;</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    for (int i =3D 0; i &lt; n; i++)</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+        const bool skip =3D first_round ? (targets[i]=2Edestlen =3D=3D 0=
)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+                  =
                    : (!targets[i]=2Esent || results[i]=2Eresponded);</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+        if (skip)</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+            continue;</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+        if (probe_sent_this_round(run, &amp;t=
argets[i]=2Edest))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
       {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+           =
 /* another entry resolved to the same address and was probed just</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+             * now; this ent=
ry shares that probe and its reply */</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+            targets[i]=2Esent =3D true;</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+            continue;</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+        const int af =3D probe_af_index(targets[i]=2Edest=2Eaddr=
=2Esa=2Esa_family);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
        socket_descriptor_t sd =3D run-&gt;sd[af];</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+        if (sd =3D=3D SOCKET_UNDEFINED)</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+            continue; /* family no=
t probed, see probe_sockets_open() */</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+        }</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+#ifdef TARGET_ANDROID</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+        /* Keep the probe out of an active tunnel, as the connect=
ion socket is=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
      * protect_fd_nonlocal() declines a local peer, so only a non-local on=
e</span><br><span style=3D"color: hsl(120, 100%, 40%);">+         * actuall=
y protects the socket and may latch the flag=2E */</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+        if (!run-&gt;fd_protected[af] &amp;&=
amp; !addr_local(&amp;targets[i]=2Edest=2Eaddr=2Esa))</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+            protect_fd_nonlocal(sd, &amp;targets[i]=
=2Edest=2Eaddr=2Esa);</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+            run-&gt;fd_protected[af] =3D true;</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+#endif</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+        if (!probe_send_to(run, sd, &amp;targets[i]=2Edest, targets[i=
]=2Edestlen))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
  {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            msg(=
D_LOW, &quot;server-probe: probe send failed&quot;);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+            continue;</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+        targets[i]=2Esent =3D true;</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+        /* Spread the sends, collecting whatever ans=
wers in the gap=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+        struct timeval gap_end;</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+        probe_tv_add_ms(&amp;gap_end, &amp;run-&gt;last_send,=
 PROBE_SPACING_MS);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
        if (probe_tv_before(&amp;run-&gt;window_end, &amp;gap_end))</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+            gap_end =3D run-&gt;windo=
w_end;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+        probe_receive_u=
ntil(run, &amp;gap_end, targets, results, n, probe_count_sent(targets, n));=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+/* Run the probe phase: a first round to every target, then listening =
until the</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * cut-off=
, resending to whoever is still silent up to PROBE_RETRIES times=2E */</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+static int</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+probe_collect(struct probe_run *r=
un, struct probe_target *targets, struct probe_result *results,</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+              int n, const stru=
ct signal_info *sig)</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    probe_send_ro=
und(run, targets, results, n, true);</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  /* Every entry we probed owes us an answer=2E A resend does not add to th=
at:</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     * it asks t=
he same entry again=2E */</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    const int want =3D probe_count_sent(targets, n);</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    if (want =3D=3D 0)</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+        return 0;</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    for=
 (int round =3D 0;; round++)</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
   /* Listen until the cut-off, which moves out if the first reply arrives<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+         * while we =
are waiting, so recompute it after every return=2E */</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        while (true)</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+            struct timeval deadline, tnow;</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+            probe_cutoff(ru=
n, &amp;deadline);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
           openvpn_gettimeofday(&amp;tnow, NULL);</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+            if (!probe_tv_before(&amp;tnow, &=
amp;deadline))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
       {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+           =
     break;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            if=
 (probe_receive_until(run, &amp;deadline, targets, results, n, want)</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+                || sig-&gt=
;signal_received)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
          {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
        return want; /* all answered, or we are being told to stop */</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+            }</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+        struct timeval tnow;</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+        openvpn_gettimeofday(&amp;tnow, NULL);</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+        if (round &gt;=
=3D PROBE_RETRIES || !probe_tv_before(&amp;tnow, &amp;run-&gt;window_end))<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+        {</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+            return want;</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+        probe_send_round(run, targe=
ts, results, n, false);</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+/* Permute the connection list so entries appea=
r in ranked order=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+static void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+prob=
e_apply_order(struct connection_list *l, const struct probe_result *ranked,=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+                  s=
truct gc_arena *gc)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct connect=
ion_entry **reordered =3D gc_malloc(sizeof(*reordered) * l-&gt;len, false, =
gc);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    for (int i =
=3D 0; i &lt; l-&gt;len; i++)</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
    reordered[i] =3D l-&gt;array[ranked[i]=2Eindex];</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    memcpy(l-&gt;array, reordered, sizeof(*l-&gt;array)=
 * l-&gt;len);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+void</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+client_probe_and_order_remotes(struct context *c)</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    /* Probe only once, before the first con=
nection attempt=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    if (!c-&gt;options=2Eserver_probe || !c-&gt;first_time)</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+        return;</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struc=
t connection_list *l =3D c-&gt;options=2Econnection_list;</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    if (!l || l-&gt;len &lt;=3D 1)</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+        return; /* nothing to choose=
 between */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    struct gc_arena gc =3D gc_new();</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    /* A single random session id is the =
sender session id of all our probes */</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    struct session_id client_sid;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    session_id_random(&amp;client_sid);</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    /* The probe sockets are set up like=
 the connection socket of the first</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+     * remote we can probe, whose socket the winner adopts;=
 probing cannot serve</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+     * remotes that bind differently=2E */</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    const struct connection_entry *tmpl =3D NULL;<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    for (int i =3D 0=
; i &lt; l-&gt;len; i++)</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        c=
onst struct connection_entry *ce =3D l-&gt;array[i];</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        if (!probe_eligible(ce))</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+            continue;</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+        if (!tmpl)</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+            tmpl =3D ce;</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+            continue;</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+        if (!probe_same_bind(tmpl, ce, &amp;c-&gt;options))<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+        {</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+            msg(D_LOW,</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+                &quot;serve=
r-probe: %s:%s binds differently from %s:%s;&quot;</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+                &quot; not probing, using co=
nfigured order&quot;,</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+                ce-&gt;remote, ce-&gt;remote_port, tmpl-&gt;remote, tmpl-=
&gt;remote_port);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
          gc_free(&amp;gc);</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+            return;</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+        }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (!tmpl)</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+        msg(D_LOW, &quot;server-pro=
be: no remote can be probed; using configured order&quot;);</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+        gc_free(&amp;gc);</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+        return;</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    struct probe_run run =3D { =2Esd =3D { SOCKET_UNDEFINED, SOCKE=
T_UNDEFINED } };</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 struct probe_target *targets =3D gc_malloc(sizeof(*targets) * l-&gt;len, t=
rue, &amp;gc);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    s=
truct probe_result *results =3D gc_malloc(sizeof(*results) * l-&gt;len, tru=
e, &amp;gc);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    /* Every probe carries=
 the same session id and timestamp; each transmission</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+     * gets a request_id of its own, coun=
ting up from a random base so that a</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+     * reply cannot be forged without having seen the requ=
est=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    run=2E=
client_sid =3D &amp;client_sid;</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    if (!rand_bytes((uint8_t *)&amp;run=2Eid_base, sizeof(run=
=2Eid_base)))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+        msg(D_LOW, &=
quot;server-probe: no randomness available; using configured order&quot;);<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+        gc_free(&amp=
;gc);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        return=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    run=2Ereq =3D (struct probe_=
request){</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
=2Etimestamp =3D (uint64_t)now,</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+        =2Eflags =3D 0,</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    };</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    msg(D_LOW, &=
quot;server-probe: probing %d remote(s), at most %d ms&quot;, l-&gt;len, PR=
OBE_WINDOW_MS);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* Resolve every re=
mote first, so only the address families actually in use</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+     * get a probe socket=2E */</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    bool need_af[PROBE_AF_=
COUNT] =3D { false, false };</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    for (int i =3D 0; i &lt; l-&gt;len; i++)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+        results[i]=2Eindex =3D i;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        results[i]=2Eresponded =3D false;=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+        const struct connection_entry =
*ce =3D l-&gt;array[i];</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+        if (!probe_eligible(ce))</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+        {</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+            if (ce-&gt;remote)</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+            {</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+                msg(D_LOW, &quot;server-probe: %s:%s: skipping =
(not a direct UDP remote)&quot;, ce-&gt;remote,</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+                    ce-&gt;remote_port);</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+            }</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+            continue;</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+        /* ce-&gt;af honours a udp4/udp6 remote, as the con=
nection does */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
    struct addrinfo *ai =3D NULL;</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+        int status =3D openvpn_getaddrinfo(GETADDR_RESOLVE | =
GETADDR_TRY_ONCE | GETADDR_DATAGRAM,</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+                                         ce-&gt;remote, ce=
-&gt;remote_port, 0, NULL, ce-&gt;af, &amp;ai);</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+        if (status !=3D 0 || !ai)</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+            msg(D_LOW, &quot;server-probe=
: %s:%s: could not resolve&quot;, ce-&gt;remote, ce-&gt;remote_port);</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+            continue;</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+        /* Store the first resolved address natively=
 (no IPv4-mapping); it is</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+         * later probed on its family&#39;s socket=2E */</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+        memcpy(&amp;targets[i]=
=2Edest, ai-&gt;ai_addr, ai-&gt;ai_addrlen);</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+        targets[i]=2Edestlen =3D (socklen_t)ai-&gt=
;ai_addrlen;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
 need_af[probe_af_index(ai-&gt;ai_family)] =3D true;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        freeaddrinfo(ai);</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    struct addrinfo *bind_local =3D probe_bind_addrinfo(tmpl, &amp;c=
-&gt;options);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    i=
f (probe_sockets_open(&amp;run, need_af, bind_local, tmpl, &amp;c-&gt;optio=
ns) =3D=3D 0)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+        msg(D_LOW, &=
quot;server-probe: nothing to probe; using configured order&quot;);</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+        if (bind_local)</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+            freeaddrinfo(bind_loc=
al);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+        gc_free(&amp;gc);=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        return;</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    /* Each round probes an address once=2E */</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    run=2Emax_sends =3D l-&gt=
;len * (1 + PROBE_RETRIES);</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    run=2Esends =3D gc_malloc(sizeof(*run=2Esends) * run=2Emax_send=
s, true, &amp;gc);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   struct timeval start;</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    openvpn_gettimeofday(&amp;start, NULL);</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    probe_tv_add_ms(&amp;run=2Ewindow_end, &am=
p;start, PROBE_WINDOW_MS);</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    const bo=
ol timer_raised =3D probe_timer_resolution_begin();</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    const int sent_count =3D probe_collec=
t(&amp;run, targets, results, l-&gt;len, c-&gt;sig);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    probe_timer_resolution_end(timer_rais=
ed);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    probe_sockets_close(&amp;run);=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (bind_local)=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+        freeaddrinfo(bind_local);=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    /* Log each remote&#39;s outcome while results[i=
] still maps to array[i]=2E */</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    int responded =3D 0;</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    for (int i =3D 0; i &lt; l-&gt;len; i++)</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+        const struct connection_entry *ce =3D l-=
&gt;array[i];</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
  if (results[i]=2Eresponded)</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+        {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
            responded++;</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+            msg(D_LOW, &quot;server-probe: %s:%s answered (priority %d=
, weight %d)&quot;, ce-&gt;remote,</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+                ce-&gt;remote_port, results[i]=2Ereply=2Epri=
ority, results[i]=2Ereply=2Eweight);</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+        }</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+        else if (targets[i]=2Esent)</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+        {</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+            msg(D_LOW, &quot;server-probe: %s:%s did not answe=
r&quot;, ce-&gt;remote, ce-&gt;remote_port);</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* Rank best-f=
irst and reorder the connection list accordingly=2E */</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    probe_rank_results(results, l-&gt;le=
n, c-&gt;options=2Eserver_probe_latency_margin, get_random);</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    probe_apply_order(l, results, =
&amp;gc);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    msg(D_LOW, &quot;server-p=
robe: connecting in this order:&quot;);</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    for (int i =3D 0; i &lt; l-&gt;len; i++)</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+        msg(D_LOW, &quot;server-probe:   %d=
=2E %s:%s&quot;, i + 1, l-&gt;array[i]-&gt;remote,</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+            l-&gt;array[i]-&gt;remote_port);=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    msg(M_INFO, &quot;server-probe: %d of %d probed =
remote(s) answered; connecting best-first&quot;,</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+        responded, sent_count);</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    gc_free(&amp;gc);</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+}</span><br><span>diff --git a/src/openvpn/probe_cl=
ient=2Eh b/src/openvpn/probe_client=2Eh</span><br><span>new file mode 10064=
4</span><br><span>index 0000000=2E=2E293dae1</span><br><span>--- /dev/null<=
/span><br><span>+++ b/src/openvpn/probe_client=2Eh</span><br><span>@@ -0,0 =
+1,44 @@</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/*</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+ *  OpenVPN -- An applicatio=
n to securely tunnel IP networks</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+ *             over a single TCP/UDP port, with support for SS=
L/TLS-based</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *      =
       session authentication and key exchange,</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+ *             packet encryption, packet authen=
tication, and</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *    =
         packet compression=2E</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+ *</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  Co=
pyright (C) 2002-2026 OpenVPN Inc &lt;sales@openvpn=2Enet&gt;</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+ *  This program is free software; you can redistr=
ibute it and/or modify</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+ *  it under the terms of the GNU General Public License version 2</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  as published by the F=
ree Software Foundation=2E</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+ *</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  This p=
rogram is distributed in the hope that it will be useful,</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+ *  but WITHOUT ANY WARRANTY; without=
 even the implied warranty of</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+ *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE=2E  See t=
he</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  GNU General P=
ublic License for more details=2E</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+ *</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * =
 You should have received a copy of the GNU General Public License along</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  with this program;=
 if not, see &lt;https://www=2Egnu=2Eorg/licenses/&gt;=2E</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+ */</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+/**</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * @file</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+ * Client-side server-pr=
obe phase: before connecting, optionally probe the</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+ * configured remotes with a P_CONTROL_V2 pr=
obe request and order them</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+ * best-first, so the connection loop tries the most suitable server=
 first=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ */</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+#ifndef PROBE_CLIENT_H</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+#define PROBE_CLIENT_H</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+struct context;</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/**</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * Probe all configur=
ed remotes and reorder the connection list best-first=2E</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+ * Does nothing unless --server-probe is enabled=2E On =
any failure (or if no</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+ * server answers), the configured remote order is left unchanged and the=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * normal connectio=
n sequence proceeds=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+ */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+void client_p=
robe_and_order_remotes(struct context *c);</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+#endif /* PROBE_CLIENT_H */</span><br></pre><p>To view, visit <a href=
=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747?usp=3Demail">change 174=
7</a>=2E To unsubscribe, or for help writing mail filters, visit <a href=3D=
"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><d=
iv itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope i=
temprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itempr=
op=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747?usp=3Dem=
ail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<div s=
tyle=3D"display:none"> Gerrit-MessageType: newpatchset </div>
<div style=3D=
"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:none">=
 Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id=
: I5a7e9e13b9f9548b7ff717daae2b4a9cde3c06f2 </div>
<div style=3D"display:no=
ne"> Gerrit-Change-Number: 1747 </div>
<div style=3D"display:none"> Gerrit-=
PatchSet: 32 </div>
<div style=3D"display:none"> Gerrit-Owner: Lev Stipakov=
 &lt;lstipakov@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-R=
eviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=
=3D"display:none"> Gerrit-Reviewer: Ralf Lici &lt;ralf@mandelbit=2Ecom&gt; =
</div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-de=
vel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerri=
t-Attention: Ralf Lici &lt;ralf@mandelbit=2Ecom&gt; </div>
<div style=3D"di=
splay:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&=
gt; </div>

</body></html>
--/4kq0nVOGFo=--


--===============7233726012465003180==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============7233726012465003180==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============7233726012465003180==--

