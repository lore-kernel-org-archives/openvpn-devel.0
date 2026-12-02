Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 547DC606A31A
	for <openvpn-devel@archiver.kernel.org>; Wed,  2 Dec 2026 17:33:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=gqmz9GFb;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=g9q/iAwR;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=VV1R48sr;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=QPlS/SvI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=lS+oH/QGp/CxoVS0KmNzucabYA67Ed3NS6S0O2//Urk=; b=gqmz9GFbQix47ccXLeGH1+br1l
	yho+SSwToXSAy5FXTfGgmwwxtf93dH0dmLnR9frvHSvwVF72R6klzCneNFNY37UKHD2PV10MBdWdN
	6SUebOkzwOHUko+ylC7juVFzWHb/yQJHMU7RNdGDY0p4fHdcWgALc6SKIY1PvU60j1V4=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xYoCc-000000002Q8-36EW;
	Wed, 02 Dec 2026 17:33:10 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xYoCK-000000002Ph-2aAw
 for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 17:32:52 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=9LHfUY3YhypGzrCOB5gh/gCUD9Wplwtijdwcuyo7/i8=; b=g9q/iAwRi6T7QiNCTS7rBCXONT
 C1ZWF4HviT7FHqD/YPezkT4TFMDM2J2NItEKqSAa0MzP5DX2mhbwSOqb8exKO77pjFfOsnY1NCgMH
 mmkFHp/rnSBwD50anzt6W0O/nCNUS+9ZzJLYhUE8vWEVjy+phV3NjA+E8MeRvodbdeds=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=9LHfUY3YhypGzrCOB5gh/gCUD9Wplwtijdwcuyo7/i8=; b=VV1R48srWm+Tb3u2GoASnMsJhJ
 clwZASeQRC9cYdC9J7FT2X60wTDNbBYJEhEXtdGOG7kuTPR/XsiHtqubhcOrinyC6bAyl/pf6sldT
 XWZXkI5Hnc9bJO0aSERhJjgUYDcXCnxwsdxx97jL5SwYZ3K+mUR8pd/Kw7sJh3EhA5xg=;
Received: from mail-wm1-f50.google.com ([209.85.128.50])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xYoCH-000000001iH-3HJB for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 17:32:52 +0000
Received: by mail-wm1-f50.google.com with SMTP id
 5b1f17b1804b1-4bb702a7548so122270825e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 02 Dec 2026 09:32:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796232763; x=1796837563; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=9LHfUY3YhypGzrCOB5gh/gCUD9Wplwtijdwcuyo7/i8=;
 b=QPlS/SvIA9xFMATHl+JnQxYE2D9nQXZ1EYA4W9bfGwOsOiiHsDs7OYhPKaSPdRnIxu
 VEIK1d+/Ud3mMXerBAdRZcV6b4hXENQP3DZh/GJGNujmdQCbzND3K2+MTfTRoFowK2Kr
 gfQB7UniUi/9UsMEnzMfNNqfzJM71cwZ4vmzV4l9+e3BQdiT1ylgUiEKmijDG20AMrxk
 eZL1Pvzy2T+LxIFJy8IZ+FbGGDXbklXJmQZOhfnU+/L8XqjrsW7x7M1elxEEWPgAhs1y
 hWksFa5PsYxroDJDNWl8b2m1VAFfBI+hy6raPsCoWiNkND8O/ZK6L2SbrxKap1jkV/4X
 a+Cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796232763; x=1796837563;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=9LHfUY3YhypGzrCOB5gh/gCUD9Wplwtijdwcuyo7/i8=;
 b=lnutH+m0Vhbqb2atuqriigtOIVWMDTM5TD9GnUZp/+iR454YRGCwsWoavGO1k74DKx
 9xo9+NlnzM6LWR8z4ZWye0+SbR4ws6+zCTW6LT8/gnDbWif2cDDafgHIwA8UzbMYo4Sr
 wHt2rfIpTD9coI7pvediTTr6X13WBoXrLU2SxdUfnmsFYqAZkBgaf+C+jHxhep1qCZB1
 emKYGUrLfFXTZ24pAHfWuRnAffdJqhfi0thLU0X6zZFJL+crtWMbGzk5eMalJ3zitlBm
 Ulid6wvVmafxOqjmXYwXBz49ZO7bdSibvKM67Gd1tDMl5MXtGeirT/cpg73qoX/we3nH
 F9TQ==
X-Gm-Message-State: APuU4Z81vcmO/fKYiEbGB1lYJcXfonl6n33WiVO3iQbq2HnODj8Ph//s
 f4nxXSNwyYnhUF3OzlRY846cgueALOS+EYce5VPphWXdlYJf4KUnM7RcEVS0v0jWlyvDFdtKRRH
 m4MV6R4F6Y5LcPq+vByIwGGQub1cJ7rbaBxSp5uTb7DGvHGmCwFPcJ82XrGCSyLPKn5tcPzD2tV
 uzXEEXVg==
X-Gm-Gg: AZFdTZeyqwBczIKqwQ/8J3xJqjT/NYrsCy2mBOfKMpkPgMa3ifPhF74JO+rvVYueyUy
 a06NNGFuT5unwpdkYl/U2Do7LBtGYHXvsvrIMURJmtZrzpk7G0mtSP5mKVNCq/zAYqqPWxe3AE5
 L0hAUiInu3fePGqDBRnGwJvx2lAEBVrn0pU3HOjL3zVDdw1WDvwpHYypxEBoy1Ix7bXHM2gvGWf
 l7/VmA+Wq1NvtSIL2sojO1hcwWBNoj9qJvoO7bO5v0t0xW8HK4P2JnTdQPH5nmU3V7IWaaTYu+0
 dLfOwwj9ttqPPzVDsudaSy9jb9KsppJjvhHOVX38OayUBbjcvj7WlvtcxtRb6R+4+b1Ed/MXO/P
 qZI1/0ARF146jz9yyZM7t4iAPEC007b4bSFK0shLx0xSLqYGnDeqEqCQb1hmXL0cZ/cXufsJncg
 met6QzrLMNrljTsWsx9HLJQVsfkm0HgUyda/KyfnxpDM+dWX2v6qNITB31nY5bIOqPfxkDCD3qv
 hsn9uPcT2564x3oNxPWL1YmCKicurt+J36dp8AE/BFDc0Vg/IsLUs6WOXH/lVqRHkO4VOeHKTdy
 22x65L875rNTwYSP6gUokAsd2k3KxlZaAcIAz+nQCGgwcJrMzrIu9Do56UmAhuCwZeUiUEvBqBE
 rDfkUFAita6Rf+QTlDg05yQqsu6ufMTGS4abkaaQm82X+QtHjD5DFT3BAOeZSAgAMllL70VlKTw
 QO+8v6oKrk580GJw==
X-Received: by 2002:a05:600c:674b:b0:4b2:61e5:b2f4 with SMTP id
 5b1f17b1804b1-4bb8880f25cmr751839705e9.11.1796232762756; 
 Wed, 02 Dec 2026 09:32:42 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe0070470sm2382945e9.14.2026.12.02.09.32.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 09:32:42 -0800 (PST)
X-Google-Original-From: "Lev Stipakov (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 2 Dec 2026 17:32:42 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I00032bd06b32bbc18bce092e2ebd1ec0c5c7b907
X-Gerrit-Change-Number: 2395
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2395?usp=email>
X-Gerrit-Commit: 89a24d8298ed22119bc865dcc5ea2c6964b8bcdb
References: <gerrit.1796232760000.I00032bd06b32bbc18bce092e2ebd1ec0c5c7b907@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MjMyNzYwMDAwLkkwMDAzMmJkMDZiMzJiYmMxOGJjZTA5MmUyZWJkMWVjMGM1YzdiOTA3QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <4c1d06dfb43eef621422fa31022adcbeae520c19-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xYoCH-000000001iH-3HJB
Subject: [Openvpn-devel] [M] Change in openvpn[master]: probe: Move the
 probe TLV rules out of the generic TLV layer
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
 openvpn-devel@lists.sourceforge.net
Cc: "Lev Stipakov \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============1815997117376867936=="
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1815997117376867936==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="h/YhichW5mw="; charset=UTF-8

--h/YhichW5mw=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2395?usp=3Demail

to review the following change=2E
=


Change subject: probe: Move the probe TLV rules out of the generic TLV la=
yer
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

probe: =
Move the probe TLV rules out of the generic TLV layer

ctrl_msg_find_tlv() =
walked a payload for one TLV type and rejected the
message on a second TLV =
of that type or on any TLV it did not understand
that was not marked option=
al=2E Both rules belong to the probe messages,
not to the TLV framing: the =
specification allows several TLVs of a type
unless that type forbids it, an=
d the probe request and probe reply are
the ones that forbid it=2E A later =
message whose TLVs may repeat could not
have used the helper=2E

Move the w=
alk into probe=2Ec as probe_tlv_find(), where the rules it
applies are the =
rules of the messages it parses, and drop the generic
helper=2E ctrl_msg_tl=
v_next() remains the TLV layer's way of walking a
payload, which is what a =
message carrying several TLVs it knows about
will want=2E

No behaviour cha=
nge: the tests that covered the rules now reach them
through probe_request_=
find(), and the ones that only needed a TLV value
decoded take it from ctrl=
_msg_tlv_next()=2E

Change-Id: I00032bd06b32bbc18bce092e2ebd1ec0c5c7b907
Si=
gned-off-by: Lev Stipakov <lev@openvpn=2Enet>
---
M src/openvpn/control_msg=
=2Ec
M src/openvpn/control_msg=2Eh
M src/openvpn/probe=2Ec
M src/openvpn/pr=
obe=2Eh
M tests/unit_tests/openvpn/test_pkt=2Ec
M tests/unit_tests/openvpn/=
test_probe=2Ec
M tests/unit_tests/openvpn/test_probe=2Eh
7 files changed, 8=
7 insertions(+), 101 deletions(-)



  git pull ssh://gerrit=2Eopenvpn=2Ene=
t:29418/openvpn refs/changes/95/2395/1

diff --git a/src/openvpn/control_ms=
g=2Ec b/src/openvpn/control_msg=2Ec
index a77413f=2E=2Ee14355c 100644
--- a=
/src/openvpn/control_msg=2Ec
+++ b/src/openvpn/control_msg=2Ec
@@ -91,32 +9=
1,3 @@
     buf_set_read(value, v, hdr->value_len);
     return true;
 }
-
=
-bool
-ctrl_msg_find_tlv(struct buffer *payload, uint16_t wanted_type, stru=
ct buffer *value)
-{
-    bool found =3D false;
-    while (BLEN(payload) >=
 0)
-    {
-        struct ctrl_msg_tlv_header hdr;
-        struct buffer =
v;
-        if (!ctrl_msg_tlv_next(payload, &hdr, &v))
-        {
-        =
    return false;
-        }
-        if (hdr=2Etype =3D=3D wanted_type)
- =
       {
-            if (found)
-            {
-                return fal=
se; /* the TLV may occur only once */
-            }
-            *value =
=3D v;
-            found =3D true;
-        }
-        else if (!hdr=2Eopt=
ional)
-        {
-            return false; /* a mandatory TLV we do not u=
nderstand, wherever it sits */
-        }
-    }
-    return found;
-}
diff=
 --git a/src/openvpn/control_msg=2Eh b/src/openvpn/control_msg=2Eh
index bf=
3525f=2E=2E307d1f0 100644
--- a/src/openvpn/control_msg=2Eh
+++ b/src/openv=
pn/control_msg=2Eh
@@ -107,32 +107,4 @@
  */
 bool ctrl_msg_tlv_next(struct=
 buffer *buf, struct ctrl_msg_tlv_header *hdr, struct buffer *value);
 
-/*=
*
- * Scan payload for the TLV of type wanted_type, skipping any other TLV =
type
- * that is marked optional=2E
- *
- * This is for messages that carry=
 exactly one mandatory TLV, which is what the
- * probe messages are=2E Any=
 other TLV that is not marked optional invalidates
- * the message wherever=
 it appears, as does a second TLV of wanted_type, so the
- * whole sequence=
 is walked even once the wanted TLV has been found=2E A message
- * carryin=
g several mandatory TLVs walks them with ctrl_msg_tlv_next() instead=2E
- *=

- * The optional flag is consulted only for the types the caller did not a=
sk
- * for: it says whether a TLV may be ignored when its type is not under=
stood,
- * so it carries nothing for wanted_type, which is matched on the t=
ype alone=2E
- *
- * On success value covers exactly the found TLV's value =
bytes; as in
- * ctrl_msg_tlv_next(), a header claiming more bytes than pay=
load holds is
- * rejected rather than reported as found=2E payload is cons=
umed as it is read=2E
- *
- * @param payload      buffer positioned at a TL=
V header
- * @param wanted_type  the TLV type to look for
- * @param value =
       set to a buffer covering the found TLV's value; it points
- *       =
              into payload and owns no storage
- * @return true if the TLV =
was found, false if it is absent or present more
- *         than once, if =
a TLV header or value is malformed or truncated, or if
- *         a TLV we=
 do not understand is not marked optional=2E
- */
-bool ctrl_msg_find_tlv(s=
truct buffer *payload, uint16_t wanted_type, struct buffer *value);
-
 #end=
if /* ifndef CONTROL_MSG_H */
diff --git a/src/openvpn/probe=2Ec b/src/open=
vpn/probe=2Ec
index d7211be=2E=2Ef63b142 100644
--- a/src/openvpn/probe=2Ec=

+++ b/src/openvpn/probe=2Ec
@@ -93,11 +93,55 @@
     return true;
 }
 
+/*=
 Walk the TLVs of a received message and return the value of the one of
+ *=
 wanted_type=2E Both probe TLVs may appear only once in a CONTROL_V2 messag=
e --
+ * the specification says so for the request to rule out amplificatio=
n, and for
+ * the reply because it answers a single request -- so a second=
 one rejects the
+ * message, as does any TLV we do not understand that is =
not marked optional,
+ * wherever it sits=2E Hence the whole sequence is wa=
lked even once the wanted
+ * TLV has been found=2E
+ *
+ * These are rules=
 of the probe messages, not of the TLV framing: the
+ * specification allow=
s repeats of a type unless that type forbids them, so a
+ * message whose T=
LVs do not is parsed with ctrl_msg_tlv_next() directly=2E
+ */
+static bool=

+probe_tlv_find(struct buffer *payload, uint16_t wanted_type, struct buffe=
r *value)
+{
+    bool found =3D false;
+    while (BLEN(payload) > 0)
+   =
 {
+        struct ctrl_msg_tlv_header hdr;
+        struct buffer v;
+    =
    if (!ctrl_msg_tlv_next(payload, &hdr, &v))
+        {
+            retu=
rn false;
+        }
+        if (hdr=2Etype =3D=3D wanted_type)
+        {=

+            if (found)
+            {
+                return false;
+   =
         }
+            *value =3D v;
+            found =3D true;
+       =
 }
+        else if (!hdr=2Eoptional)
+        {
+            /* The option=
al flag is only consulted here, for a type we did not
+             * ask f=
or: it says whether a TLV may be ignored when its type is
+             * n=
ot understood, so it carries nothing for wanted_type=2E */
+            ret=
urn false;
+        }
+    }
+    return found;
+}
+
 bool
 probe_request_f=
ind(struct buffer *payload, struct probe_request *req)
 {
     struct buffe=
r value;
-    return ctrl_msg_find_tlv(payload, TLV_TYPE_PROBE_REQUEST, &va=
lue)
+    return probe_tlv_find(payload, TLV_TYPE_PROBE_REQUEST, &value)
  =
          && probe_request_read(&value, req);
 }
 
@@ -105,7 +149,7 @@
 pro=
be_reply_find(struct buffer *payload, struct probe_reply *reply)
 {
     st=
ruct buffer value;
-    return ctrl_msg_find_tlv(payload, TLV_TYPE_PROBE_RE=
PLY, &value)
+    return probe_tlv_find(payload, TLV_TYPE_PROBE_REPLY, &val=
ue)
            && probe_reply_read(&value, reply);
 }
 
diff --git a/src/o=
penvpn/probe=2Eh b/src/openvpn/probe=2Eh
index cf600fc=2E=2Eec15021 100644
=
--- a/src/openvpn/probe=2Eh
+++ b/src/openvpn/probe=2Eh
@@ -107,7 +107,7 @@=

 /**
  * Read a probe request TLV value from buf=2E
  *
- * buf must cover=
 exactly the TLV's value, as ctrl_msg_find_tlv() returns it=2E
+ * buf must=
 cover exactly the TLV's value, as ctrl_msg_tlv_next() returns it=2E
  * By=
tes beyond the fields understood here are ignored, so a longer value from
 =
 * a future version still parses=2E Flag bits that are not known are kept i=
n
  * flags rather than rejected, for the same reason=2E
@@ -143,8 +143,8 @=
@
  * message and parse it=2E
  *
  * A TLV of another type is skipped if i=
t is marked optional and rejects the
- * whole message if it is not, as ctr=
l_msg_find_tlv() defines=2E payload is
- * consumed as it is read=2E
+ * wh=
ole message if it is not, and a second probe request rejects it too=2E
+ * =
payload is consumed as it is read=2E
  *
  * @param payload  the message pa=
yload, positioned at the first TLV
  * @param req      filled with the prob=
e request on success
diff --git a/tests/unit_tests/openvpn/test_pkt=2Ec b/t=
ests/unit_tests/openvpn/test_pkt=2Ec
index dc5589f=2E=2E0be96c7 100644
--- =
a/tests/unit_tests/openvpn/test_pkt=2Ec
+++ b/tests/unit_tests/openvpn/test=
_pkt=2Ec
@@ -968,12 +968,12 @@
         cmocka_unit_test(test_probe_request=
_too_short),
         cmocka_unit_test(test_probe_reply_too_short),
       =
  cmocka_unit_test(test_probe_reply_flags_contradict),
-        cmocka_unit=
_test(test_find_tlv_value_truncated),
-        cmocka_unit_test(test_find_t=
lv_trailing_bytes),
-        cmocka_unit_test(test_find_tlv_skips_optional_=
after_wanted),
-        cmocka_unit_test(test_find_tlv_rejects_unknown_mand=
atory),
-        cmocka_unit_test(test_find_tlv_rejects_duplicate),
-      =
  cmocka_unit_test(test_find_tlv_empty_payload),
+        cmocka_unit_test(=
test_probe_find_value_truncated),
+        cmocka_unit_test(test_probe_find=
_trailing_bytes),
+        cmocka_unit_test(test_probe_find_skips_optional_=
after_wanted),
+        cmocka_unit_test(test_probe_find_rejects_unknown_ma=
ndatory),
+        cmocka_unit_test(test_probe_find_rejects_duplicate),
+  =
      cmocka_unit_test(test_probe_find_empty_payload),
         cmocka_unit=
_test(test_probe_request_find),
         cmocka_unit_test(test_probe_reques=
t_find_skips_unknown),
         cmocka_unit_test(test_probe_request_find_re=
jects_unknown_mandatory),
diff --git a/tests/unit_tests/openvpn/test_probe=
=2Ec b/tests/unit_tests/openvpn/test_probe=2Ec
index 335f8d6=2E=2E5cccbc7 1=
00644
--- a/tests/unit_tests/openvpn/test_probe=2Ec
+++ b/tests/unit_tests/=
openvpn/test_probe=2Ec
@@ -59,7 +59,7 @@
     assert_int_equal(hdr=2Evalue_=
len, PROBE_REQUEST_LEN);
 
     struct buffer value;
-    assert_true(ctrl_=
msg_find_tlv(&buf, TLV_TYPE_PROBE_REQUEST, &value));
+    assert_true(ctrl_=
msg_tlv_next(&buf, &hdr, &value));
     assert_int_equal(BLEN(&value), PROB=
E_REQUEST_LEN);
 
     struct probe_request out =3D { 0 };
@@ -129,7 +129,7=
 @@
     assert_int_equal(hdr=2Evalue_len, PROBE_REPLY_LEN);
 
     struct =
buffer value;
-    assert_true(ctrl_msg_find_tlv(&buf, TLV_TYPE_PROBE_REPLY=
, &value));
+    assert_true(ctrl_msg_tlv_next(&buf, &hdr, &value));
 
    =
 struct probe_reply out =3D { 0 };
     assert_true(probe_reply_read(&value=
, &out));
@@ -198,8 +198,9 @@
     assert_true(buf_write_u32(&buf, 0x800000=
00));    /* flags, unknown bit set */
     assert_true(buf_write_u32(&buf, =
0x11223344));    /* unknown trailing field */
 
+    struct ctrl_msg_tlv_he=
ader hdr;
     struct buffer value;
-    assert_true(ctrl_msg_find_tlv(&buf=
, TLV_TYPE_PROBE_REQUEST, &value));
+    assert_true(ctrl_msg_tlv_next(&buf=
, &hdr, &value));
     assert_int_equal(BLEN(&value), extended_len);
 
    =
 struct probe_request out =3D { 0 };
@@ -277,8 +278,9 @@
         const str=
uct probe_reply in =3D { =2Erequest_id =3D 1, =2Eflags =3D flags };
       =
  assert_true(probe_reply_write(&buf, &in));
 
+        struct ctrl_msg_tlv=
_header hdr;
         struct buffer value;
-        assert_true(ctrl_msg_fi=
nd_tlv(&buf, TLV_TYPE_PROBE_REPLY, &value));
+        assert_true(ctrl_msg_=
tlv_next(&buf, &hdr, &value));
 
         struct probe_reply out =3D { 0 };=

         assert_int_equal(probe_reply_read(&value, &out), expect_ok);
@@ -=
291,23 +293,23 @@
  * rejected by the scan rather than reported as found --=
 for the TLV being
  * looked for as much as for one that would merely be s=
kipped=2E */
 void
-test_find_tlv_value_truncated(void **state)
+test_probe=
_find_value_truncated(void **state)
 {
     struct gc_arena gc =3D gc_new()=
;
-    struct buffer value;
+    struct probe_request out =3D { 0 };
 
    =
 /* the wanted TLV declares 20 value bytes, only 8 are present */
     stru=
ct buffer buf =3D alloc_buf_gc(128, &gc);
     assert_true(ctrl_msg_tlv_wri=
te_header(&buf, TLV_TYPE_PROBE_REQUEST, false, PROBE_REQUEST_LEN));
     as=
sert_true(buf_write_u64(&buf, 0xdeadbeefULL));
-    assert_false(ctrl_msg_f=
ind_tlv(&buf, TLV_TYPE_PROBE_REQUEST, &value));
+    assert_false(probe_req=
uest_find(&buf, &out));
 
     /* same defect on a TLV that would be skippe=
d: the scan must not walk past
      * the end of the payload looking for t=
he next header */
     struct buffer buf2 =3D alloc_buf_gc(128, &gc);
     =
assert_true(ctrl_msg_tlv_write_header(&buf2, 0x7ff, false, 64));
     asser=
t_true(buf_write_u32(&buf2, 0));
-    assert_false(ctrl_msg_find_tlv(&buf2,=
 TLV_TYPE_PROBE_REQUEST, &value));
+    assert_false(probe_request_find(&bu=
f2, &out));
 
     gc_free(&gc);
 }
@@ -315,10 +317,10 @@
 /* Bytes left ov=
er after the last TLV that are too few for a header make the
  * message ma=
lformed, even when the wanted TLV was already found=2E */
 void
-test_find_=
tlv_trailing_bytes(void **state)
+test_probe_find_trailing_bytes(void **sta=
te)
 {
     struct gc_arena gc =3D gc_new();
-    struct buffer value;
+   =
 struct probe_request out =3D { 0 };
 
     /* 1 to 3 bytes: less than a 4-=
byte TLV header */
     for (int trailing =3D 1; trailing < CTRL_MSG_TLV_HE=
ADER_LEN; trailing++)
@@ -330,7 +332,7 @@
         {
             assert_tr=
ue(buf_write_u8(&buf, 0));
         }
-        assert_false(ctrl_msg_find_t=
lv(&buf, TLV_TYPE_PROBE_REQUEST, &value));
+        assert_false(probe_requ=
est_find(&buf, &out));
     }
 
     gc_free(&gc);
@@ -339,21 +341,18 @@
 /=
* An unknown TLV marked optional after the wanted one is skipped, and the
 =
 * wanted value is still the one returned=2E */
 void
-test_find_tlv_skips_=
optional_after_wanted(void **state)
+test_probe_find_skips_optional_after_w=
anted(void **state)
 {
     struct gc_arena gc =3D gc_new();
     struct bu=
ffer buf =3D alloc_buf_gc(128, &gc);
-    struct buffer value;
 
     const=
 struct probe_request in =3D { =2Erequest_id =3D 1, =2Etimestamp =3D 7 };
 =
    assert_true(probe_request_write(&buf, &in));
     assert_true(ctrl_msg_=
tlv_write_header(&buf, 0x7ff, true, 4));
     assert_true(buf_write_u32(&bu=
f, 0));
 
-    assert_true(ctrl_msg_find_tlv(&buf, TLV_TYPE_PROBE_REQUEST, =
&value));
-    assert_int_equal(BLEN(&value), PROBE_REQUEST_LEN);
     stru=
ct probe_request out =3D { 0 };
-    assert_true(probe_request_read(&value,=
 &out));
+    assert_true(probe_request_find(&buf, &out));
     assert_true=
(out=2Etimestamp =3D=3D 7);
 
     gc_free(&gc);
@@ -363,10 +362,10 @@
  * =
sender requires us to act on, so the scan rejects the message whether that
=
  * TLV comes before or after the wanted one=2E */
 void
-test_find_tlv_rej=
ects_unknown_mandatory(void **state)
+test_probe_find_rejects_unknown_manda=
tory(void **state)
 {
     struct gc_arena gc =3D gc_new();
-    struct buf=
fer value;
+    struct probe_request out =3D { 0 };
     const struct probe=
_request in =3D { =2Erequest_id =3D 1, =2Etimestamp =3D 7 };
 
     struct =
buffer before =3D alloc_buf_gc(128, &gc);
@@ -379,8 +378,8 @@
     assert_t=
rue(ctrl_msg_tlv_write_header(&after, 0x7ff, false, 4));
     assert_true(b=
uf_write_u32(&after, 0xcafef00d));
 
-    assert_false(ctrl_msg_find_tlv(&b=
efore, TLV_TYPE_PROBE_REQUEST, &value));
-    assert_false(ctrl_msg_find_tl=
v(&after, TLV_TYPE_PROBE_REQUEST, &value));
+    assert_false(probe_request=
_find(&before, &out));
+    assert_false(probe_request_find(&after, &out));=

 
     gc_free(&gc);
 }
@@ -388,16 +387,16 @@
 /* The wanted TLV may occur=
 only once: a second one rejects the message=2E Repeats
  * of an unknown T=
LV marked optional are skipped like any other=2E */
 void
-test_find_tlv_re=
jects_duplicate(void **state)
+test_probe_find_rejects_duplicate(void **sta=
te)
 {
     struct gc_arena gc =3D gc_new();
-    struct buffer value;
+   =
 struct probe_request out =3D { 0 };
     const struct probe_request in =3D=
 { =2Erequest_id =3D 1 };
 
     struct buffer buf =3D alloc_buf_gc(128, &g=
c);
     assert_true(probe_request_write(&buf, &in));
     assert_true(prob=
e_request_write(&buf, &in));
-    assert_false(ctrl_msg_find_tlv(&buf, TLV_=
TYPE_PROBE_REQUEST, &value));
+    assert_false(probe_request_find(&buf, &o=
ut));
 
     buf =3D alloc_buf_gc(128, &gc);
     for (int i =3D 0; i < 2; =
i++)
@@ -406,20 +405,20 @@
         assert_true(buf_write_u32(&buf, 0));
  =
   }
     assert_true(probe_request_write(&buf, &in));
-    assert_true(ctr=
l_msg_find_tlv(&buf, TLV_TYPE_PROBE_REQUEST, &value));
+    assert_true(pro=
be_request_find(&buf, &out));
 
     gc_free(&gc);
 }
 
 /* An empty payloa=
d holds no TLV=2E */
 void
-test_find_tlv_empty_payload(void **state)
+test=
_probe_find_empty_payload(void **state)
 {
     struct gc_arena gc =3D gc_n=
ew();
     struct buffer buf =3D alloc_buf_gc(16, &gc);
-    struct buffer =
value;
+    struct probe_request out =3D { 0 };
 
-    assert_false(ctrl_ms=
g_find_tlv(&buf, TLV_TYPE_PROBE_REQUEST, &value));
+    assert_false(probe_=
request_find(&buf, &out));
 
     gc_free(&gc);
 }
diff --git a/tests/unit_=
tests/openvpn/test_probe=2Eh b/tests/unit_tests/openvpn/test_probe=2Eh
inde=
x ee61754=2E=2E04f661e 100644
--- a/tests/unit_tests/openvpn/test_probe=2Eh=

+++ b/tests/unit_tests/openvpn/test_probe=2Eh
@@ -39,17 +39,17 @@
 
 void =
test_probe_reply_flags_contradict(void **state);
 
-void test_find_tlv_valu=
e_truncated(void **state);
+void test_probe_find_value_truncated(void **sta=
te);
 
-void test_find_tlv_trailing_bytes(void **state);
+void test_probe_f=
ind_trailing_bytes(void **state);
 
-void test_find_tlv_skips_optional_afte=
r_wanted(void **state);
+void test_probe_find_skips_optional_after_wanted(v=
oid **state);
 
-void test_find_tlv_rejects_unknown_mandatory(void **state)=
;
+void test_probe_find_rejects_unknown_mandatory(void **state);
 
-void te=
st_find_tlv_rejects_duplicate(void **state);
+void test_probe_find_rejects_=
duplicate(void **state);
 
-void test_find_tlv_empty_payload(void **state);=

+void test_probe_find_empty_payload(void **state);
 
 void test_probe_requ=
est_find(void **state);
 

-- 
To view, visit https://gerrit=2Eopenvpn=2Ene=
t/c/openvpn/+/2395?usp=3Demail
To unsubscribe, or for help writing mail fil=
ters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-Mes=
sageType: newchange
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Ch=
ange-Id: I00032bd06b32bbc18bce092e2ebd1ec0c5c7b907
Gerrit-Change-Number: 23=
95
Gerrit-PatchSet: 1
Gerrit-Owner: Lev Stipakov <lstipakov@gmail=2Ecom>
Ge=
rrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn=
-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Arne Sch=
wabe <arne-openvpn@rfc2549=2Eorg>

--h/YhichW5mw=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Lev Stipakov would like Arne =
Schwabe to <strong>review</strong> this change=2E
</p><p><a href=3D"https:/=
/gerrit=2Eopenvpn=2Enet/c/openvpn/+/2395?usp=3Demail">View Change</a></p><p=
re class=3D"blocks" style=3D"font-family: monospace,monospace; white-space:=
 pre-wrap;">probe: Move the probe TLV rules out of the generic TLV layer<br=
><br>ctrl_msg_find_tlv() walked a payload for one TLV type and rejected the=
<br>message on a second TLV of that type or on any TLV it did not understan=
d<br>that was not marked optional=2E Both rules belong to the probe message=
s,<br>not to the TLV framing: the specification allows several TLVs of a ty=
pe<br>unless that type forbids it, and the probe request and probe reply ar=
e<br>the ones that forbid it=2E A later message whose TLVs may repeat could=
 not<br>have used the helper=2E<br><br>Move the walk into probe=2Ec as prob=
e_tlv_find(), where the rules it<br>applies are the rules of the messages i=
t parses, and drop the generic<br>helper=2E ctrl_msg_tlv_next() remains the=
 TLV layer&#39;s way of walking a<br>payload, which is what a message carry=
ing several TLVs it knows about<br>will want=2E<br><br>No behaviour change:=
 the tests that covered the rules now reach them<br>through probe_request_f=
ind(), and the ones that only needed a TLV value<br>decoded take it from ct=
rl_msg_tlv_next()=2E<br><br>Change-Id: I00032bd06b32bbc18bce092e2ebd1ec0c5c=
7b907<br>Signed-off-by: Lev Stipakov &lt;lev@openvpn=2Enet&gt;<br>---<br>M =
src/openvpn/control_msg=2Ec<br>M src/openvpn/control_msg=2Eh<br>M src/openv=
pn/probe=2Ec<br>M src/openvpn/probe=2Eh<br>M tests/unit_tests/openvpn/test_=
pkt=2Ec<br>M tests/unit_tests/openvpn/test_probe=2Ec<br>M tests/unit_tests/=
openvpn/test_probe=2Eh<br>7 files changed, 87 insertions(+), 101 deletions(=
-)<br><br></pre><pre class=3D"blocks" style=3D"font-family: monospace,monos=
pace; white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/o=
penvpn refs/changes/95/2395/1</pre><pre style=3D"font-family: monospace,mon=
ospace; white-space: pre-wrap;"><span>diff --git a/src/openvpn/control_msg=
=2Ec b/src/openvpn/control_msg=2Ec</span><br><span>index a77413f=2E=2Ee1435=
5c 100644</span><br><span>--- a/src/openvpn/control_msg=2Ec</span><br><span=
>+++ b/src/openvpn/control_msg=2Ec</span><br><span>@@ -91,32 +91,3 @@</span=
><br><span>     buf_set_read(value, v, hdr-&gt;value_len);</span><br><span>=
     return true;</span><br><span> }</span><br><span style=3D"color: hsl(0,=
 100%, 40%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%);">-bool</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-ctrl_msg_find_tlv(struc=
t buffer *payload, uint16_t wanted_type, struct buffer *value)</span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">-{</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-    bool found =3D false;</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-    while (BLEN(payload) &gt; 0)</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-    {</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-        struct ctrl_msg_tlv_header hdr;</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-        struct buffer v;</span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">-        if (!ctrl_msg_tlv_next(pay=
load, &amp;hdr, &amp;v))</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-        {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-         =
   return false;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-     =
   }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        if (hdr=
=2Etype =3D=3D wanted_type)</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-        {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-      =
      if (found)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-     =
       {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-             =
   return false; /* the TLV may occur only once */</span><br><span style=3D=
"color: hsl(0, 100%, 40%);">-            }</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-            *value =3D v;</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-            found =3D true;</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-        }</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-        else if (!hdr=2Eoptional)</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-        {</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-            return false; /* a mandatory TLV we do not =
understand, wherever it sits */</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-        }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-  =
  }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    return found;<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-}</span><br><span>diff=
 --git a/src/openvpn/control_msg=2Eh b/src/openvpn/control_msg=2Eh</span><b=
r><span>index bf3525f=2E=2E307d1f0 100644</span><br><span>--- a/src/openvpn=
/control_msg=2Eh</span><br><span>+++ b/src/openvpn/control_msg=2Eh</span><b=
r><span>@@ -107,32 +107,4 @@</span><br><span>  */</span><br><span> bool ctr=
l_msg_tlv_next(struct buffer *buf, struct ctrl_msg_tlv_header *hdr, struct =
buffer *value);</span><br><span> </span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-/**</span><br><span style=3D"color: hsl(0, 100%, 40%);">- * Sca=
n payload for the TLV of type wanted_type, skipping any other TLV type</spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">- * that is marked optional=
=2E</span><br><span style=3D"color: hsl(0, 100%, 40%);">- *</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">- * This is for messages that carry ex=
actly one mandatory TLV, which is what the</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">- * probe messages are=2E Any other TLV that is not mar=
ked optional invalidates</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">- * the message wherever it appears, as does a second TLV of wanted_type,=
 so the</span><br><span style=3D"color: hsl(0, 100%, 40%);">- * whole seque=
nce is walked even once the wanted TLV has been found=2E A message</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">- * carrying several mandatory =
TLVs walks them with ctrl_msg_tlv_next() instead=2E</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">- *</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">- * The optional flag is consulted only for the types the calle=
r did not ask</span><br><span style=3D"color: hsl(0, 100%, 40%);">- * for: =
it says whether a TLV may be ignored when its type is not understood,</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">- * so it carries nothing fo=
r wanted_type, which is matched on the type alone=2E</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">- *</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">- * On success value covers exactly the found TLV&#39;s value b=
ytes; as in</span><br><span style=3D"color: hsl(0, 100%, 40%);">- * ctrl_ms=
g_tlv_next(), a header claiming more bytes than payload holds is</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">- * rejected rather than reported=
 as found=2E payload is consumed as it is read=2E</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">- *</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">- * @param payload      buffer positioned at a TLV header</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">- * @param wanted_type  the TLV =
type to look for</span><br><span style=3D"color: hsl(0, 100%, 40%);">- * @p=
aram value        set to a buffer covering the found TLV&#39;s value; it po=
ints</span><br><span style=3D"color: hsl(0, 100%, 40%);">- *               =
      into payload and owns no storage</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">- * @return true if the TLV was found, false if it is absen=
t or present more</span><br><span style=3D"color: hsl(0, 100%, 40%);">- *  =
       than once, if a TLV header or value is malformed or truncated, or if=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">- *         a TLV we d=
o not understand is not marked optional=2E</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">- */</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-bool ctrl_msg_find_tlv(struct buffer *payload, uint16_t wanted_type, str=
uct buffer *value);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</=
span><br><span> #endif /* ifndef CONTROL_MSG_H */</span><br><span>diff --gi=
t a/src/openvpn/probe=2Ec b/src/openvpn/probe=2Ec</span><br><span>index d72=
11be=2E=2Ef63b142 100644</span><br><span>--- a/src/openvpn/probe=2Ec</span>=
<br><span>+++ b/src/openvpn/probe=2Ec</span><br><span>@@ -93,11 +93,55 @@</=
span><br><span>     return true;</span><br><span> }</span><br><span> </span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+/* Walk the TLVs of a rec=
eived message and return the value of the one of</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+ * wanted_type=2E Both probe TLVs may appear o=
nly once in a CONTROL_V2 message --</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+ * the specification says so for the request to rule out am=
plification, and for</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+ * the reply because it answers a single request -- so a second one reject=
s the</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * message, as=
 does any TLV we do not understand that is not marked optional,</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+ * wherever it sits=2E Hence th=
e whole sequence is walked even once the wanted</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+ * TLV has been found=2E</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+ * These are rules of the probe messages, not of the TLV f=
raming: the</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * speci=
fication allows repeats of a type unless that type forbids them, so a</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+ * message whose TLVs do =
not is parsed with ctrl_msg_tlv_next() directly=2E</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+ */</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+static bool</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+probe_tlv_find(struct buffer *payload, uint16_t wanted_type, struct =
buffer *value)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    bool found =3D fals=
e;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    while (BLEN(p=
ayload) &gt; 0)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        struct ctr=
l_msg_tlv_header hdr;</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+        struct buffer v;</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+        if (!ctrl_msg_tlv_next(payload, &amp;hdr, &amp;v))</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+            return false;</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        if (hdr=2Etype =3D=3D wanted_type=
)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        {</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+            if (found)</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+            {</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+                return false;</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+            }</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+            *value =3D v;</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+            found =3D=
 true;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+        else if (!hdr=
=2Eoptional)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
 {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            /* Th=
e optional flag is only consulted here, for a type we did not</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+             * ask for: it says w=
hether a TLV may be ignored when its type is</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+             * not understood, so it carries nothi=
ng for wanted_type=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+            return false;</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+        }</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    return fo=
und;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+</span><br><span> bool</span><br>=
<span> probe_request_find(struct buffer *payload, struct probe_request *req=
)</span><br><span> {</span><br><span>     struct buffer value;</span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">-    return ctrl_msg_find_tlv(paylo=
ad, TLV_TYPE_PROBE_REQUEST, &amp;value)</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    return probe_tlv_find(payload, TLV_TYPE_PROBE_REQUE=
ST, &amp;value)</span><br><span>            &amp;&amp; probe_request_read(&=
amp;value, req);</span><br><span> }</span><br><span> </span><br><span>@@ -1=
05,7 +149,7 @@</span><br><span> probe_reply_find(struct buffer *payload, st=
ruct probe_reply *reply)</span><br><span> {</span><br><span>     struct buf=
fer value;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    return =
ctrl_msg_find_tlv(payload, TLV_TYPE_PROBE_REPLY, &amp;value)</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    return probe_tlv_find(payload,=
 TLV_TYPE_PROBE_REPLY, &amp;value)</span><br><span>            &amp;&amp; p=
robe_reply_read(&amp;value, reply);</span><br><span> }</span><br><span> </s=
pan><br><span>diff --git a/src/openvpn/probe=2Eh b/src/openvpn/probe=2Eh</s=
pan><br><span>index cf600fc=2E=2Eec15021 100644</span><br><span>--- a/src/o=
penvpn/probe=2Eh</span><br><span>+++ b/src/openvpn/probe=2Eh</span><br><spa=
n>@@ -107,7 +107,7 @@</span><br><span> /**</span><br><span>  * Read a probe=
 request TLV value from buf=2E</span><br><span>  *</span><br><span style=3D=
"color: hsl(0, 100%, 40%);">- * buf must cover exactly the TLV&#39;s value,=
 as ctrl_msg_find_tlv() returns it=2E</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+ * buf must cover exactly the TLV&#39;s value, as ctrl_ms=
g_tlv_next() returns it=2E</span><br><span>  * Bytes beyond the fields unde=
rstood here are ignored, so a longer value from</span><br><span>  * a futur=
e version still parses=2E Flag bits that are not known are kept in</span><b=
r><span>  * flags rather than rejected, for the same reason=2E</span><br><s=
pan>@@ -143,8 +143,8 @@</span><br><span>  * message and parse it=2E</span><=
br><span>  *</span><br><span>  * A TLV of another type is skipped if it is =
marked optional and rejects the</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">- * whole message if it is not, as ctrl_msg_find_tlv() defines=2E =
payload is</span><br><span style=3D"color: hsl(0, 100%, 40%);">- * consumed=
 as it is read=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *=
 whole message if it is not, and a second probe request rejects it too=2E</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * payload is consume=
d as it is read=2E</span><br><span>  *</span><br><span>  * @param payload  =
the message payload, positioned at the first TLV</span><br><span>  * @param=
 req      filled with the probe request on success</span><br><span>diff --g=
it a/tests/unit_tests/openvpn/test_pkt=2Ec b/tests/unit_tests/openvpn/test_=
pkt=2Ec</span><br><span>index dc5589f=2E=2E0be96c7 100644</span><br><span>-=
-- a/tests/unit_tests/openvpn/test_pkt=2Ec</span><br><span>+++ b/tests/unit=
_tests/openvpn/test_pkt=2Ec</span><br><span>@@ -968,12 +968,12 @@</span><br=
><span>         cmocka_unit_test(test_probe_request_too_short),</span><br><=
span>         cmocka_unit_test(test_probe_reply_too_short),</span><br><span=
>         cmocka_unit_test(test_probe_reply_flags_contradict),</span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">-        cmocka_unit_test(test_find=
_tlv_value_truncated),</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-        cmocka_unit_test(test_find_tlv_trailing_bytes),</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-        cmocka_unit_test(test_find_tlv_s=
kips_optional_after_wanted),</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-        cmocka_unit_test(test_find_tlv_rejects_unknown_mandatory),</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-        cmocka_unit_tes=
t(test_find_tlv_rejects_duplicate),</span><br><span style=3D"color: hsl(0, =
100%, 40%);">-        cmocka_unit_test(test_find_tlv_empty_payload),</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+        cmocka_unit_test(t=
est_probe_find_value_truncated),</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+        cmocka_unit_test(test_probe_find_trailing_bytes),</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+        cmocka_unit_test=
(test_probe_find_skips_optional_after_wanted),</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+        cmocka_unit_test(test_probe_find_rejects=
_unknown_mandatory),</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+        cmocka_unit_test(test_probe_find_rejects_duplicate),</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+        cmocka_unit_test(test_pro=
be_find_empty_payload),</span><br><span>         cmocka_unit_test(test_prob=
e_request_find),</span><br><span>         cmocka_unit_test(test_probe_reque=
st_find_skips_unknown),</span><br><span>         cmocka_unit_test(test_prob=
e_request_find_rejects_unknown_mandatory),</span><br><span>diff --git a/tes=
ts/unit_tests/openvpn/test_probe=2Ec b/tests/unit_tests/openvpn/test_probe=
=2Ec</span><br><span>index 335f8d6=2E=2E5cccbc7 100644</span><br><span>--- =
a/tests/unit_tests/openvpn/test_probe=2Ec</span><br><span>+++ b/tests/unit_=
tests/openvpn/test_probe=2Ec</span><br><span>@@ -59,7 +59,7 @@</span><br><s=
pan>     assert_int_equal(hdr=2Evalue_len, PROBE_REQUEST_LEN);</span><br><s=
pan> </span><br><span>     struct buffer value;</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-    assert_true(ctrl_msg_find_tlv(&amp;buf, TLV_T=
YPE_PROBE_REQUEST, &amp;value));</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    assert_true(ctrl_msg_tlv_next(&amp;buf, &amp;hdr, &amp;val=
ue));</span><br><span>     assert_int_equal(BLEN(&amp;value), PROBE_REQUEST=
_LEN);</span><br><span> </span><br><span>     struct probe_request out =3D =
{ 0 };</span><br><span>@@ -129,7 +129,7 @@</span><br><span>     assert_int_=
equal(hdr=2Evalue_len, PROBE_REPLY_LEN);</span><br><span> </span><br><span>=
     struct buffer value;</span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-    assert_true(ctrl_msg_find_tlv(&amp;buf, TLV_TYPE_PROBE_REPLY, &amp;=
value));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_=
true(ctrl_msg_tlv_next(&amp;buf, &amp;hdr, &amp;value));</span><br><span> <=
/span><br><span>     struct probe_reply out =3D { 0 };</span><br><span>    =
 assert_true(probe_reply_read(&amp;value, &amp;out));</span><br><span>@@ -1=
98,8 +198,9 @@</span><br><span>     assert_true(buf_write_u32(&amp;buf, 0x8=
0000000));    /* flags, unknown bit set */</span><br><span>     assert_true=
(buf_write_u32(&amp;buf, 0x11223344));    /* unknown trailing field */</spa=
n><br><span> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+    st=
ruct ctrl_msg_tlv_header hdr;</span><br><span>     struct buffer value;</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-    assert_true(ctrl_msg_=
find_tlv(&amp;buf, TLV_TYPE_PROBE_REQUEST, &amp;value));</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    assert_true(ctrl_msg_tlv_next(&amp=
;buf, &amp;hdr, &amp;value));</span><br><span>     assert_int_equal(BLEN(&a=
mp;value), extended_len);</span><br><span> </span><br><span>     struct pro=
be_request out =3D { 0 };</span><br><span>@@ -277,8 +278,9 @@</span><br><sp=
an>         const struct probe_reply in =3D { =2Erequest_id =3D 1, =2Eflags=
 =3D flags };</span><br><span>         assert_true(probe_reply_write(&amp;b=
uf, &amp;in));</span><br><span> </span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+        struct ctrl_msg_tlv_header hdr;</span><br><span>      =
   struct buffer value;</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-        assert_true(ctrl_msg_find_tlv(&amp;buf, TLV_TYPE_PROBE_REPLY, &am=
p;value));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        a=
ssert_true(ctrl_msg_tlv_next(&amp;buf, &amp;hdr, &amp;value));</span><br><s=
pan> </span><br><span>         struct probe_reply out =3D { 0 };</span><br>=
<span>         assert_int_equal(probe_reply_read(&amp;value, &amp;out), exp=
ect_ok);</span><br><span>@@ -291,23 +293,23 @@</span><br><span>  * rejected=
 by the scan rather than reported as found -- for the TLV being</span><br><=
span>  * looked for as much as for one that would merely be skipped=2E */</=
span><br><span> void</span><br><span style=3D"color: hsl(0, 100%, 40%);">-t=
est_find_tlv_value_truncated(void **state)</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+test_probe_find_value_truncated(void **state)</span>=
<br><span> {</span><br><span>     struct gc_arena gc =3D gc_new();</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-    struct buffer value;</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct probe_request =
out =3D { 0 };</span><br><span> </span><br><span>     /* the wanted TLV dec=
lares 20 value bytes, only 8 are present */</span><br><span>     struct buf=
fer buf =3D alloc_buf_gc(128, &amp;gc);</span><br><span>     assert_true(ct=
rl_msg_tlv_write_header(&amp;buf, TLV_TYPE_PROBE_REQUEST, false, PROBE_REQU=
EST_LEN));</span><br><span>     assert_true(buf_write_u64(&amp;buf, 0xdeadb=
eefULL));</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    assert_f=
alse(ctrl_msg_find_tlv(&amp;buf, TLV_TYPE_PROBE_REQUEST, &amp;value));</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_false(probe_r=
equest_find(&amp;buf, &amp;out));</span><br><span> </span><br><span>     /*=
 same defect on a TLV that would be skipped: the scan must not walk past</s=
pan><br><span>      * the end of the payload looking for the next header */=
</span><br><span>     struct buffer buf2 =3D alloc_buf_gc(128, &amp;gc);</s=
pan><br><span>     assert_true(ctrl_msg_tlv_write_header(&amp;buf2, 0x7ff, =
false, 64));</span><br><span>     assert_true(buf_write_u32(&amp;buf2, 0));=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    assert_false(ctrl=
_msg_find_tlv(&amp;buf2, TLV_TYPE_PROBE_REQUEST, &amp;value));</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    assert_false(probe_request_f=
ind(&amp;buf2, &amp;out));</span><br><span> </span><br><span>     gc_free(&=
amp;gc);</span><br><span> }</span><br><span>@@ -315,10 +317,10 @@</span><br=
><span> /* Bytes left over after the last TLV that are too few for a header=
 make the</span><br><span>  * message malformed, even when the wanted TLV w=
as already found=2E */</span><br><span> void</span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-test_find_tlv_trailing_bytes(void **state)</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+test_probe_find_trailing_byte=
s(void **state)</span><br><span> {</span><br><span>     struct gc_arena gc =
=3D gc_new();</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    stru=
ct buffer value;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 struct probe_request out =3D { 0 };</span><br><span> </span><br><span>    =
 /* 1 to 3 bytes: less than a 4-byte TLV header */</span><br><span>     for=
 (int trailing =3D 1; trailing &lt; CTRL_MSG_TLV_HEADER_LEN; trailing++)</s=
pan><br><span>@@ -330,7 +332,7 @@</span><br><span>         {</span><br><spa=
n>             assert_true(buf_write_u8(&amp;buf, 0));</span><br><span>    =
     }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        assert_=
false(ctrl_msg_find_tlv(&amp;buf, TLV_TYPE_PROBE_REQUEST, &amp;value));</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+        assert_false(pr=
obe_request_find(&amp;buf, &amp;out));</span><br><span>     }</span><br><sp=
an> </span><br><span>     gc_free(&amp;gc);</span><br><span>@@ -339,21 +341=
,18 @@</span><br><span> /* An unknown TLV marked optional after the wanted =
one is skipped, and the</span><br><span>  * wanted value is still the one r=
eturned=2E */</span><br><span> void</span><br><span style=3D"color: hsl(0, =
100%, 40%);">-test_find_tlv_skips_optional_after_wanted(void **state)</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+test_probe_find_skips_opt=
ional_after_wanted(void **state)</span><br><span> {</span><br><span>     st=
ruct gc_arena gc =3D gc_new();</span><br><span>     struct buffer buf =3D a=
lloc_buf_gc(128, &amp;gc);</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-    struct buffer value;</span><br><span> </span><br><span>     const =
struct probe_request in =3D { =2Erequest_id =3D 1, =2Etimestamp =3D 7 };</s=
pan><br><span>     assert_true(probe_request_write(&amp;buf, &amp;in));</sp=
an><br><span>     assert_true(ctrl_msg_tlv_write_header(&amp;buf, 0x7ff, tr=
ue, 4));</span><br><span>     assert_true(buf_write_u32(&amp;buf, 0));</spa=
n><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-    asse=
rt_true(ctrl_msg_find_tlv(&amp;buf, TLV_TYPE_PROBE_REQUEST, &amp;value));</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-    assert_int_equal(BL=
EN(&amp;value), PROBE_REQUEST_LEN);</span><br><span>     struct probe_reque=
st out =3D { 0 };</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    =
assert_true(probe_request_read(&amp;value, &amp;out));</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    assert_true(probe_request_find(&amp;=
buf, &amp;out));</span><br><span>     assert_true(out=2Etimestamp =3D=3D 7)=
;</span><br><span> </span><br><span>     gc_free(&amp;gc);</span><br><span>=
@@ -363,10 +362,10 @@</span><br><span>  * sender requires us to act on, so =
the scan rejects the message whether that</span><br><span>  * TLV comes bef=
ore or after the wanted one=2E */</span><br><span> void</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-test_find_tlv_rejects_unknown_mandatory(v=
oid **state)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+test_pr=
obe_find_rejects_unknown_mandatory(void **state)</span><br><span> {</span><=
br><span>     struct gc_arena gc =3D gc_new();</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-    struct buffer value;</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    struct probe_request out =3D { 0 };</span=
><br><span>     const struct probe_request in =3D { =2Erequest_id =3D 1, =
=2Etimestamp =3D 7 };</span><br><span> </span><br><span>     struct buffer =
before =3D alloc_buf_gc(128, &amp;gc);</span><br><span>@@ -379,8 +378,8 @@<=
/span><br><span>     assert_true(ctrl_msg_tlv_write_header(&amp;after, 0x7f=
f, false, 4));</span><br><span>     assert_true(buf_write_u32(&amp;after, 0=
xcafef00d));</span><br><span> </span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-    assert_false(ctrl_msg_find_tlv(&amp;before, TLV_TYPE_PROBE_REQ=
UEST, &amp;value));</span><br><span style=3D"color: hsl(0, 100%, 40%);">-  =
  assert_false(ctrl_msg_find_tlv(&amp;after, TLV_TYPE_PROBE_REQUEST, &amp;v=
alue));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_f=
alse(probe_request_find(&amp;before, &amp;out));</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    assert_false(probe_request_find(&amp;after=
, &amp;out));</span><br><span> </span><br><span>     gc_free(&amp;gc);</spa=
n><br><span> }</span><br><span>@@ -388,16 +387,16 @@</span><br><span> /* Th=
e wanted TLV may occur only once: a second one rejects the message=2E Repea=
ts</span><br><span>  * of an unknown TLV marked optional are skipped like a=
ny other=2E */</span><br><span> void</span><br><span style=3D"color: hsl(0,=
 100%, 40%);">-test_find_tlv_rejects_duplicate(void **state)</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+test_probe_find_rejects_duplicate(=
void **state)</span><br><span> {</span><br><span>     struct gc_arena gc =
=3D gc_new();</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    stru=
ct buffer value;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 struct probe_request out =3D { 0 };</span><br><span>     const struct prob=
e_request in =3D { =2Erequest_id =3D 1 };</span><br><span> </span><br><span=
>     struct buffer buf =3D alloc_buf_gc(128, &amp;gc);</span><br><span>   =
  assert_true(probe_request_write(&amp;buf, &amp;in));</span><br><span>    =
 assert_true(probe_request_write(&amp;buf, &amp;in));</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-    assert_false(ctrl_msg_find_tlv(&amp;buf=
, TLV_TYPE_PROBE_REQUEST, &amp;value));</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    assert_false(probe_request_find(&amp;buf, &amp;out)=
);</span><br><span> </span><br><span>     buf =3D alloc_buf_gc(128, &amp;gc=
);</span><br><span>     for (int i =3D 0; i &lt; 2; i++)</span><br><span>@@=
 -406,20 +405,20 @@</span><br><span>         assert_true(buf_write_u32(&amp=
;buf, 0));</span><br><span>     }</span><br><span>     assert_true(probe_re=
quest_write(&amp;buf, &amp;in));</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-    assert_true(ctrl_msg_find_tlv(&amp;buf, TLV_TYPE_PROBE_REQUE=
ST, &amp;value));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  assert_true(probe_request_find(&amp;buf, &amp;out));</span><br><span> </s=
pan><br><span>     gc_free(&amp;gc);</span><br><span> }</span><br><span> </=
span><br><span> /* An empty payload holds no TLV=2E */</span><br><span> voi=
d</span><br><span style=3D"color: hsl(0, 100%, 40%);">-test_find_tlv_empty_=
payload(void **state)</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+test_probe_find_empty_payload(void **state)</span><br><span> {</span><br>=
<span>     struct gc_arena gc =3D gc_new();</span><br><span>     struct buf=
fer buf =3D alloc_buf_gc(16, &amp;gc);</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-    struct buffer value;</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    struct probe_request out =3D { 0 };</span><br><sp=
an> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-    assert_false(=
ctrl_msg_find_tlv(&amp;buf, TLV_TYPE_PROBE_REQUEST, &amp;value));</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    assert_false(probe_reques=
t_find(&amp;buf, &amp;out));</span><br><span> </span><br><span>     gc_free=
(&amp;gc);</span><br><span> }</span><br><span>diff --git a/tests/unit_tests=
/openvpn/test_probe=2Eh b/tests/unit_tests/openvpn/test_probe=2Eh</span><br=
><span>index ee61754=2E=2E04f661e 100644</span><br><span>--- a/tests/unit_t=
ests/openvpn/test_probe=2Eh</span><br><span>+++ b/tests/unit_tests/openvpn/=
test_probe=2Eh</span><br><span>@@ -39,17 +39,17 @@</span><br><span> </span>=
<br><span> void test_probe_reply_flags_contradict(void **state);</span><br>=
<span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-void test_find=
_tlv_value_truncated(void **state);</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+void test_probe_find_value_truncated(void **state);</span><=
br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-void test_f=
ind_tlv_trailing_bytes(void **state);</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+void test_probe_find_trailing_bytes(void **state);</span>=
<br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-void test_=
find_tlv_skips_optional_after_wanted(void **state);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+void test_probe_find_skips_optional_after=
_wanted(void **state);</span><br><span> </span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-void test_find_tlv_rejects_unknown_mandatory(void **stat=
e);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+void test_probe_=
find_rejects_unknown_mandatory(void **state);</span><br><span> </span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-void test_find_tlv_rejects_duplic=
ate(void **state);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+v=
oid test_probe_find_rejects_duplicate(void **state);</span><br><span> </spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">-void test_find_tlv_empty_p=
ayload(void **state);</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+void test_probe_find_empty_payload(void **state);</span><br><span> </span=
><br><span> void test_probe_request_find(void **state);</span><br></pre><p>=
To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2395?u=
sp=3Demail">change 2395</a>=2E To unsubscribe, or for help writing mail fil=
ters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail"=
>settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMes=
sage"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/Vi=
ewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/o=
penvpn/+/2395?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"=
/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: newchange =
</div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div sty=
le=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:non=
e"> Gerrit-Change-Id: I00032bd06b32bbc18bce092e2ebd1ec0c5c7b907 </div>
<div=
 style=3D"display:none"> Gerrit-Change-Number: 2395 </div>
<div style=3D"di=
splay:none"> Gerrit-PatchSet: 1 </div>
<div style=3D"display:none"> Gerrit-=
Owner: Lev Stipakov &lt;lstipakov@gmail=2Ecom&gt; </div>
<div style=3D"disp=
lay:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt;=
 </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-d=
evel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerr=
it-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>

</bod=
y></html>
--h/YhichW5mw=--


--===============1815997117376867936==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============1815997117376867936==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============1815997117376867936==--

