Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 625A2606A31A
	for <openvpn-devel@archiver.kernel.org>; Wed, 23 Dec 2026 09:22:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=dZoAbtZe;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=O991Tjb0;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=GkhY5zQN;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=Mc9Q6XK3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Umc2K22KXzLKvqxiQx9pSshNfH/CJNOjDcoWNzhsEwo=; b=dZoAbtZeUa3cwModITEQXx56G+
	Xe2u/WvXJgTUHkiPsg9wSGWDF7Kl1zHnDKDlZtsOlAm+Fkwe1OlgDh/RQ7WQ+o+ofsm6DPQ3KZGN4
	AD6Wi8wrR8Mm83M0zkdm/iC1XcaGN9nIJsEG4loDBdEfulfi1/rREM0sjKDxPmKpNBAw=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xgIYW-000000003mY-1TpE;
	Wed, 23 Dec 2026 09:22:44 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xgIYS-000000003lk-0f7v
 for openvpn-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 09:22:40 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=MclEixm5zpjdaS8dP3YGIN0VpL9D340/vbvaJboJ+1s=; b=O991Tjb00ZLnWcXEe5E4JN+ZhM
 asAC0D+xTowq8ipsCFkdvIAymq+9tU2ohn1r50h7GvOZjuwcPwMV+Z3HhqoG5oo2fC/BHrcNrbq9+
 ZiTZgLf2w1Rishu8hXSf++5u203ZSU0nGZmzM+aLW0hoBYqVkZvUbLhRdq/4vpmvgJEs=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=MclEixm5zpjdaS8dP3YGIN0VpL9D340/vbvaJboJ+1s=; b=GkhY5zQN+5CPEc9pCqd8+Z0v+Y
 BuPEK7+Sb3FJi/i5gGmmBrCkZKkBW6L8g/Q9GwpZTZVZ29v8YHCiJ+/qoIMMDWfDkmUSL3qE1fbSZ
 DmfokHzOThagBNS9R0sOrhlFON9KrLT9l6SS6dsP+h608lcl8zIchUOg9odIGhv7iD4o=;
Received: from mail-wm1-f44.google.com ([209.85.128.44])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xgIYO-000000005YZ-48mu for openvpn-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 09:22:40 +0000
Received: by mail-wm1-f44.google.com with SMTP id
 5b1f17b1804b1-4bd97590eb2so13221805e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 23 Dec 2026 01:22:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798017750; x=1798622550; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=MclEixm5zpjdaS8dP3YGIN0VpL9D340/vbvaJboJ+1s=;
 b=Mc9Q6XK3laEkz2Z6i4qusHUc2kyTl+gSX+FwJRZwwhkPXnqzYklUCVzwhyDHyRIM7Z
 8EAFVfM0S3XKoJE1Z8OL5EXP/SdaArMPmCVSeVC0IXdYYVNacej4NlTILBLW7puHUJt4
 5xT/mZEX+7L/H/Kr6s2gNeJRLsvgEiva9JMd+nHslNi8ENqILtiCEcRLXRPO0P2jk/Cg
 BImtUv27SytgXn8k5Qaf/+7DJH1LBAX1bycXo1Sllvow+a/nQwejw6EL1DwPAyX+EsSo
 TW4uFwBUaX3P+vZc6x3jmR86Vo2PBb8NjViPelYVaBsxB4e4x5acrTG0ghNk3hN6CWWW
 U5sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798017750; x=1798622550;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=MclEixm5zpjdaS8dP3YGIN0VpL9D340/vbvaJboJ+1s=;
 b=I5dhZJl8t4vbc2dKphECwgxImu4DqZZQZZLeJ5ltb9+Ks7iCnOdDthgIZFbJEvwe94
 tP+BlpgU4kKAhuLOWRp8ooPrueHvaydtn5jE7yf/J4YyDRPQ8HtJvYjCYSGxP2Xe8Mpi
 8nkKUnZQYpySnnPEoDq1PEotPH7iEX+JOGZZvuWcyo4oyFwaUZXHl6AbeKpY6LczsCRH
 j9MwYoW7PEzNaxslacqYaIajnu/7jaShNRxgTEfnqZqweNhwZNfbAFa0XlO2Ykp57iWI
 v7ORxs2WVK6BbBh8lyMbfDAazXpWasHYYHe/LdX0hEMCtQRDPt8YkAwZ5avoxotwnra6
 34Kg==
X-Gm-Message-State: AB4q+uEdDk+FDrVr444lNFuCwH6qmQmRqPFzFhCnTNlN4Rx3H94GhSX3
 JznAZOMLlKLGQkV7u08ale5b9vM0c+yk2LTlc9bYH/5wi9UP3qwzFFzi7+Uz6fu9TxoHyWvKg2Z
 +hoIuHqcT5wruPWBkRoKvoReZc1yfKq5IMchg60IDQWzaZ3SliIgyhAHioyCpoMOt9QDM
X-Gm-Gg: AZFdTZcCxjc9nQi4vzLk8fLhBwi0N8PGHGlU94vLiZfaYSWDSAhgCpeJvNKEiZQeKjY
 bqY3IQz5qK0z9DiPileDWgfBMCQ8e5puByLzFZJrtwn0F0l8FIJkhlTULPnGZvIyWxfjvnKF9x7
 ewbJk5pXiP9VZGpoqGL0d3ZfeZBmdRFIXPO3IWKU5thg4EvRQc/X1aA8ljUjFAi2U4ZU8beotNz
 2u7zY0XIrX+Sr21M3ilQrmLHHBxDZIx9xnbgG9xy6Y7/wMCYAM5VnExS6L3LeVYZ0OJ2auYx/DU
 ayrCD/VxFAXhOXBtUjMTaRl+xyD5G28H8b6bfsqJzDtRH0NmE7A5X4Ml+pkO9M4WxlaNeFnJbtX
 xK62c66Xiux068osJ5PAY/mfRo/ikeDY6/CmaqbSctlj1ex5+xQ+sccILHbMF5q+zial45VixUR
 qRZVyhFfSmRcSM7eFvg5ayqlQeZBMad7/rpPpqu3PI+IjiHfwluF1SvxDYZ4e5M7/S8S7k8Pw4D
 GBxkMQlFJjaNDnZCtHWwa2txgMkz1xYxZuKm35FQL+2pHtzj/VEmqSiNDZzAEVDYtETsP3OwlgR
 955JZrUPH5jKkqZAjg4cVO2duKZ3N4miuTnDx27S6bwBvHmd667EDaIr3H2iyqH/ztgyAPrldwu
 VDvx9kGisZzdwV/YAGpw8pkbbT1FT2TulyOMoa6apQr2t3pdHhHWCb5+WYas0HrEG4RTqWGwZ4e
 vFJ0uJcQOs8agE0ljluM2aUa1UWf1/jmgV2kqN5CY=
X-Received: by 2002:a05:600c:4049:b0:4bd:d10f:ff0b with SMTP id
 5b1f17b1804b1-4bdd1100130mr57636915e9.32.1798017750010; 
 Wed, 23 Dec 2026 01:22:30 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4efe6eb15bbsm19582223f8f.42.2026.12.23.01.22.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 01:22:29 -0800 (PST)
X-Google-Original-From: "Lev Stipakov (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 23 Dec 2026 09:22:26 +0000
To: Ralf Lici <ralf@mandelbit.com>, Steffan Karger <steffan@karger.me>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 37
X-Gerrit-Change-Id: I375a41749060b7d006647bc27002c55436c8a8bb
X-Gerrit-Change-Number: 1748
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/1748?usp=email>
X-Gerrit-Commit: 8e3ec8529de897c34e53cbda81b40242c47cf8ec
In-Reply-To: <gerrit.1782719911000.I375a41749060b7d006647bc27002c55436c8a8bb@gerrit.openvpn.net>
References: <gerrit.1782719911000.I375a41749060b7d006647bc27002c55436c8a8bb@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzgyNzE5OTExMDAwLkkzNzVhNDE3NDkwNjBiN2QwMDY2NDdiYzI3MDAyYzU1NDM2YzhhOGJiQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <ce516fc6ac21bf74faa2fc1df27b81d06a801973-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xgIYO-000000005YZ-48mu
Subject: [Openvpn-devel] [M] Change in openvpn[master]: probe: Measure probe
 RTT and add max-latency-diff to --server-probe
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
Content-Type: multipart/mixed; boundary="===============3908482483265008197=="
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,
	SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3908482483265008197==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="bMooRpGTHXE="; charset=UTF-8

--bMooRpGTHXE=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Lev Stipakov, Ralf Lici=
, Steffan Karger=2E

Hello Arne Schwabe, Ralf Lici, Steffan Karger, 

I'd l=
ike you to reexamine a change=2E Please visit

    https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/1748?usp=3Demail

to look at the new patch set (#37)=2E
=

The following approvals got outdated and were removed:
Code-Review-1 by St=
effan Karger


Change subject: probe: Measure probe RTT and add max-latency=
-diff to --server-probe
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E

probe: Measure probe RTT and add max-latency-diff to --server-pr=
obe

Measure each reply's round-trip time from its probe's send and pass it=

to the ranking: within a priority group, servers within the latency
margin=
 of the fastest compete on weight, slower ones follow by RTT=2E

The margin=
 is the new optional --server-probe argument (0 to 65535 ms),
else the one =
advertised by the fastest server of the group=2E RTT and the
advertised mar=
gin are logged at verb 4=2E

All probe timing uses a monotonic clock now: t=
he wall clock may jump, and
gettimeofday() in MSVC builds advances in steps=
 of 10 to 16 ms=2E

Change-Id: I375a41749060b7d006647bc27002c55436c8a8bb
Si=
gned-off-by: Lev Stipakov <lev@openvpn=2Enet>
---
M doc/man-sections/client=
-options=2Erst
M src/openvpn/options=2Ec
M src/openvpn/options=2Eh
M src/op=
envpn/probe_client=2Ec
4 files changed, 78 insertions(+), 66 deletions(-)

=

  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/48/1748=
/37

diff --git a/doc/man-sections/client-options=2Erst b/doc/man-sections/=
client-options=2Erst
index dd4b283=2E=2E44fbb07 100644
--- a/doc/man-sectio=
ns/client-options=2Erst
+++ b/doc/man-sections/client-options=2Erst
@@ -601=
,15 +601,19 @@
   seconds for a response before trying the next server=2E T=
he default value
   is :code:`120`=2E This timeout includes proxy and TCP c=
onnect timeouts=2E
 
---server-probe
+--server-probe [max-latency-diff]
   =
Before the first connection attempt, probe the configured UDP remotes
   ou=
t-of-band and reorder the connection list based on the replies=2E
 
   A sm=
all probe message is sent to the first resolved address of each UDP
-  remo=
te, and each answering server replies with its advertised priority
-  and w=
eight=2E Servers that answered are tried before those that did not,
-  grou=
ped by priority (lowest first); within a priority group, servers are
-  pic=
ked by weighted-random selection, as in DNS SRV records=2E All other
+  rem=
ote, and each answering server replies with its advertised priority,
+  wei=
ght and latency margin=2E Servers that answered are tried before those
+  t=
hat did not, grouped by priority (lowest first)=2E Within a priority
+  gro=
up, the servers whose round-trip time is within ``max-latency-diff``
+  mil=
liseconds (0 to 65535) of the fastest one are picked by weighted-random
+  =
selection, as in DNS SRV records, and the slower ones follow in
+  round-tr=
ip-time order=2E Without the argument, the value advertised by the
+  faste=
st server of a group applies to that group=2E All other
   remotes, includi=
ng TCP ones and those behind a SOCKS proxy, follow in
   their configured o=
rder=2E A reply counts only if it comes from the address
   and port the pr=
obe went to=2E
diff --git a/src/openvpn/options=2Ec b/src/openvpn/options=
=2Ec
index 060288e=2E=2E1615595 100644
--- a/src/openvpn/options=2Ec
+++ b/=
src/openvpn/options=2Ec
@@ -159,8 +159,9 @@
     "                      udp=
6, tcp6-server, tcp6-client\n"
     "--proto-force p : only consider protoc=
ol p in list of connection profiles=2E\n"
     "                  p =3D udp=
 or tcp\n"
-    "--server-probe  : For client, probe the UDP remotes before=
 connecting and\n"
-    "                  try them best-first=2E\n"
+    "=
--server-probe [n] : For client, probe the UDP remotes before connecting an=
d\n"
+    "                  try them best-first=2E Servers at most n ms sl=
ower than the\n"
+    "                  fastest one count as equally good=
=2E\n"
     "--connect-retry n [m] : For client, number of seconds to wait =
between\n"
     "                  connection retries (default=3D%d)=2E On =
repeated retries\n"
     "                  the wait time is exponentially =
increased to a maximum of m\n"
@@ -836,6 +837,7 @@
     o->route_default_ta=
ble_id =3D NET_ROUTE_TABLE_DEFAULT;
     o->route_delay_window =3D 30;
    =
 o->resolve_retry_seconds =3D RESOLV_RETRY_INFINITE;
+    o->server_probe_m=
ax_latency_diff =3D -1;
     o->resolve_in_advance =3D false;
     o->proto=
_force =3D -1;
     o->occ =3D true;
@@ -4951,9 +4953,19 @@
         VERIFY=
_PERMISSION(OPT_P_GENERAL);
         options->mtu_test =3D true;
     }
-  =
  else if (streq(p[0], "server-probe") && !p[1])
+    else if (streq(p[0], =
"server-probe") && !p[2])
     {
         VERIFY_PERMISSION(OPT_P_GENERAL);=

+        if (p[1])
+        {
+            int diff;
+            if (!ato=
i_constrained(p[1], &diff, "server-probe max-latency-diff", 0, UINT16_MAX,
=
+                                  msglevel))
+            {
+             =
   goto err;
+            }
+            options->server_probe_max_latency_=
diff =3D diff;
+        }
         options->server_probe =3D true;
     }
 =
    else if (streq(p[0], "nice") && p[1] && !p[2])
diff --git a/src/openvpn=
/options=2Eh b/src/openvpn/options=2Eh
index 466b79b=2E=2E65a02ff 100644
--=
- a/src/openvpn/options=2Eh
+++ b/src/openvpn/options=2Eh
@@ -342,7 +342,8 =
@@
 
     bool mtu_test;
 
-    bool server_probe; /* client: probe remotes=
 (--server-probe) and connect best-first */
+    bool server_probe;        =
         /* client: probe remotes (--server-probe) and connect best-first *=
/
+    int server_probe_max_latency_diff; /* --server-probe max-latency-dif=
f in ms, or -1 */
 
     bool mlock;
 
diff --git a/src/openvpn/probe_clien=
t=2Ec b/src/openvpn/probe_client=2Ec
index c5c9ce7=2E=2Eaee2eab 100644
--- =
a/src/openvpn/probe_client=2Ec
+++ b/src/openvpn/probe_client=2Ec
@@ -87,8 =
+87,10 @@
     struct openvpn_sockaddr dest;
     socklen_t destlen;
     s=
truct probe_socket *sock; /* the socket it leaves from */
+    int64_t sent=
_at;           /* when it went out, see probe_now_us() */
     bool sent;
 =
    bool answered;
+    unsigned int rtt_ms; /* once answered */
     uint6=
4_t request_id; /* random, so a reply cannot be forged without having
     =
                      * seen the probe */
     struct probe_reply reply;
@@=
 -105,10 +107,10 @@
     struct session_id client_sid;
     struct probe_re=
quest req;
     uint8_t packet[PROBE_PACKET_LEN];
-    struct timeval last_=
send;   /* when the most recent probe went out */
-    struct timeval first=
_reply; /* arrival of the first reply */
-    bool got_reply;             /=
* first_reply is set */
-    struct timeval window_end;  /* ceiling for the=
 whole run */
+    int64_t last_send;   /* when the most recent probe went =
out */
+    int64_t first_reply; /* arrival of the first reply */
+    bool=
 got_reply;      /* first_reply is set */
+    int64_t window_end;  /* ceil=
ing for the whole run */
 };
 
 /* Windows waits in ~15=2E6 ms ticks by def=
ault, coarser than the 5 ms spacing
@@ -138,24 +140,22 @@
 #endif
 }
 
-/* =
dest =3D base + ms */
-static void
-probe_tv_add_ms(struct timeval *dest, c=
onst struct timeval *base, long ms)
+/* Monotonic time in microseconds=2E T=
he wall clock may jump, and gettimeofday()
+ * in MSVC builds advances in s=
teps of 10 to 16 ms=2E */
+static int64_t
+probe_now_us(void)
 {
-    dest-=
>tv_sec =3D base->tv_sec + ms / 1000;
-    dest->tv_usec =3D base->tv_usec =
+ (ms % 1000) * 1000;
-    if (dest->tv_usec >=3D 1000000)
-    {
-        =
dest->tv_sec +=3D 1;
-        dest->tv_usec -=3D 1000000;
-    }
-}
-
-/* I=
s a strictly before b? */
-static bool
-probe_tv_before(const struct timeva=
l *a, const struct timeval *b)
-{
-    return (a->tv_sec !=3D b->tv_sec) ? =
(a->tv_sec < b->tv_sec) : (a->tv_usec < b->tv_usec);
+#ifdef _WIN32
+    LA=
RGE_INTEGER freq, count;
+    QueryPerformanceFrequency(&freq);
+    QueryP=
erformanceCounter(&count);
+    return count=2EQuadPart / freq=2EQuadPart *=
 1000000
+           + count=2EQuadPart % freq=2EQuadPart * 1000000 / freq=
=2EQuadPart;
+#else
+    struct timespec ts;
+    clock_gettime(CLOCK_MONOT=
ONIC, &ts);
+    return (int64_t)ts=2Etv_sec * 1000000 + ts=2Etv_nsec / 100=
0;
+#endif
 }
 
 /* Can this entry be probed? Only a direct UDP remote can =
answer=2E CE_DISABLED
@@ -205,7 +205,8 @@
         msg(D_LOW | M_ERRNO, "se=
rver-probe: probe send failed");
         return false;
     }
-    openvpn=
_gettimeofday(&run->last_send, NULL);
+    run->last_send =3D probe_now_us(=
);
+    p->sent_at =3D run->last_send;
     p->sent =3D true;
     run->pen=
ding++;
     return true;
@@ -362,12 +363,14 @@
         if (p->sent && !p-=
>answered && p->sock =3D=3D ps
             && probe_reply_answers(&reply, =
from, p->request_id, &p->dest))
         {
+            const int64_t arriv=
al =3D probe_now_us();
             p->answered =3D true;
+            p->r=
tt_ms =3D (unsigned int)((arrival - p->sent_at) / 1000);
             p->re=
ply =3D reply;
             run->pending--;
             if (!run->got_repl=
y)
             {
-                openvpn_gettimeofday(&run->first_reply, =
NULL);
+                run->first_reply =3D arrival;
                 run-=
>got_reply =3D true;
             }
             return;
@@ -375,21 +378,26=
 @@
     }
 }
 
-/* Receive replies until deadline=2E With final, also retu=
rn once no probe is
- * pending, or once the first reply arrives, as it mov=
es the cut-off=2E */
+/* Receive replies until deadline, or the window's en=
d if that is earlier=2E With
+ * final, also return once no probe is pendin=
g, or once the first reply arrives,
+ * as it moves the cut-off=2E */
 stat=
ic void
-probe_receive_until(struct probe_run *run, const struct timeval *d=
eadline, bool final)
+probe_receive_until(struct probe_run *run, int64_t de=
adline, bool final)
 {
+    if (deadline > run->window_end)
+    {
+       =
 deadline =3D run->window_end;
+    }
     const bool had_reply =3D run->go=
t_reply;
     while (!final || (run->pending > 0 && run->got_reply =3D=3D h=
ad_reply))
     {
-        struct timeval tnow, timeout;
-        openvpn_g=
ettimeofday(&tnow, NULL);
-        if (!probe_tv_before(&tnow, deadline))
+=
        const int64_t left =3D deadline - probe_now_us();
+        if (left=
 <=3D 0)
         {
             return;
         }
-        tv_delta(&time=
out, &tnow, deadline);
+        struct timeval timeout =3D { =2Etv_sec =3D =
(tv_sec_t)(left / 1000000),
+                                   =2Etv_usec =
=3D (tv_usec_t)(left % 1000000) };
 
         fd_set readfds;
         FD_Z=
ERO(&readfds);
@@ -453,35 +461,21 @@
             continue;
         }
 
- =
       struct timeval gap_end;
-        probe_tv_add_ms(&gap_end, &run->las=
t_send, PROBE_SPACING_MS);
-        if (probe_tv_before(&run->window_end, &=
gap_end))
-        {
-            gap_end =3D run->window_end;
-        }
-=
        probe_receive_until(run, &gap_end, false);
+        probe_receive_u=
ntil(run, run->last_send + PROBE_SPACING_MS * 1000, false);
     }
 
     /=
* Before a reply the deadline is the window's end; the first reply
      * =
shortens it, so compute it again then=2E */
     while (run->pending > 0 &&=
 !sig->signal_received)
     {
-        struct timeval deadline =3D run->wi=
ndow_end;
+        int64_t deadline =3D run->window_end;
         if (run->=
got_reply)
         {
-            const struct timeval *anchor =3D &run->l=
ast_send;
-            if (probe_tv_before(anchor, &run->first_reply))
-   =
         {
-                anchor =3D &run->first_reply;
-            }
- =
           probe_tv_add_ms(&deadline, anchor, PROBE_CUTOFF_MS);
-          =
  if (probe_tv_before(&run->window_end, &deadline))
-            {
-       =
         deadline =3D run->window_end;
-            }
+            deadline=
 =3D (run->first_reply > run->last_send ? run->first_reply : run->last_send=
)
+                       + PROBE_CUTOFF_MS * 1000;
         }
         con=
st bool had_reply =3D run->got_reply;
-        probe_receive_until(run, &de=
adline, true);
+        probe_receive_until(run, deadline, true);
         =
if (run->got_reply =3D=3D had_reply)
         {
             break;
@@ -614=
,10 +608,14 @@
         if (p->answered)
         {
             results[i]=
=2Eresponded =3D true;
+            results[i]=2Ertt_ms =3D p->rtt_ms;
    =
         results[i]=2Ereply =3D p->reply;
             responded++;
-      =
      msg(D_LOW, "server-probe: %s:%s answered (priority %d, weight %d)", c=
e->remote,
-                ce->remote_port, p->reply=2Epriority, p->reply=
=2Eweight);
+            msg(D_LOW,
+                "server-probe: %s:%s a=
nswered (priority %d, weight %d, max-latency-diff %d ms,"
+                =
" rtt %u ms)",
+                ce->remote, ce->remote_port, p->reply=2Epri=
ority, p->reply=2Eweight,
+                p->reply=2Emax_latency_diff, p->=
rtt_ms);
         }
         else
         {
@@ -692,9 +690,7 @@
         r=
eturn;
     }
 
-    struct timeval start;
-    openvpn_gettimeofday(&start=
, NULL);
-    probe_tv_add_ms(&run=2Ewindow_end, &start, PROBE_WINDOW_MS);
=
+    run=2Ewindow_end =3D probe_now_us() + PROBE_WINDOW_MS * 1000;
 
     c=
onst bool timer_raised =3D probe_timer_resolution_begin();
     probe_wave(=
&run, c->sig);
@@ -707,11 +703,10 @@
     }
     l->probed =3D true;
 
-   =
 /* Rank best-first and reorder the connection list accordingly=2E Without =
a
-     * round-trip time every responder is a candidate, so the margin is =
moot=2E */
+    /* Rank best-first and reorder the connection list accordin=
gly=2E */
     int probed;
     const int responded =3D probe_collect_resul=
ts(l, &run, probe_of, results, &probed);
-    probe_rank_results(results, l=
->len, -1, get_random);
+    probe_rank_results(results, l->len, c->options=
=2Eserver_probe_max_latency_diff, get_random);
     probe_apply_order(l, re=
sults, &gc);
 
     msg(M_INFO, "server-probe: %d of %d probed remote(s) an=
swered; %s", responded, probed,

-- 
To view, visit https://gerrit=2Eopenvp=
n=2Enet/c/openvpn/+/1748?usp=3Demail
To unsubscribe, or for help writing ma=
il filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerr=
it-MessageType: newpatchset
Gerrit-Project: openvpn
Gerrit-Branch: master
G=
errit-Change-Id: I375a41749060b7d006647bc27002c55436c8a8bb
Gerrit-Change-Nu=
mber: 1748
Gerrit-PatchSet: 37
Gerrit-Owner: Lev Stipakov <lstipakov@gmail=
=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-R=
eviewer: Ralf Lici <ralf@mandelbit=2Ecom>
Gerrit-Reviewer: Steffan Karger <=
steffan@karger=2Eme>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esource=
forge=2Enet>
Gerrit-Attention: Ralf Lici <ralf@mandelbit=2Ecom>
Gerrit-Atte=
ntion: Lev Stipakov <lstipakov@gmail=2Ecom>
Gerrit-Attention: Steffan Karge=
r <steffan@karger=2Eme>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc254=
9=2Eorg>

--bMooRpGTHXE=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Lev Stipakov, Ralf Lici, Steffan Karger=
=2E </p>
<p>Lev Stipakov <strong>uploaded patch set #37</strong> to this ch=
ange=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1748?us=
p=3Demail">View Change</a></p><p>The following approvals got outdated and w=
ere removed:
Code-Review-1 by Steffan Karger</p><pre class=3D"blocks" style=
=3D"font-family: monospace,monospace; white-space: pre-wrap;">probe: Measur=
e probe RTT and add max-latency-diff to --server-probe<br><br>Measure each =
reply&#39;s round-trip time from its probe&#39;s send and pass it<br>to the=
 ranking: within a priority group, servers within the latency<br>margin of =
the fastest compete on weight, slower ones follow by RTT=2E<br><br>The marg=
in is the new optional --server-probe argument (0 to 65535 ms),<br>else the=
 one advertised by the fastest server of the group=2E RTT and the<br>advert=
ised margin are logged at verb 4=2E<br><br>All probe timing uses a monotoni=
c clock now: the wall clock may jump, and<br>gettimeofday() in MSVC builds =
advances in steps of 10 to 16 ms=2E<br><br>Change-Id: I375a41749060b7d00664=
7bc27002c55436c8a8bb<br>Signed-off-by: Lev Stipakov &lt;lev@openvpn=2Enet&g=
t;<br>---<br>M doc/man-sections/client-options=2Erst<br>M src/openvpn/optio=
ns=2Ec<br>M src/openvpn/options=2Eh<br>M src/openvpn/probe_client=2Ec<br>4 =
files changed, 78 insertions(+), 66 deletions(-)<br><br></pre><pre class=3D=
"blocks" style=3D"font-family: monospace,monospace; white-space: pre-wrap;"=
>git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/48/1748/3=
7</pre><pre style=3D"font-family: monospace,monospace; white-space: pre-wra=
p;"><span>diff --git a/doc/man-sections/client-options=2Erst b/doc/man-sect=
ions/client-options=2Erst</span><br><span>index dd4b283=2E=2E44fbb07 100644=
</span><br><span>--- a/doc/man-sections/client-options=2Erst</span><br><spa=
n>+++ b/doc/man-sections/client-options=2Erst</span><br><span>@@ -601,15 +6=
01,19 @@</span><br><span>   seconds for a response before trying the next s=
erver=2E The default value</span><br><span>   is :code:`120`=2E This timeou=
t includes proxy and TCP connect timeouts=2E</span><br><span> </span><br><s=
pan>---server-probe</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
--server-probe [max-latency-diff]</span><br><span>   Before the first conne=
ction attempt, probe the configured UDP remotes</span><br><span>   out-of-b=
and and reorder the connection list based on the replies=2E</span><br><span=
> </span><br><span>   A small probe message is sent to the first resolved a=
ddress of each UDP</span><br><span style=3D"color: hsl(0, 100%, 40%);">-  r=
emote, and each answering server replies with its advertised priority</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-  and weight=2E Servers tha=
t answered are tried before those that did not,</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-  grouped by priority (lowest first); within a pr=
iority group, servers are</span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-  picked by weighted-random selection, as in DNS SRV records=2E All oth=
er</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  remote, and eac=
h answering server replies with its advertised priority,</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+  weight and latency margin=2E Servers=
 that answered are tried before those</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+  that did not, grouped by priority (lowest first)=2E Wit=
hin a priority</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  gro=
up, the servers whose round-trip time is within ``max-latency-diff``</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+  milliseconds (0 to 65535=
) of the fastest one are picked by weighted-random</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+  selection, as in DNS SRV records, and the =
slower ones follow in</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+  round-trip-time order=2E Without the argument, the value advertised by =
the</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  fastest server=
 of a group applies to that group=2E All other</span><br><span>   remotes, =
including TCP ones and those behind a SOCKS proxy, follow in</span><br><spa=
n>   their configured order=2E A reply counts only if it comes from the add=
ress</span><br><span>   and port the probe went to=2E</span><br><span>diff =
--git a/src/openvpn/options=2Ec b/src/openvpn/options=2Ec</span><br><span>i=
ndex 060288e=2E=2E1615595 100644</span><br><span>--- a/src/openvpn/options=
=2Ec</span><br><span>+++ b/src/openvpn/options=2Ec</span><br><span>@@ -159,=
8 +159,9 @@</span><br><span>     &quot;                      udp6, tcp6-ser=
ver, tcp6-client\n&quot;</span><br><span>     &quot;--proto-force p : only =
consider protocol p in list of connection profiles=2E\n&quot;</span><br><sp=
an>     &quot;                  p =3D udp or tcp\n&quot;</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-    &quot;--server-probe  : For client, =
probe the UDP remotes before connecting and\n&quot;</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-    &quot;                  try them best-f=
irst=2E\n&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
&quot;--server-probe [n] : For client, probe the UDP remotes before connect=
ing and\n&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
&quot;                  try them best-first=2E Servers at most n ms slower =
than the\n&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 &quot;                  fastest one count as equally good=2E\n&quot;</span=
><br><span>     &quot;--connect-retry n [m] : For client, number of seconds=
 to wait between\n&quot;</span><br><span>     &quot;                  conne=
ction retries (default=3D%d)=2E On repeated retries\n&quot;</span><br><span=
>     &quot;                  the wait time is exponentially increased to a=
 maximum of m\n&quot;</span><br><span>@@ -836,6 +837,7 @@</span><br><span> =
    o-&gt;route_default_table_id =3D NET_ROUTE_TABLE_DEFAULT;</span><br><sp=
an>     o-&gt;route_delay_window =3D 30;</span><br><span>     o-&gt;resolve=
_retry_seconds =3D RESOLV_RETRY_INFINITE;</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    o-&gt;server_probe_max_latency_diff =3D -1;</span=
><br><span>     o-&gt;resolve_in_advance =3D false;</span><br><span>     o-=
&gt;proto_force =3D -1;</span><br><span>     o-&gt;occ =3D true;</span><br>=
<span>@@ -4951,9 +4953,19 @@</span><br><span>         VERIFY_PERMISSION(OPT=
_P_GENERAL);</span><br><span>         options-&gt;mtu_test =3D true;</span>=
<br><span>     }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    e=
lse if (streq(p[0], &quot;server-probe&quot;) &amp;&amp; !p[1])</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    else if (streq(p[0], &quot;=
server-probe&quot;) &amp;&amp; !p[2])</span><br><span>     {</span><br><spa=
n>         VERIFY_PERMISSION(OPT_P_GENERAL);</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+        if (p[1])</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+        {</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+            int diff;</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+            if (!atoi_constrained(p[1], &amp;diff, &quot;ser=
ver-probe max-latency-diff&quot;, 0, UINT16_MAX,</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+                                  msglevel))</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+            {</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+                goto err;</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+            }</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+            options-&gt;ser=
ver_probe_max_latency_diff =3D diff;</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+        }</span><br><span>         options-&gt;server_prob=
e =3D true;</span><br><span>     }</span><br><span>     else if (streq(p[0]=
, &quot;nice&quot;) &amp;&amp; p[1] &amp;&amp; !p[2])</span><br><span>diff =
--git a/src/openvpn/options=2Eh b/src/openvpn/options=2Eh</span><br><span>i=
ndex 466b79b=2E=2E65a02ff 100644</span><br><span>--- a/src/openvpn/options=
=2Eh</span><br><span>+++ b/src/openvpn/options=2Eh</span><br><span>@@ -342,=
7 +342,8 @@</span><br><span> </span><br><span>     bool mtu_test;</span><br=
><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-    bool serv=
er_probe; /* client: probe remotes (--server-probe) and connect best-first =
*/</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    bool server_p=
robe;                 /* client: probe remotes (--server-probe) and connect=
 best-first */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    i=
nt server_probe_max_latency_diff; /* --server-probe max-latency-diff in ms,=
 or -1 */</span><br><span> </span><br><span>     bool mlock;</span><br><spa=
n> </span><br><span>diff --git a/src/openvpn/probe_client=2Ec b/src/openvpn=
/probe_client=2Ec</span><br><span>index c5c9ce7=2E=2Eaee2eab 100644</span><=
br><span>--- a/src/openvpn/probe_client=2Ec</span><br><span>+++ b/src/openv=
pn/probe_client=2Ec</span><br><span>@@ -87,8 +87,10 @@</span><br><span>    =
 struct openvpn_sockaddr dest;</span><br><span>     socklen_t destlen;</spa=
n><br><span>     struct probe_socket *sock; /* the socket it leaves from */=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    int64_t sent_at=
;           /* when it went out, see probe_now_us() */</span><br><span>    =
 bool sent;</span><br><span>     bool answered;</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    unsigned int rtt_ms; /* once answered */</s=
pan><br><span>     uint64_t request_id; /* random, so a reply cannot be for=
ged without having</span><br><span>                           * seen the pr=
obe */</span><br><span>     struct probe_reply reply;</span><br><span>@@ -1=
05,10 +107,10 @@</span><br><span>     struct session_id client_sid;</span><=
br><span>     struct probe_request req;</span><br><span>     uint8_t packet=
[PROBE_PACKET_LEN];</span><br><span style=3D"color: hsl(0, 100%, 40%);">-  =
  struct timeval last_send;   /* when the most recent probe went out */</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-    struct timeval first_=
reply; /* arrival of the first reply */</span><br><span style=3D"color: hsl=
(0, 100%, 40%);">-    bool got_reply;             /* first_reply is set */<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-    struct timeval win=
dow_end;  /* ceiling for the whole run */</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    int64_t last_send;   /* when the most recent prob=
e went out */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    in=
t64_t first_reply; /* arrival of the first reply */</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    bool got_reply;      /* first_reply i=
s set */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    int64_t=
 window_end;  /* ceiling for the whole run */</span><br><span> };</span><br=
><span> </span><br><span> /* Windows waits in ~15=2E6 ms ticks by default, =
coarser than the 5 ms spacing</span><br><span>@@ -138,24 +140,22 @@</span><=
br><span> #endif</span><br><span> }</span><br><span> </span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-/* dest =3D base + ms */</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-static void</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-probe_tv_add_ms(struct timeval *dest, const struct=
 timeval *base, long ms)</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+/* Monotonic time in microseconds=2E The wall clock may jump, and gett=
imeofday()</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * in MSV=
C builds advances in steps of 10 to 16 ms=2E */</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+static int64_t</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+probe_now_us(void)</span><br><span> {</span><br><spa=
n style=3D"color: hsl(0, 100%, 40%);">-    dest-&gt;tv_sec =3D base-&gt;tv_=
sec + ms / 1000;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    d=
est-&gt;tv_usec =3D base-&gt;tv_usec + (ms % 1000) * 1000;</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-    if (dest-&gt;tv_usec &gt;=3D 10000=
00)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    {</span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">-        dest-&gt;tv_sec +=3D 1;</s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">-        dest-&gt;tv_usec=
 -=3D 1000000;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    }</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-}</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-/* Is a strictly before b? */</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-static bool</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-probe_tv_before(const struct timeval *a, const struct timeval *b)<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-{</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-    return (a-&gt;tv_sec !=3D b-&gt;tv_sec=
) ? (a-&gt;tv_sec &lt; b-&gt;tv_sec) : (a-&gt;tv_usec &lt; b-&gt;tv_usec);<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+#ifdef _WIN32</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    LARGE_INTEGER freq, co=
unt;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    QueryPerfor=
manceFrequency(&amp;freq);</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    QueryPerformanceCounter(&amp;count);</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    return count=2EQuadPart / freq=2EQuadPart *=
 1000000</span><br><span style=3D"color: hsl(120, 100%, 40%);">+           =
+ count=2EQuadPart % freq=2EQuadPart * 1000000 / freq=2EQuadPart;</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+#else</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    struct timespec ts;</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    clock_gettime(CLOCK_MONOTONIC, &a=
mp;ts);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    return (=
int64_t)ts=2Etv_sec * 1000000 + ts=2Etv_nsec / 1000;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><span> }</span><br><span=
> </span><br><span> /* Can this entry be probed? Only a direct UDP remote c=
an answer=2E CE_DISABLED</span><br><span>@@ -205,7 +205,8 @@</span><br><spa=
n>         msg(D_LOW | M_ERRNO, &quot;server-probe: probe send failed&quot;=
);</span><br><span>         return false;</span><br><span>     }</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-    openvpn_gettimeofday(&amp;ru=
n-&gt;last_send, NULL);</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    run-&gt;last_send =3D probe_now_us();</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    p-&gt;sent_at =3D run-&gt;last_send;</span><b=
r><span>     p-&gt;sent =3D true;</span><br><span>     run-&gt;pending++;</=
span><br><span>     return true;</span><br><span>@@ -362,12 +363,14 @@</spa=
n><br><span>         if (p-&gt;sent &amp;&amp; !p-&gt;answered &amp;&amp; p=
-&gt;sock =3D=3D ps</span><br><span>             &amp;&amp; probe_reply_ans=
wers(&amp;reply, from, p-&gt;request_id, &amp;p-&gt;dest))</span><br><span>=
         {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+         =
   const int64_t arrival =3D probe_now_us();</span><br><span>             p=
-&gt;answered =3D true;</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+            p-&gt;rtt_ms =3D (unsigned int)((arrival - p-&gt;sent_at) /=
 1000);</span><br><span>             p-&gt;reply =3D reply;</span><br><span=
>             run-&gt;pending--;</span><br><span>             if (!run-&gt;=
got_reply)</span><br><span>             {</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-                openvpn_gettimeofday(&amp;run-&gt;first=
_reply, NULL);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
           run-&gt;first_reply =3D arrival;</span><br><span>               =
  run-&gt;got_reply =3D true;</span><br><span>             }</span><br><spa=
n>             return;</span><br><span>@@ -375,21 +378,26 @@</span><br><spa=
n>     }</span><br><span> }</span><br><span> </span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-/* Receive replies until deadline=2E With final, al=
so return once no probe is</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">- * pending, or once the first reply arrives, as it moves the cut-off=
=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* Receive re=
plies until deadline, or the window&#39;s end if that is earlier=2E With</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+ * final, also return =
once no probe is pending, or once the first reply arrives,</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+ * as it moves the cut-off=2E */</sp=
an><br><span> static void</span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-probe_receive_until(struct probe_run *run, const struct timeval *deadli=
ne, bool final)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+prob=
e_receive_until(struct probe_run *run, int64_t deadline, bool final)</span>=
<br><span> {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if =
(deadline &gt; run-&gt;window_end)</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+        deadline =3D run-&gt;window_end;</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    }</span><br><span>     const bool had_reply =3D r=
un-&gt;got_reply;</span><br><span>     while (!final || (run-&gt;pending &g=
t; 0 &amp;&amp; run-&gt;got_reply =3D=3D had_reply))</span><br><span>     {=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        struct timeva=
l tnow, timeout;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-     =
   openvpn_gettimeofday(&amp;tnow, NULL);</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-        if (!probe_tv_before(&amp;tnow, deadline))</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+        const int64_t le=
ft =3D deadline - probe_now_us();</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+        if (left &lt;=3D 0)</span><br><span>         {</span>=
<br><span>             return;</span><br><span>         }</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-        tv_delta(&amp;timeout, &amp;tno=
w, deadline);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
  struct timeval timeout =3D { =2Etv_sec =3D (tv_sec_t)(left / 1000000),</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+                      =
             =2Etv_usec =3D (tv_usec_t)(left % 1000000) };</span><br><span>=
 </span><br><span>         fd_set readfds;</span><br><span>         FD_ZERO=
(&amp;readfds);</span><br><span>@@ -453,35 +461,21 @@</span><br><span>     =
        continue;</span><br><span>         }</span><br><span> </span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">-        struct timeval gap_end;</s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">-        probe_tv_add_ms(=
&amp;gap_end, &amp;run-&gt;last_send, PROBE_SPACING_MS);</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-        if (probe_tv_before(&amp;run-&gt=
;window_end, &amp;gap_end))</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-        {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-      =
      gap_end =3D run-&gt;window_end;</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-        }</span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-        probe_receive_until(run, &amp;gap_end, false);</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+        probe_receive_until(run, run=
-&gt;last_send + PROBE_SPACING_MS * 1000, false);</span><br><span>     }</s=
pan><br><span> </span><br><span>     /* Before a reply the deadline is the =
window&#39;s end; the first reply</span><br><span>      * shortens it, so c=
ompute it again then=2E */</span><br><span>     while (run-&gt;pending &gt;=
 0 &amp;&amp; !sig-&gt;signal_received)</span><br><span>     {</span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">-        struct timeval deadline =
=3D run-&gt;window_end;</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+        int64_t deadline =3D run-&gt;window_end;</span><br><span>      =
   if (run-&gt;got_reply)</span><br><span>         {</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-            const struct timeval *anchor =
=3D &amp;run-&gt;last_send;</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-            if (probe_tv_before(anchor, &amp;run-&gt;first_reply))</s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">-            {</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-                anchor =3D &amp;=
run-&gt;first_reply;</span><br><span style=3D"color: hsl(0, 100%, 40%);">- =
           }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-         =
   probe_tv_add_ms(&amp;deadline, anchor, PROBE_CUTOFF_MS);</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-            if (probe_tv_before(&amp;=
run-&gt;window_end, &amp;deadline))</span><br><span style=3D"color: hsl(0, =
100%, 40%);">-            {</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-                deadline =3D run-&gt;window_end;</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-            }</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+            deadline =3D (run-&gt;first_reply &g=
t; run-&gt;last_send ? run-&gt;first_reply : run-&gt;last_send)</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+                       + PROBE_=
CUTOFF_MS * 1000;</span><br><span>         }</span><br><span>         const=
 bool had_reply =3D run-&gt;got_reply;</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-        probe_receive_until(run, &amp;deadline, true);</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+        probe_receive_u=
ntil(run, deadline, true);</span><br><span>         if (run-&gt;got_reply =
=3D=3D had_reply)</span><br><span>         {</span><br><span>             b=
reak;</span><br><span>@@ -614,10 +608,14 @@</span><br><span>         if (p-=
&gt;answered)</span><br><span>         {</span><br><span>             resul=
ts[i]=2Eresponded =3D true;</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+            results[i]=2Ertt_ms =3D p-&gt;rtt_ms;</span><br><span> =
            results[i]=2Ereply =3D p-&gt;reply;</span><br><span>           =
  responded++;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-       =
     msg(D_LOW, &quot;server-probe: %s:%s answered (priority %d, weight %d)=
&quot;, ce-&gt;remote,</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-                ce-&gt;remote_port, p-&gt;reply=2Epriority, p-&gt;reply=2E=
weight);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+           =
 msg(D_LOW,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
        &quot;server-probe: %s:%s answered (priority %d, weight %d, max-lat=
ency-diff %d ms,&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+                &quot; rtt %u ms)&quot;,</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+                ce-&gt;remote, ce-&gt;remote_port, =
p-&gt;reply=2Epriority, p-&gt;reply=2Eweight,</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+                p-&gt;reply=2Emax_latency_diff, p=
-&gt;rtt_ms);</span><br><span>         }</span><br><span>         else</spa=
n><br><span>         {</span><br><span>@@ -692,9 +690,7 @@</span><br><span>=
         return;</span><br><span>     }</span><br><span> </span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-    struct timeval start;</span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-    openvpn_gettimeofday(&amp;start=
, NULL);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    probe_tv_=
add_ms(&amp;run=2Ewindow_end, &amp;start, PROBE_WINDOW_MS);</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    run=2Ewindow_end =3D probe_now_=
us() + PROBE_WINDOW_MS * 1000;</span><br><span> </span><br><span>     const=
 bool timer_raised =3D probe_timer_resolution_begin();</span><br><span>    =
 probe_wave(&amp;run, c-&gt;sig);</span><br><span>@@ -707,11 +703,10 @@</sp=
an><br><span>     }</span><br><span>     l-&gt;probed =3D true;</span><br><=
span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-    /* Rank bes=
t-first and reorder the connection list accordingly=2E Without a</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-     * round-trip time every res=
ponder is a candidate, so the margin is moot=2E */</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    /* Rank best-first and reorder the conne=
ction list accordingly=2E */</span><br><span>     int probed;</span><br><sp=
an>     const int responded =3D probe_collect_results(l, &amp;run, probe_of=
, results, &amp;probed);</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-    probe_rank_results(results, l-&gt;len, -1, get_random);</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    probe_rank_results(results, =
l-&gt;len, c-&gt;options=2Eserver_probe_max_latency_diff, get_random);</spa=
n><br><span>     probe_apply_order(l, results, &amp;gc);</span><br><span> <=
/span><br><span>     msg(M_INFO, &quot;server-probe: %d of %d probed remote=
(s) answered; %s&quot;, responded, probed,</span><br></pre><p>To view, visi=
t <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1748?usp=3Demail">c=
hange 1748</a>=2E To unsubscribe, or for help writing mail filters, visit <=
a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=
=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div it=
emscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><li=
nk itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1748=
?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div=
>

<div style=3D"display:none"> Gerrit-MessageType: newpatchset </div>
<div=
 style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"displ=
ay:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-=
Change-Id: I375a41749060b7d006647bc27002c55436c8a8bb </div>
<div style=3D"d=
isplay:none"> Gerrit-Change-Number: 1748 </div>
<div style=3D"display:none"=
> Gerrit-PatchSet: 37 </div>
<div style=3D"display:none"> Gerrit-Owner: Lev=
 Stipakov &lt;lstipakov@gmail=2Ecom&gt; </div>
<div style=3D"display:none">=
 Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<d=
iv style=3D"display:none"> Gerrit-Reviewer: Ralf Lici &lt;ralf@mandelbit=2E=
com&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Steffan Karger=
 &lt;steffan@karger=2Eme&gt; </div>
<div style=3D"display:none"> Gerrit-CC:=
 openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div =
style=3D"display:none"> Gerrit-Attention: Ralf Lici &lt;ralf@mandelbit=2Eco=
m&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Lev Stipakov &l=
t;lstipakov@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Atte=
ntion: Steffan Karger &lt;steffan@karger=2Eme&gt; </div>
<div style=3D"disp=
lay:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt=
; </div>

</body></html>
--bMooRpGTHXE=--


--===============3908482483265008197==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============3908482483265008197==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============3908482483265008197==--

