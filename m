Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 490D5606A31F
	for <openvpn-devel@archiver.kernel.org>; Mon, 28 Dec 2026 15:56:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=B/3DFXJo;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=juvk+uXi;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=izXA6+cf;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=QU+/mkRb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=7ok0f1sYWbuL/QhWMI2EMmXyI6mkN1+JIURseJOsbks=; b=B/3DFXJoXfvbjs4U1ScEKNCyRq
	mXMgq0yEy4wnqAtgzJbbCXPDBl6r/okZ+GYRO+WRkPEYNpsMshjVC10QjfMMq2hDgFwwSyzN2BOcS
	bWm9aNK1ALgNQXCviOnGQDDCA7bMrezoILyuVyyMhaiN+ahIA9INEHaKaJY3/b9kWJNs=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xiD50-000000001e6-2OH7;
	Mon, 28 Dec 2026 15:56:10 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xiD4y-000000001dz-1wLo
 for openvpn-devel@lists.sourceforge.net;
 Mon, 28 Dec 2026 15:56:08 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=cvdAWfWvkI6xKWz43AOtS7+ESMpaLjyX/XV6JOB1B8s=; b=juvk+uXi5Lhu9JgB91GiypSWsl
 02i9aVwepGv/oafotXcLOMWjgwQFJqrcbUQj/KUvZFbEQqegEoaso0F6w2p28SOlikQi4sQZub95W
 vzPro2t+796oMQwxogwc5tviMTdUqwp8zvmHGLMZc3tO1Q2l8cGtAvJbibnBHEhS8SiI=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=cvdAWfWvkI6xKWz43AOtS7+ESMpaLjyX/XV6JOB1B8s=; b=izXA6+cfxC7v4bQX5ggDtZv9/3
 wWJmiPcdrOkolzrO7edsYU+0ydPfW9ACfrH+Ak0nizZboeDxGF0oMmBmJ3KK5NSPOAHJv8skk8cGT
 Ul87LGoEN0eyXAzwTYLYviAk3S+hyl9wv9AZxroIgQDRaSZl6h6jzL6xRB2gQB1PaY9c=;
Received: from mail-wm1-f53.google.com ([209.85.128.53])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xiD4w-000000005DD-3NaY for openvpn-devel@lists.sourceforge.net;
 Mon, 28 Dec 2026 15:56:08 +0000
Received: by mail-wm1-f53.google.com with SMTP id
 5b1f17b1804b1-4bd92ae9808so39978855e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 28 Dec 2026 07:56:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798473360; x=1799078160; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=cvdAWfWvkI6xKWz43AOtS7+ESMpaLjyX/XV6JOB1B8s=;
 b=QU+/mkRbaHLa2B1S11ik++esJUQnmWMmm2L0J7xHUX+3U5zA++jhiArrPcgMIHsOAw
 cnjFewhrQIyne9c4SjeaMCYGPDHc/Im3as7pUnIiDLhdTuMttpkNF89pDmOYqyfZWH3Z
 Mp981eOkK3SpyU15wPah3FTG6Urcsm/PeF2MCuh++s4aS5rL+YVur3UlffRgSN0HM3Bv
 8N3vLETdQ7Tk/wixrh4Wnq+FTI4IzlqCHPCNrHziWznnaqvmxyVPWQyf+yE/+FyPQk2i
 E/+Q9BRqn1n2ikPHmfbm7L3jeozkoYVznOQ/uWqGwadHQfB1P4Cg0G0sAS+QeHCCLq5O
 gY5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798473360; x=1799078160;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=cvdAWfWvkI6xKWz43AOtS7+ESMpaLjyX/XV6JOB1B8s=;
 b=rsVfaeIU3eh1C7w7H8H+erplE6B4+XJyB+2Eke8tqh6dK1ZguHispm1HhgLtAs3DVW
 bQKojJWhV95g7enEP+6UKrKi+J/bXlwysQ96OqA5Nj2DAg52r9w4lMvbn9qet2XjHFZK
 fbh39k9mtBioKMiu/wTu89x+QMqy0eOR8lgdOXYSXxFsptD9rlzoqhQPJsQGg7GWWCKI
 U7U7vMNCtMq0X/TY1tI3mWabzCnYvhs+X/5xAuQH7kDhsK6rMwCKCmgaNA2Qy0Tr9YPw
 I/LUQ3zMXYvbfbJgGkD4rHr1ISGL4vuMWYsNN0eDBuLKhpZ1Co+H25PhmX3qjSu8f9An
 rlng==
X-Gm-Message-State: AB4q+uFAyGSB1q5bjnepXft7g4L8GfHN59WzzZbNYOOdS3/8LELvUgWX
 awbiZr4BjCL9BOOZfiOjkWyL/5UTEmrioW9QpJPbAVhN70EHMXODpd967baITTMtfFqw6JR9FGV
 icVcUvqXDpdKSqAwS0517Su2oZg5tCMdeBWQ7vY1iD47pmb+IStZDdrWbeQ2UCRTyPJraUUu46i
 2ajZpzag==
X-Gm-Gg: AZFdTZdbJ7BAM0LWImdbfD7v0EwVhM9Dr93mCH3myjUMmoWp3zqy8bzmDhML+YC1HLw
 qncP9tJMJam1clme/4k74ESTZHXkHfwxwaPbLix6pgdSs6WP7YQAsI5Gdz2uehzQsYVl3WxujFT
 jwo1q3c03/StmcHiI8Y/3I9JRAXmpaQFGCuPEJoukrUycfNP77tSQeBLpipgtMxBcUuaDfkOvE+
 v7Oi+p5dYPRqpKmW01nANtmma7rXqMK/ht/sGSJZAw74T3rHfkZmiCysfKyoiU0Q4nkmsATYAIh
 H7XxScT7BYzyJgeqQrt0Rr9rNYqoNB4KDwTJqOxrpXUPNoi2lAFOGs+P81hjzJkoYF0bXfFuSfQ
 3FnjkBH0Gj/plHC5vw6rsxQbRDT4C9uV1brrkAE8yg893K2e/ComJ1hvItTd99LZPrFZhrZ0SEC
 Mn7qboD3M1+fkOD6ggA8/ost0vxvPZVNHkRIKzEi6VCODlaRkG9Z7VuxZL8T+My21eYBHTqE3b3
 d0BKqCbqnDyt2ROf+cskO41CLh2sokeb9MN+Fm8XJLW+xR3xXWe0a0R+MEL2JzW7Zze3eAKANUF
 LotHKX+HIcKvjUHYEa94HZ5cib6x2sH60nyJeh3eRzcmYSMbgAav7XZzS0EMtxcu9ctnNHQsQGM
 o2vydp7RdgODBuBXzIExlQzPDqG2s2sBP3e42kg26kdlJClL0z/LS6AEte+P2oPFOgct8ekq0rr
 B2XXnNTX81CuFcgBxTfznYUpHUauaBXfSsFi3yEg9m
X-Received: by 2002:a05:600d:82c4:b0:4bd:b66a:f585 with SMTP id
 5b1f17b1804b1-4bdcf8cc7famr341763835e9.18.1798473359930; 
 Mon, 28 Dec 2026 07:55:59 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bda4aee05fsm503262895e9.4.2026.12.28.07.55.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Dec 2026 07:55:59 -0800 (PST)
X-Google-Original-From: "Hansaem Wi (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 28 Dec 2026 15:55:59 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I600b7708ef5751813e7f33872505ae308ccf4a0a
X-Gerrit-Change-Number: 2498
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2498?usp=email>
X-Gerrit-Commit: 78579080897c685df46beda44f735d96bae12413
References: <gerrit.1798473357000.I600b7708ef5751813e7f33872505ae308ccf4a0a@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4NDczMzU3MDAwLkk2MDBiNzcwOGVmNTc1MTgxM2U3ZjMzODcyNTA1YWUzMDhjY2Y0YTBhQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <4adf2efb29de3a6ae9a177d2d5d9c77d42565ad1-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xiD4w-000000005DD-3NaY
Subject: [Openvpn-devel] [M] Change in openvpn[master]: test_packet_id:
 cover the rejection paths the suite never reached
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Hansaem Wi \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: hansaemw@gmail.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Hansaem Wi \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============7263108377677588885=="
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,
	SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7263108377677588885==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="K46ikTBC4GM="; charset=UTF-8

--K46ikTBC4GM=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2498?usp=3Demail

to review the following change=2E
=


Change subject: test_packet_id: cover the rejection paths the suite never=
 reached
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

test=
_packet_id: cover the rejection paths the suite never reached

Branch cover=
age of the unit test suite shows that all nine rejections in
packet_id=2Ec,=
 and two of the truncation checks in reliable_ack_parse(),
have never once =
returned their error, even though this driver evaluates
them thousands of t=
imes: the conditions are reached, only never
satisfied=2E A line coverage r=
eport hides this, because for a rejection
written as "if (bad) { return fal=
se; }" the count on the condition is
how often it was evaluated, not how of=
ten it rejected=2E

Add tests for input a peer can actually send: a packet =
id truncated in
either form, a truncated epoch packet id, a packet id of ze=
ro in both
replay modes, a sequential-mode timestamp that walks backwards, =
an ack
array the packet does not carry, and buffers too small for
packet_id=
_write() to fill=2E

No library code is changed=2E Deleting each of those e=
leven rejections one
at a time - or, for the two where the next check rejec=
ts the same input,
turning the rejection into an acceptance - makes exactly=
 one of the new
tests fail, so the tests do pin the checks down=2E packet_i=
d=2Ec line
coverage goes from 53=2E05% to 58=2E36% and its branch coverage =
from 51=2E85%
to 59=2E26%, and the driver keeps passing (24 tests before, 3=
0 now) with
no new compiler or clang-format diagnostics=2E

Change-Id: I600=
b7708ef5751813e7f33872505ae308ccf4a0a
Signed-off-by: Hansaem Wi <hansaemw@g=
mail=2Ecom>
Assisted-by: Claude Code:claude-opus-5
---
M tests/unit_tests/o=
penvpn/test_packet_id=2Ec
1 file changed, 169 insertions(+), 0 deletions(-)=




  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/98/2=
498/1

diff --git a/tests/unit_tests/openvpn/test_packet_id=2Ec b/tests/uni=
t_tests/openvpn/test_packet_id=2Ec
index 245c357=2E=2Eb85042d 100644
--- a/=
tests/unit_tests/openvpn/test_packet_id=2Ec
+++ b/tests/unit_tests/openvpn/=
test_packet_id=2Ec
@@ -984,6 +984,167 @@
 }
 #endif /* ifndef _MSC_VER */
 =

+/* The checks exercised below all reject input a peer can send: a truncat=
ed
+ * packet id, a packet id of zero, or a timestamp that walks backwards=
=2E Each
+ * of them ran thousands of times in this driver without ever ret=
urning its
+ * error, so nothing had pinned down what they reject=2E */
+
+=
/* packet_id_read() rejects a buffer that is too short for the id it promis=
es */
+static void
+test_packet_id_read_truncated(void **state)
+{
+    str=
uct gc_arena gc =3D gc_new();
+    struct packet_id_net pin =3D { =2Eid =3D=
 42, =2Etime =3D 42 };
+
+    /* the short form needs the full 32 bit packe=
t id */
+    struct buffer buf =3D alloc_buf_gc(16, &gc);
+    assert_true(=
buf_write(&buf, "\x00\x00\x01", 3));
+    assert_false(packet_id_read(&pin,=
 &buf, false));
+    assert_int_equal(pin=2Eid, 0);
+    assert_int_equal(p=
in=2Etime, 0);
+
+    /* the long form needs the timestamp on top of the id=
 */
+    struct buffer buf_long =3D alloc_buf_gc(16, &gc);
+    assert_true=
(buf_write(&buf_long, "\x00\x00\x00\x01\x00\x00", 6));
+    assert_false(pa=
cket_id_read(&pin, &buf_long, true));
+    assert_int_equal(pin=2Etime, 0);=

+
+    /* the same bytes are accepted as a short form packet id */
+    st=
ruct buffer buf_short_ok =3D alloc_buf_gc(16, &gc);
+    assert_true(buf_wr=
ite(&buf_short_ok, "\x00\x00\x00\x01", 4));
+    assert_true(packet_id_read=
(&pin, &buf_short_ok, false));
+    assert_int_equal(pin=2Eid, 1);
+
+    g=
c_free(&gc);
+}
+
+/* packet_id_read_epoch() reports a truncated epoch pack=
et id as epoch 0,
+ * which is the value its only caller treats as an error=
 (crypto=2Ec) */
+static void
+test_packet_id_read_epoch_truncated(void **s=
tate)
+{
+    struct gc_arena gc =3D gc_new();
+    struct packet_id_net pi=
n =3D { =2Eid =3D 42, =2Etime =3D 42 };
+
+    struct buffer buf =3D alloc_=
buf_gc(16, &gc);
+    assert_true(buf_write(&buf, "\x00\x23\x00\x00\x00\x00=
\x01", 7));
+    assert_int_equal(packet_id_read_epoch(&pin, &buf), 0);
+
+=
    /* one more byte and the same epoch is read back */
+    struct buffer =
buf_ok =3D alloc_buf_gc(16, &gc);
+    assert_true(buf_write(&buf_ok, "\x00=
\x23\x00\x00\x00\x00\x00\x01", 8));
+    assert_int_equal(packet_id_read_ep=
och(&pin, &buf_ok), 0x23);
+    assert_int_equal(pin=2Eid, 1);
+
+    gc_fr=
ee(&gc);
+}
+
+/* packet_id_write() fails instead of writing past the end o=
f the buffer */
+static void
+test_packet_id_write_no_room(void **state)
+{=

+    struct test_packet_id_write_data *data =3D *state;
+
+    now =3D 501=
0;
+
+    /* appending the short form: one byte less than the id needs */
+=
    struct buffer no_id =3D alloc_buf_gc(sizeof(packet_id_type) - 1, &data-=
>gc);
+    assert_false(packet_id_write(&data->pis, &no_id, false, false));=

+
+    /* appending the long form: room for the id, none for the timestamp=
 */
+    struct buffer id_only =3D alloc_buf_gc(sizeof(packet_id_type), &da=
ta->gc);
+    assert_false(packet_id_write(&data->pis, &id_only, true, fals=
e));
+    assert_int_equal(id_only=2Elen, sizeof(packet_id_type));
+
+    /=
* prepending the long form: no headroom at all */
+    struct buffer no_hea=
droom =3D alloc_buf_gc(16, &data->gc);
+    assert_false(packet_id_write(&d=
ata->pis, &no_headroom, true, true));
+
+    /* prepending the long form: h=
eadroom for the timestamp, none for the id */
+    struct buffer time_headr=
oom =3D alloc_buf_gc(16, &data->gc);
+    time_headroom=2Eoffset =3D sizeof=
(net_time_t);
+    assert_false(packet_id_write(&data->pis, &time_headroom,=
 true, true));
+    assert_int_equal(time_headroom=2Eoffset, 0);
+}
+
+/* A=
 packet id of zero is never valid, in either replay mode */
+static void
+t=
est_packet_id_test_rejects_zero_id(void **state)
+{
+    struct packet_id_n=
et pin =3D { =2Eid =3D 0, =2Etime =3D 5010 };
+
+    struct packet_id backt=
rack;
+    packet_id_init(&backtrack, 8, 10, "backtrack", 0);
+    assert_f=
alse(packet_id_test(&backtrack=2Erec, &pin));
+    packet_id_free(&backtrac=
k);
+
+    struct packet_id sequential;
+    packet_id_init(&sequential, 0,=
 0, "sequential", 0);
+    assert_false(packet_id_test(&sequential=2Erec, &=
pin));
+    packet_id_free(&sequential);
+}
+
+/* Without backtracking (the=
 TCP mode) the series restarts at 1 whenever the
+ * timestamp moves forwar=
d, and a timestamp that moves back is rejected */
+static void
+test_packet=
_id_test_sequential_time(void **state)
+{
+    struct packet_id pid;
+    p=
acket_id_init(&pid, 0, 0, "sequential", 0);
+
+    struct packet_id_net see=
n =3D { =2Eid =3D 5, =2Etime =3D 5010 };
+    packet_id_add(&pid=2Erec, &se=
en);
+
+    /* the next id in the same second is accepted, a gap is not */
=
+    struct packet_id_net next =3D { =2Eid =3D 6, =2Etime =3D 5010 };
+    =
assert_true(packet_id_test(&pid=2Erec, &next));
+    struct packet_id_net g=
ap =3D { =2Eid =3D 7, =2Etime =3D 5010 };
+    assert_false(packet_id_test(=
&pid=2Erec, &gap));
+
+    /* a timestamp that walks backwards is rejected =
whatever the id */
+    struct packet_id_net older =3D { =2Eid =3D 6, =2Eti=
me =3D 5009 };
+    assert_false(packet_id_test(&pid=2Erec, &older));
+    =
struct packet_id_net older_high =3D { =2Eid =3D 4711, =2Etime =3D 1 };
+   =
 assert_false(packet_id_test(&pid=2Erec, &older_high));
+
+    /* when the =
timestamp moves forward only id 1 starts the new series */
+    struct pack=
et_id_net restart =3D { =2Eid =3D 1, =2Etime =3D 5011 };
+    assert_true(p=
acket_id_test(&pid=2Erec, &restart));
+    struct packet_id_net no_restart =
=3D { =2Eid =3D 2, =2Etime =3D 5011 };
+    assert_false(packet_id_test(&pi=
d=2Erec, &no_restart));
+
+    packet_id_free(&pid);
+}
+
+/* reliable_ack_=
parse() rejects an ack array that the packet does not carry */
+static void=

+test_reliable_ack_parse_truncated(void **state)
+{
+    struct gc_arena g=
c =3D gc_new();
+    struct reliable_ack ack =3D { 0 };
+    struct session=
_id sid =3D { 0 };
+
+    /* an empty packet does not even carry the ack co=
unt */
+    struct buffer empty =3D alloc_buf_gc(16, &gc);
+    assert_fals=
e(reliable_ack_parse(&empty, &ack, &sid));
+    assert_int_equal(ack=2Elen,=
 0);
+
+    /* the count announces one ack, but its packet id is cut short =
*/
+    struct buffer truncated =3D alloc_buf_gc(16, &gc);
+    assert_true=
(buf_write_u8(&truncated, 1));
+    assert_true(buf_write(&truncated, "\x00=
\x00\x01", 3));
+    assert_false(reliable_ack_parse(&truncated, &ack, &sid=
));
+    assert_int_equal(ack=2Elen, 0);
+
+    /* the count announces more=
 acks than the packet holds */
+    struct buffer short_count =3D alloc_buf=
_gc(32, &gc);
+    assert_true(buf_write_u8(&short_count, 3));
+    assert_=
true(buf_write(&short_count, "\x00\x00\x00\x01\x00\x00\x00\x02", 8));
+    =
assert_false(reliable_ack_parse(&short_count, &ack, &sid));
+
+    gc_free(=
&gc);
+}
+
 
 int
 main(void)
@@ -1004,6 +1165,14 @@
                      =
                   test_packet_id_write_teardown),
         cmocka_unit_tes=
t_setup_teardown(test_packet_id_write_epoch, test_packet_id_write_setup,
  =
                                       test_packet_id_write_teardown),
+   =
     cmocka_unit_test_setup_teardown(test_packet_id_write_no_room, test_pac=
ket_id_write_setup,
+                                        test_packet_id=
_write_teardown),
+
+        cmocka_unit_test(test_packet_id_read_truncated=
),
+        cmocka_unit_test(test_packet_id_read_epoch_truncated),
+       =
 cmocka_unit_test(test_packet_id_test_rejects_zero_id),
+        cmocka_uni=
t_test(test_packet_id_test_sequential_time),
+        cmocka_unit_test(test=
_reliable_ack_parse_truncated),
 
         cmocka_unit_test(test_get_num_ou=
tput_sequenced_available),
         cmocka_unit_test(test_copy_acks_to_lru)=
,

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2498?usp=
=3Demail
To unsubscribe, or for help writing mail filters, visit https://ge=
rrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: newchange
Ge=
rrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I600b7708ef57=
51813e7f33872505ae308ccf4a0a
Gerrit-Change-Number: 2498
Gerrit-PatchSet: 1
=
Gerrit-Owner: Hansaem Wi <hansaemw@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwa=
be <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lis=
ts=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc254=
9=2Eorg>

--K46ikTBC4GM=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Hansaem Wi would like Arne Sc=
hwabe to <strong>review</strong> this change=2E
</p><p><a href=3D"https://g=
errit=2Eopenvpn=2Enet/c/openvpn/+/2498?usp=3Demail">View Change</a></p><pre=
 class=3D"blocks" style=3D"font-family: monospace,monospace; white-space: p=
re-wrap;">test_packet_id: cover the rejection paths the suite never reached=
<br><br>Branch coverage of the unit test suite shows that all nine rejectio=
ns in<br>packet_id=2Ec, and two of the truncation checks in reliable_ack_pa=
rse(),<br>have never once returned their error, even though this driver eva=
luates<br>them thousands of times: the conditions are reached, only never<b=
r>satisfied=2E A line coverage report hides this, because for a rejection<b=
r>written as &quot;if (bad) { return false; }&quot; the count on the condit=
ion is<br>how often it was evaluated, not how often it rejected=2E<br><br>A=
dd tests for input a peer can actually send: a packet id truncated in<br>ei=
ther form, a truncated epoch packet id, a packet id of zero in both<br>repl=
ay modes, a sequential-mode timestamp that walks backwards, an ack<br>array=
 the packet does not carry, and buffers too small for<br>packet_id_write() =
to fill=2E<br><br>No library code is changed=2E Deleting each of those elev=
en rejections one<br>at a time - or, for the two where the next check rejec=
ts the same input,<br>turning the rejection into an acceptance - makes exac=
tly one of the new<br>tests fail, so the tests do pin the checks down=2E pa=
cket_id=2Ec line<br>coverage goes from 53=2E05% to 58=2E36% and its branch =
coverage from 51=2E85%<br>to 59=2E26%, and the driver keeps passing (24 tes=
ts before, 30 now) with<br>no new compiler or clang-format diagnostics=2E<b=
r><br>Change-Id: I600b7708ef5751813e7f33872505ae308ccf4a0a<br>Signed-off-by=
: Hansaem Wi &lt;hansaemw@gmail=2Ecom&gt;<br>Assisted-by: Claude Code:claud=
e-opus-5<br>---<br>M tests/unit_tests/openvpn/test_packet_id=2Ec<br>1 file =
changed, 169 insertions(+), 0 deletions(-)<br><br></pre><pre class=3D"block=
s" style=3D"font-family: monospace,monospace; white-space: pre-wrap;">git p=
ull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/98/2498/1</pre>=
<pre style=3D"font-family: monospace,monospace; white-space: pre-wrap;"><sp=
an>diff --git a/tests/unit_tests/openvpn/test_packet_id=2Ec b/tests/unit_te=
sts/openvpn/test_packet_id=2Ec</span><br><span>index 245c357=2E=2Eb85042d 1=
00644</span><br><span>--- a/tests/unit_tests/openvpn/test_packet_id=2Ec</sp=
an><br><span>+++ b/tests/unit_tests/openvpn/test_packet_id=2Ec</span><br><s=
pan>@@ -984,6 +984,167 @@</span><br><span> }</span><br><span> #endif /* ifn=
def _MSC_VER */</span><br><span> </span><br><span style=3D"color: hsl(120, =
100%, 40%);">+/* The checks exercised below all reject input a peer can sen=
d: a truncated</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * pa=
cket id, a packet id of zero, or a timestamp that walks backwards=2E Each</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * of them ran thousa=
nds of times in this driver without ever returning its</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+ * error, so nothing had pinned down wha=
t they reject=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* packet_id_read()=
 rejects a buffer that is too short for the id it promises */</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+static void</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+test_packet_id_read_truncated(void **stat=
e)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    struct gc_arena gc =3D gc_new()=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct packet_=
id_net pin =3D { =2Eid =3D 42, =2Etime =3D 42 };</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    /* the short form needs the full 32 bit packet id */</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    struct buffer buf =3D al=
loc_buf_gc(16, &amp;gc);</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    assert_true(buf_write(&amp;buf, &quot;\x00\x00\x01&quot;, 3));</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_false(packet=
_id_read(&amp;pin, &amp;buf, false));</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    assert_int_equal(pin=2Eid, 0);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(pin=2Etime, 0);</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    /* the long form needs the timestamp =
on top of the id */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    struct buffer buf_long =3D alloc_buf_gc(16, &amp;gc);</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    assert_true(buf_write(&amp;buf_lo=
ng, &quot;\x00\x00\x00\x01\x00\x00&quot;, 6));</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    assert_false(packet_id_read(&amp;pin, &amp;b=
uf_long, true));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 assert_int_equal(pin=2Etime, 0);</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /=
* the same bytes are accepted as a short form packet id */</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    struct buffer buf_short_ok =3D a=
lloc_buf_gc(16, &amp;gc);</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    assert_true(buf_write(&amp;buf_short_ok, &quot;\x00\x00\x00\x01&q=
uot;, 4));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    asser=
t_true(packet_id_read(&amp;pin, &amp;buf_short_ok, false));</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(pin=2Eid, 1);<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    gc_free(&amp;gc);</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+/* packet_id_read_epoch() reports a truncated epoch packet id as epoch 0,<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * which is the valu=
e its only caller treats as an error (crypto=2Ec) */</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+static void</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+test_packet_id_read_epoch_truncated(void **state)=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    struct gc_arena gc =3D gc_new();<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct packet_id=
_net pin =3D { =2Eid =3D 42, =2Etime =3D 42 };</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    struct buffer buf =3D alloc_buf_gc(16, &amp;gc);</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    assert_true(buf_write(&amp;buf=
, &quot;\x00\x23\x00\x00\x00\x00\x01&quot;, 7));</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    assert_int_equal(packet_id_read_epoch(&amp=
;pin, &amp;buf), 0);</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* one more by=
te and the same epoch is read back */</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    struct buffer buf_ok =3D alloc_buf_gc(16, &amp;gc);</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_true(buf_w=
rite(&amp;buf_ok, &quot;\x00\x23\x00\x00\x00\x00\x00\x01&quot;, 8));</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(packe=
t_id_read_epoch(&amp;pin, &amp;buf_ok), 0x23);</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    assert_int_equal(pin=2Eid, 1);</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    gc_free(&amp;gc);</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* packet_id=
_write() fails instead of writing past the end of the buffer */</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+static void</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+test_packet_id_write_no_room(void **sta=
te)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    struct test_packet_id_write_da=
ta *data =3D *state;</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    now =3D 5010;<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    /* appending the short form: one by=
te less than the id needs */</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    struct buffer no_id =3D alloc_buf_gc(sizeof(packet_id_type) - =
1, &amp;data-&gt;gc);</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    assert_false(packet_id_write(&amp;data-&gt;pis, &amp;no_id, false, fa=
lse));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    /* appending the long form: =
room for the id, none for the timestamp */</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    struct buffer id_only =3D alloc_buf_gc(sizeof(pa=
cket_id_type), &amp;data-&gt;gc);</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    assert_false(packet_id_write(&amp;data-&gt;pis, &amp;id_o=
nly, true, false));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    assert_int_equal(id_only=2Elen, sizeof(packet_id_type));</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    /* prepending the long form: no headroom at all *=
/</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct buffer =
no_headroom =3D alloc_buf_gc(16, &amp;data-&gt;gc);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    assert_false(packet_id_write(&amp;dat=
a-&gt;pis, &amp;no_headroom, true, true));</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    /* prepending the long form: headroom for the timestamp, none for t=
he id */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct =
buffer time_headroom =3D alloc_buf_gc(16, &amp;data-&gt;gc);</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    time_headroom=2Eoffset =3D siz=
eof(net_time_t);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 assert_false(packet_id_write(&amp;data-&gt;pis, &amp;time_headroom, true, =
true));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_i=
nt_equal(time_headroom=2Eoffset, 0);</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* A packet id of ze=
ro is never valid, in either replay mode */</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+static void</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+test_packet_id_test_rejects_zero_id(void **state)</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    struct packet_id_net pin =3D { =2Eid =3D 0,=
 =2Etime =3D 5010 };</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct packet_=
id backtrack;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    pa=
cket_id_init(&amp;backtrack, 8, 10, &quot;backtrack&quot;, 0);</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    assert_false(packet_id_test(=
&amp;backtrack=2Erec, &amp;pin));</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    packet_id_free(&amp;backtrack);</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    struct packet_id sequential;</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    packet_id_init(&amp;sequential, 0, 0, &quot;seq=
uential&quot;, 0);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   assert_false(packet_id_test(&amp;sequential=2Erec, &amp;pin));</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    packet_id_free(&amp;seque=
ntial);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+/* Without backtracking (the TCP mode) the series=
 restarts at 1 whenever the</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+ * timestamp moves forward, and a timestamp that moves back is reje=
cted */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static void<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+test_packet_id_test_=
sequential_time(void **state)</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    stru=
ct packet_id pid;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  packet_id_init(&amp;pid, 0, 0, &quot;sequential&quot;, 0);</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    struct packet_id_net seen =3D { =2Eid =3D 5, =2Et=
ime =3D 5010 };</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
packet_id_add(&amp;pid=2Erec, &amp;seen);</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    /* the next id in the same second is accepted, a gap is not */</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct packet_id_net =
next =3D { =2Eid =3D 6, =2Etime =3D 5010 };</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    assert_true(packet_id_test(&amp;pid=2Erec, &amp=
;next));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct =
packet_id_net gap =3D { =2Eid =3D 7, =2Etime =3D 5010 };</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    assert_false(packet_id_test(&amp;p=
id=2Erec, &amp;gap));</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* a timestam=
p that walks backwards is rejected whatever the id */</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    struct packet_id_net older =3D { =2Ei=
d =3D 6, =2Etime =3D 5009 };</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    assert_false(packet_id_test(&amp;pid=2Erec, &amp;older));</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct packet_id_net=
 older_high =3D { =2Eid =3D 4711, =2Etime =3D 1 };</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    assert_false(packet_id_test(&amp;pid=2Er=
ec, &amp;older_high));</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* when the =
timestamp moves forward only id 1 starts the new series */</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    struct packet_id_net restart =3D=
 { =2Eid =3D 1, =2Etime =3D 5011 };</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    assert_true(packet_id_test(&amp;pid=2Erec, &amp;restart=
));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct packe=
t_id_net no_restart =3D { =2Eid =3D 2, =2Etime =3D 5011 };</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    assert_false(packet_id_test(&amp=
;pid=2Erec, &amp;no_restart));</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    pack=
et_id_free(&amp;pid);</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+/* reliable_ack_parse() rejects an =
ack array that the packet does not carry */</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+static void</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+test_reliable_ack_parse_truncated(void **state)</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    struct gc_arena gc =3D gc_new();</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    struct reliable_ack ack =3D =
{ 0 };</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct se=
ssion_id sid =3D { 0 };</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* an empty=
 packet does not even carry the ack count */</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    struct buffer empty =3D alloc_buf_gc(16, &amp;=
gc);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_fals=
e(reliable_ack_parse(&amp;empty, &amp;ack, &amp;sid));</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(ack=2Elen, 0);</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    /* the count announces one ack, but i=
ts packet id is cut short */</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    struct buffer truncated =3D alloc_buf_gc(16, &amp;gc);</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_true(buf_write_u=
8(&amp;truncated, 1));</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    assert_true(buf_write(&amp;truncated, &quot;\x00\x00\x01&quot;, 3));=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_false(re=
liable_ack_parse(&amp;truncated, &amp;ack, &amp;sid));</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(ack=2Elen, 0);</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    /* the count announces more acks than=
 the packet holds */</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    struct buffer short_count =3D alloc_buf_gc(32, &amp;gc);</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    assert_true(buf_write_u8(&amp=
;short_count, 3));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   assert_true(buf_write(&amp;short_count, &quot;\x00\x00\x00\x01\x00\x00\x=
00\x02&quot;, 8));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   assert_false(reliable_ack_parse(&amp;short_count, &amp;ack, &amp;sid));<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    gc_free(&amp;gc);</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+</span><br><span> </span><br><span> int</span><br><span=
> main(void)</span><br><span>@@ -1004,6 +1165,14 @@</span><br><span>       =
                                  test_packet_id_write_teardown),</span><br=
><span>         cmocka_unit_test_setup_teardown(test_packet_id_write_epoch,=
 test_packet_id_write_setup,</span><br><span>                              =
           test_packet_id_write_teardown),</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+        cmocka_unit_test_setup_teardown(test_packet_=
id_write_no_room, test_packet_id_write_setup,</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+                                        test_pack=
et_id_write_teardown),</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        cmocka_u=
nit_test(test_packet_id_read_truncated),</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+        cmocka_unit_test(test_packet_id_read_epoch_tru=
ncated),</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        cmo=
cka_unit_test(test_packet_id_test_rejects_zero_id),</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        cmocka_unit_test(test_packet_id_t=
est_sequential_time),</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+        cmocka_unit_test(test_reliable_ack_parse_truncated),</span><br><s=
pan> </span><br><span>         cmocka_unit_test(test_get_num_output_sequenc=
ed_available),</span><br><span>         cmocka_unit_test(test_copy_acks_to_=
lru),</span><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2498?usp=3Demail">change 2498</a>=2E To unsubscribe, or =
for help writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2E=
net/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"htt=
p://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=
=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://=
gerrit=2Eopenvpn=2Enet/c/openvpn/+/2498?usp=3Demail"/><meta itemprop=3D"nam=
e" content=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerr=
it-MessageType: newchange </div>
<div style=3D"display:none"> Gerrit-Projec=
t: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master </div>=

<div style=3D"display:none"> Gerrit-Change-Id: I600b7708ef5751813e7f338725=
05ae308ccf4a0a </div>
<div style=3D"display:none"> Gerrit-Change-Number: 24=
98 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 1 </div>
<div style=
=3D"display:none"> Gerrit-Owner: Hansaem Wi &lt;hansaemw@gmail=2Ecom&gt; </=
div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-op=
envpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: open=
vpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=
=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=
=2Eorg&gt; </div>

</body></html>
--K46ikTBC4GM=--


--===============7263108377677588885==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============7263108377677588885==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============7263108377677588885==--

