Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3C75606A323
	for <openvpn-devel@archiver.kernel.org>; Wed,  2 Dec 2026 17:25:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=KLGAvWbM;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=S7HOeaOG;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=QMsxEWTJ;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=KMYjeWCj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=tIHHiD4vg8BuugcAY1wJwNmOqemQcnZ62BVunjeZw2E=; b=KLGAvWbMcEKX+kf3+Qhb87zz8w
	5pJpqdnu9x+jNDUHg5kwOrz+LSc+l6/5piGW8T1g/rAvLfpszZkzd2eSL8rVKR+3sBnoCoORzualL
	Xx+nBz42ZChKv4i3Kcc+NXvC3pF9GMd72fXH3tuZLMZboMcVnYjg9ePRDeUhqlgq6Lpw=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xYo5T-000000002H1-35mX;
	Wed, 02 Dec 2026 17:25:47 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xYo5R-000000002Gu-2zv6
 for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 17:25:45 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=QO0/ZA/q/PDSLsS2rC6TW50e9Jj0C0q6yHpXLSNbrjM=; b=S7HOeaOGQn/Fd4eaRo8I0OYjpd
 uy+gUaF9UxN7DOcvQ7HujlLUzPWfn0zH66bAMQzEgO5W+kgP81HDe0h08r9FWOM8UIX0o87PTnTwr
 f9PXQdbzlRj8JfuHnKHdBgOkozMOAknnekJpK5EZ4rOwfFFxsaZjRq/wX3YjQx3U51UA=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=QO0/ZA/q/PDSLsS2rC6TW50e9Jj0C0q6yHpXLSNbrjM=; b=QMsxEWTJiNI6Gh3/sKuiUSN2Bx
 +tbvrb4nCSIbCmUPwbBp933uuLTq158yr6h1YmVrKBw53bO3A7tcayVf1GSPlJaJOihGQiuiySxah
 bV5/Zuie+wdJHTf+I2UOtZX5WyE8g9+uR19Ez+Abahk9YN0tLky1qvGbkBt45gt1pXyI=;
Received: from mail-wm1-f52.google.com ([209.85.128.52])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xYo5N-000000001B2-2ll5 for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 17:25:45 +0000
Received: by mail-wm1-f52.google.com with SMTP id
 5b1f17b1804b1-4a1fbd52ab6so93918405e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 02 Dec 2026 09:25:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796232335; x=1796837135; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=QO0/ZA/q/PDSLsS2rC6TW50e9Jj0C0q6yHpXLSNbrjM=;
 b=KMYjeWCjXv9B2+f1PJ0hnvXE1zFwp1IbPzPH1QBNpZes2r8mCMWIekcdfO54QJA6NE
 zIKvtUZlfnyQnSg4kF+ytfrtRxDQZrJ8KCQbT2grp61VezK8GsLb7s0TaFztKcXwACxa
 wWznFV4c33d4AqZxUKC2uFvl7XglL+eovHPRO+/bTfJMpMHOeXVj6q2WQu227GjiwvVZ
 G4rqrxj18lOMmk8zfN3dV6K0a8V4hcMiFYRVcZX2orDctUGiOWlWvuFABaPB1KZp8AN+
 6RMsaxqw6PrnhhIHnEHvhWUr8R14GkHNEuYSKRsjDIWdomgqzk/G2Cp3lMaU4PED9aQJ
 /oyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796232335; x=1796837135;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=QO0/ZA/q/PDSLsS2rC6TW50e9Jj0C0q6yHpXLSNbrjM=;
 b=0nsH8mwJmrsv8iZoleJq1TuZMmyuta8PsE6cX84B8ieGUcKPeR6+d/BrbapHVXF2w/
 Gggeo1wn+05UIwVY5O8UlcCvtdSPZvUFDRsP4y6LhpHaNq5bEfccFx/B70cAW1V6gI37
 x31vwZQayBLXJDBPc/aTu9U/3uzvaX5wdyfsK4JJYrfs5+A2Jm20nWa8KOOI1URK8i5v
 n+aLwxTqyQkuYA5kUxQLFQrazStwKrc5iiNFyIMCavnnEEY8CAgm8MBn5Y36c3Napcjn
 SmH2jYzYUJeFCp6Mkk46s2pjqH5VZXkMvgLO9tIqJLsQBDFUSMFoi3rYh1iQIAtTQCg4
 njiw==
X-Gm-Message-State: APuU4Z/aTomSmHXk4rHHM2Q5e1GGV8MRXQKkvX2aBKnI+gpmGtvvv8z+
 QWMKaxB6GeNGpGjXDJ2vI1QtWVcbdPWXNpsXApXJ/ejVUf1s2loH4Xq1NjWtZ4Ya4huWtA4prAO
 xuhFM8LiGJecWMUrH03b/ZlXRTNkNyeqcQCtGfuob7s62hVRyAAfHV9DWYX8iKuirvJZd
X-Gm-Gg: AZFdTZfx0bQqlcVxz43GYcYvPBThO7J/PjTeSetk20czgbpz71UbSghGpZQJFJ60+1S
 FFCmqzvZTmdxuAuy8sFGfdJtQEi/7k4fuIyCP/1/umMN4dZpZGsZT6G+BFFN7AAjk89ZKmtDJBn
 TK0HIKUTmpv0Ce3QO6Ec9v++yTsu9b3657Pjt2F+SOA3Zy6JLmQw/E5w7/OfJPfjze6/pcvnzF9
 UUJg/fwIRbXTUdHOBJHWvndYrr4cmqIJ0efbKMjtc2Z9sW7d0WbEvdGBnkwvCVKtaIxeCMTgzvD
 8fOl5b14v1+Br1wZZeGeO8hkVD3ZeWCEsDVzfxj7PY8yH+wNsi6Edv3RlZ/L34S2NEWPjQJe9/6
 YjWietW0Rq96qcAPsL55ThKLLBE5/PZsxiCXjdd1FWOeMkZ9+Jnxr5Jclu6fhwMAVm1ke6KAoRx
 DJHOvUreYrIjk33XnAW61fbaZBW4fBvMcCwvZ7aQAI1fEZLmfe0EXnvOw//IyYj14CwbOmYi+Ae
 mrhvJmmSat8b2ngUSXxjBLlh5a7/EVzFqJeAyCcIBVyLEnZZC+imxMo566tvjolCtEq+mFyuYx6
 JD+Dv9BxKBm3HzTaIYxXXTqy2m/1hSHKeCSqsgTXsOOm1kKoae2CovJxCgBggcAMxsz+hnBzdBV
 aGrop+fSAhsLoXpjOwy4kLGYcN+Pql3wS/C4dUd2fWxlG3OCSSdjb9C5sTQbK1Qe+/aUp5smjfO
 gpFy0561oYGBSgFA==
X-Received: by 2002:a05:600c:5493:b0:4a2:8c5:5e5 with SMTP id
 5b1f17b1804b1-4bb8881c734mr894564955e9.7.1796232334190; 
 Wed, 02 Dec 2026 09:25:34 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab65cb42absm77447727f8f.1.2026.12.02.09.25.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 09:25:33 -0800 (PST)
X-Google-Original-From: "Lev Stipakov (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 2 Dec 2026 17:25:31 +0000
To: Ralf Lici <ralf@mandelbit.com>,
 =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>,
 Steffan Karger <steffan@karger.me>,
 Arne Schwabe <arne-openvpn@rfc2549.org>,
 Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 29
X-Gerrit-Change-Id: Iafa9efc1c156974ad9f5752e9de810a8c2f68c30
X-Gerrit-Change-Number: 1742
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/1742?usp=email>
X-Gerrit-Commit: d7915cb3c15028aed5725588d72556482fe6c4d6
In-Reply-To: <gerrit.1782719911000.Iafa9efc1c156974ad9f5752e9de810a8c2f68c30@gerrit.openvpn.net>
References: <gerrit.1782719911000.Iafa9efc1c156974ad9f5752e9de810a8c2f68c30@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzgyNzE5OTExMDAwLklhZmE5ZWZjMWMxNTY5NzRhZDlmNTc1MmU5ZGU4MTBhOGMyZjY4YzMwQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <3ab1e185c87e4f4912e9e4c1a86801bdb06274ea-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xYo5N-000000001B2-2ll5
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
Content-Type: multipart/mixed; boundary="===============4157021161496863190=="
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============4157021161496863190==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="69a+wsKeFnQ="; charset=UTF-8

--69a+wsKeFnQ=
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

to look at the new patch set (#29)=2E

The fo=
llowing approvals got outdated and were removed:
Code-Review+1 by Ralf Lici=
, Code-Review+1 by R=C4=83zvan Cojocaru, Code-Review-1 by Steffan Karger


=
Change subject: probe: Add probe request lookup and the probe-reply decisio=
n
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

probe: Add=
 probe request lookup and the probe-reply decision

Add the message-level h=
elpers a server needs before it can answer a
probe: probe_request_find() pi=
cks the probe request TLV out of the
payload of a received P_CONTROL_V2 mes=
sage, probe_timestamp_in_window()
checks its timestamp against the window t=
he wire protocol describes,
and probe_request_check() combines the two and =
classifies the message
as invalid, stale or OK=2E

The request itself is ha=
nded back, because the reply has to echo its
request_id, which is how a cli=
ent tells which of its probes a reply
answers=2E

A stale request, one whos=
e timestamp is outside the window, is reported
apart from an invalid one ra=
ther than dropped here=2E The timestamp is
what bounds how long a captured =
request can be replayed against the
server, but a client with an unsynchron=
ised clock sends something that
looks just like a replay, so what to do abo=
ut it is the caller's
decision: a follow-up answers a few of them per perio=
d=2E The width of
the window is the caller's too; a follow-up passes --hand=
-window on the
server path=2E

These are pure functions, covered by unit te=
sts=2E The server packet path
uses them in a follow-up, which also builds a=
nd sends the reply=2E

Change-Id: Iafa9efc1c156974ad9f5752e9de810a8c2f68c30=

Signed-off-by: Lev Stipakov <lev@openvpn=2Enet>
---
M src/openvpn/control_=
msg=2Eh
M src/openvpn/probe=2Ec
M src/openvpn/probe=2Eh
M tests/unit_tests/=
openvpn/test_pkt=2Ec
M tests/unit_tests/openvpn/test_probe=2Ec
M tests/unit=
_tests/openvpn/test_probe=2Eh
6 files changed, 293 insertions(+), 1 deletio=
n(-)


  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/4=
2/1742/29

diff --git a/src/openvpn/control_msg=2Eh b/src/openvpn/control_m=
sg=2Eh
index 8ad5530=2E=2Ebf3525f 100644
--- a/src/openvpn/control_msg=2Eh
=
+++ b/src/openvpn/control_msg=2Eh
@@ -117,6 +117,10 @@
  * whole sequence i=
s walked even once the wanted TLV has been found=2E A message
  * carrying =
several mandatory TLVs walks them with ctrl_msg_tlv_next() instead=2E
  *
+=
 * The optional flag is consulted only for the types the caller did not ask=

+ * for: it says whether a TLV may be ignored when its type is not underst=
ood,
+ * so it carries nothing for wanted_type, which is matched on the typ=
e alone=2E
+ *
  * On success value covers exactly the found TLV's value by=
tes; as in
  * ctrl_msg_tlv_next(), a header claiming more bytes than paylo=
ad holds is
  * rejected rather than reported as found=2E payload is consum=
ed as it is read=2E
diff --git a/src/openvpn/probe=2Ec b/src/openvpn/probe=
=2Ec
index 2497b07=2E=2Eb59c654 100644
--- a/src/openvpn/probe=2Ec
+++ b/sr=
c/openvpn/probe=2Ec
@@ -92,3 +92,31 @@
     }
     return true;
 }
+
+bool
=
+probe_request_find(struct buffer *payload, struct probe_request *req)
+{
+=
    struct buffer value;
+    return ctrl_msg_find_tlv(payload, TLV_TYPE_PR=
OBE_REQUEST, &value)
+           && probe_request_read(&value, req);
+}
+
+=
bool
+probe_timestamp_in_window(uint64_t probe_ts, uint64_t now, uint64_t w=
indow_secs)
+{
+    /* both clocks are unsigned and either may be ahead, so=
 subtract the
+     * smaller from the larger rather than letting the diffe=
rence wrap */
+    uint64_t diff =3D (now > probe_ts) ? (now - probe_ts) : =
(probe_ts - now);
+    return diff <=3D window_secs;
+}
+
+enum probe_verdi=
ct
+probe_request_check(struct buffer *payload, uint64_t now, uint64_t wind=
ow_secs,
+                    struct probe_request *req)
+{
+    if (!probe=
_request_find(payload, req))
+    {
+        return PROBE_INVALID;
+    }
+=
    return probe_timestamp_in_window(req->timestamp, now, window_secs) ? PR=
OBE_OK : PROBE_STALE;
+}
diff --git a/src/openvpn/probe=2Eh b/src/openvpn/p=
robe=2Eh
index 6001774=2E=2Ef836416 100644
--- a/src/openvpn/probe=2Eh
+++ =
b/src/openvpn/probe=2Eh
@@ -138,4 +138,61 @@
  */
 bool probe_reply_read(st=
ruct buffer *buf, struct probe_reply *r);
 
+/**
+ * Find the probe request=
 TLV in the payload of a received P_CONTROL_V2
+ * message and parse it=2E
=
+ *
+ * A TLV of another type is skipped if it is marked optional and rejec=
ts the
+ * whole message if it is not, as ctrl_msg_find_tlv() defines=2E pa=
yload is
+ * consumed as it is read=2E
+ *
+ * @param payload  the message =
payload, positioned at the first TLV
+ * @param req      filled with the pr=
obe request on success
+ * @return true if the payload holds exactly one we=
ll-formed probe request
+ */
+bool probe_request_find(struct buffer *payloa=
d, struct probe_request *req);
+
+/**
+ * Is the timestamp of a probe reque=
st close enough to our own clock?
+ *
+ * This is how a server bounds the a=
ge of the requests it answers, and with it
+ * for how long a captured requ=
est can be replayed against it=2E The window is
+ * the caller's to choose:=
 it has to be wide enough for a client that has no
+ * proper clock synchro=
nisation, so it cannot be tight=2E
+ *
+ * @param probe_ts     the timestam=
p from the probe request, UNIX seconds
+ * @param now          the current =
time, UNIX seconds
+ * @param window_secs  the largest difference allowed, =
in either direction
+ * @return true if probe_ts and now are no more than w=
indow_secs apart
+ */
+bool probe_timestamp_in_window(uint64_t probe_ts, ui=
nt64_t now, uint64_t window_secs);
+
+/** what probe_request_check() made o=
f a received message */
+enum probe_verdict
+{
+    PROBE_INVALID, /**< it =
holds no probe request, so there is nothing to answer */
+    PROBE_STALE, =
  /**< a probe request, but its timestamp is outside the window */
+    PRO=
BE_OK,      /**< a probe request whose timestamp is inside the window */
+}=
;
+
+/**
+ * Classify the payload of a received P_CONTROL_V2 message: probe=
_request_find()
+ * followed by probe_timestamp_in_window()=2E
+ *
+ * A st=
ale request is reported apart from an invalid one rather than folded
+ * in=
to it, because the two deserve different treatment=2E A replayed request an=
d
+ * one from a client with an unsynchronised clock are indistinguishable =
here, so
+ * a server that dropped every stale request would lock that clie=
nt out=2E What to
+ * do instead is left to the caller, which also builds t=
he reply=2E
+ *
+ * @param payload      the message payload, consumed as it=
 is read
+ * @param now          the current time, UNIX seconds
+ * @param =
window_secs  the largest difference allowed, in either direction
+ * @param=
 req          filled with the probe request unless the verdict is
+ *      =
               PROBE_INVALID, so that a reply can echo its request_id
+ * @=
return what the payload turned out to be
+ */
+enum probe_verdict probe_req=
uest_check(struct buffer *payload, uint64_t now, uint64_t window_secs,
+   =
                                    struct probe_request *req);
+
 #endif /=
* ifndef PROBE_H */
diff --git a/tests/unit_tests/openvpn/test_pkt=2Ec b/te=
sts/unit_tests/openvpn/test_pkt=2Ec
index 5609c67=2E=2E8aa3e1f 100644
--- a=
/tests/unit_tests/openvpn/test_pkt=2Ec
+++ b/tests/unit_tests/openvpn/test_=
pkt=2Ec
@@ -856,7 +856,16 @@
         cmocka_unit_test(test_find_tlv_skips_=
optional_after_wanted),
         cmocka_unit_test(test_find_tlv_rejects_unk=
nown_mandatory),
         cmocka_unit_test(test_find_tlv_rejects_duplicate)=
,
-        cmocka_unit_test(test_find_tlv_empty_payload)
+        cmocka_un=
it_test(test_find_tlv_empty_payload),
+        cmocka_unit_test(test_probe_=
request_find),
+        cmocka_unit_test(test_probe_request_find_skips_unkn=
own),
+        cmocka_unit_test(test_probe_request_find_rejects_unknown_man=
datory),
+        cmocka_unit_test(test_probe_request_find_missing),
+     =
   cmocka_unit_test(test_probe_request_find_reply_tlv),
+        cmocka_uni=
t_test(test_probe_timestamp_in_window),
+        cmocka_unit_test(test_prob=
e_request_check_valid),
+        cmocka_unit_test(test_probe_request_check_=
stale),
+        cmocka_unit_test(test_probe_request_check_no_request)
    =
 };
 
     return cmocka_run_group_tests_name("pkt tests", tests, NULL, NUL=
L);
diff --git a/tests/unit_tests/openvpn/test_probe=2Ec b/tests/unit_tests=
/openvpn/test_probe=2Ec
index 967252c=2E=2E1c6d2c1 100644
--- a/tests/unit_=
tests/openvpn/test_probe=2Ec
+++ b/tests/unit_tests/openvpn/test_probe=2Ec
=
@@ -423,3 +423,179 @@
 
     gc_free(&gc);
 }
+
+/* A payload of nothing bu=
t a probe request is found, fields and all=2E */
+void
+test_probe_request_=
find(void **state)
+{
+    struct gc_arena gc =3D gc_new();
+    struct buf=
fer buf =3D alloc_buf_gc(128, &gc);
+
+    const struct probe_request in =
=3D {
+        =2Erequest_id =3D 0xdeadbeefcafef00dULL,
+        =2Etimesta=
mp =3D 0x1122334455667788ULL,
+        =2Eflags =3D PROBE_REQUEST_FLAG_PROB=
E_ONLY,
+    };
+    assert_true(probe_request_write(&buf, &in));
+
+    st=
ruct probe_request out =3D { 0 };
+    assert_true(probe_request_find(&buf,=
 &out));
+    assert_true(out=2Erequest_id =3D=3D in=2Erequest_id);
+    as=
sert_true(out=2Etimestamp =3D=3D in=2Etimestamp);
+    assert_int_equal(out=
=2Eflags, in=2Eflags);
+
+    gc_free(&gc);
+}
+
+/* A TLV of another type =
that is marked optional is skipped, so the request is
+ * still found behin=
d one=2E */
+void
+test_probe_request_find_skips_unknown(void **state)
+{
+=
    struct gc_arena gc =3D gc_new();
+    struct buffer buf =3D alloc_buf_g=
c(128, &gc);
+
+    assert_true(ctrl_msg_tlv_write_header(&buf, 0x7ff, true=
, 4));
+    assert_true(buf_write_u32(&buf, 0xcafef00d));
+    const struct=
 probe_request in =3D { =2Etimestamp =3D 42 };
+    assert_true(probe_reque=
st_write(&buf, &in));
+
+    struct probe_request out =3D { 0 };
+    asser=
t_true(probe_request_find(&buf, &out));
+    assert_true(out=2Etimestamp =
=3D=3D 42);
+
+    gc_free(&gc);
+}
+
+/* A TLV we do not know that is not =
marked optional carries something its
+ * sender requires us to act on, so =
the message is rejected whether that TLV
+ * comes before or after the requ=
est=2E */
+void
+test_probe_request_find_rejects_unknown_mandatory(void **s=
tate)
+{
+    struct gc_arena gc =3D gc_new();
+    const struct probe_requ=
est in =3D { =2Etimestamp =3D 42 };
+
+    struct buffer before =3D alloc_b=
uf_gc(128, &gc);
+    assert_true(ctrl_msg_tlv_write_header(&before, 0x7ff,=
 false, 4));
+    assert_true(buf_write_u32(&before, 0xcafef00d));
+    ass=
ert_true(probe_request_write(&before, &in));
+
+    struct buffer after =3D=
 alloc_buf_gc(128, &gc);
+    assert_true(probe_request_write(&after, &in))=
;
+    assert_true(ctrl_msg_tlv_write_header(&after, 0x7ff, false, 4));
+  =
  assert_true(buf_write_u32(&after, 0xcafef00d));
+
+    struct probe_reque=
st out =3D { 0 };
+    assert_false(probe_request_find(&before, &out));
+  =
  assert_false(probe_request_find(&after, &out));
+
+    gc_free(&gc);
+}
+=

+/* A payload that holds no probe request at all=2E */
+void
+test_probe_r=
equest_find_missing(void **state)
+{
+    struct gc_arena gc =3D gc_new();
=
+    struct buffer buf =3D alloc_buf_gc(128, &gc);
+
+    assert_true(ctrl_=
msg_tlv_write_header(&buf, 0x7ff, true, 4));
+    assert_true(buf_write_u32=
(&buf, 0));
+
+    struct probe_request out =3D { 0 };
+    assert_false(pr=
obe_request_find(&buf, &out));
+
+    gc_free(&gc);
+}
+
+/* A probe reply =
is not a probe request: a server handed one must not answer
+ * it=2E The r=
eply TLV is mandatory, so it rejects the message rather than
+ * being skip=
ped=2E */
+void
+test_probe_request_find_reply_tlv(void **state)
+{
+    st=
ruct gc_arena gc =3D gc_new();
+    struct buffer buf =3D alloc_buf_gc(128,=
 &gc);
+
+    const struct probe_reply in =3D { =2Erequest_id =3D 42 };
+  =
  assert_true(probe_reply_write(&buf, &in));
+
+    struct probe_request ou=
t =3D { 0 };
+    assert_false(probe_request_find(&buf, &out));
+
+    gc_f=
ree(&gc);
+}
+
+/* The window is inclusive and symmetric: a client clock th=
at is behind is
+ * treated like one that is ahead=2E */
+void
+test_probe_=
timestamp_in_window(void **state)
+{
+    const uint64_t now =3D 1000000;
+=
    const uint64_t window =3D 30;
+
+    assert_true(probe_timestamp_in_win=
dow(now, now, window));
+    assert_true(probe_timestamp_in_window(now - wi=
ndow, now, window));
+    assert_true(probe_timestamp_in_window(now + windo=
w, now, window));
+    assert_false(probe_timestamp_in_window(now - window =
- 1, now, window));
+    assert_false(probe_timestamp_in_window(now + windo=
w + 1, now, window));
+
+    /* a timestamp of 0, and one near the end of t=
he range, must not wrap into
+     * the window */
+    assert_false(probe_=
timestamp_in_window(0, now, window));
+    assert_false(probe_timestamp_in_=
window(UINT64_MAX, now, window));
+}
+
+/* A well-formed request with a tim=
estamp inside the window=2E */
+void
+test_probe_request_check_valid(void *=
*state)
+{
+    struct gc_arena gc =3D gc_new();
+    struct buffer buf =3D=
 alloc_buf_gc(128, &gc);
+
+    const uint64_t now =3D 1000000;
+    const =
struct probe_request in =3D { =2Erequest_id =3D 1, =2Etimestamp =3D now };
=
+    assert_true(probe_request_write(&buf, &in));
+
+    struct probe_reque=
st req =3D { 0 };
+    assert_int_equal(probe_request_check(&buf, now, 30, =
&req), PROBE_OK);
+    assert_true(req=2Erequest_id =3D=3D 1);
+
+    gc_fr=
ee(&gc);
+}
+
+/* One whose timestamp is outside it is stale rather than in=
valid, and is
+ * still handed back so that the caller can answer it if it =
decides to=2E */
+void
+test_probe_request_check_stale(void **state)
+{
+  =
  struct gc_arena gc =3D gc_new();
+    struct buffer buf =3D alloc_buf_gc(=
128, &gc);
+
+    const uint64_t now =3D 1000000;
+    const struct probe_r=
equest in =3D { =2Erequest_id =3D 7, =2Etimestamp =3D now - 1000 };
+    as=
sert_true(probe_request_write(&buf, &in));
+
+    struct probe_request req =
=3D { 0 };
+    assert_int_equal(probe_request_check(&buf, now, 30, &req), =
PROBE_STALE);
+    assert_true(req=2Erequest_id =3D=3D 7);
+
+    gc_free(&=
gc);
+}
+
+/* A payload with no request in it has nothing to answer=2E */
+=
void
+test_probe_request_check_no_request(void **state)
+{
+    struct gc_a=
rena gc =3D gc_new();
+    struct buffer buf =3D alloc_buf_gc(128, &gc);
+
=
+    assert_true(ctrl_msg_tlv_write_header(&buf, 0x7ff, true, 4));
+    ass=
ert_true(buf_write_u32(&buf, 0));
+
+    struct probe_request req;
+    ass=
ert_int_equal(probe_request_check(&buf, 1000000, 30, &req), PROBE_INVALID);=

+
+    gc_free(&gc);
+}
diff --git a/tests/unit_tests/openvpn/test_probe=
=2Eh b/tests/unit_tests/openvpn/test_probe=2Eh
index 9c4137d=2E=2E941bf99 1=
00644
--- a/tests/unit_tests/openvpn/test_probe=2Eh
+++ b/tests/unit_tests/=
openvpn/test_probe=2Eh
@@ -51,4 +51,22 @@
 
 void test_find_tlv_empty_paylo=
ad(void **state);
 
+void test_probe_request_find(void **state);
+
+void te=
st_probe_request_find_skips_unknown(void **state);
+
+void test_probe_reque=
st_find_rejects_unknown_mandatory(void **state);
+
+void test_probe_request=
_find_missing(void **state);
+
+void test_probe_request_find_reply_tlv(void=
 **state);
+
+void test_probe_timestamp_in_window(void **state);
+
+void te=
st_probe_request_check_valid(void **state);
+
+void test_probe_request_chec=
k_stale(void **state);
+
+void test_probe_request_check_no_request(void **s=
tate);
+
 #endif

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openv=
pn/+/1742?usp=3Demail
To unsubscribe, or for help writing mail filters, vis=
it https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType:=
 newpatchset
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id=
: Iafa9efc1c156974ad9f5752e9de810a8c2f68c30
Gerrit-Change-Number: 1742
Gerr=
it-PatchSet: 29
Gerrit-Owner: Lev Stipakov <lstipakov@gmail=2Ecom>
Gerrit-R=
eviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Frank L=
ichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: Ralf Lici <ralf@mande=
lbit=2Ecom>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
G=
errit-Reviewer: Steffan Karger <steffan@karger=2Eme>
Gerrit-CC: openvpn-dev=
el <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Ralf Lici <r=
alf@mandelbit=2Ecom>
Gerrit-Attention: Lev Stipakov <lstipakov@gmail=2Ecom>=

Gerrit-Attention: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Atte=
ntion: Steffan Karger <steffan@karger=2Eme>
Gerrit-Attention: Frank Lichten=
held <frank@lichtenheld=2Ecom>

--69a+wsKeFnQ=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Frank Lichtenheld, Lev Stipakov, Ralf Lici, R=C4=83zv=
an Cojocaru, Steffan Karger=2E </p>
<p>Lev Stipakov <strong>uploaded patch =
set #29</strong> to this change=2E</p><p><a href=3D"https://gerrit=2Eopenvp=
n=2Enet/c/openvpn/+/1742?usp=3Demail">View Change</a></p><p>The following a=
pprovals got outdated and were removed:
Code-Review+1 by Ralf Lici, Code-Re=
view+1 by R=C4=83zvan Cojocaru, Code-Review-1 by Steffan Karger</p><pre cla=
ss=3D"blocks" style=3D"font-family: monospace,monospace; white-space: pre-w=
rap;">probe: Add probe request lookup and the probe-reply decision<br><br>A=
dd the message-level helpers a server needs before it can answer a<br>probe=
: probe_request_find() picks the probe request TLV out of the<br>payload of=
 a received P_CONTROL_V2 message, probe_timestamp_in_window()<br>checks its=
 timestamp against the window the wire protocol describes,<br>and probe_req=
uest_check() combines the two and classifies the message<br>as invalid, sta=
le or OK=2E<br><br>The request itself is handed back, because the reply has=
 to echo its<br>request_id, which is how a client tells which of its probes=
 a reply<br>answers=2E<br><br>A stale request, one whose timestamp is outsi=
de the window, is reported<br>apart from an invalid one rather than dropped=
 here=2E The timestamp is<br>what bounds how long a captured request can be=
 replayed against the<br>server, but a client with an unsynchronised clock =
sends something that<br>looks just like a replay, so what to do about it is=
 the caller&#39;s<br>decision: a follow-up answers a few of them per period=
=2E The width of<br>the window is the caller&#39;s too; a follow-up passes =
--hand-window on the<br>server path=2E<br><br>These are pure functions, cov=
ered by unit tests=2E The server packet path<br>uses them in a follow-up, w=
hich also builds and sends the reply=2E<br><br>Change-Id: Iafa9efc1c156974a=
d9f5752e9de810a8c2f68c30<br>Signed-off-by: Lev Stipakov &lt;lev@openvpn=2En=
et&gt;<br>---<br>M src/openvpn/control_msg=2Eh<br>M src/openvpn/probe=2Ec<b=
r>M src/openvpn/probe=2Eh<br>M tests/unit_tests/openvpn/test_pkt=2Ec<br>M t=
ests/unit_tests/openvpn/test_probe=2Ec<br>M tests/unit_tests/openvpn/test_p=
robe=2Eh<br>6 files changed, 293 insertions(+), 1 deletion(-)<br><br></pre>=
<pre class=3D"blocks" style=3D"font-family: monospace,monospace; white-spac=
e: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/chan=
ges/42/1742/29</pre><pre style=3D"font-family: monospace,monospace; white-s=
pace: pre-wrap;"><span>diff --git a/src/openvpn/control_msg=2Eh b/src/openv=
pn/control_msg=2Eh</span><br><span>index 8ad5530=2E=2Ebf3525f 100644</span>=
<br><span>--- a/src/openvpn/control_msg=2Eh</span><br><span>+++ b/src/openv=
pn/control_msg=2Eh</span><br><span>@@ -117,6 +117,10 @@</span><br><span>  *=
 whole sequence is walked even once the wanted TLV has been found=2E A mess=
age</span><br><span>  * carrying several mandatory TLVs walks them with ctr=
l_msg_tlv_next() instead=2E</span><br><span>  *</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+ * The optional flag is consulted only for the =
types the caller did not ask</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+ * for: it says whether a TLV may be ignored when its type is not =
understood,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * so it=
 carries nothing for wanted_type, which is matched on the type alone=2E</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span>  * =
On success value covers exactly the found TLV&#39;s value bytes; as in</spa=
n><br><span>  * ctrl_msg_tlv_next(), a header claiming more bytes than payl=
oad holds is</span><br><span>  * rejected rather than reported as found=2E =
payload is consumed as it is read=2E</span><br><span>diff --git a/src/openv=
pn/probe=2Ec b/src/openvpn/probe=2Ec</span><br><span>index 2497b07=2E=2Eb59=
c654 100644</span><br><span>--- a/src/openvpn/probe=2Ec</span><br><span>+++=
 b/src/openvpn/probe=2Ec</span><br><span>@@ -92,3 +92,31 @@</span><br><span=
>     }</span><br><span>     return true;</span><br><span> }</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+bool</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+probe_request_find(struct buffer *payload, struct probe_request *req=
)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    struct buffer value;</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    return ctrl_msg_find_tlv(pa=
yload, TLV_TYPE_PROBE_REQUEST, &amp;value)</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+           &amp;&amp; probe_request_read(&amp;value,=
 req);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+bool</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+probe_timestamp_in_window(uint64_t probe_ts, uint64_t now, uint64=
_t window_secs)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* both clocks are=
 unsigned and either may be ahead, so subtract the</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+     * smaller from the larger rather than l=
etting the difference wrap */</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    uint64_t diff =3D (now &gt; probe_ts) ? (now - probe_ts) : (p=
robe_ts - now);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
return diff &lt;=3D window_secs;</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+enum probe_verdict</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+probe_request_check(struc=
t buffer *payload, uint64_t now, uint64_t window_secs,</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+                    struct probe_request=
 *req)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    if (!probe_request_find(pay=
load, req))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+        return PROBE_I=
NVALID;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    return probe_timestamp=
_in_window(req-&gt;timestamp, now, window_secs) ? PROBE_OK : PROBE_STALE;</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span>dif=
f --git a/src/openvpn/probe=2Eh b/src/openvpn/probe=2Eh</span><br><span>ind=
ex 6001774=2E=2Ef836416 100644</span><br><span>--- a/src/openvpn/probe=2Eh<=
/span><br><span>+++ b/src/openvpn/probe=2Eh</span><br><span>@@ -138,4 +138,=
61 @@</span><br><span>  */</span><br><span> bool probe_reply_read(struct bu=
ffer *buf, struct probe_reply *r);</span><br><span> </span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+/**</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+ * Find the probe request TLV in the payload of a receive=
d P_CONTROL_V2</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * me=
ssage and parse it=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+ *</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * A TLV of ano=
ther type is skipped if it is marked optional and rejects the</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+ * whole message if it is not, as=
 ctrl_msg_find_tlv() defines=2E payload is</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+ * consumed as it is read=2E</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+ * @param payload  the message payload, positioned at the =
first TLV</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * @param =
req      filled with the probe request on success</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+ * @return true if the payload holds exactly =
one well-formed probe request</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+ */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+bool p=
robe_request_find(struct buffer *payload, struct probe_request *req);</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+/**</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+ * Is the timestamp of a probe request close enough to our o=
wn clock?</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+ * This is how a server bou=
nds the age of the requests it answers, and with it</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+ * for how long a captured request can be=
 replayed against it=2E The window is</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+ * the caller&#39;s to choose: it has to be wide enough f=
or a client that has no</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+ * proper clock synchronisation, so it cannot be tight=2E</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+ * @param probe_ts     the timestamp from the prob=
e request, UNIX seconds</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+ * @param now          the current time, UNIX seconds</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+ * @param window_secs  the largest di=
fference allowed, in either direction</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+ * @return true if probe_ts and now are no more than wind=
ow_secs apart</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ */</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+bool probe_timestamp_i=
n_window(uint64_t probe_ts, uint64_t now, uint64_t window_secs);</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+/** what probe_request_check() made of a received=
 message */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+enum pro=
be_verdict</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    PROBE_INVALID, /**&lt; =
it holds no probe request, so there is nothing to answer */</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    PROBE_STALE,   /**&lt; a probe =
request, but its timestamp is outside the window */</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    PROBE_OK,      /**&lt; a probe reques=
t whose timestamp is inside the window */</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+};</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/**</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+ * Classify the payload of a r=
eceived P_CONTROL_V2 message: probe_request_find()</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+ * followed by probe_timestamp_in_window()=
=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+ * A stale request is reported ap=
art from an invalid one rather than folded</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+ * into it, because the two deserve different treatm=
ent=2E A replayed request and</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+ * one from a client with an unsynchronised clock are indistingui=
shable here, so</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * a=
 server that dropped every stale request would lock that client out=2E What=
 to</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * do instead is=
 left to the caller, which also builds the reply=2E</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+ * @param payload      the message payload, consumed as it=
 is read</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * @param n=
ow          the current time, UNIX seconds</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+ * @param window_secs  the largest difference allowe=
d, in either direction</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+ * @param req          filled with the probe request unless the verdict =
is</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *               =
      PROBE_INVALID, so that a reply can echo its request_id</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+ * @return what the payload turned=
 out to be</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ */</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+enum probe_verdict probe_=
request_check(struct buffer *payload, uint64_t now, uint64_t window_secs,</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+                     =
                  struct probe_request *req);</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+</span><br><span> #endif /* ifndef PROBE_H */</sp=
an><br><span>diff --git a/tests/unit_tests/openvpn/test_pkt=2Ec b/tests/uni=
t_tests/openvpn/test_pkt=2Ec</span><br><span>index 5609c67=2E=2E8aa3e1f 100=
644</span><br><span>--- a/tests/unit_tests/openvpn/test_pkt=2Ec</span><br><=
span>+++ b/tests/unit_tests/openvpn/test_pkt=2Ec</span><br><span>@@ -856,7 =
+856,16 @@</span><br><span>         cmocka_unit_test(test_find_tlv_skips_op=
tional_after_wanted),</span><br><span>         cmocka_unit_test(test_find_t=
lv_rejects_unknown_mandatory),</span><br><span>         cmocka_unit_test(te=
st_find_tlv_rejects_duplicate),</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-        cmocka_unit_test(test_find_tlv_empty_payload)</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+        cmocka_unit_test(test_f=
ind_tlv_empty_payload),</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+        cmocka_unit_test(test_probe_request_find),</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+        cmocka_unit_test(test_probe_requ=
est_find_skips_unknown),</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+        cmocka_unit_test(test_probe_request_find_rejects_unknown_manda=
tory),</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        cmock=
a_unit_test(test_probe_request_find_missing),</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+        cmocka_unit_test(test_probe_request_find_=
reply_tlv),</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
cmocka_unit_test(test_probe_timestamp_in_window),</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+        cmocka_unit_test(test_probe_request_c=
heck_valid),</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
 cmocka_unit_test(test_probe_request_check_stale),</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+        cmocka_unit_test(test_probe_request_=
check_no_request)</span><br><span>     };</span><br><span> </span><br><span=
>     return cmocka_run_group_tests_name(&quot;pkt tests&quot;, tests, NULL=
, NULL);</span><br><span>diff --git a/tests/unit_tests/openvpn/test_probe=
=2Ec b/tests/unit_tests/openvpn/test_probe=2Ec</span><br><span>index 967252=
c=2E=2E1c6d2c1 100644</span><br><span>--- a/tests/unit_tests/openvpn/test_p=
robe=2Ec</span><br><span>+++ b/tests/unit_tests/openvpn/test_probe=2Ec</spa=
n><br><span>@@ -423,3 +423,179 @@</span><br><span> </span><br><span>     gc=
_free(&amp;gc);</span><br><span> }</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* A=
 payload of nothing but a probe request is found, fields and all=2E */</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+void</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+test_probe_request_find(void **state)</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    struct gc_arena gc =3D gc_new();</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct buffer buf =
=3D alloc_buf_gc(128, &amp;gc);</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    con=
st struct probe_request in =3D {</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+        =2Erequest_id =3D 0xdeadbeefcafef00dULL,</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+        =2Etimestamp =3D 0x112233=
4455667788ULL,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
   =2Eflags =3D PROBE_REQUEST_FLAG_PROBE_ONLY,</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    };</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    assert_true(probe_request_write(&amp;buf, &amp;in));</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    struct probe_request out =3D { 0 };</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_true(probe=
_request_find(&amp;buf, &amp;out));</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    assert_true(out=2Erequest_id =3D=3D in=2Erequest_id);</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_true(out=
=2Etimestamp =3D=3D in=2Etimestamp);</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    assert_int_equal(out=2Eflags, in=2Eflags);</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    gc_free(&amp;gc);</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* A TLV o=
f another type that is marked optional is skipped, so the request is</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+ * still found behind one=
=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+void</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+test_probe_request_find_skip=
s_unknown(void **state)</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct gc_=
arena gc =3D gc_new();</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    struct buffer buf =3D alloc_buf_gc(128, &amp;gc);</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    assert_true(ctrl_msg_tlv_write_header(&amp;buf, 0x7ff=
, true, 4));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    ass=
ert_true(buf_write_u32(&amp;buf, 0xcafef00d));</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    const struct probe_request in =3D { =2Etimes=
tamp =3D 42 };</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    a=
ssert_true(probe_request_write(&amp;buf, &amp;in));</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    struct probe_request out =3D { 0 };</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    assert_true(probe_request_find(&amp;=
buf, &amp;out));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 assert_true(out=2Etimestamp =3D=3D 42);</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    gc_free(&amp;gc);</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+/* A TLV we do not know that is n=
ot marked optional carries something its</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+ * sender requires us to act on, so the message is rej=
ected whether that TLV</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+ * comes before or after the request=2E */</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+void</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+test_probe_request_find_rejects_unknown_mandatory(void **state)<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    struct gc_arena gc =3D gc_new();</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    const struct prob=
e_request in =3D { =2Etimestamp =3D 42 };</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    struct buffer before =3D alloc_buf_gc(128, &amp;gc);</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    assert_true(ctrl_msg_tlv_write_=
header(&amp;before, 0x7ff, false, 4));</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    assert_true(buf_write_u32(&amp;before, 0xcafef00d));=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_true(pro=
be_request_write(&amp;before, &amp;in));</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    struct buffer after =3D alloc_buf_gc(128, &amp;gc);</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    assert_true(probe_request_write(&=
amp;after, &amp;in));</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    assert_true(ctrl_msg_tlv_write_header(&amp;after, 0x7ff, false, 4));<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_true(buf_=
write_u32(&amp;after, 0xcafef00d));</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 struct probe_request out =3D { 0 };</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    assert_false(probe_request_find(&amp;before, &amp;out)=
);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_false(=
probe_request_find(&amp;after, &amp;out));</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    gc_free(&amp;gc);</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+/* A payload that holds no prob=
e request at all=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+test_probe_r=
equest_find_missing(void **state)</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
struct gc_arena gc =3D gc_new();</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    struct buffer buf =3D alloc_buf_gc(128, &amp;gc);</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    assert_true(ctrl_msg_tlv_write_header(&amp;=
buf, 0x7ff, true, 4));</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    assert_true(buf_write_u32(&amp;buf, 0));</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    struct probe_request out =3D { 0 };</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    assert_false(probe_request_find(&amp;buf, =
&amp;out));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    gc_free(&amp;gc);</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+/* A probe reply is not a probe request: a server handed one=
 must not answer</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * =
it=2E The reply TLV is mandatory, so it rejects the message rather than</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+ * being skipped=2E */<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+void</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+test_probe_request_find_reply_tlv(v=
oid **state)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct gc_arena gc =
=3D gc_new();</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    st=
ruct buffer buf =3D alloc_buf_gc(128, &amp;gc);</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    const struct probe_reply in =3D { =2Erequest_id =3D 42 };</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_true(probe_re=
ply_write(&amp;buf, &amp;in));</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    stru=
ct probe_request out =3D { 0 };</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    assert_false(probe_request_find(&amp;buf, &amp;out));</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    gc_free(&amp;gc);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* =
The window is inclusive and symmetric: a client clock that is behind is</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+ * treated like one tha=
t is ahead=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+voi=
d</span><br><span style=3D"color: hsl(120, 100%, 40%);">+test_probe_timesta=
mp_in_window(void **state)</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    const u=
int64_t now =3D 1000000;</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    const uint64_t window =3D 30;</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    assert_true(probe_timestamp_in_window(now, now, window));</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    assert_true(probe_timestamp_i=
n_window(now - window, now, window));</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    assert_true(probe_timestamp_in_window(now + window, n=
ow, window));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    as=
sert_false(probe_timestamp_in_window(now - window - 1, now, window));</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_false(probe_ti=
mestamp_in_window(now + window + 1, now, window));</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    /* a timestamp of 0, and one near the end of the range, mus=
t not wrap into</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
 * the window */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 assert_false(probe_timestamp_in_window(0, now, window));</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    assert_false(probe_timestamp_in_w=
indow(UINT64_MAX, now, window));</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+/* A well-formed request=
 with a timestamp inside the window=2E */</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+void</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+test_probe_request_check_valid(void **state)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    struct gc_arena gc =3D gc_new();</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    struct buffer buf =3D alloc_buf_gc(12=
8, &amp;gc);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    const uint64_t now =3D=
 1000000;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    const =
struct probe_request in =3D { =2Erequest_id =3D 1, =2Etimestamp =3D now };<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_true(prob=
e_request_write(&amp;buf, &amp;in));</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  struct probe_request req =3D { 0 };</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    assert_int_equal(probe_request_check(&amp;buf, now, 3=
0, &amp;req), PROBE_OK);</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    assert_true(req=2Erequest_id =3D=3D 1);</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    gc_free(&amp;gc);</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+/* One whose timestamp is=
 outside it is stale rather than invalid, and is</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+ * still handed back so that the caller can an=
swer it if it decides to=2E */</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+test=
_probe_request_check_stale(void **state)</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    struct gc_arena gc =3D gc_new();</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    struct buffer buf =3D alloc_buf_gc(128, &amp;gc);</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    const uint64_t now =3D 1000000;</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    const struct probe_r=
equest in =3D { =2Erequest_id =3D 7, =2Etimestamp =3D now - 1000 };</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_true(probe_reque=
st_write(&amp;buf, &amp;in));</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struc=
t probe_request req =3D { 0 };</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    assert_int_equal(probe_request_check(&amp;buf, now, 30, &amp=
;req), PROBE_STALE);</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    assert_true(req=2Erequest_id =3D=3D 7);</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    gc_free(&amp;gc);</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+/* A payload with no request =
in it has nothing to answer=2E */</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+t=
est_probe_request_check_no_request(void **state)</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    struct gc_arena gc =3D gc_new();</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    struct buffer buf =3D alloc_buf_gc(128, &am=
p;gc);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    assert_true(ctrl_msg_tlv_wri=
te_header(&amp;buf, 0x7ff, true, 4));</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    assert_true(buf_write_u32(&amp;buf, 0));</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    struct probe_request req;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(probe_request_check(=
&amp;buf, 1000000, 30, &amp;req), PROBE_INVALID);</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    gc_free(&amp;gc);</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+}</span><br><span>diff --git a/tests/unit_tests/openvpn/test_p=
robe=2Eh b/tests/unit_tests/openvpn/test_probe=2Eh</span><br><span>index 9c=
4137d=2E=2E941bf99 100644</span><br><span>--- a/tests/unit_tests/openvpn/te=
st_probe=2Eh</span><br><span>+++ b/tests/unit_tests/openvpn/test_probe=2Eh<=
/span><br><span>@@ -51,4 +51,22 @@</span><br><span> </span><br><span> void =
test_find_tlv_empty_payload(void **state);</span><br><span> </span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+void test_probe_request_find(void =
**state);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+void test_probe_request_find_=
skips_unknown(void **state);</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+void test_=
probe_request_find_rejects_unknown_mandatory(void **state);</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+void test_probe_request_find_missing(void **state);</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+void test_probe_request_find_reply_tlv(vo=
id **state);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+void test_probe_timestamp_=
in_window(void **state);</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+void test_prob=
e_request_check_valid(void **state);</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+vo=
id test_probe_request_check_stale(void **state);</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+void test_probe_request_check_no_request(void **state);</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span> #endif</spa=
n><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/o=
penvpn/+/1742?usp=3Demail">change 1742</a>=2E To unsubscribe, or for help w=
riting mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settin=
gs?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=
=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://=
schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eop=
envpn=2Enet/c/openvpn/+/1742?usp=3Demail"/><meta itemprop=3D"name" content=
=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-Message=
Type: newpatchset </div>
<div style=3D"display:none"> Gerrit-Project: openv=
pn </div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div st=
yle=3D"display:none"> Gerrit-Change-Id: Iafa9efc1c156974ad9f5752e9de810a8c2=
f68c30 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 1742 </div=
>
<div style=3D"display:none"> Gerrit-PatchSet: 29 </div>
<div style=3D"dis=
play:none"> Gerrit-Owner: Lev Stipakov &lt;lstipakov@gmail=2Ecom&gt; </div>=

<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvp=
n@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Fr=
ank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"displa=
y:none"> Gerrit-Reviewer: Ralf Lici &lt;ralf@mandelbit=2Ecom&gt; </div>
<di=
v style=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt;razvanc=
@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Ste=
ffan Karger &lt;steffan@karger=2Eme&gt; </div>
<div style=3D"display:none">=
 Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; <=
/div>
<div style=3D"display:none"> Gerrit-Attention: Ralf Lici &lt;ralf@man=
delbit=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Lev =
Stipakov &lt;lstipakov@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> =
Gerrit-Attention: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>=

<div style=3D"display:none"> Gerrit-Attention: Steffan Karger &lt;steffan@=
karger=2Eme&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Frank=
 Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>

</body></html>
--69a+wsKeFnQ=--


--===============4157021161496863190==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============4157021161496863190==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============4157021161496863190==--

