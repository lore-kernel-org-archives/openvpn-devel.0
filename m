Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0501606A32C
	for <openvpn-devel@archiver.kernel.org>; Sun, 13 Dec 2026 17:11:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=kjO+xo2k;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=PEbbDkSJ;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=jWeCVe0l;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=JwIiL0SV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=a1p3oBKxoNrSs1cT0FycESmZkBh0p3+i59EU2rAiDXY=; b=kjO+xo2kWLp34wBvnAApACwf91
	li0w2rShDZ6/5BKB7t+uMwz7Vz/qr9MmN75ak3+uieiImo+dzEOsnf8qejONdSyXyYyMcciVAEV96
	IxTy8UIGQt5XHP8a2mToqlf+Ct/CUMcDLDnljsJuvCqXX0szdiIDdOLjteKSyqTlXCU8=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xcn6t-000000002qt-1Osz;
	Sun, 13 Dec 2026 17:11:43 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xcn6r-000000002qc-3GRv
 for openvpn-devel@lists.sourceforge.net;
 Sun, 13 Dec 2026 17:11:41 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=qEZF7rZXyjRirjlyN2xGdS4YoqMpT1QTPWOj22Ja9Vs=; b=PEbbDkSJnphMalzh0pVNafwyO9
 eKwlJvVmZ2EEPE+u5dxdl8Xu8G1eWNyR9NkWr/BkodMxNi9VT8YpJe48eJizrOWDQIzAkDTeZCcQR
 9Akc1OGEToE2T/suyn0syIg3AUFTzjj6yqVz+2P2KUP8X2NFBe+BaiK3qeHQ1O6qVLJI=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=qEZF7rZXyjRirjlyN2xGdS4YoqMpT1QTPWOj22Ja9Vs=; b=jWeCVe0lVwy7y/74gfEELBleHq
 sS/pi884BmFPBVoO5N5DB9IVJ6VqbShPZejmjk6I+0aXNPSYIeBVlMnx8eGWrF49XF2dkjH9Qd2AB
 dLdHwUlwijr4ZUqmon3HtjzaOAQ5SNTidGJhJy83bGAoqYb1LbHxOKPjL/8BbxYNmF+w=;
Received: from mail-wr1-f53.google.com ([209.85.221.53])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xcn6U-000000006T5-2Dmy for openvpn-devel@lists.sourceforge.net;
 Sun, 13 Dec 2026 17:11:24 +0000
Received: by mail-wr1-f53.google.com with SMTP id
 ffacd0b85a97d-4c3f0acc1easo1678500f8f.0
 for <openvpn-devel@lists.sourceforge.net>;
 Sun, 13 Dec 2026 09:11:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797181872; x=1797786672; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=qEZF7rZXyjRirjlyN2xGdS4YoqMpT1QTPWOj22Ja9Vs=;
 b=JwIiL0SVNkQUuqpVrHURDQUJx2oOR1/WZ/LUGi4+eWnvu8DHl3Qkk9GbnE7vR+VBHK
 0NXqbu3xdAckylKtlGUfVngq8uWtCGLxsyze/yDslcN3cnMgynGvuHN3ptCaZ/FEUznR
 evOJBcFFpb70RzzDr71ODY0nbjXw5eXbepWz4r+RJLIexuN8LmhWEMWsP/3yPcKGVLlZ
 VT55mGEz6VnJLpkHwz/dsnY7Qo4OI0uNarIMdX0jv4WJC0EyBc5eXPpZ8C7+3nG4O2ti
 FSyayXA+yM16lnByCIESefZlvC4RgeBKlij3xk/J+IY2p88+LrLRjRy2vrbnZ5yIlNtd
 VCeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797181872; x=1797786672;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=qEZF7rZXyjRirjlyN2xGdS4YoqMpT1QTPWOj22Ja9Vs=;
 b=S4NC8R4NNYJdMSbeSsF5XIqXDMbugCWBDDH3XazUhcqcdHfY4brC+Guo1Uv+zeIArm
 FFjJcOEw49JchAPYkElOGMGMv1Ay8eaUtL6mFSkXLcWHljD8Z8R2dEr8tQ6LnYJvlBHl
 kpEGFbPRZP165yQezU0OhUdbFipbHAmL5XoEQSKJelV1G0S0irXjFLXQOm6LK30uLZ6V
 vC6bleHMwDBwMLlG0OGOnsV5ezAalcAkC5Z49tTnqEzD0KeNz69OusyhWTGyhVCcRtjO
 A78asMIv5N6febGmBVCRUTbjC51lRsnvi+bo1vbPv6jhCcwMRkcK8EIAxPNgTOu7umo3
 Pnfg==
X-Forwarded-Encrypted: i=1;
 AL+hErHW4Ls65T4F1adSA51QL6m02wyjWsTKRaz/+zNw5HoeEjNYjRec7J43xG1G5en9VouPBNRE77NaoHZCNeZV@lists.sourceforge.net
X-Gm-Message-State: AB4q+uGXcAgnsJeE1jVpupuVA8qEZNDLYkyU/ffx8bB9idQXlOjsaELq
 96sCpylyahaATORhnwPITjhMDuD/15iqOe6g7b76maP77pXXXglIjazSYcI6X7umEs7Fi0couSN
 6yLec28OMh7tSjhoW/vw9KkA/cySLwph81AImgh7zGW81Cag/f83l1zBRQWyqvRplh7Rt
X-Gm-Gg: AZFdTZc9z2sbUGQQgfALTuqNDYNF9UK5oPPeSDO3MlAJ9/5njOrCaPwXLXnfnOOVcmq
 eVjSehtWe5RxhEROPNXup2CaWeVA4gtNcQY/2w7bzXmMbfMOUcEtC+YoJ+ArQtrL3U1LZVTNWsz
 ROBRB6ImENU5EIQHMFwihaKvpm2YCBe1cjyB/rdk357aCIA0LygPH4edmkUMhCznMbj9Rf+KL2o
 tsuem5bL7L9bSOWyG1G5b9fS5Gpfx8P+N/oDgpDDJDZQOZtmaEKlKvZ4puBqVf+/8mleiUOFW+U
 BqRgfBLelWhX3EhNYeid33JhQ7wHx3g/TK+VTI39p9iQRq5we2Ck38pvMnbvHS+WMSymaM+MsTU
 vRKcsmEF6I6dxJdgXYJzAfTtxzov/G50RmH9wNgB2mPCQVrd+ObMJj/yLG44fWrkXSmJaaDlhHn
 /Vj1pcH+6yai4WVEEzMEUweH+Qcsb4bUVGv1F/kOyI9imvdY2nTb5DyF0i2IalqZenu+84M9W1y
 beQCSEbqCw2ECOIHXv9/WMJmgbCWp3YFxQc2sElz6otdUUy52eRRO/8k2RTKzn8+5uFlcOUaa0N
 8sEhyo0vUpmNdbeGkztyZnMxgo2e8ggrIz473Bv2U+sRFIq6zBd5l5OQ4+Ab8M67ZzL+XIGwbnQ
 FxNvYqmnsoGsgIrGe2iGm+2UX6FrqNp2GcZuhzvftWScEsqP583qGGne/ewdbMzSyUdg3Mjaa0s
 dzkeBYTQQZjHR6XBG8NM/W8SajRDkFHPZnHD9n
X-Received: by 2002:a05:6000:45c7:b0:4e4:cf3a:f93b with SMTP id
 ffacd0b85a97d-4e4cf3afb7emr4926686f8f.29.1797181871575; 
 Sun, 13 Dec 2026 09:11:11 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e64d6439a1sm5177814f8f.54.2026.12.13.09.11.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Dec 2026 09:11:11 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sun, 13 Dec 2026 17:11:10 +0000
To: Lev Stipakov <lstipakov@gmail.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: merged
X-Gerrit-PatchSet: 32
X-Gerrit-Change-Id: I55da68cc341bcfc707fd34ca2f84ff9b6a55501f
X-Gerrit-Change-Number: 1746
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/1746?usp=email>
X-Gerrit-Commit: a5c6b468deb3c037a646e4355af0681f52549081
In-Reply-To: <gerrit.1782719911000.I55da68cc341bcfc707fd34ca2f84ff9b6a55501f@gerrit.openvpn.net>
References: <gerrit.1782719911000.I55da68cc341bcfc707fd34ca2f84ff9b6a55501f@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzgyNzE5OTExMDAwLkk1NWRhNjhjYzM0MWJjZmM3MDdmZDM0Y2EyZjg0ZmY5YjZhNTU1MDFmQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <318d8327480e4ba0d480ed743ebbeb9226199414-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xcn6U-000000006T5-2Dmy
Subject: [Openvpn-devel] [L] Change in openvpn[master]: probe: Add
 probe-result ranking for server selection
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
 openvpn-devel@lists.sourceforge.net, ralf@mandelbit.com, steffan@karger.me,
 lstipakov@gmail.com
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============0516394905296198788=="
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,
	SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============0516394905296198788==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="4ipC2OV0l6A="; charset=UTF-8

--4ipC2OV0l6A=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has submitted this change=2E ( https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/1746?usp=3Demail )

Change subject: probe: Add probe-result ran=
king for server selection
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E

probe: Add probe-result ranking for server selection

Add pro=
be_rank_results(), which orders probe results best-first, following
the sel=
ection algorithm in the "probe request and probe reply" section of
the Open=
VPN wire protocol spec: responders before non-responders,
responders groupe=
d by priority (lowest value first), and within a priority
group the candida=
tes -- those whose RTT is within the margin of the
fastest -- ahead of the =
rest, in weighted-random order so load is
distributed by weight, weight-0 c=
andidates last=2E Non-candidates follow by
RTT=2E

The margin is the client=
's own setting when it configured one, else the
max_latency_diff the fastes=
t target advertised; when several tie for the
fastest, the smallest of thei=
r values applies, so the result does not
depend on the configured order=2E
=

The candidates are a prefix of the RTT-sorted run, so the split needs a
co=
unt rather than a partition, and the ranking allocates nothing=2E

The RNG =
is a parameter rather than a direct get_random() call, so this
module stays=
 free of the crypto layer and the weighted ordering is
deterministically te=
stable=2E

Exercised by unit tests; the client probe path calls it in a fol=
low-up=2E

Change-Id: I55da68cc341bcfc707fd34ca2f84ff9b6a55501f
Signed-off-=
by: Lev Stipakov <lev@openvpn=2Enet>
Acked-by: Steffan Karger <steffan@karg=
er=2Eme>
Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1746
Messag=
e-Id: <20261211152719=2E20642-1-gert@greenie=2Emuc=2Ede>
URL: https://lore=
=2Ekernel=2Eorg/openvpn-devel/20261211152719=2E20642-1-gert@greenie=2Emuc=
=2Ede
Signed-off-by: Gert Doering <gert@greenie=2Emuc=2Ede>
---
M src/openv=
pn/probe=2Ec
M src/openvpn/probe=2Eh
M tests/unit_tests/openvpn/test_pkt=2E=
c
M tests/unit_tests/openvpn/test_probe=2Ec
M tests/unit_tests/openvpn/test=
_probe=2Eh
5 files changed, 509 insertions(+), 1 deletion(-)




diff --git=
 a/src/openvpn/probe=2Ec b/src/openvpn/probe=2Ec
index 27de23a=2E=2E3d718b0=
 100644
--- a/src/openvpn/probe=2Ec
+++ b/src/openvpn/probe=2Ec
@@ -28,6 +2=
8,7 @@
 
 #include "probe=2Eh"
 #include "control_msg=2Eh"
+#include "integ=
er=2Eh"
 
 bool
 probe_request_write(struct buffer *buf, const struct probe=
_request *r)
@@ -128,3 +129,146 @@
     }
     return probe_timestamp_in_wi=
ndow(req->timestamp, now, window_secs) ? PROBE_OK : PROBE_STALE;
 }
+
+/* B=
ase ordering: responders before non-responders, then by priority (lower
+ *=
 first), then by RTT (lower first), then by original index for determinism=
=2E
+ * This groups responders into priority runs pre-sorted by RTT, which =
the
+ * candidate-band step below relies on (run[0] is the fastest in its g=
roup)=2E */
+static int
+probe_result_compare(const void *a, const void *b)=

+{
+    const struct probe_result *ra =3D a;
+    const struct probe_resul=
t *rb =3D b;
+
+    if (ra->responded && rb->responded)
+    {
+        /* =
both answered: lowest priority first, then lowest RTT */
+        if (ra->r=
eply=2Epriority !=3D rb->reply=2Epriority)
+        {
+            return r=
a->reply=2Epriority < rb->reply=2Epriority ? -1 : 1;
+        }
+        if=
 (ra->rtt_ms !=3D rb->rtt_ms)
+        {
+            return ra->rtt_ms < r=
b->rtt_ms ? -1 : 1;
+        }
+    }
+    else if (ra->responded)
+    {
+=
        return -1; /* only a answered: it ranks first */
+    }
+    else i=
f (rb->responded)
+    {
+        return 1; /* only b answered */
+    }
+
=
+    /* neither answered, or all keys equal: keep the configured order */
+=
    return ra->index - rb->index;
+}
+
+/* The candidate-band margin (ms) o=
f an RTT-sorted priority run[0=2E=2Em): the
+ * client's own setting when i=
t has one, else the max_latency_diff of the
+ * fastest target=2E When seve=
ral tie for the fastest, the smallest of their
+ * values applies, so the b=
and does not depend on the configured order=2E */
+static unsigned int
+pro=
be_effective_margin(const struct probe_result *run, int m, int client_margi=
n)
+{
+    if (client_margin >=3D 0)
+    {
+        return (unsigned int)c=
lient_margin;
+    }
+    unsigned int margin =3D run[0]=2Ereply=2Emax_late=
ncy_diff;
+    for (int k =3D 1; k < m && run[k]=2Ertt_ms =3D=3D run[0]=2Er=
tt_ms; k++)
+    {
+        margin =3D min_uint(margin, run[k]=2Ereply=2Ema=
x_latency_diff);
+    }
+    return margin;
+}
+
+/* Reorder cand[0=2E=2Enc=
) into weighted-random order by reply=2Eweight, as in the
+ * "probe reques=
t and probe reply" section of the OpenVPN wire protocol spec:
+ * each posi=
tion is filled by a remaining entry chosen with probability
+ * proportiona=
l to its weight, and the weight-0 entries come last in their
+ * current (R=
TT-sorted) order=2E */
+static void
+probe_weighted_order(struct probe_resu=
lt *cand, int nc, int64_t (*rng)(void))
+{
+    for (int pos =3D 0; pos < n=
c; pos++)
+    {
+        int64_t sum =3D 0;
+        for (int k =3D pos; k=
 < nc; k++)
+        {
+            sum +=3D cand[k]=2Ereply=2Eweight;
+   =
     }
+        int chosen =3D pos;
+        if (sum > 0)
+        {
+     =
       int64_t r =3D rng() % sum;
+            int64_t acc =3D 0;
+        =
    for (int k =3D pos; k < nc; k++)
+            {
+                acc +=
=3D cand[k]=2Ereply=2Eweight;
+                if (acc > r)
+              =
  {
+                    chosen =3D k;
+                    break;
+       =
         }
+            }
+        }
+        /* Move the chosen entry to p=
os, keeping the rest in RTT order (the
+         * selected entry is remove=
d from the list, not swapped)=2E */
+        struct probe_result sel =3D ca=
nd[chosen];
+        for (int k =3D chosen; k > pos; k--)
+        {
+     =
       cand[k] =3D cand[k - 1];
+        }
+        cand[pos] =3D sel;
+   =
 }
+}
+
+/* Reorder one priority run (run[0=2E=2Em), already RTT-sorted) in=
 place: the
+ * candidates compete on weight, the rest keep their RTT order=
 behind them=2E */
+static void
+probe_order_priority_run(struct probe_resu=
lt *run, int m, int client_margin, int64_t (*rng)(void))
+{
+    if (m <=3D=
 1)
+    {
+        return;
+    }
+
+    /* run is RTT-sorted, so the cand=
idates are exactly its prefix; the band is
+     * inclusive, so the fastes=
t is always one=2E */
+    const unsigned int margin =3D probe_effective_ma=
rgin(run, m, client_margin);
+    int nc =3D 0;
+    while (nc < m && run[n=
c]=2Ertt_ms - run[0]=2Ertt_ms <=3D margin)
+    {
+        nc++;
+    }
+
+=
    probe_weighted_order(run, nc, rng);
+}
+
+void
+probe_rank_results(stru=
ct probe_result *results, int n, int client_margin, int64_t (*rng)(void))
+=
{
+    if (n <=3D 1)
+    {
+        return;
+    }
+
+    /* Base order: r=
esponders first, grouped by priority, RTT-sorted within=2E */
+    qsort(re=
sults, (size_t)n, sizeof(*results), probe_result_compare);
+
+    /* Reorde=
r each priority run of responders by candidate-band + weight=2E */
+    int=
 i =3D 0;
+    while (i < n && results[i]=2Eresponded)
+    {
+        int =
j =3D i;
+        while (j < n && results[j]=2Eresponded
+               &&=
 results[j]=2Ereply=2Epriority =3D=3D results[i]=2Ereply=2Epriority)
+     =
   {
+            j++;
+        }
+        probe_order_priority_run(results=
 + i, j - i, client_margin, rng);
+        i =3D j;
+    }
+}
diff --git a/=
src/openvpn/probe=2Eh b/src/openvpn/probe=2Eh
index 901ebd9=2E=2Eeb747b44 1=
00644
--- a/src/openvpn/probe=2Eh
+++ b/src/openvpn/probe=2Eh
@@ -216,4 +21=
6,43 @@
 enum probe_verdict probe_request_check(struct buffer *payload, uin=
t64_t now, uint64_t window_secs,
                                        st=
ruct probe_request *req);
 
+/**
+ * Outcome of probing one target, used to=
 order targets best-first=2E
+ * @c rtt_ms and @c reply are only meaningful=
 when @c responded is true=2E
+ */
+struct probe_result
+{
+    int index; =
               /**< caller's identifier for the target; must be
+          =
                     *   unique, it breaks ties deterministically */
+    b=
ool responded;           /**< the target answered the probe */
+    unsigne=
d int rtt_ms;      /**< probe round-trip time in ms */
+    struct probe_re=
ply reply; /**< the values the server advertised */
+};
+
+/**
+ * Order re=
sults best-first, in place, per the server-probe selection policy:
+ *   - =
targets that responded rank before those that did not (non-responders
+ *  =
   keep their original relative order, last);
+ *   - responders are groupe=
d by priority, lowest priority value first;
+ *   - within a priority group=
, the "candidates" are the responders whose RTT is
+ *     no more than the=
 margin larger than the fastest one's, so the fastest is
+ *     always one=
=2E The margin is the client's own setting, else the
+ *     max_latency_di=
ff of the fastest target (the smallest one when several
+ *     tie)=2E Can=
didates are ordered ahead of non-candidates;
+ *   - candidates are ordered=
 by weighted-random selection, so a server is
+ *     chosen first with pro=
bability proportional to its weight; weight-0
+ *     candidates come last=
=2E Non-candidates follow, ordered by RTT=2E
+ *
+ * This is the algorithm =
of the "probe request and probe reply" section of the
+ * OpenVPN wire prot=
ocol spec=2E
+ *
+ * @param results        results to reorder in place
+ * =
@param n              number of results
+ * @param client_margin  client's =
candidate-band margin in ms, or < 0 if the
+ *                       client=
 did not set one
+ * @param rng            returns a non-negative random va=
lue (e=2Eg=2E get_random)
+ */
+void probe_rank_results(struct probe_result=
 *results, int n, int client_margin,
+                        int64_t (*rng=
)(void));
+
 #endif /* ifndef PROBE_H */
diff --git a/tests/unit_tests/open=
vpn/test_pkt=2Ec b/tests/unit_tests/openvpn/test_pkt=2Ec
index cfb3a3b=2E=
=2Ea9bdf65 100644
--- a/tests/unit_tests/openvpn/test_pkt=2Ec
+++ b/tests/u=
nit_tests/openvpn/test_pkt=2Ec
@@ -987,7 +987,20 @@
         cmocka_unit_te=
st(test_probe_reply_find_skips_unknown),
         cmocka_unit_test(test_pro=
be_reply_find_rejects_unknown_mandatory),
         cmocka_unit_test(test_pr=
obe_reply_find_missing),
-        cmocka_unit_test(test_probe_reply_find_re=
quest_tlv)
+        cmocka_unit_test(test_probe_reply_find_request_tlv),
+ =
       cmocka_unit_test(test_rank_responder_before_nonresponder),
+        =
cmocka_unit_test(test_rank_by_priority),
+        cmocka_unit_test(test_ran=
k_candidate_band),
+        cmocka_unit_test(test_rank_advertised_margin),
=
+        cmocka_unit_test(test_rank_client_margin_overrides_advertised),
+ =
       cmocka_unit_test(test_rank_advertised_zero_margin),
+        cmocka_=
unit_test(test_rank_slower_servers_margin_has_no_effect),
+        cmocka_u=
nit_test(test_rank_zero_margin_weights_ties),
+        cmocka_unit_test(tes=
t_rank_margin_boundary_is_inclusive),
+        cmocka_unit_test(test_rank_w=
eighted_selection),
+        cmocka_unit_test(test_rank_weighted_keeps_rtt_=
order_of_rest),
+        cmocka_unit_test(test_rank_tied_fastest_smallest_m=
argin),
+        cmocka_unit_test(test_rank_nonresponders_last)
     };
 
 =
    return cmocka_run_group_tests_name("pkt tests", tests, NULL, NULL);
dif=
f --git a/tests/unit_tests/openvpn/test_probe=2Ec b/tests/unit_tests/openvp=
n/test_probe=2Ec
index d1272117=2E=2Eb05353c 100644
--- a/tests/unit_tests/=
openvpn/test_probe=2Ec
+++ b/tests/unit_tests/openvpn/test_probe=2Ec
@@ -70=
8,3 +708,289 @@
 
     gc_free(&gc);
 }
+
+/* Deterministic RNG stubs for t=
he weighted-selection ordering=2E rank_rng_zero
+ * makes the weighted draw=
 always pick the first remaining candidate, preserving
+ * order; rank_rng_=
fixed returns a value we set to land in a chosen weight slice=2E */
+static=
 int64_t
+rank_rng_zero(void)
+{
+    return 0;
+}
+
+static int64_t rank_r=
ng_value;
+static int64_t
+rank_rng_fixed(void)
+{
+    return rank_rng_val=
ue;
+}
+
+/* Picking a weighted entry must not disturb the RTT order of the=
 entries it
+ * was picked ahead of: the selection is removed, not swapped=
=2E */
+void
+test_rank_weighted_keeps_rtt_order_of_rest(void **state)
+{
+=
    /* same priority, all in band; only the slowest advertises a weight, so=
 it
+     * is drawn first and the two weight-0 entries must follow in RTT =
order=2E */
+    struct probe_result r[] =3D {
+        { =2Eindex =3D 0, =
=2Eresponded =3D true, =2Ertt_ms =3D 20, =2Ereply =3D { =2Epriority =3D 10,=
 =2Eweight =3D 0 } },
+        { =2Eindex =3D 1, =2Eresponded =3D true, =2E=
rtt_ms =3D 30, =2Ereply =3D { =2Epriority =3D 10, =2Eweight =3D 0 } },
+   =
     { =2Eindex =3D 2, =2Eresponded =3D true, =2Ertt_ms =3D 40, =2Ereply =
=3D { =2Epriority =3D 10, =2Eweight =3D 10 } },
+    };
+
+    rank_rng_val=
ue =3D 0;
+    probe_rank_results(r, 3, 100, rank_rng_fixed);
+
+    assert=
_int_equal(r[0]=2Eindex, 2); /* the only weighted entry wins the draw */
+ =
   assert_int_equal(r[1]=2Eindex, 0); /* 20 ms before 30 ms */
+    assert_=
int_equal(r[2]=2Eindex, 1);
+}
+
+/* Responders rank ahead of non-responder=
s regardless of index order=2E */
+void
+test_rank_responder_before_nonresp=
onder(void **state)
+{
+    struct probe_result r[] =3D {
+        { =2Eind=
ex =3D 0, =2Eresponded =3D false },
+        { =2Eindex =3D 1, =2Eresponded=
 =3D true, =2Ereply =3D { =2Epriority =3D 100, =2Eweight =3D 50 } },
+    }=
;
+    probe_rank_results(r, 2, 10, rank_rng_zero);
+    assert_int_equal(r=
[0]=2Eindex, 1);
+    assert_int_equal(r[1]=2Eindex, 0);
+}
+
+/* Among res=
ponders, the lowest priority value wins (an absolute ordering)=2E */
+void
=
+test_rank_by_priority(void **state)
+{
+    struct probe_result r[] =3D {
=
+        { =2Eindex =3D 0, =2Eresponded =3D true, =2Ereply =3D { =2Epriorit=
y =3D 20, =2Eweight =3D 50 } },
+        { =2Eindex =3D 1, =2Eresponded =3D=
 true, =2Ereply =3D { =2Epriority =3D 5, =2Eweight =3D 50 } },
+        { =
=2Eindex =3D 2, =2Eresponded =3D true, =2Ereply =3D { =2Epriority =3D 10, =
=2Eweight =3D 50 } },
+    };
+    probe_rank_results(r, 3, 10, rank_rng_ze=
ro);
+    assert_int_equal(r[0]=2Eindex, 1); /* priority 5 */
+    assert_i=
nt_equal(r[1]=2Eindex, 2); /* priority 10 */
+    assert_int_equal(r[2]=2Ei=
ndex, 0); /* priority 20 */
+}
+
+/* Within a priority, only servers within=
 the latency margin of the fastest are
+ * candidates; a slower (out-of-ban=
d) server ranks behind a faster one no matter
+ * how large its weight=2E *=
/
+void
+test_rank_candidate_band(void **state)
+{
+    struct probe_result=
 r[] =3D {
+        { =2Eindex =3D 0,
+          =2Eresponded =3D true,
+  =
        =2Ertt_ms =3D 100,
+          =2Ereply =3D { =2Epriority =3D 10, =
=2Eweight =3D 1000 } },
+        { =2Eindex =3D 1, =2Eresponded =3D true, =
=2Ertt_ms =3D 20, =2Ereply =3D { =2Epriority =3D 10, =2Eweight =3D 1 } },
+=
    };
+    /* margin 10ms: 20ms is fastest; 100ms is 80ms slower -> out of=
 band */
+    probe_rank_results(r, 2, 10, rank_rng_zero);
+    assert_int_=
equal(r[0]=2Eindex, 1); /* fast, in-band, despite tiny weight */
+    asser=
t_int_equal(r[1]=2Eindex, 0); /* slow, out-of-band, despite huge weight */
=
+}
+
+/* The fastest remote's advertised max_latency_diff admits slower rem=
otes into
+ * the weighted draw=2E */
+void
+test_rank_advertised_margin(vo=
id **state)
+{
+    struct probe_result r[] =3D {
+        { =2Eindex =3D 0=
,
+          =2Eresponded =3D true,
+          =2Ertt_ms =3D 20,
+         =
 =2Ereply =3D { =2Epriority =3D 10, =2Eweight =3D 1, =2Emax_latency_diff =
=3D 200 } },
+        { =2Eindex =3D 1,
+          =2Eresponded =3D true,
+=
          =2Ertt_ms =3D 100,
+          =2Ereply =3D { =2Epriority =3D 10, =
=2Eweight =3D 1000 } },
+    };
+    /* Client did not set a margin (-1), s=
o the fastest server's advertised
+     * value applies: it says 200, so th=
e 100ms server is a candidate 80ms
+     * behind it; with weight 1000 (sli=
ce [1,1001)) a draw of 500 selects it
+     * first=2E */
+    rank_rng_val=
ue =3D 500;
+    probe_rank_results(r, 2, -1, rank_rng_fixed);
+    assert_=
int_equal(r[0]=2Eindex, 1);
+}
+
+/* A client margin, even 0, overrides wha=
tever the servers advertise=2E */
+void
+test_rank_client_margin_overrides_=
advertised(void **state)
+{
+    struct probe_result r[] =3D {
+        { =
=2Eindex =3D 0,
+          =2Eresponded =3D true,
+          =2Ertt_ms =3D =
20,
+          =2Ereply =3D { =2Epriority =3D 10, =2Eweight =3D 1, =2Emax_l=
atency_diff =3D 200 } },
+        { =2Eindex =3D 1, =2Eresponded =3D true, =
=2Ertt_ms =3D 100, =2Ereply =3D { =2Epriority =3D 10, =2Eweight =3D 1000 } =
},
+    };
+    /* With the fastest's advertised 200 ms the slow server wou=
ld be a
+     * candidate (see test_rank_advertised_margin); the client's 0=
 leaves only
+     * the fastest=2E */
+    rank_rng_value =3D 500;
+    pr=
obe_rank_results(r, 2, 0, rank_rng_fixed);
+    assert_int_equal(r[0]=2Eind=
ex, 0);
+    assert_int_equal(r[1]=2Eindex, 1);
+}
+
+/* A slower server's =
own margin does not admit it: with the fastest advertising
+ * 0, the 100ms=
 server is no candidate however wide its margin or heavy its
+ * weight=2E =
*/
+void
+test_rank_slower_servers_margin_has_no_effect(void **state)
+{
+ =
   struct probe_result r[] =3D {
+        { =2Eindex =3D 0, =2Eresponded =
=3D true, =2Ertt_ms =3D 20, =2Ereply =3D { =2Epriority =3D 10, =2Eweight =
=3D 1 } },
+        { =2Eindex =3D 1,
+          =2Eresponded =3D true,
+  =
        =2Ertt_ms =3D 100,
+          =2Ereply =3D { =2Epriority =3D 10, =
=2Eweight =3D 1000, =2Emax_latency_diff =3D 200 } },
+    };
+    rank_rng_=
value =3D 500;
+    probe_rank_results(r, 2, -1, rank_rng_fixed);
+    asse=
rt_int_equal(r[0]=2Eindex, 0);
+}
+
+/* Among candidates, weight drives pro=
portional selection: a draw is mapped to
+ * the server whose cumulative we=
ight slice it falls in=2E */
+void
+test_rank_weighted_selection(void **sta=
te)
+{
+    /* equal priority and RTT -> both in band; weights 30 and 70, s=
um 100:
+     * index 0 owns [0,30), index 1 owns [30,100)=2E */
+    const=
 struct probe_result base[] =3D {
+        { =2Eindex =3D 0, =2Eresponded =
=3D true, =2Ertt_ms =3D 20, =2Ereply =3D { =2Epriority =3D 10, =2Eweight =
=3D 30 } },
+        { =2Eindex =3D 1, =2Eresponded =3D true, =2Ertt_ms =3D=
 20, =2Ereply =3D { =2Epriority =3D 10, =2Eweight =3D 70 } },
+    };
+    =
struct probe_result r[2];
+
+    memcpy(r, base, sizeof(base));
+    rank_r=
ng_value =3D 10; /* falls in index 0's slice */
+    probe_rank_results(r, =
2, 50, rank_rng_fixed);
+    assert_int_equal(r[0]=2Eindex, 0);
+
+    memc=
py(r, base, sizeof(base));
+    rank_rng_value =3D 50; /* falls in index 1'=
s slice */
+    probe_rank_results(r, 2, 50, rank_rng_fixed);
+    assert_i=
nt_equal(r[0]=2Eindex, 1);
+}
+
+/* The fastest advertising 0 means "compar=
e on latency alone": only remotes
+ * tying it are candidates, so weight ca=
nnot float a slower one ahead of it=2E
+ * When the fastest advertises a ba=
nd, weight decides=2E */
+void
+test_rank_advertised_zero_margin(void **sta=
te)
+{
+    const struct probe_result base[] =3D {
+        { =2Eindex =3D =
0, =2Eresponded =3D true, =2Ertt_ms =3D 20, =2Ereply =3D { =2Epriority =3D =
10, =2Eweight =3D 1 } },
+        { =2Eindex =3D 1, =2Eresponded =3D true, =
=2Ertt_ms =3D 40, =2Ereply =3D { =2Epriority =3D 10, =2Eweight =3D 1000 } }=
,
+    };
+    struct probe_result r[2];
+
+    memcpy(r, base, sizeof(base=
));
+    rank_rng_value =3D 500;
+    probe_rank_results(r, 2, -1, rank_rng=
_fixed);
+    assert_int_equal(r[0]=2Eindex, 0); /* fastest advertises 0 ->=
 it wins */
+
+    memcpy(r, base, sizeof(base));
+    r[0]=2Ereply=2Emax_l=
atency_diff =3D 50;
+    rank_rng_value =3D 500;            /* falls in the=
 weight-1000 slice [1,1001) */
+    probe_rank_results(r, 2, -1, rank_rng_f=
ixed);
+    assert_int_equal(r[0]=2Eindex, 1); /* 20ms behind but inside a =
50ms band */
+}
+
+/* Targets tied at the fastest RTT are all candidates ev=
en at margin 0, so
+ * weight still distributes load between them=2E */
+vo=
id
+test_rank_zero_margin_weights_ties(void **state)
+{
+    struct probe_r=
esult r[] =3D {
+        { =2Eindex =3D 0,
+          =2Eresponded =3D true=
,
+          =2Ertt_ms =3D 20,
+          =2Ereply =3D { =2Epriority =3D 10=
, =2Eweight =3D 1, =2Emax_latency_diff =3D 0 } },
+        { =2Eindex =3D 1=
,
+          =2Eresponded =3D true,
+          =2Ertt_ms =3D 20,
+         =
 =2Ereply =3D { =2Epriority =3D 10, =2Eweight =3D 1000, =2Emax_latency_diff=
 =3D 0 } },
+    };
+    rank_rng_value =3D 500; /* falls in the weight-100=
0 slice [1,1001) */
+    probe_rank_results(r, 2, -1, rank_rng_fixed);
+   =
 assert_int_equal(r[0]=2Eindex, 1);
+}
+
+/* A target exactly the fastest's=
 advertised margin behind it is still a
+ * candidate ("RTT minus the lowes=
t RTT is less than or equal to the
+ * max_latency_diff of the fastest remo=
te")=2E */
+void
+test_rank_margin_boundary_is_inclusive(void **state)
+{
+=
    struct probe_result r[] =3D {
+        { =2Eindex =3D 0,
+          =2E=
responded =3D true,
+          =2Ertt_ms =3D 20,
+          =2Ereply =3D { =
=2Epriority =3D 10, =2Eweight =3D 1, =2Emax_latency_diff =3D 10 } },
+     =
   { =2Eindex =3D 1,
+          =2Eresponded =3D true,
+          =2Ertt_ms=
 =3D 30,
+          =2Ereply =3D { =2Epriority =3D 10, =2Eweight =3D 1000 }=
 },
+    };
+    rank_rng_value =3D 500;
+    probe_rank_results(r, 2, -1, =
rank_rng_fixed);
+    assert_int_equal(r[0]=2Eindex, 1); /* exactly 10ms be=
hind, in band, wins on weight */
+}
+
+/* When several remotes tie for the =
fastest, the smallest of their advertised
+ * margins applies, whatever ord=
er they were configured in=2E */
+void
+test_rank_tied_fastest_smallest_mar=
gin(void **state)
+{
+    /* A and B answer at 20 ms advertising 50 and 0; =
C answers at 40 ms with a
+     * weight that wins any draw it is in=2E Wit=
h margin 0, C is no candidate=2E */
+    const struct probe_result a =3D { =
=2Eindex =3D 0,
+                                    =2Eresponded =3D true,=

+                                    =2Ertt_ms =3D 20,
+                  =
                  =2Ereply =3D { =2Epriority =3D 10, =2Emax_latency_diff =
=3D 50 } };
+    const struct probe_result b =3D { =2Eindex =3D 1,
+       =
                             =2Eresponded =3D true,
+                      =
              =2Ertt_ms =3D 20,
+                                    =2Erep=
ly =3D { =2Epriority =3D 10, =2Emax_latency_diff =3D 0 } };
+    const stru=
ct probe_result c =3D { =2Eindex =3D 2,
+                                  =
  =2Eresponded =3D true,
+                                    =2Ertt_ms =3D=
 40,
+                                    =2Ereply =3D { =2Epriority =3D 10=
, =2Eweight =3D 1000 } };
+
+    struct probe_result ab[] =3D { a, b, c };
=
+    struct probe_result ba[] =3D { b, a, c }; /* B configured first */
+  =
  ba[0]=2Eindex =3D 0;
+    ba[1]=2Eindex =3D 1;
+
+    rank_rng_value =3D =
500;
+    probe_rank_results(ab, 3, -1, rank_rng_fixed);
+    assert_int_eq=
ual(ab[2]=2Eindex, 2);
+
+    rank_rng_value =3D 500;
+    probe_rank_resul=
ts(ba, 3, -1, rank_rng_fixed);
+    assert_int_equal(ba[2]=2Eindex, 2);
+}
=
+
+/* Non-responders are placed last, keeping their original relative order=
=2E */
+void
+test_rank_nonresponders_last(void **state)
+{
+    struct pro=
be_result r[] =3D {
+        { =2Eindex =3D 0, =2Eresponded =3D false },
+ =
       { =2Eindex =3D 1, =2Eresponded =3D true, =2Ertt_ms =3D 20, =2Ereply =
=3D { =2Epriority =3D 10, =2Eweight =3D 50 } },
+        { =2Eindex =3D 2, =
=2Eresponded =3D false },
+        { =2Eindex =3D 3, =2Eresponded =3D true,=
 =2Ertt_ms =3D 20, =2Ereply =3D { =2Epriority =3D 10, =2Eweight =3D 50 } },=

+    };
+    probe_rank_results(r, 4, 10, rank_rng_zero);
+    assert_int_=
equal(r[0]=2Eindex, 1); /* responder (rng_zero keeps order) */
+    assert_=
int_equal(r[1]=2Eindex, 3); /* responder */
+    assert_int_equal(r[2]=2Ein=
dex, 0); /* non-responder, original order kept */
+    assert_int_equal(r[3=
]=2Eindex, 2);
+}
diff --git a/tests/unit_tests/openvpn/test_probe=2Eh b/te=
sts/unit_tests/openvpn/test_probe=2Eh
index 52864cc=2E=2Ef503a34 100644
---=
 a/tests/unit_tests/openvpn/test_probe=2Eh
+++ b/tests/unit_tests/openvpn/t=
est_probe=2Eh
@@ -79,4 +79,30 @@
 
 void test_probe_reply_find_request_tlv(=
void **state);
 
+void test_rank_responder_before_nonresponder(void **state=
);
+
+void test_rank_by_priority(void **state);
+
+void test_rank_candidate=
_band(void **state);
+
+void test_rank_advertised_margin(void **state);
+
+=
void test_rank_client_margin_overrides_advertised(void **state);
+
+void te=
st_rank_advertised_zero_margin(void **state);
+
+void test_rank_slower_serv=
ers_margin_has_no_effect(void **state);
+
+void test_rank_zero_margin_weigh=
ts_ties(void **state);
+
+void test_rank_margin_boundary_is_inclusive(void =
**state);
+
+void test_rank_weighted_selection(void **state);
+
+void test_=
rank_weighted_keeps_rtt_order_of_rest(void **state);
+
+void test_rank_tied=
_fastest_smallest_margin(void **state);
+
+void test_rank_nonresponders_las=
t(void **state);
+
 #endif

-- 
To view, visit https://gerrit=2Eopenvpn=2En=
et/c/openvpn/+/1746?usp=3Demail
To unsubscribe, or for help writing mail fi=
lters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-Me=
ssageType: merged
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Chan=
ge-Id: I55da68cc341bcfc707fd34ca2f84ff9b6a55501f
Gerrit-Change-Number: 1746=

Gerrit-PatchSet: 32
Gerrit-Owner: Lev Stipakov <lstipakov@gmail=2Ecom>
Ger=
rit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Ra=
lf Lici <ralf@mandelbit=2Ecom>
Gerrit-Reviewer: Steffan Karger <steffan@kar=
ger=2Eme>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet=
>

--4ipC2OV0l6A=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>submitted</strong> this change=2E</p><p><a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/1746?usp=3Demail">View Change</a></p><div style=3D"w=
hite-space:pre-wrap"></div><pre class=3D"blocks" style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;">probe: Add probe-result ranking fo=
r server selection<br><br>Add probe_rank_results(), which orders probe resu=
lts best-first, following<br>the selection algorithm in the &quot;probe req=
uest and probe reply&quot; section of<br>the OpenVPN wire protocol spec: re=
sponders before non-responders,<br>responders grouped by priority (lowest v=
alue first), and within a priority<br>group the candidates -- those whose R=
TT is within the margin of the<br>fastest -- ahead of the rest, in weighted=
-random order so load is<br>distributed by weight, weight-0 candidates last=
=2E Non-candidates follow by<br>RTT=2E<br><br>The margin is the client&#39;=
s own setting when it configured one, else the<br>max_latency_diff the fast=
est target advertised; when several tie for the<br>fastest, the smallest of=
 their values applies, so the result does not<br>depend on the configured o=
rder=2E<br><br>The candidates are a prefix of the RTT-sorted run, so the sp=
lit needs a<br>count rather than a partition, and the ranking allocates not=
hing=2E<br><br>The RNG is a parameter rather than a direct get_random() cal=
l, so this<br>module stays free of the crypto layer and the weighted orderi=
ng is<br>deterministically testable=2E<br><br>Exercised by unit tests; the =
client probe path calls it in a follow-up=2E<br><br>Change-Id: I55da68cc341=
bcfc707fd34ca2f84ff9b6a55501f<br>Signed-off-by: Lev Stipakov &lt;lev@openvp=
n=2Enet&gt;<br>Acked-by: Steffan Karger &lt;steffan@karger=2Eme&gt;<br>Gerr=
it URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1746<br>Message-Id: &lt;=
20261211152719=2E20642-1-gert@greenie=2Emuc=2Ede&gt;<br>URL: https://lore=
=2Ekernel=2Eorg/openvpn-devel/20261211152719=2E20642-1-gert@greenie=2Emuc=
=2Ede<br>Signed-off-by: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>---=
<br>M src/openvpn/probe=2Ec<br>M src/openvpn/probe=2Eh<br>M tests/unit_test=
s/openvpn/test_pkt=2Ec<br>M tests/unit_tests/openvpn/test_probe=2Ec<br>M te=
sts/unit_tests/openvpn/test_probe=2Eh<br>5 files changed, 509 insertions(+)=
, 1 deletion(-)<br><br></pre>
<pre style=3D"font-family: monospace,monospac=
e; white-space: pre-wrap;"><span>diff --git a/src/openvpn/probe=2Ec b/src/o=
penvpn/probe=2Ec</span><br><span>index 27de23a=2E=2E3d718b0 100644</span><b=
r><span>--- a/src/openvpn/probe=2Ec</span><br><span>+++ b/src/openvpn/probe=
=2Ec</span><br><span>@@ -28,6 +28,7 @@</span><br><span> </span><br><span> #=
include &quot;probe=2Eh&quot;</span><br><span> #include &quot;control_msg=
=2Eh&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#include =
&quot;integer=2Eh&quot;</span><br><span> </span><br><span> bool</span><br><=
span> probe_request_write(struct buffer *buf, const struct probe_request *r=
)</span><br><span>@@ -128,3 +129,146 @@</span><br><span>     }</span><br><s=
pan>     return probe_timestamp_in_window(req-&gt;timestamp, now, window_se=
cs) ? PROBE_OK : PROBE_STALE;</span><br><span> }</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+/* Base ordering: responders before non-responders, then by prior=
ity (lower</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * first)=
, then by RTT (lower first), then by original index for determinism=2E</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+ * This groups responder=
s into priority runs pre-sorted by RTT, which the</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+ * candidate-band step below relies on (run[0=
] is the fastest in its group)=2E */</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+static int</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+probe_result_compare(const void *a, const void *b)</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    const struct probe_result *ra =3D a;</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    const struct probe_result *rb=
 =3D b;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    if (ra-&gt;responded &amp;&=
amp; rb-&gt;responded)</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        /* =
both answered: lowest priority first, then lowest RTT */</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+        if (ra-&gt;reply=2Epriority !=
=3D rb-&gt;reply=2Epriority)</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+        {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
           return ra-&gt;reply=2Epriority &lt; rb-&gt;reply=2Epriority ? -1=
 : 1;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+        if (ra-&gt;rtt_m=
s !=3D rb-&gt;rtt_ms)</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+        {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
    return ra-&gt;rtt_ms &lt; rb-&gt;rtt_ms ? -1 : 1;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    else if (ra-&gt;responded)</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+        return -1; /* only a answered: it ranks first */</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    else if (rb-&gt;responded)</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+        return 1; /* only b answered */</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    /* neither answered, or all keys equal: keep the configu=
red order */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    ret=
urn ra-&gt;index - rb-&gt;index;</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+/* The candidate-band ma=
rgin (ms) of an RTT-sorted priority run[0=2E=2Em): the</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+ * client&#39;s own setting when it has =
one, else the max_latency_diff of the</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+ * fastest target=2E When several tie for the fastest, th=
e smallest of their</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
 * values applies, so the band does not depend on the configured order=2E *=
/</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static unsigned in=
t</span><br><span style=3D"color: hsl(120, 100%, 40%);">+probe_effective_ma=
rgin(const struct probe_result *run, int m, int client_margin)</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    if (client_margin &gt;=3D 0)</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+        return (unsigned int)client_margin;</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    unsigned int margin =3D run[0]=2Erepl=
y=2Emax_latency_diff;</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    for (int k =3D 1; k &lt; m &amp;&amp; run[k]=2Ertt_ms =3D=3D run[0]=
=2Ertt_ms; k++)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        margin =3D=
 min_uint(margin, run[k]=2Ereply=2Emax_latency_diff);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    return margin;</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* Reorder cand[0=
=2E=2Enc) into weighted-random order by reply=2Eweight, as in the</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+ * &quot;probe request and pr=
obe reply&quot; section of the OpenVPN wire protocol spec:</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+ * each position is filled by a rema=
ining entry chosen with probability</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+ * proportional to its weight, and the weight-0 entries com=
e last in their</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * c=
urrent (RTT-sorted) order=2E */</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+static void</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+probe_weighted_order(struct probe_result *cand, int nc, int64_t (*rng)(=
void))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    for (int pos =3D 0; pos &lt=
; nc; pos++)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+        int64_t sum =
=3D 0;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        for (=
int k =3D pos; k &lt; nc; k++)</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+        {</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+            sum +=3D cand[k]=2Ereply=2Eweight;</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+        int chosen =3D pos;</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+        if (sum &gt; 0)</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+            int64_t r =3D rng() % sum;</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+            int64_t acc =3D 0;</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+            for (int k =
=3D pos; k &lt; nc; k++)</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+            {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
               acc +=3D cand[k]=2Ereply=2Eweight;</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+                if (acc &gt; r)</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+                {</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+                    chosen =3D k;</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+                    b=
reak;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+              =
  }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            }</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+        /* Move the chosen entry=
 to pos, keeping the rest in RTT order (the</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+         * selected entry is removed from the list,=
 not swapped)=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
        struct probe_result sel =3D cand[chosen];</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+        for (int k =3D chosen; k &gt; pos; k-=
-)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        {</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+            cand[k] =3D can=
d[k - 1];</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        }<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+        cand[pos] =
=3D sel;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+/* Reorder one priority run (run[0=2E=2Em), already RTT-sort=
ed) in place: the</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *=
 candidates compete on weight, the rest keep their RTT order behind them=2E=
 */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static void</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+probe_order_priority_run=
(struct probe_result *run, int m, int client_margin, int64_t (*rng)(void))<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    if (m &lt;=3D 1)</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+        return;</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* run is=
 RTT-sorted, so the candidates are exactly its prefix; the band is</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+     * inclusive, so the fas=
test is always one=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    const unsigned int margin =3D probe_effective_margin(run, m, clien=
t_margin);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    int n=
c =3D 0;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    while (=
nc &lt; m &amp;&amp; run[nc]=2Ertt_ms - run[0]=2Ertt_ms &lt;=3D margin)</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+        nc++;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    probe_weighted_order(run, nc, rng);</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+void</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+probe_rank_results(struct probe=
_result *results, int n, int client_margin, int64_t (*rng)(void))</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    if (n &lt;=3D 1)</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+        return;</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* Base order: res=
ponders first, grouped by priority, RTT-sorted within=2E */</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    qsort(results, (size_t)n, sizeo=
f(*results), probe_result_compare);</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 /* Reorder each priority run of responders by candidate-band + weight=2E *=
/</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    int i =3D 0;</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    while (i &lt; n &=
amp;&amp; results[i]=2Eresponded)</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
        int j =3D i;</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+        while (j &lt; n &amp;&amp; results[j]=2Eresponded</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+               &amp;&amp; results[j]=
=2Ereply=2Epriority =3D=3D results[i]=2Ereply=2Epriority)</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+            j++;</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+        probe_order_priority_run(results + i, j - i, client_=
margin, rng);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
  i =3D j;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span>diff =
--git a/src/openvpn/probe=2Eh b/src/openvpn/probe=2Eh</span><br><span>index=
 901ebd9=2E=2Eeb747b44 100644</span><br><span>--- a/src/openvpn/probe=2Eh</=
span><br><span>+++ b/src/openvpn/probe=2Eh</span><br><span>@@ -216,4 +216,4=
3 @@</span><br><span> enum probe_verdict probe_request_check(struct buffer =
*payload, uint64_t now, uint64_t window_secs,</span><br><span>             =
                           struct probe_request *req);</span><br><span> </s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+/**</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+ * Outcome of probing one target, used=
 to order targets best-first=2E</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+ * @c rtt_ms and @c reply are only meaningful when @c responded=
 is true=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ */</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+struct probe_result</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    int index;                /**&lt; cal=
ler&#39;s identifier for the target; must be</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+                               *   unique, it brea=
ks ties deterministically */</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    bool responded;           /**&lt; the target answered the prob=
e */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    unsigned in=
t rtt_ms;      /**&lt; probe round-trip time in ms */</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    struct probe_reply reply; /**&lt; the=
 values the server advertised */</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+};</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+/**</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+ * Order results best-first, in place, =
per the server-probe selection policy:</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+ *   - targets that responded rank before those that did=
 not (non-responders</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+ *     keep their original relative order, last);</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+ *   - responders are grouped by priority, l=
owest priority value first;</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+ *   - within a priority group, the &quot;candidates&quot; are the =
responders whose RTT is</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+ *     no more than the margin larger than the fastest one&#39;s, so th=
e fastest is</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *     =
always one=2E The margin is the client&#39;s own setting, else the</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+ *     max_latency_diff of t=
he fastest target (the smallest one when several</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+ *     tie)=2E Candidates are ordered ahead of=
 non-candidates;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * =
  - candidates are ordered by weighted-random selection, so a server is</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+ *     chosen first wit=
h probability proportional to its weight; weight-0</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+ *     candidates come last=2E Non-candidate=
s follow, ordered by RTT=2E</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+ *</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * This i=
s the algorithm of the &quot;probe request and probe reply&quot; section of=
 the</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * OpenVPN wire=
 protocol spec=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * @param results  =
      results to reorder in place</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+ * @param n              number of results</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+ * @param client_margin  client&#39;s =
candidate-band margin in ms, or &lt; 0 if the</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+ *                       client did not set one</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * @param rng        =
    returns a non-negative random value (e=2Eg=2E get_random)</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+ */</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+void probe_rank_results(struct probe_result *resu=
lts, int n, int client_margin,</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+                        int64_t (*rng)(void));</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+</span><br><span> #endif /* ifndef PR=
OBE_H */</span><br><span>diff --git a/tests/unit_tests/openvpn/test_pkt=2Ec=
 b/tests/unit_tests/openvpn/test_pkt=2Ec</span><br><span>index cfb3a3b=2E=
=2Ea9bdf65 100644</span><br><span>--- a/tests/unit_tests/openvpn/test_pkt=
=2Ec</span><br><span>+++ b/tests/unit_tests/openvpn/test_pkt=2Ec</span><br>=
<span>@@ -987,7 +987,20 @@</span><br><span>         cmocka_unit_test(test_p=
robe_reply_find_skips_unknown),</span><br><span>         cmocka_unit_test(t=
est_probe_reply_find_rejects_unknown_mandatory),</span><br><span>         c=
mocka_unit_test(test_probe_reply_find_missing),</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-        cmocka_unit_test(test_probe_reply_find_re=
quest_tlv)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        c=
mocka_unit_test(test_probe_reply_find_request_tlv),</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        cmocka_unit_test(test_rank_respon=
der_before_nonresponder),</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+        cmocka_unit_test(test_rank_by_priority),</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+        cmocka_unit_test(test_rank_candi=
date_band),</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
cmocka_unit_test(test_rank_advertised_margin),</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+        cmocka_unit_test(test_rank_client_margin=
_overrides_advertised),</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+        cmocka_unit_test(test_rank_advertised_zero_margin),</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+        cmocka_unit_test(test_r=
ank_slower_servers_margin_has_no_effect),</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+        cmocka_unit_test(test_rank_zero_margin_weight=
s_ties),</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        cmo=
cka_unit_test(test_rank_margin_boundary_is_inclusive),</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+        cmocka_unit_test(test_rank_weigh=
ted_selection),</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
    cmocka_unit_test(test_rank_weighted_keeps_rtt_order_of_rest),</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+        cmocka_unit_test(test=
_rank_tied_fastest_smallest_margin),</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+        cmocka_unit_test(test_rank_nonresponders_last)</sp=
an><br><span>     };</span><br><span> </span><br><span>     return cmocka_r=
un_group_tests_name(&quot;pkt tests&quot;, tests, NULL, NULL);</span><br><s=
pan>diff --git a/tests/unit_tests/openvpn/test_probe=2Ec b/tests/unit_tests=
/openvpn/test_probe=2Ec</span><br><span>index d1272117=2E=2Eb05353c 100644<=
/span><br><span>--- a/tests/unit_tests/openvpn/test_probe=2Ec</span><br><sp=
an>+++ b/tests/unit_tests/openvpn/test_probe=2Ec</span><br><span>@@ -708,3 =
+708,289 @@</span><br><span> </span><br><span>     gc_free(&amp;gc);</span>=
<br><span> }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+/* Deterministic RNG stubs=
 for the weighted-selection ordering=2E rank_rng_zero</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+ * makes the weighted draw always pick th=
e first remaining candidate, preserving</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+ * order; rank_rng_fixed returns a value we set to land=
 in a chosen weight slice=2E */</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+static int64_t</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+rank_rng_zero(void)</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    return =
0;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+static int64_t rank_rng_value;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+static int64_t</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+rank_rng_fixed(void)</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    return rank_rng_value;</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* Picking a weigh=
ted entry must not disturb the RTT order of the entries it</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+ * was picked ahead of: the selectio=
n is removed, not swapped=2E */</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+tes=
t_rank_weighted_keeps_rtt_order_of_rest(void **state)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    /* same priority, all in band; only the slowest adverti=
ses a weight, so it</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
     * is drawn first and the two weight-0 entries must follow in RTT order=
=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct pr=
obe_result r[] =3D {</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+        { =2Eindex =3D 0, =2Eresponded =3D true, =2Ertt_ms =3D 20, =2Erepl=
y =3D { =2Epriority =3D 10, =2Eweight =3D 0 } },</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+        { =2Eindex =3D 1, =2Eresponded =3D tru=
e, =2Ertt_ms =3D 30, =2Ereply =3D { =2Epriority =3D 10, =2Eweight =3D 0 } }=
,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        { =2Eindex=
 =3D 2, =2Eresponded =3D true, =2Ertt_ms =3D 40, =2Ereply =3D { =2Epriority=
 =3D 10, =2Eweight =3D 10 } },</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    };</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    rank_rng_value =
=3D 0;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    probe_ran=
k_results(r, 3, 100, rank_rng_fixed);</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   assert_int_equal(r[0]=2Eindex, 2); /* the only weighted entry wins the d=
raw */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_in=
t_equal(r[1]=2Eindex, 0); /* 20 ms before 30 ms */</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    assert_int_equal(r[2]=2Eindex, 1);</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+/* Responders rank ahead of non-responders regardless of ind=
ex order=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+void<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+test_rank_responder_=
before_nonresponder(void **state)</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
struct probe_result r[] =3D {</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+        { =2Eindex =3D 0, =2Eresponded =3D false },</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+        { =2Eindex =3D 1, =2Eresp=
onded =3D true, =2Ereply =3D { =2Epriority =3D 100, =2Eweight =3D 50 } },</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    };</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    probe_rank_results(r, 2, 10, r=
ank_rng_zero);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    a=
ssert_int_equal(r[0]=2Eindex, 1);</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    assert_int_equal(r[1]=2Eindex, 0);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* =
Among responders, the lowest priority value wins (an absolute ordering)=2E =
*/</span><br><span style=3D"color: hsl(120, 100%, 40%);">+void</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+test_rank_by_priority(void **sta=
te)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    struct probe_result r[] =3D {<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+        { =2Eindex =
=3D 0, =2Eresponded =3D true, =2Ereply =3D { =2Epriority =3D 20, =2Eweight =
=3D 50 } },</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
{ =2Eindex =3D 1, =2Eresponded =3D true, =2Ereply =3D { =2Epriority =3D 5, =
=2Eweight =3D 50 } },</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+        { =2Eindex =3D 2, =2Eresponded =3D true, =2Ereply =3D { =2Epriori=
ty =3D 10, =2Eweight =3D 50 } },</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    };</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    probe_rank_results(r, 3, 10, rank_rng_zero);</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    assert_int_equal(r[0]=2Eindex, 1); /* prio=
rity 5 */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert=
_int_equal(r[1]=2Eindex, 2); /* priority 10 */</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    assert_int_equal(r[2]=2Eindex, 0); /* priori=
ty 20 */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+/* Within a priority, only servers within the la=
tency margin of the fastest are</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+ * candidates; a slower (out-of-band) server ranks behind a fas=
ter one no matter</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *=
 how large its weight=2E */</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+test_ra=
nk_candidate_band(void **state)</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    st=
ruct probe_result r[] =3D {</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+        { =2Eindex =3D 0,</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+          =2Eresponded =3D true,</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+          =2Ertt_ms =3D 100,</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+          =2Ereply =3D { =2Epriority =
=3D 10, =2Eweight =3D 1000 } },</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+        { =2Eindex =3D 1, =2Eresponded =3D true, =2Ertt_ms =3D =
20, =2Ereply =3D { =2Epriority =3D 10, =2Eweight =3D 1 } },</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    };</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    /* margin 10ms: 20ms is fastest; 100ms is 80=
ms slower -&gt; out of band */</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    probe_rank_results(r, 2, 10, rank_rng_zero);</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(r[0]=2Eindex, =
1); /* fast, in-band, despite tiny weight */</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    assert_int_equal(r[1]=2Eindex, 0); /* slow, ou=
t-of-band, despite huge weight */</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+/* The fastest remote&#=
39;s advertised max_latency_diff admits slower remotes into</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+ * the weighted draw=2E */</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+void</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+test_rank_advertised_margin(void **state)=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    struct probe_result r[] =3D {</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+        { =2Eindex =3D =
0,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+          =2Eresp=
onded =3D true,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
      =2Ertt_ms =3D 20,</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+          =2Ereply =3D { =2Epriority =3D 10, =2Eweight =3D 1, =2Emax_la=
tency_diff =3D 200 } },</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+        { =2Eindex =3D 1,</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+          =2Eresponded =3D true,</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+          =2Ertt_ms =3D 100,</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+          =2Ereply =3D { =2Epriority =3D =
10, =2Eweight =3D 1000 } },</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    };</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /=
* Client did not set a margin (-1), so the fastest server&#39;s advertised<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+     * value applies=
: it says 200, so the 100ms server is a candidate 80ms</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+     * behind it; with weight 1000 (slic=
e [1,1001)) a draw of 500 selects it</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+     * first=2E */</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    rank_rng_value =3D 500;</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    probe_rank_results(r, 2, -1, rank_rng_fixed);</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(=
r[0]=2Eindex, 1);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+/* A client margin, even 0, overrides w=
hatever the servers advertise=2E */</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+void</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+test_rank_client_margin_overrides_advertised(void **state)</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    struct probe_result r[] =3D {</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+        { =2Eindex =3D 0,</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+          =2Eresponded =3D true,<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+          =2Ertt_ms =
=3D 20,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+          =
=2Ereply =3D { =2Epriority =3D 10, =2Eweight =3D 1, =2Emax_latency_diff =3D=
 200 } },</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        { =
=2Eindex =3D 1, =2Eresponded =3D true, =2Ertt_ms =3D 100, =2Ereply =3D { =
=2Epriority =3D 10, =2Eweight =3D 1000 } },</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    };</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    /* With the fastest&#39;s advertised 200 ms the slow server =
would be a</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     * ca=
ndidate (see test_rank_advertised_margin); the client&#39;s 0 leaves only</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+     * the fastest=2E=
 */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    rank_rng_val=
ue =3D 500;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    prob=
e_rank_results(r, 2, 0, rank_rng_fixed);</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    assert_int_equal(r[0]=2Eindex, 0);</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(r[1]=2Eindex, =
1);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+/* A slower server&#39;s own margin does not admit it=
: with the fastest advertising</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+ * 0, the 100ms server is no candidate however wide its margin o=
r heavy its</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * weigh=
t=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+void</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+test_rank_slower_servers_ma=
rgin_has_no_effect(void **state)</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    s=
truct probe_result r[] =3D {</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+        { =2Eindex =3D 0, =2Eresponded =3D true, =2Ertt_ms =3D 20,=
 =2Ereply =3D { =2Epriority =3D 10, =2Eweight =3D 1 } },</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+        { =2Eindex =3D 1,</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+          =2Eresponded =3D true,=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+          =2Ertt_ms=
 =3D 100,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+          =
=2Ereply =3D { =2Epriority =3D 10, =2Eweight =3D 1000, =2Emax_latency_diff =
=3D 200 } },</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    };<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    rank_rng_value =
=3D 500;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    probe_r=
ank_results(r, 2, -1, rank_rng_fixed);</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    assert_int_equal(r[0]=2Eindex, 0);</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+/* Among candidates, weight drives proportional selection: a draw is mappe=
d to</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * the server w=
hose cumulative weight slice it falls in=2E */</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+void</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+test_rank_weighted_selection(void **state)</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    /* equal priority and RTT -&gt; both in band; weights =
30 and 70, sum 100:</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
     * index 0 owns [0,30), index 1 owns [30,100)=2E */</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    const struct probe_result base[] =
=3D {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        { =2Ei=
ndex =3D 0, =2Eresponded =3D true, =2Ertt_ms =3D 20, =2Ereply =3D { =2Eprio=
rity =3D 10, =2Eweight =3D 30 } },</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+        { =2Eindex =3D 1, =2Eresponded =3D true, =2Ertt_ms =
=3D 20, =2Ereply =3D { =2Epriority =3D 10, =2Eweight =3D 70 } },</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    };</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    struct probe_result r[2];</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    memcpy(r, base, sizeof(base));</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    rank_rng_value =3D 10; /* falls=
 in index 0&#39;s slice */</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    probe_rank_results(r, 2, 50, rank_rng_fixed);</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(r[0]=2Eindex, 0);=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    memcpy(r, base, sizeof(base));</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    rank_rng_value =3D =
50; /* falls in index 1&#39;s slice */</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    probe_rank_results(r, 2, 50, rank_rng_fixed);</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(r[0]=
=2Eindex, 1);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+/* The fastest advertising 0 means &quot;=
compare on latency alone&quot;: only remotes</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+ * tying it are candidates, so weight cannot float=
 a slower one ahead of it=2E</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+ * When the fastest advertises a band, weight decides=2E */</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+void</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+test_rank_advertised_zero_margin(void **s=
tate)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    const struct probe_result ba=
se[] =3D {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        {=
 =2Eindex =3D 0, =2Eresponded =3D true, =2Ertt_ms =3D 20, =2Ereply =3D { =
=2Epriority =3D 10, =2Eweight =3D 1 } },</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+        { =2Eindex =3D 1, =2Eresponded =3D true, =2Ert=
t_ms =3D 40, =2Ereply =3D { =2Epriority =3D 10, =2Eweight =3D 1000 } },</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    };</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    struct probe_result r[2];</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    memcpy(r, base, sizeof(base));</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    rank_rng_value =3D 500;</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    probe_rank_results=
(r, 2, -1, rank_rng_fixed);</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    assert_int_equal(r[0]=2Eindex, 0); /* fastest advertises 0 -&gt=
; it wins */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    memcpy(r, base, sizeof=
(base));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    r[0]=2E=
reply=2Emax_latency_diff =3D 50;</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    rank_rng_value =3D 500;            /* falls in the weight-=
1000 slice [1,1001) */</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    probe_rank_results(r, 2, -1, rank_rng_fixed);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(r[0]=2Eindex, 1); /*=
 20ms behind but inside a 50ms band */</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* Targets tied at=
 the fastest RTT are all candidates even at margin 0, so</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+ * weight still distributes load betwe=
en them=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+void</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+test_rank_zero_margin=
_weights_ties(void **state)</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct=
 probe_result r[] =3D {</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+        { =2Eindex =3D 0,</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+          =2Eresponded =3D true,</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+          =2Ertt_ms =3D 20,</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+          =2Ereply =3D { =2Epriority =3D 10,=
 =2Eweight =3D 1, =2Emax_latency_diff =3D 0 } },</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+        { =2Eindex =3D 1,</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+          =2Eresponded =3D true,</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+          =2Ertt_ms =3D 20,=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+          =2Ereply =
=3D { =2Epriority =3D 10, =2Eweight =3D 1000, =2Emax_latency_diff =3D 0 } }=
,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    };</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    rank_rng_value =3D 500; /* =
falls in the weight-1000 slice [1,1001) */</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    probe_rank_results(r, 2, -1, rank_rng_fixed);</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(r=
[0]=2Eindex, 1);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+/* A target exactly the fastest&#39;s ad=
vertised margin behind it is still a</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+ * candidate (&quot;RTT minus the lowest RTT is less than =
or equal to the</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * m=
ax_latency_diff of the fastest remote&quot;)=2E */</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+void</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+test_rank_margin_boundary_is_inclusive(void **state)</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    struct probe_result r[] =3D {</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+        { =2Eindex =3D 0,</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+          =2Eresponded =
=3D true,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+          =
=2Ertt_ms =3D 20,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
        =2Ereply =3D { =2Epriority =3D 10, =2Eweight =3D 1, =2Emax_latency_=
diff =3D 10 } },</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
     { =2Eindex =3D 1,</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+          =2Eresponded =3D true,</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+          =2Ertt_ms =3D 30,</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+          =2Ereply =3D { =2Epriority =3D 10, =2Ewei=
ght =3D 1000 } },</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  };</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    rank_rng_va=
lue =3D 500;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    pro=
be_rank_results(r, 2, -1, rank_rng_fixed);</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    assert_int_equal(r[0]=2Eindex, 1); /* exactly 10=
ms behind, in band, wins on weight */</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* When several rem=
otes tie for the fastest, the smallest of their advertised</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+ * margins applies, whatever order t=
hey were configured in=2E */</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+test_r=
ank_tied_fastest_smallest_margin(void **state)</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    /* A and B answer at 20 ms advertising 50 and 0; C answers at =
40 ms with a</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     * =
weight that wins any draw it is in=2E With margin 0, C is no candidate=2E *=
/</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    const struct p=
robe_result a =3D { =2Eindex =3D 0,</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+                                    =2Eresponded =3D true,<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+                    =
                =2Ertt_ms =3D 20,</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+                                    =2Ereply =3D { =2Epriorit=
y =3D 10, =2Emax_latency_diff =3D 50 } };</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    const struct probe_result b =3D { =2Eindex =3D 1,=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+                   =
                 =2Eresponded =3D true,</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+                                    =2Ertt_ms =3D 20,</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+                     =
               =2Ereply =3D { =2Epriority =3D 10, =2Emax_latency_diff =3D 0=
 } };</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    const stru=
ct probe_result c =3D { =2Eindex =3D 2,</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+                                    =2Eresponded =3D tr=
ue,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+                =
                    =2Ertt_ms =3D 40,</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+                                    =2Ereply =3D { =2Epri=
ority =3D 10, =2Eweight =3D 1000 } };</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   struct probe_result ab[] =3D { a, b, c };</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    struct probe_result ba[] =3D { b, a, c }; /* B=
 configured first */</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    ba[0]=2Eindex =3D 0;</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    ba[1]=2Eindex =3D 1;</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    rank=
_rng_value =3D 500;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    probe_rank_results(ab, 3, -1, rank_rng_fixed);</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    assert_int_equal(ab[2]=2Eindex, 2);</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    rank_rng_value =3D 500;</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    probe_rank_results(ba, 3, -1,=
 rank_rng_fixed);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  assert_int_equal(ba[2]=2Eindex, 2);</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* Non-responders a=
re placed last, keeping their original relative order=2E */</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+void</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+test_rank_nonresponders_last(void **state)</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    struct probe_result r[] =3D {</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+        { =2Eindex =3D 0, =2Ere=
sponded =3D false },</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+        { =2Eindex =3D 1, =2Eresponded =3D true, =2Ertt_ms =3D 20, =2Erepl=
y =3D { =2Epriority =3D 10, =2Eweight =3D 50 } },</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+        { =2Eindex =3D 2, =2Eresponded =3D fa=
lse },</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        { =2E=
index =3D 3, =2Eresponded =3D true, =2Ertt_ms =3D 20, =2Ereply =3D { =2Epri=
ority =3D 10, =2Eweight =3D 50 } },</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    };</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    probe_rank_results(r, 4, 10, rank_rng_zero);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(r[0]=2Eindex, 1); /*=
 responder (rng_zero keeps order) */</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    assert_int_equal(r[1]=2Eindex, 3); /* responder */</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(r[=
2]=2Eindex, 0); /* non-responder, original order kept */</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(r[3]=2Eindex, 2);=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span>d=
iff --git a/tests/unit_tests/openvpn/test_probe=2Eh b/tests/unit_tests/open=
vpn/test_probe=2Eh</span><br><span>index 52864cc=2E=2Ef503a34 100644</span>=
<br><span>--- a/tests/unit_tests/openvpn/test_probe=2Eh</span><br><span>+++=
 b/tests/unit_tests/openvpn/test_probe=2Eh</span><br><span>@@ -79,4 +79,30 =
@@</span><br><span> </span><br><span> void test_probe_reply_find_request_tl=
v(void **state);</span><br><span> </span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+void test_rank_responder_before_nonresponder(void **state);<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+void test_rank_by_priority(void **state=
);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+void test_rank_candidate_band(void *=
*state);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+void test_rank_advertised_marg=
in(void **state);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+void test_rank_client=
_margin_overrides_advertised(void **state);</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+void test_rank_advertised_zero_margin(void **state);</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+void test_rank_slower_servers_margin_has_no_effect(void =
**state);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+void test_rank_zero_margin_we=
ights_ties(void **state);</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+void test_ran=
k_margin_boundary_is_inclusive(void **state);</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+void test_rank_weighted_selection(void **state);</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+void test_rank_weighted_keeps_rtt_order_of_rest(void **sta=
te);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+void test_rank_tied_fastest_smalle=
st_margin(void **state);</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+void test_rank=
_nonresponders_last(void **state);</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+</span><br><span> #endif</span><br></pre><p>To view, visit <=
a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1746?usp=3Demail">chan=
ge 1746</a>=2E To unsubscribe, or for help writing mail filters, visit <a h=
ref=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E=
</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div items=
cope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link =
itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1746?us=
p=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

=
<div style=3D"display:none"> Gerrit-MessageType: merged </div>
<div style=
=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:non=
e"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change=
-Id: I55da68cc341bcfc707fd34ca2f84ff9b6a55501f </div>
<div style=3D"display=
:none"> Gerrit-Change-Number: 1746 </div>
<div style=3D"display:none"> Gerr=
it-PatchSet: 32 </div>
<div style=3D"display:none"> Gerrit-Owner: Lev Stipa=
kov &lt;lstipakov@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Gerri=
t-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div sty=
le=3D"display:none"> Gerrit-Reviewer: Ralf Lici &lt;ralf@mandelbit=2Ecom&gt=
; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Steffan Karger &lt;s=
teffan@karger=2Eme&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openv=
pn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>

</body></h=
tml>
--4ipC2OV0l6A=--


--===============0516394905296198788==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============0516394905296198788==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============0516394905296198788==--

