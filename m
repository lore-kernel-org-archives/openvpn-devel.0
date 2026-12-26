Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B090606A31A
	for <openvpn-devel@archiver.kernel.org>; Sat, 26 Dec 2026 07:41:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=ap4gWYJ3;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=b5+qFLiM;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Bt5omvv0;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=Gm5oChOi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=NBfuTexqmH7dAmZT0x9mWVkPoqqpAcozPgsy9/h0TJ4=; b=ap4gWYJ3ytDPL9KamzrLhXaP85
	fcLdLODdVh1NvIvTdvxUVn5yI4FPBAr0V/ste+O+y1/KOO/eVldZwyIfiIdaZRzH+xbNWt6IwMBfK
	VvQak9rmyVzmXbfFwV7KC4gC7y4iS71YqGjQfGey40BluIK7HETTFtD8AJWiBWms0xq0=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xhMPC-000000000La-0mM3;
	Sat, 26 Dec 2026 07:41:30 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xhMPA-000000000LS-2KP3
 for openvpn-devel@lists.sourceforge.net;
 Sat, 26 Dec 2026 07:41:28 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=GHajwR85CJAaGP7D7LKEEWN1CYDiOogt5XFmivI6tD0=; b=b5+qFLiMo7tJDwXR9r2OyeE3e0
 EjdFngADzafN+Ag3Wv3B9vVXcN2ATn+/K4lmhNlcQw6PrVclCF1WsrCOCP19QNTW4CoW0AbImNz9X
 CObFd5+ysvLELxDDOlaw5OycHFvAnkz99ns4oHaEaOO+Pak4Y0WR2vq4fwYAr+DqOGck=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=GHajwR85CJAaGP7D7LKEEWN1CYDiOogt5XFmivI6tD0=; b=Bt5omvv0oFW5xjr59v3E9YV+qd
 ll2NWFGK1Pzr6difbd+JyYFIR6vghimiSaa2J+Z9Vvx4+cmq882uFO5MbeNd1Ut2JDZTd2o2AQmc/
 Wd864fzTFyZQm1sjHajgidfYfz9N0E3FUyw2N9Ueq3QUakTEVI7E7nj6SfG91PREkPgY=;
Received: from mail-wr1-f50.google.com ([209.85.221.50])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xhMP8-0000000029m-3yAX for openvpn-devel@lists.sourceforge.net;
 Sat, 26 Dec 2026 07:41:28 +0000
Received: by mail-wr1-f50.google.com with SMTP id
 ffacd0b85a97d-4f156d4b91cso630293f8f.3
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 25 Dec 2026 23:41:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798270880; x=1798875680; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=GHajwR85CJAaGP7D7LKEEWN1CYDiOogt5XFmivI6tD0=;
 b=Gm5oChOiKjSBvWro7hRx+YbRHI20vVvqj9Jh+LY0SCIufsIeK9Hh0EZL4JzVqoZXy4
 IXY5Xw4mtwaO+mhsjtlnPgadzxst27NIdnaF3d/4iECNu6ZxlzuyCJC9x888RQLwhoyZ
 SLYZvlMGdHiUkX0tEhqX3v1eq4F2zVZyy8OGDvj7kR9XBMT1QE2mjwD5rHJB75Ta82yR
 1QoANtHMGmG+srgu3nGER0Bw1V4zOpmUg2Mq5oivKtSOQK6GeDfXfYDd1uGgxP4an93O
 5HkDEzVQCbZDvtyBqpV+E51k+gNBJy1TgJqAb8AzHYyjIGzj5LJVa2g0Ksm7LWoITKrw
 ZI3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798270880; x=1798875680;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=GHajwR85CJAaGP7D7LKEEWN1CYDiOogt5XFmivI6tD0=;
 b=TAGd2u/YwgE8RJjUiS+ofKcPh9DuX9QtsQn/+JX5TEB4GPMvXjXXGesJE5YG3m48GF
 UwjYJ46Zwvucv4xRo/H1O2httVZUy3ndcdRylrhrqSqv5W2MSsp8YYT3SwLDJ1/0dA4u
 5nNgtmj9suRwBsYrtCFatZvmKetOgtBiJkIqFsnkpPn6Ka+LY80Ls0F171rrgZCkSRC6
 2uG2NYcmwFDfcLRhBYMIIHhhBXWIzPzYGJLlAwfwduIL391HoDGI5ltIBDKiyF3lzZwc
 sw2BodKoOPlMB47pBEXfZvFfIxaanVaup7QjFKbR0MwGrP2V2jjAVk0gypTIQCtoHseA
 vmyQ==
X-Gm-Message-State: AB4q+uFZ462Qq9WDfll/rizNXVx6xqW+deAUJiFXX/eHgBGUqjMyvTh6
 UAjtQZnid3mezi9KVcivZiHPuVtg/BO7tzuWD+Q90Ld9QiK4SteNmYTHriq8D7WkQtHVmvAT0ZP
 dZkvVuKNFfDTMnRqB4ioiyv46We8zJpeNTwXztUNd5bFdKrx6HDyt7QPN9MaRLx8zohfb
X-Gm-Gg: AZFdTZfbf1Ygq27ELktHhdBJPU++28c/BWDt2y5pfv3Z+IRqdUVljZhtmp6wojIwYvO
 NFKiRhazR8qgkwOil+7wNbyMSrwRVMwM3NYyoV9QgMTzpXDG7Zf+Iakt79AptBWSPe2pItqOeYh
 DFjr9uRh/lrQW2Uau3fXsG3sU1ar/YFPoccgBoXUEuRrbCqtEEvAev12UfiDgItbmpPC2twbs96
 HnN/nXfEJ8iO1Uz25ZJ60sC5nPiNkImWXiQvbbqiLM63Q/LssYvg1s7lhGV+Tf6IeF/nJiBFgM7
 WNkg+ChkNO6PdBrIQMpcxNHFkwtRugX2FECHwOPMJzkJeK1whQy1UrdFDP2m/V/YmvvzB2Hd95f
 YitcXIoiG3ATqhpnCmN7kFKkOH49t6WTSrpXXbJxuu+9YCN8v368jpcrRs8PbCnsMqCLsnzRvLb
 PgI/5OtgCTdvFXSJy2X8GvSr0CbqJKC/SAyhghYeGEDaXSpTRLeIX2S+12Mu7iel2tOr4zUXgyy
 pNkD4bQvk18nvgV9jJPF4+AfnzWLbZv6MKwDzrlvejVpSsstK0+dIsdOcAq94scgaZVte/tFhaV
 iS8EyCD9FY3xnVYdLaTM0zQU5K7ebJX+Elw2PVtq7xRCnjlG2TPp7/NFiPkO/9DjdLi2RU0YPJg
 sfZfKovukWlc6H78PbE5BmML6O+6EY4INxBLmqcj2lgghL82k5MDfYIWuVvYWTEfAgxOqsMdTLf
 ZU2Bm0KUEkg+j48TEpuOXRFDqTLAwUD/9frLnDNQ==
X-Received: by 2002:a05:600c:1d07:b0:4bc:2bfe:978c with SMTP id
 5b1f17b1804b1-4bdcf8e3456mr228274225e9.26.1798270879796; 
 Fri, 25 Dec 2026 23:41:19 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb95c42e5sm373658815e9.10.2026.12.25.23.41.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Dec 2026 23:41:19 -0800 (PST)
X-Google-Original-From: "Marek Zarychta (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sat, 26 Dec 2026 07:41:18 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 4
X-Gerrit-Change-Id: I28d8c43c6c343df6778236e7285826f033f103c2
X-Gerrit-Change-Number: 2474
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2474?usp=email>
X-Gerrit-Commit: 1a42ab9d9b90e32c2f658098083093577671f753
In-Reply-To: <gerrit.1798135342000.I28d8c43c6c343df6778236e7285826f033f103c2@gerrit.openvpn.net>
References: <gerrit.1798135342000.I28d8c43c6c343df6778236e7285826f033f103c2@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4MTM1MzQyMDAwLkkyOGQ4YzQzYzZjMzQzZGY2Nzc4MjM2ZTcyODU4MjZmMDMzZjEwM2MyQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <a6d4fbb3208efcbbfdf9fb07eef910f494d38167-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xhMP8-0000000029m-3yAX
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
Content-Type: multipart/mixed; boundary="===============0684272618333592965=="
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============0684272618333592965==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="zq0Ad4YCZqM="; charset=UTF-8

--zq0Ad4YCZqM=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Gert Doering=2E

Hello =
Arne Schwabe, Gert Doering, 

I'd like you to reexamine a change=2E Please =
visit

    https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2474?usp=3Demail

to =
look at the new patch set (#4)=2E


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
4 files changed, 47 insertions(+), 0 dele=
tions(-)


  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/chang=
es/74/2474/4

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
68d8062=2E=2Ecf8e1ed 100644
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
                  If not specified, the default FIB (0) will be used=2E\n"
=
+#endif
     "--route network [netmask] [gateway] [metric] :\n"
     "     =
             Add route to routing table after connection\n"
     "         =
         is established=2E  Multiple routes can be specified=2E\n"
@@ -845,=
6 +849,9 @@
 #ifdef ENABLE_FEATURE_TUN_PERSIST
     o->persist_mode =3D 1;
=
 #endif
+#ifdef TARGET_FREEBSD
+    o->tuntap_options=2Eifconfig_table_id =
=3D NET_ROUTE_TABLE_DEFAULT;
+#endif
 #ifdef _WIN32
 #if 0
     o->tuntap_o=
ptions=2Eip_win32_type =3D IPW32_SET_ADAPTIVE;
@@ -5005,6 +5012,16 @@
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
: newpatchset
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-I=
d: I28d8c43c6c343df6778236e7285826f033f103c2
Gerrit-Change-Number: 2474
Ger=
rit-PatchSet: 4
Gerrit-Owner: Marek Zarychta <zarychtam@plan-b=2Epwste=2Eed=
u=2Epl>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-R=
eviewer: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit-Reviewer: Marek Zary=
chta <zarychtam@plan-b=2Epwste=2Eedu=2Epl>
Gerrit-CC: openvpn-devel <openvp=
n-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-ope=
nvpn@rfc2549=2Eorg>
Gerrit-Attention: Gert Doering <gert@greenie=2Emuc=2Ede=
>

--zq0Ad4YCZqM=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Gert Doering=2E </p>
<p>Marek Zarychta =
<strong>uploaded patch set #4</strong> to this change=2E</p><p><a href=3D"h=
ttps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2474?usp=3Demail">View Change</a>=
</p><pre class=3D"blocks" style=3D"font-family: monospace,monospace; white-=
space: pre-wrap;">Add --ifconfig-table option<br><br>Add a FreeBSD-specific=
 --ifconfig-table option to specify the<br>FIB (routing table) to which the=
 tunnel interface is assigned=2E<br><br>On FreeBSD, the table ID correspond=
s to the FIB number=2E To install<br>routes seamlessly in a non-default FIB=
, the tunnel interface must<br>belong to the same FIB=2E<br><br>Change-Id: =
I28d8c43c6c343df6778236e7285826f033f103c2<br>---<br>M doc/man-sections/vpn-=
network-options=2Erst<br>M src/openvpn/options=2Ec<br>M src/openvpn/tun=2Ec=
<br>M src/openvpn/tun=2Eh<br>4 files changed, 47 insertions(+), 0 deletions=
(-)<br><br></pre><pre class=3D"blocks" style=3D"font-family: monospace,mono=
space; white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/=
openvpn refs/changes/74/2474/4</pre><pre style=3D"font-family: monospace,mo=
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
ptions=2Ec b/src/openvpn/options=2Ec</span><br><span>index 68d8062=2E=2Ecf8=
e1ed 100644</span><br><span>--- a/src/openvpn/options=2Ec</span><br><span>+=
++ b/src/openvpn/options=2Ec</span><br><span>@@ -230,6 +230,10 @@</span><br=
><span>     &quot;--route-table table_id : Specify a custom routing table f=
or use with --route(-ipv6)=2E\n&quot;</span><br><span>     &quot;          =
                 If not specified, the id of the default routing table will=
 be used=2E\n&quot;</span><br><span> #endif</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+#ifdef TARGET_FREEBSD</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    &quot;--ifconfig-table table_id : Configure t=
he TUN/TAP interface in the specified FIB=2E\n&quot;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    &quot;                           If n=
ot specified, the default FIB (0) will be used=2E\n&quot;</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><span>     &quot;--r=
oute network [netmask] [gateway] [metric] :\n&quot;</span><br><span>     &q=
uot;                  Add route to routing table after connection\n&quot;</=
span><br><span>     &quot;                  is established=2E  Multiple rou=
tes can be specified=2E\n&quot;</span><br><span>@@ -845,6 +849,9 @@</span><=
br><span> #ifdef ENABLE_FEATURE_TUN_PERSIST</span><br><span>     o-&gt;pers=
ist_mode =3D 1;</span><br><span> #endif</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+#ifdef TARGET_FREEBSD</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    o-&gt;tuntap_options=2Eifconfig_table_id =3D NET_=
ROUTE_TABLE_DEFAULT;</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+#endif</span><br><span> #ifdef _WIN32</span><br><span> #if 0</span><br><sp=
an>     o-&gt;tuntap_options=2Eip_win32_type =3D IPW32_SET_ADAPTIVE;</span>=
<br><span>@@ -5005,6 +5012,16 @@</span><br><span>         goto err;</span><=
br><span> #endif</span><br><span>     }</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    else if (streq(p[0], &quot;ifconfig-table&quot;) &a=
mp;&amp; p[1] &amp;&amp; !p[2])</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
      VERIFY_PERMISSION(OPT_P_UP);</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+#ifdef TARGET_FREEBSD</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+        options-&gt;tuntap_options=2Eifconfig_table_id =3D=
 positive_atoi(p[1], msglevel);</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+#else</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
      msg(msglevel, &quot;--ifconfig-table not supported on this OS&quot;);=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        goto err;</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span>     else if=
 (streq(p[0], &quot;shaper&quot;) &amp;&amp; p[1] &amp;&amp; !p[2])</span><=
br><span>     {</span><br><span>         VERIFY_PERMISSION(OPT_P_SHAPER);</=
span><br><span>diff --git a/src/openvpn/tun=2Ec b/src/openvpn/tun=2Ec</span=
><br><span>index d193a2a=2E=2E3deaf19 100644</span><br><span>--- a/src/open=
vpn/tun=2Ec</span><br><span>+++ b/src/openvpn/tun=2Ec</span><br><span>@@ -1=
133,6 +1133,14 @@</span><br><span>     || defined(TARGET_FREEBSD) || define=
d(TARGET_DRAGONFLY)</span><br><span>     argv_printf(&amp;argv, &quot;%s %s=
 inet6 %s/%d mtu %d up&quot;, IFCONFIG_PATH, ifname, ifconfig_ipv6_local,</=
span><br><span>                 tt-&gt;netbits_ipv6, tun_mtu);</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+#if defined(TARGET_FREEBSD)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    if (tt-&gt;options=2Eifconfig_table_i=
d !=3D NET_ROUTE_TABLE_DEFAULT)</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
      argv_printf_cat(&amp;argv, &quot;fib %d&quot;, tt-&gt;options=2Eifcon=
fig_table_id);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+</span><br><span>     argv_msg(M=
_INFO, &amp;argv);</span><br><span> </span><br><span>     openvpn_execve_ch=
eck(&amp;argv, es, S_FATAL, &quot;generic BSD ifconfig inet6 failed&quot;);=
</span><br><span>@@ -1492,6 +1500,13 @@</span><br><span>                   =
  tun_mtu);</span><br><span>     }</span><br><span> </span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+#if defined(TARGET_FREEBSD)</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    if (tt-&gt;options=2Eifconfig=
_table_id !=3D NET_ROUTE_TABLE_DEFAULT)</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+        argv_printf_cat(&amp;argv, &quot;fib %d&quot;, tt-&gt;options=
=2Eifconfig_table_id);</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#endif</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span>     ar=
gv_msg(M_INFO, &amp;argv);</span><br><span>     openvpn_execve_check(&amp;a=
rgv, es, S_FATAL, &quot;FreeBSD/DragonFly ifconfig failed&quot;);</span><br=
><span> </span><br><span>diff --git a/src/openvpn/tun=2Eh b/src/openvpn/tun=
=2Eh</span><br><span>index d8680c6=2E=2Eee7318e 100644</span><br><span>--- =
a/src/openvpn/tun=2Eh</span><br><span>+++ b/src/openvpn/tun=2Eh</span><br><=
span>@@ -152,6 +152,13 @@</span><br><span>     int txqueuelen;</span><br><s=
pan> };</span><br><span> </span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+#elif defined(TARGET_FREEBSD)</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+str=
uct tuntap_options</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    int ifconfig_ta=
ble_id;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+};</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span> #else  /* i=
f defined(_WIN32) || defined(TARGET_ANDROID) */</span><br><span> </span><br=
><span> struct tuntap_options</span><br></pre><p>To view, visit <a href=3D"=
https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2474?usp=3Demail">change 2474</a=
>=2E To unsubscribe, or for help writing mail filters, visit <a href=3D"htt=
ps://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div i=
temscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemp=
rop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=
=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2474?usp=3Demai=
l"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<div sty=
le=3D"display:none"> Gerrit-MessageType: newpatchset </div>
<div style=3D"d=
isplay:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> G=
errit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: =
I28d8c43c6c343df6778236e7285826f033f103c2 </div>
<div style=3D"display:none=
"> Gerrit-Change-Number: 2474 </div>
<div style=3D"display:none"> Gerrit-Pa=
tchSet: 4 </div>
<div style=3D"display:none"> Gerrit-Owner: Marek Zarychta =
&lt;zarychtam@plan-b=2Epwste=2Eedu=2Epl&gt; </div>
<div style=3D"display:no=
ne"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div=
>
<div style=3D"display:none"> Gerrit-Reviewer: Gert Doering &lt;gert@green=
ie=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Mare=
k Zarychta &lt;zarychtam@plan-b=2Epwste=2Eedu=2Epl&gt; </div>
<div style=3D=
"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourcefo=
rge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne Sc=
hwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"=
> Gerrit-Attention: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div>

</=
body></html>
--zq0Ad4YCZqM=--


--===============0684272618333592965==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============0684272618333592965==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============0684272618333592965==--

