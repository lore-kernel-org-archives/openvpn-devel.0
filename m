Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4907606A31A
	for <openvpn-devel@archiver.kernel.org>; Thu, 24 Dec 2026 18:02:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=cffniUHD;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=SenAwLiD;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Lc8ipc64;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=UkLF3o/j
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=w1HUWNLYaVNM0A0CWD+j8VxKpc17zLVNRzgHHhMQq8c=; b=cffniUHDQpOTluFCztvFkXmWWL
	GxWzcbfnVtsU6j1lDvTDu7kEWk1DcFxgEuTsNzu2A1K/c8XW0ix7SW89bPXq9kqIa9HZxIBMtmLoS
	DxW1MSSne3KIxojK50dnFjpw+4kI0APogdbOjPp6y8ZSTPRbHh/JgLIpDJ997E2ZJLwU=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xgn98-000000004KD-1PFz;
	Thu, 24 Dec 2026 18:02:34 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xgn96-000000004K6-26DH
 for openvpn-devel@lists.sourceforge.net;
 Thu, 24 Dec 2026 18:02:32 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=rMqD3q8o8W+L779xtDX06jJtCV//Nz1+6nQBi8rjijU=; b=SenAwLiD4huFpQkuEIShuxZm2/
 +aifIKgN4vqnDF6TO7gySi+s3OeMqt+EIx2zKfQsELKGCAeFXFF4XqcboPOzsEnlaZIzJpFrhFjOq
 e3S9SFCXon0sApIgoghQRY5N+X72kQbTdf68QQZU4o6FvX4cqrYjv32xI0EbrmYPo4Co=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=rMqD3q8o8W+L779xtDX06jJtCV//Nz1+6nQBi8rjijU=; b=Lc8ipc64h8UHaYMQQesvFQZF8d
 X/r/1OntJB9t6yAXh2TN7NEsfyJ9BqmSlvCjHSav0/mTccrfiDAfqR8D25gxBA6UHlA/2oFj3GMak
 wl7xCMeJvP7v0ANZhINTVZ8LaZprPM7BIOuEXlD9cKO4iByJ8ms23TXOcGuRNVYP0vDE=;
Received: from mail-wm1-f54.google.com ([209.85.128.54])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xgn94-000000008MJ-36g7 for openvpn-devel@lists.sourceforge.net;
 Thu, 24 Dec 2026 18:02:32 +0000
Received: by mail-wm1-f54.google.com with SMTP id
 5b1f17b1804b1-4bdc862b885so29105275e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Thu, 24 Dec 2026 10:02:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798135344; x=1798740144; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=rMqD3q8o8W+L779xtDX06jJtCV//Nz1+6nQBi8rjijU=;
 b=UkLF3o/jpCVBfW/JaY+HIZCwHzKJJFCoYTXQUwW0bOxKh4Tz5vwwYF8tSmcbZnF6ZX
 hUTdHqPTeFwgxI12y/EG7fVksEhDP8rH+61sYKenGrNt8N6EeO9LjLFHY4KU13qo8JAn
 0IlgvQLzmN6jKRFlKqwoERLDAdQJl3G7IXovRSoGBnVE1N1pNoCUZeJDrTQEXMeYRSTO
 EHX41RoPM41SVipRllgCvGb7nfPd97WZf7QXqq0twFoFfzHnB3Yv4ucNigoWVZ8CIJLP
 t34ujfd6wnTLjbaBrjTMIm+CcN+/WpebEsrarV+e42G9B1Itl1FxuMPwgnXOciFAHVBG
 kEFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798135344; x=1798740144;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=rMqD3q8o8W+L779xtDX06jJtCV//Nz1+6nQBi8rjijU=;
 b=pUOgK0yObDkCzEb7mmiCOL0o6tD8CWVvzFkjngrB5ljiEnelmTodvNELm7k8YaV753
 7ibhfZZjAlYZ31fg8X/g8Ge8FNSmC6LTrpgniEBmlcZlD2gehCF44JWqVyBjfIM/Q61X
 E829DMDporiKyjj9TynoaDzdHml7cLGY2uJuFNsPeuDT7sTt4FIovc94tYhp2LsxU2CF
 mdBOuOC3rZR2J1kNMKluOdqwGfZqT96lmVJPWS7eozYxctTTiGtsyq0maVN7llgqCK3I
 OSt1FTlzQU4XggHF0i5ZXZkMP5ORuT3erJrs90wmi0SV80RvwUosG23koU4Yy18Rw3/n
 uhJQ==
X-Gm-Message-State: AB4q+uEVmIPaSuQDpap9YrdNSyDKESRBDxNcaLNWjBBNnvs7hFCoqJ9P
 JEptRnzAuL9ZeiikoFKA3uk6r3OKSSRW5nYpQSs9KBqW2Xy8zkQcOGbuuxO1ib8AOdcs4HIbJQb
 2/D8/qrLRBZbBx+GEw1jOxhweh80dSJf/GOq3xF4nqztWwM51OQEL25ICWJJqo/tbh0FZ+I8VoL
 wqYqDElQ==
X-Gm-Gg: AZFdTZd/La18J/X9T3heutX8haj9d7zIyoK9WU9QI3qHXoXYPKvLnn+Pb0OOPMSKYnt
 hMMqXNvoF03c4hAD2NQaGNTAJGoKZWrPn/zYrk33uzvdRPcagWI/69jU1l7Ut8SdyHb67UsBPJV
 eAj4eL6CMwQxFEpCVD7bDLYunhGOE2paLOQVJAnCjyhR0koXNBQWvnjgb9afFslHcxNmSLOuYG6
 MWRrD9fMPUVfTJjrEIeZAvjwAnmCXNZlUuBiNuLg16sdkHJEMcHbqSd6WyKCEU2dG4C1XWPcJDE
 xUkqoo/rNAK9EyKa2p4RJmv4zHvKDkM1MvaqvRAi6mWTD4PZ3yqm6e+fmnCT333IXPaaygK6b+U
 BX9ltskoWoJMYGlXR0mo2xVupUbxErbtxWrnMGVmetwdVWCR6CeePQHqxYEoON4S/4QdiiTBNI0
 EOuCGweu+Nu4nKopIaQVQDWsh/tflfhlZy+QpU1fOzy8WjOc6iBrGoF1RnyakDV3keJ4Os1NcRJ
 3AweQmlTSsFJLpb0/KvSRRM1s17EGTrPjVbBXnHEjfOWjVlGo9eKrGCQ7ec/9ulkjuvjJ/Eizsz
 tLU8B7J8YhbxKDgu9pf1ql8fuV5hgw7nxOIOCd4TydLbkLNTtmMs2n4wtFFlF16N3iolDqi+RAB
 M4bOkUsbsTn9wC4RkjCX5J2KZcCFr8vXhsJgRjcSfq8pezGygwPMG4cpU1qiZpkxfki+LB/JU6R
 R4e/8H9DW3+VsbRIOQdb3sWFa4swkFV9skAn8AetQV7tPv8l60bsGTbgMrLUo=
X-Received: by 2002:a05:600c:45c3:b0:4bd:ab80:92f5 with SMTP id
 5b1f17b1804b1-4bdcf8aa30bmr159567705e9.15.1798135343847; 
 Thu, 24 Dec 2026 10:02:23 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eee1cd030asm37409719f8f.50.2026.12.24.10.02.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 10:02:23 -0800 (PST)
X-Google-Original-From: "Marek Zarychta (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Thu, 24 Dec 2026 18:02:23 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I28d8c43c6c343df6778236e7285826f033f103c2
X-Gerrit-Change-Number: 2474
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2474?usp=email>
X-Gerrit-Commit: 870a60e9abbd8caad11e1addbdc0849a083ded54
References: <gerrit.1798135342000.I28d8c43c6c343df6778236e7285826f033f103c2@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4MTM1MzQyMDAwLkkyOGQ4YzQzYzZjMzQzZGY2Nzc4MjM2ZTcyODU4MjZmMDMzZjEwM2MyQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <7d3a51a172d9e0449b02be1509e7a074f24c9c47-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xgn94-000000008MJ-36g7
Subject: [Openvpn-devel] [S] Change in openvpn[master]: Add
 --interface-table option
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
Reply-To: arne-openvpn@rfc2549.org, openvpn-devel@lists.sourceforge.net
Cc: "Marek Zarychta \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============6199383041306372918=="
X-Spam-Status: No, score=-9.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============6199383041306372918==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="PdYMBXpbZLc="; charset=UTF-8

--PdYMBXpbZLc=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2474?usp=3Demail

to review the following change=2E
=


Change subject: Add --interface-table option
=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

Add --interface-table option

Add a Free=
BSD-specific --interface-table option to specify the
FIB (routing table) to=
 which the tunnel interface is assigned=2E

On FreeBSD, the table ID corres=
ponds to the FIB number=2E To install
routes seamlessly in a non-default FI=
B, the tunnel interface must
belong to the same FIB=2E

Change-Id: I28d8c43=
c6c343df6778236e7285826f033f103c2
---
M doc/man-sections/vpn-network-option=
s=2Erst
M src/openvpn/options=2Ec
M src/openvpn/tun=2Ec
M src/openvpn/tun=
=2Eh
4 files changed, 44 insertions(+), 0 deletions(-)



  git pull ssh://=
gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/74/2474/1

diff --git a/d=
oc/man-sections/vpn-network-options=2Erst b/doc/man-sections/vpn-network-op=
tions=2Erst
index f282982=2E=2Ef78b9c8 100644
--- a/doc/man-sections/vpn-ne=
twork-options=2Erst
+++ b/doc/man-sections/vpn-network-options=2Erst
@@ -30=
4,6 +304,14 @@
   which occasionally annoy more experienced users by trigge=
ring "false
   positive" warnings=2E
 
+--ifconfig-table id
+  Specify the =
FIB number to assign to the tunnel interface=2E
+  On FreeBSD, the table id=
 corresponds to the FIB number=2E
+  By default, the tunnel interface is as=
signed to the default
+  FIB (0), regardless of the FIB OpenVPN runs in=2E
=
+
+  (Supported on FreeBSD only, on other platforms this is a no-op)=2E
+
 =
--lladdr address
   Specify the link layer address, more commonly known as =
the MAC address=2E
   Only applied to TAP devices=2E
diff --git a/src/openv=
pn/options=2Ec b/src/openvpn/options=2Ec
index 68d8062=2E=2E0e9a631 100644
=
--- a/src/openvpn/options=2Ec
+++ b/src/openvpn/options=2Ec
@@ -230,6 +230,=
10 @@
     "--route-table table_id : Specify a custom routing table for use=
 with --route(-ipv6)=2E\n"
     "                           If not specifie=
d, the id of the default routing table will be used=2E\n"
 #endif
+#ifdef T=
ARGET_FREEBSD
+    "--ifconfig-table table_id : Configure the TUN/TAP inter=
face in the specified FIB=2E\n"
+    "                           If not spe=
cified, the default default FIB (0) will be used=2E\n"
+#endif
     "--rout=
e network [netmask] [gateway] [metric] :\n"
     "                  Add rou=
te to routing table after connection\n"
     "                  is establis=
hed=2E  Multiple routes can be specified=2E\n"
@@ -5005,6 +5009,16 @@
     =
    goto err;
 #endif
     }
+    else if (streq(p[0], "ifconfig-table") &&=
 p[1] && !p[2])
+    {
+        VERIFY_PERMISSION(OPT_P_UP);
+#ifdef TARGET=
_FREEBSD
+        options->tuntap_options=2Eifconfig_table_id =3D positive_=
atoi(p[1], msglevel);
+#else
+        msg(msglevel, "--ifconfig-table not s=
upported on this OS");
+        goto err;
+#endif
+    }
     else if (stre=
q(p[0], "shaper") && p[1] && !p[2])
     {
         VERIFY_PERMISSION(OPT_P=
_SHAPER);
diff --git a/src/openvpn/tun=2Ec b/src/openvpn/tun=2Ec
index d193=
a2a=2E=2E3deaf19 100644
--- a/src/openvpn/tun=2Ec
+++ b/src/openvpn/tun=2Ec=

@@ -1133,6 +1133,14 @@
     || defined(TARGET_FREEBSD) || defined(TARGET_D=
RAGONFLY)
     argv_printf(&argv, "%s %s inet6 %s/%d mtu %d up", IFCONFIG_P=
ATH, ifname, ifconfig_ipv6_local,
                 tt->netbits_ipv6, tun_mt=
u);
+
+#if defined(TARGET_FREEBSD)
+    if (tt->options=2Eifconfig_table_id=
 !=3D NET_ROUTE_TABLE_DEFAULT)
+    {
+        argv_printf_cat(&argv, "fib =
%d", tt->options=2Eifconfig_table_id);
+    }
+#endif
+
     argv_msg(M_INF=
O, &argv);
 
     openvpn_execve_check(&argv, es, S_FATAL, "generic BSD ifc=
onfig inet6 failed");
@@ -1492,6 +1500,13 @@
                     tun_mtu);=

     }
 
+#if defined(TARGET_FREEBSD)
+    if (tt->options=2Eifconfig_tabl=
e_id !=3D NET_ROUTE_TABLE_DEFAULT)
+    {
+        argv_printf_cat(&argv, "=
fib %d", tt->options=2Eifconfig_table_id);
+    }
+#endif
+
     argv_msg(M=
_INFO, &argv);
     openvpn_execve_check(&argv, es, S_FATAL, "FreeBSD/Drago=
nFly ifconfig failed");
 
diff --git a/src/openvpn/tun=2Eh b/src/openvpn/tu=
n=2Eh
index d8680c6=2E=2Eee7318e 100644
--- a/src/openvpn/tun=2Eh
+++ b/src=
/openvpn/tun=2Eh
@@ -152,6 +152,13 @@
     int txqueuelen;
 };
 
+#elif def=
ined(TARGET_FREEBSD)
+
+struct tuntap_options
+{
+    int ifconfig_table_id=
;
+};
+
 #else  /* if defined(_WIN32) || defined(TARGET_ANDROID) */
 
 stru=
ct tuntap_options

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/open=
vpn/+/2474?usp=3Demail
To unsubscribe, or for help writing mail filters, vi=
sit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType=
: newchange
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id:=
 I28d8c43c6c343df6778236e7285826f033f103c2
Gerrit-Change-Number: 2474
Gerri=
t-PatchSet: 1
Gerrit-Owner: Marek Zarychta
Gerrit-Reviewer: Arne Schwabe <a=
rne-openvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2E=
sourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eo=
rg>

--PdYMBXpbZLc=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Marek Zarychta would like Arn=
e Schwabe to <strong>review</strong> this change=2E
</p><p><a href=3D"https=
://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2474?usp=3Demail">View Change</a></p>=
<pre class=3D"blocks" style=3D"font-family: monospace,monospace; white-spac=
e: pre-wrap;">Add --interface-table option<br><br>Add a FreeBSD-specific --=
interface-table option to specify the<br>FIB (routing table) to which the t=
unnel interface is assigned=2E<br><br>On FreeBSD, the table ID corresponds =
to the FIB number=2E To install<br>routes seamlessly in a non-default FIB, =
the tunnel interface must<br>belong to the same FIB=2E<br><br>Change-Id: I2=
8d8c43c6c343df6778236e7285826f033f103c2<br>---<br>M doc/man-sections/vpn-ne=
twork-options=2Erst<br>M src/openvpn/options=2Ec<br>M src/openvpn/tun=2Ec<b=
r>M src/openvpn/tun=2Eh<br>4 files changed, 44 insertions(+), 0 deletions(-=
)<br><br></pre><pre class=3D"blocks" style=3D"font-family: monospace,monosp=
ace; white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/op=
envpn refs/changes/74/2474/1</pre><pre style=3D"font-family: monospace,mono=
space; white-space: pre-wrap;"><span>diff --git a/doc/man-sections/vpn-netw=
ork-options=2Erst b/doc/man-sections/vpn-network-options=2Erst</span><br><s=
pan>index f282982=2E=2Ef78b9c8 100644</span><br><span>--- a/doc/man-section=
s/vpn-network-options=2Erst</span><br><span>+++ b/doc/man-sections/vpn-netw=
ork-options=2Erst</span><br><span>@@ -304,6 +304,14 @@</span><br><span>   w=
hich occasionally annoy more experienced users by triggering &quot;false</s=
pan><br><span>   positive&quot; warnings=2E</span><br><span> </span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+--ifconfig-table id</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+  Specify the FIB number to assig=
n to the tunnel interface=2E</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+  On FreeBSD, the table id corresponds to the FIB number=2E</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+  By default, the tunnel i=
nterface is assigned to the default</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+  FIB (0), regardless of the FIB OpenVPN runs in=2E</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+  (Supported on FreeBSD only, on other platfor=
ms this is a no-op)=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+</span><br><span> --lladdr address</span><br><span>   Specify the link l=
ayer address, more commonly known as the MAC address=2E</span><br><span>   =
Only applied to TAP devices=2E</span><br><span>diff --git a/src/openvpn/opt=
ions=2Ec b/src/openvpn/options=2Ec</span><br><span>index 68d8062=2E=2E0e9a6=
31 100644</span><br><span>--- a/src/openvpn/options=2Ec</span><br><span>+++=
 b/src/openvpn/options=2Ec</span><br><span>@@ -230,6 +230,10 @@</span><br><=
span>     &quot;--route-table table_id : Specify a custom routing table for=
 use with --route(-ipv6)=2E\n&quot;</span><br><span>     &quot;            =
               If not specified, the id of the default routing table will b=
e used=2E\n&quot;</span><br><span> #endif</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+#ifdef TARGET_FREEBSD</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    &quot;--ifconfig-table table_id : Configure the=
 TUN/TAP interface in the specified FIB=2E\n&quot;</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    &quot;                           If not =
specified, the default default FIB (0) will be used=2E\n&quot;</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><span>     &quo=
t;--route network [netmask] [gateway] [metric] :\n&quot;</span><br><span>  =
   &quot;                  Add route to routing table after connection\n&qu=
ot;</span><br><span>     &quot;                  is established=2E  Multipl=
e routes can be specified=2E\n&quot;</span><br><span>@@ -5005,6 +5009,16 @@=
</span><br><span>         goto err;</span><br><span> #endif</span><br><span=
>     }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    else if =
(streq(p[0], &quot;ifconfig-table&quot;) &amp;&amp; p[1] &amp;&amp; !p[2])<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+        VERIFY_PERMISSION(OPT_P_UP=
);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#ifdef TARGET_FRE=
EBSD</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        options=
-&gt;tuntap_options=2Eifconfig_table_id =3D positive_atoi(p[1], msglevel);<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+#else</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+        msg(msglevel, &quot;--ifco=
nfig-table not supported on this OS&quot;);</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+        goto err;</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+#endif</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    }</span><br><span>     else if (streq(p[0], &quot;shaper&quot;=
) &amp;&amp; p[1] &amp;&amp; !p[2])</span><br><span>     {</span><br><span>=
         VERIFY_PERMISSION(OPT_P_SHAPER);</span><br><span>diff --git a/src/=
openvpn/tun=2Ec b/src/openvpn/tun=2Ec</span><br><span>index d193a2a=2E=2E3d=
eaf19 100644</span><br><span>--- a/src/openvpn/tun=2Ec</span><br><span>+++ =
b/src/openvpn/tun=2Ec</span><br><span>@@ -1133,6 +1133,14 @@</span><br><spa=
n>     || defined(TARGET_FREEBSD) || defined(TARGET_DRAGONFLY)</span><br><s=
pan>     argv_printf(&amp;argv, &quot;%s %s inet6 %s/%d mtu %d up&quot;, IF=
CONFIG_PATH, ifname, ifconfig_ipv6_local,</span><br><span>                 =
tt-&gt;netbits_ipv6, tun_mtu);</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#if defi=
ned(TARGET_FREEBSD)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    if (tt-&gt;options=2Eifconfig_table_id !=3D NET_ROUTE_TABLE_DEFAULT)</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+        argv_printf_cat(&amp;argv, &=
quot;fib %d&quot;, tt-&gt;options=2Eifconfig_table_id);</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+#endif</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+</span><br><span>     argv_msg(M_INFO, &amp;argv);</span><br><span=
> </span><br><span>     openvpn_execve_check(&amp;argv, es, S_FATAL, &quot;=
generic BSD ifconfig inet6 failed&quot;);</span><br><span>@@ -1492,6 +1500,=
13 @@</span><br><span>                     tun_mtu);</span><br><span>     }=
</span><br><span> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+#=
if defined(TARGET_FREEBSD)</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    if (tt-&gt;options=2Eifconfig_table_id !=3D NET_ROUTE_TABLE_DEFA=
ULT)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+        argv_printf_cat(&amp;=
argv, &quot;fib %d&quot;, tt-&gt;options=2Eifconfig_table_id);</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+#endif</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+</span><br><span>     argv_msg(M_INFO, &amp;argv);</span><b=
r><span>     openvpn_execve_check(&amp;argv, es, S_FATAL, &quot;FreeBSD/Dra=
gonFly ifconfig failed&quot;);</span><br><span> </span><br><span>diff --git=
 a/src/openvpn/tun=2Eh b/src/openvpn/tun=2Eh</span><br><span>index d8680c6=
=2E=2Eee7318e 100644</span><br><span>--- a/src/openvpn/tun=2Eh</span><br><s=
pan>+++ b/src/openvpn/tun=2Eh</span><br><span>@@ -152,6 +152,13 @@</span><b=
r><span>     int txqueuelen;</span><br><span> };</span><br><span> </span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+#elif defined(TARGET_FREEBSD=
)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+struct tuntap_options</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    int ifconfig_table_id;</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+};</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+</span><br><span> #else  /* if defined(_WIN32) || defined(TARGE=
T_ANDROID) */</span><br><span> </span><br><span> struct tuntap_options</spa=
n><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/o=
penvpn/+/2474?usp=3Demail">change 2474</a>=2E To unsubscribe, or for help w=
riting mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settin=
gs?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=
=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://=
schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eop=
envpn=2Enet/c/openvpn/+/2474?usp=3Demail"/><meta itemprop=3D"name" content=
=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-Message=
Type: newchange </div>
<div style=3D"display:none"> Gerrit-Project: openvpn=
 </div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div styl=
e=3D"display:none"> Gerrit-Change-Id: I28d8c43c6c343df6778236e7285826f033f1=
03c2 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2474 </div>
=
<div style=3D"display:none"> Gerrit-PatchSet: 1 </div>
<div style=3D"displa=
y:none"> Gerrit-Owner: Marek Zarychta </div>
<div style=3D"display:none"> G=
errit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div=
 style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=
=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attenti=
on: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>

</body></html>
--PdYMBXpbZLc=--


--===============6199383041306372918==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============6199383041306372918==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============6199383041306372918==--

