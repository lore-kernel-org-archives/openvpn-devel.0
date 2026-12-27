Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3D9F606A31A
	for <openvpn-devel@archiver.kernel.org>; Sun, 27 Dec 2026 17:22:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=E7XzfQ3x;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=POURn+pg;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=IrI25vVH;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=dqWRS4/L
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2fureE+zzjMSD5eoXTYirWX8i+dbpEfyU4LAiL7fd7Y=; b=E7XzfQ3x8Ov2XGYzsUJhk4Z6jQ
	gUMzfnx6XG+FsJjPhGqddYAlLLRuBbzl+T6ynjTYhAraoPSxVDRmmeMdPiod1vLsUQlssJNMjM6mi
	/OVXA0vYc97Bdibr8Hki4ckmgReolxs7EkiXuXRf4qID+joq99T2wzuBemuTPhbpUb08=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xhrwe-000000008CQ-0Dmo;
	Sun, 27 Dec 2026 17:22:08 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xhrwc-000000008CK-10Tc
 for openvpn-devel@lists.sourceforge.net;
 Sun, 27 Dec 2026 17:22:06 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=MtPZOC8XRWfs1aykbmhKroRMwrs7hg6p3AA31y1Y3Dk=; b=POURn+pgtnwXOWkw/LR/qt772b
 Y6LXeYAS6EwrlBtbxwb+DZjJtUcko+V1ELHyOMmgyhO928KhjGRl9JW3YOdtgFOv9g7RJJBzlL1CO
 RTWpEytRQahhHzf7Dcyln+JYk4OJnbSbeto/rlDNY0Vs8JbARAk5MsE5ddfQ2g4I8AQ8=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=MtPZOC8XRWfs1aykbmhKroRMwrs7hg6p3AA31y1Y3Dk=; b=IrI25vVHtEEhihZwcO2g1BKPD5
 clONzsaBOhZem+1STdu06+DERYGE78+yDvj55ecMsYasQ05vSAWEAx4SUYAR6X3k7IQovBi/d/yVU
 McMqb7Yegngx1pAQiOqss8Sx1OM6E2RQMEoxAZ2rsxnNDivE/OCXPmytA4xjjzho6zDw=;
Received: from mail-wr1-f53.google.com ([209.85.221.53])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xhrwb-000000001QC-0VH0 for openvpn-devel@lists.sourceforge.net;
 Sun, 27 Dec 2026 17:22:06 +0000
Received: by mail-wr1-f53.google.com with SMTP id
 ffacd0b85a97d-4ef5f92842eso3403109f8f.3
 for <openvpn-devel@lists.sourceforge.net>;
 Sun, 27 Dec 2026 09:22:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798392118; x=1798996918; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=MtPZOC8XRWfs1aykbmhKroRMwrs7hg6p3AA31y1Y3Dk=;
 b=dqWRS4/LoVuXijdztDOQf0WK+bP95tD9/jzK2SEWjxyveDnRFb+d/G3RRaY4PsXyNp
 Jd0i0sQL8fgOWRURD0XZbarNjxaPx5yqMlHvpoKgKhlOZVerdy+v9w936f0S+T0GN3ek
 31gMEbXfDJkM6t7YxaqAqRccoLSTVj+Hevl3qz25g1eUp4mPX2KkC6BBlS2cuUxh/Eu9
 KYVdtr4n4FK77GhemCl6Y5E0uFZ2nC+eszk4xORrlebvu2XaghwHKdZWSXYanOoFugmd
 ZYME/3tj2zQvAaluC3Q75s99Vu4bmdnbw3uU7CGqZpHhRmqIlpWmPJcuDYcgYQuhWTit
 nCqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798392118; x=1798996918;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=MtPZOC8XRWfs1aykbmhKroRMwrs7hg6p3AA31y1Y3Dk=;
 b=aWTthIiEDBq9/h361uz7WNojDoF+16rGFq/1LBfVFd5w0T4/OR2qnvV+MLF2+bEyCa
 6z5Jhogt70AjbL3suTd2/WFnRDID18ZyidW6q7iz57LtQjymbb9+QhT9wvJGwxB5/YKk
 5ZCv70ox/i7li6gQw0IYeJI28xFZJYbJdWXDJeZ05N+Qr3iF8EGQFUzvZi8Cadm9PtB+
 KapdleJBtXSam57KFnMfpnGMpSOD6/5pKjJzFaTjKFLHPxxqH5juH7iKlxueMXrQqHOS
 8DRmfp3QwubV/GHa03HZrUaKMSIetatCw+1Yw6MOvMyDHzYYxDV/9ZL9uu0OPYCAJCoD
 WFOw==
X-Gm-Message-State: AB4q+uGBdq0qDKb2W/fe2+e47l5aD/1HdZ4H4VUpwpo885iYf9rvJ045
 oc+FFLx4AW/Ji6dQ3KQY82SWKsNKt15xxAIvCq/VzT0VjCWVJ4sy+ClgBWGR+23bFX0Tkbsg3xi
 UbaqpLKNtZxUStJyMi/mpIfrIJf2fylNjhiaunz0oc0TzGlcwiwoo9iBJpUVzP1OGwusj
X-Gm-Gg: AZFdTZf8Y13SxJjv9qIOWkb/7LqC0uWYN+yk6IP/RwtF9DbkYbH0l+kGXvf89juxkKQ
 cvt71Ubx3O14RnsDxZpstLGyvFCqlhbGj+wD6aw7IlGbt+hEGlstPGd1B+7arTi6TZZLr71+hx6
 Hs9cj1F0I3PXktPQWN3LRijFa/TNNx2+xJt6GImb5UmjsJGrtd6LpGz/AG5FWNAuCWsWXesPmkg
 X67AJIw4YcwyO+tq1v2/HzDL6G6I5yI15d8JDhH1+MUSArBM0omqqERhRdGTP5Q9A/CAaeR4MBP
 0xGgx372FhW8MIyLrGLsxHUd0iugq8kl3zmKM1xtUORDamIKPn6zGFUrw4galdE2UujcnwUs/my
 R+xdI+PECJPH4Nvpc+lHyY/jZ8+CMhgOSkTHl21sWKP+e9N43W0KPVA5E1QXXc+lL3yuce1MVON
 d6sxhM8hKhOp33ihVwNGeWGv2M1NQ3FUJWeU2uqMErrjytxwOEMaNnpj27wr0ofw7LtA+5V/nou
 XtqION+mEczox9UCcf/xr8xmxc7TSYV3te5ul9rIM411TUwpJmPToYU0f6NRUw6BWN+yHv+JDn7
 gI+/mTmJAj1AN96waYKstGzJkWkdPQjdxyg+ZfRa63tLNfQQb3oQ5SVVfW2Vxoi0ajhwwh6Kv8R
 xiR+nZeOD6vp2J55Q+sn0GKKUNVLWcrpzy2kiIh0xSlZ1FxqsOzA8VuzPAXTNdw60vH3lPGe/5c
 T+muU4YlnuMrzzRCbDswxK2vgZvtohI3yoCcJbJXQpZcp7k3ilJaA3nuU0RIo=
X-Received: by 2002:a05:6000:288c:b0:4f1:5f0d:8da8 with SMTP id
 ffacd0b85a97d-4f15f0d8f9fmr9388412f8f.11.1798392118291; 
 Sun, 27 Dec 2026 09:21:58 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f14e68a620sm24722682f8f.2.2026.12.27.09.21.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 27 Dec 2026 09:21:57 -0800 (PST)
X-Google-Original-From: "Marek Zarychta (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sun, 27 Dec 2026 17:21:56 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 5
X-Gerrit-Change-Id: I28d8c43c6c343df6778236e7285826f033f103c2
X-Gerrit-Change-Number: 2474
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2474?usp=email>
X-Gerrit-Commit: 784b1835b2f556697e6d94932f38e5e2af1266f5
In-Reply-To: <gerrit.1798135342000.I28d8c43c6c343df6778236e7285826f033f103c2@gerrit.openvpn.net>
References: <gerrit.1798135342000.I28d8c43c6c343df6778236e7285826f033f103c2@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4MTM1MzQyMDAwLkkyOGQ4YzQzYzZjMzQzZGY2Nzc4MjM2ZTcyODU4MjZmMDMzZjEwM2MyQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <fda8410fe2afb966958edac17cb9b60e07530c4a-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xhrwb-000000001QC-0VH0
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
Content-Type: multipart/mixed; boundary="===============5039645741623757788=="
X-Spam-Status: No, score=-9.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============5039645741623757788==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="wdW3h3gtg1Y="; charset=UTF-8

--wdW3h3gtg1Y=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Gert Doering=2E

Hello =
Arne Schwabe, Gert Doering, 

I'd like you to reexamine a change=2E Please =
visit

    https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2474?usp=3Demail

to =
look at the new patch set (#5)=2E

The following approvals got outdated and=
 were removed:
Build-Request+1 by Gert Doering


Change subject: Add --ifco=
nfig-table option
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E

Add --ifconfig-table option

Add a FreeBSD-specific --ifconfig-table o=
ption to specify the
FIB (routing table) to which the tunnel interface is a=
ssigned=2E

On FreeBSD, the table ID corresponds to the FIB number=2E To in=
stall
routes seamlessly in a non-default FIB, the tunnel interface must
bel=
ong to the same FIB=2E

Change-Id: I28d8c43c6c343df6778236e7285826f033f103c=
2
---
M doc/man-sections/vpn-network-options=2Erst
M src/openvpn/options=2E=
c
M src/openvpn/tun=2Ec
M src/openvpn/tun=2Eh
4 files changed, 48 insertion=
s(+), 0 deletions(-)


  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvp=
n refs/changes/74/2474/5

diff --git a/doc/man-sections/vpn-network-options=
=2Erst b/doc/man-sections/vpn-network-options=2Erst
index f282982=2E=2E1081=
574 100644
--- a/doc/man-sections/vpn-network-options=2Erst
+++ b/doc/man-s=
ections/vpn-network-options=2Erst
@@ -304,6 +304,15 @@
   which occasionall=
y annoy more experienced users by triggering "false
   positive" warnings=
=2E
 
+--ifconfig-table id
+  Specify the table (FIB) number to assign the =
tunnel interface to=2E
+
+  If not set, the tunnel interface table assignme=
nt will be left to the
+  operating system, and FIB 0 will be assigned, reg=
ardless of which FIB
+  the OpenVPN process runs in=2E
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
index fb71d92=2E=2Eef131de 100644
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
FIB (0) will be used=2E\n"
+#endif
     "--route network [netmask] [gateway=
] [metric] :\n"
     "                  Add route to routing table after co=
nnection\n"
     "                  is established=2E  Multiple routes can =
be specified=2E\n"
@@ -845,6 +849,9 @@
 #ifdef ENABLE_FEATURE_TUN_PERSIST
 =
    o->persist_mode =3D 1;
 #endif
+#ifdef TARGET_FREEBSD
+    o->tuntap_op=
tions=2Eifconfig_table_id =3D NET_ROUTE_TABLE_DEFAULT;
+#endif
 #ifdef _WIN=
32
 #if 0
     o->tuntap_options=2Eip_win32_type =3D IPW32_SET_ADAPTIVE;
@@=
 -5005,6 +5012,16 @@
         goto err;
 #endif
     }
+    else if (streq(=
p[0], "ifconfig-table") && p[1] && !p[2])
+    {
+        VERIFY_PERMISSION=
(OPT_P_UP);
+#ifdef TARGET_FREEBSD
+        options->tuntap_options=2Eifcon=
fig_table_id =3D positive_atoi(p[1], msglevel);
+#else
+        msg(msgleve=
l, "--ifconfig-table not supported on this OS");
+        goto err;
+#endif=

+    }
     else if (streq(p[0], "shaper") && p[1] && !p[2])
     {
      =
   VERIFY_PERMISSION(OPT_P_SHAPER);
diff --git a/src/openvpn/tun=2Ec b/src/=
openvpn/tun=2Ec
index d193a2a=2E=2E3deaf19 100644
--- a/src/openvpn/tun=2Ec=

+++ b/src/openvpn/tun=2Ec
@@ -1133,6 +1133,14 @@
     || defined(TARGET_FR=
EEBSD) || defined(TARGET_DRAGONFLY)
     argv_printf(&argv, "%s %s inet6 %s=
/%d mtu %d up", IFCONFIG_PATH, ifname, ifconfig_ipv6_local,
               =
  tt->netbits_ipv6, tun_mtu);
+
+#if defined(TARGET_FREEBSD)
+    if (tt->o=
ptions=2Eifconfig_table_id !=3D NET_ROUTE_TABLE_DEFAULT)
+    {
+        ar=
gv_printf_cat(&argv, "fib %d", tt->options=2Eifconfig_table_id);
+    }
+#e=
ndif
+
     argv_msg(M_INFO, &argv);
 
     openvpn_execve_check(&argv, es,=
 S_FATAL, "generic BSD ifconfig inet6 failed");
@@ -1492,6 +1500,13 @@
    =
                 tun_mtu);
     }
 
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
     openvpn_execve_check(&argv, e=
s, S_FATAL, "FreeBSD/DragonFly ifconfig failed");
 
diff --git a/src/openvp=
n/tun=2Eh b/src/openvpn/tun=2Eh
index d8680c6=2E=2Eee7318e 100644
--- a/src=
/openvpn/tun=2Eh
+++ b/src/openvpn/tun=2Eh
@@ -152,6 +152,13 @@
     int tx=
queuelen;
 };
 
+#elif defined(TARGET_FREEBSD)
+
+struct tuntap_options
+{
=
+    int ifconfig_table_id;
+};
+
 #else  /* if defined(_WIN32) || defined(=
TARGET_ANDROID) */
 
 struct tuntap_options

-- 
To view, visit https://ger=
rit=2Eopenvpn=2Enet/c/openvpn/+/2474?usp=3Demail
To unsubscribe, or for hel=
p writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=
=3Demail

Gerrit-MessageType: newpatchset
Gerrit-Project: openvpn
Gerrit-Br=
anch: master
Gerrit-Change-Id: I28d8c43c6c343df6778236e7285826f033f103c2
Ge=
rrit-Change-Number: 2474
Gerrit-PatchSet: 5
Gerrit-Owner: Marek Zarychta <z=
arychtam@plan-b=2Epwste=2Eedu=2Epl>
Gerrit-Reviewer: Arne Schwabe <arne-ope=
nvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Gert Doering <gert@greenie=2Emuc=2Ede>=

Gerrit-Reviewer: Marek Zarychta <zarychtam@plan-b=2Epwste=2Eedu=2Epl>
Gerr=
it-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Atten=
tion: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Attention: Gert Doer=
ing <gert@greenie=2Emuc=2Ede>

--wdW3h3gtg1Y=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Gert Doering=2E </p>
<p>Marek Zarychta =
<strong>uploaded patch set #5</strong> to this change=2E</p><p><a href=3D"h=
ttps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2474?usp=3Demail">View Change</a>=
</p><p>The following approvals got outdated and were removed:
Build-Request=
+1 by Gert Doering</p><pre class=3D"blocks" style=3D"font-family: monospace=
,monospace; white-space: pre-wrap;">Add --ifconfig-table option<br><br>Add =
a FreeBSD-specific --ifconfig-table option to specify the<br>FIB (routing t=
able) to which the tunnel interface is assigned=2E<br><br>On FreeBSD, the t=
able ID corresponds to the FIB number=2E To install<br>routes seamlessly in=
 a non-default FIB, the tunnel interface must<br>belong to the same FIB=2E<=
br><br>Change-Id: I28d8c43c6c343df6778236e7285826f033f103c2<br>---<br>M doc=
/man-sections/vpn-network-options=2Erst<br>M src/openvpn/options=2Ec<br>M s=
rc/openvpn/tun=2Ec<br>M src/openvpn/tun=2Eh<br>4 files changed, 48 insertio=
ns(+), 0 deletions(-)<br><br></pre><pre class=3D"blocks" style=3D"font-fami=
ly: monospace,monospace; white-space: pre-wrap;">git pull ssh://gerrit=2Eop=
envpn=2Enet:29418/openvpn refs/changes/74/2474/5</pre><pre style=3D"font-fa=
mily: monospace,monospace; white-space: pre-wrap;"><span>diff --git a/doc/m=
an-sections/vpn-network-options=2Erst b/doc/man-sections/vpn-network-option=
s=2Erst</span><br><span>index f282982=2E=2E1081574 100644</span><br><span>-=
-- a/doc/man-sections/vpn-network-options=2Erst</span><br><span>+++ b/doc/m=
an-sections/vpn-network-options=2Erst</span><br><span>@@ -304,6 +304,15 @@<=
/span><br><span>   which occasionally annoy more experienced users by trigg=
ering &quot;false</span><br><span>   positive&quot; warnings=2E</span><br><=
span> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+--ifconfig-ta=
ble id</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  Specify the=
 table (FIB) number to assign the tunnel interface to=2E</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+  If not set, the tunnel interface table assignment will =
be left to the</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  ope=
rating system, and FIB 0 will be assigned, regardless of which FIB</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+  the OpenVPN process runs i=
n=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+  (Supported on FreeBSD only, on o=
ther platforms this is a no-op)=2E</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+</span><br><span> --lladdr address</span><br><span>   Specif=
y the link layer address, more commonly known as the MAC address=2E</span><=
br><span>   Only applied to TAP devices=2E</span><br><span>diff --git a/src=
/openvpn/options=2Ec b/src/openvpn/options=2Ec</span><br><span>index fb71d9=
2=2E=2Eef131de 100644</span><br><span>--- a/src/openvpn/options=2Ec</span><=
br><span>+++ b/src/openvpn/options=2Ec</span><br><span>@@ -230,6 +230,10 @@=
</span><br><span>     &quot;--route-table table_id : Specify a custom routi=
ng table for use with --route(-ipv6)=2E\n&quot;</span><br><span>     &quot;=
                           If not specified, the id of the default routing =
table will be used=2E\n&quot;</span><br><span> #endif</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+#ifdef TARGET_FREEBSD</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    &quot;--ifconfig-table table_id : C=
onfigure the TUN/TAP interface in the specified FIB=2E\n&quot;</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    &quot;                      =
     If not specified, the default FIB (0) will be used=2E\n&quot;</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><span>     =
&quot;--route network [netmask] [gateway] [metric] :\n&quot;</span><br><spa=
n>     &quot;                  Add route to routing table after connection\=
n&quot;</span><br><span>     &quot;                  is established=2E  Mul=
tiple routes can be specified=2E\n&quot;</span><br><span>@@ -845,6 +849,9 @=
@</span><br><span> #ifdef ENABLE_FEATURE_TUN_PERSIST</span><br><span>     o=
-&gt;persist_mode =3D 1;</span><br><span> #endif</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+#ifdef TARGET_FREEBSD</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    o-&gt;tuntap_options=2Eifconfig_table_id=
 =3D NET_ROUTE_TABLE_DEFAULT;</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+#endif</span><br><span> #ifdef _WIN32</span><br><span> #if 0</spa=
n><br><span>     o-&gt;tuntap_options=2Eip_win32_type =3D IPW32_SET_ADAPTIV=
E;</span><br><span>@@ -5005,6 +5012,16 @@</span><br><span>         goto err=
;</span><br><span> #endif</span><br><span>     }</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    else if (streq(p[0], &quot;ifconfig-table&=
quot;) &amp;&amp; p[1] &amp;&amp; !p[2])</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+        VERIFY_PERMISSION(OPT_P_UP);</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+#ifdef TARGET_FREEBSD</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+        options-&gt;tuntap_options=2Eifconfig_tab=
le_id =3D positive_atoi(p[1], msglevel);</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+#else</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+        msg(msglevel, &quot;--ifconfig-table not supported on this O=
S&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        go=
to err;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#endif</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span>   =
  else if (streq(p[0], &quot;shaper&quot;) &amp;&amp; p[1] &amp;&amp; !p[2]=
)</span><br><span>     {</span><br><span>         VERIFY_PERMISSION(OPT_P_S=
HAPER);</span><br><span>diff --git a/src/openvpn/tun=2Ec b/src/openvpn/tun=
=2Ec</span><br><span>index d193a2a=2E=2E3deaf19 100644</span><br><span>--- =
a/src/openvpn/tun=2Ec</span><br><span>+++ b/src/openvpn/tun=2Ec</span><br><=
span>@@ -1133,6 +1133,14 @@</span><br><span>     || defined(TARGET_FREEBSD)=
 || defined(TARGET_DRAGONFLY)</span><br><span>     argv_printf(&amp;argv, &=
quot;%s %s inet6 %s/%d mtu %d up&quot;, IFCONFIG_PATH, ifname, ifconfig_ipv=
6_local,</span><br><span>                 tt-&gt;netbits_ipv6, tun_mtu);</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+#if defined(TARGET_FREEBSD)</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    if (tt-&gt;options=2Eifconfig=
_table_id !=3D NET_ROUTE_TABLE_DEFAULT)</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+        argv_printf_cat(&amp;argv, &quot;fib %d&quot;, tt-&gt;options=
=2Eifconfig_table_id);</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#endif</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span>     ar=
gv_msg(M_INFO, &amp;argv);</span><br><span> </span><br><span>     openvpn_e=
xecve_check(&amp;argv, es, S_FATAL, &quot;generic BSD ifconfig inet6 failed=
&quot;);</span><br><span>@@ -1492,6 +1500,13 @@</span><br><span>           =
          tun_mtu);</span><br><span>     }</span><br><span> </span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+#if defined(TARGET_FREEBSD)</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    if (tt-&gt;options=2Ei=
fconfig_table_id !=3D NET_ROUTE_TABLE_DEFAULT)</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+        argv_printf_cat(&amp;argv, &quot;fib %d&quot;, tt-&gt;=
options=2Eifconfig_table_id);</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#end=
if</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span>=
     argv_msg(M_INFO, &amp;argv);</span><br><span>     openvpn_execve_check=
(&amp;argv, es, S_FATAL, &quot;FreeBSD/DragonFly ifconfig failed&quot;);</s=
pan><br><span> </span><br><span>diff --git a/src/openvpn/tun=2Eh b/src/open=
vpn/tun=2Eh</span><br><span>index d8680c6=2E=2Eee7318e 100644</span><br><sp=
an>--- a/src/openvpn/tun=2Eh</span><br><span>+++ b/src/openvpn/tun=2Eh</spa=
n><br><span>@@ -152,6 +152,13 @@</span><br><span>     int txqueuelen;</span=
><br><span> };</span><br><span> </span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+#elif defined(TARGET_FREEBSD)</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+struct tuntap_options</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    int ifco=
nfig_table_id;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+};</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span> #els=
e  /* if defined(_WIN32) || defined(TARGET_ANDROID) */</span><br><span> </s=
pan><br><span> struct tuntap_options</span><br></pre><p>To view, visit <a h=
ref=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2474?usp=3Demail">change =
2474</a>=2E To unsubscribe, or for help writing mail filters, visit <a href=
=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p=
><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscop=
e itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link ite=
mprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2474?usp=
=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<=
div style=3D"display:none"> Gerrit-MessageType: newpatchset </div>
<div sty=
le=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:n=
one"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Chan=
ge-Id: I28d8c43c6c343df6778236e7285826f033f103c2 </div>
<div style=3D"displ=
ay:none"> Gerrit-Change-Number: 2474 </div>
<div style=3D"display:none"> Ge=
rrit-PatchSet: 5 </div>
<div style=3D"display:none"> Gerrit-Owner: Marek Za=
rychta &lt;zarychtam@plan-b=2Epwste=2Eedu=2Epl&gt; </div>
<div style=3D"dis=
play:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt=
; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Gert Doering &lt;ger=
t@greenie=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewe=
r: Marek Zarychta &lt;zarychtam@plan-b=2Epwste=2Eedu=2Epl&gt; </div>
<div s=
tyle=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Es=
ourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: =
Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"displa=
y:none"> Gerrit-Attention: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </d=
iv>

</body></html>
--wdW3h3gtg1Y=--


--===============5039645741623757788==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============5039645741623757788==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============5039645741623757788==--

