Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6C4B606A31A
	for <openvpn-devel@archiver.kernel.org>; Sun, 27 Dec 2026 17:47:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=kDrGbeNq;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=M5jwPesK;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=l03Wexvl;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=EZ+9GB+U
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ECDNgz0JzCZge2Xeyff4MP68EY6tcWx4PTCcd9xJlxg=; b=kDrGbeNqVWOQnYpO1SZCsMwxy+
	rUSatcdh9Z8kK+sOH/V8VI7oJt2vgjUCNywgVufJCFai+Pj1s5mfaHhTz09IbW58k/PDC9e/4muUP
	1aXRtlo00gUuloT6oNjnZVLZoWLK5+Gy+NsyUqvuEI8CO2zarrpuOZlbPHMzO/HNBBq8=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xhsL7-000000005re-1IFq;
	Sun, 27 Dec 2026 17:47:25 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xhsL5-000000005rY-1VF2
 for openvpn-devel@lists.sourceforge.net;
 Sun, 27 Dec 2026 17:47:23 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=mhc14z4qU9iBcE27nf9i7Awmp0t3u1RLr1oaT74lLks=; b=M5jwPesK0MGPpG4kWiKDMl3ARf
 esDF2dQmzzfm57Vy3gA+hcfbpsYfe6PjBrQkir6yqjbHzOhFhlVF7+7yqWJ1aqUoqbrKnCLSyGOJ1
 L1DwrCSoVvu610kyOpZTrAcg34j4+WvKv5X17wV1/25T7JLEXWcrdb2Nod8qoOkMP9xk=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=mhc14z4qU9iBcE27nf9i7Awmp0t3u1RLr1oaT74lLks=; b=l03WexvldmwhjCeis5fTrtcS93
 F0z3hX3Hcwe5CG3cpFLjSaizOecEIPKqu1bUlFIr6Tbr//Q/Wv3qW9A++U8fluYObYJr+pzYF2v3O
 2xA2esk/GCH2LRUIA42r+73r24xRQjlj/0XXgm5vZNG114mBP81Y/uM3mzLoaOyRSjYw=;
Received: from mail-wr1-f43.google.com ([209.85.221.43])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xhsL4-000000001r2-1Mjx for openvpn-devel@lists.sourceforge.net;
 Sun, 27 Dec 2026 17:47:23 +0000
Received: by mail-wr1-f43.google.com with SMTP id
 ffacd0b85a97d-4f1579078b9so1541641f8f.1
 for <openvpn-devel@lists.sourceforge.net>;
 Sun, 27 Dec 2026 09:47:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798393636; x=1798998436; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=mhc14z4qU9iBcE27nf9i7Awmp0t3u1RLr1oaT74lLks=;
 b=EZ+9GB+UT20RSV91UTs6uGyZWkgCJygXyu5w86T1+kXP6V19puJfE1YF4HvpMbSt9d
 sgrHDMMtWGek2t36+kOxyTVdvQBusT7KSPm0zafDKLLB8sH/epzfIabQSbcbhPM+C/ey
 Y5eaVXHHxW2feaPCM6zEF/BYT5KNlYwCPelBNPVfZkur6wEor2FmNTRZzvWItnsiI/+f
 PF0lbJyWO+pgte9VLTUZAYfXD7K0W2qo6dFY0k7m1c7P5d6RyFzMcq2EtsDRm3DND88u
 2gvgbu8oRYBSNVHEiZSJ/+WK/m+A5SIfMT5P/p4WvD1Z1GcnZaAyxwOcjHIuIOLwCS9s
 yurw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798393636; x=1798998436;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=mhc14z4qU9iBcE27nf9i7Awmp0t3u1RLr1oaT74lLks=;
 b=ZqiR73eMhlColNA0bzfZf1MY3yLaGXH9gFdnS5YJhMzAOPrSjwNW/hTTqMcMWOtFvF
 KqYb5Ro40TUNxIa3hpL9OpEbb1QWUesKqaMMRv5GwZVHeCW7IALICtfC7Mhqd6QYVCzx
 3m1hCwpylS5FjYQB717pqpe3ayqxKTxuy6vJ+Ip/2gcmfIEPu/uG46FffvegdCK3dAbW
 LnFph3m6dZk4ywS6tCCVe1W45vx3aJtgzpPkyh8kbUm47IgsiyehUrVTu2o/DFA6sGAI
 9qRUQkzQwNEUg0AZ+2126b5ou23PQgpB6RPoBiaL3SgJhCiAuZBGz7BTBT7RIaYiwIBl
 pCrQ==
X-Gm-Message-State: AB4q+uGmG0kgPAFc/625077dEbfpKz5oAxZZ5KWaJ9XV2Fg/+Gtrfw4y
 iBsaEjLn5L1DckKzs+X/656UkgSZEwZHnT499m2IzrEeN7qVprsT1bZ+uvRUcPh9jHiOgARLT9V
 irb/y9kRQgiSSEmS8BFjONg1AkpWLzL6j2EDvWWpddGb+/HFr1nzjxZE+1zSdUFmOt8pQ
X-Gm-Gg: AZFdTZftA3PDMA1QA/ztrdk20ig5wWg7Xq0NhbXvZP/qfCEN6n3GLtSvkZp0YWroFX6
 pLUXmN3U5L22sgtvbvw8dS7Zw6xuKBIUTjXXMzOqdAzo2vp9U7KTlaTTEMLABYQ3mEmHrS4SA7J
 uURpyxHpx+ZEOwZS9M5gmiPrqkW+/UjMu5/gWx3jbwRiHwLoEvJtVPIKDxPhlvnM3qe9/rLRRAS
 yNYZDDSeyPt3fNlaMHjQCJ4urXTqSBuHBr9LfJMaQwLhp4yXBv+Wql8RBoeexivFAHn0AxX4mLP
 vvgLFDTIszTztbQijDnnbqFesSd5rQTnn4qopwJCZjrIAs5Re7lfudX03QWOVa+ShMg5eup23Fp
 pwRzTBU2o0RFbs0Xpgdjro/cP4VU0SqWtLOYIxnMXU5nxK7aSC6TOOlaVEPxrGtweMVpOItXU6m
 svTe8IoVKyK7+Hc2lsBmTL7kdSA0XbTug5pWQaPuO+0j6toBAWx5b9TN5gZUoTvMQpI6pCBtzhK
 z+hvhmH8WAw2q05FSTjQ4nbuPssSxabHuW+gLVr7oVIq1Sgc2pdJcYGcnHzKuw+1yvpO4bfZdSa
 +6qO4Kha1tbtGbLs2Xh1ZCvxAdYEHDkHRChCAEBCp/yYRA+Q0sx+yf1Yl2faVxQvZ/Gysxjy4c2
 2xPibsNwvW+s9roi8anNYBKl9K8XVX496zCYhMBs6QNDdc5UtiCxGRvcW1XEdI0WD/grGHMQVQb
 2NFPyOCN/IWSPHagv3cZsJRQD8CvleuckYgTw/xg==
X-Received: by 2002:a5d:584f:0:b0:4ef:d1e5:4a3f with SMTP id
 ffacd0b85a97d-4f00dc0262dmr27897171f8f.28.1798393635533; 
 Sun, 27 Dec 2026 09:47:15 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eff9fd21dasm39555697f8f.47.2026.12.27.09.47.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 27 Dec 2026 09:47:15 -0800 (PST)
X-Google-Original-From: "Marek Zarychta (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sun, 27 Dec 2026 17:47:14 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 6
X-Gerrit-Change-Id: I28d8c43c6c343df6778236e7285826f033f103c2
X-Gerrit-Change-Number: 2474
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2474?usp=email>
X-Gerrit-Commit: 8920d674592d9b404c56a8f2c6487814dde0d1b6
In-Reply-To: <gerrit.1798135342000.I28d8c43c6c343df6778236e7285826f033f103c2@gerrit.openvpn.net>
References: <gerrit.1798135342000.I28d8c43c6c343df6778236e7285826f033f103c2@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4MTM1MzQyMDAwLkkyOGQ4YzQzYzZjMzQzZGY2Nzc4MjM2ZTcyODU4MjZmMDMzZjEwM2MyQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <6b5fc82e475649bb720c214074b75cfd30383889-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xhsL4-000000001r2-1Mjx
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
Content-Type: multipart/mixed; boundary="===============1162158785868337254=="
X-Spam-Status: No, score=-9.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1162158785868337254==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="FJuB65WUQOg="; charset=UTF-8

--FJuB65WUQOg=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Gert Doering=2E

Hello =
Arne Schwabe, Gert Doering, 

I'd like you to reexamine a change=2E Please =
visit

    https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2474?usp=3Demail

to =
look at the new patch set (#6)=2E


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
4 files changed, 48 insertions(+), 0 dele=
tions(-)


  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/chang=
es/74/2474/6

diff --git a/doc/man-sections/vpn-network-options=2Erst b/doc=
/man-sections/vpn-network-options=2Erst
index f282982=2E=2E685b159 100644
-=
-- a/doc/man-sections/vpn-network-options=2Erst
+++ b/doc/man-sections/vpn-=
network-options=2Erst
@@ -304,6 +304,15 @@
   which occasionally annoy more=
 experienced users by triggering "false
   positive" warnings=2E
 
+--ifcon=
fig-table id
+  Specify the table (FIB) number to assign the tunnel interfa=
ce to=2E
+
+  If not set, the tunnel interface table assignment will be lef=
t to the
+  operating system, and by default FIB 0 will be assigned, regard=
less of
+  which FIB the OpenVPN process runs in=2E
+
+  (Supported on Free=
BSD only, on other platforms this is a no-op)=2E
+
 --lladdr address
   Spe=
cify the link layer address, more commonly known as the MAC address=2E
   O=
nly applied to TAP devices=2E
diff --git a/src/openvpn/options=2Ec b/src/op=
envpn/options=2Ec
index fb71d92=2E=2Eef131de 100644
--- a/src/openvpn/optio=
ns=2Ec
+++ b/src/openvpn/options=2Ec
@@ -230,6 +230,10 @@
     "--route-tab=
le table_id : Specify a custom routing table for use with --route(-ipv6)=2E=
\n"
     "                           If not specified, the id of the defaul=
t routing table will be used=2E\n"
 #endif
+#ifdef TARGET_FREEBSD
+    "--i=
fconfig-table table_id : Configure the TUN/TAP interface in the specified F=
IB=2E\n"
+    "                           If not specified, the default FIB=
 (0) will be used=2E\n"
+#endif
     "--route network [netmask] [gateway] [=
metric] :\n"
     "                  Add route to routing table after conne=
ction\n"
     "                  is established=2E  Multiple routes can be =
specified=2E\n"
@@ -845,6 +849,9 @@
 #ifdef ENABLE_FEATURE_TUN_PERSIST
    =
 o->persist_mode =3D 1;
 #endif
+#ifdef TARGET_FREEBSD
+    o->tuntap_optio=
ns=2Eifconfig_table_id =3D NET_ROUTE_TABLE_DEFAULT;
+#endif
 #ifdef _WIN32
=
 #if 0
     o->tuntap_options=2Eip_win32_type =3D IPW32_SET_ADAPTIVE;
@@ -5=
005,6 +5012,16 @@
         goto err;
 #endif
     }
+    else if (streq(p[0=
], "ifconfig-table") && p[1] && !p[2])
+    {
+        VERIFY_PERMISSION(OP=
T_P_UP);
+#ifdef TARGET_FREEBSD
+        options->tuntap_options=2Eifconfig=
_table_id =3D positive_atoi(p[1], msglevel);
+#else
+        msg(msglevel, =
"--ifconfig-table not supported on this OS");
+        goto err;
+#endif
+ =
   }
     else if (streq(p[0], "shaper") && p[1] && !p[2])
     {
         =
VERIFY_PERMISSION(OPT_P_SHAPER);
diff --git a/src/openvpn/tun=2Ec b/src/ope=
nvpn/tun=2Ec
index d193a2a=2E=2E3deaf19 100644
--- a/src/openvpn/tun=2Ec
++=
+ b/src/openvpn/tun=2Ec
@@ -1133,6 +1133,14 @@
     || defined(TARGET_FREEB=
SD) || defined(TARGET_DRAGONFLY)
     argv_printf(&argv, "%s %s inet6 %s/%d=
 mtu %d up", IFCONFIG_PATH, ifname, ifconfig_ipv6_local,
                 t=
t->netbits_ipv6, tun_mtu);
+
+#if defined(TARGET_FREEBSD)
+    if (tt->opti=
ons=2Eifconfig_table_id !=3D NET_ROUTE_TABLE_DEFAULT)
+    {
+        argv_=
printf_cat(&argv, "fib %d", tt->options=2Eifconfig_table_id);
+    }
+#endi=
f
+
     argv_msg(M_INFO, &argv);
 
     openvpn_execve_check(&argv, es, S_=
FATAL, "generic BSD ifconfig inet6 failed");
@@ -1492,6 +1500,13 @@
       =
              tun_mtu);
     }
 
+#if defined(TARGET_FREEBSD)
+    if (tt->=
options=2Eifconfig_table_id !=3D NET_ROUTE_TABLE_DEFAULT)
+    {
+        a=
rgv_printf_cat(&argv, "fib %d", tt->options=2Eifconfig_table_id);
+    }
+#=
endif
+
     argv_msg(M_INFO, &argv);
     openvpn_execve_check(&argv, es, =
S_FATAL, "FreeBSD/DragonFly ifconfig failed");
 
diff --git a/src/openvpn/t=
un=2Eh b/src/openvpn/tun=2Eh
index d8680c6=2E=2Eee7318e 100644
--- a/src/op=
envpn/tun=2Eh
+++ b/src/openvpn/tun=2Eh
@@ -152,6 +152,13 @@
     int txque=
uelen;
 };
 
+#elif defined(TARGET_FREEBSD)
+
+struct tuntap_options
+{
+  =
  int ifconfig_table_id;
+};
+
 #else  /* if defined(_WIN32) || defined(TAR=
GET_ANDROID) */
 
 struct tuntap_options

-- 
To view, visit https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2474?usp=3Demail
To unsubscribe, or for help w=
riting mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Dem=
ail

Gerrit-MessageType: newpatchset
Gerrit-Project: openvpn
Gerrit-Branch:=
 master
Gerrit-Change-Id: I28d8c43c6c343df6778236e7285826f033f103c2
Gerrit-=
Change-Number: 2474
Gerrit-PatchSet: 6
Gerrit-Owner: Marek Zarychta <zarych=
tam@plan-b=2Epwste=2Eedu=2Epl>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@=
rfc2549=2Eorg>
Gerrit-Reviewer: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerr=
it-Reviewer: Marek Zarychta <zarychtam@plan-b=2Epwste=2Eedu=2Epl>
Gerrit-CC=
: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention:=
 Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Attention: Gert Doering <=
gert@greenie=2Emuc=2Ede>

--FJuB65WUQOg=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Gert Doering=2E </p>
<p>Marek Zarychta =
<strong>uploaded patch set #6</strong> to this change=2E</p><p><a href=3D"h=
ttps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2474?usp=3Demail">View Change</a>=
</p><pre class=3D"blocks" style=3D"font-family: monospace,monospace; white-=
space: pre-wrap;">Add --ifconfig-table option<br><br>Add a FreeBSD-specific=
 --ifconfig-table option to specify the<br>FIB (routing table) to which the=
 tunnel interface is assigned=2E<br><br>On FreeBSD, the table ID correspond=
s to the FIB number=2E To install<br>routes seamlessly in a non-default FIB=
, the tunnel interface must<br>belong to the same FIB=2E<br><br>Change-Id: =
I28d8c43c6c343df6778236e7285826f033f103c2<br>---<br>M doc/man-sections/vpn-=
network-options=2Erst<br>M src/openvpn/options=2Ec<br>M src/openvpn/tun=2Ec=
<br>M src/openvpn/tun=2Eh<br>4 files changed, 48 insertions(+), 0 deletions=
(-)<br><br></pre><pre class=3D"blocks" style=3D"font-family: monospace,mono=
space; white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/=
openvpn refs/changes/74/2474/6</pre><pre style=3D"font-family: monospace,mo=
nospace; white-space: pre-wrap;"><span>diff --git a/doc/man-sections/vpn-ne=
twork-options=2Erst b/doc/man-sections/vpn-network-options=2Erst</span><br>=
<span>index f282982=2E=2E685b159 100644</span><br><span>--- a/doc/man-secti=
ons/vpn-network-options=2Erst</span><br><span>+++ b/doc/man-sections/vpn-ne=
twork-options=2Erst</span><br><span>@@ -304,6 +304,15 @@</span><br><span>  =
 which occasionally annoy more experienced users by triggering &quot;false<=
/span><br><span>   positive&quot; warnings=2E</span><br><span> </span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+--ifconfig-table id</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+  Specify the table (FIB) numbe=
r to assign the tunnel interface to=2E</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
  If not set, the tunnel interface table assignment will be left to the</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+  operating system, and=
 by default FIB 0 will be assigned, regardless of</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+  which FIB the OpenVPN process runs in=2E</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+  (Supported on FreeBSD only, on other pl=
atforms this is a no-op)=2E</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+</span><br><span> --lladdr address</span><br><span>   Specify the l=
ink layer address, more commonly known as the MAC address=2E</span><br><spa=
n>   Only applied to TAP devices=2E</span><br><span>diff --git a/src/openvp=
n/options=2Ec b/src/openvpn/options=2Ec</span><br><span>index fb71d92=2E=2E=
ef131de 100644</span><br><span>--- a/src/openvpn/options=2Ec</span><br><spa=
n>+++ b/src/openvpn/options=2Ec</span><br><span>@@ -230,6 +230,10 @@</span>=
<br><span>     &quot;--route-table table_id : Specify a custom routing tabl=
e for use with --route(-ipv6)=2E\n&quot;</span><br><span>     &quot;       =
                    If not specified, the id of the default routing table w=
ill be used=2E\n&quot;</span><br><span> #endif</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+#ifdef TARGET_FREEBSD</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    &quot;--ifconfig-table table_id : Configur=
e the TUN/TAP interface in the specified FIB=2E\n&quot;</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    &quot;                           If=
 not specified, the default FIB (0) will be used=2E\n&quot;</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><span>     &quot;-=
-route network [netmask] [gateway] [metric] :\n&quot;</span><br><span>     =
&quot;                  Add route to routing table after connection\n&quot;=
</span><br><span>     &quot;                  is established=2E  Multiple r=
outes can be specified=2E\n&quot;</span><br><span>@@ -845,6 +849,9 @@</span=
><br><span> #ifdef ENABLE_FEATURE_TUN_PERSIST</span><br><span>     o-&gt;pe=
rsist_mode =3D 1;</span><br><span> #endif</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+#ifdef TARGET_FREEBSD</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    o-&gt;tuntap_options=2Eifconfig_table_id =3D NE=
T_ROUTE_TABLE_DEFAULT;</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+#endif</span><br><span> #ifdef _WIN32</span><br><span> #if 0</span><br><=
span>     o-&gt;tuntap_options=2Eip_win32_type =3D IPW32_SET_ADAPTIVE;</spa=
n><br><span>@@ -5005,6 +5012,16 @@</span><br><span>         goto err;</span=
><br><span> #endif</span><br><span>     }</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    else if (streq(p[0], &quot;ifconfig-table&quot;) =
&amp;&amp; p[1] &amp;&amp; !p[2])</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
        VERIFY_PERMISSION(OPT_P_UP);</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+#ifdef TARGET_FREEBSD</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+        options-&gt;tuntap_options=2Eifconfig_table_id =
=3D positive_atoi(p[1], msglevel);</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+#else</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+        msg(msglevel, &quot;--ifconfig-table not supported on this OS&quot=
;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        goto err=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span>     else=
 if (streq(p[0], &quot;shaper&quot;) &amp;&amp; p[1] &amp;&amp; !p[2])</spa=
n><br><span>     {</span><br><span>         VERIFY_PERMISSION(OPT_P_SHAPER)=
;</span><br><span>diff --git a/src/openvpn/tun=2Ec b/src/openvpn/tun=2Ec</s=
pan><br><span>index d193a2a=2E=2E3deaf19 100644</span><br><span>--- a/src/o=
penvpn/tun=2Ec</span><br><span>+++ b/src/openvpn/tun=2Ec</span><br><span>@@=
 -1133,6 +1133,14 @@</span><br><span>     || defined(TARGET_FREEBSD) || def=
ined(TARGET_DRAGONFLY)</span><br><span>     argv_printf(&amp;argv, &quot;%s=
 %s inet6 %s/%d mtu %d up&quot;, IFCONFIG_PATH, ifname, ifconfig_ipv6_local=
,</span><br><span>                 tt-&gt;netbits_ipv6, tun_mtu);</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+#if defined(TARGET_FREEBSD)</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    if (tt-&gt;options=2Eifconfig_table_=
id !=3D NET_ROUTE_TABLE_DEFAULT)</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
       argv_printf_cat(&amp;argv, &quot;fib %d&quot;, tt-&gt;options=2Eifco=
nfig_table_id);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span>     argv_msg(=
M_INFO, &amp;argv);</span><br><span> </span><br><span>     openvpn_execve_c=
heck(&amp;argv, es, S_FATAL, &quot;generic BSD ifconfig inet6 failed&quot;)=
;</span><br><span>@@ -1492,6 +1500,13 @@</span><br><span>                  =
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
tchSet: 6 </div>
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
--FJuB65WUQOg=--


--===============1162158785868337254==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============1162158785868337254==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============1162158785868337254==--

