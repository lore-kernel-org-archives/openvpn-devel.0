Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 639F3606A329
	for <openvpn-devel@archiver.kernel.org>; Sun, 13 Dec 2026 17:11:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=CFQXkVoK;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=HIIWxvX/;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=S05PWdQl;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=VRo5AErY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=u2zB+hihDNuv3BF5hqLSLSOtFGprQ+Pq9RJm0EBwpeo=; b=CFQXkVoKVU0C/VPbn0Ly67Fxpy
	NZi98iHvrad6CE6f3/K+Lydlz97IFkkXqzolBixPnkvo6NggzDlBcVvij6VnnkbsUVL3RShdIkevs
	VxZrX316Tjc9qCR8FWBD+TlWgJdJFoghw5taVM/WOoxa2TigNXbhekEfWjYilLCFhvbQ=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xcn6t-000000005VZ-0MHH;
	Sun, 13 Dec 2026 17:11:43 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xcn6Z-000000005VH-1RhC
 for openvpn-devel@lists.sourceforge.net;
 Sun, 13 Dec 2026 17:11:23 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=mmOWo5ff/fxxaNchvSHJiBxdIQULWI9DRit4o6YUiW8=; b=HIIWxvX/Lx9Rb68s6zkRWpINqL
 wxizgjhYFNQUC5xH5SFU9xod7aeYSWn3LZOwmiKtwYwzIrZGCrIEkzvGzt+hO+fkir2i0ZyRy2OEY
 jVwAsIAMBRNfyeKXpBuAky7GgQt9RFboB7QSqpXQ1DTTtlHUXEqIV/sSyzJQmVbSBGFw=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=mmOWo5ff/fxxaNchvSHJiBxdIQULWI9DRit4o6YUiW8=; b=S05PWdQlLIO7ax4y/MrzjjVvTi
 sJsOsIsMgab9jClio6kfG3EUq/r/vX7ABUBATW6vlMVWx5r74ZSpPLtgP/D874WBgizS3KSA08w1u
 2vzfGJZg/0IT8hBEUgqOIChy/kQc+83XmRJyji0jDT4eeYmlOjJxdoCl/w4aP86tc6Ts=;
Received: from mail-wr1-f53.google.com ([209.85.221.53])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xcn6T-000000006T3-3ADy for openvpn-devel@lists.sourceforge.net;
 Sun, 13 Dec 2026 17:11:23 +0000
Received: by mail-wr1-f53.google.com with SMTP id
 ffacd0b85a97d-4acb44dcd7bso1924328f8f.0
 for <openvpn-devel@lists.sourceforge.net>;
 Sun, 13 Dec 2026 09:11:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797181871; x=1797786671; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=mmOWo5ff/fxxaNchvSHJiBxdIQULWI9DRit4o6YUiW8=;
 b=VRo5AErYm4PJrolkg+EOedaDKlURxaiSJw8fwAOxcCyVNakKyRCtv5N1nUe739Op7+
 cvL6RehjGm7YbdJ88opgw5N3sgxH5Yp6YQDNQJCu1EottuHIvkVxm8i12Hgm5jO8APmC
 OLnuapPcr7R7GkFnR37DVGiCy3qr9UPL25gRdQmSOM9w+QMCJR/Dt8g4ajSxaGVzq0E2
 isUsKV4d9xI2b9j0zR7E/Z0SLvHM+itjLWUW/5JCCIEAp+3zMayP/jXkdrmfyXHp2gTe
 PtHJvjdJRZT2zJwkpVXO6TbhayFi1xnBypyJm0VOmPB6QAigGwgVDHbImrcWcBYVC2qR
 BK0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797181871; x=1797786671;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=mmOWo5ff/fxxaNchvSHJiBxdIQULWI9DRit4o6YUiW8=;
 b=NtUDu3QK/Eakk00HsCBTr2HyjXU7XCE6xN7fYQaZQ1qbekCMpjDLd8njdu1pf9ilL3
 BGw7L7GjCNCIoTTNwYSSwvct0oKxSEIufXY9d9C3dA/buDIi+sYAFzFFEeEz6JyYi1hd
 5wRIy2wVpah/PeduN0Qzo72YaOxb+bCz/QAZ6pK8phBKdnz3guIoZlo5Xn9VDXoGylo7
 RTimff/P2g6eXN3pxwdxXbfj7PsCBF1Gm86cqz23hY6W3p+bHjgVI/Y9hqr3NNJTw+aD
 CpgXEPgsEah1Se1jDGuhFT3OxVQjePZ1eE5xaKyesE7uGQdhMVox1Y/pfhwXwbyoYI5y
 lzSQ==
X-Gm-Message-State: AB4q+uHFht2UKqT/+X8fMYY3MrlT5VtHzeDqS7X6oC/6ITo4Zi1CQPuQ
 ypW5T6LgBrMW+QMGpQcf4X9y+2qgeAYLgBW6L3RtBM65khlU5S2BUHv2p4yrAcHgCsNFZ3QVDgb
 M5WHBmTcDAx29BGXBS53NWJBToxPR18h0bknSjoJ0p4dH5WXvTrzelXK0oQrLHMbuoFysSS8L4V
 4Gpx+7CQ==
X-Gm-Gg: AZFdTZdQOF4a0h+Rsl5cTh9wTAKDaI0fDIUyF/nHN4guAU3JCme4vSwLHVcxP5Cyb19
 d3PqrVmf7ogMUxsgWxnJ8YP0ULW4X2VFHNIAJB9Ta+pxhQVHds+IAhdX0hYqpl2JikfYxU2Hoht
 /sxaj/CHuYRRSx83DzVgC7eV/oFIxGOr33qsIEgPO4Sz5mtASBxVQJO1PE+7ogf6Y6ylBbWNgfT
 NnqDDI/Rc7+aqupfP353ce0WFV+sSXoHlxvEyx6omKazctKQ1y09KjE74vhh5xmh+itcODgsHDl
 RESdimZBcwUkVGm/nH6UuMEIU7ZZlsjhy8TMZ2ynxGhvcuJXayoJkVr+r2AQfAoIS0VxJX8BEdg
 ArloAld+uPUA5MPDw2royWLW5LAoAiPsZkAq7Fiiyvhuls00WAIujC7uNZa9vWNfX5CQvJk967Q
 9DnY5+NzT/QbZFa9ZB6OyiU3Z+mG1tVvAgjeKZIlKsz4UYOEMu/DDXKHq9QgdyVkhhPapBA/W4+
 NZ3o1qa8pkoqzisYezIgGOxZ18d9kvmZu81Ksyg/vVEOirPYsBE+7qFKXznUjicooKEorcj5PGR
 ZGiiRNyhoCasBZZjtc2QpkMjHg70f5SwV8xG41N9FqA33maVhCykDQAUMX8r65ywRecR8nErSJU
 YloZJt1ExeUrjsZ+G6tD/iRLw5+CGmqbJdEZgbhj/p3SztS5y5UUID6PkSUEIbOZY+Qn1B7AdHt
 0JYkew0GsUDAyoi8IHtOndCkUPXB8tpOINyl54
X-Received: by 2002:a05:6000:2f81:b0:48d:f99d:a0d2 with SMTP id
 ffacd0b85a97d-4e558334788mr6559685f8f.15.1797181870664; 
 Sun, 13 Dec 2026 09:11:10 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e64d2612easm4867836f8f.49.2026.12.13.09.11.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Dec 2026 09:11:10 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sun, 13 Dec 2026 17:11:08 +0000
To: Lev Stipakov <lstipakov@gmail.com>, Ralf Lici <ralf@mandelbit.com>,
 Steffan Karger <steffan@karger.me>, Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 32
X-Gerrit-Change-Id: I55da68cc341bcfc707fd34ca2f84ff9b6a55501f
X-Gerrit-Change-Number: 1746
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/1746?usp=email>
X-Gerrit-Commit: a5c6b468deb3c037a646e4355af0681f52549081
In-Reply-To: <gerrit.1782719911000.I55da68cc341bcfc707fd34ca2f84ff9b6a55501f@gerrit.openvpn.net>
References: <gerrit.1782719911000.I55da68cc341bcfc707fd34ca2f84ff9b6a55501f@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzgyNzE5OTExMDAwLkk1NWRhNjhjYzM0MWJjZmM3MDdmZDM0Y2EyZjg0ZmY5YjZhNTU1MDFmQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <318d8327480e4ba0d480ed743ebbeb9226199414-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xcn6T-000000006T3-3ADy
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
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============0703254363655761632=="
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,
	SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============0703254363655761632==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="T810evjpVDU="; charset=UTF-8

--T810evjpVDU=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has uploaded a new patch set (#32) to the change originally cr=
eated by Lev Stipakov=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1746?=
usp=3Demail )

The following approvals got outdated and were removed:
Code-=
Review+2 by Steffan Karger


Change subject: probe: Add probe-result rankin=
g for server selection
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E

probe: Add probe-result ranking for server selection

Add probe_=
rank_results(), which orders probe results best-first, following
the select=
ion algorithm in the "probe request and probe reply" section of
the OpenVPN=
 wire protocol spec: responders before non-responders,
responders grouped b=
y priority (lowest value first), and within a priority
group the candidates=
 -- those whose RTT is within the margin of the
fastest -- ahead of the res=
t, in weighted-random order so load is
distributed by weight, weight-0 cand=
idates last=2E Non-candidates follow by
RTT=2E

The margin is the client's =
own setting when it configured one, else the
max_latency_diff the fastest t=
arget advertised; when several tie for the
fastest, the smallest of their v=
alues applies, so the result does not
depend on the configured order=2E

Th=
e candidates are a prefix of the RTT-sorted run, so the split needs a
count=
 rather than a partition, and the ranking allocates nothing=2E

The RNG is =
a parameter rather than a direct get_random() call, so this
module stays fr=
ee of the crypto layer and the weighted ordering is
deterministically testa=
ble=2E

Exercised by unit tests; the client probe path calls it in a follow=
-up=2E

Change-Id: I55da68cc341bcfc707fd34ca2f84ff9b6a55501f
Signed-off-by:=
 Lev Stipakov <lev@openvpn=2Enet>
Acked-by: Steffan Karger <steffan@karger=
=2Eme>
Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1746
Message-=
Id: <20261211152719=2E20642-1-gert@greenie=2Emuc=2Ede>
URL: https://lore=2E=
kernel=2Eorg/openvpn-devel/20261211152719=2E20642-1-gert@greenie=2Emuc=2Ede=

Signed-off-by: Gert Doering <gert@greenie=2Emuc=2Ede>
---
M src/openvpn/pr=
obe=2Ec
M src/openvpn/probe=2Eh
M tests/unit_tests/openvpn/test_pkt=2Ec
M t=
ests/unit_tests/openvpn/test_probe=2Ec
M tests/unit_tests/openvpn/test_prob=
e=2Eh
5 files changed, 509 insertions(+), 1 deletion(-)


  git pull ssh://=
gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/46/1746/32

diff --git a/=
src/openvpn/probe=2Ec b/src/openvpn/probe=2Ec
index 27de23a=2E=2E3d718b0 10=
0644
--- a/src/openvpn/probe=2Ec
+++ b/src/openvpn/probe=2Ec
@@ -28,6 +28,7=
 @@
 
 #include "probe=2Eh"
 #include "control_msg=2Eh"
+#include "integer=
=2Eh"
 
 bool
 probe_request_write(struct buffer *buf, const struct probe_r=
equest *r)
@@ -128,3 +129,146 @@
     }
     return probe_timestamp_in_wind=
ow(req->timestamp, now, window_secs) ? PROBE_OK : PROBE_STALE;
 }
+
+/* Bas=
e ordering: responders before non-responders, then by priority (lower
+ * f=
irst), then by RTT (lower first), then by original index for determinism=2E=

+ * This groups responders into priority runs pre-sorted by RTT, which the=

+ * candidate-band step below relies on (run[0] is the fastest in its grou=
p)=2E */
+static int
+probe_result_compare(const void *a, const void *b)
+{=

+    const struct probe_result *ra =3D a;
+    const struct probe_result *=
rb =3D b;
+
+    if (ra->responded && rb->responded)
+    {
+        /* bot=
h answered: lowest priority first, then lowest RTT */
+        if (ra->repl=
y=2Epriority !=3D rb->reply=2Epriority)
+        {
+            return ra->=
reply=2Epriority < rb->reply=2Epriority ? -1 : 1;
+        }
+        if (r=
a->rtt_ms !=3D rb->rtt_ms)
+        {
+            return ra->rtt_ms < rb->=
rtt_ms ? -1 : 1;
+        }
+    }
+    else if (ra->responded)
+    {
+   =
     return -1; /* only a answered: it ranks first */
+    }
+    else if (=
rb->responded)
+    {
+        return 1; /* only b answered */
+    }
+
+  =
  /* neither answered, or all keys equal: keep the configured order */
+   =
 return ra->index - rb->index;
+}
+
+/* The candidate-band margin (ms) of a=
n RTT-sorted priority run[0=2E=2Em): the
+ * client's own setting when it h=
as one, else the max_latency_diff of the
+ * fastest target=2E When several=
 tie for the fastest, the smallest of their
+ * values applies, so the band=
 does not depend on the configured order=2E */
+static unsigned int
+probe_=
effective_margin(const struct probe_result *run, int m, int client_margin)
=
+{
+    if (client_margin >=3D 0)
+    {
+        return (unsigned int)clie=
nt_margin;
+    }
+    unsigned int margin =3D run[0]=2Ereply=2Emax_latency=
_diff;
+    for (int k =3D 1; k < m && run[k]=2Ertt_ms =3D=3D run[0]=2Ertt_=
ms; k++)
+    {
+        margin =3D min_uint(margin, run[k]=2Ereply=2Emax_l=
atency_diff);
+    }
+    return margin;
+}
+
+/* Reorder cand[0=2E=2Enc) i=
nto weighted-random order by reply=2Eweight, as in the
+ * "probe request a=
nd probe reply" section of the OpenVPN wire protocol spec:
+ * each positio=
n is filled by a remaining entry chosen with probability
+ * proportional t=
o its weight, and the weight-0 entries come last in their
+ * current (RTT-=
sorted) order=2E */
+static void
+probe_weighted_order(struct probe_result =
*cand, int nc, int64_t (*rng)(void))
+{
+    for (int pos =3D 0; pos < nc; =
pos++)
+    {
+        int64_t sum =3D 0;
+        for (int k =3D pos; k < =
nc; k++)
+        {
+            sum +=3D cand[k]=2Ereply=2Eweight;
+      =
  }
+        int chosen =3D pos;
+        if (sum > 0)
+        {
+        =
    int64_t r =3D rng() % sum;
+            int64_t acc =3D 0;
+           =
 for (int k =3D pos; k < nc; k++)
+            {
+                acc +=3D =
cand[k]=2Ereply=2Eweight;
+                if (acc > r)
+                {
=
+                    chosen =3D k;
+                    break;
+           =
     }
+            }
+        }
+        /* Move the chosen entry to pos, =
keeping the rest in RTT order (the
+         * selected entry is removed fr=
om the list, not swapped)=2E */
+        struct probe_result sel =3D cand[c=
hosen];
+        for (int k =3D chosen; k > pos; k--)
+        {
+         =
   cand[k] =3D cand[k - 1];
+        }
+        cand[pos] =3D sel;
+    }
+=
}
+
+/* Reorder one priority run (run[0=2E=2Em), already RTT-sorted) in pla=
ce: the
+ * candidates compete on weight, the rest keep their RTT order beh=
ind them=2E */
+static void
+probe_order_priority_run(struct probe_result *=
run, int m, int client_margin, int64_t (*rng)(void))
+{
+    if (m <=3D 1)
=
+    {
+        return;
+    }
+
+    /* run is RTT-sorted, so the candidat=
es are exactly its prefix; the band is
+     * inclusive, so the fastest is=
 always one=2E */
+    const unsigned int margin =3D probe_effective_margin=
(run, m, client_margin);
+    int nc =3D 0;
+    while (nc < m && run[nc]=
=2Ertt_ms - run[0]=2Ertt_ms <=3D margin)
+    {
+        nc++;
+    }
+
+  =
  probe_weighted_order(run, nc, rng);
+}
+
+void
+probe_rank_results(struct=
 probe_result *results, int n, int client_margin, int64_t (*rng)(void))
+{
=
+    if (n <=3D 1)
+    {
+        return;
+    }
+
+    /* Base order: res=
ponders first, grouped by priority, RTT-sorted within=2E */
+    qsort(resu=
lts, (size_t)n, sizeof(*results), probe_result_compare);
+
+    /* Reorder =
each priority run of responders by candidate-band + weight=2E */
+    int i=
 =3D 0;
+    while (i < n && results[i]=2Eresponded)
+    {
+        int j =
=3D i;
+        while (j < n && results[j]=2Eresponded
+               && r=
esults[j]=2Ereply=2Epriority =3D=3D results[i]=2Ereply=2Epriority)
+       =
 {
+            j++;
+        }
+        probe_order_priority_run(results +=
 i, j - i, client_margin, rng);
+        i =3D j;
+    }
+}
diff --git a/sr=
c/openvpn/probe=2Eh b/src/openvpn/probe=2Eh
index 901ebd9=2E=2Eeb747b44 100=
644
--- a/src/openvpn/probe=2Eh
+++ b/src/openvpn/probe=2Eh
@@ -216,4 +216,=
43 @@
 enum probe_verdict probe_request_check(struct buffer *payload, uint6=
4_t now, uint64_t window_secs,
                                        stru=
ct probe_request *req);
 
+/**
+ * Outcome of probing one target, used to o=
rder targets best-first=2E
+ * @c rtt_ms and @c reply are only meaningful w=
hen @c responded is true=2E
+ */
+struct probe_result
+{
+    int index;   =
             /**< caller's identifier for the target; must be
+            =
                   *   unique, it breaks ties deterministically */
+    boo=
l responded;           /**< the target answered the probe */
+    unsigned =
int rtt_ms;      /**< probe round-trip time in ms */
+    struct probe_repl=
y reply; /**< the values the server advertised */
+};
+
+/**
+ * Order resu=
lts best-first, in place, per the server-probe selection policy:
+ *   - ta=
rgets that responded rank before those that did not (non-responders
+ *    =
 keep their original relative order, last);
+ *   - responders are grouped =
by priority, lowest priority value first;
+ *   - within a priority group, =
the "candidates" are the responders whose RTT is
+ *     no more than the m=
argin larger than the fastest one's, so the fastest is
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
ssageType: newpatchset
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit=
-Change-Id: I55da68cc341bcfc707fd34ca2f84ff9b6a55501f
Gerrit-Change-Number:=
 1746
Gerrit-PatchSet: 32
Gerrit-Owner: Lev Stipakov <lstipakov@gmail=2Ecom=
>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewe=
r: Ralf Lici <ralf@mandelbit=2Ecom>
Gerrit-Reviewer: Steffan Karger <steffa=
n@karger=2Eme>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=
=2Enet>

--T810evjpVDU=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>uploaded patch set #32</strong> to the change originally created by Lev=
 Stipakov=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/17=
46?usp=3Demail">View Change</a></p><p>The following approvals got outdated =
and were removed:
Code-Review+2 by Steffan Karger</p><pre class=3D"blocks" =
style=3D"font-family: monospace,monospace; white-space: pre-wrap;">probe: A=
dd probe-result ranking for server selection<br><br>Add probe_rank_results(=
), which orders probe results best-first, following<br>the selection algori=
thm in the &quot;probe request and probe reply&quot; section of<br>the Open=
VPN wire protocol spec: responders before non-responders,<br>responders gro=
uped by priority (lowest value first), and within a priority<br>group the c=
andidates -- those whose RTT is within the margin of the<br>fastest -- ahea=
d of the rest, in weighted-random order so load is<br>distributed by weight=
, weight-0 candidates last=2E Non-candidates follow by<br>RTT=2E<br><br>The=
 margin is the client&#39;s own setting when it configured one, else the<br=
>max_latency_diff the fastest target advertised; when several tie for the<b=
r>fastest, the smallest of their values applies, so the result does not<br>=
depend on the configured order=2E<br><br>The candidates are a prefix of the=
 RTT-sorted run, so the split needs a<br>count rather than a partition, and=
 the ranking allocates nothing=2E<br><br>The RNG is a parameter rather than=
 a direct get_random() call, so this<br>module stays free of the crypto lay=
er and the weighted ordering is<br>deterministically testable=2E<br><br>Exe=
rcised by unit tests; the client probe path calls it in a follow-up=2E<br><=
br>Change-Id: I55da68cc341bcfc707fd34ca2f84ff9b6a55501f<br>Signed-off-by: L=
ev Stipakov &lt;lev@openvpn=2Enet&gt;<br>Acked-by: Steffan Karger &lt;steff=
an@karger=2Eme&gt;<br>Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/=
+/1746<br>Message-Id: &lt;20261211152719=2E20642-1-gert@greenie=2Emuc=2Ede&=
gt;<br>URL: https://lore=2Ekernel=2Eorg/openvpn-devel/20261211152719=2E2064=
2-1-gert@greenie=2Emuc=2Ede<br>Signed-off-by: Gert Doering &lt;gert@greenie=
=2Emuc=2Ede&gt;<br>---<br>M src/openvpn/probe=2Ec<br>M src/openvpn/probe=2E=
h<br>M tests/unit_tests/openvpn/test_pkt=2Ec<br>M tests/unit_tests/openvpn/=
test_probe=2Ec<br>M tests/unit_tests/openvpn/test_probe=2Eh<br>5 files chan=
ged, 509 insertions(+), 1 deletion(-)<br><br></pre><pre class=3D"blocks" st=
yle=3D"font-family: monospace,monospace; white-space: pre-wrap;">git pull s=
sh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/46/1746/32</pre><pre=
 style=3D"font-family: monospace,monospace; white-space: pre-wrap;"><span>d=
iff --git a/src/openvpn/probe=2Ec b/src/openvpn/probe=2Ec</span><br><span>i=
ndex 27de23a=2E=2E3d718b0 100644</span><br><span>--- a/src/openvpn/probe=2E=
c</span><br><span>+++ b/src/openvpn/probe=2Ec</span><br><span>@@ -28,6 +28,=
7 @@</span><br><span> </span><br><span> #include &quot;probe=2Eh&quot;</spa=
n><br><span> #include &quot;control_msg=2Eh&quot;</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+#include &quot;integer=2Eh&quot;</span><br><s=
pan> </span><br><span> bool</span><br><span> probe_request_write(struct buf=
fer *buf, const struct probe_request *r)</span><br><span>@@ -128,3 +129,146=
 @@</span><br><span>     }</span><br><span>     return probe_timestamp_in_w=
indow(req-&gt;timestamp, now, window_secs) ? PROBE_OK : PROBE_STALE;</span>=
<br><span> }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+/* Base ordering: responde=
rs before non-responders, then by priority (lower</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+ * first), then by RTT (lower first), then by=
 original index for determinism=2E</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+ * This groups responders into priority runs pre-sorted by R=
TT, which the</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * can=
didate-band step below relies on (run[0] is the fastest in its group)=2E */=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static int</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+probe_result_compare(const v=
oid *a, const void *b)</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    const struc=
t probe_result *ra =3D a;</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    const struct probe_result *rb =3D b;</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    if (ra-&gt;responded &amp;&amp; rb-&gt;responded)</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+        /* both answered: lowest priority first=
, then lowest RTT */</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+        if (ra-&gt;reply=2Epriority !=3D rb-&gt;reply=2Epriority)</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+            return ra-&gt;reply=2Eprio=
rity &lt; rb-&gt;reply=2Epriority ? -1 : 1;</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+        }</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+        if (ra-&gt;rtt_ms !=3D rb-&gt;rtt_ms)</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+            return ra-&gt;rtt_ms &lt; rb-&gt;=
rtt_ms ? -1 : 1;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
     }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    else if (ra-&gt;respond=
ed)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+        return -1; /* only a a=
nswered: it ranks first */</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    els=
e if (rb-&gt;responded)</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        re=
turn 1; /* only b answered */</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* neither answered=
, or all keys equal: keep the configured order */</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    return ra-&gt;index - rb-&gt;index;</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+/* The candidate-band margin (ms) of an RTT-sorted priority =
run[0=2E=2Em): the</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
* client&#39;s own setting when it has one, else the max_latency_diff of th=
e</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * fastest target=
=2E When several tie for the fastest, the smallest of their</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+ * values applies, so the band does=
 not depend on the configured order=2E */</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+static unsigned int</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+probe_effective_margin(const struct probe_result *run=
, int m, int client_margin)</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (cl=
ient_margin &gt;=3D 0)</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        ret=
urn (unsigned int)client_margin;</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   unsigned int margin =3D run[0]=2Ereply=2Emax_latency_diff;</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    for (int k =3D 1; k &lt; m &a=
mp;&amp; run[k]=2Ertt_ms =3D=3D run[0]=2Ertt_ms; k++)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+        margin =3D min_uint(margin, run[k]=2Ereply=2Ema=
x_latency_diff);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    return margin=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+/* Reorder cand[0=2E=2Enc) into weighted-random order b=
y reply=2Eweight, as in the</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+ * &quot;probe request and probe reply&quot; section of the OpenVPN=
 wire protocol spec:</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+ * each position is filled by a remaining entry chosen with probability</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+ * proportional to its=
 weight, and the weight-0 entries come last in their</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+ * current (RTT-sorted) order=2E */</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+static void</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+probe_weighted_order(struct probe=
_result *cand, int nc, int64_t (*rng)(void))</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    for (int pos =3D 0; pos &lt; nc; pos++)</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+        int64_t sum =3D 0;</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+        for (int k =3D pos; k &lt; nc; k++)</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+            sum +=3D cand[k]=2Ereply=
=2Eweight;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        }=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        int chosen =
=3D pos;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        if =
(sum &gt; 0)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
 {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            int64=
_t r =3D rng() % sum;</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+            int64_t acc =3D 0;</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+            for (int k =3D pos; k &lt; nc; k++)</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+            {</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+                acc +=3D cand[k]=2Ereply=
=2Eweight;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+         =
       if (acc &gt; r)</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+                {</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+                    chosen =3D k;</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+                    break;</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+                }</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+            }</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+        }</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+        /* Move the chosen entry to pos, keeping the rest in RTT order =
(the</span><br><span style=3D"color: hsl(120, 100%, 40%);">+         * sele=
cted entry is removed from the list, not swapped)=2E */</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+        struct probe_result sel =3D can=
d[chosen];</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        f=
or (int k =3D chosen; k &gt; pos; k--)</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+        {</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+            cand[k] =3D cand[k - 1];</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+        cand[pos] =3D sel;</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+/* Reorder one priority run =
(run[0=2E=2Em), already RTT-sorted) in place: the</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+ * candidates compete on weight, the rest kee=
p their RTT order behind them=2E */</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+static void</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+probe_order_priority_run(struct probe_result *run, int m, int clien=
t_margin, int64_t (*rng)(void))</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if=
 (m &lt;=3D 1)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        return;</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    /* run is RTT-sorted, so the candidates are exactly =
its prefix; the band is</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+     * inclusive, so the fastest is always one=2E */</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    const unsigned int margin =3D prob=
e_effective_margin(run, m, client_margin);</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    int nc =3D 0;</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    while (nc &lt; m &amp;&amp; run[nc]=2Ertt_ms - run=
[0]=2Ertt_ms &lt;=3D margin)</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
   nc++;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    probe_weighted_order(run, nc, rng);</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
probe_rank_results(struct probe_result *results, int n, int client_margin, =
int64_t (*rng)(void))</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (n &lt;=
=3D 1)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+        return;</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    /* Base order: responders first, grouped by priority, RTT-so=
rted within=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  qsort(results, (size_t)n, sizeof(*results), probe_result_compare);</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    /* Reorder each priority run of responder=
s by candidate-band + weight=2E */</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    int i =3D 0;</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    while (i &lt; n &amp;&amp; results[i]=2Eresponded)</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        int j =3D i;</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+        while (j &lt; n &amp;&amp; resul=
ts[j]=2Eresponded</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
             &amp;&amp; results[j]=2Ereply=2Epriority =3D=3D results[i]=2Er=
eply=2Epriority)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
     {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            j=
++;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+        probe_order_priori=
ty_run(results + i, j - i, client_margin, rng);</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+        i =3D j;</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+}</span><br><span>diff --git a/src/openvpn/probe=2Eh b/src/openv=
pn/probe=2Eh</span><br><span>index 901ebd9=2E=2Eeb747b44 100644</span><br><=
span>--- a/src/openvpn/probe=2Eh</span><br><span>+++ b/src/openvpn/probe=2E=
h</span><br><span>@@ -216,4 +216,43 @@</span><br><span> enum probe_verdict =
probe_request_check(struct buffer *payload, uint64_t now, uint64_t window_s=
ecs,</span><br><span>                                        struct probe_r=
equest *req);</span><br><span> </span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+/**</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * O=
utcome of probing one target, used to order targets best-first=2E</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+ * @c rtt_ms and @c reply are=
 only meaningful when @c responded is true=2E</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+ */</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+struct probe_result</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    int =
index;                /**&lt; caller&#39;s identifier for the target; must =
be</span><br><span style=3D"color: hsl(120, 100%, 40%);">+                 =
              *   unique, it breaks ties deterministically */</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    bool responded;           /**=
&lt; the target answered the probe */</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    unsigned int rtt_ms;      /**&lt; probe round-trip ti=
me in ms */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    stru=
ct probe_reply reply; /**&lt; the values the server advertised */</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+};</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+/**</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * Ord=
er results best-first, in place, per the server-probe selection policy:</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+ *   - targets that res=
ponded rank before those that did not (non-responders</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+ *     keep their original relative order=
, last);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *   - resp=
onders are grouped by priority, lowest priority value first;</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+ *   - within a priority group, th=
e &quot;candidates&quot; are the responders whose RTT is</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+ *     no more than the margin larger =
than the fastest one&#39;s, so the fastest is</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+ *     always one=2E The margin is the client&#39=
;s own setting, else the</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+ *     max_latency_diff of the fastest target (the smallest one when s=
everal</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *     tie)=
=2E Candidates are ordered ahead of non-candidates;</span><br><span style=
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
<div style=3D"display:none"> Gerrit-PatchSet: 32 </div>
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

</body></html>
--T810evjpVDU=--


--===============0703254363655761632==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============0703254363655761632==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============0703254363655761632==--

