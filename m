Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF307606BEA7
	for <openvpn-devel@archiver.kernel.org>; Tue, 22 Dec 2026 16:10:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=MuvoWns+;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=EH4r5FcW;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=ChYqI4QW;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=E33Hw8gQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=hd+6QqCj2YoIi4ksHR1mMzN24D6YHVwW48LG8d9InQQ=; b=MuvoWns+hqXHSFguWvKdXWULkJ
	lv/fgnrTlYNAOiW0pbsCe0WjDd3Z9tg8frYytd+N9iTmHOUnfXHj9eJG2QHUQcMKFgIhmC556jrgy
	5L5BdpInGpAobUNm8+SyeeE/n88rBShwR01WXjtVA04oPf+33ROn4nERjlXvNlIozcKQ=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xg2R8-000000006my-19FU;
	Tue, 22 Dec 2026 16:10:02 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xg2Qr-000000006mX-2tyN
 for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 16:09:45 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=EnfT97nMdIiLeucrPMFlTSxwY3w6vzHg2IZOxybLkyo=; b=EH4r5FcWb+NccXFHMXLmzIWp5G
 Kt/UT0trE8WGCfkd8DgdIx8/oiRphqgD5zROVPOJF9ZidrO3yY5eZ0I0d2aD10zGSLTWtxYTdn9Pv
 JxIFX64JoHT/b0wbYFgmZBr2fhNb7BrZVXCzoqx/lkhHRPOFwyov1BgEU+ZyIDatSBvM=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=EnfT97nMdIiLeucrPMFlTSxwY3w6vzHg2IZOxybLkyo=; b=ChYqI4QWE5io0FB4f80Ru3HWmO
 acQV8tUHjwqQ7TsLdZQh9s5fvIG50Gwx0RG8GJrzP/JgpFTxgcqzHFFtd4pmqKoHFffIJrTN1m9Un
 dRATgqkf+PLrC62VLEgm0RSaR4AUdSzHnk68i/Wpvu/jkLiQhSNDA/5xAc5fdJLCl9jU=;
Received: from mail-wm1-f51.google.com ([209.85.128.51])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xg2Ql-0000000072L-1Ols for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 16:09:45 +0000
Received: by mail-wm1-f51.google.com with SMTP id
 5b1f17b1804b1-4a2000d5fb1so5574965e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 22 Dec 2026 08:09:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797955773; x=1798560573; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=EnfT97nMdIiLeucrPMFlTSxwY3w6vzHg2IZOxybLkyo=;
 b=E33Hw8gQljwNcRSNWT/NkaBSlCvTMZrq0Dze+gw8HAQuxVXHL+8aYMUv0o8B4gMaHD
 F91Y/p7m6uIzD1gu5ju7v+jRE1NxhpF0ipQTy7tFI/nfCl2T/6bxEKWssffoAMzvf7ve
 mR95RRgYm8B50vnpZqR6uufh3YdCvKi2fbA2uQ3oIDYoovHHQCq/ZTz2+b9BvxBFKlYS
 5CWVgesT1Ehw42P1SVYal9Scv6JLyRlIoWZSn3JfHlr8LpnWCraCwODInEjGbOc9QVK8
 3q0mO8gDY/egRrZP/xjt9+6q3cMHIOHyG7/2wl3iKX2uAj+oM9LsMD6j/pF3Zlbwgm8P
 ebkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797955773; x=1798560573;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=EnfT97nMdIiLeucrPMFlTSxwY3w6vzHg2IZOxybLkyo=;
 b=p7AfVE5oqbDYrH1W+8PvfqyHc4mcy+bW8MdWpwaxl7iNqwtGaNxKPbqly1X6K8+47D
 luEOV7+6L0/gpzdncrtCTbiO8UdOm0tw+OrT371lZ5/+aMON/PaCnduHVNfj1M8jokEI
 xlb3EiYe/vFgnWb4BZdAmTd2OCa/VHQ+oDop43Vl/pie1+RpN3fAe/9yj335NIMTL3Pg
 GG8P7XImKurA5MSvIIk8RjmE9sU2nrCCerg8NivI44/w2vmAl+gqJFdqqhElAsKBbMQW
 s2BlZtADM70C3sZsALcnYaiOs0YJ7l3JzcwnC82n8OV+gtQgc6weBvJQ/gnWnphSPIar
 eTIA==
X-Gm-Message-State: AB4q+uEdFX2xr42tMQtl0OHrZxAGqRb/vzqsOJBq2fBsQ6oOgkZrAy/p
 7ObTJtX+QqKz8v3qiqqRa4pMPwpJBYLGdfEjPk9sGJ8h7gaItaoVbkf1AtfpcS0zR9Hxxo4c0/U
 ivqecuaX0q0SiI0ccDpT3v6Omlt2HVyTGxG18M+GvEcLjhSDVKgeLCY3idp/AqTl9ozb+
X-Gm-Gg: AZFdTZc3ywbksKEAyf7oaUBCKgUn8jxxGOM3uYrKwj+Oz0ATAY9OmVR7IuZ19pT+s8Q
 B/w+l7pOFlJalJwOgeTYkie3GS3tik8K/7+1hRdmeJmvgtr4QpqwL29eSpXvinA1EVewySdHz3B
 uhzkpm7+A//X15kYJM0GIwkeTqirzU4A5cCZx4a14DKwFyuZe7anJMrrh/W663iebotj9NAAPi9
 KXJrIgDvoM8cL5FbWcbgm+rjVU3/1cuyPILB6/8/Ak+SRcbutnJinJkY0iZSMsHo8UlGUqWMimH
 /sp2GAAyDt2wxI5ya6ryqD8//7yDsRaJN/lvd2uQ3xaY/RBfZgx/z1Qf8by11LXMAL+iXDsHrwz
 8XlZnbvHlanu/scdp8NKuGcS2qQflNEvRHFsj2wRXW4O8BEtXemPJlxeTwXVA1Nk35E8++hHwee
 umGJ7MOdrwWQYad+wFRfmn7aI3J9LutTJv/b6qvh03LauaB3asHMP7sN5lABIxtcqXvJ0Ogsa4X
 tm2uz8/WuLOPMlLIbeOTr0behQIXq/Kd7tvXQNiCEm0sWoPWqwci7g4F5lB+L5XAW7OuakpySTN
 p6pyVD1woAOYUsM3XVu7S1OHzbT2m6IOa3yVKdGELa4cTOEgUvFcXJvSIloW+Sx+Q5DDo7BSiCP
 XxDAhFYodgcaYOGwOJLOS0df9UDy9Xo03cOQFcIR6JqQN683Da1dXS3YoqLfGMMzOPBsXxwg7Wq
 8v+LLpiXEpuNfziqQEnNmZ7eqvxw6+YeDXEDR/hDZFkJeoDX339rjgRN1/kaQ=
X-Received: by 2002:a05:600c:6016:b0:4bc:39a6:e418 with SMTP id
 5b1f17b1804b1-4bdcf8b9317mr35330485e9.28.1797955772198; 
 Tue, 22 Dec 2026 08:09:32 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdcec99e9asm54837265e9.10.2026.12.22.08.09.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 08:09:31 -0800 (PST)
X-Google-Original-From: "Lev Stipakov (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 22 Dec 2026 16:09:28 +0000
To: Steffan Karger <steffan@karger.me>, Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 7
X-Gerrit-Change-Id: I4dded6a840882d7753d71abb399e7ee4b69a959c
X-Gerrit-Change-Number: 2420
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2420?usp=email>
X-Gerrit-Commit: d624be7160f29e1172a0b9ed1e71fa6dc744494a
In-Reply-To: <gerrit.1796998439000.I4dded6a840882d7753d71abb399e7ee4b69a959c@gerrit.openvpn.net>
References: <gerrit.1796998439000.I4dded6a840882d7753d71abb399e7ee4b69a959c@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2OTk4NDM5MDAwLkk0ZGRlZDZhODQwODgyZDc3NTNkNzFhYmIzOTllN2VlNGI2OWE5NTljQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <11b0e9e78609f7bbf132b52d6d04c65fd23afc4e-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xg2Ql-0000000072L-1Ols
Subject: [Openvpn-devel] [L] Change in openvpn[master]: probe: Bind probe
 sockets like the connection socket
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
 openvpn-devel@lists.sourceforge.net, steffan@karger.me
Cc: "Lev Stipakov \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============2705734158649885168=="
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,
	SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2705734158649885168==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="zwLCVBd2qCA="; charset=UTF-8

--zwLCVBd2qCA=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Lev Stipakov=2E

Hello =
Arne Schwabe, Steffan Karger, 

I'd like you to reexamine a change=2E Pleas=
e visit

    https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2420?usp=3Demail

t=
o look at the new patch set (#7)=2E

The change is no longer submittable: c=
hecks~ChecksSubmitRule is unsatisfied now=2E


Change subject: probe: Bind =
probe sockets like the connection socket
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E

probe: Bind probe sockets like the connection =
socket

A remote whose connection binds locally (--local, --lport, --bind, =
or
the default without --client/--pull/--nobind) disabled probing for the
w=
hole list, since the probe would leave from a different source=2E

Bind eac=
h probe socket to the address and port the connection socket
will use, so t=
he probe passes the same firewall and NAT=2E There is one
probe socket per =
address family and local binding, and a reply only
counts on the socket its=
 probe left from=2E IPv6 ones are IPv6-only, so
they can share a port with =
an IPv4 one=2E If a bind fails, those remotes
are not probed; the rest are=
=2E All are closed before the connection
socket binds=2E

link_socket_local=
_endpoint() takes the local address and port, with
--lport in a connection =
block taking precedence over the global one,
out of link_socket_init_phase1=
(), so the probes use the same rule=2E

A reply that arrives after the prob=
e socket closed reaches the
connection socket bound to the same port, usual=
ly from another server
than the one being connected to=2E With --server-pro=
be it is dropped
quietly before the source address check, until replies are=
 used to
continue the handshake=2E

Change-Id: I4dded6a840882d7753d71abb399=
e7ee4b69a959c
Signed-off-by: Lev Stipakov <lev@openvpn=2Enet>
---
M doc/man=
-sections/client-options=2Erst
M src/openvpn/forward=2Ec
M src/openvpn/prob=
e_client=2Ec
M src/openvpn/socket=2Ec
M src/openvpn/socket=2Eh
5 files chan=
ged, 298 insertions(+), 165 deletions(-)


  git pull ssh://gerrit=2Eopenvp=
n=2Enet:29418/openvpn refs/changes/20/2420/7

diff --git a/doc/man-sections=
/client-options=2Erst b/doc/man-sections/client-options=2Erst
index 4960308=
=2E=2Edd4b283 100644
--- a/doc/man-sections/client-options=2Erst
+++ b/doc/=
man-sections/client-options=2Erst
@@ -614,14 +614,16 @@
   their configured=
 order=2E A reply counts only if it comes from the address
   and port the =
probe went to=2E
 
+  If the connection to a remote binds locally (``--loca=
l``, ``--lport``,
+  ``--bind``, or the default without ``--client``, ``--p=
ull`` or
+  ``--nobind``), its probe is sent from the same address and port=
=2E
+
   No remote is probed if any UDP remote uses control-channel wrappin=
g
   (``--tls-auth``, ``--tls-crypt`` or ``--tls-crypt-v2``), which the pro=
be
-  does not support yet, or binds a local address (``--local``,
-  ``--l=
port``, ``--bind``, or by default without ``--client``, ``--pull``
-  or ``=
--nobind``), nor with ``--ip-remote-hint`` or
+  does not support yet, nor =
with ``--ip-remote-hint`` or
   ``--remote-random-hostname``=2E
 
-  At mos=
t 32 addresses are probed; further remotes are not=2E The probes go
+  At m=
ost 32 probes are sent; further remotes are not probed=2E The probes go
   =
out 5 ms apart=2E Replies are collected until 50 ms after the first reply,
=
   or after the final probe if that was sent later, so probing usually
   d=
elays the first connection attempt by the time needed to resolve each
diff =
--git a/src/openvpn/forward=2Ec b/src/openvpn/forward=2Ec
index e952663=2E=
=2Ed375807 100644
--- a/src/openvpn/forward=2Ec
+++ b/src/openvpn/forward=
=2Ec
@@ -1054,6 +1054,18 @@
     msg(D_LINK_RW, "%s READ [%d] from %s: %s",=
 proto2ascii(lsi->proto, lsi->af, true),
         BLEN(&c->c2=2Ebuf), print=
_link_socket_actual(&c->c2=2Efrom, &gc), PROTO_DUMP(&c->c2=2Ebuf, &gc));
 
=
+    /* With --server-probe, a probe reply can come in after the probe sock=
et
+     * closed, on a connection socket bound to the same port=2E Drop it=
 before
+     * the source address check, as it usually comes from another =
server than
+     * the one we connect to=2E */
+    if (c->c2=2Ebuf=2Elen =
> 0 && c->options=2Eserver_probe && proto_is_udp(lsi->proto)
+        && (*=
BPTR(&c->c2=2Ebuf) >> P_OPCODE_SHIFT) =3D=3D P_CONTROL_V2)
+    {
+        =
msg(D_LOW, "server-probe: dropping a late probe reply from %s",
+          =
  print_link_socket_actual(&c->c2=2Efrom, &gc));
+        c->c2=2Ebuf=2Elen=
 =3D 0;
+    }
+
     /*
      * Good, non-zero length packet received=2E
 =
     * Commence multi-stage processing of packet,
diff --git a/src/openvpn/=
probe_client=2Ec b/src/openvpn/probe_client=2Ec
index f65a9f7=2E=2Ec5c9ce7 =
100644
--- a/src/openvpn/probe_client=2Ec
+++ b/src/openvpn/probe_client=2E=
c
@@ -63,20 +63,30 @@
  * their configured order behind the ones that answe=
red=2E */
 #define PROBE_WAVE_MAX 32
 
-/* One probe socket per address fam=
ily in use=2E */
-#define PROBE_AF_V4    0
-#define PROBE_AF_V6    1
-#defi=
ne PROBE_AF_COUNT 2
-
 /* [opcode | key_id] [client session id] [probe requ=
est TLV] */
 #define PROBE_PACKET_LEN (1 + SID_SIZE + CTRL_MSG_TLV_HEADER_L=
EN + PROBE_REQUEST_LEN)
 
-/* One probe, to an address and port=2E Connecti=
on entries that resolve to the
- * same address and port share it=2E */
+/*=
 A probe socket, bound like the connection socket of its remotes=2E One per=

+ * address family and local binding in use=2E */
+struct probe_socket
+{
=
+    socket_descriptor_t sd; /* SOCKET_UNDEFINED until opened, or if that f=
ailed */
+    int af;
+    bool bind_local;        /* the connection socket=
 binds locally */
+    const char *local_host; /* --local, or NULL for any =
address */
+    const char *local_port;
+    struct addrinfo *bind_addr;
+ =
   bool bind_addr_cached; /* owned by the DNS cache, not to be freed */
+  =
  bool used;             /* has a probe; else all its remotes are beyond th=
e wave */
+};
+
+/* One probe, to an address and port from one probe socket=
=2E Connection entries
+ * that resolve to the same address and port, bound=
 alike, share it=2E */
 struct probe
 {
     struct openvpn_sockaddr dest;
=
     socklen_t destlen;
+    struct probe_socket *sock; /* the socket it le=
aves from */
     bool sent;
     bool answered;
     uint64_t request_id; =
/* random, so a reply cannot be forged without having
@@ -86,10 +96,12 @@
 =

 struct probe_run
 {
-    socket_descriptor_t sd[PROBE_AF_COUNT]; /* SOCKE=
T_UNDEFINED if that AF is unavailable */
+    struct probe_socket *socks;
+=
    int n_socks;
     struct probe *probes;
     int n_probes;
     int pen=
ding; /* probes sent and not answered yet */
+    int beyond;  /* entries n=
ot probed, as the wave was full */
     struct session_id client_sid;
     =
struct probe_request req;
     uint8_t packet[PROBE_PACKET_LEN];
@@ -146,14=
 +158,6 @@
     return (a->tv_sec !=3D b->tv_sec) ? (a->tv_sec < b->tv_sec)=
 : (a->tv_usec < b->tv_usec);
 }
 
-/* af is an int so callers can pass add=
rinfo::ai_family without a narrowing
- * conversion=2E */
-static int
-prob=
e_af_index(int af)
-{
-    return (af =3D=3D AF_INET6) ? PROBE_AF_V6 : PROB=
E_AF_V4;
-}
-
 /* Can this entry be probed? Only a direct UDP remote can an=
swer=2E CE_DISABLED
  * entries are skipped by next_connection_entry(), so =
probing them would rank a
  * remote we are never going to use=2E */
@@ -17=
2,10 +176,10 @@
 static bool
 probe_send(struct probe_run *run, struct prob=
e *p)
 {
-    const socket_descriptor_t sd =3D run->sd[probe_af_index(p->de=
st=2Eaddr=2Esa=2Esa_family)];
+    const socket_descriptor_t sd =3D p->sock=
->sd;
     if (sd =3D=3D SOCKET_UNDEFINED)
     {
-        return false; /*=
 family not probed, see probe_sockets_open() */
+        return false; /* s=
ee probe_sockets_open() */
     }
 
     struct buffer probe;
@@ -207,56 +2=
11,99 @@
     return true;
 }
 
-/* Return the probe to addr, adding one if=
 there is none yet, or NULL if the
- * wave is full=2E */
+/* Return the pr=
obe to addr from socket sock, adding one if there is none yet,
+ * or NULL =
if the wave is full=2E */
 static struct probe *
-probe_add(struct probe_ru=
n *run, const struct sockaddr *addr, socklen_t addrlen)
+probe_add(struct p=
robe_run *run, const struct sockaddr *addr, socklen_t addrlen,
+          s=
truct probe_socket *sock)
 {
     struct openvpn_sockaddr dest;
     CLEAR(=
dest);
     memcpy(&dest, addr, (size_t)addrlen);
     for (int k =3D 0; k =
< run->n_probes; k++)
     {
-        if (addr_port_match(&run->probes[k]=
=2Edest, &dest))
+        if (run->probes[k]=2Esock =3D=3D sock && addr_por=
t_match(&run->probes[k]=2Edest, &dest))
         {
             return &run=
->probes[k];
         }
     }
     if (run->n_probes =3D=3D PROBE_WAVE_MAX=
)
     {
+        run->beyond++;
         return NULL;
     }
     struct p=
robe *p =3D &run->probes[run->n_probes++];
-    *p =3D (struct probe){ =2Ed=
est =3D dest, =2Edestlen =3D addrlen };
+    *p =3D (struct probe){ =2Edest=
 =3D dest, =2Edestlen =3D addrlen, =2Esock =3D sock };
+    sock->used =3D =
true;
     return p;
 }
 
-/* Open a probe socket for each address family i=
n use, with the socket options
- * of the connection socket=2E Returns the =
number of sockets opened=2E */
-static int
-probe_sockets_open(struct probe=
_run *run, const bool need[PROBE_AF_COUNT], const struct options *o)
+/* Re=
turn the probe socket for family af, bound to local_host and local_port if
=
+ * bind_local, adding one if there is none yet=2E Takes over bind_addr=2E =
*/
+static struct probe_socket *
+probe_socket_for(struct probe_run *run, i=
nt af, bool bind_local, const char *local_host,
+                 const cha=
r *local_port, struct addrinfo *bind_addr, bool bind_addr_cached)
 {
-    s=
tatic const int families[PROBE_AF_COUNT] =3D { AF_INET, AF_INET6 };
+    fo=
r (int i =3D 0; i < run->n_socks; i++)
+    {
+        struct probe_socket =
*ps =3D &run->socks[i];
+        if (ps->af =3D=3D af && ps->bind_local =3D=
=3D bind_local && streqnull(ps->local_host, local_host)
+            && str=
eqnull(ps->local_port, local_port))
+        {
+            if (bind_addr &=
& !bind_addr_cached)
+            {
+                freeaddrinfo(bind_addr=
);
+            }
+            return ps;
+        }
+    }
+    struct pro=
be_socket *ps =3D &run->socks[run->n_socks++];
+    *ps =3D (struct probe_s=
ocket){ =2Esd =3D SOCKET_UNDEFINED,
+                                 =2Eaf=
 =3D af,
+                                 =2Ebind_local =3D bind_local,
+ =
                                =2Elocal_host =3D local_host,
+            =
                     =2Elocal_port =3D local_port,
+                       =
          =2Ebind_addr =3D bind_addr,
+                                 =2E=
bind_addr_cached =3D bind_addr_cached };
+    return ps;
+}
+
+/* Open the =
probe sockets that have a probe, with the connection socket's
+ * options=
=2E IPv6 ones are IPv6-only, so they can share a port with an IPv4 one=2E
+=
 * Returns the number opened=2E */
+static int
+probe_sockets_open(struct p=
robe_run *run, const struct options *o)
+{
     const struct socket_buffer_=
size sbs =3D { =2Ercvbuf =3D o->rcvbuf, =2Esndbuf =3D o->sndbuf };
     int=
 opened =3D 0;
 
-    for (int i =3D 0; i < PROBE_AF_COUNT; i++)
+    for (=
int i =3D 0; i < run->n_socks; i++)
     {
-        if (!need[i])
+        =
struct probe_socket *ps =3D &run->socks[i];
+        if (!ps->used)
       =
  {
             continue;
         }
-        run->sd[i] =3D create_socket=
_udp_configured((sa_family_t)families[i], o->sockflags, &sbs,
-            =
                                      o->mark, o->bind_dev, NULL, false, tr=
ue);
-        if (run->sd[i] =3D=3D SOCKET_UNDEFINED)
+
+        ps->sd =3D=
 create_socket_udp_configured((sa_family_t)ps->af, o->sockflags, &sbs, o->m=
ark,
+                                              o->bind_dev, ps->bind_a=
ddr, ps->af =3D=3D AF_INET6, true);
+        if (ps->sd =3D=3D SOCKET_UNDEF=
INED)
         {
-            msg(D_LOW, "server-probe: no usable %s socket=
, not probing %s remotes",
-                addr_family_name(families[i]), =
addr_family_name(families[i]));
+            if (ps->bind_local)
+         =
   {
+                msg(D_LOW, "server-probe: no usable %s socket bound t=
o %s:%s, not probing its remotes",
+                    addr_family_name(ps=
->af), np(ps->local_host), np(ps->local_port));
+            }
+           =
 else
+            {
+                msg(D_LOW, "server-probe: no usable %=
s socket, not probing its remotes",
+                    addr_family_name(p=
s->af));
+            }
             continue;
         }
         /* selec=
t() can report a datagram that is then dropped, e=2Eg=2E for a bad
        =
  * checksum, so a blocking recvfrom() could wait past the deadline=2E */
-=
        set_nonblock(run->sd[i]);
+        set_nonblock(ps->sd);
 #ifdef TA=
RGET_ANDROID
         /* Keep the probes out of the tunnel=2E Done before t=
he wave is timed,
          * as the call waits for the GUI=2E A local peer=
 is not protected, so
@@ -264,9 +311,9 @@
         for (int k =3D 0; k < ru=
n->n_probes; k++)
         {
             const struct sockaddr *sa =3D &ru=
n->probes[k]=2Edest=2Eaddr=2Esa;
-            if (probe_af_index(sa->sa_fam=
ily) =3D=3D i && !addr_local(sa))
+            if (run->probes[k]=2Esock =
=3D=3D ps && !addr_local(sa))
             {
-                protect_fd_no=
nlocal(run->sd[i], sa);
+                protect_fd_nonlocal(ps->sd, sa);
 =
                break;
             }
         }
@@ -279,20 +326,26 @@
 sta=
tic void
 probe_sockets_close(struct probe_run *run)
 {
-    for (int i =3D=
 0; i < PROBE_AF_COUNT; i++)
+    for (int i =3D 0; i < run->n_socks; i++)
=
     {
-        if (run->sd[i] !=3D SOCKET_UNDEFINED)
+        struct probe=
_socket *ps =3D &run->socks[i];
+        if (ps->sd !=3D SOCKET_UNDEFINED)
=
         {
-            openvpn_close_socket(run->sd[i]);
-            run-=
>sd[i] =3D SOCKET_UNDEFINED;
+            openvpn_close_socket(ps->sd);
+  =
          ps->sd =3D SOCKET_UNDEFINED;
         }
+        if (ps->bind_add=
r && !ps->bind_addr_cached)
+        {
+            freeaddrinfo(ps->bind_a=
ddr);
+        }
+        ps->bind_addr =3D NULL;
     }
 }
 
-/* Record a =
received datagram if it answers one of our probes, from the address
- * and=
 port that probe went to=2E */
+/* Record a datagram received on socket ps =
if it answers one of our probes
+ * from that socket, from the address and =
port that probe went to=2E */
 static void
-probe_handle_reply(struct probe=
_run *run, const uint8_t *data, int len,
+probe_handle_reply(struct probe_r=
un *run, const struct probe_socket *ps, const uint8_t *data, int len,
     =
               const struct openvpn_sockaddr *from)
 {
     struct buffer b=
uf;
@@ -306,7 +359,8 @@
     for (int k =3D 0; k < run->n_probes; k++)
    =
 {
         struct probe *p =3D &run->probes[k];
-        if (p->sent && !p=
->answered && probe_reply_answers(&reply, from, p->request_id, &p->dest))
+=
        if (p->sent && !p->answered && p->sock =3D=3D ps
+            && pr=
obe_reply_answers(&reply, from, p->request_id, &p->dest))
         {
      =
       p->answered =3D true;
             p->reply =3D reply;
@@ -340,14 +3=
94,15 @@
         fd_set readfds;
         FD_ZERO(&readfds);
         sock=
et_descriptor_t maxsd =3D 0;
-        for (int i =3D 0; i < PROBE_AF_COUNT;=
 i++)
+        for (int i =3D 0; i < run->n_socks; i++)
         {
-       =
     if (run->sd[i] !=3D SOCKET_UNDEFINED)
+            const socket_descri=
ptor_t sd =3D run->socks[i]=2Esd;
+            if (sd !=3D SOCKET_UNDEFINED=
)
             {
-                openvpn_fd_set(run->sd[i], &readfds);
-  =
              if (run->sd[i] > maxsd)
+                openvpn_fd_set(sd, &=
readfds);
+                if (sd > maxsd)
                 {
-            =
        maxsd =3D run->sd[i];
+                    maxsd =3D sd;
          =
       }
             }
         }
@@ -361,9 +416,10 @@
             return=
; /* deadline reached, or error */
         }
 
-        for (int i =3D 0; =
i < PROBE_AF_COUNT; i++)
+        for (int i =3D 0; i < run->n_socks; i++)
=
         {
-            if (run->sd[i] =3D=3D SOCKET_UNDEFINED || !openvpn_=
fd_isset(run->sd[i], &readfds))
+            const socket_descriptor_t sd =
=3D run->socks[i]=2Esd;
+            if (sd =3D=3D SOCKET_UNDEFINED || !ope=
nvpn_fd_isset(sd, &readfds))
             {
                 continue;
    =
         }
@@ -374,11 +430,11 @@
             struct openvpn_sockaddr from;=

             CLEAR(from);
             socklen_t fromlen =3D sizeof(from);=

-            int len =3D (int)recvfrom(run->sd[i], (char *)data, (int)size=
of(data), 0,
+            int len =3D (int)recvfrom(sd, (char *)data, (int)=
sizeof(data), 0,
                                     (struct sockaddr *)&f=
rom, &fromlen);
             if (len > 0 && len <=3D TLS_CHANNEL_BUF_SIZE)
=
             {
-                probe_handle_reply(run, data, len, &from);
=
+                probe_handle_reply(run, &run->socks[i], data, len, &from);=

             }
         }
     }
@@ -446,6 +502,136 @@
     memcpy(l->arra=
y, reordered, sizeof(*l->array) * (size_t)l->len);
 }
 
+/* Is any probed r=
emote wrapped? The probes are not wrapped yet, and must not
+ * go out in p=
laintext where the connection is wrapped=2E */
+static bool
+probe_any_wrap=
ped(const struct connection_list *l)
+{
+    for (int i =3D 0; i < l->len; =
i++)
+    {
+        const struct connection_entry *ce =3D l->array[i];
+  =
      if (probe_eligible(ce) && (ce->tls_auth_file || ce->tls_crypt_file ||=
 ce->tls_crypt_v2_file))
+        {
+            msg(M_INFO, "server-probe:=
 %s:%s uses --tls-auth, --tls-crypt or --tls-crypt-v2;"
+                  =
      " not probing, using configured order",
+                ce->remote, =
ce->remote_port);
+            return true;
+        }
+    }
+    return f=
alse;
+}
+
+/* Resolve ce, and where it binds locally its local address, an=
d add its probe=2E
+ * Returns the probe, or NULL if ce is not probed=2E ce=
->af honours a
+ * udp4/udp6 remote, as the connection does=2E With --prere=
solve the addresses
+ * are already in the cache=2E */
+static struct probe=
 *
+probe_resolve_remote(struct context *c, const struct connection_entry *=
ce, struct probe_run *run)
+{
+    const unsigned int flags =3D GETADDR_RES=
OLVE | GETADDR_TRY_ONCE | GETADDR_DATAGRAM;
+    int af =3D ce->af;
+
+    =
/* Bind as the connection socket will, so the probe passes the same
+     *=
 firewall and NAT=2E A --local address also sets the remote's family=2E */
=
+    const char *local_host =3D NULL, *local_port =3D NULL;
+    struct add=
rinfo *bind_addr =3D NULL;
+    bool bind_cached =3D false;
+    if (ce->bi=
nd_local)
+    {
+        link_socket_local_endpoint(&c->options, ce, 0, &l=
ocal_host, &local_port);
+        const unsigned int bflags =3D flags | GET=
ADDR_PASSIVE;
+        bind_cached =3D
+            get_cached_dns_entry(c-=
>c1=2Edns_cache, local_host, local_port, af, bflags, &bind_addr) =3D=3D 0;
=
+        if (!bind_cached
+            && openvpn_getaddrinfo(bflags, local=
_host, local_port, 0, c->sig, af, &bind_addr) !=3D 0)
+        {
+         =
   msg(D_LOW, "server-probe: %s:%s: could not resolve local address %s:%s",=
 ce->remote,
+                ce->remote_port, np(local_host), np(local_por=
t));
+            return NULL;
+        }
+        if (local_host)
+       =
 {
+            af =3D bind_addr->ai_family;
+        }
+    }
+
+    struc=
t addrinfo *ai =3D NULL;
+    const bool cached =3D
+        get_cached_dns=
_entry(c->c1=2Edns_cache, ce->remote, ce->remote_port, af, flags, &ai) =3D=
=3D 0;
+    if (!cached
+        && (openvpn_getaddrinfo(flags, ce->remote,=
 ce->remote_port, 0, c->sig, af, &ai) !=3D 0 || !ai))
+    {
+        msg(D=
_LOW, "server-probe: %s:%s: could not resolve", ce->remote, ce->remote_port=
);
+        if (bind_addr && !bind_cached)
+        {
+            freeaddr=
info(bind_addr);
+        }
+        return NULL;
+    }
+
+    /* the firs=
t address, as getaddrinfo() ordered them */
+    struct probe *probe =3D NU=
LL;
+    if (ai->ai_family =3D=3D AF_INET || ai->ai_family =3D=3D AF_INET6)=

+    {
+        struct probe_socket *sock =3D probe_socket_for(run, ai->ai=
_family, ce->bind_local, local_host,
+                                     =
                local_port, bind_addr, bind_cached);
+        probe =3D pro=
be_add(run, ai->ai_addr, (socklen_t)ai->ai_addrlen, sock);
+    }
+    else=
 if (bind_addr && !bind_cached)
+    {
+        freeaddrinfo(bind_addr);
+ =
   }
+    if (!cached)
+    {
+        freeaddrinfo(ai);
+    }
+    return=
 probe;
+}
+
+/* Credit each entry with the outcome of its probe, probe_of[=
i] for entry i,
+ * and log it=2E Returns how many entries answered; *probe=
d is set to how many
+ * were probed=2E */
+static int
+probe_collect_resul=
ts(const struct connection_list *l, const struct probe_run *run,
+         =
             struct probe *const *probe_of, struct probe_result *results, i=
nt *probed)
+{
+    int responded =3D 0, unprobed =3D 0;
+    *probed =3D 0=
;
+    for (int i =3D 0; i < l->len; i++)
+    {
+        const struct conn=
ection_entry *ce =3D l->array[i];
+        const struct probe *p =3D probe_=
of[i];
+        if (!p)
+        {
+            continue;
+        }
+     =
   if (!p->sent)
+        {
+            unprobed++;
+            continue;=

+        }
+        (*probed)++;
+        if (p->answered)
+        {
+   =
         results[i]=2Eresponded =3D true;
+            results[i]=2Ereply =
=3D p->reply;
+            responded++;
+            msg(D_LOW, "server-pro=
be: %s:%s answered (priority %d, weight %d)", ce->remote,
+                =
ce->remote_port, p->reply=2Epriority, p->reply=2Eweight);
+        }
+     =
   else
+        {
+            msg(D_LOW, "server-probe: %s:%s did not ans=
wer", ce->remote, ce->remote_port);
+        }
+    }
+    if (unprobed || =
run->beyond)
+    {
+        msg(D_LOW, "server-probe: %d remote(s) not pro=
bed (no usable socket, or beyond %d probes)",
+            unprobed + run->=
beyond, PROBE_WAVE_MAX);
+    }
+    return responded;
+}
+
 void
 client_p=
robe_and_order_remotes(struct context *c)
 {
@@ -459,78 +645,25 @@
     {
 =
        return;
     }
-
-    /* The probe sockets are not bound to a local=
 address yet, so a remote whose
-     * connection socket is would be probe=
d from a different source=2E The probes
-     * are not wrapped yet either,=
 and must not go out in plaintext where the
-     * connection is wrapped=
=2E */
-    for (int i =3D 0; i < l->len; i++)
+    if (probe_any_wrapped(l=
))
     {
-        const struct connection_entry *ce =3D l->array[i];
-    =
    if (!probe_eligible(ce))
-        {
-            continue;
-        }
-=
        if (ce->bind_local)
-        {
-            l->probed =3D true;
-  =
          msg(M_INFO, "server-probe: %s:%s binds a local address (--local, =
--lport, --bind,"
-                        " or no --client/--pull/--nobind=
); not probing, using configured order",
-                ce->remote, ce->r=
emote_port);
-            return;
-        }
-        if (ce->tls_auth_file=
 || ce->tls_crypt_file || ce->tls_crypt_v2_file)
-        {
-            l-=
>probed =3D true;
-            msg(M_INFO, "server-probe: %s:%s uses --tls-=
auth, --tls-crypt or --tls-crypt-v2;"
-                        " not probin=
g, using configured order",
-                ce->remote, ce->remote_port);
=
-            return;
-        }
+        l->probed =3D true;
+        retur=
n;
     }
 
     struct gc_arena gc =3D gc_new();
-    struct probe_run run=
 =3D { =2Esd =3D { SOCKET_UNDEFINED, SOCKET_UNDEFINED } };
+    struct prob=
e_run run =3D { =2Esocks =3D gc_malloc(sizeof(*run=2Esocks) * (size_t)l->le=
n, true, &gc) };
     run=2Eprobes =3D gc_malloc(sizeof(*run=2Eprobes) * (s=
ize_t)l->len, true, &gc);
     struct probe **probe_of =3D gc_malloc(sizeof=
(*probe_of) * (size_t)l->len, true, &gc);
     struct probe_result *results=
 =3D gc_malloc(sizeof(*results) * (size_t)l->len, true, &gc);
 
-    /* Res=
olve every remote first, so only the address families in use get a
-     * =
probe socket=2E ce->af honours a udp4/udp6 remote, as the connection does=
=2E */
-    bool need_af[PROBE_AF_COUNT] =3D { false, false };
-    int bey=
ond =3D 0; /* entries not probed, as the wave is full */
+    /* Resolve ev=
ery remote first, so only the probe sockets in use get opened=2E */
     fo=
r (int i =3D 0; i < l->len; i++)
     {
         results[i]=2Eindex =3D i;
=
-
-        const struct connection_entry *ce =3D l->array[i];
-        if (=
!probe_eligible(ce) || c->sig->signal_received)
+        if (probe_eligible=
(l->array[i]) && !c->sig->signal_received)
         {
-            continue=
;
-        }
-        /* with --preresolve the address is already in the ca=
che */
-        const unsigned int flags =3D GETADDR_RESOLVE | GETADDR_TRY_=
ONCE | GETADDR_DATAGRAM;
-        struct addrinfo *ai =3D NULL;
-        co=
nst bool cached =3D get_cached_dns_entry(c->c1=2Edns_cache, ce->remote, ce-=
>remote_port,
-                                                 ce->af, fla=
gs, &ai)
-                            =3D=3D 0;
-        if (!cached
-     =
       && (openvpn_getaddrinfo(flags, ce->remote, ce->remote_port, 0, c->si=
g, ce->af, &ai) !=3D 0
-                || !ai))
-        {
-            ms=
g(D_LOW, "server-probe: %s:%s: could not resolve", ce->remote, ce->remote_p=
ort);
-            continue;
-        }
-        /* the first address, as g=
etaddrinfo() ordered them */
-        if (ai->ai_family =3D=3D AF_INET || a=
i->ai_family =3D=3D AF_INET6)
-        {
-            probe_of[i] =3D probe=
_add(&run, ai->ai_addr, (socklen_t)ai->ai_addrlen);
-            need_af[pr=
obe_af_index(ai->ai_family)] |=3D probe_of[i] !=3D NULL;
-            beyon=
d +=3D probe_of[i] =3D=3D NULL;
-        }
-        if (!cached)
-        {=

-            freeaddrinfo(ai);
+            probe_of[i] =3D probe_resolve_=
remote(c, l->array[i], &run);
         }
     }
 
@@ -546,13 +679,15 @@
 
 =
    if (c->sig->signal_received)
     {
+        probe_sockets_close(&run);=

         gc_free(&gc);
         return; /* probe again after the restart *=
/
     }
-    if (probe_sockets_open(&run, need_af, &c->options) =3D=3D 0)
=
+    if (probe_sockets_open(&run, &c->options) =3D=3D 0)
     {
         l-=
>probed =3D true;
         msg(M_INFO, "server-probe: nothing to probe; usi=
ng configured order");
+        probe_sockets_close(&run);
         gc_free=
(&gc);
         return;
     }
@@ -572,44 +707,10 @@
     }
     l->probed =
=3D true;
 
-    /* Credit each entry with its probe's outcome and log it, =
while results[i]
-     * still maps to array[i]=2E */
-    int probed =3D 0=
, responded =3D 0, unprobed =3D 0;
-    for (int i =3D 0; i < l->len; i++)
=
-    {
-        const struct connection_entry *ce =3D l->array[i];
-       =
 const struct probe *p =3D probe_of[i];
-        if (!p)
-        {
-      =
      continue;
-        }
-        if (!p->sent)
-        {
-            u=
nprobed++;
-            continue;
-        }
-        probed++;
-        if=
 (p->answered)
-        {
-            results[i]=2Eresponded =3D true;
-  =
          results[i]=2Ereply =3D p->reply;
-            responded++;
-     =
       msg(D_LOW, "server-probe: %s:%s answered (priority %d, weight %d)", =
ce->remote,
-                ce->remote_port, p->reply=2Epriority, p->reply=
=2Eweight);
-        }
-        else
-        {
-            msg(D_LOW, "se=
rver-probe: %s:%s did not answer", ce->remote, ce->remote_port);
-        }=

-    }
-    if (unprobed || beyond)
-    {
-        msg(D_LOW, "server-pro=
be: %d remote(s) not probed (no usable socket, or beyond %d probes)",
-    =
        unprobed + beyond, PROBE_WAVE_MAX);
-    }
-
     /* Rank best-firs=
t and reorder the connection list accordingly=2E Without a
      * round-tr=
ip time every responder is a candidate, so the margin is moot=2E */
+    in=
t probed;
+    const int responded =3D probe_collect_results(l, &run, probe=
_of, results, &probed);
     probe_rank_results(results, l->len, -1, get_ra=
ndom);
     probe_apply_order(l, results, &gc);
 
diff --git a/src/openvpn/=
socket=2Ec b/src/openvpn/socket=2Ec
index e9f129f=2E=2E83bb9bc 100644
--- a=
/src/openvpn/socket=2Ec
+++ b/src/openvpn/socket=2Ec
@@ -1015,14 +1015,29 @=
@
 }
 
 void
+link_socket_local_endpoint(const struct options *o, const str=
uct connection_entry *ce,
+                           int sock_index, const=
 char **host, const char **port)
+{
+    *host =3D ce->local_list->array[so=
ck_index]->local;
+    *port =3D ce->local_list->array[sock_index]->port;
+=

+    /* If --lport is specified in a client connection block,
+     * it t=
akes precedence over the global setting=2E */
+    if (o->mode =3D=3D MODE_=
POINT_TO_POINT && ce->local_port_defined)
+    {
+        *port =3D ce->loc=
al_port;
+    }
+}
+
+void
 link_socket_init_phase1(struct context *c, int =
sock_index, int mode)
 {
     struct link_socket *sock =3D c->c2=2Elink_soc=
kets[sock_index];
     struct options *o =3D &c->options;
     ASSERT(sock)=
;
 
-    const char *host =3D o->ce=2Elocal_list->array[sock_index]->local;=

-    const char *port =3D o->ce=2Elocal_list->array[sock_index]->port;
+  =
  const char *host, *port;
+    link_socket_local_endpoint(o, &o->ce, sock_=
index, &host, &port);
     int proto =3D o->ce=2Elocal_list->array[sock_ind=
ex]->proto;
     const char *remote_host =3D o->ce=2Eremote;
     const cha=
r *remote_port =3D o->ce=2Eremote_port;
@@ -1032,13 +1047,6 @@
         pro=
to =3D o->ce=2Eproto;
     }
 
-    /* If --lport is specified in a client =
connection block,
-     * it takes precedence over the global setting=2E */=

-    if (o->mode =3D=3D MODE_POINT_TO_POINT && o->ce=2Elocal_port_defined)=

-    {
-        port =3D o->ce=2Elocal_port;
-    }
-
     if (c->mode =3D=
=3D CM_CHILD_TCP || c->mode =3D=3D CM_CHILD_UDP)
     {
         struct lin=
k_socket *tmp_sock =3D NULL;
diff --git a/src/openvpn/socket=2Eh b/src/open=
vpn/socket=2Eh
index 75f8191=2E=2E678af79 100644
--- a/src/openvpn/socket=
=2Eh
+++ b/src/openvpn/socket=2Eh
@@ -360,6 +360,16 @@
                    =
 volatile int *signal_received);
 
 
+struct options;
+struct connection_en=
try;
+
+/**
+ * The local address and port that socket sock_index of a conn=
ection to ce
+ * binds to, if ce->bind_local is set=2E
+ */
+void link_sock=
et_local_endpoint(const struct options *o, const struct connection_entry *c=
e,
+                                int sock_index, const char **host, cons=
t char **port);
+
 /*
  * Initialize link_socket object=2E
  */

-- 
To vie=
w, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2420?usp=3Demail
To uns=
ubscribe, or for help writing mail filters, visit https://gerrit=2Eopenvpn=
=2Enet/settings?usp=3Demail

Gerrit-MessageType: newpatchset
Gerrit-Project=
: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I4dded6a840882d7753d71abb=
399e7ee4b69a959c
Gerrit-Change-Number: 2420
Gerrit-PatchSet: 7
Gerrit-Owner=
: Lev Stipakov <lstipakov@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-=
openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Steffan Karger <steffan@karger=2Eme=
>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit=
-Attention: Lev Stipakov <lstipakov@gmail=2Ecom>
Gerrit-Attention: Arne Sch=
wabe <arne-openvpn@rfc2549=2Eorg>

--zwLCVBd2qCA=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Lev Stipakov=2E </p>
<p>Lev Stipakov <s=
trong>uploaded patch set #7</strong> to this change=2E</p><p><a href=3D"htt=
ps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2420?usp=3Demail">View Change</a></=
p><p>The change is no longer submittable: checks~ChecksSubmitRule is unsati=
sfied now=2E</p><pre class=3D"blocks" style=3D"font-family: monospace,monos=
pace; white-space: pre-wrap;">probe: Bind probe sockets like the connection=
 socket<br><br>A remote whose connection binds locally (--local, --lport, -=
-bind, or<br>the default without --client/--pull/--nobind) disabled probing=
 for the<br>whole list, since the probe would leave from a different source=
=2E<br><br>Bind each probe socket to the address and port the connection so=
cket<br>will use, so the probe passes the same firewall and NAT=2E There is=
 one<br>probe socket per address family and local binding, and a reply only=
<br>counts on the socket its probe left from=2E IPv6 ones are IPv6-only, so=
<br>they can share a port with an IPv4 one=2E If a bind fails, those remote=
s<br>are not probed; the rest are=2E All are closed before the connection<b=
r>socket binds=2E<br><br>link_socket_local_endpoint() takes the local addre=
ss and port, with<br>--lport in a connection block taking precedence over t=
he global one,<br>out of link_socket_init_phase1(), so the probes use the s=
ame rule=2E<br><br>A reply that arrives after the probe socket closed reach=
es the<br>connection socket bound to the same port, usually from another se=
rver<br>than the one being connected to=2E With --server-probe it is droppe=
d<br>quietly before the source address check, until replies are used to<br>=
continue the handshake=2E<br><br>Change-Id: I4dded6a840882d7753d71abb399e7e=
e4b69a959c<br>Signed-off-by: Lev Stipakov &lt;lev@openvpn=2Enet&gt;<br>---<=
br>M doc/man-sections/client-options=2Erst<br>M src/openvpn/forward=2Ec<br>=
M src/openvpn/probe_client=2Ec<br>M src/openvpn/socket=2Ec<br>M src/openvpn=
/socket=2Eh<br>5 files changed, 298 insertions(+), 165 deletions(-)<br><br>=
</pre><pre class=3D"blocks" style=3D"font-family: monospace,monospace; whit=
e-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn ref=
s/changes/20/2420/7</pre><pre style=3D"font-family: monospace,monospace; wh=
ite-space: pre-wrap;"><span>diff --git a/doc/man-sections/client-options=2E=
rst b/doc/man-sections/client-options=2Erst</span><br><span>index 4960308=
=2E=2Edd4b283 100644</span><br><span>--- a/doc/man-sections/client-options=
=2Erst</span><br><span>+++ b/doc/man-sections/client-options=2Erst</span><b=
r><span>@@ -614,14 +614,16 @@</span><br><span>   their configured order=2E =
A reply counts only if it comes from the address</span><br><span>   and por=
t the probe went to=2E</span><br><span> </span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+  If the connection to a remote binds locally (``--loc=
al``, ``--lport``,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
 ``--bind``, or the default without ``--client``, ``--pull`` or</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+  ``--nobind``), its probe is s=
ent from the same address and port=2E</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+</span><br><span>   No remote is probed if any UDP remote=
 uses control-channel wrapping</span><br><span>   (``--tls-auth``, ``--tls-=
crypt`` or ``--tls-crypt-v2``), which the probe</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-  does not support yet, or binds a local address =
(``--local``,</span><br><span style=3D"color: hsl(0, 100%, 40%);">-  ``--lp=
ort``, ``--bind``, or by default without ``--client``, ``--pull``</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-  or ``--nobind``), nor with ``=
--ip-remote-hint`` or</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+  does not support yet, nor with ``--ip-remote-hint`` or</span><br><span>=
   ``--remote-random-hostname``=2E</span><br><span> </span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-  At most 32 addresses are probed; further =
remotes are not=2E The probes go</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+  At most 32 probes are sent; further remotes are not probed=
=2E The probes go</span><br><span>   out 5 ms apart=2E Replies are collecte=
d until 50 ms after the first reply,</span><br><span>   or after the final =
probe if that was sent later, so probing usually</span><br><span>   delays =
the first connection attempt by the time needed to resolve each</span><br><=
span>diff --git a/src/openvpn/forward=2Ec b/src/openvpn/forward=2Ec</span><=
br><span>index e952663=2E=2Ed375807 100644</span><br><span>--- a/src/openvp=
n/forward=2Ec</span><br><span>+++ b/src/openvpn/forward=2Ec</span><br><span=
>@@ -1054,6 +1054,18 @@</span><br><span>     msg(D_LINK_RW, &quot;%s READ [=
%d] from %s: %s&quot;, proto2ascii(lsi-&gt;proto, lsi-&gt;af, true),</span>=
<br><span>         BLEN(&amp;c-&gt;c2=2Ebuf), print_link_socket_actual(&amp=
;c-&gt;c2=2Efrom, &amp;gc), PROTO_DUMP(&amp;c-&gt;c2=2Ebuf, &amp;gc));</spa=
n><br><span> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /*=
 With --server-probe, a probe reply can come in after the probe socket</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+     * closed, on a conn=
ection socket bound to the same port=2E Drop it before</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+     * the source address check, as it u=
sually comes from another server than</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+     * the one we connect to=2E */</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    if (c-&gt;c2=2Ebuf=2Elen &gt; 0 &amp;=
&amp; c-&gt;options=2Eserver_probe &amp;&amp; proto_is_udp(lsi-&gt;proto)</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+        &amp;&amp; (*=
BPTR(&amp;c-&gt;c2=2Ebuf) &gt;&gt; P_OPCODE_SHIFT) =3D=3D P_CONTROL_V2)</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+        msg(D_LOW, &quot;server-probe=
: dropping a late probe reply from %s&quot;,</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+            print_link_socket_actual(&amp;c-&gt;c2=
=2Efrom, &amp;gc));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
        c-&gt;c2=2Ebuf=2Elen =3D 0;</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+</span><br><span>     /*</span><br><span>      * Good, non-zero length pa=
cket received=2E</span><br><span>      * Commence multi-stage processing of=
 packet,</span><br><span>diff --git a/src/openvpn/probe_client=2Ec b/src/op=
envpn/probe_client=2Ec</span><br><span>index f65a9f7=2E=2Ec5c9ce7 100644</s=
pan><br><span>--- a/src/openvpn/probe_client=2Ec</span><br><span>+++ b/src/=
openvpn/probe_client=2Ec</span><br><span>@@ -63,20 +63,30 @@</span><br><spa=
n>  * their configured order behind the ones that answered=2E */</span><br>=
<span> #define PROBE_WAVE_MAX 32</span><br><span> </span><br><span style=3D=
"color: hsl(0, 100%, 40%);">-/* One probe socket per address family in use=
=2E */</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#define PROBE_A=
F_V4    0</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#define PROB=
E_AF_V6    1</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#define P=
ROBE_AF_COUNT 2</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span=
><br><span> /* [opcode | key_id] [client session id] [probe request TLV] */=
</span><br><span> #define PROBE_PACKET_LEN (1 + SID_SIZE + CTRL_MSG_TLV_HEA=
DER_LEN + PROBE_REQUEST_LEN)</span><br><span> </span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-/* One probe, to an address and port=2E Connection=
 entries that resolve to the</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">- * same address and port share it=2E */</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+/* A probe socket, bound like the connection soc=
ket of its remotes=2E One per</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+ * address family and local binding in use=2E */</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+struct probe_socket</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    socket_descriptor_t sd; /* SOCKET_UNDEFINED until =
opened, or if that failed */</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    int af;</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    bool bind_local;        /* the connection socket binds locally */</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    const char *local_ho=
st; /* --local, or NULL for any address */</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    const char *local_port;</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    struct addrinfo *bind_addr;</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    bool bind_addr_cached; /* ow=
ned by the DNS cache, not to be freed */</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    bool used;             /* has a probe; else all it=
s remotes are beyond the wave */</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+};</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+/* One probe, to an add=
ress and port from one probe socket=2E Connection entries</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+ * that resolve to the same address a=
nd port, bound alike, share it=2E */</span><br><span> struct probe</span><b=
r><span> {</span><br><span>     struct openvpn_sockaddr dest;</span><br><sp=
an>     socklen_t destlen;</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    struct probe_socket *sock; /* the socket it leaves from */</span=
><br><span>     bool sent;</span><br><span>     bool answered;</span><br><s=
pan>     uint64_t request_id; /* random, so a reply cannot be forged withou=
t having</span><br><span>@@ -86,10 +96,12 @@</span><br><span> </span><br><s=
pan> struct probe_run</span><br><span> {</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-    socket_descriptor_t sd[PROBE_AF_COUNT]; /* SOCKET_UN=
DEFINED if that AF is unavailable */</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    struct probe_socket *socks;</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    int n_socks;</span><br><span>     struct p=
robe *probes;</span><br><span>     int n_probes;</span><br><span>     int p=
ending; /* probes sent and not answered yet */</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    int beyond;  /* entries not probed, as the w=
ave was full */</span><br><span>     struct session_id client_sid;</span><b=
r><span>     struct probe_request req;</span><br><span>     uint8_t packet[=
PROBE_PACKET_LEN];</span><br><span>@@ -146,14 +158,6 @@</span><br><span>   =
  return (a-&gt;tv_sec !=3D b-&gt;tv_sec) ? (a-&gt;tv_sec &lt; b-&gt;tv_sec=
) : (a-&gt;tv_usec &lt; b-&gt;tv_usec);</span><br><span> }</span><br><span>=
 </span><br><span style=3D"color: hsl(0, 100%, 40%);">-/* af is an int so c=
allers can pass addrinfo::ai_family without a narrowing</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">- * conversion=2E */</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-static int</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-probe_af_index(int af)</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-{</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-    return (af =3D=3D AF_INET6) ? PROBE_AF_V6 : PROBE_AF_V4;</span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">-}</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-</span><br><span> /* Can this entry be probed? Only a =
direct UDP remote can answer=2E CE_DISABLED</span><br><span>  * entries are=
 skipped by next_connection_entry(), so probing them would rank a</span><br=
><span>  * remote we are never going to use=2E */</span><br><span>@@ -172,1=
0 +176,10 @@</span><br><span> static bool</span><br><span> probe_send(struc=
t probe_run *run, struct probe *p)</span><br><span> {</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-    const socket_descriptor_t sd =3D run-&g=
t;sd[probe_af_index(p-&gt;dest=2Eaddr=2Esa=2Esa_family)];</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    const socket_descriptor_t sd =3D =
p-&gt;sock-&gt;sd;</span><br><span>     if (sd =3D=3D SOCKET_UNDEFINED)</sp=
an><br><span>     {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-  =
      return false; /* family not probed, see probe_sockets_open() */</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+        return false; /* =
see probe_sockets_open() */</span><br><span>     }</span><br><span> </span>=
<br><span>     struct buffer probe;</span><br><span>@@ -207,56 +211,99 @@</=
span><br><span>     return true;</span><br><span> }</span><br><span> </span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-/* Return the probe to addr=
, adding one if there is none yet, or NULL if the</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">- * wave is full=2E */</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+/* Return the probe to addr from socket sock,=
 adding one if there is none yet,</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+ * or NULL if the wave is full=2E */</span><br><span> static =
struct probe *</span><br><span style=3D"color: hsl(0, 100%, 40%);">-probe_a=
dd(struct probe_run *run, const struct sockaddr *addr, socklen_t addrlen)</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+probe_add(struct prob=
e_run *run, const struct sockaddr *addr, socklen_t addrlen,</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+          struct probe_socket *sock=
)</span><br><span> {</span><br><span>     struct openvpn_sockaddr dest;</sp=
an><br><span>     CLEAR(dest);</span><br><span>     memcpy(&amp;dest, addr,=
 (size_t)addrlen);</span><br><span>     for (int k =3D 0; k &lt; run-&gt;n_=
probes; k++)</span><br><span>     {</span><br><span style=3D"color: hsl(0, =
100%, 40%);">-        if (addr_port_match(&amp;run-&gt;probes[k]=2Edest, &a=
mp;dest))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        if=
 (run-&gt;probes[k]=2Esock =3D=3D sock &amp;&amp; addr_port_match(&amp;run-=
&gt;probes[k]=2Edest, &amp;dest))</span><br><span>         {</span><br><spa=
n>             return &amp;run-&gt;probes[k];</span><br><span>         }</s=
pan><br><span>     }</span><br><span>     if (run-&gt;n_probes =3D=3D PROBE=
_WAVE_MAX)</span><br><span>     {</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+        run-&gt;beyond++;</span><br><span>         return NUL=
L;</span><br><span>     }</span><br><span>     struct probe *p =3D &amp;run=
-&gt;probes[run-&gt;n_probes++];</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-    *p =3D (struct probe){ =2Edest =3D dest, =2Edestlen =3D addr=
len };</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    *p =3D (s=
truct probe){ =2Edest =3D dest, =2Edestlen =3D addrlen, =2Esock =3D sock };=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    sock-&gt;used =
=3D true;</span><br><span>     return p;</span><br><span> }</span><br><span=
> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-/* Open a probe soc=
ket for each address family in use, with the socket options</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">- * of the connection socket=2E Return=
s the number of sockets opened=2E */</span><br><span style=3D"color: hsl(0,=
 100%, 40%);">-static int</span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-probe_sockets_open(struct probe_run *run, const bool need[PROBE_AF_COUN=
T], const struct options *o)</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+/* Return the probe socket for family af, bound to local_host and =
local_port if</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * bin=
d_local, adding one if there is none yet=2E Takes over bind_addr=2E */</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+static struct probe_sock=
et *</span><br><span style=3D"color: hsl(120, 100%, 40%);">+probe_socket_fo=
r(struct probe_run *run, int af, bool bind_local, const char *local_host,</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+                 cons=
t char *local_port, struct addrinfo *bind_addr, bool bind_addr_cached)</spa=
n><br><span> {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    sta=
tic const int families[PROBE_AF_COUNT] =3D { AF_INET, AF_INET6 };</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    for (int i =3D 0; i &lt; =
run-&gt;n_socks; i++)</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        stru=
ct probe_socket *ps =3D &amp;run-&gt;socks[i];</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+        if (ps-&gt;af =3D=3D af &amp;&amp; ps-&g=
t;bind_local =3D=3D bind_local &amp;&amp; streqnull(ps-&gt;local_host, loca=
l_host)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            =
&amp;&amp; streqnull(ps-&gt;local_port, local_port))</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+            if (bind_addr &amp;&amp; !bind_addr_cac=
hed)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            {</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+                freea=
ddrinfo(bind_addr);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
            }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
      return ps;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
     }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    struct probe_socket *ps=
 =3D &amp;run-&gt;socks[run-&gt;n_socks++];</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    *ps =3D (struct probe_socket){ =2Esd =3D SOCKET=
_UNDEFINED,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
                         =2Eaf =3D af,</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+                                 =2Ebind_local =3D bind_=
local,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+             =
                    =2Elocal_host =3D local_host,</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+                                 =2Elocal_por=
t =3D local_port,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
                               =2Ebind_addr =3D bind_addr,</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+                                 =2E=
bind_addr_cached =3D bind_addr_cached };</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    return ps;</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* Open the probe soc=
kets that have a probe, with the connection socket&#39;s</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+ * options=2E IPv6 ones are IPv6-only,=
 so they can share a port with an IPv4 one=2E</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+ * Returns the number opened=2E */</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+static int</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+probe_sockets_open(struct probe_run *run,=
 const struct options *o)</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+{</span><br><span>     const struct socket_buffer_size sbs =3D { =2Er=
cvbuf =3D o-&gt;rcvbuf, =2Esndbuf =3D o-&gt;sndbuf };</span><br><span>     =
int opened =3D 0;</span><br><span> </span><br><span style=3D"color: hsl(0, =
100%, 40%);">-    for (int i =3D 0; i &lt; PROBE_AF_COUNT; i++)</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    for (int i =3D 0; i &lt; ru=
n-&gt;n_socks; i++)</span><br><span>     {</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-        if (!need[i])</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+        struct probe_socket *ps =3D &amp;run-&gt;soc=
ks[i];</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        if (!=
ps-&gt;used)</span><br><span>         {</span><br><span>             contin=
ue;</span><br><span>         }</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-        run-&gt;sd[i] =3D create_socket_udp_configured((sa_family_=
t)families[i], o-&gt;sockflags, &amp;sbs,</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-                                                  o-&gt=
;mark, o-&gt;bind_dev, NULL, false, true);</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-        if (run-&gt;sd[i] =3D=3D SOCKET_UNDEFINED)</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        ps-&gt;sd =3D create_socket_udp_c=
onfigured((sa_family_t)ps-&gt;af, o-&gt;sockflags, &amp;sbs, o-&gt;mark,</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+                      =
                        o-&gt;bind_dev, ps-&gt;bind_addr, ps-&gt;af =3D=3D =
AF_INET6, true);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
     if (ps-&gt;sd =3D=3D SOCKET_UNDEFINED)</span><br><span>         {</spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">-            msg(D_LOW, &qu=
ot;server-probe: no usable %s socket, not probing %s remotes&quot;,</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-                addr_family_n=
ame(families[i]), addr_family_name(families[i]));</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+            if (ps-&gt;bind_local)</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+            {</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+                msg(D_LOW, &quot;ser=
ver-probe: no usable %s socket bound to %s:%s, not probing its remotes&quot=
;,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+                 =
   addr_family_name(ps-&gt;af), np(ps-&gt;local_host), np(ps-&gt;local_port=
));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            }</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+            else</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+            {</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+                msg(D_LOW, &quo=
t;server-probe: no usable %s socket, not probing its remotes&quot;,</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+                    addr_fa=
mily_name(ps-&gt;af));</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+            }</span><br><span>             continue;</span><br><span>   =
      }</span><br><span>         /* select() can report a datagram that is =
then dropped, e=2Eg=2E for a bad</span><br><span>          * checksum, so a=
 blocking recvfrom() could wait past the deadline=2E */</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-        set_nonblock(run-&gt;sd[i]);</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+        set_nonblock(ps-=
&gt;sd);</span><br><span> #ifdef TARGET_ANDROID</span><br><span>         /*=
 Keep the probes out of the tunnel=2E Done before the wave is timed,</span>=
<br><span>          * as the call waits for the GUI=2E A local peer is not =
protected, so</span><br><span>@@ -264,9 +311,9 @@</span><br><span>         =
for (int k =3D 0; k &lt; run-&gt;n_probes; k++)</span><br><span>         {<=
/span><br><span>             const struct sockaddr *sa =3D &amp;run-&gt;pro=
bes[k]=2Edest=2Eaddr=2Esa;</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-            if (probe_af_index(sa-&gt;sa_family) =3D=3D i &amp;&amp; !=
addr_local(sa))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
        if (run-&gt;probes[k]=2Esock =3D=3D ps &amp;&amp; !addr_local(sa))<=
/span><br><span>             {</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-                protect_fd_nonlocal(run-&gt;sd[i], sa);</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+                protect_fd_non=
local(ps-&gt;sd, sa);</span><br><span>                 break;</span><br><sp=
an>             }</span><br><span>         }</span><br><span>@@ -279,20 +32=
6,26 @@</span><br><span> static void</span><br><span> probe_sockets_close(s=
truct probe_run *run)</span><br><span> {</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-    for (int i =3D 0; i &lt; PROBE_AF_COUNT; i++)</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    for (int i =3D 0; i &l=
t; run-&gt;n_socks; i++)</span><br><span>     {</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-        if (run-&gt;sd[i] !=3D SOCKET_UNDEFINED)<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+        struct probe=
_socket *ps =3D &amp;run-&gt;socks[i];</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+        if (ps-&gt;sd !=3D SOCKET_UNDEFINED)</span><br><=
span>         {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-      =
      openvpn_close_socket(run-&gt;sd[i]);</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-            run-&gt;sd[i] =3D SOCKET_UNDEFINED;</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+            openvpn_close_=
socket(ps-&gt;sd);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
           ps-&gt;sd =3D SOCKET_UNDEFINED;</span><br><span>         }</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+        if (ps-&gt;bind_a=
ddr &amp;&amp; !ps-&gt;bind_addr_cached)</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+        {</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+            freeaddrinfo(ps-&gt;bind_addr);</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+        ps-&gt;bind_addr =3D NULL;</span><br><span=
>     }</span><br><span> }</span><br><span> </span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-/* Record a received datagram if it answers one of o=
ur probes, from the address</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">- * and port that probe went to=2E */</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+/* Record a datagram received on socket ps if it ans=
wers one of our probes</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+ * from that socket, from the address and port that probe went to=2E */<=
/span><br><span> static void</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-probe_handle_reply(struct probe_run *run, const uint8_t *data, int l=
en,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+probe_handle_rep=
ly(struct probe_run *run, const struct probe_socket *ps, const uint8_t *dat=
a, int len,</span><br><span>                    const struct openvpn_sockad=
dr *from)</span><br><span> {</span><br><span>     struct buffer buf;</span>=
<br><span>@@ -306,7 +359,8 @@</span><br><span>     for (int k =3D 0; k &lt;=
 run-&gt;n_probes; k++)</span><br><span>     {</span><br><span>         str=
uct probe *p =3D &amp;run-&gt;probes[k];</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-        if (p-&gt;sent &amp;&amp; !p-&gt;answered &amp;&=
amp; probe_reply_answers(&amp;reply, from, p-&gt;request_id, &amp;p-&gt;des=
t))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        if (p-&g=
t;sent &amp;&amp; !p-&gt;answered &amp;&amp; p-&gt;sock =3D=3D ps</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+            &amp;&amp; probe_=
reply_answers(&amp;reply, from, p-&gt;request_id, &amp;p-&gt;dest))</span><=
br><span>         {</span><br><span>             p-&gt;answered =3D true;</=
span><br><span>             p-&gt;reply =3D reply;</span><br><span>@@ -340,=
14 +394,15 @@</span><br><span>         fd_set readfds;</span><br><span>    =
     FD_ZERO(&amp;readfds);</span><br><span>         socket_descriptor_t ma=
xsd =3D 0;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        for=
 (int i =3D 0; i &lt; PROBE_AF_COUNT; i++)</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+        for (int i =3D 0; i &lt; run-&gt;n_socks; i+=
+)</span><br><span>         {</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-            if (run-&gt;sd[i] !=3D SOCKET_UNDEFINED)</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+            const socket_descripto=
r_t sd =3D run-&gt;socks[i]=2Esd;</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+            if (sd !=3D SOCKET_UNDEFINED)</span><br><span>   =
          {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-          =
      openvpn_fd_set(run-&gt;sd[i], &amp;readfds);</span><br><span style=3D=
"color: hsl(0, 100%, 40%);">-                if (run-&gt;sd[i] &gt; maxsd)<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+                open=
vpn_fd_set(sd, &amp;readfds);</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+                if (sd &gt; maxsd)</span><br><span>              =
   {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-                 =
   maxsd =3D run-&gt;sd[i];</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+                    maxsd =3D sd;</span><br><span>                 =
}</span><br><span>             }</span><br><span>         }</span><br><span=
>@@ -361,9 +416,10 @@</span><br><span>             return; /* deadline reac=
hed, or error */</span><br><span>         }</span><br><span> </span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-        for (int i =3D 0; i &lt; PR=
OBE_AF_COUNT; i++)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
       for (int i =3D 0; i &lt; run-&gt;n_socks; i++)</span><br><span>     =
    {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-            if (=
run-&gt;sd[i] =3D=3D SOCKET_UNDEFINED || !openvpn_fd_isset(run-&gt;sd[i], &=
amp;readfds))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
      const socket_descriptor_t sd =3D run-&gt;socks[i]=2Esd;</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+            if (sd =3D=3D SOCKET_=
UNDEFINED || !openvpn_fd_isset(sd, &amp;readfds))</span><br><span>         =
    {</span><br><span>                 continue;</span><br><span>          =
   }</span><br><span>@@ -374,11 +430,11 @@</span><br><span>             str=
uct openvpn_sockaddr from;</span><br><span>             CLEAR(from);</span>=
<br><span>             socklen_t fromlen =3D sizeof(from);</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-            int len =3D (int)recvfrom(=
run-&gt;sd[i], (char *)data, (int)sizeof(data), 0,</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+            int len =3D (int)recvfrom(sd, (c=
har *)data, (int)sizeof(data), 0,</span><br><span>                         =
            (struct sockaddr *)&amp;from, &amp;fromlen);</span><br><span>  =
           if (len &gt; 0 &amp;&amp; len &lt;=3D TLS_CHANNEL_BUF_SIZE)</spa=
n><br><span>             {</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-                probe_handle_reply(run, data, len, &amp;from);</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+                probe_handl=
e_reply(run, &amp;run-&gt;socks[i], data, len, &amp;from);</span><br><span>=
             }</span><br><span>         }</span><br><span>     }</span><br>=
<span>@@ -446,6 +502,136 @@</span><br><span>     memcpy(l-&gt;array, reorde=
red, sizeof(*l-&gt;array) * (size_t)l-&gt;len);</span><br><span> }</span><b=
r><span> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* Is any =
probed remote wrapped? The probes are not wrapped yet, and must not</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+ * go out in plaintext wher=
e the connection is wrapped=2E */</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+static bool</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+probe_any_wrapped(const struct connection_list *l)</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    for (int i =3D 0; i &lt; l-&gt;len; i++)</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+        const struct connection_entry *ce =3D=
 l-&gt;array[i];</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
     if (probe_eligible(ce) &amp;&amp; (ce-&gt;tls_auth_file || ce-&gt;tls_=
crypt_file || ce-&gt;tls_crypt_v2_file))</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+        {</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+            msg(M_INFO, &quot;server-probe: %s:%s uses --tls-aut=
h, --tls-crypt or --tls-crypt-v2;&quot;</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+                        &quot; not probing, using confi=
gured order&quot;,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
               ce-&gt;remote, ce-&gt;remote_port);</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+            return true;</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    return false;</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+/* Resolve ce, and where it=
 binds locally its local address, and add its probe=2E</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+ * Returns the probe, or NULL if ce is n=
ot probed=2E ce-&gt;af honours a</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+ * udp4/udp6 remote, as the connection does=2E With --preresol=
ve the addresses</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * =
are already in the cache=2E */</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+static struct probe *</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+probe_resolve_remote(struct context *c, const struct connectio=
n_entry *ce, struct probe_run *run)</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  const unsigned int flags =3D GETADDR_RESOLVE | GETADDR_TRY_ONCE | GETADDR=
_DATAGRAM;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    int a=
f =3D ce-&gt;af;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* Bind as the con=
nection socket will, so the probe passes the same</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+     * firewall and NAT=2E A --local address =
also sets the remote&#39;s family=2E */</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    const char *local_host =3D NULL, *local_port =3D NU=
LL;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct addri=
nfo *bind_addr =3D NULL;</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    bool bind_cached =3D false;</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    if (ce-&gt;bind_local)</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+        link_socket_local_endpoint(&amp;c-&gt;options, ce, 0, &am=
p;local_host, &amp;local_port);</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+        const unsigned int bflags =3D flags | GETADDR_PASSIVE;<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+        bind_cached =
=3D</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            get_=
cached_dns_entry(c-&gt;c1=2Edns_cache, local_host, local_port, af, bflags, =
&amp;bind_addr) =3D=3D 0;</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+        if (!bind_cached</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+            &amp;&amp; openvpn_getaddrinfo(bflags, local_host, l=
ocal_port, 0, c-&gt;sig, af, &amp;bind_addr) !=3D 0)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+            msg(D_LOW, &quot;server-probe: %s:%s: c=
ould not resolve local address %s:%s&quot;, ce-&gt;remote,</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+                ce-&gt;remote_port, =
np(local_host), np(local_port));</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+            return NULL;</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+        }</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+        if (local_host)</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+        {</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+            af =3D bind_addr-&gt;ai_family;</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct addrin=
fo *ai =3D NULL;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 const bool cached =3D</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+        get_cached_dns_entry(c-&gt;c1=2Edns_cache, ce-&gt;remote, ce-&gt=
;remote_port, af, flags, &amp;ai) =3D=3D 0;</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    if (!cached</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+        &amp;&amp; (openvpn_getaddrinfo(flags, ce-&gt;r=
emote, ce-&gt;remote_port, 0, c-&gt;sig, af, &amp;ai) !=3D 0 || !ai))</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+        msg(D_LOW, &quot;server-probe: =
%s:%s: could not resolve&quot;, ce-&gt;remote, ce-&gt;remote_port);</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+        if (bind_addr &amp;=
&amp; !bind_cached)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
        {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+          =
  freeaddrinfo(bind_addr);</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+        }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
     return NULL;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    /* the first address, as getadd=
rinfo() ordered them */</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    struct probe *probe =3D NULL;</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    if (ai-&gt;ai_family =3D=3D AF_INET || ai-&gt;ai_fami=
ly =3D=3D AF_INET6)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        struct=
 probe_socket *sock =3D probe_socket_for(run, ai-&gt;ai_family, ce-&gt;bind=
_local, local_host,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
                                                     local_port, bind_addr,=
 bind_cached);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
   probe =3D probe_add(run, ai-&gt;ai_addr, (socklen_t)ai-&gt;ai_addrlen, s=
ock);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    else if (bind_addr &amp;=
&amp; !bind_cached)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        freead=
drinfo(bind_addr);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (!cached=
)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+        freeaddrinfo(ai);</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    return probe;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* =
Credit each entry with the outcome of its probe, probe_of[i] for entry i,</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * and log it=2E Retu=
rns how many entries answered; *probed is set to how many</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+ * were probed=2E */</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+static int</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+probe_collect_results(const struct connection=
_list *l, const struct probe_run *run,</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+                      struct probe *const *probe_of, str=
uct probe_result *results, int *probed)</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    int responded =3D 0, unprobed =3D 0;</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    *probed =3D 0;</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    for (int i =3D 0; i &lt; l-&gt;len; i++)</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        const struct connection_entry *ce=
 =3D l-&gt;array[i];</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+        const struct probe *p =3D probe_of[i];</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+        if (!p)</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+        {</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+            continue;</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+        }</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+        if (!p-&gt;sent)</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+        {</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+            unprobed++;</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+            continue;</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+        }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
     (*probed)++;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
      if (p-&gt;answered)</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+        {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
        results[i]=2Eresponded =3D true;</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+            results[i]=2Ereply =3D p-&gt;reply;</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+            responded++;</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+            msg(D_LOW=
, &quot;server-probe: %s:%s answered (priority %d, weight %d)&quot;, ce-&gt=
;remote,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+           =
     ce-&gt;remote_port, p-&gt;reply=2Epriority, p-&gt;reply=2Eweight);</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+        else</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+            msg(D_LOW, &quot;server-probe: %s:%s d=
id not answer&quot;, ce-&gt;remote, ce-&gt;remote_port);</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    if (unprobed || run-&gt;beyond)</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+        msg(D_LOW, &quot;server-probe: %d remote(s) not prob=
ed (no usable socket, or beyond %d probes)&quot;,</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+            unprobed + run-&gt;beyond, PROBE_=
WAVE_MAX);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    return responded;</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+</span><br><span> void</span><br><span>=
 client_probe_and_order_remotes(struct context *c)</span><br><span> {</span=
><br><span>@@ -459,78 +645,25 @@</span><br><span>     {</span><br><span>   =
      return;</span><br><span>     }</span><br><span style=3D"color: hsl(0,=
 100%, 40%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    /*=
 The probe sockets are not bound to a local address yet, so a remote whose<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-     * connection sock=
et is would be probed from a different source=2E The probes</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-     * are not wrapped yet either, an=
d must not go out in plaintext where the</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-     * connection is wrapped=2E */</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-    for (int i =3D 0; i &lt; l-&gt;len; i++=
)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (probe_any_=
wrapped(l))</span><br><span>     {</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-        const struct connection_entry *ce =3D l-&gt;array[i];<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-        if (!probe_eli=
gible(ce))</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        {</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-            continue;</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-        }</span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-        if (ce-&gt;bind_local)</spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">-        {</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-            l-&gt;probed =3D true;</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-            msg(M_INFO, &=
quot;server-probe: %s:%s binds a local address (--local, --lport, --bind,&q=
uot;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-                 =
       &quot; or no --client/--pull/--nobind); not probing, using configure=
d order&quot;,</span><br><span style=3D"color: hsl(0, 100%, 40%);">-       =
         ce-&gt;remote, ce-&gt;remote_port);</span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-            return;</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-        }</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-        if (ce-&gt;tls_auth_file || ce-&gt;tls_crypt_file || ce-&g=
t;tls_crypt_v2_file)</span><br><span style=3D"color: hsl(0, 100%, 40%);">- =
       {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-            l=
-&gt;probed =3D true;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
            msg(M_INFO, &quot;server-probe: %s:%s uses --tls-auth, --tls-cr=
ypt or --tls-crypt-v2;&quot;</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-                        &quot; not probing, using configured order&q=
uot;,</span><br><span style=3D"color: hsl(0, 100%, 40%);">-                =
ce-&gt;remote, ce-&gt;remote_port);</span><br><span style=3D"color: hsl(0, =
100%, 40%);">-            return;</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-        }</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+        l-&gt;probed =3D true;</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+        return;</span><br><span>     }</span><br><span> </span=
><br><span>     struct gc_arena gc =3D gc_new();</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-    struct probe_run run =3D { =2Esd =3D { SOCKE=
T_UNDEFINED, SOCKET_UNDEFINED } };</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    struct probe_run run =3D { =2Esocks =3D gc_malloc(sizeof=
(*run=2Esocks) * (size_t)l-&gt;len, true, &amp;gc) };</span><br><span>     =
run=2Eprobes =3D gc_malloc(sizeof(*run=2Eprobes) * (size_t)l-&gt;len, true,=
 &amp;gc);</span><br><span>     struct probe **probe_of =3D gc_malloc(sizeo=
f(*probe_of) * (size_t)l-&gt;len, true, &amp;gc);</span><br><span>     stru=
ct probe_result *results =3D gc_malloc(sizeof(*results) * (size_t)l-&gt;len=
, true, &amp;gc);</span><br><span> </span><br><span style=3D"color: hsl(0, =
100%, 40%);">-    /* Resolve every remote first, so only the address famili=
es in use get a</span><br><span style=3D"color: hsl(0, 100%, 40%);">-     *=
 probe socket=2E ce-&gt;af honours a udp4/udp6 remote, as the connection do=
es=2E */</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    bool need=
_af[PROBE_AF_COUNT] =3D { false, false };</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-    int beyond =3D 0; /* entries not probed, as the wav=
e is full */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* =
Resolve every remote first, so only the probe sockets in use get opened=2E =
*/</span><br><span>     for (int i =3D 0; i &lt; l-&gt;len; i++)</span><br>=
<span>     {</span><br><span>         results[i]=2Eindex =3D i;</span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-        const struct connection_entry *ce =3D l-&gt;ar=
ray[i];</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        if (!p=
robe_eligible(ce) || c-&gt;sig-&gt;signal_received)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        if (probe_eligible(l-&gt;array[i]=
) &amp;&amp; !c-&gt;sig-&gt;signal_received)</span><br><span>         {</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-            continue;</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-        }</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-        /* with --preresolve the addr=
ess is already in the cache */</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-        const unsigned int flags =3D GETADDR_RESOLVE | GETADDR_TRY=
_ONCE | GETADDR_DATAGRAM;</span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-        struct addrinfo *ai =3D NULL;</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-        const bool cached =3D get_cached_dns_entry(c-&g=
t;c1=2Edns_cache, ce-&gt;remote, ce-&gt;remote_port,</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-                                           =
      ce-&gt;af, flags, &amp;ai)</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-                            =3D=3D 0;</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-        if (!cached</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-            &amp;&amp; (openvpn_getaddrinfo(flags,=
 ce-&gt;remote, ce-&gt;remote_port, 0, c-&gt;sig, ce-&gt;af, &amp;ai) !=3D =
0</span><br><span style=3D"color: hsl(0, 100%, 40%);">-                || !=
ai))</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        {</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-            msg(D_LOW, &quot;=
server-probe: %s:%s: could not resolve&quot;, ce-&gt;remote, ce-&gt;remote_=
port);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-            con=
tinue;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        }</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-        /* the first addres=
s, as getaddrinfo() ordered them */</span><br><span style=3D"color: hsl(0, =
100%, 40%);">-        if (ai-&gt;ai_family =3D=3D AF_INET || ai-&gt;ai_fami=
ly =3D=3D AF_INET6)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-  =
      {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-            pr=
obe_of[i] =3D probe_add(&amp;run, ai-&gt;ai_addr, (socklen_t)ai-&gt;ai_addr=
len);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-            need=
_af[probe_af_index(ai-&gt;ai_family)] |=3D probe_of[i] !=3D NULL;</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-            beyond +=3D probe_o=
f[i] =3D=3D NULL;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    =
    }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        if (!cac=
hed)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        {</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-            freeaddrinfo(ai);=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            probe_o=
f[i] =3D probe_resolve_remote(c, l-&gt;array[i], &amp;run);</span><br><span=
>         }</span><br><span>     }</span><br><span> </span><br><span>@@ -54=
6,13 +679,15 @@</span><br><span> </span><br><span>     if (c-&gt;sig-&gt;si=
gnal_received)</span><br><span>     {</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+        probe_sockets_close(&amp;run);</span><br><span>  =
       gc_free(&amp;gc);</span><br><span>         return; /* probe again af=
ter the restart */</span><br><span>     }</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-    if (probe_sockets_open(&amp;run, need_af, &amp;c-&g=
t;options) =3D=3D 0)</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    if (probe_sockets_open(&amp;run, &amp;c-&gt;options) =3D=3D 0)</span><=
br><span>     {</span><br><span>         l-&gt;probed =3D true;</span><br><=
span>         msg(M_INFO, &quot;server-probe: nothing to probe; using confi=
gured order&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
        probe_sockets_close(&amp;run);</span><br><span>         gc_free(&am=
p;gc);</span><br><span>         return;</span><br><span>     }</span><br><s=
pan>@@ -572,44 +707,10 @@</span><br><span>     }</span><br><span>     l-&gt=
;probed =3D true;</span><br><span> </span><br><span style=3D"color: hsl(0, =
100%, 40%);">-    /* Credit each entry with its probe&#39;s outcome and log=
 it, while results[i]</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
     * still maps to array[i]=2E */</span><br><span style=3D"color: hsl(0, =
100%, 40%);">-    int probed =3D 0, responded =3D 0, unprobed =3D 0;</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-    for (int i =3D 0; i &lt;=
 l-&gt;len; i++)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    {=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        const struct =
connection_entry *ce =3D l-&gt;array[i];</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-        const struct probe *p =3D probe_of[i];</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-        if (!p)</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-        {</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-            continue;</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-        }</span><br><span style=3D"color: hsl(0, =
100%, 40%);">-        if (!p-&gt;sent)</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-        {</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-            unprobed++;</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-            continue;</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-        }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-     =
   probed++;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        i=
f (p-&gt;answered)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   =
     {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-            res=
ults[i]=2Eresponded =3D true;</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-            results[i]=2Ereply =3D p-&gt;reply;</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-            responded++;</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-            msg(D_LOW, &quot;server-pr=
obe: %s:%s answered (priority %d, weight %d)&quot;, ce-&gt;remote,</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-                ce-&gt;remote_=
port, p-&gt;reply=2Epriority, p-&gt;reply=2Eweight);</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-        }</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-        else</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-        {</span><br><span style=3D"color: hsl(0, 100%, 40%);">- =
           msg(D_LOW, &quot;server-probe: %s:%s did not answer&quot;, ce-&g=
t;remote, ce-&gt;remote_port);</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-        }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   =
 }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    if (unprobed ||=
 beyond)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    {</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-        msg(D_LOW, &quot;serv=
er-probe: %d remote(s) not probed (no usable socket, or beyond %d probes)&q=
uot;,</span><br><span style=3D"color: hsl(0, 100%, 40%);">-            unpr=
obed + beyond, PROBE_WAVE_MAX);</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-    }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span=
><br><span>     /* Rank best-first and reorder the connection list accordin=
gly=2E Without a</span><br><span>      * round-trip time every responder is=
 a candidate, so the margin is moot=2E */</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    int probed;</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    const int responded =3D probe_collect_results(l, &amp=
;run, probe_of, results, &amp;probed);</span><br><span>     probe_rank_resu=
lts(results, l-&gt;len, -1, get_random);</span><br><span>     probe_apply_o=
rder(l, results, &amp;gc);</span><br><span> </span><br><span>diff --git a/s=
rc/openvpn/socket=2Ec b/src/openvpn/socket=2Ec</span><br><span>index e9f129=
f=2E=2E83bb9bc 100644</span><br><span>--- a/src/openvpn/socket=2Ec</span><b=
r><span>+++ b/src/openvpn/socket=2Ec</span><br><span>@@ -1015,14 +1015,29 @=
@</span><br><span> }</span><br><span> </span><br><span> void</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+link_socket_local_endpoint(const s=
truct options *o, const struct connection_entry *ce,</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+                           int sock_index=
, const char **host, const char **port)</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    *host =3D ce-&gt;local_list-&gt;array[sock_index]-&gt;local;</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    *port =3D ce-&gt;local_l=
ist-&gt;array[sock_index]-&gt;port;</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 /* If --lport is specified in a client connection block,</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+     * it takes precedence over the g=
lobal setting=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    if (o-&gt;mode =3D=3D MODE_POINT_TO_POINT &amp;&amp; ce-&gt;local_port_=
defined)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+        *port =3D ce-&gt;=
local_port;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+void</span><br><span> link_socket_init_phase1(struct contex=
t *c, int sock_index, int mode)</span><br><span> {</span><br><span>     str=
uct link_socket *sock =3D c-&gt;c2=2Elink_sockets[sock_index];</span><br><s=
pan>     struct options *o =3D &amp;c-&gt;options;</span><br><span>     ASS=
ERT(sock);</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-    const char *host =3D o-&gt;ce=2Elocal_list-&gt;array[sock_index]=
-&gt;local;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    const =
char *port =3D o-&gt;ce=2Elocal_list-&gt;array[sock_index]-&gt;port;</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    const char *host, *por=
t;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    link_socket_l=
ocal_endpoint(o, &amp;o-&gt;ce, sock_index, &amp;host, &amp;port);</span><b=
r><span>     int proto =3D o-&gt;ce=2Elocal_list-&gt;array[sock_index]-&gt;=
proto;</span><br><span>     const char *remote_host =3D o-&gt;ce=2Eremote;<=
/span><br><span>     const char *remote_port =3D o-&gt;ce=2Eremote_port;</s=
pan><br><span>@@ -1032,13 +1047,6 @@</span><br><span>         proto =3D o-&=
gt;ce=2Eproto;</span><br><span>     }</span><br><span> </span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-    /* If --lport is specified in a clien=
t connection block,</span><br><span style=3D"color: hsl(0, 100%, 40%);">-  =
   * it takes precedence over the global setting=2E */</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-    if (o-&gt;mode =3D=3D MODE_POINT_TO_PO=
INT &amp;&amp; o-&gt;ce=2Elocal_port_defined)</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-    {</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-        port =3D o-&gt;ce=2Elocal_port;</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-    }</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-</span><br><span>     if (c-&gt;mode =3D=3D CM_CHILD_TCP || c-&gt=
;mode =3D=3D CM_CHILD_UDP)</span><br><span>     {</span><br><span>         =
struct link_socket *tmp_sock =3D NULL;</span><br><span>diff --git a/src/ope=
nvpn/socket=2Eh b/src/openvpn/socket=2Eh</span><br><span>index 75f8191=2E=
=2E678af79 100644</span><br><span>--- a/src/openvpn/socket=2Eh</span><br><s=
pan>+++ b/src/openvpn/socket=2Eh</span><br><span>@@ -360,6 +360,16 @@</span=
><br><span>                     volatile int *signal_received);</span><br><=
span> </span><br><span> </span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+struct options;</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+struct connection_entry;</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/**</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+ * The local address and port=
 that socket sock_index of a connection to ce</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+ * binds to, if ce-&gt;bind_local is set=2E</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+ */</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+void link_socket_local_endpoint(const str=
uct options *o, const struct connection_entry *ce,</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+                                int sock_ind=
ex, const char **host, const char **port);</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+</span><br><span> /*</span><br><span>  * Initialize =
link_socket object=2E</span><br><span>  */</span><br></pre><p>To view, visi=
t <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2420?usp=3Demail">c=
hange 2420</a>=2E To unsubscribe, or for help writing mail filters, visit <=
a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=
=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div it=
emscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><li=
nk itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2420=
?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div=
>

<div style=3D"display:none"> Gerrit-MessageType: newpatchset </div>
<div=
 style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"displ=
ay:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-=
Change-Id: I4dded6a840882d7753d71abb399e7ee4b69a959c </div>
<div style=3D"d=
isplay:none"> Gerrit-Change-Number: 2420 </div>
<div style=3D"display:none"=
> Gerrit-PatchSet: 7 </div>
<div style=3D"display:none"> Gerrit-Owner: Lev =
Stipakov &lt;lstipakov@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> =
Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<di=
v style=3D"display:none"> Gerrit-Reviewer: Steffan Karger &lt;steffan@karge=
r=2Eme&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt=
;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:n=
one"> Gerrit-Attention: Lev Stipakov &lt;lstipakov@gmail=2Ecom&gt; </div>
<=
div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn=
@rfc2549=2Eorg&gt; </div>

</body></html>
--zwLCVBd2qCA=--


--===============2705734158649885168==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============2705734158649885168==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============2705734158649885168==--

