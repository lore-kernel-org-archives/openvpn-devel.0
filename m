Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01760606A31D
	for <openvpn-devel@archiver.kernel.org>; Fri, 11 Dec 2026 14:14:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=aBlxcTZJ;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=b1oCWXD1;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=m/woC986;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=bK+fEa/3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=lNPoNv8PHA921rTfnFLEnd/khlUucCybecq83YjLjDQ=; b=aBlxcTZJymmMqtEMX3aHVJshGB
	CWWW4hphCdIUMGcANoHvx9RnNMi+3DgcOmeK/AFdc0oKnc96tMvB3l6IhG4KUKzxH/WPWdKNrkluC
	6XIZ2jD4bRparzlEJiHUX+cWxN810ph/WwM/S6i9DylM0GLaCb/vw/mN5q1qBaZrqVuw=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xc1O6-000000001rV-2xhb;
	Fri, 11 Dec 2026 14:14:18 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xc1O4-000000001rP-3HY8
 for openvpn-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 14:14:16 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=CAapbEq8NpmkooRYuqM50I5slrNNnd16JCCyaySJdjo=; b=b1oCWXD1oaLXnPhA4rfwX7Yewq
 QxE0zgQTkPgXbSnKF+T3Y+ZuvOH6eynjt5Oub1xeTamNaRZcYVi7jOk9lugY+R8oM4GG7KFovb+VM
 OyGtLsHS70c/2mYV8x4dUptAjHqOkaGSo0NtVgEa9LgA1zRiRE8ej3Ny3WkZKoHFWEdc=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=CAapbEq8NpmkooRYuqM50I5slrNNnd16JCCyaySJdjo=; b=m/woC9867Z9+kn3t/qoUA4Nvd1
 ZHPHFZZpHxiD0SwPpmB8YvXddkb31w8GONAkYNRGBXJHAJnEDF2tCDCs91OdLUTSrcpg0dHZoVXrf
 TT2w2DnoLZCiteHoHLbPDLm9vSsmVfcnke4t72P6Wuh0FIuXiRspBbO086+uNWkOt6ho=;
Received: from mail-ej1-f51.google.com ([209.85.218.51])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xc1O2-000000002a3-15x2 for openvpn-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 14:14:16 +0000
Received: by mail-ej1-f51.google.com with SMTP id
 a640c23a62f3a-c55d67e5a29so113738766b.3
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 11 Dec 2026 06:14:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796998448; x=1797603248; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=CAapbEq8NpmkooRYuqM50I5slrNNnd16JCCyaySJdjo=;
 b=bK+fEa/36PA0BS9oCjo5cUYHjHOo9KpZuAlHMiPNYn8z+xD9+YIMlLapwLFrudKdmr
 TKv0gSzMGMEeNP+PH8mLwnoDLc3TtxL7k+0PYHjL1kX7Iqu9JI4RckgCzavG6SfewqgU
 lWYQ+y01I1pMPLctfe2Bp4PBowJ2trUtD7L+24H9NEV41FLEE0kc3DilEspycXblIkeI
 jzNHXv9WTkf5h88dLK/qO9P5D4C1YkI4FAsNu/0zwYh0HNXQvR1WsKJ5Wj6RqDo3YgB9
 Lfgzo8TY9miWd8BtXgLDpt4lZPFPpASFO80EOXvFrfm3XNfhV/MV+7gXNbUmCeBbjAU1
 j0Jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796998448; x=1797603248;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=CAapbEq8NpmkooRYuqM50I5slrNNnd16JCCyaySJdjo=;
 b=dYvpiLJVrtR+x50Ez5zuqEqwWFGzrrDfidrfOmw6ZwP+nNxrFyZU8K0Av4Eahl2Zcr
 zhtDfnCSiF7UUgwWMhzA/dGc+IxV3Lufodz58HNF1mVCq8SlnK4pU2IuXH0KSUTIb7Av
 CnsCfKhtTfKCysRlqE0yzL/83jmwL8YfctQpmvPI1d5IgwW258lanh71QPk8594NY5QL
 9dWU1QxaJsP7ue+Xrn+PLD6ccHT6+RIWoPe5aBOnAqMzfAyk7reY7cyqSTaS0ATsK25O
 zwKiyhgrXuSHMxQgfC7AVSXfF5m/X3OfC0JZ60tA3ifg6WZeGaULgAZa520fY4OdlsON
 ybXA==
X-Gm-Message-State: AB4q+uGYt7gUbwUlePlmAKcfYgWmlkM4Id6eCbbdnAr7PV4HkbJ7INEV
 cLMUHj1q4J61BPOM9HrDlWO3LoFjh0pqgn0wvXVoBd0Xm6IXUTxlXH6hYxt7cLe2nJtWVNJW/9f
 bMSQCAWAdv5ET318RcFHmEY8OhnqGXK+jWHkuFfKWxrZM05im0+rtg88DU/+uiPS/Pn4dVWXQRT
 wjZdrjYw==
X-Gm-Gg: AZFdTZf2Yi8fS5Xi6HGX5hcyq/FsQLZ50sUOs5YCtPrau0Iiv3kOaDiiK1DuItV52QV
 zpbPgGKWhCMLdyprp6SpuFlowccMLHEa1T8HrDmJMUYKsNeTrDw1Pssd/WR6RFnE74mgB32nFxZ
 BTBwc9C1GVRo//ZgprxNLzGeOetMBgKcL3yuNsxGQ3yDkcwVXn5Z5U0RJ5Q0aneHZBODjhVaRzE
 QJHuSIw/WeJENeYjzX4M9Whh7q2jbGGd49D2HpfuoUukFIq7dUt1T6hCH/8wWuZd9cuQuImTPRx
 e95R2/ds/l7Qk3pXz+4aw2w1p29K036GIburoIpO4kcM74Ngu6+n9aeucSPMgRcoSqmdJnmaaLC
 fb+DnYRqAxs96YCvkgpH3HhVUKpPpQ4PdbUhpjk6Kc9o5hiG8Gd1jPasbHcfO6PGr9DVH6CnugW
 8zb9cjzjr/oC6LDa33iE8dugjXpDx7hdit1SwkFAmU1s3RhI2oJTHlq6kxWowB5B8Hlx9y/8gJS
 Uwd5KVV7kBWArdyhs6acFAaV/+MfL63hQSLtd4wOD2WWpXC9yWSOT9LrXusWM2n2ZKGe6zmrRBV
 j5svt1fXbGg+aN2t6hQWUWc94UD54LVXUqLho8ugS+WWPec5eNWO40IXyj2n7UgHQOjML8a8gFO
 H/gNS5nzdTQMB1RATK/DiNEz9IxU5xcg0RBQhGWzVahg7uVGihM5MgBSJztv7cjZehTERuCNJpR
 +3IgPpRMEHd7iRnGeeryNWi49D/bG7+55uTy8HyKTi7DcYPhvf5sprIGj+cw==
X-Received: by 2002:a17:907:1b16:b0:c54:e214:d303 with SMTP id
 a640c23a62f3a-c55d1171e3dmr201793366b.31.1796998446708; 
 Fri, 11 Dec 2026 06:14:06 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e33c7c4198sm5572265f8f.0.2026.12.11.06.14.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 06:14:06 -0800 (PST)
X-Google-Original-From: "Lev Stipakov (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 11 Dec 2026 14:14:06 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I4dded6a840882d7753d71abb399e7ee4b69a959c
X-Gerrit-Change-Number: 2420
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2420?usp=email>
X-Gerrit-Commit: a27822d0e32601ebe0588b155e822a7176c97f77
References: <gerrit.1796998439000.I4dded6a840882d7753d71abb399e7ee4b69a959c@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2OTk4NDM5MDAwLkk0ZGRlZDZhODQwODgyZDc3NTNkNzFhYmIzOTllN2VlNGI2OWE5NTljQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <424d864497b256ced50d8a292829978a663e835e-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xc1O2-000000002a3-15x2
Subject: [Openvpn-devel] [M] Change in openvpn[master]: probe: Bind probe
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
 openvpn-devel@lists.sourceforge.net
Cc: "Lev Stipakov \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============8925061027967837172=="
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============8925061027967837172==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="jwlTcJlXRWs="; charset=UTF-8

--jwlTcJlXRWs=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2420?usp=3Demail

to review the following change=2E
=


Change subject: probe: Bind probe sockets like the connection socket
=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

probe: Bind prob=
e sockets like the connection socket

Until now a remote whose connection s=
ocket binds locally (--local,
--lport, --bind, or by default for a client w=
ithout --client, --pull
or --nobind) disabled probing altogether, since the=
 probe would have
left from a different source than the connection=2E

Bind=
 each probe socket where link_socket_init_phase1() binds the
connection soc=
ket of the remotes it probes: the --local address, and
the connection block=
's --lport or else --local's port=2E The probe then
meets the same firewall=
 and NAT as the connection will=2E A --local
address also decides the famil=
y a remote resolves to, as it does for
the connection=2E There is now one p=
robe socket per address family and
local binding in use, and an address sha=
red by entries that bind
differently is probed from each=2E

The probe sock=
ets are closed before the connection socket binds the
same port=2E An IPv6 =
probe socket is IPv6-only: it only sends to IPv6
addresses, and so it does =
not also claim the port of an IPv4 probe
socket bound to the same port=2E

=
Change-Id: I4dded6a840882d7753d71abb399e7ee4b69a959c
Signed-off-by: Lev Sti=
pakov <lev@openvpn=2Enet>
---
M doc/man-sections/client-options=2Erst
M src=
/openvpn/probe_client=2Ec
2 files changed, 142 insertions(+), 80 deletions(=
-)



  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/20=
/2420/1

diff --git a/doc/man-sections/client-options=2Erst b/doc/man-secti=
ons/client-options=2Erst
index af68456=2E=2E692d9b1 100644
--- a/doc/man-se=
ctions/client-options=2Erst
+++ b/doc/man-sections/client-options=2Erst
@@ =
-615,9 +615,9 @@
 
   The probe is currently sent without control-channel w=
rapping, so it only
   works against a server configured without ``--tls-au=
th``,
-  ``--tls-crypt`` or ``--tls-crypt-v2``=2E Probing is skipped when a=
 remote
-  binds a local address (``--local``, ``--lport``, ``--bind``, or =
by
-  default without ``--client``, ``--pull`` or ``--nobind``)=2E
+  ``--t=
ls-crypt`` or ``--tls-crypt-v2``=2E A probe is sent from the local
+  addre=
ss and port the connection to that remote binds to (``--local``,
+  ``--lpo=
rt``, ``--bind``), if any=2E
 
   At most 32 addresses are probed; further =
remotes are not=2E The probes go
   out 5 ms apart and replies are collecte=
d until 50 ms after whichever came
diff --git a/src/openvpn/probe_client=2E=
c b/src/openvpn/probe_client=2Ec
index 39f8b81=2E=2E72818ee 100644
--- a/sr=
c/openvpn/probe_client=2Ec
+++ b/src/openvpn/probe_client=2Ec
@@ -63,11 +63=
,6 @@
  * their configured order behind the ones that answered=2E */
 #defi=
ne PROBE_WAVE_MAX 32
 
-/* One probe socket per address family in use=2E */=

-#define PROBE_AF_V4    0
-#define PROBE_AF_V6    1
-#define PROBE_AF_COUN=
T 2
-
 /* [opcode | key_id] [client session id] [probe request TLV] */
 #de=
fine PROBE_PACKET_LEN (1 + SID_SIZE + CTRL_MSG_TLV_HEADER_LEN + PROBE_REQUE=
ST_LEN)
 
@@ -76,24 +71,38 @@
 {
     struct openvpn_sockaddr dest;
     so=
cklen_t destlen;   /* 0: not resolved, not probed */
+    int sock;        =
    /* index into probe_run::socks */
     bool sent;           /* probed, =
by its own probe or one to the same address */
     uint64_t request_id; /*=
 of that probe; random, so a reply cannot be forged
                       =
    * without having seen the probe */
 };
 
+/* A probe socket, bound as t=
he connection socket of the remotes it probes
+ * would be: one per address=
 family and local address in use=2E */
+struct probe_socket
+{
+    socket_=
descriptor_t sd; /* SOCKET_UNDEFINED until opened, or if it failed */
+    =
int af;
+    bool bind;              /* the connection socket binds locally=
 */
+    const char *local_host; /* --local, or NULL for any address */
+  =
  const char *local_port; /* --lport or --local's port */
+    struct addri=
nfo *bind_addr;
+#ifdef TARGET_ANDROID
+    bool fd_protected; /* VPNServic=
e protect(), once per socket */
+#endif
+};
+
 struct probe_run
 {
-    soc=
ket_descriptor_t sd[PROBE_AF_COUNT]; /* SOCKET_UNDEFINED if that AF is unav=
ailable */
+    struct probe_socket *socks;
+    int n_socks;
     struct s=
ession_id client_sid;
     struct probe_request req;
     uint8_t packet[PR=
OBE_PACKET_LEN];
-    struct timeval last_send;          /* when the most r=
ecent probe went out */
-    struct timeval first_reply;        /* arrival =
of the first reply */
-    bool got_reply;                    /* first_repl=
y is set */
-    struct timeval window_end;         /* ceiling for the whol=
e run */
-#ifdef TARGET_ANDROID
-    bool fd_protected[PROBE_AF_COUNT]; /* =
VPNService protect(), once per socket */
-#endif
+    struct timeval last_s=
end;   /* when the most recent probe went out */
+    struct timeval first_=
reply; /* arrival of the first reply */
+    bool got_reply;             /*=
 first_reply is set */
+    struct timeval window_end;  /* ceiling for the =
whole run */
 };
 
 /* Windows schedules on a ~15=2E6 ms tick by default, s=
o a wait of 5 or 50 ms
@@ -145,14 +154,6 @@
     return (a->tv_sec !=3D b->=
tv_sec) ? (a->tv_sec < b->tv_sec) : (a->tv_usec < b->tv_usec);
 }
 
-/* af =
is an int so callers can pass addrinfo::ai_family without a narrowing
- * c=
onversion=2E */
-static int
-probe_af_index(int af)
-{
-    return (af =3D=
=3D AF_INET6) ? PROBE_AF_V6 : PROBE_AF_V4;
-}
-
 /* Can this entry be probe=
d? Only a direct UDP remote can answer=2E CE_DISABLED
  * entries are skipp=
ed by next_connection_entry(), so probing them would rank a
  * remote we a=
re never going to use=2E */
@@ -171,20 +172,20 @@
 static bool
 probe_send(=
struct probe_run *run, struct probe_target *t)
 {
-    const int af =3D pro=
be_af_index(t->dest=2Eaddr=2Esa=2Esa_family);
-    const socket_descriptor_=
t sd =3D run->sd[af];
+    struct probe_socket *ps =3D &run->socks[t->sock]=
;
+    const socket_descriptor_t sd =3D ps->sd;
     if (sd =3D=3D SOCKET_U=
NDEFINED)
     {
-        return false; /* family not probed, see probe_soc=
kets_open() */
+        return false; /* see probe_sockets_open() */
     }=

 #ifdef TARGET_ANDROID
     /* Keep the probe out of an active tunnel, as =
the connection socket is=2E
      * protect_fd_nonlocal() declines a local =
peer, so only a non-local one
      * actually protects the socket and may =
latch the flag=2E */
-    if (!run->fd_protected[af] && !addr_local(&t->des=
t=2Eaddr=2Esa))
+    if (!ps->fd_protected && !addr_local(&t->dest=2Eaddr=
=2Esa))
     {
         protect_fd_nonlocal(sd, &t->dest=2Eaddr=2Esa);
-   =
     run->fd_protected[af] =3D true;
+        ps->fd_protected =3D true;
  =
   }
 #endif
 
@@ -211,27 +212,58 @@
     return true;
 }
 
-/* Open a prob=
e socket for each address family in use, with the socket options
- * of the=
 connection socket=2E Returns the number of sockets opened=2E */
+/* Find t=
he probe socket for a remote of family af, bound like the connection
+ * so=
cket of ce, adding it if there is none yet=2E bind_addr is the resolved
+ *=
 local address; the socket takes it over or it is freed=2E */
 static int
-=
probe_sockets_open(struct probe_run *run, const bool need[PROBE_AF_COUNT], =
const struct options *o)
+probe_socket_for(struct probe_run *run, int af, c=
onst struct connection_entry *ce,
+                 const char *local_port,=
 struct addrinfo *bind_addr)
 {
-    static const int families[PROBE_AF_COU=
NT] =3D { AF_INET, AF_INET6 };
+    const char *local_host =3D ce->bind_loc=
al ? ce->local_list->array[0]->local : NULL;
+    for (int i =3D 0; i < run=
->n_socks; i++)
+    {
+        const struct probe_socket *ps =3D &run->soc=
ks[i];
+        if (ps->af =3D=3D af && ps->bind =3D=3D ce->bind_local
+   =
         && (ps->local_host =3D=3D local_host || string_defined_equal(ps->l=
ocal_host, local_host))
+            && (ps->local_port =3D=3D local_port |=
| string_defined_equal(ps->local_port, local_port)))
+        {
+          =
  if (bind_addr)
+            {
+                freeaddrinfo(bind_addr);
+=
            }
+            return i;
+        }
+    }
+    run->socks[run-=
>n_socks] =3D (struct probe_socket){ =2Esd =3D SOCKET_UNDEFINED,
+         =
                                             =2Eaf =3D af,
+               =
                                       =2Ebind =3D ce->bind_local,
+       =
                                               =2Elocal_host =3D local_host=
,
+                                                      =2Elocal_port =3D =
local_port,
+                                                      =2Ebind_=
addr =3D bind_addr };
+    return run->n_socks++;
+}
+
+/* Open the probe s=
ockets, with the socket options of the connection socket=2E
+ * An IPv6 one=
 is IPv6-only: it only sends to IPv6 addresses, and so it does not
+ * also=
 claim the IPv4 port of an IPv4 one bound to the same port=2E Returns the
+=
 * number of sockets opened=2E */
+static int
+probe_sockets_open(struct pr=
obe_run *run, const struct options *o)
+{
     const struct socket_buffer_s=
ize sbs =3D { =2Ercvbuf =3D o->rcvbuf, =2Esndbuf =3D o->sndbuf };
     int =
opened =3D 0;
 
-    for (int i =3D 0; i < PROBE_AF_COUNT; i++)
+    for (i=
nt i =3D 0; i < run->n_socks; i++)
     {
-        if (!need[i])
+        s=
truct probe_socket *ps =3D &run->socks[i];
+        ps->sd =3D create_socke=
t_udp_configured((sa_family_t)ps->af, o->sockflags, &sbs, o->mark,
+       =
                                       o->bind_dev, ps->bind_addr, ps->af =
=3D=3D AF_INET6, true);
+        if (ps->sd =3D=3D SOCKET_UNDEFINED)
      =
   {
-            continue;
-        }
-        run->sd[i] =3D create_socke=
t_udp_configured((sa_family_t)families[i], o->sockflags, &sbs,
-           =
                                       o->mark, o->bind_dev, NULL, false, t=
rue);
-        if (run->sd[i] =3D=3D SOCKET_UNDEFINED)
-        {
-        =
    msg(D_LOW, "server-probe: no usable %s socket, not probing %s remotes",=

-                addr_family_name(families[i]), addr_family_name(families[=
i]));
+            msg(D_LOW, "server-probe: no usable %s socket%s%s%s%s, n=
ot probing its remotes",
+                addr_family_name(ps->af), ps->bin=
d ? " bound to " : "",
+                ps->bind ? np(ps->local_host) : "",=
 ps->bind ? ":" : "",
+                ps->bind ? np(ps->local_port) : "");=

             continue;
         }
         opened++;
@@ -242,12 +274,18 @@=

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
+        }
+        if (ps->bin=
d_addr)
+        {
+            freeaddrinfo(ps->bind_addr);
+            p=
s->bind_addr =3D NULL;
         }
     }
 }
@@ -308,14 +346,15 @@
         =
fd_set readfds;
         FD_ZERO(&readfds);
         socket_descriptor_t ma=
xsd =3D 0;
-        for (int i =3D 0; i < PROBE_AF_COUNT; i++)
+        for=
 (int i =3D 0; i < run->n_socks; i++)
         {
-            if (run->sd[i=
] !=3D SOCKET_UNDEFINED)
+            const socket_descriptor_t sd =3D run-=
>socks[i]=2Esd;
+            if (sd !=3D SOCKET_UNDEFINED)
             {
-=
                openvpn_fd_set(run->sd[i], &readfds);
-                if (=
run->sd[i] > maxsd)
+                openvpn_fd_set(sd, &readfds);
+       =
         if (sd > maxsd)
                 {
-                    maxsd =3D =
run->sd[i];
+                    maxsd =3D sd;
                 }
         =
    }
         }
@@ -324,9 +363,10 @@
             return; /* deadline reac=
hed, or error */
         }
 
-        for (int i =3D 0; i < PROBE_AF_COUNT=
; i++)
+        for (int i =3D 0; i < run->n_socks; i++)
         {
-      =
      if (run->sd[i] =3D=3D SOCKET_UNDEFINED || !FD_ISSET(run->sd[i], &read=
fds))
+            const socket_descriptor_t sd =3D run->socks[i]=2Esd;
+  =
          if (sd =3D=3D SOCKET_UNDEFINED || !FD_ISSET(sd, &readfds))
      =
       {
                 continue;
             }
@@ -336,7 +376,7 @@
    =
         uint8_t data[TLS_CHANNEL_BUF_SIZE + 1];
             struct openvp=
n_sockaddr from;
             socklen_t fromlen =3D sizeof(from);
-        =
    int len =3D (int)recvfrom(run->sd[i], (char *)data, (int)sizeof(data), =
0,
+            int len =3D (int)recvfrom(sd, (char *)data, (int)sizeof(dat=
a), 0,
                                     (struct sockaddr *)&from, &from=
len);
             if (len > 0 && len <=3D TLS_CHANNEL_BUF_SIZE)
          =
   {
@@ -361,12 +401,16 @@
         {
             continue;
         }
-  =
      /* An address several entries resolve to is probed once; the others
-=
         * share its probe and its reply, which may already be in=2E */
+  =
      /* An address several entries resolve to, from the same socket, is
+ =
        * probed once; the others share its probe and its reply, which may
=
+         * already be in=2E */
         int owner =3D -1;
         for (in=
t j =3D 0; j < i && owner < 0; j++)
         {
-            owner =3D (targ=
ets[j]=2Esent && addr_port_match(&targets[j]=2Edest, &targets[i]=2Edest)) ?=
 j : -1;
+            owner =3D (targets[j]=2Esent && targets[j]=2Esock =3D=
=3D targets[i]=2Esock
+                     && addr_port_match(&targets[j]=
=2Edest, &targets[i]=2Edest))
+                        ? j
+               =
         : -1;
         }
         if (owner >=3D 0)
         {
@@ -446,28 =
+490,13 @@
         return; /* nothing to choose between */
     }
 
-    /=
* The probe sockets are not bound to a local address yet, so a remote whose=

-     * connection socket is would be probed from a different source=2E */=

-    for (int i =3D 0; i < l->len; i++)
-    {
-        const struct conne=
ction_entry *ce =3D l->array[i];
-        if (probe_eligible(ce) && ce->bin=
d_local)
-        {
-            msg(M_INFO, "server-probe: %s:%s binds a l=
ocal address (--local, --lport, --bind,"
-                        " or no -=
-client/--nobind); not probing, using configured order",
-                c=
e->remote, ce->remote_port);
-            return;
-        }
-    }
-
     =
struct gc_arena gc =3D gc_new();
-    struct probe_run run =3D { =2Esd =3D =
{ SOCKET_UNDEFINED, SOCKET_UNDEFINED } };
+    struct probe_run run =3D { =
=2Esocks =3D gc_malloc(sizeof(*run=2Esocks) * (size_t)l->len, true, &gc) };=

     struct probe_target *targets =3D gc_malloc(sizeof(*targets) * (size_t=
)l->len, true, &gc);
     struct probe_result *results =3D gc_malloc(sizeof=
(*results) * (size_t)l->len, true, &gc);
 
-    /* Resolve every remote fir=
st, so only the address families in use get a
-     * probe socket=2E ce->a=
f honours a udp4/udp6 remote, as the connection does=2E */
-    bool need_a=
f[PROBE_AF_COUNT] =3D { false, false };
+    /* Resolve every remote first,=
 so only the sockets in use get opened=2E
+     * ce->af honours a udp4/udp=
6 remote, as the connection does=2E */
     for (int i =3D 0; i < l->len; i=
++)
     {
         results[i]=2Eindex =3D i;
@@ -477,18 +506,49 @@
       =
  {
             continue;
         }
+
+        /* Bind where the connecti=
on socket will (link_socket_init_phase1()):
+         * the probe then leav=
es from the address and port the connection
+         * does, so it meets t=
he same firewall and NAT=2E A --local address
+         * also decides the =
family the remote resolves to=2E */
+        int af =3D ce->af;
+        co=
nst char *local_port =3D NULL;
+        struct addrinfo *bind_addr =3D NULL=
;
+        if (ce->bind_local)
+        {
+            const char *local_ho=
st =3D ce->local_list->array[0]->local;
+            local_port =3D ce->loc=
al_port_defined ? ce->local_port : ce->local_list->array[0]->port;
+       =
     if (openvpn_getaddrinfo(GETADDR_RESOLVE | GETADDR_TRY_ONCE | GETADDR_D=
ATAGRAM
+                                        | GETADDR_PASSIVE,
+      =
                              local_host, local_port, 0, c->sig, af, &bind_=
addr)
+                !=3D 0)
+            {
+                msg(D_LOW, "=
server-probe: %s:%s: could not resolve local address %s:%s",
+             =
       ce->remote, ce->remote_port, np(local_host), np(local_port));
+     =
           continue;
+            }
+            if (local_host)
+         =
   {
+                af =3D bind_addr->ai_family;
+            }
+        =
}
+
         struct addrinfo *ai =3D NULL;
         int status =3D openvpn_=
getaddrinfo(GETADDR_RESOLVE | GETADDR_TRY_ONCE | GETADDR_DATAGRAM,
-       =
                                  ce->remote, ce->remote_port, 0, c->sig, c=
e->af, &ai);
+                                         ce->remote, ce->remo=
te_port, 0, c->sig, af, &ai);
         if (status !=3D 0 || !ai)
         {=

             msg(D_LOW, "server-probe: %s:%s: could not resolve", ce->remo=
te, ce->remote_port);
+            if (bind_addr)
+            {
+         =
       freeaddrinfo(bind_addr);
+            }
             continue;
     =
    }
         /* the first address, as getaddrinfo() ordered them */
     =
    memcpy(&targets[i]=2Edest, ai->ai_addr, ai->ai_addrlen);
         targe=
ts[i]=2Edestlen =3D (socklen_t)ai->ai_addrlen;
-        need_af[probe_af_in=
dex(ai->ai_family)] =3D true;
+        targets[i]=2Esock =3D probe_socket_f=
or(&run, ai->ai_family, ce, local_port, bind_addr);
         freeaddrinfo(a=
i);
     }
 
@@ -502,9 +562,10 @@
     run=2Ereq =3D (struct probe_request)=
{ =2Etimestamp =3D (uint64_t)now,
                                       =
=2Eflags =3D PROBE_REQUEST_FLAG_PROBE_ONLY };
 
-    if (c->sig->signal_rec=
eived || probe_sockets_open(&run, need_af, &c->options) =3D=3D 0)
+    if (=
c->sig->signal_received || probe_sockets_open(&run, &c->options) =3D=3D 0)
=
     {
         msg(D_LOW, "server-probe: nothing to probe; using configure=
d order");
+        probe_sockets_close(&run);
         gc_free(&gc);
     =
    return;
     }
@@ -543,7 +604,8 @@
     }
     if (unprobed)
     {
-  =
      msg(D_LOW, "server-probe: %d remote(s) not probed (at most %d probes)=
", unprobed,
+        msg(D_LOW, "server-probe: %d remote(s) not probed (no=
 usable socket, or beyond %d probes)",
+            unprobed,
             =
PROBE_WAVE_MAX);
     }
 

-- 
To view, visit https://gerrit=2Eopenvpn=2Ene=
t/c/openvpn/+/2420?usp=3Demail
To unsubscribe, or for help writing mail fil=
ters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-Mes=
sageType: newchange
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Ch=
ange-Id: I4dded6a840882d7753d71abb399e7ee4b69a959c
Gerrit-Change-Number: 24=
20
Gerrit-PatchSet: 1
Gerrit-Owner: Lev Stipakov <lstipakov@gmail=2Ecom>
Ge=
rrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn=
-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Arne Sch=
wabe <arne-openvpn@rfc2549=2Eorg>

--jwlTcJlXRWs=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Lev Stipakov would like Arne =
Schwabe to <strong>review</strong> this change=2E
</p><p><a href=3D"https:/=
/gerrit=2Eopenvpn=2Enet/c/openvpn/+/2420?usp=3Demail">View Change</a></p><p=
re class=3D"blocks" style=3D"font-family: monospace,monospace; white-space:=
 pre-wrap;">probe: Bind probe sockets like the connection socket<br><br>Unt=
il now a remote whose connection socket binds locally (--local,<br>--lport,=
 --bind, or by default for a client without --client, --pull<br>or --nobind=
) disabled probing altogether, since the probe would have<br>left from a di=
fferent source than the connection=2E<br><br>Bind each probe socket where l=
ink_socket_init_phase1() binds the<br>connection socket of the remotes it p=
robes: the --local address, and<br>the connection block&#39;s --lport or el=
se --local&#39;s port=2E The probe then<br>meets the same firewall and NAT =
as the connection will=2E A --local<br>address also decides the family a re=
mote resolves to, as it does for<br>the connection=2E There is now one prob=
e socket per address family and<br>local binding in use, and an address sha=
red by entries that bind<br>differently is probed from each=2E<br><br>The p=
robe sockets are closed before the connection socket binds the<br>same port=
=2E An IPv6 probe socket is IPv6-only: it only sends to IPv6<br>addresses, =
and so it does not also claim the port of an IPv4 probe<br>socket bound to =
the same port=2E<br><br>Change-Id: I4dded6a840882d7753d71abb399e7ee4b69a959=
c<br>Signed-off-by: Lev Stipakov &lt;lev@openvpn=2Enet&gt;<br>---<br>M doc/=
man-sections/client-options=2Erst<br>M src/openvpn/probe_client=2Ec<br>2 fi=
les changed, 142 insertions(+), 80 deletions(-)<br><br></pre><pre class=3D"=
blocks" style=3D"font-family: monospace,monospace; white-space: pre-wrap;">=
git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/20/2420/1<=
/pre><pre style=3D"font-family: monospace,monospace; white-space: pre-wrap;=
"><span>diff --git a/doc/man-sections/client-options=2Erst b/doc/man-sectio=
ns/client-options=2Erst</span><br><span>index af68456=2E=2E692d9b1 100644</=
span><br><span>--- a/doc/man-sections/client-options=2Erst</span><br><span>=
+++ b/doc/man-sections/client-options=2Erst</span><br><span>@@ -615,9 +615,=
9 @@</span><br><span> </span><br><span>   The probe is currently sent witho=
ut control-channel wrapping, so it only</span><br><span>   works against a =
server configured without ``--tls-auth``,</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-  ``--tls-crypt`` or ``--tls-crypt-v2``=2E Probing is s=
kipped when a remote</span><br><span style=3D"color: hsl(0, 100%, 40%);">- =
 binds a local address (``--local``, ``--lport``, ``--bind``, or by</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-  default without ``--client`=
`, ``--pull`` or ``--nobind``)=2E</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+  ``--tls-crypt`` or ``--tls-crypt-v2``=2E A probe is sent fr=
om the local</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  addre=
ss and port the connection to that remote binds to (``--local``,</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+  ``--lport``, ``--bind``), if=
 any=2E</span><br><span> </span><br><span>   At most 32 addresses are probe=
d; further remotes are not=2E The probes go</span><br><span>   out 5 ms apa=
rt and replies are collected until 50 ms after whichever came</span><br><sp=
an>diff --git a/src/openvpn/probe_client=2Ec b/src/openvpn/probe_client=2Ec=
</span><br><span>index 39f8b81=2E=2E72818ee 100644</span><br><span>--- a/sr=
c/openvpn/probe_client=2Ec</span><br><span>+++ b/src/openvpn/probe_client=
=2Ec</span><br><span>@@ -63,11 +63,6 @@</span><br><span>  * their configure=
d order behind the ones that answered=2E */</span><br><span> #define PROBE_=
WAVE_MAX 32</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, =
40%);">-/* One probe socket per address family in use=2E */</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-#define PROBE_AF_V4    0</span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">-#define PROBE_AF_V6    1</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-#define PROBE_AF_COUNT 2</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span> /* [opcode=
 | key_id] [client session id] [probe request TLV] */</span><br><span> #def=
ine PROBE_PACKET_LEN (1 + SID_SIZE + CTRL_MSG_TLV_HEADER_LEN + PROBE_REQUES=
T_LEN)</span><br><span> </span><br><span>@@ -76,24 +71,38 @@</span><br><spa=
n> {</span><br><span>     struct openvpn_sockaddr dest;</span><br><span>   =
  socklen_t destlen;   /* 0: not resolved, not probed */</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    int sock;            /* index into=
 probe_run::socks */</span><br><span>     bool sent;           /* probed, b=
y its own probe or one to the same address */</span><br><span>     uint64_t=
 request_id; /* of that probe; random, so a reply cannot be forged</span><b=
r><span>                           * without having seen the probe */</span=
><br><span> };</span><br><span> </span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+/* A probe socket, bound as the connection socket of the remot=
es it probes</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * woul=
d be: one per address family and local address in use=2E */</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+struct probe_socket</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    socket_descriptor_t sd; /* SOCKET_UNDEFINED until=
 opened, or if it failed */</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    int af;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    bool bind;              /* the connection socket binds locally */</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    const char *local_hos=
t; /* --local, or NULL for any address */</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    const char *local_port; /* --lport or --local&#39=
;s port */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struc=
t addrinfo *bind_addr;</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+#ifdef TARGET_ANDROID</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    bool fd_protected; /* VPNService protect(), once per socket */</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+};</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+</span><br><span> struct probe_run</span><br><span> {=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    socket_descriptor=
_t sd[PROBE_AF_COUNT]; /* SOCKET_UNDEFINED if that AF is unavailable */</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct probe_socket=
 *socks;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    int n_s=
ocks;</span><br><span>     struct session_id client_sid;</span><br><span>  =
   struct probe_request req;</span><br><span>     uint8_t packet[PROBE_PACK=
ET_LEN];</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    struct ti=
meval last_send;          /* when the most recent probe went out */</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-    struct timeval first_repl=
y;        /* arrival of the first reply */</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-    bool got_reply;                    /* first_reply =
is set */</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    struct t=
imeval window_end;         /* ceiling for the whole run */</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-#ifdef TARGET_ANDROID</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-    bool fd_protected[PROBE_AF_COUNT];=
 /* VPNService protect(), once per socket */</span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-#endif</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    struct timeval last_send;   /* when the most recent probe wen=
t out */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct =
timeval first_reply; /* arrival of the first reply */</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    bool got_reply;             /* first_=
reply is set */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
struct timeval window_end;  /* ceiling for the whole run */</span><br><span=
> };</span><br><span> </span><br><span> /* Windows schedules on a ~15=2E6 m=
s tick by default, so a wait of 5 or 50 ms</span><br><span>@@ -145,14 +154,=
6 @@</span><br><span>     return (a-&gt;tv_sec !=3D b-&gt;tv_sec) ? (a-&gt;=
tv_sec &lt; b-&gt;tv_sec) : (a-&gt;tv_usec &lt; b-&gt;tv_usec);</span><br><=
span> }</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-/* af is an int so callers can pass addrinfo::ai_family without a narro=
wing</span><br><span style=3D"color: hsl(0, 100%, 40%);">- * conversion=2E =
*/</span><br><span style=3D"color: hsl(0, 100%, 40%);">-static int</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-probe_af_index(int af)</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-{</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-    return (af =3D=3D AF_INET6) ? PROBE_AF_V6 : P=
ROBE_AF_V4;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-}</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span> /* Can this =
entry be probed? Only a direct UDP remote can answer=2E CE_DISABLED</span><=
br><span>  * entries are skipped by next_connection_entry(), so probing the=
m would rank a</span><br><span>  * remote we are never going to use=2E */</=
span><br><span>@@ -171,20 +172,20 @@</span><br><span> static bool</span><br=
><span> probe_send(struct probe_run *run, struct probe_target *t)</span><br=
><span> {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    const in=
t af =3D probe_af_index(t-&gt;dest=2Eaddr=2Esa=2Esa_family);</span><br><spa=
n style=3D"color: hsl(0, 100%, 40%);">-    const socket_descriptor_t sd =3D=
 run-&gt;sd[af];</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 struct probe_socket *ps =3D &amp;run-&gt;socks[t-&gt;sock];</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    const socket_descriptor_t sd =
=3D ps-&gt;sd;</span><br><span>     if (sd =3D=3D SOCKET_UNDEFINED)</span><=
br><span>     {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-      =
  return false; /* family not probed, see probe_sockets_open() */</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+        return false; /* see =
probe_sockets_open() */</span><br><span>     }</span><br><span> #ifdef TARG=
ET_ANDROID</span><br><span>     /* Keep the probe out of an active tunnel, =
as the connection socket is=2E</span><br><span>      * protect_fd_nonlocal(=
) declines a local peer, so only a non-local one</span><br><span>      * ac=
tually protects the socket and may latch the flag=2E */</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-    if (!run-&gt;fd_protected[af] &amp;&a=
mp; !addr_local(&amp;t-&gt;dest=2Eaddr=2Esa))</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    if (!ps-&gt;fd_protected &amp;&amp; !addr_loc=
al(&amp;t-&gt;dest=2Eaddr=2Esa))</span><br><span>     {</span><br><span>   =
      protect_fd_nonlocal(sd, &amp;t-&gt;dest=2Eaddr=2Esa);</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-        run-&gt;fd_protected[af] =3D =
true;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        ps-&gt=
;fd_protected =3D true;</span><br><span>     }</span><br><span> #endif</spa=
n><br><span> </span><br><span>@@ -211,27 +212,58 @@</span><br><span>     re=
turn true;</span><br><span> }</span><br><span> </span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-/* Open a probe socket for each address family in=
 use, with the socket options</span><br><span style=3D"color: hsl(0, 100%, =
40%);">- * of the connection socket=2E Returns the number of sockets opened=
=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* Find the p=
robe socket for a remote of family af, bound like the connection</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+ * socket of ce, adding it if =
there is none yet=2E bind_addr is the resolved</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+ * local address; the socket takes it over or it=
 is freed=2E */</span><br><span> static int</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-probe_sockets_open(struct probe_run *run, const bool =
need[PROBE_AF_COUNT], const struct options *o)</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+probe_socket_for(struct probe_run *run, int af, =
const struct connection_entry *ce,</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+                 const char *local_port, struct addrinfo *bi=
nd_addr)</span><br><span> {</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-    static const int families[PROBE_AF_COUNT] =3D { AF_INET, AF_INET6=
 };</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    const char *=
local_host =3D ce-&gt;bind_local ? ce-&gt;local_list-&gt;array[0]-&gt;local=
 : NULL;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    for (in=
t i =3D 0; i &lt; run-&gt;n_socks; i++)</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+        const struct probe_socket *ps =3D &amp;run-&gt;socks[i];</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+        if (ps-&gt;af =
=3D=3D af &amp;&amp; ps-&gt;bind =3D=3D ce-&gt;bind_local</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+            &amp;&amp; (ps-&gt;local_=
host =3D=3D local_host || string_defined_equal(ps-&gt;local_host, local_hos=
t))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            &amp=
;&amp; (ps-&gt;local_port =3D=3D local_port || string_defined_equal(ps-&gt;=
local_port, local_port)))</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+        {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
        if (bind_addr)</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+            {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
             freeaddrinfo(bind_addr);</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+            }</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+            return i;</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+        }</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    run-&g=
t;socks[run-&gt;n_socks] =3D (struct probe_socket){ =2Esd =3D SOCKET_UNDEFI=
NED,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+               =
                                       =2Eaf =3D af,</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+                                         =
             =2Ebind =3D ce-&gt;bind_local,</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+                                                   =
   =2Elocal_host =3D local_host,</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+                                                      =2Elocal=
_port =3D local_port,</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+                                                      =2Ebind_addr =3D bi=
nd_addr };</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    retur=
n run-&gt;n_socks++;</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+/* Open the probe sockets, with the =
socket options of the connection socket=2E</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+ * An IPv6 one is IPv6-only: it only sends to IPv6 a=
ddresses, and so it does not</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+ * also claim the IPv4 port of an IPv4 one bound to the same port=
=2E Returns the</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * n=
umber of sockets opened=2E */</span><br><span style=3D"color: hsl(120, 100%=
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
olor: hsl(120, 100%, 40%);">+        ps-&gt;sd =3D create_socket_udp_config=
ured((sa_family_t)ps-&gt;af, o-&gt;sockflags, &amp;sbs, o-&gt;mark,</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+                           =
                   o-&gt;bind_dev, ps-&gt;bind_addr, ps-&gt;af =3D=3D AF_IN=
ET6, true);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
if (ps-&gt;sd =3D=3D SOCKET_UNDEFINED)</span><br><span>         {</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-            continue;</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-        }</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-        run-&gt;sd[i] =3D create_socket_udp=
_configured((sa_family_t)families[i], o-&gt;sockflags, &amp;sbs,</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-                                =
                  o-&gt;mark, o-&gt;bind_dev, NULL, false, true);</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-        if (run-&gt;sd[i] =3D=
=3D SOCKET_UNDEFINED)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
        {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-            =
msg(D_LOW, &quot;server-probe: no usable %s socket, not probing %s remotes&=
quot;,</span><br><span style=3D"color: hsl(0, 100%, 40%);">-               =
 addr_family_name(families[i]), addr_family_name(families[i]));</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+            msg(D_LOW, &quot;se=
rver-probe: no usable %s socket%s%s%s%s, not probing its remotes&quot;,</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+                addr_fa=
mily_name(ps-&gt;af), ps-&gt;bind ? &quot; bound to &quot; : &quot;&quot;,<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+                ps-&=
gt;bind ? np(ps-&gt;local_host) : &quot;&quot;, ps-&gt;bind ? &quot;:&quot;=
 : &quot;&quot;,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
             ps-&gt;bind ? np(ps-&gt;local_port) : &quot;&quot;);</span><br=
><span>             continue;</span><br><span>         }</span><br><span>  =
       opened++;</span><br><span>@@ -242,12 +274,18 @@</span><br><span> sta=
tic void</span><br><span> probe_sockets_close(struct probe_run *run)</span>=
<br><span> {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    for (=
int i =3D 0; i &lt; PROBE_AF_COUNT; i++)</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    for (int i =3D 0; i &lt; run-&gt;n_socks; i++)</sp=
an><br><span>     {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-  =
      if (run-&gt;sd[i] !=3D SOCKET_UNDEFINED)</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+        struct probe_socket *ps =3D &amp;run-&gt=
;socks[i];</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        i=
f (ps-&gt;sd !=3D SOCKET_UNDEFINED)</span><br><span>         {</span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">-            openvpn_close_socket(r=
un-&gt;sd[i]);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-       =
     run-&gt;sd[i] =3D SOCKET_UNDEFINED;</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+            openvpn_close_socket(ps-&gt;sd);</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+            ps-&gt;sd =3D SOC=
KET_UNDEFINED;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
   }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        if (ps-=
&gt;bind_addr)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
   {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            fre=
eaddrinfo(ps-&gt;bind_addr);</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+            ps-&gt;bind_addr =3D NULL;</span><br><span>         }<=
/span><br><span>     }</span><br><span> }</span><br><span>@@ -308,14 +346,1=
5 @@</span><br><span>         fd_set readfds;</span><br><span>         FD_Z=
ERO(&amp;readfds);</span><br><span>         socket_descriptor_t maxsd =3D 0=
;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        for (int i =
=3D 0; i &lt; PROBE_AF_COUNT; i++)</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+        for (int i =3D 0; i &lt; run-&gt;n_socks; i++)</span=
><br><span>         {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
            if (run-&gt;sd[i] !=3D SOCKET_UNDEFINED)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+            const socket_descriptor_t sd =
=3D run-&gt;socks[i]=2Esd;</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+            if (sd !=3D SOCKET_UNDEFINED)</span><br><span>          =
   {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-                o=
penvpn_fd_set(run-&gt;sd[i], &amp;readfds);</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-                if (run-&gt;sd[i] &gt; maxsd)</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+                openvpn_fd_=
set(sd, &amp;readfds);</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+                if (sd &gt; maxsd)</span><br><span>                 {</s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">-                    maxs=
d =3D run-&gt;sd[i];</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+                    maxsd =3D sd;</span><br><span>                 }</span=
><br><span>             }</span><br><span>         }</span><br><span>@@ -32=
4,9 +363,10 @@</span><br><span>             return; /* deadline reached, or=
 error */</span><br><span>         }</span><br><span> </span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-        for (int i =3D 0; i &lt; PROBE_AF_=
COUNT; i++)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
for (int i =3D 0; i &lt; run-&gt;n_socks; i++)</span><br><span>         {</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-            if (run-&gt=
;sd[i] =3D=3D SOCKET_UNDEFINED || !FD_ISSET(run-&gt;sd[i], &amp;readfds))</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+            const soc=
ket_descriptor_t sd =3D run-&gt;socks[i]=2Esd;</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+            if (sd =3D=3D SOCKET_UNDEFINED || !F=
D_ISSET(sd, &amp;readfds))</span><br><span>             {</span><br><span> =
                continue;</span><br><span>             }</span><br><span>@@=
 -336,7 +376,7 @@</span><br><span>             uint8_t data[TLS_CHANNEL_BUF=
_SIZE + 1];</span><br><span>             struct openvpn_sockaddr from;</spa=
n><br><span>             socklen_t fromlen =3D sizeof(from);</span><br><spa=
n style=3D"color: hsl(0, 100%, 40%);">-            int len =3D (int)recvfro=
m(run-&gt;sd[i], (char *)data, (int)sizeof(data), 0,</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+            int len =3D (int)recvfrom(sd,=
 (char *)data, (int)sizeof(data), 0,</span><br><span>                      =
               (struct sockaddr *)&amp;from, &amp;fromlen);</span><br><span=
>             if (len &gt; 0 &amp;&amp; len &lt;=3D TLS_CHANNEL_BUF_SIZE)</=
span><br><span>             {</span><br><span>@@ -361,12 +401,16 @@</span><=
br><span>         {</span><br><span>             continue;</span><br><span>=
         }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        /* =
An address several entries resolve to is probed once; the others</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-         * share its probe and i=
ts reply, which may already be in=2E */</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+        /* An address several entries resolve to, from =
the same socket, is</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
         * probed once; the others share its probe and its reply, which may=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+         * already =
be in=2E */</span><br><span>         int owner =3D -1;</span><br><span>    =
     for (int j =3D 0; j &lt; i &amp;&amp; owner &lt; 0; j++)</span><br><sp=
an>         {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        =
    owner =3D (targets[j]=2Esent &amp;&amp; addr_port_match(&amp;targets[j]=
=2Edest, &amp;targets[i]=2Edest)) ? j : -1;</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+            owner =3D (targets[j]=2Esent &amp;&amp;=
 targets[j]=2Esock =3D=3D targets[i]=2Esock</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+                     &amp;&amp; addr_port_match(&am=
p;targets[j]=2Edest, &amp;targets[i]=2Edest))</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+                        ? j</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+                        : -1;</span><br><=
span>         }</span><br><span>         if (owner &gt;=3D 0)</span><br><sp=
an>         {</span><br><span>@@ -446,28 +490,13 @@</span><br><span>       =
  return; /* nothing to choose between */</span><br><span>     }</span><br>=
<span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-    /* The pro=
be sockets are not bound to a local address yet, so a remote whose</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-     * connection socket is wo=
uld be probed from a different source=2E */</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-    for (int i =3D 0; i &lt; l-&gt;len; i++)</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-    {</span><br><span style=3D=
"color: hsl(0, 100%, 40%);">-        const struct connection_entry *ce =3D =
l-&gt;array[i];</span><br><span style=3D"color: hsl(0, 100%, 40%);">-      =
  if (probe_eligible(ce) &amp;&amp; ce-&gt;bind_local)</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-        {</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-            msg(M_INFO, &quot;server-probe: %s:%s bind=
s a local address (--local, --lport, --bind,&quot;</span><br><span style=3D=
"color: hsl(0, 100%, 40%);">-                        &quot; or no --client/=
--nobind); not probing, using configured order&quot;,</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-                ce-&gt;remote, ce-&gt;remot=
e_port);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-            r=
eturn;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        }</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-    }</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-</span><br><span>     struct gc_arena gc =
=3D gc_new();</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    stru=
ct probe_run run =3D { =2Esd =3D { SOCKET_UNDEFINED, SOCKET_UNDEFINED } };<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct probe_run=
 run =3D { =2Esocks =3D gc_malloc(sizeof(*run=2Esocks) * (size_t)l-&gt;len,=
 true, &amp;gc) };</span><br><span>     struct probe_target *targets =3D gc=
_malloc(sizeof(*targets) * (size_t)l-&gt;len, true, &amp;gc);</span><br><sp=
an>     struct probe_result *results =3D gc_malloc(sizeof(*results) * (size=
_t)l-&gt;len, true, &amp;gc);</span><br><span> </span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-    /* Resolve every remote first, so only the ad=
dress families in use get a</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-     * probe socket=2E ce-&gt;af honours a udp4/udp6 remote, as the c=
onnection does=2E */</span><br><span style=3D"color: hsl(0, 100%, 40%);">- =
   bool need_af[PROBE_AF_COUNT] =3D { false, false };</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    /* Resolve every remote first, so onl=
y the sockets in use get opened=2E</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+     * ce-&gt;af honours a udp4/udp6 remote, as the connecti=
on does=2E */</span><br><span>     for (int i =3D 0; i &lt; l-&gt;len; i++)=
</span><br><span>     {</span><br><span>         results[i]=2Eindex =3D i;<=
/span><br><span>@@ -477,18 +506,49 @@</span><br><span>         {</span><br>=
<span>             continue;</span><br><span>         }</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+        /* Bind where the connection socket will (link_soc=
ket_init_phase1()):</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
         * the probe then leaves from the address and port the connection</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+         * does, so i=
t meets the same firewall and NAT=2E A --local address</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+         * also decides the family the r=
emote resolves to=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+        int af =3D ce-&gt;af;</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+        const char *local_port =3D NULL;</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+        struct addrinfo *bind_addr =3D N=
ULL;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        if (ce-=
&gt;bind_local)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            co=
nst char *local_host =3D ce-&gt;local_list-&gt;array[0]-&gt;local;</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+            local_port =3D c=
e-&gt;local_port_defined ? ce-&gt;local_port : ce-&gt;local_list-&gt;array[=
0]-&gt;port;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
     if (openvpn_getaddrinfo(GETADDR_RESOLVE | GETADDR_TRY_ONCE | GETADDR_D=
ATAGRAM</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            =
                            | GETADDR_PASSIVE,</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+                                    local_host, =
local_port, 0, c-&gt;sig, af, &amp;bind_addr)</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+                !=3D 0)</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+            {</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+                msg(D_LOW, &quot;server-probe: %s:%=
s: could not resolve local address %s:%s&quot;,</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+                    ce-&gt;remote, ce-&gt;remot=
e_port, np(local_host), np(local_port));</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+                continue;</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+            }</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+            if (local_host)</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+            {</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+                af =3D bind_addr-&gt;ai_family;</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+            }</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+</span><br><span>         struct addrinf=
o *ai =3D NULL;</span><br><span>         int status =3D openvpn_getaddrinfo=
(GETADDR_RESOLVE | GETADDR_TRY_ONCE | GETADDR_DATAGRAM,</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-                                         =
ce-&gt;remote, ce-&gt;remote_port, 0, c-&gt;sig, ce-&gt;af, &amp;ai);</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+                         =
                ce-&gt;remote, ce-&gt;remote_port, 0, c-&gt;sig, af, &amp;a=
i);</span><br><span>         if (status !=3D 0 || !ai)</span><br><span>    =
     {</span><br><span>             msg(D_LOW, &quot;server-probe: %s:%s: c=
ould not resolve&quot;, ce-&gt;remote, ce-&gt;remote_port);</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+            if (bind_addr)</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+            {</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+                freeaddrinfo(bind_=
addr);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            }=
</span><br><span>             continue;</span><br><span>         }</span><b=
r><span>         /* the first address, as getaddrinfo() ordered them */</sp=
an><br><span>         memcpy(&amp;targets[i]=2Edest, ai-&gt;ai_addr, ai-&gt=
;ai_addrlen);</span><br><span>         targets[i]=2Edestlen =3D (socklen_t)=
ai-&gt;ai_addrlen;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   =
     need_af[probe_af_index(ai-&gt;ai_family)] =3D true;</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+        targets[i]=2Esock =3D probe_so=
cket_for(&amp;run, ai-&gt;ai_family, ce, local_port, bind_addr);</span><br>=
<span>         freeaddrinfo(ai);</span><br><span>     }</span><br><span> </=
span><br><span>@@ -502,9 +562,10 @@</span><br><span>     run=2Ereq =3D (str=
uct probe_request){ =2Etimestamp =3D (uint64_t)now,</span><br><span>       =
                                =2Eflags =3D PROBE_REQUEST_FLAG_PROBE_ONLY =
};</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">- =
   if (c-&gt;sig-&gt;signal_received || probe_sockets_open(&amp;run, need_a=
f, &amp;c-&gt;options) =3D=3D 0)</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    if (c-&gt;sig-&gt;signal_received || probe_sockets_open(&a=
mp;run, &amp;c-&gt;options) =3D=3D 0)</span><br><span>     {</span><br><spa=
n>         msg(D_LOW, &quot;server-probe: nothing to probe; using configure=
d order&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
    probe_sockets_close(&amp;run);</span><br><span>         gc_free(&amp;gc=
);</span><br><span>         return;</span><br><span>     }</span><br><span>=
@@ -543,7 +604,8 @@</span><br><span>     }</span><br><span>     if (unprobe=
d)</span><br><span>     {</span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-        msg(D_LOW, &quot;server-probe: %d remote(s) not probed (at most=
 %d probes)&quot;, unprobed,</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+        msg(D_LOW, &quot;server-probe: %d remote(s) not probed (no=
 usable socket, or beyond %d probes)&quot;,</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+            unprobed,</span><br><span>             =
PROBE_WAVE_MAX);</span><br><span>     }</span><br></pre><p>To view, visit <=
a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2420?usp=3Demail">chan=
ge 2420</a>=2E To unsubscribe, or for help writing mail filters, visit <a h=
ref=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E=
</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div items=
cope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link =
itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2420?us=
p=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

=
<div style=3D"display:none"> Gerrit-MessageType: newchange </div>
<div styl=
e=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:no=
ne"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Chang=
e-Id: I4dded6a840882d7753d71abb399e7ee4b69a959c </div>
<div style=3D"displa=
y:none"> Gerrit-Change-Number: 2420 </div>
<div style=3D"display:none"> Ger=
rit-PatchSet: 1 </div>
<div style=3D"display:none"> Gerrit-Owner: Lev Stipa=
kov &lt;lstipakov@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Gerri=
t-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div sty=
le=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esou=
rceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Ar=
ne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>

</body></html>
--jwlTcJlXRWs=--


--===============8925061027967837172==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============8925061027967837172==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============8925061027967837172==--

