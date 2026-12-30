Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EF78606A689
	for <openvpn-devel@archiver.kernel.org>; Wed, 30 Dec 2026 08:05:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=dnSzAZmR;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=HCYIjgWe;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=ivtreI5q;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=a+dH6B5I
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=GimeGaBS/ijyN2eAVf6W6UafEdqlvXlmeMeGdngOfeI=; b=dnSzAZmR3Bz9lCaOW+Tu/vZQMp
	pRy8KVNBR1+Ri/KFpV75ua4RZ4Mtq1F2/J2yLgpADkkXJTA80izHUiFiBwSBEoZmr42tTY5McyhGa
	f5xbfRYu0Vetm8gxaaiU9Ux2MbfwegCmtIlhqvuFi5Co0BjaK+FmNMNB57kMvO0jxFSA=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xioh0-000000002wD-1y5X;
	Wed, 30 Dec 2026 08:05:54 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xiogy-000000002w7-3OHj
 for openvpn-devel@lists.sourceforge.net;
 Wed, 30 Dec 2026 08:05:52 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Uyuw+kVOK2T8O9brcJUNA6hKC+VMzxYPNXVQCf75Z5E=; b=HCYIjgWe1VLkPsIpbheFlOqM+O
 WWCyquYiYQHKvuFjrJRIYpr21Z5LFB83PxbOyzTSzDoQVVDwdVUqiTC+26vWv0p1W0DApsObQnXMm
 EjmMySxhvSOQxxzV7RmUmJ/LmKKaSKWL6EMmZ7p9Luf4ESOUyuXEB7JWtEm4pkcpJc2I=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Uyuw+kVOK2T8O9brcJUNA6hKC+VMzxYPNXVQCf75Z5E=; b=ivtreI5qKlBetL4Is04fugDGLE
 RRPzEsB6THpignxlW7phYZ9ssxALi17fqajKcQ5hkvP+IsjR/4ut0h5QBODptdkiQloytdLsMLWdN
 UOj7Kpmv72mw8Vw3j9nR9AHduZqxEgMoYa9yEWnk45HqldSdRVhhbuKwibTeHqYVbZPQ=;
Received: from mail-wm1-f48.google.com ([209.85.128.48])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xiogw-0000000009w-46YY for openvpn-devel@lists.sourceforge.net;
 Wed, 30 Dec 2026 08:05:52 +0000
Received: by mail-wm1-f48.google.com with SMTP id
 5b1f17b1804b1-4bdc09f8e68so61236095e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 30 Dec 2026 00:05:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798617944; x=1799222744; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=Uyuw+kVOK2T8O9brcJUNA6hKC+VMzxYPNXVQCf75Z5E=;
 b=a+dH6B5IalkNwN1SywFMKN/Blj9JHD369CCM4O44Aqg+2qZVXBNnCzKS8HmdWDSFS4
 DceEG3dTjKQ1bqglOdbxwE0BYG10cCwV/ZJQTA5/0NOYi3dPsIJKPgfKxr81PIXUXhBh
 tL05YSdGBe6ubWhupGTcTDo9lEP2DH3954qRFxbja1d9TBinNPFI1mldUgdwj8kAzdEK
 tXWPWIOkRoZRQMq/6HoFb1wz4FydDJh88FcGxN4x0w/pXNlQOTQIQc4PApa+w0C0qxC6
 2xjBkNntVn+LG+64blRzADWdKzdPnNi2rDMuJCLewqNNDxA9Drf7p0/ri/B5JHMukgFC
 bEKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798617944; x=1799222744;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=Uyuw+kVOK2T8O9brcJUNA6hKC+VMzxYPNXVQCf75Z5E=;
 b=NNBaZYaLl3kb2T6jb1mn3v7fm7qjid/1nP/UkAvbjGZrI24XNoYagbeRJfRHczCs+9
 XSyLfdRw811urhhyCTGPusnN7wuqBUhSNzO167baJOoH6iWoH/In/BOIlFLldA6ujQN8
 /Hmk1aoJQbWAaEBIn+2SXrS3xcGIHpeZkqr8B3xzXwcStE+n1Y1r0N8d6rSLkxtW41pJ
 yWk6DAkKBia0TRbcPOBlXdUzm4tzNmtBD9Q7940dID5YWTJI+hAwP8ak+kbg99MZ3zhV
 iPIG9biqFh8+n5NjRlGkQ1hi2Ntx2U0IT6+9vW7mjbjGCuy6TDS8WHMdQyD8HuHje/UY
 3peg==
X-Gm-Message-State: AB4q+uGtl4dQoRs2Iji+lQNzmqbMAZ8iJY82FcOtXNRz3QxP/34f57b5
 7gPbcaqb2Fv53TFHX7+rZyC5EobTystjt9p0j9bRFkFTySh20KVtsnSE9mrUuLc4rwv1mFbULBc
 br/KsfSpIqsqJv69j/Qawcfy29o1gU445mw++XmpwIphwCjfn0sA46UcoFFp/uG80i9BD
X-Gm-Gg: AZFdTZdftsRmcCwxzgguD8U6M2LzhILBYtIkmGcYtRkuY3eNGfVb9/LAykadZMumY+z
 fUPQejH/hzYzHaZ4MgLR4JtKRLvQWrO20U2YJ9OowODzjgOJJKhOiLq3vITPOzmoE8jQtoxTqKa
 Hkaeke3Al8vDHxMhIM5zMsmH/22BW1egFfEkTmgkgW/Zti7rIoooBhR4BrGtsuHcpdjj2Kyy0yH
 m6Twugv0DM5KAoG8hGA/0JzteiRBaTq9XHxnBoCLhwSThabpMEHrkOXm8q4DjZai0sp/LqbNbCb
 DB98DAY0qfK4yLANj9gHOSSsxFD02xx0LiVtGJeIdOCHL7xfYjz+WfmJjT1DSjCKKMKLjzsHxvI
 wxzA3GGcjOVijftUxP8ajGUjF8s01uSpLHCoGeO061xy4MLbPN4xWTRIvhOHSmMDwoOGDRTvbun
 9sJCg7smih6dGVKYIhOWWv0uyCBbVpNe1tukm/9N4ECCIx5CQ/qNYqI2jorcUYtNGEsIiDS1n5M
 TLIO1jaA/juLAgVcPwaMCetxWyNtT2Td09kmylJmZ38f4FsW+hkfWhdGVbJEvAFWRJrZDwQCQlF
 AuZcxYx+kE5utd8qOmZd+aIpJ0QIb5gwyEYGRFFLj7oIjN5Prj4kMp2/pPoI+lKDkV8rK/3T4k4
 ZCGQ48lRMVcbF39oKS1TCFxINe3mpRdHz+jDpIRhN/K43ZDguxcbas+H+NgOfkXDy0fKBb1Gv4F
 0Z199ezPX9MmFe0jauEzm0DKtDw4c2vxaQHmshIg==
X-Received: by 2002:a05:600c:8b32:b0:4bc:549a:d69 with SMTP id
 5b1f17b1804b1-4bdcf8958efmr374606755e9.8.1798617944216; 
 Wed, 30 Dec 2026 00:05:44 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bf3baa405dsm164054555e9.14.2026.12.30.00.05.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 00:05:43 -0800 (PST)
X-Google-Original-From: "Marek Zarychta (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 30 Dec 2026 08:05:42 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 7
X-Gerrit-Change-Id: I28d8c43c6c343df6778236e7285826f033f103c2
X-Gerrit-Change-Number: 2474
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2474?usp=email>
X-Gerrit-Commit: 2eb914691a6566054ee3e81fd80555e56e2f0673
In-Reply-To: <gerrit.1798135342000.I28d8c43c6c343df6778236e7285826f033f103c2@gerrit.openvpn.net>
References: <gerrit.1798135342000.I28d8c43c6c343df6778236e7285826f033f103c2@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4MTM1MzQyMDAwLkkyOGQ4YzQzYzZjMzQzZGY2Nzc4MjM2ZTcyODU4MjZmMDMzZjEwM2MyQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <6627b6b96cac4d2037c38ac2057530cadd8917df-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xiogw-0000000009w-46YY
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
Content-Type: multipart/mixed; boundary="===============8422931313583030820=="
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============8422931313583030820==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="w/wMquTUMbo="; charset=UTF-8

--w/wMquTUMbo=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Marek Zarychta=2E

Hell=
o Arne Schwabe, Gert Doering, 

I'd like you to reexamine a change=2E Pleas=
e visit

    https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2474?usp=3Demail

t=
o look at the new patch set (#7)=2E


Change subject: Add --ifconfig-table =
option
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

Add =
--ifconfig-table option

Add a FreeBSD-specific --ifconfig-table option to =
specify the
FIB (routing table) to which the tunnel interface is assigned=
=2E

On FreeBSD, the table ID corresponds to the FIB number=2E To install
r=
outes seamlessly in a non-default FIB, the tunnel interface must
belong to =
the same FIB=2E

Change-Id: I28d8c43c6c343df6778236e7285826f033f103c2
---
M=
 doc/man-sections/vpn-network-options=2Erst
M src/openvpn/options=2Ec
M src=
/openvpn/tun=2Ec
M src/openvpn/tun=2Eh
4 files changed, 48 insertions(+), 0=
 deletions(-)


  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/=
changes/74/2474/7

diff --git a/doc/man-sections/vpn-network-options=2Erst =
b/doc/man-sections/vpn-network-options=2Erst
index f282982=2E=2E7d0022e 100=
644
--- a/doc/man-sections/vpn-network-options=2Erst
+++ b/doc/man-sections=
/vpn-network-options=2Erst
@@ -304,6 +304,15 @@
   which occasionally annoy=
 more experienced users by triggering "false
   positive" warnings=2E
 
+--=
ifconfig-table id
+  Specify the table (FIB number) to assign the tunnel in=
terface to=2E
+
+  If not set, the tunnel interface table assignment will b=
e left to the
+  operating system, which defaults to FIB 0, regardless of w=
hich FIB
+  the OpenVPN process runs in=2E
+
+  (Supported on FreeBSD only,=
 on other platforms this is a no-op)=2E
+
 --lladdr address
   Specify the =
link layer address, more commonly known as the MAC address=2E
   Only appli=
ed to TAP devices=2E
diff --git a/src/openvpn/options=2Ec b/src/openvpn/opt=
ions=2Ec
index 01e48ff=2E=2E9464f9c 100644
--- a/src/openvpn/options=2Ec
++=
+ b/src/openvpn/options=2Ec
@@ -232,6 +232,10 @@
     "--route-table table_=
id : Specify a custom routing table for use with --route(-ipv6)=2E\n"
     =
"                           If not specified, the id of the default routing=
 table will be used=2E\n"
 #endif
+#ifdef TARGET_FREEBSD
+    "--ifconfig-t=
able table_id : Configure the TUN/TAP interface in the specified FIB=2E\n"
=
+    "                           If not specified, the default FIB (0) will=
 be used=2E\n"
+#endif
     "--route network [netmask] [gateway] [metric] :=
\n"
     "                  Add route to routing table after connection\n"
=
     "                  is established=2E  Multiple routes can be specified=
=2E\n"
@@ -847,6 +851,9 @@
 #ifdef ENABLE_FEATURE_TUN_PERSIST
     o->persi=
st_mode =3D 1;
 #endif
+#ifdef TARGET_FREEBSD
+    o->tuntap_options=2Eifco=
nfig_table_id =3D NET_ROUTE_TABLE_DEFAULT;
+#endif
 #ifdef _WIN32
 #if 0
  =
   o->tuntap_options=2Eip_win32_type =3D IPW32_SET_ADAPTIVE;
@@ -5017,6 +50=
24,16 @@
         goto err;
 #endif
     }
+    else if (streq(p[0], "ifcon=
fig-table") && p[1] && !p[2])
+    {
+        VERIFY_PERMISSION(OPT_P_UP);
=
+#ifdef TARGET_FREEBSD
+        options->tuntap_options=2Eifconfig_table_id=
 =3D positive_atoi(p[1], msglevel);
+#else
+        msg(msglevel, "--ifconf=
ig-table not supported on this OS");
+        goto err;
+#endif
+    }
    =
 else if (streq(p[0], "shaper") && p[1] && !p[2])
     {
         VERIFY_PE=
RMISSION(OPT_P_SHAPER);
diff --git a/src/openvpn/tun=2Ec b/src/openvpn/tun=
=2Ec
index d193a2a=2E=2E3deaf19 100644
--- a/src/openvpn/tun=2Ec
+++ b/src/=
openvpn/tun=2Ec
@@ -1133,6 +1133,14 @@
     || defined(TARGET_FREEBSD) || d=
efined(TARGET_DRAGONFLY)
     argv_printf(&argv, "%s %s inet6 %s/%d mtu %d =
up", IFCONFIG_PATH, ifname, ifconfig_ipv6_local,
                 tt->netbi=
ts_ipv6, tun_mtu);
+
+#if defined(TARGET_FREEBSD)
+    if (tt->options=2Eif=
config_table_id !=3D NET_ROUTE_TABLE_DEFAULT)
+    {
+        argv_printf_c=
at(&argv, "fib %d", tt->options=2Eifconfig_table_id);
+    }
+#endif
+
    =
 argv_msg(M_INFO, &argv);
 
     openvpn_execve_check(&argv, es, S_FATAL, "=
generic BSD ifconfig inet6 failed");
@@ -1492,6 +1500,13 @@
               =
      tun_mtu);
     }
 
+#if defined(TARGET_FREEBSD)
+    if (tt->options=
=2Eifconfig_table_id !=3D NET_ROUTE_TABLE_DEFAULT)
+    {
+        argv_pri=
ntf_cat(&argv, "fib %d", tt->options=2Eifconfig_table_id);
+    }
+#endif
+=

     argv_msg(M_INFO, &argv);
     openvpn_execve_check(&argv, es, S_FATAL=
, "FreeBSD/DragonFly ifconfig failed");
 
diff --git a/src/openvpn/tun=2Eh =
b/src/openvpn/tun=2Eh
index d8680c6=2E=2Eee7318e 100644
--- a/src/openvpn/t=
un=2Eh
+++ b/src/openvpn/tun=2Eh
@@ -152,6 +152,13 @@
     int txqueuelen;
=
 };
 
+#elif defined(TARGET_FREEBSD)
+
+struct tuntap_options
+{
+    int i=
fconfig_table_id;
+};
+
 #else  /* if defined(_WIN32) || defined(TARGET_AND=
ROID) */
 
 struct tuntap_options

-- 
To view, visit https://gerrit=2Eopen=
vpn=2Enet/c/openvpn/+/2474?usp=3Demail
To unsubscribe, or for help writing =
mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Ge=
rrit-MessageType: newpatchset
Gerrit-Project: openvpn
Gerrit-Branch: master=

Gerrit-Change-Id: I28d8c43c6c343df6778236e7285826f033f103c2
Gerrit-Change-=
Number: 2474
Gerrit-PatchSet: 7
Gerrit-Owner: Marek Zarychta <zarychtam@pla=
n-b=2Epwste=2Eedu=2Epl>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=
=2Eorg>
Gerrit-Reviewer: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit-Revi=
ewer: Marek Zarychta <zarychtam@plan-b=2Epwste=2Eedu=2Epl>
Gerrit-CC: openv=
pn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Arne S=
chwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Attention: Marek Zarychta <zaryc=
htam@plan-b=2Epwste=2Eedu=2Epl>

--w/wMquTUMbo=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Marek Zarychta=2E </p>
<p>Marek Zarycht=
a <strong>uploaded patch set #7</strong> to this change=2E</p><p><a href=3D=
"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2474?usp=3Demail">View Change</=
a></p><pre class=3D"blocks" style=3D"font-family: monospace,monospace; whit=
e-space: pre-wrap;">Add --ifconfig-table option<br><br>Add a FreeBSD-specif=
ic --ifconfig-table option to specify the<br>FIB (routing table) to which t=
he tunnel interface is assigned=2E<br><br>On FreeBSD, the table ID correspo=
nds to the FIB number=2E To install<br>routes seamlessly in a non-default F=
IB, the tunnel interface must<br>belong to the same FIB=2E<br><br>Change-Id=
: I28d8c43c6c343df6778236e7285826f033f103c2<br>---<br>M doc/man-sections/vp=
n-network-options=2Erst<br>M src/openvpn/options=2Ec<br>M src/openvpn/tun=
=2Ec<br>M src/openvpn/tun=2Eh<br>4 files changed, 48 insertions(+), 0 delet=
ions(-)<br><br></pre><pre class=3D"blocks" style=3D"font-family: monospace,=
monospace; white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29=
418/openvpn refs/changes/74/2474/7</pre><pre style=3D"font-family: monospac=
e,monospace; white-space: pre-wrap;"><span>diff --git a/doc/man-sections/vp=
n-network-options=2Erst b/doc/man-sections/vpn-network-options=2Erst</span>=
<br><span>index f282982=2E=2E7d0022e 100644</span><br><span>--- a/doc/man-s=
ections/vpn-network-options=2Erst</span><br><span>+++ b/doc/man-sections/vp=
n-network-options=2Erst</span><br><span>@@ -304,6 +304,15 @@</span><br><spa=
n>   which occasionally annoy more experienced users by triggering &quot;fa=
lse</span><br><span>   positive&quot; warnings=2E</span><br><span> </span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+--ifconfig-table id</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+  Specify the table (FIB nu=
mber) to assign the tunnel interface to=2E</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+  If not set, the tunnel interface table assignment will be left to the=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  operating system,=
 which defaults to FIB 0, regardless of which FIB</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+  the OpenVPN process runs in=2E</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+  (Supported on FreeBSD only, on other platforms th=
is is a no-op)=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</=
span><br><span> --lladdr address</span><br><span>   Specify the link layer =
address, more commonly known as the MAC address=2E</span><br><span>   Only =
applied to TAP devices=2E</span><br><span>diff --git a/src/openvpn/options=
=2Ec b/src/openvpn/options=2Ec</span><br><span>index 01e48ff=2E=2E9464f9c 1=
00644</span><br><span>--- a/src/openvpn/options=2Ec</span><br><span>+++ b/s=
rc/openvpn/options=2Ec</span><br><span>@@ -232,6 +232,10 @@</span><br><span=
>     &quot;--route-table table_id : Specify a custom routing table for use=
 with --route(-ipv6)=2E\n&quot;</span><br><span>     &quot;                =
           If not specified, the id of the default routing table will be us=
ed=2E\n&quot;</span><br><span> #endif</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+#ifdef TARGET_FREEBSD</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    &quot;--ifconfig-table table_id : Configure the TUN=
/TAP interface in the specified FIB=2E\n&quot;</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    &quot;                           If not spec=
ified, the default FIB (0) will be used=2E\n&quot;</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+#endif</span><br><span>     &quot;--route ne=
twork [netmask] [gateway] [metric] :\n&quot;</span><br><span>     &quot;   =
               Add route to routing table after connection\n&quot;</span><b=
r><span>     &quot;                  is established=2E  Multiple routes can=
 be specified=2E\n&quot;</span><br><span>@@ -847,6 +851,9 @@</span><br><spa=
n> #ifdef ENABLE_FEATURE_TUN_PERSIST</span><br><span>     o-&gt;persist_mod=
e =3D 1;</span><br><span> #endif</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+#ifdef TARGET_FREEBSD</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    o-&gt;tuntap_options=2Eifconfig_table_id =3D NET_ROUTE_T=
ABLE_DEFAULT;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#endif=
</span><br><span> #ifdef _WIN32</span><br><span> #if 0</span><br><span>    =
 o-&gt;tuntap_options=2Eip_win32_type =3D IPW32_SET_ADAPTIVE;</span><br><sp=
an>@@ -5017,6 +5024,16 @@</span><br><span>         goto err;</span><br><spa=
n> #endif</span><br><span>     }</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    else if (streq(p[0], &quot;ifconfig-table&quot;) &amp;&amp=
; p[1] &amp;&amp; !p[2])</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        V=
ERIFY_PERMISSION(OPT_P_UP);</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+#ifdef TARGET_FREEBSD</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+        options-&gt;tuntap_options=2Eifconfig_table_id =3D positi=
ve_atoi(p[1], msglevel);</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+#else</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        m=
sg(msglevel, &quot;--ifconfig-table not supported on this OS&quot;);</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+        goto err;</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span>     else if (streq=
(p[0], &quot;shaper&quot;) &amp;&amp; p[1] &amp;&amp; !p[2])</span><br><spa=
n>     {</span><br><span>         VERIFY_PERMISSION(OPT_P_SHAPER);</span><b=
r><span>diff --git a/src/openvpn/tun=2Ec b/src/openvpn/tun=2Ec</span><br><s=
pan>index d193a2a=2E=2E3deaf19 100644</span><br><span>--- a/src/openvpn/tun=
=2Ec</span><br><span>+++ b/src/openvpn/tun=2Ec</span><br><span>@@ -1133,6 +=
1133,14 @@</span><br><span>     || defined(TARGET_FREEBSD) || defined(TARGE=
T_DRAGONFLY)</span><br><span>     argv_printf(&amp;argv, &quot;%s %s inet6 =
%s/%d mtu %d up&quot;, IFCONFIG_PATH, ifname, ifconfig_ipv6_local,</span><b=
r><span>                 tt-&gt;netbits_ipv6, tun_mtu);</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+#if defined(TARGET_FREEBSD)</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    if (tt-&gt;options=2Eifconfig_table_id !=3D NE=
T_ROUTE_TABLE_DEFAULT)</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        arg=
v_printf_cat(&amp;argv, &quot;fib %d&quot;, tt-&gt;options=2Eifconfig_table=
_id);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span>     argv_msg(M_INFO, &a=
mp;argv);</span><br><span> </span><br><span>     openvpn_execve_check(&amp;=
argv, es, S_FATAL, &quot;generic BSD ifconfig inet6 failed&quot;);</span><b=
r><span>@@ -1492,6 +1500,13 @@</span><br><span>                     tun_mtu=
);</span><br><span>     }</span><br><span> </span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+#if defined(TARGET_FREEBSD)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    if (tt-&gt;options=2Eifconfig_table_i=
d !=3D NET_ROUTE_TABLE_DEFAULT)</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
      argv_printf_cat(&amp;argv, &quot;fib %d&quot;, tt-&gt;options=2Eifcon=
fig_table_id);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+</span><br><span>     argv_msg(M=
_INFO, &amp;argv);</span><br><span>     openvpn_execve_check(&amp;argv, es,=
 S_FATAL, &quot;FreeBSD/DragonFly ifconfig failed&quot;);</span><br><span> =
</span><br><span>diff --git a/src/openvpn/tun=2Eh b/src/openvpn/tun=2Eh</sp=
an><br><span>index d8680c6=2E=2Eee7318e 100644</span><br><span>--- a/src/op=
envpn/tun=2Eh</span><br><span>+++ b/src/openvpn/tun=2Eh</span><br><span>@@ =
-152,6 +152,13 @@</span><br><span>     int txqueuelen;</span><br><span> };<=
/span><br><span> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+#e=
lif defined(TARGET_FREEBSD)</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+struct tunt=
ap_options</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    int ifconfig_table_id;<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+};</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+</span><br><span> #else  /* if define=
d(_WIN32) || defined(TARGET_ANDROID) */</span><br><span> </span><br><span> =
struct tuntap_options</span><br></pre><p>To view, visit <a href=3D"https://=
gerrit=2Eopenvpn=2Enet/c/openvpn/+/2474?usp=3Demail">change 2474</a>=2E To =
unsubscribe, or for help writing mail filters, visit <a href=3D"https://ger=
rit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope=
 itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"a=
ction" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" h=
ref=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2474?usp=3Demail"/><meta =
itemprop=3D"name" content=3D"View Change"/></div></div>

<div style=3D"disp=
lay:none"> Gerrit-MessageType: newpatchset </div>
<div style=3D"display:non=
e"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Bran=
ch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: I28d8c43c6=
c343df6778236e7285826f033f103c2 </div>
<div style=3D"display:none"> Gerrit-=
Change-Number: 2474 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 7 =
</div>
<div style=3D"display:none"> Gerrit-Owner: Marek Zarychta &lt;zarych=
tam@plan-b=2Epwste=2Eedu=2Epl&gt; </div>
<div style=3D"display:none"> Gerri=
t-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div sty=
le=3D"display:none"> Gerrit-Reviewer: Gert Doering &lt;gert@greenie=2Emuc=
=2Ede&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Marek Zarych=
ta &lt;zarychtam@plan-b=2Epwste=2Eedu=2Epl&gt; </div>
<div style=3D"display=
:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Ene=
t&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &l=
t;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit=
-Attention: Marek Zarychta &lt;zarychtam@plan-b=2Epwste=2Eedu=2Epl&gt; </di=
v>

</body></html>
--w/wMquTUMbo=--


--===============8422931313583030820==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============8422931313583030820==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============8422931313583030820==--

