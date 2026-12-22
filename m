Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 128BA606BE82
	for <openvpn-devel@archiver.kernel.org>; Tue, 22 Dec 2026 16:10:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=kxLwr3Tv;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=dr3UrI0B;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=jZKV/uDL;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=K8tHIf61
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Hp0K/4GubyHp8AbgbZSJMYOjVZdjfb8Cs9nIk6R3B1c=; b=kxLwr3Tvqd8YSQxIYkEK8KBBbV
	tiRqK/rrVcVZxuD9U1uJWocjnoUSCd4I8o/+OyiIzlRBM2ZGi8Z5lAAx3mnF2VsonxcXXiRkPZDJ6
	qyRXSU/xwfxUVDrc4D0CQix0xgoiSt/6911wKxYSyLokOVODNxLK6oaz++gQZzjCW22E=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xg2R9-000000003iw-2Eoi;
	Tue, 22 Dec 2026 16:10:03 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xg2R7-000000003hC-0ojT
 for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 16:10:01 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=BDYNMYgrzz3eyrEyYuuinc3nnSaebj47Isatglm4rms=; b=dr3UrI0BneWx2uAehW+MZIpngN
 ZAyHFr0F2qiFEpIcLcbcx188lOq4TxqVo+b6HgFPhDJB/7vQyScxsSnVxRGPwp0moQ+1tk/ZX5sco
 gNxCxRs6Gt+OVIdor5qrHW0Mkqb/jSK/9WZRVGm41I69GXRhq/gnILBaZGHLy9OhPAWo=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=BDYNMYgrzz3eyrEyYuuinc3nnSaebj47Isatglm4rms=; b=jZKV/uDLTcS/ke3kNSdRSG/GtP
 IiFSU2ulH/R7eXcsbrmf9c+itBKp3OAmQvGxvtqyk+a8kahljfgjvYR+qdoDGxEPmARjdotwxEKyp
 HHmBXmRmevK2uqQzb1a8d8t4ZTCD3AF6QHsSRLpYxWk5JuNFbqw1P9zsTgX/Sf0yTuHA=;
Received: from mail-wr1-f54.google.com ([209.85.221.54])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xg2Qm-000000005mT-04vq for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 16:09:47 +0000
Received: by mail-wr1-f54.google.com with SMTP id
 ffacd0b85a97d-4efcbe2087dso584609f8f.3
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 22 Dec 2026 08:09:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797955773; x=1798560573; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=BDYNMYgrzz3eyrEyYuuinc3nnSaebj47Isatglm4rms=;
 b=K8tHIf61rtccuG90HHphF1W9MKN2t8yLJkxHAL6yKdfCd3Qw1T/vTZOqFtlXEnF6ho
 FMF23GI5n7nonz7e56Z2K8DVEnsU7knJmZiK+AKeteHWFc9WUDEGPQdGDDmdecAuRxTD
 AZp6vEtGPo6EI4b7wy7hUCpOEXNn5gYMGIb2eTF/sHpkY9zXMB1cDj/sO7D0IHfHXsTL
 +1JDiaTGWLlK2gSYL3bvRCqzsLcZtcFv+Rbfnm0OwDExOKMBuLRDcZnJ7zPs3IBKBSQr
 2QHSELHaDRRaBi+uZeyIAwLPWsWZScC/0iAC9vI9g2F+FaT+ZwCfN/3jEJWrtfBq2qNG
 dTdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797955773; x=1798560573;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=BDYNMYgrzz3eyrEyYuuinc3nnSaebj47Isatglm4rms=;
 b=hb9tO1p+2UtNsWyRf0VaUiR0mrxxIKXOj7z8SLY8rzxEtsZH94vcdGX+7yYq43ir5Y
 A6aDydA+1uelM3fUhDvdpgoviS8xSUuipPj4IwDJ5lVpMuWwSYdjA8KVtwvpRilSRCg5
 RRYUlNsT5PA7aHfdw9rzxKuhf5hNme16ORYOWHEyDgx86H+vqYTtnUXjir75Vva0KiDZ
 74jmPadApcfshKUDqTDcPUg0qC8KwMNAHOeJ1R4DnLY+qsXKaD/0sMIJftyWMS8MJTJ2
 rcTE3tJEds1yrqbvr+x5dL6aFAgKrH2xXxteHgid4eY3PQ4wzD1rrtmEvybsPfwTFeYt
 fzpQ==
X-Gm-Message-State: AB4q+uHslrnOrkoNrautibtUzXLx61Q8ONbTtET4Lxdaq7AgPv+ZAAJX
 jne8PJR2cNNF9XDOcXe/lVj2xeEpq7Q4+lD1pj0haIMaz0Rb+2lE+oqXODaeSY9iWAC7OEunBQN
 MkUDQRJYNa7R6LbAdpKNYyBaLjyoThN9UaqK9vqweN6VSs2ZZR4AgqU8LpKiO846cJuJ2
X-Gm-Gg: AZFdTZePjWDJhrK4GxtPLxjfh+T5SgeKXBM3zR9hZmCF3c5gHjNsPCSavf1M02dk5pM
 eFYCHwGPzrUWq+rsDLhkx1mqMSgi5TBdVtb2A1nmmkqEpdVn7IPMkSETupTrZlS3wkf2fi01xw/
 J7uo4Nd97ds1c0fFrTj2AUQJ2tj2JJgHus8rgflmKbr6rujqbcmSpWwOMOKCCzU4mhUaIydckob
 6Oy2aQ1eWET5ltMOAakJ7X6g+G+Xrw95fQxfoAhM/pbycCMV3b/JZ5pTu6T+bexneGlOOOp8DrW
 vy4FrDUEpIF31J80CLbb35TXh385xRMI4lySipdB2D/eLpQDCF/BVE5i60hC87DXWAdwyA1Nvo0
 f7ShrGnMBM6zVByyavv+6V/FsoiiHutoNBcFV9xEoDDJce4hd2gxv04lRRhlzsAGTV8H5sifERz
 Lmg+Qtjn9dkAZhTwGhujnctlwhpzVlUw/FkVpYic/h2PfyNxY5LyjN531DDa5MXrVjvtT1jyDO0
 MB0yAmE2UOvGphL3gqe/Ojhm5WrJmvOiNio7E5d52boKtMQTMpmL0Y2getm44EZLDD8k8XhVpH4
 X5LQ5GJs/lei8wksYV6Z01jECFXz7UN+xupVbJG2WjN1qtyssRumuuTabUDyoQXPH9B0T0ANeiO
 q/6m/BN2d66h66wLToZPEtcsJikJf4Y/+bzkVgGkCC2Y5XF1pPcSj4vNieRKcIDdsP4b/5K7Ms9
 jujRxNWZCC3s1NEH5s5m2OFKy/idxzRiiN/7iMYQ==
X-Received: by 2002:a05:6000:2dc5:b0:4ed:5611:6f99 with SMTP id
 ffacd0b85a97d-4effbcba375mr4140153f8f.19.1797955773161; 
 Tue, 22 Dec 2026 08:09:33 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4efa786d8b7sm20070542f8f.12.2026.12.22.08.09.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 08:09:32 -0800 (PST)
X-Google-Original-From: "Lev Stipakov (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 22 Dec 2026 16:09:28 +0000
To: Ralf Lici <ralf@mandelbit.com>,
	Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 35
X-Gerrit-Change-Id: I375a41749060b7d006647bc27002c55436c8a8bb
X-Gerrit-Change-Number: 1748
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/1748?usp=email>
X-Gerrit-Commit: 0f8a8ddef9a0bb95daf770232cb52391c0e3beaf
In-Reply-To: <gerrit.1782719911000.I375a41749060b7d006647bc27002c55436c8a8bb@gerrit.openvpn.net>
References: <gerrit.1782719911000.I375a41749060b7d006647bc27002c55436c8a8bb@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzgyNzE5OTExMDAwLkkzNzVhNDE3NDkwNjBiN2QwMDY2NDdiYzI3MDAyYzU1NDM2YzhhOGJiQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <748d8cd0e4b13d5ce7ce7ddd345e22b653875ef8-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xg2Qm-000000005mT-04vq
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
 openvpn-devel@lists.sourceforge.net, ralf@mandelbit.com
Cc: "Lev Stipakov \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============7415106559579352333=="
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7415106559579352333==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="TtATcVOO6n0="; charset=UTF-8

--TtATcVOO6n0=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Ralf Lici=2E

Hello Arn=
e Schwabe, Ralf Lici, 

I'd like you to reexamine a change=2E Please visit
=

    https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1748?usp=3Demail

to look a=
t the new patch set (#35)=2E


Change subject: probe: Measure probe RTT and=
 add max-latency-diff to --server-probe
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E

probe: Measure probe RTT and add max-latency-d=
iff to --server-probe

Measure each reply's round-trip time from its probe'=
s send and pass it
to the ranking: within a priority group, servers within =
the latency
margin of the fastest compete on weight, slower ones follow by =
RTT=2E

The margin is the new optional --server-probe argument (0 to 65535 =
ms),
else the one advertised by the fastest server of the group=2E RTT and =
the
advertised margin are logged at verb 4=2E

Change-Id: I375a41749060b7d0=
06647bc27002c55436c8a8bb
Signed-off-by: Lev Stipakov <lev@openvpn=2Enet>
--=
-
M doc/man-sections/client-options=2Erst
M src/openvpn/options=2Ec
M src/o=
penvpn/options=2Eh
M src/openvpn/probe_client=2Ec
4 files changed, 41 inser=
tions(+), 15 deletions(-)


  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/o=
penvpn refs/changes/48/1748/35

diff --git a/doc/man-sections/client-option=
s=2Erst b/doc/man-sections/client-options=2Erst
index dd4b283=2E=2Eb7c2fd3 =
100644
--- a/doc/man-sections/client-options=2Erst
+++ b/doc/man-sections/c=
lient-options=2Erst
@@ -601,15 +601,19 @@
   seconds for a response before =
trying the next server=2E The default value
   is :code:`120`=2E This timeo=
ut includes proxy and TCP connect timeouts=2E
 
---server-probe
+--server-p=
robe [max-latency-diff]
   Before the first connection attempt, probe the c=
onfigured UDP remotes
   out-of-band and reorder the connection list based =
on the replies=2E
 
   A small probe message is sent to the first resolved =
address of each UDP
-  remote, and each answering server replies with its a=
dvertised priority
-  and weight=2E Servers that answered are tried before =
those that did not,
-  grouped by priority (lowest first); within a priorit=
y group, servers are
-  picked by weighted-random selection, as in DNS SRV =
records=2E All other
+  remote, and each answering server replies with its =
advertised priority,
+  weight and latency margin=2E Servers that answered =
are tried before those
+  that did not, grouped by priority (lowest first)=
=2E Within a priority
+  group, the servers whose round-trip time is within=
 ``max-latency-diff``
+  milliseconds of the fastest one are picked by weig=
hted-random selection,
+  as in DNS SRV records, and the slower ones follow=
 in round-trip-time
+  order=2E Without ``max-latency-diff`` (0 to 65535), =
the margin advertised
+  by the fastest server of a group applies to that g=
roup=2E All other
   remotes, including TCP ones and those behind a SOCKS p=
roxy, follow in
   their configured order=2E A reply counts only if it come=
s from the address
   and port the probe went to=2E
diff --git a/src/openvp=
n/options=2Ec b/src/openvpn/options=2Ec
index 060288e=2E=2E0a9b563 100644
-=
-- a/src/openvpn/options=2Ec
+++ b/src/openvpn/options=2Ec
@@ -159,8 +159,8=
 @@
     "                      udp6, tcp6-server, tcp6-client\n"
     "--p=
roto-force p : only consider protocol p in list of connection profiles=2E\n=
"
     "                  p =3D udp or tcp\n"
-    "--server-probe  : For c=
lient, probe the UDP remotes before connecting and\n"
-    "               =
   try them best-first=2E\n"
+    "--server-probe [max-latency-diff] : For =
client, probe the UDP remotes before\n"
+    "                  connecting =
and try them best-first=2E\n"
     "--connect-retry n [m] : For client, num=
ber of seconds to wait between\n"
     "                  connection retrie=
s (default=3D%d)=2E On repeated retries\n"
     "                  the wait=
 time is exponentially increased to a maximum of m\n"
@@ -836,6 +836,7 @@
 =
    o->route_default_table_id =3D NET_ROUTE_TABLE_DEFAULT;
     o->route_de=
lay_window =3D 30;
     o->resolve_retry_seconds =3D RESOLV_RETRY_INFINITE;=

+    o->server_probe_latency_margin =3D -1;
     o->resolve_in_advance =3D=
 false;
     o->proto_force =3D -1;
     o->occ =3D true;
@@ -4951,9 +4952,=
19 @@
         VERIFY_PERMISSION(OPT_P_GENERAL);
         options->mtu_test=
 =3D true;
     }
-    else if (streq(p[0], "server-probe") && !p[1])
+    =
else if (streq(p[0], "server-probe") && !p[2])
     {
         VERIFY_PERMI=
SSION(OPT_P_GENERAL);
+        if (p[1])
+        {
+            int margin=
;
+            if (!atoi_constrained(p[1], &margin, "server-probe max-laten=
cy-diff", 0, UINT16_MAX,
+                                  msglevel))
+   =
         {
+                goto err;
+            }
+            options->=
server_probe_latency_margin =3D margin;
+        }
         options->server=
_probe =3D true;
     }
     else if (streq(p[0], "nice") && p[1] && !p[2])=

diff --git a/src/openvpn/options=2Eh b/src/openvpn/options=2Eh
index 466b7=
9b=2E=2E3612ab8 100644
--- a/src/openvpn/options=2Eh
+++ b/src/openvpn/opti=
ons=2Eh
@@ -342,7 +342,8 @@
 
     bool mtu_test;
 
-    bool server_probe;=
 /* client: probe remotes (--server-probe) and connect best-first */
+    b=
ool server_probe;               /* client: probe remotes (--server-probe) a=
nd connect best-first */
+    int server_probe_latency_margin; /* --server-=
probe max-latency-diff in ms, or -1 */
 
     bool mlock;
 
diff --git a/sr=
c/openvpn/probe_client=2Ec b/src/openvpn/probe_client=2Ec
index c5c9ce7=2E=
=2Eae7a6b8 100644
--- a/src/openvpn/probe_client=2Ec
+++ b/src/openvpn/prob=
e_client=2Ec
@@ -87,8 +87,10 @@
     struct openvpn_sockaddr dest;
     soc=
klen_t destlen;
     struct probe_socket *sock; /* the socket it leaves fro=
m */
+    struct timeval sent_at;    /* when it went out */
     bool sent;=

     bool answered;
+    unsigned int rtt_ms; /* once answered */
     uin=
t64_t request_id; /* random, so a reply cannot be forged without having
   =
                        * seen the probe */
     struct probe_reply reply;
=
@@ -206,6 +208,7 @@
         return false;
     }
     openvpn_gettimeofday=
(&run->last_send, NULL);
+    p->sent_at =3D run->last_send;
     p->sent =
=3D true;
     run->pending++;
     return true;
@@ -362,12 +365,16 @@
    =
     if (p->sent && !p->answered && p->sock =3D=3D ps
             && probe=
_reply_answers(&reply, from, p->request_id, &p->dest))
         {
+        =
    struct timeval arrival;
+            openvpn_gettimeofday(&arrival, NUL=
L);
+            const int rtt_us =3D tv_subtract(&arrival, &p->sent_at, PR=
OBE_WINDOW_MS / 1000 + 1);
             p->answered =3D true;
+            =
p->rtt_ms =3D (unsigned int)max_int(rtt_us, 0) / 1000;
             p->repl=
y =3D reply;
             run->pending--;
             if (!run->got_reply)=

             {
-                openvpn_gettimeofday(&run->first_reply, NU=
LL);
+                run->first_reply =3D arrival;
                 run->g=
ot_reply =3D true;
             }
             return;
@@ -614,10 +621,14 @=
@
         if (p->answered)
         {
             results[i]=2Eresponded =
=3D true;
+            results[i]=2Ertt_ms =3D p->rtt_ms;
             resu=
lts[i]=2Ereply =3D p->reply;
             responded++;
-            msg(D_L=
OW, "server-probe: %s:%s answered (priority %d, weight %d)", ce->remote,
- =
               ce->remote_port, p->reply=2Epriority, p->reply=2Eweight);
+ =
           msg(D_LOW,
+                "server-probe: %s:%s answered (prior=
ity %d, weight %d, max-latency-diff %d ms,"
+                " rtt %u ms)",=

+                ce->remote, ce->remote_port, p->reply=2Epriority, p->repl=
y=2Eweight,
+                p->reply=2Emax_latency_diff, p->rtt_ms);
     =
    }
         else
         {
@@ -707,11 +718,10 @@
     }
     l->probed =
=3D true;
 
-    /* Rank best-first and reorder the connection list accordi=
ngly=2E Without a
-     * round-trip time every responder is a candidate, s=
o the margin is moot=2E */
+    /* Rank best-first and reorder the connecti=
on list accordingly=2E */
     int probed;
     const int responded =3D pro=
be_collect_results(l, &run, probe_of, results, &probed);
-    probe_rank_re=
sults(results, l->len, -1, get_random);
+    probe_rank_results(results, l-=
>len, c->options=2Eserver_probe_latency_margin, get_random);
     probe_app=
ly_order(l, results, &gc);
 
     msg(M_INFO, "server-probe: %d of %d probe=
d remote(s) answered; %s", responded, probed,

-- 
To view, visit https://g=
errit=2Eopenvpn=2Enet/c/openvpn/+/1748?usp=3Demail
To unsubscribe, or for h=
elp writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=
=3Demail

Gerrit-MessageType: newpatchset
Gerrit-Project: openvpn
Gerrit-Br=
anch: master
Gerrit-Change-Id: I375a41749060b7d006647bc27002c55436c8a8bb
Ge=
rrit-Change-Number: 1748
Gerrit-PatchSet: 35
Gerrit-Owner: Lev Stipakov <ls=
tipakov@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2E=
org>
Gerrit-Reviewer: Ralf Lici <ralf@mandelbit=2Ecom>
Gerrit-CC: openvpn-d=
evel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Ralf Lici =
<ralf@mandelbit=2Ecom>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=
=2Eorg>

--TtATcVOO6n0=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Ralf Lici=2E </p>
<p>Lev Stipakov <stro=
ng>uploaded patch set #35</strong> to this change=2E</p><p><a href=3D"https=
://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1748?usp=3Demail">View Change</a></p>=
<pre class=3D"blocks" style=3D"font-family: monospace,monospace; white-spac=
e: pre-wrap;">probe: Measure probe RTT and add max-latency-diff to --server=
-probe<br><br>Measure each reply&#39;s round-trip time from its probe&#39;s=
 send and pass it<br>to the ranking: within a priority group, servers withi=
n the latency<br>margin of the fastest compete on weight, slower ones follo=
w by RTT=2E<br><br>The margin is the new optional --server-probe argument (=
0 to 65535 ms),<br>else the one advertised by the fastest server of the gro=
up=2E RTT and the<br>advertised margin are logged at verb 4=2E<br><br>Chang=
e-Id: I375a41749060b7d006647bc27002c55436c8a8bb<br>Signed-off-by: Lev Stipa=
kov &lt;lev@openvpn=2Enet&gt;<br>---<br>M doc/man-sections/client-options=
=2Erst<br>M src/openvpn/options=2Ec<br>M src/openvpn/options=2Eh<br>M src/o=
penvpn/probe_client=2Ec<br>4 files changed, 41 insertions(+), 15 deletions(=
-)<br><br></pre><pre class=3D"blocks" style=3D"font-family: monospace,monos=
pace; white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/o=
penvpn refs/changes/48/1748/35</pre><pre style=3D"font-family: monospace,mo=
nospace; white-space: pre-wrap;"><span>diff --git a/doc/man-sections/client=
-options=2Erst b/doc/man-sections/client-options=2Erst</span><br><span>inde=
x dd4b283=2E=2Eb7c2fd3 100644</span><br><span>--- a/doc/man-sections/client=
-options=2Erst</span><br><span>+++ b/doc/man-sections/client-options=2Erst<=
/span><br><span>@@ -601,15 +601,19 @@</span><br><span>   seconds for a resp=
onse before trying the next server=2E The default value</span><br><span>   =
is :code:`120`=2E This timeout includes proxy and TCP connect timeouts=2E</=
span><br><span> </span><br><span>---server-probe</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+--server-probe [max-latency-diff]</span><br><s=
pan>   Before the first connection attempt, probe the configured UDP remote=
s</span><br><span>   out-of-band and reorder the connection list based on t=
he replies=2E</span><br><span> </span><br><span>   A small probe message is=
 sent to the first resolved address of each UDP</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-  remote, and each answering server replies with =
its advertised priority</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-  and weight=2E Servers that answered are tried before those that did not=
,</span><br><span style=3D"color: hsl(0, 100%, 40%);">-  grouped by priorit=
y (lowest first); within a priority group, servers are</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-  picked by weighted-random selection, as =
in DNS SRV records=2E All other</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+  remote, and each answering server replies with its advertised=
 priority,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  weight =
and latency margin=2E Servers that answered are tried before those</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+  that did not, grouped by p=
riority (lowest first)=2E Within a priority</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+  group, the servers whose round-trip time is withi=
n ``max-latency-diff``</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+  milliseconds of the fastest one are picked by weighted-random selectio=
n,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  as in DNS SRV r=
ecords, and the slower ones follow in round-trip-time</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+  order=2E Without ``max-latency-diff`` (=
0 to 65535), the margin advertised</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+  by the fastest server of a group applies to that group=2E =
All other</span><br><span>   remotes, including TCP ones and those behind a=
 SOCKS proxy, follow in</span><br><span>   their configured order=2E A repl=
y counts only if it comes from the address</span><br><span>   and port the =
probe went to=2E</span><br><span>diff --git a/src/openvpn/options=2Ec b/src=
/openvpn/options=2Ec</span><br><span>index 060288e=2E=2E0a9b563 100644</spa=
n><br><span>--- a/src/openvpn/options=2Ec</span><br><span>+++ b/src/openvpn=
/options=2Ec</span><br><span>@@ -159,8 +159,8 @@</span><br><span>     &quot=
;                      udp6, tcp6-server, tcp6-client\n&quot;</span><br><sp=
an>     &quot;--proto-force p : only consider protocol p in list of connect=
ion profiles=2E\n&quot;</span><br><span>     &quot;                  p =3D =
udp or tcp\n&quot;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   =
 &quot;--server-probe  : For client, probe the UDP remotes before connectin=
g and\n&quot;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    &quo=
t;                  try them best-first=2E\n&quot;</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    &quot;--server-probe [max-latency-diff] =
: For client, probe the UDP remotes before\n&quot;</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    &quot;                  connecting and t=
ry them best-first=2E\n&quot;</span><br><span>     &quot;--connect-retry n =
[m] : For client, number of seconds to wait between\n&quot;</span><br><span=
>     &quot;                  connection retries (default=3D%d)=2E On repea=
ted retries\n&quot;</span><br><span>     &quot;                  the wait t=
ime is exponentially increased to a maximum of m\n&quot;</span><br><span>@@=
 -836,6 +836,7 @@</span><br><span>     o-&gt;route_default_table_id =3D NET=
_ROUTE_TABLE_DEFAULT;</span><br><span>     o-&gt;route_delay_window =3D 30;=
</span><br><span>     o-&gt;resolve_retry_seconds =3D RESOLV_RETRY_INFINITE=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    o-&gt;server_p=
robe_latency_margin =3D -1;</span><br><span>     o-&gt;resolve_in_advance =
=3D false;</span><br><span>     o-&gt;proto_force =3D -1;</span><br><span> =
    o-&gt;occ =3D true;</span><br><span>@@ -4951,9 +4952,19 @@</span><br><s=
pan>         VERIFY_PERMISSION(OPT_P_GENERAL);</span><br><span>         opt=
ions-&gt;mtu_test =3D true;</span><br><span>     }</span><br><span style=3D=
"color: hsl(0, 100%, 40%);">-    else if (streq(p[0], &quot;server-probe&qu=
ot;) &amp;&amp; !p[1])</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    else if (streq(p[0], &quot;server-probe&quot;) &amp;&amp; !p[2])</sp=
an><br><span>     {</span><br><span>         VERIFY_PERMISSION(OPT_P_GENERA=
L);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        if (p[1]=
)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        {</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+            int margin;</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+            if (!atoi_co=
nstrained(p[1], &amp;margin, &quot;server-probe max-latency-diff&quot;, 0, =
UINT16_MAX,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
                          msglevel))</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+            {</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+                goto err;</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+            }</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+            options-&gt;server_probe_latency_margin =3D margin;<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</span><br>=
<span>         options-&gt;server_probe =3D true;</span><br><span>     }</s=
pan><br><span>     else if (streq(p[0], &quot;nice&quot;) &amp;&amp; p[1] &=
amp;&amp; !p[2])</span><br><span>diff --git a/src/openvpn/options=2Eh b/src=
/openvpn/options=2Eh</span><br><span>index 466b79b=2E=2E3612ab8 100644</spa=
n><br><span>--- a/src/openvpn/options=2Eh</span><br><span>+++ b/src/openvpn=
/options=2Eh</span><br><span>@@ -342,7 +342,8 @@</span><br><span> </span><b=
r><span>     bool mtu_test;</span><br><span> </span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-    bool server_probe; /* client: probe remotes (--=
server-probe) and connect best-first */</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    bool server_probe;               /* client: probe r=
emotes (--server-probe) and connect best-first */</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    int server_probe_latency_margin; /* --ser=
ver-probe max-latency-diff in ms, or -1 */</span><br><span> </span><br><spa=
n>     bool mlock;</span><br><span> </span><br><span>diff --git a/src/openv=
pn/probe_client=2Ec b/src/openvpn/probe_client=2Ec</span><br><span>index c5=
c9ce7=2E=2Eae7a6b8 100644</span><br><span>--- a/src/openvpn/probe_client=2E=
c</span><br><span>+++ b/src/openvpn/probe_client=2Ec</span><br><span>@@ -87=
,8 +87,10 @@</span><br><span>     struct openvpn_sockaddr dest;</span><br><=
span>     socklen_t destlen;</span><br><span>     struct probe_socket *sock=
; /* the socket it leaves from */</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    struct timeval sent_at;    /* when it went out */</span><=
br><span>     bool sent;</span><br><span>     bool answered;</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    unsigned int rtt_ms; /* once a=
nswered */</span><br><span>     uint64_t request_id; /* random, so a reply =
cannot be forged without having</span><br><span>                           =
* seen the probe */</span><br><span>     struct probe_reply reply;</span><b=
r><span>@@ -206,6 +208,7 @@</span><br><span>         return false;</span><b=
r><span>     }</span><br><span>     openvpn_gettimeofday(&amp;run-&gt;last_=
send, NULL);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    p-&=
gt;sent_at =3D run-&gt;last_send;</span><br><span>     p-&gt;sent =3D true;=
</span><br><span>     run-&gt;pending++;</span><br><span>     return true;<=
/span><br><span>@@ -362,12 +365,16 @@</span><br><span>         if (p-&gt;se=
nt &amp;&amp; !p-&gt;answered &amp;&amp; p-&gt;sock =3D=3D ps</span><br><sp=
an>             &amp;&amp; probe_reply_answers(&amp;reply, from, p-&gt;requ=
est_id, &amp;p-&gt;dest))</span><br><span>         {</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+            struct timeval arrival;</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+            openvpn_getti=
meofday(&amp;arrival, NULL);</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+            const int rtt_us =3D tv_subtract(&amp;arrival, &amp;p-=
&gt;sent_at, PROBE_WINDOW_MS / 1000 + 1);</span><br><span>             p-&g=
t;answered =3D true;</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+            p-&gt;rtt_ms =3D (unsigned int)max_int(rtt_us, 0) / 1000;</spa=
n><br><span>             p-&gt;reply =3D reply;</span><br><span>           =
  run-&gt;pending--;</span><br><span>             if (!run-&gt;got_reply)</=
span><br><span>             {</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-                openvpn_gettimeofday(&amp;run-&gt;first_reply, NULL=
);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+                r=
un-&gt;first_reply =3D arrival;</span><br><span>                 run-&gt;go=
t_reply =3D true;</span><br><span>             }</span><br><span>          =
   return;</span><br><span>@@ -614,10 +621,14 @@</span><br><span>         i=
f (p-&gt;answered)</span><br><span>         {</span><br><span>             =
results[i]=2Eresponded =3D true;</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+            results[i]=2Ertt_ms =3D p-&gt;rtt_ms;</span><br><s=
pan>             results[i]=2Ereply =3D p-&gt;reply;</span><br><span>      =
       responded++;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-  =
          msg(D_LOW, &quot;server-probe: %s:%s answered (priority %d, weigh=
t %d)&quot;, ce-&gt;remote,</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-                ce-&gt;remote_port, p-&gt;reply=2Epriority, p-&gt;rep=
ly=2Eweight);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
      msg(D_LOW,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
             &quot;server-probe: %s:%s answered (priority %d, weight %d, ma=
x-latency-diff %d ms,&quot;</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+                &quot; rtt %u ms)&quot;,</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+                ce-&gt;remote, ce-&gt;remote_p=
ort, p-&gt;reply=2Epriority, p-&gt;reply=2Eweight,</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+                p-&gt;reply=2Emax_latency_di=
ff, p-&gt;rtt_ms);</span><br><span>         }</span><br><span>         else=
</span><br><span>         {</span><br><span>@@ -707,11 +718,10 @@</span><br=
><span>     }</span><br><span>     l-&gt;probed =3D true;</span><br><span> =
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    /* Rank best-firs=
t and reorder the connection list accordingly=2E Without a</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-     * round-trip time every responder=
 is a candidate, so the margin is moot=2E */</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    /* Rank best-first and reorder the connection =
list accordingly=2E */</span><br><span>     int probed;</span><br><span>   =
  const int responded =3D probe_collect_results(l, &amp;run, probe_of, resu=
lts, &amp;probed);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   =
 probe_rank_results(results, l-&gt;len, -1, get_random);</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    probe_rank_results(results, l-&gt;=
len, c-&gt;options=2Eserver_probe_latency_margin, get_random);</span><br><s=
pan>     probe_apply_order(l, results, &amp;gc);</span><br><span> </span><b=
r><span>     msg(M_INFO, &quot;server-probe: %d of %d probed remote(s) answ=
ered; %s&quot;, responded, probed,</span><br></pre><p>To view, visit <a hre=
f=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1748?usp=3Demail">change 17=
48</a>=2E To unsubscribe, or for help writing mail filters, visit <a href=
=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p=
><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscop=
e itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link ite=
mprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1748?usp=
=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<=
div style=3D"display:none"> Gerrit-MessageType: newpatchset </div>
<div sty=
le=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:n=
one"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Chan=
ge-Id: I375a41749060b7d006647bc27002c55436c8a8bb </div>
<div style=3D"displ=
ay:none"> Gerrit-Change-Number: 1748 </div>
<div style=3D"display:none"> Ge=
rrit-PatchSet: 35 </div>
<div style=3D"display:none"> Gerrit-Owner: Lev Sti=
pakov &lt;lstipakov@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Ger=
rit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div s=
tyle=3D"display:none"> Gerrit-Reviewer: Ralf Lici &lt;ralf@mandelbit=2Ecom&=
gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvp=
n-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> G=
errit-Attention: Ralf Lici &lt;ralf@mandelbit=2Ecom&gt; </div>
<div style=
=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=
=2Eorg&gt; </div>

</body></html>
--TtATcVOO6n0=--


--===============7415106559579352333==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============7415106559579352333==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============7415106559579352333==--

