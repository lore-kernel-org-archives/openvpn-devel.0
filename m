Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48BA9606A31A
	for <openvpn-devel@archiver.kernel.org>; Fri, 11 Dec 2026 14:14:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=b/QPb0VB;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=STOwXXN4;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Jy7i889u;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=GfcBw6Yi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=cuaMFrbk87v351xMifKvHfThb8kQpPYm+2+DLGvDXvk=; b=b/QPb0VBHo8uhylkKbOZEcfHDV
	Nc8QHoqRJLbiY53aRxBn+LvtYXOVUuXEzD5B5/Q6m1qMfb/608wZIWH4zRGw+RttXTS6vwbkT5bWd
	TCpu+gg20/YsoiLQg0pYvGhQYYjLeJiIbvWlS9x14Ebp/UdavyCOzIQ/XnwD05pSwits=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xc1O3-0000000053n-2xz8;
	Fri, 11 Dec 2026 14:14:15 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xc1O2-0000000053g-1vHD
 for openvpn-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 14:14:14 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=+IIIDKe7LXTuRM0QdgYZdHEaIAm6leFElqapfpsoLVE=; b=STOwXXN4tPJFsP8+OoND/IYTgy
 Dbyg6Yz7/B1pO/EU8kmq+SeiBQm87RTXNQG2hHNb/woTb0vIBvjle86c6E2s8/FojN9gokPBPdyy8
 CfN9ota7AmwI1m9F6WJxhX8P2cSWwunnY9VdrbFMOCAacScmFSfm4t1QBWWR/h97cMzI=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=+IIIDKe7LXTuRM0QdgYZdHEaIAm6leFElqapfpsoLVE=; b=Jy7i889uPFJyuU/nh1quC/vZpr
 1LltIvFvwDYcgnlAi23w1Fv82dj5OeSxL4yz5L4U57Bip5hYF7nKiHbfc3pGsC453wy8Jwm66rE1K
 dmEs/3Yk2mISGM8a7P+xuhW8y7lOFSXJWAEUWS+FZRyahNmRMuPQpASFMpaDYai8Xcjk=;
Received: from mail-wr1-f50.google.com ([209.85.221.50])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xc1O0-000000000sa-0F27 for openvpn-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 14:14:14 +0000
Received: by mail-wr1-f50.google.com with SMTP id
 ffacd0b85a97d-491f34b4e0fso307473f8f.2
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 11 Dec 2026 06:14:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796998445; x=1797603245; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=+IIIDKe7LXTuRM0QdgYZdHEaIAm6leFElqapfpsoLVE=;
 b=GfcBw6YiHNWJgE9AKP6PgKY6156SWmpfljChG3ISDc/aj+05U9FoX+8Pj347zJ1nii
 MAh+I27Ya7NsbqEqt0U6V7XZlAsIYaXoCGPBfKFV0XcmrBWBM8WVnrUtedJm+txyuQLA
 Z3vvbSOqya8BAuDKi7SZPpznSRuf+mfDJPzTTsQpHrSVas58eveX/jj/QjOND54qyITM
 /ofFmDsvhouhM6TijwLVq6c2bxKww4u3by8ujWlIzZY+wl+oTgqX3mRNlb4exDF1ntfA
 ferFwAObUEIJ7B+6OPZff+NWGbF+CW2I7pv37U+XwAowPjJHB8dR1euyKXEdphadXlcV
 G/Uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796998445; x=1797603245;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=+IIIDKe7LXTuRM0QdgYZdHEaIAm6leFElqapfpsoLVE=;
 b=WuKuiN2H9GBUSE/gYuEwY/ctvY8cNW/9gvge8uttgZssyWWhCz/SMMwrg46ZECaA/D
 J/8bKF2nel3VFuWzd7C6hkvRlCjdHgzyWeYSev8GCLrQkU5nnMmDDtRw0SfM1Eg6i1Ls
 QFdJlWucITs6mBSnJTqd5nRnrLvNpwQSA9uAF8xGrt819Vr3G1X4nE85JkkZII94bTnO
 PIkFn+kWV3CkOAKMa9kwtkg69xmND4oYy7Df0k3gEyjazSopY76qxLWiXnxKIrq8zTM1
 YShnHaEOEo4zI+akNXnkMkpwRImxQLwgqODVG+Gmg+oxGDm6UUZVDwQRRPmy7KrCB9Nj
 xLSA==
X-Gm-Message-State: AB4q+uEnUJ2H6lD9GUn2uwoMXD0qhXOd/gpxmRLbQ7xuCnEE53579zN8
 2rAlcYJvrYeUiKm930j8nUJL6u+yGSCg6tWEFKKYbPD4imw9c01qjrKkFP0ORT/mbix8FqlSQOd
 hjgN0vRoM8zhoA/lRxOsy2rnQntGaik73b7nxzeljzddOLnjBVJT6OY6n8IjXyefWv3cn
X-Gm-Gg: AZFdTZc6ns6uc3E+5bqKanQ9D5R7dAU0xJ02EyBxkN9rNjl1DNAAD+JuTS/NYGR3Baz
 P23cvOBsTME8OjLlgAfoSGSJarZK8ENHsmDP3+O5eVFS+OaFtXxJ89mZEfCaRc2z47kv9AgAMae
 cnI4DNDGCNHgEBBRpsLHHH/FQh9JOs5GCXELLoPPXcJS2naceV/dpFMIgTNlonOA2jP6pom4kEf
 Cr04dfs8ibNyr2yREhRwnDR9cVmqsVmNJPnMoKig5Ocj/mpw8DBAdZhJKZ5ZtI+SxETz5bMAFBM
 XVbs5gOFRdmTu/68Ep5+BrCYmIEfGq7NBE/pDPZ9dL7FrA6JdO1ot/+RLSyjuLXu4x97+Hx99fH
 Ij4r9/UqYoWXzW8al4Swq87pOEllqWrtLUzqzrMz6/aVQKNPHYUB5C1WF+aiCFubX1dZjc8V8QM
 01+98YIgDNMGz04bWlF6zw5F4ifVyBFyJAXqdGbqJjT9IwIf3V/s50SH6xTZzpyG2W096SSM+Ix
 mJGCrWtEPkakaTWuL1DTmPzVmnBKTOajm0IQ8LiDt6jWFM17LG13Jf/u2ulTV7Oi+hPYCCNKvn5
 aneY7yatRJwzMPdcxSbn3QNQHeBhgMP0f1uwIB0ZESO/xQkvcWuTpapGkf8of3kPE9STbmcecda
 XOxoP9to6N0w06oE6e3SBlZD/2UKB7CiUClKVpmHoz3md3Tr5dLOJ92QWEBtH8Vm8YI+WkKtit4
 NxzxDiPBkL4nBtKnzCw1a9McLQ2Szgy7OsCQl9
X-Received: by 2002:adf:fc91:0:b0:4d1:73e9:44c2 with SMTP id
 ffacd0b85a97d-4e33e2bf711mr4018878f8f.54.1796998445041; 
 Fri, 11 Dec 2026 06:14:05 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e341e7a13bsm5538583f8f.23.2026.12.11.06.14.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 06:14:04 -0800 (PST)
X-Google-Original-From: "Lev Stipakov (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 11 Dec 2026 14:13:59 +0000
To: Ralf Lici <ralf@mandelbit.com>,
	Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 32
X-Gerrit-Change-Id: I375a41749060b7d006647bc27002c55436c8a8bb
X-Gerrit-Change-Number: 1748
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/1748?usp=email>
X-Gerrit-Commit: d40262b462859db5bdf379c8fa141bf011e595ef
In-Reply-To: <gerrit.1782719911000.I375a41749060b7d006647bc27002c55436c8a8bb@gerrit.openvpn.net>
References: <gerrit.1782719911000.I375a41749060b7d006647bc27002c55436c8a8bb@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzgyNzE5OTExMDAwLkkzNzVhNDE3NDkwNjBiN2QwMDY2NDdiYzI3MDAyYzU1NDM2YzhhOGJiQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <2f739e62ebb4d06f81c3edd8544a8d9321e52092-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xc1O0-000000000sa-0F27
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
Content-Type: multipart/mixed; boundary="===============2240239989770159913=="
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2240239989770159913==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="hzJD+JsCtFk="; charset=UTF-8

--hzJD+JsCtFk=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Lev Stipakov, Ralf Lici=
=2E

Hello Arne Schwabe, Ralf Lici, 

I'd like you to reexamine a change=2E=
 Please visit

    https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1748?usp=3Dem=
ail

to look at the new patch set (#32)=2E


Change subject: probe: Measure=
 probe RTT and add max-latency-diff to --server-probe
=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

probe: Measure probe RTT and add m=
ax-latency-diff to --server-probe

So far every responder was a candidate a=
nd the order within a priority
group was weighted-random alone=2E

Record w=
hen each probe goes out and measure a reply's round-trip time
from it=2E A =
reply names its probe by request_id, so entries sharing a
probe share its R=
TT=2E The time runs up to when the client reads the
reply: it compares serv=
ers, it is not a network measurement=2E

probe_rank_results() now gets the =
RTTs: within a priority group, the
responders within the latency margin of =
the fastest are the candidates
and compete on weight, the slower ones follo=
w by RTT=2E The margin is the
new optional --server-probe argument, max-lat=
ency-diff (0 to 65535 ms),
else the one the fastest server of the group adv=
ertises, as the spec
describes=2E The RTT and the advertised margin are log=
ged at verb 4=2E

Change-Id: I375a41749060b7d006647bc27002c55436c8a8bb
Sign=
ed-off-by: Lev Stipakov <lev@openvpn=2Enet>
---
M doc/man-sections/client-o=
ptions=2Erst
M src/openvpn/options=2Ec
M src/openvpn/options=2Eh
M src/open=
vpn/probe_client=2Ec
4 files changed, 49 insertions(+), 20 deletions(-)


 =
 git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/48/1748/3=
2

diff --git a/doc/man-sections/client-options=2Erst b/doc/man-sections/cl=
ient-options=2Erst
index 692d9b1=2E=2E4bda19e 100644
--- a/doc/man-sections=
/client-options=2Erst
+++ b/doc/man-sections/client-options=2Erst
@@ -601,1=
5 +601,19 @@
   seconds for a response before trying the next server=2E The=
 default value
   is :code:`120`=2E This timeout includes proxy and TCP con=
nect timeouts=2E
 
---server-probe
+--server-probe [max-latency-diff]
   Be=
fore the first connection attempt, probe the configured UDP remotes
   out-=
of-band and reorder the connection list based on the replies=2E
 
   A smal=
l probe message is sent to the first resolved address of each UDP
-  remote=
, and each answering server replies with its advertised priority
-  and wei=
ght=2E Servers that answered are tried before those that did not,
-  groupe=
d by priority (lowest first); within a priority group, servers are
-  picke=
d by weighted-random selection, as in DNS SRV records=2E All other
+  remot=
e, and each answering server replies with its advertised priority,
+  weigh=
t and latency margin=2E Servers that answered are tried before those
+  tha=
t did not, grouped by priority (lowest first)=2E Within a priority
+  group=
, the servers whose round-trip time is within ``max-latency-diff``
+  milli=
seconds of the fastest one are picked by weighted-random selection,
+  as i=
n DNS SRV records, and the slower ones follow in round-trip-time
+  order=
=2E Without ``max-latency-diff`` (0 to 65535), the margin advertised
+  by =
the fastest server of a group applies to that group=2E All other
   remotes=
, including TCP ones and those behind a SOCKS proxy, follow in
   their con=
figured order=2E
 
diff --git a/src/openvpn/options=2Ec b/src/openvpn/optio=
ns=2Ec
index fd5a76f=2E=2Ec5221fe 100644
--- a/src/openvpn/options=2Ec
+++ =
b/src/openvpn/options=2Ec
@@ -836,6 +836,7 @@
     o->route_default_table_i=
d =3D NET_ROUTE_TABLE_DEFAULT;
     o->route_delay_window =3D 30;
     o->r=
esolve_retry_seconds =3D RESOLV_RETRY_INFINITE;
+    o->server_probe_latenc=
y_margin =3D -1;
     o->resolve_in_advance =3D false;
     o->proto_force =
=3D -1;
     o->occ =3D true;
@@ -4937,9 +4938,19 @@
         VERIFY_PERMIS=
SION(OPT_P_GENERAL);
         options->mtu_test =3D true;
     }
-    else =
if (streq(p[0], "server-probe") && !p[1])
+    else if (streq(p[0], "server=
-probe") && !p[2])
     {
         VERIFY_PERMISSION(OPT_P_GENERAL);
+     =
   if (p[1])
+        {
+            int margin;
+            if (!atoi_con=
strained(p[1], &margin, "server-probe max-latency-diff", 0, UINT16_MAX,
+  =
                                msglevel))
+            {
+                =
goto err;
+            }
+            options->server_probe_latency_margin =
=3D margin;
+        }
         options->server_probe =3D true;
     }
    =
 else if (streq(p[0], "nice") && p[1] && !p[2])
diff --git a/src/openvpn/op=
tions=2Eh b/src/openvpn/options=2Eh
index 0306a6c=2E=2Ec8a32e8 100644
--- a=
/src/openvpn/options=2Eh
+++ b/src/openvpn/options=2Eh
@@ -341,7 +341,8 @@
=
 
     bool mtu_test;
 
-    bool server_probe; /* client: probe remotes (-=
-server-probe) and connect best-first */
+    bool server_probe;           =
    /* client: probe remotes (--server-probe) and connect best-first */
+  =
  int server_probe_latency_margin; /* --server-probe max-latency-diff in ms=
, or -1 */
 
     bool mlock;
 
diff --git a/src/openvpn/probe_client=2Ec b=
/src/openvpn/probe_client=2Ec
index 72818ee=2E=2E7e43cc5 100644
--- a/src/o=
penvpn/probe_client=2Ec
+++ b/src/openvpn/probe_client=2Ec
@@ -70,11 +70,12=
 @@
 struct probe_target
 {
     struct openvpn_sockaddr dest;
-    socklen=
_t destlen;   /* 0: not resolved, not probed */
-    int sock;            /=
* index into probe_run::socks */
-    bool sent;           /* probed, by it=
s own probe or one to the same address */
-    uint64_t request_id; /* of t=
hat probe; random, so a reply cannot be forged
-                          *=
 without having seen the probe */
+    socklen_t destlen;      /* 0: not re=
solved, not probed */
+    int sock;               /* index into probe_run:=
:socks */
+    struct timeval sent_at; /* when its probe went out */
+    b=
ool sent;              /* probed, by its own probe or one to the same addre=
ss */
+    uint64_t request_id;    /* of that probe; random, so a reply can=
not be forged
+                             * without having seen the probe=
 */
 };
 
 /* A probe socket, bound as the connection socket of the remotes=
 it probes
@@ -209,6 +210,7 @@
         return false;
     }
     openvpn_g=
ettimeofday(&run->last_send, NULL);
+    t->sent_at =3D run->last_send;
   =
  return true;
 }
 
@@ -291,8 +293,10 @@
 }
 
 /* Record a received datagra=
m if it answers one of our probes from the address
- * that probe went to=
=2E Several entries can resolve to that address; each takes
- * the reply=
=2E Returns how many entries it answered=2E */
+ * that probe went to, with=
 the round-trip time of that probe=2E Several entries
+ * can resolve to th=
at address; each takes the reply=2E The time runs up to when
+ * we read th=
e reply: it compares servers, it is not a network measurement=2E
+ * Return=
s how many entries it answered=2E */
 static int
 probe_handle_reply(struct=
 probe_run *run, const uint8_t *data, int len,
                    const st=
ruct openvpn_sockaddr *from, const struct probe_target *targets,
@@ -306,6 =
+310,9 @@
         return 0;
     }
 
+    struct timeval arrival;
+    ope=
nvpn_gettimeofday(&arrival, NULL);
+
     /* Entries sharing a probe carry =
its request_id, so they all match=2E */
     int answered =3D 0;
     for (=
int j =3D 0; j < n; j++)
@@ -313,14 +320,16 @@
         if (targets[j]=2Ese=
nt && !results[j]=2Eresponded && targets[j]=2Erequest_id =3D=3D reply=2Ereq=
uest_id
             && addr_port_match(from, &targets[j]=2Edest))
        =
 {
+            const int rtt_us =3D tv_subtract(&arrival, &targets[j]=2Ese=
nt_at, PROBE_WINDOW_MS / 1000 + 1);
             results[j]=2Eresponded =3D=
 true;
+            results[j]=2Ertt_ms =3D (unsigned int)max_int(rtt_us, 0=
) / 1000;
             results[j]=2Ereply =3D reply;
             answered+=
+;
         }
     }
     if (answered && !run->got_reply)
     {
-        =
openvpn_gettimeofday(&run->first_reply, NULL);
+        run->first_reply =
=3D arrival;
         run->got_reply =3D true;
     }
     return answered;=

@@ -416,7 +425,9 @@
         {
             targets[i]=2Esent =3D true;
  =
           targets[i]=2Erequest_id =3D targets[owner]=2Erequest_id;
+      =
      targets[i]=2Esent_at =3D targets[owner]=2Esent_at;
             resul=
ts[i]=2Eresponded =3D results[owner]=2Eresponded;
+            results[i]=
=2Ertt_ms =3D results[owner]=2Ertt_ms;
             results[i]=2Ereply =3D =
results[owner]=2Ereply;
             pending +=3D results[i]=2Eresponded ? =
0 : 1;
             continue;
@@ -592,8 +603,11 @@
         if (results[i]=
=2Eresponded)
         {
             responded++;
-            msg(D_LOW, =
"server-probe: %s:%s answered (priority %d, weight %d)", ce->remote,
-     =
           ce->remote_port, results[i]=2Ereply=2Epriority, results[i]=2Erep=
ly=2Eweight);
+            msg(D_LOW,
+                "server-probe: %s:%s=
 answered (priority %d, weight %d, max-latency-diff %d ms,"
+              =
  " rtt %u ms)",
+                ce->remote, ce->remote_port, results[i]=
=2Ereply=2Epriority, results[i]=2Ereply=2Eweight,
+                results[=
i]=2Ereply=2Emax_latency_diff, results[i]=2Ertt_ms);
         }
         el=
se if (targets[i]=2Esent)
         {
@@ -609,9 +623,8 @@
             PROBE=
_WAVE_MAX);
     }
 
-    /* Rank best-first and reorder the connection lis=
t accordingly=2E Without a
-     * round-trip time every responder is a can=
didate, so the margin is moot=2E */
-    probe_rank_results(results, l->len=
, -1, get_random);
+    /* Rank best-first and reorder the connection list =
accordingly=2E */
+    probe_rank_results(results, l->len, c->options=2Eser=
ver_probe_latency_margin, get_random);
     probe_apply_order(l, results, &=
gc);
 
     msg(M_INFO, "server-probe: %d of %d probed remote(s) answered; =
connecting best-first",

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/1748?usp=3Demail
To unsubscribe, or for help writing mail filte=
rs, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-Messa=
geType: newpatchset
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Ch=
ange-Id: I375a41749060b7d006647bc27002c55436c8a8bb
Gerrit-Change-Number: 17=
48
Gerrit-PatchSet: 32
Gerrit-Owner: Lev Stipakov <lstipakov@gmail=2Ecom>
G=
errit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: =
Ralf Lici <ralf@mandelbit=2Ecom>
Gerrit-CC: openvpn-devel <openvpn-devel@li=
sts=2Esourceforge=2Enet>
Gerrit-Attention: Ralf Lici <ralf@mandelbit=2Ecom>=

Gerrit-Attention: Lev Stipakov <lstipakov@gmail=2Ecom>
Gerrit-Attention: A=
rne Schwabe <arne-openvpn@rfc2549=2Eorg>

--hzJD+JsCtFk=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Lev Stipakov, Ralf Lici=2E </p>
<p>Lev =
Stipakov <strong>uploaded patch set #32</strong> to this change=2E</p><p><a=
 href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1748?usp=3Demail">View =
Change</a></p><pre class=3D"blocks" style=3D"font-family: monospace,monospa=
ce; white-space: pre-wrap;">probe: Measure probe RTT and add max-latency-di=
ff to --server-probe<br><br>So far every responder was a candidate and the =
order within a priority<br>group was weighted-random alone=2E<br><br>Record=
 when each probe goes out and measure a reply&#39;s round-trip time<br>from=
 it=2E A reply names its probe by request_id, so entries sharing a<br>probe=
 share its RTT=2E The time runs up to when the client reads the<br>reply: i=
t compares servers, it is not a network measurement=2E<br><br>probe_rank_re=
sults() now gets the RTTs: within a priority group, the<br>responders withi=
n the latency margin of the fastest are the candidates<br>and compete on we=
ight, the slower ones follow by RTT=2E The margin is the<br>new optional --=
server-probe argument, max-latency-diff (0 to 65535 ms),<br>else the one th=
e fastest server of the group advertises, as the spec<br>describes=2E The R=
TT and the advertised margin are logged at verb 4=2E<br><br>Change-Id: I375=
a41749060b7d006647bc27002c55436c8a8bb<br>Signed-off-by: Lev Stipakov &lt;le=
v@openvpn=2Enet&gt;<br>---<br>M doc/man-sections/client-options=2Erst<br>M =
src/openvpn/options=2Ec<br>M src/openvpn/options=2Eh<br>M src/openvpn/probe=
_client=2Ec<br>4 files changed, 49 insertions(+), 20 deletions(-)<br><br></=
pre><pre class=3D"blocks" style=3D"font-family: monospace,monospace; white-=
space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/=
changes/48/1748/32</pre><pre style=3D"font-family: monospace,monospace; whi=
te-space: pre-wrap;"><span>diff --git a/doc/man-sections/client-options=2Er=
st b/doc/man-sections/client-options=2Erst</span><br><span>index 692d9b1=2E=
=2E4bda19e 100644</span><br><span>--- a/doc/man-sections/client-options=2Er=
st</span><br><span>+++ b/doc/man-sections/client-options=2Erst</span><br><s=
pan>@@ -601,15 +601,19 @@</span><br><span>   seconds for a response before =
trying the next server=2E The default value</span><br><span>   is :code:`12=
0`=2E This timeout includes proxy and TCP connect timeouts=2E</span><br><sp=
an> </span><br><span>---server-probe</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+--server-probe [max-latency-diff]</span><br><span>   Befor=
e the first connection attempt, probe the configured UDP remotes</span><br>=
<span>   out-of-band and reorder the connection list based on the replies=
=2E</span><br><span> </span><br><span>   A small probe message is sent to t=
he first resolved address of each UDP</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-  remote, and each answering server replies with its advert=
ised priority</span><br><span style=3D"color: hsl(0, 100%, 40%);">-  and we=
ight=2E Servers that answered are tried before those that did not,</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-  grouped by priority (lowest =
first); within a priority group, servers are</span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-  picked by weighted-random selection, as in DNS SRV=
 records=2E All other</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+  remote, and each answering server replies with its advertised priority,=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  weight and latenc=
y margin=2E Servers that answered are tried before those</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+  that did not, grouped by priority (l=
owest first)=2E Within a priority</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+  group, the servers whose round-trip time is within ``max-la=
tency-diff``</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  milli=
seconds of the fastest one are picked by weighted-random selection,</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+  as in DNS SRV records, an=
d the slower ones follow in round-trip-time</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+  order=2E Without ``max-latency-diff`` (0 to 65535=
), the margin advertised</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+  by the fastest server of a group applies to that group=2E All other<=
/span><br><span>   remotes, including TCP ones and those behind a SOCKS pro=
xy, follow in</span><br><span>   their configured order=2E</span><br><span>=
 </span><br><span>diff --git a/src/openvpn/options=2Ec b/src/openvpn/option=
s=2Ec</span><br><span>index fd5a76f=2E=2Ec5221fe 100644</span><br><span>---=
 a/src/openvpn/options=2Ec</span><br><span>+++ b/src/openvpn/options=2Ec</s=
pan><br><span>@@ -836,6 +836,7 @@</span><br><span>     o-&gt;route_default_=
table_id =3D NET_ROUTE_TABLE_DEFAULT;</span><br><span>     o-&gt;route_dela=
y_window =3D 30;</span><br><span>     o-&gt;resolve_retry_seconds =3D RESOL=
V_RETRY_INFINITE;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  o-&gt;server_probe_latency_margin =3D -1;</span><br><span>     o-&gt;reso=
lve_in_advance =3D false;</span><br><span>     o-&gt;proto_force =3D -1;</s=
pan><br><span>     o-&gt;occ =3D true;</span><br><span>@@ -4937,9 +4938,19 =
@@</span><br><span>         VERIFY_PERMISSION(OPT_P_GENERAL);</span><br><sp=
an>         options-&gt;mtu_test =3D true;</span><br><span>     }</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-    else if (streq(p[0], &quot;=
server-probe&quot;) &amp;&amp; !p[1])</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    else if (streq(p[0], &quot;server-probe&quot;) &amp;&=
amp; !p[2])</span><br><span>     {</span><br><span>         VERIFY_PERMISSI=
ON(OPT_P_GENERAL);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
       if (p[1])</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
     {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            i=
nt margin;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+         =
   if (!atoi_constrained(p[1], &amp;margin, &quot;server-probe max-latency-=
diff&quot;, 0, UINT16_MAX,</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+                                  msglevel))</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+            {</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+                goto err;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+            }</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+            options-&gt;server_probe_latency_ma=
rgin =3D margin;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
     }</span><br><span>         options-&gt;server_probe =3D true;</span><b=
r><span>     }</span><br><span>     else if (streq(p[0], &quot;nice&quot;) =
&amp;&amp; p[1] &amp;&amp; !p[2])</span><br><span>diff --git a/src/openvpn/=
options=2Eh b/src/openvpn/options=2Eh</span><br><span>index 0306a6c=2E=2Ec8=
a32e8 100644</span><br><span>--- a/src/openvpn/options=2Eh</span><br><span>=
+++ b/src/openvpn/options=2Eh</span><br><span>@@ -341,7 +341,8 @@</span><br=
><span> </span><br><span>     bool mtu_test;</span><br><span> </span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">-    bool server_probe; /* client: =
probe remotes (--server-probe) and connect best-first */</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    bool server_probe;               /=
* client: probe remotes (--server-probe) and connect best-first */</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    int server_probe_latency=
_margin; /* --server-probe max-latency-diff in ms, or -1 */</span><br><span=
> </span><br><span>     bool mlock;</span><br><span> </span><br><span>diff =
--git a/src/openvpn/probe_client=2Ec b/src/openvpn/probe_client=2Ec</span><=
br><span>index 72818ee=2E=2E7e43cc5 100644</span><br><span>--- a/src/openvp=
n/probe_client=2Ec</span><br><span>+++ b/src/openvpn/probe_client=2Ec</span=
><br><span>@@ -70,11 +70,12 @@</span><br><span> struct probe_target</span><=
br><span> {</span><br><span>     struct openvpn_sockaddr dest;</span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">-    socklen_t destlen;   /* 0: not=
 resolved, not probed */</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-    int sock;            /* index into probe_run::socks */</span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-    bool sent;           /* probed,=
 by its own probe or one to the same address */</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-    uint64_t request_id; /* of that probe; random=
, so a reply cannot be forged</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-                          * without having seen the probe */</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    socklen_t destlen;    =
  /* 0: not resolved, not probed */</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    int sock;               /* index into probe_run::socks =
*/</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct timeva=
l sent_at; /* when its probe went out */</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    bool sent;              /* probed, by its own prob=
e or one to the same address */</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    uint64_t request_id;    /* of that probe; random, so a repl=
y cannot be forged</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
                            * without having seen the probe */</span><br><s=
pan> };</span><br><span> </span><br><span> /* A probe socket, bound as the =
connection socket of the remotes it probes</span><br><span>@@ -209,6 +210,7=
 @@</span><br><span>         return false;</span><br><span>     }</span><br=
><span>     openvpn_gettimeofday(&amp;run-&gt;last_send, NULL);</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    t-&gt;sent_at =3D run-&gt;l=
ast_send;</span><br><span>     return true;</span><br><span> }</span><br><s=
pan> </span><br><span>@@ -291,8 +293,10 @@</span><br><span> }</span><br><sp=
an> </span><br><span> /* Record a received datagram if it answers one of ou=
r probes from the address</span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">- * that probe went to=2E Several entries can resolve to that address; e=
ach takes</span><br><span style=3D"color: hsl(0, 100%, 40%);">- * the reply=
=2E Returns how many entries it answered=2E */</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+ * that probe went to, with the round-trip time =
of that probe=2E Several entries</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+ * can resolve to that address; each takes the reply=2E The ti=
me runs up to when</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
* we read the reply: it compares servers, it is not a network measurement=
=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * Returns how m=
any entries it answered=2E */</span><br><span> static int</span><br><span> =
probe_handle_reply(struct probe_run *run, const uint8_t *data, int len,</sp=
an><br><span>                    const struct openvpn_sockaddr *from, const=
 struct probe_target *targets,</span><br><span>@@ -306,6 +310,9 @@</span><b=
r><span>         return 0;</span><br><span>     }</span><br><span> </span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    struct timeval arrival;=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    openvpn_gettime=
ofday(&amp;arrival, NULL);</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+</span><br><span>     /* Entries sharing a probe carry its request_i=
d, so they all match=2E */</span><br><span>     int answered =3D 0;</span><=
br><span>     for (int j =3D 0; j &lt; n; j++)</span><br><span>@@ -313,14 +=
320,16 @@</span><br><span>         if (targets[j]=2Esent &amp;&amp; !result=
s[j]=2Eresponded &amp;&amp; targets[j]=2Erequest_id =3D=3D reply=2Erequest_=
id</span><br><span>             &amp;&amp; addr_port_match(from, &amp;targe=
ts[j]=2Edest))</span><br><span>         {</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+            const int rtt_us =3D tv_subtract(&amp;arr=
ival, &amp;targets[j]=2Esent_at, PROBE_WINDOW_MS / 1000 + 1);</span><br><sp=
an>             results[j]=2Eresponded =3D true;</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+            results[j]=2Ertt_ms =3D (unsigned =
int)max_int(rtt_us, 0) / 1000;</span><br><span>             results[j]=2Ere=
ply =3D reply;</span><br><span>             answered++;</span><br><span>   =
      }</span><br><span>     }</span><br><span>     if (answered &amp;&amp;=
 !run-&gt;got_reply)</span><br><span>     {</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-        openvpn_gettimeofday(&amp;run-&gt;first_reply=
, NULL);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        run=
-&gt;first_reply =3D arrival;</span><br><span>         run-&gt;got_reply =
=3D true;</span><br><span>     }</span><br><span>     return answered;</spa=
n><br><span>@@ -416,7 +425,9 @@</span><br><span>         {</span><br><span>=
             targets[i]=2Esent =3D true;</span><br><span>             targe=
ts[i]=2Erequest_id =3D targets[owner]=2Erequest_id;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+            targets[i]=2Esent_at =3D targ=
ets[owner]=2Esent_at;</span><br><span>             results[i]=2Eresponded =
=3D results[owner]=2Eresponded;</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+            results[i]=2Ertt_ms =3D results[owner]=2Ertt_ms;</s=
pan><br><span>             results[i]=2Ereply =3D results[owner]=2Ereply;</=
span><br><span>             pending +=3D results[i]=2Eresponded ? 0 : 1;</s=
pan><br><span>             continue;</span><br><span>@@ -592,8 +603,11 @@</=
span><br><span>         if (results[i]=2Eresponded)</span><br><span>       =
  {</span><br><span>             responded++;</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-            msg(D_LOW, &quot;server-probe: %s:%s an=
swered (priority %d, weight %d)&quot;, ce-&gt;remote,</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-                ce-&gt;remote_port, results=
[i]=2Ereply=2Epriority, results[i]=2Ereply=2Eweight);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+            msg(D_LOW,</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+                &quot;server-probe: %s=
:%s answered (priority %d, weight %d, max-latency-diff %d ms,&quot;</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+                &quot; rtt =
%u ms)&quot;,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
          ce-&gt;remote, ce-&gt;remote_port, results[i]=2Ereply=2Epriority,=
 results[i]=2Ereply=2Eweight,</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+                results[i]=2Ereply=2Emax_latency_diff, results[i]=
=2Ertt_ms);</span><br><span>         }</span><br><span>         else if (ta=
rgets[i]=2Esent)</span><br><span>         {</span><br><span>@@ -609,9 +623,=
8 @@</span><br><span>             PROBE_WAVE_MAX);</span><br><span>     }</=
span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-    /=
* Rank best-first and reorder the connection list accordingly=2E Without a<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-     * round-trip time=
 every responder is a candidate, so the margin is moot=2E */</span><br><spa=
n style=3D"color: hsl(0, 100%, 40%);">-    probe_rank_results(results, l-&g=
t;len, -1, get_random);</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    /* Rank best-first and reorder the connection list accordingly=2E *=
/</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    probe_rank_res=
ults(results, l-&gt;len, c-&gt;options=2Eserver_probe_latency_margin, get_r=
andom);</span><br><span>     probe_apply_order(l, results, &amp;gc);</span>=
<br><span> </span><br><span>     msg(M_INFO, &quot;server-probe: %d of %d p=
robed remote(s) answered; connecting best-first&quot;,</span><br></pre><p>T=
o view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1748?us=
p=3Demail">change 1748</a>=2E To unsubscribe, or for help writing mail filt=
ers, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">=
settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMess=
age"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/Vie=
wAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/op=
envpn/+/1748?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/=
></div></div>

<div style=3D"display:none"> Gerrit-MessageType: newpatchset=
 </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div st=
yle=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:no=
ne"> Gerrit-Change-Id: I375a41749060b7d006647bc27002c55436c8a8bb </div>
<di=
v style=3D"display:none"> Gerrit-Change-Number: 1748 </div>
<div style=3D"d=
isplay:none"> Gerrit-PatchSet: 32 </div>
<div style=3D"display:none"> Gerri=
t-Owner: Lev Stipakov &lt;lstipakov@gmail=2Ecom&gt; </div>
<div style=3D"di=
splay:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&g=
t; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Ralf Lici &lt;ralf@=
mandelbit=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-=
devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"=
display:none"> Gerrit-Attention: Ralf Lici &lt;ralf@mandelbit=2Ecom&gt; </d=
iv>
<div style=3D"display:none"> Gerrit-Attention: Lev Stipakov &lt;lstipak=
ov@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Ar=
ne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>

</body></html>
--hzJD+JsCtFk=--


--===============2240239989770159913==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============2240239989770159913==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============2240239989770159913==--

