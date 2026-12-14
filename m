Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 994D3606A327
	for <openvpn-devel@archiver.kernel.org>; Mon, 14 Dec 2026 10:02:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=MFTgy/9R;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=YXMSamU/;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=apoEPRiv;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=RiRgP/+C
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=E4gIWEN/UffyzQOkb0choLEJKNEIh4yTLkX24HT7Gn0=; b=MFTgy/9Rj01uAnWi08b5IMpBuv
	cvoo8rZc6JspJvjty+8eDfyk6b80QVcjsvHAcVYvc4FWPZuOawntIlZzshl8rPNKzNBN9TxalFRB/
	U1reZMMJ/nUqC+Yby2X3ckjTM9vuwSZLsp1v4E82xTbaVjJT8H5e3yxnvsHMBYdnd64U=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xd2sp-000000001Ux-1FN4;
	Mon, 14 Dec 2026 10:02:15 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xd2sn-000000001Uk-2wgc
 for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 10:02:13 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=OTmel4Md3rRBpXBhMjDQyrmMXiqweSPU+PIMoyxH8U0=; b=YXMSamU/HC4SNFjOuwo7hI1BDk
 wMmJYB/oblrBNpyEm2CmfiWmgohA0eBLe3Eo+fqrINzr39u9q8eNgCPi3QCUl/qYcICRtSSLFt5mp
 QfCv8KHKzbzMtb/2NKR4pxUx2v0C6PSXnfVg+x7rMbkMFnU33MJNDF+1OE+IPTPBajko=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=OTmel4Md3rRBpXBhMjDQyrmMXiqweSPU+PIMoyxH8U0=; b=apoEPRivJCJzld6O5Zy4I9RcqU
 /Wd7bwCc/H4b3hdpxR4w4K8qGNSwy/WPjYMMDbGjfUQ59m0v2Fvuyn8kCBlNUkzv3CfHQfJD+5xEs
 9+cOn+AaXbrFXxUYJ94sMoKi/VlycathfgWpVTgyOoYdN4N855uhItew5u0gdrmXVE/4=;
Received: from mail-wm1-f43.google.com ([209.85.128.43])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xd2sk-0000000072c-2f13 for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 10:02:13 +0000
Received: by mail-wm1-f43.google.com with SMTP id
 5b1f17b1804b1-4a35a60499eso25167245e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 14 Dec 2026 02:02:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797242524; x=1797847324; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=OTmel4Md3rRBpXBhMjDQyrmMXiqweSPU+PIMoyxH8U0=;
 b=RiRgP/+C4a6SKjBeQF5mPhsjl+BF8f+a/BiuKzF7+1xrVjsJkTs5GyDEpYpI3sfPbZ
 UCAMeTMvVlmEBxO467KHemuNYHZ2i/cdybrVUKVZXGWsuXeWRQelhwbDwMu0Sv6rURHe
 n6z9c4EgdI5y8X3IWNwKPwsxiZYEEM/7Iu+67QBk6LrUJ1znZRhWXLCnOHx/2Q9NW+Iv
 IzmXfeWkqUrXO2bbjRvwLuX9TqLOwBDimD2UvgyjyKM/UjHFkmvlkRu9fsZhnCvZPaNG
 P1pIbWEcBzpYCB3pj9rMOpEeced1VprgBB/0tB2Ju+nMc+2uKdx/mxwlSXA8C4MH3hi4
 6WPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797242524; x=1797847324;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=OTmel4Md3rRBpXBhMjDQyrmMXiqweSPU+PIMoyxH8U0=;
 b=Xk+xBR3+4X4BUDXqt0TSK6ZyyyWYOquGYa6KiVLuuov1OKuwS2KKc0RjCEiAFsxOv0
 lcNs/FXF8d4K88/1tSyy++RTtY46tqG6nRrzy5EZIaYuH9dZI1C5qN6re6riDqyvCRN0
 NiEqHknnQXUzWjolusPmKCr+H1+8NuWYfgOFpd1nDADgcaCvsUw/IJWXNbYilw+ILDqv
 WVA1LPZIk00OqHxRSGUm+8HQoKfBl9HLlHo8P4jYN/Ns4oUjfuqOO4R4jdHJ5mfPu2gK
 0UyTyJK0WqI+xOyiBGwJkFHwp8q5R1zuDVrXx/c4yHJ77Sh1zWXbGlBnTTwo0cJzOG8U
 mZ/Q==
X-Forwarded-Encrypted: i=1;
 AL+hErE8Fh9ATfVZ/BKcoigCPA94WIoT8ES5ftgVEFwIgO1OAeXK5jnhJU7LfN6JPXdZsBnJ9X7bRquAUMYliZcb@lists.sourceforge.net
X-Gm-Message-State: APuU4Z9cokWy/pKyvDG07yI/Z7qBvJJ/W91WtArSRVxBYKEh6aa4KiXo
 zgEELeIBgW5Pa2LpGJC86UyNs1tM/J2TxxjxSEDV1BSW6jGEh+CPjnj7M+L8YUVvEkSBMqvfw1H
 koAAlalTxn6sPOdIclBtgXmK52G9lFMmjef3Kbk6Ua/TqpQglddm+P1DFpTeuw21H7vRw
X-Gm-Gg: AZFdTZeumnxPFib6JKHQD3wMnlekJjvn6Lbw2bh5Jb15mg7znRqwttI01muZreT2PXa
 u74nB4EH6syV9Swlmo55t1B31SDeAX5HYNdiVsrucWr46GNKxD0O00WX+RlxGqFRI6Y2yaIuii+
 SxFrd/Iu6OJdFTVaeqgbOUkm9V/2o0Zbk7/hTNX7y+0GIRJ6DRZ7/inVbSUIEajvAhO90/TChSc
 m3ERmH/Z4nzLUFdnHdsYT/upM7aDXRvR7IjNOk+sNU+NetU8Dr5TLtxkY1qi4I7s/3Xs4TjlyTc
 ksLv0SoGNd2oR44fR06yVCeeSqKpnri3HbNwLHioDI67i38siljNC8cU/cOdanH8vLSP9/HanlW
 ge2vzth6KcQX6VU/OJaj2dwML65mJV3nSdOY+AGyIwJxcHxOGNMo6RAGt59Q899sFphyxnB5qia
 RArKn3ReL9DMOpCT1YeYsi9DkTWoNStkMHmUPtBjcq37q6D0hL8TOj+mxWp86QRoTsCo4eidKtB
 Tr2iWuNBGIahppzGhY5ynqCCLpq4/IH0XIPHIdG3ToN7oWNiL028R8KE0qwaZWQI9Ek8p4riuwZ
 oGtrHM7hx2OD6IMVR+rQp9thzylyqB0FvqWL536tLJHgw0DhMbWfqLoGKeyeUXnrxEGI6pHrrYW
 AeUyhXvB32mlT9jYJL4Ekk/cik5iIsbZ+ElIojxyxZFd5hOHpEDGoJykNk/XRnr0N4wuF7+Eovg
 3hB4OloItLrbgea1NWRlX3UYu9MdCjtJcKqu5xew==
X-Received: by 2002:a05:600c:3e1b:b0:4bd:46dd:e65a with SMTP id
 5b1f17b1804b1-4bd46dde71fmr63211985e9.26.1797242522194; 
 Mon, 14 Dec 2026 02:02:02 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd87fca15csm7076705e9.4.2026.12.14.02.02.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 02:02:01 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 14 Dec 2026 10:02:01 +0000
To: Lev Stipakov <lstipakov@gmail.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: merged
X-Gerrit-PatchSet: 7
X-Gerrit-Change-Id: I00032bd06b32bbc18bce092e2ebd1ec0c5c7b907
X-Gerrit-Change-Number: 2395
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2395?usp=email>
X-Gerrit-Commit: b4796b735c4cd23248648c764fefbe66026e279e
In-Reply-To: <gerrit.1796232760000.I00032bd06b32bbc18bce092e2ebd1ec0c5c7b907@gerrit.openvpn.net>
References: <gerrit.1796232760000.I00032bd06b32bbc18bce092e2ebd1ec0c5c7b907@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MjMyNzYwMDAwLkkwMDAzMmJkMDZiMzJiYmMxOGJjZTA5MmUyZWJkMWVjMGM1YzdiOTA3QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <7581b8248e9401d7621f493515320efb03b45b13-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xd2sk-0000000072c-2f13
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
From: "Gert Doering \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: gert@greenie.muc.de, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net, lstipakov@gmail.com
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============5186859250832626345=="
X-Spam-Status: No, score=-14.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,
	SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============5186859250832626345==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="MUNOU6UUKlA="; charset=UTF-8

--MUNOU6UUKlA=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has submitted this change=2E ( https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2395?usp=3Demail )

Change subject: probe: Move the probe TLV r=
ules out of the generic TLV layer
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E

probe: Move the probe TLV rules out of the generic T=
LV layer

ctrl_msg_find_tlv() walked a payload for one TLV type and rejecte=
d the
message on a second TLV of that type or on any TLV it did not underst=
and
that was not marked optional=2E Both rules belong to the probe messages=
,
not to the TLV framing: the specification allows several TLVs of a type
u=
nless that type forbids it, and the probe request and probe reply are
the o=
nes that forbid it=2E A later message whose TLVs may repeat could not
have =
used the helper=2E

Move the walk into probe=2Ec as probe_tlv_find(), where=
 the rules it
applies are the rules of the messages it parses, and drop the=
 generic
helper=2E ctrl_msg_tlv_next() remains the TLV layer's way of walki=
ng a
payload, which is what a message carrying several TLVs it knows about
=
will want=2E

No behaviour change: the tests that covered the rules now rea=
ch them
through probe_request_find(), and the ones that only needed a TLV v=
alue
decoded take it from ctrl_msg_tlv_next()=2E

Change-Id: I00032bd06b32b=
bc18bce092e2ebd1ec0c5c7b907
Signed-off-by: Lev Stipakov <lev@openvpn=2Enet>=

Acked-by: Razvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit URL: https://gerr=
it=2Eopenvpn=2Enet/c/openvpn/+/2395
Message-Id: <20261210075729=2E21556-1-g=
ert@greenie=2Emuc=2Ede>
URL: https://www=2Email-archive=2Ecom/openvpn-devel=
@lists=2Esourceforge=2Enet/msg42609=2Ehtml
Signed-off-by: Gert Doering <ger=
t@greenie=2Emuc=2Ede>
---
M src/openvpn/control_msg=2Ec
M src/openvpn/contr=
ol_msg=2Eh
M src/openvpn/probe=2Ec
M src/openvpn/probe=2Eh
M tests/unit_tes=
ts/openvpn/test_pkt=2Ec
M tests/unit_tests/openvpn/test_probe=2Ec
M tests/u=
nit_tests/openvpn/test_probe=2Eh
7 files changed, 81 insertions(+), 123 del=
etions(-)




diff --git a/src/openvpn/control_msg=2Ec b/src/openvpn/contro=
l_msg=2Ec
index a77413f=2E=2Ee14355c 100644
--- a/src/openvpn/control_msg=
=2Ec
+++ b/src/openvpn/control_msg=2Ec
@@ -91,32 +91,3 @@
     buf_set_read=
(value, v, hdr->value_len);
     return true;
 }
-
-bool
-ctrl_msg_find_tlv=
(struct buffer *payload, uint16_t wanted_type, struct buffer *value)
-{
-  =
  bool found =3D false;
-    while (BLEN(payload) > 0)
-    {
-        stru=
ct ctrl_msg_tlv_header hdr;
-        struct buffer v;
-        if (!ctrl_ms=
g_tlv_next(payload, &hdr, &v))
-        {
-            return false;
-     =
   }
-        if (hdr=2Etype =3D=3D wanted_type)
-        {
-            if=
 (found)
-            {
-                return false; /* the TLV may occur=
 only once */
-            }
-            *value =3D v;
-            found =
=3D true;
-        }
-        else if (!hdr=2Eoptional)
-        {
-       =
     return false; /* a mandatory TLV we do not understand, wherever it sit=
s */
-        }
-    }
-    return found;
-}
diff --git a/src/openvpn/contr=
ol_msg=2Eh b/src/openvpn/control_msg=2Eh
index bf3525f=2E=2E307d1f0 100644
=
--- a/src/openvpn/control_msg=2Eh
+++ b/src/openvpn/control_msg=2Eh
@@ -107=
,32 +107,4 @@
  */
 bool ctrl_msg_tlv_next(struct buffer *buf, struct ctrl_=
msg_tlv_header *hdr, struct buffer *value);
 
-/**
- * Scan payload for the=
 TLV of type wanted_type, skipping any other TLV type
- * that is marked op=
tional=2E
- *
- * This is for messages that carry exactly one mandatory TLV=
, which is what the
- * probe messages are=2E Any other TLV that is not mar=
ked optional invalidates
- * the message wherever it appears, as does a sec=
ond TLV of wanted_type, so the
- * whole sequence is walked even once the w=
anted TLV has been found=2E A message
- * carrying several mandatory TLVs w=
alks them with ctrl_msg_tlv_next() instead=2E
- *
- * The optional flag is =
consulted only for the types the caller did not ask
- * for: it says whethe=
r a TLV may be ignored when its type is not understood,
- * so it carries n=
othing for wanted_type, which is matched on the type alone=2E
- *
- * On su=
ccess value covers exactly the found TLV's value bytes; as in
- * ctrl_msg_=
tlv_next(), a header claiming more bytes than payload holds is
- * rejected=
 rather than reported as found=2E payload is consumed as it is read=2E
- *
=
- * @param payload      buffer positioned at a TLV header
- * @param wanted=
_type  the TLV type to look for
- * @param value        set to a buffer cov=
ering the found TLV's value; it points
- *                     into payload=
 and owns no storage
- * @return true if the TLV was found, false if it is =
absent or present more
- *         than once, if a TLV header or value is m=
alformed or truncated, or if
- *         a TLV we do not understand is not =
marked optional=2E
- */
-bool ctrl_msg_find_tlv(struct buffer *payload, uin=
t16_t wanted_type, struct buffer *value);
-
 #endif /* ifndef CONTROL_MSG_H=
 */
diff --git a/src/openvpn/probe=2Ec b/src/openvpn/probe=2Ec
index 3d718b=
0=2E=2Ef7d8f12 100644
--- a/src/openvpn/probe=2Ec
+++ b/src/openvpn/probe=
=2Ec
@@ -94,11 +94,55 @@
     return true;
 }
 
+/* Walk the TLVs of a rece=
ived message and return the value of the one of
+ * wanted_type=2E Both pro=
be TLVs may appear only once in a CONTROL_V2 message --
+ * the specificati=
on says so for the request to rule out amplification, and for
+ * the reply=
 because it answers a single request -- so a second one rejects the
+ * mes=
sage, as does any TLV we do not understand that is not marked optional,
+ *=
 wherever it sits=2E Hence the whole sequence is walked even once the wante=
d
+ * TLV has been found=2E
+ *
+ * These are rules of the probe messages, =
not of the TLV framing: the
+ * specification allows repeats of a type unle=
ss that type forbids them, so a
+ * message whose TLVs do not is parsed wit=
h ctrl_msg_tlv_next() directly=2E
+ */
+static bool
+probe_tlv_find(struct =
buffer *payload, uint16_t wanted_type, struct buffer *value)
+{
+    bool f=
ound =3D false;
+    while (BLEN(payload) > 0)
+    {
+        struct ctrl_=
msg_tlv_header hdr;
+        struct buffer v;
+        if (!ctrl_msg_tlv_ne=
xt(payload, &hdr, &v))
+        {
+            return false;
+        }
+  =
      if (hdr=2Etype =3D=3D wanted_type)
+        {
+            if (found)=

+            {
+                return false;
+            }
+            =
*value =3D v;
+            found =3D true;
+        }
+        else if (!hd=
r=2Eoptional)
+        {
+            /* The optional flag is only consulte=
d here, for a type we did not
+             * ask for: it says whether a TL=
V may be ignored when its type is
+             * not understood, so it car=
ries nothing for wanted_type=2E */
+            return false;
+        }
+ =
   }
+    return found;
+}
+
 bool
 probe_request_find(struct buffer *paylo=
ad, struct probe_request *req)
 {
     struct buffer value;
-    return ctr=
l_msg_find_tlv(payload, TLV_TYPE_PROBE_REQUEST, &value)
+    return probe_t=
lv_find(payload, TLV_TYPE_PROBE_REQUEST, &value)
            && probe_reque=
st_read(&value, req);
 }
 
@@ -106,7 +150,7 @@
 probe_reply_find(struct buf=
fer *payload, struct probe_reply *reply)
 {
     struct buffer value;
-    =
return ctrl_msg_find_tlv(payload, TLV_TYPE_PROBE_REPLY, &value)
+    return=
 probe_tlv_find(payload, TLV_TYPE_PROBE_REPLY, &value)
            && probe=
_reply_read(&value, reply);
 }
 
diff --git a/src/openvpn/probe=2Eh b/src/o=
penvpn/probe=2Eh
index eb747b44=2E=2Eaa3f434 100644
--- a/src/openvpn/probe=
=2Eh
+++ b/src/openvpn/probe=2Eh
@@ -107,7 +107,7 @@
 /**
  * Read a probe =
request TLV value from buf=2E
  *
- * buf must cover exactly the TLV's valu=
e, as ctrl_msg_find_tlv() returns it=2E
+ * buf must cover exactly the TLV'=
s value, as ctrl_msg_tlv_next() returns it=2E
  * Bytes beyond the fields u=
nderstood here are ignored, so a longer value from
  * a future version sti=
ll parses=2E Flag bits that are not known are kept in
  * flags rather than=
 rejected, for the same reason=2E
@@ -143,8 +143,8 @@
  * message and parse=
 it=2E
  *
  * A TLV of another type is skipped if it is marked optional an=
d rejects the
- * whole message if it is not, as ctrl_msg_find_tlv() define=
s=2E payload is
- * consumed as it is read=2E
+ * whole message if it is no=
t, and a second probe request rejects it too=2E
+ * payload is consumed as =
it is read=2E
  *
  * @param payload  the message payload, positioned at th=
e first TLV
  * @param req      filled with the probe request on success
di=
ff --git a/tests/unit_tests/openvpn/test_pkt=2Ec b/tests/unit_tests/openvpn=
/test_pkt=2Ec
index a9bdf65=2E=2E2d95065 100644
--- a/tests/unit_tests/open=
vpn/test_pkt=2Ec
+++ b/tests/unit_tests/openvpn/test_pkt=2Ec
@@ -968,12 +96=
8,11 @@
         cmocka_unit_test(test_probe_request_too_short),
         c=
mocka_unit_test(test_probe_reply_too_short),
         cmocka_unit_test(test=
_probe_reply_flags_contradict),
-        cmocka_unit_test(test_find_tlv_val=
ue_truncated),
-        cmocka_unit_test(test_find_tlv_trailing_bytes),
-  =
      cmocka_unit_test(test_find_tlv_skips_optional_after_wanted),
-       =
 cmocka_unit_test(test_find_tlv_rejects_unknown_mandatory),
-        cmocka=
_unit_test(test_find_tlv_rejects_duplicate),
-        cmocka_unit_test(test=
_find_tlv_empty_payload),
+        cmocka_unit_test(test_probe_find_value_t=
runcated),
+        cmocka_unit_test(test_probe_find_trailing_bytes),
+    =
    cmocka_unit_test(test_probe_find_skips_optional_after_wanted),
+       =
 cmocka_unit_test(test_probe_find_rejects_duplicate),
+        cmocka_unit_=
test(test_probe_find_empty_payload),
         cmocka_unit_test(test_probe_r=
equest_find),
         cmocka_unit_test(test_probe_request_find_skips_unkno=
wn),
         cmocka_unit_test(test_probe_request_find_rejects_unknown_mand=
atory),
diff --git a/tests/unit_tests/openvpn/test_probe=2Ec b/tests/unit_t=
ests/openvpn/test_probe=2Ec
index b05353c=2E=2E594132a 100644
--- a/tests/u=
nit_tests/openvpn/test_probe=2Ec
+++ b/tests/unit_tests/openvpn/test_probe=
=2Ec
@@ -59,7 +59,7 @@
     assert_int_equal(hdr=2Evalue_len, PROBE_REQUEST=
_LEN);
 
     struct buffer value;
-    assert_true(ctrl_msg_find_tlv(&buf,=
 TLV_TYPE_PROBE_REQUEST, &value));
+    assert_true(ctrl_msg_tlv_next(&buf,=
 &hdr, &value));
     assert_int_equal(BLEN(&value), PROBE_REQUEST_LEN);
 
=
     struct probe_request out =3D { 0 };
@@ -129,7 +129,7 @@
     assert_in=
t_equal(hdr=2Evalue_len, PROBE_REPLY_LEN);
 
     struct buffer value;
-   =
 assert_true(ctrl_msg_find_tlv(&buf, TLV_TYPE_PROBE_REPLY, &value));
+    a=
ssert_true(ctrl_msg_tlv_next(&buf, &hdr, &value));
 
     struct probe_repl=
y out =3D { 0 };
     assert_true(probe_reply_read(&value, &out));
@@ -198,=
8 +198,9 @@
     assert_true(buf_write_u32(&buf, 0x80000000));    /* flags,=
 unknown bit set */
     assert_true(buf_write_u32(&buf, 0x11223344));    /=
* unknown trailing field */
 
+    struct ctrl_msg_tlv_header hdr;
     str=
uct buffer value;
-    assert_true(ctrl_msg_find_tlv(&buf, TLV_TYPE_PROBE_R=
EQUEST, &value));
+    assert_true(ctrl_msg_tlv_next(&buf, &hdr, &value));
=
     assert_int_equal(BLEN(&value), extended_len);
 
     struct probe_requ=
est out =3D { 0 };
@@ -277,8 +278,9 @@
         const struct probe_reply in=
 =3D { =2Erequest_id =3D 1, =2Eflags =3D flags };
         assert_true(prob=
e_reply_write(&buf, &in));
 
+        struct ctrl_msg_tlv_header hdr;
     =
    struct buffer value;
-        assert_true(ctrl_msg_find_tlv(&buf, TLV_T=
YPE_PROBE_REPLY, &value));
+        assert_true(ctrl_msg_tlv_next(&buf, &hd=
r, &value));
 
         struct probe_reply out =3D { 0 };
         assert_i=
nt_equal(probe_reply_read(&value, &out), expect_ok);
@@ -291,23 +293,23 @@
=
  * rejected by the scan rather than reported as found -- for the TLV being=

  * looked for as much as for one that would merely be skipped=2E */
 void=

-test_find_tlv_value_truncated(void **state)
+test_probe_find_value_trunca=
ted(void **state)
 {
     struct gc_arena gc =3D gc_new();
-    struct buff=
er value;
+    struct probe_request out =3D { 0 };
 
     /* the wanted TLV=
 declares 20 value bytes, only 8 are present */
     struct buffer buf =3D =
alloc_buf_gc(128, &gc);
     assert_true(ctrl_msg_tlv_write_header(&buf, TL=
V_TYPE_PROBE_REQUEST, false, PROBE_REQUEST_LEN));
     assert_true(buf_writ=
e_u64(&buf, 0xdeadbeefULL));
-    assert_false(ctrl_msg_find_tlv(&buf, TLV_=
TYPE_PROBE_REQUEST, &value));
+    assert_false(probe_request_find(&buf, &o=
ut));
 
     /* same defect on a TLV that would be skipped: the scan must n=
ot walk past
      * the end of the payload looking for the next header */
=
     struct buffer buf2 =3D alloc_buf_gc(128, &gc);
     assert_true(ctrl_m=
sg_tlv_write_header(&buf2, 0x7ff, false, 64));
     assert_true(buf_write_u=
32(&buf2, 0));
-    assert_false(ctrl_msg_find_tlv(&buf2, TLV_TYPE_PROBE_RE=
QUEST, &value));
+    assert_false(probe_request_find(&buf2, &out));
 
    =
 gc_free(&gc);
 }
@@ -315,10 +317,10 @@
 /* Bytes left over after the last =
TLV that are too few for a header make the
  * message malformed, even when=
 the wanted TLV was already found=2E */
 void
-test_find_tlv_trailing_bytes=
(void **state)
+test_probe_find_trailing_bytes(void **state)
 {
     struct=
 gc_arena gc =3D gc_new();
-    struct buffer value;
+    struct probe_requ=
est out =3D { 0 };
 
     /* 1 to 3 bytes: less than a 4-byte TLV header */=

     for (int trailing =3D 1; trailing < CTRL_MSG_TLV_HEADER_LEN; trailing=
++)
@@ -330,7 +332,7 @@
         {
             assert_true(buf_write_u8(&b=
uf, 0));
         }
-        assert_false(ctrl_msg_find_tlv(&buf, TLV_TYPE_=
PROBE_REQUEST, &value));
+        assert_false(probe_request_find(&buf, &ou=
t));
     }
 
     gc_free(&gc);
@@ -339,65 +341,36 @@
 /* An unknown TLV m=
arked optional after the wanted one is skipped, and the
  * wanted value is=
 still the one returned=2E */
 void
-test_find_tlv_skips_optional_after_wan=
ted(void **state)
+test_probe_find_skips_optional_after_wanted(void **state=
)
 {
     struct gc_arena gc =3D gc_new();
     struct buffer buf =3D alloc=
_buf_gc(128, &gc);
-    struct buffer value;
 
     const struct probe_requ=
est in =3D { =2Erequest_id =3D 1, =2Etimestamp =3D 7 };
     assert_true(pr=
obe_request_write(&buf, &in));
     assert_true(ctrl_msg_tlv_write_header(&=
buf, 0x7ff, true, 4));
     assert_true(buf_write_u32(&buf, 0));
 
-    ass=
ert_true(ctrl_msg_find_tlv(&buf, TLV_TYPE_PROBE_REQUEST, &value));
-    ass=
ert_int_equal(BLEN(&value), PROBE_REQUEST_LEN);
     struct probe_request o=
ut =3D { 0 };
-    assert_true(probe_request_read(&value, &out));
+    asse=
rt_true(probe_request_find(&buf, &out));
     assert_true(out=2Etimestamp =
=3D=3D 7);
 
     gc_free(&gc);
 }
 
-/* A TLV we do not know that is not m=
arked optional carries something its
- * sender requires us to act on, so t=
he scan rejects the message whether that
- * TLV comes before or after the =
wanted one=2E */
-void
-test_find_tlv_rejects_unknown_mandatory(void **stat=
e)
-{
-    struct gc_arena gc =3D gc_new();
-    struct buffer value;
-    =
const struct probe_request in =3D { =2Erequest_id =3D 1, =2Etimestamp =3D 7=
 };
-
-    struct buffer before =3D alloc_buf_gc(128, &gc);
-    assert_tru=
e(ctrl_msg_tlv_write_header(&before, 0x7ff, false, 4));
-    assert_true(bu=
f_write_u32(&before, 0xcafef00d));
-    assert_true(probe_request_write(&be=
fore, &in));
-
-    struct buffer after =3D alloc_buf_gc(128, &gc);
-    as=
sert_true(probe_request_write(&after, &in));
-    assert_true(ctrl_msg_tlv_=
write_header(&after, 0x7ff, false, 4));
-    assert_true(buf_write_u32(&aft=
er, 0xcafef00d));
-
-    assert_false(ctrl_msg_find_tlv(&before, TLV_TYPE_P=
ROBE_REQUEST, &value));
-    assert_false(ctrl_msg_find_tlv(&after, TLV_TYP=
E_PROBE_REQUEST, &value));
-
-    gc_free(&gc);
-}
-
 /* The wanted TLV may=
 occur only once: a second one rejects the message=2E Repeats
  * of an unk=
nown TLV marked optional are skipped like any other=2E */
 void
-test_find_=
tlv_rejects_duplicate(void **state)
+test_probe_find_rejects_duplicate(void=
 **state)
 {
     struct gc_arena gc =3D gc_new();
-    struct buffer value=
;
+    struct probe_request out =3D { 0 };
     const struct probe_request =
in =3D { =2Erequest_id =3D 1 };
 
     struct buffer buf =3D alloc_buf_gc(1=
28, &gc);
     assert_true(probe_request_write(&buf, &in));
     assert_tru=
e(probe_request_write(&buf, &in));
-    assert_false(ctrl_msg_find_tlv(&buf=
, TLV_TYPE_PROBE_REQUEST, &value));
+    assert_false(probe_request_find(&b=
uf, &out));
 
     buf =3D alloc_buf_gc(128, &gc);
     for (int i =3D 0; i=
 < 2; i++)
@@ -406,20 +379,20 @@
         assert_true(buf_write_u32(&buf, 0=
));
     }
     assert_true(probe_request_write(&buf, &in));
-    assert_tr=
ue(ctrl_msg_find_tlv(&buf, TLV_TYPE_PROBE_REQUEST, &value));
+    assert_tr=
ue(probe_request_find(&buf, &out));
 
     gc_free(&gc);
 }
 
 /* An empty =
payload holds no TLV=2E */
 void
-test_find_tlv_empty_payload(void **state)=

+test_probe_find_empty_payload(void **state)
 {
     struct gc_arena gc =
=3D gc_new();
     struct buffer buf =3D alloc_buf_gc(16, &gc);
-    struct=
 buffer value;
+    struct probe_request out =3D { 0 };
 
-    assert_false=
(ctrl_msg_find_tlv(&buf, TLV_TYPE_PROBE_REQUEST, &value));
+    assert_fals=
e(probe_request_find(&buf, &out));
 
     gc_free(&gc);
 }
diff --git a/tes=
ts/unit_tests/openvpn/test_probe=2Eh b/tests/unit_tests/openvpn/test_probe=
=2Eh
index f503a34=2E=2E8859ede 100644
--- a/tests/unit_tests/openvpn/test_=
probe=2Eh
+++ b/tests/unit_tests/openvpn/test_probe=2Eh
@@ -39,17 +39,16 @@=

 
 void test_probe_reply_flags_contradict(void **state);
 
-void test_find=
_tlv_value_truncated(void **state);
+void test_probe_find_value_truncated(v=
oid **state);
 
-void test_find_tlv_trailing_bytes(void **state);
+void tes=
t_probe_find_trailing_bytes(void **state);
 
-void test_find_tlv_skips_opti=
onal_after_wanted(void **state);
+void test_probe_find_skips_optional_after=
_wanted(void **state);
 
-void test_find_tlv_rejects_unknown_mandatory(void=
 **state);
 
-void test_find_tlv_rejects_duplicate(void **state);
+void tes=
t_probe_find_rejects_duplicate(void **state);
 
-void test_find_tlv_empty_p=
ayload(void **state);
+void test_probe_find_empty_payload(void **state);
 
=
 void test_probe_request_find(void **state);
 

-- 
To view, visit https://=
gerrit=2Eopenvpn=2Enet/c/openvpn/+/2395?usp=3Demail
To unsubscribe, or for =
help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?us=
p=3Demail

Gerrit-MessageType: merged
Gerrit-Project: openvpn
Gerrit-Branch=
: master
Gerrit-Change-Id: I00032bd06b32bbc18bce092e2ebd1ec0c5c7b907
Gerrit=
-Change-Number: 2395
Gerrit-PatchSet: 7
Gerrit-Owner: Lev Stipakov <lstipak=
ov@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
=
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-CC: op=
envpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>

--MUNOU6UUKlA=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>submitted</strong> this change=2E</p><p><a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2395?usp=3Demail">View Change</a></p><div style=3D"w=
hite-space:pre-wrap"></div><pre class=3D"blocks" style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;">probe: Move the probe TLV rules ou=
t of the generic TLV layer<br><br>ctrl_msg_find_tlv() walked a payload for =
one TLV type and rejected the<br>message on a second TLV of that type or on=
 any TLV it did not understand<br>that was not marked optional=2E Both rule=
s belong to the probe messages,<br>not to the TLV framing: the specificatio=
n allows several TLVs of a type<br>unless that type forbids it, and the pro=
be request and probe reply are<br>the ones that forbid it=2E A later messag=
e whose TLVs may repeat could not<br>have used the helper=2E<br><br>Move th=
e walk into probe=2Ec as probe_tlv_find(), where the rules it<br>applies ar=
e the rules of the messages it parses, and drop the generic<br>helper=2E ct=
rl_msg_tlv_next() remains the TLV layer&#39;s way of walking a<br>payload, =
which is what a message carrying several TLVs it knows about<br>will want=
=2E<br><br>No behaviour change: the tests that covered the rules now reach =
them<br>through probe_request_find(), and the ones that only needed a TLV v=
alue<br>decoded take it from ctrl_msg_tlv_next()=2E<br><br>Change-Id: I0003=
2bd06b32bbc18bce092e2ebd1ec0c5c7b907<br>Signed-off-by: Lev Stipakov &lt;lev=
@openvpn=2Enet&gt;<br>Acked-by: Razvan Cojocaru &lt;razvanc@mailbox=2Eorg&g=
t;<br>Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2395<br>Messag=
e-Id: &lt;20261210075729=2E21556-1-gert@greenie=2Emuc=2Ede&gt;<br>URL: http=
s://www=2Email-archive=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/msg426=
09=2Ehtml<br>Signed-off-by: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br=
>---<br>M src/openvpn/control_msg=2Ec<br>M src/openvpn/control_msg=2Eh<br>M=
 src/openvpn/probe=2Ec<br>M src/openvpn/probe=2Eh<br>M tests/unit_tests/ope=
nvpn/test_pkt=2Ec<br>M tests/unit_tests/openvpn/test_probe=2Ec<br>M tests/u=
nit_tests/openvpn/test_probe=2Eh<br>7 files changed, 81 insertions(+), 123 =
deletions(-)<br><br></pre>
<pre style=3D"font-family: monospace,monospace; =
white-space: pre-wrap;"><span>diff --git a/src/openvpn/control_msg=2Ec b/sr=
c/openvpn/control_msg=2Ec</span><br><span>index a77413f=2E=2Ee14355c 100644=
</span><br><span>--- a/src/openvpn/control_msg=2Ec</span><br><span>+++ b/sr=
c/openvpn/control_msg=2Ec</span><br><span>@@ -91,32 +91,3 @@</span><br><spa=
n>     buf_set_read(value, v, hdr-&gt;value_len);</span><br><span>     retu=
rn true;</span><br><span> }</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%);">-bool</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-ctrl_msg_find_tlv(struct buffer =
*payload, uint16_t wanted_type, struct buffer *value)</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-{</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-    bool found =3D false;</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-    while (BLEN(payload) &gt; 0)</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-    {</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-        struct ctrl_msg_tlv_header hdr;</span><br><span style=3D=
"color: hsl(0, 100%, 40%);">-        struct buffer v;</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-        if (!ctrl_msg_tlv_next(payload, &am=
p;hdr, &amp;v))</span><br><span style=3D"color: hsl(0, 100%, 40%);">-      =
  {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-            return=
 false;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        }</spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">-        if (hdr=2Etype =3D=
=3D wanted_type)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-     =
   {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-            if (f=
ound)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-            {</s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">-                return f=
alse; /* the TLV may occur only once */</span><br><span style=3D"color: hsl=
(0, 100%, 40%);">-            }</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-            *value =3D v;</span><br><span style=3D"color: hsl(0, =
100%, 40%);">-            found =3D true;</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-        }</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-        else if (!hdr=2Eoptional)</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-        {</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-            return false; /* a mandatory TLV we do not understand, =
wherever it sits */</span><br><span style=3D"color: hsl(0, 100%, 40%);">-  =
      }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    }</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-    return found;</span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">-}</span><br><span>diff --git a/src=
/openvpn/control_msg=2Eh b/src/openvpn/control_msg=2Eh</span><br><span>inde=
x bf3525f=2E=2E307d1f0 100644</span><br><span>--- a/src/openvpn/control_msg=
=2Eh</span><br><span>+++ b/src/openvpn/control_msg=2Eh</span><br><span>@@ -=
107,32 +107,4 @@</span><br><span>  */</span><br><span> bool ctrl_msg_tlv_ne=
xt(struct buffer *buf, struct ctrl_msg_tlv_header *hdr, struct buffer *valu=
e);</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
/**</span><br><span style=3D"color: hsl(0, 100%, 40%);">- * Scan payload fo=
r the TLV of type wanted_type, skipping any other TLV type</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">- * that is marked optional=2E</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">- *</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">- * This is for messages that carry exactly one ma=
ndatory TLV, which is what the</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">- * probe messages are=2E Any other TLV that is not marked optional=
 invalidates</span><br><span style=3D"color: hsl(0, 100%, 40%);">- * the me=
ssage wherever it appears, as does a second TLV of wanted_type, so the</spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">- * whole sequence is walke=
d even once the wanted TLV has been found=2E A message</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">- * carrying several mandatory TLVs walks t=
hem with ctrl_msg_tlv_next() instead=2E</span><br><span style=3D"color: hsl=
(0, 100%, 40%);">- *</span><br><span style=3D"color: hsl(0, 100%, 40%);">- =
* The optional flag is consulted only for the types the caller did not ask<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">- * for: it says whethe=
r a TLV may be ignored when its type is not understood,</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">- * so it carries nothing for wanted_type,=
 which is matched on the type alone=2E</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">- *</span><br><span style=3D"color: hsl(0, 100%, 40%);">- *=
 On success value covers exactly the found TLV&#39;s value bytes; as in</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">- * ctrl_msg_tlv_next(), a=
 header claiming more bytes than payload holds is</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">- * rejected rather than reported as found=2E pa=
yload is consumed as it is read=2E</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">- *</span><br><span style=3D"color: hsl(0, 100%, 40%);">- * @pa=
ram payload      buffer positioned at a TLV header</span><br><span style=3D=
"color: hsl(0, 100%, 40%);">- * @param wanted_type  the TLV type to look fo=
r</span><br><span style=3D"color: hsl(0, 100%, 40%);">- * @param value     =
   set to a buffer covering the found TLV&#39;s value; it points</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">- *                     into payl=
oad and owns no storage</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>- * @return true if the TLV was found, false if it is absent or present mo=
re</span><br><span style=3D"color: hsl(0, 100%, 40%);">- *         than onc=
e, if a TLV header or value is malformed or truncated, or if</span><br><spa=
n style=3D"color: hsl(0, 100%, 40%);">- *         a TLV we do not understan=
d is not marked optional=2E</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">- */</span><br><span style=3D"color: hsl(0, 100%, 40%);">-bool ctrl_ms=
g_find_tlv(struct buffer *payload, uint16_t wanted_type, struct buffer *val=
ue);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span>=
 #endif /* ifndef CONTROL_MSG_H */</span><br><span>diff --git a/src/openvpn=
/probe=2Ec b/src/openvpn/probe=2Ec</span><br><span>index 3d718b0=2E=2Ef7d8f=
12 100644</span><br><span>--- a/src/openvpn/probe=2Ec</span><br><span>+++ b=
/src/openvpn/probe=2Ec</span><br><span>@@ -94,11 +94,55 @@</span><br><span>=
     return true;</span><br><span> }</span><br><span> </span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+/* Walk the TLVs of a received message a=
nd return the value of the one of</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+ * wanted_type=2E Both probe TLVs may appear only once in a C=
ONTROL_V2 message --</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+ * the specification says so for the request to rule out amplification, an=
d for</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * the reply b=
ecause it answers a single request -- so a second one rejects the</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+ * message, as does any TLV w=
e do not understand that is not marked optional,</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+ * wherever it sits=2E Hence the whole sequenc=
e is walked even once the wanted</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+ * TLV has been found=2E</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+ *</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+ * These are rules of the probe messages, not of the TLV framing: the</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+ * specification allows =
repeats of a type unless that type forbids them, so a</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+ * message whose TLVs do not is parsed wi=
th ctrl_msg_tlv_next() directly=2E</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+ */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+s=
tatic bool</span><br><span style=3D"color: hsl(120, 100%, 40%);">+probe_tlv=
_find(struct buffer *payload, uint16_t wanted_type, struct buffer *value)</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    bool found =3D false;</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    while (BLEN(payload) &gt; 0)<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+        struct ctrl_msg_tlv_header=
 hdr;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        struct=
 buffer v;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        i=
f (!ctrl_msg_tlv_next(payload, &amp;hdr, &amp;v))</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+            return false;</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+        if (hdr=2Etype =3D=3D wanted_type)</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+            if (found)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+            {</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+                return false;</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+            }</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+            *value =3D v;</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+            found =3D true;</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+        else if (!hdr=2Eoptional)</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+            /* The optional flag =
is only consulted here, for a type we did not</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+             * ask for: it says whether a TLV may=
 be ignored when its type is</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+             * not understood, so it carries nothing for wanted_ty=
pe=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+           =
 return false;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
   }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    return found;</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+</span><br><span> bool</span><br><span> probe_req=
uest_find(struct buffer *payload, struct probe_request *req)</span><br><spa=
n> {</span><br><span>     struct buffer value;</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-    return ctrl_msg_find_tlv(payload, TLV_TYPE_PRO=
BE_REQUEST, &amp;value)</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    return probe_tlv_find(payload, TLV_TYPE_PROBE_REQUEST, &amp;value)<=
/span><br><span>            &amp;&amp; probe_request_read(&amp;value, req);=
</span><br><span> }</span><br><span> </span><br><span>@@ -106,7 +150,7 @@</=
span><br><span> probe_reply_find(struct buffer *payload, struct probe_reply=
 *reply)</span><br><span> {</span><br><span>     struct buffer value;</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-    return ctrl_msg_find_tl=
v(payload, TLV_TYPE_PROBE_REPLY, &amp;value)</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    return probe_tlv_find(payload, TLV_TYPE_PROBE_=
REPLY, &amp;value)</span><br><span>            &amp;&amp; probe_reply_read(=
&amp;value, reply);</span><br><span> }</span><br><span> </span><br><span>di=
ff --git a/src/openvpn/probe=2Eh b/src/openvpn/probe=2Eh</span><br><span>in=
dex eb747b44=2E=2Eaa3f434 100644</span><br><span>--- a/src/openvpn/probe=2E=
h</span><br><span>+++ b/src/openvpn/probe=2Eh</span><br><span>@@ -107,7 +10=
7,7 @@</span><br><span> /**</span><br><span>  * Read a probe request TLV va=
lue from buf=2E</span><br><span>  *</span><br><span style=3D"color: hsl(0, =
100%, 40%);">- * buf must cover exactly the TLV&#39;s value, as ctrl_msg_fi=
nd_tlv() returns it=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+ * buf must cover exactly the TLV&#39;s value, as ctrl_msg_tlv_next() re=
turns it=2E</span><br><span>  * Bytes beyond the fields understood here are=
 ignored, so a longer value from</span><br><span>  * a future version still=
 parses=2E Flag bits that are not known are kept in</span><br><span>  * fla=
gs rather than rejected, for the same reason=2E</span><br><span>@@ -143,8 +=
143,8 @@</span><br><span>  * message and parse it=2E</span><br><span>  *</s=
pan><br><span>  * A TLV of another type is skipped if it is marked optional=
 and rejects the</span><br><span style=3D"color: hsl(0, 100%, 40%);">- * wh=
ole message if it is not, as ctrl_msg_find_tlv() defines=2E payload is</spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">- * consumed as it is read=
=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * whole message=
 if it is not, and a second probe request rejects it too=2E</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+ * payload is consumed as it is rea=
d=2E</span><br><span>  *</span><br><span>  * @param payload  the message pa=
yload, positioned at the first TLV</span><br><span>  * @param req      fill=
ed with the probe request on success</span><br><span>diff --git a/tests/uni=
t_tests/openvpn/test_pkt=2Ec b/tests/unit_tests/openvpn/test_pkt=2Ec</span>=
<br><span>index a9bdf65=2E=2E2d95065 100644</span><br><span>--- a/tests/uni=
t_tests/openvpn/test_pkt=2Ec</span><br><span>+++ b/tests/unit_tests/openvpn=
/test_pkt=2Ec</span><br><span>@@ -968,12 +968,11 @@</span><br><span>       =
  cmocka_unit_test(test_probe_request_too_short),</span><br><span>         =
cmocka_unit_test(test_probe_reply_too_short),</span><br><span>         cmoc=
ka_unit_test(test_probe_reply_flags_contradict),</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-        cmocka_unit_test(test_find_tlv_value_tru=
ncated),</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        cmock=
a_unit_test(test_find_tlv_trailing_bytes),</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-        cmocka_unit_test(test_find_tlv_skips_optional_=
after_wanted),</span><br><span style=3D"color: hsl(0, 100%, 40%);">-       =
 cmocka_unit_test(test_find_tlv_rejects_unknown_mandatory),</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-        cmocka_unit_test(test_find_tl=
v_rejects_duplicate),</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
        cmocka_unit_test(test_find_tlv_empty_payload),</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+        cmocka_unit_test(test_probe_find=
_value_truncated),</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
       cmocka_unit_test(test_probe_find_trailing_bytes),</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+        cmocka_unit_test(test_probe_fi=
nd_skips_optional_after_wanted),</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+        cmocka_unit_test(test_probe_find_rejects_duplicate),</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+        cmocka_unit_t=
est(test_probe_find_empty_payload),</span><br><span>         cmocka_unit_te=
st(test_probe_request_find),</span><br><span>         cmocka_unit_test(test=
_probe_request_find_skips_unknown),</span><br><span>         cmocka_unit_te=
st(test_probe_request_find_rejects_unknown_mandatory),</span><br><span>diff=
 --git a/tests/unit_tests/openvpn/test_probe=2Ec b/tests/unit_tests/openvpn=
/test_probe=2Ec</span><br><span>index b05353c=2E=2E594132a 100644</span><br=
><span>--- a/tests/unit_tests/openvpn/test_probe=2Ec</span><br><span>+++ b/=
tests/unit_tests/openvpn/test_probe=2Ec</span><br><span>@@ -59,7 +59,7 @@</=
span><br><span>     assert_int_equal(hdr=2Evalue_len, PROBE_REQUEST_LEN);</=
span><br><span> </span><br><span>     struct buffer value;</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-    assert_true(ctrl_msg_find_tlv(&amp=
;buf, TLV_TYPE_PROBE_REQUEST, &amp;value));</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    assert_true(ctrl_msg_tlv_next(&amp;buf, &amp;hd=
r, &amp;value));</span><br><span>     assert_int_equal(BLEN(&amp;value), PR=
OBE_REQUEST_LEN);</span><br><span> </span><br><span>     struct probe_reque=
st out =3D { 0 };</span><br><span>@@ -129,7 +129,7 @@</span><br><span>     =
assert_int_equal(hdr=2Evalue_len, PROBE_REPLY_LEN);</span><br><span> </span=
><br><span>     struct buffer value;</span><br><span style=3D"color: hsl(0,=
 100%, 40%);">-    assert_true(ctrl_msg_find_tlv(&amp;buf, TLV_TYPE_PROBE_R=
EPLY, &amp;value));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    assert_true(ctrl_msg_tlv_next(&amp;buf, &amp;hdr, &amp;value));</span><=
br><span> </span><br><span>     struct probe_reply out =3D { 0 };</span><br=
><span>     assert_true(probe_reply_read(&amp;value, &amp;out));</span><br>=
<span>@@ -198,8 +198,9 @@</span><br><span>     assert_true(buf_write_u32(&a=
mp;buf, 0x80000000));    /* flags, unknown bit set */</span><br><span>     =
assert_true(buf_write_u32(&amp;buf, 0x11223344));    /* unknown trailing fi=
eld */</span><br><span> </span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    struct ctrl_msg_tlv_header hdr;</span><br><span>     struct buffer=
 value;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    assert_tru=
e(ctrl_msg_find_tlv(&amp;buf, TLV_TYPE_PROBE_REQUEST, &amp;value));</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_true(ctrl_msg_tl=
v_next(&amp;buf, &amp;hdr, &amp;value));</span><br><span>     assert_int_eq=
ual(BLEN(&amp;value), extended_len);</span><br><span> </span><br><span>    =
 struct probe_request out =3D { 0 };</span><br><span>@@ -277,8 +278,9 @@</s=
pan><br><span>         const struct probe_reply in =3D { =2Erequest_id =3D =
1, =2Eflags =3D flags };</span><br><span>         assert_true(probe_reply_w=
rite(&amp;buf, &amp;in));</span><br><span> </span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+        struct ctrl_msg_tlv_header hdr;</span><br><=
span>         struct buffer value;</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-        assert_true(ctrl_msg_find_tlv(&amp;buf, TLV_TYPE_PROBE=
_REPLY, &amp;value));</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+        assert_true(ctrl_msg_tlv_next(&amp;buf, &amp;hdr, &amp;value));</=
span><br><span> </span><br><span>         struct probe_reply out =3D { 0 };=
</span><br><span>         assert_int_equal(probe_reply_read(&amp;value, &am=
p;out), expect_ok);</span><br><span>@@ -291,23 +293,23 @@</span><br><span> =
 * rejected by the scan rather than reported as found -- for the TLV being<=
/span><br><span>  * looked for as much as for one that would merely be skip=
ped=2E */</span><br><span> void</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-test_find_tlv_value_truncated(void **state)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+test_probe_find_value_truncated(void **st=
ate)</span><br><span> {</span><br><span>     struct gc_arena gc =3D gc_new(=
);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    struct buffer v=
alue;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct pro=
be_request out =3D { 0 };</span><br><span> </span><br><span>     /* the wan=
ted TLV declares 20 value bytes, only 8 are present */</span><br><span>    =
 struct buffer buf =3D alloc_buf_gc(128, &amp;gc);</span><br><span>     ass=
ert_true(ctrl_msg_tlv_write_header(&amp;buf, TLV_TYPE_PROBE_REQUEST, false,=
 PROBE_REQUEST_LEN));</span><br><span>     assert_true(buf_write_u64(&amp;b=
uf, 0xdeadbeefULL));</span><br><span style=3D"color: hsl(0, 100%, 40%);">- =
   assert_false(ctrl_msg_find_tlv(&amp;buf, TLV_TYPE_PROBE_REQUEST, &amp;va=
lue));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_fa=
lse(probe_request_find(&amp;buf, &amp;out));</span><br><span> </span><br><s=
pan>     /* same defect on a TLV that would be skipped: the scan must not w=
alk past</span><br><span>      * the end of the payload looking for the nex=
t header */</span><br><span>     struct buffer buf2 =3D alloc_buf_gc(128, &=
amp;gc);</span><br><span>     assert_true(ctrl_msg_tlv_write_header(&amp;bu=
f2, 0x7ff, false, 64));</span><br><span>     assert_true(buf_write_u32(&amp=
;buf2, 0));</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    assert=
_false(ctrl_msg_find_tlv(&amp;buf2, TLV_TYPE_PROBE_REQUEST, &amp;value));</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_false(prob=
e_request_find(&amp;buf2, &amp;out));</span><br><span> </span><br><span>   =
  gc_free(&amp;gc);</span><br><span> }</span><br><span>@@ -315,10 +317,10 @=
@</span><br><span> /* Bytes left over after the last TLV that are too few f=
or a header make the</span><br><span>  * message malformed, even when the w=
anted TLV was already found=2E */</span><br><span> void</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-test_find_tlv_trailing_bytes(void **state=
)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+test_probe_find_tr=
ailing_bytes(void **state)</span><br><span> {</span><br><span>     struct g=
c_arena gc =3D gc_new();</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-    struct buffer value;</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    struct probe_request out =3D { 0 };</span><br><span> </span><br=
><span>     /* 1 to 3 bytes: less than a 4-byte TLV header */</span><br><sp=
an>     for (int trailing =3D 1; trailing &lt; CTRL_MSG_TLV_HEADER_LEN; tra=
iling++)</span><br><span>@@ -330,7 +332,7 @@</span><br><span>         {</sp=
an><br><span>             assert_true(buf_write_u8(&amp;buf, 0));</span><br=
><span>         }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    =
    assert_false(ctrl_msg_find_tlv(&amp;buf, TLV_TYPE_PROBE_REQUEST, &amp;v=
alue));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        asse=
rt_false(probe_request_find(&amp;buf, &amp;out));</span><br><span>     }</s=
pan><br><span> </span><br><span>     gc_free(&amp;gc);</span><br><span>@@ -=
339,65 +341,36 @@</span><br><span> /* An unknown TLV marked optional after =
the wanted one is skipped, and the</span><br><span>  * wanted value is stil=
l the one returned=2E */</span><br><span> void</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-test_find_tlv_skips_optional_after_wanted(void **s=
tate)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+test_probe_fin=
d_skips_optional_after_wanted(void **state)</span><br><span> {</span><br><s=
pan>     struct gc_arena gc =3D gc_new();</span><br><span>     struct buffe=
r buf =3D alloc_buf_gc(128, &amp;gc);</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-    struct buffer value;</span><br><span> </span><br><span>=
     const struct probe_request in =3D { =2Erequest_id =3D 1, =2Etimestamp =
=3D 7 };</span><br><span>     assert_true(probe_request_write(&amp;buf, &am=
p;in));</span><br><span>     assert_true(ctrl_msg_tlv_write_header(&amp;buf=
, 0x7ff, true, 4));</span><br><span>     assert_true(buf_write_u32(&amp;buf=
, 0));</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-    assert_true(ctrl_msg_find_tlv(&amp;buf, TLV_TYPE_PROBE_REQUEST, &amp=
;value));</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    assert_i=
nt_equal(BLEN(&amp;value), PROBE_REQUEST_LEN);</span><br><span>     struct =
probe_request out =3D { 0 };</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-    assert_true(probe_request_read(&amp;value, &amp;out));</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    assert_true(probe_request=
_find(&amp;buf, &amp;out));</span><br><span>     assert_true(out=2Etimestam=
p =3D=3D 7);</span><br><span> </span><br><span>     gc_free(&amp;gc);</span=
><br><span> }</span><br><span> </span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-/* A TLV we do not know that is not marked optional carries somet=
hing its</span><br><span style=3D"color: hsl(0, 100%, 40%);">- * sender req=
uires us to act on, so the scan rejects the message whether that</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">- * TLV comes before or after the=
 wanted one=2E */</span><br><span style=3D"color: hsl(0, 100%, 40%);">-void=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-test_find_tlv_rejects=
_unknown_mandatory(void **state)</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-{</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    struc=
t gc_arena gc =3D gc_new();</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-    struct buffer value;</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-    const struct probe_request in =3D { =2Erequest_id =3D 1, =2Eti=
mestamp =3D 7 };</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">-    struct buffer before =
=3D alloc_buf_gc(128, &amp;gc);</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-    assert_true(ctrl_msg_tlv_write_header(&amp;before, 0x7ff, fal=
se, 4));</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    assert_tr=
ue(buf_write_u32(&amp;before, 0xcafef00d));</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-    assert_true(probe_request_write(&amp;before, &amp=
;in));</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><spa=
n style=3D"color: hsl(0, 100%, 40%);">-    struct buffer after =3D alloc_bu=
f_gc(128, &amp;gc);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-  =
  assert_true(probe_request_write(&amp;after, &amp;in));</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-    assert_true(ctrl_msg_tlv_write_heade=
r(&amp;after, 0x7ff, false, 4));</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-    assert_true(buf_write_u32(&amp;after, 0xcafef00d));</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-    assert_false(ctrl_msg_find_tlv(&amp;before, TLV=
_TYPE_PROBE_REQUEST, &amp;value));</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-    assert_false(ctrl_msg_find_tlv(&amp;after, TLV_TYPE_PROBE_=
REQUEST, &amp;value));</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    gc_free(&amp;gc)=
;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-}</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-</span><br><span> /* The wanted TLV may =
occur only once: a second one rejects the message=2E Repeats</span><br><spa=
n>  * of an unknown TLV marked optional are skipped like any other=2E */</s=
pan><br><span> void</span><br><span style=3D"color: hsl(0, 100%, 40%);">-te=
st_find_tlv_rejects_duplicate(void **state)</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+test_probe_find_rejects_duplicate(void **state)</sp=
an><br><span> {</span><br><span>     struct gc_arena gc =3D gc_new();</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-    struct buffer value;</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct probe_reque=
st out =3D { 0 };</span><br><span>     const struct probe_request in =3D { =
=2Erequest_id =3D 1 };</span><br><span> </span><br><span>     struct buffer=
 buf =3D alloc_buf_gc(128, &amp;gc);</span><br><span>     assert_true(probe=
_request_write(&amp;buf, &amp;in));</span><br><span>     assert_true(probe_=
request_write(&amp;buf, &amp;in));</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-    assert_false(ctrl_msg_find_tlv(&amp;buf, TLV_TYPE_PROBE_RE=
QUEST, &amp;value));</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    assert_false(probe_request_find(&amp;buf, &amp;out));</span><br><span>=
 </span><br><span>     buf =3D alloc_buf_gc(128, &amp;gc);</span><br><span>=
     for (int i =3D 0; i &lt; 2; i++)</span><br><span>@@ -406,20 +379,20 @@=
</span><br><span>         assert_true(buf_write_u32(&amp;buf, 0));</span><b=
r><span>     }</span><br><span>     assert_true(probe_request_write(&amp;bu=
f, &amp;in));</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    asse=
rt_true(ctrl_msg_find_tlv(&amp;buf, TLV_TYPE_PROBE_REQUEST, &amp;value));</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_true(probe=
_request_find(&amp;buf, &amp;out));</span><br><span> </span><br><span>     =
gc_free(&amp;gc);</span><br><span> }</span><br><span> </span><br><span> /* =
An empty payload holds no TLV=2E */</span><br><span> void</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-test_find_tlv_empty_payload(void **stat=
e)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+test_probe_find_e=
mpty_payload(void **state)</span><br><span> {</span><br><span>     struct g=
c_arena gc =3D gc_new();</span><br><span>     struct buffer buf =3D alloc_b=
uf_gc(16, &amp;gc);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-  =
  struct buffer value;</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    struct probe_request out =3D { 0 };</span><br><span> </span><br><spa=
n style=3D"color: hsl(0, 100%, 40%);">-    assert_false(ctrl_msg_find_tlv(&=
amp;buf, TLV_TYPE_PROBE_REQUEST, &amp;value));</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    assert_false(probe_request_find(&amp;buf, &a=
mp;out));</span><br><span> </span><br><span>     gc_free(&amp;gc);</span><b=
r><span> }</span><br><span>diff --git a/tests/unit_tests/openvpn/test_probe=
=2Eh b/tests/unit_tests/openvpn/test_probe=2Eh</span><br><span>index f503a3=
4=2E=2E8859ede 100644</span><br><span>--- a/tests/unit_tests/openvpn/test_p=
robe=2Eh</span><br><span>+++ b/tests/unit_tests/openvpn/test_probe=2Eh</spa=
n><br><span>@@ -39,17 +39,16 @@</span><br><span> </span><br><span> void tes=
t_probe_reply_flags_contradict(void **state);</span><br><span> </span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-void test_find_tlv_value_truncate=
d(void **state);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+voi=
d test_probe_find_value_truncated(void **state);</span><br><span> </span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-void test_find_tlv_trailing_by=
tes(void **state);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+v=
oid test_probe_find_trailing_bytes(void **state);</span><br><span> </span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-void test_find_tlv_skips_opti=
onal_after_wanted(void **state);</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+void test_probe_find_skips_optional_after_wanted(void **state)=
;</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-vo=
id test_find_tlv_rejects_unknown_mandatory(void **state);</span><br><span> =
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-void test_find_tlv_re=
jects_duplicate(void **state);</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+void test_probe_find_rejects_duplicate(void **state);</span><br>=
<span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-void test_find=
_tlv_empty_payload(void **state);</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+void test_probe_find_empty_payload(void **state);</span><br><=
span> </span><br><span> void test_probe_request_find(void **state);</span><=
br></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/open=
vpn/+/2395?usp=3Demail">change 2395</a>=2E To unsubscribe, or for help writ=
ing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?=
usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2E=
org/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://sch=
ema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenv=
pn=2Enet/c/openvpn/+/2395?usp=3Demail"/><meta itemprop=3D"name" content=3D"=
View Change"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType=
: merged </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>=

<div style=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"di=
splay:none"> Gerrit-Change-Id: I00032bd06b32bbc18bce092e2ebd1ec0c5c7b907 </=
div>
<div style=3D"display:none"> Gerrit-Change-Number: 2395 </div>
<div st=
yle=3D"display:none"> Gerrit-PatchSet: 7 </div>
<div style=3D"display:none"=
> Gerrit-Owner: Lev Stipakov &lt;lstipakov@gmail=2Ecom&gt; </div>
<div styl=
e=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=
=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan=
 Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none">=
 Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; <=
/div>

</body></html>
--MUNOU6UUKlA=--


--===============5186859250832626345==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============5186859250832626345==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============5186859250832626345==--

