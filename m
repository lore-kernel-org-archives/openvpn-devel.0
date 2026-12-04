Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C85B606A322
	for <openvpn-devel@archiver.kernel.org>; Fri,  4 Dec 2026 14:34:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=EzGZKjgb;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=GGQ7vROZ;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Q0iUWpY6;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=Rp3zY4wM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=D0vo9aXynVgiC638ejSR9zWjuMAwA1d4P6a6bzwT2YE=; b=EzGZKjgb9vFIpYzSevi5nc6rlX
	h/cJWe1I+iJGf9vySjDWfK8qaxrrJ8XKmexx9wDTl0RS6RP6mmwaG9CcCD0LMU4kj0bjBSR7AwMqV
	mQsme+R18rqeaMbNGXV90ln/gRZhKY/fv3qpEj5WDT0Uz3gRxJI6YleHLFwuLJSOVMN8=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xZUNC-0000000038t-34gd;
	Fri, 04 Dec 2026 14:34:54 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xZUNB-0000000038h-2UtI
 for openvpn-devel@lists.sourceforge.net;
 Fri, 04 Dec 2026 14:34:53 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=NcgqkvVik3zh7Nr/KrK3MbbtcfbCNljmj+cxBJWDG/U=; b=GGQ7vROZ/Q1vrwGyfBrDxAGQgX
 G/sQRLEwh/St5OkmtsPXa8knASjKHTXanDrjUUPwS7x6DHqoUhXV0tZBr+cO1Ph2K7c2wiCFq84/7
 JPlQj5+RAicBvfRbg+hDLJ/nL3QbRSEWtwnLmQnn8n1Jdmjm+kX+dgKwPYoq61lDIjxU=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=NcgqkvVik3zh7Nr/KrK3MbbtcfbCNljmj+cxBJWDG/U=; b=Q0iUWpY6cIwlFM1eqW9TVet7ir
 M/fk1ei4TTFy0ppMS4WzNNc2ASeDpAB0+82On2KkcEI3kGwhnwtvxY06fIVfzU3vS9O3uX7mxdNHU
 RlyIQ8VQ2qVhC6hcyCBOQrvjhf/fxo0MpzSEC+e1WbFsgnF+iV1SmemkxhVrRWTQAD6g=;
Received: from mail-wr1-f52.google.com ([209.85.221.52])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xZUN6-000000002k3-3nu7 for openvpn-devel@lists.sourceforge.net;
 Fri, 04 Dec 2026 14:34:53 +0000
Received: by mail-wr1-f52.google.com with SMTP id
 ffacd0b85a97d-4ac109a8a12so614121f8f.3
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 04 Dec 2026 06:34:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796394882; x=1796999682; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=NcgqkvVik3zh7Nr/KrK3MbbtcfbCNljmj+cxBJWDG/U=;
 b=Rp3zY4wMwbz8WWrfq003o11dbJvKSpmQUcCKRnRW+bQzq/YupjxNIFpklXZsDdHd+W
 a+qn/YJXmSqnhHmGxzTNaDEaH9DUz/ShuWm4F+PiE6C2SIE6rO+VUSk9dEIacW051Xze
 ZlSk2pEL9NmQ70ap4am19w/zuPfosu6SwbQhx+1H0e0TFP7HL9JdZPfbP5Q3423Vxlh1
 E55Hrz6J7gsSqM2+f9TbzykSknQjglcMX+5ORLZeNV+x64DgmmSYkvE9FoEdhtDj8o4y
 MhQUqVHY2rd5Zxoragbr3zI2nzgdOf4Kj0aPqLgnDF7SiPuypdrog1B/sUc0jJvRnVjm
 kNGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796394882; x=1796999682;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=NcgqkvVik3zh7Nr/KrK3MbbtcfbCNljmj+cxBJWDG/U=;
 b=Mx12LoK5UCAV1pLA4eK0jrLrIA5s423sGjbkZJqw+etaBhWHRDBsHsCgiej9Bx4Y/L
 Pustug6Uf9A48R3yXP3HTDXXPZy8PwQRxyrnG9rVvRd76jZBlXAmQCd0sIsmGGvrm0Ka
 /8N3+SkEBKsyqhZ7Y+CYWrcXFxSsIOAv2ZFU441xdIJCLsHrFl9IFX9oN5ThIR79+jgF
 DmX8IFAPc8gH8YzZXboKL5Ep1ud3pPChNEVphPZIVYLrUJHKToIa1kEOsqsnU6auI7HI
 pdBBAlcwhgoob3mg4MNUNY2sUaI3HsVDnEb5STh4sgkd85VPKHHEqSqcIdYkpzo6n3cB
 j5ZQ==
X-Gm-Message-State: AB4q+uE/vb/3q7uwIMxkn9LNAx8AVUMIiguR6/pR2bHJ+0/d8kYa/gMA
 UoRYGKLsdW64CGgB07or9oNcviszQU84s2yRK8mHdj065sOyEJULXBeTLdeIGs3Gebhqq9tNDSa
 1VTOFi+nJV8SUefp1oyXjdaRlgs8F2wOGTtw+czRBppL4LBzs7+Wed1nqoyZ4nmhTrdpg
X-Gm-Gg: AZFdTZdAnEkcuWqRCqfaC4RMV1SG/OzxTUVlNcg5Wyb4IZvg13a7iw7W7SmS5HnkaIb
 oUx2MMzeprlTbG7fiJdj8hpMHzZ031zPvZ2UywAQdPYBpkfRMIw3YRq0AyssPIkGUqUqu6OCbFw
 8VpuBCNbpDFfVNHRd+6cRRDbnpFFKvohHlOAb85o7e7YNaFrj2D9lkdO7FFywOzMfaKi+veAQo9
 glmHqMvuR1/6Nyv+G/5AFOLYIXdlFUa5zz8e6Ix7eiimOWFg61lnDkh2Y/5GiiJzPQf2/E/mMt8
 7lt1i/2lI/jq8pnvef5BujCa0MTm/lgUKwqHtFqYUp2ZalfL22HfojmQDd0dhpYVhuXNqoJ/KI5
 FT2NAthVPsAYbJ8onKK0wRmxXF90sp6BqIxO1xJ8OJEW4ZhKWDF9q5atvTwCtibEovpxC1oKLIu
 Xgb1B9t0erXxl/hCjuSdkCO95ePICyGmlfzWvrkR7j8D++JwV7Wv9nGJfnGh+n+914kphgaluTs
 E8EXdq5jTfnwOpRrODlLlSYRTsTDaRjKIv/ewvgUb+tXXILeaTbxJvTWO+Yt6vmmZY3pm03/Q6N
 CS72/VzMxhHvobkyr7UEjrqkCZZaVj+5kDr2xZWP7jC/OU2c/MWfW3tjsVmWbbpw7DV0tySEBaJ
 4qMvQ+OZteny/s5LxTthLzcHQft1RVXalBsE+YpVV8Bh983d7NcKWdyVi8DjyWIQz9pQVV0Mkeb
 G14wR3j/dqJTweww==
X-Received: by 2002:a05:6000:45c1:b0:4a7:518f:bec2 with SMTP id
 ffacd0b85a97d-4d1e909aff5mr2576133f8f.28.1796394881878; 
 Fri, 04 Dec 2026 06:34:41 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d1723b8b6fsm5893722f8f.10.2026.12.04.06.34.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 06:34:41 -0800 (PST)
X-Google-Original-From: "Lev Stipakov (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 4 Dec 2026 14:34:36 +0000
To: Ralf Lici <ralf@mandelbit.com>, Steffan Karger <steffan@karger.me>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 33
X-Gerrit-Change-Id: I930d3789e0313aa0c3bc51ee5fd1d108343d59f0
X-Gerrit-Change-Number: 1744
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/1744?usp=email>
X-Gerrit-Commit: 7da56043324dd216f273fd4668efcbdaf2324cb9
In-Reply-To: <gerrit.1782719911000.I930d3789e0313aa0c3bc51ee5fd1d108343d59f0@gerrit.openvpn.net>
References: <gerrit.1782719911000.I930d3789e0313aa0c3bc51ee5fd1d108343d59f0@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzgyNzE5OTExMDAwLkk5MzBkMzc4OWUwMzEzYWEwYzNiYzUxZWU1ZmQxZDEwODM0M2Q1OWYwQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <1972c99c940f15f34180fb872acb6b0945b24c11-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xZUN6-000000002k3-3nu7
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
Content-Type: multipart/mixed; boundary="===============6397947172224566614=="
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============6397947172224566614==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="OSixYZU6x7s="; charset=UTF-8

--OSixYZU6x7s=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Frank Lichtenheld, Lev =
Stipakov, Ralf Lici, R=C4=83zvan Cojocaru, Steffan Karger=2E

Hello Arne Sc=
hwabe, Ralf Lici, Steffan Karger, 

I'd like you to reexamine a change=2E P=
lease visit

    https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1744?usp=3Demai=
l

to look at the new patch set (#33)=2E

The following approvals got outda=
ted and were removed:
Code-Review-1 by Steffan Karger


Change subject: pro=
be: Answer probe requests on the server (P_CONTROL_V2)
=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

probe: Answer probe requests on=
 the server (P_CONTROL_V2)

Let a --mode server UDP listener answer a serve=
r probe without creating
a session, so that probing costs the server no sta=
te at all=2E

tls_pre_decrypt_lite() now accepts P_CONTROL_V2 and reports i=
t as
VERDICT_VALID_CONTROL_V2, and tls_wrap_control_v2_standalone() wraps a=

bare TLV payload the way tls_reset_standalone() wraps a reset, minus
the r=
eliability layer's fields, which P_CONTROL_V2 does not carry=2E
do_pre_decr=
ypt_check() classifies what arrived with
probe_request_check() and answers =
with a probe reply naming the request
it answers=2E

A reply is charged aga=
inst the same budget as the reset replies, and
only once one is going to be=
 sent, so that a flood of probes is capped
exactly like a flood of resets=
=2E A stale request, one whose timestamp is
outside the window, is still an=
swered, but out of a budget of its own,
a twentieth of --connect-freq-initi=
al per period and at least one: a
client with an unsynchronised clock can s=
till probe, and a replayed
request gets no more than that=2E That budget's =
limiter is quiet, since
saying in the log that a replayed probe hit it woul=
d be the flood
writing the log=2E

The wire protocol leaves the width of th=
at window to the server and
only gives 10 seconds as an example=2E We take =
a minute, which is
ordinary clock skew in the field; a client beyond it is =
not locked
out, its requests are answered from the stale budget=2E

The rep=
ly carries as its own session id the same stateless cookie the
handshake it=
self hands out, so that the server keeps nothing per probe
and the reply ca=
n later stand in for its reset, which is what lets a
client carry on into a=
 handshake from it=2E That part comes later; for
now the client never sends=
 a probe=2E

Until a later patch advertises a non-zero connect_lifetime, th=
is server
answers every probe with 0=2E For a probe_only request that is a =
correct
answer, meaning we hold no state for the client, but a client probi=
ng
with probe_only unset has to read it as a refusal and move on to the
nex=
t remote rather than fall back to a normal handshake=2E Our own client
cann=
ot hit this, as it does not probe yet, but it does mean this patch
should n=
ot reach a release without the connect_lifetime one=2E

P_CONTROL_WKC_V2, a=
 probe from a tls-crypt-v2 client that appends its
wrapped key, is not acce=
pted yet and is rejected like any other opcode
that does not belong here=2E=
 It needs the key unwrapped before the
message can be read, and that follow=
s separately=2E

Change-Id: I930d3789e0313aa0c3bc51ee5fd1d108343d59f0
Signe=
d-off-by: Lev Stipakov <lev@openvpn=2Enet>
---
M src/openvpn/mudp=2Ec
M src=
/openvpn/multi=2Ec
M src/openvpn/multi=2Eh
M src/openvpn/probe=2Eh
M src/op=
envpn/reflect_filter=2Ec
M src/openvpn/reflect_filter=2Eh
M src/openvpn/ssl=
_pkt=2Ec
M src/openvpn/ssl_pkt=2Eh
M tests/unit_tests/openvpn/test_pkt=2Ec
=
9 files changed, 259 insertions(+), 3 deletions(-)


  git pull ssh://gerri=
t=2Eopenvpn=2Enet:29418/openvpn refs/changes/44/1744/33

diff --git a/src/o=
penvpn/mudp=2Ec b/src/openvpn/mudp=2Ec
index 0e1e21d=2E=2E783daf0 100644
--=
- a/src/openvpn/mudp=2Ec
+++ b/src/openvpn/mudp=2Ec
@@ -34,6 +34,7 @@
 #inc=
lude "memdbg=2Eh"
 #include "ssl_pkt=2Eh"
 #include "sid_hash=2Eh"
+#includ=
e "probe=2Eh"
 
 #ifdef HAVE_SYS_INOTIFY_H
 #include <sys/inotify=2Eh>
@@ -=
90,6 +91,34 @@
                           "Reset packet from client, sendin=
g HMAC based reset challenge", sock);
 }
 
+/* Send a probe reply back to t=
he peer that sent us a probe request,
+ * synchronously and without keeping=
 any state, as the reset path does=2E */
+static void
+send_probe_reply(str=
uct multi_context *m, struct tls_pre_decrypt_state *state,
+               =
  const struct tls_auth_standalone *tas, const struct probe_reply *reply,
+=
                 const struct session_id *own_sid, struct link_socket *sock=
)
+{
+    struct gc_arena gc =3D gc_new();
+
+    /* the message is the rep=
ly TLV and nothing else */
+    struct buffer payload =3D alloc_buf_gc(CTRL=
_MSG_TLV_HEADER_LEN + PROBE_REPLY_LEN, &gc);
+    if (!probe_reply_write(&p=
ayload, reply))
+    {
+        gc_free(&gc);
+        return;
+    }
+
+  =
  reset_packet_id_send(&state->tls_wrap_tmp=2Eopt=2Epacket_id=2Esend);
+   =
 state->tls_wrap_tmp=2Eopt=2Epacket_id=2Erec=2Einitialized =3D true;
+
+   =
 struct buffer buf =3D
+        tls_wrap_control_v2_standalone(&state->tls_=
wrap_tmp, tas, own_sid, &payload);
+    send_standalone_reply(m, &buf, "Ser=
ver Probe", "Probe request from client, sending probe reply",
+            =
              sock);
+
+    gc_free(&gc);
+}
+
 /**
  * Verdict if this pac=
ket should create a new session=2E If a packet is invalid
  * or we send ou=
t an HMAC based challenge, we do not want to create a new
@@ -227,6 +256,44=
 @@
 
         return action;
     }
+    else if (verdict =3D=3D VERDICT_V=
ALID_CONTROL_V2)
+    {
+        /* read_control_auth() has taken off the o=
pcode, the session id and
+         * any wrapping, so newbuf is positioned=
 at the TLVs=2E */
+        struct probe_request req =3D { 0 };
+        en=
um probe_verdict probe =3D
+            probe_request_check(&state->newbuf,=
 (uint64_t)now, PROBE_TIMESTAMP_WINDOW, &req);
+        if (probe =3D=3D PR=
OBE_INVALID)
+        {
+            return PRE_DECRYPT_NO_ACTION;
+       =
 }
+
+        /* Check the stale budget first=2E Refused stale probes shoul=
d not
+         * deplete the main budget=2E */
+        if (probe =3D=3D P=
ROBE_STALE && !reflect_filter_rate_limit_check(m->stale_probe_limiter))
+  =
      {
+            return PRE_DECRYPT_NO_ACTION;
+        }
+
+        /*=
 Charged only now that a reply is going out, so that the probes we
+       =
  * answer are capped exactly like the resets we answer=2E */
+        if (=
!reflect_filter_rate_limit_check(m->initial_rate_limiter))
+        {
+    =
        return PRE_DECRYPT_NO_ACTION;
+        }
+
+        struct probe_re=
ply reply =3D { =2Erequest_id =3D req=2Erequest_id };
+
+        /* We answ=
er with the handshake's own stateless cookie, so we keep
+         * nothin=
g per probe and the reply can later stand in for our reset=2E */
+        s=
truct session_id sid =3D
+            calculate_session_id_hmac(state->peer=
_session_id, from, hmac_key, handwindow, 0);
+
+        send_probe_reply(m,=
 state, tas, &reply, &sid, sock);
+
+        /* a probe never creates a ses=
sion */
+        return PRE_DECRYPT_NO_ACTION;
+    }
 
     /* VERDICT_INV=
ALID */
     return PRE_DECRYPT_NO_ACTION;
diff --git a/src/openvpn/multi=
=2Ec b/src/openvpn/multi=2Ec
index 8dbde76=2E=2Ee083f639 100644
--- a/src/o=
penvpn/multi=2Ec
+++ b/src/openvpn/multi=2Ec
@@ -401,6 +401,11 @@
     m->n=
ew_connection_limiter =3D frequency_limit_init(t->options=2Ecf_max, t->opti=
ons=2Ecf_per);
     m->initial_rate_limiter =3D
         initial_rate_limit=
_init(t->options=2Ecf_initial_max, t->options=2Ecf_initial_per);
+    /* St=
ale probe requests get a budget of their own, a twentieth of the
+     * in=
itial packet rate, so they cannot crowd out handshakes=2E */
+    m->stale_=
probe_limiter =3D initial_rate_limit_init(max_int(1, t->options=2Ecf_initia=
l_max / 20),
+                                                     t->optio=
ns=2Ecf_initial_per);
+    m->stale_probe_limiter->quiet =3D true;
 
     /=
*
      * Allocate broadcast/multicast buffer list
@@ -782,6 +787,7 @@
    =
     ifconfig_pool_free(m->ifconfig_pool);
         frequency_limit_free(m-=
>new_connection_limiter);
         initial_rate_limit_free(m->initial_rate_=
limiter);
+        initial_rate_limit_free(m->stale_probe_limiter);
       =
  multi_reap_free(m->reaper);
         mroute_helper_free(m->route_helper);=

         multi_io_free(m->multi_io);
diff --git a/src/openvpn/multi=2Eh b/=
src/openvpn/multi=2Eh
index 3d2e932=2E=2Eecc7158 100644
--- a/src/openvpn/m=
ulti=2Eh
+++ b/src/openvpn/multi=2Eh
@@ -194,6 +194,8 @@
     struct ifconf=
ig_pool *ifconfig_pool;
     struct frequency_limit *new_connection_limiter=
;
     struct initial_packet_rate_limit *initial_rate_limiter;
+    /** bud=
get for answering probe requests whose timestamp is stale */
+    struct in=
itial_packet_rate_limit *stale_probe_limiter;
     struct mroute_helper *ro=
ute_helper;
     struct multi_reap *reaper;
     struct mroute_addr local;
=
diff --git a/src/openvpn/probe=2Eh b/src/openvpn/probe=2Eh
index f836416=2E=
=2E0918d4c 100644
--- a/src/openvpn/probe=2Eh
+++ b/src/openvpn/probe=2Eh
@=
@ -167,6 +167,13 @@
  */
 bool probe_timestamp_in_window(uint64_t probe_ts,=
 uint64_t now, uint64_t window_secs);
 
+/* How far a probe request's times=
tamp may be from ours for the request to
+ * count as current=2E The protoc=
ol leaves this to the server and gives 10
+ * seconds only as an example; a=
 minute of clock skew is common in the field,
+ * and a client beyond it is=
 not locked out, it is answered from the smaller
+ * budget the server keep=
s for stale requests=2E */
+#define PROBE_TIMESTAMP_WINDOW 60
+
 /** what p=
robe_request_check() made of a received message */
 enum probe_verdict
 {
d=
iff --git a/src/openvpn/reflect_filter=2Ec b/src/openvpn/reflect_filter=2Ec=

index 953fff5=2E=2E8ba742d 100644
--- a/src/openvpn/reflect_filter=2Ec
+++=
 b/src/openvpn/reflect_filter=2Ec
@@ -44,7 +44,7 @@
     if (now > irl->las=
t_period_reset + irl->period_length)
     {
         int64_t dropped =3D ir=
l->curr_period_counter - irl->max_per_period;
-        if (dropped > 0)
+  =
      if (dropped > 0 && !irl->quiet)
         {
             msg(D_TLS_DEB=
UG_LOW,
                 "Dropped %" PRId64 " initial handshake packets"
@@=
 -60,7 +60,7 @@
 
     bool over_limit =3D irl->curr_period_counter > irl->=
max_per_period;
 
-    if (over_limit && !irl->warning_displayed)
+    if (=
over_limit && !irl->warning_displayed && !irl->quiet)
     {
         msg(M=
_WARN,
             "Note: --connect-freq-initial %" PRId64 " %d rate limit=
 "
@@ -96,6 +96,7 @@
     irl->curr_period_counter =3D 0;
     irl->last_pe=
riod_reset =3D 0;
     irl->warning_displayed =3D false;
+    irl->quiet =
=3D false;
 
     return irl;
 }
diff --git a/src/openvpn/reflect_filter=2E=
h b/src/openvpn/reflect_filter=2Eh
index 84915e8c6=2E=2Efce36b5 100644
--- =
a/src/openvpn/reflect_filter=2Eh
+++ b/src/openvpn/reflect_filter=2Eh
@@ -4=
4,6 +44,11 @@
     /* we want to warn once per period that packets are bein=
g started to
      * be dropped */
     bool warning_displayed;
+
+    /* d=
rop silently: no warning and no per-period summary in the log=2E For a
+   =
  * limiter that caps something an attacker can trigger at will, where the
=
+     * log messages would only turn the flood into a second flood */
+    =
bool quiet;
 };
 
 
diff --git a/src/openvpn/ssl_pkt=2Ec b/src/openvpn/ssl_=
pkt=2Ec
index b0377f3=2E=2E80e365e 100644
--- a/src/openvpn/ssl_pkt=2Ec
+++=
 b/src/openvpn/ssl_pkt=2Ec
@@ -322,7 +322,8 @@
 
     /* Allow only the res=
et packet or the first packet of the actual handshake=2E */
     if (op !=
=3D P_CONTROL_HARD_RESET_CLIENT_V2 && op !=3D P_CONTROL_HARD_RESET_CLIENT_V=
3
-        && op !=3D P_CONTROL_V1 && op !=3D P_CONTROL_WKC_V1 && op !=3D P=
_ACK_V1)
+        && op !=3D P_CONTROL_V1 && op !=3D P_CONTROL_WKC_V1 && op=
 !=3D P_ACK_V1
+        && op !=3D P_CONTROL_V2)
     {
         /*
       =
   * This can occur due to bogus data or DoS packets=2E
@@ -397,6 +398,10 @=
@
     {
         return VERDICT_VALID_WKC_V1;
     }
+    else if (op =3D=
=3D P_CONTROL_V2)
+    {
+        return VERDICT_VALID_CONTROL_V2;
+    }
 =
    else
     {
         return VERDICT_VALID_RESET_V2;
@@ -450,6 +455,29 @=
@
     return buf;
 }
 
+struct buffer
+tls_wrap_control_v2_standalone(stru=
ct tls_wrap_ctx *ctx, const struct tls_auth_standalone *tas,
+             =
                  const struct session_id *own_sid, const struct buffer *pa=
yload)
+{
+    /* Copy buffer here to point at the same data but allow tls_=
wrap_control
+     * to potentially change buf to point to another buffer w=
ithout
+     * modifying the buffer in tas */
+    struct buffer buf =3D ta=
s->workbuf;
+    ASSERT(buf_init(&buf, tas->frame=2Ebuf=2Eheadroom));
+
+  =
  /* A P_CONTROL_V2 message is the session id and then the TLVs: no ACK
+  =
   * array and no message id, so the payload goes in as it is=2E */
+    AS=
SERT(buf_copy(&buf, payload));
+
+    uint8_t header =3D (uint8_t)(P_CONTRO=
L_V2 << P_OPCODE_SHIFT);
+
+    /* Add tls-auth/tls-crypt wrapping, this mi=
ght replace buf with
+     * ctx->work */
+    tls_wrap_control(ctx, header=
, &buf, own_sid);
+
+    return buf;
+}
+
 struct session_id
 calculate_ses=
sion_id_hmac(struct session_id client_sid, const struct openvpn_sockaddr *f=
rom,
                           const uint8_t *key, int handwindow, int off=
set)
diff --git a/src/openvpn/ssl_pkt=2Eh b/src/openvpn/ssl_pkt=2Eh
index 3=
b45492=2E=2Ed5973691 100644
--- a/src/openvpn/ssl_pkt=2Eh
+++ b/src/openvpn=
/ssl_pkt=2Eh
@@ -133,6 +133,9 @@
     VERDICT_VALID_ACK_V1,
     /** The pa=
cket is a valid control packet with appended wrapped client key */
     VER=
DICT_VALID_WKC_V1,
+    /** This packet is a valid P_CONTROL_V2 message; wh=
at it carries is for
+     * the caller to work out from its TLVs=2E */
+  =
  VERDICT_VALID_CONTROL_V2,
     /** the packet failed on of the various ch=
ecks */
     VERDICT_INVALID
 };
@@ -256,6 +259,26 @@
 
 
 /**
+ * Wrap an =
already-built TLV payload into a standalone P_CONTROL_V2 packet, to
+ * be =
sent without a session: it prepends the opcode and own_sid and applies
+ * =
the same tls-auth/tls-crypt wrapping as any other control channel packet,
+=
 * but writes none of the reliability layer's fields, which P_CONTROL_V2 do=
es
+ * not have=2E It is to a P_CONTROL_V2 message what tls_reset_standalon=
e() is to
+ * a reset; the probe reply is its first caller=2E
+ *
+ * @para=
m ctx       tls wrapping context, from the pre-decrypt state
+ * @param tas=
       standalone auth context, providing the work buffer
+ * @param own_si=
d   the session id to send as ours
+ * @param payload   the TLVs to wrap
+ =
* @return          the wrapped packet, ready to send
+ */
+struct buffer tl=
s_wrap_control_v2_standalone(struct tls_wrap_ctx *ctx,
+                   =
                          const struct tls_auth_standalone *tas,
+         =
                                    const struct session_id *own_sid,
+    =
                                         const struct buffer *payload);
+
+=

+/**
  * Extracts a control channel message from buf and adjusts the size =
of
  * buf after the message has been extracted
  * @param buf   The buffer=
 the message should be extracted from
diff --git a/tests/unit_tests/openvpn=
/test_pkt=2Ec b/tests/unit_tests/openvpn/test_pkt=2Ec
index 8aa3e1f=2E=2E84=
96993 100644
--- a/tests/unit_tests/openvpn/test_pkt=2Ec
+++ b/tests/unit_t=
ests/openvpn/test_pkt=2Ec
@@ -38,6 +38,7 @@
 #include "options=2Eh"
 #inclu=
de "ssl_backend=2Eh"
 #include "control_msg=2Eh"
+#include "probe=2Eh"
 #in=
clude "ssl_pkt=2Eh"
 #include "tls_crypt=2Eh"
 
@@ -784,6 +785,119 @@
     =
free_tas(&tas);
 }
 
+/* Wrap a probe request as a standalone P_CONTROL_V2 =
with the client side of a
+ * tls-auth/tls-crypt pair (or with neither), ru=
n it through the server's
+ * stateless first-packet path, and check the ve=
rdict, the recovered session id
+ * and the payload=2E This is the chain mu=
dp=2Ec walks for a probe=2E */
+static void
+control_v2_standalone_roundtri=
p(struct tls_auth_standalone *tas_client,
+                                =
struct tls_auth_standalone *tas_server)
+{
+    struct link_socket_actual f=
rom =3D { 0 };
+    struct tls_pre_decrypt_state state =3D { 0 };
+    stru=
ct session_id sid =3D { { 0x0b, 1, 2, 3, 4, 5, 6, 0x0b } };
+
+    const st=
ruct probe_request req =3D {
+        =2Erequest_id =3D 0xdeadbeefcafef00dU=
LL,
+        =2Etimestamp =3D 0x22446688,
+        =2Eflags =3D PROBE_REQUE=
ST_FLAG_PROBE_ONLY,
+    };
+    struct buffer payload =3D alloc_buf(64);
+=
    assert_true(probe_request_write(&payload, &req));
+
+    /* Client side=
: opcode, session id and the wrapping around the bare TLVs,
+     * with no=
ne of the reliability layer's fields=2E */
+    struct buffer buf =3D
+    =
    tls_wrap_control_v2_standalone(&tas_client->tls_wrap, tas_client, &sid,=
 &payload);
+    assert_int_equal((BPTR(&buf))[0] >> P_OPCODE_SHIFT, P_CONT=
ROL_V2);
+
+    /* Server side: the stateless path must take the opcode, ve=
rify the
+     * wrapping and leave exactly the TLVs in newbuf, which is wh=
at the probe
+     * parser is then handed=2E */
+    enum first_packet_ver=
dict verdict =3D tls_pre_decrypt_lite(tas_server, &state, &from, &buf);
+  =
  assert_int_equal(verdict, VERDICT_VALID_CONTROL_V2);
+    assert_memory_e=
qual(state=2Epeer_session_id=2Eid, sid=2Eid, SID_SIZE);
+    assert_int_equ=
al(BLEN(&state=2Enewbuf), BLEN(&payload));
+    assert_memory_equal(BPTR(&s=
tate=2Enewbuf), BPTR(&payload), BLENZ(&payload));
+
+    struct probe_reque=
st got =3D { 0 };
+    assert_int_equal(probe_request_check(&state=2Enewbuf=
, req=2Etimestamp, 30, &got), PROBE_OK);
+    assert_true(got=2Erequest_id =
=3D=3D req=2Erequest_id);
+    free_tls_pre_decrypt_state(&state);
+
+    /=
* Flipping any single byte must fail authentication: the flip runs over
+  =
   * the opcode, session id, packet id, HMAC or tag and payload alike=2E No=
t
+     * for TLS_WRAP_NONE, where an altered payload is legitimately accep=
ted=2E */
+    if (tas_server->tls_wrap=2Emode !=3D TLS_WRAP_NONE)
+    {
+=
        struct buffer copy =3D alloc_buf(BLENZ(&buf));
+        for (int i =
=3D 0; i < BLEN(&buf); i++)
+        {
+            buf_reset_len(&copy);
+=
            buf_write(&copy, BPTR(&buf), BLENZ(&buf));
+            (BPTR(&=
copy))[i] ^=3D 0xff;
+            struct tls_pre_decrypt_state tstate =3D {=
 0 };
+            verdict =3D tls_pre_decrypt_lite(tas_server, &tstate, &f=
rom, &copy);
+            assert_int_equal(verdict, VERDICT_INVALID);
+    =
        free_tls_pre_decrypt_state(&tstate);
+        }
+        free_buf(&=
copy);
+    }
+
+    free_buf(&payload);
+}
+
+static void
+test_control_v2=
_standalone_plain(void **ut_state)
+{
+    struct tls_auth_standalone tas =
=3D { 0 };
+    struct frame frame =3D { =2Ebuf =3D { =2Eheadroom =3D 200, =
=2Epayload_size =3D 1400 }, 0 };
+    tas=2Eframe =3D frame;
+    tas=2Etls=
_wrap=2Emode =3D TLS_WRAP_NONE;
+    tas=2Eworkbuf =3D alloc_buf(1600);
+
+=
    control_v2_standalone_roundtrip(&tas, &tas);
+
+    free_tas(&tas);
+}
=
+
+static void
+test_control_v2_standalone_tls_auth(void **ut_state)
+{
+  =
  struct tls_auth_standalone tas_server =3D init_tas_auth(KEY_DIRECTION_NOR=
MAL);
+    struct tls_auth_standalone tas_client =3D init_tas_auth(KEY_DIRE=
CTION_INVERSE);
+    packet_id_init(&tas_client=2Etls_wrap=2Eopt=2Epacket_i=
d, 5, 5, "UNITTEST", 0);
+    /* the server only consumes the tls-auth pack=
et id with packet-id state,
+     * which tls_auth_standalone_init() sets u=
p for the real one */
+    packet_id_init(&tas_server=2Etls_wrap=2Eopt=2Epa=
cket_id, 5, 5, "UNITTEST", 0);
+
+    now =3D 0x22446688;
+    control_v2_s=
tandalone_roundtrip(&tas_client, &tas_server);
+
+    packet_id_free(&tas_c=
lient=2Etls_wrap=2Eopt=2Epacket_id);
+    packet_id_free(&tas_server=2Etls_=
wrap=2Eopt=2Epacket_id);
+    free_tas(&tas_client);
+    free_tas(&tas_ser=
ver);
+}
+
+static void
+test_control_v2_standalone_tls_crypt(void **ut_sta=
te)
+{
+    struct frame frame =3D { =2Ebuf =3D { =2Eheadroom =3D 200, =2Ep=
ayload_size =3D 1400 }, 0 };
+    struct tls_auth_standalone tas_server =3D=
 init_tas_crypt(true);
+    struct tls_auth_standalone tas_client =3D init_=
tas_crypt(false);
+    tas_server=2Eframe =3D frame;
+    tas_client=2Efram=
e =3D frame;
+    packet_id_init(&tas_client=2Etls_wrap=2Eopt=2Epacket_id, =
5, 5, "UNITTEST", 0);
+
+    now =3D 0x22446688;
+    control_v2_standalone=
_roundtrip(&tas_client, &tas_server);
+
+    packet_id_free(&tas_client=2Et=
ls_wrap=2Eopt=2Epacket_id);
+    free_tas(&tas_client);
+    free_tas(&tas_=
server);
+}
+
 static void
 test_extract_control_message(void **ut_state)
 =
{
@@ -836,6 +950,9 @@
         cmocka_unit_test(test_generate_reset_packet_=
resend_wkc),
         cmocka_unit_test(test_generate_reset_packet_tls_auth)=
,
         cmocka_unit_test(test_wkc_not_appended_without_key),
+        cm=
ocka_unit_test(test_control_v2_standalone_plain),
+        cmocka_unit_test=
(test_control_v2_standalone_tls_auth),
+        cmocka_unit_test(test_contr=
ol_v2_standalone_tls_crypt),
         cmocka_unit_test(test_extract_control=
_message),
         cmocka_unit_test(test_tlv_write_u16_wire_format),
     =
    cmocka_unit_test(test_tlv_header_roundtrip),

-- 
To view, visit https:=
//gerrit=2Eopenvpn=2Enet/c/openvpn/+/1744?usp=3Demail
To unsubscribe, or fo=
r help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?=
usp=3Demail

Gerrit-MessageType: newpatchset
Gerrit-Project: openvpn
Gerrit=
-Branch: master
Gerrit-Change-Id: I930d3789e0313aa0c3bc51ee5fd1d108343d59f0=

Gerrit-Change-Number: 1744
Gerrit-PatchSet: 33
Gerrit-Owner: Lev Stipakov =
<lstipakov@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=
=2Eorg>
Gerrit-Reviewer: Ralf Lici <ralf@mandelbit=2Ecom>
Gerrit-Reviewer: =
Steffan Karger <steffan@karger=2Eme>
Gerrit-CC: Frank Lichtenheld <frank@li=
chtenheld=2Ecom>
Gerrit-CC: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Ge=
rrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Att=
ention: Ralf Lici <ralf@mandelbit=2Ecom>
Gerrit-Attention: Lev Stipakov <ls=
tipakov@gmail=2Ecom>
Gerrit-Attention: R=C4=83zvan Cojocaru <razvanc@mailbo=
x=2Eorg>
Gerrit-Attention: Steffan Karger <steffan@karger=2Eme>
Gerrit-Atte=
ntion: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Attention: Frank Li=
chtenheld <frank@lichtenheld=2Ecom>

--OSixYZU6x7s=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Frank Lichtenheld, Lev Stipakov, Ralf L=
ici, R=C4=83zvan Cojocaru, Steffan Karger=2E </p>
<p>Lev Stipakov <strong>u=
ploaded patch set #33</strong> to this change=2E</p><p><a href=3D"https://g=
errit=2Eopenvpn=2Enet/c/openvpn/+/1744?usp=3Demail">View Change</a></p><p>T=
he following approvals got outdated and were removed:
Code-Review-1 by Stef=
fan Karger</p><pre class=3D"blocks" style=3D"font-family: monospace,monospa=
ce; white-space: pre-wrap;">probe: Answer probe requests on the server (P_C=
ONTROL_V2)<br><br>Let a --mode server UDP listener answer a server probe wi=
thout creating<br>a session, so that probing costs the server no state at a=
ll=2E<br><br>tls_pre_decrypt_lite() now accepts P_CONTROL_V2 and reports it=
 as<br>VERDICT_VALID_CONTROL_V2, and tls_wrap_control_v2_standalone() wraps=
 a<br>bare TLV payload the way tls_reset_standalone() wraps a reset, minus<=
br>the reliability layer&#39;s fields, which P_CONTROL_V2 does not carry=2E=
<br>do_pre_decrypt_check() classifies what arrived with<br>probe_request_ch=
eck() and answers with a probe reply naming the request<br>it answers=2E<br=
><br>A reply is charged against the same budget as the reset replies, and<b=
r>only once one is going to be sent, so that a flood of probes is capped<br=
>exactly like a flood of resets=2E A stale request, one whose timestamp is<=
br>outside the window, is still answered, but out of a budget of its own,<b=
r>a twentieth of --connect-freq-initial per period and at least one: a<br>c=
lient with an unsynchronised clock can still probe, and a replayed<br>reque=
st gets no more than that=2E That budget&#39;s limiter is quiet, since<br>s=
aying in the log that a replayed probe hit it would be the flood<br>writing=
 the log=2E<br><br>The wire protocol leaves the width of that window to the=
 server and<br>only gives 10 seconds as an example=2E We take a minute, whi=
ch is<br>ordinary clock skew in the field; a client beyond it is not locked=
<br>out, its requests are answered from the stale budget=2E<br><br>The repl=
y carries as its own session id the same stateless cookie the<br>handshake =
itself hands out, so that the server keeps nothing per probe<br>and the rep=
ly can later stand in for its reset, which is what lets a<br>client carry o=
n into a handshake from it=2E That part comes later; for<br>now the client =
never sends a probe=2E<br><br>Until a later patch advertises a non-zero con=
nect_lifetime, this server<br>answers every probe with 0=2E For a probe_onl=
y request that is a correct<br>answer, meaning we hold no state for the cli=
ent, but a client probing<br>with probe_only unset has to read it as a refu=
sal and move on to the<br>next remote rather than fall back to a normal han=
dshake=2E Our own client<br>cannot hit this, as it does not probe yet, but =
it does mean this patch<br>should not reach a release without the connect_l=
ifetime one=2E<br><br>P_CONTROL_WKC_V2, a probe from a tls-crypt-v2 client =
that appends its<br>wrapped key, is not accepted yet and is rejected like a=
ny other opcode<br>that does not belong here=2E It needs the key unwrapped =
before the<br>message can be read, and that follows separately=2E<br><br>Ch=
ange-Id: I930d3789e0313aa0c3bc51ee5fd1d108343d59f0<br>Signed-off-by: Lev St=
ipakov &lt;lev@openvpn=2Enet&gt;<br>---<br>M src/openvpn/mudp=2Ec<br>M src/=
openvpn/multi=2Ec<br>M src/openvpn/multi=2Eh<br>M src/openvpn/probe=2Eh<br>=
M src/openvpn/reflect_filter=2Ec<br>M src/openvpn/reflect_filter=2Eh<br>M s=
rc/openvpn/ssl_pkt=2Ec<br>M src/openvpn/ssl_pkt=2Eh<br>M tests/unit_tests/o=
penvpn/test_pkt=2Ec<br>9 files changed, 259 insertions(+), 3 deletions(-)<b=
r><br></pre><pre class=3D"blocks" style=3D"font-family: monospace,monospace=
; white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openv=
pn refs/changes/44/1744/33</pre><pre style=3D"font-family: monospace,monosp=
ace; white-space: pre-wrap;"><span>diff --git a/src/openvpn/mudp=2Ec b/src/=
openvpn/mudp=2Ec</span><br><span>index 0e1e21d=2E=2E783daf0 100644</span><b=
r><span>--- a/src/openvpn/mudp=2Ec</span><br><span>+++ b/src/openvpn/mudp=
=2Ec</span><br><span>@@ -34,6 +34,7 @@</span><br><span> #include &quot;memd=
bg=2Eh&quot;</span><br><span> #include &quot;ssl_pkt=2Eh&quot;</span><br><s=
pan> #include &quot;sid_hash=2Eh&quot;</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+#include &quot;probe=2Eh&quot;</span><br><span> </span><=
br><span> #ifdef HAVE_SYS_INOTIFY_H</span><br><span> #include &lt;sys/inoti=
fy=2Eh&gt;</span><br><span>@@ -90,6 +91,34 @@</span><br><span>             =
              &quot;Reset packet from client, sending HMAC based reset chal=
lenge&quot;, sock);</span><br><span> }</span><br><span> </span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+/* Send a probe reply back to the peer=
 that sent us a probe request,</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+ * synchronously and without keeping any state, as the reset pat=
h does=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static =
void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+send_probe_repl=
y(struct multi_context *m, struct tls_pre_decrypt_state *state,</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+                 const struct t=
ls_auth_standalone *tas, const struct probe_reply *reply,</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+                 const struct session=
_id *own_sid, struct link_socket *sock)</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    struct gc_arena gc =3D gc_new();</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    /* the message is the reply TLV and nothing else */</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    struct buffer payload =3D alloc_buf=
_gc(CTRL_MSG_TLV_HEADER_LEN + PROBE_REPLY_LEN, &amp;gc);</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    if (!probe_reply_write(&amp;payloa=
d, reply))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+        gc_free(&amp;gc=
);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        return;</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    reset_packet_id_send(&amp;state-&gt;tls_wrap_tmp=
=2Eopt=2Epacket_id=2Esend);</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    state-&gt;tls_wrap_tmp=2Eopt=2Epacket_id=2Erec=2Einitialized =
=3D true;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    struct buffer buf =3D</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+        tls_wrap_contro=
l_v2_standalone(&amp;state-&gt;tls_wrap_tmp, tas, own_sid, &amp;payload);</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    send_standalone_r=
eply(m, &amp;buf, &quot;Server Probe&quot;, &quot;Probe request from client=
, sending probe reply&quot;,</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+                          sock);</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    gc_free(&amp;gc);</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><s=
pan> /**</span><br><span>  * Verdict if this packet should create a new ses=
sion=2E If a packet is invalid</span><br><span>  * or we send out an HMAC b=
ased challenge, we do not want to create a new</span><br><span>@@ -227,6 +2=
56,44 @@</span><br><span> </span><br><span>         return action;</span><b=
r><span>     }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    e=
lse if (verdict =3D=3D VERDICT_VALID_CONTROL_V2)</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+        /* read_control_auth() has taken off the opcode, the=
 session id and</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
     * any wrapping, so newbuf is positioned at the TLVs=2E */</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+        struct probe_request req=
 =3D { 0 };</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
enum probe_verdict probe =3D</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+            probe_request_check(&amp;state-&gt;newbuf, (uint64_t)n=
ow, PROBE_TIMESTAMP_WINDOW, &amp;req);</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+        if (probe =3D=3D PROBE_INVALID)</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+            return PRE_DECRYPT_NO_ACTION;</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+        /* Check the stale budget first=2E Refused st=
ale probes should not</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+         * deplete the main budget=2E */</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+        if (probe =3D=3D PROBE_STALE &amp;&amp; !ref=
lect_filter_rate_limit_check(m-&gt;stale_probe_limiter))</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+            return PRE_DECRYPT_NO_ACTION;</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+        /* Charged only now that a reply is going out, =
so that the probes we</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+         * answer are capped exactly like the resets we answer=2E */</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+        if (!reflect_fil=
ter_rate_limit_check(m-&gt;initial_rate_limiter))</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+            return PRE_DECRYPT_NO_ACTION;</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+        struct probe_reply reply =3D { =2Erequest_id =3D req=
=2Erequest_id };</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+        /* We answer w=
ith the handshake&#39;s own stateless cookie, so we keep</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+         * nothing per probe and the r=
eply can later stand in for our reset=2E */</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+        struct session_id sid =3D</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+            calculate_session_id_hmac=
(state-&gt;peer_session_id, from, hmac_key, handwindow, 0);</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+        send_probe_reply(m, state, tas, &amp;reply, &a=
mp;sid, sock);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+        /* a probe never=
 creates a session */</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+        return PRE_DECRYPT_NO_ACTION;</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    }</span><br><span> </span><br><span>     /* VERDICT=
_INVALID */</span><br><span>     return PRE_DECRYPT_NO_ACTION;</span><br><s=
pan>diff --git a/src/openvpn/multi=2Ec b/src/openvpn/multi=2Ec</span><br><s=
pan>index 8dbde76=2E=2Ee083f639 100644</span><br><span>--- a/src/openvpn/mu=
lti=2Ec</span><br><span>+++ b/src/openvpn/multi=2Ec</span><br><span>@@ -401=
,6 +401,11 @@</span><br><span>     m-&gt;new_connection_limiter =3D frequen=
cy_limit_init(t-&gt;options=2Ecf_max, t-&gt;options=2Ecf_per);</span><br><s=
pan>     m-&gt;initial_rate_limiter =3D</span><br><span>         initial_ra=
te_limit_init(t-&gt;options=2Ecf_initial_max, t-&gt;options=2Ecf_initial_pe=
r);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* Stale pro=
be requests get a budget of their own, a twentieth of the</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+     * initial packet rate, so they c=
annot crowd out handshakes=2E */</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    m-&gt;stale_probe_limiter =3D initial_rate_limit_init(max_=
int(1, t-&gt;options=2Ecf_initial_max / 20),</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+                                                  =
   t-&gt;options=2Ecf_initial_per);</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    m-&gt;stale_probe_limiter-&gt;quiet =3D true;</span><br=
><span> </span><br><span>     /*</span><br><span>      * Allocate broadcast=
/multicast buffer list</span><br><span>@@ -782,6 +787,7 @@</span><br><span>=
         ifconfig_pool_free(m-&gt;ifconfig_pool);</span><br><span>         =
frequency_limit_free(m-&gt;new_connection_limiter);</span><br><span>       =
  initial_rate_limit_free(m-&gt;initial_rate_limiter);</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+        initial_rate_limit_free(m-&gt;st=
ale_probe_limiter);</span><br><span>         multi_reap_free(m-&gt;reaper);=
</span><br><span>         mroute_helper_free(m-&gt;route_helper);</span><br=
><span>         multi_io_free(m-&gt;multi_io);</span><br><span>diff --git a=
/src/openvpn/multi=2Eh b/src/openvpn/multi=2Eh</span><br><span>index 3d2e93=
2=2E=2Eecc7158 100644</span><br><span>--- a/src/openvpn/multi=2Eh</span><br=
><span>+++ b/src/openvpn/multi=2Eh</span><br><span>@@ -194,6 +194,8 @@</spa=
n><br><span>     struct ifconfig_pool *ifconfig_pool;</span><br><span>     =
struct frequency_limit *new_connection_limiter;</span><br><span>     struct=
 initial_packet_rate_limit *initial_rate_limiter;</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    /** budget for answering probe requests w=
hose timestamp is stale */</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    struct initial_packet_rate_limit *stale_probe_limiter;</span><br=
><span>     struct mroute_helper *route_helper;</span><br><span>     struct=
 multi_reap *reaper;</span><br><span>     struct mroute_addr local;</span><=
br><span>diff --git a/src/openvpn/probe=2Eh b/src/openvpn/probe=2Eh</span><=
br><span>index f836416=2E=2E0918d4c 100644</span><br><span>--- a/src/openvp=
n/probe=2Eh</span><br><span>+++ b/src/openvpn/probe=2Eh</span><br><span>@@ =
-167,6 +167,13 @@</span><br><span>  */</span><br><span> bool probe_timestam=
p_in_window(uint64_t probe_ts, uint64_t now, uint64_t window_secs);</span><=
br><span> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* How fa=
r a probe request&#39;s timestamp may be from ours for the request to</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+ * count as current=2E Th=
e protocol leaves this to the server and gives 10</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+ * seconds only as an example; a minute of cl=
ock skew is common in the field,</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+ * and a client beyond it is not locked out, it is answered fr=
om the smaller</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * bu=
dget the server keeps for stale requests=2E */</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+#define PROBE_TIMESTAMP_WINDOW 60</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+</span><br><span> /** what probe_r=
equest_check() made of a received message */</span><br><span> enum probe_ve=
rdict</span><br><span> {</span><br><span>diff --git a/src/openvpn/reflect_f=
ilter=2Ec b/src/openvpn/reflect_filter=2Ec</span><br><span>index 953fff5=2E=
=2E8ba742d 100644</span><br><span>--- a/src/openvpn/reflect_filter=2Ec</spa=
n><br><span>+++ b/src/openvpn/reflect_filter=2Ec</span><br><span>@@ -44,7 +=
44,7 @@</span><br><span>     if (now &gt; irl-&gt;last_period_reset + irl-&=
gt;period_length)</span><br><span>     {</span><br><span>         int64_t d=
ropped =3D irl-&gt;curr_period_counter - irl-&gt;max_per_period;</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-        if (dropped &gt; 0)</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+        if (dropped &gt;=
 0 &amp;&amp; !irl-&gt;quiet)</span><br><span>         {</span><br><span>  =
           msg(D_TLS_DEBUG_LOW,</span><br><span>                 &quot;Drop=
ped %&quot; PRId64 &quot; initial handshake packets&quot;</span><br><span>@=
@ -60,7 +60,7 @@</span><br><span> </span><br><span>     bool over_limit =3D=
 irl-&gt;curr_period_counter &gt; irl-&gt;max_per_period;</span><br><span> =
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    if (over_limit &a=
mp;&amp; !irl-&gt;warning_displayed)</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    if (over_limit &amp;&amp; !irl-&gt;warning_displayed &=
amp;&amp; !irl-&gt;quiet)</span><br><span>     {</span><br><span>         m=
sg(M_WARN,</span><br><span>             &quot;Note: --connect-freq-initial =
%&quot; PRId64 &quot; %d rate limit &quot;</span><br><span>@@ -96,6 +96,7 @=
@</span><br><span>     irl-&gt;curr_period_counter =3D 0;</span><br><span> =
    irl-&gt;last_period_reset =3D 0;</span><br><span>     irl-&gt;warning_d=
isplayed =3D false;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    irl-&gt;quiet =3D false;</span><br><span> </span><br><span>     return =
irl;</span><br><span> }</span><br><span>diff --git a/src/openvpn/reflect_fi=
lter=2Eh b/src/openvpn/reflect_filter=2Eh</span><br><span>index 84915e8c6=
=2E=2Efce36b5 100644</span><br><span>--- a/src/openvpn/reflect_filter=2Eh</=
span><br><span>+++ b/src/openvpn/reflect_filter=2Eh</span><br><span>@@ -44,=
6 +44,11 @@</span><br><span>     /* we want to warn once per period that pa=
ckets are being started to</span><br><span>      * be dropped */</span><br>=
<span>     bool warning_displayed;</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
/* drop silently: no warning and no per-period summary in the log=2E For a<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+     * limiter that =
caps something an attacker can trigger at will, where the</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+     * log messages would only turn t=
he flood into a second flood */</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    bool quiet;</span><br><span> };</span><br><span> </span><br=
><span> </span><br><span>diff --git a/src/openvpn/ssl_pkt=2Ec b/src/openvpn=
/ssl_pkt=2Ec</span><br><span>index b0377f3=2E=2E80e365e 100644</span><br><s=
pan>--- a/src/openvpn/ssl_pkt=2Ec</span><br><span>+++ b/src/openvpn/ssl_pkt=
=2Ec</span><br><span>@@ -322,7 +322,8 @@</span><br><span> </span><br><span>=
     /* Allow only the reset packet or the first packet of the actual hands=
hake=2E */</span><br><span>     if (op !=3D P_CONTROL_HARD_RESET_CLIENT_V2 =
&amp;&amp; op !=3D P_CONTROL_HARD_RESET_CLIENT_V3</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-        &amp;&amp; op !=3D P_CONTROL_V1 &amp;&a=
mp; op !=3D P_CONTROL_WKC_V1 &amp;&amp; op !=3D P_ACK_V1)</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+        &amp;&amp; op !=3D P_CONTROL_=
V1 &amp;&amp; op !=3D P_CONTROL_WKC_V1 &amp;&amp; op !=3D P_ACK_V1</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+        &amp;&amp; op !=3D P=
_CONTROL_V2)</span><br><span>     {</span><br><span>         /*</span><br><=
span>          * This can occur due to bogus data or DoS packets=2E</span><=
br><span>@@ -397,6 +398,10 @@</span><br><span>     {</span><br><span>      =
   return VERDICT_VALID_WKC_V1;</span><br><span>     }</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    else if (op =3D=3D P_CONTROL_V2)</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+        return VERDICT_VALID_CONTROL_=
V2;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br>=
<span>     else</span><br><span>     {</span><br><span>         return VERD=
ICT_VALID_RESET_V2;</span><br><span>@@ -450,6 +455,29 @@</span><br><span>  =
   return buf;</span><br><span> }</span><br><span> </span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+struct buffer</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+tls_wrap_control_v2_standalone(struct tls_wrap_=
ctx *ctx, const struct tls_auth_standalone *tas,</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+                               const struct se=
ssion_id *own_sid, const struct buffer *payload)</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    /* Copy buffer here to point at the same data but allow tls_=
wrap_control</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     * =
to potentially change buf to point to another buffer without</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+     * modifying the buffer in tas=
 */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct buffe=
r buf =3D tas-&gt;workbuf;</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    ASSERT(buf_init(&amp;buf, tas-&gt;frame=2Ebuf=2Eheadroom));</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    /* A P_CONTROL_V2 message is the sess=
ion id and then the TLVs: no ACK</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+     * array and no message id, so the payload goes in as it i=
s=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    ASSERT(b=
uf_copy(&amp;buf, payload));</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    uint8_=
t header =3D (uint8_t)(P_CONTROL_V2 &lt;&lt; P_OPCODE_SHIFT);</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    /* Add tls-auth/tls-crypt wrapping, this might r=
eplace buf with</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
 * ctx-&gt;work */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   tls_wrap_control(ctx, header, &amp;buf, own_sid);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    return buf;</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span>=
<br><span> struct session_id</span><br><span> calculate_session_id_hmac(str=
uct session_id client_sid, const struct openvpn_sockaddr *from,</span><br><=
span>                           const uint8_t *key, int handwindow, int off=
set)</span><br><span>diff --git a/src/openvpn/ssl_pkt=2Eh b/src/openvpn/ssl=
_pkt=2Eh</span><br><span>index 3b45492=2E=2Ed5973691 100644</span><br><span=
>--- a/src/openvpn/ssl_pkt=2Eh</span><br><span>+++ b/src/openvpn/ssl_pkt=2E=
h</span><br><span>@@ -133,6 +133,9 @@</span><br><span>     VERDICT_VALID_AC=
K_V1,</span><br><span>     /** The packet is a valid control packet with ap=
pended wrapped client key */</span><br><span>     VERDICT_VALID_WKC_V1,</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    /** This packet is =
a valid P_CONTROL_V2 message; what it carries is for</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+     * the caller to work out from its TL=
Vs=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    VERDICT=
_VALID_CONTROL_V2,</span><br><span>     /** the packet failed on of the var=
ious checks */</span><br><span>     VERDICT_INVALID</span><br><span> };</sp=
an><br><span>@@ -256,6 +259,26 @@</span><br><span> </span><br><span> </span=
><br><span> /**</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * W=
rap an already-built TLV payload into a standalone P_CONTROL_V2 packet, to<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * be sent without a=
 session: it prepends the opcode and own_sid and applies</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+ * the same tls-auth/tls-crypt wrappin=
g as any other control channel packet,</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+ * but writes none of the reliability layer&#39;s fields=
, which P_CONTROL_V2 does</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+ * not have=2E It is to a P_CONTROL_V2 message what tls_reset_standal=
one() is to</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * a res=
et; the probe reply is its first caller=2E</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+ *</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+ * @param ctx       tls wrapping context, from the pre-decrypt state<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * @param tas       =
standalone auth context, providing the work buffer</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+ * @param own_sid   the session id to send a=
s ours</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * @param pay=
load   the TLVs to wrap</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+ * @return          the wrapped packet, ready to send</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+ */</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+struct buffer tls_wrap_control_v2_standalone(struct t=
ls_wrap_ctx *ctx,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
                                           const struct tls_auth_standalone=
 *tas,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+             =
                                const struct session_id *own_sid,</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+                             =
                const struct buffer *payload);</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/**</span><=
br><span>  * Extracts a control channel message from buf and adjusts the si=
ze of</span><br><span>  * buf after the message has been extracted</span><b=
r><span>  * @param buf   The buffer the message should be extracted from</s=
pan><br><span>diff --git a/tests/unit_tests/openvpn/test_pkt=2Ec b/tests/un=
it_tests/openvpn/test_pkt=2Ec</span><br><span>index 8aa3e1f=2E=2E8496993 10=
0644</span><br><span>--- a/tests/unit_tests/openvpn/test_pkt=2Ec</span><br>=
<span>+++ b/tests/unit_tests/openvpn/test_pkt=2Ec</span><br><span>@@ -38,6 =
+38,7 @@</span><br><span> #include &quot;options=2Eh&quot;</span><br><span>=
 #include &quot;ssl_backend=2Eh&quot;</span><br><span> #include &quot;contr=
ol_msg=2Eh&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#in=
clude &quot;probe=2Eh&quot;</span><br><span> #include &quot;ssl_pkt=2Eh&quo=
t;</span><br><span> #include &quot;tls_crypt=2Eh&quot;</span><br><span> </s=
pan><br><span>@@ -784,6 +785,119 @@</span><br><span>     free_tas(&amp;tas)=
;</span><br><span> }</span><br><span> </span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+/* Wrap a probe request as a standalone P_CONTROL_V2 wit=
h the client side of a</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+ * tls-auth/tls-crypt pair (or with neither), run it through the server&=
#39;s</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * stateless f=
irst-packet path, and check the verdict, the recovered session id</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+ * and the payload=2E This is=
 the chain mudp=2Ec walks for a probe=2E */</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+static void</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+control_v2_standalone_roundtrip(struct tls_auth_standalone =
*tas_client,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
                         struct tls_auth_standalone *tas_server)</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    struct link_socket_actual from =3D { 0 };</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct tls_pre_dec=
rypt_state state =3D { 0 };</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    struct session_id sid =3D { { 0x0b, 1, 2, 3, 4, 5, 6, 0x0b } };=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    const struct probe_request req =3D=
 {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =2Ereques=
t_id =3D 0xdeadbeefcafef00dULL,</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+        =2Etimestamp =3D 0x22446688,</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+        =2Eflags =3D PROBE_REQUEST_FLAG_PROBE_=
ONLY,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    };</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    struct buffer payload =
=3D alloc_buf(64);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   assert_true(probe_request_write(&amp;payload, &amp;req));</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    /* Client side: opcode, session id and the wrappi=
ng around the bare TLVs,</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+     * with none of the reliability layer&#39;s fields=2E */</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    struct buffer buf =3D</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+        tls_wrap_contro=
l_v2_standalone(&amp;tas_client-&gt;tls_wrap, tas_client, &amp;sid, &amp;pa=
yload);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_i=
nt_equal((BPTR(&amp;buf))[0] &gt;&gt; P_OPCODE_SHIFT, P_CONTROL_V2);</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    /* Server side: the stateless path must t=
ake the opcode, verify the</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+     * wrapping and leave exactly the TLVs in newbuf, which is what =
the probe</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     * par=
ser is then handed=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    enum first_packet_verdict verdict =3D tls_pre_decrypt_lite(tas_ser=
ver, &amp;state, &amp;from, &amp;buf);</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    assert_int_equal(verdict, VERDICT_VALID_CONTROL_V2);=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_memory_e=
qual(state=2Epeer_session_id=2Eid, sid=2Eid, SID_SIZE);</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(BLEN(&amp;state=2E=
newbuf), BLEN(&amp;payload));</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    assert_memory_equal(BPTR(&amp;state=2Enewbuf), BPTR(&amp;payl=
oad), BLENZ(&amp;payload));</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct =
probe_request got =3D { 0 };</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    assert_int_equal(probe_request_check(&amp;state=2Enewbuf, req=
=2Etimestamp, 30, &amp;got), PROBE_OK);</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    assert_true(got=2Erequest_id =3D=3D req=2Erequest_i=
d);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    free_tls_pre=
_decrypt_state(&amp;state);</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* Flip=
ping any single byte must fail authentication: the flip runs over</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+     * the opcode, session id=
, packet id, HMAC or tag and payload alike=2E Not</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+     * for TLS_WRAP_NONE, where an altered pa=
yload is legitimately accepted=2E */</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    if (tas_server-&gt;tls_wrap=2Emode !=3D TLS_WRAP_NONE)=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+        struct buffer copy =3D al=
loc_buf(BLENZ(&amp;buf));</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+        for (int i =3D 0; i &lt; BLEN(&amp;buf); i++)</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+            buf_reset_len(&amp;copy);</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+            buf_write(&amp;=
copy, BPTR(&amp;buf), BLENZ(&amp;buf));</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+            (BPTR(&amp;copy))[i] ^=3D 0xff;</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+            struct tls_pre_decr=
ypt_state tstate =3D { 0 };</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+            verdict =3D tls_pre_decrypt_lite(tas_server, &amp;tstat=
e, &amp;from, &amp;copy);</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+            assert_int_equal(verdict, VERDICT_INVALID);</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+            free_tls_pre_decrypt_=
state(&amp;tstate);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
        }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        fr=
ee_buf(&amp;copy);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    free_buf(&amp;payload);</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+static void</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+test_control_v2_standalone_plain(void **ut_state)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    struct tls_auth_standalone tas =3D { 0 };</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    struct frame frame =3D { =2Eb=
uf =3D { =2Eheadroom =3D 200, =2Epayload_size =3D 1400 }, 0 };</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    tas=2Eframe =3D frame;</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    tas=2Etls_wrap=2Emode=
 =3D TLS_WRAP_NONE;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    tas=2Eworkbuf =3D alloc_buf(1600);</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    control_v2_standalone_roundtrip(&amp;tas, &amp;tas);</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    free_tas(&amp;tas);</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static void</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+test_control_v2_standal=
one_tls_auth(void **ut_state)</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    stru=
ct tls_auth_standalone tas_server =3D init_tas_auth(KEY_DIRECTION_NORMAL);<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct tls_auth_=
standalone tas_client =3D init_tas_auth(KEY_DIRECTION_INVERSE);</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    packet_id_init(&amp;tas_cli=
ent=2Etls_wrap=2Eopt=2Epacket_id, 5, 5, &quot;UNITTEST&quot;, 0);</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    /* the server only consum=
es the tls-auth packet id with packet-id state,</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+     * which tls_auth_standalone_init() sets up=
 for the real one */</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    packet_id_init(&amp;tas_server=2Etls_wrap=2Eopt=2Epacket_id, 5, 5, &qu=
ot;UNITTEST&quot;, 0);</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    now =3D 0x22=
446688;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    control_=
v2_standalone_roundtrip(&amp;tas_client, &amp;tas_server);</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    packet_id_free(&amp;tas_client=2Etls_wrap=2Eopt=2Ep=
acket_id);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    packe=
t_id_free(&amp;tas_server=2Etls_wrap=2Eopt=2Epacket_id);</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    free_tas(&amp;tas_client);</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    free_tas(&amp;tas_serve=
r);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+static void</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+test_control_v2_standalone_tls_crypt(void **ut_state)</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    struct frame frame =3D { =2Ebuf =3D { =2E=
headroom =3D 200, =2Epayload_size =3D 1400 }, 0 };</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    struct tls_auth_standalone tas_server =
=3D init_tas_crypt(true);</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    struct tls_auth_standalone tas_client =3D init_tas_crypt(false);<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    tas_server=2Efra=
me =3D frame;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    ta=
s_client=2Eframe =3D frame;</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    packet_id_init(&amp;tas_client=2Etls_wrap=2Eopt=2Epacket_id, 5,=
 5, &quot;UNITTEST&quot;, 0);</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    now =
=3D 0x22446688;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
control_v2_standalone_roundtrip(&amp;tas_client, &amp;tas_server);</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    packet_id_free(&amp;tas_client=2Etls_wrap=
=2Eopt=2Epacket_id);</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    free_tas(&amp;tas_client);</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    free_tas(&amp;tas_server);</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+</span><br><span> static void</span><br><span> test_extract_control_me=
ssage(void **ut_state)</span><br><span> {</span><br><span>@@ -836,6 +950,9 =
@@</span><br><span>         cmocka_unit_test(test_generate_reset_packet_res=
end_wkc),</span><br><span>         cmocka_unit_test(test_generate_reset_pac=
ket_tls_auth),</span><br><span>         cmocka_unit_test(test_wkc_not_appen=
ded_without_key),</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
      cmocka_unit_test(test_control_v2_standalone_plain),</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+        cmocka_unit_test(test_control=
_v2_standalone_tls_auth),</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+        cmocka_unit_test(test_control_v2_standalone_tls_crypt),</span=
><br><span>         cmocka_unit_test(test_extract_control_message),</span><=
br><span>         cmocka_unit_test(test_tlv_write_u16_wire_format),</span><=
br><span>         cmocka_unit_test(test_tlv_header_roundtrip),</span><br></=
pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+=
/1744?usp=3Demail">change 1744</a>=2E To unsubscribe, or for help writing m=
ail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=
=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg=
/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=
=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/1744?usp=3Demail"/><meta itemprop=3D"name" content=3D"Vi=
ew Change"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: =
newpatchset </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </d=
iv>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D=
"display:none"> Gerrit-Change-Id: I930d3789e0313aa0c3bc51ee5fd1d108343d59f0=
 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 1744 </div>
<div=
 style=3D"display:none"> Gerrit-PatchSet: 33 </div>
<div style=3D"display:n=
one"> Gerrit-Owner: Lev Stipakov &lt;lstipakov@gmail=2Ecom&gt; </div>
<div =
style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2=
549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Ralf Lic=
i &lt;ralf@mandelbit=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-R=
eviewer: Steffan Karger &lt;steffan@karger=2Eme&gt; </div>
<div style=3D"di=
splay:none"> Gerrit-CC: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; <=
/div>
<div style=3D"display:none"> Gerrit-CC: R=C4=83zvan Cojocaru &lt;razv=
anc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvp=
n-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=
=3D"display:none"> Gerrit-Attention: Ralf Lici &lt;ralf@mandelbit=2Ecom&gt;=
 </div>
<div style=3D"display:none"> Gerrit-Attention: Lev Stipakov &lt;lst=
ipakov@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Attention=
: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"d=
isplay:none"> Gerrit-Attention: Steffan Karger &lt;steffan@karger=2Eme&gt; =
</div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne=
-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Atten=
tion: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>

</body></ht=
ml>
--OSixYZU6x7s=--


--===============6397947172224566614==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============6397947172224566614==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============6397947172224566614==--

