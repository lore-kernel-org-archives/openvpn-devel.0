Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84F76606A31D
	for <openvpn-devel@archiver.kernel.org>; Mon, 14 Dec 2026 17:16:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=ZjqaCOtH;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=aC3YhHD3;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=BBZS4Idd;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=HA+Kl7ZS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=0ZYZW0Qp8OTA+xtcw7YoLSsIzH/pa9lQ6uXRkE7dJco=; b=ZjqaCOtH7+nLZEjJ/oHz6o/vGp
	NrLJ9RwIyFnUXsdh56ZPh9UToSjbPpuYRAxiddhfikGqKuj6JMZ7z/2fqsUaDb7KovUEwM6QpSBoz
	nLI6dIZD8Jt3aOHjB8J9kgQWG/3sRKV2XLm/5N0C9/1Fy+fDzZR9lfmlYakwRcFXNpmg=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xd9ey-000000004Cx-10Cr;
	Mon, 14 Dec 2026 17:16:24 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xd9ew-000000004Cq-39t1
 for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 17:16:22 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=QXTJq1kDIEkYTZ9RX45Z9ixi6dzEOukT4KCBvg4KErM=; b=aC3YhHD3E12Ku0IVlooJYbaxzo
 71iTpaBCDZgdS1OijLO9OZ4l9trR7x1NEduOd1k7NKi1XceeJqXtOOyaQfOyd5+ejuqs/y2q6c3/e
 abJWHU5i2mT4knxqksSeYSTbwzbrBM5pBpYSY9fCLVTl/BmGqRoxyOeli+zqakQhADBI=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=QXTJq1kDIEkYTZ9RX45Z9ixi6dzEOukT4KCBvg4KErM=; b=BBZS4IddUc5YKXuMkWv1ZTT06F
 BJN4qN94KL8Ehfl+te0uPpWLKX8KWHkaqYxtDVIv4YNsb9K3Owyk9gJPkYVEbWeejylRQnSV85Krx
 brhudqqeddQ16Vmkpe5mo1PJ2CvwFa6hPx+gGBc2MNboMX4P+kdcSViNrW1AdFqrdlNM=;
Received: from mail-wm1-f48.google.com ([209.85.128.48])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xd9es-000000006Sj-3Q0x for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 17:16:22 +0000
Received: by mail-wm1-f48.google.com with SMTP id
 5b1f17b1804b1-4bd84544573so9593295e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 14 Dec 2026 09:16:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797268572; x=1797873372; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=QXTJq1kDIEkYTZ9RX45Z9ixi6dzEOukT4KCBvg4KErM=;
 b=HA+Kl7ZSAOtED6kiMQnnTJaV9PDkz16983sIhbChIm1QrTTBKFU289r3bnOQDZV5+F
 5lmyQG/OCuITSFmfmdJ1JyZtfEJqoLScJM1eNEVEM+Yce2Pmzvh6hIpNT/GxlJTz0JpW
 +uRNtTo1huh/LMLHIuyFLIDkQKDU79u8vnKTe1WzqrMj30kxmNIJG7qH7rZWrIbs09P+
 5rHvSh+Zzsvdma7K9sC0sTsJH3CxNQ0/OxTWx0GH+W/YXlV1Di6/xFXnyifaJQLLq/Ib
 H2gTThNsCGGDaXwB1RZkReqM1uR6fZaI+CcGT7EaVcDtDTPBy2W7FmLLTxUzO7AVD2fa
 9QWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797268572; x=1797873372;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=QXTJq1kDIEkYTZ9RX45Z9ixi6dzEOukT4KCBvg4KErM=;
 b=S2lS4o457TFcx21mQWh2l89lC54LcGAFgrVzaIqbLRWGflByJ2jAkyWnTropm6jXC0
 ISZjkvxevXfCmd4DCt4tI3/Bz+hZngKCb6DEMSlVVdhvzUWGSPW59M3zL5gNuOMT4CEL
 DMbc8w+0z8SxdN6ZYZWjuWAnUytC4k4rYbHlSrpjJdKig3fO7sHRgG7V8jWWVxIuWWxw
 ajQ8J+Zy2QcE4jvbmQHfH0M/d/T9PRItHROXyPwj0MnHCCBnV2dmZRxlKqiuYm2pR1RT
 eD5epAHWAOJiXOfSjIOG8LuJ7BPPGfw8FUDb0SsvI9SVXoiiRaZ/PvtH0lrTpntSurFj
 2ilA==
X-Gm-Message-State: APuU4Z/qNseMphc4rpYSdi88K3PSUbDq2Mu5ROSudXvkAeBUfZ0B3nPt
 G9q5EletxKy+9XSpOSvmH7tFFlaOL3NR1zGfEaQRBdtq1I/XDAZYirxU9O0plC7xrZ9u0QXCdje
 KTyNkBDH3atr9RkDu6YKcbK/1xaueLq2xmZNirLs0q6YCPeh6eLcqXYLSoxZFAdQYmCJH
X-Gm-Gg: AZFdTZfUoKsDTK5EYYpytIeZVgUBECgq11lxhYO3Q5VbIezP23IkLimZhGzPVbcarJD
 sDi3McE7zZr3y924hFTwQDJH1dBjcyoexmBzbg14qYGJcRo1HKYWTjZqkjNoOW9Mq6/+eSC5oLx
 L/nqIi3Zxw2TpCx8fXfOlU8qAvFWQfgJ1yToYW8Q2XARoIvTF8EurJkKLRMqOoEFaTpq6XjawCv
 P6Bqbt8TZrt8DPnYUbGEdMeUIw6068DPb++icrvekTgOLHcyqOtOaVZXR6rsC1EoXtGRuMVxE1Q
 mlMmfKt7kB1YYLAR+AyOlvOpjjWHRorMnW0FYeDnO40w8GTuT3WGoHcrz84DRfqRmfgDKu6QxBJ
 7E+vl4YYYMfYbT3IVVulurJyjx8DgXA+gxDydGkMV6DLAgSPy3aDWgkqS+q+JvGtM9UFI57yi9a
 QqF+LuQp0EroV+DmjcZLFSMlYfkJmxzd1/ShZIsF0oPPXjLSklaAmee5ecDvnMMjxPR77C04Y1d
 b29gNP2JiNdKjq00RfdOUTgbRKoInzj3KFVbCP63VXFHhAyhhohYbjhqBOAuIG+d1JzV/E7BhPv
 3IWDSIQJD+La2A0TSekAdkefP0Gpkdgp4/emFNSq8gSMTR5TWU6vEoiAE+q07511aUroxIbAmNH
 ne7OYZf9xPgTUpvHsthwxI/EQbEehTxR6W1eFrdWYQI/Ajj4Kbqeii3lkDKm70I94aj9WPF6x0r
 BjdjAh4BgMFK4GpMLPKj+9gbM+AgjaHjKTBtEo0A==
X-Received: by 2002:a05:600c:4e15:b0:4a2:d99:3171 with SMTP id
 5b1f17b1804b1-4bd876f2602mr40965175e9.23.1797268571997; 
 Mon, 14 Dec 2026 09:16:11 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd897297ccsm15368175e9.7.2026.12.14.09.16.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 09:16:11 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 14 Dec 2026 17:16:11 +0000
To: Pouria Mousavizadeh Tehrani <pouria@freebsd.org>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I6ec47cdccada46e7886632fdd5ae23d0bab0fb34
X-Gerrit-Change-Number: 2411
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2411?usp=email>
X-Gerrit-Commit: 6bb67953d1e2c60f216bc54778aee6b15e2cd47c
In-Reply-To: <gerrit.1796581540000.I6ec47cdccada46e7886632fdd5ae23d0bab0fb34@gerrit.openvpn.net>
References: <gerrit.1796581540000.I6ec47cdccada46e7886632fdd5ae23d0bab0fb34@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2NTgxNTQwMDAwLkk2ZWM0N2NkY2NhZGE0NmU3ODg2NjMyZmRkNWFlMjNkMGJhYjBmYjM0QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <4be18afdb1c9d51d2b1fb0a69ee85911bba9c053-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xd9es-000000006Sj-3Q0x
Subject: [Openvpn-devel] [S] Change in openvpn[master]: metric: Enable
 support for route metric on FreeBSD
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
Reply-To: gert@greenie.muc.de, arne-openvpn@rfc2549.org, pouria@freebsd.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============9045702339736600281=="
X-Spam-Status: No, score=-14.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============9045702339736600281==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="idnl/n6E20A="; charset=UTF-8

--idnl/n6E20A=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has uploaded a new patch set (#2) to the change originally cre=
ated by Pouria Mousavizadeh Tehrani=2E ( https://gerrit=2Eopenvpn=2Enet/c/o=
penvpn/+/2411?usp=3Demail )

The following approvals got outdated and were =
removed:
Build-Request+1 by Gert Doering, Code-Review+2 by Gert Doering


C=
hange subject: metric: Enable support for route metric on FreeBSD
=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

metric: Enable support=
 for route metric on FreeBSD

The route metric has been available since Fre=
eBSD version 1600019=2E

Change-Id: I6ec47cdccada46e7886632fdd5ae23d0bab0fb=
34
Signed-off-by: Pouria Mousavizadeh Tehrani <pouria@freebsd=2Eorg>
Acked-=
by: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit URL: https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2411
Message-Id: <20261214142651=2E23304-1-gert@gree=
nie=2Emuc=2Ede>
URL: https://lore=2Ekernel=2Eorg/openvpn-devel/202612141426=
51=2E23304-1-gert@greenie=2Emuc=2Ede
Signed-off-by: Gert Doering <gert@gree=
nie=2Emuc=2Ede>
---
M src/openvpn/networking_freebsd=2Ec
1 file changed, 12=
 insertions(+), 0 deletions(-)


  git pull ssh://gerrit=2Eopenvpn=2Enet:29=
418/openvpn refs/changes/11/2411/2

diff --git a/src/openvpn/networking_fre=
ebsd=2Ec b/src/openvpn/networking_freebsd=2Ec
index 1727bb5=2E=2E4224b6e 10=
0644
--- a/src/openvpn/networking_freebsd=2Ec
+++ b/src/openvpn/networking_=
freebsd=2Ec
@@ -6,6 +6,11 @@
 #include "run_command=2Eh"
 #include "network=
ing=2Eh"
 
+#ifdef TARGET_FREEBSD
+#include <sys/param=2Eh>
+#include <net/=
route=2Eh>
+#endif
+
 #if defined(TARGET_FREEBSD) || defined(TARGET_DRAGONF=
LY)
 
 static int
@@ -39,6 +44,10 @@
     {
         argv_printf_cat(&argv,=
 "-fib %d", table);
     }
+#if __FreeBSD_version >=3D 1600019
+    /* With=
out a metric, route delete matches with any metric=2E */
+    argv_printf_c=
at(&argv, "-metric %d", metric > 0 ? metric : RT_DEFAULT_METRIC);
+#endif
 =
#endif
 
     argv_msg(D_ROUTE, &argv);
@@ -82,6 +91,9 @@
     {
         a=
rgv_printf_cat(&argv, "-fib %d", table);
     }
+#if __FreeBSD_version >=3D=
 1600019
+    argv_printf_cat(&argv, "-metric %d", metric > 0 ? metric : RT=
_DEFAULT_METRIC);
+#endif
 #endif
 
     argv_msg(D_ROUTE, &argv);

-- 
To =
view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2411?usp=3Demail
To =
unsubscribe, or for help writing mail filters, visit https://gerrit=2Eopenv=
pn=2Enet/settings?usp=3Demail

Gerrit-MessageType: newpatchset
Gerrit-Proje=
ct: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I6ec47cdccada46e7886632=
fdd5ae23d0bab0fb34
Gerrit-Change-Number: 2411
Gerrit-PatchSet: 2
Gerrit-Own=
er: Pouria Mousavizadeh Tehrani <pouria@freebsd=2Eorg>
Gerrit-Reviewer: Arn=
e Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Gert Doering <gert@=
greenie=2Emuc=2Ede>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourcef=
orge=2Enet>

--idnl/n6E20A=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>uploaded patch set #2</strong> to the change originally created by Pour=
ia Mousavizadeh Tehrani=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2411?usp=3Demail">View Change</a></p><p>The following approvals=
 got outdated and were removed:
Build-Request+1 by Gert Doering, Code-Revie=
w+2 by Gert Doering</p><pre class=3D"blocks" style=3D"font-family: monospac=
e,monospace; white-space: pre-wrap;">metric: Enable support for route metri=
c on FreeBSD<br><br>The route metric has been available since FreeBSD versi=
on 1600019=2E<br><br>Change-Id: I6ec47cdccada46e7886632fdd5ae23d0bab0fb34<b=
r>Signed-off-by: Pouria Mousavizadeh Tehrani &lt;pouria@freebsd=2Eorg&gt;<b=
r>Acked-by: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>Gerrit URL: htt=
ps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2411<br>Message-Id: &lt;20261214142=
651=2E23304-1-gert@greenie=2Emuc=2Ede&gt;<br>URL: https://lore=2Ekernel=2Eo=
rg/openvpn-devel/20261214142651=2E23304-1-gert@greenie=2Emuc=2Ede<br>Signed=
-off-by: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>---<br>M src/openv=
pn/networking_freebsd=2Ec<br>1 file changed, 12 insertions(+), 0 deletions(=
-)<br><br></pre><pre class=3D"blocks" style=3D"font-family: monospace,monos=
pace; white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/o=
penvpn refs/changes/11/2411/2</pre><pre style=3D"font-family: monospace,mon=
ospace; white-space: pre-wrap;"><span>diff --git a/src/openvpn/networking_f=
reebsd=2Ec b/src/openvpn/networking_freebsd=2Ec</span><br><span>index 1727b=
b5=2E=2E4224b6e 100644</span><br><span>--- a/src/openvpn/networking_freebsd=
=2Ec</span><br><span>+++ b/src/openvpn/networking_freebsd=2Ec</span><br><sp=
an>@@ -6,6 +6,11 @@</span><br><span> #include &quot;run_command=2Eh&quot;</=
span><br><span> #include &quot;networking=2Eh&quot;</span><br><span> </span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+#ifdef TARGET_FREEBSD</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+#include &lt;sys/param=
=2Eh&gt;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#include &l=
t;net/route=2Eh&gt;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
#endif</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><s=
pan> #if defined(TARGET_FREEBSD) || defined(TARGET_DRAGONFLY)</span><br><sp=
an> </span><br><span> static int</span><br><span>@@ -39,6 +44,10 @@</span><=
br><span>     {</span><br><span>         argv_printf_cat(&amp;argv, &quot;-=
fib %d&quot;, table);</span><br><span>     }</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+#if __FreeBSD_version &gt;=3D 1600019</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    /* Without a metric, route d=
elete matches with any metric=2E */</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    argv_printf_cat(&amp;argv, &quot;-metric %d&quot;, metr=
ic &gt; 0 ? metric : RT_DEFAULT_METRIC);</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+#endif</span><br><span> #endif</span><br><span> </span=
><br><span>     argv_msg(D_ROUTE, &amp;argv);</span><br><span>@@ -82,6 +91,=
9 @@</span><br><span>     {</span><br><span>         argv_printf_cat(&amp;a=
rgv, &quot;-fib %d&quot;, table);</span><br><span>     }</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+#if __FreeBSD_version &gt;=3D 1600019<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    argv_printf_cat(=
&amp;argv, &quot;-metric %d&quot;, metric &gt; 0 ? metric : RT_DEFAULT_METR=
IC);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#endif</span><b=
r><span> #endif</span><br><span> </span><br><span>     argv_msg(D_ROUTE, &a=
mp;argv);</span><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2411?usp=3Demail">change 2411</a>=2E To unsubscribe,=
 or for help writing mail filters, visit <a href=3D"https://gerrit=2Eopenvp=
n=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D=
"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemt=
ype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https=
://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2411?usp=3Demail"/><meta itemprop=3D"=
name" content=3D"View Change"/></div></div>

<div style=3D"display:none"> G=
errit-MessageType: newpatchset </div>
<div style=3D"display:none"> Gerrit-P=
roject: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master <=
/div>
<div style=3D"display:none"> Gerrit-Change-Id: I6ec47cdccada46e788663=
2fdd5ae23d0bab0fb34 </div>
<div style=3D"display:none"> Gerrit-Change-Numbe=
r: 2411 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 2 </div>
<div =
style=3D"display:none"> Gerrit-Owner: Pouria Mousavizadeh Tehrani &lt;pouri=
a@freebsd=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Ar=
ne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:=
none"> Gerrit-Reviewer: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div>=

<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@li=
sts=2Esourceforge=2Enet&gt; </div>

</body></html>
--idnl/n6E20A=--


--===============9045702339736600281==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============9045702339736600281==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============9045702339736600281==--

