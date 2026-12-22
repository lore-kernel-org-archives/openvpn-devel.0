Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20B1B606BE85
	for <openvpn-devel@archiver.kernel.org>; Tue, 22 Dec 2026 16:10:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Eko4oziI;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=F3BD7xD6;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=iWACAIXu;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=eJ/Nz5Th
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=4Keo7eUuELS4a3B3AGZUUEi42KGGek6Q2/V62Rhvcfc=; b=Eko4oziIzp44urxhBQFV4SmbbT
	Jb7oc+izdg72afJQC0o2s7KU/VfWQO6N1y40Nzf44rth2fbl68kBb1LC7r13z+ouOYq382IpXp9A/
	nV6S6cZ48sSTvvu9wAB/PPix6DEgPLLUfRZQFt55T3T+yxOzNfk08eO+WJG3yVM11xm4=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xg2R9-000000008Rj-39WX;
	Tue, 22 Dec 2026 16:10:03 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xg2R7-000000008QV-0pYt
 for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 16:10:01 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=hOT7ubZfsMPmp+U/kVCFw2nwkEN3I9v89SFn5cu7o6o=; b=F3BD7xD6t8hFsSINfaxZCeIevc
 tDA/hmKyTk2mMz2kT6fbZxTJj3TMjHoYYOr8yZAmZ8CS7mMYTG7iADcfa2YPIKMSJQfuVAOsO6f3Y
 7QxVKBbRf2lwS8OwzqOYD/zDe22Mre7RvcuIK7G2jLGAxD0QsDsEuEEs7kBW0o9XAS6c=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=hOT7ubZfsMPmp+U/kVCFw2nwkEN3I9v89SFn5cu7o6o=; b=iWACAIXu17rPrttyJyYJyggAKo
 ipxUg7q6o9aX54xGnqhKlV5rwvJ1J0T+5WZjm5UYyjadWoDZTkJGrDxVjDH3SwijFHFObA9hIJNBm
 A01upGlDf94+1OUPU7/cXXxtg66ATHsUddvnDZ11TtHwGR/5yK9vUYnvY0VAK2lSyvVQ=;
Received: from mail-wm1-f43.google.com ([209.85.128.43])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xg2Qn-0000000072O-1fwR for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 16:09:46 +0000
Received: by mail-wm1-f43.google.com with SMTP id
 5b1f17b1804b1-4bdbf05de88so7388255e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 22 Dec 2026 08:09:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797955775; x=1798560575; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=hOT7ubZfsMPmp+U/kVCFw2nwkEN3I9v89SFn5cu7o6o=;
 b=eJ/Nz5ThTg6OenWQwH0KNvGCjaLc1/goEiMiUcc30cJjn869aH9iDGIJzy3lH4nYIG
 M+TZN1Ufy7v5yG9J7+Q9+Wc2ahWKREqHCyVkSgfjrUtg+3nYw+veOEmPTRf6ykB6jZoa
 0RlguWfjyv1zWyZcdJABYjrW+lVxQ7prX0jKEvabusQTxynpts24p2+xMd/asvleu6EV
 bl5PSrJJPYJpEoZRRGwdBfzFDEmRjgN4cKklQqJ/WANzfOkyinBPgutdhakfe2Qqg2eS
 PJZl4XB2F7qo+3Y7ga011glcgwFK0Qz3JPFrGGYDSerfJZziLN6fQ11df3qzxojKkoAc
 uT4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797955775; x=1798560575;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=hOT7ubZfsMPmp+U/kVCFw2nwkEN3I9v89SFn5cu7o6o=;
 b=oLcOLdl553BPSae8ld0FpW/tjAdxkX+jccLNmX2+XY6Q489GcG3LiWToC9B1L6Ll//
 GkpGtMq6rSGl+kVllJ6nqYjImC+ZTCAjUXFjd7vi4KYHHAGDue6vpf2WmWudhAj//Xlf
 lUXTZ8FwmpPofoP63yYIITLQ6JPDO60v/E5tmvfTYuuUHws1zSMFi03UipC8YNdmGzO8
 htQuU8TfpM6uf+8JyJNYRGmb+8tQ0c39NUUqL6j+hypNN7WHFIy9HqZqcKVeVyAMBuVP
 9L3A24aViZnZPmjzF4U1unAkLALZK5ndoCrIF+RFOVtawFgj5kDL6IlD9kDi2NiVxoEp
 ZdmQ==
X-Gm-Message-State: AB4q+uHXady+ZKxqJWCi5PAoeXxFsxtU5Ay7OPQwyJw4yhGUnRPYvr3L
 R9ebXfQMAfvcCjkh+yv/rYTmqHr+v3CQaPNpKUDO+H/YI7vBUzpQEvSqx9KAZbwpM2JazjneaNM
 auoayFhApoIFcEO4fIjoExFTmMJVXYHwRE8GWuQoyyTr7awt3MUwcRP9r10f+MYNdUh5I
X-Gm-Gg: AZFdTZd18amFMlYr6L6ePqwli5c0j7b9MPaj2MwB3ex/Vkn6M0vb6Jk8mNDjDXeLND/
 R3DPHUk2oOb1/nhyjq9m9tZRTzOmKkgSV8hIbIBH2YhztiFH56+tMOMmS2CXDwZWUNQT63BD+ef
 oTrvjaDDJWhRkWnhGu07yrxkdEJWpGltRwjHC2L9zDSx6bZRFIidXE42Lh4pFgoVQPHJa1mb1iJ
 PhTZ8a4RdEQ8o9YRGgxh1pcDuymo7Ayu4UTy49WWD0o2/1r2cF1yGo0RVQRZCrdtaZVCkboWurG
 mz8ld3WnTc8cv1h1JWLIJqetMAdeEOv++Ug+wfpO03cPHz6pRGyQEQ8h0Vjumzd/aw/hu1OyB7S
 +ZB0BLG9RMhHA5cN84bE42XPK/J1s6lyM1lnGhmsNPscAHewQa+xevQ9zzlMbTP5ViR4iGpfyEl
 6VvY5ok/XT5koj9kl5Ur7nUEi/4YMBL/dGbsHUR69pFygXm5IrZucQB03+EzNKPv6VLVi0ZM2sQ
 3NVixR5mM8z3hDdiliA4oeKjaSNEKIE3jt40EOSFCCymi/nLU56jMpoD8YrdJhEvvSqs1lHok+s
 1E6rRJO4usK672Qt7L3RnKUksLWPcKCpQfA+TnJFSKH0nk/TCJP+Q4k3yis0SiR2gtBgvdRYWRX
 X4nGJBZp0eCF7b0tt+DcZcB4+dUWlTKvE4KCBzdQiTFDiIRiSeTr/awyTh1h79PcQ8DQlE5S8P3
 NFLKdSnpTldEWA3U5msmwEAICWg5yhK3hBcWxYmRIlJAN3gXovBcH/2Hd8D/s=
X-Received: by 2002:a05:600c:c8f:b0:4bd:c862:b810 with SMTP id
 5b1f17b1804b1-4bdcf8a0abbmr46068455e9.13.1797955774247; 
 Tue, 22 Dec 2026 08:09:34 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef09175d3asm25639757f8f.40.2026.12.22.08.09.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 08:09:33 -0800 (PST)
X-Google-Original-From: "Lev Stipakov (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 22 Dec 2026 16:09:28 +0000
To: Ralf Lici <ralf@mandelbit.com>,
	Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 32
X-Gerrit-Change-Id: I1f9d7b5a5ec19bf77c0c212795f583c5ba4c03ac
X-Gerrit-Change-Number: 1750
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/1750?usp=email>
X-Gerrit-Commit: 08cd2a8a979f421ae8baad291a3917b98a6b6850
In-Reply-To: <gerrit.1782719911000.I1f9d7b5a5ec19bf77c0c212795f583c5ba4c03ac@gerrit.openvpn.net>
References: <gerrit.1782719911000.I1f9d7b5a5ec19bf77c0c212795f583c5ba4c03ac@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzgyNzE5OTExMDAwLkkxZjlkN2I1YTVlYzE5YmY3N2MwYzIxMjc5NWY1ODNjNWJhNGMwM2FjQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <2adfd71a717e4e1fbd31a4e1233e17b1bd146126-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xg2Qn-0000000072O-1fwR
Subject: [Openvpn-devel] [L] Change in openvpn[master]: probe: Wrap the
 probes with tls-auth/tls-crypt/tls-crypt-v2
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
Content-Type: multipart/mixed; boundary="===============4536858017225782411=="
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,
	SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============4536858017225782411==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="Aa1tGRBXf9c="; charset=UTF-8

--Aa1tGRBXf9c=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Lev Stipakov, Ralf Lici=
=2E

Hello Arne Schwabe, Ralf Lici, 

I'd like you to reexamine a change=2E=
 Please visit

    https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1750?usp=3Dem=
ail

to look at the new patch set (#32)=2E


Change subject: probe: Wrap th=
e probes with tls-auth/tls-crypt/tls-crypt-v2
=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

probe: Wrap the probes with tls-auth/tls=
-crypt/tls-crypt-v2

--server-probe sent its probes in plaintext, so it ski=
pped probing
whenever a remote used control channel wrapping=2E

The client=
 now loads the control channel key of the first probed remote
and wraps eve=
ry probe with it, as the connection would, through
tls_wrap_control_v2_stan=
dalone()=2E probe_reply_from_packet() unwraps the
reply with read_control_a=
uth()=2E If the probed remotes do not all use the
same key, nothing is prob=
ed and the configured order is kept=2E The key is
freed after probing and t=
he connection loads it again, so its log lines
appear twice=2E

With tls-cr=
ypt-v2 the server learns the client key only from the WKc,
so the probe goe=
s out as P_CONTROL_WKC_V2 with the WKc appended=2E A
server now answers P_C=
ONTROL_WKC_V2 statelessly, under the same rate
limits as P_CONTROL_V2, unwr=
apping it like P_CONTROL_WKC_V1, and replies
with a plain P_CONTROL_V2=2E A=
s with the stateless handling of the initial
reset, --tls-crypt-v2-verify a=
nd --tls-crypt-v2-max-age are not applied
to a probe: any holder of a clien=
t key the server can unwrap gets a
reply=2E

openvpn_sendto() is added next=
 to openvpn_send(), for the length
argument that is an int on Windows=2E

C=
hange-Id: I1f9d7b5a5ec19bf77c0c212795f583c5ba4c03ac
Signed-off-by: Lev Stip=
akov <lev@openvpn=2Enet>
---
M doc/man-sections/client-options=2Erst
M src/=
openvpn/mudp=2Ec
M src/openvpn/probe_client=2Ec
M src/openvpn/socket=2Eh
M =
src/openvpn/ssl_pkt=2Ec
M src/openvpn/ssl_pkt=2Eh
M tests/unit_tests/openvp=
n/test_pkt=2Ec
7 files changed, 281 insertions(+), 54 deletions(-)


  git =
pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/50/1750/32

di=
ff --git a/doc/man-sections/client-options=2Erst b/doc/man-sections/client-=
options=2Erst
index b7c2fd3=2E=2Ee9bd0a9 100644
--- a/doc/man-sections/clie=
nt-options=2Erst
+++ b/doc/man-sections/client-options=2Erst
@@ -622,9 +622=
,10 @@
   ``--bind``, or the default without ``--client``, ``--pull`` or
  =
 ``--nobind``), its probe is sent from the same address and port=2E
 
-  No=
 remote is probed if any UDP remote uses control-channel wrapping
-  (``--t=
ls-auth``, ``--tls-crypt`` or ``--tls-crypt-v2``), which the probe
-  does =
not support yet, nor with ``--ip-remote-hint`` or
+  The probe is wrapped l=
ike the connection's control channel
+  (``--tls-auth``, ``--tls-crypt`` or=
 ``--tls-crypt-v2``), so all probed
+  remotes must use the same key; other=
wise no remote is probed and the
+  configured order is kept=2E Nothing is =
probed with ``--ip-remote-hint`` or
   ``--remote-random-hostname``=2E
 
  =
 At most 32 probes are sent; further remotes are not probed=2E The probes g=
o
diff --git a/src/openvpn/mudp=2Ec b/src/openvpn/mudp=2Ec
index 783daf0=2E=
=2E3f268ab 100644
--- a/src/openvpn/mudp=2Ec
+++ b/src/openvpn/mudp=2Ec
@@ =
-111,8 +111,10 @@
     reset_packet_id_send(&state->tls_wrap_tmp=2Eopt=2Epa=
cket_id=2Esend);
     state->tls_wrap_tmp=2Eopt=2Epacket_id=2Erec=2Einitial=
ized =3D true;
 
-    struct buffer buf =3D
-        tls_wrap_control_v2_st=
andalone(&state->tls_wrap_tmp, tas, own_sid, &payload);
+    /* A P_CONTROL=
_WKC_V2 probe is answered with P_CONTROL_V2 too: the reply
+     * needs no=
 WKc */
+    struct buffer buf =3D tls_wrap_control_v2_standalone(&state->t=
ls_wrap_tmp, tas, own_sid,
+                                               =
        &payload, P_CONTROL_V2);
     send_standalone_reply(m, &buf, "Serve=
r Probe", "Probe request from client, sending probe reply",
               =
            sock);
 
diff --git a/src/openvpn/probe_client=2Ec b/src/openvp=
n/probe_client=2Ec
index ae7a6b8=2E=2E58538b7 100644
--- a/src/openvpn/prob=
e_client=2Ec
+++ b/src/openvpn/probe_client=2Ec
@@ -33,6 +33,8 @@
 #include=
 "probe_client=2Eh"
 #include "openvpn=2Eh"
 #include "probe=2Eh"
+#include=
 "init=2Eh"
+#include "ssl=2Eh"
 #include "ssl_pkt=2Eh"
 #include "session_=
id=2Eh"
 #include "socket=2Eh"
@@ -63,9 +65,6 @@
  * their configured order=
 behind the ones that answered=2E */
 #define PROBE_WAVE_MAX 32
 
-/* [opco=
de | key_id] [client session id] [probe request TLV] */
-#define PROBE_PACK=
ET_LEN (1 + SID_SIZE + CTRL_MSG_TLV_HEADER_LEN + PROBE_REQUEST_LEN)
-
 /* A=
 probe socket, bound like the connection socket of its remotes=2E One per
 =
 * address family and local binding in use=2E */
 struct probe_socket
@@ -1=
02,11 +101,13 @@
     int n_socks;
     struct probe *probes;
     int n_pr=
obes;
-    int pending; /* probes sent and not answered yet */
-    int bey=
ond;  /* entries not probed, as the wave was full */
+    int pending;     =
                /* probes sent and not answered yet */
+    int beyond;    =
                  /* entries not probed, as the wave was full */
+    struc=
t tls_auth_standalone *tas; /* the control channel wrapping */
+    int opc=
ode;                      /* P_CONTROL_WKC_V2 with tls-crypt-v2 */
     str=
uct session_id client_sid;
     struct probe_request req;
-    uint8_t pack=
et[PROBE_PACKET_LEN];
+    uint8_t payload[CTRL_MSG_TLV_HEADER_LEN + PROBE_=
REQUEST_LEN];
     struct timeval last_send;   /* when the most recent prob=
e went out */
     struct timeval first_reply; /* arrival of the first repl=
y */
     bool got_reply;             /* first_reply is set */
@@ -170,11 +=
171,54 @@
            && !(ce->flags & CE_DISABLED);
 }
 
-/* Send probe p,=
 under a fresh random request_id=2E The packet is the
- * plaintext
- *   [=
opcode | key_id=3D0] [client session id] [probe request TLV]
- * that tls_w=
rap_control_v2_standalone() builds on the server, minus the
- * control-cha=
nnel wrapping, which is a follow-up=2E */
+/* Do a and b wrap the control c=
hannel with the same key? */
+static bool
+probe_same_wrap(const struct con=
nection_entry *a, const struct connection_entry *b)
+{
+    return streqnul=
l(a->tls_auth_file, b->tls_auth_file) && a->key_direction =3D=3D b->key_dir=
ection
+           && streqnull(a->tls_crypt_file, b->tls_crypt_file)
+    =
       && streqnull(a->tls_crypt_v2_file, b->tls_crypt_v2_file);
+}
+
+/* L=
oad ce's control channel key and set up the wrapping for the probes, as
+ *=
 do_init_crypto_tls() does for the connection=2E */
+static struct tls_auth=
_standalone *
+probe_wrap_init(struct context *c, const struct connection_e=
ntry *ce, struct gc_arena *gc)
+{
+    do_init_tls_wrap_key(c, ce);
+
+    =
struct tls_options to;
+    CLEAR(to);
+    init_tls_wrap_ctx(&to=2Etls_wra=
p, ce, true, &c->c1=2Eks);
+    if (ce->tls_crypt_v2_file)
+    {
+        =
to=2Etls_wrap=2Etls_crypt_v2_wkc =3D &c->c1=2Eks=2Etls_crypt_v2_wkc;
+    }=

+    to=2Ereplay_window =3D c->options=2Ereplay_window;
+    to=2Ereplay_t=
ime =3D c->options=2Ereplay_time;
+
+    struct tls_auth_standalone *tas =
=3D tls_auth_standalone_init(&to, gc);
+    tls_init_control_channel_frame_=
parameters(&tas->frame, ce->tls_mtu);
+    tas->tls_wrap=2Ework =3D alloc_b=
uf_gc(BUF_SIZE(&tas->frame), gc);
+    tas->workbuf =3D alloc_buf_gc(BUF_SI=
ZE(&tas->frame), gc);
+    return tas;
+}
+
+/* Drop the key probe_wrap_ini=
t() loaded: the connection loads it again,
+ * without freeing it first=2E =
*/
+static void
+probe_wrap_free(struct context *c, struct tls_auth_standal=
one *tas)
+{
+    tls_auth_standalone_free(tas);
+    free_key_ctx_bi(&c->c=
1=2Eks=2Etls_wrap_key);
+    CLEAR(c->c1=2Eks=2Etls_wrap_key);
+    buf_cle=
ar(&c->c1=2Eks=2Etls_crypt_v2_wkc);
+    free_buf(&c->c1=2Eks=2Etls_crypt_v=
2_wkc);
+    secure_memzero(&c->c1=2Eks=2Eoriginal_wrap_keydata, sizeof(c->=
c1=2Eks=2Eoriginal_wrap_keydata));
+}
+
+/* Send probe p, under a fresh ran=
dom request_id: the probe request TLV,
+ * wrapped like any other control c=
hannel packet=2E */
 static bool
 probe_send(struct probe_run *run, struct =
probe *p)
 {
@@ -184,24 +228,30 @@
         return false; /* see probe_sock=
ets_open() */
     }
 
-    struct buffer probe;
-    buf_set_write(&probe,=
 run->packet, sizeof(run->packet));
+    struct buffer payload;
+    buf_se=
t_write(&payload, run->payload, sizeof(run->payload));
     if (!rand_bytes=
((uint8_t *)&p->request_id, sizeof(p->request_id)))
     {
         msg(D_L=
OW, "server-probe: no randomness available for a probe");
         return f=
alse;
     }
     run->req=2Erequest_id =3D p->request_id;
-    if (!buf_wr=
ite_u8(&probe, (uint8_t)(P_CONTROL_V2 << P_OPCODE_SHIFT))
-        || !sess=
ion_id_write(&run->client_sid, &probe) || !probe_request_write(&probe, &run=
->req))
+    if (!probe_request_write(&payload, &run->req))
     {
        =
 msg(D_LOW, "server-probe: could not build a probe");
         return false=
;
     }
-    ASSERT(BLEN(&probe) =3D=3D (int)PROBE_PACKET_LEN);
+    /* pr=
obe points into run->tas and is valid until the next wrap */
+    struct bu=
ffer probe =3D tls_wrap_control_v2_standalone(&run->tas->tls_wrap, run->tas=
,
+                                                         &run->client_si=
d, &payload, run->opcode);
+    if (BLEN(&probe) =3D=3D 0)
+    {
+        =
msg(D_LOW, "server-probe: could not wrap a probe");
+        return false;
=
+    }
 
-    if (sendto(sd, (const char *)BPTR(&probe), PROBE_PACKET_LEN, =
0,
-               (const struct sockaddr *)&p->dest, p->destlen)
+    if (=
openvpn_sendto(sd, BPTR(&probe), BLENZ(&probe), 0, (const struct sockaddr *=
)&p->dest,
+                       p->destlen)
         < 0)
     {
       =
  msg(D_LOW | M_ERRNO, "server-probe: probe send failed");
@@ -353,8 +403,9=
 @@
 {
     struct buffer buf;
     buf_set_read(&buf, data, (size_t)len);
=
+    const struct link_socket_actual sender =3D { =2Edest =3D *from };
    =
 struct probe_reply reply;
-    if (!probe_reply_from_packet(&buf, &reply))=

+    if (!probe_reply_from_packet(&buf, &run->tas->tls_wrap, &sender, &rep=
ly))
     {
         return;
     }
@@ -509,23 +560,33 @@
     memcpy(l->ar=
ray, reordered, sizeof(*l->array) * (size_t)l->len);
 }
 
-/* Is any probed=
 remote wrapped? The probes are not wrapped yet, and must not
- * go out in=
 plaintext where the connection is wrapped=2E */
-static bool
-probe_any_wr=
apped(const struct connection_list *l)
+/* The probes are wrapped with one =
key, so all probed remotes need the same=2E
+ * Returns the first probed re=
mote, or NULL if they differ or there is none=2E */
+static const struct co=
nnection_entry *
+probe_wrap_entry(const struct connection_list *l)
 {
+   =
 const struct connection_entry *first =3D NULL;
     for (int i =3D 0; i < =
l->len; i++)
     {
         const struct connection_entry *ce =3D l->array=
[i];
-        if (probe_eligible(ce) && (ce->tls_auth_file || ce->tls_crypt=
_file || ce->tls_crypt_v2_file))
+        if (!probe_eligible(ce))
        =
 {
-            msg(M_INFO, "server-probe: %s:%s uses --tls-auth, --tls-cry=
pt or --tls-crypt-v2;"
-                        " not probing, using config=
ured order",
-                ce->remote, ce->remote_port);
-            re=
turn true;
+            continue;
+        }
+        if (!first)
+        =
{
+            first =3D ce;
+        }
+        else if (!probe_same_wrap(=
first, ce))
+        {
+            msg(M_INFO,
+                "server-pr=
obe: %s:%s has another --tls-auth/--tls-crypt key than %s:%s;"
+           =
     " not probing, using configured order",
+                ce->remote, c=
e->remote_port, first->remote, first->remote_port);
+            return NUL=
L;
         }
     }
-    return false;
+    return first;
 }
 
 /* Resolve=
 ce, and where it binds locally its local address, and add its probe=2E
@@ =
-656,7 +717,8 @@
     {
         return;
     }
-    if (probe_any_wrapped(=
l))
+    const struct connection_entry *wrap_ce =3D probe_wrap_entry(l);
+ =
   if (!wrap_ce)
     {
         l->probed =3D true;
         return;
@@ -7=
02,6 +764,8 @@
         gc_free(&gc);
         return;
     }
+    run=2Eta=
s =3D probe_wrap_init(c, wrap_ce, &gc);
+    run=2Eopcode =3D run=2Etas->tl=
s_wrap=2Etls_crypt_v2_wkc ? P_CONTROL_WKC_V2 : P_CONTROL_V2;
 
     struct =
timeval start;
     openvpn_gettimeofday(&start, NULL);
@@ -711,6 +775,7 @@=

     probe_wave(&run, c->sig);
     probe_timer_resolution_end(timer_raise=
d);
     probe_sockets_close(&run);
+    probe_wrap_free(c, run=2Etas);
   =
  if (c->sig->signal_received)
     {
         gc_free(&gc);
diff --git a/s=
rc/openvpn/socket=2Eh b/src/openvpn/socket=2Eh
index 678af79=2E=2E1909802 1=
00644
--- a/src/openvpn/socket=2Eh
+++ b/src/openvpn/socket=2Eh
@@ -327,6 +=
327,14 @@
     return send(sockfd, buf, (int)len, flags);
 }
 
+static inli=
ne ssize_t
+openvpn_sendto(socket_descriptor_t sockfd, const void *buf, siz=
e_t len, int flags,
+               const struct sockaddr *to, socklen_t to=
len)
+{
+    ASSERT(len <=3D INT_MAX);
+    return sendto(sockfd, buf, (int=
)len, flags, to, tolen);
+}
+
 static inline int
 openvpn_bind(socket_descr=
iptor_t sockfd, const struct sockaddr *addr, size_t addrlen)
 {
@@ -341,6 +=
349,8 @@
     select(nfds, readfds, writefds, exceptfds, timeout)
 #define =
openvpn_send(sockfd, buf, len, flags) send(sockfd, buf, len, flags)
 #defin=
e openvpn_bind(sockfd, addr, addrlen)   bind(sockfd, addr, addrlen)
+#defin=
e openvpn_sendto(sockfd, buf, len, flags, to, tolen) \
+    sendto(sockfd, =
buf, len, flags, to, tolen)
 
 #endif /* ifdef _WIN32 */
 
diff --git a/src=
/openvpn/ssl_pkt=2Ec b/src/openvpn/ssl_pkt=2Ec
index 36f03f2=2E=2Eb33a684 1=
00644
--- a/src/openvpn/ssl_pkt=2Ec
+++ b/src/openvpn/ssl_pkt=2Ec
@@ -153,7=
 +153,8 @@
         }
 
         if ((header >> P_OPCODE_SHIFT) =3D=3D P_CO=
NTROL_HARD_RESET_CLIENT_V3
-            || (header >> P_OPCODE_SHIFT) =3D=
=3D P_CONTROL_WKC_V1)
+            || (header >> P_OPCODE_SHIFT) =3D=3D P_C=
ONTROL_WKC_V1
+            || (header >> P_OPCODE_SHIFT) =3D=3D P_CONTROL_W=
KC_V2)
         {
             if (!ctx->tls_crypt_v2_wkc || !buf_copy(&ctx=
->work, ctx->tls_crypt_v2_wkc))
             {
@@ -218,7 +219,8 @@
     boo=
l ret =3D false;
 
     const uint8_t opcode =3D *(BPTR(buf)) >> P_OPCODE_S=
HIFT;
-    if ((opcode =3D=3D P_CONTROL_HARD_RESET_CLIENT_V3 || opcode =3D=
=3D P_CONTROL_WKC_V1)
+    if ((opcode =3D=3D P_CONTROL_HARD_RESET_CLIENT_V=
3 || opcode =3D=3D P_CONTROL_WKC_V1
+         || opcode =3D=3D P_CONTROL_WK=
C_V2)
         && !tls_crypt_v2_extract_client_key(buf, ctx, opt))
     {
 =
        msg(D_TLS_ERRORS, "TLS Error: can not extract tls-crypt-v2 client k=
ey from %s",
@@ -334,7 +336,7 @@
     /* Allow only the reset packet or the=
 first packet of the actual handshake=2E */
     if (op !=3D P_CONTROL_HARD=
_RESET_CLIENT_V2 && op !=3D P_CONTROL_HARD_RESET_CLIENT_V3
         && op !=
=3D P_CONTROL_V1 && op !=3D P_CONTROL_WKC_V1 && op !=3D P_ACK_V1
-        &=
& op !=3D P_CONTROL_V2)
+        && op !=3D P_CONTROL_V2 && op !=3D P_CONTR=
OL_WKC_V2)
     {
         /*
          * This can occur due to bogus data =
or DoS packets=2E
@@ -409,8 +411,9 @@
     {
         return VERDICT_VALID_=
WKC_V1;
     }
-    else if (op =3D=3D P_CONTROL_V2)
+    else if (op =3D=
=3D P_CONTROL_V2 || op =3D=3D P_CONTROL_WKC_V2)
     {
+        /* read_con=
trol_auth() has taken the WKc off, so both are alike now */
         return=
 VERDICT_VALID_CONTROL_V2;
     }
     else
@@ -468,8 +471,11 @@
 
 struct =
buffer
 tls_wrap_control_v2_standalone(struct tls_wrap_ctx *ctx, const stru=
ct tls_auth_standalone *tas,
-                               const struct s=
ession_id *own_sid, const struct buffer *payload)
+                        =
       const struct session_id *own_sid, const struct buffer *payload,
+   =
                            int opcode)
 {
+    ASSERT(opcode =3D=3D P_CONT=
ROL_V2 || opcode =3D=3D P_CONTROL_WKC_V2);
+
     /* Copy buffer here to po=
int at the same data but allow tls_wrap_control
      * to potentially chan=
ge buf to point to another buffer without
      * modifying the buffer in t=
as */
@@ -480,7 +486,7 @@
      * array and no message id, so the payload g=
oes in as it is=2E */
     ASSERT(buf_copy(&buf, payload));
 
-    uint8_t =
header =3D (uint8_t)(P_CONTROL_V2 << P_OPCODE_SHIFT);
+    uint8_t header =
=3D (uint8_t)(opcode << P_OPCODE_SHIFT);
 
     /* Add tls-auth/tls-crypt w=
rapping, this might replace buf with
      * ctx->work */
@@ -490,11 +496,1=
4 @@
 }
 
 bool
-probe_reply_from_packet(struct buffer *packet, struct prob=
e_reply *reply)
+probe_reply_from_packet(struct buffer *packet, const struc=
t tls_wrap_ctx *wrap,
+                        const struct link_socket_act=
ual *from, struct probe_reply *reply)
 {
-    /* [opcode | key_id] [server =
session id] [TLVs] */
+    /* read_control_auth() takes a context it may ch=
ange, so give it a copy,
+     * as tls_pre_decrypt_lite() does=2E It leave=
s the packet at the TLVs=2E */
+    struct tls_wrap_ctx tmp =3D *wrap;
    =
 return BLEN(packet) >=3D 1 + (int)SID_SIZE && (*BPTR(packet) >> P_OPCODE_S=
HIFT) =3D=3D P_CONTROL_V2
-           && buf_advance(packet, 1 + SID_SIZE) =
&& probe_reply_find(packet, reply);
+           && read_control_auth(packet=
, &tmp, from, NULL) && probe_reply_find(packet, reply);
 }
 
 struct sessio=
n_id
diff --git a/src/openvpn/ssl_pkt=2Eh b/src/openvpn/ssl_pkt=2Eh
index f=
d99325=2E=2E6c8eca1 100644
--- a/src/openvpn/ssl_pkt=2Eh
+++ b/src/openvpn/=
ssl_pkt=2Eh
@@ -289,25 +289,31 @@
  * @param tas       standalone auth cont=
ext, providing the work buffer
  * @param own_sid   the session id to send =
as ours
  * @param payload   the TLVs to wrap
+ * @param opcode    P_CONTRO=
L_V2, or P_CONTROL_WKC_V2 to append the
+ *                  tls-crypt-v2 c=
lient key of ctx
  * @return          the wrapped packet, ready to send
  *=
/
 struct buffer tls_wrap_control_v2_standalone(struct tls_wrap_ctx *ctx,
 =
                                             const struct tls_auth_standalo=
ne *tas,
                                              const struct session=
_id *own_sid,
-                                             const struct bu=
ffer *payload);
+                                             const struct =
buffer *payload, int opcode);
 
 struct probe_reply;
+struct link_socket_ac=
tual;
 
 /**
  * Read the probe reply from a received datagram: a P_CONTROL=
_V2 packet holding
- * one=2E Which probe it answers, by request_id and sou=
rce address and port, is
- * for the caller to check=2E
+ * one, wrapped li=
ke our probes=2E Which probe it answers, by request_id and
+ * source addre=
ss and port, is for the caller to check=2E
  *
  * @param packet   the data=
gram; consumed as it is read
+ * @param wrap     the wrapping the probes we=
re sent with; not modified
+ * @param from     the sender, for log messages=

  * @param reply    filled with the probe reply on success
- * @return tru=
e if the datagram is a well-formed probe reply
+ * @return true if the data=
gram unwraps to a well-formed probe reply
  */
-bool probe_reply_from_packe=
t(struct buffer *packet, struct probe_reply *reply);
+bool probe_reply_from=
_packet(struct buffer *packet, const struct tls_wrap_ctx *wrap,
+          =
                   const struct link_socket_actual *from, struct probe_repl=
y *reply);
 
 
 /**
diff --git a/tests/unit_tests/openvpn/test_pkt=2Ec b/te=
sts/unit_tests/openvpn/test_pkt=2Ec
index 23f28b2=2E=2Efd9a791 100644
--- a=
/tests/unit_tests/openvpn/test_pkt=2Ec
+++ b/tests/unit_tests/openvpn/test_=
pkt=2Ec
@@ -807,8 +807,8 @@
 
     /* Client side: opcode, session id and t=
he wrapping around the bare TLVs,
      * with none of the reliability laye=
r's fields=2E */
-    struct buffer buf =3D
-        tls_wrap_control_v2_st=
andalone(&tas_client->tls_wrap, tas_client, &sid, &payload);
+    struct bu=
ffer buf =3D tls_wrap_control_v2_standalone(&tas_client->tls_wrap, tas_clie=
nt, &sid,
+                                                       &payload,=
 P_CONTROL_V2);
     assert_int_equal((BPTR(&buf))[0] >> P_OPCODE_SHIFT, P_=
CONTROL_V2);
 
     /* Server side: the stateless path must take the opcode=
, verify the
@@ -844,9 +844,137 @@
         free_buf(&copy);
     }
 
+    =
/* The reply, wrapped as send_probe_reply() does, is read by the client
+  =
   * through its own side of the wrapping=2E */
+    struct tls_wrap_ctx se=
rver_wrap =3D tas_server->tls_wrap;
+    reset_packet_id_send(&server_wrap=
=2Eopt=2Epacket_id=2Esend);
+    const struct probe_reply reply =3D { =2Ere=
quest_id =3D req=2Erequest_id, =2Epriority =3D 7 };
+    buf_reset_len(&pay=
load);
+    assert_true(probe_reply_write(&payload, &reply));
+    buf =3D =
tls_wrap_control_v2_standalone(&server_wrap, tas_server, &sid, &payload, P_=
CONTROL_V2);
+    struct probe_reply got_reply =3D { 0 };
+    assert_true(=
probe_reply_from_packet(&buf, &tas_client->tls_wrap, NULL, &got_reply));
+ =
   assert_true(got_reply=2Erequest_id =3D=3D reply=2Erequest_id);
+    asse=
rt_int_equal(got_reply=2Epriority, 7);
+
+    /* and an altered reply is no=
t taken */
+    if (tas_server->tls_wrap=2Emode !=3D TLS_WRAP_NONE)
+    {
=
+        buf =3D tls_wrap_control_v2_standalone(&server_wrap, tas_server, &=
sid, &payload,
+                                             P_CONTROL_V2);=

+        (BPTR(&buf))[BLEN(&buf) - 1] ^=3D 0xff;
+        assert_false(pro=
be_reply_from_packet(&buf, &tas_client->tls_wrap, NULL, &got_reply));
+    =
}
+
     free_buf(&payload);
 }
 
+/* A tls-crypt-v2 key pair: the client k=
ey is wrapped with the server key */
+static const char tls_crypt_v2_server=
_key[] =3D
+    "-----BEGIN OpenVPN tls-crypt-v2 server key-----\n"
+    "7=
LVw2uhDG1Aa/Yioax0M+23C2g2Pxd0X8oC/PUFkMvj0CTXsYqfdRVjGGhFSE2hB\n"
+    "5M=
F8mUHepOGiP7EL3O5qbDH0NqFqBbruIpg6K6ihI78jYT+IE9sVQ39+Up92x9fm\n"
+    "zW8=
+SP2h5N25TCw8lJvw1ILlcfvREhtIpqDaYzib1k0=3D\n"
+    "-----END OpenVPN tls-c=
rypt-v2 server key-----\n";
+
+static const char tls_crypt_v2_client_key[] =
=3D
+    "-----BEGIN OpenVPN tls-crypt-v2 client key-----\n"
+    "ySQZUrhT=
uChXyVuXV9FELQ5c5zprMOXeydGvUiB07eRxPWuGZxHLTP6tDEkBtPRQ\n"
+    "3DP4ky7Aj=
PGUiUTkfOxMiNI/VFOW8dZHiYYmJenfccthunY2VrgM6Yh0dt/0awg+\n"
+    "b+Q8dqLozl=
ViK3+5i0rz2iMkSjLPAY8knhvdKEK+2XDZTP4xv+qHqR823+UFJxnD\n"
+    "IoVNxdTS8N/=
ao7qvCrmVI1aIitowTC8f6uongW/zoD5kC7P3NX6LnXcct2hYqvjz\n"
+    "u9yqZWZKS3JR=
GpNLfkHydOpwYmrpL5ypjxPJn7hTATegK2Rrnn/T+TGFv1wUyP2U\n"
+    "5bhDvh1JBkyY/=
f9gTuMM4GKg9C6X1P1Ppvm4LH2JxxVZyaHpe4H741ToR8bsW3gE\n"
+    "Pzv5NSbWd6RiCB=
+Ys+BkxnwJUOaIG/mgqE8NBHPFUNk6yQ0x9l4kCpokzGUw4LcI\n"
+    "i2+6lDaT8kaYVZ1=
PhDzU5TJueGfcxIhiY8wVytWkntTqzbOMe3YwP3OXWM8tObcS\n"
+    "FA9x5foYlPO3F1Ts=
DCd08C1Ve3+Hj9xcsqMs1UlH9gVljATZ2VAJ4u+NPnOjH2Nf\n"
+    "UiGq60MuXNdlRzBLf=
e/xluM8CjD69tPvwbvKOV+w4mIPvqRV6H4Pc2NhRqsI+8Ss\n"
+    "opreodq58+Lkp6chID=
Kat7rJEY+xdG7exAIjXX5GHGPO3QZhnwXvhJLCu3EH8x4j\n"
+    "R8v0hKKtxOWJO0/wZPx=
B07TOqTTkte19wQEr\n"
+    "-----END OpenVPN tls-crypt-v2 client key-----\n"=
;
+
+/* A tls-crypt-v2 client probes with P_CONTROL_WKC_V2=2E The server ge=
ts the
+ * client key from the WKc, takes the probe and answers it with tha=
t key,
+ * which the client can read=2E A probe with a damaged WKc is dropp=
ed=2E */
+static void
+test_control_wkc_v2_roundtrip(void **ut_state)
+{
+ =
   struct frame frame =3D { =2Ebuf =3D { =2Eheadroom =3D 200, =2Epayload_si=
ze =3D 1400 }, 0 };
+    struct link_socket_actual from =3D { 0 };
+    str=
uct session_id sid =3D { { 1, 2, 3, 4, 5, 6, 7, 8 } };
+    now =3D 0x22446=
688;
+
+    /* the client, as probe_wrap_init() sets it up */
+    struct t=
ls_auth_standalone tas_client =3D { =2Eframe =3D frame };
+    struct buffe=
r wkc =3D { 0 };
+    tas_client=2Etls_wrap=2Emode =3D TLS_WRAP_CRYPT;
+   =
 tas_client=2Etls_wrap=2Eopt=2Eflags |=3D (CO_IGNORE_PACKET_ID | CO_PACKET_=
ID_LONG_FORM);
+    tls_crypt_v2_init_client_key(&tas_client=2Etls_wrap=2Eo=
pt=2Ekey_ctx_bi,
+                                 &tas_client=2Etls_wrap=
=2Eoriginal_wrap_keydata, &wkc,
+                                 tls_crypt=
_v2_client_key, true);
+    tas_client=2Etls_wrap=2Etls_crypt_v2_wkc =3D &w=
kc;
+    tas_client=2Etls_wrap=2Ework =3D alloc_buf(1600);
+    tas_client=
=2Eworkbuf =3D alloc_buf(1600);
+    packet_id_init(&tas_client=2Etls_wrap=
=2Eopt=2Epacket_id, 5, 5, "UNITTEST", 0);
+
+    /* the server: no wrapping=
 of its own, only the server key */
+    struct tls_auth_standalone tas_ser=
ver =3D { =2Eframe =3D frame };
+    tas_server=2Etls_wrap=2Eopt=2Eflags |=
=3D CO_IGNORE_PACKET_ID;
+    tls_crypt_v2_init_server_key(&tas_server=2Etl=
s_wrap=2Etls_crypt_v2_server_key, true,
+                                 t=
ls_crypt_v2_server_key, true);
+    tas_server=2Etls_wrap=2Ework =3D alloc_=
buf(1600);
+    tas_server=2Eworkbuf =3D alloc_buf(1600);
+    packet_id_in=
it(&tas_server=2Etls_wrap=2Eopt=2Epacket_id, 5, 5, "UNITTEST", 0);
+
+    c=
onst struct probe_request req =3D { =2Erequest_id =3D 0x1122334455667788ULL=
,
+                                       =2Etimestamp =3D 0x22446688 };
+ =
   struct buffer payload =3D alloc_buf(64);
+    assert_true(probe_request_=
write(&payload, &req));
+    struct buffer buf =3D tls_wrap_control_v2_stan=
dalone(&tas_client=2Etls_wrap, &tas_client, &sid,
+                        =
                               &payload, P_CONTROL_WKC_V2);
+    assert_int=
_equal((BPTR(&buf))[0] >> P_OPCODE_SHIFT, P_CONTROL_WKC_V2);
+
+    struct =
tls_pre_decrypt_state state =3D { 0 };
+    assert_int_equal(tls_pre_decryp=
t_lite(&tas_server, &state, &from, &buf),
+                     VERDICT_VAL=
ID_CONTROL_V2);
+    assert_true(state=2Etls_wrap_tmp=2Ecleanup_key_ctx);
+=
    struct probe_request got =3D { 0 };
+    assert_int_equal(probe_request=
_check(&state=2Enewbuf, req=2Etimestamp, 30, &got), PROBE_OK);
+    assert_=
true(got=2Erequest_id =3D=3D req=2Erequest_id);
+
+    /* the reply, as sen=
d_probe_reply() wraps it */
+    reset_packet_id_send(&state=2Etls_wrap_tmp=
=2Eopt=2Epacket_id=2Esend);
+    state=2Etls_wrap_tmp=2Eopt=2Epacket_id=2Er=
ec=2Einitialized =3D true;
+    const struct probe_reply reply =3D { =2Ereq=
uest_id =3D req=2Erequest_id, =2Epriority =3D 7 };
+    buf_reset_len(&payl=
oad);
+    assert_true(probe_reply_write(&payload, &reply));
+    buf =3D t=
ls_wrap_control_v2_standalone(&state=2Etls_wrap_tmp, &tas_server, &sid, &pa=
yload,
+                                         P_CONTROL_V2);
+    struct=
 probe_reply got_reply =3D { 0 };
+    assert_true(probe_reply_from_packet(=
&buf, &tas_client=2Etls_wrap, NULL, &got_reply));
+    assert_true(got_repl=
y=2Erequest_id =3D=3D reply=2Erequest_id);
+    assert_int_equal(got_reply=
=2Epriority, 7);
+    free_tls_pre_decrypt_state(&state);
+
+    /* a damag=
ed WKc */
+    buf_reset_len(&payload);
+    assert_true(probe_request_writ=
e(&payload, &req));
+    buf =3D tls_wrap_control_v2_standalone(&tas_client=
=2Etls_wrap, &tas_client, &sid, &payload,
+                                =
         P_CONTROL_WKC_V2);
+    (BPTR(&buf))[BLEN(&buf) - BLEN(&wkc) / 2] =
^=3D 0xff;
+    CLEAR(state);
+    assert_int_equal(tls_pre_decrypt_lite(&t=
as_server, &state, &from, &buf), VERDICT_INVALID);
+    free_tls_pre_decryp=
t_state(&state);
+
+    free_buf(&payload);
+    free_buf(&wkc);
+    free_=
key_ctx(&tas_server=2Etls_wrap=2Etls_crypt_v2_server_key);
+    packet_id_f=
ree(&tas_client=2Etls_wrap=2Eopt=2Epacket_id);
+    packet_id_free(&tas_ser=
ver=2Etls_wrap=2Eopt=2Epacket_id);
+    free_tas(&tas_client);
+    free_ta=
s(&tas_server);
+}
+
 static void
 test_control_v2_standalone_plain(void **=
ut_state)
 {
@@ -889,11 +1017,14 @@
     tas_server=2Eframe =3D frame;
    =
 tas_client=2Eframe =3D frame;
     packet_id_init(&tas_client=2Etls_wrap=
=2Eopt=2Epacket_id, 5, 5, "UNITTEST", 0);
+    /* for wrapping the reply, a=
s tls_auth_standalone_init() sets up */
+    packet_id_init(&tas_server=2Et=
ls_wrap=2Eopt=2Epacket_id, 5, 5, "UNITTEST", 0);
 
     now =3D 0x22446688;=

     control_v2_standalone_roundtrip(&tas_client, &tas_server);
 
     pac=
ket_id_free(&tas_client=2Etls_wrap=2Eopt=2Epacket_id);
+    packet_id_free(=
&tas_server=2Etls_wrap=2Eopt=2Epacket_id);
     free_tas(&tas_client);
    =
 free_tas(&tas_server);
 }
@@ -1019,9 +1150,10 @@
 {
     struct gc_arena g=
c =3D gc_new();
     struct probe_reply out =3D { 0 };
+    const struct tl=
s_wrap_ctx wrap =3D { =2Emode =3D TLS_WRAP_NONE };
 
     struct buffer buf=
 =3D reply_packet(P_CONTROL_V2, 1003, &gc);
-    assert_true(probe_reply_fr=
om_packet(&buf, &out));
+    assert_true(probe_reply_from_packet(&buf, &wra=
p, NULL, &out));
     assert_true(out=2Erequest_id =3D=3D 1003);
     asser=
t_int_equal(out=2Epriority, 3);
 
@@ -1034,13 +1166,14 @@
 {
     struct gc=
_arena gc =3D gc_new();
     struct probe_reply out =3D { 0 };
+    const s=
truct tls_wrap_ctx wrap =3D { =2Emode =3D TLS_WRAP_NONE };
 
     struct bu=
ffer buf =3D reply_packet(P_CONTROL_V1, 1000, &gc);
-    assert_false(probe=
_reply_from_packet(&buf, &out));
+    assert_false(probe_reply_from_packet(=
&buf, &wrap, NULL, &out));
 
     buf =3D reply_packet(P_CONTROL_V2, 1000, =
&gc);
     buf=2Elen =3D (int)SID_SIZE; /* opcode and all but one session i=
d byte */
-    assert_false(probe_reply_from_packet(&buf, &out));
+    asse=
rt_false(probe_reply_from_packet(&buf, &wrap, NULL, &out));
 
     gc_free(=
&gc);
 }
@@ -1101,6 +1234,7 @@
         cmocka_unit_test(test_control_v2_st=
andalone_tls_auth),
         cmocka_unit_test(test_control_v2_standalone_tl=
s_crypt),
         cmocka_unit_test(test_write_control_auth_out_buf),
+    =
    cmocka_unit_test(test_control_wkc_v2_roundtrip),
         cmocka_unit_t=
est(test_probe_reply_from_packet),
         cmocka_unit_test(test_probe_rep=
ly_from_packet_rejects),
         cmocka_unit_test(test_extract_control_mes=
sage),

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1750?=
usp=3Demail
To unsubscribe, or for help writing mail filters, visit https:/=
/gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: newpatchs=
et
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I1f9d7b5=
a5ec19bf77c0c212795f583c5ba4c03ac
Gerrit-Change-Number: 1750
Gerrit-PatchSe=
t: 32
Gerrit-Owner: Lev Stipakov <lstipakov@gmail=2Ecom>
Gerrit-Reviewer: A=
rne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Ralf Lici <ralf@m=
andelbit=2Ecom>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=
=2Enet>
Gerrit-Attention: Ralf Lici <ralf@mandelbit=2Ecom>
Gerrit-Attention=
: Lev Stipakov <lstipakov@gmail=2Ecom>
Gerrit-Attention: Arne Schwabe <arne=
-openvpn@rfc2549=2Eorg>

--Aa1tGRBXf9c=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Lev Stipakov, Ralf Lici=2E </p>
<p>Lev =
Stipakov <strong>uploaded patch set #32</strong> to this change=2E</p><p><a=
 href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1750?usp=3Demail">View =
Change</a></p><pre class=3D"blocks" style=3D"font-family: monospace,monospa=
ce; white-space: pre-wrap;">probe: Wrap the probes with tls-auth/tls-crypt/=
tls-crypt-v2<br><br>--server-probe sent its probes in plaintext, so it skip=
ped probing<br>whenever a remote used control channel wrapping=2E<br><br>Th=
e client now loads the control channel key of the first probed remote<br>an=
d wraps every probe with it, as the connection would, through<br>tls_wrap_c=
ontrol_v2_standalone()=2E probe_reply_from_packet() unwraps the<br>reply wi=
th read_control_auth()=2E If the probed remotes do not all use the<br>same =
key, nothing is probed and the configured order is kept=2E The key is<br>fr=
eed after probing and the connection loads it again, so its log lines<br>ap=
pear twice=2E<br><br>With tls-crypt-v2 the server learns the client key onl=
y from the WKc,<br>so the probe goes out as P_CONTROL_WKC_V2 with the WKc a=
ppended=2E A<br>server now answers P_CONTROL_WKC_V2 statelessly, under the =
same rate<br>limits as P_CONTROL_V2, unwrapping it like P_CONTROL_WKC_V1, a=
nd replies<br>with a plain P_CONTROL_V2=2E As with the stateless handling o=
f the initial<br>reset, --tls-crypt-v2-verify and --tls-crypt-v2-max-age ar=
e not applied<br>to a probe: any holder of a client key the server can unwr=
ap gets a<br>reply=2E<br><br>openvpn_sendto() is added next to openvpn_send=
(), for the length<br>argument that is an int on Windows=2E<br><br>Change-I=
d: I1f9d7b5a5ec19bf77c0c212795f583c5ba4c03ac<br>Signed-off-by: Lev Stipakov=
 &lt;lev@openvpn=2Enet&gt;<br>---<br>M doc/man-sections/client-options=2Ers=
t<br>M src/openvpn/mudp=2Ec<br>M src/openvpn/probe_client=2Ec<br>M src/open=
vpn/socket=2Eh<br>M src/openvpn/ssl_pkt=2Ec<br>M src/openvpn/ssl_pkt=2Eh<br=
>M tests/unit_tests/openvpn/test_pkt=2Ec<br>7 files changed, 281 insertions=
(+), 54 deletions(-)<br><br></pre><pre class=3D"blocks" style=3D"font-famil=
y: monospace,monospace; white-space: pre-wrap;">git pull ssh://gerrit=2Eope=
nvpn=2Enet:29418/openvpn refs/changes/50/1750/32</pre><pre style=3D"font-fa=
mily: monospace,monospace; white-space: pre-wrap;"><span>diff --git a/doc/m=
an-sections/client-options=2Erst b/doc/man-sections/client-options=2Erst</s=
pan><br><span>index b7c2fd3=2E=2Ee9bd0a9 100644</span><br><span>--- a/doc/m=
an-sections/client-options=2Erst</span><br><span>+++ b/doc/man-sections/cli=
ent-options=2Erst</span><br><span>@@ -622,9 +622,10 @@</span><br><span>   `=
`--bind``, or the default without ``--client``, ``--pull`` or</span><br><sp=
an>   ``--nobind``), its probe is sent from the same address and port=2E</s=
pan><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-  No r=
emote is probed if any UDP remote uses control-channel wrapping</span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-  (``--tls-auth``, ``--tls-crypt`=
` or ``--tls-crypt-v2``), which the probe</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-  does not support yet, nor with ``--ip-remote-hint`` o=
r</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  The probe is wra=
pped like the connection&#39;s control channel</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+  (``--tls-auth``, ``--tls-crypt`` or ``--tls-cr=
ypt-v2``), so all probed</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+  remotes must use the same key; otherwise no remote is probed and the=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  configured order =
is kept=2E Nothing is probed with ``--ip-remote-hint`` or</span><br><span> =
  ``--remote-random-hostname``=2E</span><br><span> </span><br><span>   At m=
ost 32 probes are sent; further remotes are not probed=2E The probes go</sp=
an><br><span>diff --git a/src/openvpn/mudp=2Ec b/src/openvpn/mudp=2Ec</span=
><br><span>index 783daf0=2E=2E3f268ab 100644</span><br><span>--- a/src/open=
vpn/mudp=2Ec</span><br><span>+++ b/src/openvpn/mudp=2Ec</span><br><span>@@ =
-111,8 +111,10 @@</span><br><span>     reset_packet_id_send(&amp;state-&gt;=
tls_wrap_tmp=2Eopt=2Epacket_id=2Esend);</span><br><span>     state-&gt;tls_=
wrap_tmp=2Eopt=2Epacket_id=2Erec=2Einitialized =3D true;</span><br><span> <=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-    struct buffer buf =
=3D</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        tls_wrap_c=
ontrol_v2_standalone(&amp;state-&gt;tls_wrap_tmp, tas, own_sid, &amp;payloa=
d);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* A P_CONTR=
OL_WKC_V2 probe is answered with P_CONTROL_V2 too: the reply</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+     * needs no WKc */</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    struct buffer buf =3D tls_w=
rap_control_v2_standalone(&amp;state-&gt;tls_wrap_tmp, tas, own_sid,</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+                          =
                             &amp;payload, P_CONTROL_V2);</span><br><span> =
    send_standalone_reply(m, &amp;buf, &quot;Server Probe&quot;, &quot;Prob=
e request from client, sending probe reply&quot;,</span><br><span>         =
                  sock);</span><br><span> </span><br><span>diff --git a/src=
/openvpn/probe_client=2Ec b/src/openvpn/probe_client=2Ec</span><br><span>in=
dex ae7a6b8=2E=2E58538b7 100644</span><br><span>--- a/src/openvpn/probe_cli=
ent=2Ec</span><br><span>+++ b/src/openvpn/probe_client=2Ec</span><br><span>=
@@ -33,6 +33,8 @@</span><br><span> #include &quot;probe_client=2Eh&quot;</s=
pan><br><span> #include &quot;openvpn=2Eh&quot;</span><br><span> #include &=
quot;probe=2Eh&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+#include &quot;init=2Eh&quot;</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+#include &quot;ssl=2Eh&quot;</span><br><span> #include &quot;ssl=
_pkt=2Eh&quot;</span><br><span> #include &quot;session_id=2Eh&quot;</span><=
br><span> #include &quot;socket=2Eh&quot;</span><br><span>@@ -63,9 +65,6 @@=
</span><br><span>  * their configured order behind the ones that answered=
=2E */</span><br><span> #define PROBE_WAVE_MAX 32</span><br><span> </span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-/* [opcode | key_id] [client =
session id] [probe request TLV] */</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-#define PROBE_PACKET_LEN (1 + SID_SIZE + CTRL_MSG_TLV_HEADER_L=
EN + PROBE_REQUEST_LEN)</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-</span><br><span> /* A probe socket, bound like the connection socket of =
its remotes=2E One per</span><br><span>  * address family and local binding=
 in use=2E */</span><br><span> struct probe_socket</span><br><span>@@ -102,=
11 +101,13 @@</span><br><span>     int n_socks;</span><br><span>     struct=
 probe *probes;</span><br><span>     int n_probes;</span><br><span style=3D=
"color: hsl(0, 100%, 40%);">-    int pending; /* probes sent and not answer=
ed yet */</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    int beyo=
nd;  /* entries not probed, as the wave was full */</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    int pending;                     /* p=
robes sent and not answered yet */</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    int beyond;                      /* entries not probed, =
as the wave was full */</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    struct tls_auth_standalone *tas; /* the control channel wrapping */=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    int opcode;    =
                  /* P_CONTROL_WKC_V2 with tls-crypt-v2 */</span><br><span>=
     struct session_id client_sid;</span><br><span>     struct probe_reques=
t req;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    uint8_t pac=
ket[PROBE_PACKET_LEN];</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    uint8_t payload[CTRL_MSG_TLV_HEADER_LEN + PROBE_REQUEST_LEN];</span>=
<br><span>     struct timeval last_send;   /* when the most recent probe we=
nt out */</span><br><span>     struct timeval first_reply; /* arrival of th=
e first reply */</span><br><span>     bool got_reply;             /* first_=
reply is set */</span><br><span>@@ -170,11 +171,54 @@</span><br><span>     =
       &amp;&amp; !(ce-&gt;flags &amp; CE_DISABLED);</span><br><span> }</sp=
an><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-/* Send=
 probe p, under a fresh random request_id=2E The packet is the</span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">- * plaintext</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">- *   [opcode | key_id=3D0] [client session =
id] [probe request TLV]</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>- * that tls_wrap_control_v2_standalone() builds on the server, minus the<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">- * control-channel wra=
pping, which is a follow-up=2E */</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+/* Do a and b wrap the control channel with the same key? */<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+static bool</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+probe_same_wrap(const struct=
 connection_entry *a, const struct connection_entry *b)</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    return streqnull(a-&gt;tls_auth_file, b-&gt;tls_auth_=
file) &amp;&amp; a-&gt;key_direction =3D=3D b-&gt;key_direction</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+           &amp;&amp; streqnull=
(a-&gt;tls_crypt_file, b-&gt;tls_crypt_file)</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+           &amp;&amp; streqnull(a-&gt;tls_crypt_v2=
_file, b-&gt;tls_crypt_v2_file);</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+/* Load ce&#39;s control=
 channel key and set up the wrapping for the probes, as</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+ * do_init_crypto_tls() does for the co=
nnection=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+stati=
c struct tls_auth_standalone *</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+probe_wrap_init(struct context *c, const struct connection_entry=
 *ce, struct gc_arena *gc)</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    do_init=
_tls_wrap_key(c, ce);</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct tls_op=
tions to;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    CLEAR(=
to);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    init_tls_wr=
ap_ctx(&amp;to=2Etls_wrap, ce, true, &amp;c-&gt;c1=2Eks);</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    if (ce-&gt;tls_crypt_v2_file)</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+        to=2Etls_wrap=2Etls_crypt_v2_=
wkc =3D &amp;c-&gt;c1=2Eks=2Etls_crypt_v2_wkc;</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    to=2Ereplay_window =3D c-&gt;options=2Ereplay_window;</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    to=2Ereplay_time =3D=
 c-&gt;options=2Ereplay_time;</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struc=
t tls_auth_standalone *tas =3D tls_auth_standalone_init(&amp;to, gc);</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    tls_init_control_chan=
nel_frame_parameters(&amp;tas-&gt;frame, ce-&gt;tls_mtu);</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    tas-&gt;tls_wrap=2Ework =3D alloc=
_buf_gc(BUF_SIZE(&amp;tas-&gt;frame), gc);</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    tas-&gt;workbuf =3D alloc_buf_gc(BUF_SIZE(&amp;t=
as-&gt;frame), gc);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    return tas;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+/* Drop the key probe_wrap_init() loaded:=
 the connection loads it again,</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+ * without freeing it first=2E */</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+static void</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+probe_wrap_free(struct context *c, struct tls_auth_standa=
lone *tas)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    tls_auth_standalone_fre=
e(tas);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    free_key=
_ctx_bi(&amp;c-&gt;c1=2Eks=2Etls_wrap_key);</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    CLEAR(c-&gt;c1=2Eks=2Etls_wrap_key);</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    buf_clear(&amp;c-&gt;c1=2E=
ks=2Etls_crypt_v2_wkc);</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    free_buf(&amp;c-&gt;c1=2Eks=2Etls_crypt_v2_wkc);</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    secure_memzero(&amp;c-&gt;c1=2Eks=
=2Eoriginal_wrap_keydata, sizeof(c-&gt;c1=2Eks=2Eoriginal_wrap_keydata));</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+/* Send probe p, under a fresh random request_id: the prob=
e request TLV,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * wr=
apped like any other control channel packet=2E */</span><br><span> static b=
ool</span><br><span> probe_send(struct probe_run *run, struct probe *p)</sp=
an><br><span> {</span><br><span>@@ -184,24 +228,30 @@</span><br><span>     =
    return false; /* see probe_sockets_open() */</span><br><span>     }</sp=
an><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-    str=
uct buffer probe;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    =
buf_set_write(&amp;probe, run-&gt;packet, sizeof(run-&gt;packet));</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    struct buffer payload;</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    buf_set_write(&am=
p;payload, run-&gt;payload, sizeof(run-&gt;payload));</span><br><span>     =
if (!rand_bytes((uint8_t *)&amp;p-&gt;request_id, sizeof(p-&gt;request_id))=
)</span><br><span>     {</span><br><span>         msg(D_LOW, &quot;server-p=
robe: no randomness available for a probe&quot;);</span><br><span>         =
return false;</span><br><span>     }</span><br><span>     run-&gt;req=2Ereq=
uest_id =3D p-&gt;request_id;</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-    if (!buf_write_u8(&amp;probe, (uint8_t)(P_CONTROL_V2 &lt;&lt; P=
_OPCODE_SHIFT))</span><br><span style=3D"color: hsl(0, 100%, 40%);">-      =
  || !session_id_write(&amp;run-&gt;client_sid, &amp;probe) || !probe_reque=
st_write(&amp;probe, &amp;run-&gt;req))</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    if (!probe_request_write(&amp;payload, &amp;run-&gt=
;req))</span><br><span>     {</span><br><span>         msg(D_LOW, &quot;ser=
ver-probe: could not build a probe&quot;);</span><br><span>         return =
false;</span><br><span>     }</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-    ASSERT(BLEN(&amp;probe) =3D=3D (int)PROBE_PACKET_LEN);</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    /* probe points into run=
-&gt;tas and is valid until the next wrap */</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    struct buffer probe =3D tls_wrap_control_v2_st=
andalone(&amp;run-&gt;tas-&gt;tls_wrap, run-&gt;tas,</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+                                         =
                &amp;run-&gt;client_sid, &amp;payload, run-&gt;opcode);</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (BLEN(&amp;probe=
) =3D=3D 0)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+        msg(D_LOW, &qu=
ot;server-probe: could not wrap a probe&quot;);</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+        return false;</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    }</span><br><span> </span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-    if (sendto(sd, (const char *)BPTR(&amp;=
probe), PROBE_PACKET_LEN, 0,</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-               (const struct sockaddr *)&amp;p-&gt;dest, p-&gt;destl=
en)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (openvpn_=
sendto(sd, BPTR(&amp;probe), BLENZ(&amp;probe), 0, (const struct sockaddr *=
)&amp;p-&gt;dest,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
                     p-&gt;destlen)</span><br><span>         &lt; 0)</span>=
<br><span>     {</span><br><span>         msg(D_LOW | M_ERRNO, &quot;server=
-probe: probe send failed&quot;);</span><br><span>@@ -353,8 +403,9 @@</span=
><br><span> {</span><br><span>     struct buffer buf;</span><br><span>     =
buf_set_read(&amp;buf, data, (size_t)len);</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    const struct link_socket_actual sender =3D { =2E=
dest =3D *from };</span><br><span>     struct probe_reply reply;</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-    if (!probe_reply_from_packet=
(&amp;buf, &amp;reply))</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    if (!probe_reply_from_packet(&amp;buf, &amp;run-&gt;tas-&gt;tls_wra=
p, &amp;sender, &amp;reply))</span><br><span>     {</span><br><span>       =
  return;</span><br><span>     }</span><br><span>@@ -509,23 +560,33 @@</spa=
n><br><span>     memcpy(l-&gt;array, reordered, sizeof(*l-&gt;array) * (siz=
e_t)l-&gt;len);</span><br><span> }</span><br><span> </span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-/* Is any probed remote wrapped? The probes=
 are not wrapped yet, and must not</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">- * go out in plaintext where the connection is wrapped=2E */</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-static bool</span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-probe_any_wrapped(const struct co=
nnection_list *l)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/*=
 The probes are wrapped with one key, so all probed remotes need the same=
=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * Returns the f=
irst probed remote, or NULL if they differ or there is none=2E */</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+static const struct connectio=
n_entry *</span><br><span style=3D"color: hsl(120, 100%, 40%);">+probe_wrap=
_entry(const struct connection_list *l)</span><br><span> {</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    const struct connection_entry *f=
irst =3D NULL;</span><br><span>     for (int i =3D 0; i &lt; l-&gt;len; i++=
)</span><br><span>     {</span><br><span>         const struct connection_e=
ntry *ce =3D l-&gt;array[i];</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-        if (probe_eligible(ce) &amp;&amp; (ce-&gt;tls_auth_file || c=
e-&gt;tls_crypt_file || ce-&gt;tls_crypt_v2_file))</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+        if (!probe_eligible(ce))</span><br><=
span>         {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-      =
      msg(M_INFO, &quot;server-probe: %s:%s uses --tls-auth, --tls-crypt or=
 --tls-crypt-v2;&quot;</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-                        &quot; not probing, using configured order&quot;,<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-                ce-&gt=
;remote, ce-&gt;remote_port);</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-            return true;</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+            continue;</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+        }</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+        if (!first)</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+        {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
       first =3D ce;</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+        }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        e=
lse if (!probe_same_wrap(first, ce))</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+        {</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+            msg(M_INFO,</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+                &quot;server-probe: %s:%s has another --tls-auth=
/--tls-crypt key than %s:%s;&quot;</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+                &quot; not probing, using configured order&q=
uot;,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+              =
  ce-&gt;remote, ce-&gt;remote_port, first-&gt;remote, first-&gt;remote_por=
t);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            retu=
rn NULL;</span><br><span>         }</span><br><span>     }</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-    return false;</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    return first;</span><br><span> }</sp=
an><br><span> </span><br><span> /* Resolve ce, and where it binds locally i=
ts local address, and add its probe=2E</span><br><span>@@ -656,7 +717,8 @@<=
/span><br><span>     {</span><br><span>         return;</span><br><span>   =
  }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    if (probe_any_=
wrapped(l))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    cons=
t struct connection_entry *wrap_ce =3D probe_wrap_entry(l);</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    if (!wrap_ce)</span><br><span> =
    {</span><br><span>         l-&gt;probed =3D true;</span><br><span>     =
    return;</span><br><span>@@ -702,6 +764,8 @@</span><br><span>         gc=
_free(&amp;gc);</span><br><span>         return;</span><br><span>     }</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    run=2Etas =3D probe=
_wrap_init(c, wrap_ce, &amp;gc);</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    run=2Eopcode =3D run=2Etas-&gt;tls_wrap=2Etls_crypt_v2_wkc=
 ? P_CONTROL_WKC_V2 : P_CONTROL_V2;</span><br><span> </span><br><span>     =
struct timeval start;</span><br><span>     openvpn_gettimeofday(&amp;start,=
 NULL);</span><br><span>@@ -711,6 +775,7 @@</span><br><span>     probe_wave=
(&amp;run, c-&gt;sig);</span><br><span>     probe_timer_resolution_end(time=
r_raised);</span><br><span>     probe_sockets_close(&amp;run);</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    probe_wrap_free(c, run=2Etas=
);</span><br><span>     if (c-&gt;sig-&gt;signal_received)</span><br><span>=
     {</span><br><span>         gc_free(&amp;gc);</span><br><span>diff --gi=
t a/src/openvpn/socket=2Eh b/src/openvpn/socket=2Eh</span><br><span>index 6=
78af79=2E=2E1909802 100644</span><br><span>--- a/src/openvpn/socket=2Eh</sp=
an><br><span>+++ b/src/openvpn/socket=2Eh</span><br><span>@@ -327,6 +327,14=
 @@</span><br><span>     return send(sockfd, buf, (int)len, flags);</span><=
br><span> }</span><br><span> </span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+static inline ssize_t</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+openvpn_sendto(socket_descriptor_t sockfd, const void *buf, siz=
e_t len, int flags,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
               const struct sockaddr *to, socklen_t tolen)</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    ASSERT(len &lt;=3D INT_MAX);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    return sendto(sockfd, buf, (int)len, =
flags, to, tolen);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span> s=
tatic inline int</span><br><span> openvpn_bind(socket_descriptor_t sockfd, =
const struct sockaddr *addr, size_t addrlen)</span><br><span> {</span><br><=
span>@@ -341,6 +349,8 @@</span><br><span>     select(nfds, readfds, writefd=
s, exceptfds, timeout)</span><br><span> #define openvpn_send(sockfd, buf, l=
en, flags) send(sockfd, buf, len, flags)</span><br><span> #define openvpn_b=
ind(sockfd, addr, addrlen)   bind(sockfd, addr, addrlen)</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+#define openvpn_sendto(sockfd, buf, le=
n, flags, to, tolen) \</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    sendto(sockfd, buf, len, flags, to, tolen)</span><br><span> </span><=
br><span> #endif /* ifdef _WIN32 */</span><br><span> </span><br><span>diff =
--git a/src/openvpn/ssl_pkt=2Ec b/src/openvpn/ssl_pkt=2Ec</span><br><span>i=
ndex 36f03f2=2E=2Eb33a684 100644</span><br><span>--- a/src/openvpn/ssl_pkt=
=2Ec</span><br><span>+++ b/src/openvpn/ssl_pkt=2Ec</span><br><span>@@ -153,=
7 +153,8 @@</span><br><span>         }</span><br><span> </span><br><span>  =
       if ((header &gt;&gt; P_OPCODE_SHIFT) =3D=3D P_CONTROL_HARD_RESET_CLI=
ENT_V3</span><br><span style=3D"color: hsl(0, 100%, 40%);">-            || =
(header &gt;&gt; P_OPCODE_SHIFT) =3D=3D P_CONTROL_WKC_V1)</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+            || (header &gt;&gt; P_OPC=
ODE_SHIFT) =3D=3D P_CONTROL_WKC_V1</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+            || (header &gt;&gt; P_OPCODE_SHIFT) =3D=3D P_CON=
TROL_WKC_V2)</span><br><span>         {</span><br><span>             if (!c=
tx-&gt;tls_crypt_v2_wkc || !buf_copy(&amp;ctx-&gt;work, ctx-&gt;tls_crypt_v=
2_wkc))</span><br><span>             {</span><br><span>@@ -218,7 +219,8 @@<=
/span><br><span>     bool ret =3D false;</span><br><span> </span><br><span>=
     const uint8_t opcode =3D *(BPTR(buf)) &gt;&gt; P_OPCODE_SHIFT;</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-    if ((opcode =3D=3D P_CONT=
ROL_HARD_RESET_CLIENT_V3 || opcode =3D=3D P_CONTROL_WKC_V1)</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    if ((opcode =3D=3D P_CONTROL_HA=
RD_RESET_CLIENT_V3 || opcode =3D=3D P_CONTROL_WKC_V1</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+         || opcode =3D=3D P_CONTROL_WKC_V=
2)</span><br><span>         &amp;&amp; !tls_crypt_v2_extract_client_key(buf=
, ctx, opt))</span><br><span>     {</span><br><span>         msg(D_TLS_ERRO=
RS, &quot;TLS Error: can not extract tls-crypt-v2 client key from %s&quot;,=
</span><br><span>@@ -334,7 +336,7 @@</span><br><span>     /* Allow only the=
 reset packet or the first packet of the actual handshake=2E */</span><br><=
span>     if (op !=3D P_CONTROL_HARD_RESET_CLIENT_V2 &amp;&amp; op !=3D P_C=
ONTROL_HARD_RESET_CLIENT_V3</span><br><span>         &amp;&amp; op !=3D P_C=
ONTROL_V1 &amp;&amp; op !=3D P_CONTROL_WKC_V1 &amp;&amp; op !=3D P_ACK_V1</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-        &amp;&amp; op !=
=3D P_CONTROL_V2)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
      &amp;&amp; op !=3D P_CONTROL_V2 &amp;&amp; op !=3D P_CONTROL_WKC_V2)<=
/span><br><span>     {</span><br><span>         /*</span><br><span>        =
  * This can occur due to bogus data or DoS packets=2E</span><br><span>@@ -=
409,8 +411,9 @@</span><br><span>     {</span><br><span>         return VERD=
ICT_VALID_WKC_V1;</span><br><span>     }</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-    else if (op =3D=3D P_CONTROL_V2)</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    else if (op =3D=3D P_CONTROL_V2 || =
op =3D=3D P_CONTROL_WKC_V2)</span><br><span>     {</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+        /* read_control_auth() has taken the=
 WKc off, so both are alike now */</span><br><span>         return VERDICT_=
VALID_CONTROL_V2;</span><br><span>     }</span><br><span>     else</span><b=
r><span>@@ -468,8 +471,11 @@</span><br><span> </span><br><span> struct buff=
er</span><br><span> tls_wrap_control_v2_standalone(struct tls_wrap_ctx *ctx=
, const struct tls_auth_standalone *tas,</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-                               const struct session_id *=
own_sid, const struct buffer *payload)</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+                               const struct session_id *=
own_sid, const struct buffer *payload,</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+                               int opcode)</span><br><sp=
an> {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    ASSERT(opc=
ode =3D=3D P_CONTROL_V2 || opcode =3D=3D P_CONTROL_WKC_V2);</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+</span><br><span>     /* Copy buffe=
r here to point at the same data but allow tls_wrap_control</span><br><span=
>      * to potentially change buf to point to another buffer without</span=
><br><span>      * modifying the buffer in tas */</span><br><span>@@ -480,7=
 +486,7 @@</span><br><span>      * array and no message id, so the payload =
goes in as it is=2E */</span><br><span>     ASSERT(buf_copy(&amp;buf, paylo=
ad));</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-    uint8_t header =3D (uint8_t)(P_CONTROL_V2 &lt;&lt; P_OPCODE_SHIFT);</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    uint8_t header =
=3D (uint8_t)(opcode &lt;&lt; P_OPCODE_SHIFT);</span><br><span> </span><br>=
<span>     /* Add tls-auth/tls-crypt wrapping, this might replace buf with<=
/span><br><span>      * ctx-&gt;work */</span><br><span>@@ -490,11 +496,14 =
@@</span><br><span> }</span><br><span> </span><br><span> bool</span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-probe_reply_from_packet(struct buff=
er *packet, struct probe_reply *reply)</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+probe_reply_from_packet(struct buffer *packet, const str=
uct tls_wrap_ctx *wrap,</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+                        const struct link_socket_actual *from, struct p=
robe_reply *reply)</span><br><span> {</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-    /* [opcode | key_id] [server session id] [TLVs] */</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* read_control_auth=
() takes a context it may change, so give it a copy,</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+     * as tls_pre_decrypt_lite() does=2E =
It leaves the packet at the TLVs=2E */</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    struct tls_wrap_ctx tmp =3D *wrap;</span><br><span> =
    return BLEN(packet) &gt;=3D 1 + (int)SID_SIZE &amp;&amp; (*BPTR(packet)=
 &gt;&gt; P_OPCODE_SHIFT) =3D=3D P_CONTROL_V2</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-           &amp;&amp; buf_advance(packet, 1 + SID_S=
IZE) &amp;&amp; probe_reply_find(packet, reply);</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+           &amp;&amp; read_control_auth(packet=
, &amp;tmp, from, NULL) &amp;&amp; probe_reply_find(packet, reply);</span><=
br><span> }</span><br><span> </span><br><span> struct session_id</span><br>=
<span>diff --git a/src/openvpn/ssl_pkt=2Eh b/src/openvpn/ssl_pkt=2Eh</span>=
<br><span>index fd99325=2E=2E6c8eca1 100644</span><br><span>--- a/src/openv=
pn/ssl_pkt=2Eh</span><br><span>+++ b/src/openvpn/ssl_pkt=2Eh</span><br><spa=
n>@@ -289,25 +289,31 @@</span><br><span>  * @param tas       standalone aut=
h context, providing the work buffer</span><br><span>  * @param own_sid   t=
he session id to send as ours</span><br><span>  * @param payload   the TLVs=
 to wrap</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * @param o=
pcode    P_CONTROL_V2, or P_CONTROL_WKC_V2 to append the</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+ *                  tls-crypt-v2 clien=
t key of ctx</span><br><span>  * @return          the wrapped packet, ready=
 to send</span><br><span>  */</span><br><span> struct buffer tls_wrap_contr=
ol_v2_standalone(struct tls_wrap_ctx *ctx,</span><br><span>                =
                              const struct tls_auth_standalone *tas,</span>=
<br><span>                                              const struct sessio=
n_id *own_sid,</span><br><span style=3D"color: hsl(0, 100%, 40%);">-       =
                                      const struct buffer *payload);</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+                          =
                   const struct buffer *payload, int opcode);</span><br><sp=
an> </span><br><span> struct probe_reply;</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+struct link_socket_actual;</span><br><span> </span><b=
r><span> /**</span><br><span>  * Read the probe reply from a received datag=
ram: a P_CONTROL_V2 packet holding</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">- * one=2E Which probe it answers, by request_id and source add=
ress and port, is</span><br><span style=3D"color: hsl(0, 100%, 40%);">- * f=
or the caller to check=2E</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+ * one, wrapped like our probes=2E Which probe it answers, by request=
_id and</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * source ad=
dress and port, is for the caller to check=2E</span><br><span>  *</span><br=
><span>  * @param packet   the datagram; consumed as it is read</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+ * @param wrap     the wrapping=
 the probes were sent with; not modified</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+ * @param from     the sender, for log messages</span>=
<br><span>  * @param reply    filled with the probe reply on success</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">- * @return true if the datag=
ram is a well-formed probe reply</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+ * @return true if the datagram unwraps to a well-formed probe=
 reply</span><br><span>  */</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-bool probe_reply_from_packet(struct buffer *packet, struct probe_repl=
y *reply);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+bool prob=
e_reply_from_packet(struct buffer *packet, const struct tls_wrap_ctx *wrap,=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+                   =
          const struct link_socket_actual *from, struct probe_reply *reply)=
;</span><br><span> </span><br><span> </span><br><span> /**</span><br><span>=
diff --git a/tests/unit_tests/openvpn/test_pkt=2Ec b/tests/unit_tests/openv=
pn/test_pkt=2Ec</span><br><span>index 23f28b2=2E=2Efd9a791 100644</span><br=
><span>--- a/tests/unit_tests/openvpn/test_pkt=2Ec</span><br><span>+++ b/te=
sts/unit_tests/openvpn/test_pkt=2Ec</span><br><span>@@ -807,8 +807,8 @@</sp=
an><br><span> </span><br><span>     /* Client side: opcode, session id and =
the wrapping around the bare TLVs,</span><br><span>      * with none of the=
 reliability layer&#39;s fields=2E */</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-    struct buffer buf =3D</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-        tls_wrap_control_v2_standalone(&amp;tas_client-=
&gt;tls_wrap, tas_client, &amp;sid, &amp;payload);</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    struct buffer buf =3D tls_wrap_control_v=
2_standalone(&amp;tas_client-&gt;tls_wrap, tas_client, &amp;sid,</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+                              =
                         &amp;payload, P_CONTROL_V2);</span><br><span>     =
assert_int_equal((BPTR(&amp;buf))[0] &gt;&gt; P_OPCODE_SHIFT, P_CONTROL_V2)=
;</span><br><span> </span><br><span>     /* Server side: the stateless path=
 must take the opcode, verify the</span><br><span>@@ -844,9 +844,137 @@</sp=
an><br><span>         free_buf(&amp;copy);</span><br><span>     }</span><br=
><span> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* The =
reply, wrapped as send_probe_reply() does, is read by the client</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+     * through its own side of=
 the wrapping=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    struct tls_wrap_ctx server_wrap =3D tas_server-&gt;tls_wrap;</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    reset_packet_id_send(&amp;=
server_wrap=2Eopt=2Epacket_id=2Esend);</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    const struct probe_reply reply =3D { =2Erequest_id =
=3D req=2Erequest_id, =2Epriority =3D 7 };</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    buf_reset_len(&amp;payload);</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    assert_true(probe_reply_write(&amp;=
payload, &amp;reply));</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    buf =3D tls_wrap_control_v2_standalone(&amp;server_wrap, tas_server,=
 &amp;sid, &amp;payload, P_CONTROL_V2);</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    struct probe_reply got_reply =3D { 0 };</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    assert_true(probe_reply_fro=
m_packet(&amp;buf, &amp;tas_client-&gt;tls_wrap, NULL, &amp;got_reply));</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_true(got_re=
ply=2Erequest_id =3D=3D reply=2Erequest_id);</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    assert_int_equal(got_reply=2Epriority, 7);</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    /* and an altered reply is not taken =
*/</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (tas_serve=
r-&gt;tls_wrap=2Emode !=3D TLS_WRAP_NONE)</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+        buf =3D tls_wrap_control_v2_standalone(&amp;server_wrap, ta=
s_server, &amp;sid, &amp;payload,</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+                                             P_CONTROL_V2);</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+        (BPTR(&amp;bu=
f))[BLEN(&amp;buf) - 1] ^=3D 0xff;</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+        assert_false(probe_reply_from_packet(&amp;buf, &amp;=
tas_client-&gt;tls_wrap, NULL, &amp;got_reply));</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+</span><br><span>     free_buf(&amp;payload);</span><br><spa=
n> }</span><br><span> </span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+/* A tls-crypt-v2 key pair: the client key is wrapped with the server ke=
y */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static const ch=
ar tls_crypt_v2_server_key[] =3D</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    &quot;-----BEGIN OpenVPN tls-crypt-v2 server key-----\n&qu=
ot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    &quot;7LVw2u=
hDG1Aa/Yioax0M+23C2g2Pxd0X8oC/PUFkMvj0CTXsYqfdRVjGGhFSE2hB\n&quot;</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    &quot;5MF8mUHepOGiP7EL3O=
5qbDH0NqFqBbruIpg6K6ihI78jYT+IE9sVQ39+Up92x9fm\n&quot;</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    &quot;zW8+SP2h5N25TCw8lJvw1ILlcfvREh=
tIpqDaYzib1k0=3D\n&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    &quot;-----END OpenVPN tls-crypt-v2 server key-----\n&quot;;</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+static const char tls_crypt_v2_client_key[] =
=3D</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    &quot;-----B=
EGIN OpenVPN tls-crypt-v2 client key-----\n&quot;</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    &quot;ySQZUrhTuChXyVuXV9FELQ5c5zprMOXeydG=
vUiB07eRxPWuGZxHLTP6tDEkBtPRQ\n&quot;</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    &quot;3DP4ky7AjPGUiUTkfOxMiNI/VFOW8dZHiYYmJenfccthunY=
2VrgM6Yh0dt/0awg+\n&quot;</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    &quot;b+Q8dqLozlViK3+5i0rz2iMkSjLPAY8knhvdKEK+2XDZTP4xv+qHqR823+U=
FJxnD\n&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    &q=
uot;IoVNxdTS8N/ao7qvCrmVI1aIitowTC8f6uongW/zoD5kC7P3NX6LnXcct2hYqvjz\n&quot=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    &quot;u9yqZWZK=
S3JRGpNLfkHydOpwYmrpL5ypjxPJn7hTATegK2Rrnn/T+TGFv1wUyP2U\n&quot;</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    &quot;5bhDvh1JBkyY/f9gTuMM=
4GKg9C6X1P1Ppvm4LH2JxxVZyaHpe4H741ToR8bsW3gE\n&quot;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    &quot;Pzv5NSbWd6RiCB+Ys+BkxnwJUOaIG/m=
gqE8NBHPFUNk6yQ0x9l4kCpokzGUw4LcI\n&quot;</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    &quot;i2+6lDaT8kaYVZ1PhDzU5TJueGfcxIhiY8wVytWkntT=
qzbOMe3YwP3OXWM8tObcS\n&quot;</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    &quot;FA9x5foYlPO3F1TsDCd08C1Ve3+Hj9xcsqMs1UlH9gVljATZ2VAJ4u+=
NPnOjH2Nf\n&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  &quot;UiGq60MuXNdlRzBLfe/xluM8CjD69tPvwbvKOV+w4mIPvqRV6H4Pc2NhRqsI+8Ss\n&=
quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    &quot;opre=
odq58+Lkp6chIDKat7rJEY+xdG7exAIjXX5GHGPO3QZhnwXvhJLCu3EH8x4j\n&quot;</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    &quot;R8v0hKKtxOWJO0/w=
ZPxB07TOqTTkte19wQEr\n&quot;</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    &quot;-----END OpenVPN tls-crypt-v2 client key-----\n&quot;;</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+/* A tls-crypt-v2 client probes with P_C=
ONTROL_WKC_V2=2E The server gets the</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+ * client key from the WKc, takes the probe and answers it=
 with that key,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * w=
hich the client can read=2E A probe with a damaged WKc is dropped=2E */</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+static void</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+test_control_wkc_v2_roundtrip(v=
oid **ut_state)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct frame frame=
 =3D { =2Ebuf =3D { =2Eheadroom =3D 200, =2Epayload_size =3D 1400 }, 0 };</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct link_socke=
t_actual from =3D { 0 };</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    struct session_id sid =3D { { 1, 2, 3, 4, 5, 6, 7, 8 } };</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    now =3D 0x22446688;</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    /* the client, as probe_wrap_init() s=
ets it up */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    str=
uct tls_auth_standalone tas_client =3D { =2Eframe =3D frame };</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    struct buffer wkc =3D { 0 };=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    tas_client=2Etl=
s_wrap=2Emode =3D TLS_WRAP_CRYPT;</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    tas_client=2Etls_wrap=2Eopt=2Eflags |=3D (CO_IGNORE_PACKE=
T_ID | CO_PACKET_ID_LONG_FORM);</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    tls_crypt_v2_init_client_key(&amp;tas_client=2Etls_wrap=2Eo=
pt=2Ekey_ctx_bi,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
                              &amp;tas_client=2Etls_wrap=2Eoriginal_wrap_ke=
ydata, &amp;wkc,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
                              tls_crypt_v2_client_key, true);</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    tas_client=2Etls_wrap=2Etls_c=
rypt_v2_wkc =3D &amp;wkc;</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    tas_client=2Etls_wrap=2Ework =3D alloc_buf(1600);</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    tas_client=2Eworkbuf =3D alloc_=
buf(1600);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    packe=
t_id_init(&amp;tas_client=2Etls_wrap=2Eopt=2Epacket_id, 5, 5, &quot;UNITTES=
T&quot;, 0);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    /* the server: no wrap=
ping of its own, only the server key */</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    struct tls_auth_standalone tas_server =3D { =2Efram=
e =3D frame };</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    t=
as_server=2Etls_wrap=2Eopt=2Eflags |=3D CO_IGNORE_PACKET_ID;</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    tls_crypt_v2_init_server_key(&=
amp;tas_server=2Etls_wrap=2Etls_crypt_v2_server_key, true,</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+                                 tls=
_crypt_v2_server_key, true);</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    tas_server=2Etls_wrap=2Ework =3D alloc_buf(1600);</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    tas_server=2Eworkbuf =3D all=
oc_buf(1600);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    pa=
cket_id_init(&amp;tas_server=2Etls_wrap=2Eopt=2Epacket_id, 5, 5, &quot;UNIT=
TEST&quot;, 0);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    const struct probe_=
request req =3D { =2Erequest_id =3D 0x1122334455667788ULL,</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+                                    =
   =2Etimestamp =3D 0x22446688 };</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    struct buffer payload =3D alloc_buf(64);</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    assert_true(probe_request_write(=
&amp;payload, &amp;req));</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    struct buffer buf =3D tls_wrap_control_v2_standalone(&amp;tas_cli=
ent=2Etls_wrap, &amp;tas_client, &amp;sid,</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+                                                    =
   &amp;payload, P_CONTROL_WKC_V2);</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    assert_int_equal((BPTR(&amp;buf))[0] &gt;&gt; P_OPCODE_=
SHIFT, P_CONTROL_WKC_V2);</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct tl=
s_pre_decrypt_state state =3D { 0 };</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    assert_int_equal(tls_pre_decrypt_lite(&amp;tas_server,=
 &amp;state, &amp;from, &amp;buf),</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+                     VERDICT_VALID_CONTROL_V2);</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    assert_true(state=2Etls_wrap=
_tmp=2Ecleanup_key_ctx);</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    struct probe_request got =3D { 0 };</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    assert_int_equal(probe_request_check(&amp;stat=
e=2Enewbuf, req=2Etimestamp, 30, &amp;got), PROBE_OK);</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    assert_true(got=2Erequest_id =3D=3D =
req=2Erequest_id);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* the reply, as=
 send_probe_reply() wraps it */</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    reset_packet_id_send(&amp;state=2Etls_wrap_tmp=2Eopt=2Epack=
et_id=2Esend);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    s=
tate=2Etls_wrap_tmp=2Eopt=2Epacket_id=2Erec=2Einitialized =3D true;</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    const struct probe_repl=
y reply =3D { =2Erequest_id =3D req=2Erequest_id, =2Epriority =3D 7 };</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    buf_reset_len(&amp;p=
ayload);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_=
true(probe_reply_write(&amp;payload, &amp;reply));</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    buf =3D tls_wrap_control_v2_standalone(&=
amp;state=2Etls_wrap_tmp, &amp;tas_server, &amp;sid, &amp;payload,</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+                            =
             P_CONTROL_V2);</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    struct probe_reply got_reply =3D { 0 };</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    assert_true(probe_reply_from_packet(&=
amp;buf, &amp;tas_client=2Etls_wrap, NULL, &amp;got_reply));</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    assert_true(got_reply=2Ereques=
t_id =3D=3D reply=2Erequest_id);</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    assert_int_equal(got_reply=2Epriority, 7);</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    free_tls_pre_decrypt_state(&amp=
;state);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    /* a damaged WKc */</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    buf_reset_len(&amp;pay=
load);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_tr=
ue(probe_request_write(&amp;payload, &amp;req));</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    buf =3D tls_wrap_control_v2_standalone(&am=
p;tas_client=2Etls_wrap, &amp;tas_client, &amp;sid, &amp;payload,</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+                             =
            P_CONTROL_WKC_V2);</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    (BPTR(&amp;buf))[BLEN(&amp;buf) - BLEN(&amp;wkc) / 2] ^=3D 0=
xff;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    CLEAR(state=
);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_eq=
ual(tls_pre_decrypt_lite(&amp;tas_server, &amp;state, &amp;from, &amp;buf),=
 VERDICT_INVALID);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   free_tls_pre_decrypt_state(&amp;state);</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    free_buf(&amp;payload);</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    free_buf(&amp;wkc);</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    free_key_ctx(&amp;tas_server=2Etls_wrap=2Etls_crypt_v2_=
server_key);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    pac=
ket_id_free(&amp;tas_client=2Etls_wrap=2Eopt=2Epacket_id);</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    packet_id_free(&amp;tas_server=
=2Etls_wrap=2Eopt=2Epacket_id);</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    free_tas(&amp;tas_client);</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    free_tas(&amp;tas_server);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+</span><br><span> static void</span><br><span> test_control=
_v2_standalone_plain(void **ut_state)</span><br><span> {</span><br><span>@@=
 -889,11 +1017,14 @@</span><br><span>     tas_server=2Eframe =3D frame;</sp=
an><br><span>     tas_client=2Eframe =3D frame;</span><br><span>     packet=
_id_init(&amp;tas_client=2Etls_wrap=2Eopt=2Epacket_id, 5, 5, &quot;UNITTEST=
&quot;, 0);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* f=
or wrapping the reply, as tls_auth_standalone_init() sets up */</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    packet_id_init(&amp;tas_ser=
ver=2Etls_wrap=2Eopt=2Epacket_id, 5, 5, &quot;UNITTEST&quot;, 0);</span><br=
><span> </span><br><span>     now =3D 0x22446688;</span><br><span>     cont=
rol_v2_standalone_roundtrip(&amp;tas_client, &amp;tas_server);</span><br><s=
pan> </span><br><span>     packet_id_free(&amp;tas_client=2Etls_wrap=2Eopt=
=2Epacket_id);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    p=
acket_id_free(&amp;tas_server=2Etls_wrap=2Eopt=2Epacket_id);</span><br><spa=
n>     free_tas(&amp;tas_client);</span><br><span>     free_tas(&amp;tas_se=
rver);</span><br><span> }</span><br><span>@@ -1019,9 +1150,10 @@</span><br>=
<span> {</span><br><span>     struct gc_arena gc =3D gc_new();</span><br><s=
pan>     struct probe_reply out =3D { 0 };</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    const struct tls_wrap_ctx wrap =3D { =2Emode =3D=
 TLS_WRAP_NONE };</span><br><span> </span><br><span>     struct buffer buf =
=3D reply_packet(P_CONTROL_V2, 1003, &amp;gc);</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-    assert_true(probe_reply_from_packet(&amp;buf, =
&amp;out));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    asse=
rt_true(probe_reply_from_packet(&amp;buf, &amp;wrap, NULL, &amp;out));</spa=
n><br><span>     assert_true(out=2Erequest_id =3D=3D 1003);</span><br><span=
>     assert_int_equal(out=2Epriority, 3);</span><br><span> </span><br><spa=
n>@@ -1034,13 +1166,14 @@</span><br><span> {</span><br><span>     struct gc=
_arena gc =3D gc_new();</span><br><span>     struct probe_reply out =3D { 0=
 };</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    const struct=
 tls_wrap_ctx wrap =3D { =2Emode =3D TLS_WRAP_NONE };</span><br><span> </sp=
an><br><span>     struct buffer buf =3D reply_packet(P_CONTROL_V1, 1000, &a=
mp;gc);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    assert_fal=
se(probe_reply_from_packet(&amp;buf, &amp;out));</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    assert_false(probe_reply_from_packet(&amp;=
buf, &amp;wrap, NULL, &amp;out));</span><br><span> </span><br><span>     bu=
f =3D reply_packet(P_CONTROL_V2, 1000, &amp;gc);</span><br><span>     buf=
=2Elen =3D (int)SID_SIZE; /* opcode and all but one session id byte */</spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">-    assert_false(probe_rep=
ly_from_packet(&amp;buf, &amp;out));</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    assert_false(probe_reply_from_packet(&amp;buf, &amp;wr=
ap, NULL, &amp;out));</span><br><span> </span><br><span>     gc_free(&amp;g=
c);</span><br><span> }</span><br><span>@@ -1101,6 +1234,7 @@</span><br><spa=
n>         cmocka_unit_test(test_control_v2_standalone_tls_auth),</span><br=
><span>         cmocka_unit_test(test_control_v2_standalone_tls_crypt),</sp=
an><br><span>         cmocka_unit_test(test_write_control_auth_out_buf),</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+        cmocka_unit_te=
st(test_control_wkc_v2_roundtrip),</span><br><span>         cmocka_unit_tes=
t(test_probe_reply_from_packet),</span><br><span>         cmocka_unit_test(=
test_probe_reply_from_packet_rejects),</span><br><span>         cmocka_unit=
_test(test_extract_control_message),</span><br></pre><p>To view, visit <a h=
ref=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1750?usp=3Demail">change =
1750</a>=2E To unsubscribe, or for help writing mail filters, visit <a href=
=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p=
><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscop=
e itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link ite=
mprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1750?usp=
=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<=
div style=3D"display:none"> Gerrit-MessageType: newpatchset </div>
<div sty=
le=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:n=
one"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Chan=
ge-Id: I1f9d7b5a5ec19bf77c0c212795f583c5ba4c03ac </div>
<div style=3D"displ=
ay:none"> Gerrit-Change-Number: 1750 </div>
<div style=3D"display:none"> Ge=
rrit-PatchSet: 32 </div>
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
=3D"display:none"> Gerrit-Attention: Lev Stipakov &lt;lstipakov@gmail=2Ecom=
&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt=
;arne-openvpn@rfc2549=2Eorg&gt; </div>

</body></html>
--Aa1tGRBXf9c=--


--===============4536858017225782411==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============4536858017225782411==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============4536858017225782411==--

