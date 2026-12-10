Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E491606A31A
	for <openvpn-devel@archiver.kernel.org>; Thu, 10 Dec 2026 17:56:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=mCugYOcK;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=i1n6Q7xU;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=V+9G5GD4;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=QqckqA4i
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=rn0kQGngIK2zfl8+Z6yCHm1bbsxU4SynNAfDAxhwFvw=; b=mCugYOcKbFVIpU9blkVn1SP3HE
	2Xju5GGV5lJL3unwNsO2qt+qQdcqY4nZMBDGYLx8gfXNpm2hhW9/TujWHQrp0DCr1cNqLjse3IROv
	cekoh5Y+Qym2h/wdQ/SSFuSkM/vXVEhopak6YyBlgpColrOGMuzHBQhcctLkH0r8feo8=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xbiN2-000000007aK-2v2y;
	Thu, 10 Dec 2026 17:55:56 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xbiN0-000000007aC-27iM
 for openvpn-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 17:55:54 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=wEy2A6Fgs9lHupQ/zmd0qIhg5BlNTeh8sz2h0XkDBA8=; b=i1n6Q7xUSTL9a4f2MTq03WcdtR
 CiEBvobE4IBj3b9vvE9JU8hWTreir2W/828D29DGz6N7jA2Mg8LCxmG92MJ/xq081+vg3q+nVrXjj
 WG8mtbk/XGxrgfh1aw1E9a1pMb2F5RTXzTeEgYBRycXAUQhanWuUTPCXROZjUeJhX6tE=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=wEy2A6Fgs9lHupQ/zmd0qIhg5BlNTeh8sz2h0XkDBA8=; b=V+9G5GD4s9GpvpiNZHtoR+8o9k
 B0TSK+gM+O6j1JLNapM279uxi+HResTejwlLHC7uFy0eFEEbQWXAzXlINapXSTqT4IwEj2HCRm8Wm
 3qcGUImZ5lPzeHXeojbqgA7lpOCN5scHYDQFVztzDXRS3Bi9zgVb7fAt4zofGT7UNazI=;
Received: from mail-wr1-f41.google.com ([209.85.221.41])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xbiMw-000000000eJ-3Ieg for openvpn-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 17:55:54 +0000
Received: by mail-wr1-f41.google.com with SMTP id
 ffacd0b85a97d-4aa5833c263so16808f8f.2
 for <openvpn-devel@lists.sourceforge.net>;
 Thu, 10 Dec 2026 09:55:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796925344; x=1797530144; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=wEy2A6Fgs9lHupQ/zmd0qIhg5BlNTeh8sz2h0XkDBA8=;
 b=QqckqA4iF/6aB6LLSbDJ1ysIoEdFjDoY6qW7iPrD9JO3RM7qPZqmLnMBEDVKJKGen2
 zn24Qc4AZ0H+/Om39jW5669fuRrX2NpxB6vkPgs3FTCJdRb2G5BwiPGD15u+8jCOkDsX
 euWer2Xr2FVLvTBMmKg+o81effrBLdUPIFgBEiiZy8U+4ZFMEpQKvVkpMuFvoJnqx88a
 wn8k6BlI/TGRxEMImfW7vOGJSMKt1tllqozY6txc3teVtv6GGEGe+52GhN8iDj4RL+3K
 cGLSvCWw/b1l+xESzA3Cr6uKKQczmlKxo59AlDr0gfMgSp+1kpFkTtv1yFCvI5rZpjFw
 XjBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796925344; x=1797530144;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=wEy2A6Fgs9lHupQ/zmd0qIhg5BlNTeh8sz2h0XkDBA8=;
 b=JiWXXYcrEHWq6plu7V5Tg4LTSat4zdHhn8NaVRdh/R1WYqn0ShT3CEtsqdrzx3if+x
 jajSp/q6BZqFcRsZPOD4dgISbjw10GR44s8ykL8UY686e5vdunDFySBwp7SwKkpt1ca1
 G6Vf91CZQKeT4Wm81SFfclhRzvV/McXql5mnGmdvvAs2OkwZNphtvCqZLJ8A0A2b6hiM
 YA+dmEEFD6k2/BoUYkTs5GWUXEcyHH+oCpvGGietmQJsh0MyzyyrYKeYNW/46oL6xkmW
 rzW+h2XMfkEBB4OGjGU8WpBApDgXg9O4dkR6qG25DUzPsb1j34uSzMvNKE0cGcgXIYDY
 8E2g==
X-Gm-Message-State: APuU4Z8/bwlvHIbntYPPIml6YNXp32FjT3KUHqWCZXb3NyW5ppW0vkfS
 l0Rozr5WzOo7IKniz8dtPVNI+fmhKEgLTMn+nqomnKcQq2fjDWZm6woJwV5AozooILQMd5B3ksl
 LvpCBQlNBMEY2xmyj05NG49zx7dMvubjPUPyv1dHxicA7D+FPPJGANEkWWbVyX8GECdpH
X-Gm-Gg: AZFdTZfKJfLKel4Kqx3DpJr7prhQo9nfPEbUvZOkswNQ2tMhhTUHkl2lP/d4kUFv2lZ
 Gysr/1+VKGsCSVo8pSZzasLEFCiNA7n9dwBoHOsHvhjudl7Jmn9ls+bclC4SX6rlHq1CcIMYW9m
 bLsp5YYGuuveZrERax47ZlO+p2RSZtfFjL3qetgXk2ss9MuGNpuMWHgltBbgDeZy40ief//io/B
 MfCicRv1v9MWItKc+ZUBz5aNrDz5SBZNEdR8E7II0b4kwaz8U9RrI9JsWMLI1WPLmBLYsWH/nN8
 270Zo2ICGDyeUE5HZfQ01Q7MPpmnDrZdEY5QysHaX2weHU6niIBFRRZy9lo2UXHzq8qoABH3+Co
 A9URIYnImoAN+0TyDnljFamcybg7biJhm6zIEG8LVcaedyxRQk6/P6nG1KNswEcecsu5OswCEL/
 ahqOzQyKVKNogeiWdQuQxsngB7dqXEk/9AOVxOxUqvzlJE2M8bne6+5SIfZE8lEnDerW9va+Hmn
 2ouCIrtnQuK8HTu3TRPCy6aDC1NBqJF/g2gCBcKZDjGM9j48bfcuMrFiZPkiYho6esPuDIgUYxN
 IK4LYcJx4KxTFa4x1yObFVG1PylKJmFFrrZAtjevQSQzOj2tYZtTrZWq258sTVwXPZdkIjuxi17
 iPK4uc62juDtfivg6V7pJsT1DL9RwV11R8dz8OsBxPXdOF4sceFLM86R8HidXUUs6Xj14I0KEcW
 7HLbM8wySR3dsOa48=
X-Received: by 2002:a05:600d:11a:b0:4bb:6ac0:6dc1 with SMTP id
 5b1f17b1804b1-4bc279a18b3mr2647155e9.2.1796925343542; 
 Thu, 10 Dec 2026 09:55:43 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e029006a91sm13779114f8f.35.2026.12.10.09.55.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 09:55:43 -0800 (PST)
X-Google-Original-From: "Lev Stipakov (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Thu, 10 Dec 2026 17:55:40 +0000
To: Ralf Lici <ralf@mandelbit.com>, Steffan Karger <steffan@karger.me>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 31
X-Gerrit-Change-Id: I55da68cc341bcfc707fd34ca2f84ff9b6a55501f
X-Gerrit-Change-Number: 1746
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/1746?usp=email>
X-Gerrit-Commit: 21ecf98d5a719ae7f8ffc0f926b08af854c95096
In-Reply-To: <gerrit.1782719911000.I55da68cc341bcfc707fd34ca2f84ff9b6a55501f@gerrit.openvpn.net>
References: <gerrit.1782719911000.I55da68cc341bcfc707fd34ca2f84ff9b6a55501f@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzgyNzE5OTExMDAwLkk1NWRhNjhjYzM0MWJjZmM3MDdmZDM0Y2EyZjg0ZmY5YjZhNTU1MDFmQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <5f3d6b3e22bdf1f1f2d78839e63f87fdb7a51c39-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xbiMw-000000000eJ-3Ieg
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
From: "Lev Stipakov \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: lstipakov@gmail.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, ralf@mandelbit.com, steffan@karger.me
Cc: "Lev Stipakov \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============0199914621803282252=="
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============0199914621803282252==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="hQvP/5vF0is="; charset=UTF-8

--hQvP/5vF0is=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Lev Stipakov, Ralf Lici=
, Steffan Karger=2E

Hello Arne Schwabe, Ralf Lici, Steffan Karger, 

I'd l=
ike you to reexamine a change=2E Please visit

    https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/1746?usp=3Demail

to look at the new patch set (#31)=2E
=

The following approvals got outdated and were removed:
Code-Review-1 by St=
effan Karger


Change subject: probe: Add probe-result ranking for server s=
election
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

prob=
e: Add probe-result ranking for server selection

Add probe_rank_results(),=
 which orders probe results best-first, following
the selection algorithm i=
n the "probe request and probe reply" section of
the OpenVPN wire protocol =
spec: responders before non-responders,
responders grouped by priority (low=
est value first), and within a priority
group the candidates -- those whose=
 RTT is within the margin of the
fastest -- ahead of the rest, in weighted-=
random order so load is
distributed by weight, weight-0 candidates last=2E =
Non-candidates follow by
RTT=2E

The margin is the client's own setting whe=
n it configured one, else the
max_latency_diff the fastest target advertise=
d; when several tie for the
fastest, the smallest of their values applies, =
so the result does not
depend on the configured order=2E

The candidates ar=
e a prefix of the RTT-sorted run, so the split needs a
count rather than a =
partition, and the ranking allocates nothing=2E

The RNG is a parameter rat=
her than a direct get_random() call, so this
module stays free of the crypt=
o layer and the weighted ordering is
deterministically testable=2E

Exercis=
ed by unit tests; the client probe path calls it in a follow-up=2E

Change-=
Id: I55da68cc341bcfc707fd34ca2f84ff9b6a55501f
Signed-off-by: Lev Stipakov <=
lev@openvpn=2Enet>
---
M src/openvpn/probe=2Ec
M src/openvpn/probe=2Eh
M te=
sts/unit_tests/openvpn/test_pkt=2Ec
M tests/unit_tests/openvpn/test_probe=
=2Ec
M tests/unit_tests/openvpn/test_probe=2Eh
5 files changed, 509 inserti=
ons(+), 1 deletion(-)


  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openv=
pn refs/changes/46/1746/31

diff --git a/src/openvpn/probe=2Ec b/src/openvp=
n/probe=2Ec
index 27de23a=2E=2E3d718b0 100644
--- a/src/openvpn/probe=2Ec
+=
++ b/src/openvpn/probe=2Ec
@@ -28,6 +28,7 @@
 
 #include "probe=2Eh"
 #incl=
ude "control_msg=2Eh"
+#include "integer=2Eh"
 
 bool
 probe_request_write(=
struct buffer *buf, const struct probe_request *r)
@@ -128,3 +129,146 @@
  =
   }
     return probe_timestamp_in_window(req->timestamp, now, window_secs=
) ? PROBE_OK : PROBE_STALE;
 }
+
+/* Base ordering: responders before non-r=
esponders, then by priority (lower
+ * first), then by RTT (lower first), t=
hen by original index for determinism=2E
+ * This groups responders into pr=
iority runs pre-sorted by RTT, which the
+ * candidate-band step below reli=
es on (run[0] is the fastest in its group)=2E */
+static int
+probe_result_=
compare(const void *a, const void *b)
+{
+    const struct probe_result *ra=
 =3D a;
+    const struct probe_result *rb =3D b;
+
+    if (ra->responded =
&& rb->responded)
+    {
+        /* both answered: lowest priority first, =
then lowest RTT */
+        if (ra->reply=2Epriority !=3D rb->reply=2Eprior=
ity)
+        {
+            return ra->reply=2Epriority < rb->reply=2Eprio=
rity ? -1 : 1;
+        }
+        if (ra->rtt_ms !=3D rb->rtt_ms)
+       =
 {
+            return ra->rtt_ms < rb->rtt_ms ? -1 : 1;
+        }
+    }
=
+    else if (ra->responded)
+    {
+        return -1; /* only a answered:=
 it ranks first */
+    }
+    else if (rb->responded)
+    {
+        retu=
rn 1; /* only b answered */
+    }
+
+    /* neither answered, or all keys =
equal: keep the configured order */
+    return ra->index - rb->index;
+}
+=

+/* The candidate-band margin (ms) of an RTT-sorted priority run[0=2E=2Em)=
: the
+ * client's own setting when it has one, else the max_latency_diff o=
f the
+ * fastest target=2E When several tie for the fastest, the smallest =
of their
+ * values applies, so the band does not depend on the configured =
order=2E */
+static unsigned int
+probe_effective_margin(const struct probe=
_result *run, int m, int client_margin)
+{
+    if (client_margin >=3D 0)
+=
    {
+        return (unsigned int)client_margin;
+    }
+    unsigned int=
 margin =3D run[0]=2Ereply=2Emax_latency_diff;
+    for (int k =3D 1; k < m=
 && run[k]=2Ertt_ms =3D=3D run[0]=2Ertt_ms; k++)
+    {
+        margin =3D=
 min_uint(margin, run[k]=2Ereply=2Emax_latency_diff);
+    }
+    return ma=
rgin;
+}
+
+/* Reorder cand[0=2E=2Enc) into weighted-random order by reply=
=2Eweight, as in the
+ * "probe request and probe reply" section of the Ope=
nVPN wire protocol spec:
+ * each position is filled by a remaining entry c=
hosen with probability
+ * proportional to its weight, and the weight-0 ent=
ries come last in their
+ * current (RTT-sorted) order=2E */
+static void
+=
probe_weighted_order(struct probe_result *cand, int nc, int64_t (*rng)(void=
))
+{
+    for (int pos =3D 0; pos < nc; pos++)
+    {
+        int64_t sum=
 =3D 0;
+        for (int k =3D pos; k < nc; k++)
+        {
+            s=
um +=3D cand[k]=2Ereply=2Eweight;
+        }
+        int chosen =3D pos;
+=
        if (sum > 0)
+        {
+            int64_t r =3D rng() % sum;
+  =
          int64_t acc =3D 0;
+            for (int k =3D pos; k < nc; k++)
=
+            {
+                acc +=3D cand[k]=2Ereply=2Eweight;
+       =
         if (acc > r)
+                {
+                    chosen =3D k;=

+                    break;
+                }
+            }
+        }
+=
        /* Move the chosen entry to pos, keeping the rest in RTT order (the=

+         * selected entry is removed from the list, not swapped)=2E */
+ =
       struct probe_result sel =3D cand[chosen];
+        for (int k =3D ch=
osen; k > pos; k--)
+        {
+            cand[k] =3D cand[k - 1];
+     =
   }
+        cand[pos] =3D sel;
+    }
+}
+
+/* Reorder one priority run (=
run[0=2E=2Em), already RTT-sorted) in place: the
+ * candidates compete on =
weight, the rest keep their RTT order behind them=2E */
+static void
+probe=
_order_priority_run(struct probe_result *run, int m, int client_margin, int=
64_t (*rng)(void))
+{
+    if (m <=3D 1)
+    {
+        return;
+    }
+
+=
    /* run is RTT-sorted, so the candidates are exactly its prefix; the ban=
d is
+     * inclusive, so the fastest is always one=2E */
+    const unsig=
ned int margin =3D probe_effective_margin(run, m, client_margin);
+    int =
nc =3D 0;
+    while (nc < m && run[nc]=2Ertt_ms - run[0]=2Ertt_ms <=3D mar=
gin)
+    {
+        nc++;
+    }
+
+    probe_weighted_order(run, nc, rng)=
;
+}
+
+void
+probe_rank_results(struct probe_result *results, int n, int c=
lient_margin, int64_t (*rng)(void))
+{
+    if (n <=3D 1)
+    {
+        r=
eturn;
+    }
+
+    /* Base order: responders first, grouped by priority, =
RTT-sorted within=2E */
+    qsort(results, (size_t)n, sizeof(*results), pr=
obe_result_compare);
+
+    /* Reorder each priority run of responders by c=
andidate-band + weight=2E */
+    int i =3D 0;
+    while (i < n && results=
[i]=2Eresponded)
+    {
+        int j =3D i;
+        while (j < n && resu=
lts[j]=2Eresponded
+               && results[j]=2Ereply=2Epriority =3D=3D =
results[i]=2Ereply=2Epriority)
+        {
+            j++;
+        }
+   =
     probe_order_priority_run(results + i, j - i, client_margin, rng);
+   =
     i =3D j;
+    }
+}
diff --git a/src/openvpn/probe=2Eh b/src/openvpn/pr=
obe=2Eh
index 901ebd9=2E=2Eeb747b44 100644
--- a/src/openvpn/probe=2Eh
+++ =
b/src/openvpn/probe=2Eh
@@ -216,4 +216,43 @@
 enum probe_verdict probe_requ=
est_check(struct buffer *payload, uint64_t now, uint64_t window_secs,
     =
                                   struct probe_request *req);
 
+/**
+ * O=
utcome of probing one target, used to order targets best-first=2E
+ * @c rt=
t_ms and @c reply are only meaningful when @c responded is true=2E
+ */
+st=
ruct probe_result
+{
+    int index;                /**< caller's identifie=
r for the target; must be
+                               *   unique, it br=
eaks ties deterministically */
+    bool responded;           /**< the targ=
et answered the probe */
+    unsigned int rtt_ms;      /**< probe round-tr=
ip time in ms */
+    struct probe_reply reply; /**< the values the server =
advertised */
+};
+
+/**
+ * Order results best-first, in place, per the se=
rver-probe selection policy:
+ *   - targets that responded rank before tho=
se that did not (non-responders
+ *     keep their original relative order,=
 last);
+ *   - responders are grouped by priority, lowest priority value f=
irst;
+ *   - within a priority group, the "candidates" are the responders =
whose RTT is
+ *     no more than the margin larger than the fastest one's,=
 so the fastest is
+ *     always one=2E The margin is the client's own set=
ting, else the
+ *     max_latency_diff of the fastest target (the smallest=
 one when several
+ *     tie)=2E Candidates are ordered ahead of non-candi=
dates;
+ *   - candidates are ordered by weighted-random selection, so a se=
rver is
+ *     chosen first with probability proportional to its weight; w=
eight-0
+ *     candidates come last=2E Non-candidates follow, ordered by R=
TT=2E
+ *
+ * This is the algorithm of the "probe request and probe reply" =
section of the
+ * OpenVPN wire protocol spec=2E
+ *
+ * @param results    =
    results to reorder in place
+ * @param n              number of results=

+ * @param client_margin  client's candidate-band margin in ms, or < 0 if =
the
+ *                       client did not set one
+ * @param rng        =
    returns a non-negative random value (e=2Eg=2E get_random)
+ */
+void pr=
obe_rank_results(struct probe_result *results, int n, int client_margin,
+ =
                       int64_t (*rng)(void));
+
 #endif /* ifndef PROBE_H *=
/
diff --git a/tests/unit_tests/openvpn/test_pkt=2Ec b/tests/unit_tests/ope=
nvpn/test_pkt=2Ec
index cfb3a3b=2E=2Ea9bdf65 100644
--- a/tests/unit_tests/=
openvpn/test_pkt=2Ec
+++ b/tests/unit_tests/openvpn/test_pkt=2Ec
@@ -987,7 =
+987,20 @@
         cmocka_unit_test(test_probe_reply_find_skips_unknown),
=
         cmocka_unit_test(test_probe_reply_find_rejects_unknown_mandatory),=

         cmocka_unit_test(test_probe_reply_find_missing),
-        cmocka_=
unit_test(test_probe_reply_find_request_tlv)
+        cmocka_unit_test(test=
_probe_reply_find_request_tlv),
+        cmocka_unit_test(test_rank_respond=
er_before_nonresponder),
+        cmocka_unit_test(test_rank_by_priority),
=
+        cmocka_unit_test(test_rank_candidate_band),
+        cmocka_unit_t=
est(test_rank_advertised_margin),
+        cmocka_unit_test(test_rank_clien=
t_margin_overrides_advertised),
+        cmocka_unit_test(test_rank_adverti=
sed_zero_margin),
+        cmocka_unit_test(test_rank_slower_servers_margin=
_has_no_effect),
+        cmocka_unit_test(test_rank_zero_margin_weights_ti=
es),
+        cmocka_unit_test(test_rank_margin_boundary_is_inclusive),
+  =
      cmocka_unit_test(test_rank_weighted_selection),
+        cmocka_unit_=
test(test_rank_weighted_keeps_rtt_order_of_rest),
+        cmocka_unit_test=
(test_rank_tied_fastest_smallest_margin),
+        cmocka_unit_test(test_ra=
nk_nonresponders_last)
     };
 
     return cmocka_run_group_tests_name("p=
kt tests", tests, NULL, NULL);
diff --git a/tests/unit_tests/openvpn/test_p=
robe=2Ec b/tests/unit_tests/openvpn/test_probe=2Ec
index d1272117=2E=2Eb053=
53c 100644
--- a/tests/unit_tests/openvpn/test_probe=2Ec
+++ b/tests/unit_t=
ests/openvpn/test_probe=2Ec
@@ -708,3 +708,289 @@
 
     gc_free(&gc);
 }
+=

+/* Deterministic RNG stubs for the weighted-selection ordering=2E rank_rn=
g_zero
+ * makes the weighted draw always pick the first remaining candidat=
e, preserving
+ * order; rank_rng_fixed returns a value we set to land in a=
 chosen weight slice=2E */
+static int64_t
+rank_rng_zero(void)
+{
+    ret=
urn 0;
+}
+
+static int64_t rank_rng_value;
+static int64_t
+rank_rng_fixed=
(void)
+{
+    return rank_rng_value;
+}
+
+/* Picking a weighted entry mus=
t not disturb the RTT order of the entries it
+ * was picked ahead of: the =
selection is removed, not swapped=2E */
+void
+test_rank_weighted_keeps_rtt=
_order_of_rest(void **state)
+{
+    /* same priority, all in band; only th=
e slowest advertises a weight, so it
+     * is drawn first and the two wei=
ght-0 entries must follow in RTT order=2E */
+    struct probe_result r[] =
=3D {
+        { =2Eindex =3D 0, =2Eresponded =3D true, =2Ertt_ms =3D 20, =
=2Ereply =3D { =2Epriority =3D 10, =2Eweight =3D 0 } },
+        { =2Eindex=
 =3D 1, =2Eresponded =3D true, =2Ertt_ms =3D 30, =2Ereply =3D { =2Epriority=
 =3D 10, =2Eweight =3D 0 } },
+        { =2Eindex =3D 2, =2Eresponded =3D t=
rue, =2Ertt_ms =3D 40, =2Ereply =3D { =2Epriority =3D 10, =2Eweight =3D 10 =
} },
+    };
+
+    rank_rng_value =3D 0;
+    probe_rank_results(r, 3, 100=
, rank_rng_fixed);
+
+    assert_int_equal(r[0]=2Eindex, 2); /* the only we=
ighted entry wins the draw */
+    assert_int_equal(r[1]=2Eindex, 0); /* 20=
 ms before 30 ms */
+    assert_int_equal(r[2]=2Eindex, 1);
+}
+
+/* Respon=
ders rank ahead of non-responders regardless of index order=2E */
+void
+te=
st_rank_responder_before_nonresponder(void **state)
+{
+    struct probe_re=
sult r[] =3D {
+        { =2Eindex =3D 0, =2Eresponded =3D false },
+      =
  { =2Eindex =3D 1, =2Eresponded =3D true, =2Ereply =3D { =2Epriority =3D 1=
00, =2Eweight =3D 50 } },
+    };
+    probe_rank_results(r, 2, 10, rank_rn=
g_zero);
+    assert_int_equal(r[0]=2Eindex, 1);
+    assert_int_equal(r[1]=
=2Eindex, 0);
+}
+
+/* Among responders, the lowest priority value wins (an=
 absolute ordering)=2E */
+void
+test_rank_by_priority(void **state)
+{
+  =
  struct probe_result r[] =3D {
+        { =2Eindex =3D 0, =2Eresponded =3D=
 true, =2Ereply =3D { =2Epriority =3D 20, =2Eweight =3D 50 } },
+        { =
=2Eindex =3D 1, =2Eresponded =3D true, =2Ereply =3D { =2Epriority =3D 5, =
=2Eweight =3D 50 } },
+        { =2Eindex =3D 2, =2Eresponded =3D true, =2E=
reply =3D { =2Epriority =3D 10, =2Eweight =3D 50 } },
+    };
+    probe_ra=
nk_results(r, 3, 10, rank_rng_zero);
+    assert_int_equal(r[0]=2Eindex, 1)=
; /* priority 5 */
+    assert_int_equal(r[1]=2Eindex, 2); /* priority 10 *=
/
+    assert_int_equal(r[2]=2Eindex, 0); /* priority 20 */
+}
+
+/* Within=
 a priority, only servers within the latency margin of the fastest are
+ * =
candidates; a slower (out-of-band) server ranks behind a faster one no matt=
er
+ * how large its weight=2E */
+void
+test_rank_candidate_band(void **st=
ate)
+{
+    struct probe_result r[] =3D {
+        { =2Eindex =3D 0,
+    =
      =2Eresponded =3D true,
+          =2Ertt_ms =3D 100,
+          =2Ere=
ply =3D { =2Epriority =3D 10, =2Eweight =3D 1000 } },
+        { =2Eindex =
=3D 1, =2Eresponded =3D true, =2Ertt_ms =3D 20, =2Ereply =3D { =2Epriority =
=3D 10, =2Eweight =3D 1 } },
+    };
+    /* margin 10ms: 20ms is fastest; =
100ms is 80ms slower -> out of band */
+    probe_rank_results(r, 2, 10, ra=
nk_rng_zero);
+    assert_int_equal(r[0]=2Eindex, 1); /* fast, in-band, des=
pite tiny weight */
+    assert_int_equal(r[1]=2Eindex, 0); /* slow, out-of=
-band, despite huge weight */
+}
+
+/* The fastest remote's advertised max_=
latency_diff admits slower remotes into
+ * the weighted draw=2E */
+void
+=
test_rank_advertised_margin(void **state)
+{
+    struct probe_result r[] =
=3D {
+        { =2Eindex =3D 0,
+          =2Eresponded =3D true,
+       =
   =2Ertt_ms =3D 20,
+          =2Ereply =3D { =2Epriority =3D 10, =2Eweigh=
t =3D 1, =2Emax_latency_diff =3D 200 } },
+        { =2Eindex =3D 1,
+     =
     =2Eresponded =3D true,
+          =2Ertt_ms =3D 100,
+          =2Erep=
ly =3D { =2Epriority =3D 10, =2Eweight =3D 1000 } },
+    };
+    /* Client=
 did not set a margin (-1), so the fastest server's advertised
+     * valu=
e applies: it says 200, so the 100ms server is a candidate 80ms
+     * beh=
ind it; with weight 1000 (slice [1,1001)) a draw of 500 selects it
+     * =
first=2E */
+    rank_rng_value =3D 500;
+    probe_rank_results(r, 2, -1, =
rank_rng_fixed);
+    assert_int_equal(r[0]=2Eindex, 1);
+}
+
+/* A client =
margin, even 0, overrides whatever the servers advertise=2E */
+void
+test_=
rank_client_margin_overrides_advertised(void **state)
+{
+    struct probe_=
result r[] =3D {
+        { =2Eindex =3D 0,
+          =2Eresponded =3D tru=
e,
+          =2Ertt_ms =3D 20,
+          =2Ereply =3D { =2Epriority =3D 1=
0, =2Eweight =3D 1, =2Emax_latency_diff =3D 200 } },
+        { =2Eindex =
=3D 1, =2Eresponded =3D true, =2Ertt_ms =3D 100, =2Ereply =3D { =2Epriority=
 =3D 10, =2Eweight =3D 1000 } },
+    };
+    /* With the fastest's adverti=
sed 200 ms the slow server would be a
+     * candidate (see test_rank_adve=
rtised_margin); the client's 0 leaves only
+     * the fastest=2E */
+    r=
ank_rng_value =3D 500;
+    probe_rank_results(r, 2, 0, rank_rng_fixed);
+ =
   assert_int_equal(r[0]=2Eindex, 0);
+    assert_int_equal(r[1]=2Eindex, 1=
);
+}
+
+/* A slower server's own margin does not admit it: with the fastes=
t advertising
+ * 0, the 100ms server is no candidate however wide its marg=
in or heavy its
+ * weight=2E */
+void
+test_rank_slower_servers_margin_has=
_no_effect(void **state)
+{
+    struct probe_result r[] =3D {
+        { =
=2Eindex =3D 0, =2Eresponded =3D true, =2Ertt_ms =3D 20, =2Ereply =3D { =2E=
priority =3D 10, =2Eweight =3D 1 } },
+        { =2Eindex =3D 1,
+         =
 =2Eresponded =3D true,
+          =2Ertt_ms =3D 100,
+          =2Ereply =
=3D { =2Epriority =3D 10, =2Eweight =3D 1000, =2Emax_latency_diff =3D 200 }=
 },
+    };
+    rank_rng_value =3D 500;
+    probe_rank_results(r, 2, -1, =
rank_rng_fixed);
+    assert_int_equal(r[0]=2Eindex, 0);
+}
+
+/* Among can=
didates, weight drives proportional selection: a draw is mapped to
+ * the =
server whose cumulative weight slice it falls in=2E */
+void
+test_rank_wei=
ghted_selection(void **state)
+{
+    /* equal priority and RTT -> both in =
band; weights 30 and 70, sum 100:
+     * index 0 owns [0,30), index 1 owns=
 [30,100)=2E */
+    const struct probe_result base[] =3D {
+        { =2Ei=
ndex =3D 0, =2Eresponded =3D true, =2Ertt_ms =3D 20, =2Ereply =3D { =2Eprio=
rity =3D 10, =2Eweight =3D 30 } },
+        { =2Eindex =3D 1, =2Eresponded =
=3D true, =2Ertt_ms =3D 20, =2Ereply =3D { =2Epriority =3D 10, =2Eweight =
=3D 70 } },
+    };
+    struct probe_result r[2];
+
+    memcpy(r, base, s=
izeof(base));
+    rank_rng_value =3D 10; /* falls in index 0's slice */
+ =
   probe_rank_results(r, 2, 50, rank_rng_fixed);
+    assert_int_equal(r[0]=
=2Eindex, 0);
+
+    memcpy(r, base, sizeof(base));
+    rank_rng_value =3D=
 50; /* falls in index 1's slice */
+    probe_rank_results(r, 2, 50, rank_=
rng_fixed);
+    assert_int_equal(r[0]=2Eindex, 1);
+}
+
+/* The fastest ad=
vertising 0 means "compare on latency alone": only remotes
+ * tying it are=
 candidates, so weight cannot float a slower one ahead of it=2E
+ * When th=
e fastest advertises a band, weight decides=2E */
+void
+test_rank_advertis=
ed_zero_margin(void **state)
+{
+    const struct probe_result base[] =3D {=

+        { =2Eindex =3D 0, =2Eresponded =3D true, =2Ertt_ms =3D 20, =2Erep=
ly =3D { =2Epriority =3D 10, =2Eweight =3D 1 } },
+        { =2Eindex =3D 1=
, =2Eresponded =3D true, =2Ertt_ms =3D 40, =2Ereply =3D { =2Epriority =3D 1=
0, =2Eweight =3D 1000 } },
+    };
+    struct probe_result r[2];
+
+    me=
mcpy(r, base, sizeof(base));
+    rank_rng_value =3D 500;
+    probe_rank_r=
esults(r, 2, -1, rank_rng_fixed);
+    assert_int_equal(r[0]=2Eindex, 0); /=
* fastest advertises 0 -> it wins */
+
+    memcpy(r, base, sizeof(base));
=
+    r[0]=2Ereply=2Emax_latency_diff =3D 50;
+    rank_rng_value =3D 500;  =
          /* falls in the weight-1000 slice [1,1001) */
+    probe_rank_res=
ults(r, 2, -1, rank_rng_fixed);
+    assert_int_equal(r[0]=2Eindex, 1); /* =
20ms behind but inside a 50ms band */
+}
+
+/* Targets tied at the fastest =
RTT are all candidates even at margin 0, so
+ * weight still distributes lo=
ad between them=2E */
+void
+test_rank_zero_margin_weights_ties(void **stat=
e)
+{
+    struct probe_result r[] =3D {
+        { =2Eindex =3D 0,
+      =
    =2Eresponded =3D true,
+          =2Ertt_ms =3D 20,
+          =2Ereply=
 =3D { =2Epriority =3D 10, =2Eweight =3D 1, =2Emax_latency_diff =3D 0 } },
=
+        { =2Eindex =3D 1,
+          =2Eresponded =3D true,
+          =2E=
rtt_ms =3D 20,
+          =2Ereply =3D { =2Epriority =3D 10, =2Eweight =3D =
1000, =2Emax_latency_diff =3D 0 } },
+    };
+    rank_rng_value =3D 500; /=
* falls in the weight-1000 slice [1,1001) */
+    probe_rank_results(r, 2, =
-1, rank_rng_fixed);
+    assert_int_equal(r[0]=2Eindex, 1);
+}
+
+/* A tar=
get exactly the fastest's advertised margin behind it is still a
+ * candid=
ate ("RTT minus the lowest RTT is less than or equal to the
+ * max_latency=
_diff of the fastest remote")=2E */
+void
+test_rank_margin_boundary_is_inc=
lusive(void **state)
+{
+    struct probe_result r[] =3D {
+        { =2Ein=
dex =3D 0,
+          =2Eresponded =3D true,
+          =2Ertt_ms =3D 20,
+=
          =2Ereply =3D { =2Epriority =3D 10, =2Eweight =3D 1, =2Emax_latenc=
y_diff =3D 10 } },
+        { =2Eindex =3D 1,
+          =2Eresponded =3D t=
rue,
+          =2Ertt_ms =3D 30,
+          =2Ereply =3D { =2Epriority =3D=
 10, =2Eweight =3D 1000 } },
+    };
+    rank_rng_value =3D 500;
+    prob=
e_rank_results(r, 2, -1, rank_rng_fixed);
+    assert_int_equal(r[0]=2Einde=
x, 1); /* exactly 10ms behind, in band, wins on weight */
+}
+
+/* When sev=
eral remotes tie for the fastest, the smallest of their advertised
+ * marg=
ins applies, whatever order they were configured in=2E */
+void
+test_rank_=
tied_fastest_smallest_margin(void **state)
+{
+    /* A and B answer at 20 =
ms advertising 50 and 0; C answers at 40 ms with a
+     * weight that wins=
 any draw it is in=2E With margin 0, C is no candidate=2E */
+    const str=
uct probe_result a =3D { =2Eindex =3D 0,
+                                 =
   =2Eresponded =3D true,
+                                    =2Ertt_ms =
=3D 20,
+                                    =2Ereply =3D { =2Epriority =3D=
 10, =2Emax_latency_diff =3D 50 } };
+    const struct probe_result b =3D {=
 =2Eindex =3D 1,
+                                    =2Eresponded =3D true=
,
+                                    =2Ertt_ms =3D 20,
+                 =
                   =2Ereply =3D { =2Epriority =3D 10, =2Emax_latency_diff =
=3D 0 } };
+    const struct probe_result c =3D { =2Eindex =3D 2,
+        =
                            =2Eresponded =3D true,
+                       =
             =2Ertt_ms =3D 40,
+                                    =2Erepl=
y =3D { =2Epriority =3D 10, =2Eweight =3D 1000 } };
+
+    struct probe_res=
ult ab[] =3D { a, b, c };
+    struct probe_result ba[] =3D { b, a, c }; /*=
 B configured first */
+    ba[0]=2Eindex =3D 0;
+    ba[1]=2Eindex =3D 1;
=
+
+    rank_rng_value =3D 500;
+    probe_rank_results(ab, 3, -1, rank_rng_=
fixed);
+    assert_int_equal(ab[2]=2Eindex, 2);
+
+    rank_rng_value =3D =
500;
+    probe_rank_results(ba, 3, -1, rank_rng_fixed);
+    assert_int_eq=
ual(ba[2]=2Eindex, 2);
+}
+
+/* Non-responders are placed last, keeping the=
ir original relative order=2E */
+void
+test_rank_nonresponders_last(void *=
*state)
+{
+    struct probe_result r[] =3D {
+        { =2Eindex =3D 0, =
=2Eresponded =3D false },
+        { =2Eindex =3D 1, =2Eresponded =3D true,=
 =2Ertt_ms =3D 20, =2Ereply =3D { =2Epriority =3D 10, =2Eweight =3D 50 } },=

+        { =2Eindex =3D 2, =2Eresponded =3D false },
+        { =2Eindex =
=3D 3, =2Eresponded =3D true, =2Ertt_ms =3D 20, =2Ereply =3D { =2Epriority =
=3D 10, =2Eweight =3D 50 } },
+    };
+    probe_rank_results(r, 4, 10, ran=
k_rng_zero);
+    assert_int_equal(r[0]=2Eindex, 1); /* responder (rng_zero=
 keeps order) */
+    assert_int_equal(r[1]=2Eindex, 3); /* responder */
+ =
   assert_int_equal(r[2]=2Eindex, 0); /* non-responder, original order kept=
 */
+    assert_int_equal(r[3]=2Eindex, 2);
+}
diff --git a/tests/unit_test=
s/openvpn/test_probe=2Eh b/tests/unit_tests/openvpn/test_probe=2Eh
index 52=
864cc=2E=2Ef503a34 100644
--- a/tests/unit_tests/openvpn/test_probe=2Eh
+++=
 b/tests/unit_tests/openvpn/test_probe=2Eh
@@ -79,4 +79,30 @@
 
 void test_=
probe_reply_find_request_tlv(void **state);
 
+void test_rank_responder_bef=
ore_nonresponder(void **state);
+
+void test_rank_by_priority(void **state)=
;
+
+void test_rank_candidate_band(void **state);
+
+void test_rank_adverti=
sed_margin(void **state);
+
+void test_rank_client_margin_overrides_adverti=
sed(void **state);
+
+void test_rank_advertised_zero_margin(void **state);
=
+
+void test_rank_slower_servers_margin_has_no_effect(void **state);
+
+voi=
d test_rank_zero_margin_weights_ties(void **state);
+
+void test_rank_margi=
n_boundary_is_inclusive(void **state);
+
+void test_rank_weighted_selection=
(void **state);
+
+void test_rank_weighted_keeps_rtt_order_of_rest(void **s=
tate);
+
+void test_rank_tied_fastest_smallest_margin(void **state);
+
+voi=
d test_rank_nonresponders_last(void **state);
+
 #endif

-- 
To view, visit=
 https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1746?usp=3Demail
To unsubscribe=
, or for help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/se=
ttings?usp=3Demail

Gerrit-MessageType: newpatchset
Gerrit-Project: openvpn=

Gerrit-Branch: master
Gerrit-Change-Id: I55da68cc341bcfc707fd34ca2f84ff9b6=
a55501f
Gerrit-Change-Number: 1746
Gerrit-PatchSet: 31
Gerrit-Owner: Lev St=
ipakov <lstipakov@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@=
rfc2549=2Eorg>
Gerrit-Reviewer: Ralf Lici <ralf@mandelbit=2Ecom>
Gerrit-Rev=
iewer: Steffan Karger <steffan@karger=2Eme>
Gerrit-CC: openvpn-devel <openv=
pn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Ralf Lici <ralf@mande=
lbit=2Ecom>
Gerrit-Attention: Lev Stipakov <lstipakov@gmail=2Ecom>
Gerrit-A=
ttention: Steffan Karger <steffan@karger=2Eme>
Gerrit-Attention: Arne Schwa=
be <arne-openvpn@rfc2549=2Eorg>

--hQvP/5vF0is=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Lev Stipakov, Ralf Lici, Steffan Karger=
=2E </p>
<p>Lev Stipakov <strong>uploaded patch set #31</strong> to this ch=
ange=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1746?us=
p=3Demail">View Change</a></p><p>The following approvals got outdated and w=
ere removed:
Code-Review-1 by Steffan Karger</p><pre class=3D"blocks" style=
=3D"font-family: monospace,monospace; white-space: pre-wrap;">probe: Add pr=
obe-result ranking for server selection<br><br>Add probe_rank_results(), wh=
ich orders probe results best-first, following<br>the selection algorithm i=
n the &quot;probe request and probe reply&quot; section of<br>the OpenVPN w=
ire protocol spec: responders before non-responders,<br>responders grouped =
by priority (lowest value first), and within a priority<br>group the candid=
ates -- those whose RTT is within the margin of the<br>fastest -- ahead of =
the rest, in weighted-random order so load is<br>distributed by weight, wei=
ght-0 candidates last=2E Non-candidates follow by<br>RTT=2E<br><br>The marg=
in is the client&#39;s own setting when it configured one, else the<br>max_=
latency_diff the fastest target advertised; when several tie for the<br>fas=
test, the smallest of their values applies, so the result does not<br>depen=
d on the configured order=2E<br><br>The candidates are a prefix of the RTT-=
sorted run, so the split needs a<br>count rather than a partition, and the =
ranking allocates nothing=2E<br><br>The RNG is a parameter rather than a di=
rect get_random() call, so this<br>module stays free of the crypto layer an=
d the weighted ordering is<br>deterministically testable=2E<br><br>Exercise=
d by unit tests; the client probe path calls it in a follow-up=2E<br><br>Ch=
ange-Id: I55da68cc341bcfc707fd34ca2f84ff9b6a55501f<br>Signed-off-by: Lev St=
ipakov &lt;lev@openvpn=2Enet&gt;<br>---<br>M src/openvpn/probe=2Ec<br>M src=
/openvpn/probe=2Eh<br>M tests/unit_tests/openvpn/test_pkt=2Ec<br>M tests/un=
it_tests/openvpn/test_probe=2Ec<br>M tests/unit_tests/openvpn/test_probe=2E=
h<br>5 files changed, 509 insertions(+), 1 deletion(-)<br><br></pre><pre cl=
ass=3D"blocks" style=3D"font-family: monospace,monospace; white-space: pre-=
wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/46/=
1746/31</pre><pre style=3D"font-family: monospace,monospace; white-space: p=
re-wrap;"><span>diff --git a/src/openvpn/probe=2Ec b/src/openvpn/probe=2Ec<=
/span><br><span>index 27de23a=2E=2E3d718b0 100644</span><br><span>--- a/src=
/openvpn/probe=2Ec</span><br><span>+++ b/src/openvpn/probe=2Ec</span><br><s=
pan>@@ -28,6 +28,7 @@</span><br><span> </span><br><span> #include &quot;pro=
be=2Eh&quot;</span><br><span> #include &quot;control_msg=2Eh&quot;</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+#include &quot;integer=2Eh&q=
uot;</span><br><span> </span><br><span> bool</span><br><span> probe_request=
_write(struct buffer *buf, const struct probe_request *r)</span><br><span>@=
@ -128,3 +129,146 @@</span><br><span>     }</span><br><span>     return pro=
be_timestamp_in_window(req-&gt;timestamp, now, window_secs) ? PROBE_OK : PR=
OBE_STALE;</span><br><span> }</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* Base o=
rdering: responders before non-responders, then by priority (lower</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+ * first), then by RTT (lowe=
r first), then by original index for determinism=2E</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+ * This groups responders into priority r=
uns pre-sorted by RTT, which the</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+ * candidate-band step below relies on (run[0] is the fastest =
in its group)=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
static int</span><br><span style=3D"color: hsl(120, 100%, 40%);">+probe_res=
ult_compare(const void *a, const void *b)</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    const struct probe_result *ra =3D a;</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    const struct probe_result *rb =3D b;</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    if (ra-&gt;responded &amp;&amp; rb-&gt;respo=
nded)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+        /* both answered: lo=
west priority first, then lowest RTT */</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+        if (ra-&gt;reply=2Epriority !=3D rb-&gt;reply=
=2Epriority)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
 {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            retur=
n ra-&gt;reply=2Epriority &lt; rb-&gt;reply=2Epriority ? -1 : 1;</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+        if (ra-&gt;rtt_ms !=3D rb-&gt;rt=
t_ms)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        {</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+            return ra-&g=
t;rtt_ms &lt; rb-&gt;rtt_ms ? -1 : 1;</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+        }</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    el=
se if (ra-&gt;responded)</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        r=
eturn -1; /* only a answered: it ranks first */</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    else if (rb-&gt;responded)</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+        return 1; /* only b answered */</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  /* neither answered, or all keys equal: keep the configured order */</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    return ra-&gt;index =
- rb-&gt;index;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+/* The candidate-band margin (ms) of an R=
TT-sorted priority run[0=2E=2Em): the</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+ * client&#39;s own setting when it has one, else the max=
_latency_diff of the</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+ * fastest target=2E When several tie for the fastest, the smallest of the=
ir</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * values applies=
, so the band does not depend on the configured order=2E */</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+static unsigned int</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+probe_effective_margin(const struct=
 probe_result *run, int m, int client_margin)</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    if (client_margin &gt;=3D 0)</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+        return (unsigned int)client_margin;</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    unsigned int margin =3D run[0]=2Ereply=2Emax_latency_d=
iff;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    for (int k =
=3D 1; k &lt; m &amp;&amp; run[k]=2Ertt_ms =3D=3D run[0]=2Ertt_ms; k++)</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+        margin =3D min_uint(margin, r=
un[k]=2Ereply=2Emax_latency_diff);</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    return margin;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+/* Reorder cand[0=2E=2Enc) into weigh=
ted-random order by reply=2Eweight, as in the</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+ * &quot;probe request and probe reply&quot; sect=
ion of the OpenVPN wire protocol spec:</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+ * each position is filled by a remaining entry chosen w=
ith probability</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * p=
roportional to its weight, and the weight-0 entries come last in their</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+ * current (RTT-sorted) =
order=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static v=
oid</span><br><span style=3D"color: hsl(120, 100%, 40%);">+probe_weighted_o=
rder(struct probe_result *cand, int nc, int64_t (*rng)(void))</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    for (int pos =3D 0; pos &lt; nc; pos++)</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        int64_t sum =3D 0;</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+        for (int k =3D pos; k &lt;=
 nc; k++)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        {<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+            sum +=3D=
 cand[k]=2Ereply=2Eweight;</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+        }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
     int chosen =3D pos;</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+        if (sum &gt; 0)</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+        {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
           int64_t r =3D rng() % sum;</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+            int64_t acc =3D 0;</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+            for (int k =3D pos; k &lt; nc; k++=
)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            {</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+                acc +=3D=
 cand[k]=2Ereply=2Eweight;</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+                if (acc &gt; r)</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+                {</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+                    chosen =3D k;</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+                    break;</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+                }</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+            }</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+        /* Move the chosen entry to pos, keeping the re=
st in RTT order (the</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+         * selected entry is removed from the list, not swapped)=2E */</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+        struct probe_re=
sult sel =3D cand[chosen];</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+        for (int k =3D chosen; k &gt; pos; k--)</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+            cand[k] =3D cand[k - 1];</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        cand[pos] =3D sel;</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* Reorder=
 one priority run (run[0=2E=2Em), already RTT-sorted) in place: the</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+ * candidates compete on we=
ight, the rest keep their RTT order behind them=2E */</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+static void</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+probe_order_priority_run(struct probe_result *run=
, int m, int client_margin, int64_t (*rng)(void))</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    if (m &lt;=3D 1)</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
       return;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    /* run is RTT-sorted, so the candi=
dates are exactly its prefix; the band is</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+     * inclusive, so the fastest is always one=2E */<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    const unsigned i=
nt margin =3D probe_effective_margin(run, m, client_margin);</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    int nc =3D 0;</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    while (nc &lt; m &amp;&amp; run[=
nc]=2Ertt_ms - run[0]=2Ertt_ms &lt;=3D margin)</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+        nc++;</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    probe_weighted_order(r=
un, nc, rng);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+void</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+probe_rank_results(struct probe_result *results, int n, =
int client_margin, int64_t (*rng)(void))</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    if (n &lt;=3D 1)</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        re=
turn;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    /* Base order: responders first, grouped by=
 priority, RTT-sorted within=2E */</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    qsort(results, (size_t)n, sizeof(*results), probe_result=
_compare);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    /* Reorder each priority=
 run of responders by candidate-band + weight=2E */</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    int i =3D 0;</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    while (i &lt; n &amp;&amp; results[i]=2E=
responded)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+        int j =3D i;</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+        while (j &lt; =
n &amp;&amp; results[j]=2Eresponded</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+               &amp;&amp; results[j]=2Ereply=2Epriority =3D=
=3D results[i]=2Ereply=2Epriority)</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+        {</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+            j++;</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+        }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
probe_order_priority_run(results + i, j - i, client_margin, rng);</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+        i =3D j;</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+}</span><br><span>diff --git a/src/openvpn/pro=
be=2Eh b/src/openvpn/probe=2Eh</span><br><span>index 901ebd9=2E=2Eeb747b44 =
100644</span><br><span>--- a/src/openvpn/probe=2Eh</span><br><span>+++ b/sr=
c/openvpn/probe=2Eh</span><br><span>@@ -216,4 +216,43 @@</span><br><span> e=
num probe_verdict probe_request_check(struct buffer *payload, uint64_t now,=
 uint64_t window_secs,</span><br><span>                                    =
    struct probe_request *req);</span><br><span> </span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+/**</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+ * Outcome of probing one target, used to order targets best-=
first=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * @c rtt_m=
s and @c reply are only meaningful when @c responded is true=2E</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+ */</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+struct probe_result</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    int index;                /**&lt; caller&#39;s identifier for=
 the target; must be</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+                               *   unique, it breaks ties deterministicall=
y */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    bool respon=
ded;           /**&lt; the target answered the probe */</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    unsigned int rtt_ms;      /**&lt; p=
robe round-trip time in ms */</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    struct probe_reply reply; /**&lt; the values the server adver=
tised */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+};</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+/**</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+ * Order results best-first, in place, per the server-probe sel=
ection policy:</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *   =
- targets that responded rank before those that did not (non-responders</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+ *     keep their origi=
nal relative order, last);</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+ *   - responders are grouped by priority, lowest priority value fir=
st;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *   - within a =
priority group, the &quot;candidates&quot; are the responders whose RTT is<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *     no more than =
the margin larger than the fastest one&#39;s, so the fastest is</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+ *     always one=2E The margin=
 is the client&#39;s own setting, else the</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+ *     max_latency_diff of the fastest target (the s=
mallest one when several</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+ *     tie)=2E Candidates are ordered ahead of non-candidates;</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+ *   - candidates are order=
ed by weighted-random selection, so a server is</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+ *     chosen first with probability proportion=
al to its weight; weight-0</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+ *     candidates come last=2E Non-candidates follow, ordered by RTT=
=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+ * This is the algorithm of the &=
quot;probe request and probe reply&quot; section of the</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+ * OpenVPN wire protocol spec=2E</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+ * @param results        results to reord=
er in place</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * @para=
m n              number of results</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+ * @param client_margin  client&#39;s candidate-band margin =
in ms, or &lt; 0 if the</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+ *                       client did not set one</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+ * @param rng            returns a non-ne=
gative random value (e=2Eg=2E get_random)</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+ */</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+void probe_rank_results(struct probe_result *results, int n, int clie=
nt_margin,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+         =
               int64_t (*rng)(void));</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+</span><br><span> #endif /* ifndef PROBE_H */</span><br><=
span>diff --git a/tests/unit_tests/openvpn/test_pkt=2Ec b/tests/unit_tests/=
openvpn/test_pkt=2Ec</span><br><span>index cfb3a3b=2E=2Ea9bdf65 100644</spa=
n><br><span>--- a/tests/unit_tests/openvpn/test_pkt=2Ec</span><br><span>+++=
 b/tests/unit_tests/openvpn/test_pkt=2Ec</span><br><span>@@ -987,7 +987,20 =
@@</span><br><span>         cmocka_unit_test(test_probe_reply_find_skips_un=
known),</span><br><span>         cmocka_unit_test(test_probe_reply_find_rej=
ects_unknown_mandatory),</span><br><span>         cmocka_unit_test(test_pro=
be_reply_find_missing),</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-        cmocka_unit_test(test_probe_reply_find_request_tlv)</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+        cmocka_unit_test(test_pro=
be_reply_find_request_tlv),</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+        cmocka_unit_test(test_rank_responder_before_nonresponder),<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+        cmocka_unit_=
test(test_rank_by_priority),</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+        cmocka_unit_test(test_rank_candidate_band),</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+        cmocka_unit_test(test_rank=
_advertised_margin),</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+        cmocka_unit_test(test_rank_client_margin_overrides_advertised),</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+        cmocka_unit_te=
st(test_rank_advertised_zero_margin),</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+        cmocka_unit_test(test_rank_slower_servers_margin_=
has_no_effect),</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
    cmocka_unit_test(test_rank_zero_margin_weights_ties),</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+        cmocka_unit_test(test_rank_ma=
rgin_boundary_is_inclusive),</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+        cmocka_unit_test(test_rank_weighted_selection),</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+        cmocka_unit_test(test_=
rank_weighted_keeps_rtt_order_of_rest),</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+        cmocka_unit_test(test_rank_tied_fastest_smalles=
t_margin),</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        c=
mocka_unit_test(test_rank_nonresponders_last)</span><br><span>     };</span=
><br><span> </span><br><span>     return cmocka_run_group_tests_name(&quot;=
pkt tests&quot;, tests, NULL, NULL);</span><br><span>diff --git a/tests/uni=
t_tests/openvpn/test_probe=2Ec b/tests/unit_tests/openvpn/test_probe=2Ec</s=
pan><br><span>index d1272117=2E=2Eb05353c 100644</span><br><span>--- a/test=
s/unit_tests/openvpn/test_probe=2Ec</span><br><span>+++ b/tests/unit_tests/=
openvpn/test_probe=2Ec</span><br><span>@@ -708,3 +708,289 @@</span><br><spa=
n> </span><br><span>     gc_free(&amp;gc);</span><br><span> }</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+/* Deterministic RNG stubs for the weighted-selectio=
n ordering=2E rank_rng_zero</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+ * makes the weighted draw always pick the first remaining candidat=
e, preserving</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * ord=
er; rank_rng_fixed returns a value we set to land in a chosen weight slice=
=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static int64_=
t</span><br><span style=3D"color: hsl(120, 100%, 40%);">+rank_rng_zero(void=
)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    return 0;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+sta=
tic int64_t rank_rng_value;</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+static int64_t</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+rank_rng_fixed(void)</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    return ran=
k_rng_value;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+/* Picking a weighted entry must not disturb=
 the RTT order of the entries it</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+ * was picked ahead of: the selection is removed, not swapped=
=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+void</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+test_rank_weighted_keeps_rtt=
_order_of_rest(void **state)</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* sa=
me priority, all in band; only the slowest advertises a weight, so it</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+     * is drawn first and=
 the two weight-0 entries must follow in RTT order=2E */</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    struct probe_result r[] =3D {</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+        { =2Eindex =3D 0=
, =2Eresponded =3D true, =2Ertt_ms =3D 20, =2Ereply =3D { =2Epriority =3D 1=
0, =2Eweight =3D 0 } },</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+        { =2Eindex =3D 1, =2Eresponded =3D true, =2Ertt_ms =3D 30, =2Er=
eply =3D { =2Epriority =3D 10, =2Eweight =3D 0 } },</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        { =2Eindex =3D 2, =2Eresponded =
=3D true, =2Ertt_ms =3D 40, =2Ereply =3D { =2Epriority =3D 10, =2Eweight =
=3D 10 } },</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    };</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    rank_rng_value =3D 0;</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    probe_rank_results(r, 3, 100, =
rank_rng_fixed);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(r=
[0]=2Eindex, 2); /* the only weighted entry wins the draw */</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(r[1]=2Eindex,=
 0); /* 20 ms before 30 ms */</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    assert_int_equal(r[2]=2Eindex, 1);</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* Respo=
nders rank ahead of non-responders regardless of index order=2E */</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+void</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+test_rank_responder_before_nonresponder(v=
oid **state)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct probe_result r=
[] =3D {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        { =
=2Eindex =3D 0, =2Eresponded =3D false },</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+        { =2Eindex =3D 1, =2Eresponded =3D true, =2Er=
eply =3D { =2Epriority =3D 100, =2Eweight =3D 50 } },</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    };</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    probe_rank_results(r, 2, 10, rank_rng_zero);</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(r[0]=
=2Eindex, 1);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    as=
sert_int_equal(r[1]=2Eindex, 0);</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+/* Among responders, the=
 lowest priority value wins (an absolute ordering)=2E */</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+void</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+test_rank_by_priority(void **state)</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    struct probe_result r[] =3D {</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        { =2Eindex =3D 0, =2Eresponded =
=3D true, =2Ereply =3D { =2Epriority =3D 20, =2Eweight =3D 50 } },</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+        { =2Eindex =3D 1, =
=2Eresponded =3D true, =2Ereply =3D { =2Epriority =3D 5, =2Eweight =3D 50 }=
 },</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        { =2Eind=
ex =3D 2, =2Eresponded =3D true, =2Ereply =3D { =2Epriority =3D 10, =2Eweig=
ht =3D 50 } },</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    probe_rank_res=
ults(r, 3, 10, rank_rng_zero);</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    assert_int_equal(r[0]=2Eindex, 1); /* priority 5 */</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(r[1]=2E=
index, 2); /* priority 10 */</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    assert_int_equal(r[2]=2Eindex, 0); /* priority 20 */</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+/* Within a priority, only servers within the latency margin of th=
e fastest are</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * can=
didates; a slower (out-of-band) server ranks behind a faster one no matter<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * how large its wei=
ght=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+void</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+test_rank_candidate_band(=
void **state)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct probe_result =
r[] =3D {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        { =
=2Eindex =3D 0,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
      =2Eresponded =3D true,</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+          =2Ertt_ms =3D 100,</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+          =2Ereply =3D { =2Epriority =3D 10, =2Eweight =
=3D 1000 } },</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
  { =2Eindex =3D 1, =2Eresponded =3D true, =2Ertt_ms =3D 20, =2Ereply =3D {=
 =2Epriority =3D 10, =2Eweight =3D 1 } },</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    };</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    /* margin 10ms: 20ms is fastest; 100ms is 80ms slower -&gt; ou=
t of band */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    pro=
be_rank_results(r, 2, 10, rank_rng_zero);</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    assert_int_equal(r[0]=2Eindex, 1); /* fast, in-ba=
nd, despite tiny weight */</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    assert_int_equal(r[1]=2Eindex, 0); /* slow, out-of-band, despite=
 huge weight */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+/* The fastest remote&#39;s advertised ma=
x_latency_diff admits slower remotes into</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+ * the weighted draw=2E */</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+void</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+test_rank_advertised_margin(void **state)</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    struct probe_result r[] =3D {</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        { =2Eindex =3D 0,</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+          =2Eresponded =3D true,</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+          =2Ertt_ms =
=3D 20,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+          =
=2Ereply =3D { =2Epriority =3D 10, =2Eweight =3D 1, =2Emax_latency_diff =3D=
 200 } },</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        { =
=2Eindex =3D 1,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
      =2Eresponded =3D true,</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+          =2Ertt_ms =3D 100,</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+          =2Ereply =3D { =2Epriority =3D 10, =2Eweight =
=3D 1000 } },</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    };=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* Client did n=
ot set a margin (-1), so the fastest server&#39;s advertised</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+     * value applies: it says 200,=
 so the 100ms server is a candidate 80ms</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+     * behind it; with weight 1000 (slice [1,1001)) a =
draw of 500 selects it</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+     * first=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    rank_rng_value =3D 500;</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    probe_rank_results(r, 2, -1, rank_rng_fixed);</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(r[0]=2Eindex, =
1);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+/* A client margin, even 0, overrides whatever the se=
rvers advertise=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+test_rank_cli=
ent_margin_overrides_advertised(void **state)</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    struct probe_result r[] =3D {</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+        { =2Eindex =3D 0,</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+          =2Eresponded =3D true,</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+          =2Ertt_ms =3D 20,</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+          =2Ereply =3D { =
=2Epriority =3D 10, =2Eweight =3D 1, =2Emax_latency_diff =3D 200 } },</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+        { =2Eindex =3D 1,=
 =2Eresponded =3D true, =2Ertt_ms =3D 100, =2Ereply =3D { =2Epriority =3D 1=
0, =2Eweight =3D 1000 } },</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    };</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /*=
 With the fastest&#39;s advertised 200 ms the slow server would be a</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+     * candidate (see test=
_rank_advertised_margin); the client&#39;s 0 leaves only</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+     * the fastest=2E */</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    rank_rng_value =3D 500;</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    probe_rank_results(r,=
 2, 0, rank_rng_fixed);</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    assert_int_equal(r[0]=2Eindex, 0);</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    assert_int_equal(r[1]=2Eindex, 1);</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+/* A slower server&#39;s own margin does not admit it: with the fastes=
t advertising</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * 0, =
the 100ms server is no candidate however wide its margin or heavy its</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+ * weight=2E */</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+void</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+test_rank_slower_servers_margin_has_no_effec=
t(void **state)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct probe_resul=
t r[] =3D {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
{ =2Eindex =3D 0, =2Eresponded =3D true, =2Ertt_ms =3D 20, =2Ereply =3D { =
=2Epriority =3D 10, =2Eweight =3D 1 } },</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+        { =2Eindex =3D 1,</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+          =2Eresponded =3D true,</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+          =2Ertt_ms =3D 100,</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+          =2Ereply =3D { =
=2Epriority =3D 10, =2Eweight =3D 1000, =2Emax_latency_diff =3D 200 } },</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    };</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    rank_rng_value =3D 500;</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    probe_rank_results(r, 2=
, -1, rank_rng_fixed);</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    assert_int_equal(r[0]=2Eindex, 0);</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* Among candid=
ates, weight drives proportional selection: a draw is mapped to</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+ * the server whose cumulative =
weight slice it falls in=2E */</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+test=
_rank_weighted_selection(void **state)</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    /* equal priority and RTT -&gt; both in band; weights 30 and 70, sum 1=
00:</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     * index 0 o=
wns [0,30), index 1 owns [30,100)=2E */</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    const struct probe_result base[] =3D {</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+        { =2Eindex =3D 0, =2Eres=
ponded =3D true, =2Ertt_ms =3D 20, =2Ereply =3D { =2Epriority =3D 10, =2Ewe=
ight =3D 30 } },</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
     { =2Eindex =3D 1, =2Eresponded =3D true, =2Ertt_ms =3D 20, =2Ereply =
=3D { =2Epriority =3D 10, =2Eweight =3D 70 } },</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    };</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    struct probe_result r[2];</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    memcpy(r, base, sizeof(base));</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    rank_rng_value =3D 10; /* falls in index 0&#39;s s=
lice */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    probe_ra=
nk_results(r, 2, 50, rank_rng_fixed);</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    assert_int_equal(r[0]=2Eindex, 0);</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    memcpy(r, base, sizeof(base));</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    rank_rng_value =3D 50; /* falls in in=
dex 1&#39;s slice */</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    probe_rank_results(r, 2, 50, rank_rng_fixed);</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    assert_int_equal(r[0]=2Eindex, 1);</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+/* The fastest advertising 0 means &quot;compare on latency =
alone&quot;: only remotes</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+ * tying it are candidates, so weight cannot float a slower one ahead=
 of it=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * When th=
e fastest advertises a band, weight decides=2E */</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+void</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+test_rank_advertised_zero_margin(void **state)</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    const struct probe_result base[] =3D {</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+        { =2Eindex =3D 0, =
=2Eresponded =3D true, =2Ertt_ms =3D 20, =2Ereply =3D { =2Epriority =3D 10,=
 =2Eweight =3D 1 } },</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+        { =2Eindex =3D 1, =2Eresponded =3D true, =2Ertt_ms =3D 40, =2Erep=
ly =3D { =2Epriority =3D 10, =2Eweight =3D 1000 } },</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    };</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    struct probe_result r[2];</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    memcpy(r, base, sizeof(base));</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    rank_rng_value =3D 500;</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    probe_rank_results(r, 2, -1, rank_rn=
g_fixed);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert=
_int_equal(r[0]=2Eindex, 0); /* fastest advertises 0 -&gt; it wins */</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    memcpy(r, base, sizeof(base));</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    r[0]=2Ereply=2Emax_latenc=
y_diff =3D 50;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    r=
ank_rng_value =3D 500;            /* falls in the weight-1000 slice [1,1001=
) */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    probe_rank_=
results(r, 2, -1, rank_rng_fixed);</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    assert_int_equal(r[0]=2Eindex, 1); /* 20ms behind but in=
side a 50ms band */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+/* Targets tied at the fastest RTT ar=
e all candidates even at margin 0, so</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+ * weight still distributes load between them=2E */</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+void</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+test_rank_zero_margin_weights_ties(void =
**state)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    struct probe_result r[] =
=3D {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        { =2Ei=
ndex =3D 0,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
  =2Eresponded =3D true,</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+          =2Ertt_ms =3D 20,</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+          =2Ereply =3D { =2Epriority =3D 10, =2Eweight =3D 1, =
=2Emax_latency_diff =3D 0 } },</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+        { =2Eindex =3D 1,</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+          =2Eresponded =3D true,</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+          =2Ertt_ms =3D 20,</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+          =2Ereply =3D { =2Epriority =
=3D 10, =2Eweight =3D 1000, =2Emax_latency_diff =3D 0 } },</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    };</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    rank_rng_value =3D 500; /* falls in the weigh=
t-1000 slice [1,1001) */</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    probe_rank_results(r, 2, -1, rank_rng_fixed);</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(r[0]=2Eindex, 1);</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+/* A target exactly the fastest&#39;s advertised margin be=
hind it is still a</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
* candidate (&quot;RTT minus the lowest RTT is less than or equal to the</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+ * max_latency_diff of=
 the fastest remote&quot;)=2E */</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+te=
st_rank_margin_boundary_is_inclusive(void **state)</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    struct probe_result r[] =3D {</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+        { =2Eindex =3D 0,</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+          =2Eresponded =3D true,</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+          =2Ertt_ms =3D 20,<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+          =2Ereply =
=3D { =2Epriority =3D 10, =2Eweight =3D 1, =2Emax_latency_diff =3D 10 } },<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+        { =2Eindex =
=3D 1,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+          =2E=
responded =3D true,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
          =2Ertt_ms =3D 30,</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+          =2Ereply =3D { =2Epriority =3D 10, =2Eweight =3D 1000 } }=
,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    };</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    rank_rng_value =3D 500;</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    probe_rank_results(=
r, 2, -1, rank_rng_fixed);</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    assert_int_equal(r[0]=2Eindex, 1); /* exactly 10ms behind, in ba=
nd, wins on weight */</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+/* When several remotes tie for the=
 fastest, the smallest of their advertised</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+ * margins applies, whatever order they were configu=
red in=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+void</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+test_rank_tied_fastest=
_smallest_margin(void **state)</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* =
A and B answer at 20 ms advertising 50 and 0; C answers at 40 ms with a</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+     * weight that wins=
 any draw it is in=2E With margin 0, C is no candidate=2E */</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    const struct probe_result a =
=3D { =2Eindex =3D 0,</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+                                    =2Eresponded =3D true,</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+                                  =
  =2Ertt_ms =3D 20,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
                                    =2Ereply =3D { =2Epriority =3D 10, =2Em=
ax_latency_diff =3D 50 } };</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    const struct probe_result b =3D { =2Eindex =3D 1,</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+                                 =
   =2Eresponded =3D true,</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+                                    =2Ertt_ms =3D 20,</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+                                   =
 =2Ereply =3D { =2Epriority =3D 10, =2Emax_latency_diff =3D 0 } };</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    const struct probe_resul=
t c =3D { =2Eindex =3D 2,</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+                                    =2Eresponded =3D true,</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+                              =
      =2Ertt_ms =3D 40,</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+                                    =2Ereply =3D { =2Epriority =3D 10, =
=2Eweight =3D 1000 } };</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct prob=
e_result ab[] =3D { a, b, c };</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    struct probe_result ba[] =3D { b, a, c }; /* B configured fi=
rst */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    ba[0]=2Ei=
ndex =3D 0;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    ba[1=
]=2Eindex =3D 1;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    rank_rng_value =3D=
 500;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    probe_rank=
_results(ab, 3, -1, rank_rng_fixed);</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    assert_int_equal(ab[2]=2Eindex, 2);</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    rank_rng_value =3D 500;</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    probe_rank_results(ba, 3, -1, rank_rng_fixed)=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equ=
al(ba[2]=2Eindex, 2);</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+/* Non-responders are placed last, =
keeping their original relative order=2E */</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+void</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+test_rank_nonresponders_last(void **state)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    struct probe_result r[] =3D {</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+        { =2Eindex =3D 0, =2Eresponded =3D fa=
lse },</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        { =2E=
index =3D 1, =2Eresponded =3D true, =2Ertt_ms =3D 20, =2Ereply =3D { =2Epri=
ority =3D 10, =2Eweight =3D 50 } },</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+        { =2Eindex =3D 2, =2Eresponded =3D false },</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+        { =2Eindex =3D 3, =
=2Eresponded =3D true, =2Ertt_ms =3D 20, =2Ereply =3D { =2Epriority =3D 10,=
 =2Eweight =3D 50 } },</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    };</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    probe_=
rank_results(r, 4, 10, rank_rng_zero);</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    assert_int_equal(r[0]=2Eindex, 1); /* responder (rng=
_zero keeps order) */</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    assert_int_equal(r[1]=2Eindex, 3); /* responder */</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(r[2]=2Eindex, 0);=
 /* non-responder, original order kept */</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    assert_int_equal(r[3]=2Eindex, 2);</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span>diff --git a/tes=
ts/unit_tests/openvpn/test_probe=2Eh b/tests/unit_tests/openvpn/test_probe=
=2Eh</span><br><span>index 52864cc=2E=2Ef503a34 100644</span><br><span>--- =
a/tests/unit_tests/openvpn/test_probe=2Eh</span><br><span>+++ b/tests/unit_=
tests/openvpn/test_probe=2Eh</span><br><span>@@ -79,4 +79,30 @@</span><br><=
span> </span><br><span> void test_probe_reply_find_request_tlv(void **state=
);</span><br><span> </span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+void test_rank_responder_before_nonresponder(void **state);</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+void test_rank_by_priority(void **state);</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+void test_rank_candidate_band(void **state);</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+void test_rank_advertised_margin(void **stat=
e);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+void test_rank_client_margin_overri=
des_advertised(void **state);</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+void test=
_rank_advertised_zero_margin(void **state);</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+void test_rank_slower_servers_margin_has_no_effect(void **state);</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+void test_rank_zero_margin_weights_ties(v=
oid **state);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+void test_rank_margin_bou=
ndary_is_inclusive(void **state);</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+void =
test_rank_weighted_selection(void **state);</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+void test_rank_weighted_keeps_rtt_order_of_rest(void **state);</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+void test_rank_tied_fastest_smallest_margin(vo=
id **state);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+void test_rank_nonresponde=
rs_last(void **state);</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+</span><br><span> #endif</span><br></pre><p>To view, visit <a href=3D"ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1746?usp=3Demail">change 1746</a>=
=2E To unsubscribe, or for help writing mail filters, visit <a href=3D"http=
s://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div it=
emscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itempr=
op=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D=
"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1746?usp=3Demail"/=
><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<div style=
=3D"display:none"> Gerrit-MessageType: newpatchset </div>
<div style=3D"dis=
play:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Ger=
rit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: I5=
5da68cc341bcfc707fd34ca2f84ff9b6a55501f </div>
<div style=3D"display:none">=
 Gerrit-Change-Number: 1746 </div>
<div style=3D"display:none"> Gerrit-Patc=
hSet: 31 </div>
<div style=3D"display:none"> Gerrit-Owner: Lev Stipakov &lt=
;lstipakov@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Revie=
wer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"d=
isplay:none"> Gerrit-Reviewer: Ralf Lici &lt;ralf@mandelbit=2Ecom&gt; </div=
>
<div style=3D"display:none"> Gerrit-Reviewer: Steffan Karger &lt;steffan@=
karger=2Eme&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-deve=
l &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"disp=
lay:none"> Gerrit-Attention: Ralf Lici &lt;ralf@mandelbit=2Ecom&gt; </div>
=
<div style=3D"display:none"> Gerrit-Attention: Lev Stipakov &lt;lstipakov@g=
mail=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Steffa=
n Karger &lt;steffan@karger=2Eme&gt; </div>
<div style=3D"display:none"> Ge=
rrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>

</b=
ody></html>
--hQvP/5vF0is=--


--===============0199914621803282252==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============0199914621803282252==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============0199914621803282252==--

