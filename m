Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51E2B606A31A
	for <openvpn-devel@archiver.kernel.org>; Wed,  2 Dec 2026 13:00:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=cGob/SNK;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=FNjFedf8;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=G2Sh/7rb;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=dzC8mwFV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=J5OdlJKM70wBVH//xgcnh8nLHmolpQou7vn9u/3piLA=; b=cGob/SNKgldHbij5qh2Wk1nX/d
	6i7nPeuOOp8k4KW3BuisvhJyjWUBXESTZnqEHe/Sz7wywnHHPj+sTroFKHMaxb/ZKu6wsBeAPvi7R
	wpK8VL1KCefSPlqex5Bawu4q+e3jxZkpKOEV+HguQ5M7hnb1Zz746b0pM8F1BI5+wsjA=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xYjwt-000000007H7-13sj;
	Wed, 02 Dec 2026 13:00:39 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xYjws-000000007H1-2Bc4
 for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 13:00:38 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Y/rvlgdGSX4PwrWO1KdJFMemlTkXbrxsUFOMursMKag=; b=FNjFedf8Qv2TrOPjY1QdV278Em
 3kXf+mywBhKYC44X3Tum6MSw9eY/jycHUEYId6/qP5a2qiuj3wrpsx/2F4NZFpy4Irj+gHFjK0ruL
 Vj7hMPcacvblVs+NdirmbzjjYrqGl9M1PFicGMA9LbLArqCZdpdxUulsWfjSDPDiBgRQ=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Y/rvlgdGSX4PwrWO1KdJFMemlTkXbrxsUFOMursMKag=; b=G2Sh/7rbVf4j3Rl8NWC6X/+9Xv
 DOYeFOF6Tmlm38IVSeD36PEGA+C5IJICpazX4e2TcJaCK5mV3w9jqmFcJjknnb6gqNRHUcJAVSfWR
 AfQmtM/LHBLyCaHdgQiki89UZEak6XolVeIOF/fE3IjGtzT9cMMuhv6v/GaXuxbr8jOg=;
Received: from mail-wr1-f47.google.com ([209.85.221.47])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xYjwq-000000007rT-2tFV for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 13:00:38 +0000
Received: by mail-wr1-f47.google.com with SMTP id
 ffacd0b85a97d-491971ac844so11348182f8f.2
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 02 Dec 2026 05:00:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796216430; x=1796821230; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=Y/rvlgdGSX4PwrWO1KdJFMemlTkXbrxsUFOMursMKag=;
 b=dzC8mwFVYir5nobOOU1SoNa9ohb1+uRfV1Q6p30uo/N7uNT/XGwZ6LjEplY2hzWPfk
 Pxbtg21xVNxPVdGSj9tI7yHtkwtB2Q1ddJ/rVsjiP8nqe8n70nirt4S9idpJWaDEeHd4
 Lg41/2OFQ9W37mKMJnJr3I7vsBiMEjIHU1wgYElgAiH3phC8Xv3uOLFC3cXjdbcPRhOW
 LPoFPY3Dzyk9RvpGLeMpajiRdH/CCnX2Ef1AEJ0OlPo7LIdwBNCCT1eVpAOBUbotpeSG
 tFOQpXHjBEAc3vKk6L0by5zAxt7QyJJrYaaNbbJKva2uX7ToK38nlu+GLIy1ZokvmidU
 wyvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796216430; x=1796821230;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=Y/rvlgdGSX4PwrWO1KdJFMemlTkXbrxsUFOMursMKag=;
 b=KvsVOqX18u7O6khDm207NUwt598gEmsBcxC3vSspV/YiJ0l2KvloYvkor6M1erYd3b
 JCz28aR0soNs4C2DAkZTg2cq8pttqa1FiMIN8mwP1mS0nSIqweI+fhEz+oPDD0m7Yetg
 qrwkY5ZWXLIfBkCprne1S+MfdKRbqAr9vyVIGHCD8sdR8BxSNQhQ3UF9USiypIXydMcD
 Gsaui0k2YjtFd4zqZnD28ZLwJiwVT6khy6XAHNGZsCrfldvAOMMkvIQ3kCS5/BNGMoLq
 qchBvGTNnO+BH/Fo8dlJq0BswX0yywpsPP0H62NxiA11asDlD+WXdil7sILONnyVFaPW
 Hpyw==
X-Gm-Message-State: APuU4Z/I1j1POUAFxk5ym3pAOgaxf8c7Gw0oAjMTMvsRxSvdTm5BknF6
 tvlhABwiqY28OT+YOF32ZAJDeDqCzoMPAz2I51MrsISHOGncOUIR7CblUptTFL8vwYPkm99rxiP
 ImgnmttUPE9+azzIuja6eIA5Ix4fnsKhW8G88fuXL4hjp0M3W/n5AN17j0eKaCHWSPgk/RJvWY5
 H0Whpjew==
X-Gm-Gg: AZFdTZcCrHk6ugLCAkQAZ+h+HNlIZQhhw02/8qShosDoTERBXpujUED7xSIQYhhBDMp
 hNuC3XQ9Z6gO+tPL1g7OFu+XNpuK7JeWqdxx31rghFVORgphFEijCGQdN4NyEYO24Mga7+iB18d
 RT0w3Mx2ELRcCEahmde3NJGkEGmTk8ezCQ+4yflQBcQq9uVcCE9UBkpYfD8XxpRGPxqQWMgmVwV
 FuAckLIEkPI7MwKslUTE5rgehVuh81NNf4BdhidyEBvnBe0mCYqi32r1RNBoeIC3huOTCIXKHZt
 B1lw0BtXhRj3/N+SJAvQAjs1Rtl8b8wlcG7/a/bRnzYniwuh8HNuBxOZCIRhxhIH/NyzNaJ4v+h
 ETBTn2KcTgbP6mCkOQN6M4Oj2SOiEvc/Z+8tnvfJSTCRqDwh5ToaXj81wMEC2e+/QEEnU8AgNxD
 T2dec+F/z+mU+9b4uPU98FS+b/uLKYib939LscWxMiSBZsrADJ7S6JRD3q31Uh2vH5l7YD/yOgQ
 zpZ1u6OVSU+4qf1SI+zBgq1XTS37qsdDZMuqkNf3ncEdixz2igu6fMyMtPIjt0nglL9gPcjTaN+
 RDwQWuLav+MDcC6sgGZNX9+SCOaFtBUmynIZ7s/cJYx9TXTygPbL8pTgugRxQkooXbAZsf/c7Hr
 bmbMOYQFGklJ05mhpDA01JZsOg88/4+epueRApEvXOFWH/0IRtWkvrg6vtCI/na0wmXJBayUWkX
 mOLZWO94BZbx2zUx4=
X-Received: by 2002:a05:600c:3f0a:b0:4a5:75d2:c104 with SMTP id
 5b1f17b1804b1-4bb8880cde7mr795058425e9.22.1796216429574; 
 Wed, 02 Dec 2026 05:00:29 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb884b8429sm1727930175e9.14.2026.12.02.05.00.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 05:00:29 -0800 (PST)
X-Google-Original-From: "Lev Stipakov (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 2 Dec 2026 13:00:26 +0000
To: Ralf Lici <ralf@mandelbit.com>, Arne Schwabe <arne-openvpn@rfc2549.org>,
 Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 22
X-Gerrit-Change-Id: If04ce09d4c353f5384c0c48f48f63e05869a373f
X-Gerrit-Change-Number: 1745
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/1745?usp=email>
X-Gerrit-Commit: a295d8778cbaf30453e91ce7454ee0e20d686ab5
In-Reply-To: <gerrit.1782719911000.If04ce09d4c353f5384c0c48f48f63e05869a373f@gerrit.openvpn.net>
References: <gerrit.1782719911000.If04ce09d4c353f5384c0c48f48f63e05869a373f@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzgyNzE5OTExMDAwLklmMDRjZTA5ZDRjMzUzZjUzODRjMGM0OGY0OGY2M2UwNTg2OWEzNzNmQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <1ca43006f81cd5ddb54dd4185c5f9d4eb1b26c36-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xYjwq-000000007rT-2tFV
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
From: "Lev Stipakov \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: lstipakov@gmail.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, ralf@mandelbit.com, frank@lichtenheld.com
Cc: "Lev Stipakov \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============6643604353601076631=="
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============6643604353601076631==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="pYsPpnJX0cM="; charset=UTF-8

--pYsPpnJX0cM=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Frank Lichtenheld, Lev =
Stipakov, Ralf Lici=2E

Hello Arne Schwabe, Frank Lichtenheld, Ralf Lici, 
=

I'd like you to reexamine a change=2E Please visit

    https://gerrit=2Eo=
penvpn=2Enet/c/openvpn/+/1745?usp=3Demail

to look at the new patch set (#2=
2)=2E


Change subject: probe: Add client probe reply parser
=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

probe: Add client probe r=
eply parser

Add probe_reply_find(), the client-side counterpart of
probe_r=
equest_find(): it scans a received P_CONTROL_V2 message for the
probe reply=
 TLV, skipping other and future TLV types that are marked
optional=2E The r=
eply's request_id names the probe it answers, with which
the client matches=
 the reply to its probe=2E

Exercised by unit tests; the client probe path =
calls it in a follow-up=2E

Change-Id: If04ce09d4c353f5384c0c48f48f63e05869=
a373f
Signed-off-by: Lev Stipakov <lev@openvpn=2Enet>
---
M src/openvpn/pro=
be=2Ec
M src/openvpn/probe=2Eh
M tests/unit_tests/openvpn/test_pkt=2Ec
M te=
sts/unit_tests/openvpn/test_probe=2Ec
M tests/unit_tests/openvpn/test_probe=
=2Eh
5 files changed, 147 insertions(+), 1 deletion(-)


  git pull ssh://g=
errit=2Eopenvpn=2Enet:29418/openvpn refs/changes/45/1745/22

diff --git a/s=
rc/openvpn/probe=2Ec b/src/openvpn/probe=2Ec
index b59c654=2E=2E27de23a 100=
644
--- a/src/openvpn/probe=2Ec
+++ b/src/openvpn/probe=2Ec
@@ -102,6 +102,=
14 @@
 }
 
 bool
+probe_reply_find(struct buffer *payload, struct probe_rep=
ly *reply)
+{
+    struct buffer value;
+    return ctrl_msg_find_tlv(paylo=
ad, TLV_TYPE_PROBE_REPLY, &value)
+           && probe_reply_read(&value, r=
eply);
+}
+
+bool
 probe_timestamp_in_window(uint64_t probe_ts, uint64_t no=
w, uint64_t window_secs)
 {
     /* both clocks are unsigned and either may=
 be ahead, so subtract the
diff --git a/src/openvpn/probe=2Eh b/src/openvpn=
/probe=2Eh
index f836416=2E=2E108ef58 100644
--- a/src/openvpn/probe=2Eh
++=
+ b/src/openvpn/probe=2Eh
@@ -153,6 +153,20 @@
 bool probe_request_find(str=
uct buffer *payload, struct probe_request *req);
 
 /**
+ * Find the probe =
reply TLV in the payload of a received P_CONTROL_V2 message
+ * and parse i=
t; the client-side counterpart of probe_request_find(), with the
+ * same h=
andling of the other TLV types=2E
+ *
+ * The request_id of the reply names=
 the probe it answers, which is how the
+ * client tells apart the replies =
to the probes it has outstanding=2E
+ *
+ * @param payload  the message pay=
load, positioned at the first TLV
+ * @param reply    filled with the probe=
 reply on success
+ * @return true if the payload holds exactly one well-fo=
rmed probe reply
+ */
+bool probe_reply_find(struct buffer *payload, struct=
 probe_reply *reply);
+
+/**
  * Is the timestamp of a probe request close =
enough to our own clock?
  *
  * This is how a server bounds the age of the=
 requests it answers, and with it
diff --git a/tests/unit_tests/openvpn/tes=
t_pkt=2Ec b/tests/unit_tests/openvpn/test_pkt=2Ec
index aecac00=2E=2E195873=
6 100644
--- a/tests/unit_tests/openvpn/test_pkt=2Ec
+++ b/tests/unit_tests=
/openvpn/test_pkt=2Ec
@@ -982,7 +982,12 @@
         cmocka_unit_test(test_p=
robe_timestamp_in_window),
         cmocka_unit_test(test_probe_request_che=
ck_valid),
         cmocka_unit_test(test_probe_request_check_stale),
-    =
    cmocka_unit_test(test_probe_request_check_no_request)
+        cmocka_u=
nit_test(test_probe_request_check_no_request),
+        cmocka_unit_test(te=
st_probe_reply_find),
+        cmocka_unit_test(test_probe_reply_find_skips=
_unknown),
+        cmocka_unit_test(test_probe_reply_find_rejects_unknown_=
mandatory),
+        cmocka_unit_test(test_probe_reply_find_missing),
+    =
    cmocka_unit_test(test_probe_reply_find_request_tlv)
     };
 
     retu=
rn cmocka_run_group_tests_name("pkt tests", tests, NULL, NULL);
diff --git =
a/tests/unit_tests/openvpn/test_probe=2Ec b/tests/unit_tests/openvpn/test_p=
robe=2Ec
index 1c6d2c1=2E=2Ed1272117 100644
--- a/tests/unit_tests/openvpn/=
test_probe=2Ec
+++ b/tests/unit_tests/openvpn/test_probe=2Ec
@@ -599,3 +599=
,112 @@
 
     gc_free(&gc);
 }
+
+/* A payload of just a probe reply is fo=
und by the client scan, with all
+ * fields surviving=2E */
+void
+test_pro=
be_reply_find(void **state)
+{
+    struct gc_arena gc =3D gc_new();
+    s=
truct buffer buf =3D alloc_buf_gc(128, &gc);
+
+    const struct probe_repl=
y in =3D {
+        =2Erequest_id =3D 0xdeadbeefcafef00dULL,
+        =2Epr=
iority =3D 5,
+        =2Eweight =3D 50,
+        =2Emax_latency_diff =3D 2=
5,
+        =2Econnect_lifetime =3D 120,
+        =2Eflags =3D PROBE_REPLY_=
FLAG_RESEND_WKC,
+    };
+    assert_true(probe_reply_write(&buf, &in));
+
=
+    struct probe_reply out =3D { 0 };
+    assert_true(probe_reply_find(&b=
uf, &out));
+    assert_true(out=2Erequest_id =3D=3D in=2Erequest_id);
+   =
 assert_int_equal(out=2Epriority, in=2Epriority);
+    assert_int_equal(out=
=2Eweight, in=2Eweight);
+    assert_int_equal(out=2Emax_latency_diff, in=
=2Emax_latency_diff);
+    assert_int_equal(out=2Econnect_lifetime, in=2Eco=
nnect_lifetime);
+    assert_int_equal(out=2Eflags, in=2Eflags);
+
+    gc_=
free(&gc);
+}
+
+/* A TLV of another type that is marked optional is skippe=
d, so the reply is
+ * still found behind one=2E */
+void
+test_probe_reply=
_find_skips_unknown(void **state)
+{
+    struct gc_arena gc =3D gc_new();
=
+    struct buffer buf =3D alloc_buf_gc(128, &gc);
+
+    assert_true(ctrl_=
msg_tlv_write_header(&buf, 0x7ff, true, 4));
+    assert_true(buf_write_u32=
(&buf, 0xabad1dea));
+    const struct probe_reply in =3D { =2Epriority =3D=
 7 };
+    assert_true(probe_reply_write(&buf, &in));
+
+    struct probe_r=
eply out =3D { 0 };
+    assert_true(probe_reply_find(&buf, &out));
+    as=
sert_int_equal(out=2Epriority, 7);
+
+    gc_free(&gc);
+}
+
+/* As on the =
request side, a TLV we do not know that is not marked optional
+ * rejects =
the message whether it comes before or after the reply=2E */
+void
+test_pr=
obe_reply_find_rejects_unknown_mandatory(void **state)
+{
+    struct gc_ar=
ena gc =3D gc_new();
+    const struct probe_reply in =3D { =2Epriority =3D=
 7 };
+
+    struct buffer before =3D alloc_buf_gc(128, &gc);
+    assert_t=
rue(ctrl_msg_tlv_write_header(&before, 0x7ff, false, 4));
+    assert_true(=
buf_write_u32(&before, 0xabad1dea));
+    assert_true(probe_reply_write(&be=
fore, &in));
+
+    struct buffer after =3D alloc_buf_gc(128, &gc);
+    as=
sert_true(probe_reply_write(&after, &in));
+    assert_true(ctrl_msg_tlv_wr=
ite_header(&after, 0x7ff, false, 4));
+    assert_true(buf_write_u32(&after=
, 0xabad1dea));
+
+    struct probe_reply out =3D { 0 };
+    assert_false(=
probe_reply_find(&before, &out));
+    assert_false(probe_reply_find(&after=
, &out));
+
+    gc_free(&gc);
+}
+
+/* A payload that holds no probe reply=
 at all=2E */
+void
+test_probe_reply_find_missing(void **state)
+{
+    st=
ruct gc_arena gc =3D gc_new();
+    struct buffer buf =3D alloc_buf_gc(128,=
 &gc);
+
+    assert_true(ctrl_msg_tlv_write_header(&buf, 0x7ff, true, 4));=

+    assert_true(buf_write_u32(&buf, 0));
+
+    struct probe_reply out =
=3D { 0 };
+    assert_false(probe_reply_find(&buf, &out));
+
+    gc_free(=
&gc);
+}
+
+/* A probe request is not a probe reply: a client handed one mu=
st not take it
+ * for an answer=2E The request TLV is mandatory, so it rej=
ects the message
+ * rather than being skipped=2E */
+void
+test_probe_repl=
y_find_request_tlv(void **state)
+{
+    struct gc_arena gc =3D gc_new();
+=
    struct buffer buf =3D alloc_buf_gc(128, &gc);
+
+    const struct probe=
_request in =3D { =2Erequest_id =3D 42 };
+    assert_true(probe_request_wr=
ite(&buf, &in));
+
+    struct probe_reply out =3D { 0 };
+    assert_false=
(probe_reply_find(&buf, &out));
+
+    gc_free(&gc);
+}
diff --git a/tests/=
unit_tests/openvpn/test_probe=2Eh b/tests/unit_tests/openvpn/test_probe=2Eh=

index 941bf99=2E=2E52864cc 100644
--- a/tests/unit_tests/openvpn/test_prob=
e=2Eh
+++ b/tests/unit_tests/openvpn/test_probe=2Eh
@@ -69,4 +69,14 @@
 
 v=
oid test_probe_request_check_no_request(void **state);
 
+void test_probe_r=
eply_find(void **state);
+
+void test_probe_reply_find_skips_unknown(void *=
*state);
+
+void test_probe_reply_find_rejects_unknown_mandatory(void **sta=
te);
+
+void test_probe_reply_find_missing(void **state);
+
+void test_prob=
e_reply_find_request_tlv(void **state);
+
 #endif

-- 
To view, visit https=
://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1745?usp=3Demail
To unsubscribe, or f=
or help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings=
?usp=3Demail

Gerrit-MessageType: newpatchset
Gerrit-Project: openvpn
Gerri=
t-Branch: master
Gerrit-Change-Id: If04ce09d4c353f5384c0c48f48f63e05869a373=
f
Gerrit-Change-Number: 1745
Gerrit-PatchSet: 22
Gerrit-Owner: Lev Stipakov=
 <lstipakov@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc254=
9=2Eorg>
Gerrit-Reviewer: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerri=
t-Reviewer: Ralf Lici <ralf@mandelbit=2Ecom>
Gerrit-CC: openvpn-devel <open=
vpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Ralf Lici <ralf@mand=
elbit=2Ecom>
Gerrit-Attention: Lev Stipakov <lstipakov@gmail=2Ecom>
Gerrit-=
Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Attention: Fran=
k Lichtenheld <frank@lichtenheld=2Ecom>

--pYsPpnJX0cM=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Frank Lichtenheld, Lev Stipakov, Ralf L=
ici=2E </p>
<p>Lev Stipakov <strong>uploaded patch set #22</strong> to this=
 change=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1745=
?usp=3Demail">View Change</a></p><pre class=3D"blocks" style=3D"font-family=
: monospace,monospace; white-space: pre-wrap;">probe: Add client probe repl=
y parser<br><br>Add probe_reply_find(), the client-side counterpart of<br>p=
robe_request_find(): it scans a received P_CONTROL_V2 message for the<br>pr=
obe reply TLV, skipping other and future TLV types that are marked<br>optio=
nal=2E The reply&#39;s request_id names the probe it answers, with which<br=
>the client matches the reply to its probe=2E<br><br>Exercised by unit test=
s; the client probe path calls it in a follow-up=2E<br><br>Change-Id: If04c=
e09d4c353f5384c0c48f48f63e05869a373f<br>Signed-off-by: Lev Stipakov &lt;lev=
@openvpn=2Enet&gt;<br>---<br>M src/openvpn/probe=2Ec<br>M src/openvpn/probe=
=2Eh<br>M tests/unit_tests/openvpn/test_pkt=2Ec<br>M tests/unit_tests/openv=
pn/test_probe=2Ec<br>M tests/unit_tests/openvpn/test_probe=2Eh<br>5 files c=
hanged, 147 insertions(+), 1 deletion(-)<br><br></pre><pre class=3D"blocks"=
 style=3D"font-family: monospace,monospace; white-space: pre-wrap;">git pul=
l ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/45/1745/22</pre><=
pre style=3D"font-family: monospace,monospace; white-space: pre-wrap;"><spa=
n>diff --git a/src/openvpn/probe=2Ec b/src/openvpn/probe=2Ec</span><br><spa=
n>index b59c654=2E=2E27de23a 100644</span><br><span>--- a/src/openvpn/probe=
=2Ec</span><br><span>+++ b/src/openvpn/probe=2Ec</span><br><span>@@ -102,6 =
+102,14 @@</span><br><span> }</span><br><span> </span><br><span> bool</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+probe_reply_find(struct b=
uffer *payload, struct probe_reply *reply)</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    struct buffer value;</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    return ctrl_msg_find_tlv(payload, TLV_TYPE_PROBE_REPLY, &amp;=
value)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+           &a=
mp;&amp; probe_reply_read(&amp;value, reply);</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+bool</span>=
<br><span> probe_timestamp_in_window(uint64_t probe_ts, uint64_t now, uint6=
4_t window_secs)</span><br><span> {</span><br><span>     /* both clocks are=
 unsigned and either may be ahead, so subtract the</span><br><span>diff --g=
it a/src/openvpn/probe=2Eh b/src/openvpn/probe=2Eh</span><br><span>index f8=
36416=2E=2E108ef58 100644</span><br><span>--- a/src/openvpn/probe=2Eh</span=
><br><span>+++ b/src/openvpn/probe=2Eh</span><br><span>@@ -153,6 +153,20 @@=
</span><br><span> bool probe_request_find(struct buffer *payload, struct pr=
obe_request *req);</span><br><span> </span><br><span> /**</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+ * Find the probe reply TLV in the pa=
yload of a received P_CONTROL_V2 message</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+ * and parse it; the client-side counterpart of probe_=
request_find(), with the</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+ * same handling of the other TLV types=2E</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+ * The request_id of the reply names the probe it answers, which=
 is how the</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * clien=
t tells apart the replies to the probes it has outstanding=2E</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+ * @param payload  the message payload, positioned=
 at the first TLV</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *=
 @param reply    filled with the probe reply on success</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+ * @return true if the payload holds ex=
actly one well-formed probe reply</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+ */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+bo=
ol probe_reply_find(struct buffer *payload, struct probe_reply *reply);</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+/**</span><br><span>  * Is the timestamp =
of a probe request close enough to our own clock?</span><br><span>  *</span=
><br><span>  * This is how a server bounds the age of the requests it answe=
rs, and with it</span><br><span>diff --git a/tests/unit_tests/openvpn/test_=
pkt=2Ec b/tests/unit_tests/openvpn/test_pkt=2Ec</span><br><span>index aecac=
00=2E=2E1958736 100644</span><br><span>--- a/tests/unit_tests/openvpn/test_=
pkt=2Ec</span><br><span>+++ b/tests/unit_tests/openvpn/test_pkt=2Ec</span><=
br><span>@@ -982,7 +982,12 @@</span><br><span>         cmocka_unit_test(tes=
t_probe_timestamp_in_window),</span><br><span>         cmocka_unit_test(tes=
t_probe_request_check_valid),</span><br><span>         cmocka_unit_test(tes=
t_probe_request_check_stale),</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-        cmocka_unit_test(test_probe_request_check_no_request)</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+        cmocka_unit_test(=
test_probe_request_check_no_request),</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+        cmocka_unit_test(test_probe_reply_find),</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+        cmocka_unit_test(tes=
t_probe_reply_find_skips_unknown),</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+        cmocka_unit_test(test_probe_reply_find_rejects_unkno=
wn_mandatory),</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
   cmocka_unit_test(test_probe_reply_find_missing),</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        cmocka_unit_test(test_probe_reply=
_find_request_tlv)</span><br><span>     };</span><br><span> </span><br><spa=
n>     return cmocka_run_group_tests_name(&quot;pkt tests&quot;, tests, NUL=
L, NULL);</span><br><span>diff --git a/tests/unit_tests/openvpn/test_probe=
=2Ec b/tests/unit_tests/openvpn/test_probe=2Ec</span><br><span>index 1c6d2c=
1=2E=2Ed1272117 100644</span><br><span>--- a/tests/unit_tests/openvpn/test_=
probe=2Ec</span><br><span>+++ b/tests/unit_tests/openvpn/test_probe=2Ec</sp=
an><br><span>@@ -599,3 +599,112 @@</span><br><span> </span><br><span>     g=
c_free(&amp;gc);</span><br><span> }</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* =
A payload of just a probe reply is found by the client scan, with all</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+ * fields surviving=2E */=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+void</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+test_probe_reply_find(void **state=
)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    struct gc_arena gc =3D gc_new();=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct buffer b=
uf =3D alloc_buf_gc(128, &amp;gc);</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
const struct probe_reply in =3D {</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+        =2Erequest_id =3D 0xdeadbeefcafef00dULL,</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+        =2Epriority =3D 5,</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+        =2Eweight =3D 50,=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =2Emax_late=
ncy_diff =3D 25,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
     =2Econnect_lifetime =3D 120,</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+        =2Eflags =3D PROBE_REPLY_FLAG_RESEND_WKC,</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    };</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    assert_true(probe_reply_write(&amp;buf, =
&amp;in));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    struct probe_reply out =
=3D { 0 };</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    asser=
t_true(probe_reply_find(&amp;buf, &amp;out));</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    assert_true(out=2Erequest_id =3D=3D in=2Erequ=
est_id);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_=
int_equal(out=2Epriority, in=2Epriority);</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    assert_int_equal(out=2Eweight, in=2Eweight);</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(out=
=2Emax_latency_diff, in=2Emax_latency_diff);</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    assert_int_equal(out=2Econnect_lifetime, in=2E=
connect_lifetime);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   assert_int_equal(out=2Eflags, in=2Eflags);</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    gc_free(&amp;gc);</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+/* A TLV of another type tha=
t is marked optional is skipped, so the reply is</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+ * still found behind one=2E */</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+void</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+test_probe_reply_find_skips_unknown(void **state)=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    struct gc_arena gc =3D gc_new();<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct buffer bu=
f =3D alloc_buf_gc(128, &amp;gc);</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    a=
ssert_true(ctrl_msg_tlv_write_header(&amp;buf, 0x7ff, true, 4));</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    assert_true(buf_write_u32(=
&amp;buf, 0xabad1dea));</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    const struct probe_reply in =3D { =2Epriority =3D 7 };</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    assert_true(probe_reply_writ=
e(&amp;buf, &amp;in));</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct probe=
_reply out =3D { 0 };</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    assert_true(probe_reply_find(&amp;buf, &amp;out));</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(out=2Epriority, 7=
);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    gc_free(&amp;gc);</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+/* As on the request side, a TLV we do not know that is not marked opti=
onal</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * rejects the =
message whether it comes before or after the reply=2E */</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+void</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+test_probe_reply_find_rejects_unknown_mandatory(void =
**state)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    struct gc_arena gc =3D gc=
_new();</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    const st=
ruct probe_reply in =3D { =2Epriority =3D 7 };</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    struct buffer before =3D alloc_buf_gc(128, &amp;gc);</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    assert_true(ctrl_msg_tlv_w=
rite_header(&amp;before, 0x7ff, false, 4));</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    assert_true(buf_write_u32(&amp;before, 0xabad1d=
ea));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_tru=
e(probe_reply_write(&amp;before, &amp;in));</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    struct buffer after =3D alloc_buf_gc(128, &amp;gc);</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    assert_true(probe_reply_write(=
&amp;after, &amp;in));</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    assert_true(ctrl_msg_tlv_write_header(&amp;after, 0x7ff, false, 4));=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_true(buf=
_write_u32(&amp;after, 0xabad1dea));</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  struct probe_reply out =3D { 0 };</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    assert_false(probe_reply_find(&amp;before, &amp;out));<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_false(pro=
be_reply_find(&amp;after, &amp;out));</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   gc_free(&amp;gc);</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+/* A payload that holds no probe rep=
ly at all=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+void=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+test_probe_reply_fi=
nd_missing(void **state)</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct gc=
_arena gc =3D gc_new();</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    struct buffer buf =3D alloc_buf_gc(128, &amp;gc);</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    assert_true(ctrl_msg_tlv_write_header(&amp;buf, 0x7f=
f, true, 4));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    as=
sert_true(buf_write_u32(&amp;buf, 0));</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    struct probe_reply out =3D { 0 };</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    assert_false(probe_reply_find(&amp;buf, &amp;out));</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    gc_free(&amp;gc);</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
/* A probe request is not a probe reply: a client handed one must not take =
it</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * for an answer=
=2E The request TLV is mandatory, so it rejects the message</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+ * rather than being skipped=2E */<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+void</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+test_probe_reply_find_request_tlv(v=
oid **state)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct gc_arena gc =
=3D gc_new();</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    st=
ruct buffer buf =3D alloc_buf_gc(128, &amp;gc);</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    const struct probe_request in =3D { =2Erequest_id =3D 42 };</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_true(probe_=
request_write(&amp;buf, &amp;in));</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
struct probe_reply out =3D { 0 };</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    assert_false(probe_reply_find(&amp;buf, &amp;out));</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    gc_free(&amp;gc);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+}</span><br><span>diff --git a/tests/unit=
_tests/openvpn/test_probe=2Eh b/tests/unit_tests/openvpn/test_probe=2Eh</sp=
an><br><span>index 941bf99=2E=2E52864cc 100644</span><br><span>--- a/tests/=
unit_tests/openvpn/test_probe=2Eh</span><br><span>+++ b/tests/unit_tests/op=
envpn/test_probe=2Eh</span><br><span>@@ -69,4 +69,14 @@</span><br><span> </=
span><br><span> void test_probe_request_check_no_request(void **state);</sp=
an><br><span> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+void =
test_probe_reply_find(void **state);</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+vo=
id test_probe_reply_find_skips_unknown(void **state);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+void test_probe_reply_find_rejects_unknown_mandatory(void **=
state);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+void test_probe_reply_find_miss=
ing(void **state);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+void test_probe_repl=
y_find_request_tlv(void **state);</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+</span><br><span> #endif</span><br></pre><p>To view, visit <a=
 href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1745?usp=3Demail">chang=
e 1745</a>=2E To unsubscribe, or for help writing mail filters, visit <a hr=
ef=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E<=
/p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemsc=
ope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link i=
temprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1745?usp=
=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<=
div style=3D"display:none"> Gerrit-MessageType: newpatchset </div>
<div sty=
le=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:n=
one"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Chan=
ge-Id: If04ce09d4c353f5384c0c48f48f63e05869a373f </div>
<div style=3D"displ=
ay:none"> Gerrit-Change-Number: 1745 </div>
<div style=3D"display:none"> Ge=
rrit-PatchSet: 22 </div>
<div style=3D"display:none"> Gerrit-Owner: Lev Sti=
pakov &lt;lstipakov@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Ger=
rit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div s=
tyle=3D"display:none"> Gerrit-Reviewer: Frank Lichtenheld &lt;frank@lichten=
held=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Ralf Li=
ci &lt;ralf@mandelbit=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-=
CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<d=
iv style=3D"display:none"> Gerrit-Attention: Ralf Lici &lt;ralf@mandelbit=
=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Lev Stipak=
ov &lt;lstipakov@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit=
-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div sty=
le=3D"display:none"> Gerrit-Attention: Frank Lichtenheld &lt;frank@lichtenh=
eld=2Ecom&gt; </div>

</body></html>
--pYsPpnJX0cM=--


--===============6643604353601076631==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============6643604353601076631==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============6643604353601076631==--

