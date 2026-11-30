Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBB8C606A31C
	for <openvpn-devel@archiver.kernel.org>; Mon, 30 Nov 2026 04:24:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=fU80Qz2t;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Wag0MzfA;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=flzmRQVM;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=d+iOSucx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=z7PKc0eINwy5r9zj2FPPfGePQ5/aoAffQOVDaRrBCWw=; b=fU80Qz2tAMznzgH27u5Y6a19w0
	A887lGr2GCrfA8G/IkcKhvC3UWoqnCu6sjHMVvYgx2segnyD1+psIaKKX33PKKFhuBtjBkeU95j44
	b1hIe+xb99WO8lFObyohUSrGAGkdFyKPzQtx3cmmhC40PsHzepFBU4AD6sIRjHYbIgQo=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xXswN-000000008KT-2N3I;
	Mon, 30 Nov 2026 04:24:35 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xXswL-000000008KL-39Ac
 for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 04:24:33 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=aZElMcm6WwRkZunVjGvJ84CmJPITpgiWsfDFhXHACUQ=; b=Wag0MzfAJLsz2bgne1yLUcO5xe
 DMTdOnhqD6y14q7U4XkpsEoHk9PCP2enY9QoT4nQDO5lbanGH3tPzI0/fFjOK3droBVd/9/xxhL1m
 SYeCpo/oHBAYG4xtiwHpt8Wtr8Fvh8VHnaMJTiwO56wRce5RFMoKd6gRLKvVsRtdqQRM=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=aZElMcm6WwRkZunVjGvJ84CmJPITpgiWsfDFhXHACUQ=; b=flzmRQVModxVIR6W/bWdKFNzGr
 fChdRGg3kp1GQonvVbhc9M3qd284RkXEsolcYlx86ZywJJpH2hr5RjslboUnMurok2m3KTWOkgYjr
 KwPbRN71tSuXfO06PIwVH+wbjjMAVBK6xIdDe5oB0/vMaMTCz48rb0clcPH/BAzf67GM=;
Received: from mail-wm1-f41.google.com ([209.85.128.41])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xXswJ-000000000Mz-3IzT for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 04:24:33 +0000
Received: by mail-wm1-f41.google.com with SMTP id
 5b1f17b1804b1-4a1fbd52ab6so68622485e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Sun, 29 Nov 2026 20:24:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796012665; x=1796617465; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=aZElMcm6WwRkZunVjGvJ84CmJPITpgiWsfDFhXHACUQ=;
 b=d+iOSucxqbqN8OmzBmthorZfcCKq+yq+v7nSGBaEI5bvcXh3rFcF4aLVRlKy+rgh8Q
 QAet0ufmVkdbyw/Ty1sByHZUPrkKcZKQTGhLrXN4LTB4zkU+2cHV82EsjWBqAm3AT7nx
 nVOfJhAeLpCUKJE+iZZdYiefdthpkUeWsmudnMaoRjabBE0d+m6uGUn8eCKX4kDJsCZt
 5uCY0Gg9p+ceSbMi96rxEbLjXbMEoA+ZSgtjVpyFsH4MpfU7yfgRiihfnOSY5EHZVLWo
 tplNjuxcT4b8qSJH05H0wN7CeUTJdwXU9mcbPIIdv8bb2HFWTxx7DXr7TwjOnn7zY2nu
 Myog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796012665; x=1796617465;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=aZElMcm6WwRkZunVjGvJ84CmJPITpgiWsfDFhXHACUQ=;
 b=gl+v5m6iQrkUiG0MjQAfBcDUNgpTt993G28zUp+H89sa0v7/oaqP0VkeYW8XUm2xGZ
 15QyaNG4b7W3gU8c92Cx6NDJFieltsvRtB+c906YF8Kj3ZRSPdjJKzR+RzBE3qdGC/j4
 EgKRfhY8HTnQjbuUGGHZK8P3mYeAL+CwkhaNlDrWnqKAXVLrX+KjJ2VRN24zejtCIoNH
 2/80N3UVc9AXWPtt9xES5aC/KMfYf88sceBzDgiXaRn1T8Eka9E3wWQVPfer6Fn5jFqY
 04/UW8CP5Hw1BOifP30vPM1rEakydZbCiZV2HY8fnqs0e/SoECp18yy+rRonqryxj+/Z
 pswg==
X-Gm-Message-State: APuU4Z8kcpa60JoiR1OW6smi1QTZoht31yml+KG62O3CBAscw1rMQew5
 xo6wZ20rHMoWsWk93sZTOFCV4PVdapDEVeJdWKMsyO8yb8mi9SQm9A4FlZYOI6lWHI94IwSNNnY
 dTNzL6JJmh9HHqDg1AYgqTdM/MAnsfD5yUfTR/gZhDlQ1QBn5ZnmKne4/xxbPtuztvk5p
X-Gm-Gg: AZFdTZeofhlDUULCDGhRJ/+qKkvLEgYZW6UclfKWRE1dRcuWbHe7rYMoMbnVSsGpJVx
 adGtta6ZjVGkJJeuckmaAiVxWVUC4XAGO4QDlEhhMCF8dkpN5mN8YFPqmJz/0i0+0MvlXLQjOU6
 AreV6Iv570jaj3DuAh4EJm3Zy3GidKdL2VURDjNR6fCE6oErxxKZ2vVHMPmMf72Nkb+U/Ppsbpu
 e+t334XZ8nyDParHm5tHA+H+KZa3Micq3RULuhzgIThQQCV32+qTZ4PUwPYVvA6h/of8EW26OP/
 Rji8bvil7h0euYU3rl0abl9LCWGZxO8C3rhQiFi+z3hxwqJzAqcnOwo3Iw1uWCSsBKcPbEY4zW1
 tcu6h53xxsQbB+P8mi/4xzhgR4/sFIhpacAe02MqQt2PgynRHxoetm6sgUsvlhS7aJBanTBa5G+
 HCwllSgYqB54Tny7VKfym2MF5TcYnATAwycsTT9gciKvDmYQB6tYWyo5ZpMqa05APe/ds28WTNJ
 phR95aeKbmOAWuIB+SmfJ03lXU0m8eld02QUAlO6rNp3/X5Rj07cNW7ovxHhFf4GKdYAyAgeZ2h
 drHKlI58oO2DLxkIa5jDNbkizDrbcFAf0iQg54PHkU2bcMo8Oeab0ZVgt2njHeqINyqKneiP2/e
 tbSvGNp1Tq9VaMvW4tsmCwrkU4HICn7PTcunC/6LV9A+CIRQoJM9tb86YvI4EDh8Zm7Qoyd7Bcq
 jP1p8jWoNvS0Toffd6bxibV8bKb9ils0RVEGNA
X-Received: by 2002:a05:600c:6290:b0:4bb:741d:eba with SMTP id
 5b1f17b1804b1-4bb88824a5bmr625962315e9.13.1796012664979; 
 Sun, 29 Nov 2026 20:24:24 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf630esm63446280f8f.16.2026.11.29.20.24.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 20:24:24 -0800 (PST)
X-Google-Original-From: "Gianmarco De Gregori (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 30 Nov 2026 04:24:21 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I81fffc46c574cda873eba8864444e5c9972549f5
X-Gerrit-Change-Number: 2225
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2225?usp=email>
X-Gerrit-Commit: 49933a4b9100065c5eca13641d87bc06c382d660
In-Reply-To: <gerrit.1795171307000.I81fffc46c574cda873eba8864444e5c9972549f5@gerrit.openvpn.net>
References: <gerrit.1795171307000.I81fffc46c574cda873eba8864444e5c9972549f5@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk1MTcxMzA3MDAwLkk4MWZmZmM0NmM1NzRjZGE4NzNlYmE4ODY0NDQ0ZTVjOTk3MjU0OWY1QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <1210e8eb0021494791c7c6e6a3199f286c41a741-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xXswJ-000000000Mz-3IzT
Subject: [Openvpn-devel] [M] Change in openvpn[master]: Add --mptcp option
 for Multipath TCP transport on Linux
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Gianmarco De Gregori \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: gianmarco@mandelbit.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Gianmarco De Gregori \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============3396060715013230072=="
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3396060715013230072==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="MmuFo3/De7Q="; charset=UTF-8

--MmuFo3/De7Q=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe, =


I'd like you to reexamine a change=2E Please visit

    https://gerrit=2E=
openvpn=2Enet/c/openvpn/+/2225?usp=3Demail

to look at the new patch set (#=
2)=2E


Change subject: Add --mptcp option for Multipath TCP transport on L=
inux
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

Add --m=
ptcp option for Multipath TCP transport on Linux

With --mptcp, the TCP tra=
nsport socket is created as Multipath TCP
(IPPROTO_MPTCP)=2E If the kernel =
cannot create it, OpenVPN exits with an
error=2E The flag lives in sockflag=
s and only the TCP path honors it,
so in a multisocket setup only the TCP -=
-local entries become MPTCP=2E
The SOCKS control connection and the managem=
ent interface stay plain
TCP=2E IPPROTO_MPTCP is defined when the libc head=
ers lack it
(glibc < 2=2E32)=2E

MPTCP rejects IP(V6)_MTU_DISCOVER and IP(V=
6)_RECVERR with EOPNOTSUPP,
so that error is ignored on MPTCP sockets: a co=
nnection that fell back
to plain TCP during the handshake still gets these =
options, and
--mtu-disc has no effect on a real MPTCP connection=2E

The ke=
rnel ovpn module cannot attach to an MPTCP socket, so --mptcp
disables data=
 channel offload when a TCP transport is used=2E

Change-Id: I81fffc46c574c=
da873eba8864444e5c9972549f5
Signed-off-by: Gianmarco De Gregori <gianmarco@=
mandelbit=2Ecom>
---
M doc/man-sections/link-options=2Erst
M src/openvpn/dc=
o=2Ec
M src/openvpn/manage=2Ec
M src/openvpn/mtu=2Ec
M src/openvpn/options=
=2Ec
M src/openvpn/socket=2Ec
M src/openvpn/socket=2Eh
M src/openvpn/socket=
_util=2Eh
M src/openvpn/syshead=2Eh
9 files changed, 101 insertions(+), 16 =
deletions(-)


  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/c=
hanges/25/2225/2

diff --git a/doc/man-sections/link-options=2Erst b/doc/ma=
n-sections/link-options=2Erst
index bbdcf7f=2E=2Eeacb0a3 100644
--- a/doc/m=
an-sections/link-options=2Erst
+++ b/doc/man-sections/link-options=2Erst
@@=
 -146,6 +146,20 @@
   (:code:`p2p`)=2E OpenVPN 2=2E0 introduces a new mode =
(:code:`server`) which
   implements a multi-client server capability=2E
 
=
+--mptcp
+  Create the TCP transport sockets as Multipath TCP (MPTCP) socke=
ts=2E UDP
+  sockets are not affected, so in a multisocket setup only the T=
CP
+  ``--local`` entries use MPTCP=2E An MPTCP listening socket still acce=
pts
+  plain TCP clients=2E
+
+  Additional subflows require MPTCP endpoint=
s to be configured in the
+  kernel (``ip mptcp endpoint``); without them t=
he connection uses a
+  single subflow=2E
+
+  This option is only supporte=
d on Linux=2E If an MPTCP socket cannot be
+  created, OpenVPN exits with a=
n error=2E ``--mptcp`` disables data channel
+  offload, and ``--mtu-disc``=
 has no effect on MPTCP connections=2E
+
 --mssfix args
 
   Valid syntax:
=
diff --git a/src/openvpn/dco=2Ec b/src/openvpn/dco=2Ec
index 3c85c11=2E=2E7=
e95f4b 100644
--- a/src/openvpn/dco=2Ec
+++ b/src/openvpn/dco=2Ec
@@ -255,8=
 +255,26 @@
 }
 
 static bool
-dco_check_option_ce(const struct connection_=
entry *ce, msglvl_t msglevel, enum options_mode mode)
+dco_check_option_ce(=
const struct connection_entry *ce, msglvl_t msglevel, enum options_mode mod=
e,
+                    unsigned int sockflags)
 {
+#if defined(TARGET_LINU=
X)
+    /* the kernel ovpn module cannot attach to an MPTCP socket */
+    =
if (sockflags & SF_MPTCP)
+    {
+        bool tcp =3D !proto_is_dgram(ce->=
proto);
+        for (int i =3D 0; ce->local_list && i < ce->local_list->le=
n; i++)
+        {
+            tcp =3D tcp || !proto_is_dgram(ce->local_li=
st->array[i]->proto);
+        }
+        if (tcp)
+        {
+            =
msg(msglevel, "Note: --mptcp disables data channel offload=2E");
+         =
   return false;
+        }
+    }
+#endif
+
     if (ce->fragment)
     {
=
         msg(msglevel, "Note: --fragment disables data channel offload=2E")=
;
@@ -356,7 +374,7 @@
         const struct connection_list *l =3D o->conne=
ction_list;
         for (int i =3D 0; i < l->len; ++i)
         {
-       =
     if (!dco_check_option_ce(l->array[i], msglevel, o->mode))
+           =
 if (!dco_check_option_ce(l->array[i], msglevel, o->mode, o->sockflags))
  =
           {
                 return false;
             }
@@ -364,7 +382,7=
 @@
     }
     else
     {
-        if (!dco_check_option_ce(&o->ce, msgle=
vel, o->mode))
+        if (!dco_check_option_ce(&o->ce, msglevel, o->mode,=
 o->sockflags))
         {
             return false;
         }
diff --git=
 a/src/openvpn/manage=2Ec b/src/openvpn/manage=2Ec
index 37e9b75=2E=2Ea78da=
44 100644
--- a/src/openvpn/manage=2Ec
+++ b/src/openvpn/manage=2Ec
@@ -207=
8,7 +2078,7 @@
         else
 #endif
         {
-            man->connectio=
n=2Esd_top =3D create_socket_tcp(man->settings=2Elocal);
+            man->=
connection=2Esd_top =3D create_socket_tcp(man->settings=2Elocal, 0);
      =
       socket_bind(man->connection=2Esd_top, man->settings=2Elocal, man->se=
ttings=2Elocal->ai_family,
                         "MANAGEMENT", false, M_=
FATAL);
         }
@@ -2159,7 +2159,7 @@
     else
 #endif
     {
-        =
man->connection=2Esd_cli =3D create_socket_tcp(man->settings=2Elocal);
+   =
     man->connection=2Esd_cli =3D create_socket_tcp(man->settings=2Elocal, =
0);
         status =3D openvpn_connect(man->connection=2Esd_cli, man->sett=
ings=2Elocal->ai_addr, 5,
                                  &signal_receive=
d);
     }
diff --git a/src/openvpn/mtu=2Ec b/src/openvpn/mtu=2Ec
index 789=
2935=2E=2E6f4dc08 100644
--- a/src/openvpn/mtu=2Ec
+++ b/src/openvpn/mtu=2E=
c
@@ -31,6 +31,7 @@
 #include "error=2Eh"
 #include "integer=2Eh"
 #include=
 "mtu=2Eh"
+#include "socket_util=2Eh"
 #include "options=2Eh"
 #include "c=
rypto=2Eh"
 
@@ -222,7 +223,8 @@
 #if defined(IP_MTU_DISCOVER)
            =
 case AF_INET:
                 if (setsockopt(sd, IPPROTO_IP, IP_MTU_DISCO=
VER, (void *)&mtu_type,
-                               sizeof(mtu_type)))
=
+                               sizeof(mtu_type))
+                    && !=
(openvpn_errno() =3D=3D EOPNOTSUPP && socket_is_mptcp(sd)))
               =
  {
                     msg(M_ERR, "Error setting IP_MTU_DISCOVER type=3D%=
d on TCP/UDP socket", mtu_type);
                 }
@@ -232,7 +234,8 @@
 #i=
f defined(IPV6_MTU_DISCOVER)
             case AF_INET6:
                 i=
f (setsockopt(sd, IPPROTO_IPV6, IPV6_MTU_DISCOVER, (void *)&mtu_type,
-    =
                           sizeof(mtu_type)))
+                            =
   sizeof(mtu_type))
+                    && !(openvpn_errno() =3D=3D EOPNO=
TSUPP && socket_is_mptcp(sd)))
                 {
                     msg(=
M_ERR, "Error setting IPV6_MTU_DISCOVER type=3D%d on TCP6/UDP6 socket",
   =
                      mtu_type);
@@ -399,7 +402,8 @@
     /* see "man 7 ip"=
 (on Linux)
      * this works on IPv4 and IPv6(-dual-stack) sockets (v4-ma=
pped)
      */
-    if (setsockopt(sd, SOL_IP, IP_RECVERR, (void *)&on, siz=
eof(on)) !=3D 0)
+    if (setsockopt(sd, SOL_IP, IP_RECVERR, (void *)&on, s=
izeof(on)) !=3D 0
+        && !(openvpn_errno() =3D=3D EOPNOTSUPP && socket=
_is_mptcp(sd)))
     {
         msg(M_WARN | M_ERRNO,
             "Note: e=
nable extended error passing on TCP/UDP socket failed (IP_RECVERR)");
@@ -4=
08,7 +412,8 @@
      * this only works on IPv6 sockets
      */
     if (pr=
oto_af =3D=3D AF_INET6
-        && setsockopt(sd, IPPROTO_IPV6, IPV6_RECVER=
R, (void *)&on, sizeof(on)) !=3D 0)
+        && setsockopt(sd, IPPROTO_IPV6=
, IPV6_RECVERR, (void *)&on, sizeof(on)) !=3D 0
+        && !(openvpn_errno=
() =3D=3D EOPNOTSUPP && socket_is_mptcp(sd)))
     {
         msg(M_WARN | =
M_ERRNO,
             "Note: enable extended error passing on TCP/UDP socke=
t failed (IPV6_RECVERR)");
diff --git a/src/openvpn/options=2Ec b/src/openv=
pn/options=2Ec
index 1e0b4d8=2E=2Ef2a0e7c 100644
--- a/src/openvpn/options=
=2Ec
+++ b/src/openvpn/options=2Ec
@@ -332,6 +332,7 @@
     "--bind-dev dev=
  : Bind to the given device when making connection to a peer or\n"
     " =
                 listening for connections=2E This allows sending encrypted=
 packets\n"
     "                  via a VRF present on the system=2E\n"
+=
    "--mptcp         : Create the TCP transport sockets as Multipath TCP so=
ckets=2E\n"
 #endif
     "--txqueuelen n  : Set the tun/tap TX queue length=
 to n (Linux only)=2E\n"
     "--mlock         : Disable Paging -- ensures =
key material and tunnel\n"
@@ -5543,6 +5544,15 @@
         VERIFY_PERMISSIO=
N(OPT_P_GENERAL);
         options->sockflags |=3D SF_HOST_RANDOMIZE;
     =
}
+    else if (streq(p[0], "mptcp") && !p[1])
+    {
+        VERIFY_PERMI=
SSION(OPT_P_GENERAL);
+#if defined(TARGET_LINUX)
+        options->sockflag=
s |=3D SF_MPTCP;
+#else
+        msg(M_WARN, "Note: --mptcp is not supporte=
d by this build, ignoring");
+#endif
+    }
     else if (streq(p[0], "sete=
nv") && p[1] && !p[3])
     {
         VERIFY_PERMISSION(OPT_P_GENERAL);
di=
ff --git a/src/openvpn/socket=2Ec b/src/openvpn/socket=2Ec
index 36cb0e5=2E=
=2E41853af 100644
--- a/src/openvpn/socket=2Ec
+++ b/src/openvpn/socket=2Ec=

@@ -174,16 +174,32 @@
  */
 
 socket_descriptor_t
-create_socket_tcp(struc=
t addrinfo *addrinfo)
+create_socket_tcp(struct addrinfo *addrinfo, unsigne=
d int flags)
 {
     socket_descriptor_t sd;
 
     ASSERT(addrinfo);
     =
ASSERT(addrinfo->ai_socktype =3D=3D SOCK_STREAM);
 
-    if ((sd =3D socket=
(addrinfo->ai_family, addrinfo->ai_socktype, addrinfo->ai_protocol))
-     =
   =3D=3D SOCKET_UNDEFINED)
+    int protocol =3D addrinfo->ai_protocol;
+
=
+#if defined(TARGET_LINUX)
+    if (flags & SF_MPTCP)
     {
+        proto=
col =3D IPPROTO_MPTCP;
+    }
+#endif
+
+    sd =3D socket(addrinfo->ai_fam=
ily, addrinfo->ai_socktype, protocol);
+
+    if (sd =3D=3D SOCKET_UNDEFINE=
D)
+    {
+#if defined(TARGET_LINUX)
+        if (protocol =3D=3D IPPROTO_M=
PTCP)
+        {
+            msg(M_ERR, "Cannot create MPTCP socket (check=
 kernel support and net=2Emptcp=2Eenabled)");
+        }
+#endif
         m=
sg(M_ERR, "Cannot create TCP socket");
     }
 
@@ -357,13 +373,13 @@
     =
        struct addrinfo addrinfo_tmp =3D *addr;
             addrinfo_tmp=
=2Eai_socktype =3D SOCK_STREAM;
             addrinfo_tmp=2Eai_protocol =3D=
 IPPROTO_TCP;
-            sock->ctrl_sd =3D create_socket_tcp(&addrinfo_tm=
p);
+            sock->ctrl_sd =3D create_socket_tcp(&addrinfo_tmp, 0);
   =
          bind_local(sock);
         }
     }
     else if (addr->ai_protoc=
ol =3D=3D IPPROTO_TCP || addr->ai_socktype =3D=3D SOCK_STREAM)
     {
-    =
    sock->sd =3D create_socket_tcp(addr);
+        sock->sd =3D create_sock=
et_tcp(addr, sock->sockflags);
         socket_apply_options(sock->sd, &soc=
k->socket_buffer_sizes, sock->mark, sock->bind_dev);
         bind_local(so=
ck);
     }
@@ -1245,7 +1261,7 @@
         if (proxy_retry)
         {
    =
         openvpn_close_socket(sock->sd);
-            sock->sd =3D create_s=
ocket_tcp(sock->info=2Elsa->current_remote);
+            sock->sd =3D crea=
te_socket_tcp(sock->info=2Elsa->current_remote, sock->sockflags);
         =
}
 
     } while (proxy_retry);
diff --git a/src/openvpn/socket=2Eh b/src/o=
penvpn/socket=2Eh
index 084b9cc=2E=2Ea21b14e 100644
--- a/src/openvpn/socke=
t=2Eh
+++ b/src/openvpn/socket=2Eh
@@ -204,6 +204,7 @@
 #define SF_DCO_WIN =
          (1 << 5)
 #define SF_PREPEND_SA        (1 << 6)
 #define SF_PKTIN=
FO_COPY_IIF  (1 << 7)
+#define SF_MPTCP             (1 << 8)
     unsigned =
int sockflags;
     int mark;
     const char *bind_dev;
@@ -402,7 +403,7 @=
@
  * Low-level functions
  */
 
-socket_descriptor_t create_socket_tcp(str=
uct addrinfo *);
+socket_descriptor_t create_socket_tcp(struct addrinfo *, =
unsigned int flags);
 
 /**
  * Create a UDP socket for @p af set up the wa=
y a link socket is: --sndbuf/--rcvbuf,
diff --git a/src/openvpn/socket_util=
=2Eh b/src/openvpn/socket_util=2Eh
index a7821df=2E=2Ef3d84cc 100644
--- a/=
src/openvpn/socket_util=2Eh
+++ b/src/openvpn/socket_util=2Eh
@@ -180,6 +18=
0,23 @@
     return proto =3D=3D PROTO_TCP_CLIENT || proto =3D=3D PROTO_TCP=
_SERVER;
 }
 
+/**
+ * @brief Returns true if the socket is an MPTCP socket=

+ */
+static inline bool
+socket_is_mptcp(socket_descriptor_t sd)
+{
+#if =
defined(TARGET_LINUX)
+    int protocol =3D 0;
+    socklen_t len =3D sizeo=
f(protocol);
+
+    return getsockopt(sd, SOL_SOCKET, SO_PROTOCOL, &protoco=
l, &len) =3D=3D 0
+           && protocol =3D=3D IPPROTO_MPTCP;
+#else
+   =
 return false;
+#endif
+}
+
 int ascii2proto(const char *proto_name);
 
 sa=
_family_t ascii2af(const char *proto_name);
diff --git a/src/openvpn/syshea=
d=2Eh b/src/openvpn/syshead=2Eh
index 8f27436=2E=2E12741f1 100644
--- a/src=
/openvpn/syshead=2Eh
+++ b/src/openvpn/syshead=2Eh
@@ -398,6 +398,10 @@
 #d=
efine SOL_IP IPPROTO_IP
 #endif
 
+#if defined(TARGET_LINUX) && !defined(IP=
PROTO_MPTCP)
+#define IPPROTO_MPTCP 262
+#endif
+
 /*
  * Define type sa_fa=
mily_t if it isn't defined in the socket headers
  */

-- 
To view, visit h=
ttps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2225?usp=3Demail
To unsubscribe, =
or for help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/sett=
ings?usp=3Demail

Gerrit-MessageType: newpatchset
Gerrit-Project: openvpn
G=
errit-Branch: master
Gerrit-Change-Id: I81fffc46c574cda873eba8864444e5c9972=
549f5
Gerrit-Change-Number: 2225
Gerrit-PatchSet: 2
Gerrit-Owner: Gianmarco=
 De Gregori <gianmarco@mandelbit=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne=
-openvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esou=
rceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>=


--MmuFo3/De7Q=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Gianmarco De Gregori <strong>=
uploaded patch set #2</strong> to this change=2E</p><p><a href=3D"https://g=
errit=2Eopenvpn=2Enet/c/openvpn/+/2225?usp=3Demail">View Change</a></p><pre=
 class=3D"blocks" style=3D"font-family: monospace,monospace; white-space: p=
re-wrap;">Add --mptcp option for Multipath TCP transport on Linux<br><br>Wi=
th --mptcp, the TCP transport socket is created as Multipath TCP<br>(IPPROT=
O_MPTCP)=2E If the kernel cannot create it, OpenVPN exits with an<br>error=
=2E The flag lives in sockflags and only the TCP path honors it,<br>so in a=
 multisocket setup only the TCP --local entries become MPTCP=2E<br>The SOCK=
S control connection and the management interface stay plain<br>TCP=2E IPPR=
OTO_MPTCP is defined when the libc headers lack it<br>(glibc &lt; 2=2E32)=
=2E<br><br>MPTCP rejects IP(V6)_MTU_DISCOVER and IP(V6)_RECVERR with EOPNOT=
SUPP,<br>so that error is ignored on MPTCP sockets: a connection that fell =
back<br>to plain TCP during the handshake still gets these options, and<br>=
--mtu-disc has no effect on a real MPTCP connection=2E<br><br>The kernel ov=
pn module cannot attach to an MPTCP socket, so --mptcp<br>disables data cha=
nnel offload when a TCP transport is used=2E<br><br>Change-Id: I81fffc46c57=
4cda873eba8864444e5c9972549f5<br>Signed-off-by: Gianmarco De Gregori &lt;gi=
anmarco@mandelbit=2Ecom&gt;<br>---<br>M doc/man-sections/link-options=2Erst=
<br>M src/openvpn/dco=2Ec<br>M src/openvpn/manage=2Ec<br>M src/openvpn/mtu=
=2Ec<br>M src/openvpn/options=2Ec<br>M src/openvpn/socket=2Ec<br>M src/open=
vpn/socket=2Eh<br>M src/openvpn/socket_util=2Eh<br>M src/openvpn/syshead=2E=
h<br>9 files changed, 101 insertions(+), 16 deletions(-)<br><br></pre><pre =
class=3D"blocks" style=3D"font-family: monospace,monospace; white-space: pr=
e-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/2=
5/2225/2</pre><pre style=3D"font-family: monospace,monospace; white-space: =
pre-wrap;"><span>diff --git a/doc/man-sections/link-options=2Erst b/doc/man=
-sections/link-options=2Erst</span><br><span>index bbdcf7f=2E=2Eeacb0a3 100=
644</span><br><span>--- a/doc/man-sections/link-options=2Erst</span><br><sp=
an>+++ b/doc/man-sections/link-options=2Erst</span><br><span>@@ -146,6 +146=
,20 @@</span><br><span>   (:code:`p2p`)=2E OpenVPN 2=2E0 introduces a new m=
ode (:code:`server`) which</span><br><span>   implements a multi-client ser=
ver capability=2E</span><br><span> </span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+--mptcp</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+  Create the TCP transport sockets as Multipath TCP (MPTCP) sockets=2E =
UDP</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  sockets are no=
t affected, so in a multisocket setup only the TCP</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+  ``--local`` entries use MPTCP=2E An MPTCP =
listening socket still accepts</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+  plain TCP clients=2E</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  Add=
itional subflows require MPTCP endpoints to be configured in the</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+  kernel (``ip mptcp endpoint`=
`); without them the connection uses a</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+  single subflow=2E</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
  This option is only supported on Linux=2E If an MPTCP socket cannot be</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+  created, OpenVPN exi=
ts with an error=2E ``--mptcp`` disables data channel</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+  offload, and ``--mtu-disc`` has no effe=
ct on MPTCP connections=2E</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+</span><br><span> --mssfix args</span><br><span> </span><br><span>  =
 Valid syntax:</span><br><span>diff --git a/src/openvpn/dco=2Ec b/src/openv=
pn/dco=2Ec</span><br><span>index 3c85c11=2E=2E7e95f4b 100644</span><br><spa=
n>--- a/src/openvpn/dco=2Ec</span><br><span>+++ b/src/openvpn/dco=2Ec</span=
><br><span>@@ -255,8 +255,26 @@</span><br><span> }</span><br><span> </span>=
<br><span> static bool</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-dco_check_option_ce(const struct connection_entry *ce, msglvl_t msglevel, =
enum options_mode mode)</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+dco_check_option_ce(const struct connection_entry *ce, msglvl_t msgleve=
l, enum options_mode mode,</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+                    unsigned int sockflags)</span><br><span> {</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+#if defined(TARGET_LINUX)=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* the kernel o=
vpn module cannot attach to an MPTCP socket */</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    if (sockflags &amp; SF_MPTCP)</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+        bool tcp =3D !proto_is_dgram(ce-&gt;prot=
o);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        for (int=
 i =3D 0; ce-&gt;local_list &amp;&amp; i &lt; ce-&gt;local_list-&gt;len; i+=
+)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        {</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+            tcp =3D tcp || =
!proto_is_dgram(ce-&gt;local_list-&gt;array[i]-&gt;proto);</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+        if (tcp)</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+            msg(msglevel, &quot;Note: --mptcp disables data=
 channel offload=2E&quot;);</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+            return false;</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+        }</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#endif</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span>     i=
f (ce-&gt;fragment)</span><br><span>     {</span><br><span>         msg(msg=
level, &quot;Note: --fragment disables data channel offload=2E&quot;);</spa=
n><br><span>@@ -356,7 +374,7 @@</span><br><span>         const struct conne=
ction_list *l =3D o-&gt;connection_list;</span><br><span>         for (int =
i =3D 0; i &lt; l-&gt;len; ++i)</span><br><span>         {</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-            if (!dco_check_option_ce(l=
-&gt;array[i], msglevel, o-&gt;mode))</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+            if (!dco_check_option_ce(l-&gt;array[i], msgl=
evel, o-&gt;mode, o-&gt;sockflags))</span><br><span>             {</span><b=
r><span>                 return false;</span><br><span>             }</span=
><br><span>@@ -364,7 +382,7 @@</span><br><span>     }</span><br><span>     =
else</span><br><span>     {</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-        if (!dco_check_option_ce(&amp;o-&gt;ce, msglevel, o-&gt;mode)=
)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        if (!dco_c=
heck_option_ce(&amp;o-&gt;ce, msglevel, o-&gt;mode, o-&gt;sockflags))</span=
><br><span>         {</span><br><span>             return false;</span><br>=
<span>         }</span><br><span>diff --git a/src/openvpn/manage=2Ec b/src/=
openvpn/manage=2Ec</span><br><span>index 37e9b75=2E=2Ea78da44 100644</span>=
<br><span>--- a/src/openvpn/manage=2Ec</span><br><span>+++ b/src/openvpn/ma=
nage=2Ec</span><br><span>@@ -2078,7 +2078,7 @@</span><br><span>         els=
e</span><br><span> #endif</span><br><span>         {</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-            man-&gt;connection=2Esd_top =3D=
 create_socket_tcp(man-&gt;settings=2Elocal);</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+            man-&gt;connection=2Esd_top =3D creat=
e_socket_tcp(man-&gt;settings=2Elocal, 0);</span><br><span>             soc=
ket_bind(man-&gt;connection=2Esd_top, man-&gt;settings=2Elocal, man-&gt;set=
tings=2Elocal-&gt;ai_family,</span><br><span>                         &quot=
;MANAGEMENT&quot;, false, M_FATAL);</span><br><span>         }</span><br><s=
pan>@@ -2159,7 +2159,7 @@</span><br><span>     else</span><br><span> #endif=
</span><br><span>     {</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-        man-&gt;connection=2Esd_cli =3D create_socket_tcp(man-&gt;setting=
s=2Elocal);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
man-&gt;connection=2Esd_cli =3D create_socket_tcp(man-&gt;settings=2Elocal,=
 0);</span><br><span>         status =3D openvpn_connect(man-&gt;connection=
=2Esd_cli, man-&gt;settings=2Elocal-&gt;ai_addr, 5,</span><br><span>       =
                           &amp;signal_received);</span><br><span>     }</s=
pan><br><span>diff --git a/src/openvpn/mtu=2Ec b/src/openvpn/mtu=2Ec</span>=
<br><span>index 7892935=2E=2E6f4dc08 100644</span><br><span>--- a/src/openv=
pn/mtu=2Ec</span><br><span>+++ b/src/openvpn/mtu=2Ec</span><br><span>@@ -31=
,6 +31,7 @@</span><br><span> #include &quot;error=2Eh&quot;</span><br><span=
> #include &quot;integer=2Eh&quot;</span><br><span> #include &quot;mtu=2Eh&=
quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#include &quot=
;socket_util=2Eh&quot;</span><br><span> #include &quot;options=2Eh&quot;</s=
pan><br><span> #include &quot;crypto=2Eh&quot;</span><br><span> </span><br>=
<span>@@ -222,7 +223,8 @@</span><br><span> #if defined(IP_MTU_DISCOVER)</sp=
an><br><span>             case AF_INET:</span><br><span>                 if=
 (setsockopt(sd, IPPROTO_IP, IP_MTU_DISCOVER, (void *)&amp;mtu_type,</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-                            =
   sizeof(mtu_type)))</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+                               sizeof(mtu_type))</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+                    &amp;&amp; !(openvpn_err=
no() =3D=3D EOPNOTSUPP &amp;&amp; socket_is_mptcp(sd)))</span><br><span>   =
              {</span><br><span>                     msg(M_ERR, &quot;Error=
 setting IP_MTU_DISCOVER type=3D%d on TCP/UDP socket&quot;, mtu_type);</spa=
n><br><span>                 }</span><br><span>@@ -232,7 +234,8 @@</span><b=
r><span> #if defined(IPV6_MTU_DISCOVER)</span><br><span>             case A=
F_INET6:</span><br><span>                 if (setsockopt(sd, IPPROTO_IPV6, =
IPV6_MTU_DISCOVER, (void *)&amp;mtu_type,</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-                               sizeof(mtu_type)))</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+                         =
      sizeof(mtu_type))</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+                    &amp;&amp; !(openvpn_errno() =3D=3D EOPNOTSUPP &amp=
;&amp; socket_is_mptcp(sd)))</span><br><span>                 {</span><br><=
span>                     msg(M_ERR, &quot;Error setting IPV6_MTU_DISCOVER =
type=3D%d on TCP6/UDP6 socket&quot;,</span><br><span>                      =
   mtu_type);</span><br><span>@@ -399,7 +402,8 @@</span><br><span>     /* s=
ee &quot;man 7 ip&quot; (on Linux)</span><br><span>      * this works on IP=
v4 and IPv6(-dual-stack) sockets (v4-mapped)</span><br><span>      */</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-    if (setsockopt(sd, SOL_=
IP, IP_RECVERR, (void *)&amp;on, sizeof(on)) !=3D 0)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    if (setsockopt(sd, SOL_IP, IP_RECVERR=
, (void *)&amp;on, sizeof(on)) !=3D 0</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+        &amp;&amp; !(openvpn_errno() =3D=3D EOPNOTSUPP &a=
mp;&amp; socket_is_mptcp(sd)))</span><br><span>     {</span><br><span>     =
    msg(M_WARN | M_ERRNO,</span><br><span>             &quot;Note: enable e=
xtended error passing on TCP/UDP socket failed (IP_RECVERR)&quot;);</span><=
br><span>@@ -408,7 +412,8 @@</span><br><span>      * this only works on IPv=
6 sockets</span><br><span>      */</span><br><span>     if (proto_af =3D=3D=
 AF_INET6</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        &amp=
;&amp; setsockopt(sd, IPPROTO_IPV6, IPV6_RECVERR, (void *)&amp;on, sizeof(o=
n)) !=3D 0)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
&amp;&amp; setsockopt(sd, IPPROTO_IPV6, IPV6_RECVERR, (void *)&amp;on, size=
of(on)) !=3D 0</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
   &amp;&amp; !(openvpn_errno() =3D=3D EOPNOTSUPP &amp;&amp; socket_is_mptc=
p(sd)))</span><br><span>     {</span><br><span>         msg(M_WARN | M_ERRN=
O,</span><br><span>             &quot;Note: enable extended error passing o=
n TCP/UDP socket failed (IPV6_RECVERR)&quot;);</span><br><span>diff --git a=
/src/openvpn/options=2Ec b/src/openvpn/options=2Ec</span><br><span>index 1e=
0b4d8=2E=2Ef2a0e7c 100644</span><br><span>--- a/src/openvpn/options=2Ec</sp=
an><br><span>+++ b/src/openvpn/options=2Ec</span><br><span>@@ -332,6 +332,7=
 @@</span><br><span>     &quot;--bind-dev dev  : Bind to the given device w=
hen making connection to a peer or\n&quot;</span><br><span>     &quot;     =
             listening for connections=2E This allows sending encrypted pac=
kets\n&quot;</span><br><span>     &quot;                  via a VRF present=
 on the system=2E\n&quot;</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    &quot;--mptcp         : Create the TCP transport sockets as Multi=
path TCP sockets=2E\n&quot;</span><br><span> #endif</span><br><span>     &q=
uot;--txqueuelen n  : Set the tun/tap TX queue length to n (Linux only)=2E\=
n&quot;</span><br><span>     &quot;--mlock         : Disable Paging -- ensu=
res key material and tunnel\n&quot;</span><br><span>@@ -5543,6 +5544,15 @@<=
/span><br><span>         VERIFY_PERMISSION(OPT_P_GENERAL);</span><br><span>=
         options-&gt;sockflags |=3D SF_HOST_RANDOMIZE;</span><br><span>    =
 }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    else if (stre=
q(p[0], &quot;mptcp&quot;) &amp;&amp; !p[1])</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+        VERIFY_PERMISSION(OPT_P_GENERAL);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+#if defined(TARGET_LINUX)</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+        options-&gt;sockflags |=3D =
SF_MPTCP;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#else</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+        msg(M_WARN, &quo=
t;Note: --mptcp is not supported by this build, ignoring&quot;);</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span>     else if (streq=
(p[0], &quot;setenv&quot;) &amp;&amp; p[1] &amp;&amp; !p[3])</span><br><spa=
n>     {</span><br><span>         VERIFY_PERMISSION(OPT_P_GENERAL);</span><=
br><span>diff --git a/src/openvpn/socket=2Ec b/src/openvpn/socket=2Ec</span=
><br><span>index 36cb0e5=2E=2E41853af 100644</span><br><span>--- a/src/open=
vpn/socket=2Ec</span><br><span>+++ b/src/openvpn/socket=2Ec</span><br><span=
>@@ -174,16 +174,32 @@</span><br><span>  */</span><br><span> </span><br><sp=
an> socket_descriptor_t</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-create_socket_tcp(struct addrinfo *addrinfo)</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+create_socket_tcp(struct addrinfo *addrinfo, uns=
igned int flags)</span><br><span> {</span><br><span>     socket_descriptor_=
t sd;</span><br><span> </span><br><span>     ASSERT(addrinfo);</span><br><s=
pan>     ASSERT(addrinfo-&gt;ai_socktype =3D=3D SOCK_STREAM);</span><br><sp=
an> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-    if ((sd =3D s=
ocket(addrinfo-&gt;ai_family, addrinfo-&gt;ai_socktype, addrinfo-&gt;ai_pro=
tocol))</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        =3D=3D=
 SOCKET_UNDEFINED)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   int protocol =3D addrinfo-&gt;ai_protocol;</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+#if defined(TARGET_LINUX)</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    if (flags &amp; SF_MPTCP)</span><br><span>     {</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+        protocol =3D IPPROTO_=
MPTCP;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    sd =3D socket(addrinfo-&gt;ai_family, addrinfo-&gt;ai_s=
ocktype, protocol);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (sd =3D=3D S=
OCKET_UNDEFINED)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#if defined(TARGE=
T_LINUX)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        if =
(protocol =3D=3D IPPROTO_MPTCP)</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+        {</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+            msg(M_ERR, &quot;Cannot create MPTCP socket (check kernel sup=
port and net=2Emptcp=2Eenabled)&quot;);</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+        }</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+#endif</span><br><span>         msg(M_ERR, &quot;Cannot create TC=
P socket&quot;);</span><br><span>     }</span><br><span> </span><br><span>@=
@ -357,13 +373,13 @@</span><br><span>             struct addrinfo addrinfo_=
tmp =3D *addr;</span><br><span>             addrinfo_tmp=2Eai_socktype =3D =
SOCK_STREAM;</span><br><span>             addrinfo_tmp=2Eai_protocol =3D IP=
PROTO_TCP;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-           =
 sock-&gt;ctrl_sd =3D create_socket_tcp(&amp;addrinfo_tmp);</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+            sock-&gt;ctrl_sd =3D cr=
eate_socket_tcp(&amp;addrinfo_tmp, 0);</span><br><span>             bind_lo=
cal(sock);</span><br><span>         }</span><br><span>     }</span><br><spa=
n>     else if (addr-&gt;ai_protocol =3D=3D IPPROTO_TCP || addr-&gt;ai_sock=
type =3D=3D SOCK_STREAM)</span><br><span>     {</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-        sock-&gt;sd =3D create_socket_tcp(addr);<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+        sock-&gt;sd =
=3D create_socket_tcp(addr, sock-&gt;sockflags);</span><br><span>         s=
ocket_apply_options(sock-&gt;sd, &amp;sock-&gt;socket_buffer_sizes, sock-&g=
t;mark, sock-&gt;bind_dev);</span><br><span>         bind_local(sock);</spa=
n><br><span>     }</span><br><span>@@ -1245,7 +1261,7 @@</span><br><span>  =
       if (proxy_retry)</span><br><span>         {</span><br><span>        =
     openvpn_close_socket(sock-&gt;sd);</span><br><span style=3D"color: hsl=
(0, 100%, 40%);">-            sock-&gt;sd =3D create_socket_tcp(sock-&gt;in=
fo=2Elsa-&gt;current_remote);</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+            sock-&gt;sd =3D create_socket_tcp(sock-&gt;info=2Elsa=
-&gt;current_remote, sock-&gt;sockflags);</span><br><span>         }</span>=
<br><span> </span><br><span>     } while (proxy_retry);</span><br><span>dif=
f --git a/src/openvpn/socket=2Eh b/src/openvpn/socket=2Eh</span><br><span>i=
ndex 084b9cc=2E=2Ea21b14e 100644</span><br><span>--- a/src/openvpn/socket=
=2Eh</span><br><span>+++ b/src/openvpn/socket=2Eh</span><br><span>@@ -204,6=
 +204,7 @@</span><br><span> #define SF_DCO_WIN           (1 &lt;&lt; 5)</sp=
an><br><span> #define SF_PREPEND_SA        (1 &lt;&lt; 6)</span><br><span> =
#define SF_PKTINFO_COPY_IIF  (1 &lt;&lt; 7)</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+#define SF_MPTCP             (1 &lt;&lt; 8)</span><=
br><span>     unsigned int sockflags;</span><br><span>     int mark;</span>=
<br><span>     const char *bind_dev;</span><br><span>@@ -402,7 +403,7 @@</s=
pan><br><span>  * Low-level functions</span><br><span>  */</span><br><span>=
 </span><br><span style=3D"color: hsl(0, 100%, 40%);">-socket_descriptor_t =
create_socket_tcp(struct addrinfo *);</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+socket_descriptor_t create_socket_tcp(struct addrinfo *, =
unsigned int flags);</span><br><span> </span><br><span> /**</span><br><span=
>  * Create a UDP socket for @p af set up the way a link socket is: --sndbu=
f/--rcvbuf,</span><br><span>diff --git a/src/openvpn/socket_util=2Eh b/src/=
openvpn/socket_util=2Eh</span><br><span>index a7821df=2E=2Ef3d84cc 100644</=
span><br><span>--- a/src/openvpn/socket_util=2Eh</span><br><span>+++ b/src/=
openvpn/socket_util=2Eh</span><br><span>@@ -180,6 +180,23 @@</span><br><spa=
n>     return proto =3D=3D PROTO_TCP_CLIENT || proto =3D=3D PROTO_TCP_SERVE=
R;</span><br><span> }</span><br><span> </span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+/**</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+ * @brief Returns true if the socket is an MPTCP socket</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+ */</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+static inline bool</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+socket_is_mptcp(socket_descriptor_t sd)</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+#if defined(TARGET_LINUX)</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    int protocol =3D 0;</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    socklen_t len =3D sizeof(protocol);<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    return getsockopt(sd, SOL_SOCKET, S=
O_PROTOCOL, &amp;protocol, &amp;len) =3D=3D 0</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+           &amp;&amp; protocol =3D=3D IPPROTO_MPT=
CP;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#else</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    return false;</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+</span><br><span> int ascii2proto(const char *proto_name);</spa=
n><br><span> </span><br><span> sa_family_t ascii2af(const char *proto_name)=
;</span><br><span>diff --git a/src/openvpn/syshead=2Eh b/src/openvpn/syshea=
d=2Eh</span><br><span>index 8f27436=2E=2E12741f1 100644</span><br><span>---=
 a/src/openvpn/syshead=2Eh</span><br><span>+++ b/src/openvpn/syshead=2Eh</s=
pan><br><span>@@ -398,6 +398,10 @@</span><br><span> #define SOL_IP IPPROTO_=
IP</span><br><span> #endif</span><br><span> </span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+#if defined(TARGET_LINUX) &amp;&amp; !defined(IPPR=
OTO_MPTCP)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#define I=
PPROTO_MPTCP 262</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#en=
dif</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span=
> /*</span><br><span>  * Define type sa_family_t if it isn&#39;t defined in=
 the socket headers</span><br><span>  */</span><br></pre><p>To view, visit =
<a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2225?usp=3Demail">cha=
nge 2225</a>=2E To unsubscribe, or for help writing mail filters, visit <a =
href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=
=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div it=
emscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><li=
nk itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2225=
?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div=
>

<div style=3D"display:none"> Gerrit-MessageType: newpatchset </div>
<div=
 style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"displ=
ay:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-=
Change-Id: I81fffc46c574cda873eba8864444e5c9972549f5 </div>
<div style=3D"d=
isplay:none"> Gerrit-Change-Number: 2225 </div>
<div style=3D"display:none"=
> Gerrit-PatchSet: 2 </div>
<div style=3D"display:none"> Gerrit-Owner: Gian=
marco De Gregori &lt;gianmarco@mandelbit=2Ecom&gt; </div>
<div style=3D"dis=
play:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt=
; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-=
devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Ger=
rit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>

</bo=
dy></html>
--MmuFo3/De7Q=--


--===============3396060715013230072==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============3396060715013230072==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============3396060715013230072==--

