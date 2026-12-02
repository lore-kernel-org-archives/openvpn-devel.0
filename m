Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E114606A322
	for <openvpn-devel@archiver.kernel.org>; Wed,  2 Dec 2026 13:48:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=bKiXlMos;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=UcUCm+8j;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=nM/wl4YE;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=XXneG9AO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=kQvX+Li/SJDBMOCp9I9uBxOKD4Gci9OR3O4DnhpQtIE=; b=bKiXlMosrwoMRc+2dinskHxQ2l
	ylF9quZzpx9i2dkrOOpPmX1uhv1/AF2oDeieOcinEqNKy5L22Z4Epy7Qwr024eJMbWxvbrp410NqG
	kfeQVrCoBlUZD+7597BFoVBty8NcD+f/XHBTYrzDTaXPUVqy/NTxtpfRryh2rdLJtR+0=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xYkgv-000000004Qn-2ytc;
	Wed, 02 Dec 2026 13:48:13 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xYkgu-000000004Qb-2fkW
 for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 13:48:12 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=21pN+VZzf9/EHYlq0Tzzp6030OP91OaKK1b7nXLUL5I=; b=UcUCm+8j8LKQNWuz2x70iIF8HB
 l2UEzEGPC/FqJhVnzDVGT2JFVNP5BNhBWns/36yvRj7c3cG4Gi8bUT2i2xz5vJrbPChi5/PBZ2dgh
 ly+CAlCJu1MfHO9uf15dFezZ0LSKLoNpA3xSrhy38Ut6MQO74y8HuKC8Q/7/weDgEqLY=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=21pN+VZzf9/EHYlq0Tzzp6030OP91OaKK1b7nXLUL5I=; b=nM/wl4YEahAeC1dslx3J8NtefI
 Rcgdgo2uUIvuLelyBMH+6XhWeSV6+eWbWhw3MwpoT5EBoX5x/Mdqqqmge98EBAUL3j4juiQ7d6D4M
 4NornktsXV9+IE1FtMHDKC0F0qF+R4WLp3VWE809yP20hepyBj6BUGttnccFimYTxTJQ=;
Received: from mail-wm1-f54.google.com ([209.85.128.54])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xYkgq-000000005V0-3aT6 for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 13:48:12 +0000
Received: by mail-wm1-f54.google.com with SMTP id
 5b1f17b1804b1-4bb6adaf0f1so109555045e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 02 Dec 2026 05:48:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796219282; x=1796824082; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=21pN+VZzf9/EHYlq0Tzzp6030OP91OaKK1b7nXLUL5I=;
 b=XXneG9AOTxDNUZ4PbnGf0BdaPypehwu9zj1m2BlmisVxL18ctB1+tGdk8MQ9YPtVWb
 mkfVVaXWXSWATP1fvC6tc//oM08njpHdKunn/sJ1sodcoLakQUQ3dsrRZsqhB+Oqu4Oq
 /dtIMgCTOv6t+JoZXGS932/kpNWqkKTwjRbxdF5VXklElnet1lUPn5cBnGpzxeurz+aC
 U+Qy1wVk/Ata838GWzIYBecCMZxPICCslBVi9yvWM0oODVVKLpLAGScyZGUFUOY5MmNb
 M1qX/ZmlyKFSAUqiYW+dn7vL0jOH0LiemZA1/Hi2u51fU7pvj2dGVJ0WXEuZP+Q+oYf/
 rt1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796219282; x=1796824082;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=21pN+VZzf9/EHYlq0Tzzp6030OP91OaKK1b7nXLUL5I=;
 b=gCYgBtK97egiOFvBHu13oFZld7FpjXudEdJCrQbWj9v9uICcN2hiUohjkDYLh9pQ2S
 0CVVT7pZptIit6EWUW5BH6n1qtQKQ7RXUecEcpDTPLZ7lUzo56ET2YFb/d5L2PKbXQ8M
 Wnx7N1b829zZIGyLOPIrRzex6wMFwhm7BEzdL0dCFPJb0i1Pk9V6slgRuGq2GNslK5z6
 zf1lOvb/LDH5q77KmdGjpUfyAbIvXqhMNgmC150DyX59JggQARnNKFM6bUoGhqaxf82v
 CI70LYmtXu4vjtPunPb+v/Hg74dO6/Du2dt/Ojw2hHX+MuUzC66/ERRWmzj8g5FIq99j
 3L4Q==
X-Gm-Message-State: APuU4Z9f5DO9w3nD0YzWpJZiolH8SY8b1T2ipONasBO2vw7ge7ekn9F4
 wyJuId2IbXJYAR+P3FeUrWfr+OdlIxj3YAueT5FSyQthEqTRFB6dLPrwuSAfCyJDDmsaQ9pnTvv
 HgZBepCgh5/j1uKaQkdP83HGQVEV46YtPeiqR/ixi3I9dYbv+YWmes9kwn9HJgETPmdp8
X-Gm-Gg: AZFdTZcZgY3YOINFjdGKDI3h4Xy8By5N3QwpYeWfgQYZXXKSyp8QmXUDb8+1zk/Ja+7
 I/DZlsE0nBypW4HMkRf/fArtNoPxpEN3fmaoLH9cg/DBymhUXvRdFQzJPAeglswKFmVEr5d3qbu
 Rv35Clae59dzj79rZLrXy7F1JzW+6eufieDE/XcQv+O5G/fOROQK2B410s1Qzhaf/jefM+XXR6A
 O4wCJejTcHcnbZOr5wseeyqX1Ev/nVDPWub0xdmSo46rK3F+jF8ktlZr7g0ipbYYknpnRZIpHB9
 2/z6atTNaZ9vR3gfMOymZSRikLf0ZG+YAvm0BU2q5aHWTf7WAJIDE8fzk85jzzHlSuHWJnTySMK
 S6gEGODT7r7lsYrgaAG7gfQZlk712liAVaE9ATjiE22Fg/ZBjAa0AIsbcXbcRHCa+kExHrZzxls
 dm/ysKKZrcyDYis5yaxk6EJWHJNAW3IFdSMz+lv0LNYHKQfOK0sD+ZK+R0vorx6AvEHShobHHOW
 bWCNjC7Cd+BBM/YNxpzxbMg6X9yrhhVUy3EyFczQFxuCKFe9vG9h9TF9kfs7TCS+Cijn/Cm9Zop
 +yqC4idd5gheV5m3VVo5adYvNY/WoR19HcXAFlbd17oBub6SjJZ66ujj0r1HVK1ObU+cYfGK4uj
 eIavPIDI4Zv/zCk/ZMO87vhy5evFDhe7/svwPm1WnA+PY/D0g+eErxCWvobcpyjz+fbuTw9oufM
 fABzUGYtY1zfg3GJS89UD2ZUOdoJqCXbQQzIs=
X-Received: by 2002:a05:600c:4f10:b0:4a1:88de:9e8b with SMTP id
 5b1f17b1804b1-4bb88807909mr892674005e9.5.1796219280823; 
 Wed, 02 Dec 2026 05:48:00 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb884b39b6sm1028186775e9.12.2026.12.02.05.48.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 05:48:00 -0800 (PST)
X-Google-Original-From: "Lev Stipakov (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 2 Dec 2026 13:47:59 +0000
To: Ralf Lici <ralf@mandelbit.com>,
	Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 26
X-Gerrit-Change-Id: I55da68cc341bcfc707fd34ca2f84ff9b6a55501f
X-Gerrit-Change-Number: 1746
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/1746?usp=email>
X-Gerrit-Commit: de1d8c93aa5904bf441408a3a0a7b5a80a24159c
In-Reply-To: <gerrit.1782719911000.I55da68cc341bcfc707fd34ca2f84ff9b6a55501f@gerrit.openvpn.net>
References: <gerrit.1782719911000.I55da68cc341bcfc707fd34ca2f84ff9b6a55501f@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzgyNzE5OTExMDAwLkk1NWRhNjhjYzM0MWJjZmM3MDdmZDM0Y2EyZjg0ZmY5YjZhNTU1MDFmQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <2bcf9cef889e609985d1d03143dd8549acf2561d-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xYkgq-000000005V0-3aT6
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
 openvpn-devel@lists.sourceforge.net, ralf@mandelbit.com
Cc: "Lev Stipakov \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============4586691577561543978=="
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============4586691577561543978==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="jodD/iDDvcc="; charset=UTF-8

--jodD/iDDvcc=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Ralf Lici=2E

Hello Arn=
e Schwabe, Ralf Lici, 

I'd like you to reexamine a change=2E Please visit
=

    https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1746?usp=3Demail

to look a=
t the new patch set (#26)=2E


Change subject: probe: Add probe-result rank=
ing for server selection
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E

probe: Add probe-result ranking for server selection

Add pro=
be_rank_results(), which orders probe results best-first:
responders before=
 non-responders, responders grouped by priority (lowest
value first), and w=
ithin a priority group the candidates -- those whose
RTT is within the fast=
est target's margin -- ahead of the rest, ordered
by DNS-SRV (RFC 2782) wei=
ghted-random selection so load is distributed
by weight=2E Non-candidates f=
ollow by RTT=2E

probe_effective_margin() is the band: the client's own set=
ting when it
configured one, else the max_latency_diff the fastest target a=
dvertised=2E

The candidates are a prefix of the RTT-sorted run, so the spl=
it needs a
count rather than a partition, and the ranking allocates nothing=
=2E

The RNG is a parameter rather than a direct get_random() call, so this=

module stays free of the crypto layer and the weighted ordering is
determi=
nistically testable=2E

Exercised by unit tests; the client probe path call=
s it in a follow-up=2E

Change-Id: I55da68cc341bcfc707fd34ca2f84ff9b6a55501=
f
Signed-off-by: Lev Stipakov <lev@openvpn=2Enet>
---
M src/openvpn/probe=
=2Ec
M src/openvpn/probe=2Eh
M tests/unit_tests/openvpn/test_pkt=2Ec
M test=
s/unit_tests/openvpn/test_probe=2Ec
M tests/unit_tests/openvpn/test_probe=
=2Eh
5 files changed, 468 insertions(+), 1 deletion(-)


  git pull ssh://g=
errit=2Eopenvpn=2Enet:29418/openvpn refs/changes/46/1746/26

diff --git a/s=
rc/openvpn/probe=2Ec b/src/openvpn/probe=2Ec
index 27de23a=2E=2Ed7211be 100=
644
--- a/src/openvpn/probe=2Ec
+++ b/src/openvpn/probe=2Ec
@@ -128,3 +128,=
137 @@
     }
     return probe_timestamp_in_window(req->timestamp, now, wi=
ndow_secs) ? PROBE_OK : PROBE_STALE;
 }
+
+/* Base ordering: responders bef=
ore non-responders, then by priority (lower
+ * first), then by RTT (lower =
first), then by original index for determinism=2E
+ * This groups responder=
s into priority runs pre-sorted by RTT, which the
+ * candidate-band step b=
elow relies on (run[0] is the fastest in its group)=2E */
+static int
+prob=
e_result_compare(const void *a, const void *b)
+{
+    const struct probe_r=
esult *ra =3D a;
+    const struct probe_result *rb =3D b;
+
+    if (ra->r=
esponded && rb->responded)
+    {
+        /* both answered: lowest priorit=
y first, then lowest RTT */
+        if (ra->reply=2Epriority !=3D rb->repl=
y=2Epriority)
+        {
+            return ra->reply=2Epriority < rb->rep=
ly=2Epriority ? -1 : 1;
+        }
+        if (ra->rtt_ms !=3D rb->rtt_ms)=

+        {
+            return ra->rtt_ms < rb->rtt_ms ? -1 : 1;
+        =
}
+    }
+    else if (ra->responded)
+    {
+        return -1; /* only a =
answered: it ranks first */
+    }
+    else if (rb->responded)
+    {
+   =
     return 1; /* only b answered */
+    }
+
+    /* neither answered, or =
all keys equal: keep the configured order */
+    return ra->index - rb->in=
dex;
+}
+
+int
+probe_effective_margin(const struct probe_result *r, int cl=
ient_margin)
+{
+    if (client_margin >=3D 0)
+    {
+        return clien=
t_margin;              /* the client's own setting is authoritative */
+   =
 }
+    return (int)r->reply=2Emax_latency_diff; /* else what the fastest t=
arget advertised */
+}
+
+/* Reorder cand[0=2E=2Enc) into DNS-SRV (RFC 2782=
) weighted-random order by
+ * reply=2Eweight: each position is filled by a=
 remaining entry chosen with
+ * probability proportional to its weight=2E =
When all remaining weights are 0 the
+ * current (RTT-sorted) order is kept=
=2E */
+static void
+probe_weighted_order(struct probe_result *cand, int nc=
, int64_t (*rng)(void))
+{
+    for (int pos =3D 0; pos < nc; pos++)
+    {=

+        long sum =3D 0;
+        for (int k =3D pos; k < nc; k++)
+      =
  {
+            sum +=3D cand[k]=2Ereply=2Eweight;
+        }
+        int=
 chosen =3D pos;
+        if (sum > 0)
+        {
+            int64_t r =
=3D rng() % sum; /* uniform in [0, sum) */
+            long acc =3D 0;
+  =
          for (int k =3D pos; k < nc; k++)
+            {
+                =
acc +=3D cand[k]=2Ereply=2Eweight;
+                if (acc > r)
+         =
       {
+                    chosen =3D k;
+                    break;
+  =
              }
+            }
+        }
+        /* Move the chosen entry=
 to pos, keeping the rest in RTT order (RFC 2782
+         * removes the se=
lected entry from the list)=2E */
+        struct probe_result sel =3D cand=
[chosen];
+        for (int k =3D chosen; k > pos; k--)
+        {
+       =
     cand[k] =3D cand[k - 1];
+        }
+        cand[pos] =3D sel;
+    }=

+}
+
+/* Reorder one priority run (run[0=2E=2Em), already RTT-sorted) in p=
lace: the
+ * candidates compete on weight, the rest keep their RTT order b=
ehind them=2E */
+static void
+probe_order_priority_run(struct probe_result=
 *run, int m, int client_margin, int64_t (*rng)(void))
+{
+    if (m <=3D 1=
)
+    {
+        return;
+    }
+
+    /* The fastest target's margin sets=
 the band=2E run is RTT-sorted, so the
+     * candidates are exactly its p=
refix; the band is inclusive, so the fastest
+     * is always one, also wh=
en it advertises 0=2E */
+    const unsigned int margin =3D (unsigned int)p=
robe_effective_margin(&run[0], client_margin);
+    int nc =3D 0;
+    whil=
e (nc < m && run[nc]=2Ertt_ms - run[0]=2Ertt_ms <=3D margin)
+    {
+      =
  nc++;
+    }
+
+    probe_weighted_order(run, nc, rng);
+}
+
+void
+probe=
_rank_results(struct probe_result *results, int n, int client_margin, int64=
_t (*rng)(void))
+{
+    if (n <=3D 1)
+    {
+        return;
+    }
+
+  =
  /* Base order: responders first, grouped by priority, RTT-sorted within=
=2E */
+    qsort(results, (size_t)n, sizeof(*results), probe_result_compar=
e);
+
+    /* Reorder each priority run of responders by candidate-band + w=
eight=2E */
+    int i =3D 0;
+    while (i < n && results[i]=2Eresponded)
=
+    {
+        int j =3D i;
+        while (j < n && results[j]=2Eresponde=
d
+               && results[j]=2Ereply=2Epriority =3D=3D results[i]=2Erepl=
y=2Epriority)
+        {
+            j++;
+        }
+        probe_order_=
priority_run(results + i, j - i, client_margin, rng);
+        i =3D j;
+  =
  }
+}
diff --git a/src/openvpn/probe=2Eh b/src/openvpn/probe=2Eh
index 108=
ef58=2E=2Ecf600fc 100644
--- a/src/openvpn/probe=2Eh
+++ b/src/openvpn/prob=
e=2Eh
@@ -209,4 +209,49 @@
 enum probe_verdict probe_request_check(struct b=
uffer *payload, uint64_t now, uint64_t window_secs,
                       =
                 struct probe_request *req);
 
+/* Outcome of probing one t=
arget, used to order targets best-first=2E @index is
+ * the caller's ident=
ifier for the probed target; @rtt_ms and @reply are only
+ * meaningful whe=
n @responded is true=2E */
+struct probe_result
+{
+    int index;
+    boo=
l responded;
+    unsigned int rtt_ms;      /* probe round-trip time in ms =
*/
+    struct probe_reply reply; /* the values the server advertised */
+}=
;
+
+/**
+ * Order results best-first, in place, per the server-probe selec=
tion policy:
+ *   - targets that responded rank before those that did not =
(non-responders
+ *     keep their original relative order, last);
+ *   - =
responders are grouped by priority, lowest priority value first (an
+ *    =
 absolute ordering, never overridden by latency or weight);
+ *   - within =
a priority group, the "candidates" are the responders whose RTT is
+ *     =
no more than the fastest target's margin larger than its RTT (see
+ *     p=
robe_effective_margin()), so the fastest is always one=2E Candidates are
+ =
*     ordered ahead of non-candidates;
+ *   - candidates are ordered by DN=
S-SRV (RFC 2782) weighted-random selection by
+ *     weight, so a server i=
s chosen first with probability proportional to its
+ *     weight (load di=
stribution)=2E Non-candidates follow, ordered by RTT=2E
+ *
+ * @param resu=
lts        results to reorder in place
+ * @param n              number of =
results
+ * @param client_margin  client's candidate-band margin in ms, or =
< 0 if the
+ *                       client did not set one (see probe_effe=
ctive_margin())
+ * @param rng            returns a non-negative random val=
ue (e=2Eg=2E get_random);
+ *                       injected so this module=
 stays free of the crypto layer
+ *                       and the weighted =
ordering is deterministically testable
+ */
+void probe_rank_results(struct=
 probe_result *results, int n, int client_margin,
+                        =
int64_t (*rng)(void));
+
+/**
+ * The candidate-band margin (ms) of a prior=
ity group -- how much slower than
+ * the group's fastest target another ta=
rget may be and still be a candidate=2E
+ * The client's own setting is aut=
horitative; when client_margin < 0 the
+ * max_latency_diff advertised by t=
he fastest target (r) applies to the whole
+ * group=2E 0 then admits only =
targets tying the fastest=2E
+ */
+int probe_effective_margin(const struct =
probe_result *r, int client_margin);
+
 #endif /* ifndef PROBE_H */
diff --=
git a/tests/unit_tests/openvpn/test_pkt=2Ec b/tests/unit_tests/openvpn/test=
_pkt=2Ec
index cfb3a3b=2E=2Edc5589f 100644
--- a/tests/unit_tests/openvpn/t=
est_pkt=2Ec
+++ b/tests/unit_tests/openvpn/test_pkt=2Ec
@@ -987,7 +987,19 @=
@
         cmocka_unit_test(test_probe_reply_find_skips_unknown),
         =
cmocka_unit_test(test_probe_reply_find_rejects_unknown_mandatory),
        =
 cmocka_unit_test(test_probe_reply_find_missing),
-        cmocka_unit_test=
(test_probe_reply_find_request_tlv)
+        cmocka_unit_test(test_probe_re=
ply_find_request_tlv),
+        cmocka_unit_test(test_rank_responder_before=
_nonresponder),
+        cmocka_unit_test(test_rank_by_priority),
+        =
cmocka_unit_test(test_rank_candidate_band),
+        cmocka_unit_test(test_=
rank_advertised_margin),
+        cmocka_unit_test(test_rank_client_margin_=
overrides_advertised),
+        cmocka_unit_test(test_rank_advertised_zero_=
margin),
+        cmocka_unit_test(test_rank_slower_servers_margin_has_no_e=
ffect),
+        cmocka_unit_test(test_rank_zero_margin_weights_ties),
+   =
     cmocka_unit_test(test_rank_margin_boundary_is_inclusive),
+        cmo=
cka_unit_test(test_rank_weighted_selection),
+        cmocka_unit_test(test=
_rank_weighted_keeps_rtt_order_of_rest),
+        cmocka_unit_test(test_ran=
k_nonresponders_last)
     };
 
     return cmocka_run_group_tests_name("pk=
t tests", tests, NULL, NULL);
diff --git a/tests/unit_tests/openvpn/test_pr=
obe=2Ec b/tests/unit_tests/openvpn/test_probe=2Ec
index d1272117=2E=2E335f8=
d6 100644
--- a/tests/unit_tests/openvpn/test_probe=2Ec
+++ b/tests/unit_te=
sts/openvpn/test_probe=2Ec
@@ -708,3 +708,255 @@
 
     gc_free(&gc);
 }
+
=
+/* Deterministic RNG stubs for the weighted-selection ordering=2E rank_rng=
_zero
+ * makes the weighted draw always pick the first remaining candidate=
, preserving
+ * order; rank_rng_fixed returns a value we set to land in a =
chosen weight slice=2E */
+static int64_t
+rank_rng_zero(void)
+{
+    retu=
rn 0;
+}
+
+static int64_t rank_rng_value;
+static int64_t
+rank_rng_fixed(=
void)
+{
+    return rank_rng_value;
+}
+
+/* Picking a weighted entry must=
 not disturb the RTT order of the entries it
+ * was picked ahead of: RFC 2=
782 removes the selection, it does not swap=2E */
+void
+test_rank_weighted=
_keeps_rtt_order_of_rest(void **state)
+{
+    /* same priority, all in ban=
d; only the slowest advertises a weight, so it
+     * is drawn first and t=
he two weight-0 entries must follow in RTT order=2E */
+    struct probe_re=
sult r[] =3D {
+        { =2Eindex =3D 0, =2Eresponded =3D true, =2Ertt_ms =
=3D 20, =2Ereply =3D { =2Epriority =3D 10, =2Eweight =3D 0 } },
+        { =
=2Eindex =3D 1, =2Eresponded =3D true, =2Ertt_ms =3D 30, =2Ereply =3D { =2E=
priority =3D 10, =2Eweight =3D 0 } },
+        { =2Eindex =3D 2, =2Erespond=
ed =3D true, =2Ertt_ms =3D 40, =2Ereply =3D { =2Epriority =3D 10, =2Eweight=
 =3D 10 } },
+    };
+
+    rank_rng_value =3D 0;
+    probe_rank_results(r=
, 3, 100, rank_rng_fixed);
+
+    assert_int_equal(r[0]=2Eindex, 2); /* the=
 only weighted entry wins the draw */
+    assert_int_equal(r[1]=2Eindex, 0=
); /* 20 ms before 30 ms */
+    assert_int_equal(r[2]=2Eindex, 1);
+}
+
+/=
* Responders rank ahead of non-responders regardless of index order=2E */
+=
void
+test_rank_responder_before_nonresponder(void **state)
+{
+    struct =
probe_result r[] =3D {
+        { =2Eindex =3D 0, =2Eresponded =3D false },=

+        { =2Eindex =3D 1, =2Eresponded =3D true, =2Ereply =3D { =2Epriori=
ty =3D 100, =2Eweight =3D 50 } },
+    };
+    probe_rank_results(r, 2, 10,=
 rank_rng_zero);
+    assert_int_equal(r[0]=2Eindex, 1);
+    assert_int_eq=
ual(r[1]=2Eindex, 0);
+}
+
+/* Among responders, the lowest priority value =
wins (an absolute ordering)=2E */
+void
+test_rank_by_priority(void **state=
)
+{
+    struct probe_result r[] =3D {
+        { =2Eindex =3D 0, =2Erespo=
nded =3D true, =2Ereply =3D { =2Epriority =3D 20, =2Eweight =3D 50 } },
+  =
      { =2Eindex =3D 1, =2Eresponded =3D true, =2Ereply =3D { =2Epriority =
=3D 5, =2Eweight =3D 50 } },
+        { =2Eindex =3D 2, =2Eresponded =3D tr=
ue, =2Ereply =3D { =2Epriority =3D 10, =2Eweight =3D 50 } },
+    };
+    p=
robe_rank_results(r, 3, 10, rank_rng_zero);
+    assert_int_equal(r[0]=2Ein=
dex, 1); /* priority 5 */
+    assert_int_equal(r[1]=2Eindex, 2); /* priori=
ty 10 */
+    assert_int_equal(r[2]=2Eindex, 0); /* priority 20 */
+}
+
+/*=
 Within a priority, only servers within the latency margin of the fastest a=
re
+ * candidates; a slower (out-of-band) server ranks behind a faster one =
no matter
+ * how large its weight=2E */
+void
+test_rank_candidate_band(vo=
id **state)
+{
+    struct probe_result r[] =3D {
+        { =2Eindex =3D 0=
,
+          =2Eresponded =3D true,
+          =2Ertt_ms =3D 100,
+        =
  =2Ereply =3D { =2Epriority =3D 10, =2Eweight =3D 1000 } },
+        { =2E=
index =3D 1, =2Eresponded =3D true, =2Ertt_ms =3D 20, =2Ereply =3D { =2Epri=
ority =3D 10, =2Eweight =3D 1 } },
+    };
+    /* margin 10ms: 20ms is fas=
test; 100ms is 80ms slower -> out of band */
+    probe_rank_results(r, 2, =
10, rank_rng_zero);
+    assert_int_equal(r[0]=2Eindex, 1); /* fast, in-ban=
d, despite tiny weight */
+    assert_int_equal(r[1]=2Eindex, 0); /* slow, =
out-of-band, despite huge weight */
+}
+
+/* A server widens its own band v=
ia the advertised max_latency_diff, joining the
+ * candidate set even when=
 it is well behind the fastest; it then participates in
+ * the weighted se=
lection=2E */
+void
+test_rank_advertised_margin(void **state)
+{
+    stru=
ct probe_result r[] =3D {
+        { =2Eindex =3D 0,
+          =2Eresponde=
d =3D true,
+          =2Ertt_ms =3D 20,
+          =2Ereply =3D { =2Eprior=
ity =3D 10, =2Eweight =3D 1, =2Emax_latency_diff =3D 200 } },
+        { =
=2Eindex =3D 1,
+          =2Eresponded =3D true,
+          =2Ertt_ms =3D =
100,
+          =2Ereply =3D { =2Epriority =3D 10, =2Eweight =3D 1000 } },
=
+    };
+    /* Client did not set a margin (-1), so the fastest server's a=
dvertised
+     * value applies: it says 200, so the 100ms server is a cand=
idate 80ms
+     * behind it; with weight 1000 (slice [1,1001)) a draw of 5=
00 selects it
+     * first=2E */
+    rank_rng_value =3D 500;
+    probe_r=
ank_results(r, 2, -1, rank_rng_fixed);
+    assert_int_equal(r[0]=2Eindex, =
1);
+}
+
+/* A client margin, even 0, overrides whatever the servers advert=
ise=2E */
+void
+test_rank_client_margin_overrides_advertised(void **state)=

+{
+    struct probe_result r[] =3D {
+        { =2Eindex =3D 0, =2Erespon=
ded =3D true, =2Ertt_ms =3D 20, =2Ereply =3D { =2Epriority =3D 10, =2Eweigh=
t =3D 1 } },
+        { =2Eindex =3D 1,
+          =2Eresponded =3D true,
+=
          =2Ertt_ms =3D 100,
+          =2Ereply =3D { =2Epriority =3D 10, =
=2Eweight =3D 1000, =2Emax_latency_diff =3D 200 } },
+    };
+    /* With t=
he advertised 200 ms the slow server would be a candidate (see
+     * test=
_rank_advertised_margin); the client's 0 leaves only the fastest=2E */
+   =
 rank_rng_value =3D 500;
+    probe_rank_results(r, 2, 0, rank_rng_fixed);
=
+    assert_int_equal(r[0]=2Eindex, 0);
+    assert_int_equal(r[1]=2Eindex,=
 1);
+}
+
+/* A slower server's own margin does not admit it: with the fast=
est advertising
+ * 0, the 100ms server is no candidate however wide its ma=
rgin or heavy its
+ * weight=2E */
+void
+test_rank_slower_servers_margin_h=
as_no_effect(void **state)
+{
+    struct probe_result r[] =3D {
+        {=
 =2Eindex =3D 0, =2Eresponded =3D true, =2Ertt_ms =3D 20, =2Ereply =3D { =
=2Epriority =3D 10, =2Eweight =3D 1 } },
+        { =2Eindex =3D 1,
+      =
    =2Eresponded =3D true,
+          =2Ertt_ms =3D 100,
+          =2Erepl=
y =3D { =2Epriority =3D 10, =2Eweight =3D 1000, =2Emax_latency_diff =3D 200=
 } },
+    };
+    rank_rng_value =3D 500;
+    probe_rank_results(r, 2, -1=
, rank_rng_fixed);
+    assert_int_equal(r[0]=2Eindex, 0);
+}
+
+/* Among c=
andidates, weight drives RFC-2782 proportional selection: a draw is
+ * map=
ped to the server whose cumulative weight slice it falls in=2E */
+void
+te=
st_rank_weighted_selection(void **state)
+{
+    /* equal priority and RTT =
-> both in band; weights 30 and 70, sum 100:
+     * index 0 owns [0,30), i=
ndex 1 owns [30,100)=2E */
+    const struct probe_result base[] =3D {
+   =
     { =2Eindex =3D 0, =2Eresponded =3D true, =2Ertt_ms =3D 20, =2Ereply =
=3D { =2Epriority =3D 10, =2Eweight =3D 30 } },
+        { =2Eindex =3D 1, =
=2Eresponded =3D true, =2Ertt_ms =3D 20, =2Ereply =3D { =2Epriority =3D 10,=
 =2Eweight =3D 70 } },
+    };
+    struct probe_result r[2];
+
+    memcpy=
(r, base, sizeof(base));
+    rank_rng_value =3D 10; /* falls in index 0's =
slice */
+    probe_rank_results(r, 2, 50, rank_rng_fixed);
+    assert_int=
_equal(r[0]=2Eindex, 0);
+
+    memcpy(r, base, sizeof(base));
+    rank_rn=
g_value =3D 50; /* falls in index 1's slice */
+    probe_rank_results(r, 2=
, 50, rank_rng_fixed);
+    assert_int_equal(r[0]=2Eindex, 1);
+}
+
+/* The=
 fastest advertising 0 means "compare on latency alone": the band is
+ * em=
pty, so weight cannot float a slower peer ahead of it=2E The same pair with=
 a
+ * band advertised does let weight decide=2E */
+void
+test_rank_advert=
ised_zero_margin(void **state)
+{
+    const struct probe_result base[] =3D=
 {
+        { =2Eindex =3D 0, =2Eresponded =3D true, =2Ertt_ms =3D 20, =2Er=
eply =3D { =2Epriority =3D 10, =2Eweight =3D 1 } },
+        { =2Eindex =3D=
 1, =2Eresponded =3D true, =2Ertt_ms =3D 40, =2Ereply =3D { =2Epriority =3D=
 10, =2Eweight =3D 1000 } },
+    };
+    struct probe_result r[2];
+
+    =
memcpy(r, base, sizeof(base));
+    rank_rng_value =3D 500;
+    probe_rank=
_results(r, 2, -1, rank_rng_fixed);
+    assert_int_equal(r[0]=2Eindex, 0);=
 /* both advertise 0 -> fastest wins */
+
+    memcpy(r, base, sizeof(base)=
);
+    r[0]=2Ereply=2Emax_latency_diff =3D 50;
+    r[1]=2Ereply=2Emax_lat=
ency_diff =3D 50;
+    rank_rng_value =3D 500;            /* falls in the w=
eight-1000 slice [1,1001) */
+    probe_rank_results(r, 2, -1, rank_rng_fix=
ed);
+    assert_int_equal(r[0]=2Eindex, 1); /* 20ms behind but inside a 50=
ms band */
+}
+
+/* Targets tied at the fastest RTT are all candidates even=
 at margin 0, so
+ * weight still distributes load between them=2E */
+void=

+test_rank_zero_margin_weights_ties(void **state)
+{
+    struct probe_res=
ult r[] =3D {
+        { =2Eindex =3D 0,
+          =2Eresponded =3D true,
=
+          =2Ertt_ms =3D 20,
+          =2Ereply =3D { =2Epriority =3D 10, =
=2Eweight =3D 1, =2Emax_latency_diff =3D 0 } },
+        { =2Eindex =3D 1,
=
+          =2Eresponded =3D true,
+          =2Ertt_ms =3D 20,
+          =
=2Ereply =3D { =2Epriority =3D 10, =2Eweight =3D 1000, =2Emax_latency_diff =
=3D 0 } },
+    };
+    rank_rng_value =3D 500; /* falls in the weight-1000=
 slice [1,1001) */
+    probe_rank_results(r, 2, -1, rank_rng_fixed);
+    =
assert_int_equal(r[0]=2Eindex, 1);
+}
+
+/* A target exactly its advertised=
 margin behind the fastest is still a
+ * candidate ("no more than max_late=
ncy_diff larger than the lowest RTT")=2E */
+void
+test_rank_margin_boundar=
y_is_inclusive(void **state)
+{
+    struct probe_result r[] =3D {
+       =
 { =2Eindex =3D 0,
+          =2Eresponded =3D true,
+          =2Ertt_ms =
=3D 20,
+          =2Ereply =3D { =2Epriority =3D 10, =2Eweight =3D 1, =2Em=
ax_latency_diff =3D 10 } },
+        { =2Eindex =3D 1,
+          =2Erespon=
ded =3D true,
+          =2Ertt_ms =3D 30,
+          =2Ereply =3D { =2Epri=
ority =3D 10, =2Eweight =3D 1000, =2Emax_latency_diff =3D 10 } },
+    };
+=
    rank_rng_value =3D 500;
+    probe_rank_results(r, 2, -1, rank_rng_fixe=
d);
+    assert_int_equal(r[0]=2Eindex, 1); /* exactly 10ms behind, in band=
, wins on weight */
+}
+
+/* Non-responders are placed last, keeping their =
original relative order=2E */
+void
+test_rank_nonresponders_last(void **st=
ate)
+{
+    struct probe_result r[] =3D {
+        { =2Eindex =3D 0, =2Ere=
sponded =3D false },
+        { =2Eindex =3D 1, =2Eresponded =3D true, =2Er=
tt_ms =3D 20, =2Ereply =3D { =2Epriority =3D 10, =2Eweight =3D 50 } },
+   =
     { =2Eindex =3D 2, =2Eresponded =3D false },
+        { =2Eindex =3D 3,=
 =2Eresponded =3D true, =2Ertt_ms =3D 20, =2Ereply =3D { =2Epriority =3D 10=
, =2Eweight =3D 50 } },
+    };
+    probe_rank_results(r, 4, 10, rank_rng_=
zero);
+    assert_int_equal(r[0]=2Eindex, 1); /* responder (rng_zero keeps=
 order) */
+    assert_int_equal(r[1]=2Eindex, 3); /* responder */
+    ass=
ert_int_equal(r[2]=2Eindex, 0); /* non-responder, original order kept */
+ =
   assert_int_equal(r[3]=2Eindex, 2);
+}
diff --git a/tests/unit_tests/open=
vpn/test_probe=2Eh b/tests/unit_tests/openvpn/test_probe=2Eh
index 52864cc=
=2E=2Eee61754 100644
--- a/tests/unit_tests/openvpn/test_probe=2Eh
+++ b/te=
sts/unit_tests/openvpn/test_probe=2Eh
@@ -79,4 +79,28 @@
 
 void test_probe=
_reply_find_request_tlv(void **state);
 
+void test_rank_responder_before_n=
onresponder(void **state);
+
+void test_rank_by_priority(void **state);
+
+=
void test_rank_candidate_band(void **state);
+
+void test_rank_advertised_m=
argin(void **state);
+
+void test_rank_client_margin_overrides_advertised(v=
oid **state);
+
+void test_rank_advertised_zero_margin(void **state);
+
+vo=
id test_rank_slower_servers_margin_has_no_effect(void **state);
+
+void tes=
t_rank_zero_margin_weights_ties(void **state);
+
+void test_rank_margin_bou=
ndary_is_inclusive(void **state);
+
+void test_rank_weighted_selection(void=
 **state);
+
+void test_rank_weighted_keeps_rtt_order_of_rest(void **state)=
;
+
+void test_rank_nonresponders_last(void **state);
+
 #endif

-- 
To vie=
w, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1746?usp=3Demail
To uns=
ubscribe, or for help writing mail filters, visit https://gerrit=2Eopenvpn=
=2Enet/settings?usp=3Demail

Gerrit-MessageType: newpatchset
Gerrit-Project=
: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I55da68cc341bcfc707fd34ca=
2f84ff9b6a55501f
Gerrit-Change-Number: 1746
Gerrit-PatchSet: 26
Gerrit-Owne=
r: Lev Stipakov <lstipakov@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne=
-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Ralf Lici <ralf@mandelbit=2Ecom>
G=
errit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-At=
tention: Ralf Lici <ralf@mandelbit=2Ecom>
Gerrit-Attention: Arne Schwabe <a=
rne-openvpn@rfc2549=2Eorg>

--jodD/iDDvcc=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Ralf Lici=2E </p>
<p>Lev Stipakov <stro=
ng>uploaded patch set #26</strong> to this change=2E</p><p><a href=3D"https=
://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1746?usp=3Demail">View Change</a></p>=
<pre class=3D"blocks" style=3D"font-family: monospace,monospace; white-spac=
e: pre-wrap;">probe: Add probe-result ranking for server selection<br><br>A=
dd probe_rank_results(), which orders probe results best-first:<br>responde=
rs before non-responders, responders grouped by priority (lowest<br>value f=
irst), and within a priority group the candidates -- those whose<br>RTT is =
within the fastest target&#39;s margin -- ahead of the rest, ordered<br>by =
DNS-SRV (RFC 2782) weighted-random selection so load is distributed<br>by w=
eight=2E Non-candidates follow by RTT=2E<br><br>probe_effective_margin() is=
 the band: the client&#39;s own setting when it<br>configured one, else the=
 max_latency_diff the fastest target advertised=2E<br><br>The candidates ar=
e a prefix of the RTT-sorted run, so the split needs a<br>count rather than=
 a partition, and the ranking allocates nothing=2E<br><br>The RNG is a para=
meter rather than a direct get_random() call, so this<br>module stays free =
of the crypto layer and the weighted ordering is<br>deterministically testa=
ble=2E<br><br>Exercised by unit tests; the client probe path calls it in a =
follow-up=2E<br><br>Change-Id: I55da68cc341bcfc707fd34ca2f84ff9b6a55501f<br=
>Signed-off-by: Lev Stipakov &lt;lev@openvpn=2Enet&gt;<br>---<br>M src/open=
vpn/probe=2Ec<br>M src/openvpn/probe=2Eh<br>M tests/unit_tests/openvpn/test=
_pkt=2Ec<br>M tests/unit_tests/openvpn/test_probe=2Ec<br>M tests/unit_tests=
/openvpn/test_probe=2Eh<br>5 files changed, 468 insertions(+), 1 deletion(-=
)<br><br></pre><pre class=3D"blocks" style=3D"font-family: monospace,monosp=
ace; white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/op=
envpn refs/changes/46/1746/26</pre><pre style=3D"font-family: monospace,mon=
ospace; white-space: pre-wrap;"><span>diff --git a/src/openvpn/probe=2Ec b/=
src/openvpn/probe=2Ec</span><br><span>index 27de23a=2E=2Ed7211be 100644</sp=
an><br><span>--- a/src/openvpn/probe=2Ec</span><br><span>+++ b/src/openvpn/=
probe=2Ec</span><br><span>@@ -128,3 +128,137 @@</span><br><span>     }</spa=
n><br><span>     return probe_timestamp_in_window(req-&gt;timestamp, now, w=
indow_secs) ? PROBE_OK : PROBE_STALE;</span><br><span> }</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+/* Base ordering: responders before non-responders, then =
by priority (lower</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
* first), then by RTT (lower first), then by original index for determinism=
=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * This groups r=
esponders into priority runs pre-sorted by RTT, which the</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+ * candidate-band step below relies o=
n (run[0] is the fastest in its group)=2E */</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+static int</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+probe_result_compare(const void *a, const void *b)</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    const struct probe_result *ra =3D a;</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    const struct probe_re=
sult *rb =3D b;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (ra-&gt;responde=
d &amp;&amp; rb-&gt;responded)</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
     /* both answered: lowest priority first, then lowest RTT */</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+        if (ra-&gt;reply=2Epri=
ority !=3D rb-&gt;reply=2Epriority)</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+        {</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+            return ra-&gt;reply=2Epriority &lt; rb-&gt;reply=2Epriori=
ty ? -1 : 1;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
 }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        if (ra-&g=
t;rtt_ms !=3D rb-&gt;rtt_ms)</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+        {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
           return ra-&gt;rtt_ms &lt; rb-&gt;rtt_ms ? -1 : 1;</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    else if (ra-&gt;responded)</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+        return -1; /* only a answered: it ranks first */</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    else if (rb-&gt;responded)</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        return 1; /* only b answered */</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    /* neither answered, or all keys equal: keep the c=
onfigured order */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   return ra-&gt;index - rb-&gt;index;</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+int</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+probe_effective_margin(const struc=
t probe_result *r, int client_margin)</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    if (client_margin &gt;=3D 0)</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
       return client_margin;              /* the client&#39;s own setting i=
s authoritative */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    return (int=
)r-&gt;reply=2Emax_latency_diff; /* else what the fastest target advertised=
 */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+/* Reorder cand[0=2E=2Enc) into DNS-SRV (RFC 2782) we=
ighted-random order by</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+ * reply=2Eweight: each position is filled by a remaining entry chosen w=
ith</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * probability p=
roportional to its weight=2E When all remaining weights are 0 the</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+ * current (RTT-sorted) order=
 is kept=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+stati=
c void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+probe_weighte=
d_order(struct probe_result *cand, int nc, int64_t (*rng)(void))</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    for (int pos =3D 0; pos &lt; nc; pos++)</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+        long sum =3D 0;</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+        for (int k =3D pos; k &lt;=
 nc; k++)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        {<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+            sum +=3D=
 cand[k]=2Ereply=2Eweight;</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+        }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
     int chosen =3D pos;</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+        if (sum &gt; 0)</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+        {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
           int64_t r =3D rng() % sum; /* uniform in [0, sum) */</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+            long acc =3D 0;</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+            for (int k =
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
 to pos, keeping the rest in RTT order (RFC 2782</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+         * removes the selected entry from the=
 list)=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
 struct probe_result sel =3D cand[chosen];</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+        for (int k =3D chosen; k &gt; pos; k--)</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+            cand[k] =3D cand[k - 1=
];</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+        cand[pos] =3D sel;<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+/* Reorder one priority run (run[0=2E=2Em), already RTT-sorted) in plac=
e: the</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * candidates=
 compete on weight, the rest keep their RTT order behind them=2E */</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+static void</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+probe_order_priority_run(struct pro=
be_result *run, int m, int client_margin, int64_t (*rng)(void))</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    if (m &lt;=3D 1)</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+        return;</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* The fastest targe=
t&#39;s margin sets the band=2E run is RTT-sorted, so the</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+     * candidates are exactly its pre=
fix; the band is inclusive, so the fastest</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+     * is always one, also when it advertises 0=2E *=
/</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    const unsigned=
 int margin =3D (unsigned int)probe_effective_margin(&amp;run[0], client_ma=
rgin);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    int nc =
=3D 0;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    while (nc=
 &lt; m &amp;&amp; run[nc]=2Ertt_ms - run[0]=2Ertt_ms &lt;=3D margin)</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+        nc++;</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 probe_weighted_order(run, nc, rng);</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+void</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+probe_rank_results(struct probe_res=
ult *results, int n, int client_margin, int64_t (*rng)(void))</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    if (n &lt;=3D 1)</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+        return;</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    /* Base order: respond=
ers first, grouped by priority, RTT-sorted within=2E */</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    qsort(results, (size_t)n, sizeof(*r=
esults), probe_result_compare);</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* =
Reorder each priority run of responders by candidate-band + weight=2E */</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    int i =3D 0;</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    while (i &lt; n &amp;=
&amp; results[i]=2Eresponded)</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
    int j =3D i;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
     while (j &lt; n &amp;&amp; results[j]=2Eresponded</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+               &amp;&amp; results[j]=2Er=
eply=2Epriority =3D=3D results[i]=2Ereply=2Epriority)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+            j++;</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+        }</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+        probe_order_priority_run(results + i, j - i, client_marg=
in, rng);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        i =
=3D j;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span>diff --gi=
t a/src/openvpn/probe=2Eh b/src/openvpn/probe=2Eh</span><br><span>index 108=
ef58=2E=2Ecf600fc 100644</span><br><span>--- a/src/openvpn/probe=2Eh</span>=
<br><span>+++ b/src/openvpn/probe=2Eh</span><br><span>@@ -209,4 +209,49 @@<=
/span><br><span> enum probe_verdict probe_request_check(struct buffer *payl=
oad, uint64_t now, uint64_t window_secs,</span><br><span>                  =
                      struct probe_request *req);</span><br><span> </span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+/* Outcome of probing one t=
arget, used to order targets best-first=2E @index is</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+ * the caller&#39;s identifier for the pr=
obed target; @rtt_ms and @reply are only</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+ * meaningful when @responded is true=2E */</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+struct probe_result</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    int index;</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    bool responded;</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    unsigned int rtt_ms;      /* probe round-trip tim=
e in ms */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struc=
t probe_reply reply; /* the values the server advertised */</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+};</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+/**</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * Order res=
ults best-first, in place, per the server-probe selection policy:</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+ *   - targets that responded=
 rank before those that did not (non-responders</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+ *     keep their original relative order, last=
);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *   - responders=
 are grouped by priority, lowest priority value first (an</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+ *     absolute ordering, never overr=
idden by latency or weight);</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+ *   - within a priority group, the &quot;candidates&quot; are the=
 responders whose RTT is</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+ *     no more than the fastest target&#39;s margin larger than its RT=
T (see</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *     probe_=
effective_margin()), so the fastest is always one=2E Candidates are</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+ *     ordered ahead of non=
-candidates;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *   - =
candidates are ordered by DNS-SRV (RFC 2782) weighted-random selection by</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *     weight, so a s=
erver is chosen first with probability proportional to its</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+ *     weight (load distribution)=2E=
 Non-candidates follow, ordered by RTT=2E</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+ *</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+ * @param results        results to reorder in place</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+ * @param n              number of re=
sults</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * @param clie=
nt_margin  client&#39;s candidate-band margin in ms, or &lt; 0 if the</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+ *                       =
client did not set one (see probe_effective_margin())</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+ * @param rng            returns a non-ne=
gative random value (e=2Eg=2E get_random);</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+ *                       injected so this module sta=
ys free of the crypto layer</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+ *                       and the weighted ordering is deterministic=
ally testable</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ */</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+void probe_rank_result=
s(struct probe_result *results, int n, int client_margin,</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+                        int64_t (*rng=
)(void));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+/**</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+ * The candidate-band margin (ms) of a priori=
ty group -- how much slower than</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+ * the group&#39;s fastest target another target may be and st=
ill be a candidate=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+ * The client&#39;s own setting is authoritative; when client_margin &lt;=
 0 the</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * max_latenc=
y_diff advertised by the fastest target (r) applies to the whole</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+ * group=2E 0 then admits only=
 targets tying the fastest=2E</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+ */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+int pr=
obe_effective_margin(const struct probe_result *r, int client_margin);</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span> #endif=
 /* ifndef PROBE_H */</span><br><span>diff --git a/tests/unit_tests/openvpn=
/test_pkt=2Ec b/tests/unit_tests/openvpn/test_pkt=2Ec</span><br><span>index=
 cfb3a3b=2E=2Edc5589f 100644</span><br><span>--- a/tests/unit_tests/openvpn=
/test_pkt=2Ec</span><br><span>+++ b/tests/unit_tests/openvpn/test_pkt=2Ec</=
span><br><span>@@ -987,7 +987,19 @@</span><br><span>         cmocka_unit_te=
st(test_probe_reply_find_skips_unknown),</span><br><span>         cmocka_un=
it_test(test_probe_reply_find_rejects_unknown_mandatory),</span><br><span> =
        cmocka_unit_test(test_probe_reply_find_missing),</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-        cmocka_unit_test(test_probe_repl=
y_find_request_tlv)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
        cmocka_unit_test(test_probe_reply_find_request_tlv),</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+        cmocka_unit_test(test_rank=
_responder_before_nonresponder),</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+        cmocka_unit_test(test_rank_by_priority),</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+        cmocka_unit_test(test_ran=
k_candidate_band),</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
       cmocka_unit_test(test_rank_advertised_margin),</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        cmocka_unit_test(test_rank_client=
_margin_overrides_advertised),</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+        cmocka_unit_test(test_rank_advertised_zero_margin),</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+        cmocka_unit_test=
(test_rank_slower_servers_margin_has_no_effect),</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+        cmocka_unit_test(test_rank_zero_margin=
_weights_ties),</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
    cmocka_unit_test(test_rank_margin_boundary_is_inclusive),</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+        cmocka_unit_test(test_ran=
k_weighted_selection),</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+        cmocka_unit_test(test_rank_weighted_keeps_rtt_order_of_rest),</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+        cmocka_unit_te=
st(test_rank_nonresponders_last)</span><br><span>     };</span><br><span> <=
/span><br><span>     return cmocka_run_group_tests_name(&quot;pkt tests&quo=
t;, tests, NULL, NULL);</span><br><span>diff --git a/tests/unit_tests/openv=
pn/test_probe=2Ec b/tests/unit_tests/openvpn/test_probe=2Ec</span><br><span=
>index d1272117=2E=2E335f8d6 100644</span><br><span>--- a/tests/unit_tests/=
openvpn/test_probe=2Ec</span><br><span>+++ b/tests/unit_tests/openvpn/test_=
probe=2Ec</span><br><span>@@ -708,3 +708,255 @@</span><br><span> </span><br=
><span>     gc_free(&amp;gc);</span><br><span> }</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+/* Deterministic RNG stubs for the weighted-selection ordering=2E=
 rank_rng_zero</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * ma=
kes the weighted draw always pick the first remaining candidate, preserving=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * order; rank_rng_=
fixed returns a value we set to land in a chosen weight slice=2E */</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+static int64_t</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+rank_rng_zero(void)</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    return 0;</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static int64_t ran=
k_rng_value;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static =
int64_t</span><br><span style=3D"color: hsl(120, 100%, 40%);">+rank_rng_fix=
ed(void)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    return rank_rng_value;</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+/* Picking a weighted entry must not disturb the RTT order =
of the entries it</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *=
 was picked ahead of: RFC 2782 removes the selection, it does not swap=2E *=
/</span><br><span style=3D"color: hsl(120, 100%, 40%);">+void</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+test_rank_weighted_keeps_rtt_orde=
r_of_rest(void **state)</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* same pr=
iority, all in band; only the slowest advertises a weight, so it</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+     * is drawn first and the =
two weight-0 entries must follow in RTT order=2E */</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    struct probe_result r[] =3D {</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+        { =2Eindex =3D 0, =
=2Eresponded =3D true, =2Ertt_ms =3D 20, =2Ereply =3D { =2Epriority =3D 10,=
 =2Eweight =3D 0 } },</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+        { =2Eindex =3D 1, =2Eresponded =3D true, =2Ertt_ms =3D 30, =2Erep=
ly =3D { =2Epriority =3D 10, =2Eweight =3D 0 } },</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+        { =2Eindex =3D 2, =2Eresponded =3D tr=
ue, =2Ertt_ms =3D 40, =2Ereply =3D { =2Epriority =3D 10, =2Eweight =3D 10 }=
 },</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    };</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    rank_rng_value =3D 0;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    probe_rank_results(r, 3, 100, rank_rn=
g_fixed);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(r[0]=2Ei=
ndex, 2); /* the only weighted entry wins the draw */</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(r[1]=2Eindex, 0); /*=
 20 ms before 30 ms */</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    assert_int_equal(r[2]=2Eindex, 1);</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* Responders r=
ank ahead of non-responders regardless of index order=2E */</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+void</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+test_rank_responder_before_nonresponder(void **sta=
te)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    struct probe_result r[] =3D {<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+        { =2Eindex =
=3D 0, =2Eresponded =3D false },</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+        { =2Eindex =3D 1, =2Eresponded =3D true, =2Ereply =3D =
{ =2Epriority =3D 100, =2Eweight =3D 50 } },</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    };</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    probe_rank_results(r, 2, 10, rank_rng_zero);</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(r[0]=2Eindex,=
 1);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_=
equal(r[1]=2Eindex, 0);</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+/* Among responders, the lowest p=
riority value wins (an absolute ordering)=2E */</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+void</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+test_rank_by_priority(void **state)</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    struct probe_result r[] =3D {</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+        { =2Eindex =3D 0, =2Eresponded =3D true, =
=2Ereply =3D { =2Epriority =3D 20, =2Eweight =3D 50 } },</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+        { =2Eindex =3D 1, =2Eresponded=
 =3D true, =2Ereply =3D { =2Epriority =3D 5, =2Eweight =3D 50 } },</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+        { =2Eindex =3D 2, =
=2Eresponded =3D true, =2Ereply =3D { =2Epriority =3D 10, =2Eweight =3D 50 =
} },</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    };</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    probe_rank_results(r, 3,=
 10, rank_rng_zero);</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    assert_int_equal(r[0]=2Eindex, 1); /* priority 5 */</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(r[1]=2Eindex, 2);=
 /* priority 10 */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   assert_int_equal(r[2]=2Eindex, 0); /* priority 20 */</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/=
* Within a priority, only servers within the latency margin of the fastest =
are</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * candidates; a=
 slower (out-of-band) server ranks behind a faster one no matter</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+ * how large its weight=2E */<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+void</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+test_rank_candidate_band(void **sta=
te)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    struct probe_result r[] =3D {<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+        { =2Eindex =
=3D 0,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+          =2E=
responded =3D true,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
          =2Ertt_ms =3D 100,</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+          =2Ereply =3D { =2Epriority =3D 10, =2Eweight =3D 1000 } =
},</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        { =2Einde=
x =3D 1, =2Eresponded =3D true, =2Ertt_ms =3D 20, =2Ereply =3D { =2Epriorit=
y =3D 10, =2Eweight =3D 1 } },</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    };</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  /* margin 10ms: 20ms is fastest; 100ms is 80ms slower -&gt; out of band *=
/</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    probe_rank_res=
ults(r, 2, 10, rank_rng_zero);</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    assert_int_equal(r[0]=2Eindex, 1); /* fast, in-band, despite=
 tiny weight */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
assert_int_equal(r[1]=2Eindex, 0); /* slow, out-of-band, despite huge weigh=
t */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+/* A server widens its own band via the advertised m=
ax_latency_diff, joining the</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+ * candidate set even when it is well behind the fastest; it then =
participates in</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * t=
he weighted selection=2E */</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+test_ra=
nk_advertised_margin(void **state)</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 struct probe_result r[] =3D {</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+        { =2Eindex =3D 0,</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+          =2Eresponded =3D true,</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+          =2Ertt_ms =3D 20,</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+          =2Ereply =3D { =2Epriority =
=3D 10, =2Eweight =3D 1, =2Emax_latency_diff =3D 200 } },</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+        { =2Eindex =3D 1,</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+          =2Eresponded =3D true=
,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+          =2Ertt_m=
s =3D 100,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+         =
 =2Ereply =3D { =2Epriority =3D 10, =2Eweight =3D 1000 } },</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    };</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    /* Client did not set a margin (-1), so the =
fastest server&#39;s advertised</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+     * value applies: it says 200, so the 100ms server is a can=
didate 80ms</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     * b=
ehind it; with weight 1000 (slice [1,1001)) a draw of 500 selects it</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+     * first=2E */</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    rank_rng_value =3D 500;=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    probe_rank_resu=
lts(r, 2, -1, rank_rng_fixed);</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    assert_int_equal(r[0]=2Eindex, 1);</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* A cl=
ient margin, even 0, overrides whatever the servers advertise=2E */</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+void</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+test_rank_client_margin_overrides_adverti=
sed(void **state)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct probe_res=
ult r[] =3D {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
  { =2Eindex =3D 0, =2Eresponded =3D true, =2Ertt_ms =3D 20, =2Ereply =3D {=
 =2Epriority =3D 10, =2Eweight =3D 1 } },</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+        { =2Eindex =3D 1,</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+          =2Eresponded =3D true,</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+          =2Ertt_ms =3D 100,</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+          =2Ereply =3D { =
=2Epriority =3D 10, =2Eweight =3D 1000, =2Emax_latency_diff =3D 200 } },</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    };</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    /* With the advertised 200 ms t=
he slow server would be a candidate (see</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+     * test_rank_advertised_margin); the client&#39;s =
0 leaves only the fastest=2E */</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    rank_rng_value =3D 500;</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    probe_rank_results(r, 2, 0, rank_rng_fixed);</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(r[0]=
=2Eindex, 0);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    as=
sert_int_equal(r[1]=2Eindex, 1);</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+/* A slower server&#39;s=
 own margin does not admit it: with the fastest advertising</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+ * 0, the 100ms server is no candid=
ate however wide its margin or heavy its</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+ * weight=2E */</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+void</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+test_rank_slower_servers_margin_has_no_effect(void **state)</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    struct probe_result r[] =3D {</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+        { =2Eindex =3D 0, =2Eresponde=
d =3D true, =2Ertt_ms =3D 20, =2Ereply =3D { =2Epriority =3D 10, =2Eweight =
=3D 1 } },</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        {=
 =2Eindex =3D 1,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
       =2Eresponded =3D true,</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+          =2Ertt_ms =3D 100,</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+          =2Ereply =3D { =2Epriority =3D 10, =2Eweight =
=3D 1000, =2Emax_latency_diff =3D 200 } },</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    };</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    rank_rng_value =3D 500;</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    probe_rank_results(r, 2, -1, rank_rng_fixed);</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(r[0]=
=2Eindex, 0);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+/* Among candidates, weight drives RFC-27=
82 proportional selection: a draw is</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+ * mapped to the server whose cumulative weight slice it f=
alls in=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+void</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+test_rank_weighted_se=
lection(void **state)</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* equal pri=
ority and RTT -&gt; both in band; weights 30 and 70, sum 100:</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+     * index 0 owns [0,30), index=
 1 owns [30,100)=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    const struct probe_result base[] =3D {</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+        { =2Eindex =3D 0, =2Eresponded =3D true, =
=2Ertt_ms =3D 20, =2Ereply =3D { =2Epriority =3D 10, =2Eweight =3D 30 } },<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+        { =2Eindex =
=3D 1, =2Eresponded =3D true, =2Ertt_ms =3D 20, =2Ereply =3D { =2Epriority =
=3D 10, =2Eweight =3D 70 } },</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    };</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 struct probe_result r[2];</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    memcpy(r=
, base, sizeof(base));</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    rank_rng_value =3D 10; /* falls in index 0&#39;s slice */</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    probe_rank_results(r, 2, 5=
0, rank_rng_fixed);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    assert_int_equal(r[0]=2Eindex, 0);</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    memcpy(r, base, sizeof(base));</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    rank_rng_value =3D 50; /* falls in index 1&#39;s slice *=
/</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    probe_rank_res=
ults(r, 2, 50, rank_rng_fixed);</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    assert_int_equal(r[0]=2Eindex, 1);</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* The=
 fastest advertising 0 means &quot;compare on latency alone&quot;: the band=
 is</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * empty, so wei=
ght cannot float a slower peer ahead of it=2E The same pair with a</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+ * band advertised does let =
weight decide=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+test_rank_adver=
tised_zero_margin(void **state)</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    co=
nst struct probe_result base[] =3D {</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+        { =2Eindex =3D 0, =2Eresponded =3D true, =2Ertt_ms=
 =3D 20, =2Ereply =3D { =2Epriority =3D 10, =2Eweight =3D 1 } },</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+        { =2Eindex =3D 1, =2Er=
esponded =3D true, =2Ertt_ms =3D 40, =2Ereply =3D { =2Epriority =3D 10, =2E=
weight =3D 1000 } },</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    };</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct p=
robe_result r[2];</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    memcpy(r, base, s=
izeof(base));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    ra=
nk_rng_value =3D 500;</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    probe_rank_results(r, 2, -1, rank_rng_fixed);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(r[0]=2Eindex, 0); /*=
 both advertise 0 -&gt; fastest wins */</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    memcpy(r, base, sizeof(base));</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    r[0]=2Ereply=2Emax_latency_diff =3D 50;</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    r[1]=2Ereply=2Emax_latency_diff=
 =3D 50;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    rank_rn=
g_value =3D 500;            /* falls in the weight-1000 slice [1,1001) */</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    probe_rank_result=
s(r, 2, -1, rank_rng_fixed);</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    assert_int_equal(r[0]=2Eindex, 1); /* 20ms behind but inside a=
 50ms band */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+/* Targets tied at the fastest RTT are al=
l candidates even at margin 0, so</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+ * weight still distributes load between them=2E */</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+void</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+test_rank_zero_margin_weights_ties(void **st=
ate)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    struct probe_result r[] =3D {=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        { =2Eindex =
=3D 0,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+          =2E=
responded =3D true,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
          =2Ertt_ms =3D 20,</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+          =2Ereply =3D { =2Epriority =3D 10, =2Eweight =3D 1, =2Ema=
x_latency_diff =3D 0 } },</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+        { =2Eindex =3D 1,</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+          =2Eresponded =3D true,</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+          =2Ertt_ms =3D 20,</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+          =2Ereply =3D { =2Epriority =3D =
10, =2Eweight =3D 1000, =2Emax_latency_diff =3D 0 } },</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    };</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    rank_rng_value =3D 500; /* falls in the weight-10=
00 slice [1,1001) */</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    probe_rank_results(r, 2, -1, rank_rng_fixed);</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    assert_int_equal(r[0]=2Eindex, 1);</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+/* A target exactly its advertised margin behind the fastest=
 is still a</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * candi=
date (&quot;no more than max_latency_diff larger than the lowest RTT&quot;)=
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
=3D { =2Epriority =3D 10, =2Eweight =3D 1000, =2Emax_latency_diff =3D 10 } =
},</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    };</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    rank_rng_value =3D 500;</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    probe_rank_results=
(r, 2, -1, rank_rng_fixed);</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    assert_int_equal(r[0]=2Eindex, 1); /* exactly 10ms behind, in b=
and, wins on weight */</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+/* Non-responders are placed last,=
 keeping their original relative order=2E */</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+void</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+test_rank_nonresponders_last(void **state)</span><br><span style=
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
=2Eh</span><br><span>index 52864cc=2E=2Eee61754 100644</span><br><span>--- =
a/tests/unit_tests/openvpn/test_probe=2Eh</span><br><span>+++ b/tests/unit_=
tests/openvpn/test_probe=2Eh</span><br><span>@@ -79,4 +79,28 @@</span><br><=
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
olor: hsl(120, 100%, 40%);">+void test_rank_nonresponders_last(void **state=
);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span>=
 #endif</span><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenv=
pn=2Enet/c/openvpn/+/1746?usp=3Demail">change 1746</a>=2E To unsubscribe, o=
r for help writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=
=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"=
http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemty=
pe=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https:=
//gerrit=2Eopenvpn=2Enet/c/openvpn/+/1746?usp=3Demail"/><meta itemprop=3D"n=
ame" content=3D"View Change"/></div></div>

<div style=3D"display:none"> Ge=
rrit-MessageType: newpatchset </div>
<div style=3D"display:none"> Gerrit-Pr=
oject: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master </=
div>
<div style=3D"display:none"> Gerrit-Change-Id: I55da68cc341bcfc707fd34=
ca2f84ff9b6a55501f </div>
<div style=3D"display:none"> Gerrit-Change-Number=
: 1746 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 26 </div>
<div =
style=3D"display:none"> Gerrit-Owner: Lev Stipakov &lt;lstipakov@gmail=2Eco=
m&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt=
;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-=
Reviewer: Ralf Lici &lt;ralf@mandelbit=2Ecom&gt; </div>
<div style=3D"displ=
ay:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2E=
net&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Ralf Lici &lt=
;ralf@mandelbit=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Attent=
ion: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>

</body></html>
--jodD/iDDvcc=--


--===============4586691577561543978==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============4586691577561543978==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============4586691577561543978==--

