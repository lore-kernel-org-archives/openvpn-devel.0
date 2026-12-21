Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA6F1606A682
	for <openvpn-devel@archiver.kernel.org>; Mon, 21 Dec 2026 19:39:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=hsFVagNA;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=GaGloffP;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=cUbxGIuk;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=NL+pSxHL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=w4rvr2Xqi55MtWhtQ2LkZKaNd5r5br/t18ZSDHp3K6k=; b=hsFVagNA4xtOQxT5BwBBDocWd+
	a5v9yEn39fQ3RN4D3IYjDwqPOhCRQOXE4jcjhRp+IS0Pufq3T/Rt73povaggyGShhLSUEDb8RBfN4
	zklldKTjSOaauC32z0fYlDP0G4rotFt8L645uEpp4QKf9ep/X++8s5RUPEqPGcrxP6gQ=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xfjEg-000000005xu-0nUx;
	Mon, 21 Dec 2026 19:39:54 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xfjEf-000000005xm-0sLr
 for openvpn-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 19:39:53 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=iJAFjFmoxmUEFk6mVue6SGJy9d471ibd4ZZAREYaoIU=; b=GaGloffPYOBzBEo742qYLZjLqI
 /qc52zDFRJpESBkDs8Dy6m1Ych3iY9ij57IQJne83A7KGGYoIV2QAfivJ5XndX/vRQBZLSUzRTx2+
 uWnQZbI99DxFYlDNytvuTgLcyF+fnCL0dRUSvGSzOdYVb+OGXoJPVzJnXl1AqgU+pygA=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=iJAFjFmoxmUEFk6mVue6SGJy9d471ibd4ZZAREYaoIU=; b=cUbxGIukVSjM5nybwhfDf7zRsP
 zddz+y+SlyTsrciPFhapSMCvjBBDpe8UlJ2L9wlGvASl06gVUwdsO29E2deoaB4RFs+2Uf1Z1PuD/
 wceOvoSb0w9uN0XgkbSQBM5xFf9bHr4YR9aC5Vng5NtvlLU5BWbczcHMgSk2KfQczffY=;
Received: from mail-wm1-f49.google.com ([209.85.128.49])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xfjEX-0000000056g-0VHJ for openvpn-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 19:39:53 +0000
Received: by mail-wm1-f49.google.com with SMTP id
 5b1f17b1804b1-4bd97590eb2so786635e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 21 Dec 2026 11:39:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797881978; x=1798486778; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=iJAFjFmoxmUEFk6mVue6SGJy9d471ibd4ZZAREYaoIU=;
 b=NL+pSxHLWDl9nRTuEFCSrioZ0De/fsoi8VTNY4Bd7nqRC03ONBzJBvHTgThRjZieMv
 Vu6yeQzP3eWuh/TSylxDunKjqOvaSP2S7+kaTzg2/V6l1ownviyMgzsTkoIEl1G/cjYh
 0E182RH2hu0PTewElASwwXHajNkpwQTSgoN1zszGyhODx/kmJ1upD8/ANk5gmN1Qa15V
 +ySGNpRcakZANGUZlxFP5W7XF94lC3x2ftwiASTAvP0miVi4VoQlJ1kUMot+2brejE6W
 HJwdtjZgcWIOKH1dcT3RM0nzOfpf7yDgJHopfZ9q7MvZ2G9vkWBNmY37CvoR5ts1lNRd
 4djQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797881978; x=1798486778;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=iJAFjFmoxmUEFk6mVue6SGJy9d471ibd4ZZAREYaoIU=;
 b=p2EHArwgtrnLVz+xAr1KXMoUeAiwtp8z5XOG3UkWOQb/iMgQKoLvAs8645AJCLDavF
 AxLOvHD48IuLX8KZ9WzkAYe9B4xkJQI4RgjyA2vdI4lr9Ck7tyd+345RGR2MRKAb9dTr
 cOgW+eo6LBK5g7VTUcjnBXYGVP8tR4/f5fNp6PkGOrYqdPz2NKLYbxB/h5kkUgrJFVIm
 +2RSD8vDqD+MzCO+KqKoyw2rYKFLyhEpy9ac20DzZYsHaspO17Vuio15XZPDighIDXZZ
 dW/7i6QWi/BOrIK7viOxf/RZX9lcOkNNv94jTdYJtSobMI5RdVbYnb46EUA17P8FnP2U
 t/9Q==
X-Gm-Message-State: AB4q+uGJO9al2xvZglLDwAaBgj6NsMdfW4t0wRnEiIabIjziuUSR+wwf
 p5ZUpFWn1wjiMi+ZsDI9o305iQtxYCWWVPhUq/gfvqTniKOjRoZWjCOj7o9gCGH7HOojQQZMF3A
 9Sb6EooYjrJ9DfhHXQ6pe2eqh/GcCETlkMi3Y2+3+QgVQhtwBLDsl8QSA4rPHObeLuMiT
X-Gm-Gg: AZFdTZd7SDq8KDdtP9xlk8uOYrkuwSDYRTlOC2fy/COgS/ZiwjXerP/V1JOZZZNgmOp
 +S20zW1kS/E6PnZ2lQT6OKCgb6+/IBIgZuqb+7nzY5wvODFa6Gj5ypOz7uXB+4touJ3IL6J7w3p
 xXcEXB7hCPGpdDdL7jr7HllswCOqAxpVVbmuLtBkPcRAG764hg6aiBJ/E72qMSYoOTvmYZ5++eO
 eu6MtMvwCho/JFLx1k8jn/CjOb6WYh0TQm7oARZ5nacILY6rIyy+siManTAw/FJi4f8OQkY18P6
 Dy7bPoZm+9S5pj4LaIuDoVaJGWOTku3Nw9zIdga03rKYuro+AbATeHK/1ogLaR4xYnvQLDbmSSt
 AKF88t9kEWQfQ1axYLTzhQz1F+W11I4AxDiKtNRJ2PQKNDCnttvDtsTYyOl87xjRxcwIM+1q59v
 REeEBaNf98Su66H1ecAiUEQ375REgvifhtEdG54xYV+ZnmBYU8bBQCEQ1jn2zq4SUjHASGuuDD+
 2mLXrRpcwPA8ihi4XWbp5gEQudpferhlPaQssvKpkIbuDn1N517VsFktRG/egMMhHkQuZ91aJ9l
 DDuOMZdbsdLFeEnbQFwzu56SljaXkvJl8Bk4tU0vXvHEBGpsSCM0MSIMAU8arsOu1txQyISOPwE
 gRfl4z49UJ2mbzI4GQBRV5nIF2DUSITkYT8SSaHw4e0rRqtxyjiGWauMLfgUuLDekpdrG8ZDqSH
 fqRVBev0pA9OA8pJJGrPNJtBLlc3Ie5tV4Y23AJw==
X-Received: by 2002:a05:600c:871a:b0:4a3:59c9:a756 with SMTP id
 5b1f17b1804b1-4bdb256b385mr131542985e9.6.1797881978060; 
 Mon, 21 Dec 2026 11:39:38 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb95c42e5sm123413955e9.10.2026.12.21.11.39.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 11:39:37 -0800 (PST)
X-Google-Original-From: "Lev Stipakov (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 21 Dec 2026 19:39:35 +0000
To: Steffan Karger <steffan@karger.me>, Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 5
X-Gerrit-Change-Id: I4dded6a840882d7753d71abb399e7ee4b69a959c
X-Gerrit-Change-Number: 2420
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2420?usp=email>
X-Gerrit-Commit: 577f4781da3e22bb39a475a38f9406f298de4618
In-Reply-To: <gerrit.1796998439000.I4dded6a840882d7753d71abb399e7ee4b69a959c@gerrit.openvpn.net>
References: <gerrit.1796998439000.I4dded6a840882d7753d71abb399e7ee4b69a959c@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2OTk4NDM5MDAwLkk0ZGRlZDZhODQwODgyZDc3NTNkNzFhYmIzOTllN2VlNGI2OWE5NTljQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <dd52248637442c563419dd75290b0dd7ac1dcb82-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xfjEX-0000000056g-0VHJ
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
Content-Type: multipart/mixed; boundary="===============3681295864738909363=="
X-Spam-Status: No, score=-14.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,
	SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3681295864738909363==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="7nnmvNe1B5I="; charset=UTF-8

--7nnmvNe1B5I=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Steffan Karger=2E

Hell=
o Arne Schwabe, Steffan Karger, 

I'd like you to reexamine a change=2E Ple=
ase visit

    https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2420?usp=3Demail
=

to look at the new patch set (#5)=2E


Change subject: probe: Bind probe s=
ockets like the connection socket
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E

probe: Bind probe sockets like the connection socket=


A remote whose connection binds locally (--local, --lport, --bind, or
the=
 default without --client/--pull/--nobind) disabled probing for the
whole l=
ist, since the probe would leave from a different source=2E

Bind each prob=
e socket to the address and port the connection socket
will use, so the pro=
be passes the same firewall and NAT=2E There is one
probe socket per addres=
s family and local binding, and a reply only
counts on the socket its probe=
 left from=2E IPv6 ones are IPv6-only, so
they can share a port with an IPv=
4 one=2E If a bind fails, those remotes
are not probed; the rest are=2E All=
 are closed before the connection
socket binds=2E

link_socket_local_endpoi=
nt() takes the local address and port, with
--lport in a connection block t=
aking precedence over the global one,
out of link_socket_init_phase1(), so =
the probes use the same rule=2E

A reply that arrives after the probe socke=
t closed reaches the
connection socket bound to the same port, usually from=
 another server
than the one being connected to=2E With --server-probe it i=
s dropped
quietly before the source address check, until replies are used t=
o
continue the handshake=2E

Change-Id: I4dded6a840882d7753d71abb399e7ee4b6=
9a959c
Signed-off-by: Lev Stipakov <lev@openvpn=2Enet>
---
M doc/man-sectio=
ns/client-options=2Erst
M src/openvpn/forward=2Ec
M src/openvpn/probe_clien=
t=2Ec
M src/openvpn/socket=2Ec
M src/openvpn/socket=2Eh
5 files changed, 30=
1 insertions(+), 165 deletions(-)


  git pull ssh://gerrit=2Eopenvpn=2Enet=
:29418/openvpn refs/changes/20/2420/5

diff --git a/doc/man-sections/client=
-options=2Erst b/doc/man-sections/client-options=2Erst
index 4960308=2E=2Ed=
d4b283 100644
--- a/doc/man-sections/client-options=2Erst
+++ b/doc/man-sec=
tions/client-options=2Erst
@@ -614,14 +614,16 @@
   their configured order=
=2E A reply counts only if it comes from the address
   and port the probe =
went to=2E
 
+  If the connection to a remote binds locally (``--local``, `=
`--lport``,
+  ``--bind``, or the default without ``--client``, ``--pull`` =
or
+  ``--nobind``), its probe is sent from the same address and port=2E
+
=
   No remote is probed if any UDP remote uses control-channel wrapping
   (=
``--tls-auth``, ``--tls-crypt`` or ``--tls-crypt-v2``), which the probe
-  =
does not support yet, or binds a local address (``--local``,
-  ``--lport``=
, ``--bind``, or by default without ``--client``, ``--pull``
-  or ``--nobi=
nd``), nor with ``--ip-remote-hint`` or
+  does not support yet, nor with `=
`--ip-remote-hint`` or
   ``--remote-random-hostname``=2E
 
-  At most 32 a=
ddresses are probed; further remotes are not=2E The probes go
+  At most 32=
 probes are sent; further remotes are not probed=2E The probes go
   out 5 =
ms apart=2E Replies are collected until 50 ms after the first reply,
   or =
after the final probe if that was sent later, so probing usually
   delays =
the first connection attempt by the time needed to resolve each
diff --git =
a/src/openvpn/forward=2Ec b/src/openvpn/forward=2Ec
index fb2402b=2E=2E4b8f=
2c9 100644
--- a/src/openvpn/forward=2Ec
+++ b/src/openvpn/forward=2Ec
@@ -=
1054,6 +1054,18 @@
     msg(D_LINK_RW, "%s READ [%d] from %s: %s", proto2as=
cii(lsi->proto, lsi->af, true),
         BLEN(&c->c2=2Ebuf), print_link_soc=
ket_actual(&c->c2=2Efrom, &gc), PROTO_DUMP(&c->c2=2Ebuf, &gc));
 
+    /* W=
ith --server-probe, a probe reply can come in after the probe socket
+     =
* closed, on a connection socket bound to the same port=2E Drop it before
+=
     * the source address check, as it usually comes from another server th=
an
+     * the one we connect to=2E */
+    if (c->c2=2Ebuf=2Elen > 0 && c-=
>options=2Eserver_probe && proto_is_udp(lsi->proto)
+        && (*BPTR(&c->=
c2=2Ebuf) >> P_OPCODE_SHIFT) =3D=3D P_CONTROL_V2)
+    {
+        msg(D_LOW=
, "server-probe: dropping a late probe reply from %s",
+            print_l=
ink_socket_actual(&c->c2=2Efrom, &gc));
+        c->c2=2Ebuf=2Elen =3D 0;
+=
    }
+
     /*
      * Good, non-zero length packet received=2E
      * Co=
mmence multi-stage processing of packet,
diff --git a/src/openvpn/probe_cli=
ent=2Ec b/src/openvpn/probe_client=2Ec
index f65a9f7=2E=2E76bbe83 100644
--=
- a/src/openvpn/probe_client=2Ec
+++ b/src/openvpn/probe_client=2Ec
@@ -63,=
20 +63,30 @@
  * their configured order behind the ones that answered=2E */=

 #define PROBE_WAVE_MAX 32
 
-/* One probe socket per address family in us=
e=2E */
-#define PROBE_AF_V4    0
-#define PROBE_AF_V6    1
-#define PROBE_=
AF_COUNT 2
-
 /* [opcode | key_id] [client session id] [probe request TLV] =
*/
 #define PROBE_PACKET_LEN (1 + SID_SIZE + CTRL_MSG_TLV_HEADER_LEN + PROB=
E_REQUEST_LEN)
 
-/* One probe, to an address and port=2E Connection entrie=
s that resolve to the
- * same address and port share it=2E */
+/* A probe =
socket, bound like the connection socket of its remotes=2E One per
+ * addr=
ess family and local binding in use=2E */
+struct probe_socket
+{
+    sock=
et_descriptor_t sd; /* SOCKET_UNDEFINED until opened, or if that failed */
=
+    int af;
+    bool bind;              /* the connection socket binds lo=
cally */
+    const char *local_host; /* --local, or NULL for any address *=
/
+    const char *local_port;
+    struct addrinfo *bind_addr;
+    bool b=
ind_addr_cached; /* owned by the DNS cache, not to be freed */
+    bool us=
ed;             /* has a probe; else all its remotes are beyond the wave */=

+};
+
+/* One probe, to an address and port from one probe socket=2E Conne=
ction entries
+ * that resolve to the same address and port, bound alike, s=
hare it=2E */
 struct probe
 {
     struct openvpn_sockaddr dest;
     sock=
len_t destlen;
+    struct probe_socket *sock; /* the socket it leaves from=
 */
     bool sent;
     bool answered;
     uint64_t request_id; /* random=
, so a reply cannot be forged without having
@@ -86,10 +96,12 @@
 
 struct =
probe_run
 {
-    socket_descriptor_t sd[PROBE_AF_COUNT]; /* SOCKET_UNDEFIN=
ED if that AF is unavailable */
+    struct probe_socket *socks;
+    int n=
_socks;
     struct probe *probes;
     int n_probes;
     int pending; /* =
probes sent and not answered yet */
+    int beyond;  /* entries not probed=
, as the wave was full */
     struct session_id client_sid;
     struct pr=
obe_request req;
     uint8_t packet[PROBE_PACKET_LEN];
@@ -146,14 +158,6 @=
@
     return (a->tv_sec !=3D b->tv_sec) ? (a->tv_sec < b->tv_sec) : (a->tv=
_usec < b->tv_usec);
 }
 
-/* af is an int so callers can pass addrinfo::ai=
_family without a narrowing
- * conversion=2E */
-static int
-probe_af_inde=
x(int af)
-{
-    return (af =3D=3D AF_INET6) ? PROBE_AF_V6 : PROBE_AF_V4;
=
-}
-
 /* Can this entry be probed? Only a direct UDP remote can answer=2E C=
E_DISABLED
  * entries are skipped by next_connection_entry(), so probing t=
hem would rank a
  * remote we are never going to use=2E */
@@ -172,10 +176=
,10 @@
 static bool
 probe_send(struct probe_run *run, struct probe *p)
 {
=
-    const socket_descriptor_t sd =3D run->sd[probe_af_index(p->dest=2Eaddr=
=2Esa=2Esa_family)];
+    const socket_descriptor_t sd =3D p->sock->sd;
   =
  if (sd =3D=3D SOCKET_UNDEFINED)
     {
-        return false; /* family n=
ot probed, see probe_sockets_open() */
+        return false; /* see probe_=
sockets_open() */
     }
 
     struct buffer probe;
@@ -207,56 +211,100 @@=

     return true;
 }
 
-/* Return the probe to addr, adding one if there i=
s none yet, or NULL if the
- * wave is full=2E */
+/* Return the probe to a=
ddr from socket sock, adding one if there is none yet,
+ * or NULL if the w=
ave is full=2E */
 static struct probe *
-probe_add(struct probe_run *run, =
const struct sockaddr *addr, socklen_t addrlen)
+probe_add(struct probe_run=
 *run, const struct sockaddr *addr, socklen_t addrlen,
+          struct pr=
obe_socket *sock)
 {
     struct openvpn_sockaddr dest;
     CLEAR(dest);
 =
    memcpy(&dest, addr, (size_t)addrlen);
     for (int k =3D 0; k < run->n=
_probes; k++)
     {
-        if (addr_port_match(&run->probes[k]=2Edest, &=
dest))
+        if (run->probes[k]=2Esock =3D=3D sock && addr_port_match(&r=
un->probes[k]=2Edest, &dest))
         {
             return &run->probes[k=
];
         }
     }
     if (run->n_probes =3D=3D PROBE_WAVE_MAX)
     {
+=
        run->beyond++;
         return NULL;
     }
     struct probe *p =
=3D &run->probes[run->n_probes++];
-    *p =3D (struct probe){ =2Edest =3D =
dest, =2Edestlen =3D addrlen };
+    *p =3D (struct probe){ =2Edest =3D des=
t, =2Edestlen =3D addrlen, =2Esock =3D sock };
+    sock->used =3D true;
  =
   return p;
 }
 
-/* Open a probe socket for each address family in use, w=
ith the socket options
- * of the connection socket=2E Returns the number o=
f sockets opened=2E */
-static int
-probe_sockets_open(struct probe_run *ru=
n, const bool need[PROBE_AF_COUNT], const struct options *o)
+/* Return the=
 probe socket for family af, bound to local_host and local_port if
+ * bind=
, adding one if there is none yet=2E Takes over bind_addr=2E */
+static str=
uct probe_socket *
+probe_socket_for(struct probe_run *run, int af, bool bi=
nd, const char *local_host,
+                 const char *local_port, struc=
t addrinfo *bind_addr, bool bind_addr_cached)
 {
-    static const int fami=
lies[PROBE_AF_COUNT] =3D { AF_INET, AF_INET6 };
+    for (int i =3D 0; i < =
run->n_socks; i++)
+    {
+        struct probe_socket *ps =3D &run->socks[=
i];
+        if (ps->af =3D=3D af && ps->bind =3D=3D bind
+            && (=
ps->local_host =3D=3D local_host || string_defined_equal(ps->local_host, lo=
cal_host))
+            && (ps->local_port =3D=3D local_port || string_defi=
ned_equal(ps->local_port, local_port)))
+        {
+            if (bind_ad=
dr && !bind_addr_cached)
+            {
+                freeaddrinfo(bind_=
addr);
+            }
+            return ps;
+        }
+    }
+    struct=
 probe_socket *ps =3D &run->socks[run->n_socks++];
+    *ps =3D (struct pro=
be_socket){ =2Esd =3D SOCKET_UNDEFINED,
+                                 =
=2Eaf =3D af,
+                                 =2Ebind =3D bind,
+        =
                         =2Elocal_host =3D local_host,
+                   =
              =2Elocal_port =3D local_port,
+                              =
   =2Ebind_addr =3D bind_addr,
+                                 =2Ebind_ad=
dr_cached =3D bind_addr_cached };
+    return ps;
+}
+
+/* Open the probe s=
ockets that have a probe, with the connection socket's
+ * options=2E IPv6 =
ones are IPv6-only, so they can share a port with an IPv4 one=2E
+ * Return=
s the number opened=2E */
+static int
+probe_sockets_open(struct probe_run =
*run, const struct options *o)
+{
     const struct socket_buffer_size sbs =
=3D { =2Ercvbuf =3D o->rcvbuf, =2Esndbuf =3D o->sndbuf };
     int opened =
=3D 0;
 
-    for (int i =3D 0; i < PROBE_AF_COUNT; i++)
+    for (int i =
=3D 0; i < run->n_socks; i++)
     {
-        if (!need[i])
+        struct=
 probe_socket *ps =3D &run->socks[i];
+        if (!ps->used)
         {
  =
           continue;
         }
-        run->sd[i] =3D create_socket_udp_c=
onfigured((sa_family_t)families[i], o->sockflags, &sbs,
-                  =
                                o->mark, o->bind_dev, NULL, false, true);
-=
        if (run->sd[i] =3D=3D SOCKET_UNDEFINED)
+
+        ps->sd =3D creat=
e_socket_udp_configured((sa_family_t)ps->af, o->sockflags, &sbs, o->mark,
+=
                                              o->bind_dev, ps->bind_addr, p=
s->af =3D=3D AF_INET6, true);
+        if (ps->sd =3D=3D SOCKET_UNDEFINED)
=
         {
-            msg(D_LOW, "server-probe: no usable %s socket, not =
probing %s remotes",
-                addr_family_name(families[i]), addr_f=
amily_name(families[i]));
+            if (ps->bind)
+            {
+      =
          msg(D_LOW, "server-probe: no usable %s socket bound to %s:%s, not=
 probing its remotes",
+                    addr_family_name(ps->af), np(ps=
->local_host), np(ps->local_port));
+            }
+            else
+     =
       {
+                msg(D_LOW, "server-probe: no usable %s socket, no=
t probing its remotes",
+                    addr_family_name(ps->af));
+  =
          }
             continue;
         }
         /* select() can repo=
rt a datagram that is then dropped, e=2Eg=2E for a bad
          * checksum=
, so a blocking recvfrom() could wait past the deadline=2E */
-        set_=
nonblock(run->sd[i]);
+        set_nonblock(ps->sd);
 #ifdef TARGET_ANDROID=

         /* Keep the probes out of the tunnel=2E Done before the wave is t=
imed,
          * as the call waits for the GUI=2E A local peer is not prot=
ected, so
@@ -264,9 +312,9 @@
         for (int k =3D 0; k < run->n_probes;=
 k++)
         {
             const struct sockaddr *sa =3D &run->probes[k]=
=2Edest=2Eaddr=2Esa;
-            if (probe_af_index(sa->sa_family) =3D=3D =
i && !addr_local(sa))
+            if (run->probes[k]=2Esock =3D=3D ps && !=
addr_local(sa))
             {
-                protect_fd_nonlocal(run->sd=
[i], sa);
+                protect_fd_nonlocal(ps->sd, sa);
               =
  break;
             }
         }
@@ -279,20 +327,27 @@
 static void
 prob=
e_sockets_close(struct probe_run *run)
 {
-    for (int i =3D 0; i < PROBE_=
AF_COUNT; i++)
+    for (int i =3D 0; i < run->n_socks; i++)
     {
-      =
  if (run->sd[i] !=3D SOCKET_UNDEFINED)
+        struct probe_socket *ps =
=3D &run->socks[i];
+        if (ps->sd !=3D SOCKET_UNDEFINED)
         {
-=
            openvpn_close_socket(run->sd[i]);
-            run->sd[i] =3D S=
OCKET_UNDEFINED;
+            openvpn_close_socket(ps->sd);
+            ps=
->sd =3D SOCKET_UNDEFINED;
         }
+        if (ps->bind_addr && !ps->bi=
nd_addr_cached)
+        {
+            freeaddrinfo(ps->bind_addr);
+     =
   }
+        ps->bind_addr =3D NULL;
     }
 }
 
-/* Record a received dat=
agram if it answers one of our probes, from the address
- * and port that p=
robe went to=2E */
+/* Record a datagram received on socket sock if it answ=
ers one of our probes
+ * from that socket, from the address and port that =
probe went to=2E */
 static void
-probe_handle_reply(struct probe_run *run,=
 const uint8_t *data, int len,
+probe_handle_reply(struct probe_run *run, c=
onst struct probe_socket *sock, const uint8_t *data,
+                   in=
t len,
                    const struct openvpn_sockaddr *from)
 {
     str=
uct buffer buf;
@@ -306,7 +361,8 @@
     for (int k =3D 0; k < run->n_probe=
s; k++)
     {
         struct probe *p =3D &run->probes[k];
-        if (p=
->sent && !p->answered && probe_reply_answers(&reply, from, p->request_id, =
&p->dest))
+        if (p->sent && !p->answered && p->sock =3D=3D sock
+   =
         && probe_reply_answers(&reply, from, p->request_id, &p->dest))
   =
      {
             p->answered =3D true;
             p->reply =3D reply;=

@@ -340,14 +396,15 @@
         fd_set readfds;
         FD_ZERO(&readfds);=

         socket_descriptor_t maxsd =3D 0;
-        for (int i =3D 0; i < P=
ROBE_AF_COUNT; i++)
+        for (int i =3D 0; i < run->n_socks; i++)
     =
    {
-            if (run->sd[i] !=3D SOCKET_UNDEFINED)
+            const=
 socket_descriptor_t sd =3D run->socks[i]=2Esd;
+            if (sd !=3D SO=
CKET_UNDEFINED)
             {
-                openvpn_fd_set(run->sd[i], =
&readfds);
-                if (run->sd[i] > maxsd)
+                openvp=
n_fd_set(sd, &readfds);
+                if (sd > maxsd)
                 {=

-                    maxsd =3D run->sd[i];
+                    maxsd =3D =
sd;
                 }
             }
         }
@@ -361,9 +418,10 @@
     =
        return; /* deadline reached, or error */
         }
 
-        for =
(int i =3D 0; i < PROBE_AF_COUNT; i++)
+        for (int i =3D 0; i < run->=
n_socks; i++)
         {
-            if (run->sd[i] =3D=3D SOCKET_UNDEFINE=
D || !openvpn_fd_isset(run->sd[i], &readfds))
+            const socket_des=
criptor_t sd =3D run->socks[i]=2Esd;
+            if (sd =3D=3D SOCKET_UNDE=
FINED || !openvpn_fd_isset(sd, &readfds))
             {
                 c=
ontinue;
             }
@@ -374,11 +432,11 @@
             struct openvpn_s=
ockaddr from;
             CLEAR(from);
             socklen_t fromlen =3D =
sizeof(from);
-            int len =3D (int)recvfrom(run->sd[i], (char *)da=
ta, (int)sizeof(data), 0,
+            int len =3D (int)recvfrom(sd, (char =
*)data, (int)sizeof(data), 0,
                                     (struct =
sockaddr *)&from, &fromlen);
             if (len > 0 && len <=3D TLS_CHANN=
EL_BUF_SIZE)
             {
-                probe_handle_reply(run, data, =
len, &from);
+                probe_handle_reply(run, &run->socks[i], data,=
 len, &from);
             }
         }
     }
@@ -446,6 +504,137 @@
     m=
emcpy(l->array, reordered, sizeof(*l->array) * (size_t)l->len);
 }
 
+/* Is=
 any probed remote wrapped? The probes are not wrapped yet, and must not
+ =
* go out in plaintext where the connection is wrapped=2E */
+static bool
+p=
robe_any_wrapped(const struct connection_list *l)
+{
+    for (int i =3D 0;=
 i < l->len; i++)
+    {
+        const struct connection_entry *ce =3D l->=
array[i];
+        if (probe_eligible(ce) && (ce->tls_auth_file || ce->tls_=
crypt_file || ce->tls_crypt_v2_file))
+        {
+            msg(M_INFO, "=
server-probe: %s:%s uses --tls-auth, --tls-crypt or --tls-crypt-v2;"
+     =
                   " not probing, using configured order",
+               =
 ce->remote, ce->remote_port);
+            return true;
+        }
+    }
=
+    return false;
+}
+
+/* Resolve ce, and where it binds locally its loca=
l address, and add its probe=2E
+ * Returns the probe, or NULL if ce is not=
 probed=2E ce->af honours a
+ * udp4/udp6 remote, as the connection does=2E=
 With --preresolve the addresses
+ * are already in the cache=2E */
+static=
 struct probe *
+probe_resolve_remote(struct context *c, const struct conne=
ction_entry *ce, struct probe_run *run)
+{
+    const unsigned int flags =
=3D GETADDR_RESOLVE | GETADDR_TRY_ONCE | GETADDR_DATAGRAM;
+    int af =3D =
ce->af;
+
+    /* Bind as the connection socket will, so the probe passes t=
he same
+     * firewall and NAT=2E A --local address also sets the remote'=
s family=2E */
+    const char *local_host =3D NULL, *local_port =3D NULL;
=
+    struct addrinfo *bind_addr =3D NULL;
+    bool bind_cached =3D false;
=
+    if (ce->bind_local)
+    {
+        /* with several --local, bind like=
 the first */
+        link_socket_local_endpoint(&c->options, ce, 0, &loca=
l_host, &local_port);
+        const unsigned int bflags =3D flags | GETADD=
R_PASSIVE;
+        bind_cached =3D
+            get_cached_dns_entry(c->c1=
=2Edns_cache, local_host, local_port, af, bflags, &bind_addr) =3D=3D 0;
+  =
      if (!bind_cached
+            && openvpn_getaddrinfo(bflags, local_ho=
st, local_port, 0, c->sig, af, &bind_addr) !=3D 0)
+        {
+            =
msg(D_LOW, "server-probe: %s:%s: could not resolve local address %s:%s", ce=
->remote,
+                ce->remote_port, np(local_host), np(local_port))=
;
+            return NULL;
+        }
+        if (local_host)
+        {
=
+            af =3D bind_addr->ai_family;
+        }
+    }
+
+    struct a=
ddrinfo *ai =3D NULL;
+    const bool cached =3D
+        get_cached_dns_en=
try(c->c1=2Edns_cache, ce->remote, ce->remote_port, af, flags, &ai) =3D=3D =
0;
+    if (!cached
+        && (openvpn_getaddrinfo(flags, ce->remote, ce-=
>remote_port, 0, c->sig, af, &ai) !=3D 0 || !ai))
+    {
+        msg(D_LOW=
, "server-probe: %s:%s: could not resolve", ce->remote, ce->remote_port);
+=
        if (bind_addr && !bind_cached)
+        {
+            freeaddrinfo=
(bind_addr);
+        }
+        return NULL;
+    }
+
+    /* the first ad=
dress, as getaddrinfo() ordered them */
+    struct probe *probe =3D NULL;
=
+    if (ai->ai_family =3D=3D AF_INET || ai->ai_family =3D=3D AF_INET6)
+  =
  {
+        struct probe_socket *sock =3D probe_socket_for(run, ai->ai_fam=
ily, ce->bind_local, local_host,
+                                         =
            local_port, bind_addr, bind_cached);
+        probe =3D probe_a=
dd(run, ai->ai_addr, (socklen_t)ai->ai_addrlen, sock);
+    }
+    else if =
(bind_addr && !bind_cached)
+    {
+        freeaddrinfo(bind_addr);
+    }=

+    if (!cached)
+    {
+        freeaddrinfo(ai);
+    }
+    return pro=
be;
+}
+
+/* Credit each entry with the outcome of its probe, probe_of[i] f=
or entry i,
+ * and log it=2E Returns how many entries answered; *probed is=
 set to how many
+ * were probed=2E */
+static int
+probe_collect_results(c=
onst struct connection_list *l, const struct probe_run *run,
+             =
         struct probe *const *probe_of, struct probe_result *results, int *=
probed)
+{
+    int responded =3D 0, unprobed =3D 0;
+    *probed =3D 0;
+ =
   for (int i =3D 0; i < l->len; i++)
+    {
+        const struct connecti=
on_entry *ce =3D l->array[i];
+        const struct probe *p =3D probe_of[i=
];
+        if (!p)
+        {
+            continue;
+        }
+        i=
f (!p->sent)
+        {
+            unprobed++;
+            continue;
+  =
      }
+        (*probed)++;
+        if (p->answered)
+        {
+       =
     results[i]=2Eresponded =3D true;
+            results[i]=2Ereply =3D p=
->reply;
+            responded++;
+            msg(D_LOW, "server-probe: %=
s:%s answered (priority %d, weight %d)", ce->remote,
+                ce->r=
emote_port, p->reply=2Epriority, p->reply=2Eweight);
+        }
+        el=
se
+        {
+            msg(D_LOW, "server-probe: %s:%s did not answer",=
 ce->remote, ce->remote_port);
+        }
+    }
+    if (unprobed || run->=
beyond)
+    {
+        msg(D_LOW, "server-probe: %d remote(s) not probed (=
no usable socket, or beyond %d probes)",
+            unprobed + run->beyon=
d, PROBE_WAVE_MAX);
+    }
+    return responded;
+}
+
 void
 client_probe_=
and_order_remotes(struct context *c)
 {
@@ -459,78 +648,25 @@
     {
      =
   return;
     }
-
-    /* The probe sockets are not bound to a local addr=
ess yet, so a remote whose
-     * connection socket is would be probed fro=
m a different source=2E The probes
-     * are not wrapped yet either, and =
must not go out in plaintext where the
-     * connection is wrapped=2E */
=
-    for (int i =3D 0; i < l->len; i++)
+    if (probe_any_wrapped(l))
    =
 {
-        const struct connection_entry *ce =3D l->array[i];
-        if =
(!probe_eligible(ce))
-        {
-            continue;
-        }
-       =
 if (ce->bind_local)
-        {
-            l->probed =3D true;
-         =
   msg(M_INFO, "server-probe: %s:%s binds a local address (--local, --lport=
, --bind,"
-                        " or no --client/--pull/--nobind); not =
probing, using configured order",
-                ce->remote, ce->remote_p=
ort);
-            return;
-        }
-        if (ce->tls_auth_file || ce-=
>tls_crypt_file || ce->tls_crypt_v2_file)
-        {
-            l->probed=
 =3D true;
-            msg(M_INFO, "server-probe: %s:%s uses --tls-auth, -=
-tls-crypt or --tls-crypt-v2;"
-                        " not probing, usin=
g configured order",
-                ce->remote, ce->remote_port);
-      =
      return;
-        }
+        l->probed =3D true;
+        return;
    =
 }
 
     struct gc_arena gc =3D gc_new();
-    struct probe_run run =3D { =
=2Esd =3D { SOCKET_UNDEFINED, SOCKET_UNDEFINED } };
+    struct probe_run r=
un =3D { =2Esocks =3D gc_malloc(sizeof(*run=2Esocks) * (size_t)l->len, true=
, &gc) };
     run=2Eprobes =3D gc_malloc(sizeof(*run=2Eprobes) * (size_t)l=
->len, true, &gc);
     struct probe **probe_of =3D gc_malloc(sizeof(*probe=
_of) * (size_t)l->len, true, &gc);
     struct probe_result *results =3D gc=
_malloc(sizeof(*results) * (size_t)l->len, true, &gc);
 
-    /* Resolve ev=
ery remote first, so only the address families in use get a
-     * probe s=
ocket=2E ce->af honours a udp4/udp6 remote, as the connection does=2E */
- =
   bool need_af[PROBE_AF_COUNT] =3D { false, false };
-    int beyond =3D 0=
; /* entries not probed, as the wave is full */
+    /* Resolve every remot=
e first, so only the probe sockets in use get opened=2E */
     for (int i =
=3D 0; i < l->len; i++)
     {
         results[i]=2Eindex =3D i;
-
-      =
  const struct connection_entry *ce =3D l->array[i];
-        if (!probe_el=
igible(ce) || c->sig->signal_received)
+        if (probe_eligible(l->array=
[i]) && !c->sig->signal_received)
         {
-            continue;
-      =
  }
-        /* with --preresolve the address is already in the cache */
- =
       const unsigned int flags =3D GETADDR_RESOLVE | GETADDR_TRY_ONCE | GE=
TADDR_DATAGRAM;
-        struct addrinfo *ai =3D NULL;
-        const bool =
cached =3D get_cached_dns_entry(c->c1=2Edns_cache, ce->remote, ce->remote_p=
ort,
-                                                 ce->af, flags, &ai)
=
-                            =3D=3D 0;
-        if (!cached
-            &&=
 (openvpn_getaddrinfo(flags, ce->remote, ce->remote_port, 0, c->sig, ce->af=
, &ai) !=3D 0
-                || !ai))
-        {
-            msg(D_LOW, =
"server-probe: %s:%s: could not resolve", ce->remote, ce->remote_port);
-  =
          continue;
-        }
-        /* the first address, as getaddrinf=
o() ordered them */
-        if (ai->ai_family =3D=3D AF_INET || ai->ai_fam=
ily =3D=3D AF_INET6)
-        {
-            probe_of[i] =3D probe_add(&run=
, ai->ai_addr, (socklen_t)ai->ai_addrlen);
-            need_af[probe_af_in=
dex(ai->ai_family)] |=3D probe_of[i] !=3D NULL;
-            beyond +=3D pr=
obe_of[i] =3D=3D NULL;
-        }
-        if (!cached)
-        {
-       =
     freeaddrinfo(ai);
+            probe_of[i] =3D probe_resolve_remote(c,=
 l->array[i], &run);
         }
     }
 
@@ -546,13 +682,15 @@
 
     if (c=
->sig->signal_received)
     {
+        probe_sockets_close(&run);
        =
 gc_free(&gc);
         return; /* probe again after the restart */
     }
=
-    if (probe_sockets_open(&run, need_af, &c->options) =3D=3D 0)
+    if (=
probe_sockets_open(&run, &c->options) =3D=3D 0)
     {
         l->probed =
=3D true;
         msg(M_INFO, "server-probe: nothing to probe; using confi=
gured order");
+        probe_sockets_close(&run);
         gc_free(&gc);
 =
        return;
     }
@@ -572,44 +710,10 @@
     }
     l->probed =3D true=
;
 
-    /* Credit each entry with its probe's outcome and log it, while re=
sults[i]
-     * still maps to array[i]=2E */
-    int probed =3D 0, respon=
ded =3D 0, unprobed =3D 0;
-    for (int i =3D 0; i < l->len; i++)
-    {
-=
        const struct connection_entry *ce =3D l->array[i];
-        const s=
truct probe *p =3D probe_of[i];
-        if (!p)
-        {
-            co=
ntinue;
-        }
-        if (!p->sent)
-        {
-            unprobed+=
+;
-            continue;
-        }
-        probed++;
-        if (p->ans=
wered)
-        {
-            results[i]=2Eresponded =3D true;
-          =
  results[i]=2Ereply =3D p->reply;
-            responded++;
-            m=
sg(D_LOW, "server-probe: %s:%s answered (priority %d, weight %d)", ce->remo=
te,
-                ce->remote_port, p->reply=2Epriority, p->reply=2Eweigh=
t);
-        }
-        else
-        {
-            msg(D_LOW, "server-pro=
be: %s:%s did not answer", ce->remote, ce->remote_port);
-        }
-    }
=
-    if (unprobed || beyond)
-    {
-        msg(D_LOW, "server-probe: %d r=
emote(s) not probed (no usable socket, or beyond %d probes)",
-            =
unprobed + beyond, PROBE_WAVE_MAX);
-    }
-
     /* Rank best-first and re=
order the connection list accordingly=2E Without a
      * round-trip time =
every responder is a candidate, so the margin is moot=2E */
+    int probed=
;
+    const int responded =3D probe_collect_results(l, &run, probe_of, res=
ults, &probed);
     probe_rank_results(results, l->len, -1, get_random);
 =
    probe_apply_order(l, results, &gc);
 
diff --git a/src/openvpn/socket=
=2Ec b/src/openvpn/socket=2Ec
index e9f129f=2E=2E83bb9bc 100644
--- a/src/o=
penvpn/socket=2Ec
+++ b/src/openvpn/socket=2Ec
@@ -1015,14 +1015,29 @@
 }
 =

 void
+link_socket_local_endpoint(const struct options *o, const struct co=
nnection_entry *ce,
+                           int sock_index, const char =
**host, const char **port)
+{
+    *host =3D ce->local_list->array[sock_ind=
ex]->local;
+    *port =3D ce->local_list->array[sock_index]->port;
+
+    =
/* If --lport is specified in a client connection block,
+     * it takes p=
recedence over the global setting=2E */
+    if (o->mode =3D=3D MODE_POINT_=
TO_POINT && ce->local_port_defined)
+    {
+        *port =3D ce->local_por=
t;
+    }
+}
+
+void
 link_socket_init_phase1(struct context *c, int sock_i=
ndex, int mode)
 {
     struct link_socket *sock =3D c->c2=2Elink_sockets[s=
ock_index];
     struct options *o =3D &c->options;
     ASSERT(sock);
 
- =
   const char *host =3D o->ce=2Elocal_list->array[sock_index]->local;
-    =
const char *port =3D o->ce=2Elocal_list->array[sock_index]->port;
+    cons=
t char *host, *port;
+    link_socket_local_endpoint(o, &o->ce, sock_index,=
 &host, &port);
     int proto =3D o->ce=2Elocal_list->array[sock_index]->p=
roto;
     const char *remote_host =3D o->ce=2Eremote;
     const char *rem=
ote_port =3D o->ce=2Eremote_port;
@@ -1032,13 +1047,6 @@
         proto =3D=
 o->ce=2Eproto;
     }
 
-    /* If --lport is specified in a client connec=
tion block,
-     * it takes precedence over the global setting=2E */
-    =
if (o->mode =3D=3D MODE_POINT_TO_POINT && o->ce=2Elocal_port_defined)
-    =
{
-        port =3D o->ce=2Elocal_port;
-    }
-
     if (c->mode =3D=3D CM=
_CHILD_TCP || c->mode =3D=3D CM_CHILD_UDP)
     {
         struct link_sock=
et *tmp_sock =3D NULL;
diff --git a/src/openvpn/socket=2Eh b/src/openvpn/so=
cket=2Eh
index 75f8191=2E=2Ee782805 100644
--- a/src/openvpn/socket=2Eh
+++=
 b/src/openvpn/socket=2Eh
@@ -363,6 +363,16 @@
 /*
  * Initialize link_sock=
et object=2E
  */
+struct options;
+struct connection_entry;
+
+/**
+ * The=
 local address and port that socket sock_index of a connection to ce
+ * bi=
nds to, if ce->bind_local is set=2E The server probes bind alike=2E
+ */
+v=
oid link_socket_local_endpoint(const struct options *o, const struct connec=
tion_entry *ce,
+                                int sock_index, const char=
 **host, const char **port);
+
 void link_socket_init_phase1(struct context=
 *c, int sock_index, int mode);
 
 void link_socket_init_phase2(struct cont=
ext *c, struct link_socket *sock);

-- 
To view, visit https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2420?usp=3Demail
To unsubscribe, or for help writing=
 mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

G=
errit-MessageType: newpatchset
Gerrit-Project: openvpn
Gerrit-Branch: maste=
r
Gerrit-Change-Id: I4dded6a840882d7753d71abb399e7ee4b69a959c
Gerrit-Change=
-Number: 2420
Gerrit-PatchSet: 5
Gerrit-Owner: Lev Stipakov <lstipakov@gmai=
l=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-=
Reviewer: Steffan Karger <steffan@karger=2Eme>
Gerrit-CC: openvpn-devel <op=
envpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Steffan Karger <st=
effan@karger=2Eme>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eo=
rg>

--7nnmvNe1B5I=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Steffan Karger=2E </p>
<p>Lev Stipakov =
<strong>uploaded patch set #5</strong> to this change=2E</p><p><a href=3D"h=
ttps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2420?usp=3Demail">View Change</a>=
</p><pre class=3D"blocks" style=3D"font-family: monospace,monospace; white-=
space: pre-wrap;">probe: Bind probe sockets like the connection socket<br><=
br>A remote whose connection binds locally (--local, --lport, --bind, or<br=
>the default without --client/--pull/--nobind) disabled probing for the<br>=
whole list, since the probe would leave from a different source=2E<br><br>B=
ind each probe socket to the address and port the connection socket<br>will=
 use, so the probe passes the same firewall and NAT=2E There is one<br>prob=
e socket per address family and local binding, and a reply only<br>counts o=
n the socket its probe left from=2E IPv6 ones are IPv6-only, so<br>they can=
 share a port with an IPv4 one=2E If a bind fails, those remotes<br>are not=
 probed; the rest are=2E All are closed before the connection<br>socket bin=
ds=2E<br><br>link_socket_local_endpoint() takes the local address and port,=
 with<br>--lport in a connection block taking precedence over the global on=
e,<br>out of link_socket_init_phase1(), so the probes use the same rule=2E<=
br><br>A reply that arrives after the probe socket closed reaches the<br>co=
nnection socket bound to the same port, usually from another server<br>than=
 the one being connected to=2E With --server-probe it is dropped<br>quietly=
 before the source address check, until replies are used to<br>continue the=
 handshake=2E<br><br>Change-Id: I4dded6a840882d7753d71abb399e7ee4b69a959c<b=
r>Signed-off-by: Lev Stipakov &lt;lev@openvpn=2Enet&gt;<br>---<br>M doc/man=
-sections/client-options=2Erst<br>M src/openvpn/forward=2Ec<br>M src/openvp=
n/probe_client=2Ec<br>M src/openvpn/socket=2Ec<br>M src/openvpn/socket=2Eh<=
br>5 files changed, 301 insertions(+), 165 deletions(-)<br><br></pre><pre c=
lass=3D"blocks" style=3D"font-family: monospace,monospace; white-space: pre=
-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/20=
/2420/5</pre><pre style=3D"font-family: monospace,monospace; white-space: p=
re-wrap;"><span>diff --git a/doc/man-sections/client-options=2Erst b/doc/ma=
n-sections/client-options=2Erst</span><br><span>index 4960308=2E=2Edd4b283 =
100644</span><br><span>--- a/doc/man-sections/client-options=2Erst</span><b=
r><span>+++ b/doc/man-sections/client-options=2Erst</span><br><span>@@ -614=
,14 +614,16 @@</span><br><span>   their configured order=2E A reply counts =
only if it comes from the address</span><br><span>   and port the probe wen=
t to=2E</span><br><span> </span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+  If the connection to a remote binds locally (``--local``, ``--lport=
``,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  ``--bind``, or=
 the default without ``--client``, ``--pull`` or</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+  ``--nobind``), its probe is sent from the sa=
me address and port=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+</span><br><span>   No remote is probed if any UDP remote uses control-c=
hannel wrapping</span><br><span>   (``--tls-auth``, ``--tls-crypt`` or ``--=
tls-crypt-v2``), which the probe</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-  does not support yet, or binds a local address (``--local``,</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-  ``--lport``, ``--bind=
``, or by default without ``--client``, ``--pull``</span><br><span style=3D=
"color: hsl(0, 100%, 40%);">-  or ``--nobind``), nor with ``--ip-remote-hin=
t`` or</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  does not su=
pport yet, nor with ``--ip-remote-hint`` or</span><br><span>   ``--remote-r=
andom-hostname``=2E</span><br><span> </span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-  At most 32 addresses are probed; further remotes are not=
=2E The probes go</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
At most 32 probes are sent; further remotes are not probed=2E The probes go=
</span><br><span>   out 5 ms apart=2E Replies are collected until 50 ms aft=
er the first reply,</span><br><span>   or after the final probe if that was=
 sent later, so probing usually</span><br><span>   delays the first connect=
ion attempt by the time needed to resolve each</span><br><span>diff --git a=
/src/openvpn/forward=2Ec b/src/openvpn/forward=2Ec</span><br><span>index fb=
2402b=2E=2E4b8f2c9 100644</span><br><span>--- a/src/openvpn/forward=2Ec</sp=
an><br><span>+++ b/src/openvpn/forward=2Ec</span><br><span>@@ -1054,6 +1054=
,18 @@</span><br><span>     msg(D_LINK_RW, &quot;%s READ [%d] from %s: %s&q=
uot;, proto2ascii(lsi-&gt;proto, lsi-&gt;af, true),</span><br><span>       =
  BLEN(&amp;c-&gt;c2=2Ebuf), print_link_socket_actual(&amp;c-&gt;c2=2Efrom,=
 &amp;gc), PROTO_DUMP(&amp;c-&gt;c2=2Ebuf, &amp;gc));</span><br><span> </sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* With --server-pr=
obe, a probe reply can come in after the probe socket</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+     * closed, on a connection socket bou=
nd to the same port=2E Drop it before</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+     * the source address check, as it usually comes from=
 another server than</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+     * the one we connect to=2E */</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    if (c-&gt;c2=2Ebuf=2Elen &gt; 0 &amp;&amp; c-&gt;option=
s=2Eserver_probe &amp;&amp; proto_is_udp(lsi-&gt;proto)</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+        &amp;&amp; (*BPTR(&amp;c-&gt;c2=
=2Ebuf) &gt;&gt; P_OPCODE_SHIFT) =3D=3D P_CONTROL_V2)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+        msg(D_LOW, &quot;server-probe: dropping a late =
probe reply from %s&quot;,</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+            print_link_socket_actual(&amp;c-&gt;c2=2Efrom, &amp;gc))=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        c-&gt;c2=
=2Ebuf=2Elen =3D 0;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><sp=
an>     /*</span><br><span>      * Good, non-zero length packet received=2E=
</span><br><span>      * Commence multi-stage processing of packet,</span><=
br><span>diff --git a/src/openvpn/probe_client=2Ec b/src/openvpn/probe_clie=
nt=2Ec</span><br><span>index f65a9f7=2E=2E76bbe83 100644</span><br><span>--=
- a/src/openvpn/probe_client=2Ec</span><br><span>+++ b/src/openvpn/probe_cl=
ient=2Ec</span><br><span>@@ -63,20 +63,30 @@</span><br><span>  * their conf=
igured order behind the ones that answered=2E */</span><br><span> #define P=
ROBE_WAVE_MAX 32</span><br><span> </span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-/* One probe socket per address family in use=2E */</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-#define PROBE_AF_V4    0</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-#define PROBE_AF_V6    1</spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">-#define PROBE_AF_COUNT 2</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span> /* [o=
pcode | key_id] [client session id] [probe request TLV] */</span><br><span>=
 #define PROBE_PACKET_LEN (1 + SID_SIZE + CTRL_MSG_TLV_HEADER_LEN + PROBE_R=
EQUEST_LEN)</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, =
40%);">-/* One probe, to an address and port=2E Connection entries that res=
olve to the</span><br><span style=3D"color: hsl(0, 100%, 40%);">- * same ad=
dress and port share it=2E */</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+/* A probe socket, bound like the connection socket of its remote=
s=2E One per</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * addr=
ess family and local binding in use=2E */</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+struct probe_socket</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    socket_descriptor_t sd; /* SOCKET_UNDEFINED until opened, or if tha=
t failed */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    int =
af;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    bool bind;  =
            /* the connection socket binds locally */</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    const char *local_host; /* --local, o=
r NULL for any address */</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    const char *local_port;</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    struct addrinfo *bind_addr;</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    bool bind_addr_cached; /* owned by the DNS ca=
che, not to be freed */</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    bool used;             /* has a probe; else all its remotes are bey=
ond the wave */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+};</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+/* One probe, to an address and port fro=
m one probe socket=2E Connection entries</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+ * that resolve to the same address and port, bound al=
ike, share it=2E */</span><br><span> struct probe</span><br><span> {</span>=
<br><span>     struct openvpn_sockaddr dest;</span><br><span>     socklen_t=
 destlen;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct=
 probe_socket *sock; /* the socket it leaves from */</span><br><span>     b=
ool sent;</span><br><span>     bool answered;</span><br><span>     uint64_t=
 request_id; /* random, so a reply cannot be forged without having</span><b=
r><span>@@ -86,10 +96,12 @@</span><br><span> </span><br><span> struct probe=
_run</span><br><span> {</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-    socket_descriptor_t sd[PROBE_AF_COUNT]; /* SOCKET_UNDEFINED if that A=
F is unavailable */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    struct probe_socket *socks;</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    int n_socks;</span><br><span>     struct probe *probes;</sp=
an><br><span>     int n_probes;</span><br><span>     int pending; /* probes=
 sent and not answered yet */</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    int beyond;  /* entries not probed, as the wave was full */</=
span><br><span>     struct session_id client_sid;</span><br><span>     stru=
ct probe_request req;</span><br><span>     uint8_t packet[PROBE_PACKET_LEN]=
;</span><br><span>@@ -146,14 +158,6 @@</span><br><span>     return (a-&gt;t=
v_sec !=3D b-&gt;tv_sec) ? (a-&gt;tv_sec &lt; b-&gt;tv_sec) : (a-&gt;tv_use=
c &lt; b-&gt;tv_usec);</span><br><span> }</span><br><span> </span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-/* af is an int so callers can pass a=
ddrinfo::ai_family without a narrowing</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">- * conversion=2E */</span><br><span style=3D"color: hsl(0,=
 100%, 40%);">-static int</span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-probe_af_index(int af)</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-{</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    return (af =
=3D=3D AF_INET6) ? PROBE_AF_V6 : PROBE_AF_V4;</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-}</span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-</span><br><span> /* Can this entry be probed? Only a direct UDP remote=
 can answer=2E CE_DISABLED</span><br><span>  * entries are skipped by next_=
connection_entry(), so probing them would rank a</span><br><span>  * remote=
 we are never going to use=2E */</span><br><span>@@ -172,10 +176,10 @@</spa=
n><br><span> static bool</span><br><span> probe_send(struct probe_run *run,=
 struct probe *p)</span><br><span> {</span><br><span style=3D"color: hsl(0,=
 100%, 40%);">-    const socket_descriptor_t sd =3D run-&gt;sd[probe_af_ind=
ex(p-&gt;dest=2Eaddr=2Esa=2Esa_family)];</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    const socket_descriptor_t sd =3D p-&gt;sock-&gt;sd=
;</span><br><span>     if (sd =3D=3D SOCKET_UNDEFINED)</span><br><span>    =
 {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        return fals=
e; /* family not probed, see probe_sockets_open() */</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        return false; /* see probe_socket=
s_open() */</span><br><span>     }</span><br><span> </span><br><span>     s=
truct buffer probe;</span><br><span>@@ -207,56 +211,100 @@</span><br><span>=
     return true;</span><br><span> }</span><br><span> </span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-/* Return the probe to addr, adding one if=
 there is none yet, or NULL if the</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">- * wave is full=2E */</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+/* Return the probe to addr from socket sock, adding one if =
there is none yet,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
* or NULL if the wave is full=2E */</span><br><span> static struct probe *<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-probe_add(struct probe=
_run *run, const struct sockaddr *addr, socklen_t addrlen)</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+probe_add(struct probe_run *run, con=
st struct sockaddr *addr, socklen_t addrlen,</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+          struct probe_socket *sock)</span><br><sp=
an> {</span><br><span>     struct openvpn_sockaddr dest;</span><br><span>  =
   CLEAR(dest);</span><br><span>     memcpy(&amp;dest, addr, (size_t)addrle=
n);</span><br><span>     for (int k =3D 0; k &lt; run-&gt;n_probes; k++)</s=
pan><br><span>     {</span><br><span style=3D"color: hsl(0, 100%, 40%);">- =
       if (addr_port_match(&amp;run-&gt;probes[k]=2Edest, &amp;dest))</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+        if (run-&gt;probe=
s[k]=2Esock =3D=3D sock &amp;&amp; addr_port_match(&amp;run-&gt;probes[k]=
=2Edest, &amp;dest))</span><br><span>         {</span><br><span>           =
  return &amp;run-&gt;probes[k];</span><br><span>         }</span><br><span=
>     }</span><br><span>     if (run-&gt;n_probes =3D=3D PROBE_WAVE_MAX)</s=
pan><br><span>     {</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+        run-&gt;beyond++;</span><br><span>         return NULL;</span><br>=
<span>     }</span><br><span>     struct probe *p =3D &amp;run-&gt;probes[r=
un-&gt;n_probes++];</span><br><span style=3D"color: hsl(0, 100%, 40%);">-  =
  *p =3D (struct probe){ =2Edest =3D dest, =2Edestlen =3D addrlen };</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    *p =3D (struct probe){=
 =2Edest =3D dest, =2Edestlen =3D addrlen, =2Esock =3D sock };</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    sock-&gt;used =3D true;</spa=
n><br><span>     return p;</span><br><span> }</span><br><span> </span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-/* Open a probe socket for each a=
ddress family in use, with the socket options</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">- * of the connection socket=2E Returns the number o=
f sockets opened=2E */</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-static int</span><br><span style=3D"color: hsl(0, 100%, 40%);">-probe_sock=
ets_open(struct probe_run *run, const bool need[PROBE_AF_COUNT], const stru=
ct options *o)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* Re=
turn the probe socket for family af, bound to local_host and local_port if<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * bind, adding one =
if there is none yet=2E Takes over bind_addr=2E */</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+static struct probe_socket *</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+probe_socket_for(struct probe_run *=
run, int af, bool bind, const char *local_host,</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+                 const char *local_port, struct=
 addrinfo *bind_addr, bool bind_addr_cached)</span><br><span> {</span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-    static const int families[PRO=
BE_AF_COUNT] =3D { AF_INET, AF_INET6 };</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    for (int i =3D 0; i &lt; run-&gt;n_socks; i++)</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+        struct probe_socket *ps =3D &a=
mp;run-&gt;socks[i];</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+        if (ps-&gt;af =3D=3D af &amp;&amp; ps-&gt;bind =3D=3D bind</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+            &amp;&amp; (ps-=
&gt;local_host =3D=3D local_host || string_defined_equal(ps-&gt;local_host,=
 local_host))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
      &amp;&amp; (ps-&gt;local_port =3D=3D local_port || string_defined_equ=
al(ps-&gt;local_port, local_port)))</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+        {</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+            if (bind_addr &amp;&amp; !bind_addr_cached)</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+            {</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+                freeaddrinfo(bind_addr)=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            }</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+            return ps;</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    struct probe_socket *ps =3D &amp;run-&gt;=
socks[run-&gt;n_socks++];</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    *ps =3D (struct probe_socket){ =2Esd =3D SOCKET_UNDEFINED,</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+                          =
       =2Eaf =3D af,</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+                                 =2Ebind =3D bind,</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+                                 =2Elocal=
_host =3D local_host,</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+                                 =2Elocal_port =3D local_port,</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+                              =
   =2Ebind_addr =3D bind_addr,</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+                                 =2Ebind_addr_cached =3D bind_ad=
dr_cached };</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    ret=
urn ps;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+/* Open the probe sockets that have a probe, with=
 the connection socket&#39;s</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+ * options=2E IPv6 ones are IPv6-only, so they can share a port wi=
th an IPv4 one=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *=
 Returns the number opened=2E */</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+static int</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+probe_sockets_open(struct probe_run *run, const struct options *o)</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span>     c=
onst struct socket_buffer_size sbs =3D { =2Ercvbuf =3D o-&gt;rcvbuf, =2Esnd=
buf =3D o-&gt;sndbuf };</span><br><span>     int opened =3D 0;</span><br><s=
pan> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-    for (int i =
=3D 0; i &lt; PROBE_AF_COUNT; i++)</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    for (int i =3D 0; i &lt; run-&gt;n_socks; i++)</span><br=
><span>     {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        =
if (!need[i])</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
  struct probe_socket *ps =3D &amp;run-&gt;socks[i];</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        if (!ps-&gt;used)</span><br><span=
>         {</span><br><span>             continue;</span><br><span>        =
 }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        run-&gt;sd[=
i] =3D create_socket_udp_configured((sa_family_t)families[i], o-&gt;sockfla=
gs, &amp;sbs,</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        =
                                          o-&gt;mark, o-&gt;bind_dev, NULL,=
 false, true);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-       =
 if (run-&gt;sd[i] =3D=3D SOCKET_UNDEFINED)</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+        ps-&gt;sd =3D create_socket_udp_configured((sa_family_t)ps-&gt=
;af, o-&gt;sockflags, &amp;sbs, o-&gt;mark,</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+                                              o-&gt=
;bind_dev, ps-&gt;bind_addr, ps-&gt;af =3D=3D AF_INET6, true);</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+        if (ps-&gt;sd =3D=3D SOC=
KET_UNDEFINED)</span><br><span>         {</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-            msg(D_LOW, &quot;server-probe: no usable %s=
 socket, not probing %s remotes&quot;,</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-                addr_family_name(families[i]), addr_family=
_name(families[i]));</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+            if (ps-&gt;bind)</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+            {</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+                msg(D_LOW, &quot;server-probe: no usable %s socket boun=
d to %s:%s, not probing its remotes&quot;,</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+                    addr_family_name(ps-&gt;af), np(=
ps-&gt;local_host), np(ps-&gt;local_port));</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+            }</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+            else</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+            {</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+                msg(D_LOW, &quot;server-probe: no usable %s socket=
, not probing its remotes&quot;,</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+                    addr_family_name(ps-&gt;af));</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+            }</span><br><span>  =
           continue;</span><br><span>         }</span><br><span>         /*=
 select() can report a datagram that is then dropped, e=2Eg=2E for a bad</s=
pan><br><span>          * checksum, so a blocking recvfrom() could wait pas=
t the deadline=2E */</span><br><span style=3D"color: hsl(0, 100%, 40%);">- =
       set_nonblock(run-&gt;sd[i]);</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+        set_nonblock(ps-&gt;sd);</span><br><span> #ifdef TA=
RGET_ANDROID</span><br><span>         /* Keep the probes out of the tunnel=
=2E Done before the wave is timed,</span><br><span>          * as the call =
waits for the GUI=2E A local peer is not protected, so</span><br><span>@@ -=
264,9 +312,9 @@</span><br><span>         for (int k =3D 0; k &lt; run-&gt;n=
_probes; k++)</span><br><span>         {</span><br><span>             const=
 struct sockaddr *sa =3D &amp;run-&gt;probes[k]=2Edest=2Eaddr=2Esa;</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-            if (probe_af_inde=
x(sa-&gt;sa_family) =3D=3D i &amp;&amp; !addr_local(sa))</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+            if (run-&gt;probes[k]=2Eso=
ck =3D=3D ps &amp;&amp; !addr_local(sa))</span><br><span>             {</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-                protect_f=
d_nonlocal(run-&gt;sd[i], sa);</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+                protect_fd_nonlocal(ps-&gt;sd, sa);</span><br><s=
pan>                 break;</span><br><span>             }</span><br><span>=
         }</span><br><span>@@ -279,20 +327,27 @@</span><br><span> static vo=
id</span><br><span> probe_sockets_close(struct probe_run *run)</span><br><s=
pan> {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    for (int i =
=3D 0; i &lt; PROBE_AF_COUNT; i++)</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    for (int i =3D 0; i &lt; run-&gt;n_socks; i++)</span><br=
><span>     {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        =
if (run-&gt;sd[i] !=3D SOCKET_UNDEFINED)</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+        struct probe_socket *ps =3D &amp;run-&gt;socks=
[i];</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        if (ps-=
&gt;sd !=3D SOCKET_UNDEFINED)</span><br><span>         {</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-            openvpn_close_socket(run-&gt=
;sd[i]);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-            r=
un-&gt;sd[i] =3D SOCKET_UNDEFINED;</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+            openvpn_close_socket(ps-&gt;sd);</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+            ps-&gt;sd =3D SOCKET_UN=
DEFINED;</span><br><span>         }</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+        if (ps-&gt;bind_addr &amp;&amp; !ps-&gt;bind_addr_c=
ached)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        {</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+            freeaddrinf=
o(ps-&gt;bind_addr);</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+        }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        p=
s-&gt;bind_addr =3D NULL;</span><br><span>     }</span><br><span> }</span><=
br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-/* Record a=
 received datagram if it answers one of our probes, from the address</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">- * and port that probe went =
to=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* Record a=
 datagram received on socket sock if it answers one of our probes</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+ * from that socket, from the=
 address and port that probe went to=2E */</span><br><span> static void</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-probe_handle_reply(struct=
 probe_run *run, const uint8_t *data, int len,</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+probe_handle_reply(struct probe_run *run, const =
struct probe_socket *sock, const uint8_t *data,</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+                   int len,</span><br><span>   =
                 const struct openvpn_sockaddr *from)</span><br><span> {</s=
pan><br><span>     struct buffer buf;</span><br><span>@@ -306,7 +361,8 @@</=
span><br><span>     for (int k =3D 0; k &lt; run-&gt;n_probes; k++)</span><=
br><span>     {</span><br><span>         struct probe *p =3D &amp;run-&gt;p=
robes[k];</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        if (=
p-&gt;sent &amp;&amp; !p-&gt;answered &amp;&amp; probe_reply_answers(&amp;r=
eply, from, p-&gt;request_id, &amp;p-&gt;dest))</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+        if (p-&gt;sent &amp;&amp; !p-&gt;answer=
ed &amp;&amp; p-&gt;sock =3D=3D sock</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+            &amp;&amp; probe_reply_answers(&amp;reply, fro=
m, p-&gt;request_id, &amp;p-&gt;dest))</span><br><span>         {</span><br=
><span>             p-&gt;answered =3D true;</span><br><span>             p=
-&gt;reply =3D reply;</span><br><span>@@ -340,14 +396,15 @@</span><br><span=
>         fd_set readfds;</span><br><span>         FD_ZERO(&amp;readfds);</=
span><br><span>         socket_descriptor_t maxsd =3D 0;</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-        for (int i =3D 0; i &lt; PROBE_A=
F_COUNT; i++)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
  for (int i =3D 0; i &lt; run-&gt;n_socks; i++)</span><br><span>         {=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-            if (run-&=
gt;sd[i] !=3D SOCKET_UNDEFINED)</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+            const socket_descriptor_t sd =3D run-&gt;socks[i]=
=2Esd;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            i=
f (sd !=3D SOCKET_UNDEFINED)</span><br><span>             {</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-                openvpn_fd_set(run-&g=
t;sd[i], &amp;readfds);</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-                if (run-&gt;sd[i] &gt; maxsd)</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+                openvpn_fd_set(sd, &amp;readfds=
);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+                i=
f (sd &gt; maxsd)</span><br><span>                 {</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-                    maxsd =3D run-&gt;sd[i]=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+                  =
  maxsd =3D sd;</span><br><span>                 }</span><br><span>        =
     }</span><br><span>         }</span><br><span>@@ -361,9 +418,10 @@</spa=
n><br><span>             return; /* deadline reached, or error */</span><br=
><span>         }</span><br><span> </span><br><span style=3D"color: hsl(0, =
100%, 40%);">-        for (int i =3D 0; i &lt; PROBE_AF_COUNT; i++)</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+        for (int i =3D 0; i=
 &lt; run-&gt;n_socks; i++)</span><br><span>         {</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-            if (run-&gt;sd[i] =3D=3D SOCKE=
T_UNDEFINED || !openvpn_fd_isset(run-&gt;sd[i], &amp;readfds))</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+            const socket_descrip=
tor_t sd =3D run-&gt;socks[i]=2Esd;</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+            if (sd =3D=3D SOCKET_UNDEFINED || !openvpn_fd_i=
sset(sd, &amp;readfds))</span><br><span>             {</span><br><span>    =
             continue;</span><br><span>             }</span><br><span>@@ -3=
74,11 +432,11 @@</span><br><span>             struct openvpn_sockaddr from;=
</span><br><span>             CLEAR(from);</span><br><span>             soc=
klen_t fromlen =3D sizeof(from);</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-            int len =3D (int)recvfrom(run-&gt;sd[i], (char *)dat=
a, (int)sizeof(data), 0,</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+            int len =3D (int)recvfrom(sd, (char *)data, (int)sizeof(da=
ta), 0,</span><br><span>                                     (struct sockad=
dr *)&amp;from, &amp;fromlen);</span><br><span>             if (len &gt; 0 =
&amp;&amp; len &lt;=3D TLS_CHANNEL_BUF_SIZE)</span><br><span>             {=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-                probe=
_handle_reply(run, data, len, &amp;from);</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+                probe_handle_reply(run, &amp;run-&gt;=
socks[i], data, len, &amp;from);</span><br><span>             }</span><br><=
span>         }</span><br><span>     }</span><br><span>@@ -446,6 +504,137 @=
@</span><br><span>     memcpy(l-&gt;array, reordered, sizeof(*l-&gt;array) =
* (size_t)l-&gt;len);</span><br><span> }</span><br><span> </span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+/* Is any probed remote wrapped? The=
 probes are not wrapped yet, and must not</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+ * go out in plaintext where the connection is wrappe=
d=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static bool<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+probe_any_wrapped(co=
nst struct connection_list *l)</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    for=
 (int i =3D 0; i &lt; l-&gt;len; i++)</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+        const struct connection_entry *ce =3D l-&gt;array[i];</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+        if (probe_eligible(ce=
) &amp;&amp; (ce-&gt;tls_auth_file || ce-&gt;tls_crypt_file || ce-&gt;tls_c=
rypt_v2_file))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
   {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            msg=
(M_INFO, &quot;server-probe: %s:%s uses --tls-auth, --tls-crypt or --tls-cr=
ypt-v2;&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
                  &quot; not probing, using configured order&quot;,</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+                ce-&gt;remo=
te, ce-&gt;remote_port);</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+            return true;</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+        }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    return fal=
se;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+/* Resolve ce, and where it binds locally its local a=
ddress, and add its probe=2E</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+ * Returns the probe, or NULL if ce is not probed=2E ce-&gt;af hon=
ours a</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * udp4/udp6 =
remote, as the connection does=2E With --preresolve the addresses</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+ * are already in the cache=
=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static struct=
 probe *</span><br><span style=3D"color: hsl(120, 100%, 40%);">+probe_resol=
ve_remote(struct context *c, const struct connection_entry *ce, struct prob=
e_run *run)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    const unsigned int fla=
gs =3D GETADDR_RESOLVE | GETADDR_TRY_ONCE | GETADDR_DATAGRAM;</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    int af =3D ce-&gt;af;</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    /* Bind as the connection socket will, so =
the probe passes the same</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+     * firewall and NAT=2E A --local address also sets the remote&#39=
;s family=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
const char *local_host =3D NULL, *local_port =3D NULL;</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    struct addrinfo *bind_addr =3D NULL;=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    bool bind_cache=
d =3D false;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if =
(ce-&gt;bind_local)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        /* wit=
h several --local, bind like the first */</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+        link_socket_local_endpoint(&amp;c-&gt;options=
, ce, 0, &amp;local_host, &amp;local_port);</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+        const unsigned int bflags =3D flags | GETAD=
DR_PASSIVE;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
bind_cached =3D</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
        get_cached_dns_entry(c-&gt;c1=2Edns_cache, local_host, local_port, =
af, bflags, &amp;bind_addr) =3D=3D 0;</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+        if (!bind_cached</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+            &amp;&amp; openvpn_getaddrinfo(bflags, l=
ocal_host, local_port, 0, c-&gt;sig, af, &amp;bind_addr) !=3D 0)</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+            msg(D_LOW, &quot;server-prob=
e: %s:%s: could not resolve local address %s:%s&quot;, ce-&gt;remote,</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+                ce-&gt;re=
mote_port, np(local_host), np(local_port));</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+            return NULL;</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+        if (local_host)</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+        {</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+            af =3D bind_addr-&gt;ai_family;</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    st=
ruct addrinfo *ai =3D NULL;</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    const bool cached =3D</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+        get_cached_dns_entry(c-&gt;c1=2Edns_cache, ce-&gt;rem=
ote, ce-&gt;remote_port, af, flags, &amp;ai) =3D=3D 0;</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    if (!cached</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+        &amp;&amp; (openvpn_getaddrinfo(flag=
s, ce-&gt;remote, ce-&gt;remote_port, 0, c-&gt;sig, af, &amp;ai) !=3D 0 || =
!ai))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+        msg(D_LOW, &quot;ser=
ver-probe: %s:%s: could not resolve&quot;, ce-&gt;remote, ce-&gt;remote_por=
t);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        if (bind=
_addr &amp;&amp; !bind_cached)</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+        {</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+            freeaddrinfo(bind_addr);</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+        }</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+        return NULL;</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* the first address=
, as getaddrinfo() ordered them */</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    struct probe *probe =3D NULL;</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    if (ai-&gt;ai_family =3D=3D AF_INET || ai-=
&gt;ai_family =3D=3D AF_INET6)</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
     struct probe_socket *sock =3D probe_socket_for(run, ai-&gt;ai_family, =
ce-&gt;bind_local, local_host,</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+                                                     local_port,=
 bind_addr, bind_cached);</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+        probe =3D probe_add(run, ai-&gt;ai_addr, (socklen_t)ai-&gt;ai=
_addrlen, sock);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    else if (bind=
_addr &amp;&amp; !bind_cached)</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
     freeaddrinfo(bind_addr);</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
if (!cached)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+        freeaddrinfo(=
ai);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    return probe;</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+/* Credit each entry with the outcome of its probe, probe_of[i] for =
entry i,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * and log =
it=2E Returns how many entries answered; *probed is set to how many</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+ * were probed=2E */</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+static int</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+probe_collect_results(const struct =
connection_list *l, const struct probe_run *run,</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+                      struct probe *const *pro=
be_of, struct probe_result *results, int *probed)</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    int responded =3D 0, unprobed =3D 0;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    *probed =3D 0;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    for (int i =3D 0; i &lt; l-&gt;len; i=
++)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+        const struct connectio=
n_entry *ce =3D l-&gt;array[i];</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+        const struct probe *p =3D probe_of[i];</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+        if (!p)</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+            continue;</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+        if (!p-&gt;sent)</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+        {</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+            unprobed++;</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+            continue;</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+        }</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+        (*probed)++;</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+        if (p-&gt;answered)</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+        {</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+            results[i]=2Eresponded =3D true;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+            results[i]=2Ereply =3D p-&gt;=
reply;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            r=
esponded++;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
    msg(D_LOW, &quot;server-probe: %s:%s answered (priority %d, weight %d)&=
quot;, ce-&gt;remote,</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+                ce-&gt;remote_port, p-&gt;reply=2Epriority, p-&gt;reply=
=2Eweight);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        else</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+            msg(D_LOW, &quot;server=
-probe: %s:%s did not answer&quot;, ce-&gt;remote, ce-&gt;remote_port);</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    if (unprobed || run-&gt;beyond)</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+        msg(D_LOW, &quot;server-probe: %d rem=
ote(s) not probed (no usable socket, or beyond %d probes)&quot;,</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+            unprobed + run-&gt=
;beyond, PROBE_WAVE_MAX);</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    retu=
rn responded;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span> void</=
span><br><span> client_probe_and_order_remotes(struct context *c)</span><br=
><span> {</span><br><span>@@ -459,78 +648,25 @@</span><br><span>     {</spa=
n><br><span>         return;</span><br><span>     }</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-    /* The probe sockets are not bound to a local address yet, s=
o a remote whose</span><br><span style=3D"color: hsl(0, 100%, 40%);">-     =
* connection socket is would be probed from a different source=2E The probe=
s</span><br><span style=3D"color: hsl(0, 100%, 40%);">-     * are not wrapp=
ed yet either, and must not go out in plaintext where the</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-     * connection is wrapped=2E */</spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">-    for (int i =3D 0; i &l=
t; l-&gt;len; i++)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   if (probe_any_wrapped(l))</span><br><span>     {</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-        const struct connection_entry *ce =
=3D l-&gt;array[i];</span><br><span style=3D"color: hsl(0, 100%, 40%);">-  =
      if (!probe_eligible(ce))</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-        {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   =
         continue;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   =
     }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        if (ce-=
&gt;bind_local)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-      =
  {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-            l-&gt;=
probed =3D true;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-     =
       msg(M_INFO, &quot;server-probe: %s:%s binds a local address (--local=
, --lport, --bind,&quot;</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-                        &quot; or no --client/--pull/--nobind); not prob=
ing, using configured order&quot;,</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-                ce-&gt;remote, ce-&gt;remote_port);</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-            return;</span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">-        }</span><br><span style=3D=
"color: hsl(0, 100%, 40%);">-        if (ce-&gt;tls_auth_file || ce-&gt;tls=
_crypt_file || ce-&gt;tls_crypt_v2_file)</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-        {</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-            l-&gt;probed =3D true;</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-            msg(M_INFO, &quot;server-probe: %s:%s uses =
--tls-auth, --tls-crypt or --tls-crypt-v2;&quot;</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-                        &quot; not probing, usin=
g configured order&quot;,</span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-                ce-&gt;remote, ce-&gt;remote_port);</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-            return;</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-        }</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+        l-&gt;probed =3D true;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        return;</span><br><span>     }</s=
pan><br><span> </span><br><span>     struct gc_arena gc =3D gc_new();</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-    struct probe_run run =
=3D { =2Esd =3D { SOCKET_UNDEFINED, SOCKET_UNDEFINED } };</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    struct probe_run run =3D { =2Esoc=
ks =3D gc_malloc(sizeof(*run=2Esocks) * (size_t)l-&gt;len, true, &amp;gc) }=
;</span><br><span>     run=2Eprobes =3D gc_malloc(sizeof(*run=2Eprobes) * (=
size_t)l-&gt;len, true, &amp;gc);</span><br><span>     struct probe **probe=
_of =3D gc_malloc(sizeof(*probe_of) * (size_t)l-&gt;len, true, &amp;gc);</s=
pan><br><span>     struct probe_result *results =3D gc_malloc(sizeof(*resul=
ts) * (size_t)l-&gt;len, true, &amp;gc);</span><br><span> </span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-    /* Resolve every remote first, so =
only the address families in use get a</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-     * probe socket=2E ce-&gt;af honours a udp4/udp6 remot=
e, as the connection does=2E */</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-    bool need_af[PROBE_AF_COUNT] =3D { false, false };</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-    int beyond =3D 0; /* entries=
 not probed, as the wave is full */</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    /* Resolve every remote first, so only the probe socket=
s in use get opened=2E */</span><br><span>     for (int i =3D 0; i &lt; l-&=
gt;len; i++)</span><br><span>     {</span><br><span>         results[i]=2Ei=
ndex =3D i;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-        const struct connection=
_entry *ce =3D l-&gt;array[i];</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-        if (!probe_eligible(ce) || c-&gt;sig-&gt;signal_received)<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+        if (probe_el=
igible(l-&gt;array[i]) &amp;&amp; !c-&gt;sig-&gt;signal_received)</span><br=
><span>         {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    =
        continue;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    =
    }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        /* with =
--preresolve the address is already in the cache */</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-        const unsigned int flags =3D GETADD=
R_RESOLVE | GETADDR_TRY_ONCE | GETADDR_DATAGRAM;</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-        struct addrinfo *ai =3D NULL;</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-        const bool cached =3D ge=
t_cached_dns_entry(c-&gt;c1=2Edns_cache, ce-&gt;remote, ce-&gt;remote_port,=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-                     =
                            ce-&gt;af, flags, &amp;ai)</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-                            =3D=3D 0;</spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">-        if (!cached</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-            &amp;&amp; (open=
vpn_getaddrinfo(flags, ce-&gt;remote, ce-&gt;remote_port, 0, c-&gt;sig, ce-=
&gt;af, &amp;ai) !=3D 0</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-                || !ai))</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-        {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-       =
     msg(D_LOW, &quot;server-probe: %s:%s: could not resolve&quot;, ce-&gt;=
remote, ce-&gt;remote_port);</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-            continue;</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-        }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-     =
   /* the first address, as getaddrinfo() ordered them */</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-        if (ai-&gt;ai_family =3D=3D AF_=
INET || ai-&gt;ai_family =3D=3D AF_INET6)</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-        {</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-            probe_of[i] =3D probe_add(&amp;run, ai-&gt;ai_addr, (so=
cklen_t)ai-&gt;ai_addrlen);</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-            need_af[probe_af_index(ai-&gt;ai_family)] |=3D probe_of[i=
] !=3D NULL;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-         =
   beyond +=3D probe_of[i] =3D=3D NULL;</span><br><span style=3D"color: hsl=
(0, 100%, 40%);">-        }</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-        if (!cached)</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-        {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-       =
     freeaddrinfo(ai);</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+            probe_of[i] =3D probe_resolve_remote(c, l-&gt;array[i], &amp=
;run);</span><br><span>         }</span><br><span>     }</span><br><span> <=
/span><br><span>@@ -546,13 +682,15 @@</span><br><span> </span><br><span>   =
  if (c-&gt;sig-&gt;signal_received)</span><br><span>     {</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+        probe_sockets_close(&amp;ru=
n);</span><br><span>         gc_free(&amp;gc);</span><br><span>         ret=
urn; /* probe again after the restart */</span><br><span>     }</span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-    if (probe_sockets_open(&amp;r=
un, need_af, &amp;c-&gt;options) =3D=3D 0)</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    if (probe_sockets_open(&amp;run, &amp;c-&gt;opti=
ons) =3D=3D 0)</span><br><span>     {</span><br><span>         l-&gt;probed=
 =3D true;</span><br><span>         msg(M_INFO, &quot;server-probe: nothing=
 to probe; using configured order&quot;);</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+        probe_sockets_close(&amp;run);</span><br><spa=
n>         gc_free(&amp;gc);</span><br><span>         return;</span><br><sp=
an>     }</span><br><span>@@ -572,44 +710,10 @@</span><br><span>     }</spa=
n><br><span>     l-&gt;probed =3D true;</span><br><span> </span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-    /* Credit each entry with its probe=
&#39;s outcome and log it, while results[i]</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-     * still maps to array[i]=2E */</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-    int probed =3D 0, responded =3D 0, =
unprobed =3D 0;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    fo=
r (int i =3D 0; i &lt; l-&gt;len; i++)</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-    {</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-        const struct connection_entry *ce =3D l-&gt;array[i];</span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">-        const struct probe *p =3D =
probe_of[i];</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        i=
f (!p)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        {</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-            continue;</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-        }</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-        if (!p-&gt;sent)</span><br><spa=
n style=3D"color: hsl(0, 100%, 40%);">-        {</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-            unprobed++;</span><br><span style=3D=
"color: hsl(0, 100%, 40%);">-            continue;</span><br><span style=3D=
"color: hsl(0, 100%, 40%);">-        }</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-        probed++;</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-        if (p-&gt;answered)</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-        {</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-            results[i]=2Eresponded =3D true;</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-            results[i]=2Ereply =3D p-&gt;re=
ply;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-            respo=
nded++;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-            ms=
g(D_LOW, &quot;server-probe: %s:%s answered (priority %d, weight %d)&quot;,=
 ce-&gt;remote,</span><br><span style=3D"color: hsl(0, 100%, 40%);">-      =
          ce-&gt;remote_port, p-&gt;reply=2Epriority, p-&gt;reply=2Eweight)=
;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        }</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-        else</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-        {</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-            msg(D_LOW, &quot;server-probe: %s:%s did =
not answer&quot;, ce-&gt;remote, ce-&gt;remote_port);</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-        }</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-    }</span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-    if (unprobed || beyond)</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-    {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-      =
  msg(D_LOW, &quot;server-probe: %d remote(s) not probed (no usable socket,=
 or beyond %d probes)&quot;,</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-            unprobed + beyond, PROBE_WAVE_MAX);</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-    }</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-</span><br><span>     /* Rank best-first and reorder the c=
onnection list accordingly=2E Without a</span><br><span>      * round-trip =
time every responder is a candidate, so the margin is moot=2E */</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    int probed;</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    const int responded =3D probe_=
collect_results(l, &amp;run, probe_of, results, &amp;probed);</span><br><sp=
an>     probe_rank_results(results, l-&gt;len, -1, get_random);</span><br><=
span>     probe_apply_order(l, results, &amp;gc);</span><br><span> </span><=
br><span>diff --git a/src/openvpn/socket=2Ec b/src/openvpn/socket=2Ec</span=
><br><span>index e9f129f=2E=2E83bb9bc 100644</span><br><span>--- a/src/open=
vpn/socket=2Ec</span><br><span>+++ b/src/openvpn/socket=2Ec</span><br><span=
>@@ -1015,14 +1015,29 @@</span><br><span> }</span><br><span> </span><br><sp=
an> void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+link_socket=
_local_endpoint(const struct options *o, const struct connection_entry *ce,=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+                   =
        int sock_index, const char **host, const char **port)</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    *host =3D ce-&gt;local_list-&gt;array[sock_inde=
x]-&gt;local;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    *p=
ort =3D ce-&gt;local_list-&gt;array[sock_index]-&gt;port;</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    /* If --lport is specified in a client connection bl=
ock,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     * it takes=
 precedence over the global setting=2E */</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    if (o-&gt;mode =3D=3D MODE_POINT_TO_POINT &amp;&a=
mp; ce-&gt;local_port_defined)</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
     *port =3D ce-&gt;local_port;</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+void</span><br><span> link_socket_ini=
t_phase1(struct context *c, int sock_index, int mode)</span><br><span> {</s=
pan><br><span>     struct link_socket *sock =3D c-&gt;c2=2Elink_sockets[soc=
k_index];</span><br><span>     struct options *o =3D &amp;c-&gt;options;</s=
pan><br><span>     ASSERT(sock);</span><br><span> </span><br><span style=3D=
"color: hsl(0, 100%, 40%);">-    const char *host =3D o-&gt;ce=2Elocal_list=
-&gt;array[sock_index]-&gt;local;</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-    const char *port =3D o-&gt;ce=2Elocal_list-&gt;array[sock_i=
ndex]-&gt;port;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
const char *host, *port;</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    link_socket_local_endpoint(o, &amp;o-&gt;ce, sock_index, &amp;host=
, &amp;port);</span><br><span>     int proto =3D o-&gt;ce=2Elocal_list-&gt;=
array[sock_index]-&gt;proto;</span><br><span>     const char *remote_host =
=3D o-&gt;ce=2Eremote;</span><br><span>     const char *remote_port =3D o-&=
gt;ce=2Eremote_port;</span><br><span>@@ -1032,13 +1047,6 @@</span><br><span=
>         proto =3D o-&gt;ce=2Eproto;</span><br><span>     }</span><br><spa=
n> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-    /* If --lport =
is specified in a client connection block,</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-     * it takes precedence over the global setting=2E =
*/</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    if (o-&gt;mode =
=3D=3D MODE_POINT_TO_POINT &amp;&amp; o-&gt;ce=2Elocal_port_defined)</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-    {</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-        port =3D o-&gt;ce=2Elocal_port;</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-    }</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-</span><br><span>     if (c-&gt;mode =3D=
=3D CM_CHILD_TCP || c-&gt;mode =3D=3D CM_CHILD_UDP)</span><br><span>     {<=
/span><br><span>         struct link_socket *tmp_sock =3D NULL;</span><br><=
span>diff --git a/src/openvpn/socket=2Eh b/src/openvpn/socket=2Eh</span><br=
><span>index 75f8191=2E=2Ee782805 100644</span><br><span>--- a/src/openvpn/=
socket=2Eh</span><br><span>+++ b/src/openvpn/socket=2Eh</span><br><span>@@ =
-363,6 +363,16 @@</span><br><span> /*</span><br><span>  * Initialize link_s=
ocket object=2E</span><br><span>  */</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+struct options;</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+struct connection_entry;</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/=
**</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * The local addr=
ess and port that socket sock_index of a connection to ce</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+ * binds to, if ce-&gt;bind_local is =
set=2E The server probes bind alike=2E</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+ */</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+void link_socket_local_endpoint(const struct options *o, const struct co=
nnection_entry *ce,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
                                int sock_index, const char **host, const ch=
ar **port);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><=
br><span> void link_socket_init_phase1(struct context *c, int sock_index, i=
nt mode);</span><br><span> </span><br><span> void link_socket_init_phase2(s=
truct context *c, struct link_socket *sock);</span><br></pre><p>To view, vi=
sit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2420?usp=3Demail"=
>change 2420</a>=2E To unsubscribe, or for help writing mail filters, visit=
 <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</=
a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div =
itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><=
link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/24=
20?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></d=
iv>

<div style=3D"display:none"> Gerrit-MessageType: newpatchset </div>
<d=
iv style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"dis=
play:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerri=
t-Change-Id: I4dded6a840882d7753d71abb399e7ee4b69a959c </div>
<div style=3D=
"display:none"> Gerrit-Change-Number: 2420 </div>
<div style=3D"display:non=
e"> Gerrit-PatchSet: 5 </div>
<div style=3D"display:none"> Gerrit-Owner: Le=
v Stipakov &lt;lstipakov@gmail=2Ecom&gt; </div>
<div style=3D"display:none"=
> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<=
div style=3D"display:none"> Gerrit-Reviewer: Steffan Karger &lt;steffan@kar=
ger=2Eme&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &=
lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display=
:none"> Gerrit-Attention: Steffan Karger &lt;steffan@karger=2Eme&gt; </div>=

<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openv=
pn@rfc2549=2Eorg&gt; </div>

</body></html>
--7nnmvNe1B5I=--


--===============3681295864738909363==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============3681295864738909363==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============3681295864738909363==--

