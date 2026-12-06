Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A3FB606A31F
	for <openvpn-devel@archiver.kernel.org>; Sun,  6 Dec 2026 14:47:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=ADN4aMMo;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Tc0qaxuE;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=ONioM5yd;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=EshfMKEY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ljwFpzMABs+OW24alIgASjnrCoIo919srLfDTyNZG54=; b=ADN4aMMog3rVHQhrma3j3kOqkg
	jIH7kghi4zTdoFsfE2fEHVILT+MAh0PmdOVb7JKxDW5pAACA/Qdhz12fiduXYsVH9WAQ/h5ltgDKM
	7yhheZTXddhNBLfAKnf4CrdqmlA18pgi/pUfDwq/91VIznPdaLQbep5BWarenZWy4HAU=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xaDWI-000000006tV-08YA;
	Sun, 06 Dec 2026 14:47:18 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xaDWG-000000006tL-0pxV
 for openvpn-devel@lists.sourceforge.net;
 Sun, 06 Dec 2026 14:47:16 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=PCaYWdbbKh86yJPMzMW5f5Go2TUJu5fut4kvDcwLkNQ=; b=Tc0qaxuER7s3CLMoRWY/Dw6b3P
 2iuUeKwnvkbGkZcya0mDd4hQ6QuudvWKRhyLao0IWcxxvo5XKur0FmzCXZd0BMo0FZg0ezi94iL6U
 JeqtVU09U2XOxwlVpvNRYy/mR26eRN02/BBRCA8rL30gvfbtV6FT2VUSK4txk/mzvDoU=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=PCaYWdbbKh86yJPMzMW5f5Go2TUJu5fut4kvDcwLkNQ=; b=ONioM5ydl/SeUMGT4KrWd1iTt1
 oqKZkZ1hVH1vExbkImZsh5PAaLFtsB8FUQAjuhCdFxlKI+KCV+CLPQlAsQnMX0Se1n4pWWnJuaA2l
 ZZA4bGLgYNRed1S0sDnU3ErH1o+i6Hmruj+ZBaKeKAZ5ftszLlN3+l+Q+H+IZEo/sfbo=;
Received: from mail-wm1-f48.google.com ([209.85.128.48])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xaDWD-000000005KV-0D9f for openvpn-devel@lists.sourceforge.net;
 Sun, 06 Dec 2026 14:47:16 +0000
Received: by mail-wm1-f48.google.com with SMTP id
 5b1f17b1804b1-4a35a60499eso15110605e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Sun, 06 Dec 2026 06:47:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796568426; x=1797173226; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=PCaYWdbbKh86yJPMzMW5f5Go2TUJu5fut4kvDcwLkNQ=;
 b=EshfMKEYAY7HkSF/WgNQvYBILCk6Qrf/VYigHpxuEzEXbH41b6wzDD+cmoiX/o0VXn
 aTem+Bp0oAhVTKabD/pFoTtfLCncPl3Shh1nGu/KZTG6DKSG+Qhaz2C51MPn0zOpo4B+
 voRVv1OcHNAR84Crh3DjnsvAPz2cxxPO4H5npg6AGizdzwMEOYUVnFFMB9429GUS4F4R
 Tdycr2ZCmpYL/2ia7nsL7n+Wnz/EnP1Pz89Plac5ffvRfSDc+b5WiGeKGP/dA4cqq6sQ
 nqu+huvhy+2JHNCcycfiAb8g0U6rLhzrV5hfMqF0qGDRwvNTYMC7HR+sMhpNPAvPQ6zS
 cNfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796568426; x=1797173226;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=PCaYWdbbKh86yJPMzMW5f5Go2TUJu5fut4kvDcwLkNQ=;
 b=lmUV78RU5rG/yKm2EoQYiH5bFEA1ugBP4IdIW5XKAeAMzLc0Ivs+ZKxD8t+CJqnucT
 QKjFPO4TzuOpMyyBV72GXmhRxg27BUtJ/b9+vF5BhRbzIdRkiI+QEvaGoTPNac/QD/WV
 mlWhN/a+4g5TtktlbMMVHOAK5FGvhVz5fHUl1owhF17B0+yhxjoumrALLQni2g2V20Ru
 /jFHridiT8RSwN5CMgjPFwVIw4wm36fIom2sF/xV3s4U11NlpKW4r1A/HHGISEiuLUR4
 i+04/RMOWsB2vgaw65WZmMWX2jlGc914n0H/iVTvrYPSVehPPxrT0c+AnapCJ6aHjJCC
 hrhA==
X-Gm-Message-State: APuU4Z84Z/Sq+8u7MH7qlIEmC3WcQf1RfJu/d0cjuhUoSXyQJVjDQiMu
 TbDE/w56gfR3ESPXXBbgvOKyn9aXkr8F/AyQZ6oYol999vNJipE5iVBSDk3XzEYLSWb6BI2W178
 kGfI4r5cr3vEcxVgoexuLp6Tvc8k6S+xlY3AHarJ5jj49IoG4XtcO5S9dwVI83v1aAF2n
X-Gm-Gg: AZFdTZeBvffMk1d2Jnadjotokgm89Ccow4WhXMpMe8boA1EYqskry/j11YwVGssY71A
 JAKFawvYWMqfCL7TUH95otTxrUuFumZEjhNhz6GZZk93t48qaxrfYYAdFadDmCyiOdtIwgzctat
 u2z5Ag68nh/zaPygqM1lI0mTywrYlZJhIS7+P6EXwoImM3cyuHMIavFzu3S5VzYT3K0KwgCzSbl
 WI3bryi9NWxGUALtwWFqJejm0GUW7uPHJPEB7mozsQ1MBgd2iR19/8mOkzosriAy9h8aC8sKbcZ
 Et3TZCV/jhkWnkR6714T5HjlW4DekC0vODhZkDmIEBFkXMlYrAg1FxEjzg+0lxU0JCBlhoBsjrU
 0ISl6bZxAJRYO+YZrKrq05qKtbqf0Wj9DTwmbgu79A/U5wGce42+aJOxNiDjerXRn+QzQtZPzHe
 h/ZwsgsN2Iy5mMwAGfnb278m58/jxWD6AHFGkQYvNd1k/oDuZn80owl8/ojnW1nB8IVqEgmgfGU
 GrXf/3F8WTIxn0C2iel5vJm9X8+I4dOE4iQJutq50GbxieieeR2OphO2u+4Nj5VebzxIiQiBcrG
 E4SmXZ25gUKFR6oYgdIDLy6O1nmydytw3dnStTkYBth9RYm1trV21pkatBv1NYbz9f21HdIg6Kt
 m4AW+62VhfjndK+Ti0Hy4o2dJVhOfUwMpCY5ibXmuNhqIPuEhmdEjUc4c+sGFvCw90hQi0Cjhit
 XKw5vrEt/Of8luhw==
X-Received: by 2002:a05:600c:a0c:b0:4a5:1cf1:b7bd with SMTP id
 5b1f17b1804b1-4bbeb8c97camr168730775e9.16.1796568426120; 
 Sun, 06 Dec 2026 06:47:06 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe00daf7fsm335385155e9.13.2026.12.06.06.47.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 06:47:05 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sun, 6 Dec 2026 14:47:03 +0000
To: Lev Stipakov <lstipakov@gmail.com>, Ralf Lici <ralf@mandelbit.com>,
 =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>,
 Steffan Karger <steffan@karger.me>,
 Arne Schwabe <arne-openvpn@rfc2549.org>,
 Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 31
X-Gerrit-Change-Id: Iafa9efc1c156974ad9f5752e9de810a8c2f68c30
X-Gerrit-Change-Number: 1742
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/1742?usp=email>
X-Gerrit-Commit: dab088d8c93f3dd2b26a768717ed11864d79e409
In-Reply-To: <gerrit.1782719911000.Iafa9efc1c156974ad9f5752e9de810a8c2f68c30@gerrit.openvpn.net>
References: <gerrit.1782719911000.Iafa9efc1c156974ad9f5752e9de810a8c2f68c30@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzgyNzE5OTExMDAwLklhZmE5ZWZjMWMxNTY5NzRhZDlmNTc1MmU5ZGU4MTBhOGMyZjY4YzMwQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <b316c520d1df4e6794c3264fb69b438fa7aa4af2-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xaDWD-000000005KV-0D9f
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
From: "Gert Doering \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: gert@greenie.muc.de, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net, ralf@mandelbit.com, frank@lichtenheld.com,
 steffan@karger.me, lstipakov@gmail.com
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============6833116174284564378=="
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============6833116174284564378==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="sBWBMTa/hLM="; charset=UTF-8

--sBWBMTa/hLM=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has uploaded a new patch set (#31) to the change originally cr=
eated by Lev Stipakov=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1742?=
usp=3Demail )

The following approvals got outdated and were removed:
Code-=
Review+2 by Steffan Karger


Change subject: probe: Add probe request looku=
p and the probe-reply decision
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E

probe: Add probe request lookup and the probe-reply dec=
ision

Add the message-level helpers a server needs before it can answer a
=
probe: probe_request_find() picks the probe request TLV out of the
payload =
of a received P_CONTROL_V2 message, probe_timestamp_in_window()
checks its =
timestamp against the window the wire protocol describes,
and probe_request=
_check() combines the two and classifies the message
as invalid, stale or O=
K=2E

The request itself is handed back, because the reply has to echo its
=
request_id, which is how a client tells which of its probes a reply
answers=
=2E

A stale request, one whose timestamp is outside the window, is reporte=
d
apart from an invalid one rather than dropped here=2E The timestamp is
wh=
at bounds how long a captured request can be replayed against the
server, b=
ut a client with an unsynchronised clock sends something that
looks just li=
ke a replay, so what to do about it is the caller's
decision: a follow-up a=
nswers a few of them per period=2E The width of
the window is the caller's =
too=2E

These are pure functions, covered by unit tests=2E The server packe=
t path
uses them in a follow-up, which also builds and sends the reply=2E

=
Change-Id: Iafa9efc1c156974ad9f5752e9de810a8c2f68c30
Signed-off-by: Lev Sti=
pakov <lev@openvpn=2Enet>
Acked-by: Steffan Karger <steffan@karger=2Eme>
Ge=
rrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1742
Message-Id: <2026=
1204175538=2E690-1-gert@greenie=2Emuc=2Ede>
URL: https://www=2Email-archive=
=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/msg42480=2Ehtml
Signed-off-b=
y: Gert Doering <gert@greenie=2Emuc=2Ede>
---
M src/openvpn/control_msg=2Eh=

M src/openvpn/probe=2Ec
M src/openvpn/probe=2Eh
M tests/unit_tests/openvpn=
/test_pkt=2Ec
M tests/unit_tests/openvpn/test_probe=2Ec
M tests/unit_tests/=
openvpn/test_probe=2Eh
6 files changed, 293 insertions(+), 1 deletion(-)


=
  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/42/1742/=
31

diff --git a/src/openvpn/control_msg=2Eh b/src/openvpn/control_msg=2Eh
=
index 8ad5530=2E=2Ebf3525f 100644
--- a/src/openvpn/control_msg=2Eh
+++ b/s=
rc/openvpn/control_msg=2Eh
@@ -117,6 +117,10 @@
  * whole sequence is walke=
d even once the wanted TLV has been found=2E A message
  * carrying several=
 mandatory TLVs walks them with ctrl_msg_tlv_next() instead=2E
  *
+ * The =
optional flag is consulted only for the types the caller did not ask
+ * fo=
r: it says whether a TLV may be ignored when its type is not understood,
+ =
* so it carries nothing for wanted_type, which is matched on the type alone=
=2E
+ *
  * On success value covers exactly the found TLV's value bytes; as=
 in
  * ctrl_msg_tlv_next(), a header claiming more bytes than payload hold=
s is
  * rejected rather than reported as found=2E payload is consumed as i=
t is read=2E
diff --git a/src/openvpn/probe=2Ec b/src/openvpn/probe=2Ec
ind=
ex 2497b07=2E=2Eb59c654 100644
--- a/src/openvpn/probe=2Ec
+++ b/src/openvp=
n/probe=2Ec
@@ -92,3 +92,31 @@
     }
     return true;
 }
+
+bool
+probe_r=
equest_find(struct buffer *payload, struct probe_request *req)
+{
+    stru=
ct buffer value;
+    return ctrl_msg_find_tlv(payload, TLV_TYPE_PROBE_REQU=
EST, &value)
+           && probe_request_read(&value, req);
+}
+
+bool
+pr=
obe_timestamp_in_window(uint64_t probe_ts, uint64_t now, uint64_t window_se=
cs)
+{
+    /* both clocks are unsigned and either may be ahead, so subtrac=
t the
+     * smaller from the larger rather than letting the difference wr=
ap */
+    uint64_t diff =3D (now > probe_ts) ? (now - probe_ts) : (probe_t=
s - now);
+    return diff <=3D window_secs;
+}
+
+enum probe_verdict
+prob=
e_request_check(struct buffer *payload, uint64_t now, uint64_t window_secs,=

+                    struct probe_request *req)
+{
+    if (!probe_request=
_find(payload, req))
+    {
+        return PROBE_INVALID;
+    }
+    retu=
rn probe_timestamp_in_window(req->timestamp, now, window_secs) ? PROBE_OK :=
 PROBE_STALE;
+}
diff --git a/src/openvpn/probe=2Eh b/src/openvpn/probe=2Eh=

index 6001774=2E=2Ef836416 100644
--- a/src/openvpn/probe=2Eh
+++ b/src/op=
envpn/probe=2Eh
@@ -138,4 +138,61 @@
  */
 bool probe_reply_read(struct buf=
fer *buf, struct probe_reply *r);
 
+/**
+ * Find the probe request TLV in =
the payload of a received P_CONTROL_V2
+ * message and parse it=2E
+ *
+ * =
A TLV of another type is skipped if it is marked optional and rejects the
+=
 * whole message if it is not, as ctrl_msg_find_tlv() defines=2E payload is=

+ * consumed as it is read=2E
+ *
+ * @param payload  the message payload,=
 positioned at the first TLV
+ * @param req      filled with the probe requ=
est on success
+ * @return true if the payload holds exactly one well-forme=
d probe request
+ */
+bool probe_request_find(struct buffer *payload, struc=
t probe_request *req);
+
+/**
+ * Is the timestamp of a probe request close=
 enough to our own clock?
+ *
+ * This is how a server bounds the age of th=
e requests it answers, and with it
+ * for how long a captured request can =
be replayed against it=2E The window is
+ * the caller's to choose: it has =
to be wide enough for a client that has no
+ * proper clock synchronisation=
, so it cannot be tight=2E
+ *
+ * @param probe_ts     the timestamp from t=
he probe request, UNIX seconds
+ * @param now          the current time, UN=
IX seconds
+ * @param window_secs  the largest difference allowed, in eithe=
r direction
+ * @return true if probe_ts and now are no more than window_se=
cs apart
+ */
+bool probe_timestamp_in_window(uint64_t probe_ts, uint64_t n=
ow, uint64_t window_secs);
+
+/** what probe_request_check() made of a rece=
ived message */
+enum probe_verdict
+{
+    PROBE_INVALID, /**< it holds no=
 probe request, so there is nothing to answer */
+    PROBE_STALE,   /**< a=
 probe request, but its timestamp is outside the window */
+    PROBE_OK,  =
    /**< a probe request whose timestamp is inside the window */
+};
+
+/**=

+ * Classify the payload of a received P_CONTROL_V2 message: probe_request=
_find()
+ * followed by probe_timestamp_in_window()=2E
+ *
+ * A stale requ=
est is reported apart from an invalid one rather than folded
+ * into it, b=
ecause the two deserve different treatment=2E A replayed request and
+ * on=
e from a client with an unsynchronised clock are indistinguishable here, so=

+ * a server that dropped every stale request would lock that client out=
=2E What to
+ * do instead is left to the caller, which also builds the rep=
ly=2E
+ *
+ * @param payload      the message payload, consumed as it is re=
ad
+ * @param now          the current time, UNIX seconds
+ * @param window=
_secs  the largest difference allowed, in either direction
+ * @param req  =
        filled with the probe request unless the verdict is
+ *            =
         PROBE_INVALID, so that a reply can echo its request_id
+ * @return=
 what the payload turned out to be
+ */
+enum probe_verdict probe_request_c=
heck(struct buffer *payload, uint64_t now, uint64_t window_secs,
+         =
                              struct probe_request *req);
+
 #endif /* ifnd=
ef PROBE_H */
diff --git a/tests/unit_tests/openvpn/test_pkt=2Ec b/tests/un=
it_tests/openvpn/test_pkt=2Ec
index 5609c67=2E=2E8aa3e1f 100644
--- a/tests=
/unit_tests/openvpn/test_pkt=2Ec
+++ b/tests/unit_tests/openvpn/test_pkt=2E=
c
@@ -856,7 +856,16 @@
         cmocka_unit_test(test_find_tlv_skips_option=
al_after_wanted),
         cmocka_unit_test(test_find_tlv_rejects_unknown_m=
andatory),
         cmocka_unit_test(test_find_tlv_rejects_duplicate),
-   =
     cmocka_unit_test(test_find_tlv_empty_payload)
+        cmocka_unit_tes=
t(test_find_tlv_empty_payload),
+        cmocka_unit_test(test_probe_reques=
t_find),
+        cmocka_unit_test(test_probe_request_find_skips_unknown),
=
+        cmocka_unit_test(test_probe_request_find_rejects_unknown_mandatory=
),
+        cmocka_unit_test(test_probe_request_find_missing),
+        cmo=
cka_unit_test(test_probe_request_find_reply_tlv),
+        cmocka_unit_test=
(test_probe_timestamp_in_window),
+        cmocka_unit_test(test_probe_requ=
est_check_valid),
+        cmocka_unit_test(test_probe_request_check_stale)=
,
+        cmocka_unit_test(test_probe_request_check_no_request)
     };
 
=
     return cmocka_run_group_tests_name("pkt tests", tests, NULL, NULL);
di=
ff --git a/tests/unit_tests/openvpn/test_probe=2Ec b/tests/unit_tests/openv=
pn/test_probe=2Ec
index 967252c=2E=2E1c6d2c1 100644
--- a/tests/unit_tests/=
openvpn/test_probe=2Ec
+++ b/tests/unit_tests/openvpn/test_probe=2Ec
@@ -42=
3,3 +423,179 @@
 
     gc_free(&gc);
 }
+
+/* A payload of nothing but a pr=
obe request is found, fields and all=2E */
+void
+test_probe_request_find(v=
oid **state)
+{
+    struct gc_arena gc =3D gc_new();
+    struct buffer bu=
f =3D alloc_buf_gc(128, &gc);
+
+    const struct probe_request in =3D {
+ =
       =2Erequest_id =3D 0xdeadbeefcafef00dULL,
+        =2Etimestamp =3D 0=
x1122334455667788ULL,
+        =2Eflags =3D PROBE_REQUEST_FLAG_PROBE_ONLY,
=
+    };
+    assert_true(probe_request_write(&buf, &in));
+
+    struct pro=
be_request out =3D { 0 };
+    assert_true(probe_request_find(&buf, &out));=

+    assert_true(out=2Erequest_id =3D=3D in=2Erequest_id);
+    assert_tru=
e(out=2Etimestamp =3D=3D in=2Etimestamp);
+    assert_int_equal(out=2Eflags=
, in=2Eflags);
+
+    gc_free(&gc);
+}
+
+/* A TLV of another type that is =
marked optional is skipped, so the request is
+ * still found behind one=2E=
 */
+void
+test_probe_request_find_skips_unknown(void **state)
+{
+    stru=
ct gc_arena gc =3D gc_new();
+    struct buffer buf =3D alloc_buf_gc(128, &=
gc);
+
+    assert_true(ctrl_msg_tlv_write_header(&buf, 0x7ff, true, 4));
+=
    assert_true(buf_write_u32(&buf, 0xcafef00d));
+    const struct probe_r=
equest in =3D { =2Etimestamp =3D 42 };
+    assert_true(probe_request_write=
(&buf, &in));
+
+    struct probe_request out =3D { 0 };
+    assert_true(p=
robe_request_find(&buf, &out));
+    assert_true(out=2Etimestamp =3D=3D 42)=
;
+
+    gc_free(&gc);
+}
+
+/* A TLV we do not know that is not marked opt=
ional carries something its
+ * sender requires us to act on, so the messag=
e is rejected whether that TLV
+ * comes before or after the request=2E */
=
+void
+test_probe_request_find_rejects_unknown_mandatory(void **state)
+{
+=
    struct gc_arena gc =3D gc_new();
+    const struct probe_request in =3D=
 { =2Etimestamp =3D 42 };
+
+    struct buffer before =3D alloc_buf_gc(128,=
 &gc);
+    assert_true(ctrl_msg_tlv_write_header(&before, 0x7ff, false, 4)=
);
+    assert_true(buf_write_u32(&before, 0xcafef00d));
+    assert_true(p=
robe_request_write(&before, &in));
+
+    struct buffer after =3D alloc_buf=
_gc(128, &gc);
+    assert_true(probe_request_write(&after, &in));
+    ass=
ert_true(ctrl_msg_tlv_write_header(&after, 0x7ff, false, 4));
+    assert_t=
rue(buf_write_u32(&after, 0xcafef00d));
+
+    struct probe_request out =3D=
 { 0 };
+    assert_false(probe_request_find(&before, &out));
+    assert_f=
alse(probe_request_find(&after, &out));
+
+    gc_free(&gc);
+}
+
+/* A pay=
load that holds no probe request at all=2E */
+void
+test_probe_request_fin=
d_missing(void **state)
+{
+    struct gc_arena gc =3D gc_new();
+    struc=
t buffer buf =3D alloc_buf_gc(128, &gc);
+
+    assert_true(ctrl_msg_tlv_wr=
ite_header(&buf, 0x7ff, true, 4));
+    assert_true(buf_write_u32(&buf, 0))=
;
+
+    struct probe_request out =3D { 0 };
+    assert_false(probe_reques=
t_find(&buf, &out));
+
+    gc_free(&gc);
+}
+
+/* A probe reply is not a p=
robe request: a server handed one must not answer
+ * it=2E The reply TLV i=
s mandatory, so it rejects the message rather than
+ * being skipped=2E */
=
+void
+test_probe_request_find_reply_tlv(void **state)
+{
+    struct gc_ar=
ena gc =3D gc_new();
+    struct buffer buf =3D alloc_buf_gc(128, &gc);
+
+=
    const struct probe_reply in =3D { =2Erequest_id =3D 42 };
+    assert_t=
rue(probe_reply_write(&buf, &in));
+
+    struct probe_request out =3D { 0 =
};
+    assert_false(probe_request_find(&buf, &out));
+
+    gc_free(&gc);
=
+}
+
+/* The window is inclusive and symmetric: a client clock that is behi=
nd is
+ * treated like one that is ahead=2E */
+void
+test_probe_timestamp_=
in_window(void **state)
+{
+    const uint64_t now =3D 1000000;
+    const =
uint64_t window =3D 30;
+
+    assert_true(probe_timestamp_in_window(now, n=
ow, window));
+    assert_true(probe_timestamp_in_window(now - window, now,=
 window));
+    assert_true(probe_timestamp_in_window(now + window, now, wi=
ndow));
+    assert_false(probe_timestamp_in_window(now - window - 1, now, =
window));
+    assert_false(probe_timestamp_in_window(now + window + 1, now=
, window));
+
+    /* a timestamp of 0, and one near the end of the range, =
must not wrap into
+     * the window */
+    assert_false(probe_timestamp_=
in_window(0, now, window));
+    assert_false(probe_timestamp_in_window(UIN=
T64_MAX, now, window));
+}
+
+/* A well-formed request with a timestamp ins=
ide the window=2E */
+void
+test_probe_request_check_valid(void **state)
+{=

+    struct gc_arena gc =3D gc_new();
+    struct buffer buf =3D alloc_buf=
_gc(128, &gc);
+
+    const uint64_t now =3D 1000000;
+    const struct pro=
be_request in =3D { =2Erequest_id =3D 1, =2Etimestamp =3D now };
+    asser=
t_true(probe_request_write(&buf, &in));
+
+    struct probe_request req =3D=
 { 0 };
+    assert_int_equal(probe_request_check(&buf, now, 30, &req), PRO=
BE_OK);
+    assert_true(req=2Erequest_id =3D=3D 1);
+
+    gc_free(&gc);
+=
}
+
+/* One whose timestamp is outside it is stale rather than invalid, and=
 is
+ * still handed back so that the caller can answer it if it decides to=
=2E */
+void
+test_probe_request_check_stale(void **state)
+{
+    struct g=
c_arena gc =3D gc_new();
+    struct buffer buf =3D alloc_buf_gc(128, &gc);=

+
+    const uint64_t now =3D 1000000;
+    const struct probe_request in =
=3D { =2Erequest_id =3D 7, =2Etimestamp =3D now - 1000 };
+    assert_true(=
probe_request_write(&buf, &in));
+
+    struct probe_request req =3D { 0 };=

+    assert_int_equal(probe_request_check(&buf, now, 30, &req), PROBE_STAL=
E);
+    assert_true(req=2Erequest_id =3D=3D 7);
+
+    gc_free(&gc);
+}
+
=
+/* A payload with no request in it has nothing to answer=2E */
+void
+test=
_probe_request_check_no_request(void **state)
+{
+    struct gc_arena gc =
=3D gc_new();
+    struct buffer buf =3D alloc_buf_gc(128, &gc);
+
+    ass=
ert_true(ctrl_msg_tlv_write_header(&buf, 0x7ff, true, 4));
+    assert_true=
(buf_write_u32(&buf, 0));
+
+    struct probe_request req;
+    assert_int_=
equal(probe_request_check(&buf, 1000000, 30, &req), PROBE_INVALID);
+
+    =
gc_free(&gc);
+}
diff --git a/tests/unit_tests/openvpn/test_probe=2Eh b/tes=
ts/unit_tests/openvpn/test_probe=2Eh
index 9c4137d=2E=2E941bf99 100644
--- =
a/tests/unit_tests/openvpn/test_probe=2Eh
+++ b/tests/unit_tests/openvpn/te=
st_probe=2Eh
@@ -51,4 +51,22 @@
 
 void test_find_tlv_empty_payload(void **=
state);
 
+void test_probe_request_find(void **state);
+
+void test_probe_r=
equest_find_skips_unknown(void **state);
+
+void test_probe_request_find_re=
jects_unknown_mandatory(void **state);
+
+void test_probe_request_find_miss=
ing(void **state);
+
+void test_probe_request_find_reply_tlv(void **state);=

+
+void test_probe_timestamp_in_window(void **state);
+
+void test_probe_r=
equest_check_valid(void **state);
+
+void test_probe_request_check_stale(vo=
id **state);
+
+void test_probe_request_check_no_request(void **state);
+
 =
#endif

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1742?=
usp=3Demail
To unsubscribe, or for help writing mail filters, visit https:/=
/gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: newpatchs=
et
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Iafa9efc=
1c156974ad9f5752e9de810a8c2f68c30
Gerrit-Change-Number: 1742
Gerrit-PatchSe=
t: 31
Gerrit-Owner: Lev Stipakov <lstipakov@gmail=2Ecom>
Gerrit-Reviewer: A=
rne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Frank Lichtenheld=
 <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: Ralf Lici <ralf@mandelbit=2Ecom=
>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Revi=
ewer: Steffan Karger <steffan@karger=2Eme>
Gerrit-CC: openvpn-devel <openvp=
n-devel@lists=2Esourceforge=2Enet>

--sBWBMTa/hLM=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>uploaded patch set #31</strong> to the change originally created by Lev=
 Stipakov=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/17=
42?usp=3Demail">View Change</a></p><p>The following approvals got outdated =
and were removed:
Code-Review+2 by Steffan Karger</p><pre class=3D"blocks" =
style=3D"font-family: monospace,monospace; white-space: pre-wrap;">probe: A=
dd probe request lookup and the probe-reply decision<br><br>Add the message=
-level helpers a server needs before it can answer a<br>probe: probe_reques=
t_find() picks the probe request TLV out of the<br>payload of a received P_=
CONTROL_V2 message, probe_timestamp_in_window()<br>checks its timestamp aga=
inst the window the wire protocol describes,<br>and probe_request_check() c=
ombines the two and classifies the message<br>as invalid, stale or OK=2E<br=
><br>The request itself is handed back, because the reply has to echo its<b=
r>request_id, which is how a client tells which of its probes a reply<br>an=
swers=2E<br><br>A stale request, one whose timestamp is outside the window,=
 is reported<br>apart from an invalid one rather than dropped here=2E The t=
imestamp is<br>what bounds how long a captured request can be replayed agai=
nst the<br>server, but a client with an unsynchronised clock sends somethin=
g that<br>looks just like a replay, so what to do about it is the caller&#3=
9;s<br>decision: a follow-up answers a few of them per period=2E The width =
of<br>the window is the caller&#39;s too=2E<br><br>These are pure functions=
, covered by unit tests=2E The server packet path<br>uses them in a follow-=
up, which also builds and sends the reply=2E<br><br>Change-Id: Iafa9efc1c15=
6974ad9f5752e9de810a8c2f68c30<br>Signed-off-by: Lev Stipakov &lt;lev@openvp=
n=2Enet&gt;<br>Acked-by: Steffan Karger &lt;steffan@karger=2Eme&gt;<br>Gerr=
it URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1742<br>Message-Id: &lt;=
20261204175538=2E690-1-gert@greenie=2Emuc=2Ede&gt;<br>URL: https://www=2Ema=
il-archive=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/msg42480=2Ehtml<br=
>Signed-off-by: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>---<br>M sr=
c/openvpn/control_msg=2Eh<br>M src/openvpn/probe=2Ec<br>M src/openvpn/probe=
=2Eh<br>M tests/unit_tests/openvpn/test_pkt=2Ec<br>M tests/unit_tests/openv=
pn/test_probe=2Ec<br>M tests/unit_tests/openvpn/test_probe=2Eh<br>6 files c=
hanged, 293 insertions(+), 1 deletion(-)<br><br></pre><pre class=3D"blocks"=
 style=3D"font-family: monospace,monospace; white-space: pre-wrap;">git pul=
l ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/42/1742/31</pre><=
pre style=3D"font-family: monospace,monospace; white-space: pre-wrap;"><spa=
n>diff --git a/src/openvpn/control_msg=2Eh b/src/openvpn/control_msg=2Eh</s=
pan><br><span>index 8ad5530=2E=2Ebf3525f 100644</span><br><span>--- a/src/o=
penvpn/control_msg=2Eh</span><br><span>+++ b/src/openvpn/control_msg=2Eh</s=
pan><br><span>@@ -117,6 +117,10 @@</span><br><span>  * whole sequence is wa=
lked even once the wanted TLV has been found=2E A message</span><br><span> =
 * carrying several mandatory TLVs walks them with ctrl_msg_tlv_next() inst=
ead=2E</span><br><span>  *</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+ * The optional flag is consulted only for the types the caller did =
not ask</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * for: it s=
ays whether a TLV may be ignored when its type is not understood,</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+ * so it carries nothing for =
wanted_type, which is matched on the type alone=2E</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+ *</span><br><span>  * On success value cove=
rs exactly the found TLV&#39;s value bytes; as in</span><br><span>  * ctrl_=
msg_tlv_next(), a header claiming more bytes than payload holds is</span><b=
r><span>  * rejected rather than reported as found=2E payload is consumed a=
s it is read=2E</span><br><span>diff --git a/src/openvpn/probe=2Ec b/src/op=
envpn/probe=2Ec</span><br><span>index 2497b07=2E=2Eb59c654 100644</span><br=
><span>--- a/src/openvpn/probe=2Ec</span><br><span>+++ b/src/openvpn/probe=
=2Ec</span><br><span>@@ -92,3 +92,31 @@</span><br><span>     }</span><br><s=
pan>     return true;</span><br><span> }</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+bool</span><br><span style=3D"color: hsl(120, 100%, 40%);">+probe_request=
_find(struct buffer *payload, struct probe_request *req)</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    struct buffer value;</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    return ctrl_msg_find_tlv(payload, TLV_TYPE_PROB=
E_REQUEST, &amp;value)</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+           &amp;&amp; probe_request_read(&amp;value, req);</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+bool</span><br><span style=3D"color: hsl(120, 100%, 40%);">+probe_time=
stamp_in_window(uint64_t probe_ts, uint64_t now, uint64_t window_secs)</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    /* both clocks are unsigned and eithe=
r may be ahead, so subtract the</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+     * smaller from the larger rather than letting the differen=
ce wrap */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    uint6=
4_t diff =3D (now &gt; probe_ts) ? (now - probe_ts) : (probe_ts - now);</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    return diff &lt;=3D=
 window_secs;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+enum probe_verdict</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+probe_request_check(struct buffer *payloa=
d, uint64_t now, uint64_t window_secs,</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+                    struct probe_request *req)</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    if (!probe_request_find(payload, req))</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+        return PROBE_INVALID;</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    return probe_timestamp_in_window(req-=
&gt;timestamp, now, window_secs) ? PROBE_OK : PROBE_STALE;</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span>diff --git a/src/o=
penvpn/probe=2Eh b/src/openvpn/probe=2Eh</span><br><span>index 6001774=2E=
=2Ef836416 100644</span><br><span>--- a/src/openvpn/probe=2Eh</span><br><sp=
an>+++ b/src/openvpn/probe=2Eh</span><br><span>@@ -138,4 +138,61 @@</span><=
br><span>  */</span><br><span> bool probe_reply_read(struct buffer *buf, st=
ruct probe_reply *r);</span><br><span> </span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+/**</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+ * Find the probe request TLV in the payload of a received P_CONTROL_V2=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * message and pars=
e it=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+ * A TLV of another type is s=
kipped if it is marked optional and rejects the</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+ * whole message if it is not, as ctrl_msg_find=
_tlv() defines=2E payload is</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+ * consumed as it is read=2E</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+ *</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+ * @param payload  the message payload, positioned at the first TLV</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+ * @param req      filled =
with the probe request on success</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+ * @return true if the payload holds exactly one well-formed =
probe request</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ */</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+bool probe_request_fin=
d(struct buffer *payload, struct probe_request *req);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+/**</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
* Is the timestamp of a probe request close enough to our own clock?</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+ * This is how a server bounds the age of=
 the requests it answers, and with it</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+ * for how long a captured request can be replayed agains=
t it=2E The window is</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+ * the caller&#39;s to choose: it has to be wide enough for a client that=
 has no</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * proper cl=
ock synchronisation, so it cannot be tight=2E</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+ * @param probe_ts     the timestamp from the probe request, UNIX =
seconds</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * @param no=
w          the current time, UNIX seconds</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+ * @param window_secs  the largest difference allowed=
, in either direction</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+ * @return true if probe_ts and now are no more than window_secs apart</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+ */</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+bool probe_timestamp_in_window(uint64_=
t probe_ts, uint64_t now, uint64_t window_secs);</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+/** what probe_request_check() made of a received message */</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+enum probe_verdict</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    PROBE_INVALID, /**&lt; it holds no pr=
obe request, so there is nothing to answer */</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    PROBE_STALE,   /**&lt; a probe request, but i=
ts timestamp is outside the window */</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    PROBE_OK,      /**&lt; a probe request whose timestam=
p is inside the window */</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+};</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+/**</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+ * Classify the payload of a received P_CONTRO=
L_V2 message: probe_request_find()</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+ * followed by probe_timestamp_in_window()=2E</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+ * A stale request is reported apart from an invali=
d one rather than folded</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+ * into it, because the two deserve different treatment=2E A replayed =
request and</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * one f=
rom a client with an unsynchronised clock are indistinguishable here, so</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+ * a server that dropp=
ed every stale request would lock that client out=2E What to</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+ * do instead is left to the calle=
r, which also builds the reply=2E</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+ *</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * =
@param payload      the message payload, consumed as it is read</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+ * @param now          the curr=
ent time, UNIX seconds</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+ * @param window_secs  the largest difference allowed, in either directi=
on</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * @param req    =
      filled with the probe request unless the verdict is</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+ *                     PROBE_INVALID,=
 so that a reply can echo its request_id</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+ * @return what the payload turned out to be</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+ */</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+enum probe_verdict probe_request_check(struct=
 buffer *payload, uint64_t now, uint64_t window_secs,</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+                                       st=
ruct probe_request *req);</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+</span><br><span> #endif /* ifndef PROBE_H */</span><br><span>diff --=
git a/tests/unit_tests/openvpn/test_pkt=2Ec b/tests/unit_tests/openvpn/test=
_pkt=2Ec</span><br><span>index 5609c67=2E=2E8aa3e1f 100644</span><br><span>=
--- a/tests/unit_tests/openvpn/test_pkt=2Ec</span><br><span>+++ b/tests/uni=
t_tests/openvpn/test_pkt=2Ec</span><br><span>@@ -856,7 +856,16 @@</span><br=
><span>         cmocka_unit_test(test_find_tlv_skips_optional_after_wanted)=
,</span><br><span>         cmocka_unit_test(test_find_tlv_rejects_unknown_m=
andatory),</span><br><span>         cmocka_unit_test(test_find_tlv_rejects_=
duplicate),</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        cm=
ocka_unit_test(test_find_tlv_empty_payload)</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+        cmocka_unit_test(test_find_tlv_empty_payloa=
d),</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        cmocka_u=
nit_test(test_probe_request_find),</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+        cmocka_unit_test(test_probe_request_find_skips_unkno=
wn),</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        cmocka_=
unit_test(test_probe_request_find_rejects_unknown_mandatory),</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+        cmocka_unit_test(test_pro=
be_request_find_missing),</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+        cmocka_unit_test(test_probe_request_find_reply_tlv),</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+        cmocka_unit_test(tes=
t_probe_timestamp_in_window),</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+        cmocka_unit_test(test_probe_request_check_valid),</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+        cmocka_unit_test(te=
st_probe_request_check_stale),</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+        cmocka_unit_test(test_probe_request_check_no_request)</s=
pan><br><span>     };</span><br><span> </span><br><span>     return cmocka_=
run_group_tests_name(&quot;pkt tests&quot;, tests, NULL, NULL);</span><br><=
span>diff --git a/tests/unit_tests/openvpn/test_probe=2Ec b/tests/unit_test=
s/openvpn/test_probe=2Ec</span><br><span>index 967252c=2E=2E1c6d2c1 100644<=
/span><br><span>--- a/tests/unit_tests/openvpn/test_probe=2Ec</span><br><sp=
an>+++ b/tests/unit_tests/openvpn/test_probe=2Ec</span><br><span>@@ -423,3 =
+423,179 @@</span><br><span> </span><br><span>     gc_free(&amp;gc);</span>=
<br><span> }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+/* A payload of nothing bu=
t a probe request is found, fields and all=2E */</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+void</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+test_probe_request_find(void **state)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    struct gc_arena gc =3D gc_new();</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    struct buffer buf =3D alloc_buf_gc(12=
8, &amp;gc);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    const struct probe_req=
uest in =3D {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
  =2Erequest_id =3D 0xdeadbeefcafef00dULL,</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+        =2Etimestamp =3D 0x1122334455667788ULL,</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+        =2Eflags =3D PRO=
BE_REQUEST_FLAG_PROBE_ONLY,</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    };</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    a=
ssert_true(probe_request_write(&amp;buf, &amp;in));</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    struct probe_request out =3D { 0 };</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    assert_true(probe_request_find(&amp;=
buf, &amp;out));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 assert_true(out=2Erequest_id =3D=3D in=2Erequest_id);</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    assert_true(out=2Etimestamp =3D=3D i=
n=2Etimestamp);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
assert_int_equal(out=2Eflags, in=2Eflags);</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    gc_free(&amp;gc);</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+/* A TLV of another type that i=
s marked optional is skipped, so the request is</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+ * still found behind one=2E */</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+void</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+test_probe_request_find_skips_unknown(void **state=
)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    struct gc_arena gc =3D gc_new();=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct buffer b=
uf =3D alloc_buf_gc(128, &amp;gc);</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
assert_true(ctrl_msg_tlv_write_header(&amp;buf, 0x7ff, true, 4));</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    assert_true(buf_write_u32=
(&amp;buf, 0xcafef00d));</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    const struct probe_request in =3D { =2Etimestamp =3D 42 };</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_true(probe_reque=
st_write(&amp;buf, &amp;in));</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struc=
t probe_request out =3D { 0 };</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    assert_true(probe_request_find(&amp;buf, &amp;out));</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_true(out=2Etimes=
tamp =3D=3D 42);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    gc_free(&amp;gc);<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+/* A TLV we do not know that is not marked optional carri=
es something its</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * =
sender requires us to act on, so the message is rejected whether that TLV</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * comes before or af=
ter the request=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+test_probe_re=
quest_find_rejects_unknown_mandatory(void **state)</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    struct gc_arena gc =3D gc_new();</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    const struct probe_request in =3D { =2Eti=
mestamp =3D 42 };</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct buffer bef=
ore =3D alloc_buf_gc(128, &amp;gc);</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    assert_true(ctrl_msg_tlv_write_header(&amp;before, 0x7f=
f, false, 4));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    a=
ssert_true(buf_write_u32(&amp;before, 0xcafef00d));</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    assert_true(probe_request_write(&amp;=
before, &amp;in));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct buffer af=
ter =3D alloc_buf_gc(128, &amp;gc);</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    assert_true(probe_request_write(&amp;after, &amp;in));<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_true(ctrl=
_msg_tlv_write_header(&amp;after, 0x7ff, false, 4));</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    assert_true(buf_write_u32(&amp;after,=
 0xcafef00d));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct probe_request=
 out =3D { 0 };</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
assert_false(probe_request_find(&amp;before, &amp;out));</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    assert_false(probe_request_find(&a=
mp;after, &amp;out));</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    gc_free(&amp;=
gc);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+/* A payload that holds no probe request at all=2E *=
/</span><br><span style=3D"color: hsl(120, 100%, 40%);">+void</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+test_probe_request_find_missing(v=
oid **state)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct gc_arena gc =
=3D gc_new();</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    st=
ruct buffer buf =3D alloc_buf_gc(128, &amp;gc);</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    assert_true(ctrl_msg_tlv_write_header(&amp;buf, 0x7ff, true, 4=
));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_true(=
buf_write_u32(&amp;buf, 0));</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct=
 probe_request out =3D { 0 };</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    assert_false(probe_request_find(&amp;buf, &amp;out));</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    gc_free(&amp;gc);</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* A p=
robe reply is not a probe request: a server handed one must not answer</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+ * it=2E The reply TLV i=
s mandatory, so it rejects the message rather than</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+ * being skipped=2E */</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+void</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+test_probe_request_find_reply_tlv(void **state)</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    struct gc_arena gc =3D gc_new();</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    struct buffer buf =3D all=
oc_buf_gc(128, &amp;gc);</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    const stru=
ct probe_reply in =3D { =2Erequest_id =3D 42 };</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    assert_true(probe_reply_write(&amp;buf, &am=
p;in));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    struct probe_request out =
=3D { 0 };</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    asser=
t_false(probe_request_find(&amp;buf, &amp;out));</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    gc_free(&amp;gc);</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+/* The window is inclusiv=
e and symmetric: a client clock that is behind is</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+ * treated like one that is ahead=2E */</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+void</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+test_probe_timestamp_in_window(void **st=
ate)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    const uint64_t now =3D 100000=
0;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    const uint64_=
t window =3D 30;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_true(probe_=
timestamp_in_window(now, now, window));</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    assert_true(probe_timestamp_in_window(now - window,=
 now, window));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
assert_true(probe_timestamp_in_window(now + window, now, window));</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    assert_false(probe_times=
tamp_in_window(now - window - 1, now, window));</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    assert_false(probe_timestamp_in_window(now =
+ window + 1, now, window));</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* a t=
imestamp of 0, and one near the end of the range, must not wrap into</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+     * the window */</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_false(probe_ti=
mestamp_in_window(0, now, window));</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    assert_false(probe_timestamp_in_window(UINT64_MAX, now,=
 window));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+/* A well-formed request with a timestamp insi=
de the window=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+test_probe_requ=
est_check_valid(void **state)</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    stru=
ct gc_arena gc =3D gc_new();</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    struct buffer buf =3D alloc_buf_gc(128, &amp;gc);</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    const uint64_t now =3D 1000000;</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    const struct probe_request in =
=3D { =2Erequest_id =3D 1, =2Etimestamp =3D now };</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    assert_true(probe_request_write(&amp;buf=
, &amp;in));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    struct probe_request r=
eq =3D { 0 };</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    as=
sert_int_equal(probe_request_check(&amp;buf, now, 30, &amp;req), PROBE_OK);=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_true(req=
=2Erequest_id =3D=3D 1);</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    gc_free(&a=
mp;gc);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+/* One whose timestamp is outside it is stale rat=
her than invalid, and is</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+ * still handed back so that the caller can answer it if it decides to=
=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+void</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+test_probe_request_check_sta=
le(void **state)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct gc_arena g=
c =3D gc_new();</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
struct buffer buf =3D alloc_buf_gc(128, &amp;gc);</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    const uint64_t now =3D 1000000;</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    const struct probe_request in =3D { =2Ereque=
st_id =3D 7, =2Etimestamp =3D now - 1000 };</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    assert_true(probe_request_write(&amp;buf, &amp;=
in));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    struct probe_request req =3D =
{ 0 };</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_in=
t_equal(probe_request_check(&amp;buf, now, 30, &amp;req), PROBE_STALE);</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_true(req=2Er=
equest_id =3D=3D 7);</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    gc_free(&amp;g=
c);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+/* A payload with no request in it has nothing to ans=
wer=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+void</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+test_probe_request_check_=
no_request(void **state)</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct gc=
_arena gc =3D gc_new();</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    struct buffer buf =3D alloc_buf_gc(128, &amp;gc);</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    assert_true(ctrl_msg_tlv_write_header(&amp;buf, 0x7f=
f, true, 4));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    as=
sert_true(buf_write_u32(&amp;buf, 0));</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    struct probe_request req;</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    assert_int_equal(probe_request_check(&amp;buf, 1000000, 30, &=
amp;req), PROBE_INVALID);</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    gc_free(&=
amp;gc);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br=
><span>diff --git a/tests/unit_tests/openvpn/test_probe=2Eh b/tests/unit_te=
sts/openvpn/test_probe=2Eh</span><br><span>index 9c4137d=2E=2E941bf99 10064=
4</span><br><span>--- a/tests/unit_tests/openvpn/test_probe=2Eh</span><br><=
span>+++ b/tests/unit_tests/openvpn/test_probe=2Eh</span><br><span>@@ -51,4=
 +51,22 @@</span><br><span> </span><br><span> void test_find_tlv_empty_payl=
oad(void **state);</span><br><span> </span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+void test_probe_request_find(void **state);</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+void test_probe_request_find_skips_unknown(void **sta=
te);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+void test_probe_request_find_rejec=
ts_unknown_mandatory(void **state);</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+voi=
d test_probe_request_find_missing(void **state);</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+void test_probe_request_find_reply_tlv(void **state);</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+void test_probe_timestamp_in_window(void **state);=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+void test_probe_request_check_valid(vo=
id **state);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+void test_probe_request_ch=
eck_stale(void **state);</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+void test_prob=
e_request_check_no_request(void **state);</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+</span><br><span> #endif</span><br></pre><p>To view, =
visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1742?usp=3Demai=
l">change 1742</a>=2E To unsubscribe, or for help writing mail filters, vis=
it <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings=
</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><di=
v itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"=
><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/=
1742?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div><=
/div>

<div style=3D"display:none"> Gerrit-MessageType: newpatchset </div>
=
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"d=
isplay:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Ger=
rit-Change-Id: Iafa9efc1c156974ad9f5752e9de810a8c2f68c30 </div>
<div style=
=3D"display:none"> Gerrit-Change-Number: 1742 </div>
<div style=3D"display:=
none"> Gerrit-PatchSet: 31 </div>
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
<div style=3D"display:none"> Gerrit-Reviewer: Steffan Karger &lt;steffan@=
karger=2Eme&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-deve=
l &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>

</body></html>
--sBWBMTa/hLM=--


--===============6833116174284564378==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============6833116174284564378==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============6833116174284564378==--

