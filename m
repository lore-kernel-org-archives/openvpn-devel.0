Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4177F606A31A
	for <openvpn-devel@archiver.kernel.org>; Thu, 24 Dec 2026 18:07:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=EXDyPUOn;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=X401HaQn;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=IcpUNMdz;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=ZI9R3Rtc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9Af6yrKhQPHPx0CC1rNqQKgKiHUfkUwjKLKTHTDFquk=; b=EXDyPUOnLIICA9ZMv+LBgTQy6S
	BIB7ybaSXe4ltJoigIQ31bMBXaf0ZQbiZ6PsMiPaO4rOOj7ZxEbaKf8yQCCeHaP2805MQncyIAx2b
	dI2oxP5u+6bYYLLcDo3886PN03ojOGU9OmC18bDcnNjZk2PpUiaoNjXwID7HK6090Acg=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xgnDb-000000006PV-2GEL;
	Thu, 24 Dec 2026 18:07:11 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xgnDH-000000006Ot-3U4E
 for openvpn-devel@lists.sourceforge.net;
 Thu, 24 Dec 2026 18:06:51 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=zrMPNpd/lLtr8dtis93ybp+YL7W2AI6Am2ZFQvBfqSw=; b=X401HaQnW6etubYN4wAQbw2x9/
 d/E/WVRWuv7YierSjaVh1765YDzIsqsil7bzltLHUJsZ+CsmnyV+4Qt6W2jNJSSoRcu4WENMj41h+
 gnTBsAV4UqaIc3GRs76hItUFp55qFb8uC9UNvoo9lStfwzjXCfdzHsrnVjeM7QtxJZv8=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=zrMPNpd/lLtr8dtis93ybp+YL7W2AI6Am2ZFQvBfqSw=; b=IcpUNMdzQDztMHIwsAsdd7c4qh
 oqCiP2kubYN3oIBu7Xj4nAEHfCFVjvzkgwDs6lO7PB8baKXCoOx8PDLB4cSivqFDgeFeHAxnPakIe
 /TaXgaXVsd53hxQ+rQ2flD8tYXmuzkmLto8Ec6hIgBbtYNNb8RCCjU+t+6oz7qthHNac=;
Received: from mail-wr1-f48.google.com ([209.85.221.48])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xgnDF-000000003v2-3hoO for openvpn-devel@lists.sourceforge.net;
 Thu, 24 Dec 2026 18:06:50 +0000
Received: by mail-wr1-f48.google.com with SMTP id
 ffacd0b85a97d-4f13c94e364so1350345f8f.0
 for <openvpn-devel@lists.sourceforge.net>;
 Thu, 24 Dec 2026 10:06:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798135603; x=1798740403; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=zrMPNpd/lLtr8dtis93ybp+YL7W2AI6Am2ZFQvBfqSw=;
 b=ZI9R3RtcnE0BF5bk2bMIfuKcrh7V2xIPNIz3b86wsyiWqj0ofFqCNUAUVO8ihiCrB+
 e3KB+Ss5z5zlpjtR3batsouRTG2js19i5UYz2RZBSvSuv4KIKa7ihZ/I5f4c9GfRmuDa
 vFY8jo1G/boBVb5drVWU0HsuSZQUrHVIBp6iqk0dwkPp6KsWbA4Umjtqrv2BFr7PdQc1
 RGoChQeBo0+FNhNB+RvqSRSYokzb8VCA1lJ40+qN/oTFKkWN1LH2YMu7D18WVcotXgh1
 KTtFOskpXlS6USiErqe+jbuIVwAcMwXA/NWjVVnne8wMlK5Le6nxFbV4A2XIBn0zxhuH
 UiMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798135603; x=1798740403;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=zrMPNpd/lLtr8dtis93ybp+YL7W2AI6Am2ZFQvBfqSw=;
 b=Pq3hH8I4NSycvGcyA6QBMDvLqZFhJ/yTsU9BCz3VpYNiRzeTI3zUIgnGreJdozTCv6
 kVFebvxjFXorzjDmYZi5kMq1GaiNnPR0n5qt1dzZCwMUSFnjGu331+0ez62Wo7hpgbsl
 o2S2QK7PwKTWMxRNKwodWYCwyj64OE8STF66fAOTcVhpx/qCje8FCI6Xu404deHcpd+S
 obxKvAzxWJ611Z+TQHVCs7n2KZf1XD15vdIVlXzWBVRjoPXSjLto9iaoVdEHrDc9kLhp
 8BD6d3oZmTZzVvwDIf04mrsjTTg67ZsLf7ZPKWYztdLA2jBbQr+q8S+hZyKEMnPNPwBd
 pZng==
X-Gm-Message-State: AB4q+uFDQgF1MOwgCZUyr2SJgAp7phU7tIognTzDZIWOLplO55JnhNlO
 byDH/1LKWnxTAQ5E4kmLn7ZO6D1d1WSLub/9ipD8kgfrkTCs92CKRBKmEmCkglNzI4yiJovrLmQ
 VNML1vpMoI3SyaUCqALITdkaB1P4rKkd1ZhQ+4fD7ZNurKENQlIXs0Mksx9NSwysRQknY
X-Gm-Gg: AZFdTZftAXl1oZXyteNUONK1/9yxUjK6cFUcj4o+me3yS3QUYhgjtsKJ454dFEWIxGL
 Ynp1ATJUBGC9Cwyx3lZVr9+6ffzZwSgLeOa+xswIO1HHQFpfFNZunU8qHK0+DrBVh76qunEBufk
 6QR7Z9SWip4wh5MXqHCE754Sw7tdyHzPJXDZjk67S2sk/L0TVT+Zep9SMCGB3UlOQxMazo0n0Eh
 YIJpzPLPQ1NpMeAYFgqZL/WiEswg3MeOOCt6/bqgXcUqGF8uwy5Jksrmx/Acb1KNFRJjExHA74d
 bHXRRFgVTL9iNvyduhTdzi0Jo5KXJU4hjTguZQ0He8RJlvZDFX0RJsSUfGv8hMo78kAmNS9Pg1a
 oMEE8UgjZxb1Hhqgc4qxn1By/aCmSUWT+eSIzT1TqoF4ZNddOcI1O8+7e0GtIJzb86CD2qeBkvr
 uhYcvHvbto/hys1IE5vVl2ZK8qoruqvGTBK8OaBvbAiscQrXT34f7hdjAxmBwdBB8gMb4OJ/NQ0
 DSn2e4AScg5RZPx26FjrFwi1vUi9k30Hjfr9tzFaRNC4E7royx+TevhrZXFdahKLPaSUgT9Zm0C
 C/ppcRy5J3AtQfSTYQot4bnv687qRlaK+ucEjGqLluHGWylFXkfGNAK6YopV5N3qeGpwd6yGS11
 P6sY0IzJk4jgySaK0ZmCQVXbMGyIUcifZB89ydI4BTaXsAK7uN+8z+dFOveKVN7rRD7AmGXibFU
 hjQaAgnwGQBzDDMxAGzqNaq+f7hgc/jcGIbZE+rw==
X-Received: by 2002:a5d:584a:0:b0:4f1:5033:5a60 with SMTP id
 ffacd0b85a97d-4f150335d46mr4164148f8f.22.1798135603048; 
 Thu, 24 Dec 2026 10:06:43 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eff8a077ccsm22980377f8f.26.2026.12.24.10.06.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 10:06:42 -0800 (PST)
X-Google-Original-From: "Marek Zarychta (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Thu, 24 Dec 2026 18:06:41 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I28d8c43c6c343df6778236e7285826f033f103c2
X-Gerrit-Change-Number: 2474
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2474?usp=email>
X-Gerrit-Commit: 894808282cc802c0ee81b23b0e05be7d5f662ec8
In-Reply-To: <gerrit.1798135342000.I28d8c43c6c343df6778236e7285826f033f103c2@gerrit.openvpn.net>
References: <gerrit.1798135342000.I28d8c43c6c343df6778236e7285826f033f103c2@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4MTM1MzQyMDAwLkkyOGQ4YzQzYzZjMzQzZGY2Nzc4MjM2ZTcyODU4MjZmMDMzZjEwM2MyQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <9b17ba8c28b3512e492c512e809044d491114716-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xgnDF-000000003v2-3hoO
Subject: [Openvpn-devel] [S] Change in openvpn[master]: Add --ifconfig-table
 option
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Marek Zarychta \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: arne-openvpn@rfc2549.org, openvpn-devel@lists.sourceforge.net,
 gert@greenie.muc.de
Cc: "Marek Zarychta \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============5145327293751969580=="
X-Spam-Status: No, score=-9.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============5145327293751969580==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="0QT1RaFWYMg="; charset=UTF-8

--0QT1RaFWYMg=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Gert Doering=2E

Hello =
Arne Schwabe, Gert Doering, 

I'd like you to reexamine a change=2E Please =
visit

    https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2474?usp=3Demail

to =
look at the new patch set (#2)=2E


Change subject: Add --ifconfig-table op=
tion
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

Add --i=
fconfig-table option

Add a FreeBSD-specific --ifconfig-table option to spe=
cify the
FIB (routing table) to which the tunnel interface is assigned=2E

=
On FreeBSD, the table ID corresponds to the FIB number=2E To install
routes=
 seamlessly in a non-default FIB, the tunnel interface must
belong to the s=
ame FIB=2E

Change-Id: I28d8c43c6c343df6778236e7285826f033f103c2
---
M doc/=
man-sections/vpn-network-options=2Erst
M src/openvpn/options=2Ec
M src/open=
vpn/tun=2Ec
M src/openvpn/tun=2Eh
4 files changed, 44 insertions(+), 0 dele=
tions(-)


  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/chang=
es/74/2474/2

diff --git a/doc/man-sections/vpn-network-options=2Erst b/doc=
/man-sections/vpn-network-options=2Erst
index f282982=2E=2Ef78b9c8 100644
-=
-- a/doc/man-sections/vpn-network-options=2Erst
+++ b/doc/man-sections/vpn-=
network-options=2Erst
@@ -304,6 +304,14 @@
   which occasionally annoy more=
 experienced users by triggering "false
   positive" warnings=2E
 
+--ifcon=
fig-table id
+  Specify the FIB number to assign to the tunnel interface=2E=

+  On FreeBSD, the table id corresponds to the FIB number=2E
+  By default=
, the tunnel interface is assigned to the default
+  FIB (0), regardless of=
 the FIB OpenVPN runs in=2E
+
+  (Supported on FreeBSD only, on other platf=
orms this is a no-op)=2E
+
 --lladdr address
   Specify the link layer addr=
ess, more commonly known as the MAC address=2E
   Only applied to TAP devic=
es=2E
diff --git a/src/openvpn/options=2Ec b/src/openvpn/options=2Ec
index =
68d8062=2E=2E0e9a631 100644
--- a/src/openvpn/options=2Ec
+++ b/src/openvpn=
/options=2Ec
@@ -230,6 +230,10 @@
     "--route-table table_id : Specify a =
custom routing table for use with --route(-ipv6)=2E\n"
     "              =
             If not specified, the id of the default routing table will be =
used=2E\n"
 #endif
+#ifdef TARGET_FREEBSD
+    "--ifconfig-table table_id :=
 Configure the TUN/TAP interface in the specified FIB=2E\n"
+    "         =
                  If not specified, the default default FIB (0) will be use=
d=2E\n"
+#endif
     "--route network [netmask] [gateway] [metric] :\n"
   =
  "                  Add route to routing table after connection\n"
     " =
                 is established=2E  Multiple routes can be specified=2E\n"
=
@@ -5005,6 +5009,16 @@
         goto err;
 #endif
     }
+    else if (stre=
q(p[0], "ifconfig-table") && p[1] && !p[2])
+    {
+        VERIFY_PERMISSI=
ON(OPT_P_UP);
+#ifdef TARGET_FREEBSD
+        options->tuntap_options=2Eifc=
onfig_table_id =3D positive_atoi(p[1], msglevel);
+#else
+        msg(msgle=
vel, "--ifconfig-table not supported on this OS");
+        goto err;
+#end=
if
+    }
     else if (streq(p[0], "shaper") && p[1] && !p[2])
     {
    =
     VERIFY_PERMISSION(OPT_P_SHAPER);
diff --git a/src/openvpn/tun=2Ec b/sr=
c/openvpn/tun=2Ec
index d193a2a=2E=2E3deaf19 100644
--- a/src/openvpn/tun=
=2Ec
+++ b/src/openvpn/tun=2Ec
@@ -1133,6 +1133,14 @@
     || defined(TARGE=
T_FREEBSD) || defined(TARGET_DRAGONFLY)
     argv_printf(&argv, "%s %s inet=
6 %s/%d mtu %d up", IFCONFIG_PATH, ifname, ifconfig_ipv6_local,
           =
      tt->netbits_ipv6, tun_mtu);
+
+#if defined(TARGET_FREEBSD)
+    if (t=
t->options=2Eifconfig_table_id !=3D NET_ROUTE_TABLE_DEFAULT)
+    {
+      =
  argv_printf_cat(&argv, "fib %d", tt->options=2Eifconfig_table_id);
+    }=

+#endif
+
     argv_msg(M_INFO, &argv);
 
     openvpn_execve_check(&argv,=
 es, S_FATAL, "generic BSD ifconfig inet6 failed");
@@ -1492,6 +1500,13 @@
=
                     tun_mtu);
     }
 
+#if defined(TARGET_FREEBSD)
+    i=
f (tt->options=2Eifconfig_table_id !=3D NET_ROUTE_TABLE_DEFAULT)
+    {
+  =
      argv_printf_cat(&argv, "fib %d", tt->options=2Eifconfig_table_id);
+ =
   }
+#endif
+
     argv_msg(M_INFO, &argv);
     openvpn_execve_check(&arg=
v, es, S_FATAL, "FreeBSD/DragonFly ifconfig failed");
 
diff --git a/src/op=
envpn/tun=2Eh b/src/openvpn/tun=2Eh
index d8680c6=2E=2Eee7318e 100644
--- a=
/src/openvpn/tun=2Eh
+++ b/src/openvpn/tun=2Eh
@@ -152,6 +152,13 @@
     in=
t txqueuelen;
 };
 
+#elif defined(TARGET_FREEBSD)
+
+struct tuntap_options=

+{
+    int ifconfig_table_id;
+};
+
 #else  /* if defined(_WIN32) || defi=
ned(TARGET_ANDROID) */
 
 struct tuntap_options

-- 
To view, visit https:/=
/gerrit=2Eopenvpn=2Enet/c/openvpn/+/2474?usp=3Demail
To unsubscribe, or for=
 help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?u=
sp=3Demail

Gerrit-MessageType: newpatchset
Gerrit-Project: openvpn
Gerrit-=
Branch: master
Gerrit-Change-Id: I28d8c43c6c343df6778236e7285826f033f103c2
=
Gerrit-Change-Number: 2474
Gerrit-PatchSet: 2
Gerrit-Owner: Marek Zarychta
=
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer:=
 Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit-CC: openvpn-devel <openvpn-d=
evel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvp=
n@rfc2549=2Eorg>
Gerrit-Attention: Gert Doering <gert@greenie=2Emuc=2Ede>

--0QT1RaFWYMg=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Gert Doering=2E </p>
<p>Marek Zarychta =
<strong>uploaded patch set #2</strong> to this change=2E</p><p><a href=3D"h=
ttps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2474?usp=3Demail">View Change</a>=
</p><pre class=3D"blocks" style=3D"font-family: monospace,monospace; white-=
space: pre-wrap;">Add --ifconfig-table option<br><br>Add a FreeBSD-specific=
 --ifconfig-table option to specify the<br>FIB (routing table) to which the=
 tunnel interface is assigned=2E<br><br>On FreeBSD, the table ID correspond=
s to the FIB number=2E To install<br>routes seamlessly in a non-default FIB=
, the tunnel interface must<br>belong to the same FIB=2E<br><br>Change-Id: =
I28d8c43c6c343df6778236e7285826f033f103c2<br>---<br>M doc/man-sections/vpn-=
network-options=2Erst<br>M src/openvpn/options=2Ec<br>M src/openvpn/tun=2Ec=
<br>M src/openvpn/tun=2Eh<br>4 files changed, 44 insertions(+), 0 deletions=
(-)<br><br></pre><pre class=3D"blocks" style=3D"font-family: monospace,mono=
space; white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/=
openvpn refs/changes/74/2474/2</pre><pre style=3D"font-family: monospace,mo=
nospace; white-space: pre-wrap;"><span>diff --git a/doc/man-sections/vpn-ne=
twork-options=2Erst b/doc/man-sections/vpn-network-options=2Erst</span><br>=
<span>index f282982=2E=2Ef78b9c8 100644</span><br><span>--- a/doc/man-secti=
ons/vpn-network-options=2Erst</span><br><span>+++ b/doc/man-sections/vpn-ne=
twork-options=2Erst</span><br><span>@@ -304,6 +304,14 @@</span><br><span>  =
 which occasionally annoy more experienced users by triggering &quot;false<=
/span><br><span>   positive&quot; warnings=2E</span><br><span> </span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+--ifconfig-table id</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+  Specify the FIB number to ass=
ign to the tunnel interface=2E</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+  On FreeBSD, the table id corresponds to the FIB number=2E</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+  By default, the tunnel=
 interface is assigned to the default</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+  FIB (0), regardless of the FIB OpenVPN runs in=2E</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+  (Supported on FreeBSD only, on other platf=
orms this is a no-op)=2E</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+</span><br><span> --lladdr address</span><br><span>   Specify the link=
 layer address, more commonly known as the MAC address=2E</span><br><span> =
  Only applied to TAP devices=2E</span><br><span>diff --git a/src/openvpn/o=
ptions=2Ec b/src/openvpn/options=2Ec</span><br><span>index 68d8062=2E=2E0e9=
a631 100644</span><br><span>--- a/src/openvpn/options=2Ec</span><br><span>+=
++ b/src/openvpn/options=2Ec</span><br><span>@@ -230,6 +230,10 @@</span><br=
><span>     &quot;--route-table table_id : Specify a custom routing table f=
or use with --route(-ipv6)=2E\n&quot;</span><br><span>     &quot;          =
                 If not specified, the id of the default routing table will=
 be used=2E\n&quot;</span><br><span> #endif</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+#ifdef TARGET_FREEBSD</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    &quot;--ifconfig-table table_id : Configure t=
he TUN/TAP interface in the specified FIB=2E\n&quot;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    &quot;                           If n=
ot specified, the default default FIB (0) will be used=2E\n&quot;</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><span>     &=
quot;--route network [netmask] [gateway] [metric] :\n&quot;</span><br><span=
>     &quot;                  Add route to routing table after connection\n=
&quot;</span><br><span>     &quot;                  is established=2E  Mult=
iple routes can be specified=2E\n&quot;</span><br><span>@@ -5005,6 +5009,16=
 @@</span><br><span>         goto err;</span><br><span> #endif</span><br><s=
pan>     }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    else =
if (streq(p[0], &quot;ifconfig-table&quot;) &amp;&amp; p[1] &amp;&amp; !p[2=
])</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+        VERIFY_PERMISSION(OPT_P=
_UP);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#ifdef TARGET_=
FREEBSD</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        opti=
ons-&gt;tuntap_options=2Eifconfig_table_id =3D positive_atoi(p[1], msglevel=
);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#else</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+        msg(msglevel, &quot;--i=
fconfig-table not supported on this OS&quot;);</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+        goto err;</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+#endif</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    }</span><br><span>     else if (streq(p[0], &quot;shaper&qu=
ot;) &amp;&amp; p[1] &amp;&amp; !p[2])</span><br><span>     {</span><br><sp=
an>         VERIFY_PERMISSION(OPT_P_SHAPER);</span><br><span>diff --git a/s=
rc/openvpn/tun=2Ec b/src/openvpn/tun=2Ec</span><br><span>index d193a2a=2E=
=2E3deaf19 100644</span><br><span>--- a/src/openvpn/tun=2Ec</span><br><span=
>+++ b/src/openvpn/tun=2Ec</span><br><span>@@ -1133,6 +1133,14 @@</span><br=
><span>     || defined(TARGET_FREEBSD) || defined(TARGET_DRAGONFLY)</span><=
br><span>     argv_printf(&amp;argv, &quot;%s %s inet6 %s/%d mtu %d up&quot=
;, IFCONFIG_PATH, ifname, ifconfig_ipv6_local,</span><br><span>            =
     tt-&gt;netbits_ipv6, tun_mtu);</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#if=
 defined(TARGET_FREEBSD)</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    if (tt-&gt;options=2Eifconfig_table_id !=3D NET_ROUTE_TABLE_DEFAUL=
T)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+        argv_printf_cat(&amp;ar=
gv, &quot;fib %d&quot;, tt-&gt;options=2Eifconfig_table_id);</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+#endif</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+</span><br><span>     argv_msg(M_INFO, &amp;argv);</span><br>=
<span> </span><br><span>     openvpn_execve_check(&amp;argv, es, S_FATAL, &=
quot;generic BSD ifconfig inet6 failed&quot;);</span><br><span>@@ -1492,6 +=
1500,13 @@</span><br><span>                     tun_mtu);</span><br><span> =
    }</span><br><span> </span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+#if defined(TARGET_FREEBSD)</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    if (tt-&gt;options=2Eifconfig_table_id !=3D NET_ROUTE_TABLE=
_DEFAULT)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+        argv_printf_cat(=
&amp;argv, &quot;fib %d&quot;, tt-&gt;options=2Eifconfig_table_id);</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+</span><br><span>     argv_msg(M_INFO, &amp;argv);</sp=
an><br><span>     openvpn_execve_check(&amp;argv, es, S_FATAL, &quot;FreeBS=
D/DragonFly ifconfig failed&quot;);</span><br><span> </span><br><span>diff =
--git a/src/openvpn/tun=2Eh b/src/openvpn/tun=2Eh</span><br><span>index d86=
80c6=2E=2Eee7318e 100644</span><br><span>--- a/src/openvpn/tun=2Eh</span><b=
r><span>+++ b/src/openvpn/tun=2Eh</span><br><span>@@ -152,6 +152,13 @@</spa=
n><br><span>     int txqueuelen;</span><br><span> };</span><br><span> </spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+#elif defined(TARGET_FRE=
EBSD)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+struct tuntap_options</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    int ifconfig_table_id;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+};</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+</span><br><span> #else  /* if defined(_WIN32) || defined(=
TARGET_ANDROID) */</span><br><span> </span><br><span> struct tuntap_options=
</span><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Ene=
t/c/openvpn/+/2474?usp=3Demail">change 2474</a>=2E To unsubscribe, or for h=
elp writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/s=
ettings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://s=
chema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"ht=
tp://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2474?usp=3Demail"/><meta itemprop=3D"name" con=
tent=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-Mes=
sageType: newpatchset </div>
<div style=3D"display:none"> Gerrit-Project: o=
penvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<di=
v style=3D"display:none"> Gerrit-Change-Id: I28d8c43c6c343df6778236e7285826=
f033f103c2 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2474 <=
/div>
<div style=3D"display:none"> Gerrit-PatchSet: 2 </div>
<div style=3D"=
display:none"> Gerrit-Owner: Marek Zarychta </div>
<div style=3D"display:no=
ne"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div=
>
<div style=3D"display:none"> Gerrit-Reviewer: Gert Doering &lt;gert@green=
ie=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-de=
vel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"di=
splay:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&=
gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Gert Doering &lt;=
gert@greenie=2Emuc=2Ede&gt; </div>

</body></html>
--0QT1RaFWYMg=--


--===============5145327293751969580==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============5145327293751969580==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============5145327293751969580==--

