Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31AD6606A6A2
	for <openvpn-devel@archiver.kernel.org>; Mon, 14 Dec 2026 11:17:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=JkDU3HiC;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=YZgMYCli;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=KdrO/o5q;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=EEJiJNqs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ot5UdypIcbuw0w3HZXPQS3v5gHNQjV52admKK8rVKzQ=; b=JkDU3HiC2bul25sZ3KxOMf9bo3
	HM7s5rp62/ZSOnv55JCBCa1jzD4ssvSxlANCs99anp7VnVU6g7o+7wXfWA6TtG0inL0IXYv05Zai5
	ntIHeW7BPj0d5fgdGj+pC6n4dYl5E7MgR7+A0lv2PIvpmK/Nr/rBQqBg4oR9rCcAGmZ0=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xd43M-000000001nz-0xOx;
	Mon, 14 Dec 2026 11:17:12 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xd43L-000000001ns-0nBj
 for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 11:17:11 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=/ApEq6hxsgQsKRdghoDOd0M310dcJ5shObFoxRtgMas=; b=YZgMYClimwHkdhTuvzf+FCEfoS
 1yi9YZSKkqORMkYEsK7ZZGUBieAYy+mTV8OCWPNUs0pn7VaZj2kPZEHP8wPWYGdIocdSomW/Fnlho
 euyKyK42wTl8w86qrovlEWDvkWuLQiu0KkLSOL03L0gRZav3+kLt+SzhntUJoXeLZQ+k=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=/ApEq6hxsgQsKRdghoDOd0M310dcJ5shObFoxRtgMas=; b=KdrO/o5qyPBxjR9d4ZAOjtywcT
 TdKXzBO9WeudWBodB4ahxsmoeVSIx+GexlvMpG3gvoDG2Tt9kjK1wVOwx3AmVbjJgYkLASO1dyNUr
 lLI2FgWT2dKMP9TNglwEeVYrYCmzyuTYd4Tqe0I/WG8V0t4J6S2JlYhsSQIOsCpaFPCs=;
Received: from mail-wm1-f46.google.com ([209.85.128.46])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xd43K-000000004U4-2IbB for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 11:17:11 +0000
Received: by mail-wm1-f46.google.com with SMTP id
 5b1f17b1804b1-4bc1bb3e785so14312305e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 14 Dec 2026 03:17:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797247024; x=1797851824; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=/ApEq6hxsgQsKRdghoDOd0M310dcJ5shObFoxRtgMas=;
 b=EEJiJNqsr4cmq6jhbw/Vfvh7PgRb/Kvrs/D+Ry7jGywJAccZltwU/DJHuFxVm+SQWL
 RdbGdu3wJWLFEFKkeMWPRuTB47Qq/bqMspYyKcMsUzb5I2cz+s+M1C6tazxXbWCcMY13
 Lor1Xmo/SihFZRGprpkYCEbzBj5b2+aFVeotnnVNiRoKMXxK7W3RI3ZXnqRXjGqiq9so
 oI16dM7sumKHyTjrbrzkkI+ry7kR4VjfF0Uo+NBOuzPTLS5KDKDjBelkf7mniwXZ2O9C
 Wzd2X59Poasq1rg88qFb/L2Qvn8VFlEY/sH1S5U6L/czU6hbpbTZWa2xdQBlEFzbAQ0Y
 L2aQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797247024; x=1797851824;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=/ApEq6hxsgQsKRdghoDOd0M310dcJ5shObFoxRtgMas=;
 b=zbZ+lPSDDT8zOUAvlzGBsScVgIzakt60Xc6Yb544dPvXhQLsxyfJRfau6AGGv6gJvn
 OTF2Yvb1m/NpsU+CAQUd6xyhzAOgaFN0Ib2OWS6721u9sNf1yFtBhrvgH9UPuQJuKn7J
 JL2WytvyX4wBm9GCM0YqnSaGZnQSnzoggTUTzqsf9mdUF71r3kI9/BIYZKDWUEjBelmH
 olbRgbiesnDBbLz9zXawwr0Slk6jMuDYVbA39vIbTgoA+mnS4YztfbRUjtuNRS2r1Yl3
 fZOvm3NaOLcxQY8A2chzxmcyBIjYGUN+omaw1WjKUcPoI/4BejNbpUECqI+G5kDQI2uF
 46FQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEoMqxM9um6L2zk+4u1d9lEt3KEs9O4/6dPfAbhMgTc+0UkOevyeX9xhlQGSbv0EvIWh1QCiSheIuZ6S5nq@lists.sourceforge.net
X-Gm-Message-State: APuU4Z+NKMNHGNaKUSh20NR1bWANNW5WM1ir/R+x8Su0JdW79EEU3Tly
 3GvcZegijREGjiJ//wQ4Xp66aCYg6INNBtOFoWwhBTpBhQ6V7vh0/24yTiU1hk/ONsWe9+pu80I
 zKrhGsPjcg3nMrj1Bf6ZvrJ+/MMSQO+k/guFklGaeG4J7pSaSXfDfM/0+SP2FG+YG5oujSGoaq+
 tNOkVjBw==
X-Gm-Gg: AZFdTZfhVmlqfSk2LO+2UhzHH0aeTUJxMTsPJ54sIU3mL2VGNqagX/JS+c3uh98b2ga
 ZMXNBcNRA86B729V6uDoIdA+Jh3Q9gne1SEaBcRP96vv8PIAoXd7F9ycg0skKDqp7MToTG33rMu
 QkND97eXEjm/yZRI6LYH7uC5EcGdOxcxinvGxL/sU65FCdlgoWwmbT+x8z+IYrtSt+2M0C3FAkC
 vEFBwL0WES9dSg76fFHaB/m96nQURq4vglxDA+KTGbS5miMhm01pvDRPv0cikCaDPIqi7j4zpRZ
 hSMVLUmEDpBP4D16BA9Pyi5RYnKb4ky22OfOI7QLxasOEvai7EAIJH4Bq04jUQjOkiFhwnMK6o4
 udCqp2CTwmLgw9wm8LFRxhzTKDEE+/PeSjLlWTF0I9rP6Ip302vanI4QlnVMldHrRqXLwu4nW7H
 kYpb5P5t6C3GTTon+Jcbr/8jZYHBDvQ15hBxtHhKACSHqPu2xiFRLts0FFr6d/k+cBLVPfPK+eh
 Idku7sSDsgozr8/psQRydV6dqaooRqL9mQLePYARngB9GU2/VXWDV6upbjA+/RhO2+zkPgw/aYF
 pu2akju5v2GgF8YxBr/q3TreKEwn1/xWqkio/Ay6J3H1qdcsjjE5ma1DE6FqMzBRBbeiiXZUd3v
 JIAxqwTIBKtqEMsVrUy+Ljyh7Q21e63wuzEkBGcPZ9hhRMpUdS/wyfa+bBlKs4oGQRsrmMLGOH2
 bJdAFGiu1I1cWKwrgXYQaEAdGltQcVQ6Yqs5x8pA==
X-Received: by 2002:a05:600c:8b35:b0:4bd:83e3:2db4 with SMTP id
 5b1f17b1804b1-4bd83e3300fmr33602135e9.18.1797247023837; 
 Mon, 14 Dec 2026 03:17:03 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e64a152882sm9992621f8f.3.2026.12.14.03.17.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 03:17:03 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 14 Dec 2026 11:17:03 +0000
To: Lev Stipakov <lstipakov@gmail.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: merged
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I94e38b62d2429d0a0a596cdab0e419af870d1e78
X-Gerrit-Change-Number: 2427
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2427?usp=email>
X-Gerrit-Commit: dedaff73820f788c54b95cbc199ce54b168087ab
In-Reply-To: <gerrit.1797243837000.I94e38b62d2429d0a0a596cdab0e419af870d1e78@gerrit.openvpn.net>
References: <gerrit.1797243837000.I94e38b62d2429d0a0a596cdab0e419af870d1e78@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3MjQzODM3MDAwLkk5NGUzOGI2MmQyNDI5ZDBhMGE1OTZjZGFiMGU0MTlhZjg3MGQxZTc4QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <b2081ef58a9cf98de52eb4870764b6a80af1185f-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xd43K-000000004U4-2IbB
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: probe: Initialize
 the TLV value buffer in probe_*_find()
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
Content-Type: multipart/mixed; boundary="===============6339000962435847152=="
X-Spam-Status: No, score=-14.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============6339000962435847152==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="jjLzMBO+v94="; charset=UTF-8

--jjLzMBO+v94=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has submitted this change=2E ( https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2427?usp=3Demail )

Change subject: probe: Initialize the TLV v=
alue buffer in probe_*_find()
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E

probe: Initialize the TLV value buffer in probe_*_find()

=
probe_tlv_find() sets the value only when it returns true, but gcc 13
for m=
ingw at -O3 does not see that and fails the Release build with
-Werror=3Dma=
ybe-uninitialized=2E

Change-Id: I94e38b62d2429d0a0a596cdab0e419af870d1e78
=
Signed-off-by: Lev Stipakov <lev@openvpn=2Enet>
Acked-by: Gert Doering <ger=
t@greenie=2Emuc=2Ede>
Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/=
+/2427
Message-Id: <20261214102514=2E29497-1-gert@greenie=2Emuc=2Ede>
URL: =
https://www=2Email-archive=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/ms=
g42666=2Ehtml
Signed-off-by: Gert Doering <gert@greenie=2Emuc=2Ede>
---
M s=
rc/openvpn/probe=2Ec
1 file changed, 2 insertions(+), 2 deletions(-)




di=
ff --git a/src/openvpn/probe=2Ec b/src/openvpn/probe=2Ec
index f7d8f12=2E=
=2E138853d 100644
--- a/src/openvpn/probe=2Ec
+++ b/src/openvpn/probe=2Ec
@=
@ -141,7 +141,7 @@
 bool
 probe_request_find(struct buffer *payload, struct=
 probe_request *req)
 {
-    struct buffer value;
+    struct buffer value =
=3D { 0 };
     return probe_tlv_find(payload, TLV_TYPE_PROBE_REQUEST, &val=
ue)
            && probe_request_read(&value, req);
 }
@@ -149,7 +149,7 @@
=
 bool
 probe_reply_find(struct buffer *payload, struct probe_reply *reply)
=
 {
-    struct buffer value;
+    struct buffer value =3D { 0 };
     retur=
n probe_tlv_find(payload, TLV_TYPE_PROBE_REPLY, &value)
            && prob=
e_reply_read(&value, reply);
 }

-- 
To view, visit https://gerrit=2Eopenvp=
n=2Enet/c/openvpn/+/2427?usp=3Demail
To unsubscribe, or for help writing ma=
il filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerr=
it-MessageType: merged
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit=
-Change-Id: I94e38b62d2429d0a0a596cdab0e419af870d1e78
Gerrit-Change-Number:=
 2427
Gerrit-PatchSet: 2
Gerrit-Owner: Lev Stipakov <lstipakov@gmail=2Ecom>=

Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer=
: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit-Reviewer: R=C4=83zvan Cojoc=
aru <razvanc@mailbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=
=2Esourceforge=2Enet>

--jjLzMBO+v94=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>submitted</strong> this change=2E</p><p><a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2427?usp=3Demail">View Change</a></p><div style=3D"w=
hite-space:pre-wrap"></div><pre class=3D"blocks" style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;">probe: Initialize the TLV value bu=
ffer in probe_*_find()<br><br>probe_tlv_find() sets the value only when it =
returns true, but gcc 13<br>for mingw at -O3 does not see that and fails th=
e Release build with<br>-Werror=3Dmaybe-uninitialized=2E<br><br>Change-Id: =
I94e38b62d2429d0a0a596cdab0e419af870d1e78<br>Signed-off-by: Lev Stipakov &l=
t;lev@openvpn=2Enet&gt;<br>Acked-by: Gert Doering &lt;gert@greenie=2Emuc=2E=
de&gt;<br>Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2427<br>Me=
ssage-Id: &lt;20261214102514=2E29497-1-gert@greenie=2Emuc=2Ede&gt;<br>URL: =
https://www=2Email-archive=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/ms=
g42666=2Ehtml<br>Signed-off-by: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt=
;<br>---<br>M src/openvpn/probe=2Ec<br>1 file changed, 2 insertions(+), 2 d=
eletions(-)<br><br></pre>
<pre style=3D"font-family: monospace,monospace; w=
hite-space: pre-wrap;"><span>diff --git a/src/openvpn/probe=2Ec b/src/openv=
pn/probe=2Ec</span><br><span>index f7d8f12=2E=2E138853d 100644</span><br><s=
pan>--- a/src/openvpn/probe=2Ec</span><br><span>+++ b/src/openvpn/probe=2Ec=
</span><br><span>@@ -141,7 +141,7 @@</span><br><span> bool</span><br><span>=
 probe_request_find(struct buffer *payload, struct probe_request *req)</spa=
n><br><span> {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    str=
uct buffer value;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  struct buffer value =3D { 0 };</span><br><span>     return probe_tlv_find=
(payload, TLV_TYPE_PROBE_REQUEST, &amp;value)</span><br><span>            &=
amp;&amp; probe_request_read(&amp;value, req);</span><br><span> }</span><br=
><span>@@ -149,7 +149,7 @@</span><br><span> bool</span><br><span> probe_rep=
ly_find(struct buffer *payload, struct probe_reply *reply)</span><br><span>=
 {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    struct buffer v=
alue;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct buf=
fer value =3D { 0 };</span><br><span>     return probe_tlv_find(payload, TL=
V_TYPE_PROBE_REPLY, &amp;value)</span><br><span>            &amp;&amp; prob=
e_reply_read(&amp;value, reply);</span><br><span> }</span><br></pre><p>To v=
iew, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2427?usp=
=3Demail">change 2427</a>=2E To unsubscribe, or for help writing mail filte=
rs, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">s=
ettings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessa=
ge"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/View=
Action"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/ope=
nvpn/+/2427?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/>=
</div></div>

<div style=3D"display:none"> Gerrit-MessageType: merged </div=
>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D=
"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"> G=
errit-Change-Id: I94e38b62d2429d0a0a596cdab0e419af870d1e78 </div>
<div styl=
e=3D"display:none"> Gerrit-Change-Number: 2427 </div>
<div style=3D"display=
:none"> Gerrit-PatchSet: 2 </div>
<div style=3D"display:none"> Gerrit-Owner=
: Lev Stipakov &lt;lstipakov@gmail=2Ecom&gt; </div>
<div style=3D"display:n=
one"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </di=
v>
<div style=3D"display:none"> Gerrit-Reviewer: Gert Doering &lt;gert@gree=
nie=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: R=
=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"disp=
lay:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=
=2Enet&gt; </div>

</body></html>
--jjLzMBO+v94=--


--===============6339000962435847152==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============6339000962435847152==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============6339000962435847152==--

