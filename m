Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AEF5606A31D
	for <openvpn-devel@archiver.kernel.org>; Wed, 16 Dec 2026 16:54:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Xarlxrpr;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=f69/6/gG;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=QEC1dAwY;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=T/ZmR+zx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ASx1mW3cqHvkFtmrtIeFMVZE/JR+p2CLD0NyTm6Gxic=; b=XarlxrprVzao7vyyC1Zj2z+PjC
	5DNvSIG1Guh3pLV3On/8oI1CRVVdqkcDV8mxzS4x4AY68UyTwfzXwmQUdo/8OFA+7PDrrncT/KwfH
	F1vgCbuxZX6g5hOvvH4ENvrk7284UV66GnR9eVcRshOCxxR+UOowP1Uvj4ALoUnouFR8=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xdsGm-000000004V0-0QIk;
	Wed, 16 Dec 2026 16:54:24 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xdsGk-000000004Us-1TWt
 for openvpn-devel@lists.sourceforge.net;
 Wed, 16 Dec 2026 16:54:22 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=zI1poUd+HeUb5Dqk0SHAzqVPSNigQ6/Gf8VRtq/GFYg=; b=f69/6/gGVKSaJQwSY1KWKpjDmm
 aEMMuKY/GQy6aEvVci1KfRDlQdDKXIcMp5c86roM+pJGH7RnnFZly/1n7NEPFgFWyGcLlAY8bCfvb
 ctA6cZR7or5yzUj2DEzMXo7wpjTzzgshXOPW72uovnxdAd6jlKXORoIBbjvxUJrJR/Vs=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=zI1poUd+HeUb5Dqk0SHAzqVPSNigQ6/Gf8VRtq/GFYg=; b=QEC1dAwYcfPkwbHk6AiDQwVe4n
 kiASm7hweJr58isqJx1hnn+NQl72vnQeCQOF7jE7rnBppskBiCU4d+6Mdu0SVtXjvHhNswE+v7VKH
 3LvceptORg4XkPEEmuKyBs8+4WL1pKQ9wW75aEEWFza6qyJBQixKpAmcCKP2xM+dzQL8=;
Received: from mail-wr1-f54.google.com ([209.85.221.54])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xdsGg-0000000057n-1hu5 for openvpn-devel@lists.sourceforge.net;
 Wed, 16 Dec 2026 16:54:22 +0000
Received: by mail-wr1-f54.google.com with SMTP id
 ffacd0b85a97d-4cf418d85bbso1384409f8f.2
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 16 Dec 2026 08:54:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797440052; x=1798044852; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=zI1poUd+HeUb5Dqk0SHAzqVPSNigQ6/Gf8VRtq/GFYg=;
 b=T/ZmR+zx1JzsuN81Us9Zc+wtCUTjFUl5Nswr8zGtXAXnNfv2fce5Q6z2//NBfTa5OA
 vjxp35+3wMziCdV4r4ybu3qahH6fuK+Wo3Kr9ZcTiLnjQKugo976+tnohn/odgsQ3P9d
 UKRvR5Ru9B3FHCeJH+01C5Uv2TipDTOxPr0dpQ/mrHuccgqRg2pqWgUVuOWNcBwa7UBr
 J6KIp2fsGTkKB6UIsOg+BoAzvO1ZJ3s4Aelpy+UTAAHCkVO6MJvZPH8OWgFzWPGCZjin
 Th+/0JyAMIBanWT+nLaT0uEyC4simY5mPhMjXe2EOtWOHuH4p93qLB95/zmXs2kV55iw
 ANCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797440052; x=1798044852;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=zI1poUd+HeUb5Dqk0SHAzqVPSNigQ6/Gf8VRtq/GFYg=;
 b=l8jdxIHlrxG1ZeFsEolyIhbUdrg45RKEMl9A0WLNy34KUFD0oerTtSz6VIOKaDSSpn
 kQSzgxii3P17p+0i8E4xisLPcUsPxCRkYDPT3ovNi419mR2iuufpXiQpCEzlbUWUpewR
 Ma5u8tlzFNvcqYbumW7UJdsAmU37CAQzxQdbWiLIxNoz+lMiZsGw/9Ky6n8FgR8YTq4c
 hb9Z/Gm6jRUelcS5b4L4Vsl++x3gm4FKqpzcXQHHt6FBdnyd97XpsjnDlMVohhIIQ1kj
 iXrEdHL/MIzhsO2IY80lSGr1pqi9TdTsqyYq2bWd6tP3SZs9rv5vF3wNyg5uvkM+NSVM
 0J/w==
X-Gm-Message-State: AB4q+uGwB+qzx4GWOQW7e8/mATaApK7VgnGmMuLDIwyq3I93CP835VJc
 UW6paS67CLTokINLupq2uBijOyasWD++bGRu1uMKBaHz/nmmPa3Kepon05ThWklxObhyP5NejQt
 1vF1SBajihsyDssq8B8SapZ3A3gWdKYdyq3pnzh2VfF2Iksgl7L+ETzU7XcldQzYsQhc3
X-Gm-Gg: AZFdTZc4M72C8vW2A5aOHl0SLQZbP6ck6l07XZ+rHZvdnG1buOaHyTFHKfE2eq5O9RL
 HThoI4mktdz0YC2CnWLksilcWzBTrku12ysEy7xx1H73h39+YoSonV1wgYDMEI06nJu/r0qrklo
 TrnD48ckdZRMwC5aZ03oiLa3o7xSEoDrKQ5rNzqHjsddwCgBd7iGrivA4onKP52vbTTIb3uP0Ih
 M45NrUkOAavz8Img9FfnGpXKZkDhV/96cFWuhm+wzMRHgFUgpmYWG3gPXUz+ayACBIa/M2snyXg
 /CgskRmQerglHlZRp+mWXBE+qufgtMwa+PXW3QJszS0uWIvcEtLCUiJsIoE8UIsO5AVOll/dqEn
 y3VSdhY3a5lYb6XoseeqM/dmgpwn/GNk9srf93g1QDamVuwM1EWkab22/xxstEm/qL17DOioBgM
 cPF48ngWZUcyDKGFLb32G8Yi6RqFkj4rnUPYELI2dwoshX8Av5ao5SES7XiPrUkjWAgCrN5isxN
 VL+1qiamiaZ0AU7EG6rxSzK2bjuSVNt2y4iQTbTred5kqEMuGfOJg7PRyRteeNr0w7lmcO7wed7
 a4lmBJphz2v7JB4XNYBLkJJqSPR2B6B3wzLNei6c3Gw/r0XylIEUrNzuwFpyPdn7JGmBj0rQv+k
 7AhjU+JolKBFy02uGJPzCUYcid+pgAlWQ0+h7VP89lPX2O4+ys16CCnZFRDUpmAh+5S7C1Fg/W1
 sze4HOpT88P3ob1Z/n2iHkVqcygDxCT2eYWvp0IQ==
X-Received: by 2002:a5d:588b:0:b0:4c8:802e:4300 with SMTP id
 ffacd0b85a97d-4ea5c41f2bbmr6937770f8f.33.1797440050328; 
 Wed, 16 Dec 2026 08:54:10 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5be5c573sm6889191f8f.22.2026.12.16.08.54.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 08:54:09 -0800 (PST)
X-Google-Original-From: "Lev Stipakov (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 16 Dec 2026 16:54:08 +0000
To: Ralf Lici <ralf@mandelbit.com>,
	Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 31
X-Gerrit-Change-Id: I1f9d7b5a5ec19bf77c0c212795f583c5ba4c03ac
X-Gerrit-Change-Number: 1750
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/1750?usp=email>
X-Gerrit-Commit: 41820cf78abc58c026af3b41e449ecb7573ac87b
In-Reply-To: <gerrit.1782719911000.I1f9d7b5a5ec19bf77c0c212795f583c5ba4c03ac@gerrit.openvpn.net>
References: <gerrit.1782719911000.I1f9d7b5a5ec19bf77c0c212795f583c5ba4c03ac@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzgyNzE5OTExMDAwLkkxZjlkN2I1YTVlYzE5YmY3N2MwYzIxMjc5NWY1ODNjNWJhNGMwM2FjQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <47900be05c4b5bdd01d71d75e64f2cee21a65c72-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xdsGg-0000000057n-1hu5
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
Content-Type: multipart/mixed; boundary="===============5042870023842000670=="
X-Spam-Status: No, score=-14.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,
	SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============5042870023842000670==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="Xw4XSs1itfs="; charset=UTF-8

--Xw4XSs1itfs=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Lev Stipakov, Ralf Lici=
=2E

Hello Arne Schwabe, Ralf Lici, 

I'd like you to reexamine a change=2E=
 Please visit

    https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1750?usp=3Dem=
ail

to look at the new patch set (#31)=2E


Change subject: probe: Wrap th=
e probes with tls-auth/tls-crypt/tls-crypt-v2
=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

probe: Wrap the probes with tls-auth/tls=
-crypt/tls-crypt-v2

--server-probe sent its probes in plaintext, so only a=
 server without
control channel wrapping could answer them=2E

The client n=
ow loads the control channel key of the first probed remote
and wraps every=
 probe with it, as the connection would, through
tls_wrap_control_v2_standa=
lone()=2E probe_reply_from_packet() unwraps the
reply with read_control_aut=
h()=2E If the probed remotes do not all use the
same key, nothing is probed=
 and the configured order is kept=2E The key is
freed after probing and the=
 connection loads it again, so its log lines
appear twice=2E Only a TLS cli=
ent probes=2E

With tls-crypt-v2 the server learns the client key only from=
 the WKc,
so the probe goes out as P_CONTROL_WKC_V2 with the WKc appended=
=2E A
server now answers P_CONTROL_WKC_V2 statelessly, under the same rate
=
limits as P_CONTROL_V2, unwrapping it like P_CONTROL_WKC_V1, and replies
wi=
th a plain P_CONTROL_V2=2E As with the stateless handling of the initial
re=
set, --tls-crypt-v2-verify and --tls-crypt-v2-max-age are not applied
to a =
probe: any holder of a client key the server can unwrap gets a
reply=2E

op=
envpn_sendto() is added next to openvpn_send(), for the length
argument tha=
t is an int on Windows=2E

Change-Id: I1f9d7b5a5ec19bf77c0c212795f583c5ba4c=
03ac
Signed-off-by: Lev Stipakov <lev@openvpn=2Enet>
---
M doc/man-sections=
/client-options=2Erst
M src/openvpn/mudp=2Ec
M src/openvpn/probe=2Ec
M src/=
openvpn/probe=2Eh
M src/openvpn/probe_client=2Ec
M src/openvpn/socket=2Eh
M=
 src/openvpn/ssl_pkt=2Ec
M src/openvpn/ssl_pkt=2Eh
M tests/unit_tests/openv=
pn/test_pkt=2Ec
M tests/unit_tests/openvpn/test_probe=2Ec
10 files changed,=
 289 insertions(+), 44 deletions(-)


  git pull ssh://gerrit=2Eopenvpn=2En=
et:29418/openvpn refs/changes/50/1750/31

diff --git a/doc/man-sections/cli=
ent-options=2Erst b/doc/man-sections/client-options=2Erst
index 0a3fc4c=2E=
=2E1c3c201 100644
--- a/doc/man-sections/client-options=2Erst
+++ b/doc/man=
-sections/client-options=2Erst
@@ -617,9 +617,10 @@
   remotes, including T=
CP ones and those behind a SOCKS proxy, follow in
   their configured order=
=2E
 
-  The probe is currently sent without control-channel wrapping, so i=
t only
-  works against a server configured without ``--tls-auth``,
-  ``--=
tls-crypt`` or ``--tls-crypt-v2``=2E If the connection to a remote
+  The p=
robe is wrapped like the connection's control channel
+  (``--tls-auth``, `=
`--tls-crypt`` or ``--tls-crypt-v2``), so all probed
+  remotes must use th=
e same key; otherwise no remote is probed and the
+  configured order is ke=
pt=2E If the connection to a remote
   binds locally (``--local``, ``--lpor=
t``, ``--bind``, or the default
   without ``--client``, ``--pull`` or ``--=
nobind``), its probe is sent from
   the same address and port=2E
diff --gi=
t a/src/openvpn/mudp=2Ec b/src/openvpn/mudp=2Ec
index 783daf0=2E=2E3f268ab =
100644
--- a/src/openvpn/mudp=2Ec
+++ b/src/openvpn/mudp=2Ec
@@ -111,8 +111=
,10 @@
     reset_packet_id_send(&state->tls_wrap_tmp=2Eopt=2Epacket_id=2Es=
end);
     state->tls_wrap_tmp=2Eopt=2Epacket_id=2Erec=2Einitialized =3D tr=
ue;
 
-    struct buffer buf =3D
-        tls_wrap_control_v2_standalone(&s=
tate->tls_wrap_tmp, tas, own_sid, &payload);
+    /* A P_CONTROL_WKC_V2 pro=
be is answered with P_CONTROL_V2 too: the reply
+     * needs no WKc */
+  =
  struct buffer buf =3D tls_wrap_control_v2_standalone(&state->tls_wrap_tmp=
, tas, own_sid,
+                                                       &pa=
yload, P_CONTROL_V2);
     send_standalone_reply(m, &buf, "Server Probe", "=
Probe request from client, sending probe reply",
                          =
 sock);
 
diff --git a/src/openvpn/probe=2Ec b/src/openvpn/probe=2Ec
index =
71eeadb=2E=2Ea1a3e3d 100644
--- a/src/openvpn/probe=2Ec
+++ b/src/openvpn/p=
robe=2Ec
@@ -157,11 +157,14 @@
 }
 
 bool
-probe_reply_from_packet(struct b=
uffer *packet, struct probe_reply *reply)
+probe_reply_from_packet(struct b=
uffer *packet, const struct tls_wrap_ctx *wrap,
+                        co=
nst struct link_socket_actual *from, struct probe_reply *reply)
 {
-    /* =
[opcode | key_id] [server session id] [TLVs] */
+    /* read_control_auth()=
 takes a context it may change, so give it a copy,
+     * as tls_pre_decry=
pt_lite() does=2E It leaves the packet at the TLVs=2E */
+    struct tls_wr=
ap_ctx tmp =3D *wrap;
     return BLEN(packet) >=3D 1 + (int)SID_SIZE && (*=
BPTR(packet) >> P_OPCODE_SHIFT) =3D=3D P_CONTROL_V2
-           && buf_adva=
nce(packet, 1 + SID_SIZE) && probe_reply_find(packet, reply);
+           &=
& read_control_auth(packet, &tmp, from, NULL) && probe_reply_find(packet, r=
eply);
 }
 
 bool
diff --git a/src/openvpn/probe=2Eh b/src/openvpn/probe=2E=
h
index cce6964=2E=2E834999a 100644
--- a/src/openvpn/probe=2Eh
+++ b/src/o=
penvpn/probe=2Eh
@@ -41,6 +41,9 @@
 #include "buffer=2Eh"
 #include "contro=
l_msg=2Eh"
 
+struct link_socket_actual;
+struct tls_wrap_ctx;
+
 /** probe=
 request flags=2E The client is only probing: it does not want to
  * conti=
nue into a handshake, and the server may forget it right away=2E */
 #defin=
e PROBE_REQUEST_FLAG_PROBE_ONLY 0x00000001
@@ -168,14 +171,17 @@
 
 /**
  *=
 Read the probe reply from a received datagram: a P_CONTROL_V2 packet holdi=
ng
- * one=2E Which probe it answers, by request_id and source address, is =
for the
- * caller to check=2E
+ * one, wrapped like our probes=2E Which pr=
obe it answers, by request_id and
+ * source address, is for the caller to =
check=2E
  *
  * @param packet   the datagram; consumed as it is read
+ * @=
param wrap     the wrapping the probes were sent with; not modified
+ * @pa=
ram from     the sender, for log messages
  * @param reply    filled with t=
he probe reply on success
- * @return true if the datagram is a well-formed=
 probe reply
+ * @return true if the datagram unwraps to a well-formed prob=
e reply
  */
-bool probe_reply_from_packet(struct buffer *packet, struct pr=
obe_reply *reply);
+bool probe_reply_from_packet(struct buffer *packet, con=
st struct tls_wrap_ctx *wrap,
+                             const struct li=
nk_socket_actual *from, struct probe_reply *reply);
 
 /**
  * Is the times=
tamp of a probe request close enough to our own clock?
diff --git a/src/ope=
nvpn/probe_client=2Ec b/src/openvpn/probe_client=2Ec
index e9b3980=2E=2Ebd5=
3781 100644
--- a/src/openvpn/probe_client=2Ec
+++ b/src/openvpn/probe_clie=
nt=2Ec
@@ -33,6 +33,8 @@
 #include "probe_client=2Eh"
 #include "openvpn=2E=
h"
 #include "probe=2Eh"
+#include "init=2Eh"
+#include "ssl=2Eh"
 #include=
 "ssl_pkt=2Eh"
 #include "session_id=2Eh"
 #include "socket=2Eh"
@@ -63,9 +=
65,6 @@
  * their configured order behind the ones that answered=2E */
 #de=
fine PROBE_WAVE_MAX 32
 
-/* [opcode | key_id] [client session id] [probe r=
equest TLV] */
-#define PROBE_PACKET_LEN (1 + SID_SIZE + CTRL_MSG_TLV_HEADE=
R_LEN + PROBE_REQUEST_LEN)
-
 /* Where the client probes one connection ent=
ry=2E */
 struct probe_target
 {
@@ -94,9 +93,11 @@
 {
     struct probe_so=
cket *socks;
     int n_socks;
+    struct tls_auth_standalone *tas; /* the=
 control channel wrapping */
+    int opcode;                      /* P_CON=
TROL_WKC_V2 with tls-crypt-v2 */
     struct session_id client_sid;
     st=
ruct probe_request req;
-    uint8_t packet[PROBE_PACKET_LEN];
+    uint8_t=
 payload[CTRL_MSG_TLV_HEADER_LEN + PROBE_REQUEST_LEN];
     struct timeval =
last_send;   /* when the most recent probe went out */
     struct timeval =
first_reply; /* arrival of the first reply */
     bool got_reply;         =
    /* first_reply is set */
@@ -159,11 +160,58 @@
            && !(ce->fla=
gs & CE_DISABLED);
 }
 
-/* Send t its probe, under a fresh random request_=
id=2E The packet is the
- * plaintext
- *   [opcode | key_id=3D0] [client s=
ession id] [probe request TLV]
- * that tls_wrap_control_v2_standalone() bu=
ilds on the server, minus the
- * control-channel wrapping, which is a foll=
ow-up=2E */
+/* Do a and b wrap the control channel with the same key? */
+=
static bool
+probe_same_wrap(const struct connection_entry *a, const struct=
 connection_entry *b)
+{
+    return (a->tls_auth_file =3D=3D b->tls_auth_f=
ile
+            || string_defined_equal(a->tls_auth_file, b->tls_auth_file=
))
+           && a->key_direction =3D=3D b->key_direction
+           && (=
a->tls_crypt_file =3D=3D b->tls_crypt_file
+               || string_define=
d_equal(a->tls_crypt_file, b->tls_crypt_file))
+           && (a->tls_crypt=
_v2_file =3D=3D b->tls_crypt_v2_file
+               || string_defined_equa=
l(a->tls_crypt_v2_file, b->tls_crypt_v2_file));
+}
+
+/* Load ce's control =
channel key and set up the wrapping for the probes, as
+ * do_init_crypto_t=
ls() does for the connection=2E */
+static struct tls_auth_standalone *
+pr=
obe_wrap_init(struct context *c, const struct connection_entry *ce, struct =
gc_arena *gc)
+{
+    do_init_tls_wrap_key(c, ce);
+
+    struct tls_option=
s to;
+    CLEAR(to);
+    init_tls_wrap_ctx(&to=2Etls_wrap, ce, true, &c->=
c1=2Eks);
+    if (ce->tls_crypt_v2_file)
+    {
+        to=2Etls_wrap=2Et=
ls_crypt_v2_wkc =3D &c->c1=2Eks=2Etls_crypt_v2_wkc;
+    }
+    to=2Ereplay=
_window =3D c->options=2Ereplay_window;
+    to=2Ereplay_time =3D c->option=
s=2Ereplay_time;
+
+    struct tls_auth_standalone *tas =3D tls_auth_standa=
lone_init(&to, gc);
+    tls_init_control_channel_frame_parameters(&tas->fr=
ame, ce->tls_mtu);
+    tas->tls_wrap=2Ework =3D alloc_buf_gc(BUF_SIZE(&tas=
->frame), gc);
+    tas->workbuf =3D alloc_buf_gc(BUF_SIZE(&tas->frame), gc=
);
+    return tas;
+}
+
+/* Drop the key probe_wrap_init() loaded: the con=
nection loads it again,
+ * without freeing it first=2E */
+static void
+pr=
obe_wrap_free(struct context *c, struct tls_auth_standalone *tas)
+{
+    t=
ls_auth_standalone_free(tas);
+    free_key_ctx_bi(&c->c1=2Eks=2Etls_wrap_k=
ey);
+    CLEAR(c->c1=2Eks=2Etls_wrap_key);
+    buf_clear(&c->c1=2Eks=2Etl=
s_crypt_v2_wkc);
+    free_buf(&c->c1=2Eks=2Etls_crypt_v2_wkc);
+    secure=
_memzero(&c->c1=2Eks=2Eoriginal_wrap_keydata, sizeof(c->c1=2Eks=2Eoriginal_=
wrap_keydata));
+}
+
+/* Send t its probe, under a fresh random request_id:=
 the probe request TLV,
+ * wrapped like any other control channel packet=
=2E */
 static bool
 probe_send(struct probe_run *run, struct probe_target =
*t)
 {
@@ -172,20 +220,24 @@
     {
         return false; /* see probe_soc=
kets_open() */
     }
-    struct buffer probe;
-    buf_set_write(&probe, =
run->packet, sizeof(run->packet));
+    struct buffer payload;
+    buf_set=
_write(&payload, run->payload, sizeof(run->payload));
     if (!rand_bytes(=
(uint8_t *)&t->request_id, sizeof(t->request_id)))
     {
         msg(D_LO=
W, "server-probe: no randomness available for a probe");
         return fa=
lse;
     }
     run->req=2Erequest_id =3D t->request_id;
-    /* the packe=
t is fixed-size, so its length is the constant PROBE_PACKET_LEN */
-    if =
(!buf_write_u8(&probe, (uint8_t)(P_CONTROL_V2 << P_OPCODE_SHIFT))
-        =
|| !session_id_write(&run->client_sid, &probe) || !probe_request_write(&pro=
be, &run->req)
-        || BLEN(&probe) !=3D (int)PROBE_PACKET_LEN
-       =
 || sendto(sd, (const char *)BPTR(&probe), PROBE_PACKET_LEN, 0,
-          =
        (const struct sockaddr *)&t->dest, t->destlen)
+    if (!probe_requ=
est_write(&payload, &run->req))
+    {
+        return false;
+    }
+    /=
* probe points into run->tas and is valid until the next wrap */
+    struc=
t buffer probe =3D tls_wrap_control_v2_standalone(&run->tas->tls_wrap, run-=
>tas,
+                                                         &run->clien=
t_sid, &payload, run->opcode);
+    if (BLEN(&probe) =3D=3D 0
+        || o=
penvpn_sendto(sd, BPTR(&probe), BLENZ(&probe), 0, (const struct sockaddr *)=
&t->dest,
+                          t->destlen)
                < 0)
     =
{
         msg(D_LOW, "server-probe: probe send failed");
@@ -299,8 +351,9 =
@@
 {
     struct buffer buf;
     buf_set_read(&buf, data, (size_t)len);
+=
    const struct link_socket_actual sender =3D { =2Edest =3D *from };
     =
struct probe_reply reply;
-    if (!probe_reply_from_packet(&buf, &reply))
=
+    if (!probe_reply_from_packet(&buf, &run->tas->tls_wrap, &sender, &repl=
y))
     {
         return 0;
     }
@@ -489,8 +542,9 @@
 void
 client_prob=
e_and_order_remotes(struct context *c)
 {
-    /* Probe only once, before t=
he first connection attempt=2E */
-    if (!c->options=2Eserver_probe || !c=
->first_time)
+    /* Probe only once, before the first connection attempt,=
 and only as a
+     * TLS client: the probes are wrapped with its keys=2E =
*/
+    if (!c->options=2Eserver_probe || !c->options=2Etls_client || !c->f=
irst_time)
     {
         return;
     }
@@ -501,6 +555,29 @@
         ret=
urn; /* nothing to choose between */
     }
 
+    /* The probes are wrappe=
d with one key, so all probed remotes need it=2E */
+    const struct conne=
ction_entry *first =3D NULL;
+    for (int i =3D 0; i < l->len; i++)
+    {=

+        const struct connection_entry *ce =3D l->array[i];
+        if (!=
probe_eligible(ce))
+        {
+            continue;
+        }
+        i=
f (!first)
+        {
+            first =3D ce;
+        }
+        else i=
f (!probe_same_wrap(first, ce))
+        {
+            msg(M_INFO,
+      =
          "server-probe: %s:%s has another --tls-auth/--tls-crypt key than =
%s:%s;"
+                " not probing, using configured order",
+         =
       ce->remote, ce->remote_port, first->remote, first->remote_port);
+  =
          return;
+        }
+    }
+
     struct gc_arena gc =3D gc_new();=

     struct probe_run run =3D { =2Esocks =3D gc_malloc(sizeof(*run=2Esocks=
) * (size_t)l->len, true, &gc) };
     struct probe_target *targets =3D gc_=
malloc(sizeof(*targets) * (size_t)l->len, true, &gc);
@@ -579,6 +656,9 @@
 =
        gc_free(&gc);
         return;
     }
+    /* first is set: an open=
ed socket means a remote to probe */
+    run=2Etas =3D probe_wrap_init(c, =
first, &gc);
+    run=2Eopcode =3D run=2Etas->tls_wrap=2Etls_crypt_v2_wkc ?=
 P_CONTROL_WKC_V2 : P_CONTROL_V2;
 
     struct timeval start;
     openvpn=
_gettimeofday(&start, NULL);
@@ -588,6 +668,7 @@
     probe_wave(&run, targ=
ets, results, l->len, c->sig);
     probe_timer_resolution_end(timer_raised=
);
     probe_sockets_close(&run);
+    probe_wrap_free(c, run=2Etas);
    =
 if (c->sig->signal_received)
     {
         gc_free(&gc);
diff --git a/sr=
c/openvpn/socket=2Eh b/src/openvpn/socket=2Eh
index 75f8191=2E=2Eadb2f6c 10=
0644
--- a/src/openvpn/socket=2Eh
+++ b/src/openvpn/socket=2Eh
@@ -327,6 +3=
27,14 @@
     return send(sockfd, buf, (int)len, flags);
 }
 
+static inlin=
e ssize_t
+openvpn_sendto(socket_descriptor_t sockfd, const void *buf, size=
_t len, int flags,
+               const struct sockaddr *to, socklen_t tol=
en)
+{
+    ASSERT(len <=3D INT_MAX);
+    return sendto(sockfd, buf, (int)=
len, flags, to, tolen);
+}
+
 static inline int
 openvpn_bind(socket_descri=
ptor_t sockfd, const struct sockaddr *addr, size_t addrlen)
 {
@@ -341,6 +3=
49,8 @@
     select(nfds, readfds, writefds, exceptfds, timeout)
 #define o=
penvpn_send(sockfd, buf, len, flags) send(sockfd, buf, len, flags)
 #define=
 openvpn_bind(sockfd, addr, addrlen)   bind(sockfd, addr, addrlen)
+#define=
 openvpn_sendto(sockfd, buf, len, flags, to, tolen) \
+    sendto(sockfd, b=
uf, len, flags, to, tolen)
 
 #endif /* ifdef _WIN32 */
 
diff --git a/src/=
openvpn/ssl_pkt=2Ec b/src/openvpn/ssl_pkt=2Ec
index 80e365e=2E=2Ef42bbea 10=
0644
--- a/src/openvpn/ssl_pkt=2Ec
+++ b/src/openvpn/ssl_pkt=2Ec
@@ -152,7 =
+152,8 @@
         }
 
         if ((header >> P_OPCODE_SHIFT) =3D=3D P_CON=
TROL_HARD_RESET_CLIENT_V3
-            || (header >> P_OPCODE_SHIFT) =3D=3D=
 P_CONTROL_WKC_V1)
+            || (header >> P_OPCODE_SHIFT) =3D=3D P_CONT=
ROL_WKC_V1
+            || (header >> P_OPCODE_SHIFT) =3D=3D P_CONTROL_WKC_=
V2)
         {
             if (!ctx->tls_crypt_v2_wkc || !buf_copy(&ctx->w=
ork, ctx->tls_crypt_v2_wkc))
             {
@@ -207,7 +208,8 @@
     bool r=
et =3D false;
 
     const uint8_t opcode =3D *(BPTR(buf)) >> P_OPCODE_SHIF=
T;
-    if ((opcode =3D=3D P_CONTROL_HARD_RESET_CLIENT_V3 || opcode =3D=3D =
P_CONTROL_WKC_V1)
+    if ((opcode =3D=3D P_CONTROL_HARD_RESET_CLIENT_V3 ||=
 opcode =3D=3D P_CONTROL_WKC_V1
+         || opcode =3D=3D P_CONTROL_WKC_V2=
)
         && !tls_crypt_v2_extract_client_key(buf, ctx, opt))
     {
     =
    msg(D_TLS_ERRORS, "TLS Error: can not extract tls-crypt-v2 client key f=
rom %s",
@@ -323,7 +325,7 @@
     /* Allow only the reset packet or the fir=
st packet of the actual handshake=2E */
     if (op !=3D P_CONTROL_HARD_RES=
ET_CLIENT_V2 && op !=3D P_CONTROL_HARD_RESET_CLIENT_V3
         && op !=3D =
P_CONTROL_V1 && op !=3D P_CONTROL_WKC_V1 && op !=3D P_ACK_V1
-        && op=
 !=3D P_CONTROL_V2)
+        && op !=3D P_CONTROL_V2 && op !=3D P_CONTROL_W=
KC_V2)
     {
         /*
          * This can occur due to bogus data or D=
oS packets=2E
@@ -398,8 +400,9 @@
     {
         return VERDICT_VALID_WKC_=
V1;
     }
-    else if (op =3D=3D P_CONTROL_V2)
+    else if (op =3D=3D P_=
CONTROL_V2 || op =3D=3D P_CONTROL_WKC_V2)
     {
+        /* read_control_a=
uth() has taken the WKc off, so both are alike now */
         return VERDI=
CT_VALID_CONTROL_V2;
     }
     else
@@ -457,8 +460,11 @@
 
 struct buffer=

 tls_wrap_control_v2_standalone(struct tls_wrap_ctx *ctx, const struct tls=
_auth_standalone *tas,
-                               const struct session=
_id *own_sid, const struct buffer *payload)
+                              =
 const struct session_id *own_sid, const struct buffer *payload,
+         =
                      int opcode)
 {
+    ASSERT(opcode =3D=3D P_CONTROL_V2=
 || opcode =3D=3D P_CONTROL_WKC_V2);
+
     /* Copy buffer here to point at=
 the same data but allow tls_wrap_control
      * to potentially change buf=
 to point to another buffer without
      * modifying the buffer in tas */
=
@@ -469,7 +475,7 @@
      * array and no message id, so the payload goes in=
 as it is=2E */
     ASSERT(buf_copy(&buf, payload));
 
-    uint8_t header=
 =3D (uint8_t)(P_CONTROL_V2 << P_OPCODE_SHIFT);
+    uint8_t header =3D (ui=
nt8_t)(opcode << P_OPCODE_SHIFT);
 
     /* Add tls-auth/tls-crypt wrapping=
, this might replace buf with
      * ctx->work */
diff --git a/src/openvpn=
/ssl_pkt=2Eh b/src/openvpn/ssl_pkt=2Eh
index d5973691=2E=2E15ff41b 100644
-=
-- a/src/openvpn/ssl_pkt=2Eh
+++ b/src/openvpn/ssl_pkt=2Eh
@@ -270,12 +270,=
14 @@
  * @param tas       standalone auth context, providing the work buff=
er
  * @param own_sid   the session id to send as ours
  * @param payload  =
 the TLVs to wrap
+ * @param opcode    P_CONTROL_V2, or P_CONTROL_WKC_V2 to=
 append the
+ *                  tls-crypt-v2 client key of ctx
  * @return=
          the wrapped packet, ready to send
  */
 struct buffer tls_wrap_co=
ntrol_v2_standalone(struct tls_wrap_ctx *ctx,
                             =
                 const struct tls_auth_standalone *tas,
                   =
                           const struct session_id *own_sid,
-             =
                                const struct buffer *payload);
+           =
                                  const struct buffer *payload, int opcode)=
;
 
 
 /**
diff --git a/tests/unit_tests/openvpn/test_pkt=2Ec b/tests/unit_=
tests/openvpn/test_pkt=2Ec
index 8b5bc22=2E=2Ecc14ba3 100644
--- a/tests/un=
it_tests/openvpn/test_pkt=2Ec
+++ b/tests/unit_tests/openvpn/test_pkt=2Ec
@=
@ -807,8 +807,8 @@
 
     /* Client side: opcode, session id and the wrappi=
ng around the bare TLVs,
      * with none of the reliability layer's field=
s=2E */
-    struct buffer buf =3D
-        tls_wrap_control_v2_standalone(=
&tas_client->tls_wrap, tas_client, &sid, &payload);
+    struct buffer buf =
=3D tls_wrap_control_v2_standalone(&tas_client->tls_wrap, tas_client, &sid,=

+                                                       &payload, P_CONTRO=
L_V2);
     assert_int_equal((BPTR(&buf))[0] >> P_OPCODE_SHIFT, P_CONTROL_V=
2);
 
     /* Server side: the stateless path must take the opcode, verify =
the
@@ -844,9 +844,137 @@
         free_buf(&copy);
     }
 
+    /* The re=
ply, wrapped as send_probe_reply() does, is read by the client
+     * thro=
ugh its own side of the wrapping=2E */
+    struct tls_wrap_ctx server_wrap=
 =3D tas_server->tls_wrap;
+    reset_packet_id_send(&server_wrap=2Eopt=2Ep=
acket_id=2Esend);
+    const struct probe_reply reply =3D { =2Erequest_id =
=3D req=2Erequest_id, =2Epriority =3D 7 };
+    buf_reset_len(&payload);
+ =
   assert_true(probe_reply_write(&payload, &reply));
+    buf =3D tls_wrap_=
control_v2_standalone(&server_wrap, tas_server, &sid, &payload, P_CONTROL_V=
2);
+    struct probe_reply got_reply =3D { 0 };
+    assert_true(probe_rep=
ly_from_packet(&buf, &tas_client->tls_wrap, NULL, &got_reply));
+    assert=
_true(got_reply=2Erequest_id =3D=3D reply=2Erequest_id);
+    assert_int_eq=
ual(got_reply=2Epriority, 7);
+
+    /* and an altered reply is not taken *=
/
+    if (tas_server->tls_wrap=2Emode !=3D TLS_WRAP_NONE)
+    {
+        =
buf =3D tls_wrap_control_v2_standalone(&server_wrap, tas_server, &sid, &pay=
load,
+                                             P_CONTROL_V2);
+       =
 (BPTR(&buf))[BLEN(&buf) - 1] ^=3D 0xff;
+        assert_false(probe_reply_=
from_packet(&buf, &tas_client->tls_wrap, NULL, &got_reply));
+    }
+
     =
free_buf(&payload);
 }
 
+/* A tls-crypt-v2 key pair: the client key is wra=
pped with the server key */
+static const char tls_crypt_v2_server_key[] =
=3D
+    "-----BEGIN OpenVPN tls-crypt-v2 server key-----\n"
+    "7LVw2uhD=
G1Aa/Yioax0M+23C2g2Pxd0X8oC/PUFkMvj0CTXsYqfdRVjGGhFSE2hB\n"
+    "5MF8mUHep=
OGiP7EL3O5qbDH0NqFqBbruIpg6K6ihI78jYT+IE9sVQ39+Up92x9fm\n"
+    "zW8+SP2h5N=
25TCw8lJvw1ILlcfvREhtIpqDaYzib1k0=3D\n"
+    "-----END OpenVPN tls-crypt-v2=
 server key-----\n";
+
+static const char tls_crypt_v2_client_key[] =3D
+  =
  "-----BEGIN OpenVPN tls-crypt-v2 client key-----\n"
+    "ySQZUrhTuChXyVu=
XV9FELQ5c5zprMOXeydGvUiB07eRxPWuGZxHLTP6tDEkBtPRQ\n"
+    "3DP4ky7AjPGUiUTk=
fOxMiNI/VFOW8dZHiYYmJenfccthunY2VrgM6Yh0dt/0awg+\n"
+    "b+Q8dqLozlViK3+5i=
0rz2iMkSjLPAY8knhvdKEK+2XDZTP4xv+qHqR823+UFJxnD\n"
+    "IoVNxdTS8N/ao7qvCr=
mVI1aIitowTC8f6uongW/zoD5kC7P3NX6LnXcct2hYqvjz\n"
+    "u9yqZWZKS3JRGpNLfkH=
ydOpwYmrpL5ypjxPJn7hTATegK2Rrnn/T+TGFv1wUyP2U\n"
+    "5bhDvh1JBkyY/f9gTuMM=
4GKg9C6X1P1Ppvm4LH2JxxVZyaHpe4H741ToR8bsW3gE\n"
+    "Pzv5NSbWd6RiCB+Ys+Bkx=
nwJUOaIG/mgqE8NBHPFUNk6yQ0x9l4kCpokzGUw4LcI\n"
+    "i2+6lDaT8kaYVZ1PhDzU5T=
JueGfcxIhiY8wVytWkntTqzbOMe3YwP3OXWM8tObcS\n"
+    "FA9x5foYlPO3F1TsDCd08C1=
Ve3+Hj9xcsqMs1UlH9gVljATZ2VAJ4u+NPnOjH2Nf\n"
+    "UiGq60MuXNdlRzBLfe/xluM8=
CjD69tPvwbvKOV+w4mIPvqRV6H4Pc2NhRqsI+8Ss\n"
+    "opreodq58+Lkp6chIDKat7rJE=
Y+xdG7exAIjXX5GHGPO3QZhnwXvhJLCu3EH8x4j\n"
+    "R8v0hKKtxOWJO0/wZPxB07TOqT=
Tkte19wQEr\n"
+    "-----END OpenVPN tls-crypt-v2 client key-----\n";
+
+/*=
 A tls-crypt-v2 client probes with P_CONTROL_WKC_V2=2E The server gets the
=
+ * client key from the WKc, takes the probe and answers it with that key,
=
+ * which the client can read=2E A probe with a damaged WKc is dropped=2E *=
/
+static void
+test_control_wkc_v2_roundtrip(void **ut_state)
+{
+    stru=
ct frame frame =3D { =2Ebuf =3D { =2Eheadroom =3D 200, =2Epayload_size =3D =
1400 }, 0 };
+    struct link_socket_actual from =3D { 0 };
+    struct ses=
sion_id sid =3D { { 1, 2, 3, 4, 5, 6, 7, 8 } };
+    now =3D 0x22446688;
+
=
+    /* the client, as probe_wrap_init() sets it up */
+    struct tls_auth=
_standalone tas_client =3D { =2Eframe =3D frame };
+    struct buffer wkc =
=3D { 0 };
+    tas_client=2Etls_wrap=2Emode =3D TLS_WRAP_CRYPT;
+    tas_c=
lient=2Etls_wrap=2Eopt=2Eflags |=3D (CO_IGNORE_PACKET_ID | CO_PACKET_ID_LON=
G_FORM);
+    tls_crypt_v2_init_client_key(&tas_client=2Etls_wrap=2Eopt=2Ek=
ey_ctx_bi,
+                                 &tas_client=2Etls_wrap=2Eorigi=
nal_wrap_keydata, &wkc,
+                                 tls_crypt_v2_clie=
nt_key, true);
+    tas_client=2Etls_wrap=2Etls_crypt_v2_wkc =3D &wkc;
+   =
 tas_client=2Etls_wrap=2Ework =3D alloc_buf(1600);
+    tas_client=2Eworkbu=
f =3D alloc_buf(1600);
+    packet_id_init(&tas_client=2Etls_wrap=2Eopt=2Ep=
acket_id, 5, 5, "UNITTEST", 0);
+
+    /* the server: no wrapping of its ow=
n, only the server key */
+    struct tls_auth_standalone tas_server =3D { =
=2Eframe =3D frame };
+    tas_server=2Etls_wrap=2Eopt=2Eflags |=3D CO_IGNO=
RE_PACKET_ID;
+    tls_crypt_v2_init_server_key(&tas_server=2Etls_wrap=2Etl=
s_crypt_v2_server_key, true,
+                                 tls_crypt_v2=
_server_key, true);
+    tas_server=2Etls_wrap=2Ework =3D alloc_buf(1600);
=
+    tas_server=2Eworkbuf =3D alloc_buf(1600);
+    packet_id_init(&tas_ser=
ver=2Etls_wrap=2Eopt=2Epacket_id, 5, 5, "UNITTEST", 0);
+
+    const struct=
 probe_request req =3D { =2Erequest_id =3D 0x1122334455667788ULL,
+        =
                               =2Etimestamp =3D 0x22446688 };
+    struct b=
uffer payload =3D alloc_buf(64);
+    assert_true(probe_request_write(&payl=
oad, &req));
+    struct buffer buf =3D tls_wrap_control_v2_standalone(&tas=
_client=2Etls_wrap, &tas_client, &sid,
+                                   =
                    &payload, P_CONTROL_WKC_V2);
+    assert_int_equal((BPT=
R(&buf))[0] >> P_OPCODE_SHIFT, P_CONTROL_WKC_V2);
+
+    struct tls_pre_dec=
rypt_state state =3D { 0 };
+    assert_int_equal(tls_pre_decrypt_lite(&tas=
_server, &state, &from, &buf),
+                     VERDICT_VALID_CONTROL_=
V2);
+    assert_true(state=2Etls_wrap_tmp=2Ecleanup_key_ctx);
+    struct =
probe_request got =3D { 0 };
+    assert_int_equal(probe_request_check(&sta=
te=2Enewbuf, req=2Etimestamp, 30, &got), PROBE_OK);
+    assert_true(got=2E=
request_id =3D=3D req=2Erequest_id);
+
+    /* the reply, as send_probe_rep=
ly() wraps it */
+    reset_packet_id_send(&state=2Etls_wrap_tmp=2Eopt=2Epa=
cket_id=2Esend);
+    state=2Etls_wrap_tmp=2Eopt=2Epacket_id=2Erec=2Einitia=
lized =3D true;
+    const struct probe_reply reply =3D { =2Erequest_id =3D=
 req=2Erequest_id, =2Epriority =3D 7 };
+    buf_reset_len(&payload);
+    =
assert_true(probe_reply_write(&payload, &reply));
+    buf =3D tls_wrap_con=
trol_v2_standalone(&state=2Etls_wrap_tmp, &tas_server, &sid, &payload,
+   =
                                      P_CONTROL_V2);
+    struct probe_repl=
y got_reply =3D { 0 };
+    assert_true(probe_reply_from_packet(&buf, &tas_=
client=2Etls_wrap, NULL, &got_reply));
+    assert_true(got_reply=2Erequest=
_id =3D=3D reply=2Erequest_id);
+    assert_int_equal(got_reply=2Epriority,=
 7);
+    free_tls_pre_decrypt_state(&state);
+
+    /* a damaged WKc */
+ =
   buf_reset_len(&payload);
+    assert_true(probe_request_write(&payload, =
&req));
+    buf =3D tls_wrap_control_v2_standalone(&tas_client=2Etls_wrap,=
 &tas_client, &sid, &payload,
+                                         P_C=
ONTROL_WKC_V2);
+    (BPTR(&buf))[BLEN(&buf) - BLEN(&wkc) / 2] ^=3D 0xff;
+=
    CLEAR(state);
+    assert_int_equal(tls_pre_decrypt_lite(&tas_server, &=
state, &from, &buf), VERDICT_INVALID);
+    free_tls_pre_decrypt_state(&sta=
te);
+
+    free_buf(&payload);
+    free_buf(&wkc);
+    free_key_ctx(&tas=
_server=2Etls_wrap=2Etls_crypt_v2_server_key);
+    packet_id_free(&tas_cli=
ent=2Etls_wrap=2Eopt=2Epacket_id);
+    packet_id_free(&tas_server=2Etls_wr=
ap=2Eopt=2Epacket_id);
+    free_tas(&tas_client);
+    free_tas(&tas_serve=
r);
+}
+
 static void
 test_control_v2_standalone_plain(void **ut_state)
 {=

@@ -889,11 +1017,14 @@
     tas_server=2Eframe =3D frame;
     tas_client=
=2Eframe =3D frame;
     packet_id_init(&tas_client=2Etls_wrap=2Eopt=2Epack=
et_id, 5, 5, "UNITTEST", 0);
+    /* for wrapping the reply, as tls_auth_st=
andalone_init() sets up */
+    packet_id_init(&tas_server=2Etls_wrap=2Eopt=
=2Epacket_id, 5, 5, "UNITTEST", 0);
 
     now =3D 0x22446688;
     control=
_v2_standalone_roundtrip(&tas_client, &tas_server);
 
     packet_id_free(&=
tas_client=2Etls_wrap=2Eopt=2Epacket_id);
+    packet_id_free(&tas_server=
=2Etls_wrap=2Eopt=2Epacket_id);
     free_tas(&tas_client);
     free_tas(&=
tas_server);
 }
@@ -953,6 +1084,7 @@
         cmocka_unit_test(test_control=
_v2_standalone_plain),
         cmocka_unit_test(test_control_v2_standalone=
_tls_auth),
         cmocka_unit_test(test_control_v2_standalone_tls_crypt)=
,
+        cmocka_unit_test(test_control_wkc_v2_roundtrip),
         cmocka=
_unit_test(test_extract_control_message),
         cmocka_unit_test(test_tl=
v_write_u16_wire_format),
         cmocka_unit_test(test_tlv_header_roundtr=
ip),
diff --git a/tests/unit_tests/openvpn/test_probe=2Ec b/tests/unit_test=
s/openvpn/test_probe=2Ec
index 000b73f=2E=2E7c94241 100644
--- a/tests/unit=
_tests/openvpn/test_probe=2Ec
+++ b/tests/unit_tests/openvpn/test_probe=2Ec=

@@ -703,9 +703,10 @@
 {
     struct gc_arena gc =3D gc_new();
     struct =
probe_reply out =3D { 0 };
+    const struct tls_wrap_ctx wrap =3D { =2Emod=
e =3D TLS_WRAP_NONE };
 
     struct buffer buf =3D reply_packet(P_CONTROL_=
V2, 1003, &gc);
-    assert_true(probe_reply_from_packet(&buf, &out));
+   =
 assert_true(probe_reply_from_packet(&buf, &wrap, NULL, &out));
     assert=
_true(out=2Erequest_id =3D=3D 1003);
     assert_int_equal(out=2Epriority, =
3);
 
@@ -718,13 +719,14 @@
 {
     struct gc_arena gc =3D gc_new();
     s=
truct probe_reply out =3D { 0 };
+    const struct tls_wrap_ctx wrap =3D { =
=2Emode =3D TLS_WRAP_NONE };
 
     struct buffer buf =3D reply_packet(P_CO=
NTROL_V1, 1000, &gc);
-    assert_false(probe_reply_from_packet(&buf, &out)=
);
+    assert_false(probe_reply_from_packet(&buf, &wrap, NULL, &out));
 
 =
    buf =3D reply_packet(P_CONTROL_V2, 1000, &gc);
     buf=2Elen =3D (int)=
SID_SIZE; /* opcode and all but one session id byte */
-    assert_false(pr=
obe_reply_from_packet(&buf, &out));
+    assert_false(probe_reply_from_pack=
et(&buf, &wrap, NULL, &out));
 
     gc_free(&gc);
 }

-- 
To view, visit h=
ttps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1750?usp=3Demail
To unsubscribe, =
or for help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/sett=
ings?usp=3Demail

Gerrit-MessageType: newpatchset
Gerrit-Project: openvpn
G=
errit-Branch: master
Gerrit-Change-Id: I1f9d7b5a5ec19bf77c0c212795f583c5ba4=
c03ac
Gerrit-Change-Number: 1750
Gerrit-PatchSet: 31
Gerrit-Owner: Lev Stip=
akov <lstipakov@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rf=
c2549=2Eorg>
Gerrit-Reviewer: Ralf Lici <ralf@mandelbit=2Ecom>
Gerrit-CC: o=
penvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Ra=
lf Lici <ralf@mandelbit=2Ecom>
Gerrit-Attention: Lev Stipakov <lstipakov@gm=
ail=2Ecom>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>

--Xw4XSs1itfs=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Lev Stipakov, Ralf Lici=2E </p>
<p>Lev =
Stipakov <strong>uploaded patch set #31</strong> to this change=2E</p><p><a=
 href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1750?usp=3Demail">View =
Change</a></p><pre class=3D"blocks" style=3D"font-family: monospace,monospa=
ce; white-space: pre-wrap;">probe: Wrap the probes with tls-auth/tls-crypt/=
tls-crypt-v2<br><br>--server-probe sent its probes in plaintext, so only a =
server without<br>control channel wrapping could answer them=2E<br><br>The =
client now loads the control channel key of the first probed remote<br>and =
wraps every probe with it, as the connection would, through<br>tls_wrap_con=
trol_v2_standalone()=2E probe_reply_from_packet() unwraps the<br>reply with=
 read_control_auth()=2E If the probed remotes do not all use the<br>same ke=
y, nothing is probed and the configured order is kept=2E The key is<br>free=
d after probing and the connection loads it again, so its log lines<br>appe=
ar twice=2E Only a TLS client probes=2E<br><br>With tls-crypt-v2 the server=
 learns the client key only from the WKc,<br>so the probe goes out as P_CON=
TROL_WKC_V2 with the WKc appended=2E A<br>server now answers P_CONTROL_WKC_=
V2 statelessly, under the same rate<br>limits as P_CONTROL_V2, unwrapping i=
t like P_CONTROL_WKC_V1, and replies<br>with a plain P_CONTROL_V2=2E As wit=
h the stateless handling of the initial<br>reset, --tls-crypt-v2-verify and=
 --tls-crypt-v2-max-age are not applied<br>to a probe: any holder of a clie=
nt key the server can unwrap gets a<br>reply=2E<br><br>openvpn_sendto() is =
added next to openvpn_send(), for the length<br>argument that is an int on =
Windows=2E<br><br>Change-Id: I1f9d7b5a5ec19bf77c0c212795f583c5ba4c03ac<br>S=
igned-off-by: Lev Stipakov &lt;lev@openvpn=2Enet&gt;<br>---<br>M doc/man-se=
ctions/client-options=2Erst<br>M src/openvpn/mudp=2Ec<br>M src/openvpn/prob=
e=2Ec<br>M src/openvpn/probe=2Eh<br>M src/openvpn/probe_client=2Ec<br>M src=
/openvpn/socket=2Eh<br>M src/openvpn/ssl_pkt=2Ec<br>M src/openvpn/ssl_pkt=
=2Eh<br>M tests/unit_tests/openvpn/test_pkt=2Ec<br>M tests/unit_tests/openv=
pn/test_probe=2Ec<br>10 files changed, 289 insertions(+), 44 deletions(-)<b=
r><br></pre><pre class=3D"blocks" style=3D"font-family: monospace,monospace=
; white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openv=
pn refs/changes/50/1750/31</pre><pre style=3D"font-family: monospace,monosp=
ace; white-space: pre-wrap;"><span>diff --git a/doc/man-sections/client-opt=
ions=2Erst b/doc/man-sections/client-options=2Erst</span><br><span>index 0a=
3fc4c=2E=2E1c3c201 100644</span><br><span>--- a/doc/man-sections/client-opt=
ions=2Erst</span><br><span>+++ b/doc/man-sections/client-options=2Erst</spa=
n><br><span>@@ -617,9 +617,10 @@</span><br><span>   remotes, including TCP =
ones and those behind a SOCKS proxy, follow in</span><br><span>   their con=
figured order=2E</span><br><span> </span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-  The probe is currently sent without control-channel wrapping=
, so it only</span><br><span style=3D"color: hsl(0, 100%, 40%);">-  works a=
gainst a server configured without ``--tls-auth``,</span><br><span style=3D=
"color: hsl(0, 100%, 40%);">-  ``--tls-crypt`` or ``--tls-crypt-v2``=2E If =
the connection to a remote</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+  The probe is wrapped like the connection&#39;s control channel</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+  (``--tls-auth``, ``--=
tls-crypt`` or ``--tls-crypt-v2``), so all probed</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+  remotes must use the same key; otherwise no=
 remote is probed and the</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+  configured order is kept=2E If the connection to a remote</span><br=
><span>   binds locally (``--local``, ``--lport``, ``--bind``, or the defau=
lt</span><br><span>   without ``--client``, ``--pull`` or ``--nobind``), it=
s probe is sent from</span><br><span>   the same address and port=2E</span>=
<br><span>diff --git a/src/openvpn/mudp=2Ec b/src/openvpn/mudp=2Ec</span><b=
r><span>index 783daf0=2E=2E3f268ab 100644</span><br><span>--- a/src/openvpn=
/mudp=2Ec</span><br><span>+++ b/src/openvpn/mudp=2Ec</span><br><span>@@ -11=
1,8 +111,10 @@</span><br><span>     reset_packet_id_send(&amp;state-&gt;tls=
_wrap_tmp=2Eopt=2Epacket_id=2Esend);</span><br><span>     state-&gt;tls_wra=
p_tmp=2Eopt=2Epacket_id=2Erec=2Einitialized =3D true;</span><br><span> </sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-    struct buffer buf =3D=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        tls_wrap_cont=
rol_v2_standalone(&amp;state-&gt;tls_wrap_tmp, tas, own_sid, &amp;payload);=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* A P_CONTROL_=
WKC_V2 probe is answered with P_CONTROL_V2 too: the reply</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+     * needs no WKc */</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    struct buffer buf =3D tls_wrap=
_control_v2_standalone(&amp;state-&gt;tls_wrap_tmp, tas, own_sid,</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+                             =
                          &amp;payload, P_CONTROL_V2);</span><br><span>    =
 send_standalone_reply(m, &amp;buf, &quot;Server Probe&quot;, &quot;Probe r=
equest from client, sending probe reply&quot;,</span><br><span>            =
               sock);</span><br><span> </span><br><span>diff --git a/src/op=
envpn/probe=2Ec b/src/openvpn/probe=2Ec</span><br><span>index 71eeadb=2E=2E=
a1a3e3d 100644</span><br><span>--- a/src/openvpn/probe=2Ec</span><br><span>=
+++ b/src/openvpn/probe=2Ec</span><br><span>@@ -157,11 +157,14 @@</span><br=
><span> }</span><br><span> </span><br><span> bool</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-probe_reply_from_packet(struct buffer *packet, =
struct probe_reply *reply)</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+probe_reply_from_packet(struct buffer *packet, const struct tls_wrap=
_ctx *wrap,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
                const struct link_socket_actual *from, struct probe_reply *=
reply)</span><br><span> {</span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-    /* [opcode | key_id] [server session id] [TLVs] */</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    /* read_control_auth() takes a c=
ontext it may change, so give it a copy,</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+     * as tls_pre_decrypt_lite() does=2E It leaves the=
 packet at the TLVs=2E */</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    struct tls_wrap_ctx tmp =3D *wrap;</span><br><span>     return BL=
EN(packet) &gt;=3D 1 + (int)SID_SIZE &amp;&amp; (*BPTR(packet) &gt;&gt; P_O=
PCODE_SHIFT) =3D=3D P_CONTROL_V2</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-           &amp;&amp; buf_advance(packet, 1 + SID_SIZE) &amp;&am=
p; probe_reply_find(packet, reply);</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+           &amp;&amp; read_control_auth(packet, &amp;tmp, f=
rom, NULL) &amp;&amp; probe_reply_find(packet, reply);</span><br><span> }</=
span><br><span> </span><br><span> bool</span><br><span>diff --git a/src/ope=
nvpn/probe=2Eh b/src/openvpn/probe=2Eh</span><br><span>index cce6964=2E=2E8=
34999a 100644</span><br><span>--- a/src/openvpn/probe=2Eh</span><br><span>+=
++ b/src/openvpn/probe=2Eh</span><br><span>@@ -41,6 +41,9 @@</span><br><spa=
n> #include &quot;buffer=2Eh&quot;</span><br><span> #include &quot;control_=
msg=2Eh&quot;</span><br><span> </span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+struct link_socket_actual;</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+struct tls_wrap_ctx;</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+</span><br><span> /** probe request flags=2E The client=
 is only probing: it does not want to</span><br><span>  * continue into a h=
andshake, and the server may forget it right away=2E */</span><br><span> #d=
efine PROBE_REQUEST_FLAG_PROBE_ONLY 0x00000001</span><br><span>@@ -168,14 +=
171,17 @@</span><br><span> </span><br><span> /**</span><br><span>  * Read t=
he probe reply from a received datagram: a P_CONTROL_V2 packet holding</spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">- * one=2E Which probe it a=
nswers, by request_id and source address, is for the</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">- * caller to check=2E</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+ * one, wrapped like our probes=2E Which =
probe it answers, by request_id and</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+ * source address, is for the caller to check=2E</span><br>=
<span>  *</span><br><span>  * @param packet   the datagram; consumed as it =
is read</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * @param wr=
ap     the wrapping the probes were sent with; not modified</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+ * @param from     the sender, for =
log messages</span><br><span>  * @param reply    filled with the probe repl=
y on success</span><br><span style=3D"color: hsl(0, 100%, 40%);">- * @retur=
n true if the datagram is a well-formed probe reply</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+ * @return true if the datagram unwraps t=
o a well-formed probe reply</span><br><span>  */</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-bool probe_reply_from_packet(struct buffer *pack=
et, struct probe_reply *reply);</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+bool probe_reply_from_packet(struct buffer *packet, const struc=
t tls_wrap_ctx *wrap,</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+                             const struct link_socket_actual *from, struc=
t probe_reply *reply);</span><br><span> </span><br><span> /**</span><br><sp=
an>  * Is the timestamp of a probe request close enough to our own clock?</=
span><br><span>diff --git a/src/openvpn/probe_client=2Ec b/src/openvpn/prob=
e_client=2Ec</span><br><span>index e9b3980=2E=2Ebd53781 100644</span><br><s=
pan>--- a/src/openvpn/probe_client=2Ec</span><br><span>+++ b/src/openvpn/pr=
obe_client=2Ec</span><br><span>@@ -33,6 +33,8 @@</span><br><span> #include =
&quot;probe_client=2Eh&quot;</span><br><span> #include &quot;openvpn=2Eh&qu=
ot;</span><br><span> #include &quot;probe=2Eh&quot;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+#include &quot;init=2Eh&quot;</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+#include &quot;ssl=2Eh&quot;</s=
pan><br><span> #include &quot;ssl_pkt=2Eh&quot;</span><br><span> #include &=
quot;session_id=2Eh&quot;</span><br><span> #include &quot;socket=2Eh&quot;<=
/span><br><span>@@ -63,9 +65,6 @@</span><br><span>  * their configured orde=
r behind the ones that answered=2E */</span><br><span> #define PROBE_WAVE_M=
AX 32</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-/* [opcode | key_id] [client session id] [probe request TLV] */</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-#define PROBE_PACKET_LEN (1 + S=
ID_SIZE + CTRL_MSG_TLV_HEADER_LEN + PROBE_REQUEST_LEN)</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-</span><br><span> /* Where the client prob=
es one connection entry=2E */</span><br><span> struct probe_target</span><b=
r><span> {</span><br><span>@@ -94,9 +93,11 @@</span><br><span> {</span><br>=
<span>     struct probe_socket *socks;</span><br><span>     int n_socks;</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct tls_auth_st=
andalone *tas; /* the control channel wrapping */</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    int opcode;                      /* P_CON=
TROL_WKC_V2 with tls-crypt-v2 */</span><br><span>     struct session_id cli=
ent_sid;</span><br><span>     struct probe_request req;</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-    uint8_t packet[PROBE_PACKET_LEN];</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    uint8_t payload[CTR=
L_MSG_TLV_HEADER_LEN + PROBE_REQUEST_LEN];</span><br><span>     struct time=
val last_send;   /* when the most recent probe went out */</span><br><span>=
     struct timeval first_reply; /* arrival of the first reply */</span><br=
><span>     bool got_reply;             /* first_reply is set */</span><br>=
<span>@@ -159,11 +160,58 @@</span><br><span>            &amp;&amp; !(ce-&gt=
;flags &amp; CE_DISABLED);</span><br><span> }</span><br><span> </span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-/* Send t its probe, under a fres=
h random request_id=2E The packet is the</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">- * plaintext</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">- *   [opcode | key_id=3D0] [client session id] [probe request TLV=
]</span><br><span style=3D"color: hsl(0, 100%, 40%);">- * that tls_wrap_con=
trol_v2_standalone() builds on the server, minus the</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">- * control-channel wrapping, which is a fol=
low-up=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* Do a=
 and b wrap the control channel with the same key? */</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+static bool</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+probe_same_wrap(const struct connection_entry *a,=
 const struct connection_entry *b)</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 return (a-&gt;tls_auth_file =3D=3D b-&gt;tls_auth_file</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+            || string_defined_equal(a-&=
gt;tls_auth_file, b-&gt;tls_auth_file))</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+           &amp;&amp; a-&gt;key_direction =3D=3D b-&gt;=
key_direction</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
     &amp;&amp; (a-&gt;tls_crypt_file =3D=3D b-&gt;tls_crypt_file</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+               || string_defi=
ned_equal(a-&gt;tls_crypt_file, b-&gt;tls_crypt_file))</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+           &amp;&amp; (a-&gt;tls_crypt_v=
2_file =3D=3D b-&gt;tls_crypt_v2_file</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+               || string_defined_equal(a-&gt;tls_crypt_v2=
_file, b-&gt;tls_crypt_v2_file));</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+/* Load ce&#39;s contro=
l channel key and set up the wrapping for the probes, as</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+ * do_init_crypto_tls() does for the c=
onnection=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+stat=
ic struct tls_auth_standalone *</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+probe_wrap_init(struct context *c, const struct connection_entr=
y *ce, struct gc_arena *gc)</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    do_ini=
t_tls_wrap_key(c, ce);</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct tls_o=
ptions to;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    CLEAR=
(to);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    init_tls_w=
rap_ctx(&amp;to=2Etls_wrap, ce, true, &amp;c-&gt;c1=2Eks);</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    if (ce-&gt;tls_crypt_v2_file)</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+        to=2Etls_wrap=2Etls_crypt_v2=
_wkc =3D &amp;c-&gt;c1=2Eks=2Etls_crypt_v2_wkc;</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    to=2Ereplay_window =3D c-&gt;options=2Ereplay_window;</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    to=2Ereplay_time =
=3D c-&gt;options=2Ereplay_time;</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    st=
ruct tls_auth_standalone *tas =3D tls_auth_standalone_init(&amp;to, gc);</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    tls_init_control_c=
hannel_frame_parameters(&amp;tas-&gt;frame, ce-&gt;tls_mtu);</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    tas-&gt;tls_wrap=2Ework =3D al=
loc_buf_gc(BUF_SIZE(&amp;tas-&gt;frame), gc);</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    tas-&gt;workbuf =3D alloc_buf_gc(BUF_SIZE(&am=
p;tas-&gt;frame), gc);</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    return tas;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+/* Drop the key probe_wrap_init() load=
ed: the connection loads it again,</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+ * without freeing it first=2E */</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+static void</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+probe_wrap_free(struct context *c, struct tls_auth_sta=
ndalone *tas)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    tls_auth_standalone_=
free(tas);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    free_=
key_ctx_bi(&amp;c-&gt;c1=2Eks=2Etls_wrap_key);</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    CLEAR(c-&gt;c1=2Eks=2Etls_wrap_key);</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    buf_clear(&amp;c-&gt;c1=
=2Eks=2Etls_crypt_v2_wkc);</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    free_buf(&amp;c-&gt;c1=2Eks=2Etls_crypt_v2_wkc);</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    secure_memzero(&amp;c-&gt;c1=2E=
ks=2Eoriginal_wrap_keydata, sizeof(c-&gt;c1=2Eks=2Eoriginal_wrap_keydata));=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+/* Send t its probe, under a fresh random request_id: th=
e probe request TLV,</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+ * wrapped like any other control channel packet=2E */</span><br><span> st=
atic bool</span><br><span> probe_send(struct probe_run *run, struct probe_t=
arget *t)</span><br><span> {</span><br><span>@@ -172,20 +220,24 @@</span><b=
r><span>     {</span><br><span>         return false; /* see probe_sockets_=
open() */</span><br><span>     }</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-    struct buffer probe;</span><br><span style=3D"color: hsl(0, =
100%, 40%);">-    buf_set_write(&amp;probe, run-&gt;packet, sizeof(run-&gt;=
packet));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct=
 buffer payload;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 buf_set_write(&amp;payload, run-&gt;payload, sizeof(run-&gt;payload));</sp=
an><br><span>     if (!rand_bytes((uint8_t *)&amp;t-&gt;request_id, sizeof(=
t-&gt;request_id)))</span><br><span>     {</span><br><span>         msg(D_L=
OW, &quot;server-probe: no randomness available for a probe&quot;);</span><=
br><span>         return false;</span><br><span>     }</span><br><span>    =
 run-&gt;req=2Erequest_id =3D t-&gt;request_id;</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-    /* the packet is fixed-size, so its length is=
 the constant PROBE_PACKET_LEN */</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-    if (!buf_write_u8(&amp;probe, (uint8_t)(P_CONTROL_V2 &lt;&l=
t; P_OPCODE_SHIFT))</span><br><span style=3D"color: hsl(0, 100%, 40%);">-  =
      || !session_id_write(&amp;run-&gt;client_sid, &amp;probe) || !probe_r=
equest_write(&amp;probe, &amp;run-&gt;req)</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-        || BLEN(&amp;probe) !=3D (int)PROBE_PACKET_LEN=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        || sendto(sd,=
 (const char *)BPTR(&amp;probe), PROBE_PACKET_LEN, 0,</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-                  (const struct sockaddr *)=
&amp;t-&gt;dest, t-&gt;destlen)</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    if (!probe_request_write(&amp;payload, &amp;run-&gt;req))</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+        return false;</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    /* probe points into run-&gt;tas and is val=
id until the next wrap */</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    struct buffer probe =3D tls_wrap_control_v2_standalone(&amp;run-&=
gt;tas-&gt;tls_wrap, run-&gt;tas,</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+                                                         &amp=
;run-&gt;client_sid, &amp;payload, run-&gt;opcode);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    if (BLEN(&amp;probe) =3D=3D 0</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+        || openvpn_sendto(s=
d, BPTR(&amp;probe), BLENZ(&amp;probe), 0, (const struct sockaddr *)&amp;t-=
&gt;dest,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+          =
                t-&gt;destlen)</span><br><span>                &lt; 0)</spa=
n><br><span>     {</span><br><span>         msg(D_LOW, &quot;server-probe: =
probe send failed&quot;);</span><br><span>@@ -299,8 +351,9 @@</span><br><sp=
an> {</span><br><span>     struct buffer buf;</span><br><span>     buf_set_=
read(&amp;buf, data, (size_t)len);</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    const struct link_socket_actual sender =3D { =2Edest =3D=
 *from };</span><br><span>     struct probe_reply reply;</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-    if (!probe_reply_from_packet(&amp;bu=
f, &amp;reply))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
if (!probe_reply_from_packet(&amp;buf, &amp;run-&gt;tas-&gt;tls_wrap, &amp;=
sender, &amp;reply))</span><br><span>     {</span><br><span>         return=
 0;</span><br><span>     }</span><br><span>@@ -489,8 +542,9 @@</span><br><s=
pan> void</span><br><span> client_probe_and_order_remotes(struct context *c=
)</span><br><span> {</span><br><span style=3D"color: hsl(0, 100%, 40%);">- =
   /* Probe only once, before the first connection attempt=2E */</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-    if (!c-&gt;options=2Eserver_=
probe || !c-&gt;first_time)</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    /* Probe only once, before the first connection attempt, and on=
ly as a</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     * TLS c=
lient: the probes are wrapped with its keys=2E */</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    if (!c-&gt;options=2Eserver_probe || !c-&=
gt;options=2Etls_client || !c-&gt;first_time)</span><br><span>     {</span>=
<br><span>         return;</span><br><span>     }</span><br><span>@@ -501,6=
 +555,29 @@</span><br><span>         return; /* nothing to choose between *=
/</span><br><span>     }</span><br><span> </span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    /* The probes are wrapped with one key, so all p=
robed remotes need it=2E */</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    const struct connection_entry *first =3D NULL;</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    for (int i =3D 0; i &lt; l-&gt;l=
en; i++)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+        const struct conn=
ection_entry *ce =3D l-&gt;array[i];</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+        if (!probe_eligible(ce))</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+            continue;</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+        }</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+        if (!first)</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+        {</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+            first =3D ce;</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+        }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
      else if (!probe_same_wrap(first, ce))</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+        {</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+            msg(M_INFO,</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+                &quot;server-probe: %s:%s has another --t=
ls-auth/--tls-crypt key than %s:%s;&quot;</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+                &quot; not probing, using configured =
order&quot;,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
         ce-&gt;remote, ce-&gt;remote_port, first-&gt;remote, first-&gt;rem=
ote_port);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+         =
   return;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        }=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+</span><br><span>     struct gc_a=
rena gc =3D gc_new();</span><br><span>     struct probe_run run =3D { =2Eso=
cks =3D gc_malloc(sizeof(*run=2Esocks) * (size_t)l-&gt;len, true, &amp;gc) =
};</span><br><span>     struct probe_target *targets =3D gc_malloc(sizeof(*=
targets) * (size_t)l-&gt;len, true, &amp;gc);</span><br><span>@@ -579,6 +65=
6,9 @@</span><br><span>         gc_free(&amp;gc);</span><br><span>         =
return;</span><br><span>     }</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    /* first is set: an opened socket means a remote to probe */=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    run=2Etas =3D p=
robe_wrap_init(c, first, &amp;gc);</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    run=2Eopcode =3D run=2Etas-&gt;tls_wrap=2Etls_crypt_v2_w=
kc ? P_CONTROL_WKC_V2 : P_CONTROL_V2;</span><br><span> </span><br><span>   =
  struct timeval start;</span><br><span>     openvpn_gettimeofday(&amp;star=
t, NULL);</span><br><span>@@ -588,6 +668,7 @@</span><br><span>     probe_wa=
ve(&amp;run, targets, results, l-&gt;len, c-&gt;sig);</span><br><span>     =
probe_timer_resolution_end(timer_raised);</span><br><span>     probe_socket=
s_close(&amp;run);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   probe_wrap_free(c, run=2Etas);</span><br><span>     if (c-&gt;sig-&gt;si=
gnal_received)</span><br><span>     {</span><br><span>         gc_free(&amp=
;gc);</span><br><span>diff --git a/src/openvpn/socket=2Eh b/src/openvpn/soc=
ket=2Eh</span><br><span>index 75f8191=2E=2Eadb2f6c 100644</span><br><span>-=
-- a/src/openvpn/socket=2Eh</span><br><span>+++ b/src/openvpn/socket=2Eh</s=
pan><br><span>@@ -327,6 +327,14 @@</span><br><span>     return send(sockfd,=
 buf, (int)len, flags);</span><br><span> }</span><br><span> </span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+static inline ssize_t</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+openvpn_sendto(socket_descriptor=
_t sockfd, const void *buf, size_t len, int flags,</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+               const struct sockaddr *to, so=
cklen_t tolen)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    ASSERT(len &lt;=3D =
INT_MAX);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    return=
 sendto(sockfd, buf, (int)len, flags, to, tolen);</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+</span><br><span> static inline int</span><br><span> openvpn_bi=
nd(socket_descriptor_t sockfd, const struct sockaddr *addr, size_t addrlen)=
</span><br><span> {</span><br><span>@@ -341,6 +349,8 @@</span><br><span>   =
  select(nfds, readfds, writefds, exceptfds, timeout)</span><br><span> #def=
ine openvpn_send(sockfd, buf, len, flags) send(sockfd, buf, len, flags)</sp=
an><br><span> #define openvpn_bind(sockfd, addr, addrlen)   bind(sockfd, ad=
dr, addrlen)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#define=
 openvpn_sendto(sockfd, buf, len, flags, to, tolen) \</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    sendto(sockfd, buf, len, flags, to, t=
olen)</span><br><span> </span><br><span> #endif /* ifdef _WIN32 */</span><b=
r><span> </span><br><span>diff --git a/src/openvpn/ssl_pkt=2Ec b/src/openvp=
n/ssl_pkt=2Ec</span><br><span>index 80e365e=2E=2Ef42bbea 100644</span><br><=
span>--- a/src/openvpn/ssl_pkt=2Ec</span><br><span>+++ b/src/openvpn/ssl_pk=
t=2Ec</span><br><span>@@ -152,7 +152,8 @@</span><br><span>         }</span>=
<br><span> </span><br><span>         if ((header &gt;&gt; P_OPCODE_SHIFT) =
=3D=3D P_CONTROL_HARD_RESET_CLIENT_V3</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-            || (header &gt;&gt; P_OPCODE_SHIFT) =3D=3D P_CO=
NTROL_WKC_V1)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
      || (header &gt;&gt; P_OPCODE_SHIFT) =3D=3D P_CONTROL_WKC_V1</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+            || (header &gt;&g=
t; P_OPCODE_SHIFT) =3D=3D P_CONTROL_WKC_V2)</span><br><span>         {</spa=
n><br><span>             if (!ctx-&gt;tls_crypt_v2_wkc || !buf_copy(&amp;ct=
x-&gt;work, ctx-&gt;tls_crypt_v2_wkc))</span><br><span>             {</span=
><br><span>@@ -207,7 +208,8 @@</span><br><span>     bool ret =3D false;</sp=
an><br><span> </span><br><span>     const uint8_t opcode =3D *(BPTR(buf)) &=
gt;&gt; P_OPCODE_SHIFT;</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-    if ((opcode =3D=3D P_CONTROL_HARD_RESET_CLIENT_V3 || opcode =3D=3D P_=
CONTROL_WKC_V1)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
if ((opcode =3D=3D P_CONTROL_HARD_RESET_CLIENT_V3 || opcode =3D=3D P_CONTRO=
L_WKC_V1</span><br><span style=3D"color: hsl(120, 100%, 40%);">+         ||=
 opcode =3D=3D P_CONTROL_WKC_V2)</span><br><span>         &amp;&amp; !tls_c=
rypt_v2_extract_client_key(buf, ctx, opt))</span><br><span>     {</span><br=
><span>         msg(D_TLS_ERRORS, &quot;TLS Error: can not extract tls-cryp=
t-v2 client key from %s&quot;,</span><br><span>@@ -323,7 +325,7 @@</span><b=
r><span>     /* Allow only the reset packet or the first packet of the actu=
al handshake=2E */</span><br><span>     if (op !=3D P_CONTROL_HARD_RESET_CL=
IENT_V2 &amp;&amp; op !=3D P_CONTROL_HARD_RESET_CLIENT_V3</span><br><span> =
        &amp;&amp; op !=3D P_CONTROL_V1 &amp;&amp; op !=3D P_CONTROL_WKC_V1=
 &amp;&amp; op !=3D P_ACK_V1</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-        &amp;&amp; op !=3D P_CONTROL_V2)</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+        &amp;&amp; op !=3D P_CONTROL_V2 &amp;&a=
mp; op !=3D P_CONTROL_WKC_V2)</span><br><span>     {</span><br><span>      =
   /*</span><br><span>          * This can occur due to bogus data or DoS p=
ackets=2E</span><br><span>@@ -398,8 +400,9 @@</span><br><span>     {</span>=
<br><span>         return VERDICT_VALID_WKC_V1;</span><br><span>     }</spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">-    else if (op =3D=3D P_C=
ONTROL_V2)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    else =
if (op =3D=3D P_CONTROL_V2 || op =3D=3D P_CONTROL_WKC_V2)</span><br><span> =
    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        /* rea=
d_control_auth() has taken the WKc off, so both are alike now */</span><br>=
<span>         return VERDICT_VALID_CONTROL_V2;</span><br><span>     }</spa=
n><br><span>     else</span><br><span>@@ -457,8 +460,11 @@</span><br><span>=
 </span><br><span> struct buffer</span><br><span> tls_wrap_control_v2_stand=
alone(struct tls_wrap_ctx *ctx, const struct tls_auth_standalone *tas,</spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">-                          =
     const struct session_id *own_sid, const struct buffer *payload)</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+                          =
     const struct session_id *own_sid, const struct buffer *payload,</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+                          =
     int opcode)</span><br><span> {</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    ASSERT(opcode =3D=3D P_CONTROL_V2 || opcode =3D=3D P_CO=
NTROL_WKC_V2);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</spa=
n><br><span>     /* Copy buffer here to point at the same data but allow tl=
s_wrap_control</span><br><span>      * to potentially change buf to point t=
o another buffer without</span><br><span>      * modifying the buffer in ta=
s */</span><br><span>@@ -469,7 +475,7 @@</span><br><span>      * array and =
no message id, so the payload goes in as it is=2E */</span><br><span>     A=
SSERT(buf_copy(&amp;buf, payload));</span><br><span> </span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-    uint8_t header =3D (uint8_t)(P_CONTROL_=
V2 &lt;&lt; P_OPCODE_SHIFT);</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    uint8_t header =3D (uint8_t)(opcode &lt;&lt; P_OPCODE_SHIFT);<=
/span><br><span> </span><br><span>     /* Add tls-auth/tls-crypt wrapping, =
this might replace buf with</span><br><span>      * ctx-&gt;work */</span><=
br><span>diff --git a/src/openvpn/ssl_pkt=2Eh b/src/openvpn/ssl_pkt=2Eh</sp=
an><br><span>index d5973691=2E=2E15ff41b 100644</span><br><span>--- a/src/o=
penvpn/ssl_pkt=2Eh</span><br><span>+++ b/src/openvpn/ssl_pkt=2Eh</span><br>=
<span>@@ -270,12 +270,14 @@</span><br><span>  * @param tas       standalone=
 auth context, providing the work buffer</span><br><span>  * @param own_sid=
   the session id to send as ours</span><br><span>  * @param payload   the =
TLVs to wrap</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * @par=
am opcode    P_CONTROL_V2, or P_CONTROL_WKC_V2 to append the</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+ *                  tls-crypt-v2 c=
lient key of ctx</span><br><span>  * @return          the wrapped packet, r=
eady to send</span><br><span>  */</span><br><span> struct buffer tls_wrap_c=
ontrol_v2_standalone(struct tls_wrap_ctx *ctx,</span><br><span>            =
                                  const struct tls_auth_standalone *tas,</s=
pan><br><span>                                              const struct se=
ssion_id *own_sid,</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   =
                                          const struct buffer *payload);</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+                      =
                       const struct buffer *payload, int opcode);</span><br=
><span> </span><br><span> </span><br><span> /**</span><br><span>diff --git =
a/tests/unit_tests/openvpn/test_pkt=2Ec b/tests/unit_tests/openvpn/test_pkt=
=2Ec</span><br><span>index 8b5bc22=2E=2Ecc14ba3 100644</span><br><span>--- =
a/tests/unit_tests/openvpn/test_pkt=2Ec</span><br><span>+++ b/tests/unit_te=
sts/openvpn/test_pkt=2Ec</span><br><span>@@ -807,8 +807,8 @@</span><br><spa=
n> </span><br><span>     /* Client side: opcode, session id and the wrappin=
g around the bare TLVs,</span><br><span>      * with none of the reliabilit=
y layer&#39;s fields=2E */</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-    struct buffer buf =3D</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-        tls_wrap_control_v2_standalone(&amp;tas_client-&gt;tls_wra=
p, tas_client, &amp;sid, &amp;payload);</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    struct buffer buf =3D tls_wrap_control_v2_standalon=
e(&amp;tas_client-&gt;tls_wrap, tas_client, &amp;sid,</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+                                         =
              &amp;payload, P_CONTROL_V2);</span><br><span>     assert_int_=
equal((BPTR(&amp;buf))[0] &gt;&gt; P_OPCODE_SHIFT, P_CONTROL_V2);</span><br=
><span> </span><br><span>     /* Server side: the stateless path must take =
the opcode, verify the</span><br><span>@@ -844,9 +844,137 @@</span><br><spa=
n>         free_buf(&amp;copy);</span><br><span>     }</span><br><span> </s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* The reply, wrap=
ped as send_probe_reply() does, is read by the client</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+     * through its own side of the wrappi=
ng=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct =
tls_wrap_ctx server_wrap =3D tas_server-&gt;tls_wrap;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    reset_packet_id_send(&amp;server_wrap=
=2Eopt=2Epacket_id=2Esend);</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    const struct probe_reply reply =3D { =2Erequest_id =3D req=2Ere=
quest_id, =2Epriority =3D 7 };</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    buf_reset_len(&amp;payload);</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    assert_true(probe_reply_write(&amp;payload, &am=
p;reply));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    buf =
=3D tls_wrap_control_v2_standalone(&amp;server_wrap, tas_server, &amp;sid, =
&amp;payload, P_CONTROL_V2);</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    struct probe_reply got_reply =3D { 0 };</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    assert_true(probe_reply_from_packet(&=
amp;buf, &amp;tas_client-&gt;tls_wrap, NULL, &amp;got_reply));</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    assert_true(got_reply=2Erequ=
est_id =3D=3D reply=2Erequest_id);</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    assert_int_equal(got_reply=2Epriority, 7);</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    /* and an altered reply is not taken */</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    if (tas_server-&gt;tls_w=
rap=2Emode !=3D TLS_WRAP_NONE)</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
     buf =3D tls_wrap_control_v2_standalone(&amp;server_wrap, tas_server, &=
amp;sid, &amp;payload,</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+                                             P_CONTROL_V2);</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+        (BPTR(&amp;buf))[BLEN(&a=
mp;buf) - 1] ^=3D 0xff;</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+        assert_false(probe_reply_from_packet(&amp;buf, &amp;tas_client-=
&gt;tls_wrap, NULL, &amp;got_reply));</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+</span><br><span>     free_buf(&amp;payload);</span><br><span> }</span>=
<br><span> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* A tls=
-crypt-v2 key pair: the client key is wrapped with the server key */</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+static const char tls_cryp=
t_v2_server_key[] =3D</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    &quot;-----BEGIN OpenVPN tls-crypt-v2 server key-----\n&quot;</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    &quot;7LVw2uhDG1Aa/Yioa=
x0M+23C2g2Pxd0X8oC/PUFkMvj0CTXsYqfdRVjGGhFSE2hB\n&quot;</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    &quot;5MF8mUHepOGiP7EL3O5qbDH0NqFqB=
bruIpg6K6ihI78jYT+IE9sVQ39+Up92x9fm\n&quot;</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    &quot;zW8+SP2h5N25TCw8lJvw1ILlcfvREhtIpqDaYzib1=
k0=3D\n&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    &q=
uot;-----END OpenVPN tls-crypt-v2 server key-----\n&quot;;</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+static const char tls_crypt_v2_client_key[] =3D</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    &quot;-----BEGIN OpenVP=
N tls-crypt-v2 client key-----\n&quot;</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    &quot;ySQZUrhTuChXyVuXV9FELQ5c5zprMOXeydGvUiB07eRxPW=
uGZxHLTP6tDEkBtPRQ\n&quot;</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    &quot;3DP4ky7AjPGUiUTkfOxMiNI/VFOW8dZHiYYmJenfccthunY2VrgM6Yh0dt=
/0awg+\n&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    &=
quot;b+Q8dqLozlViK3+5i0rz2iMkSjLPAY8knhvdKEK+2XDZTP4xv+qHqR823+UFJxnD\n&quo=
t;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    &quot;IoVNxdT=
S8N/ao7qvCrmVI1aIitowTC8f6uongW/zoD5kC7P3NX6LnXcct2hYqvjz\n&quot;</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    &quot;u9yqZWZKS3JRGpNLfkH=
ydOpwYmrpL5ypjxPJn7hTATegK2Rrnn/T+TGFv1wUyP2U\n&quot;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    &quot;5bhDvh1JBkyY/f9gTuMM4GKg9C6X1P1=
Ppvm4LH2JxxVZyaHpe4H741ToR8bsW3gE\n&quot;</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    &quot;Pzv5NSbWd6RiCB+Ys+BkxnwJUOaIG/mgqE8NBHPFUNk=
6yQ0x9l4kCpokzGUw4LcI\n&quot;</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    &quot;i2+6lDaT8kaYVZ1PhDzU5TJueGfcxIhiY8wVytWkntTqzbOMe3YwP3O=
XWM8tObcS\n&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  &quot;FA9x5foYlPO3F1TsDCd08C1Ve3+Hj9xcsqMs1UlH9gVljATZ2VAJ4u+NPnOjH2Nf\n&=
quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    &quot;UiGq=
60MuXNdlRzBLfe/xluM8CjD69tPvwbvKOV+w4mIPvqRV6H4Pc2NhRqsI+8Ss\n&quot;</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    &quot;opreodq58+Lkp6ch=
IDKat7rJEY+xdG7exAIjXX5GHGPO3QZhnwXvhJLCu3EH8x4j\n&quot;</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    &quot;R8v0hKKtxOWJO0/wZPxB07TOqTTk=
te19wQEr\n&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 &quot;-----END OpenVPN tls-crypt-v2 client key-----\n&quot;;</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+/* A tls-crypt-v2 client probes with P_CONTROL_WKC_V=
2=2E The server gets the</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+ * client key from the WKc, takes the probe and answers it with that k=
ey,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * which the cli=
ent can read=2E A probe with a damaged WKc is dropped=2E */</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+static void</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+test_control_wkc_v2_roundtrip(void **ut_s=
tate)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    struct frame frame =3D { =2E=
buf =3D { =2Eheadroom =3D 200, =2Epayload_size =3D 1400 }, 0 };</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    struct link_socket_actual f=
rom =3D { 0 };</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    s=
truct session_id sid =3D { { 1, 2, 3, 4, 5, 6, 7, 8 } };</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    now =3D 0x22446688;</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    /* the client, as probe_wrap_init() sets it up */=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct tls_auth=
_standalone tas_client =3D { =2Eframe =3D frame };</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    struct buffer wkc =3D { 0 };</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    tas_client=2Etls_wrap=2Emod=
e =3D TLS_WRAP_CRYPT;</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    tas_client=2Etls_wrap=2Eopt=2Eflags |=3D (CO_IGNORE_PACKET_ID | CO_PA=
CKET_ID_LONG_FORM);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    tls_crypt_v2_init_client_key(&amp;tas_client=2Etls_wrap=2Eopt=2Ekey_ctx=
_bi,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+               =
                  &amp;tas_client=2Etls_wrap=2Eoriginal_wrap_keydata, &amp;=
wkc,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+               =
                  tls_crypt_v2_client_key, true);</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    tas_client=2Etls_wrap=2Etls_crypt_v2_wkc =
=3D &amp;wkc;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    ta=
s_client=2Etls_wrap=2Ework =3D alloc_buf(1600);</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    tas_client=2Eworkbuf =3D alloc_buf(1600);</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    packet_id_init(&a=
mp;tas_client=2Etls_wrap=2Eopt=2Epacket_id, 5, 5, &quot;UNITTEST&quot;, 0);=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    /* the server: no wrapping of its =
own, only the server key */</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    struct tls_auth_standalone tas_server =3D { =2Eframe =3D frame =
};</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    tas_server=2E=
tls_wrap=2Eopt=2Eflags |=3D CO_IGNORE_PACKET_ID;</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    tls_crypt_v2_init_server_key(&amp;tas_serv=
er=2Etls_wrap=2Etls_crypt_v2_server_key, true,</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+                                 tls_crypt_v2_se=
rver_key, true);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 tas_server=2Etls_wrap=2Ework =3D alloc_buf(1600);</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    tas_server=2Eworkbuf =3D alloc_buf(1600)=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    packet_id_init=
(&amp;tas_server=2Etls_wrap=2Eopt=2Epacket_id, 5, 5, &quot;UNITTEST&quot;, =
0);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    const struct probe_request req =
=3D { =2Erequest_id =3D 0x1122334455667788ULL,</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+                                       =2Etimest=
amp =3D 0x22446688 };</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    struct buffer payload =3D alloc_buf(64);</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    assert_true(probe_request_write(&amp;payload=
, &amp;req));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    st=
ruct buffer buf =3D tls_wrap_control_v2_standalone(&amp;tas_client=2Etls_wr=
ap, &amp;tas_client, &amp;sid,</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+                                                       &amp;payl=
oad, P_CONTROL_WKC_V2);</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    assert_int_equal((BPTR(&amp;buf))[0] &gt;&gt; P_OPCODE_SHIFT, P_CON=
TROL_WKC_V2);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct tls_pre_decryp=
t_state state =3D { 0 };</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    assert_int_equal(tls_pre_decrypt_lite(&amp;tas_server, &amp;state,=
 &amp;from, &amp;buf),</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+                     VERDICT_VALID_CONTROL_V2);</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    assert_true(state=2Etls_wrap_tmp=2Eclean=
up_key_ctx);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    str=
uct probe_request got =3D { 0 };</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    assert_int_equal(probe_request_check(&amp;state=2Enewbuf, =
req=2Etimestamp, 30, &amp;got), PROBE_OK);</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    assert_true(got=2Erequest_id =3D=3D req=2Ereques=
t_id);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    /* the reply, as send_probe_=
reply() wraps it */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    reset_packet_id_send(&amp;state=2Etls_wrap_tmp=2Eopt=2Epacket_id=2Esend=
);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    state=2Etls_w=
rap_tmp=2Eopt=2Epacket_id=2Erec=2Einitialized =3D true;</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    const struct probe_reply reply =3D =
{ =2Erequest_id =3D req=2Erequest_id, =2Epriority =3D 7 };</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    buf_reset_len(&amp;payload);</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_true(probe_r=
eply_write(&amp;payload, &amp;reply));</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    buf =3D tls_wrap_control_v2_standalone(&amp;state=2E=
tls_wrap_tmp, &amp;tas_server, &amp;sid, &amp;payload,</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+                                        =
 P_CONTROL_V2);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
struct probe_reply got_reply =3D { 0 };</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    assert_true(probe_reply_from_packet(&amp;buf, &amp;=
tas_client=2Etls_wrap, NULL, &amp;got_reply));</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    assert_true(got_reply=2Erequest_id =3D=3D re=
ply=2Erequest_id);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   assert_int_equal(got_reply=2Epriority, 7);</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    free_tls_pre_decrypt_state(&amp;state);</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    /* a damaged WKc */</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    buf_reset_len(&amp;payload);</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_true(probe_reque=
st_write(&amp;payload, &amp;req));</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    buf =3D tls_wrap_control_v2_standalone(&amp;tas_client=
=2Etls_wrap, &amp;tas_client, &amp;sid, &amp;payload,</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+                                         =
P_CONTROL_WKC_V2);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   (BPTR(&amp;buf))[BLEN(&amp;buf) - BLEN(&amp;wkc) / 2] ^=3D 0xff;</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    CLEAR(state);</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(tls_pre_=
decrypt_lite(&amp;tas_server, &amp;state, &amp;from, &amp;buf), VERDICT_INV=
ALID);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    free_tls_=
pre_decrypt_state(&amp;state);</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    free=
_buf(&amp;payload);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    free_buf(&amp;wkc);</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    free_key_ctx(&amp;tas_server=2Etls_wrap=2Etls_crypt_v2_server_key);=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    packet_id_free(=
&amp;tas_client=2Etls_wrap=2Eopt=2Epacket_id);</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    packet_id_free(&amp;tas_server=2Etls_wrap=2E=
opt=2Epacket_id);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  free_tas(&amp;tas_client);</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    free_tas(&amp;tas_server);</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+</span><br><span> static void</span><br><span> test_control_v2_standalone=
_plain(void **ut_state)</span><br><span> {</span><br><span>@@ -889,11 +1017=
,14 @@</span><br><span>     tas_server=2Eframe =3D frame;</span><br><span> =
    tas_client=2Eframe =3D frame;</span><br><span>     packet_id_init(&amp;=
tas_client=2Etls_wrap=2Eopt=2Epacket_id, 5, 5, &quot;UNITTEST&quot;, 0);</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* for wrapping th=
e reply, as tls_auth_standalone_init() sets up */</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    packet_id_init(&amp;tas_server=2Etls_wrap=
=2Eopt=2Epacket_id, 5, 5, &quot;UNITTEST&quot;, 0);</span><br><span> </span=
><br><span>     now =3D 0x22446688;</span><br><span>     control_v2_standal=
one_roundtrip(&amp;tas_client, &amp;tas_server);</span><br><span> </span><b=
r><span>     packet_id_free(&amp;tas_client=2Etls_wrap=2Eopt=2Epacket_id);<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    packet_id_free(&=
amp;tas_server=2Etls_wrap=2Eopt=2Epacket_id);</span><br><span>     free_tas=
(&amp;tas_client);</span><br><span>     free_tas(&amp;tas_server);</span><b=
r><span> }</span><br><span>@@ -953,6 +1084,7 @@</span><br><span>         cm=
ocka_unit_test(test_control_v2_standalone_plain),</span><br><span>         =
cmocka_unit_test(test_control_v2_standalone_tls_auth),</span><br><span>    =
     cmocka_unit_test(test_control_v2_standalone_tls_crypt),</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+        cmocka_unit_test(test_cont=
rol_wkc_v2_roundtrip),</span><br><span>         cmocka_unit_test(test_extra=
ct_control_message),</span><br><span>         cmocka_unit_test(test_tlv_wri=
te_u16_wire_format),</span><br><span>         cmocka_unit_test(test_tlv_hea=
der_roundtrip),</span><br><span>diff --git a/tests/unit_tests/openvpn/test_=
probe=2Ec b/tests/unit_tests/openvpn/test_probe=2Ec</span><br><span>index 0=
00b73f=2E=2E7c94241 100644</span><br><span>--- a/tests/unit_tests/openvpn/t=
est_probe=2Ec</span><br><span>+++ b/tests/unit_tests/openvpn/test_probe=2Ec=
</span><br><span>@@ -703,9 +703,10 @@</span><br><span> {</span><br><span>  =
   struct gc_arena gc =3D gc_new();</span><br><span>     struct probe_reply=
 out =3D { 0 };</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
const struct tls_wrap_ctx wrap =3D { =2Emode =3D TLS_WRAP_NONE };</span><br=
><span> </span><br><span>     struct buffer buf =3D reply_packet(P_CONTROL_=
V2, 1003, &amp;gc);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-  =
  assert_true(probe_reply_from_packet(&amp;buf, &amp;out));</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    assert_true(probe_reply_from_pa=
cket(&amp;buf, &amp;wrap, NULL, &amp;out));</span><br><span>     assert_tru=
e(out=2Erequest_id =3D=3D 1003);</span><br><span>     assert_int_equal(out=
=2Epriority, 3);</span><br><span> </span><br><span>@@ -718,13 +719,14 @@</s=
pan><br><span> {</span><br><span>     struct gc_arena gc =3D gc_new();</spa=
n><br><span>     struct probe_reply out =3D { 0 };</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    const struct tls_wrap_ctx wrap =3D { =2E=
mode =3D TLS_WRAP_NONE };</span><br><span> </span><br><span>     struct buf=
fer buf =3D reply_packet(P_CONTROL_V1, 1000, &amp;gc);</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-    assert_false(probe_reply_from_packet(&=
amp;buf, &amp;out));</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    assert_false(probe_reply_from_packet(&amp;buf, &amp;wrap, NULL, &amp;o=
ut));</span><br><span> </span><br><span>     buf =3D reply_packet(P_CONTROL=
_V2, 1000, &amp;gc);</span><br><span>     buf=2Elen =3D (int)SID_SIZE; /* o=
pcode and all but one session id byte */</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-    assert_false(probe_reply_from_packet(&amp;buf, &amp;=
out));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_fa=
lse(probe_reply_from_packet(&amp;buf, &amp;wrap, NULL, &amp;out));</span><b=
r><span> </span><br><span>     gc_free(&amp;gc);</span><br><span> }</span><=
br></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/open=
vpn/+/1750?usp=3Demail">change 1750</a>=2E To unsubscribe, or for help writ=
ing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?=
usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2E=
org/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://sch=
ema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenv=
pn=2Enet/c/openvpn/+/1750?usp=3Demail"/><meta itemprop=3D"name" content=3D"=
View Change"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType=
: newpatchset </div>
<div style=3D"display:none"> Gerrit-Project: openvpn <=
/div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div style=
=3D"display:none"> Gerrit-Change-Id: I1f9d7b5a5ec19bf77c0c212795f583c5ba4c0=
3ac </div>
<div style=3D"display:none"> Gerrit-Change-Number: 1750 </div>
<=
div style=3D"display:none"> Gerrit-PatchSet: 31 </div>
<div style=3D"displa=
y:none"> Gerrit-Owner: Lev Stipakov &lt;lstipakov@gmail=2Ecom&gt; </div>
<d=
iv style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@r=
fc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Ralf =
Lici &lt;ralf@mandelbit=2Ecom&gt; </div>
<div style=3D"display:none"> Gerri=
t-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
=
<div style=3D"display:none"> Gerrit-Attention: Ralf Lici &lt;ralf@mandelbit=
=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Lev Stipak=
ov &lt;lstipakov@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit=
-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>

</body>=
</html>
--Xw4XSs1itfs=--


--===============5042870023842000670==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============5042870023842000670==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============5042870023842000670==--

