Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EF3D606A31A
	for <openvpn-devel@archiver.kernel.org>; Wed, 23 Dec 2026 11:53:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=kSTmFFLd;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=dFj7GTp8;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=GiJxsyBy;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=X6iAPqOl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=P+pMLA2/HQsu1WCN2TrerY9ay+VFdQofnvUE4ZXoLP0=; b=kSTmFFLd/Cc6wy6t5Zp8oYGtbz
	w4pDb82SWvtO56H3JClAMZKZq0f+ZG3hlIg5j3CDUkwzRF+slZ7RqcGJwsP7R2e6RF9HS8rQyAnXq
	YNt9tFbRrA/vas3BlVjGuNPYg4WcER+lrsc3pv7uacL8OB4NJFnA3+AzfLODLQpHXyN8=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xgKuH-000000004D5-40rw;
	Wed, 23 Dec 2026 11:53:21 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xgKuF-000000004Cy-1uvI
 for openvpn-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 11:53:19 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=r4QN0B60NtWsZ+ONZ3FywC7i7JUBvUHHKwruR4XR5zo=; b=dFj7GTp8R/YaPf7RiM1koTMIA6
 4us4Uce/e6sfC/afX7GSIPl/ELBmfTkik+NFJvYKrDRCtgIzlfb6Pls7s+mNUtfmTr0FRP98iguY1
 sBaKs2tlvg2jiMiWI5dpL/2AjGbX/jRxfEzhsaHCTLrg0qRYXj7WHBwihWjh1qVU0jz8=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=r4QN0B60NtWsZ+ONZ3FywC7i7JUBvUHHKwruR4XR5zo=; b=GiJxsyByF7RMK8E5/ZRNEVaaQR
 GErjWF9kG9YhXt6d3iEBZ/9+mtP/RfQF3Js3kS0WHoxy4HZCA8byHII1GYhLoPBIi3odi7Z6t3eGH
 34io2JFov87Ry/P98F4xzKjGYkvDVxS9Tz25xBSd6Mmh2hwYGCAr/381gR0UEzfUePZE=;
Received: from mail-wm1-f46.google.com ([209.85.128.46])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xgKuE-000000004jC-1isX for openvpn-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 11:53:18 +0000
Received: by mail-wm1-f46.google.com with SMTP id
 5b1f17b1804b1-4bdd16d737bso15079355e9.3
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 23 Dec 2026 03:53:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798026792; x=1798631592; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=r4QN0B60NtWsZ+ONZ3FywC7i7JUBvUHHKwruR4XR5zo=;
 b=X6iAPqOlAUhsR6lzoU2DBxTDn3BeiiFWKMRR9O7sMk2VpcRbMLQRPjuGmKBYifwgZV
 16FWJE3XEGj5DZLmLnHSZLqQHzk8C2N4VQcNiSKPLikPutpn/nuvBT8WZe4PCPkqeV7L
 9YqNEuyM2mGjDTTgWYMknl7ze+UgRYGB38htXpiMJ1tiAd3t2DIA0Hw3TthnaidKJ/Zr
 KQ3cTxycXKG3FFB9rigYnMl56BTsDxK1ArL9qdtfWdyCL3BSpgm2/zKq7ZSdgyyxbYFV
 QUxDyTFiUIu92a4UwPFIj1sJkjSLX5GKmPodW0b97uvj7glVKUzc09tFRLoOEcL6K7ZP
 gZKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798026792; x=1798631592;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=r4QN0B60NtWsZ+ONZ3FywC7i7JUBvUHHKwruR4XR5zo=;
 b=fyYcV57mOe9rGmuH1xTF2AhrI26JIbqMBfGOiu0bl4q/QZwySmvd6auhHs9V51C6MR
 ZVmDhQ8LfKVVSNwJKAMd88bikacmI5RuPav1q33b/lP4DWrghEihplUUrVpnzUxk56PP
 SSXt4joBoDniWVcOORRYfSzbd9wo3rQIW7rLvu06afkUFVIXcXknXU+NkUTKlEGcSROA
 +822hdyXnisVypkVx1GXo4UkvwjU/gfc9n+Z0GqyRpkRIBtCfzEXIoE605vSAjTRHTSe
 LX8de9C3c4G2jYl/DN+PWMuouCoun8mQ49j7vNhnMPsyBYV97yVZni80P/2Bbtqj0l+c
 hAjA==
X-Forwarded-Encrypted: i=1;
 AL+hErFiH1kAFwSn4AZkg8nudPoR2PeYBvR+t4u8CuntEfaqiVuaTNImOjK46Eut+h3YxoxzCeu666d5j4q9wTH4@lists.sourceforge.net
X-Gm-Message-State: AB4q+uEwxfU+9f0b/RsWF+hKMxV3phTCeY+GRJzYq2eFY7QIs4fDqGCy
 Ro3ixYYrXkPkXyp8uLo8PzU3bIJfk4S9HXKwP5VlWOOHXx9NM0CiWoAXG2i6zlTJomIU/wIXuh3
 liXgIwaTTVVCAdsdh1xsWSPcN6Nq5lfHivwC4KmkfDqctUdNOpYhqh9+RR8HeT3Rj+QVk
X-Gm-Gg: AZFdTZeIlLz3k66ntK8H+hjvA2Mj8MLPw4HBDHSc70PEje3y2FYDCwbIkCv16isd8eq
 o/cE3YRENqV4YFobNAZYzlq5wfoXSAWvF2LnfSrB0ds+jtssGuc8Wie2qAKJOMGuItdXZBxFURr
 iLvuaww0pCMYRky0tcEI3YYHau8Wt+GW9pnhVW35phitB4jSzsrREJ6SC35nO686mbq0PiLbLdG
 xl5tlSNbsqCPNUgvUVcJWJeiHogeS7NOJBfS1kWQzw9zJ05t3o/8A4BwG439uya0VAnhkybPYqT
 4O92jJBww326cIDz/hocWSZGh2KVPp2/rExna+JvCQ9ykZUEAfSL73ooQ89Cm3oAHLLtxQFajJc
 g5keVOlxR6DLMTRV6gXVo4q7JfdpCP5Qii+8qAd486GvuFo90ZXeEmhgwcRUW01dO98PJP4zEwl
 7Gt9FL4SsS+DE5XD78d7KJFU1OrSeU3eTJ23Z+fS3sn7i5Ky2IBCh2BQsyUcImcJSsBjqrjZuja
 DnY7vMbQQzyQaTzZXZ7tPTjripcpbrLezRiQWAS4FucCg/pa0x1fj3OhL7ncz2hhgnx4RS7Eni0
 3QDuOi3RMiIXVtpVHZDrheY8YqSxJPz3IUVTMBUBnim0zUmvuzfYWgrfNsvQdvIs3gADF9Z55tZ
 816MI2IW1nWdnp8A0iHBXExpaWX3Pxu4qcv3rGe5GBZB8hWhQDctOrQH4KTspAafWM40ZytMJal
 dCK3sPiw+a1nyg2OQH++Bgf+K8iFU96QC4R1qLNA==
X-Received: by 2002:a05:600c:350e:b0:4bd:b5ad:cc74 with SMTP id
 5b1f17b1804b1-4bdcf85c52fmr100685825e9.2.1798026791762; 
 Wed, 23 Dec 2026 03:53:11 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb7f9889fsm244121505e9.1.2026.12.23.03.53.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 03:53:11 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 23 Dec 2026 11:53:11 +0000
To: Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: merged
X-Gerrit-PatchSet: 4
X-Gerrit-Change-Id: Ia5c656b8a7dd103252474061be0244483fad8e93
X-Gerrit-Change-Number: 2456
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2456?usp=email>
X-Gerrit-Commit: fc6fbcb0f6cdd4e3f50d0a2f1d563378e0f30f22
In-Reply-To: <gerrit.1797861053000.Ia5c656b8a7dd103252474061be0244483fad8e93@gerrit.openvpn.net>
References: <gerrit.1797861053000.Ia5c656b8a7dd103252474061be0244483fad8e93@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3ODYxMDUzMDAwLklhNWM2NTZiOGE3ZGQxMDMyNTI0NzQwNjFiZTAyNDQ0ODNmYWQ4ZTkzQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <142c7c301967bbcbdb4b983a21be38667c3da5a4-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xgKuE-000000004jC-1isX
Subject: [Openvpn-devel] [S] Change in openvpn[master]: socks: Fix
 sign-conversion warning in recv_socks_reply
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
 openvpn-devel@lists.sourceforge.net, frank@lichtenheld.com
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============0446617946033181325=="
X-Spam-Status: No, score=-14.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============0446617946033181325==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="Pn/LNwoSG3g="; charset=UTF-8

--Pn/LNwoSG3g=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has submitted this change=2E ( https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2456?usp=3Demail )

Change subject: socks: Fix sign-conversion =
warning in recv_socks_reply
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E

socks: Fix sign-conversion warning in recv_socks_reply

Ma=
ke the buffer the same type as the content we
put in=2E

Change-Id: Ia5c656=
b8a7dd103252474061be0244483fad8e93
Signed-off-by: Frank Lichtenheld <frank@=
lichtenheld=2Ecom>
Acked-by: Razvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit=
 URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2456
Message-Id: <20261222=
220552=2E26146-1-gert@greenie=2Emuc=2Ede>
URL: https://lore=2Ekernel=2Eorg/=
openvpn-devel/20261222220552=2E26146-1-gert@greenie=2Emuc=2Ede
Signed-off-b=
y: Gert Doering <gert@greenie=2Emuc=2Ede>
---
M src/openvpn/socks=2Ec
1 fil=
e changed, 1 insertion(+), 10 deletions(-)




diff --git a/src/openvpn/soc=
ks=2Ec b/src/openvpn/socks=2Ec
index 51e3a1e=2E=2E36d397c 100644
--- a/src/=
openvpn/socks=2Ec
+++ b/src/openvpn/socks=2Ec
@@ -226,11 +226,6 @@
     ret=
urn true;
 }
 
-#if defined(__GNUC__) || defined(__clang__)
-#pragma GCC di=
agnostic push
-#pragma GCC diagnostic ignored "-Wsign-conversion"
-#endif
-=

 static bool
 recv_socks_reply(socket_descriptor_t sd, struct openvpn_sock=
addr *addr,
                  const struct event_timeout *server_poll_timeo=
ut, volatile int *signal_received)
@@ -238,7 +233,7 @@
     uint8_t atyp =
=3D 0;
     int alen =3D 0;
     int len =3D 0;
-    char buf[270]; /* 4 + =
alen(max 256) + 2 */
+    uint8_t buf[270]; /* 4 + alen(max 256) + 2 */
 
 =
    if (addr !=3D NULL)
     {
@@ -315,10 +310,6 @@
     return true;
 }
 
=
-#if defined(__GNUC__) || defined(__clang__)
-#pragma GCC diagnostic pop
-#=
endif
-
 static int
 port_from_servname(const char *servname)
 {

-- 
To vi=
ew, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2456?usp=3Demail
To un=
subscribe, or for help writing mail filters, visit https://gerrit=2Eopenvpn=
=2Enet/settings?usp=3Demail

Gerrit-MessageType: merged
Gerrit-Project: ope=
nvpn
Gerrit-Branch: master
Gerrit-Change-Id: Ia5c656b8a7dd103252474061be024=
4483fad8e93
Gerrit-Change-Number: 2456
Gerrit-PatchSet: 4
Gerrit-Owner: Fra=
nk Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arn=
e-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mai=
lbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2En=
et>

--Pn/LNwoSG3g=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>submitted</strong> this change=2E</p><p><a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2456?usp=3Demail">View Change</a></p><div style=3D"w=
hite-space:pre-wrap"></div><pre class=3D"blocks" style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;">socks: Fix sign-conversion warning=
 in recv_socks_reply<br><br>Make the buffer the same type as the content we=
<br>put in=2E<br><br>Change-Id: Ia5c656b8a7dd103252474061be0244483fad8e93<b=
r>Signed-off-by: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt;<br>Acked=
-by: Razvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt;<br>Gerrit URL: https://g=
errit=2Eopenvpn=2Enet/c/openvpn/+/2456<br>Message-Id: &lt;20261222220552=2E=
26146-1-gert@greenie=2Emuc=2Ede&gt;<br>URL: https://lore=2Ekernel=2Eorg/ope=
nvpn-devel/20261222220552=2E26146-1-gert@greenie=2Emuc=2Ede<br>Signed-off-b=
y: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>---<br>M src/openvpn/soc=
ks=2Ec<br>1 file changed, 1 insertion(+), 10 deletions(-)<br><br></pre>
<pr=
e style=3D"font-family: monospace,monospace; white-space: pre-wrap;"><span>=
diff --git a/src/openvpn/socks=2Ec b/src/openvpn/socks=2Ec</span><br><span>=
index 51e3a1e=2E=2E36d397c 100644</span><br><span>--- a/src/openvpn/socks=
=2Ec</span><br><span>+++ b/src/openvpn/socks=2Ec</span><br><span>@@ -226,11=
 +226,6 @@</span><br><span>     return true;</span><br><span> }</span><br><=
span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-#if defined(__G=
NUC__) || defined(__clang__)</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-#pragma GCC diagnostic push</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-#pragma GCC diagnostic ignored &quot;-Wsign-conversion&quot;</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-#endif</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-</span><br><span> static bool</span><b=
r><span> recv_socks_reply(socket_descriptor_t sd, struct openvpn_sockaddr *=
addr,</span><br><span>                  const struct event_timeout *server_=
poll_timeout, volatile int *signal_received)</span><br><span>@@ -238,7 +233=
,7 @@</span><br><span>     uint8_t atyp =3D 0;</span><br><span>     int ale=
n =3D 0;</span><br><span>     int len =3D 0;</span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-    char buf[270]; /* 4 + alen(max 256) + 2 */</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    uint8_t buf[270]; /* =
4 + alen(max 256) + 2 */</span><br><span> </span><br><span>     if (addr !=
=3D NULL)</span><br><span>     {</span><br><span>@@ -315,10 +310,6 @@</span=
><br><span>     return true;</span><br><span> }</span><br><span> </span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-#if defined(__GNUC__) || define=
d(__clang__)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#pragma G=
CC diagnostic pop</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#end=
if</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span> s=
tatic int</span><br><span> port_from_servname(const char *servname)</span><=
br><span> {</span><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eo=
penvpn=2Enet/c/openvpn/+/2456?usp=3Demail">change 2456</a>=2E To unsubscrib=
e, or for help writing mail filters, visit <a href=3D"https://gerrit=2Eopen=
vpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=
=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" it=
emtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2456?usp=3Demail"/><meta itemprop=
=3D"name" content=3D"View Change"/></div></div>

<div style=3D"display:none=
"> Gerrit-MessageType: merged </div>
<div style=3D"display:none"> Gerrit-Pr=
oject: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master </=
div>
<div style=3D"display:none"> Gerrit-Change-Id: Ia5c656b8a7dd1032524740=
61be0244483fad8e93 </div>
<div style=3D"display:none"> Gerrit-Change-Number=
: 2456 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 4 </div>
<div s=
tyle=3D"display:none"> Gerrit-Owner: Frank Lichtenheld &lt;frank@lichtenhel=
d=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwa=
be &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> G=
errit-Reviewer: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<=
div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@list=
s=2Esourceforge=2Enet&gt; </div>

</body></html>
--Pn/LNwoSG3g=--


--===============0446617946033181325==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============0446617946033181325==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============0446617946033181325==--

