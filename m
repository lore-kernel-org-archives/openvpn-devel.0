Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E9FA606A31D
	for <openvpn-devel@archiver.kernel.org>; Wed,  9 Dec 2026 18:21:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=X0WyzlW9;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Rr62oXdi;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=I3dZH8N0;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=AEtdd4DO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=kZHB7RtI/0ZluhFCMtDSAoyQcnimTIzR6FNaxIfh5B4=; b=X0WyzlW9np0nF+DgwnwBty1Ry7
	PIeMBgN6SJHzWqRaxeW26ry62BWBllN4sU0WqGbugqaVByxNpvEvyl7oba49uLM+DfTQlmo3FaSMN
	Ye28q6ndQCVUrHKWN/0/dYXmOsY/t2qGOE4WESMsqQwGMxNdTHIUH8DSqbE2DLmeIf/k=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xbMIc-000000001tc-1uDW;
	Wed, 09 Dec 2026 18:21:54 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xbMIZ-000000001tU-2YWb
 for openvpn-devel@lists.sourceforge.net;
 Wed, 09 Dec 2026 18:21:51 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=f6zbuW5or2ss9KhuGcfR1ecQ3wEfNvCOpB3qB0SO+vY=; b=Rr62oXdiUO4ajr0k36/UqrCoIg
 PJOKP6U8XIjJsFJpbI8q/7X4NmO1/gLD69KPC2s9lb8KKZSGOyiSPqLUH4e1SvUzsUl+2St9MYBn5
 dfySEukqDIbnPGvuJh5IU5dXTTKhoCm28NwcFIsauevxDRm/ey+xt9/VfBVgojgTCER8=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=f6zbuW5or2ss9KhuGcfR1ecQ3wEfNvCOpB3qB0SO+vY=; b=I3dZH8N0z7887P9R4LcjytLby+
 6Cop5/A6aZADUb/P0lawFQhQSWtZcJk19cDsZQnHoAoIcXiCFAHfVWf09M4YkWoKEEsTQ1hixww0F
 DD890dzm8pxqzeIQMM4TUMjDCxs1gan2qQAfBKTesL+HqBM7LDsSQVBL2bF2EKA5/A50=;
Received: from mail-wm1-f51.google.com ([209.85.128.51])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xbMIX-000000001q6-1VeZ for openvpn-devel@lists.sourceforge.net;
 Wed, 09 Dec 2026 18:21:51 +0000
Received: by mail-wm1-f51.google.com with SMTP id
 5b1f17b1804b1-4bb64ef5a14so10395355e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 09 Dec 2026 10:21:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796840503; x=1797445303; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=f6zbuW5or2ss9KhuGcfR1ecQ3wEfNvCOpB3qB0SO+vY=;
 b=AEtdd4DOlh+6CL3lZU3ndysu3GKnJGhI+xDRJS/hO/MuUP6bdJJpTGQ41QG0R51kMr
 D1O/AFhGMMTmfyFtfZEuztOCKvKTY73++Vck4YTXzcpYBwTmyArPRkmzm1BosAWvy/QO
 PmI21r94+tDuXGnQLJ4Op8xaoH+1st08smQ8Wac2zi50MUVb0lWg31m5TNUYD7zjfL98
 YbX0gIMI1ZlNJx8F5LINEaNwcctZyu6zJoPHZ/w6AGwoHYSgizJ4PONpRKHzEtVM7jnc
 /7YvNaOAhhE7GoZYIBvumSnMu4ANiJ9LSh7fxDiO7TXff/lV6YsIM3/icrnTEVPinZ/I
 AGHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796840503; x=1797445303;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=f6zbuW5or2ss9KhuGcfR1ecQ3wEfNvCOpB3qB0SO+vY=;
 b=EtaelbqzMQeIbzzSmrav+sw477hf0re+NNGT+amzzm5yxWAAAAhMiJ6Nm8ulhJF0M7
 MytkqaZqQVXhjBGLGTMkgRrtqfIUIWs9gUm4A0YJJvZ3DFNY/XWnh4v9aldH79tdMMqK
 7s/1/sx7oPgm89Jf9AadtVLGAezaM9yCYRIHLC/EjW98khBpw6TiTAsMracI9p0gGS81
 Bw5CsYvXCs/Vl5d9sFcZ0x0ok1XN9HyeJSAhfR66Vp1m7Wa4NpJpdEF3Zqa4JmGfLPwk
 i2YVvG2XRn6iHEE/nLh4sF4hvrBNHDJhFL1/f63qp6wWP51wNT+6P5dVbXuztxfOsJo/
 lePQ==
X-Gm-Message-State: APuU4Z9lc/nGnsOz9nBwpm0dgtL1zKkGPgOs6zIi9dFtyBdXl1CDPT7f
 KOWJLbux0ANeIqs7rFXUIjhxRalcxyjdUFr6LsP57nXUvcAJXakb1cx+HDR9VgGiPWDJAzaGb7Z
 CJkfmI34ng1MCmhBZr9dY4tMIfJr0roiXHbhMVr//Ybzz0jty6wU3H+C+4gGhb3KUHGt2
X-Gm-Gg: AZFdTZcX81dw8thY5llRDm4Q1uTDDiwhTvlEMohoFVQFBYUBizUKelIRVXmshcmeEpJ
 MtrQSfYVzB/cN1AAu+908rO13bSmVJxv9Xyou2PheVl69cjcOjSifWxfaEMkSVO84gclqJQu6Py
 5sq624EWI1al2qiDe3KTSjyMcKI7eDe1ma0p0Mat/8XaBmU3G1L3wtEijVv/Uy4nuSQpT4lpZFp
 PpHXvK49UEM5ByN/hMc+TbvH4CoGHqte7dzCcGaU8EKBr0rWiQ7X1azAiOJAULvChusCgFXnh72
 W7Jcr8OPv8SNOPiSgz7PH4pX7PM1u3FVFHN78Sxr2qQNWT7C7Vk7oy3S6H10U0OIcS85lxofqnv
 on/NfgLe9LbbAi6zG2+jixdsqfLiiRWD2zj5orbbOq1sOEdhUa4kwBxEaEYiDXY5TxUVY9lQssv
 GRN1/FC6L8wpK+wp7e5UxfbqhOLaSUkU3oslir6s3zhROiNeBSTE/XAJfTqwko7hc7vez2AahuR
 Bxq1xh+Qb78YxDBf0EnjRQALhq7jNv+z1tr7p7CoAqjhAhyxKhptl4x9FcNuZ9EvYfLV/tSEj56
 Mfpf/cIQF1SIM1qFk0lybm9ay2KKaobsVmFpjtCyeF3sWyXY+Fpar/kK9LjRO+/+L957k2Ss0Df
 23aTfdnlg/KluZ8o2uTgL2ZApqpx1/Op/kGPO60iM3wj5M1Cf/+8Fofgh8Q84OEXa2+EeckObIc
 RtOP+205v5pvjuuQ==
X-Received: by 2002:a05:600c:474e:b0:4bb:8508:7fb3 with SMTP id
 5b1f17b1804b1-4bc0ed0c5f6mr66082525e9.11.1796840502455; 
 Wed, 09 Dec 2026 10:21:42 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc1a019f69sm4389075e9.6.2026.12.09.10.21.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 10:21:42 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 9 Dec 2026 18:21:40 +0000
To: Lev Stipakov <lstipakov@gmail.com>, Ralf Lici <ralf@mandelbit.com>,
 =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>,
 Arne Schwabe <arne-openvpn@rfc2549.org>,
 Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 27
X-Gerrit-Change-Id: If04ce09d4c353f5384c0c48f48f63e05869a373f
X-Gerrit-Change-Number: 1745
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/1745?usp=email>
X-Gerrit-Commit: b5318231c27de6ffbf9e85c4d800f06137f0883a
In-Reply-To: <gerrit.1782719911000.If04ce09d4c353f5384c0c48f48f63e05869a373f@gerrit.openvpn.net>
References: <gerrit.1782719911000.If04ce09d4c353f5384c0c48f48f63e05869a373f@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzgyNzE5OTExMDAwLklmMDRjZTA5ZDRjMzUzZjUzODRjMGM0OGY0OGY2M2UwNTg2OWEzNzNmQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <2910fe156a4149bf71ffb59a699a9843ca912b7b-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xbMIX-000000001q6-1VeZ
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
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============0778546240929230519=="
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============0778546240929230519==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="UY2BjrWpGRg="; charset=UTF-8

--UY2BjrWpGRg=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has uploaded a new patch set (#27) to the change originally cr=
eated by Lev Stipakov=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1745?=
usp=3Demail )

The following approvals got outdated and were removed:
Code-=
Review+2 by R=C4=83zvan Cojocaru


Change subject: probe: Add client probe =
reply parser
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=


probe: Add client probe reply parser

Add probe_reply_find(), the client-=
side counterpart of
probe_request_find(): it scans a received P_CONTROL_V2 =
message for the
probe reply TLV, skipping other and future TLV types that a=
re marked
optional=2E The reply's request_id names the probe it answers, wi=
th which
the client matches the reply to its probe=2E

Exercised by unit te=
sts; the client probe path calls it in a follow-up=2E

Change-Id: If04ce09d=
4c353f5384c0c48f48f63e05869a373f
Signed-off-by: Lev Stipakov <lev@openvpn=
=2Enet>
Acked-by: Razvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit URL: https=
://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1745
Message-Id: <20261208104244=2E55=
76-1-gert@greenie=2Emuc=2Ede>
URL: https://lore=2Ekernel=2Eorg/openvpn-deve=
l/20261208104244=2E5576-1-gert@greenie=2Emuc=2Ede
Signed-off-by: Gert Doeri=
ng <gert@greenie=2Emuc=2Ede>
---
M src/openvpn/probe=2Ec
M src/openvpn/prob=
e=2Eh
M tests/unit_tests/openvpn/test_pkt=2Ec
M tests/unit_tests/openvpn/te=
st_probe=2Ec
M tests/unit_tests/openvpn/test_probe=2Eh
5 files changed, 147=
 insertions(+), 1 deletion(-)


  git pull ssh://gerrit=2Eopenvpn=2Enet:294=
18/openvpn refs/changes/45/1745/27

diff --git a/src/openvpn/probe=2Ec b/sr=
c/openvpn/probe=2Ec
index b59c654=2E=2E27de23a 100644
--- a/src/openvpn/pro=
be=2Ec
+++ b/src/openvpn/probe=2Ec
@@ -102,6 +102,14 @@
 }
 
 bool
+probe_r=
eply_find(struct buffer *payload, struct probe_reply *reply)
+{
+    struct=
 buffer value;
+    return ctrl_msg_find_tlv(payload, TLV_TYPE_PROBE_REPLY,=
 &value)
+           && probe_reply_read(&value, reply);
+}
+
+bool
 probe_=
timestamp_in_window(uint64_t probe_ts, uint64_t now, uint64_t window_secs)
=
 {
     /* both clocks are unsigned and either may be ahead, so subtract th=
e
diff --git a/src/openvpn/probe=2Eh b/src/openvpn/probe=2Eh
index 0918d4c=
=2E=2E901ebd9 100644
--- a/src/openvpn/probe=2Eh
+++ b/src/openvpn/probe=2E=
h
@@ -153,6 +153,20 @@
 bool probe_request_find(struct buffer *payload, str=
uct probe_request *req);
 
 /**
+ * Find the probe reply TLV in the payload=
 of a received P_CONTROL_V2 message
+ * and parse it; the client-side count=
erpart of probe_request_find(), with the
+ * same handling of the other TLV=
 types=2E
+ *
+ * The request_id of the reply names the probe it answers, w=
hich is how the
+ * client tells apart the replies to the probes it has out=
standing=2E
+ *
+ * @param payload  the message payload, positioned at the =
first TLV
+ * @param reply    filled with the probe reply on success
+ * @r=
eturn true if the payload holds exactly one well-formed probe reply
+ */
+b=
ool probe_reply_find(struct buffer *payload, struct probe_reply *reply);
+
=
+/**
  * Is the timestamp of a probe request close enough to our own clock?=

  *
  * This is how a server bounds the age of the requests it answers, an=
d with it
diff --git a/tests/unit_tests/openvpn/test_pkt=2Ec b/tests/unit_t=
ests/openvpn/test_pkt=2Ec
index 8496993=2E=2Ecfb3a3b 100644
--- a/tests/uni=
t_tests/openvpn/test_pkt=2Ec
+++ b/tests/unit_tests/openvpn/test_pkt=2Ec
@@=
 -982,7 +982,12 @@
         cmocka_unit_test(test_probe_timestamp_in_window=
),
         cmocka_unit_test(test_probe_request_check_valid),
         cmoc=
ka_unit_test(test_probe_request_check_stale),
-        cmocka_unit_test(tes=
t_probe_request_check_no_request)
+        cmocka_unit_test(test_probe_requ=
est_check_no_request),
+        cmocka_unit_test(test_probe_reply_find),
+ =
       cmocka_unit_test(test_probe_reply_find_skips_unknown),
+        cmoc=
ka_unit_test(test_probe_reply_find_rejects_unknown_mandatory),
+        cmo=
cka_unit_test(test_probe_reply_find_missing),
+        cmocka_unit_test(tes=
t_probe_reply_find_request_tlv)
     };
 
     return cmocka_run_group_test=
s_name("pkt tests", tests, NULL, NULL);
diff --git a/tests/unit_tests/openv=
pn/test_probe=2Ec b/tests/unit_tests/openvpn/test_probe=2Ec
index 1c6d2c1=
=2E=2Ed1272117 100644
--- a/tests/unit_tests/openvpn/test_probe=2Ec
+++ b/t=
ests/unit_tests/openvpn/test_probe=2Ec
@@ -599,3 +599,112 @@
 
     gc_free=
(&gc);
 }
+
+/* A payload of just a probe reply is found by the client scan=
, with all
+ * fields surviving=2E */
+void
+test_probe_reply_find(void **s=
tate)
+{
+    struct gc_arena gc =3D gc_new();
+    struct buffer buf =3D a=
lloc_buf_gc(128, &gc);
+
+    const struct probe_reply in =3D {
+        =
=2Erequest_id =3D 0xdeadbeefcafef00dULL,
+        =2Epriority =3D 5,
+     =
   =2Eweight =3D 50,
+        =2Emax_latency_diff =3D 25,
+        =2Econne=
ct_lifetime =3D 120,
+        =2Eflags =3D PROBE_REPLY_FLAG_RESEND_WKC,
+  =
  };
+    assert_true(probe_reply_write(&buf, &in));
+
+    struct probe_re=
ply out =3D { 0 };
+    assert_true(probe_reply_find(&buf, &out));
+    ass=
ert_true(out=2Erequest_id =3D=3D in=2Erequest_id);
+    assert_int_equal(ou=
t=2Epriority, in=2Epriority);
+    assert_int_equal(out=2Eweight, in=2Eweig=
ht);
+    assert_int_equal(out=2Emax_latency_diff, in=2Emax_latency_diff);
=
+    assert_int_equal(out=2Econnect_lifetime, in=2Econnect_lifetime);
+    =
assert_int_equal(out=2Eflags, in=2Eflags);
+
+    gc_free(&gc);
+}
+
+/* A =
TLV of another type that is marked optional is skipped, so the reply is
+ *=
 still found behind one=2E */
+void
+test_probe_reply_find_skips_unknown(vo=
id **state)
+{
+    struct gc_arena gc =3D gc_new();
+    struct buffer buf=
 =3D alloc_buf_gc(128, &gc);
+
+    assert_true(ctrl_msg_tlv_write_header(&=
buf, 0x7ff, true, 4));
+    assert_true(buf_write_u32(&buf, 0xabad1dea));
+=
    const struct probe_reply in =3D { =2Epriority =3D 7 };
+    assert_true=
(probe_reply_write(&buf, &in));
+
+    struct probe_reply out =3D { 0 };
+ =
   assert_true(probe_reply_find(&buf, &out));
+    assert_int_equal(out=2Ep=
riority, 7);
+
+    gc_free(&gc);
+}
+
+/* As on the request side, a TLV we=
 do not know that is not marked optional
+ * rejects the message whether it=
 comes before or after the reply=2E */
+void
+test_probe_reply_find_rejects=
_unknown_mandatory(void **state)
+{
+    struct gc_arena gc =3D gc_new();
+=
    const struct probe_reply in =3D { =2Epriority =3D 7 };
+
+    struct bu=
ffer before =3D alloc_buf_gc(128, &gc);
+    assert_true(ctrl_msg_tlv_write=
_header(&before, 0x7ff, false, 4));
+    assert_true(buf_write_u32(&before,=
 0xabad1dea));
+    assert_true(probe_reply_write(&before, &in));
+
+    st=
ruct buffer after =3D alloc_buf_gc(128, &gc);
+    assert_true(probe_reply_=
write(&after, &in));
+    assert_true(ctrl_msg_tlv_write_header(&after, 0x7=
ff, false, 4));
+    assert_true(buf_write_u32(&after, 0xabad1dea));
+
+   =
 struct probe_reply out =3D { 0 };
+    assert_false(probe_reply_find(&befo=
re, &out));
+    assert_false(probe_reply_find(&after, &out));
+
+    gc_fr=
ee(&gc);
+}
+
+/* A payload that holds no probe reply at all=2E */
+void
+t=
est_probe_reply_find_missing(void **state)
+{
+    struct gc_arena gc =3D g=
c_new();
+    struct buffer buf =3D alloc_buf_gc(128, &gc);
+
+    assert_t=
rue(ctrl_msg_tlv_write_header(&buf, 0x7ff, true, 4));
+    assert_true(buf_=
write_u32(&buf, 0));
+
+    struct probe_reply out =3D { 0 };
+    assert_f=
alse(probe_reply_find(&buf, &out));
+
+    gc_free(&gc);
+}
+
+/* A probe r=
equest is not a probe reply: a client handed one must not take it
+ * for a=
n answer=2E The request TLV is mandatory, so it rejects the message
+ * rat=
her than being skipped=2E */
+void
+test_probe_reply_find_request_tlv(void =
**state)
+{
+    struct gc_arena gc =3D gc_new();
+    struct buffer buf =
=3D alloc_buf_gc(128, &gc);
+
+    const struct probe_request in =3D { =2Er=
equest_id =3D 42 };
+    assert_true(probe_request_write(&buf, &in));
+
+  =
  struct probe_reply out =3D { 0 };
+    assert_false(probe_reply_find(&buf=
, &out));
+
+    gc_free(&gc);
+}
diff --git a/tests/unit_tests/openvpn/tes=
t_probe=2Eh b/tests/unit_tests/openvpn/test_probe=2Eh
index 941bf99=2E=2E52=
864cc 100644
--- a/tests/unit_tests/openvpn/test_probe=2Eh
+++ b/tests/unit=
_tests/openvpn/test_probe=2Eh
@@ -69,4 +69,14 @@
 
 void test_probe_request=
_check_no_request(void **state);
 
+void test_probe_reply_find(void **state=
);
+
+void test_probe_reply_find_skips_unknown(void **state);
+
+void test_=
probe_reply_find_rejects_unknown_mandatory(void **state);
+
+void test_prob=
e_reply_find_missing(void **state);
+
+void test_probe_reply_find_request_t=
lv(void **state);
+
 #endif

-- 
To view, visit https://gerrit=2Eopenvpn=2E=
net/c/openvpn/+/1745?usp=3Demail
To unsubscribe, or for help writing mail f=
ilters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-M=
essageType: newpatchset
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerri=
t-Change-Id: If04ce09d4c353f5384c0c48f48f63e05869a373f
Gerrit-Change-Number=
: 1745
Gerrit-PatchSet: 27
Gerrit-Owner: Lev Stipakov <lstipakov@gmail=2Eco=
m>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Review=
er: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: Ralf Lici =
<ralf@mandelbit=2Ecom>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mailb=
ox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet=
>

--UY2BjrWpGRg=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>uploaded patch set #27</strong> to the change originally created by Lev=
 Stipakov=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/17=
45?usp=3Demail">View Change</a></p><p>The following approvals got outdated =
and were removed:
Code-Review+2 by R=C4=83zvan Cojocaru</p><pre class=3D"bl=
ocks" style=3D"font-family: monospace,monospace; white-space: pre-wrap;">pr=
obe: Add client probe reply parser<br><br>Add probe_reply_find(), the clien=
t-side counterpart of<br>probe_request_find(): it scans a received P_CONTRO=
L_V2 message for the<br>probe reply TLV, skipping other and future TLV type=
s that are marked<br>optional=2E The reply&#39;s request_id names the probe=
 it answers, with which<br>the client matches the reply to its probe=2E<br>=
<br>Exercised by unit tests; the client probe path calls it in a follow-up=
=2E<br><br>Change-Id: If04ce09d4c353f5384c0c48f48f63e05869a373f<br>Signed-o=
ff-by: Lev Stipakov &lt;lev@openvpn=2Enet&gt;<br>Acked-by: Razvan Cojocaru =
&lt;razvanc@mailbox=2Eorg&gt;<br>Gerrit URL: https://gerrit=2Eopenvpn=2Enet=
/c/openvpn/+/1745<br>Message-Id: &lt;20261208104244=2E5576-1-gert@greenie=
=2Emuc=2Ede&gt;<br>URL: https://lore=2Ekernel=2Eorg/openvpn-devel/202612081=
04244=2E5576-1-gert@greenie=2Emuc=2Ede<br>Signed-off-by: Gert Doering &lt;g=
ert@greenie=2Emuc=2Ede&gt;<br>---<br>M src/openvpn/probe=2Ec<br>M src/openv=
pn/probe=2Eh<br>M tests/unit_tests/openvpn/test_pkt=2Ec<br>M tests/unit_tes=
ts/openvpn/test_probe=2Ec<br>M tests/unit_tests/openvpn/test_probe=2Eh<br>5=
 files changed, 147 insertions(+), 1 deletion(-)<br><br></pre><pre class=3D=
"blocks" style=3D"font-family: monospace,monospace; white-space: pre-wrap;"=
>git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/45/1745/2=
7</pre><pre style=3D"font-family: monospace,monospace; white-space: pre-wra=
p;"><span>diff --git a/src/openvpn/probe=2Ec b/src/openvpn/probe=2Ec</span>=
<br><span>index b59c654=2E=2E27de23a 100644</span><br><span>--- a/src/openv=
pn/probe=2Ec</span><br><span>+++ b/src/openvpn/probe=2Ec</span><br><span>@@=
 -102,6 +102,14 @@</span><br><span> }</span><br><span> </span><br><span> bo=
ol</span><br><span style=3D"color: hsl(120, 100%, 40%);">+probe_reply_find(=
struct buffer *payload, struct probe_reply *reply)</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    struct buffer value;</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    return ctrl_msg_find_tlv(payload, TLV_TYPE_PROBE_REPL=
Y, &amp;value)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
      &amp;&amp; probe_reply_read(&amp;value, reply);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+boo=
l</span><br><span> probe_timestamp_in_window(uint64_t probe_ts, uint64_t no=
w, uint64_t window_secs)</span><br><span> {</span><br><span>     /* both cl=
ocks are unsigned and either may be ahead, so subtract the</span><br><span>=
diff --git a/src/openvpn/probe=2Eh b/src/openvpn/probe=2Eh</span><br><span>=
index 0918d4c=2E=2E901ebd9 100644</span><br><span>--- a/src/openvpn/probe=
=2Eh</span><br><span>+++ b/src/openvpn/probe=2Eh</span><br><span>@@ -153,6 =
+153,20 @@</span><br><span> bool probe_request_find(struct buffer *payload,=
 struct probe_request *req);</span><br><span> </span><br><span> /**</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+ * Find the probe reply TLV=
 in the payload of a received P_CONTROL_V2 message</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+ * and parse it; the client-side counterpart=
 of probe_request_find(), with the</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+ * same handling of the other TLV types=2E</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+ * The request_id of the reply names the probe it answ=
ers, which is how the</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+ * client tells apart the replies to the probes it has outstanding=2E</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+ * @param payload  the message payload, =
positioned at the first TLV</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+ * @param reply    filled with the probe reply on success</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+ * @return true if the payloa=
d holds exactly one well-formed probe reply</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+ */</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+bool probe_reply_find(struct buffer *payload, struct probe_reply *r=
eply);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+/**</span><br><span>  * Is the t=
imestamp of a probe request close enough to our own clock?</span><br><span>=
  *</span><br><span>  * This is how a server bounds the age of the requests=
 it answers, and with it</span><br><span>diff --git a/tests/unit_tests/open=
vpn/test_pkt=2Ec b/tests/unit_tests/openvpn/test_pkt=2Ec</span><br><span>in=
dex 8496993=2E=2Ecfb3a3b 100644</span><br><span>--- a/tests/unit_tests/open=
vpn/test_pkt=2Ec</span><br><span>+++ b/tests/unit_tests/openvpn/test_pkt=2E=
c</span><br><span>@@ -982,7 +982,12 @@</span><br><span>         cmocka_unit=
_test(test_probe_timestamp_in_window),</span><br><span>         cmocka_unit=
_test(test_probe_request_check_valid),</span><br><span>         cmocka_unit=
_test(test_probe_request_check_stale),</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-        cmocka_unit_test(test_probe_request_check_no_reque=
st)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        cmocka_u=
nit_test(test_probe_request_check_no_request),</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+        cmocka_unit_test(test_probe_reply_find),=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        cmocka_unit=
_test(test_probe_reply_find_skips_unknown),</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+        cmocka_unit_test(test_probe_reply_find_reje=
cts_unknown_mandatory),</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+        cmocka_unit_test(test_probe_reply_find_missing),</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+        cmocka_unit_test(test_prob=
e_reply_find_request_tlv)</span><br><span>     };</span><br><span> </span><=
br><span>     return cmocka_run_group_tests_name(&quot;pkt tests&quot;, tes=
ts, NULL, NULL);</span><br><span>diff --git a/tests/unit_tests/openvpn/test=
_probe=2Ec b/tests/unit_tests/openvpn/test_probe=2Ec</span><br><span>index =
1c6d2c1=2E=2Ed1272117 100644</span><br><span>--- a/tests/unit_tests/openvpn=
/test_probe=2Ec</span><br><span>+++ b/tests/unit_tests/openvpn/test_probe=
=2Ec</span><br><span>@@ -599,3 +599,112 @@</span><br><span> </span><br><spa=
n>     gc_free(&amp;gc);</span><br><span> }</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+/* A payload of just a probe reply is found by the client scan, with a=
ll</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * fields survivi=
ng=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+void</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+test_probe_reply_find(void=
 **state)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    struct gc_arena gc =3D g=
c_new();</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct =
buffer buf =3D alloc_buf_gc(128, &amp;gc);</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    const struct probe_reply in =3D {</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+        =2Erequest_id =3D 0xdeadbeefcafef00dULL,</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+        =2Epriority =3D =
5,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =2Eweight=
 =3D 50,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =2E=
max_latency_diff =3D 25,</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+        =2Econnect_lifetime =3D 120,</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+        =2Eflags =3D PROBE_REPLY_FLAG_RESEND_WKC,</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    };</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    assert_true(probe_reply_write(&a=
mp;buf, &amp;in));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct probe_rep=
ly out =3D { 0 };</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  assert_true(probe_reply_find(&amp;buf, &amp;out));</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    assert_true(out=2Erequest_id =3D=3D i=
n=2Erequest_id);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 assert_int_equal(out=2Epriority, in=2Epriority);</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    assert_int_equal(out=2Eweight, in=2Eweigh=
t);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_e=
qual(out=2Emax_latency_diff, in=2Emax_latency_diff);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(out=2Econnect_lifeti=
me, in=2Econnect_lifetime);</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    assert_int_equal(out=2Eflags, in=2Eflags);</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    gc_free(&amp;gc);</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* A TLV of another=
 type that is marked optional is skipped, so the reply is</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+ * still found behind one=2E */</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+void</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+test_probe_reply_find_skips_unknown(void=
 **state)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    struct gc_arena gc =3D g=
c_new();</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct =
buffer buf =3D alloc_buf_gc(128, &amp;gc);</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    assert_true(ctrl_msg_tlv_write_header(&amp;buf, 0x7ff, true, 4));</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_true(buf_w=
rite_u32(&amp;buf, 0xabad1dea));</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    const struct probe_reply in =3D { =2Epriority =3D 7 };</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_true(probe_r=
eply_write(&amp;buf, &amp;in));</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    str=
uct probe_reply out =3D { 0 };</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    assert_true(probe_reply_find(&amp;buf, &amp;out));</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(out=2Epr=
iority, 7);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    gc_free(&amp;gc);</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+/* As on the request side, a TLV we do not know that is not =
marked optional</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * r=
ejects the message whether it comes before or after the reply=2E */</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+void</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+test_probe_reply_find_rejects_unknown_man=
datory(void **state)</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct gc_are=
na gc =3D gc_new();</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    const struct probe_reply in =3D { =2Epriority =3D 7 };</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    struct buffer before =3D alloc_buf_gc(128, &amp;gc)=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_true(ct=
rl_msg_tlv_write_header(&amp;before, 0x7ff, false, 4));</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    assert_true(buf_write_u32(&amp;befo=
re, 0xabad1dea));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  assert_true(probe_reply_write(&amp;before, &amp;in));</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    struct buffer after =3D alloc_buf_gc(128, &amp;gc);</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_true(probe_=
reply_write(&amp;after, &amp;in));</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    assert_true(ctrl_msg_tlv_write_header(&amp;after, 0x7ff,=
 false, 4));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    ass=
ert_true(buf_write_u32(&amp;after, 0xabad1dea));</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    struct probe_reply out =3D { 0 };</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    assert_false(probe_reply_find(&amp;before, =
&amp;out));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    asse=
rt_false(probe_reply_find(&amp;after, &amp;out));</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    gc_free(&amp;gc);</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+/* A payload that holds =
no probe reply at all=2E */</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+test_pr=
obe_reply_find_missing(void **state)</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   struct gc_arena gc =3D gc_new();</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    struct buffer buf =3D alloc_buf_gc(128, &amp;gc);</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    assert_true(ctrl_msg_tlv_write_header(&a=
mp;buf, 0x7ff, true, 4));</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    assert_true(buf_write_u32(&amp;buf, 0));</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    struct probe_reply out =3D { 0 };</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    assert_false(probe_reply_find(&amp;buf, &=
amp;out));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    gc_free(&amp;gc);</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+/* A probe request is not a probe reply: a client handed one mu=
st not take it</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * fo=
r an answer=2E The request TLV is mandatory, so it rejects the message</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+ * rather than being ski=
pped=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+void</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+test_probe_reply_find_re=
quest_tlv(void **state)</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct gc_=
arena gc =3D gc_new();</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    struct buffer buf =3D alloc_buf_gc(128, &amp;gc);</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    const struct probe_request in =3D { =2Erequest_id =3D=
 42 };</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_tr=
ue(probe_request_write(&amp;buf, &amp;in));</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    struct probe_reply out =3D { 0 };</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    assert_false(probe_reply_find(&amp;buf, &amp;out=
));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    gc_free(&amp;gc);</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span>diff --git a/te=
sts/unit_tests/openvpn/test_probe=2Eh b/tests/unit_tests/openvpn/test_probe=
=2Eh</span><br><span>index 941bf99=2E=2E52864cc 100644</span><br><span>--- =
a/tests/unit_tests/openvpn/test_probe=2Eh</span><br><span>+++ b/tests/unit_=
tests/openvpn/test_probe=2Eh</span><br><span>@@ -69,4 +69,14 @@</span><br><=
span> </span><br><span> void test_probe_request_check_no_request(void **sta=
te);</span><br><span> </span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+void test_probe_reply_find(void **state);</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+void test_probe_reply_find_skips_unknown(void **state);</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+void test_probe_reply_find_rejects_unknown_mandatory=
(void **state);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+void test_probe_reply_f=
ind_missing(void **state);</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+void test_pr=
obe_reply_find_request_tlv(void **state);</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+</span><br><span> #endif</span><br></pre><p>To view, =
visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1745?usp=3Demai=
l">change 1745</a>=2E To unsubscribe, or for help writing mail filters, vis=
it <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings=
</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><di=
v itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"=
><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/=
1745?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div><=
/div>

<div style=3D"display:none"> Gerrit-MessageType: newpatchset </div>
=
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"d=
isplay:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Ger=
rit-Change-Id: If04ce09d4c353f5384c0c48f48f63e05869a373f </div>
<div style=
=3D"display:none"> Gerrit-Change-Number: 1745 </div>
<div style=3D"display:=
none"> Gerrit-PatchSet: 27 </div>
<div style=3D"display:none"> Gerrit-Owner=
: Lev Stipakov &lt;lstipakov@gmail=2Ecom&gt; </div>
<div style=3D"display:n=
one"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </di=
v>
<div style=3D"display:none"> Gerrit-Reviewer: Frank Lichtenheld &lt;fran=
k@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer=
: Ralf Lici &lt;ralf@mandelbit=2Ecom&gt; </div>
<div style=3D"display:none"=
> Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div=
>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@l=
ists=2Esourceforge=2Enet&gt; </div>

</body></html>
--UY2BjrWpGRg=--


--===============0778546240929230519==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============0778546240929230519==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============0778546240929230519==--

