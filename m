Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D53E1606A329
	for <openvpn-devel@archiver.kernel.org>; Thu, 10 Dec 2026 12:15:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=V0FB69aq;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=GhUpq2JS;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=CKUlWaio;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=BTfoqV88
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=TcoC5pz2oSHhYrIXaaRTCwiHTUVp0XrS3giK4d9hNk0=; b=V0FB69aqBaJM2nyBijYuhnX+BG
	1OJGcAB0mNmvX3Ftpm/IlK2jnNxwRySSBb6QSYRH7qJY7Rv4TUMTkWLqG02vPmIoX3wHNvSuIUe7p
	Ww2O8Mybh0ChrCyvZ28vPMu/BCje4oOQH6KBiT1coktUD3Vxcito9z5DrXbzST3oHHIU=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xbd3y-000000000WW-1qao;
	Thu, 10 Dec 2026 12:15:54 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xbd3v-000000000W9-1TZv
 for openvpn-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 12:15:51 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=EJrJ+g1jZN0vJWvoWUlSQ13IjpEsYtOU8rBEvyo5WvI=; b=GhUpq2JSAZ9RGZAVXpcVdqVdKY
 5as+5w3gOEtHSU/7biS2ATFvxlg8lruehzZt+3LJW38x5gCDuV/RRPbcF90a2EpQ0+vrjrnLnytV7
 rYAsexbx15z5NPMNIb3rfeOrl7FFApLsON2B5Sy/P4H+HSqAH4EW4Wc9RuiGVoHhmPZ4=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=EJrJ+g1jZN0vJWvoWUlSQ13IjpEsYtOU8rBEvyo5WvI=; b=CKUlWaioZJtzIG15pNbK+sOK+S
 U56ydlMsP6nkLz6gkZ9EqJTUOKypLSgDSzrPV6vGIJSA6403MLrDQMDbv5fQH8WC7s8rbxzek64Dx
 PgoLDV858BTcHgzNGp3teDY0QtvUeBj+sA8h3qfrQt0UTovJtGTG6xtbjebb9F7tqC+A=;
Received: from mail-wr1-f48.google.com ([209.85.221.48])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xbd3q-000000006cB-25Fr for openvpn-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 12:15:51 +0000
Received: by mail-wr1-f48.google.com with SMTP id
 ffacd0b85a97d-48e47347279so1241032f8f.1
 for <openvpn-devel@lists.sourceforge.net>;
 Thu, 10 Dec 2026 04:15:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796904940; x=1797509740; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=EJrJ+g1jZN0vJWvoWUlSQ13IjpEsYtOU8rBEvyo5WvI=;
 b=BTfoqV88CVwHOMhIfap+ULDQYzDDcmyjd42uo2JFwljfTcXWiVu5qPubrsg4dD24lc
 mlBjHy8X6ro6lw/wU/yf58e0m6z7dcRETzFt4qimRm598goAuqY86j6nNHRDqUA9SuAe
 /OfsZXDTyHl7uv5gacq/sOSVMGP6ym4xMzRlvqCh6uE5CoEOhegkXL9lg5bS/4gSY71F
 zo3vYNcEF1ilzl3x0ed/+orb23TPo53OBroR7NWdl28wf5+dScnnyZSp7aDm+qxS7Zzj
 pbHgQViXdFetAfNV/tVr9JRzx66wC2DSxG8R7bIS5tB80cvkkFqT9r1fu39v3s5fYg0p
 XWpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796904940; x=1797509740;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=EJrJ+g1jZN0vJWvoWUlSQ13IjpEsYtOU8rBEvyo5WvI=;
 b=K6RVMqkyGRsyXmdeWpRFWCDus1HRqIl70X4g/MK/Y6br4UBQyjM7E2IOt0Qw88ww+A
 q4DzFYZa5V64ChbgVUJyGbexRVEsoAiQybeqm5lbSnwJ0Y9RJFyX679O2HyF3rPmXhu5
 /qR2jPlV5bRnK1Dc48TOcjFUZn2R4x/vC9w9D89zmxaHZfRqL9cb7A8THBd1tItRsWHv
 jsHPPbDeLlv8X2EsqSRsawtunfpM273zy+mN8p9bmrzjSwTevRCsQRvMhAn/5aXHSJE2
 06OXsBqrgIbTBq0bsg9pKn85X5mnyNwrbPWGwK/sUDwh1LexNYhsp4G98XshzoS+eEnj
 5a+g==
X-Gm-Message-State: APuU4Z8dDu0etsjuWWPKY++lqDt9HQNEz7+B4h5MJk0JZ2O4MNIcCXpi
 AC6Gv7urPSBa6M0cL84cgB25t31kNtyWf/rkKuLZRAd/f6/R+AE7fTbUhTEMlsmTarQg7PwZt41
 WnN+PxYnMzw3m667wI+4tTf5BeCaPVOB+2qoLPTkGSruOwEAEjBbjTzCk4ZO7eZbrB6UY
X-Gm-Gg: AZFdTZeBl2TN+VAdG/65RNp7ELYNQuk8POcNVoHW3tHz9dFU5EktyinUrlD6iE6lEzX
 +n2QDNiMNTv2cFRMpNRoKrX+i7Ucij83ccpiyxywhnqIYbfPirm2nve6RtDgoLPUPLt0JISvdBy
 WMcIW4YmGR9QUzx4BmR7i9Z/bvA+vE/cgc11/SKj3SYN9mKPvK2NIilPoQqLmiDffWR4vCcWYZl
 VFBxwgqgsDx/o7NxnWAxeepkg3cuYuvrpsxXF0lOyF/tFz5fX7+PXsOMj1xsifvZr6j48EJvp45
 6G3CsE4U3xfxeuOSyOMX7OrylQphp0tUPb2OKPUKO6HUeRz3Lk2jtWo1XmBxLbhpQ6frfAnLLlm
 WliRMIvRnHngEzwlFWyz/w27MCGk/FCN9ceGsZ64qsIoFmAnX7w9C0JHXkqmZJjlKeMhwGCyFzs
 jH1pdMd5rb8bQgDPDV6ctLFDled/vjyMAlpUGslVn0KEzLJZSA+/mHwDgBarGoaKII0lJnNKglQ
 YU1sOz5sWwT26kd8ATq9oCfWrFsgWGaK4Y0baam1GEyPQiRVBSEL8JPtAiU66smfJ3pvAW0zBtl
 Sh4Va69EKtFYshGw9p4uujdfMLPWIst3XYiQeoVpg0TZWMAqMeRN/WIhnug9scQ5bOOlKjyz0/W
 OjE0PkD3zwpLc4NbyiQpglAOxs1Hp93Xk1OspP0tOnyvuFgzUbYdyZs5RwgnZMtwjFbP5EmtJUH
 avNhHt3juqFn+cAmBpiNKR81u8KLQwG2YEFUmI
X-Received: by 2002:a05:600c:5246:b0:4bb:ea05:6f19 with SMTP id
 5b1f17b1804b1-4bc0ed1248fmr105269675e9.10.1796904939269; 
 Thu, 10 Dec 2026 04:15:39 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc1a02567esm56554495e9.9.2026.12.10.04.15.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 04:15:38 -0800 (PST)
X-Google-Original-From: "Lev Stipakov (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Thu, 10 Dec 2026 12:15:35 +0000
To: Ralf Lici <ralf@mandelbit.com>, Steffan Karger <steffan@karger.me>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 30
X-Gerrit-Change-Id: I55da68cc341bcfc707fd34ca2f84ff9b6a55501f
X-Gerrit-Change-Number: 1746
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/1746?usp=email>
X-Gerrit-Commit: fa938a84ee6389c25b06122643f930ae512a3644
In-Reply-To: <gerrit.1782719911000.I55da68cc341bcfc707fd34ca2f84ff9b6a55501f@gerrit.openvpn.net>
References: <gerrit.1782719911000.I55da68cc341bcfc707fd34ca2f84ff9b6a55501f@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzgyNzE5OTExMDAwLkk1NWRhNjhjYzM0MWJjZmM3MDdmZDM0Y2EyZjg0ZmY5YjZhNTU1MDFmQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <c36180789f76acecb782b1b20b07db9aef32d6e7-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xbd3q-000000006cB-25Fr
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
Content-Type: multipart/mixed; boundary="===============0675074827974643897=="
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============0675074827974643897==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="nlber82WoW0="; charset=UTF-8

--nlber82WoW0=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Lev Stipakov, Ralf Lici=
, Steffan Karger=2E

Hello Arne Schwabe, Ralf Lici, Steffan Karger, 

I'd l=
ike you to reexamine a change=2E Please visit

    https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/1746?usp=3Demail

to look at the new patch set (#30)=2E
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
5 files changed, 511 inserti=
ons(+), 1 deletion(-)


  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openv=
pn refs/changes/46/1746/30

diff --git a/src/openvpn/probe=2Ec b/src/openvp=
n/probe=2Ec
index 27de23a=2E=2E7ed9d69 100644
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
@@ -128,3 +129,147 @@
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
+            int64_t r =3D rng() % sum; /* =
uniform in [0, sum) */
+            int64_t acc =3D 0;
+            for (in=
t k =3D pos; k < nc; k++)
+            {
+                acc +=3D cand[k]=
=2Ereply=2Eweight;
+                if (acc > r)
+                {
+      =
              chosen =3D k;
+                    break;
+                }
=
+            }
+        }
+        /* Move the chosen entry to pos, keeping=
 the rest in RTT order (the
+         * selected entry is removed from the =
list, not swapped)=2E */
+        struct probe_result sel =3D cand[chosen];=

+        for (int k =3D chosen; k > pos; k--)
+        {
+            cand=
[k] =3D cand[k - 1];
+        }
+        cand[pos] =3D sel;
+    }
+}
+
+/*=
 Reorder one priority run (run[0=2E=2Em), already RTT-sorted) in place: the=

+ * candidates compete on weight, the rest keep their RTT order behind the=
m=2E */
+static void
+probe_order_priority_run(struct probe_result *run, in=
t m, int client_margin, int64_t (*rng)(void))
+{
+    if (m <=3D 1)
+    {
=
+        return;
+    }
+
+    /* The fastest target's margin sets the band=
=2E run is RTT-sorted, so the
+     * candidates are exactly its prefix; th=
e band is inclusive, so the fastest
+     * is always one, also when it adv=
ertises 0=2E */
+    const unsigned int margin =3D probe_effective_margin(r=
un, m, client_margin);
+    int nc =3D 0;
+    while (nc < m && run[nc]=2Er=
tt_ms - run[0]=2Ertt_ms <=3D margin)
+    {
+        nc++;
+    }
+
+    pr=
obe_weighted_order(run, nc, rng);
+}
+
+void
+probe_rank_results(struct pro=
be_result *results, int n, int client_margin, int64_t (*rng)(void))
+{
+   =
 if (n <=3D 1)
+    {
+        return;
+    }
+
+    /* Base order: respond=
ers first, grouped by priority, RTT-sorted within=2E */
+    qsort(results,=
 (size_t)n, sizeof(*results), probe_result_compare);
+
+    /* Reorder each=
 priority run of responders by candidate-band + weight=2E */
+    int i =3D=
 0;
+    while (i < n && results[i]=2Eresponded)
+    {
+        int j =3D =
i;
+        while (j < n && results[j]=2Eresponded
+               && resul=
ts[j]=2Ereply=2Epriority =3D=3D results[i]=2Ereply=2Epriority)
+        {
+=
            j++;
+        }
+        probe_order_priority_run(results + i, =
j - i, client_margin, rng);
+        i =3D j;
+    }
+}
diff --git a/src/op=
envpn/probe=2Eh b/src/openvpn/probe=2Eh
index 901ebd9=2E=2E7c7f52f 100644
-=
-- a/src/openvpn/probe=2Eh
+++ b/src/openvpn/probe=2Eh
@@ -216,4 +216,44 @@=

 enum probe_verdict probe_request_check(struct buffer *payload, uint64_t n=
ow, uint64_t window_secs,
                                        struct pr=
obe_request *req);
 
+/**
+ * Outcome of probing one target, used to order =
targets best-first=2E
+ * @c rtt_ms and @c reply are only meaningful when @=
c responded is true=2E
+ */
+struct probe_result
+{
+    int index;        =
        /**< caller's identifier for the target; must be
+                 =
              *   unique, it breaks ties deterministically */
+    bool res=
ponded;           /**< the target answered the probe */
+    unsigned int r=
tt_ms;      /**< probe round-trip time in ms */
+    struct probe_reply rep=
ly; /**< the values the server advertised */
+};
+
+/**
+ * Order results b=
est-first, in place, per the server-probe selection policy:
+ *   - targets=
 that responded rank before those that did not (non-responders
+ *     keep=
 their original relative order, last);
+ *   - responders are grouped by pr=
iority, lowest priority value first (an
+ *     absolute ordering, never ov=
erridden by latency or weight);
+ *   - within a priority group, the "candi=
dates" are the responders whose RTT is
+ *     no more than the margin larg=
er than the fastest one's, so the fastest is
+ *     always one=2E The marg=
in is the client's own setting, else the
+ *     max_latency_diff of the fa=
stest target (the smallest one when several
+ *     tie)=2E Candidates are =
ordered ahead of non-candidates;
+ *   - candidates are ordered by weighted=
-random selection, so a server is
+ *     chosen first with probability pro=
portional to its weight; weight-0
+ *     candidates come last=2E Non-candi=
dates follow, ordered by RTT=2E
+ *
+ * This is the algorithm of the "probe=
 request and probe reply" section of the
+ * OpenVPN wire protocol spec=2E
=
+ *
+ * @param results        results to reorder in place
+ * @param n     =
         number of results
+ * @param client_margin  client's candidate-ban=
d margin in ms, or < 0 if the
+ *                       client did not set =
one
+ * @param rng            returns a non-negative random value (e=2Eg=2E=
 get_random)
+ */
+void probe_rank_results(struct probe_result *results, in=
t n, int client_margin,
+                        int64_t (*rng)(void));
+
 =
#endif /* ifndef PROBE_H */
diff --git a/tests/unit_tests/openvpn/test_pkt=
=2Ec b/tests/unit_tests/openvpn/test_pkt=2Ec
index cfb3a3b=2E=2Ea9bdf65 100=
644
--- a/tests/unit_tests/openvpn/test_pkt=2Ec
+++ b/tests/unit_tests/open=
vpn/test_pkt=2Ec
@@ -987,7 +987,20 @@
         cmocka_unit_test(test_probe_=
reply_find_skips_unknown),
         cmocka_unit_test(test_probe_reply_find_=
rejects_unknown_mandatory),
         cmocka_unit_test(test_probe_reply_find=
_missing),
-        cmocka_unit_test(test_probe_reply_find_request_tlv)
+  =
      cmocka_unit_test(test_probe_reply_find_request_tlv),
+        cmocka_=
unit_test(test_rank_responder_before_nonresponder),
+        cmocka_unit_te=
st(test_rank_by_priority),
+        cmocka_unit_test(test_rank_candidate_ba=
nd),
+        cmocka_unit_test(test_rank_advertised_margin),
+        cmock=
a_unit_test(test_rank_client_margin_overrides_advertised),
+        cmocka_=
unit_test(test_rank_advertised_zero_margin),
+        cmocka_unit_test(test=
_rank_slower_servers_margin_has_no_effect),
+        cmocka_unit_test(test_=
rank_zero_margin_weights_ties),
+        cmocka_unit_test(test_rank_margin_=
boundary_is_inclusive),
+        cmocka_unit_test(test_rank_weighted_select=
ion),
+        cmocka_unit_test(test_rank_weighted_keeps_rtt_order_of_rest)=
,
+        cmocka_unit_test(test_rank_tied_fastest_smallest_margin),
+     =
   cmocka_unit_test(test_rank_nonresponders_last)
     };
 
     return cmo=
cka_run_group_tests_name("pkt tests", tests, NULL, NULL);
diff --git a/test=
s/unit_tests/openvpn/test_probe=2Ec b/tests/unit_tests/openvpn/test_probe=
=2Ec
index d1272117=2E=2Eb05353c 100644
--- a/tests/unit_tests/openvpn/test=
_probe=2Ec
+++ b/tests/unit_tests/openvpn/test_probe=2Ec
@@ -708,3 +708,289=
 @@
 
     gc_free(&gc);
 }
+
+/* Deterministic RNG stubs for the weighted-=
selection ordering=2E rank_rng_zero
+ * makes the weighted draw always pick=
 the first remaining candidate, preserving
+ * order; rank_rng_fixed return=
s a value we set to land in a chosen weight slice=2E */
+static int64_t
+ra=
nk_rng_zero(void)
+{
+    return 0;
+}
+
+static int64_t rank_rng_value;
+s=
tatic int64_t
+rank_rng_fixed(void)
+{
+    return rank_rng_value;
+}
+
+/*=
 Picking a weighted entry must not disturb the RTT order of the entries it
=
+ * was picked ahead of: the selection is removed, not swapped=2E */
+void
=
+test_rank_weighted_keeps_rtt_order_of_rest(void **state)
+{
+    /* same p=
riority, all in band; only the slowest advertises a weight, so it
+     * i=
s drawn first and the two weight-0 entries must follow in RTT order=2E */
+=
    struct probe_result r[] =3D {
+        { =2Eindex =3D 0, =2Eresponded =
=3D true, =2Ertt_ms =3D 20, =2Ereply =3D { =2Epriority =3D 10, =2Eweight =
=3D 0 } },
+        { =2Eindex =3D 1, =2Eresponded =3D true, =2Ertt_ms =3D =
30, =2Ereply =3D { =2Epriority =3D 10, =2Eweight =3D 0 } },
+        { =2Ei=
ndex =3D 2, =2Eresponded =3D true, =2Ertt_ms =3D 40, =2Ereply =3D { =2Eprio=
rity =3D 10, =2Eweight =3D 10 } },
+    };
+
+    rank_rng_value =3D 0;
+  =
  probe_rank_results(r, 3, 100, rank_rng_fixed);
+
+    assert_int_equal(r[=
0]=2Eindex, 2); /* the only weighted entry wins the draw */
+    assert_int=
_equal(r[1]=2Eindex, 0); /* 20 ms before 30 ms */
+    assert_int_equal(r[2=
]=2Eindex, 1);
+}
+
+/* Responders rank ahead of non-responders regardless =
of index order=2E */
+void
+test_rank_responder_before_nonresponder(void **=
state)
+{
+    struct probe_result r[] =3D {
+        { =2Eindex =3D 0, =2E=
responded =3D false },
+        { =2Eindex =3D 1, =2Eresponded =3D true, =
=2Ereply =3D { =2Epriority =3D 100, =2Eweight =3D 50 } },
+    };
+    prob=
e_rank_results(r, 2, 10, rank_rng_zero);
+    assert_int_equal(r[0]=2Eindex=
, 1);
+    assert_int_equal(r[1]=2Eindex, 0);
+}
+
+/* Among responders, th=
e lowest priority value wins (an absolute ordering)=2E */
+void
+test_rank_=
by_priority(void **state)
+{
+    struct probe_result r[] =3D {
+        { =
=2Eindex =3D 0, =2Eresponded =3D true, =2Ereply =3D { =2Epriority =3D 20, =
=2Eweight =3D 50 } },
+        { =2Eindex =3D 1, =2Eresponded =3D true, =2E=
reply =3D { =2Epriority =3D 5, =2Eweight =3D 50 } },
+        { =2Eindex =
=3D 2, =2Eresponded =3D true, =2Ereply =3D { =2Epriority =3D 10, =2Eweight =
=3D 50 } },
+    };
+    probe_rank_results(r, 3, 10, rank_rng_zero);
+    =
assert_int_equal(r[0]=2Eindex, 1); /* priority 5 */
+    assert_int_equal(r=
[1]=2Eindex, 2); /* priority 10 */
+    assert_int_equal(r[2]=2Eindex, 0); =
/* priority 20 */
+}
+
+/* Within a priority, only servers within the laten=
cy margin of the fastest are
+ * candidates; a slower (out-of-band) server =
ranks behind a faster one no matter
+ * how large its weight=2E */
+void
+t=
est_rank_candidate_band(void **state)
+{
+    struct probe_result r[] =3D {=

+        { =2Eindex =3D 0,
+          =2Eresponded =3D true,
+          =
=2Ertt_ms =3D 100,
+          =2Ereply =3D { =2Epriority =3D 10, =2Eweight =
=3D 1000 } },
+        { =2Eindex =3D 1, =2Eresponded =3D true, =2Ertt_ms =
=3D 20, =2Ereply =3D { =2Epriority =3D 10, =2Eweight =3D 1 } },
+    };
+  =
  /* margin 10ms: 20ms is fastest; 100ms is 80ms slower -> out of band */
+=
    probe_rank_results(r, 2, 10, rank_rng_zero);
+    assert_int_equal(r[0]=
=2Eindex, 1); /* fast, in-band, despite tiny weight */
+    assert_int_equa=
l(r[1]=2Eindex, 0); /* slow, out-of-band, despite huge weight */
+}
+
+/* T=
he fastest remote's advertised max_latency_diff admits slower remotes into
=
+ * the weighted draw=2E */
+void
+test_rank_advertised_margin(void **state=
)
+{
+    struct probe_result r[] =3D {
+        { =2Eindex =3D 0,
+       =
   =2Eresponded =3D true,
+          =2Ertt_ms =3D 20,
+          =2Ereply =
=3D { =2Epriority =3D 10, =2Eweight =3D 1, =2Emax_latency_diff =3D 200 } },=

+        { =2Eindex =3D 1,
+          =2Eresponded =3D true,
+          =
=2Ertt_ms =3D 100,
+          =2Ereply =3D { =2Epriority =3D 10, =2Eweight =
=3D 1000 } },
+    };
+    /* Client did not set a margin (-1), so the fast=
est server's advertised
+     * value applies: it says 200, so the 100ms se=
rver is a candidate 80ms
+     * behind it; with weight 1000 (slice [1,1001=
)) a draw of 500 selects it
+     * first=2E */
+    rank_rng_value =3D 500=
;
+    probe_rank_results(r, 2, -1, rank_rng_fixed);
+    assert_int_equal(=
r[0]=2Eindex, 1);
+}
+
+/* A client margin, even 0, overrides whatever the =
servers advertise=2E */
+void
+test_rank_client_margin_overrides_advertised=
(void **state)
+{
+    struct probe_result r[] =3D {
+        { =2Eindex =
=3D 0,
+          =2Eresponded =3D true,
+          =2Ertt_ms =3D 20,
+    =
      =2Ereply =3D { =2Epriority =3D 10, =2Eweight =3D 1, =2Emax_latency_di=
ff =3D 200 } },
+        { =2Eindex =3D 1, =2Eresponded =3D true, =2Ertt_ms=
 =3D 100, =2Ereply =3D { =2Epriority =3D 10, =2Eweight =3D 1000 } },
+    }=
;
+    /* With the fastest's advertised 200 ms the slow server would be a
+=
     * candidate (see test_rank_advertised_margin); the client's 0 leaves o=
nly
+     * the fastest=2E */
+    rank_rng_value =3D 500;
+    probe_rank_=
results(r, 2, 0, rank_rng_fixed);
+    assert_int_equal(r[0]=2Eindex, 0);
+=
    assert_int_equal(r[1]=2Eindex, 1);
+}
+
+/* A slower server's own margi=
n does not admit it: with the fastest advertising
+ * 0, the 100ms server i=
s no candidate however wide its margin or heavy its
+ * weight=2E */
+void
=
+test_rank_slower_servers_margin_has_no_effect(void **state)
+{
+    struct=
 probe_result r[] =3D {
+        { =2Eindex =3D 0, =2Eresponded =3D true, =
=2Ertt_ms =3D 20, =2Ereply =3D { =2Epriority =3D 10, =2Eweight =3D 1 } },
+=
        { =2Eindex =3D 1,
+          =2Eresponded =3D true,
+          =2Er=
tt_ms =3D 100,
+          =2Ereply =3D { =2Epriority =3D 10, =2Eweight =3D =
1000, =2Emax_latency_diff =3D 200 } },
+    };
+    rank_rng_value =3D 500;=

+    probe_rank_results(r, 2, -1, rank_rng_fixed);
+    assert_int_equal(r=
[0]=2Eindex, 0);
+}
+
+/* Among candidates, weight drives proportional sele=
ction: a draw is mapped to
+ * the server whose cumulative weight slice it =
falls in=2E */
+void
+test_rank_weighted_selection(void **state)
+{
+    /*=
 equal priority and RTT -> both in band; weights 30 and 70, sum 100:
+     =
* index 0 owns [0,30), index 1 owns [30,100)=2E */
+    const struct probe_=
result base[] =3D {
+        { =2Eindex =3D 0, =2Eresponded =3D true, =2Ert=
t_ms =3D 20, =2Ereply =3D { =2Epriority =3D 10, =2Eweight =3D 30 } },
+    =
    { =2Eindex =3D 1, =2Eresponded =3D true, =2Ertt_ms =3D 20, =2Ereply =3D=
 { =2Epriority =3D 10, =2Eweight =3D 70 } },
+    };
+    struct probe_resu=
lt r[2];
+
+    memcpy(r, base, sizeof(base));
+    rank_rng_value =3D 10; =
/* falls in index 0's slice */
+    probe_rank_results(r, 2, 50, rank_rng_f=
ixed);
+    assert_int_equal(r[0]=2Eindex, 0);
+
+    memcpy(r, base, sizeo=
f(base));
+    rank_rng_value =3D 50; /* falls in index 1's slice */
+    p=
robe_rank_results(r, 2, 50, rank_rng_fixed);
+    assert_int_equal(r[0]=2Ei=
ndex, 1);
+}
+
+/* The fastest advertising 0 means "compare on latency alon=
e": only remotes
+ * tying it are candidates, so weight cannot float a slow=
er one ahead of it=2E
+ * When the fastest advertises a band, weight decide=
s=2E */
+void
+test_rank_advertised_zero_margin(void **state)
+{
+    const=
 struct probe_result base[] =3D {
+        { =2Eindex =3D 0, =2Eresponded =
=3D true, =2Ertt_ms =3D 20, =2Ereply =3D { =2Epriority =3D 10, =2Eweight =
=3D 1 } },
+        { =2Eindex =3D 1, =2Eresponded =3D true, =2Ertt_ms =3D =
40, =2Ereply =3D { =2Epriority =3D 10, =2Eweight =3D 1000 } },
+    };
+   =
 struct probe_result r[2];
+
+    memcpy(r, base, sizeof(base));
+    rank_=
rng_value =3D 500;
+    probe_rank_results(r, 2, -1, rank_rng_fixed);
+    =
assert_int_equal(r[0]=2Eindex, 0); /* fastest advertises 0 -> it wins */
+
=
+    memcpy(r, base, sizeof(base));
+    r[0]=2Ereply=2Emax_latency_diff =
=3D 50;
+    rank_rng_value =3D 500;            /* falls in the weight-1000=
 slice [1,1001) */
+    probe_rank_results(r, 2, -1, rank_rng_fixed);
+    =
assert_int_equal(r[0]=2Eindex, 1); /* 20ms behind but inside a 50ms band */=

+}
+
+/* Targets tied at the fastest RTT are all candidates even at margin=
 0, so
+ * weight still distributes load between them=2E */
+void
+test_ran=
k_zero_margin_weights_ties(void **state)
+{
+    struct probe_result r[] =
=3D {
+        { =2Eindex =3D 0,
+          =2Eresponded =3D true,
+       =
   =2Ertt_ms =3D 20,
+          =2Ereply =3D { =2Epriority =3D 10, =2Eweigh=
t =3D 1, =2Emax_latency_diff =3D 0 } },
+        { =2Eindex =3D 1,
+       =
   =2Eresponded =3D true,
+          =2Ertt_ms =3D 20,
+          =2Ereply =
=3D { =2Epriority =3D 10, =2Eweight =3D 1000, =2Emax_latency_diff =3D 0 } }=
,
+    };
+    rank_rng_value =3D 500; /* falls in the weight-1000 slice [1=
,1001) */
+    probe_rank_results(r, 2, -1, rank_rng_fixed);
+    assert_in=
t_equal(r[0]=2Eindex, 1);
+}
+
+/* A target exactly the fastest's advertise=
d margin behind it is still a
+ * candidate ("RTT minus the lowest RTT is l=
ess than or equal to the
+ * max_latency_diff of the fastest remote")=2E */=

+void
+test_rank_margin_boundary_is_inclusive(void **state)
+{
+    struct=
 probe_result r[] =3D {
+        { =2Eindex =3D 0,
+          =2Eresponded =
=3D true,
+          =2Ertt_ms =3D 20,
+          =2Ereply =3D { =2Epriorit=
y =3D 10, =2Eweight =3D 1, =2Emax_latency_diff =3D 10 } },
+        { =2Ein=
dex =3D 1,
+          =2Eresponded =3D true,
+          =2Ertt_ms =3D 30,
+=
          =2Ereply =3D { =2Epriority =3D 10, =2Eweight =3D 1000 } },
+    }=
;
+    rank_rng_value =3D 500;
+    probe_rank_results(r, 2, -1, rank_rng_f=
ixed);
+    assert_int_equal(r[0]=2Eindex, 1); /* exactly 10ms behind, in b=
and, wins on weight */
+}
+
+/* When several remotes tie for the fastest, t=
he smallest of their advertised
+ * margins applies, whatever order they we=
re configured in=2E */
+void
+test_rank_tied_fastest_smallest_margin(void *=
*state)
+{
+    /* A and B answer at 20 ms advertising 50 and 0; C answers =
at 40 ms with a
+     * weight that wins any draw it is in=2E With margin 0=
, C is no candidate=2E */
+    const struct probe_result a =3D { =2Eindex =
=3D 0,
+                                    =2Eresponded =3D true,
+       =
                             =2Ertt_ms =3D 20,
+                           =
         =2Ereply =3D { =2Epriority =3D 10, =2Emax_latency_diff =3D 50 } };=

+    const struct probe_result b =3D { =2Eindex =3D 1,
+                  =
                  =2Eresponded =3D true,
+                                 =
   =2Ertt_ms =3D 20,
+                                    =2Ereply =3D { =
=2Epriority =3D 10, =2Emax_latency_diff =3D 0 } };
+    const struct probe_=
result c =3D { =2Eindex =3D 2,
+                                    =2Eresp=
onded =3D true,
+                                    =2Ertt_ms =3D 40,
+   =
                                 =2Ereply =3D { =2Epriority =3D 10, =2Eweig=
ht =3D 1000 } };
+
+    struct probe_result ab[] =3D { a, b, c };
+    stru=
ct probe_result ba[] =3D { b, a, c }; /* B configured first */
+    ba[0]=
=2Eindex =3D 0;
+    ba[1]=2Eindex =3D 1;
+
+    rank_rng_value =3D 500;
+ =
   probe_rank_results(ab, 3, -1, rank_rng_fixed);
+    assert_int_equal(ab[=
2]=2Eindex, 2);
+
+    rank_rng_value =3D 500;
+    probe_rank_results(ba, =
3, -1, rank_rng_fixed);
+    assert_int_equal(ba[2]=2Eindex, 2);
+}
+
+/* N=
on-responders are placed last, keeping their original relative order=2E */
=
+void
+test_rank_nonresponders_last(void **state)
+{
+    struct probe_resu=
lt r[] =3D {
+        { =2Eindex =3D 0, =2Eresponded =3D false },
+        =
{ =2Eindex =3D 1, =2Eresponded =3D true, =2Ertt_ms =3D 20, =2Ereply =3D { =
=2Epriority =3D 10, =2Eweight =3D 50 } },
+        { =2Eindex =3D 2, =2Eres=
ponded =3D false },
+        { =2Eindex =3D 3, =2Eresponded =3D true, =2Ert=
t_ms =3D 20, =2Ereply =3D { =2Epriority =3D 10, =2Eweight =3D 50 } },
+    =
};
+    probe_rank_results(r, 4, 10, rank_rng_zero);
+    assert_int_equal(=
r[0]=2Eindex, 1); /* responder (rng_zero keeps order) */
+    assert_int_eq=
ual(r[1]=2Eindex, 3); /* responder */
+    assert_int_equal(r[2]=2Eindex, 0=
); /* non-responder, original order kept */
+    assert_int_equal(r[3]=2Ein=
dex, 2);
+}
diff --git a/tests/unit_tests/openvpn/test_probe=2Eh b/tests/un=
it_tests/openvpn/test_probe=2Eh
index 52864cc=2E=2Ef503a34 100644
--- a/tes=
ts/unit_tests/openvpn/test_probe=2Eh
+++ b/tests/unit_tests/openvpn/test_pr=
obe=2Eh
@@ -79,4 +79,30 @@
 
 void test_probe_reply_find_request_tlv(void *=
*state);
 
+void test_rank_responder_before_nonresponder(void **state);
+
+=
void test_rank_by_priority(void **state);
+
+void test_rank_candidate_band(=
void **state);
+
+void test_rank_advertised_margin(void **state);
+
+void t=
est_rank_client_margin_overrides_advertised(void **state);
+
+void test_ran=
k_advertised_zero_margin(void **state);
+
+void test_rank_slower_servers_ma=
rgin_has_no_effect(void **state);
+
+void test_rank_zero_margin_weights_tie=
s(void **state);
+
+void test_rank_margin_boundary_is_inclusive(void **stat=
e);
+
+void test_rank_weighted_selection(void **state);
+
+void test_rank_w=
eighted_keeps_rtt_order_of_rest(void **state);
+
+void test_rank_tied_faste=
st_smallest_margin(void **state);
+
+void test_rank_nonresponders_last(void=
 **state);
+
 #endif

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/o=
penvpn/+/1746?usp=3Demail
To unsubscribe, or for help writing mail filters,=
 visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageT=
ype: newpatchset
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Chang=
e-Id: I55da68cc341bcfc707fd34ca2f84ff9b6a55501f
Gerrit-Change-Number: 1746
=
Gerrit-PatchSet: 30
Gerrit-Owner: Lev Stipakov <lstipakov@gmail=2Ecom>
Gerr=
it-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Ral=
f Lici <ralf@mandelbit=2Ecom>
Gerrit-Reviewer: Steffan Karger <steffan@karg=
er=2Eme>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>=

Gerrit-Attention: Ralf Lici <ralf@mandelbit=2Ecom>
Gerrit-Attention: Lev S=
tipakov <lstipakov@gmail=2Ecom>
Gerrit-Attention: Steffan Karger <steffan@k=
arger=2Eme>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>

--nlber82WoW0=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Lev Stipakov, Ralf Lici, Steffan Karger=
=2E </p>
<p>Lev Stipakov <strong>uploaded patch set #30</strong> to this ch=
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
h<br>5 files changed, 511 insertions(+), 1 deletion(-)<br><br></pre><pre cl=
ass=3D"blocks" style=3D"font-family: monospace,monospace; white-space: pre-=
wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/46/=
1746/30</pre><pre style=3D"font-family: monospace,monospace; white-space: p=
re-wrap;"><span>diff --git a/src/openvpn/probe=2Ec b/src/openvpn/probe=2Ec<=
/span><br><span>index 27de23a=2E=2E7ed9d69 100644</span><br><span>--- a/src=
/openvpn/probe=2Ec</span><br><span>+++ b/src/openvpn/probe=2Ec</span><br><s=
pan>@@ -28,6 +28,7 @@</span><br><span> </span><br><span> #include &quot;pro=
be=2Eh&quot;</span><br><span> #include &quot;control_msg=2Eh&quot;</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+#include &quot;integer=2Eh&q=
uot;</span><br><span> </span><br><span> bool</span><br><span> probe_request=
_write(struct buffer *buf, const struct probe_request *r)</span><br><span>@=
@ -128,3 +129,147 @@</span><br><span>     }</span><br><span>     return pro=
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
           int64_t r =3D rng() % sum; /* uniform in [0, sum) */</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+            int64_t acc =3D 0;<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+            for (int=
 k =3D pos; k &lt; nc; k++)</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+            {</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+                acc +=3D cand[k]=2Ereply=2Eweight;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+                if (acc &gt; r)</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+                {</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+                    chosen =3D =
k;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+                 =
   break;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+          =
      }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            =
}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+        /* Move the chosen e=
ntry to pos, keeping the rest in RTT order (the</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+         * selected entry is removed from the l=
ist, not swapped)=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+        struct probe_result sel =3D cand[chosen];</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        for (int k =3D chosen; k &gt; pos=
; k--)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        {</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+            cand[k] =3D=
 cand[k - 1];</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
  }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        cand[pos=
] =3D sel;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=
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
%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* The fa=
stest target&#39;s margin sets the band=2E run is RTT-sorted, so the</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+     * candidates are exac=
tly its prefix; the band is inclusive, so the fastest</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+     * is always one, also when it advert=
ises 0=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    con=
st unsigned int margin =3D probe_effective_margin(run, m, client_margin);</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    int nc =3D 0;</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    while (nc &lt; m &a=
mp;&amp; run[nc]=2Ertt_ms - run[0]=2Ertt_ms &lt;=3D margin)</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+        nc++;</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    probe_wei=
ghted_order(run, nc, rng);</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+void</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+probe_rank_results(struct probe_result *resul=
ts, int n, int client_margin, int64_t (*rng)(void))</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    if (n &lt;=3D 1)</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+        return;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    /* Base order: responders firs=
t, grouped by priority, RTT-sorted within=2E */</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    qsort(results, (size_t)n, sizeof(*results),=
 probe_result_compare);</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* Reorder =
each priority run of responders by candidate-band + weight=2E */</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    int i =3D 0;</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    while (i &lt; n &amp;&amp; re=
sults[i]=2Eresponded)</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        int =
j =3D i;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        whi=
le (j &lt; n &amp;&amp; results[j]=2Eresponded</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+               &amp;&amp; results[j]=2Ereply=2Ep=
riority =3D=3D results[i]=2Ereply=2Epriority)</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+            j++;</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+        }</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+        probe_order_priority_run(results + i, j - i, client_margin, rng)=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        i =3D j;</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span>diff --git a/src/=
openvpn/probe=2Eh b/src/openvpn/probe=2Eh</span><br><span>index 901ebd9=2E=
=2E7c7f52f 100644</span><br><span>--- a/src/openvpn/probe=2Eh</span><br><sp=
an>+++ b/src/openvpn/probe=2Eh</span><br><span>@@ -216,4 +216,44 @@</span><=
br><span> enum probe_verdict probe_request_check(struct buffer *payload, ui=
nt64_t now, uint64_t window_secs,</span><br><span>                         =
               struct probe_request *req);</span><br><span> </span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+/**</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+ * Outcome of probing one target, used to order ta=
rgets best-first=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
 * @c rtt_ms and @c reply are only meaningful when @c responded is true=2E<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+ */</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+struct probe_result</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    int index;                /**&lt; caller&#39;s ide=
ntifier for the target; must be</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+                               *   unique, it breaks ties deter=
ministically */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
bool responded;           /**&lt; the target answered the probe */</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    unsigned int rtt_ms;    =
  /**&lt; probe round-trip time in ms */</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    struct probe_reply reply; /**&lt; the values the s=
erver advertised */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
};</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+/**</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+ * Order results best-first, in place, per the serve=
r-probe selection policy:</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+ *   - targets that responded rank before those that did not (non-res=
ponders</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *     keep =
their original relative order, last);</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+ *   - responders are grouped by priority, lowest priorit=
y value first (an</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *=
     absolute ordering, never overridden by latency or weight);</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+ *   - within a priority group,=
 the &quot;candidates&quot; are the responders whose RTT is</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+ *     no more than the margin larg=
er than the fastest one&#39;s, so the fastest is</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+ *     always one=2E The margin is the client&=
#39;s own setting, else the</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+ *     max_latency_diff of the fastest target (the smallest one whe=
n several</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *     tie=
)=2E Candidates are ordered ahead of non-candidates;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+ *   - candidates are ordered by weighted=
-random selection, so a server is</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+ *     chosen first with probability proportional to its weig=
ht; weight-0</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *     =
candidates come last=2E Non-candidates follow, ordered by RTT=2E</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+ * This is the algorithm of the &quot;probe req=
uest and probe reply&quot; section of the</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+ * OpenVPN wire protocol spec=2E</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+ * @param results        results to reorder in place</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+ * @param n             =
 number of results</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
* @param client_margin  client&#39;s candidate-band margin in ms, or &lt; 0=
 if the</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *          =
             client did not set one</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+ * @param rng            returns a non-negative random valu=
e (e=2Eg=2E get_random)</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+ */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+void probe_r=
ank_results(struct probe_result *results, int n, int client_margin,</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+                        int=
64_t (*rng)(void));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
</span><br><span> #endif /* ifndef PROBE_H */</span><br><span>diff --git a/=
tests/unit_tests/openvpn/test_pkt=2Ec b/tests/unit_tests/openvpn/test_pkt=
=2Ec</span><br><span>index cfb3a3b=2E=2Ea9bdf65 100644</span><br><span>--- =
a/tests/unit_tests/openvpn/test_pkt=2Ec</span><br><span>+++ b/tests/unit_te=
sts/openvpn/test_pkt=2Ec</span><br><span>@@ -987,7 +987,20 @@</span><br><sp=
an>         cmocka_unit_test(test_probe_reply_find_skips_unknown),</span><b=
r><span>         cmocka_unit_test(test_probe_reply_find_rejects_unknown_man=
datory),</span><br><span>         cmocka_unit_test(test_probe_reply_find_mi=
ssing),</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        cmocka=
_unit_test(test_probe_reply_find_request_tlv)</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+        cmocka_unit_test(test_probe_reply_find_re=
quest_tlv),</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
cmocka_unit_test(test_rank_responder_before_nonresponder),</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+        cmocka_unit_test(test_rank_b=
y_priority),</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
 cmocka_unit_test(test_rank_candidate_band),</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+        cmocka_unit_test(test_rank_advertised_marg=
in),</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        cmocka_=
unit_test(test_rank_client_margin_overrides_advertised),</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+        cmocka_unit_test(test_rank_adv=
ertised_zero_margin),</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+        cmocka_unit_test(test_rank_slower_servers_margin_has_no_effect),<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+        cmocka_unit_=
test(test_rank_zero_margin_weights_ties),</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+        cmocka_unit_test(test_rank_margin_boundary_is=
_inclusive),</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
 cmocka_unit_test(test_rank_weighted_selection),</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+        cmocka_unit_test(test_rank_weighted_ke=
eps_rtt_order_of_rest),</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+        cmocka_unit_test(test_rank_tied_fastest_smallest_margin),</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+        cmocka_unit_test(=
test_rank_nonresponders_last)</span><br><span>     };</span><br><span> </sp=
an><br><span>     return cmocka_run_group_tests_name(&quot;pkt tests&quot;,=
 tests, NULL, NULL);</span><br><span>diff --git a/tests/unit_tests/openvpn/=
test_probe=2Ec b/tests/unit_tests/openvpn/test_probe=2Ec</span><br><span>in=
dex d1272117=2E=2Eb05353c 100644</span><br><span>--- a/tests/unit_tests/ope=
nvpn/test_probe=2Ec</span><br><span>+++ b/tests/unit_tests/openvpn/test_pro=
be=2Ec</span><br><span>@@ -708,3 +708,289 @@</span><br><span> </span><br><s=
pan>     gc_free(&amp;gc);</span><br><span> }</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+/* Deterministic RNG stubs for the weighted-selection ordering=2E ra=
nk_rng_zero</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * makes=
 the weighted draw always pick the first remaining candidate, preserving</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+ * order; rank_rng_fix=
ed returns a value we set to land in a chosen weight slice=2E */</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+static int64_t</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+rank_rng_zero(void)</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    return 0;</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+static int64_t rank_r=
ng_value;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static int=
64_t</span><br><span style=3D"color: hsl(120, 100%, 40%);">+rank_rng_fixed(=
void)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    return rank_rng_value;</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+/* Picking a weighted entry must not disturb the RTT order o=
f the entries it</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * =
was picked ahead of: the selection is removed, not swapped=2E */</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+void</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+test_rank_weighted_keeps_rtt_order_of_rest(vo=
id **state)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    /* same priority, all =
in band; only the slowest advertises a weight, so it</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+     * is drawn first and the two weight-=
0 entries must follow in RTT order=2E */</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    struct probe_result r[] =3D {</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+        { =2Eindex =3D 0, =2Eresponded =
=3D true, =2Ertt_ms =3D 20, =2Ereply =3D { =2Epriority =3D 10, =2Eweight =
=3D 0 } },</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        {=
 =2Eindex =3D 1, =2Eresponded =3D true, =2Ertt_ms =3D 30, =2Ereply =3D { =
=2Epriority =3D 10, =2Eweight =3D 0 } },</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+        { =2Eindex =3D 2, =2Eresponded =3D true, =2Ert=
t_ms =3D 40, =2Ereply =3D { =2Epriority =3D 10, =2Eweight =3D 10 } },</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    };</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    rank_rng_value =3D 0;</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    probe_rank_results(r, 3, 100, rank_rng_fixed);<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(r[0]=2Eindex, 2); =
/* the only weighted entry wins the draw */</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    assert_int_equal(r[1]=2Eindex, 0); /* 20 ms bef=
ore 30 ms */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    ass=
ert_int_equal(r[2]=2Eindex, 1);</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+/* Responders rank ahead =
of non-responders regardless of index order=2E */</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+void</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+test_rank_responder_before_nonresponder(void **state)</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    struct probe_result r[] =3D {</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+        { =2Eindex =3D 0, =2Er=
esponded =3D false },</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+        { =2Eindex =3D 1, =2Eresponded =3D true, =2Ereply =3D { =2Epriori=
ty =3D 100, =2Eweight =3D 50 } },</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    };</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    probe_rank_results(r, 2, 10, rank_rng_zero);</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    assert_int_equal(r[0]=2Eindex, 1);</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(r[1]=
=2Eindex, 0);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+/* Among responders, the lowest priority =
value wins (an absolute ordering)=2E */</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+void</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+test_rank_by_priority(void **state)</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    struct probe_result r[] =3D {</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+        { =2Eindex =3D 0, =2Eresponded =3D true, =2Ereply =
=3D { =2Epriority =3D 20, =2Eweight =3D 50 } },</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+        { =2Eindex =3D 1, =2Eresponded =3D true=
, =2Ereply =3D { =2Epriority =3D 5, =2Eweight =3D 50 } },</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+        { =2Eindex =3D 2, =2Eresponde=
d =3D true, =2Ereply =3D { =2Epriority =3D 10, =2Eweight =3D 50 } },</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    };</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    probe_rank_results(r, 3, 10, rank_r=
ng_zero);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert=
_int_equal(r[0]=2Eindex, 1); /* priority 5 */</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    assert_int_equal(r[1]=2Eindex, 2); /* priorit=
y 10 */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_i=
nt_equal(r[2]=2Eindex, 0); /* priority 20 */</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* Within a =
priority, only servers within the latency margin of the fastest are</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+ * candidates; a slower (ou=
t-of-band) server ranks behind a faster one no matter</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+ * how large its weight=2E */</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+void</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+test_rank_candidate_band(void **state)</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    struct probe_result r[] =3D {</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+        { =2Eindex =3D 0,</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+          =2Eresponded =
=3D true,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+          =
=2Ertt_ms =3D 100,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
         =2Ereply =3D { =2Epriority =3D 10, =2Eweight =3D 1000 } },</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+        { =2Eindex =3D 1, =
=2Eresponded =3D true, =2Ertt_ms =3D 20, =2Ereply =3D { =2Epriority =3D 10,=
 =2Eweight =3D 1 } },</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    };</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* marg=
in 10ms: 20ms is fastest; 100ms is 80ms slower -&gt; out of band */</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    probe_rank_results(r, 2=
, 10, rank_rng_zero);</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    assert_int_equal(r[0]=2Eindex, 1); /* fast, in-band, despite tiny wei=
ght */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_in=
t_equal(r[1]=2Eindex, 0); /* slow, out-of-band, despite huge weight */</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+/* The fastest remote&#39;s advertised max_latency_diff admi=
ts slower remotes into</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+ * the weighted draw=2E */</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+test_=
rank_advertised_margin(void **state)</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   struct probe_result r[] =3D {</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+        { =2Eindex =3D 0,</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+          =2Eresponded =3D true,</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+          =2Ertt_ms =3D 20,</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+          =2Ereply =3D { =2Eprior=
ity =3D 10, =2Eweight =3D 1, =2Emax_latency_diff =3D 200 } },</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+        { =2Eindex =3D 1,</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+          =2Eresponded =3D =
true,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+          =2Er=
tt_ms =3D 100,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
     =2Ereply =3D { =2Epriority =3D 10, =2Eweight =3D 1000 } },</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    };</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    /* Client did not set a margin (-1), so =
the fastest server&#39;s advertised</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+     * value applies: it says 200, so the 100ms server is a=
 candidate 80ms</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
 * behind it; with weight 1000 (slice [1,1001)) a draw of 500 selects it</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+     * first=2E */</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    rank_rng_value =3D =
500;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    probe_rank_=
results(r, 2, -1, rank_rng_fixed);</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    assert_int_equal(r[0]=2Eindex, 1);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* =
A client margin, even 0, overrides whatever the servers advertise=2E */</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+void</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+test_rank_client_margin_overrides_adve=
rtised(void **state)</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct probe_=
result r[] =3D {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
     { =2Eindex =3D 0,</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+          =2Eresponded =3D true,</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+          =2Ertt_ms =3D 20,</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+          =2Ereply =3D { =2Epriority =3D 10, =2Ewei=
ght =3D 1, =2Emax_latency_diff =3D 200 } },</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+        { =2Eindex =3D 1, =2Eresponded =3D true, =
=2Ertt_ms =3D 100, =2Ereply =3D { =2Epriority =3D 10, =2Eweight =3D 1000 } =
},</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    };</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    /* With the fastest&#39;s =
advertised 200 ms the slow server would be a</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+     * candidate (see test_rank_advertised_margin)=
; the client&#39;s 0 leaves only</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+     * the fastest=2E */</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    rank_rng_value =3D 500;</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    probe_rank_results(r, 2, 0, rank_rng_fixed);<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal=
(r[0]=2Eindex, 0);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   assert_int_equal(r[1]=2Eindex, 1);</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* A slower server&=
#39;s own margin does not admit it: with the fastest advertising</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+ * 0, the 100ms server is no c=
andidate however wide its margin or heavy its</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+ * weight=2E */</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+void</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+test_rank_slower_servers_margin_has_no_effect(void **state)</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    struct probe_result r[] =3D {</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+        { =2Eindex =3D 0, =2Eres=
ponded =3D true, =2Ertt_ms =3D 20, =2Ereply =3D { =2Epriority =3D 10, =2Ewe=
ight =3D 1 } },</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
    { =2Eindex =3D 1,</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+          =2Eresponded =3D true,</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+          =2Ertt_ms =3D 100,</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+          =2Ereply =3D { =2Epriority =3D 10, =2Ewei=
ght =3D 1000, =2Emax_latency_diff =3D 200 } },</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    };</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    rank_rng_value =3D 500;</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    probe_rank_results(r, 2, -1, rank_rng_fixed);</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(r[=
0]=2Eindex, 0);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+/* Among candidates, weight drives propor=
tional selection: a draw is mapped to</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+ * the server whose cumulative weight slice it falls in=
=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+void</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+test_rank_weighted_selection=
(void **state)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* equal priority a=
nd RTT -&gt; both in band; weights 30 and 70, sum 100:</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+     * index 0 owns [0,30), index 1 owns=
 [30,100)=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
const struct probe_result base[] =3D {</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+        { =2Eindex =3D 0, =2Eresponded =3D true, =2Ertt_=
ms =3D 20, =2Ereply =3D { =2Epriority =3D 10, =2Eweight =3D 30 } },</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+        { =2Eindex =3D 1, =
=2Eresponded =3D true, =2Ertt_ms =3D 20, =2Ereply =3D { =2Epriority =3D 10,=
 =2Eweight =3D 70 } },</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    };</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct=
 probe_result r[2];</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    memcpy(r, base,=
 sizeof(base));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
rank_rng_value =3D 10; /* falls in index 0&#39;s slice */</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    probe_rank_results(r, 2, 50, rank=
_rng_fixed);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    ass=
ert_int_equal(r[0]=2Eindex, 0);</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    mem=
cpy(r, base, sizeof(base));</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    rank_rng_value =3D 50; /* falls in index 1&#39;s slice */</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    probe_rank_results(r,=
 2, 50, rank_rng_fixed);</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    assert_int_equal(r[0]=2Eindex, 1);</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* The fastes=
t advertising 0 means &quot;compare on latency alone&quot;: only remotes</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+ * tying it are candid=
ates, so weight cannot float a slower one ahead of it=2E</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+ * When the fastest advertises a band,=
 weight decides=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+test_rank_adv=
ertised_zero_margin(void **state)</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
const struct probe_result base[] =3D {</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+        { =2Eindex =3D 0, =2Eresponded =3D true, =2Ertt_=
ms =3D 20, =2Ereply =3D { =2Epriority =3D 10, =2Eweight =3D 1 } },</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+        { =2Eindex =3D 1, =
=2Eresponded =3D true, =2Ertt_ms =3D 40, =2Ereply =3D { =2Epriority =3D 10,=
 =2Eweight =3D 1000 } },</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    };</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    stru=
ct probe_result r[2];</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    memcpy(r, bas=
e, sizeof(base));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  rank_rng_value =3D 500;</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    probe_rank_results(r, 2, -1, rank_rng_fixed);</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(r[0]=2Eindex, 0); =
/* fastest advertises 0 -&gt; it wins */</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    memcpy(r, base, sizeof(base));</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    r[0]=2Ereply=2Emax_latency_diff =3D 50;</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    rank_rng_value =3D 500;       =
     /* falls in the weight-1000 slice [1,1001) */</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    probe_rank_results(r, 2, -1, rank_rng_fi=
xed);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int=
_equal(r[0]=2Eindex, 1); /* 20ms behind but inside a 50ms band */</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+/* Targets tied at the fastest RTT are all candidates even at marg=
in 0, so</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * weight s=
till distributes load between them=2E */</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+void</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+test_rank_zero_margin_weights_ties(void **state)</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    struct probe_result r[] =3D {</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+        { =2Eindex =3D 0,</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+          =2Eresponded =3D true,</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+          =2Ertt_ms =3D 2=
0,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+          =2Erepl=
y =3D { =2Epriority =3D 10, =2Eweight =3D 1, =2Emax_latency_diff =3D 0 } },=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        { =2Eindex =
=3D 1,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+          =2E=
responded =3D true,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
          =2Ertt_ms =3D 20,</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+          =2Ereply =3D { =2Epriority =3D 10, =2Eweight =3D 1000, =
=2Emax_latency_diff =3D 0 } },</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    };</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  rank_rng_value =3D 500; /* falls in the weight-1000 slice [1,1001) */</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    probe_rank_results(=
r, 2, -1, rank_rng_fixed);</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    assert_int_equal(r[0]=2Eindex, 1);</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* A target=
 exactly the fastest&#39;s advertised margin behind it is still a</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+ * candidate (&quot;RTT minus=
 the lowest RTT is less than or equal to the</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+ * max_latency_diff of the fastest remote&quot;)=
=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+void</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+test_rank_margin_boundary_is=
_inclusive(void **state)</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct pr=
obe_result r[] =3D {</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+        { =2Eindex =3D 0,</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+          =2Eresponded =3D true,</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+          =2Ertt_ms =3D 20,</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+          =2Ereply =3D { =2Epriority =3D 10, =
=2Eweight =3D 1, =2Emax_latency_diff =3D 10 } },</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+        { =2Eindex =3D 1,</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+          =2Eresponded =3D true,</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+          =2Ertt_ms =3D 30,=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+          =2Ereply =
=3D { =2Epriority =3D 10, =2Eweight =3D 1000 } },</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    };</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    rank_rng_value =3D 500;</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    probe_rank_results(r, 2, -1, rank_rng_fixed);<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal=
(r[0]=2Eindex, 1); /* exactly 10ms behind, in band, wins on weight */</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+/* When several remotes tie for the fastest, the smallest of=
 their advertised</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *=
 margins applies, whatever order they were configured in=2E */</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+void</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+test_rank_tied_fastest_smallest_margin(void **s=
tate)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    /* A and B answer at 20 ms a=
dvertising 50 and 0; C answers at 40 ms with a</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+     * weight that wins any draw it is in=2E Wit=
h margin 0, C is no candidate=2E */</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    const struct probe_result a =3D { =2Eindex =3D 0,</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+                         =
           =2Eresponded =3D true,</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+                                    =2Ertt_ms =3D 20,</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+                           =
         =2Ereply =3D { =2Epriority =3D 10, =2Emax_latency_diff =3D 50 } };=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    const struct pr=
obe_result b =3D { =2Eindex =3D 1,</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+                                    =2Eresponded =3D true,</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+                     =
               =2Ertt_ms =3D 20,</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+                                    =2Ereply =3D { =2Epriority=
 =3D 10, =2Emax_latency_diff =3D 0 } };</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    const struct probe_result c =3D { =2Eindex =3D 2,</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+                     =
               =2Eresponded =3D true,</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+                                    =2Ertt_ms =3D 40,</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+                       =
             =2Ereply =3D { =2Epriority =3D 10, =2Eweight =3D 1000 } };</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    struct probe_result ab[] =3D { a, b, =
c };</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct prob=
e_result ba[] =3D { b, a, c }; /* B configured first */</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    ba[0]=2Eindex =3D 0;</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    ba[1]=2Eindex =3D 1;</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    rank_rng_value =3D 500;</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    probe_rank_results(ab, 3, -1, rank_r=
ng_fixed);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    asser=
t_int_equal(ab[2]=2Eindex, 2);</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    rank=
_rng_value =3D 500;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    probe_rank_results(ba, 3, -1, rank_rng_fixed);</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    assert_int_equal(ba[2]=2Eindex, 2);</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+/* Non-responders are placed last, keeping their original re=
lative order=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+v=
oid</span><br><span style=3D"color: hsl(120, 100%, 40%);">+test_rank_nonres=
ponders_last(void **state)</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct =
probe_result r[] =3D {</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+        { =2Eindex =3D 0, =2Eresponded =3D false },</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+        { =2Eindex =3D 1, =2Eresponded =
=3D true, =2Ertt_ms =3D 20, =2Ereply =3D { =2Epriority =3D 10, =2Eweight =
=3D 50 } },</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
{ =2Eindex =3D 2, =2Eresponded =3D false },</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+        { =2Eindex =3D 3, =2Eresponded =3D true, =
=2Ertt_ms =3D 20, =2Ereply =3D { =2Epriority =3D 10, =2Eweight =3D 50 } },<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    };</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    probe_rank_results(r, 4, 10, =
rank_rng_zero);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
assert_int_equal(r[0]=2Eindex, 1); /* responder (rng_zero keeps order) */</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(=
r[1]=2Eindex, 3); /* responder */</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    assert_int_equal(r[2]=2Eindex, 0); /* non-responder, orig=
inal order kept */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   assert_int_equal(r[3]=2Eindex, 2);</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+}</span><br><span>diff --git a/tests/unit_tests/openvpn/t=
est_probe=2Eh b/tests/unit_tests/openvpn/test_probe=2Eh</span><br><span>ind=
ex 52864cc=2E=2Ef503a34 100644</span><br><span>--- a/tests/unit_tests/openv=
pn/test_probe=2Eh</span><br><span>+++ b/tests/unit_tests/openvpn/test_probe=
=2Eh</span><br><span>@@ -79,4 +79,30 @@</span><br><span> </span><br><span> =
void test_probe_reply_find_request_tlv(void **state);</span><br><span> </sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+void test_rank_responde=
r_before_nonresponder(void **state);</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+vo=
id test_rank_by_priority(void **state);</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+void test_rank_candidate_band(void **state);</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+void test_rank_advertised_margin(void **state);</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+void test_rank_client_margin_overrides_advertised(void **st=
ate);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+void test_rank_advertised_zero_ma=
rgin(void **state);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+void test_rank_slow=
er_servers_margin_has_no_effect(void **state);</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+void test_rank_zero_margin_weights_ties(void **state);</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+void test_rank_margin_boundary_is_inclusive(void **=
state);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+void test_rank_weighted_selecti=
on(void **state);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+void test_rank_weight=
ed_keeps_rtt_order_of_rest(void **state);</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+void test_rank_tied_fastest_smallest_margin(void **state);</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+void test_rank_nonresponders_last(void **state);</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span> #endi=
f</span><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2En=
et/c/openvpn/+/1746?usp=3Demail">change 1746</a>=2E To unsubscribe, or for =
help writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/=
settings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://=
schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"h=
ttp://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerri=
t=2Eopenvpn=2Enet/c/openvpn/+/1746?usp=3Demail"/><meta itemprop=3D"name" co=
ntent=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-Me=
ssageType: newpatchset </div>
<div style=3D"display:none"> Gerrit-Project: =
openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<d=
iv style=3D"display:none"> Gerrit-Change-Id: I55da68cc341bcfc707fd34ca2f84f=
f9b6a55501f </div>
<div style=3D"display:none"> Gerrit-Change-Number: 1746 =
</div>
<div style=3D"display:none"> Gerrit-PatchSet: 30 </div>
<div style=
=3D"display:none"> Gerrit-Owner: Lev Stipakov &lt;lstipakov@gmail=2Ecom&gt;=
 </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne=
-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Revie=
wer: Ralf Lici &lt;ralf@mandelbit=2Ecom&gt; </div>
<div style=3D"display:no=
ne"> Gerrit-Reviewer: Steffan Karger &lt;steffan@karger=2Eme&gt; </div>
<di=
v style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=
=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attenti=
on: Ralf Lici &lt;ralf@mandelbit=2Ecom&gt; </div>
<div style=3D"display:non=
e"> Gerrit-Attention: Lev Stipakov &lt;lstipakov@gmail=2Ecom&gt; </div>
<di=
v style=3D"display:none"> Gerrit-Attention: Steffan Karger &lt;steffan@karg=
er=2Eme&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schw=
abe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>

</body></html>
--nlber82WoW0=--


--===============0675074827974643897==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============0675074827974643897==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============0675074827974643897==--

