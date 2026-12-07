Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4173A606A31D
	for <openvpn-devel@archiver.kernel.org>; Mon,  7 Dec 2026 13:20:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=klpW/2P+;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=bzGRm72R;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=QcL/GnN7;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=BSpt04BL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=zesRpjaWFrfeFDDC1IPQbEd+WNdx/7uW222+mfc1IIU=; b=klpW/2P+1kYhpBGj4gpHxt0Ufz
	5Cj0XaUFgUiBPpMe5c/G0GNnqNXuTVkAYAdtU79VG3csJ7O2IvnQ/XvrNBL3JmnAy9VjTqWksSDZ4
	SXbQoHiDyoite9How1BfnMDcnAuefUPL1HDPXCkKMfhCrAxVkEKE1Tu9oVFXP9QVD4cQ=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xaYeH-000000004IH-2OkN;
	Mon, 07 Dec 2026 13:20:57 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xaYe4-000000004He-2vjv
 for openvpn-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 13:20:44 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=6brj10VmutiDVQ7xoInuGImVRCZgFTiDDfcvh2BWVEk=; b=bzGRm72R3ki8krt/ziZnyQdFfn
 fX8jx6khG8VFmLLHFYMoMWv1WJ0zDCBuFa4Ms2pIoXTMe6HImrGyvgevOSCPYGyrG33JvW8vBOQ6N
 eg7Y6Gqrqyy0MRjGlIb4mLSUHbgCv76CDGYK2RlhITHIpMGk+oFVXum40ImnxeQXFagY=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=6brj10VmutiDVQ7xoInuGImVRCZgFTiDDfcvh2BWVEk=; b=QcL/GnN7U7sn5BcwpNMnapAS3I
 3ZZwF/pqgABTwMPbJAb7PYr5qeuihKMUw3MIj9n80AbNnIZsF9OFgm4qsyPpNY0ixKu7mijILRtwS
 NoLYCBaN4utZc8NfHiQdJ/5be5s1RyCvYIHBG54kdn1aQ68bx2HUO2C87UZyd3X65RWA=;
Received: from mail-wr1-f44.google.com ([209.85.221.44])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xaYe0-000000003vC-25hS for openvpn-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 13:20:44 +0000
Received: by mail-wr1-f44.google.com with SMTP id
 ffacd0b85a97d-4a7b8abe209so2198202f8f.0
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 07 Dec 2026 05:20:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796649634; x=1797254434; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=6brj10VmutiDVQ7xoInuGImVRCZgFTiDDfcvh2BWVEk=;
 b=BSpt04BLjtmma2hkBs2BteLMesoakrdpXjYLKQQ8QP6569/mi1aurowlj9c3GzlCwT
 9NYvM16HE8x5Q4Agz6VK5M3tgPfsmEApEhH6ld7moMqAW6MaDGrlt6pCMgGg8qaneFEX
 zajAvNJHmq44VKsxJ/G1rz+0wd25u+OOe+HNg98A3SSjetfUsV94f0PMO2fUblJwPWzL
 USFmTCUVgbJBVj6OqDD28IVV/7hwWHwX4gHWNDPA2Wd2p/t2tbZmlrC3Lq421IfZYlUw
 Zels3WzBzdoFF9N2QQov2UXg2B+8s851ZUHvEuxkmkYZmIJTIA9tNFTZ3VDMX7VqcSB8
 ezXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796649634; x=1797254434;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=6brj10VmutiDVQ7xoInuGImVRCZgFTiDDfcvh2BWVEk=;
 b=xyezIwjQPVMTrDoSUVQOeKOnPqREWUYHHQQ1N0smsKrRboQiVysS4Z80uiNH27kvfo
 EoGXPq6o5MuUR9GGl4euCyL5pEwJN1YFHZc/DKz3lq6088UpjgM+/hKR5w7napLL6wl4
 vKIK2ownZfBkWoMSbY7fj5m9Ilm69dkUrubAp7h/IS1iCpvq7eLpdSNbFw6RZkj1xoRB
 PSAlX7hkhGe3MYhzlcy8O2gmaJADrHznw4LKkEqXfvgm1OEOIYYFc/6wTOsvIOy7vuGk
 dPzTCUfAkXjWXyHlzehZ10vNoRvp8Makt5z+mkA+3BzOr8tNSAclgSTmF3MHXbDP/G1S
 4EdA==
X-Gm-Message-State: APuU4Z9Appn7POPGYzK22mfLkw++slv23rkPywrGUAjVycMGaZsIz2Nk
 4vnhEn3Ekw4t8+GKlMLG77RNkwxIrykQwYHsTt2vgOjdRcqvDz29f03cpRaq5RW2SEdRNw8YDWL
 tqYwQ+gIwb+Hg7/HVkiGR/XlnQLCdpfQFkwaRsatQ29MvVTpfFzGbrA6bvxYhOa1bRCnKW//Yfd
 laEdKvNg==
X-Gm-Gg: AZFdTZe9F0WCaX3MutqIYPaxC9G8N12K18HiDfvNku7+Tfkr22zCyn+pYyhq3uFAE08
 T97CTVbqfbM/mL2BThJ/fzu6jSWyU8qe/LSYdWzdggwnSmywtcH5tv0W0C4y4yOF4YquEDJMzmm
 Qjsrl8wRuFdURA6HMuI5BpueklsDsEhpgRQW7Bp3AzqT3XcI4L0cSEraO2+JF29RCQfTYgwaJ4o
 PlUnIOeIcLcRrSvniybM8ytN2I6gnx4/4zYf8i24faPux8YP8smegWVwEcucXUdmqNvHk+JGs1e
 ZBoK4rvqZ+YgQ5yLqYccNyOMDu/8Yh1vd+7p6XPFv/UhZjqB4PbIIxiVshxhfysGWeaExdp8yJn
 Dkcv3NEWzu37a3R0iOcZqJf4c7lWXp2Toyg3DPISjrxID9RB77VgYRRQYCzHl5eBy7qE0m9/+KI
 /X8Xb9F7M4gDDD2MFKZNvcsoUGRwBDUuFgMCc7ARiFmD8bFyDIfT3kZmzE5CNMmVGyIN9MvCvp5
 4yxmWZMH2dBFY4SYKbjx9ztHyuW7vRGhbojDvFEAAve/Sjr5lrxma6ThuqKTdXugcQZhra2iINO
 Uix9TX3o6RXlv2UUa+DMvxoldtA15g8HeUoDNsuZU09l22SRAqhap7zS4nvSX98+S4ER+pfgNW1
 eS2K7ZoBiRqNx+TYH4TGSLTSj8hiXtHnM24WRC4skp5GoC7hVP22Wqfw51RggDn+ybpei7vqiFz
 +YwVV5rnIa+QhC/w==
X-Received: by 2002:a05:600c:3113:b0:4bb:5e6b:49e with SMTP id
 5b1f17b1804b1-4bbeb87716bmr210680585e9.6.1796649633381; 
 Mon, 07 Dec 2026 05:20:33 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe00daf7fsm423691175e9.13.2026.12.07.05.20.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 05:20:32 -0800 (PST)
X-Google-Original-From: "Lev Stipakov (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 7 Dec 2026 13:20:25 +0000
To: Ralf Lici <ralf@mandelbit.com>, Steffan Karger <steffan@karger.me>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 34
X-Gerrit-Change-Id: I930d3789e0313aa0c3bc51ee5fd1d108343d59f0
X-Gerrit-Change-Number: 1744
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/1744?usp=email>
X-Gerrit-Commit: 1dfe74764ab18c0f47ec3bd175b1674728f0e661
In-Reply-To: <gerrit.1782719911000.I930d3789e0313aa0c3bc51ee5fd1d108343d59f0@gerrit.openvpn.net>
References: <gerrit.1782719911000.I930d3789e0313aa0c3bc51ee5fd1d108343d59f0@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzgyNzE5OTExMDAwLkk5MzBkMzc4OWUwMzEzYWEwYzNiYzUxZWU1ZmQxZDEwODM0M2Q1OWYwQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <95b0330fa7d245b55f613680267d953d59b46e8d-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xaYe0-000000003vC-25hS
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
From: "Lev Stipakov \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: lstipakov@gmail.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, razvanc@mailbox.org, ralf@mandelbit.com,
 frank@lichtenheld.com, steffan@karger.me
Cc: "Lev Stipakov \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============1888803250722109373=="
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1888803250722109373==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="h39JgCHQ8fU="; charset=UTF-8

--h39JgCHQ8fU=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Frank Lichtenheld, Lev =
Stipakov, Ralf Lici, R=C4=83zvan Cojocaru=2E

Hello Arne Schwabe, Ralf Lici=
, Steffan Karger, 

I'd like you to reexamine a change=2E Please visit

   =
 https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1744?usp=3Demail

to look at th=
e new patch set (#34)=2E

The change is no longer submittable: checks~Check=
sSubmitRule is unsatisfied now=2E


Change subject: probe: Answer probe req=
uests on the server (P_CONTROL_V2)
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E

probe: Answer probe requests on the server (P_CONTRO=
L_V2)

Let a --mode server UDP listener answer a server probe without creat=
ing
a session, so that probing costs the server no state at all=2E

tls_pre=
_decrypt_lite() now accepts P_CONTROL_V2 and reports it as
VERDICT_VALID_CO=
NTROL_V2, and tls_wrap_control_v2_standalone() wraps a
bare TLV payload the=
 way tls_reset_standalone() wraps a reset, minus
the reliability layer's fi=
elds, which P_CONTROL_V2 does not carry=2E
do_pre_decrypt_check() classifie=
s what arrived with
probe_request_check() and answers with a probe reply na=
ming the request
it answers=2E

A reply is charged against the same budget =
as the reset replies, and
only once one is going to be sent, so that a floo=
d of probes is capped
exactly like a flood of resets=2E A stale request, on=
e whose timestamp is
outside the window, is still answered, but out of a bu=
dget of its own,
a twentieth of --connect-freq-initial per period and at le=
ast one: a
client with an unsynchronised clock can still probe, and a repla=
yed
request gets no more than that=2E That budget's limiter is quiet, since=

saying in the log that a replayed probe hit it would be the flood
writing =
the log=2E

The wire protocol leaves the width of that window to the server=
 and
only gives 10 seconds as an example=2E We take a minute, which is
ordi=
nary clock skew in the field; a client beyond it is not locked
out, its req=
uests are answered from the stale budget=2E

The reply carries as its own s=
ession id the same stateless cookie the
handshake itself hands out, so that=
 the server keeps nothing per probe
and the reply can later stand in for it=
s reset, which is what lets a
client carry on into a handshake from it=2E T=
hat part comes later; for
now the client never sends a probe=2E

Until a la=
ter patch advertises a non-zero connect_lifetime, this server
answers every=
 probe with 0=2E For a probe_only request that is a correct
answer, meaning=
 we hold no state for the client, but a client probing
with probe_only unse=
t has to read it as a refusal and move on to the
next remote rather than fa=
ll back to a normal handshake=2E Our own client
cannot hit this, as it does=
 not probe yet, but it does mean this patch
should not reach a release with=
out the connect_lifetime one=2E

P_CONTROL_WKC_V2, a probe from a tls-crypt=
-v2 client that appends its
wrapped key, is not accepted yet and is rejecte=
d like any other opcode
that does not belong here=2E It needs the key unwra=
pped before the
message can be read, and that follows separately=2E

Change=
-Id: I930d3789e0313aa0c3bc51ee5fd1d108343d59f0
Signed-off-by: Lev Stipakov =
<lev@openvpn=2Enet>
---
M src/openvpn/mudp=2Ec
M src/openvpn/multi=2Ec
M sr=
c/openvpn/multi=2Eh
M src/openvpn/probe=2Eh
M src/openvpn/reflect_filter=2E=
c
M src/openvpn/reflect_filter=2Eh
M src/openvpn/ssl_pkt=2Ec
M src/openvpn/=
ssl_pkt=2Eh
M tests/unit_tests/openvpn/test_pkt=2Ec
9 files changed, 259 in=
sertions(+), 3 deletions(-)


  git pull ssh://gerrit=2Eopenvpn=2Enet:29418=
/openvpn refs/changes/44/1744/34

diff --git a/src/openvpn/mudp=2Ec b/src/o=
penvpn/mudp=2Ec
index 0e1e21d=2E=2E783daf0 100644
--- a/src/openvpn/mudp=2E=
c
+++ b/src/openvpn/mudp=2Ec
@@ -34,6 +34,7 @@
 #include "memdbg=2Eh"
 #inc=
lude "ssl_pkt=2Eh"
 #include "sid_hash=2Eh"
+#include "probe=2Eh"
 
 #ifdef=
 HAVE_SYS_INOTIFY_H
 #include <sys/inotify=2Eh>
@@ -90,6 +91,34 @@
        =
                   "Reset packet from client, sending HMAC based reset chal=
lenge", sock);
 }
 
+/* Send a probe reply back to the peer that sent us a =
probe request,
+ * synchronously and without keeping any state, as the rese=
t path does=2E */
+static void
+send_probe_reply(struct multi_context *m, s=
truct tls_pre_decrypt_state *state,
+                 const struct tls_auth=
_standalone *tas, const struct probe_reply *reply,
+                 const =
struct session_id *own_sid, struct link_socket *sock)
+{
+    struct gc_are=
na gc =3D gc_new();
+
+    /* the message is the reply TLV and nothing else=
 */
+    struct buffer payload =3D alloc_buf_gc(CTRL_MSG_TLV_HEADER_LEN + P=
ROBE_REPLY_LEN, &gc);
+    if (!probe_reply_write(&payload, reply))
+    {
=
+        gc_free(&gc);
+        return;
+    }
+
+    reset_packet_id_send(=
&state->tls_wrap_tmp=2Eopt=2Epacket_id=2Esend);
+    state->tls_wrap_tmp=2E=
opt=2Epacket_id=2Erec=2Einitialized =3D true;
+
+    struct buffer buf =3D
=
+        tls_wrap_control_v2_standalone(&state->tls_wrap_tmp, tas, own_sid,=
 &payload);
+    send_standalone_reply(m, &buf, "Server Probe", "Probe requ=
est from client, sending probe reply",
+                          sock);
+
=
+    gc_free(&gc);
+}
+
 /**
  * Verdict if this packet should create a new=
 session=2E If a packet is invalid
  * or we send out an HMAC based challen=
ge, we do not want to create a new
@@ -227,6 +256,44 @@
 
         return a=
ction;
     }
+    else if (verdict =3D=3D VERDICT_VALID_CONTROL_V2)
+    {=

+        /* read_control_auth() has taken off the opcode, the session id a=
nd
+         * any wrapping, so newbuf is positioned at the TLVs=2E */
+   =
     struct probe_request req =3D { 0 };
+        enum probe_verdict probe =
=3D
+            probe_request_check(&state->newbuf, (uint64_t)now, PROBE_T=
IMESTAMP_WINDOW, &req);
+        if (probe =3D=3D PROBE_INVALID)
+        {=

+            return PRE_DECRYPT_NO_ACTION;
+        }
+
+        /* Check =
the stale budget first=2E Refused stale probes should not
+         * deple=
te the main budget=2E */
+        if (probe =3D=3D PROBE_STALE && !reflect_=
filter_rate_limit_check(m->stale_probe_limiter))
+        {
+            re=
turn PRE_DECRYPT_NO_ACTION;
+        }
+
+        /* Charged only now that =
a reply is going out, so that the probes we
+         * answer are capped e=
xactly like the resets we answer=2E */
+        if (!reflect_filter_rate_li=
mit_check(m->initial_rate_limiter))
+        {
+            return PRE_DECR=
YPT_NO_ACTION;
+        }
+
+        struct probe_reply reply =3D { =2Erequ=
est_id =3D req=2Erequest_id };
+
+        /* We answer with the handshake's=
 own stateless cookie, so we keep
+         * nothing per probe and the rep=
ly can later stand in for our reset=2E */
+        struct session_id sid =
=3D
+            calculate_session_id_hmac(state->peer_session_id, from, hm=
ac_key, handwindow, 0);
+
+        send_probe_reply(m, state, tas, &reply, =
&sid, sock);
+
+        /* a probe never creates a session */
+        retu=
rn PRE_DECRYPT_NO_ACTION;
+    }
 
     /* VERDICT_INVALID */
     return P=
RE_DECRYPT_NO_ACTION;
diff --git a/src/openvpn/multi=2Ec b/src/openvpn/mult=
i=2Ec
index 8dbde76=2E=2Ee083f639 100644
--- a/src/openvpn/multi=2Ec
+++ b/=
src/openvpn/multi=2Ec
@@ -401,6 +401,11 @@
     m->new_connection_limiter =
=3D frequency_limit_init(t->options=2Ecf_max, t->options=2Ecf_per);
     m-=
>initial_rate_limiter =3D
         initial_rate_limit_init(t->options=2Ecf_=
initial_max, t->options=2Ecf_initial_per);
+    /* Stale probe requests get=
 a budget of their own, a twentieth of the
+     * initial packet rate, so =
they cannot crowd out handshakes=2E */
+    m->stale_probe_limiter =3D init=
ial_rate_limit_init(max_int(1, t->options=2Ecf_initial_max / 20),
+        =
                                             t->options=2Ecf_initial_per);
=
+    m->stale_probe_limiter->quiet =3D true;
 
     /*
      * Allocate bro=
adcast/multicast buffer list
@@ -782,6 +787,7 @@
         ifconfig_pool_fre=
e(m->ifconfig_pool);
         frequency_limit_free(m->new_connection_limite=
r);
         initial_rate_limit_free(m->initial_rate_limiter);
+        ini=
tial_rate_limit_free(m->stale_probe_limiter);
         multi_reap_free(m->r=
eaper);
         mroute_helper_free(m->route_helper);
         multi_io_fre=
e(m->multi_io);
diff --git a/src/openvpn/multi=2Eh b/src/openvpn/multi=2Eh
=
index 3d2e932=2E=2Eecc7158 100644
--- a/src/openvpn/multi=2Eh
+++ b/src/ope=
nvpn/multi=2Eh
@@ -194,6 +194,8 @@
     struct ifconfig_pool *ifconfig_pool=
;
     struct frequency_limit *new_connection_limiter;
     struct initial_=
packet_rate_limit *initial_rate_limiter;
+    /** budget for answering prob=
e requests whose timestamp is stale */
+    struct initial_packet_rate_limi=
t *stale_probe_limiter;
     struct mroute_helper *route_helper;
     struc=
t multi_reap *reaper;
     struct mroute_addr local;
diff --git a/src/openv=
pn/probe=2Eh b/src/openvpn/probe=2Eh
index f836416=2E=2E0918d4c 100644
--- =
a/src/openvpn/probe=2Eh
+++ b/src/openvpn/probe=2Eh
@@ -167,6 +167,13 @@
  =
*/
 bool probe_timestamp_in_window(uint64_t probe_ts, uint64_t now, uint64_=
t window_secs);
 
+/* How far a probe request's timestamp may be from ours =
for the request to
+ * count as current=2E The protocol leaves this to the =
server and gives 10
+ * seconds only as an example; a minute of clock skew =
is common in the field,
+ * and a client beyond it is not locked out, it is=
 answered from the smaller
+ * budget the server keeps for stale requests=
=2E */
+#define PROBE_TIMESTAMP_WINDOW 60
+
 /** what probe_request_check()=
 made of a received message */
 enum probe_verdict
 {
diff --git a/src/open=
vpn/reflect_filter=2Ec b/src/openvpn/reflect_filter=2Ec
index 953fff5=2E=2E=
8ba742d 100644
--- a/src/openvpn/reflect_filter=2Ec
+++ b/src/openvpn/refle=
ct_filter=2Ec
@@ -44,7 +44,7 @@
     if (now > irl->last_period_reset + irl=
->period_length)
     {
         int64_t dropped =3D irl->curr_period_count=
er - irl->max_per_period;
-        if (dropped > 0)
+        if (dropped > =
0 && !irl->quiet)
         {
             msg(D_TLS_DEBUG_LOW,
            =
     "Dropped %" PRId64 " initial handshake packets"
@@ -60,7 +60,7 @@
 
  =
   bool over_limit =3D irl->curr_period_counter > irl->max_per_period;
 
- =
   if (over_limit && !irl->warning_displayed)
+    if (over_limit && !irl->=
warning_displayed && !irl->quiet)
     {
         msg(M_WARN,
             =
"Note: --connect-freq-initial %" PRId64 " %d rate limit "
@@ -96,6 +96,7 @@=

     irl->curr_period_counter =3D 0;
     irl->last_period_reset =3D 0;
  =
   irl->warning_displayed =3D false;
+    irl->quiet =3D false;
 
     retu=
rn irl;
 }
diff --git a/src/openvpn/reflect_filter=2Eh b/src/openvpn/reflec=
t_filter=2Eh
index 84915e8c6=2E=2Efce36b5 100644
--- a/src/openvpn/reflect_=
filter=2Eh
+++ b/src/openvpn/reflect_filter=2Eh
@@ -44,6 +44,11 @@
     /* =
we want to warn once per period that packets are being started to
      * b=
e dropped */
     bool warning_displayed;
+
+    /* drop silently: no warni=
ng and no per-period summary in the log=2E For a
+     * limiter that caps =
something an attacker can trigger at will, where the
+     * log messages w=
ould only turn the flood into a second flood */
+    bool quiet;
 };
 
 
di=
ff --git a/src/openvpn/ssl_pkt=2Ec b/src/openvpn/ssl_pkt=2Ec
index b0377f3=
=2E=2E80e365e 100644
--- a/src/openvpn/ssl_pkt=2Ec
+++ b/src/openvpn/ssl_pk=
t=2Ec
@@ -322,7 +322,8 @@
 
     /* Allow only the reset packet or the firs=
t packet of the actual handshake=2E */
     if (op !=3D P_CONTROL_HARD_RESE=
T_CLIENT_V2 && op !=3D P_CONTROL_HARD_RESET_CLIENT_V3
-        && op !=3D P=
_CONTROL_V1 && op !=3D P_CONTROL_WKC_V1 && op !=3D P_ACK_V1)
+        && op=
 !=3D P_CONTROL_V1 && op !=3D P_CONTROL_WKC_V1 && op !=3D P_ACK_V1
+       =
 && op !=3D P_CONTROL_V2)
     {
         /*
          * This can occur due=
 to bogus data or DoS packets=2E
@@ -397,6 +398,10 @@
     {
         retur=
n VERDICT_VALID_WKC_V1;
     }
+    else if (op =3D=3D P_CONTROL_V2)
+    {=

+        return VERDICT_VALID_CONTROL_V2;
+    }
     else
     {
        =
 return VERDICT_VALID_RESET_V2;
@@ -450,6 +455,29 @@
     return buf;
 }
 
=
+struct buffer
+tls_wrap_control_v2_standalone(struct tls_wrap_ctx *ctx, co=
nst struct tls_auth_standalone *tas,
+                               const =
struct session_id *own_sid, const struct buffer *payload)
+{
+    /* Copy b=
uffer here to point at the same data but allow tls_wrap_control
+     * to =
potentially change buf to point to another buffer without
+     * modifying=
 the buffer in tas */
+    struct buffer buf =3D tas->workbuf;
+    ASSERT(=
buf_init(&buf, tas->frame=2Ebuf=2Eheadroom));
+
+    /* A P_CONTROL_V2 mess=
age is the session id and then the TLVs: no ACK
+     * array and no messag=
e id, so the payload goes in as it is=2E */
+    ASSERT(buf_copy(&buf, payl=
oad));
+
+    uint8_t header =3D (uint8_t)(P_CONTROL_V2 << P_OPCODE_SHIFT);=

+
+    /* Add tls-auth/tls-crypt wrapping, this might replace buf with
+  =
   * ctx->work */
+    tls_wrap_control(ctx, header, &buf, own_sid);
+
+   =
 return buf;
+}
+
 struct session_id
 calculate_session_id_hmac(struct sess=
ion_id client_sid, const struct openvpn_sockaddr *from,
                   =
        const uint8_t *key, int handwindow, int offset)
diff --git a/src/op=
envpn/ssl_pkt=2Eh b/src/openvpn/ssl_pkt=2Eh
index 3b45492=2E=2Ed5973691 100=
644
--- a/src/openvpn/ssl_pkt=2Eh
+++ b/src/openvpn/ssl_pkt=2Eh
@@ -133,6 +=
133,9 @@
     VERDICT_VALID_ACK_V1,
     /** The packet is a valid control =
packet with appended wrapped client key */
     VERDICT_VALID_WKC_V1,
+    =
/** This packet is a valid P_CONTROL_V2 message; what it carries is for
+  =
   * the caller to work out from its TLVs=2E */
+    VERDICT_VALID_CONTROL_=
V2,
     /** the packet failed on of the various checks */
     VERDICT_INV=
ALID
 };
@@ -256,6 +259,26 @@
 
 
 /**
+ * Wrap an already-built TLV payloa=
d into a standalone P_CONTROL_V2 packet, to
+ * be sent without a session: =
it prepends the opcode and own_sid and applies
+ * the same tls-auth/tls-cr=
ypt wrapping as any other control channel packet,
+ * but writes none of th=
e reliability layer's fields, which P_CONTROL_V2 does
+ * not have=2E It is=
 to a P_CONTROL_V2 message what tls_reset_standalone() is to
+ * a reset; t=
he probe reply is its first caller=2E
+ *
+ * @param ctx       tls wrapping=
 context, from the pre-decrypt state
+ * @param tas       standalone auth c=
ontext, providing the work buffer
+ * @param own_sid   the session id to se=
nd as ours
+ * @param payload   the TLVs to wrap
+ * @return          the w=
rapped packet, ready to send
+ */
+struct buffer tls_wrap_control_v2_standa=
lone(struct tls_wrap_ctx *ctx,
+                                           =
  const struct tls_auth_standalone *tas,
+                                 =
            const struct session_id *own_sid,
+                            =
                 const struct buffer *payload);
+
+
+/**
  * Extracts a con=
trol channel message from buf and adjusts the size of
  * buf after the mes=
sage has been extracted
  * @param buf   The buffer the message should be e=
xtracted from
diff --git a/tests/unit_tests/openvpn/test_pkt=2Ec b/tests/un=
it_tests/openvpn/test_pkt=2Ec
index 8aa3e1f=2E=2E8496993 100644
--- a/tests=
/unit_tests/openvpn/test_pkt=2Ec
+++ b/tests/unit_tests/openvpn/test_pkt=2E=
c
@@ -38,6 +38,7 @@
 #include "options=2Eh"
 #include "ssl_backend=2Eh"
 #i=
nclude "control_msg=2Eh"
+#include "probe=2Eh"
 #include "ssl_pkt=2Eh"
 #in=
clude "tls_crypt=2Eh"
 
@@ -784,6 +785,119 @@
     free_tas(&tas);
 }
 
+/*=
 Wrap a probe request as a standalone P_CONTROL_V2 with the client side of =
a
+ * tls-auth/tls-crypt pair (or with neither), run it through the server'=
s
+ * stateless first-packet path, and check the verdict, the recovered ses=
sion id
+ * and the payload=2E This is the chain mudp=2Ec walks for a probe=
=2E */
+static void
+control_v2_standalone_roundtrip(struct tls_auth_standa=
lone *tas_client,
+                                struct tls_auth_standalo=
ne *tas_server)
+{
+    struct link_socket_actual from =3D { 0 };
+    stru=
ct tls_pre_decrypt_state state =3D { 0 };
+    struct session_id sid =3D { =
{ 0x0b, 1, 2, 3, 4, 5, 6, 0x0b } };
+
+    const struct probe_request req =
=3D {
+        =2Erequest_id =3D 0xdeadbeefcafef00dULL,
+        =2Etimesta=
mp =3D 0x22446688,
+        =2Eflags =3D PROBE_REQUEST_FLAG_PROBE_ONLY,
+  =
  };
+    struct buffer payload =3D alloc_buf(64);
+    assert_true(probe_r=
equest_write(&payload, &req));
+
+    /* Client side: opcode, session id an=
d the wrapping around the bare TLVs,
+     * with none of the reliability l=
ayer's fields=2E */
+    struct buffer buf =3D
+        tls_wrap_control_v2=
_standalone(&tas_client->tls_wrap, tas_client, &sid, &payload);
+    assert=
_int_equal((BPTR(&buf))[0] >> P_OPCODE_SHIFT, P_CONTROL_V2);
+
+    /* Serv=
er side: the stateless path must take the opcode, verify the
+     * wrappi=
ng and leave exactly the TLVs in newbuf, which is what the probe
+     * pa=
rser is then handed=2E */
+    enum first_packet_verdict verdict =3D tls_pr=
e_decrypt_lite(tas_server, &state, &from, &buf);
+    assert_int_equal(verd=
ict, VERDICT_VALID_CONTROL_V2);
+    assert_memory_equal(state=2Epeer_sessi=
on_id=2Eid, sid=2Eid, SID_SIZE);
+    assert_int_equal(BLEN(&state=2Enewbuf=
), BLEN(&payload));
+    assert_memory_equal(BPTR(&state=2Enewbuf), BPTR(&p=
ayload), BLENZ(&payload));
+
+    struct probe_request got =3D { 0 };
+    =
assert_int_equal(probe_request_check(&state=2Enewbuf, req=2Etimestamp, 30, =
&got), PROBE_OK);
+    assert_true(got=2Erequest_id =3D=3D req=2Erequest_id=
);
+    free_tls_pre_decrypt_state(&state);
+
+    /* Flipping any single b=
yte must fail authentication: the flip runs over
+     * the opcode, sessio=
n id, packet id, HMAC or tag and payload alike=2E Not
+     * for TLS_WRAP_=
NONE, where an altered payload is legitimately accepted=2E */
+    if (tas_=
server->tls_wrap=2Emode !=3D TLS_WRAP_NONE)
+    {
+        struct buffer c=
opy =3D alloc_buf(BLENZ(&buf));
+        for (int i =3D 0; i < BLEN(&buf); =
i++)
+        {
+            buf_reset_len(&copy);
+            buf_write(&=
copy, BPTR(&buf), BLENZ(&buf));
+            (BPTR(&copy))[i] ^=3D 0xff;
+ =
           struct tls_pre_decrypt_state tstate =3D { 0 };
+            verd=
ict =3D tls_pre_decrypt_lite(tas_server, &tstate, &from, &copy);
+         =
   assert_int_equal(verdict, VERDICT_INVALID);
+            free_tls_pre_de=
crypt_state(&tstate);
+        }
+        free_buf(&copy);
+    }
+
+    fr=
ee_buf(&payload);
+}
+
+static void
+test_control_v2_standalone_plain(void =
**ut_state)
+{
+    struct tls_auth_standalone tas =3D { 0 };
+    struct f=
rame frame =3D { =2Ebuf =3D { =2Eheadroom =3D 200, =2Epayload_size =3D 1400=
 }, 0 };
+    tas=2Eframe =3D frame;
+    tas=2Etls_wrap=2Emode =3D TLS_WRA=
P_NONE;
+    tas=2Eworkbuf =3D alloc_buf(1600);
+
+    control_v2_standalon=
e_roundtrip(&tas, &tas);
+
+    free_tas(&tas);
+}
+
+static void
+test_con=
trol_v2_standalone_tls_auth(void **ut_state)
+{
+    struct tls_auth_standa=
lone tas_server =3D init_tas_auth(KEY_DIRECTION_NORMAL);
+    struct tls_au=
th_standalone tas_client =3D init_tas_auth(KEY_DIRECTION_INVERSE);
+    pac=
ket_id_init(&tas_client=2Etls_wrap=2Eopt=2Epacket_id, 5, 5, "UNITTEST", 0);=

+    /* the server only consumes the tls-auth packet id with packet-id sta=
te,
+     * which tls_auth_standalone_init() sets up for the real one */
+ =
   packet_id_init(&tas_server=2Etls_wrap=2Eopt=2Epacket_id, 5, 5, "UNITTEST=
", 0);
+
+    now =3D 0x22446688;
+    control_v2_standalone_roundtrip(&tas=
_client, &tas_server);
+
+    packet_id_free(&tas_client=2Etls_wrap=2Eopt=
=2Epacket_id);
+    packet_id_free(&tas_server=2Etls_wrap=2Eopt=2Epacket_id=
);
+    free_tas(&tas_client);
+    free_tas(&tas_server);
+}
+
+static voi=
d
+test_control_v2_standalone_tls_crypt(void **ut_state)
+{
+    struct fra=
me frame =3D { =2Ebuf =3D { =2Eheadroom =3D 200, =2Epayload_size =3D 1400 }=
, 0 };
+    struct tls_auth_standalone tas_server =3D init_tas_crypt(true);=

+    struct tls_auth_standalone tas_client =3D init_tas_crypt(false);
+   =
 tas_server=2Eframe =3D frame;
+    tas_client=2Eframe =3D frame;
+    pack=
et_id_init(&tas_client=2Etls_wrap=2Eopt=2Epacket_id, 5, 5, "UNITTEST", 0);
=
+
+    now =3D 0x22446688;
+    control_v2_standalone_roundtrip(&tas_client=
, &tas_server);
+
+    packet_id_free(&tas_client=2Etls_wrap=2Eopt=2Epacket=
_id);
+    free_tas(&tas_client);
+    free_tas(&tas_server);
+}
+
 static =
void
 test_extract_control_message(void **ut_state)
 {
@@ -836,6 +950,9 @@
=
         cmocka_unit_test(test_generate_reset_packet_resend_wkc),
         =
cmocka_unit_test(test_generate_reset_packet_tls_auth),
         cmocka_unit=
_test(test_wkc_not_appended_without_key),
+        cmocka_unit_test(test_co=
ntrol_v2_standalone_plain),
+        cmocka_unit_test(test_control_v2_stand=
alone_tls_auth),
+        cmocka_unit_test(test_control_v2_standalone_tls_c=
rypt),
         cmocka_unit_test(test_extract_control_message),
         cm=
ocka_unit_test(test_tlv_write_u16_wire_format),
         cmocka_unit_test(t=
est_tlv_header_roundtrip),

-- 
To view, visit https://gerrit=2Eopenvpn=2En=
et/c/openvpn/+/1744?usp=3Demail
To unsubscribe, or for help writing mail fi=
lters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-Me=
ssageType: newpatchset
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit=
-Change-Id: I930d3789e0313aa0c3bc51ee5fd1d108343d59f0
Gerrit-Change-Number:=
 1744
Gerrit-PatchSet: 34
Gerrit-Owner: Lev Stipakov <lstipakov@gmail=2Ecom=
>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewe=
r: Ralf Lici <ralf@mandelbit=2Ecom>
Gerrit-Reviewer: Steffan Karger <steffa=
n@karger=2Eme>
Gerrit-CC: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerri=
t-CC: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-CC: openvpn-devel=
 <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Ralf Lici <ral=
f@mandelbit=2Ecom>
Gerrit-Attention: Lev Stipakov <lstipakov@gmail=2Ecom>
G=
errit-Attention: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Attent=
ion: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Attention: Frank Lich=
tenheld <frank@lichtenheld=2Ecom>

--h39JgCHQ8fU=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Frank Lichtenheld, Lev Stipakov, Ralf L=
ici, R=C4=83zvan Cojocaru=2E </p>
<p>Lev Stipakov <strong>uploaded patch se=
t #34</strong> to this change=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/1744?usp=3Demail">View Change</a></p><p>The change is no=
 longer submittable: checks~ChecksSubmitRule is unsatisfied now=2E</p><pre =
class=3D"blocks" style=3D"font-family: monospace,monospace; white-space: pr=
e-wrap;">probe: Answer probe requests on the server (P_CONTROL_V2)<br><br>L=
et a --mode server UDP listener answer a server probe without creating<br>a=
 session, so that probing costs the server no state at all=2E<br><br>tls_pr=
e_decrypt_lite() now accepts P_CONTROL_V2 and reports it as<br>VERDICT_VALI=
D_CONTROL_V2, and tls_wrap_control_v2_standalone() wraps a<br>bare TLV payl=
oad the way tls_reset_standalone() wraps a reset, minus<br>the reliability =
layer&#39;s fields, which P_CONTROL_V2 does not carry=2E<br>do_pre_decrypt_=
check() classifies what arrived with<br>probe_request_check() and answers w=
ith a probe reply naming the request<br>it answers=2E<br><br>A reply is cha=
rged against the same budget as the reset replies, and<br>only once one is =
going to be sent, so that a flood of probes is capped<br>exactly like a flo=
od of resets=2E A stale request, one whose timestamp is<br>outside the wind=
ow, is still answered, but out of a budget of its own,<br>a twentieth of --=
connect-freq-initial per period and at least one: a<br>client with an unsyn=
chronised clock can still probe, and a replayed<br>request gets no more tha=
n that=2E That budget&#39;s limiter is quiet, since<br>saying in the log th=
at a replayed probe hit it would be the flood<br>writing the log=2E<br><br>=
The wire protocol leaves the width of that window to the server and<br>only=
 gives 10 seconds as an example=2E We take a minute, which is<br>ordinary c=
lock skew in the field; a client beyond it is not locked<br>out, its reques=
ts are answered from the stale budget=2E<br><br>The reply carries as its ow=
n session id the same stateless cookie the<br>handshake itself hands out, s=
o that the server keeps nothing per probe<br>and the reply can later stand =
in for its reset, which is what lets a<br>client carry on into a handshake =
from it=2E That part comes later; for<br>now the client never sends a probe=
=2E<br><br>Until a later patch advertises a non-zero connect_lifetime, this=
 server<br>answers every probe with 0=2E For a probe_only request that is a=
 correct<br>answer, meaning we hold no state for the client, but a client p=
robing<br>with probe_only unset has to read it as a refusal and move on to =
the<br>next remote rather than fall back to a normal handshake=2E Our own c=
lient<br>cannot hit this, as it does not probe yet, but it does mean this p=
atch<br>should not reach a release without the connect_lifetime one=2E<br><=
br>P_CONTROL_WKC_V2, a probe from a tls-crypt-v2 client that appends its<br=
>wrapped key, is not accepted yet and is rejected like any other opcode<br>=
that does not belong here=2E It needs the key unwrapped before the<br>messa=
ge can be read, and that follows separately=2E<br><br>Change-Id: I930d3789e=
0313aa0c3bc51ee5fd1d108343d59f0<br>Signed-off-by: Lev Stipakov &lt;lev@open=
vpn=2Enet&gt;<br>---<br>M src/openvpn/mudp=2Ec<br>M src/openvpn/multi=2Ec<b=
r>M src/openvpn/multi=2Eh<br>M src/openvpn/probe=2Eh<br>M src/openvpn/refle=
ct_filter=2Ec<br>M src/openvpn/reflect_filter=2Eh<br>M src/openvpn/ssl_pkt=
=2Ec<br>M src/openvpn/ssl_pkt=2Eh<br>M tests/unit_tests/openvpn/test_pkt=2E=
c<br>9 files changed, 259 insertions(+), 3 deletions(-)<br><br></pre><pre c=
lass=3D"blocks" style=3D"font-family: monospace,monospace; white-space: pre=
-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/44=
/1744/34</pre><pre style=3D"font-family: monospace,monospace; white-space: =
pre-wrap;"><span>diff --git a/src/openvpn/mudp=2Ec b/src/openvpn/mudp=2Ec</=
span><br><span>index 0e1e21d=2E=2E783daf0 100644</span><br><span>--- a/src/=
openvpn/mudp=2Ec</span><br><span>+++ b/src/openvpn/mudp=2Ec</span><br><span=
>@@ -34,6 +34,7 @@</span><br><span> #include &quot;memdbg=2Eh&quot;</span><=
br><span> #include &quot;ssl_pkt=2Eh&quot;</span><br><span> #include &quot;=
sid_hash=2Eh&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#=
include &quot;probe=2Eh&quot;</span><br><span> </span><br><span> #ifdef HAV=
E_SYS_INOTIFY_H</span><br><span> #include &lt;sys/inotify=2Eh&gt;</span><br=
><span>@@ -90,6 +91,34 @@</span><br><span>                           &quot;=
Reset packet from client, sending HMAC based reset challenge&quot;, sock);<=
/span><br><span> }</span><br><span> </span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+/* Send a probe reply back to the peer that sent us a prob=
e request,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * synchr=
onously and without keeping any state, as the reset path does=2E */</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+static void</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+send_probe_reply(struct multi_conte=
xt *m, struct tls_pre_decrypt_state *state,</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+                 const struct tls_auth_standalone *=
tas, const struct probe_reply *reply,</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+                 const struct session_id *own_sid, struct=
 link_socket *sock)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct gc_aren=
a gc =3D gc_new();</span><br><span style=3D"color: hsl(120, 100%, 40%);">+<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* the message i=
s the reply TLV and nothing else */</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    struct buffer payload =3D alloc_buf_gc(CTRL_MSG_TLV_HEA=
DER_LEN + PROBE_REPLY_LEN, &amp;gc);</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    if (!probe_reply_write(&amp;payload, reply))</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        gc_free(&amp;gc);</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+        return;</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    reset_packet_id_send(&amp;state-&gt;tls_wrap_tmp=2Eopt=2Epacket_id=
=2Esend);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    state-=
&gt;tls_wrap_tmp=2Eopt=2Epacket_id=2Erec=2Einitialized =3D true;</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    struct buffer buf =3D</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        tls_wrap_control_v2_standalone(&a=
mp;state-&gt;tls_wrap_tmp, tas, own_sid, &amp;payload);</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    send_standalone_reply(m, &amp;buf, =
&quot;Server Probe&quot;, &quot;Probe request from client, sending probe re=
ply&quot;,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+         =
                 sock);</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    gc_free(&am=
p;gc);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span> /**</span><br=
><span>  * Verdict if this packet should create a new session=2E If a packe=
t is invalid</span><br><span>  * or we send out an HMAC based challenge, we=
 do not want to create a new</span><br><span>@@ -227,6 +256,44 @@</span><br=
><span> </span><br><span>         return action;</span><br><span>     }</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    else if (verdict =
=3D=3D VERDICT_VALID_CONTROL_V2)</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
       /* read_control_auth() has taken off the opcode, the session id and<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+         * any wrapp=
ing, so newbuf is positioned at the TLVs=2E */</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+        struct probe_request req =3D { 0 };</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+        enum probe_verdi=
ct probe =3D</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
     probe_request_check(&amp;state-&gt;newbuf, (uint64_t)now, PROBE_TIMEST=
AMP_WINDOW, &amp;req);</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+        if (probe =3D=3D PROBE_INVALID)</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+        {</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+            return PRE_DECRYPT_NO_ACTION;</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+        /* Check the stale budget first=2E Refused stale probes shoul=
d not</span><br><span style=3D"color: hsl(120, 100%, 40%);">+         * dep=
lete the main budget=2E */</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+        if (probe =3D=3D PROBE_STALE &amp;&amp; !reflect_filter_rate=
_limit_check(m-&gt;stale_probe_limiter))</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+        {</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+            return PRE_DECRYPT_NO_ACTION;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+        /* Charged only now that a reply is going out, so that the pro=
bes we</span><br><span style=3D"color: hsl(120, 100%, 40%);">+         * an=
swer are capped exactly like the resets we answer=2E */</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+        if (!reflect_filter_rate_limit_=
check(m-&gt;initial_rate_limiter))</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+        {</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+            return PRE_DECRYPT_NO_ACTION;</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
      struct probe_reply reply =3D { =2Erequest_id =3D req=2Erequest_id };<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+        /* We answer with the handshake=
&#39;s own stateless cookie, so we keep</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+         * nothing per probe and the reply can later st=
and in for our reset=2E */</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+        struct session_id sid =3D</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+            calculate_session_id_hmac(state-&gt;peer_s=
ession_id, from, hmac_key, handwindow, 0);</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+        send_probe_reply(m, state, tas, &amp;reply, &amp;sid, sock);</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        /* a probe never creates a sessio=
n */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        return =
PRE_DECRYPT_NO_ACTION;</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    }</span><br><span> </span><br><span>     /* VERDICT_INVALID */</span=
><br><span>     return PRE_DECRYPT_NO_ACTION;</span><br><span>diff --git a/=
src/openvpn/multi=2Ec b/src/openvpn/multi=2Ec</span><br><span>index 8dbde76=
=2E=2Ee083f639 100644</span><br><span>--- a/src/openvpn/multi=2Ec</span><br=
><span>+++ b/src/openvpn/multi=2Ec</span><br><span>@@ -401,6 +401,11 @@</sp=
an><br><span>     m-&gt;new_connection_limiter =3D frequency_limit_init(t-&=
gt;options=2Ecf_max, t-&gt;options=2Ecf_per);</span><br><span>     m-&gt;in=
itial_rate_limiter =3D</span><br><span>         initial_rate_limit_init(t-&=
gt;options=2Ecf_initial_max, t-&gt;options=2Ecf_initial_per);</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    /* Stale probe requests get a=
 budget of their own, a twentieth of the</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+     * initial packet rate, so they cannot crowd out h=
andshakes=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
m-&gt;stale_probe_limiter =3D initial_rate_limit_init(max_int(1, t-&gt;opti=
ons=2Ecf_initial_max / 20),</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+                                                     t-&gt;options=
=2Ecf_initial_per);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    m-&gt;stale_probe_limiter-&gt;quiet =3D true;</span><br><span> </span><=
br><span>     /*</span><br><span>      * Allocate broadcast/multicast buffe=
r list</span><br><span>@@ -782,6 +787,7 @@</span><br><span>         ifconfi=
g_pool_free(m-&gt;ifconfig_pool);</span><br><span>         frequency_limit_=
free(m-&gt;new_connection_limiter);</span><br><span>         initial_rate_l=
imit_free(m-&gt;initial_rate_limiter);</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+        initial_rate_limit_free(m-&gt;stale_probe_limite=
r);</span><br><span>         multi_reap_free(m-&gt;reaper);</span><br><span=
>         mroute_helper_free(m-&gt;route_helper);</span><br><span>         =
multi_io_free(m-&gt;multi_io);</span><br><span>diff --git a/src/openvpn/mul=
ti=2Eh b/src/openvpn/multi=2Eh</span><br><span>index 3d2e932=2E=2Eecc7158 1=
00644</span><br><span>--- a/src/openvpn/multi=2Eh</span><br><span>+++ b/src=
/openvpn/multi=2Eh</span><br><span>@@ -194,6 +194,8 @@</span><br><span>    =
 struct ifconfig_pool *ifconfig_pool;</span><br><span>     struct frequency=
_limit *new_connection_limiter;</span><br><span>     struct initial_packet_=
rate_limit *initial_rate_limiter;</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    /** budget for answering probe requests whose timestamp i=
s stale */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struc=
t initial_packet_rate_limit *stale_probe_limiter;</span><br><span>     stru=
ct mroute_helper *route_helper;</span><br><span>     struct multi_reap *rea=
per;</span><br><span>     struct mroute_addr local;</span><br><span>diff --=
git a/src/openvpn/probe=2Eh b/src/openvpn/probe=2Eh</span><br><span>index f=
836416=2E=2E0918d4c 100644</span><br><span>--- a/src/openvpn/probe=2Eh</spa=
n><br><span>+++ b/src/openvpn/probe=2Eh</span><br><span>@@ -167,6 +167,13 @=
@</span><br><span>  */</span><br><span> bool probe_timestamp_in_window(uint=
64_t probe_ts, uint64_t now, uint64_t window_secs);</span><br><span> </span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+/* How far a probe reques=
t&#39;s timestamp may be from ours for the request to</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+ * count as current=2E The protocol leave=
s this to the server and gives 10</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+ * seconds only as an example; a minute of clock skew is comm=
on in the field,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * =
and a client beyond it is not locked out, it is answered from the smaller</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * budget the server =
keeps for stale requests=2E */</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+#define PROBE_TIMESTAMP_WINDOW 60</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+</span><br><span> /** what probe_request_check() m=
ade of a received message */</span><br><span> enum probe_verdict</span><br>=
<span> {</span><br><span>diff --git a/src/openvpn/reflect_filter=2Ec b/src/=
openvpn/reflect_filter=2Ec</span><br><span>index 953fff5=2E=2E8ba742d 10064=
4</span><br><span>--- a/src/openvpn/reflect_filter=2Ec</span><br><span>+++ =
b/src/openvpn/reflect_filter=2Ec</span><br><span>@@ -44,7 +44,7 @@</span><b=
r><span>     if (now &gt; irl-&gt;last_period_reset + irl-&gt;period_length=
)</span><br><span>     {</span><br><span>         int64_t dropped =3D irl-&=
gt;curr_period_counter - irl-&gt;max_per_period;</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-        if (dropped &gt; 0)</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+        if (dropped &gt; 0 &amp;&amp; !i=
rl-&gt;quiet)</span><br><span>         {</span><br><span>             msg(D=
_TLS_DEBUG_LOW,</span><br><span>                 &quot;Dropped %&quot; PRId=
64 &quot; initial handshake packets&quot;</span><br><span>@@ -60,7 +60,7 @@=
</span><br><span> </span><br><span>     bool over_limit =3D irl-&gt;curr_pe=
riod_counter &gt; irl-&gt;max_per_period;</span><br><span> </span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-    if (over_limit &amp;&amp; !irl-&g=
t;warning_displayed)</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    if (over_limit &amp;&amp; !irl-&gt;warning_displayed &amp;&amp; !irl-&=
gt;quiet)</span><br><span>     {</span><br><span>         msg(M_WARN,</span=
><br><span>             &quot;Note: --connect-freq-initial %&quot; PRId64 &=
quot; %d rate limit &quot;</span><br><span>@@ -96,6 +96,7 @@</span><br><spa=
n>     irl-&gt;curr_period_counter =3D 0;</span><br><span>     irl-&gt;last=
_period_reset =3D 0;</span><br><span>     irl-&gt;warning_displayed =3D fal=
se;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    irl-&gt;quie=
t =3D false;</span><br><span> </span><br><span>     return irl;</span><br><=
span> }</span><br><span>diff --git a/src/openvpn/reflect_filter=2Eh b/src/o=
penvpn/reflect_filter=2Eh</span><br><span>index 84915e8c6=2E=2Efce36b5 1006=
44</span><br><span>--- a/src/openvpn/reflect_filter=2Eh</span><br><span>+++=
 b/src/openvpn/reflect_filter=2Eh</span><br><span>@@ -44,6 +44,11 @@</span>=
<br><span>     /* we want to warn once per period that packets are being st=
arted to</span><br><span>      * be dropped */</span><br><span>     bool wa=
rning_displayed;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* drop silently: =
no warning and no per-period summary in the log=2E For a</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+     * limiter that caps something an =
attacker can trigger at will, where the</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+     * log messages would only turn the flood into a se=
cond flood */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    bo=
ol quiet;</span><br><span> };</span><br><span> </span><br><span> </span><br=
><span>diff --git a/src/openvpn/ssl_pkt=2Ec b/src/openvpn/ssl_pkt=2Ec</span=
><br><span>index b0377f3=2E=2E80e365e 100644</span><br><span>--- a/src/open=
vpn/ssl_pkt=2Ec</span><br><span>+++ b/src/openvpn/ssl_pkt=2Ec</span><br><sp=
an>@@ -322,7 +322,8 @@</span><br><span> </span><br><span>     /* Allow only=
 the reset packet or the first packet of the actual handshake=2E */</span><=
br><span>     if (op !=3D P_CONTROL_HARD_RESET_CLIENT_V2 &amp;&amp; op !=3D=
 P_CONTROL_HARD_RESET_CLIENT_V3</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-        &amp;&amp; op !=3D P_CONTROL_V1 &amp;&amp; op !=3D P_CONT=
ROL_WKC_V1 &amp;&amp; op !=3D P_ACK_V1)</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+        &amp;&amp; op !=3D P_CONTROL_V1 &amp;&amp; op !=
=3D P_CONTROL_WKC_V1 &amp;&amp; op !=3D P_ACK_V1</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+        &amp;&amp; op !=3D P_CONTROL_V2)</span=
><br><span>     {</span><br><span>         /*</span><br><span>          * T=
his can occur due to bogus data or DoS packets=2E</span><br><span>@@ -397,6=
 +398,10 @@</span><br><span>     {</span><br><span>         return VERDICT_=
VALID_WKC_V1;</span><br><span>     }</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    else if (op =3D=3D P_CONTROL_V2)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+        return VERDICT_VALID_CONTROL_V2;</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span>     else</s=
pan><br><span>     {</span><br><span>         return VERDICT_VALID_RESET_V2=
;</span><br><span>@@ -450,6 +455,29 @@</span><br><span>     return buf;</sp=
an><br><span> }</span><br><span> </span><br><span style=3D"color: hsl(120, =
100%, 40%);">+struct buffer</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+tls_wrap_control_v2_standalone(struct tls_wrap_ctx *ctx, const stru=
ct tls_auth_standalone *tas,</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+                               const struct session_id *own_sid, c=
onst struct buffer *payload)</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* Co=
py buffer here to point at the same data but allow tls_wrap_control</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+     * to potentially chang=
e buf to point to another buffer without</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+     * modifying the buffer in tas */</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    struct buffer buf =3D tas-&gt;wo=
rkbuf;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    ASSERT(bu=
f_init(&amp;buf, tas-&gt;frame=2Ebuf=2Eheadroom));</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    /* A P_CONTROL_V2 message is the session id and then the TL=
Vs: no ACK</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     * ar=
ray and no message id, so the payload goes in as it is=2E */</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    ASSERT(buf_copy(&amp;buf, payl=
oad));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    uint8_t header =3D (uint8_t)=
(P_CONTROL_V2 &lt;&lt; P_OPCODE_SHIFT);</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    /* Add tls-auth/tls-crypt wrapping, this might replace buf with</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+     * ctx-&gt;work */</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    tls_wrap_control(ct=
x, header, &amp;buf, own_sid);</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    retu=
rn buf;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span> struct sessi=
on_id</span><br><span> calculate_session_id_hmac(struct session_id client_s=
id, const struct openvpn_sockaddr *from,</span><br><span>                  =
         const uint8_t *key, int handwindow, int offset)</span><br><span>di=
ff --git a/src/openvpn/ssl_pkt=2Eh b/src/openvpn/ssl_pkt=2Eh</span><br><spa=
n>index 3b45492=2E=2Ed5973691 100644</span><br><span>--- a/src/openvpn/ssl_=
pkt=2Eh</span><br><span>+++ b/src/openvpn/ssl_pkt=2Eh</span><br><span>@@ -1=
33,6 +133,9 @@</span><br><span>     VERDICT_VALID_ACK_V1,</span><br><span> =
    /** The packet is a valid control packet with appended wrapped client k=
ey */</span><br><span>     VERDICT_VALID_WKC_V1,</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    /** This packet is a valid P_CONTROL_V2 me=
ssage; what it carries is for</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+     * the caller to work out from its TLVs=2E */</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    VERDICT_VALID_CONTROL_V2,</span=
><br><span>     /** the packet failed on of the various checks */</span><br=
><span>     VERDICT_INVALID</span><br><span> };</span><br><span>@@ -256,6 +=
259,26 @@</span><br><span> </span><br><span> </span><br><span> /**</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+ * Wrap an already-built TLV=
 payload into a standalone P_CONTROL_V2 packet, to</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+ * be sent without a session: it prepends th=
e opcode and own_sid and applies</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+ * the same tls-auth/tls-crypt wrapping as any other control c=
hannel packet,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * bu=
t writes none of the reliability layer&#39;s fields, which P_CONTROL_V2 doe=
s</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * not have=2E It =
is to a P_CONTROL_V2 message what tls_reset_standalone() is to</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+ * a reset; the probe reply is i=
ts first caller=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
*</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * @param ctx     =
  tls wrapping context, from the pre-decrypt state</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+ * @param tas       standalone auth context,=
 providing the work buffer</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+ * @param own_sid   the session id to send as ours</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+ * @param payload   the TLVs to wrap<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * @return          =
the wrapped packet, ready to send</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+ */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+st=
ruct buffer tls_wrap_control_v2_standalone(struct tls_wrap_ctx *ctx,</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+                          =
                   const struct tls_auth_standalone *tas,</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+                                     =
        const struct session_id *own_sid,</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+                                             const st=
ruct buffer *payload);</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+/**</span><br><span>  * Extracts a =
control channel message from buf and adjusts the size of</span><br><span>  =
* buf after the message has been extracted</span><br><span>  * @param buf  =
 The buffer the message should be extracted from</span><br><span>diff --git=
 a/tests/unit_tests/openvpn/test_pkt=2Ec b/tests/unit_tests/openvpn/test_pk=
t=2Ec</span><br><span>index 8aa3e1f=2E=2E8496993 100644</span><br><span>---=
 a/tests/unit_tests/openvpn/test_pkt=2Ec</span><br><span>+++ b/tests/unit_t=
ests/openvpn/test_pkt=2Ec</span><br><span>@@ -38,6 +38,7 @@</span><br><span=
> #include &quot;options=2Eh&quot;</span><br><span> #include &quot;ssl_back=
end=2Eh&quot;</span><br><span> #include &quot;control_msg=2Eh&quot;</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+#include &quot;probe=2Eh&qu=
ot;</span><br><span> #include &quot;ssl_pkt=2Eh&quot;</span><br><span> #inc=
lude &quot;tls_crypt=2Eh&quot;</span><br><span> </span><br><span>@@ -784,6 =
+785,119 @@</span><br><span>     free_tas(&amp;tas);</span><br><span> }</sp=
an><br><span> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* Wr=
ap a probe request as a standalone P_CONTROL_V2 with the client side of a</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * tls-auth/tls-crypt=
 pair (or with neither), run it through the server&#39;s</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+ * stateless first-packet path, and ch=
eck the verdict, the recovered session id</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+ * and the payload=2E This is the chain mudp=2Ec walk=
s for a probe=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
static void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+control_=
v2_standalone_roundtrip(struct tls_auth_standalone *tas_client,</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+                               =
 struct tls_auth_standalone *tas_server)</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    struct link_socket_actual from =3D { 0 };</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    struct tls_pre_decrypt_state state =3D { 0=
 };</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct sessi=
on_id sid =3D { { 0x0b, 1, 2, 3, 4, 5, 6, 0x0b } };</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    const struct probe_request req =3D {</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+        =2Erequest_id =3D 0xdeadbeefcaf=
ef00dULL,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
=2Etimestamp =3D 0x22446688,</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+        =2Eflags =3D PROBE_REQUEST_FLAG_PROBE_ONLY,</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    };</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    struct buffer payload =3D alloc_buf(64);</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_true(probe_=
request_write(&amp;payload, &amp;req));</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    /* Client side: opcode, session id and the wrapping around the bare TL=
Vs,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     * with none=
 of the reliability layer&#39;s fields=2E */</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    struct buffer buf =3D</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+        tls_wrap_control_v2_standalone(&amp;=
tas_client-&gt;tls_wrap, tas_client, &amp;sid, &amp;payload);</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal((BPTR(&amp;b=
uf))[0] &gt;&gt; P_OPCODE_SHIFT, P_CONTROL_V2);</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    /* Server side: the stateless path must take the opcode, verif=
y the</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     * wrappin=
g and leave exactly the TLVs in newbuf, which is what the probe</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+     * parser is then handed=2E=
 */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    enum first_p=
acket_verdict verdict =3D tls_pre_decrypt_lite(tas_server, &amp;state, &amp=
;from, &amp;buf);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  assert_int_equal(verdict, VERDICT_VALID_CONTROL_V2);</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    assert_memory_equal(state=2Epeer_ses=
sion_id=2Eid, sid=2Eid, SID_SIZE);</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    assert_int_equal(BLEN(&amp;state=2Enewbuf), BLEN(&amp;pa=
yload));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_=
memory_equal(BPTR(&amp;state=2Enewbuf), BPTR(&amp;payload), BLENZ(&amp;payl=
oad));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    struct probe_request got =3D=
 { 0 };</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_i=
nt_equal(probe_request_check(&amp;state=2Enewbuf, req=2Etimestamp, 30, &amp=
;got), PROBE_OK);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  assert_true(got=2Erequest_id =3D=3D req=2Erequest_id);</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    free_tls_pre_decrypt_state(&amp;st=
ate);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    /* Flipping any single byte m=
ust fail authentication: the flip runs over</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+     * the opcode, session id, packet id, HMAC or t=
ag and payload alike=2E Not</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+     * for TLS_WRAP_NONE, where an altered payload is legitimately =
accepted=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    i=
f (tas_server-&gt;tls_wrap=2Emode !=3D TLS_WRAP_NONE)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+        struct buffer copy =3D alloc_buf(BLENZ(&amp;buf=
));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        for (int=
 i =3D 0; i &lt; BLEN(&amp;buf); i++)</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+        {</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+            buf_reset_len(&amp;copy);</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+            buf_write(&amp;copy, BPTR(&amp;buf), =
BLENZ(&amp;buf));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
          (BPTR(&amp;copy))[i] ^=3D 0xff;</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+            struct tls_pre_decrypt_state tstate =3D {=
 0 };</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            ve=
rdict =3D tls_pre_decrypt_lite(tas_server, &amp;tstate, &amp;from, &amp;cop=
y);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            asse=
rt_int_equal(verdict, VERDICT_INVALID);</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+            free_tls_pre_decrypt_state(&amp;tstate);</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+        free_buf(&amp;copy);</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    free_buf(&amp;payload);</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static voi=
d</span><br><span style=3D"color: hsl(120, 100%, 40%);">+test_control_v2_st=
andalone_plain(void **ut_state)</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    st=
ruct tls_auth_standalone tas =3D { 0 };</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    struct frame frame =3D { =2Ebuf =3D { =2Eheadroom =
=3D 200, =2Epayload_size =3D 1400 }, 0 };</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    tas=2Eframe =3D frame;</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    tas=2Etls_wrap=2Emode =3D TLS_WRAP_NONE;</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    tas=2Eworkbuf =3D=
 alloc_buf(1600);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    control_v2_standa=
lone_roundtrip(&amp;tas, &amp;tas);</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 free_tas(&amp;tas);</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+static void</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+test_control_v2_standalone_tls_auth(void **u=
t_state)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    struct tls_auth_standalon=
e tas_server =3D init_tas_auth(KEY_DIRECTION_NORMAL);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    struct tls_auth_standalone tas_client=
 =3D init_tas_auth(KEY_DIRECTION_INVERSE);</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    packet_id_init(&amp;tas_client=2Etls_wrap=2Eopt=
=2Epacket_id, 5, 5, &quot;UNITTEST&quot;, 0);</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    /* the server only consumes the tls-auth pack=
et id with packet-id state,</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+     * which tls_auth_standalone_init() sets up for the real one */=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    packet_id_init(=
&amp;tas_server=2Etls_wrap=2Eopt=2Epacket_id, 5, 5, &quot;UNITTEST&quot;, 0=
);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    now =3D 0x22446688;</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    control_v2_standalone_roundt=
rip(&amp;tas_client, &amp;tas_server);</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    packet_id_free(&amp;tas_client=2Etls_wrap=2Eopt=2Epacket_id);</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    packet_id_free(&amp;tas_s=
erver=2Etls_wrap=2Eopt=2Epacket_id);</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    free_tas(&amp;tas_client);</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    free_tas(&amp;tas_server);</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+static void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+test_c=
ontrol_v2_standalone_tls_crypt(void **ut_state)</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    struct frame frame =3D { =2Ebuf =3D { =2Eheadroom =3D 200, =
=2Epayload_size =3D 1400 }, 0 };</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    struct tls_auth_standalone tas_server =3D init_tas_crypt(t=
rue);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct tls=
_auth_standalone tas_client =3D init_tas_crypt(false);</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    tas_server=2Eframe =3D frame;</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    tas_client=2Eframe =3D=
 frame;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    packet_i=
d_init(&amp;tas_client=2Etls_wrap=2Eopt=2Epacket_id, 5, 5, &quot;UNITTEST&q=
uot;, 0);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    now =3D 0x22446688;</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    control_v2_standalone=
_roundtrip(&amp;tas_client, &amp;tas_server);</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    packet_id_free(&amp;tas_client=2Etls_wrap=2Eopt=2Epacket_id);</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    free_tas(&amp;tas_=
client);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    free_ta=
s(&amp;tas_server);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span> =
static void</span><br><span> test_extract_control_message(void **ut_state)<=
/span><br><span> {</span><br><span>@@ -836,6 +950,9 @@</span><br><span>    =
     cmocka_unit_test(test_generate_reset_packet_resend_wkc),</span><br><sp=
an>         cmocka_unit_test(test_generate_reset_packet_tls_auth),</span><b=
r><span>         cmocka_unit_test(test_wkc_not_appended_without_key),</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+        cmocka_unit_test(=
test_control_v2_standalone_plain),</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+        cmocka_unit_test(test_control_v2_standalone_tls_auth=
),</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        cmocka_un=
it_test(test_control_v2_standalone_tls_crypt),</span><br><span>         cmo=
cka_unit_test(test_extract_control_message),</span><br><span>         cmock=
a_unit_test(test_tlv_write_u16_wire_format),</span><br><span>         cmock=
a_unit_test(test_tlv_header_roundtrip),</span><br></pre><p>To view, visit <=
a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1744?usp=3Demail">chan=
ge 1744</a>=2E To unsubscribe, or for help writing mail filters, visit <a h=
ref=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E=
</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div items=
cope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link =
itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1744?us=
p=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

=
<div style=3D"display:none"> Gerrit-MessageType: newpatchset </div>
<div st=
yle=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:=
none"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Cha=
nge-Id: I930d3789e0313aa0c3bc51ee5fd1d108343d59f0 </div>
<div style=3D"disp=
lay:none"> Gerrit-Change-Number: 1744 </div>
<div style=3D"display:none"> G=
errit-PatchSet: 34 </div>
<div style=3D"display:none"> Gerrit-Owner: Lev St=
ipakov &lt;lstipakov@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Ge=
rrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div =
style=3D"display:none"> Gerrit-Reviewer: Ralf Lici &lt;ralf@mandelbit=2Ecom=
&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Steffan Karger &l=
t;steffan@karger=2Eme&gt; </div>
<div style=3D"display:none"> Gerrit-CC: Fr=
ank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"displa=
y:none"> Gerrit-CC: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </di=
v>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@=
lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-At=
tention: Ralf Lici &lt;ralf@mandelbit=2Ecom&gt; </div>
<div style=3D"displa=
y:none"> Gerrit-Attention: Lev Stipakov &lt;lstipakov@gmail=2Ecom&gt; </div=
>
<div style=3D"display:none"> Gerrit-Attention: R=C4=83zvan Cojocaru &lt;r=
azvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Attenti=
on: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"di=
splay:none"> Gerrit-Attention: Frank Lichtenheld &lt;frank@lichtenheld=2Eco=
m&gt; </div>

</body></html>
--h39JgCHQ8fU=--


--===============1888803250722109373==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============1888803250722109373==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============1888803250722109373==--

