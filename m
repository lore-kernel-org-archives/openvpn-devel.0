Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7930E606A31A
	for <openvpn-devel@archiver.kernel.org>; Fri, 25 Dec 2026 19:13:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=mKsSoMT0;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=gmtglFaN;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=HsXN/Any;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=YicT7xcT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Q7y+iHlaS+M8V3Az9XQ4gY/e8tbg8MkuQIAV50GWqpE=; b=mKsSoMT0Wix8CFHzgUtdsd1GaA
	AuU0MjclozK1HS7ggFGps7On5ZqObDQGYAqWRzZUWOneyLm7it8sc6UwJm5P4yver4hpElgpdf5ut
	VZbQevsDfJqwtjPxJ60k2n+8UUgQX3lUiZHZ2hkxBL1ANCMj3hfB5yHQ8CB7kQGqy4G4=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xhAjf-000000004Hx-1qAz;
	Fri, 25 Dec 2026 19:13:51 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xhAjR-000000004Hj-43PM
 for openvpn-devel@lists.sourceforge.net;
 Fri, 25 Dec 2026 19:13:37 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=COIuiF1u9ZSaBRE+ByahQ55rVlZmPRkBUvg+tASCKIc=; b=gmtglFaNtiRatsFtZDAMmq4ovn
 uiCOMVXdsPPR90eekaa73fFqZRHlhZvfFGAftk2I5RzUS6kZHd7Ol1LHmoly9F0Z1PBwFKnjy8u3W
 7HOpO5RXlACyB5zv9nqmfJGaB3CVlPCGb3cWbxwTd0pbq5XJBWDJOqhcisqZuM8pjnHo=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=COIuiF1u9ZSaBRE+ByahQ55rVlZmPRkBUvg+tASCKIc=; b=HsXN/AnyHwdr0RGE1c09CDIjUM
 iqhmmfAlE3pI4XM99ayGA8/VhVoatka8fjuJwwhV5XfLPCZstc31dBL2PX2MJrj0ZCaQ6TiCZWW9W
 at0mkzeEJTi6KmfoEhY9u7q2oZhL4gT5yIOpds/8hIglpBXT1gYJPCZqaw9dyCbYywGo=;
Received: from mail-wm1-f49.google.com ([209.85.128.49])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xhAjQ-000000008LR-3DYw for openvpn-devel@lists.sourceforge.net;
 Fri, 25 Dec 2026 19:13:37 +0000
Received: by mail-wm1-f49.google.com with SMTP id
 5b1f17b1804b1-4bd8c5f3c53so26016425e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 25 Dec 2026 11:13:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798226010; x=1798830810; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=COIuiF1u9ZSaBRE+ByahQ55rVlZmPRkBUvg+tASCKIc=;
 b=YicT7xcToRGoPIPbBvbs16kh82fUowKjbE2o7qDQkb3ppGqzUZu5ffY9fXljf8BgPu
 NxqsXaBbglCPDx32HsMb8saTAQMe11h3ivmgmpI3D1SZwwbWZBdOV+jJb5yEcctcYwKx
 n6xaFnRldAgb5huv5TJeH/07HI0nUQvDnwqDVQLcR15MOQND0sLJhpVISCBoPc3IUGXC
 WTpu9YT6ptuI5n4S/5/sUhzTEI0KOyQpnVgzLVcl1x8iXBI12AysTWSW1Oq+hBAW76Yz
 +3bIEv+J1A+YCsOonu1w+P2kIm3HajtjatgFla8REVafhyWfb1mjnp6KMQTcry5YSmmN
 5fFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798226010; x=1798830810;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=COIuiF1u9ZSaBRE+ByahQ55rVlZmPRkBUvg+tASCKIc=;
 b=wpoU6y6BcILcvECiq+QtXm21ZVx6O/z7Z8gsOGp4sYuQi8kuNW+CUrbfYkhDBfTkTI
 2XnM2ASFBEmaFG8q1X7Xi4NylrTM1W4PqbhMcTzODDnwbHhL6C/3DQV2OufGu4IY8ypR
 2LLeHOV0xxPNw3sRWvKgynIHnwNimPbhQlsNBjqkTSZEiHGXucYgOlaXOSozEHdQ0ndz
 genvo8qmceuYjBbZLRpHcPLG50kc3K+Y5gwDayNwPzLb3dl017//js0iOTcn4pddDiv3
 2tqU1oudseVal+gWyAagZt7xFyTdvvP9CHlF8v0P762pqox+SxyzwTN8Nnt4VQZlEQqr
 6M0A==
X-Gm-Message-State: AB4q+uFF8zoR6Hh+dExcycl4SbNJ2Ij7hUexg7OIA5X5+jEtBgIbPIzV
 kopWNx+LJlMaHSKoE+BlbYOxOdPKNVnZdKdL6/d20lmG5dcEubm9O+PMN0CeDh7PUy1i7u3C791
 WOIgSW5PKCmJZVW8iBLKsZg9eOs/uLcSajda/vvRocwci6fwjvFfYod8I0peNG+/olnb8
X-Gm-Gg: AZFdTZeeJFfhicYsRp3BYQFuJDV7HdqOrL7Z+45iO1UyFDuu30OavoQcwrU7uqJIeOI
 YL7pjlctkJw3rlHPjSZ/ggVp3VJRbBqeJFp5lFut7KqVRObJTjiV1o3L8+Aek05z1lwNwEDe7y4
 /6pLgmQgsaVm9f5r8BPa2YPLfekeHU2JvEFBdhfZukMmUaMYWMJE+j5uaJhSskFCkOM802lpXlQ
 rqqfICehK3QyadqTJZUk+kq8OVefrDUWh3zgvEtr3HQvfdKRpe3w/gl1IA2qnpPL3ga553tx4Ri
 MZFwEQNhW0QHjWQeSbGm+rSpkE/EEySuxK3Btjx0xURRUbgW4F7/+y8m4Ivu3x2aSG6UNz++vy8
 A7sT1/2kFBMSb2d+UHCPrw5HGqNb03FpqdKqDl9ZnTBTtah+khk14jb1lkzkS6/GErpb0WDmzdH
 qlD++R9qwf11g6M2OM1f4CoEW2n0kL607LKdiaMzWTVQs3GYL9IxBdubZ58j7A+x/HpecWJLQxN
 znnmG9FQ86Pgmc+N2ZSYKMctUZ0v806Lmyl5tpE3bY1oPzT/tQEkhtynxY0u7madTR3MWKhRLX5
 QzCbOWBD99sLE5VTK+FgN8vY10Cy+c8MTwd+BJQf8wKBxuC3LH5wk7/wY7hUCN4WGJd7jXjySLE
 KU2I+L04UmYKPztxHIsGPLpeZpyFrIdBhJHpCHODsRKKBPNULM7YjoRZQPMzNVnJnQ/4A2HlY9Q
 XCWtyA5/CxCBePB2XeochfUJhflS7SuDi6YMeKmA==
X-Received: by 2002:a05:600c:4688:b0:4bd:b787:3d6c with SMTP id
 5b1f17b1804b1-4bdcf8c0d86mr214430465e9.12.1798226009630; 
 Fri, 25 Dec 2026 11:13:29 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdc96c7b69sm138257675e9.3.2026.12.25.11.13.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Dec 2026 11:13:29 -0800 (PST)
X-Google-Original-From: "Marek Zarychta (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 25 Dec 2026 19:13:28 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: I28d8c43c6c343df6778236e7285826f033f103c2
X-Gerrit-Change-Number: 2474
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2474?usp=email>
X-Gerrit-Commit: d9210f686b5349e0ad8d3048729006ac0d6c8033
In-Reply-To: <gerrit.1798135342000.I28d8c43c6c343df6778236e7285826f033f103c2@gerrit.openvpn.net>
References: <gerrit.1798135342000.I28d8c43c6c343df6778236e7285826f033f103c2@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4MTM1MzQyMDAwLkkyOGQ4YzQzYzZjMzQzZGY2Nzc4MjM2ZTcyODU4MjZmMDMzZjEwM2MyQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <1e12d0db79bfb250de24aee685f45de6c62d7a72-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xhAjQ-000000008LR-3DYw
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
Reply-To: zarychtam@plan-b.pwste.edu.pl, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, gert@greenie.muc.de
Cc: "Marek Zarychta \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============8339758003934672884=="
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============8339758003934672884==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="6KhKLOZ8uDE="; charset=UTF-8

--6KhKLOZ8uDE=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Gert Doering, Marek Zar=
ychta=2E

Hello Arne Schwabe, Gert Doering, 

I'd like you to reexamine a c=
hange=2E Please visit

    https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2474?=
usp=3Demail

to look at the new patch set (#3)=2E

The following approvals =
got outdated and were removed:
Code-Review-1 by Gert Doering


Change subje=
ct: Add --ifconfig-table option
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E

Add --ifconfig-table option

Add a FreeBSD-specific --i=
fconfig-table option to specify the
FIB (routing table) to which the tunnel=
 interface is assigned=2E

On FreeBSD, the table ID corresponds to the FIB =
number=2E To install
routes seamlessly in a non-default FIB, the tunnel int=
erface must
belong to the same FIB=2E

Change-Id: I28d8c43c6c343df6778236e7=
285826f033f103c2
---
M doc/man-sections/vpn-network-options=2Erst
M src/ope=
nvpn/options=2Ec
M src/openvpn/tun=2Ec
M src/openvpn/tun=2Eh
4 files change=
d, 47 insertions(+), 0 deletions(-)


  git pull ssh://gerrit=2Eopenvpn=2En=
et:29418/openvpn refs/changes/74/2474/3

diff --git a/doc/man-sections/vpn-=
network-options=2Erst b/doc/man-sections/vpn-network-options=2Erst
index f2=
82982=2E=2Ef78b9c8 100644
--- a/doc/man-sections/vpn-network-options=2Erst
=
+++ b/doc/man-sections/vpn-network-options=2Erst
@@ -304,6 +304,14 @@
   wh=
ich occasionally annoy more experienced users by triggering "false
   posit=
ive" warnings=2E
 
+--ifconfig-table id
+  Specify the FIB number to assign=
 to the tunnel interface=2E
+  On FreeBSD, the table id corresponds to the =
FIB number=2E
+  By default, the tunnel interface is assigned to the defaul=
t
+  FIB (0), regardless of the FIB OpenVPN runs in=2E
+
+  (Supported on F=
reeBSD only, on other platforms this is a no-op)=2E
+
 --lladdr address
   =
Specify the link layer address, more commonly known as the MAC address=2E
 =
  Only applied to TAP devices=2E
diff --git a/src/openvpn/options=2Ec b/src=
/openvpn/options=2Ec
index 68d8062=2E=2Eb76d411 100644
--- a/src/openvpn/op=
tions=2Ec
+++ b/src/openvpn/options=2Ec
@@ -230,6 +230,10 @@
     "--route-=
table table_id : Specify a custom routing table for use with --route(-ipv6)=
=2E\n"
     "                           If not specified, the id of the def=
ault routing table will be used=2E\n"
 #endif
+#ifdef TARGET_FREEBSD
+    "=
--ifconfig-table table_id : Configure the TUN/TAP interface in the specifie=
d FIB=2E\n"
+    "                           If not specified, the default =
default FIB (0) will be used=2E\n"
+#endif
     "--route network [netmask] =
[gateway] [metric] :\n"
     "                  Add route to routing table =
after connection\n"
     "                  is established=2E  Multiple rou=
tes can be specified=2E\n"
@@ -845,6 +849,9 @@
 #ifdef ENABLE_FEATURE_TUN_P=
ERSIST
     o->persist_mode =3D 1;
 #endif
+#ifdef TARGET_FREEBSD
+    o->t=
untap_options=2Eifconfig_table_id =3D NET_ROUTE_TABLE_DEFAULT;
+#endif
 #if=
def _WIN32
 #if 0
     o->tuntap_options=2Eip_win32_type =3D IPW32_SET_ADAP=
TIVE;
@@ -5005,6 +5012,16 @@
         goto err;
 #endif
     }
+    else if=
 (streq(p[0], "ifconfig-table") && p[1] && !p[2])
+    {
+        VERIFY_PE=
RMISSION(OPT_P_UP);
+#ifdef TARGET_FREEBSD
+        options->tuntap_options=
=2Eifconfig_table_id =3D positive_atoi(p[1], msglevel);
+#else
+        msg=
(msglevel, "--ifconfig-table not supported on this OS");
+        goto err;=

+#endif
+    }
     else if (streq(p[0], "shaper") && p[1] && !p[2])
     =
{
         VERIFY_PERMISSION(OPT_P_SHAPER);
diff --git a/src/openvpn/tun=2E=
c b/src/openvpn/tun=2Ec
index d193a2a=2E=2E3deaf19 100644
--- a/src/openvpn=
/tun=2Ec
+++ b/src/openvpn/tun=2Ec
@@ -1133,6 +1133,14 @@
     || defined(T=
ARGET_FREEBSD) || defined(TARGET_DRAGONFLY)
     argv_printf(&argv, "%s %s =
inet6 %s/%d mtu %d up", IFCONFIG_PATH, ifname, ifconfig_ipv6_local,
       =
          tt->netbits_ipv6, tun_mtu);
+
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
 
     openvpn_execve_check(&a=
rgv, es, S_FATAL, "generic BSD ifconfig inet6 failed");
@@ -1492,6 +1500,13=
 @@
                     tun_mtu);
     }
 
+#if defined(TARGET_FREEBSD)
+ =
   if (tt->options=2Eifconfig_table_id !=3D NET_ROUTE_TABLE_DEFAULT)
+    {=

+        argv_printf_cat(&argv, "fib %d", tt->options=2Eifconfig_table_id)=
;
+    }
+#endif
+
     argv_msg(M_INFO, &argv);
     openvpn_execve_check(=
&argv, es, S_FATAL, "FreeBSD/DragonFly ifconfig failed");
 
diff --git a/sr=
c/openvpn/tun=2Eh b/src/openvpn/tun=2Eh
index d8680c6=2E=2Eee7318e 100644
-=
-- a/src/openvpn/tun=2Eh
+++ b/src/openvpn/tun=2Eh
@@ -152,6 +152,13 @@
   =
  int txqueuelen;
 };
 
+#elif defined(TARGET_FREEBSD)
+
+struct tuntap_opt=
ions
+{
+    int ifconfig_table_id;
+};
+
 #else  /* if defined(_WIN32) || =
defined(TARGET_ANDROID) */
 
 struct tuntap_options

-- 
To view, visit htt=
ps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2474?usp=3Demail
To unsubscribe, or=
 for help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/settin=
gs?usp=3Demail

Gerrit-MessageType: newpatchset
Gerrit-Project: openvpn
Ger=
rit-Branch: master
Gerrit-Change-Id: I28d8c43c6c343df6778236e7285826f033f10=
3c2
Gerrit-Change-Number: 2474
Gerrit-PatchSet: 3
Gerrit-Owner: Marek Zaryc=
hta <zarychtam@plan-b=2Epwste=2Eedu=2Epl>
Gerrit-Reviewer: Arne Schwabe <ar=
ne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Gert Doering <gert@greenie=2Emuc=
=2Ede>
Gerrit-Reviewer: Marek Zarychta <zarychtam@plan-b=2Epwste=2Eedu=2Epl=
>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit=
-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Attention: Ger=
t Doering <gert@greenie=2Emuc=2Ede>
Gerrit-Attention: Marek Zarychta <zaryc=
htam@plan-b=2Epwste=2Eedu=2Epl>

--6KhKLOZ8uDE=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Gert Doering, Marek Zarychta=2E </p>
<p=
>Marek Zarychta <strong>uploaded patch set #3</strong> to this change=2E</p=
><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2474?usp=3Demail"=
>View Change</a></p><p>The following approvals got outdated and were remove=
d:
Code-Review-1 by Gert Doering</p><pre class=3D"blocks" style=3D"font-fam=
ily: monospace,monospace; white-space: pre-wrap;">Add --ifconfig-table opti=
on<br><br>Add a FreeBSD-specific --ifconfig-table option to specify the<br>=
FIB (routing table) to which the tunnel interface is assigned=2E<br><br>On =
FreeBSD, the table ID corresponds to the FIB number=2E To install<br>routes=
 seamlessly in a non-default FIB, the tunnel interface must<br>belong to th=
e same FIB=2E<br><br>Change-Id: I28d8c43c6c343df6778236e7285826f033f103c2<b=
r>---<br>M doc/man-sections/vpn-network-options=2Erst<br>M src/openvpn/opti=
ons=2Ec<br>M src/openvpn/tun=2Ec<br>M src/openvpn/tun=2Eh<br>4 files change=
d, 47 insertions(+), 0 deletions(-)<br><br></pre><pre class=3D"blocks" styl=
e=3D"font-family: monospace,monospace; white-space: pre-wrap;">git pull ssh=
://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/74/2474/3</pre><pre st=
yle=3D"font-family: monospace,monospace; white-space: pre-wrap;"><span>diff=
 --git a/doc/man-sections/vpn-network-options=2Erst b/doc/man-sections/vpn-=
network-options=2Erst</span><br><span>index f282982=2E=2Ef78b9c8 100644</sp=
an><br><span>--- a/doc/man-sections/vpn-network-options=2Erst</span><br><sp=
an>+++ b/doc/man-sections/vpn-network-options=2Erst</span><br><span>@@ -304=
,6 +304,14 @@</span><br><span>   which occasionally annoy more experienced =
users by triggering &quot;false</span><br><span>   positive&quot; warnings=
=2E</span><br><span> </span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+--ifconfig-table id</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+  Specify the FIB number to assign to the tunnel interface=2E</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+  On FreeBSD, the table id corr=
esponds to the FIB number=2E</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+  By default, the tunnel interface is assigned to the default</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+  FIB (0), regardless of=
 the FIB OpenVPN runs in=2E</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  (Supporte=
d on FreeBSD only, on other platforms this is a no-op)=2E</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+</span><br><span> --lladdr address</s=
pan><br><span>   Specify the link layer address, more commonly known as the=
 MAC address=2E</span><br><span>   Only applied to TAP devices=2E</span><br=
><span>diff --git a/src/openvpn/options=2Ec b/src/openvpn/options=2Ec</span=
><br><span>index 68d8062=2E=2Eb76d411 100644</span><br><span>--- a/src/open=
vpn/options=2Ec</span><br><span>+++ b/src/openvpn/options=2Ec</span><br><sp=
an>@@ -230,6 +230,10 @@</span><br><span>     &quot;--route-table table_id :=
 Specify a custom routing table for use with --route(-ipv6)=2E\n&quot;</spa=
n><br><span>     &quot;                           If not specified, the id =
of the default routing table will be used=2E\n&quot;</span><br><span> #endi=
f</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#ifdef TARGET_FREE=
BSD</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    &quot;--ifco=
nfig-table table_id : Configure the TUN/TAP interface in the specified FIB=
=2E\n&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    &quo=
t;                           If not specified, the default default FIB (0) =
will be used=2E\n&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+#endif</span><br><span>     &quot;--route network [netmask] [gateway] [=
metric] :\n&quot;</span><br><span>     &quot;                  Add route to=
 routing table after connection\n&quot;</span><br><span>     &quot;        =
          is established=2E  Multiple routes can be specified=2E\n&quot;</s=
pan><br><span>@@ -845,6 +849,9 @@</span><br><span> #ifdef ENABLE_FEATURE_TU=
N_PERSIST</span><br><span>     o-&gt;persist_mode =3D 1;</span><br><span> #=
endif</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#ifdef TARGET_=
FREEBSD</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    o-&gt;tu=
ntap_options=2Eifconfig_table_id =3D NET_ROUTE_TABLE_DEFAULT;</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><span> #ifdef _W=
IN32</span><br><span> #if 0</span><br><span>     o-&gt;tuntap_options=2Eip_=
win32_type =3D IPW32_SET_ADAPTIVE;</span><br><span>@@ -5005,6 +5012,16 @@</=
span><br><span>         goto err;</span><br><span> #endif</span><br><span> =
    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    else if (s=
treq(p[0], &quot;ifconfig-table&quot;) &amp;&amp; p[1] &amp;&amp; !p[2])</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+        VERIFY_PERMISSION(OPT_P_UP);=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#ifdef TARGET_FREEB=
SD</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        options-&=
gt;tuntap_options=2Eifconfig_table_id =3D positive_atoi(p[1], msglevel);</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+#else</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+        msg(msglevel, &quot;--ifconf=
ig-table not supported on this OS&quot;);</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+        goto err;</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+#endif</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    }</span><br><span>     else if (streq(p[0], &quot;shaper&quot;) =
&amp;&amp; p[1] &amp;&amp; !p[2])</span><br><span>     {</span><br><span>  =
       VERIFY_PERMISSION(OPT_P_SHAPER);</span><br><span>diff --git a/src/op=
envpn/tun=2Ec b/src/openvpn/tun=2Ec</span><br><span>index d193a2a=2E=2E3dea=
f19 100644</span><br><span>--- a/src/openvpn/tun=2Ec</span><br><span>+++ b/=
src/openvpn/tun=2Ec</span><br><span>@@ -1133,6 +1133,14 @@</span><br><span>=
     || defined(TARGET_FREEBSD) || defined(TARGET_DRAGONFLY)</span><br><spa=
n>     argv_printf(&amp;argv, &quot;%s %s inet6 %s/%d mtu %d up&quot;, IFCO=
NFIG_PATH, ifname, ifconfig_ipv6_local,</span><br><span>                 tt=
-&gt;netbits_ipv6, tun_mtu);</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#if define=
d(TARGET_FREEBSD)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  if (tt-&gt;options=2Eifconfig_table_id !=3D NET_ROUTE_TABLE_DEFAULT)</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+        argv_printf_cat(&amp;argv, &qu=
ot;fib %d&quot;, tt-&gt;options=2Eifconfig_table_id);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+#endif</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+</span><br><span>     argv_msg(M_INFO, &amp;argv);</span><br><span> =
</span><br><span>     openvpn_execve_check(&amp;argv, es, S_FATAL, &quot;ge=
neric BSD ifconfig inet6 failed&quot;);</span><br><span>@@ -1492,6 +1500,13=
 @@</span><br><span>                     tun_mtu);</span><br><span>     }</=
span><br><span> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+#if=
 defined(TARGET_FREEBSD)</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    if (tt-&gt;options=2Eifconfig_table_id !=3D NET_ROUTE_TABLE_DEFAUL=
T)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+        argv_printf_cat(&amp;ar=
gv, &quot;fib %d&quot;, tt-&gt;options=2Eifconfig_table_id);</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+#endif</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+</span><br><span>     argv_msg(M_INFO, &amp;argv);</span><br>=
<span>     openvpn_execve_check(&amp;argv, es, S_FATAL, &quot;FreeBSD/Drago=
nFly ifconfig failed&quot;);</span><br><span> </span><br><span>diff --git a=
/src/openvpn/tun=2Eh b/src/openvpn/tun=2Eh</span><br><span>index d8680c6=2E=
=2Eee7318e 100644</span><br><span>--- a/src/openvpn/tun=2Eh</span><br><span=
>+++ b/src/openvpn/tun=2Eh</span><br><span>@@ -152,6 +152,13 @@</span><br><=
span>     int txqueuelen;</span><br><span> };</span><br><span> </span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+#elif defined(TARGET_FREEBSD)</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+struct tuntap_options</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    int ifconfig_table_id;</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+};</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+</span><br><span> #else  /* if defined(_WIN32) || defined(TARGET_A=
NDROID) */</span><br><span> </span><br><span> struct tuntap_options</span><=
br></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/open=
vpn/+/2474?usp=3Demail">change 2474</a>=2E To unsubscribe, or for help writ=
ing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?=
usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2E=
org/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://sch=
ema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenv=
pn=2Enet/c/openvpn/+/2474?usp=3Demail"/><meta itemprop=3D"name" content=3D"=
View Change"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType=
: newpatchset </div>
<div style=3D"display:none"> Gerrit-Project: openvpn <=
/div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div style=
=3D"display:none"> Gerrit-Change-Id: I28d8c43c6c343df6778236e7285826f033f10=
3c2 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2474 </div>
<=
div style=3D"display:none"> Gerrit-PatchSet: 3 </div>
<div style=3D"display=
:none"> Gerrit-Owner: Marek Zarychta &lt;zarychtam@plan-b=2Epwste=2Eedu=2Ep=
l&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt=
;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-=
Reviewer: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div style=3D=
"display:none"> Gerrit-Reviewer: Marek Zarychta &lt;zarychtam@plan-b=2Epwst=
e=2Eedu=2Epl&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-dev=
el &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"dis=
play:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&g=
t; </div>
<div style=3D"display:none"> Gerrit-Attention: Gert Doering &lt;g=
ert@greenie=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"> Gerrit-Atten=
tion: Marek Zarychta &lt;zarychtam@plan-b=2Epwste=2Eedu=2Epl&gt; </div>

</=
body></html>
--6KhKLOZ8uDE=--


--===============8339758003934672884==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============8339758003934672884==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============8339758003934672884==--

