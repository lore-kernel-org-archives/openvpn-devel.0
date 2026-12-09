Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9C57606A31D
	for <openvpn-devel@archiver.kernel.org>; Wed,  9 Dec 2026 17:01:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=FJdi2DgP;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Fjp5SAuB;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=TXk2GVT+;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=VBvqa0l3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=WBBgMQJbxZYOlK32npfTeghIxa3mBMatZDjcHekwUj8=; b=FJdi2DgPpOWggNVkRiUxFm1FqV
	n3poQGOUsHgrH3kZGyPFKSYYraKWI/3tszfFhJi5fBfq1lTSsD4YOU/fPWhRRKDpEN2z5Rzw/BWMZ
	eN1zwD3DWkRsblwN+rm2dwnVaRP0wopjw4bTlvvYx/ZZf8PI6V29toXEhueLUZGRb9Y8=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xbL38-0000000063N-2IzA;
	Wed, 09 Dec 2026 17:01:50 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xbL37-0000000063G-16Gl
 for openvpn-devel@lists.sourceforge.net;
 Wed, 09 Dec 2026 17:01:49 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=sGwicFB7UokqrSCstGI84pS1hG+r/aRJZWjSjYyatmQ=; b=Fjp5SAuBelU70x/X0Te02hiJ1o
 HKLE2EtHqY6GXBtysyofIUaGbxKBej1E5S5T5A2BMNxmsKa6JWoxD7lm7lDQylvSyLHCy01Lg47EN
 pZFMeJ7weQ4AOze6BeK4bm4o4H42y/OTm6WW1ifwyVdbxSQi5PgvC8KWMq2RLlD/lHB4=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=sGwicFB7UokqrSCstGI84pS1hG+r/aRJZWjSjYyatmQ=; b=TXk2GVT+ubUuzl4nPrnwG9YT76
 KWbGavlzc2qbDmKjdOp6cqZOgKRngorDNLk8vTKe+YnmecPA3i+ONnw7ySkab64IJGiLnMcjsCI08
 48+QgL6puLQhFcsvdhlQ492vo+IlqJ5MRzQjSbgRxOctbh+iGq9q7hoIOruv3J3tMOgo=;
Received: from mail-wm1-f47.google.com ([209.85.128.47])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xbL34-000000008DD-2mnA for openvpn-devel@lists.sourceforge.net;
 Wed, 09 Dec 2026 17:01:49 +0000
Received: by mail-wm1-f47.google.com with SMTP id
 5b1f17b1804b1-4bb69f5b161so7733815e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 09 Dec 2026 09:01:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796835700; x=1797440500; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=sGwicFB7UokqrSCstGI84pS1hG+r/aRJZWjSjYyatmQ=;
 b=VBvqa0l3dEEyu2ofMFkSxEV4rr4iLSOC70l5tn3LURvRjp+vy0YTKpaXU6dhdaE58U
 oi0fbnnTYT6OhshnAj8nrzTx3C8hec0Cde6u9nPQbgXjkGyHunJnV/bcSJR86uLz9RFD
 QveQvAMDyb/1I/JRT1JV1ob4wY5CrmQnUX6iGs2dLhzQh0Ep+yGot2nASulj7ucEzJ8h
 3aTt1gnhuZJ5GQgsTaI/ysfYOz6c9QZAZhD7CmoohHX+f5HomNka67ZuTi9zroQp3cyX
 e1X3/trSjbVHKavTwDgCsLheSB3JHpBOl4Y4MmaKCm8g7TD+gPXl6445mGnjp/40NzZ7
 v/lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796835700; x=1797440500;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=sGwicFB7UokqrSCstGI84pS1hG+r/aRJZWjSjYyatmQ=;
 b=Ha5rAQhVDBj0u83PoTSVrroK+mcHjF49ye3SodZIK0LC8Km0l1A5wuSICsF2qsWBS6
 dnbJ+46za4K06USh4It8xDfUYdtnUw1mt72rcNDztwz0huCJCIF/DFBoJSPN5vEf66Z+
 JJqf0uB68TwnMAMx2qsqjZKKxlVCf6tJHGpu7lXJQH2FY8GB7H9STcmjjiM8azEcrvk5
 n1h/WqiV6OYrtihWAxa01ml9IicC9VsIeMwLxMelSqZJzpsUyCFt18TTlDeG2ETj3JiG
 amXo8LoiQ+3Gb9UmQA7n418LVJFjXcHYEAXHf6trPNB4TDEeTyxYAcWa0aynIIcjEsX9
 k8yw==
X-Gm-Message-State: APuU4Z8HqJTlJBr1QRXDvHQKm49O2UOTToNIEjaKvQ+Sj2WG9Ayq/X6+
 Od6m9Rn4TGdyRbrVQ0BVYdiy8NJsQu+aDQJua8QjaGhEDTfoSrZdMeAgLFdJ23R4wDZg2RM6L5+
 jJjB0xDhchUigUnlnHi8HHAqv4nzGF/RQPAQpiwX9fWZT0EMuqw8vkl/clHlbxTBvH8oU
X-Gm-Gg: AZFdTZc6Se+FmOrSjl4FGFC+9kMvdVAr9OYkZQs8PL8BxutmCOTQFCOwn9hP+FOekZY
 Tu9oRWYEBAqFyHm5TYeqh12A86qG6mcV0vU9AW8LDobEs/uOmc+pofpPeEIJZ9wZmzXLD6DTwWR
 7a7KASR/bpsEiqaiixZa/CDcgb+V7OEWEtBH6X41KS/uxNs+hYG2CZB65PEewnlYTciuGDMZfvr
 IdzyPZQyll3yDcbsNK3Iz1pbYt3+lpdRmKeSy5T8t7drUwlHMe1fciLLI+zxDFAVvjhCv8nxiUA
 a3ynBGU9U8Ga259jRHVZx2g4DRELAHRfUAJL8+JltZ7xszys57Lh1lb2ufw/uw2Pyx88wmnfpEy
 bc/8BOzqocV0SGfTwP52OYMsjzu1w54KTGO7ENEFsFVaYFE849XxrCH6qXHpH+42U39eAL0zoCd
 JWYQwdYKWHok40rIDrKT+NOYGPUFHmwoqUF2enSLe5ke/+8dLBCtM6mP8X5z+W6v+ojOVh9aJE4
 43yqEU0iGYijOlMd9E/QADYwjhqhD8JCqno0kCVppGr4mAyjdkyWs1BUvN9VKQ/qj6MFTuoBIo2
 oxyEqJRETgXk9tx3Ge/vQHMBdpuUZoMaBgz45SUixAKNFTeqLgJXFEdTqKRSugJlz2dsFzNNY0R
 gtRqhXJGii/CYXtFLB8JsTaO/bjHs3GtIz+67hV5KC1bucR9YETnrzeDcM1HA3rDMeoi94RkV5B
 UBKguffW1PG+2LnA==
X-Received: by 2002:a05:600c:2cb:b0:4bb:c9f8:aeb with SMTP id
 5b1f17b1804b1-4bc0ecc4c86mr50852635e9.1.1796835699648; 
 Wed, 09 Dec 2026 09:01:39 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc1a02e58esm416615e9.14.2026.12.09.09.01.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 09:01:39 -0800 (PST)
X-Google-Original-From: "Lev Stipakov (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 9 Dec 2026 17:01:36 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 4
X-Gerrit-Change-Id: I00032bd06b32bbc18bce092e2ebd1ec0c5c7b907
X-Gerrit-Change-Number: 2395
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2395?usp=email>
X-Gerrit-Commit: 3b369bc3aeac323c2d9b0aec45f09e2dfab44f8e
In-Reply-To: <gerrit.1796232760000.I00032bd06b32bbc18bce092e2ebd1ec0c5c7b907@gerrit.openvpn.net>
References: <gerrit.1796232760000.I00032bd06b32bbc18bce092e2ebd1ec0c5c7b907@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MjMyNzYwMDAwLkkwMDAzMmJkMDZiMzJiYmMxOGJjZTA5MmUyZWJkMWVjMGM1YzdiOTA3QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <2f5c5430ec445d45b13839cae85691b65335fe26-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xbL34-000000008DD-2mnA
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
Reply-To: lstipakov@gmail.com, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Lev Stipakov \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============3765627128258115170=="
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3765627128258115170==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="Hein8vCdRP4="; charset=UTF-8

--Hein8vCdRP4=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Lev Stipakov, R=C4=83zv=
an Cojocaru=2E

Hello Arne Schwabe, R=C4=83zvan Cojocaru, 

I'd like you to=
 reexamine a change=2E Please visit

    https://gerrit=2Eopenvpn=2Enet/c/o=
penvpn/+/2395?usp=3Demail

to look at the new patch set (#4)=2E

The follow=
ing approvals got outdated and were removed:
Code-Review-1 by R=C4=83zvan C=
ojocaru


Change subject: probe: Move the probe TLV rules out of the generi=
c TLV layer
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

p=
robe: Move the probe TLV rules out of the generic TLV layer

ctrl_msg_find_=
tlv() walked a payload for one TLV type and rejected the
message on a secon=
d TLV of that type or on any TLV it did not understand
that was not marked =
optional=2E Both rules belong to the probe messages,
not to the TLV framing=
: the specification allows several TLVs of a type
unless that type forbids =
it, and the probe request and probe reply are
the ones that forbid it=2E A =
later message whose TLVs may repeat could not
have used the helper=2E

Move=
 the walk into probe=2Ec as probe_tlv_find(), where the rules it
applies ar=
e the rules of the messages it parses, and drop the generic
helper=2E ctrl_=
msg_tlv_next() remains the TLV layer's way of walking a
payload, which is w=
hat a message carrying several TLVs it knows about
will want=2E

No behavio=
ur change: the tests that covered the rules now reach them
through probe_re=
quest_find(), and the ones that only needed a TLV value
decoded take it fro=
m ctrl_msg_tlv_next()=2E

Change-Id: I00032bd06b32bbc18bce092e2ebd1ec0c5c7b=
907
Signed-off-by: Lev Stipakov <lev@openvpn=2Enet>
---
M src/openvpn/contr=
ol_msg=2Ec
M src/openvpn/control_msg=2Eh
M src/openvpn/probe=2Ec
M src/open=
vpn/probe=2Eh
M tests/unit_tests/openvpn/test_pkt=2Ec
M tests/unit_tests/op=
envpn/test_probe=2Ec
M tests/unit_tests/openvpn/test_probe=2Eh
7 files chan=
ged, 81 insertions(+), 123 deletions(-)


  git pull ssh://gerrit=2Eopenvpn=
=2Enet:29418/openvpn refs/changes/95/2395/4

diff --git a/src/openvpn/contr=
ol_msg=2Ec b/src/openvpn/control_msg=2Ec
index a77413f=2E=2Ee14355c 100644
=
--- a/src/openvpn/control_msg=2Ec
+++ b/src/openvpn/control_msg=2Ec
@@ -91,=
32 +91,3 @@
     buf_set_read(value, v, hdr->value_len);
     return true;
=
 }
-
-bool
-ctrl_msg_find_tlv(struct buffer *payload, uint16_t wanted_type,=
 struct buffer *value)
-{
-    bool found =3D false;
-    while (BLEN(paylo=
ad) > 0)
-    {
-        struct ctrl_msg_tlv_header hdr;
-        struct bu=
ffer v;
-        if (!ctrl_msg_tlv_next(payload, &hdr, &v))
-        {
-   =
         return false;
-        }
-        if (hdr=2Etype =3D=3D wanted_typ=
e)
-        {
-            if (found)
-            {
-                retur=
n false; /* the TLV may occur only once */
-            }
-            *val=
ue =3D v;
-            found =3D true;
-        }
-        else if (!hdr=2E=
optional)
-        {
-            return false; /* a mandatory TLV we do no=
t understand, wherever it sits */
-        }
-    }
-    return found;
-}
d=
iff --git a/src/openvpn/control_msg=2Eh b/src/openvpn/control_msg=2Eh
index=
 bf3525f=2E=2E307d1f0 100644
--- a/src/openvpn/control_msg=2Eh
+++ b/src/op=
envpn/control_msg=2Eh
@@ -107,32 +107,4 @@
  */
 bool ctrl_msg_tlv_next(str=
uct buffer *buf, struct ctrl_msg_tlv_header *hdr, struct buffer *value);
 
=
-/**
- * Scan payload for the TLV of type wanted_type, skipping any other T=
LV type
- * that is marked optional=2E
- *
- * This is for messages that ca=
rry exactly one mandatory TLV, which is what the
- * probe messages are=2E =
Any other TLV that is not marked optional invalidates
- * the message where=
ver it appears, as does a second TLV of wanted_type, so the
- * whole seque=
nce is walked even once the wanted TLV has been found=2E A message
- * carr=
ying several mandatory TLVs walks them with ctrl_msg_tlv_next() instead=2E
=
- *
- * The optional flag is consulted only for the types the caller did no=
t ask
- * for: it says whether a TLV may be ignored when its type is not un=
derstood,
- * so it carries nothing for wanted_type, which is matched on th=
e type alone=2E
- *
- * On success value covers exactly the found TLV's val=
ue bytes; as in
- * ctrl_msg_tlv_next(), a header claiming more bytes than =
payload holds is
- * rejected rather than reported as found=2E payload is c=
onsumed as it is read=2E
- *
- * @param payload      buffer positioned at a=
 TLV header
- * @param wanted_type  the TLV type to look for
- * @param val=
ue        set to a buffer covering the found TLV's value; it points
- *    =
                 into payload and owns no storage
- * @return true if the T=
LV was found, false if it is absent or present more
- *         than once, =
if a TLV header or value is malformed or truncated, or if
- *         a TLV=
 we do not understand is not marked optional=2E
- */
-bool ctrl_msg_find_tl=
v(struct buffer *payload, uint16_t wanted_type, struct buffer *value);
-
 #=
endif /* ifndef CONTROL_MSG_H */
diff --git a/src/openvpn/probe=2Ec b/src/o=
penvpn/probe=2Ec
index d7211be=2E=2Ef63b142 100644
--- a/src/openvpn/probe=
=2Ec
+++ b/src/openvpn/probe=2Ec
@@ -93,11 +93,55 @@
     return true;
 }
 =

+/* Walk the TLVs of a received message and return the value of the one of=

+ * wanted_type=2E Both probe TLVs may appear only once in a CONTROL_V2 me=
ssage --
+ * the specification says so for the request to rule out amplific=
ation, and for
+ * the reply because it answers a single request -- so a se=
cond one rejects the
+ * message, as does any TLV we do not understand that=
 is not marked optional,
+ * wherever it sits=2E Hence the whole sequence i=
s walked even once the wanted
+ * TLV has been found=2E
+ *
+ * These are r=
ules of the probe messages, not of the TLV framing: the
+ * specification a=
llows repeats of a type unless that type forbids them, so a
+ * message who=
se TLVs do not is parsed with ctrl_msg_tlv_next() directly=2E
+ */
+static =
bool
+probe_tlv_find(struct buffer *payload, uint16_t wanted_type, struct b=
uffer *value)
+{
+    bool found =3D false;
+    while (BLEN(payload) > 0)
=
+    {
+        struct ctrl_msg_tlv_header hdr;
+        struct buffer v;
+=
        if (!ctrl_msg_tlv_next(payload, &hdr, &v))
+        {
+            =
return false;
+        }
+        if (hdr=2Etype =3D=3D wanted_type)
+     =
   {
+            if (found)
+            {
+                return false;
=
+            }
+            *value =3D v;
+            found =3D true;
+   =
     }
+        else if (!hdr=2Eoptional)
+        {
+            /* The op=
tional flag is only consulted here, for a type we did not
+             * a=
sk for: it says whether a TLV may be ignored when its type is
+            =
 * not understood, so it carries nothing for wanted_type=2E */
+           =
 return false;
+        }
+    }
+    return found;
+}
+
 bool
 probe_reque=
st_find(struct buffer *payload, struct probe_request *req)
 {
     struct b=
uffer value;
-    return ctrl_msg_find_tlv(payload, TLV_TYPE_PROBE_REQUEST,=
 &value)
+    return probe_tlv_find(payload, TLV_TYPE_PROBE_REQUEST, &value=
)
            && probe_request_read(&value, req);
 }
 
@@ -105,7 +149,7 @@
=
 probe_reply_find(struct buffer *payload, struct probe_reply *reply)
 {
   =
  struct buffer value;
-    return ctrl_msg_find_tlv(payload, TLV_TYPE_PROB=
E_REPLY, &value)
+    return probe_tlv_find(payload, TLV_TYPE_PROBE_REPLY, =
&value)
            && probe_reply_read(&value, reply);
 }
 
diff --git a/s=
rc/openvpn/probe=2Eh b/src/openvpn/probe=2Eh
index 8069c67=2E=2Ea97c37f 100=
644
--- a/src/openvpn/probe=2Eh
+++ b/src/openvpn/probe=2Eh
@@ -107,7 +107,=
7 @@
 /**
  * Read a probe request TLV value from buf=2E
  *
- * buf must c=
over exactly the TLV's value, as ctrl_msg_find_tlv() returns it=2E
+ * buf =
must cover exactly the TLV's value, as ctrl_msg_tlv_next() returns it=2E
  =
* Bytes beyond the fields understood here are ignored, so a longer value fr=
om
  * a future version still parses=2E Flag bits that are not known are ke=
pt in
  * flags rather than rejected, for the same reason=2E
@@ -143,8 +143=
,8 @@
  * message and parse it=2E
  *
  * A TLV of another type is skipped =
if it is marked optional and rejects the
- * whole message if it is not, as=
 ctrl_msg_find_tlv() defines=2E payload is
- * consumed as it is read=2E
+ =
* whole message if it is not, and a second probe request rejects it too=2E
=
+ * payload is consumed as it is read=2E
  *
  * @param payload  the messag=
e payload, positioned at the first TLV
  * @param req      filled with the =
probe request on success
diff --git a/tests/unit_tests/openvpn/test_pkt=2Ec=
 b/tests/unit_tests/openvpn/test_pkt=2Ec
index dc5589f=2E=2E91c4d51 100644
=
--- a/tests/unit_tests/openvpn/test_pkt=2Ec
+++ b/tests/unit_tests/openvpn/=
test_pkt=2Ec
@@ -968,12 +968,11 @@
         cmocka_unit_test(test_probe_req=
uest_too_short),
         cmocka_unit_test(test_probe_reply_too_short),
   =
      cmocka_unit_test(test_probe_reply_flags_contradict),
-        cmocka_=
unit_test(test_find_tlv_value_truncated),
-        cmocka_unit_test(test_fi=
nd_tlv_trailing_bytes),
-        cmocka_unit_test(test_find_tlv_skips_optio=
nal_after_wanted),
-        cmocka_unit_test(test_find_tlv_rejects_unknown_=
mandatory),
-        cmocka_unit_test(test_find_tlv_rejects_duplicate),
-  =
      cmocka_unit_test(test_find_tlv_empty_payload),
+        cmocka_unit_t=
est(test_probe_find_value_truncated),
+        cmocka_unit_test(test_probe_=
find_trailing_bytes),
+        cmocka_unit_test(test_probe_find_skips_optio=
nal_after_wanted),
+        cmocka_unit_test(test_probe_find_rejects_duplic=
ate),
+        cmocka_unit_test(test_probe_find_empty_payload),
         cm=
ocka_unit_test(test_probe_request_find),
         cmocka_unit_test(test_pro=
be_request_find_skips_unknown),
         cmocka_unit_test(test_probe_reques=
t_find_rejects_unknown_mandatory),
diff --git a/tests/unit_tests/openvpn/te=
st_probe=2Ec b/tests/unit_tests/openvpn/test_probe=2Ec
index 335f8d6=2E=2Ea=
1b5305 100644
--- a/tests/unit_tests/openvpn/test_probe=2Ec
+++ b/tests/uni=
t_tests/openvpn/test_probe=2Ec
@@ -59,7 +59,7 @@
     assert_int_equal(hdr=
=2Evalue_len, PROBE_REQUEST_LEN);
 
     struct buffer value;
-    assert_t=
rue(ctrl_msg_find_tlv(&buf, TLV_TYPE_PROBE_REQUEST, &value));
+    assert_t=
rue(ctrl_msg_tlv_next(&buf, &hdr, &value));
     assert_int_equal(BLEN(&val=
ue), PROBE_REQUEST_LEN);
 
     struct probe_request out =3D { 0 };
@@ -129=
,7 +129,7 @@
     assert_int_equal(hdr=2Evalue_len, PROBE_REPLY_LEN);
 
   =
  struct buffer value;
-    assert_true(ctrl_msg_find_tlv(&buf, TLV_TYPE_PR=
OBE_REPLY, &value));
+    assert_true(ctrl_msg_tlv_next(&buf, &hdr, &value)=
);
 
     struct probe_reply out =3D { 0 };
     assert_true(probe_reply_re=
ad(&value, &out));
@@ -198,8 +198,9 @@
     assert_true(buf_write_u32(&buf,=
 0x80000000));    /* flags, unknown bit set */
     assert_true(buf_write_u=
32(&buf, 0x11223344));    /* unknown trailing field */
 
+    struct ctrl_m=
sg_tlv_header hdr;
     struct buffer value;
-    assert_true(ctrl_msg_find=
_tlv(&buf, TLV_TYPE_PROBE_REQUEST, &value));
+    assert_true(ctrl_msg_tlv_=
next(&buf, &hdr, &value));
     assert_int_equal(BLEN(&value), extended_len=
);
 
     struct probe_request out =3D { 0 };
@@ -277,8 +278,9 @@
         =
const struct probe_reply in =3D { =2Erequest_id =3D 1, =2Eflags =3D flags }=
;
         assert_true(probe_reply_write(&buf, &in));
 
+        struct ctr=
l_msg_tlv_header hdr;
         struct buffer value;
-        assert_true(ct=
rl_msg_find_tlv(&buf, TLV_TYPE_PROBE_REPLY, &value));
+        assert_true(=
ctrl_msg_tlv_next(&buf, &hdr, &value));
 
         struct probe_reply out =
=3D { 0 };
         assert_int_equal(probe_reply_read(&value, &out), expect=
_ok);
@@ -291,23 +293,23 @@
  * rejected by the scan rather than reported a=
s found -- for the TLV being
  * looked for as much as for one that would m=
erely be skipped=2E */
 void
-test_find_tlv_value_truncated(void **state)
+=
test_probe_find_value_truncated(void **state)
 {
     struct gc_arena gc =
=3D gc_new();
-    struct buffer value;
+    struct probe_request out =3D {=
 0 };
 
     /* the wanted TLV declares 20 value bytes, only 8 are present =
*/
     struct buffer buf =3D alloc_buf_gc(128, &gc);
     assert_true(ctrl=
_msg_tlv_write_header(&buf, TLV_TYPE_PROBE_REQUEST, false, PROBE_REQUEST_LE=
N));
     assert_true(buf_write_u64(&buf, 0xdeadbeefULL));
-    assert_fals=
e(ctrl_msg_find_tlv(&buf, TLV_TYPE_PROBE_REQUEST, &value));
+    assert_fal=
se(probe_request_find(&buf, &out));
 
     /* same defect on a TLV that wou=
ld be skipped: the scan must not walk past
      * the end of the payload l=
ooking for the next header */
     struct buffer buf2 =3D alloc_buf_gc(128,=
 &gc);
     assert_true(ctrl_msg_tlv_write_header(&buf2, 0x7ff, false, 64))=
;
     assert_true(buf_write_u32(&buf2, 0));
-    assert_false(ctrl_msg_fin=
d_tlv(&buf2, TLV_TYPE_PROBE_REQUEST, &value));
+    assert_false(probe_requ=
est_find(&buf2, &out));
 
     gc_free(&gc);
 }
@@ -315,10 +317,10 @@
 /* B=
ytes left over after the last TLV that are too few for a header make the
  =
* message malformed, even when the wanted TLV was already found=2E */
 void=

-test_find_tlv_trailing_bytes(void **state)
+test_probe_find_trailing_byte=
s(void **state)
 {
     struct gc_arena gc =3D gc_new();
-    struct buffer=
 value;
+    struct probe_request out =3D { 0 };
 
     /* 1 to 3 bytes: le=
ss than a 4-byte TLV header */
     for (int trailing =3D 1; trailing < CTR=
L_MSG_TLV_HEADER_LEN; trailing++)
@@ -330,7 +332,7 @@
         {
          =
   assert_true(buf_write_u8(&buf, 0));
         }
-        assert_false(ctr=
l_msg_find_tlv(&buf, TLV_TYPE_PROBE_REQUEST, &value));
+        assert_fals=
e(probe_request_find(&buf, &out));
     }
 
     gc_free(&gc);
@@ -339,65 +=
341,36 @@
 /* An unknown TLV marked optional after the wanted one is skippe=
d, and the
  * wanted value is still the one returned=2E */
 void
-test_fin=
d_tlv_skips_optional_after_wanted(void **state)
+test_probe_find_skips_opti=
onal_after_wanted(void **state)
 {
     struct gc_arena gc =3D gc_new();
  =
   struct buffer buf =3D alloc_buf_gc(128, &gc);
-    struct buffer value;
=
 
     const struct probe_request in =3D { =2Erequest_id =3D 1, =2Etimestam=
p =3D 7 };
     assert_true(probe_request_write(&buf, &in));
     assert_tr=
ue(ctrl_msg_tlv_write_header(&buf, 0x7ff, true, 4));
     assert_true(buf_w=
rite_u32(&buf, 0));
 
-    assert_true(ctrl_msg_find_tlv(&buf, TLV_TYPE_PRO=
BE_REQUEST, &value));
-    assert_int_equal(BLEN(&value), PROBE_REQUEST_LEN=
);
     struct probe_request out =3D { 0 };
-    assert_true(probe_request_=
read(&value, &out));
+    assert_true(probe_request_find(&buf, &out));
    =
 assert_true(out=2Etimestamp =3D=3D 7);
 
     gc_free(&gc);
 }
 
-/* A TLV=
 we do not know that is not marked optional carries something its
- * sende=
r requires us to act on, so the scan rejects the message whether that
- * T=
LV comes before or after the wanted one=2E */
-void
-test_find_tlv_rejects_=
unknown_mandatory(void **state)
-{
-    struct gc_arena gc =3D gc_new();
- =
   struct buffer value;
-    const struct probe_request in =3D { =2Erequest=
_id =3D 1, =2Etimestamp =3D 7 };
-
-    struct buffer before =3D alloc_buf_=
gc(128, &gc);
-    assert_true(ctrl_msg_tlv_write_header(&before, 0x7ff, fa=
lse, 4));
-    assert_true(buf_write_u32(&before, 0xcafef00d));
-    assert=
_true(probe_request_write(&before, &in));
-
-    struct buffer after =3D al=
loc_buf_gc(128, &gc);
-    assert_true(probe_request_write(&after, &in));
-=
    assert_true(ctrl_msg_tlv_write_header(&after, 0x7ff, false, 4));
-    a=
ssert_true(buf_write_u32(&after, 0xcafef00d));
-
-    assert_false(ctrl_msg=
_find_tlv(&before, TLV_TYPE_PROBE_REQUEST, &value));
-    assert_false(ctrl=
_msg_find_tlv(&after, TLV_TYPE_PROBE_REQUEST, &value));
-
-    gc_free(&gc)=
;
-}
-
 /* The wanted TLV may occur only once: a second one rejects the mes=
sage=2E Repeats
  * of an unknown TLV marked optional are skipped like any =
other=2E */
 void
-test_find_tlv_rejects_duplicate(void **state)
+test_prob=
e_find_rejects_duplicate(void **state)
 {
     struct gc_arena gc =3D gc_ne=
w();
-    struct buffer value;
+    struct probe_request out =3D { 0 };
   =
  const struct probe_request in =3D { =2Erequest_id =3D 1 };
 
     struct =
buffer buf =3D alloc_buf_gc(128, &gc);
     assert_true(probe_request_write=
(&buf, &in));
     assert_true(probe_request_write(&buf, &in));
-    assert=
_false(ctrl_msg_find_tlv(&buf, TLV_TYPE_PROBE_REQUEST, &value));
+    asser=
t_false(probe_request_find(&buf, &out));
 
     buf =3D alloc_buf_gc(128, &=
gc);
     for (int i =3D 0; i < 2; i++)
@@ -406,20 +379,20 @@
         asse=
rt_true(buf_write_u32(&buf, 0));
     }
     assert_true(probe_request_writ=
e(&buf, &in));
-    assert_true(ctrl_msg_find_tlv(&buf, TLV_TYPE_PROBE_REQU=
EST, &value));
+    assert_true(probe_request_find(&buf, &out));
 
     gc_=
free(&gc);
 }
 
 /* An empty payload holds no TLV=2E */
 void
-test_find_tl=
v_empty_payload(void **state)
+test_probe_find_empty_payload(void **state)
=
 {
     struct gc_arena gc =3D gc_new();
     struct buffer buf =3D alloc_b=
uf_gc(16, &gc);
-    struct buffer value;
+    struct probe_request out =3D=
 { 0 };
 
-    assert_false(ctrl_msg_find_tlv(&buf, TLV_TYPE_PROBE_REQUEST,=
 &value));
+    assert_false(probe_request_find(&buf, &out));
 
     gc_fre=
e(&gc);
 }
diff --git a/tests/unit_tests/openvpn/test_probe=2Eh b/tests/uni=
t_tests/openvpn/test_probe=2Eh
index ee61754=2E=2E6aa0672 100644
--- a/test=
s/unit_tests/openvpn/test_probe=2Eh
+++ b/tests/unit_tests/openvpn/test_pro=
be=2Eh
@@ -39,17 +39,16 @@
 
 void test_probe_reply_flags_contradict(void *=
*state);
 
-void test_find_tlv_value_truncated(void **state);
+void test_pr=
obe_find_value_truncated(void **state);
 
-void test_find_tlv_trailing_byte=
s(void **state);
+void test_probe_find_trailing_bytes(void **state);
 
-voi=
d test_find_tlv_skips_optional_after_wanted(void **state);
+void test_probe=
_find_skips_optional_after_wanted(void **state);
 
-void test_find_tlv_reje=
cts_unknown_mandatory(void **state);
 
-void test_find_tlv_rejects_duplicat=
e(void **state);
+void test_probe_find_rejects_duplicate(void **state);
 
-=
void test_find_tlv_empty_payload(void **state);
+void test_probe_find_empty=
_payload(void **state);
 
 void test_probe_request_find(void **state);
 

-=
- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2395?usp=3Dema=
il
To unsubscribe, or for help writing mail filters, visit https://gerrit=
=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: newpatchset
Gerr=
it-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I00032bd06b32bb=
c18bce092e2ebd1ec0c5c7b907
Gerrit-Change-Number: 2395
Gerrit-PatchSet: 4
Ge=
rrit-Owner: Lev Stipakov <lstipakov@gmail=2Ecom>
Gerrit-Reviewer: Arne Schw=
abe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <raz=
vanc@mailbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourcef=
orge=2Enet>
Gerrit-Attention: Lev Stipakov <lstipakov@gmail=2Ecom>
Gerrit-A=
ttention: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Attention: Ar=
ne Schwabe <arne-openvpn@rfc2549=2Eorg>

--Hein8vCdRP4=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Lev Stipakov, R=C4=83zvan Cojocaru=2E <=
/p>
<p>Lev Stipakov <strong>uploaded patch set #4</strong> to this change=
=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2395?usp=3D=
email">View Change</a></p><p>The following approvals got outdated and were =
removed:
Code-Review-1 by R=C4=83zvan Cojocaru</p><pre class=3D"blocks" sty=
le=3D"font-family: monospace,monospace; white-space: pre-wrap;">probe: Move=
 the probe TLV rules out of the generic TLV layer<br><br>ctrl_msg_find_tlv(=
) walked a payload for one TLV type and rejected the<br>message on a second=
 TLV of that type or on any TLV it did not understand<br>that was not marke=
d optional=2E Both rules belong to the probe messages,<br>not to the TLV fr=
aming: the specification allows several TLVs of a type<br>unless that type =
forbids it, and the probe request and probe reply are<br>the ones that forb=
id it=2E A later message whose TLVs may repeat could not<br>have used the h=
elper=2E<br><br>Move the walk into probe=2Ec as probe_tlv_find(), where the=
 rules it<br>applies are the rules of the messages it parses, and drop the =
generic<br>helper=2E ctrl_msg_tlv_next() remains the TLV layer&#39;s way of=
 walking a<br>payload, which is what a message carrying several TLVs it kno=
ws about<br>will want=2E<br><br>No behaviour change: the tests that covered=
 the rules now reach them<br>through probe_request_find(), and the ones tha=
t only needed a TLV value<br>decoded take it from ctrl_msg_tlv_next()=2E<br=
><br>Change-Id: I00032bd06b32bbc18bce092e2ebd1ec0c5c7b907<br>Signed-off-by:=
 Lev Stipakov &lt;lev@openvpn=2Enet&gt;<br>---<br>M src/openvpn/control_msg=
=2Ec<br>M src/openvpn/control_msg=2Eh<br>M src/openvpn/probe=2Ec<br>M src/o=
penvpn/probe=2Eh<br>M tests/unit_tests/openvpn/test_pkt=2Ec<br>M tests/unit=
_tests/openvpn/test_probe=2Ec<br>M tests/unit_tests/openvpn/test_probe=2Eh<=
br>7 files changed, 81 insertions(+), 123 deletions(-)<br><br></pre><pre cl=
ass=3D"blocks" style=3D"font-family: monospace,monospace; white-space: pre-=
wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/95/=
2395/4</pre><pre style=3D"font-family: monospace,monospace; white-space: pr=
e-wrap;"><span>diff --git a/src/openvpn/control_msg=2Ec b/src/openvpn/contr=
ol_msg=2Ec</span><br><span>index a77413f=2E=2Ee14355c 100644</span><br><spa=
n>--- a/src/openvpn/control_msg=2Ec</span><br><span>+++ b/src/openvpn/contr=
ol_msg=2Ec</span><br><span>@@ -91,32 +91,3 @@</span><br><span>     buf_set_=
read(value, v, hdr-&gt;value_len);</span><br><span>     return true;</span>=
<br><span> }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-bool</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-ctrl_msg_find_tlv(struct buffer *payload, uint1=
6_t wanted_type, struct buffer *value)</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-{</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   =
 bool found =3D false;</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-    while (BLEN(payload) &gt; 0)</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-    {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    =
    struct ctrl_msg_tlv_header hdr;</span><br><span style=3D"color: hsl(0, =
100%, 40%);">-        struct buffer v;</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-        if (!ctrl_msg_tlv_next(payload, &amp;hdr, &amp;v))=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        {</span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-            return false;</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-        }</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-        if (hdr=2Etype =3D=3D wanted_type=
)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        {</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-            if (found)</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-            {</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-                return false; /* the TL=
V may occur only once */</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-            }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-     =
       *value =3D v;</span><br><span style=3D"color: hsl(0, 100%, 40%);">- =
           found =3D true;</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-        }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-       =
 else if (!hdr=2Eoptional)</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-        {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-       =
     return false; /* a mandatory TLV we do not understand, wherever it sit=
s */</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        }</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-    }</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-    return found;</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-}</span><br><span>diff --git a/src/openvpn/cont=
rol_msg=2Eh b/src/openvpn/control_msg=2Eh</span><br><span>index bf3525f=2E=
=2E307d1f0 100644</span><br><span>--- a/src/openvpn/control_msg=2Eh</span><=
br><span>+++ b/src/openvpn/control_msg=2Eh</span><br><span>@@ -107,32 +107,=
4 @@</span><br><span>  */</span><br><span> bool ctrl_msg_tlv_next(struct bu=
ffer *buf, struct ctrl_msg_tlv_header *hdr, struct buffer *value);</span><b=
r><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-/**</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">- * Scan payload for the TLV of=
 type wanted_type, skipping any other TLV type</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">- * that is marked optional=2E</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">- *</span><br><span style=3D"color: hsl(0, =
100%, 40%);">- * This is for messages that carry exactly one mandatory TLV,=
 which is what the</span><br><span style=3D"color: hsl(0, 100%, 40%);">- * =
probe messages are=2E Any other TLV that is not marked optional invalidates=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">- * the message wherev=
er it appears, as does a second TLV of wanted_type, so the</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">- * whole sequence is walked even once =
the wanted TLV has been found=2E A message</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">- * carrying several mandatory TLVs walks them with ctr=
l_msg_tlv_next() instead=2E</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">- *</span><br><span style=3D"color: hsl(0, 100%, 40%);">- * The option=
al flag is consulted only for the types the caller did not ask</span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">- * for: it says whether a TLV may =
be ignored when its type is not understood,</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">- * so it carries nothing for wanted_type, which is ma=
tched on the type alone=2E</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">- *</span><br><span style=3D"color: hsl(0, 100%, 40%);">- * On success =
value covers exactly the found TLV&#39;s value bytes; as in</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">- * ctrl_msg_tlv_next(), a header clai=
ming more bytes than payload holds is</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">- * rejected rather than reported as found=2E payload is con=
sumed as it is read=2E</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
- *</span><br><span style=3D"color: hsl(0, 100%, 40%);">- * @param payload =
     buffer positioned at a TLV header</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">- * @param wanted_type  the TLV type to look for</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">- * @param value        set to a =
buffer covering the found TLV&#39;s value; it points</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">- *                     into payload and own=
s no storage</span><br><span style=3D"color: hsl(0, 100%, 40%);">- * @retur=
n true if the TLV was found, false if it is absent or present more</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">- *         than once, if a TLV=
 header or value is malformed or truncated, or if</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">- *         a TLV we do not understand is not ma=
rked optional=2E</span><br><span style=3D"color: hsl(0, 100%, 40%);">- */</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-bool ctrl_msg_find_tlv(=
struct buffer *payload, uint16_t wanted_type, struct buffer *value);</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span> #endif /* =
ifndef CONTROL_MSG_H */</span><br><span>diff --git a/src/openvpn/probe=2Ec =
b/src/openvpn/probe=2Ec</span><br><span>index d7211be=2E=2Ef63b142 100644</=
span><br><span>--- a/src/openvpn/probe=2Ec</span><br><span>+++ b/src/openvp=
n/probe=2Ec</span><br><span>@@ -93,11 +93,55 @@</span><br><span>     return=
 true;</span><br><span> }</span><br><span> </span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+/* Walk the TLVs of a received message and return t=
he value of the one of</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+ * wanted_type=2E Both probe TLVs may appear only once in a CONTROL_V2 m=
essage --</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * the spe=
cification says so for the request to rule out amplification, and for</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+ * the reply because it a=
nswers a single request -- so a second one rejects the</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+ * message, as does any TLV we do not un=
derstand that is not marked optional,</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+ * wherever it sits=2E Hence the whole sequence is walked=
 even once the wanted</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+ * TLV has been found=2E</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+ *</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * These a=
re rules of the probe messages, not of the TLV framing: the</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+ * specification allows repeats of =
a type unless that type forbids them, so a</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+ * message whose TLVs do not is parsed with ctrl_msg=
_tlv_next() directly=2E</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+ */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static bool<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+probe_tlv_find(struc=
t buffer *payload, uint16_t wanted_type, struct buffer *value)</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    bool found =3D false;</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    while (BLEN(payload) &gt; 0)</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+        struct ctrl_msg_tlv_header hdr;</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+        struct buffer v;<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+        if (!ctrl_ms=
g_tlv_next(payload, &amp;hdr, &amp;v))</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+        {</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+            return false;</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+        }</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+        if (hdr=2Etype =3D=3D wanted_type)</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+            if (found)</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+            {</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+                return false;</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+            }</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+            *value =3D v;</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+            found =3D true;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+        else if (!hdr=2Eoptional)</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+            /* The optional flag is only consul=
ted here, for a type we did not</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+             * ask for: it says whether a TLV may be ignored wh=
en its type is</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
        * not understood, so it carries nothing for wanted_type=2E */</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+            return false;=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    return found;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+</span><br><span> bool</span><br><span> probe_request_find(=
struct buffer *payload, struct probe_request *req)</span><br><span> {</span=
><br><span>     struct buffer value;</span><br><span style=3D"color: hsl(0,=
 100%, 40%);">-    return ctrl_msg_find_tlv(payload, TLV_TYPE_PROBE_REQUEST=
, &amp;value)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    re=
turn probe_tlv_find(payload, TLV_TYPE_PROBE_REQUEST, &amp;value)</span><br>=
<span>            &amp;&amp; probe_request_read(&amp;value, req);</span><br=
><span> }</span><br><span> </span><br><span>@@ -105,7 +149,7 @@</span><br><=
span> probe_reply_find(struct buffer *payload, struct probe_reply *reply)</=
span><br><span> {</span><br><span>     struct buffer value;</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-    return ctrl_msg_find_tlv(payload,=
 TLV_TYPE_PROBE_REPLY, &amp;value)</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    return probe_tlv_find(payload, TLV_TYPE_PROBE_REPLY, &am=
p;value)</span><br><span>            &amp;&amp; probe_reply_read(&amp;value=
, reply);</span><br><span> }</span><br><span> </span><br><span>diff --git a=
/src/openvpn/probe=2Eh b/src/openvpn/probe=2Eh</span><br><span>index 8069c6=
7=2E=2Ea97c37f 100644</span><br><span>--- a/src/openvpn/probe=2Eh</span><br=
><span>+++ b/src/openvpn/probe=2Eh</span><br><span>@@ -107,7 +107,7 @@</spa=
n><br><span> /**</span><br><span>  * Read a probe request TLV value from bu=
f=2E</span><br><span>  *</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">- * buf must cover exactly the TLV&#39;s value, as ctrl_msg_find_tlv() re=
turns it=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * buf m=
ust cover exactly the TLV&#39;s value, as ctrl_msg_tlv_next() returns it=2E=
</span><br><span>  * Bytes beyond the fields understood here are ignored, s=
o a longer value from</span><br><span>  * a future version still parses=2E =
Flag bits that are not known are kept in</span><br><span>  * flags rather t=
han rejected, for the same reason=2E</span><br><span>@@ -143,8 +143,8 @@</s=
pan><br><span>  * message and parse it=2E</span><br><span>  *</span><br><sp=
an>  * A TLV of another type is skipped if it is marked optional and reject=
s the</span><br><span style=3D"color: hsl(0, 100%, 40%);">- * whole message=
 if it is not, as ctrl_msg_find_tlv() defines=2E payload is</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">- * consumed as it is read=2E</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+ * whole message if it is no=
t, and a second probe request rejects it too=2E</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+ * payload is consumed as it is read=2E</span><=
br><span>  *</span><br><span>  * @param payload  the message payload, posit=
ioned at the first TLV</span><br><span>  * @param req      filled with the =
probe request on success</span><br><span>diff --git a/tests/unit_tests/open=
vpn/test_pkt=2Ec b/tests/unit_tests/openvpn/test_pkt=2Ec</span><br><span>in=
dex dc5589f=2E=2E91c4d51 100644</span><br><span>--- a/tests/unit_tests/open=
vpn/test_pkt=2Ec</span><br><span>+++ b/tests/unit_tests/openvpn/test_pkt=2E=
c</span><br><span>@@ -968,12 +968,11 @@</span><br><span>         cmocka_uni=
t_test(test_probe_request_too_short),</span><br><span>         cmocka_unit_=
test(test_probe_reply_too_short),</span><br><span>         cmocka_unit_test=
(test_probe_reply_flags_contradict),</span><br><span style=3D"color: hsl(0,=
 100%, 40%);">-        cmocka_unit_test(test_find_tlv_value_truncated),</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-        cmocka_unit_test(=
test_find_tlv_trailing_bytes),</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-        cmocka_unit_test(test_find_tlv_skips_optional_after_wanted=
),</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        cmocka_unit=
_test(test_find_tlv_rejects_unknown_mandatory),</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-        cmocka_unit_test(test_find_tlv_rejects_du=
plicate),</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        cmoc=
ka_unit_test(test_find_tlv_empty_payload),</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+        cmocka_unit_test(test_probe_find_value_trunc=
ated),</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        cmock=
a_unit_test(test_probe_find_trailing_bytes),</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+        cmocka_unit_test(test_probe_find_skips_opt=
ional_after_wanted),</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+        cmocka_unit_test(test_probe_find_rejects_duplicate),</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+        cmocka_unit_test(test_pro=
be_find_empty_payload),</span><br><span>         cmocka_unit_test(test_prob=
e_request_find),</span><br><span>         cmocka_unit_test(test_probe_reque=
st_find_skips_unknown),</span><br><span>         cmocka_unit_test(test_prob=
e_request_find_rejects_unknown_mandatory),</span><br><span>diff --git a/tes=
ts/unit_tests/openvpn/test_probe=2Ec b/tests/unit_tests/openvpn/test_probe=
=2Ec</span><br><span>index 335f8d6=2E=2Ea1b5305 100644</span><br><span>--- =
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
an> </span><br><span>     gc_free(&amp;gc);</span><br><span>@@ -339,65 +341=
,36 @@</span><br><span> /* An unknown TLV marked optional after the wanted =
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
 }</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-/=
* A TLV we do not know that is not marked optional carries something its</s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">- * sender requires us to=
 act on, so the scan rejects the message whether that</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">- * TLV comes before or after the wanted one=
=2E */</span><br><span style=3D"color: hsl(0, 100%, 40%);">-void</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-test_find_tlv_rejects_unknown_ma=
ndatory(void **state)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
{</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    struct gc_arena =
gc =3D gc_new();</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    s=
truct buffer value;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-  =
  const struct probe_request in =3D { =2Erequest_id =3D 1, =2Etimestamp =3D=
 7 };</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-    struct buffer before =3D alloc_bu=
f_gc(128, &amp;gc);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-  =
  assert_true(ctrl_msg_tlv_write_header(&amp;before, 0x7ff, false, 4));</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-    assert_true(buf_write=
_u32(&amp;before, 0xcafef00d));</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-    assert_true(probe_request_write(&amp;before, &amp;in));</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-    struct buffer after =3D alloc_buf_gc(128, &a=
mp;gc);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    assert_tru=
e(probe_request_write(&amp;after, &amp;in));</span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-    assert_true(ctrl_msg_tlv_write_header(&amp;after=
, 0x7ff, false, 4));</span><br><span style=3D"color: hsl(0, 100%, 40%);">- =
   assert_true(buf_write_u32(&amp;after, 0xcafef00d));</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-    assert_false(ctrl_msg_find_tlv(&amp;before, TLV_TYPE_PROBE_=
REQUEST, &amp;value));</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-    assert_false(ctrl_msg_find_tlv(&amp;after, TLV_TYPE_PROBE_REQUEST, &am=
p;value));</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-    gc_free(&amp;gc);</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-}</span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-</span><br><span> /* The wanted TLV may occur only o=
nce: a second one rejects the message=2E Repeats</span><br><span>  * of an =
unknown TLV marked optional are skipped like any other=2E */</span><br><spa=
n> void</span><br><span style=3D"color: hsl(0, 100%, 40%);">-test_find_tlv_=
rejects_duplicate(void **state)</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+test_probe_find_rejects_duplicate(void **state)</span><br><span=
> {</span><br><span>     struct gc_arena gc =3D gc_new();</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-    struct buffer value;</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    struct probe_request out =3D {=
 0 };</span><br><span>     const struct probe_request in =3D { =2Erequest_i=
d =3D 1 };</span><br><span> </span><br><span>     struct buffer buf =3D all=
oc_buf_gc(128, &amp;gc);</span><br><span>     assert_true(probe_request_wri=
te(&amp;buf, &amp;in));</span><br><span>     assert_true(probe_request_writ=
e(&amp;buf, &amp;in));</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-    assert_false(ctrl_msg_find_tlv(&amp;buf, TLV_TYPE_PROBE_REQUEST, &amp;=
value));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_=
false(probe_request_find(&amp;buf, &amp;out));</span><br><span> </span><br>=
<span>     buf =3D alloc_buf_gc(128, &amp;gc);</span><br><span>     for (in=
t i =3D 0; i &lt; 2; i++)</span><br><span>@@ -406,20 +379,20 @@</span><br><=
span>         assert_true(buf_write_u32(&amp;buf, 0));</span><br><span>    =
 }</span><br><span>     assert_true(probe_request_write(&amp;buf, &amp;in))=
;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    assert_true(ctrl=
_msg_find_tlv(&amp;buf, TLV_TYPE_PROBE_REQUEST, &amp;value));</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    assert_true(probe_request_fin=
d(&amp;buf, &amp;out));</span><br><span> </span><br><span>     gc_free(&amp=
;gc);</span><br><span> }</span><br><span> </span><br><span> /* An empty pay=
load holds no TLV=2E */</span><br><span> void</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-test_find_tlv_empty_payload(void **state)</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+test_probe_find_empty_payload=
(void **state)</span><br><span> {</span><br><span>     struct gc_arena gc =
=3D gc_new();</span><br><span>     struct buffer buf =3D alloc_buf_gc(16, &=
amp;gc);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    struct bu=
ffer value;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    stru=
ct probe_request out =3D { 0 };</span><br><span> </span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-    assert_false(ctrl_msg_find_tlv(&amp;buf, TL=
V_TYPE_PROBE_REQUEST, &amp;value));</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    assert_false(probe_request_find(&amp;buf, &amp;out));</=
span><br><span> </span><br><span>     gc_free(&amp;gc);</span><br><span> }<=
/span><br><span>diff --git a/tests/unit_tests/openvpn/test_probe=2Eh b/test=
s/unit_tests/openvpn/test_probe=2Eh</span><br><span>index ee61754=2E=2E6aa0=
672 100644</span><br><span>--- a/tests/unit_tests/openvpn/test_probe=2Eh</s=
pan><br><span>+++ b/tests/unit_tests/openvpn/test_probe=2Eh</span><br><span=
>@@ -39,17 +39,16 @@</span><br><span> </span><br><span> void test_probe_rep=
ly_flags_contradict(void **state);</span><br><span> </span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-void test_find_tlv_value_truncated(void **s=
tate);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+void test_pro=
be_find_value_truncated(void **state);</span><br><span> </span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-void test_find_tlv_trailing_bytes(void *=
*state);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+void test_p=
robe_find_trailing_bytes(void **state);</span><br><span> </span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-void test_find_tlv_skips_optional_after=
_wanted(void **state);</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+void test_probe_find_skips_optional_after_wanted(void **state);</span><b=
r><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-void test_fi=
nd_tlv_rejects_unknown_mandatory(void **state);</span><br><span> </span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-void test_find_tlv_rejects_dupl=
icate(void **state);</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+void test_probe_find_rejects_duplicate(void **state);</span><br><span> </s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">-void test_find_tlv_empty=
_payload(void **state);</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+void test_probe_find_empty_payload(void **state);</span><br><span> </sp=
an><br><span> void test_probe_request_find(void **state);</span><br></pre><=
p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2395=
?usp=3Demail">change 2395</a>=2E To unsubscribe, or for help writing mail f=
ilters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demai=
l">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailM=
essage"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/=
ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c=
/openvpn/+/2395?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Chang=
e"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: newpatch=
set </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div=
 style=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display=
:none"> Gerrit-Change-Id: I00032bd06b32bbc18bce092e2ebd1ec0c5c7b907 </div>
=
<div style=3D"display:none"> Gerrit-Change-Number: 2395 </div>
<div style=
=3D"display:none"> Gerrit-PatchSet: 4 </div>
<div style=3D"display:none"> G=
errit-Owner: Lev Stipakov &lt;lstipakov@gmail=2Ecom&gt; </div>
<div style=
=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=
=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan=
 Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none">=
 Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; <=
/div>
<div style=3D"display:none"> Gerrit-Attention: Lev Stipakov &lt;lstip=
akov@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: =
R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"dis=
play:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&g=
t; </div>

</body></html>
--Hein8vCdRP4=--


--===============3765627128258115170==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============3765627128258115170==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============3765627128258115170==--

