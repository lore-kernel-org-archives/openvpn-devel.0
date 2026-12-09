Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DE28606A32D
	for <openvpn-devel@archiver.kernel.org>; Wed,  9 Dec 2026 16:08:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=MmWAKZwD;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=SQMe27v7;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Z60JZcqt;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=KBpgXjG4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jmxZjtNxJocz9jJM7hxOwjDjjOxYPS/bD6wGKqn1pm4=; b=MmWAKZwDsVd2ZR3Vo3XC0F7bdi
	9JX8mmWai2iRMNGLYhe+ezQ+et51Bddr81c1qHCFPd86CTMQae14S6L0ZwKW/z5a5AAF8YT6aHi8O
	Fpcee30kuZBA2Qv/EiW4b2vICSrD1q8thmlQe+Gj57hQpdwRiJka9w7t8nzLLzaIfk/0=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xbKDR-000000007HI-0grd;
	Wed, 09 Dec 2026 16:08:25 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xbKDO-000000007Gp-1Wqc
 for openvpn-devel@lists.sourceforge.net;
 Wed, 09 Dec 2026 16:08:22 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=HPVDeiTf/5+FsRO1jOtQqQzB/+N1h7ezJzG0ikncJRg=; b=SQMe27v7MXZSf6HNgokheaYwRM
 B1KOx1ANkr1paQ2WCIK+HF1TbcBcwpX1sq7iwAsGaMvPpZz6yqP32G8MX3wtVo5wR5VYZy99pLkEP
 7bfZi689zWb6d1AoQ2wC/DDChi/Fw8h3LLUgZDQo6bvI/T6RWKdFCaADO/YLMMLFPhvo=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=HPVDeiTf/5+FsRO1jOtQqQzB/+N1h7ezJzG0ikncJRg=; b=Z60JZcqtOFbU4FY9j/sjaL9txM
 ufapNxPsAqwwzXwVI6skeIAV14zF53JaEhE8itT1oknKWKxCllBKK8tZmgfN1x8gZkFXjasB08bi0
 klXD06kvO8/s+JwAILfKTw9liKx3IwdEAd3N4zJ/aOVn1rwN4rY2XbMmPgMhnkzf+11s=;
Received: from mail-wr1-f49.google.com ([209.85.221.49])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xbKCx-000000006g7-2KiN for openvpn-devel@lists.sourceforge.net;
 Wed, 09 Dec 2026 16:07:58 +0000
Received: by mail-wr1-f49.google.com with SMTP id
 ffacd0b85a97d-48e3b22e971so642272f8f.0
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 09 Dec 2026 08:07:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796832469; x=1797437269; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=HPVDeiTf/5+FsRO1jOtQqQzB/+N1h7ezJzG0ikncJRg=;
 b=KBpgXjG4nzkE1W01844YuUDiqmyE80a2d1IFNlUeb9hbI/HiQj/9nEDSVCZR4Q6MH1
 leCFZEBg6ZXyYahVoNrOHJAHuGclQGtRPyaMdB0jCICE2ZH23iPojXUCED93+LLt3s+Y
 0GVFJ5GCs5CHCu0XwcCOhFKaCylTQIczBUKLh8iZ9rTgTz0ahopOpnaRUSRPPIP4EaYw
 26s/SuF9y8nxJLzhNl5P8LUAHS+AV+HsXL4FTKeAPpvyoKJNEis/ZNJqciZNHeEfiucq
 ShF+p8NC+ck/Oqgq0XWhdnV76TAo3fMdWQEJ+djJG8e1k3beTf6fH0hhp+xFrddv81w5
 LkhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796832469; x=1797437269;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=HPVDeiTf/5+FsRO1jOtQqQzB/+N1h7ezJzG0ikncJRg=;
 b=ZlxPlhBku+WxXwSUJZXfBylzM5OXCPyAfVXxGP1j+uxq2Zn1LolbFJQhnyOaDnllzV
 JpwnF87ILyhhy0QFvR+RBiubECdlpsRu1PwrYf6B6f+j3BmWnH4vqlN1+yJHbfbfa77M
 M1N+Mnoni0nyNwikR5GddllPVi2L9c1pl5TLG32MnPd47uj+lzbZx0QTa1RPEBhb2Uma
 TnXJDqXzcbOcJWV58Pa28yY0VtZNv9fbxsqWmJcwHbKkmoZ6/0voxSlVh9OljpgH/I+U
 PhvbyBREgWjHGS9BS0o+Jr2UJ+ldP4tefiKkekGhYsbXOX87kVMs5Ld9PVEto4W6QwNp
 Nh7Q==
X-Gm-Message-State: AB4q+uGfFZrqHoCqj67wVNkxPi4KbbtH/HeF+wmvZXN0vWvtag5Rq65c
 0EGfUWgSOt7B1x92gON5BLJyS5OHhzFndQdaplIPzJhsXPjP5a7CiBi+Lq9L0s6hKPAfOgvROyG
 NDtsS9D7NfdRr65gw599J9ewfREbkaAIJgGEXxaqPBDYyj4xMDOj/M61AtJ3uFFITpaPh
X-Gm-Gg: AZFdTZfcis87zu8c6mMPlhocWbwolhDldrIJ9+nWzVvuOA9KQL+EGV5qMtH3wSW/fOe
 /0jl4k2rn+XPb1HQaDDb6LFZNfL5Z0V5ts13l1cOfOUu56mjNpt/TqXTTdosQxRyEKNGydL89Pw
 wuf0+p+EvThQcRPSUMtAGaF/k1jd4B0XkCEXOddp0y2P5Rg158WBaawlZT7N8IYPitRvtzwyJPb
 Hazm8iTHEUm790EqjJC6CxbLKmELf2CmNDFaAzjbATvg4mGmCBDiGXZeq0HlLqg0/Ev/YyCSHkU
 IoUhajjyNMWeowf7yF6yG0yR4BUbkzCzTvStlK2zSWzmgiGFpOpeYSjt8nAMm4lnX+6o4wtGzLG
 OZUcnsdu2PBSgf67DML8DIJAWgbpbNW0z1jW90LiOupLdO3nte+X1CP2Jg4kuvKvb3XWsJKkt62
 rhG3xh61v9joFOGXottNlS+dimfzDmAOHuhJzd5p8CPrJfvnLuAASxKD1ft74yzjmPg1aKiAs9d
 E3pwiPiH2o3i/SZOmYzgkByCwKZMmBr7e4EjOfG0WuY/m7mG6/nWUWVNMvmtj7lmsm4GRqYSnF1
 8dMpoiP+tBoM9zNC6FprpjEY04nK4iUGN6u+gKaw8j7UqtKW9Jow/+ROMavHoYKZXQjtOjGQcz3
 T86UnVVLVNe8H2EVolNKZizThryTb6MCPEGseFsWh+1aBO62c/g+WbOb+GIQynwPzQEH9G3P2K4
 +pFdPw6BRyFE9HEg==
X-Received: by 2002:a05:6000:2907:b0:492:ea10:b073 with SMTP id
 ffacd0b85a97d-4e0453c62edmr6637101f8f.18.1796832468422; 
 Wed, 09 Dec 2026 08:07:48 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e0290061b6sm6905400f8f.34.2026.12.09.08.07.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 08:07:48 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 9 Dec 2026 16:07:46 +0000
To: Lev Stipakov <lstipakov@gmail.com>, Ralf Lici <ralf@mandelbit.com>,
 Steffan Karger <steffan@karger.me>, Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 35
X-Gerrit-Change-Id: I930d3789e0313aa0c3bc51ee5fd1d108343d59f0
X-Gerrit-Change-Number: 1744
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/1744?usp=email>
X-Gerrit-Commit: 501744cdd20b45bd51910085484264ed6e113710
In-Reply-To: <gerrit.1782719911000.I930d3789e0313aa0c3bc51ee5fd1d108343d59f0@gerrit.openvpn.net>
References: <gerrit.1782719911000.I930d3789e0313aa0c3bc51ee5fd1d108343d59f0@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzgyNzE5OTExMDAwLkk5MzBkMzc4OWUwMzEzYWEwYzNiYzUxZWU1ZmQxZDEwODM0M2Q1OWYwQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <320fa9403ca7aca2525d46eb0ae0aadbe08c91c0-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xbKCx-000000006g7-2KiN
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
Reply-To: gert@greenie.muc.de, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, razvanc@mailbox.org, ralf@mandelbit.com,
 frank@lichtenheld.com, steffan@karger.me, lstipakov@gmail.com
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============3967210191796688301=="
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3967210191796688301==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="DGD382gr3jc="; charset=UTF-8

--DGD382gr3jc=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has uploaded a new patch set (#35) to the change originally cr=
eated by Lev Stipakov=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1744?=
usp=3Demail )

The following approvals got outdated and were removed:
Code-=
Review+2 by Steffan Karger


Change subject: probe: Answer probe requests o=
n the server (P_CONTROL_V2)
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E

probe: Answer probe requests on the server (P_CONTROL_V2)
=

Let a --mode server UDP listener answer a server probe without creating
a =
session, so that probing costs the server no state at all=2E

tls_pre_decry=
pt_lite() now accepts P_CONTROL_V2 and reports it as
VERDICT_VALID_CONTROL_=
V2, and tls_wrap_control_v2_standalone() wraps a
bare TLV payload the way t=
ls_reset_standalone() wraps a reset, minus
the reliability layer's fields, =
which P_CONTROL_V2 does not carry=2E
do_pre_decrypt_check() classifies what=
 arrived with
probe_request_check() and answers with a probe reply naming t=
he request
it answers=2E

A reply is charged against the same budget as the=
 reset replies, and
only once one is going to be sent, so that a flood of p=
robes is capped
exactly like a flood of resets=2E A stale request, one whos=
e timestamp is
outside the window, is still answered, but out of a budget o=
f its own,
a twentieth of --connect-freq-initial per period and at least on=
e: a
client with an unsynchronised clock can still probe, and a replayed
re=
quest gets no more than that=2E That budget's limiter is quiet, since
sayin=
g in the log that a replayed probe hit it would be the flood
writing the lo=
g=2E

The wire protocol leaves the width of that window to the server and
o=
nly gives 10 seconds as an example=2E We take a minute, which is
ordinary c=
lock skew in the field; a client beyond it is not locked
out, its requests =
are answered from the stale budget=2E

The reply carries as its own session=
 id the same stateless cookie the
handshake itself hands out, so that the s=
erver keeps nothing per probe
and the reply can later stand in for its rese=
t, which is what lets a
client carry on into a handshake from it=2E That pa=
rt comes later; for
now the client never sends a probe=2E

Until a later pa=
tch advertises a non-zero connect_lifetime, this server
answers every probe=
 with 0=2E For a probe_only request that is a correct
answer, meaning we ho=
ld no state for the client, but a client probing
with probe_only unset has =
to read it as a refusal and move on to the
next remote rather than fall bac=
k to a normal handshake=2E Our own client
cannot hit this, as it does not p=
robe yet, but it does mean this patch
should not reach a release without th=
e connect_lifetime one=2E

P_CONTROL_WKC_V2, a probe from a tls-crypt-v2 cl=
ient that appends its
wrapped key, is not accepted yet and is rejected like=
 any other opcode
that does not belong here=2E It needs the key unwrapped b=
efore the
message can be read, and that follows separately=2E

Change-Id: I=
930d3789e0313aa0c3bc51ee5fd1d108343d59f0
Signed-off-by: Lev Stipakov <lev@o=
penvpn=2Enet>
Acked-by: Steffan Karger <steffan@karger=2Eme>
Gerrit URL: ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1744
Message-Id: <20261207141640=
=2E10786-1-gert@greenie=2Emuc=2Ede>
URL: https://lore=2Ekernel=2Eorg/openvp=
n-devel/20261207141640=2E10786-1-gert@greenie=2Emuc=2Ede
Signed-off-by: Ger=
t Doering <gert@greenie=2Emuc=2Ede>
---
M src/openvpn/mudp=2Ec
M src/openvp=
n/multi=2Ec
M src/openvpn/multi=2Eh
M src/openvpn/probe=2Eh
M src/openvpn/r=
eflect_filter=2Ec
M src/openvpn/reflect_filter=2Eh
M src/openvpn/ssl_pkt=2E=
c
M src/openvpn/ssl_pkt=2Eh
M tests/unit_tests/openvpn/test_pkt=2Ec
9 files=
 changed, 259 insertions(+), 3 deletions(-)


  git pull ssh://gerrit=2Eope=
nvpn=2Enet:29418/openvpn refs/changes/44/1744/35

diff --git a/src/openvpn/=
mudp=2Ec b/src/openvpn/mudp=2Ec
index 0e1e21d=2E=2E783daf0 100644
--- a/src=
/openvpn/mudp=2Ec
+++ b/src/openvpn/mudp=2Ec
@@ -34,6 +34,7 @@
 #include "m=
emdbg=2Eh"
 #include "ssl_pkt=2Eh"
 #include "sid_hash=2Eh"
+#include "prob=
e=2Eh"
 
 #ifdef HAVE_SYS_INOTIFY_H
 #include <sys/inotify=2Eh>
@@ -90,6 +9=
1,34 @@
                           "Reset packet from client, sending HMAC =
based reset challenge", sock);
 }
 
+/* Send a probe reply back to the peer=
 that sent us a probe request,
+ * synchronously and without keeping any st=
ate, as the reset path does=2E */
+static void
+send_probe_reply(struct mul=
ti_context *m, struct tls_pre_decrypt_state *state,
+                 const=
 struct tls_auth_standalone *tas, const struct probe_reply *reply,
+       =
          const struct session_id *own_sid, struct link_socket *sock)
+{
+ =
   struct gc_arena gc =3D gc_new();
+
+    /* the message is the reply TLV =
and nothing else */
+    struct buffer payload =3D alloc_buf_gc(CTRL_MSG_TL=
V_HEADER_LEN + PROBE_REPLY_LEN, &gc);
+    if (!probe_reply_write(&payload,=
 reply))
+    {
+        gc_free(&gc);
+        return;
+    }
+
+    reset=
_packet_id_send(&state->tls_wrap_tmp=2Eopt=2Epacket_id=2Esend);
+    state-=
>tls_wrap_tmp=2Eopt=2Epacket_id=2Erec=2Einitialized =3D true;
+
+    struct=
 buffer buf =3D
+        tls_wrap_control_v2_standalone(&state->tls_wrap_tm=
p, tas, own_sid, &payload);
+    send_standalone_reply(m, &buf, "Server Pro=
be", "Probe request from client, sending probe reply",
+                   =
       sock);
+
+    gc_free(&gc);
+}
+
 /**
  * Verdict if this packet sho=
uld create a new session=2E If a packet is invalid
  * or we send out an HM=
AC based challenge, we do not want to create a new
@@ -227,6 +256,44 @@
 
 =
        return action;
     }
+    else if (verdict =3D=3D VERDICT_VALID_CO=
NTROL_V2)
+    {
+        /* read_control_auth() has taken off the opcode, =
the session id and
+         * any wrapping, so newbuf is positioned at the=
 TLVs=2E */
+        struct probe_request req =3D { 0 };
+        enum prob=
e_verdict probe =3D
+            probe_request_check(&state->newbuf, (uint6=
4_t)now, PROBE_TIMESTAMP_WINDOW, &req);
+        if (probe =3D=3D PROBE_INV=
ALID)
+        {
+            return PRE_DECRYPT_NO_ACTION;
+        }
+
+ =
       /* Check the stale budget first=2E Refused stale probes should not
+=
         * deplete the main budget=2E */
+        if (probe =3D=3D PROBE_ST=
ALE && !reflect_filter_rate_limit_check(m->stale_probe_limiter))
+        {=

+            return PRE_DECRYPT_NO_ACTION;
+        }
+
+        /* Charge=
d only now that a reply is going out, so that the probes we
+         * ans=
wer are capped exactly like the resets we answer=2E */
+        if (!reflec=
t_filter_rate_limit_check(m->initial_rate_limiter))
+        {
+           =
 return PRE_DECRYPT_NO_ACTION;
+        }
+
+        struct probe_reply rep=
ly =3D { =2Erequest_id =3D req=2Erequest_id };
+
+        /* We answer with=
 the handshake's own stateless cookie, so we keep
+         * nothing per p=
robe and the reply can later stand in for our reset=2E */
+        struct s=
ession_id sid =3D
+            calculate_session_id_hmac(state->peer_sessio=
n_id, from, hmac_key, handwindow, 0);
+
+        send_probe_reply(m, state,=
 tas, &reply, &sid, sock);
+
+        /* a probe never creates a session */=

+        return PRE_DECRYPT_NO_ACTION;
+    }
 
     /* VERDICT_INVALID */=

     return PRE_DECRYPT_NO_ACTION;
diff --git a/src/openvpn/multi=2Ec b/sr=
c/openvpn/multi=2Ec
index 8dbde76=2E=2Ee083f639 100644
--- a/src/openvpn/mu=
lti=2Ec
+++ b/src/openvpn/multi=2Ec
@@ -401,6 +401,11 @@
     m->new_connec=
tion_limiter =3D frequency_limit_init(t->options=2Ecf_max, t->options=2Ecf_=
per);
     m->initial_rate_limiter =3D
         initial_rate_limit_init(t->=
options=2Ecf_initial_max, t->options=2Ecf_initial_per);
+    /* Stale probe=
 requests get a budget of their own, a twentieth of the
+     * initial pac=
ket rate, so they cannot crowd out handshakes=2E */
+    m->stale_probe_lim=
iter =3D initial_rate_limit_init(max_int(1, t->options=2Ecf_initial_max / 2=
0),
+                                                     t->options=2Ecf_i=
nitial_per);
+    m->stale_probe_limiter->quiet =3D true;
 
     /*
      *=
 Allocate broadcast/multicast buffer list
@@ -782,6 +787,7 @@
         ifco=
nfig_pool_free(m->ifconfig_pool);
         frequency_limit_free(m->new_conn=
ection_limiter);
         initial_rate_limit_free(m->initial_rate_limiter);=

+        initial_rate_limit_free(m->stale_probe_limiter);
         multi_r=
eap_free(m->reaper);
         mroute_helper_free(m->route_helper);
        =
 multi_io_free(m->multi_io);
diff --git a/src/openvpn/multi=2Eh b/src/openv=
pn/multi=2Eh
index 3d2e932=2E=2Eecc7158 100644
--- a/src/openvpn/multi=2Eh
=
+++ b/src/openvpn/multi=2Eh
@@ -194,6 +194,8 @@
     struct ifconfig_pool *=
ifconfig_pool;
     struct frequency_limit *new_connection_limiter;
     st=
ruct initial_packet_rate_limit *initial_rate_limiter;
+    /** budget for a=
nswering probe requests whose timestamp is stale */
+    struct initial_pac=
ket_rate_limit *stale_probe_limiter;
     struct mroute_helper *route_helpe=
r;
     struct multi_reap *reaper;
     struct mroute_addr local;
diff --gi=
t a/src/openvpn/probe=2Eh b/src/openvpn/probe=2Eh
index f836416=2E=2E0918d4=
c 100644
--- a/src/openvpn/probe=2Eh
+++ b/src/openvpn/probe=2Eh
@@ -167,6 =
+167,13 @@
  */
 bool probe_timestamp_in_window(uint64_t probe_ts, uint64_t=
 now, uint64_t window_secs);
 
+/* How far a probe request's timestamp may =
be from ours for the request to
+ * count as current=2E The protocol leaves=
 this to the server and gives 10
+ * seconds only as an example; a minute o=
f clock skew is common in the field,
+ * and a client beyond it is not lock=
ed out, it is answered from the smaller
+ * budget the server keeps for sta=
le requests=2E */
+#define PROBE_TIMESTAMP_WINDOW 60
+
 /** what probe_requ=
est_check() made of a received message */
 enum probe_verdict
 {
diff --git=
 a/src/openvpn/reflect_filter=2Ec b/src/openvpn/reflect_filter=2Ec
index 95=
3fff5=2E=2E8ba742d 100644
--- a/src/openvpn/reflect_filter=2Ec
+++ b/src/op=
envpn/reflect_filter=2Ec
@@ -44,7 +44,7 @@
     if (now > irl->last_period_=
reset + irl->period_length)
     {
         int64_t dropped =3D irl->curr_p=
eriod_counter - irl->max_per_period;
-        if (dropped > 0)
+        if =
(dropped > 0 && !irl->quiet)
         {
             msg(D_TLS_DEBUG_LOW,
 =
                "Dropped %" PRId64 " initial handshake packets"
@@ -60,7 +6=
0,7 @@
 
     bool over_limit =3D irl->curr_period_counter > irl->max_per_p=
eriod;
 
-    if (over_limit && !irl->warning_displayed)
+    if (over_limi=
t && !irl->warning_displayed && !irl->quiet)
     {
         msg(M_WARN,
  =
           "Note: --connect-freq-initial %" PRId64 " %d rate limit "
@@ -96=
,6 +96,7 @@
     irl->curr_period_counter =3D 0;
     irl->last_period_rese=
t =3D 0;
     irl->warning_displayed =3D false;
+    irl->quiet =3D false;
=
 
     return irl;
 }
diff --git a/src/openvpn/reflect_filter=2Eh b/src/ope=
nvpn/reflect_filter=2Eh
index 84915e8c6=2E=2Efce36b5 100644
--- a/src/openv=
pn/reflect_filter=2Eh
+++ b/src/openvpn/reflect_filter=2Eh
@@ -44,6 +44,11 =
@@
     /* we want to warn once per period that packets are being started t=
o
      * be dropped */
     bool warning_displayed;
+
+    /* drop silentl=
y: no warning and no per-period summary in the log=2E For a
+     * limiter=
 that caps something an attacker can trigger at will, where the
+     * log=
 messages would only turn the flood into a second flood */
+    bool quiet;=

 };
 
 
diff --git a/src/openvpn/ssl_pkt=2Ec b/src/openvpn/ssl_pkt=2Ec
ind=
ex b0377f3=2E=2E80e365e 100644
--- a/src/openvpn/ssl_pkt=2Ec
+++ b/src/open=
vpn/ssl_pkt=2Ec
@@ -322,7 +322,8 @@
 
     /* Allow only the reset packet o=
r the first packet of the actual handshake=2E */
     if (op !=3D P_CONTROL=
_HARD_RESET_CLIENT_V2 && op !=3D P_CONTROL_HARD_RESET_CLIENT_V3
-        &&=
 op !=3D P_CONTROL_V1 && op !=3D P_CONTROL_WKC_V1 && op !=3D P_ACK_V1)
+   =
     && op !=3D P_CONTROL_V1 && op !=3D P_CONTROL_WKC_V1 && op !=3D P_ACK_V=
1
+        && op !=3D P_CONTROL_V2)
     {
         /*
          * This can=
 occur due to bogus data or DoS packets=2E
@@ -397,6 +398,10 @@
     {
    =
     return VERDICT_VALID_WKC_V1;
     }
+    else if (op =3D=3D P_CONTROL_=
V2)
+    {
+        return VERDICT_VALID_CONTROL_V2;
+    }
     else
     =
{
         return VERDICT_VALID_RESET_V2;
@@ -450,6 +455,29 @@
     return =
buf;
 }
 
+struct buffer
+tls_wrap_control_v2_standalone(struct tls_wrap_ct=
x *ctx, const struct tls_auth_standalone *tas,
+                           =
    const struct session_id *own_sid, const struct buffer *payload)
+{
+   =
 /* Copy buffer here to point at the same data but allow tls_wrap_control
+=
     * to potentially change buf to point to another buffer without
+     *=
 modifying the buffer in tas */
+    struct buffer buf =3D tas->workbuf;
+ =
   ASSERT(buf_init(&buf, tas->frame=2Ebuf=2Eheadroom));
+
+    /* A P_CONTR=
OL_V2 message is the session id and then the TLVs: no ACK
+     * array and=
 no message id, so the payload goes in as it is=2E */
+    ASSERT(buf_copy(=
&buf, payload));
+
+    uint8_t header =3D (uint8_t)(P_CONTROL_V2 << P_OPCO=
DE_SHIFT);
+
+    /* Add tls-auth/tls-crypt wrapping, this might replace bu=
f with
+     * ctx->work */
+    tls_wrap_control(ctx, header, &buf, own_si=
d);
+
+    return buf;
+}
+
 struct session_id
 calculate_session_id_hmac(s=
truct session_id client_sid, const struct openvpn_sockaddr *from,
         =
                  const uint8_t *key, int handwindow, int offset)
diff --gi=
t a/src/openvpn/ssl_pkt=2Eh b/src/openvpn/ssl_pkt=2Eh
index 3b45492=2E=2Ed5=
973691 100644
--- a/src/openvpn/ssl_pkt=2Eh
+++ b/src/openvpn/ssl_pkt=2Eh
@=
@ -133,6 +133,9 @@
     VERDICT_VALID_ACK_V1,
     /** The packet is a vali=
d control packet with appended wrapped client key */
     VERDICT_VALID_WKC=
_V1,
+    /** This packet is a valid P_CONTROL_V2 message; what it carries =
is for
+     * the caller to work out from its TLVs=2E */
+    VERDICT_VALI=
D_CONTROL_V2,
     /** the packet failed on of the various checks */
     V=
ERDICT_INVALID
 };
@@ -256,6 +259,26 @@
 
 
 /**
+ * Wrap an already-built =
TLV payload into a standalone P_CONTROL_V2 packet, to
+ * be sent without a=
 session: it prepends the opcode and own_sid and applies
+ * the same tls-a=
uth/tls-crypt wrapping as any other control channel packet,
+ * but writes =
none of the reliability layer's fields, which P_CONTROL_V2 does
+ * not hav=
e=2E It is to a P_CONTROL_V2 message what tls_reset_standalone() is to
+ * =
a reset; the probe reply is its first caller=2E
+ *
+ * @param ctx       tl=
s wrapping context, from the pre-decrypt state
+ * @param tas       standal=
one auth context, providing the work buffer
+ * @param own_sid   the sessio=
n id to send as ours
+ * @param payload   the TLVs to wrap
+ * @return     =
     the wrapped packet, ready to send
+ */
+struct buffer tls_wrap_control=
_v2_standalone(struct tls_wrap_ctx *ctx,
+                                 =
            const struct tls_auth_standalone *tas,
+                       =
                      const struct session_id *own_sid,
+                  =
                           const struct buffer *payload);
+
+
+/**
  * Extr=
acts a control channel message from buf and adjusts the size of
  * buf aft=
er the message has been extracted
  * @param buf   The buffer the message s=
hould be extracted from
diff --git a/tests/unit_tests/openvpn/test_pkt=2Ec =
b/tests/unit_tests/openvpn/test_pkt=2Ec
index 8aa3e1f=2E=2E8496993 100644
-=
-- a/tests/unit_tests/openvpn/test_pkt=2Ec
+++ b/tests/unit_tests/openvpn/t=
est_pkt=2Ec
@@ -38,6 +38,7 @@
 #include "options=2Eh"
 #include "ssl_backen=
d=2Eh"
 #include "control_msg=2Eh"
+#include "probe=2Eh"
 #include "ssl_pkt=
=2Eh"
 #include "tls_crypt=2Eh"
 
@@ -784,6 +785,119 @@
     free_tas(&tas)=
;
 }
 
+/* Wrap a probe request as a standalone P_CONTROL_V2 with the clien=
t side of a
+ * tls-auth/tls-crypt pair (or with neither), run it through t=
he server's
+ * stateless first-packet path, and check the verdict, the rec=
overed session id
+ * and the payload=2E This is the chain mudp=2Ec walks f=
or a probe=2E */
+static void
+control_v2_standalone_roundtrip(struct tls_a=
uth_standalone *tas_client,
+                                struct tls_aut=
h_standalone *tas_server)
+{
+    struct link_socket_actual from =3D { 0 };=

+    struct tls_pre_decrypt_state state =3D { 0 };
+    struct session_id =
sid =3D { { 0x0b, 1, 2, 3, 4, 5, 6, 0x0b } };
+
+    const struct probe_req=
uest req =3D {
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

Gerrit-MessageType: newpatchset
Gerrit-Project: openvpn
Gerrit-Branch:=
 master
Gerrit-Change-Id: I930d3789e0313aa0c3bc51ee5fd1d108343d59f0
Gerrit-=
Change-Number: 1744
Gerrit-PatchSet: 35
Gerrit-Owner: Lev Stipakov <lstipak=
ov@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
=
Gerrit-Reviewer: Ralf Lici <ralf@mandelbit=2Ecom>
Gerrit-Reviewer: Steffan =
Karger <steffan@karger=2Eme>
Gerrit-CC: Frank Lichtenheld <frank@lichtenhel=
d=2Ecom>
Gerrit-CC: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-CC:=
 openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>

--DGD382gr3jc=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>uploaded patch set #35</strong> to the change originally created by Lev=
 Stipakov=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/17=
44?usp=3Demail">View Change</a></p><p>The following approvals got outdated =
and were removed:
Code-Review+2 by Steffan Karger</p><pre class=3D"blocks" =
style=3D"font-family: monospace,monospace; white-space: pre-wrap;">probe: A=
nswer probe requests on the server (P_CONTROL_V2)<br><br>Let a --mode serve=
r UDP listener answer a server probe without creating<br>a session, so that=
 probing costs the server no state at all=2E<br><br>tls_pre_decrypt_lite() =
now accepts P_CONTROL_V2 and reports it as<br>VERDICT_VALID_CONTROL_V2, and=
 tls_wrap_control_v2_standalone() wraps a<br>bare TLV payload the way tls_r=
eset_standalone() wraps a reset, minus<br>the reliability layer&#39;s field=
s, which P_CONTROL_V2 does not carry=2E<br>do_pre_decrypt_check() classifie=
s what arrived with<br>probe_request_check() and answers with a probe reply=
 naming the request<br>it answers=2E<br><br>A reply is charged against the =
same budget as the reset replies, and<br>only once one is going to be sent,=
 so that a flood of probes is capped<br>exactly like a flood of resets=2E A=
 stale request, one whose timestamp is<br>outside the window, is still answ=
ered, but out of a budget of its own,<br>a twentieth of --connect-freq-init=
ial per period and at least one: a<br>client with an unsynchronised clock c=
an still probe, and a replayed<br>request gets no more than that=2E That bu=
dget&#39;s limiter is quiet, since<br>saying in the log that a replayed pro=
be hit it would be the flood<br>writing the log=2E<br><br>The wire protocol=
 leaves the width of that window to the server and<br>only gives 10 seconds=
 as an example=2E We take a minute, which is<br>ordinary clock skew in the =
field; a client beyond it is not locked<br>out, its requests are answered f=
rom the stale budget=2E<br><br>The reply carries as its own session id the =
same stateless cookie the<br>handshake itself hands out, so that the server=
 keeps nothing per probe<br>and the reply can later stand in for its reset,=
 which is what lets a<br>client carry on into a handshake from it=2E That p=
art comes later; for<br>now the client never sends a probe=2E<br><br>Until =
a later patch advertises a non-zero connect_lifetime, this server<br>answer=
s every probe with 0=2E For a probe_only request that is a correct<br>answe=
r, meaning we hold no state for the client, but a client probing<br>with pr=
obe_only unset has to read it as a refusal and move on to the<br>next remot=
e rather than fall back to a normal handshake=2E Our own client<br>cannot h=
it this, as it does not probe yet, but it does mean this patch<br>should no=
t reach a release without the connect_lifetime one=2E<br><br>P_CONTROL_WKC_=
V2, a probe from a tls-crypt-v2 client that appends its<br>wrapped key, is =
not accepted yet and is rejected like any other opcode<br>that does not bel=
ong here=2E It needs the key unwrapped before the<br>message can be read, a=
nd that follows separately=2E<br><br>Change-Id: I930d3789e0313aa0c3bc51ee5f=
d1d108343d59f0<br>Signed-off-by: Lev Stipakov &lt;lev@openvpn=2Enet&gt;<br>=
Acked-by: Steffan Karger &lt;steffan@karger=2Eme&gt;<br>Gerrit URL: https:/=
/gerrit=2Eopenvpn=2Enet/c/openvpn/+/1744<br>Message-Id: &lt;20261207141640=
=2E10786-1-gert@greenie=2Emuc=2Ede&gt;<br>URL: https://lore=2Ekernel=2Eorg/=
openvpn-devel/20261207141640=2E10786-1-gert@greenie=2Emuc=2Ede<br>Signed-of=
f-by: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>---<br>M src/openvpn/=
mudp=2Ec<br>M src/openvpn/multi=2Ec<br>M src/openvpn/multi=2Eh<br>M src/ope=
nvpn/probe=2Eh<br>M src/openvpn/reflect_filter=2Ec<br>M src/openvpn/reflect=
_filter=2Eh<br>M src/openvpn/ssl_pkt=2Ec<br>M src/openvpn/ssl_pkt=2Eh<br>M =
tests/unit_tests/openvpn/test_pkt=2Ec<br>9 files changed, 259 insertions(+)=
, 3 deletions(-)<br><br></pre><pre class=3D"blocks" style=3D"font-family: m=
onospace,monospace; white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=
=2Enet:29418/openvpn refs/changes/44/1744/35</pre><pre style=3D"font-family=
: monospace,monospace; white-space: pre-wrap;"><span>diff --git a/src/openv=
pn/mudp=2Ec b/src/openvpn/mudp=2Ec</span><br><span>index 0e1e21d=2E=2E783da=
f0 100644</span><br><span>--- a/src/openvpn/mudp=2Ec</span><br><span>+++ b/=
src/openvpn/mudp=2Ec</span><br><span>@@ -34,6 +34,7 @@</span><br><span> #in=
clude &quot;memdbg=2Eh&quot;</span><br><span> #include &quot;ssl_pkt=2Eh&qu=
ot;</span><br><span> #include &quot;sid_hash=2Eh&quot;</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+#include &quot;probe=2Eh&quot;</span><br=
><span> </span><br><span> #ifdef HAVE_SYS_INOTIFY_H</span><br><span> #inclu=
de &lt;sys/inotify=2Eh&gt;</span><br><span>@@ -90,6 +91,34 @@</span><br><sp=
an>                           &quot;Reset packet from client, sending HMAC =
based reset challenge&quot;, sock);</span><br><span> }</span><br><span> </s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+/* Send a probe reply =
back to the peer that sent us a probe request,</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+ * synchronously and without keeping any state, =
as the reset path does=2E */</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+static void</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+send_probe_reply(struct multi_context *m, struct tls_pre_decrypt_state *st=
ate,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+               =
  const struct tls_auth_standalone *tas, const struct probe_reply *reply,</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+                 cons=
t struct session_id *own_sid, struct link_socket *sock)</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    struct gc_arena gc =3D gc_new();</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    /* the message is the reply TLV and nothing else */</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct buffer paylo=
ad =3D alloc_buf_gc(CTRL_MSG_TLV_HEADER_LEN + PROBE_REPLY_LEN, &amp;gc);</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (!probe_reply_w=
rite(&amp;payload, reply))</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
 gc_free(&amp;gc);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
       return;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    reset_packet_id_send(&amp;state-&g=
t;tls_wrap_tmp=2Eopt=2Epacket_id=2Esend);</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    state-&gt;tls_wrap_tmp=2Eopt=2Epacket_id=2Erec=2E=
initialized =3D true;</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct buffer=
 buf =3D</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        tls=
_wrap_control_v2_standalone(&amp;state-&gt;tls_wrap_tmp, tas, own_sid, &amp=
;payload);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    send_=
standalone_reply(m, &amp;buf, &quot;Server Probe&quot;, &quot;Probe request=
 from client, sending probe reply&quot;,</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+                          sock);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    gc_free(&amp;gc);</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+<=
/span><br><span> /**</span><br><span>  * Verdict if this packet should crea=
te a new session=2E If a packet is invalid</span><br><span>  * or we send o=
ut an HMAC based challenge, we do not want to create a new</span><br><span>=
@@ -227,6 +256,44 @@</span><br><span> </span><br><span>         return acti=
on;</span><br><span>     }</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    else if (verdict =3D=3D VERDICT_VALID_CONTROL_V2)</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+        /* read_control_auth() has taken off the=
 opcode, the session id and</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+         * any wrapping, so newbuf is positioned at the TLVs=2E */<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+        struct probe=
_request req =3D { 0 };</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+        enum probe_verdict probe =3D</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+            probe_request_check(&amp;state-&gt;newbuf,=
 (uint64_t)now, PROBE_TIMESTAMP_WINDOW, &amp;req);</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+        if (probe =3D=3D PROBE_INVALID)</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+            return PRE_DECRYPT_NO_=
ACTION;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        /* Check the stale budget first=
=2E Refused stale probes should not</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+         * deplete the main budget=2E */</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+        if (probe =3D=3D PROBE_STALE &=
amp;&amp; !reflect_filter_rate_limit_check(m-&gt;stale_probe_limiter))</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+            return PRE_DECRYPT_NO_=
ACTION;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        /* Charged only now that a reply =
is going out, so that the probes we</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+         * answer are capped exactly like the resets we ans=
wer=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        if=
 (!reflect_filter_rate_limit_check(m-&gt;initial_rate_limiter))</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+            return PRE_DECRYPT_NO_ACTION;=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+        struct probe_reply reply =3D { =2Ereques=
t_id =3D req=2Erequest_id };</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        /*=
 We answer with the handshake&#39;s own stateless cookie, so we keep</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+         * nothing per pro=
be and the reply can later stand in for our reset=2E */</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+        struct session_id sid =3D</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+            calculate_ses=
sion_id_hmac(state-&gt;peer_session_id, from, hmac_key, handwindow, 0);</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        send_probe_reply(m, state, tas, &=
amp;reply, &amp;sid, sock);</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        /* =
a probe never creates a session */</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+        return PRE_DECRYPT_NO_ACTION;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span> </span><br><span> =
    /* VERDICT_INVALID */</span><br><span>     return PRE_DECRYPT_NO_ACTION=
;</span><br><span>diff --git a/src/openvpn/multi=2Ec b/src/openvpn/multi=2E=
c</span><br><span>index 8dbde76=2E=2Ee083f639 100644</span><br><span>--- a/=
src/openvpn/multi=2Ec</span><br><span>+++ b/src/openvpn/multi=2Ec</span><br=
><span>@@ -401,6 +401,11 @@</span><br><span>     m-&gt;new_connection_limit=
er =3D frequency_limit_init(t-&gt;options=2Ecf_max, t-&gt;options=2Ecf_per)=
;</span><br><span>     m-&gt;initial_rate_limiter =3D</span><br><span>     =
    initial_rate_limit_init(t-&gt;options=2Ecf_initial_max, t-&gt;options=
=2Ecf_initial_per);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    /* Stale probe requests get a budget of their own, a twentieth of the</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+     * initial packet=
 rate, so they cannot crowd out handshakes=2E */</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    m-&gt;stale_probe_limiter =3D initial_rate=
_limit_init(max_int(1, t-&gt;options=2Ecf_initial_max / 20),</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+                                  =
                   t-&gt;options=2Ecf_initial_per);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    m-&gt;stale_probe_limiter-&gt;quiet =
=3D true;</span><br><span> </span><br><span>     /*</span><br><span>      *=
 Allocate broadcast/multicast buffer list</span><br><span>@@ -782,6 +787,7 =
@@</span><br><span>         ifconfig_pool_free(m-&gt;ifconfig_pool);</span>=
<br><span>         frequency_limit_free(m-&gt;new_connection_limiter);</spa=
n><br><span>         initial_rate_limit_free(m-&gt;initial_rate_limiter);</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+        initial_rate_=
limit_free(m-&gt;stale_probe_limiter);</span><br><span>         multi_reap_=
free(m-&gt;reaper);</span><br><span>         mroute_helper_free(m-&gt;route=
_helper);</span><br><span>         multi_io_free(m-&gt;multi_io);</span><br=
><span>diff --git a/src/openvpn/multi=2Eh b/src/openvpn/multi=2Eh</span><br=
><span>index 3d2e932=2E=2Eecc7158 100644</span><br><span>--- a/src/openvpn/=
multi=2Eh</span><br><span>+++ b/src/openvpn/multi=2Eh</span><br><span>@@ -1=
94,6 +194,8 @@</span><br><span>     struct ifconfig_pool *ifconfig_pool;</s=
pan><br><span>     struct frequency_limit *new_connection_limiter;</span><b=
r><span>     struct initial_packet_rate_limit *initial_rate_limiter;</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    /** budget for answeri=
ng probe requests whose timestamp is stale */</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    struct initial_packet_rate_limit *stale_probe=
_limiter;</span><br><span>     struct mroute_helper *route_helper;</span><b=
r><span>     struct multi_reap *reaper;</span><br><span>     struct mroute_=
addr local;</span><br><span>diff --git a/src/openvpn/probe=2Eh b/src/openvp=
n/probe=2Eh</span><br><span>index f836416=2E=2E0918d4c 100644</span><br><sp=
an>--- a/src/openvpn/probe=2Eh</span><br><span>+++ b/src/openvpn/probe=2Eh<=
/span><br><span>@@ -167,6 +167,13 @@</span><br><span>  */</span><br><span> =
bool probe_timestamp_in_window(uint64_t probe_ts, uint64_t now, uint64_t wi=
ndow_secs);</span><br><span> </span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+/* How far a probe request&#39;s timestamp may be from ours for t=
he request to</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * cou=
nt as current=2E The protocol leaves this to the server and gives 10</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+ * seconds only as an exam=
ple; a minute of clock skew is common in the field,</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+ * and a client beyond it is not locked o=
ut, it is answered from the smaller</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+ * budget the server keeps for stale requests=2E */</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+#define PROBE_TIMESTAMP_WIN=
DOW 60</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><s=
pan> /** what probe_request_check() made of a received message */</span><br=
><span> enum probe_verdict</span><br><span> {</span><br><span>diff --git a/=
src/openvpn/reflect_filter=2Ec b/src/openvpn/reflect_filter=2Ec</span><br><=
span>index 953fff5=2E=2E8ba742d 100644</span><br><span>--- a/src/openvpn/re=
flect_filter=2Ec</span><br><span>+++ b/src/openvpn/reflect_filter=2Ec</span=
><br><span>@@ -44,7 +44,7 @@</span><br><span>     if (now &gt; irl-&gt;last=
_period_reset + irl-&gt;period_length)</span><br><span>     {</span><br><sp=
an>         int64_t dropped =3D irl-&gt;curr_period_counter - irl-&gt;max_p=
er_period;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        if =
(dropped &gt; 0)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
     if (dropped &gt; 0 &amp;&amp; !irl-&gt;quiet)</span><br><span>        =
 {</span><br><span>             msg(D_TLS_DEBUG_LOW,</span><br><span>      =
           &quot;Dropped %&quot; PRId64 &quot; initial handshake packets&qu=
ot;</span><br><span>@@ -60,7 +60,7 @@</span><br><span> </span><br><span>   =
  bool over_limit =3D irl-&gt;curr_period_counter &gt; irl-&gt;max_per_peri=
od;</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
    if (over_limit &amp;&amp; !irl-&gt;warning_displayed)</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    if (over_limit &amp;&amp; !irl-&g=
t;warning_displayed &amp;&amp; !irl-&gt;quiet)</span><br><span>     {</span=
><br><span>         msg(M_WARN,</span><br><span>             &quot;Note: --=
connect-freq-initial %&quot; PRId64 &quot; %d rate limit &quot;</span><br><=
span>@@ -96,6 +96,7 @@</span><br><span>     irl-&gt;curr_period_counter =3D=
 0;</span><br><span>     irl-&gt;last_period_reset =3D 0;</span><br><span> =
    irl-&gt;warning_displayed =3D false;</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    irl-&gt;quiet =3D false;</span><br><span> </span><=
br><span>     return irl;</span><br><span> }</span><br><span>diff --git a/s=
rc/openvpn/reflect_filter=2Eh b/src/openvpn/reflect_filter=2Eh</span><br><s=
pan>index 84915e8c6=2E=2Efce36b5 100644</span><br><span>--- a/src/openvpn/r=
eflect_filter=2Eh</span><br><span>+++ b/src/openvpn/reflect_filter=2Eh</spa=
n><br><span>@@ -44,6 +44,11 @@</span><br><span>     /* we want to warn once=
 per period that packets are being started to</span><br><span>      * be dr=
opped */</span><br><span>     bool warning_displayed;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    /* drop silently: no warning and no per-period summary i=
n the log=2E For a</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
    * limiter that caps something an attacker can trigger at will, where th=
e</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     * log message=
s would only turn the flood into a second flood */</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    bool quiet;</span><br><span> };</span><b=
r><span> </span><br><span> </span><br><span>diff --git a/src/openvpn/ssl_pk=
t=2Ec b/src/openvpn/ssl_pkt=2Ec</span><br><span>index b0377f3=2E=2E80e365e =
100644</span><br><span>--- a/src/openvpn/ssl_pkt=2Ec</span><br><span>+++ b/=
src/openvpn/ssl_pkt=2Ec</span><br><span>@@ -322,7 +322,8 @@</span><br><span=
> </span><br><span>     /* Allow only the reset packet or the first packet =
of the actual handshake=2E */</span><br><span>     if (op !=3D P_CONTROL_HA=
RD_RESET_CLIENT_V2 &amp;&amp; op !=3D P_CONTROL_HARD_RESET_CLIENT_V3</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-        &amp;&amp; op !=3D P=
_CONTROL_V1 &amp;&amp; op !=3D P_CONTROL_WKC_V1 &amp;&amp; op !=3D P_ACK_V1=
)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        &amp;&amp;=
 op !=3D P_CONTROL_V1 &amp;&amp; op !=3D P_CONTROL_WKC_V1 &amp;&amp; op !=
=3D P_ACK_V1</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
 &amp;&amp; op !=3D P_CONTROL_V2)</span><br><span>     {</span><br><span>  =
       /*</span><br><span>          * This can occur due to bogus data or D=
oS packets=2E</span><br><span>@@ -397,6 +398,10 @@</span><br><span>     {</=
span><br><span>         return VERDICT_VALID_WKC_V1;</span><br><span>     }=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    else if (op =3D=
=3D P_CONTROL_V2)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        return V=
ERDICT_VALID_CONTROL_V2;</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    }</span><br><span>     else</span><br><span>     {</span><br><span=
>         return VERDICT_VALID_RESET_V2;</span><br><span>@@ -450,6 +455,29 =
@@</span><br><span>     return buf;</span><br><span> }</span><br><span> </s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+struct buffer</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+tls_wrap_control_v2_standalo=
ne(struct tls_wrap_ctx *ctx, const struct tls_auth_standalone *tas,</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+                           =
    const struct session_id *own_sid, const struct buffer *payload)</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    /* Copy buffer here to point at the same =
data but allow tls_wrap_control</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+     * to potentially change buf to point to another buffer wit=
hout</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     * modifyin=
g the buffer in tas */</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    struct buffer buf =3D tas-&gt;workbuf;</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    ASSERT(buf_init(&amp;buf, tas-&gt;frame=2Ebuf=
=2Eheadroom));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* A P_CONTROL_V2 me=
ssage is the session id and then the TLVs: no ACK</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+     * array and no message id, so the payloa=
d goes in as it is=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    ASSERT(buf_copy(&amp;buf, payload));</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    uint8_t header =3D (uint8_t)(P_CONTROL_V2 &lt;&lt; P_OPCODE_SHIF=
T);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    /* Add tls-auth/tls-crypt wrapp=
ing, this might replace buf with</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+     * ctx-&gt;work */</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    tls_wrap_control(ctx, header, &amp;buf, own_sid);</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    return buf;</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+</span><br><span> struct session_id</span><br><span> calculate_ses=
sion_id_hmac(struct session_id client_sid, const struct openvpn_sockaddr *f=
rom,</span><br><span>                           const uint8_t *key, int han=
dwindow, int offset)</span><br><span>diff --git a/src/openvpn/ssl_pkt=2Eh b=
/src/openvpn/ssl_pkt=2Eh</span><br><span>index 3b45492=2E=2Ed5973691 100644=
</span><br><span>--- a/src/openvpn/ssl_pkt=2Eh</span><br><span>+++ b/src/op=
envpn/ssl_pkt=2Eh</span><br><span>@@ -133,6 +133,9 @@</span><br><span>     =
VERDICT_VALID_ACK_V1,</span><br><span>     /** The packet is a valid contro=
l packet with appended wrapped client key */</span><br><span>     VERDICT_V=
ALID_WKC_V1,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /**=
 This packet is a valid P_CONTROL_V2 message; what it carries is for</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+     * the caller to work =
out from its TLVs=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    VERDICT_VALID_CONTROL_V2,</span><br><span>     /** the packet faile=
d on of the various checks */</span><br><span>     VERDICT_INVALID</span><b=
r><span> };</span><br><span>@@ -256,6 +259,26 @@</span><br><span> </span><b=
r><span> </span><br><span> /**</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+ * Wrap an already-built TLV payload into a standalone P_CONTROL=
_V2 packet, to</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * be=
 sent without a session: it prepends the opcode and own_sid and applies</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+ * the same tls-auth/tl=
s-crypt wrapping as any other control channel packet,</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+ * but writes none of the reliability lay=
er&#39;s fields, which P_CONTROL_V2 does</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+ * not have=2E It is to a P_CONTROL_V2 message what tl=
s_reset_standalone() is to</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+ * a reset; the probe reply is its first caller=2E</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+ * @param ctx       tls wrapping context, from the pre=
-decrypt state</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * @p=
aram tas       standalone auth context, providing the work buffer</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+ * @param own_sid   the sessi=
on id to send as ours</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+ * @param payload   the TLVs to wrap</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+ * @return          the wrapped packet, ready to send</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+ */</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+struct buffer tls_wrap_control_v2_stan=
dalone(struct tls_wrap_ctx *ctx,</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+                                             const struct tls_=
auth_standalone *tas,</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+                                             const struct session_id *own=
_sid,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+              =
                               const struct buffer *payload);</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+/**</span><br><span>  * Extracts a control channel message from buf and=
 adjusts the size of</span><br><span>  * buf after the message has been ext=
racted</span><br><span>  * @param buf   The buffer the message should be ex=
tracted from</span><br><span>diff --git a/tests/unit_tests/openvpn/test_pkt=
=2Ec b/tests/unit_tests/openvpn/test_pkt=2Ec</span><br><span>index 8aa3e1f=
=2E=2E8496993 100644</span><br><span>--- a/tests/unit_tests/openvpn/test_pk=
t=2Ec</span><br><span>+++ b/tests/unit_tests/openvpn/test_pkt=2Ec</span><br=
><span>@@ -38,6 +38,7 @@</span><br><span> #include &quot;options=2Eh&quot;<=
/span><br><span> #include &quot;ssl_backend=2Eh&quot;</span><br><span> #inc=
lude &quot;control_msg=2Eh&quot;</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+#include &quot;probe=2Eh&quot;</span><br><span> #include &quot=
;ssl_pkt=2Eh&quot;</span><br><span> #include &quot;tls_crypt=2Eh&quot;</spa=
n><br><span> </span><br><span>@@ -784,6 +785,119 @@</span><br><span>     fr=
ee_tas(&amp;tas);</span><br><span> }</span><br><span> </span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+/* Wrap a probe request as a standalone =
P_CONTROL_V2 with the client side of a</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+ * tls-auth/tls-crypt pair (or with neither), run it thr=
ough the server&#39;s</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+ * stateless first-packet path, and check the verdict, the recovered sess=
ion id</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * and the pa=
yload=2E This is the chain mudp=2Ec walks for a probe=2E */</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+static void</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+control_v2_standalone_roundtrip(struct tl=
s_auth_standalone *tas_client,</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+                                struct tls_auth_standalone *tas_=
server)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    struct link_socket_actual =
from =3D { 0 };</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
struct tls_pre_decrypt_state state =3D { 0 };</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    struct session_id sid =3D { { 0x0b, 1, 2, 3, =
4, 5, 6, 0x0b } };</span><br><span style=3D"color: hsl(120, 100%, 40%);">+<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    const struct pro=
be_request req =3D {</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+        =2Erequest_id =3D 0xdeadbeefcafef00dULL,</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+        =2Etimestamp =3D 0x22446688,</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+        =2Eflags =3D PROBE_R=
EQUEST_FLAG_PROBE_ONLY,</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    };</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struc=
t buffer payload =3D alloc_buf(64);</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    assert_true(probe_request_write(&amp;payload, &amp;req)=
);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    /* Client side: opcode, session =
id and the wrapping around the bare TLVs,</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+     * with none of the reliability layer&#39;s field=
s=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct b=
uffer buf =3D</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
  tls_wrap_control_v2_standalone(&amp;tas_client-&gt;tls_wrap, tas_client, =
&amp;sid, &amp;payload);</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    assert_int_equal((BPTR(&amp;buf))[0] &gt;&gt; P_OPCODE_SHIFT, P_CO=
NTROL_V2);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    /* Server side: the stat=
eless path must take the opcode, verify the</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+     * wrapping and leave exactly the TLVs in newbu=
f, which is what the probe</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+     * parser is then handed=2E */</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    enum first_packet_verdict verdict =3D tls_pre_dec=
rypt_lite(tas_server, &amp;state, &amp;from, &amp;buf);</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(verdict, VERDICT_V=
ALID_CONTROL_V2);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  assert_memory_equal(state=2Epeer_session_id=2Eid, sid=2Eid, SID_SIZE);</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(B=
LEN(&amp;state=2Enewbuf), BLEN(&amp;payload));</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    assert_memory_equal(BPTR(&amp;state=2Enewbuf=
), BPTR(&amp;payload), BLENZ(&amp;payload));</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    struct probe_request got =3D { 0 };</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    assert_int_equal(probe_request_check(&amp;sta=
te=2Enewbuf, req=2Etimestamp, 30, &amp;got), PROBE_OK);</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    assert_true(got=2Erequest_id =3D=3D=
 req=2Erequest_id);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    free_tls_pre_decrypt_state(&amp;state);</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    /* Flipping any single byte must fail authentication: the flip run=
s over</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     * the op=
code, session id, packet id, HMAC or tag and payload alike=2E Not</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+     * for TLS_WRAP_NONE, whe=
re an altered payload is legitimately accepted=2E */</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    if (tas_server-&gt;tls_wrap=2Emode !=
=3D TLS_WRAP_NONE)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        struct =
buffer copy =3D alloc_buf(BLENZ(&amp;buf));</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+        for (int i =3D 0; i &lt; BLEN(&amp;buf); i+=
+)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        {</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+            buf_reset_len(&=
amp;copy);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+         =
   buf_write(&amp;copy, BPTR(&amp;buf), BLENZ(&amp;buf));</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+            (BPTR(&amp;copy))[i] ^=3D=
 0xff;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            s=
truct tls_pre_decrypt_state tstate =3D { 0 };</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+            verdict =3D tls_pre_decrypt_lite(tas_=
server, &amp;tstate, &amp;from, &amp;copy);</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+            assert_int_equal(verdict, VERDICT_INVAL=
ID);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            fre=
e_tls_pre_decrypt_state(&amp;tstate);</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+        }</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+        free_buf(&amp;copy);</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    free_buf(&am=
p;payload);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+static void</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+test_control_v2_standalone_plain(void **ut_state)</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    struct tls_auth_standalone tas =3D { =
0 };</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct fram=
e frame =3D { =2Ebuf =3D { =2Eheadroom =3D 200, =2Epayload_size =3D 1400 },=
 0 };</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    tas=2Efram=
e =3D frame;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    tas=
=2Etls_wrap=2Emode =3D TLS_WRAP_NONE;</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    tas=2Eworkbuf =3D alloc_buf(1600);</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    control_v2_standalone_roundtrip(&amp;tas, &amp;tas);<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    free_tas(&amp;tas);</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+static void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+test_=
control_v2_standalone_tls_auth(void **ut_state)</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    struct tls_auth_standalone tas_server =3D init_tas_auth(KEY_D=
IRECTION_NORMAL);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  struct tls_auth_standalone tas_client =3D init_tas_auth(KEY_DIRECTION_INV=
ERSE);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    packet_id=
_init(&amp;tas_client=2Etls_wrap=2Eopt=2Epacket_id, 5, 5, &quot;UNITTEST&qu=
ot;, 0);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* the =
server only consumes the tls-auth packet id with packet-id state,</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+     * which tls_auth_standal=
one_init() sets up for the real one */</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    packet_id_init(&amp;tas_server=2Etls_wrap=2Eopt=2Epa=
cket_id, 5, 5, &quot;UNITTEST&quot;, 0);</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    now =3D 0x22446688;</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    control_v2_standalone_roundtrip(&amp;tas_client, &amp;tas_server)=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    packet_id_free(&amp;tas_client=2E=
tls_wrap=2Eopt=2Epacket_id);</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    packet_id_free(&amp;tas_server=2Etls_wrap=2Eopt=2Epacket_id);<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    free_tas(&amp;ta=
s_client);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    free_=
tas(&amp;tas_server);</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+static void</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+test_control_v2_standalone_tls_crypt(void=
 **ut_state)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct frame frame =
=3D { =2Ebuf =3D { =2Eheadroom =3D 200, =2Epayload_size =3D 1400 }, 0 };</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct tls_auth_st=
andalone tas_server =3D init_tas_crypt(true);</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    struct tls_auth_standalone tas_client =3D ini=
t_tas_crypt(false);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    tas_server=2Eframe =3D frame;</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    tas_client=2Eframe =3D frame;</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    packet_id_init(&amp;tas_client=2Etls_wrap=
=2Eopt=2Epacket_id, 5, 5, &quot;UNITTEST&quot;, 0);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    now =3D 0x22446688;</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    control_v2_standalone_roundtrip(&amp;tas_client, &am=
p;tas_server);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    packet_id_free(&amp;=
tas_client=2Etls_wrap=2Eopt=2Epacket_id);</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    free_tas(&amp;tas_client);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    free_tas(&amp;tas_server);</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+</span><br><span> static void</span><br><span> t=
est_extract_control_message(void **ut_state)</span><br><span> {</span><br><=
span>@@ -836,6 +950,9 @@</span><br><span>         cmocka_unit_test(test_gen=
erate_reset_packet_resend_wkc),</span><br><span>         cmocka_unit_test(t=
est_generate_reset_packet_tls_auth),</span><br><span>         cmocka_unit_t=
est(test_wkc_not_appended_without_key),</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+        cmocka_unit_test(test_control_v2_standalone_pla=
in),</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        cmocka_=
unit_test(test_control_v2_standalone_tls_auth),</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+        cmocka_unit_test(test_control_v2_standa=
lone_tls_crypt),</span><br><span>         cmocka_unit_test(test_extract_con=
trol_message),</span><br><span>         cmocka_unit_test(test_tlv_write_u16=
_wire_format),</span><br><span>         cmocka_unit_test(test_tlv_header_ro=
undtrip),</span><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/1744?usp=3Demail">change 1744</a>=2E To unsubscribe,=
 or for help writing mail filters, visit <a href=3D"https://gerrit=2Eopenvp=
n=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D=
"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemt=
ype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https=
://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1744?usp=3Demail"/><meta itemprop=3D"=
name" content=3D"View Change"/></div></div>

<div style=3D"display:none"> G=
errit-MessageType: newpatchset </div>
<div style=3D"display:none"> Gerrit-P=
roject: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master <=
/div>
<div style=3D"display:none"> Gerrit-Change-Id: I930d3789e0313aa0c3bc5=
1ee5fd1d108343d59f0 </div>
<div style=3D"display:none"> Gerrit-Change-Numbe=
r: 1744 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 35 </div>
<div=
 style=3D"display:none"> Gerrit-Owner: Lev Stipakov &lt;lstipakov@gmail=2Ec=
om&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &l=
t;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit=
-Reviewer: Ralf Lici &lt;ralf@mandelbit=2Ecom&gt; </div>
<div style=3D"disp=
lay:none"> Gerrit-Reviewer: Steffan Karger &lt;steffan@karger=2Eme&gt; </di=
v>
<div style=3D"display:none"> Gerrit-CC: Frank Lichtenheld &lt;frank@lich=
tenheld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-CC: R=C4=83zva=
n Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"=
> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; =
</div>

</body></html>
--DGD382gr3jc=--


--===============3967210191796688301==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============3967210191796688301==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============3967210191796688301==--

