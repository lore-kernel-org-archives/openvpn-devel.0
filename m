Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EA20606A322
	for <openvpn-devel@archiver.kernel.org>; Fri,  4 Dec 2026 14:34:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=bRx5uuwQ;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=EE6cgkOa;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=HMRZPxXI;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=JhkKO+sg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=RwIGbXBnS3EwaOhlTTMjIpzNvOu9vK3CfhpBioYFcno=; b=bRx5uuwQTXG10bDOrYMZZ6ui43
	Ngbb1LXUeVMaXS8+2wwP/Rf7SD/h3zFbylMI2DC2Ip7k+azB+d0i2g+GViGx4Wt/cfVMaCd0suVpW
	8cv+nsgvMduLX4uxlFmfAVsHlVXlOqnGnAqodNIIwgd7kdDbkbli1DRodZae6RiI2uWA=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xZUNA-000000008KB-1CRH;
	Fri, 04 Dec 2026 14:34:52 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xZUN9-000000008K4-0En8
 for openvpn-devel@lists.sourceforge.net;
 Fri, 04 Dec 2026 14:34:51 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=nKcHB5MzHtEvA9140rlqqGm41dD9DMYSStTgJ1b7SKc=; b=EE6cgkOazIbsz8JWENSav3wZ9m
 pMwbSvK1Jk45n00bjZO1LAfPLdR9swtQp/4jgloNqWRAO1+9Aij9xayKMR19XXvMPJ+UnCfFhvTya
 cU5p51keSsTt9sOgl52Q9NZ1Vfzc4mpoqC7rh1tt/jfO7bb3HuP0EWvrc4kpjlARAY+c=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=nKcHB5MzHtEvA9140rlqqGm41dD9DMYSStTgJ1b7SKc=; b=HMRZPxXIsuXfxIgPhAKoRnQ0rz
 CFddyhWnec7esUpneNMEQnc52ftg8w71A4ohoNMp+fBenDqkoOunYYIzhaDKsZXDBOoUFpmlZIz5E
 cEhIzsR95KuWdKcHOY/+yPQDadXJYnguRPFn+3vGqOc77ODmK6VM8LtOA/DaOk/46Ngo=;
Received: from mail-wm1-f54.google.com ([209.85.128.54])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xZUN5-000000003kD-2o5H for openvpn-devel@lists.sourceforge.net;
 Fri, 04 Dec 2026 14:34:50 +0000
Received: by mail-wm1-f54.google.com with SMTP id
 5b1f17b1804b1-4bba60271d7so8814895e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 04 Dec 2026 06:34:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796394881; x=1796999681; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=nKcHB5MzHtEvA9140rlqqGm41dD9DMYSStTgJ1b7SKc=;
 b=JhkKO+sgn4Fg3ZIs7JH8twQNHB3kyYN/34K7V66pEHGyfLiv00OtoCRKjX+3WIt2vm
 jDLPIaUyqqrJmZjnYOxfR8Ed4lSon6DGYz8bcfo/OIEJP0uGY6/lX/PFqB2rhlFxTrFj
 +0mkybQQGeuv5prRctYKy7NdYFRTxIHG9fKFHdW1ZM8GwSjDVfQj2XEEmm+9shSv99de
 din6qm1D3efnpXcTR0y6xAYlSozNE+EjfZrNjdMFR7FZijBLyqF7FJ1m5YCTg6Y3MwKC
 SoOkzeD2HZ4i96O0RJgA/Stb5k2SY80G1e3KwizgRqAp+psY28ONyMnCOnQA3Bh5ZeYF
 PmFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796394881; x=1796999681;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=nKcHB5MzHtEvA9140rlqqGm41dD9DMYSStTgJ1b7SKc=;
 b=Xtnl5YgMvfuO+jAlSd1tRIsqIBFRgYJKeHhin51+BOGIUxNSDtK3CT9nIYBhW0+HSo
 QYw3+33UWqW/eaCsGvIKHrwXgBLZ1D+jbzJPPssfAzOxdsnHuwRTdjy+titgzdVfrZ/S
 KcA6rs75KNwHe+Q/5rWduEIFFX9ApxRHUW1GX2j4Mz6AfoIsewX+e1dPk4CGrNJfA+XO
 c9MJS0iQsSjl8HBeHZKLsIoXGhvoxz59GmGpj9yRTdYMuCJCAXx79lVSWlbd/AODTnX+
 rvGI1MXPFtvczqCkyuUlcucFwY5XHS02iLQ6mR4YvcHeR3Tq47P7LS9GIafRHKf2Q6cI
 Fauw==
X-Gm-Message-State: APuU4Z/oO02p5Smud78A6gp+5fo9fpvVeL0sdlCUJpgy+ZXY/nwXpkmW
 pxmmgG/eB/xfzbLipHh3eZVX/J1pqxWeGngfLns7GBCt8xoFEvAaps1I+ZegHny2ttKxM7Vb2D+
 RnF7c2/DIb4JkwtwXKrZ4yScS+wUsDJf2QTebyuFB1XjJ6wXKdxXFklhOYbo5LxVqF918
X-Gm-Gg: AZFdTZeLA8lBoEw8adieQoqHO+4w9gY6mgDYRccUu4FVNNwVIM1X1EciO/G4267yECq
 vGcDzgQpkU0VYwRATW1d0U5HinwCm69Qq4DxIrbdAp9DWPoFZ3tEMDgLoVqywHeUazr40K4w1Ar
 Jq1YhnB5IJLGT6TbGA0H8iqq+KZAeoPcPAT6YFJ+82p07CtxuDHz8K3V1Ox+QKefiA/yrCfU/z6
 rtwBA0uu5qH9kgw39Cv5jEoWEbgvtHr/l8khnrOCf2J+1jKn3hnEoTVGONqQ3x3pVs18h9UVWwl
 7b0MWRdtuxsN77H2v25qx0MBlCk1b/ngVrbA5XzMzAcCRmDCuP/6f0m5OW60WmopzTSUYwt1mOt
 pUATMFoYv8GaHtcFeFlh5UENTqgpm3rkLmGZHQSLqZYsnW/0uuWWKpHm4kj4p1lnRWH4L4Ptyol
 +fVDrka3NIZzu0BIOdxFz3cnVDLkM6hRrlEMjEceSxbvvaDwIm8JzpdFZP400cZumv0kR3pA4Rx
 mpeBqku7JzWg6eE8wpGqdOpCv20/vAQUhYcEVe0cC09Co+Rx+dsYraWwLt4mnHEXc+C1p+p4sti
 mjXq5IHd9Py77lI8ikUE1KpMrn7qNiLcy0fxQZR3NvjvObykCZvkmWxWFo/Sl87W1wqaDRH2YKA
 8TwyhGWxeWDT4HSeQdrNyBmrv/1gLCcy/qNwOKLzag59TqxraU7uZqUT6d2DnWdZ930z3ZmbzBj
 umcZtcifqsCdXpUg==
X-Received: by 2002:a05:600c:4514:b0:4bb:7571:5743 with SMTP id
 5b1f17b1804b1-4bbeb8bf3a0mr45142885e9.27.1796394880735; 
 Fri, 04 Dec 2026 06:34:40 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe06edeb7sm257809775e9.11.2026.12.04.06.34.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 06:34:40 -0800 (PST)
X-Google-Original-From: "Lev Stipakov (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 4 Dec 2026 14:34:36 +0000
To: Ralf Lici <ralf@mandelbit.com>,
 =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>,
 Steffan Karger <steffan@karger.me>,
 Arne Schwabe <arne-openvpn@rfc2549.org>,
 Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 30
X-Gerrit-Change-Id: Iafa9efc1c156974ad9f5752e9de810a8c2f68c30
X-Gerrit-Change-Number: 1742
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/1742?usp=email>
X-Gerrit-Commit: 6680668eed8bfc4689a042fa34a6ab76d7ce27d9
In-Reply-To: <gerrit.1782719911000.Iafa9efc1c156974ad9f5752e9de810a8c2f68c30@gerrit.openvpn.net>
References: <gerrit.1782719911000.Iafa9efc1c156974ad9f5752e9de810a8c2f68c30@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzgyNzE5OTExMDAwLklhZmE5ZWZjMWMxNTY5NzRhZDlmNTc1MmU5ZGU4MTBhOGMyZjY4YzMwQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <d5eb6113216f85c645fc4831cee84f6bd6d32377-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xZUN5-000000003kD-2o5H
Subject: [Openvpn-devel] [L] Change in openvpn[master]: probe: Add probe
 request lookup and the probe-reply decision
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
Reply-To: lstipakov@gmail.com, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net, ralf@mandelbit.com, frank@lichtenheld.com,
 steffan@karger.me
Cc: "Lev Stipakov \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============7598390252685467203=="
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7598390252685467203==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="11A67ydx/NQ="; charset=UTF-8

--11A67ydx/NQ=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Frank Lichtenheld, Lev Stipakov, Ralf=
 Lici, R=C4=83zvan Cojocaru, Steffan Karger=2E

Hello Arne Schwabe, Frank L=
ichtenheld, Ralf Lici, R=C4=83zvan Cojocaru, Steffan Karger, 

I'd like you=
 to reexamine a change=2E Please visit

    https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/1742?usp=3Demail

to look at the new patch set (#30)=2E

The fo=
llowing approvals got outdated and were removed:
Code-Review-1 by Steffan K=
arger


Change subject: probe: Add probe request lookup and the probe-reply=
 decision
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

p=
robe: Add probe request lookup and the probe-reply decision

Add the messag=
e-level helpers a server needs before it can answer a
probe: probe_request_=
find() picks the probe request TLV out of the
payload of a received P_CONTR=
OL_V2 message, probe_timestamp_in_window()
checks its timestamp against the=
 window the wire protocol describes,
and probe_request_check() combines the=
 two and classifies the message
as invalid, stale or OK=2E

The request its=
elf is handed back, because the reply has to echo its
request_id, which is =
how a client tells which of its probes a reply
answers=2E

A stale request,=
 one whose timestamp is outside the window, is reported
apart from an inval=
id one rather than dropped here=2E The timestamp is
what bounds how long a =
captured request can be replayed against the
server, but a client with an u=
nsynchronised clock sends something that
looks just like a replay, so what =
to do about it is the caller's
decision: a follow-up answers a few of them =
per period=2E The width of
the window is the caller's too=2E

These are pur=
e functions, covered by unit tests=2E The server packet path
uses them in a=
 follow-up, which also builds and sends the reply=2E

Change-Id: Iafa9efc1c=
156974ad9f5752e9de810a8c2f68c30
Signed-off-by: Lev Stipakov <lev@openvpn=2E=
net>
---
M src/openvpn/control_msg=2Eh
M src/openvpn/probe=2Ec
M src/openvp=
n/probe=2Eh
M tests/unit_tests/openvpn/test_pkt=2Ec
M tests/unit_tests/open=
vpn/test_probe=2Ec
M tests/unit_tests/openvpn/test_probe=2Eh
6 files change=
d, 293 insertions(+), 1 deletion(-)


  git pull ssh://gerrit=2Eopenvpn=2En=
et:29418/openvpn refs/changes/42/1742/30

diff --git a/src/openvpn/control_=
msg=2Eh b/src/openvpn/control_msg=2Eh
index 8ad5530=2E=2Ebf3525f 100644
---=
 a/src/openvpn/control_msg=2Eh
+++ b/src/openvpn/control_msg=2Eh
@@ -117,6 =
+117,10 @@
  * whole sequence is walked even once the wanted TLV has been f=
ound=2E A message
  * carrying several mandatory TLVs walks them with ctrl_=
msg_tlv_next() instead=2E
  *
+ * The optional flag is consulted only for t=
he types the caller did not ask
+ * for: it says whether a TLV may be ignor=
ed when its type is not understood,
+ * so it carries nothing for wanted_ty=
pe, which is matched on the type alone=2E
+ *
  * On success value covers e=
xactly the found TLV's value bytes; as in
  * ctrl_msg_tlv_next(), a header=
 claiming more bytes than payload holds is
  * rejected rather than reporte=
d as found=2E payload is consumed as it is read=2E
diff --git a/src/openvpn=
/probe=2Ec b/src/openvpn/probe=2Ec
index 2497b07=2E=2Eb59c654 100644
--- a/=
src/openvpn/probe=2Ec
+++ b/src/openvpn/probe=2Ec
@@ -92,3 +92,31 @@
     }=

     return true;
 }
+
+bool
+probe_request_find(struct buffer *payload, s=
truct probe_request *req)
+{
+    struct buffer value;
+    return ctrl_msg=
_find_tlv(payload, TLV_TYPE_PROBE_REQUEST, &value)
+           && probe_req=
uest_read(&value, req);
+}
+
+bool
+probe_timestamp_in_window(uint64_t prob=
e_ts, uint64_t now, uint64_t window_secs)
+{
+    /* both clocks are unsign=
ed and either may be ahead, so subtract the
+     * smaller from the larger=
 rather than letting the difference wrap */
+    uint64_t diff =3D (now > p=
robe_ts) ? (now - probe_ts) : (probe_ts - now);
+    return diff <=3D windo=
w_secs;
+}
+
+enum probe_verdict
+probe_request_check(struct buffer *payloa=
d, uint64_t now, uint64_t window_secs,
+                    struct probe_re=
quest *req)
+{
+    if (!probe_request_find(payload, req))
+    {
+        =
return PROBE_INVALID;
+    }
+    return probe_timestamp_in_window(req->tim=
estamp, now, window_secs) ? PROBE_OK : PROBE_STALE;
+}
diff --git a/src/ope=
nvpn/probe=2Eh b/src/openvpn/probe=2Eh
index 6001774=2E=2Ef836416 100644
--=
- a/src/openvpn/probe=2Eh
+++ b/src/openvpn/probe=2Eh
@@ -138,4 +138,61 @@
=
  */
 bool probe_reply_read(struct buffer *buf, struct probe_reply *r);
 
+=
/**
+ * Find the probe request TLV in the payload of a received P_CONTROL_V=
2
+ * message and parse it=2E
+ *
+ * A TLV of another type is skipped if i=
t is marked optional and rejects the
+ * whole message if it is not, as ctr=
l_msg_find_tlv() defines=2E payload is
+ * consumed as it is read=2E
+ *
+ =
* @param payload  the message payload, positioned at the first TLV
+ * @par=
am req      filled with the probe request on success
+ * @return true if th=
e payload holds exactly one well-formed probe request
+ */
+bool probe_requ=
est_find(struct buffer *payload, struct probe_request *req);
+
+/**
+ * Is =
the timestamp of a probe request close enough to our own clock?
+ *
+ * Thi=
s is how a server bounds the age of the requests it answers, and with it
+ =
* for how long a captured request can be replayed against it=2E The window =
is
+ * the caller's to choose: it has to be wide enough for a client that h=
as no
+ * proper clock synchronisation, so it cannot be tight=2E
+ *
+ * @p=
aram probe_ts     the timestamp from the probe request, UNIX seconds
+ * @p=
aram now          the current time, UNIX seconds
+ * @param window_secs  th=
e largest difference allowed, in either direction
+ * @return true if probe=
_ts and now are no more than window_secs apart
+ */
+bool probe_timestamp_i=
n_window(uint64_t probe_ts, uint64_t now, uint64_t window_secs);
+
+/** wha=
t probe_request_check() made of a received message */
+enum probe_verdict
+=
{
+    PROBE_INVALID, /**< it holds no probe request, so there is nothing t=
o answer */
+    PROBE_STALE,   /**< a probe request, but its timestamp is =
outside the window */
+    PROBE_OK,      /**< a probe request whose timest=
amp is inside the window */
+};
+
+/**
+ * Classify the payload of a receiv=
ed P_CONTROL_V2 message: probe_request_find()
+ * followed by probe_timesta=
mp_in_window()=2E
+ *
+ * A stale request is reported apart from an invalid=
 one rather than folded
+ * into it, because the two deserve different trea=
tment=2E A replayed request and
+ * one from a client with an unsynchronise=
d clock are indistinguishable here, so
+ * a server that dropped every stal=
e request would lock that client out=2E What to
+ * do instead is left to t=
he caller, which also builds the reply=2E
+ *
+ * @param payload      the m=
essage payload, consumed as it is read
+ * @param now          the current =
time, UNIX seconds
+ * @param window_secs  the largest difference allowed, =
in either direction
+ * @param req          filled with the probe request u=
nless the verdict is
+ *                     PROBE_INVALID, so that a reply=
 can echo its request_id
+ * @return what the payload turned out to be
+ */=

+enum probe_verdict probe_request_check(struct buffer *payload, uint64_t n=
ow, uint64_t window_secs,
+                                       struct pr=
obe_request *req);
+
 #endif /* ifndef PROBE_H */
diff --git a/tests/unit_t=
ests/openvpn/test_pkt=2Ec b/tests/unit_tests/openvpn/test_pkt=2Ec
index 560=
9c67=2E=2E8aa3e1f 100644
--- a/tests/unit_tests/openvpn/test_pkt=2Ec
+++ b/=
tests/unit_tests/openvpn/test_pkt=2Ec
@@ -856,7 +856,16 @@
         cmocka_=
unit_test(test_find_tlv_skips_optional_after_wanted),
         cmocka_unit_=
test(test_find_tlv_rejects_unknown_mandatory),
         cmocka_unit_test(te=
st_find_tlv_rejects_duplicate),
-        cmocka_unit_test(test_find_tlv_emp=
ty_payload)
+        cmocka_unit_test(test_find_tlv_empty_payload),
+      =
  cmocka_unit_test(test_probe_request_find),
+        cmocka_unit_test(test=
_probe_request_find_skips_unknown),
+        cmocka_unit_test(test_probe_re=
quest_find_rejects_unknown_mandatory),
+        cmocka_unit_test(test_probe=
_request_find_missing),
+        cmocka_unit_test(test_probe_request_find_r=
eply_tlv),
+        cmocka_unit_test(test_probe_timestamp_in_window),
+    =
    cmocka_unit_test(test_probe_request_check_valid),
+        cmocka_unit_=
test(test_probe_request_check_stale),
+        cmocka_unit_test(test_probe_=
request_check_no_request)
     };
 
     return cmocka_run_group_tests_name=
("pkt tests", tests, NULL, NULL);
diff --git a/tests/unit_tests/openvpn/tes=
t_probe=2Ec b/tests/unit_tests/openvpn/test_probe=2Ec
index 967252c=2E=2E1c=
6d2c1 100644
--- a/tests/unit_tests/openvpn/test_probe=2Ec
+++ b/tests/unit=
_tests/openvpn/test_probe=2Ec
@@ -423,3 +423,179 @@
 
     gc_free(&gc);
 }=

+
+/* A payload of nothing but a probe request is found, fields and all=2E=
 */
+void
+test_probe_request_find(void **state)
+{
+    struct gc_arena gc=
 =3D gc_new();
+    struct buffer buf =3D alloc_buf_gc(128, &gc);
+
+    co=
nst struct probe_request in =3D {
+        =2Erequest_id =3D 0xdeadbeefcafe=
f00dULL,
+        =2Etimestamp =3D 0x1122334455667788ULL,
+        =2Eflags=
 =3D PROBE_REQUEST_FLAG_PROBE_ONLY,
+    };
+    assert_true(probe_request_=
write(&buf, &in));
+
+    struct probe_request out =3D { 0 };
+    assert_t=
rue(probe_request_find(&buf, &out));
+    assert_true(out=2Erequest_id =3D=
=3D in=2Erequest_id);
+    assert_true(out=2Etimestamp =3D=3D in=2Etimestam=
p);
+    assert_int_equal(out=2Eflags, in=2Eflags);
+
+    gc_free(&gc);
+}=

+
+/* A TLV of another type that is marked optional is skipped, so the req=
uest is
+ * still found behind one=2E */
+void
+test_probe_request_find_ski=
ps_unknown(void **state)
+{
+    struct gc_arena gc =3D gc_new();
+    stru=
ct buffer buf =3D alloc_buf_gc(128, &gc);
+
+    assert_true(ctrl_msg_tlv_w=
rite_header(&buf, 0x7ff, true, 4));
+    assert_true(buf_write_u32(&buf, 0x=
cafef00d));
+    const struct probe_request in =3D { =2Etimestamp =3D 42 };=

+    assert_true(probe_request_write(&buf, &in));
+
+    struct probe_requ=
est out =3D { 0 };
+    assert_true(probe_request_find(&buf, &out));
+    a=
ssert_true(out=2Etimestamp =3D=3D 42);
+
+    gc_free(&gc);
+}
+
+/* A TLV =
we do not know that is not marked optional carries something its
+ * sender=
 requires us to act on, so the message is rejected whether that TLV
+ * com=
es before or after the request=2E */
+void
+test_probe_request_find_rejects=
_unknown_mandatory(void **state)
+{
+    struct gc_arena gc =3D gc_new();
+=
    const struct probe_request in =3D { =2Etimestamp =3D 42 };
+
+    struc=
t buffer before =3D alloc_buf_gc(128, &gc);
+    assert_true(ctrl_msg_tlv_w=
rite_header(&before, 0x7ff, false, 4));
+    assert_true(buf_write_u32(&bef=
ore, 0xcafef00d));
+    assert_true(probe_request_write(&before, &in));
+
+=
    struct buffer after =3D alloc_buf_gc(128, &gc);
+    assert_true(probe_=
request_write(&after, &in));
+    assert_true(ctrl_msg_tlv_write_header(&af=
ter, 0x7ff, false, 4));
+    assert_true(buf_write_u32(&after, 0xcafef00d))=
;
+
+    struct probe_request out =3D { 0 };
+    assert_false(probe_reques=
t_find(&before, &out));
+    assert_false(probe_request_find(&after, &out))=
;
+
+    gc_free(&gc);
+}
+
+/* A payload that holds no probe request at al=
l=2E */
+void
+test_probe_request_find_missing(void **state)
+{
+    struct=
 gc_arena gc =3D gc_new();
+    struct buffer buf =3D alloc_buf_gc(128, &gc=
);
+
+    assert_true(ctrl_msg_tlv_write_header(&buf, 0x7ff, true, 4));
+  =
  assert_true(buf_write_u32(&buf, 0));
+
+    struct probe_request out =3D =
{ 0 };
+    assert_false(probe_request_find(&buf, &out));
+
+    gc_free(&g=
c);
+}
+
+/* A probe reply is not a probe request: a server handed one must=
 not answer
+ * it=2E The reply TLV is mandatory, so it rejects the message=
 rather than
+ * being skipped=2E */
+void
+test_probe_request_find_reply_t=
lv(void **state)
+{
+    struct gc_arena gc =3D gc_new();
+    struct buffe=
r buf =3D alloc_buf_gc(128, &gc);
+
+    const struct probe_reply in =3D { =
=2Erequest_id =3D 42 };
+    assert_true(probe_reply_write(&buf, &in));
+
+=
    struct probe_request out =3D { 0 };
+    assert_false(probe_request_fin=
d(&buf, &out));
+
+    gc_free(&gc);
+}
+
+/* The window is inclusive and s=
ymmetric: a client clock that is behind is
+ * treated like one that is ahe=
ad=2E */
+void
+test_probe_timestamp_in_window(void **state)
+{
+    const =
uint64_t now =3D 1000000;
+    const uint64_t window =3D 30;
+
+    assert_=
true(probe_timestamp_in_window(now, now, window));
+    assert_true(probe_t=
imestamp_in_window(now - window, now, window));
+    assert_true(probe_time=
stamp_in_window(now + window, now, window));
+    assert_false(probe_timest=
amp_in_window(now - window - 1, now, window));
+    assert_false(probe_time=
stamp_in_window(now + window + 1, now, window));
+
+    /* a timestamp of 0=
, and one near the end of the range, must not wrap into
+     * the window =
*/
+    assert_false(probe_timestamp_in_window(0, now, window));
+    asser=
t_false(probe_timestamp_in_window(UINT64_MAX, now, window));
+}
+
+/* A wel=
l-formed request with a timestamp inside the window=2E */
+void
+test_probe=
_request_check_valid(void **state)
+{
+    struct gc_arena gc =3D gc_new();=

+    struct buffer buf =3D alloc_buf_gc(128, &gc);
+
+    const uint64_t n=
ow =3D 1000000;
+    const struct probe_request in =3D { =2Erequest_id =3D =
1, =2Etimestamp =3D now };
+    assert_true(probe_request_write(&buf, &in))=
;
+
+    struct probe_request req =3D { 0 };
+    assert_int_equal(probe_re=
quest_check(&buf, now, 30, &req), PROBE_OK);
+    assert_true(req=2Erequest=
_id =3D=3D 1);
+
+    gc_free(&gc);
+}
+
+/* One whose timestamp is outside=
 it is stale rather than invalid, and is
+ * still handed back so that the =
caller can answer it if it decides to=2E */
+void
+test_probe_request_check=
_stale(void **state)
+{
+    struct gc_arena gc =3D gc_new();
+    struct b=
uffer buf =3D alloc_buf_gc(128, &gc);
+
+    const uint64_t now =3D 1000000=
;
+    const struct probe_request in =3D { =2Erequest_id =3D 7, =2Etimestam=
p =3D now - 1000 };
+    assert_true(probe_request_write(&buf, &in));
+
+  =
  struct probe_request req =3D { 0 };
+    assert_int_equal(probe_request_c=
heck(&buf, now, 30, &req), PROBE_STALE);
+    assert_true(req=2Erequest_id =
=3D=3D 7);
+
+    gc_free(&gc);
+}
+
+/* A payload with no request in it ha=
s nothing to answer=2E */
+void
+test_probe_request_check_no_request(void *=
*state)
+{
+    struct gc_arena gc =3D gc_new();
+    struct buffer buf =3D=
 alloc_buf_gc(128, &gc);
+
+    assert_true(ctrl_msg_tlv_write_header(&buf,=
 0x7ff, true, 4));
+    assert_true(buf_write_u32(&buf, 0));
+
+    struct =
probe_request req;
+    assert_int_equal(probe_request_check(&buf, 1000000,=
 30, &req), PROBE_INVALID);
+
+    gc_free(&gc);
+}
diff --git a/tests/unit=
_tests/openvpn/test_probe=2Eh b/tests/unit_tests/openvpn/test_probe=2Eh
ind=
ex 9c4137d=2E=2E941bf99 100644
--- a/tests/unit_tests/openvpn/test_probe=2E=
h
+++ b/tests/unit_tests/openvpn/test_probe=2Eh
@@ -51,4 +51,22 @@
 
 void =
test_find_tlv_empty_payload(void **state);
 
+void test_probe_request_find(=
void **state);
+
+void test_probe_request_find_skips_unknown(void **state);=

+
+void test_probe_request_find_rejects_unknown_mandatory(void **state);
+=

+void test_probe_request_find_missing(void **state);
+
+void test_probe_re=
quest_find_reply_tlv(void **state);
+
+void test_probe_timestamp_in_window(=
void **state);
+
+void test_probe_request_check_valid(void **state);
+
+voi=
d test_probe_request_check_stale(void **state);
+
+void test_probe_request_=
check_no_request(void **state);
+
 #endif

-- 
To view, visit https://gerri=
t=2Eopenvpn=2Enet/c/openvpn/+/1742?usp=3Demail
To unsubscribe, or for help =
writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3De=
mail

Gerrit-MessageType: newpatchset
Gerrit-Project: openvpn
Gerrit-Branch=
: master
Gerrit-Change-Id: Iafa9efc1c156974ad9f5752e9de810a8c2f68c30
Gerrit=
-Change-Number: 1742
Gerrit-PatchSet: 30
Gerrit-Owner: Lev Stipakov <lstipa=
kov@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>=

Gerrit-Reviewer: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Review=
er: Ralf Lici <ralf@mandelbit=2Ecom>
Gerrit-Reviewer: R=C4=83zvan Cojocaru =
<razvanc@mailbox=2Eorg>
Gerrit-Reviewer: Steffan Karger <steffan@karger=2Em=
e>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerri=
t-Attention: Ralf Lici <ralf@mandelbit=2Ecom>
Gerrit-Attention: Lev Stipako=
v <lstipakov@gmail=2Ecom>
Gerrit-Attention: R=C4=83zvan Cojocaru <razvanc@m=
ailbox=2Eorg>
Gerrit-Attention: Steffan Karger <steffan@karger=2Eme>
Gerrit=
-Attention: Frank Lichtenheld <frank@lichtenheld=2Ecom>

--11A67ydx/NQ=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Frank Lichtenheld, Lev Stipakov, Ralf Lici, R=C4=83zv=
an Cojocaru, Steffan Karger=2E </p>
<p>Lev Stipakov <strong>uploaded patch =
set #30</strong> to this change=2E</p><p><a href=3D"https://gerrit=2Eopenvp=
n=2Enet/c/openvpn/+/1742?usp=3Demail">View Change</a></p><p>The following a=
pprovals got outdated and were removed:
Code-Review-1 by Steffan Karger</p>=
<pre class=3D"blocks" style=3D"font-family: monospace,monospace; white-spac=
e: pre-wrap;">probe: Add probe request lookup and the probe-reply decision<=
br><br>Add the message-level helpers a server needs before it can answer a<=
br>probe: probe_request_find() picks the probe request TLV out of the<br>pa=
yload of a received P_CONTROL_V2 message, probe_timestamp_in_window()<br>ch=
ecks its timestamp against the window the wire protocol describes,<br>and p=
robe_request_check() combines the two and classifies the message<br>as inva=
lid, stale or OK=2E<br><br>The request itself is handed back, because the r=
eply has to echo its<br>request_id, which is how a client tells which of it=
s probes a reply<br>answers=2E<br><br>A stale request, one whose timestamp =
is outside the window, is reported<br>apart from an invalid one rather than=
 dropped here=2E The timestamp is<br>what bounds how long a captured reques=
t can be replayed against the<br>server, but a client with an unsynchronise=
d clock sends something that<br>looks just like a replay, so what to do abo=
ut it is the caller&#39;s<br>decision: a follow-up answers a few of them pe=
r period=2E The width of<br>the window is the caller&#39;s too=2E<br><br>Th=
ese are pure functions, covered by unit tests=2E The server packet path<br>=
uses them in a follow-up, which also builds and sends the reply=2E<br><br>C=
hange-Id: Iafa9efc1c156974ad9f5752e9de810a8c2f68c30<br>Signed-off-by: Lev S=
tipakov &lt;lev@openvpn=2Enet&gt;<br>---<br>M src/openvpn/control_msg=2Eh<b=
r>M src/openvpn/probe=2Ec<br>M src/openvpn/probe=2Eh<br>M tests/unit_tests/=
openvpn/test_pkt=2Ec<br>M tests/unit_tests/openvpn/test_probe=2Ec<br>M test=
s/unit_tests/openvpn/test_probe=2Eh<br>6 files changed, 293 insertions(+), =
1 deletion(-)<br><br></pre><pre class=3D"blocks" style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2E=
net:29418/openvpn refs/changes/42/1742/30</pre><pre style=3D"font-family: m=
onospace,monospace; white-space: pre-wrap;"><span>diff --git a/src/openvpn/=
control_msg=2Eh b/src/openvpn/control_msg=2Eh</span><br><span>index 8ad5530=
=2E=2Ebf3525f 100644</span><br><span>--- a/src/openvpn/control_msg=2Eh</spa=
n><br><span>+++ b/src/openvpn/control_msg=2Eh</span><br><span>@@ -117,6 +11=
7,10 @@</span><br><span>  * whole sequence is walked even once the wanted T=
LV has been found=2E A message</span><br><span>  * carrying several mandato=
ry TLVs walks them with ctrl_msg_tlv_next() instead=2E</span><br><span>  *<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * The optional flag=
 is consulted only for the types the caller did not ask</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+ * for: it says whether a TLV may be ig=
nored when its type is not understood,</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+ * so it carries nothing for wanted_type, which is match=
ed on the type alone=2E</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+ *</span><br><span>  * On success value covers exactly the found TLV&#3=
9;s value bytes; as in</span><br><span>  * ctrl_msg_tlv_next(), a header cl=
aiming more bytes than payload holds is</span><br><span>  * rejected rather=
 than reported as found=2E payload is consumed as it is read=2E</span><br><=
span>diff --git a/src/openvpn/probe=2Ec b/src/openvpn/probe=2Ec</span><br><=
span>index 2497b07=2E=2Eb59c654 100644</span><br><span>--- a/src/openvpn/pr=
obe=2Ec</span><br><span>+++ b/src/openvpn/probe=2Ec</span><br><span>@@ -92,=
3 +92,31 @@</span><br><span>     }</span><br><span>     return true;</span>=
<br><span> }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+bool</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+probe_request_find(struct buffer *payload=
, struct probe_request *req)</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struc=
t buffer value;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
return ctrl_msg_find_tlv(payload, TLV_TYPE_PROBE_REQUEST, &amp;value)</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+           &amp;&amp; pro=
be_request_read(&amp;value, req);</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+bool</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+probe_timestamp_in_window(uint64_t pro=
be_ts, uint64_t now, uint64_t window_secs)</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    /* both clocks are unsigned and either may be ahead, so subtract t=
he</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     * smaller fr=
om the larger rather than letting the difference wrap */</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    uint64_t diff =3D (now &gt; probe_=
ts) ? (now - probe_ts) : (probe_ts - now);</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    return diff &lt;=3D window_secs;</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+enum probe_verdict</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+probe_request_check(struct buffer *payload, uint64_t now, uint64_t window=
_secs,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+             =
       struct probe_request *req)</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
if (!probe_request_find(payload, req))</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+        return PROBE_INVALID;</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    return probe_timestamp_in_window(req-&gt;timestamp, now, window_secs) =
? PROBE_OK : PROBE_STALE;</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+}</span><br><span>diff --git a/src/openvpn/probe=2Eh b/src/openvpn/pr=
obe=2Eh</span><br><span>index 6001774=2E=2Ef836416 100644</span><br><span>-=
-- a/src/openvpn/probe=2Eh</span><br><span>+++ b/src/openvpn/probe=2Eh</spa=
n><br><span>@@ -138,4 +138,61 @@</span><br><span>  */</span><br><span> bool=
 probe_reply_read(struct buffer *buf, struct probe_reply *r);</span><br><sp=
an> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+/**</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+ * Find the probe request TLV i=
n the payload of a received P_CONTROL_V2</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+ * message and parse it=2E</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+ * A TLV of another type is skipped if it is marked optional and=
 rejects the</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * whol=
e message if it is not, as ctrl_msg_find_tlv() defines=2E payload is</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+ * consumed as it is read=
=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+ * @param payload  the message pa=
yload, positioned at the first TLV</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+ * @param req      filled with the probe request on success<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * @return true if t=
he payload holds exactly one well-formed probe request</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+ */</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+bool probe_request_find(struct buffer *payload, struct p=
robe_request *req);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/**</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+ * Is the timestamp of a probe requ=
est close enough to our own clock?</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+ *</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *=
 This is how a server bounds the age of the requests it answers, and with i=
t</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * for how long a =
captured request can be replayed against it=2E The window is</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+ * the caller&#39;s to choose: it =
has to be wide enough for a client that has no</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+ * proper clock synchronisation, so it cannot be=
 tight=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+ * @param probe_ts     the =
timestamp from the probe request, UNIX seconds</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+ * @param now          the current time, UNIX se=
conds</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * @param wind=
ow_secs  the largest difference allowed, in either direction</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+ * @return true if probe_ts and no=
w are no more than window_secs apart</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+ */</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+bool probe_timestamp_in_window(uint64_t probe_ts, uint64_t now, uint64_t w=
indow_secs);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+/** what probe_request_che=
ck() made of a received message */</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+enum probe_verdict</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
PROBE_INVALID, /**&lt; it holds no probe request, so there is nothing to an=
swer */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    PROBE_ST=
ALE,   /**&lt; a probe request, but its timestamp is outside the window */<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    PROBE_OK,      /=
**&lt; a probe request whose timestamp is inside the window */</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+};</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+/**</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * Classi=
fy the payload of a received P_CONTROL_V2 message: probe_request_find()</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+ * followed by probe_ti=
mestamp_in_window()=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+ *</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * A stale req=
uest is reported apart from an invalid one rather than folded</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+ * into it, because the two deser=
ve different treatment=2E A replayed request and</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+ * one from a client with an unsynchronised cl=
ock are indistinguishable here, so</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+ * a server that dropped every stale request would lock that=
 client out=2E What to</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+ * do instead is left to the caller, which also builds the reply=2E</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+ * @param payload      the message payloa=
d, consumed as it is read</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+ * @param now          the current time, UNIX seconds</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+ * @param window_secs  the largest =
difference allowed, in either direction</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+ * @param req          filled with the probe request un=
less the verdict is</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
 *                     PROBE_INVALID, so that a reply can echo its request_=
id</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * @return what t=
he payload turned out to be</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+ */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+enum pro=
be_verdict probe_request_check(struct buffer *payload, uint64_t now, uint64=
_t window_secs,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
                                   struct probe_request *req);</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+</span><br><span> #endif /* ifnd=
ef PROBE_H */</span><br><span>diff --git a/tests/unit_tests/openvpn/test_pk=
t=2Ec b/tests/unit_tests/openvpn/test_pkt=2Ec</span><br><span>index 5609c67=
=2E=2E8aa3e1f 100644</span><br><span>--- a/tests/unit_tests/openvpn/test_pk=
t=2Ec</span><br><span>+++ b/tests/unit_tests/openvpn/test_pkt=2Ec</span><br=
><span>@@ -856,7 +856,16 @@</span><br><span>         cmocka_unit_test(test_=
find_tlv_skips_optional_after_wanted),</span><br><span>         cmocka_unit=
_test(test_find_tlv_rejects_unknown_mandatory),</span><br><span>         cm=
ocka_unit_test(test_find_tlv_rejects_duplicate),</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-        cmocka_unit_test(test_find_tlv_empty_pay=
load)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        cmocka=
_unit_test(test_find_tlv_empty_payload),</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+        cmocka_unit_test(test_probe_request_find),</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+        cmocka_unit_tes=
t(test_probe_request_find_skips_unknown),</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+        cmocka_unit_test(test_probe_request_find_reje=
cts_unknown_mandatory),</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+        cmocka_unit_test(test_probe_request_find_missing),</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+        cmocka_unit_test(test_pr=
obe_request_find_reply_tlv),</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+        cmocka_unit_test(test_probe_timestamp_in_window),</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+        cmocka_unit_test(tes=
t_probe_request_check_valid),</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+        cmocka_unit_test(test_probe_request_check_stale),</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+        cmocka_unit_test(te=
st_probe_request_check_no_request)</span><br><span>     };</span><br><span>=
 </span><br><span>     return cmocka_run_group_tests_name(&quot;pkt tests&q=
uot;, tests, NULL, NULL);</span><br><span>diff --git a/tests/unit_tests/ope=
nvpn/test_probe=2Ec b/tests/unit_tests/openvpn/test_probe=2Ec</span><br><sp=
an>index 967252c=2E=2E1c6d2c1 100644</span><br><span>--- a/tests/unit_tests=
/openvpn/test_probe=2Ec</span><br><span>+++ b/tests/unit_tests/openvpn/test=
_probe=2Ec</span><br><span>@@ -423,3 +423,179 @@</span><br><span> </span><b=
r><span>     gc_free(&amp;gc);</span><br><span> }</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+/* A payload of nothing but a probe request is found, fields and=
 all=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+void</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+test_probe_request_find(=
void **state)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct gc_arena gc =
=3D gc_new();</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    st=
ruct buffer buf =3D alloc_buf_gc(128, &amp;gc);</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    const struct probe_request in =3D {</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+        =2Erequest_id =3D 0xdeadbeefcafef00dUL=
L,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =2Etimest=
amp =3D 0x1122334455667788ULL,</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+        =2Eflags =3D PROBE_REQUEST_FLAG_PROBE_ONLY,</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    };</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    assert_true(probe_request_write(&amp;buf,=
 &amp;in));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    struct probe_request ou=
t =3D { 0 };</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    ass=
ert_true(probe_request_find(&amp;buf, &amp;out));</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    assert_true(out=2Erequest_id =3D=3D in=2E=
request_id);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    ass=
ert_true(out=2Etimestamp =3D=3D in=2Etimestamp);</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    assert_int_equal(out=2Eflags, in=2Eflags);=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    gc_free(&amp;gc);</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+/* A TLV of another type that is marked optional is skipped, so the reque=
st is</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * still found=
 behind one=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+vo=
id</span><br><span style=3D"color: hsl(120, 100%, 40%);">+test_probe_reques=
t_find_skips_unknown(void **state)</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 struct gc_arena gc =3D gc_new();</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    struct buffer buf =3D alloc_buf_gc(128, &amp;gc);</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    assert_true(ctrl_msg_tlv_write_header(&amp=
;buf, 0x7ff, true, 4));</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    assert_true(buf_write_u32(&amp;buf, 0xcafef00d));</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    const struct probe_request in =3D=
 { =2Etimestamp =3D 42 };</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    assert_true(probe_request_write(&amp;buf, &amp;in));</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    struct probe_request out =3D { 0 };</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    assert_true(probe_request_f=
ind(&amp;buf, &amp;out));</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    assert_true(out=2Etimestamp =3D=3D 42);</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    gc_free(&amp;gc);</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+/* A TLV we do not know =
that is not marked optional carries something its</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+ * sender requires us to act on, so the messa=
ge is rejected whether that TLV</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+ * comes before or after the request=2E */</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+void</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+test_probe_request_find_rejects_unknown_mandatory(void =
**state)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    struct gc_arena gc =3D gc=
_new();</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    const st=
ruct probe_request in =3D { =2Etimestamp =3D 42 };</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    struct buffer before =3D alloc_buf_gc(128, &amp;gc);</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_true(ctrl_msg_t=
lv_write_header(&amp;before, 0x7ff, false, 4));</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    assert_true(buf_write_u32(&amp;before, 0xca=
fef00d));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert=
_true(probe_request_write(&amp;before, &amp;in));</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    struct buffer after =3D alloc_buf_gc(128, &amp;gc);</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    assert_true(probe_reques=
t_write(&amp;after, &amp;in));</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    assert_true(ctrl_msg_tlv_write_header(&amp;after, 0x7ff, fal=
se, 4));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_=
true(buf_write_u32(&amp;after, 0xcafef00d));</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    struct probe_request out =3D { 0 };</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    assert_false(probe_request_find(&amp;before, =
&amp;out));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    asse=
rt_false(probe_request_find(&amp;after, &amp;out));</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    gc_free(&amp;gc);</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* A payload that ho=
lds no probe request at all=2E */</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+t=
est_probe_request_find_missing(void **state)</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    struct gc_arena gc =3D gc_new();</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    struct buffer buf =3D alloc_buf_gc(128, &amp;gc=
);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    assert_true(ctrl_msg_tlv_write_h=
eader(&amp;buf, 0x7ff, true, 4));</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    assert_true(buf_write_u32(&amp;buf, 0));</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    struct probe_request out =3D { 0 };</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    assert_false(probe_request_find=
(&amp;buf, &amp;out));</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    gc_free(&amp=
;gc);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+/* A probe reply is not a probe request: a server h=
anded one must not answer</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+ * it=2E The reply TLV is mandatory, so it rejects the message rather=
 than</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * being skipp=
ed=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+void</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+test_probe_request_find_re=
ply_tlv(void **state)</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct gc_ar=
ena gc =3D gc_new();</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    struct buffer buf =3D alloc_buf_gc(128, &amp;gc);</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    const struct probe_reply in =3D { =2Erequest_id =3D 42 =
};</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_true(p=
robe_reply_write(&amp;buf, &amp;in));</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   struct probe_request out =3D { 0 };</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    assert_false(probe_request_find(&amp;buf, &amp;out))=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    gc_free(&amp;gc);</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+/* The window is inclusive and symmetric: a client clock that is behind =
is</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * treated like o=
ne that is ahead=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+test_probe_t=
imestamp_in_window(void **state)</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    c=
onst uint64_t now =3D 1000000;</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    const uint64_t window =3D 30;</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    assert_true(probe_timestamp_in_window(now, now, window));</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_true(probe_times=
tamp_in_window(now - window, now, window));</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    assert_true(probe_timestamp_in_window(now + win=
dow, now, window));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    assert_false(probe_timestamp_in_window(now - window - 1, now, window));=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_false(pr=
obe_timestamp_in_window(now + window + 1, now, window));</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    /* a timestamp of 0, and one near the end of the rang=
e, must not wrap into</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+     * the window */</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    assert_false(probe_timestamp_in_window(0, now, window));</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    assert_false(probe_timestam=
p_in_window(UINT64_MAX, now, window));</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* A well-formed r=
equest with a timestamp inside the window=2E */</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+void</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+test_probe_request_check_valid(void **state)</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    struct gc_arena gc =3D gc_new();</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    struct buffer buf =3D alloc_buf_gc=
(128, &amp;gc);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    const uint64_t now =
=3D 1000000;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    con=
st struct probe_request in =3D { =2Erequest_id =3D 1, =2Etimestamp =3D now =
};</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_true(p=
robe_request_write(&amp;buf, &amp;in));</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    struct probe_request req =3D { 0 };</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    assert_int_equal(probe_request_check(&amp;buf, now=
, 30, &amp;req), PROBE_OK);</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    assert_true(req=2Erequest_id =3D=3D 1);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    gc_free(&amp;gc);</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* One whose timesta=
mp is outside it is stale rather than invalid, and is</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+ * still handed back so that the caller c=
an answer it if it decides to=2E */</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+void</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+test_probe_request_check_stale(void **state)</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    struct gc_arena gc =3D gc_new();</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    struct buffer buf =3D alloc_buf_gc(128, &amp;g=
c);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    const uint64_t now =3D 1000000;=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    const struct pr=
obe_request in =3D { =2Erequest_id =3D 7, =2Etimestamp =3D now - 1000 };</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_true(probe_=
request_write(&amp;buf, &amp;in));</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
struct probe_request req =3D { 0 };</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    assert_int_equal(probe_request_check(&amp;buf, now, 30,=
 &amp;req), PROBE_STALE);</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    assert_true(req=2Erequest_id =3D=3D 7);</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    gc_free(&amp;gc);</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+/* A payload with no req=
uest in it has nothing to answer=2E */</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+void</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+test_probe_request_check_no_request(void **state)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    struct gc_arena gc =3D gc_new();</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    struct buffer buf =3D alloc_buf_gc(12=
8, &amp;gc);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_true(ctrl_msg_t=
lv_write_header(&amp;buf, 0x7ff, true, 4));</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    assert_true(buf_write_u32(&amp;buf, 0));</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    struct probe_request req;</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(probe_request_=
check(&amp;buf, 1000000, 30, &amp;req), PROBE_INVALID);</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    gc_free(&amp;gc);</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+}</span><br><span>diff --git a/tests/unit_tests/openvpn/=
test_probe=2Eh b/tests/unit_tests/openvpn/test_probe=2Eh</span><br><span>in=
dex 9c4137d=2E=2E941bf99 100644</span><br><span>--- a/tests/unit_tests/open=
vpn/test_probe=2Eh</span><br><span>+++ b/tests/unit_tests/openvpn/test_prob=
e=2Eh</span><br><span>@@ -51,4 +51,22 @@</span><br><span> </span><br><span>=
 void test_find_tlv_empty_payload(void **state);</span><br><span> </span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+void test_probe_request_find=
(void **state);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+void test_probe_request=
_find_skips_unknown(void **state);</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+void=
 test_probe_request_find_rejects_unknown_mandatory(void **state);</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+void test_probe_request_find_missing(void **stat=
e);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+void test_probe_request_find_reply_=
tlv(void **state);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+void test_probe_time=
stamp_in_window(void **state);</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+void tes=
t_probe_request_check_valid(void **state);</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+void test_probe_request_check_stale(void **state);</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+void test_probe_request_check_no_request(void **state);</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span> #endi=
f</span><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2En=
et/c/openvpn/+/1742?usp=3Demail">change 1742</a>=2E To unsubscribe, or for =
help writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/=
settings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://=
schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"h=
ttp://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerri=
t=2Eopenvpn=2Enet/c/openvpn/+/1742?usp=3Demail"/><meta itemprop=3D"name" co=
ntent=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-Me=
ssageType: newpatchset </div>
<div style=3D"display:none"> Gerrit-Project: =
openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<d=
iv style=3D"display:none"> Gerrit-Change-Id: Iafa9efc1c156974ad9f5752e9de81=
0a8c2f68c30 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 1742 =
</div>
<div style=3D"display:none"> Gerrit-PatchSet: 30 </div>
<div style=
=3D"display:none"> Gerrit-Owner: Lev Stipakov &lt;lstipakov@gmail=2Ecom&gt;=
 </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne=
-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Revie=
wer: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D=
"display:none"> Gerrit-Reviewer: Ralf Lici &lt;ralf@mandelbit=2Ecom&gt; </d=
iv>
<div style=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt;=
razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Review=
er: Steffan Karger &lt;steffan@karger=2Eme&gt; </div>
<div style=3D"display=
:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Ene=
t&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Ralf Lici &lt;r=
alf@mandelbit=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Attentio=
n: Lev Stipakov &lt;lstipakov@gmail=2Ecom&gt; </div>
<div style=3D"display:=
none"> Gerrit-Attention: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt;=
 </div>
<div style=3D"display:none"> Gerrit-Attention: Steffan Karger &lt;s=
teffan@karger=2Eme&gt; </div>
<div style=3D"display:none"> Gerrit-Attention=
: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>

</body></html>
--11A67ydx/NQ=--


--===============7598390252685467203==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============7598390252685467203==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============7598390252685467203==--

