Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E838606A31F
	for <openvpn-devel@archiver.kernel.org>; Mon, 28 Dec 2026 22:08:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=eQGFWv2d;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=QEFoiKiK;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=VeX3ZaNq;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=H6d1boyP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=0Ha63GWSUfw8UrPVF65CMbwu5eHrQwgYvKreMXu130w=; b=eQGFWv2dxSeZ/xikNZVXH5EJoM
	1xVYDheOVCsQp+0A9ZVMp6xo+WvU8TbFRSTyencu0fkRBoy/qvOQcEw4U6G0x1MRsSdwg+Sn24B6m
	N+WIi4UU8F7Dtujfj/aMPHTRf8Du7bdviK6wsx3N+wsgSpl3ZfFye+Jsn99woRiHTJXE=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xiItf-000000000tS-3wLk;
	Mon, 28 Dec 2026 22:08:51 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xiIte-000000000tM-0Y8l
 for openvpn-devel@lists.sourceforge.net;
 Mon, 28 Dec 2026 22:08:50 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Ngu5uiKnfhV7hlSbuPrU4ZL3YGrF7Fxwx6nSbZ8Es64=; b=QEFoiKiKttkwa635pUc0RMDjAA
 rKRM8Vg4BFnKhUTtmTUxjhwABMAqaTGrXiVhxran6rIRGWw4oyuzSs8E2DUoUnD13pGcTyWMgfPtx
 lEWwBA83CpzC5lX6A5tgt6esrHjz/xD98FGn7dJq7/Gj1r6KKMIll3QphTP51lI9KGnY=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Ngu5uiKnfhV7hlSbuPrU4ZL3YGrF7Fxwx6nSbZ8Es64=; b=VeX3ZaNqW1GHStK6dGOt+Y86Jh
 BB3FO9gUaBXwU9HN+ZMOWkXQLLAKBVbiD2c9cSkCwV3IX3OCtdmZ645qrrhjeM4er4drzVLOhIsDc
 lA4TO4lH36OuHEnbS0QlV562xFImDGKShD5Xzeb3CZ9GkROtFMFgWPZOkT025mhpqlqI=;
Received: from mail-wr1-f43.google.com ([209.85.221.43])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xiIta-0000000067W-2S1k for openvpn-devel@lists.sourceforge.net;
 Mon, 28 Dec 2026 22:08:50 +0000
Received: by mail-wr1-f43.google.com with SMTP id
 ffacd0b85a97d-4efb90d8790so3635455f8f.0
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 28 Dec 2026 14:08:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798495720; x=1799100520; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=Ngu5uiKnfhV7hlSbuPrU4ZL3YGrF7Fxwx6nSbZ8Es64=;
 b=H6d1boyPFvZL5LKavyqe8k74PAgpGnUSFxnGStPW0BSM3WmOwweoHUiSyrszZsInHd
 OTioWE+Eg/aiyy74IKjlScyc9m0Yn/AJfKXlYBRD89MO9R5AY0Q822zr5jB6Fcp/gN+Y
 rGV10ig9PoFBEMIDXaOKDbHauC3aDSdVDzAYbNVqN7LsptlVhfbwsLbKDTaEbSeoXZ1q
 jNQ+Z9wJcvTg5pgpR1atpS9e07ARhSifm8MEjymzsMFbmRD+dbY3P84Zz3C4cK48gsdF
 a8v1xFntFsseiLcfD61SSf13CzKxQoAVNwBMOHffyp8Mu8onTD4toWz23EAsOJ17iKFE
 UCFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798495720; x=1799100520;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=Ngu5uiKnfhV7hlSbuPrU4ZL3YGrF7Fxwx6nSbZ8Es64=;
 b=Hk5pAesGbl7q0Bz9U9/hzd4eS4pTJw8LrETgsGOsiHPOuGdZ+3OhQT2MSvneT9IQLN
 VKMt8852yQ+elHRUMGmqmNt/FYH+2xNY9NLQ3/wvbQI8So8WnOfldSSv1IWmsj/VCM+f
 pCWr8qFB1YUizwtwCdq2JqBVJkfF4Q47qywaCAi38wD2YeZG4ZVB6f6Km3QcL8K63klc
 GiHsIBp+YjeLYb9AUu93+B6989f5pBn3VbI5VBNH9VRZ81iJhaDc1jGG+mzAbJo+nz52
 Vjnfzd1+YOYWgkPcsKoZgR+7hZW++DaFOIzacyGsfOkYU9FQAZb1S/sx3AB0Hw3OvOBV
 EWdw==
X-Gm-Message-State: AB4q+uHtcmeeUYYrxn/lMx/ahLoOik9enerKVej/Il3sssYfmO/iZnGt
 TiQUmxBi5HwThFNPrUVe8XQ7XV8LQ3TyVM59bJlGQP9qdPemTI1EZ8ARMbJnbGnrAsDnja2KI4d
 PfYSRUxM8DDvbafyIJzJ5YgMTqOVJ+FO+maMzJJHd7boZz4yaZpkcbMMPCVWVlVwaS9oB
X-Gm-Gg: AZFdTZcdPN8TAV9bWASz6uQxsPE0uahuAfzsjLR3qNEFj1wYrkljXpQ4zHPWxOnM4Jz
 WkY4LJG/FL6pQQ9N43R8W3gC8FUvpWGjxoI7q1YDU4laIrqRGO74ialw3zBJ4nOOanZUSZQzp+W
 YIXNcNvYSkdXufxFma0LIZy9HIv5aj5ZDLeUZ/0oWDRqdm6YyKmJkZUaOM2dQiGlr3B6VyKUCtn
 +wD+RfOjASBUABJ/4slqiAME1tLm0P3C8AsC9UXtpN2GJIyzPSS3ywALTVGk6nz/BZdH2+sp+oh
 un9Ul/I93y5GdZ0MmwQ/h2lPUaL2+WI3RI0MtyIUdwK+3z8M0SJPgAefr0LLgyJifoTUCE6F7Us
 BtPYWHP1Idt5I/+KA3qVqFmfw6jdvYTBgU7zA6u4O5fzkxIaaohey8OMqZ23zQ0jd5uCxZvf6A7
 MoBBZ/JcXGcMtvRZR8gBTuL83B1EXNvNFcxS2RlHrSw3vfCv+uWWCqmfUhPouQ0uPM44F5HXyLc
 Npg6irAeOOpPGr45L5uIXPEa0TXoBxewYfM3tP1My8wKHFl1KhgmPZuUna+oeqyTKmTBn+XOpLL
 UVZza0j69daKvFPICI2dxABuLq9w8PHg/qsO5PMc5FSwo7mGMfN8ua6XXPmLPvm4Usq6XVi49Xv
 oa3vfY+GWmRdSW4t7OTlEB5ivIOhdVXwVPWtQ9MmghGRu0Hr0RNpil+rvpURPvtLkUIhvfqM/Ab
 oStuMhQrShMMfZDfLffy58RXFu0xM59z6mkG9aszE=
X-Received: by 2002:a05:6000:288b:b0:4f1:6dcc:f24b with SMTP id
 ffacd0b85a97d-4f17151c44dmr1664944f8f.13.1798495719485; 
 Mon, 28 Dec 2026 14:08:39 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef9d2c7288sm60408098f8f.58.2026.12.28.14.08.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Dec 2026 14:08:39 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 28 Dec 2026 22:08:37 +0000
To: Lev Stipakov <lstipakov@gmail.com>, Steffan Karger <steffan@karger.me>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 10
X-Gerrit-Change-Id: I4dded6a840882d7753d71abb399e7ee4b69a959c
X-Gerrit-Change-Number: 2420
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2420?usp=email>
X-Gerrit-Commit: 6124831c9b482ba7d3f7b5151277d7ea7a6d2644
In-Reply-To: <gerrit.1796998439000.I4dded6a840882d7753d71abb399e7ee4b69a959c@gerrit.openvpn.net>
References: <gerrit.1796998439000.I4dded6a840882d7753d71abb399e7ee4b69a959c@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2OTk4NDM5MDAwLkk0ZGRlZDZhODQwODgyZDc3NTNkNzFhYmIzOTllN2VlNGI2OWE5NTljQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <e718136c2052cbaa7eb29dc324f9bd66114c4af5-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xiIta-0000000067W-2S1k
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
From: "Gert Doering \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: gert@greenie.muc.de, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, steffan@karger.me, lstipakov@gmail.com
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============8036658295980985978=="
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,
	SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============8036658295980985978==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="egjqgpkov4w="; charset=UTF-8

--egjqgpkov4w=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has uploaded a new patch set (#10) to the change originally cr=
eated by Lev Stipakov=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2420?=
usp=3Demail )

The following approvals got outdated and were removed:
Code-=
Review+2 by Steffan Karger


Change subject: probe: Bind probe sockets like=
 the connection socket
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E

probe: Bind probe sockets like the connection socket

A remote w=
hose connection binds locally (--local, --lport, --bind, or
the default wit=
hout --client/--pull/--nobind) disabled probing for the
whole list, since t=
he probe would leave from a different source=2E

Bind each probe socket to =
the address and port the connection socket
will use, so the probe passes th=
e same firewall and NAT=2E There is one
probe socket per address family and=
 local binding, and a reply only
counts on the socket its probe left from=
=2E IPv6 ones are IPv6-only, so
they can share a port with an IPv4 one=2E I=
f a bind fails, those remotes
are not probed; the rest are=2E All are close=
d before the connection
socket binds=2E

link_socket_local_endpoint() takes=
 the local address and port, with
--lport in a connection block taking prec=
edence over the global one,
out of link_socket_init_phase1(), so the probes=
 use the same rule=2E

A reply that arrives after the probe socket closed r=
eaches the
connection socket bound to the same port, usually from another s=
erver
than the one being connected to=2E With --server-probe it is dropped
=
quietly before the source address check, until replies are used to
continue=
 the handshake=2E

Change-Id: I4dded6a840882d7753d71abb399e7ee4b69a959c
Sig=
ned-off-by: Lev Stipakov <lev@openvpn=2Enet>
Acked-by: Steffan Karger <stef=
fan@karger=2Eme>
Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/242=
0
Message-Id: <20261222122337=2E29263-1-gert@greenie=2Emuc=2Ede>
URL: https=
://lore=2Ekernel=2Eorg/openvpn-devel/20261222122337=2E29263-1-gert@greenie=
=2Emuc=2Ede
Signed-off-by: Gert Doering <gert@greenie=2Emuc=2Ede>
---
M doc=
/man-sections/client-options=2Erst
M src/openvpn/forward=2Ec
M src/openvpn/=
probe_client=2Ec
M src/openvpn/socket=2Ec
M src/openvpn/socket=2Eh
5 files =
changed, 298 insertions(+), 165 deletions(-)


  git pull ssh://gerrit=2Eop=
envpn=2Enet:29418/openvpn refs/changes/20/2420/10

diff --git a/doc/man-sec=
tions/client-options=2Erst b/doc/man-sections/client-options=2Erst
index 49=
60308=2E=2Edd4b283 100644
--- a/doc/man-sections/client-options=2Erst
+++ b=
/doc/man-sections/client-options=2Erst
@@ -614,14 +614,16 @@
   their confi=
gured order=2E A reply counts only if it comes from the address
   and port=
 the probe went to=2E
 
+  If the connection to a remote binds locally (``-=
-local``, ``--lport``,
+  ``--bind``, or the default without ``--client``, =
``--pull`` or
+  ``--nobind``), its probe is sent from the same address and=
 port=2E
+
   No remote is probed if any UDP remote uses control-channel wr=
apping
   (``--tls-auth``, ``--tls-crypt`` or ``--tls-crypt-v2``), which th=
e probe
-  does not support yet, or binds a local address (``--local``,
-  =
``--lport``, ``--bind``, or by default without ``--client``, ``--pull``
-  =
or ``--nobind``), nor with ``--ip-remote-hint`` or
+  does not support yet,=
 nor with ``--ip-remote-hint`` or
   ``--remote-random-hostname``=2E
 
-  A=
t most 32 addresses are probed; further remotes are not=2E The probes go
+ =
 At most 32 probes are sent; further remotes are not probed=2E The probes g=
o
   out 5 ms apart=2E Replies are collected until 50 ms after the first re=
ply,
   or after the final probe if that was sent later, so probing usually=

   delays the first connection attempt by the time needed to resolve each
=
diff --git a/src/openvpn/forward=2Ec b/src/openvpn/forward=2Ec
index e95266=
3=2E=2Ed375807 100644
--- a/src/openvpn/forward=2Ec
+++ b/src/openvpn/forwa=
rd=2Ec
@@ -1054,6 +1054,18 @@
     msg(D_LINK_RW, "%s READ [%d] from %s: %s=
", proto2ascii(lsi->proto, lsi->af, true),
         BLEN(&c->c2=2Ebuf), pri=
nt_link_socket_actual(&c->c2=2Efrom, &gc), PROTO_DUMP(&c->c2=2Ebuf, &gc));
=
 
+    /* With --server-probe, a probe reply can come in after the probe so=
cket
+     * closed, on a connection socket bound to the same port=2E Drop =
it before
+     * the source address check, as it usually comes from anothe=
r server than
+     * the one we connect to=2E */
+    if (c->c2=2Ebuf=2Ele=
n > 0 && c->options=2Eserver_probe && proto_is_udp(lsi->proto)
+        && =
(*BPTR(&c->c2=2Ebuf) >> P_OPCODE_SHIFT) =3D=3D P_CONTROL_V2)
+    {
+      =
  msg(D_LOW, "server-probe: dropping a late probe reply from %s",
+        =
    print_link_socket_actual(&c->c2=2Efrom, &gc));
+        c->c2=2Ebuf=2El=
en =3D 0;
+    }
+
     /*
      * Good, non-zero length packet received=2E=

      * Commence multi-stage processing of packet,
diff --git a/src/openvp=
n/probe_client=2Ec b/src/openvpn/probe_client=2Ec
index f65a9f7=2E=2Ec5c9ce=
7 100644
--- a/src/openvpn/probe_client=2Ec
+++ b/src/openvpn/probe_client=
=2Ec
@@ -63,20 +63,30 @@
  * their configured order behind the ones that an=
swered=2E */
 #define PROBE_WAVE_MAX 32
 
-/* One probe socket per address =
family in use=2E */
-#define PROBE_AF_V4    0
-#define PROBE_AF_V6    1
-#d=
efine PROBE_AF_COUNT 2
-
 /* [opcode | key_id] [client session id] [probe r=
equest TLV] */
 #define PROBE_PACKET_LEN (1 + SID_SIZE + CTRL_MSG_TLV_HEADE=
R_LEN + PROBE_REQUEST_LEN)
 
-/* One probe, to an address and port=2E Conne=
ction entries that resolve to the
- * same address and port share it=2E */
=
+/* A probe socket, bound like the connection socket of its remotes=2E One =
per
+ * address family and local binding in use=2E */
+struct probe_socket
=
+{
+    socket_descriptor_t sd; /* SOCKET_UNDEFINED until opened, or if tha=
t failed */
+    int af;
+    bool bind_local;        /* the connection soc=
ket binds locally */
+    const char *local_host; /* --local, or NULL for a=
ny address */
+    const char *local_port;
+    struct addrinfo *bind_addr;=

+    bool bind_addr_cached; /* owned by the DNS cache, not to be freed */
=
+    bool used;             /* has a probe; else all its remotes are beyond=
 the wave */
+};
+
+/* One probe, to an address and port from one probe soc=
ket=2E Connection entries
+ * that resolve to the same address and port, bo=
und alike, share it=2E */
 struct probe
 {
     struct openvpn_sockaddr des=
t;
     socklen_t destlen;
+    struct probe_socket *sock; /* the socket it=
 leaves from */
     bool sent;
     bool answered;
     uint64_t request_i=
d; /* random, so a reply cannot be forged without having
@@ -86,10 +96,12 @=
@
 
 struct probe_run
 {
-    socket_descriptor_t sd[PROBE_AF_COUNT]; /* SO=
CKET_UNDEFINED if that AF is unavailable */
+    struct probe_socket *socks=
;
+    int n_socks;
     struct probe *probes;
     int n_probes;
     int =
pending; /* probes sent and not answered yet */
+    int beyond;  /* entrie=
s not probed, as the wave was full */
     struct session_id client_sid;
  =
   struct probe_request req;
     uint8_t packet[PROBE_PACKET_LEN];
@@ -146=
,14 +158,6 @@
     return (a->tv_sec !=3D b->tv_sec) ? (a->tv_sec < b->tv_s=
ec) : (a->tv_usec < b->tv_usec);
 }
 
-/* af is an int so callers can pass =
addrinfo::ai_family without a narrowing
- * conversion=2E */
-static int
-p=
robe_af_index(int af)
-{
-    return (af =3D=3D AF_INET6) ? PROBE_AF_V6 : P=
ROBE_AF_V4;
-}
-
 /* Can this entry be probed? Only a direct UDP remote can=
 answer=2E CE_DISABLED
  * entries are skipped by next_connection_entry(), =
so probing them would rank a
  * remote we are never going to use=2E */
@@ =
-172,10 +176,10 @@
 static bool
 probe_send(struct probe_run *run, struct p=
robe *p)
 {
-    const socket_descriptor_t sd =3D run->sd[probe_af_index(p-=
>dest=2Eaddr=2Esa=2Esa_family)];
+    const socket_descriptor_t sd =3D p->s=
ock->sd;
     if (sd =3D=3D SOCKET_UNDEFINED)
     {
-        return false;=
 /* family not probed, see probe_sockets_open() */
+        return false; /=
* see probe_sockets_open() */
     }
 
     struct buffer probe;
@@ -207,56=
 +211,99 @@
     return true;
 }
 
-/* Return the probe to addr, adding one=
 if there is none yet, or NULL if the
- * wave is full=2E */
+/* Return the=
 probe to addr from socket sock, adding one if there is none yet,
+ * or NU=
LL if the wave is full=2E */
 static struct probe *
-probe_add(struct probe=
_run *run, const struct sockaddr *addr, socklen_t addrlen)
+probe_add(struc=
t probe_run *run, const struct sockaddr *addr, socklen_t addrlen,
+        =
  struct probe_socket *sock)
 {
     struct openvpn_sockaddr dest;
     CLE=
AR(dest);
     memcpy(&dest, addr, (size_t)addrlen);
     for (int k =3D 0;=
 k < run->n_probes; k++)
     {
-        if (addr_port_match(&run->probes[k=
]=2Edest, &dest))
+        if (run->probes[k]=2Esock =3D=3D sock && addr_po=
rt_match(&run->probes[k]=2Edest, &dest))
         {
             return &ru=
n->probes[k];
         }
     }
     if (run->n_probes =3D=3D PROBE_WAVE_MA=
X)
     {
+        run->beyond++;
         return NULL;
     }
     struct =
probe *p =3D &run->probes[run->n_probes++];
-    *p =3D (struct probe){ =2E=
dest =3D dest, =2Edestlen =3D addrlen };
+    *p =3D (struct probe){ =2Edes=
t =3D dest, =2Edestlen =3D addrlen, =2Esock =3D sock };
+    sock->used =3D=
 true;
     return p;
 }
 
-/* Open a probe socket for each address family =
in use, with the socket options
- * of the connection socket=2E Returns the=
 number of sockets opened=2E */
-static int
-probe_sockets_open(struct prob=
e_run *run, const bool need[PROBE_AF_COUNT], const struct options *o)
+/* R=
eturn the probe socket for family af, bound to local_host and local_port if=

+ * bind_local, adding one if there is none yet=2E Takes over bind_addr=2E=
 */
+static struct probe_socket *
+probe_socket_for(struct probe_run *run, =
int af, bool bind_local, const char *local_host,
+                 const ch=
ar *local_port, struct addrinfo *bind_addr, bool bind_addr_cached)
 {
-    =
static const int families[PROBE_AF_COUNT] =3D { AF_INET, AF_INET6 };
+    f=
or (int i =3D 0; i < run->n_socks; i++)
+    {
+        struct probe_socket=
 *ps =3D &run->socks[i];
+        if (ps->af =3D=3D af && ps->bind_local =
=3D=3D bind_local && streqnull(ps->local_host, local_host)
+            && =
streqnull(ps->local_port, local_port))
+        {
+            if (bind_add=
r && !bind_addr_cached)
+            {
+                freeaddrinfo(bind_a=
ddr);
+            }
+            return ps;
+        }
+    }
+    struct =
probe_socket *ps =3D &run->socks[run->n_socks++];
+    *ps =3D (struct prob=
e_socket){ =2Esd =3D SOCKET_UNDEFINED,
+                                 =
=2Eaf =3D af,
+                                 =2Ebind_local =3D bind_loca=
l,
+                                 =2Elocal_host =3D local_host,
+       =
                          =2Elocal_port =3D local_port,
+                  =
               =2Ebind_addr =3D bind_addr,
+                               =
  =2Ebind_addr_cached =3D bind_addr_cached };
+    return ps;
+}
+
+/* Open=
 the probe sockets that have a probe, with the connection socket's
+ * opti=
ons=2E IPv6 ones are IPv6-only, so they can share a port with an IPv4 one=
=2E
+ * Returns the number opened=2E */
+static int
+probe_sockets_open(str=
uct probe_run *run, const struct options *o)
+{
     const struct socket_bu=
ffer_size sbs =3D { =2Ercvbuf =3D o->rcvbuf, =2Esndbuf =3D o->sndbuf };
   =
  int opened =3D 0;
 
-    for (int i =3D 0; i < PROBE_AF_COUNT; i++)
+    =
for (int i =3D 0; i < run->n_socks; i++)
     {
-        if (!need[i])
+   =
     struct probe_socket *ps =3D &run->socks[i];
+        if (!ps->used)
  =
       {
             continue;
         }
-        run->sd[i] =3D create_s=
ocket_udp_configured((sa_family_t)families[i], o->sockflags, &sbs,
-       =
                                           o->mark, o->bind_dev, NULL, fals=
e, true);
-        if (run->sd[i] =3D=3D SOCKET_UNDEFINED)
+
+        ps->s=
d =3D create_socket_udp_configured((sa_family_t)ps->af, o->sockflags, &sbs,=
 o->mark,
+                                              o->bind_dev, ps->b=
ind_addr, ps->af =3D=3D AF_INET6, true);
+        if (ps->sd =3D=3D SOCKET_=
UNDEFINED)
         {
-            msg(D_LOW, "server-probe: no usable %s s=
ocket, not probing %s remotes",
-                addr_family_name(families[=
i]), addr_family_name(families[i]));
+            if (ps->bind_local)
+    =
        {
+                msg(D_LOW, "server-probe: no usable %s socket bo=
und to %s:%s, not probing its remotes",
+                    addr_family_na=
me(ps->af), np(ps->local_host), np(ps->local_port));
+            }
+      =
      else
+            {
+                msg(D_LOW, "server-probe: no usa=
ble %s socket, not probing its remotes",
+                    addr_family_n=
ame(ps->af));
+            }
             continue;
         }
         /* =
select() can report a datagram that is then dropped, e=2Eg=2E for a bad
   =
       * checksum, so a blocking recvfrom() could wait past the deadline=2E=
 */
-        set_nonblock(run->sd[i]);
+        set_nonblock(ps->sd);
 #ifd=
ef TARGET_ANDROID
         /* Keep the probes out of the tunnel=2E Done bef=
ore the wave is timed,
          * as the call waits for the GUI=2E A local=
 peer is not protected, so
@@ -264,9 +311,9 @@
         for (int k =3D 0; k=
 < run->n_probes; k++)
         {
             const struct sockaddr *sa =
=3D &run->probes[k]=2Edest=2Eaddr=2Esa;
-            if (probe_af_index(sa-=
>sa_family) =3D=3D i && !addr_local(sa))
+            if (run->probes[k]=2E=
sock =3D=3D ps && !addr_local(sa))
             {
-                protect_=
fd_nonlocal(run->sd[i], sa);
+                protect_fd_nonlocal(ps->sd, s=
a);
                 break;
             }
         }
@@ -279,20 +326,26 @@=

 static void
 probe_sockets_close(struct probe_run *run)
 {
-    for (int =
i =3D 0; i < PROBE_AF_COUNT; i++)
+    for (int i =3D 0; i < run->n_socks; =
i++)
     {
-        if (run->sd[i] !=3D SOCKET_UNDEFINED)
+        struct =
probe_socket *ps =3D &run->socks[i];
+        if (ps->sd !=3D SOCKET_UNDEFI=
NED)
         {
-            openvpn_close_socket(run->sd[i]);
-           =
 run->sd[i] =3D SOCKET_UNDEFINED;
+            openvpn_close_socket(ps->sd)=
;
+            ps->sd =3D SOCKET_UNDEFINED;
         }
+        if (ps->bin=
d_addr && !ps->bind_addr_cached)
+        {
+            freeaddrinfo(ps->b=
ind_addr);
+        }
+        ps->bind_addr =3D NULL;
     }
 }
 
-/* Reco=
rd a received datagram if it answers one of our probes, from the address
- =
* and port that probe went to=2E */
+/* Record a datagram received on socke=
t ps if it answers one of our probes
+ * from that socket, from the address=
 and port that probe went to=2E */
 static void
-probe_handle_reply(struct =
probe_run *run, const uint8_t *data, int len,
+probe_handle_reply(struct pr=
obe_run *run, const struct probe_socket *ps, const uint8_t *data, int len,
=
                    const struct openvpn_sockaddr *from)
 {
     struct buf=
fer buf;
@@ -306,7 +359,8 @@
     for (int k =3D 0; k < run->n_probes; k++)=

     {
         struct probe *p =3D &run->probes[k];
-        if (p->sent =
&& !p->answered && probe_reply_answers(&reply, from, p->request_id, &p->des=
t))
+        if (p->sent && !p->answered && p->sock =3D=3D ps
+            =
&& probe_reply_answers(&reply, from, p->request_id, &p->dest))
         {
 =
            p->answered =3D true;
             p->reply =3D reply;
@@ -340,=
14 +394,15 @@
         fd_set readfds;
         FD_ZERO(&readfds);
        =
 socket_descriptor_t maxsd =3D 0;
-        for (int i =3D 0; i < PROBE_AF_C=
OUNT; i++)
+        for (int i =3D 0; i < run->n_socks; i++)
         {
-  =
          if (run->sd[i] !=3D SOCKET_UNDEFINED)
+            const socket_d=
escriptor_t sd =3D run->socks[i]=2Esd;
+            if (sd !=3D SOCKET_UNDE=
FINED)
             {
-                openvpn_fd_set(run->sd[i], &readfds)=
;
-                if (run->sd[i] > maxsd)
+                openvpn_fd_set(=
sd, &readfds);
+                if (sd > maxsd)
                 {
-       =
             maxsd =3D run->sd[i];
+                    maxsd =3D sd;
     =
            }
             }
         }
@@ -361,9 +416,10 @@
             r=
eturn; /* deadline reached, or error */
         }
 
-        for (int i =
=3D 0; i < PROBE_AF_COUNT; i++)
+        for (int i =3D 0; i < run->n_socks=
; i++)
         {
-            if (run->sd[i] =3D=3D SOCKET_UNDEFINED || !o=
penvpn_fd_isset(run->sd[i], &readfds))
+            const socket_descriptor=
_t sd =3D run->socks[i]=2Esd;
+            if (sd =3D=3D SOCKET_UNDEFINED |=
| !openvpn_fd_isset(sd, &readfds))
             {
                 continue=
;
             }
@@ -374,11 +430,11 @@
             struct openvpn_sockaddr=
 from;
             CLEAR(from);
             socklen_t fromlen =3D sizeof(=
from);
-            int len =3D (int)recvfrom(run->sd[i], (char *)data, (in=
t)sizeof(data), 0,
+            int len =3D (int)recvfrom(sd, (char *)data,=
 (int)sizeof(data), 0,
                                     (struct sockadd=
r *)&from, &fromlen);
             if (len > 0 && len <=3D TLS_CHANNEL_BUF_=
SIZE)
             {
-                probe_handle_reply(run, data, len, &f=
rom);
+                probe_handle_reply(run, &run->socks[i], data, len, &=
from);
             }
         }
     }
@@ -446,6 +502,136 @@
     memcpy(l=
->array, reordered, sizeof(*l->array) * (size_t)l->len);
 }
 
+/* Is any pr=
obed remote wrapped? The probes are not wrapped yet, and must not
+ * go ou=
t in plaintext where the connection is wrapped=2E */
+static bool
+probe_an=
y_wrapped(const struct connection_list *l)
+{
+    for (int i =3D 0; i < l-=
>len; i++)
+    {
+        const struct connection_entry *ce =3D l->array[i=
];
+        if (probe_eligible(ce) && (ce->tls_auth_file || ce->tls_crypt_f=
ile || ce->tls_crypt_v2_file))
+        {
+            msg(M_INFO, "server-=
probe: %s:%s uses --tls-auth, --tls-crypt or --tls-crypt-v2;"
+            =
            " not probing, using configured order",
+                ce->re=
mote, ce->remote_port);
+            return true;
+        }
+    }
+    re=
turn false;
+}
+
+/* Resolve ce, and where it binds locally its local addre=
ss, and add its probe=2E
+ * Returns the probe, or NULL if ce is not probed=
=2E ce->af honours a
+ * udp4/udp6 remote, as the connection does=2E With -=
-preresolve the addresses
+ * are already in the cache=2E */
+static struct=
 probe *
+probe_resolve_remote(struct context *c, const struct connection_e=
ntry *ce, struct probe_run *run)
+{
+    const unsigned int flags =3D GETAD=
DR_RESOLVE | GETADDR_TRY_ONCE | GETADDR_DATAGRAM;
+    int af =3D ce->af;
+=

+    /* Bind as the connection socket will, so the probe passes the same
+=
     * firewall and NAT=2E A --local address also sets the remote's family=
=2E */
+    const char *local_host =3D NULL, *local_port =3D NULL;
+    str=
uct addrinfo *bind_addr =3D NULL;
+    bool bind_cached =3D false;
+    if =
(ce->bind_local)
+    {
+        link_socket_local_endpoint(&c->options, ce=
, 0, &local_host, &local_port);
+        const unsigned int bflags =3D flag=
s | GETADDR_PASSIVE;
+        bind_cached =3D
+            get_cached_dns_e=
ntry(c->c1=2Edns_cache, local_host, local_port, af, bflags, &bind_addr) =3D=
=3D 0;
+        if (!bind_cached
+            && openvpn_getaddrinfo(bflags=
, local_host, local_port, 0, c->sig, af, &bind_addr) !=3D 0)
+        {
+  =
          msg(D_LOW, "server-probe: %s:%s: could not resolve local address =
%s:%s", ce->remote,
+                ce->remote_port, np(local_host), np(lo=
cal_port));
+            return NULL;
+        }
+        if (local_host)
+=
        {
+            af =3D bind_addr->ai_family;
+        }
+    }
+
+  =
  struct addrinfo *ai =3D NULL;
+    const bool cached =3D
+        get_cac=
hed_dns_entry(c->c1=2Edns_cache, ce->remote, ce->remote_port, af, flags, &a=
i) =3D=3D 0;
+    if (!cached
+        && (openvpn_getaddrinfo(flags, ce->r=
emote, ce->remote_port, 0, c->sig, af, &ai) !=3D 0 || !ai))
+    {
+       =
 msg(D_LOW, "server-probe: %s:%s: could not resolve", ce->remote, ce->remot=
e_port);
+        if (bind_addr && !bind_cached)
+        {
+            fr=
eeaddrinfo(bind_addr);
+        }
+        return NULL;
+    }
+
+    /* th=
e first address, as getaddrinfo() ordered them */
+    struct probe *probe =
=3D NULL;
+    if (ai->ai_family =3D=3D AF_INET || ai->ai_family =3D=3D AF_=
INET6)
+    {
+        struct probe_socket *sock =3D probe_socket_for(run, =
ai->ai_family, ce->bind_local, local_host,
+                               =
                      local_port, bind_addr, bind_cached);
+        probe =
=3D probe_add(run, ai->ai_addr, (socklen_t)ai->ai_addrlen, sock);
+    }
+ =
   else if (bind_addr && !bind_cached)
+    {
+        freeaddrinfo(bind_ad=
dr);
+    }
+    if (!cached)
+    {
+        freeaddrinfo(ai);
+    }
+   =
 return probe;
+}
+
+/* Credit each entry with the outcome of its probe, pr=
obe_of[i] for entry i,
+ * and log it=2E Returns how many entries answered;=
 *probed is set to how many
+ * were probed=2E */
+static int
+probe_collec=
t_results(const struct connection_list *l, const struct probe_run *run,
+  =
                    struct probe *const *probe_of, struct probe_result *res=
ults, int *probed)
+{
+    int responded =3D 0, unprobed =3D 0;
+    *probe=
d =3D 0;
+    for (int i =3D 0; i < l->len; i++)
+    {
+        const stru=
ct connection_entry *ce =3D l->array[i];
+        const struct probe *p =3D=
 probe_of[i];
+        if (!p)
+        {
+            continue;
+        }=

+        if (!p->sent)
+        {
+            unprobed++;
+            co=
ntinue;
+        }
+        (*probed)++;
+        if (p->answered)
+       =
 {
+            results[i]=2Eresponded =3D true;
+            results[i]=2E=
reply =3D p->reply;
+            responded++;
+            msg(D_LOW, "serv=
er-probe: %s:%s answered (priority %d, weight %d)", ce->remote,
+          =
      ce->remote_port, p->reply=2Epriority, p->reply=2Eweight);
+        }
=
+        else
+        {
+            msg(D_LOW, "server-probe: %s:%s did n=
ot answer", ce->remote, ce->remote_port);
+        }
+    }
+    if (unprob=
ed || run->beyond)
+    {
+        msg(D_LOW, "server-probe: %d remote(s) n=
ot probed (no usable socket, or beyond %d probes)",
+            unprobed +=
 run->beyond, PROBE_WAVE_MAX);
+    }
+    return responded;
+}
+
 void
 cl=
ient_probe_and_order_remotes(struct context *c)
 {
@@ -459,78 +645,25 @@
  =
   {
         return;
     }
-
-    /* The probe sockets are not bound to a=
 local address yet, so a remote whose
-     * connection socket is would be=
 probed from a different source=2E The probes
-     * are not wrapped yet e=
ither, and must not go out in plaintext where the
-     * connection is wra=
pped=2E */
-    for (int i =3D 0; i < l->len; i++)
+    if (probe_any_wrapp=
ed(l))
     {
-        const struct connection_entry *ce =3D l->array[i];
-=
        if (!probe_eligible(ce))
-        {
-            continue;
-       =
 }
-        if (ce->bind_local)
-        {
-            l->probed =3D true;=

-            msg(M_INFO, "server-probe: %s:%s binds a local address (--loc=
al, --lport, --bind,"
-                        " or no --client/--pull/--no=
bind); not probing, using configured order",
-                ce->remote, c=
e->remote_port);
-            return;
-        }
-        if (ce->tls_auth_=
file || ce->tls_crypt_file || ce->tls_crypt_v2_file)
-        {
-          =
  l->probed =3D true;
-            msg(M_INFO, "server-probe: %s:%s uses --=
tls-auth, --tls-crypt or --tls-crypt-v2;"
-                        " not pr=
obing, using configured order",
-                ce->remote, ce->remote_por=
t);
-            return;
-        }
+        l->probed =3D true;
+        r=
eturn;
     }
 
     struct gc_arena gc =3D gc_new();
-    struct probe_run=
 run =3D { =2Esd =3D { SOCKET_UNDEFINED, SOCKET_UNDEFINED } };
+    struct =
probe_run run =3D { =2Esocks =3D gc_malloc(sizeof(*run=2Esocks) * (size_t)l=
->len, true, &gc) };
     run=2Eprobes =3D gc_malloc(sizeof(*run=2Eprobes) =
* (size_t)l->len, true, &gc);
     struct probe **probe_of =3D gc_malloc(si=
zeof(*probe_of) * (size_t)l->len, true, &gc);
     struct probe_result *res=
ults =3D gc_malloc(sizeof(*results) * (size_t)l->len, true, &gc);
 
-    /*=
 Resolve every remote first, so only the address families in use get a
-   =
  * probe socket=2E ce->af honours a udp4/udp6 remote, as the connection do=
es=2E */
-    bool need_af[PROBE_AF_COUNT] =3D { false, false };
-    int b=
eyond =3D 0; /* entries not probed, as the wave is full */
+    /* Resolve =
every remote first, so only the probe sockets in use get opened=2E */
     =
for (int i =3D 0; i < l->len; i++)
     {
         results[i]=2Eindex =3D i=
;
-
-        const struct connection_entry *ce =3D l->array[i];
-        if=
 (!probe_eligible(ce) || c->sig->signal_received)
+        if (probe_eligib=
le(l->array[i]) && !c->sig->signal_received)
         {
-            contin=
ue;
-        }
-        /* with --preresolve the address is already in the =
cache */
-        const unsigned int flags =3D GETADDR_RESOLVE | GETADDR_TR=
Y_ONCE | GETADDR_DATAGRAM;
-        struct addrinfo *ai =3D NULL;
-        =
const bool cached =3D get_cached_dns_entry(c->c1=2Edns_cache, ce->remote, c=
e->remote_port,
-                                                 ce->af, f=
lags, &ai)
-                            =3D=3D 0;
-        if (!cached
-   =
         && (openvpn_getaddrinfo(flags, ce->remote, ce->remote_port, 0, c->=
sig, ce->af, &ai) !=3D 0
-                || !ai))
-        {
-            =
msg(D_LOW, "server-probe: %s:%s: could not resolve", ce->remote, ce->remote=
_port);
-            continue;
-        }
-        /* the first address, as=
 getaddrinfo() ordered them */
-        if (ai->ai_family =3D=3D AF_INET ||=
 ai->ai_family =3D=3D AF_INET6)
-        {
-            probe_of[i] =3D pro=
be_add(&run, ai->ai_addr, (socklen_t)ai->ai_addrlen);
-            need_af[=
probe_af_index(ai->ai_family)] |=3D probe_of[i] !=3D NULL;
-            bey=
ond +=3D probe_of[i] =3D=3D NULL;
-        }
-        if (!cached)
-       =
 {
-            freeaddrinfo(ai);
+            probe_of[i] =3D probe_resolv=
e_remote(c, l->array[i], &run);
         }
     }
 
@@ -546,13 +679,15 @@
 =

     if (c->sig->signal_received)
     {
+        probe_sockets_close(&run=
);
         gc_free(&gc);
         return; /* probe again after the restart=
 */
     }
-    if (probe_sockets_open(&run, need_af, &c->options) =3D=3D 0=
)
+    if (probe_sockets_open(&run, &c->options) =3D=3D 0)
     {
         =
l->probed =3D true;
         msg(M_INFO, "server-probe: nothing to probe; u=
sing configured order");
+        probe_sockets_close(&run);
         gc_fr=
ee(&gc);
         return;
     }
@@ -572,44 +707,10 @@
     }
     l->probe=
d =3D true;
 
-    /* Credit each entry with its probe's outcome and log it=
, while results[i]
-     * still maps to array[i]=2E */
-    int probed =3D=
 0, responded =3D 0, unprobed =3D 0;
-    for (int i =3D 0; i < l->len; i++=
)
-    {
-        const struct connection_entry *ce =3D l->array[i];
-     =
   const struct probe *p =3D probe_of[i];
-        if (!p)
-        {
-    =
        continue;
-        }
-        if (!p->sent)
-        {
-           =
 unprobed++;
-            continue;
-        }
-        probed++;
-        =
if (p->answered)
-        {
-            results[i]=2Eresponded =3D true;
-=
            results[i]=2Ereply =3D p->reply;
-            responded++;
-   =
         msg(D_LOW, "server-probe: %s:%s answered (priority %d, weight %d)"=
, ce->remote,
-                ce->remote_port, p->reply=2Epriority, p->rep=
ly=2Eweight);
-        }
-        else
-        {
-            msg(D_LOW, "=
server-probe: %s:%s did not answer", ce->remote, ce->remote_port);
-       =
 }
-    }
-    if (unprobed || beyond)
-    {
-        msg(D_LOW, "server-p=
robe: %d remote(s) not probed (no usable socket, or beyond %d probes)",
-  =
          unprobed + beyond, PROBE_WAVE_MAX);
-    }
-
     /* Rank best-fi=
rst and reorder the connection list accordingly=2E Without a
      * round-=
trip time every responder is a candidate, so the margin is moot=2E */
+    =
int probed;
+    const int responded =3D probe_collect_results(l, &run, pro=
be_of, results, &probed);
     probe_rank_results(results, l->len, -1, get_=
random);
     probe_apply_order(l, results, &gc);
 
diff --git a/src/openvp=
n/socket=2Ec b/src/openvpn/socket=2Ec
index 9d07e3e=2E=2Ed5b8be6 100644
---=
 a/src/openvpn/socket=2Ec
+++ b/src/openvpn/socket=2Ec
@@ -1013,14 +1013,29=
 @@
 }
 
 void
+link_socket_local_endpoint(const struct options *o, const s=
truct connection_entry *ce,
+                           int sock_index, con=
st char **host, const char **port)
+{
+    *host =3D ce->local_list->array[=
sock_index]->local;
+    *port =3D ce->local_list->array[sock_index]->port;=

+
+    /* If --lport is specified in a client connection block,
+     * it=
 takes precedence over the global setting=2E */
+    if (o->mode =3D=3D MOD=
E_POINT_TO_POINT && ce->local_port_defined)
+    {
+        *port =3D ce->l=
ocal_port;
+    }
+}
+
+void
 link_socket_init_phase1(struct context *c, in=
t sock_index, int mode)
 {
     struct link_socket *sock =3D c->c2=2Elink_s=
ockets[sock_index];
     struct options *o =3D &c->options;
     ASSERT(soc=
k);
 
-    const char *host =3D o->ce=2Elocal_list->array[sock_index]->loca=
l;
-    const char *port =3D o->ce=2Elocal_list->array[sock_index]->port;
+=
    const char *host, *port;
+    link_socket_local_endpoint(o, &o->ce, soc=
k_index, &host, &port);
     int proto =3D o->ce=2Elocal_list->array[sock_i=
ndex]->proto;
     const char *remote_host =3D o->ce=2Eremote;
     const c=
har *remote_port =3D o->ce=2Eremote_port;
@@ -1030,13 +1045,6 @@
         p=
roto =3D o->ce=2Eproto;
     }
 
-    /* If --lport is specified in a clien=
t connection block,
-     * it takes precedence over the global setting=2E =
*/
-    if (o->mode =3D=3D MODE_POINT_TO_POINT && o->ce=2Elocal_port_define=
d)
-    {
-        port =3D o->ce=2Elocal_port;
-    }
-
     if (c->mode =
=3D=3D CM_CHILD_TCP || c->mode =3D=3D CM_CHILD_UDP)
     {
         struct =
link_socket *tmp_sock =3D NULL;
diff --git a/src/openvpn/socket=2Eh b/src/o=
penvpn/socket=2Eh
index 75f8191=2E=2E678af79 100644
--- a/src/openvpn/socke=
t=2Eh
+++ b/src/openvpn/socket=2Eh
@@ -360,6 +360,16 @@
                   =
  volatile int *signal_received);
 
 
+struct options;
+struct connection_e=
ntry;
+
+/**
+ * The local address and port that socket sock_index of a con=
nection to ce
+ * binds to, if ce->bind_local is set=2E
+ */
+void link_soc=
ket_local_endpoint(const struct options *o, const struct connection_entry *=
ce,
+                                int sock_index, const char **host, con=
st char **port);
+
 /*
  * Initialize link_socket object=2E
  */

-- 
To vi=
ew, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2420?usp=3Demail
To un=
subscribe, or for help writing mail filters, visit https://gerrit=2Eopenvpn=
=2Enet/settings?usp=3Demail

Gerrit-MessageType: newpatchset
Gerrit-Project=
: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I4dded6a840882d7753d71abb=
399e7ee4b69a959c
Gerrit-Change-Number: 2420
Gerrit-PatchSet: 10
Gerrit-Owne=
r: Lev Stipakov <lstipakov@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne=
-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Steffan Karger <steffan@karger=2Em=
e>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>

--egjqgpkov4w=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>uploaded patch set #10</strong> to the change originally created by Lev=
 Stipakov=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/24=
20?usp=3Demail">View Change</a></p><p>The following approvals got outdated =
and were removed:
Code-Review+2 by Steffan Karger</p><pre class=3D"blocks" =
style=3D"font-family: monospace,monospace; white-space: pre-wrap;">probe: B=
ind probe sockets like the connection socket<br><br>A remote whose connecti=
on binds locally (--local, --lport, --bind, or<br>the default without --cli=
ent/--pull/--nobind) disabled probing for the<br>whole list, since the prob=
e would leave from a different source=2E<br><br>Bind each probe socket to t=
he address and port the connection socket<br>will use, so the probe passes =
the same firewall and NAT=2E There is one<br>probe socket per address famil=
y and local binding, and a reply only<br>counts on the socket its probe lef=
t from=2E IPv6 ones are IPv6-only, so<br>they can share a port with an IPv4=
 one=2E If a bind fails, those remotes<br>are not probed; the rest are=2E A=
ll are closed before the connection<br>socket binds=2E<br><br>link_socket_l=
ocal_endpoint() takes the local address and port, with<br>--lport in a conn=
ection block taking precedence over the global one,<br>out of link_socket_i=
nit_phase1(), so the probes use the same rule=2E<br><br>A reply that arrive=
s after the probe socket closed reaches the<br>connection socket bound to t=
he same port, usually from another server<br>than the one being connected t=
o=2E With --server-probe it is dropped<br>quietly before the source address=
 check, until replies are used to<br>continue the handshake=2E<br><br>Chang=
e-Id: I4dded6a840882d7753d71abb399e7ee4b69a959c<br>Signed-off-by: Lev Stipa=
kov &lt;lev@openvpn=2Enet&gt;<br>Acked-by: Steffan Karger &lt;steffan@karge=
r=2Eme&gt;<br>Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2420<b=
r>Message-Id: &lt;20261222122337=2E29263-1-gert@greenie=2Emuc=2Ede&gt;<br>U=
RL: https://lore=2Ekernel=2Eorg/openvpn-devel/20261222122337=2E29263-1-gert=
@greenie=2Emuc=2Ede<br>Signed-off-by: Gert Doering &lt;gert@greenie=2Emuc=
=2Ede&gt;<br>---<br>M doc/man-sections/client-options=2Erst<br>M src/openvp=
n/forward=2Ec<br>M src/openvpn/probe_client=2Ec<br>M src/openvpn/socket=2Ec=
<br>M src/openvpn/socket=2Eh<br>5 files changed, 298 insertions(+), 165 del=
etions(-)<br><br></pre><pre class=3D"blocks" style=3D"font-family: monospac=
e,monospace; white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:=
29418/openvpn refs/changes/20/2420/10</pre><pre style=3D"font-family: monos=
pace,monospace; white-space: pre-wrap;"><span>diff --git a/doc/man-sections=
/client-options=2Erst b/doc/man-sections/client-options=2Erst</span><br><sp=
an>index 4960308=2E=2Edd4b283 100644</span><br><span>--- a/doc/man-sections=
/client-options=2Erst</span><br><span>+++ b/doc/man-sections/client-options=
=2Erst</span><br><span>@@ -614,14 +614,16 @@</span><br><span>   their confi=
gured order=2E A reply counts only if it comes from the address</span><br><=
span>   and port the probe went to=2E</span><br><span> </span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+  If the connection to a remote binds l=
ocally (``--local``, ``--lport``,</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+  ``--bind``, or the default without ``--client``, ``--pull``=
 or</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  ``--nobind``),=
 its probe is sent from the same address and port=2E</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span>   No remote is probed i=
f any UDP remote uses control-channel wrapping</span><br><span>   (``--tls-=
auth``, ``--tls-crypt`` or ``--tls-crypt-v2``), which the probe</span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-  does not support yet, or binds =
a local address (``--local``,</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-  ``--lport``, ``--bind``, or by default without ``--client``, ``--=
pull``</span><br><span style=3D"color: hsl(0, 100%, 40%);">-  or ``--nobind=
``), nor with ``--ip-remote-hint`` or</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+  does not support yet, nor with ``--ip-remote-hint`` or<=
/span><br><span>   ``--remote-random-hostname``=2E</span><br><span> </span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-  At most 32 addresses are p=
robed; further remotes are not=2E The probes go</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+  At most 32 probes are sent; further remotes a=
re not probed=2E The probes go</span><br><span>   out 5 ms apart=2E Replies=
 are collected until 50 ms after the first reply,</span><br><span>   or aft=
er the final probe if that was sent later, so probing usually</span><br><sp=
an>   delays the first connection attempt by the time needed to resolve eac=
h</span><br><span>diff --git a/src/openvpn/forward=2Ec b/src/openvpn/forwar=
d=2Ec</span><br><span>index e952663=2E=2Ed375807 100644</span><br><span>---=
 a/src/openvpn/forward=2Ec</span><br><span>+++ b/src/openvpn/forward=2Ec</s=
pan><br><span>@@ -1054,6 +1054,18 @@</span><br><span>     msg(D_LINK_RW, &q=
uot;%s READ [%d] from %s: %s&quot;, proto2ascii(lsi-&gt;proto, lsi-&gt;af, =
true),</span><br><span>         BLEN(&amp;c-&gt;c2=2Ebuf), print_link_socke=
t_actual(&amp;c-&gt;c2=2Efrom, &amp;gc), PROTO_DUMP(&amp;c-&gt;c2=2Ebuf, &a=
mp;gc));</span><br><span> </span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    /* With --server-probe, a probe reply can come in after the prob=
e socket</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     * clos=
ed, on a connection socket bound to the same port=2E Drop it before</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+     * the source address c=
heck, as it usually comes from another server than</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+     * the one we connect to=2E */</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    if (c-&gt;c2=2Ebuf=2Elen =
&gt; 0 &amp;&amp; c-&gt;options=2Eserver_probe &amp;&amp; proto_is_udp(lsi-=
&gt;proto)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        &=
amp;&amp; (*BPTR(&amp;c-&gt;c2=2Ebuf) &gt;&gt; P_OPCODE_SHIFT) =3D=3D P_CON=
TROL_V2)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+        msg(D_LOW, &quot;=
server-probe: dropping a late probe reply from %s&quot;,</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+            print_link_socket_actual(&=
amp;c-&gt;c2=2Efrom, &amp;gc));</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+        c-&gt;c2=2Ebuf=2Elen =3D 0;</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+</span><br><span>     /*</span><br><span>      * Good, non-ze=
ro length packet received=2E</span><br><span>      * Commence multi-stage p=
rocessing of packet,</span><br><span>diff --git a/src/openvpn/probe_client=
=2Ec b/src/openvpn/probe_client=2Ec</span><br><span>index f65a9f7=2E=2Ec5c9=
ce7 100644</span><br><span>--- a/src/openvpn/probe_client=2Ec</span><br><sp=
an>+++ b/src/openvpn/probe_client=2Ec</span><br><span>@@ -63,20 +63,30 @@</=
span><br><span>  * their configured order behind the ones that answered=2E =
*/</span><br><span> #define PROBE_WAVE_MAX 32</span><br><span> </span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-/* One probe socket per address f=
amily in use=2E */</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#de=
fine PROBE_AF_V4    0</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
#define PROBE_AF_V6    1</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-#define PROBE_AF_COUNT 2</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-</span><br><span> /* [opcode | key_id] [client session id] [probe req=
uest TLV] */</span><br><span> #define PROBE_PACKET_LEN (1 + SID_SIZE + CTRL=
_MSG_TLV_HEADER_LEN + PROBE_REQUEST_LEN)</span><br><span> </span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-/* One probe, to an address and port=
=2E Connection entries that resolve to the</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">- * same address and port share it=2E */</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+/* A probe socket, bound like the =
connection socket of its remotes=2E One per</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+ * address family and local binding in use=2E */</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+struct probe_socket</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    socket_descriptor_t sd; /* SOCKET_UN=
DEFINED until opened, or if that failed */</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    int af;</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    bool bind_local;        /* the connection socket binds l=
ocally */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    const =
char *local_host; /* --local, or NULL for any address */</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    const char *local_port;</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    struct addrinfo *bind_addr=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    bool bind_addr=
_cached; /* owned by the DNS cache, not to be freed */</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    bool used;             /* has a prob=
e; else all its remotes are beyond the wave */</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+};</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* One pr=
obe, to an address and port from one probe socket=2E Connection entries</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+ * that resolve to the =
same address and port, bound alike, share it=2E */</span><br><span> struct =
probe</span><br><span> {</span><br><span>     struct openvpn_sockaddr dest;=
</span><br><span>     socklen_t destlen;</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    struct probe_socket *sock; /* the socket it leaves=
 from */</span><br><span>     bool sent;</span><br><span>     bool answered=
;</span><br><span>     uint64_t request_id; /* random, so a reply cannot be=
 forged without having</span><br><span>@@ -86,10 +96,12 @@</span><br><span>=
 </span><br><span> struct probe_run</span><br><span> {</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-    socket_descriptor_t sd[PROBE_AF_COUNT]=
; /* SOCKET_UNDEFINED if that AF is unavailable */</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    struct probe_socket *socks;</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    int n_socks;</span><br><span=
>     struct probe *probes;</span><br><span>     int n_probes;</span><br><s=
pan>     int pending; /* probes sent and not answered yet */</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    int beyond;  /* entries not pr=
obed, as the wave was full */</span><br><span>     struct session_id client=
_sid;</span><br><span>     struct probe_request req;</span><br><span>     u=
int8_t packet[PROBE_PACKET_LEN];</span><br><span>@@ -146,14 +158,6 @@</span=
><br><span>     return (a-&gt;tv_sec !=3D b-&gt;tv_sec) ? (a-&gt;tv_sec &lt=
; b-&gt;tv_sec) : (a-&gt;tv_usec &lt; b-&gt;tv_usec);</span><br><span> }</s=
pan><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-/* af =
is an int so callers can pass addrinfo::ai_family without a narrowing</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">- * conversion=2E */</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-static int</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-probe_af_index(int af)</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-{</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-    return (af =3D=3D AF_INET6) ? PROBE_AF_V6 : PROBE_AF_V4=
;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-}</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-</span><br><span> /* Can this entry be p=
robed? Only a direct UDP remote can answer=2E CE_DISABLED</span><br><span> =
 * entries are skipped by next_connection_entry(), so probing them would ra=
nk a</span><br><span>  * remote we are never going to use=2E */</span><br><=
span>@@ -172,10 +176,10 @@</span><br><span> static bool</span><br><span> pr=
obe_send(struct probe_run *run, struct probe *p)</span><br><span> {</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-    const socket_descriptor_t=
 sd =3D run-&gt;sd[probe_af_index(p-&gt;dest=2Eaddr=2Esa=2Esa_family)];</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    const socket_descri=
ptor_t sd =3D p-&gt;sock-&gt;sd;</span><br><span>     if (sd =3D=3D SOCKET_=
UNDEFINED)</span><br><span>     {</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-        return false; /* family not probed, see probe_sockets_o=
pen() */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        ret=
urn false; /* see probe_sockets_open() */</span><br><span>     }</span><br>=
<span> </span><br><span>     struct buffer probe;</span><br><span>@@ -207,5=
6 +211,99 @@</span><br><span>     return true;</span><br><span> }</span><br=
><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-/* Return the=
 probe to addr, adding one if there is none yet, or NULL if the</span><br><=
span style=3D"color: hsl(0, 100%, 40%);">- * wave is full=2E */</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+/* Return the probe to addr fro=
m socket sock, adding one if there is none yet,</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+ * or NULL if the wave is full=2E */</span><br>=
<span> static struct probe *</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-probe_add(struct probe_run *run, const struct sockaddr *addr, sockle=
n_t addrlen)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+probe_a=
dd(struct probe_run *run, const struct sockaddr *addr, socklen_t addrlen,</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+          struct prob=
e_socket *sock)</span><br><span> {</span><br><span>     struct openvpn_sock=
addr dest;</span><br><span>     CLEAR(dest);</span><br><span>     memcpy(&a=
mp;dest, addr, (size_t)addrlen);</span><br><span>     for (int k =3D 0; k &=
lt; run-&gt;n_probes; k++)</span><br><span>     {</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-        if (addr_port_match(&amp;run-&gt;probes=
[k]=2Edest, &amp;dest))</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+        if (run-&gt;probes[k]=2Esock =3D=3D sock &amp;&amp; addr_port_m=
atch(&amp;run-&gt;probes[k]=2Edest, &amp;dest))</span><br><span>         {<=
/span><br><span>             return &amp;run-&gt;probes[k];</span><br><span=
>         }</span><br><span>     }</span><br><span>     if (run-&gt;n_probe=
s =3D=3D PROBE_WAVE_MAX)</span><br><span>     {</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+        run-&gt;beyond++;</span><br><span>     =
    return NULL;</span><br><span>     }</span><br><span>     struct probe *=
p =3D &amp;run-&gt;probes[run-&gt;n_probes++];</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-    *p =3D (struct probe){ =2Edest =3D dest, =2Ede=
stlen =3D addrlen };</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    *p =3D (struct probe){ =2Edest =3D dest, =2Edestlen =3D addrlen, =2Eso=
ck =3D sock };</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    s=
ock-&gt;used =3D true;</span><br><span>     return p;</span><br><span> }</s=
pan><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-/* Ope=
n a probe socket for each address family in use, with the socket options</s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">- * of the connection soc=
ket=2E Returns the number of sockets opened=2E */</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-static int</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-probe_sockets_open(struct probe_run *run, const bool need[=
PROBE_AF_COUNT], const struct options *o)</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+/* Return the probe socket for family af, bound to lo=
cal_host and local_port if</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+ * bind_local, adding one if there is none yet=2E Takes over bind_ad=
dr=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static stru=
ct probe_socket *</span><br><span style=3D"color: hsl(120, 100%, 40%);">+pr=
obe_socket_for(struct probe_run *run, int af, bool bind_local, const char *=
local_host,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
         const char *local_port, struct addrinfo *bind_addr, bool bind_addr=
_cached)</span><br><span> {</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-    static const int families[PROBE_AF_COUNT] =3D { AF_INET, AF_INET6=
 };</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    for (int i =
=3D 0; i &lt; run-&gt;n_socks; i++)</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+        struct probe_socket *ps =3D &amp;run-&gt;socks[i];</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+        if (ps-&gt;af =3D=3D af &a=
mp;&amp; ps-&gt;bind_local =3D=3D bind_local &amp;&amp; streqnull(ps-&gt;lo=
cal_host, local_host)</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+            &amp;&amp; streqnull(ps-&gt;local_port, local_port))</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+            if (bind_addr &amp;&amp; !=
bind_addr_cached)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
          {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
        freeaddrinfo(bind_addr);</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+            }</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+            return ps;</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+        }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct pro=
be_socket *ps =3D &amp;run-&gt;socks[run-&gt;n_socks++];</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    *ps =3D (struct probe_socket){ =2E=
sd =3D SOCKET_UNDEFINED,</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+                                 =2Eaf =3D af,</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+                                 =2Ebind_=
local =3D bind_local,</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+                                 =2Elocal_host =3D local_host,</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+                              =
   =2Elocal_port =3D local_port,</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+                                 =2Ebind_addr =3D bind_addr,</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+                     =
            =2Ebind_addr_cached =3D bind_addr_cached };</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    return ps;</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* Ope=
n the probe sockets that have a probe, with the connection socket&#39;s</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+ * options=2E IPv6 ones=
 are IPv6-only, so they can share a port with an IPv4 one=2E</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+ * Returns the number opened=2E */=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static int</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+probe_sockets_open(struct pr=
obe_run *run, const struct options *o)</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+{</span><br><span>     const struct socket_buffer_size s=
bs =3D { =2Ercvbuf =3D o-&gt;rcvbuf, =2Esndbuf =3D o-&gt;sndbuf };</span><b=
r><span>     int opened =3D 0;</span><br><span> </span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-    for (int i =3D 0; i &lt; PROBE_AF_COUNT; i++=
)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    for (int i =3D=
 0; i &lt; run-&gt;n_socks; i++)</span><br><span>     {</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-        if (!need[i])</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+        struct probe_socket *ps =3D &am=
p;run-&gt;socks[i];</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
        if (!ps-&gt;used)</span><br><span>         {</span><br><span>      =
       continue;</span><br><span>         }</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-        run-&gt;sd[i] =3D create_socket_udp_configure=
d((sa_family_t)families[i], o-&gt;sockflags, &amp;sbs,</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-                                          =
        o-&gt;mark, o-&gt;bind_dev, NULL, false, true);</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-        if (run-&gt;sd[i] =3D=3D SOCKET_U=
NDEFINED)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+        ps-&gt;sd =3D create_=
socket_udp_configured((sa_family_t)ps-&gt;af, o-&gt;sockflags, &amp;sbs, o-=
&gt;mark,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+          =
                                    o-&gt;bind_dev, ps-&gt;bind_addr, ps-&g=
t;af =3D=3D AF_INET6, true);</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+        if (ps-&gt;sd =3D=3D SOCKET_UNDEFINED)</span><br><span>   =
      {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-            ms=
g(D_LOW, &quot;server-probe: no usable %s socket, not probing %s remotes&qu=
ot;,</span><br><span style=3D"color: hsl(0, 100%, 40%);">-                a=
ddr_family_name(families[i]), addr_family_name(families[i]));</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+            if (ps-&gt;bind_local=
)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            {</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+                msg(D_LO=
W, &quot;server-probe: no usable %s socket bound to %s:%s, not probing its =
remotes&quot;,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
               addr_family_name(ps-&gt;af), np(ps-&gt;local_host), np(ps-&g=
t;local_port));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
        }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+          =
  else</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            {=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+                msg=
(D_LOW, &quot;server-probe: no usable %s socket, not probing its remotes&qu=
ot;,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+               =
     addr_family_name(ps-&gt;af));</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+            }</span><br><span>             continue;</span><=
br><span>         }</span><br><span>         /* select() can report a datag=
ram that is then dropped, e=2Eg=2E for a bad</span><br><span>          * ch=
ecksum, so a blocking recvfrom() could wait past the deadline=2E */</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-        set_nonblock(run-&gt;=
sd[i]);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        set_=
nonblock(ps-&gt;sd);</span><br><span> #ifdef TARGET_ANDROID</span><br><span=
>         /* Keep the probes out of the tunnel=2E Done before the wave is t=
imed,</span><br><span>          * as the call waits for the GUI=2E A local =
peer is not protected, so</span><br><span>@@ -264,9 +311,9 @@</span><br><sp=
an>         for (int k =3D 0; k &lt; run-&gt;n_probes; k++)</span><br><span=
>         {</span><br><span>             const struct sockaddr *sa =3D &amp=
;run-&gt;probes[k]=2Edest=2Eaddr=2Esa;</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-            if (probe_af_index(sa-&gt;sa_family) =3D=3D i =
&amp;&amp; !addr_local(sa))</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+            if (run-&gt;probes[k]=2Esock =3D=3D ps &amp;&amp; !addr=
_local(sa))</span><br><span>             {</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-                protect_fd_nonlocal(run-&gt;sd[i], sa)=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+                pr=
otect_fd_nonlocal(ps-&gt;sd, sa);</span><br><span>                 break;</=
span><br><span>             }</span><br><span>         }</span><br><span>@@=
 -279,20 +326,26 @@</span><br><span> static void</span><br><span> probe_soc=
kets_close(struct probe_run *run)</span><br><span> {</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-    for (int i =3D 0; i &lt; PROBE_AF_COUNT=
; i++)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    for (int =
i =3D 0; i &lt; run-&gt;n_socks; i++)</span><br><span>     {</span><br><spa=
n style=3D"color: hsl(0, 100%, 40%);">-        if (run-&gt;sd[i] !=3D SOCKE=
T_UNDEFINED)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
 struct probe_socket *ps =3D &amp;run-&gt;socks[i];</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        if (ps-&gt;sd !=3D SOCKET_UNDEFIN=
ED)</span><br><span>         {</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-            openvpn_close_socket(run-&gt;sd[i]);</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-            run-&gt;sd[i] =3D SOCKET_UN=
DEFINED;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+           =
 openvpn_close_socket(ps-&gt;sd);</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+            ps-&gt;sd =3D SOCKET_UNDEFINED;</span><br><span> =
        }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        if=
 (ps-&gt;bind_addr &amp;&amp; !ps-&gt;bind_addr_cached)</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+            freeaddrinfo(ps-&gt;bind_addr);</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+        ps-&gt;bind_addr =3D NULL;<=
/span><br><span>     }</span><br><span> }</span><br><span> </span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-/* Record a received datagram if it a=
nswers one of our probes, from the address</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">- * and port that probe went to=2E */</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+/* Record a datagram received on sock=
et ps if it answers one of our probes</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+ * from that socket, from the address and port that probe=
 went to=2E */</span><br><span> static void</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-probe_handle_reply(struct probe_run *run, const uint8=
_t *data, int len,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+p=
robe_handle_reply(struct probe_run *run, const struct probe_socket *ps, con=
st uint8_t *data, int len,</span><br><span>                    const struct=
 openvpn_sockaddr *from)</span><br><span> {</span><br><span>     struct buf=
fer buf;</span><br><span>@@ -306,7 +359,8 @@</span><br><span>     for (int =
k =3D 0; k &lt; run-&gt;n_probes; k++)</span><br><span>     {</span><br><sp=
an>         struct probe *p =3D &amp;run-&gt;probes[k];</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-        if (p-&gt;sent &amp;&amp; !p-&gt;=
answered &amp;&amp; probe_reply_answers(&amp;reply, from, p-&gt;request_id,=
 &amp;p-&gt;dest))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
       if (p-&gt;sent &amp;&amp; !p-&gt;answered &amp;&amp; p-&gt;sock =3D=
=3D ps</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            &=
amp;&amp; probe_reply_answers(&amp;reply, from, p-&gt;request_id, &amp;p-&g=
t;dest))</span><br><span>         {</span><br><span>             p-&gt;answ=
ered =3D true;</span><br><span>             p-&gt;reply =3D reply;</span><b=
r><span>@@ -340,14 +394,15 @@</span><br><span>         fd_set readfds;</spa=
n><br><span>         FD_ZERO(&amp;readfds);</span><br><span>         socket=
_descriptor_t maxsd =3D 0;</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-        for (int i =3D 0; i &lt; PROBE_AF_COUNT; i++)</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+        for (int i =3D 0; i &lt; run=
-&gt;n_socks; i++)</span><br><span>         {</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-            if (run-&gt;sd[i] !=3D SOCKET_UNDEFINED=
)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            const =
socket_descriptor_t sd =3D run-&gt;socks[i]=2Esd;</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+            if (sd !=3D SOCKET_UNDEFINED)</sp=
an><br><span>             {</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-                openvpn_fd_set(run-&gt;sd[i], &amp;readfds);</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-                if (run-&gt;sd=
[i] &gt; maxsd)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
            openvpn_fd_set(sd, &amp;readfds);</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+                if (sd &gt; maxsd)</span><br><spa=
n>                 {</span><br><span style=3D"color: hsl(0, 100%, 40%);">- =
                   maxsd =3D run-&gt;sd[i];</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+                    maxsd =3D sd;</span><br><span> =
                }</span><br><span>             }</span><br><span>         }=
</span><br><span>@@ -361,9 +416,10 @@</span><br><span>             return; =
/* deadline reached, or error */</span><br><span>         }</span><br><span=
> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-        for (int i =
=3D 0; i &lt; PROBE_AF_COUNT; i++)</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+        for (int i =3D 0; i &lt; run-&gt;n_socks; i++)</span=
><br><span>         {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
            if (run-&gt;sd[i] =3D=3D SOCKET_UNDEFINED || !openvpn_fd_isset(=
run-&gt;sd[i], &amp;readfds))</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+            const socket_descriptor_t sd =3D run-&gt;socks[i]=2Es=
d;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            if (s=
d =3D=3D SOCKET_UNDEFINED || !openvpn_fd_isset(sd, &amp;readfds))</span><br=
><span>             {</span><br><span>                 continue;</span><br>=
<span>             }</span><br><span>@@ -374,11 +430,11 @@</span><br><span>=
             struct openvpn_sockaddr from;</span><br><span>             CLE=
AR(from);</span><br><span>             socklen_t fromlen =3D sizeof(from);<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-            int len =
=3D (int)recvfrom(run-&gt;sd[i], (char *)data, (int)sizeof(data), 0,</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+            int len =3D (i=
nt)recvfrom(sd, (char *)data, (int)sizeof(data), 0,</span><br><span>       =
                              (struct sockaddr *)&amp;from, &amp;fromlen);<=
/span><br><span>             if (len &gt; 0 &amp;&amp; len &lt;=3D TLS_CHAN=
NEL_BUF_SIZE)</span><br><span>             {</span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-                probe_handle_reply(run, data, len, &=
amp;from);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+         =
       probe_handle_reply(run, &amp;run-&gt;socks[i], data, len, &amp;from)=
;</span><br><span>             }</span><br><span>         }</span><br><span=
>     }</span><br><span>@@ -446,6 +502,136 @@</span><br><span>     memcpy(l=
-&gt;array, reordered, sizeof(*l-&gt;array) * (size_t)l-&gt;len);</span><br=
><span> }</span><br><span> </span><br><span style=3D"color: hsl(120, 100%, =
40%);">+/* Is any probed remote wrapped? The probes are not wrapped yet, an=
d must not</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * go out=
 in plaintext where the connection is wrapped=2E */</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+static bool</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+probe_any_wrapped(const struct connection_list *l=
)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    for (int i =3D 0; i &lt; l-&gt;l=
en; i++)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+        const struct conn=
ection_entry *ce =3D l-&gt;array[i];</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+        if (probe_eligible(ce) &amp;&amp; (ce-&gt;tls_auth=
_file || ce-&gt;tls_crypt_file || ce-&gt;tls_crypt_v2_file))</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+            msg(M_INFO, &quot;server-probe: =
%s:%s uses --tls-auth, --tls-crypt or --tls-crypt-v2;&quot;</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+                        &quot; not =
probing, using configured order&quot;,</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+                ce-&gt;remote, ce-&gt;remote_port);</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+            return true;=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    return false;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* =
Resolve ce, and where it binds locally its local address, and add its probe=
=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * Returns the p=
robe, or NULL if ce is not probed=2E ce-&gt;af honours a</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+ * udp4/udp6 remote, as the connection=
 does=2E With --preresolve the addresses</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+ * are already in the cache=2E */</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+static struct probe *</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+probe_resolve_remote(struct context *c=
, const struct connection_entry *ce, struct probe_run *run)</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    const unsigned int flags =3D GETADDR_RESOLVE | GE=
TADDR_TRY_ONCE | GETADDR_DATAGRAM;</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    int af =3D ce-&gt;af;</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    /* Bind as the connection socket will, so the probe passes the same</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+     * firewall and N=
AT=2E A --local address also sets the remote&#39;s family=2E */</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    const char *local_host =3D =
NULL, *local_port =3D NULL;</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    struct addrinfo *bind_addr =3D NULL;</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    bool bind_cached =3D false;</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    if (ce-&gt;bind_local)</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        link_socket_local_endpoint(&amp;c=
-&gt;options, ce, 0, &amp;local_host, &amp;local_port);</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+        const unsigned int bflags =3D f=
lags | GETADDR_PASSIVE;</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+        bind_cached =3D</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+            get_cached_dns_entry(c-&gt;c1=2Edns_cache, local_host, =
local_port, af, bflags, &amp;bind_addr) =3D=3D 0;</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+        if (!bind_cached</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+            &amp;&amp; openvpn_getaddrin=
fo(bflags, local_host, local_port, 0, c-&gt;sig, af, &amp;bind_addr) !=3D 0=
)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        {</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+            msg(D_LOW, &quot=
;server-probe: %s:%s: could not resolve local address %s:%s&quot;, ce-&gt;r=
emote,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+             =
   ce-&gt;remote_port, np(local_host), np(local_port));</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+            return NULL;</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+        if (local_host)</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+            af =3D bind_addr-&gt;ai_family;</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    struct addrinfo *ai =3D NULL;</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    const bool cached =3D</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+        get_cached_dns_entry(c-&gt;c1=2Edns_cache=
, ce-&gt;remote, ce-&gt;remote_port, af, flags, &amp;ai) =3D=3D 0;</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    if (!cached</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+        &amp;&amp; (openvpn_geta=
ddrinfo(flags, ce-&gt;remote, ce-&gt;remote_port, 0, c-&gt;sig, af, &amp;ai=
) !=3D 0 || !ai))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        msg(D_LO=
W, &quot;server-probe: %s:%s: could not resolve&quot;, ce-&gt;remote, ce-&g=
t;remote_port);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
    if (bind_addr &amp;&amp; !bind_cached)</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+        {</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+            freeaddrinfo(bind_addr);</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+        return NULL;</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* the f=
irst address, as getaddrinfo() ordered them */</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    struct probe *probe =3D NULL;</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    if (ai-&gt;ai_family =3D=3D AF=
_INET || ai-&gt;ai_family =3D=3D AF_INET6)</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+        struct probe_socket *sock =3D probe_socket_for(run, ai-&gt=
;ai_family, ce-&gt;bind_local, local_host,</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+                                                    =
 local_port, bind_addr, bind_cached);</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+        probe =3D probe_add(run, ai-&gt;ai_addr, (socklen=
_t)ai-&gt;ai_addrlen, sock);</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    e=
lse if (bind_addr &amp;&amp; !bind_cached)</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+        freeaddrinfo(bind_addr);</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    if (!cached)</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        f=
reeaddrinfo(ai);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    return probe;=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+/* Credit each entry with the outcome of its probe, prob=
e_of[i] for entry i,</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+ * and log it=2E Returns how many entries answered; *probed is set to how =
many</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * were probed=
=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static int</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+probe_collect_results(=
const struct connection_list *l, const struct probe_run *run,</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+                      struct prob=
e *const *probe_of, struct probe_result *results, int *probed)</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    int responded =3D 0, unprobed =3D 0;</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    *probed =3D 0;</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    for (int i =3D 0; i &lt; l=
-&gt;len; i++)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        const struc=
t connection_entry *ce =3D l-&gt;array[i];</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+        const struct probe *p =3D probe_of[i];</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+        if (!p)</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+            continue;</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+        if (!p-&gt;sent)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+            unprobed++;</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+            continue;</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+        (*probed)++;</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+        if (p-&gt;answered)</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+            results[i]=2Eresponded =3D true;</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+            results[i]=2Ereply =
=3D p-&gt;reply;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
         responded++;</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+            msg(D_LOW, &quot;server-probe: %s:%s answered (priority %d, w=
eight %d)&quot;, ce-&gt;remote,</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+                ce-&gt;remote_port, p-&gt;reply=2Epriority, p-&=
gt;reply=2Eweight);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
        }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        el=
se</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        {</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+            msg(D_LOW, &quo=
t;server-probe: %s:%s did not answer&quot;, ce-&gt;remote, ce-&gt;remote_po=
rt);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    if (unprobed || run-&gt;beyond)</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+        msg(D_LOW, &quot;server-probe=
: %d remote(s) not probed (no usable socket, or beyond %d probes)&quot;,</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+            unprobed +=
 run-&gt;beyond, PROBE_WAVE_MAX);</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    return responded;</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span=
> void</span><br><span> client_probe_and_order_remotes(struct context *c)</=
span><br><span> {</span><br><span>@@ -459,78 +645,25 @@</span><br><span>   =
  {</span><br><span>         return;</span><br><span>     }</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-    /* The probe sockets are not bound to a local address =
yet, so a remote whose</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-     * connection socket is would be probed from a different source=2E The=
 probes</span><br><span style=3D"color: hsl(0, 100%, 40%);">-     * are not=
 wrapped yet either, and must not go out in plaintext where the</span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-     * connection is wrapped=2E *=
/</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    for (int i =3D 0=
; i &lt; l-&gt;len; i++)</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    if (probe_any_wrapped(l))</span><br><span>     {</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-        const struct connection_entry *=
ce =3D l-&gt;array[i];</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-        if (!probe_eligible(ce))</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-        {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
            continue;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
        }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        if (=
ce-&gt;bind_local)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   =
     {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-            l-&=
gt;probed =3D true;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-  =
          msg(M_INFO, &quot;server-probe: %s:%s binds a local address (--lo=
cal, --lport, --bind,&quot;</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-                        &quot; or no --client/--pull/--nobind); not p=
robing, using configured order&quot;,</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-                ce-&gt;remote, ce-&gt;remote_port);</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-            return;</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-        }</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-        if (ce-&gt;tls_auth_file || ce-&gt;=
tls_crypt_file || ce-&gt;tls_crypt_v2_file)</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-        {</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-            l-&gt;probed =3D true;</span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-            msg(M_INFO, &quot;server-probe: %s:%s us=
es --tls-auth, --tls-crypt or --tls-crypt-v2;&quot;</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-                        &quot; not probing,=
 using configured order&quot;,</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-                ce-&gt;remote, ce-&gt;remote_port);</span><br><spa=
n style=3D"color: hsl(0, 100%, 40%);">-            return;</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-        }</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+        l-&gt;probed =3D true;</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+        return;</span><br><span>     =
}</span><br><span> </span><br><span>     struct gc_arena gc =3D gc_new();</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-    struct probe_run ru=
n =3D { =2Esd =3D { SOCKET_UNDEFINED, SOCKET_UNDEFINED } };</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    struct probe_run run =3D { =2Es=
ocks =3D gc_malloc(sizeof(*run=2Esocks) * (size_t)l-&gt;len, true, &amp;gc)=
 };</span><br><span>     run=2Eprobes =3D gc_malloc(sizeof(*run=2Eprobes) *=
 (size_t)l-&gt;len, true, &amp;gc);</span><br><span>     struct probe **pro=
be_of =3D gc_malloc(sizeof(*probe_of) * (size_t)l-&gt;len, true, &amp;gc);<=
/span><br><span>     struct probe_result *results =3D gc_malloc(sizeof(*res=
ults) * (size_t)l-&gt;len, true, &amp;gc);</span><br><span> </span><br><spa=
n style=3D"color: hsl(0, 100%, 40%);">-    /* Resolve every remote first, s=
o only the address families in use get a</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-     * probe socket=2E ce-&gt;af honours a udp4/udp6 rem=
ote, as the connection does=2E */</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-    bool need_af[PROBE_AF_COUNT] =3D { false, false };</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-    int beyond =3D 0; /* entri=
es not probed, as the wave is full */</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    /* Resolve every remote first, so only the probe sock=
ets in use get opened=2E */</span><br><span>     for (int i =3D 0; i &lt; l=
-&gt;len; i++)</span><br><span>     {</span><br><span>         results[i]=
=2Eindex =3D i;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-        const struct connec=
tion_entry *ce =3D l-&gt;array[i];</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-        if (!probe_eligible(ce) || c-&gt;sig-&gt;signal_receiv=
ed)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        if (prob=
e_eligible(l-&gt;array[i]) &amp;&amp; !c-&gt;sig-&gt;signal_received)</span=
><br><span>         {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
            continue;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
        }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        /* w=
ith --preresolve the address is already in the cache */</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-        const unsigned int flags =3D GETA=
DDR_RESOLVE | GETADDR_TRY_ONCE | GETADDR_DATAGRAM;</span><br><span style=3D=
"color: hsl(0, 100%, 40%);">-        struct addrinfo *ai =3D NULL;</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-        const bool cached =3D =
get_cached_dns_entry(c-&gt;c1=2Edns_cache, ce-&gt;remote, ce-&gt;remote_por=
t,</span><br><span style=3D"color: hsl(0, 100%, 40%);">-                   =
                              ce-&gt;af, flags, &amp;ai)</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-                            =3D=3D 0;</s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">-        if (!cached</spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">-            &amp;&amp; (op=
envpn_getaddrinfo(flags, ce-&gt;remote, ce-&gt;remote_port, 0, c-&gt;sig, c=
e-&gt;af, &amp;ai) !=3D 0</span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-                || !ai))</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-        {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-     =
       msg(D_LOW, &quot;server-probe: %s:%s: could not resolve&quot;, ce-&g=
t;remote, ce-&gt;remote_port);</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-            continue;</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-        }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   =
     /* the first address, as getaddrinfo() ordered them */</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-        if (ai-&gt;ai_family =3D=3D A=
F_INET || ai-&gt;ai_family =3D=3D AF_INET6)</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-        {</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-            probe_of[i] =3D probe_add(&amp;run, ai-&gt;ai_addr, (=
socklen_t)ai-&gt;ai_addrlen);</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-            need_af[probe_af_index(ai-&gt;ai_family)] |=3D probe_of=
[i] !=3D NULL;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-       =
     beyond +=3D probe_of[i] =3D=3D NULL;</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-        }</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-        if (!cached)</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-        {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-     =
       freeaddrinfo(ai);</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+            probe_of[i] =3D probe_resolve_remote(c, l-&gt;array[i], &a=
mp;run);</span><br><span>         }</span><br><span>     }</span><br><span>=
 </span><br><span>@@ -546,13 +679,15 @@</span><br><span> </span><br><span> =
    if (c-&gt;sig-&gt;signal_received)</span><br><span>     {</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+        probe_sockets_close(&amp;=
run);</span><br><span>         gc_free(&amp;gc);</span><br><span>         r=
eturn; /* probe again after the restart */</span><br><span>     }</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-    if (probe_sockets_open(&amp=
;run, need_af, &amp;c-&gt;options) =3D=3D 0)</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    if (probe_sockets_open(&amp;run, &amp;c-&gt;op=
tions) =3D=3D 0)</span><br><span>     {</span><br><span>         l-&gt;prob=
ed =3D true;</span><br><span>         msg(M_INFO, &quot;server-probe: nothi=
ng to probe; using configured order&quot;);</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+        probe_sockets_close(&amp;run);</span><br><s=
pan>         gc_free(&amp;gc);</span><br><span>         return;</span><br><=
span>     }</span><br><span>@@ -572,44 +707,10 @@</span><br><span>     }</s=
pan><br><span>     l-&gt;probed =3D true;</span><br><span> </span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-    /* Credit each entry with its pro=
be&#39;s outcome and log it, while results[i]</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-     * still maps to array[i]=2E */</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-    int probed =3D 0, responded =3D 0=
, unprobed =3D 0;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    =
for (int i =3D 0; i &lt; l-&gt;len; i++)</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-    {</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-        const struct connection_entry *ce =3D l-&gt;array[i];</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-        const struct probe *p =
=3D probe_of[i];</span><br><span style=3D"color: hsl(0, 100%, 40%);">-     =
   if (!p)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        {</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-            continue;</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-        }</span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-        if (!p-&gt;sent)</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-        {</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-            unprobed++;</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-            continue;</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-        }</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-        probed++;</span><br><span style=3D"color: hsl=
(0, 100%, 40%);">-        if (p-&gt;answered)</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-        {</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-            results[i]=2Eresponded =3D true;</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-            results[i]=2Ereply =3D p-&gt=
;reply;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-            re=
sponded++;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-           =
 msg(D_LOW, &quot;server-probe: %s:%s answered (priority %d, weight %d)&quo=
t;, ce-&gt;remote,</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   =
             ce-&gt;remote_port, p-&gt;reply=2Epriority, p-&gt;reply=2Eweig=
ht);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        }</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-        else</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-        {</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-            msg(D_LOW, &quot;server-probe: %s:%s d=
id not answer&quot;, ce-&gt;remote, ce-&gt;remote_port);</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-        }</span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-    }</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-    if (unprobed || beyond)</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-    {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   =
     msg(D_LOW, &quot;server-probe: %d remote(s) not probed (no usable sock=
et, or beyond %d probes)&quot;,</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-            unprobed + beyond, PROBE_WAVE_MAX);</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-    }</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-</span><br><span>     /* Rank best-first and reorder th=
e connection list accordingly=2E Without a</span><br><span>      * round-tr=
ip time every responder is a candidate, so the margin is moot=2E */</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    int probed;</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    const int responded =3D pro=
be_collect_results(l, &amp;run, probe_of, results, &amp;probed);</span><br>=
<span>     probe_rank_results(results, l-&gt;len, -1, get_random);</span><b=
r><span>     probe_apply_order(l, results, &amp;gc);</span><br><span> </spa=
n><br><span>diff --git a/src/openvpn/socket=2Ec b/src/openvpn/socket=2Ec</s=
pan><br><span>index 9d07e3e=2E=2Ed5b8be6 100644</span><br><span>--- a/src/o=
penvpn/socket=2Ec</span><br><span>+++ b/src/openvpn/socket=2Ec</span><br><s=
pan>@@ -1013,14 +1013,29 @@</span><br><span> }</span><br><span> </span><br>=
<span> void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+link_soc=
ket_local_endpoint(const struct options *o, const struct connection_entry *=
ce,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+                =
           int sock_index, const char **host, const char **port)</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    *host =3D ce-&gt;local_list-&gt;array[sock_i=
ndex]-&gt;local;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 *port =3D ce-&gt;local_list-&gt;array[sock_index]-&gt;port;</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    /* If --lport is specified in a client connection=
 block,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     * it ta=
kes precedence over the global setting=2E */</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    if (o-&gt;mode =3D=3D MODE_POINT_TO_POINT &amp=
;&amp; ce-&gt;local_port_defined)</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
        *port =3D ce-&gt;local_port;</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+void</span><br><span> link_socket_=
init_phase1(struct context *c, int sock_index, int mode)</span><br><span> {=
</span><br><span>     struct link_socket *sock =3D c-&gt;c2=2Elink_sockets[=
sock_index];</span><br><span>     struct options *o =3D &amp;c-&gt;options;=
</span><br><span>     ASSERT(sock);</span><br><span> </span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-    const char *host =3D o-&gt;ce=2Elocal_l=
ist-&gt;array[sock_index]-&gt;local;</span><br><span style=3D"color: hsl(0,=
 100%, 40%);">-    const char *port =3D o-&gt;ce=2Elocal_list-&gt;array[soc=
k_index]-&gt;port;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   const char *host, *port;</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    link_socket_local_endpoint(o, &amp;o-&gt;ce, sock_index, &amp;h=
ost, &amp;port);</span><br><span>     int proto =3D o-&gt;ce=2Elocal_list-&=
gt;array[sock_index]-&gt;proto;</span><br><span>     const char *remote_hos=
t =3D o-&gt;ce=2Eremote;</span><br><span>     const char *remote_port =3D o=
-&gt;ce=2Eremote_port;</span><br><span>@@ -1030,13 +1045,6 @@</span><br><sp=
an>         proto =3D o-&gt;ce=2Eproto;</span><br><span>     }</span><br><s=
pan> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-    /* If --lpor=
t is specified in a client connection block,</span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-     * it takes precedence over the global setting=
=2E */</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    if (o-&gt;m=
ode =3D=3D MODE_POINT_TO_POINT &amp;&amp; o-&gt;ce=2Elocal_port_defined)</s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">-    {</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-        port =3D o-&gt;ce=2Elocal_port;<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-    }</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-</span><br><span>     if (c-&gt;mode =
=3D=3D CM_CHILD_TCP || c-&gt;mode =3D=3D CM_CHILD_UDP)</span><br><span>    =
 {</span><br><span>         struct link_socket *tmp_sock =3D NULL;</span><b=
r><span>diff --git a/src/openvpn/socket=2Eh b/src/openvpn/socket=2Eh</span>=
<br><span>index 75f8191=2E=2E678af79 100644</span><br><span>--- a/src/openv=
pn/socket=2Eh</span><br><span>+++ b/src/openvpn/socket=2Eh</span><br><span>=
@@ -360,6 +360,16 @@</span><br><span>                     volatile int *sig=
nal_received);</span><br><span> </span><br><span> </span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+struct options;</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+struct connection_entry;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+/**</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
* The local address and port that socket sock_index of a connection to ce</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * binds to, if ce-&g=
t;bind_local is set=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+ */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+void link_soc=
ket_local_endpoint(const struct options *o, const struct connection_entry *=
ce,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+                =
                int sock_index, const char **host, const char **port);</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span> /*</sp=
an><br><span>  * Initialize link_socket object=2E</span><br><span>  */</spa=
n><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/o=
penvpn/+/2420?usp=3Demail">change 2420</a>=2E To unsubscribe, or for help w=
riting mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settin=
gs?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=
=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://=
schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eop=
envpn=2Enet/c/openvpn/+/2420?usp=3Demail"/><meta itemprop=3D"name" content=
=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-Message=
Type: newpatchset </div>
<div style=3D"display:none"> Gerrit-Project: openv=
pn </div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div st=
yle=3D"display:none"> Gerrit-Change-Id: I4dded6a840882d7753d71abb399e7ee4b6=
9a959c </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2420 </div=
>
<div style=3D"display:none"> Gerrit-PatchSet: 10 </div>
<div style=3D"dis=
play:none"> Gerrit-Owner: Lev Stipakov &lt;lstipakov@gmail=2Ecom&gt; </div>=

<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvp=
n@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: St=
effan Karger &lt;steffan@karger=2Eme&gt; </div>
<div style=3D"display:none"=
> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; =
</div>

</body></html>
--egjqgpkov4w=--


--===============8036658295980985978==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============8036658295980985978==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============8036658295980985978==--

