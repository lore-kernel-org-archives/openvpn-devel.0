Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFBEF606A31A
	for <openvpn-devel@archiver.kernel.org>; Tue, 22 Dec 2026 11:16:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=nGTYiCJ6;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Q1JT8szA;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Ft0UxCQA;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=OxWYR0Pw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8FWoJzC/pi0GRy+ZtvILzkM0BrxjfyuY3HAxeO7L2ig=; b=nGTYiCJ6sWMsx21X2VMy+7qlu0
	+Vonln20IRc6G/tF2ExDVhuobxX6EaaWLQHc2/G7tQpXpDvZi5x7e3DoQkhYcTvgTCJtst9sb+qJg
	tN8WRB2g9Yi/inV00nY/zP4rqpnfOjrv19f8GtUuKCpkiHx8tF+oLVgHZvsnaxXAhs50=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xfxrV-000000000FV-1GTK;
	Tue, 22 Dec 2026 11:16:57 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xfxrT-000000000FK-13O1
 for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 11:16:55 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=rEOw6XoUOv2QM0H/unBSCOfdQ5FcdctG264Wgvz6gsc=; b=Q1JT8szAhnJATUq4nEGs9/fQ0a
 Y8F5kep9Vv9nYs6zEIftK1QvBdGJoF0vbSp6fgqgmtPYGU9aUK/5JyXfGJ+3cF2X83nK8EvXZ50iM
 igzT6IK40sNqkE/wc++F0B6pe2fVClSvNosFaovnS2UaeYXpne14BTV0DJgyzBj3+vmI=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=rEOw6XoUOv2QM0H/unBSCOfdQ5FcdctG264Wgvz6gsc=; b=Ft0UxCQABxg2jDXFW0KOdAFqby
 9KP0dTjvMN1JDGdZ+T4yiND1azOCPA3OGO7mQ9UD2De+Q/q6f6Brd22bboApihRykPnq0ZgENY5X3
 ISs0r5auKkT/O6jmC2TxUNKsS26JXFM8tXFDD1Q/wtj0XSSt7j5O+lP5MWbZprZBXyOQ=;
Received: from mail-wm1-f45.google.com ([209.85.128.45])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xfxrP-000000007Ua-2o7O for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 11:16:55 +0000
Received: by mail-wm1-f45.google.com with SMTP id
 5b1f17b1804b1-4bd92ae9808so5753615e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 22 Dec 2026 03:16:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797938205; x=1798543005; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=rEOw6XoUOv2QM0H/unBSCOfdQ5FcdctG264Wgvz6gsc=;
 b=OxWYR0PwF2bq/oXs045VtPHT/XZv8a6ehW2EHf887sle63xstj+Vo3YTixdA7KZ2hl
 Arhamuj2vuHoVk11np/nhVe68GAOUDjwPYeUscrCMurLA9yLYZsas5bBGERjbbLtb4P3
 /HBSE7Dez9F0RvC35E+JkVr4PsaGvXLR+Uf+ouVxh5zqBa3aXOhCSRlM3CqR7sBxrHMe
 Pj6RGHKyt66E0B83oe+GCzPPEfgMd3XiwgcQqOeQshzjO+rSr0Hk+zAnoaBKWnN/icGI
 IHz8T6Uxu8MnacT8J9pr/zKR7q/iYuvczxqcsSPsWOCjkllj94klD33MMSMiOcDGEK0C
 mDZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797938205; x=1798543005;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=rEOw6XoUOv2QM0H/unBSCOfdQ5FcdctG264Wgvz6gsc=;
 b=Npd/jnVQlri8H/cEm4BTJQ/Losk71y3CVItW3uXIOtP8EKlCupiZ6chH0ogHe1rrHF
 IlLLgKtedQhl9y3uxg9kEE1Ssq1BkjwBZ3BxRdTZtB5TiEKqU28Z0llgmtwIdbLQEwdI
 if1cpAMQXVntRuAnz8EUzHmWpfK5oqzeuImNjjpfJvluLZtbhftxXABigwHBUULhoEUt
 RiwIJwEFVQydsu4byUBljIgh3G7AW81inq2+WftI9zMLe8BQcTxuqML2Rk1lDvKuHQHF
 J12PqoL2VNFOTlsMEPPz22oeqGiHDnUDNQ6T7pBk3VTigQxG2OxlAQ8nDbFK2CYxBbhH
 jw0g==
X-Gm-Message-State: AB4q+uEcijSivBuo1Vscg+QaTm7U4wK5lPzomiJJbD/JZn0u+jayo5nw
 b7idhu7FT1trKpXV8XTGomEK29PlZEwq4+LVAsPv3IpNsLWzjRTC41qPwAFgkL6epZrPCrZAL9D
 pvyaWk6bHRY6zxmZ7TXJjygL2QwNeN44rKQGsrD1XISuWY0NszfMy0ot/q85zOCEkN5M8uPVMqC
 VAj5MCpw==
X-Gm-Gg: AZFdTZfcvSZtD7vmFVXt5r390/UqJw7ynif14FnLECQpFQmDCBrTYySqWlBEiYqqZAt
 WrLPRwaH0GI4zWtmeFPodcxeifsbudgAF4G5oBs6XS8FwbAdRlqeApKXZ79bWd/gwzvgOo7jaru
 PYpMErOc0kVqoKImybzusKIanTGNUfnJ+k/LxCafbZYryFjWAGvLn8c9IEALnCSD72T8j4P8tJ9
 nVn1LrzmA7DM6nb0tOke4lqlZwjZw+GjyLd6p5wGvms36pyuXuF0lIXmBV+1vEZeTA1RJu/TNCf
 N9KI1wL6Yr4LjlnRB6pnj0xru9k2tjr/eXzzefSrcGqSL56QE0pxWbqDc3hX1ZFEocPjrPboBfo
 z+iIclIZfI7I7ImV449GNsoJUhy4RRUK/IzMkWbaLGHgb1kwuzTz6RCYkmx9t1er1xwuX1iAhLO
 2ljub7DIkyTibz5HRs2fAeLzgBP//JLVcj8YNHM4gJfk0ApvWJZm26NqF/d3az+6Re3HzoRTSzC
 RhiogmZLd8zswwG0aIDgjRsBVqoGKo/aKAg3oHj73FXkehPJkka1TQZtMnD34HxkOxTplezNcCq
 x1RQibZUBB1P2Nz6E7zcY6dsmRz+ULNQOWjdmq/rGQoTxyuuS7x8SyWlfb5kDoHaFe6PWTiOpWK
 XJm9AydFeGC6sqjdsKrNZnobf9MrjQXEbB2tizdeUcl6oW4o7uy9yBDA47HJfaopUDYQpqjaUae
 hrPWqvbjQHyuCqjdeCYg2hDqmArfYLBSJO+KIzjQ==
X-Received: by 2002:a05:600c:3ba1:b0:4a2:59:f568 with SMTP id
 5b1f17b1804b1-4bdcf8c956cmr31876425e9.14.1797938204718; 
 Tue, 22 Dec 2026 03:16:44 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb734a072sm210588295e9.8.2026.12.22.03.16.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 03:16:44 -0800 (PST)
X-Google-Original-From: "Lev Stipakov (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 22 Dec 2026 11:16:43 +0000
To: Steffan Karger <steffan@karger.me>, Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 6
X-Gerrit-Change-Id: I4dded6a840882d7753d71abb399e7ee4b69a959c
X-Gerrit-Change-Number: 2420
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2420?usp=email>
X-Gerrit-Commit: 59f08ee60c5a6587a9772fa023efa6a9183e3c9f
In-Reply-To: <gerrit.1796998439000.I4dded6a840882d7753d71abb399e7ee4b69a959c@gerrit.openvpn.net>
References: <gerrit.1796998439000.I4dded6a840882d7753d71abb399e7ee4b69a959c@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2OTk4NDM5MDAwLkk0ZGRlZDZhODQwODgyZDc3NTNkNzFhYmIzOTllN2VlNGI2OWE5NTljQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <64cb3fd4104f59e9328b1b80e2ce40cb24b92ba0-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xfxrP-000000007Ua-2o7O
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
Content-Type: multipart/mixed; boundary="===============2793002574455171384=="
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,
	SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2793002574455171384==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="9EmNbKcmWJM="; charset=UTF-8

--9EmNbKcmWJM=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Lev Stipakov, Steffan K=
arger=2E

Hello Arne Schwabe, Steffan Karger, 

I'd like you to reexamine a=
 change=2E Please visit

    https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/242=
0?usp=3Demail

to look at the new patch set (#6)=2E

The following approval=
s got outdated and were removed:
Code-Review-1 by Steffan Karger


Change s=
ubject: probe: Bind probe sockets like the connection socket
=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

probe: Bind probe sockets=
 like the connection socket

A remote whose connection binds locally (--loc=
al, --lport, --bind, or
the default without --client/--pull/--nobind) disab=
led probing for the
whole list, since the probe would leave from a differen=
t source=2E

Bind each probe socket to the address and port the connection =
socket
will use, so the probe passes the same firewall and NAT=2E There is =
one
probe socket per address family and local binding, and a reply only
cou=
nts on the socket its probe left from=2E IPv6 ones are IPv6-only, so
they c=
an share a port with an IPv4 one=2E If a bind fails, those remotes
are not =
probed; the rest are=2E All are closed before the connection
socket binds=
=2E

link_socket_local_endpoint() takes the local address and port, with
--=
lport in a connection block taking precedence over the global one,
out of l=
ink_socket_init_phase1(), so the probes use the same rule=2E

A reply that =
arrives after the probe socket closed reaches the
connection socket bound t=
o the same port, usually from another server
than the one being connected t=
o=2E With --server-probe it is dropped
quietly before the source address ch=
eck, until replies are used to
continue the handshake=2E

Change-Id: I4dded=
6a840882d7753d71abb399e7ee4b69a959c
Signed-off-by: Lev Stipakov <lev@openvp=
n=2Enet>
---
M doc/man-sections/client-options=2Erst
M src/openvpn/forward=
=2Ec
M src/openvpn/probe_client=2Ec
M src/openvpn/socket=2Ec
M src/openvpn/=
socket=2Eh
5 files changed, 298 insertions(+), 165 deletions(-)


  git pul=
l ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/20/2420/6

diff -=
-git a/doc/man-sections/client-options=2Erst b/doc/man-sections/client-opti=
ons=2Erst
index 4960308=2E=2Edd4b283 100644
--- a/doc/man-sections/client-o=
ptions=2Erst
+++ b/doc/man-sections/client-options=2Erst
@@ -614,14 +614,16=
 @@
   their configured order=2E A reply counts only if it comes from the a=
ddress
   and port the probe went to=2E
 
+  If the connection to a remote =
binds locally (``--local``, ``--lport``,
+  ``--bind``, or the default with=
out ``--client``, ``--pull`` or
+  ``--nobind``), its probe is sent from th=
e same address and port=2E
+
   No remote is probed if any UDP remote uses =
control-channel wrapping
   (``--tls-auth``, ``--tls-crypt`` or ``--tls-cry=
pt-v2``), which the probe
-  does not support yet, or binds a local address=
 (``--local``,
-  ``--lport``, ``--bind``, or by default without ``--client=
``, ``--pull``
-  or ``--nobind``), nor with ``--ip-remote-hint`` or
+  doe=
s not support yet, nor with ``--ip-remote-hint`` or
   ``--remote-random-ho=
stname``=2E
 
-  At most 32 addresses are probed; further remotes are not=
=2E The probes go
+  At most 32 probes are sent; further remotes are not pr=
obed=2E The probes go
   out 5 ms apart=2E Replies are collected until 50 m=
s after the first reply,
   or after the final probe if that was sent later=
, so probing usually
   delays the first connection attempt by the time nee=
ded to resolve each
diff --git a/src/openvpn/forward=2Ec b/src/openvpn/forw=
ard=2Ec
index fb2402b=2E=2E4b8f2c9 100644
--- a/src/openvpn/forward=2Ec
+++=
 b/src/openvpn/forward=2Ec
@@ -1054,6 +1054,18 @@
     msg(D_LINK_RW, "%s R=
EAD [%d] from %s: %s", proto2ascii(lsi->proto, lsi->af, true),
         BLE=
N(&c->c2=2Ebuf), print_link_socket_actual(&c->c2=2Efrom, &gc), PROTO_DUMP(&=
c->c2=2Ebuf, &gc));
 
+    /* With --server-probe, a probe reply can come i=
n after the probe socket
+     * closed, on a connection socket bound to th=
e same port=2E Drop it before
+     * the source address check, as it usual=
ly comes from another server than
+     * the one we connect to=2E */
+    =
if (c->c2=2Ebuf=2Elen > 0 && c->options=2Eserver_probe && proto_is_udp(lsi-=
>proto)
+        && (*BPTR(&c->c2=2Ebuf) >> P_OPCODE_SHIFT) =3D=3D P_CONTRO=
L_V2)
+    {
+        msg(D_LOW, "server-probe: dropping a late probe reply=
 from %s",
+            print_link_socket_actual(&c->c2=2Efrom, &gc));
+   =
     c->c2=2Ebuf=2Elen =3D 0;
+    }
+
     /*
      * Good, non-zero lengt=
h packet received=2E
      * Commence multi-stage processing of packet,
dif=
f --git a/src/openvpn/probe_client=2Ec b/src/openvpn/probe_client=2Ec
index=
 f65a9f7=2E=2Ec5c9ce7 100644
--- a/src/openvpn/probe_client=2Ec
+++ b/src/o=
penvpn/probe_client=2Ec
@@ -63,20 +63,30 @@
  * their configured order behi=
nd the ones that answered=2E */
 #define PROBE_WAVE_MAX 32
 
-/* One probe =
socket per address family in use=2E */
-#define PROBE_AF_V4    0
-#define P=
ROBE_AF_V6    1
-#define PROBE_AF_COUNT 2
-
 /* [opcode | key_id] [client s=
ession id] [probe request TLV] */
 #define PROBE_PACKET_LEN (1 + SID_SIZE +=
 CTRL_MSG_TLV_HEADER_LEN + PROBE_REQUEST_LEN)
 
-/* One probe, to an addres=
s and port=2E Connection entries that resolve to the
- * same address and p=
ort share it=2E */
+/* A probe socket, bound like the connection socket of =
its remotes=2E One per
+ * address family and local binding in use=2E */
+s=
truct probe_socket
+{
+    socket_descriptor_t sd; /* SOCKET_UNDEFINED unti=
l opened, or if that failed */
+    int af;
+    bool bind_local;        /*=
 the connection socket binds locally */
+    const char *local_host; /* --l=
ocal, or NULL for any address */
+    const char *local_port;
+    struct a=
ddrinfo *bind_addr;
+    bool bind_addr_cached; /* owned by the DNS cache, =
not to be freed */
+    bool used;             /* has a probe; else all its=
 remotes are beyond the wave */
+};
+
+/* One probe, to an address and port=
 from one probe socket=2E Connection entries
+ * that resolve to the same a=
ddress and port, bound alike, share it=2E */
 struct probe
 {
     struct o=
penvpn_sockaddr dest;
     socklen_t destlen;
+    struct probe_socket *soc=
k; /* the socket it leaves from */
     bool sent;
     bool answered;
    =
 uint64_t request_id; /* random, so a reply cannot be forged without having=

@@ -86,10 +96,12 @@
 
 struct probe_run
 {
-    socket_descriptor_t sd[PRO=
BE_AF_COUNT]; /* SOCKET_UNDEFINED if that AF is unavailable */
+    struct =
probe_socket *socks;
+    int n_socks;
     struct probe *probes;
     int =
n_probes;
     int pending; /* probes sent and not answered yet */
+    int=
 beyond;  /* entries not probed, as the wave was full */
     struct sessio=
n_id client_sid;
     struct probe_request req;
     uint8_t packet[PROBE_P=
ACKET_LEN];
@@ -146,14 +158,6 @@
     return (a->tv_sec !=3D b->tv_sec) ? (=
a->tv_sec < b->tv_sec) : (a->tv_usec < b->tv_usec);
 }
 
-/* af is an int s=
o callers can pass addrinfo::ai_family without a narrowing
- * conversion=
=2E */
-static int
-probe_af_index(int af)
-{
-    return (af =3D=3D AF_INE=
T6) ? PROBE_AF_V6 : PROBE_AF_V4;
-}
-
 /* Can this entry be probed? Only a =
direct UDP remote can answer=2E CE_DISABLED
  * entries are skipped by next=
_connection_entry(), so probing them would rank a
  * remote we are never g=
oing to use=2E */
@@ -172,10 +176,10 @@
 static bool
 probe_send(struct pro=
be_run *run, struct probe *p)
 {
-    const socket_descriptor_t sd =3D run-=
>sd[probe_af_index(p->dest=2Eaddr=2Esa=2Esa_family)];
+    const socket_des=
criptor_t sd =3D p->sock->sd;
     if (sd =3D=3D SOCKET_UNDEFINED)
     {
-=
        return false; /* family not probed, see probe_sockets_open() */
+  =
      return false; /* see probe_sockets_open() */
     }
 
     struct buf=
fer probe;
@@ -207,56 +211,99 @@
     return true;
 }
 
-/* Return the prob=
e to addr, adding one if there is none yet, or NULL if the
- * wave is full=
=2E */
+/* Return the probe to addr from socket sock, adding one if there i=
s none yet,
+ * or NULL if the wave is full=2E */
 static struct probe *
-p=
robe_add(struct probe_run *run, const struct sockaddr *addr, socklen_t addr=
len)
+probe_add(struct probe_run *run, const struct sockaddr *addr, socklen=
_t addrlen,
+          struct probe_socket *sock)
 {
     struct openvpn_so=
ckaddr dest;
     CLEAR(dest);
     memcpy(&dest, addr, (size_t)addrlen);
 =
    for (int k =3D 0; k < run->n_probes; k++)
     {
-        if (addr_port=
_match(&run->probes[k]=2Edest, &dest))
+        if (run->probes[k]=2Esock =
=3D=3D sock && addr_port_match(&run->probes[k]=2Edest, &dest))
         {
 =
            return &run->probes[k];
         }
     }
     if (run->n_probe=
s =3D=3D PROBE_WAVE_MAX)
     {
+        run->beyond++;
         return NUL=
L;
     }
     struct probe *p =3D &run->probes[run->n_probes++];
-    *p =
=3D (struct probe){ =2Edest =3D dest, =2Edestlen =3D addrlen };
+    *p =3D=
 (struct probe){ =2Edest =3D dest, =2Edestlen =3D addrlen, =2Esock =3D sock=
 };
+    sock->used =3D true;
     return p;
 }
 
-/* Open a probe socket f=
or each address family in use, with the socket options
- * of the connectio=
n socket=2E Returns the number of sockets opened=2E */
-static int
-probe_s=
ockets_open(struct probe_run *run, const bool need[PROBE_AF_COUNT], const s=
truct options *o)
+/* Return the probe socket for family af, bound to local=
_host and local_port if
+ * bind_local, adding one if there is none yet=2E =
Takes over bind_addr=2E */
+static struct probe_socket *
+probe_socket_for(=
struct probe_run *run, int af, bool bind_local, const char *local_host,
+  =
               const char *local_port, struct addrinfo *bind_addr, bool bin=
d_addr_cached)
 {
-    static const int families[PROBE_AF_COUNT] =3D { AF_I=
NET, AF_INET6 };
+    for (int i =3D 0; i < run->n_socks; i++)
+    {
+    =
    struct probe_socket *ps =3D &run->socks[i];
+        if (ps->af =3D=3D =
af && ps->bind_local =3D=3D bind_local && streqnull(ps->local_host, local_h=
ost)
+            && streqnull(ps->local_port, local_port))
+        {
+   =
         if (bind_addr && !bind_addr_cached)
+            {
+              =
  freeaddrinfo(bind_addr);
+            }
+            return ps;
+        =
}
+    }
+    struct probe_socket *ps =3D &run->socks[run->n_socks++];
+   =
 *ps =3D (struct probe_socket){ =2Esd =3D SOCKET_UNDEFINED,
+              =
                   =2Eaf =3D af,
+                                 =2Ebind_=
local =3D bind_local,
+                                 =2Elocal_host =3D l=
ocal_host,
+                                 =2Elocal_port =3D local_port,
=
+                                 =2Ebind_addr =3D bind_addr,
+            =
                     =2Ebind_addr_cached =3D bind_addr_cached };
+    retur=
n ps;
+}
+
+/* Open the probe sockets that have a probe, with the connectio=
n socket's
+ * options=2E IPv6 ones are IPv6-only, so they can share a port=
 with an IPv4 one=2E
+ * Returns the number opened=2E */
+static int
+probe=
_sockets_open(struct probe_run *run, const struct options *o)
+{
     const=
 struct socket_buffer_size sbs =3D { =2Ercvbuf =3D o->rcvbuf, =2Esndbuf =3D=
 o->sndbuf };
     int opened =3D 0;
 
-    for (int i =3D 0; i < PROBE_AF_=
COUNT; i++)
+    for (int i =3D 0; i < run->n_socks; i++)
     {
-        i=
f (!need[i])
+        struct probe_socket *ps =3D &run->socks[i];
+        =
if (!ps->used)
         {
             continue;
         }
-        run->s=
d[i] =3D create_socket_udp_configured((sa_family_t)families[i], o->sockflag=
s, &sbs,
-                                                  o->mark, o->bin=
d_dev, NULL, false, true);
-        if (run->sd[i] =3D=3D SOCKET_UNDEFINED)=

+
+        ps->sd =3D create_socket_udp_configured((sa_family_t)ps->af, o-=
>sockflags, &sbs, o->mark,
+                                              o=
->bind_dev, ps->bind_addr, ps->af =3D=3D AF_INET6, true);
+        if (ps->=
sd =3D=3D SOCKET_UNDEFINED)
         {
-            msg(D_LOW, "server-prob=
e: no usable %s socket, not probing %s remotes",
-                addr_fami=
ly_name(families[i]), addr_family_name(families[i]));
+            if (ps->=
bind_local)
+            {
+                msg(D_LOW, "server-probe: no us=
able %s socket bound to %s:%s, not probing its remotes",
+                 =
   addr_family_name(ps->af), np(ps->local_host), np(ps->local_port));
+    =
        }
+            else
+            {
+                msg(D_LOW, "ser=
ver-probe: no usable %s socket, not probing its remotes",
+                =
    addr_family_name(ps->af));
+            }
             continue;
      =
   }
         /* select() can report a datagram that is then dropped, e=2Eg=
=2E for a bad
          * checksum, so a blocking recvfrom() could wait pas=
t the deadline=2E */
-        set_nonblock(run->sd[i]);
+        set_nonblo=
ck(ps->sd);
 #ifdef TARGET_ANDROID
         /* Keep the probes out of the t=
unnel=2E Done before the wave is timed,
          * as the call waits for t=
he GUI=2E A local peer is not protected, so
@@ -264,9 +311,9 @@
         fo=
r (int k =3D 0; k < run->n_probes; k++)
         {
             const struc=
t sockaddr *sa =3D &run->probes[k]=2Edest=2Eaddr=2Esa;
-            if (pro=
be_af_index(sa->sa_family) =3D=3D i && !addr_local(sa))
+            if (ru=
n->probes[k]=2Esock =3D=3D ps && !addr_local(sa))
             {
-         =
       protect_fd_nonlocal(run->sd[i], sa);
+                protect_fd_non=
local(ps->sd, sa);
                 break;
             }
         }
@@ -27=
9,20 +326,26 @@
 static void
 probe_sockets_close(struct probe_run *run)
 {=

-    for (int i =3D 0; i < PROBE_AF_COUNT; i++)
+    for (int i =3D 0; i <=
 run->n_socks; i++)
     {
-        if (run->sd[i] !=3D SOCKET_UNDEFINED)
+=
        struct probe_socket *ps =3D &run->socks[i];
+        if (ps->sd !=
=3D SOCKET_UNDEFINED)
         {
-            openvpn_close_socket(run->sd[=
i]);
-            run->sd[i] =3D SOCKET_UNDEFINED;
+            openvpn_clo=
se_socket(ps->sd);
+            ps->sd =3D SOCKET_UNDEFINED;
         }
+  =
      if (ps->bind_addr && !ps->bind_addr_cached)
+        {
+            f=
reeaddrinfo(ps->bind_addr);
+        }
+        ps->bind_addr =3D NULL;
   =
  }
 }
 
-/* Record a received datagram if it answers one of our probes, fr=
om the address
- * and port that probe went to=2E */
+/* Record a datagram =
received on socket ps if it answers one of our probes
+ * from that socket,=
 from the address and port that probe went to=2E */
 static void
-probe_han=
dle_reply(struct probe_run *run, const uint8_t *data, int len,
+probe_handl=
e_reply(struct probe_run *run, const struct probe_socket *ps, const uint8_t=
 *data, int len,
                    const struct openvpn_sockaddr *from)
 =
{
     struct buffer buf;
@@ -306,7 +359,8 @@
     for (int k =3D 0; k < ru=
n->n_probes; k++)
     {
         struct probe *p =3D &run->probes[k];
-   =
     if (p->sent && !p->answered && probe_reply_answers(&reply, from, p->re=
quest_id, &p->dest))
+        if (p->sent && !p->answered && p->sock =3D=3D=
 ps
+            && probe_reply_answers(&reply, from, p->request_id, &p->de=
st))
         {
             p->answered =3D true;
             p->reply =
=3D reply;
@@ -340,14 +394,15 @@
         fd_set readfds;
         FD_ZERO(=
&readfds);
         socket_descriptor_t maxsd =3D 0;
-        for (int i =
=3D 0; i < PROBE_AF_COUNT; i++)
+        for (int i =3D 0; i < run->n_socks=
; i++)
         {
-            if (run->sd[i] !=3D SOCKET_UNDEFINED)
+     =
       const socket_descriptor_t sd =3D run->socks[i]=2Esd;
+            if=
 (sd !=3D SOCKET_UNDEFINED)
             {
-                openvpn_fd_set(=
run->sd[i], &readfds);
-                if (run->sd[i] > maxsd)
+          =
      openvpn_fd_set(sd, &readfds);
+                if (sd > maxsd)
      =
           {
-                    maxsd =3D run->sd[i];
+                  =
  maxsd =3D sd;
                 }
             }
         }
@@ -361,9 +416=
,10 @@
             return; /* deadline reached, or error */
         }
 
-=
        for (int i =3D 0; i < PROBE_AF_COUNT; i++)
+        for (int i =3D =
0; i < run->n_socks; i++)
         {
-            if (run->sd[i] =3D=3D SOC=
KET_UNDEFINED || !openvpn_fd_isset(run->sd[i], &readfds))
+            cons=
t socket_descriptor_t sd =3D run->socks[i]=2Esd;
+            if (sd =3D=3D=
 SOCKET_UNDEFINED || !openvpn_fd_isset(sd, &readfds))
             {
      =
           continue;
             }
@@ -374,11 +430,11 @@
             stru=
ct openvpn_sockaddr from;
             CLEAR(from);
             socklen_t =
fromlen =3D sizeof(from);
-            int len =3D (int)recvfrom(run->sd[i]=
, (char *)data, (int)sizeof(data), 0,
+            int len =3D (int)recvfro=
m(sd, (char *)data, (int)sizeof(data), 0,
                                 =
    (struct sockaddr *)&from, &fromlen);
             if (len > 0 && len <=
=3D TLS_CHANNEL_BUF_SIZE)
             {
-                probe_handle_repl=
y(run, data, len, &from);
+                probe_handle_reply(run, &run->so=
cks[i], data, len, &from);
             }
         }
     }
@@ -446,6 +502,=
136 @@
     memcpy(l->array, reordered, sizeof(*l->array) * (size_t)l->len)=
;
 }
 
+/* Is any probed remote wrapped? The probes are not wrapped yet, an=
d must not
+ * go out in plaintext where the connection is wrapped=2E */
+s=
tatic bool
+probe_any_wrapped(const struct connection_list *l)
+{
+    for =
(int i =3D 0; i < l->len; i++)
+    {
+        const struct connection_entr=
y *ce =3D l->array[i];
+        if (probe_eligible(ce) && (ce->tls_auth_fil=
e || ce->tls_crypt_file || ce->tls_crypt_v2_file))
+        {
+            =
msg(M_INFO, "server-probe: %s:%s uses --tls-auth, --tls-crypt or --tls-cryp=
t-v2;"
+                        " not probing, using configured order",
+  =
              ce->remote, ce->remote_port);
+            return true;
+    =
    }
+    }
+    return false;
+}
+
+/* Resolve ce, and where it binds loc=
ally its local address, and add its probe=2E
+ * Returns the probe, or NULL=
 if ce is not probed=2E ce->af honours a
+ * udp4/udp6 remote, as the conne=
ction does=2E With --preresolve the addresses
+ * are already in the cache=
=2E */
+static struct probe *
+probe_resolve_remote(struct context *c, cons=
t struct connection_entry *ce, struct probe_run *run)
+{
+    const unsigne=
d int flags =3D GETADDR_RESOLVE | GETADDR_TRY_ONCE | GETADDR_DATAGRAM;
+   =
 int af =3D ce->af;
+
+    /* Bind as the connection socket will, so the pr=
obe passes the same
+     * firewall and NAT=2E A --local address also sets=
 the remote's family=2E */
+    const char *local_host =3D NULL, *local_por=
t =3D NULL;
+    struct addrinfo *bind_addr =3D NULL;
+    bool bind_cached=
 =3D false;
+    if (ce->bind_local)
+    {
+        link_socket_local_endp=
oint(&c->options, ce, 0, &local_host, &local_port);
+        const unsigned=
 int bflags =3D flags | GETADDR_PASSIVE;
+        bind_cached =3D
+        =
    get_cached_dns_entry(c->c1=2Edns_cache, local_host, local_port, af, bfl=
ags, &bind_addr) =3D=3D 0;
+        if (!bind_cached
+            && openvp=
n_getaddrinfo(bflags, local_host, local_port, 0, c->sig, af, &bind_addr) !=
=3D 0)
+        {
+            msg(D_LOW, "server-probe: %s:%s: could not r=
esolve local address %s:%s", ce->remote,
+                ce->remote_port, =
np(local_host), np(local_port));
+            return NULL;
+        }
+    =
    if (local_host)
+        {
+            af =3D bind_addr->ai_family;
+ =
       }
+    }
+
+    struct addrinfo *ai =3D NULL;
+    const bool cached=
 =3D
+        get_cached_dns_entry(c->c1=2Edns_cache, ce->remote, ce->remot=
e_port, af, flags, &ai) =3D=3D 0;
+    if (!cached
+        && (openvpn_get=
addrinfo(flags, ce->remote, ce->remote_port, 0, c->sig, af, &ai) !=3D 0 || =
!ai))
+    {
+        msg(D_LOW, "server-probe: %s:%s: could not resolve", =
ce->remote, ce->remote_port);
+        if (bind_addr && !bind_cached)
+    =
    {
+            freeaddrinfo(bind_addr);
+        }
+        return NULL=
;
+    }
+
+    /* the first address, as getaddrinfo() ordered them */
+   =
 struct probe *probe =3D NULL;
+    if (ai->ai_family =3D=3D AF_INET || ai-=
>ai_family =3D=3D AF_INET6)
+    {
+        struct probe_socket *sock =3D p=
robe_socket_for(run, ai->ai_family, ce->bind_local, local_host,
+          =
                                           local_port, bind_addr, bind_cach=
ed);
+        probe =3D probe_add(run, ai->ai_addr, (socklen_t)ai->ai_addrl=
en, sock);
+    }
+    else if (bind_addr && !bind_cached)
+    {
+        =
freeaddrinfo(bind_addr);
+    }
+    if (!cached)
+    {
+        freeaddri=
nfo(ai);
+    }
+    return probe;
+}
+
+/* Credit each entry with the outc=
ome of its probe, probe_of[i] for entry i,
+ * and log it=2E Returns how ma=
ny entries answered; *probed is set to how many
+ * were probed=2E */
+stat=
ic int
+probe_collect_results(const struct connection_list *l, const struct=
 probe_run *run,
+                      struct probe *const *probe_of, stru=
ct probe_result *results, int *probed)
+{
+    int responded =3D 0, unprobe=
d =3D 0;
+    *probed =3D 0;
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
+        (*probed)++;
+        if (p=
->answered)
+        {
+            results[i]=2Eresponded =3D true;
+     =
       results[i]=2Ereply =3D p->reply;
+            responded++;
+        =
    msg(D_LOW, "server-probe: %s:%s answered (priority %d, weight %d)", ce-=
>remote,
+                ce->remote_port, p->reply=2Epriority, p->reply=2E=
weight);
+        }
+        else
+        {
+            msg(D_LOW, "serve=
r-probe: %s:%s did not answer", ce->remote, ce->remote_port);
+        }
+ =
   }
+    if (unprobed || run->beyond)
+    {
+        msg(D_LOW, "server-p=
robe: %d remote(s) not probed (no usable socket, or beyond %d probes)",
+  =
          unprobed + run->beyond, PROBE_WAVE_MAX);
+    }
+    return respo=
nded;
+}
+
 void
 client_probe_and_order_remotes(struct context *c)
 {
@@ -=
459,78 +645,25 @@
     {
         return;
     }
-
-    /* The probe socket=
s are not bound to a local address yet, so a remote whose
-     * connectio=
n socket is would be probed from a different source=2E The probes
-     * a=
re not wrapped yet either, and must not go out in plaintext where the
-    =
 * connection is wrapped=2E */
-    for (int i =3D 0; i < l->len; i++)
+   =
 if (probe_any_wrapped(l))
     {
-        const struct connection_entry *c=
e =3D l->array[i];
-        if (!probe_eligible(ce))
-        {
-          =
  continue;
-        }
-        if (ce->bind_local)
-        {
-           =
 l->probed =3D true;
-            msg(M_INFO, "server-probe: %s:%s binds a =
local address (--local, --lport, --bind,"
-                        " or no =
--client/--pull/--nobind); not probing, using configured order",
-         =
       ce->remote, ce->remote_port);
-            return;
-        }
-     =
   if (ce->tls_auth_file || ce->tls_crypt_file || ce->tls_crypt_v2_file)
- =
       {
-            l->probed =3D true;
-            msg(M_INFO, "server-=
probe: %s:%s uses --tls-auth, --tls-crypt or --tls-crypt-v2;"
-            =
            " not probing, using configured order",
-                ce->re=
mote, ce->remote_port);
-            return;
-        }
+        l->probed =
=3D true;
+        return;
     }
 
     struct gc_arena gc =3D gc_new();
-=
    struct probe_run run =3D { =2Esd =3D { SOCKET_UNDEFINED, SOCKET_UNDEFIN=
ED } };
+    struct probe_run run =3D { =2Esocks =3D gc_malloc(sizeof(*run=
=2Esocks) * (size_t)l->len, true, &gc) };
     run=2Eprobes =3D gc_malloc(s=
izeof(*run=2Eprobes) * (size_t)l->len, true, &gc);
     struct probe **prob=
e_of =3D gc_malloc(sizeof(*probe_of) * (size_t)l->len, true, &gc);
     str=
uct probe_result *results =3D gc_malloc(sizeof(*results) * (size_t)l->len, =
true, &gc);
 
-    /* Resolve every remote first, so only the address famil=
ies in use get a
-     * probe socket=2E ce->af honours a udp4/udp6 remote,=
 as the connection does=2E */
-    bool need_af[PROBE_AF_COUNT] =3D { false=
, false };
-    int beyond =3D 0; /* entries not probed, as the wave is ful=
l */
+    /* Resolve every remote first, so only the probe sockets in use g=
et opened=2E */
     for (int i =3D 0; i < l->len; i++)
     {
         res=
ults[i]=2Eindex =3D i;
-
-        const struct connection_entry *ce =3D l->=
array[i];
-        if (!probe_eligible(ce) || c->sig->signal_received)
+   =
     if (probe_eligible(l->array[i]) && !c->sig->signal_received)
         =
{
-            continue;
-        }
-        /* with --preresolve the addre=
ss is already in the cache */
-        const unsigned int flags =3D GETADDR=
_RESOLVE | GETADDR_TRY_ONCE | GETADDR_DATAGRAM;
-        struct addrinfo *a=
i =3D NULL;
-        const bool cached =3D get_cached_dns_entry(c->c1=2Edns=
_cache, ce->remote, ce->remote_port,
-                                     =
            ce->af, flags, &ai)
-                            =3D=3D 0;
-   =
     if (!cached
-            && (openvpn_getaddrinfo(flags, ce->remote, ce=
->remote_port, 0, c->sig, ce->af, &ai) !=3D 0
-                || !ai))
-  =
      {
-            msg(D_LOW, "server-probe: %s:%s: could not resolve", c=
e->remote, ce->remote_port);
-            continue;
-        }
-        /* =
the first address, as getaddrinfo() ordered them */
-        if (ai->ai_fam=
ily =3D=3D AF_INET || ai->ai_family =3D=3D AF_INET6)
-        {
-          =
  probe_of[i] =3D probe_add(&run, ai->ai_addr, (socklen_t)ai->ai_addrlen);
=
-            need_af[probe_af_index(ai->ai_family)] |=3D probe_of[i] !=3D N=
ULL;
-            beyond +=3D probe_of[i] =3D=3D NULL;
-        }
-        =
if (!cached)
-        {
-            freeaddrinfo(ai);
+            probe_o=
f[i] =3D probe_resolve_remote(c, l->array[i], &run);
         }
     }
 
@@=
 -546,13 +679,15 @@
 
     if (c->sig->signal_received)
     {
+        pro=
be_sockets_close(&run);
         gc_free(&gc);
         return; /* probe ag=
ain after the restart */
     }
-    if (probe_sockets_open(&run, need_af, =
&c->options) =3D=3D 0)
+    if (probe_sockets_open(&run, &c->options) =3D=
=3D 0)
     {
         l->probed =3D true;
         msg(M_INFO, "server-pro=
be: nothing to probe; using configured order");
+        probe_sockets_clos=
e(&run);
         gc_free(&gc);
         return;
     }
@@ -572,44 +707,10 =
@@
     }
     l->probed =3D true;
 
-    /* Credit each entry with its pro=
be's outcome and log it, while results[i]
-     * still maps to array[i]=2E=
 */
-    int probed =3D 0, responded =3D 0, unprobed =3D 0;
-    for (int i=
 =3D 0; i < l->len; i++)
-    {
-        const struct connection_entry *ce =
=3D l->array[i];
-        const struct probe *p =3D probe_of[i];
-        i=
f (!p)
-        {
-            continue;
-        }
-        if (!p->sent)
=
-        {
-            unprobed++;
-            continue;
-        }
-    =
    probed++;
-        if (p->answered)
-        {
-            results[i]=
=2Eresponded =3D true;
-            results[i]=2Ereply =3D p->reply;
-     =
       responded++;
-            msg(D_LOW, "server-probe: %s:%s answered (=
priority %d, weight %d)", ce->remote,
-                ce->remote_port, p->=
reply=2Epriority, p->reply=2Eweight);
-        }
-        else
-        {
-=
            msg(D_LOW, "server-probe: %s:%s did not answer", ce->remote, ce=
->remote_port);
-        }
-    }
-    if (unprobed || beyond)
-    {
-    =
    msg(D_LOW, "server-probe: %d remote(s) not probed (no usable socket, or=
 beyond %d probes)",
-            unprobed + beyond, PROBE_WAVE_MAX);
-    =
}
-
     /* Rank best-first and reorder the connection list accordingly=2E =
Without a
      * round-trip time every responder is a candidate, so the ma=
rgin is moot=2E */
+    int probed;
+    const int responded =3D probe_coll=
ect_results(l, &run, probe_of, results, &probed);
     probe_rank_results(r=
esults, l->len, -1, get_random);
     probe_apply_order(l, results, &gc);
 =

diff --git a/src/openvpn/socket=2Ec b/src/openvpn/socket=2Ec
index e9f129f=
=2E=2E83bb9bc 100644
--- a/src/openvpn/socket=2Ec
+++ b/src/openvpn/socket=
=2Ec
@@ -1015,14 +1015,29 @@
 }
 
 void
+link_socket_local_endpoint(const s=
truct options *o, const struct connection_entry *ce,
+                     =
      int sock_index, const char **host, const char **port)
+{
+    *host =
=3D ce->local_list->array[sock_index]->local;
+    *port =3D ce->local_list=
->array[sock_index]->port;
+
+    /* If --lport is specified in a client co=
nnection block,
+     * it takes precedence over the global setting=2E */
+=
    if (o->mode =3D=3D MODE_POINT_TO_POINT && ce->local_port_defined)
+    =
{
+        *port =3D ce->local_port;
+    }
+}
+
+void
 link_socket_init_ph=
ase1(struct context *c, int sock_index, int mode)
 {
     struct link_socke=
t *sock =3D c->c2=2Elink_sockets[sock_index];
     struct options *o =3D &c=
->options;
     ASSERT(sock);
 
-    const char *host =3D o->ce=2Elocal_lis=
t->array[sock_index]->local;
-    const char *port =3D o->ce=2Elocal_list->=
array[sock_index]->port;
+    const char *host, *port;
+    link_socket_loc=
al_endpoint(o, &o->ce, sock_index, &host, &port);
     int proto =3D o->ce=
=2Elocal_list->array[sock_index]->proto;
     const char *remote_host =3D o=
->ce=2Eremote;
     const char *remote_port =3D o->ce=2Eremote_port;
@@ -10=
32,13 +1047,6 @@
         proto =3D o->ce=2Eproto;
     }
 
-    /* If --lp=
ort is specified in a client connection block,
-     * it takes precedence =
over the global setting=2E */
-    if (o->mode =3D=3D MODE_POINT_TO_POINT &=
& o->ce=2Elocal_port_defined)
-    {
-        port =3D o->ce=2Elocal_port;
=
-    }
-
     if (c->mode =3D=3D CM_CHILD_TCP || c->mode =3D=3D CM_CHILD_UD=
P)
     {
         struct link_socket *tmp_sock =3D NULL;
diff --git a/src/=
openvpn/socket=2Eh b/src/openvpn/socket=2Eh
index 75f8191=2E=2E678af79 1006=
44
--- a/src/openvpn/socket=2Eh
+++ b/src/openvpn/socket=2Eh
@@ -360,6 +360=
,16 @@
                     volatile int *signal_received);
 
 
+struct opt=
ions;
+struct connection_entry;
+
+/**
+ * The local address and port that =
socket sock_index of a connection to ce
+ * binds to, if ce->bind_local is =
set=2E
+ */
+void link_socket_local_endpoint(const struct options *o, const=
 struct connection_entry *ce,
+                                int sock_ind=
ex, const char **host, const char **port);
+
 /*
  * Initialize link_socket=
 object=2E
  */

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvp=
n/+/2420?usp=3Demail
To unsubscribe, or for help writing mail filters, visi=
t https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: =
newpatchset
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id:=
 I4dded6a840882d7753d71abb399e7ee4b69a959c
Gerrit-Change-Number: 2420
Gerri=
t-PatchSet: 6
Gerrit-Owner: Lev Stipakov <lstipakov@gmail=2Ecom>
Gerrit-Rev=
iewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Steffan K=
arger <steffan@karger=2Eme>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=
=2Esourceforge=2Enet>
Gerrit-Attention: Lev Stipakov <lstipakov@gmail=2Ecom=
>
Gerrit-Attention: Steffan Karger <steffan@karger=2Eme>
Gerrit-Attention: =
Arne Schwabe <arne-openvpn@rfc2549=2Eorg>

--9EmNbKcmWJM=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Lev Stipakov, Steffan Karger=2E </p>
<p=
>Lev Stipakov <strong>uploaded patch set #6</strong> to this change=2E</p><=
p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2420?usp=3Demail">V=
iew Change</a></p><p>The following approvals got outdated and were removed:=

Code-Review-1 by Steffan Karger</p><pre class=3D"blocks" style=3D"font-fam=
ily: monospace,monospace; white-space: pre-wrap;">probe: Bind probe sockets=
 like the connection socket<br><br>A remote whose connection binds locally =
(--local, --lport, --bind, or<br>the default without --client/--pull/--nobi=
nd) disabled probing for the<br>whole list, since the probe would leave fro=
m a different source=2E<br><br>Bind each probe socket to the address and po=
rt the connection socket<br>will use, so the probe passes the same firewall=
 and NAT=2E There is one<br>probe socket per address family and local bindi=
ng, and a reply only<br>counts on the socket its probe left from=2E IPv6 on=
es are IPv6-only, so<br>they can share a port with an IPv4 one=2E If a bind=
 fails, those remotes<br>are not probed; the rest are=2E All are closed bef=
ore the connection<br>socket binds=2E<br><br>link_socket_local_endpoint() t=
akes the local address and port, with<br>--lport in a connection block taki=
ng precedence over the global one,<br>out of link_socket_init_phase1(), so =
the probes use the same rule=2E<br><br>A reply that arrives after the probe=
 socket closed reaches the<br>connection socket bound to the same port, usu=
ally from another server<br>than the one being connected to=2E With --serve=
r-probe it is dropped<br>quietly before the source address check, until rep=
lies are used to<br>continue the handshake=2E<br><br>Change-Id: I4dded6a840=
882d7753d71abb399e7ee4b69a959c<br>Signed-off-by: Lev Stipakov &lt;lev@openv=
pn=2Enet&gt;<br>---<br>M doc/man-sections/client-options=2Erst<br>M src/ope=
nvpn/forward=2Ec<br>M src/openvpn/probe_client=2Ec<br>M src/openvpn/socket=
=2Ec<br>M src/openvpn/socket=2Eh<br>5 files changed, 298 insertions(+), 165=
 deletions(-)<br><br></pre><pre class=3D"blocks" style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2E=
net:29418/openvpn refs/changes/20/2420/6</pre><pre style=3D"font-family: mo=
nospace,monospace; white-space: pre-wrap;"><span>diff --git a/doc/man-secti=
ons/client-options=2Erst b/doc/man-sections/client-options=2Erst</span><br>=
<span>index 4960308=2E=2Edd4b283 100644</span><br><span>--- a/doc/man-secti=
ons/client-options=2Erst</span><br><span>+++ b/doc/man-sections/client-opti=
ons=2Erst</span><br><span>@@ -614,14 +614,16 @@</span><br><span>   their co=
nfigured order=2E A reply counts only if it comes from the address</span><b=
r><span>   and port the probe went to=2E</span><br><span> </span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+  If the connection to a remote bind=
s locally (``--local``, ``--lport``,</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+  ``--bind``, or the default without ``--client``, ``--pul=
l`` or</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  ``--nobind`=
`), its probe is sent from the same address and port=2E</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+</span><br><span>   No remote is probed=
 if any UDP remote uses control-channel wrapping</span><br><span>   (``--tl=
s-auth``, ``--tls-crypt`` or ``--tls-crypt-v2``), which the probe</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-  does not support yet, or bind=
s a local address (``--local``,</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-  ``--lport``, ``--bind``, or by default without ``--client``, ``=
--pull``</span><br><span style=3D"color: hsl(0, 100%, 40%);">-  or ``--nobi=
nd``), nor with ``--ip-remote-hint`` or</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+  does not support yet, nor with ``--ip-remote-hint`` o=
r</span><br><span>   ``--remote-random-hostname``=2E</span><br><span> </spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">-  At most 32 addresses are=
 probed; further remotes are not=2E The probes go</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+  At most 32 probes are sent; further remotes=
 are not probed=2E The probes go</span><br><span>   out 5 ms apart=2E Repli=
es are collected until 50 ms after the first reply,</span><br><span>   or a=
fter the final probe if that was sent later, so probing usually</span><br><=
span>   delays the first connection attempt by the time needed to resolve e=
ach</span><br><span>diff --git a/src/openvpn/forward=2Ec b/src/openvpn/forw=
ard=2Ec</span><br><span>index fb2402b=2E=2E4b8f2c9 100644</span><br><span>-=
-- a/src/openvpn/forward=2Ec</span><br><span>+++ b/src/openvpn/forward=2Ec<=
/span><br><span>@@ -1054,6 +1054,18 @@</span><br><span>     msg(D_LINK_RW, =
&quot;%s READ [%d] from %s: %s&quot;, proto2ascii(lsi-&gt;proto, lsi-&gt;af=
, true),</span><br><span>         BLEN(&amp;c-&gt;c2=2Ebuf), print_link_soc=
ket_actual(&amp;c-&gt;c2=2Efrom, &amp;gc), PROTO_DUMP(&amp;c-&gt;c2=2Ebuf, =
&amp;gc));</span><br><span> </span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    /* With --server-probe, a probe reply can come in after the pr=
obe socket</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     * cl=
osed, on a connection socket bound to the same port=2E Drop it before</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+     * the source address=
 check, as it usually comes from another server than</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+     * the one we connect to=2E */</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    if (c-&gt;c2=2Ebuf=2El=
en &gt; 0 &amp;&amp; c-&gt;options=2Eserver_probe &amp;&amp; proto_is_udp(l=
si-&gt;proto)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
  &amp;&amp; (*BPTR(&amp;c-&gt;c2=2Ebuf) &gt;&gt; P_OPCODE_SHIFT) =3D=3D P_=
CONTROL_V2)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+        msg(D_LOW, &qu=
ot;server-probe: dropping a late probe reply from %s&quot;,</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+            print_link_socket_actua=
l(&amp;c-&gt;c2=2Efrom, &amp;gc));</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+        c-&gt;c2=2Ebuf=2Elen =3D 0;</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+</span><br><span>     /*</span><br><span>      * Good, non=
-zero length packet received=2E</span><br><span>      * Commence multi-stag=
e processing of packet,</span><br><span>diff --git a/src/openvpn/probe_clie=
nt=2Ec b/src/openvpn/probe_client=2Ec</span><br><span>index f65a9f7=2E=2Ec5=
c9ce7 100644</span><br><span>--- a/src/openvpn/probe_client=2Ec</span><br><=
span>+++ b/src/openvpn/probe_client=2Ec</span><br><span>@@ -63,20 +63,30 @@=
</span><br><span>  * their configured order behind the ones that answered=
=2E */</span><br><span> #define PROBE_WAVE_MAX 32</span><br><span> </span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-/* One probe socket per addre=
ss family in use=2E */</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-#define PROBE_AF_V4    0</span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-#define PROBE_AF_V6    1</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-#define PROBE_AF_COUNT 2</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-</span><br><span> /* [opcode | key_id] [client session id] [probe=
 request TLV] */</span><br><span> #define PROBE_PACKET_LEN (1 + SID_SIZE + =
CTRL_MSG_TLV_HEADER_LEN + PROBE_REQUEST_LEN)</span><br><span> </span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">-/* One probe, to an address and po=
rt=2E Connection entries that resolve to the</span><br><span style=3D"color=
: hsl(0, 100%, 40%);">- * same address and port share it=2E */</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+/* A probe socket, bound like th=
e connection socket of its remotes=2E One per</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+ * address family and local binding in use=2E */<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+struct probe_socket<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    socket_descriptor_t sd; /* SOCKET_=
UNDEFINED until opened, or if that failed */</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    int af;</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    bool bind_local;        /* the connection socket binds=
 locally */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    cons=
t char *local_host; /* --local, or NULL for any address */</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    const char *local_port;</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    struct addrinfo *bind_ad=
dr;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    bool bind_ad=
dr_cached; /* owned by the DNS cache, not to be freed */</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    bool used;             /* has a pr=
obe; else all its remotes are beyond the wave */</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+};</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* One =
probe, to an address and port from one probe socket=2E Connection entries</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * that resolve to th=
e same address and port, bound alike, share it=2E */</span><br><span> struc=
t probe</span><br><span> {</span><br><span>     struct openvpn_sockaddr des=
t;</span><br><span>     socklen_t destlen;</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    struct probe_socket *sock; /* the socket it leav=
es from */</span><br><span>     bool sent;</span><br><span>     bool answer=
ed;</span><br><span>     uint64_t request_id; /* random, so a reply cannot =
be forged without having</span><br><span>@@ -86,10 +96,12 @@</span><br><spa=
n> </span><br><span> struct probe_run</span><br><span> {</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-    socket_descriptor_t sd[PROBE_AF_COUN=
T]; /* SOCKET_UNDEFINED if that AF is unavailable */</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    struct probe_socket *socks;</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    int n_socks;</span><br><s=
pan>     struct probe *probes;</span><br><span>     int n_probes;</span><br=
><span>     int pending; /* probes sent and not answered yet */</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    int beyond;  /* entries not=
 probed, as the wave was full */</span><br><span>     struct session_id cli=
ent_sid;</span><br><span>     struct probe_request req;</span><br><span>   =
  uint8_t packet[PROBE_PACKET_LEN];</span><br><span>@@ -146,14 +158,6 @@</s=
pan><br><span>     return (a-&gt;tv_sec !=3D b-&gt;tv_sec) ? (a-&gt;tv_sec =
&lt; b-&gt;tv_sec) : (a-&gt;tv_usec &lt; b-&gt;tv_usec);</span><br><span> }=
</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-/* =
af is an int so callers can pass addrinfo::ai_family without a narrowing</s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">- * conversion=2E */</spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">-static int</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-probe_af_index(int af)</span><br><spa=
n style=3D"color: hsl(0, 100%, 40%);">-{</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-    return (af =3D=3D AF_INET6) ? PROBE_AF_V6 : PROBE_AF=
_V4;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-}</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-</span><br><span> /* Can this entry b=
e probed? Only a direct UDP remote can answer=2E CE_DISABLED</span><br><spa=
n>  * entries are skipped by next_connection_entry(), so probing them would=
 rank a</span><br><span>  * remote we are never going to use=2E */</span><b=
r><span>@@ -172,10 +176,10 @@</span><br><span> static bool</span><br><span>=
 probe_send(struct probe_run *run, struct probe *p)</span><br><span> {</spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">-    const socket_descripto=
r_t sd =3D run-&gt;sd[probe_af_index(p-&gt;dest=2Eaddr=2Esa=2Esa_family)];<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    const socket_des=
criptor_t sd =3D p-&gt;sock-&gt;sd;</span><br><span>     if (sd =3D=3D SOCK=
ET_UNDEFINED)</span><br><span>     {</span><br><span style=3D"color: hsl(0,=
 100%, 40%);">-        return false; /* family not probed, see probe_socket=
s_open() */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
return false; /* see probe_sockets_open() */</span><br><span>     }</span><=
br><span> </span><br><span>     struct buffer probe;</span><br><span>@@ -20=
7,56 +211,99 @@</span><br><span>     return true;</span><br><span> }</span>=
<br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-/* Return =
the probe to addr, adding one if there is none yet, or NULL if the</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">- * wave is full=2E */</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+/* Return the probe to addr =
from socket sock, adding one if there is none yet,</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+ * or NULL if the wave is full=2E */</span><=
br><span> static struct probe *</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-probe_add(struct probe_run *run, const struct sockaddr *addr, soc=
klen_t addrlen)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+prob=
e_add(struct probe_run *run, const struct sockaddr *addr, socklen_t addrlen=
,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+          struct p=
robe_socket *sock)</span><br><span> {</span><br><span>     struct openvpn_s=
ockaddr dest;</span><br><span>     CLEAR(dest);</span><br><span>     memcpy=
(&amp;dest, addr, (size_t)addrlen);</span><br><span>     for (int k =3D 0; =
k &lt; run-&gt;n_probes; k++)</span><br><span>     {</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-        if (addr_port_match(&amp;run-&gt;pr=
obes[k]=2Edest, &amp;dest))</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+        if (run-&gt;probes[k]=2Esock =3D=3D sock &amp;&amp; addr_po=
rt_match(&amp;run-&gt;probes[k]=2Edest, &amp;dest))</span><br><span>       =
  {</span><br><span>             return &amp;run-&gt;probes[k];</span><br><=
span>         }</span><br><span>     }</span><br><span>     if (run-&gt;n_p=
robes =3D=3D PROBE_WAVE_MAX)</span><br><span>     {</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        run-&gt;beyond++;</span><br><span=
>         return NULL;</span><br><span>     }</span><br><span>     struct p=
robe *p =3D &amp;run-&gt;probes[run-&gt;n_probes++];</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-    *p =3D (struct probe){ =2Edest =3D dest=
, =2Edestlen =3D addrlen };</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    *p =3D (struct probe){ =2Edest =3D dest, =2Edestlen =3D addrlen=
, =2Esock =3D sock };</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    sock-&gt;used =3D true;</span><br><span>     return p;</span><br><spa=
n> }</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-/* Open a probe socket for each address family in use, with the socket opt=
ions</span><br><span style=3D"color: hsl(0, 100%, 40%);">- * of the connect=
ion socket=2E Returns the number of sockets opened=2E */</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-static int</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-probe_sockets_open(struct probe_run *run, const boo=
l need[PROBE_AF_COUNT], const struct options *o)</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+/* Return the probe socket for family af, boun=
d to local_host and local_port if</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+ * bind_local, adding one if there is none yet=2E Takes over =
bind_addr=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+stat=
ic struct probe_socket *</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+probe_socket_for(struct probe_run *run, int af, bool bind_local, const=
 char *local_host,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
                const char *local_port, struct addrinfo *bind_addr, bool bi=
nd_addr_cached)</span><br><span> {</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-    static const int families[PROBE_AF_COUNT] =3D { AF_INET, A=
F_INET6 };</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    for (=
int i =3D 0; i &lt; run-&gt;n_socks; i++)</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+        struct probe_socket *ps =3D &amp;run-&gt;socks[i];</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+        if (ps-&gt;af =3D=3D=
 af &amp;&amp; ps-&gt;bind_local =3D=3D bind_local &amp;&amp; streqnull(ps-=
&gt;local_host, local_host)</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+            &amp;&amp; streqnull(ps-&gt;local_port, local_port))</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+            if (bind_addr &amp;&=
amp; !bind_addr_cached)</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+            {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
              freeaddrinfo(bind_addr);</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+            }</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+            return ps;</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+        }</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    stru=
ct probe_socket *ps =3D &amp;run-&gt;socks[run-&gt;n_socks++];</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    *ps =3D (struct probe_socket=
){ =2Esd =3D SOCKET_UNDEFINED,</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+                                 =2Eaf =3D af,</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+                                 =2Eb=
ind_local =3D bind_local,</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+                                 =2Elocal_host =3D local_host,</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+                          =
       =2Elocal_port =3D local_port,</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+                                 =2Ebind_addr =3D bind_add=
r,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+                 =
                =2Ebind_addr_cached =3D bind_addr_cached };</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    return ps;</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/*=
 Open the probe sockets that have a probe, with the connection socket&#39;s=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * options=2E IPv6 =
ones are IPv6-only, so they can share a port with an IPv4 one=2E</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+ * Returns the number opened=
=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static int</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+probe_sockets_open(str=
uct probe_run *run, const struct options *o)</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+{</span><br><span>     const struct socket_buffer_=
size sbs =3D { =2Ercvbuf =3D o-&gt;rcvbuf, =2Esndbuf =3D o-&gt;sndbuf };</s=
pan><br><span>     int opened =3D 0;</span><br><span> </span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-    for (int i =3D 0; i &lt; PROBE_AF_COUN=
T; i++)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    for (int=
 i =3D 0; i &lt; run-&gt;n_socks; i++)</span><br><span>     {</span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-        if (!need[i])</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+        struct probe_socket *ps =
=3D &amp;run-&gt;socks[i];</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+        if (!ps-&gt;used)</span><br><span>         {</span><br><span=
>             continue;</span><br><span>         }</span><br><span style=3D=
"color: hsl(0, 100%, 40%);">-        run-&gt;sd[i] =3D create_socket_udp_co=
nfigured((sa_family_t)families[i], o-&gt;sockflags, &amp;sbs,</span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-                                   =
               o-&gt;mark, o-&gt;bind_dev, NULL, false, true);</span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">-        if (run-&gt;sd[i] =3D=3D S=
OCKET_UNDEFINED)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+        ps-&gt;sd =3D =
create_socket_udp_configured((sa_family_t)ps-&gt;af, o-&gt;sockflags, &amp;=
sbs, o-&gt;mark,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
                                           o-&gt;bind_dev, ps-&gt;bind_addr=
, ps-&gt;af =3D=3D AF_INET6, true);</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+        if (ps-&gt;sd =3D=3D SOCKET_UNDEFINED)</span><br><s=
pan>         {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-       =
     msg(D_LOW, &quot;server-probe: no usable %s socket, not probing %s rem=
otes&quot;,</span><br><span style=3D"color: hsl(0, 100%, 40%);">-          =
      addr_family_name(families[i]), addr_family_name(families[i]));</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+            if (ps-&gt;bin=
d_local)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+           =
 {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+                m=
sg(D_LOW, &quot;server-probe: no usable %s socket bound to %s:%s, not probi=
ng its remotes&quot;,</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+                    addr_family_name(ps-&gt;af), np(ps-&gt;local_host), n=
p(ps-&gt;local_port));</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+            }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
         else</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
      {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            =
    msg(D_LOW, &quot;server-probe: no usable %s socket, not probing its rem=
otes&quot;,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
            addr_family_name(ps-&gt;af));</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+            }</span><br><span>             continue;<=
/span><br><span>         }</span><br><span>         /* select() can report =
a datagram that is then dropped, e=2Eg=2E for a bad</span><br><span>       =
   * checksum, so a blocking recvfrom() could wait past the deadline=2E */<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-        set_nonblock(r=
un-&gt;sd[i]);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
   set_nonblock(ps-&gt;sd);</span><br><span> #ifdef TARGET_ANDROID</span><b=
r><span>         /* Keep the probes out of the tunnel=2E Done before the wa=
ve is timed,</span><br><span>          * as the call waits for the GUI=2E A=
 local peer is not protected, so</span><br><span>@@ -264,9 +311,9 @@</span>=
<br><span>         for (int k =3D 0; k &lt; run-&gt;n_probes; k++)</span><b=
r><span>         {</span><br><span>             const struct sockaddr *sa =
=3D &amp;run-&gt;probes[k]=2Edest=2Eaddr=2Esa;</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-            if (probe_af_index(sa-&gt;sa_family) =
=3D=3D i &amp;&amp; !addr_local(sa))</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+            if (run-&gt;probes[k]=2Esock =3D=3D ps &amp;&a=
mp; !addr_local(sa))</span><br><span>             {</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-                protect_fd_nonlocal(run-&gt=
;sd[i], sa);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
         protect_fd_nonlocal(ps-&gt;sd, sa);</span><br><span>              =
   break;</span><br><span>             }</span><br><span>         }</span><=
br><span>@@ -279,20 +326,26 @@</span><br><span> static void</span><br><span=
> probe_sockets_close(struct probe_run *run)</span><br><span> {</span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-    for (int i =3D 0; i &lt; PROB=
E_AF_COUNT; i++)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 for (int i =3D 0; i &lt; run-&gt;n_socks; i++)</span><br><span>     {</spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">-        if (run-&gt;sd[i] =
!=3D SOCKET_UNDEFINED)</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+        struct probe_socket *ps =3D &amp;run-&gt;socks[i];</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+        if (ps-&gt;sd !=3D SOCKET=
_UNDEFINED)</span><br><span>         {</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-            openvpn_close_socket(run-&gt;sd[i]);</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-            run-&gt;sd[i] =3D S=
OCKET_UNDEFINED;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
         openvpn_close_socket(ps-&gt;sd);</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+            ps-&gt;sd =3D SOCKET_UNDEFINED;</span><br=
><span>         }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
      if (ps-&gt;bind_addr &amp;&amp; !ps-&gt;bind_addr_cached)</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+            freeaddrinfo(ps-&gt;bind_addr=
);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+        ps-&gt;bind_addr =
=3D NULL;</span><br><span>     }</span><br><span> }</span><br><span> </span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-/* Record a received datagr=
am if it answers one of our probes, from the address</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">- * and port that probe went to=2E */</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+/* Record a datagram recei=
ved on socket ps if it answers one of our probes</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+ * from that socket, from the address and port=
 that probe went to=2E */</span><br><span> static void</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-probe_handle_reply(struct probe_run *run, =
const uint8_t *data, int len,</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+probe_handle_reply(struct probe_run *run, const struct probe_sock=
et *ps, const uint8_t *data, int len,</span><br><span>                    c=
onst struct openvpn_sockaddr *from)</span><br><span> {</span><br><span>    =
 struct buffer buf;</span><br><span>@@ -306,7 +359,8 @@</span><br><span>   =
  for (int k =3D 0; k &lt; run-&gt;n_probes; k++)</span><br><span>     {</s=
pan><br><span>         struct probe *p =3D &amp;run-&gt;probes[k];</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-        if (p-&gt;sent &amp;&a=
mp; !p-&gt;answered &amp;&amp; probe_reply_answers(&amp;reply, from, p-&gt;=
request_id, &amp;p-&gt;dest))</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+        if (p-&gt;sent &amp;&amp; !p-&gt;answered &amp;&amp; p-&g=
t;sock =3D=3D ps</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
         &amp;&amp; probe_reply_answers(&amp;reply, from, p-&gt;request_id,=
 &amp;p-&gt;dest))</span><br><span>         {</span><br><span>             =
p-&gt;answered =3D true;</span><br><span>             p-&gt;reply =3D reply=
;</span><br><span>@@ -340,14 +394,15 @@</span><br><span>         fd_set rea=
dfds;</span><br><span>         FD_ZERO(&amp;readfds);</span><br><span>     =
    socket_descriptor_t maxsd =3D 0;</span><br><span style=3D"color: hsl(0,=
 100%, 40%);">-        for (int i =3D 0; i &lt; PROBE_AF_COUNT; i++)</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+        for (int i =3D 0; =
i &lt; run-&gt;n_socks; i++)</span><br><span>         {</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-            if (run-&gt;sd[i] !=3D SOCKET=
_UNDEFINED)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
    const socket_descriptor_t sd =3D run-&gt;socks[i]=2Esd;</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+            if (sd !=3D SOCKET_UNDE=
FINED)</span><br><span>             {</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-                openvpn_fd_set(run-&gt;sd[i], &amp;readfds)=
;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-                if (=
run-&gt;sd[i] &gt; maxsd)</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+                openvpn_fd_set(sd, &amp;readfds);</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+                if (sd &gt; maxsd)</spa=
n><br><span>                 {</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-                    maxsd =3D run-&gt;sd[i];</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+                    maxsd =3D sd;</span><=
br><span>                 }</span><br><span>             }</span><br><span>=
         }</span><br><span>@@ -361,9 +416,10 @@</span><br><span>           =
  return; /* deadline reached, or error */</span><br><span>         }</span=
><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-        f=
or (int i =3D 0; i &lt; PROBE_AF_COUNT; i++)</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+        for (int i =3D 0; i &lt; run-&gt;n_socks; =
i++)</span><br><span>         {</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-            if (run-&gt;sd[i] =3D=3D SOCKET_UNDEFINED || !openvpn=
_fd_isset(run-&gt;sd[i], &amp;readfds))</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+            const socket_descriptor_t sd =3D run-&gt;so=
cks[i]=2Esd;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
     if (sd =3D=3D SOCKET_UNDEFINED || !openvpn_fd_isset(sd, &amp;readfds))=
</span><br><span>             {</span><br><span>                 continue;<=
/span><br><span>             }</span><br><span>@@ -374,11 +430,11 @@</span>=
<br><span>             struct openvpn_sockaddr from;</span><br><span>      =
       CLEAR(from);</span><br><span>             socklen_t fromlen =3D size=
of(from);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-            =
int len =3D (int)recvfrom(run-&gt;sd[i], (char *)data, (int)sizeof(data), 0=
,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            int le=
n =3D (int)recvfrom(sd, (char *)data, (int)sizeof(data), 0,</span><br><span=
>                                     (struct sockaddr *)&amp;from, &amp;fr=
omlen);</span><br><span>             if (len &gt; 0 &amp;&amp; len &lt;=3D =
TLS_CHANNEL_BUF_SIZE)</span><br><span>             {</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-                probe_handle_reply(run, dat=
a, len, &amp;from);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
                probe_handle_reply(run, &amp;run-&gt;socks[i], data, len, &=
amp;from);</span><br><span>             }</span><br><span>         }</span>=
<br><span>     }</span><br><span>@@ -446,6 +502,136 @@</span><br><span>    =
 memcpy(l-&gt;array, reordered, sizeof(*l-&gt;array) * (size_t)l-&gt;len);<=
/span><br><span> }</span><br><span> </span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+/* Is any probed remote wrapped? The probes are not wrappe=
d yet, and must not</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
 * go out in plaintext where the connection is wrapped=2E */</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+static bool</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+probe_any_wrapped(const struct connection=
_list *l)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    for (int i =3D 0; i &lt;=
 l-&gt;len; i++)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        const str=
uct connection_entry *ce =3D l-&gt;array[i];</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+        if (probe_eligible(ce) &amp;&amp; (ce-&gt;=
tls_auth_file || ce-&gt;tls_crypt_file || ce-&gt;tls_crypt_v2_file))</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+            msg(M_INFO, &quot;server=
-probe: %s:%s uses --tls-auth, --tls-crypt or --tls-crypt-v2;&quot;</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+                        &qu=
ot; not probing, using configured order&quot;,</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+                ce-&gt;remote, ce-&gt;remote_por=
t);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            retu=
rn true;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    return false;</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+/* Resolve ce, and where it binds locally its local address, and add its p=
robe=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * Returns t=
he probe, or NULL if ce is not probed=2E ce-&gt;af honours a</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+ * udp4/udp6 remote, as the connec=
tion does=2E With --preresolve the addresses</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+ * are already in the cache=2E */</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+static struct probe *</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+probe_resolve_remote(struct contex=
t *c, const struct connection_entry *ce, struct probe_run *run)</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    const unsigned int flags =3D GETADDR_RESOLVE =
| GETADDR_TRY_ONCE | GETADDR_DATAGRAM;</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    int af =3D ce-&gt;af;</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    /* Bind as the connection socket will, so the probe passes the sa=
me</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     * firewall a=
nd NAT=2E A --local address also sets the remote&#39;s family=2E */</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    const char *local_host =
=3D NULL, *local_port =3D NULL;</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    struct addrinfo *bind_addr =3D NULL;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    bool bind_cached =3D false;</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    if (ce-&gt;bind_local)</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+        link_socket_local_endpoint(&=
amp;c-&gt;options, ce, 0, &amp;local_host, &amp;local_port);</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+        const unsigned int bflags =
=3D flags | GETADDR_PASSIVE;</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+        bind_cached =3D</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+            get_cached_dns_entry(c-&gt;c1=2Edns_cache, local_h=
ost, local_port, af, bflags, &amp;bind_addr) =3D=3D 0;</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+        if (!bind_cached</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+            &amp;&amp; openvpn_geta=
ddrinfo(bflags, local_host, local_port, 0, c-&gt;sig, af, &amp;bind_addr) !=
=3D 0)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        {</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+            msg(D_LOW, =
&quot;server-probe: %s:%s: could not resolve local address %s:%s&quot;, ce-=
&gt;remote,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
        ce-&gt;remote_port, np(local_host), np(local_port));</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+            return NULL;</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+        if (local_host)</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+            af =3D bind_addr-&gt;ai_family;</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    struct addrinfo *ai =3D NULL;</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    const bool cached =3D</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+        get_cached_dns_entry(c-&gt;c1=2Edns_=
cache, ce-&gt;remote, ce-&gt;remote_port, af, flags, &amp;ai) =3D=3D 0;</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (!cached</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+        &amp;&amp; (openvpn=
_getaddrinfo(flags, ce-&gt;remote, ce-&gt;remote_port, 0, c-&gt;sig, af, &a=
mp;ai) !=3D 0 || !ai))</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        msg=
(D_LOW, &quot;server-probe: %s:%s: could not resolve&quot;, ce-&gt;remote, =
ce-&gt;remote_port);</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+        if (bind_addr &amp;&amp; !bind_cached)</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+            freeaddrinfo(bind_addr);</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+        return NULL;</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* =
the first address, as getaddrinfo() ordered them */</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    struct probe *probe =3D NULL;</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    if (ai-&gt;ai_family =
=3D=3D AF_INET || ai-&gt;ai_family =3D=3D AF_INET6)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+        struct probe_socket *sock =3D probe_socket_for(=
run, ai-&gt;ai_family, ce-&gt;bind_local, local_host,</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+                                         =
            local_port, bind_addr, bind_cached);</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+        probe =3D probe_add(run, ai-&gt;ai_add=
r, (socklen_t)ai-&gt;ai_addrlen, sock);</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    else if (bind_addr &amp;&amp; !bind_cached)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+        freeaddrinfo(bind_addr);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    if (!cached)</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+        freeaddrinfo(ai);</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    r=
eturn probe;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+/* Credit each entry with the outcome of its=
 probe, probe_of[i] for entry i,</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+ * and log it=2E Returns how many entries answered; *probed is=
 set to how many</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * =
were probed=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+st=
atic int</span><br><span style=3D"color: hsl(120, 100%, 40%);">+probe_colle=
ct_results(const struct connection_list *l, const struct probe_run *run,</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+                      =
struct probe *const *probe_of, struct probe_result *results, int *probed)</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    int responded =3D 0, unprobed =3D 0=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    *probed =3D 0;=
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
color: hsl(120, 100%, 40%);">+        (*probed)++;</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+        if (p-&gt;answered)</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+            results[i]=2Eresponded =3D true;</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+            results[i=
]=2Ereply =3D p-&gt;reply;</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+            responded++;</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+            msg(D_LOW, &quot;server-probe: %s:%s answered (prio=
rity %d, weight %d)&quot;, ce-&gt;remote,</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+                ce-&gt;remote_port, p-&gt;reply=2Epri=
ority, p-&gt;reply=2Eweight);</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+        }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
        else</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
 {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            msg(D=
_LOW, &quot;server-probe: %s:%s did not answer&quot;, ce-&gt;remote, ce-&gt=
;remote_port);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
   }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    if (unprobed || run-&gt;b=
eyond)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+        msg(D_LOW, &quot;se=
rver-probe: %d remote(s) not probed (no usable socket, or beyond %d probes)=
&quot;,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            =
unprobed + run-&gt;beyond, PROBE_WAVE_MAX);</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    return responded;</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span=
><br><span> void</span><br><span> client_probe_and_order_remotes(struct con=
text *c)</span><br><span> {</span><br><span>@@ -459,78 +645,25 @@</span><br=
><span>     {</span><br><span>         return;</span><br><span>     }</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-    /* The probe sockets are not bound to a loca=
l address yet, so a remote whose</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-     * connection socket is would be probed from a different sou=
rce=2E The probes</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    =
 * are not wrapped yet either, and must not go out in plaintext where the</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-     * connection is wr=
apped=2E */</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    for (i=
nt i =3D 0; i &lt; l-&gt;len; i++)</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    if (probe_any_wrapped(l))</span><br><span>     {</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-        const struct connecti=
on_entry *ce =3D l-&gt;array[i];</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-        if (!probe_eligible(ce))</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-        {</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-            continue;</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-        }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-  =
      if (ce-&gt;bind_local)</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-        {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-     =
       l-&gt;probed =3D true;</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-            msg(M_INFO, &quot;server-probe: %s:%s binds a local add=
ress (--local, --lport, --bind,&quot;</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-                        &quot; or no --client/--pull/--nobi=
nd); not probing, using configured order&quot;,</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-                ce-&gt;remote, ce-&gt;remote_port=
);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-            return;=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        }</span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-        if (ce-&gt;tls_auth_file =
|| ce-&gt;tls_crypt_file || ce-&gt;tls_crypt_v2_file)</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-        {</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-            l-&gt;probed =3D true;</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-            msg(M_INFO, &quot;server-probe=
: %s:%s uses --tls-auth, --tls-crypt or --tls-crypt-v2;&quot;</span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-                        &quot; not =
probing, using configured order&quot;,</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-                ce-&gt;remote, ce-&gt;remote_port);</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-            return;</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-        }</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+        l-&gt;probed =3D true;</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+        return;</span><br><sp=
an>     }</span><br><span> </span><br><span>     struct gc_arena gc =3D gc_=
new();</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    struct prob=
e_run run =3D { =2Esd =3D { SOCKET_UNDEFINED, SOCKET_UNDEFINED } };</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    struct probe_run run =
=3D { =2Esocks =3D gc_malloc(sizeof(*run=2Esocks) * (size_t)l-&gt;len, true=
, &amp;gc) };</span><br><span>     run=2Eprobes =3D gc_malloc(sizeof(*run=
=2Eprobes) * (size_t)l-&gt;len, true, &amp;gc);</span><br><span>     struct=
 probe **probe_of =3D gc_malloc(sizeof(*probe_of) * (size_t)l-&gt;len, true=
, &amp;gc);</span><br><span>     struct probe_result *results =3D gc_malloc=
(sizeof(*results) * (size_t)l-&gt;len, true, &amp;gc);</span><br><span> </s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">-    /* Resolve every rem=
ote first, so only the address families in use get a</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-     * probe socket=2E ce-&gt;af honours a =
udp4/udp6 remote, as the connection does=2E */</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-    bool need_af[PROBE_AF_COUNT] =3D { false, fals=
e };</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    int beyond =
=3D 0; /* entries not probed, as the wave is full */</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    /* Resolve every remote first, so onl=
y the probe sockets in use get opened=2E */</span><br><span>     for (int i=
 =3D 0; i &lt; l-&gt;len; i++)</span><br><span>     {</span><br><span>     =
    results[i]=2Eindex =3D i;</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        const=
 struct connection_entry *ce =3D l-&gt;array[i];</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-        if (!probe_eligible(ce) || c-&gt;sig-&gt=
;signal_received)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
      if (probe_eligible(l-&gt;array[i]) &amp;&amp; !c-&gt;sig-&gt;signal_r=
eceived)</span><br><span>         {</span><br><span style=3D"color: hsl(0, =
100%, 40%);">-            continue;</span><br><span style=3D"color: hsl(0, =
100%, 40%);">-        }</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-        /* with --preresolve the address is already in the cache */</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-        const unsigned int =
flags =3D GETADDR_RESOLVE | GETADDR_TRY_ONCE | GETADDR_DATAGRAM;</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-        struct addrinfo *ai =3D =
NULL;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        const bo=
ol cached =3D get_cached_dns_entry(c-&gt;c1=2Edns_cache, ce-&gt;remote, ce-=
&gt;remote_port,</span><br><span style=3D"color: hsl(0, 100%, 40%);">-     =
                                            ce-&gt;af, flags, &amp;ai)</spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">-                          =
  =3D=3D 0;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        if=
 (!cached</span><br><span style=3D"color: hsl(0, 100%, 40%);">-            =
&amp;&amp; (openvpn_getaddrinfo(flags, ce-&gt;remote, ce-&gt;remote_port, 0=
, c-&gt;sig, ce-&gt;af, &amp;ai) !=3D 0</span><br><span style=3D"color: hsl=
(0, 100%, 40%);">-                || !ai))</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-        {</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-            msg(D_LOW, &quot;server-probe: %s:%s: could not resolv=
e&quot;, ce-&gt;remote, ce-&gt;remote_port);</span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-            continue;</span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-        }</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-        /* the first address, as getaddrinfo() ordered them */</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-        if (ai-&gt;ai_f=
amily =3D=3D AF_INET || ai-&gt;ai_family =3D=3D AF_INET6)</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-        {</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-            probe_of[i] =3D probe_add(&amp;run, ai-=
&gt;ai_addr, (socklen_t)ai-&gt;ai_addrlen);</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-            need_af[probe_af_index(ai-&gt;ai_family)]=
 |=3D probe_of[i] !=3D NULL;</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-            beyond +=3D probe_of[i] =3D=3D NULL;</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-        }</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-        if (!cached)</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-        {</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-            freeaddrinfo(ai);</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+            probe_of[i] =3D probe_resolve_remote(c, l-&g=
t;array[i], &amp;run);</span><br><span>         }</span><br><span>     }</s=
pan><br><span> </span><br><span>@@ -546,13 +679,15 @@</span><br><span> </sp=
an><br><span>     if (c-&gt;sig-&gt;signal_received)</span><br><span>     {=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        probe_socke=
ts_close(&amp;run);</span><br><span>         gc_free(&amp;gc);</span><br><s=
pan>         return; /* probe again after the restart */</span><br><span>  =
   }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    if (probe_soc=
kets_open(&amp;run, need_af, &amp;c-&gt;options) =3D=3D 0)</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    if (probe_sockets_open(&amp;run,=
 &amp;c-&gt;options) =3D=3D 0)</span><br><span>     {</span><br><span>     =
    l-&gt;probed =3D true;</span><br><span>         msg(M_INFO, &quot;serve=
r-probe: nothing to probe; using configured order&quot;);</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+        probe_sockets_close(&amp;run)=
;</span><br><span>         gc_free(&amp;gc);</span><br><span>         retur=
n;</span><br><span>     }</span><br><span>@@ -572,44 +707,10 @@</span><br><=
span>     }</span><br><span>     l-&gt;probed =3D true;</span><br><span> </=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-    /* Credit each entr=
y with its probe&#39;s outcome and log it, while results[i]</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-     * still maps to array[i]=2E */</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-    int probed =3D 0, r=
esponded =3D 0, unprobed =3D 0;</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-    for (int i =3D 0; i &lt; l-&gt;len; i++)</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-    {</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-        const struct connection_entry *ce =3D l-&gt;array[=
i];</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        const stru=
ct probe *p =3D probe_of[i];</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-        if (!p)</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-        {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-           =
 continue;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        }</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-        if (!p-&gt;sent=
)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        {</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-            unprobed++;</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-            continue;</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-        }</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-        probed++;</span><br><span style=3D=
"color: hsl(0, 100%, 40%);">-        if (p-&gt;answered)</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-        {</span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-            results[i]=2Eresponded =3D true;</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-            results[i]=2Erepl=
y =3D p-&gt;reply;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   =
         responded++;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
            msg(D_LOW, &quot;server-probe: %s:%s answered (priority %d, wei=
ght %d)&quot;, ce-&gt;remote,</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-                ce-&gt;remote_port, p-&gt;reply=2Epriority, p-&gt;r=
eply=2Eweight);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-      =
  }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        else</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-        {</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-            msg(D_LOW, &quot;server-pro=
be: %s:%s did not answer&quot;, ce-&gt;remote, ce-&gt;remote_port);</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-        }</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-    }</span><br><span style=3D"color: hsl=
(0, 100%, 40%);">-    if (unprobed || beyond)</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-    {</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-        msg(D_LOW, &quot;server-probe: %d remote(s) not probed (no =
usable socket, or beyond %d probes)&quot;,</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-            unprobed + beyond, PROBE_WAVE_MAX);</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-    }</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-</span><br><span>     /* Rank best-first an=
d reorder the connection list accordingly=2E Without a</span><br><span>    =
  * round-trip time every responder is a candidate, so the margin is moot=
=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    int probe=
d;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    const int res=
ponded =3D probe_collect_results(l, &amp;run, probe_of, results, &amp;probe=
d);</span><br><span>     probe_rank_results(results, l-&gt;len, -1, get_ran=
dom);</span><br><span>     probe_apply_order(l, results, &amp;gc);</span><b=
r><span> </span><br><span>diff --git a/src/openvpn/socket=2Ec b/src/openvpn=
/socket=2Ec</span><br><span>index e9f129f=2E=2E83bb9bc 100644</span><br><sp=
an>--- a/src/openvpn/socket=2Ec</span><br><span>+++ b/src/openvpn/socket=2E=
c</span><br><span>@@ -1015,14 +1015,29 @@</span><br><span> }</span><br><spa=
n> </span><br><span> void</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+link_socket_local_endpoint(const struct options *o, const struct conn=
ection_entry *ce,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
                         int sock_index, const char **host, const char **po=
rt)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    *host =3D ce-&gt;local_list-&g=
t;array[sock_index]-&gt;local;</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    *port =3D ce-&gt;local_list-&gt;array[sock_index]-&gt;port;<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    /* If --lport is specified in a cli=
ent connection block,</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+     * it takes precedence over the global setting=2E */</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    if (o-&gt;mode =3D=3D MODE_POINT=
_TO_POINT &amp;&amp; ce-&gt;local_port_defined)</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+        *port =3D ce-&gt;local_port;</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+void</span><br><span=
> link_socket_init_phase1(struct context *c, int sock_index, int mode)</spa=
n><br><span> {</span><br><span>     struct link_socket *sock =3D c-&gt;c2=
=2Elink_sockets[sock_index];</span><br><span>     struct options *o =3D &am=
p;c-&gt;options;</span><br><span>     ASSERT(sock);</span><br><span> </span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-    const char *host =3D o-=
&gt;ce=2Elocal_list-&gt;array[sock_index]-&gt;local;</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-    const char *port =3D o-&gt;ce=2Elocal_l=
ist-&gt;array[sock_index]-&gt;port;</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    const char *host, *port;</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    link_socket_local_endpoint(o, &amp;o-&gt;ce, s=
ock_index, &amp;host, &amp;port);</span><br><span>     int proto =3D o-&gt;=
ce=2Elocal_list-&gt;array[sock_index]-&gt;proto;</span><br><span>     const=
 char *remote_host =3D o-&gt;ce=2Eremote;</span><br><span>     const char *=
remote_port =3D o-&gt;ce=2Eremote_port;</span><br><span>@@ -1032,13 +1047,6=
 @@</span><br><span>         proto =3D o-&gt;ce=2Eproto;</span><br><span>  =
   }</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-    /* If --lport is specified in a client connection block,</span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-     * it takes precedence over the=
 global setting=2E */</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
    if (o-&gt;mode =3D=3D MODE_POINT_TO_POINT &amp;&amp; o-&gt;ce=2Elocal_p=
ort_defined)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    {</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-        port =3D o-&gt;ce=
=2Elocal_port;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    }</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span>     i=
f (c-&gt;mode =3D=3D CM_CHILD_TCP || c-&gt;mode =3D=3D CM_CHILD_UDP)</span>=
<br><span>     {</span><br><span>         struct link_socket *tmp_sock =3D =
NULL;</span><br><span>diff --git a/src/openvpn/socket=2Eh b/src/openvpn/soc=
ket=2Eh</span><br><span>index 75f8191=2E=2E678af79 100644</span><br><span>-=
-- a/src/openvpn/socket=2Eh</span><br><span>+++ b/src/openvpn/socket=2Eh</s=
pan><br><span>@@ -360,6 +360,16 @@</span><br><span>                     vol=
atile int *signal_received);</span><br><span> </span><br><span> </span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+struct options;</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+struct connection_entry;</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+/**</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+ * The local address and port that socket sock_index of a connec=
tion to ce</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * binds =
to, if ce-&gt;bind_local is set=2E</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+ */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+v=
oid link_socket_local_endpoint(const struct options *o, const struct connec=
tion_entry *ce,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
                            int sock_index, const char **host, const char *=
*port);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><=
span> /*</span><br><span>  * Initialize link_socket object=2E</span><br><sp=
an>  */</span><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenv=
pn=2Enet/c/openvpn/+/2420?usp=3Demail">change 2420</a>=2E To unsubscribe, o=
r for help writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=
=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"=
http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemty=
pe=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https:=
//gerrit=2Eopenvpn=2Enet/c/openvpn/+/2420?usp=3Demail"/><meta itemprop=3D"n=
ame" content=3D"View Change"/></div></div>

<div style=3D"display:none"> Ge=
rrit-MessageType: newpatchset </div>
<div style=3D"display:none"> Gerrit-Pr=
oject: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master </=
div>
<div style=3D"display:none"> Gerrit-Change-Id: I4dded6a840882d7753d71a=
bb399e7ee4b69a959c </div>
<div style=3D"display:none"> Gerrit-Change-Number=
: 2420 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 6 </div>
<div s=
tyle=3D"display:none"> Gerrit-Owner: Lev Stipakov &lt;lstipakov@gmail=2Ecom=
&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;=
arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-R=
eviewer: Steffan Karger &lt;steffan@karger=2Eme&gt; </div>
<div style=3D"di=
splay:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=
=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Lev Stipak=
ov &lt;lstipakov@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit=
-Attention: Steffan Karger &lt;steffan@karger=2Eme&gt; </div>
<div style=3D=
"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eo=
rg&gt; </div>

</body></html>
--9EmNbKcmWJM=--


--===============2793002574455171384==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============2793002574455171384==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============2793002574455171384==--

