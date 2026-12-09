Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DCA1606A31A
	for <openvpn-devel@archiver.kernel.org>; Wed,  9 Dec 2026 18:21:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=aFyHGBov;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=WZQFX8Yf;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=CckJqIpi;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=PoC7Dea0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=6/TwaIyYTXTUghTihsg1JIC8bXkmZjnMbs0g0OBsqwU=; b=aFyHGBovR6G1z1ziOt1zxurEBi
	y01F77TMbp3YJYEkP9atCQBVrR9RMYkyCDucFEA+ypfF0Z2MHei+9LJlxRLG1Bdx4Zo3XDjwT1wRF
	dthmtZgxyb18bOmrg0Lz8WmN7NJnreyC08GgH+QtnxzKzH2Whk61JjejF8KjZvVSBVZQ=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xbMIb-000000003m9-0X80;
	Wed, 09 Dec 2026 18:21:53 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xbMIZ-000000003m1-2hXq
 for openvpn-devel@lists.sourceforge.net;
 Wed, 09 Dec 2026 18:21:51 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=SmHi6LuDxXfniwlfykZCnx5EtyvF2dWe3AIqGeg4cEU=; b=WZQFX8Yfy3nsYziDWXo5L8pm/3
 yJvVrDj78dqm8/d/wHgAlIio+bue+fLJhOOy1KNSZx6pIJWIilr/B8nELZAk36sT3P6VH101bY++h
 fgz1rZo7Lz+8Ntj1Y9TMX6zLkLIzqEhpbQb8GRJg0FlM3Q3nCwd5hLmRWMfpMvjbEXr8=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=SmHi6LuDxXfniwlfykZCnx5EtyvF2dWe3AIqGeg4cEU=; b=CckJqIpi78Kz7wtMuUAvu+0jVv
 +5H1VqlJfjDAMiGs8VLhb4Jb5gJbQNw+jIKpZN3v2qxn6vsVvW/Aks784jnKnUeRm6H7reWouI7+G
 pnWakCPbBf/NsE2bsEdYqD3QH4LZrf2+3ljl6gnQpgUJLqMjmKeKu6SRIuQ1sxY7z0bU=;
Received: from mail-wr1-f49.google.com ([209.85.221.49])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xbMIY-000000003Ha-03WE for openvpn-devel@lists.sourceforge.net;
 Wed, 09 Dec 2026 18:21:51 +0000
Received: by mail-wr1-f49.google.com with SMTP id
 ffacd0b85a97d-492fcbfaa88so888996f8f.3
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 09 Dec 2026 10:21:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796840503; x=1797445303; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=SmHi6LuDxXfniwlfykZCnx5EtyvF2dWe3AIqGeg4cEU=;
 b=PoC7Dea0cgNdkGvBU7QjvSlqOUv1FPSVErPfLBP++B4ArSm7Obsld4O2oW6eVAFQjo
 aQHpG0Oraq7xQ148gmSLGeCNg01xt7k+VVr4/+xYfqyw/QVt/ASdyO9DYZqnEAT7Sej/
 xv9A3uSgd2pFtD6UwP8zpzl7vMf7RdTjb+ioBACjdRdjUoMxT/EOBmIbjB9s1H2afVFS
 nWVC0WUdi4dZsrYYKcqOHptfyh6tIzGsqdglUuF2aArK7MRiTFb8b1V7QSa2FamMuRK/
 O/cERSrAWwO9as3e0FPebLeW8biTsPLRgfarCKzEtuBFo7tXbqf8nmkzg5n/X6B0NRIq
 3PAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796840503; x=1797445303;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=SmHi6LuDxXfniwlfykZCnx5EtyvF2dWe3AIqGeg4cEU=;
 b=HWADv2Z8GU9Kmgjaf10S5Dd/S60joQyG+ALxi/vqaSxkmhcK41hgv9nESu3LItZObr
 mD/Z02u6ij894H3b9Piz+x50rCpuh2Q1dpzovbKJ/zJ1w9udzIckNX1AlWaotsH1fp+Z
 idmZxBLZpMeIXaKMjAu3f/1SB6dWdawT08/mtxnO5wPoMYcc0Rnh1m9G7CekYdhJeJ+e
 b0k3CJMpf/9UBGbUbrE/0svzezyOmDrVsHBlV8a4sVD12KBsj4K66yjWCd7to03mJJJd
 ZXfsDeQgPNhKUMkcxuvXdVkPQK2cXc0mBjl3deKYHlestrtcm4RnZLqUiVm2c8vfLC/6
 gMrw==
X-Forwarded-Encrypted: i=1;
 AL+hErFMkK6h5YOz71DP340N8FQ48aGXjv/pWpK8aPhr0gwH1vLVfySw3KMjL2d+PHvS+1owsg3srMy3YiwAVPlD@lists.sourceforge.net
X-Gm-Message-State: AB4q+uGheCqXppri+hE/oPh7kzsmRQLlbX00SfZeK2TIGyZvkghdrRuf
 VZC4TkgFW6fkNzu0nbYJiNUpbps7qWxyp9NdePdfBVID92XssPapEe5vnPOPcz9ZNwLi5V8GsYT
 M49KCk4T+7EY5osziP8hxV9H9TKq+aNVn9kSgZJir/o5dC0obyrHysFtk/FOVyi01DZHY
X-Gm-Gg: AZFdTZeEmyNHWMbMHdOkSyn/fIbpC5AMd0/Up0b3d/OcNy5L5nRyGRANFW5IQQXGofT
 JysQQ0ZruXvflO5Agrk5XzPbU+HZY/SGz1Ve2Q/AD6MPox5GvdxO2z1kbErgpyTSJdCuetVxEOM
 ifaNmm96xUnBzcdO3SmdKtKOL72dGmDKIR5KY2RL37F2L7br8SPPLTbztipwxaByD0FXo4xWPpj
 mfzMBi+lwQWaNWl/6pE9K3azacOkucxJ/zIVhMExk+rSE3HuWjImnGyEa52RI7HQn+kEn09Wy3m
 PTPF1NW4tqdhQbNq+fS6jk7dlruGE109R/N/CQNQADq/0sht2tudwRcr4dZrObAPSImwXepaIa0
 brQJfYxuEjkX3xGetwgk6gR3CUK34l4lCh5xgo9k+ySmwPrMTAPPcwlJq3QmOKZYdxJzMmQm/4g
 gLayYqxfZSkNgFri2L4cRpWLaPQKK1vKO2P+dlU1Fns0TCmV6MhDVO5ASDufuTzG6y6+OqiMNX3
 fGfoun3m5x2AaLPzXNVEr3uW6IFVKV2OS6syOCzfso+MbAS2fNe8ue4PvLXvu4anh3OVf89tTl5
 De7hVoHewPp7LuSk0lEHwlpbw8mwvOMf05/iiqtcmupOKl2uUK7/N4JOhfdKxUNal8NX9ImMXnU
 LeIemKE6jVfaVbvEyyw3364KlDUe+AtCvK/S1T/KWtKEfX6eg7ydDhWF41j4pt2GuL8U2kkV988
 EQ6pXZ4TqAr1SCyDs=
X-Received: by 2002:a05:6000:1a88:b0:4ae:f6b2:9fa4 with SMTP id
 ffacd0b85a97d-4e047fecc4bmr7291008f8f.47.1796840503236; 
 Wed, 09 Dec 2026 10:21:43 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e023ca73ffsm7719765f8f.7.2026.12.09.10.21.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 10:21:42 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 9 Dec 2026 18:21:42 +0000
To: Lev Stipakov <lstipakov@gmail.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: merged
X-Gerrit-PatchSet: 27
X-Gerrit-Change-Id: If04ce09d4c353f5384c0c48f48f63e05869a373f
X-Gerrit-Change-Number: 1745
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/1745?usp=email>
X-Gerrit-Commit: b5318231c27de6ffbf9e85c4d800f06137f0883a
In-Reply-To: <gerrit.1782719911000.If04ce09d4c353f5384c0c48f48f63e05869a373f@gerrit.openvpn.net>
References: <gerrit.1782719911000.If04ce09d4c353f5384c0c48f48f63e05869a373f@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzgyNzE5OTExMDAwLklmMDRjZTA5ZDRjMzUzZjUzODRjMGM0OGY0OGY2M2UwNTg2OWEzNzNmQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <2910fe156a4149bf71ffb59a699a9843ca912b7b-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xbMIY-000000003Ha-03WE
Subject: [Openvpn-devel] [M] Change in openvpn[master]: probe: Add client
 probe reply parser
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
 lstipakov@gmail.com
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============7935520194614718226=="
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7935520194614718226==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="hws4bnG7bu8="; charset=UTF-8

--hws4bnG7bu8=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has submitted this change=2E ( https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/1745?usp=3Demail )

Change subject: probe: Add client probe rep=
ly parser
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

p=
robe: Add client probe reply parser

Add probe_reply_find(), the client-sid=
e counterpart of
probe_request_find(): it scans a received P_CONTROL_V2 mes=
sage for the
probe reply TLV, skipping other and future TLV types that are =
marked
optional=2E The reply's request_id names the probe it answers, with =
which
the client matches the reply to its probe=2E

Exercised by unit tests=
; the client probe path calls it in a follow-up=2E

Change-Id: If04ce09d4c3=
53f5384c0c48f48f63e05869a373f
Signed-off-by: Lev Stipakov <lev@openvpn=2Ene=
t>
Acked-by: Razvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit URL: https://ge=
rrit=2Eopenvpn=2Enet/c/openvpn/+/1745
Message-Id: <20261208104244=2E5576-1-=
gert@greenie=2Emuc=2Ede>
URL: https://lore=2Ekernel=2Eorg/openvpn-devel/202=
61208104244=2E5576-1-gert@greenie=2Emuc=2Ede
Signed-off-by: Gert Doering <g=
ert@greenie=2Emuc=2Ede>
---
M src/openvpn/probe=2Ec
M src/openvpn/probe=2Eh=

M tests/unit_tests/openvpn/test_pkt=2Ec
M tests/unit_tests/openvpn/test_pr=
obe=2Ec
M tests/unit_tests/openvpn/test_probe=2Eh
5 files changed, 147 inse=
rtions(+), 1 deletion(-)




diff --git a/src/openvpn/probe=2Ec b/src/openv=
pn/probe=2Ec
index b59c654=2E=2E27de23a 100644
--- a/src/openvpn/probe=2Ec
=
+++ b/src/openvpn/probe=2Ec
@@ -102,6 +102,14 @@
 }
 
 bool
+probe_reply_fi=
nd(struct buffer *payload, struct probe_reply *reply)
+{
+    struct buffer=
 value;
+    return ctrl_msg_find_tlv(payload, TLV_TYPE_PROBE_REPLY, &value=
)
+           && probe_reply_read(&value, reply);
+}
+
+bool
 probe_timesta=
mp_in_window(uint64_t probe_ts, uint64_t now, uint64_t window_secs)
 {
    =
 /* both clocks are unsigned and either may be ahead, so subtract the
diff =
--git a/src/openvpn/probe=2Eh b/src/openvpn/probe=2Eh
index 0918d4c=2E=2E90=
1ebd9 100644
--- a/src/openvpn/probe=2Eh
+++ b/src/openvpn/probe=2Eh
@@ -15=
3,6 +153,20 @@
 bool probe_request_find(struct buffer *payload, struct prob=
e_request *req);
 
 /**
+ * Find the probe reply TLV in the payload of a re=
ceived P_CONTROL_V2 message
+ * and parse it; the client-side counterpart o=
f probe_request_find(), with the
+ * same handling of the other TLV types=
=2E
+ *
+ * The request_id of the reply names the probe it answers, which i=
s how the
+ * client tells apart the replies to the probes it has outstandi=
ng=2E
+ *
+ * @param payload  the message payload, positioned at the first =
TLV
+ * @param reply    filled with the probe reply on success
+ * @return =
true if the payload holds exactly one well-formed probe reply
+ */
+bool pr=
obe_reply_find(struct buffer *payload, struct probe_reply *reply);
+
+/**
 =
 * Is the timestamp of a probe request close enough to our own clock?
  *
 =
 * This is how a server bounds the age of the requests it answers, and with=
 it
diff --git a/tests/unit_tests/openvpn/test_pkt=2Ec b/tests/unit_tests/o=
penvpn/test_pkt=2Ec
index 8496993=2E=2Ecfb3a3b 100644
--- a/tests/unit_test=
s/openvpn/test_pkt=2Ec
+++ b/tests/unit_tests/openvpn/test_pkt=2Ec
@@ -982,=
7 +982,12 @@
         cmocka_unit_test(test_probe_timestamp_in_window),
   =
      cmocka_unit_test(test_probe_request_check_valid),
         cmocka_uni=
t_test(test_probe_request_check_stale),
-        cmocka_unit_test(test_prob=
e_request_check_no_request)
+        cmocka_unit_test(test_probe_request_ch=
eck_no_request),
+        cmocka_unit_test(test_probe_reply_find),
+       =
 cmocka_unit_test(test_probe_reply_find_skips_unknown),
+        cmocka_uni=
t_test(test_probe_reply_find_rejects_unknown_mandatory),
+        cmocka_un=
it_test(test_probe_reply_find_missing),
+        cmocka_unit_test(test_prob=
e_reply_find_request_tlv)
     };
 
     return cmocka_run_group_tests_name=
("pkt tests", tests, NULL, NULL);
diff --git a/tests/unit_tests/openvpn/tes=
t_probe=2Ec b/tests/unit_tests/openvpn/test_probe=2Ec
index 1c6d2c1=2E=2Ed1=
272117 100644
--- a/tests/unit_tests/openvpn/test_probe=2Ec
+++ b/tests/uni=
t_tests/openvpn/test_probe=2Ec
@@ -599,3 +599,112 @@
 
     gc_free(&gc);
 =
}
+
+/* A payload of just a probe reply is found by the client scan, with a=
ll
+ * fields surviving=2E */
+void
+test_probe_reply_find(void **state)
+{=

+    struct gc_arena gc =3D gc_new();
+    struct buffer buf =3D alloc_buf=
_gc(128, &gc);
+
+    const struct probe_reply in =3D {
+        =2Erequest=
_id =3D 0xdeadbeefcafef00dULL,
+        =2Epriority =3D 5,
+        =2Eweig=
ht =3D 50,
+        =2Emax_latency_diff =3D 25,
+        =2Econnect_lifetim=
e =3D 120,
+        =2Eflags =3D PROBE_REPLY_FLAG_RESEND_WKC,
+    };
+    =
assert_true(probe_reply_write(&buf, &in));
+
+    struct probe_reply out =
=3D { 0 };
+    assert_true(probe_reply_find(&buf, &out));
+    assert_true=
(out=2Erequest_id =3D=3D in=2Erequest_id);
+    assert_int_equal(out=2Eprio=
rity, in=2Epriority);
+    assert_int_equal(out=2Eweight, in=2Eweight);
+  =
  assert_int_equal(out=2Emax_latency_diff, in=2Emax_latency_diff);
+    ass=
ert_int_equal(out=2Econnect_lifetime, in=2Econnect_lifetime);
+    assert_i=
nt_equal(out=2Eflags, in=2Eflags);
+
+    gc_free(&gc);
+}
+
+/* A TLV of a=
nother type that is marked optional is skipped, so the reply is
+ * still f=
ound behind one=2E */
+void
+test_probe_reply_find_skips_unknown(void **sta=
te)
+{
+    struct gc_arena gc =3D gc_new();
+    struct buffer buf =3D all=
oc_buf_gc(128, &gc);
+
+    assert_true(ctrl_msg_tlv_write_header(&buf, 0x7=
ff, true, 4));
+    assert_true(buf_write_u32(&buf, 0xabad1dea));
+    cons=
t struct probe_reply in =3D { =2Epriority =3D 7 };
+    assert_true(probe_r=
eply_write(&buf, &in));
+
+    struct probe_reply out =3D { 0 };
+    asser=
t_true(probe_reply_find(&buf, &out));
+    assert_int_equal(out=2Epriority,=
 7);
+
+    gc_free(&gc);
+}
+
+/* As on the request side, a TLV we do not =
know that is not marked optional
+ * rejects the message whether it comes b=
efore or after the reply=2E */
+void
+test_probe_reply_find_rejects_unknown=
_mandatory(void **state)
+{
+    struct gc_arena gc =3D gc_new();
+    cons=
t struct probe_reply in =3D { =2Epriority =3D 7 };
+
+    struct buffer bef=
ore =3D alloc_buf_gc(128, &gc);
+    assert_true(ctrl_msg_tlv_write_header(=
&before, 0x7ff, false, 4));
+    assert_true(buf_write_u32(&before, 0xabad1=
dea));
+    assert_true(probe_reply_write(&before, &in));
+
+    struct buf=
fer after =3D alloc_buf_gc(128, &gc);
+    assert_true(probe_reply_write(&a=
fter, &in));
+    assert_true(ctrl_msg_tlv_write_header(&after, 0x7ff, fals=
e, 4));
+    assert_true(buf_write_u32(&after, 0xabad1dea));
+
+    struct =
probe_reply out =3D { 0 };
+    assert_false(probe_reply_find(&before, &out=
));
+    assert_false(probe_reply_find(&after, &out));
+
+    gc_free(&gc);=

+}
+
+/* A payload that holds no probe reply at all=2E */
+void
+test_prob=
e_reply_find_missing(void **state)
+{
+    struct gc_arena gc =3D gc_new();=

+    struct buffer buf =3D alloc_buf_gc(128, &gc);
+
+    assert_true(ctrl=
_msg_tlv_write_header(&buf, 0x7ff, true, 4));
+    assert_true(buf_write_u3=
2(&buf, 0));
+
+    struct probe_reply out =3D { 0 };
+    assert_false(pro=
be_reply_find(&buf, &out));
+
+    gc_free(&gc);
+}
+
+/* A probe request i=
s not a probe reply: a client handed one must not take it
+ * for an answer=
=2E The request TLV is mandatory, so it rejects the message
+ * rather than=
 being skipped=2E */
+void
+test_probe_reply_find_request_tlv(void **state)=

+{
+    struct gc_arena gc =3D gc_new();
+    struct buffer buf =3D alloc_=
buf_gc(128, &gc);
+
+    const struct probe_request in =3D { =2Erequest_id =
=3D 42 };
+    assert_true(probe_request_write(&buf, &in));
+
+    struct p=
robe_reply out =3D { 0 };
+    assert_false(probe_reply_find(&buf, &out));
=
+
+    gc_free(&gc);
+}
diff --git a/tests/unit_tests/openvpn/test_probe=2E=
h b/tests/unit_tests/openvpn/test_probe=2Eh
index 941bf99=2E=2E52864cc 1006=
44
--- a/tests/unit_tests/openvpn/test_probe=2Eh
+++ b/tests/unit_tests/ope=
nvpn/test_probe=2Eh
@@ -69,4 +69,14 @@
 
 void test_probe_request_check_no_=
request(void **state);
 
+void test_probe_reply_find(void **state);
+
+void=
 test_probe_reply_find_skips_unknown(void **state);
+
+void test_probe_repl=
y_find_rejects_unknown_mandatory(void **state);
+
+void test_probe_reply_fi=
nd_missing(void **state);
+
+void test_probe_reply_find_request_tlv(void **=
state);
+
 #endif

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/open=
vpn/+/1745?usp=3Demail
To unsubscribe, or for help writing mail filters, vi=
sit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType=
: merged
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: If=
04ce09d4c353f5384c0c48f48f63e05869a373f
Gerrit-Change-Number: 1745
Gerrit-P=
atchSet: 27
Gerrit-Owner: Lev Stipakov <lstipakov@gmail=2Ecom>
Gerrit-Revie=
wer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Frank Licht=
enheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: Ralf Lici <ralf@mandelbit=
=2Ecom>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerri=
t-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>

--hws4bnG7bu8=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>submitted</strong> this change=2E</p><p><a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/1745?usp=3Demail">View Change</a></p><div style=3D"w=
hite-space:pre-wrap"></div><pre class=3D"blocks" style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;">probe: Add client probe reply pars=
er<br><br>Add probe_reply_find(), the client-side counterpart of<br>probe_r=
equest_find(): it scans a received P_CONTROL_V2 message for the<br>probe re=
ply TLV, skipping other and future TLV types that are marked<br>optional=2E=
 The reply&#39;s request_id names the probe it answers, with which<br>the c=
lient matches the reply to its probe=2E<br><br>Exercised by unit tests; the=
 client probe path calls it in a follow-up=2E<br><br>Change-Id: If04ce09d4c=
353f5384c0c48f48f63e05869a373f<br>Signed-off-by: Lev Stipakov &lt;lev@openv=
pn=2Enet&gt;<br>Acked-by: Razvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt;<br>=
Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1745<br>Message-Id: =
&lt;20261208104244=2E5576-1-gert@greenie=2Emuc=2Ede&gt;<br>URL: https://lor=
e=2Ekernel=2Eorg/openvpn-devel/20261208104244=2E5576-1-gert@greenie=2Emuc=
=2Ede<br>Signed-off-by: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>---=
<br>M src/openvpn/probe=2Ec<br>M src/openvpn/probe=2Eh<br>M tests/unit_test=
s/openvpn/test_pkt=2Ec<br>M tests/unit_tests/openvpn/test_probe=2Ec<br>M te=
sts/unit_tests/openvpn/test_probe=2Eh<br>5 files changed, 147 insertions(+)=
, 1 deletion(-)<br><br></pre>
<pre style=3D"font-family: monospace,monospac=
e; white-space: pre-wrap;"><span>diff --git a/src/openvpn/probe=2Ec b/src/o=
penvpn/probe=2Ec</span><br><span>index b59c654=2E=2E27de23a 100644</span><b=
r><span>--- a/src/openvpn/probe=2Ec</span><br><span>+++ b/src/openvpn/probe=
=2Ec</span><br><span>@@ -102,6 +102,14 @@</span><br><span> }</span><br><spa=
n> </span><br><span> bool</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+probe_reply_find(struct buffer *payload, struct probe_reply *reply)</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    struct buffer value;</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    return ctrl_msg_find_tlv(paylo=
ad, TLV_TYPE_PROBE_REPLY, &amp;value)</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+           &amp;&amp; probe_reply_read(&amp;value, reply)=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+bool</span><br><span> probe_timestamp_in_window(uint64_=
t probe_ts, uint64_t now, uint64_t window_secs)</span><br><span> {</span><b=
r><span>     /* both clocks are unsigned and either may be ahead, so subtra=
ct the</span><br><span>diff --git a/src/openvpn/probe=2Eh b/src/openvpn/pro=
be=2Eh</span><br><span>index 0918d4c=2E=2E901ebd9 100644</span><br><span>--=
- a/src/openvpn/probe=2Eh</span><br><span>+++ b/src/openvpn/probe=2Eh</span=
><br><span>@@ -153,6 +153,20 @@</span><br><span> bool probe_request_find(st=
ruct buffer *payload, struct probe_request *req);</span><br><span> </span><=
br><span> /**</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * Fin=
d the probe reply TLV in the payload of a received P_CONTROL_V2 message</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+ * and parse it; the cl=
ient-side counterpart of probe_request_find(), with the</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+ * same handling of the other TLV types=
=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+ * The request_id of the reply na=
mes the probe it answers, which is how the</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+ * client tells apart the replies to the probes it h=
as outstanding=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * @param payload  =
the message payload, positioned at the first TLV</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+ * @param reply    filled with the probe reply=
 on success</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * @retu=
rn true if the payload holds exactly one well-formed probe reply</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+ */</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+bool probe_reply_find(struct buffer *payload, =
struct probe_reply *reply);</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/**</span><=
br><span>  * Is the timestamp of a probe request close enough to our own cl=
ock?</span><br><span>  *</span><br><span>  * This is how a server bounds th=
e age of the requests it answers, and with it</span><br><span>diff --git a/=
tests/unit_tests/openvpn/test_pkt=2Ec b/tests/unit_tests/openvpn/test_pkt=
=2Ec</span><br><span>index 8496993=2E=2Ecfb3a3b 100644</span><br><span>--- =
a/tests/unit_tests/openvpn/test_pkt=2Ec</span><br><span>+++ b/tests/unit_te=
sts/openvpn/test_pkt=2Ec</span><br><span>@@ -982,7 +982,12 @@</span><br><sp=
an>         cmocka_unit_test(test_probe_timestamp_in_window),</span><br><sp=
an>         cmocka_unit_test(test_probe_request_check_valid),</span><br><sp=
an>         cmocka_unit_test(test_probe_request_check_stale),</span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-        cmocka_unit_test(test_probe=
_request_check_no_request)</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+        cmocka_unit_test(test_probe_request_check_no_request),</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+        cmocka_unit_test(=
test_probe_reply_find),</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+        cmocka_unit_test(test_probe_reply_find_skips_unknown),</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+        cmocka_unit_test(tes=
t_probe_reply_find_rejects_unknown_mandatory),</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+        cmocka_unit_test(test_probe_reply_find_m=
issing),</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        cmo=
cka_unit_test(test_probe_reply_find_request_tlv)</span><br><span>     };</s=
pan><br><span> </span><br><span>     return cmocka_run_group_tests_name(&qu=
ot;pkt tests&quot;, tests, NULL, NULL);</span><br><span>diff --git a/tests/=
unit_tests/openvpn/test_probe=2Ec b/tests/unit_tests/openvpn/test_probe=2Ec=
</span><br><span>index 1c6d2c1=2E=2Ed1272117 100644</span><br><span>--- a/t=
ests/unit_tests/openvpn/test_probe=2Ec</span><br><span>+++ b/tests/unit_tes=
ts/openvpn/test_probe=2Ec</span><br><span>@@ -599,3 +599,112 @@</span><br><=
span> </span><br><span>     gc_free(&amp;gc);</span><br><span> }</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+/* A payload of just a probe reply is found by th=
e client scan, with all</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+ * fields surviving=2E */</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+test_=
probe_reply_find(void **state)</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    str=
uct gc_arena gc =3D gc_new();</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    struct buffer buf =3D alloc_buf_gc(128, &amp;gc);</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    const struct probe_reply in =3D {</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+        =2Erequest_id =3D 0xdead=
beefcafef00dULL,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
     =2Epriority =3D 5,</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+        =2Eweight =3D 50,</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+        =2Emax_latency_diff =3D 25,</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+        =2Econnect_lifetime =3D 120,</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+        =2Eflags =3D PROBE_REPLY=
_FLAG_RESEND_WKC,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  };</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_true=
(probe_reply_write(&amp;buf, &amp;in));</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    struct probe_reply out =3D { 0 };</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    assert_true(probe_reply_find(&amp;buf, &amp;out));</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_true(out=
=2Erequest_id =3D=3D in=2Erequest_id);</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    assert_int_equal(out=2Epriority, in=2Epriority);</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(ou=
t=2Eweight, in=2Eweight);</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    assert_int_equal(out=2Emax_latency_diff, in=2Emax_latency_diff);<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal=
(out=2Econnect_lifetime, in=2Econnect_lifetime);</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    assert_int_equal(out=2Eflags, in=2Eflags);=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    gc_free(&amp;gc);</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+/* A TLV of another type that is marked optional is skipped, so the reply=
 is</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * still found b=
ehind one=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+void=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+test_probe_reply_fi=
nd_skips_unknown(void **state)</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    str=
uct gc_arena gc =3D gc_new();</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    struct buffer buf =3D alloc_buf_gc(128, &amp;gc);</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    assert_true(ctrl_msg_tlv_write_header(&amp;buf=
, 0x7ff, true, 4));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    assert_true(buf_write_u32(&amp;buf, 0xabad1dea));</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    const struct probe_reply in =3D { =2E=
priority =3D 7 };</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  assert_true(probe_reply_write(&amp;buf, &amp;in));</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    struct probe_reply out =3D { 0 };</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    assert_true(probe_reply_find(&amp;buf=
, &amp;out));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    as=
sert_int_equal(out=2Epriority, 7);</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
gc_free(&amp;gc);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+/* As on the request side, a TLV we do =
not know that is not marked optional</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+ * rejects the message whether it comes before or after th=
e reply=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+void</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+test_probe_reply_find=
_rejects_unknown_mandatory(void **state)</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    struct gc_arena gc =3D gc_new();</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    const struct probe_reply in =3D { =2Epriority =3D 7=
 };</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    struct buffer before =3D alloc_=
buf_gc(128, &amp;gc);</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    assert_true(ctrl_msg_tlv_write_header(&amp;before, 0x7ff, false, 4));=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_true(buf=
_write_u32(&amp;before, 0xabad1dea));</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    assert_true(probe_reply_write(&amp;before, &amp;in));=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    struct buffer after =3D alloc_buf_=
gc(128, &amp;gc);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  assert_true(probe_reply_write(&amp;after, &amp;in));</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    assert_true(ctrl_msg_tlv_write_heade=
r(&amp;after, 0x7ff, false, 4));</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    assert_true(buf_write_u32(&amp;after, 0xabad1dea));</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    struct probe_reply out =3D { 0 };</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_false(probe_repl=
y_find(&amp;before, &amp;out));</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    assert_false(probe_reply_find(&amp;after, &amp;out));</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    gc_free(&amp;gc);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* =
A payload that holds no probe reply at all=2E */</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+void</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+test_probe_reply_find_missing(void **state)</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    struct gc_arena gc =3D gc_new();</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    struct buffer buf =3D alloc_buf_gc=
(128, &amp;gc);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_true(ctrl_ms=
g_tlv_write_header(&amp;buf, 0x7ff, true, 4));</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    assert_true(buf_write_u32(&amp;buf, 0));</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    struct probe_reply out =3D { 0 };</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_false(probe_=
reply_find(&amp;buf, &amp;out));</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    gc=
_free(&amp;gc);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+/* A probe request is not a probe reply: =
a client handed one must not take it</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+ * for an answer=2E The request TLV is mandatory, so it re=
jects the message</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *=
 rather than being skipped=2E */</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+te=
st_probe_reply_find_request_tlv(void **state)</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    struct gc_arena gc =3D gc_new();</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    struct buffer buf =3D alloc_buf_gc(128, &amp;g=
c);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    const struct probe_request in =
=3D { =2Erequest_id =3D 42 };</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    assert_true(probe_request_write(&amp;buf, &amp;in));</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    struct probe_reply out =3D { 0 };</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    assert_false(probe_reply_=
find(&amp;buf, &amp;out));</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    gc_free(=
&amp;gc);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><b=
r><span>diff --git a/tests/unit_tests/openvpn/test_probe=2Eh b/tests/unit_t=
ests/openvpn/test_probe=2Eh</span><br><span>index 941bf99=2E=2E52864cc 1006=
44</span><br><span>--- a/tests/unit_tests/openvpn/test_probe=2Eh</span><br>=
<span>+++ b/tests/unit_tests/openvpn/test_probe=2Eh</span><br><span>@@ -69,=
4 +69,14 @@</span><br><span> </span><br><span> void test_probe_request_chec=
k_no_request(void **state);</span><br><span> </span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+void test_probe_reply_find(void **state);</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+void test_probe_reply_find_skips_unknown(void =
**state);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+void test_probe_reply_find_re=
jects_unknown_mandatory(void **state);</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
void test_probe_reply_find_missing(void **state);</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+void test_probe_reply_find_request_tlv(void **state);</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span> #endif</span=
><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/op=
envpn/+/1745?usp=3Demail">change 1745</a>=2E To unsubscribe, or for help wr=
iting mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/setting=
s?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=
=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://=
schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eop=
envpn=2Enet/c/openvpn/+/1745?usp=3Demail"/><meta itemprop=3D"name" content=
=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-Message=
Type: merged </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </=
div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div style=
=3D"display:none"> Gerrit-Change-Id: If04ce09d4c353f5384c0c48f48f63e05869a3=
73f </div>
<div style=3D"display:none"> Gerrit-Change-Number: 1745 </div>
<=
div style=3D"display:none"> Gerrit-PatchSet: 27 </div>
<div style=3D"displa=
y:none"> Gerrit-Owner: Lev Stipakov &lt;lstipakov@gmail=2Ecom&gt; </div>
<d=
iv style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@r=
fc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Frank=
 Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:n=
one"> Gerrit-Reviewer: Ralf Lici &lt;ralf@mandelbit=2Ecom&gt; </div>
<div s=
tyle=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt;razvanc@ma=
ilbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-deve=
l &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>

</body></html>
--hws4bnG7bu8=--


--===============7935520194614718226==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============7935520194614718226==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============7935520194614718226==--

