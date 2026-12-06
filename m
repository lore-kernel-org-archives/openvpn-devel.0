Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B572606A321
	for <openvpn-devel@archiver.kernel.org>; Sun,  6 Dec 2026 14:47:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Ak6O1brI;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=StTfP8gS;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=mBWNpm4P;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=AyAtTdUZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=N4EzmwdrMyL1BcZqqKIJ8wnANfN4/vW/7UIfzlBxbpQ=; b=Ak6O1brIitL+WiqjxGITGMum+p
	Ao3vsiFKR/xYJlLkZlh6n7kXFKuv6Yu06o8oOq0WtyNchYa1ielz7llQuNVKTwh3IX500diclcTy/
	tNT0RuBfqXROxxzOQb3cc53IKtg96YZ2yiB2e1FIjKk7omtrC7D0vK2vU8n5Sb9UpZmc=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xaDWK-0000000035j-0VF6;
	Sun, 06 Dec 2026 14:47:20 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xaDWG-0000000035a-1RgB
 for openvpn-devel@lists.sourceforge.net;
 Sun, 06 Dec 2026 14:47:16 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Fw6TpiWHYz8KH4W1GN5DgHe0QKn1uNDXe8IggsbX8wo=; b=StTfP8gSEZ10E5lAkYyFyP3OTb
 FY7/GZgRtLfdt69ab7sO6xXxJmkcG13x8xYexKwyZyFJP7SAinloBYqcODn0TH5pL5TQ2ApI8+n0S
 0Fyoi9az6+A0SkenlZgxzQ3lzXIP3oS5Z1ADzFZH0CHNnQWLtvyZEfILo+yF1576bDgg=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Fw6TpiWHYz8KH4W1GN5DgHe0QKn1uNDXe8IggsbX8wo=; b=mBWNpm4PJrgMtYDb9FDM/+SL/X
 VrQlxH4ROXLRUPRWAd/vSkS376WeHuAa8OCC0LByLW5s5f+V5v1ruGj8xc7vLHKOSNyeqobsxnLq8
 kIVRIE71BagYW+viqjd5ozfCvw3F+ZEID5uW8dJJJwVgJDp9MNiFwVLNnBFBYY/ZYg84=;
Received: from mail-wm1-f44.google.com ([209.85.128.44])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xaDWD-000000005KW-485A for openvpn-devel@lists.sourceforge.net;
 Sun, 06 Dec 2026 14:47:16 +0000
Received: by mail-wm1-f44.google.com with SMTP id
 5b1f17b1804b1-4bba60271d7so21129445e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Sun, 06 Dec 2026 06:47:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796568427; x=1797173227; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=Fw6TpiWHYz8KH4W1GN5DgHe0QKn1uNDXe8IggsbX8wo=;
 b=AyAtTdUZ67pHAo0iKWLZOVDrTJvUUcEq/B3LhkrpGiZsRzlqXpkVukkKnBK/VE4OGe
 Yw/vK3bw2PKTtZ7I6sW/Q+fPy+10ZE+J9uNJ1gu4qQIxHWMhd3xF1y6uMjQNA/x5VqEi
 51w2QkEMOzabSK+FhzS9yDxPb8xqjau0688NOCOXLumJeLFScv42XumwZCinf1V2dVeb
 b72RgAUbMbv9is7EnnJ2mPAJd8gKa9bSiIlwHUjfURSv63cmr8Wz9TCDLLswB0vfgayf
 U538J3dl7ALkJypvSw1ego0pzMjZw70eHF1eE2ngF6C6hBeWHgcJSy7qKN5T30ZeJpEa
 4q7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796568427; x=1797173227;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=Fw6TpiWHYz8KH4W1GN5DgHe0QKn1uNDXe8IggsbX8wo=;
 b=BUYcH/rt+OgN6812ZWKpd7tUII04UBE3tO3peP4iZ1Pxf3tgrOECdaw0Kc6+c5UF4z
 VlH1QPu0VgdS5AeojpEH7WRbItNzVAYWwY+o41XbtiDmMUOzkUaWrwZobbrilYBg4kWG
 qVbHwqdCVBR7yubTWyVXRS7pqjOlvofEkIojlk9Ac2ctznurRY4HE02HXpRHwt8tvk4U
 xFq44bSVQ3Sn8i5OwPpiJNRX2cn1cxfTo3vxrl5WaLnSaMo/w3jyxrQgupcta23hKa4F
 5kbez9ctM4dQP9zU/dXhfpimF+HLJxmCOklqnd97MvmXaQ+0ip8nR+0PUNpOVx7qabDa
 H0yg==
X-Forwarded-Encrypted: i=1;
 AL+hErGNC8YFyswcHiZ7HfRIWSz5r5LBPvpWhOU7B8IGF/UVTw6+iJaRbhVpLC+rQfWNTnHOleXSzI1NqiVyweXP@lists.sourceforge.net
X-Gm-Message-State: APuU4Z+uq7iI9GJYLNYW8+QSJNZruMJSEqPv1I0+Enf1Iv+bTnnmRrCi
 0wZNiBKco0+61vuxhZpZgfBRt3DllOJYJXTfqMbIs9IdZbYrZr9dqOiQpJVBSZV1vB8nq1x0qDx
 TtiO291Q4FdOo4Clm4L0zpTw/Z3kxK3L7joIKIS89f3hETRgl09UJZnV/2xFat3m14m7/
X-Gm-Gg: AZFdTZddF1fPjq/daGPsF6XWdqgZNjcZGj3b6rD9w6iS5MVbV3diycgcnTHZXYiAUkD
 u9KA38bLuhXXVIKR3SxQn5Ij/cZRwFTg1ijEkBwUue9PADn5ibuygZosPISYJoma/vhwsPJw+xV
 AOm3DzNPG7xAexnqli4MWTAFjiSvy5LsslIEl//itSvfVisz+tt7qm/+g62UL8sd1vLUklGM8+/
 mCSztONoHQB4JlGi2MSwBkXGj4rGXukGfY84QGSouweGHIMVlHEUW6uOqVnBkk7GfzKYELXCcWv
 /+EM6MiolCZQQEVTEvmdB4sR5BxTxoJZre9jyhGdff3bCWJ9pkOITv0jlywg88zWoGoiGK7eFlp
 ouUsOzq3lxynNeFAf8d6FeTYRgJ2BsiJ8rh8Z8LmA3jM3Vokj7kNvzKLjMbufYFKKDCZ4ssBePl
 3w23LXXetCb3LNR80xwCCWJp50L4ra2Pv/oTP7ySY3ZxcrRbS3rGch8jZmhKo8K9jnN7rbS1J76
 K2Vr4mQAFbZRFzGG5PvWq5bQu1ZtTkIpYLRUxhyUWuSyKOZPSAg5lLi32ZgQSamc1jhsiGhIIEh
 0AP/Xjkr5mJbhF2uNrP85uM1v2HuWrtWSqXB1ZfwwUCABysKleZkMJfpWrJj1tQ8COkcXQBRfES
 5oC+KCKgOcwxpX/BBCIPytGRULMxiMK9qE4VFagVEJVKplEtwtvP1T6YXcnY1msDZCn9qpD5Ggo
 xP6VKkYwJu9BQUGQ==
X-Received: by 2002:a05:600c:4f84:b0:4a7:9006:b176 with SMTP id
 5b1f17b1804b1-4bbeb84cd78mr160293775e9.7.1796568427146; 
 Sun, 06 Dec 2026 06:47:07 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d17302edc3sm16983097f8f.32.2026.12.06.06.47.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 06:47:06 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sun, 6 Dec 2026 14:47:06 +0000
To: Lev Stipakov <lstipakov@gmail.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: merged
X-Gerrit-PatchSet: 31
X-Gerrit-Change-Id: Iafa9efc1c156974ad9f5752e9de810a8c2f68c30
X-Gerrit-Change-Number: 1742
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/1742?usp=email>
X-Gerrit-Commit: dab088d8c93f3dd2b26a768717ed11864d79e409
In-Reply-To: <gerrit.1782719911000.Iafa9efc1c156974ad9f5752e9de810a8c2f68c30@gerrit.openvpn.net>
References: <gerrit.1782719911000.Iafa9efc1c156974ad9f5752e9de810a8c2f68c30@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzgyNzE5OTExMDAwLklhZmE5ZWZjMWMxNTY5NzRhZDlmNTc1MmU5ZGU4MTBhOGMyZjY4YzMwQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <b316c520d1df4e6794c3264fb69b438fa7aa4af2-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xaDWD-000000005KW-485A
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
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============9086856256340535385=="
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============9086856256340535385==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="rctKsxjpcPY="; charset=UTF-8

--rctKsxjpcPY=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has submitted this change=2E ( https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/1742?usp=3Demail )

Change subject: probe: Add probe request lo=
okup and the probe-reply decision
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E

probe: Add probe request lookup and the probe-reply =
decision

Add the message-level helpers a server needs before it can answer=
 a
probe: probe_request_find() picks the probe request TLV out of the
paylo=
ad of a received P_CONTROL_V2 message, probe_timestamp_in_window()
checks i=
ts timestamp against the window the wire protocol describes,
and probe_requ=
est_check() combines the two and classifies the message
as invalid, stale o=
r OK=2E

The request itself is handed back, because the reply has to echo i=
ts
request_id, which is how a client tells which of its probes a reply
answ=
ers=2E

A stale request, one whose timestamp is outside the window, is repo=
rted
apart from an invalid one rather than dropped here=2E The timestamp is=

what bounds how long a captured request can be replayed against the
server=
, but a client with an unsynchronised clock sends something that
looks just=
 like a replay, so what to do about it is the caller's
decision: a follow-u=
p answers a few of them per period=2E The width of
the window is the caller=
's too=2E

These are pure functions, covered by unit tests=2E The server pa=
cket path
uses them in a follow-up, which also builds and sends the reply=
=2E

Change-Id: Iafa9efc1c156974ad9f5752e9de810a8c2f68c30
Signed-off-by: Le=
v Stipakov <lev@openvpn=2Enet>
Acked-by: Steffan Karger <steffan@karger=2Em=
e>
Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1742
Message-Id: =
<20261204175538=2E690-1-gert@greenie=2Emuc=2Ede>
URL: https://www=2Email-ar=
chive=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/msg42480=2Ehtml
Signed-=
off-by: Gert Doering <gert@greenie=2Emuc=2Ede>
---
M src/openvpn/control_ms=
g=2Eh
M src/openvpn/probe=2Ec
M src/openvpn/probe=2Eh
M tests/unit_tests/op=
envpn/test_pkt=2Ec
M tests/unit_tests/openvpn/test_probe=2Ec
M tests/unit_t=
ests/openvpn/test_probe=2Eh
6 files changed, 293 insertions(+), 1 deletion(=
-)




diff --git a/src/openvpn/control_msg=2Eh b/src/openvpn/control_msg=
=2Eh
index 8ad5530=2E=2Ebf3525f 100644
--- a/src/openvpn/control_msg=2Eh
++=
+ b/src/openvpn/control_msg=2Eh
@@ -117,6 +117,10 @@
  * whole sequence is =
walked even once the wanted TLV has been found=2E A message
  * carrying se=
veral mandatory TLVs walks them with ctrl_msg_tlv_next() instead=2E
  *
+ *=
 The optional flag is consulted only for the types the caller did not ask
+=
 * for: it says whether a TLV may be ignored when its type is not understoo=
d,
+ * so it carries nothing for wanted_type, which is matched on the type =
alone=2E
+ *
  * On success value covers exactly the found TLV's value byte=
s; as in
  * ctrl_msg_tlv_next(), a header claiming more bytes than payload=
 holds is
  * rejected rather than reported as found=2E payload is consumed=
 as it is read=2E
diff --git a/src/openvpn/probe=2Ec b/src/openvpn/probe=2E=
c
index 2497b07=2E=2Eb59c654 100644
--- a/src/openvpn/probe=2Ec
+++ b/src/o=
penvpn/probe=2Ec
@@ -92,3 +92,31 @@
     }
     return true;
 }
+
+bool
+pr=
obe_request_find(struct buffer *payload, struct probe_request *req)
+{
+   =
 struct buffer value;
+    return ctrl_msg_find_tlv(payload, TLV_TYPE_PROBE=
_REQUEST, &value)
+           && probe_request_read(&value, req);
+}
+
+boo=
l
+probe_timestamp_in_window(uint64_t probe_ts, uint64_t now, uint64_t wind=
ow_secs)
+{
+    /* both clocks are unsigned and either may be ahead, so su=
btract the
+     * smaller from the larger rather than letting the differen=
ce wrap */
+    uint64_t diff =3D (now > probe_ts) ? (now - probe_ts) : (pr=
obe_ts - now);
+    return diff <=3D window_secs;
+}
+
+enum probe_verdict
=
+probe_request_check(struct buffer *payload, uint64_t now, uint64_t window_=
secs,
+                    struct probe_request *req)
+{
+    if (!probe_re=
quest_find(payload, req))
+    {
+        return PROBE_INVALID;
+    }
+   =
 return probe_timestamp_in_window(req->timestamp, now, window_secs) ? PROBE=
_OK : PROBE_STALE;
+}
diff --git a/src/openvpn/probe=2Eh b/src/openvpn/prob=
e=2Eh
index 6001774=2E=2Ef836416 100644
--- a/src/openvpn/probe=2Eh
+++ b/s=
rc/openvpn/probe=2Eh
@@ -138,4 +138,61 @@
  */
 bool probe_reply_read(struc=
t buffer *buf, struct probe_reply *r);
 
+/**
+ * Find the probe request TL=
V in the payload of a received P_CONTROL_V2
+ * message and parse it=2E
+ *=

+ * A TLV of another type is skipped if it is marked optional and rejects =
the
+ * whole message if it is not, as ctrl_msg_find_tlv() defines=2E paylo=
ad is
+ * consumed as it is read=2E
+ *
+ * @param payload  the message pay=
load, positioned at the first TLV
+ * @param req      filled with the probe=
 request on success
+ * @return true if the payload holds exactly one well-=
formed probe request
+ */
+bool probe_request_find(struct buffer *payload, =
struct probe_request *req);
+
+/**
+ * Is the timestamp of a probe request =
close enough to our own clock?
+ *
+ * This is how a server bounds the age =
of the requests it answers, and with it
+ * for how long a captured request=
 can be replayed against it=2E The window is
+ * the caller's to choose: it=
 has to be wide enough for a client that has no
+ * proper clock synchronis=
ation, so it cannot be tight=2E
+ *
+ * @param probe_ts     the timestamp f=
rom the probe request, UNIX seconds
+ * @param now          the current tim=
e, UNIX seconds
+ * @param window_secs  the largest difference allowed, in =
either direction
+ * @return true if probe_ts and now are no more than wind=
ow_secs apart
+ */
+bool probe_timestamp_in_window(uint64_t probe_ts, uint6=
4_t now, uint64_t window_secs);
+
+/** what probe_request_check() made of a=
 received message */
+enum probe_verdict
+{
+    PROBE_INVALID, /**< it hol=
ds no probe request, so there is nothing to answer */
+    PROBE_STALE,   /=
**< a probe request, but its timestamp is outside the window */
+    PROBE_=
OK,      /**< a probe request whose timestamp is inside the window */
+};
+=

+/**
+ * Classify the payload of a received P_CONTROL_V2 message: probe_re=
quest_find()
+ * followed by probe_timestamp_in_window()=2E
+ *
+ * A stale=
 request is reported apart from an invalid one rather than folded
+ * into =
it, because the two deserve different treatment=2E A replayed request and
+=
 * one from a client with an unsynchronised clock are indistinguishable her=
e, so
+ * a server that dropped every stale request would lock that client =
out=2E What to
+ * do instead is left to the caller, which also builds the =
reply=2E
+ *
+ * @param payload      the message payload, consumed as it is=
 read
+ * @param now          the current time, UNIX seconds
+ * @param win=
dow_secs  the largest difference allowed, in either direction
+ * @param re=
q          filled with the probe request unless the verdict is
+ *         =
            PROBE_INVALID, so that a reply can echo its request_id
+ * @ret=
urn what the payload turned out to be
+ */
+enum probe_verdict probe_reques=
t_check(struct buffer *payload, uint64_t now, uint64_t window_secs,
+      =
                                 struct probe_request *req);
+
 #endif /* i=
fndef PROBE_H */
diff --git a/tests/unit_tests/openvpn/test_pkt=2Ec b/tests=
/unit_tests/openvpn/test_pkt=2Ec
index 5609c67=2E=2E8aa3e1f 100644
--- a/te=
sts/unit_tests/openvpn/test_pkt=2Ec
+++ b/tests/unit_tests/openvpn/test_pkt=
=2Ec
@@ -856,7 +856,16 @@
         cmocka_unit_test(test_find_tlv_skips_opt=
ional_after_wanted),
         cmocka_unit_test(test_find_tlv_rejects_unknow=
n_mandatory),
         cmocka_unit_test(test_find_tlv_rejects_duplicate),
-=
        cmocka_unit_test(test_find_tlv_empty_payload)
+        cmocka_unit_=
test(test_find_tlv_empty_payload),
+        cmocka_unit_test(test_probe_req=
uest_find),
+        cmocka_unit_test(test_probe_request_find_skips_unknown=
),
+        cmocka_unit_test(test_probe_request_find_rejects_unknown_mandat=
ory),
+        cmocka_unit_test(test_probe_request_find_missing),
+        =
cmocka_unit_test(test_probe_request_find_reply_tlv),
+        cmocka_unit_t=
est(test_probe_timestamp_in_window),
+        cmocka_unit_test(test_probe_r=
equest_check_valid),
+        cmocka_unit_test(test_probe_request_check_sta=
le),
+        cmocka_unit_test(test_probe_request_check_no_request)
     };=

 
     return cmocka_run_group_tests_name("pkt tests", tests, NULL, NULL);=

diff --git a/tests/unit_tests/openvpn/test_probe=2Ec b/tests/unit_tests/op=
envpn/test_probe=2Ec
index 967252c=2E=2E1c6d2c1 100644
--- a/tests/unit_tes=
ts/openvpn/test_probe=2Ec
+++ b/tests/unit_tests/openvpn/test_probe=2Ec
@@ =
-423,3 +423,179 @@
 
     gc_free(&gc);
 }
+
+/* A payload of nothing but a=
 probe request is found, fields and all=2E */
+void
+test_probe_request_fin=
d(void **state)
+{
+    struct gc_arena gc =3D gc_new();
+    struct buffer=
 buf =3D alloc_buf_gc(128, &gc);
+
+    const struct probe_request in =3D {=

+        =2Erequest_id =3D 0xdeadbeefcafef00dULL,
+        =2Etimestamp =
=3D 0x1122334455667788ULL,
+        =2Eflags =3D PROBE_REQUEST_FLAG_PROBE_O=
NLY,
+    };
+    assert_true(probe_request_write(&buf, &in));
+
+    struc=
t probe_request out =3D { 0 };
+    assert_true(probe_request_find(&buf, &o=
ut));
+    assert_true(out=2Erequest_id =3D=3D in=2Erequest_id);
+    asser=
t_true(out=2Etimestamp =3D=3D in=2Etimestamp);
+    assert_int_equal(out=2E=
flags, in=2Eflags);
+
+    gc_free(&gc);
+}
+
+/* A TLV of another type tha=
t is marked optional is skipped, so the request is
+ * still found behind o=
ne=2E */
+void
+test_probe_request_find_skips_unknown(void **state)
+{
+   =
 struct gc_arena gc =3D gc_new();
+    struct buffer buf =3D alloc_buf_gc(1=
28, &gc);
+
+    assert_true(ctrl_msg_tlv_write_header(&buf, 0x7ff, true, 4=
));
+    assert_true(buf_write_u32(&buf, 0xcafef00d));
+    const struct pr=
obe_request in =3D { =2Etimestamp =3D 42 };
+    assert_true(probe_request_=
write(&buf, &in));
+
+    struct probe_request out =3D { 0 };
+    assert_t=
rue(probe_request_find(&buf, &out));
+    assert_true(out=2Etimestamp =3D=
=3D 42);
+
+    gc_free(&gc);
+}
+
+/* A TLV we do not know that is not mar=
ked optional carries something its
+ * sender requires us to act on, so the=
 message is rejected whether that TLV
+ * comes before or after the request=
=2E */
+void
+test_probe_request_find_rejects_unknown_mandatory(void **stat=
e)
+{
+    struct gc_arena gc =3D gc_new();
+    const struct probe_request=
 in =3D { =2Etimestamp =3D 42 };
+
+    struct buffer before =3D alloc_buf_=
gc(128, &gc);
+    assert_true(ctrl_msg_tlv_write_header(&before, 0x7ff, fa=
lse, 4));
+    assert_true(buf_write_u32(&before, 0xcafef00d));
+    assert=
_true(probe_request_write(&before, &in));
+
+    struct buffer after =3D al=
loc_buf_gc(128, &gc);
+    assert_true(probe_request_write(&after, &in));
+=
    assert_true(ctrl_msg_tlv_write_header(&after, 0x7ff, false, 4));
+    a=
ssert_true(buf_write_u32(&after, 0xcafef00d));
+
+    struct probe_request =
out =3D { 0 };
+    assert_false(probe_request_find(&before, &out));
+    a=
ssert_false(probe_request_find(&after, &out));
+
+    gc_free(&gc);
+}
+
+/=
* A payload that holds no probe request at all=2E */
+void
+test_probe_requ=
est_find_missing(void **state)
+{
+    struct gc_arena gc =3D gc_new();
+  =
  struct buffer buf =3D alloc_buf_gc(128, &gc);
+
+    assert_true(ctrl_msg=
_tlv_write_header(&buf, 0x7ff, true, 4));
+    assert_true(buf_write_u32(&b=
uf, 0));
+
+    struct probe_request out =3D { 0 };
+    assert_false(probe=
_request_find(&buf, &out));
+
+    gc_free(&gc);
+}
+
+/* A probe reply is =
not a probe request: a server handed one must not answer
+ * it=2E The repl=
y TLV is mandatory, so it rejects the message rather than
+ * being skipped=
=2E */
+void
+test_probe_request_find_reply_tlv(void **state)
+{
+    struc=
t gc_arena gc =3D gc_new();
+    struct buffer buf =3D alloc_buf_gc(128, &g=
c);
+
+    const struct probe_reply in =3D { =2Erequest_id =3D 42 };
+    a=
ssert_true(probe_reply_write(&buf, &in));
+
+    struct probe_request out =
=3D { 0 };
+    assert_false(probe_request_find(&buf, &out));
+
+    gc_fre=
e(&gc);
+}
+
+/* The window is inclusive and symmetric: a client clock that=
 is behind is
+ * treated like one that is ahead=2E */
+void
+test_probe_ti=
mestamp_in_window(void **state)
+{
+    const uint64_t now =3D 1000000;
+  =
  const uint64_t window =3D 30;
+
+    assert_true(probe_timestamp_in_windo=
w(now, now, window));
+    assert_true(probe_timestamp_in_window(now - wind=
ow, now, window));
+    assert_true(probe_timestamp_in_window(now + window,=
 now, window));
+    assert_false(probe_timestamp_in_window(now - window - =
1, now, window));
+    assert_false(probe_timestamp_in_window(now + window =
+ 1, now, window));
+
+    /* a timestamp of 0, and one near the end of the=
 range, must not wrap into
+     * the window */
+    assert_false(probe_ti=
mestamp_in_window(0, now, window));
+    assert_false(probe_timestamp_in_wi=
ndow(UINT64_MAX, now, window));
+}
+
+/* A well-formed request with a times=
tamp inside the window=2E */
+void
+test_probe_request_check_valid(void **s=
tate)
+{
+    struct gc_arena gc =3D gc_new();
+    struct buffer buf =3D a=
lloc_buf_gc(128, &gc);
+
+    const uint64_t now =3D 1000000;
+    const st=
ruct probe_request in =3D { =2Erequest_id =3D 1, =2Etimestamp =3D now };
+ =
   assert_true(probe_request_write(&buf, &in));
+
+    struct probe_request=
 req =3D { 0 };
+    assert_int_equal(probe_request_check(&buf, now, 30, &r=
eq), PROBE_OK);
+    assert_true(req=2Erequest_id =3D=3D 1);
+
+    gc_free=
(&gc);
+}
+
+/* One whose timestamp is outside it is stale rather than inva=
lid, and is
+ * still handed back so that the caller can answer it if it de=
cides to=2E */
+void
+test_probe_request_check_stale(void **state)
+{
+    =
struct gc_arena gc =3D gc_new();
+    struct buffer buf =3D alloc_buf_gc(12=
8, &gc);
+
+    const uint64_t now =3D 1000000;
+    const struct probe_req=
uest in =3D { =2Erequest_id =3D 7, =2Etimestamp =3D now - 1000 };
+    asse=
rt_true(probe_request_write(&buf, &in));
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
 merged
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Iaf=
a9efc1c156974ad9f5752e9de810a8c2f68c30
Gerrit-Change-Number: 1742
Gerrit-Pa=
tchSet: 31
Gerrit-Owner: Lev Stipakov <lstipakov@gmail=2Ecom>
Gerrit-Review=
er: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Frank Lichte=
nheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: Ralf Lici <ralf@mandelbit=
=2Ecom>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerri=
t-Reviewer: Steffan Karger <steffan@karger=2Eme>
Gerrit-CC: openvpn-devel <=
openvpn-devel@lists=2Esourceforge=2Enet>

--rctKsxjpcPY=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>submitted</strong> this change=2E</p><p><a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/1742?usp=3Demail">View Change</a></p><div style=3D"w=
hite-space:pre-wrap"></div><pre class=3D"blocks" style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;">probe: Add probe request lookup an=
d the probe-reply decision<br><br>Add the message-level helpers a server ne=
eds before it can answer a<br>probe: probe_request_find() picks the probe r=
equest TLV out of the<br>payload of a received P_CONTROL_V2 message, probe_=
timestamp_in_window()<br>checks its timestamp against the window the wire p=
rotocol describes,<br>and probe_request_check() combines the two and classi=
fies the message<br>as invalid, stale or OK=2E<br><br>The request itself is=
 handed back, because the reply has to echo its<br>request_id, which is how=
 a client tells which of its probes a reply<br>answers=2E<br><br>A stale re=
quest, one whose timestamp is outside the window, is reported<br>apart from=
 an invalid one rather than dropped here=2E The timestamp is<br>what bounds=
 how long a captured request can be replayed against the<br>server, but a c=
lient with an unsynchronised clock sends something that<br>looks just like =
a replay, so what to do about it is the caller&#39;s<br>decision: a follow-=
up answers a few of them per period=2E The width of<br>the window is the ca=
ller&#39;s too=2E<br><br>These are pure functions, covered by unit tests=2E=
 The server packet path<br>uses them in a follow-up, which also builds and =
sends the reply=2E<br><br>Change-Id: Iafa9efc1c156974ad9f5752e9de810a8c2f68=
c30<br>Signed-off-by: Lev Stipakov &lt;lev@openvpn=2Enet&gt;<br>Acked-by: S=
teffan Karger &lt;steffan@karger=2Eme&gt;<br>Gerrit URL: https://gerrit=2Eo=
penvpn=2Enet/c/openvpn/+/1742<br>Message-Id: &lt;20261204175538=2E690-1-ger=
t@greenie=2Emuc=2Ede&gt;<br>URL: https://www=2Email-archive=2Ecom/openvpn-d=
evel@lists=2Esourceforge=2Enet/msg42480=2Ehtml<br>Signed-off-by: Gert Doeri=
ng &lt;gert@greenie=2Emuc=2Ede&gt;<br>---<br>M src/openvpn/control_msg=2Eh<=
br>M src/openvpn/probe=2Ec<br>M src/openvpn/probe=2Eh<br>M tests/unit_tests=
/openvpn/test_pkt=2Ec<br>M tests/unit_tests/openvpn/test_probe=2Ec<br>M tes=
ts/unit_tests/openvpn/test_probe=2Eh<br>6 files changed, 293 insertions(+),=
 1 deletion(-)<br><br></pre>
<pre style=3D"font-family: monospace,monospace=
; white-space: pre-wrap;"><span>diff --git a/src/openvpn/control_msg=2Eh b/=
src/openvpn/control_msg=2Eh</span><br><span>index 8ad5530=2E=2Ebf3525f 1006=
44</span><br><span>--- a/src/openvpn/control_msg=2Eh</span><br><span>+++ b/=
src/openvpn/control_msg=2Eh</span><br><span>@@ -117,6 +117,10 @@</span><br>=
<span>  * whole sequence is walked even once the wanted TLV has been found=
=2E A message</span><br><span>  * carrying several mandatory TLVs walks the=
m with ctrl_msg_tlv_next() instead=2E</span><br><span>  *</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+ * The optional flag is consulted onl=
y for the types the caller did not ask</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+ * for: it says whether a TLV may be ignored when its ty=
pe is not understood,</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+ * so it carries nothing for wanted_type, which is matched on the type al=
one=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *</span><br>=
<span>  * On success value covers exactly the found TLV&#39;s value bytes; =
as in</span><br><span>  * ctrl_msg_tlv_next(), a header claiming more bytes=
 than payload holds is</span><br><span>  * rejected rather than reported as=
 found=2E payload is consumed as it is read=2E</span><br><span>diff --git a=
/src/openvpn/probe=2Ec b/src/openvpn/probe=2Ec</span><br><span>index 2497b0=
7=2E=2Eb59c654 100644</span><br><span>--- a/src/openvpn/probe=2Ec</span><br=
><span>+++ b/src/openvpn/probe=2Ec</span><br><span>@@ -92,3 +92,31 @@</span=
><br><span>     }</span><br><span>     return true;</span><br><span> }</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+bool</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+probe_request_find(struct buffer *payload, struct probe_=
request *req)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct buffer value;=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    return ctrl_msg=
_find_tlv(payload, TLV_TYPE_PROBE_REQUEST, &amp;value)</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+           &amp;&amp; probe_request_read=
(&amp;value, req);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+bool</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+probe_timestamp_in_window(uint64_t probe_ts, uint64_t=
 now, uint64_t window_secs)</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* bot=
h clocks are unsigned and either may be ahead, so subtract the</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+     * smaller from the larger r=
ather than letting the difference wrap */</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    uint64_t diff =3D (now &gt; probe_ts) ? (now - pr=
obe_ts) : (probe_ts - now);</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    return diff &lt;=3D window_secs;</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+enum probe_v=
erdict</span><br><span style=3D"color: hsl(120, 100%, 40%);">+probe_request=
_check(struct buffer *payload, uint64_t now, uint64_t window_secs,</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+                    struct p=
robe_request *req)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (!probe_requ=
est_find(payload, req))</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        re=
turn PROBE_INVALID;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    return pro=
be_timestamp_in_window(req-&gt;timestamp, now, window_secs) ? PROBE_OK : PR=
OBE_STALE;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><=
br><span>diff --git a/src/openvpn/probe=2Eh b/src/openvpn/probe=2Eh</span><=
br><span>index 6001774=2E=2Ef836416 100644</span><br><span>--- a/src/openvp=
n/probe=2Eh</span><br><span>+++ b/src/openvpn/probe=2Eh</span><br><span>@@ =
-138,4 +138,61 @@</span><br><span>  */</span><br><span> bool probe_reply_re=
ad(struct buffer *buf, struct probe_reply *r);</span><br><span> </span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+/**</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+ * Find the probe request TLV in the payload o=
f a received P_CONTROL_V2</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+ * message and parse it=2E</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+ *</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * A=
 TLV of another type is skipped if it is marked optional and rejects the</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+ * whole message if it=
 is not, as ctrl_msg_find_tlv() defines=2E payload is</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+ * consumed as it is read=2E</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+ * @param payload  the message payload, positione=
d at the first TLV</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
* @param req      filled with the probe request on success</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+ * @return true if the payload holds=
 exactly one well-formed probe request</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+ */</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+bool probe_request_find(struct buffer *payload, struct probe_request *re=
q);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+/**</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+ * Is the timestamp of a probe request close enough=
 to our own clock?</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
*</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * This is how a s=
erver bounds the age of the requests it answers, and with it</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+ * for how long a captured request=
 can be replayed against it=2E The window is</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+ * the caller&#39;s to choose: it has to be wide e=
nough for a client that has no</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+ * proper clock synchronisation, so it cannot be tight=2E</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+ * @param probe_ts     the timestamp from=
 the probe request, UNIX seconds</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+ * @param now          the current time, UNIX seconds</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+ * @param window_secs  the l=
argest difference allowed, in either direction</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+ * @return true if probe_ts and now are no more =
than window_secs apart</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+ */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+bool probe_ti=
mestamp_in_window(uint64_t probe_ts, uint64_t now, uint64_t window_secs);</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+/** what probe_request_check() made of a=
 received message */</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+enum probe_verdict</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    PROBE_INVALID,=
 /**&lt; it holds no probe request, so there is nothing to answer */</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    PROBE_STALE,   /**&lt;=
 a probe request, but its timestamp is outside the window */</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    PROBE_OK,      /**&lt; a probe=
 request whose timestamp is inside the window */</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+};</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/**</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+ * Classify the payload=
 of a received P_CONTROL_V2 message: probe_request_find()</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+ * followed by probe_timestamp_in_win=
dow()=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+ * A stale request is report=
ed apart from an invalid one rather than folded</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+ * into it, because the two deserve different t=
reatment=2E A replayed request and</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+ * one from a client with an unsynchronised clock are indist=
inguishable here, so</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+ * a server that dropped every stale request would lock that client out=2E=
 What to</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * do inste=
ad is left to the caller, which also builds the reply=2E</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+ * @param payload      the message payload, consumed as=
 it is read</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * @para=
m now          the current time, UNIX seconds</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+ * @param window_secs  the largest difference all=
owed, in either direction</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+ * @param req          filled with the probe request unless the verdi=
ct is</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *            =
         PROBE_INVALID, so that a reply can echo its request_id</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+ * @return what the payload tur=
ned out to be</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ */</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+enum probe_verdict pro=
be_request_check(struct buffer *payload, uint64_t now, uint64_t window_secs=
,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+                  =
                     struct probe_request *req);</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+</span><br><span> #endif /* ifndef PROBE_H */<=
/span><br><span>diff --git a/tests/unit_tests/openvpn/test_pkt=2Ec b/tests/=
unit_tests/openvpn/test_pkt=2Ec</span><br><span>index 5609c67=2E=2E8aa3e1f =
100644</span><br><span>--- a/tests/unit_tests/openvpn/test_pkt=2Ec</span><b=
r><span>+++ b/tests/unit_tests/openvpn/test_pkt=2Ec</span><br><span>@@ -856=
,7 +856,16 @@</span><br><span>         cmocka_unit_test(test_find_tlv_skips=
_optional_after_wanted),</span><br><span>         cmocka_unit_test(test_fin=
d_tlv_rejects_unknown_mandatory),</span><br><span>         cmocka_unit_test=
(test_find_tlv_rejects_duplicate),</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-        cmocka_unit_test(test_find_tlv_empty_payload)</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+        cmocka_unit_test(tes=
t_find_tlv_empty_payload),</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+        cmocka_unit_test(test_probe_request_find),</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+        cmocka_unit_test(test_probe_r=
equest_find_skips_unknown),</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+        cmocka_unit_test(test_probe_request_find_rejects_unknown_ma=
ndatory),</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        cm=
ocka_unit_test(test_probe_request_find_missing),</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+        cmocka_unit_test(test_probe_request_fi=
nd_reply_tlv),</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
   cmocka_unit_test(test_probe_timestamp_in_window),</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        cmocka_unit_test(test_probe_reque=
st_check_valid),</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
     cmocka_unit_test(test_probe_request_check_stale),</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+        cmocka_unit_test(test_probe_requ=
est_check_no_request)</span><br><span>     };</span><br><span> </span><br><=
span>     return cmocka_run_group_tests_name(&quot;pkt tests&quot;, tests, =
NULL, NULL);</span><br><span>diff --git a/tests/unit_tests/openvpn/test_pro=
be=2Ec b/tests/unit_tests/openvpn/test_probe=2Ec</span><br><span>index 9672=
52c=2E=2E1c6d2c1 100644</span><br><span>--- a/tests/unit_tests/openvpn/test=
_probe=2Ec</span><br><span>+++ b/tests/unit_tests/openvpn/test_probe=2Ec</s=
pan><br><span>@@ -423,3 +423,179 @@</span><br><span> </span><br><span>     =
gc_free(&amp;gc);</span><br><span> }</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/*=
 A payload of nothing but a probe request is found, fields and all=2E */</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+void</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+test_probe_request_find(void **state)=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    struct gc_arena gc =3D gc_new();<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct buffer bu=
f =3D alloc_buf_gc(128, &amp;gc);</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    c=
onst struct probe_request in =3D {</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+        =2Erequest_id =3D 0xdeadbeefcafef00dULL,</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+        =2Etimestamp =3D 0x1122=
334455667788ULL,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
     =2Eflags =3D PROBE_REQUEST_FLAG_PROBE_ONLY,</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    };</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    assert_true(probe_request_write(&amp;buf, &amp;in));</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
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
Type: merged </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </=
div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div style=
=3D"display:none"> Gerrit-Change-Id: Iafa9efc1c156974ad9f5752e9de810a8c2f68=
c30 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 1742 </div>
<=
div style=3D"display:none"> Gerrit-PatchSet: 31 </div>
<div style=3D"displa=
y:none"> Gerrit-Owner: Lev Stipakov &lt;lstipakov@gmail=2Ecom&gt; </div>
<d=
iv style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@r=
fc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Frank=
 Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:n=
one"> Gerrit-Reviewer: Ralf Lici &lt;ralf@mandelbit=2Ecom&gt; </div>
<div s=
tyle=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt;razvanc@ma=
ilbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Steffa=
n Karger &lt;steffan@karger=2Eme&gt; </div>
<div style=3D"display:none"> Ge=
rrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </di=
v>

</body></html>
--rctKsxjpcPY=--


--===============9086856256340535385==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============9086856256340535385==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============9086856256340535385==--

