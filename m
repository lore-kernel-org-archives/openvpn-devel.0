Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09AD8606A31F
	for <openvpn-devel@archiver.kernel.org>; Mon, 28 Dec 2026 22:08:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=GUDUZHGP;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=lVpFSiLT;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=cuSX3P76;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=FRCL69xn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=SBb82iuiwHVcOKxWjub3Zp+1o0sEVuqjalgFGz3G4jM=; b=GUDUZHGPWsA4ZLPCKZYeMycUs1
	/U2Msj8DZoGq6tx4+Q4dklioTnA2za6WdoCLbtnRTf/qMSadl1vPyzZhkbkMhXZiceeBbeqXCdOxn
	ntFkGYwoq9wmN/9gyVUDKirRpZQTKyyJ0XJecNSGkcm+TsfWG1SoD3Lg1MPhsrSS5KjA=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xiIth-000000000cM-33jB;
	Mon, 28 Dec 2026 22:08:53 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xiIte-000000000cC-2rkY
 for openvpn-devel@lists.sourceforge.net;
 Mon, 28 Dec 2026 22:08:50 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=wu36ov/0LOrPsnLraUmVFS09S3ro/VEsLoQ5Lg/502s=; b=lVpFSiLToMGTr6ly9L+LlWUIO7
 5CYbWT4TnQd/e6dMdlampS/FFY0/uz27pIvMbpJKozJND2fRagGX5B49rHmayYtDFsmdzshqlBTjU
 ji5IvxFo4KUFR+CJ8OLv1XyZbjmm1zcufZUJLtVqhkG4bTXpEXJLdp6Sip199IT3AKPI=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=wu36ov/0LOrPsnLraUmVFS09S3ro/VEsLoQ5Lg/502s=; b=cuSX3P76UId9r8GgKam39QzUgn
 duW3J2UPXbcCfOWURTxWoOLVimffFgvrTteIs6k6kxqg/CYZcBWGYgGLrKFoe2zL/K8Ves3xou3MV
 OuXnw85HF/dVx4yvf/wj7CXXVzyTpFd8aWCndR4WlbwS99KaBsvy0i0O6AHQOzCtzaSY=;
Received: from mail-wm1-f50.google.com ([209.85.128.50])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xiItb-0000000067X-19Vk for openvpn-devel@lists.sourceforge.net;
 Mon, 28 Dec 2026 22:08:50 +0000
Received: by mail-wm1-f50.google.com with SMTP id
 5b1f17b1804b1-4bce42696e3so52624225e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 28 Dec 2026 14:08:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798495721; x=1799100521; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=wu36ov/0LOrPsnLraUmVFS09S3ro/VEsLoQ5Lg/502s=;
 b=FRCL69xn/LdhxxVlGlevEY26Zv0NRHlaOCy/dKtao5u02e7DQecHsYEBD0Y1o+0wNU
 +zyDG4RvZvUntngfjiDNrpqP2Qgo0NyBKBdpOB/i9/kuIsPDJja1m+V8Ad8RDZ9ntWAf
 tt38Yw2B4OcD6N/OZliSAeT9p6KxvZ/preOuJw6iM8wMCs55lIv06+xZKLiPTxm92GxO
 +SvzHRDV9I6QRZ2DP7UkLPgHLKsVn5wrNjJ+ITTIPzoIQdVps1F+tNjOMhpLMWkAEvNZ
 0i2rbG3vldXUuEHlQLD6m/svKnFYNQceI/QSUQoubZSrNaTfgG5qu5PEQNaNI36rWqrI
 e4mQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798495721; x=1799100521;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=wu36ov/0LOrPsnLraUmVFS09S3ro/VEsLoQ5Lg/502s=;
 b=nEt3qdZHj4BELR+EXdJCrli7NBWL//1YyR5BfXDAtKptlafyMR/5vz4TkPYuRnV/lO
 g2h2AyfPTrYffCHGWw3BQHNLTWCAdVizKNXJyZFoHmqsdk5iIa7Rit4BAM8OhSVPFGsI
 ufUIDYy8ihaEagI4SegLvWd29zivW1COgGZswm4uAL1U5IOg35jtZ1tQ10wdd08hDo99
 WfVG6bxtZMUCzsoXJ0s1UG7/O0jWvIDqmuOQf5TOncyV8qvCc5i3JyvrjWSdJWzzlgH8
 3ZlDJY3umgt36AkR3W+DZrahL5KVSEgAYs6eysXcJcURT5TWwSgjByZ2a5VdXOEUGUzi
 ALOg==
X-Forwarded-Encrypted: i=1;
 AL+hErEyxpo6YB/ArLvQBbyPdXIiDwRW0osBUpDZEsbwQC2ODl1j9mk0o7orL91nu+R4eudcwQjBcRc0A9q8O7SQ@lists.sourceforge.net
X-Gm-Message-State: AB4q+uFkRac0cX92D9yvVLX3Mt3CQQOIXYhfvFf6dHN9zCF11ZTWAzWG
 rMUNHVsG60w70+7l0BokgQlHp2bUoMJeOiWyVBm5hQb+diHagnVtFoemfaDnK8BHJqfnrinxpd/
 NW/Ot27OSlf6rk7Y6b+2+3LZ7IZeFVWBiD9bEBe5FpwmzXxw9Vz8RLZviFaoNyKbi4haj
X-Gm-Gg: AZFdTZfcRJH3fcwY1GTQ9CE3AmR4STu1DFSbeQy75fIgXitOHnIqtUoM6Jpsdoa3ZKQ
 uUDxDuS0onbRbT3IjJFZ+fZ9o9XrQSSvYTJAmv8SgMNXl2IeU0r45ppCnrB13rMtbRIUkHmA8L2
 UBrf0DT8K8z2brABagJu9C4NImXJLFA96wKZ49BEr5RTs2/yuGXUMOQ+O599OFrBCRAd4MIrvcP
 PcCBagHvUFg+G2Ep03V7fRSqlaYKuOlqLtpsXyIxPBnHQ2Rp/uwPXeW9qw+YnwiuqCxw9YC9JTw
 gvPFY860AxAkFRBTbKOZ3Iof7nerPrBUp9KeNm5nxMrFpf8i/lLkYDS7BHGVkPporQUsgsr8EVi
 wCpXe6i5O03S8nm2DzpDiUYD4QCZfwywDYTs4qcrEMutM04Fqe9rya8qrFjuIaQO+IeK7Hd2sDP
 b+Qe48xc0jXMVY+rMkPQ4CCyJHV7LnBLrUNaPvFPfNCZPTJ7mkCueWJAZebZAVHJwKIKXpkQlB1
 atjCY6CLU85YX63MtYsvwI5dDq64yl9OdFPotOEBItuk1TaAy48T1JX5/Xa2DsVLtXdzIdAuSTb
 1A5n/ILwHnrpDlYqaMJkCRlEIXxMz0WD2RmhQ/qPHzGz+y3u0wRLNY0QBV/TcWT1mffHvLAI+Po
 /F5tOErTRd/kwlZmybAkLHoKylx4jDo4RSZu0egXj5qZ35yW2uTHInsqzJl1VlnPKSihb/yTblH
 Ixr+OyIBigx5fSC7IomFBHbXyJokM+yMMOBWBAk/k=
X-Received: by 2002:a05:600d:650f:10b0:4bd:46dd:e66e with SMTP id
 5b1f17b1804b1-4bdcf85c5f1mr217216505e9.1.1798495720301; 
 Mon, 28 Dec 2026 14:08:40 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdcc57fe06sm587073045e9.1.2026.12.28.14.08.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Dec 2026 14:08:39 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 28 Dec 2026 22:08:39 +0000
To: Lev Stipakov <lstipakov@gmail.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: merged
X-Gerrit-PatchSet: 10
X-Gerrit-Change-Id: I4dded6a840882d7753d71abb399e7ee4b69a959c
X-Gerrit-Change-Number: 2420
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2420?usp=email>
X-Gerrit-Commit: 6124831c9b482ba7d3f7b5151277d7ea7a6d2644
In-Reply-To: <gerrit.1796998439000.I4dded6a840882d7753d71abb399e7ee4b69a959c@gerrit.openvpn.net>
References: <gerrit.1796998439000.I4dded6a840882d7753d71abb399e7ee4b69a959c@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2OTk4NDM5MDAwLkk0ZGRlZDZhODQwODgyZDc3NTNkNzFhYmIzOTllN2VlNGI2OWE5NTljQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <e718136c2052cbaa7eb29dc324f9bd66114c4af5-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xiItb-0000000067X-19Vk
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
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============9145223826684291853=="
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,
	SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============9145223826684291853==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="/8EoFThEpy8="; charset=UTF-8

--/8EoFThEpy8=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has submitted this change=2E ( https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2420?usp=3Demail )

Change subject: probe: Bind probe sockets l=
ike the connection socket
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E

probe: Bind probe sockets like the connection socket

A remot=
e whose connection binds locally (--local, --lport, --bind, or
the default =
without --client/--pull/--nobind) disabled probing for the
whole list, sinc=
e the probe would leave from a different source=2E

Bind each probe socket =
to the address and port the connection socket
will use, so the probe passes=
 the same firewall and NAT=2E There is one
probe socket per address family =
and local binding, and a reply only
counts on the socket its probe left fro=
m=2E IPv6 ones are IPv6-only, so
they can share a port with an IPv4 one=2E =
If a bind fails, those remotes
are not probed; the rest are=2E All are clos=
ed before the connection
socket binds=2E

link_socket_local_endpoint() take=
s the local address and port, with
--lport in a connection block taking pre=
cedence over the global one,
out of link_socket_init_phase1(), so the probe=
s use the same rule=2E

A reply that arrives after the probe socket closed =
reaches the
connection socket bound to the same port, usually from another =
server
than the one being connected to=2E With --server-probe it is dropped=

quietly before the source address check, until replies are used to
continu=
e the handshake=2E

Change-Id: I4dded6a840882d7753d71abb399e7ee4b69a959c
Si=
gned-off-by: Lev Stipakov <lev@openvpn=2Enet>
Acked-by: Steffan Karger <ste=
ffan@karger=2Eme>
Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/24=
20
Message-Id: <20261222122337=2E29263-1-gert@greenie=2Emuc=2Ede>
URL: http=
s://lore=2Ekernel=2Eorg/openvpn-devel/20261222122337=2E29263-1-gert@greenie=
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




diff --git a/doc/man-secti=
ons/client-options=2Erst b/doc/man-sections/client-options=2Erst
index 4960=
308=2E=2Edd4b283 100644
--- a/doc/man-sections/client-options=2Erst
+++ b/d=
oc/man-sections/client-options=2Erst
@@ -614,14 +614,16 @@
   their configu=
red order=2E A reply counts only if it comes from the address
   and port t=
he probe went to=2E
 
+  If the connection to a remote binds locally (``--l=
ocal``, ``--lport``,
+  ``--bind``, or the default without ``--client``, ``=
--pull`` or
+  ``--nobind``), its probe is sent from the same address and p=
ort=2E
+
   No remote is probed if any UDP remote uses control-channel wrap=
ping
   (``--tls-auth``, ``--tls-crypt`` or ``--tls-crypt-v2``), which the =
probe
-  does not support yet, or binds a local address (``--local``,
-  ``=
--lport``, ``--bind``, or by default without ``--client``, ``--pull``
-  or=
 ``--nobind``), nor with ``--ip-remote-hint`` or
+  does not support yet, n=
or with ``--ip-remote-hint`` or
   ``--remote-random-hostname``=2E
 
-  At =
most 32 addresses are probed; further remotes are not=2E The probes go
+  A=
t most 32 probes are sent; further remotes are not probed=2E The probes go
=
   out 5 ms apart=2E Replies are collected until 50 ms after the first repl=
y,
   or after the final probe if that was sent later, so probing usually
 =
  delays the first connection attempt by the time needed to resolve each
di=
ff --git a/src/openvpn/forward=2Ec b/src/openvpn/forward=2Ec
index e952663=
=2E=2Ed375807 100644
--- a/src/openvpn/forward=2Ec
+++ b/src/openvpn/forwar=
d=2Ec
@@ -1054,6 +1054,18 @@
     msg(D_LINK_RW, "%s READ [%d] from %s: %s"=
, proto2ascii(lsi->proto, lsi->af, true),
         BLEN(&c->c2=2Ebuf), prin=
t_link_socket_actual(&c->c2=2Efrom, &gc), PROTO_DUMP(&c->c2=2Ebuf, &gc));
 =

+    /* With --server-probe, a probe reply can come in after the probe soc=
ket
+     * closed, on a connection socket bound to the same port=2E Drop i=
t before
+     * the source address check, as it usually comes from another=
 server than
+     * the one we connect to=2E */
+    if (c->c2=2Ebuf=2Elen=
 > 0 && c->options=2Eserver_probe && proto_is_udp(lsi->proto)
+        && (=
*BPTR(&c->c2=2Ebuf) >> P_OPCODE_SHIFT) =3D=3D P_CONTROL_V2)
+    {
+       =
 msg(D_LOW, "server-probe: dropping a late probe reply from %s",
+         =
   print_link_socket_actual(&c->c2=2Efrom, &gc));
+        c->c2=2Ebuf=2Ele=
n =3D 0;
+    }
+
     /*
      * Good, non-zero length packet received=2E
=
      * Commence multi-stage processing of packet,
diff --git a/src/openvpn=
/probe_client=2Ec b/src/openvpn/probe_client=2Ec
index f65a9f7=2E=2Ec5c9ce7=
 100644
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

Gerrit-MessageType: merged
Gerrit-Project: ope=
nvpn
Gerrit-Branch: master
Gerrit-Change-Id: I4dded6a840882d7753d71abb399e7=
ee4b69a959c
Gerrit-Change-Number: 2420
Gerrit-PatchSet: 10
Gerrit-Owner: Le=
v Stipakov <lstipakov@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-open=
vpn@rfc2549=2Eorg>
Gerrit-Reviewer: Steffan Karger <steffan@karger=2Eme>
Ge=
rrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>

--/8EoFThEpy8=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>submitted</strong> this change=2E</p><p><a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2420?usp=3Demail">View Change</a></p><div style=3D"w=
hite-space:pre-wrap"></div><pre class=3D"blocks" style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;">probe: Bind probe sockets like the=
 connection socket<br><br>A remote whose connection binds locally (--local,=
 --lport, --bind, or<br>the default without --client/--pull/--nobind) disab=
led probing for the<br>whole list, since the probe would leave from a diffe=
rent source=2E<br><br>Bind each probe socket to the address and port the co=
nnection socket<br>will use, so the probe passes the same firewall and NAT=
=2E There is one<br>probe socket per address family and local binding, and =
a reply only<br>counts on the socket its probe left from=2E IPv6 ones are I=
Pv6-only, so<br>they can share a port with an IPv4 one=2E If a bind fails, =
those remotes<br>are not probed; the rest are=2E All are closed before the =
connection<br>socket binds=2E<br><br>link_socket_local_endpoint() takes the=
 local address and port, with<br>--lport in a connection block taking prece=
dence over the global one,<br>out of link_socket_init_phase1(), so the prob=
es use the same rule=2E<br><br>A reply that arrives after the probe socket =
closed reaches the<br>connection socket bound to the same port, usually fro=
m another server<br>than the one being connected to=2E With --server-probe =
it is dropped<br>quietly before the source address check, until replies are=
 used to<br>continue the handshake=2E<br><br>Change-Id: I4dded6a840882d7753=
d71abb399e7ee4b69a959c<br>Signed-off-by: Lev Stipakov &lt;lev@openvpn=2Enet=
&gt;<br>Acked-by: Steffan Karger &lt;steffan@karger=2Eme&gt;<br>Gerrit URL:=
 https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2420<br>Message-Id: &lt;2026122=
2122337=2E29263-1-gert@greenie=2Emuc=2Ede&gt;<br>URL: https://lore=2Ekernel=
=2Eorg/openvpn-devel/20261222122337=2E29263-1-gert@greenie=2Emuc=2Ede<br>Si=
gned-off-by: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>---<br>M doc/m=
an-sections/client-options=2Erst<br>M src/openvpn/forward=2Ec<br>M src/open=
vpn/probe_client=2Ec<br>M src/openvpn/socket=2Ec<br>M src/openvpn/socket=2E=
h<br>5 files changed, 298 insertions(+), 165 deletions(-)<br><br></pre>
<pr=
e style=3D"font-family: monospace,monospace; white-space: pre-wrap;"><span>=
diff --git a/doc/man-sections/client-options=2Erst b/doc/man-sections/clien=
t-options=2Erst</span><br><span>index 4960308=2E=2Edd4b283 100644</span><br=
><span>--- a/doc/man-sections/client-options=2Erst</span><br><span>+++ b/do=
c/man-sections/client-options=2Erst</span><br><span>@@ -614,14 +614,16 @@</=
span><br><span>   their configured order=2E A reply counts only if it comes=
 from the address</span><br><span>   and port the probe went to=2E</span><b=
r><span> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+  If the c=
onnection to a remote binds locally (``--local``, ``--lport``,</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+  ``--bind``, or the default wit=
hout ``--client``, ``--pull`` or</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+  ``--nobind``), its probe is sent from the same address and p=
ort=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><s=
pan>   No remote is probed if any UDP remote uses control-channel wrapping<=
/span><br><span>   (``--tls-auth``, ``--tls-crypt`` or ``--tls-crypt-v2``),=
 which the probe</span><br><span style=3D"color: hsl(0, 100%, 40%);">-  doe=
s not support yet, or binds a local address (``--local``,</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-  ``--lport``, ``--bind``, or by defaul=
t without ``--client``, ``--pull``</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-  or ``--nobind``), nor with ``--ip-remote-hint`` or</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+  does not support yet, nor w=
ith ``--ip-remote-hint`` or</span><br><span>   ``--remote-random-hostname``=
=2E</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
  At most 32 addresses are probed; further remotes are not=2E The probes go=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  At most 32 probes=
 are sent; further remotes are not probed=2E The probes go</span><br><span>=
   out 5 ms apart=2E Replies are collected until 50 ms after the first repl=
y,</span><br><span>   or after the final probe if that was sent later, so p=
robing usually</span><br><span>   delays the first connection attempt by th=
e time needed to resolve each</span><br><span>diff --git a/src/openvpn/forw=
ard=2Ec b/src/openvpn/forward=2Ec</span><br><span>index e952663=2E=2Ed37580=
7 100644</span><br><span>--- a/src/openvpn/forward=2Ec</span><br><span>+++ =
b/src/openvpn/forward=2Ec</span><br><span>@@ -1054,6 +1054,18 @@</span><br>=
<span>     msg(D_LINK_RW, &quot;%s READ [%d] from %s: %s&quot;, proto2ascii=
(lsi-&gt;proto, lsi-&gt;af, true),</span><br><span>         BLEN(&amp;c-&gt=
;c2=2Ebuf), print_link_socket_actual(&amp;c-&gt;c2=2Efrom, &amp;gc), PROTO_=
DUMP(&amp;c-&gt;c2=2Ebuf, &amp;gc));</span><br><span> </span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    /* With --server-probe, a probe repl=
y can come in after the probe socket</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+     * closed, on a connection socket bound to the same po=
rt=2E Drop it before</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+     * the source address check, as it usually comes from another server t=
han</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     * the one w=
e connect to=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   if (c-&gt;c2=2Ebuf=2Elen &gt; 0 &amp;&amp; c-&gt;options=2Eserver_probe =
&amp;&amp; proto_is_udp(lsi-&gt;proto)</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+        &amp;&amp; (*BPTR(&amp;c-&gt;c2=2Ebuf) &gt;&gt; =
P_OPCODE_SHIFT) =3D=3D P_CONTROL_V2)</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+        msg(D_LOW, &quot;server-probe: dropping a late probe reply from =
%s&quot;,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+          =
  print_link_socket_actual(&amp;c-&gt;c2=2Efrom, &amp;gc));</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+        c-&gt;c2=2Ebuf=2Elen =3D 0;=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+</span><br><span>     /*</span><b=
r><span>      * Good, non-zero length packet received=2E</span><br><span>  =
    * Commence multi-stage processing of packet,</span><br><span>diff --git=
 a/src/openvpn/probe_client=2Ec b/src/openvpn/probe_client=2Ec</span><br><s=
pan>index f65a9f7=2E=2Ec5c9ce7 100644</span><br><span>--- a/src/openvpn/pro=
be_client=2Ec</span><br><span>+++ b/src/openvpn/probe_client=2Ec</span><br>=
<span>@@ -63,20 +63,30 @@</span><br><span>  * their configured order behind=
 the ones that answered=2E */</span><br><span> #define PROBE_WAVE_MAX 32</s=
pan><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-/* One=
 probe socket per address family in use=2E */</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-#define PROBE_AF_V4    0</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-#define PROBE_AF_V6    1</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-#define PROBE_AF_COUNT 2</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-</span><br><span> /* [opcode | key_id] [=
client session id] [probe request TLV] */</span><br><span> #define PROBE_PA=
CKET_LEN (1 + SID_SIZE + CTRL_MSG_TLV_HEADER_LEN + PROBE_REQUEST_LEN)</span=
><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-/* One pr=
obe, to an address and port=2E Connection entries that resolve to the</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">- * same address and port sh=
are it=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* A pr=
obe socket, bound like the connection socket of its remotes=2E One per</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+ * address family and lo=
cal binding in use=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+struct probe_socket</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    socket_de=
scriptor_t sd; /* SOCKET_UNDEFINED until opened, or if that failed */</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    int af;</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    bool bind_local;        /* th=
e connection socket binds locally */</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    const char *local_host; /* --local, or NULL for any ad=
dress */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    const c=
har *local_port;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 struct addrinfo *bind_addr;</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    bool bind_addr_cached; /* owned by the DNS cache, not to be fr=
eed */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    bool used=
;             /* has a probe; else all its remotes are beyond the wave */</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+};</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+/* One probe, to an address and port from one probe socke=
t=2E Connection entries</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+ * that resolve to the same address and port, bound alike, share it=2E =
*/</span><br><span> struct probe</span><br><span> {</span><br><span>     st=
ruct openvpn_sockaddr dest;</span><br><span>     socklen_t destlen;</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    struct probe_socket *so=
ck; /* the socket it leaves from */</span><br><span>     bool sent;</span><=
br><span>     bool answered;</span><br><span>     uint64_t request_id; /* r=
andom, so a reply cannot be forged without having</span><br><span>@@ -86,10=
 +96,12 @@</span><br><span> </span><br><span> struct probe_run</span><br><s=
pan> {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    socket_desc=
riptor_t sd[PROBE_AF_COUNT]; /* SOCKET_UNDEFINED if that AF is unavailable =
*/</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct probe_=
socket *socks;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    i=
nt n_socks;</span><br><span>     struct probe *probes;</span><br><span>    =
 int n_probes;</span><br><span>     int pending; /* probes sent and not ans=
wered yet */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    int=
 beyond;  /* entries not probed, as the wave was full */</span><br><span>  =
   struct session_id client_sid;</span><br><span>     struct probe_request =
req;</span><br><span>     uint8_t packet[PROBE_PACKET_LEN];</span><br><span=
>@@ -146,14 +158,6 @@</span><br><span>     return (a-&gt;tv_sec !=3D b-&gt;=
tv_sec) ? (a-&gt;tv_sec &lt; b-&gt;tv_sec) : (a-&gt;tv_usec &lt; b-&gt;tv_u=
sec);</span><br><span> }</span><br><span> </span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-/* af is an int so callers can pass addrinfo::ai_famil=
y without a narrowing</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
 * conversion=2E */</span><br><span style=3D"color: hsl(0, 100%, 40%);">-st=
atic int</span><br><span style=3D"color: hsl(0, 100%, 40%);">-probe_af_inde=
x(int af)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-{</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-    return (af =3D=3D AF_INET6) =
? PROBE_AF_V6 : PROBE_AF_V4;</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-}</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><s=
pan> /* Can this entry be probed? Only a direct UDP remote can answer=2E CE=
_DISABLED</span><br><span>  * entries are skipped by next_connection_entry(=
), so probing them would rank a</span><br><span>  * remote we are never goi=
ng to use=2E */</span><br><span>@@ -172,10 +176,10 @@</span><br><span> stat=
ic bool</span><br><span> probe_send(struct probe_run *run, struct probe *p)=
</span><br><span> {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-  =
  const socket_descriptor_t sd =3D run-&gt;sd[probe_af_index(p-&gt;dest=2Ea=
ddr=2Esa=2Esa_family)];</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    const socket_descriptor_t sd =3D p-&gt;sock-&gt;sd;</span><br><span=
>     if (sd =3D=3D SOCKET_UNDEFINED)</span><br><span>     {</span><br><spa=
n style=3D"color: hsl(0, 100%, 40%);">-        return false; /* family not =
probed, see probe_sockets_open() */</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+        return false; /* see probe_sockets_open() */</span>=
<br><span>     }</span><br><span> </span><br><span>     struct buffer probe=
;</span><br><span>@@ -207,56 +211,99 @@</span><br><span>     return true;</=
span><br><span> }</span><br><span> </span><br><span style=3D"color: hsl(0, =
100%, 40%);">-/* Return the probe to addr, adding one if there is none yet,=
 or NULL if the</span><br><span style=3D"color: hsl(0, 100%, 40%);">- * wav=
e is full=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* R=
eturn the probe to addr from socket sock, adding one if there is none yet,<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * or NULL if the wa=
ve is full=2E */</span><br><span> static struct probe *</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-probe_add(struct probe_run *run, const st=
ruct sockaddr *addr, socklen_t addrlen)</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+probe_add(struct probe_run *run, const struct sockaddr =
*addr, socklen_t addrlen,</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+          struct probe_socket *sock)</span><br><span> {</span><br><sp=
an>     struct openvpn_sockaddr dest;</span><br><span>     CLEAR(dest);</sp=
an><br><span>     memcpy(&amp;dest, addr, (size_t)addrlen);</span><br><span=
>     for (int k =3D 0; k &lt; run-&gt;n_probes; k++)</span><br><span>     =
{</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        if (addr_por=
t_match(&amp;run-&gt;probes[k]=2Edest, &amp;dest))</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+        if (run-&gt;probes[k]=2Esock =3D=3D =
sock &amp;&amp; addr_port_match(&amp;run-&gt;probes[k]=2Edest, &amp;dest))<=
/span><br><span>         {</span><br><span>             return &amp;run-&gt=
;probes[k];</span><br><span>         }</span><br><span>     }</span><br><sp=
an>     if (run-&gt;n_probes =3D=3D PROBE_WAVE_MAX)</span><br><span>     {<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+        run-&gt;beyo=
nd++;</span><br><span>         return NULL;</span><br><span>     }</span><b=
r><span>     struct probe *p =3D &amp;run-&gt;probes[run-&gt;n_probes++];</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-    *p =3D (struct prob=
e){ =2Edest =3D dest, =2Edestlen =3D addrlen };</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    *p =3D (struct probe){ =2Edest =3D dest, =
=2Edestlen =3D addrlen, =2Esock =3D sock };</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    sock-&gt;used =3D true;</span><br><span>     re=
turn p;</span><br><span> }</span><br><span> </span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-/* Open a probe socket for each address family in us=
e, with the socket options</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">- * of the connection socket=2E Returns the number of sockets opened=2E=
 */</span><br><span style=3D"color: hsl(0, 100%, 40%);">-static int</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-probe_sockets_open(struct pro=
be_run *run, const bool need[PROBE_AF_COUNT], const struct options *o)</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+/* Return the probe sock=
et for family af, bound to local_host and local_port if</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+ * bind_local, adding one if there is n=
one yet=2E Takes over bind_addr=2E */</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+static struct probe_socket *</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+probe_socket_for(struct probe_run *run, int af, =
bool bind_local, const char *local_host,</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+                 const char *local_port, struct addrin=
fo *bind_addr, bool bind_addr_cached)</span><br><span> {</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-    static const int families[PROBE_AF_C=
OUNT] =3D { AF_INET, AF_INET6 };</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    for (int i =3D 0; i &lt; run-&gt;n_socks; i++)</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+        struct probe_socket *ps =3D &amp;run-=
&gt;socks[i];</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
  if (ps-&gt;af =3D=3D af &amp;&amp; ps-&gt;bind_local =3D=3D bind_local &a=
mp;&amp; streqnull(ps-&gt;local_host, local_host)</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+            &amp;&amp; streqnull(ps-&gt;local=
_port, local_port))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
        {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+          =
  if (bind_addr &amp;&amp; !bind_addr_cached)</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+            {</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+                freeaddrinfo(bind_addr);</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+            }</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+            return ps;</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    struct probe_socket *ps =3D &amp;run-&gt;socks[run-&gt;n_=
socks++];</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    *ps =
=3D (struct probe_socket){ =2Esd =3D SOCKET_UNDEFINED,</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+                                 =2Eaf =
=3D af,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            =
                     =2Ebind_local =3D bind_local,</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+                                 =2Elocal_ho=
st =3D local_host,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
                                =2Elocal_port =3D local_port,</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+                                 =
=2Ebind_addr =3D bind_addr,</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+                                 =2Ebind_addr_cached =3D bind_addr_=
cached };</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    return=
 ps;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+/* Open the probe sockets that have a probe, with th=
e connection socket&#39;s</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+ * options=2E IPv6 ones are IPv6-only, so they can share a port with =
an IPv4 one=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * Re=
turns the number opened=2E */</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+static int</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+probe_sockets_open(struct probe_run *run, const struct options *o)</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span>     cons=
t struct socket_buffer_size sbs =3D { =2Ercvbuf =3D o-&gt;rcvbuf, =2Esndbuf=
 =3D o-&gt;sndbuf };</span><br><span>     int opened =3D 0;</span><br><span=
> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-    for (int i =3D =
0; i &lt; PROBE_AF_COUNT; i++)</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    for (int i =3D 0; i &lt; run-&gt;n_socks; i++)</span><br><sp=
an>     {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        if (=
!need[i])</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        st=
ruct probe_socket *ps =3D &amp;run-&gt;socks[i];</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+        if (!ps-&gt;used)</span><br><span>    =
     {</span><br><span>             continue;</span><br><span>         }</s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">-        run-&gt;sd[i] =
=3D create_socket_udp_configured((sa_family_t)families[i], o-&gt;sockflags,=
 &amp;sbs,</span><br><span style=3D"color: hsl(0, 100%, 40%);">-           =
                                       o-&gt;mark, o-&gt;bind_dev, NULL, fa=
lse, true);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        if=
 (run-&gt;sd[i] =3D=3D SOCKET_UNDEFINED)</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+        ps-&gt;sd =3D create_socket_udp_configured((sa_family_t)ps-&gt;af=
, o-&gt;sockflags, &amp;sbs, o-&gt;mark,</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+                                              o-&gt;bi=
nd_dev, ps-&gt;bind_addr, ps-&gt;af =3D=3D AF_INET6, true);</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+        if (ps-&gt;sd =3D=3D SOCKET=
_UNDEFINED)</span><br><span>         {</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-            msg(D_LOW, &quot;server-probe: no usable %s so=
cket, not probing %s remotes&quot;,</span><br><span style=3D"color: hsl(0, =
100%, 40%);">-                addr_family_name(families[i]), addr_family_na=
me(families[i]));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
          if (ps-&gt;bind_local)</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+            {</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+                msg(D_LOW, &quot;server-probe: no usable %s socket b=
ound to %s:%s, not probing its remotes&quot;,</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+                    addr_family_name(ps-&gt;af), =
np(ps-&gt;local_host), np(ps-&gt;local_port));</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+            }</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+            else</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+            {</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+                msg(D_LOW, &quot;server-probe: no usable %s soc=
ket, not probing its remotes&quot;,</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+                    addr_family_name(ps-&gt;af));</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+            }</span><br><span=
>             continue;</span><br><span>         }</span><br><span>        =
 /* select() can report a datagram that is then dropped, e=2Eg=2E for a bad=
</span><br><span>          * checksum, so a blocking recvfrom() could wait =
past the deadline=2E */</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-        set_nonblock(run-&gt;sd[i]);</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+        set_nonblock(ps-&gt;sd);</span><br><span> #ifdef=
 TARGET_ANDROID</span><br><span>         /* Keep the probes out of the tunn=
el=2E Done before the wave is timed,</span><br><span>          * as the cal=
l waits for the GUI=2E A local peer is not protected, so</span><br><span>@@=
 -264,9 +311,9 @@</span><br><span>         for (int k =3D 0; k &lt; run-&gt=
;n_probes; k++)</span><br><span>         {</span><br><span>             con=
st struct sockaddr *sa =3D &amp;run-&gt;probes[k]=2Edest=2Eaddr=2Esa;</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-            if (probe_af_in=
dex(sa-&gt;sa_family) =3D=3D i &amp;&amp; !addr_local(sa))</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+            if (run-&gt;probes[k]=2E=
sock =3D=3D ps &amp;&amp; !addr_local(sa))</span><br><span>             {</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-                protect=
_fd_nonlocal(run-&gt;sd[i], sa);</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+                protect_fd_nonlocal(ps-&gt;sd, sa);</span><br>=
<span>                 break;</span><br><span>             }</span><br><spa=
n>         }</span><br><span>@@ -279,20 +326,26 @@</span><br><span> static =
void</span><br><span> probe_sockets_close(struct probe_run *run)</span><br>=
<span> {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    for (int =
i =3D 0; i &lt; PROBE_AF_COUNT; i++)</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    for (int i =3D 0; i &lt; run-&gt;n_socks; i++)</span><=
br><span>     {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-      =
  if (run-&gt;sd[i] !=3D SOCKET_UNDEFINED)</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+        struct probe_socket *ps =3D &amp;run-&gt;soc=
ks[i];</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        if (p=
s-&gt;sd !=3D SOCKET_UNDEFINED)</span><br><span>         {</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-            openvpn_close_socket(run-&=
gt;sd[i]);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-           =
 run-&gt;sd[i] =3D SOCKET_UNDEFINED;</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+            openvpn_close_socket(ps-&gt;sd);</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+            ps-&gt;sd =3D SOCKET_=
UNDEFINED;</span><br><span>         }</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+        if (ps-&gt;bind_addr &amp;&amp; !ps-&gt;bind_addr=
_cached)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        {</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+            freeaddri=
nfo(ps-&gt;bind_addr);</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+        }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
 ps-&gt;bind_addr =3D NULL;</span><br><span>     }</span><br><span> }</span=
><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-/* Record=
 a received datagram if it answers one of our probes, from the address</spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">- * and port that probe wen=
t to=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* Record=
 a datagram received on socket ps if it answers one of our probes</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+ * from that socket, from the=
 address and port that probe went to=2E */</span><br><span> static void</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-probe_handle_reply(struct=
 probe_run *run, const uint8_t *data, int len,</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+probe_handle_reply(struct probe_run *run, const =
struct probe_socket *ps, const uint8_t *data, int len,</span><br><span>    =
                const struct openvpn_sockaddr *from)</span><br><span> {</sp=
an><br><span>     struct buffer buf;</span><br><span>@@ -306,7 +359,8 @@</s=
pan><br><span>     for (int k =3D 0; k &lt; run-&gt;n_probes; k++)</span><b=
r><span>     {</span><br><span>         struct probe *p =3D &amp;run-&gt;pr=
obes[k];</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        if (p=
-&gt;sent &amp;&amp; !p-&gt;answered &amp;&amp; probe_reply_answers(&amp;re=
ply, from, p-&gt;request_id, &amp;p-&gt;dest))</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+        if (p-&gt;sent &amp;&amp; !p-&gt;answere=
d &amp;&amp; p-&gt;sock =3D=3D ps</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+            &amp;&amp; probe_reply_answers(&amp;reply, from, =
p-&gt;request_id, &amp;p-&gt;dest))</span><br><span>         {</span><br><s=
pan>             p-&gt;answered =3D true;</span><br><span>             p-&g=
t;reply =3D reply;</span><br><span>@@ -340,14 +394,15 @@</span><br><span>  =
       fd_set readfds;</span><br><span>         FD_ZERO(&amp;readfds);</spa=
n><br><span>         socket_descriptor_t maxsd =3D 0;</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-        for (int i =3D 0; i &lt; PROBE_AF_C=
OUNT; i++)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        f=
or (int i =3D 0; i &lt; run-&gt;n_socks; i++)</span><br><span>         {</s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">-            if (run-&gt;=
sd[i] !=3D SOCKET_UNDEFINED)</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+            const socket_descriptor_t sd =3D run-&gt;socks[i]=2Esd=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            if (sd=
 !=3D SOCKET_UNDEFINED)</span><br><span>             {</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-                openvpn_fd_set(run-&gt;sd[=
i], &amp;readfds);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   =
             if (run-&gt;sd[i] &gt; maxsd)</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+                openvpn_fd_set(sd, &amp;readfds);</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+                if (sd=
 &gt; maxsd)</span><br><span>                 {</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-                    maxsd =3D run-&gt;sd[i];</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+                    maxs=
d =3D sd;</span><br><span>                 }</span><br><span>             }=
</span><br><span>         }</span><br><span>@@ -361,9 +416,10 @@</span><br>=
<span>             return; /* deadline reached, or error */</span><br><span=
>         }</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, =
40%);">-        for (int i =3D 0; i &lt; PROBE_AF_COUNT; i++)</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+        for (int i =3D 0; i &lt; =
run-&gt;n_socks; i++)</span><br><span>         {</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-            if (run-&gt;sd[i] =3D=3D SOCKET_UNDE=
FINED || !openvpn_fd_isset(run-&gt;sd[i], &amp;readfds))</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+            const socket_descriptor_t =
sd =3D run-&gt;socks[i]=2Esd;</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+            if (sd =3D=3D SOCKET_UNDEFINED || !openvpn_fd_isset(s=
d, &amp;readfds))</span><br><span>             {</span><br><span>          =
       continue;</span><br><span>             }</span><br><span>@@ -374,11 =
+430,11 @@</span><br><span>             struct openvpn_sockaddr from;</span=
><br><span>             CLEAR(from);</span><br><span>             socklen_t=
 fromlen =3D sizeof(from);</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-            int len =3D (int)recvfrom(run-&gt;sd[i], (char *)data, (in=
t)sizeof(data), 0,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
           int len =3D (int)recvfrom(sd, (char *)data, (int)sizeof(data), 0=
,</span><br><span>                                     (struct sockaddr *)&=
amp;from, &amp;fromlen);</span><br><span>             if (len &gt; 0 &amp;&=
amp; len &lt;=3D TLS_CHANNEL_BUF_SIZE)</span><br><span>             {</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-                probe_handl=
e_reply(run, data, len, &amp;from);</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+                probe_handle_reply(run, &amp;run-&gt;socks[=
i], data, len, &amp;from);</span><br><span>             }</span><br><span> =
        }</span><br><span>     }</span><br><span>@@ -446,6 +502,136 @@</spa=
n><br><span>     memcpy(l-&gt;array, reordered, sizeof(*l-&gt;array) * (siz=
e_t)l-&gt;len);</span><br><span> }</span><br><span> </span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+/* Is any probed remote wrapped? The prob=
es are not wrapped yet, and must not</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+ * go out in plaintext where the connection is wrapped=2E =
*/</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static bool</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+probe_any_wrapped(const s=
truct connection_list *l)</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    for (int=
 i =3D 0; i &lt; l-&gt;len; i++)</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
       const struct connection_entry *ce =3D l-&gt;array[i];</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+        if (probe_eligible(ce) &am=
p;&amp; (ce-&gt;tls_auth_file || ce-&gt;tls_crypt_file || ce-&gt;tls_crypt_=
v2_file))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        {<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+            msg(M_IN=
FO, &quot;server-probe: %s:%s uses --tls-auth, --tls-crypt or --tls-crypt-v=
2;&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+           =
             &quot; not probing, using configured order&quot;,</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+                ce-&gt;remote, c=
e-&gt;remote_port);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
            return true;</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+        }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    return false;</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+/* Resolve ce, and where it binds locally its local addres=
s, and add its probe=2E</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+ * Returns the probe, or NULL if ce is not probed=2E ce-&gt;af honours =
a</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * udp4/udp6 remot=
e, as the connection does=2E With --preresolve the addresses</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+ * are already in the cache=2E */<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+static struct probe =
*</span><br><span style=3D"color: hsl(120, 100%, 40%);">+probe_resolve_remo=
te(struct context *c, const struct connection_entry *ce, struct probe_run *=
run)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    const unsigned int flags =3D =
GETADDR_RESOLVE | GETADDR_TRY_ONCE | GETADDR_DATAGRAM;</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    int af =3D ce-&gt;af;</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    /* Bind as the connection socket will, so the pro=
be passes the same</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
    * firewall and NAT=2E A --local address also sets the remote&#39;s fami=
ly=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    const c=
har *local_host =3D NULL, *local_port =3D NULL;</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    struct addrinfo *bind_addr =3D NULL;</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    bool bind_cached =3D f=
alse;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (ce-&gt=
;bind_local)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+        link_socket_l=
ocal_endpoint(&amp;c-&gt;options, ce, 0, &amp;local_host, &amp;local_port);=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        const unsig=
ned int bflags =3D flags | GETADDR_PASSIVE;</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+        bind_cached =3D</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+            get_cached_dns_entry(c-&gt;c1=2Edns=
_cache, local_host, local_port, af, bflags, &amp;bind_addr) =3D=3D 0;</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+        if (!bind_cached<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+            &amp;&am=
p; openvpn_getaddrinfo(bflags, local_host, local_port, 0, c-&gt;sig, af, &a=
mp;bind_addr) !=3D 0)</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+        {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
    msg(D_LOW, &quot;server-probe: %s:%s: could not resolve local address %=
s:%s&quot;, ce-&gt;remote,</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+                ce-&gt;remote_port, np(local_host), np(local_port));=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            return =
NULL;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+        if (local_host)<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+        {</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+            af =3D bind_addr-&=
gt;ai_family;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
  }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    struct addrinfo *ai =3D NULL;</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    const bool cached =3D</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+        get_cached_dns_entry(=
c-&gt;c1=2Edns_cache, ce-&gt;remote, ce-&gt;remote_port, af, flags, &amp;ai=
) =3D=3D 0;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (=
!cached</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        &amp=
;&amp; (openvpn_getaddrinfo(flags, ce-&gt;remote, ce-&gt;remote_port, 0, c-=
&gt;sig, af, &amp;ai) !=3D 0 || !ai))</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+        msg(D_LOW, &quot;server-probe: %s:%s: could not resolve&quot;, =
ce-&gt;remote, ce-&gt;remote_port);</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+        if (bind_addr &amp;&amp; !bind_cached)</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+            freeaddrinfo(bind_addr);</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+        return NULL;</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    /* the first address, as getaddrinfo() ordered them */</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    struct probe *probe =3D=
 NULL;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (ai-&g=
t;ai_family =3D=3D AF_INET || ai-&gt;ai_family =3D=3D AF_INET6)</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+        struct probe_socket *sock =3D probe_s=
ocket_for(run, ai-&gt;ai_family, ce-&gt;bind_local, local_host,</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+                               =
                      local_port, bind_addr, bind_cached);</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+        probe =3D probe_add(run, ai-=
&gt;ai_addr, (socklen_t)ai-&gt;ai_addrlen, sock);</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    else if (bind_addr &amp;&amp; !bind_cached)</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+        freeaddrinfo(bind_addr);</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    if (!cached)</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+        freeaddrinfo(ai);</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    return probe;</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+/* Credit each entry with the outco=
me of its probe, probe_of[i] for entry i,</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+ * and log it=2E Returns how many entries answered; *=
probed is set to how many</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+ * were probed=2E */</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+static int</span><br><span style=3D"color: hsl(120, 100%, 40%);">+pr=
obe_collect_results(const struct connection_list *l, const struct probe_run=
 *run,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+             =
         struct probe *const *probe_of, struct probe_result *results, int *=
probed)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    int responded =3D 0, unpro=
bed =3D 0;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    *prob=
ed =3D 0;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    for (i=
nt i =3D 0; i &lt; l-&gt;len; i++)</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+        const struct connection_entry *ce =3D l-&gt;array[i];</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+        const struct probe *p =
=3D probe_of[i];</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
     if (!p)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
 {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            conti=
nue;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+        if (!p-&gt;sent)<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+        {</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+            unprobed++;</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+            continue;</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+        (*probed)++;</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+        if (p-&gt;answered)</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+            results[i]=2Eresponded =
=3D true;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+          =
  results[i]=2Ereply =3D p-&gt;reply;</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+            responded++;</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+            msg(D_LOW, &quot;server-probe: %s:%s ans=
wered (priority %d, weight %d)&quot;, ce-&gt;remote,</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+                ce-&gt;remote_port, p-&gt=
;reply=2Epriority, p-&gt;reply=2Eweight);</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+        }</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+        else</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+        {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
       msg(D_LOW, &quot;server-probe: %s:%s did not answer&quot;, ce-&gt;re=
mote, ce-&gt;remote_port);</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+        }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (unprobed =
|| run-&gt;beyond)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        msg(D_L=
OW, &quot;server-probe: %d remote(s) not probed (no usable socket, or beyon=
d %d probes)&quot;,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
            unprobed + run-&gt;beyond, PROBE_WAVE_MAX);</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    return responded;</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+</span><br><span> void</span><br><span> client_probe_and_order_remote=
s(struct context *c)</span><br><span> {</span><br><span>@@ -459,78 +645,25 =
@@</span><br><span>     {</span><br><span>         return;</span><br><span>=
     }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><spa=
n style=3D"color: hsl(0, 100%, 40%);">-    /* The probe sockets are not bou=
nd to a local address yet, so a remote whose</span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-     * connection socket is would be probed from a d=
ifferent source=2E The probes</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-     * are not wrapped yet either, and must not go out in plaintext=
 where the</span><br><span style=3D"color: hsl(0, 100%, 40%);">-     * conn=
ection is wrapped=2E */</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-    for (int i =3D 0; i &lt; l-&gt;len; i++)</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    if (probe_any_wrapped(l))</span><br><span>  =
   {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        const str=
uct connection_entry *ce =3D l-&gt;array[i];</span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-        if (!probe_eligible(ce))</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-        {</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-            continue;</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-        }</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-        if (ce-&gt;bind_local)</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-        {</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-            l-&gt;probed =3D true;</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-            msg(M_INFO, &quot;server-probe: %s:%s binds=
 a local address (--local, --lport, --bind,&quot;</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-                        &quot; or no --client/-=
-pull/--nobind); not probing, using configured order&quot;,</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-                ce-&gt;remote, ce-&gt=
;remote_port);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-       =
     return;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        }=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        if (ce-&gt;tl=
s_auth_file || ce-&gt;tls_crypt_file || ce-&gt;tls_crypt_v2_file)</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-        {</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-            l-&gt;probed =3D true;</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-            msg(M_INFO, &quot;=
server-probe: %s:%s uses --tls-auth, --tls-crypt or --tls-crypt-v2;&quot;</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-                       =
 &quot; not probing, using configured order&quot;,</span><br><span style=3D=
"color: hsl(0, 100%, 40%);">-                ce-&gt;remote, ce-&gt;remote_p=
ort);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-            retu=
rn;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        }</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+        l-&gt;probed =3D tru=
e;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        return;</=
span><br><span>     }</span><br><span> </span><br><span>     struct gc_aren=
a gc =3D gc_new();</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   =
 struct probe_run run =3D { =2Esd =3D { SOCKET_UNDEFINED, SOCKET_UNDEFINED =
} };</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct prob=
e_run run =3D { =2Esocks =3D gc_malloc(sizeof(*run=2Esocks) * (size_t)l-&gt=
;len, true, &amp;gc) };</span><br><span>     run=2Eprobes =3D gc_malloc(siz=
eof(*run=2Eprobes) * (size_t)l-&gt;len, true, &amp;gc);</span><br><span>   =
  struct probe **probe_of =3D gc_malloc(sizeof(*probe_of) * (size_t)l-&gt;l=
en, true, &amp;gc);</span><br><span>     struct probe_result *results =3D g=
c_malloc(sizeof(*results) * (size_t)l-&gt;len, true, &amp;gc);</span><br><s=
pan> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-    /* Resolve e=
very remote first, so only the address families in use get a</span><br><spa=
n style=3D"color: hsl(0, 100%, 40%);">-     * probe socket=2E ce-&gt;af hon=
ours a udp4/udp6 remote, as the connection does=2E */</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-    bool need_af[PROBE_AF_COUNT] =3D { fals=
e, false };</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    int be=
yond =3D 0; /* entries not probed, as the wave is full */</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    /* Resolve every remote first, so=
 only the probe sockets in use get opened=2E */</span><br><span>     for (i=
nt i =3D 0; i &lt; l-&gt;len; i++)</span><br><span>     {</span><br><span> =
        results[i]=2Eindex =3D i;</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        c=
onst struct connection_entry *ce =3D l-&gt;array[i];</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-        if (!probe_eligible(ce) || c-&gt;si=
g-&gt;signal_received)</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+        if (probe_eligible(l-&gt;array[i]) &amp;&amp; !c-&gt;sig-&gt;sig=
nal_received)</span><br><span>         {</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-            continue;</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-        }</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-        /* with --preresolve the address is already in the cache */<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-        const unsigned=
 int flags =3D GETADDR_RESOLVE | GETADDR_TRY_ONCE | GETADDR_DATAGRAM;</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-        struct addrinfo *ai=
 =3D NULL;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        con=
st bool cached =3D get_cached_dns_entry(c-&gt;c1=2Edns_cache, ce-&gt;remote=
, ce-&gt;remote_port,</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
                                                 ce-&gt;af, flags, &amp;ai)=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-                     =
       =3D=3D 0;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-     =
   if (!cached</span><br><span style=3D"color: hsl(0, 100%, 40%);">-       =
     &amp;&amp; (openvpn_getaddrinfo(flags, ce-&gt;remote, ce-&gt;remote_po=
rt, 0, c-&gt;sig, ce-&gt;af, &amp;ai) !=3D 0</span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-                || !ai))</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-        {</span><br><span style=3D"color: hsl(0, =
100%, 40%);">-            msg(D_LOW, &quot;server-probe: %s:%s: could not r=
esolve&quot;, ce-&gt;remote, ce-&gt;remote_port);</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-            continue;</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-        }</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-        /* the first address, as getaddrinfo() ordered them=
 */</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        if (ai-&gt=
;ai_family =3D=3D AF_INET || ai-&gt;ai_family =3D=3D AF_INET6)</span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">-        {</span><br><span style=3D=
"color: hsl(0, 100%, 40%);">-            probe_of[i] =3D probe_add(&amp;run=
, ai-&gt;ai_addr, (socklen_t)ai-&gt;ai_addrlen);</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-            need_af[probe_af_index(ai-&gt;ai_fam=
ily)] |=3D probe_of[i] !=3D NULL;</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-            beyond +=3D probe_of[i] =3D=3D NULL;</span><br><spa=
n style=3D"color: hsl(0, 100%, 40%);">-        }</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-        if (!cached)</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-        {</span><br><span style=3D"color: hsl(0, =
100%, 40%);">-            freeaddrinfo(ai);</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+            probe_of[i] =3D probe_resolve_remote(c,=
 l-&gt;array[i], &amp;run);</span><br><span>         }</span><br><span>    =
 }</span><br><span> </span><br><span>@@ -546,13 +679,15 @@</span><br><span>=
 </span><br><span>     if (c-&gt;sig-&gt;signal_received)</span><br><span> =
    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        probe_=
sockets_close(&amp;run);</span><br><span>         gc_free(&amp;gc);</span><=
br><span>         return; /* probe again after the restart */</span><br><sp=
an>     }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    if (prob=
e_sockets_open(&amp;run, need_af, &amp;c-&gt;options) =3D=3D 0)</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    if (probe_sockets_open(&amp=
;run, &amp;c-&gt;options) =3D=3D 0)</span><br><span>     {</span><br><span>=
         l-&gt;probed =3D true;</span><br><span>         msg(M_INFO, &quot;=
server-probe: nothing to probe; using configured order&quot;);</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+        probe_sockets_close(&amp=
;run);</span><br><span>         gc_free(&amp;gc);</span><br><span>         =
return;</span><br><span>     }</span><br><span>@@ -572,44 +707,10 @@</span>=
<br><span>     }</span><br><span>     l-&gt;probed =3D true;</span><br><spa=
n> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-    /* Credit each=
 entry with its probe&#39;s outcome and log it, while results[i]</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-     * still maps to array[i]=2E=
 */</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    int probed =3D=
 0, responded =3D 0, unprobed =3D 0;</span><br><span style=3D"color: hsl(0,=
 100%, 40%);">-    for (int i =3D 0; i &lt; l-&gt;len; i++)</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-    {</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-        const struct connection_entry *ce =3D l-&gt;a=
rray[i];</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        const=
 struct probe *p =3D probe_of[i];</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-        if (!p)</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-        {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-      =
      continue;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-      =
  }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        if (!p-&gt=
;sent)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        {</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-            unprobed++;</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-            continue;</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-        }</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-        probed++;</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-        if (p-&gt;answered)</span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-        {</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-            results[i]=2Eresponded =3D true;</s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">-            results[i]=
=2Ereply =3D p-&gt;reply;</span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-            responded++;</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-            msg(D_LOW, &quot;server-probe: %s:%s answered (priority =
%d, weight %d)&quot;, ce-&gt;remote,</span><br><span style=3D"color: hsl(0,=
 100%, 40%);">-                ce-&gt;remote_port, p-&gt;reply=2Epriority, =
p-&gt;reply=2Eweight);</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-        }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        els=
e</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        {</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-            msg(D_LOW, &quot;ser=
ver-probe: %s:%s did not answer&quot;, ce-&gt;remote, ce-&gt;remote_port);<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-        }</span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">-    }</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-    if (unprobed || beyond)</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-    {</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-        msg(D_LOW, &quot;server-probe: %d remote(s) not pro=
bed (no usable socket, or beyond %d probes)&quot;,</span><br><span style=3D=
"color: hsl(0, 100%, 40%);">-            unprobed + beyond, PROBE_WAVE_MAX)=
;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    }</span><br><spa=
n style=3D"color: hsl(0, 100%, 40%);">-</span><br><span>     /* Rank best-f=
irst and reorder the connection list accordingly=2E Without a</span><br><sp=
an>      * round-trip time every responder is a candidate, so the margin is=
 moot=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    int =
probed;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    const in=
t responded =3D probe_collect_results(l, &amp;run, probe_of, results, &amp;=
probed);</span><br><span>     probe_rank_results(results, l-&gt;len, -1, ge=
t_random);</span><br><span>     probe_apply_order(l, results, &amp;gc);</sp=
an><br><span> </span><br><span>diff --git a/src/openvpn/socket=2Ec b/src/op=
envpn/socket=2Ec</span><br><span>index 9d07e3e=2E=2Ed5b8be6 100644</span><b=
r><span>--- a/src/openvpn/socket=2Ec</span><br><span>+++ b/src/openvpn/sock=
et=2Ec</span><br><span>@@ -1013,14 +1013,29 @@</span><br><span> }</span><br=
><span> </span><br><span> void</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+link_socket_local_endpoint(const struct options *o, const struct=
 connection_entry *ce,</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+                           int sock_index, const char **host, const char=
 **port)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    *host =3D ce-&gt;local_li=
st-&gt;array[sock_index]-&gt;local;</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    *port =3D ce-&gt;local_list-&gt;array[sock_index]-&gt;p=
ort;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    /* If --lport is specified in =
a client connection block,</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+     * it takes precedence over the global setting=2E */</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    if (o-&gt;mode =3D=3D MODE_=
POINT_TO_POINT &amp;&amp; ce-&gt;local_port_defined)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+        *port =3D ce-&gt;local_port;</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+void</span><br=
><span> link_socket_init_phase1(struct context *c, int sock_index, int mode=
)</span><br><span> {</span><br><span>     struct link_socket *sock =3D c-&g=
t;c2=2Elink_sockets[sock_index];</span><br><span>     struct options *o =3D=
 &amp;c-&gt;options;</span><br><span>     ASSERT(sock);</span><br><span> </=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-    const char *host =
=3D o-&gt;ce=2Elocal_list-&gt;array[sock_index]-&gt;local;</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-    const char *port =3D o-&gt;ce=2Elo=
cal_list-&gt;array[sock_index]-&gt;port;</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    const char *host, *port;</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    link_socket_local_endpoint(o, &amp;o-&gt;=
ce, sock_index, &amp;host, &amp;port);</span><br><span>     int proto =3D o=
-&gt;ce=2Elocal_list-&gt;array[sock_index]-&gt;proto;</span><br><span>     =
const char *remote_host =3D o-&gt;ce=2Eremote;</span><br><span>     const c=
har *remote_port =3D o-&gt;ce=2Eremote_port;</span><br><span>@@ -1030,13 +1=
045,6 @@</span><br><span>         proto =3D o-&gt;ce=2Eproto;</span><br><sp=
an>     }</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-    /* If --lport is specified in a client connection block,</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-     * it takes precedence ove=
r the global setting=2E */</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-    if (o-&gt;mode =3D=3D MODE_POINT_TO_POINT &amp;&amp; o-&gt;ce=2Elo=
cal_port_defined)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    =
{</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        port =3D o-&=
gt;ce=2Elocal_port;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-  =
  }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span> =
    if (c-&gt;mode =3D=3D CM_CHILD_TCP || c-&gt;mode =3D=3D CM_CHILD_UDP)</=
span><br><span>     {</span><br><span>         struct link_socket *tmp_sock=
 =3D NULL;</span><br><span>diff --git a/src/openvpn/socket=2Eh b/src/openvp=
n/socket=2Eh</span><br><span>index 75f8191=2E=2E678af79 100644</span><br><s=
pan>--- a/src/openvpn/socket=2Eh</span><br><span>+++ b/src/openvpn/socket=
=2Eh</span><br><span>@@ -360,6 +360,16 @@</span><br><span>                 =
    volatile int *signal_received);</span><br><span> </span><br><span> </sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+struct options;</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+struct connection_entry;</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+/**</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+ * The local address and port that socket sock_index of a=
 connection to ce</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *=
 binds to, if ce-&gt;bind_local is set=2E</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+ */</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+void link_socket_local_endpoint(const struct options *o, const struct=
 connection_entry *ce,</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+                                int sock_index, const char **host, const=
 char **port);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</spa=
n><br><span> /*</span><br><span>  * Initialize link_socket object=2E</span>=
<br><span>  */</span><br></pre><p>To view, visit <a href=3D"https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2420?usp=3Demail">change 2420</a>=2E To unsubs=
cribe, or for help writing mail filters, visit <a href=3D"https://gerrit=2E=
openvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemt=
ype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action"=
 itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D=
"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2420?usp=3Demail"/><meta itempr=
op=3D"name" content=3D"View Change"/></div></div>

<div style=3D"display:no=
ne"> Gerrit-MessageType: merged </div>
<div style=3D"display:none"> Gerrit-=
Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master =
</div>
<div style=3D"display:none"> Gerrit-Change-Id: I4dded6a840882d7753d7=
1abb399e7ee4b69a959c </div>
<div style=3D"display:none"> Gerrit-Change-Numb=
er: 2420 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 10 </div>
<di=
v style=3D"display:none"> Gerrit-Owner: Lev Stipakov &lt;lstipakov@gmail=2E=
com&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &=
lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerri=
t-Reviewer: Steffan Karger &lt;steffan@karger=2Eme&gt; </div>
<div style=3D=
"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourcefo=
rge=2Enet&gt; </div>

</body></html>
--/8EoFThEpy8=--


--===============9145223826684291853==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============9145223826684291853==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============9145223826684291853==--

