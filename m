Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BF27606A33B
	for <openvpn-devel@archiver.kernel.org>; Tue, 15 Dec 2026 16:44:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=baabhkFL;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=WA6KTwE7;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=HPwHFSdv;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=flPVsLdd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=WeNqHM9a/fsYxVFPa1KfyKULRbY4gyh8ifAPvRQhr3k=; b=baabhkFLTAAt2wPgYZkjUs1WwQ
	b3z6GltA3RbkKS0PcL56OBbd4ybP/4oXsHsjprrUpNkSFGx2MKmjjoXH3WkE5a37HKLM6ojZtsQpr
	4pqidrB/6FPUW8ab1m4y0Faid/4ZwcOLoilZJHyr25JD9w8XtKaVuogHD3rbgzTgUsUg=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xdVdm-000000006Bm-3Cik;
	Tue, 15 Dec 2026 16:44:38 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xdVdm-000000006Bg-0HRN
 for openvpn-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 16:44:38 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=h5qW4rG1kzufz/5q2h9kEpsYYR7sXTAsnDYau1V4pq0=; b=WA6KTwE7VCVYp/Vc7VtsMkF8ir
 NMjsGyXpNG9ot3xbKfOag61atBtnx5DEj3SToHi4Y2paYWh1NXkbTWvgbbHgoWMu3axkSwBNaQ8Y4
 u7VTNAXhW1XE5YsolHJkhVCPuFBLUxDQKXtbsZ4b3OaBL52UHyO8otA35DrRuTGe+8ys=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=h5qW4rG1kzufz/5q2h9kEpsYYR7sXTAsnDYau1V4pq0=; b=HPwHFSdvQ1kPamssabiSCCpk09
 Y5QdM6F15m8E3eQmijoaG1RuDrTti6/g+MDtMsPO4ucZ+aZpMBz4gI/8uZdDzTiY79CPWmUeJveTI
 OmTrBxV+3v8/q7be6gfS8BmI2xQoubYKVD20IdDkHVSlfXsmcocJlyzVVmX33QcTwDNE=;
Received: from mail-wm1-f53.google.com ([209.85.128.53])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xdVdi-000000002X2-0Bob for openvpn-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 16:44:38 +0000
Received: by mail-wm1-f53.google.com with SMTP id
 5b1f17b1804b1-4bc2f602ac1so7547335e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 15 Dec 2026 08:44:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797353067; x=1797957867; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=h5qW4rG1kzufz/5q2h9kEpsYYR7sXTAsnDYau1V4pq0=;
 b=flPVsLdd3P632EBstTv9kDLSD1m3ZlRFx6GjDVrUC+xhtBPd18rHNrVC+vTE+B/eMG
 FCufr7AUff5ZirRWaUdMX58o2e1ThOxI6VR8TIKgORaS8GjNKHsSUoG5SRwjyxt5+rU4
 uzvXLH0MfBOaHxhA0iOSzl7co5bRDEzelUtfocONb0mPkedbcw5cNYneAiyFP6coS/IK
 bsX8pKDGhhc6dv0fRKUnxYVEZaZ+wAe10zyks/GjclKBFFaeJ45kjI3qDTofYrcrCVTR
 vF1lXEi1JW8AsT2jw1lPbiLR4Zy1f+cop0u5sruFfE2bNCVnYFo+65LVoT5x8FpgmXl4
 9XSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797353067; x=1797957867;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=h5qW4rG1kzufz/5q2h9kEpsYYR7sXTAsnDYau1V4pq0=;
 b=1T/ogJoscaOQjU1wVYaRLTobyoHMKBS82GuRzPFhCvg/q02QuNvY2sTIo6GfAPMsIr
 3ZRCXfZCCsgsZjkCVvp14jcCXSuoT3pLowKhaG7aSEj0HzNoH7v82b51GtUci/Lr+7Pk
 2YTVEFf0iz6iTIiEf+RjaK6IMD1gbvHX5H21ULFFkuUxSZCGVkwiFBbtxDRR9BFHtT2z
 /cHM0Z14/PTv/mGIP9kQV2rlwh3iMbPl3a7kx453pwbUW70bCqMvAezkQYDrRGYI0+OV
 HSh2xLy0Ck6aiBIu3ael9sjyUUT63kG1/7zJKjwXABAye2ojbn7FHhVG5PbVvkpyPjPA
 aZgA==
X-Gm-Message-State: AB4q+uHKot7uefbodWnz4J7iZgCyAiDrrANKcYf40s3S3SKbZppfWm04
 Zkige5HoApAafMbyE8WPybfIR07Pq44sTTUSvNWCaEfvgCR0ZhupWjAD4y8Rq/VYKEg5sGMw0zO
 qThO+E5OU7nEAoXNvlzQX7Z/P8b0Zu9PR1nsn2/fKegSnhi9RHsAkcV+vqhzCRWz9G3Ht4IqEIh
 2KH7SVQg==
X-Gm-Gg: AZFdTZeLbvSgvXGl6g0Ckvo4gbCEsRAMm5YqZSLI9zsI4nvmCwMF/oF9HYyMhfa2ksa
 voOmqzmRE27D4U0EquVfz5n9tEWjNbJA+3sBuMThUD7tdeY+wU0a3EsrhAeMennvAuA40hXFR+/
 O0R+b4cDMjuMlLwrYgHD7PzWxd1bAWxqzpRyzV1fmcuH0q1bEBDCVwQl4+2Cpsgg+9IO9+41klb
 T7A2hsYh2Cgmhmk7QQNw4RiWlCq37F5B91FPIumfHzGxWNOYnYbW7gU4Z6ZitJkStHO+m0IcFVV
 3SMnxgInn0wr6KLi5elm1DQmEMkk6n0T5Y4dykRqWnlZDCdpXvtsLBw224GcA1e6HjUtBsl5CCb
 EIaybqJaPuLvQPUs9L8IeDqwbdFRc7QGHLC2nEazjv4S5tJT+C2Q3HuBDsOQV+bzx4BYEON2xSa
 PT9vc/NbUfx4DIVwu+IL8qJGawmHJSwR+/HIIsSUqYcEpf+7/rh0zH731QoNKgfXIKWpAAXlg+L
 3u6xdfu7jPR/mNUNWSMkaJI5MZ27pMiRjDPuTp1/aE2Zt+iP9XAGO2kLi4zlqjEmn9egZD8UZtg
 AMSyYPLy8UrvhrwhjB6O0903vRovTcMBhkzsMK9r+Q4xOd0bO5Bn82gVgpCeoDcJX5jrHnctRIE
 26Ys1EgT5NQJKLIVzRseI0ASKwnjSZRdPfursDEeOd4Xr9Um4DDW9mt1c8q27kZGOc3sz7b3G6r
 GjeGqY3pHVCADW57ZqFsa1vCsMDlgKMUBGJQ7fgw==
X-Received: by 2002:a05:600d:9:b0:4bd:8bad:b53a with SMTP id
 5b1f17b1804b1-4bd8badb6fbmr46678395e9.2.1797353067161; 
 Tue, 15 Dec 2026 08:44:27 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8bfd2b3dsm67046025e9.13.2026.12.15.08.44.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 08:44:26 -0800 (PST)
X-Google-Original-From: "Lev Stipakov (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 15 Dec 2026 16:44:24 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: I4dded6a840882d7753d71abb399e7ee4b69a959c
X-Gerrit-Change-Number: 2420
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2420?usp=email>
X-Gerrit-Commit: 2b4f2f3ba13ab4a17bbefb68e74243c9b56b7e34
In-Reply-To: <gerrit.1796998439000.I4dded6a840882d7753d71abb399e7ee4b69a959c@gerrit.openvpn.net>
References: <gerrit.1796998439000.I4dded6a840882d7753d71abb399e7ee4b69a959c@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2OTk4NDM5MDAwLkk0ZGRlZDZhODQwODgyZDc3NTNkNzFhYmIzOTllN2VlNGI2OWE5NTljQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <4b3c977dd3b14cde747e283f496b10b6d6c687a2-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xdVdi-000000002X2-0Bob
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
Content-Type: multipart/mixed; boundary="===============4578165582423320500=="
X-Spam-Status: No, score=-14.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,
	SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============4578165582423320500==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="LJ/6T/M72kQ="; charset=UTF-8

--LJ/6T/M72kQ=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe, =


I'd like you to reexamine a change=2E Please visit

    https://gerrit=2E=
openvpn=2Enet/c/openvpn/+/2420?usp=3Demail

to look at the new patch set (#=
3)=2E


Change subject: probe: Bind probe sockets like the connection socke=
t
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

probe: Bin=
d probe sockets like the connection socket

A remote whose connection binds=
 locally (--local, --lport, --bind, or
the default without --client/--pull/=
--nobind) disabled probing, since the
probe would leave from a different so=
urce=2E

Bind each probe socket to the address and port the connection sock=
et
will use, so the probe passes the same firewall and NAT=2E There is now
=
one probe socket per address family and local binding=2E IPv6 probe
sockets=
 are IPv6-only, so they can share a port with an IPv4 one=2E All
are closed=
 before the connection socket binds=2E

On Android, protect the sockets whe=
n opening them, before the wave is
timed: the call waits for the GUI and wo=
uld delay reading replies=2E

Change-Id: I4dded6a840882d7753d71abb399e7ee4b=
69a959c
Signed-off-by: Lev Stipakov <lev@openvpn=2Enet>
---
M doc/man-secti=
ons/client-options=2Erst
M src/openvpn/probe_client=2Ec
2 files changed, 14=
8 insertions(+), 87 deletions(-)


  git pull ssh://gerrit=2Eopenvpn=2Enet:=
29418/openvpn refs/changes/20/2420/3

diff --git a/doc/man-sections/client-=
options=2Erst b/doc/man-sections/client-options=2Erst
index c5c8e40=2E=2Efc=
4ec55 100644
--- a/doc/man-sections/client-options=2Erst
+++ b/doc/man-sect=
ions/client-options=2Erst
@@ -615,11 +615,12 @@
 
   The probe is currently=
 sent without control-channel wrapping, so it only
   works against a serve=
r configured without ``--tls-auth``,
-  ``--tls-crypt`` or ``--tls-crypt-v2=
``=2E Probing is skipped when a remote
-  binds a local address (``--local`=
`, ``--lport``, ``--bind``, or by
-  default without ``--client``, ``--pull=
`` or ``--nobind``)=2E
+  ``--tls-crypt`` or ``--tls-crypt-v2``=2E If the c=
onnection to a remote
+  binds locally (``--local``, ``--lport``, ``--bind`=
`, or the default
+  without ``--client``, ``--pull`` or ``--nobind``), its=
 probe is sent from
+  the same address and port=2E
 
-  At most 32 address=
es are probed; further remotes are not=2E The probes go
+  At most 32 probe=
s are sent; further remotes are not probed=2E The probes go
   out 5 ms apa=
rt and replies are collected until 50 ms after whichever came
   last, the =
final probe sent or the first reply received, so probing
   usually delays =
the first connection attempt by the time needed to
diff --git a/src/openvpn=
/probe_client=2Ec b/src/openvpn/probe_client=2Ec
index dce04b6=2E=2E1d9ee67=
 100644
--- a/src/openvpn/probe_client=2Ec
+++ b/src/openvpn/probe_client=
=2Ec
@@ -63,11 +63,6 @@
  * their configured order behind the ones that ans=
wered=2E */
 #define PROBE_WAVE_MAX 32
 
-/* One probe socket per address f=
amily in use=2E */
-#define PROBE_AF_V4    0
-#define PROBE_AF_V6    1
-#de=
fine PROBE_AF_COUNT 2
-
 /* [opcode | key_id] [client session id] [probe re=
quest TLV] */
 #define PROBE_PACKET_LEN (1 + SID_SIZE + CTRL_MSG_TLV_HEADER=
_LEN + PROBE_REQUEST_LEN)
 
@@ -76,24 +71,35 @@
 {
     struct openvpn_sock=
addr dest;
     socklen_t destlen;   /* 0: not resolved, not probed */
+   =
 int sock;            /* index into probe_run::socks */
     bool sent;    =
       /* probed, by its own probe or one to the same address */
     uint6=
4_t request_id; /* of that probe; random, so a reply cannot be forged
     =
                      * without having seen the probe */
 };
 
+/* A probe =
socket, bound like the connection socket of its remotes=2E One per
+ * addr=
ess family and local binding in use=2E */
+struct probe_socket
+{
+    sock=
et_descriptor_t sd; /* SOCKET_UNDEFINED until opened, or if it failed */
+ =
   int af;
+    bool bind;              /* the connection socket binds loca=
lly */
+    const char *local_host; /* --local, or NULL for any address */
=
+    const char *local_port; /* --lport or --local's port */
+    struct ad=
drinfo *bind_addr;
+};
+
 struct probe_run
 {
-    socket_descriptor_t sd[P=
ROBE_AF_COUNT]; /* SOCKET_UNDEFINED if that AF is unavailable */
+    struc=
t probe_socket *socks;
+    int n_socks;
     struct session_id client_sid;=

     struct probe_request req;
     uint8_t packet[PROBE_PACKET_LEN];
-   =
 struct timeval last_send;          /* when the most recent probe went out =
*/
-    struct timeval first_reply;        /* arrival of the first reply */=

-    bool got_reply;                    /* first_reply is set */
-    stru=
ct timeval window_end;         /* ceiling for the whole run */
-#ifdef TARG=
ET_ANDROID
-    bool fd_protected[PROBE_AF_COUNT]; /* VPNService protect(),=
 once per socket */
-#endif
+    struct timeval last_send;   /* when the mo=
st recent probe went out */
+    struct timeval first_reply; /* arrival of =
the first reply */
+    bool got_reply;             /* first_reply is set *=
/
+    struct timeval window_end;  /* ceiling for the whole run */
 };
 
 /=
* Windows waits in ~15=2E6 ms ticks by default, coarser than the 5 ms spaci=
ng
@@ -142,14 +148,6 @@
     return (a->tv_sec !=3D b->tv_sec) ? (a->tv_sec=
 < b->tv_sec) : (a->tv_usec < b->tv_usec);
 }
 
-/* af is an int so callers=
 can pass addrinfo::ai_family without a narrowing
- * conversion=2E */
-sta=
tic int
-probe_af_index(int af)
-{
-    return (af =3D=3D AF_INET6) ? PROBE=
_AF_V6 : PROBE_AF_V4;
-}
-
 /* Can this entry be probed? Only a direct UDP =
remote can answer=2E CE_DISABLED
  * entries are skipped by next_connection=
_entry(), so probing them would rank a
  * remote we are never going to use=
=2E */
@@ -168,23 +166,11 @@
 static bool
 probe_send(struct probe_run *run=
, struct probe_target *t)
 {
-    const int af =3D probe_af_index(t->dest=
=2Eaddr=2Esa=2Esa_family);
-    const socket_descriptor_t sd =3D run->sd[af=
];
+    const socket_descriptor_t sd =3D run->socks[t->sock]=2Esd;
     if =
(sd =3D=3D SOCKET_UNDEFINED)
     {
-        return false; /* family not pr=
obed, see probe_sockets_open() */
+        return false; /* see probe_socke=
ts_open() */
     }
-#ifdef TARGET_ANDROID
-    /* Keep the probe out of an=
 active tunnel, as the connection socket is=2E
-     * protect_fd_nonlocal(=
) declines a local peer, so only a non-local one
-     * actually protects =
the socket and may latch the flag=2E */
-    if (!run->fd_protected[af] && =
!addr_local(&t->dest=2Eaddr=2Esa))
-    {
-        protect_fd_nonlocal(sd, =
&t->dest=2Eaddr=2Esa);
-        run->fd_protected[af] =3D true;
-    }
-#en=
dif
-
     struct buffer probe;
     buf_set_write(&probe, run->packet, siz=
eof(run->packet));
     if (!rand_bytes((uint8_t *)&t->request_id, sizeof(t=
->request_id)))
@@ -208,29 +194,75 @@
     return true;
 }
 
-/* Open a pro=
be socket for each address family in use, with the socket options
- * of th=
e connection socket=2E Returns the number of sockets opened=2E */
+/* Retur=
n the socket for family af bound like ce's connection, adding one if
+ * ne=
eded=2E Takes ownership of bind_addr=2E */
 static int
-probe_sockets_open(=
struct probe_run *run, const bool need[PROBE_AF_COUNT], const struct option=
s *o)
+probe_socket_for(struct probe_run *run, int af, const struct connect=
ion_entry *ce,
+                 const char *local_port, struct addrinfo *b=
ind_addr)
 {
-    static const int families[PROBE_AF_COUNT] =3D { AF_INET, =
AF_INET6 };
+    const char *local_host =3D ce->bind_local ? ce->local_list=
->array[0]->local : NULL;
+    for (int i =3D 0; i < run->n_socks; i++)
+  =
  {
+        const struct probe_socket *ps =3D &run->socks[i];
+        if =
(ps->af =3D=3D af && ps->bind =3D=3D ce->bind_local
+            && (ps->lo=
cal_host =3D=3D local_host || string_defined_equal(ps->local_host, local_ho=
st))
+            && (ps->local_port =3D=3D local_port || string_defined_eq=
ual(ps->local_port, local_port)))
+        {
+            if (bind_addr)
+ =
           {
+                freeaddrinfo(bind_addr);
+            }
+    =
        return i;
+        }
+    }
+    run->socks[run->n_socks] =3D (stru=
ct probe_socket){ =2Esd =3D SOCKET_UNDEFINED,
+                            =
                          =2Eaf =3D af,
+                                  =
                    =2Ebind =3D ce->bind_local,
+                          =
                            =2Elocal_host =3D local_host,
+                =
                                      =2Elocal_port =3D local_port,
+      =
                                                =2Ebind_addr =3D bind_addr =
};
+    return run->n_socks++;
+}
+
+/* Open the probe sockets with the con=
nection socket's options=2E IPv6 ones are
+ * IPv6-only, so they can share =
a port with an IPv4 one=2E Returns the number
+ * opened=2E */
+static int
=
+probe_sockets_open(struct probe_run *run, const struct probe_target *targe=
ts, int n,
+                   const struct options *o)
+{
     const struc=
t socket_buffer_size sbs =3D { =2Ercvbuf =3D o->rcvbuf, =2Esndbuf =3D o->sn=
dbuf };
     int opened =3D 0;
 
-    for (int i =3D 0; i < PROBE_AF_COUNT;=
 i++)
+    for (int i =3D 0; i < run->n_socks; i++)
     {
-        if (!ne=
ed[i])
+        struct probe_socket *ps =3D &run->socks[i];
+        ps->sd=
 =3D create_socket_udp_configured((sa_family_t)ps->af, o->sockflags, &sbs, =
o->mark,
+                                              o->bind_dev, ps->bi=
nd_addr, ps->af =3D=3D AF_INET6, true);
+        if (ps->sd =3D=3D SOCKET_U=
NDEFINED)
         {
+            msg(D_LOW, "server-probe: no usable %s so=
cket%s%s%s%s, not probing its remotes",
+                addr_family_name(p=
s->af), ps->bind ? " bound to " : "",
+                ps->bind ? np(ps->lo=
cal_host) : "", ps->bind ? ":" : "",
+                ps->bind ? np(ps->loc=
al_port) : "");
             continue;
         }
-        run->sd[i] =3D c=
reate_socket_udp_configured((sa_family_t)families[i], o->sockflags, &sbs,
-=
                                                  o->mark, o->bind_dev, NUL=
L, false, true);
-        if (run->sd[i] =3D=3D SOCKET_UNDEFINED)
+#ifdef T=
ARGET_ANDROID
+        /* Keep the probes out of the tunnel=2E Done before =
the wave is timed,
+         * as the call waits for the GUI=2E A local pee=
r is not protected, so
+         * pass a non-local one=2E */
+        for =
(int j =3D 0; j < n; j++)
         {
-            msg(D_LOW, "server-probe:=
 no usable %s socket, not probing %s remotes",
-                addr_family=
_name(families[i]), addr_family_name(families[i]));
-            continue;
=
+            if (targets[j]=2Edestlen && targets[j]=2Esock =3D=3D i && !add=
r_local(&targets[j]=2Edest=2Eaddr=2Esa))
+            {
+                pr=
otect_fd_nonlocal(ps->sd, &targets[j]=2Edest=2Eaddr=2Esa);
+               =
 break;
+            }
         }
+#else
+        (void)targets;
+        (=
void)n;
+#endif
         opened++;
     }
     return opened;
@@ -239,12 +2=
71,18 @@
 static void
 probe_sockets_close(struct probe_run *run)
 {
-    f=
or (int i =3D 0; i < PROBE_AF_COUNT; i++)
+    for (int i =3D 0; i < run->n=
_socks; i++)
     {
-        if (run->sd[i] !=3D SOCKET_UNDEFINED)
+       =
 struct probe_socket *ps =3D &run->socks[i];
+        if (ps->sd !=3D SOCKE=
T_UNDEFINED)
         {
-            openvpn_close_socket(run->sd[i]);
-   =
         run->sd[i] =3D SOCKET_UNDEFINED;
+            openvpn_close_socket=
(ps->sd);
+            ps->sd =3D SOCKET_UNDEFINED;
+        }
+        if =
(ps->bind_addr)
+        {
+            freeaddrinfo(ps->bind_addr);
+     =
       ps->bind_addr =3D NULL;
         }
     }
 }
@@ -305,14 +343,15 @@
 =
        fd_set readfds;
         FD_ZERO(&readfds);
         socket_descrip=
tor_t maxsd =3D 0;
-        for (int i =3D 0; i < PROBE_AF_COUNT; i++)
+   =
     for (int i =3D 0; i < run->n_socks; i++)
         {
-            if (r=
un->sd[i] !=3D SOCKET_UNDEFINED)
+            const socket_descriptor_t sd =
=3D run->socks[i]=2Esd;
+            if (sd !=3D SOCKET_UNDEFINED)
        =
     {
-                openvpn_fd_set(run->sd[i], &readfds);
-            =
    if (run->sd[i] > maxsd)
+                openvpn_fd_set(sd, &readfds);
=
+                if (sd > maxsd)
                 {
-                    ma=
xsd =3D run->sd[i];
+                    maxsd =3D sd;
                 }
 =
            }
         }
@@ -321,9 +360,10 @@
             return; /* deadl=
ine reached, or error */
         }
 
-        for (int i =3D 0; i < PROBE_=
AF_COUNT; i++)
+        for (int i =3D 0; i < run->n_socks; i++)
         {=

-            if (run->sd[i] =3D=3D SOCKET_UNDEFINED || !openvpn_fd_isset(r=
un->sd[i], &readfds))
+            const socket_descriptor_t sd =3D run->so=
cks[i]=2Esd;
+            if (sd =3D=3D SOCKET_UNDEFINED || !openvpn_fd_iss=
et(sd, &readfds))
             {
                 continue;
             }
=
@@ -333,7 +373,7 @@
             uint8_t data[TLS_CHANNEL_BUF_SIZE + 1];
  =
           struct openvpn_sockaddr from;
             socklen_t fromlen =3D=
 sizeof(from);
-            int len =3D (int)recvfrom(run->sd[i], (char *)d=
ata, (int)sizeof(data), 0,
+            int len =3D (int)recvfrom(sd, (char=
 *)data, (int)sizeof(data), 0,
                                     (struct=
 sockaddr *)&from, &fromlen);
             if (len > 0 && len <=3D TLS_CHAN=
NEL_BUF_SIZE)
             {
@@ -358,12 +398,16 @@
         {
             =
continue;
         }
-        /* An address several entries resolve to is p=
robed once; the others
-         * share its probe and its reply, which may=
 already be in=2E */
+        /* An address several entries resolve to, fro=
m the same socket, is
+         * probed once; the others share its probe a=
nd its reply, which may
+         * already be in=2E */
         int owner =
=3D -1;
         for (int j =3D 0; j < i && owner < 0; j++)
         {
-   =
         owner =3D (targets[j]=2Esent && addr_port_match(&targets[j]=2Edest=
, &targets[i]=2Edest)) ? j : -1;
+            owner =3D (targets[j]=2Esent =
&& targets[j]=2Esock =3D=3D targets[i]=2Esock
+                     && addr=
_port_match(&targets[j]=2Edest, &targets[i]=2Edest))
+                     =
   ? j
+                        : -1;
         }
         if (owner >=3D 0)=

         {
@@ -448,28 +492,13 @@
         return; /* nothing to choose bet=
ween */
     }
 
-    /* The probe sockets are not bound to a local address=
 yet, so a remote whose
-     * connection socket is would be probed from a=
 different source=2E */
-    for (int i =3D 0; i < l->len; i++)
-    {
-   =
     const struct connection_entry *ce =3D l->array[i];
-        if (probe_=
eligible(ce) && ce->bind_local)
-        {
-            msg(M_INFO, "server=
-probe: %s:%s binds a local address (--local, --lport, --bind,"
-          =
              " or no --client/--pull/--nobind); not probing, using configu=
red order",
-                ce->remote, ce->remote_port);
-            ret=
urn;
-        }
-    }
-
     struct gc_arena gc =3D gc_new();
-    struct =
probe_run run =3D { =2Esd =3D { SOCKET_UNDEFINED, SOCKET_UNDEFINED } };
+  =
  struct probe_run run =3D { =2Esocks =3D gc_malloc(sizeof(*run=2Esocks) * =
(size_t)l->len, true, &gc) };
     struct probe_target *targets =3D gc_mall=
oc(sizeof(*targets) * (size_t)l->len, true, &gc);
     struct probe_result =
*results =3D gc_malloc(sizeof(*results) * (size_t)l->len, true, &gc);
 
-  =
  /* Resolve every remote first, so only the address families in use get a
=
-     * probe socket=2E ce->af honours a udp4/udp6 remote, as the connectio=
n does=2E */
-    bool need_af[PROBE_AF_COUNT] =3D { false, false };
+    /=
* Resolve every remote first, so only the sockets in use get opened=2E
+   =
  * ce->af honours a udp4/udp6 remote=2E */
     for (int i =3D 0; i < l->l=
en; i++)
     {
         results[i]=2Eindex =3D i;
@@ -479,18 +508,48 @@
  =
       {
             continue;
         }
+
+        /* Bind as the connec=
tion socket will (see link_socket_init_phase1()),
+         * so the probe =
passes the same firewall and NAT=2E A --local address
+         * also sets=
 the remote's family=2E */
+        int af =3D ce->af;
+        const char =
*local_port =3D NULL;
+        struct addrinfo *bind_addr =3D NULL;
+      =
  if (ce->bind_local)
+        {
+            const char *local_host =3D ce=
->local_list->array[0]->local;
+            local_port =3D ce->local_port_d=
efined ? ce->local_port : ce->local_list->array[0]->port;
+            if (=
openvpn_getaddrinfo(GETADDR_RESOLVE | GETADDR_TRY_ONCE | GETADDR_DATAGRAM
+=
                                        | GETADDR_PASSIVE,
+               =
                     local_host, local_port, 0, c->sig, af, &bind_addr)
+  =
              !=3D 0)
+            {
+                msg(D_LOW, "server-pr=
obe: %s:%s: could not resolve local address %s:%s",
+                    ce=
->remote, ce->remote_port, np(local_host), np(local_port));
+              =
  continue;
+            }
+            if (local_host)
+            {
+   =
             af =3D bind_addr->ai_family;
+            }
+        }
+
     =
    struct addrinfo *ai =3D NULL;
         int status =3D openvpn_getaddrin=
fo(GETADDR_RESOLVE | GETADDR_TRY_ONCE | GETADDR_DATAGRAM,
-                =
                         ce->remote, ce->remote_port, 0, c->sig, ce->af, &a=
i);
+                                         ce->remote, ce->remote_port, =
0, c->sig, af, &ai);
         if (status !=3D 0 || !ai)
         {
        =
     msg(D_LOW, "server-probe: %s:%s: could not resolve", ce->remote, ce->r=
emote_port);
+            if (bind_addr)
+            {
+                fr=
eeaddrinfo(bind_addr);
+            }
             continue;
         }
   =
      /* the first address, as getaddrinfo() ordered them */
         memcp=
y(&targets[i]=2Edest, ai->ai_addr, ai->ai_addrlen);
         targets[i]=2Ed=
estlen =3D (socklen_t)ai->ai_addrlen;
-        need_af[probe_af_index(ai->a=
i_family)] =3D true;
+        targets[i]=2Esock =3D probe_socket_for(&run, =
ai->ai_family, ce, local_port, bind_addr);
         freeaddrinfo(ai);
     =
}
 
@@ -504,9 +563,10 @@
     run=2Ereq =3D (struct probe_request){ =2Etime=
stamp =3D (uint64_t)now,
                                       =2Eflags =
=3D PROBE_REQUEST_FLAG_PROBE_ONLY };
 
-    if (c->sig->signal_received || =
probe_sockets_open(&run, need_af, &c->options) =3D=3D 0)
+    if (c->sig->s=
ignal_received || probe_sockets_open(&run, targets, l->len, &c->options) =
=3D=3D 0)
     {
         msg(D_LOW, "server-probe: nothing to probe; using=
 configured order");
+        probe_sockets_close(&run);
         gc_free(&=
gc);
         return;
     }

-- 
To view, visit https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2420?usp=3Demail
To unsubscribe, or for help writing mai=
l filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerri=
t-MessageType: newpatchset
Gerrit-Project: openvpn
Gerrit-Branch: master
Ge=
rrit-Change-Id: I4dded6a840882d7753d71abb399e7ee4b69a959c
Gerrit-Change-Num=
ber: 2420
Gerrit-PatchSet: 3
Gerrit-Owner: Lev Stipakov <lstipakov@gmail=2E=
com>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: =
openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: A=
rne Schwabe <arne-openvpn@rfc2549=2Eorg>

--LJ/6T/M72kQ=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Lev Stipakov <strong>uploaded=
 patch set #3</strong> to this change=2E</p><p><a href=3D"https://gerrit=2E=
openvpn=2Enet/c/openvpn/+/2420?usp=3Demail">View Change</a></p><pre class=
=3D"blocks" style=3D"font-family: monospace,monospace; white-space: pre-wra=
p;">probe: Bind probe sockets like the connection socket<br><br>A remote wh=
ose connection binds locally (--local, --lport, --bind, or<br>the default w=
ithout --client/--pull/--nobind) disabled probing, since the<br>probe would=
 leave from a different source=2E<br><br>Bind each probe socket to the addr=
ess and port the connection socket<br>will use, so the probe passes the sam=
e firewall and NAT=2E There is now<br>one probe socket per address family a=
nd local binding=2E IPv6 probe<br>sockets are IPv6-only, so they can share =
a port with an IPv4 one=2E All<br>are closed before the connection socket b=
inds=2E<br><br>On Android, protect the sockets when opening them, before th=
e wave is<br>timed: the call waits for the GUI and would delay reading repl=
ies=2E<br><br>Change-Id: I4dded6a840882d7753d71abb399e7ee4b69a959c<br>Signe=
d-off-by: Lev Stipakov &lt;lev@openvpn=2Enet&gt;<br>---<br>M doc/man-sectio=
ns/client-options=2Erst<br>M src/openvpn/probe_client=2Ec<br>2 files change=
d, 148 insertions(+), 87 deletions(-)<br><br></pre><pre class=3D"blocks" st=
yle=3D"font-family: monospace,monospace; white-space: pre-wrap;">git pull s=
sh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/20/2420/3</pre><pre =
style=3D"font-family: monospace,monospace; white-space: pre-wrap;"><span>di=
ff --git a/doc/man-sections/client-options=2Erst b/doc/man-sections/client-=
options=2Erst</span><br><span>index c5c8e40=2E=2Efc4ec55 100644</span><br><=
span>--- a/doc/man-sections/client-options=2Erst</span><br><span>+++ b/doc/=
man-sections/client-options=2Erst</span><br><span>@@ -615,11 +615,12 @@</sp=
an><br><span> </span><br><span>   The probe is currently sent without contr=
ol-channel wrapping, so it only</span><br><span>   works against a server c=
onfigured without ``--tls-auth``,</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-  ``--tls-crypt`` or ``--tls-crypt-v2``=2E Probing is skipped w=
hen a remote</span><br><span style=3D"color: hsl(0, 100%, 40%);">-  binds a=
 local address (``--local``, ``--lport``, ``--bind``, or by</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-  default without ``--client``, ``--p=
ull`` or ``--nobind``)=2E</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+  ``--tls-crypt`` or ``--tls-crypt-v2``=2E If the connection to a rem=
ote</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  binds locally =
(``--local``, ``--lport``, ``--bind``, or the default</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+  without ``--client``, ``--pull`` or ``-=
-nobind``), its probe is sent from</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+  the same address and port=2E</span><br><span> </span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-  At most 32 addresses are probed=
; further remotes are not=2E The probes go</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+  At most 32 probes are sent; further remotes are no=
t probed=2E The probes go</span><br><span>   out 5 ms apart and replies are=
 collected until 50 ms after whichever came</span><br><span>   last, the fi=
nal probe sent or the first reply received, so probing</span><br><span>   u=
sually delays the first connection attempt by the time needed to</span><br>=
<span>diff --git a/src/openvpn/probe_client=2Ec b/src/openvpn/probe_client=
=2Ec</span><br><span>index dce04b6=2E=2E1d9ee67 100644</span><br><span>--- =
a/src/openvpn/probe_client=2Ec</span><br><span>+++ b/src/openvpn/probe_clie=
nt=2Ec</span><br><span>@@ -63,11 +63,6 @@</span><br><span>  * their configu=
red order behind the ones that answered=2E */</span><br><span> #define PROB=
E_WAVE_MAX 32</span><br><span> </span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-/* One probe socket per address family in use=2E */</span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-#define PROBE_AF_V4    0</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-#define PROBE_AF_V6    1</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-#define PROBE_AF_COUNT 2</spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span> /* [opco=
de | key_id] [client session id] [probe request TLV] */</span><br><span> #d=
efine PROBE_PACKET_LEN (1 + SID_SIZE + CTRL_MSG_TLV_HEADER_LEN + PROBE_REQU=
EST_LEN)</span><br><span> </span><br><span>@@ -76,24 +71,35 @@</span><br><s=
pan> {</span><br><span>     struct openvpn_sockaddr dest;</span><br><span> =
    socklen_t destlen;   /* 0: not resolved, not probed */</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    int sock;            /* index in=
to probe_run::socks */</span><br><span>     bool sent;           /* probed,=
 by its own probe or one to the same address */</span><br><span>     uint64=
_t request_id; /* of that probe; random, so a reply cannot be forged</span>=
<br><span>                           * without having seen the probe */</sp=
an><br><span> };</span><br><span> </span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+/* A probe socket, bound like the connection socket of its r=
emotes=2E One per</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *=
 address family and local binding in use=2E */</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+struct probe_socket</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    socket_descriptor_t sd; /* SOCKET_UNDEFINED until opened, or i=
f it failed */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    i=
nt af;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    bool bind=
;              /* the connection socket binds locally */</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    const char *local_host; /* --local=
, or NULL for any address */</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    const char *local_port; /* --lport or --local&#39;s port */</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct addrinfo *b=
ind_addr;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+};</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span> struct pr=
obe_run</span><br><span> {</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-    socket_descriptor_t sd[PROBE_AF_COUNT]; /* SOCKET_UNDEFINED if tha=
t AF is unavailable */</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    struct probe_socket *socks;</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    int n_socks;</span><br><span>     struct session_id clie=
nt_sid;</span><br><span>     struct probe_request req;</span><br><span>    =
 uint8_t packet[PROBE_PACKET_LEN];</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-    struct timeval last_send;          /* when the most recent=
 probe went out */</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   =
 struct timeval first_reply;        /* arrival of the first reply */</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-    bool got_reply;         =
           /* first_reply is set */</span><br><span style=3D"color: hsl(0, =
100%, 40%);">-    struct timeval window_end;         /* ceiling for the who=
le run */</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#ifdef TARGE=
T_ANDROID</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    bool fd_=
protected[PROBE_AF_COUNT]; /* VPNService protect(), once per socket */</spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">-#endif</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    struct timeval last_send;   /* when=
 the most recent probe went out */</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    struct timeval first_reply; /* arrival of the first repl=
y */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    bool got_re=
ply;             /* first_reply is set */</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    struct timeval window_end;  /* ceiling for the wh=
ole run */</span><br><span> };</span><br><span> </span><br><span> /* Window=
s waits in ~15=2E6 ms ticks by default, coarser than the 5 ms spacing</span=
><br><span>@@ -142,14 +148,6 @@</span><br><span>     return (a-&gt;tv_sec !=
=3D b-&gt;tv_sec) ? (a-&gt;tv_sec &lt; b-&gt;tv_sec) : (a-&gt;tv_usec &lt; =
b-&gt;tv_usec);</span><br><span> }</span><br><span> </span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-/* af is an int so callers can pass addrinf=
o::ai_family without a narrowing</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">- * conversion=2E */</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-static int</span><br><span style=3D"color: hsl(0, 100%, 40%);">-pr=
obe_af_index(int af)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-{=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    return (af =3D=3D=
 AF_INET6) ? PROBE_AF_V6 : PROBE_AF_V4;</span><br><span style=3D"color: hsl=
(0, 100%, 40%);">-}</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</=
span><br><span> /* Can this entry be probed? Only a direct UDP remote can a=
nswer=2E CE_DISABLED</span><br><span>  * entries are skipped by next_connec=
tion_entry(), so probing them would rank a</span><br><span>  * remote we ar=
e never going to use=2E */</span><br><span>@@ -168,23 +166,11 @@</span><br>=
<span> static bool</span><br><span> probe_send(struct probe_run *run, struc=
t probe_target *t)</span><br><span> {</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-    const int af =3D probe_af_index(t-&gt;dest=2Eaddr=2Esa=
=2Esa_family);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    con=
st socket_descriptor_t sd =3D run-&gt;sd[af];</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    const socket_descriptor_t sd =3D run-&gt;sock=
s[t-&gt;sock]=2Esd;</span><br><span>     if (sd =3D=3D SOCKET_UNDEFINED)</s=
pan><br><span>     {</span><br><span style=3D"color: hsl(0, 100%, 40%);">- =
       return false; /* family not probed, see probe_sockets_open() */</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+        return false; /*=
 see probe_sockets_open() */</span><br><span>     }</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-#ifdef TARGET_ANDROID</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-    /* Keep the probe out of an active tunn=
el, as the connection socket is=2E</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-     * protect_fd_nonlocal() declines a local peer, so only a =
non-local one</span><br><span style=3D"color: hsl(0, 100%, 40%);">-     * a=
ctually protects the socket and may latch the flag=2E */</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-    if (!run-&gt;fd_protected[af] &amp;&=
amp; !addr_local(&amp;t-&gt;dest=2Eaddr=2Esa))</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-    {</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-        protect_fd_nonlocal(sd, &amp;t-&gt;dest=2Eaddr=2Esa);</spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">-        run-&gt;fd_protect=
ed[af] =3D true;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    }=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#endif</span><br><spa=
n style=3D"color: hsl(0, 100%, 40%);">-</span><br><span>     struct buffer =
probe;</span><br><span>     buf_set_write(&amp;probe, run-&gt;packet, sizeo=
f(run-&gt;packet));</span><br><span>     if (!rand_bytes((uint8_t *)&amp;t-=
&gt;request_id, sizeof(t-&gt;request_id)))</span><br><span>@@ -208,29 +194,=
75 @@</span><br><span>     return true;</span><br><span> }</span><br><span>=
 </span><br><span style=3D"color: hsl(0, 100%, 40%);">-/* Open a probe sock=
et for each address family in use, with the socket options</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">- * of the connection socket=2E Returns=
 the number of sockets opened=2E */</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+/* Return the socket for family af bound like ce&#39;s conn=
ection, adding one if</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+ * needed=2E Takes ownership of bind_addr=2E */</span><br><span> static i=
nt</span><br><span style=3D"color: hsl(0, 100%, 40%);">-probe_sockets_open(=
struct probe_run *run, const bool need[PROBE_AF_COUNT], const struct option=
s *o)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+probe_socket_f=
or(struct probe_run *run, int af, const struct connection_entry *ce,</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+                 const cha=
r *local_port, struct addrinfo *bind_addr)</span><br><span> {</span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-    static const int families[PROBE=
_AF_COUNT] =3D { AF_INET, AF_INET6 };</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    const char *local_host =3D ce-&gt;bind_local ? ce-&gt=
;local_list-&gt;array[0]-&gt;local : NULL;</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    for (int i =3D 0; i &lt; run-&gt;n_socks; i++)</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+        const struct probe_socket *=
ps =3D &amp;run-&gt;socks[i];</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+        if (ps-&gt;af =3D=3D af &amp;&amp; ps-&gt;bind =3D=3D ce-=
&gt;bind_local</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
       &amp;&amp; (ps-&gt;local_host =3D=3D local_host || string_defined_eq=
ual(ps-&gt;local_host, local_host))</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+            &amp;&amp; (ps-&gt;local_port =3D=3D local_port=
 || string_defined_equal(ps-&gt;local_port, local_port)))</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+            if (bind_addr)</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+            {</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+                freeaddrinfo(bind_addr);</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+            }</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+            return i;</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    run-&gt;socks[run-&gt;n_socks] =3D (struct probe_=
socket){ =2Esd =3D SOCKET_UNDEFINED,</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+                                                      =2Ea=
f =3D af,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+          =
                                            =2Ebind =3D ce-&gt;bind_local,<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+                    =
                                  =2Elocal_host =3D local_host,</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+                               =
                       =2Elocal_port =3D local_port,</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+                                         =
             =2Ebind_addr =3D bind_addr };</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    return run-&gt;n_socks++;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* =
Open the probe sockets with the connection socket&#39;s options=2E IPv6 one=
s are</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * IPv6-only, =
so they can share a port with an IPv4 one=2E Returns the number</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+ * opened=2E */</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+static int</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+probe_sockets_open(struct probe_run *run, co=
nst struct probe_target *targets, int n,</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+                   const struct options *o)</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span>     const s=
truct socket_buffer_size sbs =3D { =2Ercvbuf =3D o-&gt;rcvbuf, =2Esndbuf =
=3D o-&gt;sndbuf };</span><br><span>     int opened =3D 0;</span><br><span>=
 </span><br><span style=3D"color: hsl(0, 100%, 40%);">-    for (int i =3D 0=
; i &lt; PROBE_AF_COUNT; i++)</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    for (int i =3D 0; i &lt; run-&gt;n_socks; i++)</span><br><spa=
n>     {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        if (!=
need[i])</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        str=
uct probe_socket *ps =3D &amp;run-&gt;socks[i];</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+        ps-&gt;sd =3D create_socket_udp_configu=
red((sa_family_t)ps-&gt;af, o-&gt;sockflags, &amp;sbs, o-&gt;mark,</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+                            =
                  o-&gt;bind_dev, ps-&gt;bind_addr, ps-&gt;af =3D=3D AF_INE=
T6, true);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        i=
f (ps-&gt;sd =3D=3D SOCKET_UNDEFINED)</span><br><span>         {</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+            msg(D_LOW, &quot;s=
erver-probe: no usable %s socket%s%s%s%s, not probing its remotes&quot;,</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+                addr_f=
amily_name(ps-&gt;af), ps-&gt;bind ? &quot; bound to &quot; : &quot;&quot;,=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+                ps-=
&gt;bind ? np(ps-&gt;local_host) : &quot;&quot;, ps-&gt;bind ? &quot;:&quot=
; : &quot;&quot;,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
              ps-&gt;bind ? np(ps-&gt;local_port) : &quot;&quot;);</span><b=
r><span>             continue;</span><br><span>         }</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-        run-&gt;sd[i] =3D create_socket=
_udp_configured((sa_family_t)families[i], o-&gt;sockflags, &amp;sbs,</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-                            =
                      o-&gt;mark, o-&gt;bind_dev, NULL, false, true);</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-        if (run-&gt;sd[i] =
=3D=3D SOCKET_UNDEFINED)</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+#ifdef TARGET_ANDROID</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+        /* Keep the probes out of the tunnel=2E Done before the wave=
 is timed,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+         =
* as the call waits for the GUI=2E A local peer is not protected, so</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+         * pass a non-loca=
l one=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
for (int j =3D 0; j &lt; n; j++)</span><br><span>         {</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-            msg(D_LOW, &quot;server-p=
robe: no usable %s socket, not probing %s remotes&quot;,</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-                addr_family_name(familie=
s[i]), addr_family_name(families[i]));</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-            continue;</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+            if (targets[j]=2Edestlen &amp;&amp; targets[=
j]=2Esock =3D=3D i &amp;&amp; !addr_local(&amp;targets[j]=2Edest=2Eaddr=2Es=
a))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            {</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+                protec=
t_fd_nonlocal(ps-&gt;sd, &amp;targets[j]=2Edest=2Eaddr=2Esa);</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+                break;</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+            }</span><br><span>=
         }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#else</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+        (void)targets;<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+        (void)n;</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><span>=
         opened++;</span><br><span>     }</span><br><span>     return opene=
d;</span><br><span>@@ -239,12 +271,18 @@</span><br><span> static void</span=
><br><span> probe_sockets_close(struct probe_run *run)</span><br><span> {</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-    for (int i =3D 0; i=
 &lt; PROBE_AF_COUNT; i++)</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    for (int i =3D 0; i &lt; run-&gt;n_socks; i++)</span><br><span> =
    {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        if (run-=
&gt;sd[i] !=3D SOCKET_UNDEFINED)</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+        struct probe_socket *ps =3D &amp;run-&gt;socks[i];</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+        if (ps-&gt;sd !=
=3D SOCKET_UNDEFINED)</span><br><span>         {</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-            openvpn_close_socket(run-&gt;sd[i]);=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-            run-&gt;s=
d[i] =3D SOCKET_UNDEFINED;</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+            openvpn_close_socket(ps-&gt;sd);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+            ps-&gt;sd =3D SOCKET_UNDEFINE=
D;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+        if (ps-&gt;bind_add=
r)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        {</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+            freeaddrinfo(ps=
-&gt;bind_addr);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
         ps-&gt;bind_addr =3D NULL;</span><br><span>         }</span><br><s=
pan>     }</span><br><span> }</span><br><span>@@ -305,14 +343,15 @@</span><=
br><span>         fd_set readfds;</span><br><span>         FD_ZERO(&amp;rea=
dfds);</span><br><span>         socket_descriptor_t maxsd =3D 0;</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-        for (int i =3D 0; i &lt;=
 PROBE_AF_COUNT; i++)</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+        for (int i =3D 0; i &lt; run-&gt;n_socks; i++)</span><br><span>  =
       {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-            i=
f (run-&gt;sd[i] !=3D SOCKET_UNDEFINED)</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+            const socket_descriptor_t sd =3D run-&gt;so=
cks[i]=2Esd;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
     if (sd !=3D SOCKET_UNDEFINED)</span><br><span>             {</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-                openvpn_fd_set(=
run-&gt;sd[i], &amp;readfds);</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-                if (run-&gt;sd[i] &gt; maxsd)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+                openvpn_fd_set(sd, &amp;r=
eadfds);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+           =
     if (sd &gt; maxsd)</span><br><span>                 {</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-                    maxsd =3D run-&gt;=
sd[i];</span><br><span style=3D"color: hsl(120, 100%, 40%);">+             =
       maxsd =3D sd;</span><br><span>                 }</span><br><span>   =
          }</span><br><span>         }</span><br><span>@@ -321,9 +360,10 @@=
</span><br><span>             return; /* deadline reached, or error */</spa=
n><br><span>         }</span><br><span> </span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-        for (int i =3D 0; i &lt; PROBE_AF_COUNT; i++)</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+        for (int i =3D=
 0; i &lt; run-&gt;n_socks; i++)</span><br><span>         {</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-            if (run-&gt;sd[i] =3D=3D =
SOCKET_UNDEFINED || !openvpn_fd_isset(run-&gt;sd[i], &amp;readfds))</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+            const socket_de=
scriptor_t sd =3D run-&gt;socks[i]=2Esd;</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+            if (sd =3D=3D SOCKET_UNDEFINED || !openvpn=
_fd_isset(sd, &amp;readfds))</span><br><span>             {</span><br><span=
>                 continue;</span><br><span>             }</span><br><span>=
@@ -333,7 +373,7 @@</span><br><span>             uint8_t data[TLS_CHANNEL_B=
UF_SIZE + 1];</span><br><span>             struct openvpn_sockaddr from;</s=
pan><br><span>             socklen_t fromlen =3D sizeof(from);</span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">-            int len =3D (int)recvf=
rom(run-&gt;sd[i], (char *)data, (int)sizeof(data), 0,</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+            int len =3D (int)recvfrom(sd=
, (char *)data, (int)sizeof(data), 0,</span><br><span>                     =
                (struct sockaddr *)&amp;from, &amp;fromlen);</span><br><spa=
n>             if (len &gt; 0 &amp;&amp; len &lt;=3D TLS_CHANNEL_BUF_SIZE)<=
/span><br><span>             {</span><br><span>@@ -358,12 +398,16 @@</span>=
<br><span>         {</span><br><span>             continue;</span><br><span=
>         }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        /*=
 An address several entries resolve to is probed once; the others</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-         * share its probe and =
its reply, which may already be in=2E */</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+        /* An address several entries resolve to, from=
 the same socket, is</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+         * probed once; the others share its probe and its reply, which ma=
y</span><br><span style=3D"color: hsl(120, 100%, 40%);">+         * already=
 be in=2E */</span><br><span>         int owner =3D -1;</span><br><span>   =
      for (int j =3D 0; j &lt; i &amp;&amp; owner &lt; 0; j++)</span><br><s=
pan>         {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-       =
     owner =3D (targets[j]=2Esent &amp;&amp; addr_port_match(&amp;targets[j=
]=2Edest, &amp;targets[i]=2Edest)) ? j : -1;</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+            owner =3D (targets[j]=2Esent &amp;&amp=
; targets[j]=2Esock =3D=3D targets[i]=2Esock</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+                     &amp;&amp; addr_port_match(&a=
mp;targets[j]=2Edest, &amp;targets[i]=2Edest))</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+                        ? j</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+                        : -1;</span><br>=
<span>         }</span><br><span>         if (owner &gt;=3D 0)</span><br><s=
pan>         {</span><br><span>@@ -448,28 +492,13 @@</span><br><span>      =
   return; /* nothing to choose between */</span><br><span>     }</span><br=
><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-    /* The pr=
obe sockets are not bound to a local address yet, so a remote whose</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-     * connection socket is w=
ould be probed from a different source=2E */</span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-    for (int i =3D 0; i &lt; l-&gt;len; i++)</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-    {</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-        const struct connection_entry *ce =
=3D l-&gt;array[i];</span><br><span style=3D"color: hsl(0, 100%, 40%);">-  =
      if (probe_eligible(ce) &amp;&amp; ce-&gt;bind_local)</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-        {</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-            msg(M_INFO, &quot;server-probe: %s:%s =
binds a local address (--local, --lport, --bind,&quot;</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-                        &quot; or no --cli=
ent/--pull/--nobind); not probing, using configured order&quot;,</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-                ce-&gt;remote, c=
e-&gt;remote_port);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-  =
          return;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    =
    }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    }</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span>     struct gc_=
arena gc =3D gc_new();</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-    struct probe_run run =3D { =2Esd =3D { SOCKET_UNDEFINED, SOCKET_UNDEFI=
NED } };</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct =
probe_run run =3D { =2Esocks =3D gc_malloc(sizeof(*run=2Esocks) * (size_t)l=
-&gt;len, true, &amp;gc) };</span><br><span>     struct probe_target *targe=
ts =3D gc_malloc(sizeof(*targets) * (size_t)l-&gt;len, true, &amp;gc);</spa=
n><br><span>     struct probe_result *results =3D gc_malloc(sizeof(*results=
) * (size_t)l-&gt;len, true, &amp;gc);</span><br><span> </span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-    /* Resolve every remote first, so on=
ly the address families in use get a</span><br><span style=3D"color: hsl(0,=
 100%, 40%);">-     * probe socket=2E ce-&gt;af honours a udp4/udp6 remote,=
 as the connection does=2E */</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-    bool need_af[PROBE_AF_COUNT] =3D { false, false };</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    /* Resolve every remote firs=
t, so only the sockets in use get opened=2E</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+     * ce-&gt;af honours a udp4/udp6 remote=2E */</=
span><br><span>     for (int i =3D 0; i &lt; l-&gt;len; i++)</span><br><spa=
n>     {</span><br><span>         results[i]=2Eindex =3D i;</span><br><span=
>@@ -479,18 +508,48 @@</span><br><span>         {</span><br><span>         =
    continue;</span><br><span>         }</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+        /* Bind as the connection socket will (see link_socket_init_phase=
1()),</span><br><span style=3D"color: hsl(120, 100%, 40%);">+         * so =
the probe passes the same firewall and NAT=2E A --local address</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+         * also sets the remote=
&#39;s family=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
        int af =3D ce-&gt;af;</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+        const char *local_port =3D NULL;</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+        struct addrinfo *bind_addr =3D NULL;=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        if (ce-&gt;=
bind_local)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            const =
char *local_host =3D ce-&gt;local_list-&gt;array[0]-&gt;local;</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+            local_port =3D ce-&g=
t;local_port_defined ? ce-&gt;local_port : ce-&gt;local_list-&gt;array[0]-&=
gt;port;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+           =
 if (openvpn_getaddrinfo(GETADDR_RESOLVE | GETADDR_TRY_ONCE | GETADDR_DATAG=
RAM</span><br><span style=3D"color: hsl(120, 100%, 40%);">+                =
                        | GETADDR_PASSIVE,</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+                                    local_host, loca=
l_port, 0, c-&gt;sig, af, &amp;bind_addr)</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+                !=3D 0)</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+            {</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+                msg(D_LOW, &quot;server-probe: %s:%s: c=
ould not resolve local address %s:%s&quot;,</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+                    ce-&gt;remote, ce-&gt;remote_po=
rt, np(local_host), np(local_port));</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+                continue;</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+            }</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+            if (local_host)</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+            {</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+                af =3D bind_addr-&gt;ai_family;</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+            }</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+</span><br><span>         struct addrinfo *a=
i =3D NULL;</span><br><span>         int status =3D openvpn_getaddrinfo(GET=
ADDR_RESOLVE | GETADDR_TRY_ONCE | GETADDR_DATAGRAM,</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-                                         ce=
-&gt;remote, ce-&gt;remote_port, 0, c-&gt;sig, ce-&gt;af, &amp;ai);</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+                           =
              ce-&gt;remote, ce-&gt;remote_port, 0, c-&gt;sig, af, &amp;ai)=
;</span><br><span>         if (status !=3D 0 || !ai)</span><br><span>      =
   {</span><br><span>             msg(D_LOW, &quot;server-probe: %s:%s: cou=
ld not resolve&quot;, ce-&gt;remote, ce-&gt;remote_port);</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+            if (bind_addr)</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+            {</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+                freeaddrinfo(bind_ad=
dr);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            }</=
span><br><span>             continue;</span><br><span>         }</span><br>=
<span>         /* the first address, as getaddrinfo() ordered them */</span=
><br><span>         memcpy(&amp;targets[i]=2Edest, ai-&gt;ai_addr, ai-&gt;a=
i_addrlen);</span><br><span>         targets[i]=2Edestlen =3D (socklen_t)ai=
-&gt;ai_addrlen;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-     =
   need_af[probe_af_index(ai-&gt;ai_family)] =3D true;</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+        targets[i]=2Esock =3D probe_sock=
et_for(&amp;run, ai-&gt;ai_family, ce, local_port, bind_addr);</span><br><s=
pan>         freeaddrinfo(ai);</span><br><span>     }</span><br><span> </sp=
an><br><span>@@ -504,9 +563,10 @@</span><br><span>     run=2Ereq =3D (struc=
t probe_request){ =2Etimestamp =3D (uint64_t)now,</span><br><span>         =
                              =2Eflags =3D PROBE_REQUEST_FLAG_PROBE_ONLY };=
</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-   =
 if (c-&gt;sig-&gt;signal_received || probe_sockets_open(&amp;run, need_af,=
 &amp;c-&gt;options) =3D=3D 0)</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    if (c-&gt;sig-&gt;signal_received || probe_sockets_open(&amp=
;run, targets, l-&gt;len, &amp;c-&gt;options) =3D=3D 0)</span><br><span>   =
  {</span><br><span>         msg(D_LOW, &quot;server-probe: nothing to prob=
e; using configured order&quot;);</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+        probe_sockets_close(&amp;run);</span><br><span>      =
   gc_free(&amp;gc);</span><br><span>         return;</span><br><span>     =
}</span><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2En=
et/c/openvpn/+/2420?usp=3Demail">change 2420</a>=2E To unsubscribe, or for =
help writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/=
settings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://=
schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"h=
ttp://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerri=
t=2Eopenvpn=2Enet/c/openvpn/+/2420?usp=3Demail"/><meta itemprop=3D"name" co=
ntent=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-Me=
ssageType: newpatchset </div>
<div style=3D"display:none"> Gerrit-Project: =
openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<d=
iv style=3D"display:none"> Gerrit-Change-Id: I4dded6a840882d7753d71abb399e7=
ee4b69a959c </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2420 =
</div>
<div style=3D"display:none"> Gerrit-PatchSet: 3 </div>
<div style=3D=
"display:none"> Gerrit-Owner: Lev Stipakov &lt;lstipakov@gmail=2Ecom&gt; </=
div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-op=
envpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: open=
vpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=
=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=
=2Eorg&gt; </div>

</body></html>
--LJ/6T/M72kQ=--


--===============4578165582423320500==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============4578165582423320500==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============4578165582423320500==--

