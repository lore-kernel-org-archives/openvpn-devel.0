Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9FAB606A32F
	for <openvpn-devel@archiver.kernel.org>; Wed,  9 Dec 2026 16:08:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=ScEB0QBj;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=axPdpiB8;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Te4MB8QA;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=NfFS2XTk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=VoLIHgjH51IK4ZKwH6Fg7gnXAOuwKaoQYrWBB0YJ/5Y=; b=ScEB0QBjv6mlwVSSHHnSC8Fxcz
	snGHYgPDM2EWBWwmpQpQt3iDuJvGEGwhC4UxAj5VnyoC1zlS1gqJsPT3s796PCs/wxyRQuM5N2Zn0
	CuoeplAEdWwSq7DNmY8FcsGb8MwTwkGmYlhBbJgtwRu5ggvY1ONgMbzbiaj0UCIrmSJQ=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xbKDS-000000003YU-2jWq;
	Wed, 09 Dec 2026 16:08:26 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xbKDO-000000003Xq-1WsR
 for openvpn-devel@lists.sourceforge.net;
 Wed, 09 Dec 2026 16:08:22 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=hfozRxikUUzBYSaRUaD6a3hq1dTFtjR+jCSBPqagvME=; b=axPdpiB8zFfGZlV1g+ODKRPLld
 k6YPWwsSsP6S27OHcPnat3/Tyb2Tgp6Q4nNucs7ibJk/GoWlDz3mFMjyktj945WdJOEduDDeMMIrs
 qDYsy5R0DFNX4TCHWcbnYmIsZjX1J66cEe7dYJFF1xziFkxMJOApDV9vOUFttwZTvSqs=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=hfozRxikUUzBYSaRUaD6a3hq1dTFtjR+jCSBPqagvME=; b=Te4MB8QAKVjIQtSNu4xQ+B7JCs
 yMGmgUH3MegsffAVuH8N7FCpcDPc6Mfqwp8zxGawrmXaCMD1PXQJ626EJYQdF5E319Ew0N8X4usEs
 q1xcB7KjEujGyNS7wYxjCyY+Ihd49kHZb7ojF2lS4NB7Q/Bhx8r56ppixtFEZgk9I8VY=;
Received: from mail-wr1-f49.google.com ([209.85.221.49])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xbKCy-000000008LP-1nQy for openvpn-devel@lists.sourceforge.net;
 Wed, 09 Dec 2026 16:07:59 +0000
Received: by mail-wr1-f49.google.com with SMTP id
 ffacd0b85a97d-48dfc0421d9so827954f8f.1
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 09 Dec 2026 08:07:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796832470; x=1797437270; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=hfozRxikUUzBYSaRUaD6a3hq1dTFtjR+jCSBPqagvME=;
 b=NfFS2XTkCa2K3Cd2GBxXNrQi83pbAiuDTj9UQvsUsot2RHJi1y7A5pPw+dHyr+49SR
 3WY7Fa+ctVn+zERyew/piwOwrYei4wgefouPircwnupvxY/Sc/lSRnuUkhPJE0KZqcaN
 qQ/3uOCspggYvKeYqIP+5bm/wEow21UoybE5l5kiYCpoYQ9VrPJP4i/U9b8q3enVXtLI
 +md6VwsDf32cnpo71bbt61XPfz1aaXEBaups3WFV8cm5dop6LfSBrHwKbLeNMk1pzUVc
 s7QKYyW4WS8R1yRzyicdyL8OuX5pLizcXDTtLI/z2Qe5sqv5nUmxbs9mvwpwalBYRFoo
 NJuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796832470; x=1797437270;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=hfozRxikUUzBYSaRUaD6a3hq1dTFtjR+jCSBPqagvME=;
 b=m7iDr5zOcJEJD+9yAJle5dL7vm8q3AqBa7bRDm7PByJaOIRvKPHL87+m73wAhO+KBE
 iQy4pkf8lhaLruCpyozkXVo3i8m7tHzLh6W0rRJ3U2K2acGCIyyjW7hzytfdQM3433Rj
 QEZK404lXrDKe7jWXrEaae5J5CC5LuqgIZkk2EAPI0eIgA2oy9pWZb0gdMXxnslRBTtR
 KA6dDM/YbhDzti+bDmuqgzwUbDKhzdl5o/CRzIEDgPMsmXAp0TaJhEni2yu3LohlFM4a
 jeRioHlqtRPxhb7+vxxd/kj5BCko3PURP0m0yUTvAxW50ztK4VWf1o2MFsa/grC3kQsa
 zpPw==
X-Forwarded-Encrypted: i=1;
 AL+hErH4Y8SfPB53n6FqT711zSJ2tWnRRfBGfoTuRWZZBjPgWYUcyzFqGS/zeO6k8AZSUN3zHvsLqp2MUoN/U/vV@lists.sourceforge.net
X-Gm-Message-State: AB4q+uGJK9K4wavqM9Ut4PN+1o9pxbnAW9tgVymrPpKnCbs2Mgt93CX5
 vqomqwsowgcIyD6+/M8KIU5Z7NtTgP4J1McOi/xrjcU09gwAOHjKGyJopmfzlGfj1cpcIk6PaZv
 Dn7DoiKlW0GcjoCr1xRcaUS/8iTR6jg+licgPrPcU9cndxGT+2IZaE2ncFXstu1XGF/52
X-Gm-Gg: AZFdTZe7R0W52XQpOSCPdr8U3Fnieic3kPpshcrDi7tNQ6vPFW4SDqT650hqHHeAUEl
 6oxW8Y8lyJzLgViB4cC0HpPq2kpU6oCjJyMf84cqOuuqQ7m8e0qEdLqPpUyeBW1cCmiheV0OC8m
 dXXdeF6x1bqy4TgU1W1jQyRWj3vHqLgF2eHS4ibNBSNqVeR2XBBcoIZat4O2p1dwZbR80cP0ICt
 bH6UKr7it20gGpVdKNQofMWetjBGQX/0qRIhUKgVMkyaY4TsP6J2Do92nk3fRZsNfI8XGkSWvsG
 d+xRY7fAzy+i4HuN/nnld1GaBM3ufcFn8RqyQveOMncwEMMFnEjZwPx9sblnpVyPK3MJBJ1HcT3
 2juanxWDHf63lwa0fLHFcdalCJ55/lH3tzGs9uMt2WFEmUT5/fmUtZjc+jj3oKDp1VqTGZ0awP/
 M2a1hTEEGucXk0VnMOGQl9PM9+QJB+3I8lh83TjZXwSjMzLYDV2x7QpggQA0JTgmNQUB3aVhvhB
 86H1K17Px+e/paKLBGZS0kVK7lsex8gKCRYoC5RV1KeRwWdHD+2xDIsBn4GM5Km85vvPIuV7j9V
 i7zM/SlwVrUKAulI+6XXohEJ2C5mTChMvyq7zIR/SCI/I/hjokipxvXG9XxKkndBSEjJ5DZaOf+
 i6xIrXz+WuRv6pir/daJ89mOpVRRBhCVDDXUn/QudGHEXxoycumGCMsHAM0B+z8m37H4xtzF2Di
 Bgzam7STl8OD55V6s+yXr2YRsG9oehU36DsQg=
X-Received: by 2002:adf:e18d:0:b0:4a5:33ad:8724 with SMTP id
 ffacd0b85a97d-4e03a35b443mr5776400f8f.0.1796832469374; 
 Wed, 09 Dec 2026 08:07:49 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e027be57c3sm6653988f8f.20.2026.12.09.08.07.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 08:07:49 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 9 Dec 2026 16:07:48 +0000
To: Lev Stipakov <lstipakov@gmail.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: merged
X-Gerrit-PatchSet: 35
X-Gerrit-Change-Id: I930d3789e0313aa0c3bc51ee5fd1d108343d59f0
X-Gerrit-Change-Number: 1744
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/1744?usp=email>
X-Gerrit-Commit: 501744cdd20b45bd51910085484264ed6e113710
In-Reply-To: <gerrit.1782719911000.I930d3789e0313aa0c3bc51ee5fd1d108343d59f0@gerrit.openvpn.net>
References: <gerrit.1782719911000.I930d3789e0313aa0c3bc51ee5fd1d108343d59f0@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzgyNzE5OTExMDAwLkk5MzBkMzc4OWUwMzEzYWEwYzNiYzUxZWU1ZmQxZDEwODM0M2Q1OWYwQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <320fa9403ca7aca2525d46eb0ae0aadbe08c91c0-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xbKCy-000000008LP-1nQy
Subject: [Openvpn-devel] [L] Change in openvpn[master]: probe: Answer probe
 requests on the server (P_CONTROL_V2)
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
Reply-To: gert@greenie.muc.de, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net, ralf@mandelbit.com, frank@lichtenheld.com,
 steffan@karger.me, lstipakov@gmail.com
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============7711858947661826341=="
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7711858947661826341==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="JO6VSJ4HQfQ="; charset=UTF-8

--JO6VSJ4HQfQ=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has submitted this change=2E ( https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/1744?usp=3Demail )

Change subject: probe: Answer probe request=
s on the server (P_CONTROL_V2)
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E

probe: Answer probe requests on the server (P_CONTROL_V=
2)

Let a --mode server UDP listener answer a server probe without creating=

a session, so that probing costs the server no state at all=2E

tls_pre_de=
crypt_lite() now accepts P_CONTROL_V2 and reports it as
VERDICT_VALID_CONTR=
OL_V2, and tls_wrap_control_v2_standalone() wraps a
bare TLV payload the wa=
y tls_reset_standalone() wraps a reset, minus
the reliability layer's field=
s, which P_CONTROL_V2 does not carry=2E
do_pre_decrypt_check() classifies w=
hat arrived with
probe_request_check() and answers with a probe reply namin=
g the request
it answers=2E

A reply is charged against the same budget as =
the reset replies, and
only once one is going to be sent, so that a flood o=
f probes is capped
exactly like a flood of resets=2E A stale request, one w=
hose timestamp is
outside the window, is still answered, but out of a budge=
t of its own,
a twentieth of --connect-freq-initial per period and at least=
 one: a
client with an unsynchronised clock can still probe, and a replayed=

request gets no more than that=2E That budget's limiter is quiet, since
sa=
ying in the log that a replayed probe hit it would be the flood
writing the=
 log=2E

The wire protocol leaves the width of that window to the server an=
d
only gives 10 seconds as an example=2E We take a minute, which is
ordinar=
y clock skew in the field; a client beyond it is not locked
out, its reques=
ts are answered from the stale budget=2E

The reply carries as its own sess=
ion id the same stateless cookie the
handshake itself hands out, so that th=
e server keeps nothing per probe
and the reply can later stand in for its r=
eset, which is what lets a
client carry on into a handshake from it=2E That=
 part comes later; for
now the client never sends a probe=2E

Until a later=
 patch advertises a non-zero connect_lifetime, this server
answers every pr=
obe with 0=2E For a probe_only request that is a correct
answer, meaning we=
 hold no state for the client, but a client probing
with probe_only unset h=
as to read it as a refusal and move on to the
next remote rather than fall =
back to a normal handshake=2E Our own client
cannot hit this, as it does no=
t probe yet, but it does mean this patch
should not reach a release without=
 the connect_lifetime one=2E

P_CONTROL_WKC_V2, a probe from a tls-crypt-v2=
 client that appends its
wrapped key, is not accepted yet and is rejected l=
ike any other opcode
that does not belong here=2E It needs the key unwrappe=
d before the
message can be read, and that follows separately=2E

Change-Id=
: I930d3789e0313aa0c3bc51ee5fd1d108343d59f0
Signed-off-by: Lev Stipakov <le=
v@openvpn=2Enet>
Acked-by: Steffan Karger <steffan@karger=2Eme>
Gerrit URL:=
 https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1744
Message-Id: <2026120714164=
0=2E10786-1-gert@greenie=2Emuc=2Ede>
URL: https://lore=2Ekernel=2Eorg/openv=
pn-devel/20261207141640=2E10786-1-gert@greenie=2Emuc=2Ede
Signed-off-by: Ge=
rt Doering <gert@greenie=2Emuc=2Ede>
---
M src/openvpn/mudp=2Ec
M src/openv=
pn/multi=2Ec
M src/openvpn/multi=2Eh
M src/openvpn/probe=2Eh
M src/openvpn/=
reflect_filter=2Ec
M src/openvpn/reflect_filter=2Eh
M src/openvpn/ssl_pkt=
=2Ec
M src/openvpn/ssl_pkt=2Eh
M tests/unit_tests/openvpn/test_pkt=2Ec
9 fi=
les changed, 259 insertions(+), 3 deletions(-)




diff --git a/src/openvpn=
/mudp=2Ec b/src/openvpn/mudp=2Ec
index 0e1e21d=2E=2E783daf0 100644
--- a/sr=
c/openvpn/mudp=2Ec
+++ b/src/openvpn/mudp=2Ec
@@ -34,6 +34,7 @@
 #include "=
memdbg=2Eh"
 #include "ssl_pkt=2Eh"
 #include "sid_hash=2Eh"
+#include "pro=
be=2Eh"
 
 #ifdef HAVE_SYS_INOTIFY_H
 #include <sys/inotify=2Eh>
@@ -90,6 +=
91,34 @@
                           "Reset packet from client, sending HMAC=
 based reset challenge", sock);
 }
 
+/* Send a probe reply back to the pee=
r that sent us a probe request,
+ * synchronously and without keeping any s=
tate, as the reset path does=2E */
+static void
+send_probe_reply(struct mu=
lti_context *m, struct tls_pre_decrypt_state *state,
+                 cons=
t struct tls_auth_standalone *tas, const struct probe_reply *reply,
+      =
           const struct session_id *own_sid, struct link_socket *sock)
+{
+=
    struct gc_arena gc =3D gc_new();
+
+    /* the message is the reply TLV=
 and nothing else */
+    struct buffer payload =3D alloc_buf_gc(CTRL_MSG_T=
LV_HEADER_LEN + PROBE_REPLY_LEN, &gc);
+    if (!probe_reply_write(&payload=
, reply))
+    {
+        gc_free(&gc);
+        return;
+    }
+
+    rese=
t_packet_id_send(&state->tls_wrap_tmp=2Eopt=2Epacket_id=2Esend);
+    state=
->tls_wrap_tmp=2Eopt=2Epacket_id=2Erec=2Einitialized =3D true;
+
+    struc=
t buffer buf =3D
+        tls_wrap_control_v2_standalone(&state->tls_wrap_t=
mp, tas, own_sid, &payload);
+    send_standalone_reply(m, &buf, "Server Pr=
obe", "Probe request from client, sending probe reply",
+                  =
        sock);
+
+    gc_free(&gc);
+}
+
 /**
  * Verdict if this packet sh=
ould create a new session=2E If a packet is invalid
  * or we send out an H=
MAC based challenge, we do not want to create a new
@@ -227,6 +256,44 @@
 
=
         return action;
     }
+    else if (verdict =3D=3D VERDICT_VALID_C=
ONTROL_V2)
+    {
+        /* read_control_auth() has taken off the opcode,=
 the session id and
+         * any wrapping, so newbuf is positioned at th=
e TLVs=2E */
+        struct probe_request req =3D { 0 };
+        enum pro=
be_verdict probe =3D
+            probe_request_check(&state->newbuf, (uint=
64_t)now, PROBE_TIMESTAMP_WINDOW, &req);
+        if (probe =3D=3D PROBE_IN=
VALID)
+        {
+            return PRE_DECRYPT_NO_ACTION;
+        }
+
+=
        /* Check the stale budget first=2E Refused stale probes should not
=
+         * deplete the main budget=2E */
+        if (probe =3D=3D PROBE_S=
TALE && !reflect_filter_rate_limit_check(m->stale_probe_limiter))
+        =
{
+            return PRE_DECRYPT_NO_ACTION;
+        }
+
+        /* Charg=
ed only now that a reply is going out, so that the probes we
+         * an=
swer are capped exactly like the resets we answer=2E */
+        if (!refle=
ct_filter_rate_limit_check(m->initial_rate_limiter))
+        {
+          =
  return PRE_DECRYPT_NO_ACTION;
+        }
+
+        struct probe_reply re=
ply =3D { =2Erequest_id =3D req=2Erequest_id };
+
+        /* We answer wit=
h the handshake's own stateless cookie, so we keep
+         * nothing per =
probe and the reply can later stand in for our reset=2E */
+        struct =
session_id sid =3D
+            calculate_session_id_hmac(state->peer_sessi=
on_id, from, hmac_key, handwindow, 0);
+
+        send_probe_reply(m, state=
, tas, &reply, &sid, sock);
+
+        /* a probe never creates a session *=
/
+        return PRE_DECRYPT_NO_ACTION;
+    }
 
     /* VERDICT_INVALID *=
/
     return PRE_DECRYPT_NO_ACTION;
diff --git a/src/openvpn/multi=2Ec b/s=
rc/openvpn/multi=2Ec
index 8dbde76=2E=2Ee083f639 100644
--- a/src/openvpn/m=
ulti=2Ec
+++ b/src/openvpn/multi=2Ec
@@ -401,6 +401,11 @@
     m->new_conne=
ction_limiter =3D frequency_limit_init(t->options=2Ecf_max, t->options=2Ecf=
_per);
     m->initial_rate_limiter =3D
         initial_rate_limit_init(t-=
>options=2Ecf_initial_max, t->options=2Ecf_initial_per);
+    /* Stale prob=
e requests get a budget of their own, a twentieth of the
+     * initial pa=
cket rate, so they cannot crowd out handshakes=2E */
+    m->stale_probe_li=
miter =3D initial_rate_limit_init(max_int(1, t->options=2Ecf_initial_max / =
20),
+                                                     t->options=2Ecf_=
initial_per);
+    m->stale_probe_limiter->quiet =3D true;
 
     /*
      =
* Allocate broadcast/multicast buffer list
@@ -782,6 +787,7 @@
         ifc=
onfig_pool_free(m->ifconfig_pool);
         frequency_limit_free(m->new_con=
nection_limiter);
         initial_rate_limit_free(m->initial_rate_limiter)=
;
+        initial_rate_limit_free(m->stale_probe_limiter);
         multi_=
reap_free(m->reaper);
         mroute_helper_free(m->route_helper);
       =
  multi_io_free(m->multi_io);
diff --git a/src/openvpn/multi=2Eh b/src/open=
vpn/multi=2Eh
index 3d2e932=2E=2Eecc7158 100644
--- a/src/openvpn/multi=2Eh=

+++ b/src/openvpn/multi=2Eh
@@ -194,6 +194,8 @@
     struct ifconfig_pool =
*ifconfig_pool;
     struct frequency_limit *new_connection_limiter;
     s=
truct initial_packet_rate_limit *initial_rate_limiter;
+    /** budget for =
answering probe requests whose timestamp is stale */
+    struct initial_pa=
cket_rate_limit *stale_probe_limiter;
     struct mroute_helper *route_help=
er;
     struct multi_reap *reaper;
     struct mroute_addr local;
diff --g=
it a/src/openvpn/probe=2Eh b/src/openvpn/probe=2Eh
index f836416=2E=2E0918d=
4c 100644
--- a/src/openvpn/probe=2Eh
+++ b/src/openvpn/probe=2Eh
@@ -167,6=
 +167,13 @@
  */
 bool probe_timestamp_in_window(uint64_t probe_ts, uint64_=
t now, uint64_t window_secs);
 
+/* How far a probe request's timestamp may=
 be from ours for the request to
+ * count as current=2E The protocol leave=
s this to the server and gives 10
+ * seconds only as an example; a minute =
of clock skew is common in the field,
+ * and a client beyond it is not loc=
ked out, it is answered from the smaller
+ * budget the server keeps for st=
ale requests=2E */
+#define PROBE_TIMESTAMP_WINDOW 60
+
 /** what probe_req=
uest_check() made of a received message */
 enum probe_verdict
 {
diff --gi=
t a/src/openvpn/reflect_filter=2Ec b/src/openvpn/reflect_filter=2Ec
index 9=
53fff5=2E=2E8ba742d 100644
--- a/src/openvpn/reflect_filter=2Ec
+++ b/src/o=
penvpn/reflect_filter=2Ec
@@ -44,7 +44,7 @@
     if (now > irl->last_period=
_reset + irl->period_length)
     {
         int64_t dropped =3D irl->curr_=
period_counter - irl->max_per_period;
-        if (dropped > 0)
+        if=
 (dropped > 0 && !irl->quiet)
         {
             msg(D_TLS_DEBUG_LOW,
=
                 "Dropped %" PRId64 " initial handshake packets"
@@ -60,7 +=
60,7 @@
 
     bool over_limit =3D irl->curr_period_counter > irl->max_per_=
period;
 
-    if (over_limit && !irl->warning_displayed)
+    if (over_lim=
it && !irl->warning_displayed && !irl->quiet)
     {
         msg(M_WARN,
 =
            "Note: --connect-freq-initial %" PRId64 " %d rate limit "
@@ -9=
6,6 +96,7 @@
     irl->curr_period_counter =3D 0;
     irl->last_period_res=
et =3D 0;
     irl->warning_displayed =3D false;
+    irl->quiet =3D false;=

 
     return irl;
 }
diff --git a/src/openvpn/reflect_filter=2Eh b/src/op=
envpn/reflect_filter=2Eh
index 84915e8c6=2E=2Efce36b5 100644
--- a/src/open=
vpn/reflect_filter=2Eh
+++ b/src/openvpn/reflect_filter=2Eh
@@ -44,6 +44,11=
 @@
     /* we want to warn once per period that packets are being started =
to
      * be dropped */
     bool warning_displayed;
+
+    /* drop silent=
ly: no warning and no per-period summary in the log=2E For a
+     * limite=
r that caps something an attacker can trigger at will, where the
+     * lo=
g messages would only turn the flood into a second flood */
+    bool quiet=
;
 };
 
 
diff --git a/src/openvpn/ssl_pkt=2Ec b/src/openvpn/ssl_pkt=2Ec
in=
dex b0377f3=2E=2E80e365e 100644
--- a/src/openvpn/ssl_pkt=2Ec
+++ b/src/ope=
nvpn/ssl_pkt=2Ec
@@ -322,7 +322,8 @@
 
     /* Allow only the reset packet =
or the first packet of the actual handshake=2E */
     if (op !=3D P_CONTRO=
L_HARD_RESET_CLIENT_V2 && op !=3D P_CONTROL_HARD_RESET_CLIENT_V3
-        &=
& op !=3D P_CONTROL_V1 && op !=3D P_CONTROL_WKC_V1 && op !=3D P_ACK_V1)
+  =
      && op !=3D P_CONTROL_V1 && op !=3D P_CONTROL_WKC_V1 && op !=3D P_ACK_=
V1
+        && op !=3D P_CONTROL_V2)
     {
         /*
          * This ca=
n occur due to bogus data or DoS packets=2E
@@ -397,6 +398,10 @@
     {
   =
      return VERDICT_VALID_WKC_V1;
     }
+    else if (op =3D=3D P_CONTROL=
_V2)
+    {
+        return VERDICT_VALID_CONTROL_V2;
+    }
     else
    =
 {
         return VERDICT_VALID_RESET_V2;
@@ -450,6 +455,29 @@
     return=
 buf;
 }
 
+struct buffer
+tls_wrap_control_v2_standalone(struct tls_wrap_c=
tx *ctx, const struct tls_auth_standalone *tas,
+                          =
     const struct session_id *own_sid, const struct buffer *payload)
+{
+  =
  /* Copy buffer here to point at the same data but allow tls_wrap_control
=
+     * to potentially change buf to point to another buffer without
+     =
* modifying the buffer in tas */
+    struct buffer buf =3D tas->workbuf;
+=
    ASSERT(buf_init(&buf, tas->frame=2Ebuf=2Eheadroom));
+
+    /* A P_CONT=
ROL_V2 message is the session id and then the TLVs: no ACK
+     * array an=
d no message id, so the payload goes in as it is=2E */
+    ASSERT(buf_copy=
(&buf, payload));
+
+    uint8_t header =3D (uint8_t)(P_CONTROL_V2 << P_OPC=
ODE_SHIFT);
+
+    /* Add tls-auth/tls-crypt wrapping, this might replace b=
uf with
+     * ctx->work */
+    tls_wrap_control(ctx, header, &buf, own_s=
id);
+
+    return buf;
+}
+
 struct session_id
 calculate_session_id_hmac(=
struct session_id client_sid, const struct openvpn_sockaddr *from,
        =
                   const uint8_t *key, int handwindow, int offset)
diff --g=
it a/src/openvpn/ssl_pkt=2Eh b/src/openvpn/ssl_pkt=2Eh
index 3b45492=2E=2Ed=
5973691 100644
--- a/src/openvpn/ssl_pkt=2Eh
+++ b/src/openvpn/ssl_pkt=2Eh
=
@@ -133,6 +133,9 @@
     VERDICT_VALID_ACK_V1,
     /** The packet is a val=
id control packet with appended wrapped client key */
     VERDICT_VALID_WK=
C_V1,
+    /** This packet is a valid P_CONTROL_V2 message; what it carries=
 is for
+     * the caller to work out from its TLVs=2E */
+    VERDICT_VAL=
ID_CONTROL_V2,
     /** the packet failed on of the various checks */
     =
VERDICT_INVALID
 };
@@ -256,6 +259,26 @@
 
 
 /**
+ * Wrap an already-built=
 TLV payload into a standalone P_CONTROL_V2 packet, to
+ * be sent without =
a session: it prepends the opcode and own_sid and applies
+ * the same tls-=
auth/tls-crypt wrapping as any other control channel packet,
+ * but writes=
 none of the reliability layer's fields, which P_CONTROL_V2 does
+ * not ha=
ve=2E It is to a P_CONTROL_V2 message what tls_reset_standalone() is to
+ *=
 a reset; the probe reply is its first caller=2E
+ *
+ * @param ctx       t=
ls wrapping context, from the pre-decrypt state
+ * @param tas       standa=
lone auth context, providing the work buffer
+ * @param own_sid   the sessi=
on id to send as ours
+ * @param payload   the TLVs to wrap
+ * @return    =
      the wrapped packet, ready to send
+ */
+struct buffer tls_wrap_contro=
l_v2_standalone(struct tls_wrap_ctx *ctx,
+                                =
             const struct tls_auth_standalone *tas,
+                      =
                       const struct session_id *own_sid,
+                 =
                            const struct buffer *payload);
+
+
+/**
  * Ext=
racts a control channel message from buf and adjusts the size of
  * buf af=
ter the message has been extracted
  * @param buf   The buffer the message =
should be extracted from
diff --git a/tests/unit_tests/openvpn/test_pkt=2Ec=
 b/tests/unit_tests/openvpn/test_pkt=2Ec
index 8aa3e1f=2E=2E8496993 100644
=
--- a/tests/unit_tests/openvpn/test_pkt=2Ec
+++ b/tests/unit_tests/openvpn/=
test_pkt=2Ec
@@ -38,6 +38,7 @@
 #include "options=2Eh"
 #include "ssl_backe=
nd=2Eh"
 #include "control_msg=2Eh"
+#include "probe=2Eh"
 #include "ssl_pk=
t=2Eh"
 #include "tls_crypt=2Eh"
 
@@ -784,6 +785,119 @@
     free_tas(&tas=
);
 }
 
+/* Wrap a probe request as a standalone P_CONTROL_V2 with the clie=
nt side of a
+ * tls-auth/tls-crypt pair (or with neither), run it through =
the server's
+ * stateless first-packet path, and check the verdict, the re=
covered session id
+ * and the payload=2E This is the chain mudp=2Ec walks =
for a probe=2E */
+static void
+control_v2_standalone_roundtrip(struct tls_=
auth_standalone *tas_client,
+                                struct tls_au=
th_standalone *tas_server)
+{
+    struct link_socket_actual from =3D { 0 }=
;
+    struct tls_pre_decrypt_state state =3D { 0 };
+    struct session_id=
 sid =3D { { 0x0b, 1, 2, 3, 4, 5, 6, 0x0b } };
+
+    const struct probe_re=
quest req =3D {
+        =2Erequest_id =3D 0xdeadbeefcafef00dULL,
+        =
=2Etimestamp =3D 0x22446688,
+        =2Eflags =3D PROBE_REQUEST_FLAG_PROBE=
_ONLY,
+    };
+    struct buffer payload =3D alloc_buf(64);
+    assert_tr=
ue(probe_request_write(&payload, &req));
+
+    /* Client side: opcode, ses=
sion id and the wrapping around the bare TLVs,
+     * with none of the rel=
iability layer's fields=2E */
+    struct buffer buf =3D
+        tls_wrap_=
control_v2_standalone(&tas_client->tls_wrap, tas_client, &sid, &payload);
+=
    assert_int_equal((BPTR(&buf))[0] >> P_OPCODE_SHIFT, P_CONTROL_V2);
+
+ =
   /* Server side: the stateless path must take the opcode, verify the
+   =
  * wrapping and leave exactly the TLVs in newbuf, which is what the probe
=
+     * parser is then handed=2E */
+    enum first_packet_verdict verdict =
=3D tls_pre_decrypt_lite(tas_server, &state, &from, &buf);
+    assert_int_=
equal(verdict, VERDICT_VALID_CONTROL_V2);
+    assert_memory_equal(state=2E=
peer_session_id=2Eid, sid=2Eid, SID_SIZE);
+    assert_int_equal(BLEN(&stat=
e=2Enewbuf), BLEN(&payload));
+    assert_memory_equal(BPTR(&state=2Enewbuf=
), BPTR(&payload), BLENZ(&payload));
+
+    struct probe_request got =3D { =
0 };
+    assert_int_equal(probe_request_check(&state=2Enewbuf, req=2Etimes=
tamp, 30, &got), PROBE_OK);
+    assert_true(got=2Erequest_id =3D=3D req=2E=
request_id);
+    free_tls_pre_decrypt_state(&state);
+
+    /* Flipping an=
y single byte must fail authentication: the flip runs over
+     * the opco=
de, session id, packet id, HMAC or tag and payload alike=2E Not
+     * for=
 TLS_WRAP_NONE, where an altered payload is legitimately accepted=2E */
+  =
  if (tas_server->tls_wrap=2Emode !=3D TLS_WRAP_NONE)
+    {
+        struc=
t buffer copy =3D alloc_buf(BLENZ(&buf));
+        for (int i =3D 0; i < BL=
EN(&buf); i++)
+        {
+            buf_reset_len(&copy);
+            b=
uf_write(&copy, BPTR(&buf), BLENZ(&buf));
+            (BPTR(&copy))[i] ^=
=3D 0xff;
+            struct tls_pre_decrypt_state tstate =3D { 0 };
+    =
        verdict =3D tls_pre_decrypt_lite(tas_server, &tstate, &from, &copy)=
;
+            assert_int_equal(verdict, VERDICT_INVALID);
+            fre=
e_tls_pre_decrypt_state(&tstate);
+        }
+        free_buf(&copy);
+   =
 }
+
+    free_buf(&payload);
+}
+
+static void
+test_control_v2_standalone=
_plain(void **ut_state)
+{
+    struct tls_auth_standalone tas =3D { 0 };
+=
    struct frame frame =3D { =2Ebuf =3D { =2Eheadroom =3D 200, =2Epayload_s=
ize =3D 1400 }, 0 };
+    tas=2Eframe =3D frame;
+    tas=2Etls_wrap=2Emode=
 =3D TLS_WRAP_NONE;
+    tas=2Eworkbuf =3D alloc_buf(1600);
+
+    control_=
v2_standalone_roundtrip(&tas, &tas);
+
+    free_tas(&tas);
+}
+
+static vo=
id
+test_control_v2_standalone_tls_auth(void **ut_state)
+{
+    struct tls=
_auth_standalone tas_server =3D init_tas_auth(KEY_DIRECTION_NORMAL);
+    s=
truct tls_auth_standalone tas_client =3D init_tas_auth(KEY_DIRECTION_INVERS=
E);
+    packet_id_init(&tas_client=2Etls_wrap=2Eopt=2Epacket_id, 5, 5, "UN=
ITTEST", 0);
+    /* the server only consumes the tls-auth packet id with p=
acket-id state,
+     * which tls_auth_standalone_init() sets up for the re=
al one */
+    packet_id_init(&tas_server=2Etls_wrap=2Eopt=2Epacket_id, 5, =
5, "UNITTEST", 0);
+
+    now =3D 0x22446688;
+    control_v2_standalone_ro=
undtrip(&tas_client, &tas_server);
+
+    packet_id_free(&tas_client=2Etls_=
wrap=2Eopt=2Epacket_id);
+    packet_id_free(&tas_server=2Etls_wrap=2Eopt=
=2Epacket_id);
+    free_tas(&tas_client);
+    free_tas(&tas_server);
+}
+=

+static void
+test_control_v2_standalone_tls_crypt(void **ut_state)
+{
+  =
  struct frame frame =3D { =2Ebuf =3D { =2Eheadroom =3D 200, =2Epayload_siz=
e =3D 1400 }, 0 };
+    struct tls_auth_standalone tas_server =3D init_tas_=
crypt(true);
+    struct tls_auth_standalone tas_client =3D init_tas_crypt(=
false);
+    tas_server=2Eframe =3D frame;
+    tas_client=2Eframe =3D fram=
e;
+    packet_id_init(&tas_client=2Etls_wrap=2Eopt=2Epacket_id, 5, 5, "UNI=
TTEST", 0);
+
+    now =3D 0x22446688;
+    control_v2_standalone_roundtrip=
(&tas_client, &tas_server);
+
+    packet_id_free(&tas_client=2Etls_wrap=2E=
opt=2Epacket_id);
+    free_tas(&tas_client);
+    free_tas(&tas_server);
+=
}
+
 static void
 test_extract_control_message(void **ut_state)
 {
@@ -836,=
6 +950,9 @@
         cmocka_unit_test(test_generate_reset_packet_resend_wkc=
),
         cmocka_unit_test(test_generate_reset_packet_tls_auth),
        =
 cmocka_unit_test(test_wkc_not_appended_without_key),
+        cmocka_unit_=
test(test_control_v2_standalone_plain),
+        cmocka_unit_test(test_cont=
rol_v2_standalone_tls_auth),
+        cmocka_unit_test(test_control_v2_stan=
dalone_tls_crypt),
         cmocka_unit_test(test_extract_control_message),=

         cmocka_unit_test(test_tlv_write_u16_wire_format),
         cmocka=
_unit_test(test_tlv_header_roundtrip),

-- 
To view, visit https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/1744?usp=3Demail
To unsubscribe, or for help w=
riting mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Dem=
ail

Gerrit-MessageType: merged
Gerrit-Project: openvpn
Gerrit-Branch: mast=
er
Gerrit-Change-Id: I930d3789e0313aa0c3bc51ee5fd1d108343d59f0
Gerrit-Chang=
e-Number: 1744
Gerrit-PatchSet: 35
Gerrit-Owner: Lev Stipakov <lstipakov@gm=
ail=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerri=
t-Reviewer: Ralf Lici <ralf@mandelbit=2Ecom>
Gerrit-Reviewer: Steffan Karge=
r <steffan@karger=2Eme>
Gerrit-CC: Frank Lichtenheld <frank@lichtenheld=2Ec=
om>
Gerrit-CC: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-CC: open=
vpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>

--JO6VSJ4HQfQ=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>submitted</strong> this change=2E</p><p><a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/1744?usp=3Demail">View Change</a></p><div style=3D"w=
hite-space:pre-wrap"></div><pre class=3D"blocks" style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;">probe: Answer probe requests on th=
e server (P_CONTROL_V2)<br><br>Let a --mode server UDP listener answer a se=
rver probe without creating<br>a session, so that probing costs the server =
no state at all=2E<br><br>tls_pre_decrypt_lite() now accepts P_CONTROL_V2 a=
nd reports it as<br>VERDICT_VALID_CONTROL_V2, and tls_wrap_control_v2_stand=
alone() wraps a<br>bare TLV payload the way tls_reset_standalone() wraps a =
reset, minus<br>the reliability layer&#39;s fields, which P_CONTROL_V2 does=
 not carry=2E<br>do_pre_decrypt_check() classifies what arrived with<br>pro=
be_request_check() and answers with a probe reply naming the request<br>it =
answers=2E<br><br>A reply is charged against the same budget as the reset r=
eplies, and<br>only once one is going to be sent, so that a flood of probes=
 is capped<br>exactly like a flood of resets=2E A stale request, one whose =
timestamp is<br>outside the window, is still answered, but out of a budget =
of its own,<br>a twentieth of --connect-freq-initial per period and at leas=
t one: a<br>client with an unsynchronised clock can still probe, and a repl=
ayed<br>request gets no more than that=2E That budget&#39;s limiter is quie=
t, since<br>saying in the log that a replayed probe hit it would be the flo=
od<br>writing the log=2E<br><br>The wire protocol leaves the width of that =
window to the server and<br>only gives 10 seconds as an example=2E We take =
a minute, which is<br>ordinary clock skew in the field; a client beyond it =
is not locked<br>out, its requests are answered from the stale budget=2E<br=
><br>The reply carries as its own session id the same stateless cookie the<=
br>handshake itself hands out, so that the server keeps nothing per probe<b=
r>and the reply can later stand in for its reset, which is what lets a<br>c=
lient carry on into a handshake from it=2E That part comes later; for<br>no=
w the client never sends a probe=2E<br><br>Until a later patch advertises a=
 non-zero connect_lifetime, this server<br>answers every probe with 0=2E Fo=
r a probe_only request that is a correct<br>answer, meaning we hold no stat=
e for the client, but a client probing<br>with probe_only unset has to read=
 it as a refusal and move on to the<br>next remote rather than fall back to=
 a normal handshake=2E Our own client<br>cannot hit this, as it does not pr=
obe yet, but it does mean this patch<br>should not reach a release without =
the connect_lifetime one=2E<br><br>P_CONTROL_WKC_V2, a probe from a tls-cry=
pt-v2 client that appends its<br>wrapped key, is not accepted yet and is re=
jected like any other opcode<br>that does not belong here=2E It needs the k=
ey unwrapped before the<br>message can be read, and that follows separately=
=2E<br><br>Change-Id: I930d3789e0313aa0c3bc51ee5fd1d108343d59f0<br>Signed-o=
ff-by: Lev Stipakov &lt;lev@openvpn=2Enet&gt;<br>Acked-by: Steffan Karger &=
lt;steffan@karger=2Eme&gt;<br>Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/=
openvpn/+/1744<br>Message-Id: &lt;20261207141640=2E10786-1-gert@greenie=2Em=
uc=2Ede&gt;<br>URL: https://lore=2Ekernel=2Eorg/openvpn-devel/2026120714164=
0=2E10786-1-gert@greenie=2Emuc=2Ede<br>Signed-off-by: Gert Doering &lt;gert=
@greenie=2Emuc=2Ede&gt;<br>---<br>M src/openvpn/mudp=2Ec<br>M src/openvpn/m=
ulti=2Ec<br>M src/openvpn/multi=2Eh<br>M src/openvpn/probe=2Eh<br>M src/ope=
nvpn/reflect_filter=2Ec<br>M src/openvpn/reflect_filter=2Eh<br>M src/openvp=
n/ssl_pkt=2Ec<br>M src/openvpn/ssl_pkt=2Eh<br>M tests/unit_tests/openvpn/te=
st_pkt=2Ec<br>9 files changed, 259 insertions(+), 3 deletions(-)<br><br></p=
re>
<pre style=3D"font-family: monospace,monospace; white-space: pre-wrap;"=
><span>diff --git a/src/openvpn/mudp=2Ec b/src/openvpn/mudp=2Ec</span><br><=
span>index 0e1e21d=2E=2E783daf0 100644</span><br><span>--- a/src/openvpn/mu=
dp=2Ec</span><br><span>+++ b/src/openvpn/mudp=2Ec</span><br><span>@@ -34,6 =
+34,7 @@</span><br><span> #include &quot;memdbg=2Eh&quot;</span><br><span> =
#include &quot;ssl_pkt=2Eh&quot;</span><br><span> #include &quot;sid_hash=
=2Eh&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#include =
&quot;probe=2Eh&quot;</span><br><span> </span><br><span> #ifdef HAVE_SYS_IN=
OTIFY_H</span><br><span> #include &lt;sys/inotify=2Eh&gt;</span><br><span>@=
@ -90,6 +91,34 @@</span><br><span>                           &quot;Reset pa=
cket from client, sending HMAC based reset challenge&quot;, sock);</span><b=
r><span> }</span><br><span> </span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+/* Send a probe reply back to the peer that sent us a probe reques=
t,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * synchronously =
and without keeping any state, as the reset path does=2E */</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+static void</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+send_probe_reply(struct multi_context *m,=
 struct tls_pre_decrypt_state *state,</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+                 const struct tls_auth_standalone *tas, c=
onst struct probe_reply *reply,</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+                 const struct session_id *own_sid, struct link_=
socket *sock)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct gc_arena gc =
=3D gc_new();</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* the message is the=
 reply TLV and nothing else */</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    struct buffer payload =3D alloc_buf_gc(CTRL_MSG_TLV_HEADER_L=
EN + PROBE_REPLY_LEN, &amp;gc);</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    if (!probe_reply_write(&amp;payload, reply))</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+        gc_free(&amp;gc);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        return;</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 reset_packet_id_send(&amp;state-&gt;tls_wrap_tmp=2Eopt=2Epacket_id=2Esend)=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    state-&gt;tls_=
wrap_tmp=2Eopt=2Epacket_id=2Erec=2Einitialized =3D true;</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    struct buffer buf =3D</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+        tls_wrap_control_v2_standalone(&amp;state-&=
gt;tls_wrap_tmp, tas, own_sid, &amp;payload);</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    send_standalone_reply(m, &amp;buf, &quot;Serv=
er Probe&quot;, &quot;Probe request from client, sending probe reply&quot;,=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+                   =
       sock);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    gc_free(&amp;gc);</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span> /**</span><br><span>  *=
 Verdict if this packet should create a new session=2E If a packet is inval=
id</span><br><span>  * or we send out an HMAC based challenge, we do not wa=
nt to create a new</span><br><span>@@ -227,6 +256,44 @@</span><br><span> </=
span><br><span>         return action;</span><br><span>     }</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    else if (verdict =3D=3D VERDI=
CT_VALID_CONTROL_V2)</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        /* re=
ad_control_auth() has taken off the opcode, the session id and</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+         * any wrapping, so newb=
uf is positioned at the TLVs=2E */</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+        struct probe_request req =3D { 0 };</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+        enum probe_verdict probe =3D=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            probe_r=
equest_check(&amp;state-&gt;newbuf, (uint64_t)now, PROBE_TIMESTAMP_WINDOW, =
&amp;req);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        i=
f (probe =3D=3D PROBE_INVALID)</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+        {</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+            return PRE_DECRYPT_NO_ACTION;</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+        }</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
  /* Check the stale budget first=2E Refused stale probes should not</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+         * deplete the mai=
n budget=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
   if (probe =3D=3D PROBE_STALE &amp;&amp; !reflect_filter_rate_limit_check=
(m-&gt;stale_probe_limiter))</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+        {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
           return PRE_DECRYPT_NO_ACTION;</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+        }</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
/* Charged only now that a reply is going out, so that the probes we</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+         * answer are capp=
ed exactly like the resets we answer=2E */</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+        if (!reflect_filter_rate_limit_check(m-&gt;i=
nitial_rate_limiter))</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+        {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
    return PRE_DECRYPT_NO_ACTION;</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+        }</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        struct =
probe_reply reply =3D { =2Erequest_id =3D req=2Erequest_id };</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+        /* We answer with the handshake&#39;s own st=
ateless cookie, so we keep</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+         * nothing per probe and the reply can later stand in for ou=
r reset=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
  struct session_id sid =3D</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+            calculate_session_id_hmac(state-&gt;peer_session_id, fr=
om, hmac_key, handwindow, 0);</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        s=
end_probe_reply(m, state, tas, &amp;reply, &amp;sid, sock);</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+        /* a probe never creates a session */</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+        return PRE_DECRYPT_N=
O_ACTION;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</spa=
n><br><span> </span><br><span>     /* VERDICT_INVALID */</span><br><span>  =
   return PRE_DECRYPT_NO_ACTION;</span><br><span>diff --git a/src/openvpn/m=
ulti=2Ec b/src/openvpn/multi=2Ec</span><br><span>index 8dbde76=2E=2Ee083f63=
9 100644</span><br><span>--- a/src/openvpn/multi=2Ec</span><br><span>+++ b/=
src/openvpn/multi=2Ec</span><br><span>@@ -401,6 +401,11 @@</span><br><span>=
     m-&gt;new_connection_limiter =3D frequency_limit_init(t-&gt;options=2E=
cf_max, t-&gt;options=2Ecf_per);</span><br><span>     m-&gt;initial_rate_li=
miter =3D</span><br><span>         initial_rate_limit_init(t-&gt;options=2E=
cf_initial_max, t-&gt;options=2Ecf_initial_per);</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    /* Stale probe requests get a budget of th=
eir own, a twentieth of the</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+     * initial packet rate, so they cannot crowd out handshakes=2E =
*/</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    m-&gt;stale_p=
robe_limiter =3D initial_rate_limit_init(max_int(1, t-&gt;options=2Ecf_init=
ial_max / 20),</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
                                                t-&gt;options=2Ecf_initial_=
per);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    m-&gt;stal=
e_probe_limiter-&gt;quiet =3D true;</span><br><span> </span><br><span>     =
/*</span><br><span>      * Allocate broadcast/multicast buffer list</span><=
br><span>@@ -782,6 +787,7 @@</span><br><span>         ifconfig_pool_free(m-=
&gt;ifconfig_pool);</span><br><span>         frequency_limit_free(m-&gt;new=
_connection_limiter);</span><br><span>         initial_rate_limit_free(m-&g=
t;initial_rate_limiter);</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+        initial_rate_limit_free(m-&gt;stale_probe_limiter);</span><br>=
<span>         multi_reap_free(m-&gt;reaper);</span><br><span>         mrou=
te_helper_free(m-&gt;route_helper);</span><br><span>         multi_io_free(=
m-&gt;multi_io);</span><br><span>diff --git a/src/openvpn/multi=2Eh b/src/o=
penvpn/multi=2Eh</span><br><span>index 3d2e932=2E=2Eecc7158 100644</span><b=
r><span>--- a/src/openvpn/multi=2Eh</span><br><span>+++ b/src/openvpn/multi=
=2Eh</span><br><span>@@ -194,6 +194,8 @@</span><br><span>     struct ifconf=
ig_pool *ifconfig_pool;</span><br><span>     struct frequency_limit *new_co=
nnection_limiter;</span><br><span>     struct initial_packet_rate_limit *in=
itial_rate_limiter;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    /** budget for answering probe requests whose timestamp is stale */</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct initial_pack=
et_rate_limit *stale_probe_limiter;</span><br><span>     struct mroute_help=
er *route_helper;</span><br><span>     struct multi_reap *reaper;</span><br=
><span>     struct mroute_addr local;</span><br><span>diff --git a/src/open=
vpn/probe=2Eh b/src/openvpn/probe=2Eh</span><br><span>index f836416=2E=2E09=
18d4c 100644</span><br><span>--- a/src/openvpn/probe=2Eh</span><br><span>++=
+ b/src/openvpn/probe=2Eh</span><br><span>@@ -167,6 +167,13 @@</span><br><s=
pan>  */</span><br><span> bool probe_timestamp_in_window(uint64_t probe_ts,=
 uint64_t now, uint64_t window_secs);</span><br><span> </span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+/* How far a probe request&#39;s timest=
amp may be from ours for the request to</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+ * count as current=2E The protocol leaves this to the =
server and gives 10</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
 * seconds only as an example; a minute of clock skew is common in the fiel=
d,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * and a client b=
eyond it is not locked out, it is answered from the smaller</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+ * budget the server keeps for stal=
e requests=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#de=
fine PROBE_TIMESTAMP_WINDOW 60</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+</span><br><span> /** what probe_request_check() made of a recei=
ved message */</span><br><span> enum probe_verdict</span><br><span> {</span=
><br><span>diff --git a/src/openvpn/reflect_filter=2Ec b/src/openvpn/reflec=
t_filter=2Ec</span><br><span>index 953fff5=2E=2E8ba742d 100644</span><br><s=
pan>--- a/src/openvpn/reflect_filter=2Ec</span><br><span>+++ b/src/openvpn/=
reflect_filter=2Ec</span><br><span>@@ -44,7 +44,7 @@</span><br><span>     i=
f (now &gt; irl-&gt;last_period_reset + irl-&gt;period_length)</span><br><s=
pan>     {</span><br><span>         int64_t dropped =3D irl-&gt;curr_period=
_counter - irl-&gt;max_per_period;</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-        if (dropped &gt; 0)</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+        if (dropped &gt; 0 &amp;&amp; !irl-&gt;quiet)<=
/span><br><span>         {</span><br><span>             msg(D_TLS_DEBUG_LOW=
,</span><br><span>                 &quot;Dropped %&quot; PRId64 &quot; init=
ial handshake packets&quot;</span><br><span>@@ -60,7 +60,7 @@</span><br><sp=
an> </span><br><span>     bool over_limit =3D irl-&gt;curr_period_counter &=
gt; irl-&gt;max_per_period;</span><br><span> </span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-    if (over_limit &amp;&amp; !irl-&gt;warning_disp=
layed)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (over_=
limit &amp;&amp; !irl-&gt;warning_displayed &amp;&amp; !irl-&gt;quiet)</spa=
n><br><span>     {</span><br><span>         msg(M_WARN,</span><br><span>   =
          &quot;Note: --connect-freq-initial %&quot; PRId64 &quot; %d rate =
limit &quot;</span><br><span>@@ -96,6 +96,7 @@</span><br><span>     irl-&gt=
;curr_period_counter =3D 0;</span><br><span>     irl-&gt;last_period_reset =
=3D 0;</span><br><span>     irl-&gt;warning_displayed =3D false;</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    irl-&gt;quiet =3D false;</=
span><br><span> </span><br><span>     return irl;</span><br><span> }</span>=
<br><span>diff --git a/src/openvpn/reflect_filter=2Eh b/src/openvpn/reflect=
_filter=2Eh</span><br><span>index 84915e8c6=2E=2Efce36b5 100644</span><br><=
span>--- a/src/openvpn/reflect_filter=2Eh</span><br><span>+++ b/src/openvpn=
/reflect_filter=2Eh</span><br><span>@@ -44,6 +44,11 @@</span><br><span>    =
 /* we want to warn once per period that packets are being started to</span=
><br><span>      * be dropped */</span><br><span>     bool warning_displaye=
d;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    /* drop silently: no warning and=
 no per-period summary in the log=2E For a</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+     * limiter that caps something an attacker can t=
rigger at will, where the</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+     * log messages would only turn the flood into a second flood */<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    bool quiet;</spa=
n><br><span> };</span><br><span> </span><br><span> </span><br><span>diff --=
git a/src/openvpn/ssl_pkt=2Ec b/src/openvpn/ssl_pkt=2Ec</span><br><span>ind=
ex b0377f3=2E=2E80e365e 100644</span><br><span>--- a/src/openvpn/ssl_pkt=2E=
c</span><br><span>+++ b/src/openvpn/ssl_pkt=2Ec</span><br><span>@@ -322,7 +=
322,8 @@</span><br><span> </span><br><span>     /* Allow only the reset pac=
ket or the first packet of the actual handshake=2E */</span><br><span>     =
if (op !=3D P_CONTROL_HARD_RESET_CLIENT_V2 &amp;&amp; op !=3D P_CONTROL_HAR=
D_RESET_CLIENT_V3</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    =
    &amp;&amp; op !=3D P_CONTROL_V1 &amp;&amp; op !=3D P_CONTROL_WKC_V1 &am=
p;&amp; op !=3D P_ACK_V1)</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+        &amp;&amp; op !=3D P_CONTROL_V1 &amp;&amp; op !=3D P_CONTROL_=
WKC_V1 &amp;&amp; op !=3D P_ACK_V1</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+        &amp;&amp; op !=3D P_CONTROL_V2)</span><br><span>   =
  {</span><br><span>         /*</span><br><span>          * This can occur =
due to bogus data or DoS packets=2E</span><br><span>@@ -397,6 +398,10 @@</s=
pan><br><span>     {</span><br><span>         return VERDICT_VALID_WKC_V1;<=
/span><br><span>     }</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    else if (op =3D=3D P_CONTROL_V2)</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+        return VERDICT_VALID_CONTROL_V2;</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    }</span><br><span>     else</span><br><span>=
     {</span><br><span>         return VERDICT_VALID_RESET_V2;</span><br><s=
pan>@@ -450,6 +455,29 @@</span><br><span>     return buf;</span><br><span> =
}</span><br><span> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
struct buffer</span><br><span style=3D"color: hsl(120, 100%, 40%);">+tls_wr=
ap_control_v2_standalone(struct tls_wrap_ctx *ctx, const struct tls_auth_st=
andalone *tas,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
                          const struct session_id *own_sid, const struct bu=
ffer *payload)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* Copy buffer here=
 to point at the same data but allow tls_wrap_control</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+     * to potentially change buf to point=
 to another buffer without</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+     * modifying the buffer in tas */</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    struct buffer buf =3D tas-&gt;workbuf;</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    ASSERT(buf_init(&amp;bu=
f, tas-&gt;frame=2Ebuf=2Eheadroom));</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  /* A P_CONTROL_V2 message is the session id and then the TLVs: no ACK</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+     * array and no mes=
sage id, so the payload goes in as it is=2E */</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    ASSERT(buf_copy(&amp;buf, payload));</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    uint8_t header =3D (uint8_t)(P_CONTROL_V2 =
&lt;&lt; P_OPCODE_SHIFT);</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* Add tl=
s-auth/tls-crypt wrapping, this might replace buf with</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+     * ctx-&gt;work */</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    tls_wrap_control(ctx, header, &am=
p;buf, own_sid);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    return buf;</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+</span><br><span> struct session_id</span><b=
r><span> calculate_session_id_hmac(struct session_id client_sid, const stru=
ct openvpn_sockaddr *from,</span><br><span>                           const=
 uint8_t *key, int handwindow, int offset)</span><br><span>diff --git a/src=
/openvpn/ssl_pkt=2Eh b/src/openvpn/ssl_pkt=2Eh</span><br><span>index 3b4549=
2=2E=2Ed5973691 100644</span><br><span>--- a/src/openvpn/ssl_pkt=2Eh</span>=
<br><span>+++ b/src/openvpn/ssl_pkt=2Eh</span><br><span>@@ -133,6 +133,9 @@=
</span><br><span>     VERDICT_VALID_ACK_V1,</span><br><span>     /** The pa=
cket is a valid control packet with appended wrapped client key */</span><b=
r><span>     VERDICT_VALID_WKC_V1,</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    /** This packet is a valid P_CONTROL_V2 message; what it=
 carries is for</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
 * the caller to work out from its TLVs=2E */</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    VERDICT_VALID_CONTROL_V2,</span><br><span>   =
  /** the packet failed on of the various checks */</span><br><span>     VE=
RDICT_INVALID</span><br><span> };</span><br><span>@@ -256,6 +259,26 @@</spa=
n><br><span> </span><br><span> </span><br><span> /**</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+ * Wrap an already-built TLV payload into=
 a standalone P_CONTROL_V2 packet, to</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+ * be sent without a session: it prepends the opcode and =
own_sid and applies</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
 * the same tls-auth/tls-crypt wrapping as any other control channel packet=
,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * but writes none=
 of the reliability layer&#39;s fields, which P_CONTROL_V2 does</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+ * not have=2E It is to a P_CON=
TROL_V2 message what tls_reset_standalone() is to</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+ * a reset; the probe reply is its first call=
er=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+ * @param ctx       tls wrappin=
g context, from the pre-decrypt state</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+ * @param tas       standalone auth context, providing th=
e work buffer</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * @pa=
ram own_sid   the session id to send as ours</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+ * @param payload   the TLVs to wrap</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+ * @return          the wrapped p=
acket, ready to send</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+ */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+struct buffer t=
ls_wrap_control_v2_standalone(struct tls_wrap_ctx *ctx,</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+                                       =
      const struct tls_auth_standalone *tas,</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+                                             const=
 struct session_id *own_sid,</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+                                             const struct buffer *=
payload);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+/**</span><br><span>  * Extracts a control chann=
el message from buf and adjusts the size of</span><br><span>  * buf after t=
he message has been extracted</span><br><span>  * @param buf   The buffer t=
he message should be extracted from</span><br><span>diff --git a/tests/unit=
_tests/openvpn/test_pkt=2Ec b/tests/unit_tests/openvpn/test_pkt=2Ec</span><=
br><span>index 8aa3e1f=2E=2E8496993 100644</span><br><span>--- a/tests/unit=
_tests/openvpn/test_pkt=2Ec</span><br><span>+++ b/tests/unit_tests/openvpn/=
test_pkt=2Ec</span><br><span>@@ -38,6 +38,7 @@</span><br><span> #include &q=
uot;options=2Eh&quot;</span><br><span> #include &quot;ssl_backend=2Eh&quot;=
</span><br><span> #include &quot;control_msg=2Eh&quot;</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+#include &quot;probe=2Eh&quot;</span><br=
><span> #include &quot;ssl_pkt=2Eh&quot;</span><br><span> #include &quot;tl=
s_crypt=2Eh&quot;</span><br><span> </span><br><span>@@ -784,6 +785,119 @@</=
span><br><span>     free_tas(&amp;tas);</span><br><span> }</span><br><span>=
 </span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* Wrap a probe re=
quest as a standalone P_CONTROL_V2 with the client side of a</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+ * tls-auth/tls-crypt pair (or wit=
h neither), run it through the server&#39;s</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+ * stateless first-packet path, and check the verdi=
ct, the recovered session id</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+ * and the payload=2E This is the chain mudp=2Ec walks for a probe=
=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static void</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+control_v2_standalone=
_roundtrip(struct tls_auth_standalone *tas_client,</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+                                struct tls_a=
uth_standalone *tas_server)</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct=
 link_socket_actual from =3D { 0 };</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    struct tls_pre_decrypt_state state =3D { 0 };</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    struct session_id sid =3D=
 { { 0x0b, 1, 2, 3, 4, 5, 6, 0x0b } };</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    const struct probe_request req =3D {</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+        =2Erequest_id =3D 0xdeadbeefcafef00dULL,</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+        =2Etimestamp =3D =
0x22446688,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
=2Eflags =3D PROBE_REQUEST_FLAG_PROBE_ONLY,</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    };</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    struct buffer payload =3D alloc_buf(64);</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    assert_true(probe_request_write(&am=
p;payload, &amp;req));</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* Client si=
de: opcode, session id and the wrapping around the bare TLVs,</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+     * with none of the reliabili=
ty layer&#39;s fields=2E */</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    struct buffer buf =3D</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+        tls_wrap_control_v2_standalone(&amp;tas_client-&gt;tl=
s_wrap, tas_client, &amp;sid, &amp;payload);</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    assert_int_equal((BPTR(&amp;buf))[0] &gt;&gt; =
P_OPCODE_SHIFT, P_CONTROL_V2);</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* S=
erver side: the stateless path must take the opcode, verify the</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+     * wrapping and leave exact=
ly the TLVs in newbuf, which is what the probe</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+     * parser is then handed=2E */</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    enum first_packet_verdict ver=
dict =3D tls_pre_decrypt_lite(tas_server, &amp;state, &amp;from, &amp;buf);=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equa=
l(verdict, VERDICT_VALID_CONTROL_V2);</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    assert_memory_equal(state=2Epeer_session_id=2Eid, sid=
=2Eid, SID_SIZE);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  assert_int_equal(BLEN(&amp;state=2Enewbuf), BLEN(&amp;payload));</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    assert_memory_equal(BPTR=
(&amp;state=2Enewbuf), BPTR(&amp;payload), BLENZ(&amp;payload));</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    struct probe_request got =3D { 0 };</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(probe_re=
quest_check(&amp;state=2Enewbuf, req=2Etimestamp, 30, &amp;got), PROBE_OK);=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_true(got=
=2Erequest_id =3D=3D req=2Erequest_id);</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    free_tls_pre_decrypt_state(&amp;state);</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    /* Flipping any single byte must fail authenti=
cation: the flip runs over</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+     * the opcode, session id, packet id, HMAC or tag and payload al=
ike=2E Not</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     * fo=
r TLS_WRAP_NONE, where an altered payload is legitimately accepted=2E */</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (tas_server-&gt=
;tls_wrap=2Emode !=3D TLS_WRAP_NONE)</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+        struct buffer copy =3D alloc_buf(BLENZ(&amp;buf));</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+        for (int i =3D 0; i &lt; =
BLEN(&amp;buf); i++)</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+        {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+         =
   buf_reset_len(&amp;copy);</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+            buf_write(&amp;copy, BPTR(&amp;buf), BLENZ(&amp;buf));=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            (BPTR(&=
amp;copy))[i] ^=3D 0xff;</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+            struct tls_pre_decrypt_state tstate =3D { 0 };</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+            verdict =3D tls_pre=
_decrypt_lite(tas_server, &amp;tstate, &amp;from, &amp;copy);</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+            assert_int_equal(verd=
ict, VERDICT_INVALID);</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+            free_tls_pre_decrypt_state(&amp;tstate);</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+        free_buf(&amp;copy);</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    free_buf(&amp;payload);</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+static void</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+test_control_v2_standalone_plain(vo=
id **ut_state)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct tls_auth_sta=
ndalone tas =3D { 0 };</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    struct frame frame =3D { =2Ebuf =3D { =2Eheadroom =3D 200, =2Epayloa=
d_size =3D 1400 }, 0 };</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    tas=2Eframe =3D frame;</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    tas=2Etls_wrap=2Emode =3D TLS_WRAP_NONE;</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    tas=2Eworkbuf =3D alloc_buf(1600);<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    control_v2_standalone_roundtrip(&am=
p;tas, &amp;tas);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    free_tas(&amp;tas=
);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+static void</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+test_control_v2_standalone_tls_auth(void **ut_state)</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    struct tls_auth_standalone tas_server =3D i=
nit_tas_auth(KEY_DIRECTION_NORMAL);</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    struct tls_auth_standalone tas_client =3D init_tas_auth=
(KEY_DIRECTION_INVERSE);</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    packet_id_init(&amp;tas_client=2Etls_wrap=2Eopt=2Epacket_id, 5, 5,=
 &quot;UNITTEST&quot;, 0);</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    /* the server only consumes the tls-auth packet id with packet-i=
d state,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     * whic=
h tls_auth_standalone_init() sets up for the real one */</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    packet_id_init(&amp;tas_server=2Et=
ls_wrap=2Eopt=2Epacket_id, 5, 5, &quot;UNITTEST&quot;, 0);</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    now =3D 0x22446688;</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    control_v2_standalone_roundtrip(&amp;tas_client=
, &amp;tas_server);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    packet_id_free(=
&amp;tas_client=2Etls_wrap=2Eopt=2Epacket_id);</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    packet_id_free(&amp;tas_server=2Etls_wrap=2E=
opt=2Epacket_id);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  free_tas(&amp;tas_client);</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    free_tas(&amp;tas_server);</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static void</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+test_control_v2_standalon=
e_tls_crypt(void **ut_state)</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struc=
t frame frame =3D { =2Ebuf =3D { =2Eheadroom =3D 200, =2Epayload_size =3D 1=
400 }, 0 };</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    stru=
ct tls_auth_standalone tas_server =3D init_tas_crypt(true);</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    struct tls_auth_standalone tas_=
client =3D init_tas_crypt(false);</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    tas_server=2Eframe =3D frame;</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    tas_client=2Eframe =3D frame;</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    packet_id_init(&amp;tas_clien=
t=2Etls_wrap=2Eopt=2Epacket_id, 5, 5, &quot;UNITTEST&quot;, 0);</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    now =3D 0x22446688;</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    control_v2_standalone_roundtrip(&amp;tas_c=
lient, &amp;tas_server);</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    packet_id_=
free(&amp;tas_client=2Etls_wrap=2Eopt=2Epacket_id);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    free_tas(&amp;tas_client);</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    free_tas(&amp;tas_server);=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+</span><br><span> static void</span><=
br><span> test_extract_control_message(void **ut_state)</span><br><span> {<=
/span><br><span>@@ -836,6 +950,9 @@</span><br><span>         cmocka_unit_te=
st(test_generate_reset_packet_resend_wkc),</span><br><span>         cmocka_=
unit_test(test_generate_reset_packet_tls_auth),</span><br><span>         cm=
ocka_unit_test(test_wkc_not_appended_without_key),</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+        cmocka_unit_test(test_control_v2_sta=
ndalone_plain),</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
    cmocka_unit_test(test_control_v2_standalone_tls_auth),</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+        cmocka_unit_test(test_contro=
l_v2_standalone_tls_crypt),</span><br><span>         cmocka_unit_test(test_=
extract_control_message),</span><br><span>         cmocka_unit_test(test_tl=
v_write_u16_wire_format),</span><br><span>         cmocka_unit_test(test_tl=
v_header_roundtrip),</span><br></pre><p>To view, visit <a href=3D"https://g=
errit=2Eopenvpn=2Enet/c/openvpn/+/1744?usp=3Demail">change 1744</a>=2E To u=
nsubscribe, or for help writing mail filters, visit <a href=3D"https://gerr=
it=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope =
itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"ac=
tion" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" hr=
ef=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1744?usp=3Demail"/><meta i=
temprop=3D"name" content=3D"View Change"/></div></div>

<div style=3D"displ=
ay:none"> Gerrit-MessageType: merged </div>
<div style=3D"display:none"> Ge=
rrit-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: ma=
ster </div>
<div style=3D"display:none"> Gerrit-Change-Id: I930d3789e0313aa=
0c3bc51ee5fd1d108343d59f0 </div>
<div style=3D"display:none"> Gerrit-Change=
-Number: 1744 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 35 </div=
>
<div style=3D"display:none"> Gerrit-Owner: Lev Stipakov &lt;lstipakov@gma=
il=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schw=
abe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> =
Gerrit-Reviewer: Ralf Lici &lt;ralf@mandelbit=2Ecom&gt; </div>
<div style=
=3D"display:none"> Gerrit-Reviewer: Steffan Karger &lt;steffan@karger=2Eme&=
gt; </div>
<div style=3D"display:none"> Gerrit-CC: Frank Lichtenheld &lt;fr=
ank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-CC: R=
=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"disp=
lay:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=
=2Enet&gt; </div>

</body></html>
--JO6VSJ4HQfQ=--


--===============7711858947661826341==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============7711858947661826341==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============7711858947661826341==--

